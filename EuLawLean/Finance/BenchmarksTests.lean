import EuLawLean.Finance.Benchmarks

/-!
# Tests for the Benchmarks Regulation module (Regulation (EU) 2016/1011, consolidated 1 January 2026)

Realistic (hypothetical) cases: an interbank rate on the Commission list, a large equity index,
a regulated-data index, a small index after the 2025/914 scope reform, an opt-in designation,
a third-country index, oil and gold commodity benchmarks, a Paris-aligned benchmark, the
deadlines for authorisation, registration, recognition and Art. 24a, mandatory contribution
plans and the third-country transitional rule.
-/

namespace EuLaw.Finance.Benchmarks.Tests

open EuLaw.Time EuLaw.Finance.Benchmarks

/-! ## Fixtures -/

/-- Test fixture (Art. 20(1)(a)): an interbank rate used for EUR 1 000 billion, panel banks,
    on the Commission list. -/
def interbankRate : Benchmark :=
  { kind := .interestRate, contributedInput := true, majoritySupervised := true,
    totalValue := eurBn 1000, averageValue6m := eurBn 900, onCommissionList := true }

/-- Test fixture (Art. 20(1)(c)): a rate used for EUR 450 billion with few substitutes and
    severe impacts, listed. -/
def rate450 : Benchmark :=
  { kind := .interestRate, contributedInput := true, majoritySupervised := true,
    totalValue := eurBn 450, averageValue6m := eurBn 420, fewSubstitutes := true,
    severeImpact := true, onCommissionList := true }

/-- Test fixture (Art. 20(1)(c)): the same rate with market-led substitutes. -/
def rate450Substitutable : Benchmark := { rate450 with fewSubstitutes := false }

/-- Test fixture (Art. 24(1)(a)): an equity index used for EUR 80 billion on average. -/
def equityIndex : Benchmark := { totalValue := eurBn 120, averageValue6m := eurBn 80 }

/-- Test fixture (Art. 3(1)(24)): a regulated-data index from trading venue data, EUR 700
    billion. -/
def regulatedDataIndex : Benchmark :=
  { regulatedData := true, totalValue := eurBn 700, averageValue6m := eurBn 600 }

/-- Test fixture: a small index used for EUR 5 billion. -/
def smallIndex : Benchmark := { totalValue := eurBn 6, averageValue6m := eurBn 5 }

/-- Test fixture (Art. 24(7)): an index used for EUR 30 billion on average. -/
def midIndex : Benchmark := { totalValue := eurBn 35, averageValue6m := eurBn 30 }

/-- Test fixture (Art. 24(6)): an index of a third-country administrator, EUR 70 billion. -/
def usIndex : Benchmark :=
  { location := .thirdCountry, totalValue := eurBn 800, averageValue6m := eurBn 70 }

/-- Test fixture (Art. 2(2)(g)): an oil price assessment by non-supervised contributors,
    EUR 150 million of notional value. -/
def oil150 : Benchmark :=
  { kind := .commodity, contributedInput := true, averageNotional12m := eurMio 150 }

/-- Test fixture (Art. 2(1c)): the same with EUR 250 million. -/
def oil250 : Benchmark := { oil150 with averageNotional12m := eurMio 250 }

/-- Test fixture (Art. 2(1c)(c)): a nationally recognised critical gold benchmark. -/
def goldCritical : Benchmark :=
  { kind := .commodity, contributedInput := true, preciousMetal := true,
    nationallyRecognised := true, onCommissionList := true, averageNotional12m := eurBn 2 }

/-- Test fixture (Art. 3(1)(23b)): a small Paris-aligned benchmark. -/
def parisIndex : Benchmark := { label := .pab, averageValue6m := eurBn 1 }

/-- Test fixture (Art. 51(5)): a third-country Paris-aligned benchmark. -/
def usParisIndex : Benchmark := { location := .thirdCountry, label := .pab }

/-! ## Categories (Arts. 3(1)(25), (26), 20, 24) -/

#guard category interbankRate == .critical
#guard !isSignificant interbankRate
#guard category rate450 == .critical
#guard !isCritical rate450Substitutable
-- With substitutes, Art. 20(1)(c)(ii) fails: the EUR 420 billion average makes it significant.
#guard category rate450Substitutable == .significant
#guard category equityIndex == .significant
-- A regulated-data benchmark is never critical, even at EUR 700 billion.
#guard category regulatedDataIndex == .significant
#guard category smallIndex == .other
#guard category usIndex == .significant
#guard !isCritical usIndex
#guard category nationalCriticalWitness == .critical
#guard category goldCritical == .critical

/-! ## Scope (Art. 2) -/

