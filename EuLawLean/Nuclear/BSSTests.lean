import EuLawLean.Nuclear.BSS

/-!
# Basic Safety Standards Directive 2013/59/Euratom: tests

Worked cases for `BSS.lean`. Doses in µSv, radon in Bq/m3, concentrations in Bq/kg,
activities in Bq.
-/

namespace EuLaw.Nuclear.BSSTests

open EuLaw.Time EuLaw.Nuclear.BSS

/-! ## Scope and principles -/

-- A dental X-ray unit at 70 kV is in scope; a 4 kV device is not (Art. 2(2)(b)).
#guard inScope (.electricalEquipment 70)
#guard !inScope (.electricalEquipment 4)
-- Natural background and the undisturbed earth's crust are excluded (Art. 3(a), (c)).
#guard !inScope .naturalBackground && !inScope .undisturbedCrust
-- Indoor radon and building materials are in scope (Art. 2(2)(d)).
#guard inScope .indoorRadon && inScope .buildingMaterials
-- Dose limits: planned occupational yes, planned medical no, emergency public no (Art. 5(c)).
#guard doseLimitsApply .planned .occupational
#guard !doseLimitsApply .planned .medical
#guard !doseLimitsApply .emergency .publicExposure
#guard referenceLevelsApply .existing

/-! ## Dose limits -/

-- A radiographer at 12 mSv effective, 8 mSv lens, 40 mSv skin, 90 mSv hands: within Art. 9.
def radiographer : Doses := ⟨12000, 8000, 40000, 90000⟩
#guard (limits .worker).allows radiographer
-- The same doses for a 17-year-old apprentice break the 6 mSv limit (Art. 11(2)).
#guard !(limits .apprentice16to18).allows radiographer
-- An interventional cardiologist at 25 mSv to the lens breaks the 20 mSv lens limit
-- (Art. 9(3)(a)).
#guard !(limits .worker).allows ⟨5000, 25000, 10000, 100000⟩
-- Skin 600 mSv: above 500 mSv (Art. 9(3)(b)).
#guard !(limits .worker).allows ⟨5000, 5000, 600000, 100000⟩
-- Public: 0.8 mSv effective allowed, 1.2 mSv not (Art. 12(2)).
#guard (limits .publicMember).allows ⟨800, 0, 0, 0⟩
#guard !(limits .publicMember).allows ⟨1200, 0, 0, 0⟩

-- Age and role (Arts. 8, 11).
#guard groupOf 17 .worker == none
#guard groupOf 19 .worker == some .worker
#guard groupOf 17 .traineeObliged == some .apprentice16to18
#guard groupOf 16 .traineeObliged == some .apprentice16to18
#guard groupOf 15 .traineeObliged == some .publicMember
#guard groupOf 20 .traineeObliged == some .worker
#guard groupOf 20 .traineeOther == some .publicMember

-- Sum over practices: two authorised sources of 0.6 mSv each break the public limit.
#guard !sumCompliant 1000 [600, 600]
#guard sumCompliant 1000 [300, 400, 250]

-- Five-year option (Art. 9(2)): 30, 25, 15, 15, 15 mSv over five years = 100 mSv: allowed
-- only under the option; adding 1 mSv more in year 5 breaks it.
#guard multiYearOk .fiveYear [30000, 25000, 15000, 15000, 15000]
#guard !multiYearOk .standard [30000, 25000, 15000, 15000, 15000]
#guard !multiYearOk .fiveYear [30000, 25000, 15000, 15000, 16000]
-- A sliding window: years 2 to 6 sum to 101 mSv although years 1 to 5 are at 85 mSv.
#guard !multiYearOk .fiveYear [5000, 20000, 20000, 20000, 20000, 21000]
-- 55 mSv in a single year is never allowed (Art. 9(2): "up to 50 mSv").
#guard !multiYearOk .fiveYear [55000]
-- A worker steadily at 18 mSv for ten years complies either way.
#guard multiYearOk .standard (List.replicate 10 18000)
#guard multiYearOk .fiveYear (List.replicate 10 18000)

