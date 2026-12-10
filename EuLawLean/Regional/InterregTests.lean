import EuLawLean.Regional.Interreg

/-!
# Interreg Regulation (EU) 2021/1059: tests

Worked cases for `Interreg.lean`. Figures checked against the OJ text (OJ L 231, 30.6.2021) and,
for the mid-term review, Regulation (EU) 2025/1914; dates against the calendar.
-/

namespace EuLaw.Regional.InterregTests

open EuLaw.Time EuLaw.Regional.Interreg

/-! ## Budget (Art. 9) -/

#guard total == 8050000000
#guard strandAmount .A + strandAmount .B + strandAmount .C + strandAmount .D == total
-- 72,2 % of the total would be EUR 5 812 100 000; the Regulation says EUR 5 812 790 000.
#guard total * 722 / 1000 == 5812100000
#guard strandAmount .A == 5812790000

-- Art. 9(4): a Member State with EUR 100 m in A, 40 m in B and 10 m in D moves 15 m from A to B
-- (exactly 15 %) and 1 m from D to A.
def mt : StrandTransfers := ⟨100000000, 40000000, 10000000, 15000000, 0, 0, 0, 1000000, 0⟩
#guard mt.valid
#guard mt.newA == 86000000 && mt.newB == 55000000 && mt.newD == 9000000
-- 16 m from A is more than 15 %.
#guard !({ mt with aToB := 16000000 } : StrandTransfers).valid

/-! ## Geography (Art. 4, CPR Annex XXVI) -/

-- A NUTS 3 region facing another country across 33 km of sea (the width of the Strait of Dover).
#guard (Nuts3.mk false (some 33) 600000 200000).crossBorderEligible
-- Exactly 150 km is eligible, 151 km is not, a region with no border at all is not.
#guard (Nuts3.mk false (some 150) 0 0).crossBorderEligible
#guard !(Nuts3.mk false (some 151) 0 0).crossBorderEligible
#guard !(Nuts3.mk false none 1000 1000).crossBorderEligible
-- 25 km: half of the population within 25 km counts for the allocation criterion 8(a).
#guard (Nuts3.mk false none 1000 500).countsForAllocation false
#guard !(Nuts3.mk false none 1000 499).countsForAllocation false
#guard Territory.unitedKingdom.inCrossBorder && !Territory.faroeIslands.inCrossBorder

/-! ## Co-financing (Art. 13) -/

def internalA : Funding := ⟨.internalCB true, 60000000, 0, false, false⟩
def outermostD : Funding := ⟨.outermost, 30000000, 10000000, false, true⟩
-- An Interreg NEXT programme with ERDF 40 % of the Union allocation: NDICI may fix 90 %.
def next40 : Funding := ⟨.externalCB, 40000000, 60000000, false, true⟩
-- The same with ERDF at 60 %: stays at 80 %.
def next60 : Funding := ⟨.externalCB, 60000000, 40000000, false, true⟩

#guard maxRate internalA none == 8000
#guard maxRate outermostD none == 8500
#guard maxRate outermostD (some 9000) == 9000
#guard maxRate next40 (some 9000) == 9000
#guard maxRate next60 (some 9000) == 8000
#guard rateComplies internalA none 8000 && !rateComplies internalA none 8001
#guard unionContribution 1000000 8000 == 800000

/-! ## Thematic concentration (Art. 15) -/

-- Internal land-border programme: PO1 20 %, PO2 30 %, PO4 25 %, PO5 5 %, governance 15 %,
-- security 5 %.
def landProg : Allocation := ⟨20, 30, 0, 25, 5, 15, 5⟩
#guard landProg.total == 100
#guard concentrationMet (.internalCB true) landProg
-- Governance 25 % breaks the 20 % cap.
#guard !concentrationMet (.internalCB true) ⟨20, 30, 0, 25, 0, 25, 0⟩
-- Security 6 % breaks the 5 % cap.
#guard !concentrationMet (.internalCB true) ⟨20, 30, 0, 25, 0, 19, 6⟩
-- PO1 15, PO2 10, PO3 15, PO4 20, PO5 20, governance 20: fails the general rule (50 %) but
-- meets the land-border rule (PO2 + PO4 + PO1 + PO5 = 65 %).
def split : Allocation := ⟨15, 10, 15, 20, 20, 20, 0⟩
#guard split.concentratedGeneral == 50
#guard split.concentratedLand == 65
#guard !concentrationMet (.internalCB false) split
#guard concentrationMet (.internalCB true) split
-- Strand B supporting a macro-regional strategy: 80 % must contribute to it.
def bProg : Allocation := ⟨30, 40, 0, 10, 0, 20, 0⟩
#guard concentrationMet .transnational bProg (some 80)
#guard !concentrationMet .transnational bProg (some 79)
-- ESPON: all on governance; Interreg Europe may not use the security objective.
#guard concentrationMet (.interregional .espon) ⟨0, 0, 0, 0, 0, 7, 0⟩
#guard !concentrationMet (.interregional .espon) ⟨1, 0, 0, 0, 0, 7, 0⟩
#guard !concentrationMet (.interregional .interregEurope) ⟨10, 10, 10, 10, 10, 10, 1⟩

