import EuLawLean.Environment.EndOfLifeVehicles

/-! Tests for Directive 2000/53/EC on end-of-life vehicles, consolidated 02000L0053-20230330, with
the repeal schedule of Regulation (EU) 2026/1738. -/

namespace EuLaw.Environment.EndOfLifeVehicles

open EuLaw.Time

-- Arts. 10(1) and 12(1): dates.
#guard entryIntoForce == ⟨2000, 10, 21⟩
#guard transpositionDeadline == ⟨2002, 4, 21⟩
#guard reg2026_1738InForce == ⟨2026, 8, 13⟩

-- Arts. 2(1) and 3: scope.
def car : Vehicle := { kind := .approved .M1 }
def van : Vehicle := { kind := .approved .N1 }
def trike : Vehicle := { kind := .threeWheelMotor }
def motorTricycle : Vehicle := { kind := .motorTricycle }
def lorry : Vehicle := { kind := .approved .N3 }
def motorCaravan : Vehicle := { kind := .approved .M1, specialPurpose := true }
def smallSeriesCar : Vehicle := { kind := .approved .M1, smallSeriesExempted := true }
#guard applies car .art4_2 && applies car .art7 && applies van .art5_4 && applies van .art7_4
-- Art. 3(5): three-wheel motor vehicles only get Arts. 5(1), 5(2) and 6.
#guard applies trike .art5_1 && applies trike .art5_2 && applies trike .art6
#guard !applies trike .art4_2 && !applies trike .art5_3 && !applies trike .art5_4
#guard !applies trike .art7
#guard !applies motorTricycle .art5_1
#guard !applies lorry .art5_1 && !applies lorry .art4_2
-- Art. 3(4): a motor caravan is outside Art. 7 but within the heavy-metal ban.
#guard !applies motorCaravan .art7 && !applies motorCaravan .art7_4
#guard applies motorCaravan .art4_2
-- Art. 3(3): a small-series producer exempted from Arts. 7(4), 8 and 9, not from Art. 7(2).
#guard !applies smallSeriesCar .art8 && !applies smallSeriesCar .art9
#guard !applies smallSeriesCar .art7_4 && applies smallSeriesCar .art7

-- Art. 4(2) and Annex II: heavy metals. Assessment date 11 December 2026.
def today : Date := ⟨2026, 12, 11⟩
-- 0.05 % lead in a homogeneous material of a 2010 car: tolerated (limit 0.1 %).
def leadTrace : Use :=
  { metal := .lead, concentrationPpm := 500, vehicleTypeApproved := ⟨2009, 5, 1⟩,
    vehiclePutOnMarket := ⟨2010, 3, 1⟩ }
#guard assess leadTrace none today == .tolerated
-- The same 0.05 % of cadmium exceeds the 0.01 % value.
def cadmiumTrace : Use := { leadTrace with metal := .cadmium }
#guard assess cadmiumTrace none today == .prohibited
#guard permitted cadmiumTrace none today == some false
#guard permitted leadTrace none today == some true
-- Exactly 0.01 % cadmium (100 ppm) is tolerated; 101 ppm is not.
def cadmium100 : Use := { leadTrace with metal := .cadmium, concentrationPpm := 100 }
def cadmium101 : Use := { leadTrace with metal := .cadmium, concentrationPpm := 101 }
#guard assess cadmium100 none today == .tolerated
#guard assess cadmium101 none today == .prohibited
-- "After 1 July 2003" is strict: a vehicle put on the market on that day is outside the ban.
def onBanDate : Use := { cadmiumTrace with vehiclePutOnMarket := ⟨2003, 7, 1⟩ }
def dayAfter : Use := { cadmiumTrace with vehiclePutOnMarket := ⟨2003, 7, 2⟩ }
#guard assess onBanDate none today == .outsideBan
#guard assess dayAfter none today == .prohibited
-- Spare part sold in 2010 for a 1999 car: exempt under the second paragraph of Annex II.
def spareFor1999 : Use :=
  { metal := .lead, concentrationPpm := 5000, vehicleTypeApproved := ⟨1998, 1, 1⟩,
    vehiclePutOnMarket := ⟨1999, 1, 1⟩, sparePart := some ⟨2010, 1, 1⟩ }
#guard assess spareFor1999 none today == .sparePartExemption
-- A brake lining is excluded from that exemption.
def brakeLining : Use := { spareFor1999 with excludedSparePart := true }
#guard assess brakeLining none today == .prohibited
-- A spare part sold in 2002 for a 1999 car is outside the ban altogether.
def oldSpare : Use := { spareFor1999 with sparePart := some ⟨2002, 1, 1⟩ }
#guard assess oldSpare none today == .outsideBan

