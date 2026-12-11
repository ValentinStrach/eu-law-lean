import EuLawLean.CriminalProcedure.LegalAid

/-!
# Directive (EU) 2016/1919: tests

Worked cases for `LegalAid.lean`. The cases are invented and typical of the situations the
Directive addresses (a suspect in police custody, a shoplifting fine before a municipal
authority, a requested person arrested under a European arrest warrant). Time points are hours
since the arrest.
-/

namespace EuLaw.CriminalProcedure.LegalAidTests

open EuLaw.Time EuLaw.CriminalProcedure.LegalAid
open EuLaw.CriminalProcedure.AccessToLawyer (MinorOffence Forum InvestigativeAct)

/-! ## Art. 2: scope -/

-- Art. 2(1)(a): a burglary suspect in police custody is in scope.
#guard custodySuspect.inScope .broad

-- Art. 2(1)(c): a suspect at liberty summoned to an identity parade.
def paradeSuspect : Situation := { custodySuspect with deprivedOfLiberty := false, attends := some .identityParade }
#guard paradeSuspect.inScope .broad

-- Art. 2(1)(c): another act is covered only where national law extends access to it.
def searchSuspect : Situation := { paradeSuspect with attends := some .other }
#guard !searchSuspect.inScope .broad
#guard ({ searchSuspect with nationalExtension := true } : Situation).inScope .broad

-- Art. 2(1): at liberty, no mandatory lawyer and no act: outside.
def freeSuspect : Situation := { custodySuspect with deprivedOfLiberty := false }
#guard !freeSuspect.inScope .broad

-- Art. 2(1)(b): a mandatory defence lawyer under national law brings the person in.
#guard ({ freeSuspect with lawyerRequired := true } : Situation).inScope .broad

-- Art. 2(4)(a): a shoplifting fine before a municipal authority, appealable to a criminal court.
def shopliftingFine : Situation := { freeSuspect with minor := .nonCriminalAuthority, lawyerRequired := true }
#guard !shopliftingFine.inScope .broad
#guard ({ shopliftingFine with forum := .criminalCourt } : Situation).inScope .broad

-- Art. 2(4), last subparagraph: a detention decision brings back the Directive.
#guard ({ shopliftingFine with deprivedOfLiberty := true, detentionDecision := true } : Situation).inScope .broad

-- Art. 2(4): police custody for a minor offence, no detention decision: depends on the reading.
#guard minorOffenceCustody.inScope .broad
#guard !minorOffenceCustody.inScope .strict
#guard ({ minorOffenceCustody with detained := true } : Situation).inScope .strict

-- Art. 2(1): before the person is made aware of the suspicion, nothing applies.
#guard !({ custodySuspect with phase := .beforeAwareness } : Situation).inScope .broad

-- Art. 2(2): requested persons upon arrest in the executing State.
#guard appliesEAW true
#guard !appliesEAW false

/-! ## Art. 4: means test and merits test -/

-- A suspect in police custody, lacking resources, minor case, negative merits assessment.
def poorCustody : Applicant := ⟨true, false, false, false, true⟩

-- Art. 4(4)(b), broad reading: police custody meets the merits test.
#guard meritsMet .broad poorCustody
#guard !meritsMet .strict poorCustody
#guard entitled .both .broad poorCustody
#guard !entitled .both .strict poorCustody

-- Art. 4(4)(a): brought before the investigating judge on a detention request.
def beforeJudge : Applicant := { poorCustody with deprivedOfLiberty := false, beforeDetentionCourt := true }
#guard meritsMet .strict beforeJudge
#guard entitled .meritsOnly .strict beforeJudge

-- Art. 4(4) deems only the merits test met: a wealthy detained person under a means test.
#guard !entitled .meansOnly .broad detainedWithResources
#guard !entitled .both .broad detainedWithResources
#guard entitled .meritsOnly .broad detainedWithResources
#guard entitled .noTest .broad detainedWithResources

