import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Competition.MergerProcedure

/-!
# Regulation (EU) 2019/1896: the European Border and Coast Guard (Frontex)

Regulation (EU) 2019/1896 of the European Parliament and of the Council of 13 November 2019 on
the European Border and Coast Guard and repealing Regulations (EU) No 1052/2013 and (EU)
2016/1624, OJ L 295, 14.11.2019, p. 1, ELI <http://data.europa.eu/eli/reg/2019/1896/oj>,
CELEX 32019R1896.

## Version used

The Official Journal text 32019R1896 (CELLAR), which is also the article list used for coverage.
CELLAR records one amending act: Regulation (EU) 2021/1134 (VIS reform), read on CELLAR in this
run. Its Art. 9 inserts in Art. 10(1) a point (afa): "fulfil the tasks and obligations entrusted
to the Agency under Regulation (EC) No 767/2008". Its Art. 12 makes it apply from the date set by
the Commission under its Art. 11 (start of VIS operations), Art. 9 not being among the earlier
dates of Art. 12(a) to (c). Whether that date had been set by 11 December 2026 was not checked in
this run, so it is a parameter (`visStart : Option Date`). CELLAR records no corrigendum.
Art. 59(2) asked the Commission to submit, by 29 February 2024, proposals to amend Annexes I to
IV where necessary; whether such a proposal is pending was not checked in this run, and no
proposal is modelled.

## Checked figures and rules

* Art. 4: the European Border and Coast Guard is the national border management authorities
  (coast guards to the extent that they carry out border control tasks), the national return
  authorities and the Agency.
* Art. 10(1): the tasks (a) to (ag), plus (afa) from the VIS start date.
* Art. 32(2): monitoring and assessment at least once a year unless the executive director
  decides otherwise, and in any event each Member State at least once every three years.
  Art. 32(7) to (10): recommendation with a time limit, then a binding management board decision,
  then notification of the Council and the Commission and possible action under Art. 42.
* Art. 34(1): low, medium and high impact levels for insignificant, moderate and significant
  impact on border security; Art. 34(2): critical level, temporarily, for a decisive impact
  risking the functioning of the Schengen area; both in agreement with the Member State;
  Art. 34(3): without agreement the previous level remains.
* Art. 35(1): cumulative reactions ("in addition to the measures taken under point ...");
  Art. 35(2): the national coordination centre informs the Agency of (c) and (d) measures;
  Art. 35(3): cross-border coordination for medium, high or critical sections adjacent to another
  Member State or a third country with an agreement.
* Art. 36(2): the measures (a) to (f) the Agency may take.
* Art. 37(2): rapid border intervention at the request of a Member State facing specific and
  disproportionate challenges, for a limited period.
* Art. 39: request content (Art. 39(1)); decision within two working days of receipt
  (Art. 39(5)); operational plan no later than three working days from the decision
  (Art. 39(8)); first teams no later than five working days, additional teams no later than 12
  working days after the plan is agreed (Art. 39(14)); staff from redeployment, then Art. 57,
  then the reserve of Art. 58 (Art. 39(4), (9) to (11)).
* Art. 41: recommendation on the basis of the vulnerability assessment or of a critical level;
  response within six working days, with justifications if negative (Art. 41(2)).
* Art. 42: conditions (Art. 42(1)(a) and (b)); measures (Art. 42(3)(a) to (e)); two working days
  (Art. 42(4)), three working days (Art. 42(5)), five and 12 working days (Art. 42(6)), 10
  working days (Art. 42(7)); 30 days before the Commission may trigger Art. 29 of Regulation
  (EU) 2016/399 (Art. 42(10)).
* Art. 46: termination when conditions are no longer fulfilled (Art. 46(1)); request of a
  participating Member State (Art. 46(2)); discretionary action if the operational plan is not
  respected (Art. 46(3)); mandatory withdrawal of financing, suspension or termination for
  violations that are serious or likely to persist, after consulting the fundamental rights
  officer (Art. 46(4)); no launch where serious reasons exist from the start (Art. 46(5));
  justification and information of the management board (Art. 46(6)).
* Art. 54(1): four categories; Art. 54(4): management board decision by 31 March; Art. 54(5):
  technical equipment crew notified by the end of January; Art. 54(7): support statutory staff up
  to 4 % of the total of Annex I. Art. 5(2): up to 10 000 operational staff.
* Art. 56: secondment of 24 months, prolongable once by 12 or 24 months; candidates by 30 June,
  acceptance by 15 September.
* Art. 57: national lists by 30 June, final by 1 December (Art. 57(1)); up to four months a
  year (Art. 57(2)); Agency request by 31 July (Art. 57(5)); deployment within 20 working days
  of the formal request (Art. 57(8)); at most half the Annex III contribution in an exceptional
  situation (Art. 57(9)); at least 30 days unless the operation is shorter (Art. 57(10)).
* Art. 58: the reserve (category 4) only for rapid border interventions, once categories 1 to 3
  are fully deployed (Art. 58(1)); up to four months a year (Art. 58(2)).
* Annex I: capacity per year and category, 2021 to "2027 and beyond", totals 6 500 to 10 000;
  category 4 is 1 500 until 2024 and 0 from 2025. Annexes II and III: contributions per country
  and year; Annex IV: reserve per country (total 1 500), equal to the 2027 column of Annex II.
* Annex III, 2022: Portugal's figure is printed as 0, so the column sums to 3 430, not to the
  printed total of 3 500 (`annexIII_2022_gap`). The text is modelled as printed.
* Art. 109: appointment from a list of three candidates after consulting the consultative forum
  (Art. 109(1)); tasks (a) to (k) (Art. 109(2)); tasks other than (j) may be entrusted to a
  fundamental rights monitor (Art. 109(3)); deputy from a list of at least three candidates
  presented by the officer (Art. 109(6)).
* Art. 111: who may complain and about which activities (Art. 111(2)); admissibility
  (Art. 111(3)); handling by the fundamental rights officer (Art. 111(4) to (7)); removal
  (Art. 111(8)); the standard form is not required (Art. 111(10)); confidentiality
  (Art. 111(11)). Annex V, point 4 extends reporting of use of force by statutory staff to any
  person.
* Art. 124(1): entry into force on the twentieth day after publication, 4 December 2019.

## Case law (read on CELLAR in this run)

* C-136/24 P, Hamoudi v Frontex, judgment of 18 December 2025: operative part sets aside the
  order of the General Court in T-136/22 and refers the case back. Grounds (paras 104 to 110):
  a person claiming to be the victim of a pushback operation in which Frontex participated need
  only present prima facie evidence that the operation occurred and that he or she was present,
  not conclusive proof (`hamoudiStandardMet`).

## Assumptions

* Working-day periods follow Regulation (EEC, Euratom) No 1182/71 (Art. 2(2), Art. 3(1)): the
  `k`-th working day after the triggering event, with holidays as a parameter; the counting
  function is reused from `EuLaw.Competition.MergerProcedure.addWorkingDays`.
* "Within 30 days" in Art. 42(10) is a period in calendar days under Regulation 1182/71.
* Art. 34(2) "decisive impact ... risk jeopardising the functioning of the Schengen area" is one
  Boolean input (`Impact.decisive`).
* Annex IV is not split by year; the reserve is treated as available in a year only where Annex I
  gives category 4 a positive capacity (2021 to 2024).
* Years before 2021 have no Annex figure and are given 0; years after 2027 use "2027 and beyond".
* Art. 57(2): a deployment beyond four months counts one further contribution per started block
  of four months (`contributionsCounted`).
* Art. 109(1) "a list of three candidates" is read as exactly three.
* Qualitative judgments (seriousness of violations, substantiation of a complaint, sufficiency of
  support) are Boolean inputs.