/-! ## Programme procedure (Arts. 16, 18, 19) -/

-- Submitted on the last day, Saturday 2 April 2022: Commission observations until Saturday
-- 2 July 2022, moved to Monday 4 July; approval by Friday 2 September 2022.
#guard Date.ofDays (submissionDeadline [] none) == ⟨2022, 4, 2⟩
#guard Date.ofDays (observationsEnd [] ⟨2022, 4, 2⟩) == ⟨2022, 7, 4⟩
#guard Date.ofDays (approvalDeadline [] ⟨2022, 4, 2⟩) == ⟨2022, 9, 2⟩
-- External programme, strategy document adopted on 30 June 2022: nine months, 30 March 2023.
#guard Date.ofDays (submissionDeadline [] (some ⟨2022, 6, 30⟩)) == ⟨2023, 3, 30⟩
-- Amendment submitted on Monday 16 March 2026: observations until Monday 18 May 2026 (16 May is
-- a Saturday), decision by 16 July 2026.
#guard Date.ofDays (amendmentObservationsEnd [] ⟨2026, 3, 16⟩) == ⟨2026, 5, 18⟩
#guard Date.ofDays (amendmentDecisionDeadline [] ⟨2026, 3, 16⟩) == ⟨2026, 7, 16⟩
-- Art. 19(5): priority of EUR 10 m in a EUR 100 m programme: EUR 1 m may move without a
-- decision, EUR 1,1 m may not; a priority of EUR 60 m is limited by the 5 % (EUR 5 m).
#guard transferWithoutDecision 1000000 10000000 100000000
#guard !transferWithoutDecision 1100000 10000000 100000000
#guard transferWithoutDecision 5000000 60000000 100000000
#guard !transferWithoutDecision 5000001 60000000 100000000

/-! ## Monitoring and reporting (Arts. 28, 32, 33, 35, 36) -/

-- Approval notified on Friday 2 September 2022.
#guard Date.ofDays (monitoringCommitteeDeadline [] ⟨2022, 9, 2⟩) == ⟨2022, 12, 2⟩
#guard Date.ofDays (websiteDeadline [] ⟨2022, 9, 2⟩) == ⟨2023, 3, 2⟩
-- Evaluation plan: 2 September 2023 is a Saturday, so Monday 4 September 2023.
#guard Date.ofDays (evaluationPlanDeadline [] ⟨2022, 9, 2⟩) == ⟨2023, 9, 4⟩
#guard transmissionDue ⟨2026, 4, 30⟩ false
#guard !transmissionDue ⟨2026, 4, 30⟩ true
#guard transmissionDue ⟨2030, 1, 31⟩ true
#guard !transmissionDue ⟨2030, 7, 31⟩ false
#guard !transmissionDue ⟨2021, 10, 31⟩ false
#guard finalReportDeadline false == ⟨2031, 2, 15⟩
-- Report received 15 February 2031, no observations: deemed accepted after 15 July 2031.
#guard !finalReportDeemedAccepted [] ⟨2031, 2, 15⟩ false ⟨2031, 7, 15⟩
#guard finalReportDeemedAccepted [] ⟨2031, 2, 15⟩ false ⟨2031, 7, 16⟩
#guard !finalReportDeemedAccepted [] ⟨2031, 2, 15⟩ true ⟨2032, 1, 1⟩
#guard visibility true 250000 false == .plaque
#guard visibility false 250000 true == .none
#guard communicationEvent false 5000001 && !communicationEvent false 5000000
#guard maxCommunicationCancellation 300000 == 6000

/-! ## Operations (Arts. 23 to 25) -/

