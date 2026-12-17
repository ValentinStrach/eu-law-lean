import EuLawLean.Fisheries.GreenlandDeadline2012

/-!
# Regulation (EU) No 972/2012: tests

Worked cases for `GreenlandDeadline2012.lean`.
-/

namespace EuLaw.Fisheries.GreenlandDeadline2012Tests

open EuLaw.Time EuLaw.Institutions.AccessToDocuments
  EuLaw.Fisheries.GreenlandDeadline2012

#guard otherMemberStateMayApply false
#guard !otherMemberStateMayApply true
#guard addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 10 == (⟨2000, 1, 17⟩ : Date).toDays
#guard monthBefore annexDate == (⟨2013, 5, 1⟩ : Date)
#guard entryOn publication == (⟨2012, 10, 26⟩ : Date)
#guard entryOn publication < appliesFrom

end EuLaw.Fisheries.GreenlandDeadline2012Tests