Not modelled: the other chapters (information exchange and EUROSUR, Arts. 11 to 28; return,
Arts. 48 to 53; cooperation with third countries, Arts. 71 to 78; staff, equipment, organisation
and budget, Arts. 60 to 70 and 80 to 108, 112 to 123 except as cited), the content of operational
plans (Art. 38(3)), migration management support teams (Art. 40) and Annex V beyond point 4.
-/

namespace EuLaw.Migration.Frontex

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Competition.MergerProcedure (addWorkingDays addWorkingDays_add addWorkingDays_mono_days
  addWorkingDays_mono_start add_le_addWorkingDays)

/-! ## Dates (Art. 124; Regulation (EU) 2021/1134) -/

/-- Art. 124(1): publication in OJ L 295 of 14 November 2019. -/
def published : Date := ⟨2019, 11, 14⟩

/-- Art. 124(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 10(1)(afa), inserted by Art. 9 of Regulation (EU) 2021/1134, applies from the VIS start
    date set by the Commission under Art. 11 of that Regulation (Art. 12 of that Regulation). -/
def visTaskApplies (visStart : Option Date) (d : Date) : Bool :=
  match visStart with
  | none => false
  | some s => decide (s ≤ d)

/-! ## Art. 4: composition -/

/-- Art. 4: kinds of authority that may or may not belong to the European Border and Coast
    Guard. -/
inductive Body where
  /-- National authorities responsible for border management. -/
  | borderManagement
  /-- A coast guard; the flag says whether it carries out border control tasks. -/
  | coastGuard (borderControlTasks : Bool)
  /-- National authorities responsible for return. -/
  | returnAuthority
  /-- The European Border and Coast Guard Agency. -/
  | agency
  /-- Any other national authority. -/
  | otherAuthority
  deriving DecidableEq, Repr

/-- Art. 4: membership of the European Border and Coast Guard; coast guards only "to the extent
    that they carry out border control tasks". -/
def Body.partOfEBCG : Body → Bool
  | .borderManagement => true
  | .coastGuard b => b
  | .returnAuthority => true
  | .agency => true
  | .otherAuthority => false

/-! ## Art. 10: tasks of the Agency -/

/-- Art. 10(1): the tasks of the Agency, points (a) to (ag), and point (afa) inserted by
    Regulation (EU) 2021/1134. -/
inductive Task where
  | riskAnalysis | returnNeeds | vulnerabilityAssessment | liaisonOfficers
  | fundamentalRightsMonitoring | eurosur | jointOperations | rapidBorderInterventions
  | searchAndRescue | deployStandingCorps | equipmentPool | ownCapabilities | hotspots
  | returnAssistance | forcedReturnMonitors | returnTeams | europolEurojust | easo | fra
  | efcaEmsa | thirdCountries | technicalCooperation | training | research
  | informationStandards | equipmentStandards | communicationNetwork | informationSystems
  | informationSharing | highStandards | fado | etias | vis | crossingFacilitation
  deriving DecidableEq, Repr

/-- Art. 10(1): the point of each task. -/
def Task.point : Task → String
  | .riskAnalysis => "a" | .returnNeeds => "b" | .vulnerabilityAssessment => "c"
  | .liaisonOfficers => "d" | .fundamentalRightsMonitoring => "e" | .eurosur => "f"
  | .jointOperations => "g" | .rapidBorderInterventions => "h" | .searchAndRescue => "i"
  | .deployStandingCorps => "j" | .equipmentPool => "k" | .ownCapabilities => "l"
  | .hotspots => "m" | .returnAssistance => "n" | .forcedReturnMonitors => "o"
  | .returnTeams => "p" | .europolEurojust => "q" | .easo => "r" | .fra => "s"
  | .efcaEmsa => "t" | .thirdCountries => "u" | .technicalCooperation => "v"
  | .training => "w" | .research => "x" | .informationStandards => "y"
  | .equipmentStandards => "z" | .communicationNetwork => "aa" | .informationSystems => "ab"
  | .informationSharing => "ac" | .highStandards => "ad" | .fado => "ae" | .etias => "af"
  | .vis => "afa" | .crossingFacilitation => "ag"

/-- Art. 10(1): all points in text order, (afa) included. -/
def allTasks : List Task :=
  [.riskAnalysis, .returnNeeds, .vulnerabilityAssessment, .liaisonOfficers,
   .fundamentalRightsMonitoring, .eurosur, .jointOperations, .rapidBorderInterventions,
   .searchAndRescue, .deployStandingCorps, .equipmentPool, .ownCapabilities, .hotspots,
   .returnAssistance, .forcedReturnMonitors, .returnTeams, .europolEurojust, .easo, .fra,
   .efcaEmsa, .thirdCountries, .technicalCooperation, .training, .research,
   .informationStandards, .equipmentStandards, .communicationNetwork, .informationSystems,
   .informationSharing, .highStandards, .fado, .etias, .vis, .crossingFacilitation]

/-- Art. 10(1): the tasks in force on day `d`; point (afa) only from the VIS start date
    (Regulation (EU) 2021/1134, Art. 12). -/
def tasks (visStart : Option Date) (d : Date) : List Task :=
  allTasks.filter (fun t => t != .vis || visTaskApplies visStart d)

/-- Art. 10(1): 33 points before the VIS start date. -/
theorem tasks_before_vis (d : Date) : (tasks none d).length = 33 := rfl

/-! ## Art. 32: vulnerability assessment -/

/-- Art. 32(2): an assessment is due at least once a year unless the executive director decides
    otherwise, and in any event at least once every three years. -/
def assessmentDue (yearsSinceLast : Nat) (edDecidedOtherwise : Bool) : Bool :=
  yearsSinceLast ≥ 3 || (!edDecidedOtherwise && yearsSinceLast ≥ 1)

/-- Art. 32(2): the executive director cannot stretch the cycle beyond three years. -/
theorem assessment_due_after_three (n : Nat) (b : Bool) (h : 3 ≤ n) :
    assessmentDue n b = true := by
  unfold assessmentDue
  have : decide (n ≥ 3) = true := decide_eq_true h
  simp [this]

/-- Art. 32(7), (10) and Art. 42(1)(a): stages of the follow-up of a vulnerability
    assessment. -/
inductive VAStage where
  /-- No recommendation needed (Art. 32(7) "where necessary"). -/
  | noAction
  /-- Recommendation implemented within its time limit (Art. 32(7)). -/
  | recommendationImplemented
  /-- Binding management board decision implemented (Art. 32(10)). -/
  | boardDecisionImplemented
  /-- Council and Commission notified; Art. 42(1)(a) available (Art. 32(10)). -/
  | councilNotified
  deriving DecidableEq, Repr

/-- Art. 32(7) to (10): outcome of the follow-up, given whether a recommendation was needed and
    whether the measures were implemented within the time limit of the recommendation and of the
    management board decision. -/
def vaFollowUp (recommendationNeeded implementedOnRecommendation implementedOnDecision : Bool) :
    VAStage :=
  if !recommendationNeeded then .noAction
  else if implementedOnRecommendation then .recommendationImplemented
  else if implementedOnDecision then .boardDecisionImplemented
  else .councilNotified

/-! ## Arts. 34 and 35: impact levels and reactions -/

/-- Art. 34(1) and (2): the four impact levels. -/
inductive ImpactLevel where
  | low | medium | high | critical
  deriving DecidableEq, Repr

/-- Art. 34: the order of the impact levels. -/
def ImpactLevel.rank : ImpactLevel → Nat
  | .low => 0 | .medium => 1 | .high => 2 | .critical => 3

/-- Art. 34: comparison of impact levels by rank. -/
instance : LE ImpactLevel := ⟨fun a b => a.rank ≤ b.rank⟩

/-- Art. 34: comparison of impact levels is decidable. -/
instance (a b : ImpactLevel) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.rank ≤ b.rank))