-- Entry 1(a): machining steel with 0.3 % lead, no expiry; 0.4 % exceeds the 0.35 % cap.
def steel : Use :=
  { metal := .lead, concentrationPpm := 3000, vehicleTypeApproved := ⟨2024, 6, 1⟩,
    vehiclePutOnMarket := ⟨2025, 2, 1⟩ }
def steelHigh : Use := { steel with concentrationPpm := 4000 }
#guard assess steel (some .e1a) today == .annexEntry
#guard assess steelHigh (some .e1a) today == .prohibited
-- Entry 1(b): galvanised sheet only for types approved before 1 January 2016.
def oldSteel : Use := { steel with vehicleTypeApproved := ⟨2015, 12, 31⟩ }
#guard assess steel (some .e1b) today == .prohibited
#guard assess oldSteel (some .e1b) today == .annexEntry
-- Entry 2(c)(i): machining aluminium with 0.3 % lead, types approved before 1 January 2028.
def alu2027 : Use := { steel with vehicleTypeApproved := ⟨2027, 12, 31⟩ }
def alu2028 : Use := { steel with vehicleTypeApproved := ⟨2028, 1, 1⟩ }
#guard assess alu2027 (some .e2ci) today == .annexEntry
#guard assess alu2028 (some .e2ci) today == .prohibited
-- Entry 2(c)(ii) (recycled aluminium) has no expiry, only a 2024 review.
#guard assess alu2028 (some .e2cii) today == .annexEntry
#guard Entry.e2cii.reviewYear == some 2024
-- Entry 2(a) only covers spare parts.
#guard assess alu2027 (some .e2a) today == .prohibited
-- Entries 8(g)(i) and 8(g)(ii): flip-chip solder (90 % lead), split on 1 October 2022.
def flipChip2021 : Use :=
  { metal := .lead, concentrationPpm := 900000, vehicleTypeApproved := ⟨2021, 3, 1⟩,
    vehiclePutOnMarket := ⟨2021, 9, 1⟩ }
def flipChip2023 : Use := { flipChip2021 with vehicleTypeApproved := ⟨2023, 3, 1⟩ }
#guard assess flipChip2021 (some .e8gi) today == .annexEntry
#guard assess flipChip2023 (some .e8gi) today == .prohibited
#guard assess flipChip2023 (some .e8gii) today == .annexEntry
#guard assess flipChip2021 (some .e8gii) today == .prohibited
-- Entry 9: valve seats as spare parts for engine types developed before 1 July 2003.
def valveSeat : Use :=
  { metal := .lead, concentrationPpm := 20000, vehicleTypeApproved := ⟨2004, 1, 1⟩,
    vehiclePutOnMarket := ⟨2005, 1, 1⟩, sparePart := some ⟨2015, 1, 1⟩,
    engineTypeDeveloped := some ⟨2001, 1, 1⟩ }
def newEngineSeat : Use := { valveSeat with engineTypeDeveloped := some ⟨2004, 1, 1⟩ }
#guard assess valveSeat (some .e9) today == .annexEntry
#guard assess newEngineSeat (some .e9) today == .prohibited
-- Entry 14: hexavalent chromium (0.5 % of the cooling solution) in an absorption refrigerator.
def fridge : Use :=
  { metal := .hexavalentChromium, concentrationPpm := 5000, vehicleTypeApproved := ⟨2021, 1, 1⟩,
    vehiclePutOnMarket := ⟨2021, 6, 1⟩ }
#guard assess fridge (some .e14a) today == .prohibited
#guard assess fridge (some .e14b) today == .annexEntry
#guard assess fridge (some .e14c) today == .annexEntry
-- A lead entry does not exempt hexavalent chromium.
#guard assess fridge (some .e1a) today == .prohibited
-- Entry 15(a): mercury in discharge headlamps, types approved before 1 July 2012.
def lamp2011 : Use :=
  { metal := .mercury, concentrationPpm := 3000, vehicleTypeApproved := ⟨2011, 6, 1⟩,
    vehiclePutOnMarket := ⟨2012, 1, 1⟩ }
def lamp2013 : Use := { lamp2011 with vehicleTypeApproved := ⟨2013, 1, 1⟩ }
#guard assess lamp2011 (some .e15a) today == .annexEntry
#guard assess lamp2013 (some .e15a) today == .prohibited
-- Entry 5(b)(i): 12 V lead battery; from 13 August 2026 governed by Regulation 2023/1542.
def battery : Use :=
  { metal := .lead, concentrationPpm := 600000, vehicleTypeApproved := ⟨2024, 3, 1⟩,
    vehiclePutOnMarket := ⟨2025, 1, 1⟩ }
