import EuLawLean.Social.Workplace

/-!
# Tests for Directive 89/654/EEC: the workplace

Concrete cases: the new/existing Annex assignment, the existing-workplaces deadline, the
delegation dates and the transposition asymmetry for Greece.
-/

namespace EuLaw.Social.Workplace

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 3 to 5: the Annex assignment.
#guard annexFor .newWorkplace == "Annex I"
#guard annexFor .existingWorkplace == "Annex II"

-- Art. 4: the existing-workplaces deadline.
#guard existingWorkplacesDeadline == ⟨1996, 1, 1⟩

-- Art. 9a: the delegation dates.
#guard delegationEnd == ⟨2024, 7, 26⟩
#guard reportDeadline == ⟨2023, 10, 26⟩
#guard oppositionDeadline == ⟨2024, 4, 26⟩

-- Art. 10: the transposition dates, Greece apart.
#guard transposedBy false ⟨1992, 12, 31⟩ == true
#guard transposedBy false ⟨1993, 1, 1⟩ == false
#guard transposedBy true ⟨1994, 12, 31⟩ == true
#guard transposedBy true ⟨1995, 1, 1⟩ == false

end EuLaw.Social.Workplace