/-- Art. 34(1) and (2): the impact on border security of incidents at a border section. -/
inductive Impact where
  | insignificant | moderate | significant
  /-- Art. 34(2): decisive, risking the functioning of the Schengen area. -/
  | decisive
  deriving DecidableEq, Repr

/-- Art. 34(1)(a) to (c) and (2): the level corresponding to an impact. -/
def Impact.level : Impact → ImpactLevel
  | .insignificant => .low | .moderate => .medium | .significant => .high | .decisive => .critical

/-- Art. 34(1) to (3): the level attributed, in agreement with the Member State; without
    agreement the previous level remains unchanged. -/
def attributeLevel (previous : ImpactLevel) (assessed : Impact) (memberStateAgrees : Bool) :
    ImpactLevel :=
  if memberStateAgrees then assessed.level else previous

/-- Art. 34(3): without agreement, the level is unchanged. -/
theorem attribute_no_agreement (p : ImpactLevel) (i : Impact) : attributeLevel p i false = p :=
  rfl

/-- Art. 34(2): only a decisive impact yields the critical level. -/
theorem critical_iff_decisive (i : Impact) : i.level = .critical ↔ i = .decisive := by
  cases i <;> simp [Impact.level]

/-- Art. 35(1) and (2) and Art. 41: the measures that a reaction may comprise. -/
inductive Measure where
  /-- Art. 35(1)(a): regular border control based on risk analysis. -/
  | regularControl
  /-- Art. 35(1)(a): sufficient personnel and resources kept available. -/
  | sufficientResources
  /-- Art. 35(1)(b): appropriate border control measures. -/
  | appropriateMeasures
  /-- Art. 35(1)(b): the national coordination centre is notified. -/
  | nccNotified
  /-- Art. 35(1)(b): the centre coordinates support under Art. 21(3). -/
  | nccCoordinatesSupport
  /-- Art. 35(1)(c): necessary support to the national authorities through the centre. -/
  | nccSupport
  /-- Art. 35(1)(c): reinforced border control measures. -/
  | reinforcedMeasures
  /-- Art. 35(1)(c): the Member State may request support from the Agency under Art. 36. -/
  | mayRequestAgency
  /-- Art. 35(2): the centre regularly informs the Agency of (c) and (d) measures. -/
  | nccInformsAgency
  /-- Art. 35(1)(d): the Agency notifies the Commission. -/
  | commissionNotified
  /-- Art. 35(1)(d) and Art. 41(1): recommendation of the executive director. -/
  | edRecommendation
  /-- Art. 35(1)(d) and Art. 41(2): the Member State must respond within six working days. -/
  | mustRespond
  deriving DecidableEq, Repr

/-- Art. 35(1): the lowest impact level at which each measure is required. -/
def Measure.minLevel : Measure → ImpactLevel
  | .regularControl | .sufficientResources => .low
  | .appropriateMeasures | .nccNotified | .nccCoordinatesSupport => .medium
  | .nccSupport | .reinforcedMeasures | .mayRequestAgency | .nccInformsAgency => .high
  | .commissionNotified | .edRecommendation | .mustRespond => .critical

/-- Art. 35(1): all measures in text order. -/
def allMeasures : List Measure :=
  [.regularControl, .sufficientResources, .appropriateMeasures, .nccNotified,
   .nccCoordinatesSupport, .nccSupport, .reinforcedMeasures, .mayRequestAgency, .nccInformsAgency,
   .commissionNotified, .edRecommendation, .mustRespond]

/-- Art. 35(1): the reaction at a level, cumulative because each point applies "in addition to
    the measures taken under" the previous one. -/
def reaction (l : ImpactLevel) : List Measure :=
  allMeasures.filter (fun m => decide (m.minLevel ≤ l))

/-- Art. 35(1): a higher impact level never yields a weaker reaction: every measure required at
    a level is required at every higher level. -/
theorem reaction_mono {a b : ImpactLevel} (h : a ≤ b) {m : Measure} (hm : m ∈ reaction a) :
    m ∈ reaction b := by
  unfold reaction at *
  rw [List.mem_filter] at hm ⊢
  refine ⟨hm.1, ?_⟩
  have h1 : m.minLevel.rank ≤ a.rank := of_decide_eq_true hm.2
  have h2 : a.rank ≤ b.rank := h
  exact decide_eq_true (show m.minLevel.rank ≤ b.rank from Nat.le_trans h1 h2)

/-- Art. 35(1): a strictly higher level always adds at least one measure. -/
theorem reaction_strict (a b : ImpactLevel) (h : a.rank < b.rank) :
    (reaction a).length < (reaction b).length := by
  cases a <;> cases b <;> first | decide | exact absurd h (by decide)

/-- Art. 35(1)(d) and Art. 41(1): a recommendation of the executive director is required exactly
    at the critical level. -/
theorem edRecommendation_iff (l : ImpactLevel) :
    Measure.edRecommendation ∈ reaction l ↔ l = .critical := by
  cases l <;> decide

/-- Art. 35(3): cross-border coordination for a medium, high or critical section adjacent to
    another Member State or to a third country with an agreement under Arts. 72 and 73. -/
def crossBorderCoordination (l : ImpactLevel) (adjacent : Bool) : Bool :=
  adjacent && decide (ImpactLevel.medium ≤ l)

/-- Art. 35(3): cross-border coordination is monotone in the level. -/
theorem crossBorder_mono {a b : ImpactLevel} (h : a ≤ b) (adj : Bool)
    (ha : crossBorderCoordination a adj = true) : crossBorderCoordination b adj = true := by
  unfold crossBorderCoordination at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  refine ⟨ha.1, ?_⟩
  have h1 : ImpactLevel.medium.rank ≤ a.rank := ha.2
  have h2 : a.rank ≤ b.rank := h
  exact (show ImpactLevel.medium.rank ≤ b.rank from Nat.le_trans h1 h2)

/-! ## Art. 36: actions by the Agency -/

/-- Art. 36(2)(a) to (f): measures the Agency may take for a host Member State. -/
inductive AgencyAction where
  | jointOperation | rapidBorderIntervention | thirdCountryActivities | mmstDeployment
  | searchAndRescueSupport | eurosurPriority
  deriving DecidableEq, Repr

/-- Art. 36(2)(e): search and rescue support only within the framework of operations under
    points (a), (b) and (c). -/
def AgencyAction.needsFramework : AgencyAction → Bool
  | .searchAndRescueSupport => true
  | _ => false

/-! ## Arts. 37 and 39: rapid border interventions -/

/-- Art. 37(2) and Art. 39(1): a request for a rapid border intervention. -/
structure RBIRequest where
  /-- Art. 37(2): specific and disproportionate challenges. -/
  specificDisproportionateChallenges : Bool
  /-- Art. 39(1): description of the situation. -/
  describesSituation : Bool
  /-- Art. 39(1): possible aims. -/
  statesAims : Bool
  /-- Art. 39(1): envisaged needs. -/
  statesNeeds : Bool
  /-- Art. 39(1): profiles of staff needed. -/
  statesProfiles : Bool
  deriving DecidableEq, Repr

/-- Art. 37(2) and Art. 39(1): the request is complete and the Agency may deploy a rapid border
    intervention (the decision remains discretionary, "may deploy"). -/
def RBIRequest.eligible (r : RBIRequest) : Bool :=
  r.specificDisproportionateChallenges && r.describesSituation && r.statesAims && r.statesNeeds &&
    r.statesProfiles

