import EuLawLean.Aviation.AirTransportCompetition

/-!
# Regulation (EU) 2019/712: concrete cases

Carriers, third countries, amounts and dates are hypothetical but realistic. Amounts in euro
cents, deadlines computed under Regulation (EEC, Euratom) No 1182/71 with no public holidays.
-/

namespace EuLaw.Aviation.AirTransportCompetition.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions EuLaw.Institutions.Comitology
open EuLaw.Aviation.AirTransportCompetition

/-! ## Art. 1 and Art. 2: subject matter and definitions -/

def fullScope : Scope :=
  { investigations := true, redressiveMeasures := true, unionAndThirdCountryCarriers := true,
    injuryToUnionAirCarriers := true }
#guard fullScope.full
#guard preservedProvisions == ["31993R0095 Art. 12", "31996L0067 Art. 20"]

-- Art. 2(2): a remunerated passenger flight is an air transport service; a free positioning
-- flight is not.
#guard airTransportService true false false true
#guard !airTransportService false false false true
#guard !airTransportService true false false false

-- Art. 2(5): a third-country entity needs both jurisdiction and involvement.
#guard thirdCountryEntity true true
#guard !thirdCountryEntity true false

-- Art. 2(8): differentiation of airport charges without objective justification is
-- discrimination; the same differentiation justified by cost differences is not.
def chargeDifferentiation : Discrimination :=
  { differentiation := true, objectiveJustification := false }
def justifiedChargeDifference : Discrimination :=
  { differentiation := true, objectiveJustification := true }
#guard chargeDifferentiation.isDiscrimination
#guard !justifiedChargeDifference.isDiscrimination

-- Art. 2(9): a third-country grant of EUR 40 million to one carrier, conferring a benefit and
-- limited to that carrier, is a subsidy; the same transfer to all carriers is not specific.
def stateGrant : Subsidy :=
  { form := .transferOfFunds, byThirdCountryGovernmentOrPublicBody := true,
    confersBenefit := true, specific := true }
def generalFuelTaxCredit : Subsidy :=
  { form := .revenueForegone, byThirdCountryGovernmentOrPublicBody := true,
    confersBenefit := true, specific := false }
#guard stateGrant.isSubsidy
#guard !generalFuelTaxCredit.isSubsidy

-- Art. 2(7): a threat of injury needs all four elements.
def imminentThreat : ThreatOfInjury :=
  { clearlyForeseeable := true, veryLikely := true, imminent := true,
    attributableBeyondReasonableDoubt := true }
def remoteThreat : ThreatOfInjury :=
  { clearlyForeseeable := true, veryLikely := true, imminent := false,
    attributableBeyondReasonableDoubt := true }
#guard imminentThreat.isThreat
#guard !remoteThreat.isThreat

-- Art. 2(10) and 2(11): only a licensed carrier is a Union air carrier.
def unionCarrier : AirCarrier := { licensingMemberState := some 7 }
def thirdCountryCarrier : AirCarrier := { licensingMemberState := none }
#guard unionCarrier.isUnion
#guard !thirdCountryCarrier.isUnion
#guard ({ carrier := unionCarrier, allegedlyInjured := true } : UnionAirCarrierConcerned).isConcerned
#guard !({ carrier := thirdCountryCarrier, allegedlyInjured := true } :
  UnionAirCarrierConcerned).isConcerned

/-! ## Art. 3: Union interest -/

def unionInterestOK : UnionInterest :=
  { allInterestsAsWhole := true, priorityConsumersAndConnectivity := true, socialFactors := true,
    eliminatePracticeRestoreCompetition := true, evidenceSupported := true,
    allPartiesGivenOpportunity := true }
def unionInterestNoPriority : UnionInterest :=
  { unionInterestOK with priorityConsumersAndConnectivity := false }
#guard unionInterestOK.valid
#guard !unionInterestNoPriority.valid

-- Art. 3(4): the facts and considerations are available on request unless Art. 8 blocks them.
#guard factsAvailableOnRequest true true
#guard !factsAvailableOnRequest true false
#guard factsAvailableOnRequest false false

