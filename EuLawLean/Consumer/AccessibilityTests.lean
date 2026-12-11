import EuLawLean.Consumer.Accessibility

/-!
# European Accessibility Act (Directive 2019/882): tests

Realistic products, services, operators and transitional situations run through
`EuLaw.Consumer.Accessibility`. Evaluative findings (fundamental alteration, disproportionate
burden, lawful use) are stated as assumptions of each test.
-/

namespace EuLaw.Consumer.AccessibilityTests

open EuLaw.Time EuLaw.Consumer.Accessibility

/-! ## Dates (Arts. 26, 31, 32, 33, 34) -/

#guard inForce == ⟨2019, 6, 27⟩
#guard transitionEnd == ⟨2030, 6, 28⟩
#guard delegationEnd == ⟨2024, 6, 27⟩
#guard delegationReportDue == ⟨2023, 9, 27⟩
#guard annexVIActApplicable ⟨2025, 6, 28⟩
#guard !annexVIActApplicable ⟨2024, 1, 1⟩

/-! ## Scope (Art. 2) -/

-- A smartphone placed on the market on 27, 28 and 29 June 2025 (the two readings of the day).
def phone (d : Date) : ProductCase := { kind := .computerHardware, placed := d }

#guard !productInScope .fromApplication (phone ⟨2025, 6, 27⟩)
#guard productInScope .fromApplication (phone ⟨2025, 6, 28⟩)
#guard !productInScope .strictlyAfter (phone ⟨2025, 6, 28⟩)
#guard productInScope .strictlyAfter (phone ⟨2025, 6, 29⟩)

-- Self-service terminals: a payment terminal, an ATM, an information kiosk built into a train,
-- and a parking-ticket machine not dedicated to a covered service.
def payTerminal : ProductCase := { kind := .paymentTerminal, placed := ⟨2026, 3, 1⟩ }
def atm : ProductCase := { kind := .atm, placed := ⟨2026, 3, 1⟩ }
def trainKiosk : ProductCase := { kind := .infoTerminal true, placed := ⟨2026, 3, 1⟩ }
def stationKiosk : ProductCase := { kind := .infoTerminal false, placed := ⟨2026, 3, 1⟩ }
def parkingMachine : ProductCase :=
  { kind := .ticketingMachine, dedicatedToCoveredService := false, placed := ⟨2026, 3, 1⟩ }

#guard productInScope .fromApplication payTerminal
#guard productInScope .fromApplication atm
#guard !productInScope .fromApplication trainKiosk
#guard productInScope .fromApplication stationKiosk
#guard !productInScope .fromApplication parkingMachine
#guard productInScope .fromApplication { kind := .eReader, placed := ⟨2026, 1, 5⟩ }
#guard !productInScope .fromApplication { kind := .other, placed := ⟨2026, 1, 5⟩ }

-- Services: a mobile operator, a smart-meter M2M connectivity service, an online shop, a bank
-- app offered to a business only.
def mobileOperator : ServiceCase := { kind := .electronicComms false, provided := ⟨2025, 9, 1⟩ }
def m2m : ServiceCase := { kind := .electronicComms true, provided := ⟨2025, 9, 1⟩ }
def webshop : ServiceCase := { kind := .eCommerce, provided := ⟨2025, 9, 1⟩ }
def bankB2B : ServiceCase := { kind := .consumerBanking, toConsumers := false, provided := ⟨2025, 9, 1⟩ }

#guard serviceInScope .fromApplication mobileOperator
#guard !serviceInScope .fromApplication m2m
#guard serviceInScope .fromApplication webshop
#guard !serviceInScope .fromApplication bankB2B
#guard !serviceInScope .fromApplication { webshop with provided := ⟨2025, 1, 1⟩ }

-- Transport: an airline website, a city bus app, a city bus ticket machine at a stop, a regional
-- train's on-board screen, a non-interactive departure board.
def airlineSite : ServiceCase := { kind := .transport .air false .website, provided := ⟨2025, 7, 1⟩ }
def cityBusApp : ServiceCase := { kind := .transport .bus true .mobile, provided := ⟨2025, 7, 1⟩ }
def cityBusMachine : ServiceCase :=
  { kind := .transport .bus true (.interactiveTerminal true false), provided := ⟨2025, 7, 1⟩ }
def onBoardTerminal : ServiceCase :=
  { kind := .transport .rail true (.interactiveTerminal true true), provided := ⟨2025, 7, 1⟩ }
def departureBoard : ServiceCase :=
  { kind := .transport .rail false (.information true false), provided := ⟨2025, 7, 1⟩ }
