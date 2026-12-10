import EuLawLean.Tax.VAT.Basic
import EuLawLean.Time.Calendar

/-!
# VAT Directive 2006/112/EC: rates (Arts. 96 to 105b, Annex III)

Text as amended by Directive (EU) 2022/542 (rates reform, OJ L 107, 6.4.2022, p. 1), checked
against consolidated version 02006L0112-20250414 (sources in `EuLaw.Tax.VAT.Basic`). ViDA
(2025/516), 2025/1539 and 2026/2653 do not amend these articles.

* Art. 96: one standard rate, the same for goods and services.
* Art. 97: the standard rate shall not be lower than 15 %.
* Art. 98(1): at most two reduced rates, not less than 5 %, only for Annex III supplies, covering
  at most 24 points of Annex III.
* Art. 98(2): in addition, a reduced rate lower than 5 % and an exemption with deductibility of
  input VAT (a "zero rate") for supplies covered in at most seven points of Annex III, which must
  be points (1) to (6) or (10c), or a point falling under the grandfathering options of
  Art. 105a(1). Member States that on 1 January 2021 applied such treatment to more than seven
  points must comply by 1 January 2032 (or the definitive arrangements of Art. 402, if earlier).
* Art. 98(3): reduced rates and exemptions do not apply to electronically supplied services,
  except those in Annex III points (6), (7), (8) and (13).
* Art. 105a(4): reduced rates or exemptions with deductibility on fossil fuels, peat-like goods and
  firewood cease by 1 January 2030; on chemical pesticides and fertilisers by 1 January 2032.
* Art. 105b: grandfathered reduced rates on housing not part of a social policy must be at least
  12 % as of 1 January 2042.

Standard rates of the Member States: European Commission, Your Europe, "VAT rules and rates",
<https://europa.eu/youreurope/business/taxation/vat/vat-rules-rates/index_en.htm>, table "VAT
rates applied in EU member countries", page last checked 13 July 2026; it agrees with Tax
Foundation, "VAT Rates in Europe, 2026" (data as of January 2026, citing the Commission's Taxes in
Europe Database). Recent changes reflected: Finland 25.5 % (1 September 2024), Slovakia 23 %
(1 January 2025), Estonia 24 % (1 July 2025), Romania 21 % (1 August 2025).

Assumptions and simplifications:
* A national rate structure is summarised by its standard rate, its list of reduced rates
  (Art. 98(1)), the Annex III points they cover, and the points covered by the super-reduced rate
  or zero rate (Art. 98(2)); lists are assumed duplicate-free.
* Grandfathering under Art. 105a(1) is an input: the list of Annex III points the Member State
  may treat under Art. 98(2)(b) because it did so on 1 January 2021. Art. 105a(2) and (3)
  (supplies outside Annex III) and the regional derogations of Art. 104 are not modelled.
-/

namespace EuLaw.Tax.VAT

open EuLaw.Time

/-! ## Minimum rates -/

/-- Art. 97: minimum standard rate, in tenths of a percent (15 %). -/
def minStandardRate : Nat := 150

/-- Art. 98(1): minimum reduced rate, in tenths of a percent (5 %). -/
def minReducedRate : Nat := 50

/-- Art. 98(1): maximum number of reduced rates. -/
def maxReducedRates : Nat := 2

/-- Art. 98(1), third subparagraph: maximum number of Annex III points with reduced rates. -/
def maxReducedPoints : Nat := 24

/-- Art. 98(2), first subparagraph: maximum number of Annex III points with a super-reduced rate
    or an exemption with deductibility. -/
def maxSuperReducedPoints : Nat := 7

/-- Art. 97: the standard rate (in tenths of a percent) is lawful. -/
def standardRateLawful (r : Nat) : Bool := decide (minStandardRate ≤ r)

/-- Art. 98(1): a reduced rate (in tenths of a percent) is lawful. -/
def reducedRateLawful (r : Nat) : Bool := decide (minReducedRate ≤ r)

/-! ## Annex III -/

/-- The points of Annex III as amended by 2022/542 (point (14) was deleted). -/
inductive AnnexIII where
  | p1 | p2 | p3 | p4 | p5 | p6 | p7 | p8 | p9 | p10 | p10a | p10b | p10c | p11 | p11a
  | p12 | p12a | p13 | p15 | p16 | p17 | p18 | p19 | p20 | p21 | p22 | p23 | p24 | p25
  | p26 | p27 | p28 | p29
  deriving DecidableEq, Repr

