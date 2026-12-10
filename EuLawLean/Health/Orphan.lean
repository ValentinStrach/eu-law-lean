import EuLawLean.Health.Protection

/-!
# Orphan market exclusivity

## Old law (orphan MA applications submitted before 24 December 2028, Reg 2026/2648 Art. 186(10))

Regulation (EC) No 141/2000, Art. 8 (consolidated 02000R0141-20190726):
* Art. 8(1): for 10 years after the orphan MA, the Union and the Member States shall not accept
  another application, grant an MA or accept an application to extend an MA, for the same
  therapeutic indication, in respect of a similar medicinal product.
* Art. 8(2): the period may be reduced to six years if, at the end of the fifth year, the
  designation criteria are no longer met (for example, the product is sufficiently profitable).
* Art. 8(3): derogations: (a) consent of the holder, (b) holder unable to supply sufficient
  quantities, (c) the second product is safer, more effective or otherwise clinically superior.
* Regulation (EC) No 1901/2006, Art. 37: with the results of an agreed paediatric investigation
  plan (PIP), the ten years become twelve. Art. 36(4): orphan products do not get the six-month
  SPC extension.

## New law (Regulation (EU) 2026/2648, from 24 December 2028)

* Art. 73(1): no MA (or extension) for a similar product for the same therapeutic indication
  during market exclusivity.
* Art. 73(2): (a) nine years; (b) eleven years for breakthrough orphan products (Art. 72: no
  authorised product for the condition and a clinically relevant reduction of morbidity or
  mortality); (c) four years for products authorised on bibliographic data (well-established
  use, Dir 2026/2649 Art. 14).
* Art. 73(3): one holder with several orphan MAs for the same active substance gets a single
  period, from the first orphan MA.
* Art. 73(4): the three derogations of old Art. 8(3).
* Art. 73(5): the exclusivity of a similar product does not block generics or biosimilars of
  another reference product. Art. 73(6): applications for similar products (including generics
  and biosimilars) may be submitted, validated and assessed when less than two years of
  exclusivity remain; the MA may not take effect before the exclusivity expires.
* Art. 74(1): + 12 months for (a) and (b) products if, at least two years before the end of the
  exclusivity, the holder obtains an MA for a new therapeutic indication for a different orphan
  condition; at most twice. Art. 74(2): no Art. 84(2) market protection year in that case.
* No reduction to six years, and no two-year paediatric reward: Regulation 1901/2006 is
  repealed and Art. 37 has no counterpart (the PIP reward is the SPC extension of Dir 2026/2649
  Art. 88, which, unlike old Art. 36(4), does not exclude orphan products).

Precedence: the orphan exclusivity bars similar products even when their applicant has its own
full dossier, whereas data and market protection only bar applications relying on the
reference product's data. A generic of an orphan reference product needs both periods to have
expired.
-/

namespace EuLaw.Health.Orphan

open EuLaw.Time EuLaw.Health

/-- New law Art. 73(2) categories. -/
inductive Category where
  | standard | breakthrough | wellEstablishedUse
  deriving DecidableEq, Repr

/-- The facts of an orphan MA. -/
structure OrphanMA where
  /-- Date of the first orphan MA of the holder for the active substance (Art. 73(3)). -/
  firstOrphanMA : Date
  /-- Date the orphan MA application was submitted (decides the regime). -/
  submitted : Date
  category : Category := .standard
  /-- Old law Art. 8(2): reduction to six years decided at the end of the fifth year. -/
  reduced : Bool := false
  /-- Old law, Reg 1901/2006 Art. 37: results of an agreed PIP included. -/
  pipCompleted : Bool := false
  /-- New law Art. 74(1): dates of MAs for new indications for different orphan conditions. -/
  newOrphanIndications : List Date := []
  deriving Repr

/-- Art. 74(1): the extension counter. `endM` is the current length in months; an indication
    obtained at least two years before the current end adds 12 months, at most twice. -/
def extend (start : Date) (endM count : Nat) : List Date → Nat
  | [] => endM
  | d :: rest =>
    if count < 2 ∧ d.addMonths 24 ≤ start.addMonths endM then extend start (endM + 12) (count + 1) rest
    else extend start endM count rest

/-- Months of market exclusivity from the first orphan MA. -/
def exclusivityMonths (o : OrphanMA) : Nat :=
  match regimeOf o.submitted with
  | .old => if o.reduced then 72 else 120 + (if o.pipCompleted then 24 else 0)
  | .new =>
    match o.category with
    | .standard => extend o.firstOrphanMA 108 0 o.newOrphanIndications
    | .breakthrough => extend o.firstOrphanMA 132 0 o.newOrphanIndications
    | .wellEstablishedUse => 48

/-- End of market exclusivity. -/
def exclusivityEnd (o : OrphanMA) : Date := o.firstOrphanMA.addMonths (exclusivityMonths o)

/-- Derogations: old Art. 8(3), new Art. 73(4). -/
structure Derogation where
  consent : Bool := false
  supplyFailure : Bool := false
  clinicallySuperior : Bool := false
  deriving Repr

def Derogation.any (g : Derogation) : Bool := g.consent || g.supplyFailure || g.clinicallySuperior

/-- A similar product for the same therapeutic indication may be authorised (or the MA take
    effect) on `d`. -/
