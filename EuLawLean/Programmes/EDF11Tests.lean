import EuLawLean.Programmes.EDF11

/-!
# Implementation of the 11th EDF: tests

Worked cases for `EDF11.lean` (Council Regulation (EU) 2015/322, OJ version, no amending act
recorded by CELLAR). Amounts are in euro cents. The voting rule and the weights below are
illustrative: the real ones are in Art. 8(2) and (3) of the Internal Agreement, which was not
read in this run. Partners, programmes and dates are illustrative.
-/

namespace EuLaw.Programmes.EDF11.Tests

open EuLaw.Time EuLaw.Programmes.EDF11

/-! ## Dates and envelope (Art. 21, recital 3, Art. 8) -/

#guard entryIntoForce == ⟨2015, 3, 6⟩
#guard !inForce ⟨2015, 3, 5⟩
#guard inForce ⟨2026, 12, 11⟩
#guard aggregateAmount == 3050600000000
#guard acpAmount + octAmount + supportExpenditure == aggregateAmount
#guard financialRegulation ⟨2018, 12, 5⟩ == .reg2015_323
#guard financialRegulation ⟨2018, 12, 6⟩ == .reg2018_1877

/-! ## Objectives and allocation (Arts. 1, 3, 4, 6) -/

#guard odaAimMet 90 100
#guard !odaAimMet 89 100
#guard !fundableDespite1257 true false
#guard fundableDespite1257 true true
#guard fundableDespite1257 false false
#guard withinFinancialLimits [eurMillion 100, eurMillion 200] (eurMillion 300)
#guard !withinFinancialLimits [eurMillion 100, eurMillion 201] (eurMillion 300)
#guard priorityInAllocation .fragile
#guard !priorityInAllocation .other
#guard adHocReviewAvailable .postCrisis
#guard !adHocReviewAvailable .lowIncome
#guard programmingMode true == .managedByCommission
#guard programmingMode false == .joint
#guard concentrationRespected 3
#guard !concentrationRespected 4

/-! ## Strategy papers (Art. 5) -/

-- A small island state with EUR 50 million exactly: no strategy paper.
def islandState : Partner := ⟨false, eurMillion 50, [], true⟩
-- One cent more and no other option: a strategy paper.
def islandStatePlus : Partner := ⟨false, eurMillion 50 + 1, [], true⟩
-- A country whose new national cycle starts in July 2016.
def cycleCountry : Partner := ⟨false, eurMillion 400, [.newNationalCycle ⟨2016, 7, 1⟩], true⟩
-- The same with a cycle starting on 1 January 2017: too late.
def lateCycle : Partner := ⟨false, eurMillion 400, [.newNationalCycle ⟨2017, 1, 1⟩], true⟩
-- A country invoking a regional joint strategy (point (d) is for regions only).
def countryRegional : Partner := ⟨false, eurMillion 400, [.regionalJointStrategy], true⟩
def regionJoint : Partner := ⟨true, eurMillion 400, [.regionalJointStrategy], true⟩
-- A partner refusing the options.
def refusing : Partner := ⟨false, eurMillion 10, [.developmentPlan], false⟩

#guard !islandState.strategyPaperRequired
#guard islandStatePlus.strategyPaperRequired
#guard !cycleCountry.strategyPaperRequired
#guard lateCycle.strategyPaperRequired
#guard countryRegional.strategyPaperRequired
#guard !regionJoint.strategyPaperRequired
#guard refusing.strategyPaperRequired
#guard drafter .intraACP == .commissionAndAcpSecretariat
#guard drafter .regional == .unionAndPartner

def fullMip : Mip := ⟨mipElements, true, true⟩
def mipNoIndicators : Mip := ⟨mipElements.filter (· != .performanceIndicators), true, true⟩
#guard fullMip.lawful false
#guard !mipNoIndicators.lawful false
#guard (Mip.mk mipElements false false).lawful true
#guard !(Mip.mk mipElements false false).lawful false

/-! ## Programming documents (Art. 7) -/

#guard programmingRoute .approval == .committee
#guard programmingRoute .substantialModification == .committee
#guard programmingRoute .urgentModification == .urgency
#guard jpaTransmissionLawful ⟨2014, 6, 2⟩ ⟨2014, 6, 2⟩
#guard !jpaTransmissionLawful ⟨2014, 6, 2⟩ ⟨2014, 6, 9⟩
#guard !eligibleWithoutSignedDocument false

/-! ## Action programmes and measures (Art. 9) -/

