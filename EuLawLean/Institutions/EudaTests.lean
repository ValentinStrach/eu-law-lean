import EuLawLean.Institutions.Euda

/-!
# Tests for Regulation (EU) 2023/1322: EUDA

Concrete cases: the Board arithmetic, the majority threshold, the risk-assessment
deadlines, the Director's term limits and the dates of Art. 63.
-/

namespace EuLaw.Institutions.Euda

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 23 and 27: members and majority.
#guard votingMembers 27 == 31
#guard votingMembers 28 == 32
#guard nonVotingMembers 3 == 3
#guard majorityNeeded 31 == 16
#guard majorityNeeded 32 == 17

-- Arts. 9 and 10: the deadlines.
#guard commissionReactionDays == 14
#guard riskAssessmentDays == 42
#guard riskAssessmentDeadline ⟨2028, 2, 1⟩ == ⟨2028, 3, 14⟩

-- Art. 30: the Director's term.
#guard directorTermYears == 5
#guard extensionOk 5 == true
#guard extensionOk 6 == false

-- Art. 63: entry into force and application.
#guard entryDate == ⟨2023, 7, 1⟩
#guard appliesFrom == ⟨2024, 7, 2⟩

end EuLaw.Institutions.Euda
