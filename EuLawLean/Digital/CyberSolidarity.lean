import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2025/38 (Cyber Solidarity Act)

Regulation (EU) 2025/38 of the European Parliament and of the Council of 19 December 2024 laying
down measures to strengthen solidarity and capacities in the Union to detect, prepare for and
respond to cyber threats and incidents and amending Regulation (EU) 2021/694 (OJ L, 2025/38,
15.1.2025), ELI <http://data.europa.eu/eli/reg/2025/38/oj>. Version used: the consolidated text
`02025R0038-20250115`, which incorporates the Corrigendum (OJ L, 2025/90063, 24.1.2025).
Adopted 19 December 2024, published 15 January 2025, in force 4 February 2025 (Art. 26: twentieth
day following publication).

## Scope of the model

* Art. 1: the three mechanisms (Art. 1(1)(a) to (c)) and the three specific objectives
  (Art. 1(3)(a) to (c)).
* Art. 2: definitions; the Cross-Border Cyber Hub and Hosting Consortium minimum of three
  Member States (Art. 2(1), (2)).
* Arts. 3 to 9 (European Cybersecurity Alert System): the five functions (Art. 3(2)), the
  National Cyber Hub (Art. 4), the interoperability guidelines deadline of 5 February 2026
  (Art. 6(4)), the large-scale incident warnings through EU-CyCLONe (Art. 7), network security
  (Art. 8), the funding rates (Art. 9(1): up to 50 % acquisition and 50 % operational for National
  Cyber Hubs; Art. 9(3): up to 75 % acquisition and 50 % operational for Hosting Consortia),
  the two-year rule of Art. 9(2) and the biennial mappings (Art. 9(4)).
* Arts. 10 to 20 (Cybersecurity Emergency Mechanism): the three action types (Art. 11), the
  Reserve's deployment areas, users, pre-committed services and biennial reviews (Art. 14),
  request eligibility, routes and content (Art. 15), the 48-hour response, assessment criteria,
  prioritisation tie-break, beneficiary limits, two-month summary report and twice-yearly
  reporting (Art. 16), the eleven TMSSP criteria and the two-year certification rule
  (Art. 17(2)(j)), mutual assistance (Art. 18), the DEP-associated third-country rules
  (Art. 19) and crisis coordination (Art. 20).
* Art. 21: the incident review triggers.
* Art. 22: the amendments to Regulation (EU) 2021/694: the three reallocated amounts
  (Art. 9(2)(b) to (d) as amended) and the carry-over deadline (Art. 9(8) as inserted).
* Arts. 23 to 26: the delegation period from 5 February 2025 with its report, opposition and
  objection clocks (Art. 23), the committee (Art. 24), the evaluation by 5 February 2027 and every
  four years (Art. 25), and entry into force (Art. 26).

## Assumptions

* Qualitative duties (security of the network, confidentiality of shared information,
  consultation, complementarity with crisis mechanisms) are Boolean inputs or constants.
* The 48-hour response clock of Art. 16(1) is a period in hours on a continuous hour index
  (Regulation 1182/71 Art. 3(2)(a)); a response at hour `t` is in time iff `t` is strictly
  before the deadline hour.
* Periods in months, weeks and years use `Reg1182_71.periodEnd` with a holiday list parameter.
-/

namespace EuLaw.Digital.CyberSolidarity

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Timeline (Arts. 6(4), 23, 25, 26) -/

/-- Art. 26: publication in the Official Journal (OJ L, 2025/38, 15.1.2025). -/
def published : Date := ⟨2025, 1, 15⟩

/-- Art. 26: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 26: the Regulation entered into force on 4 February 2025. -/
theorem inForce_eq : inForce = ⟨2025, 2, 4⟩ := by decide

/-- Art. 6(4): deadline for ENISA's interoperability guidelines for Cross-Border Cyber Hubs. -/
def interoperabilityGuidelinesBy : Date := ⟨2026, 2, 5⟩

/-- Art. 23(2): the delegation of power for Art. 14(7) runs for 5 years from 5 February 2025. -/
def delegationStart : Date := ⟨2025, 2, 5⟩

/-- Art. 23(2): length of the initial delegation period, in months (5 years). -/
def delegationMonths : Nat := 60

/-- Art. 23(2): end of the initial 5-year delegation period. -/
def delegationEnd : Date := delegationStart.addMonths delegationMonths

/-- Art. 23(2): the delegation starts the day after entry into force and the initial period
    ends on 5 February 2030. -/
theorem delegation_dates :
    inForce < delegationStart ∧ delegationStart = ⟨2025, 2, 5⟩ ∧ delegationEnd = ⟨2030, 2, 5⟩ := by
  decide

/-- Art. 23(2): the Commission's report on the delegation is due not later than 9 months before
    the end of the 5-year period (5 May 2029). -/
