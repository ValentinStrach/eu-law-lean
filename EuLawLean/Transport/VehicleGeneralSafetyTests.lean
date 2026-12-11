import EuLawLean.Transport.VehicleGeneralSafety

/-!
# Regulation (EU) 2019/2144: concrete cases

Vehicles and dates are realistic illustrations; masses in kg, heights in mm. The publication
dates of Delegated Regulations 2021/1958 (17 November 2021) and 2024/2220 (2 October 2024) are
those recorded in the consolidated text.
-/

namespace EuLaw.Transport.VehicleGeneralSafetyTests

open EuLaw.Time
open EuLaw.Transport.VehicleGeneralSafety

/-! ## Annex II: shape of the table -/

-- Annex II: 102 rows (E5 has two sub-rows), twelve cells each.
#guard Item.all.length == 102
#guard Item.all.all (fun i => i.row.length == 12)
#guard (Section.items .A).length == 27 && (Section.items .B).length == 13
#guard (Section.items .C).length == 16 && (Section.items .D).length == 18
#guard (Section.items .E).length == 12 && (Section.items .F).length == 16
-- Art. 4(5): each row sits in the section of its letter.
#guard Item.A20.section == .A && Item.B9.section == .B && Item.C3.section == .C
#guard Item.D8.section == .D && Item.E5b.section == .E && Item.F16.section == .F
-- Annex II: every dated cell uses a footnote that the table defines.
/-- Annex II: the footnote numbers used in the vehicle, STU and component columns. -/
def cellNotes : List Nat := Item.all.flatMap (fun i => i.row.filterMap Cell.note?)

#guard cellNotes.all (fun n => [1, 2, 3, 4, 5, 6, 12, 18].contains n)

/-! ## Annex II: asymmetric cells, pinned -/

-- Row A1: interior fittings, M1 only.
#guard cell .A1 (.vehicle .M1) == .dated .A none && cell .A1 (.vehicle .N1) == .blank
-- Row A3: bus seats, M2 and M3, plus the component column.
#guard cell .A3 (.vehicle .M2) == .dated .A none && cell .A3 .component == .dated .A none
#guard cell .A3 (.vehicle .M1) == .blank && cell .A3 .stu == .blank
-- Row A13: lateral protection, N2, N3, O3, O4.
#guard cell .A13 (.vehicle .O3) == .dated .A none && cell .A13 (.vehicle .O2) == .blank
-- Row B8: forward vision, M1 under note A, N1 under note C.
#guard cell .B8 (.vehicle .M1) == .dated .A none && cell .B8 (.vehicle .N1) == .dated .C none
-- Row B2: enlarged head impact zone, note C with footnote 18.
#guard cell .B2 (.vehicle .N1) == .dated .C (some 18)
-- Row C13: light-duty tyre pressure monitoring, M1 note A, N1 note B.
#guard cell .C13 (.vehicle .M1) == .dated .A none && cell .C13 (.vehicle .N1) == .dated .B none
-- Row C14: heavy-duty tyre pressure monitoring, also on O3 and O4 trailers.
#guard cell .C14 (.vehicle .O4) == .dated .B none && cell .C14 (.vehicle .O2) == .blank
-- Row F10: spray suppression, N1 to O4 and the STU column.
#guard cell .F10 (.vehicle .N1) == .dated .A none && cell .F10 .stu == .dated .A none
#guard cell .F10 (.vehicle .M3) == .blank
-- Row F16: flammability in buses, M3 and component only.
#guard cell .F16 (.vehicle .M3) == .dated .A none && cell .F16 (.vehicle .M2) == .blank
-- Row C10: tyres, X for every category, note A for the component.
#guard cell .C10 (.vehicle .N3) == .x && cell .C10 .component == .dated .A none
-- Rows E10 and E11: IF.
#guard cell .E10 (.vehicle .M1) == .ifFitted && cell .E11 (.vehicle .O1) == .blank
-- Row E5: light-duty sub-row note B, heavy-duty sub-row note D.
#guard cell .E5a (.vehicle .N1) == .dated .B none && cell .E5a (.vehicle .N3) == .blank
#guard cell .E5b (.vehicle .N3) == .dated .D none && cell .E5b .stu == .dated .D none
-- Regulatory acts column.
#guard Item.D8.regulatoryActs == "Commission Delegated Regulation (EU) 2021/1958 (9)"
#guard Item.B9.regulatoryActs == "UN Regulation No 167" && Item.E8.regulatoryActs == ""