/-- Art. 39(5): last day (day number) for the decision, two working days from receipt. -/
def rbiDecisionDay (hol : List Date) (receipt : Nat) : Nat := addWorkingDays hol receipt 2

/-- Art. 39(8): last day for agreeing the operational plan, three working days from the
    decision. -/
def rbiPlanDay (hol : List Date) (decision : Nat) : Nat := addWorkingDays hol decision 3

/-- Art. 39(14): last day for the first deployment, five working days after the plan. -/
def rbiFirstDeploymentDay (hol : List Date) (plan : Nat) : Nat := addWorkingDays hol plan 5

/-- Art. 39(14): last day for additional deployments, 12 working days after the plan. -/
def rbiAdditionalDeploymentDay (hol : List Date) (plan : Nat) : Nat := addWorkingDays hol plan 12

/-- Art. 39(5), (8) and (14) as dates: decision, plan, first and additional deployment when each
    step is taken on its last day. -/
def rbiSchedule (hol : List Date) (receipt : Date) : List Date :=
  let d := rbiDecisionDay hol receipt.toDays
  let p := rbiPlanDay hol d
  [Date.ofDays d, Date.ofDays p, Date.ofDays (rbiFirstDeploymentDay hol p),
   Date.ofDays (rbiAdditionalDeploymentDay hol p)]

/-- Art. 39(5), (8) and (14): at the latest, the first teams are deployed ten working days after
    receipt of the request. -/
theorem rbi_first_within_ten (hol : List Date) (r : Nat) :
    rbiFirstDeploymentDay hol (rbiPlanDay hol (rbiDecisionDay hol r)) = addWorkingDays hol r 10 := by
  unfold rbiFirstDeploymentDay rbiPlanDay rbiDecisionDay
  rw [← addWorkingDays_add hol r 2 3, ← addWorkingDays_add hol r (2 + 3) 5]

/-- Art. 39(5), (8) and (14): at the latest, additional teams are deployed 17 working days after
    receipt of the request. -/
theorem rbi_additional_within_seventeen (hol : List Date) (r : Nat) :
    rbiAdditionalDeploymentDay hol (rbiPlanDay hol (rbiDecisionDay hol r)) =
      addWorkingDays hol r 17 := by
  unfold rbiAdditionalDeploymentDay rbiPlanDay rbiDecisionDay
  rw [← addWorkingDays_add hol r 2 3, ← addWorkingDays_add hol r (2 + 3) 12]

/-- Art. 39(14): deadlines in order: first teams no later than additional teams. -/
theorem rbi_first_le_additional (hol : List Date) (p : Nat) :
    rbiFirstDeploymentDay hol p ≤ rbiAdditionalDeploymentDay hol p :=
  addWorkingDays_mono_days hol p (by decide)

/-- Art. 39(5) and (8): an earlier decision never gives a later plan deadline. -/
theorem rbiPlan_mono (hol : List Date) {d d' : Nat} (h : d ≤ d') :
    rbiPlanDay hol d ≤ rbiPlanDay hol d' :=
  addWorkingDays_mono_start hol h 3

/-- Art. 39(5): the decision deadline is at least two days after receipt. -/
theorem rbiDecision_after (hol : List Date) (r : Nat) : r + 2 ≤ rbiDecisionDay hol r :=
  add_le_addWorkingDays hol r 2

/-- Art. 39(4), (9) to (11), Arts. 57 and 58: sources of staff for a rapid border
    intervention. -/
inductive StaffSource where
  /-- Art. 39(9): redeployment from other operational areas or duties. -/
  | redeployment
  /-- Art. 39(10) and Art. 57: short-term deployments from national lists. -/
  | shortTerm
  /-- Art. 39(11) and Art. 58: the reserve for rapid reaction. -/
  | reserve
  deriving DecidableEq, Repr

/-! ## Art. 54 and Annexes I to IV: the standing corps -/

/-- Art. 54(1)(a) to (d): the four categories of operational staff. -/
inductive Category where
  /-- Category 1: statutory staff (Art. 55). -/
  | statutory
  /-- Category 2: long-term secondment (Art. 56). -/
  | longTerm
  /-- Category 3: short-term deployment (Art. 57). -/
  | shortTerm
  /-- Category 4: reserve for rapid reaction (Art. 58). -/
  | reserve
  deriving DecidableEq, Repr

/-- Annex I: column index of year `y` (2021 is 0, "2027 and beyond" is 6). -/
def colOf (y : Nat) : Nat := if 2027 ≤ y then 6 else y - 2021

/-- Helper for Annex I: the column index never exceeds 6. -/
theorem colOf_le (y : Nat) : colOf y ≤ 6 := by
  unfold colOf; split <;> omega

/-- Helper for Annex I: later years have later (or the same) columns. -/
theorem colOf_mono {y y' : Nat} (h : y ≤ y') : colOf y ≤ colOf y' := by
  unfold colOf; split <;> split <;> omega

/-- Annex I: the row of each category, 2021 to "2027 and beyond". -/
def annexIRow : Category → List Nat
  | .statutory => [1000, 1000, 1500, 1500, 2000, 2500, 3000]
  | .longTerm => [400, 500, 500, 750, 1000, 1250, 1500]
  | .shortTerm => [3600, 3500, 4000, 4250, 5000, 5250, 5500]
  | .reserve => [1500, 1500, 1500, 1500, 0, 0, 0]

/-- Annex I: the printed totals. -/
def annexITotalRow : List Nat := [6500, 6500, 7500, 8000, 8000, 9000, 10000]

/-- Annex I: capacity of a category in year `y` (0 before 2021, by assumption). -/
def capacity (y : Nat) (c : Category) : Nat :=
  if y < 2021 then 0 else (annexIRow c).getD (colOf y) 0

/-- Annex I: total capacity of the standing corps in year `y`. -/
def totalCapacity (y : Nat) : Nat :=
  if y < 2021 then 0 else annexITotalRow.getD (colOf y) 0

/-- Annex I: every printed total is the sum of the four categories. -/
theorem annexI_totals_consistent : ∀ i, i < 7 →
    annexITotalRow.getD i 0 = (annexIRow .statutory).getD i 0 + (annexIRow .longTerm).getD i 0 +
      (annexIRow .shortTerm).getD i 0 + (annexIRow .reserve).getD i 0 := by decide

/-- Helper for Annex I: the printed totals do not decrease. -/
theorem annexITotalRow_mono_aux : ∀ j, j < 7 → ∀ i, i < j + 1 →
    annexITotalRow.getD i 0 ≤ annexITotalRow.getD j 0 := by decide

/-- Annex I: the total capacity never decreases from one year to the next. -/
theorem totalCapacity_mono {y y' : Nat} (h : y ≤ y') : totalCapacity y ≤ totalCapacity y' := by
  unfold totalCapacity
  split
  · exact Nat.zero_le _
  · rename_i h1
    have h2 : ¬ y' < 2021 := by omega
    simp only [h2]
    exact annexITotalRow_mono_aux (colOf y') (by have := colOf_le y'; omega) (colOf y)
      (by have := colOf_mono h; omega)

/-- Helper for Art. 5(2): no printed total exceeds 10 000. -/
theorem annexITotalRow_le : ∀ i, i < 7 → annexITotalRow.getD i 0 ≤ 10000 := by decide

/-- Art. 5(2) and Annex I: the standing corps never exceeds 10 000 operational staff. -/
theorem totalCapacity_le (y : Nat) : totalCapacity y ≤ 10000 := by
  unfold totalCapacity
  split
  · exact Nat.zero_le _
  · exact annexITotalRow_le _ (by have := colOf_le y; omega)

