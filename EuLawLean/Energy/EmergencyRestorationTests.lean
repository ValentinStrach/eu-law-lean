import EuLawLean.Energy.EmergencyRestoration

/-!
# Tests for Commission Regulation (EU) 2017/2196 (network code on emergency and restoration)

Worked cases: the dates of the act and the deferred application, scope, proposals and time
limits, plan activation, inter-TSO and BSP assistance, the automatic low frequency demand
disconnection schemes of the four synchronous areas of the Annex, frequency and
resynchronisation leaders, suspension and restoration of market activities, communication and
backup power, and test periodicities. Dates of incidents and tests are illustrative.
-/

namespace EuLaw.Energy.EmergencyRestorationTests

open EuLaw.Time EuLaw.Energy.EmergencyRestoration
open EuLaw.Energy.ElectricityBalancing (SystemState)
open EuLaw.Energy.GridConnectionGenerators (SynchronousArea ModuleType)

/-! ## Dates (Art. 55) -/

-- Art. 55: entry into force on 18 December 2017.
#guard entryDate == ⟨2017, 12, 18⟩
-- Art. 55: Art. 15(5) applies from 18 December 2022, Art. 15(3) from entry into force.
#guard appliesFrom 15 5 == ⟨2022, 12, 18⟩
#guard appliesFrom 15 3 == ⟨2017, 12, 18⟩
#guard appliesFrom 15 9 == ⟨2017, 12, 18⟩
-- Art. 55: the 24-hour communication backup of Art. 41 was not yet required on 1 December
-- 2022, and is required on 18 December 2022.
#guard communicationBackupRequired ⟨2022, 12, 1⟩ == false
#guard communicationBackupRequired ⟨2022, 12, 18⟩ == true
-- Art. 42(5) is deferred, Art. 42(4) is not.
#guard applies 42 5 ⟨2020, 1, 1⟩ == false
#guard applies 42 4 ⟨2020, 1, 1⟩ == true

/-! ## Scope (Art. 2) -/

-- Art. 2(6): a mainland system synchronous with Continental Europe.
#guard SystemFacts.inScope ⟨true, false, true, false⟩ == true
-- Art. 2(6): an island system not synchronous with any listed area is out of scope.
#guard SystemFacts.inScope ⟨true, true, false, false⟩ == false
-- Art. 2(6): unless the separation results from a disturbance.
#guard SystemFacts.inScope ⟨true, true, false, true⟩ == true
-- Art. 2(8): a Baltic TSO synchronous with third countries is exempt from Art. 29, not if the
-- cooperation agreement provides otherwise, and never from Art. 41.
#guard balticExempt 29 true true false == true
#guard balticExempt 29 true true true == false
#guard balticExempt 41 true true false == false

/-! ## Proposals and time limits (Arts. 4 to 8) -/

#guard Proposal.marketRules.deadline == some ⟨2018, 12, 18⟩
#guard Proposal.testPlan.deadline == some ⟨2019, 12, 18⟩
#guard Proposal.sguList.publicConsultation == false
#guard Proposal.testPlan.otherEntityPossible == true
-- Art. 4(3): a proposal submitted on 18 December 2018 is decided by 18 June 2019.
#guard approvalDeadline ⟨2018, 12, 18⟩ == ⟨2019, 6, 18⟩
-- Art. 4(8): a complaint received on 10 March 2025: 10 May, or 10 July if information is
-- sought, or 10 August with one more month agreed by the complainant.
#guard complaintDeadline ⟨2025, 3, 10⟩ false 0 == ⟨2025, 5, 10⟩
#guard complaintDeadline ⟨2025, 3, 10⟩ true 0 == ⟨2025, 7, 10⟩
#guard complaintDeadline ⟨2025, 3, 10⟩ true 1 == ⟨2025, 8, 10⟩
-- Art. 7(1): a consultation from 1 September to 1 October lasts one month; ending on
-- 30 September it is too short.
#guard consultationLawful ⟨2018, 9, 1⟩ ⟨2018, 10, 1⟩ == true
#guard consultationLawful ⟨2018, 9, 1⟩ ⟨2018, 9, 30⟩ == false
-- Art. 6(3): measures sent to the RSC on 18 December 2018, report by 18 March 2019.
#guard rscReportDeadline ⟨2018, 12, 18⟩ == ⟨2019, 3, 18⟩
-- Art. 8(2): cost information requested on 30 November is due by 28 February (2026).
#guard costInformationDeadline ⟨2025, 11, 30⟩ == ⟨2026, 2, 28⟩
-- Art. 5(2): outcomes of real-time coordination.
#guard coordinationOutcome false true == .execute
#guard coordinationOutcome true true == .referToAuthority
#guard coordinationOutcome true false == .equivalentAction
-- Art. 37(6): market activities restored on 5 May 2025, report (in English) by 4 June 2025.
#guard reportDeadline .marketSuspension ⟨2025, 5, 5⟩ == ⟨2025, 6, 4⟩
#guard ReportCase.marketSuspension.englishRequired == true
-- Art. 22(4): manual demand disconnection on 20 January 2026, report by 19 February 2026.
#guard reportDeadline .manualDemandDisconnection ⟨2026, 1, 20⟩ == ⟨2026, 2, 19⟩
#guard ReportCase.manualDemandDisconnection.englishRequired == false

