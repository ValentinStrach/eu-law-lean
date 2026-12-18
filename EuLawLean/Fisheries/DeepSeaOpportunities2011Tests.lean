import EuLawLean.Fisheries.DeepSeaOpportunities2011

/-! Concrete cases for Regulation 1225/2010. -/

open EuLaw.Fisheries.DeepSeaOpportunities2011
open EuLaw.Time

-- Arts. 1 and 2: the years, the waters and the TAC.
#guard years == [2011, 2012]
#guard euWaters true true == false
#guard isTac true false == false
#guard internationalWaters true == true

-- Arts. 4 to 6: exceptions, analytical quotas, landing condition.
#guard allocationExceptions.length == 5
#guard allAnalytical == true
#guard mayRetain false true == false

-- Art. 7: the two-year period.
#guard appliesFrom.addMonths 24 == ⟨2013, 1, 1⟩
