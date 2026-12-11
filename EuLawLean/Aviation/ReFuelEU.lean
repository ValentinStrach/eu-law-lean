import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Aviation.Slots
import EuLawLean.Climate.Compliance

/-!
# Regulation (EU) 2023/2405: ReFuelEU Aviation

Source: Regulation (EU) 2023/2405 of the European Parliament and of the Council of 18 October
2023 on ensuring a level playing field for sustainable air transport (ReFuelEU Aviation),
OJ L, 2023/2405, 31.10.2023, ELI <http://data.europa.eu/eli/reg/2023/2405/oj>, CELEX 32023R2405.

Version used: the CELLAR consolidated version 02023R2405-20231031, which incorporates the two
corrigenda C1 (OJ L, 26.2.2024, Art. 4(2)(a)) and C2 (OJ L, 16.10.2025, the
fourth sentence of Art. 9(3)). CELLAR records no amending act. Pending proposals were not checked
against their text; none is modelled. The consolidated text carries no recitals, so none is cited.
CELLAR links no judgment of the Court of Justice to the act; no case is cited.

Reuse: `EuLaw.Time` (dates), `EuLaw.Institutions.OfficialJournal.entryIntoForce` (Art. 18),
`EuLaw.Aviation.Slots.Season` (scheduling periods of Regulation 95/93, for Art. 5(9)) and
`EuLaw.Climate.Compliance.shortfall` and `nextYearObligation` (the ETS shortfall and carry-over
arithmetic, which Art. 4(7) and Art. 12(8) mirror). The ETS modules do not model Art. 3c(6) of
Directive 2003/87/EC (SAF allowances, referred to in Art. 9(1)), and no module models the
fuel definitions of Directive (EU) 2018/2001 referred to in Art. 3(7) to (19)
(`EuLaw.Energy.Governance` uses only its Art. 3(1) target); those fuel categories are therefore
an enumeration here.

## Checked figures and rules

* Art. 2(1): the Regulation covers commercial air transport flights only; Art. 2(3): opt-in of
  other persons and of non-commercial flights. Art. 2(2) and (3): the Member State notifies an
  opt-in at least six months before the reporting period from which it applies.
* Art. 3(1): Union airport: passenger traffic higher than 800 000 or freight traffic higher than
  100 000 tonnes in the previous reporting period, not in an outermost region.
  Art. 3(3): aircraft operator: at least 500 commercial passenger flights or 52 commercial
  all-cargo flights departing from Union airports in the previous reporting period.
  Art. 3(22), (23): the reporting year and the reporting period (the preceding calendar year).
  Art. 3(24) to (26): yearly aviation fuel required, yearly non-tanked quantity (required minus
  uplifted), total yearly non-tanked quantity (sum over Union airports).
* Art. 4(1) and Annex I: minimum shares (transcribed below in basis points). Art. 4(1), second
  subparagraph: renewable hydrogen for aviation and low-carbon aviation fuels also count.
  Art. 4(4): aviation biofuels other than advanced biofuels and Annex IX Part B biofuels (the
  Art. 3(8)(c) biofuels) count for at most 3 % of the aviation fuels supplied. Art. 4(5): food
  and feed crops, intermediate crops, palm fatty acid distillate, palm and soy-derived materials,
  soap stock and derivatives are excluded unless listed in Annex IX to Directive 2018/2001.
  Art. 4(7): a shortfall is made up in the next reporting period; a 2030-2031 synthetic average
  shortfall before the end of 2034, a 2032-2034 one in the next reporting period (2035).
* Annex I: 2 % SAF from 2025; 6 % from 2030 with a synthetic average of 1,2 % over 2030-2031
  (yearly minimum 0,7 %) and of 2,0 % over 2032-2034 (yearly minimum 1,2 % in 2032 and 2033,
  2,0 % in 2034); 20 % (synthetic 5 %) from 2035; 34 % (10 %) from 2040; 42 % (15 %) from 2045;
  70 % (35 %) from 2050.
* Art. 5(1): uplift at least 90 % of the yearly aviation fuel required, per operator and Union
  airport. Art. 5(2): fuel safety justification. Art. 5(3): exemption for routes of less than
  850 km, or 1 200 km to islands without rail or road connection, on grounds (a) or (b), requested
  at least three months before application. Art. 5(5): decision at the latest one month before
  application, suspended while information is outstanding; validity at most one year.
  Art. 5(6): silence on a first request is not an authorisation; silence on a justified renewal
  request is. Art. 5(11): Commission guidelines by 1 September 2024. Art. 5(9): a repeal applies
  from the next scheduling period, or the one after if
  the next starts less than two months after publication.
* Art. 6(3): measures by the airport managing body no later than three years after the request.
* Art. 7(3): reports by 31 March 2025 and every two years thereafter.
* Art. 8(1): operators report by 31 March of each reporting year, first in 2025; Art. 8(1)(c):
  the non-tanked quantity is reported as zero if negative or at most 10 % of the fuel required.
* Art. 9(1): no claim for an identical batch under more than one greenhouse gas scheme.
  Art. 9(2): supplier information by 14 February. Art. 9(3): within 90 days of a request for an
  ended period; within 45 days of the end of an ongoing one, requested 45 days before its end.
* Art. 10: suppliers report in the Union database by 14 February, first in 2025.
* Art. 11(7), (8): the responsible Member State of a supplier; reattribution decided within six
  months and applied from the next reporting period.