/-! ## Plans and their activation (Arts. 11 to 13, 23 to 25) -/

#guard defencePlanComplete mandatoryDefenceMeasures == true
-- Art. 11(5)(b)(v): a plan without the manual demand disconnection procedure is incomplete.
#guard defencePlanComplete (mandatoryDefenceMeasures.erase .manualDemandDisconnection) == false
#guard restorationPlanComplete [.resynchronisation, .reEnergisation, .frequencyManagement] == true
#guard restorationPlanComplete [.reEnergisation, .frequencyManagement] == false
#guard MeasurePrinciples.ok ⟨true, true, true, false⟩ == false
-- Art. 13(2)(a): emergency state with no remedial action left.
#guard defenceProcedureRequired .emergency false false == true
#guard defenceProcedureRequired .emergency true false == false
-- Art. 25(1)(a): restoration plan in emergency only once stabilised.
#guard restorationActivation .emergency false == false
#guard restorationActivation .emergency true == true
-- Arts. 12(6)(a): a DSO notified on 18 December 2018 implements by 18 December 2019; one
-- notified later, on 29 February 2024, by 28 February 2025.
#guard measureImplementationDeadline ⟨2018, 12, 18⟩ == ⟨2019, 12, 18⟩
#guard measureImplementationDeadline ⟨2024, 2, 29⟩ == ⟨2025, 2, 28⟩

/-! ## Assistance (Arts. 14, 21, 27) -/

#guard assistanceDue .emergency false == true
#guard assistanceDue .emergency true == false
#guard assistanceDue .alert false == false
#guard canAssistActivePower .alert == true
#guard canAssistActivePower .emergency == false
#guard assistanceFirm .blackout == false

/-- Two balancing energy bids of 100 MW and 50 MW. -/
def bids : List ElectricityBalancing.Bid :=
  [⟨1, 9000, 100, .balancing⟩, ⟨2, 6000, 50, .balancing⟩]

-- Art. 21(2): with a need of 200 MW, all 150 MW of bids are used and assistance from BSPs and
-- SGUs may follow; with a need of 120 MW it may not.
#guard bspSguAssistanceAllowed 200 bids == true
#guard bspSguAssistanceAllowed 120 bids == false
#guard ElectricityBalancing.totalVolume
    (ElectricityBalancing.activate 200 (ElectricityBalancing.meritOrder bids)) == 150
-- Art. 27(6): refused top-down support falls back to bottom-up.
#guard strategyApplied .topDown true == .bottomUp
#guard strategyApplied .topDown false == .topDown

/-! ## Automatic low frequency demand disconnection (Art. 15 and the Annex) -/

/-- Art. 15(5): steps written as (frequency in mHz, demand in basis points). -/
def st (l : List (Nat × Nat)) : List Step := l.map (fun x => ⟨x.1, x.2⟩)

/-- The Continental Europe parameters of the Annex. -/
def ce : LfddParameters := (annex .continentalEurope).getD ⟨0, 0, 0, 0, 0, 0, 0, 0⟩

/-- A Continental Europe scheme: six steps of 7 % every 200 mHz from 49.0 Hz to 48.0 Hz. -/
def ceScheme : LfddScheme :=
  ⟨49000, st [(49000, 700), (48800, 700), (48600, 700), (48400, 700), (48200, 700),
    (48000, 700)]⟩

