import EuLawLean.Programmes.Justice

/-! # Justice Programme: allocations and funding decisions under Regulation 2021/693 -/

namespace EuLaw.Programmes.Justice.Tests

/-- Art. 5(4), Annex I: all of the flexible EUR 30.5 million goes to judicial training. -/
def trainingPriority : Allocation := ⟨8_235_000_000, 14_030_000_000, 8_235_000_000⟩
#guard trainingPriority.complies
-- Move just one cent from access to justice to training, keeping the total unchanged.
#guard !({ trainingPriority with trainingCents := 14_030_000_001, accessCents := 8_234_999_999 }).complies
-- The flexible ten per cent can also be divided among objectives.
#guard (⟨9_235_000_000, 12_030_000_000, 9_235_000_000⟩ : Allocation).complies
#guard !(⟨8_235_000_000, 10_980_000_000, 8_235_000_000⟩ : Allocation).complies

-- Art. 11(2): an Irish training institute on either side of the opt-in. Denmark is outside.
#guard !applicantEligible (.memberStateEntity .ireland) ⟨2022, 3, 28⟩ true
#guard applicantEligible (.memberStateEntity .ireland) ⟨2022, 3, 29⟩ true
#guard !applicantEligible (.memberStateEntity .denmark) ⟨2026, 12, 12⟩ true
-- A legal entity in a French OCT meets the applicable arrangements; an international
-- organisation can qualify independently of its seat, subject to the Financial Regulation.
#guard applicantEligible (.octEntity .france true) ⟨2026, 12, 12⟩ true
#guard !applicantEligible (.octEntity .france false) ⟨2026, 12, 12⟩ true
#guard applicantEligible .internationalOrganisation ⟨2026, 12, 12⟩ true
#guard !applicantEligible .createdUnderUnionLaw ⟨2026, 12, 12⟩ false
-- Art. 6(d): a drafted agreement with all four safeguards does not establish association.
def thirdCountry : CERV.Country := ⟨.other, false, some ⟨true, true, true, true⟩⟩
#guard !applicantEligible (.thirdCountryEntity thirdCountry) ⟨2026, 12, 12⟩ true
#guard applicantEligible (.thirdCountryEntity { thirdCountry with arrangementInForce := true })
  ⟨2026, 12, 12⟩ true
#guard !associated { thirdCountry with arrangementInForce := true, agreement := some ⟨true, true, false, true⟩ }
-- Art. 11(3): the no-call obligation concerns the EJTN's operating grant for its permanent
-- work programme. Another network or a separate one-off action does not trigger it.
#guard ejtnSupportRequired true true
#guard !ejtnNoCallRequired true true false
#guard ejtnNoCallRequired true true true
#guard !ejtnNoCallRequired false true true
#guard !ejtnNoCallRequired true false true

-- Art. 11(1), (3): no-call treatment does not waive the common eligibility findings.
#guard grantRoute (.memberStateEntity .belgium) ⟨2026, 12, 12⟩ 2026 true (some .judicialTraining)
  true true true == .ejtnOperatingGrantWithoutCall
#guard grantRoute (.memberStateEntity .belgium) ⟨2026, 12, 12⟩ 2026 false (some .judicialTraining)
  true true true == .outsideModelledEligibility
#guard grantRoute (.memberStateEntity .belgium) ⟨2026, 12, 12⟩ 2026 true (some .judicialTraining)
  false true true == .generalGrantRules
#guard grantRoute (.memberStateEntity .belgium) ⟨2026, 12, 12⟩ 2026 true none
  false false false == .outsideModelledEligibility

-- The call must draw on an ordinary 2021-2027 work-programme appropriation. A later
-- assessment of an existing 2027 call is not a request for fresh 2028 appropriations.
#guard grantRoute (.memberStateEntity .belgium) ⟨2021, 7, 1⟩ 2020 true (some .judicialTraining)
  false false false == .outsideModelledEligibility
#guard grantRoute (.memberStateEntity .belgium) ⟨2021, 7, 1⟩ 2021 true (some .judicialTraining)
  false false false == .generalGrantRules
