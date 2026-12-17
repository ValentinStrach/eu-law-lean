import EuLawLean.Transport.RoRoInspections

/-!
# Directive (EU) 2017/2110: concrete cases

Routes, ships, dates and counts are realistic illustrations; qualitative findings (HSSC
procedures, satisfaction of the authority, safe operation, etc.) are inputs.
-/

namespace EuLaw.Transport.RoRoInspectionsTests

open EuLaw.Time
open EuLaw.Transport.RoRoInspections
open EuLaw.Transport.PassengerShips (SeaArea)

/-! ## Arts. 1 and 2: scope and definitions -/

/-- Art. 2(6)(a): a timetable service between the same ports. -/
def timetableService : ServiceFacts := ⟨true, true, false⟩
/-- Art. 2(6)(b): a recognisable systematic series without a timetable. -/
def seriesService : ServiceFacts := ⟨true, false, true⟩
/-- One-off charter with no regular pattern. -/
def charterService : ServiceFacts := ⟨false, true, true⟩

-- Art. 2(6): timetable and systematic series are regular; a one-off charter is not.
#guard timetableService.isRegular
#guard seriesService.isRegular
#guard !charterService.isRegular

/-- Art. 1(1)(b): a ro-ro ship on a domestic Class B sea area with a timetable. -/
def domesticRoRo : ScopeFacts :=
  ⟨1500, true, false, timetableService, .domestic (.classified .B), false, false⟩
/-- Art. 1(1)(a): a ro-ro ship under the Member State flag to a third country. -/
def thirdCountrySameFlag : ScopeFacts :=
  ⟨800, true, false, timetableService, .toThirdCountry true, false, false⟩
/-- Art. 1(1)(a): a third-country route under another flag. -/
def thirdCountryOtherFlag : ScopeFacts :=
  ⟨800, true, false, timetableService, .toThirdCountry false, false, false⟩
/-- Art. 1(3): another domestic sea area with the Member State opt-in. -/
def otherAreaOptIn : ScopeFacts :=
  ⟨1500, true, false, timetableService, .domestic (.other "Danube"), false, true⟩
/-- Art. 1(3): another domestic sea area without the opt-in. -/
def otherAreaNoOptIn : ScopeFacts :=
  ⟨1500, true, false, timetableService, .domestic (.other "Danube"), false, false⟩
/-- Art. 1(2): a ship in scope but under Directive 2009/16/EC. -/
def underPortStateControl : ScopeFacts :=
  ⟨1500, true, false, timetableService, .domestic (.classified .A), true, false⟩
/-- Art. 2(2): a high-speed passenger craft for 300 passengers. -/
def highSpeedCraft : ScopeFacts :=
  ⟨300, false, true, seriesService, .domestic (.classified .D), false, false⟩
/-- Art. 2(1): a ro-ro ship for exactly 12 passengers. -/
def twelvePassengerShip : ScopeFacts :=
  ⟨12, true, false, timetableService, .domestic (.classified .A), false, false⟩
/-- Art. 1(1): a ro-ro ship on a one-off charter. -/
def charterShip : ScopeFacts :=
  ⟨1500, true, false, charterService, .domestic (.classified .A), false, false⟩

-- Art. 1(1): classified domestic, same-flag third-country, opt-in domestic area and
-- high-speed craft are covered; other-flag and unflagged cases are not.
#guard inScope domesticRoRo
#guard inScope thirdCountrySameFlag
#guard inScope otherAreaOptIn
#guard inScope highSpeedCraft
#guard !inScope thirdCountryOtherFlag
#guard !inScope otherAreaNoOptIn
-- Art. 1(2): port State control ships are excluded.
#guard !inScope underPortStateControl
-- Art. 2(1), (2): exactly 12 passengers are not more than 12; a charter is not regular.
#guard !inScope twelvePassengerShip
#guard !inScope charterShip