* Art. 12(1): penalty rules notified by 31 December 2024. Art. 12(2): operator fine at least
  twice the yearly average price of aviation fuel per tonne times the total yearly non-tanked
  quantity; exemption for exceptional and unforeseeable circumstances. Art. 12(3): an airport
  managing body that fails to take the Art. 6(3) measures is liable to a fine (no floor).
  Art. 12(4): supplier fine
  at least twice the SAF to conventional price difference times the non-complying quantity.
  Art. 12(5): the same with the synthetic price difference, avoiding a double penalty for the
  average shares. Art. 12(6): the same for misleading information. Art. 12(8): make-up of
  shortfalls does not exonerate from the fines. Art. 12(10): revenue report by 25 September 2026
  and every five years.
* Art. 14(5), (6): labels valid at most one year; appeal to the Board of Appeal within 10 days.
* Art. 15(1): from 1 January 2025 until 31 December 2034 the minimum shares may be supplied as a
  weighted average over all Union airports. Art. 15(2): Commission assessment by 1 July 2024.
* Art. 17(1): Commission report by 1 January 2027 and every four years.
* Art. 18: entry into force on the twentieth day after publication (20 November 2023);
  application from 1 January 2024, Arts. 4, 5, 6, 8 and 10 from 1 January 2025.

## Assumptions

1. Shares are compared by cross-multiplication on quantities in one unit (tonnes, or energy
   content under Art. 4(2) when hydrogen is supplied); the unit is the caller's.
2. The synthetic average share of a period is total synthetic fuel over total aviation fuel in
   that period (a weighted average, as in Art. 15(1)).
3. Art. 4(1), second subparagraph: renewable hydrogen for aviation and low-carbon aviation fuels
   count towards both the SAF and the synthetic minimum shares.
4. Art. 4(4): the 3 % cap is 3 % of all aviation fuel supplied by the supplier across Union
   airports, rounded down.
5. Art. 15(1): the flexibility covers the synthetic sub-shares as well as the SAF share, since
   both are "minimum shares of SAF defined in Annex I".
6. Art. 5(2): the quantity tanked for fuel safety reasons (reported under Art. 8(1)(d)) is added
   to the uplift when Art. 5(1) is tested and deducted from the fineable non-tanked quantity.
   Flights covered by an Art. 5(3) exemption are left out of the inputs.
7. Art. 12(2) with Art. 8(1)(c): an airport where Art. 5(1) is met contributes zero to the total
   yearly non-tanked quantity; an airport where it is not contributes its full non-tanked
   quantity (not only the part below 90 %).
8. Art. 12(4) and (5): "the quantity of aviation fuels not complying with the minimum shares" is
   the shortfall of eligible SAF (or synthetic fuel), rounded up; "difference" is the absolute
   difference of the two prices.
9. Art. 12(5): avoiding a double penalty means deducting the quantity already fined under the
   yearly synthetic minimum from the average shortfall.
10. Art. 5(5): the suspension extends the decision deadline by the days of suspension; Art. 5(5)
    and Art. 14(5): "not exceeding one year" means an end date at most twelve months after the
    start.
11. Art. 5(1) binds reporting periods from 2025 (Art. 18, third paragraph), although the first
    Art. 8 report, in 2025, covers 2024.
-/

namespace EuLaw.Aviation.ReFuelEU

open EuLaw.Time

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 3(1): an airport within the meaning of Directive 2009/12/EC, with its traffic in the
    previous reporting period. -/
structure Airport where
  /-- Art. 3(1): passengers in the previous reporting period. -/
  passengers : Nat
  /-- Art. 3(1): freight traffic in the previous reporting period, in tonnes. -/
  freightTonnes : Nat
  /-- Art. 3(1): situated in an outermost region listed in Art. 349 TFEU. -/
  outermostRegion : Bool
  /-- Art. 2(2): treated as a Union airport by a decision of its Member State. -/
  optedIn : Bool := false
  deriving Repr

/-- Art. 3(1): a Union airport by the traffic thresholds (strictly higher than 800 000
    passengers or 100 000 tonnes of freight, outside the outermost regions). -/
def Airport.byThreshold (a : Airport) : Bool :=
  !a.outermostRegion && (decide (800000 < a.passengers) || decide (100000 < a.freightTonnes))

/-- Art. 2(2) and Art. 3(1): a Union airport, by the thresholds or by a Member State decision. -/
def Airport.isUnionAirport (a : Airport) : Bool := a.byThreshold || a.optedIn

/-- Art. 3(1): an outermost-region airport is a Union airport only by an Art. 2(2) decision. -/
theorem Airport.outermost_needs_optIn (a : Airport) (h : a.outermostRegion = true)
    (hn : a.optedIn = false) : a.isUnionAirport = false := by
  simp [Airport.isUnionAirport, Airport.byThreshold, h, hn]

/-- Art. 3(3): a person's flights departing from Union airports in the previous reporting
    period. -/
structure Operator where
  /-- Art. 3(3): commercial passenger air transport flights. -/
  passengerFlights : Nat
  /-- Art. 3(3): commercial all-cargo air transport flights. -/
  cargoFlights : Nat
  /-- Art. 2(3): the person decided to be treated as an aircraft operator. -/
  optedIn : Bool := false
  deriving Repr

/-- Art. 2(3) and Art. 3(3): an aircraft operator: at least 500 commercial passenger flights or
    52 commercial all-cargo flights, or an opt-in. -/
def Operator.isAircraftOperator (o : Operator) : Bool :=
  decide (500 ≤ o.passengerFlights) || decide (52 ≤ o.cargoFlights) || o.optedIn

/-- Art. 2(1), second subparagraph, and Art. 2(3), third sentence: a flight is covered if it is a
    commercial air transport flight, or if the operator opted in its other flights. -/
