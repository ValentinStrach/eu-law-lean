import EuLawLean.Programmes.UkraineSupportLoan

/-!
# Ukraine Support Loan: tests

Worked cases for `UkraineSupportLoan.lean` (Regulation (EU) 2026/467, consolidated version
`02026R0467-20261104`). Amounts are in euro cents; the dates, amounts and scenarios are
illustrative.
-/

namespace EuLaw.Programmes.UkraineSupportLoan.Tests

open EuLaw.Time EuLaw.Programmes.UkraineSupportLoan

/-! ## Dates (Arts. 4, 13, 26, 29, 30) -/

#guard published == ⟨2026, 2, 26⟩
#guard entryIntoForce == ⟨2026, 2, 27⟩
example : entryIntoForce = ⟨2026, 2, 27⟩ := entryIntoForce_eq
#guard delegationFrom == ⟨2026, 3, 6⟩
example : delegationFrom = entryIntoForce.addDays 7 := delegationFrom_eq
example : subcontractorCutoff < contractSignatureCutoff ∧ contractSignatureCutoff < published ∧
    published < entryIntoForce ∧ entryIntoForce ≤ delegationFrom ∧
    delegationFrom < implementationReportDeadline 2027 ∧
    implementationReportDeadline 2027 < loanAvailabilityEnd ∧
    loanAvailabilityEnd < implementationReportDeadline 2028 ∧
    implementationReportDeadline 2028 < trancheDisbursementDeadline ∧
    trancheDisbursementDeadline < evaluationReportDeadline := dates_in_order
#guard loanAvailableOn ⟨2026, 2, 27⟩
#guard loanAvailableOn ⟨2027, 12, 31⟩
#guard !loanAvailableOn ⟨2028, 1, 1⟩
#guard tranchesTimely [⟨2026, 6, 30⟩, ⟨2028, 12, 31⟩]
#guard !tranchesTimely [⟨2029, 1, 1⟩]
#guard implementationReportDeadline 2027 == ⟨2027, 6, 30⟩
#guard implementationReportDeadline 2028 == ⟨2028, 6, 30⟩
#guard evaluationReportDeadline == ⟨2029, 6, 30⟩

/-! ## Art. 30: application dates, including the Art. 331(1) TFEU latecomer -/

#guard appliesFrom none == entryIntoForce
#guard appliesFrom (some ⟨2026, 7, 1⟩) == ⟨2026, 7, 1⟩
example : entryIntoForce ≤ appliesFrom (some ⟨2026, 7, 1⟩) :=
  latecomer_not_before_entryIntoForce ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ (by decide) (by decide)

/-! ## Objectives, definitions and the Art. 4(4) adjustment (Arts. 1 to 4) -/

#guard specificObjectives.length == 2
example (o : SpecificObjective) : o ∈ specificObjectives := specificObjectives_complete o
#guard DefenceItem.isDefenceProduct .defenceProduct
#guard !DefenceItem.isDefenceProduct .otherProductForDefencePurposes
def participatingMS : MemberState := ⟨"Member State A", true⟩
def nonParticipatingMS : MemberState := ⟨"Member State B", false⟩
#guard !adjustmentEntitled participatingMS
#guard adjustmentEntitled nonParticipatingMS
example (ms : MemberState) (h : ms.participating = true) : adjustmentEntitled ms = false :=
  no_adjustment_for_participating ms h
#guard eraLoans 3000000000000 5000000000000 == 8000000000000
#guard reducedUndisbursed 9000000000000 9000000000000
#guard !reducedUndisbursed 9000000000000 9000000000001
example (u r : Nat) (h : reducedUndisbursed u r = true) : r ≤ u := reducedUndisbursed_le u r h

/-! ## Ceilings, indicative split and the Council implementing decision (Arts. 4, 7, 8) -/