/-! ## Annex II notes -/

#guard Code.B.newTypesDate == ⟨2022, 7, 6⟩ && Code.B.registrationDate == ⟨2024, 7, 7⟩
#guard Code.C.newTypesDate == ⟨2024, 7, 7⟩ && Code.C.registrationDate == ⟨2026, 7, 7⟩
#guard Code.D.newTypesDate == ⟨2026, 1, 7⟩ && Code.D.registrationDate == ⟨2029, 1, 7⟩
-- Note A states no type-approval date; the model uses 6 July 2022.
#guard Code.A.typeApprovalDateStated == none && Code.A.newTypesDate == ⟨2022, 7, 6⟩

/-! ## Arts. 2, 6, 7 and 16: a family car -/

-- Art. 2: a passenger car is in scope; a two-wheeled motorcycle is not.
#guard inScope {}
#guard !inScope { wheels := 2, seatsExDriver := 1, maxMassKg := 250 }

/-- Art. 6(1)(a), Art. 16: a 1 500 kg family car (M1). -/
def familyCar : Vehicle := { category := .M1, maxMassKg := 1500 }

-- Art. 6(1)(a) with row D8: intelligent speed assistance under note B.
#guard applicableCode familyCar .D8 == some .B
-- Art. 16(a): a new type without it is refused from 6 July 2022, not on 5 July 2022.
#guard refuseNewType familyCar .D8 ⟨2022, 7, 6⟩ false
#guard !refuseNewType familyCar .D8 ⟨2022, 7, 5⟩ false
-- Art. 16(b): a new car without it can be registered on 6 July 2024, not on 7 July 2024.
#guard !prohibitRegistration familyCar .D8 ⟨2024, 7, 6⟩ false
#guard prohibitRegistration familyCar .D8 ⟨2024, 7, 7⟩ false
-- Art. 16(b): a compliant car is never stopped.
#guard !prohibitRegistration familyCar .D8 ⟨2030, 1, 1⟩ true
-- Art. 6(1)(d) with row E3: distraction warning, all new cars from 7 July 2026.
#guard !prohibitRegistration familyCar .E3 ⟨2026, 7, 6⟩ false
#guard prohibitRegistration familyCar .E3 ⟨2026, 7, 7⟩ false
-- Art. 7(2): first-phase braking (C9) binds new cars in 2024, the second phase (B4) in 2026.
#guard prohibitRegistration familyCar .C9 ⟨2024, 7, 7⟩ false
#guard !prohibitRegistration familyCar .B4 ⟨2025, 12, 31⟩ false
#guard prohibitRegistration familyCar .B4 ⟨2026, 7, 7⟩ false
-- Art. 9: rows of buses and trucks do not concern the car.
#guard applicableCode familyCar .B9 == none && applicableCode familyCar .C8 == none
-- Art. 6(1)(g): event data recorder from the first sub-row of E5.
#guard applicableCode familyCar .E5a == some .B && applicableCode familyCar .E5b == none

/-! ## Additional provisions of rows A20, A25, C13 and footnote 6 -/

-- Row A20: a 3 200 kg M1 is under note B; a 3 600 kg M1 and a 2 800 kg N1 are outside.
#guard applicableCode { category := .M1, maxMassKg := 3200 } .A20 == some .B
#guard applicableCode { category := .M1, maxMassKg := 3600 } .A20 == none
#guard applicableCode { category := .N1, maxMassKg := 2800 } .A20 == none
#guard applicableCode { category := .N1, maxMassKg := 2000 } .A20 == some .A
-- Row A25: an off-roader with the R point at 750 mm is under note B.
#guard applicableCode { category := .M1, rPointLowestSeatMm := 750 } .A25 == some .B
#guard applicableCode { category := .M1, rPointLowestSeatMm := 600 } .A25 == some .A
-- Row C13: an M1 motorhome of 3 800 kg is outside light-duty tyre pressure monitoring.
#guard applicableCode { category := .M1, maxMassKg := 3800 } .C13 == none