def flightCovered (commercial nonCommercialOptIn : Bool) : Bool := commercial || nonCommercialOptIn

/-- Art. 2(2), third subparagraph, and Art. 2(3), last sentence: the Member State notifies an
    opt-in at least six months before the reporting period (year `y`) from which it applies. -/
def optInNotifiedInTime (notified : Date) (y : Nat) : Bool :=
  decide (notified.addMonths 6 ≤ (⟨y, 1, 1⟩ : Date))

/-- Art. 3(22), (23): the reporting period of reporting year `y` is the preceding year. -/
def reportingPeriodOf (reportingYear : Nat) : Nat := reportingYear - 1

/-! ## Annex I: minimum shares, in basis points -/

/-- Annex I, points (a) to (f): the minimum share of SAF in year `y`, in basis points (zero
    before 2025, when Art. 4 does not yet apply under Art. 18). -/
def safShare (y : Nat) : Nat :=
  if y < 2025 then 0
  else if y < 2030 then 200
  else if y < 2035 then 600
  else if y < 2040 then 2000
  else if y < 2045 then 3400
  else if y < 2050 then 4200
  else 7000

/-- Annex I, points (b) to (f): the yearly minimum share of synthetic aviation fuels in year
    `y`, in basis points: 0,7 % in 2030-2031, 1,2 % in 2032-2033, 2,0 % in 2034, then 5 %, 10 %,
    15 % and 35 %. -/
def synthMin (y : Nat) : Nat :=
  if y < 2030 then 0
  else if y < 2032 then 70
  else if y < 2034 then 120
  else if y < 2035 then 200
  else if y < 2040 then 500
  else if y < 2045 then 1000
  else if y < 2050 then 1500
  else 3500

/-- Annex I, point (b)(i) and (ii), and Art. 4(1), second sentence: the two periods with an
    average share of synthetic aviation fuels. -/
inductive SynthPeriod where
  /-- Annex I, point (b)(i): 1 January 2030 to 31 December 2031. -/
  | p2030_2031
  /-- Annex I, point (b)(ii): 1 January 2032 to 31 December 2034. -/
  | p2032_2034
  deriving DecidableEq, Repr

/-- Annex I, point (b): the years of a period. -/
def SynthPeriod.years : SynthPeriod → List Nat
  | .p2030_2031 => [2030, 2031]
  | .p2032_2034 => [2032, 2033, 2034]

/-- Annex I, point (b): the average share of the period, in basis points (1,2 % and 2,0 %). -/
def SynthPeriod.average : SynthPeriod → Nat
  | .p2030_2031 => 120
  | .p2032_2034 => 200

/-- Annex I: the SAF share never decreases over time. -/
theorem safShare_mono {a b : Nat} (h : a ≤ b) : safShare a ≤ safShare b := by
  unfold safShare
  repeat' split
  all_goals omega

/-- Annex I: the synthetic yearly minimum never decreases over time. -/
theorem synthMin_mono {a b : Nat} (h : a ≤ b) : synthMin a ≤ synthMin b := by
  unfold synthMin
  repeat' split
  all_goals omega

/-- Annex I: the synthetic minimum is part of ("of which") the SAF share. -/
theorem synthMin_le_safShare (y : Nat) : synthMin y ≤ safShare y := by
  unfold synthMin safShare
  repeat' split
  all_goals omega

/-- Annex I: the share reaches 70 % from 2050 and stays there. -/
theorem safShare_from_2050 (y : Nat) (h : 2050 ≤ y) :
    safShare y = 7000 ∧ synthMin y = 3500 := by
  unfold safShare synthMin
  repeat' split
  all_goals omega

/-- Annex I, point (b): in each period, the average share is at least every yearly minimum of
    the period. -/
theorem average_ge_yearly (p : SynthPeriod) :
    (p.years.all fun y => decide (synthMin y ≤ p.average)) = true := by
  cases p <;> decide

/-! ## Art. 4: supply and eligible SAF -/

/-- Art. 3(7) to (18) and Art. 4(1): the kind of a batch of aviation fuel. -/
inductive FuelKind where
  /-- Art. 3(12): synthetic aviation fuels (RFNBO). -/
  | synthetic
  /-- Art. 3(8)(a): advanced biofuels. -/
  | advancedBiofuel
  /-- Art. 3(8)(b): biofuels from Annex IX Part B feedstock. -/
  | annexIXBBiofuel
  /-- Art. 3(8)(c): other biofuels, not from food and feed crops, meeting Arts. 29 and 30. -/
  | otherBiofuel
  /-- Art. 3(9): recycled carbon aviation fuels. -/
  | recycledCarbon
  /-- Art. 3(16) and Art. 4(1)(a): renewable hydrogen for aviation. -/
  | renewableHydrogen
  /-- Art. 3(18) and Art. 4(1)(b): low-carbon aviation fuels. -/
  | lowCarbon
  /-- Art. 3(14): conventional aviation fuels. -/
  | conventional
  deriving DecidableEq, Repr

/-- Art. 4(4): the biofuels subject to the 3 % cap. -/
def FuelKind.isCapped : FuelKind → Bool
  | .otherBiofuel => true
  | _ => false

/-- Art. 4(1) and Assumption 3: kinds counting towards the synthetic minimum shares. -/
def FuelKind.isSyntheticLike : FuelKind → Bool
  | .synthetic | .renewableHydrogen | .lowCarbon => true
  | _ => false

