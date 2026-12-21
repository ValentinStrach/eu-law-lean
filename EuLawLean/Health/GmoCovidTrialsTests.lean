import EuLawLean.Health.GmoCovidTrials

/-!
# Tests for the GMO COVID-19 clinical trials Regulation

Concrete cases for Regulation (EU) 2020/1043, checked with `#guard`.
-/

namespace EuLaw.Health.GmoCovidTrials

open EuLaw.Time

-- Art. 5: entry into force on 18 July 2020, the day after the OJ of 17 July 2020.
#guard entryDate == ⟨2020, 7, 18⟩

-- Art. 2(1): storage is exempt in an authorised trial, manufacturing is not.
#guard noPriorAssessment ⟨true, true, true, true, true⟩ .storage == true
#guard noPriorAssessment ⟨true, true, true, true, true⟩ .manufacturing == false
#guard noPriorAssessment ⟨false, true, true, true, true⟩ .storage == false

-- Art. 2(3): no consent copy for a GMO COVID-19 product, one for a non-GMO product.
#guard needsConsentCopy ⟨true, true, true, true, true⟩ == false
#guard needsConsentCopy ⟨true, false, true, true, true⟩ == true

-- Art. 3(1): supply is exempt under a temporary authorisation, manufacturing is not.
#guard supplyExempt ⟨true, true, true, true, true⟩ (some .temporaryAuthorisation) .supply == true
#guard supplyExempt ⟨true, true, true, true, true⟩ (some .temporaryAuthorisation) .manufacturing == false

-- Art. 3(2): an infeasible measure imposes nothing, a feasible one not taken fails.
#guard memberStateDutyMet false false == true
#guard memberStateDutyMet true false == false

-- Art. 4(1): the Regulation applies with either condition and ends with both.
#guard appliesWhile true false == true
#guard appliesWhile false false == false

-- Art. 4(3): after the notice, a trial authorised only afterwards cannot support an
-- application; one authorised before it can.
#guard maySupportMA ⟨true, true, true, true, false⟩ true == false
#guard maySupportMA ⟨true, true, true, true, true⟩ true == true

-- Art. 2(2): an exempt trial may still have taken no environmental measure.
#guard sponsorDutyMet ⟨true, true, true, false, true⟩ == false

end EuLaw.Health.GmoCovidTrials