/-- Annex I (counterexample): category 3 is not monotone, 3 600 in 2021 but 3 500 in 2022. -/
theorem shortTerm_not_mono : capacity 2022 .shortTerm < capacity 2021 .shortTerm := by decide

/-- Annex I: no reserve for rapid reaction from 2025. -/
theorem reserve_zero_from_2025 (y : Nat) (h : 2025 ≤ y) : capacity y .reserve = 0 := by
  have h1 : ¬ y < 2021 := by omega
  unfold capacity colOf
  simp only [h1]
  by_cases h2 : 2027 ≤ y
  · simp only [h2]; rfl
  · simp only [h2]
    have : y - 2021 = 4 ∨ y - 2021 = 5 := by omega
    rcases this with h3 | h3 <;> rw [h3] <;> rfl

/-- Art. 54(7): statutory support staff may account for up to 4 % of the total of Annex I. -/
def supportStaffCap (y : Nat) : Nat := totalCapacity y * 4 / 100

/-- Annexes II to IV: the contributing States (Member States and Schengen associated
    countries; Ireland does not take part). -/
inductive Contributor where
  | BE | BG | CZ | DK | DE | EE | EL | ES | FR | HR | IT | CY | LV | LT | LU | HU | MT | NL | AT
  | PL | PT | RO | SI | SK | FI | SE | CH | IS | LI | NO
  deriving DecidableEq, Repr

/-- Annexes II to IV: all contributors in the order of the Annexes. -/
def contributors : List Contributor :=
  [.BE, .BG, .CZ, .DK, .DE, .EE, .EL, .ES, .FR, .HR, .IT, .CY, .LV, .LT, .LU, .HU, .MT, .NL, .AT,
   .PL, .PT, .RO, .SI, .SK, .FI, .SE, .CH, .IS, .LI, .NO]

/-- Annexes II to IV: Switzerland, Iceland, Liechtenstein and Norway are Schengen associated
    countries, not Member States. -/
def Contributor.isMemberState : Contributor → Bool
  | .CH | .IS | .LI | .NO => false
  | _ => true

/-- Annex II: long-term secondments (category 2) per contributor, 2021 to "2027 and beyond". -/
def annexIIRow : Contributor → List Nat
  | .BE => [8, 10, 10, 15, 20, 25, 30]
  | .BG => [11, 13, 13, 20, 27, 33, 40]
  | .CZ => [5, 7, 7, 10, 13, 17, 20]
  | .DK => [8, 10, 10, 15, 19, 24, 29]
  | .DE => [61, 73, 73, 110, 152, 187, 225]
  | .EE => [5, 6, 6, 9, 12, 15, 18]
  | .EL => [13, 17, 17, 25, 33, 42, 50]
  | .ES => [30, 37, 37, 56, 74, 93, 111]
  | .FR => [46, 56, 56, 83, 114, 141, 170]
  | .HR => [17, 22, 22, 33, 43, 54, 65]
  | .IT => [33, 42, 42, 63, 83, 104, 125]
  | .CY => [2, 3, 3, 4, 5, 7, 8]
  | .LV => [8, 10, 10, 15, 20, 25, 30]
  | .LT => [10, 13, 13, 20, 26, 33, 39]
  | .LU => [2, 3, 3, 4, 5, 7, 8]
  | .HU => [17, 22, 22, 33, 43, 54, 65]
  | .MT => [2, 2, 2, 3, 4, 5, 6]
  | .NL => [13, 17, 17, 25, 33, 42, 50]
  | .AT => [9, 11, 11, 17, 23, 28, 34]
  | .PL => [27, 33, 33, 50, 67, 83, 100]
  | .PT => [8, 10, 10, 15, 20, 25, 30]
  | .RO => [20, 25, 25, 38, 50, 63, 75]
  | .SI => [9, 12, 12, 18, 23, 29, 35]
  | .SK => [9, 12, 12, 18, 23, 29, 35]
  | .FI => [8, 10, 10, 15, 20, 25, 30]
  | .SE => [9, 11, 11, 17, 23, 28, 34]
  | .CH => [4, 5, 5, 8, 11, 13, 16]
  | .IS => [1, 1, 1, 1, 1, 2, 2]
  | .LI => [0, 0, 0, 0, 0, 0, 0]
  | .NO => [5, 7, 7, 10, 13, 17, 20]

/-- Annex III: short-term deployments (category 3) per contributor, 2021 to "2027 and beyond",
    as printed (Portugal 2022: 0). -/
def annexIIIRow : Contributor → List Nat
  | .BE => [72, 70, 80, 85, 100, 105, 110]
  | .BG => [96, 93, 107, 113, 133, 140, 147]
  | .CZ => [48, 47, 53, 57, 67, 70, 73]
  | .DK => [70, 68, 77, 82, 97, 102, 106]
  | .DE => [540, 523, 602, 637, 748, 785, 827]
  | .EE => [43, 42, 48, 51, 60, 63, 66]
  | .EL => [120, 117, 133, 142, 167, 175, 183]
  | .ES => [266, 259, 296, 315, 370, 389, 407]
  | .FR => [408, 396, 454, 481, 566, 593, 624]
  | .HR => [156, 152, 173, 184, 217, 228, 238]
  | .IT => [300, 292, 333, 354, 417, 438, 458]
  | .CY => [19, 19, 21, 23, 27, 28, 29]
  | .LV => [72, 70, 80, 85, 100, 105, 110]
  | .LT => [94, 91, 104, 111, 130, 137, 143]
  | .LU => [19, 19, 21, 23, 27, 28, 29]
  | .HU => [156, 152, 173, 184, 217, 228, 238]
  | .MT => [14, 14, 16, 17, 20, 21, 22]
  | .NL => [120, 117, 133, 142, 167, 175, 183]
  | .AT => [82, 79, 91, 96, 113, 119, 125]
  | .PL => [240, 233, 267, 283, 333, 350, 367]
  | .PT => [72, 0, 80, 85, 100, 105, 110]
  | .RO => [180, 175, 200, 213, 250, 263, 275]
  | .SI => [84, 82, 93, 99, 117, 123, 128]
  | .SK => [84, 82, 93, 99, 117, 123, 128]
  | .FI => [72, 70, 80, 85, 100, 105, 110]
  | .SE => [82, 79, 91, 96, 113, 119, 125]
  | .CH => [38, 37, 43, 45, 53, 56, 59]
  | .IS => [5, 5, 5, 6, 7, 7, 7]
  | .LI => [0, 0, 0, 0, 0, 0, 0]
  | .NO => [48, 47, 53, 57, 67, 70, 73]

/-- Annex IV: reserve for rapid reaction (category 4) per contributor. -/
def annexIV : Contributor → Nat
  | .BE => 30 | .BG => 40 | .CZ => 20 | .DK => 29 | .DE => 225 | .EE => 18 | .EL => 50
  | .ES => 111 | .FR => 170 | .HR => 65 | .IT => 125 | .CY => 8 | .LV => 30 | .LT => 39
  | .LU => 8 | .HU => 65 | .MT => 6 | .NL => 50 | .AT => 34 | .PL => 100 | .PT => 30
  | .RO => 75 | .SI => 35 | .SK => 35 | .FI => 30 | .SE => 34 | .CH => 16 | .IS => 2
  | .LI => 0 | .NO => 20

/-- Annex II: contribution of `c` in year `y` (0 before 2021). -/
def annexII (c : Contributor) (y : Nat) : Nat :=
  if y < 2021 then 0 else (annexIIRow c).getD (colOf y) 0

