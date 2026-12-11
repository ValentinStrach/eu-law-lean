import EuLawLean.Transport.PortStateControl

/-!
# Directive 2009/16/EC: concrete cases

Ships, flags, dates and figures are invented illustrations; the Paris MoU lists are inputs.
-/

namespace EuLaw.Transport.PortStateControlTests

open EuLaw.Time EuLaw.Transport.PortStateControl

/-! ## Art. 3: scope -/

-- Art. 3(1): a Liberian-flagged container ship calling at Antwerp.
def containerShip : Vessel := {}
#guard containerShip.scope == .covered
-- Art. 2(5): a ship flying the flag of the port State is not a ship for this Directive.
#guard ({ flagOfPortState := true } : Vessel).scope == .notAShip
-- Art. 3(4): a 20 metre trawler is excluded; a 40 metre trawler falls under Art. 3(4a).
#guard ({ kind := .fishing, lengthMetres := 20 } : Vessel).scope == .excluded
#guard ({ kind := .fishing, lengthMetres := 40 } : Vessel).scope == .fishingOptional
-- Art. 3(4): a frigate is excluded.
#guard ({ kind := .warship } : Vessel).scope == .excluded
-- C-14/21 point 1: a cargo ship used by an NGO for search and rescue remains covered.
def rescueShip : Vessel := { commercialUse := false }
#guard rescueShip.scope == .covered
-- Art. 3(3): non-party flag for MLC 2006, more detailed inspection.
#guard art3_3MoreDetailed .mlc2006 false true true
-- Art. 3(3): non-party flag for CLC 92, party certificate carried, inspector waives.
#guard !art3_3MoreDetailed .clc92 false true true
-- Art. 3(3): same, but the inspector does not waive.
#guard art3_3MoreDetailed .clc92 false true false

/-! ## Annex II: risk profiles -/

-- A 20-year-old bulk carrier, low performance flag, very low performance company: 6 points.
def oldBulker : RiskData :=
  { type := .bulkCarrier, ageYears := 20, flag := .low, company := .veryLow }
#guard oldBulker.points == 6
#guard oldBulker.profile == .high
-- The same ship under a medium list flag: 4 points, standard risk.
def oldBulkerMedium : RiskData := { oldBulker with flag := .medium }
#guard oldBulkerMedium.points == 4
#guard oldBulkerMedium.profile == .standard
-- Add two detentions and 8 deficiencies in one inspection: 6 points, high risk.
def oldBulkerMediumDetained : RiskData :=
  { oldBulkerMedium with detentions36 := 2, maxDeficiencies36 := 8 }
#guard oldBulkerMediumDetained.points == 6
#guard oldBulkerMediumDetained.profile == .high
-- A 5-year-old general cargo ship with the best record: low risk.
def modernCargo : RiskData := {}
#guard modernCargo.profile == .low
-- Low risk requires at least one inspection in the previous 36 months.
#guard ({ inspections36 := 0 } : RiskData).profile == .standard
-- Low risk requires all instruments ratified.
#guard ({ allInstrumentsRatified := false } : RiskData).profile == .standard
-- An old chemical tanker with an otherwise perfect record is still low risk (2 points).
def oldChemicalTanker : RiskData := { type := .chemicalTanker, ageYears := 25 }
#guard oldChemicalTanker.points == 2
#guard oldChemicalTanker.profile == .low
-- The maximum score is 10.
def worstShip : RiskData :=
  { type := .oilTanker, ageYears := 30, flag := .low, roPerformance := .veryLow,
    company := .low, maxDeficiencies36 := 12, detentions36 := 3, maxEnvDeficiencies36 := 4 }
#guard worstShip.points == 10

/-! ## Annex I, Part II.1: inspection windows -/

