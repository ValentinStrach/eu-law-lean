import EuLawLean.ExternalRelations.TurkeyCustomsUnion2000

/-!
# Regulation (EC) No 764/2000: tests

Worked cases for `TurkeyCustomsUnion2000.lean`.
-/

namespace EuLaw.ExternalRelations.TurkeyCustomsUnion2000Tests

open EuLaw.Time EuLaw.ExternalRelations.TurkeyCustomsUnion2000

#guard amountCents == 3 * 500000000
#guard financingYears.length == 3
#guard beneficiaries.length == 9
#guard decisionArticles.length == 2
#guard inTime (quarterlyDeadline 2000) ⟨2001, 3, 31⟩
#guard !inTime (quarterlyDeadline 2000) ⟨2001, 4, 1⟩
#guard assessmentDeadline < financingEnd
#guard entryOn publication == (⟨2000, 5, 4⟩ : Date)
#guard entryOn publication < assessmentDeadline

end EuLaw.ExternalRelations.TurkeyCustomsUnion2000Tests
