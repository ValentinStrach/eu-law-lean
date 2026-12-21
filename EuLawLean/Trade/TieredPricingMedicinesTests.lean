import EuLawLean.Trade.TieredPricingMedicines

/-!
# Tests for the tiered pricing of key medicines

Concrete cases for Regulation (EU) 2016/793, checked with `#guard`.
-/

namespace EuLaw.Trade.TieredPricingMedicines

open EuLaw.Time

-- Art. 15: entry into force on 13 June 2016, twenty days after the OJ of 24 May 2016.
#guard entryDate == ⟨2016, 6, 13⟩

-- Art. 1(2)(a): the tiered-priced product needs all five conditions.
#guard isTieredPriced ⟨true, true, true, true, true⟩ == true
#guard isTieredPriced ⟨true, true, true, false, true⟩ == false

-- Art. 2: release for free circulation is always prohibited, re-export to a destination
-- country is exempt.
#guard importProhibited .releaseForFreeCirculation true == true
#guard importProhibited .reExport true == false
#guard importProhibited .freeZone false == true

-- Art. 3: 50 % of a 10,00 EUR reference is 5,00 EUR on the OECD basis, 15,00 EUR on costs.
#guard maxTieredPrice .oecdAverage 5000 1000 == 500
#guard maxTieredPrice .productionCost 5000 1000 == 1500

-- Art. 9(1): the maximum detention with extension is longer than the base detention.
#guard decide (detentionEnd 100 10 ≥ detentionEnd 100 0)

-- Art. 10: a recognised product is seized, an unrecognised one released.
#guard outcomeAfterDecision true == .seized
#guard outcomeAfterDecision false == .released

-- Art. 11: travellers' goods are exempt.
#guard appliesTo true == false

-- Art. 12: the invitation deadline is one month, the publication deadline six.
#guard invitationDeadline ⟨2016, 5, 11⟩ == ⟨2016, 6, 11⟩
#guard publicationDeadline ⟨2016, 5, 11⟩ == ⟨2016, 11, 11⟩

-- Art. 14: the old Regulation applies until entry into force.
#guard oldRegulationInForce ⟨2016, 6, 12⟩ == true
#guard oldRegulationInForce ⟨2016, 6, 13⟩ == false

end EuLaw.Trade.TieredPricingMedicines