#guard multiannualLawful true 3
#guard !multiannualLawful true 4
#guard !multiannualLawful false 2
#guard specialMeasureGround false true false
#guard !specialMeasureGround false false false
#guard !needsCommittee .annualProgramme (eurMillion 5)
#guard needsCommittee .annualProgramme (eurMillion 5 + 1)
#guard !needsCommittee .specialMeasure (eurMillion 10)
#guard needsCommittee .specialMeasure (eurMillion 10 + 1)
#guard needsCommittee .supportExpenditureProgramme 1
#guard adoptionRoute .annualProgramme (eurMillion 4) false == .commissionInforms
#guard adoptionRoute .annualProgramme (eurMillion 40) true == .committee
#guard adoptionRoute .specialMeasure (eurMillion 40) true == .urgency
#guard adoptionRoute .specialMeasure (eurMillion 8) false == .commissionInforms
-- Urgency below the threshold: the Commission adopts alone and informs the Committee.
#guard adoptionRoute .individualMeasure (eurMillion 2) true == .commissionInforms
#guard adoptionRoute .individualMeasure (eurMillion 6) true == .urgency
#guard amendmentRoute .annualProgramme (eurMillion 90) (eurMillion 80) .extendPeriod false true == .commissionInforms
#guard amendmentRoute .annualProgramme (eurMillion 100) (eurMillion 80) (.budgetChange (eurMillion 20)) false true == .urgency

-- Budget changes on a EUR 30 million programme: below 20 % (EUR 6 million) is non-substantial.
#guard nonSubstantial (eurMillion 30) (.budgetChange (eurMillion 5)) false
#guard !nonSubstantial (eurMillion 30) (.budgetChange (eurMillion 6)) false
#guard !nonSubstantial (eurMillion 30) (.budgetChange (eurMillion 5)) true
-- On EUR 80 million, EUR 10 million (12,5 %) is still non-substantial; EUR 10 million and one
-- cent is not.
#guard nonSubstantial (eurMillion 80) (.budgetChange (eurMillion 10)) false
#guard !nonSubstantial (eurMillion 80) (.budgetChange (eurMillion 10 + 1)) false
#guard nonSubstantial (eurMillion 80) .extendPeriod false
#guard !nonSubstantial (eurMillion 80) .other false
#guard amendmentRoute .annualProgramme (eurMillion 90) (eurMillion 80) (.budgetChange (eurMillion 10)) false false == .commissionInforms
#guard amendmentRoute .annualProgramme (eurMillion 100) (eurMillion 80) (.budgetChange (eurMillion 20)) false false == .committee
#guard amendmentRoute .supportExpenditureProgramme (eurMillion 1) (eurMillion 1) .extendPeriod false false == .committee

-- One month to inform the Committee: adopted Wednesday 10 December 2025, the month ends on
-- Saturday 10 January 2026, so the deadline moves to Monday 12 January 2026.
#guard Date.ofDays (informDeadline [] ⟨2025, 12, 10⟩) == ⟨2026, 1, 12⟩

/-! ## Voting in the EDF Committee (Arts. 9(4) and 14(3)), illustrative rule -/

def rule : QMRule := ⟨7000, 3, 3100, 0⟩
def allFor : List Ballot := [⟨30, .favour⟩, ⟨25, .favour⟩, ⟨20, .favour⟩, ⟨15, .favour⟩, ⟨10, .favour⟩]
def bigThreeFor : List Ballot := [⟨30, .favour⟩, ⟨25, .favour⟩, ⟨20, .favour⟩, ⟨15, .against⟩, ⟨10, .abstain⟩]
def twoFor : List Ballot := [⟨30, .favour⟩, ⟨25, .favour⟩, ⟨20, .abstain⟩, ⟨15, .against⟩, ⟨10, .against⟩]
def blocking : List Ballot := [⟨30, .against⟩, ⟨25, .against⟩, ⟨20, .against⟩, ⟨15, .abstain⟩, ⟨10, .abstain⟩]

#guard opinion rule allFor == .favourable
#guard opinion rule bigThreeFor == .favourable
#guard opinion rule twoFor == .noOpinion
#guard opinion rule blocking == .unfavourable
#guard totalWeight allFor == 100
-- Withdrawal requests: 30 + 10 = 40 % supports withdrawal, a blocking minority; 30 % does not.
def withdrawFor : List Ballot := [⟨30, .favour⟩, ⟨25, .against⟩, ⟨20, .against⟩, ⟨15, .against⟩, ⟨10, .favour⟩]
def withdrawWeak : List Ballot := [⟨30, .favour⟩, ⟨25, .against⟩, ⟨20, .against⟩, ⟨15, .against⟩, ⟨10, .against⟩]
#guard withdrawal rule withdrawFor false == .resubmittedAsIndividualMeasure
#guard withdrawal rule withdrawFor true == .dropped
#guard withdrawal rule withdrawWeak false == .kept

/-! ## Deadlines and outcomes (Art. 14) -/