/-- Art. 4(5): feedstocks named in the exclusion. -/
inductive Feedstock where
  | foodAndFeedCrops
  | intermediateCrops
  | palmFattyAcidDistillate
  | palmOrSoyDerived
  | soapStock
  | other
  deriving DecidableEq, Repr

/-- Art. 4(5), first subparagraph: the excluded feedstocks. -/
def Feedstock.excluded : Feedstock → Bool
  | .other => false
  | _ => true

/-- Art. 4 and Art. 3(10): a batch supplied in a reporting period. -/
structure Batch where
  /-- Art. 3(7) to (18): the kind of fuel. -/
  kind : FuelKind
  /-- Art. 4(5): the feedstock. -/
  feedstock : Feedstock := .other
  /-- Art. 4(5), second subparagraph: the feedstock is in Annex IX to Directive 2018/2001 and
      the conditions there are met. -/
  inAnnexIX : Bool := false
  /-- Quantity (Assumption 1). -/
  qty : Nat
  deriving Repr

/-- Art. 4(1) and (5): the batch counts towards the minimum shares. -/
def Batch.counts (b : Batch) : Bool :=
  b.kind != .conventional && !(b.feedstock.excluded && !b.inAnnexIX)

/-- Helper for Art. 4: total quantity of a list of batches. -/
def qtySum : List Batch → Nat
  | [] => 0
  | b :: l => b.qty + qtySum l

/-- Art. 4(4) and Assumption 4: the cap on capped biofuels, 3 % of all aviation fuel supplied. -/
def cappedBiofuelLimit (totalFuel : Nat) : Nat := 300 * totalFuel / 10000

/-- Art. 4(1), (4), (5): eligible SAF: counted batches, capped biofuels limited to 3 %. -/
def eligibleSaf (totalFuel : Nat) (bs : List Batch) : Nat :=
  qtySum (bs.filter fun b => b.counts && !b.kind.isCapped) +
    min (qtySum (bs.filter fun b => b.counts && b.kind.isCapped)) (cappedBiofuelLimit totalFuel)

/-- Art. 4(1) and Assumption 3: eligible synthetic fuel. -/
def eligibleSynthetic (bs : List Batch) : Nat :=
  qtySum (bs.filter fun b => b.counts && b.kind.isSyntheticLike)

/-- Art. 4(4): capped biofuels never add more than 3 % of the fuel supplied. -/
theorem eligibleSaf_le (totalFuel : Nat) (bs : List Batch) :
    eligibleSaf totalFuel bs ≤
      qtySum (bs.filter fun b => b.counts && !b.kind.isCapped) + cappedBiofuelLimit totalFuel := by
  unfold eligibleSaf
  exact Nat.add_le_add_left (Nat.min_le_right _ _) _

/-- Art. 4(5): an excluded feedstock outside Annex IX never counts. -/
theorem excluded_not_counted (b : Batch) (h : b.feedstock.excluded = true)
    (hn : b.inAnnexIX = false) : b.counts = false := by
  simp [Batch.counts, h, hn]

/-- Art. 4(1): aviation fuel made available at one Union airport (or, under Art. 15, across all
    of them) in a reporting period, with its eligible SAF and synthetic parts. -/
structure Supply where
  /-- All aviation fuel made available (Assumption 1). -/
  total : Nat
  /-- Eligible SAF, synthetic fuel included. -/
  saf : Nat
  /-- Eligible synthetic aviation fuel. -/
  synthetic : Nat
  deriving Repr

/-- Art. 4(1) and Annex I (Assumption 1): `qty` is at least `share` basis points of `total`. -/
def meetsShare (share qty total : Nat) : Bool := decide (share * total ≤ qty * 10000)

/-- Art. 4(1): the minimum share of SAF of year `y` is met. -/
def Supply.meetsSaf (y : Nat) (s : Supply) : Bool := meetsShare (safShare y) s.saf s.total

/-- Art. 4(1): the yearly minimum share of synthetic aviation fuels of year `y` is met. -/
def Supply.meetsSynth (y : Nat) (s : Supply) : Bool := meetsShare (synthMin y) s.synthetic s.total

/-- Art. 4(1), first sentence: both yearly minimum shares are met. -/
def Supply.compliant (y : Nat) (s : Supply) : Bool := s.meetsSaf y && s.meetsSynth y

/-- Art. 15(1): adding the supplies of two airports. -/
def Supply.add (a b : Supply) : Supply :=
  ⟨a.total + b.total, a.saf + b.saf, a.synthetic + b.synthetic⟩

/-- Art. 15(1): the supply aggregated over all Union airports. -/
def sumSupply : List Supply → Supply
  | [] => ⟨0, 0, 0⟩
  | s :: l => s.add (sumSupply l)

/-- Helper for Art. 15: meeting a share at two airports means meeting it on the sum. -/
theorem meetsShare_add {sh q1 t1 q2 t2 : Nat} (h1 : meetsShare sh q1 t1 = true)
    (h2 : meetsShare sh q2 t2 = true) : meetsShare sh (q1 + q2) (t1 + t2) = true := by
  simp only [meetsShare, decide_eq_true_eq] at *
  rw [Nat.mul_add, Nat.add_mul]
  exact Nat.add_le_add h1 h2

/-- Helper for Art. 15: compliance is preserved by adding supplies. -/
theorem Supply.compliant_add (y : Nat) {a b : Supply} (ha : a.compliant y = true)
    (hb : b.compliant y = true) : (a.add b).compliant y = true := by
  simp only [Supply.compliant, Supply.meetsSaf, Supply.meetsSynth, Supply.add,
    Bool.and_eq_true] at ha hb ⊢
  exact ⟨meetsShare_add ha.1 hb.1, meetsShare_add ha.2 hb.2⟩