#guard titlesApply interbankRate
#guard titlesApply equityIndex
#guard !titlesApply smallIndex
#guard titlesApply parisIndex
#guard commodityExcluded oil150
#guard !commodityExcluded oil250
#guard !regulationApplies [] oil150
#guard regulationApplies [] oil250
#guard !regulationApplies [.centralBank] equityIndex
#guard annexIICommodity oil250
-- Critical with gold as underlying: Art. 19 does not apply.
#guard !annexIICommodity goldCritical
#guard spotFXExemptionCriteria true false true
#guard !spotFXExemptionCriteria false true true

/-! ## Interest rate benchmarks and Art. 25 -/

#guard art25ExemptionAvailable equityIndex
#guard !art25ExemptionAvailable rate450Substitutable
#guard !art25ExemptionAvailable smallIndex

/-! ## Mandatory administration and contribution (Arts. 21, 23) -/

#guard art23Applies interbankRate
#guard !art23Applies goldCritical
#guard !art23Applies equityIndex
#guard mayCompelContributor interbankRate false false
#guard !mayCompelContributor interbankRate true false
#guard mayCompelContributor interbankRate true true
#guard interimOk 28
#guard !interimOk 29
#guard (ExtensionPlan.mk 12 [6]).valid
#guard !(ExtensionPlan.mk 13 []).valid
#guard !(ExtensionPlan.mk 12 [12, 13]).valid
#guard (ExtensionPlan.mk 12 [12, 12, 12, 12]).total == 60
-- Contributor notifies on Wednesday 4 November 2026: assessment by Wednesday 18 November.
#guard Date.ofDays (contributorExitAssessmentDeadline [] ⟨2026, 11, 4⟩) == ⟨2026, 11, 18⟩
-- Art. 20(4): ESMA opinion six weeks after 4 November 2026.
#guard Date.ofDays (esmaOpinionDeadline [] ⟨2026, 11, 4⟩) == ⟨2026, 12, 16⟩
#guard Date.ofDays (cessationAssessmentDeadline [] ⟨2026, 11, 4⟩) == ⟨2026, 12, 2⟩

/-! ## Significant benchmarks: designation and Art. 24a -/

#guard optInEligible midIndex true false
#guard !optInEligible midIndex false false
#guard !optInEligible midIndex true true
#guard !optInEligible smallIndex true false
#guard !optInEligible equityIndex true false
#guard nationalDesignationConditions { midIndex with fewSubstitutes := true, severeImpact := true } false
#guard !nationalDesignationConditions { midIndex with fewSubstitutes := true, severeImpact := true } true
#guard esmaDesignationConditions { usIndex with averageValue6m := eurBn 10, fewSubstitutes := true, severeImpact := true }
#guard liftRequestAllowed ⟨2027, 1, 15⟩ ⟨2031, 1, 15⟩
#guard !liftRequestAllowed ⟨2027, 1, 15⟩ ⟨2031, 1, 14⟩
#guard liftDesignation midIndex false
#guard !liftDesignation equityIndex false
#guard liftEffectOk ⟨2031, 3, 1⟩ ⟨2032, 3, 1⟩
#guard !liftEffectOk ⟨2031, 3, 1⟩ ⟨2032, 3, 2⟩
-- Informed on Friday 6 November 2026: notice not before Friday 20 November.
#guard Date.ofDays (earliestThresholdNotice [] ⟨2026, 11, 6⟩) == ⟨2026, 11, 20⟩
#guard Date.ofDays (observationsDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 3, 23⟩
#guard Date.ofDays (esmaAdviceDeadline [] ⟨2026, 11, 4⟩) == ⟨2027, 2, 4⟩
#guard art24aRoute equityIndex false == .authorisationOrRegistration
#guard art24aRoute usIndex false == .recognitionOrEndorsement
#guard art24aRoute usIndex true == .coveredByEquivalence
-- Notification on Monday 2 March 2026: 60 working days end on Monday 25 May.
#guard Date.ofDays (art24aDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 5, 25⟩
-- With Good Friday and Easter Monday 2026 as holidays: Wednesday 27 May.
#guard Date.ofDays (art24aDeadline [⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩] ⟨2026, 3, 2⟩) == ⟨2026, 5, 27⟩
#guard !noticeForInaction [] ⟨2026, 3, 2⟩ false (Date.toDays ⟨2026, 5, 25⟩)
#guard noticeForInaction [] ⟨2026, 3, 2⟩ false (Date.toDays ⟨2026, 5, 26⟩)
#guard !noticeForInaction [] ⟨2026, 3, 2⟩ true (Date.toDays ⟨2026, 5, 26⟩)

/-! ## Use by supervised entities (Art. 29) -/

