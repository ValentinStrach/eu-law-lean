import EuLawLean.Environment.OutdoorNoise

/-! Tests for Directive 2000/14/EC (noise emission by outdoor equipment), consolidated
02000L0014-20260530. -/

namespace EuLaw.Environment.OutdoorNoise

open EuLaw.Time

-- Dates of placing: one under Stage I, one under Stage II.
def d2004 : Date := ⟨2004, 1, 1⟩
def d2010 : Date := ⟨2010, 1, 1⟩

-- Arts. 20 to 23 and 18b: dates.
#guard entryIntoForce == ⟨2000, 7, 3⟩
#guard mayUseDirective ⟨2001, 7, 3⟩
#guard !mayUseDirective ⟨2001, 7, 2⟩
#guard reportDue 0 == ⟨2007, 1, 3⟩
#guard reportDue 1 == ⟨2011, 1, 3⟩
#guard reportDue 4 == ⟨2023, 1, 3⟩
#guard delegationPeriodEnd 0 == ⟨2024, 7, 26⟩
#guard delegationReportDeadline 0 == ⟨2023, 10, 26⟩
#guard extensionOppositionDeadline 0 == ⟨2024, 4, 26⟩
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩
#guard objectionPeriodEnd ⟨2026, 1, 15⟩ false == ⟨2026, 3, 15⟩
#guard objectionPeriodEnd ⟨2026, 1, 15⟩ true == ⟨2026, 5, 15⟩
#guard retentionEnd ⟨2016, 5, 31⟩ == ⟨2026, 5, 31⟩
#guard certificateRetentionEnd ⟨2020, 2, 1⟩ == ⟨2030, 2, 1⟩

-- Annex I numbering.
#guard AnnexI.aerialAccessPlatform.number == 1
#guard AnnexI.dozer.number == 16
#guard AnnexI.powerGenerator.number == 45

-- Rounding of the formulas, exact at powers of ten.
#guard logLevel 89 11 100000 == 111
#guard logLevel 98 1 50000 == 100
#guard logLevel 97 2 16000 == 99

-- Compaction machines (vibrating rollers, plates, rammers).
def rideOnRoller (p : Nat) : Equipment := { item := .compactionMachine, powerW := p }
#guard permissibleLevel (rideOnRoller 100000) d2004 == some 111
#guard permissibleLevel (rideOnRoller 100000) d2010 == some 108
#guard permissibleLevel (rideOnRoller 50000) d2004 == some 109
#guard permissibleLevel (rideOnRoller 50000) d2010 == some 106
-- 70 kW is still in the middle band; just above, 89 + 11 lg 70.001 = 109.3 rounds to 109.
#guard permissibleLevel (rideOnRoller 70000) d2004 == some 109
#guard permissibleLevel (rideOnRoller 70001) d2004 == some 109
-- Footnote (2): walk-behind vibrating rollers keep the Stage I figure.
def walkBehind : Equipment := { item := .compactionMachine, compaction := .walkBehindRoller, powerW := 5000 }
#guard permissibleLevel walkBehind d2010 == some 108
-- Vibratory plates: indicative only above 3 kW.
def plate2 : Equipment := { item := .compactionMachine, compaction := .vibratoryPlate, powerW := 2000 }
def plate4 : Equipment := { item := .compactionMachine, compaction := .vibratoryPlate, powerW := 4000 }
#guard permissibleLevel plate2 d2010 == some 105
#guard permissibleLevel plate4 d2010 == some 108
#guard permissibleLevel { item := .compactionMachine, compaction := .vibratoryRammer, powerW := 3000 } d2010 == some 108
-- A non-vibrating roller falls in the wheeled row; explosion rammers are marking only.
#guard permissibleLevel { item := .compactionMachine, vibrating := false, powerW := 50000 } d2010 == some 101
#guard category { item := .compactionMachine, compaction := .explosionRammer } == .markingOnly
#guard permissibleLevel { item := .compactionMachine, compaction := .explosionRammer } d2010 == none

-- Tracked and wheeled earth-moving machines.
def trackedDozer : Equipment := { item := .dozer, powerW := 100000, running := .tracks }
def steelDozer : Equipment := { item := .dozer, powerW := 100000, running := .steelTracks }
#guard permissibleLevel trackedDozer d2004 == some 109
#guard permissibleLevel trackedDozer d2010 == some 106
#guard permissibleLevel steelDozer d2010 == some 109
-- Steel-tracked loaders: indicative only above 55 kW (87 + 11 lg 60 = 106.56).
#guard permissibleLevel { item := .loader, powerW := 50000, running := .steelTracks } d2010 == some 103
#guard permissibleLevel { item := .loader, powerW := 60000, running := .steelTracks } d2010 == some 107
-- Wheeled loader of 200 kW: 85 + 11 lg 200 = 110.3; 82 + 11 lg 200 = 107.3.
#guard permissibleLevel { item := .loader, powerW := 200000 } d2004 == some 110
#guard permissibleLevel { item := .loader, powerW := 200000 } d2010 == some 107
#guard permissibleLevel { item := .loader, powerW := 50000 } d2010 == some 101
#guard category { item := .dozer, powerW := 500000 } == .notCovered

