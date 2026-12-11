import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.AirPassenger.Basic
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EEC) No 95/93: allocation of slots at Community airports

Source: Council Regulation (EEC) No 95/93 of 18 January 1993 on common rules for the allocation
of slots at Community airports, OJ L 14, 22.1.1993, p. 1, ELI
<http://data.europa.eu/eli/reg/1993/95/oj>, CELEX 31993R0095.

Version used: the CELLAR consolidated version 01993R0095-20221026, which incorporates
Regulations (EC) No 894/2002, 1554/2003, 793/2004 and 545/2009, Regulations (EU) 2020/459,
2021/250 and 2022/2038 and Commission Delegated Regulations (EU) 2020/1477, 2021/1889 and
2022/255. CELLAR records no amending act after Regulation (EU) 2022/2038 of 19 October 2022, so
the consolidated text is the law applicable in the summer 2026 and winter 2026/2027 scheduling
periods. The COVID-19 rules were read in the amending acts themselves (2020/459, 2020/1477,
2021/250, 2021/1889, 2022/255) because the consolidated text keeps only their last wording; they
are modelled as dated data. CELLAR lists one proposal, 52009PC0121, which became Regulation
545/2009; no proposal is modelled.

The module reuses `EuLaw.Time` (dates, Regulation 1182/71) and `EuLaw.AirPassenger.Location`
for the far end of a route. No airport or carrier type exists elsewhere in the library: the
passenger modules describe flights by `Location` and `euCarrier : Bool`, and
`EuLaw.Aviation.AirServices.AirportSystem` is the Art. 19(2) notion of Regulation 1008/2008,
not the airport system of Art. 2(h) here; so slots, series and requests get their own types.

## Checked figures and rules

* Art. 2(b): new entrant: fewer than five slots at the airport that day (i), or fewer than five
  slots for a non-stop intra-Union service with at most two competitors (ii) or a regional
  service with none (iii); excluded above 5 % of the airport's daily slots or 4 % of the
  airport system's.
* Art. 2(ba) (30 October 2022 to 28 October 2023, and from 28 March 2021 under 2021/250 and the
  delegated acts): fewer than seven slots (i) or nine on the service (ii); excluded above 10 %
  held with the group; no limb (iii).
* Art. 2(f)(i), Art. 10(3), Art. 14(2): the cut-off dates 31 January (summer) and 31 August
  (winter).
* Art. 2(k): a series is at least five slots at the same time on the same weekday.
* Art. 3: designation as coordinated only after a capacity analysis, for problems lasting at
  least one scheduling period, a serious shortfall and no short-term solution (Art. 3(5)), or
  in exceptional circumstances (Art. 3(6)); lifting under Art. 3(7); the analysis within six
  months of a request by carriers with more than half of the operations (Art. 3(3)).
* Art. 4(2) and (5): coordinator independence, neutrality, sole responsibility.
* Art. 8(2) and Art. 10(2): historical precedence for a series of scheduled or programmed
  non-scheduled services operated at least 80 % of the time, requested within the Art. 7(1)
  time limit.
* Art. 8a: transfers and exchanges, confirmation by the coordinator, the two-period lock for
  new entrants' slots (Art. 8a(3)).
* Art. 10(3): slots returned before 31 January or 31 August are left out of the calculation.
* Art. 10(4) and (4b): justified non-use counts as use; the Ukraine subparagraph (closure plus
  16 weeks). Art. 10(4a): the COVID-19 justification of 30 October 2022 to 28 October 2023.
  Art. 10(4c): sanctioned or banned carriers cannot invoke a justification, unless they use
  wet-leased aircraft of an unimpeded carrier.
* Art. 10(6): 50 % of the pool first to new entrants, unless their requests are less.
* Art. 10(7): refusing an offer within one hour of the requested time ends new entrant status.
* Art. 10a(1) and (2) as worded by 2020/459, 2020/1477 and 2021/250: slots from 1 March 2020
  to 27 March 2021 deemed operated (from 23 January 2020 for China and Hong Kong routes);
  from 9 April 2020 only if the unused slots were returned.
* Art. 10a(3): 50 % for summer 2021 (2021/250), 50 % for winter 2021/2022 (2021/1889), 64 % for
  summer 2022 (2022/255), 75 % for winter 2022/2023 (2022/2038). Art. 10a(7) (2022/2038): more
  than three slots not handed back three weeks ahead restores 80 %.
* Art. 12a(2): the delegation ended on 28 October 2023.
* Art. 14(2), (3), (4), (6): withdrawal for lack of a licence, of exchanged slots not used as
  intended, loss of status for repeated
  intentional misuse after a single warning, withdrawal when 80 % cannot be achieved, mandatory
  pooling when no slot is used after 20 % of the series' validity.
* Art. 15: entry into force on the thirtieth day following publication (21 February 1993).

## Assumptions

1. Art. 2(d) defers to "the summer or winter season as used in the schedules of air carriers".
   We take the industry convention: summer from the last Sunday of March to the Saturday before
   the last Sunday of October, winter from then to the Saturday before the last Sunday of March.
   The tests check this against every season boundary named in the amending acts.
2. A series with no slot left after Art. 10(3) (all returned before the cut-off) gives no
   precedence: there is nothing to demonstrate. The usage test is per series: (operated + justified non-used) / (allocated - returned before
   the cut-off) at least the threshold, by Nat cross-multiplication. "80 % of the time" is read
   as 80 % of the slots of the series.
