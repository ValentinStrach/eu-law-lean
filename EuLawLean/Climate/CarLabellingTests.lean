import EuLawLean.Climate.CarLabelling

/-!
# Tests for Directive 1999/94/EC (car fuel economy and CO2 labelling)

Dates and figures of the Directive are those of the text. Makes, models, fuel consumption and
CO2 values, posters, guides and Member State records below are illustrative, not data of any
real car, dealer or Member State.
-/

namespace EuLaw.Climate.CarLabellingTests

open EuLaw.Time
open EuLaw.Climate.CarLabelling

-- Art. 13, Art. 12(1), Art. 9(1), Art. 10(2).
#guard inForce == ⟨2000, 1, 18⟩
#guard transpositionDeadline == ⟨2001, 1, 18⟩
#guard reportDeadline == ⟨2003, 12, 31⟩
#guard councilPeriodMonths == 3
#guard procedureOf .labelFormat == Procedure.regulatoryWithScrutiny
#guard procedureOf .guideClasses == Procedure.regulatory
#guard requiresConsultation .adaptAnnexes == true

-- Art. 2, points 1 and 2: a car sold to a dealer is still new; once sold to an end user it is not.
def atDealer : Vehicle := ⟨some .passengerCar, true, false, false, false⟩
def soldOn : Vehicle := { atDealer with soldToEndUser := true }
def van : Vehicle := { atDealer with category := some .lightCommercial }
def motorhome : Vehicle := { atDealer with specialPurpose := true }
#guard isNewPassengerCar atDealer == true
#guard isNewPassengerCar soldOn == false
#guard isNewPassengerCar van == false
#guard isNewPassengerCar motorhome == false

-- Art. 2, point 4: showroom and trade fair.
#guard isPointOfSale ⟨true, false⟩ == true
#guard isPointOfSale ⟨false, true⟩ == true
#guard isPointOfSale ⟨false, false⟩ == false

-- Art. 2, points 5 and 6, with quotation to one decimal and to the nearest gram.
def a1Variants : List Variant := [⟨514, 118400⟩, ⟨526, 119600⟩, ⟨509, 117000⟩]
#guard modelFuel a1Variants == 526
#guard modelCO2 a1Variants == 119600
#guard Model.ofVariants "Alpha" "A1" .petrol a1Variants == ⟨"Alpha", "A1", .petrol, 53, 120⟩
#guard quoteCO2 118499 == 118
#guard quoteCO2 118500 == 119
#guard quoteFuel 514 == 51
#guard quoteFuel 515 == 52

-- Illustrative market, makes in alphabetical order (Annex II, point 1).
def a1 : Model := ⟨"Alpha", "A1", .petrol, 52, 120⟩
def a2 : Model := ⟨"Alpha", "A2", .petrol, 65, 150⟩
def a3 : Model := ⟨"Alpha", "A3", .diesel, 42, 110⟩
def b1 : Model := ⟨"Beta", "B1", .petrol, 46, 105⟩
def b2 : Model := ⟨"Beta", "B2", .petrol, 74, 170⟩
def d1 : Model := ⟨"Delta", "D1", .petrol, 43, 99⟩
def d2 : Model := ⟨"Delta", "D2", .petrol, 57, 130⟩
def g1 : Model := ⟨"Gamma", "G1", .petrol, 61, 140⟩
def g2 : Model := ⟨"Gamma", "G2", .diesel, 48, 125⟩
def k1 : Model := ⟨"Kappa", "K1", .petrol, 70, 160⟩
def k2 : Model := ⟨"Kappa", "K2", .petrol, 50, 115⟩
def o1 : Model := ⟨"Omega", "O1", .petrol, 78, 180⟩
def o2 : Model := ⟨"Omega", "O2", .petrol, 63, 145⟩
def market : List Model := [a1, a2, a3, b1, b2, d1, d2, g1, g2, k1, k2, o1, o2]

-- Art. 3, Annex I: a compliant A4 label, then a km/l label, a wrong size and a wrong CO2 value.
def labelA1 : Label := ⟨true, 210, 297, "A1", .petrol, .l100km, 52, 120, true, true⟩
#guard labelOk a1 labelA1 == true
#guard labelOk a1 { labelA1 with unit := .kmPerL } == false
#guard labelOk a1 { labelA1 with widthMm := 148, heightMm := 210 } == false
#guard labelOk a1 { labelA1 with co2 := 118 } == false
def placedA1 : LabelPlacement := ⟨a1, some labelA1, true, true⟩
#guard art3Ok [placedA1] == true
#guard art3Ok [placedA1, ⟨a2, none, true, true⟩] == false
#guard art3Ok [{ placedA1 with clearlyVisible := false }] == false

-- Annex II, point 3: 11 petrol models, so the worst (O1, 180 g/km) is left out; 2 diesel models.
def top : List Model := [d1, b1, k2, a1, d2, g1, o2, a2, k1, b2, a3, g2]
#guard topTenOk market top .petrol == true
#guard topTenOk market top .diesel == true
#guard topTenOk market top .lpg == true
-- O1 listed instead of B2: a lower-emitting model is omitted.
#guard topTenOk market [d1, b1, k2, a1, d2, g1, o2, a2, k1, o1, a3, g2] .petrol == false
-- Wrong order.
#guard topTenOk market [b1, d1, k2, a1, d2, g1, o2, a2, k1, b2, a3, g2] .petrol == false
-- Only 9 petrol models listed.
#guard topTenOk market [d1, b1, k2, a1, d2, g1, o2, a2, k1, a3, g2] .petrol == false

