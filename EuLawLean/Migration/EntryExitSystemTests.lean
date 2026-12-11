import EuLawLean.Migration.EntryExitSystem

/-!
# Regulation (EU) 2017/2226 (Entry/Exit System): tests

Invented but realistic travellers at the external borders, checked with `#guard`: dates and the
progressive start under Regulation (EU) 2025/1534, scope, data recorded, refusals, the automated
calculator, retention, and access by authorities. Roll-out figures, histories and requests are
hypothetical inputs, not facts.
-/

namespace EuLaw.Migration.EntryExitSystem.Tests

open EuLaw.Time EuLaw.Migration.EntryExitSystem

/-! ## Dates (Arts. 66 and 73; Regulation 2025/1534) -/

#guard entryIntoForce == ⟨2017, 12, 29⟩
#guard startOfOperations == ⟨2025, 10, 12⟩
#guard !applies ⟨2025, 10, 11⟩ && applies ⟨2025, 10, 12⟩
-- Day 1 of the progressive start is 12 October 2025; day 180 is 9 April 2026.
#guard progressiveDay ⟨2025, 10, 12⟩ == some 1 && progressiveDay ⟨2026, 4, 9⟩ == some 180
#guard progressiveDay ⟨2026, 4, 10⟩ == none && progressiveDay ⟨2025, 10, 11⟩ == none
#guard milestone 30 == ⟨2025, 11, 10⟩ && milestone 90 == ⟨2026, 1, 9⟩
#guard milestone 150 == ⟨2026, 3, 10⟩ && milestone 170 == ⟨2026, 3, 30⟩
#guard carrierWebServiceFrom == ⟨2026, 1, 9⟩
-- Cessation dates of Regulation 2025/1534 (Art. 8(2)).
#guard ceasesOn 180 == ⟨2026, 4, 10⟩ && ceasesOn 210 == ⟨2026, 5, 10⟩
#guard ceasesOn 330 == ⟨2026, 9, 7⟩ && ceasesOn 360 == ⟨2026, 10, 7⟩
#guard longCessation == ⟨2031, 4, 10⟩
-- The calculator is disregarded during the progressive start and binding afterwards.
#guard !calculatorBinding ⟨2026, 4, 9⟩ && calculatorBinding ⟨2026, 4, 10⟩
#guard transitionalPeriod ⟨2026, 10, 6⟩ && !transitionalPeriod ⟨2026, 10, 7⟩
#guard calculatorBinding ⟨2026, 12, 11⟩
-- Art. 66: a Member State not covered at the start, connected on a hypothetical date.
#guard !usesEES ⟨2026, 12, 11⟩ false (some ⟨2027, 3, 1⟩)
#guard usesEES ⟨2027, 3, 1⟩ false (some ⟨2027, 3, 1⟩) && usesEES ⟨2026, 12, 11⟩ true none
#guard operatesEES false true true true && !operatesEES false true true false

/-! ## Regulation 2025/1534, Art. 4: roll-out thresholds -/

def rollDay30 : Rollout :=
  { bcpsOperating := 3, bcpsBiometric := 0, bcpsTotal := 20, registeredBp := 1200,
    allRegistered := false }
def rollDay90 : Rollout :=
  { bcpsOperating := 12, bcpsBiometric := 10, bcpsTotal := 20, registeredBp := 3600,
    allRegistered := false }
def rollDay170 : Rollout :=
  { bcpsOperating := 20, bcpsBiometric := 20, bcpsTotal := 20, registeredBp := 10000,
    allRegistered := true }

#guard rolloutOk 30 rollDay30 && !rolloutOk 90 rollDay30
#guard rolloutOk 90 rollDay90 && !rolloutOk 150 rollDay90
#guard rolloutOk 180 rollDay170
-- 9 % registered on day 30 misses the 10 % threshold.
#guard !rolloutOk 30 { rollDay30 with registeredBp := 900 }
#guard mayOperateWithoutBiometrics 60 && !mayOperateWithoutBiometrics 61

/-! ## Regulation 2025/1534, Arts. 5 and 7 -/