/-- Art. 15(1): compliance at every airport implies compliance of the weighted average. -/
theorem sumSupply_compliant (y : Nat) :
    ∀ l : List Supply, l.all (·.compliant y) = true → (sumSupply l).compliant y = true
  | [], _ => by
    simp [sumSupply, Supply.compliant, Supply.meetsSaf, Supply.meetsSynth, meetsShare]
  | s :: l, h => by
    simp only [List.all_cons, Bool.and_eq_true] at h
    simp only [sumSupply]
    exact Supply.compliant_add y h.1 (sumSupply_compliant y l h.2)

/-! ## Art. 15: flexibility mechanism -/

/-- Art. 15(1): the weighted-average derogation is available for reporting periods 2025 to
    2034. -/
def flexibilityApplies (y : Nat) : Bool := decide (2025 ≤ y) && decide (y ≤ 2034)

/-- Art. 4(1) and Art. 15(1) (Assumption 5): a supplier's compliance with the yearly minimum
    shares, per Union airport, or as a weighted average from 2025 to 2034. -/
def supplierCompliant (y : Nat) (airports : List Supply) : Bool :=
  if flexibilityApplies y then (sumSupply airports).compliant y
  else airports.all (·.compliant y)

/-- Art. 15(1): the flexibility only relaxes: per-airport compliance always suffices. -/
theorem perAirport_suffices (y : Nat) (l : List Supply) (h : l.all (·.compliant y) = true) :
    supplierCompliant y l = true := by
  unfold supplierCompliant
  split
  · exact sumSupply_compliant y l h
  · exact h

/-- Art. 15(1): after 2034, compliance is per Union airport again. -/
theorem no_flexibility_after_2034 (y : Nat) (h : 2034 < y) (l : List Supply) :
    supplierCompliant y l = l.all (·.compliant y) := by
  have : flexibilityApplies y = false := by
    simp [flexibilityApplies]; omega
  simp [supplierCompliant, this]

/-- Art. 15(2): the Commission's assessment of the flexibility mechanism, by 1 July 2024. -/
def flexibilityReviewDue : Date := ⟨2024, 7, 1⟩

/-! ## Synthetic average shares (Art. 4(1), second sentence, Annex I point (b)) -/

/-- Art. 4(1), second sentence, and Assumption 2: the average share of the period is met on
    the supplies of its years. -/
def periodAverageMet (p : SynthPeriod) (years : List Supply) : Bool :=
  meetsShare p.average (sumSupply years).synthetic (sumSupply years).total

/-- Annex I, point (b)(i): meeting the 0,7 % yearly minimum in 2030 and 2031 does not meet the
    1,2 % average (counterexample). -/
theorem yearly_minimum_not_average :
    (Supply.mk 1000 60 7).compliant 2030 = true ∧ (Supply.mk 1000 60 7).compliant 2031 = true ∧
      periodAverageMet .p2030_2031 [⟨1000, 60, 7⟩, ⟨1000, 60, 7⟩] = false := by
  decide

/-! ## Shortfalls and make-up (Art. 4(7), Art. 12(8)) -/

/-- Art. 4(1) and Assumption 8: the quantity a share requires, rounded up. -/
def requiredQty (share total : Nat) : Nat := (share * total + 9999) / 10000

/-- Art. 4(7), Art. 12(4), (5), (8): the shortfall from a share (the ETS shortfall arithmetic). -/
def shareShortfall (share qty total : Nat) : Nat :=
  EuLaw.Climate.Compliance.shortfall (requiredQty share total) qty

/-- Art. 4(1), (7): no shortfall exactly when the share is met. -/
theorem shareShortfall_eq_zero_iff (share qty total : Nat) :
    shareShortfall share qty total = 0 ↔ meetsShare share qty total = true := by
  simp only [shareShortfall, EuLaw.Climate.Compliance.shortfall, requiredQty, meetsShare,
    decide_eq_true_eq]
  generalize share * total = a
  omega

/-- Art. 4(7) and Art. 12(8), first subparagraph: the next period's quantity includes the
    shortfall. -/
def carriedRequirement (nextRequired shortfallNow : Nat) : Nat :=
  EuLaw.Climate.Compliance.nextYearObligation nextRequired shortfallNow

/-- Art. 4(7) and Art. 12(8): kinds of shortfall with their own make-up rule. -/
inductive ShortfallKind where
  /-- Art. 12(8), first subparagraph: a yearly minimum share. -/
  | yearly
  /-- Art. 12(8)(a): the synthetic average of 2030-2031. -/
  | average2030_2031
  /-- Art. 12(8)(b): the synthetic average of 2032-2034. -/
  | average2032_2034
  deriving DecidableEq, Repr

/-- Art. 4(7) and Art. 12(8): last day to make up a shortfall of reporting period `y`. -/
def makeUpBy : ShortfallKind → Nat → Date
  | .yearly, y => ⟨y + 1, 12, 31⟩
  | .average2030_2031, _ => ⟨2034, 12, 31⟩
  | .average2032_2034, _ => ⟨2035, 12, 31⟩

/-! ## Art. 5: anti-tankering -/

/-- Art. 5 and Art. 3(24), (25): one aircraft operator at one Union airport in a reporting
    period, in tonnes (Assumption 6: exempted flights left out). -/