def realTimeApp : ServiceCase :=
  { kind := .transport .rail false (.information false false), provided := ⟨2025, 7, 1⟩ }

#guard serviceInScope .fromApplication airlineSite
#guard !serviceInScope .fromApplication cityBusApp
#guard serviceInScope .fromApplication cityBusMachine
#guard !serviceInScope .fromApplication onBoardTerminal
#guard !serviceInScope .fromApplication departureBoard
#guard serviceInScope .fromApplication realTimeApp
#guard emergency112Covered

-- Art. 2(4): web content exclusions.
#guard (WebContent.prerecordedMedia ⟨2024, 5, 1⟩).excluded
#guard !(WebContent.prerecordedMedia ⟨2025, 8, 1⟩).excluded
#guard (WebContent.officeFile ⟨2025, 6, 27⟩).excluded
#guard !(WebContent.onlineMap true false).excluded
#guard (WebContent.onlineMap true true).excluded
#guard (WebContent.thirdParty false).excluded
#guard !(WebContent.thirdParty true).excluded
#guard (WebContent.archive false).excluded
#guard !(WebContent.archive true).excluded

/-! ## Microenterprises and SMEs (Art. 3(23) and (24)) -/

-- A florist with 4 staff and EUR 600 000 turnover; a 9-person agency with EUR 2.5 million
-- turnover but EUR 1.8 million balance sheet; a 9-person firm above both ceilings; a 12-person
-- shop with small figures; a 120-person manufacturer.
def florist : Enterprise := ⟨4, 60000000, 30000000⟩
def agency : Enterprise := ⟨9, 250000000, 180000000⟩
def richSmall : Enterprise := ⟨9, 250000000, 210000000⟩
def shop12 : Enterprise := ⟨12, 90000000, 40000000⟩
def midCap : Enterprise := ⟨120, 3000000000, 2000000000⟩

#guard isMicro florist
#guard isMicro agency
#guard !isMicro richSmall
#guard isSME richSmall
#guard !isMicro shop12
#guard isSME shop12
#guard isSME midCap
#guard !isSME florist
#guard isMicro ⟨9, 200000000, 900000000⟩
#guard !isMicro ⟨10, 100, 100⟩

/-! ## Applicable sections of Annex I (Art. 4) -/

#guard productSections .computerHardware == [.generalProducts, .productsExceptTerminals]
#guard productSections .atm == [.generalProducts]
#guard serviceSections .eCommerce false == [.generalServices, .specificServices]
#guard serviceSections .eCommerce true == []
#guard serviceSections (.transport .bus true (.interactiveTerminal true false)) false == [.specificServices]
#guard emergencySections == [.emergency112]
#guard emergencyDateLawful ⟨2027, 6, 28⟩
#guard !emergencyDateLawful ⟨2027, 6, 29⟩
#guard !emergencyDateLawful ⟨2025, 1, 1⟩

/-! ## Arts. 5, 11, 15, 20, 22 -/

#guard art5Compliant true true
#guard !art5Compliant true false
#guard effectiveRole .distributor true false == .manufacturer
#guard effectiveRole .importer false true == .manufacturer
#guard effectiveRole .importer false false == .importer
#guard effectiveRole .serviceProvider true true == .serviceProvider
#guard presumedConforming true false
#guard !presumedConforming false false
#guard withdrawalRequired true false
#guard !withdrawalRequired true true
#guard formalMeasure .ceMarkingMissing false == .requireEnd
#guard formalMeasure .ceMarkingMissing true == .restrictOrWithdraw

-- Art. 20(7): information received on 15 January 2026; no objection; three months end
-- 15 April 2026 (a Wednesday).
#guard !deemedJustified [] ⟨2026, 1, 15⟩ none ⟨2026, 4, 15⟩
#guard deemedJustified [] ⟨2026, 1, 15⟩ none ⟨2026, 4, 16⟩
#guard !deemedJustified [] ⟨2026, 1, 15⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 5, 1⟩
#guard deemedJustified [] ⟨2026, 1, 15⟩ (some ⟨2026, 4, 20⟩) ⟨2026, 5, 1⟩

/-! ## Art. 14 -/

-- A large bank: adding a sign-language video service would be a disproportionate burden, but it
-- received a public accessibility grant.
def bankFunded : Art14Case :=
  { role := .serviceProvider, micro := false, fundamentalAlteration := false,
    disproportionateBurden := true, accessibilityFunding := true }
def bankUnfunded : Art14Case := { bankFunded with accessibilityFunding := false }
-- A micro e-reader manufacturer relying on disproportionate burden.
def microMaker : Art14Case :=
  { role := .manufacturer, micro := true, fundamentalAlteration := false,
    disproportionateBurden := true }