-- Art. 5(3): no EES data, the stamp prevails; a biometric file beats a discordant stamp.
#guard prevails { eesData := false, stamp := true, biometricFile := false, discrepancy := false } == .stamp
#guard prevails { eesData := true, stamp := true, biometricFile := true, discrepancy := true } == .ees
#guard prevails { eesData := true, stamp := true, biometricFile := false, discrepancy := true } == .caseByCase
#guard prevails { eesData := true, stamp := false, biometricFile := false, discrepancy := false } == .ees
-- Art. 5(4): no stamp, no file, no evidence: presumption, unless rebutted.
#guard presumedIrregular false false false false && !presumedIrregular false false false true
#guard !presumedIrregular false false true false
-- Art. 22(2): entry stamped on 1 October 2025, the stamp prevails over any EES date.
#guard entryDateOnExit ⟨2025, 10, 1⟩ (some ⟨2025, 10, 3⟩) == ⟨2025, 10, 1⟩
-- Art. 7(3) and (4): 75 % biometric files extends the window to 150 days (until 6 September).
#guard postProgressiveSuspensionOk ⟨2026, 8, 1⟩ 7500 true 6
#guard !postProgressiveSuspensionOk ⟨2026, 8, 1⟩ 8500 true 6
#guard postProgressiveSuspensionOk ⟨2026, 7, 8⟩ 8500 true 6
#guard !postProgressiveSuspensionOk ⟨2026, 7, 8⟩ 8500 true 7
#guard !postProgressiveSuspensionOk ⟨2026, 9, 7⟩ 7500 true 1

/-! ## Art. 4: borders -/

#guard eesAtInternalBorder .full .notFullOperating && !eesAtInternalBorder .full .full
#guard eesAtInternalBorder .notFullOperating .notFullNotOperating
#guard !biometricAtInternalBorder .notFullOperating .notFullOperating true
#guard biometricAtInternalBorder .notFullOperating .notFullOperating false

/-! ## Art. 2: scope -/

#guard inScope .shortStay && calculatorApplies .shortStay
#guard inScope .unionFamilyNoCard && !calculatorApplies .unionFamilyNoCard
#guard !inScope .residencePermit && !inScope .longStayVisa
#guard !inScope .unionFamilyWithCard && !inScope .mobility
-- Art. 2(3)(f): a Monegasque national refused entry is still not recorded.
#guard !inScope .microstate
-- Annex II(5): FTD holder crossing by train without getting off.
#guard !ftdRegistered true false && ftdRegistered true true && ftdRegistered false false
-- Art. 35(6): a traveller naturalised on Friday 11 December 2026: erasure by 18 December.
#guard art35_6Deadline [] ⟨2026, 12, 11⟩ == (⟨2026, 12, 18⟩ : Date).toDays

/-! ## Arts. 16 and 17: data recorded -/

-- A visa-exempt Canadian adult: four fingerprints and a facial image.
def canadian : Traveller := { visaRequired := false, birth := ⟨1985, 6, 2⟩ }
-- Her son, 11 years old on 11 December 2026: no fingerprints.
def son : Traveller := { visaRequired := false, birth := ⟨2015, 3, 20⟩ }
-- A visa holder: fingerprints are in the VIS.
def visaHolder : Traveller := { visaRequired := true, birth := ⟨1990, 1, 1⟩, facilitation := true }
-- A visa-exempt traveller with a bandaged hand (temporary impossibility).
def bandaged : Traveller :=
  { visaRequired := false, birth := ⟨1979, 8, 8⟩, fingerprintImpossible := true, temporary := true }

#guard fingerprintCount == 4
#guard fingerprintField canadian ⟨2026, 12, 11⟩ == .captured
#guard individualFile canadian ⟨2026, 12, 11⟩ ==
  [.identity, .travelDocument, .documentExpiry, .facialImage, .fingerprints]
#guard ageAt son.birth ⟨2026, 12, 11⟩ == 11 && fingerprintField son ⟨2026, 12, 11⟩ == .notApplicable
-- On his 12th birthday he gives fingerprints.
#guard fingerprintField son ⟨2027, 3, 20⟩ == .captured
#guard fingerprintField visaHolder ⟨2026, 12, 11⟩ == .inVIS
#guard individualFile visaHolder ⟨2026, 12, 11⟩ ==
  [.identity, .travelDocument, .documentExpiry, .facialImage, .facilitation]
#guard fingerprintField bandaged ⟨2026, 12, 11⟩ == .deferred
#guard fingerprintField { bandaged with temporary := false } ⟨2026, 12, 11⟩ == .notApplicable

/-! ## Art. 18: refusals -/