-- Last inspection on 15 March 2026.
def lastMarch : Date := ⟨2026, 3, 15⟩
#guard windowOpens lastMarch .high == ⟨2026, 8, 15⟩
#guard windowCloses lastMarch .high == ⟨2026, 9, 15⟩
#guard windowOpens lastMarch .standard == ⟨2027, 1, 15⟩
#guard windowCloses lastMarch .standard == ⟨2027, 3, 15⟩
#guard windowOpens lastMarch .low == ⟨2028, 3, 15⟩
#guard windowCloses lastMarch .low == ⟨2029, 3, 15⟩
-- Month-end clamping: last inspection on 31 August 2026, high risk due on 28 February 2027.
#guard windowCloses ⟨2026, 8, 31⟩ .high == ⟨2027, 2, 28⟩
-- Periodic priority on three dates for a high risk ship.
#guard periodicPriority .high (some lastMarch) ⟨2026, 7, 1⟩ == .none
#guard periodicPriority .high (some lastMarch) ⟨2026, 8, 15⟩ == .II
#guard periodicPriority .high (some lastMarch) ⟨2026, 9, 15⟩ == .I
-- A standard risk ship is not yet eligible when a high risk ship is overdue.
#guard periodicPriority .standard (some lastMarch) ⟨2026, 9, 15⟩ == .none
-- A ship never inspected in the region is Priority I.
#guard periodicPriority .low none ⟨2026, 9, 15⟩ == .I

/-! ## Art. 12 and Annex I, Part II.3: selection and type -/

-- The old bulker, high risk, last inspected 15 March 2026, calling on 1 October 2026.
def bulkerStatus : ShipStatus := { risk := oldBulker, lastInspection := some lastMarch }
#guard bulkerStatus.priority ⟨2026, 10, 1⟩ == .I
#guard bulkerStatus.kind ⟨2026, 10, 1⟩ == some .expanded
-- The same ship on 20 August 2026: Priority II, expanded if selected (Annex I, Part II.3B(a)).
#guard bulkerStatus.priority ⟨2026, 8, 20⟩ == .II
#guard bulkerStatus.kind ⟨2026, 8, 20⟩ == some .expanded
-- A standard risk general cargo ship, 15 years old, overdue: initial or more detailed.
def cargoStandard : ShipStatus :=
  { risk := { ageYears := 15, inspections36 := 0 }, lastInspection := some ⟨2025, 6, 1⟩ }
#guard cargoStandard.profile == .standard
#guard cargoStandard.priority ⟨2026, 7, 1⟩ == .I
#guard cargoStandard.kind ⟨2026, 7, 1⟩ == some .initialOrMoreDetailed
-- The same ship after a collision on its way to port: more detailed inspection (3A(c)).
def cargoCollision : ShipStatus := { cargoStandard with overriding := [.collisionOrGrounding] }
#guard cargoCollision.priority ⟨2025, 7, 1⟩ == .I
#guard cargoCollision.kind ⟨2025, 7, 1⟩ == some .moreDetailed
-- First inspection after a ban is lifted: expanded inspection (3A(c), third indent).
def cargoAfterBan : ShipStatus := { cargoStandard with overriding := [.previouslyBanned] }
#guard cargoAfterBan.kind ⟨2025, 7, 1⟩ == some .expanded
#guard cargoAfterBan.expandedEligible
-- A complaint (unexpected factor) on a ship not otherwise due: Priority II, more detailed.
def cargoComplaint : ShipStatus := { cargoStandard with unexpected := [.complaint] }
#guard cargoComplaint.priority ⟨2025, 7, 1⟩ == .II
#guard cargoComplaint.kind ⟨2025, 7, 1⟩ == some .moreDetailed
-- The high risk bulker with a complaint and not yet eligible: more detailed or expanded.
def bulkerComplaint : ShipStatus := { bulkerStatus with unexpected := [.complaint] }
#guard bulkerComplaint.priority ⟨2026, 5, 1⟩ == .II
#guard bulkerComplaint.kind ⟨2026, 5, 1⟩ == some .moreDetailedOrExpanded
-- A low risk old chemical tanker past 24 months: Priority II, expanded (3B(a), third indent).
def tankerLow : ShipStatus := { risk := oldChemicalTanker, lastInspection := some ⟨2024, 1, 10⟩ }
#guard tankerLow.priority ⟨2026, 3, 1⟩ == .II
#guard tankerLow.kind ⟨2026, 3, 1⟩ == some .expanded