3. Art. 10a(1) to (4) as of 2021/250: in the waiver seasons an unused slot not returned to the
   coordinator is not deemed operated (read per slot), and the series is then tested at 80 %.
   The waiver of March 2020 (within winter 2019/2020) and the China and Hong Kong window are
   given per date by `deemedOperatedSlot`; the caller counts those slots as justified.
4. Art. 10a(7)'s fallback to 80 % exists only in the 2022/2038 wording, so it applies only to
   winter 2022/2023, the only season with relief after 30 October 2022.
5. Art. 2(ba) applies by the date of the slots requested; the period runs without a gap from
   28 March 2021 (2021/250 and the delegated acts) to 28 October 2023 (2022/2038).
6. Art. 10(6): half of an odd pool is rounded down.
7. Art. 8a(3): "two equivalent scheduling periods" counts the period of allocation as the first.
8. Qualitative conditions (capacity shortfall, independence, prejudice to operations,
   justification grounds) are Boolean inputs.

Not modelled: scope and the Gibraltar clause (Art. 1), the coordination committee (Art. 5),
coordination parameters (Art. 6), the information duties (Art. 7) beyond the time limit, the
preference of Art. 8(3), re-timing, local guidelines, reasons and short-notice slots
(Art. 8(4) to (7)), compensation (Art. 8b), public service obligations (Art. 9), the provisions
of 2021/250 on returning full series (former Art. 10(2a)) and on reallocated series
(Art. 8(2a)), the COVID-19 coordination parameters (Art. 8(6a)), Art. 10(4d) and (5),
Art. 10(8) and (9), the delegated powers of Art. 10a(5), (5a) and (6), Art. 11 (complaints),
Art. 12 (third countries), Art. 12b, Art. 13, Art. 14(1) and (5), the 2022/2038 withdrawals of
Art. 14(6) (spent), and Art. 14a.
-/

namespace EuLaw.Aviation.Slots

open EuLaw.Time

/-! ## Scheduling periods (Art. 2(d)) -/

/-- Art. 2(d): a scheduling period. `winter y` starts in October of year `y`. -/
inductive Season where
  | summer (year : Nat)
  | winter (year : Nat)
  deriving DecidableEq, Repr

/-- Helper for Art. 2(d) (Assumption 1): day number of the last Sunday of month `m` of `y`. -/
def lastSundayDays (y m : Nat) : Nat :=
  let e := (Date.mk y m (daysInMonth y m)).toDays
  e - (e + 1) % 7

/-- Art. 2(d) (Assumption 1): first day of the scheduling period, as a day number. -/
def Season.startDays : Season → Nat
  | .summer y => lastSundayDays y 3
  | .winter y => lastSundayDays y 10

/-- Art. 2(d) (Assumption 1): last day of the scheduling period, as a day number. -/
def Season.endDays : Season → Nat
  | .summer y => lastSundayDays y 10 - 1
  | .winter y => lastSundayDays (y + 1) 3 - 1

/-- Art. 2(d): first day of the scheduling period. -/
def Season.start (s : Season) : Date := Date.ofDays s.startDays

/-- Art. 2(d): last day of the scheduling period. -/
def Season.last (s : Season) : Date := Date.ofDays s.endDays

/-- Art. 2(d): the scheduling period containing a date. -/
def Season.ofDate (d : Date) : Season :=
  let n := d.toDays
  if n < lastSundayDays d.year 3 then .winter (d.year - 1)
  else if n < lastSundayDays d.year 10 then .summer d.year
  else .winter d.year

/-- Art. 8(2): the next equivalent scheduling period. -/
def Season.nextEquivalent : Season → Season
  | .summer y => .summer (y + 1)
  | .winter y => .winter (y + 1)

/-- Art. 2(f)(i), Art. 10(3), Art. 14(2): the cut-off date, 31 January for the following
    summer and 31 August for the following winter scheduling period. -/
def Season.cutoff : Season → Date
  | .summer y => ⟨y, 1, 31⟩
  | .winter y => ⟨y, 8, 31⟩

/-! ## Definitions (Art. 2) -/

/-- Art. 2(k): requested slots form a series if at least five are requested for the same time
    on the same weekday regularly in the same scheduling period. -/
def isSeries (count : Nat) (sameTimeSameWeekday : Bool) : Bool :=
  sameTimeSameWeekday && decide (5 ≤ count)

/-- Art. 2(b): the limb under which a request is made. -/
inductive NewEntrantLimb where
  /-- Art. 2(b)(i), 2(ba)(i): slots at the airport. -/
  | airport
  /-- Art. 2(b)(ii), 2(ba)(ii): a non-stop scheduled passenger service between two Union
      airports. -/
  | intraUnion
  /-- Art. 2(b)(iii): a non-stop scheduled passenger service to a regional airport. -/
  | regional
  deriving DecidableEq, Repr

/-- Art. 2(b) and (ba): the facts of a slot request relevant to new entrant status. Shares are
    in basis points of the total slots of the day. -/
