import EuLawLean.Energy.ForwardCapacity

/-!
# Tests for Regulation (EU) 2016/1719: forward capacity allocation

Concrete cases: the right types, the option and obligation payoffs, the cap and the dates.
-/

namespace EuLaw.Energy.ForwardCapacity

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 32 to 34: the right types and the nomination.
#guard rightTypes.length == 3
#guard mayNominate .physical == true
#guard mayNominate .ftrOption == false
#guard optionPayoff 100 90 == 0
#guard optionPayoff 100 130 == 30
#guard obligationGain 100 130 == 30
#guard obligationLoss 100 90 == 10

-- Art. 54: the cap.
#guard cappedVolume 150 100 == 100
#guard cappedVolume 80 100 == 80

-- Arts. 26, 51 and 64: the dates.
#guard entryDate == ⟨2016, 10, 17⟩
#guard allocationRulesDeadline == ⟨2017, 4, 17⟩
#guard biennialReportDeadline == ⟨2018, 10, 17⟩

end EuLaw.Energy.ForwardCapacity
