import EuLawLean.Trade.AntiTorture

/-!
# Tests for Regulation (EU) 2019/125 (anti-torture goods)

Realistic cases for Arts. 3 to 9, 11 to 19, 20 to 25, 29, 30, 32, 34 to 36 and the Annexes, in
the version 02019R0125-20250820.
-/

namespace EuLaw.Trade.AntiTorture.Tests

open EuLaw.Time EuLaw.Trade.AntiTorture

-- Annexes II and III: item numbers and classification rules

#guard AnnexII.item .gallowsOrGuillotine == "1.1"
#guard AnnexII.item .hoodOrBlindfold == "2.11"
#guard AnnexII.item .aerialRiotAgentDispenser == "5.2"
#guard AnnexII.heading .sjambok == 4
#guard AnnexIII.item .malodorant == "3.7"
#guard AnnexIII.item .largeCalibreRiotProjectile == "3.6"
#guard AnnexII.all.length + AnnexIII.all.length == 42
#guard AnnexII.coversMedicalTechnical .executionInjectionSystem == false
#guard Barbiturate.casRN .pentobarbital == some "76-74-4"
#guard Barbiturate.casRN .thiopentalSodium == some "71-73-8"

-- Annex III 1.1 note 3: standard police handcuffs (ordinary), long-chain handcuffs, and a pair
-- with oversized cuffs

def policeCuffs : Handcuffs := ⟨220, 160, 210, false⟩
def longChainCuffs : Handcuffs := ⟨300, 160, 210, false⟩
def oversizedCuffs : Handcuffs := ⟨220, 180, 230, false⟩
def painfulCuffs : Handcuffs := ⟨220, 160, 210, true⟩
def cuffs260 : Handcuffs := ⟨260, 160, 210, false⟩

#guard policeCuffs.classify == .notListed
#guard longChainCuffs.classify == .annexIII .shackles
#guard oversizedCuffs.classify == .annexIII .shackles
#guard painfulCuffs.classify == .annexIII .shackles
-- Art. 14(2): a Member State may require authorisation for ordinary handcuffs of 260 mm
#guard cuffs260.classify == .notListed && cuffs260.nationalAuthorisationPossible
#guard policeCuffs.nationalAuthorisationPossible == false

-- Annex III 1.2: a neck restraint of 170 mm at the last notch; a 160 mm ring is not controlled
#guard individualCuff 170 == .annexIII .individualCuffs
#guard individualCuff 165 == .notListed

-- Annex II 2.3, 2.5, Annex III 1.3: leg restraints
#guard LegRestraint.classify .nonAdjustableRings == .annexII .legIrons
#guard LegRestraint.classify .adjustableCuffs == .annexIII .legCuffs
#guard LegRestraint.classify .weighted == .annexII .barFetters

-- Annex II 2.7 notes: a chair with shackles is prohibited, a chair with straps only is not
#guard restraintFurniture true .shackles == .annexII .restraintChair
#guard restraintFurniture true .strapsOrBeltsOnly == .notListed
#guard restraintFurniture false .shackles == .annexII .shackleBoard

-- Annex II 2.1 and Annex III 2.1 to 2.3: electric shock devices
#guard ShockDevice.classify .wornByRestrained == .annexII .wornShockDevice
#guard ShockDevice.classify (.portable false) == .annexIII .portableShockWeapon
#guard ShockDevice.classify (.portable true) == .notListed
#guard ShockDevice.classify .wideArea == .annexIII .wideAreaShockWeapon

-- Annex III 3.4: pepper spray solution at 1 %, a hot sauce, and a 0.2 % mixture

def pepperSpray : CapsaicinoidMixture := ⟨100, true, false, false, false⟩
def hotSauce : CapsaicinoidMixture := ⟨100, true, true, false, false⟩
def chilliOnlySauce : CapsaicinoidMixture := ⟨100, true, true, true, false⟩
def weakMixture : CapsaicinoidMixture := ⟨20, true, false, false, false⟩
def capsaicinCream : CapsaicinoidMixture := ⟨100, true, false, false, true⟩

#guard pepperSpray.controlled
#guard hotSauce.controlled == false
#guard chilliOnlySauce.controlled
#guard weakMixture.controlled == false
#guard capsaicinCream.controlled == false
#guard (CapsaicinoidMixture.mk 30 true false false false).controlled

