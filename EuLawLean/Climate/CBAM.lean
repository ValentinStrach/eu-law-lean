import EuLawLean.Climate.FreeAllocation
import EuLawLean.Climate.Compliance

/-!
# Regulation (EU) 2023/956 (CBAM): de minimis, certificates to surrender, penalties

Sources, retrieved from CELLAR on 10 December 2026:
* Consolidated Regulation 2023/956, version 02023R0956-20251020, incorporating Regulation (EU)
  2025/2083 of 8 October 2025 ("simplifying and strengthening" CBAM, OJ 17 October 2025), the
  only amendment so far.
* Commission Implementing Regulation (EU) 2025/2620 of 16 December 2025 (free allocation
  adjustment, applicable from 1 January 2026).
* Commission Implementing Regulation (EU) 2026/2498 of 5 November 2026 (OJ 16 November 2026),
  Art. 7 (reduction for the carbon price paid in a third country).

## Rules, checked against the text

* Art. 2a (2025/2083): an importer is exempt where the net mass of imported goods in a calendar
  year "does not cumulatively exceed" the single mass-based threshold of Annex VII, point 1:
  50 tonnes (the brief's 50 tonnes is confirmed). It is aggregated over all CN codes per importer
  and year. If exceeded, "all obligations ... in respect of all emissions embedded in all goods
  imported in that calendar year" apply. Not for electricity or hydrogen (Art. 2a(4)). The
  Commission reviews the threshold yearly (target: exempt at most 1 % of embedded emissions) and
  amends it by delegated act only if the result deviates by more than 15 tonnes (Art. 2a(3)).
* Arts. 6(1) and 22(1): declaration and surrender by 30 September each year, first in 2027 for
  2026.
* Art. 6(2)(c): certificates = total embedded emissions after the reduction for the carbon price
  paid in a third country (Art. 9) and the adjustment for free allocation (Art. 31).
* Art. 31 and Reg 2025/2620, Annex point 2 and 3.1: free allocation adjustment
  FAA = SEFA x mass, with the process-level SEFA = CBAM benchmark x CBAM factor x CSCF, the CBAM
  factor being that of Art. 10a(1a) of Directive 2003/87/EC for the year of production; zero for
  electricity (Art. 1(2)).
* Reg 2026/2498 Art. 7: reduction = effective carbon price (EUR per tonne of good) x quantity /
  yearly reference price of CBAM certificates; with a default carbon price,
  DCP x embedded emissions x quantity / reference price.
* Art. 22(2) (2025/2083): from 2027, at the end of each quarter, certificates on the account must
  cover at least 50 % of the embedded emissions of goods imported since the start of the year
  (free allocation adjustment taken into account); before 2025/2083 the figure was 80 %.
* Art. 26(1): the penalty for each certificate not surrendered is the ETS excess emissions
  penalty (Art. 16(3), indexed under Art. 16(4)) of the year of importation; it does not release
  from the surrender (Art. 26(3)). Art. 26(2), (2a): for a person other than an authorised
  declarant, three to five times that penalty; where the threshold was exceeded by no more than
  10 %, the authority may reduce it, but not below the Art. 26(1) penalty. Payment releases such
  an importer from declaration and surrender.

## Arithmetic and assumptions

Mass is in kilograms, emissions in kilograms of CO2e, money in euro cents. Certificates are
whole tonnes: the total is divided by 1000 once and rounded down (the Regulation does not say how
fractions are rounded). The subtraction is applied to the declarant's totals (Art. 6(2)(c) speaks
of "the total number"); natural-number subtraction gives zero when the adjustment and reduction
exceed the embedded emissions (the obligation is never negative). The CSCF is 100 % for 2026 to
2030 (Decision 2026/1862). The carbon price paid on a line is given as the total in cents, after
rebates. The quarterly 50 % is rounded up.

Pending, not modelled: the Commission's proposals of December 2025 to extend CBAM to certain
downstream goods and against circumvention (status not checked against a text here), and
COM(2026) 616 (slower phase-out of free allocation, hence of the adjustment).
-/

namespace EuLaw.Climate.CBAM

open EuLaw.Time EuLaw.Climate

/-- Annex I sectors. -/
inductive Sector where
  | cement | ironSteel | aluminium | fertilisers | hydrogen | electricity
  deriving DecidableEq, Repr

/-- Art. 2a(4): electricity and hydrogen are outside the de minimis rule. -/
def Sector.deMinimisApplies : Sector → Bool
  | .hydrogen | .electricity => false
  | _ => true

