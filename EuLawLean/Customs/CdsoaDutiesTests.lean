import EuLawLean.Customs.CdsoaDuties

/-! Tests for Regulation (EU) 2018/196 on additional duties on certain US products. -/

namespace EuLaw.Customs.CdsoaDuties

open EuLaw.Time

-- Arts. 1 to 3: the additional duty and its level.
#guard additionalDutyBp == 0
#guard suspensionShareBp == 7200
#guard suspensionLevel 100 == 72
#guard effectWithinLevel 100 72
#guard !(effectWithinLevel 100 73)
#guard dutySuspended 30000
#guard !(dutySuspended 30001)
#guard withdrawalOrder.length == 2

-- Arts. 4 and 5: the delegation of power.
#guard delegationYears == 5
#guard delegationFrom == ⟨2014, 2, 20⟩
#guard reportBeforeEndMonths == 9
#guard extensionOppositionMonths == 3
#guard objectionMaxMonths == 4
#guard !(forceAllowed true)
#guard forceAllowed false
#guard revocationEffective ⟨2018, 6, 1⟩ == ⟨2018, 6, 2⟩
#guard urgencyForce false
#guard !(urgencyForce true)

-- Arts. 6 and 7: the exemptions.
#guard licenceCutoff == ⟨2005, 4, 30⟩
#guard licenceExempt ⟨2005, 4, 29⟩
#guard !(licenceExempt ⟨2005, 4, 30⟩)

-- Art. 8: the construing of references.
#guard construed "673/2005" == "2018/196"
#guard construed "952/2013" == "952/2013"

-- Art. 9: entry into force.
#guard entryDate == ⟨2018, 3, 8⟩
#guard entryDate.toDays == published.toDays + 20

end EuLaw.Customs.CdsoaDuties
