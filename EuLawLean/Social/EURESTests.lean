import EuLawLean.Social.EURES

/-!
# Tests: Regulation (EU) 2016/589, the EURES network

Concrete cases checked at build time. The organisations, vacancies and workers are invented
illustrations, not the practice of any Member State.
-/

namespace EuLaw.Social.EURESTests

open EuLaw.Time
open EuLaw.Social.EURES
open EuLaw.Institutions (MemberState)

-- Dates (Arts. 35, 36, 40 and 41)
#guard inForce == ⟨2016, 5, 12⟩
#guard decide (inForce < clearanceApplies)
#guard delegationPeriodEnd 1 == ⟨2026, 5, 12⟩
#guard delegationReportDue 1 == ⟨2025, 8, 12⟩
#guard objectionPeriodEnd ⟨2024, 1, 31⟩ false == ⟨2024, 3, 31⟩
#guard objectionPeriodEnd ⟨2024, 1, 31⟩ true == ⟨2024, 5, 31⟩
#guard revocationEffect ⟨2026, 3, 10⟩ none == ⟨2026, 3, 11⟩
#guard revocationEffect ⟨2026, 3, 10⟩ (some ⟨2026, 4, 1⟩) == ⟨2026, 4, 1⟩
#guard revocationEffect ⟨2026, 3, 10⟩ (some ⟨2026, 3, 1⟩) == ⟨2026, 3, 11⟩
-- Art. 19(3): an invented adoption date of the classification list
#guard inventoryDeadline ⟨2020, 6, 15⟩ == ⟨2023, 6, 15⟩

-- Art. 37: procedures
#guard procedure .admissionTemplate == .advisory
#guard procedure .programmeTemplates == .advisory
#guard procedure .clearanceStandards == .examination
#guard procedure .dataSpecifications == .examination
#guard (committeeContext .classificationList).noOpinionBars
#guard !(committeeContext .matchingStandards).noOpinionBars

-- Network composition (Arts. 7, 8 and 14)
#guard Category.all.length == 5
#guard programmeKind .coordinationOffice == some .multiannual
#guard programmeKind .nco == some .annual
#guard programmeKind .member == none
#guard groupChair == .coordinationOffice
#guard mayAttendGroup none true
#guard !mayAttendGroup none false
#guard mayAttendGroup (some (.nco .austria)) false

-- Tasks (Arts. 11 and 12)
def allThree : Tasks := ⟨true, true, true⟩
def vacanciesOnly : Tasks := ⟨true, false, false⟩
def twoTasks : Tasks := ⟨false, true, true⟩
def noTask : Tasks := ⟨false, false, false⟩

#guard allThree.member && !allThree.partner
#guard vacanciesOnly.partner && !vacanciesOnly.member
#guard twoTasks.partner
#guard !noTask.member && !noTask.partner

-- Admission (Art. 11, Annex I)
def austria2018 : AdmissionSystem := { inPlaceFrom := ⟨2018, 3, 1⟩, additional := [1] }
def lateSystem : AdmissionSystem := { inPlaceFrom := ⟨2018, 9, 1⟩ }
def opaqueSystem : AdmissionSystem := { inPlaceFrom := ⟨2017, 9, 1⟩, remedies := false }

#guard austria2018.compliant
#guard !lateSystem.compliant
#guard !opaqueSystem.compliant

-- a private agency undertaking all tasks and meeting the national criterion 1
def agency : Applicant := { kind := .employmentService, tasks := allThree, metAdditional := [1] }
-- a small trade union offering only support services, with the justification
def union : Applicant :=
  { kind := .socialPartner, tasks := ⟨false, false, true⟩, metAdditional := [1],
    justifiesLimitedScope := true }
-- the same union without the justification
def unionNoJust : Applicant := { union with justifiesLimitedScope := false }
-- an agency failing the national additional criterion
def agencyNoNational : Applicant := { agency with metAdditional := [] }
-- an agency without compliance mechanisms (Annex I, Section 1, point 1)
def agencyNoCompliance : Applicant :=
  { agency with met := Criterion.all.filter (· != .compliance) }
-- an agency without a website (Annex I, Section 1, point 3)
def agencyNoWebsite : Applicant :=
  { agency with met := Criterion.all.filter (· != .channels) }
-- a PES applying under Art. 11
def pesApplicant : Applicant := { kind := .pes, tasks := allThree, metAdditional := [1] }