/-- Annex II, footnote 6: a van (N1) with hydraulic power-assisted steering. -/
def hydraulicVan : Vehicle := { category := .N1, maxMassKg := 3000, hydraulicPowerSteering := true }

-- Footnote 6: emergency lane keeping under note C, and a lane departure warning instead.
#guard applicableCode hydraulicVan .C3 == some .C
#guard applicableCode { category := .N1, maxMassKg := 3000 } .C3 == some .B
#guard ldwsInsteadOfElks hydraulicVan

/-! ## Art. 9 and footnote 4: trucks and buses -/

/-- Art. 9: a two-axle N3 tractor. -/
def tractor : Vehicle := { category := .N3, maxMassKg := 18000 }

-- Art. 9(2) with rows C2 and C8: note A.
#guard applicableCode tractor .C2 == some .A && applicableCode tractor .C8 == some .A
-- Art. 9(5) with row B9: direct vision, new trucks from 7 January 2029.
#guard !prohibitRegistration tractor .B9 ⟨2029, 1, 6⟩ false
#guard prohibitRegistration tractor .B9 ⟨2029, 1, 7⟩ false
-- Art. 9(5): new types from 7 January 2026.
#guard refuseNewType tractor .B9 ⟨2026, 1, 7⟩ false
-- Art. 6(1)(g): heavy-duty event data recorder under note D.
#guard applicableCode tractor .E5b == some .D
-- Footnote 4: a four-axle tipper, an off-road truck and a city bus of Class I are exempted.
#guard applicableCode { category := .N3, axles := 4 } .C2 == none
#guard applicableCode { category := .N3, offRoad := true } .C8 == none
#guard applicableCode { category := .M3, busClass := some .I } .C8 == none
-- Footnote 4: a Class III coach is not exempted.
#guard applicableCode { category := .M3, busClass := some .III } .C8 == some .A
-- Footnote 4: an N2 semi-trailer tractor of 7 500 kg is exempted; one of 9 000 kg is not.
/-- Annex II, footnote 4: an N2 semi-trailer tractor of 7 500 kg. -/
def lightTractor : Vehicle := { category := .N2, semiTrailerTowing := true, maxMassKg := 7500 }

#guard applicableCode lightTractor .C2 == none
#guard applicableCode { lightTractor with maxMassKg := 9000 } .C2 == some .A
-- Art. 9(6): a 70-passenger city bus with standing areas must be accessible.
#guard accessibilityRequired .M3 70 true
#guard !accessibilityRequired .M3 22 true && !accessibilityRequired .N3 70 true
-- Footnote 1: platooning (E8) binds only if fitted.
#guard applicableCode tractor .E8 == none
#guard applicableCode { tractor with fitted := [.E8] } .E8 == some .B

/-! ## Art. 11: automated vehicles -/

/-- Art. 3(21): an automated M1 with a motorway chauffeur. -/
def automatedCar : Vehicle := { category := .M1, automation := .automated }
/-- Art. 3(22): a fully automated N1 delivery shuttle. -/
def shuttle : Vehicle := { category := .N1, automation := .fullyAutomated }

#guard applicableCode automatedCar .E6 == some .B && applicableCode automatedCar .E4 == some .B
#guard applicableCode shuttle .E6 == some .B && applicableCode shuttle .E4 == none
#guard applicableCode familyCar .E6 == none
#guard Art11Point.d.item == none && Art11Point.c.item == some .E4
-- Footnote 21: automated valet parking (E11) only if fitted.
#guard ifFittedRequired { automatedCar with fitted := [.E11] } .E11
#guard !ifFittedRequired automatedCar .E11