#guard loanMax == 9000000000000
#guard mfaIndicative == 3000000000000
#guard defenceIndicative == 6000000000000
example : mfaIndicative + defenceIndicative = loanMax := indicativeSplit_eq_loanMax
def fullSplit : CouncilDecision := ⟨0, mfaIndicative, defenceIndicative, 4, true⟩
#guard fullSplit.withinLoanMax
#guard fullSplit.total == loanMax
def overSplit : CouncilDecision := ⟨1, mfaIndicative, defenceIndicative, 4, true⟩
#guard !overSplit.withinLoanMax
example (c : CouncilDecision) : c.withinLoanMax = true ↔ c.total ≤ loanMax :=
  withinLoanMax_iff c
example : (⟨0, mfaIndicative, defenceIndicative, 1, true⟩ : CouncilDecision).withinLoanMax = true ∧
    (⟨1, mfaIndicative, defenceIndicative, 1, true⟩ : CouncilDecision).withinLoanMax = false :=
  full_split_within_ceiling

def strategyFull : FinancingStrategy :=
  ⟨⟨2026, 3, 15⟩, mfaIndicative, defenceIndicative, true, true⟩
#guard strategyFull.gapConsistent
#guard positiveAssessment strategyFull
def strategyOver : FinancingStrategy := { strategyFull with gapDefence := defenceIndicative + 1 }
#guard !strategyOver.gapConsistent
#guard !positiveAssessment strategyOver
example (s : FinancingStrategy) (h : s.gapConsistent = true) : s.gapMfa + s.gapDefence ≤ loanMax :=
  gapConsistent_total_le_loanMax s h

/-! ## Precondition (Art. 5) -/

#guard Precondition.full.met
def noCorruption : Precondition := { Precondition.full with fightCorruption := false }
#guard !noCorruption.met
example (p : Precondition) (h : p.fightCorruption = false) : p.met = false :=
  precondition_needs_corruption p h
example (p : Precondition) (h : p.multiPartyParliament = false) : p.met = false :=
  precondition_needs_multiparty p h

/-! ## Art. 13: eligibility thresholds and cutoffs -/

#guard derogationShareOk 1500
#guard derogationShareOk 2500
#guard derogationShareOk 3500
#guard !derogationShareOk 1499
#guard !derogationShareOk 3501
example : derogationShareOk 1499 = false ∧ derogationShareOk 1500 = true :=
  derogationShare_lower_bound
example : derogationShareOk 3500 = true ∧ derogationShareOk 3501 = false :=
  derogationShare_upper_bound
#guard relationshipPriorToCutoff ⟨2025, 5, 27⟩
#guard !relationshipPriorToCutoff ⟨2025, 5, 28⟩
example : relationshipPriorToCutoff subcontractorCutoff = false ∧
    relationshipPriorToCutoff ⟨2025, 5, 27⟩ = true := relationship_boundary
#guard replacementStudyDeadline ⟨2026, 3, 1⟩ == ⟨2028, 3, 1⟩
#guard equivalentProgrammes.all equivalentProgrammeRecognised
example : equivalentProgrammes.all equivalentProgrammeRecognised = true :=
  equivalentProgrammes_recognised
#guard equivalentProgrammeRecognised "2026/2387"
#guard equivalentProgrammeRecognised "2025/1106"
#guard !equivalentProgrammeRecognised "2024/792"
#guard componentCostOk 35 100
#guard componentCostOk 3500 10000
#guard !componentCostOk 351 1000
#guard !componentCostOk 3501 10000
example : componentCostOk 35 100 = true ∧ componentCostOk 3500 10000 = true ∧
    componentCostOk 351 1000 = false ∧ componentCostOk 3501 10000 = false := componentCost_boundary
example (o t : Nat) (h : componentCostOk o t = true) : o ≤ t := componentCostOk_le o t h
#guard designFreedomOk .one false
#guard designFreedomOk .two true
#guard !designFreedomOk .two false
#guard urgentNeedDerogationOk true false
#guard urgentNeedDerogationOk false true
#guard !urgentNeedDerogationOk false false
#guard belowThreshold 699999999
#guard !belowThreshold 700000000
#guard contractSignedInTime ⟨2026, 1, 15⟩
#guard !contractSignedInTime ⟨2026, 1, 14⟩
example : contractSignedInTime contractSignatureCutoff = false ∧
    contractSignedInTime ⟨2026, 1, 15⟩ = true := contract_boundary
