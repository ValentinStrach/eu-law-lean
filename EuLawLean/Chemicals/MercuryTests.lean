import EuLawLean.Chemicals.Mercury

/-!
# Tests for the Mercury Regulation (EU) 2017/852

Realistic cases for Arts. 3, 4, 5, 7, 8, 9, 10, 12, 13, 14, 18, 21 and 24.
-/

namespace EuLaw.Chemicals.Mercury.Tests

open EuLaw.Time
open EuLaw.Chemicals.Mercury

-- Art. 24: entry into force on 13 June 2017, application from 1 January 2018.
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == inForce
#guard inForce == ⟨2017, 6, 13⟩

-- Art. 3(1): an Italian trader cannot export metallic mercury to a third country, even for a laboratory.
#guard exportProhibited ⟨2026, 3, 1⟩ .mercury .laboratory == true

-- Art. 3(2), (3): mercury (II) oxide is banned for export, but a university may ship a sample for laboratory analysis.
#guard exportProhibited ⟨2026, 3, 1⟩ (.annexICompound .mercuryIIOxide) .other == true
#guard exportProhibited ⟨2026, 3, 1⟩ (.annexICompound .mercuryIIOxide) .laboratory == false

-- Annex I: mercury (II) nitrate became banned on 1 January 2020.
#guard exportProhibited ⟨2019, 6, 1⟩ (.annexICompound .mercuryIINitrate) .other == false
#guard exportProhibited ⟨2020, 1, 1⟩ (.annexICompound .mercuryIINitrate) .other == true

-- Annex I: an amalgam alloy with 96 % mercury is an Annex I mixture; a 90 % mixture is not, unless exported for reclaiming (Art. 3(4)).
#guard exportProhibited ⟨2026, 3, 1⟩ (.mixture 9600) .other == true
#guard exportProhibited ⟨2026, 3, 1⟩ (.mixture 9000) .other == false
#guard exportProhibited ⟨2026, 3, 1⟩ (.mixture 9000) .reclaiming == true

-- Art. 3(4): another mercury compound exported to recover mercury abroad.
#guard exportProhibited ⟨2026, 3, 1⟩ .otherCompound .reclaiming == true
#guard exportProhibited ⟨2026, 3, 1⟩ .otherCompound .other == false

-- Art. 4(1): mercury waste for disposal from a country with its own conversion capacity is refused.
def wasteFromCapableCountry : ImportCase := { item := .mercury, purpose := .disposal, exporterHasConversionCapacity := true }
def wasteFromOtherCountry : ImportCase := { item := .mercury, purpose := .disposal }
#guard importProhibited wasteFromCapableCountry == true
#guard importProhibited wasteFromOtherCountry == false

-- Art. 4(1)(a), (b): mercury for an allowed use with written consent; a non-Party needs a certificate.
def partyImport : ImportCase := { item := .mercury, purpose := .allowedUse, writtenConsent := true }
def partyPrimaryMining : ImportCase := { partyImport with fromProhibitedPrimaryMining := true }
def nonPartyUncertified : ImportCase := { partyImport with exporterIsParty := false }
def nonPartyCertified : ImportCase := { nonPartyUncertified with certifiedNotPrimaryMining := true }
def noConsent : ImportCase := { partyImport with writtenConsent := false }
#guard importProhibited partyImport == false
#guard importProhibited partyPrimaryMining == true
#guard importProhibited nonPartyUncertified == true
#guard importProhibited nonPartyCertified == false
#guard importProhibited noConsent == true

-- Art. 4(3): mercury for artisanal gold mining, even with consent.
def goldImport : ImportCase := { partyImport with purpose := .goldMining }
#guard importProhibited goldImport == true

-- Art. 4(2): a mercury compound imported to reclaim mercury.
#guard importProhibited { item := .otherCompound, purpose := .reclaiming } == true
#guard importProhibited { item := .mixture 5000, purpose := .other } == false

-- Annex II entry 1: a button cell with 20 mg/kg mercury, from 31 December 2020.
def buttonCell : ProductCase := { product := .battery 20 }
#guard productBanned ⟨2020, 12, 30⟩ buttonCell == false
#guard productBanned ⟨2020, 12, 31⟩ buttonCell == true