def delegationReportBy : Date := ⟨2029, 5, 5⟩

/-- Art. 23(2): the report deadline is exactly 9 months before the end of the period. -/
theorem report_nine_months_before_end : delegationEnd = delegationReportBy.addMonths 9 := by
  decide

/-- Art. 23(2): the European Parliament or the Council may oppose tacit extension not later
    than 3 months before the end of the period (5 November 2029). -/
def oppositionDeadline : Date := ⟨2029, 11, 5⟩

/-- Art. 23(2): the opposition deadline is exactly 3 months before the end of the period. -/
theorem opposition_three_months_before_end : delegationEnd = oppositionDeadline.addMonths 3 := by
  decide

/-- Art. 23(6): the objection period after notification of a delegated act, in months: 2 months,
    extended by 2 months at the initiative of the European Parliament or of the Council. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 23(6): the extension adds exactly 2 months. -/
theorem objection_extension : objectionMonths true = objectionMonths false + 2 := by decide

/-- Art. 25(1): the first evaluation is due by 5 February 2027. -/
def firstEvaluationBy : Date := ⟨2027, 2, 5⟩

/-- Art. 25(1): later evaluations at least every 4 years. -/
def evaluationIntervalMonths : Nat := 48

/-- Art. 25(1): the next evaluation after `last`. -/
def nextEvaluationDue (last : Date) : Date := last.addMonths evaluationIntervalMonths

/-- Art. 25(1): the evaluation schedule: first evaluation by 5 February 2027, the next one four
    years later. -/
theorem evaluation_schedule :
    inForce < firstEvaluationBy ∧ interoperabilityGuidelinesBy < firstEvaluationBy ∧
      nextEvaluationDue firstEvaluationBy = ⟨2031, 2, 5⟩ := by decide

/-! ## Subject matter, objectives and definitions (Arts. 1, 2) -/

/-- Art. 1(1)(a) to (c): the three mechanisms established by this Regulation. -/
inductive Mechanism where
  /-- Art. 1(1)(a): the European Cybersecurity Alert System (Art. 3). -/
  | alertSystem
  /-- Art. 1(1)(b): the Cybersecurity Emergency Mechanism (Art. 10). -/
  | emergency
  /-- Art. 1(1)(c): the European Cybersecurity Incident Review Mechanism (Art. 21). -/
  | incidentReview
  deriving DecidableEq, Repr

/-- Art. 1(1): all three mechanisms. -/
def Mechanism.all : List Mechanism := [.alertSystem, .emergency, .incidentReview]

/-- Art. 1(1): three mechanisms. -/
theorem mechanisms_count : Mechanism.all.length = 3 ∧ Mechanism.all.Nodup := by decide

/-- Art. 1(3)(a) to (c): the three specific objectives. -/
inductive SpecificObjective where
  /-- Art. 1(3)(a): common coordinated detection capacities and situational awareness. -/
  | detection
  /-- Art. 1(3)(b): preparedness, solidarity, response and recovery capacities. -/
  | preparednessSolidarity
  /-- Art. 1(3)(c): review and assessment of incidents, lessons learned. -/
  | review
  deriving DecidableEq, Repr

/-- Art. 1(3): all three specific objectives. -/
def SpecificObjective.all : List SpecificObjective :=
  [.detection, .preparednessSolidarity, .review]

/-- Art. 1(3): three specific objectives. -/
theorem objectives_count : SpecificObjective.all.length = 3 ∧ SpecificObjective.all.Nodup := by
  decide

/-- Art. 2(1), Art. 5(1), (2): the minimum number of Member States whose National Cyber Hubs a
    Cross-Border Cyber Hub brings together, and of participating Member States in a Hosting
    Consortium. -/
def minCrossBorderStates : Nat := 3

/-- Art. 2(2), Art. 5(2): a Hosting Consortium is valid only with at least three participating
    Member States. -/
def hostingConsortiumValid (participating : Nat) : Bool :=
  minCrossBorderStates ≤ participating

/-- Art. 2(1), Art. 5(4): a Cross-Border Cyber Hub is valid only if it brings together National
    Cyber Hubs from at least three Member States. -/
def crossBorderHubValid (hubStates : Nat) : Bool := minCrossBorderStates ≤ hubStates

/-- Art. 5(1), (2): two Member States cannot form a Hosting Consortium. -/
theorem two_states_no_consortium : hostingConsortiumValid 2 = false := by decide

/-- Art. 5(1), (2): three Member States can. -/
theorem three_states_consortium : hostingConsortiumValid 3 = true := by decide

/-- Art. 2(1): two National Cyber Hubs do not make a Cross-Border Cyber Hub. -/
theorem two_hubs_no_cross_border : crossBorderHubValid 2 = false := by decide