-- Art. 2(1), (2): the passenger threshold.
#guard isRoRoPassengerShip 13 true
#guard !isRoRoPassengerShip 12 true
#guard isHighSpeedPassengerCraft 13 true
#guard !isHighSpeedPassengerCraft 12 true

-- Art. 2(8): domestic certificate under Directive 2009/45/EC with record; international
-- under SOLAS 74 or the High Speed Craft Code.
#guard (Certificate.mk false false true true).wellFormed
#guard !(Certificate.mk false false true false).wellFormed
#guard (Certificate.mk true true false true).wellFormed
#guard !(Certificate.mk true false false true).wellFormed

-- Art. 2(11): ISM Code company or owner where Chapter IX of SOLAS 74 does not apply.
#guard (CompanyFacts.mk true false false).isCompany
#guard (CompanyFacts.mk false true true).isCompany
#guard !(CompanyFacts.mk false false true).isCompany
#guard !(CompanyFacts.mk false true false).isCompany

-- Art. 2(12): inspector conditions.
#guard (Inspector.mk true true true).qualified
#guard !(Inspector.mk true true false).qualified
#guard !(Inspector.mk false true true).qualified

-- Art. 1(4): threshold strictly below 5 %: 4 of 100 qualifies, 5 of 100 does not.
#guard belowDerogationThreshold 4 100
#guard !belowDerogationThreshold 5 100
#guard !belowDerogationThreshold 0 0
#guard mayDerogate false 4 100
#guard !mayDerogate true 4 100

/-- Art. 1(4): communication before 21 December 2019 is in time. -/
def communicationOnTime : Date := ⟨2019, 12, 21⟩
/-- Art. 1(4): communication one day late. -/
def communicationLate : Date := ⟨2019, 12, 22⟩

-- Art. 1(4): the communication duty survives the derogation.
#guard communicationCompliant false 4 100 (some communicationOnTime)
#guard !communicationCompliant false 4 100 (some communicationLate)
#guard !communicationCompliant false 4 100 none

/-! ## Art. 3: pre-commencement inspections -/

-- Art. 3(1), (2): both Annex I verification and Annex II inspection by an inspector.
#guard (PreCommencementInspection.mk true true true).complete
#guard !(PreCommencementInspection.mk true true false).complete
#guard !(PreCommencementInspection.mk true false true).complete

/-- Art. 3(3): pre-commencement inspection on 15 March 2020. -/
def inspectionDate : Date := ⟨2020, 3, 15⟩
/-- Art. 3(3): evidence on 1 March 2020. -/
def evidenceDate : Date := ⟨2020, 3, 1⟩
/-- Art. 3(3): evidence on 1 February 2020, more than one month before. -/
def earlyEvidence : Date := ⟨2020, 2, 1⟩

-- Art. 3(3): evidence in advance and not earlier than one month before.
#guard evidenceInTime evidenceDate inspectionDate
#guard !evidenceInTime earlyEvidence inspectionDate
#guard !evidenceInTime inspectionDate inspectionDate
-- Art. 3(3): one day later than one month before is outside.
#guard !evidenceInTime ⟨2020, 2, 2⟩ inspectionDate

/-! ## Art. 4: exceptions for new regular services -/

/-- Art. 4(1): annual flag State survey on 1 January 2020, pre-commencement on 1 June 2020. -/
def flagSurveyCase : FlagStateSurveyException :=
  ⟨⟨2020, 1, 1⟩, ⟨2020, 6, 1⟩, true, true⟩
/-- Art. 4(1): the same survey more than six months earlier. -/
def flagSurveyTooOld : FlagStateSurveyException :=
  ⟨⟨2020, 1, 1⟩, ⟨2020, 7, 2⟩, true, true⟩
/-- Art. 4(1): no HSSC procedures. -/
def flagSurveyNoHssc : FlagStateSurveyException :=
  ⟨⟨2020, 1, 1⟩, ⟨2020, 6, 1⟩, false, true⟩