structure Request where
  /-- Art. 2(b): the request is (part of) a series of slots (Art. 2(k)). -/
  series : Bool
  /-- Art. 2(b)(i): slots held at the airport that day if the request were accepted. -/
  heldAtAirport : Nat
  /-- Art. 2(b)(ii), (iii): slots held at the airport that day for that non-stop service if
      the request were accepted. -/
  heldOnService : Nat
  /-- Art. 2(b)(ii), (iii): the other end of the service. -/
  otherEnd : EuLaw.AirPassenger.Location
  /-- Art. 2(b)(iii): the other end is a regional airport. -/
  otherEndRegional : Bool
  /-- Art. 2(b)(ii), (iii): other carriers operating the same service that day. -/
  competitors : Nat
  /-- Art. 2(b), last subparagraph: the carrier's share of the airport's slots, in bp. -/
  airportShareBp : Nat
  /-- Art. 2(b), last subparagraph: its share of the airport system's slots, in bp. -/
  systemShareBp : Nat
  /-- Art. 2(ba), last subparagraph: share held with parent and subsidiaries, in bp. -/
  groupShareBp : Nat
  /-- Art. 10(7): it refused an offer within one hour of the requested time this period. -/
  refusedOfferWithinHour : Bool
  deriving Repr

/-- Art. 2(b)(i): fewer than five slots at the airport that day. -/
def Request.limbI (r : Request) : Bool := decide (r.heldAtAirport < 5)

/-- Art. 2(b)(ii): an intra-Union service with at most two competitors, fewer than five slots. -/
def Request.limbII (r : Request) : Bool :=
  r.otherEnd == .memberState && decide (r.competitors ≤ 2) && decide (r.heldOnService < 5)

/-- Art. 2(b)(iii): a regional service with no competitor, fewer than five slots. -/
def Request.limbIII (r : Request) : Bool :=
  r.otherEndRegional && r.competitors == 0 && decide (r.heldOnService < 5)

/-- Art. 2(b), last subparagraph: more than 5 % at the airport or 4 % in the airport system
    excludes the status. -/
def Request.excluded (r : Request) : Bool :=
  decide (500 < r.airportShareBp) || decide (400 < r.systemShareBp)

/-- Art. 2(b): new entrant under the permanent definition. -/
def Request.standardNewEntrant (r : Request) : Bool :=
  r.series && !r.excluded && (r.limbI || r.limbII || r.limbIII)

/-- Art. 2(ba)(i): fewer than seven slots at the airport that day. -/
def Request.covidLimbI (r : Request) : Bool := decide (r.heldAtAirport < 7)

/-- Art. 2(ba)(ii): an intra-Union service with at most two competitors, fewer than nine
    slots. -/
def Request.covidLimbII (r : Request) : Bool :=
  r.otherEnd == .memberState && decide (r.competitors ≤ 2) && decide (r.heldOnService < 9)

/-- Art. 2(ba): new entrant during the COVID-19 period; more than 10 % with the group
    excludes the status. -/
def Request.covidNewEntrant (r : Request) : Bool :=
  r.series && !decide (1000 < r.groupShareBp) && (r.covidLimbI || r.covidLimbII)

/-- Art. 2(ba) (Assumption 5): the COVID-19 definition applies to slots dated from
    28 March 2021 to 28 October 2023. -/
def covidDefinitionApplies (d : Date) : Bool :=
  decide ((⟨2021, 3, 28⟩ : Date) ≤ d) && decide (d ≤ (⟨2023, 10, 28⟩ : Date))

/-- Art. 2(b), (ba) and Art. 10(7): new entrant status for slots dated `d`. -/
def Request.newEntrant (r : Request) (d : Date) : Bool :=
  !r.refusedOfferWithinHour &&
    (if covidDefinitionApplies d then r.covidNewEntrant else r.standardNewEntrant)

/-- Art. 10(6), second subparagraph: preference among new entrants qualifying under
    Art. 2(b)(i) together with (ii) or (iii), or Art. 2(ba)(i) and (ii). -/
def Request.preferred (r : Request) (d : Date) : Bool :=
  r.newEntrant d &&
    (if covidDefinitionApplies d then r.covidLimbI && r.covidLimbII
     else r.limbI && (r.limbII || r.limbIII))

/-! ## Airport coordination (Arts. 3 and 4) -/

/-- Art. 3(3) to (7): the capacity situation of an airport. -/
structure CapacitySituation where
  /-- Art. 3(3): a capacity analysis has been carried out. -/
  analysisDone : Bool
  /-- Art. 3(5): number of scheduling periods with capacity problems. -/
  problemPeriods : Nat
  /-- Art. 3(5)(a): the shortfall makes significant delays unavoidable. -/
  seriousShortfall : Bool
  /-- Art. 3(5)(b): the problems can be resolved in the short term. -/
  shortTermSolution : Bool
  /-- Art. 3(6): exceptional circumstances. -/
  exceptional : Bool
  /-- Art. 3(7): capacity sufficient for actual or planned operations is provided. -/
  sufficientCapacity : Bool
  deriving Repr

/-- Art. 3(1)(b), (5), (6): the airport may be designated as coordinated. -/
def CapacitySituation.mayCoordinate (c : CapacitySituation) : Bool :=
  (c.analysisDone && decide (1 ≤ c.problemPeriods) && c.seriousShortfall && !c.shortTermSolution)
    || c.exceptional

/-- Art. 3(7): a designation is lifted once sufficient capacity is provided. -/
def CapacitySituation.staysCoordinated (c : CapacitySituation) : Bool :=
  c.mayCoordinate && !c.sufficientCapacity