-- Pregnant worker: 0.9 mSv to the unborn child for the rest of pregnancy is within Art. 10(1).
#guard 900 ≤ unbornChildLimit && !(1100 ≤ unbornChildLimit)

/-! ## Exposed workers and categories -/

-- The radiographer is an exposed worker of category A (12 mSv > 6 mSv).
#guard isExposedWorker radiographer
#guard category radiographer == .A
-- A nuclear medicine technologist at 3 mSv, 10 mSv lens, 100 mSv hands: category B.
def technologist : Doses := ⟨3000, 10000, 20000, 100000⟩
#guard category technologist == .B
#guard isExposedWorker technologist
#guard arrangementsRequired technologist
-- A receptionist at 0.3 mSv: not exposed, no arrangements.
#guard !isExposedWorker ⟨300, 0, 0, 0⟩ && !arrangementsRequired ⟨300, 0, 0, 0⟩
-- Lens at exactly 15 mSv is category B; 15.001 mSv is category A ("greater than").
#guard category ⟨0, 15000, 0, 0⟩ == .B
#guard category ⟨0, 15001, 0, 0⟩ == .A
-- Monitoring: A always, B only if the Member State requires (Art. 41).
#guard individualMonitoringRequired .A false
#guard !individualMonitoringRequired .B false
#guard doseRecordRequired .B true

-- Medical surveillance.
#guard !mayEmployAsCategoryA none
#guard !mayEmployAsCategoryA (some .unfit)
#guard mayEmployAsCategoryA (some .fitWithConditions)
#guard nextReviewDue ⟨2026, 3, 15⟩ == ⟨2027, 3, 15⟩
#guard specialSurveillance ⟨21000, 0, 0, 0⟩ && !specialSurveillance radiographer

/-! ## Records -/

-- Born 1 March 1960, exposed work ended 30 June 2020: the 30-year rule wins (2050 > 2035).
#guard retentionEnd ⟨1960, 3, 1⟩ ⟨2020, 6, 30⟩ == ⟨2050, 6, 30⟩
-- Born 10 May 1990, left after five years on 31 August 2015: kept to age 75 (2065 > 2045).
#guard retentionEnd ⟨1990, 5, 10⟩ ⟨2015, 8, 31⟩ == ⟨2065, 5, 10⟩
-- Born 29 February 1948: 75th "birthday" in 2023 falls on 28 February.
#guard retentionEnd ⟨1948, 2, 29⟩ ⟨1990, 1, 1⟩ == ⟨2023, 2, 28⟩

/-! ## Specially authorised exposures and outside workers -/

def welder : Candidate :=
  { category := .A, spacecraftCrew := false, apprenticeOrStudent := false, pregnant := false,
    breastfeeding := false, intakeRisk := false, justifiedInAdvance := true,
    informedInAdvance := true, consented := true }
#guard speciallyAuthorisable welder
#guard !speciallyAuthorisable { welder with category := .B }
#guard !speciallyAuthorisable { welder with consented := false }
#guard speciallyAuthorisable { welder with category := .B, spacecraftCrew := true }
-- A breastfeeding worker: excluded only where there is a risk of intake (Art. 52(1)(b)).
#guard speciallyAuthorisable { welder with breastfeeding := true }
#guard !speciallyAuthorisable { welder with breastfeeding := true, intakeRisk := true }

-- An outside category B worker in a supervised area: working instructions, no fitness check.
#guard outsideDuties .B .supervised ==
  [.checkCategorisation, .workingInstructions, .protectiveEquipment, .individualMonitoring,
   .chapterIIICompliance]
#guard (outsideDuties .A .controlled).length == 7

/-! ## Reference levels -/

