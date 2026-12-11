import EuLawLean.Environment.Nitrates

namespace EuLaw.Environment.NitratesTests

open EuLaw.Time
open EuLaw.Environment.Nitrates

/-- Annex I A.2: a groundwater well measured at 62 mg/l. -/
def wellHigh : Water := ⟨.groundwater, 62000, 62000, false, false⟩

/-- Annex I A.2: a groundwater well at 41 mg/l that could reach 55 mg/l without Art. 5 action. -/
def wellRising : Water := ⟨.groundwater, 41000, 55000, false, false⟩

/-- Annex I A.2: a groundwater well at 30 mg/l, stable. -/
def wellLow : Water := ⟨.groundwater, 30000, 30000, false, false⟩

/-- Annex I A.1: a river at 50.001 mg/l (C-293/97). -/
def riverJustAbove : Water := ⟨.surfaceFreshwater, 50001, 50001, false, false⟩

/-- Annex I A.3: a lake below 50 mg/l but eutrophic. -/
def eutrophicLake : Water := ⟨.surfaceFreshwater, 12000, 12000, true, false⟩

/-- Annex I A.3: a coastal water that may become eutrophic. -/
def coastalAtRisk : Water := ⟨.coastal, 0, 0, false, true⟩

/-- Annex I A.3: a coastal water with high nitrates but no eutrophication; only A.3 applies. -/
def coastalHighNitrate : Water := ⟨.coastal, 80000, 80000, false, false⟩

-- Art. 3(1) and Annex I A.
#guard identified wellHigh
#guard identified wellRising
#guard !identified wellLow
#guard identified riverJustAbove
#guard identified eutrophicLake
#guard identified coastalAtRisk
#guard !identified coastalHighNitrate
#guard !identified ⟨.groundwater, 50000, 50000, false, false⟩

-- Art. 3(2) and C-293/97: designation needs a significant agricultural contribution.
#guard mustDesignate wellHigh true
#guard !mustDesignate wellHigh false
#guard !mustDesignate wellLow true

-- Art. 3(5) and Art. 5(6).
#guard mustIdentifyZones .zones
#guard !mustIdentifyZones .wholeTerritory
#guard measuringPointsRequired .wholeTerritory

-- C-197/18: one measuring point above 50 mg/l (measured or projected) suffices.
#guard individualsCanRequireMeasures [(30000, 30000), (52000, 52000)] true
#guard individualsCanRequireMeasures [(45000, 51000)] true
#guard !individualsCanRequireMeasures [(45000, 50000)] true
#guard !individualsCanRequireMeasures [(70000, 70000)] false

-- Art. 12(1), Art. 3(2), Art. 4(1): 19 December 1993 was a Sunday, so the period ends on Monday 20 December 1993.
#guard calendarEnd notificationDate (.years 2) == ⟨1993, 12, 19⟩
#guard transpositionDeadline [] == ⟨1993, 12, 20⟩

-- Art. 3(2): notification of the designation within six months.
#guard designationNotificationDeadline [] ⟨1993, 12, 20⟩ == ⟨1994, 6, 20⟩

-- Art. 5(1): two years after the initial designation, one year after an additional one.
#guard actionProgrammeDeadline [] ⟨2020, 3, 2⟩ true == ⟨2022, 3, 2⟩
#guard actionProgrammeDeadline [] ⟨2020, 3, 2⟩ false == ⟨2021, 3, 2⟩

-- Art. 5(4): implementation within four years; 4 June 2028 is a Sunday.
#guard implementationDeadline [] ⟨2024, 6, 4⟩ == ⟨2028, 6, 5⟩

-- Art. 10: the first four-year period ends on 19 December 1995; the report is due six months later.
#guard reportPeriodEnd 0 == ⟨1995, 12, 19⟩
#guard reportDeadline [] 0 == ⟨1996, 6, 19⟩
#guard reportPeriodEnd 8 == ⟨2027, 12, 19⟩
#guard reportDeadline [] 8 == ⟨2028, 6, 19⟩

-- Arts. 3(4) and 5(7): reviews at most four years apart.
#guard chainOk reviewMonths [⟨2012, 1, 10⟩, ⟨2016, 1, 10⟩, ⟨2019, 9, 1⟩]
#guard !chainOk reviewMonths [⟨2012, 1, 10⟩, ⟨2016, 1, 11⟩]
#guard chainOk reviewMonths []

-- Art. 6(1)(b): four years, or eight years when all samples were below 25 mg/l and no new factor.
#guard monitoringIntervalMonths [12000, 24999] false == 96
#guard monitoringIntervalMonths [12000, 25000] false == 48
#guard monitoringIntervalMonths [12000] true == 48
#guard monitoringIntervalMonths [] false == 48

-- Art. 4(1)(a) and Annex II A: all relevant mandatory items; steep slopes irrelevant in a flat country.
#guard codeComplete (fun _ => true) mandatoryItems
#guard !codeComplete (fun _ => true) [.closedPeriods, .storageVessels]
#guard codeComplete (fun i => i != .steepSlopes) [.closedPeriods, .saturatedFrozenGround, .nearWaterCourses, .storageVessels, .applicationProcedures]

