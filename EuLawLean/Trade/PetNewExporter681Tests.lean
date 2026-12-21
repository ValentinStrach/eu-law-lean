import EuLawLean.Trade.PetNewExporter681

/-!
# Tests for the PET new exporter review termination

Concrete cases for Council Regulation (EC) No 681/2009, checked with `#guard`.
-/

namespace EuLaw.Trade.PetNewExporter681

open EuLaw.Time

-- Art. 2: entry into force on 30 July 2009, the day after the OJ of 29 July 2009.
#guard entryDate == ⟨2009, 7, 30⟩

-- Art. 1(2): the duty applies from 6 November 2008, 265 days before publication.
#guard published.toDays - dutyAppliesFrom.toDays == 265

-- Art. 1: the duty and the registration are complementary.
#guard dutyApplies .dutyReimposed == true
#guard registered .dutyReimposed == false
#guard registered .registeredUnderReview == true

end EuLaw.Trade.PetNewExporter681