/-- Art. 2(1), Art. 5(1): monotonicity: more Member States never invalidate a consortium. -/
theorem hostingConsortiumValid_mono {a b : Nat} (h : a ≤ b)
    (ha : hostingConsortiumValid a = true) : hostingConsortiumValid b = true := by
  simp only [hostingConsortiumValid, decide_eq_true_eq] at ha ⊢
  omega

/-! ## The European Cybersecurity Alert System (Arts. 3 to 9) -/

/-- Art. 3(2)(a) to (e): the five functions of the European Cybersecurity Alert System. -/
inductive AlertSystemFunction where
  /-- Art. 3(2)(a): support and cooperate with CSIRTs, the CSIRTs network, EU-CyCLONe and the
      authorities designated under Art. 8(1) of Directive (EU) 2022/2555. -/
  | supportEntities
  /-- Art. 3(2)(b): pool and share data on cyber threats and incidents. -/
  | poolAndShare
  /-- Art. 3(2)(c): collect and support the production of cyber threat intelligence. -/
  | threatIntelligence
  /-- Art. 3(2)(d): coordinated detection, common situational awareness and alerts. -/
  | situationalAwareness
  /-- Art. 3(2)(e): services and activities for the Union cybersecurity community. -/
  | communityServices
  deriving DecidableEq, Repr

/-- Art. 3(2): all five functions. -/
def AlertSystemFunction.all : List AlertSystemFunction :=
  [.supportEntities, .poolAndShare, .threatIntelligence, .situationalAwareness,
   .communityServices]

/-- Art. 3(2): five functions. -/
theorem alertFunctions_count : AlertSystemFunction.all.length = 5 ∧
    AlertSystemFunction.all.Nodup := by decide

/-- Art. 4(2): a National Cyber Hub is a single entity acting under the authority of a Member
    State: a reference point and gateway at national level, able to detect, aggregate and
    analyse cyber threat data. -/
def nationalCyberHubSingleEntity : Bool := true

/-- Art. 4(4): a Member State selected under Art. 9(1) commits to applying for its National Cyber
    Hub to participate in a Cross-Border Cyber Hub. -/
def selectedStateCommitsToJoin (selected : Bool) : Bool := selected

/-- Art. 7(2): information on a potential or ongoing large-scale cybersecurity incident is
    provided to Member States' authorities and the Commission through EU-CyCLONe and the CSIRTs
    network without undue delay. -/
def largeScaleInfoToCyclone : Bool := true

/-- Art. 8(1), (2): Member States ensure a high level of cybersecurity, confidentiality, data
    and physical security of the Alert System network and of the information shared through it. -/
def alertSystemSecurityEnsured : Bool := true

/-- Art. 9(1): maximum Union contribution to National Cyber Hub acquisition costs, in basis
    points (50 %). -/
def nchAcquisitionRateBp : Nat := 5000

/-- Art. 9(1): maximum Union contribution to National Cyber Hub operational costs, in basis
    points (50 %). -/
def nchOperationalRateBp : Nat := 5000

/-- Art. 9(3): maximum Union contribution to Hosting Consortium acquisition costs, in basis
    points (75 %). -/
def consortiumAcquisitionRateBp : Nat := 7500

/-- Art. 9(3): maximum Union contribution to Hosting Consortium operational costs, in basis
    points (50 %). -/
def consortiumOperationalRateBp : Nat := 5000

/-- Art. 9(1), (3): no Union contribution rate exceeds 100 %. -/
theorem rates_within_100 :
    nchAcquisitionRateBp ≤ 10000 ∧ nchOperationalRateBp ≤ 10000 ∧
      consortiumAcquisitionRateBp ≤ 10000 ∧ consortiumOperationalRateBp ≤ 10000 := by decide

/-- Art. 9(1) vs Art. 9(3): a Hosting Consortium gets a higher acquisition rate (75 %) than a
    single Member State (50 %); the operational rates are equal. -/
theorem consortium_rates :
    nchAcquisitionRateBp ≤ consortiumAcquisitionRateBp ∧
      nchOperationalRateBp = consortiumOperationalRateBp := by decide

/-- Art. 9(2): a National Cyber Hub must join a Cross-Border Cyber Hub within 2 years of the
    acquisition or grant funding, whichever occurred sooner. -/
def joinCrossBorderWithinMonths : Nat := 24

/-- Art. 9(2): after `monthsSinceAcquisition` months since the acquisition or funding, the Member
    State is eligible for additional Union support under Chapter II only if its National Cyber
    Hub has joined a Cross-Border Cyber Hub. -/
def chapterIIEligible (monthsSinceAcquisition : Nat) (joined : Bool) : Bool :=
  joined || decide (monthsSinceAcquisition < joinCrossBorderWithinMonths)

/-- Art. 9(2): within two years, still eligible even without having joined. -/
theorem eligible_within_two_years : chapterIIEligible 23 false = true := by decide