-- Art. 4(1) and (4): at liberty, lacking resources, a serious and complex fraud case.
def fraudSuspect : Applicant := ⟨true, true, false, false, false⟩
#guard entitled .both .strict fraudSuspect
-- Same suspect, a minor case with a negative merits assessment.
#guard !entitled .both .strict { fraudSuspect with interestsOfJustice := false }
#guard entitled .meansOnly .strict { fraudSuspect with interestsOfJustice := false }

-- Art. 4(5): questioning planned at hour 6, an identity parade at hour 20.
#guard grantTimely (some 6) (some 20) (some 3)
#guard !grantTimely (some 6) (some 20) (some 6)
#guard !grantTimely (some 6) (some 20) (some 10)
#guard !grantTimely (some 6) none none
-- No questioning and no act planned: no deadline yet.
#guard grantTimely none none none
-- Art. 4(5): without undue delay as well.
#guard art4_5Compliant true (some 6) none (some 1)
#guard !art4_5Compliant false (some 6) none (some 1)
-- C-530/23, point 1: vulnerability ascertained before questioning.
#guard vulnerabilityCheckTimely (some 6) none (some 2)
#guard !vulnerabilityCheckTimely (some 6) none none

-- Art. 4(6): legal aid only for the proceedings in which it was granted.
#guard purposeOk 1 1
#guard !purposeOk 1 2

/-! ## Art. 5: European arrest warrant proceedings -/

-- Art. 5(1): arrest at hour 0, surrender at hour 240.
#guard executingCovers 0 (.surrendered 240) 100
#guard executingCovers 0 (.surrendered 240) 240
#guard !executingCovers 0 (.surrendered 240) 241
#guard executingCovers 0 .pending 1000
#guard !executingCovers 0 (.refusalFinal 300) 400

-- Art. 5(3): means test only; a wealthy person gets nothing where a means test applies.
#guard executingAidDue true true poorCustody
#guard !executingAidDue true true detainedWithResources
#guard executingAidDue true false detainedWithResources

-- Art. 5(2): issuing-State lawyer for an EAW issued to prosecute.
def prosecutionEAW : IssuingCase := ⟨.prosecution, true, true⟩
#guard issuingAidDue prosecutionEAW true poorCustody
#guard !issuingAidDue { prosecutionEAW with purpose := .sentence } true poorCustody
#guard !issuingAidDue { prosecutionEAW with appointsIssuingLawyer := false } true poorCustody
#guard !issuingAidDue { prosecutionEAW with necessary := false } false poorCustody

/-! ## Arts. 6 to 9 -/

-- Art. 6(2): a partial refusal notified only orally does not comply.
def partialRefusal : Decision := ⟨true, true, true, .refusedInPart, false⟩
#guard !partialRefusal.compliant
#guard ({ partialRefusal with informedInWriting := true } : Decision).compliant
#guard ({ partialRefusal with outcome := .granted } : Decision).compliant
#guard !({ partialRefusal with outcome := .granted, withoutUndueDelay := false } : Decision).compliant

-- Art. 7(4): replacement on request where the circumstances justify it.
#guard replacementDue true true
#guard !replacementDue true false
#guard !replacementDue false true

-- Art. 8 with C-530/23, point 2.
#guard mustBeReasonedAndChallengeable .refusalToVulnerable
#guard mustBeReasonedAndChallengeable .vulnerabilityAssessment
#guard remedyDue true

-- Art. 9: vulnerable persons.
#guard !art9Compliant true false
#guard art9Compliant false false

/-! ## Arts. 10, 12 and 13: dates -/

-- Art. 13: published 4 November 2016, in force 24 November 2016.
#guard entryIntoForce == ⟨2016, 11, 24⟩
#guard transpositionDeadline == ⟨2019, 5, 5⟩
-- Art. 10: data in 2021, 2024, 2027; reports in 2022, 2025, 2028.
#guard dataDue 2 == ⟨2027, 5, 5⟩
#guard reportDue 1 == ⟨2025, 5, 5⟩

end EuLaw.CriminalProcedure.LegalAidTests