structure Uplift where
  /-- Art. 3(24): yearly aviation fuel required (trip and taxi fuel). -/
  required : Nat
  /-- Art. 3(25): actual fuel uplifted. -/
  uplifted : Nat
  /-- Art. 5(2) and Art. 8(1)(d): quantity tanked for fuel safety reasons. -/
  safetyTanked : Nat := 0
  deriving Repr

/-- Art. 5(1): uplift is at least 90 % of the yearly aviation fuel required. -/
def Uplift.meets90 (u : Uplift) : Bool := decide (9 * u.required ≤ 10 * u.uplifted)

/-- Art. 5(1), (2) and Assumption 6: the refuelling obligation, the safety quantity counted. -/
def Uplift.compliant (u : Uplift) : Bool :=
  decide (9 * u.required ≤ 10 * (u.uplifted + u.safetyTanked))

/-- Art. 3(25): the yearly non-tanked quantity (a negative difference is zero, Art. 8(1)(c)). -/
def Uplift.nonTanked (u : Uplift) : Nat := u.required - u.uplifted

/-- Art. 8(1)(c): the reported non-tanked quantity, zero if at most 10 % of the fuel required. -/
def Uplift.reportedNonTanked (u : Uplift) : Nat :=
  if 10 * u.nonTanked ≤ u.required then 0 else u.nonTanked

/-- Art. 5(1) and Art. 8(1)(c): the reported quantity is zero exactly when 90 % is uplifted. -/
theorem Uplift.reported_zero_iff (u : Uplift) : u.reportedNonTanked = 0 ↔ u.meets90 = true := by
  unfold Uplift.reportedNonTanked Uplift.nonTanked Uplift.meets90
  split
  next hc => constructor <;> intro hx <;> simp only [decide_eq_true_eq] at * <;> omega
  next hc => constructor <;> intro hx <;> simp only [decide_eq_true_eq] at * <;> omega

/-- Art. 5(2): the safety quantity can only help. -/
theorem Uplift.meets90_compliant (u : Uplift) (h : u.meets90 = true) : u.compliant = true := by
  simp only [Uplift.meets90, Uplift.compliant, decide_eq_true_eq] at *
  omega

/-- Art. 12(2) with Assumptions 6 and 7: the non-tanked quantity counted for the fine. -/
def Uplift.fineable (u : Uplift) : Nat :=
  if u.compliant then 0 else u.nonTanked - u.safetyTanked

/-- Art. 3(26): the total yearly non-tanked quantity over all Union airports. -/
def totalNonTanked : List Uplift → Nat
  | [] => 0
  | u :: l => u.fineable + totalNonTanked l

/-- Art. 3(26) and Art. 12(2): no non-tanked quantity when every airport complies. -/
theorem totalNonTanked_zero :
    ∀ l : List Uplift, l.all (·.compliant) = true → totalNonTanked l = 0
  | [], _ => rfl
  | u :: l, h => by
    simp only [List.all_cons, Bool.and_eq_true] at h
    simp [totalNonTanked, Uplift.fineable, h.1, totalNonTanked_zero l h.2]

/-- Art. 5(1) and Assumption 11: the refuelling obligation applies to reporting periods from
    2025. -/
def refuellingApplies (y : Nat) : Bool := decide (2025 ≤ y)

/-! ## Art. 5(3) to (9): exemptions -/

/-- Art. 5(3), second subparagraph: the grounds of an exemption. -/
inductive ExemptionGround where
  /-- Art. 5(3)(a): serious and recurrent operational difficulties in refuelling. -/
  | operationalDifficulties
  /-- Art. 5(3)(b): structural supply difficulties from the airport's geography. -/
  | structuralSupply
  deriving DecidableEq, Repr

/-- Art. 5(3): a request for a temporary exemption for one route. -/
structure ExemptionRequest where
  /-- Art. 5(3): great circle distance of the route. -/
  routeKm : Nat
  /-- Art. 5(3): the route connects with an island airport without rail or road connection. -/
  islandNoSurfaceLink : Bool
  /-- Art. 5(3)(a) or (b): the ground invoked, if any. -/
  ground : Option ExemptionGround
  /-- Art. 5(3): date of the request. -/
  requested : Date
  /-- Art. 5(3): envisaged date of application. -/
  application : Date
  /-- Art. 5(6): request to renew an existing exemption. -/
  renewal : Bool := false
  deriving Repr

/-- Art. 5(3): the distance limit, 850 km or 1 200 km for island routes. -/
def ExemptionRequest.distanceLimit (r : ExemptionRequest) : Nat :=
  if r.islandNoSurfaceLink then 1200 else 850

/-- Art. 5(3): the request is admissible: route less than the limit, a ground, made at least
    three months before the envisaged application. -/
def ExemptionRequest.admissible (r : ExemptionRequest) : Bool :=
  decide (r.routeKm < r.distanceLimit) && r.ground.isSome &&
    decide (r.requested.addMonths 3 ≤ r.application)

/-- Art. 5(3): no route of 1 200 km or more is ever exempted. -/
theorem ExemptionRequest.long_route_inadmissible (r : ExemptionRequest) (h : 1200 ≤ r.routeKm) :
    r.admissible = false := by
  have hl : r.distanceLimit ≤ 1200 := by
    cases hi : r.islandNoSurfaceLink <;> simp [ExemptionRequest.distanceLimit, hi]
  have : ¬ r.routeKm < r.distanceLimit := by omega
  simp [ExemptionRequest.admissible, this]

/-- Art. 5(5) and Assumption 10: the decision is in time: at the latest one month before the
    envisaged application, extended by the days of suspension. -/
def decisionInTime (decision application : Date) (suspendedDays : Nat) : Bool :=
  decide (decision.addMonths 1 ≤ application.addDays suspendedDays)

