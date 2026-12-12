import EuLawLean.Consumer.ProductSafety

/-!
# General Product Safety Regulation 2023/988: tests

Realistic products, operators, marketplace orders, Safety Gate notifications and recalls run
through `EuLaw.Consumer.ProductSafety`. Evaluative findings (safety, conformity, impact on
safety) are stated as assumptions of each test. Holidays are those listed in each test.
-/

namespace EuLaw.Consumer.ProductSafetyTests

open EuLaw.Time EuLaw.Consumer.ProductSafety

/-! ## Dates (Arts. 50 to 52) -/

#guard inForce == ⟨2023, 6, 12⟩
#guard !applies ⟨2024, 12, 12⟩
#guard applies ⟨2024, 12, 13⟩
#guard directiveInForce .gpsd2001_95 ⟨2024, 12, 12⟩
#guard !directiveInForce .dir87_357 ⟨2024, 12, 13⟩
-- Art. 51: a lamp conforming to Directive 2001/95 placed on 2 December 2024 may still be sold.
#guard transitionalProtection ⟨2024, 12, 2⟩ true
#guard !transitionalProtection ⟨2024, 12, 13⟩ true
#guard !transitionalProtection ⟨2024, 12, 2⟩ false
#guard Review.interconnection.due == ⟨2026, 12, 13⟩
#guard Review.notificationSystem.due == ⟨2027, 12, 13⟩
-- Art. 10(7) of Regulation 1025/2012 (inserted by Art. 48) applies from 13 December 2024.
#guard !InternalMarket.Standardisation.mustPublishReference .gpsr ⟨2024, 12, 12⟩ true
#guard InternalMarket.Standardisation.mustPublishReference .gpsr ⟨2024, 12, 13⟩ true

/-! ## Scope (Arts. 2 to 4) -/

/-- A used kettle sold second-hand is in scope (Art. 2(3)). -/
def usedKettle : Product := { condition := .used }
/-- A broken bicycle sold "for repair", clearly marked as such, is not (Art. 2(3)). -/
def bikeForRepair : Product := { condition := .used, markedForRepair := true }
/-- An antique clock (Art. 2(2)(i)). -/
def antiqueClock : Product := { excluded := some .antiques }
/-- A toy, subject to the toy safety harmonisation legislation (Art. 2(1), third subparagraph). -/
def toy : Product := { harmonised := true }
/-- A candle, subject to no specific Union safety rules (Art. 2(1)). -/
def candle : Product := {}

#guard usedKettle.inScope
#guard !bikeForRepair.inScope
#guard !antiqueClock.inScope
#guard ({ forConsumers := false } : Product).inScope == false
-- Art. 2(1)(b): for the toy, no Art. 16 responsible person under the GPSR, but Art. 22 and
-- the recall rules apply even to the chemical risks covered by the toy rules.
#guard !chapterApplies toy ⟨true⟩ (chapterOf 16)
#guard chapterApplies toy ⟨true⟩ (chapterOf 22)
#guard chapterApplies toy ⟨true⟩ (chapterOf 36)
#guard chapterApplies toy ⟨true⟩ (chapterOf 19)
#guard !chapterApplies toy ⟨true⟩ .ii
#guard chapterApplies toy ⟨false⟩ .ii
#guard !chapterApplies toy ⟨false⟩ .iia
#guard chapterApplies candle ⟨false⟩ (chapterOf 16)
#guard chapterApplies candle ⟨false⟩ (chapterOf 44)
#guard chapterOf 8 == .ii && chapterOf 9 == .iii1 && chapterOf 21 == .iii2
#guard chapterOf 33 == .viii && chapterOf 40 == .ix && chapterOf 52 == .xi
-- Art. 4: a webshop shipping to France only targets the Union; one targeting no Member State
-- does not.
#guard distanceOfferMadeAvailable 1
#guard !distanceOfferMadeAvailable 0

/-! ## Safety (Arts. 5 to 8b) -/

