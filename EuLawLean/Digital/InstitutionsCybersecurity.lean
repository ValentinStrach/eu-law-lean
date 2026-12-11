import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.GDPR.Breach
import EuLawLean.Digital.NIS2

/-!
# Regulation (EU, Euratom) 2023/2841: cybersecurity at the Union institutions, bodies, offices and agencies

Source: Regulation (EU, Euratom) 2023/2841 of the European Parliament and of the Council of
13 December 2023 laying down measures for a high common level of cybersecurity at the
institutions, bodies, offices and agencies of the Union, OJ L, 2023/2841, 18.12.2023,
ELI <http://data.europa.eu/eli/reg/2023/2841/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32023R2841>, text retrieved from
CELLAR on 11 December 2026.

## Version used and amendments checked

Version used: the original text `32023R2841`. CELLAR records no amending act and no corrigendum,
so Arts. 1 to 26 are all in force as adopted. CELLAR links no judgment of the Court of Justice
to the Regulation; none is cited. Pending proposals were not checked against their text; none is
modelled. The IICB guidelines and recommendations (Arts. 5(1), 21(9), 22(4)) and the cyber crisis
management plan were not read and are not modelled.

## Corrections to the brief

* Art. 6(4): the Framework is reviewed "at least every four years", not every two years.
* The cybersecurity plan is Art. 9, not Art. 8; Art. 8(1) sets a separate deadline of
  8 September 2025 for the risk-management measures. Art. 9(1): plan by 8 January 2026.
* The local cybersecurity officer is Art. 6(8).
* Art. 21(3) adds a fourth period: within 24 hours, inform the relevant Member State
  counterparts of the hosting Member State.

## Relation to other modules

* `EuLaw.GDPR.Breach.hourPeriodEnd` (Regulation 1182/71 Art. 3(1) and 3(2)(a)) computes the
  periods in hours of Art. 21(2)(a), (b) and 21(3).
* `EuLaw.Digital.NIS2.finalReportDeadline` and `finalReportDeadlineOngoing` (month periods with
  Regulation 1182/71 Art. 3(4)) compute the one-month periods of Art. 21(2)(d) and (e); the 24- and
  72-hour periods coincide with those of NIS2 Art. 23(4) for an incident that is not a trust
  service incident (`same_periods_as_nis2`). The definitions of Art. 3 refer to Directive
  2022/2555 (NIS2) Art. 6.
* `EuLaw.Time.Reg1182_71.periodEndDate` computes the recurring cycles in years and months
  (Arts. 6(4), 7(1), 9(1), 11(c), 21(8)).
* `Institutions.OfficialJournal.entryIntoForce` gives the date of entry into force (Art. 26).

## Checked figures and rules

* Art. 2(1): applies to Union entities, the IICB and CERT-EU. Art. 2(3): not to systems handling
  EU classified information (EUCI), except Art. 13(8) (CERT-EU assistance on explicit request).
* Art. 3(8): a major incident causes disruption exceeding both the Union entity's and CERT-EU's
  capacity to respond, or has a significant impact on at least two Union entities.
* Art. 5(1): IICB guidelines by 8 September 2024, after consulting ENISA and receiving guidance
  from CERT-EU.
* Art. 6(1): Framework by 8 April 2025, after an initial cybersecurity review; Art. 6(2): entire
  unclassified ICT environment, all-hazards approach; Art. 6(3): policies, roles, effectiveness
  mechanisms; Art. 6(4): review at least every four years; Art. 6(6): delegation leaves the
  highest level of management liable; Art. 6(8): local cybersecurity officer, notified to CERT-EU
  without undue delay; tasks delegated to CERT-EU on the basis of a service level agreement.
* Art. 7(1): maturity assessment by 8 July 2025 and at least every two years thereafter.
* Art. 8(1): risk-management measures by 8 September 2025; Art. 8(2): sixteen domains (a) to (p),
  (d) "where appropriate" and (l) "where possible"; Art. 8(3): eleven measures (a) to (k), (e)
  "where appropriate" and (j) "where relevant".
* Art. 9(1): plan approved by the highest level of management after the maturity assessment, by
  8 January 2026, including at least the Art. 8 measures, revised every two years; Art. 9(2):
  includes the cyber crisis management plan; Art. 9(3): submitted to the IICB.
* Art. 10(3): fifteen representatives under point (a) (i) to (xv) and three designated by the
  EUAN under point (b): eighteen members. Art. 10(4), (5): invited representatives and observers
  have no vote. Art. 10(7): Chair for three years; the Chair's alternate becomes a full member.
  Art. 10(8): at least three meetings a year. Art. 10(9): one vote per member, simple majority,
  the Chair votes only to break a tie. Art. 10(10): simplified written procedure, approved unless
  a member objects. Art. 10(14): annual report from 8 January 2025.
* Art. 11(c): multiannual strategy assessed at least every five years.
* Art. 12(1): a Union entity directly represented on the IICB has no vote on compliance measures
  concerning it. Art. 12(2): measures (a) to (g) after an opportunity to present observations;
  (d) needs a prior warning under (c) not sufficiently addressed. Art. 12(5): the IICB may extend
  the deadlines of Arts. 6(1) and 8(1) only.
* Art. 13(6): chargeable services; (b) and (d) need prior IICB approval. Art. 13(8): EUCI
  assistance only on explicit request.
* Art. 14(1): calls for action by CERT-EU; guidelines and recommendations proposed to the IICB.
* Art. 15(1): Head of CERT-EU appointed by the Commission after approval of two thirds of the
  IICB members (12 of 18).