/-- Art. 4(1): information not transferred to the database. -/
def flagSurveyNoTransfer : FlagStateSurveyException :=
  ⟨⟨2020, 1, 1⟩, ⟨2020, 6, 1⟩, true, false⟩

-- Art. 4(1): the survey exception needs the six-month window, HSSC procedures and transfer.
#guard flagSurveyCase.available
#guard !flagSurveyTooOld.available
#guard !flagSurveyNoHssc.available
#guard !flagSurveyNoTransfer.available

-- Art. 4(2): previous inspections on another covered regular service.
#guard (PreviousServiceInspections.mk true true true).exempts
#guard !(PreviousServiceInspections.mk true false true).exempts
#guard !(PreviousServiceInspections.mk true true false).exempts
#guard !(PreviousServiceInspections.mk false true true).exempts

-- Art. 4(3): advance confirmation only at the request of the company.
#guard confirmsInAdvance true true
#guard !confirmsInAdvance false true
#guard !confirmsInAdvance true false

/-- Art. 4(4): an unforeseen urgent replacement with a clean check and timely inspection. -/
def urgentCase : UrgentReplacement := ⟨true, true, false, true, true⟩
/-- Art. 4(4): Art. 4(2) applies, so the urgent route is unavailable. -/
def urgentPara2 : UrgentReplacement := ⟨true, true, true, true, true⟩
/-- Art. 4(4)(a): the visual and document check raises a concern. -/
def urgentConcern : UrgentReplacement := ⟨true, true, false, false, true⟩

-- Art. 4(4): urgent route conditions.
#guard urgentCase.mayStart
#guard !urgentPara2.mayStart
#guard !urgentConcern.mayStart

/-- Art. 4(4)(b): replacement starts on 10 January 2020. -/
def replacementStart : Date := ⟨2020, 1, 10⟩
/-- Art. 4(4)(b): pre-commencement inspection completed on 10 February 2020. -/
def replacementInspectionOnTime : Date := ⟨2020, 2, 10⟩
/-- Art. 4(4)(b): completed one day late. -/
def replacementInspectionLate : Date := ⟨2020, 2, 11⟩

-- Art. 4(4)(b): inspection must be completed within one month of the start.
#guard urgentInspectionDeadline replacementStart == ⟨2020, 2, 10⟩
#guard urgentInspectionInTime replacementStart replacementInspectionOnTime
#guard !urgentInspectionInTime replacementStart replacementInspectionLate
#guard !urgentInspectionInTime replacementStart ⟨2020, 1, 9⟩

/-! ## Art. 5: regular inspections -/

/-- Art. 5(1)(a): Annex II inspection on 15 January 2020. -/
def firstInspection : Date := ⟨2020, 1, 15⟩
/-- Art. 5(1)(b): in-service inspection at the earliest permitted date, 15 May 2020. -/
def earliestInService : Date := ⟨2020, 5, 15⟩
/-- Art. 5(1)(b): in-service inspection at the latest permitted date, 15 September 2020. -/
def latestInService : Date := ⟨2020, 9, 15⟩

-- Art. 5(1)(b): not before 4 months and not later than 8 months after the first inspection.
#guard inServiceWindow firstInspection earliestInService
#guard inServiceWindow firstInspection latestInService
#guard !inServiceWindow firstInspection ⟨2020, 5, 14⟩
#guard !inServiceWindow firstInspection ⟨2020, 9, 16⟩
-- Art. 5(1)(b): endpoints of the window.
#guard inServiceWindow firstInspection (firstInspection.addMonths 4)
#guard inServiceWindow firstInspection (firstInspection.addMonths 8)

-- Art. 5(1): types of inspection counting for point (a).
#guard InspectionKind.preCommencement.countsForPointA
#guard InspectionKind.annexII.countsForPointA
#guard !InspectionKind.inService.countsForPointA