#guard inAnnexIBand .existing 10000 && !inAnnexIBand .existing 30000
#guard inAnnexIBand .emergency 50000 && !inAnnexIBand .emergency 150000
-- Below the band is allowed (Annex I(2)), above it not.
#guard publicReferenceLevelOk .existing 500 && !publicReferenceLevelOk .existing 25000
#guard !publicReferenceLevelOk .planned 1000
#guard societalCriterion 800 == .generalInformation
#guard societalCriterion 20000 == .specificInformation
#guard societalCriterion 60000 == .individualAssessment
-- Emergency workers (Art. 53): 250 mSv only in exceptional situations, with consent.
#guard !emergencyWorkerReferenceOk false 250000 && emergencyWorkerReferenceOk true 250000
#guard !emergencyActionAllowed 250000 true false && emergencyActionAllowed 250000 true true
#guard emergencyActionAllowed 80000 false false

-- Radon: 400 Bq/m3 is not a lawful dwelling reference level; for workplaces only if warranted.
#guard !radonReferenceOk .dwelling 400 true
#guard !radonReferenceOk .workplace 400 false && radonReferenceOk .workplace 400 true
#guard radonReferenceOk .dwelling 200 false
-- A basement office at 450 Bq/m3 against a 300 Bq/m3 national level, staff at 4 mSv: notify
-- and keep under review; staff at 7 mSv: manage as planned exposure (Arts. 54(3), 35(2)).
#guard workplaceRadon 450 300 4000 == .notifyAndReview
#guard workplaceRadon 450 300 7000 == .notifyAndManageAsPlanned
#guard workplaceRadon 250 300 7000 == .noAction

-- Building materials (Annex VIII): concrete with 40 Bq/kg Ra-226, 30 Th-232, 400 K-40:
-- I = 0.133 + 0.15 + 0.133 = 0.417, passes. An alum shale concrete with 1000 Bq/kg Ra-226:
-- I > 3, fails.
#guard passesScreening 40 30 400
#guard index6000 40 30 400 == 2500
#guard !passesScreening 1000 50 800
-- Exactly I = 1: 300 Bq/kg Ra-226 alone.
#guard passesScreening 300 0 0 && !passesScreening 301 0 0

-- Air crew (Art. 35(3)).
#guard aircrewRegime 3000 == .assessAndInform
#guard aircrewRegime 6500 == .chapterVI
#guard aircrewRegime 800 == .none

/-! ## Exemption, clearance and HASS -/

-- Clearance of scrap steel with 80 Bq/kg Co-60: below 100 Bq/kg, cleared (Art. 30(2)(a)).
#guard clearanceAllowed [(.co60, 80)] false
-- The same steel if diluted on purpose: refused (Art. 30(4)).
#guard !clearanceAllowed [(.co60, 80)] true
-- Co-60 at 50 and Cs-137 at 40 Bq/kg: 0.5 + 0.4 = 0.9 < 1, cleared.
#guard concentrationExempt [(.co60, 50), (.cs137, 40)] false
-- Co-60 at 60 and Cs-137 at 60: 1.2, not cleared although each alone would be.
#guard !concentrationExempt [(.co60, 60), (.cs137, 60)] false
-- Natural nuclides checked individually: U-238 at 900 and K-40 at 9000 Bq/kg: cleared.
#guard concentrationExempt [(.u238, 900), (.k40, 9000)] false
-- ... but not for NORM residues put into building materials (Annex VII 2(e)).
#guard !concentrationExempt [(.u238, 900)] true
-- Th-232 series at 1200 Bq/kg exceeds 1 kBq/kg.
#guard !concentrationExempt [(.th232, 1200)] false
-- Yb-169 has no Table A value: no exemption by default.
#guard !concentrationExempt [(.yb169, 1)] false