/-! ## Trailers and components (Art. 16(c)) -/

/-- Art. 5(1), row C14: an O4 semi-trailer. -/
def semiTrailer : Vehicle := { category := .O4 }

#guard applicableCode semiTrailer .C14 == some .B && applicableCode semiTrailer .D8 == none
-- Art. 16(c): a non-compliant tyre (row C10) cannot be placed on the market from 2022.
#guard prohibitPlacing .C10 .component ⟨2022, 7, 6⟩ false
-- Art. 16(c): an event data recorder STU (E5a) from 7 July 2024.
#guard !prohibitPlacing .E5a .stu ⟨2024, 7, 6⟩ false
#guard prohibitPlacing .E5a .stu ⟨2024, 7, 7⟩ false
-- Row C10: the worn-tyre test follows note C.
#guard wornTyreTestCode == .C

/-! ## Arts. 3, 6 and 8: designs -/

-- Art. 3(14): a 300 g headlamp guard is not a frontal protection system; a bull bar is.
#guard !isFrontalProtectionSystem true 300 true
#guard isFrontalProtectionSystem true 12000 false
-- Art. 3(1): a cyclist is vulnerable; a car occupant is not.
#guard RoadUser.cyclist.vulnerable && !RoadUser.motorVehicleOccupant.vulnerable

/-- Art. 6(2): an ISA giving haptic feedback through the pedal, switchable, map-based. -/
def goodIsa : IsaDesign :=
  { driverMadeAware := true, canBeSwitchedOff := true, normalModeOnActivation := true,
    basedOnSignsOrMaps := true, driverCanExceed := true, errorRateTargets := true }

#guard goodIsa.compliant
#guard !({ goodIsa with driverCanExceed := false }).compliant

/-- Art. 6(4): an event data recorder meeting every requirement. -/
def goodEdr : EdrDesign :=
  { records := EdrDatum.required, accurateAndSurvivable := true, canBeDeactivated := false,
    closedLoop := true, anonymisedAndProtected := true, identifiesTypeVariantVersion := true,
    standardisedInterface := true, recordsLastFourVinDigits := false,
    recordsIdentifyingInfo := false }

#guard goodEdr.compliant
-- Art. 6(4)(a): dropping the eCall state breaks compliance.
#guard !({ goodEdr with records := EdrDatum.required.erase .eCall }).compliant
-- Art. 6(4)(d): police for accident research may access; an insurer may not.
#guard edrAccessAllowed .nationalAuthority true true .accidentResearch
#guard !edrAccessAllowed .other true true .accidentResearch
#guard !edrAccessAllowed .nationalAuthority true true .otherPurpose

-- Art. 6(3): drowsiness data shared with a fleet operator breaks compliance.
/-- Art. 6(3): drowsiness data shared with a fleet operator. -/
def sharedDrowsinessData : DriverMonitoringData :=
  { recordsBeyondNecessary := false, thirdPartyAccess := true, deletedAfterProcessing := true,
    closedLoop := true, confusingOverlap := false }

#guard !sharedDrowsinessData.compliant
#guard ({ sharedDrowsinessData with thirdPartyAccess := false }).compliant

-- Art. 7(4): an AEB that also mutes braking when the chime is muted fails.
/-- Art. 7(4): an AEB whose chime mute also mutes braking. -/
def badAeb : SwitchOffDesign :=
  { oneAtATimeBySequence := true, normalModeOnActivation := true,
    audibleWarningSuppressible := true, suppressionAffectsOtherFunctions := true,
    driverCanOverride := true }

#guard !badAeb.compliant
#guard ({ badAeb with suppressionAffectsOtherFunctions := false }).compliant

-- Art. 8(2): a bull bar sold without assembly instructions fails; original equipment passes.
#guard !fpsDocumentationComplete true true false && fpsDocumentationComplete false false false

-- Art. 10(2): installed to specification, inspection information given.
#guard hydrogenManufacturerDuties true true true && !hydrogenManufacturerDuties true true false