#guard opinionLimitLawful 30
#guard !opinionLimitLawful 31
-- Draft submitted Monday 2 March 2026: a 45-day limit is capped at 30 days (1 April 2026).
#guard Date.ofDays (opinionDeadline [] ⟨2026, 3, 2⟩ 45) == ⟨2026, 4, 1⟩
#guard Date.ofDays (opinionDeadline [] ⟨2026, 3, 2⟩ 10) == ⟨2026, 3, 12⟩
-- Communication to the Council on Monday 2 February 2026.
#guard Date.ofDays (deferralEnd [] ⟨2026, 2, 2⟩ false) == ⟨2026, 3, 4⟩
#guard Date.ofDays (deferralEnd [] ⟨2026, 2, 2⟩ true) == ⟨2026, 4, 3⟩
#guard result rule .unfavourable true [] ⟨2026, 2, 2⟩ false (some (⟨2026, 3, 2⟩, allFor)) == .councilDecision
#guard result rule .unfavourable true [] ⟨2026, 2, 2⟩ false (some (⟨2026, 3, 20⟩, allFor)) == .appliesAfterDeferral
#guard result rule .unfavourable true [] ⟨2026, 2, 2⟩ true (some (⟨2026, 3, 20⟩, allFor)) == .councilDecision
#guard result rule .unfavourable true [] ⟨2026, 2, 2⟩ false (some (⟨2026, 3, 2⟩, twoFor)) == .appliesAfterDeferral
#guard result rule .favourable false [] ⟨2026, 2, 2⟩ false none == .appliesAfterDeferral
#guard result rule .noOpinion true [] ⟨2026, 2, 2⟩ false none == .appliesImmediately
-- Urgent measure adopted Friday 5 June 2026: submission by Friday 19 June 2026.
#guard Date.ofDays (urgentSubmissionDeadline [] ⟨2026, 6, 5⟩) == ⟨2026, 6, 19⟩
#guard urgentMeasureRepealed .unfavourable
#guard !urgentMeasureRepealed .noOpinion
#guard budgetSupportInformedInTime ⟨2026, 5, 1⟩ ⟨2026, 5, 4⟩
#guard !budgetSupportInformedInTime ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩

/-! ## Contributions, taxes, controls (Arts. 10 to 13) -/

#guard overallAllocationAfter aggregateAmount (eurMillion 20) == aggregateAmount
#guard assignedRevenue true true
#guard !assignedRevenue true false
#guard informedBodies true == .councilAndIfCommittee
#guard contributionInformedInTime ⟨2026, 1, 5⟩ ⟨2026, 2, 1⟩
#guard !taxEligible true true
#guard taxEligible false true
#guard agreementCompliant [.olaf, .commission, .courtOfAuditors]
#guard !agreementCompliant [.commission, .courtOfAuditors]

/-! ## African Peace Facility (Art. 15) -/

def apf : ApfProgramme := ⟨true, true, true, true⟩
def apfNoRequest : ApfProgramme := ⟨false, true, true, true⟩
#guard apfAdoptable rule apf allFor
#guard !apfAdoptable rule apfNoRequest allFor
#guard !apfAdoptable rule apf twoFor
#guard apfInterventionMayProceed true false false
#guard !apfInterventionMayProceed true true false
#guard !apfInterventionMayProceed false false true

/-! ## Investment Facility (Art. 16) -/

#guard ifVotes .memberState
#guard !ifVotes .commission
#guard chairTermEnd ⟨2025, 3, 15⟩ == ⟨2027, 3, 15⟩
#guard meetingsSufficient 4
#guard !meetingsSufficient 3
#guard !eibMayProceed .interestSubsidy false
#guard eibMayProceed .noOpinionRequired false
#guard eibMayProceed .afterCommissionNegative true
-- Proposal submitted Tuesday 1 September 2026: three weeks end on Tuesday 22 September 2026.
#guard Date.ofDays (commissionWindowEnd [] ⟨2026, 9, 1⟩) == ⟨2026, 9, 22⟩
#guard commissionStance [] ⟨2026, 9, 1⟩ ⟨2026, 9, 23⟩ none == .deemedFavourable
#guard commissionStance [] ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ none == .pending
#guard commissionStance [] ⟨2026, 9, 1⟩ ⟨2026, 9, 30⟩ (some ⟨2026, 9, 22⟩) == .negative
#guard commissionStance [] ⟨2026, 9, 1⟩ ⟨2026, 9, 30⟩ (some ⟨2026, 9, 25⟩) == .deemedFavourable
#guard finalProposalInTime ⟨2026, 10, 1⟩ ⟨2026, 10, 15⟩
#guard !finalProposalInTime ⟨2026, 10, 2⟩ ⟨2026, 10, 15⟩
#guard increaseWithinDiscretion (eurMillion 50) (eurMillion 60) true
#guard !increaseWithinDiscretion (eurMillion 50) (eurMillion 60 + 1) true
#guard !increaseWithinDiscretion (eurMillion 50) (eurMillion 55) false
#guard subAllocationLawful (eurMillion 2) (eurMillion 2)

/-! ## Participation and reporting (Arts. 17 to 19) -/

#guard eligibleForRegionalFunds .nonAcpDevelopingCountry true true true true
#guard !eligibleForRegionalFunds .nonAcpDevelopingCountry true false true true
#guard !eligibleForRegionalFunds .oct true true true true
#guard additionalFunding .outermostRegion
#guard !annualReportDue 2015
#guard annualReportDue 2016
#guard reportRecipients.length == 4
#guard followUpReportDate ⟨2026, 3, 10⟩ == ⟨2027, 3, 10⟩
#guard performanceReviewDeadline == ⟨2018, 12, 31⟩

end EuLaw.Programmes.EDF11.Tests