#guard assess battery (some .e5bi) ⟨2026, 8, 12⟩ == .annexEntry
#guard assess battery (some .e5bi) ⟨2026, 8, 13⟩ == .batteryRegulation
#guard permitted battery (some .e5bi) today == none
-- Entry 5(a): a high-voltage traction battery in a type approved in 2020 is outside the entry; from
-- 13 August 2026 the Directive no longer decides (Regulation 2023/1542 keeps the pre-2019 limit).
def tractionBattery : Use := { battery with vehicleTypeApproved := ⟨2020, 1, 1⟩ }
#guard assess tractionBattery (some .e5a) ⟨2026, 8, 12⟩ == .prohibited
#guard assess tractionBattery (some .e5a) ⟨2026, 8, 13⟩ == .batteryRegulation
#guard permitted tractionBattery (some .e5a) ⟨2026, 8, 13⟩ == none
-- Entry 16: cadmium EV battery as spare part for a vehicle put on the market before 31.12.2008.
def nicd : Use :=
  { metal := .cadmium, concentrationPpm := 150000, vehicleTypeApproved := ⟨2004, 1, 1⟩,
    vehiclePutOnMarket := ⟨2005, 1, 1⟩, sparePart := some ⟨2020, 1, 1⟩ }
#guard assess nicd (some .e16) ⟨2026, 1, 1⟩ == .annexEntry
#guard assess nicd (some .e16) today == .batteryRegulation
-- Regulation 2026/1738, Art. 57(1)(a): Art. 4(2) applies until 31 August 2032.
#guard assess cadmiumTrace none ⟨2032, 8, 31⟩ == .prohibited
#guard assess cadmiumTrace none ⟨2032, 9, 1⟩ == .noLongerApplies
-- Annex II, third column.
#guard Entry.e8a.labelled && Entry.e15b.labelled && !Entry.e1a.labelled && !Entry.e16.labelled
#guard Entry.e3.reviewYear == some 2025 && Entry.e1a.reviewYear == none

-- Art. 5(3) and (5): certificate of destruction.
def atfCertificate : Certificate := { issuer := .authorisedTreatmentFacility }
def dealerCertificate : Certificate :=
  { issuer := .dealer, memberStatePermitsOnBehalf := true, guaranteesTransfer := true,
    registered := true }
def unregisteredDealer : Certificate := { dealerCertificate with registered := false }
def otherCertificate : Certificate := { issuer := .other }
#guard atfCertificate.validlyIssued && dealerCertificate.validlyIssued
#guard !unregisteredDealer.validlyIssued
#guard mustBeRecognised dealerCertificate && !mustBeRecognised otherCertificate
#guard !mayDeregister true false && mayDeregister true true && mayDeregister false false
#guard certificateRole false == .notifiedToAuthority
#guard !reimbursementClaim false && reimbursementClaim true

-- Arts. 5(4) and 12(2): free take-back.
#guard freeTakeBackFrom ⟨2002, 7, 1⟩ == ⟨2002, 7, 1⟩
#guard freeTakeBackFrom ⟨2002, 6, 30⟩ == ⟨2007, 1, 1⟩
-- A 1995 car delivered in 2005: free only if the Member State applied Art. 5(4) early.
def delivery1995 : Delivery :=
  { putOnMarket := ⟨1995, 5, 1⟩, date := ⟨2005, 6, 1⟩, toAuthorisedFacility := true }
#guard !freeOfCharge delivery1995 false false
#guard freeOfCharge delivery1995 true false
-- A 2003 car delivered in 2004: free.
def delivery2003 : Delivery :=
  { putOnMarket := ⟨2003, 1, 1⟩, date := ⟨2004, 1, 1⟩, toAuthorisedFacility := true }
