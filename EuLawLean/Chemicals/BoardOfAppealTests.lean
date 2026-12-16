import EuLawLean.Chemicals.BoardOfAppeal

/-!
# Tests: Regulation (EC) No 1238/2007 on the Board of Appeal qualifications

Concrete cases for the technical and legal qualifications (Art. 1(2) and (3)), the Chairman
rule and the composition of the Board (Art. 1(1)), and entry into force (Art. 2).
-/

namespace EuLaw.Chemicals.BoardOfAppeal

open EuLaw.Time

/-! ## Art. 1(2): technical qualification -/

#guard experienceQualifies { qualification := .technical, experience := [] } == false
#guard experienceQualifies { qualification := .technical, experience := [.other] } == false
#guard experienceQualifies
    { qualification := .technical, experience := [.hazardAssessment] } == true
#guard experienceQualifies
    { qualification := .technical, experience := [.exposureAssessment, .other] } == true

#guard technicallyQualified
    { qualification := .technical, universityDegree := true, experience := [.riskManagement] } ==
  true
#guard technicallyQualified
    { qualification := .technical, universityDegree := false,
      experience := [.riskManagement] } == false
#guard technicallyQualified
    { qualification := .technical, universityDegree := true, experience := [] } == false

/-! ## Art. 1(3): legal qualification -/

#guard legallyQualified
    { qualification := .legal, lawGraduate := true, communityLawExperience := true } == true
#guard legallyQualified { qualification := .legal, lawGraduate := true } == false
#guard legallyQualified { qualification := .legal, communityLawExperience := true } == false

-- A legal member with technical credentials is judged on the legal ones.
#guard qualified
    { qualification := .legal, universityDegree := true,
      experience := [.riskManagement] } == false

/-! ## Art. 1(1): Chairman and composition -/

#guard boardEligible
    { qualification := .technical, universityDegree := true,
      experience := [.hazardAssessment], chairman := true } == false
#guard boardEligible
    { qualification := .legal, lawGraduate := true, communityLawExperience := true,
      chairman := true } == true
#guard boardEligible
    { qualification := .legal, lawGraduate := true, communityLawExperience := true } == true

#guard boardHasBoth [] == false
#guard boardHasBoth
    [{ qualification := .legal, lawGraduate := true, communityLawExperience := true }] == false
#guard boardHasBoth
    [{ qualification := .technical, universityDegree := true, experience := [.riskManagement] },
      { qualification := .legal, lawGraduate := true,
        communityLawExperience := true }] == true

/-! ## Art. 2: entry into force on the day of publication -/

#guard published.toDays == (⟨2007, 10, 24⟩ : Date).toDays
#guard (entryOn published).toDays == published.toDays

end EuLaw.Chemicals.BoardOfAppeal
