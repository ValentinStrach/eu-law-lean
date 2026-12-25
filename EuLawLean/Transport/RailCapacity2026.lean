import EuLawLean.Transport.RailwayArea
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2026/1184: use of railway infrastructure capacity

Source: Regulation (EU) 2026/1184 of the European Parliament and of the Council of 20 May 2026
on the use of railway infrastructure capacity in the single European railway area, amending
Directive 2012/34/EU and repealing Regulation (EU) No 913/2010, OJ L, 2026/1184, 10.6.2026,
ELI <http://data.europa.eu/eli/reg/2026/1184/oj>, CELEX 32026R1184.

## Version used

The original OJ text (32026R1184), read on EUR-Lex on 25 December 2026. The EUR-Lex page gives
the act as "In force" and lists no consolidated version and no amending act.

The Regulation is staged (Art. 81). On 25 December 2026 apply: Chapter I apart from Arts. 2
and 3, Art. 7 (European framework for capacity management), Arts. 46 and 49 of Chapter III,
Chapters IV to VII apart from Arts. 66 and 78, and the empowerments listed in Art. 81(3).
Art. 29(2), Art. 30(1), Art. 50 and Art. 66 apply from 31 December 2027, Art. 10(1) and (2)
from 1 January 2029. Arts. 2 and 3, the rest of Chapter II (the whole planning and allocation
process) and the rest of Chapter III apply only to activities for working timetables entering
into force on or after 14 December 2030, and Art. 78 (deletions in Directive 2012/34/EU)
applies from 14 December 2030. Until then the capacity rules of Directive 2012/34/EU
(`EuLaw.Transport.RailwayArea`, Arts. 38 to 54 and Annex VII) govern; Art. 79(2) switches them
off for exactly the timetables that the new rules govern (`transition_exclusive`).
Regulation (EU) No 913/2010 (`EuLaw.Transport.RailFreightCorridors`) is repealed with effect
from 14 December 2030 (Art. 80(1)).

## Checked figures and rules

* Art. 1(6): no application to Cyprus and Malta while they have no railway system.
* Art. 12(2): Member States inform within 10 days of a refusal or withdrawal on public order
  or public security grounds.
* Art. 14(2): at least three types of services; Art. 14(8): planning starts five years before
  the change of working timetable. Art. 17(2): market study at least every five years.
* Art. 23(1), (4): the three grounds for declaring infrastructure highly utilised or
  congested; conflicting requests alone are not a ground. Annex II: 85 % (heterogeneous) or
  90 % (homogeneous) of theoretical capacity for highly utilised, 95 % for congested, for more
  than four hours on more than 200 (highly utilised) or 250 (congested) days per year.
* Art. 23(5), Art. 24(1): capacity analysis within six months of the declaration, unless a
  capacity-enhancement plan was carried out in the five preceding years or is being
  implemented. Art. 25(1): plan within six months of the analysis, for congested
  infrastructure only. Art. 25(4), (5): scarcity charges cease without a plan or without
  progress, unless the regulatory body approves for reasons beyond control or non-viability.
* Art. 28(1), (3): rights as capacity specifications or train paths; a train path for at most
  one working timetable period; a specification beyond one period only through framework
  agreements (Art. 33) or rolling planning (Art. 35). Art. 28(5): no transfer, exclusion for
  the current and the following period, 10 days' notice of the railway undertaking used by a
  non-railway-undertaking applicant. Art. 28(6): notice 18 months before the timetable, and
  information of competent authorities within 10 days.
* Art. 29(3), Art. 30(3): cancellation of rights used below the threshold quota over at least
  one month; prior coordination for multi-network rights.
* Art. 33(1): framework agreements only with capacity specifications. Art. 33(8), (9) and
  Annex I, Section 5: 5 years as standard; longer for dedicated investments by new entrants or
  substantial novelty; up to 15 years for specialised infrastructure with substantial long-term
  investment; beyond 15 years only in exceptional cases with a multiannual amortisation plan.
* Art. 34: simultaneous allocation of requests by the deadline, first come, first served for
  late requests (Art. 34(6)); priority of requests consistent with the capacity supply plan
  (Art. 34(2)); consensual then formal conflict resolution (Art. 34(3), Arts. 38, 39).
  Art. 35(4), Art. 36(2): first come, first served. Art. 36(1): ad hoc rights are train paths.
* Art. 39(2)(c): the highest ranked scenario is selected. Art. 39(6): auction, or largest number
  of applicants with the approval of the regulatory body.
* Art. 41(7), (8): force majeure on one network counts for the whole route; non-use counts as
  cancellation on the day of the run.
* Art. 42(2): the five exemptions from the penalty; Art. 49(1)(a): crisis cancellations without
  penalty; Art. 49(7): authorities pay for exercises. Annex IV: 1 to 8 EUR per km. Art. 42(5):
  modulation 0.1 to 2, the maximum only on cancellation. Art. 42(8)(a): three times the own
  network penalty, capped at the sum over all networks. Art. 42(9): decision within one month.
  Art. 42(10): competent regulatory body. Art. 42(11): first review 2033, then every two years.
* Art. 48, Annex VII: network disruption and multi-network disruption, three days or more,
  50 %; incident report beyond 15 days of interruption with cross-border impact, updates every
  30 days.
* Art. 49(1): the five emergency measures (a) to (e).
* Art. 54(1): Advisory Performance Panel of at most nine members, at least four meetings a year,
  four-year terms renewable twice. Art. 58(8): ENIM decides by two thirds, one vote per State.
  Art. 71(5): the Board decides by two thirds of its members, one vote each.
* Dates: publication 10 June 2026, entry into force 11 June 2026 (Art. 81(1)), application
  12 June 2026 (Art. 81(2)); network coordinator, ERP proposal and draft network statement
  structure by 12 December 2026 (Arts. 61(1), 63(1), 65(2)); network statement structure by
  12 June 2027 (Art. 65(1)); framework drafts to the ENRRB by 12 June 2027, 12 October 2027 and
  12 February 2028, adoption by 12 December 2027, 12 April 2028 and 12 August 2028 (Arts. 7,
  46, 52), with replies within three months; Commission fallback within 18 months
  (Art. 74(1)); delegated acts to amend Section 8 of Annex I by 12 December 2027
  (Art. 41(11)); performance report by 12 August 2029 (Art. 53(1)); delegation for five years
  from 11 June 2026 (Art. 75(2)); review by 31 December 2033 (Art. 77).
* Annex I, Section 2: strategy X-60, X-58, X-39, X-36 (X-38 and X-36 for the timetables of
  December 2030 and December 2031, Section 2, point 2); model X-36, X-24, X-21, X-19, X-18;
  supply plan X-18, X-14, regulatory body X-14 to X-13, X-12, X-11, X-6.5, X-4, X-2. Section 3:
  Table 1 classes and deadlines. Section 4: requests X-9.5, draft offer X-7.5, end of
  consultation X-6.5, final offer X-5.5, allocation X-5.25; the timetable changes at midnight on
  the second Saturday in December (`RailwayArea.timetableChange`). Section 6: rolling planning
  requests between four months and one month before the first run, offer within 15 days,
  rights for at most 36 months. Section 7: ad hoc offer within seven calendar days and at least
  24 hours before the service. Section 8: alternative within four (single network) or eight
  (multi-network) calendar days and at least 24 hours before the service.

