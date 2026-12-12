import EuLawLean.Digital.RadioEquipment

/-!
# Tests for Directive 2014/53/EU (radio equipment) and the common charger

Dates are checked against the Official Journal, Directive 2022/2380 (Art. 2) and Delegated
Regulations 2022/30, 2023/2444 and 2026/339. Products, charging figures and labels are illustrative.
-/

namespace EuLaw.Digital.RadioEquipmentTests

open EuLaw.Time EuLaw.Digital.RadioEquipment

/-! ## Timeline (Arts. 44, 47 to 51; Directive 2022/2380) -/

#guard entryIntoForce = ⟨2014, 6, 11⟩
#guard amendmentInForce = ⟨2022, 12, 27⟩
#guard decide (transpositionDeadline < applicationDate)
-- Art. 48: placed on 12 June 2017 under Directive 1999/5, still protected; one day later, not.
#guard art48Protected true ⟨2017, 6, 12⟩
#guard !art48Protected true ⟨2017, 6, 13⟩
#guard !art48Protected false ⟨2016, 1, 1⟩
#guard chargingReportDeadline 0 = ⟨2025, 12, 28⟩
#guard chargingReportDeadline 1 = ⟨2030, 12, 28⟩
#guard unbundlingReportDeadline = ⟨2026, 12, 28⟩
#guard memberStateReportDeadline 1 = ⟨2032, 12, 12⟩

/-! ## Scope (Art. 1, Annex I) -/

-- A Wi-Fi router (2.4 GHz = 2 400 000 kHz).
def router : ScopeFacts :=
  { electricalOrElectronic := true, intentionallyRadiates := true,
    forCommunicationOrDetermination := true, frequency_kHz := 2400000,
    amateurNotMadeAvailable := false, marineEquipment := false, airborneAviation := false,
    evaluationKit := false, exclusivelySecurity := false }

#guard router.inScope
-- A ship's radar within Directive 96/98 (Annex I, point 2).
#guard !({ router with marineEquipment := true }).inScope
-- A military-only radio (Art. 1(3)).
#guard !({ router with exclusivelySecurity := true }).inScope
-- A device at 3 000 GHz exactly does not use radio waves (Art. 2(1)(4)).
#guard !({ router with frequency_kHz := 3000000000 }).isRadioEquipment
#guard ({ router with frequency_kHz := 2999999999 }).isRadioEquipment

/-! ## Common charger dates (Art. 3(4), Directive 2022/2380 Art. 2(1)) -/

#guard !Category.mobilePhone.subject ⟨2024, 12, 27⟩
#guard Category.mobilePhone.subject ⟨2024, 12, 28⟩
#guard Category.earbuds.subject ⟨2025, 6, 1⟩
-- Laptops: not on 27 April 2026, but on 28 April 2026.
#guard !Category.laptop.subject ⟨2026, 4, 27⟩
#guard Category.laptop.subject ⟨2026, 4, 28⟩
#guard !Category.laptop.subject ⟨2025, 1, 1⟩
#guard Category.all.all (fun c => c.subject ⟨2026, 4, 28⟩)
#guard Category.all.length == 13

/-! ## Charging specifications (Annex Ia, Part I) -/

-- A phone charging at up to 9 V, 3 A (27 W), USB-C with USB PD.
def phoneCharging : Charging :=
  { wired := true, maxVoltage_mV := 9000, maxCurrent_mA := 3000, maxPower_mW := 27000,
    usbCReceptacle := true, receptacleAccessible := true, usbCCables := true,
    usbPD := true, otherProtocolsKeepPD := true }

#guard phoneCharging.fast
#guard phoneCharging.partI
-- A proprietary connector fails point 2.
#guard !({ phoneCharging with usbCReceptacle := false }).partI
-- A proprietary fast protocol that disables USB PD fails point 3.2.
#guard !({ phoneCharging with otherProtocolsKeepPD := false }).partI
-- Exactly 5 V, 3 A and 15 W: no USB PD needed (point 3 says "higher than").
def basicCharging : Charging :=
  { phoneCharging with
    maxVoltage_mV := 5000, maxCurrent_mA := 3000, maxPower_mW := 15000,
    usbPD := false, otherProtocolsKeepPD := false }
#guard !basicCharging.fast
#guard basicCharging.partI
-- 5 V at 3.25 A (16.25 W): USB PD needed.
#guard ({ basicCharging with maxCurrent_mA := 3250, maxPower_mW := 16250 }).fast
-- 9 V at 1.5 A (13.5 W): USB PD needed because of the voltage.
#guard phone9V.fast && !phone9V.partI
-- Wireless-only earbuds case: no receptacle duty.
#guard ({ phoneCharging with wired := false, usbCReceptacle := false, usbPD := false }).partI

