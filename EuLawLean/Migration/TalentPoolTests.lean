import EuLawLean.Migration.TalentPool

/-!
# Regulation (EU) 2026/1047 (EU Talent Pool): tests

Invented but realistic cases checked with `#guard` and `by decide`: dates and the timeline
(Arts. 21, 23 and 24), participation and withdrawal of Member States with the funding recovery
asymmetry (Art. 3), the definitions (Art. 4), the Art. 6(6) inactivity removal with its
one-month notice and the Art. 6(9) matching ban (Art. 6), the Steering Group voting partition
(Art. 9), the registries (Art. 10), registration and the Flag (Arts. 11 and 12), vacancy
admissibility, exclusion, suspension and the fee ban (Art. 13), and the list structures
(Arts. 1, 5, 8, 9, 10, 12, 13, 16, 17, 20).
-/

namespace EuLaw.Migration.TalentPool.Tests

open EuLaw.Time EuLaw.Migration.TalentPool

/-! ## Dates and timeline (Arts. 21, 23 and 24) -/

#guard adopted == ⟨2026, 4, 29⟩
#guard published == ⟨2026, 5, 12⟩
-- Art. 24: twentieth day after the 12 May 2026 publication.
#guard entryIntoForce == ⟨2026, 6, 1⟩
example : entryIntoForce = ⟨2026, 6, 1⟩ := by decide

-- Art. 21(2): five-year delegation from 1 June 2026, report 9 months and opposition 3 months
-- before the end.
#guard delegationStart == ⟨2026, 6, 1⟩
#guard delegationEnd == ⟨2031, 6, 1⟩
#guard delegationReportDue == ⟨2030, 9, 1⟩
#guard oppositionDeadline == ⟨2031, 3, 1⟩
#guard objectionMonths == 2 && objectionExtensionMonths == 2

example : entryIntoForce < delegationReportDue ∧ delegationReportDue < oppositionDeadline ∧
    oppositionDeadline < delegationEnd ∧ delegationEnd < firstReportDue := by
  exact timeline_ordered

-- Art. 23: first report by 31 December 2031, then every five years.
#guard firstReportDue == ⟨2031, 12, 31⟩
#guard reportDue 0 == ⟨2031, 12, 31⟩ && reportDue 1 == ⟨2036, 12, 31⟩ &&
  reportDue 2 == ⟨2041, 12, 31⟩
example (n : Nat) : (reportDue (n + 1)).year = (reportDue n).year + 5 := report_period n
#guard reportDue 0 < reportDue 1 && reportDue 1 < reportDue 2

/-! ## Subject matter and scope (Arts. 1 and 2) -/

#guard objectives.length == 3 && ruleAreas.length == 5
example (o : Objective) : o ∈ objectives := (objectives_complete o).1
example (r : RuleArea) : r ∈ ruleAreas := (ruleAreas_complete r).1
#guard inScope true true && !inScope false true && !inScope true false

/-! ## Participation and withdrawal (Art. 3) -/

-- Art. 3(1): notice at the latest 9 months before the intended participation date.
#guard participationNoticeTimely ⟨2026, 6, 1⟩ ⟨2027, 3, 1⟩
#guard !participationNoticeTimely ⟨2026, 6, 2⟩ ⟨2027, 3, 1⟩
-- Art. 3(1): vacancies allowed from the first day of participation.
#guard vacanciesAllowedFrom ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩
#guard !vacanciesAllowedFrom ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩

-- Art. 3(2): withdrawal notifications only in June or December.
#guard withdrawalNotificationValid ⟨2026, 6, 15⟩ && withdrawalNotificationValid ⟨2026, 12, 1⟩
#guard (List.range 12).all fun m =>
  let m' := m + 1
  m' == 6 || m' == 12 || !withdrawalNotificationValid ⟨2026, m', 1⟩
#guard !withdrawalNotificationValid ⟨2026, 5, 31⟩ && !withdrawalNotificationValid ⟨2026, 7, 4⟩

-- Art. 3(2): withdrawal takes effect 9 months after the notification.
#guard withdrawalEffective ⟨2026, 6, 15⟩ == ⟨2027, 3, 15⟩
#guard withdrawalEffective ⟨2026, 12, 20⟩ == ⟨2027, 9, 20⟩

-- Art. 3(2): at notification, new vacancies are frozen but existing ones stay until the
-- effective date.
example : newVacanciesFrozen ⟨2026, 6, 15⟩ ⟨2026, 6, 15⟩ = true ∧
    existingVacanciesRemovedFrom ⟨2026, 6, 15⟩ ⟨2026, 6, 15⟩ = false ∧
    existingVacanciesRemovedFrom ⟨2026, 6, 15⟩ (withdrawalEffective ⟨2026, 6, 15⟩) = true :=
  withdrawal_freeze ⟨2026, 6, 15⟩ (by decide)
