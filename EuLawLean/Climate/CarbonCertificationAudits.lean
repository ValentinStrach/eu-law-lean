import EuLawLean.Time.Reg1182_71
import Init.Data.Nat.Sqrt.Lemmas

/-!
# Commission Implementing Regulation (EU) 2025/2358: carbon certification schemes and audits

English OJ L, 21 November 2025, CELLAR 32025R2358, checked 12 December 2026;
no later consolidation. <https://eur-lex.europa.eu/eli/reg_impl/2025/2358/oj/eng>.
Regulation 2024/3012, Arts. 8-10 and 13, supplies the framework, methodology and recognition
requirements: <https://eur-lex.europa.eu/eli/reg/2024/3012/oj/eng>. Delegated Regulation
2026/285 on permanent removals took effect on 7 May 2026; Delegated Regulation 2026/2617
on three farming methodologies was published on 27 November 2026 and takes effect on
17 December 2026. <https://eur-lex.europa.eu/eli/reg_del/2026/285/oj/eng>
<https://eur-lex.europa.eu/eli/reg_del/2026/2617/oj/eng>.

This module covers admission after changing scheme, classification and consequences of findings,
appointment, the initial audit, and the sampled group-audit route for carbon farming.
Professional risk, assurance and systemic findings are inputs. Sampling and desk reviews
follow the Commission FAQ on 2025/2358, sections on the audit process and group auditing:
<https://climate.ec.europa.eu/document/download/014020ee-4ce1-42d4-9de9-e886adf0b04d_en>.
The substantive carbon calculations, methodology-specific audit frequency, internal governance,
registry transactions, and Commission recognition decisions are outside the calculation.
Dates are valid civil dates; time allowances use the applicable holiday calendar.
-/

namespace EuLaw.Climate.CarbonCertificationAudits

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Art. 18. The twentieth day after the OJ publication of 21 November 2025. -/
def entryIntoForce : Date := (Date.mk 2025 11 21).addDays 20

/-- Art. 6(2)-(5). A case can involve several independent findings. -/
inductive Severity where
  | minor | major | critical
  deriving DecidableEq, Repr

/-- Art. 6(3)-(5). The named cases are minima. The general categories allow legally
    classified findings beyond the listed examples. -/
inductive Finding where
  | criticalBreach | qualityAndMethodologyBreach | deliberatelyMisdescribed | falsifiedGHGData
  | majorBreach | undeclaredOtherScheme | withheldRelevantInformation
  | incorrectDocumentation (affectedClaims sampleClaims : Nat)
  | isolatedLimitedLapseWithoutSystemicFailure
  deriving Repr

/-- Art. 6(4)(a). A representative sample with incorrect documentation in *more than*
    10% of its claims establishes the named major example. At or below the threshold,
    this statistic alone does not classify the case as minor or clear it of other findings. -/
def Finding.severity : Finding → Option Severity
  | .criticalBreach | .qualityAndMethodologyBreach | .deliberatelyMisdescribed | .falsifiedGHGData =>
    some .critical
  | .majorBreach | .undeclaredOtherScheme | .withheldRelevantInformation => some .major
  | .incorrectDocumentation errors size =>
    if errors ≤ size && size < errors * 10 then some .major else none
  | .isolatedLimitedLapseWithoutSystemicFailure => some .minor

/-- Arts. 6 and 7. A minor finding cannot displace the statutory consequence of a more
    serious one. An empty result only means that these findings establish no classification. -/
def mostSevere (findings : List Finding) : Option Severity :=
  let grades := findings.filterMap Finding.severity
  if grades.contains .critical then some .critical else if grades.contains .major then some .major
  else if grades.contains .minor then some .minor else none

/-- Art. 7(2)-(7). Critical and major findings both bar issuance on application; only
    critical refusal invokes the scheme's fixed waiting period for reapplication. -/
inductive InitialAction where
  | noFinding | requireMinorRemediation | refuse | refuseWithWaitingPeriod
  deriving DecidableEq, Repr