#guard mustAdmit austria2018 .member agency
#guard !mustAdmit austria2018 .partner agency
#guard mustAdmit austria2018 .partner union
#guard !mustAdmit austria2018 .member union
#guard !mustAdmit austria2018 .partner unionNoJust
#guard !mustAdmit austria2018 .member agencyNoNational
#guard mustAdmit lateSystem .member agencyNoNational
#guard !mustAdmit austria2018 .member pesApplicant
#guard mustRevoke austria2018 .member agencyNoWebsite
-- Art. 11(6): only a refusal under Section 1, point 1 is notified
#guard refusalNotified austria2018 .member agencyNoCompliance
#guard !refusalNotified austria2018 .member agencyNoWebsite
#guard !refusalNotified austria2018 .member agency

-- PES appointment (Art. 10)
#guard ({ appointed := true, officeInformed := true, met := Criterion.all } : PESAppointment).compliant
#guard !({ appointed := true, officeInformed := false, met := Criterion.all } : PESAppointment).compliant
#guard !({ appointed := true, officeInformed := true, met := [] } : PESAppointment).compliant

-- Participation (Arts. 7, 10, 11 and 40)
def pesOrg : Organisation := { appointedPES := true }
def admittedPartner : Organisation := { admittedAs := some .partner }
def legacy : Organisation := { legacy2012 := true, legacyRole := .member, legacyUndertaking := true }
def legacyNoUndertaking : Organisation := { legacy2012 := true }

#guard pesOrg.category ⟨2026, 1, 1⟩ == some .member
#guard admittedPartner.category ⟨2026, 1, 1⟩ == some .partner
#guard legacy.category ⟨2018, 1, 1⟩ == some .member
#guard legacy.category ⟨2019, 5, 13⟩ == some .member
#guard legacy.category ⟨2019, 5, 14⟩ == none
#guard legacyNoUndertaking.category ⟨2018, 1, 1⟩ == none

-- Vacancies (Arts. 3(3), 12(3), 17(1), 17(2), 41(2))
def allOptions : Options := [.nationalsOnly, .learningApprenticeship, .activeLabourMarketPolicy,
  .employerOptOut]
def pesJob : Vacancy := {}
def schoolApprenticeship : Vacancy := { grounds := [.learningApprenticeship] }
def civilServiceJob : Vacancy := { grounds := [.nationalsOnly] }
def partnerJob : Vacancy := { channel := .partner }
def partnerJobContributing : Vacancy := { channel := .partner, partnerContributes := true }
def notAWorker : Vacancy := { workerUnderArt45 := false }
def optedOut : Vacancy := { grounds := [.employerOptOut] }

#guard vacancyMustBePublished [] pesJob ⟨2019, 1, 10⟩
#guard !vacancyMustBePublished [] pesJob ⟨2018, 5, 12⟩
#guard vacancyMustBePublished [] pesJob ⟨2018, 5, 13⟩
#guard vacancyMustBePublished [] schoolApprenticeship ⟨2026, 1, 10⟩
#guard !vacancyMustBePublished [.learningApprenticeship] schoolApprenticeship ⟨2026, 1, 10⟩
#guard !vacancyMustBePublished allOptions civilServiceJob ⟨2026, 1, 10⟩
#guard vacancyMustBePublished [.learningApprenticeship] civilServiceJob ⟨2026, 1, 10⟩
#guard !vacancyMustBePublished [] partnerJob ⟨2026, 1, 10⟩
#guard vacancyMustBePublished [] partnerJobContributing ⟨2026, 1, 10⟩
#guard !vacancyMustBePublished [] notAWorker ⟨2026, 1, 10⟩
-- the opt-out works only where the Member State introduced the mechanism
#guard vacancyMustBePublished [] optedOut ⟨2026, 1, 10⟩
#guard !vacancyMustBePublished [.employerOptOut] optedOut ⟨2026, 1, 10⟩

-- Job applications and CVs (Art. 17(1)(b), (3), (4))
def day (d : Date) : Nat := d.toDays
def goodConsent : EuLaw.GDPR.LawfulBasis.Consent :=
  { givenAt := day ⟨2025, 3, 1⟩, explicit := true }
def withdrawn : EuLaw.GDPR.LawfulBasis.Consent :=
  { goodConsent with withdrawnAt := some (day ⟨2025, 9, 1⟩) }
