import EuLawLean.Postal.ParcelDelivery

/-!
# Regulation (EU) 2018/644: tests

Worked cases for `ParcelDelivery.lean`. The undertakings and tariffs are invented; weights are
in grams, sizes in millimetres and tariffs in cents net of VAT.
-/

namespace EuLaw.Postal.ParcelDeliveryTests

open EuLaw.Time EuLaw.Postal.ParcelDelivery

/-! ## Art. 13: application -/

-- Art. 5 applied on 1 January 2019; Art. 8 did not yet apply then, but does from 23 November 2019.
#guard applies 5 ⟨2019, 1, 1⟩
#guard !applies 8 ⟨2019, 1, 1⟩
#guard applies 8 ⟨2019, 11, 23⟩
#guard !applies 4 ⟨2018, 5, 21⟩

/-! ## Art. 2: parcels and providers -/

-- A 31,5 kg box is a parcel; a 32 kg box is not; a letter is never one.
def box31 : PostalServices.PostalItem := { kind := .parcel, grams := 31500 }
def box32 : PostalServices.PostalItem := { kind := .parcel, grams := 32000 }
def letter : PostalServices.PostalItem := { kind := .correspondence, grams := 50 }
#guard isParcel box31
#guard !isParcel box32
#guard !isParcel letter

-- A web shop in one Member State delivering its own goods with its own vans: not a provider.
def webShop : Undertaking := { providesParcelServices := true, ownSalesOnly := true, averagePersons := 120 }
#guard !webShop.isProvider

-- The same shop delivering for third-party sellers on its marketplace (C-345/24, para. 39).
def marketplace : Undertaking := { webShop with ownSalesOnly := false }
#guard marketplace.isProvider

-- The same shop with an establishment in a second Member State.
def webShopTwoStates : Undertaking := { webShop with statesOfEstablishment := 2 }
#guard webShopTwoStates.isProvider

/-! ## Art. 4: information duties -/

def noPolicy : NRAPolicy := {}

-- A domestic courier with 300 persons: bound by Art. 4 (C-345/24, point 1), not by Art. 5.
def domesticCourier : Undertaking := { providesParcelServices := true, averagePersons := 300 }
#guard subjectToArt4 noPolicy domesticCourier
#guard !subjectToArt5 noPolicy domesticCourier

-- Threshold of 50: 49 persons are exempt, 50 are not.
def courier49 : Undertaking := { providesParcelServices := true, averagePersons := 49 }
def courier50 : Undertaking := { courier49 with averagePersons := 50 }
#guard exemptArt4_6 noPolicy courier49
#guard !exemptArt4_6 noPolicy courier50
#guard !subjectToArt4 noPolicy courier49
#guard subjectToArt4 noPolicy courier50

-- 40 own persons and 30 at subcontractors: exempt unless the NRA counts the subcontractors.
def courier40 : Undertaking := { providesParcelServices := true, averagePersons := 40, subcontractorPersons := 30 }
def countSubs : NRAPolicy := { includeSubcontractors := true }
#guard exemptArt4_6 noPolicy courier40
#guard !exemptArt4_6 countSubs courier40
#guard subjectToArt4 countSubs courier40

-- 10 persons but established in two Member States: never exempt.
def tinyTwoStates : Undertaking := { providesParcelServices := true, statesOfEstablishment := 2, averagePersons := 10 }
#guard subjectToArt4 noPolicy tinyTwoStates

-- Art. 4(7): a justified request reaches a provider with 30 persons, not one with 20.
def request47 : NRAPolicy := { smallProviderRequest := true, smallProviderRequestJustified := true }
def courier30 : Undertaking := { providesParcelServices := true, crossBorder := true, averagePersons := 30 }
def courier20 : Undertaking := { courier30 with averagePersons := 20 }
#guard subjectToArt4 request47 courier30
#guard !subjectToArt4 request47 courier20
-- An unjustified request does not reach the provider.
def requestUnjustified : NRAPolicy := { smallProviderRequest := true }
#guard !subjectToArt4 requestUnjustified courier30
-- Reached under Art. 4(7), a cross-border provider is also subject to Art. 5 (see Assumptions).
#guard subjectToArt5 request47 courier30
-- Without the request, a small single-State cross-border provider is outside Art. 5.
#guard !subjectToArt5 noPolicy courier30

-- Art. 4(1): identity already received by the NRA, two items remain due.
#guard dueArt4_1 [.identity] = [.serviceCharacteristics, .termsAndConditions]

-- Art. 4(3): no price list available, nothing yet received: four items due.
#guard dueArt4_3 false [] = [.turnover, .persons, .parcels, .subcontractors]
#guard (dueArt4_3 true []).length = 5

-- Art. 4(3): the 2027 submission on 30 June 2027 with all items is compliant; on 1 July it is late.
def sub2027 : AnnualSubmission := { year := 2027, submitted := ⟨2027, 6, 30⟩, items := [.turnover, .persons, .parcels, .subcontractors, .priceList] }
def sub2027Late : AnnualSubmission := { sub2027 with submitted := ⟨2027, 7, 1⟩ }
def sub2027NoSubs : AnnualSubmission := { sub2027 with items := [.turnover, .persons, .parcels, .priceList] }
#guard sub2027.compliant true []
#guard !sub2027Late.compliant true []
#guard !sub2027NoSubs.compliant true []
-- The NRA had already requested and received the subcontractor list: compliant without it.
#guard sub2027NoSubs.compliant true [.subcontractors]

-- Art. 4(3)(a): breakdown of 1 000 parcels.
def parcels2026 : Breakdown := { domestic := 800, incoming := 120, outgoing := 80 }
#guard parcels2026.total = 1000