example : ⟨2026, 6, 15⟩ < withdrawalEffective ⟨2026, 6, 15⟩ :=
  notification_before_effect ⟨2026, 6, 15⟩ (by decide)

-- Art. 3(2): the funding recovery asymmetry at the two-year boundary.
#guard fundingRecovery 0 == .allFunding && fundingRecovery 12 == .allFunding &&
  fundingRecovery 23 == .allFunding
#guard fundingRecovery 24 == .postWithdrawalOnly && fundingRecovery 60 == .postWithdrawalOnly
example (m : Nat) : (fundingRecovery m = .allFunding) ↔ m < 24 := recovery_switch m
example : fundingRecovery 23 = .allFunding ∧ fundingRecovery 24 = .postWithdrawalOnly :=
  recovery_asymmetry

/-! ## Definitions (Art. 4) -/

-- Art. 4(2): majority age, non-Union citizenship, residence outside the Union, seeking work.
def jobseekerA : JobseekerFromThirdCountry :=
  ⟨true, true, false, true⟩
def jobseekerB : JobseekerFromThirdCountry :=
  ⟨true, true, true, true⟩
#guard jobseekerA.qualifies && !jobseekerB.qualifies
#guard isOtherParticipatingEntity .employer == false
#guard isOtherParticipatingEntity .temporaryWorkAgency &&
  isOtherParticipatingEntity .privateEmploymentAgency &&
  isOtherParticipatingEntity .labourMarketIntermediary

-- Art. 6(3): nine mandatory profile fields.
def profileFull : Profile :=
  ⟨true, true, true, true, true, true, true, true, true, false, []⟩
def profileMissing : Profile :=
  ⟨true, true, true, true, true, true, true, true, false, false, []⟩
#guard profileFull.mandatoryComplete && !profileMissing.mandatoryComplete

/-! ## IT Platform and personal data (Arts. 5 and 6) -/

#guard platformComponents.length == 6
example (c : PlatformComponent) : c ∈ platformComponents := (components_complete c).1
#guard matchingPrinciplesOk true true true && !matchingPrinciplesOk true false true

-- Art. 5(4): feasibility study within two years of the launch.
#guard feasibilityStudyDue ⟨2026, 6, 1⟩ == ⟨2028, 6, 1⟩
example : ⟨2026, 6, 1⟩ < feasibilityStudyDue ⟨2026, 6, 1⟩ :=
  (feasibility_within_two_years ⟨2026, 6, 1⟩ (by decide)).1

-- Art. 6(6): removal one year after the last access, notice one month prior.
#guard removalDue ⟨2026, 6, 1⟩ == ⟨2027, 6, 1⟩
#guard noticeDue ⟨2026, 6, 1⟩ == ⟨2027, 5, 1⟩
example : noticeDue ⟨2026, 6, 1⟩ < removalDue ⟨2026, 6, 1⟩ :=
  art6_6_notice_before_removal ⟨2026, 6, 1⟩ (by decide)
example (d : Date) : noticeDue d = d.addMonths 11 ∧ removalDue d = d.addMonths 12 :=
  art6_6_dates d

-- Art. 6(8): visibility partition.
#guard profileAccessibleTo .participatingEmployerOrEntity &&
  profileAccessibleTo .nationalContactPoint && !profileAccessibleTo .registeredJobseeker
#guard vacancyAccessibleTo .registeredJobseeker && vacancyAccessibleTo .nationalContactPoint &&
  !vacancyAccessibleTo .participatingEmployerOrEntity
example (v : PlatformViewer) : profileAccessibleTo v = true ∨ vacancyAccessibleTo v = true :=
  visibility_partition v

-- Art. 6(9): the matching ban on Member States of preference.
def matchingOk : MatchingFeatures := ⟨true, true, true, true, false⟩
def matchingIllegal : MatchingFeatures := ⟨true, true, true, true, true⟩
#guard matchingOk.compliant && !matchingIllegal.compliant
example (f : MatchingFeatures) (h : f.compliant = true) : f.memberStatesOfPreference = false :=
  art6_9_matching_ban f h

/-! ## Governance (Arts. 7 to 10) -/

#guard secretariatTasks.length == 6 && steeringTasks.length == 6 && ncpTasks.length == 11
example (t : SecretariatTask) : t ∈ secretariatTasks := (secretariat_tasks_complete t).1
example (t : SteeringTask) : t ∈ steeringTasks := (steering_tasks_complete t).1
example (t : NcpTask) : t ∈ ncpTasks := (ncp_tasks_complete t).1

-- Art. 9(1): only participating Member State and Commission representatives vote.
#guard SteeringMember.hasVote .memberStateEmployment &&
  SteeringMember.hasVote .memberStateImmigration && SteeringMember.hasVote .commission