/-- Art. 7(2),(3),(5),(7). A minor finding requires action even at initial certification. -/
def initialAction (findings : List Finding) : InitialAction :=
  match mostSevere findings with
  | none => .noFinding
  | some .minor => .requireMinorRemediation
  | some .major => .refuse
  | some .critical => .refuseWithWaitingPeriod

/-- Art. 7(3). The scheme fixes the waiting period according to the activity.
    Supply its first permissible reapplication date; no uniform EU period is specified. -/
def criticalReapplication (permittedFrom applied : Date) : Bool := decide (permittedFrom ≤ applied)

/-- Art. 7(6)-(7). The 90 days for a major finding and the outer 12-month limit for
    a scheme's minor-finding period both run from notification. -/
def majorDeadline (holidays : List Date) (notified : Date) : Date :=
  periodEndDate holidays notified (.days 90)

/-- Art. 7(7). The scheme must actually set a remediation deadline within the ceiling. -/
def minorDeadlineValid (holidays : List Date) (notified chosen : Date) : Bool :=
  decide (notified ≤ chosen) && decide (chosen ≤ periodEndDate holidays notified (.months 12))

/-- Art. 7(4),(6),(7). An existing certificate can be affected by a re-certification or
    monitoring audit, or by internal monitoring or the complaints process. A timely remedy
    only removes this ground for withdrawal; the result does not itself reissue a certificate.
    Withdrawal permanently cancels the certificate (Art. 2(c)); a critical finding also
    prohibits further issuance of certified units under it (Art. 7(4)). -/
inductive FollowUp where
  | noFinding | requireMinorRemediation | suspended | timelyRemedy | withdrawn
  deriving DecidableEq, Repr

/-- Art. 7(6). The finding immediately suspends; withdrawal for lateness depends on
    notification. Decisions are evaluated at end of day. A late correction cannot cure an
    already expired deadline. `remedied` is the established date of implementing the action. -/
def majorFollowUp (holidays : List Date) (found : Date) (notified remedied : Option Date)
    (asOf : Date) : FollowUp :=
  if asOf < found then .noFinding else
    let effectiveNotice := notified.filter fun d => found ≤ d && d ≤ asOf
    let due := effectiveNotice.map (majorDeadline holidays)
    if remedied.any (fun d => found ≤ d && d ≤ asOf && due.all (fun last => d ≤ last)) then .timelyRemedy
    else if due.any (fun last => last < asOf) then .withdrawn else .suspended

/-- Art. 7(4),(6),(7). Withdrawal for a critical finding is immediate and bars further
    issuance. The 90-day procedure applies only to major findings. -/
def existingAction (holidays : List Date) (found : Date) (notified remedied : Option Date)
    (asOf : Date) (findings : List Finding) : FollowUp :=
  if asOf < found then .noFinding else
    match mostSevere findings with
    | none => .noFinding
    | some .minor => .requireMinorRemediation
    | some .major => majorFollowUp holidays found notified remedied asOf
    | some .critical => .withdrawn

/-- Art. 8(1)(a)-(c). The scheme checks the applicant's declaration of current/past
    participation (including its predecessor and the five-year lookback), the last two
    re-certification audit reports where they exist and applicable detailed findings,
    suspension/withdrawal decisions during the last five years, and the early-exit declaration.
    The two-report requirement itself has no five-year limit. -/
structure Disclosure where
  participationAndPredecessor : Bool
  lastTwoReportsAndFindings : Bool
  fiveYearSanctionDecisions : Bool
  exitBeforeFirstRecertification : Bool

/-- Art. 8(2)(a). All items of the required disclosure must be supplied. -/
def Disclosure.complete (d : Disclosure) : Bool :=
  d.participationAndPredecessor && d.lastTwoReportsAndFindings && d.fiveYearSanctionDecisions &&
    d.exitBeforeFirstRecertification

/-- Art. 8(2)(b)-(c). Facts about the operator, group or predecessor at each other scheme. -/
structure PriorScheme where
  failedCertificationAudit : Option Date
  ceasedAndPreventedReapplication : Bool
  exitedBeforeFirstRecertification : Bool
  unavoidableOrNecessaryReasonProved : Bool
  exitCausedByCriticalMajorOrNeglect : Bool

