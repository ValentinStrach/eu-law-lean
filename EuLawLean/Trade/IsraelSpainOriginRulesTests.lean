import EuLawLean.Trade.IsraelSpainOriginRules

/-!
# Tests for Regulation (EEC) No 2230/91: EEC-Israel origin rules after the Spain and
Portugal accession

Concrete cases: the language lists, the six-month transitional deadline, the overseas
territories rule and the dates.
-/

namespace EuLaw.Trade.IsraelSpainOriginRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Decision, Art. 1: the lists.
#guard retroactivePhrases.length == 9
#guard duplicateWords.length == 8
#guard retroactivePhrases.contains "issued retrospectively" == true

-- Decision, Art. 31: the six months.
#guard transitionalDeadline == ⟨1992, 7, 1⟩
#guard submittedInTime ⟨1992, 7, 1⟩ == true
#guard submittedInTime ⟨1992, 7, 2⟩ == false

-- Decision, Arts. 33 and 34: the overseas territories.
#guard communityCovers true == false
#guard communityCovers false == true
#guard canaryOriginating false true true == true
#guard canaryOriginating false true false == false
#guard (israelBoxes ++ canaryBoxes).length == 4

-- Regulation, Art. 2: the dates.
#guard entryDate == ⟨1991, 7, 31⟩
#guard appliesFrom == ⟨1992, 1, 1⟩

end EuLaw.Trade.IsraelSpainOriginRules
