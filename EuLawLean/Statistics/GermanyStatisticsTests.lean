import EuLawLean.Statistics.GermanyStatistics

/-!
# Tests for Directive 90/653/EEC: German statistics

Concrete cases: the amended Directives, the two deadlines and the addressees.
-/

namespace EuLaw.Statistics.GermanyStatistics

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the transport Directives and the first deadline.
#guard transportDirectives.length == 3
#guard communicatedBy ⟨1990, 12, 31⟩ == true
#guard communicatedBy ⟨1991, 1, 1⟩ == false
#guard railInformation.length == 2

-- Art. 2: the energy items and the later deadline.
#guard energyItems.length == 2
#guard secondDeadline == ⟨1992, 7, 1⟩

-- Art. 3: the amendable items.
#guard amendableItems.length == 3

-- Art. 4: the addressees.
#guard addressees == "Member States"
#guard obligedState == "Federal Republic of Germany"

end EuLaw.Statistics.GermanyStatistics