/-- A teething toy shaped like a strawberry (Art. 6(1)(f)(i)). -/
def strawberryTeether : Assessment := { unacceptable := [.foodImitation] }
/-- A heater safe on every aspect, though a safer model exists (Art. 6(2)). -/
def heater : Assessment := { saferAlternativeAvailable := true, higherSafetyFeasible := true }

#guard strawberryTeether.isDangerous
#guard !mayPlace strawberryTeether
#guard heater.isSafe
#guard mayPlace heater
#guard (aspectsToConsider false).length == 7
#guard (aspectsToConsider true).length == 9
#guard (aspectsToConsider true).contains .cybersecurity

/-- A hair dryer conforming to a cited European standard (Art. 7(1)(a)). -/
def citedOk : ConformityFacts := { citedStandardExists := true, conformsCitedStandard := true }
/-- National requirements met, but a cited European standard exists (Art. 7(1)(b) excluded). -/
def nationalOnly : ConformityFacts := { citedStandardExists := true, conformsNational := true }
/-- National requirements met and no cited standard (Art. 7(1)(b)). -/
def nationalNoStandard : ConformityFacts := { conformsNational := true }
/-- National requirements met while severe disruptions restrict the cited standard (Art. 8b(1)). -/
def disrupted : ConformityFacts :=
  { citedStandardExists := true, conformsNational := true, severeDisruption := true }
/-- Art. 8a(1) to (3): all three conditions met. -/
def crisis : Emergency := { implementingAct := true, crisisRelevant := true, emergencyMode := true }
/-- Emergency mode activated, but the product not designated as crisis-relevant
    (Art. 8a(2) not met). -/
def notDesignated : Emergency := { implementingAct := true, emergencyMode := true }

#guard presumedOrdinary citedOk
#guard !presumedOrdinary nationalOnly
#guard presumedOrdinary nationalNoStandard
#guard !presumedOrdinary { nationalNoStandard with nationalLawCompatible := false }
#guard presumed crisis disrupted
#guard !presumed notDesignated disrupted
#guard !presumed {} disrupted
#guard presumed crisis { conformsOtherStandard := true }
#guard !presumed crisis { conformsOtherStandard := true, otherStandardAdequate := false }
#guard (elementsConsidered true).isEmpty
#guard authorityMayAct true true

/-! ## Economic operators (Arts. 3(12), 9 to 13, 16) -/

/-- A warehouse that stores and dispatches goods it does not own is a fulfilment service
    provider (Art. 3(12)). -/
def warehouse : Logistics := { warehousing := true, dispatching := true }
#guard warehouse.isFulfilmentProvider
#guard !({ warehousing := true } : Logistics).isFulfilmentProvider
#guard !({ warehouse with ownsProducts := true } : Logistics).isFulfilmentProvider
#guard !({ addressing := true, dispatching := true, postalOrFreight := true } : Logistics).isFulfilmentProvider

/-- A manufacturer with complete files, the product needing instructions (Art. 9). -/
def kettleFile : ManufacturerFile :=
  { designedSafe := true, technicalDocumentation := true, identification := true,
    contactDetails := true, instructions := true, complaintChannels := true }
#guard kettleFile.ready
#guard !({ kettleFile with instructions := false } : ManufacturerFile).ready
#guard ({ kettleFile with instructions := false, safeWithoutInstructions := true } : ManufacturerFile).ready
#guard Retention.technicalDocumentation.until ⟨2025, 3, 1⟩ == ⟨2035, 3, 1⟩
#guard Retention.complaintData.until ⟨2025, 3, 1⟩ == ⟨2030, 3, 1⟩
#guard Retention.traceability.until ⟨2025, 3, 1⟩ == ⟨2031, 3, 1⟩

#guard importerMayPlace true true true true
#guard !importerMayPlace true false true true
/-- An imported fan whose importer did not add its address (Art. 11(3)). -/
def fanCheck : LabelCheck :=
  { identification := true, manufacturerContact := true, instructions := true, imported := true,
    importerInstructions := true }