/-- Art. 9(2): after two years without joining, no longer eligible. -/
theorem ineligible_after_two_years : chapterIIEligible 24 false = false := by decide

/-- Art. 9(2): having joined, always eligible. -/
theorem joined_always_eligible (m : Nat) : chapterIIEligible m true = true := by
  simp [chapterIIEligible]

/-- Art. 9(4), Art. 14(6): the mappings are prepared at least every 2 years. -/
def mappingIntervalMonths : Nat := 24

/-- Art. 9(4): the next ECCC mapping of tools, infrastructure and services. -/
def nextMappingDue (last : Date) : Date := last.addMonths mappingIntervalMonths

/-- Art. 9(4): two years after 4 February 2025 the next mapping is due. -/
theorem mapping_due : nextMappingDue inForce = ⟨2027, 2, 4⟩ := by
  rw [inForce_eq]
  decide

/-! ## The Cybersecurity Emergency Mechanism (Arts. 10 to 20) -/

/-- Art. 2(10), (12), (13): the incident classes. -/
inductive IncidentClass where
  /-- Art. 2(10): significant cybersecurity incident (criteria of Art. 23(3) of Directive
      (EU) 2022/2555). -/
  | significant
  /-- Art. 2(12): large-scale cybersecurity incident (Art. 6(7) of Directive (EU) 2022/2555). -/
  | largeScale
  /-- Art. 2(13): large-scale-equivalent incident: a major incident for Union institutions,
      bodies, offices and agencies, or disruption beyond the response capacity of a
      DEP-associated third country. -/
  | largeScaleEquivalent
  deriving DecidableEq, Repr

/-- Art. 11(a) to (c): the three types of action under the Cybersecurity Emergency Mechanism. -/
inductive ActionType where
  /-- Art. 11(a): preparedness actions: coordinated preparedness testing (Art. 12) and other
      preparedness actions (Art. 13). -/
  | preparedness
  /-- Art. 11(b): response and recovery support from the EU Cybersecurity Reserve (Art. 14). -/
  | responseRecovery
  /-- Art. 11(c): mutual assistance (Art. 18). -/
  | mutualAssistance
  deriving DecidableEq, Repr

/-- Art. 11: all three action types. -/
def ActionType.all : List ActionType := [.preparedness, .responseRecovery, .mutualAssistance]

/-- Art. 11: three action types. -/
theorem actionTypes_count : ActionType.all.length = 3 ∧ ActionType.all.Nodup := by decide

/-- Art. 14(2): the areas where the EU Cybersecurity Reserve is deployable. -/
inductive DeploymentArea where
  /-- Art. 14(2): all Member States. -/
  | memberStates
  /-- Art. 14(2): Union institutions, bodies, offices and agencies. -/
  | unionInstitutions
  /-- Art. 14(2), Art. 19(1): DEP-associated third countries. -/
  | depThirdCountries
  deriving DecidableEq, Repr

/-- Art. 14(2): all three deployment areas. -/
def DeploymentArea.all : List DeploymentArea :=
  [.memberStates, .unionInstitutions, .depThirdCountries]

/-- Art. 14(2): three deployment areas. -/
theorem deploymentAreas_count : DeploymentArea.all.length = 3 ∧ DeploymentArea.all.Nodup := by
  decide

/-- Art. 14(2): unused pre-committed services of a trusted managed security service provider
    are convertible into preparedness services. -/
def preCommittedConvertible (usedForResponse : Bool) : Bool := !usedForResponse

/-- Art. 14(2): an unused pre-committed service converts; a used one does not. -/
theorem conversion : preCommittedConvertible false = true ∧ preCommittedConvertible true = false := by
  decide

/-- Art. 14(3)(a) to (c): the users of the EU Cybersecurity Reserve. -/
inductive ReserveUser where
  /-- Art. 14(3)(a): Member States' cyber crisis management authorities and CSIRTs. -/
  | memberState
  /-- Art. 14(3)(b): CERT-EU. -/
  | certEu
  /-- Art. 14(3)(c), Art. 19(8): competent authorities such as CSIRTs or cyber crisis management
      authorities of DEP-associated third countries. -/
  | depThirdCountry
  deriving DecidableEq, Repr

/-- Art. 15(3)(a) to (c): the route of a support request. -/
inductive RequestRoute where
  /-- Art. 15(3)(a): via the single point of contact designated under Art. 8(3) of Directive
      (EU) 2022/2555. -/
  | singlePointOfContact
  /-- Art. 15(3)(b): CERT-EU transmits its request directly. -/
  | direct
  /-- Art. 15(3)(c): via the single point of contact designated under Art. 19(9). -/
  | thirdCountryContact
  deriving DecidableEq, Repr

