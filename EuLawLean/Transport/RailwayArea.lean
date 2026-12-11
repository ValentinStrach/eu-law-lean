import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Competition.MergerProcedure

/-!
# Directive 2012/34/EU: single European railway area (recast)

Source: Directive 2012/34/EU of the European Parliament and of the Council of 21 November 2012
establishing a single European railway area (recast), OJ L 343, 14.12.2012, p. 32,
ELI <http://data.europa.eu/eli/dir/2012/34/oj>, CELEX 32012L0034.

Version used: the consolidated text 02012L0034-20190101, retrieved from CELLAR, which includes
Directive (EU) 2016/2370 (fourth railway package, market pillar) and Commission Delegated
Decision (EU) 2017/2075 (new Annex VII). CELLAR records one later amending act, Regulation (EU)
2026/1184 of 20 May 2026 on the use of railway infrastructure capacity (OJ L, 2026/1184,
10.6.2026), read on CELLAR in its OJ text. Its Art. 78 deletes Art. 2(6), Art. 3, points (20),
(22), (23), (27) and (28), Art. 7b, Art. 36, Arts. 38 to 54, Annex IV, points 1 and 3, and
Annex VII, and rewrites Art. 1(1)(c) and Art. 27(2); by its Art. 81(2)(d) that Article applies
from 14 December 2030, and by its Art. 79(2) the deleted capacity rules no longer apply to
activities for working timetables entering into force on or after 14 December 2030; framework
agreements concluded under Art. 42 continue until expiry (Art. 79(1)). The capacity rules below
are therefore the rules in force for the working timetables up to December 2029
(`capacityRulesApply`).

Case law (operative parts read on CELLAR):
* C-144/20 (9 September 2021), points 1 and 2: Art. 56 empowers the regulatory body to require,
  on its own initiative, amendments to the charging system even without discrimination, but only
  to remedy infringements of the Directive, not on grounds of appropriateness. Point 3:
  Art. 32(1) applies also to segments without competition (public service operators).
* C-582/22 (7 March 2024): Art. 56(1), (6) and (9) preclude excluding the power of the
  regulatory body to review charges whose period of application has expired, with effect
  ex tunc; it need not itself order reimbursement where civil courts may.
* C-538/23 (22 May 2025), point 2: a mere change in the amount of mark-ups is not a modification
  of an essential element of the charging system within Art. 32(6).
* C-671/21 (28 September 2023), point 1: in scheduling and coordination (Arts. 45 and 46) the
  infrastructure manager must actively seek a satisfactory solution with applicants.

## Checked figures and rules

* Art. 2: the exclusions: Art. 2(1) (Chapter II, with Arts. 4 to 6 for controlled undertakings),
  Art. 2(2) (Chapter III), Art. 2(3) (Arts. 7, 7a to 7d, 8, 13, Chapter IV), Art. 2(3a) (lines of
  at most 100 km), Art. 2(3b), Art. 2(4), Art. 2(5) (Art. 31(5)), Art. 2(8), Art. 2(8a) (lines
  under 500 km, 10 years after 24 December 2016, renewals of at most 5 years notified at least
  12 months before expiry, Arts. 10, 13 and 56 always apply), Art. 2(9) (Channel shuttles: only
  Art. 6(1) and (4), Arts. 10, 11, 12 and 28), Art. 2(10) (transit, Art. 14 kept),
  Art. 2(11) (Art. 32(4), trains placed in service before 1985), Art. 2(12) (public-private
  partnerships before 16 June 2015), Art. 2(13) (before 24 December 2016, Art. 7d).
* Art. 3(31): vertically integrated undertaking; Art. 3(36): high-speed services, more than
  200 km, 250 km/h.
* Art. 6(1), (3), (4) and Art. 7d(1): no transfer of public funds between infrastructure and
  transport, nor of public service funds to other activities.
* Art. 7(3): four incompatibilities (a) to (d); Art. 7a(3): with a separate charging and
  allocation body, Art. 7(2) and Art. 7(3)(c) and (d) may be disapplied. Art. 7(4): no
  performance-based pay from other group entities.
* Art. 7c(1): outsourcing of functions and of works. Art. 7d(1) to (5): dividends, loans
  (ban both ways between infrastructure managers and railway undertakings, market terms within
  the group, loans before 24 December 2016 continue).
* Art. 10(1), (2): access rights; Art. 10(1a): no objection within 3 months.
* Art. 11(1) to (3): the economic equilibrium test: request within 1 month of the Art. 38(4)
  information, information and consultation within 1 month, decision within 6 weeks of all
  relevant information, reconsideration within 1 month; the access seeker may ask for
  reconsideration but not for the test. Art. 11(5): exclusive rights before 16 June 2015 or
  authorisations by 25 December 2018, at most until 25 December 2026.
* Art. 38(4): notice at least 18 months before the working timetable; information within 10 days.
* Arts. 17 to 25: licence: application in the Member State of establishment, the four
  requirements of Art. 18, good repute (Art. 19(a) to (e)), financial fitness over 12 months and
  no considerable arrears (Art. 20), review at least every five years (Art. 23(2)), temporary
  licence at most six months (Art. 24(3)), six months of inactivity (Art. 24(4)), decision within
  three months of complete information (Art. 25(2)).
* Art. 31(3) to (9): direct cost, scarcity and environmental components, cost plus reasonable
  profit in service facilities, maintenance charge capped at the net revenue loss.
* Art. 32(1): mark-ups; the three mandatory segments, no mark-up in segments not operated,
  review at least every five years, no exclusion of segments able to pay direct cost plus a
  bearable return. Art. 32(4): ETCS differentiation revenue-neutral. Art. 32(6) with Art. 27(4):
  essential changes published at least 3 months before the network statement deadline, which is
  at least 4 months before the request deadline.
* Art. 38(1), (2): no trading, a path for at most one working timetable period. Art. 42(5), (6):
  framework agreements of 5 years in principle, 15 years for specialised infrastructure.
* Art. 43 and Annex VII (Delegated Decision 2017/2075): change at midnight on the second Saturday
  of December (and June); requests at most 12 months before; provisional international paths
  11 months before; draft timetable within 4 months of the request deadline; update one month
  before; 10 hours, from 14 December 2019 18 hours, of tolerated delay; capacity restrictions:
  points (8), (11), (12), (16), (17).
* Art. 45(3): consultation of at least one month. Art. 46(3): four items disclosed;
  Art. 46(6): dispute decision within 10 working days.
* Art. 55(3): withdrawal for connections in the year before the procedure, one-year cooling-off.
* Art. 56(7): users consulted at least every two years; Art. 56(8): information within one month,
  plus at most two weeks; Art. 56(9): first steps within one month of the complaint, decision
  within six weeks of all relevant information; Art. 56(10): suspensive effect.
* Art. 63: reports by 16 December 2014 and 31 December 2024. Art. 64: transposition by
  16 June 2015; Cyprus and Malta. Art. 65: repeal from 17 June 2015. Art. 66: entry into force on
  the day after publication (15 December 2012).

## Not modelled

Arts. 4, 5, 8, 9 (financial situation), 12 (levy), 13 and 13a (service facilities, tickets),
14 and 15, 26 to 30 (network statement, contractual agreements, except Art. 27(4)), 33 to 37,
39 to 41, 47 to 54 (congestion, specialised infrastructure, ad hoc requests), 57 to 62, the
annexes other than Annex VII. Pending proposals are not modelled.

## Units

Amounts in euro cents, shares of traffic in basis points, lengths in km, speeds in km/h.

## Assumptions