/-- Art. 3(3)(i): a written request by carriers representing more than half of the operations
    (share in basis points) or by the managing body; Art. 3(3)(ii): a Commission request. -/
def analysisMandatory (carrierShareBp : Nat) (managingBody commission : Bool) : Bool :=
  decide (5000 < carrierShareBp) || managingBody || commission

/-- Art. 3(3): the analysis is due within six months of the request (Reg. 1182/71). -/
def analysisDeadline (hol : List Date) (request : Date) : Date :=
  Reg1182_71.periodEndDate hol request (.months 6)

/-- Art. 4(2)(b), (c): the arrangements for the coordinator at a coordinated airport. -/
structure Coordinator where
  /-- Art. 4(2)(b): functionally separated from any single interested party. -/
  functionallySeparated : Bool
  /-- Art. 4(2)(b): financing guarantees independent status. -/
  independentFinancing : Bool
  /-- Art. 4(2)(c): acts in a neutral, non-discriminatory and transparent way. -/
  neutral : Bool
  /-- Art. 4(5): the coordinator is the sole person responsible for allocation. -/
  soleAllocator : Bool
  deriving Repr

/-- Art. 4(2)(b), (c) and (5): the coordinator arrangements comply. -/
def Coordinator.compliant (c : Coordinator) : Bool :=
  c.functionallySeparated && c.independentFinancing && c.neutral && c.soleAllocator

/-! ## Use-it-or-lose-it (Arts. 8(2), 10(2) to (4c), 10a) -/

/-- Art. 10a: the usage rule applicable to a scheduling period. -/
inductive UseRule where
  /-- Art. 10a(1) (2020/459, 2020/1477, 2021/250): slots deemed operated. -/
  | deemedOperated
  /-- Art. 8(2), 10(2), 10a(3): at least `pct` % of the series operated. -/
  | rate (pct : Nat)
  deriving DecidableEq, Repr

/-- Art. 8(2), 10(2) and the dated Art. 10a: 80 % except: summer 2020 and winter 2020/2021
    deemed operated (2020/459, 2020/1477); summer 2021 50 % (2021/250); winter 2021/2022 50 %
    (2021/1889); summer 2022 64 % (2022/255); winter 2022/2023 75 % (2022/2038). -/
def useRuleOf : Season → UseRule
  | .summer y =>
    if y = 2020 then .deemedOperated else if y = 2021 then .rate 50
    else if y = 2022 then .rate 64 else .rate 80
  | .winter y =>
    if y = 2020 then .deemedOperated else if y = 2021 then .rate 50
    else if y = 2022 then .rate 75 else .rate 80

/-- Art. 10a(1), (2) and (4) as worded by 2021/250 (Assumption 3): a single slot dated `d` is
    deemed operated: from 1 March 2020 to 27 March 2021, or from 23 January 2020 for routes to
    China or Hong Kong; from 9 April 2020 only if the unused slot was returned. -/
def deemedOperatedSlot (d : Date) (chinaRoute returned : Bool) : Bool :=
  let general := decide ((⟨2020, 3, 1⟩ : Date) ≤ d) && decide (d ≤ (⟨2021, 3, 27⟩ : Date))
  let china := chinaRoute && decide ((⟨2020, 1, 23⟩ : Date) ≤ d) &&
    decide (d ≤ (⟨2020, 2, 29⟩ : Date))
  (general || china) && (decide (d < (⟨2020, 4, 9⟩ : Date)) || returned)

/-- Art. 8(2), 10(2) to (4c): the record of a series of slots over a scheduling period. -/
structure Series where
  /-- Art. 8(2), 10(2): used for scheduled or programmed non-scheduled air services. -/
  scheduledOrProgrammed : Bool
  /-- Number of slots in the series as allocated. -/
  allocated : Nat
  /-- Art. 10(3): slots returned before 31 January or 31 August. -/
  returnedBeforeCutoff : Nat
  /-- Slots operated as cleared by the coordinator. -/
  operated : Nat
  /-- Art. 10(4), (4a), (4b): unused slots whose non-use is justified. -/
  justifiedUnused : Nat
  /-- Art. 10a(4) (2021/250), 10a(7) (2022/2038): unused slots not made available to the
      coordinator in time. -/
  notHandedBack : Nat
  /-- Art. 10(4c): the carrier is impeded by restrictive measures or on the Union air safety
      list. -/
  sanctioned : Bool
  /-- Art. 10(4c), second subparagraph: it operates wet-leased aircraft of an unimpeded
      carrier in compliance with Union safety rules. -/
  wetLeaseDerogation : Bool
  /-- Art. 8(2), last subparagraph: requested within the Art. 7(1) time limit. -/
  requestedInTime : Bool
  /-- Art. 14(4): status under Art. 8(2) lost for repeated intentional misuse. -/
  lostStatus : Bool
  deriving Repr

/-- Art. 10(4c): whether the carrier may invoke a justification for non-use. -/
def Series.mayJustify (s : Series) : Bool := !s.sanctioned || s.wetLeaseDerogation

/-- Art. 10(3): the slots taken into account in the usage calculation. -/
def Series.base (s : Series) : Nat := s.allocated - s.returnedBeforeCutoff

/-- Art. 10(4b): slots counted as operated (justified non-use counts, unless Art. 10(4c)). -/
def Series.counted (s : Series) : Nat :=
  s.operated + (if s.mayJustify then s.justifiedUnused else 0)