/-- Art. 15(3): the route depends on the user. -/
def routeOf : ReserveUser → RequestRoute
  | .memberState => .singlePointOfContact
  | .certEu => .direct
  | .depThirdCountry => .thirdCountryContact

/-- Art. 15(3)(a): Member State requests go through the national single point of contact. -/
theorem memberState_route : routeOf .memberState = .singlePointOfContact := rfl

/-- Art. 15(5)(a) to (d): the four elements a request for support must include. -/
inductive RequestElement where
  /-- Art. 15(5)(a): information on the affected entity and the potential impact. -/
  | affectedEntityImpact
  /-- Art. 15(5)(b): the requested service and its planned use. -/
  | requestedService
  /-- Art. 15(5)(c): the mitigation measures taken (Art. 15(2)). -/
  | mitigationMeasures
  /-- Art. 15(5)(d): other forms of support available to the affected entity. -/
  | otherSupport
  deriving DecidableEq, Repr

/-- Art. 15(5): all four elements. -/
def RequestElement.all : List RequestElement :=
  [.affectedEntityImpact, .requestedService, .mitigationMeasures, .otherSupport]

/-- Art. 15(5): four elements. -/
theorem requestElements_count : RequestElement.all.length = 4 ∧ RequestElement.all.Nodup := by
  decide

/-- Art. 15(1), (2) and Art. 16(3): eligibility for Reserve support: the incident must be one of
    the three classes and the user must have taken all appropriate mitigation measures. -/
def requestEligible (incident : IncidentClass) (mitigationTaken : Bool) : Bool :=
  mitigationTaken &&
    (incident == .significant || incident == .largeScale || incident == .largeScaleEquivalent)

/-- Art. 15(2): without mitigation measures, no support. -/
theorem no_mitigation_no_support (i : IncidentClass) : requestEligible i false = false := by
  simp [requestEligible]

/-- Art. 15(1): all three incident classes are requestable once mitigation is taken. -/
theorem mitigation_all_classes (i : IncidentClass) : requestEligible i true = true := by
  cases i <;> simp [requestEligible]

/-- Art. 16(1): the response clock: 48 hours from submission, on the hour index
    (Regulation 1182/71 Art. 3(2)(a)). -/
def responseDeadlineHour (submittedHour : Nat) : Nat := submittedHour + 48

/-- Art. 16(1): a response at hour `t` to a request submitted at hour `h` is in time iff `t` is
    strictly before the deadline (a response no later than 48 hours after submission). -/
def responseInTime (submittedHour t : Nat) : Bool :=
  decide (t < responseDeadlineHour submittedHour)

/-- Art. 16(1): the deadline is strictly after the submission. -/
theorem deadline_after_submission (h : Nat) : h < responseDeadlineHour h := by
  unfold responseDeadlineHour; omega

/-- Art. 16(1): a response 47 hours after submission is in time. -/
theorem response_47h_in_time (h : Nat) : responseInTime h (h + 47) = true := by
  unfold responseInTime responseDeadlineHour
  rw [decide_eq_true_eq]
  omega

/-- Art. 16(1): a response 48 hours after submission is not in time (the clock is 48 hours). -/
theorem response_48h_not_in_time (h : Nat) : responseInTime h (h + 48) = false := by
  unfold responseInTime responseDeadlineHour
  rw [decide_eq_false_iff_not]
  omega

/-- Art. 16(3)(a) to (e): the five criteria for assessing the duration and nature of support. -/
inductive AssessmentCriterion where
  /-- Art. 16(3)(a): scale and severity of the incident. -/
  | scaleSeverity
  /-- Art. 16(3)(b): type of entity affected; essential entities get higher priority. -/
  | entityType
  /-- Art. 16(3)(c): potential impact on the affected States, Union institutions or
      DEP-associated third countries. -/
  | impact
  /-- Art. 16(3)(d): cross-border nature of the incident and risk of spillover. -/
  | crossBorder
  /-- Art. 16(3)(e): measures taken by the user to assist the response and recovery. -/
  | mitigation
  deriving DecidableEq, Repr

/-- Art. 16(3): all five criteria. -/
def AssessmentCriterion.all : List AssessmentCriterion :=
  [.scaleSeverity, .entityType, .impact, .crossBorder, .mitigation]

/-- Art. 16(3): five criteria. -/
theorem assessmentCriteria_count : AssessmentCriterion.all.length = 5 ∧
    AssessmentCriterion.all.Nodup := by decide

/-- Art. 16(3)(b): priority rank by entity type; incidents affecting essential entities rank
    higher. -/
def essentialPriority (essentialAffected : Bool) : Nat := if essentialAffected then 1 else 0

/-- Art. 16(3)(b): essential-entity incidents have strictly higher priority. -/
theorem essential_higher_priority : essentialPriority true > essentialPriority false := by
  decide