#guard mayAddNewReference smallIndex {}
#guard mayAddNewReference equityIndex {}
#guard !mayAddNewReference equityIndex { publicNotice := true }
#guard mayAddNewReference equityIndex { publicNotice := true, derogation := true }
#guard !mayAddNewReference interbankRate {}
#guard mayAddNewReference interbankRate { administratorRegistered := true }
#guard !mayAddNewReference parisIndex {}
#guard !mayAddNewReference oil250 {}
#guard derogationMonthsOk 6 && derogationMonthsOk 24
#guard !derogationMonthsOk 5 && !derogationMonthsOk 25
-- Public notice on Thursday 15 January 2026: replace by Wednesday 15 July.
#guard Date.ofDays (replacementDeadline [] ⟨2026, 1, 15⟩) == ⟨2026, 7, 15⟩

/-! ## Third-country regimes (Arts. 30 to 33, 51(5)) -/

#guard equivalenceRoute { equivalenceDecision := true, supervisedThere := true, consentNotified := true, cooperationOperational := true }
#guard !equivalenceRoute { equivalenceDecision := true, supervisedThere := true, consentNotified := true }
#guard thirdCountryRegime { recognised := true }
#guard endorsementEligible true true true true true
#guard !endorsementEligible true true true true false
#guard recognitionExemptProvisions.length == 5
#guard withdrawalNoticeOk ⟨2026, 10, 1⟩ ⟨2026, 10, 31⟩
#guard !withdrawalNoticeOk ⟨2026, 10, 1⟩ ⟨2026, 10, 30⟩
#guard Date.ofDays (recognitionCompletenessDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 3, 23⟩
-- Complete recognition application on Monday 2 March 2026: 90 working days, Monday 6 July.
#guard Date.ofDays (recognitionDecisionDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 7, 6⟩
#guard Date.ofDays (endorsementDecisionDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 7, 6⟩
#guard art51_5Permitted usIndex {} { referenceAdded := ⟨2023, 6, 1⟩ }
#guard !art51_5Permitted usIndex {} { referenceAdded := ⟨2026, 3, 1⟩ }
#guard art51_5Permitted usIndex { recognised := true } { referenceAdded := ⟨2026, 3, 1⟩ }
-- Relocated administrator: no transitional allowance, even for an old reference.
#guard !art51_5Permitted usIndex {} { referenceAdded := ⟨2023, 6, 1⟩, relocated := true }
#guard art51_5Permitted usParisIndex {} { referenceAdded := ⟨2026, 3, 1⟩, application := some ⟨2025, 11, 15⟩ }
#guard !art51_5Permitted usParisIndex {} { referenceAdded := ⟨2026, 3, 1⟩, application := some ⟨2025, 11, 15⟩, refused := true }
#guard !art51_5Permitted usParisIndex {} { referenceAdded := ⟨2026, 3, 1⟩, application := some ⟨2026, 1, 5⟩ }
-- The pending-application rule is for CTB, PAB and Annex II benchmarks only.
#guard !art51_5Permitted usIndex {} { referenceAdded := ⟨2026, 3, 1⟩, application := some ⟨2025, 11, 15⟩ }

/-! ## Authorisation and registration (Arts. 34, 35) -/

#guard !needsAdministratorStatus [smallIndex]
#guard needsAdministratorStatus [smallIndex, equityIndex]
#guard needsAdministratorStatus [parisIndex]
#guard registrationAvailable true true [equityIndex, parisIndex]
#guard !registrationAvailable true true [equityIndex, interbankRate]
#guard !registrationAvailable true true [oil250]
#guard !registrationAvailable false true [equityIndex]
#guard esmaCompetent [interbankRate] false
#guard esmaCompetent [rate450] false
#guard !esmaCompetent [equityIndex] false
#guard esmaCompetent [equityIndex] true
-- Agreement to use the index on Monday 2 March 2026: apply within 30 working days.
#guard Date.ofDays (applicationDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 4, 13⟩
#guard Date.ofDays (completenessDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 3, 23⟩
-- Complete application on 2 March 2026: authorisation by Thursday 2 July, registration by
-- Monday 4 May.
#guard Date.ofDays (authorisationDecisionDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 7, 2⟩
#guard Date.ofDays (registrationDecisionDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 5, 4⟩
#guard Date.ofDays (decisionNotificationDeadline [] (Date.toDays ⟨2026, 5, 4⟩)) == ⟨2026, 5, 11⟩
#guard !(WithdrawalGround.dormant 11).valid
#guard (WithdrawalGround.dormant 12).valid
#guard WithdrawalGround.seriousInfringement.valid

/-! ## Transitional dates (Art. 51(4c)) -/

#guard legacyStatusRetained true ⟨2026, 9, 30⟩
#guard !legacyStatusRetained true ⟨2026, 10, 1⟩
#guard !legacyStatusRetained false ⟨2026, 6, 1⟩
#guard optInSparesReapplication true ⟨2027, 1, 1⟩ true
#guard !optInSparesReapplication true ⟨2027, 1, 2⟩ true

end EuLaw.Finance.Benchmarks.Tests
