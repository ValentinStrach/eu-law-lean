import EuLawLean.Environment.VehicleCircularity2026

/-! Tests for Regulation (EU) 2026/1738 on vehicle circularity and end-of-life vehicles
(consolidated 02026R1738-20260724), as it stands on 25 December 2026. -/

namespace EuLaw.Environment.VehicleCircularity2026Tests

open EuLaw.Time
open EuLaw.Environment.VehicleCircularity2026

-- Art. 59: entry into force on 13 August 2026, application from 1 September 2028.
#guard entryIntoForce == ⟨2026, 8, 13⟩
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2026, 7, 24⟩ none == ⟨2026, 8, 13⟩
#guard applicationDate == ⟨2028, 9, 1⟩
-- On 25 December 2026 the methodology empowerment of Art. 4(3) applies, Art. 4(1) does not.
#guard binding .art4_3 modelDate && !binding .art4_1 modelDate
-- Art. 53 (battery restrictions moved into Regulation 2023/1542) applies since 13 August 2026.
#guard binding .art53 ⟨2026, 8, 13⟩ && !binding .art53 ⟨2026, 8, 12⟩
-- Art. 37(3) empowerment: not on 13 September 2026, yes on 14 September 2026.
#guard !binding .art37_3 ⟨2026, 9, 13⟩ && binding .art37_3 ⟨2026, 9, 14⟩
-- Certificates of destruction (Art. 25) from 1 September 2028; EPR (Art. 16) a year later.
#guard !binding .art25 ⟨2028, 8, 31⟩ && binding .art25 ⟨2028, 9, 1⟩
#guard !binding .art16 ⟨2028, 9, 1⟩ && binding .art16 ⟨2029, 9, 1⟩
-- Art. 33(1) from 1 January 2030, Art. 33(2) from 1 January 2032, export controls 1 Sept 2031.
#guard !binding .art33_1 ⟨2029, 12, 31⟩ && binding .art33_1 ⟨2030, 1, 1⟩
#guard !binding .art33_2 ⟨2031, 12, 31⟩ && binding .art33_2 ⟨2032, 1, 1⟩
#guard !binding .art39 ⟨2031, 8, 31⟩ && binding .art39 ⟨2031, 9, 1⟩
-- Art. 55 (type-approval amendments) only from 1 September 2032.
#guard !binding .art55 ⟨2032, 8, 31⟩ && binding .art55 ⟨2032, 9, 1⟩

-- Art. 57: today Directive 2000/53/EC still governs free take-back; it stops on 1 Sept 2028.
#guard EuLaw.Environment.EndOfLifeVehicles.applicableOn .art5_4_first modelDate
#guard !EuLaw.Environment.EndOfLifeVehicles.applicableOn .art5_4_first applicationDate
-- Directive 2005/64/EC: applies on 30 August 2032, not on 31 August 2032.
#guard dir2005_64AppliesOn ⟨2032, 8, 30⟩ && !dir2005_64AppliesOn ⟨2032, 8, 31⟩
-- Art. 57(4): cross-references to Directive 2005/64/EC until 14 August 2032.
#guard readAsDirective2005_64 ⟨2032, 8, 14⟩ && !readAsDirective2005_64 ⟨2032, 8, 15⟩

-- Art. 2: scope.
/-- Art. 2(1)(a): a passenger car (M1). -/
def car : Vehicle := { kind := .approved .M1 }
/-- Art. 2(1)(a): a light van (N1). -/
def van : Vehicle := { kind := .approved .N1 }
/-- Art. 2(1)(b): an ambulance, a special purpose vehicle of category M1. -/
def ambulance : Vehicle := { kind := .approved .M1, specialPurpose := true }
/-- Art. 2(1)(c): a coach (M3). -/
def coach : Vehicle := { kind := .approved .M3 }
/-- Art. 2(1)(c): a heavy lorry (N3). -/
def truck : Vehicle := { kind := .approved .N3 }
/-- Art. 2(1)(e): a high-performance motorcycle (L3e-A3). -/
def motorbike : Vehicle := { kind := .lcat .L3eA3 }
/-- Art. 2(1)(e): a two-wheel moped (L1e-B) not designed to pedal. -/
def moped : Vehicle := { kind := .lcat .L1eB }
/-- Art. 2(2)(i): an L1e-B moped designed to pedal. -/
def pedalMoped : Vehicle := { kind := .lcat .L1eB, designedToPedal := true }
/-- Art. 2(2)(e): a car of historical interest. -/
def oldtimer : Vehicle := { kind := .approved .M1, historicalInterest := true }
/-- Art. 2(2)(g): a trailer caravan. -/
def caravan : Vehicle := { kind := .approved .O2, trailerCaravan := true }
/-- Art. 2(2)(h): a fire engine built by a small-volume manufacturer. -/
def svmFireTruck : Vehicle :=
  { kind := .approved .N3, specialPurpose := true, smallVolumeManufacturer := true }