-- Annex III 3.6 and Annex II 3.3: thresholds
#guard largeCalibre 57 && !largeCalibre 56
#guard isLathi true 1200 && !isLathi true 900 && !isLathi false 1200

-- Art. 2(k), (l): brokering between two third countries from Brussels by an EU company

def thirdCountryDeal : Service := ⟨true, true, true, false⟩
def shippingOnly : Service := ⟨true, true, false, true⟩
def euCompany : Operator := ⟨true, false, true, true⟩
def foreignAgent : Operator := ⟨false, false, false, true⟩

#guard thirdCountryDeal.isBrokering
#guard shippingOnly.isBrokering == false
#guard euCompany.covered
#guard foreignAgent.covered == false
#guard isTransit true true

-- Arts. 3 to 9: Annex II goods

def museum : Facts := { Facts.base with museumDisplay := true }
def neutralFair : Facts := { Facts.base with fairNotInstrumental := true }

#guard outcome (.annexII .electricChair) .exporting Facts.base == .prohibited
#guard outcome (.annexII .electricChair) .exporting museum == .museumAuthorisationRequired
#guard outcome (.annexII .gallowsOrGuillotine) .importing museum == .museumAuthorisationRequired
#guard outcome (.annexII .thumbCuffs) .transiting Facts.base == .prohibited
#guard outcome (.annexII .thumbCuffs) .acceptTechnicalAssistance Facts.base == .prohibited
#guard outcome (.annexII .spikedBaton) .brokering museum == .prohibited
#guard outcome (.annexII .spikedBaton) .training museum == .prohibited
#guard outcome (.annexII .sjambok) .advertising museum == .prohibited
#guard outcome (.annexII .sjambok) .tradeFair Facts.base == .prohibited
#guard outcome (.annexII .sjambok) .tradeFair neutralFair == .notControlled

-- Arts. 11, 13, 15: Annex III goods (stun guns, PAVA)

def peacekeeping : Facts := { Facts.base with memberStateOperation := true }
def greenlandPolice : Facts :=
  { Facts.base with annexVIDestination := some .greenland, lawEnforcementBoth := true }
def greenlandOther : Facts := { Facts.base with annexVIDestination := some .greenland }
def knowing : Facts := { Facts.base with knowsIntendedUse := true }
def publicInfo : Facts := { Facts.base with publicDomain := true }
def passingThrough : Facts := { Facts.base with onlyPassingThrough := true }

#guard outcome (.annexIII .portableShockWeapon) .exporting Facts.base == .authorisationRequired
#guard outcome (.annexIII .portableShockWeapon) .exporting peacekeeping == .notControlled
#guard outcome (.annexIII .portableShockWeapon) .exporting greenlandPolice == .notControlled
#guard outcome (.annexIII .portableShockWeapon) .exporting greenlandOther == .authorisationRequired
#guard outcome (.annexIII .pava) .exporting passingThrough == .notControlled
#guard outcome (.annexIII .pava) .transiting Facts.base == .notControlled
#guard outcome (.annexIII .pava) .transiting knowing == .prohibited
#guard outcome (.annexIII .kipLauncher) .brokering Facts.base == .authorisationRequired
#guard outcome (.annexIII .kipLauncher) .supplyTechnicalAssistance publicInfo == .notControlled
#guard outcome (.annexIII .kipLauncher) .importing Facts.base == .notControlled
-- Art. 2(f), 15(1)(a): training on stun guns for a third-country police force (assumption)
#guard outcome (.annexIII .portableShockWeapon) .training Facts.base == .authorisationRequired
#guard outcome (.annexIII .portableShockWeapon) .advertising Facts.base == .notControlled

-- Arts. 16, 18, 19: Annex IV goods (pentobarbital)

def pentobarbital : Goods := .annexIV (.agent .pentobarbital)

#guard outcome pentobarbital .exporting Facts.base == .authorisationRequired
#guard outcome pentobarbital .exporting peacekeeping == .authorisationRequired
#guard outcome pentobarbital .exporting passingThrough == .notControlled
#guard outcome pentobarbital .transiting knowing == .prohibited
#guard outcome pentobarbital .supplyTechnicalAssistance
  { Facts.base with toMemberStateLawEnforcement := true } == .authorisationRequired