/-! ## Obligation by category and date (Art. 3(4)) -/

def oldPhone : Equipment :=
  { category := some .mobilePhone, charging := { phoneCharging with usbCReceptacle := false } }

-- Placed before 28 December 2024: no Art. 3(4) duty; after: non-compliant.
#guard art3_4Compliant oldPhone ⟨2024, 12, 27⟩
#guard !art3_4Compliant oldPhone ⟨2024, 12, 28⟩

-- A laptop with a barrel connector, placed in March 2026 then in May 2026.
def barrelCharging : Charging :=
  { phoneCharging with
    maxVoltage_mV := 20000, maxCurrent_mA := 5000, maxPower_mW := 100000,
    usbCReceptacle := false, usbPD := false }
def barrelLaptop : Equipment := { category := some .laptop, charging := barrelCharging }
#guard art3_4Compliant barrelLaptop ⟨2026, 3, 1⟩
#guard !art3_4Compliant barrelLaptop ⟨2026, 5, 1⟩

-- A smartwatch is not listed in Annex Ia.
def watch : Equipment := { category := none, charging := { phoneCharging with usbCReceptacle := false } }
#guard art3_4Compliant watch ⟨2027, 1, 1⟩

/-! ## Unbundling, pictogram and label (Arts. 3a, 10(8)) -/

#guard art3a_1 true ⟨true, true⟩
#guard !art3a_1 true ⟨true, false⟩
#guard art3a_1 true ⟨false, true⟩
#guard art3a_1 false ⟨true, false⟩

def picto : Pictogram :=
  { saysIncluded := false, dimensionA := 70, onPackaging := true, visibleLegible := true,
    closeToPrice := true }
#guard pictogramOk false true picto
-- Wrong format (says "not included" while a charger is in the box).
#guard !pictogramOk true false picto
-- 6.9 mm is too small.
#guard !pictogramOk false false { picto with dimensionA := 69 }
-- Online shop, pictogram not near the price.
#guard !pictogramOk false true { picto with closeToPrice := false }
#guard pictogramOk false false { picto with closeToPrice := false }

def needs : PowerNeeds := { minW := 15, maxW := 27 }
def label : Label :=
  { shownMinW := 15, shownMaxW := 27, showsUSBPD := true, dimensionA := 80, inInstructions := true,
    placement := .stickerOnPackaging, visibleLegible := true, closeToPrice := true }
#guard labelOk phoneCharging needs true true true label
-- `USB PD` must be shown when supported.
#guard !labelOk phoneCharging needs true true true { label with showsUSBPD := false }
-- Wrong figure.
#guard !labelOk phoneCharging needs true true true { label with shownMaxW := 25 }
-- Not in the instructions.
#guard !labelOk phoneCharging needs true true false { label with inInstructions := false }
-- No packaging: sticker on the equipment, not on (absent) packaging.
#guard labelOk phoneCharging needs false true false { label with placement := .stickerOnEquipment }
#guard !labelOk phoneCharging needs false true false label
-- Separate document only where size or nature allows nothing else.
#guard !labelOk phoneCharging needs true true false { label with placement := .separateDocument }
#guard labelOk phoneCharging needs true false false { label with placement := .separateDocument }

#guard labelDuty .importer && labelDuty .distributor && !labelDuty .authorisedRepresentative
#guard effectiveRole .importer false true == .manufacturer
#guard effectiveRole .importer false false == .importer

def phone : Equipment := { category := some .mobilePhone, charging := phoneCharging }
def listing : Listing :=
  { equipment := phone, power := needs, offer := ⟨true, true⟩, chargerIncluded := false,
    distanceSelling := true, hasPackaging := true, sizeAllowsOtherwise := true,
    pictogram := picto, label := label }
#guard chargingDuties listing ⟨2025, 3, 1⟩
-- Bundled-only offer infringes Art. 3a(1) from 28 December 2024, not before.
#guard !chargingDuties { listing with offer := ⟨true, false⟩ } ⟨2025, 3, 1⟩
#guard chargingDuties { listing with offer := ⟨true, false⟩ } ⟨2024, 12, 1⟩

/-! ## Essential requirements and Delegated Regulation 2022/30 -/

-- A smart speaker: internet-connected, processes personal data, in-app payments.
def speaker : CyberFacts :=
  { internetConnected := true, processesData := true, childcare := false, toy := false,
    wearable := false, transfersMoney := true, medicalDevice := false,
    aviationVehicleOrToll := false }
