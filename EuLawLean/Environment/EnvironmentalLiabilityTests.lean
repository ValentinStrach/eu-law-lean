import EuLawLean.Environment.EnvironmentalLiability

/-!
# Tests for Directive 2004/35/CE (Environmental Liability Directive)

Realistic cases on Arts. 2, 3, 4, 5, 6, 8, 10, 12, 13, 17 and 18 and Annexes I to III.
-/

namespace EuLaw.Environment.EnvironmentalLiabilityTests

open EuLaw.Time
open EuLaw.Environment.EnvironmentalLiability

-- Fixtures
-- A chemical plant (Annex III point 7) spilling solvents into a river, 10 March 2025.
def chemicalPlant : Activity := { occupational := true, annexIII := some .dangerousSubstances }
def riverDamage : DamageFacts := .water { significantWfdEffect := true }
def spill2025 : Event := { date := ⟨2025, 3, 10⟩ }
def spillCase : Case :=
  { activity := chemicalPlant, damage := riverDamage, fault := false, cause := {}, event := spill2025 }

-- A farmer (not Annex III) draining a wetland habitat of Annex I of Directive 92/43.
def farm : Activity := { occupational := true, annexIII := none }
def wetland : DamageFacts := .species { protectedResource := true, measurableChange := true, significantEffect := true }
def drainage : Event := { date := ⟨2020, 9, 1⟩ }
def negligentFarm : Case := { activity := farm, damage := wetland, fault := true, cause := {}, event := drainage }
def diligentFarm : Case := { negligentFarm with fault := false }
def farmWater : Case := { negligentFarm with damage := riverDamage }

def asOf2026 : Date := ⟨2026, 12, 11⟩

-- Art. 3(1)(a): strict liability for the Annex III plant.
#guard applies {} spillCase asOf2026 = true
-- Art. 3(1)(b): fault needed outside Annex III, and only for species and habitats damage.
#guard applies {} negligentFarm asOf2026 = true
#guard applies {} diligentFarm asOf2026 = false
#guard applies {} farmWater asOf2026 = false
-- Art. 2(7): a non-occupational activity is outside the Directive.
#guard inScope {} { occupational := false, annexIII := none } .speciesHabitats true = false

-- Annex III points 1 and 2 exclusions.
#guard Activity.isAnnexIII {} { occupational := true, annexIII := some .ippcInstallation, researchInstallation := true } = false
def sludge : Activity := { occupational := true, annexIII := some .wasteManagement, sewageSludgeSpreading := true }
#guard sludge.isAnnexIII {} = true
#guard sludge.isAnnexIII { excludeSewageSludge := true } = false
-- Annex III point 14 (Directive 2009/31): CO2 storage.
#guard Activity.isAnnexIII {} { occupational := true, annexIII := some .co2Storage } = true

-- Annex I significance.
#guard SpeciesFacts.significant { protectedResource := true, measurableChange := true, significantEffect := true, withinNaturalFluctuation := true } = false
#guard SpeciesFacts.significant { protectedResource := true, measurableChange := true, significantEffect := false, provenHealthEffect := true } = true
#guard SpeciesFacts.isDamage { protectedResource := true, measurableChange := true, significantEffect := true, previouslyAuthorised := true } = false
-- Art. 2(1)(b)(ii) (Directive 2013/30): marine waters.
#guard WaterFacts.isDamage { significantWfdEffect := false, significantMarineEffect := true } = true
#guard WaterFacts.isDamage { significantWfdEffect := false, significantMarineEffect := true, marineAspectCoveredByWfd := true } = false
-- Art. 2(1)(c): land contamination without significant health risk is not land damage.
#guard LandFacts.isDamage { contamination := true, significantHealthRisk := false } = false

-- Art. 4 exceptions.
def warCase : Case := { spillCase with cause := { armedConflict := true } }
#guard applies {} warCase asOf2026 = false
def tankerCase : Case := { spillCase with cause := { annexIV := some .clc1992, annexIVInForce := true } }
#guard applies {} tankerCase asOf2026 = false
def diffuseLinked : Case := { spillCase with cause := { diffuse := true, causalLink := true } }
#guard applies {} diffuseLinked asOf2026 = true
def diffuseUnlinked : Case := { spillCase with cause := { diffuse := true, causalLink := false } }
#guard applies {} diffuseUnlinked asOf2026 = false
def defenceBase : Case := { spillCase with activity := { chemicalPlant with defence := true } }
#guard applies {} defenceBase asOf2026 = false