#guard !SteeringMember.hasVote .socialPartnerUnion && !SteeringMember.hasVote .socialPartnerEmployer
#guard !SteeringMember.hasVote .nonParticipatingObserver
example (m : SteeringMember) :
    m.hasVote = true ↔ m = .memberStateEmployment ∨ m = .memberStateImmigration ∨
      m = .commission :=
  voting_partition m
example : SteeringMember.hasVote .socialPartnerUnion = false ∧
    SteeringMember.hasVote .socialPartnerEmployer = false ∧
    SteeringMember.hasVote .nonParticipatingObserver = false := non_voters
#guard steeringMeetingsPerYear == 2
#guard socialPartnerUnionSeats + socialPartnerEmployerSeats == socialPartnerSeats

-- Art. 10(2)(f): the exclusion registry check.
#guard mayMakeVacancyAvailable false && !mayMakeVacancyAvailable true

/-! ## Registration, Flag, vacancies (Arts. 11 to 13) -/

-- Art. 11(2): declaration rule, removal on false declaration, re-registration.
#guard registrationDeclarationOk true false && !registrationDeclarationOk true true &&
  !registrationDeclarationOk false false
#guard profileRemovedForFalseDeclaration false && !profileRemovedForFalseDeclaration true
#guard !mayReRegister true && mayReRegister false

-- Art. 12(2): the five Flag items.
def flagFull : Flag := ⟨true, true, true, true, true⟩
#guard flagFull.complete && !({ flagFull with trainingDuration := false } : Flag).complete
#guard flagInformationalOnly && flagNoEntryResidenceGuarantee

-- Art. 13(2) and (3): admissibility, apprenticeships, registry entities.
#guard vacancyTransmittable .regular true false
#guard !vacancyTransmittable .regular false false
#guard !vacancyTransmittable .apprenticeship true false
#guard !vacancyTransmittable .traineeship true false
#guard !vacancyTransmittable .regular true true

-- Art. 13(4): the four mandatory vacancy fields.
def vacancyFull : Vacancy := ⟨true, true, true, true⟩
#guard vacancyFull.hasMandatoryFields &&
  !({ vacancyFull with normalPlaceOfWork := false } : Vacancy).hasMandatoryFields

-- Art. 13(8) and (9): suspension, lifting, permanent exclusion incl. indirect use.
#guard accessSuspended true && !accessSuspended false
#guard suspensionLifted true && !suspensionLifted false
#guard permanentlyExcluded true false && permanentlyExcluded false true &&
  !permanentlyExcluded false false
#guard !mayUsePlatformVia true true && !mayUsePlatformVia true false && mayUsePlatformVia false true

-- Art. 13(10): free of charge, no recruitment fees before or after recruitment.
#guard useFreeOfChargeForJobseekers && recruitmentFeesProhibited

-- Art. 13(12) and (13): removal grounds and post-recruitment profile removal.
#guard vacancyRemovalGrounds.length == 5
example (g : VacancyRemovalGround) : g ∈ vacancyRemovalGrounds :=
  (removal_grounds_complete g).1
#guard !noMatchRemoval 11 && noMatchRemoval 12 && noMatchRemoval 13
#guard profileRemovedAfterRecruitment true && !profileRemovedAfterRecruitment false

/-! ## Shortage lists and search (Arts. 14 to 16) -/

#guard iscoDigitLevel == 4
-- Art. 15(1): initial adjustments at the latest 3 months before participation.
#guard initialAdjustmentTimely ⟨2026, 12, 1⟩ ⟨2027, 3, 1⟩
#guard !initialAdjustmentTimely ⟨2026, 12, 2⟩ ⟨2027, 3, 1⟩
#guard adjustmentIntervalMonths == 6 && annexAmendmentAdjustmentMonths == 3
#guard searchCapabilities.length == 4
example (c : SearchCapability) : c ∈ searchCapabilities := (search_capabilities_complete c).1

/-! ## Information, complaints, procedures, monitoring, final provisions (Arts. 17 to 24) -/

#guard generalInfoItems.length == 6 && postSelectionItems.length == 7
#guard monitoringMetrics.length == 8
example (i : GeneralInfoItem) : i ∈ generalInfoItems := (general_info_complete i).1
example (i : PostSelectionInfo) : i ∈ postSelectionItems := (post_selection_complete i).1
example (m : MonitoringMetric) : m ∈ monitoringMetrics := (monitoring_complete m).1

#guard noEntryPermitOrChecksGuarantee && complaintAccessEffective && acceleratedProceduresAllowed
#guard ncpRefersToCompetentAuthorities true && !ncpRefersToCompetentAuthorities false
#guard examinationProcedureApplies && bindingAndDirectlyApplicable && feedbackConsidered
#guard tacitExtensionYears == 5 && revocationAtAnyTime && expertConsultationRequired &&
  simultaneousNotificationRequired

end EuLaw.Migration.TalentPool.Tests
