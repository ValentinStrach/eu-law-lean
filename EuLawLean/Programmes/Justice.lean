import EuLawLean.Programmes.CERV
import EuLawLean.Institutions.Population2026

/-!
# Regulation (EU) 2021/693 establishing the Justice Programme

[Official Journal L 156, 5 May 2021, p. 21](https://eur-lex.europa.eu/eli/reg/2021/693/oj/eng).
The 21 articles and Annex I were checked against CELLAR basic act 32021R0693 on 12 December
2026. CELLAR lists the initial version 02021R0693-20210505; the original supplied the English
text. [Decision 2022/494](https://eur-lex.europa.eu/eli/dec/2022/494/oj/eng) confirms Ireland's
participation. The proposed successor for 2028-2034, COM(2025) 463, is outside this model.

This first model covers the programme period, the statutory envelope and its distribution,
participant and grant routes, cumulative and alternative funding, and the change of programmes.
Amounts are euro cents. Annex I allocates the envelope for the whole period, not the budget of
an individual call. Recital 6 gives rule-of-law actions priority in the flexible share without
fixing a further numerical quota. Costs for pro-rata support are identified at the level of
separately attributable portions documented in the conditions for support.

Financial Regulation and call-specific eligibility, the validity of an association arrangement
on the relevant date, and an action's contribution to an objective are findings supplied by
the caller. Art. 11(1) refers to Art. 197 of Regulation 2018/1046 (now Art. 200 of the recast
[Financial Regulation 2024/2509](https://eur-lex.europa.eu/eli/reg/2024/2509/oj/eng)).
The model does not determine selection among competing proposals, national call calendars,
indicators, work programmes, evaluation, or institutional obligations.
-/

namespace EuLaw.Programmes.Justice

open EuLaw.Time EuLaw.Institutions

/-- Arts. 1, 5(1), 19 and 21: first day of the programme and repeal of Regulation 1382/2013. -/
def startDate : Date := ⟨2021, 1, 1⟩

/-- Arts. 1 and 5(1): last day of the seven-year financial envelope. -/
def endDate : Date := ⟨2027, 12, 31⟩

/-- Art. 21: entry into force on publication in OJ L 156. -/
def entryIntoForce : Date := ⟨2021, 5, 5⟩

/-- Arts. 19 and 21: the date of application and repeal precedes publication. -/
theorem retrospective_application : startDate < entryIntoForce := by decide

/-- Art. 3(2)(a)-(c): the three specific objectives to which an action may contribute. -/
inductive Objective where
  | judicialCooperationAndRuleOfLaw | judicialTraining | accessToJustice
  deriving DecidableEq, Repr

/-- Art. 5(1): EUR 305 million in current prices, expressed in cents. -/
def envelopeCents : Nat := 305_000_000 * 100

/-- Art. 5(4), Annex I(a)-(c): shares reserved for each objective, in basis points. -/
def reservedBp : Objective → Nat
  | .judicialCooperationAndRuleOfLaw | .accessToJustice => 2700
  | .judicialTraining => 3600

/-- Art. 5(4) and Annex I: final allocations of the entire envelope, including the 10 %
    distributable among any of the three objectives. -/
structure Allocation where
  cooperationCents : Nat
  trainingCents : Nat
  accessCents : Nat
  deriving Repr

/-- Art. 5(4), Annex I(a)-(d): the totals must exhaust the envelope and respect the three
    reservations. Cross-multiplication keeps exact shares, without rounding at a boundary. -/
def Allocation.complies (a : Allocation) : Bool :=
  decide (a.cooperationCents + a.trainingCents + a.accessCents = envelopeCents ∧
    envelopeCents * reservedBp .judicialCooperationAndRuleOfLaw ≤ 10000 * a.cooperationCents ∧
    envelopeCents * reservedBp .judicialTraining ≤ 10000 * a.trainingCents ∧
    envelopeCents * reservedBp .accessToJustice ≤ 10000 * a.accessCents)

/-- Art. 5(4), Annex I: even if all flexible funds go to training, it cannot receive more
    than 46 % of the statutory envelope. -/
theorem training_cap (a : Allocation) (h : a.complies = true) :
    100 * a.trainingCents ≤ 46 * envelopeCents := by
  have hsplit := of_decide_eq_true h
  simp [reservedBp, envelopeCents] at hsplit ⊢
  omega

/-- Art. 5(3), recital 25: the limited start-up derogation can cover a cost of an action
    supported under this Regulation incurred before application, from 1 January 2021. The
    authority determines the justified continuity period; the act supplies no fixed end date. -/
def mayCoverPreApplicationCost (incurred submitted : Date) (supportedAction withinContinuityDerogation : Bool) : Bool :=
  supportedAction && withinContinuityDerogation && decide (startDate ≤ incurred ∧ incurred < submitted)

/-- Art. 6(a)-(d): an association arrangement must operate for this Programme at the relevant
    date. The four safeguards for other third countries match Art. 8(d) of Regulation 2021/692. -/
def associated (c : CERV.Country) : Bool := c.arrangementInForce && CERV.associated c

/-- Art. 11(2)(a)(i), recitals 39-40 and Decision 2022/494 Arts. 1 and 2 (OJ L 100,
    28 March 2022): Denmark does not participate. Ireland joined on the day after publication. -/
def participatingMemberState (state : MemberState) (onDate : Date) : Bool :=
  decide (startDate ≤ onDate) && state != .denmark &&
    (state != .ireland || decide ((⟨2022, 3, 29⟩ : Date) ≤ onDate))

/-- Art. 11(2)(a)-(b): the basis of an entity's eligibility. For an overseas country or
    territory (OCT), apply the arrangements of its linked State (recital 31). The independent
    Union-law and international-organisation routes may be used irrespective of headquarters. -/
inductive Applicant where
  | memberStateEntity (state : MemberState)
  | octEntity (linkedState : MemberState) (applicableArrangementsMet : Bool)
  | thirdCountryEntity (country : CERV.Country)
  | createdUnderUnionLaw | internationalOrganisation | noQualifyingBasis
  deriving Repr

/-- Art. 11(1)-(2): a participating establishment or independent institutional basis, together
    with the applicable Financial Regulation eligibility criteria. This is eligibility to
    participate, not an award. -/
def applicantEligible (a : Applicant) (onDate : Date) (financialCriteriaMet : Bool) : Bool :=
  financialCriteriaMet && decide (startDate ≤ onDate) &&
    match a with
    | .memberStateEntity s => participatingMemberState s onDate
    | .octEntity s arrangements => participatingMemberState s onDate && arrangements
    | .thirdCountryEntity c => associated c
    | .createdUnderUnionLaw | .internationalOrganisation => true
    | .noQualifyingBasis => false

/-- Art. 11(1): location or institutional status cannot overcome failure of the additional
    Financial Regulation eligibility requirements. -/
theorem financial_criteria_required (a : Applicant) (onDate : Date) :
    applicantEligible a onDate false = false := rfl

/-- Art. 11(3): the Programme must support EJTN expenditure associated with its permanent work
    programme, independently of the form of that support. -/
def ejtnSupportRequired (beneficiaryIsEJTN permanentWorkProgramme : Bool) : Bool :=
  beneficiaryIsEJTN && permanentWorkProgramme

/-- Art. 11(3): the European Judicial Training Network (EJTN) receives support for its permanent
    work programme; an operating grant to that end must use the no-call route. -/
def ejtnNoCallRequired (beneficiaryIsEJTN permanentWorkProgramme operatingGrant : Bool) : Bool :=
  ejtnSupportRequired beneficiaryIsEJTN permanentWorkProgramme && operatingGrant

/-- Arts. 8, 9 and 11: the programme-level outcome of screening a grant request. The general
    grant rules leave the actual award and any other Financial Regulation exceptions open. -/
inductive GrantRoute where
  | outsideModelledEligibility | generalGrantRules | ejtnOperatingGrantWithoutCall
  deriving DecidableEq, Repr

/-- Arts. 5(1), 8 and 11(1)-(3): screen a grant against the ordinary programme envelope.
    The appropriation year is that of the applicable work programme or call, distinct from
    the eligibility assessment, grant signature and payment dates.
    Other proposed actions must contribute to a specific objective; Art. 8's examples do not
    limit the eligible types of action. -/
def grantRoute (a : Applicant) (onDate : Date) (appropriationYear : Nat) (financialCriteriaMet : Bool)
    (objective : Option Objective) (beneficiaryIsEJTN permanentWorkProgramme operatingGrant : Bool) : GrantRoute :=
  if !(decide (startDate.year ≤ appropriationYear ∧ appropriationYear ≤ endDate.year) &&
      applicantEligible a onDate financialCriteriaMet) then .outsideModelledEligibility
  else if ejtnNoCallRequired beneficiaryIsEJTN permanentWorkProgramme operatingGrant then
    .ejtnOperatingGrantWithoutCall
  else if objective.isSome then .generalGrantRules else .outsideModelledEligibility

/-- Art. 10(1): a Justice contribution and contributions from other Union programmes (including
    shared management) may be combined on disjoint costs up to the action's total eligible
    costs. The inputs describe contributions from Union programmes, identified by canonical
    basic-act CELEX codes. This tests the cross-programme permission in Art. 10(1). The rules
    of each programme apply to its own contribution; amounts are in cents. -/
def cumulativeFundingPermitted (eligibleCostsCents : Nat) (justice : CERV.Contribution)
    (others : List CERV.Contribution) (correspondingProgrammeRulesMet : Bool) : Bool :=
  justice.programme == "32021R0693" && !others.isEmpty &&
    others.all (fun c => c.programme != justice.programme) && correspondingProgrammeRulesMet &&
    CERV.cumulativeOk eligibleCostsCents (justice :: others)

/-- Art. 10(1): even where another programme pays some costs, no individual contribution may
    exceed the total eligible costs of the action. -/
theorem individual_contribution_bounded (e : Nat) (j : CERV.Contribution) (cs : List CERV.Contribution)
    (rules : Bool) (h : cumulativeFundingPermitted e j cs rules = true)
    (c : CERV.Contribution) (hc : c ∈ j :: cs) : c.amount ≤ e :=
  CERV.cumulative_each_le e (j :: cs) (Bool.and_eq_true_iff.mp h).2 c hc

/-- Art. 10(2): the only two named alternative funds. -/
inductive AlternativeFund where
  | regionalDevelopment | socialFundPlus | other
  deriving DecidableEq, Repr

/-- Art. 10(2), Regulation 2021/1060 Art. 73(4) and (2)(a), (b), (g): conditions for the
    managing authority to consider direct support. Programme/strategy fit includes effective
    contribution to the objectives. An enabling condition is tested only if applicable. -/
structure AlternativeSupport where
  fund : AlternativeFund
  sealAwarded : Bool
  justiceCall : CERV.Proposal
  fitsReceivingProgramme : Bool
  enablingConditionApplies : Bool
  consistentWithEnablingPlans : Bool
  inFundScopeAndAssignedIntervention : Bool
  deriving Repr

/-- Art. 10(2): satisfying a Justice call's quality threshold does not by itself award a seal
    or compel an alternative fund to finance the action. -/
def AlternativeSupport.mayReceive (a : AlternativeSupport) : Bool :=
  a.fund != .other && a.sealAwarded && CERV.sealOfExcellence a.justiceCall &&
    a.fitsReceivingProgramme && (!a.enablingConditionApplies || a.consistentWithEnablingPlans) &&
    a.inFundScopeAndAssignedIntervention

/-- Art. 19: the predecessor is repealed from the programme start; Art. 20(1) saves ongoing
    actions under that legal basis. -/
def predecessorRepealed (onDate : Date) : Bool := decide (startDate ≤ onDate)

/-- Arts. 19 and 20(1): repeal preserves the application of Regulation 1382/2013 to ongoing
    actions initiated under it, including modifications, until closure. `closed` is the
    position at the time of the proposed continuation or modification. -/
def previousRulesContinue (initiatedUnder1382 closed : Bool) : Bool := initiatedUnder1382 && !closed

/-- Art. 20(2): necessary technical or administrative assistance for the change between
    programmes may be charged against the new envelope. -/
def transitionExpenseMayBeCovered (technicalOrAdministrative necessaryForTransition : Bool) : Bool :=
  technicalOrAdministrative && necessaryForTransition

/-- Art. 20(3) and Art. 5(2): after 2027 the budget may include necessary appropriations for
    technical or administrative assistance to manage actions unfinished at the end of 2027. -/
def post2027AppropriationPermitted (budgetDate : Date) (necessaryManagementAssistance : Bool)
    (actionCompletedByEnd2027 : Bool) : Bool :=
  decide (endDate < budgetDate) && necessaryManagementAssistance && !actionCompletedByEnd2027

end EuLaw.Programmes.Justice