/-- Annex III: contribution of `c` in year `y` (0 before 2021). -/
def annexIII (c : Contributor) (y : Nat) : Nat :=
  if y < 2021 then 0 else (annexIIIRow c).getD (colOf y) 0

/-- Helper for Annexes II and III: sum of a column over all contributors. -/
def columnSum (row : Contributor → List Nat) (i : Nat) : Nat :=
  contributors.foldl (fun acc c => acc + (row c).getD i 0) 0

/-- Annexes I and II: the column sums of Annex II equal category 2 of Annex I. -/
theorem annexII_sums : ∀ i, i < 7 → columnSum annexIIRow i = (annexIRow .longTerm).getD i 0 := by
  decide

/-- Annexes I and III: the column sums of Annex III equal category 3 of Annex I, except 2022. -/
theorem annexIII_sums : ∀ i, i < 7 → i ≠ 1 →
    columnSum annexIIIRow i = (annexIRow .shortTerm).getD i 0 := by decide

/-- Annex III, 2022 (as printed): the column sums to 3 430, 70 short of the printed total of
    3 500, Portugal's figure being printed as 0. -/
theorem annexIII_2022_gap :
    columnSum annexIIIRow 1 = 3430 ∧ columnSum annexIIIRow 1 + 70 = (annexIRow .shortTerm).getD 1 0 := by
  decide

/-- Annexes I and IV: the reserve sums to 1 500, category 4 of Annex I in 2021 to 2024. -/
theorem annexIV_sum : contributors.foldl (fun acc c => acc + annexIV c) 0 = 1500 := by decide

/-- Annexes II and IV: each reserve contribution equals the "2027 and beyond" long-term
    secondment of Annex II. -/
theorem annexIV_eq_annexII_2027 : contributors.all (fun c => annexIV c == (annexIIRow c).getD 6 0) = true := by
  decide

/-- Annexes II to IV, footnote: Liechtenstein contributes through proportional financial
    support, with no staff. -/
theorem liechtenstein_no_staff (y : Nat) : annexII .LI y = 0 ∧ annexIII .LI y = 0 ∧ annexIV .LI = 0 := by
  unfold annexII annexIII
  have h := colOf_le y
  refine ⟨?_, ?_, rfl⟩ <;> split <;> try rfl
  all_goals
    have : colOf y = 0 ∨ colOf y = 1 ∨ colOf y = 2 ∨ colOf y = 3 ∨ colOf y = 4 ∨ colOf y = 5 ∨
      colOf y = 6 := by omega
    rcases this with h | h | h | h | h | h | h <;> rw [h] <;> rfl

/-! ## Arts. 54, 56, 57 and 58: annual cycle and deployment rules -/

/-- Arts. 54(4) and (5), 56(4) and 57(1) and (5): the deadlines in year `y` for the following
    year, in order: crew notification (end of January), management board decision (31 March),
    candidates for secondment and preliminary national lists (30 June), Agency request
    (31 July), acceptance of candidates (15 September), final lists (1 December). -/
def annualCycle (y : Nat) : List Date :=
  [⟨y, 1, 31⟩, ⟨y, 3, 31⟩, ⟨y, 6, 30⟩, ⟨y, 7, 31⟩, ⟨y, 9, 15⟩, ⟨y, 12, 1⟩]

/-- Art. 56(1): an individual secondment lasts 24 months, prolongable once by 12 or 24 months. -/
def secondmentMonths (prolongation : Option Nat) : Option Nat :=
  match prolongation with
  | none => some 24
  | some 12 => some 36
  | some 24 => some 48
  | some _ => none

/-- Art. 56(1): a secondment never exceeds 48 months. -/
theorem secondment_le_48 (p : Option Nat) (m : Nat) (h : secondmentMonths p = some m) :
    m ≤ 48 := by
  unfold secondmentMonths at h
  split at h <;> simp at h <;> omega

/-- Art. 57(2): number of contributions counted for a deployment of `months` months within a
    calendar year: one per started block of four months. -/
def contributionsCounted (months : Nat) : Nat := (months + 3) / 4

/-- Art. 57(8): last day for deployment, 20 working days from the formal request, without
    prejudice to Art. 39. -/
def art57DeploymentDay (hol : List Date) (request : Nat) : Nat := addWorkingDays hol request 20

/-- Art. 57(9): in an exceptional situation, contributions may not cumulatively exceed half of
    the Annex III contribution for the year. -/
def exceptionalCap (c : Contributor) (y : Nat) : Nat := annexIII c y / 2

/-- Art. 57(10): a deployment lasts at least 30 days unless the operation is shorter. -/
def durationOk (deploymentDays operationDays : Nat) : Bool :=
  deploymentDays ≥ min 30 operationDays

/-- Art. 58(1) and Annex I: the reserve may be activated only for a rapid border intervention,
    once categories 1 to 3 are fully deployed, and only in a year with reserve capacity. -/
def reserveActivable (y : Nat) (isRBI categories123Exhausted : Bool) : Bool :=
  isRBI && categories123Exhausted && decide (0 < capacity y .reserve)

/-- Art. 58(1) and Annex I: from 2025 the reserve can no longer be activated. -/
theorem reserve_not_activable_from_2025 (y : Nat) (h : 2025 ≤ y) (a b : Bool) :
    reserveActivable y a b = false := by
  unfold reserveActivable
  rw [reserve_zero_from_2025 y h]
  simp

/-- Art. 39(4), (9) to (11) and Art. 58(1): staff sources available for a rapid border
    intervention: redeployment first, then Art. 57 where redeployment is insufficient, then the
    reserve where both are insufficient and Annex I gives reserve capacity. -/
def rbiSources (y : Nat) (redeploymentSufficient shortTermSufficient : Bool) : List StaffSource :=
  [.redeployment] ++ (if redeploymentSufficient then [] else [.shortTerm]) ++
    (if !redeploymentSufficient && !shortTermSufficient &&
        reserveActivable y true true then [.reserve] else [])

/-- Art. 58(1): the reserve is never used while redeployment or Art. 57 staff suffice. -/
theorem reserve_last (y : Nat) (r s : Bool) (h : StaffSource.reserve ∈ rbiSources y r s) :
    r = false ∧ s = false := by
  unfold rbiSources at h
  cases r <;> cases s <;> simp_all

/-! ## Arts. 41 and 42: recommendations and urgent action -/

/-- Art. 41(1): the executive director recommends action on the basis of the vulnerability
    assessment or where a critical level is attributed. -/
def art41Triggered (vaCallsForAction : Bool) (l : ImpactLevel) : Bool :=
  vaCallsForAction || l == .critical

/-- Art. 41(2): last day for the Member State's response, six working days. -/
def art41ResponseDay (hol : List Date) (recommendation : Nat) : Nat :=
  addWorkingDays hol recommendation 6

/-- Art. 41(2): what a response must contain and what follows. -/
structure Art41Response where
  /-- The response is positive. -/
  positive : Bool
  /-- Justifications are given. -/
  justified : Bool
  deriving DecidableEq, Repr

/-- Art. 41(2): a negative response must be justified. -/
def Art41Response.valid (r : Art41Response) : Bool := r.positive || r.justified

/-- Art. 41(2): a negative response is notified to the management board and the Commission with
    a view to Art. 42. -/
def Art41Response.notifyForArt42 (r : Art41Response) : Bool := !r.positive