* Art. 16(3) to (5): Commission budget line for entities financed from the European public
  administration heading, annual contributions for the others, cost recovery for Art. 13(6).
* Art. 17(2): CERT-EU notifies Member State counterparts of a significant incident in their
  territory without delay. Art. 17(3): identity of the target revealed only on consent, on
  publication by the entity, or under point (b) with endorsement by the Head of CERT-EU, prior
  written explanation and information before disclosure.
* Art. 18(3): incident information to other counterparts only with consent and a non-disclosure
  arrangement. Art. 20(3): identity shared with Union entities only with consent.
* Arts. 20(6) and 21(10): no sharing or reporting of EUCI or of information marked against
  further distribution, unless sharing with CERT-EU was explicitly allowed.
* Art. 21(1): significant incident (severe operational disruption or financial loss to the
  entity, or considerable damage to others). Art. 21(2)(a): early warning within 24 hours of
  awareness; (b) incident notification within 72 hours; (d) final report not later than one
  month after the notification; (e) for an ongoing incident, a progress report then and the final
  report within one month of handling. Art. 21(3): Member State counterparts within 24 hours.
  Art. 21(8): CERT-EU summary report every three months. Art. 21(9): guidelines by 8 July 2024.
* Art. 22(4): guidelines by 8 January 2025. Art. 22(5): experts on a Member State's request
  with the approval of the Union entities concerned.
* Art. 23(1): five elements (a) to (e) of the IICB cyber crisis management plan; Art. 23(4):
  annually updated list of experts.
* Art. 25(1): IICB report to the Commission by 8 January 2025 and annually; Art. 25(2):
  Commission report by 8 January 2027 and every two years; Art. 25(3): evaluation by
  8 January 2029.
* Art. 26: entry into force on the twentieth day following publication (18 December 2023):
  7 January 2024.

Not modelled: Arts. 1 (subject matter), 4 (personal data), 19 (information handling), 24
(initial budgetary reallocation); the content of reports and plans beyond Boolean findings.

## Assumptions

* Art. 10(9): "simple majority" is read as more votes in favour than against among the votes
  cast (abstentions not counted). A tie needs at least one vote cast.
* Art. 15(1): "two thirds of the members" is counted on the eighteen seats of Art. 10(3); the
  Chair's alternate fills the Chair's seat (Art. 10(7)). The reading with nineteen members is
  not modelled.
* Art. 12(1): "directly represented" means listed in Art. 10(3)(a); bodies represented through
  the EUAN (Art. 10(3)(b)) keep their vote.
* "At least every two (four, five) years" (Arts. 6(4), 7(1), 9(1), 11(c)) runs from the previous
  assessment, review or revision, as a period in years under Regulation 1182/71 Art. 3, with the
  Art. 3(4) shift to the next working day.
* Art. 12(5): an extension never brings a deadline forward; Arts. 7(1) and 9(1) cannot be
  extended.
* Art. 3(8) does not make every major incident a significant incident under Art. 21(1); the two
  tests are modelled separately (`major_not_significant`).
* Times are minutes since the epoch of `EuLaw.Time.Date`, as in `GDPR.Breach.minuteOf`.
-/

namespace EuLaw.Digital.InstitutionsCybersecurity

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.GDPR.Breach (hourPeriodEnd)

/-! ## Timeline (Arts. 5, 6, 7, 8, 9, 10(14), 21(9), 22(4), 25, 26) -/

/-- Art. 26: publication in the Official Journal (OJ L, 2023/2841, 18.12.2023). -/
def publication : Date := ⟨2023, 12, 18⟩

/-- Art. 26: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 26: 7 January 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 1, 7⟩ := by decide

/-- Art. 21(9): IICB guidelines or recommendations on reporting, by 8 July 2024. -/
def reportingGuidelinesDue : Date := ⟨2024, 7, 8⟩

/-- Art. 5(1): IICB guidelines for the initial review, Framework, assessments, measures and
    plan, by 8 September 2024. -/
def implementationGuidelinesDue : Date := ⟨2024, 9, 8⟩

/-- Art. 22(4): IICB guidelines or recommendations on incident response coordination, by
    8 January 2025. -/
def responseGuidelinesDue : Date := ⟨2025, 1, 8⟩

/-- Art. 6(1): Framework established by 8 April 2025. -/
def frameworkDue : Date := ⟨2025, 4, 8⟩

/-- Art. 7(1): first cybersecurity maturity assessment by 8 July 2025. -/
def firstMaturityDue : Date := ⟨2025, 7, 8⟩

/-- Art. 8(1): cybersecurity risk-management measures by 8 September 2025. -/
def measuresDue : Date := ⟨2025, 9, 8⟩

/-- Art. 9(1): cybersecurity plan approved by 8 January 2026. -/
def planDue : Date := ⟨2026, 1, 8⟩

/-- Art. 10(14) and Art. 25(1): the IICB report of year `2025 + n` (to the European Parliament
    and the Council, and to the Commission), due on 8 January, annually from 2025. -/
def iicbReportDue (n : Nat) : Date := ⟨2025 + n, 1, 8⟩

/-- Art. 25(2): the `n`-th Commission implementation report after the first, by 8 January 2027
    and every two years thereafter. -/
def commissionReportDue (n : Nat) : Date := ⟨2027 + 2 * n, 1, 8⟩