/-! ## Art. 4: initiation of proceedings -/

-- A written complaint by an association of Union air carriers, lodged on 10 May 2019, with all
-- three prima facie elements and a significant impact on the carriers.
def complaint : Complaint :=
  { source := .associationOfUnionAirCarriers, written := true,
    practiceByThirdCountryOrEntity := true, injuryOrThreat := true, causalLink := true,
    systemicIssue := false, significantImpact := true, lodged := ⟨2019, 5, 10⟩,
    withdrawnBeforeInitiation := false }
#guard complaint.primaFacie
#guard complaint.admissible
#guard !complaint.shallNotInitiate

-- Art. 4(1): no causal link, no initiation.
def complaintNoLink : Complaint := { complaint with causalLink := false }
#guard !complaintNoLink.admissible

-- Art. 4(4): neither systemic nor significant impact: the Commission shall not initiate.
def minorComplaint : Complaint :=
  { complaint with systemicIssue := false, significantImpact := false }
#guard minorComplaint.shallNotInitiate

-- Art. 4(1): own initiative needs no writing.
def ownInitiativeCase : Complaint :=
  { complaint with source := .ownInitiative, written := false }
#guard ownInitiativeCase.admissible

-- Art. 4(9): withdrawn before initiation, the complaint is not considered lodged.
def withdrawnComplaint : Complaint := { complaint with withdrawnBeforeInitiation := true }
#guard !withdrawnComplaint.consideredLodged

-- Art. 4(6): 60 days from Friday 10 May 2019 end on Tuesday 9 July 2019 (a working day).
#guard insufficiencyNoticeDeadline [] complaint == ⟨2019, 7, 9⟩
-- Art. 4(6): the complainant then has 45 days, ending on Friday 23 August 2019.
#guard additionalEvidenceDeadline [] (insufficiencyNoticeDeadline [] complaint) == ⟨2019, 8, 23⟩
-- Art. 4(7): the initiation decision is due within five months, on Thursday 10 October 2019.
#guard initiationDecisionDeadline [] complaint == ⟨2019, 10, 10⟩
-- Art. 4(8)(b): the notice period is at least 30 days.
#guard minNoticePeriodDays ≥ 30

example : (insufficiencyNoticeDeadline [] complaint).toDays = complaint.lodged.toDays + 60 := by
  decide
example : initiationDecisionDeadline [] complaint = ⟨2019, 10, 10⟩ := by
  decide

/-! ## Art. 5: the investigation -/

def investigationOK : Investigation :=
  { begun := true, determinesCause := true, connectivityInUnionInterest := true,
    informationSoughtAndVerified := true, incompleteAcceptedNeitherFalseNorMisleading := true,
    rejectionExplained := true, memberStateSupport := true, thirdCountryEntityConsent := true,
    thirdCountryGovernmentNotifiedNoObjection := true, timelyPartiesHeard := true,
    nonConfidentialInfoConsultable := true }
#guard investigationOK.thirdCountryVisitPossible

-- Art. 5(8): without the government's notification and lack of objection, no third-country
-- investigation.
def consentOnly : Investigation :=
  { investigationOK with thirdCountryGovernmentNotifiedNoObjection := false }
#guard !consentOnly.thirdCountryVisitPossible

/-! ## Art. 6 and Art. 11: suspension and durations -/

#guard mandatorySuspensionWindowDays == 15
#guard mandatorySuspension true true true
#guard !mandatorySuspension true true false
#guard suspensionEliminationMonths == 12
#guard disputeInitiationMonths == 3
#guard urgentResumeMonths == 9
#guard urgentResumeMaxMonths == 12

-- Art. 11: 9 months in urgency, 12 months of investigation, 20 months of proceedings, at most
-- 6 months before resumption.
#guard urgentProceedingsMonths < investigationMonths ∧ investigationMonths < proceedingsMonths
#guard resumeDeadlineMonths == 6
#guard totalProceedingsMonths 4 == 24
#guard countedDuration 20 5 == 15

/-! ## Art. 7 to Art. 10: cooperation, confidentiality, findings, disclosure -/