#guard !distributorMayMakeAvailable fanCheck false
#guard distributorMayMakeAvailable { fanCheck with importerContact := true } false
#guard !distributorMayMakeAvailable { fanCheck with importerContact := true } true

/-- A refurbisher reflashes e-scooter firmware to raise the speed limit: unforeseen, the risk
    increases, safety is affected (Art. 13(3)). -/
def scooterTuning : Modification := { impactOnSafety := true, foreseen := false, hazardChanged := true }
#guard scooterTuning.substantial
#guard deemedManufacturer false scooterTuning == .entireProduct
#guard deemedManufacturer false { scooterTuning with byConsumerForOwnUse := true } == .notDeemed
#guard deemedManufacturer true { scooterTuning with impactOnSafety := false } == .entireProduct
#guard deemedManufacturer false { scooterTuning with foreseen := true } == .notDeemed

-- A non-EU seller without an EU responsible person may not place a candle; for a toy Art. 16
-- does not apply.
#guard !art16Satisfied candle none
#guard art16Satisfied candle (some ⟨true, true, true⟩)
#guard !art16Satisfied candle (some ⟨false, true, true⟩)
#guard art16Satisfied toy none

/-! ## Distance offers and accidents (Arts. 19, 20) -/

/-- A listing for a product of a Chinese manufacturer showing the EU responsible person
    (Art. 19). -/
def listing : OfferInfo :=
  { manufacturerContact := true, manufacturerInUnion := false, responsiblePersonContact := true,
    identification := true, warnings := true }
#guard listing.compliant
#guard !({ listing with responsiblePersonContact := false } : OfferInfo).compliant
#guard ({ listing with manufacturerInUnion := true, responsiblePersonContact := false } : OfferInfo).compliant
#guard Harm.seriousAdverseEffects.notifiable
#guard !Harm.minor.notifiable
#guard accidentNotifier false false == .responsiblePerson
#guard accidentNotifier true true == .instructedOperator
#guard accidentNotifier true false == .manufacturer

/-! ## Online marketplaces (Art. 22) -/

/-- Christmas 2024 holidays of the authority concerned (Arts. 22 and 26, Reg 1182/71). -/
def xmas : List Date := [⟨2024, 12, 25⟩, ⟨2024, 12, 26⟩, ⟨2025, 1, 1⟩]

-- An order received on Friday 20 December 2024: two working days end on Tuesday 24 December.
#guard Date.ofDays (orderDeadline xmas ⟨2024, 12, 20⟩) == ⟨2024, 12, 24⟩
#guard orderActedInTime xmas ⟨2024, 12, 20⟩ ⟨2024, 12, 24⟩
#guard !orderActedInTime xmas ⟨2024, 12, 20⟩ ⟨2024, 12, 27⟩
-- A notice received the same Friday: three working days end on Friday 27 December.
#guard Date.ofDays (noticeDeadline xmas ⟨2024, 12, 20⟩) == ⟨2024, 12, 27⟩
#guard noticeProcessedInTime xmas ⟨2024, 12, 20⟩ ⟨2024, 12, 27⟩
-- Without holidays the notice deadline would be Wednesday 25 December.
#guard Date.ofDays (noticeDeadline [] ⟨2024, 12, 20⟩) == ⟨2024, 12, 25⟩
#guard ({ limitedToOrderInfo := true, noIndependentAssessment := true, automatedProportionate := true } : IdenticalContentOrder).lawful
#guard !({ limitedToOrderInfo := true, noIndependentAssessment := false, automatedProportionate := true } : IdenticalContentOrder).lawful
#guard !maySuspend true false
#guard maySuspend true true
#guard marketplaceNotifiesAccident false true
#guard !marketplaceNotifiesAccident false false
/-- Art. 22: a marketplace run by a micro-enterprise, outside DSA Section 4 (DSA Art. 29). -/
def microMarketplace : Digital.DSA.Service :=
  { hosting := true, onlinePlatform := true, marketplace := true, searchEngine := false,
    designated := false, size := .micro }