-- Art. 17: temporal application.
#guard temporallyApplicable { date := ⟨2007, 4, 29⟩ } asOf2026 = false
#guard temporallyApplicable { date := ⟨2007, 4, 30⟩ } asOf2026 = true
#guard temporallyApplicable { date := ⟨2010, 1, 1⟩, activityFinishedBefore2007 := true } asOf2026 = false
def ev2008 : Event := { date := ⟨2008, 5, 15⟩ }
#guard temporallyApplicable ev2008 ⟨2038, 5, 15⟩ = true
#guard temporallyApplicable ev2008 ⟨2038, 5, 16⟩ = false
-- Leap day event: 30 years later there is no 29 February, so the last day is 28 February.
#guard thirtyYearEnd { date := ⟨2008, 2, 29⟩ } = (Date.mk 2038 2 28).toDays

-- Arts. 5 and 6: operator duties.
#guard operatorDuties .imminentThreat false false = [.preventiveMeasures]
#guard operatorDuties .imminentThreat true false = [.preventiveMeasures, .informAuthority]
#guard operatorDuties .damageOccurred false false = [.informAuthority, .controlDamageFactors, .remedialMeasures, .proposeRemedialMeasures]
#guard operatorDuties .damageOccurred false true = [.informAuthority, .controlDamageFactors, .remedialMeasures]
-- Arts. 5(4) and 6(3).
#guard authorityMayActItself {} = false
#guard authorityMayActItself { unidentified := true } = true

-- Annex II remediation.
#guard requiredRemediation .water { primaryFullyRestores := false, interimLosses := true } = [.primary, .complementary, .compensatory]
#guard requiredRemediation .speciesHabitats { primaryFullyRestores := true, interimLosses := false } = [.primary]
#guard requiredRemediation .water { primaryFullyRestores := false, interimLosses := true, noSignificantRisk := true, costDisproportionate := true } = []
#guard requiredRemediation .land { primaryFullyRestores := false, interimLosses := true } = [.landRiskRemoval]

-- Art. 8 costs.
#guard operatorBearsCosts {} .remedial {} = true
#guard operatorBearsCosts {} .preventive { thirdPartyDespiteSafety := true } = false
#guard operatorBearsCosts {} .remedial { compulsoryOrder := true } = false
#guard operatorBearsCosts {} .remedial { compulsoryOrder := true, orderFromOwnEmission := true } = true
def lenient : NationalOptions := { permitDefence := true, stateOfArtDefence := true }
#guard operatorBearsCosts lenient .remedial { notAtFault := true, stateOfArt := true } = false
#guard operatorBearsCosts lenient .preventive { notAtFault := true, stateOfArt := true } = true
#guard operatorBearsCosts lenient .remedial { notAtFault := false, permitCompliant := true } = true
-- Art. 8(2): recovery would cost 5 000 EUR for 3 000 EUR recoverable.
#guard mayWaiveRecovery 500000 300000 true = true
#guard mayWaiveRecovery 100000 300000 true = false
-- Art. 9: national allocation of 1 200 000 EUR, 25 % share.
#guard claimable .proportionate 120000000 2500 = 30000000
#guard claimable .jointAndSeveral 120000000 2500 = 120000000

-- Art. 10: measures completed 29 February 2024, operator identified 1 June 2023.
#guard recoveryStart ⟨2024, 2, 29⟩ ⟨2023, 6, 1⟩ = ⟨2024, 2, 29⟩
#guard recoveryLastDay ⟨2024, 2, 29⟩ ⟨2023, 6, 1⟩ = (Date.mk 2029 2 28).toDays
#guard recoveryTimely ⟨2024, 2, 29⟩ ⟨2023, 6, 1⟩ ⟨2029, 2, 28⟩ = true
#guard recoveryTimely ⟨2024, 2, 29⟩ ⟨2023, 6, 1⟩ ⟨2029, 3, 1⟩ = false
-- Later identification (operator found 3 March 2026) moves the start.
#guard recoveryLastDay ⟨2024, 2, 29⟩ ⟨2026, 3, 3⟩ = (Date.mk 2031 3 3).toDays

-- Arts. 12 and 13.
#guard mayRequestAction {} { environmentalNgo := true } .imminentThreat = true
#guard mayRequestAction { excludeThreatsFromRequests := true } { environmentalNgo := true } .imminentThreat = false
#guard mayRequestAction {} {} .damageOccurred = false
#guard mustConsider {} { affected := true } .damageOccurred true false = false
#guard reviewAccess { rightImpaired := true } = true

-- Art. 18 and dates.
#guard informationCollection 1 = ⟨2027, 4, 30⟩
#guard evaluationBefore 1 = ⟨2028, 4, 30⟩
#guard entryIntoForce < transposition

end EuLaw.Environment.EnvironmentalLiabilityTests