/-- Annex VII point 1: the single mass-based threshold, in kg. -/
def threshold : Nat := 50000

/-- One import line of a calendar year. -/
structure Line where
  sector : Sector
  /-- Net mass in kg (0 for electricity). -/
  massKg : Nat
  /-- Embedded emissions, kg CO2e (Art. 7). -/
  embeddedKg : Nat
  /-- CBAM benchmark, kg CO2e per tonne of good (Reg 2025/2620, Annex point 5). -/
  benchmark : Nat := 0
  /-- Year of production (reporting period) for the CBAM factor. -/
  productionYear : Nat
  /-- Carbon price effectively paid in a third country on these emissions, cents, after
      rebates (Art. 9). -/
  carbonPaid : Nat := 0
  deriving Repr

/-- Reg 2025/2620: the free allocation adjustment of a line, kg CO2e. -/
def Line.faa (l : Line) : Nat :=
  if l.sector = .electricity then 0
  else l.benchmark * l.massKg * FreeAllocation.cbamFactor l.productionYear *
    FreeAllocation.cscf l.productionYear / 1000000000

/-- Reg 2026/2498 Art. 7: reduction for the carbon price paid, kg CO2e, given the yearly
    reference price of CBAM certificates in cents per tonne. -/
def Line.reduction (l : Line) (refPrice : Nat) : Nat := l.carbonPaid * 1000 / refPrice

/-- Art. 2a(1): net mass counted towards the threshold. -/
def deMinimisMass (ls : List Line) : Nat :=
  ((ls.filter (fun l => l.sector.deMinimisApplies)).map Line.massKg).sum

/-- Art. 2a: the lines subject to CBAM for the year. -/
def covered (ls : List Line) : List Line :=
  if deMinimisMass ls ≤ threshold then ls.filter (fun l => !l.sector.deMinimisApplies) else ls

/-- Art. 6(2)(c), 22(1): CBAM certificates to surrender. -/
def certificates (ls : List Line) (refPrice : Nat) : Nat :=
  let c := covered ls
  ((c.map Line.embeddedKg).sum - (c.map Line.faa).sum -
    (c.map (fun l => l.reduction refPrice)).sum) / 1000

/-- Arts. 6(1), 22(1): declaration and surrender deadline for imports of year `y` (2026 on). -/
def deadline (y : Nat) : Option Date := if y < 2026 then none else some ⟨y + 1, 9, 30⟩

/-- Art. 22(2): the quarterly holding (from 2027), in tonnes, for year-to-date embedded emissions
    and adjustment in kg: 50 %, rounded up. -/
def quarterlyHolding (ytdEmbeddedKg ytdFaaKg : Nat) : Nat :=
  ((ytdEmbeddedKg - ytdFaaKg) + 1999) / 2000

/-- Art. 26(1): penalty of an authorised declarant (cents), at the indexed ETS rate of the year
    of importation. -/
def declarantPenalty (rate due surrendered : Nat) : Nat :=
  Compliance.penalty rate due surrendered

/-- Art. 26(2): the range for a person other than an authorised declarant (3 to 5 times). -/
def nonDeclarantRange (rate due : Nat) : Nat × Nat := (3 * rate * due, 5 * rate * due)

/-- Art. 26(2a), second subparagraph: the floor when the threshold was exceeded by at most 10 %. -/
def reducedFloor (rate due mass : Nat) : Nat :=
  if mass ≤ threshold + threshold / 10 then rate * due else 3 * rate * due

/-! ## Theorems -/

theorem sum_map_le {α : Type} {f g : α → Nat} (l : List α) (h : ∀ x, f x ≤ g x) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons x xs ih => simp only [List.map_cons, List.sum_cons]; exact Nat.add_le_add (h x) ih

/-- The obligation never exceeds the embedded emissions of the covered goods (so free allocation
    and foreign carbon prices only ever reduce it, and it is never negative). -/
theorem certificates_le_embedded (ls : List Line) (r : Nat) :
    certificates ls r ≤ ((covered ls).map Line.embeddedKg).sum / 1000 :=
  Nat.div_le_div_right (by omega)

/-- Art. 2a: an importer of goods other than electricity and hydrogen within 50 tonnes surrenders
    nothing. -/