/-- Art. 8(3). An exactly three-year-old failure still bars admission unless cessation
    prevented reapplication. This is the age of a past event, not a time allowed for an act.
    `application` is the date of the new application and recorded failures precede it. -/
def PriorScheme.failedAuditBars (p : PriorScheme) (application : Date) : Bool :=
  p.failedCertificationAudit.any fun d =>
    decide (application ≤ d.addMonths 36) && !p.ceasedAndPreventedReapplication

/-- Art. 8(4). The elapsed-time and cessation exceptions do not excuse an early exit.
    Necessity must be proved and the stated disqualifying causes absent. -/
def PriorScheme.exitBars (p : PriorScheme) : Bool :=
  p.exitedBeforeFirstRecertification &&
    (!p.unavoidableOrNecessaryReasonProved || p.exitCausedByCriticalMajorOrNeglect)

/-- Art. 8(2)-(4). The exception from the failed-audit exclusion requires a focused audit
    on the earlier shortcomings. This decision admits only to the audit process. -/
inductive Admission where
  | exclude | audit | auditEarlierShortcomings
  deriving DecidableEq, Repr

/-- Art. 8(1)-(4). Evaluate all previous schemes. A favourable exception at one cannot
    dispose of another independent exclusion, including non-disclosure. -/
def admission (application : Date) (d : Disclosure) (history : List PriorScheme) : Admission :=
  if !d.complete || history.any (fun p => p.failedAuditBars application || p.exitBars) then .exclude
  else if history.any (fun p => p.failedCertificationAudit.isSome) then .auditEarlierShortcomings else .audit

/-- Art. 10(1)-(2), (5). Initial, later, and monitoring audits serve different purposes.
    Certification and the *first* re-certification may coincide on an operator request. -/
inductive AuditKind where
  | initial | recertification | monitoring
  deriving DecidableEq, Repr

/-- Art. 10(2). Combining audits is permitted only for this pair and on request. -/
def mayCombineWithInitial (other : AuditKind) (firstRecertification requested : Bool) : Bool :=
  other == .recertification && firstRecertification && requested

/-- Art. 10(5)(c), also Art. 5(6). The floor for operator evidence runs from the end of
    monitoring. This calendar anniversary measures retention, not a time limit to file.
    The operator must observe any longer national retention period. -/
def operatorRetentionThrough (monitoringEnd : Date) (national : Option Date) : Date :=
  let floor := monitoringEnd.addMonths 60
  match national with
  | some d => if floor < d then d else floor
  | none => floor

/-- Art. 10(1),(2),(5). Initial admission of an individual operator: appointed listed body,
    successful on-site audit providing at least reasonable assurance of internal processes,
    validated by the technical reviewer. All four operator controls are required. -/
structure InitialAudit where
  listedBody : Bool
  passedOnSite : Bool
  reasonableAssurance : Bool
  reviewerValidated : Bool
  documentManagement : Bool
  auditableEvidenceSystem : Bool
  evidenceRetentionCompliant : Bool
  responsibleForAuditInformation : Bool

/-- Arts. 7, 8 and 10. Normal individual entry point, on a complete applicable methodology
    and audit process. An Art. 8(3) focused audit and any Art. 7(7) requirements remain real
    conditions. A minor finding alone does not receive a major or critical refusal. -/
def initialParticipation (asOf : Date) (audit : InitialAudit) (a : Admission)
    (focusedAuditDone : Bool) (findings : List Finding) : Bool :=
  decide (entryIntoForce ≤ asOf) && a != .exclude &&
    (a != .auditEarlierShortcomings || focusedAuditDone) && audit.listedBody && audit.passedOnSite &&
    audit.reasonableAssurance && audit.reviewerValidated && audit.documentManagement &&
    audit.auditableEvidenceSystem && audit.evidenceRetentionCompliant && audit.responsibleForAuditInformation &&
    (match initialAction findings with | .refuse | .refuseWithWaitingPeriod => false | _ => true)

