import EuLawLean.Transport.Tractors

/-!
# Regulation (EU) No 167/2013: concrete cases

Tractors, trailers and dates are realistic illustrations; masses in kg, lengths in mm, speeds in
km/h. The 2026 holiday list is invented for the tests.
-/

namespace EuLaw.Transport.TractorsTests

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Transport.Tractors

/-! ## Dates and scope (Arts. 1, 2, 3, 73, 78) -/

-- Art. 78(2): before 22 March 2013 a compliant vehicle could still be refused; afterwards not.
#guard mayRefuseCompliant ⟨2013, 3, 21⟩ true
#guard !mayRefuseCompliant ⟨2013, 3, 22⟩ true
#guard mayRefuseCompliant ⟨2014, 6, 1⟩ false
-- Art. 73: an approval of 2015 is preserved; a Directive 2003/37 type registered in 2018 is not.
#guard legacyApprovalPreserved ⟨2015, 11, 30⟩
#guard !legacyApprovalPreserved ⟨2016, 1, 1⟩
#guard legacyMayRegister .approvedUnder2003_37 true ⟨2017, 12, 31⟩
#guard !legacyMayRegister .approvedUnder2003_37 true ⟨2018, 1, 2⟩
-- Art. 73(3) second sentence: a type not subject to Directive 2003/37 may be registered, not placed.
#guard legacyMayRegister .notSubjectTo2003_37 false ⟨2017, 6, 1⟩
#guard !legacyMayRegister .notSubjectTo2003_37 true ⟨2017, 6, 1⟩
#guard !legacyMayRegister .other false ⟨2017, 6, 1⟩
-- Art. 73(2): extensions of a 2014 approval continue but do not serve for a whole-vehicle approval.
#guard legacyExtensionAvailable ⟨2014, 5, 1⟩ && !usableForWholeVehicleApproval true
-- Art. 71(5): two months, four if extended.
#guard objectionMonths false == 2 && objectionMonths true == 4
-- Art. 1(1): individual approvals are outside the Regulation.
#guard !governedByRegulation .individual && governedByRegulation .nationalSmallSeries

-- Art. 3(8): a two-axle tractor capable of 40 km/h; a single-axle walking tractor is not one.
#guard isTractor true true 2 40
#guard !isTractor true true 1 20
#guard !isTractor true true 2 5
-- Art. 3(9), (10): a tipping trailer 18 000 kg laden, 5 000 kg unladen (ratio 3,6) is a trailer;
-- a slurry tanker 14 000 / 5 000 (2,8) is interchangeable towed equipment; 15 000 / 5 000 is a trailer.
#guard towedKind 18000 5000 == .trailer
#guard towedKind 14000 5000 == .towedEquipment
#guard towedKind 15000 5000 == .trailer
-- Art. 2(2): a mounted plough fully raised in transport is excluded; a trailed harrow is not.
#guard equipmentExcluded true true
#guard !equipmentExcluded false true
#guard equipmentExcluded false false
-- Art. 3(37), (40): a used tractor imported from a third country is new; one registered in Italy is not.
#guard isNewVehicle false false true
#guard !isNewVehicle true true false

/-! ## Categories (Art. 4) -/

/-- Art. 4(1), (2): a standard 4 000 kg tractor, track 1 500 mm, 50 km/h: T1b. -/
def standard : Tractor := { designSpeedKmh := 50 }
#guard standard.category == some (.T .one .b)
/-- Art. 4(3): a vineyard tractor, track 1 000 mm, 2 500 kg, ground clearance 350 mm, 40 km/h:
    T2a. -/
def vineyard : Tractor := { trackWidthMm := 1000, unladenMassKg := 2500, groundClearanceMm := 350 }
#guard vineyard.category == some (.T .two .a)
/-- Art. 4(4): a compact tractor of 550 kg: T3a. -/
def compact : Tractor := { unladenMassKg := 550, designSpeedKmh := 25 }
#guard compact.category == some (.T .three .a)
/-- Art. 4(9): a crawler tractor meeting the T1 criteria: C1a. -/
def crawler : Tractor := { tracked := true, designSpeedKmh := 12 }
#guard crawler.category == some (.C .one .a)
/-- Art. 4(6): a high-clearance vine straddler, ground clearance 1 400 mm: T4.1a. -/
def straddler : Tractor :=
  { special := some .highClearance, groundClearanceMm := 1400, designSpeedKmh := 25 }