/-- Art. 25(3): Commission evaluation by 8 January 2029. -/
def evaluationDue : Date := ⟨2029, 1, 8⟩

/-- Arts. 5, 6(1), 7(1), 8(1), 9(1), 21(9), 26: the dates follow each other in the order of the
    implementation sequence. -/
theorem dates_in_order :
    entryIntoForce < reportingGuidelinesDue ∧ reportingGuidelinesDue < implementationGuidelinesDue ∧
    implementationGuidelinesDue < frameworkDue ∧ frameworkDue < firstMaturityDue ∧
    firstMaturityDue < measuresDue ∧ measuresDue < planDue ∧ planDue < evaluationDue := by
  decide

/-! ## Scope (Arts. 2, 13(8), 20(6), 21(10)) -/

/-- Art. 2(3): whether a provision applies to a network and information system; systems handling
    EUCI are excluded except for Art. 13(8). `art13_8` says the provision is Art. 13(8). -/
def appliesToSystem (handlesEUCI art13_8 : Bool) : Bool := !handlesEUCI || art13_8

/-- Art. 13(8): CERT-EU may assist with incidents in EUCI systems only on explicit request of
    the Union entities concerned. -/
def euciAssistance (explicitRequest : Bool) : Bool := explicitRequest

/-- Arts. 20(6) and 21(10): the sharing and reporting obligations do not extend to EUCI nor to
    information marked against further distribution, unless sharing with CERT-EU was explicitly
    allowed. -/
def reportable (euci marked sharingWithCertEuAllowed : Bool) : Bool :=
  !euci && (!marked || sharingWithCertEuAllowed)

/-- Art. 2(3): only Art. 13(8) reaches EUCI systems. -/
theorem euci_only_13_8 (b : Bool) : appliesToSystem true b = b := by cases b <;> rfl

/-- Arts. 20(6), 21(10): EUCI is never reportable, whatever its marking. -/
theorem euci_not_reportable (m a : Bool) : reportable true m a = false := rfl

/-! ## Framework and local cybersecurity officer (Art. 6) -/

/-- Art. 6(1) to (3) and (8): findings on a Union entity's Framework. -/
structure Framework where
  /-- Art. 6(1): date on which the Framework was established. -/
  established : Date
  /-- Art. 6(1): an initial cybersecurity review, such as an audit, was carried out first. -/
  initialReview : Bool
  /-- Art. 6(1), (5): overseen by and under the responsibility of the highest level of
      management. -/
  overseenByHighestManagement : Bool
  /-- Art. 6(2): covers the entire unclassified ICT environment. -/
  coversEntireICT : Bool
  /-- Art. 6(2): based on an all-hazards approach. -/
  allHazards : Bool
  /-- Art. 6(3): internal policies, objectives, priorities, roles and responsibilities. -/
  policies : Bool
  /-- Art. 6(3): mechanisms to measure the effectiveness of the implementation. -/
  effectivenessMechanisms : Bool
  /-- Art. 6(7): mechanisms ensuring an adequate percentage of the ICT budget for
      cybersecurity. -/
  budgetMechanism : Bool
  deriving Repr

/-- Art. 6(1) to (3), (7) and Art. 12(5): the Framework is compliant if established by the
    (possibly extended) deadline `due` with every element present. -/
def Framework.compliant (f : Framework) (due : Date) : Bool :=
  decide (f.established ≤ due) && f.initialReview && f.overseenByHighestManagement &&
    f.coversEntireICT && f.allHazards && f.policies && f.effectivenessMechanisms &&
    f.budgetMechanism

/-- Art. 6(4): latest date of the next review of the Framework after a review (or its
    establishment) on `last`: at least every four years. -/
def nextFrameworkReview (hol : List Date) (last : Date) : Date := periodEndDate hol last (.years 4)

/-- Art. 6(6): delegation of obligations to senior officials leaves the highest level of
    management liable for infringements, whether or not it delegated. -/
def highestManagementLiable (_delegated : Bool) : Bool := true

/-- Art. 6(8): findings on the local cybersecurity officer. -/
structure LocalOfficer where
  /-- Art. 6(8): a local cybersecurity officer or equivalent function is appointed. -/
  appointed : Bool
  /-- Art. 6(8): CERT-EU was notified of the appointment without undue delay. -/
  notifiedToCertEu : Bool
  /-- Art. 6(8): some tasks are delegated to CERT-EU. -/
  tasksDelegatedToCertEu : Bool := false
  /-- Art. 6(8): a service level agreement with CERT-EU covers the delegation. -/
  serviceLevelAgreement : Bool := false
  deriving Repr

/-- Art. 6(8): the officer is appointed and notified; a delegation to CERT-EU needs a service
    level agreement. -/
def LocalOfficer.compliant (o : LocalOfficer) : Bool :=
  o.appointed && o.notifiedToCertEu && (!o.tasksDelegatedToCertEu || o.serviceLevelAgreement)

/-- Art. 6(8): no delegation to CERT-EU without a service level agreement. -/
theorem delegation_needs_sla (o : LocalOfficer) (hd : o.tasksDelegatedToCertEu = true)
    (hs : o.serviceLevelAgreement = false) : o.compliant = false := by
  simp [LocalOfficer.compliant, hd, hs]

/-! ## Maturity assessments (Art. 7) -/

/-- Art. 7(1): latest date of the next maturity assessment after one carried out on `last`: at
    least every two years. -/
def nextMaturityAssessment (hol : List Date) (last : Date) : Date :=
  periodEndDate hol last (.years 2)