/-- Art. 16(4): tie-break rank between users; Member State users rank highest. -/
def ReserveUser.tieRank : ReserveUser → Nat
  | .memberState => 2
  | .certEu => 1
  | .depThirdCountry => 1

/-- Art. 16(4): where two or more requests are assessed as equal, the user with the higher tie
    rank is preferred. -/
def preferredOnTie (u v : ReserveUser) : ReserveUser :=
  if v.tieRank ≤ u.tieRank then u else v

/-- Art. 16(4): on an equal assessment, higher priority goes to the Member State user. -/
theorem memberState_wins_tie (v : ReserveUser) (hv : v ≠ .memberState) :
    preferredOnTie .memberState v = .memberState := by
  cases v with
  | memberState => exact absurd rfl hv
  | certEu => simp [preferredOnTie, ReserveUser.tieRank]
  | depThirdCountry => simp [preferredOnTie, ReserveUser.tieRank]

/-- Art. 16(4): equal tie ranks keep the first request. -/
theorem tie_equal_keeps_first (u v : ReserveUser) (h : u.tieRank = v.tieRank) :
    preferredOnTie u v = u := by
  simp [preferredOnTie, h]

/-- Art. 16(8): the beneficiaries of Reserve services. -/
inductive Beneficiary where
  /-- Art. 16(8)(a): entities operating in sectors of high criticality or in other critical
      sectors (equivalent entities for DEP-associated third countries). -/
  | criticalSectorEntity
  /-- Art. 16(8)(b): Union institutions, bodies, offices and agencies. -/
  | unionInstitution
  deriving DecidableEq, Repr

/-- Art. 16(8): which beneficiaries a user may serve with Reserve services. -/
def beneficiaryAllowed (u : ReserveUser) (b : Beneficiary) : Bool :=
  match u, b with
  | .memberState, .criticalSectorEntity => true
  | .memberState, .unionInstitution => false
  | .certEu, .unionInstitution => true
  | .certEu, .criticalSectorEntity => false
  | .depThirdCountry, .criticalSectorEntity => true
  | .depThirdCountry, .unionInstitution => false

/-- Art. 16(8)(a): Member State users serve critical-sector entities only. -/
theorem memberState_critical_only :
    beneficiaryAllowed .memberState .unionInstitution = false := rfl

/-- Art. 16(8)(b): CERT-EU serves Union institutions only. -/
theorem certEu_union_only : beneficiaryAllowed .certEu .criticalSectorEntity = false := rfl

/-- Art. 16(9): the summary report is due within 2 months of the end of the support
    (Regulation 1182/71). -/
def summaryReportDeadline (hol : List Date) (supportEnd : Date) : Nat :=
  periodEnd hol supportEnd (.months 2)

/-- Art. 16(9): the report deadline is never before the end of the support. -/
theorem summaryReport_after_end (hol : List Date) {e : Date} (he : e.Valid) :
    e.toDays ≤ summaryReportDeadline hol e := by
  have h1 := lastDay_le_periodEnd hol e (.months 2)
  have h2 := Date.toDays_le_addMonths he 2
  simp only [Period.lastDay] at h1
  unfold summaryReportDeadline
  omega

/-- Art. 16(11), (12): reporting at least twice per year. -/
def reportsPerYearSufficient (reports : Nat) : Bool := 2 ≤ reports

/-- Art. 16(11): two reports in a year suffice, one does not. -/
theorem twice_a_year : reportsPerYearSufficient 2 = true ∧ reportsPerYearSufficient 1 = false := by
  decide

/-- Art. 17(2)(a) to (k): the eleven criteria and requirements in the procurement documents for
    the EU Cybersecurity Reserve. -/
inductive TMSSPCriterion where
  /-- Art. 17(2)(a): professional integrity, independence and technical competence of
      personnel. -/
  | integrity
  /-- Art. 17(2)(b): compliance with rules on classified information and protection of
      confidential information. -/
  | classifiedInfo
  /-- Art. 17(2)(c): transparent governing structure, no conflicts of interest. -/
  | governance
  /-- Art. 17(2)(d): security clearance for personnel intended for deployment. -/
  | securityClearance
  /-- Art. 17(2)(e): relevant security level of the provider's IT systems. -/
  | itSecurity
  /-- Art. 17(2)(f): hardware and software without known exploitable vulnerabilities. -/
  | hardwareSoftware
  /-- Art. 17(2)(g): experience in delivering similar services. -/
  | experience
  /-- Art. 17(2)(h): ability to provide the service within a short timeframe. -/
  | shortTimeframe
  /-- Art. 17(2)(i): ability to provide the service in required official languages. -/
  | languages
  /-- Art. 17(2)(j): certification under a European cybersecurity certification scheme for
      managed security services. -/
  | certification
  /-- Art. 17(2)(k): conversion conditions for unused response services into preparedness
      services. -/
  | conversion
  deriving DecidableEq, Repr

