import EuLawLean.Institutions.AccessionRecruitment2007

/-!
# Regulation (EC, Euratom) No 1760/2006: tests

Worked cases for `AccessionRecruitment2007.lean`.
-/

namespace EuLaw.Institutions.AccessionRecruitment2007Tests

open EuLaw.Time EuLaw.Institutions.AccessionRecruitment2007

#guard accedingStates.length == 2
#guard "Romania" ∈ accedingStates
#guard !appointmentAllowed ⟨2006, 12, 31⟩
#guard appointmentAllowed ⟨2007, 1, 1⟩
#guard accessionDate < temporaryEnd
#guard withinTemporaryPeriod ⟨2011, 12, 31⟩
#guard !withinTemporaryPeriod ⟨2012, 1, 1⟩
#guard derogatedProvisions.length == 6
#guard !competitionRequired .ad16
#guard competitionRequired .other
#guard publication == (⟨2006, 12, 1⟩ : Date)
#guard entryOn publication == (⟨2006, 12, 2⟩ : Date)
#guard entryOn publication < accessionDate

end EuLaw.Institutions.AccessionRecruitment2007Tests