## Assumptions

1. Deadlines "X-m" are checked forward, as in `RailwayArea`: an act on day `d` complies if `d`
   plus the lead is not after the timetable change `X`. A half month is 15 days (Annex I,
   Section 3, point 4, reads X-13.5 as "13 months and 15 days" and point 5 reads X-6.5 as "six
   months and 15 days"). The quarter month in X-5.25 is read as 7 days; the text gives no
   conversion.
2. Art. 81(2)(c): an activity of Chapter II or of the non-excepted part of Chapter III that is
   not tied to a working timetable (timetable `none`) is not yet governed; Art. 10(1), (2),
   Art. 29(2) and Art. 30(1), excepted from point (c), apply by date alone, whatever the
   timetable. A paragraph given as 0 stands for the article apart from paragraphs listed
   separately in Art. 81.
3. Annex II: utilisation is given per hour in basis points of theoretical capacity (the
   methodology of Art. 23(2) is ENIM's and is an input); a day counts if more than four hours
   exceed the threshold, and the year counts if more than 200 (or 250) days do.
4. Annex VII: an incident lasting three days or more is a multi-network disruption where 50 %
   or more of the trains operating on more than one network need treatment; otherwise it is a
   network disruption where 50 % or more of the trains operating on a single network need
   treatment. The second bullet for network disruptions is read as the negation of the
   multi-network criterion.
5. Art. 42: the penalty is level (cents per km) times km times the modulation in tenths,
   divided by 10 and rounded down. Art. 58(8) and Art. 71(5): two thirds of all State votes
   (ENIM) and of all members (Board), not of those voting.
6. Annex I, Sections 7 and 8: times in hours from a common origin; the four or eight days in
   Section 8 run from the notice of the change to the applicant.
7. Art. 23(1): the utilisation status of the previous and current periods, the need to
   partition (Art. 19(4), Art. 20(8)) and the effect of major works are inputs.

Not modelled: the network statement and the European frameworks' contents (Arts. 6, 7(5),
Annexes III, V, VI, VIII), the qualitative principles (Arts. 2 to 4, 9), information and
feasibility assessments (Art. 10), capacity restrictions beyond Table 1 (Art. 11, Annex I,
Section 3, points 6 to 10), strategic planning content and consultation (Arts. 13 to 22,
Annex I, Section 1), specialised infrastructure and the partitioning methodology (Arts. 26,
27), service facilities (Art. 31), the working timetable (Art. 32), works scheduling (Art. 37),
traffic management rules (Arts. 44, 45, 47, 50), performance review and the European network
(Arts. 51 to 66 beyond the figures above), regulatory oversight (Arts. 67 to 72 beyond Art.
71(5)), committee procedure (Art. 76), Annexes IX and X.
-/

namespace EuLaw.Transport.RailCapacity2026

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Dates (Arts. 75, 77, 79 to 81) -/

/-- Art. 81(1): published in the OJ L series on 10 June 2026 (OJ L, 2026/1184). -/
def published : Date := ⟨2026, 6, 10⟩

/-- Art. 81(1): entry into force on the day following publication. -/
def entryIntoForceDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 81(2), first sentence: general date of application, 12 June 2026. -/
def generalApplication : Date := ⟨2026, 6, 12⟩

/-- Art. 81(2)(a): Art. 29(2), Art. 30(1), Art. 50 and Art. 66 apply from 31 December 2027. -/
def digitalApplication : Date := ⟨2027, 12, 31⟩

/-- Art. 81(2)(b): Art. 10(1) and (2) apply from 1 January 2029. -/
def informationApplication : Date := ⟨2029, 1, 1⟩

/-- Art. 81(2)(c), (d), Art. 79(2), Art. 80(1): 14 December 2030, the same cut-off as in
    `RailwayArea`. -/
def newRegimeCutoff : Date := RailwayArea.capacityRegulationCutoff

/-- Art. 81(2)(c): the cut-off is the change of the working timetable of December 2030 (Annex I,
    Section 4: midnight on the second Saturday in December). -/
theorem cutoff_is_timetable_2030 : RailwayArea.timetableChange 2030 = newRegimeCutoff := by
  decide

/-- Art. 80(1): Regulation (EU) No 913/2010 is in force before 14 December 2030. -/
def reg913InForce (d : Date) : Bool := decide (d < newRegimeCutoff)

/-- Art. 75(2): delegated powers conferred for five years from 11 June 2026. -/
def delegationEnd : Date := entryIntoForceDate.addMonths 60

/-- Art. 75(2): the Commission's report on the delegation is due nine months before the end of
    the five-year period. -/
def delegationReportDue : Date := entryIntoForceDate.addMonths 51

/-- Art. 77: evaluation report by 31 December 2033. -/
def reviewReport : Date := ⟨2033, 12, 31⟩

/-! ## Art. 81: staged application -/

/-- Art. 81: a provision, by article and paragraph (0 for the article apart from any paragraph
    that Art. 81 lists separately, Assumption 2). -/
structure Provision where
  /-- The article number (1 to 81). -/
  art : Nat
  /-- The paragraph, 0 for the rest of the article. -/
  para : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 81: the application regimes. -/
inductive Regime where
  /-- Art. 81(2), first sentence, and Art. 81(3): from 12 June 2026. -/
  | general
  /-- Art. 81(2)(a): from 31 December 2027. -/
  | from2027
  /-- Art. 81(2)(b): from 1 January 2029. -/
  | from2029
  /-- Art. 81(2)(c): for working timetables entering into force on or after 14 December 2030. -/
  | timetable2030
  /-- Art. 81(2)(d): Art. 78 from 14 December 2030. -/
  | from2030
  deriving DecidableEq, Repr

/-- Art. 81(3): the empowerments that apply from 12 June 2026 notwithstanding Art. 81(2). -/
def empowerments : List Provision :=
  [⟨7, 7⟩, ⟨8, 3⟩, ⟨21, 5⟩, ⟨33, 12⟩, ⟨35, 7⟩, ⟨46, 7⟩, ⟨52, 8⟩,
   ⟨11, 9⟩, ⟨13, 4⟩, ⟨23, 9⟩, ⟨40, 3⟩, ⟨41, 11⟩, ⟨42, 11⟩, ⟨50, 3⟩]

/-- Art. 81(2)(c): Arts. 2 and 3, Chapter II (Arts. 6 to 43) except Art. 7, and Chapter III
    (Arts. 44 to 50) except Arts. 46, 49 and 50. -/
def inPointC (p : Provision) : Bool :=
  p.art == 2 || p.art == 3 || (6 ≤ p.art && p.art ≤ 43 && p.art != 7) ||
    (44 ≤ p.art && p.art ≤ 50 && p.art != 46 && p.art != 49 && p.art != 50)

/-- Art. 81(2) and (3): the regime of a provision. Art. 81(3) prevails ("notwithstanding");
    points (a) and (b) take out of point (c) the paragraphs they list. -/
def regime (p : Provision) : Regime :=
  if empowerments.contains p then .general
  else if p == ⟨29, 2⟩ || p == ⟨30, 1⟩ || p.art == 50 || p.art == 66 then .from2027
  else if p == ⟨10, 1⟩ || p == ⟨10, 2⟩ then .from2029
  else if p.art == 78 then .from2030
  else if inPointC p then .timetable2030
  else .general

/-- Art. 81(2) and (3): whether provision `p` governs an activity carried out on `d`, for the
    working timetable entering into force on `timetable`, if any (Assumption 2). -/
def applies (p : Provision) (d : Date) (timetable : Option Date) : Bool :=
  match regime p with
  | .general => decide (generalApplication ≤ d)
  | .from2027 => decide (digitalApplication ≤ d)
  | .from2029 => decide (informationApplication ≤ d)
  | .from2030 => decide (newRegimeCutoff ≤ d)
  | .timetable2030 =>
    decide (generalApplication ≤ d) &&
      match timetable with
      | some t => decide (newRegimeCutoff ≤ t)
      | none => false

/-- Art. 81(2)(c): the annual allocation process (Art. 34) is in point (c). -/
theorem regime_art34 : regime ⟨34, 0⟩ = .timetable2030 := by decide

/-- Art. 81(2)(c): the crisis rules (Art. 49) and the traffic framework (Art. 46) are excepted
    and apply from 12 June 2026. -/
theorem regime_art46_49 : regime ⟨46, 0⟩ = .general ∧ regime ⟨49, 0⟩ = .general := by
  decide

/-- Art. 81(3) and (2)(a): the empowerment in Art. 50(3) applies from 12 June 2026 although the
    rest of Art. 50 applies from 31 December 2027. -/
theorem regime_art50 : regime ⟨50, 3⟩ = .general ∧ regime ⟨50, 1⟩ = .from2027 := by decide

/-- Art. 81(2)(c) and (3): the empowerment in Art. 23(9) applies at once, while the
    congestion rules of Art. 23(1) wait for the December 2030 timetable. -/
theorem regime_art23 : regime ⟨23, 9⟩ = .general ∧ regime ⟨23, 1⟩ = .timetable2030 := by
  decide

/-- Art. 79(2) with Art. 81(2)(c): for an activity carried out on or after 12 June 2026, the
    capacity rules of Directive 2012/34/EU and the allocation rules of this Regulation
    (represented by Art. 34) govern complementary sets of working timetables: never both,
    never neither. -/
theorem transition_exclusive (d t : Date) (hd : generalApplication ≤ d) :
    RailwayArea.capacityRulesApply t = !applies ⟨34, 0⟩ d (some t) := by
  have hr : regime ⟨34, 0⟩ = .timetable2030 := by decide
  simp only [applies, hr, decide_eq_true hd, Bool.true_and, RailwayArea.capacityRulesApply,
    newRegimeCutoff]
  by_cases h : t < RailwayArea.capacityRegulationCutoff
  · have h' : ¬ RailwayArea.capacityRegulationCutoff ≤ t := by
      intro h2
      have a : t.toDays < RailwayArea.capacityRegulationCutoff.toDays := h
      have b : RailwayArea.capacityRegulationCutoff.toDays ≤ t.toDays := h2
      omega
    simp [h, h']
  · have h' : RailwayArea.capacityRegulationCutoff ≤ t := by
      have a : ¬ t.toDays < RailwayArea.capacityRegulationCutoff.toDays := h
      show RailwayArea.capacityRegulationCutoff.toDays ≤ t.toDays
      omega
    simp [h, h']

/-- Art. 79(1): framework agreements concluded under Art. 42 of Directive 2012/34/EU continue
    until their expiry date, whatever the timetable. -/
def oldFrameworkContinues (expiry d : Date) : Bool := decide (d ≤ expiry)

/-- Art. 1(6): the Regulation does not apply to Cyprus and Malta while they have no railway
    system. -/
def appliesInMemberState (cyprusOrMalta hasRailwaySystem : Bool) : Bool :=
  !cyprusOrMalta || hasRailwaySystem

/-- Art. 1(6) follows the same rule as Art. 64(2) of Directive 2012/34/EU. -/
theorem scope_matches_directive (c h : Bool) :
    appliesInMemberState c h = RailwayArea.chaptersIIandIVBind c h := rfl

/-! ## Art. 12: public order and public security -/

/-- Art. 12(2): the Member State informs the Commission, the regulatory body and, for
    multi-network rights, other Member States within 10 days of the decision. -/
def art12InformDeadline (adopted : Date) : Date := adopted.addDays 10

/-! ## Annex I: schedule of capacity management -/

/-- Annex I: a lead time before the change of working timetable `X`, in months and days
    (Assumption 1: a half month is 15 days, a quarter month 7 days). -/
structure Lead where
  /-- Whole months. -/
  months : Nat
  /-- Additional days. -/
  days : Nat := 0
  deriving DecidableEq, Repr

/-- Annex I: an act done on `act` meets the deadline `X` minus `l` (Assumption 1). -/
def Lead.met (l : Lead) (act x : Date) : Bool :=
  decide ((act.addMonths l.months).addDays l.days ≤ x)

/-- Annex I, Section 2, point 1: start of the capacity strategy, X-60. -/
def strategyStart : Lead := ⟨60, 0⟩

/-- Annex I, Section 2, point 1: first consultation on the strategy, X-58. -/
def strategyFirstConsultation : Lead := ⟨58, 0⟩

/-- Annex I, Section 2, points 1 and 2: draft capacity strategy, X-39, or X-38 for the working
    timetables starting in December 2030 and December 2031. -/
def strategyDraft (timetableYear : Nat) : Lead :=
  if timetableYear == 2030 || timetableYear == 2031 then ⟨38, 0⟩ else ⟨39, 0⟩

/-- Annex I, Section 2, points 1 and 2: final capacity strategy, X-36. -/
def strategyFinal : Lead := ⟨36, 0⟩

/-- Annex I, Section 2, point 1: capacity needs announcements by applicants, X-24. -/
def capacityNeedsAnnouncement : Lead := ⟨24, 0⟩

/-- Annex I, Section 2, point 1: draft capacity model, X-21. -/
def modelDraft : Lead := ⟨21, 0⟩

/-- Annex I, Section 2, point 1: final capacity model, X-18. -/
def modelFinal : Lead := ⟨18, 0⟩

/-- Annex I, Section 2, point 1: consultation on the capacity supply plan, X-14. -/
def supplyPlanConsultation : Lead := ⟨14, 0⟩

/-- Annex I, Section 2, point 1 and Art. 20(10): the regulatory body's analysis and possible
    decision on the draft capacity supply plan ends at X-13. -/
def supplyPlanScrutinyEnd : Lead := ⟨13, 0⟩

/-- Annex I, Section 2, point 1: final capacity supply plan, X-11. -/
def supplyPlanFinal : Lead := ⟨11, 0⟩

/-- Annex I, Section 2, point 1: update of the capacity supply plan for late requests, X-6.5. -/
def supplyPlanLateUpdate : Lead := ⟨6, 15⟩

/-- Annex I, Section 2, point 1: re-purposing of capacity reserved for the working timetable,
    X-2. -/
def repurposing : Lead := ⟨2, 0⟩

/-- Annex I, Section 4, point 1 and Art. 34(5): applicants' requests, X-9.5. -/
def requestDeadline : Lead := ⟨9, 15⟩

/-- Annex I, Section 4, point 1: draft capacity offer, X-7.5. -/
def draftOffer : Lead := ⟨7, 15⟩

/-- Annex I, Section 4, point 1: end of consultation with applicants, X-6.5. -/
def offerConsultationEnd : Lead := ⟨6, 15⟩

/-- Annex I, Section 4, point 1: final capacity offer, X-5.5. -/
def finalOffer : Lead := ⟨5, 15⟩

/-- Annex I, Section 4, point 1: allocation of capacity rights, X-5.25 (Assumption 1). -/
def allocationDeadline : Lead := ⟨5, 7⟩

/-- Annex I, Section 2, point 2: for the December 2030 timetable the shortened strategy schedule
    is needed: X-60 falls before the Regulation entered into force. -/
theorem strategy_2030_needs_derogation :
    strategyStart.met ⟨2025, 12, 14⟩ (RailwayArea.timetableChange 2030) = true ∧
    ⟨2025, 12, 14⟩ < entryIntoForceDate := by
  decide

/-- Annex I, Section 2, point 2: the derogation is limited to the timetables of 2030 and 2031. -/
theorem strategyDraft_2032 : strategyDraft 2032 = ⟨39, 0⟩ := rfl

/-- Annex I, Section 4, point 1 and Art. 34(6): a request is late if the request deadline was
    missed; late requests are allocated first come, first served. -/
def isLateRequest (submitted x : Date) : Bool := !requestDeadline.met submitted x

/-- Annex I, Section 6: rolling planning requests between four months and one month before the
    first train run. -/
def rollingRequestOk (submitted firstRun : Date) : Bool :=
  decide (firstRun ≤ submitted.addMonths 4) && decide (submitted.addMonths 1 ≤ firstRun)

/-- Annex I, Section 6: the offer under rolling planning within 15 days. -/
def rollingOfferDeadline (received : Date) : Date := received.addDays 15

/-- Annex I, Section 6 and Art. 35(2)(b): rolling planning rights last at most 36 months from
    the first train run. -/
def rollingDurationOk (firstRun lastRun : Date) : Bool :=
  decide (lastRun ≤ firstRun.addMonths 36)

/-- Annex I, Section 7 and Art. 36(1): the ad hoc offer within seven calendar days of the
    request and at least 24 hours before the service (hours, Assumption 6). -/
def adHocOfferOk (requestH offerH startH : Nat) : Bool :=
  decide (offerH ≤ requestH + 7 * 24) && decide (offerH + 24 ≤ startH)

/-- Annex I, Section 8 and Art. 41(9): the alternative capacity right within four calendar days
    (single network) or eight (multi-network) and at least 24 hours before the service. -/
def alternativeOfferOk (multiNetwork : Bool) (noticeH offerH startH : Nat) : Bool :=
  let days := if multiNetwork then 8 else 4
  decide (offerH ≤ noticeH + days * 24) && decide (offerH + 24 ≤ startH)

/-- Annex I, Section 8: whatever was offered within four days also meets the eight days. -/
theorem alternativeOffer_single_implies_multi (n o s : Nat)
    (h : alternativeOfferOk false n o s = true) : alternativeOfferOk true n o s = true := by
  simp only [alternativeOfferOk, Bool.and_eq_true, decide_eq_true_eq, Bool.false_eq_true,
    ite_false, ite_true] at *
  omega

/-! ## Annex I, Section 3: capacity restrictions from works (Arts. 11 and 37) -/

/-- Annex I, Section 3, point 1, Table 1: classes of capacity restrictions. -/
inductive RestrictionClass where
  /-- More than 30 days, more than 50 % of the traffic. -/
  | major
  /-- More than 7 days, more than 30 %. -/
  | high
  /-- 7 days or less, more than 50 %. -/
  | medium
  /-- 7 days or less, more than 10 %. -/
  | low
  deriving DecidableEq, Repr

/-- Annex I, Section 3, point 1, Table 1: the class of a restriction (duration and share of the
    estimated daily traffic, reusing `RailwayArea.Restriction`); the most severe matching class
    is taken. -/
def classify (r : RailwayArea.Restriction) : Option RestrictionClass :=
  if 30 < r.days && 5000 < r.trafficBp then some .major
  else if 7 < r.days && 3000 < r.trafficBp then some .high
  else if r.days ≤ 7 && 5000 < r.trafficBp then some .medium
  else if r.days ≤ 7 && 1000 < r.trafficBp then some .low
  else none

/-- Annex I, Section 3, points 2 and 4: first publication X-24 (major and high impact). -/
def firstPublicationLead : RestrictionClass → Option Lead
  | .major | .high => some ⟨24, 0⟩
  | _ => none

/-- Annex I, Section 3, point 4: end of the second coordination for restrictions affecting more
    than one network: X-18 (major), X-13.5 (high and medium). -/
def secondCoordinationLead : RestrictionClass → Option Lead
  | .major => some ⟨18, 0⟩
  | .high | .medium => some ⟨13, 15⟩
  | .low => none

/-- Annex I, Section 3, points 2, 4 and 5: final publication X-12 (major, high, medium), X-4
    (low). -/
def finalPublicationLead : RestrictionClass → Lead
  | .low => ⟨4, 0⟩
  | _ => ⟨12, 0⟩

/-- Annex I, Section 3, point 5: details of the offered train paths for low-impact restrictions
    at least four months (passenger) or one month (freight) before the restriction begins,
    unless agreed otherwise. -/
def lowImpactPathsLeadMonths : RailwayArea.ServiceType → Nat
  | .passenger => 4
  | .freight => 1

/-- Annex I, Section 3, Table 1: the classes leave a gap. A restriction of more than seven days
    affecting between 10 % and 30 % of the traffic has no class and no publication deadline. -/
theorem classify_gap : classify ⟨10, 2000⟩ = none := by decide

/-- Annex I, Section 3, Table 1: a restriction lasting more than seven days is never classed as
    low impact. -/
theorem low_is_short (r : RailwayArea.Restriction) (h : classify r = some .low) : r.days ≤ 7 := by
  unfold classify at h
  split at h
  · cases h
  split at h
  · cases h
  split at h
  · cases h
  split at h
  · rename_i h4
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h4
    exact h4.1
  · cases h

/-- Annex I, Section 3, Table 1: the new major class and the old Directive's coordination rule
    (Annex VII, point (11)(a) of Directive 2012/34/EU) share the 18-month lead. -/
theorem major_lead_as_directive :
    secondCoordinationLead .major = some ⟨18, 0⟩ ∧
    RailwayArea.coordinationLead ⟨40, 6000⟩ = some (18, 0) := by
  decide

/-! ## Annex II and Arts. 23 to 25: highly utilised and congested infrastructure -/

/-- Annex II: homogeneous or heterogeneous traffic on the element. -/
inductive Traffic where
  /-- Trains with similar speed, stopping pattern and acceleration. -/
  | homogeneous
  /-- Trains differing in those characteristics. -/
  | heterogeneous
  deriving DecidableEq, Repr

/-- Annex II: one day of capacity utilisation, hour by hour, in basis points of the theoretical
    capacity (Assumption 3). -/
structure DayProfile where
  /-- Hourly utilisation in basis points. -/
  hourlyBp : List Nat
  deriving DecidableEq, Repr

/-- Annex II: the number of hours of the day above threshold `t`. -/
def DayProfile.hoursAbove (d : DayProfile) (t : Nat) : Nat :=
  (d.hourlyBp.filter (fun u => decide (t < u))).length

/-- Annex II: the day counts if more than four hours exceed the threshold. -/
def DayProfile.exceeds (d : DayProfile) (t : Nat) : Bool := decide (4 < d.hoursAbove t)

/-- Annex II: the number of days of the year that count. -/
def daysExceeding (year : List DayProfile) (t : Nat) : Nat :=
  (year.filter (fun d => d.exceeds t)).length

/-- Annex II: the threshold for highly utilised infrastructure, 85 % (heterogeneous) or 90 %
    (homogeneous) of theoretical capacity. -/
def highlyUtilisedThresholdBp : Traffic → Nat
  | .heterogeneous => 8500
  | .homogeneous => 9000

/-- Annex II: the threshold for congested infrastructure, 95 % for both types. -/
def congestedThresholdBp : Nat := 9500

/-- Annex II: the utilisation status of an element of infrastructure. -/
inductive Utilisation where
  /-- Below the thresholds. -/
  | normal
  /-- More than four hours above the first threshold on more than 200 days. -/
  | highlyUtilised
  /-- More than four hours above 95 % on more than 250 days. -/
  | congested
  deriving DecidableEq, Repr

/-- Annex II: the status reached over a working timetable period of daily profiles. -/
def utilisation (tr : Traffic) (year : List DayProfile) : Utilisation :=
  if 250 < daysExceeding year congestedThresholdBp then .congested
  else if 200 < daysExceeding year (highlyUtilisedThresholdBp tr) then .highlyUtilised
  else .normal

/-- Annex II: a higher threshold is exceeded in no more hours. -/
theorem hoursAbove_anti (d : DayProfile) {t₁ t₂ : Nat} (h : t₁ ≤ t₂) :
    d.hoursAbove t₂ ≤ d.hoursAbove t₁ := by
  unfold DayProfile.hoursAbove
  induction d.hourlyBp with
  | nil => simp
  | cons u us ih =>
    simp only [List.filter_cons]
    by_cases h2 : t₂ < u
    · have h1 : t₁ < u := by omega
      simp [h1, h2]
      omega
    · by_cases h1 : t₁ < u
      · simp [h1, h2]
        omega
      · simp [h1, h2]
        omega

/-- Annex II: a higher threshold is exceeded on no more days. -/
theorem daysExceeding_anti (year : List DayProfile) {t₁ t₂ : Nat} (h : t₁ ≤ t₂) :
    daysExceeding year t₂ ≤ daysExceeding year t₁ := by
  unfold daysExceeding
  induction year with
  | nil => simp
  | cons d ds ih =>
    simp only [List.filter_cons]
    have hm := hoursAbove_anti d h
    by_cases e2 : d.exceeds t₂ = true
    · have e1 : d.exceeds t₁ = true := by
        simp only [DayProfile.exceeds, decide_eq_true_eq] at *
        omega
      simp [e1, e2]
      omega
    · by_cases e1 : d.exceeds t₁ = true
      · simp [e1, e2]
        omega
      · simp [e1, e2]
        omega

/-- Annex II: congested infrastructure also meets the criteria for highly utilised
    infrastructure (95 % is above 85 % and 90 %, 250 days above 200). -/
theorem congested_meets_highly (tr : Traffic) (year : List DayProfile)
    (h : utilisation tr year = .congested) :
    200 < daysExceeding year (highlyUtilisedThresholdBp tr) := by
  unfold utilisation at h
  have hc : 250 < daysExceeding year congestedThresholdBp := by
    by_cases h1 : 250 < daysExceeding year congestedThresholdBp
    · exact h1
    · simp only [h1, ite_false] at h
      by_cases h2 : 200 < daysExceeding year (highlyUtilisedThresholdBp tr)
      · simp only [h2, ite_true] at h
        cases h
      · simp only [h2, ite_false] at h
        cases h
  have hle : highlyUtilisedThresholdBp tr ≤ congestedThresholdBp := by
    cases tr <;> decide
  have := daysExceeding_anti year hle
  omega

/-- Art. 23(1) and (4): the facts relevant to a declaration (Assumption 7). -/
structure Art23Facts where
  /-- Art. 23(1)(a): the status reached in the previous working timetable period. -/
  previous : Utilisation
  /-- Art. 23(1)(a): the status reached in the current working timetable period. -/
  current : Utilisation
  /-- Art. 23(1)(b): partitioning required under Art. 19(4) or Art. 20(8). -/
  partitionRequired : Bool
  /-- Art. 23(1)(c): major works scheduled under Art. 11 make capacity highly utilised or
      congested. -/
  majorWorksCause : Bool
  /-- Art. 23(4): conflicting individual requests during the period. -/
  conflictingRequests : Bool
  deriving DecidableEq, Repr

/-- Art. 23(1): the infrastructure manager must declare the element highly utilised or
    congested without delay if one of the three conditions is met. -/
def mustDeclare (f : Art23Facts) : Bool :=
  f.previous != .normal || f.current != .normal || f.partitionRequired || f.majorWorksCause

/-- Art. 23(4): conflicting requests alone are not a ground for a declaration. -/
theorem conflicts_not_a_ground (f : Art23Facts) (b : Bool) :
    mustDeclare { f with conflictingRequests := b } = mustDeclare f := rfl

/-- Art. 23(4): with no condition of Art. 23(1) met, conflicting requests do not lead to a
    declaration. -/
theorem conflicts_alone (f : Art23Facts) (h1 : f.previous = .normal) (h2 : f.current = .normal)
    (h3 : f.partitionRequired = false) (h4 : f.majorWorksCause = false) :
    mustDeclare f = false := by
  simp [mustDeclare, h1, h2, h3, h4]

/-- Art. 23(5) and Art. 24(1): a capacity analysis is required unless a capacity-enhancement
    plan addressing all relevant factors was carried out in the five years preceding the
    declaration or is being implemented. -/
def analysisRequired (declared : Date) (planCarriedOut : Option Date) (beingImplemented : Bool) :
    Bool :=
  !beingImplemented &&
    match planCarriedOut with
    | some p => !(decide (p ≤ declared) && decide (declared ≤ p.addMonths 60))
    | none => true

/-- Art. 24(1): the capacity analysis within six months of the declaration. -/
def analysisDeadline (declared : Date) : Date := declared.addMonths 6

/-- Art. 25(1): a capacity-enhancement plan is due only for elements declared congested. -/
def enhancementPlanRequired (declaredAs : Utilisation) : Bool := declaredAs == .congested

/-- Art. 25(1): the capacity-enhancement plan within six months of the completion of the
    analysis. -/
def enhancementPlanDeadline (analysisCompleted : Date) : Date := analysisCompleted.addMonths 6

/-- Art. 25(4) and (5): whether the scarcity charges of Art. 31(4) of Directive 2012/34/EU may
    still be levied on the congested element. -/
def scarcityChargeAllowed (planEstablished progress rbApproved beyondControl notViable : Bool) :
    Bool :=
  (planEstablished && progress) || (rbApproved && (beyondControl || notViable))

/-- Art. 25(4)(a): without a plan and without the regulatory body's approval, the charges stop. -/
theorem no_plan_no_charge (p b c v : Bool) : scarcityChargeAllowed false p false b c = false ∧
    scarcityChargeAllowed false p false c v = false := by
  cases p <;> cases b <;> cases c <;> cases v <;> decide

/-! ## Arts. 28 to 36: capacity rights and allocation processes -/

/-- Art. 28(1): the forms of capacity rights. -/
inductive RightForm where
  /-- Art. 5, point (10): a capacity specification. -/
  | specification
  /-- Art. 5, point (9): a train path. -/
  | trainPath
  deriving DecidableEq, Repr

/-- Art. 29(1): the allocation processes of Arts. 33 to 36. -/
inductive Process where
  /-- Art. 33: framework agreements. -/
  | framework
  /-- Art. 34: the annual allocation process. -/
  | annual
  /-- Art. 35: the rolling planning process. -/
  | rolling
  /-- Art. 36: the ad hoc process. -/
  | adHoc
  deriving DecidableEq, Repr

/-- Art. 33(1), Art. 34(4), Art. 35(2), Art. 36(1): the forms each process may grant. -/
def formAllowed : Process → RightForm → Bool
  | .framework, .specification => true
  | .framework, .trainPath => false
  | .annual, _ => true
  | .rolling, _ => true
  | .adHoc, .trainPath => true
  | .adHoc, .specification => false

/-- Art. 28(3), Art. 33(1), Art. 35(2)(b): whether a right may last `periods` working timetable
    periods: a train path at most one; a specification beyond one only through framework
    agreements or rolling planning. -/
def durationAllowed (p : Process) (f : RightForm) (periods : Nat) : Bool :=
  formAllowed p f &&
    (decide (periods ≤ 1) || (f == .specification && (p == .framework || p == .rolling)))

/-- Art. 28(3): a train path never lasts more than one working timetable period. -/
theorem trainPath_one_period (p : Process) (n : Nat) (h : 1 < n) :
    durationAllowed p .trainPath n = false := by
  cases p <;> simp [durationAllowed, formAllowed] <;> omega

/-- Arts. 34(6), 35(4), 36(2): the allocation principles. -/
inductive Principle where
  /-- Art. 5, point (7): simultaneous capacity allocation. -/
  | simultaneous
  /-- Art. 5, point (8): first come, first served. -/
  | firstComeFirstServed
  /-- Art. 33: allocation by agreement. -/
  | agreement
  deriving DecidableEq, Repr

/-- Art. 34(1), (6), Art. 35(4), Art. 36(2): the principle governing a request. -/
def principle (p : Process) (late : Bool) : Principle :=
  match p with
  | .framework => .agreement
  | .annual => if late then .firstComeFirstServed else .simultaneous
  | .rolling | .adHoc => .firstComeFirstServed

/-- Art. 34(2): in a conflict, a request consistent with the capacity supply plan prevails over
    an accepted request that is not. -/
def prevails (consistentA consistentB : Bool) : Bool := consistentA && !consistentB

/-- Art. 34(3), Arts. 38 and 39: the way a conflict between requests is resolved. -/
inductive Resolution where
  /-- Art. 38: consensual conflict resolution through coordination. -/
  | consensual
  /-- Art. 39(1) to (5): the formal methodology ranking scenarios. -/
  | formalRanking
  /-- Art. 39(6): auction or access for the largest number of applicants. -/
  | auctionOrLargestNumber
  deriving DecidableEq, Repr

/-- Art. 34(3) and Art. 39(1), (6): consensual resolution first; if it fails, the formal
    mechanism, and for services with similar characteristics and socioeconomic profile an
    auction or the largest number of applicants. -/
def resolution (consensualSucceeded similarProfiles : Bool) : Resolution :=
  if consensualSucceeded then .consensual
  else if similarProfiles then .auctionOrLargestNumber
  else .formalRanking

/-- Art. 39(1): the formal mechanism is never used where coordination resolved the conflict. -/
theorem formal_only_after_consensual (s : Bool) : resolution true s = .consensual := rfl

/-- Art. 39(6): the largest-number method needs the regulatory body's approval; an auction does
    not. -/
def art39_6MethodOk (auction rbApproved : Bool) : Bool := auction || rbApproved

/-- Art. 39(2): a scenario partitioning the capacity, with its rank score from the evaluation
    of Art. 39(3) (an input). -/
structure Scenario where
  /-- Identifier. -/
  id : Nat
  /-- Score from the evaluation; higher ranks higher. -/
  score : Nat
  deriving DecidableEq, Repr

/-- Art. 39(2)(c): the highest ranked scenario (the first in the list on a tie). -/
def best : List Scenario → Option Scenario
  | [] => none
  | s :: rest =>
    match best rest with
    | none => some s
    | some b => if s.score < b.score then some b else some s

/-- Art. 39(2)(c): the selected scenario ranks at least as high as every scenario designed. -/
theorem best_is_highest (l : List Scenario) (s : Scenario) (h : s ∈ l) :
    ∃ b, best l = some b ∧ s.score ≤ b.score := by
  induction l with
  | nil => cases h
  | cons x xs ih =>
    simp only [best]
    cases hb : best xs with
    | none =>
      cases h with
      | head => exact ⟨s, rfl, Nat.le_refl _⟩
      | tail _ hm =>
        obtain ⟨b, hb', _⟩ := ih hm
        rw [hb] at hb'
        cases hb'
    | some b =>
      cases h with
      | head =>
        by_cases hl : s.score < b.score
        · exact ⟨b, by simp [hl], Nat.le_of_lt hl⟩
        · exact ⟨s, by simp [hl], Nat.le_refl _⟩
      | tail _ hm =>
        obtain ⟨b', hb', hs⟩ := ih hm
        rw [hb] at hb'
        cases hb'
        by_cases hl : x.score < b.score
        · exact ⟨b, by simp [hl], hs⟩
        · exact ⟨x, by simp [hl], by omega⟩

/-- Art. 28(5): a transfer excludes the recipient from allocation in the current working
    timetable period and the following one. -/
def excludedAfterTransfer (transferPeriod period : Nat) : Bool :=
  decide (transferPeriod ≤ period) && decide (period ≤ transferPeriod + 1)

/-- Art. 28(5): the exclusion ends after the following period. -/
theorem exclusion_two_periods (t : Nat) : excludedAfterTransfer t (t + 2) = false := by
  simp [excludedAfterTransfer]

/-- Art. 28(5), third subparagraph: an applicant that is not a railway undertaking names the
    railway undertaking at least 10 days before the use, with evidence of acceptance. -/
def railwayUndertakingNoticeOk (informed use : Date) (acceptanceEvidence : Bool) : Bool :=
  acceptanceEvidence && decide (informed.addDays 10 ≤ use)

/-- Art. 28(6): notice of an intended passenger service in a Member State limiting access under
    Art. 11 of Directive 2012/34/EU at least 18 months before the working timetable. -/
def art28_6NoticeOk (informed x : Date) : Bool := decide (informed.addMonths 18 ≤ x)

/-- Art. 28(6): the regulatory bodies ensure that competent authorities and the public service
    operator are informed within 10 days. -/
def art28_6InformDeadline (received : Date) : Date := received.addDays 10

/-- Art. 29(3) and Art. 30(3): the infrastructure manager must cancel a right used below the
    threshold quota (basis points) over at least one month, unless for non-economic reasons
    beyond the applicant's control; a multi-network right only after prior coordination. -/
def mustCancelUnused (monthsObserved usedBp quotaBp : Nat) (nonEconomicBeyondControl
    multiNetwork coordinated : Bool) : Bool :=
  decide (1 ≤ monthsObserved) && decide (usedBp < quotaBp) && !nonEconomicBeyondControl &&
    (!multiNetwork || coordinated)

/-- Art. 33(8), (9): the grounds for a framework agreement longer than five years. -/
structure FrameworkAgreement where
  /-- Duration in years. -/
  years : Nat
  /-- Art. 33(8): dedicated investments by new entrants. -/
  newEntrantInvestment : Bool := false
  /-- Art. 33(8): substantial novelty of the service, significantly improving quality. -/
  substantialNovelty : Bool := false
  /-- Art. 33(9): services on specialised infrastructure (Art. 26) needing substantial
      long-term investment, duly justified. -/
  specialisedLongTermInvestment : Bool := false
  /-- Art. 33(9): exceptional large-scale long-term investment covered by contractual
      commitments with a multiannual amortisation plan. -/
  exceptionalWithAmortisationPlan : Bool := false
  deriving DecidableEq, Repr

/-- Art. 33(8), (9) and Annex I, Section 5: the permitted duration. Five years is the standard;
    a longer period needs a ground of Art. 33(8) (no ceiling stated there), and the grounds of
    Art. 33(9) allow up to 15 years and, exceptionally, longer. -/
def frameworkDurationOk (f : FrameworkAgreement) : Bool :=
  decide (f.years ≤ 5) || f.newEntrantInvestment || f.substantialNovelty ||
    (f.specialisedLongTermInvestment &&
      (decide (f.years ≤ 15) || f.exceptionalWithAmortisationPlan))

/-- Art. 33(8) changes the law: a six-year agreement justified by commercial contracts was
    possible under Art. 42(5) of Directive 2012/34/EU, but under Art. 33(8) only dedicated
    investments by new entrants or substantial novelty justify more than five years. -/
theorem framework_grounds_narrowed :
    RailwayArea.frameworkDurationOk { years := 6, justified := true } = true ∧
    frameworkDurationOk { years := 6 } = false := by
  decide

/-- Art. 33(9): beyond 15 years on specialised infrastructure only in exceptional cases. -/
theorem framework_sixteen_years :
    frameworkDurationOk { years := 16, specialisedLongTermInvestment := true } = false ∧
    frameworkDurationOk
      ⟨16, false, false, true, true⟩ = true := by
  decide

/-- Art. 35(6): rolling planning requests with the characteristics of framework capacity are
    refused (after notification to the regulatory body). -/
def rollingRequestRefused (frameworkCharacteristics : Bool) : Bool := frameworkCharacteristics

/-! ## Arts. 41 and 42: changes and penalties -/

/-- Art. 41(7), second subparagraph: force majeure on any network of a multi-network right is
    force majeure for the whole route. -/
def forceMajeureWholeRoute (perNetwork : List Bool) : Bool := perNetwork.any id

/-- Art. 41(8): failure to use a right is a cancellation on the day of the train run. -/
def nonUseIsCancellation (used : Bool) : Bool := !used

/-- Art. 42(2) and Art. 49: the cause of a change to a capacity right. -/
inductive ChangeCause where
  /-- Art. 42(2)(a): force majeure (Art. 5, point (1)). -/
  | forceMajeure
  /-- Art. 42(2)(b): withdrawal under a Member State measure of Art. 12. -/
  | publicOrderWithdrawal
  /-- Art. 42(2)(c): cancellation of an unused right under Art. 29(3). -/
  | unusedCancellation
  /-- Art. 42(2)(d): amendment of a framework agreement under Art. 33(7). -/
  | frameworkAmendment
  /-- Art. 42(2)(e): derogation under Art. 37(5). -/
  | worksDerogation
  /-- Art. 49(1)(a): cancellation as a crisis emergency measure. -/
  | crisisEmergency
  /-- Art. 49(7): an exercise simulating a crisis organised by public authorities. -/
  | crisisExercise
  /-- Any other non-fulfilment of commitments by a party. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 42(1), (2), Art. 49(1)(a), (7): a penalty is due for a change categorised as
    significant (Art. 41(6)), except in the exempted cases. -/
def penaltyDue (significant : Bool) : ChangeCause → Bool
  | .other | .crisisExercise => significant
  | _ => false

/-- Art. 42(1): no penalty for a change that is not significant. -/
theorem no_penalty_if_not_significant (c : ChangeCause) : penaltyDue false c = false := by
  cases c <;> rfl

/-- Art. 49(1)(a) and (7): a real crisis cancels without penalty, an exercise does not. -/
theorem crisis_vs_exercise :
    penaltyDue true .crisisEmergency = false ∧ penaltyDue true .crisisExercise = true := by
  decide

/-- Annex IV: the penalty level, before modulation, between 1 and 8 EUR per km of the affected
    train path (cents per km). -/
def levelOk (centsPerKm : Nat) : Bool := decide (100 ≤ centsPerKm) && decide (centsPerKm ≤ 800)

/-- Art. 42(5): the modulation factor, in tenths, between 0.1 and 2, the maximum only where the
    right is cancelled. -/
def modulationOk (tenths : Nat) (cancelled : Bool) : Bool :=
  decide (1 ≤ tenths) && decide (tenths ≤ 20) && (cancelled || decide (tenths < 20))

/-- Annex IV and Art. 42(5): the penalty in cents (Assumption 5). -/
def penaltyCents (centsPerKm km tenths : Nat) : Nat := centsPerKm * km * tenths / 10

/-- Annex IV and Art. 42(5): the absolute ceiling, 16 EUR per km (8 EUR times 2). -/
theorem penalty_ceiling (c km t : Nat) (hc : levelOk c = true) (cancelled : Bool)
    (ht : modulationOk t cancelled = true) : penaltyCents c km t ≤ 1600 * km := by
  simp only [levelOk, modulationOk, Bool.and_eq_true, decide_eq_true_eq] at hc ht
  unfold penaltyCents
  have h1 : c * km * t ≤ 800 * km * 20 :=
    Nat.mul_le_mul (Nat.mul_le_mul_right km hc.2) ht.1.2
  have h2 : 800 * km * 20 = 1600 * km * 10 := by omega
  rw [h2] at h1
  exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm 10]; exact h1)

/-- Art. 42(8)(a): for a multi-network right, the infrastructure manager responsible pays three
    times the penalty due in its own network, but not more than the sum for the entire right. -/
def imMultiNetworkPenalty (ownCents perNetworkCents : List Nat) : Nat :=
  min (3 * ownCents.foldl (· + ·) 0) (perNetworkCents.foldl (· + ·) 0)

/-- Art. 42(8)(a): the responsible infrastructure manager never pays more than the sum. -/
theorem imMultiNetwork_le_sum (o l : List Nat) :
    imMultiNetworkPenalty o l ≤ l.foldl (· + ·) 0 := Nat.min_le_right _ _

/-- Art. 42(9): the regulatory body decides within one month of collecting all the necessary
    information. -/
def disputeDecisionDeadline (infoComplete : Date) : Date := infoComplete.addMonths 1

/-- Art. 42(10): the regulatory body competent for a dispute. -/
inductive CompetentBody where
  /-- The regulatory body of the Member State of a single-network right. -/
  | ofMemberState
  /-- The regulatory body of the infrastructure manager acting as single point of contact
      under Art. 30. -/
  | ofSinglePointOfContact
  deriving DecidableEq, Repr

/-- Art. 42(10): single-network or multi-network right. -/
def competentBody (multiNetwork : Bool) : CompetentBody :=
  if multiNetwork then .ofSinglePointOfContact else .ofMemberState

/-- Art. 42(11): the penalty levels are reviewed every two years, first in 2033. -/
def isPenaltyReviewYear (y : Nat) : Bool := decide (2033 ≤ y) && (y - 2033) % 2 == 0

/-! ## Chapter III: network disruptions (Art. 48, Annex VII) and crises (Art. 49) -/

/-- Annex VII: the type of disruption. -/
inductive Disruption where
  /-- A network disruption. -/
  | network
  /-- A multi-network disruption. -/
  | multiNetwork
  deriving DecidableEq, Repr

/-- Art. 48(1), (2) and Annex VII: the disruption to declare, from the estimated days to return
    to pre-incident capacity and the shares (basis points) of the trains on the affected section
    needing operational treatment, among those on a single network and those on more than one
    network (Assumption 4). -/
def disruption (days singleBp multiBp : Nat) : Option Disruption :=
  if days < 3 then none
  else if 5000 ≤ multiBp then some .multiNetwork
  else if 5000 ≤ singleBp then some .network
  else none

/-- Annex VII: an incident expected to last less than three days is never a declared
    disruption. -/
theorem short_incident (d s m : Nat) (h : d < 3) : disruption d s m = none := by
  simp [disruption, h]

/-- Art. 48(3): an incident report to the network coordinator for a disruption with cross-border
    impact interrupting services for more than 15 days. -/
def incidentReportRequired (crossBorder : Bool) (interruptionDays : Nat) : Bool :=
  crossBorder && decide (15 < interruptionDays)

/-- Art. 48(3): the `n`th update, every 30 days after the declaration. -/
def incidentUpdateDue (declared : Date) (n : Nat) : Date := declared.addDays (30 * n)

/-- Art. 49(1): the emergency measures open to Member States. -/
inductive EmergencyMeasure where
  /-- Art. 49(1)(a): cancellation of capacity rights without penalty. -/
  | cancellation
  /-- Art. 49(1)(b): alternative rules for capacity management. -/
  | alternativeCapacityRules
  /-- Art. 49(1)(c): alternative traffic management procedures. -/
  | alternativeTrafficProcedures
  /-- Art. 49(1)(d): use of alternative routes. -/
  | alternativeRoutes
  /-- Art. 49(1)(e): amendment of capacity supply plans. -/
  | supplyPlanAmendment
  deriving DecidableEq, Repr

/-- Art. 49(1): emergency measures are allowed for a crisis, or an imminent risk of one, related
    to public safety, health epidemics, natural disasters or the environment with a critical
    effect on the supply or demand of rail services, limited to what is strictly necessary and
    proportionate. -/
def emergencyMeasureAllowed (crisisOrImminent criticalEffect proportionate : Bool) : Bool :=
  crisisOrImminent && criticalEffect && proportionate

/-! ## Chapters IV to VII: governance figures and deadlines -/

/-- Art. 58(8): ENIM decides by a two-thirds majority, all members from one State together
    having one vote (Assumption 5). -/
def enimAdopts (statesFor statesTotal : Nat) : Bool := decide (2 * statesTotal ≤ 3 * statesFor)

/-- Art. 71(5): the Board of the ENRRB decides by two thirds of its members, one vote each. -/
def boardAdopts (membersFor members : Nat) : Bool := decide (2 * members ≤ 3 * membersFor)

/-- Art. 54(1): the Advisory Performance Panel has at most nine members and meets at least four
    times a year. -/
def panelOk (members meetingsPerYear : Nat) : Bool :=
  decide (members ≤ 9) && decide (4 ≤ meetingsPerYear)

/-- Art. 54(1): terms of four years, renewable twice: at most 12 years in all. -/
def panelMaxYears : Nat := 4 * 3

/-- Art. 61(1): ENIM appoints the network coordinator by 12 December 2026. -/
def networkCoordinatorDeadline : Date := ⟨2026, 12, 12⟩

/-- Art. 63(1): operational stakeholders may propose the ERP by 12 December 2026. -/
def erpProposalDeadline : Date := ⟨2026, 12, 12⟩

/-- Art. 63(3): the Commission assesses a proposal within two months of receipt. -/
def erpAssessmentDeadline (received : Date) : Date := received.addMonths 2

/-- Art. 65(2): ENIM submits the draft common structure of the network statement by
    12 December 2026. -/
def networkStatementDraftDeadline : Date := ⟨2026, 12, 12⟩

/-- Art. 65(1): ENIM adopts the common structure by 12 June 2027. -/
def networkStatementStructureDeadline : Date := ⟨2027, 6, 12⟩

/-- Arts. 7, 46 and 52: the three European frameworks adopted by ENIM. -/
inductive Framework where
  /-- Art. 7: capacity management. -/
  | capacity
  /-- Art. 46: cross-border traffic, disruption and crisis management. -/
  | traffic
  /-- Art. 52: performance review. -/
  | performance
  deriving DecidableEq, Repr

/-- Arts. 7(4), 46(4), 52(4): final draft to the ENRRB. -/
def draftToEnrrb : Framework → Date
  | .capacity => ⟨2027, 6, 12⟩
  | .traffic => ⟨2027, 10, 12⟩
  | .performance => ⟨2028, 2, 12⟩

/-- Arts. 7(1), 46(1), 52(1) and Art. 74(1): adoption by ENIM. -/
def adoptionDeadline : Framework → Date
  | .capacity => ⟨2027, 12, 12⟩
  | .traffic => ⟨2028, 4, 12⟩
  | .performance => ⟨2028, 8, 12⟩

/-- Arts. 7(4), 46(4), 52(4): the ENRRB's recommendation within three months of the draft. -/
def recommendationDeadline (f : Framework) : Date := (draftToEnrrb f).addMonths 3

/-- Art. 74(1): the Commission's fallback implementing act no later than 18 months from the
    date when ENIM was to adopt the framework. -/
def fallbackDeadline (f : Framework) : Date := (adoptionDeadline f).addMonths 18

/-- Arts. 7, 46 and 52: the recommendation always arrives at least three months before the
    adoption deadline. -/
theorem recommendation_before_adoption (f : Framework) :
    (recommendationDeadline f).addMonths 3 ≤ adoptionDeadline f := by
  cases f <;> decide

/-- Art. 41(11): delegated acts amending Section 8 of Annex I by 12 December 2027. -/
def section8AmendmentDeadline : Date := ⟨2027, 12, 12⟩

/-- Art. 53(1): first European performance review report by 12 August 2029, then yearly. -/
def performanceReportDeadline : Date := ⟨2029, 8, 12⟩

/-- Art. 17(2): the network coordinator's market study is updated at least every five years. -/
def marketStudyUpdateOk (last next : Date) : Bool := decide (next ≤ last.addMonths 60)

/-- Art. 57(3): six weeks for feedback on draft opinions or recommendations of ENIM. -/
def enimFeedbackEnd (published : Date) : Date := published.addDays 42

/-- Art. 70(4): the ENRRB's opinion within four weeks of all relevant information, extendable for
    particularly complex matters. -/
def enrrbOpinionDeadline (infoComplete : Date) (complexExtensionDays : Nat) : Date :=
  infoComplete.addDays (28 + complexExtensionDays)

end EuLaw.Transport.RailCapacity2026