-- Art. 5(2): conjunction with the annual flag State survey needs HSSC procedures.
#guard conjunctionWithFlagStateSurvey true true
#guard !conjunctionWithFlagStateSurvey true false

-- Art. 5(3): repairs of a major character always require an inspection; change of
-- management and transfer of class may be exempted.
#guard MajorEvent.repairsOfMajorCharacter.inspectionRequired true true
#guard !MajorEvent.changeOfManagement.inspectionRequired true true
#guard MajorEvent.changeOfManagement.inspectionRequired true false
#guard MajorEvent.transferOfClass.inspectionRequired false true
#guard !MajorEvent.transferOfClass.inspectionRequired true true

/-! ## Art. 6: inspection reports -/

/-- Art. 6: a compliant report in Annex IX format. -/
def goodReport : InspectionReport := ⟨true, true, true⟩
/-- Art. 6(2): report not copied to the master. -/
def reportWithoutMaster : InspectionReport := ⟨true, true, false⟩
/-- Art. 6(2): report not communicated to the database. -/
def reportWithoutDatabase : InspectionReport := ⟨true, false, true⟩

#guard goodReport.compliant
#guard !reportWithoutMaster.compliant
#guard !reportWithoutDatabase.compliant
#guard !(InspectionReport.mk false true true).compliant

/-! ## Arts. 7 to 9: rectification, prohibition of departure and costs -/

-- Art. 7(2): hazardous deficiency or immediate danger warrants a prohibition order.
#guard (Deficiency.mk true false).warrantsProhibition
#guard (Deficiency.mk false true).warrantsProhibition
#guard !(Deficiency.mk false false).warrantsProhibition

/-- Art. 7(3): rectified deficiency and removed hazard, costs paid. -/
def rectifiedOrder : DepartureOrder := ⟨true, true, true, true, false, false, false, true, false⟩
/-- Art. 9(2): rectified and hazard removed but costs unpaid and unguaranteed. -/
def unpaidOrder : DepartureOrder := ⟨true, true, true, true, false, false, false, false, false⟩
/-- Art. 7(3): authority satisfied that the ship can proceed without risk, costs guaranteed. -/
def noRiskOrder : DepartureOrder := ⟨true, false, false, true, true, false, false, false, true⟩
/-- Art. 7(6): inspection suspended and not resumed. -/
def suspendedOrder : DepartureOrder := ⟨true, true, true, true, false, true, false, true, false⟩
/-- Art. 7(6): suspended inspection resumed and completed. -/
def resumedOrder : DepartureOrder := ⟨true, true, true, true, false, true, true, true, false⟩

-- Art. 7(3), (6), Art. 9(2): lifting conditions.
#guard rectifiedOrder.mayLift
#guard !unpaidOrder.mayLift
#guard noRiskOrder.mayLift
#guard !suspendedOrder.mayLift
#guard resumedOrder.mayLift
-- Art. 7(3): a no-risk finding allows lifting without rectification.
#guard !noRiskOrder.rectifiedRoute
#guard noRiskOrder.noRiskRoute

-- Art. 7(4): repair yard only where the deficiency cannot be readily rectified and agreed.
#guard mayProceedToRepairYard true true
#guard !mayProceedToRepairYard false true
#guard !mayProceedToRepairYard true false

-- Art. 7(5): suspension needs exceptional circumstances and obviously substandard condition.
#guard maySuspendInspection true true
#guard !maySuspendInspection false true
#guard !maySuspendInspection true false
-- Art. 7(6): suspension automatically places the ship under an order.
#guard suspensionPlacesAutomaticOrder true
-- Art. 7(7): movement within a port for congestion is allowed only if safe.
#guard mayMoveWithinPort true true
#guard !mayMoveWithinPort true false
#guard !mayMoveWithinPort false true
#guard orderDecision true true == orderDecision false true

