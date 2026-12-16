import EuLawLean.Institutions.Eurofound

/-!
# Tests for Regulation (EU) 2019/127: Eurofound

Concrete cases: the Management Board arithmetic at 27 Member States, the voting
thresholds, the meeting and term figures and the entry date.
-/

namespace EuLaw.Institutions.Eurofound

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 4: the Board arithmetic.
#guard boardMembers 27 == 85
#guard votingMembers 27 == 84
#guard boardMembers 28 == 88
#guard votingMembers 28 == 87

-- Arts. 7 to 9: the voting thresholds.
#guard majorityNeeded 84 == 43
#guard twoThirdsNeeded 84 == 56
#guard thirdRequest 84 == 28
#guard majorityNeeded 85 == 43
#guard twoThirdsNeeded 85 == 57

-- Arts. 7 and 10: offices, sizes and terms.
#guard boardOffices == 4
#guard execBoardSize == 8
#guard execMeetingsPerYear == 3
#guard directorTermYears == 5

-- Art. 19: the assessment date.
#guard directorAssessmentBy ⟨2024, 2, 29⟩ == ⟨2029, 2, 28⟩

-- Art. 37: entry into force twenty days after publication of 31 January 2019.
#guard entryDate == ⟨2019, 2, 20⟩

end EuLaw.Institutions.Eurofound