#guard straddler.category == some (.T .fourOne .a)
-- A straddler with only 900 mm clearance fits no T4 sub-category.
#guard ({ straddler with groundClearanceMm := 900 } : Tractor).category == none
/-- Art. 4(8): a low-clearance tractor: four-wheel drive, frame, one power take-off, 6 000 kg
    permissible, 3 000 kg unladen (ratio 2,0), centre of gravity 700 mm. -/
def lowClear : Tractor :=
  { special := some .lowClearance, supportingFrame := true, permissibleMassKg := 6000,
    maxUnladenMassKg := 3000, cogHeightMm := 700 }
#guard lowClear.category == some (.T .fourThree .a)
-- Same with a ratio of 2,5 (7 500 / 3 000): not T4.3.
#guard ({ lowClear with permissibleMassKg := 7500 } : Tractor).category == none
-- Art. 4(2) to (4): the gap tractor (1 000 mm, 2 000 kg, 700 mm) is unclassified.
#guard gapTractor.category == none
-- Art. 4(1): 40 km/h is 'a', 41 km/h is 'b'.
#guard speedIndex 40 == .a && speedIndex 41 == .b

/-- Art. 4(3): a T2 with centre of gravity 950 mm on an average track 1 000 mm (0,95). -/
def tallVineyard : Tractor := { vineyard with cogHeightMm := 950, avgMinTrackMm := 1000 }
-- Art. 4(3): it is restricted to 30 km/h.
#guard tallVineyard.speedRestricted
#guard !tallVineyard.speedOk
#guard ({ tallVineyard with designSpeedKmh := 30 } : Tractor).speedOk
-- With CoG 900 mm (exactly 0,90) the restriction does not apply.
#guard !({ tallVineyard with cogHeightMm := 900 } : Tractor).speedRestricted

-- Art. 4(11) to (14): boundaries of R1 to R4.
#guard trailerClass 1500 == .R1 && trailerClass 1501 == .R2
#guard trailerClass 3500 == .R2 && trailerClass 3501 == .R3
#guard trailerClass 21000 == .R3 && trailerClass 21001 == .R4
-- Art. 4(16), (17): S1 up to 3 500 kg.
#guard towedClass 3500 == .S1 && towedClass 3501 == .S2
-- A 24 t tipping trailer for 60 km/h (laden 24 000, unladen 6 000): R4b.
#guard towedCategory 24000 6000 24000 60 == .R .R4 .b
-- A 9 t sprayer (laden 9 000, unladen 4 000): S2a.
#guard towedCategory 9000 4000 9000 40 == .S .S2 .a

-- Art. 2(3): optional for R, S, C, T4.1, T4.2; mandatory for T1 and T4.3.
#guard approvalOptional (.R .R3 .a) && approvalOptional (.S .S1 .a) && approvalOptional (.C .one .a)
#guard approvalOptional (.T .fourTwo .a)
#guard !approvalOptional (.T .one .b) && !approvalOptional (.T .fourThree .a)

/-! ## Operators and substantive requirements (Arts. 8 to 19) -/

-- Art. 8(4): a manufacturer established in Japan appoints a representative.
#guard representativeRequired false && !representativeRequired true
-- Art. 9(3), 12(3): retention for a vehicle placed on 1 March 2020 until 1 March 2030; component 2025.
#guard retentionEnd true ⟨2020, 3, 1⟩ == ⟨2030, 3, 1⟩
#guard retentionEnd false ⟨2020, 3, 1⟩ == ⟨2025, 3, 1⟩
-- Art. 15: a distributor selling under its own brand is treated as manufacturer.
#guard treatedAsManufacturer true false && !treatedAsManufacturer false false
-- Art. 16: identification until five years after the supply.
#guard identificationEnd ⟨2021, 5, 10⟩ == ⟨2026, 5, 10⟩
-- Art. 17(5): a 60 km/h tractor needs brake equivalence; a 40 km/h one does not.
#guard brakeEquivalenceRequired 60 && !brakeEquivalenceRequired 40
#guard contactPressureOk 800 && !contactPressureOk 801
-- Art. 19(4): 89 dB(A) for 4 000 kg, 85 dB(A) for 1 500 kg.
#guard soundLimitDbA 4000 == 89 && soundLimitDbA 1500 == 85
-- Art. 19(3): a 100 kW Stage III B engine in a T2 is a transition engine; in a T1 it is not.
#guard transitionEngine (.T .two .a) 100 true
#guard !transitionEngine (.T .one .a) 100 true
#guard transitionEngine (.C .two .a) 56 true && !transitionEngine (.C .two .a) 131 true

