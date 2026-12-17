import EuLawLean.Institutions.CroatiaAccessionRecruitment2012

/-!
# Regulation (EU) No 1216/2012: tests

Worked cases for `CroatiaAccessionRecruitment2012.lean`.
-/

namespace EuLaw.Institutions.CroatiaAccessionRecruitment2012Tests

open EuLaw.Time EuLaw.Institutions.CroatiaAccessionRecruitment2012

#guard accessionDate == (⟨2013, 7, 1⟩ : Date)
#guard accessionDate < temporaryEnd
#guard accessionDate.addMonths 60 == (⟨2018, 7, 1⟩ : Date)
#guard withinTemporaryPeriod ⟨2018, 6, 30⟩
#guard !withinTemporaryPeriod ⟨2018, 7, 1⟩
#guard derogatedProvisions.length == 6
#guard "Art. 27" ∈ derogatedProvisions
#guard seniorGrades.length == 3
#guard allowedBases.length == 3
#guard bases2004.length < allowedBases.length
#guard publication == (⟨2012, 12, 20⟩ : Date)
#guard entryOn publication == (⟨2012, 12, 21⟩ : Date)
#guard entryOn publication < accessionDate

end EuLaw.Institutions.CroatiaAccessionRecruitment2012Tests