-- Lift trucks: Art. 12, Art. 13 or excluded; footnote (2) keeps Stage I (85 + 11 lg 60 = 104.56).
#guard permissibleLevel { item := .liftTruck, powerW := 60000 } d2010 == some 105
#guard category { item := .liftTruck, liftTruckKind := .other, ratedCapacityKg := 5000 } == .markingOnly
#guard category { item := .liftTruck, liftTruckKind := .other, ratedCapacityKg := 12000 } == .noiseLimits
#guard category { item := .liftTruck, containerHandling := true } == .notCovered

-- Footnote (3): single-engine mobile cranes, Stage I until 3 January 2008 included.
def craneSingle : Equipment := { item := .mobileCrane, powerW := 100000, singleEngine := true }
#guard permissibleLevel craneSingle d2004 == some 107
#guard permissibleLevel craneSingle ⟨2008, 1, 3⟩ == some 107
#guard permissibleLevel craneSingle ⟨2008, 1, 4⟩ == some 104
#guard permissibleLevel { craneSingle with singleEngine := false } ⟨2007, 1, 1⟩ == some 104

-- Paver-finishers.
#guard category { item := .paverFinisher, highCompactionScreed := true } == .markingOnly
#guard permissibleLevel { item := .paverFinisher, powerW := 40000, compactingScreed := true } d2010 == some 104
#guard permissibleLevel { item := .paverFinisher, powerW := 40000 } d2010 == some 101

-- Excavators, hoists, winches, motor hoes (83 + 11 lg 20 = 97.3; 80 + 11 lg 20 = 94.3).
#guard permissibleLevel excavator20 d2004 == some 97
#guard permissibleLevel excavator20 d2010 == some 94
#guard permissibleLevel { item := .excavator, powerW := 15000 } d2004 == some 96
#guard permissibleLevel { item := .excavator, powerW := 15001 } d2004 == some 96
#guard permissibleLevel { item := .buildersHoist, powerW := 10000 } d2010 == some 93
#guard permissibleLevel { item := .buildersHoist, powerW := 10000, drive := .electric } d2010 == none
#guard category { item := .constructionWinch, drive := .electric } == .markingOnly
#guard permissibleLevel { item := .motorHoe, powerW := 2000 } d2010 == some 93
#guard category { item := .motorHoe, powerW := 3000 } == .notCovered

-- Hand-held concrete-breakers (94 + 11 lg 20 = 108.3; 96 + 11 lg 30 = 112.2).
#guard permissibleLevel { item := .concreteBreaker, massG := 10000 } d2010 == some 105
#guard permissibleLevel { item := .concreteBreaker, massG := 15000 } d2004 == some 107
#guard permissibleLevel { item := .concreteBreaker, massG := 20000 } d2004 == some 108
#guard permissibleLevel { item := .concreteBreaker, massG := 20000 } d2010 == some 106
#guard permissibleLevel { item := .concreteBreaker, massG := 20000, combustionEngine := true } d2010 == some 108
#guard permissibleLevel { item := .concreteBreaker, massG := 30000 } d2004 == some 112
#guard permissibleLevel { item := .concreteBreaker, massG := 30000 } d2010 == some 110

-- Tower cranes (98 + lg 50 = 99.7).
#guard permissibleLevel { item := .towerCrane, powerW := 50000 } d2004 == some 100
#guard permissibleLevel { item := .towerCrane, powerW := 50000 } d2010 == some 98
#guard permissibleLevel { item := .towerCrane, powerW := 10000 } d2010 == some 97

-- Welding and power generators (Pel).
#guard permissibleLevel { item := .weldingGenerator, elPowerW := 1000 } d2004 == some 97
#guard permissibleLevel { item := .weldingGenerator, elPowerW := 500 } d2004 == some 97
#guard permissibleLevel { item := .weldingGenerator, elPowerW := 500 } d2010 == some 95
#guard permissibleLevel { item := .powerGenerator, elPowerW := 5000 } d2004 == some 99
#guard permissibleLevel { item := .powerGenerator, elPowerW := 5000 } d2010 == some 97
#guard permissibleLevel { item := .powerGenerator, elPowerW := 11000 } d2010 == some 96
#guard category { item := .powerGenerator, elPowerW := 400000 } == .markingOnly

-- Compressors.
#guard permissibleLevel { item := .compressor, powerW := 10000 } d2010 == some 97
#guard permissibleLevel { item := .compressor, powerW := 100000 } d2004 == some 101
#guard permissibleLevel { item := .compressor, powerW := 100000 } d2010 == some 99
#guard category { item := .compressor, powerW := 350000 } == .notCovered

