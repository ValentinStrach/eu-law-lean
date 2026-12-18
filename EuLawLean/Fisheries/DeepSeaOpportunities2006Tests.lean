import EuLawLean.Fisheries.DeepSeaOpportunities2006

/-! Concrete cases for Regulation 2015/2006. -/

open EuLaw.Fisheries.DeepSeaOpportunities2006
open EuLaw.Time

-- Arts. 1 and 4: the years and the allocation exceptions.
#guard years == [2007, 2008]
#guard allocationExceptions.length == 5

-- Arts. 5 and 6: flexibility and landing conditions.
#guard art5_2Applies == false
#guard mayLand false == false
#guard countsAgainstQuota true == false

-- Art. 7: the protection areas and the transit speed.
#guard protectionAreas.length == 3
#guard speedOk 8 == true
#guard speedOk 7 == false

-- Art. 8: the application date.
#guard appliesFrom.addMonths 24 == ⟨2009, 1, 1⟩