-- A micro-enterprise marketplace is a marketplace for Art. 22.
#guard isMarketplaceProvider microMarketplace
#guard !Digital.DSA.applies microMarketplace .section4
#guard !isMarketplaceProvider microMarketplace false

/-! ## Safety Gate (Art. 26) -/

#guard gateDuty .serious .taken == .mandatory
#guard gateDuty .serious .envisaged == .optional
#guard gateDuty .lessThanSerious .taken == .optional
#guard gateDuty .lessThanSerious .envisaged == .notProvided
-- A withdrawal ordered on Monday 23 December 2024 is notified by Tuesday 31 December; the
-- Commission, receiving it then, checks it by Tuesday 7 January 2025.
#guard Date.ofDays (nationalDeadline xmas ⟨2024, 12, 23⟩) == ⟨2024, 12, 31⟩
#guard Date.ofDays (commissionDeadline xmas ⟨2024, 12, 31⟩) == ⟨2025, 1, 7⟩
#guard Date.ofDays (followUpDeadline xmas ⟨2024, 12, 23⟩) == ⟨2024, 12, 31⟩

/-! ## Recalls (Arts. 35 to 37) -/

#guard requiredChannels true == [.direct]
#guard requiredChannels false == [.direct, .wider]

/-- Art. 36(2): a recall notice for a baby walker. -/
def walkerNotice : RecallNotice :=
  { headline := "Product safety recall", productDescribed := true, stopUsing := true,
    remedies := true, freeContact := true, languages := true,
    hazardDescription := "The seat can detach. A child in the walker can fall.",
    hazardAndNoticeClear := true }
#guard walkerNotice.valid
#guard !({ walkerNotice with hazardDescription := "" } : RecallNotice).valid
#guard !({ walkerNotice with hazardDescription := "   " } : RecallNotice).valid
#guard !({ walkerNotice with
  hazardDescription := "There is a product issue.",
  hazardAndNoticeClear := false } : RecallNotice).valid
#guard !({ walkerNotice with hazardTerms := ["precautionary"] } : RecallNotice).valid
#guard !({ walkerNotice with noAccidentsClaim := true } : RecallNotice).valid
#guard !({ walkerNotice with headline := "Voluntary product recall" } : RecallNotice).valid

-- A notice for a walker sold in France uses the words of the French Art. 36(2)(a).
-- Its hazard can be clearly identified even though it contains none of the English examples.
private def walkerNoticeFR : RecallNotice :=
  { walkerNotice with
    language := .official .fr, headline := "Rappel de produit pour des raisons de sécurité",
    hazardDescription := "Le siège peut se détacher. L’enfant risque de tomber." }
#guard walkerNoticeFR.valid
#guard !({ walkerNoticeFR with headline := recallHeadline } : RecallNotice).valid
#guard !({ walkerNoticeFR with languages := false } : RecallNotice).valid
-- The final sentence plays down a genuine risk, even though no listed English term occurs.
#guard !({ walkerNoticeFR with
  hazardDescription := "Le siège peut se détacher. L’enfant risque de tomber, mais il n’y a pas lieu de s’inquiéter.",
  riskDownplayed := true } : RecallNotice).valid
#guard !({ walkerNoticeFR with sharingAppropriate := true } : RecallNotice).valid
#guard ({ walkerNoticeFR with sharingAppropriate := true, encouragesSharing := true } : RecallNotice).valid
#guard NoticeLanguage.headingMatches (.official .de) "Produktsicherheitsrückruf"
#guard !NoticeLanguage.headingMatches (.official .nl) "Produktsicherheitsrückruf"
#guard NoticeLanguage.headingMatches (.official .fi) "Tuoteturvallisuuteen liittyvä palautusmenettely / takaisinveto"
-- For an additional language, the heading must match the independently verified wording
-- and the language must actually be accepted for the market concerned.
example (heading : String) : NoticeLanguage.headingMatches (.additional false heading) heading = false := rfl
#guard !NoticeLanguage.headingMatches (.additional true "") ""
#guard !NoticeLanguage.headingMatches (.additional true "Verified wording") "Another heading"
#guard NoticeLanguage.headingMatches (.additional true "Verified wording") "Verified wording"

