import EuLawLean.Institutions.Cedefop

/-!
# Tests for Regulation (EU) 2019/128: Cedefop

Concrete cases: the Management Board arithmetic at 27 Member States, the voting
thresholds, the Director's term limits and the entry date.
-/

namespace EuLaw.Institutions.Cedefop

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 4: the Board arithmetic.
#guard boardMembers 27 == 85
#guard votingMembers 27 == 84
#guard boardMembers 28 == 88

-- Arts. 7 to 9: the voting thresholds.
#guard majorityNeeded 84 == 43
#guard twoThirdsNeeded 84 == 56
#guard thirdRequest 84 == 28
#guard majorityNeeded 85 == 43
#guard twoThirdsNeeded 85 == 57

-- Arts. 7, 10 and 18: offices, sizes, terms.
#guard boardOffices == 4
#guard execBoardSize == 8
#guard execMeetingsPerYear == 3
#guard directorTermYears == 5
#guard maxTermYears == 10
#guard extensionOk 5 == true
#guard extensionOk 6 == false

-- Art. 18: the assessment date, leap-day case.
#guard assessmentBy ⟨2028, 2, 29⟩ == ⟨2033, 2, 28⟩

-- Art. 36: entry into force twenty days after publication of 31 January 2019.
#guard entryDate == ⟨2019, 2, 20⟩

end EuLaw.Institutions.Cedefop