def thirdCountryFull : ThirdCountryConditions := ⟨true, true, true⟩
#guard countsForArt13_4 true thirdCountryFull
#guard !countsForArt13_4 false thirdCountryFull
#guard !countsForArt13_4 true { thirdCountryFull with securityPartnership := false }

/-! ## Arts. 14 to 19: schedules, account, monitoring, prioritisation -/

#guard !scheduleRequired .contributionUnionProgramme
#guard scheduleRequired .procurementValidated
#guard expertGroupMembers.length == 5
#guard monthlyReportDeadline [] ⟨2026, 3, 31⟩ == (⟨2026, 4, 14⟩ : Date).toDays
example (hol : List Date) (d : Date) : d.toDays + 10 ≤ monthlyReportDeadline hol d :=
  monthlyReportDeadline_min hol d
#guard monitorOf .procurementValidated true == "Commission"
#guard monitorOf .procurementValidated false == "Participating Member State"
#guard belowThresholdMonitoringOk true true 699999999
#guard !belowThresholdMonitoringOk true false 699999999
#guard belowThresholdMonitoringOk false false 700000000
#guard repurposeEngaged true
#guard mayAddUkraine true true
#guard !mayAddUkraine true false
#guard quantityAmendmentOk true
#guard !quantityAmendmentOk false
#guard fineOk 30000000
#guard !fineOk 30000001
example : fineOk fineCap = true ∧ fineOk (fineCap + 1) = false := fine_boundary
#guard observationsDeadline [] ⟨2026, 6, 1⟩ == (⟨2026, 6, 19⟩ : Date).toDays
example (hol : List Date) (d : Date) :
    d.toDays + minObservationWorkingDays ≤ observationsDeadline hol d :=
  observationsDeadline_min hol d
#guard liabilityWaived true true true
#guard !liabilityWaived true true false

/-! ## Art. 20: repayment triggers, proportional repayment, suspension asymmetry -/

#guard principalRepaymentDeadline ⟨2027, 1, 1⟩ == ⟨2027, 1, 31⟩
#guard nonMonetaryTriggerDate ⟨2026, 10, 2⟩ == ⟨2026, 12, 31⟩
-- Settlement of EUR 10 billion with only the loan outstanding: the full settlement is
-- repayable (Art. 20(2)(k)(i)).
#guard proportionalRepayment 1000000000000 9000000000000 0 0 == 1000000000000
-- Settlement of EUR 50 billion against a EUR 90 billion loan, EUR 30 billion of G7 reparations
-- loans and EUR 20 billion of ERA Loans: the 90/140 share of EUR 50 billion, rounded down.
#guard proportionalRepayment 50000000000000 9000000000000 3000000000000 2000000000000 ==
  32142857142857
example (s o g e : Nat) : proportionalRepayment s o g e ≤ s :=
  proportionalRepayment_le_settlement s o g e
example (s o g e : Nat) : proportionalRepayment s o g e * (o + g + e) ≤ s * o :=
  proportionalRepayment_mul_le s o g e
example (s o g e : Nat) (h : s ≤ o + g + e) :
    proportionalRepayment s o g e ≤ breachRepayment o :=
  proportionalRepayment_le_breach s o g e h
#guard breachRepayment 9000000000000 == 9000000000000
#guard fraudRepayment 123456 == 123456
example : maySuspendRelease true = true ∧ mayAccelerate true false = false ∧
    mayAccelerate true true = true := suspension_acceleration_asymmetry
example (nc rpc : Bool) (h : mayAccelerate nc rpc = true) : maySuspendRelease nc = true :=
  acceleration_implies_suspension nc rpc h