/-- Art. 98(2), second subparagraph, point (a): the points always open to a super-reduced rate or
    an exemption with deductibility: (1) foodstuffs, (2) water, (3) pharmaceuticals,
    (4) medical equipment, (5) passenger transport, (6) books, newspapers and periodicals,
    (10c) solar panels. -/
def AnnexIII.superReducedEligible : AnnexIII → Bool
  | .p1 | .p2 | .p3 | .p4 | .p5 | .p6 | .p10c => true
  | _ => false

/-- Art. 98(3): the points under which electronically supplied services may get a reduced rate
    or exemption: (6) books etc. supplied electronically, (7) live-streaming of cultural events,
    (8) broadcasting reception and internet access, (13) live-streaming of sport events. -/
def AnnexIII.electronicEligible : AnnexIII → Bool
  | .p6 | .p7 | .p8 | .p13 => true
  | _ => false

/-! ## National rate structures -/

/-- A Member State's rate structure, rates in tenths of a percent. -/
structure RateStructure where
  /-- Art. 96 and 97. -/
  standard : Nat
  /-- Art. 98(1): the reduced rates. -/
  reduced : List Nat
  /-- Art. 98(1): the Annex III points to which reduced rates apply. -/
  reducedPoints : List AnnexIII
  /-- Art. 98(2): the Annex III points with a rate below 5 % or an exemption with
      deductibility. -/
  superReducedPoints : List AnnexIII
  /-- Art. 105a(1): points that the Member State may treat under Art. 98(2)(b) because it did so
      on 1 January 2021 (grandfathering). -/
  grandfathered : List AnnexIII := []
  deriving Repr

/-- Art. 98(2): a point may get a super-reduced rate or exemption with deductibility. -/
def RateStructure.superReducedAllowed (s : RateStructure) (p : AnnexIII) : Bool :=
  p.superReducedEligible || s.grandfathered.contains p

/-- Arts. 97 and 98(1) and (2): the rate structure complies with the Directive. -/
def RateStructure.compliant (s : RateStructure) : Bool :=
  standardRateLawful s.standard
  && decide (s.reduced.length ≤ maxReducedRates)
  && s.reduced.all reducedRateLawful
  && decide (s.reducedPoints.length ≤ maxReducedPoints)
  && decide (s.superReducedPoints.length ≤ maxSuperReducedPoints)
  && s.superReducedPoints.all s.superReducedAllowed

/-- Art. 98(3): a reduced rate or exemption may apply to an electronically supplied service
    falling under point `p` only if `p` is (6), (7), (8) or (13). -/
def electronicServiceReducedAllowed (p : AnnexIII) : Bool := p.electronicEligible

/-! ## Transitional deadlines -/

/-- Art. 98(2), fourth subparagraph: deadline for Member States with more than seven points
    (absent definitive arrangements under Art. 402). -/
def superReducedDeadline : Date := ⟨2032, 1, 1⟩

/-- Art. 105a(4): end of reduced rates on fossil fuels, peat and firewood. -/
def fossilFuelDeadline : Date := ⟨2030, 1, 1⟩

/-- Art. 105a(4): end of reduced rates on chemical pesticides and fertilisers. -/
def pesticideDeadline : Date := ⟨2032, 1, 1⟩

/-- Art. 105b: from this date grandfathered rates on non-social housing are at least 12 %. -/
def housingFloorDate : Date := ⟨2042, 1, 1⟩

/-- Art. 98(2), fourth subparagraph: the maximum number of super-reduced points on date `d` for a
    Member State that on 1 January 2021 applied such treatment to `pointsIn2021` points. -/
def superReducedLimitAt (d : Date) (pointsIn2021 : Nat) : Nat :=
  if d.toDays < superReducedDeadline.toDays then max maxSuperReducedPoints pointsIn2021
  else maxSuperReducedPoints

/-- Art. 105b: minimum grandfathered rate on non-social housing at date `d`, in tenths of a
    percent. -/
def housingMinRateAt (d : Date) : Nat :=
  if d.toDays < housingFloorDate.toDays then minReducedRate else 120

/-! ## Standard rates of the Member States (2026) -/

/-- Standard rates in tenths of a percent, Your Europe table (last checked 13 July 2026). -/
def standardRate2026 : MemberState → Nat
  | .AT => 200 | .BE => 210 | .BG => 200 | .CY => 190 | .CZ => 210 | .DE => 190
  | .DK => 250 | .EE => 240 | .EL => 240 | .ES => 210 | .FI => 255 | .FR => 200
  | .HR => 250 | .HU => 270 | .IE => 230 | .IT => 220 | .LT => 210 | .LU => 170
  | .LV => 210 | .MT => 180 | .NL => 210 | .PL => 230 | .PT => 230 | .RO => 210
  | .SE => 250 | .SI => 220 | .SK => 230