/-- Art. 7(1): the next assessment is never due before the second anniversary of the last one. -/
theorem anniversary_le_nextMaturity (hol : List Date) (last : Date) :
    (last.addMonths 24).toDays ≤ (nextMaturityAssessment hol last).toDays := by
  have := lastDay_le_periodEnd hol last (.years 2)
  simpa [nextMaturityAssessment, periodEndDate, Period.lastDay] using this

/-- Art. 7(1): a later assessment never brings the next one forward. -/
theorem nextMaturity_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (hol : List Date) : nextMaturityAssessment hol a ≤ nextMaturityAssessment hol b := by
  show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
  simp only [Date.toDays_ofDays]
  exact periodEnd_mono ha hb h hol _

/-- Art. 7(1): an assessment schedule (dates in order) is compliant if the first is by
    8 July 2025 and each later one is not later than two years after the previous one. -/
def maturityScheduleOk (hol : List Date) : List Date → Bool
  | [] => false
  | d :: ds => decide (d ≤ firstMaturityDue) && chain hol d ds
where
  /-- Helper for Art. 7(1): each assessment within two years of the previous one. -/
  chain (hol : List Date) (prev : Date) : List Date → Bool
    | [] => true
    | d :: ds => decide (d ≤ nextMaturityAssessment hol prev) && chain hol d ds

/-! ## Risk-management measures (Art. 8) -/

/-- Art. 8(2), first subparagraph: the domains (a) to (p). -/
inductive Domain where
  | policy | riskAnalysis | cloud | audit | auditFollowUp | organisation | assets | hrAccess
  | operations | communications | acquisition | sourceCode | supplyChain | incidentHandling
  | continuity | education
  deriving DecidableEq, Repr

/-- Art. 8(2): the qualified domains, point (d) "where appropriate" and point (l) "where
    possible". -/
def Domain.qualified : Domain → Bool
  | .audit => true
  | .sourceCode => true
  | _ => false

/-- Art. 8(2): the sixteen domains in the order of points (a) to (p). -/
def allDomains : List Domain :=
  [.policy, .riskAnalysis, .cloud, .audit, .auditFollowUp, .organisation, .assets, .hrAccess,
   .operations, .communications, .acquisition, .sourceCode, .supplyChain, .incidentHandling,
   .continuity, .education]

/-- Art. 8(2): sixteen domains. -/
theorem allDomains_length : allDomains.length = 16 := rfl

/-- Art. 8(3): the specific measures (a) to (k). -/
inductive Measure where
  | teleworking | zeroTrust | multifactor | cryptography | securedCommunications | malware
  | softwareSupplyChain | trainingProgrammes | staffTraining | interconnectivity | procurement
  deriving DecidableEq, Repr

/-- Art. 8(3): the qualified measures, point (e) "where appropriate" and point (j) "where
    relevant". -/
def Measure.qualified : Measure → Bool
  | .securedCommunications => true
  | .interconnectivity => true
  | _ => false

/-- Art. 8(3): the eleven measures in the order of points (a) to (k). -/
def allMeasures : List Measure :=
  [.teleworking, .zeroTrust, .multifactor, .cryptography, .securedCommunications, .malware,
   .softwareSupplyChain, .trainingProgrammes, .staffTraining, .interconnectivity, .procurement]

/-- Art. 8(3): eleven measures. -/
theorem allMeasures_length : allMeasures.length = 11 := rfl

/-- Art. 8(1) to (3): the measures taken by `taken` (possibly extended under Art. 12(5) to
    `due`) address every domain and take every measure, a qualified one only where `applicable`
    says it is appropriate, possible or relevant. -/
def measuresCompliant (taken due : Date) (addressed : Domain → Bool) (applicableD : Domain → Bool)
    (adopted : Measure → Bool) (applicableM : Measure → Bool) : Bool :=
  decide (taken ≤ due) &&
    allDomains.all (fun d => addressed d || (d.qualified && !applicableD d)) &&
    allMeasures.all (fun m => adopted m || (m.qualified && !applicableM m))

/-! ## Cybersecurity plan (Art. 9) -/

/-- Art. 9: findings on a cybersecurity plan. -/
structure Plan where
  /-- Art. 9(1): date of the maturity assessment the plan follows. -/
  maturityAssessed : Date
  /-- Art. 9(1): date of approval by the highest level of management. -/
  approved : Date
  /-- Art. 9(1): includes at least the Art. 8 measures. -/
  includesMeasures : Bool
  /-- Art. 9(2): includes the cyber crisis management plan for major incidents. -/
  includesCrisisPlan : Bool
  /-- Art. 9(3): submitted to the IICB. -/
  submittedToIICB : Bool
  deriving Repr

/-- Art. 9(1) to (3): approved after the maturity assessment and by 8 January 2026, with the
    required content, and submitted to the IICB. Art. 12(5) does not allow an extension. -/
def Plan.compliant (p : Plan) : Bool :=
  decide (p.maturityAssessed ≤ p.approved) && decide (p.approved ≤ planDue) &&
    p.includesMeasures && p.includesCrisisPlan && p.submittedToIICB

/-- Art. 9(1): latest date for revising the plan revised on `last`: every two years. -/
def nextPlanRevision (hol : List Date) (last : Date) : Date := periodEndDate hol last (.years 2)

/-! ## Deadline extensions (Art. 12(5)) -/