/-- Art. 42(1): the situation of a Member State. -/
structure Art42Situation where
  /-- Border control rendered ineffective so that the Schengen area risks being jeopardised. -/
  schengenAtRisk : Bool
  /-- Art. 42(1)(a): the management board decision of Art. 32(10) is not implemented. -/
  boardDecisionIgnored : Bool
  /-- Art. 42(1)(b): specific and disproportionate challenges. -/
  specificDisproportionate : Bool
  /-- Art. 42(1)(b): insufficient support requested under Arts. 37, 39 or 40. -/
  insufficientRequest : Bool
  /-- Art. 42(1)(b): necessary steps under Arts. 37, 39, 40 or 41 not taken. -/
  notImplementing : Bool
  deriving DecidableEq, Repr

/-- Art. 42(1): the Council may adopt an implementing decision. -/
def Art42Situation.councilMayAct (s : Art42Situation) : Bool :=
  s.schengenAtRisk &&
    (s.boardDecisionIgnored || (s.specificDisproportionate && (s.insufficientRequest || s.notImplementing)))

/-- Art. 42(1): no Council decision without a risk to the Schengen area. -/
theorem art42_needs_risk (s : Art42Situation) (h : s.schengenAtRisk = false) :
    s.councilMayAct = false := by
  simp [Art42Situation.councilMayAct, h]

/-- Art. 42(3)(a) to (e): measures that the Council decision provides for (at least one). -/
inductive Art42Measure where
  | rapidBorderIntervention | mmstDeployment | thirdCountryCoordination | technicalEquipment
  | returnIntervention
  deriving DecidableEq, Repr

/-- Art. 42(3): a decision must provide for at least one measure. -/
def art42DecisionValid (ms : List Art42Measure) : Bool := !ms.isEmpty

/-- Art. 42(4) to (7): the deadlines (day numbers) after a Council decision adopted on day `a`,
    each step taken on its last day: actions and draft plan (two working days), plan agreed
    (three working days from submission), staff (five working days from the plan), additional
    teams (12 working days), equipment and staff at destination (10 working days). -/
structure Art42Deadlines where
  /-- Art. 42(4). -/
  draftPlan : Nat
  /-- Art. 42(5). -/
  planAgreed : Nat
  /-- Art. 42(6), first sentence. -/
  staffDeployed : Nat
  /-- Art. 42(6), second sentence. -/
  additionalTeams : Nat
  /-- Art. 42(7). -/
  equipmentSent : Nat
  deriving DecidableEq, Repr

/-- Art. 42(4) to (7): the deadlines computed from the day of adoption. -/
def art42Deadlines (hol : List Date) (adoption : Nat) : Art42Deadlines :=
  let d := addWorkingDays hol adoption 2
  let p := addWorkingDays hol d 3
  ⟨d, p, addWorkingDays hol p 5, addWorkingDays hol p 12, addWorkingDays hol p 10⟩

/-- Art. 42(4) to (6): the staff are deployed at the latest ten working days after adoption. -/
theorem art42_staff_within_ten (hol : List Date) (a : Nat) :
    (art42Deadlines hol a).staffDeployed = addWorkingDays hol a 10 := by
  simp only [art42Deadlines]
  rw [← addWorkingDays_add hol a 2 3, ← addWorkingDays_add hol a (2 + 3) 5]

/-- Art. 42(6) and (7): staff first, then equipment, then additional teams. -/
theorem art42_order (hol : List Date) (a : Nat) :
    (art42Deadlines hol a).staffDeployed ≤ (art42Deadlines hol a).equipmentSent ∧
      (art42Deadlines hol a).equipmentSent ≤ (art42Deadlines hol a).additionalTeams := by
  simp only [art42Deadlines]
  exact ⟨addWorkingDays_mono_days hol _ (by decide), addWorkingDays_mono_days hol _ (by decide)⟩

/-- Art. 42(10): the Commission may trigger Art. 29 of Regulation (EU) 2016/399 if, 30 days
    after the Council decision, the Member State neither complies nor cooperates. -/
def schengenProcedureAvailable (adoption today : Date) (complies cooperates : Bool) : Bool :=
  decide (adoption.toDays + 30 < today.toDays) && !complies && !cooperates

/-! ## Art. 46: suspension, termination or not launching activities -/

/-- Art. 46: the facts relevant to an activity of the Agency. -/
structure ActivityState where
  /-- The activity has been launched (otherwise Art. 46(5) applies). -/
  launched : Bool
  /-- Art. 46(1): the conditions to conduct the activity are still fulfilled. -/
  conditionsFulfilled : Bool
  /-- Art. 46(3): the host Member State respects the operational plan. -/
  planRespected : Bool
  /-- Art. 46(4): the executive director considers there are violations of fundamental rights
      or international protection obligations related to the activity. -/
  violations : Bool
  /-- Art. 46(4): those violations are of a serious nature. -/
  serious : Bool
  /-- Art. 46(4): those violations are likely to persist. -/
  likelyToPersist : Bool
  /-- Art. 46(5): serious reasons already exist at the beginning to suspend or terminate. -/
  seriousReasonsAtStart : Bool
  deriving DecidableEq, Repr

/-- Art. 46: the executive director's position. -/
inductive Art46Outcome where
  /-- No obligation and no specific power under Art. 46. -/
  | none
  /-- Art. 46(3): may withdraw financing, suspend or terminate. -/
  | mayAct
  /-- Art. 46(4): shall withdraw financing, suspend or terminate, in whole or in part. -/
  | mustWithdrawSuspendOrTerminate
  /-- Art. 46(1): shall terminate. -/
  | mustTerminate
  /-- Art. 46(5): shall decide not to launch. -/
  | mustNotLaunch
  deriving DecidableEq, Repr

/-- Art. 46(1), (3), (4) and (5): the outcome. -/
def art46 (s : ActivityState) : Art46Outcome :=
  if !s.launched then (if s.seriousReasonsAtStart then .mustNotLaunch else .none)
  else if !s.conditionsFulfilled then .mustTerminate
  else if s.violations && (s.serious || s.likelyToPersist) then .mustWithdrawSuspendOrTerminate
  else if !s.planRespected then .mayAct
  else .none

/-- Art. 46(4): serious or persisting violations in a running activity always oblige the
    executive director to act (termination under Art. 46(1) being the stronger case). -/
theorem art46_violation_binds (s : ActivityState) (hl : s.launched = true)
    (hv : s.violations = true) (hs : s.serious = true ∨ s.likelyToPersist = true) :
    art46 s = .mustWithdrawSuspendOrTerminate ∨ art46 s = .mustTerminate := by
  unfold art46
  rcases hs with hs | hs <;> cases hc : s.conditionsFulfilled <;> simp_all

/-- Art. 46(4) (counterexample): violations that are neither serious nor likely to persist do
    not by themselves oblige the executive director to act. -/
theorem art46_minor_violation :
    art46 ⟨true, true, true, true, false, false, false⟩ = .none := rfl

/-- Arts. 46(1), (3), (4), (5) and (6): procedural steps of the decision. -/
structure Art46Procedure where
  /-- Art. 46(4) and (5): the fundamental rights officer has been consulted. -/
  froConsulted : Bool
  /-- Art. 46(1), (3), (4) and (5): the Member State concerned is informed. -/
  memberStateInformed : Bool
  /-- Art. 46(6): duly justified grounds. -/
  justified : Bool
  /-- Art. 46(6): the management board is informed. -/
  boardInformed : Bool
  deriving DecidableEq, Repr

/-- Arts. 46(1) to (6): the procedure is complete for the outcome reached; decisions under
    Art. 46(4) and (5) require consultation of the fundamental rights officer, justification and
    information of the management board. -/
def Art46Procedure.complete (o : Art46Outcome) (p : Art46Procedure) : Bool :=
  match o with
  | .none => true
  | .mayAct | .mustTerminate => p.memberStateInformed
  | .mustWithdrawSuspendOrTerminate | .mustNotLaunch =>
      p.froConsulted && p.memberStateInformed && p.justified && p.boardInformed