-- Art. 4(2): change on Monday 1 March 2027; 30 days later is Wednesday 31 March 2027.
#guard changeDeadline [] ⟨2027, 3, 1⟩ = (⟨2027, 3, 31⟩ : Date).toDays
-- A change on Saturday 6 March 2027: Monday 5 April 2027; if 5 April were a listed holiday, 6 April.
#guard changeDeadline [] ⟨2027, 3, 6⟩ = (⟨2027, 4, 5⟩ : Date).toDays
#guard changeDeadline [⟨2027, 4, 5⟩] ⟨2027, 3, 6⟩ = (⟨2027, 4, 6⟩ : Date).toDays

-- Art. 4(5) and C-345/24, point 2: a necessary and proportionate request on workers' conditions is lawful.
def workersInfo : AdditionalRequirement := { topic := .workerConditions, enablesTasks := true, necessary := true, proportionate := true }
def workersInfoBurdensome : AdditionalRequirement := { workersInfo with proportionate := false }
#guard workersInfo.lawful
#guard !workersInfoBurdensome.lawful

/-! ## Art. 5 and the Annex: tariff transparency -/

-- The 2027 cycle: 1 January, 31 January, 28 February, 31 March, 30 June.
#guard tariffReferenceDate 2027 < providerTariffDeadline 2027
#guard nraTariffDeadline 2028 = ⟨2028, 2, 28⟩
#guard commissionPublicationDeadline 2027 < assessmentDeadline 2027

def item2kgParcel : AnnexItem := ⟨.standardParcel, 2000⟩
def item500Letter : AnnexItem := ⟨.standardLetter, 500⟩
#guard annexItems.contains item2kgParcel
#guard !annexItems.contains ⟨.standardParcel, 500⟩

-- Annex, criterion (a): a 350 x 250 x 30 mm letter fits; 650 mm long does not; 15 mm thin does not.
def a4Box : Dimensions := { length := 350, width := 250, thickness := 30 }
def longTube : Dimensions := { length := 650, width := 100, thickness := 100 }
def thinEnvelope : Dimensions := { length := 350, width := 250, thickness := 15 }
#guard a4Box.letterSizeOk
#guard !longTube.letterSizeOk
#guard !thinEnvelope.letterSizeOk

-- Three offers for the 2 kg standard parcel: 12,90, 10,50 with a volume discount, 11,40.
def offerA : Offer := { item := item2kgParcel, netCents := 1290, dims := a4Box }
def offerB : Offer := { item := item2kgParcel, netCents := 1050, specialDiscount := true, dims := a4Box }
def offerC : Offer := { item := item2kgParcel, netCents := 1140, dims := a4Box }
-- Note (***): the least expensive qualifying offer, 11,40; the discounted one is ignored (note (*)).
#guard reportedTariff item2kgParcel [offerA, offerB, offerC] = some 1140
-- Pick-up point delivery at extra charge does not qualify (note (****)).
def offerD : Offer := { offerC with deliveredToAddressee := false }
#guard reportedTariff item2kgParcel [offerA, offerD] = some 1290
-- No qualifying offer: nothing to report for that item.
#guard reportedTariff item500Letter [offerA, offerC] = none
-- A 500 g letter offer outside the letter size limits does not qualify.
def offerLetterTube : Offer := { item := item500Letter, netCents := 300, dims := longTube }
def offerLetter : Offer := { item := item500Letter, netCents := 450, dims := a4Box }
#guard reportedTariff item500Letter [offerLetterTube, offerLetter] = some 450

/-! ## Art. 6: assessment -/

def uso : Identification := { universalServiceProvider := true, originatesInState := true, assessmentNecessary := true }
def privateCourier : Identification := { uso with universalServiceProvider := false }
#guard uso.identified
#guard !privateCourier.identified

def fullAssessment : Assessment := { art12Principles := true, comparableTariffs := true, uniformTariff := true, volumesCostsQuality := true, impactOnUsers := true }
-- Impact on users not examined because it would be disproportionate: still complete.
def noImpact : Assessment := { fullAssessment with impactOnUsers := false, impactDisproportionate := true }
-- Uniform tariff element omitted: incomplete.
def noUniform : Assessment := { fullAssessment with uniformTariff := false }
#guard fullAssessment.complete
#guard noImpact.complete
#guard !noUniform.complete

-- Art. 6(6): request received on 15 March 2027, evidence due by Thursday 15 April 2027.
#guard evidenceDeadline [] ⟨2027, 3, 15⟩ = (⟨2027, 4, 15⟩ : Date).toDays
-- Art. 6(8): assessment received on 30 June 2027 (Wednesday); publication by Friday 30 July 2027.
#guard assessmentPublicationDeadline [] ⟨2027, 6, 30⟩ = (⟨2027, 7, 30⟩ : Date).toDays

/-! ## Art. 7: consumers -/

def crossBorderSale : TraderContract := { inScopeOfDir2011_83 := true, crossBorderParcel := true, possibleAndApplicable := true, hasComplaintsPolicy := true, deliveryOptionsGiven := true, chargesGiven := true, complaintsPolicyGiven := true }
def noCharges : TraderContract := { crossBorderSale with chargesGiven := false }
def noPolicyGiven : TraderContract := { crossBorderSale with hasComplaintsPolicy := false, complaintsPolicyGiven := false }
#guard crossBorderSale.compliant
#guard !noCharges.compliant
#guard noPolicyGiven.compliant

/-! ## Arts. 8 and 11 -/

#guard ({ effective := true, proportionate := true, dissuasive := false } : Penalties).compliant = false
#guard reviewDate 0 = ⟨2020, 5, 23⟩
#guard reviewDate 3 = ⟨2029, 5, 23⟩

end EuLaw.Postal.ParcelDeliveryTests