/-- The obligations with a fixed first deadline: Arts. 6(1), 7(1), 8(1), 9(1). -/
inductive Obligation where
  | framework | maturity | measures | plan
  deriving DecidableEq, Repr

/-- Arts. 6(1), 7(1), 8(1), 9(1): the deadline set by the Regulation. -/
def Obligation.baseDeadline : Obligation → Date
  | .framework => frameworkDue
  | .maturity => firstMaturityDue
  | .measures => measuresDue
  | .plan => planDue

/-- Art. 12(5): the IICB may extend only the deadlines of Arts. 6(1) and 8(1). -/
def Obligation.extendable : Obligation → Bool
  | .framework => true
  | .measures => true
  | _ => false

/-- Art. 12(5): applicable deadline, given the date of an extension authorised by the IICB in a
    duly substantiated case, if any. -/
def deadline (o : Obligation) (extension : Option Date) : Date :=
  match extension with
  | some d => if o.extendable && decide (o.baseDeadline < d) then d else o.baseDeadline
  | none => o.baseDeadline

/-- Art. 12(5): an extension never brings a deadline forward. -/
theorem base_le_deadline (o : Obligation) (e : Option Date) : o.baseDeadline ≤ deadline o e := by
  unfold deadline
  cases e with
  | none => show o.baseDeadline.toDays ≤ o.baseDeadline.toDays; omega
  | some d =>
    simp only
    split
    · rename_i h
      simp only [Bool.and_eq_true, decide_eq_true_eq] at h
      have h2 : o.baseDeadline.toDays < d.toDays := h.2
      show o.baseDeadline.toDays ≤ d.toDays; omega
    · show o.baseDeadline.toDays ≤ o.baseDeadline.toDays; omega

/-- Art. 12(5): the deadlines of Arts. 7(1) and 9(1) cannot be extended. -/
theorem not_extendable (o : Obligation) (ho : o.extendable = false) (e : Option Date) :
    deadline o e = o.baseDeadline := by
  cases e <;> simp [deadline, ho]

/-! ## Interinstitutional Cybersecurity Board (Arts. 10 to 12, 15(1)) -/

/-- Art. 10(3)(a): the Union entities that each designate one representative, points (i) to
    (xv). -/
inductive Designator where
  | parliament | europeanCouncil | council | commission | courtOfJustice | ecb
  | courtOfAuditors | eeas | eesc | committeeOfRegions | eib | competenceCentre | enisa | edps
  | euspa
  deriving DecidableEq, Repr

/-- Art. 10(3)(a): the fifteen designating entities in the order of points (i) to (xv). -/
def designators : List Designator :=
  [.parliament, .europeanCouncil, .council, .commission, .courtOfJustice, .ecb, .courtOfAuditors,
   .eeas, .eesc, .committeeOfRegions, .eib, .competenceCentre, .enisa, .edps, .euspa]

/-- Art. 10(3)(b): representatives designated by the EU Agencies Network. -/
def euanSeats : Nat := 3

/-- Art. 10(3): number of members of the IICB. -/
def memberCount : Nat := designators.length + euanSeats

/-- Art. 10(3): eighteen members. -/
theorem memberCount_eq : memberCount = 18 := rfl

/-- Art. 10(4), (5): persons attending IICB meetings. -/
inductive Participant where
  /-- Art. 10(3): a member. -/
  | member
  /-- Art. 10(4): another representative invited by the Chair. -/
  | invited
  /-- Art. 10(5): the Head of CERT-EU or the Chair of the Cooperation Group, the CSIRTs
      network or EU-CyCLONe. -/
  | observer
  deriving DecidableEq, Repr

/-- Art. 10(4), (5), (9): only members vote. -/
def Participant.votes : Participant → Bool
  | .member => true
  | _ => false

/-- Art. 10(9): a vote of the IICB; abstentions are not counted. -/
structure Vote where
  /-- Votes in favour. -/
  yes : Nat
  /-- Votes against. -/
  no : Nat
  /-- Art. 10(9): the Chair's deciding vote, if cast. -/
  chairCasting : Option Bool := none
  deriving Repr

/-- Art. 10(9): no more votes than voting members. -/
def Vote.valid (v : Vote) (voters : Nat) : Bool := decide (v.yes + v.no ≤ voters)

/-- Art. 10(9): simple majority; in a tied vote the Chair may cast a deciding vote. -/
def adopted (v : Vote) : Bool :=
  decide (v.no < v.yes) || (decide (v.yes = v.no) && decide (0 < v.yes) && v.chairCasting == some true)

/-- Art. 10(9): the Chair's vote matters only in a tie. -/
theorem chair_only_on_tie (v : Vote) (c : Option Bool) (h : v.yes ≠ v.no) :
    adopted { v with chairCasting := c } = adopted v := by
  simp [adopted, h]

/-- Art. 10(9): an additional vote in favour never defeats an adopted decision. -/
theorem adopted_more_yes (v : Vote) (h : adopted v = true) :
    adopted { v with yes := v.yes + 1 } = true := by
  unfold adopted at *
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at *
  left
  rcases h with h | ⟨⟨h1, _⟩, _⟩ <;> omega

/-- Art. 10(10): under the simplified written procedure a decision is approved unless a member
    objects within the timeframe set by the Chair. -/
def writtenProcedureApproved (objections : Nat) : Bool := objections == 0

/-- Art. 10(8): at least three meetings a year. -/
def meetingsSufficient (meetings : Nat) : Bool := decide (3 ≤ meetings)