/-! ## Footnotes 12, 18, 19 and Annex IV -/

#guard r44MayBeMadeAvailable ⟨2023, 8, 31⟩ ⟨2024, 9, 1⟩
#guard !r44MayBeMadeAvailable ⟨2023, 9, 1⟩ ⟨2024, 1, 1⟩
#guard !r44MayBeMadeAvailable ⟨2023, 3, 1⟩ ⟨2024, 9, 2⟩
#guard B2Basis.wad2100.acceptedUntil == ⟨2029, 9, 1⟩
#guard B2Basis.rearPhysicalEdge.acceptedUntil == ⟨2031, 9, 1⟩
#guard oldSeriesTyreMayBeFitted ⟨2026, 7, 6⟩ ⟨2028, 12, 1⟩
#guard !oldSeriesTyreMayBeFitted ⟨2026, 7, 7⟩ ⟨2027, 1, 1⟩
#guard !oldSeriesTyreMayBeFitted ⟨2025, 1, 1⟩ ⟨2029, 1, 7⟩
#guard r117DerogationApplies .c3Stage2 ⟨2023, 4, 30⟩
#guard !r117DerogationApplies .soundWetRolling ⟨2023, 5, 1⟩
#guard equivalentApproval .C6 == some "UN Regulation No 13-H, original version (footnote 14)"

/-! ## Publication rule (Arts. 6(6), 9(7)) -/

-- Delegated Regulation 2021/1958 (ISA), published 17 November 2021: less than 15 months
-- before 6 July 2022, but more than 15 months before 7 July 2024.
#guard !publishedInTime ⟨2021, 11, 17⟩ ⟨2022, 7, 6⟩ 15
#guard publishedInTime ⟨2021, 11, 17⟩ ⟨2024, 7, 7⟩ 15
-- Delegated Regulation 2024/2220 (heavy EDR), published 2 October 2024, before 7 January 2026.
#guard publishedInTime ⟨2024, 10, 2⟩ ⟨2026, 1, 7⟩ 15
-- Art. 9(7): direct vision acts need 36 months.
#guard Art9Paragraph.p5.leadMonths == 36 && Art9Paragraph.p2.leadMonths == 15

/-! ## Arts. 12 to 15, 18 and 19 -/

#guard delegationPeriodEnd 0 == ⟨2025, 1, 5⟩ && delegationPeriodEnd 1 == ⟨2030, 1, 5⟩
#guard delegationReportDue == ⟨2024, 4, 5⟩ && oppositionDeadline 0 == ⟨2024, 10, 5⟩
#guard objectionPeriodEnd ⟨2024, 7, 26⟩ false == ⟨2024, 9, 26⟩
#guard objectionPeriodEnd ⟨2024, 7, 26⟩ true == ⟨2024, 11, 26⟩
#guard delegatedActMayEnterIntoForce ⟨2024, 7, 26⟩ ⟨2024, 9, 27⟩ false false false
#guard !delegatedActMayEnterIntoForce ⟨2024, 7, 26⟩ ⟨2024, 9, 27⟩ false true false
#guard mayAdoptImplementingAct .positive && !mayAdoptImplementingAct .noOpinion
#guard evaluationReportDue 0 == ⟨2027, 7, 7⟩ && evaluationReportDue 1 == ⟨2032, 7, 7⟩
#guard wp29ReportDue 2025 == ⟨2026, 1, 31⟩
#guard oldApprovalValid .reg661_2009 ⟨2021, 3, 1⟩ false
#guard !oldApprovalValid .reg661_2009 ⟨2022, 7, 6⟩ false
#guard !oldApprovalValid .reg78_2009 ⟨2020, 1, 1⟩ true
#guard repealed.length == 19 && repealDate == ⟨2022, 7, 6⟩
#guard appliesFrom "12" == ⟨2020, 1, 5⟩ && appliesFrom "6(1)" == ⟨2022, 7, 6⟩

end EuLaw.Transport.VehicleGeneralSafetyTests
