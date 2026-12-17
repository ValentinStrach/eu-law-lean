import EuLawLean.Institutions.AccessionRecruitment2004

/-!
# Regulation (EC, Euratom) No 401/2004: tests

Worked cases for `AccessionRecruitment2004.lean`.
-/

namespace EuLaw.Institutions.AccessionRecruitment2004Tests

open EuLaw.Time EuLaw.Institutions.AccessionRecruitment2004

#guard accedingStates.length == 10
#guard "Cyprus" ∈ accedingStates
#guard "Greece" ∉ accedingStates
#guard !appointmentAllowed ⟨2004, 4, 30⟩
#guard appointmentAllowed ⟨2004, 5, 1⟩
#guard accessionDate < temporaryEnd
#guard withinTemporaryPeriod ⟨2010, 12, 31⟩
#guard !withinTemporaryPeriod ⟨2011, 1, 1⟩
#guard derogatedProvisions.length == 7
#guard !competitionRequired .a1
#guard competitionRequired .other
#guard existingLanguages + newLanguages == 20
#guard publication == (⟨2004, 3, 5⟩ : Date)
#guard entryOn publication == (⟨2004, 3, 9⟩ : Date)
#guard (⟨2004, 3, 8⟩ : Date).toDays == publication.toDays + 3
#guard entryOn publication < accessionDate

end EuLaw.Institutions.AccessionRecruitment2004Tests