-- Annex II entries 3 and 3a: a 20 W CFL.i with 2 mg mercury escaped entry 3 but is banned from 31 December 2025.
def lowMercuryCfl : ProductCase := { product := .cfl true 20 2000 }
def highMercuryCfl : ProductCase := { product := .cfl true 20 3000 }
#guard productBanned ⟨2025, 6, 1⟩ lowMercuryCfl == false
#guard productBanned ⟨2025, 12, 31⟩ lowMercuryCfl == true
#guard productBanned ⟨2019, 1, 1⟩ highMercuryCfl == true

-- Annex II entry 3b: a 40 W CFL.ni is caught by entry 3b only.
#guard productBanned ⟨2025, 12, 31⟩ { product := .cfl false 40 6000 } == true
#guard productBanned ⟨2024, 1, 1⟩ { product := .cfl false 40 6000 } == false

-- Annex II entries 4 and 4a: a T8 36 W tri-band tube with 3 mg mercury, banned from 31 December 2026 only.
def t8Tube : ProductCase := { product := .linearFluorescent .triband 36 3000 }
#guard productBanned ⟨2026, 6, 1⟩ t8Tube == false
#guard productBanned ⟨2026, 12, 31⟩ t8Tube == true

-- Annex II entries 4b and 4d: halophosphate lamps from 31 December 2025.
#guard productBanned ⟨2025, 12, 31⟩ { product := .linearFluorescent .halophosphate 58 8000 } == true
#guard productBanned ⟨2025, 12, 31⟩ { product := .nonLinearFluorescent .halophosphate } == true
#guard productBanned ⟨2025, 12, 31⟩ { product := .nonLinearFluorescent .triband } == false

-- Annex II entry 5a: a 150 W HPS lamp with 22 mg is listed, with 18 mg it is not.
#guard productBanned ⟨2026, 1, 1⟩ { product := .hps 150 22000 } == true
#guard productBanned ⟨2026, 1, 1⟩ { product := .hps 150 18000 } == false

-- Annex II entries 6 and 6a: CCFL of 800 mm with 4 mg mercury.
#guard productBanned ⟨2025, 12, 31⟩ { product := .displayLamp 800 4000 } == true
#guard productBanned ⟨2024, 12, 31⟩ { product := .displayLamp 800 4000 } == false
#guard productBanned ⟨2019, 1, 1⟩ { product := .displayLamp 800 6000 } == true

-- Annex II entries 2 and 2a: an RF relay with 15 mg mercury, from 31 December 2025, except for research and development.
#guard productBanned ⟨2021, 1, 1⟩ { product := .switchOrRelay true 15000 false } == false
#guard productBanned ⟨2025, 12, 31⟩ { product := .switchOrRelay true 15000 false } == true
#guard productBanned ⟨2026, 3, 1⟩ { product := .switchOrRelay true 15000 true } == false
#guard productBanned ⟨2021, 1, 1⟩ { product := .switchOrRelay false 1000 false } == true

-- Annex II Part B: a replacement relay for older equipment, no mercury-free alternative.
#guard productBanned ⟨2026, 3, 1⟩ { product := .switchOrRelay false 1000 false, replacementNoAlternative := true } == false
-- Part B does not cover batteries.
#guard productBanned ⟨2026, 3, 1⟩ { product := .battery 20, replacementNoAlternative := true } == true

-- Art. 5(2): a mercury thermometer used as a reference standard; an antique barometer (entry 9 exclusion).
#guard productBanned ⟨2026, 3, 1⟩ { product := .nonElectronicMeasuring false, researchOrCalibration := true } == false
#guard productBanned ⟨2026, 3, 1⟩ { product := .nonElectronicMeasuring true } == false
#guard productBanned ⟨2026, 3, 1⟩ { product := .nonElectronicMeasuring false } == true

-- Annex II entries 7, 8, 11: cosmetics, biocides, satellite propellant, military use.
#guard productBanned ⟨2021, 1, 1⟩ { product := .cosmetic false } == true
#guard productBanned ⟨2021, 1, 1⟩ { product := .cosmetic true } == false
#guard productBanned ⟨2021, 1, 1⟩ { product := .pesticideBiocideAntiseptic } == true
#guard productBanned ⟨2026, 1, 1⟩ { product := .other .satellitePropellant } == true
#guard productBanned ⟨2026, 1, 1⟩ { product := .other .tyreBalancerOrWheelWeight, civilProtectionOrMilitary := true } == false
#guard productBanned ⟨2026, 1, 1⟩ { product := .unlisted } == false