-- Total activity (Table B column 3): a 37 kBq (1 µCi) Cs-137 check source is above 10 kBq;
-- a 5 kBq one is exempt; 1 MBq of Tc-99m is exempt (10 MBq value).
#guard !quantityExempt [(.cs137, 37000)]
#guard quantityExempt [(.cs137, 5000)]
#guard quantityExempt [(.tc99m, 1000000)]
-- I-131 at 0.6 MBq with Tc-99m at 3 MBq: 0.6 + 0.3 = 0.9, exempt.
#guard quantityExempt [(.i131, 600000), (.tc99m, 3000000)]

-- HASS (Annex III): an industrial radiography source of 1.5 TBq Ir-192 is a HASS; a 50 GBq
-- Co-60 source is (30 GBq); a 20 GBq Co-60 source is not; Cs-137 at exactly 100 GBq is.
#guard isHASS .ir192 1500000000000 == some true
#guard isHASS .co60 50000000000 == some true
#guard isHASS .co60 20000000000 == some false
#guard isHASS .cs137 100000000000 == some true
#guard isHASS .tc99m 1000000000000 == none

-- Apparatus exemptions (Art. 26(1)(c), (d)).
#guard sealedApparatusExempt true 500 true
#guard !sealedApparatusExempt true 1500 true
#guard electricalApparatusExempt false 25 false 800
#guard !electricalApparatusExempt false 60 false 800
#guard electricalApparatusExempt false 60 true 800

/-! ## Graded approach -/

def baseline : Practice :=
  { administration := false, nuclearFacilityOrMine := false, deliberateAddition := false,
    hass := false, wasteFacility := false, significantDischarges := false,
    generatorOrSource := false, exemptFromNotification := false }

-- A hospital nuclear medicine department administering radiopharmaceuticals: licence.
#guard minControl { baseline with administration := true, generatorOrSource := true } == .licence
-- An industrial radiography firm with an Ir-192 HASS: licence (Art. 28(d)).
#guard minControl { baseline with hass := true, generatorOrSource := true } == .licence
-- A dental surgery with an X-ray unit: registration or licence (Art. 27(1)(a)).
#guard minControl { baseline with generatorOrSource := true } == .registrationOrLicence
-- A NORM practice identified under Art. 23: at least notification.
#guard minControl baseline == .notification
-- A smoke detector type-approved apparatus: exempt from notification (Art. 26(1)(c)).
#guard minControl { baseline with generatorOrSource := true, exemptFromNotification := true } ==
  .none

/-! ## Medical exposures -/

-- CT head DRL 60 mGy (CTDIvol, here in the same units): a sample of five with three above
-- the DRL requires a local review; one outlier does not (Art. 58(f)).
#guard drlReviewRequired [70, 65, 62, 50, 40] 60
#guard !drlReviewRequired [90, 55, 50, 45, 40] 60
-- A 6 MV linac (6000 keV) installed in 2015, exempted: no verification device needed; one
-- installed in 2019: needed (Art. 60(3)(b)).
#guard !verificationDeviceRequired 6000 ⟨2015, 5, 1⟩ true
#guard verificationDeviceRequired 6000 ⟨2019, 5, 1⟩ true
#guard verificationDeviceRequired 6000 ⟨2015, 5, 1⟩ false
-- A significant, clinically significant event: all four duties.
#guard (medicalEventDuties ⟨true, true⟩).length == 4
#guard medicalEventDuties ⟨false, false⟩ == [.recordAndAnalyse]
#guard !doseConstraintApplies .patient && doseConstraintApplies .carerComforter

/-! ## Emergency arrangements and dates -/

#guard EmergencyArrangements.compliant ⟨true, true, true, true, true⟩
#guard !EmergencyArrangements.compliant ⟨true, true, false, true, true⟩
#guard entryIntoForce == ⟨2014, 2, 6⟩
#guard transposition == ⟨2018, 2, 6⟩
#guard decide (entryIntoForce < transposition)

end EuLaw.Nuclear.BSSTests