-- Annex III(1)(2): storage must exceed the longest closed period.
#guard storageAdequate 183 182 false
#guard !storageAdequate 150 182 false
#guard storageAdequate 150 182 true

/-- Annex III(1)(3): a winter wheat plan in balance: 200 kg required, 30 + 20 + 80 + 70 supplied. -/
def wheatPlan : NitrogenBalance := ⟨200, 30, 20, 80, 70⟩

/-- Annex III(1)(3): the same plan with 30 kg more chemical fertiliser. -/
def wheatSurplus : NitrogenBalance := ⟨200, 30, 20, 80, 100⟩

#guard balanced wheatPlan
#guard !balanced wheatSurplus

/-- Annex III(2): the standard regime. -/
def standardSetting : ManureSetting := ⟨.standard, false, false⟩

/-- Annex III(2)(a): 210 kg during the first four-year programme. -/
def firstSetting : ManureSetting := ⟨.firstProgramme 210, true, false⟩

/-- Annex III(2)(a): 230 kg asked for in the first programme is capped at 210 kg. -/
def firstTooHigh : ManureSetting := ⟨.firstProgramme 230, true, false⟩

/-- Annex III(2)(b): 230 kg on grassland, justified and examined under Art. 9(2). -/
def grasslandDerogation : ManureSetting := ⟨.different 230 true true, false, false⟩

/-- Annex III(2)(b): the same amount before the Commission's examination. -/
def pendingDerogation : ManureSetting := ⟨.different 230 true false, false, false⟩

/-- Annex III(2)(c): processed manure authorised under the standard regime. -/
def renureSetting : ManureSetting := ⟨.standard, false, true⟩

-- Annex III(2): the amounts per hectare.
#guard cap standardSetting == 170
#guard cap firstSetting == 210
#guard cap firstTooHigh == 210
#guard cap { firstSetting with inFirstProgramme := false } == 170
#guard cap grasslandDerogation == 230
#guard cap pendingDerogation == 170
#guard totalCeiling renureSetting == 250
#guard totalCeiling grasslandDerogation == 230

/-- Annex III(2): a dairy farm of 40 ha with 6 800 kg N of manure (170 kg/ha). -/
def dairyAtCap : Farm := ⟨4000, 6800, 0⟩

/-- Annex III(2): the same farm with 7 000 kg N (175 kg/ha). -/
def dairyOver : Farm := ⟨4000, 7000, 0⟩

/-- Annex III(2)(c): 40 ha, 6 800 kg N of manure and 3 200 kg N of scrubbing salt (80 kg/ha). -/
def dairyRenure : Farm := ⟨4000, 6800, 3200⟩

/-- Annex III(2)(c): 40 ha, 6 800 kg N of manure and 3 240 kg N of processed material. -/
def dairyRenureOver : Farm := ⟨4000, 6800, 3240⟩

#guard compliant standardSetting dairyAtCap
#guard !compliant standardSetting dairyOver
#guard compliant grasslandDerogation dairyOver
#guard !compliant pendingDerogation dairyOver
#guard compliant renureSetting dairyRenure
#guard !compliant standardSetting dairyRenure
#guard !compliant renureSetting dairyRenureOver
-- Annex III(2)(c) does not lift the cap on unprocessed manure.
#guard !compliant renureSetting ⟨4000, 7000, 0⟩

/-- Annex III(2)(c)(i) to (iv): an ammonium sulphate scrubbing salt. -/
def scrubbingSalt : ProcessedMaterial := ⟨some .scrubbingSalt, true, 990, 0, 5, 10, 2, false, 0⟩

/-- Annex III(2)(c)(i) to (iv): a reverse-osmosis concentrate with 2 % organic carbon and too much E. coli. -/
def dirtyConcentrate : ProcessedMaterial := ⟨some .mineralConcentrate, true, 920, 20, 50, 200, 20, false, 1500⟩

/-- Annex III(2)(c)(i): digestate liquid without one of the three processes. -/
def plainDigestate : ProcessedMaterial := ⟨none, true, 950, 10, 50, 200, 5, false, 0⟩

#guard materialQualifies scrubbingSalt
#guard !materialQualifies dirtyConcentrate
#guard !materialQualifies plainDigestate
#guard materialQualifies { dirtyConcentrate with eColiMaxCfu := 1000 }
#guard !materialQualifies { scrubbingSalt with zincMgPerKg := 801 }

-- Annex III(2)(c)(vii): 127.5 kg N per ha of UAA is 75 % of 170 kg.
#guard !densityTriggered 1275
#guard densityTriggered 1276

/-- Annex III(2)(c)(v) to (x): a Member State meeting every condition, density below the trigger. -/
def goodConditions : RenureConditions := ⟨true, true, 1100, 1200, false, true, true, true, true⟩

/-- Annex III(2)(c)(vii): a NUTS 2 region above the trigger without a no-increase guarantee. -/
def denseRegion : RenureConditions := ⟨true, true, 1100, 1900, false, true, true, true, true⟩

#guard renureLawful goodConditions scrubbingSalt
#guard !renureLawful denseRegion scrubbingSalt
#guard renureLawful { denseRegion with noIncreaseEnsured := true } scrubbingSalt
#guard !renureLawful { goodConditions with notified := false } scrubbingSalt

end EuLaw.Environment.NitratesTests