-- Annex III: chlor-alkali from 11 December 2017, VCM from 2022, methylate from 2028.
#guard processProhibited ⟨2017, 12, 10⟩ (.electrode .chlorAlkali) == false
#guard processProhibited ⟨2017, 12, 11⟩ (.electrode .chlorAlkali) == true
#guard processProhibited ⟨2021, 12, 31⟩ (.catalyst true) == false
#guard processProhibited ⟨2022, 1, 1⟩ (.catalyst true) == true
#guard processProhibited ⟨2018, 1, 1⟩ (.catalyst false) == true
#guard processProhibited ⟨2027, 12, 31⟩ (.electrode .methylateEthylate) == false
#guard processProhibited ⟨2022, 1, 1⟩ (.electrode .other) == true
#guard processProhibited ⟨2018, 1, 1⟩ .polyurethane == true

-- Annex III Part II: a methylate plant that halved its releases since 2010, and one that did not.
def compliantPlant : MethylateOperation := { primaryMiningMercury := false, release2010 := 100, releaseNow := 50, supportsResearch := true, capacityIncreasedOrNew := false }
def laggingPlant : MethylateOperation := { compliantPlant with releaseNow := 60 }
def expandedPlant : MethylateOperation := { compliantPlant with capacityIncreasedOrNew := true }
#guard methylateAllowed ⟨2026, 1, 1⟩ compliantPlant == true
#guard methylateAllowed ⟨2026, 1, 1⟩ laggingPlant == false
#guard methylateAllowed ⟨2019, 1, 1⟩ laggingPlant == true
#guard methylateAllowed ⟨2026, 1, 1⟩ expandedPlant == false
#guard methylateAllowed ⟨2028, 1, 1⟩ compliantPlant == false

-- Art. 8(1): a new mercury-added gadget, then an authorised one, then a space instrument and a redesign with less mercury.
#guard newProductProhibited { manufacturedBefore2018 := false } == true
#guard newProductProhibited { manufacturedBefore2018 := false, authorised := true } == false
#guard newProductProhibited { manufacturedBefore2018 := false, spaceEquipment := true } == false
#guard newProductProhibited { manufacturedBefore2018 := false, redesign := some (12, 8) } == false
#guard newProductProhibited { manufacturedBefore2018 := true } == false

-- Art. 8(2): a new process making only pre-2018 products is not caught.
#guard newProcessProhibited false false true == false
#guard newProcessProhibited false false false == true
#guard authorisationCriteria true true false == false

-- Art. 9 and Annex IV.
#guard goldMiningProhibited true true == true
#guard planComplete requiredElements == true
#guard planComplete [.objectives, .schedule] == false

-- Art. 10(2a): a 40-year-old adult in 2024, in 2025 (not strictly necessary), and in a derogation State until 30 June 2026.
def adult : Patient := { ageYears := 40 }
def adult2024 : DentalTreatment := { date := ⟨2024, 10, 1⟩, patient := adult }
def adult2025 : DentalTreatment := { date := ⟨2025, 3, 1⟩, patient := adult }
def adult2025Derogation : DentalTreatment := { adult2025 with national := derogationState }
def adultJune2026 : DentalTreatment := { adult2025Derogation with date := ⟨2026, 6, 30⟩ }
def adultJuly2026 : DentalTreatment := { adult2025Derogation with date := ⟨2026, 7, 1⟩ }
def adult2027Necessary : DentalTreatment := { adult2025 with date := ⟨2027, 2, 1⟩, strictlyNecessary := true }
#guard amalgamUseAllowed adult2024 == true
#guard amalgamUseAllowed adult2025 == false
#guard amalgamUseAllowed adult2025Derogation == true
#guard amalgamUseAllowed adultJune2026 == true
#guard amalgamUseAllowed adultJuly2026 == false
#guard amalgamUseAllowed adult2027Necessary == true

-- Art. 10(2a): reimbursement at 85 % does not qualify for the derogation.
def lowRateState : NationalSituation := { derogationState with reimbursementBp := 8500 }
#guard amalgamUseAllowed { adult2025 with national := lowRateState } == false