/-- Art. 8(2), 10(2): the series reaches `pct` % (Assumption 2). -/
def Series.meetsRate (s : Series) (pct : Nat) : Bool :=
  decide (pct * s.base ≤ 100 * s.counted)

/-- Art. 10a(7) (2022/2038, Assumption 4): in winter 2022/2023 a carrier that did not hand back
    more than three slots needs 80 %; otherwise the season's rule. -/
def effectiveRule (season : Season) (s : Series) : UseRule :=
  if season = .winter 2022 ∧ 3 < s.notHandedBack then .rate 80 else useRuleOf season

/-- Art. 8(2), 10(2), 10a: the series satisfies the usage rule. In a waiver season every slot
    counts, save the unused ones not returned (Assumption 3), against 80 %. -/
def Series.meetsRule (s : Series) : UseRule → Bool
  | .deemedOperated => decide (80 * s.base ≤ 100 * (s.base - s.notHandedBack))
  | .rate p => s.meetsRate p

/-- Art. 8(2) and 10(2): the series gives historical precedence to the same series in the next
    equivalent scheduling period. -/
def retainsPrecedence (season : Season) (s : Series) : Bool :=
  s.scheduledOrProgrammed && s.requestedInTime && !s.lostStatus && decide (0 < s.base) &&
    s.meetsRule (effectiveRule season s)

/-- Art. 10(4), last subparagraph: on routes between the Union and Ukraine, non-use is justified
    until 16 weeks after the later of the airspace and airport closure ends. -/
def ukraineJustificationEnd (airspaceReopens airportReopens : Date) : Date :=
  (if airspaceReopens ≤ airportReopens then airportReopens else airspaceReopens).addDays (16 * 7)

/-- Art. 10(4a): the COVID-19 justification applies only from 30 October 2022 to
    28 October 2023. -/
def covidJustificationApplies (d : Date) : Bool :=
  decide ((⟨2022, 10, 30⟩ : Date) ≤ d) && decide (d ≤ (⟨2023, 10, 28⟩ : Date))

/-- Art. 10a(7): unused slots must be handed back at least three weeks before the date of
    operation; the last day to do so. -/
def handBackDeadline (operation : Date) : Nat := operation.toDays - 21

/-- Art. 12a(2): the Commission's power to amend the percentages ended on 28 October 2023. -/
def delegationEnd : Date := ⟨2023, 10, 28⟩

/-! ## The slot pool (Art. 10(1), (6)) -/

/-- Art. 10(6): slots of the pool first allocated to new entrants: 50 % of the pool, unless
    their requests are less (Assumption 6: half rounded down). -/
def newEntrantAllocation (pool requests : Nat) : Nat :=
  if requests ≤ pool / 2 then requests else pool / 2

/-- Art. 10(6): the rest of the pool, distributed among the other applicants. -/
def otherAllocation (pool requests : Nat) : Nat := pool - newEntrantAllocation pool requests

/-! ## Slot mobility (Art. 8a) -/

/-- Art. 8a(1): the kinds of slot mobility. -/
inductive Mobility where
  /-- Art. 8a(1)(a): to another route or type of service of the same carrier. -/
  | routeChange
  /-- Art. 8a(1)(b)(i): between parent and subsidiaries. -/
  | intraGroup
  /-- Art. 8a(1)(b)(ii): on acquisition of control. -/
  | acquisition
  /-- Art. 8a(1)(b)(iii): on a total or partial take-over. -/
  | takeover
  /-- Art. 8a(1)(c): one-for-one exchange between carriers. -/
  | exchange
  deriving DecidableEq, Repr

/-- Art. 8a(1)(b): the transfers between carriers. -/
def Mobility.isTransfer : Mobility → Bool
  | .intraGroup | .acquisition | .takeover => true
  | _ => false

/-- Art. 8a(2) and (3): a notified transfer or exchange. -/
structure MobilityCase where
  kind : Mobility
  /-- Art. 8a(3)(a), (c): the slots were allocated to a new entrant (Art. 2(b) or (ba)). -/
  newEntrantSlot : Bool
  /-- Art. 8a(3)(b): allocated under Art. 2(b)(ii), (iii) or 2(ba)(ii). -/
  routeLimb : Bool
  /-- Art. 8a(3), Assumption 7: equivalent periods since allocation (0 = the period of
      allocation). -/
  periodsElapsed : Nat
  /-- Art. 8a(3)(a): legally authorised take-over of a bankrupt undertaking. -/
  bankruptTakeover : Bool
  /-- Art. 8a(3)(b): same priority on the new route. -/
  samePriority : Bool
  /-- Art. 8a(3)(c): the exchange improves the timings initially requested. -/
  improvesTimings : Bool
  /-- Art. 8a(2): express confirmation by the coordinator. -/
  confirmed : Bool
  /-- Art. 8a(2)(a): airport operations are not prejudiced. -/
  noPrejudice : Bool
  /-- Art. 8a(2)(b): Art. 9 limitations are respected. -/
  art9Respected : Bool
  deriving Repr

/-- Art. 8a(3): the two-period lock on new entrants' slots. -/
def MobilityCase.locked (m : MobilityCase) : Bool :=
  m.newEntrantSlot && decide (m.periodsElapsed < 2) &&
    ((m.kind.isTransfer && !m.bankruptTakeover) ||
     (m.kind == .routeChange && m.routeLimb && !m.samePriority) ||
     (m.kind == .exchange && !m.improvesTimings))