-- Art. 8(1): appeal suspends the order only where interim measures are granted.
#guard (AppealState.mk true true true true false true).suspendsOrder
#guard !(AppealState.mk true false true true false true).suspendsOrder
-- Art. 8(2): revocation on appeal requires a database update; the master is informed.
#guard (AppealState.mk true false true true true true).handledLawfully
#guard !(AppealState.mk true false true true true false).handledLawfully
#guard !(AppealState.mk true false true false false true).handledLawfully

-- Art. 9(1): company covers inspection costs only where deficiencies warrant an order.
#guard companyCoversInspectionCosts true
#guard !companyCoversInspectionCosts false
-- Art. 9(2): costs cleared by payment or sufficient guarantee.
#guard costsCleared true false
#guard costsCleared false true
#guard !costsCleared false false

/-! ## Art. 10: inspection database -/

/-- Art. 10: a compliant inspection database. -/
def goodDatabase : InspectionDatabase := ⟨true, true, true, true, true, true⟩
/-- Art. 10(4): retrieval is not possible. -/
def noRetrievalDatabase : InspectionDatabase := ⟨true, true, true, true, false, true⟩
/-- Art. 10(5): Member States lack access. -/
def noAccessDatabase : InspectionDatabase := ⟨true, true, true, true, true, false⟩

#guard goodDatabase.compliant
#guard !noRetrievalDatabase.compliant
#guard !noAccessDatabase.compliant

/-- Art. 10(2), (3): a compliant transfer record for a completed report. -/
def goodRecord : DatabaseRecord := ⟨.reportCompleted, true, true, true⟩
/-- Art. 10(2): Annex XIII particulars missing. -/
def incompleteRecord : DatabaseRecord := ⟨.prohibitionOrderLifted, true, false, true⟩
/-- Art. 10(2): transfer delayed. -/
def delayedRecord : DatabaseRecord := ⟨.reportCompleted, false, true, true⟩

#guard goodRecord.compliant
#guard !incompleteRecord.compliant
#guard !delayedRecord.compliant

/-- Art. 10(3): information transferred on Monday 1 June 2020. -/
def transferDate : Date := ⟨2020, 6, 1⟩
/-- Art. 10(3): validated on Thursday 4 June 2020, three days later. -/
def validationOnTime : Date := ⟨2020, 6, 4⟩
/-- Art. 10(3): validated on Friday 5 June 2020, too late. -/
def validationLate : Date := ⟨2020, 6, 5⟩

-- Art. 10(3): 72 hours are three days; validation at the deadline is in time.
#guard validationPeriodDays == 3
#guard validationDeadline transferDate == validationOnTime
#guard validationInTime transferDate validationOnTime
#guard !validationInTime transferDate validationLate
#guard !validationInTime transferDate ⟨2020, 5, 31⟩

/-! ## Arts. 11 to 13: penalties, annex amendments and delegation -/

-- Art. 11: all three requirements of penalties.
#guard (Penalties.mk true true true).adequate
#guard !(Penalties.mk true true false).adequate
#guard !(Penalties.mk true false true).adequate
#guard !(Penalties.mk false true true).adequate

/-- Art. 12(2): a delegated act adopted on 1 January 2026 before a deadline of 1 May 2026. -/
def healthAmendment : NotApplyAmendment :=
  ⟨true, true, [.health], false, ⟨2026, 1, 1⟩, ⟨2026, 5, 1⟩⟩
/-- Art. 12(2): adopted on 2 February 2026, less than three months before 1 May 2026. -/
def lateAmendment : NotApplyAmendment :=
  ⟨true, true, [.health], false, ⟨2026, 2, 2⟩, ⟨2026, 5, 1⟩⟩
/-- Art. 12(2): no listed threat and no incompatibility with Union legislation. -/
def noReasonAmendment : NotApplyAmendment :=
  ⟨true, true, [], false, ⟨2026, 1, 1⟩, ⟨2026, 5, 1⟩⟩
