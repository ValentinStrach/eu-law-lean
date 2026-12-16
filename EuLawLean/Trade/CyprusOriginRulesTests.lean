import EuLawLean.Trade.CyprusOriginRules

/-!
# Tests for Regulation (EEC) No 3202/90: EEC-Cyprus origin rules decision

Concrete cases: the phrase counts, the retroactive span and the transitional rule.
-/

namespace EuLaw.Trade.CyprusOriginRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Decision, Art. 1: the phrases and the words.
#guard retroactivePhrases.length == 9
#guard duplicateWords.length == 8
#guard accedingStates == ["Spain", "Portugal"]

-- Retroactivity.
#guard effectDate == ⟨1988, 1, 1⟩
#guard decidedOn == ⟨1990, 10, 22⟩
#guard published == ⟨1990, 11, 7⟩
#guard entryDate == ⟨1990, 11, 7⟩

-- Decision, Art. 1(3): the transitional rule.
#guard transitionalApplies true true == true
#guard transitionalApplies false true == false

end EuLaw.Trade.CyprusOriginRules