/-- Art. 8a(2): the coordinator may confirm only if the conditions hold and Art. 8a(3) does not
    bar the operation; it takes effect only on confirmation. -/
def MobilityCase.effective (m : MobilityCase) : Bool :=
  m.confirmed && m.noPrejudice && m.art9Respected && !m.locked

/-! ## Enforcement (Art. 14) -/

/-- Art. 14(2): provisional series of a carrier establishing itself are withdrawn at the
    cut-off date without a licence or a statement that one is likely. -/
def withdrawForNoLicence (licensedAtCutoff likelyStatement : Bool) : Bool :=
  !licensedAtCutoff && !likelyStatement

/-- Art. 14(3): a series received by exchange under Art. 8a(1)(c) and not used as intended is
    withdrawn and placed in the pool. -/
def withdrawExchanged (receivedByExchange usedAsIntended : Bool) : Bool :=
  receivedByExchange && !usedAsIntended

/-- Art. 14(4): the facts of misuse of a series. -/
structure Misuse where
  repeated : Bool
  intentional : Bool
  /-- Operation at a significantly different time or in a significantly different way. -/
  significantDeviation : Bool
  /-- Prejudice to airport or air traffic operations. -/
  prejudice : Bool
  heard : Bool
  /-- A single warning was issued. -/
  warned : Bool
  deriving Repr

/-- Art. 14(4): the carrier loses its Art. 8(2) status. -/
def Misuse.losesStatus (m : Misuse) : Bool :=
  m.repeated && m.intentional && m.significantDeviation && m.prejudice

/-- Art. 14(4): the coordinator may withdraw the series for the rest of the period, after a
    hearing and a single warning. -/
def Misuse.mayWithdraw (m : Misuse) : Bool := m.losesStatus && m.heard && m.warned

/-- Art. 14(6), first subparagraph: the coordinator may withdraw a series that can no longer
    reach the rate `pct`, after hearing the carrier. -/
def mayWithdrawUnachievable (pct base usedSoFar remaining : Nat) (heard : Bool) : Bool :=
  heard && decide (100 * (usedSoFar + remaining) < pct * base)

/-- Art. 14(6), second subparagraph: no slot used after 20 % of the series' validity: the
    series must be pooled for the rest of the period, after hearing the carrier, unless the
    non-use is justified under Art. 10(4) or (4a). -/
def mustPoolUnused (validityDays elapsedDays used : Nat) (justified heard : Bool) : Bool :=
  decide (validityDays ≤ 5 * elapsedDays) && used == 0 && !justified && heard

/-- Art. 15: entry into force on the thirtieth day following publication on 22 January 1993
    (OJ L 14). -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨1993, 1, 22⟩ (some (.nthDayFollowing 30))

/-! ## Theorems -/

/-- Art. 8(2), 10(2): a series below its rate, with no justified non-use, loses precedence. -/
theorem loses_precedence_below_threshold (season : Season) (s : Series) (p : Nat)
    (hr : effectiveRule season s = .rate p) (hj : s.justifiedUnused = 0)
    (hb : 100 * s.operated < p * s.base) : retainsPrecedence season s = false := by
  have hc : s.counted = s.operated := by
    unfold Series.counted; rw [hj]; split <;> rfl
  have hm : s.meetsRate p = false := by
    unfold Series.meetsRate; rw [hc]; simp only [decide_eq_false_iff_not]; omega
  unfold retainsPrecedence Series.meetsRule
  rw [hr]; simp [hm]

/-- Art. 10(4), (4b): a series whose every non-used slot is justified keeps precedence under
    any rate of at most 100 %, if the other conditions of Art. 8(2) hold. -/
theorem justified_keeps_precedence (season : Season) (s : Series) (p : Nat)
    (hr : effectiveRule season s = .rate p) (hp : p ≤ 100) (hm : s.mayJustify = true)
    (hfull : s.base ≤ s.operated + s.justifiedUnused)
    (h1 : s.scheduledOrProgrammed = true) (h2 : s.requestedInTime = true)
    (h3 : s.lostStatus = false) (h0 : 0 < s.base) : retainsPrecedence season s = true := by
  have hc : s.counted = s.operated + s.justifiedUnused := by
    unfold Series.counted; rw [hm]; rfl
  have hle : p * s.base ≤ 100 * s.counted := by
    rw [hc]; exact Nat.le_trans (Nat.mul_le_mul_right _ hp) (Nat.mul_le_mul_left _ hfull)
  unfold retainsPrecedence Series.meetsRule
  rw [hr]; simp [h1, h2, h3, h0, Series.meetsRate, hle]

/-- Art. 10(4c): a sanctioned carrier without the wet-lease derogation counts only the slots
    it operated. -/
theorem sanctioned_cannot_justify (s : Series) (h1 : s.sanctioned = true)
    (h2 : s.wetLeaseDerogation = false) : s.counted = s.operated := by
  simp [Series.counted, Series.mayJustify, h1, h2]

/-- Art. 8(2), 10(2), 10a: from summer 2023 on, the rate is again 80 % for every period, so for
    summer 2026 and winter 2026/2027. -/
theorem rate_80_from_2023 (y : Nat) (hy : 2023 ≤ y) :
    useRuleOf (.summer y) = .rate 80 ∧ useRuleOf (.winter y) = .rate 80 := by
  have h0 : y ≠ 2020 := by omega
  have h1 : y ≠ 2021 := by omega
  have h2 : y ≠ 2022 := by omega
  simp [useRuleOf, h0, h1, h2]