#guard outcome pentobarbital .brokering Facts.base == .authorisationRequired
#guard outcome pentobarbital .training publicInfo == .notControlled
#guard outcome pentobarbital .training Facts.base == .authorisationRequired

-- Arts. 14(1), 15(4): national prohibitions
#guard nationalProhibitionAllowed (.annexIII .portableShockWeapon)
#guard nationalProhibitionAllowed (.annexIII .pava) == false
#guard notifiedInTime ⟨2024, 1, 10⟩ ⟨2024, 2, 1⟩
#guard notifiedInTime ⟨2024, 2, 1⟩ ⟨2024, 2, 1⟩ == false

-- Arts. 12 and 17: decisions on applications

def stunGunsToPolice : Application :=
  { regime := .torture, kind := .individual, recipient := .endUser, sensitiveGoods := false,
    manufacturer := true, reasonableGrounds := false, endUseStatement := true,
    sufficientEndUseInfo := true, arrangementsAdequate := false, complianceMeansAdequate := false,
    priorIdenticalDismissal := false, consulted := false }

def pavaNoStatement : Application :=
  { stunGunsToPolice with sensitiveGoods := true, endUseStatement := false, sufficientEndUseInfo := false }

def pavaGlobalDistributor : Application :=
  { stunGunsToPolice with kind := .global, recipient := .distributor, sensitiveGoods := true, arrangementsAdequate := true, complianceMeansAdequate := true }

def traderGlobalDistributor : Application :=
  { pavaGlobalDistributor with manufacturer := false }

def thiopentalToHospital : Application :=
  { stunGunsToPolice with regime := .capitalPunishment, sensitiveGoods := true }

def thiopentalPriorDismissal : Application :=
  { thiopentalToHospital with priorIdenticalDismissal := true }

#guard decision stunGunsToPolice == .grant
#guard decision { stunGunsToPolice with reasonableGrounds := true } == .refuse .reasonableGrounds
#guard decision pavaNoStatement == .refuse .deemedGrounds
#guard decision { pavaNoStatement with sufficientEndUseInfo := true } == .grant
#guard decision pavaGlobalDistributor == .grant
#guard decision traderGlobalDistributor == .refuse .globalDistributorNotEligible
#guard decision { pavaGlobalDistributor with arrangementsAdequate := false } == .refuse .inadequateArrangements
#guard decision { pavaGlobalDistributor with complianceMeansAdequate := false } == .refuse .inadequateComplianceMeans
#guard decision thiopentalToHospital == .grant
#guard decision thiopentalPriorDismissal == .consultFirst
#guard decision { thiopentalPriorDismissal with consulted := true } == .grant

-- Art. 20: types of authorisation and competent Member State
#guard allowedKinds (.annexII .electricChair) == [.individual]
#guard allowedKinds pentobarbital == [.individual, .global]
#guard competentMemberState (some "BE") "NL" == "BE"
#guard competentMemberState (none : Option String) "NL" == "NL"

-- Art. 21(1): forms and validity
#guard Activity.form .brokering == some .annexVIII
#guard Activity.form .supplyTechnicalAssistance == some .annexIX
#guard Activity.form .advertising == none
#guard validityOk .individual 12 12
#guard validityOk .individual 2 0 == false
#guard validityOk .individual 6 13 == false
#guard validityOk .global 36 24
#guard validityOk .global 6 0 == false
#guard validUntil ⟨2026, 3, 15⟩ 12 0 == ⟨2027, 3, 15⟩
#guard validUntil ⟨2026, 3, 15⟩ 36 24 == ⟨2031, 3, 15⟩
#guard impliedTechnicalAssistance true true

-- Art. 20(1), Annex V: general export authorisation for pentobarbital

def toNorway : UgeaUse :=
  { goods := pentobarbital, destination := .country .norway, prohibitedFromUse := false,
    informedByAuthority := false, knowsOrSuspects := false, toFreeZone := false,
    medicinal := true, manufacturer := true, distributorAgreement := true,
    endUserDeclaration := false, priorAuthorisationAgreement := true }

