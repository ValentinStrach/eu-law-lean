import EuLawLean.Health.CrossBorderThreats

/-!
# Tests: serious cross-border threats to health, Regulation (EU) 2022/2371

Illustrative threats, alerts, risk assessments and deadlines; times in minutes from
`GDPR.Breach.minuteOf`.
-/

namespace EuLaw.Health.CrossBorderThreats.Tests

open EuLaw.Time EuLaw.Health.CrossBorderThreats
open EuLaw.GDPR.Breach (minuteOf)
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

-- Art. 35: published 6 December 2022, in force 26 December 2022; Art. 31(2): 27 December 2022
#guard entryIntoForce published none == inForce
#guard inForce == ⟨2022, 12, 26⟩
#guard decide (inForce < delegationFrom)

-- Art. 34: Decision 1082/2013 governs until 25 December 2022
#guard governingAct ⟨2022, 12, 25⟩ == .decision1082_2013
#guard governingAct ⟨2022, 12, 26⟩ == .reg2022_2371
#guard governingAct ⟨2026, 12, 11⟩ == .reg2022_2371

-- Art. 2(1): a measles outbreak, a chemical leak and a PHEIC of unknown origin are in scope
def measles : Threat := ⟨some .communicable, false⟩
def chemicalLeak : Threat := ⟨some .chemical, false⟩
def mysteryPheic : Threat := ⟨some .unknownOrigin, true⟩
-- Art. 2(1)(e), (4): a PHEIC outside points (a) to (d) is not
def otherPheic : Threat := ⟨none, true⟩
#guard measles.inScope && chemicalLeak.inScope && mysteryPheic.inScope
#guard !otherPheic.inScope

-- Art. 2(4): coordination for an out-of-scope threat only in an exceptional emergency
#guard art2_4CoordinationAvailable otherPheic true true
#guard !art2_4CoordinationAvailable otherPheic false true
#guard !art2_4CoordinationAvailable otherPheic true false
#guard art2_4CoordinationAvailable measles false false

-- Arts. 13 and 17: antimicrobial resistance is surveilled; a heatwave is monitored ad hoc
#guard Category.relatedSpecialIssue.surveilled && !Category.relatedSpecialIssue.adHocMonitoring
#guard Category.environmental.adHocMonitoring && !Category.environmental.surveilled
#guard Category.biotoxin.biological && Category.biotoxin.adHocMonitoring

-- Art. 3(1): a serious measles outbreak spreading across borders
#guard Hazard.isSCBTH ⟨measles, true, true, true⟩
#guard !Hazard.isSCBTH ⟨measles, true, false, true⟩
#guard !Hazard.isSCBTH ⟨otherPheic, true, true, true⟩

-- Art. 4(4): 27 Member States: 18 in favour adopt, 17 do not; consensus needs no count
#guard hscAdopts 27 18
#guard !hscAdopts 27 17
#guard hscGuidanceAdopted true 27 0
#guard !hscGuidanceAdopted false 27 12

-- Art. 4(9): one representative and up to two alternates
#guard designationValid 1 2
#guard !designationValid 1 3
#guard !designationValid 2 0

-- Arts. 7(1), 9(1): reports due 27 December 2023, 2026, 2029
#guard reportDue 0 == ⟨2023, 12, 27⟩
#guard reportDue 1 == ⟨2026, 12, 27⟩
#guard reportDue 2 == ⟨2029, 12, 27⟩
#guard reportDue 1 == (reportDue 0).addMonths 36
#guard reportOnTime 1 ⟨2026, 12, 27⟩
#guard !reportOnTime 1 ⟨2026, 12, 28⟩

-- Art. 7(1): a report without point (e) is incomplete
#guard NationalReport.complete ⟨true, true, true, true, true⟩
#guard !NationalReport.complete ⟨true, true, true, true, false⟩

-- Art. 8(3): nine months from 15 March 2026 is Tuesday 15 December 2026
#guard actionPlanDue [] ⟨2026, 3, 15⟩ == ⟨2026, 12, 15⟩
-- Art. 8(3) with Reg 1182/71 Art. 3(4): 12 December 2026 is a Saturday, so Monday 14 December
#guard actionPlanDue [] ⟨2026, 3, 12⟩ == ⟨2026, 12, 14⟩
#guard recommendationHandled false true
#guard !recommendationHandled false false

-- Art. 12: Commission, Member States, Norway (EFTA) and Monaco; a third country is excluded
def vaccineTender : JointProcurement :=
  ⟨true, [.memberState, .memberState, .efta, .monaco], true, true, true, true, true⟩
def openTender : JointProcurement :=
  ⟨true, [.memberState, .other], true, true, true, true, true⟩
def noAgreement : JointProcurement :=
  ⟨true, [.memberState, .vatican], false, true, true, true, true⟩
#guard vaccineTender.lawful
#guard !openTender.lawful
#guard !noAgreement.lawful

-- Art. 19(1): a novel influenza strain in three Member States needing a Union response
def flu : AlertFacts := ⟨measles, true, true, false, false, 3, true, false, false⟩
#guard flu.criteria && flu.alertRequired
-- Art. 19(1)(b): confined to one Member State, no alert under para. 1
def localFlu : AlertFacts := ⟨measles, true, true, false, false, 1, true, false, false⟩
#guard !localFlu.criteria && !localFlu.alertRequired
-- Art. 19(2): the same local event notified to the WHO as a possible PHEIC still needs an alert
def localWho : AlertFacts := ⟨measles, true, true, false, false, 1, true, true, false⟩
#guard localWho.alertRequired
-- Art. 19(2): not with full interoperability between the WHO system and the EWRS
#guard !(⟨measles, true, true, false, false, 1, true, true, true⟩ : AlertFacts).alertRequired
-- Art. 19(1)(a): none of the four limbs, no alert
#guard !(⟨chemicalLeak, false, false, false, false, 4, true, false, false⟩ : AlertFacts).criteria