#guard !inScopeOn car modelDate && inScopeOn car ⟨2028, 9, 1⟩ && inScopeOn van ⟨2028, 9, 1⟩
#guard !inScopeOn ambulance ⟨2029, 8, 31⟩ && inScopeOn ambulance ⟨2029, 9, 1⟩
#guard !inScopeOn coach ⟨2031, 8, 31⟩ && inScopeOn coach ⟨2031, 9, 1⟩
#guard inScopeOn motorbike ⟨2031, 9, 1⟩ && inScopeOn moped ⟨2031, 9, 1⟩
#guard !inScopeOn pedalMoped ⟨2035, 1, 1⟩
#guard !inScopeOn oldtimer ⟨2035, 1, 1⟩ && !inScopeOn caravan ⟨2035, 1, 1⟩
#guard !inScopeOn svmFireTruck ⟨2035, 1, 1⟩
-- Art. 2(3): for a truck, Art. 4 and Art. 33 do not apply; collection (Art. 23) does from 2031.
#guard !provisionApplies truck false (.art 4) ⟨2033, 1, 1⟩
#guard !provisionApplies truck false (.art 33) ⟨2033, 1, 1⟩
#guard provisionApplies truck false (.art 23) ⟨2033, 1, 1⟩
-- Art. 2(4): a motorbike gets the certificate of destruction but not the export chapter.
#guard provisionApplies motorbike false (.art 25) ⟨2032, 1, 1⟩
#guard !provisionApplies motorbike false (.art 39) ⟨2032, 1, 1⟩
-- Art. 2(6)(g): a Member State may exempt mopeds from Art. 25, but not motorbikes.
#guard !provisionApplies moped true (.art 25) ⟨2032, 1, 1⟩
#guard provisionApplies motorbike true (.art 25) ⟨2032, 1, 1⟩
#guard provisionApplies moped true (.art 23) ⟨2032, 1, 1⟩
#guard !provisionApplies moped true .art23_6 ⟨2032, 1, 1⟩
-- Art. 2(5): an ambulance is outside the export chapter and Art. 36, within Art. 25.
#guard !provisionApplies ambulance false (.art 39) ⟨2032, 1, 1⟩
#guard !provisionApplies ambulance false (.art 36) ⟨2032, 1, 1⟩
#guard provisionApplies ambulance false (.art 25) ⟨2032, 1, 1⟩
-- Art. 2(5)(t): Art. 37(1) is disapplied, Art. 37(2) is not.
#guard !provisionApplies ambulance false .art37_1 ⟨2032, 1, 1⟩
#guard provisionApplies ambulance false (.art 37) ⟨2032, 1, 1⟩

-- Art. 4: a car type approved on 15 March 2033 with 86.0 % recyclability and 94.5 % recoverability.
#guard art4Applies car ⟨2033, 3, 15⟩
#guard !art4Compliant car ⟨2033, 3, 15⟩ 860 945
#guard art4Compliant car ⟨2033, 3, 15⟩ 860 950
-- A type approved on 1 June 2032 is outside Art. 4 (Directive 2005/64/EC still applies).
#guard !art4Applies car ⟨2032, 6, 1⟩ && dir2005_64AppliesOn ⟨2032, 6, 1⟩
-- Art. 5(4): the heavy-metal ban reaches 2033 car types, not truck types.
#guard heavyMetalBanApplies car ⟨2033, 1, 1⟩ && !heavyMetalBanApplies truck ⟨2033, 1, 1⟩

-- Art. 6: a car type approved on 1 October 2032 with 200 kg of plastic.
-- 24 kg recycled in the Union from post-consumer packaging, 8 kg from end-of-life vehicles in
-- Türkiye at an Annex XIII installation: 32 kg = 16 % >= 15 %; closed loop 8 kg >= 6 kg (3 %).
/-- Art. 6: plastic content of a 2032 car type. -/
def plastics2032 : PlasticContent :=
  { plasticGrams := 200000,
    batches := [⟨24000, true, true, false, false⟩, ⟨8000, true, false, true, true⟩] }
