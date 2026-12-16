import EuLawLean.Institutions.Cepol

/-!
# Tests for Regulation (EU) 2015/2219: CEPOL

Concrete cases: the Management Board arithmetic, the two-thirds threshold, the
Director's term limits, the evaluation cycle and the dates of Art. 42.
-/

namespace EuLaw.Institutions.Cepol

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 8 and Art. 11: members and majorities.
#guard boardMembers 27 == 28
#guard boardMembers 28 == 29
#guard majorityNeeded 28 == 15
#guard twoThirdsNeeded 28 == 19
#guard twoThirdsNeeded 29 == 20

-- Art. 23: the Director's terms.
#guard directorTermYears == 4
#guard maxTermYears == 8
#guard extensionOk 4 == true
#guard extensionOk 5 == false

-- Art. 32: the evaluation cycle.
#guard evaluationCycleYears == 5
#guard evaluationDates.length == 3

-- Art. 42: entry into force on 24 December 2015, application 1 July 2016.
#guard entryDate == ⟨2015, 12, 24⟩
#guard appliesFrom == ⟨2016, 7, 1⟩

end EuLaw.Institutions.Cepol