/-! ## Art. 14a and Annex XVII: ro-ro passenger ships on a regular service -/

-- A ferry on a regular service, last Annex XVII inspection on 1 February 2026.
def ferry : ShipStatus :=
  { risk := { type := .passenger, ageYears := 18 }, lastInspection := some ⟨2026, 2, 1⟩,
    roroRegularService := true }
#guard roroWindowOpens ⟨2026, 2, 1⟩ == ⟨2026, 6, 1⟩
#guard roroWindowCloses ⟨2026, 2, 1⟩ == ⟨2026, 10, 1⟩
#guard ferry.priority ⟨2026, 9, 1⟩ == .none
#guard ferry.priority ⟨2026, 10, 2⟩ == .I
-- Art. 14a(4): Art. 14 does not apply, although the ship is an old passenger ship.
#guard !ferry.expandedEligible
#guard ferry.art14Categories

/-! ## Arts. 5 to 7: the annual commitment -/

-- A Member State with 4 000 of the 80 000 individual ships of the region, which must carry out
-- 18 000 inspections in total: share 900.
def portState : Commitment :=
  { totalRegion := 18000, shipsMS := 4000, shipsRegion := 80000, pICalls := 700,
    pIICalls := 1500, pIInspected := 650, pIIInspected := 300 }
#guard portState.missed == 50
#guard portState.art6_1
#guard portState.art5_2b
#guard portState.complies
-- 80 missed Priority I ships out of 700 is more than 10 %: Art. 6(1) fails.
def portStateMissing : Commitment := { portState with pIInspected := 620, pIIInspected := 400 }
#guard !portStateMissing.art6_1
#guard !portStateMissing.complies
-- Art. 8(2): 20 of them were night-time calls recorded in the database: 60 missed, compliant.
def portStateExcused : Commitment := { portStateMissing with excused := 20 }
#guard portStateExcused.art6_1
#guard portStateExcused.complies
-- Art. 7(1): Priority I calls (1 000) exceed the share (900); 30 % missed, share met.
def busyPort : Commitment :=
  { portState with pICalls := 1000, pIInspected := 700, pIIInspected := 250 }
#guard !busyPort.art6_1
#guard busyPort.art7_1
#guard busyPort.complies
-- Art. 7(2): a small port State with 120 Priority I and II calls against a share of 100,
-- 80 of them inspected (two thirds).
def smallPort : Commitment :=
  { totalRegion := 18000, shipsMS := 400, shipsRegion := 72000, pICalls := 60, pIICalls := 60,
    pIInspected := 45, pIIInspected := 35 }
#guard !smallPort.art6_1
#guard smallPort.art7_2
#guard smallPort.complies
-- Art. 5(2a): 1 100 inspections against a share of 900 exceed it by 20 % or more.
#guard ({ portState with pIIInspected := 450 } : Commitment).exceedsBy20
#guard !portState.exceedsBy20
-- Art. 8(1): postponement to a call 12 days after departure, not 20 days.
#guard postponementAllowed ⟨2026, 4, 1⟩ ⟨2026, 4, 13⟩
#guard !postponementAllowed ⟨2026, 4, 1⟩ ⟨2026, 4, 21⟩

/-! ## Art. 19: detention -/