#guard recycledPlasticTargetPct ⟨2032, 10, 1⟩ == some 15
#guard plastics2032.countedGrams ⟨2032, 10, 1⟩ == 32000
#guard art6Compliant car plastics2032 ⟨2032, 10, 1⟩
-- The same plastics fall short of the 25 % target for a type approved in 2037.
#guard !art6Compliant car plastics2032 ⟨2037, 1, 1⟩
-- Without the closed-loop batch the 3 % sub-target fails even with 32 kg of other recycled plastic.
/-- Art. 6(2): plastic content without recycled plastic from vehicles. -/
def plasticsNoLoop : PlasticContent :=
  { plasticGrams := 200000, batches := [⟨32000, true, true, false, false⟩] }
#guard !art6Compliant car plasticsNoLoop ⟨2032, 10, 1⟩
-- Pre-consumer recycled plastic does not count.
#guard !(RecycledBatch.counts ⟨1000, false, true, false, false⟩ ⟨2033, 1, 1⟩)
-- A third-country batch would not have counted before 14 August 2030.
#guard !(RecycledBatch.counts ⟨1000, true, false, true, false⟩ ⟨2030, 8, 13⟩)

-- Art. 16 and Art. 3(23): an importer bringing new cars into Belgium in 2030 is a producer;
-- a private person reselling is not.
#guard eprApplies ⟨.importer, true, true⟩ ⟨2030, 1, 1⟩
#guard !eprApplies ⟨.other, false, true⟩ ⟨2030, 1, 1⟩
-- Art. 17(1): individual fulfilment is closed where the Member State requires a PRO.
#guard !fulfilmentAllowed .individual true && fulfilmentAllowed .collective true
-- Arts. 18 and 19: an unregistered producer may still sell today, not after 1 September 2029.
#guard mayMakeAvailable ⟨false, false⟩ false modelDate
#guard !mayMakeAvailable ⟨true, false⟩ false ⟨2029, 9, 1⟩
#guard mayMakeAvailable ⟨true, true⟩ false ⟨2029, 9, 1⟩
-- An early register (Member State set it up for 1 September 2028) binds from that date.
#guard !mayMakeAvailable ⟨true, false⟩ true ⟨2028, 10, 1⟩
-- Art. 19(8)(b): complete application on Monday 3 September 2029; 12 weeks: 26 November 2029.
#guard registrationDeadline [] ⟨2029, 9, 3⟩ == ⟨2029, 11, 26⟩
-- Art. 18(5): self-control on 1 October 2029, next due 1 October 2032.
#guard nextSelfControlDue ⟨2029, 10, 1⟩ == ⟨2032, 10, 1⟩
-- Art. 20: a 2020 car in a Member State that used the significant-part option.
#guard costShare car ⟨2020, 5, 1⟩ true true == .significantPart
#guard costShare car ⟨2027, 5, 1⟩ true true == .full
#guard costShare ambulance ⟨2030, 5, 1⟩ true false == .collectionAndDepollution
-- Art. 20(2): 12.5 % market share of EUR 400 000 orphan costs is EUR 50 000.
#guard orphanContribution 40000000 1250 == 5000000
#guard multiStageContributionDue false && !multiStageContributionDue true

-- Art. 23(5)(c): received Tuesday 2 October 2029, transfer due 2 December 2029 (a Sunday),
-- so Monday 3 December 2029.
#guard transferDeadline [] ⟨2029, 10, 2⟩ == ⟨2029, 12, 3⟩
#guard transferredInTime [] ⟨2029, 10, 2⟩ ⟨2029, 12, 3⟩
#guard !transferredInTime [] ⟨2029, 10, 2⟩ ⟨2029, 12, 4⟩
-- Art. 24(1): a motor caravan still lived in need not be delivered.
#guard mustDeliver true false && !mustDeliver true true
-- Art. 24: free delivery cases.
#guard ({} : Delivery).freeOfCharge
#guard !({ missing := [.engine] } : Delivery).freeOfCharge
#guard ({ missing := [.evBattery], batteryDocumented := true } : Delivery).freeOfCharge
#guard !({ missing := [.evBattery] } : Delivery).freeOfCharge
#guard !({ missing := [.evBattery, .engine], batteryDocumented := true } : Delivery).freeOfCharge
#guard ({ missing := [.engine, .bodywork], technicalTotalLoss := true } : Delivery).freeOfCharge
#guard !({ technicalTotalLoss := true, wasteAdded := true } : Delivery).freeOfCharge
-- Art. 25: issuers.
#guard mayIssueCertificate .authorisedTreatmentFacility true false
#guard mayIssueCertificate .authorisedTreatmentFacility false true
#guard !mayIssueCertificate .other true true
#guard !mayCancelRegistration false && mayCancelRegistration true
-- Arts. 26(2)(f) and 28(1): delivered Monday 3 September 2029.
#guard depollutionDeadline [] ⟨2029, 9, 3⟩ == ⟨2029, 10, 3⟩
#guard treatmentDeadline [] ⟨2029, 9, 3⟩ == ⟨2030, 9, 3⟩

