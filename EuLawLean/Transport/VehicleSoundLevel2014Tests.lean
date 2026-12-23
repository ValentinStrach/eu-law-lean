import EuLawLean.Transport.VehicleSoundLevel2014

/-!
# Regulation (EU) No 540/2014: concrete cases

Vehicles, measured sound levels and dates are invented illustrations. Sound levels in dB(A),
masses in kg, powers in kW, PMR in kW per 1 000 kg, engine capacity in cm3, speeds in rpm.
-/

namespace EuLaw.Transport.VehicleSoundLevel2014Tests

open EuLaw.Time
open EuLaw.Transport.VehicleSoundLevel2014

/-! ## Arts. 14 and 15: dates -/

-- Art. 15(1): publication on 27 May 2014, entry into force twenty days later, on 16 June 2014.
#guard published == ⟨2014, 5, 27⟩
#guard inForce == ⟨2014, 6, 16⟩
#guard inForce.toDays == published.toDays + 20
-- Art. 15(2), (3), (4) and Art. 14(1).
#guard appliesFrom == ⟨2016, 7, 1⟩
#guard annexII_3_1_1_from == ⟨2019, 7, 1⟩
#guard annexXI_partB_from == ⟨2027, 7, 1⟩
#guard repealFrom == ⟨2027, 7, 1⟩

/-! ## Art. 2: scope -/

-- Replacement silencing systems as separate technical units: only for M1 and N1.
#guard replacementSystemInScope .m1 == true
#guard replacementSystemInScope .n1 == true
#guard replacementSystemInScope .n2 == false

/-! ## Art. 3: definitions -/

-- Art. 3(6): the driver mass is 75 kg.
#guard driverMassKg == 75

/-! ## Art. 4: Member State obligations -/

-- Art. 4(1): a non-compliant vehicle type is refused, a compliant one is not.
#guard refuseVehicleTypeApproval false == true
#guard refuseVehicleTypeApproval true == false
-- Art. 4(2): replacement silencing systems only from 1 July 2016.
#guard refuseReplacementApproval ⟨2016, 6, 30⟩ false == false
#guard refuseReplacementApproval ⟨2016, 7, 1⟩ false == true
-- Art. 4(3): registration, sale and entry into service of a non-compliant new vehicle.
#guard mayProhibitMeasure "registration" false == true
#guard mayProhibitMeasure "sale" false == true
#guard mayProhibitMeasure "entry into service" false == true
#guard mayProhibitMeasure "registration" true == false
#guard mayProhibitMeasure "export" false == false
-- Art. 4(4): a conforming replacement silencing system must be permitted on the market.
#guard mustPermitReplacementSale true == true
#guard mustPermitReplacementSale false == false

/-! ## Art. 5: manufacturer obligations -/

-- Art. 5(3): responsibility for approval and conformity of production regardless of involvement.
#guard approvalResponsible true == true
#guard approvalResponsible false == true

/-! ## Art. 6: ASEP -/

-- Art. 6(1): M1 and N1 with a combustion engine and an OEM silencing system.
#guard asepApplies .m1 true true == true
#guard asepApplies .n1 true true == true
#guard asepApplies .m3 true true == false
#guard asepApplies .m1 true false == false
-- Art. 6(3): with S = 6 000 rpm the allowed spread is 900 rpm.
#guard asepDeemedCompliant 5100 6000 6000 == true
#guard asepDeemedCompliant 5099 6000 6000 == false
-- Art. 6(5): a test-only device used solely for compliance is a defeat device.
#guard defeatDevice false true == true
#guard defeatDevice true true == false
-- Art. 6(7): an N1 with a 600 cm3 engine and PMR 30 is exempt; PMR 41 with no payload is not.
#guard asepExemptN1 600 0 30 == true
#guard asepExemptN1 600 0 41 == false
#guard asepExemptN1 700 900 40 == true
#guard asepExemptN1 700 900 41 == false

