import EuLawLean.Transport.SeatBelts

/-!
# Directive 91/671/EEC: concrete cases

Children, seats and journeys are realistic illustrations; heights in cm, masses in grams.
-/

namespace EuLaw.Transport.SeatBeltsTests

open EuLaw.Time
open EuLaw.Transport.SeatBelts

/-! ## Art. 1 and Art. 3: scope -/

-- Fixtures: a family car, a quad-like vehicle at 25 km/h, a German-registered coach and a
-- Swiss-registered car.
/-- Test fixture for Art. 1(1). -/
def car : Vehicle := ⟨.M1, 4, 180, true, .memberState⟩
/-- Test fixture for Art. 1(1). -/
def slowQuad : Vehicle := ⟨.N1, 4, 25, true, .memberState⟩
/-- Test fixture for Art. 1(1). -/
def coach : Vehicle := ⟨.M3, 6, 100, true, .memberState⟩
/-- Test fixture for Art. 3. -/
def swissCar : Vehicle := ⟨.M1, 4, 200, true, .thirdCountry⟩
/-- Test fixture for Art. 1(1). -/
def trailer : Vehicle := ⟨.O2, 2, 100, true, .memberState⟩

-- Art. 1(1): a car and a coach are covered; a vehicle limited to 25 km/h and a trailer are not.
#guard inScope car && inScope coach
#guard !inScope slowQuad
#guard !inScope trailer
-- Art. 3: a Swiss-registered car on a French road is covered.
#guard inScope swissCar
-- Art. 2: paragraph 1 for M1 and N3, paragraph 2 for M2 and M3.
#guard para1Category .M1 && para1Category .N3 && !para1Category .M3
#guard para2Category .M2 && para2Category .M3 && !para2Category .N1

/-! ## Art. 1(3): mass groups -/

-- Art. 1(3): a 12 kg toddler is in group 0+ and group I, not group 0.
#guard !MassGroup.g0.fits 12000 && MassGroup.g0plus.fits 12000 && MassGroup.gI.fits 12000
-- Art. 1(3): 36 kg is the top of group III; 36,5 kg is outside every group.
#guard MassGroup.gIII.fits 36000 && !MassGroup.gIII.fits 36500
-- Art. 1(3): 18 kg is still group I (inclusive bound).
#guard MassGroup.gI.fits 18000 && !MassGroup.gI.fits 18001

/-! ## Art. 2(1): M1, N1, N2 and N3 vehicles -/

-- Fixtures: options of a Member State using point (ii) only, of one using all options, and of
-- one using none.
/-- Test fixture for Art. 2(1)(a)(ii), (iii), (d). -/
def optNone : Options := ⟨false, false, false⟩
/-- Test fixture for Art. 2(1)(a)(ii). -/
def opt135 : Options := ⟨true, false, false⟩
/-- Test fixture for Art. 2(1)(a)(ii), (iii), (d). -/
def optAll : Options := ⟨true, true, true⟩

/-- Test fixture for Art. 2(1). -/
def privateTrip : Journey := ⟨true, false, ⟨2026, 7, 15⟩⟩
/-- Test fixture for Art. 2(1)(a)(iii). -/
def taxiTrip : Journey := ⟨true, true, ⟨2026, 7, 15⟩⟩
/-- Test fixture for Art. 2(1)(a)(i). -/
def oldCarTrip : Journey := ⟨false, false, ⟨2026, 7, 15⟩⟩
/-- Test fixture for Art. 2(1)(a)(iii). -/
def oldTaxiTrip : Journey := ⟨false, true, ⟨2026, 7, 15⟩⟩

/-- Test fixture for Art. 2(1)(a)(i). -/
def rearSeat : Seat := ⟨false, true, false⟩
/-- Test fixture for Art. 2(1)(b). -/
def frontAirbagSeat : Seat := ⟨true, true, true⟩
/-- Test fixture for Art. 2(1)(b). -/
def frontAirbagOff : Seat := ⟨true, true, false⟩
/-- Test fixture for Art. 2(1)(a)(i). -/
def oldRear : Seat := ⟨false, false, false⟩
/-- Test fixture for Art. 2(1)(a)(i). -/
def oldFront : Seat := ⟨true, false, false⟩