-- Art. 19(2): defective lifeboats, clearly hazardous.
#guard measure { clearlyHazardous := true } false == .detentionOrStoppage
-- Art. 19(2a): wages unpaid for months, a serious breach of MLC 2006.
#guard measure { mlcSerious := true } true == .detentionOrStoppage
-- Art. 19(4): compulsory voyage data recorder not functioning.
#guard measure { vdrCompulsory := true, vdrFunctioning := false } false == .detention
#guard vdrRectificationDeadline ⟨2026, 11, 20⟩ == ⟨2026, 12, 20⟩
-- Art. 19(1): minor deficiencies, rectification only.
#guard measure {} false == .rectification
-- C-14/21 point 4: requiring search-and-rescue certificates is not permissible.
#guard !LiftingCondition.certificatesForActualActivity.permissible
#guard (LiftingCondition.correctiveMeasures true).permissible
-- Art. 20(4)(b): decision at hour 100, publication rectified by hour 124.
#guard publicationRectifiedBy 100 == 124

/-! ## Art. 16: refusal of access -/

-- Three detentions: Rotterdam on 10 February 2025, Gdansk on 5 September 2025 and Piraeus on
-- 20 January 2027.
def threeDetentions : List Detention :=
  [⟨⟨2025, 2, 10⟩, true⟩, ⟨⟨2025, 9, 5⟩, true⟩, ⟨⟨2027, 1, 20⟩, true⟩]
#guard countWithin 24 ⟨2027, 1, 20⟩ threeDetentions == 3
#guard countWithin 36 ⟨2027, 1, 20⟩ threeDetentions == 3
#guard art16_1 .high threeDetentions ⟨2027, 1, 20⟩
-- If the third detention is on 20 March 2027, the first one falls out of the 24 months:
-- a medium list flag escapes, a low list flag does not.
def laterThird : List Detention :=
  [⟨⟨2025, 2, 10⟩, true⟩, ⟨⟨2025, 9, 5⟩, true⟩, ⟨⟨2027, 3, 20⟩, true⟩]
#guard countWithin 24 ⟨2027, 3, 20⟩ laterThird == 2
#guard !art16_1 .medium laterThird ⟨2027, 3, 20⟩
#guard art16_1 .low laterThird ⟨2027, 3, 20⟩
-- Exactly two detentions are not "more than twice".
#guard !art16_1 .low (laterThird.take 2) ⟨2027, 3, 20⟩
-- Art. 21(6): force majeure access.
#guard !art16_1 .low laterThird ⟨2027, 3, 20⟩ true
-- Art. 16(2): first order issued on 25 March 2027, earliest lifting 25 June 2027;
-- with an Art. 21(4) measure (Art. 16(4b)), 15 months.
#guard banMonths 1 == some 3
#guard earliestLifting ⟨2027, 3, 25⟩ 3 == ⟨2027, 6, 25⟩
#guard extendedMonths true 3 == 15
#guard earliestLifting ⟨2027, 3, 25⟩ (extendedMonths true 3) == ⟨2028, 6, 25⟩
-- Annex VIII, point 6: a request on 20 May 2027 is timely, one on 1 June 2027 is not.
#guard liftingRequestTimely ⟨2027, 5, 20⟩ ⟨2027, 6, 25⟩
#guard !liftingRequestTimely ⟨2027, 6, 1⟩ ⟨2027, 6, 25⟩
-- Art. 16(3): third order; high list flag, EU recognised organisation, high performance company.
#guard thirdBanOutcome (thirdBanLiftable .high true .high true) == .months 24
-- The same ship managed by a medium performance company: permanent.
#guard thirdBanOutcome (thirdBanLiftable .high true .medium true) == .permanent
-- A flag on no list meets point (a).
#guard thirdBanLiftable .unlisted true .high true
-- Art. 16(4): detention in the Union after a third order, low list flag: permanent.
#guard afterThirdBan .low true true true == .permanent
-- Art. 16(4a): high list flag, no EU recognised organisation: permanent.
#guard afterThirdBan .high true false true == .permanent
-- A detention outside the Union after a third order: no rule in Art. 16(4).
#guard afterThirdBan .low false true true == .noRule

/-! ## Dates -/

#guard entryIntoForceDate == ⟨2009, 6, 17⟩
#guard reviewDeadline == ⟨2032, 7, 6⟩

end EuLaw.Transport.PortStateControlTests