theorem deMinimis_exempt (ls : List Line) (r : Nat) (hm : deMinimisMass ls ≤ threshold)
    (hs : ∀ l ∈ ls, l.sector.deMinimisApplies = true) : certificates ls r = 0 := by
  have : covered ls = [] := by
    simp only [covered, hm, ite_true]
    exact List.filter_eq_nil_iff.mpr (fun l hl => by simp [hs l hl])
  simp [certificates, this]

/-- Art. 2a(2): above the threshold, every line is covered. -/
theorem above_threshold_all (ls : List Line) (hm : threshold < deMinimisMass ls) :
    covered ls = ls := by
  simp [covered, Nat.not_le.mpr hm]

/-- Fewer allowances from the CBAM factor: for the same line produced later, the adjustment never
    grows. -/
theorem faa_antitone (l : Line) {a b : Nat} (h : a ≤ b) :
    ({ l with productionYear := b }).faa ≤ ({ l with productionYear := a }).faa := by
  simp only [Line.faa, FreeAllocation.cscf_full]
  split
  · exact Nat.le_refl _
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right _
      (Nat.mul_le_mul_left _ (FreeAllocation.cbamFactor_antitone h)))

/-- From 2034 there is no free allocation adjustment. -/
theorem faa_zero (l : Line) (h : 2034 ≤ l.productionYear) : l.faa = 0 := by
  simp [Line.faa, FreeAllocation.cbamFactor_zero _ h]

/-- Electricity never has a free allocation adjustment (Reg 2025/2620 Art. 1(2)). -/
theorem faa_electricity (l : Line) (h : l.sector = .electricity) : l.faa = 0 := by
  simp [Line.faa, h]

/-- A higher carbon price paid abroad never increases the obligation of a line. -/
theorem reduction_mono (l : Line) (r : Nat) {p p' : Nat} (h : p ≤ p') :
    ({ l with carbonPaid := p }).reduction r ≤ ({ l with carbonPaid := p' }).reduction r :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- With the factor phasing out, the same imports produced in a later year never need fewer
    certificates (the CBAM obligation rises as free allocation falls). -/
theorem certificates_mono_year (ls : List Line) (r : Nat) {a b : Nat} (h : a ≤ b) :
    certificates (ls.map fun l => { l with productionYear := a }) r ≤
      certificates (ls.map fun l => { l with productionYear := b }) r := by
  have hm : ∀ y, deMinimisMass (ls.map fun l => { l with productionYear := y }) =
      deMinimisMass ls := by
    intro y; simp only [deMinimisMass, List.filter_map, List.map_map]; rfl
  have hc : ∀ y, covered (ls.map fun l => { l with productionYear := y }) =
      (covered ls).map fun l => { l with productionYear := y } := by
    intro y; simp only [covered, hm, List.filter_map]; split <;> rfl
  simp only [certificates, hc, List.map_map]
  apply Nat.div_le_div_right
  have h1 := sum_map_le (covered ls)
    (f := fun l => ({ l with productionYear := b } : Line).faa)
    (g := fun l => ({ l with productionYear := a } : Line).faa)
    (fun l => faa_antitone l h)
  have e2 : ∀ y, ((covered ls).map ((fun l => Line.reduction l r) ∘
      fun l => { l with productionYear := y })).sum =
      ((covered ls).map (fun l => Line.reduction l r)).sum := fun y => rfl
  simp only [e2, Function.comp_def] at *
  omega

/-- Art. 22(2): the quarterly holding covers at least half the net embedded emissions. -/
theorem quarterly_half (e f : Nat) : (e - f) ≤ 2000 * quarterlyHolding e f := by
  simp only [quarterlyHolding]; omega

/-- Art. 26(2): a person who is not an authorised declarant faces at least three times the
    declarant's penalty for a full failure to surrender. -/
theorem nonDeclarant_ge (rate due : Nat) :
    declarantPenalty rate due 0 ≤ (nonDeclarantRange rate due).1 := by
  simp only [declarantPenalty, Compliance.penalty, Compliance.shortfall, nonDeclarantRange]
  rw [Nat.sub_zero, Nat.mul_comm due rate, Nat.mul_assoc]
  exact Nat.le_mul_of_pos_left _ (by decide)

/-- Art. 26(2a): a reduced penalty is never below the Art. 26(1) penalty. -/
theorem reducedFloor_ge (rate due mass : Nat) : rate * due ≤ reducedFloor rate due mass := by
  simp only [reducedFloor]
  split
  · exact Nat.le_refl _
  · rw [Nat.mul_assoc]; exact Nat.le_mul_of_pos_left _ (by decide)

end EuLaw.Climate.CBAM