/-- Test fixture for Art. 2(1)(a)(i). -/
def adult : Occupant := ⟨35, 178, 80000⟩
/-- Test fixture for Art. 2(1)(a)(i). -/
def baby : Occupant := ⟨0, 70, 8000⟩
/-- Test fixture for Art. 2(1)(a)(i). -/
def fourYear : Occupant := ⟨4, 105, 17000⟩
/-- Test fixture for Art. 2(1)(a)(i). -/
def sevenYear : Occupant := ⟨7, 125, 24000⟩
/-- Test fixture for Art. 2(1)(a)(ii). -/
def tenYear : Occupant := ⟨10, 140, 33000⟩

-- An R44/03 group 0+ rearward-facing infant carrier, a group II/III booster and an R129 seat
-- for 100 to 150 cm up to 36 kg.
/-- Test fixture for Art. 1(3), Art. 2(1)(b). -/
def infantCarrier : ChildRestraint := ⟨.integral, .unR44_03, [.g0plus], 0, 0, 0, true, true⟩
/-- Test fixture for Art. 1(3). -/
def booster : ChildRestraint := ⟨.nonIntegral, .unR44_03, [.gII, .gIII], 0, 0, 0, false, true⟩
/-- Test fixture for Art. 2(1)(c)(ii). -/
def iSize : ChildRestraint := ⟨.integral, .unR129, [], 100, 150, 36000, false, true⟩
/-- Test fixture for Art. 2(1)(d). -/
def oldNational : ChildRestraint := ⟨.integral, .national, [.gI], 0, 0, 0, false, true⟩
/-- Test fixture for Art. 2(1)(c). -/
def badlyFitted : ChildRestraint := { booster with installedPerFittingInfo := false }

-- Art. 2(1)(a)(i): the adult in a fitted seat must wear the belt.
#guard art2_1Compliant optNone privateTrip rearSeat adult .adultBelt
#guard !art2_1Compliant optNone privateTrip rearSeat adult .nothing
-- Art. 2(1)(a)(i): no belt at the seat, no duty for an adult.
#guard art2_1Compliant optNone oldCarTrip oldFront adult .nothing
-- Art. 2(1)(a)(i): the baby in a group 0+ carrier in the rear complies.
#guard art2_1Compliant optNone privateTrip rearSeat baby (.childRestraint infantCarrier)
-- Art. 2(1)(b): the same carrier in front of an active air bag does not; once deactivated it does.
#guard !art2_1Compliant optNone privateTrip frontAirbagSeat baby (.childRestraint infantCarrier)
#guard art2_1Compliant optNone privateTrip frontAirbagOff baby (.childRestraint infantCarrier)
-- Art. 2(1)(a)(i): suitability by mass group; a booster for 15 to 36 kg does not suit a baby.
#guard !art2_1Compliant optNone privateTrip rearSeat baby (.childRestraint booster)
#guard art2_1Compliant optNone privateTrip rearSeat sevenYear (.childRestraint booster)
-- Art. 2(1)(a)(i): suitability by size range for R129; 105 cm and 17 kg fit an i-Size seat.
#guard art2_1Compliant optNone privateTrip rearSeat fourYear (.childRestraint iSize)
#guard !art2_1Compliant optNone privateTrip rearSeat baby (.childRestraint iSize)
-- Art. 2(1)(c): installation against the fitting information fails.
#guard !art2_1Compliant optNone privateTrip rearSeat sevenYear (.childRestraint badlyFitted)
-- Art. 2(1)(a)(ii): a 140 cm child on an adult belt only where the Member State allows.
#guard art2_1Compliant opt135 privateTrip rearSeat tenYear .adultBelt
#guard !art2_1Compliant optNone privateTrip rearSeat tenYear .adultBelt
-- Art. 2(1)(a)(ii): a 125 cm child never on an adult belt outside a taxi.
#guard !art2_1Compliant opt135 privateTrip rearSeat sevenYear .adultBelt
-- Art. 2(1)(a)(iii): in a fitted taxi a 7-year-old may use the adult belt, but must use it.
#guard art2_1Compliant optAll taxiTrip rearSeat sevenYear .adultBelt
#guard !art2_1Compliant optAll taxiTrip rearSeat sevenYear .nothing
#guard !art2_1Compliant opt135 taxiTrip rearSeat sevenYear .adultBelt
-- Art. 2(1)(a)(i), third subparagraph: old car without belts; a 7-year-old in the rear only.
#guard art2_1Compliant optNone oldCarTrip oldRear sevenYear .nothing
#guard !art2_1Compliant optNone oldCarTrip oldFront sevenYear .nothing
-- Art. 2(1)(a)(i): a baby may not be carried in that car at all, nor in such a taxi.
#guard !art2_1Compliant optAll oldCarTrip oldRear baby .nothing
#guard !art2_1Compliant optAll oldTaxiTrip oldRear baby .nothing
-- "Without prejudice to point (ii)": a 140 cm child in front of an old car where (ii) is used,
-- but in the rear of an old taxi where (iii) is also used.
#guard art2_1Compliant opt135 oldCarTrip oldFront tenYear .nothing
#guard !art2_1Compliant optAll oldTaxiTrip oldFront tenYear .nothing
#guard art2_1Compliant optAll oldTaxiTrip oldRear tenYear .nothing