/-- Art. 11(1)-(3). Actual delivery before the audit; for re-certification, relevant
    quantification, liability and sustainability data; for monitoring, storage and reversals. -/
structure AuditDocuments where
  activityPlanInAdvance : Bool
  monitoringPlanInAdvance : Bool
  monitoringReportInAdvance : Bool
  netBenefitCalculation : Bool
  relevantLiabilityAndSustainability : Bool
  storedCarbonAndAnyReversals : Bool

/-- Art. 11(1)-(3). Separate branches prevent the operator using an initial plan in
    place of the required monitoring report. -/
def AuditDocuments.sufficient (d : AuditDocuments) : AuditKind → Bool
  | .initial => d.activityPlanInAdvance && d.monitoringPlanInAdvance
  | .recertification => d.monitoringReportInAdvance && d.netBenefitCalculation && d.relevantLiabilityAndSustainability
  | .monitoring => d.monitoringReportInAdvance && d.storedCarbonAndAnyReversals

/-- Art. 11(4). Reports and certificates must be made accessible on request to the
    Commission and to national authorities responsible for supervising the bodies. -/
inductive Requester where
  | commission | nationalSupervisor | other
  deriving DecidableEq, Repr

/-- Art. 11(4). A different requester's rights under other law are outside this duty. -/
def mustProvideAccess (who : Requester) (requested : Bool) : Bool := requested && who != .other

/-- Art. 13(1)-(4). The national recognition route exempts only paragraphs 2-4.
    Standards compliance, scope and competence are assessed inputs. Previous accreditation
    under 2022/996 (farming) or 2018/2067 (permanent removals/products) must be taken into
    account where relevant; it does not automatically confer the required accreditation. -/
structure Body where
  recognisedByNationalAuthorityForScope : Bool
  nationallyAccreditedForSchemeScopeISO17065 : Bool
  verifiesInternallyOrUnderDirectControl : Bool
  verificationStandards17029And14065 : Bool
  outsideResourcesQualified : Bool
  priorRelevantAccreditationConsidered : Bool
  teamAppointedUnderStandardsAndCompetent : Bool
  singleAuditor : Bool
  soleAuditorCanLead : Bool
  independentJudgementByRotationOrOtherBestPractice : Bool
  frameworkCompetenceIndependenceAndPublicInterest : Bool

/-- Art. 13(5) and Art. 14(1). Record conflicts beyond consultancy as well as consultancy
    with this operator in the past three years. Proven equivalent life-cycle assessment
    capacity can replace two years of experience. -/
structure Auditor where
  independentOfActivity : Bool
  freeOfOtherConflicts : Bool
  consultancyWithOperatorInLastThreeYears : Bool
  lifeCycleExperienceMonths : Nat
  equivalentCapacityProved : Bool
  adequateKnowledgeExperienceSkillsAndCapacity : Bool
  methodologyGHGAuditExperience : Bool
  relevantSectorExperience : Bool
  soilScienceKnowledge : Bool
  groupAuditExperience : Bool
  trainedBeforeAudit : Bool

/-- Art. 13(1)-(6), Art. 14(1) and Reg. 2024/3012 Art. 10. The rules applying regardless
    of route include auditor independence, competence and training. `soilCarbon` means the
    engagement verifies soil organic carbon levels. -/
def teamEligible (b : Body) (a : Auditor) (soilCarbon groupAudit : Bool) : Bool :=
  let accreditationRoute := b.nationallyAccreditedForSchemeScopeISO17065 &&
    (!b.verifiesInternallyOrUnderDirectControl || b.verificationStandards17029And14065) &&
    b.outsideResourcesQualified && b.priorRelevantAccreditationConsidered && b.teamAppointedUnderStandardsAndCompetent &&
    (!b.singleAuditor || b.soleAuditorCanLead)
  (b.recognisedByNationalAuthorityForScope || accreditationRoute) &&
    b.independentJudgementByRotationOrOtherBestPractice && b.frameworkCompetenceIndependenceAndPublicInterest &&
    a.independentOfActivity && a.freeOfOtherConflicts && !a.consultancyWithOperatorInLastThreeYears &&
    (24 ≤ a.lifeCycleExperienceMonths || a.equivalentCapacityProved) && a.adequateKnowledgeExperienceSkillsAndCapacity &&
    a.methodologyGHGAuditExperience && a.relevantSectorExperience && (!soilCarbon || a.soilScienceKnowledge) &&
    (!groupAudit || a.groupAuditExperience) && a.trainedBeforeAudit