-- Forged passport (B), visa-exempt: facial image and fingerprints.
#guard refusalBiometrics { grounds := ['B'], visaRequired := false } == .facialAndFingerprints
-- Forged visa (D), visa holder in the VIS: facial image only.
#guard refusalBiometrics { grounds := ['D'], visaRequired := true } == .facialImage
-- Visa holder not in the VIS: both (Art. 18(2)(c)).
#guard refusalBiometrics { grounds := ['B'], visaRequired := true, inVIS := false } == .facialAndFingerprints
-- SIS alert (H) holding the biometrics: none copied.
#guard refusalBiometrics { grounds := ['H'], visaRequired := false, sisAlertBiometrics := true } == .none
-- Threat (I): only for internal security.
#guard refusalBiometrics { grounds := ['I'], visaRequired := false } == .none
#guard refusalBiometrics { grounds := ['I'], visaRequired := false, internalSecurity := true } == .facialAndFingerprints
-- Ground J with an eMRTD: facial image from the chip.
#guard refusalBiometrics { grounds := ['J'], visaRequired := false, eMRTD := true } == .facialFromChip
-- A previous biometric file: nothing new.
#guard refusalBiometrics { grounds := ['B'], visaRequired := false, biometricFileExists := true } == .none
-- Regulation 2025/1534, Art. 4(6): crossing point without biometric functionalities.
#guard refusalBiometricsAt false { grounds := ['B'], visaRequired := false } == .none
-- Art. 24a: screening hits.
#guard screeningHit ['F', 'J'] && !screeningHit ['A', 'C', 'E', 'F', 'G']

/-! ## Art. 11: the automated calculator -/

-- 60 days in January and February 2026 (1 January to 1 March).
def sixtyDays : List SchengenBorders.Stay := [{ entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 3, 1⟩ }]
-- 90 days from 1 January to 31 March 2026.
def ninetyDays : List SchengenBorders.Stay := [{ entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 3, 31⟩ }]

#guard ruleDays [] ⟨2026, 12, 11⟩ == 90
#guard ruleDays sixtyDays ⟨2026, 4, 1⟩ == 30
-- 29 June 2026: the 180-day window still holds all 90 days: no day left.
#guard ruleDays ninetyDays ⟨2026, 6, 29⟩ == 0
-- 30 June 2026: one old day leaves the window each day: a full 90 days, although only one day
-- is "remaining" on the day of entry.
#guard ruleDays ninetyDays ⟨2026, 6, 30⟩ == 90
#guard SchengenBorders.remainingDays ninetyDays ⟨2026, 6, 30⟩ == 1

-- A multiple-entry visa valid until 15 May 2026, 90 days.
def visaMay : Visa := { validUntil := ⟨2026, 5, 15⟩, durationDays := 90 }
#guard maxAuthorisedStay sixtyDays ⟨2026, 4, 1⟩ (some visaMay) true == 30
#guard maxAuthorisedStay [] ⟨2026, 4, 1⟩ (some visaMay) true == 45
#guard maxAuthorisedStay [] ⟨2026, 4, 1⟩ (some { visaMay with daysUsed := 80 }) true == 10
-- Art. 11(4): in a Member State not applying the acquis in full, only 90/180 and validity.
#guard maxAuthorisedStay [] ⟨2026, 4, 1⟩ (some { visaMay with daysUsed := 80 }) false == 45
#guard maxAuthorisedStay [] ⟨2026, 4, 1⟩ (some { visaMay with national := true }) false == 90
-- Art. 11(6): LTV visa after 90 days already spent.
#guard maxAuthorisedStay ninetyDays ⟨2026, 4, 1⟩
  (some { validUntil := ⟨2026, 5, 31⟩, durationDays := 30, ltv := true }) true == 30