/-- Art. 10(7): end of the Chair's three-year term starting on `start`. -/
def chairTermEnd (start : Date) : Date := start.addMonths 36

/-- Art. 11(c): latest date of the next assessment of the multiannual strategy, at least every
    five years. -/
def nextStrategyAssessment (hol : List Date) (last : Date) : Date :=
  periodEndDate hol last (.years 5)

/-- Art. 12(1): the Union entity concerned by a compliance measure. -/
inductive UnionEntity where
  /-- Directly represented on the IICB under Art. 10(3)(a). -/
  | represented (d : Designator)
  /-- Any other Union entity (represented, if at all, through the EUAN). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 12(1): members voting on compliance measures concerning `e`; a directly represented
    entity has no vote. -/
def complianceVoters : UnionEntity → Nat
  | .represented _ => memberCount - 1
  | .other => memberCount

/-- Art. 15(1): approval of the appointment of the Head of CERT-EU by two thirds of the IICB
    members. -/
def headApproved (yes : Nat) : Bool := decide (2 * memberCount ≤ 3 * yes)

/-- Art. 15(1): twelve votes are needed. -/
theorem headApproved_iff (yes : Nat) : headApproved yes = true ↔ 12 ≤ yes := by
  unfold headApproved
  rw [memberCount_eq]
  simp only [decide_eq_true_eq]
  constructor <;> intro h <;> omega

/-- Art. 15(1) and Art. 10(9): a two-thirds approval of the members, with no more votes than
    members, is also a simple majority. -/
theorem headApproved_adopted (v : Vote) (hv : v.valid memberCount = true)
    (h : headApproved v.yes = true) : adopted v = true := by
  rw [headApproved_iff] at h
  have hv' : v.yes + v.no ≤ memberCount := of_decide_eq_true hv
  rw [memberCount_eq] at hv'
  have hlt : v.no < v.yes := by omega
  simp [adopted, hlt]

/-- Art. 12(2), first subparagraph: compliance measures (a) to (g). -/
inductive ComplianceMeasure where
  | reasonedOpinion | guidelines | warning | reasonedNotification | audit | courtOfAuditors
  | suspensionOfDataFlows
  deriving DecidableEq, Repr

/-- Art. 12(2): a measure is available after the entity could present its observations; a
    reasoned notification (d) needs a warning (c) whose shortcomings were not sufficiently
    addressed in time. -/
def measureAvailable (m : ComplianceMeasure) (observationsHeard warningUnaddressed : Bool) :
    Bool :=
  observationsHeard && (m != .reasonedNotification || warningUnaddressed)

/-- Art. 12(2)(d): no reasoned notification without an unaddressed warning. -/
theorem notification_needs_warning (o : Bool) :
    measureAvailable .reasonedNotification o false = false := by cases o <;> rfl

/-! ## CERT-EU services and funding (Arts. 13, 14, 16) -/

/-- Art. 13(3)(b) and 13(6): CERT-EU services. -/
inductive Service where
  /-- Art. 13(3)(b): baseline services of the service catalogue. -/
  | baseline
  /-- Art. 13(6)(a): ICT security support on a service level agreement. -/
  | ictSupport
  /-- Art. 13(6)(b): support for operations or projects other than protecting the ICT
      environment. -/
  | projects
  /-- Art. 13(6)(c): proactive scanning for vulnerabilities upon request. -/
  | scanning
  /-- Art. 13(6)(d): services to organisations other than Union entities. -/
  | external
  deriving DecidableEq, Repr

/-- Art. 13(6): chargeable services are those not in the service catalogue. -/
def Service.chargeable : Service → Bool
  | .baseline => false
  | _ => true

/-- Art. 13(6)(b), (d): prior approval of the IICB required. -/
def Service.needsIICBApproval : Service → Bool
  | .projects => true
  | .external => true
  | _ => false

/-- Art. 16(3) to (5): how a service is funded. -/
inductive Funding where
  /-- Art. 16(3): distinct budget line of the Commission budget. -/
  | commissionBudgetLine
  /-- Art. 16(4): annual financial contribution under a service level agreement. -/
  | annualContribution
  /-- Art. 16(5): costs recovered from the receiving Union entity. -/
  | costRecovery
  deriving DecidableEq, Repr

/-- Art. 16(3) to (5): funding of service `s` to an entity, `adminHeading` saying whether it is
    financed from the heading of the multiannual financial framework for European public
    administration. -/
def funding (adminHeading : Bool) (s : Service) : Funding :=
  if s.chargeable then .costRecovery
  else if adminHeading then .commissionBudgetLine else .annualContribution

/-- Art. 16(5): chargeable services are always paid by the recipient. -/
theorem chargeable_recovered (a : Bool) (s : Service) (h : s.chargeable = true) :
    funding a s = .costRecovery := by simp [funding, h]

/-- Art. 14(1): instruments issued by CERT-EU. -/
inductive Instrument where
  /-- Art. 14(1)(a): call for action, issued by CERT-EU itself. -/
  | callForAction
  /-- Art. 14(1)(b): guidelines to all or a subset of Union entities, adopted by the IICB. -/
  | guidelines
  /-- Art. 14(1)(c): recommendations to individual Union entities, adopted by the IICB. -/
  | recommendation
  deriving DecidableEq, Repr

/-- Art. 14(1) and Art. 11(l): whether the IICB must adopt the instrument on CERT-EU's
    proposal. -/
def Instrument.adoptedByIICB : Instrument → Bool
  | .callForAction => false
  | _ => true