-- Art. 4, Annex II.
def guide : Guide := ⟨true, true, true, true, market, .kmPerL, top, true, true, true, true⟩
#guard guideOk market true guide == true
#guard guideOk market true { guide with internetGuideReference := false } == false
#guard guideOk market false { guide with internetGuideReference := false } == true
#guard guideOk market true { guide with entries := [a2, a1, a3, b1, b2, d1, d2, g1, g2, k1, k2, o1, o2] } == true
#guard guideOk market true { guide with entries := [b1, a1, a2, a3, b2, d1, d2, g1, g2, k1, k2, o1, o2] } == false
#guard guideOk market true { guide with entries := market.erase o1 } == false
#guard guideOk market true { guide with freeFromDesignatedBody := false } == false
#guard annualEditions [⟨2026, 1, 15⟩, ⟨2027, 1, 10⟩, ⟨2028, 1, 5⟩] == true
#guard annualEditions [⟨2026, 1, 15⟩, ⟨2027, 1, 10⟩, ⟨2028, 1, 15⟩] == false
#guard annualEditions [⟨2026, 1, 15⟩, ⟨2027, 3, 1⟩] == false
#guard guideTargetReductionPct 2026 == 15
#guard guideTargetReductionPct 2031 == 55

-- Art. 5, Annex III: the Alpha poster, petrol then diesel, increasing CO2 within each.
def posterA : Poster :=
  ⟨"Alpha", .poster, 70, 50, true, true, [a1, a2, a3], .l100km, true, true, false, false,
    ⟨2026, 9, 1⟩⟩
def screenA : Poster :=
  { posterA with medium := .electronicScreen, widthCm := 32, heightCm := 25,
                 textsPermanentlyVisible := true, sameIntensity := true }
#guard nextUpdateDue posterA == ⟨2027, 3, 1⟩
#guard nextUpdateDue screenA == ⟨2026, 12, 1⟩
#guard annexIIIOk ⟨2026, 12, 11⟩ posterA == true
#guard annexIIIOk ⟨2026, 11, 30⟩ screenA == true
#guard annexIIIOk ⟨2026, 12, 11⟩ screenA == false
#guard annexIIIOk ⟨2026, 11, 30⟩ { screenA with widthCm := 30 } == false
#guard annexIIIOk ⟨2026, 11, 30⟩ { screenA with textsPermanentlyVisible := false } == false
#guard annexIIIOk ⟨2026, 12, 11⟩ { posterA with widthCm := 60 } == false
#guard annexIIIOk ⟨2026, 12, 11⟩ { posterA with widthCm := 50, heightCm := 70 } == true
#guard annexIIIOk ⟨2026, 12, 11⟩ { posterA with entries := [a2, a1, a3] } == false
#guard annexIIIOk ⟨2026, 12, 11⟩ { posterA with entries := [a1, a3, a2] } == false
#guard art5Ok ⟨2026, 12, 11⟩ [a1, a2, a3] [posterA] == true
#guard art5Ok ⟨2026, 12, 11⟩ [a1, a2, a3, b1] [posterA] == false
#guard art5Ok ⟨2026, 12, 11⟩ [a1, a2, a3] [{ posterA with prominent := false }] == false

-- Art. 6, Annex IV.
def promoA1 : Promo := ⟨[a1], .perModel [52], .perModel [120], .l100km, true, true⟩
def promoAlpha : Promo := ⟨[a1, a2], .range 52 65, .perModel [120, 150], .kmPerL, true, true⟩
def promoMake : Promo := ⟨[], .absent, .absent, .l100km, false, false⟩
#guard promoOk promoA1 == true
#guard promoOk promoAlpha == true
#guard promoOk { promoAlpha with fuel := .range 50 65 } == false
#guard promoOk { promoAlpha with co2 := .range 120 150 } == false
#guard promoOk { promoA1 with fuel := .range 52 52 } == false
#guard promoOk { promoA1 with co2 := .absent } == false
#guard promoOk { promoA1 with readableProminent := false } == false
#guard promoOk promoMake == true

-- Art. 7.
#guard prohibited ⟨true, false, true⟩ == true
#guard prohibited ⟨true, false, false⟩ == false
#guard prohibited ⟨true, true, true⟩ == false
#guard prohibited ⟨false, false, true⟩ == false

-- Arts. 8, 9, 11 and 12 (illustrative records; compare the facts in C-74/02, C-161/02, C-198/06).
def onTime : MemberStateRecord :=
  ⟨some ⟨2001, 1, 18⟩, true, true, true, true, true, some ⟨2003, 12, 31⟩⟩
#guard memberStateOk onTime == true
#guard art12Ok { onTime with measuresInForce := none } == false
#guard art12Ok { onTime with measuresInForce := some ⟨2001, 1, 19⟩ } == false
#guard art12Ok { onTime with commissionInformed := false } == false
#guard reportOk { onTime with reportSent := none } == false
#guard reportOk { onTime with reportSent := some ⟨2004, 1, 1⟩ } == false
#guard memberStateOk { onTime with authoritiesNotified := false } == false
#guard addressees == [Addressee.memberStates]

end EuLaw.Climate.CarLabellingTests