-- Art. 11(2)(a) and 11(5): single-entry visa already used once.
def singleEntry : Visa := { visaMay with entries := some 1, entriesUsed := 1 }
#guard entriesExhausted singleEntry true && !entriesExhausted singleEntry false
#guard !entriesExhausted { singleEntry with entries := some 2 } true
#guard !carrierAnswerOk singleEntry && carrierAnswerOk visaMay
-- Art. 11(2)(b) and (c): entry 1 April 2026, 30 days authorised (last day 30 April).
#guard remainingStay ⟨2026, 4, 1⟩ 30 ⟨2026, 4, 20⟩ == 11
#guard overstayDays ⟨2026, 4, 1⟩ 30 ⟨2026, 4, 30⟩ == 0
#guard overstayDays ⟨2026, 4, 1⟩ 30 ⟨2026, 5, 5⟩ == 5
#guard !isOverstayer ⟨2026, 4, 1⟩ 30 (some ⟨2026, 4, 30⟩) ⟨2026, 12, 11⟩
#guard isOverstayer ⟨2026, 4, 1⟩ 30 (some ⟨2026, 5, 1⟩) ⟨2026, 12, 11⟩
#guard isOverstayer ⟨2026, 4, 1⟩ 30 none ⟨2026, 12, 11⟩
-- Art. 2(4): no calculator for a family member without a residence card.
#guard calculatorUsed .shortStay ⟨2026, 12, 11⟩ && !calculatorUsed .unionFamilyNoCard ⟨2026, 12, 11⟩

/-! ## Art. 34: retention -/

#guard recordErasure ⟨2026, 1, 15⟩ == ⟨2029, 1, 15⟩
#guard fileErasure ⟨2026, 1, 15⟩ == ⟨2029, 1, 16⟩
-- Authorised stay expiring on 29 February 2028: five years later is 28 February 2033.
#guard overstayerErasure ⟨2028, 2, 29⟩ == ⟨2033, 2, 28⟩
#guard overstayerNotice ⟨2028, 2, 29⟩ == ⟨2032, 11, 29⟩
#guard familyErasure (some ⟨2026, 3, 10⟩) ⟨2026, 2, 1⟩ == ⟨2027, 3, 10⟩
#guard familyErasure none ⟨2026, 2, 1⟩ == ⟨2031, 2, 1⟩
#guard retentionEnd ⟨2026, 4, 30⟩ (some ⟨2026, 4, 28⟩) == ⟨2029, 4, 28⟩
#guard retentionEnd ⟨2026, 4, 30⟩ none == ⟨2031, 4, 30⟩

/-! ## Access (Arts. 9, 13, 31 to 33, 52) -/

#guard mayDo .border .write && mayDo .border .identify && mayDo .visa .calculator
#guard !mayDo .etiasNationalUnit .write && mayDo .etiasNationalUnit .consult
#guard mayDo .screening .consult && !mayDo .screening .calculator
#guard mayDo .carrier .webService && !mayDo .carrier .consult

-- A latent fingerprint from a crime scene; Prüm search launched on 1 December 2026.
def leIdent : LERequest :=
  { necessary := true, proportionate := true, reasonableGrounds := true,
    purpose := .identification, priorNationalSearch := true, fingerprintSearch := true,
    prumLaunched := some ⟨2026, 12, 1⟩ }
#guard !designatedAccess leIdent ⟨2026, 12, 2⟩ && designatedAccess leIdent ⟨2026, 12, 3⟩
#guard designatedAccess { leIdent with prumCompleted := true } ⟨2026, 12, 1⟩
#guard designatedAccess { leIdent with urgency := true, priorNationalSearch := false } ⟨2026, 12, 1⟩
#guard !designatedAccess { leIdent with proportionate := false } ⟨2026, 12, 11⟩
-- Travel history of a known suspect: only the general conditions.
#guard designatedAccess { leIdent with purpose := .travelHistory, priorNationalSearch := false } ⟨2026, 12, 1⟩
#guard identificationKeyOk .fingerprints false false && !identificationKeyOk .fingerprints true false
#guard identificationKeyOk .fingerprints true true && !identificationKeyOk .alphanumeric false false
#guard europolAccess true true true .identification true && !europolAccess true true true .identification false
-- Art. 31(2): urgent access processed on Friday 11 December 2026: ex post check by 22 December.
#guard expostDeadline [] ⟨2026, 12, 11⟩ == (⟨2026, 12, 22⟩ : Date).toDays
-- Art. 52(1): request received on 1 December 2026: reply by Friday 15 January 2027.
#guard replyDeadline [] ⟨2026, 12, 1⟩ == (⟨2027, 1, 15⟩ : Date).toDays
#guard contactDeadline [] ⟨2026, 12, 1⟩ == (⟨2026, 12, 8⟩ : Date).toDays
#guard checkDeadline [] ⟨2026, 12, 1⟩ (some ⟨2026, 12, 7⟩) == (⟨2027, 1, 6⟩ : Date).toDays

end EuLaw.Migration.EntryExitSystem.Tests