/-! ## Theorems -/

/-- Art. 97: every Member State's 2026 standard rate is at least 15 %. -/
theorem standardRate2026_lawful (m : MemberState) : standardRateLawful (standardRate2026 m) = true := by
  cases m <;> decide

/-- Every 2026 standard rate is at least 15 %, stated over `Nat`. -/
theorem standardRate2026_ge (m : MemberState) : 150 ≤ standardRate2026 m := by
  cases m <;> decide

/-- The 2026 standard rates lie between 17 % (Luxembourg) and 27 % (Hungary). -/
theorem standardRate2026_bounds (m : MemberState) :
    standardRate2026 .LU ≤ standardRate2026 m ∧ standardRate2026 m ≤ standardRate2026 .HU := by
  cases m <;> decide

/-- No Member State uses the 15 % minimum itself: the lowest rate is 2 points above it. -/
theorem standardRate2026_margin (m : MemberState) : minStandardRate + 20 ≤ standardRate2026 m := by
  cases m <;> decide

/-- A compliant structure has a lawful standard rate. -/
theorem compliant_standard {s : RateStructure} (h : s.compliant = true) :
    minStandardRate ≤ s.standard := by
  simp [RateStructure.compliant, standardRateLawful] at h
  exact h.1.1.1.1.1

/-- A compliant structure has at most seven super-reduced points. -/
theorem compliant_superReduced_le {s : RateStructure} (h : s.compliant = true) :
    s.superReducedPoints.length ≤ 7 := by
  simp [RateStructure.compliant] at h
  exact h.1.2

/-- Art. 98(2): without grandfathering, a super-reduced point outside (1) to (6) and (10c) makes the
    structure non-compliant (for example restaurant services, point (12a)). -/
theorem not_compliant_of_ineligible {s : RateStructure} {p : AnnexIII}
    (hg : s.grandfathered = []) (hp : p ∈ s.superReducedPoints) (he : p.superReducedEligible = false) :
    s.compliant = false := by
  cases hc : s.compliant
  · rfl
  · simp only [RateStructure.compliant, Bool.and_eq_true, List.all_eq_true] at hc
    have := hc.2 p hp
    simp [RateStructure.superReducedAllowed, he, hg] at this

/-- Art. 98(2): from 1 January 2032 the seven-point limit binds every Member State. -/
theorem superReducedLimit_after (d : Date) (n : Nat) (h : superReducedDeadline.toDays ≤ d.toDays) :
    superReducedLimitAt d n = 7 := by
  have h' : ¬ d.toDays < superReducedDeadline.toDays := by omega
  simp [superReducedLimitAt, h', maxSuperReducedPoints]

/-! ## Tests -/

#guard MemberState.all.all (fun m => standardRateLawful (standardRate2026 m))
#guard standardRate2026 .FI = 255
#guard !standardRateLawful 149
#guard reducedRateLawful 50 && !reducedRateLawful 49
-- France: standard 20 %, reduced 10 % and 5.5 %, super-reduced 2.1 % on some medicines (3) and
-- press (6): compliant.
#guard ({ standard := 200, reduced := [100, 55], reducedPoints := [.p1, .p3, .p6, .p12, .p12a],
          superReducedPoints := [.p3, .p6] } : RateStructure).compliant
-- Three reduced rates are not allowed.
#guard !({ standard := 200, reduced := [100, 70, 55], reducedPoints := [],
           superReducedPoints := [] } : RateStructure).compliant
-- A zero rate on restaurant services (12a) is not allowed without grandfathering, but is with it.
#guard !({ standard := 200, reduced := [], reducedPoints := [],
           superReducedPoints := [.p12a] } : RateStructure).compliant
#guard ({ standard := 200, reduced := [], reducedPoints := [],
          superReducedPoints := [.p12a], grandfathered := [.p12a] } : RateStructure).compliant
-- E-books (6) may be reduced; electronically supplied software (no Annex III point) may not.
#guard electronicServiceReducedAllowed .p6 && !electronicServiceReducedAllowed .p9
#guard superReducedLimitAt ⟨2031, 12, 31⟩ 10 = 10 && superReducedLimitAt ⟨2032, 1, 1⟩ 10 = 7
#guard housingMinRateAt ⟨2041, 12, 31⟩ = 50 && housingMinRateAt ⟨2042, 1, 1⟩ = 120

end EuLaw.Tax.VAT