/-- Art. 12(2): incompatibility with Union maritime legislation is a sufficient reason. -/
def incompatibleAmendment : NotApplyAmendment :=
  ⟨true, true, [], true, ⟨2026, 1, 1⟩, ⟨2026, 5, 1⟩⟩

-- Art. 12(2): exceptional non-application conditions.
#guard healthAmendment.lawful
#guard !lateAmendment.lawful
#guard !noReasonAmendment.lawful
#guard incompatibleAmendment.lawful
-- Art. 12(2): standstill before the delegated act enters into force.
#guard !memberStateMayIntegrateAmendment false

-- Art. 13(2): seven-year delegation and the report and opposition deadlines.
#guard delegationMonths == 84
#guard delegationFirstEnd == ⟨2024, 12, 20⟩
#guard reportDeadline == ⟨2024, 3, 20⟩
#guard oppositionDeadline == ⟨2024, 9, 20⟩
#guard delegationSecondEnd == ⟨2031, 12, 20⟩
#guard !delegationContinues true

/-- Art. 13(3): revocation published on 1 June 2025. -/
def revocationPublication : Date := ⟨2025, 6, 1⟩
-- Art. 13(3): revocation takes effect the day after publication unless a later date is set.
#guard revocationEffect revocationPublication none == ⟨2025, 6, 2⟩
#guard revocationEffect revocationPublication (some ⟨2025, 7, 1⟩) == ⟨2025, 7, 1⟩
#guard revocationEffect revocationPublication (some revocationPublication) == ⟨2025, 6, 2⟩

-- Art. 13(4), (5): consultation and simultaneous notification, no revocation.
#guard (DelegatedActProcedure.mk true true false).lawful
#guard !(DelegatedActProcedure.mk false true false).lawful
#guard !(DelegatedActProcedure.mk true true true).lawful

/-- Art. 13(6): notification on 1 March 2024. -/
def notifiedDate : Date := ⟨2024, 3, 1⟩
-- Art. 13(6): two-month objection period, extendable by two months.
#guard objectionEnd notifiedDate false == ⟨2024, 5, 1⟩
#guard objectionEnd notifiedDate true == ⟨2024, 7, 1⟩
#guard delegatedActInForce notifiedDate false false false ⟨2024, 5, 1⟩
#guard !delegatedActInForce notifiedDate false false false ⟨2024, 4, 30⟩
#guard !delegatedActInForce notifiedDate false true false ⟨2024, 7, 1⟩
#guard delegatedActInForce notifiedDate false false true ⟨2024, 4, 1⟩

/-! ## Art. 14: amendments to Directive 2009/16/EC -/

-- Art. 14(6): refusal of access thresholds on the black and grey lists.
#guard blackListRefusal 3
#guard !blackListRefusal 2
#guard greyListRefusal 3
#guard !greyListRefusal 2
#guard refusalOfAccess .black 3 0 false
#guard !refusalOfAccess .black 2 3 false
#guard refusalOfAccess .grey 0 3 false
#guard !refusalOfAccess .grey 3 0 false
#guard !refusalOfAccess .white 5 5 false
#guard !refusalOfAccess .black 5 5 true

-- Art. 14(4): observer arrangements.
#guard (ObserverArrangement.mk true true true true).mayBeAccompanied
#guard !(ObserverArrangement.mk false true true true).mayBeAccompanied
#guard (ObserverArrangement.mk true true true true).flagStateInvitationMet
#guard !(ObserverArrangement.mk true true true false).flagStateInvitationMet
#guard (ObserverArrangement.mk true true false false).flagStateInvitationMet