def cooperationOK : MemberStateCooperation :=
  { meetingsNotifiedWithAgenda := true, disputeSettlementReported := true,
    commissionInvitedWhereAppropriate := true }
#guard cooperationOK.compliant
#guard !({ cooperationOK with disputeSettlementReported := false } : MemberStateCooperation).compliant

def confidentialityOK : Confidentiality :=
  { goodCauseShown := true, nonConfidentialSummary := true, usedOnlyForRequestedPurpose := true,
    notRevealedWithoutPermission := true, unjustifiedRequestDisregarded := true }
#guard confidentialityOK.coreDuties
#guard mayInitiateAnotherInvestigation
#guard findingsOnAvailableFacts true false false
#guard !findingsOnAvailableFacts false false false
#guard disregardedIfFalseOrMisleading true false
#guard !disregardedIfFalseOrMisleading false false

-- Art. 10(1): disclosed exactly one month before the committee meeting: timely; disclosed one
-- day before: not timely.
#guard disclosureTimely ⟨2019, 5, 10⟩ ⟨2019, 6, 10⟩
#guard !disclosureTimely ⟨2019, 6, 9⟩ ⟨2019, 6, 10⟩
-- Art. 10(3): at least 14 days for additional information.
#guard minAdditionalInfoDays == 14

/-! ## Art. 12 and Art. 13: injury and termination -/

def injuryOK : InjuryDetermination :=
  { basedOnEvidence := true, carrierSituation := true, marketSituation := true,
    investigationPeriodIncludesAlleged := true, otherFactorsDisregarded := true }
#guard injuryOK.valid

-- Art. 12(4): an investigation period from 1 January 2018 to 31 December 2019 includes the
-- alleged injury period from 1 March 2019 to 30 June 2019, but not one ending in 2020.
#guard investigationPeriodIncludes ⟨2018, 1, 1⟩ ⟨2019, 12, 31⟩ ⟨2019, 3, 1⟩ ⟨2019, 6, 30⟩
#guard !investigationPeriodIncludes ⟨2018, 1, 1⟩ ⟨2019, 12, 31⟩ ⟨2019, 3, 1⟩ ⟨2020, 1, 31⟩
#guard attributedToPractice false
#guard !attributedToPractice true

def threatOK : ThreatDetermination :=
  { clearEvidence := true, clearlyForeseeable := true, veryLikely := true, imminent := true,
    attributableBeyondReasonableDoubt := true, totalityConclusive := true }
#guard threatOK.valid
#guard !({ threatOK with clearEvidence := false } : ThreatDetermination).valid

-- Art. 13: no established causal link forces termination without redressive measures.
def groundsNoLink : TerminationGrounds :=
  { practiceNotEstablished := false, injuryNotEstablished := false, causalLinkNotEstablished := true,
    againstUnionInterest := false, practiceEliminated := false, injuryEliminated := false }
#guard groundsNoLink.anyGround
#guard shallTerminateWithoutMeasures false false groundsNoLink
-- A withdrawn complaint with the Commission continuing on its own initiative does not force
-- termination when no ground holds.
def groundsNone : TerminationGrounds :=
  { practiceNotEstablished := false, injuryNotEstablished := false, causalLinkNotEstablished := false,
    againstUnionInterest := false, practiceEliminated := false, injuryEliminated := false }
#guard !shallTerminateWithoutMeasures true true groundsNone
#guard !shallTerminateWithoutMeasures false false groundsNone
#guard terminationDecisionPublished true true

/-! ## Art. 14 and Art. 15: redressive measures and review -/

-- Art. 14(3) and (5): a financial duty and an operational measure are redressive; traffic-rights
-- actions are not.
#guard Measure.isRedressive (.financialDuty 5000000)
#guard Measure.isRedressive (.operational 3000000)
#guard !Measure.isRedressive .suspendTrafficRights
#guard !Measure.isRedressive .limitTrafficRights