def implied : EuLaw.GDPR.LawfulBasis.Consent := { givenAt := day ⟨2025, 3, 1⟩ }
def withParents : EuLaw.GDPR.LawfulBasis.Consent := { goodConsent with parental := true }

def cvOk : CV := { consent := some goodConsent }
def cvWithdrawn : CV := { consent := some withdrawn }
def cvImplied : CV := { consent := some implied }
def cvMinor : CV := { consent := some goodConsent, minor := true }
def cvMinorParents : CV := { consent := some withParents, minor := true }
def cvNone : CV := {}
def cvUninformed : CV := { consent := some goodConsent, informed := false }

#guard cvMustBePublished cvOk ⟨2025, 6, 1⟩
#guard !cvMustBePublished cvOk ⟨2025, 2, 1⟩
#guard cvMustBePublished cvWithdrawn ⟨2025, 8, 31⟩
#guard !cvMustBePublished cvWithdrawn ⟨2025, 9, 1⟩
#guard !cvMustBePublished cvImplied ⟨2025, 6, 1⟩
#guard !cvMustBePublished cvMinor ⟨2025, 6, 1⟩
#guard cvMustBePublished cvMinorParents ⟨2025, 6, 1⟩
#guard !cvMustBePublished cvNone ⟨2025, 6, 1⟩
#guard !cvMustBePublished cvUninformed ⟨2025, 6, 1⟩

-- Frontier workers (Art. 3(6))
#guard isFrontierWorker .luxembourg .belgium true 1
#guard isFrontierWorker .austria .slovakia true 7
#guard !isFrontierWorker .austria .slovakia true 14
#guard !isFrontierWorker .austria .austria true 1

-- Fees (Arts. 21(3), 21(4), 25(2)); amounts in cents
#guard feeLawful .recruitmentRules 5000 8000
#guard !feeLawful .recruitmentRules 9000 8000
#guard !feeLawful .cvAssistance 1000 8000
#guard feeLawful .cvAssistance 0 8000
#guard !feeLawful .basicInfo 100 8000
#guard !feeLawful .postRecruitmentInfo 100 8000
#guard feeLawful .postRecruitmentDirect 2000 2000
#guard !feeLawful .registration 100 8000
#guard !feeLawful .specificInformation 100 8000
#guard !feeLawful .crossBorder 100 8000

-- Support services (Arts. 20 to 27)
def pes : Provider := { isPES := true }
def agencyMember : Provider := {}
def vacancyPartner : Provider := { role := .partner }
def borderPartner : Provider := { role := .partner, crossBorderStructure := true }

#guard mustProvide pes { service := .basicInfo, requested := false }
#guard mustProvide pes { service := .livingWorkingConditions }
#guard !mustProvide pes { service := .livingWorkingConditions, requested := false }
#guard !mustProvide pes { service := .mobilityPlan, appropriate := false }
#guard !mustProvide pes { service := .workerFurther }
#guard mustProvide pes { service := .workerFurther, reasonable := true }
#guard !mustProvide agencyMember { service := .employerFurther }
#guard mustProvide agencyMember { service := .employerFurther, likelyRecruitment := true }
#guard mustProvide agencyMember { service := .employerGuidance }
#guard !mustProvide agencyMember { service := .postRecruitmentDirect }
#guard mustProvide agencyMember { service := .specificInformation }
#guard !mustProvide vacancyPartner { service := .cvAssistance }
#guard mustProvide vacancyPartner { service := .registration }
#guard mustProvide borderPartner { service := .crossBorder, frontier := true }
#guard !mustProvide agencyMember { service := .crossBorder, frontier := true }
#guard agencyMember.mayBeOnlineOnly && vacancyPartner.mayBeOnlineOnly && !pes.mayBeOnlineOnly

-- Art. 28
#guard !almpLimitationLawful true false
#guard almpLimitationLawful true true
#guard almpLimitationLawful false false

-- Programming (Arts. 30(3) and 31)
def wp (y : Nat) : WorkProgramme := { year := y }
#guard (wp 2026).valid
#guard !({ wp 2026 with jointReview := false }).valid
#guard !({ wp 2026 with resources := false }).valid
#guard cycleCovered [wp 2025, wp 2026, wp 2027] 2025 2027
#guard !cycleCovered [wp 2025, wp 2027] 2025 2027
#guard !cycleCovered [wp 2025, { wp 2026 with adoptedByNCO := false }, wp 2027] 2025 2027

end EuLaw.Social.EURESTests