-- Art. 14(7): Annex XVII point 2 uses the same 4 to 8 month window; point 3 makes an
-- uninspected ship Priority I; point 4 counts point 1.1 inspections.
#guard inServiceWindow firstInspection latestInService
#guard annexXVIIPriority false
#guard !annexXVIIPriority true
#guard recognitionWindowMonths == 8
#guard withinRecognitionWindow ⟨2024, 1, 1⟩ ⟨2024, 9, 1⟩
#guard !withinRecognitionWindow ⟨2024, 1, 1⟩ ⟨2024, 9, 2⟩
#guard pscRoRoPassengerShip 13 true == isRoRoPassengerShip 13 true
#guard pscProvisionAppliesForArt14aInspection .art14 == false
#guard pscProvisionAppliesForArt14aInspection .art9_1 == false
#guard intervalAfterAdditionalInspection 6 true == 6
#guard article15_3Deleted

-- Art. 14(1): psc definitions for Art. 2 points 25 to 27; Art. 14(2) scope outside port;
-- Art. 14(3) selection; Art. 14(4) eligibility, schedule and additional inspection.
#guard pscScopeOutsidePort true
#guard pscSelectedForInspection false true
#guard !pscSelectedForInspection false false
#guard eligibleForAnnexXVII true
#guard planningTakesDueAccount true

/-! ## Arts. 15 to 19: repeal, review, transposition, entry into force and addressees -/

-- Art. 15: Directive 1999/35/EC is in force before 20 December 2017 and repealed from then.
#guard oldDirectiveInForce ⟨2017, 12, 19⟩
#guard !oldDirectiveInForce ⟨2017, 12, 20⟩
#guard !oldDirectiveInForce ⟨2018, 1, 1⟩
#guard readReference true (some "Art. 3") == some "Art. 3"
#guard readReference true none == none
#guard readReference false (some "Art. 3") == none

-- Art. 16: evaluation report by 21 December 2026 to Parliament and Council.
#guard reviewDeadline == ⟨2026, 12, 21⟩
#guard reviewCompliant true true
#guard !reviewCompliant true false
#guard !reviewCompliant false true

-- Art. 17: transposition and application on 21 December 2019.
#guard transpositionDeadline == ⟨2019, 12, 21⟩
#guard transpositionDeadline == applicationDate
#guard transposedByDeadline ⟨2019, 12, 21⟩
#guard !transposedByDeadline ⟨2019, 12, 22⟩
#guard mayApplyMeasure ⟨2019, 12, 21⟩
#guard !mayApplyMeasure ⟨2019, 12, 20⟩

-- Art. 18: publication on 30 November 2017, entry into force on 20 December 2017.
#guard publicationDate == ⟨2017, 11, 30⟩
#guard entryIntoForceDate == ⟨2017, 12, 20⟩
#guard delegationStart == entryIntoForceDate
#guard publicationDate < entryIntoForceDate

-- Art. 19: addressed to the Member States.
#guard addressees == [Addressee.memberStates]

/-! ## Decidable checks of the statutory dates -/

/-- Art. 18 and Art. 13(2): the delegation starts on the entry into force date. -/
example : delegationStart = entryIntoForceDate := by decide
/-- Art. 17(1): transposition deadline equals application date. -/
example : transpositionDeadline = applicationDate := by decide
/-- Art. 1(4): the communication deadline is 21 December 2019. -/
example : derogationCommunicationDeadline = ⟨2019, 12, 21⟩ := by decide
/-- Art. 16: review deadline is 21 December 2026. -/
example : reviewDeadline = ⟨2026, 12, 21⟩ := by decide
/-- Art. 13(2): the first delegation period ends 20 December 2024. -/
example : delegationFirstEnd = ⟨2024, 12, 20⟩ := by decide
/-- Art. 11: a penalty regime with all three elements is adequate. -/
example : (Penalties.mk true true true).adequate = true := by decide
/-- Art. 7(2): a hazard warrants a prohibition of departure order. -/
example : (Deficiency.mk true false).warrantsProhibition = true := by decide

end EuLaw.Transport.RoRoInspectionsTests