/-- Art. 10a(3): the COVID-19 relief only ever lowered the rate below 80 %. -/
theorem rate_le_80 (season : Season) (p : Nat) (h : useRuleOf season = .rate p) : p ≤ 80 := by
  cases season with
  | summer y =>
    simp only [useRuleOf] at h
    split at h; · cases h
    split at h; · cases h; omega
    split at h; · cases h; omega
    cases h; omega
  | winter y =>
    simp only [useRuleOf] at h
    split at h; · cases h
    split at h; · cases h; omega
    split at h; · cases h; omega
    cases h; omega

/-- Art. 10a(7): a carrier that withheld more than three slots in winter 2022/2023 faces 80 %. -/
theorem withheld_restores_80 (s : Series) (h : 3 < s.notHandedBack) :
    effectiveRule (.winter 2022) s = .rate 80 := by
  simp [effectiveRule, h]

/-- Helper for Art. 2(b): the same request with other holdings and shares. -/
def Request.withHoldings (r : Request) (a b c e : Nat) : Request :=
  { r with heldAtAirport := a, heldOnService := b, airportShareBp := c, systemShareBp := e }

/-- Art. 2(b): the permanent new entrant definition is monotone: holding fewer slots (at the
    airport and on the service), with a smaller share, keeps the status. -/
theorem standardNewEntrant_mono (r : Request) (a b c e : Nat)
    (ha : a ≤ r.heldAtAirport) (hb : b ≤ r.heldOnService) (hc : c ≤ r.airportShareBp)
    (he : e ≤ r.systemShareBp) (h : r.standardNewEntrant = true) :
    (r.withHoldings a b c e).standardNewEntrant = true := by
  have f1 : (r.withHoldings a b c e).heldAtAirport = a := rfl
  have f2 : (r.withHoldings a b c e).heldOnService = b := rfl
  have f3 : (r.withHoldings a b c e).airportShareBp = c := rfl
  have f4 : (r.withHoldings a b c e).systemShareBp = e := rfl
  have f5 : (r.withHoldings a b c e).otherEnd = r.otherEnd := rfl
  have f6 : (r.withHoldings a b c e).competitors = r.competitors := rfl
  have f7 : (r.withHoldings a b c e).otherEndRegional = r.otherEndRegional := rfl
  have hx : r.excluded = false := by
    cases hx : r.excluded <;> simp_all [Request.standardNewEntrant]
  have e1 : (r.withHoldings a b c e).excluded = false := by
    simp only [Request.excluded, f3, f4, Bool.or_eq_false_iff,
      decide_eq_false_iff_not] at hx ⊢
    omega
  have l1 : r.limbI = true → (r.withHoldings a b c e).limbI = true := by
    simp only [Request.limbI, f1, decide_eq_true_eq]; omega
  have l2 : r.limbII = true → (r.withHoldings a b c e).limbII = true := by
    simp only [Request.limbII, f2, f5, f6, Bool.and_eq_true, decide_eq_true_eq]
    intro ⟨⟨p, q⟩, t⟩; exact ⟨⟨p, q⟩, by omega⟩
  have l3 : r.limbIII = true → (r.withHoldings a b c e).limbIII = true := by
    simp only [Request.limbIII, f2, f6, f7, Bool.and_eq_true, decide_eq_true_eq]
    intro ⟨⟨p, q⟩, t⟩; exact ⟨⟨p, q⟩, by omega⟩
  have hs : (r.withHoldings a b c e).series = r.series := rfl
  simp only [Request.standardNewEntrant, Bool.and_eq_true, Bool.or_eq_true] at h ⊢
  obtain ⟨⟨hs', _⟩, hl⟩ := h
  refine ⟨⟨hs ▸ hs', by simp [e1]⟩, ?_⟩
  rcases hl with (h1 | h2) | h3
  · exact Or.inl (Or.inl (l1 h1))
  · exact Or.inl (Or.inr (l2 h2))
  · exact Or.inr (l3 h3)

/-- Art. 2(b)(i): five or more slots at the airport after acceptance never qualify under (i). -/
theorem limbI_five (r : Request) (h : 5 ≤ r.heldAtAirport) : r.limbI = false := by
  simp [Request.limbI]; omega

/-- Art. 2(b), last subparagraph: holding more than 5 % of the airport's slots excludes the
    status whatever the number of slots. -/
theorem share_excludes (r : Request) (h : 500 < r.airportShareBp) :
    r.standardNewEntrant = false := by
  simp [Request.standardNewEntrant, Request.excluded, h]

/-- Art. 10(7): refusing an offer within one hour ends the status for the period. -/
theorem refusal_ends_status (r : Request) (d : Date) (h : r.refusedOfferWithinHour = true) :
    r.newEntrant d = false := by
  simp [Request.newEntrant, h]

/-- Art. 10(6): new entrants receive at most half of the pool. -/
theorem newEntrant_le_half (pool req : Nat) : 2 * newEntrantAllocation pool req ≤ pool := by
  unfold newEntrantAllocation; split <;> omega

/-- Art. 10(6): new entrants receive no more than they requested. -/
theorem newEntrant_le_requests (pool req : Nat) : newEntrantAllocation pool req ≤ req := by
  unfold newEntrantAllocation; split <;> omega