-- Art. 33: 2031 data: 10 000 t, 8 600 t recycled, 9 400 t recovered: recovery target missed.
#guard !meetsArt33 2031 ⟨10000000, 8600000, 9400000⟩ 0 0
#guard meetsArt33 2031 ⟨10000000, 8600000, 9500000⟩ 0 0
-- 2032: plastic recycling of 280 t out of 1 000 t fails the 30 % target.
#guard !meetsArt33 2032 ⟨10000000, 8600000, 9500000⟩ 1000000 280000
#guard meetsArt33 2032 ⟨10000000, 8600000, 9500000⟩ 1000000 300000
-- 2029: Art. 33 does not yet apply (Directive 2000/53/EC Art. 7(2)(b) does).
#guard meetsArt33 2029 ⟨10000000, 0, 0⟩ 0 0
#guard EuLaw.Environment.EndOfLifeVehicles.targetsForYear 2029 == some .from2015
-- Art. 35(2).
#guard countsTowardsTargets false true && !countsTowardsTargets false false

-- Annex I: status of vehicles.
/-- Annex I, Part A(c): a car submerged above the dashboard. -/
def flooded : Condition := { partA := { submergedAboveDashboard := true } }
#guard status [] flooded ⟨2030, 1, 1⟩ == .elv
#guard status [] { flooded with exempted := true } ⟨2030, 1, 1⟩ == .notElv
-- Part B (repair cost above value): assessed 1 March 2030, not repaired.
/-- Annex I, Part B(c): a car whose repair costs exceed its value, assessed. -/
def damaged : Condition := { partB := true, assessment := some ⟨2030, 3, 1⟩ }
#guard status [] { damaged with assessment := none } ⟨2030, 1, 1⟩ == .needsAssessment
#guard status [] damaged ⟨2034, 12, 31⟩ == .notElv
#guard assessmentExpiry [] ⟨2030, 3, 1⟩ == ⟨2035, 3, 1⟩
#guard status [] damaged ⟨2035, 3, 2⟩ == .elv
#guard status [] { damaged with roadworthinessObtained := true } ⟨2036, 1, 1⟩ == .notElv
#guard isUsedVehicle [] damaged ⟨2031, 1, 1⟩
#guard !isUsedVehicle [] { damaged with registered := false } ⟨2031, 1, 1⟩
-- Art. 36: a dealer needs documentation; so does a private online sale without handover.
#guard !transferCompliant ⟨true, false, false⟩ .none
#guard transferCompliant ⟨true, false, false⟩ .roadworthiness
#guard !transferCompliant ⟨false, false, true⟩ .none
#guard transferCompliant ⟨false, true, false⟩ .annexIAssessment

-- Art. 39: export of a used car in October 2031.
#guard exportChapterApplies car ⟨2031, 10, 1⟩ && !exportChapterApplies car ⟨2031, 8, 1⟩
#guard mayBeExported .notElv true false && !mayBeExported .notElv false false
#guard mayBeExported .notElv false true
#guard !simplificationsAvailable
-- Arts. 42 to 44: suspended Thursday 2 October 2031; four working days end Wednesday 8 October.
/-- Art. 42(1): an export release suspended on 2 October 2031. -/
def susp : Suspension := { suspendedOn := ⟨2031, 10, 2⟩ }
#guard Date.ofDays (maintainWindowEnd [] susp) == ⟨2031, 10, 8⟩
#guard outcome [] susp ⟨2031, 10, 8⟩ == .suspended
#guard outcome [] susp ⟨2031, 10, 9⟩ == .released
/-- Art. 43(1)(a): suspension maintained at the request made within four working days. -/
def timely : Suspension := { susp with maintainRequestedOn := some ⟨2031, 10, 7⟩ }
/-- Art. 43(1)(a): request to maintain made after the four working days. -/
def late : Suspension := { susp with maintainRequestedOn := some ⟨2031, 10, 9⟩ }
#guard outcome [] timely ⟨2031, 10, 20⟩ == .suspended
#guard outcome [] late ⟨2031, 10, 20⟩ == .released
#guard outcome [] { susp with approved := true } ⟨2031, 10, 3⟩ == .released
#guard outcome [] { susp with nonCompliant := true } ⟨2031, 10, 20⟩ == .refused

end EuLaw.Environment.VehicleCircularity2026Tests