/-- C-136/24 P, Hamoudi v Frontex, paras 104 to 110: evidence produced by a person claiming to
    be the victim of a pushback operation. -/
structure PushbackEvidence where
  /-- Prima facie evidence that the operation, in which Frontex participated, occurred. -/
  primaFacieOperation : Bool
  /-- Prima facie evidence that the person was present during it. -/
  primaFaciePresence : Bool
  /-- Conclusive proof of both. -/
  conclusive : Bool
  deriving DecidableEq, Repr

/-- C-136/24 P, para 106: prima facie evidence of the operation and of presence suffices. -/
def hamoudiStandardMet (e : PushbackEvidence) : Bool :=
  e.primaFacieOperation && e.primaFaciePresence

/-- C-136/24 P, paras 104 and 110: conclusive proof is not required. -/
theorem hamoudi_no_conclusive_proof :
    hamoudiStandardMet ⟨true, true, false⟩ = true := rfl

/-! ## Art. 109: the fundamental rights officer -/

/-- Art. 109(2)(a) to (k): tasks of the fundamental rights officer. -/
inductive FROTask where
  | strategy | monitoring | promoting | advising | opinionsOnPlans | opinionsOnArrangements
  | onTheSpotVisits | forumSecretariat | informingED | managingMonitors | otherTasks
  deriving DecidableEq, Repr

/-- Art. 109(3), last subparagraph: tasks (a) to (i) and (k) may be entrusted to a fundamental
    rights monitor; task (j), selecting and managing the monitors, may not. -/
def FROTask.delegable : FROTask → Bool
  | .managingMonitors => false
  | _ => true

/-- Art. 109(1): appointment by the management board from a list of three candidates after
    consulting the consultative forum. -/
def froAppointmentValid (candidates : Nat) (forumConsulted : Bool) : Bool :=
  candidates == 3 && forumConsulted

/-- Art. 109(6): the deputy is appointed from a list of at least three candidates presented by
    the fundamental rights officer. -/
def deputyAppointmentValid (candidates : Nat) (presentedByFRO : Bool) : Bool :=
  decide (3 ≤ candidates) && presentedByFRO

/-! ## Art. 111: complaints mechanism -/

/-- Art. 111(2): activities about which a complaint may be submitted. -/
inductive Activity where
  | jointOperation | pilotProject | rapidBorderIntervention | mmstDeployment | returnOperation
  | returnIntervention | thirdCountryOperation
  /-- Any other activity (not listed in Art. 111(2)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 111(2): the activities listed. -/
def Activity.listed : Activity → Bool
  | .other => false
  | _ => true

/-- Art. 111(6) and (7): the person complained about. -/
inductive Subject where
  /-- A staff member of the Agency (Art. 111(6)). -/
  | agencyStaff
  /-- A member of the teams from a host or participating Member State, including seconded
      members and seconded national experts (Art. 111(7)). -/
  | memberStateStaff
  deriving DecidableEq, Repr

/-- Arts. 54(1) and 111(6), (7): statutory staff (category 1) are Agency staff; categories 2 to 4
    come from Member States (seconded members included). -/
def Category.subject : Category → Subject
  | .statutory => .agencyStaff
  | _ => .memberStateStaff

/-- Art. 111(2), (3) and (10) and Annex V, point 4: a complaint. -/
structure Complaint where
  /-- Art. 111(2): the complainant is directly affected. -/
  directlyAffected : Bool
  /-- Art. 111(2): the complainant represents such a person. -/
  representative : Bool
  /-- Annex V, point 4: report of a breach of the use-of-force rules by statutory staff, which
      any person may make. -/
  useOfForceByStatutoryStaff : Bool
  /-- Art. 111(2): the activity. -/
  activity : Activity
  /-- Art. 111(2): submitted in writing. -/
  inWriting : Bool
  /-- Art. 111(3): substantiated. -/
  substantiated : Bool
  /-- Art. 111(3): concrete fundamental rights violations. -/
  concreteViolation : Bool
  /-- Art. 111(6) and (7): the person complained about. -/
  subject : Subject
  /-- Art. 111(10): submitted on the standardised form (not required). -/
  standardForm : Bool
  deriving DecidableEq, Repr

/-- Art. 111(2) and Annex V, point 4: the complaint may be submitted. -/
def Complaint.receivable (c : Complaint) : Bool :=
  c.inWriting &&
    ((c.directlyAffected || c.representative) && c.activity.listed || c.useOfForceByStatutoryStaff)

/-- Art. 111(3): only substantiated complaints involving concrete violations are admissible. -/
def Complaint.admissible (c : Complaint) : Bool :=
  c.receivable && c.substantiated && c.concreteViolation

/-- Art. 111(4) to (7): steps in handling a complaint. -/
inductive Step where
  /-- Art. 111(5): informed of the reasons for inadmissibility and of other options. -/
  | reasonsGiven
  /-- Art. 111(4): registered by the fundamental rights officer. -/
  | registered
  /-- Art. 111(5): complainant told of registration and assessment. -/
  | complainantInformed
  /-- Art. 111(4): forwarded to the executive director. -/
  | forwardedToED
  /-- Art. 111(6): the officer recommends follow-up, including disciplinary measures. -/
  | froRecommendation
  /-- Art. 111(6): the executive director ensures follow-up and reports back. -/
  | edFollowUp
  /-- Art. 111(4): forwarded to the home Member State. -/
  | forwardedToHomeState
  /-- Art. 111(7): the home Member State ensures follow-up and reports back. -/
  | homeStateFollowUp
  deriving DecidableEq, Repr

/-- Art. 111(4) to (7): the handling of a complaint by the fundamental rights officer. -/
def Complaint.handling (c : Complaint) : List Step :=
  if c.admissible then
    [.registered, .complainantInformed, .forwardedToED] ++
      match c.subject with
      | .agencyStaff => [.froRecommendation, .edFollowUp]
      | .memberStateStaff => [.forwardedToHomeState, .homeStateFollowUp]
  else [.reasonsGiven]

/-- Art. 111(3) and (4): a complaint is registered exactly when it is admissible. -/
theorem registered_iff (c : Complaint) : Step.registered ∈ c.handling ↔ c.admissible = true := by
  unfold Complaint.handling
  cases h : c.admissible <;> cases c.subject <;> simp

/-- Art. 111(4): every registered complaint goes to the executive director. -/
theorem registered_forwarded (c : Complaint) (h : Step.registered ∈ c.handling) :
    Step.forwardedToED ∈ c.handling := by
  unfold Complaint.handling at *
  cases h2 : c.admissible <;> cases c.subject <;> simp_all

/-- Art. 111(10): complaints are considered even when not on the standardised form. -/
theorem form_irrelevant (c : Complaint) (b : Bool) :
    ({ c with standardForm := b }).handling = c.handling := rfl

/-- Art. 111(7): outcome when the home Member State's report is due: `none` if no report,
    `some false` if inconclusive, `some true` if conclusive. -/
def homeStateEscalation (report : Option Bool) : List String :=
  match report with
  | none => ["Agency follows up", "FRO informs ED and management board"]
  | some false => ["FRO informs ED and management board"]
  | some true => []

/-- Art. 111(8): a member of the teams found to have violated fundamental rights or international
    protection obligations: the Agency requests immediate removal. -/
def removalRequested (violationFound : Bool) : Bool := violationFound

/-- Art. 111(11): the identity of the complainant may be disclosed to the competent authorities
    only where the complainant has waived confidentiality and disclosure is necessary. -/
def identityDisclosable (waived necessary : Bool) : Bool := waived && necessary

end EuLaw.Migration.Frontex