/-! ## Art. 2(1)(c) and (d): approvals -/

-- Art. 2(1)(d): a nationally approved seat used in 2007 where permitted; not in 2009.
/-- Test fixture for Art. 2(1)(d). -/
def trip2007 : Journey := ⟨true, false, ⟨2007, 3, 1⟩⟩
/-- Test fixture for Art. 2(1)(d). -/
def trip2009 : Journey := ⟨true, false, ⟨2009, 3, 1⟩⟩
/-- Test fixture for Art. 2(1)(d). -/
def tripLastDay : Journey := ⟨true, false, ⟨2008, 5, 9⟩⟩
/-- Test fixture for Art. 2(1)(d). -/
def fiveYear : Occupant := ⟨5, 110, 18000⟩
#guard art2_1Compliant optAll trip2007 rearSeat fiveYear (.childRestraint oldNational)
#guard art2_1Compliant optAll tripLastDay rearSeat fiveYear (.childRestraint oldNational)
#guard !art2_1Compliant optAll trip2009 rearSeat fiveYear (.childRestraint oldNational)
#guard !art2_1Compliant opt135 trip2007 rearSeat fiveYear (.childRestraint oldNational)
#guard approvalAccepted false ⟨2026, 1, 1⟩ .dir77_541 && !approvalAccepted true ⟨2026, 1, 1⟩ .none

/-! ## Art. 2(2): M2 and M3 vehicles -/

-- Art. 2(2)(a): a seated 10-year-old in a coach seat with a belt must wear it; a 2-year-old
-- need not; a standing passenger need not.
#guard art2_2aOk optNone ⟨2026, 7, 15⟩ tenYear true true .adultBelt
#guard !art2_2aOk optNone ⟨2026, 7, 15⟩ tenYear true true .nothing
#guard art2_2aOk optNone ⟨2026, 7, 15⟩ ⟨2, 90, 13000⟩ true true .nothing
#guard art2_2aOk optNone ⟨2026, 7, 15⟩ adult false true .nothing
-- Art. 2(2)(a): a child restraint on a coach must be approved under (1)(c) or (d).
#guard !art2_2aOk optNone ⟨2026, 7, 15⟩ fourYear true true (.childRestraint oldNational)
-- Art. 2(2)(b): the driver's announcement suffices; signs need to be at every seat, and a
-- pictogram must be white on blue.
#guard informed [.driver]
#guard !informed []
#guard informed [.signs ⟨true, true, true⟩]
#guard !informed [.signs ⟨false, true, true⟩]
#guard !informed [.signs ⟨true, true, false⟩]
#guard informed [.signs ⟨true, true, false⟩, .audioVisual]

/-! ## Art. 5 and Art. 6: exemptions -/

-- Art. 5: a Belgian certificate valid for 2026 used in Spain in July 2026, and its expiry.
/-- Test fixture for Art. 5. -/
def cert : MedicalCertificate := ⟨"BE", true, true, ⟨2026, 1, 1⟩, some ⟨2026, 12, 31⟩, true⟩
#guard medicalExempt cert ⟨2026, 7, 15⟩
#guard !medicalExempt cert ⟨2027, 1, 1⟩
#guard !medicalExempt { cert with bearsSymbol := false } ⟨2026, 7, 15⟩
#guard occupantCompliant optNone .M1 privateTrip rearSeat adult .nothing (some cert) none
#guard !occupantCompliant optNone .M1 privateTrip rearSeat adult .nothing none none