#guard freeOfCharge delivery2003 false false
-- A 1995 car delivered today: free; without its engine, a charge is allowed if the Member State
-- uses the third subparagraph.
def deliveryToday : Delivery := { delivery1995 with date := today }
def strippedToday : Delivery := { deliveryToday with missingEssentialComponents := true }
#guard freeOfCharge deliveryToday false false
#guard freeOfCharge strippedToday false false && !freeOfCharge strippedToday false true
-- After the repeal on 1 September 2028 the Directive no longer governs the delivery.
def deliveryAfterRepeal : Delivery := { delivery1995 with date := ⟨2028, 9, 1⟩ }
#guard !freeOfCharge deliveryAfterRepeal false false
-- Delivery to an unauthorised yard is never covered.
def yard : Delivery := { deliveryToday with toAuthorisedFacility := false }
#guard !freeOfCharge yard true false
-- C-64/09: excluding demolishers which accepted a vehicle from compensation is not compliant.
def frenchScheme : CostScheme := { cover := .allCosts, excludesAcceptingDemolishers := true }
def fullScheme : CostScheme := { cover := .significantPart }
#guard !frenchScheme.compliant && fullScheme.compliant

-- Art. 6(2) and (3), Annex I(3): treatment.
def shredderOp : Operator := { permit := true }
def recoverer : Operator :=
  { registered := true, onlyDepollutedWaste := true, inspectedBeforeRegistration := true,
    inspectedThisYear := true }
def lapsedRecoverer : Operator := { recoverer with inspectedThisYear := false }
#guard shredderOp.authorised && recoverer.authorised && !lapsedRecoverer.authorised
#guard mayShred shredderOp depollutionOps
#guard !mayShred shredderOp [.explosiveComponents, .fluids, .mercuryComponents]
#guard !mayShred ({} : Operator) depollutionOps

-- Art. 7(2): targets.
def year2020 : YearData := ⟨1000000, 870000, 960000⟩
def year2010 : YearData := ⟨1000000, 820000, 880000⟩
#guard meetsTargets .from2015 year2020
#guard meetsTargets .from2006 year2010 && !meetsTargets .from2015 year2010
#guard meetsTargets .from2015 ⟨100, 85, 95⟩ && !meetsTargets .from2015 ⟨100, 84, 95⟩
#guard !meetsTargets .from2015 ⟨100, 90, 94⟩
#guard lowerTargetsAllowed 75 70 && !lowerTargetsAllowed 74 70 && !lowerTargetsAllowed 75 69
#guard targetsForYear 2005 == none && targetsForYear 2006 == some .from2006
#guard targetsForYear 2015 == some .from2015

-- Art. 8(3): six months; 28 February 2026 is a Saturday, so the period ends on Monday 2 March.
#guard dismantlingInfoDeadline [] ⟨2025, 3, 15⟩ == ⟨2025, 9, 15⟩
#guard dismantlingInfoDeadline [] ⟨2025, 8, 31⟩ == ⟨2026, 3, 2⟩
-- Art. 9(1a): 18 months from 31 December.
#guard reportingDeadline [] 2024 == ⟨2026, 6, 30⟩
#guard reportingDeadline [] 2025 == ⟨2027, 6, 30⟩
-- Art. 9a(2) and (6).
#guard delegationPeriodEnd 0 == ⟨2023, 7, 4⟩
#guard delegationPeriodEnd 1 == ⟨2028, 7, 4⟩
#guard objectionPeriodEnd [] ⟨2026, 1, 10⟩ false == ⟨2026, 3, 10⟩
-- Four months end on Sunday 10 May 2026, so on Monday 11 May.
#guard objectionPeriodEnd [] ⟨2026, 1, 10⟩ true == ⟨2026, 5, 11⟩

-- Art. 10(3): agreements.
def agreement : Agreement := ⟨true, true, true, true, true⟩
def unenforceable : Agreement := { agreement with enforceable := false }
#guard transposableByAgreement .art8_3 && !transposableByAgreement .art7_2_b
#guard agreement.transposes .art9_2 && !unenforceable.transposes .art9_2
#guard !agreement.transposes .art5_3
#guard mustLegislate false && !mustLegislate true

-- Regulation 2026/1738, Art. 57(1): repeal and survival.
#guard applicableOn .art5_3 ⟨2028, 8, 31⟩ && !applicableOn .art5_3 ⟨2028, 9, 1⟩
#guard applicableOn .art7_2_b ⟨2030, 12, 31⟩ && !applicableOn .art7_2_b ⟨2031, 1, 1⟩
#guard !applicableOn .art7_2_a ⟨2028, 9, 1⟩
#guard applicableOn .art5_4_second ⟨2029, 8, 31⟩ && !applicableOn .art5_4_first ⟨2029, 8, 31⟩
#guard applicableOn .art9_1a_second ⟨2031, 8, 31⟩ && !applicableOn .art9_1a_first ⟨2029, 9, 1⟩
#guard applicableOn .annexII ⟨2032, 8, 31⟩ && !applicableOn .annexII ⟨2032, 9, 1⟩

end EuLaw.Environment.EndOfLifeVehicles