#guard toNorway.available
#guard { toNorway with destination := .other }.available == false
#guard { toNorway with destination := .territory .greenland }.available
#guard { toNorway with destination := .country .unitedKingdom }.available
#guard { toNorway with prohibitedFromUse := true }.available == false
#guard { toNorway with toFreeZone := true }.available == false
#guard { toNorway with distributorAgreement := false }.available == false
#guard { toNorway with manufacturer := false }.available == false
#guard { toNorway with manufacturer := false, endUserDeclaration := true }.available
#guard { toNorway with goods := .annexIII .pava }.available == false
-- Annex V Part 3(2): first export on Friday 6 March 2026, notification by Monday 6 April 2026
-- (5 April 2026 is a Sunday)
#guard firstUseNotificationDeadline [] ⟨2026, 3, 6⟩ == (Date.toDays ⟨2026, 4, 6⟩)
-- Annex V Part 3(3): registration received on Monday 2 March 2026, acknowledged by 16 March
#guard registrationDeadline [] ⟨2026, 3, 2⟩ == (Date.toDays ⟨2026, 3, 16⟩)

-- Art. 22(2): goods detained on 15 January 2026; application deadline 15 July 2026

def detention : Date := ⟨2026, 1, 15⟩

#guard applicationDeadline [] detention == (Date.toDays ⟨2026, 7, 15⟩)
#guard mayDispose [] detention none false (Date.toDays ⟨2026, 7, 15⟩) == false
#guard mayDispose [] detention none false (Date.toDays ⟨2026, 7, 16⟩)
#guard mayDispose [] detention (some ⟨2026, 5, 1⟩) false (Date.toDays ⟨2026, 9, 1⟩) == false
#guard mayDispose [] detention (some ⟨2026, 5, 1⟩) true (Date.toDays ⟨2026, 9, 1⟩)

-- Art. 23: notification of a dismissal on 4 December 2026 by 4 January 2027 (Monday)
#guard notificationDeadline [] ⟨2026, 12, 4⟩ == (Date.toDays ⟨2027, 1, 4⟩)
#guard mustNotify .regulation && !mustNotify .national14
#guard withinPrecedingThreeYears ⟨2024, 1, 10⟩ ⟨2026, 12, 11⟩
#guard withinPrecedingThreeYears ⟨2023, 12, 10⟩ ⟨2026, 12, 11⟩ == false

-- Arts. 24, 25, 29, 30
#guard Annex.urgencyAvailable .v && !Annex.urgencyAvailable .vi
#guard Annex.delegable .ix && !Annex.delegable .x
-- Art. 25(2): request received on Tuesday 3 March 2026, supplementary information by 3 June
#guard supplementaryInfoDeadline [] ⟨2026, 3, 3⟩ == (Date.toDays ⟨2026, 6, 3⟩)
-- Art. 25(3): 20 weeks from 3 March 2026 is Tuesday 21 July 2026
#guard commenceDeadline [] ⟨2026, 3, 3⟩ none == (Date.toDays ⟨2026, 7, 21⟩)
#guard delegationPeriodEnd 1 == ⟨2026, 12, 16⟩
#guard delegationOppositionDeadline 1 == ⟨2026, 9, 16⟩
#guard mayEnterIntoForce [] ⟨2026, 3, 3⟩ false false false (Date.toDays ⟨2026, 5, 4⟩) == false
#guard mayEnterIntoForce [] ⟨2026, 3, 3⟩ false false false (Date.toDays ⟨2026, 5, 5⟩)
#guard mayEnterIntoForce [] ⟨2026, 3, 3⟩ false false true (Date.toDays ⟨2026, 3, 20⟩)
#guard urgencyActApplies ⟨2026, 3, 1⟩ (some ⟨2026, 4, 1⟩) ⟨2026, 3, 31⟩
#guard urgencyActApplies ⟨2026, 3, 1⟩ (some ⟨2026, 4, 1⟩) ⟨2026, 4, 1⟩ == false

-- Arts. 32, 34, 35, 36
#guard reviewDeadline 0 == ⟨2020, 7, 31⟩
#guard reviewDeadline 2 == ⟨2030, 7, 31⟩
#guard Place.treatedAsCustomsTerritory .helgoland
#guard Place.treatedAsCustomsTerritory .outside == false
#guard entryIntoForce == ⟨2019, 2, 20⟩
#guard reg1236Applies ⟨2019, 2, 19⟩

end EuLaw.Trade.AntiTorture.Tests