1. Periods running from an event (Arts. 10(1a), 11, 24(3), 25(2), 38(4), 56) follow
   Regulation 1182/71 (`Reg1182_71.periodEndDate`), with the public holidays as a parameter.
   Periods counted back from the change of working timetable or from another date ("at least
   N months before") are checked forward: the act done on day `d` complies if `d` plus N months
   is not after the reference date (`Date.addMonths`).
2. Art. 46(6): the ten working days run from the referral to the dispute resolution system, with
   the `addWorkingDays` of `Competition.MergerProcedure` (Saturdays, Sundays and holidays
   excluded).
3. Art. 7d(5): the continuation of loans granted before 24 December 2016 at market rates covers
   every loan between legal entities of the vertically integrated undertaking, including those
   between the infrastructure manager and a railway undertaking (the paragraph makes no
   exception); the bans of Art. 7d(2) and (3) apply to the others.
4. Art. 6(1) with Art. 7d(1): public funds paid to infrastructure management stay there; public
   funds paid to transport services may not go to infrastructure management; public service
   funds (Art. 6(3)) may not go to any other activity. Transfers between commercial transport
   activities are not caught by Art. 6.
5. Art. 42(5) and (6): a period of up to 5 years is always possible; up to 15 years if justified
   under Art. 42(5) or (6); beyond 15 years only in the exceptional cases of Art. 42(6), for
   specialised infrastructure. Art. 42(5) itself states no ceiling.
6. Art. 11: the objective economic analysis on pre-determined criteria (Implementing Regulation
   2018/1795, not modelled) is an input, `equilibriumCompromised`.
7. Art. 32(1): "the market can bear" is modelled per segment by the maximum charge per train-km
   the segment can pay and the rate of return the market can bear, both inputs.
8. Art. 20(1): financial fitness compares the resources available with the actual and potential
   obligations over 12 months, both established by the applicant under realistic assumptions.
9. Art. 2(8a): the ten years from 24 December 2016 end on 24 December 2026 under Reg 1182/71.
10. Annex VII, point (11): where points (a) and (b) both apply, the earlier deadline of
    point (a) governs.
-/

namespace EuLaw.Transport.RailwayArea

open EuLaw.Time

/-! ## Dates (Arts. 63 to 66; Directive 2016/2370; Regulation 2026/1184) -/

/-- Art. 66: the Directive was published in OJ L 343 of 14 December 2012. -/
def published : Date := ⟨2012, 12, 14⟩

/-- Art. 66: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 64(1): transposition by 16 June 2015. -/
def transpositionDeadline : Date := ⟨2015, 6, 16⟩

/-- Art. 65: Directives 91/440/EEC, 95/18/EC and 2001/14/EC are repealed with effect from
    17 June 2015. -/
def repealOfPredecessors : Date := ⟨2015, 6, 17⟩

/-- Art. 63(2): report on cooperation between regulatory bodies by 16 December 2014. -/
def reportRegulatoryCooperation : Date := ⟨2014, 12, 16⟩

/-- Art. 63(1): evaluation report, including high-speed services, by 31 December 2024. -/
def reportImplementation : Date := ⟨2024, 12, 31⟩

/-- Art. 64(2), second subparagraph: Chapters II and IV need not be transposed by Cyprus and
    Malta as long as no railway system exists on their territory. -/
def chaptersIIandIVBind (cyprusOrMalta hasRailwaySystem : Bool) : Bool :=
  !cyprusOrMalta || hasRailwaySystem

/-- Arts. 2(8a), 2(13), 7d(5): the reference date 24 December 2016 (entry into force of
    Directive 2016/2370). -/
def amend2016Reference : Date := ⟨2016, 12, 24⟩

/-- Art. 2(12) and Art. 11(5)(a): the reference date 16 June 2015. -/
def ppp2015Reference : Date := ⟨2015, 6, 16⟩

/-- Regulation 2026/1184, Art. 79(2) and Art. 81(2)(d): first working timetable under the new
    capacity rules, on 14 December 2030, when Art. 78 deleting Arts. 38 to 54 applies. -/
def capacityRegulationCutoff : Date := ⟨2030, 12, 14⟩

/-- Regulation 2026/1184, Art. 79(2): Arts. 7b, 36, 38 to 54 and Annex VII apply only to working
    timetables entering into force before 14 December 2030. -/
def capacityRulesApply (timetableStart : Date) : Bool :=
  decide (timetableStart < capacityRegulationCutoff)

/-- Regulation 2026/1184, Art. 78: the provisions it deletes (Art. 7b, Art. 36, Arts. 38 to
    54), identified by article number and letter suffix (0 for none, 2 for "b"). -/
def deletedBy2026_1184 (art suffix : Nat) : Bool :=
  (art == 7 && suffix == 2) || (art == 36 && suffix == 0) ||
    (suffix == 0 && 38 ≤ art && art ≤ 54)

/-- Regulation 2026/1184, Art. 79(2): later timetables do not reopen the old rules. -/
theorem capacityRulesApply_antitone {a b : Date} (h : a ≤ b) (hb : capacityRulesApply a = false) :
    capacityRulesApply b = false := by
  have h' : a.toDays ≤ b.toDays := h
  simp only [capacityRulesApply, decide_eq_false_iff_not] at *
  intro hlt
  apply hb
  show a.toDays < capacityRegulationCutoff.toDays
  have : b.toDays < capacityRegulationCutoff.toDays := hlt
  omega

/-! ## Art. 2: exclusions from the scope -/

/-- Art. 2: a provision of the Directive, by article number, letter suffix (0 none, 1 "a",
    2 "b", ...) and paragraph (0 for the whole article). -/
structure Provision where
  /-- The article number. -/
  art : Nat
  /-- The letter suffix: 0 none, 1 "a", 2 "b", 3 "c", 4 "d". -/
  suffix : Nat := 0
  /-- The paragraph, 0 for the whole article. -/
  para : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 2: Chapter II covers Arts. 4 to 15 (with Arts. 7a to 7f and 13a). -/
def Provision.inChapterII (p : Provision) : Bool := 4 ≤ p.art && p.art ≤ 15

/-- Art. 2: Chapter III covers Arts. 16 to 25 (licensing). -/
def Provision.inChapterIII (p : Provision) : Bool := 16 ≤ p.art && p.art ≤ 25

/-- Art. 2: Chapter IV covers Arts. 26 to 57 (charging, capacity, regulatory body). -/
def Provision.inChapterIV (p : Provision) : Bool := 26 ≤ p.art && p.art ≤ 57

/-- Art. 2(3), (3a), (3b), (12): Art. 7 or one of Arts. 7a to 7d, according to `upTo`
    (the highest suffix included, 4 for "7d"). -/
def Provision.isArt7Family (p : Provision) (upTo : Nat) : Bool := p.art == 7 && p.suffix ≤ upTo

/-- Art. 2: the optional exclusions a Member State may use (Art. 2(1) and (13) are automatic and
    handled separately). -/
inductive Exclusion where
  /-- Art. 2(2): undertakings listed in points (a) to (d), from Chapter III. -/
  | art2_2
  /-- Art. 2(3): networks listed in points (a) to (d), from Arts. 7, 7a to 7d, 8, 13 and
      Chapter IV. -/
  | art2_3
  /-- Art. 2(3a): local low-traffic freight lines, from Arts. 7, 7a to 7d and 8. -/
  | art2_3a
  /-- Art. 2(3a), second sentence: the single freight operator, from Chapter IV until another
      applicant requests capacity. -/
  | art2_3aSingleOperator
  /-- Art. 2(3b): regional low-traffic passenger networks, from Arts. 7, 7a to 7d. -/
  | art2_3b
  /-- Art. 2(4): local and regional infrastructure without strategic importance, from
      Art. 8(3). -/
  | art2_4Regional
  /-- Art. 2(4): local infrastructure without strategic importance, from Arts. 7, 7a, 7c and
      Chapter IV. -/
  | art2_4Local
  /-- Art. 2(5): vehicles to and from third countries on a different gauge, from Art. 31(5). -/
  | art2_5
  /-- Art. 2(8): different-gauge infrastructure linking to a third country, from Chapter IV. -/
  | art2_8
  /-- Art. 2(8a): isolated lines under 500 km, from Chapters II and IV except Arts. 10, 13
      and 56. -/
  | art2_8a
  /-- Art. 2(10): services in transit, from Chapter II (except Art. 14) and Chapter IV. -/
  | art2_10
  /-- Art. 2(11): regional trains without ETCS placed in service before 1985, from
      Art. 32(4). -/
  | art2_11
  /-- Art. 2(12): private party to a public-private partnership concluded before 16 June 2015,
      from Arts. 7, 7a and 7d. -/
  | art2_12
  deriving DecidableEq, Repr

/-- Art. 2(2) to (12): whether an exclusion lifts the given provision. -/
def excludes : Exclusion → Provision → Bool
  | .art2_2, p => p.inChapterIII
  | .art2_3, p => p.isArt7Family 4 || (p.art == 8 && p.suffix == 0) ||
      (p.art == 13 && p.suffix == 0) || p.inChapterIV
  | .art2_3a, p => p.isArt7Family 4 || (p.art == 8 && p.suffix == 0)
  | .art2_3aSingleOperator, p => p.inChapterIV
  | .art2_3b, p => p.isArt7Family 4
  | .art2_4Regional, p => p.art == 8 && p.suffix == 0 && p.para == 3
  | .art2_4Local, p => (p.art == 7 && (p.suffix == 0 || p.suffix == 1 || p.suffix == 3)) ||
      p.inChapterIV
  | .art2_5, p => p.art == 31 && p.para == 5
  | .art2_8, p => p.inChapterIV
  | .art2_8a, p => (p.inChapterII || p.inChapterIV) &&
      !(p.suffix == 0 && (p.art == 10 || p.art == 13 || p.art == 56))
  | .art2_10, p => (p.inChapterII && !(p.art == 14 && p.suffix == 0)) || p.inChapterIV
  | .art2_11, p => p.art == 32 && p.para == 4
  | .art2_12, p => p.art == 7 && (p.suffix == 0 || p.suffix == 1 || p.suffix == 4)

/-- Art. 2(8a): Arts. 10, 13 and 56 survive the exclusion of isolated lines. -/
theorem art2_8a_keeps (p : Provision) (hs : p.suffix = 0)
    (h : p.art = 10 ∨ p.art = 13 ∨ p.art = 56) : excludes .art2_8a p = false := by
  rcases h with h | h | h <;> simp [excludes, hs, h]

/-- Art. 2(10): Art. 14 survives the transit exclusion. -/
theorem art2_10_keeps_art14 : excludes .art2_10 { art := 14 } = false := by decide

/-- Art. 2(3a) and (3b): neither touches Chapter IV (charging and capacity). -/
theorem art2_3a_3b_not_chapterIV (p : Provision) (h : p.inChapterIV = true) :
    excludes .art2_3a p = false ∧ excludes .art2_3b p = false := by
  simp only [Provision.inChapterIV, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 : p.art ≠ 7 := by omega
  have h2 : p.art ≠ 8 := by omega
  simp [excludes, Provision.isArt7Family, h1, h2]

/-- Art. 2(1): Chapter II does not apply to undertakings operating only urban, suburban or
    regional services on stand-alone or urban networks; if such an undertaking is controlled by
    an entity performing other services, Arts. 4 and 5 apply, and Art. 6 as regards the
    relationship with the controlling entity. -/
def art2_1Applies (onlyLocalServices controlledByOtherOperator : Bool) (p : Provision) : Bool :=
  !p.inChapterII || !onlyLocalServices ||
    (controlledByOtherOperator && p.suffix == 0 && (p.art == 4 || p.art == 5 || p.art == 6))

/-- Art. 2(9): undertakings providing solely shuttle services for road vehicles through undersea
    tunnels are subject only to Art. 6(1) and (4) and Arts. 10, 11, 12 and 28. -/
def channelShuttleApplies (p : Provision) : Bool :=
  p.suffix == 0 &&
    ((p.art == 6 && (p.para == 1 || p.para == 4)) || p.art == 10 || p.art == 11 ||
      p.art == 12 || p.art == 28)

/-- Art. 2(9): the shuttle operator is outside licensing (Chapter III). -/
theorem channelShuttle_no_licensing (p : Provision) (h : p.inChapterIII = true) :
    channelShuttleApplies p = false := by
  simp only [Provision.inChapterIII, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 : p.art ≠ 6 := by omega
  have h2 : p.art ≠ 10 := by omega
  have h3 : p.art ≠ 11 := by omega
  have h4 : p.art ≠ 12 := by omega
  have h5 : p.art ≠ 28 := by omega
  simp [channelShuttleApplies, h1, h2, h3, h4, h5]

/-- Art. 2(3a): a local low-traffic freight line. -/
structure LowTrafficLine where
  /-- Length in km. -/
  lengthKm : Nat
  /-- Used for freight between a mainline and points of origin and destination along it. -/
  freightFeeder : Bool
  /-- Managed by an entity other than the main infrastructure manager. -/
  separateManager : Bool
  /-- Point (a): used by a single freight operator. -/
  singleFreightOperator : Bool
  /-- Point (b): essential functions performed by a body not controlled by any railway
      undertaking. -/
  independentEssentialFunctions : Bool
  deriving DecidableEq, Repr

/-- Art. 2(3a): conditions for excluding a line from Arts. 7, 7a to 7d and 8. -/
def art2_3aEligible (l : LowTrafficLine) : Bool :=
  decide (l.lengthKm ≤ 100) && l.freightFeeder && l.separateManager &&
    (l.singleFreightOperator || l.independentEssentialFunctions)

/-- Art. 2(3a): shorter lines stay eligible (the 100 km ceiling). -/
theorem art2_3aEligible_shorter (l : LowTrafficLine) (k : Nat) (hk : k ≤ l.lengthKm)
    (h : art2_3aEligible l = true) : art2_3aEligible { l with lengthKm := k } = true := by
  unfold art2_3aEligible at h ⊢
  have h100 : l.lengthKm ≤ 100 := by
    by_cases hc : l.lengthKm ≤ 100
    · exact hc
    · simp [hc] at h
  have hk100 : decide (k ≤ 100) = true := decide_eq_true (by omega)
  have hl100 : decide (l.lengthKm ≤ 100) = true := decide_eq_true h100
  rw [hl100] at h
  simpa [hk100] using h

/-- Art. 2(8a): an isolated railway line. -/
structure IsolatedLine where
  /-- Length in km. -/
  lengthKm : Nat
  /-- Track gauge different from the main domestic network. -/
  differentGauge : Bool
  /-- Connects with a third country to which Union rail legislation does not apply. -/
  connectsThirdCountry : Bool
  /-- Managed by an infrastructure manager other than that of the main domestic network. -/
  separateManager : Bool
  deriving DecidableEq, Repr

/-- Art. 2(8a): the conditions; the line must be shorter than 500 km. -/
def art2_8aEligible (l : IsolatedLine) : Bool :=
  decide (l.lengthKm < 500) && l.differentGauge && l.connectsThirdCountry && l.separateManager

/-- Art. 2(8a): the first period ends ten years after 24 December 2016 (Reg 1182/71). -/
def art2_8aFirstPeriodEnd (hol : List Date) : Date :=
  Reg1182_71.periodEndDate hol amend2016Reference (.years 10)

/-- Art. 2(8a), second subparagraph: renewals of at most 5 years. -/
def art2_8aRenewalOk (years : Nat) : Bool := decide (years ≤ 5)

/-- Art. 2(8a), second subparagraph: the intention to renew is notified no later than 12 months
    before expiry. -/
def art2_8aNotificationOk (notified expiry : Date) : Bool := decide (notified.addMonths 12 ≤ expiry)

/-- Art. 2(12): partnerships concluded before 16 June 2015; Art. 2(13): before
    24 December 2016, without public funds and without loans or guarantees benefiting specific
    railway undertakings (automatic exclusion from Art. 7d). -/
def art2_13Excluded (concluded : Date) (publicFunds benefitsSpecificRU : Bool) : Bool :=
  decide (concluded < amend2016Reference) && !publicFunds && !benefitsSpecificRU

/-! ## Art. 3: definitions used -/

/-- Art. 3(31): the control relations (within the meaning of Regulation 139/2004). -/
structure GroupStructure where
  /-- Point (a): the infrastructure manager is controlled by an undertaking that also controls
      railway undertakings operating on its network. -/
  commonParent : Bool
  /-- Point (b): the infrastructure manager is controlled by such railway undertakings. -/
  imControlledByRU : Bool
  /-- Point (c): such railway undertakings are controlled by the infrastructure manager. -/
  ruControlledByIM : Bool
  /-- Second subparagraph: distinct divisions without legal personality. -/
  divisions : Bool
  /-- Third subparagraph: fully independent bodies both controlled directly by the State
      without an intermediary entity. -/
  directStateControlOnly : Bool
  deriving DecidableEq, Repr

/-- Art. 3(31): vertically integrated undertaking. -/
def verticallyIntegrated (g : GroupStructure) : Bool :=
  !g.directStateControlOnly && (g.commonParent || g.imControlledByRU || g.ruControlledByIM ||
    g.divisions)

/-- Art. 3(36): high-speed passenger services: no intermediate stops between places more than
    200 km apart, on specially built lines for 250 km/h or more, at those speeds on average. -/
def isHighSpeed (distanceKm averageKmh : Nat) (noIntermediateStops speciallyBuiltLine : Bool) :
    Bool :=
  noIntermediateStops && speciallyBuiltLine && decide (200 < distanceKm) && decide (250 ≤ averageKmh)

/-! ## Art. 6 and Art. 7d(1): separation of accounts and use of public funds -/

/-- Art. 6(1) and (3): the areas of activity with separate accounts. -/
inductive Activity where
  /-- Art. 6(1): management of railway infrastructure. -/
  | infrastructure
  /-- Art. 6(3): rail freight services. -/
  | freight
  /-- Art. 6(3): passenger services under a public service contract. -/
  | passengerPSO
  /-- Art. 6(3): other passenger services. -/
  | passengerOther
  /-- Art. 6(3): any other business. -/
  | otherBusiness
  deriving DecidableEq, Repr

/-- Art. 6(1): the transport services area. -/
def Activity.isTransport : Activity → Bool
  | .freight | .passengerPSO | .passengerOther => true
  | _ => false

/-- Art. 6(1), Art. 6(3) and Art. 7d(1): whether public funds paid to `src` may not be
    transferred to `dst`. -/
def publicFundTransferForbidden (src dst : Activity) : Bool :=
  src != dst &&
    (src == .infrastructure || (src.isTransport && dst == .infrastructure) || src == .passengerPSO)

/-- Art. 6(1): the prohibition runs both ways between infrastructure and transport. -/
theorem infrastructure_transport_both_ways (a : Activity) (h : a.isTransport = true) :
    publicFundTransferForbidden .infrastructure a = true ∧
      publicFundTransferForbidden a .infrastructure = true := by
  cases a <;> simp_all [publicFundTransferForbidden, Activity.isTransport]

/-- Art. 6(3): public service funds never leave the public service activity. -/
theorem pso_funds_stay (dst : Activity) (h : dst ≠ .passengerPSO) :
    publicFundTransferForbidden .passengerPSO dst = true := by
  cases dst <;> simp_all [publicFundTransferForbidden]

/-! ## Arts. 7, 7a and 7c: independence of the infrastructure manager -/

/-- Art. 7(3): positions held by an individual. -/
inductive Role where
  /-- Member of the management board of the infrastructure manager. -/
  | imManagementBoard
  /-- Member of the supervisory board of the infrastructure manager. -/
  | imSupervisoryBoard
  /-- Person in charge of decisions on the essential functions (Art. 3(2f)). -/
  | essentialFunctions
  /-- Member of the management board of a railway undertaking. -/
  | ruManagementBoard
  /-- Member of the supervisory board of a railway undertaking. -/
  | ruSupervisoryBoard
  /-- Member of the supervisory board of a group undertaking controlling both a railway
      undertaking and the infrastructure manager. -/
  | holdingSupervisoryBoard
  deriving DecidableEq, Repr

/-- Art. 7(3)(a) to (d): the incompatible pairs; with the Art. 7a(3) option (independent
    charging and allocation body) points (c) and (d) may be disapplied. -/
def incompatible (opt7a3 : Bool) : Role → Role → Bool
  | .imManagementBoard, .ruManagementBoard | .ruManagementBoard, .imManagementBoard => true
  | .essentialFunctions, .ruManagementBoard | .ruManagementBoard, .essentialFunctions => true
  | .imSupervisoryBoard, .ruSupervisoryBoard | .ruSupervisoryBoard, .imSupervisoryBoard => !opt7a3
  | .holdingSupervisoryBoard, .imManagementBoard
  | .imManagementBoard, .holdingSupervisoryBoard => !opt7a3
  | _, _ => false

/-- Art. 7(3): whether a set of concurrent positions breaches the incompatibility rules. -/
def breachesArt7_3 (opt7a3 : Bool) (roles : List Role) : Bool :=
  roles.any (fun a => roles.any (fun b => incompatible opt7a3 a b))

/-- Art. 7(3): the incompatibility is symmetric. -/
theorem incompatible_symm (o : Bool) (a b : Role) : incompatible o a b = incompatible o b a := by
  cases o <;> cases a <;> cases b <;> rfl

/-- Art. 7a(3): the option only removes incompatibilities. -/
theorem opt7a3_weakens (a b : Role) (h : incompatible true a b = true) :
    incompatible false a b = true := by
  cases a <;> cases b <;> simp_all [incompatible]

/-- Art. 7(3)(a) and (b) stay even with the Art. 7a(3) option. -/
theorem art7_3ab_always (o : Bool) :
    incompatible o .imManagementBoard .ruManagementBoard = true ∧
      incompatible o .essentialFunctions .ruManagementBoard = true := by
  cases o <;> decide

/-- Art. 7(4): sources of variable pay of the board and of essential-function decision makers. -/
inductive PaySource where
  /-- Performance-based pay from another legal entity of the integrated undertaking. -/
  | otherGroupEntity
  /-- Bonus principally related to the financial performance of particular railway
      undertakings. -/
  | particularRUPerformance
  /-- Incentives related to the overall performance of the railway system. -/
  | systemPerformance
  /-- Pay from the infrastructure manager itself. -/
  | ownEmployer
  deriving DecidableEq, Repr

/-- Art. 7(4): permitted pay sources in vertically integrated undertakings (and, by
    Art. 7a(3), for heads of divisions). -/
def payAllowed : PaySource → Bool
  | .otherGroupEntity | .particularRUPerformance => false
  | .systemPerformance | .ownEmployer => true

/-- Art. 7c(1): a task the infrastructure manager outsources. -/
inductive Task where
  /-- Essential functions (Art. 3(2f)). -/
  | essential
  /-- Other infrastructure management functions (Art. 7c(1)(a)). -/
  | otherFunction
  /-- Execution of works on development, maintenance and renewal (Art. 7c(1)(b)). -/
  | works
  deriving DecidableEq, Repr

/-- Art. 7c(1): the contractor. -/
structure Contractor where
  /-- A railway undertaking. -/
  isRU : Bool
  /-- Controls a railway undertaking. -/
  controlsRU : Bool
  /-- Is controlled by a railway undertaking. -/
  controlledByRU : Bool
  /-- Another entity of the same vertically integrated undertaking. -/
  sameGroup : Bool
  /-- Performs exclusively essential functions. -/
  exclusivelyEssential : Bool
  deriving DecidableEq, Repr

/-- Art. 7c(1): outsourcing is lawful if no conflict of interest arises and confidentiality is
    guaranteed; functions only to entities unconnected to railway undertakings (point (a));
    essential functions within the group only to an entity exclusively performing them; works
    also to railway undertakings (point (b)). -/
def outsourcingAllowed (noConflict confidential : Bool) (t : Task) (c : Contractor) : Bool :=
  noConflict && confidential &&
    match t with
    | .works => true
    | .otherFunction => !c.isRU && !c.controlsRU && !c.controlledByRU
    | .essential => !c.isRU && !c.controlsRU && !c.controlledByRU &&
        (!c.sameGroup || c.exclusivelyEssential)

/-- Art. 7c(1)(a): essential functions are never outsourced to a railway undertaking. -/
theorem essential_not_to_RU (n k : Bool) (c : Contractor) (h : c.isRU = true) :
    outsourcingAllowed n k .essential c = false := by
  simp [outsourcingAllowed, h]

/-! ## Art. 7d: financial transparency -/

/-- Art. 7d: the legal entities involved in a loan. -/
inductive Entity where
  /-- The infrastructure manager. -/
  | infrastructureManager
  /-- A railway undertaking. -/
  | railwayUndertaking
  /-- Another entity (holding, service company). -/
  | otherEntity
  deriving DecidableEq, Repr

/-- Art. 7d(2) to (5): a loan. -/
structure Loan where
  /-- The lender. -/
  lender : Entity
  /-- The borrower. -/
  borrower : Entity
  /-- Both are legal entities of the same vertically integrated undertaking. -/
  sameGroup : Bool
  /-- Granted, disbursed and serviced at market rates and conditions reflecting the
      borrower's risk profile. -/
  marketTerms : Bool
  /-- The date the loan was granted. -/
  granted : Date
  /-- Actually disbursed and serviced (Art. 7d(5)). -/
  disbursedAndServiced : Bool
  deriving DecidableEq, Repr

/-- Art. 7d(5): loans within the group granted before 24 December 2016 at market rates continue
    until maturity (Assumption 3). -/
def Loan.grandfathered (l : Loan) : Bool :=
  l.sameGroup && decide (l.granted < amend2016Reference) && l.marketTerms && l.disbursedAndServiced

/-- Art. 7d(2) and (3): direct or indirect loans between infrastructure managers and railway
    undertakings. -/
def Loan.imRU (l : Loan) : Bool :=
  (l.lender == .infrastructureManager && l.borrower == .railwayUndertaking) ||
    (l.lender == .railwayUndertaking && l.borrower == .infrastructureManager)

/-- Art. 7d(2) to (5): whether a loan is permitted. -/
def loanAllowed (l : Loan) : Bool :=
  l.grandfathered || (!l.imRU && (!l.sameGroup || l.marketTerms))

/-- Art. 7d(2): a new loan from the infrastructure manager to a railway undertaking is never
    allowed. -/
theorem no_new_im_to_ru_loan (l : Loan) (h1 : l.lender = .infrastructureManager)
    (h2 : l.borrower = .railwayUndertaking) (h3 : amend2016Reference ≤ l.granted) :
    loanAllowed l = false := by
  have h3' : ¬ l.granted < amend2016Reference := fun h => by
    have a : l.granted.toDays < amend2016Reference.toDays := h
    have b : amend2016Reference.toDays ≤ l.granted.toDays := h3
    omega
  simp [loanAllowed, Loan.grandfathered, Loan.imRU, h1, h2, h3']

/-- Art. 7d(1): dividends may be paid to owners, except to group undertakings controlling both
    a railway undertaking and the infrastructure manager. -/
def dividendAllowed (recipientControlsRUandIM : Bool) : Bool := !recipientControlsRUandIM

/-! ## Arts. 10 and 11: access rights and the economic equilibrium test -/

/-- Art. 10: the services for which access is granted. -/
inductive ServiceType where
  /-- Art. 10(1): all types of rail freight services. -/
  | freight
  /-- Art. 10(2): rail passenger services, with the right to pick up and set down passengers. -/
  | passenger
  deriving DecidableEq, Repr

/-- Art. 10(1) and (2), Art. 11(1) and (5): whether access is granted; passenger access may be
    limited under Art. 11, and third-country broad-gauge services under Art. 10(1a). -/
def accessRight (s : ServiceType) (limitedUnderArt11 limitedUnderArt10_1a : Bool) : Bool :=
  !limitedUnderArt10_1a && match s with
    | .freight => true
    | .passenger => !limitedUnderArt11

/-- Art. 11: freight access is never limited by the economic equilibrium test. -/
theorem freight_not_limited_by_art11 (b : Bool) : accessRight .freight b false = true := rfl

/-- Art. 10(1a): the Member State may adopt the limitation if no one objects within 3 months
    after submitting the draft. -/
def art10_1aMayAdopt (hol : List Date) (submitted today : Date) (objection : Bool) : Bool :=
  !objection && decide (Reg1182_71.periodEndDate hol submitted (.months 3) < today)

/-- Art. 11(1): the limitation is possible only where a public service contract covers the same
    or an alternative route and the regulatory body finds the economic equilibrium compromised. -/
def art11_1MayLimit (pscOnRoute equilibriumCompromised : Bool) : Bool :=
  pscOnRoute && equilibriumCompromised

/-- Art. 11(2) and (3): the parties in the procedure. -/
inductive Party where
  /-- The competent authority that awarded the public service contract. -/
  | awardingAuthority
  /-- Another interested competent authority with the right to limit access. -/
  | otherAuthority
  /-- The infrastructure manager. -/
  | infrastructureManager
  /-- The railway undertaking performing the public service contract. -/
  | pscOperator
  /-- The railway undertaking seeking access. -/
  | accessSeeker
  deriving DecidableEq, Repr

/-- Art. 11(2)(a) to (d): who may request the economic equilibrium test. -/
def mayRequestTest : Party → Bool
  | .accessSeeker => false
  | _ => true

/-- Art. 11(3)(a) to (d): who may request reconsideration (the access seeker included; the
    "other interested authority" is read into "the relevant competent authorities"). -/
def mayRequestReconsideration : Party → Bool
  | _ => true

/-- Art. 11(2) and (3): the new entrant may ask for reconsideration but not for the test. -/
theorem accessSeeker_asymmetry :
    mayRequestTest .accessSeeker = false ∧ mayRequestReconsideration .accessSeeker = true :=
  ⟨rfl, rfl⟩

/-- Art. 11(2): the request is submitted within 1 month from receipt of the Art. 38(4)
    information. -/
def testRequestDeadline (hol : List Date) (infoReceived : Date) : Date :=
  Reg1182_71.periodEndDate hol infoReceived (.months 1)

/-- Art. 11(2): the regulatory body asks for information and starts consultation within one
    month of the request. -/
def testConsultationDeadline (hol : List Date) (requestReceived : Date) : Date :=
  Reg1182_71.periodEndDate hol requestReceived (.months 1)

/-- Art. 11(2): reasoned decision within six weeks of receipt of all relevant information. -/
def testDecisionDeadline (hol : List Date) (allInfo : Date) : Date :=
  Reg1182_71.periodEndDate hol allInfo (.weeks 6)

/-- Art. 11(3): reconsideration requested within 1 month of notification of the decision. -/
def reconsiderationDeadline (hol : List Date) (notified : Date) : Date :=
  Reg1182_71.periodEndDate hol notified (.months 1)

/-- Art. 11(2): the decision deadline is at least 42 days after the complete file. -/
theorem testDecision_after (hol : List Date) (allInfo : Date) :
    allInfo.toDays + 42 ≤ (testDecisionDeadline hol allInfo).toDays := by
  unfold testDecisionDeadline Reg1182_71.periodEndDate
  rw [(Date.ofDays_spec _).2]
  have := Reg1182_71.lastDay_le_periodEnd hol allInfo (.weeks 6)
  simpa [Reg1182_71.Period.lastDay] using this

/-- Art. 11(2): a later complete file never brings the decision deadline forward. -/
theorem testDecision_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : testDecisionDeadline hol a ≤ testDecisionDeadline hol b := by
  show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  exact Reg1182_71.periodEnd_mono ha hb h hol _

/-- Art. 11(5): the grounds for limiting domestic passenger access. -/
structure Art11_5Case where
  /-- Point (a): exclusive rights under a public service contract, with the award date. -/
  exclusiveRightAwarded : Option Date
  /-- Point (b): additional right awarded after a fair competitive tender, with the date. -/
  tenderedAuthorisation : Option Date
  /-- The operators receive no compensation. -/
  noCompensation : Bool
  /-- The end of the original contract or authorisation. -/
  originalEnd : Date
  deriving DecidableEq, Repr

/-- Art. 11(5): the outer limit, 25 December 2026. -/
def art11_5Sunset : Date := ⟨2026, 12, 25⟩

/-- Art. 11(5): whether the grounds are met: exclusive rights before 16 June 2015, or an
    authorisation awarded by 25 December 2018, and no compensation. -/
def art11_5Eligible (c : Art11_5Case) : Bool :=
  c.noCompensation &&
    ((match c.exclusiveRightAwarded with
      | some d => decide (d < ppp2015Reference)
      | none => false) ||
     (match c.tenderedAuthorisation with
      | some d => decide (d ≤ (⟨2018, 12, 25⟩ : Date))
      | none => false))

/-- Art. 11(5), last subparagraph: the limitation lasts for the original duration or until
    25 December 2026, whichever is shorter. -/
def art11_5Limited (c : Art11_5Case) (d : Date) : Bool :=
  art11_5Eligible c && decide (d ≤ c.originalEnd) && decide (d ≤ art11_5Sunset)

/-- Art. 11(5): no limitation survives 25 December 2026. -/
theorem art11_5_sunset (c : Art11_5Case) (d : Date) (h : art11_5Limited c d = true) :
    d ≤ art11_5Sunset := by
  simp only [art11_5Limited, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 38(4): the applicant informs the infrastructure managers and regulatory bodies no less
    than 18 months before the working timetable enters into force. -/
def art38_4NoticeOk (notice timetableStart : Date) : Bool :=
  decide (notice.addMonths 18 ≤ timetableStart)

/-- Art. 38(4): the regulatory body informs the authorities and the public service operator at
    the latest within 10 days. -/
def art38_4InformDeadline (hol : List Date) (received : Date) : Date :=
  Reg1182_71.periodEndDate hol received (.days 10)

/-! ## Chapter III: licensing of railway undertakings (Arts. 16 to 25) -/

/-- Art. 19(a) to (e): facts excluding good repute of the undertaking or its managers. -/
structure ReputeFacts where
  /-- Point (a): convicted of serious criminal offences, including commercial ones. -/
  seriousCriminalConviction : Bool := false
  /-- Point (b): declared bankrupt. -/
  bankrupt : Bool := false
  /-- Point (c): convicted of serious offences under transport legislation. -/
  transportOffence : Bool := false
  /-- Point (d): convicted of serious or repeated failure of social, labour, safety or (for
      cross-border freight) customs obligations. -/
  socialLabourCustomsFailure : Bool := false
  /-- Point (e): convicted of serious offences under binding collective agreements. -/
  collectiveAgreementOffence : Bool := false
  deriving DecidableEq, Repr

/-- Art. 19: good repute. -/
def goodRepute (r : ReputeFacts) : Bool :=
  !r.seriousCriminalConviction && !r.bankrupt && !r.transportOffence &&
    !r.socialLabourCustomsFailure && !r.collectiveAgreementOffence

/-- Arts. 17 to 22: an undertaking applying for a licence. -/
structure LicenceApplicant where
  /-- Art. 17(1): applies in the Member State where it is established. -/
  establishedInLicensingState : Bool := true
  /-- Art. 19. -/
  repute : ReputeFacts := {}
  /-- Art. 20(1): resources available over the next 12 months, in cents. -/
  resources12MonthsCents : Nat
  /-- Art. 20(1): actual and potential obligations over 12 months, in cents. -/
  obligations12MonthsCents : Nat
  /-- Art. 20(3): considerable or recurrent arrears of taxes or social security. -/
  arrears : Bool := false
  /-- Art. 21: management organisation with the necessary knowledge or experience. -/
  professionalCompetence : Bool := true
  /-- Art. 22: adequate insurance or guarantees for civil liability. -/
  liabilityCover : Bool := true
  deriving DecidableEq, Repr

/-- Art. 20(1) and (3): financial fitness over 12 months, without considerable arrears. -/
def financiallyFit (a : LicenceApplicant) : Bool :=
  decide (a.obligations12MonthsCents ≤ a.resources12MonthsCents) && !a.arrears

/-- Art. 17(1) to (3) and Art. 18: the undertaking is entitled to a licence iff it meets the
    four requirements in the Member State where it is established. -/
def licenceGrantable (a : LicenceApplicant) : Bool :=
  a.establishedInLicensingState && goodRepute a.repute && financiallyFit a &&
    a.professionalCompetence && a.liabilityCover

/-- Art. 20: more resources never make an applicant unfit. -/
theorem financiallyFit_mono (a : LicenceApplicant) (k : Nat) (h : financiallyFit a = true) :
    financiallyFit { a with resources12MonthsCents := a.resources12MonthsCents + k } = true := by
  simp only [financiallyFit, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨by omega, h.2⟩

/-- Art. 20(3): arrears exclude a licence whatever the resources. -/
theorem arrears_block (a : LicenceApplicant) (h : a.arrears = true) :
    licenceGrantable a = false := by
  simp [licenceGrantable, financiallyFit, h]

/-- Art. 17(4): a licence is needed to provide services but does not in itself give access to
    the infrastructure. -/
def mayOperate (licensed accessAgreement : Bool) : Bool := licensed && accessAgreement

/-- Art. 23(1) and (2): a licence is valid throughout the Union as long as the obligations are
    met; an optional regular review takes place at least every five years. -/
def reviewIntervalOk (years : Nat) : Bool := decide (years ≤ 5)

/-- Art. 24(1): the licensing authority shall suspend or revoke the licence when the railway
    undertaking can no longer meet the requirements. -/
def mustSuspendOrRevoke (stillMeetsRequirements : Bool) : Bool := !stillMeetsRequirements

/-- Art. 24(3): grounds of a suspension or revocation. -/
inductive WithdrawalGround where
  /-- Non-compliance with financial fitness. -/
  | financialFitness
  /-- Any other requirement. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 24(3): a temporary licence is possible only after a withdrawal for financial fitness,
    pending reorganisation, if safety is not jeopardised. -/
def temporaryLicencePossible (g : WithdrawalGround) (safetyOk : Bool) : Bool :=
  g == .financialFitness && safetyOk

/-- Art. 24(3): the temporary licence is not valid for more than six months after its issue. -/
def temporaryLicenceEnd (hol : List Date) (issued : Date) : Date :=
  Reg1182_71.periodEndDate hol issued (.months 6)

/-- Art. 24(4): the authority may require resubmission or suspend after six months of
    cessation, or if operations have not started within six months of the grant (or the longer
    period fixed at the undertaking's request). -/
def inactivityGround (granted today : Date) (started : Bool) (ceasedSince : Option Date)
    (startMonths : Nat := 6) : Bool :=
  (!started && decide (granted.addMonths (max startMonths 6) ≤ today)) ||
    (match ceasedSince with
     | some c => decide (c.addMonths 6 ≤ today)
     | none => false)

/-- Art. 24(7): a licence is not retained in bankruptcy proceedings without a realistic
    prospect of restructuring. -/
def mustNotRetain (bankruptcyProceedings realisticRestructuring : Bool) : Bool :=
  bankruptcyProceedings && !realisticRestructuring

/-- Art. 25(2): decision as soon as possible, but not more than three months after all relevant
    information (notably Annex III) has been submitted. -/
def licenceDecisionDeadline (hol : List Date) (complete : Date) : Date :=
  Reg1182_71.periodEndDate hol complete (.months 3)

/-- Art. 25(2): a later complete file never brings the deadline forward. -/
theorem licenceDecision_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : licenceDecisionDeadline hol a ≤ licenceDecisionDeadline hol b := by
  show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  exact Reg1182_71.periodEnd_mono ha hb h hol _

/-! ## Arts. 31 and 32: charging -/

/-- Art. 31(3) to (5) and Art. 32(1): the charge for the minimum access package for one train
    run, in cents. -/
structure TrainCharge where
  /-- Art. 31(3): the cost directly incurred as a result of operating the train service. -/
  directCostCents : Nat
  /-- Art. 31(4): optional scarcity charge in periods of congestion. -/
  scarcityCents : Nat := 0
  /-- Art. 31(5): optional modification for environmental effects (surcharge part). -/
  environmentalCents : Nat := 0
  /-- Art. 32(1): optional mark-up. -/
  markupCents : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 31(3) to (5), Art. 32(1): the total charge. -/
def TrainCharge.total (c : TrainCharge) : Nat :=
  c.directCostCents + c.scarcityCents + c.environmentalCents + c.markupCents

/-- Art. 31(3): never below the direct cost. -/
theorem total_ge_directCost (c : TrainCharge) : c.directCostCents ≤ c.total := by
  unfold TrainCharge.total; omega

/-- Art. 31(3): without the optional components, the charge is the direct cost. -/
theorem total_eq_directCost (d : Nat) : ({ directCostCents := d } : TrainCharge).total = d := by
  simp [TrainCharge.total]

/-- Art. 31(5), fourth subparagraph: environmental charging that increases the infrastructure
    manager's overall revenue is allowed only if environmental costs are charged to road
    freight under Union law. -/
def environmentalChargingAllowed (increasesRevenue roadFreightCharged : Bool) : Bool :=
  !increasesRevenue || roadFreightCharged

/-- Art. 31(7): track access and services in service facilities: at most cost plus reasonable
    profit. -/
def serviceFacilityChargeOk (chargeCents costCents reasonableProfitCents : Nat) : Bool :=
  decide (chargeCents ≤ costCents + reasonableProfitCents)

/-- Art. 31(8): the same cap for additional and ancillary services offered by one supplier. -/
def ancillaryChargeOk (singleSupplier : Bool) (chargeCents costCents profitCents : Nat) : Bool :=
  !singleSupplier || decide (chargeCents ≤ costCents + profitCents)

/-- Art. 31(9): charges for capacity used for maintenance do not exceed the net revenue loss. -/
def maintenanceChargeOk (chargeCents netRevenueLossCents : Nat) : Bool :=
  decide (chargeCents ≤ netRevenueLossCents)

/-- Art. 32(1), third subparagraph: the market segments. -/
inductive SegmentKind where
  /-- Freight services. -/
  | freight
  /-- Passenger services under a public service contract. -/
  | passengerPSO
  /-- Other passenger services. -/
  | passengerOther
  /-- A further segment (Annex VI, point 1, commodities, passengers). -/
  | further (code : Nat)
  deriving DecidableEq, Repr

/-- Art. 32(1), third subparagraph: the list contains at least the three mandatory segments. -/
def segmentListOk (l : List SegmentKind) : Bool :=
  l.contains .freight && l.contains .passengerPSO && l.contains .passengerOther

/-- Art. 32(1): a market segment and its mark-up. -/
structure Segment where
  /-- The kind of segment. -/
  kind : SegmentKind
  /-- Fifth subparagraph: railway undertakings currently operate in it. -/
  currentlyOperated : Bool
  /-- The highest charge per train run the segment can pay, in cents (Assumption 7). -/
  canPayCents : Nat
  /-- The rate of return the market can bear, per train run, in cents. -/
  bearableReturnCents : Nat
  /-- The mark-up applied, in cents per train run. -/
  markupCents : Nat
  deriving DecidableEq, Repr

/-- Art. 32(1), second subparagraph: the charge does not exclude a segment that can pay at least
    the direct cost plus a bearable rate of return. -/
def notExcluded (directCostCents : Nat) (s : Segment) : Bool :=
  decide (s.canPayCents < directCostCents + s.bearableReturnCents) ||
    decide (directCostCents + s.markupCents ≤ s.canPayCents)

/-- Art. 32(1): mark-ups lawful for a segment: none where no one operates (fifth subparagraph),
    and no exclusion (second subparagraph). -/
def markupOk (directCostCents : Nat) (s : Segment) : Bool :=
  (s.currentlyOperated || s.markupCents == 0) && notExcluded directCostCents s

/-- Art. 32(1): a mark-up not exceeding the bearable return never excludes a segment. -/
theorem notExcluded_of_le_return (d : Nat) (s : Segment) (h : s.markupCents ≤ s.bearableReturnCents) :
    notExcluded d s = true := by
  simp only [notExcluded, Bool.or_eq_true, decide_eq_true_eq]
  omega

/-- Art. 32(1): a segment nobody operates bears no mark-up in a lawful scheme. -/
theorem no_markup_unoperated (d : Nat) (s : Segment) (h1 : s.currentlyOperated = false)
    (h2 : markupOk d s = true) : s.markupCents = 0 := by
  simp only [markupOk, h1, Bool.false_or, Bool.and_eq_true, beq_iff_eq] at h2
  exact h2.1

/-- Art. 32(1), sixth subparagraph: the list of segments is reviewed at least every five years. -/
def segmentReviewOk (lastReview nextReview : Date) : Bool :=
  decide (nextReview ≤ lastReview.addMonths 60)

/-- Art. 32(4): ETCS differentiation does not increase the overall revenue. -/
def etcsDifferentiationOk (revenueWithCents revenueWithoutCents : Nat) : Bool :=
  decide (revenueWithCents ≤ revenueWithoutCents)

/-- Art. 32(6): a change to the charging system. -/
inductive ChargingChange where
  /-- A mere change in the amount of mark-ups (C-538/23, point 2: not essential). -/
  | markupAmountOnly
  /-- Any other change, essential or not. -/
  | other (essential : Bool)
  deriving DecidableEq, Repr

/-- Art. 32(6) as interpreted in C-538/23: whether advance publication is required. -/
def ChargingChange.essential : ChargingChange → Bool
  | .markupAmountOnly => false
  | .other e => e

/-- Art. 27(4): the network statement is published no less than four months before the request
    deadline. -/
def networkStatementOk (published requestDeadline : Date) : Bool :=
  decide (published.addMonths 4 ≤ requestDeadline)

/-- Art. 32(6): essential changes are made public at least three months before the deadline for
    publishing the network statement. -/
def essentialChangeNoticeOk (c : ChargingChange) (madePublic nsDeadline : Date) : Bool :=
  !c.essential || decide (madePublic.addMonths 3 ≤ nsDeadline)

/-! ## Arts. 38 to 46 and Annex VII: capacity allocation -/

/-- Art. 38(1): use of capacity by a railway undertaking for a non-railway-undertaking applicant
    is not a transfer; any other change of user is. -/
def isTransfer (userDiffersFromRecipient forApplicant : Bool) : Bool :=
  userDiffersFromRecipient && !forApplicant

/-- Art. 38(1), second subparagraph: trading leads to exclusion from further allocation. -/
def excludedFromAllocation (traded : Bool) : Bool := traded

/-- Art. 38(2): a train path is granted for at most one working timetable period. -/
def pathDurationOk (timetablePeriods : Nat) : Bool := decide (timetablePeriods ≤ 1)

/-- Art. 42(5) and (6): a framework agreement. -/
structure FrameworkAgreement where
  /-- The duration in years. -/
  years : Nat
  /-- Art. 42(5): justified by commercial contracts, specialised investments or risks, or
      Art. 42(6): substantial long-term investment, duly justified. -/
  justified : Bool := false
  /-- Art. 42(6): services using specialised infrastructure (Art. 49). -/
  specialisedInfrastructure : Bool := false
  /-- Art. 42(6): an exceptional case of large-scale, long-term investment. -/
  exceptional : Bool := false
  deriving DecidableEq, Repr

/-- Art. 42(5) and (6): the permitted duration (Assumption 5). -/
def frameworkDurationOk (f : FrameworkAgreement) : Bool :=
  decide (f.years ≤ 5) || (decide (f.years ≤ 15) && f.justified) ||
    (f.specialisedInfrastructure && f.exceptional && f.justified)

/-- Art. 42(5): a shorter agreement with the same justification remains lawful. -/
theorem frameworkDurationOk_shorter (f : FrameworkAgreement) (k : Nat) (hk : k ≤ f.years)
    (h : frameworkDurationOk f = true) : frameworkDurationOk { f with years := k } = true := by
  simp only [frameworkDurationOk, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at *
  rcases h with (h | h) | h
  · exact Or.inl (Or.inl (by omega))
  · exact Or.inl (Or.inr ⟨by omega, h.2⟩)
  · exact Or.inr h

/-- Art. 42(5): five years never need a justification. -/
theorem framework_five_years (f : FrameworkAgreement) (h : f.years ≤ 5) :
    frameworkDurationOk f = true := by
  simp [frameworkDurationOk, h]

/-- Annex VII, point (2): numeric index of a weekday, Monday 0. -/
def weekdayIndex : Weekday → Nat
  | .monday => 0
  | .tuesday => 1
  | .wednesday => 2
  | .thursday => 3
  | .friday => 4
  | .saturday => 5
  | .sunday => 6

/-- Annex VII, point (2): the second Saturday of month `m` of year `y`. -/
def secondSaturday (y m : Nat) : Date :=
  let first : Date := ⟨y, m, 1⟩
  let offset := (5 + 7 - weekdayIndex first.weekday) % 7
  ⟨y, m, 1 + offset + 7⟩

/-- Art. 43(1) and Annex VII, points (1) and (2): the working timetable is established once per
    calendar year and changes at midnight on the second Saturday in December. -/
def timetableChange (y : Nat) : Date := secondSaturday y 12

/-- Annex VII, point (2): the adjustment after the winter, at midnight on the second Saturday in
    June. -/
def juneAdjustment (y : Nat) : Date := secondSaturday y 6

/-- Art. 44(2) and Annex VII, point (3): requests for the working timetable meet the deadline,
    which is no more than 12 months before the change. -/
def requestDeadlineOk (deadline change : Date) : Bool :=
  decide (change ≤ deadline.addMonths 12) && decide (deadline < change)

/-- Annex VII, point (4): provisional international paths no later than 11 months before the
    change. -/
def provisionalPathsOk (established change : Date) : Bool :=
  decide (established.addMonths 11 ≤ change)

/-- Annex VII, point (5): the draft working timetable at the latest four months after the
    request deadline. -/
def draftTimetableOk (draft requestDeadline : Date) : Bool :=
  decide (draft ≤ requestDeadline.addMonths 4)

/-- Annex VII, point (6): the draft is updated no later than one month before the change. -/
def draftUpdateOk (updated change : Date) : Bool :=
  decide (updated.addMonths 1 ≤ change)

/-- Annex VII, point (7): the delay, in hours, up to which a train crossing to another network
    keeps its path: 10 hours, and 18 hours from 14 December 2019. -/
def maxCrossingDelayHours (d : Date) : Nat :=
  if d < (⟨2019, 12, 14⟩ : Date) then 10 else 18

/-- Annex VII, point (7): the path is not considered cancelled unless the applicant says the
    train will not cross. -/
def pathKept (d : Date) (delayHours : Nat) (applicantCancelled : Bool) : Bool :=
  !applicantCancelled && decide (delayHours ≤ maxCrossingDelayHours d)

/-- Annex VII, point (7): the tolerance is 10 or 18 hours. -/
theorem maxCrossingDelay_bounds (d : Date) :
    10 ≤ maxCrossingDelayHours d ∧ maxCrossingDelayHours d ≤ 18 := by
  unfold maxCrossingDelayHours; split <;> omega

/-- Annex VII, points (8) to (17): a temporary capacity restriction. -/
structure Restriction where
  /-- Duration in consecutive days. -/
  days : Nat
  /-- Share of the estimated daily traffic on the line cancelled, re-routed or replaced, in
      basis points. -/
  trafficBp : Nat
  deriving DecidableEq, Repr

/-- Annex VII, point (8): restrictions of more than seven consecutive days affecting more than
    30 % of the traffic are published 24 and 12 months ahead. -/
def Restriction.major (r : Restriction) : Bool := decide (7 < r.days) && decide (3000 < r.trafficBp)

/-- Annex VII, point (8): first publication at least 24 months, second at least 12 months
    before the change of working timetable. -/
def publicationsOk (first second change : Date) : Bool :=
  decide (first.addMonths 24 ≤ change) && decide (second.addMonths 12 ≤ change)

/-- Annex VII, point (11): the coordination deadline before the change, as (months, days), for
    restrictions not limited to one network: (a) 18 months for more than 50 % over more than
    30 days; (b) 13 months and 15 days for more than 30 % over more than seven days; (c) the
    same for more than 50 % over seven days or less. -/
def coordinationLead (r : Restriction) : Option (Nat × Nat) :=
  if 30 < r.days && 5000 < r.trafficBp then some (18, 0)
  else if 7 < r.days && 3000 < r.trafficBp then some (13, 15)
  else if r.days ≤ 7 && 5000 < r.trafficBp then some (13, 15)
  else none

/-- Annex VII, point (11): coordination completed in time. -/
def coordinationOk (r : Restriction) (completed change : Date) : Bool :=
  match coordinationLead r with
  | some (m, d) => decide ((completed.addMonths m).addDays d ≤ change)
  | none => true

/-- Annex VII, point (12): short restrictions (seven days or less, more than 10 %) known at least
    6 months and 15 days ahead: consultation, update four months before the change. -/
def Restriction.short (r : Restriction) : Bool := decide (r.days ≤ 7) && decide (1000 < r.trafficBp)

/-- Annex VII, point (12): offered paths at least four months (passenger) or one month (freight)
    before the restriction begins, unless agreed otherwise. -/
def offeredPathsLeadMonths : ServiceType → Nat
  | .passenger => 4
  | .freight => 1

/-- Annex VII, point (16): on request, at least two alternatives compared, for restrictions of
    at least 30 days affecting more than 50 %. -/
def Restriction.alternativesOnRequest (r : Restriction) : Bool :=
  decide (30 ≤ r.days) && decide (5000 < r.trafficBp)

/-- Annex VII, point (17): re-routing criteria for restrictions of more than 30 days affecting
    more than 50 %. -/
def Restriction.reroutingCriteria (r : Restriction) : Bool :=
  decide (30 < r.days) && decide (5000 < r.trafficBp)

/-- Annex VII, points (8) and (12): the two regimes are disjoint. -/
theorem major_short_disjoint (r : Restriction) : !(r.major && r.short) = true := by
  simp only [Restriction.major, Restriction.short]
  by_cases h : 7 < r.days <;> simp [h] <;> omega

/-- Annex VII, points (16) and (17): re-routing criteria imply the comparison of alternatives. -/
theorem rerouting_implies_alternatives (r : Restriction) (h : r.reroutingCriteria = true) :
    r.alternativesOnRequest = true := by
  simp only [Restriction.reroutingCriteria, Restriction.alternativesOnRequest, Bool.and_eq_true,
    decide_eq_true_eq] at *
  exact ⟨by omega, h.2⟩

/-- Art. 45(3): interested parties have at least one month to comment on the draft working
    timetable. -/
def consultationPeriodOk (opened closes : Date) : Bool :=
  decide (opened.addMonths 1 ≤ closes)

/-- Art. 46(3)(a) to (d): the information disclosed in coordination, without the identity of
    other applicants unless they agree. -/
inductive CoordinationInfo where
  /-- Point (a): paths requested by all other applicants on the same routes. -/
  | requestedPaths
  /-- Point (b): paths allocated on a preliminary basis on the same routes. -/
  | preliminaryAllocations
  /-- Point (c): alternative paths proposed under Art. 46(2). -/
  | alternatives
  /-- Point (d): full details of the allocation criteria. -/
  | criteria
  deriving DecidableEq, Repr

/-- Art. 46(3): the full list of disclosed items. -/
def coordinationDisclosure : List CoordinationInfo :=
  [.requestedPaths, .preliminaryAllocations, .alternatives, .criteria]

/-- Art. 46(3): every item is disclosed. -/
theorem coordinationDisclosure_complete (i : CoordinationInfo) : i ∈ coordinationDisclosure := by
  cases i <;> simp [coordinationDisclosure]

/-- Art. 46(6): where the dispute resolution system is applied, a decision within 10 working
    days (Assumption 2). -/
def allocationDisputeDeadline (hol : List Date) (referred : Date) : Date :=
  Competition.MergerProcedure.periodEnd hol referred 10

/-- Art. 46(6): ten working days last at least ten calendar days. -/
theorem allocationDispute_after (hol : List Date) (referred : Date) :
    referred.toDays + 10 ≤ (allocationDisputeDeadline hol referred).toDays := by
  unfold allocationDisputeDeadline Competition.MergerProcedure.periodEnd
  rw [(Date.ofDays_spec _).2]
  exact Competition.MergerProcedure.add_le_addWorkingDays hol _ 10

/-! ## Arts. 55 and 56: the regulatory body -/

/-- Art. 55(3), third subparagraph: a decision maker withdraws from cases concerning an
    undertaking with which a connection existed during the year before the procedure. -/
def mustWithdraw (connectionEnded procedureLaunched : Date) : Bool :=
  decide (procedureLaunched ≤ connectionEnded.addMonths 12)

/-- Art. 55(3), fifth subparagraph: no position with a regulated undertaking for at least one
    year after the term. -/
def coolingOffOk (termEnded newPosition : Date) : Bool :=
  decide (termEnded.addMonths 12 ≤ newPosition)

/-- Art. 56(7): users are consulted regularly and at least every two years. -/
def userConsultationOk (last next : Date) : Bool :=
  decide (next ≤ last.addMonths 24)

/-- Art. 56(8): information is supplied within the period set, at most one month, extended in
    exceptional circumstances by at most two weeks. -/
def informationDeadline (hol : List Date) (requested : Date) (extensionWeeks : Nat) : Date :=
  if extensionWeeks = 0 then Reg1182_71.periodEndDate hol requested (.months 1)
  else Reg1182_71.periodEndDate hol (requested.addMonths 1) (.weeks (min extensionWeeks 2))

/-- Art. 56(9): within 1 month of the complaint, the body asks for information and starts
    consultations. -/
def complaintFirstStepDeadline (hol : List Date) (received : Date) : Date :=
  Reg1182_71.periodEndDate hol received (.months 1)

/-- Art. 56(9): reasoned decision within six weeks from receipt of all relevant information. -/
def complaintDecisionDeadline (hol : List Date) (allInfo : Date) : Date :=
  Reg1182_71.periodEndDate hol allInfo (.weeks 6)

/-- Art. 56(9) and Art. 11(2): the same six-week limit. -/
theorem complaint_and_test_same (hol : List Date) (d : Date) :
    complaintDecisionDeadline hol d = testDecisionDeadline hol d := rfl

/-- Art. 56(9), third subparagraph: outcomes of an appeal against a refusal of capacity or the
    terms of an offer. -/
inductive CapacityAppealOutcome where
  /-- No modification of the infrastructure manager's decision is required. -/
  | confirm
  /-- Modification in accordance with the regulatory body's directions. -/
  | requireModification
  deriving DecidableEq, Repr

/-- Art. 56(10): an appeal suspends the decision only where its immediate effect may cause
    irretrievable or manifestly excessive damage to the appellant. -/
def suspensiveEffectPossible (irretrievableOrExcessiveDamage : Bool) : Bool :=
  irretrievableOrExcessiveDamage

/-- Art. 56 as interpreted in C-144/20, points 1 and 2: an own-initiative decision requiring
    amendments to the charging system is lawful if it remedies an infringement of the
    Directive and is not based on appropriateness; discrimination is not required. -/
def ownInitiativeAmendmentLawful (remediesInfringement appropriatenessOnly : Bool) : Bool :=
  remediesInfringement && !appropriatenessOnly

/-- Art. 56(1), (6) and (9) as interpreted in C-582/22: national law respects Art. 56 only if
    the regulatory body may review expired charges ex tunc, and reimbursement can be ordered by
    the body or by civil courts. -/
def nationalReviewRegimeOk (reviewExpiredCharges bodyOrdersRefund civilCourtsOrderRefund : Bool) :
    Bool :=
  reviewExpiredCharges && (bodyOrdersRefund || civilCourtsOrderRefund)

/-- C-582/22, point 1: excluding review of expired charges always breaches Art. 56. -/
theorem no_review_of_expired_breaches (a b : Bool) : nationalReviewRegimeOk false a b = false :=
  rfl

end EuLaw.Transport.RailwayArea
