import EuLawLean.Transport.SeaPassengerLiability

/-!
# Regulation (EC) No 392/2009: concrete cases

Routes are realistic illustrations; carriers, losses and dates are invented. The date on which the
Athens Convention entered into force for the Community is a parameter of the module; the tests use
an illustrative date after 31 December 2012 (`conv`). Amounts under the Convention are in
hundredths of a unit of account; euro amounts in cents.
-/

namespace EuLaw.Transport.SeaPassengerLiabilityTests

open EuLaw.Time
open EuLaw.Transport.SeaPassengerLiability

/-- Illustrative date of entry into force of the Convention for the Community (after 2012). -/
def conv : Date := ⟨2014, 4, 23⟩

/-- Finland, a Member State. -/
def finland : State := ⟨1, true⟩
/-- Estonia, a Member State. -/
def estonia : State := ⟨2, true⟩
/-- France, a Member State. -/
def france : State := ⟨3, true⟩
/-- Italy, a Member State. -/
def italy : State := ⟨4, true⟩
/-- Greece, a Member State. -/
def greece : State := ⟨5, true⟩
/-- Germany, a Member State. -/
def germany : State := ⟨6, true⟩
/-- The United Kingdom, a third country. -/
def uk : State := ⟨10, false⟩
/-- The Bahamas, a third country. -/
def bahamas : State := ⟨11, false⟩
/-- The United States, a third country. -/
def usa : State := ⟨12, false⟩

/-! ## Art. 12 and Art. 11: dates -/

-- Art. 12: in force on 29 May 2009, applicable from 31 December 2012 at the latest.
#guard inForce == ⟨2009, 5, 29⟩
#guard applicationDate conv == ⟨2012, 12, 31⟩
#guard applicationDate ⟨2011, 6, 1⟩ == ⟨2011, 6, 1⟩
-- Art. 11: Class A deferral to 31 December 2016, Class B to 31 December 2018.
#guard classADeferralEnd conv == ⟨2016, 12, 31⟩
#guard classBDeferralEnd == ⟨2018, 12, 31⟩
-- Art. 8: report due on 31 December 2015.
#guard reportDeadline conv == ⟨2015, 12, 31⟩

/-! ## Art. 2: scope -/

/-- Helsinki to Tallinn on a Finnish ro-pax: international, covered. -/
def helsinkiTallinn : Voyage :=
  { departure := finland, destination := estonia, flag := finland, contractMadeIn := finland }
#guard helsinkiTallinn.international
#guard helsinkiTallinn.covered false

/-- Dover to Calais on a UK-flagged ferry, ticket bought in the UK: destination in a Member
    State. -/
def doverCalais : Voyage :=
  { departure := uk, destination := france, flag := uk, contractMadeIn := uk }
#guard doverCalais.covered false

/-- Miami to Nassau on a Bahamas-flagged cruise ship: covered only if booked in a Member State. -/
def miamiNassau : Voyage :=
  { departure := usa, destination := bahamas, flag := bahamas, contractMadeIn := usa }
#guard !miamiNassau.covered false
#guard ({ miamiNassau with contractMadeIn := germany } : Voyage).covered false

/-- Round cruise Marseille to Marseille calling at Genoa: international (Annex I, Art. 1(9)). -/
def marseilleRound : Voyage :=
  { departure := france, destination := france, intermediateCalls := [italy], flag := italy,
    contractMadeIn := france }
#guard marseilleRound.international

/-- Piraeus to Heraklion, domestic: covered on a Class A or B ship, not on a Class C ship. -/
def piraeusHeraklion : Voyage :=
  { departure := greece, destination := greece, flag := greece, contractMadeIn := greece,
    shipClass := some .B }
#guard !piraeusHeraklion.international && piraeusHeraklion.domesticMember
#guard piraeusHeraklion.covered false
#guard !({ piraeusHeraklion with shipClass := some .C } : Voyage).covered false
-- Art. 2, last sentence: a Member State may extend to all domestic sea-going voyages.
#guard ({ piraeusHeraklion with shipClass := some .C } : Voyage).covered true

-- Annex I, Art. 1(3): a hovercraft is not a ship; Annex I, Art. 2(2): another convention.
#guard !({ helsinkiTallinn with airCushion := true } : Voyage).covered false
#guard !({ helsinkiTallinn with otherConventionMandatory := true } : Voyage).covered false