-- Art. 10(2): pregnant patient in 2020, unless strictly necessary; Art. 10(1): bulk mercury in 2020.
def pregnant2020 : DentalTreatment := { date := ⟨2020, 5, 1⟩, patient := { ageYears := 30, pregnantOrBreastfeeding := true } }
#guard amalgamUseAllowed pregnant2020 == false
#guard amalgamUseAllowed { pregnant2020 with strictlyNecessary := true } == true
#guard amalgamUseAllowed { adult2024 with encapsulated := false } == false
#guard amalgamUseAllowed childIn2025 == false

-- Art. 10(2a): notification of reasoned explanations by 31 August 2024.
#guard notifiedInTime ⟨2024, 8, 31⟩ == true
#guard notifiedInTime ⟨2024, 9, 2⟩ == false

-- Art. 10(7): export from 2025; import from 1 July 2026, except for specific medical needs.
#guard amalgamTradeProhibited ⟨2025, 1, 1⟩ .export true == true
#guard amalgamTradeProhibited ⟨2026, 6, 30⟩ .import false == false
#guard amalgamTradeProhibited ⟨2026, 7, 1⟩ .import false == true
#guard amalgamTradeProhibited ⟨2026, 7, 1⟩ .manufacture true == false

-- Art. 10(4): a separator installed in 2016 at 90 % retention was fine in 2020, not in 2021.
def oldSeparator : Separator := { inService := ⟨2016, 5, 1⟩, retentionBp := 9000 }
def newWeakSeparator : Separator := { inService := ⟨2018, 3, 1⟩, retentionBp := 9000 }
#guard separatorCompliant ⟨2020, 6, 1⟩ (some oldSeparator) == true
#guard separatorCompliant ⟨2021, 1, 1⟩ (some oldSeparator) == false
#guard separatorCompliant ⟨2019, 6, 1⟩ (some newWeakSeparator) == false
#guard separatorCompliant ⟨2019, 1, 1⟩ none == false
#guard separatorCompliant ⟨2018, 6, 1⟩ none == true

-- Art. 18(1a): the 2026 amalgam report is due by 31 May 2027.
#guard amalgamReportDeadline 2026 == ⟨2027, 5, 31⟩

-- Arts. 11 and 12: cinnabar extraction is a large source but not a reporting sector.
#guard Source.cinnabar.isLarge == true
#guard Source.cinnabar.reports == false
#guard reclamationAllowed .chlorAlkali == false
#guard reclamationAllowed .other == true
#guard largeSourceReportDeadline 2027 == ⟨2027, 5, 31⟩

-- Art. 12(3): cells decommissioned on 15 March 2025, mercury handed over on 30 June 2025; reporting ends one year after the later date.
#guard chlorAlkaliReportingEnds ⟨2025, 3, 15⟩ ⟨2025, 6, 30⟩ == (⟨2026, 6, 30⟩ : Date).toDays

-- Art. 13(1): liquid temporary storage until 31 December 2025.
#guard liquidTemporaryStorageAllowed ⟨2025, 12, 31⟩ true true == true
#guard liquidTemporaryStorageAllowed ⟨2026, 1, 1⟩ true true == false

-- Art. 13(3): converted and solidified waste above ground; unsolidified waste above ground; a salt mine.
def aboveGroundOk : PermanentDisposal := { converted := true, solidified := true, facility := .aboveGround, equivalentSafety := true, licensedHazardous := true, separateSealed := true }
#guard permanentDisposalCompliant aboveGroundOk == true
#guard permanentDisposalCompliant { aboveGroundOk with solidified := false } == false
#guard permanentDisposalCompliant { aboveGroundOk with facility := .saltMine, solidified := false } == true
#guard permanentDisposalCompliant { aboveGroundOk with facility := .other } == false

-- Art. 14(4), Art. 18(1), Art. 19.
#guard registerDeadline 2025 == ⟨2026, 1, 31⟩
#guard siteListed 50000 == false
#guard siteListed 50001 == true
#guard sourceListed 12000 == true
#guard penaltiesAdequate true true false == false

-- Art. 21(2): the second delegation period ends on 13 June 2027, report due 13 September 2026.
#guard delegationPeriodEnd 1 == ⟨2027, 6, 13⟩
#guard delegationReportDeadline 1 == ⟨2026, 9, 13⟩

-- Art. 21(6): an act notified on 3 March 2026; objection period ends on 4 May 2026 (3 May is a Sunday).
#guard objectionPeriodEnd [] ⟨2026, 3, 3⟩ false == (⟨2026, 5, 4⟩ : Date).toDays

end EuLaw.Chemicals.Mercury.Tests