-- Lawnmowers and lawn trimmers (cutting width in mm).
#guard permissibleLevel { item := .lawnmower, cuttingWidthMm := 400 } d2010 == some 96
#guard permissibleLevel { item := .lawnmower, cuttingWidthMm := 600 } d2004 == some 100
#guard permissibleLevel { item := .lawnmower, cuttingWidthMm := 600 } d2010 == some 98
#guard permissibleLevel { item := .lawnmower, cuttingWidthMm := 1000 } d2010 == some 100
#guard permissibleLevel { item := .lawnmower, cuttingWidthMm := 1300 } d2010 == some 105
#guard permissibleLevel { item := .lawnTrimmer, cuttingWidthMm := 300 } d2010 == some 96
#guard category { item := .lawnmower, agriForestryOrMultiPurpose := true, mainComponentPowerW := 25000 } == .notCovered
#guard category { item := .lawnmower, agriForestryOrMultiPurpose := true, mainComponentPowerW := 15000 } == .noiseLimits

-- Art. 2: scope.
#guard category { item := .chainSaw } == .markingOnly
#guard category { item := .hydraulicHammer, entireUnit := false, nonPoweredAttachment := true } == .markingOnly
#guard category { item := .leafBlower, entireUnit := false, nonPoweredAttachment := true } == .notCovered
#guard category { excavator20 with militaryPoliceEmergency := true } == .notCovered
#guard category { item := .refuseVehicle, primarilyTransport := true } == .notCovered
#guard category { item := .snowRemover, isAttachment := true } == .notCovered

-- Arts. 4, 8, 11, 12 and 14: placing on the market.
#guard excavatorPlacing.mayPlace
def tooLoud : Placing := { excavatorPlacing with guaranteed := 95, marking := { shownLevel := some 95 } }
#guard !tooLoud.mayPlace
-- The same level was allowed under Stage I (97 dB in 2004).
#guard ({ tooLoud with date := d2004 } : Placing).mayPlace
#guard !({ excavatorPlacing with procedure := .internalControl } : Placing).mayPlace
#guard !({ excavatorPlacing with measured := 95 } : Placing).mayPlace
#guard !({ excavatorPlacing with marking := { shownLevel := some 93 } } : Placing).mayPlace
#guard !({ excavatorPlacing with declaration := [.manufacturer, .guaranteedLevel] } : Placing).mayPlace
def smallCE : NoiseMarking := { shownLevel := some 94, ce := { heightTenthMm := 30 } }
#guard !({ excavatorPlacing with marking := smallCE } : Placing).mayPlace
def chainSawPlacing : Placing :=
  { equipment := { item := .chainSaw }, date := d2010, measured := 110, guaranteed := 113,
    procedure := .internalControl, marking := { shownLevel := some 113 },
    declaration := requiredItems false }
#guard chainSawPlacing.mayPlace
#guard !({ chainSawPlacing with procedure := .fullQualityAssurance } : Placing).mayPlace
#guard declarationComplete true (requiredItems true)
#guard !declarationComplete true (requiredItems false)
#guard responsible false false == .personPlacing
#guard responsible false true == .authorisedRepresentative

-- Annexes VI to VIII.
#guard checkInTime ⟨2023, 3, 10⟩ ⟨2026, 3, 10⟩
#guard !checkInTime ⟨2023, 3, 10⟩ ⟨2026, 3, 11⟩
#guard !noiseTestsRequired .periodicalChecks false
#guard noiseTestsRequired .randomProductChecks false
#guard ({ meetsPoint32 := false, implementsENISO9001 := true } : QAAssessment).approved
#guard !({ meetsPoint32 := true, experiencedAuditor := false } : QAAssessment).approved

-- Annex III: conformity under the method to be used.
#guard methodToUse excavator20 true false == .beforeMay2025
#guard methodToUse excavator20 true true == .current
#guard methodToUse { item := .chainSaw } true false == .current

-- Arts. 6, 7, 9, 10 and 15.
#guard presumedConforming true true true
#guard !mayImpede true true true
#guard mayShowAtEvent false true
#guard !mayShowAtEvent false false
#guard art9Measure false true true == .restrictOrWithdraw
#guard art9Measure false false false == .none
#guard mustInformCommission (art9Measure true false false)
#guard !art10Compliant true false
#guard !mayAppoint { remunerationIndependent := false }
#guard mustWithdraw true { independent := false }
#guard !mustWithdraw false { independent := false }

-- Art. 17 and Arts. 17a to 17c.
#guard useRuleAllowed .sensitiveAreas
#guard !useRuleAllowed (.userProtection true)
def em : Emergency :=
  { implementingAct := true, crisisRelevant := true, modeActive := true, modeLastDay := ⟨2027, 6, 30⟩ }
def auth : CrisisAuthorisation :=
  { justifiedRequest := true, complianceDemonstrated := true, mandatoryContent := true,
    endDate := ⟨2027, 6, 30⟩ }
#guard auth.lawful em excavator20
#guard !({ auth with endDate := ⟨2027, 7, 1⟩ } : CrisisAuthorisation).lawful em excavator20
#guard !auth.lawful { em with implementingAct := false } excavator20
#guard prioritised em excavator20
#guard !prioritised em { item := .chainSaw }
#guard authorisationValidIn "DE" ["AT"] false "AT"
#guard !authorisationValidIn "DE" ["AT"] false "FR"
#guard authorisationValidIn "DE" [] true "FR"
#guard !mayBearCE true

end EuLaw.Environment.OutdoorNoise