/-! ## Incidents and information sharing (Arts. 3(8), 17, 18, 20, 21, 22, 23) -/

/-- Arts. 3(8) and 21(1): findings on an incident. -/
structure IncidentFacts where
  /-- Art. 21(1)(a): has caused or can cause severe operational disruption or financial loss to
      the Union entity. -/
  severeDisruptionOrLoss : Bool
  /-- Art. 21(1)(b): has affected or can affect others by considerable damage. -/
  considerableDamageToOthers : Bool
  /-- Art. 3(8): exceeds the Union entity's capacity to respond. -/
  exceedsEntityCapacity : Bool := false
  /-- Art. 3(8): exceeds CERT-EU's capacity to respond. -/
  exceedsCertEuCapacity : Bool := false
  /-- Art. 3(8): number of Union entities significantly impacted. -/
  entitiesSignificantlyImpacted : Nat := 1
  deriving Repr

/-- Art. 21(1): significant incident. -/
def IncidentFacts.significant (f : IncidentFacts) : Bool :=
  f.severeDisruptionOrLoss || f.considerableDamageToOthers

/-- Art. 3(8): major incident. -/
def IncidentFacts.major (f : IncidentFacts) : Bool :=
  (f.exceedsEntityCapacity && f.exceedsCertEuCapacity) || decide (2 ≤ f.entitiesSignificantlyImpacted)

/-- Art. 3(8): exceeding the entity's capacity alone is not enough. -/
theorem entity_capacity_alone (f : IncidentFacts) (h1 : f.exceedsCertEuCapacity = false)
    (h2 : f.entitiesSignificantlyImpacted ≤ 1) : f.major = false := by
  simp [IncidentFacts.major, h1]; omega

/-- Art. 3(8) and 21(1): the definitions are independent; an incident with an impact on two
    entities is major even when the Art. 21(1) findings are negative. -/
theorem major_not_significant :
    ∃ f : IncidentFacts, f.major = true ∧ f.significant = false :=
  ⟨{ severeDisruptionOrLoss := false, considerableDamageToOthers := false,
     entitiesSignificantlyImpacted := 2 }, rfl, rfl⟩

/-- Art. 21(2)(a): early warning to CERT-EU, first minute after 24 hours from awareness at
    minute `awareAt`. -/
def earlyWarningDeadline (awareAt : Nat) : Nat := hourPeriodEnd 24 awareAt

/-- Art. 21(2)(b): incident notification to CERT-EU, within 72 hours of awareness. -/
def notificationDeadline (awareAt : Nat) : Nat := hourPeriodEnd 72 awareAt

/-- Art. 21(3): information of the relevant Member State counterparts, within 24 hours of
    awareness. -/
def memberStateDeadline (awareAt : Nat) : Nat := hourPeriodEnd 24 awareAt

/-- Art. 21(2)(d): final report not later than one month after the submission of the incident
    notification at minute `notifiedAt`; Art. 21(2)(e): also the time of the progress report
    for an ongoing incident. -/
def finalReportDeadline (hol : List Date) (notifiedAt : Nat) : Nat :=
  NIS2.finalReportDeadline hol notifiedAt

/-- Art. 21(2)(e): final report within one month of the handling of an ongoing incident,
    completed at minute `handledAt`. -/
def finalReportDeadlineOngoing (hol : List Date) (handledAt : Nat) : Nat :=
  NIS2.finalReportDeadlineOngoing hol handledAt

/-- Art. 21(2)(a), (b) and NIS2 Art. 23(4)(a), (b): the same 24- and 72-hour periods as for an
    essential or important entity outside trust services. -/
theorem same_periods_as_nis2 (t : Nat) :
    earlyWarningDeadline t = NIS2.earlyWarningDeadline ⟨t, false⟩ ∧
    notificationDeadline t = NIS2.notificationDeadline ⟨t, false⟩ := by
  simp [earlyWarningDeadline, notificationDeadline, NIS2.earlyWarningDeadline,
    NIS2.notificationDeadline]

/-- Art. 21(2)(a), (b): the early warning is due 48 hours before the notification. -/
theorem notification_gap (t : Nat) : notificationDeadline t = earlyWarningDeadline t + 48 * 60 := by
  simp [notificationDeadline, earlyWarningDeadline, hourPeriodEnd]; omega

/-- Art. 21(2)(a) and 21(3): CERT-EU and the Member State counterparts are informed within the
    same period. -/
theorem memberState_eq_earlyWarning (t : Nat) : memberStateDeadline t = earlyWarningDeadline t :=
  rfl

/-- Art. 21(2)(a): the early warning period is at least 24 and at most 25 hours of clock time
    (Regulation 1182/71 Art. 3(1): the hour of awareness does not count). -/
theorem earlyWarning_bounds (t : Nat) :
    t + 24 * 60 < earlyWarningDeadline t ∧ earlyWarningDeadline t ≤ t + 25 * 60 := by
  unfold earlyWarningDeadline hourPeriodEnd; omega

/-- Art. 21(2)(d): the final report is due after the notification, and a later notification
    never brings it forward. -/
theorem finalReport_after (hol : List Date) (n : Nat) : n < finalReportDeadline hol n :=
  NIS2.finalReport_after hol n

/-- Art. 21(2)(d): helper monotonicity of the final report deadline. -/
theorem finalReport_mono (hol : List Date) {n₁ n₂ : Nat} (h : n₁ ≤ n₂) :
    finalReportDeadline hol n₁ ≤ finalReportDeadline hol n₂ :=
  NIS2.finalReport_mono hol h

