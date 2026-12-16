import EuLawLean.Trade.MaltaOriginRules

/-!
# Tests for Regulation (EEC) No 2174/90: EEC-Malta origin rules after the Spain and
Portugal accession

Concrete cases: the language lists, the six-month deadline (before publication), the
retroactivity and the Canary Islands clause.
-/

namespace EuLaw.Trade.MaltaOriginRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Decision, Art. 1: the lists.
#guard retroactivePhrases.length == 9
#guard duplicateWords.length == 8
#guard retroactivePhrases.contains "EKDOTHEN EK TON YSTEPON"

-- Decision, Art. 1(3): the six months from 1 April 1989.
#guard transitionalDeadline == ⟨1989, 10, 1⟩
#guard submittedInTime ⟨1989, 10, 1⟩ == true
#guard submittedInTime ⟨1989, 10, 2⟩ == false

-- Regulation, Art. 2: the dates.
#guard published == ⟨1990, 7, 28⟩
#guard entryDate == ⟨1990, 7, 28⟩
#guard appliesFrom == ⟨1989, 4, 1⟩

-- Decision, Art. 1(4): the Canary Islands clause.
#guard communityCovers true == false
#guard communityCovers false == true

end EuLaw.Trade.MaltaOriginRules