/-! ## Procedures and conduct (Arts. 20 to 28) -/

-- Art. 20(1): a whole vehicle may use multi-stage; a component only single-step.
#guard procedureAvailable .wholeVehicle .multiStage
#guard procedureAvailable .component .singleStep && !procedureAvailable .component .mixed
-- Art. 21(2): a second application for the same type is inadmissible.
#guard applicationAdmissible 0 && !applicationAdmissible 1
/-- Art. 22(2)(c): an information folder without the procedure indicated. -/
def noProcedure : InformationFolder := { procedureIndicated := false }
-- Art. 22(2): incomplete for a vehicle, complete for a component.
#guard !noProcedure.complete true && noProcedure.complete false
-- Art. 23: step-by-step with 30 of 30 certificates; mixed with 0 certificates fails.
#guard certificatesFit .stepByStep 30 30 && !certificatesFit .stepByStep 30 29
#guard !certificatesFit .mixed 30 0 && certificatesFit .mixed 30 12
-- Art. 24(1), (3): grant only after conformity of production and without serious risk refusal.
#guard mayGrant true true false && !mayGrant true true true
-- Art. 24(5): certificate issued Friday 2 October 2026; copy due Monday 2 November 2026.
#guard copyDeadline [] ⟨2026, 10, 2⟩ == (⟨2026, 11, 2⟩ : Date).toDays
-- Art. 24(10): validity ended 31 December 2027; package kept until 31 December 2037.
#guard packageRetentionEnd ⟨2027, 12, 31⟩ == ⟨2037, 12, 31⟩
-- Art. 26(3): a lamp covered by the lighting system approval needs no separate approval.
#guard !additionalComponentApproval true false && additionalComponentApproval true true
-- Art. 28(5): inadequate arrangements that cannot be corrected lead to withdrawal.
#guard copOutcome false false == .withdrawal && copOutcome false true == .measures

/-! ## Amendments, validity, certificate (Arts. 29 to 34) -/

-- Art. 30: a new tyre size without tests is a revision; with brake tests, an extension.
#guard amendmentKind {} == .revision
#guard amendmentKind { testsRequired := true } == .extension
-- Art. 30(4): new requirements irrelevant to the type require no extension.
#guard amendmentKind { newRequirements := true, technicallyIrrelevant := true } == .revision
#guard amendmentKind { particularsChanged := false, newRequirements := true } == .noAmendment
#guard extensionNumber 3 == 4
-- Art. 32: an approval with no ground of invalidity stays valid.
#guard approvalValid none && !approvalValid (some .discontinued)
-- Art. 33(1): free certificate; duplicate requested 9 years after production at cost.
#guard cocFeeLawful 0 && !cocFeeLawful 2500
#guard duplicateDue ⟨2017, 4, 3⟩ ⟨2026, 4, 3⟩ 4000 4000
#guard !duplicateDue ⟨2015, 4, 3⟩ ⟨2026, 4, 3⟩ 4000 4000
#guard !duplicateDue ⟨2017, 4, 3⟩ ⟨2026, 4, 3⟩ 6000 4000
#guard minimalMarkingOk true true && !minimalMarkingOk true false

/-! ## New technologies and small series (Arts. 35 to 37) -/

#guard ({} : NewTechApplication).grantable
#guard !({ testsProve := false } : NewTechApplication).grantable
-- Art. 35(4), (5): a provisional approval of France is valid in Belgium only if accepted in writing.
#guard provisionalValidIn "FR" "FR" false
#guard !provisionalValidIn "FR" "BE" false && provisionalValidIn "FR" "BE" true
-- Art. 35(7): refusal on 15 January 2026, revocation on 15 July 2026.
#guard revocationDate ⟨2026, 1, 15⟩ == ⟨2026, 7, 15⟩
-- Annex II: 150 T1 tractors of a type in one year fit; 151 do not; 50 crawlers fit.
#guard withinSmallSeries (.T .one .a) 150 && !withinSmallSeries (.T .one .a) 151
#guard withinSmallSeries (.C .one .a) 50 && !withinSmallSeries (.C .one .a) 51
-- Annex II: no small series for trailers.
#guard !withinSmallSeries (.R .R2 .a) 1
-- Art. 33(8): sequential number 0 and 151 are not valid for T.
#guard sequentialNumberOk (.T .two .a) 1 && !sequentialNumberOk (.T .two .a) 0
#guard !sequentialNumberOk (.T .two .a) 151
-- Art. 37(7): request received 1 June 2026; decision by 1 September 2026 (a Tuesday).
#guard acceptanceDeadline [] ⟨2026, 6, 1⟩ == (⟨2026, 9, 1⟩ : Date).toDays
#guard mustAccept false && !mustAccept true