#guard ce == ⟨49000, 49000, 500, 48000, 4500, 700, 6, 1000⟩
#guard ceScheme.compliant ce == true
-- 42 % disconnected at 48.0 Hz, within 45 % plus or minus 7 %.
#guard cumulativeAt ceScheme.steps 48000 == 4200
-- Art. 15(10): an additional step below the final level does not affect compliance.
#guard LfddScheme.compliant ce ⟨49000, ceScheme.steps ++ st [(47800, 500)]⟩ == true
-- Only five steps of 9 %: fewer than the six mandatory steps.
#guard LfddScheme.compliant ce
    ⟨49000, st [(49000, 900), (48750, 900), (48500, 900), (48250, 900), (48000, 900)]⟩ == false
-- A first step of 4 % at 49.0 Hz is below the 5 % starting level, even though it is within the
-- implementation range.
#guard LfddScheme.compliant ce
    ⟨49000, st [(49000, 400), (48800, 1000), (48600, 700), (48400, 700), (48200, 700),
      (48000, 700)]⟩ == false
-- A step of 12 % exceeds the 10 % maximum.
#guard LfddScheme.compliant ce
    ⟨49000, st [(49000, 700), (48800, 700), (48600, 1200), (48400, 500), (48200, 700),
      (48000, 700)]⟩ == false
-- A step disconnecting nothing is not a step: six steps of which one is empty fail.
#guard LfddScheme.compliant ce
    ⟨49000, st [(49000, 900), (48800, 900), (48600, 0), (48400, 900), (48200, 900),
      (48000, 900)]⟩ == false

/-- The Nordic parameters of the Annex. -/
def nordic : LfddParameters := (annex .nordic).getD ⟨0, 0, 0, 0, 0, 0, 0, 0⟩

-- Nordic: three steps of 10 % from 48.8 Hz; starting at 48.65 Hz is outside 48.7 to 48.8 Hz.
#guard LfddScheme.compliant nordic
    ⟨48800, st [(48800, 1000), (48400, 1000), (48000, 1000)]⟩ == true
#guard LfddScheme.compliant nordic
    ⟨48650, st [(48650, 1000), (48300, 1000), (48000, 1000)]⟩ == false
-- Nordic: two steps of 15 % overshoot the range at 48.4 Hz.
#guard LfddScheme.compliant nordic ⟨48800, st [(48800, 1500), (48400, 1500)]⟩ == false

-- Great Britain: five steps of 10 % every 200 mHz from 48.8 Hz.
#guard LfddScheme.compliant ((annex .greatBritain).getD ce)
    ⟨48800, st [(48800, 1000), (48600, 1000), (48400, 1000), (48200, 1000),
      (48000, 1000)]⟩ == true
-- Ireland: six steps of 10 % every 70 mHz from 48.85 Hz to 48.5 Hz.
#guard LfddScheme.compliant ((annex .irelandNorthernIreland).getD ce)
    ⟨48850, st [(48850, 1000), (48780, 1000), (48710, 1000), (48640, 1000), (48570, 1000),
      (48500, 1000)]⟩ == true
-- The Annex has no Baltic column.
#guard annex .baltic == none

-- Art. 15(4): a storage threshold of 49.2 Hz with the emergency limit at 49.2 Hz and the
-- starting level at 49.0 Hz is lawful; one at 49.0 Hz is not.
#guard storageThresholdLawful 49200 49200 49000 == true
#guard storageThresholdLawful 49000 49200 49000 == false
-- Art. 15(11): additional schemes only at or below 48.0 Hz in Continental Europe.
#guard additionalSchemeLawful ce 47900 false == true
#guard additionalSchemeLawful ce 48100 false == false
-- Art. 18(1): under-frequency, generation reduced by 100 MW, load by 300 MW.
#guard frequencyProcedureOk true 100 300 == true
#guard frequencyProcedureOk false 100 300 == false

/-! ## Frequency and resynchronisation leaders (Arts. 29, 33) -/

/-- Three TSOs of a synchronised region with their K-factors in MW/Hz. -/
def region : List KFactor := [⟨1, 3000⟩, ⟨2, 5200⟩, ⟨3, 4100⟩]

#guard frequencyLeaderNeeded .restoration true false == true
#guard frequencyLeaderNeeded .restoration false false == false
#guard frequencyLeader none region == some 2
#guard frequencyLeader (some 3) region == some 3