/-! ## Art. 7: consumer information -/

-- Art. 7: display at the point of sale and in technical promotional material; assessment by
-- 1 July 2018.
#guard displayLocations.length == 2
#guard impactAssessmentBy == ⟨2018, 7, 1⟩

/-! ## Art. 8: AVAS -/

-- A new hybrid type approved on 30 June 2019 does not need AVAS yet; from 1 July 2019 it does.
#guard avasMandatory ⟨2019, 6, 30⟩ .newTypes == false
#guard avasMandatory ⟨2019, 7, 1⟩ .newTypes == true
-- All new hybrids from 1 July 2021; before that only new types.
#guard avasMandatory ⟨2021, 6, 30⟩ .allNew == false
#guard avasMandatory ⟨2021, 7, 1⟩ .allNew == true
#guard avasMandatory ⟨2020, 12, 31⟩ .newTypes == true
#guard avasMandatory ⟨2020, 12, 31⟩ .allNew == false
-- Before the mandatory dates, voluntary AVAS must still meet Annex VIII.
#guard voluntaryAvasOk ⟨2018, 5, 1⟩ true false == false
#guard voluntaryAvasOk ⟨2018, 5, 1⟩ true true == true
#guard voluntaryAvasOk ⟨2020, 5, 1⟩ true false == false
-- Art. 8 second paragraph: Annex VIII review by 1 July 2017.
#guard annexVIIIReviewBy == ⟨2017, 7, 1⟩

/-! ## Arts. 9 and 10: delegated powers -/

-- Art. 9: Annexes I, IV, VIII and X are amendable.
#guard amendableAnnexes.length == 4
-- Art. 10(2): five years from 16 June 2014, so until 16 June 2019.
#guard delegation.firstEnd == some ⟨2019, 6, 16⟩
#guard delegation.start == ⟨2014, 6, 16⟩
-- Art. 10(5): two months of objection, four when extended.
#guard EuLaw.Institutions.DelegationClause.objectionMonthsTotal delegation false == 2
#guard EuLaw.Institutions.DelegationClause.objectionMonthsTotal delegation true == 4

/-! ## Art. 11: review -/

-- Art. 11: the sound-level study is due by 1 July 2021.
#guard soundStudyBy == ⟨2021, 7, 1⟩

/-! ## Art. 13: transitional provisions -/

-- ISO 10844:1994 as an alternative until 30 June 2019; serial hybrids exempt from Art. 6
-- until the same date.
#guard iso1994Allowed ⟨2019, 6, 30⟩ == true
#guard iso1994Allowed ⟨2019, 7, 1⟩ == false
#guard serialHybridAsepExempt ⟨2019, 6, 30⟩ == true
#guard serialHybridAsepExempt ⟨2019, 7, 1⟩ == false

/-! ## Annex III: phased limit values -/

-- Phase dates for new vehicle types and first registration.
#guard Phase.phase1.newTypeFrom == ⟨2016, 7, 1⟩
#guard Phase.phase2.newTypeFrom == ⟨2020, 7, 1⟩
#guard Phase.phase2.firstRegistrationFrom == ⟨2022, 7, 1⟩
#guard Phase.phase3.newTypeFrom == ⟨2024, 7, 1⟩
#guard Phase.phase3.firstRegistrationFrom == ⟨2026, 7, 1⟩