-- A micro webshop: no Art. 14 duty at all (Art. 4(5)).
def microShop : Art14Case :=
  { role := .serviceProvider, micro := true, fundamentalAlteration := true,
    disproportionateBurden := false }

#guard !bankFunded.exempt
#guard bankUnfunded.exempt
#guard bankUnfunded.mustNotify
#guard bankUnfunded.notifiedAuthority == some .servicesCompliance
#guard bankUnfunded.mustDocument
#guard microMaker.exempt
#guard !microMaker.mustDocument
#guard microMaker.factsOnRequest
#guard !microMaker.mustNotify
#guard microMaker.notifiedAuthority == none
#guard !microShop.mustDocument
#guard !microShop.mustNotify
#guard ({ microMaker with micro := false }).notifiedAuthority == some .marketSurveillance

-- Art. 14(5): last assessment 1 July 2025; renewal at the latest on 1 July 2030.
#guard !bankUnfunded.renewalDue false false ⟨2025, 7, 1⟩ ⟨2030, 6, 30⟩
#guard bankUnfunded.renewalDue false false ⟨2025, 7, 1⟩ ⟨2030, 7, 1⟩
#guard bankUnfunded.renewalDue true false ⟨2025, 7, 1⟩ ⟨2026, 1, 1⟩
#guard bankUnfunded.renewalDue false true ⟨2025, 7, 1⟩ ⟨2026, 1, 1⟩
#guard !microMaker.renewalDue true true ⟨2025, 7, 1⟩ ⟨2031, 1, 1⟩
#guard !microShop.renewalDue true true ⟨2025, 7, 1⟩ ⟨2031, 1, 1⟩
#guard retentionLastDay ⟨2025, 7, 1⟩ == (Date.toDays ⟨2030, 7, 1⟩)

/-! ## Transitional measures (Art. 32) -/

-- A bank's branch PCs in use since 2023, not replaced.
def branchPCs : UsedProduct := { firstUsed := ⟨2023, 3, 1⟩ }
#guard productTransition .recital101 branchPCs ⟨2030, 6, 28⟩
#guard !productTransition .recital101 branchPCs ⟨2030, 6, 29⟩
#guard !productTransition .recital101 { branchPCs with replaced := true } ⟨2027, 1, 1⟩
-- PCs bought in 2026: covered only under the literal reading.
#guard !productTransition .recital101 { firstUsed := ⟨2026, 2, 1⟩ } ⟨2027, 1, 1⟩
#guard productTransition .literal { firstUsed := ⟨2026, 2, 1⟩ } ⟨2027, 1, 1⟩

-- A ten-year e-book platform contract agreed in 2024 expires in 2034: capped on 28 June 2030.
def ebookContract : ServiceContract := { agreed := ⟨2024, 1, 1⟩, expiry := ⟨2033, 12, 31⟩ }
#guard contractContinues ebookContract ⟨2030, 6, 28⟩
#guard !contractContinues ebookContract ⟨2030, 6, 29⟩
-- A two-year contract of 2024 expires earlier.
#guard !contractContinues { ebookContract with expiry := ⟨2025, 12, 31⟩ } ⟨2026, 1, 1⟩
#guard !contractContinues { ebookContract with altered := true } ⟨2026, 1, 1⟩
#guard !contractContinues { ebookContract with agreed := ⟨2025, 6, 28⟩ } ⟨2026, 1, 1⟩

-- An ATM installed on 1 March 2015 with a 25-year economic life: 20-year cap on 1 March 2035.
def oldAtm : Terminal := { entryIntoUse := ⟨2015, 3, 1⟩, endOfEconomicLife := ⟨2040, 3, 1⟩ }
#guard terminalContinues true oldAtm ⟨2035, 3, 1⟩
#guard !terminalContinues true oldAtm ⟨2035, 3, 2⟩
#guard !terminalContinues false oldAtm ⟨2026, 1, 1⟩
-- A ticket machine installed in 2024 that reaches the end of its life in 2032.
def ticketMachine : Terminal := { entryIntoUse := ⟨2024, 5, 1⟩, endOfEconomicLife := ⟨2032, 4, 30⟩ }
#guard terminalContinues true ticketMachine ⟨2032, 4, 30⟩
#guard !terminalContinues true ticketMachine ⟨2032, 5, 1⟩
#guard !terminalContinues true { ticketMachine with entryIntoUse := ⟨2025, 7, 1⟩ } ⟨2026, 1, 1⟩

end EuLaw.Consumer.AccessibilityTests