/-- Arts. 7, 8, 10, 11, 13 and 14. Single-operator application to a recognised scheme,
    for an activity covered by an applicable methodology. The original scheme's Art. 7(3)
    waiting period, if relevant to this application, is separate from changing schemes under
    Art. 8. Dates on the file refer to this application and this initial audit. -/
structure IndividualFile where
  applied : Date
  audited : Date
  recognisedSchemeAndApplicableMethod : Bool
  currentSchemeReapplicationFrom : Option Date
  disclosure : Disclosure
  priorSchemes : List PriorScheme
  earlierShortcomingsAudited : Bool
  audit : InitialAudit
  documents : AuditDocuments
  body : Body
  auditors : List Auditor
  verifiesSoilOrganicCarbon : Bool
  findings : List Finding

/-- Art. 10(1). The normal initial participation check consumes the actual disclosure,
    earlier findings, audit evidence and team qualifications. Passing the scheme-change
    screen alone is insufficient. The technical review is required before admission. -/
def IndividualFile.mayJoin (f : IndividualFile) : Bool :=
  f.recognisedSchemeAndApplicableMethod && decide (f.applied ≤ f.audited) &&
    f.currentSchemeReapplicationFrom.all (fun d => criticalReapplication d f.applied) &&
    f.documents.sufficient .initial && !f.auditors.isEmpty && f.body.singleAuditor == (f.auditors.length == 1) &&
    f.auditors.all (fun a => teamEligible f.body a f.verifiesSoilOrganicCarbon false) &&
    initialParticipation f.audited f.audit (admission f.applied f.disclosure f.priorSchemes)
      f.earlierShortcomingsAudited f.findings

/-- Art. 2(b)-(d) and Art. 9(2). Voluntary cancellation of a valid certificate, permanent
    withdrawal by the body/scheme, and expiry all start an operator registry listing. -/
inductive EndStatus where
  | terminated | withdrawn | expired
  deriving DecidableEq, Repr

/-- Art. 9(2) and Art. 13(7). For the minimum public listing of an operator the date is
    termination/withdrawal/expiry. For a body no longer entitled to audit, it is the body's
    *last audit*, not the later loss of entitlement. These are nominal calendar-duration
    floors; listing can continue beyond them. -/
inductive Listing where
  | operator (status : EndStatus) (ended : Date)
  | formerBody (lastAudit : Date)
  deriving Repr

/-- Art. 9(2) and Art. 13(7). Minimum calendar anniversaries of the separate listings. -/
def Listing.minimumThrough : Listing → Date
  | .operator _ ended => ended.addMonths 36
  | .formerBody lastAudit => lastAudit.addMonths 24

/-- Art. 12(1)(c). The three carbon farming methodologies in Reg. 2026/2617. Other
    activity types, including permanent removals under Reg. 2026/285, cannot use this route. -/
inductive FarmingMethod where
  | agricultureAndAgroforestryOnMineralSoils | peatlandRewettingAndRestoration | afforestation
  deriving DecidableEq, Repr

/-- Art. 12(1)-(2). A scheme must allow a requested group audit where all conditions hold.
    Group members and areas refer to the activities concerned and come from the complete
    roster. One identifier denotes one operator even if it controls several sites (Commission
    FAQ Q42). Area uses a common exact unit sufficiently small for the recorded areas. -/
structure Member where
  id : Nat
  area : Nat
  methodology : FarmingMethod
  deriving Repr

/-- Art. 12(1)-(2). The identified manager represents the group and is responsible for
    compliance of every member, with documented risk-based internal control activities. -/