-- Art. 6, fourth indent: a third child of 6 years and 118 cm on an adult belt between two
-- child seats in the rear of a car.
/-- Test fixture for Art. 6. -/
def thirdChildFacts : Art6Facts := ⟨2, true, false, false, false, false⟩
/-- Test fixture for Art. 6. -/
def thirdChildEx : Art6Exemption := ⟨.thirdChild, true, thirdChildFacts⟩
/-- Test fixture for Art. 6. -/
def sixYear : Occupant := ⟨6, 118, 21000⟩
#guard art6Covers thirdChildEx .M1 sixYear false .adultBelt
#guard !art6Covers { thirdChildEx with commissionAgreement := false } .M1 sixYear false .adultBelt
#guard !art6Covers thirdChildEx .N2 sixYear false .adultBelt
#guard !art6Covers { thirdChildEx with facts := { thirdChildFacts with restraintsInRear := 1 } } .M1 sixYear false .adultBelt
#guard occupantCompliant optNone .M1 privateTrip rearSeat sixYear .adultBelt none (some thirdChildEx)
#guard !occupantCompliant optNone .M1 privateTrip rearSeat sixYear .adultBelt none none
-- Art. 6, fourth indent: the exemption does not cover a baby, nor the front seat, nor no belt.
#guard !occupantCompliant optNone .M1 privateTrip frontAirbagSeat baby (.childRestraint infantCarrier) none (some thirdChildEx)
#guard !occupantCompliant optNone .M1 privateTrip rearSeat baby .nothing none (some thirdChildEx)
#guard !occupantCompliant optNone .M1 privateTrip frontAirbagOff sixYear .adultBelt none (some thirdChildEx)
#guard !occupantCompliant optNone .M1 privateTrip rearSeat sixYear .nothing none (some thirdChildEx)
-- Art. 6: the fourth indent does not reach a coach; the sixth indent does.
#guard !busOccupantCompliant optNone .M3 ⟨2026, 7, 15⟩ sixYear true true .nothing none (some thirdChildEx)
#guard busOccupantCompliant optNone .M3 ⟨2026, 7, 15⟩ sixYear true true .nothing none (some ⟨.busLocalOrStanding, true, ⟨0, false, false, false, true, false⟩⟩)
-- Art. 6, fifth indent: occasional short trip, no child seat available, rear seat.
/-- Test fixture for Art. 6. -/
def shortTripEx : Art6Exemption := ⟨.occasionalShortDistance, true, ⟨0, false, true, true, false, false⟩⟩
#guard art6Covers shortTripEx .M1 fiveYear false .adultBelt
#guard !art6Covers shortTripEx .M1 fiveYear true .adultBelt
-- Art. 2(1)(a)(iii): in a taxi an unsuitable child restraint does not pass.
#guard !art2_1Compliant optAll taxiTrip rearSeat baby (.childRestraint booster)

/-! ## Art. 6a and 6b: temporary exemptions -/

/-- Test fixture for Art. 6a. -/
def schoolBus : TempExemption := ⟨.M3, true, false, true, ⟨2008, 5, 9⟩⟩
/-- Test fixture for Art. 6b. -/
def rearBench : TempExemption := ⟨.M1, false, true, false, ⟨2009, 5, 9⟩⟩
#guard art6aLawful schoolBus
#guard !art6aLawful { schoolBus with validUntil := ⟨2008, 5, 10⟩ }
#guard !art6aLawful { schoolBus with commissionAgreement := false }
#guard art6bLawful rearBench
#guard !art6bLawful { rearBench with validUntil := ⟨2009, 5, 10⟩ }
#guard tempActive (art6aLawful schoolBus) schoolBus ⟨2007, 9, 1⟩
#guard !tempActive (art6bLawful rearBench) rearBench ⟨2026, 9, 1⟩

/-! ## Art. 7 to 9 -/

-- Art. 7: a report on 1 August 1994 is in time; one on 2 August is late.
#guard art7Timely ⟨1994, 8, 1⟩ && !art7Timely ⟨1994, 8, 2⟩
-- Art. 7b(2): a referral on 30 November 2026 leaves the Council until 28 February 2027.
#guard art7bCouncilPeriodEnd ⟨2026, 11, 30⟩ == ⟨2027, 2, 28⟩
-- Art. 8(1): measures in force on 31 December 1992 are in time; on 1 January 1993 they are not.
#guard transposedInTime ⟨1992, 12, 31⟩ && !transposedInTime ⟨1993, 1, 1⟩
#guard art7aAdaptable == ["2", "6"] && addressees == [.memberStates]

end EuLaw.Transport.SeatBeltsTests