#guard grantRoute (.memberStateEntity .belgium) ⟨2028, 1, 1⟩ 2027 true (some .judicialTraining)
  false false false == .generalGrantRules
#guard grantRoute (.memberStateEntity .belgium) ⟨2028, 1, 1⟩ 2028 true (some .judicialTraining)
  false false false == .outsideModelledEligibility

-- Art. 10(1): Justice pays EUR 60,000 for training; ESF+ pays EUR 40,000 for documented
-- separate interpretation costs. Moving the same training costs onto both grants fails even
-- when their sum does not exceed EUR 100,000. Disjoint costs still face the overall cap.
def trainingGrant : CERV.Contribution := ⟨"32021R0693", 6_000_000, [1]⟩
def interpretationGrant : CERV.Contribution := ⟨"32021R1057", 4_000_000, [2]⟩
#guard cumulativeFundingPermitted 10_000_000 trainingGrant [interpretationGrant] true
#guard !cumulativeFundingPermitted 10_000_000 trainingGrant [{ interpretationGrant with costs := [1] }] true
#guard !cumulativeFundingPermitted 10_000_000 trainingGrant [{ interpretationGrant with amount := 4_000_001 }] true
#guard !cumulativeFundingPermitted 10_000_000 trainingGrant [interpretationGrant] false

-- Two Justice grants for separate costs do not qualify for the cross-programme route. An
-- ordinary single grant and two contributions without a Justice grant use other rules.
#guard !cumulativeFundingPermitted 10_000_000 trainingGrant
  [{ interpretationGrant with programme := trainingGrant.programme }] true
#guard !cumulativeFundingPermitted 10_000_000 trainingGrant [] true
#guard !cumulativeFundingPermitted 10_000_000 { trainingGrant with programme := "32021R1058" }
  [interpretationGrant] true

-- Art. 10(2): a justice proposal met the quality threshold but the call exhausted its budget.
-- An actual label and the receiving programme's conditions are required for direct ESF+ support.
def sealedTraining : AlternativeSupport := {
  fund := .socialFundPlus, sealAwarded := true, justiceCall := ⟨true, true, true⟩,
  fitsReceivingProgramme := true, enablingConditionApplies := false,
  consistentWithEnablingPlans := false, inFundScopeAndAssignedIntervention := true }
#guard sealedTraining.mayReceive
#guard !({ sealedTraining with sealAwarded := false }).mayReceive
#guard !({ sealedTraining with fund := .other }).mayReceive
#guard !({ sealedTraining with justiceCall := ⟨true, true, false⟩ }).mayReceive
#guard !({ sealedTraining with enablingConditionApplies := true }).mayReceive
#guard ({ sealedTraining with
  fund := .regionalDevelopment, enablingConditionApplies := true, consistentWithEnablingPlans := true }).mayReceive

-- Art. 5(3): a January 2021 cost of an action otherwise supported may benefit from the
-- limited start-up derogation even before publication. This is not a general backdating rule.
#guard mayCoverPreApplicationCost ⟨2021, 1, 1⟩ ⟨2021, 4, 1⟩ true true
#guard !mayCoverPreApplicationCost ⟨2020, 12, 31⟩ ⟨2021, 4, 1⟩ true true
#guard !mayCoverPreApplicationCost ⟨2026, 2, 1⟩ ⟨2026, 5, 1⟩ true false
-- Art. 20: a modification to an open predecessor action stays under that programme. Necessary
-- management assistance for an unfinished action can be budgeted after 2027, unlike new work.
#guard !predecessorRepealed ⟨2020, 12, 31⟩
#guard predecessorRepealed ⟨2021, 1, 1⟩ && previousRulesContinue true false
#guard !previousRulesContinue true true
#guard transitionExpenseMayBeCovered true true
#guard !transitionExpenseMayBeCovered false true
#guard !post2027AppropriationPermitted ⟨2027, 12, 31⟩ true false
#guard post2027AppropriationPermitted ⟨2028, 1, 1⟩ true false
#guard !post2027AppropriationPermitted ⟨2028, 1, 1⟩ true true
#guard !post2027AppropriationPermitted ⟨2028, 1, 1⟩ false false

end EuLaw.Programmes.Justice.Tests