-- Arts. 11 and 12: Class B domestic carriage deferred until 31 December 2018.
#guard applies conv helsinkiTallinn false true ⟨2013, 6, 1⟩
#guard !applies conv helsinkiTallinn false true ⟨2012, 6, 1⟩
#guard !applies conv piraeusHeraklion false true ⟨2017, 6, 1⟩
#guard applies conv piraeusHeraklion false false ⟨2017, 6, 1⟩
#guard applies conv piraeusHeraklion false true ⟨2018, 12, 31⟩
/-- Class A: deferred until 31 December 2016. -/
def classARoute : Voyage := { piraeusHeraklion with shipClass := some .A }
#guard !applies conv classARoute false true ⟨2016, 12, 30⟩
#guard applies conv classARoute false true ⟨2016, 12, 31⟩

/-! ## Annex I, Arts. 3 and 7: death and personal injury -/

/-- Collision, loss of 180 000 units of account: paid in full even if the carrier proves no
    fault. -/
def collision : InjuryClaim := { loss := 18000000, shippingIncident := true, noFaultProved := true }
#guard injuryLiability collision .convention == 18000000
/-- Fire, loss of 600 000: limited to 400 000 (Art. 7(1)). -/
def fire : InjuryClaim := { loss := 60000000, shippingIncident := true }
#guard injuryLiability fire .convention == 40000000
-- Same loss, carrier proves no fault: only the strict tier of 250 000.
#guard injuryLiability { fire with noFaultProved := true } .convention == 25000000
/-- Loss of 300 000 after an exceptional natural phenomenon: the strict tier falls, the excess of
    50 000 remains unless no fault is proved (assumption 4). -/
def storm : InjuryClaim :=
  { loss := 30000000, shippingIncident := true, strictDefence := some .warOrNature }
#guard injuryLiability storm .convention == 5000000
#guard injuryLiability { storm with noFaultProved := true } .convention == 0
/-- Slip on a wet deck (not a shipping incident): nothing without proof of fault. -/
def slip : InjuryClaim := { loss := 5000000 }
#guard injuryLiability slip .convention == 0
#guard injuryLiability { slip with faultProved := true } .convention == 5000000
-- Annex I, Art. 6: passenger half at fault.
#guard injuryLiability { slip with faultProved := true, contributoryBp := 5000 } .convention == 2500000
-- Annex I, Art. 3(6): incident in the terminal, outside the carriage.
#guard injuryLiability { collision with inCourseOfCarriage := false } .convention == 0
-- Annex I, Art. 7(2): national limit of 500 000; a national limit of 300 000 has no effect.
#guard injuryLiability fire (.national 50000000) == 50000000
#guard injuryLiability fire (.national 30000000) == 40000000
#guard injuryLiability fire .unlimited == 60000000
-- Annex I, Art. 10(1): higher limit agreed in writing; Art. 13: recklessness.
#guard injuryLiability { fire with agreedLimit := some 55000000 } .convention == 55000000
#guard injuryLiability { fire with intentOrRecklessness := true } .convention == 60000000
/-- Annex II, point 1.2: terrorist attack, loss of 500 000: limited to 250 000 even where the
    State of the court has no limit. -/
def terror : InjuryClaim := { loss := 50000000, faultProved := true, warRisk := true }
#guard injuryLiability terror .unlimited == 25000000
-- Annex I, Art. 3(5)(a): the shipping incidents.
#guard Cause.collision.isShippingIncident && Cause.defect.isShippingIncident
#guard !Cause.other.isShippingIncident

/-! ## Annex II, point 2.2.2: 340 million per ship -/

/-- 2 000 passengers each with a claim of 300 000: first 250 000 each (500 million in total), then
    340 million shared pro rata, 170 000 each. -/
def warClaims : List Nat := List.replicate 2000 30000000
#guard (warSettlement warClaims).head? == some 17000000
#guard (warSettlement warClaims).sum ≤ warShipLimit
-- 100 passengers: below 340 million, each paid up to 250 000.
#guard warSettlement (List.replicate 100 30000000) == List.replicate 100 25000000

/-! ## Annex I, Arts. 3, 5 and 8: luggage and vehicles -/

/-- Cabin luggage worth 3 000 lost in a fire: presumed fault, limited to 2 250. -/
def cabinFire : LuggageClaim :=
  { kind := .cabin, loss := 300000, fault := { shippingIncident := true } }
