import EuLawLean.Customs.FertiliserDuties

/-! Tests for Regulation (EU) 2025/1227 on Russia and Belarus fertiliser duties. -/

namespace EuLaw.Customs.FertiliserDuties

open EuLaw.Time

-- Art. 1(1): the Annex I additional duty and the quota exclusion.
#guard annexIAdditionalBp == 5000
#guard !(trqEligible true true)
#guard trqEligible false true

-- Art. 1(2): the elements of the Annex II duties.
#guard adValoremPermille == 65
#guard cn3105Codes.length == 6
#guard "3105 90" ∈ cn3105Codes
#guard dutyStep ⟨2025, 8, 1⟩ == 0
#guard dutyStep ⟨2026, 8, 1⟩ == 1
#guard dutyStep ⟨2027, 8, 1⟩ == 2
#guard dutyStep ⟨2028, 8, 1⟩ == 3
#guard specificDuty .cn3102 ⟨2025, 8, 1⟩ == 40
#guard specificDuty .cn3102 ⟨2026, 7, 1⟩ == 60
#guard specificDuty .cn3102 ⟨2027, 7, 1⟩ == 80
#guard specificDuty .cn3102 ⟨2028, 7, 1⟩ == 315
#guard specificDuty .cn3105 ⟨2025, 8, 1⟩ == 45
#guard specificDuty .cn3105 ⟨2026, 8, 1⟩ == 70
#guard specificDuty .cn3105 ⟨2027, 8, 1⟩ == 95
#guard specificDuty .cn3105 ⟨2028, 8, 1⟩ == 430

-- Art. 1(3): the triggers and the imposed level.
#guard triggerVolumes == [2700000, 1800000, 900000]
#guard triggerImposeDays == 21
#guard imposedDuty .cn3102 == 315
#guard imposedDuty .cn3105 == 430

-- Art. 2: the monitoring window.
#guard monitoringFrom == ⟨2025, 6, 21⟩
#guard monitoringFrom.addMonths 48 == ⟨2029, 6, 21⟩

-- Art. 4: entry into force and application.
#guard entryDate == ⟨2025, 6, 21⟩
#guard applicationAnnexI == ⟨2025, 7, 20⟩

end EuLaw.Customs.FertiliserDuties