-- Art. 19(2): alert at 10:00 with the WHO notification at 10:00 is simultaneous; 10:05 is not
#guard whoAlertOnTime (minuteOf ⟨2026, 12, 11⟩ 10 0) (minuteOf ⟨2026, 12, 11⟩ 10 0)
#guard !whoAlertOnTime (minuteOf ⟨2026, 12, 11⟩ 10 0) (minuteOf ⟨2026, 12, 11⟩ 10 5)
#guard InfoItem.contactTracingData.selectiveMessaging && !InfoItem.toxicology.selectiveMessaging

-- Art. 20(1): ECDC for measles; ECHA for a chemical leak in its mandate; a biotoxin outside all
-- mandates goes to the Commission (Art. 20(3))
#guard (RiskFacts.mk .communicable false false false false false false).assessors == [.ecdc]
#guard (RiskFacts.mk .chemical false false true false true false).assessors == [.echa, .emcdda]
#guard (RiskFacts.mk .environmental false false true true false false).assessors == [.echa, .eea]
#guard (RiskFacts.mk .biotoxin false false false false false false).adHocAssessment false
-- Art. 20(3): a chemical threat only partially within ECHA's mandate
#guard (RiskFacts.mk .chemical false false true false false false).adHocAssessment true
#guard !(RiskFacts.mk .chemical false false true false false false).adHocAssessment false
#guard (RiskFacts.mk .biotoxin false true false false false true).assessors == [.efsa]
#guard (RiskFacts.mk .biotoxin false true false false false true).withEuropol
#guard (RiskFacts.mk .unknownOrigin true false false false false false).assessors == [.ecdc, .ema]

-- Art. 20(4): received Thursday 09:00, published Friday 09:00: on time; received 09:30: too late
#guard receivedBeforePublication false (minuteOf ⟨2026, 12, 10⟩ 9 0) (minuteOf ⟨2026, 12, 11⟩ 9 0)
#guard !receivedBeforePublication false (minuteOf ⟨2026, 12, 10⟩ 9 30) (minuteOf ⟨2026, 12, 11⟩ 9 0)
#guard receivedBeforePublication true (minuteOf ⟨2026, 12, 11⟩ 9 0) (minuteOf ⟨2026, 12, 11⟩ 9 0)

-- Art. 21(2), (3): prior information, or prompt information upon adoption if urgent
#guard informTiming false == .beforeAdoption
#guard informTiming true == .uponAdoption

-- Art. 22(2): a proportionate recommendation shared 30 hours before publication
def masks : Recommendation :=
  ⟨true, true, true, false, minuteOf ⟨2026, 12, 10⟩ 6 0, minuteOf ⟨2026, 12, 11⟩ 12 0⟩
#guard masks.valid
#guard !({ masks with proportionate := false }).valid
#guard !({ masks with receivedAt := minuteOf ⟨2026, 12, 11⟩ 6 0 }).valid
#guard ({ masks with receivedAt := minuteOf ⟨2026, 12, 11⟩ 6 0, urgent := true }).valid

-- Art. 23: recognition of a pandemic after expert opinions and WHO liaison
def pandemic : RecognitionFacts := ⟨mysteryPheic, true, true, true⟩
#guard pandemic.mayRecognise
#guard !({ pandemic with whoLiaised := false }).mayRecognise
#guard !({ pandemic with threat := otherPheic }).mayRecognise
#guard mustTerminate true false
#guard !mustTerminate true true

-- Art. 23(4), Art. 29: urgency procedure only for recognition; no opinion, no adoption
#guard procedures .recognition true == [.examination, .immediatelyApplicable]
#guard procedures .termination true == [.examination]
#guard procedures .recognition false == [.examination]
#guard examinationAdopts (some true)
#guard !examinationAdopts none
#guard !examinationAdopts (some false)

-- Art. 25: effects enabled only by a recognition
#guard (enabledEffects true).length == 4
#guard (enabledEffects false).isEmpty
#guard advisoryPermanentObservers == [.ecdc, .ema]

-- Art. 28(4): posted 1 December 2026, erased by 15 December 2026 at the latest
#guard erasedInTime ⟨2026, 12, 1⟩ ⟨2026, 12, 15⟩
#guard !erasedInTime ⟨2026, 12, 1⟩ ⟨2026, 12, 16⟩
-- Art. 28(2): only Member States involved in the contact tracing
#guard recipientsLawful [1, 4, 7] [4, 7]
#guard !recipientsLawful [1, 4, 7] [4, 9]

-- Art. 31(6): notified 15 January 2026; two months end Sunday 15 March, so Monday 16 March;
-- extended, 15 May 2026 (a Friday)
#guard objectionPeriodEnd [] ⟨2026, 1, 15⟩ false == ⟨2026, 3, 16⟩
#guard objectionPeriodEnd [] ⟨2026, 1, 15⟩ true == ⟨2026, 5, 15⟩

-- Art. 33: evaluations by 31 December 2024, 2029, 2034
#guard evaluationDue 0 == ⟨2024, 12, 31⟩
#guard evaluationDue 1 == ⟨2029, 12, 31⟩
#guard evaluationDue 2 == (evaluationDue 0).addMonths 120

end EuLaw.Health.CrossBorderThreats.Tests