#guard luggageLiability cabinFire == 225000
-- Cabin luggage stolen in the cabin, no proof of fault: nothing.
#guard luggageLiability { cabinFire with fault := {} } == 0
/-- Checked suitcase worth 1 000 lost: presumed fault, deductible 149 agreed: 851 paid. -/
def suitcase : LuggageClaim := { kind := .other, loss := 100000, agreedDeductible := 14900 }
#guard luggageLiability suitcase == 85100
-- A deductible of 300 agreed for other luggage counts only up to 149 (Arts. 8(4), 18).
#guard luggageLiability { suitcase with agreedDeductible := 30000 } == 85100
/-- Annex I, Art. 5: jewellery worth 5 000 not deposited: nothing; deposited: 3 375. -/
def jewellery : LuggageClaim := { kind := .valuables, loss := 500000 }
#guard luggageLiability jewellery == 0
#guard luggageLiability { jewellery with deposited := true } == 337500
/-- Annex I, Art. 8(2): car damaged by 10 000, contents of 4 000, no shipping incident and no
    proof of fault: the car is recoverable (presumed fault), the contents are not (cabin luggage
    basis); deductible of 330. -/
def car : VehicleClaim :=
  { vehicleLoss := 1000000, contentsLoss := 400000, agreedDeductible := 33000 }
#guard vehicleLiability car == 967000
-- Same car in a fire on the car deck: 14 000 less 330, limited to 12 700.
#guard vehicleLiability { car with fault := { shippingIncident := true } } == 1270000
-- Car totally lost: no deductible (Art. 8(4) concerns damage).
#guard vehicleLiability { car with vehicleLost := true } == 1000000

/-! ## Art. 4: mobility equipment -/

-- Electric wheelchair destroyed in a collision: replacement value EUR 8 000; repair EUR 1 200.
#guard mobilityCompensation { shippingIncident := true } true 800000 none == 800000
#guard mobilityCompensation { shippingIncident := true } true 800000 (some 120000) == 120000
#guard mobilityCompensation { shippingIncident := true, noFaultProved := true } true 800000 none == 0

/-! ## Annex I, Art. 4bis: compulsory insurance -/

#guard insuranceRequired true 13 true
#guard !insuranceRequired true 12 true
#guard portStateCheck 1500 true
-- Annex II, point 1.6: war cover for 2 000 passengers is 340 million; for 400 it is 100 million.
#guard warRequirement 2000 == warShipLimit
#guard warRequirement 400 == 10000000000
/-- A war and a non-war Blue Card of 250 000 per passenger, war cover capped at 340 million per
    ship (Annex II, Appendix B). -/
def blueCards : Cover :=
  { nonWarPerPassenger := 25000000, warPerPassenger := 25000000, warPerShip := some 34000000000 }
#guard blueCards.sufficient 2000
#guard !({ blueCards with nonWarPerPassenger := 20000000 } : Cover).sufficient 2000
-- Annex I, Art. 4bis(10): direct action limited to 250 000.
#guard directActionRecoverable 60000000 == 25000000
-- Annex I, Art. 4bis(6), Annex II point 2.2.3: notice on 1 March 2026.
#guard earliestCessation ⟨2026, 3, 1⟩ true == ⟨2026, 3, 31⟩
#guard earliestCessation ⟨2026, 3, 1⟩ false == ⟨2026, 6, 1⟩
#guard certificateValid ⟨2027, 2, 20⟩ ⟨2027, 2, 20⟩ && !certificateValid ⟨2027, 3, 1⟩ ⟨2027, 2, 20⟩

/-! ## Art. 6: advance payment -/

-- Person entitled identified on Friday 11 December 2026: 15 days end on Saturday 26 December,
-- moved to Monday 28 December (Reg. 1182/71, Art. 3(4)); with 28 December a holiday, Tuesday 29.
#guard advanceDeadline [] ⟨2026, 12, 11⟩ == ⟨2026, 12, 28⟩
#guard advanceDeadline [⟨2026, 12, 28⟩] ⟨2026, 12, 11⟩ == ⟨2026, 12, 29⟩
-- Death: EUR 21 000 is the minimum.
#guard advanceCompliant [] true true ⟨2026, 12, 11⟩ ⟨2026, 12, 20⟩ 2100000
#guard !advanceCompliant [] true true ⟨2026, 12, 11⟩ ⟨2026, 12, 20⟩ 2000000
#guard !advanceCompliant [] true true ⟨2026, 12, 11⟩ ⟨2027, 1, 5⟩ 2100000
-- Art. 6(2): set off; refundable only on a listed ground.
#guard balanceAfterAdvance 15000000 2100000 == 12900000
#guard !advanceRefundable [] && advanceRefundable [.notEntitled]
#guard advanceOwed true true && !advanceOwed false true

/-! ## Art. 7 and C-629/24 -/

#guard infoMoments true true == [.atAllPointsOfSale, .beforeDeparture]
#guard infoMoments false true == [.beforeDeparture]
#guard infoMoments false false == [.atLatestOnDeparture]
#guard infoDutyMet false true true true && !infoDutyMet false false true true
-- C-629/24: personal injury on board a package cruise is governed by this Regulation.
#guard governedByRegulation true true true

