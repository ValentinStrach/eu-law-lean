import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Air transport statistics under Regulation (EC) No 437/2003

The Member State reports to Eurostat for each Community airport in its territory.
Given traffic for a reference year, `category` and `schedule` determine the tables.
For a time series, `classification?` checks a proposed reference basis, since the
year depends on the category itself. `deadline` runs from the end of each observation.

* [Regulation (EC) No 437/2003](https://eur-lex.europa.eu/eli/reg/2003/437/oj),
  OJ L 66, 11.3.2003, p. 1. [Consolidated 1 July 2013](https://eur-lex.europa.eu/eli/reg/2003/437/2013-07-01/eng)
  (02003R0437-20130701), including 1358/2003, 546/2005, 1791/2006, 219/2009 and 517/2013.
* [Commission Regulation (EC) No 1358/2003](https://eur-lex.europa.eu/eli/reg/2003/1358/oj),
  [consolidated 1 July 2013](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02003R1358-20130701),
  Art. 1 and Annex I.I (categories and years), Arts. 2 and 3 and Annex II
  (files and dissemination). Its Art. 4 replaced both annexes of 437/2003.

The airport's territorial status, including any Art. 2 issue, is an input. Use
`scheduleFor?` to check scope and reference basis together. Functions that receive a
category directly assume an in-scope airport with that classification. The model
does not reproduce the airport lists, individual derogation decisions, record encodings,
national collection methods or committee procedures. The ordinary schedule does not
apply any expired derogation. The historical relief test concerns eligibility only.
-/

namespace EuLaw.Transport.AirStatistics

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Art. 12. Publication in OJ L 66 on 11 March 2003 starts the twenty-day period. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2003, 3, 11⟩ (some .twentiethDay)

/-- Art. 7(3). The first observation starts before entry into force. -/
def firstObservation : Date := ⟨2003, 1, 1⟩

/-- Art. 1 and Annex II, point 1. The site in Treaty territory must be intended at least
in part for aircraft operations and open to commercial air services. -/
structure Airport where
  inMemberStateTreatyTerritory : Bool
  intendedForAircraft : Bool
  openToCommercialServices : Bool

/-- Arts. 1 and 3(2), Annex II, point 1. The territorial condition is relative to the
reporting Member State. -/
def Airport.inScope (a : Airport) : Bool :=
  a.inMemberStateTreatyTerritory && a.intendedForAircraft && a.openToCommercialServices

/-- Art. 1 and Annexes I and II, points 2, 4, 19 and 20. State flights include flights
declared as such. Surface legs remain excluded even with a flight code or air waybill.
The two general aviation cases represent completed civil take-offs and landings. -/
inductive Operation where
  | commercialService | commercialGeneral | nonCommercialGeneral
  | stateFlight | surface | touchAndGo | overshoot | unsuccessfulApproach
  deriving DecidableEq, Repr

/-- Arts. 3(1) and 7(2), Annex I.A to C. A1 records flight stages, B1 on-flight
origins and destinations, and C1 airport totals. -/
inductive Table where
  | a1 | b1 | c1
  deriving DecidableEq, Repr

/-- Art. 3(1)(a) to (e), Annex I.A to C and Annex II, points 10 to 20.
On-board counts include direct transit at both arrival and departure. The carried
and loaded/unloaded counts exclude direct transit. Both cargo fields use tonnes. -/
inductive Measure where
  | onBoard | cargoOnBoard | flights | availableSeats
  | carried | cargoHandled | directTransit | commercialMovements | allMovements
  deriving DecidableEq, Repr

/-- Art. 3(1), Annex I.A to C. The quantitative fields in each table. -/
def measures : Table → List Measure
  | .a1 => [.onBoard, .cargoOnBoard, .flights, .availableSeats]
  | .b1 => [.carried, .cargoHandled]
  | .c1 => [.carried, .directTransit, .cargoHandled, .commercialMovements, .allMovements]

/-- Art. 1 and Annex I.A to C. Only the two C1 movement totals extend beyond
commercial air services. Annex II, point 20 excludes unsuccessful approaches,
overshoots and touch-and-go operations from the total. -/
def included (a : Airport) (op : Operation) (t : Table) (m : Measure) : Bool :=
  a.inScope && decide (m ∈ measures t) &&
    match op with
    | .commercialService => true
    | .commercialGeneral => decide (m = .commercialMovements ∨ m = .allMovements)
    | .nonCommercialGeneral => decide (m = .allMovements)
    | _ => false

/-- Art. 1 and Annex I.C. Non-commercial general aviation contributes exclusively
to the all-aircraft total in C1. -/
theorem nonCommercial_iff (a : Airport) (t : Table) (m : Measure) :
    included a .nonCommercialGeneral t m = true ↔
      a.inScope = true ∧ t = .c1 ∧ m = .allMovements := by
  cases t <;> cases m <;> simp [included, measures]

/-- Art. 3(2) and Annex II, points 3 and 16 to 18. Annual commercial-service totals.
Carried passengers include transfers joining or leaving a flight. Passengers continuing
in direct transit are counted once separately. Loaded and unloaded freight and mail
include express consignments and diplomatic bags, excluding passenger baggage and
direct transit cargo. Kilograms allow fractions of a tonne in the input. -/
structure Traffic where
  carried : Nat
  directTransit : Nat
  freightKg : Nat
  mailKg : Nat
  deriving Repr

/-- Art. 3(2), Annex II, point 3. One passenger or 100 kg makes one passenger unit.
Use hundredths of a unit to preserve the strict threshold even for a single extra kg. -/
def Traffic.hundredths (x : Traffic) : Nat :=
  100 * (x.carried + x.directTransit) + x.freightKg + x.mailKg

/-- Art. 3(2), Annex II, point 3. Any split of one tonne between freight and mail
has exactly the threshold effect of ten passengers. -/
theorem tonne_eq_ten (x : Traffic) (f m : Nat) (h : f + m = 1000) :
    ({ x with freightKg := x.freightKg + f, mailKg := x.mailKg + m }).hundredths =
      ({ x with carried := x.carried + 10 }).hundredths := by
  simp only [Traffic.hundredths]
  omega

/-- Art. 3(2) to (5) with Reg. 1358/2003, Art. 1 and Annex I.I. -/
inductive Category where
  | cat0 | cat1 | cat2 | cat3
  deriving DecidableEq, Repr

/-- Art. 3(2) and (3), Reg. 1358/2003, Annex I.I. Occasional commercial traffic
ends at 15,000 units. The annual-only band includes both endpoints. -/
def category (x : Traffic) : Category :=
  if x.hundredths < 100 * 15000 then .cat0
  else if x.hundredths ≤ 100 * 150000 then .cat1
  else if x.hundredths < 100 * 1500000 then .cat2
  else .cat3

/-- Art. 3(4) and Reg. 1358/2003, Annex I.I. The upper category begins exactly
where the historical three-year relief ceases to be available by size. -/
theorem category3_iff (x : Traffic) :
    category x = .cat3 ↔ 100 * 1500000 ≤ x.hundredths := by
  unfold category
  split
  · simp
    omega
  split
  · simp
    omega
  split <;> simp <;> omega

/-- Reg. 1358/2003, Art. 1 and Annex I.I. The ordinary reference years differ for
categories 0 to 2 and category 3. A decline offers a third, optional basis. -/
inductive Basis where
  | lowerCategories | topCategory | afterDecline
  deriving DecidableEq, Repr

/-- Art. 3(2) and (3), Reg. 1358/2003, Annex I.I. Check a candidate basis for year N.
The top category used 2001 for N = 2003 and 2003 for N = 2004. For a strict decline
from N-2 to N-1 the airport may instead use N-1. The text gives no tie-break for
different qualifying bases, so this function checks each without imposing priority. -/
def classification? (traffic : Nat → Traffic) (n : Nat) (basis : Basis) : Option Category :=
  if n < firstObservation.year then none
  else
    match basis with
    | .lowerCategories =>
      let c := category (traffic (n - 2))
      if c = .cat3 then none else some c
    | .topCategory =>
      let yr := if n = 2003 then 2001 else if n = 2004 then 2003 else n
      if category (traffic yr) = .cat3 then some .cat3 else none
    | .afterDecline =>
      if (traffic (n - 1)).hundredths < (traffic (n - 2)).hundredths
      then some (category (traffic (n - 1))) else none

/-- Reg. 1358/2003, Art. 1 and Annex I.I. Equal traffic never permits the optional
switch to the intervening year, even when both years give the same category. -/
theorem decline_iff (traffic : Nat → Traffic) (n : Nat) (hn : firstObservation.year ≤ n) :
    (classification? traffic n .afterDecline).isSome = true ↔
      (traffic (n - 1)).hundredths < (traffic (n - 2)).hundredths := by
  simp [classification?, Nat.not_lt.mpr hn]

/-- Art. 3(2) and (3), Annex I.A to C. C1 is annual only in category 1.
The general C1 heading specifies a minimum frequency for the larger airports. -/
inductive Frequency where
  | exempt | annualOnly | atLeastAnnual | monthly
  deriving DecidableEq, Repr

/-- Art. 3(2) and (3), Art. 7(2) and Annex I, with Reg. 1358/2003, Annex I.I.
The ordinary reporting schedule, before any historical derogation. -/
def schedule : Category → Table → Frequency
  | .cat0, _ => .exempt
  | .cat1, .c1 => .annualOnly
  | .cat1, _ => .exempt
  | _, .c1 => .atLeastAnnual
  | _, _ => .monthly

/-- Arts. 1 and 3(2) and (3), Reg. 1358/2003, Annex I.I. For a given airport,
traffic series and proposed basis, distinguish an inapplicable table (some exempt)
from an inadmissible basis for an in-scope airport (none). -/
def scheduleFor? (a : Airport) (traffic : Nat → Traffic) (n : Nat) (basis : Basis)
    (t : Table) : Option Frequency :=
  if a.inScope then (classification? traffic n basis).map (fun c => schedule c t)
  else some .exempt

/-- Art. 3(3) and Annex I.C, footnote to airline information. Only an airport
required to report both A1 and B1 must provide the C1 airline breakdown.
Otherwise a C1 return may use code 999. Airline information is optional in A1/B1. -/
def airlineRequired (c : Category) (t : Table) : Bool :=
  decide (t = .c1 ∧ schedule c .a1 ≠ .exempt ∧ schedule c .b1 ≠ .exempt)

/-- Art. 3(2), Annex I.A and B. The two monthly duties have the same strict
threshold and cannot come apart under the ordinary schedule. -/
theorem monthly_iff (x : Traffic) :
    schedule (category x) .a1 = .monthly ∧ schedule (category x) .b1 = .monthly ↔
      100 * 150000 < x.hundredths := by
  unfold category
  split
  · simp [schedule]
    omega
  split
  · simp [schedule]
    omega
  split <;> simp [schedule] <;> omega

/-- Art. 3(2) and (3), Reg. 1358/2003, Annex I.I. All and only non-occasional
airports owe C1, whether on its own or together with the other tables. -/
theorem c1_iff (x : Traffic) :
    schedule (category x) .c1 ≠ .exempt ↔ 100 * 15000 ≤ x.hundredths := by
  unfold category
  split
  · simp [schedule]
    omega
  split
  · simp [schedule]
    omega
  split <;> simp [schedule] <;> omega

/-- Art. 3(3). A C1-only airport may be exactly on either boundary. -/
theorem annualOnly_iff (x : Traffic) :
    schedule (category x) .c1 = .annualOnly ↔
      100 * 15000 ≤ x.hundredths ∧ x.hundredths ≤ 100 * 150000 := by
  unfold category
  split
  · simp [schedule]
    omega
  split
  · simp [schedule]
    omega
  split <;> simp [schedule] <;> omega

/-- Art. 3(2) and (3). For fixed reference years, increasing traffic can add
required tables but cannot remove any. -/
theorem duties_mono {x y : Traffic} (h : x.hundredths ≤ y.hundredths) (t : Table)
    (hx : schedule (category x) t ≠ .exempt) : schedule (category y) t ≠ .exempt := by
  have detail (c : Category) (u : Table) (hu : u ≠ .c1) :
      schedule c u ≠ .exempt ↔ schedule c .a1 = .monthly ∧ schedule c .b1 = .monthly := by
    cases c <;> cases u <;> simp_all [schedule]
  by_cases ht : t = .c1
  · subst t
    exact (c1_iff y).mpr (Nat.le_trans ((c1_iff x).mp hx) h)
  rw [detail _ t ht, monthly_iff] at hx ⊢
  exact Nat.lt_of_lt_of_le hx h

/-- Art. 3(4) and (5), Reg. 1358/2003, Annex I.I. Historical outer limits only.
`missing` concerns the relevant data at entry into force (B1 for category 3).
Implementation must also have been very difficult. Relief required a decision
under Art. 11(2) and could be partial or expire earlier. This is no automatic waiver. -/
def reliefPossible (n : Nat) (c : Category) (t : Table) (missing veryDifficult : Bool) : Bool :=
  missing && veryDifficult && decide (2003 ≤ n ∧ schedule c t ≠ .exempt) &&
    match c with
    | .cat0 => false
    | .cat1 | .cat2 => decide (n ≤ 2005)
    | .cat3 => decide (n = 2003 ∧ t = .b1)

/-- Art. 3(4) and (5). Even complete absence of a prior collection system and
very serious difficulty cannot justify relief after the three-year window. -/
theorem no_relief {n : Nat} (hn : 2006 ≤ n) (c : Category) (t : Table) (m d : Bool) :
    reliefPossible n c t m d = false := by
  have h : ¬ n ≤ 2005 := by omega
  have h' : n ≠ 2003 := by omega
  cases c <;> simp [reliefPossible, h, h']

/-- Art. 4(2). A respondent called upon to supply information must give a true,
complete response within the prescribed time. The national deadline is an input
distinct from the Member State's six-month transmission deadline in Art. 7(3). -/
structure Response where
  supplied : Date
  truthful : Bool
  complete : Bool

/-- Art. 4(2). No reply by a requested respondent fails the duty. -/
def responded (due : Date) : Option Response → Bool
  | none => false
  | some r => r.truthful && r.complete && decide (r.supplied.Valid ∧ r.supplied ≤ due)

/-- Art. 5. Complete returns are the default standard. When the Commission has
established another standard, its assessment of the collection is supplied instead.
This does not relax an individual respondent's Art. 4(2) duty. -/
def accurate (completeReturns : Bool) (alternativeMet : Option Bool) : Bool :=
  alternativeMet.getD completeReturns

/-- Art. 6 read with Art. 5. The processing method must ensure the applicable
standard for every collection to which the Member State applies it. -/
def ensuresAccuracy {α β : Type} (collected : α → Prop) (process : α → β)
    (complete : β → Bool) (alternative : Option (β → Bool)) : Prop :=
  ∀ input, collected input →
    accurate (complete (process input)) (alternative.map (fun test => test (process input))) = true

/-- Arts. 5 and 6. With no alternative standard, a single incomplete result on
collected data disproves the guarantee required of the processing method. -/
theorem incomplete_fails_default {α β : Type} {collected : α → Prop} {process : α → β}
    {complete : β → Bool} {input : α} (h : collected input)
    (bad : complete (process input) = false) :
    ¬ ensuresAccuracy collected process complete none := by
  intro guarantee
  have full : complete (process input) = true := guarantee input h
  simp [bad] at full

/-- Art. 7(2) and Annex I, reference period codes. The month and quarter indices
are zero-based, so their last values denote December and the fourth quarter. -/
inductive Observation where
  | month (index : Fin 12)
  | quarter (index : Fin 4)
  | year
  deriving DecidableEq, Repr

/-- Art. 3(3), Art. 7(3), Annex I.A to C and footnote 8. Check the granularity
of one return, independently of whether a full series has been supplied.
Quarterly A1/B1 could be accepted only in the first year. -/
def accepts (n : Nat) (c : Category) (t : Table) (p : Observation) : Bool :=
  decide (firstObservation.year ≤ n) &&
    match schedule c t, p with
    | .exempt, _ => false
    | .annualOnly, .year | .atLeastAnnual, _ | .monthly, .month _ => true
    | .monthly, .quarter _ => n == 2003
    | _, _ => false

/-- Art. 7(3) and Annex I, reference period codes. The end of a calendar month,
quarter or year is the final calendar day, even when it falls on a weekend. -/
def periodLast (n : Nat) (p : Observation) : Date :=
  let m := match p with
    | .month i => i.val + 1
    | .quarter i => 3 * (i.val + 1)
    | .year => 12
  ⟨n, m, daysInMonth n m⟩

/-- Art. 7(3). Six calendar months after the observation ends, applying Reg. 1182/71,
Art. 3(1), (2)(c), (3) to (5), with the applicable public holidays as input.
The deadline is expressed as the number of the last permissible day. -/
def deadline (hol : List Date) (n : Nat) (p : Observation) : Nat :=
  periodEnd hol (periodLast n p) (.months 6)

/-- Art. 7(3) with Reg. 1182/71, Art. 3(4). The adjusted last day is a working day. -/
theorem deadline_working (hol : List Date) (n : Nat) (p : Observation) :
    isWorkingDay hol (deadline hol n p) = true :=
  periodEnd_isWorking hol (periodLast n p) (.months 6)

/-- Art. 7(1) to (3). A result for a required table must be sent to Eurostat as soon as
possible and by the inclusive deadline. Promptness is an independent factual input.
Assume complete results can first be sent on the last day of the period. This checks
timing and period for one file, assuming the correct format and contents. -/
def timelyReturn (hol : List Date) (n : Nat) (c : Category) (t : Table) (p : Observation)
    (sent : Date) (asSoonAsPossible : Bool) : Bool :=
  accepts n c t p && asSoonAsPossible &&
    decide (sent.Valid ∧ (periodLast n p).toDays ≤ sent.toDays ∧ sent.toDays ≤ deadline hol n p)

/-- Art. 7(1) and Art. 8(1), implemented by Reg. 1358/2003, Art. 3. Distinguish
the Member State's transmission to Eurostat from Commission dissemination. -/
inductive Destination where
  | eurostat | dissemination
  deriving DecidableEq, Repr

/-- Art. 7(1), Art. 8(1) and Reg. 1358/2003, Art. 3. For results of a required
table, a national confidentiality declaration affects only the dissemination duty. -/
def mustProvide (c : Category) (t : Table) (confidential : Bool) (dest : Destination) : Bool :=
  decide (schedule c t ≠ .exempt) && (dest == .eurostat || !confidential)

/-- Art. 7(1). Confidential and non-confidential results have identical transmission
duties even though the public dissemination rule distinguishes them. -/
theorem confidentiality_invariant (c : Category) (t : Table) :
    mustProvide c t true .eurostat = mustProvide c t false .eurostat := by
  simp [mustProvide]

end EuLaw.Transport.AirStatistics