structure GroupRequest where
  responsibleLegalEntityRepresentingOperators : Bool
  requestedForCarbonFarming : Bool
  areasGeographicallyClose : Bool
  similarPedoclimaticCharacteristics : Bool
  similarProcessesAndProcedures : Bool
  documentedRiskBasedInternalControls : Bool
  identifiedManagerChecksEachMemberAndRepresentsGroup : Bool
  method : FarmingMethod

/-- Art. 12(1)-(2). Restrict this entry point to the adopted Reg. 2026/2617 methodologies.
    That act's Art. 4 takes effect on 17 December 2026. Under Art. 2(6) of Reg. 2024/3012,
    a group must be a legal entity representing at least two operators. -/
def groupAllowed (date : Date) (request : GroupRequest) (members : List Member) : Bool :=
  decide ((Date.mk 2026 12 17) ≤ date) && request.requestedForCarbonFarming &&
    request.areasGeographicallyClose && request.similarPedoclimaticCharacteristics &&
    request.similarProcessesAndProcedures && request.documentedRiskBasedInternalControls &&
    request.identifiedManagerChecksEachMemberAndRepresentsGroup && request.responsibleLegalEntityRepresentingOperators &&
    2 ≤ members.length &&
    (members.map Member.id).Nodup && members.all (fun m => m.methodology == request.method)

/-- Art. 12(3)-(4). For discrete members, the least sample no smaller than the square
    root rounds upward. Elevated risk must enlarge it; the scheme may require more. -/
def minimumSample (n : Nat) (higherRisk : Bool) : Nat :=
  let floor := n.sqrt
  let ceiling := if floor * floor == n then floor else floor + 1
  ceiling + (if higherRisk then 1 else 0)

/-- Art. 12(6). A group manager is always audited on-site. A member can undergo desk
    review only with comparable assurance and the evidence required by the scheme.
    Self-declarations alone cannot provide that evidence. -/
inductive Visit where
  | onSite
  | desk (comparableAssurance schemeEvidence selfDeclarationsOnly : Bool)
  deriving Repr

/-- Art. 12(6). Applies to group members even at the initial audit (Commission FAQ Q34). -/
def Visit.memberAdequate : Visit → Bool
  | .onSite => true
  | .desk comparable evidence declarationsOnly => comparable && evidence && !declarationsOnly

/-- Art. 12(6). The member's desk-audit exception cannot be used for the manager. -/
def Visit.managerAdequate : Visit → Bool
  | .onSite => true
  | .desk .. => false

/-- Art. 12(4)-(6). Individual members are identified against the independent group
    roster; area is read from the roster rather than entered again on an audit form. -/
structure Pick where
  memberID : Nat
  randomlySelected : Bool
  visit : Visit
  findings : List Finding

/-- Art. 12(5). This concerns the *sample's* total area, not the area of the whole group. -/
def selectedArea (members : List Member) (picks : List Pick) : Nat :=
  ((members.filter fun m => picks.any (fun p => p.memberID == m.id)).map Member.area).sum

/-- Art. 12(3)-(6). The scheme must establish risk and group-audit guidelines. Representativity,
    genuine random/risk selection and variation in the members selected since the last
    verification (where there was one) are separately assessed for each sampling round. -/
structure Sample where
  picks : List Pick
  representative : Bool
  riskAndRandomDesign : Bool
  variedSincePriorVerification : Bool

/-- Art. 12(4)-(6). Both 25% tests apply without downward rounding. Duplicates and
    out-of-roster persons cannot inflate the count or area. -/
def Sample.valid (s : Sample) (members : List Member) : Bool :=
  let ids := s.picks.map Pick.memberID
  let randomPicks := s.picks.filter Pick.randomlySelected
  !ids.isEmpty && ids.Nodup && ids.all (fun id => members.any (fun m => m.id == id)) &&
    s.representative && s.riskAndRandomDesign && s.variedSincePriorVerification &&
    s.picks.all (fun p => p.visit.memberAdequate) && s.picks.length ≤ 4 * randomPicks.length &&
    selectedArea members s.picks ≤ 4 * selectedArea members randomPicks

