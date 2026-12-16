import EuLawLean.Agriculture.VoluntaryModulation

/-!
# Tests for Regulation (EC) No 378/2007: voluntary modulation

Concrete cases: the 20 % maximum, the single-rate rule, the deduction floor and the final
rate, the modulation window and the dates.
-/

namespace EuLaw.Agriculture.VoluntaryModulation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1(4): the maximum and the single rate.
#guard rateOk 0 == true
#guard rateOk 2000 == true
#guard rateOk 2001 == false
#guard singleRateOk [] == true
#guard singleRateOk [1500] == true
#guard singleRateOk [1500, 1200] == false

-- Art. 1(5): the deduction and the final rate.
#guard deductionBp 800 == 300
#guard deductionBp 500 == 0
#guard deductionBp 0 == 0
#guard finalRateBp 1500 800 == 1200
#guard finalRateBp 200 1000 == 0
#guard finalRateBp 2000 300 == 2000

-- Art. 1(1): the window.
#guard inModulationWindow 2007 == true
#guard inModulationWindow 2009 == true
#guard inModulationWindow 2012 == true
#guard inModulationWindow 2013 == false
#guard inModulationWindow 2006 == false

-- Arts. 2 and 9: the dates.
#guard communicationDeadline == ⟨2007, 6, 12⟩
#guard entryDate == ⟨2007, 4, 12⟩

end EuLaw.Agriculture.VoluntaryModulation
