import EuLawLean.Statistics.AdultEducationSurvey

/-! Tests for Implementing Regulation (EU) 2021/861 on the adult education survey. -/

namespace EuLaw.Statistics.AdultEducationSurvey

open EuLaw.Time

-- Art. 4: target population.
#guard inAgeRange 18 == true
#guard inAgeRange 69 == true
#guard inAgeRange 17 == false
#guard inAgeRange 70 == false
#guard privateHousehold true == true

-- Art. 5: reference periods.
#guard referenceMonths == 12
#guard completedYears 2000 2026 == 26

-- Art. 7: sample selection.
#guard selectedActivities 6 == 5
#guard selectedActivities 4 == 4
#guard detailedActivities 3 == 2
#guard detailedActivities 1 == 1

-- Art. 8: survey periods.
#guard surveyPeriodYears == 6
#guard interviewStart == ⟨2022, 7, 1⟩
#guard interviewEnd == ⟨2023, 3, 31⟩
#guard fieldworkValid 6 == true
#guard fieldworkValid 7 == false

end EuLaw.Statistics.AdultEducationSurvey