/-! ## Making available and end-of-series (Arts. 38 to 40) -/

#guard ({} : MarketCase).permitted
#guard !({ validCoc := false } : MarketCase).permitted
#guard ({ validCoc := false, exemptUser := true } : MarketCase).permitted
#guard ({ validCoc := false, smallSeries := true } : MarketCase).permitted
#guard registrationMayBeRefused .incomplete && !registrationMayBeRefused .complete

/-- Art. 39(1): a complete tractor in stock, approval invalid under Art. 32(2)(a). -/
def stock : EosVehicle := {}
-- Art. 39(2): registered on 1 December 2026 (23 months) it is eligible, on 2 January 2027 not.
#guard eosEligible stock ⟨2025, 1, 1⟩ ⟨2026, 12, 1⟩
#guard !eosEligible stock ⟨2025, 1, 1⟩ ⟨2027, 1, 2⟩
-- A completed tractor registered on 1 June 2027 (29 months) is eligible.
#guard eosEligible { stock with completion := .completed } ⟨2025, 1, 1⟩ ⟨2027, 6, 1⟩
-- Art. 39(7): voluntary discontinuation does not qualify.
#guard !eosEligible { stock with ground := .discontinued } ⟨2025, 1, 1⟩ ⟨2025, 6, 1⟩
-- Art. 39(1): a vehicle already registered before invalidity does not qualify.
#guard !eosEligible { stock with registeredBeforeInvalidity := true } ⟨2025, 1, 1⟩ ⟨2025, 6, 1⟩
-- Art. 39(4): 1 200 registrations in two years give 120; 90 registrations give 20.
#guard eosQuota 1200 == 120 && eosQuota 90 == 20
-- Art. 40: compliant and marked components may be sold.
#guard componentPermitted true false false false && !componentPermitted false false false false

/-! ## Safeguard, parts, technical services, penalties (Arts. 41 to 72) -/

-- Art. 41(7): information received 10 March 2026; objection on 9 April 2026 is in time,
-- on 13 April 2026 it is late.
#guard triggersUnionProcedure [] ⟨2026, 3, 10⟩ ⟨2026, 4, 9⟩
#guard !triggersUnionProcedure [] ⟨2026, 3, 10⟩ ⟨2026, 4, 13⟩
-- Art. 41(4): corrective period of two months from 1 March 2026 has lapsed on 5 May 2026.
#guard nationalMeasuresDue [] ⟨2026, 3, 1⟩ 2 ⟨2026, 5, 5⟩ false
#guard !nationalMeasuresDue [] ⟨2026, 3, 1⟩ 2 ⟨2026, 5, 5⟩ true
#guard allStatesWithdraw .justified && !allStatesWithdraw .unjustified
-- Art. 44(3): request of 15 April 2026, action by 15 July 2026.
#guard conformityActionDeadline [] ⟨2026, 4, 15⟩ == (⟨2026, 7, 15⟩ : Date).toDays
-- Art. 45: an aftermarket brake valve posing a serious risk needs authorisation; the original does not.
#guard !partPermitted true false false false && partPermitted true false false true
#guard partPermitted true true false false
#guard partApplicationAdmissible 0 && !partApplicationAdmissible 2
#guard alternativeAccepted false true
-- Art. 53: small series exempt from repair information; proof within six months.
#guard !rmiRequired true && rmiRequired false
#guard rmiProofDeadline ⟨2026, 2, 10⟩ == ⟨2026, 8, 10⟩
-- Art. 60: an in-house service only for category A.
#guard inHouseDesignable .A true && !inHouseDesignable .B true && !inHouseDesignable .A false
#guard assessmentReviewDue ⟨2024, 9, 1⟩ == ⟨2027, 9, 1⟩
#guard infringements.length == 6
#guard decisionFormOk true true && !decisionFormOk true false

end EuLaw.Transport.TractorsTests