-- Interreg Europe: France and Germany (beneficiaries) and Norway (partner): three countries, two
-- Member States with beneficiaries.
def fr : Partner := ⟨250, true, true⟩
def de : Partner := ⟨276, true, true⟩
def no : Partner := ⟨578, false, false⟩
def ch : Partner := ⟨756, false, false⟩
#guard partnershipOk (.interregional .interregEurope) false (.partners [fr, de, no])
#guard !partnershipOk (.interregional .interregEurope) false (.partners [fr, no, ch])
#guard partnershipOk (.internalCB true) false (.partners [fr, ch])
-- PEACE PLUS: a single-country operation is allowed.
#guard partnershipOk (.internalCB true) true (.partners [⟨372, true, true⟩])
-- An EGTC with members from two countries as sole partner: enough for strand A, not for URBACT.
#guard partnershipOk (.internalCB true) false (.sole (.crossBorderBody 2 true))
#guard !partnershipOk (.interregional .urbact) false (.sole (.crossBorderBody 2 true))
-- Art. 23(7): a sole partner registered outside the participating Member States.
#guard !partnershipOk (.internalCB true) false (.sole (.instrumentBody false))
#guard cooperationOk false true true false true
#guard !cooperationOk false true false true true
#guard cooperationOk true false false true true
#guard needsLeadPartner (.partners [fr, de]) && !needsLeadPartner (.sole (.instrumentBody true))
-- Small project funds in a EUR 100 m programme.
#guard spfWithinCeiling 20000000 100000000 && !spfWithinCeiling 20000001 100000000
#guard spfManagementOk 4000000 20000000 && !spfManagementOk 4000001 20000000
#guard smallProjectSCOMandatory 100000 false && !smallProjectSCOMandatory 100000 true
#guard !smallProjectSCOMandatory 100001 false
#guard !mustSupportSmallProjects (.interregional .urbact) && mustSupportSmallProjects .outermost

/-! ## Technical assistance and costs (Arts. 27, 39, 41, 52, 57) -/

#guard taAmount (.internalCB true) 10000 60000000 1000000 == some 70000
#guard taAmount .transnational 4000 60000000 1000000 == some 100000
#guard taAmount .transnational 6000 60000000 1000000 == some 80000
#guard taAmount .outermost 10000 29999999 1000000 == none
#guard taTopUp 40000000 == 500000 && taTopUp 50000001 == 0 && taTopUp 30000000 == 500000
#guard staffFlatRateOk 20000 100000 && !staffFlatRateOk 20001 100000
#guard travelFlatRateOk 3000 20000 && !travelFlatRateOk 3001 20000
#guard recoveryWaivable 250 && !recoveryWaivable 251
#guard largeInfrastructure 2500000 && !largeInfrastructure 2499999

/-! ## Financial management (Arts. 49, 51, 59, CPR Arts. 63, 105) -/

#guard prefinancing 100000000 2023 == 3000000
#guard prefinancing 100000000 2027 == 0
-- Approved on 20 November 2023: the 2023 instalment within 60 days, by 19 January 2024.
#guard prefinancingDeadline 2023 ⟨2023, 11, 20⟩ == ⟨2024, 1, 19⟩
#guard prefinancingDeadline 2024 ⟨2023, 11, 20⟩ == ⟨2024, 6, 30⟩
#guard auditStep 250 180 == .residualRateComputed
#guard auditStep 250 210 == .additionalWork
#guard auditStep 200 900 == .none
#guard auditOpinionDeadline 2026 false == ⟨2027, 2, 15⟩
#guard auditOpinionDeadline 2026 true == ⟨2027, 3, 1⟩
#guard decommitmentDate 2023 == ⟨2026, 12, 31⟩
-- 2023 commitment of EUR 10 m, EUR 8 m covered, EUR 0,5 m blocked by a suspensive appeal.
#guard decommitted 10000000 8000000 500000 == 1500000
#guard eligibleInTime ⟨2022, 3, 1⟩ false ⟨2021, 1, 1⟩
#guard !eligibleInTime ⟨2022, 3, 1⟩ false ⟨2020, 12, 31⟩
#guard eligibleInTime ⟨2022, 3, 1⟩ false ⟨2029, 12, 31⟩
#guard !eligibleInTime ⟨2022, 3, 1⟩ false ⟨2030, 12, 15⟩
#guard eligibleInTime ⟨2022, 3, 1⟩ true ⟨2030, 12, 15⟩

/-! ## Mid-term review (Reg. 2025/1914) -/

-- Amendment request of 15 November 2025 moving 12 % to dedicated priorities.
def mtr12 : MtrStatus := ⟨some ⟨2025, 11, 15⟩, 1200⟩
#guard mtr12.meetsThreshold
#guard additionalPrefinancingBp mtr12 == 150
#guard programmeEligibilityEnd mtr12 == ⟨2030, 12, 31⟩
-- 9,9 % is not enough.
#guard additionalPrefinancingBp ⟨some ⟨2025, 11, 15⟩, 990⟩ == 0
#guard programmeEligibilityEnd ⟨some ⟨2025, 11, 15⟩, 990⟩ == ⟨2029, 12, 31⟩
#guard exceptionalPrefinancingBp true ⟨2025, 2, 10⟩ == 3000

/-! ## Delegated acts (Art. 62) -/

#guard Date.ofDays (objectionEnd [] ⟨2027, 3, 15⟩ false) == ⟨2027, 5, 17⟩
#guard delegatedInForce [] ⟨2027, 3, 15⟩ false false false ⟨2027, 5, 18⟩
#guard !delegatedInForce [] ⟨2027, 3, 15⟩ false true false ⟨2027, 12, 1⟩
#guard applicableRegulation 2014 == "Regulation (EU) No 1299/2013"

end EuLaw.Regional.InterregTests