def similarMayBeAuthorised (o : OrphanMA) (g : Derogation) (d : Date) : Bool :=
  g.any || decide (exclusivityEnd o ≤ d)

/-- An application for a similar product may be submitted (accepted) on `d`: old law only after
    the exclusivity; new law (Art. 73(6)) when less than two years remain. -/
def similarMayApply (o : OrphanMA) (g : Derogation) (d : Date) : Bool :=
  g.any ||
  match regimeOf o.submitted with
  | .old => decide (exclusivityEnd o ≤ d)
  | .new => decide (exclusivityEnd o < d.addMonths 24)

/-- A generic of an orphan reference product: the later of the end of market protection and of
    market exclusivity (the generic is a similar product). -/
def genericEntry (r : Protection.Reference) (o : OrphanMA) : Date :=
  Date.later (Protection.marketEnd r) (exclusivityEnd o)

/-! ## Theorems -/

/-- The extension counter adds at most 12 months per remaining extension. -/
theorem extend_le (start : Date) :
    ∀ (l : List Date) (e c : Nat), c ≤ 2 → extend start e c l ≤ e + 12 * (2 - c)
  | [], e, c, _ => by simp [extend]
  | d :: rest, e, c, hc => by
    simp only [extend]
    split
    · rename_i h
      have := extend_le start rest (e + 12) (c + 1) (by omega)
      omega
    · exact extend_le start rest e c hc

/-- The extension counter never shortens the period. -/
theorem le_extend (start : Date) : ∀ (l : List Date) (e c : Nat), e ≤ extend start e c l
  | [], e, c => by simp [extend]
  | d :: rest, e, c => by
    simp only [extend]
    split
    · have := le_extend start rest (e + 12) (c + 1); omega
    · exact le_extend start rest e c

/-- Old law: at most 12 years (10 + 2 with a completed PIP); at least 6. -/
theorem old_bounds (o : OrphanMA) (h : regimeOf o.submitted = .old) :
    72 ≤ exclusivityMonths o ∧ exclusivityMonths o ≤ 144 := by
  simp only [exclusivityMonths, h]
  split <;> (try split) <;> omega

/-- New law: at most 13 years (breakthrough 11 + two extensions), at most 11 years for a
    standard orphan product, and at least 4 years. -/
theorem new_bounds (o : OrphanMA) (h : regimeOf o.submitted = .new) :
    48 ≤ exclusivityMonths o ∧ exclusivityMonths o ≤ 156 ∧
      (o.category = .standard → exclusivityMonths o ≤ 132) := by
  simp only [exclusivityMonths, h]
  have h1 := extend_le o.firstOrphanMA o.newOrphanIndications 108 0 (by omega)
  have h2 := extend_le o.firstOrphanMA o.newOrphanIndications 132 0 (by omega)
  have h3 := le_extend o.firstOrphanMA o.newOrphanIndications 108 0
  have h4 := le_extend o.firstOrphanMA o.newOrphanIndications 132 0
  cases hc : o.category <;> simp <;> omega

/-- Precedence of the exclusivity: during the period, without a derogation, no similar product
    may be authorised for the same indication, whatever its dossier. -/
theorem exclusivity_bars (o : OrphanMA) (g : Derogation) (hg : g.any = false) (d : Date)
    (hd : d < exclusivityEnd o) : similarMayBeAuthorised o g d = false := by
  simp [similarMayBeAuthorised, hg]; exact Nat.not_le.mpr hd

/-- Any of the three derogations lifts the bar at once. -/
theorem derogation_lifts (o : OrphanMA) (g : Derogation) (hg : g.any = true) (d : Date) :
    similarMayBeAuthorised o g d = true := by simp [similarMayBeAuthorised, hg]

/-- A generic of an orphan reference product needs both protections to have expired. -/
theorem genericEntry_after_both (r : Protection.Reference) (o : OrphanMA) :
    Protection.marketEnd r ≤ genericEntry r o ∧ exclusivityEnd o ≤ genericEntry r o :=
  ⟨Date.le_later_left _ _, Date.le_later_right _ _⟩

/-- Under the new law an application for a similar product can always be filed when the old
    law would allow it: Art. 73(6) only brings filing forward. -/
theorem new_filing_earlier (o : OrphanMA) (g : Derogation) (d : Date) (hd : d.Valid)
    (h : regimeOf o.submitted = .new) (hold : exclusivityEnd o ≤ d) :
    similarMayApply o g d = true := by
  simp only [similarMayApply, h]
  have hk : d.key < (d.addMonths 24).key := by
    obtain ⟨_, _, _, h4, h5⟩ := hd
    have := daysInMonth_le d.year d.month
    have := daysInMonth_pos ((d.year * 12 + (d.month - 1) + 24) / 12)
      ((d.year * 12 + (d.month - 1) + 24) % 12 + 1) (by omega) (by omega)
    simp only [Date.addMonths, Date.key]
    have := Nat.le_min.mpr (And.intro h4 this)
    omega
  have hlt := Date.toDays_lt_of_key_lt hd (Date.addMonths_valid hd 24) hk
  have : exclusivityEnd o < d.addMonths 24 := Nat.lt_of_le_of_lt hold hlt
  simp [this]

end EuLaw.Health.Orphan