/-! ## Arts. 21 and 22: requests for funds and the borrowing costs subsidy -/

def sixRequests2026 : List Date :=
  [⟨2026, 1, 15⟩, ⟨2026, 3, 15⟩, ⟨2026, 5, 15⟩, ⟨2026, 7, 15⟩, ⟨2026, 9, 15⟩, ⟨2026, 11, 15⟩]
#guard requestsPerYearOk 2026 sixRequests2026
#guard !requestsPerYearOk 2026 (sixRequests2026 ++ [⟨2026, 12, 20⟩])
#guard requestsPerYearOk 2027 sixRequests2026
-- Art. 21(4)(b): against EUR 50 billion accessible, a request of exactly EUR 10 billion is
-- exactly 20 % and needs no detailed justification; one cent more does.
#guard !needsDetailedJustification 1000000000000 5000000000000
#guard needsDetailedJustification 1000000000001 5000000000000
#guard BorrowingCost.subsidyEligible .funding
#guard subsidyAward 500000000 1000000000 == 500000000
#guard subsidyAward 2000000000 1000000000 == 1000000000
example (r a : Nat) : subsidyAward r a ≤ a := subsidyAward_le r a

/-! ## Arts. 23 and 24: release of assistance and financing -/

def releaseWitness : ReleaseAssessment :=
  { precondition := .full, mouFulfilled := true, loanAgreementCompliant := true,
    contractsArt13 := true, methodsNotObjected := true, steps2024_1447 := true,
    art16Obligations := true, justificationAdequate := true }
#guard mfaReleaseOk releaseWitness
#guard defenceReleaseOk releaseWitness
def failedPrecondition : ReleaseAssessment := { releaseWitness with precondition := noCorruption }
#guard !mfaReleaseOk failedPrecondition
#guard !defenceReleaseOk failedPrecondition
example (a : ReleaseAssessment) (h : a.precondition.met = false) : mfaReleaseOk a = false :=
  no_mfa_release_without_precondition a h
example (a : ReleaseAssessment) (h : a.precondition.met = false) : defenceReleaseOk a = false :=
  no_defence_release_without_precondition a h
-- Art. 23(2): within the accessible amount the disbursement equals the contract value.
#guard disbursedDefence [3000000000000, 2000000000000] 9000000000000 == 5000000000000
#guard disbursedDefence [3000000000000, 2000000000000] 4000000000000 == 4000000000000
example (cv : List Nat) (acc : Nat) : disbursedDefence cv acc ≤ acc := disbursedDefence_le cv acc
example (cv : List Nat) (acc : Nat) (h : cv.sum ≤ acc) :
    disbursedDefence cv acc = cv.sum := disbursedDefence_eq_of_le cv acc h
#guard releaseClockOk ⟨2026, 5, 15⟩ ⟨2026, 5, 20⟩
#guard !releaseClockOk ⟨2026, 5, 20⟩ ⟨2026, 5, 15⟩
#guard operationCurrency == "EUR"
#guard !externalActionGuarantee
#guard provisioningRateBp == 0

/-! ## Arts. 25 to 30: delegation, committee, reporting, entry into force -/

#guard securedExchangeSystem
#guard objectionEnd ⟨2026, 12, 31⟩ false == ⟨2027, 2, 28⟩
#guard objectionEnd ⟨2026, 12, 31⟩ true == ⟨2027, 4, 30⟩
example : objectionEnd ⟨2026, 12, 31⟩ false = ⟨2027, 2, 28⟩ ∧
    objectionEnd ⟨2026, 12, 31⟩ true = ⟨2027, 4, 30⟩ := objection_example
#guard revocationEffective ⟨2026, 11, 3⟩ == ⟨2026, 11, 4⟩
#guard examinationProcedureApplies
#guard dialogueEnhanced
#guard informedWithoutDelay true
#guard !informedWithoutDelay false
#guard directlyApplicableInParticipating
#guard coordinationBodies.length == 2

end EuLaw.Programmes.UkraineSupportLoan.Tests