/-- Art. 17(2): all eleven criteria. -/
def TMSSPCriterion.all : List TMSSPCriterion :=
  [.integrity, .classifiedInfo, .governance, .securityClearance, .itSecurity, .hardwareSoftware,
   .experience, .shortTimeframe, .languages, .certification, .conversion]

/-- Art. 17(2): eleven criteria. -/
theorem tmsspCriteria_count : TMSSPCriterion.all.length = 11 ∧ TMSSPCriterion.all.Nodup := by
  decide

/-- Art. 17(2)(j): once a European cybersecurity certification scheme for managed security
    services is in place, certification is required within 2 years of its application. -/
def certificationWithinMonths : Nat := 24

/-- Art. 17(2)(j): certification on day `certified` is in time iff it is within 24 months of the
    scheme's application. -/
def certifiedInTime (schemeApplied certified : Date) : Bool :=
  decide (certified.toDays ≤ (schemeApplied.addMonths certificationWithinMonths).toDays)

/-- Art. 17(2)(j): certification on the last day is in time. -/
theorem certified_on_deadline (d : Date) :
    certifiedInTime d (d.addMonths certificationWithinMonths) = true := by
  simp [certifiedInTime]

/-- Art. 18(1): mutual assistance covers significant and large-scale cybersecurity incidents
    only, not large-scale-equivalent ones. -/
def mutualAssistanceCovers (incident : IncidentClass) : Bool :=
  incident == .significant || incident == .largeScale

/-- Art. 18(1): significant incidents are covered. -/
theorem mutualAssistance_significant : mutualAssistanceCovers .significant = true := rfl

/-- Art. 18(1): large-scale incidents are covered. -/
theorem mutualAssistance_largeScale : mutualAssistanceCovers .largeScale = true := rfl

/-- Art. 18(1): large-scale-equivalent incidents are not covered by mutual assistance. -/
theorem mutualAssistance_not_equivalent :
    mutualAssistanceCovers .largeScaleEquivalent = false := rfl

/-! ## Support to DEP-associated third countries (Art. 19) -/

/-- Art. 19(1): a DEP-associated third country may request Reserve support only where its
    association agreement provides for participation in the Reserve. -/
def thirdCountryMayRequest (agreementProvides : Bool) : Bool := agreementProvides

/-- Art. 19(1): without the provision, no request. -/
theorem no_provision_no_request : thirdCountryMayRequest false = false := rfl

/-- Art. 19(2): information on cyber resilience and risk management is due within 3 months of the
    conclusion of the agreement (Regulation 1182/71), and updated at least once a year. -/
def resilienceInfoDeadline (hol : List Date) (agreement : Date) : Nat :=
  periodEnd hol agreement (.months 3)

/-- Art. 19(2): the updates are at least yearly. -/
def resilienceUpdateIntervalMonths : Nat := 12

/-- Art. 19(3): the Commission assesses each DEP-associated third country at least once a
    year. -/
def assessmentIntervalMonths : Nat := 12

/-- Art. 19(4): a Council implementing act authorising support applies for a maximum of one
    year from its adoption. -/
def councilActInForce (adopted d : Date) : Bool :=
  decide (d.toDays < (adopted.addMonths 12).toDays)

/-- Art. 19(4): on the day the one-year period ends, the act is no longer in force. -/
theorem councilAct_lasts_at_most_one_year (adopted : Date) :
    councilActInForce adopted (adopted.addMonths 12) = false := by
  unfold councilActInForce
  rw [decide_eq_false_iff_not]
  omega

/-- Art. 19(4): the Council acts expeditiously and, as a rule, adopts the implementing act within
    eight weeks of the Commission proposal (Regulation 1182/71). -/
def councilDecisionDeadline (hol : List Date) (proposal : Date) : Nat :=
  periodEnd hol proposal (.weeks 8)

/-- Art. 19(4): the eight-week clock runs from the proposal day. -/
theorem councilDecision_after_proposal (hol : List Date) (p : Date) :
    p.toDays + 56 ≤ councilDecisionDeadline hol p := by
  unfold councilDecisionDeadline
  have h := lastDay_le_periodEnd hol p (.weeks 8)
  simpa [Period.lastDay] using h

/-- Art. 19(4): an implementing act may include a limit of no less than 75 days of support per
    single request. -/
def minSupportDaysPerRequest : Nat := 75

/-- Art. 19(4): a limit on the number of support days in response to a single request. -/
def supportDayLimitLawful (days : Nat) : Bool := minSupportDaysPerRequest ≤ days

/-- Art. 19(4): a limit of 75 days is lawful, 74 is not. -/
theorem support_day_limit : supportDayLimitLawful 75 = true ∧ supportDayLimitLawful 74 = false := by
  decide

/-- Art. 19(10): support may be provided to a DEP-associated third country only where, and for
    so long as, a Council implementing act authorising it is in force. -/