/-- Art. 5(6): the outcome of a request. -/
inductive Outcome where
  | authorised
  | rejected
  deriving DecidableEq, Repr

/-- Art. 5(6): the effect of silence: a justified renewal request is authorised, a first
    request is not. -/
def silenceOutcome (r : ExemptionRequest) (justified : Bool) : Outcome :=
  if r.renewal && justified then .authorised else .rejected

/-- Art. 5(6), second sentence: silence on a first request never authorises. -/
theorem silence_first_request (r : ExemptionRequest) (h : r.renewal = false) (j : Bool) :
    silenceOutcome r j = .rejected := by
  simp [silenceOutcome, h]

/-- Art. 5(5), second subparagraph, Art. 14(5) and Assumption 10: a validity of at most one
    year. -/
def validityOk (start finish : Date) : Bool := decide (finish ≤ start.addMonths 12)

/-- Art. 5(9): the scheduling period after a given one (Art. 2(d) of Regulation 95/93). -/
def followingSeason : Slots.Season → Slots.Season
  | .summer y => .winter y
  | .winter y => .summer (y + 1)

/-- Art. 5(9): the scheduling period from which a repeal decision published on `pub` applies:
    the next one, or the following one if the next starts less than two months after
    publication. -/
def repealStart (pub : Date) : Slots.Season :=
  let next := followingSeason (Slots.Season.ofDate pub)
  if next.start < pub.addMonths 2 then followingSeason next else next

/-- Art. 5(11): the Commission adopts guidelines on the exemptions by 1 September 2024. -/
def exemptionGuidelinesDue : Date := ⟨2024, 9, 1⟩

/-! ## Arts. 6 to 11: deadlines and attribution -/

/-- Art. 6(3): the airport managing body takes the measures no later than three years after
    the competent authority's request. -/
def airportMeasuresDue (request : Date) : Date := request.addMonths 36

/-- Art. 7(3): the `k`-th report on hydrogen and electricity projects (k = 0 in 2025). -/
def hydrogenReportDue (k : Nat) : Date := ⟨2025 + 2 * k, 3, 31⟩

/-- Art. 8(1): the aircraft operator's report for reporting year `y`. -/
def operatorReportDue (y : Nat) : Date := ⟨y, 3, 31⟩

/-- Art. 9(2) and Art. 10: supplier information to operators and the Union database. -/
def supplierInfoDue (y : Nat) : Date := ⟨y, 2, 14⟩

/-- Art. 8(1), Art. 10 and Art. 18: reports are due from reporting year 2025. -/
def reportingDueIn (y : Nat) : Bool := decide (2025 ≤ y)

/-- Art. 9(2) and Art. 8(1): suppliers inform operators before operators report. -/
theorem supplierInfo_before_operatorReport (y : Nat) (hy : 1 ≤ y) :
    supplierInfoDue y < operatorReportDue y := by
  show (supplierInfoDue y).toDays < (operatorReportDue y).toDays
  apply Date.toDays_lt_of_key_lt
  · show 1 ≤ y ∧ 1 ≤ 2 ∧ 2 ≤ 12 ∧ 1 ≤ 14 ∧ 14 ≤ daysInMonth y 2
    refine ⟨hy, by decide, by decide, by decide, ?_⟩
    unfold daysInMonth
    split <;> (try split) <;> omega
  · show 1 ≤ y ∧ 1 ≤ 3 ∧ 3 ≤ 12 ∧ 1 ≤ 31 ∧ 31 ≤ daysInMonth y 3
    refine ⟨hy, by decide, by decide, by decide, ?_⟩
    simp [daysInMonth]
  · show y * 10000 + 2 * 100 + 14 < y * 10000 + 3 * 100 + 31
    omega

/-- Art. 9(3): information on an ended period, within 90 days of the request. -/
def infoDueEndedPeriod (request : Date) : Date := request.addDays 90

/-- Art. 9(3) (as corrected by C2): information on an ongoing period, within 45 days of its
    end. -/
def infoDueOngoingPeriod (periodEnd : Date) : Date := periodEnd.addDays 45

/-- Art. 9(3) (as corrected by C2): the operator endeavours to request at least 45 days before
    the end of the period. -/
def requestTimely (request periodEnd : Date) : Bool := decide (request.addDays 45 ≤ periodEnd)

/-- Art. 9(1): a claim of benefits for a batch under a greenhouse gas scheme. -/
structure Claim where
  /-- Art. 3(10): batch number. -/
  batch : Nat
  /-- Art. 3(27): the scheme. -/
  scheme : Nat
  deriving Repr

/-- Art. 9(1): no batch is claimed under more than one greenhouse gas scheme. -/
def noDoubleClaim (cs : List Claim) : Bool :=
  cs.all fun c => cs.all fun d => c.batch != d.batch || c.scheme == d.scheme

/-- Art. 11(7), (8): the responsible Member State of a supplier: that of its principal place of
    business, else that where it supplied the most aviation fuel in 2023 or its first year. -/
def responsibleState {α : Type} (principalPlace : Option α) (mostSupplied : α) : α :=
  principalPlace.getD mostSupplied

/-- Art. 11(8), second subparagraph: the reattribution decision within six months. -/
def reattributionDecisionDue (request : Date) : Date := request.addMonths 6

/-- Art. 11(8), second subparagraph: a reattribution applies from the next reporting period. -/
def reattributionAppliesFrom (decision : Date) : Date := ⟨decision.year + 1, 1, 1⟩

/-! ## Art. 12: fines (floors, in euro cents) -/

