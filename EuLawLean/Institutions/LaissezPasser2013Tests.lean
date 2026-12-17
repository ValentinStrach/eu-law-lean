import EuLawLean.Institutions.LaissezPasser2013

/-!
# Regulation (EU) No 1417/2013: tests

Worked cases for `LaissezPasser2013.lean`.
-/

namespace EuLaw.Institutions.LaissezPasser2013Tests

open EuLaw.Time EuLaw.Institutions.LaissezPasser2013

#guard inScope.length == 4
#guard mayIssue .member false false
#guard mayIssue .servant false false
#guard !mayIssue .specialApplicant true false
#guard !mayIssue .specialApplicant false true
#guard mayIssue .specialApplicant true true
#guard biometricFeatures.length == 2
#guard officialLanguages.length == 24
#guard "Irish" ∈ officialLanguages
#guard "Turkish" ∉ officialLanguages
#guard minValidityMonths == 12
#guard maxValidityMonths == 72
#guard validityAccepted 12
#guard !validityAccepted 11
#guard validityAccepted 72
#guard !validityAccepted 73
#guard fingerprintOutcome true false false == .exempted
#guard fingerprintOutcome false true true == .temporaryLaissezPasser
#guard fingerprintOutcome false true false == .otherFingers
#guard fingerprintOutcome false false false == .otherFingers
#guard temporaryCap == 12
#guard biometricPurposes.length == 2
#guard securityDecisions.length == 6
#guard committeeBaseArticle == 6
#guard advisoryProcedureArticle == 4
#guard implementingCases.length == 4
#guard transitionalStart == (⟨2014, 1, 1⟩ : Date)
#guard transitionalStart < transitionalEnd
#guard repealDate.toDays == transitionalEnd.toDays + 1
#guard oldLpValidOn transitionalEnd
#guard !oldLpValidOn repealDate
#guard publication == (⟨2013, 12, 28⟩ : Date)
#guard entryOn publication == (⟨2014, 1, 1⟩ : Date)
#guard entryOn publication == transitionalStart

end EuLaw.Institutions.LaissezPasser2013Tests