def thirdCountrySupportAllowed (actInForce : Bool) : Bool := actInForce

/-- Art. 19(10): without an implementing act in force, no support. -/
theorem no_act_no_support : thirdCountrySupportAllowed false = false := rfl

/-! ## Crisis coordination and incident review (Arts. 20, 21) -/

/-- Art. 20(1), (2): support under this Regulation complements Decision No 1313/2013/EU where the
    incident originates from or results in a disaster, and follows the IPCR Arrangements
    (Implementing Decision (EU) 2018/1993) when they are activated. -/
def crisisSupportComplementary : Bool := true

/-- Art. 21(1): who may request an incident review. -/
inductive ReviewRequester where
  /-- Art. 21(1): the Commission. -/
  | commission
  /-- Art. 21(1): EU-CyCLONe. -/
  | euCyclone
  deriving DecidableEq, Repr

/-- Art. 21(1): ENISA reviews a significant or large-scale cybersecurity incident at the
    request of the Commission or EU-CyCLONe. -/
def reviewTriggered (request : Option ReviewRequester) (incident : IncidentClass) : Bool :=
  request.isSome && (incident == .significant || incident == .largeScale)

/-- Art. 21(1): no request, no review. -/
theorem no_request_no_review : reviewTriggered none .largeScale = false := rfl

/-- Art. 21(1): the Commission may trigger a review of a significant incident. -/
theorem commission_can_trigger : reviewTriggered (some .commission) .significant = true := rfl

/-- Art. 21(1): EU-CyCLONe may trigger a review of a large-scale incident. -/
theorem cyclone_can_trigger : reviewTriggered (some .euCyclone) .largeScale = true := rfl

/-- Art. 21(1): large-scale-equivalent incidents are not reviewed (only significant and
    large-scale ones). -/
theorem no_review_of_equivalent :
    reviewTriggered (some .commission) .largeScaleEquivalent = false := rfl

/-! ## Amendments to Regulation (EU) 2021/694 and final provisions (Arts. 22 to 26) -/

/-- Art. 22(2)(a): Specific Objective 2 (Artificial Intelligence) allocation as amended by
    Art. 9(2)(b) of Regulation (EU) 2021/694, in cents (EUR 1 760 806 000). -/
def amendedSo2Cents : Nat := 176080600000

/-- Art. 22(2)(a): Specific Objective 3 (Cybersecurity and Trust) allocation as amended by
    Art. 9(2)(c) of Regulation (EU) 2021/694, in cents (EUR 1 372 020 000). -/
def amendedSo3Cents : Nat := 137202000000

/-- Art. 22(2)(a): Specific Objective 4 (Advanced Digital Skills) allocation as amended by
    Art. 9(2)(d) of Regulation (EU) 2021/694, in cents (EUR 482 640 000). -/
def amendedSo4Cents : Nat := 48264000000

/-- Art. 22(2)(a): the three amended allocations add up to EUR 3 615 466 000. -/
theorem amended_allocations_sum :
    amendedSo2Cents + amendedSo3Cents + amendedSo4Cents = 361546600000 := by decide

/-- Art. 22(2)(b), new Art. 9(8) of Regulation (EU) 2021/694: carried-over appropriations for
    the EU Cybersecurity Reserve and mutual assistance may be committed and paid up to
    31 December of the following financial year. -/
def carryOverPaymentDeadline (financialYear : Nat) : Date := ⟨financialYear + 1, 12, 31⟩

/-- Art. 22(2)(b): appropriations of financial year 2025 may be paid up to 31 December 2026. -/
theorem carryOver_2025 : carryOverPaymentDeadline 2025 = ⟨2026, 12, 31⟩ := by decide

/-- Art. 10(4): the EU Cybersecurity Reserve is implemented by the Commission and ENISA (the
    other actions primarily through the ECCC). -/
def reserveImplementedByCommissionAndEnisa : Bool := true

/-- Art. 14(4): the priorities of the EU Cybersecurity Reserve are reviewed at least every 2
    years. -/
def nextPrioritiesReview (last : Date) : Date := last.addMonths mappingIntervalMonths

/-- Art. 14(4): two years after entry into force the first priorities review is due. -/
theorem priorities_review_due : nextPrioritiesReview inForce = ⟨2027, 2, 4⟩ := by
  rw [inForce_eq]
  decide

/-- Art. 24(1): the Commission is assisted by the Digital Europe Programme Coordination
    Committee, a committee within the meaning of Regulation (EU) No 182/2011. -/
def assistingCommittee : String := "Digital Europe Programme Coordination Committee"

/-- Art. 24(2): the examination procedure (Art. 5 of Regulation (EU) No 182/2011) applies. -/
def examinationProcedureApplies : Bool := true

end EuLaw.Digital.CyberSolidarity