-- A walker supplied in markets that require French and English needs an available,
-- compliant edition in both languages, regardless of how many English copies exist.
private def walkerLanguages : List MarketLanguage := [.official .fr, .official .en]
#guard !editionsCoverLanguages (some walkerLanguages) [walkerNotice]
#guard !editionsCoverLanguages (some walkerLanguages) [walkerNotice, walkerNotice]
#guard !editionsCoverLanguages (some walkerLanguages) [walkerNotice, { walkerNoticeFR with hazardDescription := "" }]
#guard !editionsCoverLanguages (some walkerLanguages) [walkerNotice, { walkerNoticeFR with languages := false }]
#guard editionsCoverLanguages (some walkerLanguages) [walkerNotice, walkerNoticeFR]
#guard !editionsCoverLanguages none [walkerNotice, walkerNoticeFR]
#guard !editionsCoverLanguages (some []) [walkerNotice, walkerNoticeFR]
#guard !editionsCoverLanguages (some walkerLanguages) []
-- Suppose a separate language is accepted in the market and its heading was verified.
-- Another language with identical wording, or an edition without a language code, cannot count.
private def extraEdition (code : String) : RecallNotice :=
  { walkerNotice with language := .additional true "Verified wording" code, headline := "Verified wording" }
#guard editionsCoverLanguages (some [.additional "lb"]) [extraEdition "lb"]
#guard !editionsCoverLanguages (some [.additional "lb"]) [extraEdition "ca"]
#guard !editionsCoverLanguages (some [.additional "lb"]) [extraEdition ""]
#guard !editionsCoverLanguages (some [.additional ""]) [extraEdition ""]

/-- A EUR 49.99 baby walker: repair or a full refund (Art. 37(2)). -/
def walkerOffer : RemedyOffer :=
  { remedies := [.repair, .refund], refundCents := 4999, pricePaidCents := 4999 }
#guard walkerOffer.valid
-- A refund of only EUR 39.99 (depreciation) is not allowed (Art. 37(2)(c)).
#guard !({ walkerOffer with refundCents := 3999 } : RemedyOffer).valid
-- Only a replacement, without justification: invalid; with justification: valid.
#guard !({ remedies := [.replacement], pricePaidCents := 4999 } : RemedyOffer).valid
#guard ({ remedies := [.replacement], pricePaidCents := 4999, onlyOneJustified := true } : RemedyOffer).valid
-- The consumer must pay postage to return it: invalid (Art. 37(5)).
#guard !({ walkerOffer with consumerPaysReturn := true } : RemedyOffer).valid
#guard ({ remedies := [.repair, .repair], pricePaidCents := 4999 } : RemedyOffer).distinct == 1
#guard refundDue false true
#guard !refundDue true true
#guard !consumerRepairEffective true true false
#guard operatorCollects false

/-- Art. 37(1): the sale of the walker, for the legal guarantee of Directive 2019/771. -/
def walkerSale : Dir2019_771.Contract := { concludedOn := ⟨2025, 3, 1⟩, deliveredOn := ⟨2025, 3, 3⟩ }
#guard (consumerPosition walkerOffer Dir2019_771.directiveMinimum walkerSale ⟨2026, 1, 15⟩).legalGuarantee
#guard (consumerPosition walkerOffer Dir2019_771.directiveMinimum walkerSale ⟨2026, 1, 15⟩).recallOfferValid

-- A recalled connected appliance includes a three-year continuous monitoring service.
-- Art. 37(1) preserves the longer Art. 10(2) guarantee for its digital component.
#guard (consumerPosition walkerOffer Dir2019_771.directiveMinimum
  { walkerSale with digital := .continuous 36 } ⟨2027, 7, 1⟩
  { digitalDefect := true, existedAtDelivery := false }).legalGuarantee

end EuLaw.Consumer.ProductSafetyTests