/-- Art. 21(2): the submissions of a Union entity for one significant incident (minutes). -/
structure Reports where
  /-- Minute at which the entity became aware of the significant incident. -/
  awareAt : Nat
  /-- Art. 21(2)(a): early warning. -/
  earlyWarningAt : Option Nat
  /-- Art. 21(2)(b): incident notification. -/
  notificationAt : Option Nat
  /-- Art. 21(2)(d), (e): final report. -/
  finalAt : Option Nat
  /-- Art. 21(2)(e): the incident was ongoing when the final report was due. -/
  ongoing : Bool := false
  /-- Art. 21(2)(e): progress report. -/
  progressAt : Option Nat := none
  /-- Art. 21(2)(e): minute at which the handling of the incident ended. -/
  handledAt : Option Nat := none
  deriving Repr

/-- Art. 21(2)(a), (b), (d), (e): every report was submitted in time. -/
def Reports.timely (hol : List Date) (r : Reports) : Bool :=
  match r.earlyWarningAt, r.notificationAt, r.finalAt with
  | some e, some n, some f =>
    NIS2.inTime (earlyWarningDeadline r.awareAt) e &&
      NIS2.inTime (notificationDeadline r.awareAt) n &&
      (if r.ongoing then
        match r.progressAt, r.handledAt with
        | some p, some h =>
          NIS2.inTime (finalReportDeadline hol n) p &&
            NIS2.inTime (finalReportDeadlineOngoing hol h) f
        | _, _ => false
      else NIS2.inTime (finalReportDeadline hol n) f)
  | _, _, _ => false

/-- Art. 21(8): latest date of CERT-EU's next summary report after one submitted on `last`,
    every three months. -/
def nextSummaryReport (hol : List Date) (last : Date) : Date := periodEndDate hol last (.months 3)

/-- Art. 17(3): findings on a disclosure of the identity of the Union entity affected. -/
structure IdentityDisclosure where
  /-- Art. 17(3)(a): the entity consents. -/
  consent : Bool
  /-- Art. 17(3)(c): the entity has already made public that it was affected. -/
  alreadyPublic : Bool
  /-- Art. 17(3)(b): disclosure would increase the probability that incidents elsewhere are
      avoided or mitigated. -/
  helpsAvoidIncidents : Bool := false
  /-- Art. 17(3), second subparagraph: endorsed by the Head of CERT-EU. -/
  endorsedByHead : Bool := false
  /-- Art. 17(3), second subparagraph: prior written explanation with a request for consent
      within a set timeframe. -/
  explainedInWriting : Bool := false
  /-- Art. 17(3), second subparagraph: the entity was informed before disclosure. -/
  informedBefore : Bool := false
  deriving Repr

/-- Art. 17(3): CERT-EU may reveal the identity of the target to Member State counterparts. -/
def IdentityDisclosure.toMemberStates (x : IdentityDisclosure) : Bool :=
  x.consent || x.alreadyPublic ||
    (x.helpsAvoidIncidents && x.endorsedByHead && x.explainedInWriting && x.informedBefore)

/-- Art. 20(3): CERT-EU may reveal the identity of the affected entity to other Union entities
    only with its consent. -/
def IdentityDisclosure.toUnionEntities (x : IdentityDisclosure) : Bool := x.consent

/-- Art. 18(3): information on a specific incident to other counterparts or partners only with
    the consent of the entity affected and a non-disclosure arrangement. -/
def shareWithOtherCounterparts (consent nonDisclosure : Bool) : Bool := consent && nonDisclosure

/-- Arts. 17(3) and 20(3): whatever may go to other Union entities may go to Member State
    counterparts. -/
theorem unionEntities_stricter (x : IdentityDisclosure) (h : x.toUnionEntities = true) :
    x.toMemberStates = true := by
  simp [IdentityDisclosure.toUnionEntities] at h
  simp [IdentityDisclosure.toMemberStates, h]

/-- Art. 17(3)(b): disclosure without consent under point (b) needs the endorsement of the Head
    of CERT-EU. -/
theorem pointB_needs_head (x : IdentityDisclosure) (hc : x.consent = false)
    (hp : x.alreadyPublic = false) (he : x.endorsedByHead = false) : x.toMemberStates = false := by
  simp [IdentityDisclosure.toMemberStates, hc, hp, he]

/-- Art. 22(5): CERT-EU may call on experts on a Member State's specific request, with the
    approval of the Union entities concerned, for a major incident with an impact in that
    Member State or a large-scale cybersecurity incident. -/
def mayCallExperts (memberStateRequest entitiesApprove majorImpactThere largeScale : Bool) : Bool :=
  memberStateRequest && entitiesApprove && (majorImpactThere || largeScale)

/-- Art. 23(1): elements (a) to (e) of the IICB cyber crisis management plan. -/
inductive CrisisElement where
  | coordination | procedures | taxonomy | exercises | secureChannels
  deriving DecidableEq, Repr

/-- Art. 23(1): the plan contains at least every element. -/
def crisisPlanComplete (has : CrisisElement → Bool) : Bool :=
  [CrisisElement.coordination, .procedures, .taxonomy, .exercises, .secureChannels].all has

/-- Art. 23(4): latest date of the next annual update of an entity's list of experts. -/
def nextExpertList (hol : List Date) (last : Date) : Date := periodEndDate hol last (.years 1)

end EuLaw.Digital.InstitutionsCybersecurity