/-- Art. 12(4) to (6) and Assumption 8: the difference between two prices per tonne. -/
def priceGap (a b : Nat) : Nat := if a ≤ b then b - a else a - b

/-- Art. 12(2): floor of the operator's fine: twice the yearly average price of aviation fuel
    per tonne times the total yearly non-tanked quantity; none if exceptional and unforeseeable
    circumstances are proven. -/
def antiTankeringFineFloor (fuelPricePerTonne totalNonTankedT : Nat) (exceptional : Bool) : Nat :=
  if exceptional then 0 else 2 * fuelPricePerTonne * totalNonTankedT

/-- Art. 12(4): floor of the supplier's fine for the SAF share. -/
def safFineFloor (safPrice convPrice shortfallT : Nat) : Nat :=
  2 * priceGap safPrice convPrice * shortfallT

/-- Art. 12(5): floor of the supplier's fine for the synthetic yearly minimum. -/
def synthFineFloor (synthPrice convPrice shortfallT : Nat) : Nat :=
  2 * priceGap synthPrice convPrice * shortfallT

/-- Art. 12(5), last sentence, and Assumption 9: floor of the fine for the synthetic average,
    net of the quantity already fined under the yearly minimum. -/
def averageFineFloor (synthPrice convPrice averageShortfallT alreadyFinedT : Nat) : Nat :=
  2 * priceGap synthPrice convPrice * (averageShortfallT - alreadyFinedT)

/-- Art. 12(6): floor of the fine for misleading or inaccurate information. -/
def misinformationFineFloor (safPrice convPrice misreportedT : Nat) : Nat :=
  2 * priceGap safPrice convPrice * misreportedT

/-- Art. 12(2): the floor grows with the non-tanked quantity. -/
theorem antiTankeringFineFloor_mono (p : Nat) {a b : Nat} (h : a ≤ b) (e : Bool) :
    antiTankeringFineFloor p a e ≤ antiTankeringFineFloor p b e := by
  unfold antiTankeringFineFloor
  split
  · exact Nat.le_refl 0
  · exact Nat.mul_le_mul_left _ h

/-- Art. 12(2) and Art. 5(1): no fine floor when every airport complies. -/
theorem antiTankering_no_fine (p : Nat) (l : List Uplift) (h : l.all (·.compliant) = true)
    (e : Bool) : antiTankeringFineFloor p (totalNonTanked l) e = 0 := by
  simp [antiTankeringFineFloor, totalNonTanked_zero l h]

/-- Art. 12(4): the floor grows with the shortfall. -/
theorem safFineFloor_mono (s c : Nat) {a b : Nat} (h : a ≤ b) :
    safFineFloor s c a ≤ safFineFloor s c b :=
  Nat.mul_le_mul_left _ h

/-- Art. 12(5), last sentence: the average fine floor never exceeds the undeducted one. -/
theorem averageFineFloor_le (s c a f : Nat) :
    averageFineFloor s c a f ≤ synthFineFloor s c a :=
  Nat.mul_le_mul_left _ (Nat.sub_le _ _)

/-- Art. 12(4) and Art. 4(1): no SAF fine floor when the share is met. -/
theorem safFineFloor_zero_of_compliant (y : Nat) (s : Supply) (h : s.meetsSaf y = true)
    (sp cp : Nat) : safFineFloor sp cp (shareShortfall (safShare y) s.saf s.total) = 0 := by
  have : shareShortfall (safShare y) s.saf s.total = 0 :=
    (shareShortfall_eq_zero_iff _ _ _).2 h
  simp [safFineFloor, this]

/-- Art. 12(3) with Art. 6(3): the airport managing body is liable to a fine (the Regulation
    sets no floor) when it has not taken the measures by the deadline. -/
def airportBodyLiable (request asOf : Date) (measuresTaken : Bool) : Bool :=
  !measuresTaken && decide (airportMeasuresDue request < asOf)

/-- Art. 12(1): notification of the penalty rules by 31 December 2024. -/
def penaltyRulesNotification : Date := ⟨2024, 12, 31⟩

/-- Art. 12(10), third subparagraph: the `k`-th report on fine revenues (k = 0 in 2026). -/
def revenueReportDue (k : Nat) : Date := ⟨2026 + 5 * k, 9, 25⟩

/-! ## Arts. 14, 17 and 18 -/

/-- Art. 14(6), fourth subparagraph: appeal to the Board of Appeal within 10 days of
    notification. -/
def labelAppealDeadline (notification : Date) : Date := notification.addDays 10

/-- Art. 17(1): the `k`-th Commission report (k = 0 by 1 January 2027). -/
def commissionReportDue (k : Nat) : Date := ⟨2027 + 4 * k, 1, 1⟩

/-- Art. 18: publication in the Official Journal, 31 October 2023. -/
def published : Date := ⟨2023, 10, 31⟩

/-- Art. 18, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2023, 11, 20⟩

/-- Art. 18, first paragraph: 20 November 2023. -/
theorem inForce_eq : Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 18, second and third paragraphs: the date from which article `n` applies. -/
def articleAppliesFrom (n : Nat) : Date :=
  if n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 8 ∨ n = 10 then ⟨2025, 1, 1⟩ else ⟨2024, 1, 1⟩

/-- Art. 18 and Annex I: no share is due before Art. 4 applies. -/
theorem no_share_before_2025 (y : Nat) (h : y < 2025) : safShare y = 0 ∧ synthMin y = 0 := by
  unfold safShare synthMin
  repeat' split
  all_goals omega

end EuLaw.Aviation.ReFuelEU