/-- Art. 12(5). One serious member finding in the initial sample requires an additional
    same-size sample. It does not by itself establish a systemic failure of the group. -/
def Sample.serious (s : Sample) : Bool :=
  s.picks.any fun p =>
    match mostSevere p.findings with | some .critical | some .major => true | _ => false

/-- Art. 12(5). Separate a procedural defect or outstanding sample from a finding
    established across the whole audited sample. The individual Art. 7 sanctions still apply. -/
inductive GroupResult where
  | outsideRoute | inadequateAudit | additionalSampleRequired (number : Nat)
  | noGroupSanction | suspendGroup | withdrawGroup
  deriving DecidableEq, Repr

/-- Art. 12(5). A professional assessment across the whole sample determines whether
    suspension or withdrawal of the whole group is applicable. -/
inductive SystemicOutcome where
  | none | suspension | withdrawal
  deriving DecidableEq, Repr

/-- Art. 12(1)-(6). Review the sampled option, as distinct from examining every member
    individually. An additional sample uses different members. Where insufficient unaudited
    members remain the text provides no waiver here: this function does not validate a smaller
    extra sample. The methodology sets audit frequency; the scheme sets higher risk-specific
    sample sizes above the statutory floor. -/
def groupAudit (date : Date) (request : GroupRequest) (members : List Member) (manager : Visit)
    (higherRisk : Bool) (schemeMinimum : Nat) (initial : Sample) (extra : Option Sample)
    (systemic : SystemicOutcome) : GroupResult :=
  if !groupAllowed date request members then .outsideRoute
  else if !manager.managerAdequate || !initial.valid members ||
      initial.picks.length < max schemeMinimum (minimumSample members.length higherRisk) then .inadequateAudit
  else if initial.serious && extra.isNone then .additionalSampleRequired initial.picks.length
  else if initial.serious && !extra.any (fun s => s.valid members && s.picks.length == initial.picks.length &&
      s.picks.all (fun q => !initial.picks.any (fun p => p.memberID == q.memberID))) then .inadequateAudit
  else match systemic with
    | .none => .noGroupSanction
    | .suspension => .suspendGroup
    | .withdrawal => .withdrawGroup

/-- Art. 6(4)(a). Equality at 10% never establishes the listed major documentation example. -/
theorem exactly_ten_percent (affected total : Nat) (h : affected * 10 = total) :
    (Finding.incorrectDocumentation affected total).severity = none := by simp [Finding.severity, h]

/-- Art. 8(1)-(2). Incomplete disclosure excludes regardless of past failures, even where
    every earlier failure would independently benefit from the three-year exception. -/
theorem incomplete_excludes (app : Date) (d : Disclosure) (ps : List PriorScheme)
    (h : d.complete = false) : admission app d ps = .exclude := by simp [admission, h]

/-- Art. 12(4). For any group size, the high-risk minimum is strictly larger. -/
theorem high_risk_increases (n : Nat) : minimumSample n false < minimumSample n true := by
  simp [minimumSample]

/-- Art. 12(4). The ordinary integer minimum never undershoots the statutory square
    root, including group sizes between consecutive perfect squares. -/
theorem square_covers_roster (n : Nat) :
    n ≤ minimumSample n false * minimumSample n false := by
  simp only [minimumSample, Bool.false_eq_true, ite_false, Nat.add_zero]
  split
  · rename_i h
    exact Nat.le_of_eq (eq_of_beq h).symm
  · exact Nat.le_of_lt (Nat.lt_succ_sqrt n)

/-- Art. 12(5). Every accepted sampling round meets both random-selection thresholds. -/
theorem valid_has_both_random_shares (s : Sample) (members : List Member) (h : s.valid members = true) :
    s.picks.length ≤ 4 * (s.picks.filter Pick.randomlySelected).length ∧
    selectedArea members s.picks ≤ 4 * selectedArea members (s.picks.filter Pick.randomlySelected) := by
  simp only [Sample.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.2, h.2⟩

end EuLaw.Climate.CarbonCertificationAudits