-- Art. 14(4): injury of EUR 50 000 (5 000 000 cents); a duty of EUR 50 000 offsets it, a duty of
-- EUR 50 000.01 does not.
#guard Measure.offsetsInjury (.financialDuty 5000000) 5000000
#guard !Measure.offsetsInjury (.financialDuty 5000001) 5000000
#guard Measure.offsetsInjury (.operational 4000000) 5000000

-- Art. 14(3)(b): reciprocal operational measures are preferred when compatible.
#guard reciprocalOperationalPreferred true true true
#guard !reciprocalOperationalPreferred true false true

-- Art. 14(1) and (2): injury caused by the practice forces measures absent an Art. 13 ground;
-- threat-based measures wait for actual injury.
#guard shallAdoptRedressive true true false
#guard !shallAdoptRedressive true true true
#guard threatMeasureInForce true
#guard !threatMeasureInForce false
#guard avoidsAgreementViolation true
#guard adoptionDecisionPublished true true

-- Art. 15: measures remain in force only while practice, injury and causal link persist; any of
-- the three triggers opens a review.
#guard remainsInForce true true true
#guard !remainsInForce false true true
#guard !remainsInForce true true false
#guard reviewTriggered false false true
#guard !reviewTriggered false false false
#guard regularWrittenReport true true true true
#guard reviewOutcome true false false

/-! ## Art. 16: committee procedure -/

-- Art. 16(3): a committee in which all 27 Member States abstain delivers no opinion, and the
-- draft implementing act cannot be adopted.
def abstainingBallot : Ballot := ballot2026 (fun _ => .abstain)
#guard examinationOpinion true abstainingBallot == .noOpinion
#guard examinationOutcome committeeContext abstainingBallot == .cannotAdopt
example : examinationOutcome committeeContext abstainingBallot = .cannotAdopt := by
  decide

/-! ## Art. 17 to Art. 19: report, repeal, entry into force -/

def reportOK : ImplementationReport :=
  { regular := true, toParliamentAndCouncil := true, applicationOfRedressiveMeasures := true,
    terminationWithoutMeasures := true, reviewsOfMeasures := true, cooperation := true,
    respectsArt8Confidentiality := true }
#guard reportOK.compliant
#guard mayInviteCommissionToExplain

-- Art. 18: references to the repealed Regulation (EC) No 868/2004 become references to this
-- Regulation.
#guard repealedActs == ["32004R0868"]
#guard construeReference "32004R0868" == "32019R0712"
#guard construeReference "32008R1008" == "32008R1008"

-- Art. 19: adopted 17 April 2019, published 10 May 2019, in force 30 May 2019, exactly twenty
-- days after publication.
#guard adopted == ⟨2019, 4, 17⟩
#guard published == ⟨2019, 5, 10⟩
#guard inForce == ⟨2019, 5, 30⟩
#guard inForce.toDays == published.toDays + 20
example : inForce = ⟨2019, 5, 30⟩ := by decide
example : adopted < published ∧ published < inForce := by decide
#guard bindingInEntiretyAndDirectlyApplicable

-- Art. 6(3): resumption at the nine-month urgency limit, its prolongation and the other cases.
#guard ({ monthsSinceNotification := 9, disputeInitiated := true, outcomeNotEnforced := false,
          allMemberStatesAsk := false, practiceEliminated := false, urgent := true,
          prolongation := 0 } : ResumptionFacts).mayResume
#guard !({ monthsSinceNotification := 9, disputeInitiated := true, outcomeNotEnforced := false,
           allMemberStatesAsk := false, practiceEliminated := false, urgent := true,
           prolongation := 3 } : ResumptionFacts).mayResume
#guard !({ monthsSinceNotification := 11, disputeInitiated := true, outcomeNotEnforced := false,
           allMemberStatesAsk := false, practiceEliminated := false, urgent := false,
           prolongation := 0 } : ResumptionFacts).mayResume
#guard ({ monthsSinceNotification := 3, disputeInitiated := false, outcomeNotEnforced := false,
          allMemberStatesAsk := false, practiceEliminated := false, urgent := false,
          prolongation := 0 } : ResumptionFacts).mayResume

end EuLaw.Aviation.AirTransportCompetition.Tests