-- A city car (M1, PMR 100): 72, then 70, then 68 dB(A).
#guard VehicleClass.m1PmrLe120.limit .phase1 == 72
#guard VehicleClass.m1PmrLe120.limit .phase2 == 70
#guard VehicleClass.m1PmrLe120.limit .phase3 == 68
-- A powerful sports car (M1, PMR above 200, 4 seats, R point 450 mm): 75, 74, 72 dB(A).
#guard VehicleClass.m1Sports.limit .phase1 == 75
#guard VehicleClass.m1Sports.limit .phase2 == 74
#guard VehicleClass.m1Sports.limit .phase3 == 72
-- A heavy truck (N3, above 250 kW): 82, 81, 79 dB(A).
#guard VehicleClass.n3PwrGt250.limit .phase1 == 82
#guard VehicleClass.n3PwrGt250.limit .phase2 == 81
#guard VehicleClass.n3PwrGt250.limit .phase3 == 79
-- A small van (N1, up to 2 500 kg): 72, 71, 69 dB(A).
#guard VehicleClass.n1MassLe2500.limit .phase1 == 72
#guard VehicleClass.n1MassLe2500.limit .phase2 == 71
#guard VehicleClass.n1MassLe2500.limit .phase3 == 69

-- M1 computed limits at the PMR boundaries.
#guard m1Limit .phase1 120 5 600 == 72
#guard m1Limit .phase1 121 5 600 == 73
#guard m1Limit .phase2 160 5 600 == 71
#guard m1Limit .phase3 161 5 600 == 71
#guard m1Limit .phase3 250 4 450 == 72

-- Compliance at the limit and one dB(A) over it.
#guard compliesWithLimit 70 (VehicleClass.m1PmrLe120.limit .phase2) == true
#guard compliesWithLimit 71 (VehicleClass.m1PmrLe120.limit .phase2) == false

-- Annex III footnote (1): M1 derived from N1 above 850 mm and 2 500 kg takes the N1 limits.
#guard m1DerivedFromN1 900 3000 == true
#guard m1DerivedFromN1 850 3000 == false
#guard VehicleClass.n1Mass2500to3500.limit .phase3 == 71

-- Annex III footnote (2): M3, N2 and N3 Phase 3 dates deferred to 2026 and 2027.
-- Footnote (2) also defers Phase 2, for the N2 classes only.
#guard VehicleClass.n2PwrLe135.phase2NewTypeFrom == ⟨2022, 7, 1⟩
#guard VehicleClass.n2PwrGt135.phase2FirstRegistrationFrom == ⟨2023, 7, 1⟩
#guard VehicleClass.n3PwrLe150.phase2NewTypeFrom == ⟨2020, 7, 1⟩
#guard VehicleClass.m3PwrLe150.phase2FirstRegistrationFrom == ⟨2022, 7, 1⟩
#guard VehicleClass.m3PwrLe150.phase3NewTypeFrom == ⟨2026, 7, 1⟩
#guard VehicleClass.n2PwrGt135.phase3NewTypeFrom == ⟨2026, 7, 1⟩
#guard VehicleClass.n3PwrGt250.phase3FirstRegistrationFrom == ⟨2027, 7, 1⟩
#guard VehicleClass.m1PmrLe120.phase3NewTypeFrom == ⟨2024, 7, 1⟩
#guard VehicleClass.n1MassLe2500.phase3FirstRegistrationFrom == ⟨2026, 7, 1⟩

-- Off-road and special-vehicle increases.
#guard offRoadBonus .n3PwrGt250 == 2
#guard offRoadBonus .m3PwrLe150 == 2
#guard offRoadBonus .m1Sports == 1
#guard m1OffRoadBonusValid 2500 == true
#guard m1OffRoadBonusValid 2000 == false
#guard specialVehicleBonus == 2

-- Staged tightening: every class is strictly tighter in Phase 2 than in Phase 1, and in
-- Phase 3 than in Phase 2.
example (c : VehicleClass) :
    c.limit .phase1 > c.limit .phase2 ∧ c.limit .phase2 > c.limit .phase3 := by
  exact limits_tighten c

-- The repeal date of Directive 70/157/EEC coincides with the deferred Phase 3 first
-- registration date of the N3 class.
example : repealFrom = VehicleClass.n3PwrGt250.phase3FirstRegistrationFrom := by decide

end EuLaw.Transport.VehicleSoundLevel2014Tests