/-- Art. 10(6): when new entrants request at least half of the pool, they receive half. -/
theorem newEntrant_half (pool req : Nat) (h : pool / 2 ≤ req) :
    newEntrantAllocation pool req = pool / 2 := by
  unfold newEntrantAllocation; split <;> omega

/-- Art. 10(6): when they request less than half, all their requests are met first. -/
theorem newEntrant_full (pool req : Nat) (h : req ≤ pool / 2) :
    newEntrantAllocation pool req = req := by
  unfold newEntrantAllocation; split <;> omega

/-- Art. 10(6): the two shares exhaust the pool and the others get at least as much. -/
theorem pool_split (pool req : Nat) :
    newEntrantAllocation pool req + otherAllocation pool req = pool ∧
    newEntrantAllocation pool req ≤ otherAllocation pool req := by
  unfold otherAllocation newEntrantAllocation; split <;> omega

/-- Art. 10(6): the new entrants' share is monotone in their requests. -/
theorem newEntrant_mono (pool : Nat) {a b : Nat} (h : a ≤ b) :
    newEntrantAllocation pool a ≤ newEntrantAllocation pool b := by
  unfold newEntrantAllocation; split <;> split <;> omega

/-- Art. 8a(3): two equivalent periods after allocation, the lock no longer applies. -/
theorem lock_ends (m : MobilityCase) (h : 2 ≤ m.periodsElapsed) : m.locked = false := by
  have : decide (m.periodsElapsed < 2) = false := by simp; omega
  simp [MobilityCase.locked, this]

/-- Art. 8a(2): no transfer or exchange takes effect without the coordinator's confirmation. -/
theorem needs_confirmation (m : MobilityCase) (h : m.confirmed = false) : m.effective = false := by
  simp [MobilityCase.effective, h]

/-- Art. 14(6), second subparagraph: once due, the pooling obligation stays due later in the
    period. -/
theorem mustPoolUnused_mono (v e e' u : Nat) (j h : Bool) (hle : e ≤ e')
    (hp : mustPoolUnused v e u j h = true) : mustPoolUnused v e' u j h = true := by
  simp only [mustPoolUnused, Bool.and_eq_true, decide_eq_true_eq] at hp ⊢
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hp
  exact ⟨⟨⟨by omega, h2⟩, h3⟩, h4⟩

/-- Art. 14(4): no withdrawal for misuse without a single prior warning. -/
theorem misuse_needs_warning (m : Misuse) (h : m.warned = false) : m.mayWithdraw = false := by
  simp [Misuse.mayWithdraw, h]

/-- Art. 3(5), (6): without exceptional circumstances, an airport with a short-term solution
    cannot be designated coordinated. -/
theorem shortTerm_blocks (c : CapacitySituation) (h1 : c.shortTermSolution = true)
    (h2 : c.exceptional = false) : c.mayCoordinate = false := by
  simp [CapacitySituation.mayCoordinate, h1, h2]

/-! ## Counterexample and witness -/

/-- Art. 2(b)(i) and last subparagraph: a counterexample: four slots (fewer than five) do not
    make a new entrant at a small airport where they are 6 % of the day's slots. -/
def smallAirportCarrier : Request :=
  { series := true, heldAtAirport := 4, heldOnService := 4, otherEnd := .thirdCountry,
    otherEndRegional := false, competitors := 3, airportShareBp := 600, systemShareBp := 600,
    groupShareBp := 600, refusedOfferWithinHour := false }

/-- Art. 2(b): fewer than five slots is not sufficient for new entrant status. -/
theorem fewer_than_five_not_sufficient :
    smallAirportCarrier.limbI = true ∧ smallAirportCarrier.standardNewEntrant = false := by
  decide

/-- Art. 2(b) and (ba): a counterexample to "the COVID-19 definition is wider": a carrier with
    four slots and 3 % of the airport's slots, whose group holds 12 %, was a new entrant under
    the permanent definition but not under Art. 2(ba). -/
def groupCarrier : Request :=
  { series := true, heldAtAirport := 4, heldOnService := 4, otherEnd := .thirdCountry,
    otherEndRegional := false, competitors := 3, airportShareBp := 300, systemShareBp := 300,
    groupShareBp := 1200, refusedOfferWithinHour := false }

/-- Art. 2(b), (ba): the group share bars only the COVID-19 definition. -/
theorem covid_definition_not_wider :
    groupCarrier.standardNewEntrant = true ∧ groupCarrier.covidNewEntrant = false := by
  decide

/-- Art. 8(2), 10(4b): a non-vacuity witness: a series of 20 slots, 10 operated and 10 unused
    because of an airport closure, keeps precedence for summer 2026. -/
def closureSeries : Series :=
  { scheduledOrProgrammed := true, allocated := 20, returnedBeforeCutoff := 0, operated := 10,
    justifiedUnused := 10, notHandedBack := 0, sanctioned := false, wetLeaseDerogation := false,
    requestedInTime := true, lostStatus := false }

/-- Art. 8(2), 10(4b): the witness keeps precedence; without the justification it would not. -/
theorem closureSeries_witness :
    retainsPrecedence (.summer 2026) closureSeries = true ∧
    retainsPrecedence (.summer 2026) { closureSeries with justifiedUnused := 0 } = false := by
  decide

end EuLaw.Aviation.Slots
