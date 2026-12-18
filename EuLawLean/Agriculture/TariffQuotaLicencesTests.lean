import EuLawLean.Agriculture.TariffQuotaLicences

/-! Concrete cases for Regulation 2020/760. -/

open EuLaw.Agriculture.TariffQuotaLicences
open EuLaw.Time

-- Art. 3: eligibility and prior registration.
#guard eligible true true == true
#guard eligible true false == false
#guard proofNeeded false true == false
#guard mayApply false true == false

-- Art. 5: forfeiture.
#guard forfeitedBp 1 == 300
#guard forfeitedBp 33 < 10000
#guard forfeitedBp 34 > 10000

-- Art. 6: removal of the published data.
#guard removalDate ⟨2020, 1, 1⟩ == ⟨2021, 1, 1⟩

-- Art. 7: transferability.
#guard transferable .importLicence == true
#guard transferable .exportLicence == false
#guard importTransferable true == false