/-- Two candidates for resynchronisation leader; the one with more points lacks voltage
    control. -/
def candidates : List ResyncCandidate :=
  [⟨10, true, true, true, false, 5⟩, ⟨11, true, true, true, true, 2⟩]

#guard resyncLeader none candidates == some 11
#guard resyncLeader (some 10) candidates == some 10

/-! ## Market interactions (Arts. 35 to 39) -/

-- Art. 35(1)(a): an illustrative blackout allows the suspension.
#guard SuspensionFacts.groundExists ⟨.blackout, false, false, false, true⟩ == true
-- Art. 35(1)(b): emergency, market options exhausted, continuation would deteriorate.
#guard SuspensionFacts.groundExists ⟨.emergency, true, true, false, true⟩ == true
-- Art. 35(1)(d): market tools unavailable.
#guard SuspensionFacts.groundExists ⟨.alert, false, false, false, false⟩ == true
-- Art. 37(1): back in the normal state with tools working and entities informed.
#guard restorationOfMarketLaunched ⟨.normal, false, false, false, true⟩ true == true
#guard restorationOfMarketLaunched ⟨.normal, false, false, false, true⟩ false == false
-- Art. 35(2)(b): bid submission 60 minutes before real time with a 25-minute gate closure.
#guard bspBidSubmissionAllowed [] 60 25 == true
#guard bspBidSubmissionAllowed [.crossZonalCapacity] 60 25 == true
#guard bspBidSubmissionAllowed [.balancingBids] 60 25 == false
-- Art. 37(5): partial coupling in a part back to the alert state.
#guard partialCouplingAllowed .alert true == true
#guard partialCouplingAllowed .restoration true == false
-- Art. 39: a BRP short by 10 MWh at 80 EUR/MWh under single pricing pays 800 EUR.
#guard suspensionSettlement (.single 8000) (-10) == -80000

/-! ## Communication, tools and facilities (Arts. 41, 42) -/

#guard voiceBackupLawful 24 0 == true
#guard voiceBackupLawful 24 72 == false
#guard voiceBackupLawful 72 72 == true
#guard dataOnlyAllowed (.sgu (some .B)) true == true
#guard dataOnlyAllowed (.sgu (some .C)) true == false
#guard dataOnlyAllowed (.restorationProvider (some .A)) true == true
#guard dataOnlyAllowed (.restorationProvider (some .A)) false == false
#guard transferLawful 180 == true
#guard transferLawful 181 == false
#guard toolsBackupLawful 23 == false
#guard substationBackupLawful 12 true true == true
#guard substationBackupLawful 12 false true == false

/-! ## Testing (Arts. 43 to 51) -/

-- Art. 44(1): black start test on 15 March 2023, next by 15 March 2026: overdue on
-- 25 December 2026.
#guard Test.blackStartModule.nextDue ⟨2023, 3, 15⟩ == some ⟨2026, 3, 15⟩
#guard Test.blackStartModule.due ⟨2023, 3, 15⟩ ⟨2026, 12, 25⟩ true false 0 == true
-- Art. 48(2): communication backup tested on 1 June 2022, next by 1 June 2027.
#guard Test.communicationBackup.due ⟨2022, 6, 1⟩ ⟨2026, 12, 25⟩ true false 0 == false
-- Art. 44(2): houseload test only after an equipment change or two failed trippings.
#guard Test.houseload.due ⟨2020, 1, 1⟩ ⟨2026, 12, 25⟩ true false 1 == false
#guard Test.houseload.due ⟨2020, 1, 1⟩ ⟨2026, 12, 25⟩ true false 2 == true
#guard Test.houseload.due ⟨2020, 1, 1⟩ ⟨2026, 12, 25⟩ true true 0 == true
-- Art. 45(1): demand modification test after two failed responses, even within the year.
#guard Test.demandModification.due ⟨2026, 10, 1⟩ ⟨2026, 12, 25⟩ true false 2 == true
-- Art. 47: relay testing period set at national level.
#guard Test.lfddRelays.nextDue ⟨2024, 1, 1⟩ == none
-- Art. 50(3): system defence plan reviewed on 18 December 2018, next by 18 December 2023.
#guard Test.defencePlanReview.nextDue ⟨2018, 12, 18⟩ == some ⟨2023, 12, 18⟩

end EuLaw.Energy.EmergencyRestorationTests
