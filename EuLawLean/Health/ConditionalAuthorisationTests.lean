import EuLawLean.Health.ConditionalAuthorisation

/-!
# Tests for the conditional marketing authorisation

Concrete cases for Commission Regulation (EC) No 507/2006, checked with `#guard`.
-/

namespace EuLaw.Health.ConditionalAuthorisation

open EuLaw.Time EuLaw.Time.Reg1182_71

-- Art. 13: from the OJ of 30 March 2006, entry into force on 2 April 2006.
#guard entryDate == ⟨2006, 4, 2⟩

-- Art. 6(3): the 90-day opinion period from 3 April 2006 ends on 3 July 2006, since the
-- 90th day, 2 July, is a Sunday.
#guard periodEndDate [] ⟨2006, 4, 3⟩ (.days 90) == ⟨2006, 7, 3⟩

-- Art. 6(3): from 22 December 2006 the opinion is due on 22 March 2007.
#guard periodEndDate [] ⟨2006, 12, 22⟩ (.days 90) == ⟨2007, 3, 22⟩

-- Art. 6(1): an authorisation granted on 2 April 2006 expires on 2 April 2007.
#guard firstExpiry ⟨2006, 4, 2⟩ == ⟨2007, 4, 2⟩

-- Art. 9: from a 31 August grant the second six-monthly report is due 28 August 2027, not
-- the anniversary date 31 August, because February clamps to the 28th.
#guard psurDue (psurDue ⟨2026, 8, 31⟩) == ⟨2027, 8, 28⟩
#guard (⟨2026, 8, 31⟩ : Date).addMonths 12 == ⟨2027, 8, 31⟩

-- Art. 5(2): a 24-month timeframe from 2 April 2006 ends on 2 April 2008.
#guard obligationDeadline ⟨2006, 4, 2⟩ ⟨["study"], false, 24, true⟩ == ⟨2008, 4, 2⟩

-- Art. 6(2): filing on 2 October 2006 for a 2 April 2007 expiry is exactly six months ahead,
-- one day later is late.
#guard renewalOnTime ⟨2006, 10, 2⟩ ⟨2007, 4, 2⟩ == true
#guard renewalOnTime ⟨2006, 10, 3⟩ ⟨2007, 4, 2⟩ == false

-- Art. 12: an undecided application filed on 1 March 2006 is pending at entry into force,
-- one filed on 1 May 2006 is not.
#guard pendingAt ⟨⟨2006, 3, 1⟩, false⟩ ⟨2006, 4, 2⟩ == true
#guard pendingAt ⟨⟨2006, 5, 1⟩, false⟩ ⟨2006, 4, 2⟩ == false

-- Art. 4(1): in an emergency, missing pre-clinical data with all four findings allow a grant.
#guard mayGrantConditional ⟨true, true, true, true, true, true, false, true⟩ == true

-- Art. 4(1): complete clinical data outside an emergency bar the grant.
#guard mayGrantConditional ⟨true, true, true, true, false, true, true, true⟩ == false

-- Art. 4(2): no authorised method means an unmet need, an authorised method without a major
-- therapeutic advantage does not.
#guard hasUnmetMedicalNeed ⟨false, false⟩ == true
#guard hasUnmetMedicalNeed ⟨true, false⟩ == false

-- Art. 2: an orphan product under the centralised procedure is in scope, a product with no
-- category is not.
#guard inScope ⟨true, some .orphanMedicinalProduct⟩ == true
#guard inScope ⟨true, none⟩ == false

end EuLaw.Health.ConditionalAuthorisation