#guard cyberPoints speaker ⟨2025, 8, 1⟩ == [.d, .e, .f]
-- Not before 1 August 2025 (the original 1 August 2024 date was postponed).
#guard cyberPoints speaker ⟨2024, 8, 1⟩ == []
#guard cyberPoints speaker ⟨2025, 7, 31⟩ == []
-- Repealed by Delegated Regulation 2026/339: nothing for items placed from 11 December 2027.
#guard cyberPoints speaker ⟨2027, 12, 10⟩ == [.d, .e, .f]
#guard cyberPoints speaker ⟨2027, 12, 11⟩ == []
#guard requirements phone speaker ⟨2028, 1, 1⟩ == [.safety, .emc, .spectrum, .charging]
#guard router.lowVoltageDirectiveApplies == false
-- Art. 3 of 2022/30 and Arts. 1 and 2 of 2026/339: the two entry dates are distinct
-- from the dates when the market-placement rules change.
#guard delegatedActInForce == ⟨2022, 2, 1⟩
#guard repealingActInForce == ⟨2026, 5, 19⟩
#guard pointsForReview speaker cyberDate ⟨2025, 7, 31⟩ == none
#guard pointsForReview speaker cyberOriginalDate cyberRepeal == some []
#guard pointsForReview speaker ⟨2025, 7, 31⟩ cyberRepeal == some []
#guard pointsForReview speaker cyberDate cyberDate == some [.d, .e, .f]
#guard pointsForReview speaker cyberDate cyberRepeal == some [.d, .e, .f]
#guard pointsForReview speaker repealingActInForce ⟨2028, 2, 1⟩ == some [.d, .e, .f]
#guard pointsForReview speaker ⟨2027, 12, 10⟩ ⟨2028, 2, 1⟩ == some [.d, .e, .f]
#guard pointsForReview speaker cyberRepeal ⟨2028, 2, 1⟩ == some []
-- Art. 2 of 2022/30: review on a later date also preserves the original exceptions.
#guard pointsForReview { speaker with medicalDevice := true } cyberDate cyberRepeal == some []
#guard pointsForReview { speaker with aviationVehicleOrToll := true } cyberDate cyberRepeal == some [.d]

-- A non-connected baby monitor processing personal data: point (e) only.
def babyMonitor : CyberFacts :=
  { speaker with internetConnected := false, childcare := true, transfersMoney := false }
#guard cyberPoints babyMonitor ⟨2026, 1, 1⟩ == [.e]
-- A connected glucose monitor under the MDR: none.
#guard cyberPoints { speaker with medicalDevice := true } ⟨2026, 1, 1⟩ == []
-- A car under Regulation 2019/2144: point (d) only.
#guard cyberPoints { speaker with aviationVehicleOrToll := true } ⟨2026, 1, 1⟩ == [.d]

#guard requirements phone speaker ⟨2026, 1, 1⟩ ==
  [.safety, .emc, .spectrum, .art3_3 .d, .art3_3 .e, .art3_3 .f, .charging]
#guard requirements phone speaker ⟨2024, 1, 1⟩ == [.safety, .emc, .spectrum]

/-! ## Conformity assessment (Art. 17) and CE marking (Arts. 19, 20) -/

-- With harmonised standards for every requirement, Module A suffices.
#guard assessmentOk (requirements phone speaker ⟨2026, 1, 1⟩) (fun _ => true) .annexII
-- Without a cybersecurity standard applied in full, Module A is excluded for point (d).
#guard !assessmentOk (requirements phone speaker ⟨2026, 1, 1⟩)
  (fun r => r != .art3_3 .d) .annexII
#guard assessmentOk (requirements phone speaker ⟨2026, 1, 1⟩)
  (fun r => r != .art3_3 .d) .annexIII
-- Before 1 August 2025, without any harmonised standard, Module A is still excluded because of
-- Art. 3(2) (spectrum).
#guard !assessmentOk (requirements phone speaker ⟨2024, 1, 1⟩) (fun _ => false) .annexII

def ce : CEMarking :=
  { height := 30, visibleLegible := true, indelible := true, onEquipmentOrPlate := true,
    equipmentImpossible := false, onPackaging := true, beforePlacing := true, nbNumber := false,
    nbNumberSameHeight := false }
-- 3 mm is fine for radio equipment (Art. 19(2)).
#guard ceOk .annexII ce
#guard ceOk .annexIII ce
-- Annex IV: the notified body number is required.
#guard !ceOk .annexIV ce
#guard ceOk .annexIV { ce with nbNumber := true, nbNumberSameHeight := true }
#guard !ceOk .annexII { ce with onPackaging := false }
#guard !ceRequired true && ceRequired false

/-! ## Documentation (Arts. 10(4), 10(9), 15) -/

#guard retentionEnd ⟨2025, 3, 1⟩ = ⟨2035, 3, 1⟩
#guard retentionEnd ⟨2024, 2, 29⟩ = ⟨2034, 2, 28⟩
#guard declarationOk false true true
#guard !declarationOk false true false

end EuLaw.Digital.RadioEquipmentTests