/-! ## Annex I, Arts. 15 and 16: notice and time-bar -/

-- Cabin luggage visibly damaged: notice at disembarkation on 15 June 2025.
#guard noticeLatest true .apparent ⟨2025, 6, 15⟩ ⟨2025, 6, 15⟩ == ⟨2025, 6, 15⟩
-- Suitcase lost, re-delivery due on 15 June 2025: notice by 30 June.
#guard noticeLatest false .lost ⟨2025, 6, 15⟩ ⟨2025, 6, 15⟩ == ⟨2025, 6, 30⟩
#guard presumedUndamaged false .lost ⟨2025, 6, 15⟩ ⟨2025, 6, 15⟩ (some ⟨2025, 7, 1⟩) false
#guard !presumedUndamaged false .lost ⟨2025, 6, 15⟩ ⟨2025, 6, 15⟩ (some ⟨2025, 6, 30⟩) false
#guard !presumedUndamaged false .lost ⟨2025, 6, 15⟩ ⟨2025, 6, 15⟩ none true

/-- Injury, disembarkation on 15 June 2025: action until 15 June 2027. -/
def injuryBar : Limitation :=
  { head := .personalInjury, disembarkation := ⟨2025, 6, 15⟩,
    scheduledDisembarkation := ⟨2025, 6, 15⟩, knowledge := ⟨2025, 6, 15⟩ }
#guard injuryBar.inTime 0 ⟨2027, 6, 15⟩
#guard !injuryBar.inTime 0 ⟨2027, 6, 16⟩
-- 400 days of suspension: stopped by the three-year long stop from knowledge (15 June 2028).
#guard injuryBar.lastDay 400 == ⟨2028, 6, 15⟩
-- Written extension to 1 January 2029 (Art. 16(4)).
#guard ({ injuryBar with extendedTo := some ⟨2029, 1, 1⟩ } : Limitation).lastDay 0 == ⟨2029, 1, 1⟩
-- Art. 16(4) only extends: a written "extension" to 1 January 2027 leaves 15 June 2027.
#guard ({ injuryBar with extendedTo := some ⟨2027, 1, 1⟩ } : Limitation).lastDay 0 == ⟨2027, 6, 15⟩
-- Death on 10 January 2027 after disembarkation on 15 June 2025: capped at three years from
-- disembarkation, 15 June 2028.
#guard ({ injuryBar with head := .deathAfterDisembarkation, death := ⟨2027, 1, 10⟩ } : Limitation).twoYears == ⟨2028, 6, 15⟩
-- Death on 1 August 2025: two years from death, 1 August 2027.
#guard ({ injuryBar with head := .deathAfterDisembarkation, death := ⟨2025, 8, 1⟩ } : Limitation).twoYears == ⟨2027, 8, 1⟩
-- Luggage, ship arrived a day late: two years from the later date.
#guard ({ injuryBar with head := .luggage, disembarkation := ⟨2025, 6, 16⟩ } : Limitation).twoYears == ⟨2027, 6, 16⟩

/-! ## Annex I, Arts. 9, 12, 18, 20, 23; Arts. 5, 9a -/

-- Annex I, Art. 9: 250 000 units of account at EUR 1.15 per unit: EUR 287 500.
#guard toNationalCents 25000000 115 == 28750000
-- Annex I, Art. 12(2): carrier limit 400 000, performing carrier 250 000 (war risk).
#guard aggregateRecoverable 40000000 25000000 40000000 25000000 == 40000000
#guard clauseVoid true false true false false && !clauseVoid false true false false false
#guard nuclearExcluded true false
-- Annex I, Art. 23(7): tripling allowed after 20 years (1.06^20 > 3), not after 10.
#guard amendmentAllowed 25000000 75000000 20
#guard !amendmentAllowed 25000000 75000000 10
#guard amendmentAllowed 25000000 44000000 10
#guard amendmentInForce ⟨2030, 1, 1⟩ == ⟨2033, 1, 1⟩
-- Art. 5: LLMC fund share of 120 000.
#guard afterGlobalLimitation (some 12000000) 40000000 == 12000000
-- Art. 9a: second period ends 26 July 2029; objection window; revocation.
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩
#guard objectionEnd ⟨2026, 3, 10⟩ true == ⟨2026, 7, 10⟩
#guard revocationEffective ⟨2026, 3, 10⟩ none == ⟨2026, 3, 11⟩
#guard delegatedActInForce false false ⟨2026, 3, 10⟩ ⟨2026, 5, 11⟩ false
#guard !delegatedActInForce false false ⟨2026, 3, 10⟩ ⟨2026, 5, 11⟩ true

end EuLaw.Transport.SeaPassengerLiabilityTests
