import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71
import EuLawLean.Time.Reg1182_71Periods

/-!
# Ukraine Support Loan: Regulation (EU) 2026/467

Regulation (EU) 2026/467 of the European Parliament and of the Council of 24 February 2026
implementing enhanced cooperation on the establishment of the Ukraine Support Loan for 2026
and 2027, OJ L 467, 26.2.2026, p. 1, ELI <http://data.europa.eu/eli/reg/2026/467/oj>.

Version used: the consolidated text `02026R0467-20261104`, which incorporates the amending
Regulation (EU) 2026/2387 of 21 October 2026 (OJ L, 2026/2387, 3.11.2026). The amendment adds
Art. 13(4)(f), under which manufacturers and subcontractors that fulfilled equivalent
conditions under earlier defence programmes are recognised, and is marked M1 in the
consolidated text. Entry into force: 27 February 2026, the day following the publication of
26 February 2026 (Art. 30).

Amounts are in euro cents (EUR 90 000 000 000 is `9000000000000`); shares and rates are in
basis points. The proportional repayment of Art. 20(2)(k)(i) rounds down (documented at
`proportionalRepayment`). Dates are `EuLaw.Time.Date`; periods in months use
`Date.addMonths` and periods in working days use `workingDaysPeriodEnd` (Regulation
No 1182/71, Art. 3).

## Checked figures and rules

* Arts. 1 to 3: subject matter (enhanced cooperation, a loan repayable from reparations due by
  Russia), the general objective and the two specific objectives, and the six definitions,
  including Participating and Non-Participating Member States under Decision (EU) 2026/258.
* Art. 4: the EUR 90 000 000 000 maximum, availability until 31 December 2027, all tranches
  disbursed by 31 December 2028, reduction or cancellation of the undisbursed amount, and the
  Art. 332 TFEU adjustment for Non-Participating Member States.
* Art. 5: the precondition (democratic mechanisms, a multi-party parliamentary system, the rule
  of law including the fight against corruption, human rights including minority rights) and
  its monitoring by the Commission and the EEAS.
* Arts. 6 and 7: the Ukrainian Financing Strategy and the Commission's assessment, including
  the indicative distribution of EUR 30 000 000 000 for macro-financial or budget assistance
  and EUR 60 000 000 000 for defence industrial capacities.
* Art. 8: the Council implementing decision, its three components and the Art. 4(1) ceiling.
* Art. 9: complementarity and coordination through the Ukraine Donor Platform and the Ukraine
  Defence Contact Group.
* Arts. 10 and 11: the macro-financial assistance purpose and the Memorandum of Understanding
  with its policy conditions.
* Art. 12: the purpose of the assistance to support Ukraine's defence industrial capacities.
* Art. 13: eligibility, with the two product categories, establishment and control conditions,
  the 15 % to 35 % subcontractor derogation with the 28 May 2025 relationship cutoff, the M1
  equivalent-conditions rule of Art. 13(4)(f), the 35 % component-cost ceiling, the
  category-two design freedom, the urgent-need derogation, the five methods of implementation
  with the EUR 7 000 000 small-procurement threshold, the 14 January 2026 contract-signature
  cutoff, and the third-country extensions of paragraphs 10 and 11.
* Arts. 14 to 19: product schedules, the Expert Group, the special account with its
  10-working-day monthly report, monitoring by implementation method, framework-agreement
  modification, and voluntary prioritisation with fines of at most EUR 300 000 and at least
  14 working days to comment on the preliminary findings.
* Arts. 20 to 22: the Ukraine Support Loan Agreement with the four repayment triggers, the
  30-day and 90-day clocks, the proportional, total and fraud-value repayment amounts,
  suspension versus acceleration, requests for funds (in principle six per year, detailed
  justification above 20 % of the accessible amount), and the borrowing costs subsidy.
* Arts. 23 and 24: the release decision with its per-component requirements, and the financing
  in euro with no External Action Guarantee and no provisioning.
* Arts. 25 to 27: classified information, the delegation from 6 March 2026 with the
  two-month objection period extendable by two months, and the examination committee of
  Participating Member States.
* Arts. 28 to 30: the Ukraine Support Loan dialogue, the implementation reports by 30 June 2027
  and 30 June 2028 and the evaluation report by 30 June 2029, and entry into force on
  27 February 2026 with the Art. 331(1) TFEU latecomer rule.
-/

namespace EuLaw.Programmes.UkraineSupportLoan

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Publication, availability and reporting dates (Arts. 4, 13, 26, 29, 30) -/

/-- Art. 30 with the OJ citation: publication in the Official Journal, OJ L 467, 26.2.2026. -/
def published : Date := ⟨2026, 2, 26⟩

/-- Art. 30: entry into force on the day following that of publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 30: the Regulation entered into force on 27 February 2026. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2026, 2, 27⟩ := by decide

/-- Art. 4(2): the Ukraine Support Loan is available until 31 December 2027. -/
def loanAvailabilityEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 4(2): all tranches of every instalment are disbursed by 31 December 2028. -/
def trancheDisbursementDeadline : Date := ⟨2028, 12, 31⟩

/-- Art. 13(9): contracts must be signed after 14 January 2026 to be eligible. -/
def contractSignatureCutoff : Date := ⟨2026, 1, 14⟩

/-- Art. 13(4)(b)(i): a direct contractual relationship with the subcontractor prior to
    28 May 2025 supports the derogation. -/
def subcontractorCutoff : Date := ⟨2025, 5, 28⟩

/-- Art. 26(2): the delegated power of Art. 13(10) is conferred for an indeterminate period
    from 6 March 2026. -/
def delegationFrom : Date := ⟨2026, 3, 6⟩

/-- Art. 26(2): the delegation starts seven days after entry into force. -/
theorem delegationFrom_eq : delegationFrom = entryIntoForce.addDays 7 := by
  unfold delegationFrom
  rw [entryIntoForce_eq]
  decide

/-- Art. 29(2): the implementation report on the preceding year is due by 30 June. -/
def implementationReportDeadline (year : Nat) : Date := ⟨year, 6, 30⟩

/-- Art. 29(3): the evaluation report is due by 30 June 2029. -/
def evaluationReportDeadline : Date := ⟨2029, 6, 30⟩

/-- Arts. 4, 13, 26, 29 and 30: the key dates follow each other in order. -/
theorem dates_in_order :
    subcontractorCutoff < contractSignatureCutoff ∧ contractSignatureCutoff < published ∧
    published < entryIntoForce ∧ entryIntoForce ≤ delegationFrom ∧
    delegationFrom < implementationReportDeadline 2027 ∧
    implementationReportDeadline 2027 < loanAvailabilityEnd ∧
    loanAvailabilityEnd < implementationReportDeadline 2028 ∧
    implementationReportDeadline 2028 < trancheDisbursementDeadline ∧
    trancheDisbursementDeadline < evaluationReportDeadline := by
  rw [entryIntoForce_eq]; decide

/-! ## Application in the participating Member States (Art. 30) -/

/-- Art. 30, second paragraph: a Member State that joins the enhanced cooperation later by a
    decision adopted pursuant to Art. 331(1) TFEU, second or third subparagraph, applies the
    Regulation from the date indicated in that decision; the original participating Member
    States (Decision (EU) 2026/258) apply it from entry into force. -/
def appliesFrom (indicatedInDecision : Option Date) : Date :=
  indicatedInDecision.getD entryIntoForce

/-- Art. 30: the original participating Member States apply the Regulation from entry into
    force. -/
theorem appliesFrom_original : appliesFrom none = entryIntoForce := by simp [appliesFrom]

/-- Art. 30 with Art. 331(1) TFEU: a latecomer whose decision is adopted (and indicates a
    date) after entry into force applies the Regulation no earlier than entry into force. -/
theorem latecomer_not_before_entryIntoForce (decision indicated : Date)
    (h1 : entryIntoForce ≤ decision) (h2 : decision ≤ indicated) :
    entryIntoForce ≤ appliesFrom (some indicated) := by
  have h1' : entryIntoForce.toDays ≤ decision.toDays := h1
  have h2' : decision.toDays ≤ indicated.toDays := h2
  simp only [appliesFrom, Option.getD_some]
  show entryIntoForce.toDays ≤ indicated.toDays
  omega

/-! ## Subject matter, objectives and definitions (Arts. 1 to 3) -/

/-- Art. 2(2): the two specific objectives of the Ukraine Support Loan. -/
inductive SpecificObjective where
  /-- Art. 2(2)(a): support macro-financial stability. -/
  | macroFinancialStability
  /-- Art. 2(2)(b): support Ukraine's defence industrial capacities. -/
  | defenceIndustrialCapacities
  deriving DecidableEq, Repr

/-- Art. 2(2): the list of specific objectives. -/
def specificObjectives : List SpecificObjective :=
  [.macroFinancialStability, .defenceIndustrialCapacities]

/-- Art. 2(2): there are exactly two specific objectives. -/
theorem specificObjectives_complete (o : SpecificObjective) : o ∈ specificObjectives := by
  cases o <;> decide

/-- Arts. 3(1) and 3(6): defence products and other products for defence purposes. -/
inductive DefenceItem where
  /-- Art. 3(1): goods, services and works within the scope of Directive 2009/81/EC, Art. 2. -/
  | defenceProduct
  /-- Art. 3(6): any other good, service or work necessary for or aimed at defence purposes. -/
  | otherProductForDefencePurposes
  deriving DecidableEq, Repr

/-- Art. 3(1): whether an item is a defence product. -/
def DefenceItem.isDefenceProduct (i : DefenceItem) : Bool := i == .defenceProduct

/-- A Member State with its participation status in the enhanced cooperation established by
    Decision (EU) 2026/258 (Arts. 3(4) and 3(5)). -/
structure MemberState where
  name : String
  /-- Art. 3(5): the Member State participates in the enhanced cooperation. -/
  participating : Bool
  deriving DecidableEq, Repr

/-- Art. 3(4): a Non-Participating Member State does not participate. -/
def MemberState.nonParticipating (ms : MemberState) : Bool := !ms.participating

/-- Art. 3(3): ERA Loans, the eligible bilateral loans and the Union macro-financial
    assistance loan under Regulation (EU) 2024/2773, as outstanding liabilities in euro
    cents. -/
def eraLoans (bilateral mfa : Nat) : Nat := bilateral + mfa

/-! ## Available assistance and the ceiling (Art. 4) -/

/-- Art. 4(1): the maximum amount of the Ukraine Support Loan, EUR 90 000 000 000, in euro
    cents. -/
def loanMax : Nat := 9000000000000

/-- Art. 4(1): the maximum is exactly EUR 90 billion in euro cents. -/
theorem loanMax_value : loanMax = 9000000000000 := rfl

/-- Art. 4(2): the loan is available on a day up to 31 December 2027. -/
def loanAvailableOn (d : Date) : Bool := decide (d ≤ loanAvailabilityEnd)

/-- Art. 4(2): availability ends on 31 December 2027 and never resumes. -/
theorem availability_window :
    loanAvailableOn entryIntoForce = true ∧ loanAvailableOn loanAvailabilityEnd = true ∧
    loanAvailableOn ⟨2028, 1, 1⟩ = false := by
  rw [entryIntoForce_eq]; decide

/-- Art. 4(2): all tranches of every instalment are disbursed by 31 December 2028. -/
def tranchesTimely (disbursementDates : List Date) : Bool :=
  disbursementDates.all (fun d => decide (d ≤ trancheDisbursementDeadline))

/-- Art. 4(3): if Ukraine's financing needs decrease fundamentally, the Commission may reduce
    or cancel the undisbursed amount; modelled as a reduction never above the undisbursed
    amount. -/
def reducedUndisbursed (undisbursed reduced : Nat) : Bool := decide (reduced ≤ undisbursed)

/-- Art. 4(3): the reduction never exceeds the undisbursed amount. -/
theorem reducedUndisbursed_le (u r : Nat) (h : reducedUndisbursed u r = true) : r ≤ u :=
  of_decide_eq_true h

/-- Art. 4(4) with Art. 332 TFEU: a Non-Participating Member State is entitled to an adjustment
    under Art. 11 of Regulation (EU, Euratom) No 609/2014, comprising in particular debt service
    costs and calls on the guarantee. -/
def adjustmentEntitled (ms : MemberState) : Bool := ms.nonParticipating

/-- Art. 4(4): a Participating Member State has no adjustment. -/
theorem no_adjustment_for_participating (ms : MemberState) (h : ms.participating = true) :
    adjustmentEntitled ms = false := by
  simp [adjustmentEntitled, MemberState.nonParticipating, h]

/-! ## Precondition for assistance (Art. 5) -/

/-- Art. 5(1): the elements of the precondition for granting assistance. -/
structure Precondition where
  /-- Effective democratic mechanisms are upheld and respected. -/
  democraticMechanisms : Bool
  /-- Including a multi-party parliamentary system. -/
  multiPartyParliament : Bool
  /-- The rule of law is upheld and respected. -/
  ruleOfLaw : Bool
  /-- Art. 5(1): upholding the rule of law includes the fight against corruption. -/
  fightCorruption : Bool
  /-- Respect for human rights is guaranteed. -/
  humanRights : Bool
  /-- Including the rights of persons belonging to minorities. -/
  minorityRights : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): the precondition is met only if every element is. -/
def Precondition.met (p : Precondition) : Bool :=
  p.democraticMechanisms && p.multiPartyParliament && p.ruleOfLaw && p.fightCorruption &&
    p.humanRights && p.minorityRights

/-- Art. 5(1): a precondition met in every respect (non-vacuity witness). -/
def Precondition.full : Precondition := ⟨true, true, true, true, true, true⟩

/-- Art. 5(1): the fight against corruption is indispensable. -/
theorem precondition_needs_corruption (p : Precondition) (h : p.fightCorruption = false) :
    p.met = false := by
  simp [Precondition.met, h]

/-- Art. 5(1): the multi-party parliamentary system is indispensable. -/
theorem precondition_needs_multiparty (p : Precondition) (h : p.multiPartyParliament = false) :
    p.met = false := by
  simp [Precondition.met, h]

/-! ## Ukrainian Financing Strategy, assessment and the Council implementing decision
    (Arts. 6 to 8) -/

/-- Art. 7(3)(c)(i): the indicative amount for macro-financial assistance under Chapter III of
    this Regulation or for budget assistance as a loan under Chapter III of Regulation (EU)
    2024/792: EUR 30 000 000 000, in euro cents. -/
def mfaIndicative : Nat := 3000000000000

/-- Art. 7(3)(c)(ii): the indicative amount to support Ukraine's defence industrial capacities
    under Chapter IV: EUR 60 000 000 000, in euro cents. -/
def defenceIndicative : Nat := 6000000000000

/-- Art. 7(3)(c): the indicative distribution adds up exactly to the Art. 4(1) maximum. -/
theorem indicativeSplit_eq_loanMax : mfaIndicative + defenceIndicative = loanMax := by decide

/-- Art. 6(2)(f) to (h): a Ukrainian Financing Strategy with the expected external financing
    gap broken down for the two objectives of Art. 2(2). -/
structure FinancingStrategy where
  /-- Art. 6(1): the submission date; updates are possible until the maximum is accessible. -/
  submitted : Date
  /-- Art. 6(2)(h): expected external financing gap for the macro-financial objective. -/
  gapMfa : Nat
  /-- Art. 6(2)(h): expected external financing gap for the defence industrial objective. -/
  gapDefence : Nat
  /-- Art. 7(3)(a) and (b): completeness, feasibility, coherence and consistency with external
      sources (IMF reviews, Ukraine Donor Platform, Ukraine Defence Contact Group). -/
  assessedSound : Bool
  /-- Art. 7(3)(d): compliance with the Art. 5(1) precondition. -/
  preconditionOk : Bool
  deriving DecidableEq, Repr

/-- Art. 7(3)(c): the expected external financing gap is consistent with the indicative
    distribution. -/
def FinancingStrategy.gapConsistent (s : FinancingStrategy) : Bool :=
  decide (s.gapMfa ≤ mfaIndicative) && decide (s.gapDefence ≤ defenceIndicative)

/-- Art. 7(3)(c) with Art. 4(1): a gap consistent with the indicative distribution keeps the
    total within the loan maximum. -/
theorem gapConsistent_total_le_loanMax (s : FinancingStrategy)
    (h : s.gapConsistent = true) : s.gapMfa + s.gapDefence ≤ loanMax := by
  simp only [FinancingStrategy.gapConsistent, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 : s.gapMfa ≤ 3000000000000 := h.1
  have h2 : s.gapDefence ≤ 6000000000000 := h.2
  unfold loanMax
  omega

/-- Art. 7(4) and 7(3): a positive assessment, read strictly as soundness, gap consistency and
    the precondition all holding; it leads to a proposal for an Art. 8 Council implementing
    decision. -/
def positiveAssessment (s : FinancingStrategy) : Bool :=
  s.assessedSound && s.gapConsistent && s.preconditionOk

/-- Art. 7(5): a negative assessment is reasoned and does not prevent a revised strategy. -/
def negativeAssessment (s : FinancingStrategy) : Bool := !positiveAssessment s

/-- Art. 8(2): the Council implementing decision making financial and economic assistance
    accessible. -/
structure CouncilDecision where
  /-- Art. 8(2)(a)(i): budget assistance as a loan under Chapter III of Regulation (EU)
      2024/792. -/
  budgetAssistanceLoan : Nat
  /-- Art. 8(2)(a)(ii): macro-financial assistance under Chapter III of this Regulation. -/
  mfa : Nat
  /-- Art. 8(2)(a)(iii): assistance to support defence industrial capacities under Chapter IV. -/
  defence : Nat
  /-- Art. 8(2)(b): maximum number of instalments for the macro-financial assistance. -/
  maxInstalments : Nat
  /-- Art. 8(3)(b): fair burden sharing with other donors taken into account. -/
  fairBurdenSharing : Bool
  deriving DecidableEq, Repr

/-- Art. 8(2)(a): the total amount made accessible by a Council implementing decision. -/
def CouncilDecision.total (c : CouncilDecision) : Nat :=
  c.budgetAssistanceLoan + c.mfa + c.defence

/-- Art. 8(3)(a) with Art. 4(1): the amounts made accessible respect the maximum amount of the
    Ukraine Support Loan. -/
def CouncilDecision.withinLoanMax (c : CouncilDecision) : Bool :=
  decide (c.total ≤ loanMax)

/-- Art. 8(3)(a): withinLoanMax is exactly total ≤ loanMax. -/
theorem withinLoanMax_iff (c : CouncilDecision) :
    c.withinLoanMax = true ↔ c.total ≤ loanMax := by
  unfold CouncilDecision.withinLoanMax
  exact decide_eq_true_iff

/-- Arts. 4(1), 7(3)(c) and 8: the full indicative split is accessible; one cent more is not. -/
theorem full_split_within_ceiling :
    (⟨0, mfaIndicative, defenceIndicative, 1, true⟩ : CouncilDecision).withinLoanMax = true ∧
    (⟨1, mfaIndicative, defenceIndicative, 1, true⟩ : CouncilDecision).withinLoanMax = false := by
  decide

/-! ## Complementarity, macro-financial assistance and the MoU (Arts. 9 to 11) -/

/-- Art. 9(1): coordination through the Ukraine Donor Platform and the Ukraine Defence Contact
    Group, drawing on the expertise of the EEAS. -/
def coordinationBodies : List String :=
  ["Ukraine Donor Platform", "Ukraine Defence Contact Group"]

/-- Art. 11(1) and (2): the Memorandum of Understanding with the policy conditions. -/
structure Mou where
  /-- Art. 11(2): reform commitments strengthening revenue mobilisation. -/
  revenueMobilisation : Bool
  /-- Art. 11(2): tackling the root causes of corruption in public finances. -/
  antiCorruption : Bool
  /-- Art. 11(2): consistency with any IMF programme, going further where appropriate. -/
  consistentWithImf : Bool
  /-- Art. 11(3): signature approved by implementing act under the Art. 27(3) examination
      procedure. -/
  examinationApproved : Bool
  deriving DecidableEq, Repr

/-- Art. 11(2) and (3): the MoU is in order. -/
def Mou.ok (m : Mou) : Bool :=
  m.revenueMobilisation && m.antiCorruption && m.consistentWithImf && m.examinationApproved

/-- Art. 10(2): the release of the macro-financial assistance is managed on the Art. 5(1)
    precondition and the satisfactory fulfilment of the MoU policy conditions. -/
def mfaReleaseBaseOk (p : Precondition) (m : Mou) : Bool := p.met && m.ok

/-! ## Assistance for defence industrial capacities: eligibility (Arts. 12 and 13) -/

/-- Art. 13(2): the two categories of defence products. -/
inductive ProductCategory where
  /-- Art. 13(2)(a): category one (ammunition and missiles, artillery, ground combat
      capabilities, small drones NATO class 1, critical infrastructure protection, cyber,
      military mobility). -/
  | one
  /-- Art. 13(2)(b): category two (air and missile defence, maritime capabilities, drones
      NATO classes 2 and 3, strategic enablers, space, AI, electronic warfare). -/
  | two
  deriving DecidableEq, Repr

/-- Art. 13(4)(b): a subcontractor under the derogation is allocated between 15 % and 35 % of
    the value of the contract, in basis points. -/
def derogationShareOk (shareBp : Nat) : Bool := decide (1500 ≤ shareBp ∧ shareBp ≤ 3500)

/-- Art. 13(4)(b): 15 % is the lower bound, included. -/
theorem derogationShare_lower_bound :
    derogationShareOk 1499 = false ∧ derogationShareOk 1500 = true := by decide

/-- Art. 13(4)(b): 35 % is the upper bound, included. -/
theorem derogationShare_upper_bound :
    derogationShareOk 3500 = true ∧ derogationShareOk 3501 = false := by decide

/-- Art. 13(4)(b)(i): a direct contractual relationship established prior to 28 May 2025. -/
def relationshipPriorToCutoff (established : Date) : Bool :=
  decide (established < subcontractorCutoff)

/-- Art. 13(4)(b)(i): established on 28 May 2025 itself is not prior to the date. -/
theorem relationship_boundary :
    relationshipPriorToCutoff subcontractorCutoff = false ∧
    relationshipPriorToCutoff ⟨2025, 5, 27⟩ = true := by decide

/-- Art. 13(4)(b)(ii): the manufacturer commits to studying, within two years, the
    feasibility of replacing the subcontractor input with a restriction-free input originating in
    the Union, an EEA EFTA State or Ukraine. -/
def replacementStudyDeadline (commitment : Date) : Date := commitment.addMonths 24

/-- Art. 13(4)(f), as inserted by the amending Regulation (EU) 2026/2387 (M1): the programmes
    whose equivalent conditions are recognised, including Council Regulation (EU) 2025/1106. -/
def equivalentProgrammes : List String :=
  ["2018/1092", "2021/697", "2023/1525", "2023/2418", "2026/2387", "2025/1106"]

/-- Art. 13(4)(f) (M1): membership test for the recognised programmes. -/
def equivalentProgrammeRecognised (programme : String) : Bool :=
  equivalentProgrammes.contains programme

/-- Art. 13(4)(f) (M1): every listed programme is recognised. -/
theorem equivalentProgrammes_recognised :
    equivalentProgrammes.all equivalentProgrammeRecognised = true := by decide

/-- Art. 13(4)(g): the cost of components originating outside the Union, EEA EFTA States and
    Ukraine must not be higher than 35 % of the estimated cost of the components of the
    defence product. -/
def componentCostOk (outsideCost totalComponentCost : Nat) : Bool :=
  decide (10000 * outsideCost ≤ 3500 * totalComponentCost)

/-- Art. 13(4)(g): exactly 35 % is allowed, one basis point more is not. -/
theorem componentCost_boundary :
    componentCostOk 35 100 = true ∧ componentCostOk 3500 10000 = true ∧
    componentCostOk 351 1000 = false ∧ componentCostOk 3501 10000 = false := by
  decide

/-- Art. 13(4)(g): a compliant component cost never exceeds the total component cost. -/
theorem componentCostOk_le (o t : Nat) (h : componentCostOk o t = true) : o ≤ t := by
  simp only [componentCostOk, decide_eq_true_eq] at h
  omega

/-- Art. 13(4)(h): for category-two products the manufacturer must be able to decide, without
    third-country restrictions, on the design of the product, including substituting or
    removing restricted components. -/
def designFreedomOk (category : ProductCategory) (freeToDecideDesign : Bool) : Bool :=
  category != .two || freeToDecideDesign

/-- Art. 13(5): the urgent-need derogation from paragraphs 2 and 4, under conditions (a) or (b). -/
def urgentNeedDerogationOk (noCompliantEquivalent muchShorterLeadTime : Bool) : Bool :=
  noCompliantEquivalent || muchShorterLeadTime

/-- Art. 13(8): the methods of implementation. -/
inductive ImplementationMethod where
  /-- Art. 13(8)(a): procurements by Ukraine validated by the Commission or Participating
      Member States. -/
  | procurementValidated
  /-- Art. 13(8)(b): common procurement under Regulation (EU) 2025/1106. -/
  | commonProcurement
  /-- Art. 13(8)(c): agreements between Ukraine and Member States or the EDA. -/
  | agreementMsOrEda
  /-- Art. 13(8)(d): procurement agreements with international or intergovernmental
      organisations. -/
  | internationalOrganisation
  /-- Art. 13(8)(e): contributions to the Ukraine Support Instrument (Regulation (EU) 2025/2643),
      the Ukraine Investment Framework or other Union programmes. -/
  | contributionUnionProgramme
  deriving DecidableEq, Repr

/-- Art. 13(8), last subparagraph: other products for defence purposes may also be procured by
    Ukraine below EUR 7 000 000, in euro cents. -/
def otherProductsThreshold : Nat := 700000000

/-- Art. 13(8): a procurement of other products for defence purposes below the threshold. -/
def belowThreshold (amount : Nat) : Bool := decide (amount < otherProductsThreshold)

/-- Art. 13(9): contracts must be signed after 14 January 2026 to be eligible. -/
def contractSignedInTime (signed : Date) : Bool := decide (contractSignatureCutoff < signed)

/-- Art. 13(9): signed on 14 January 2026 itself is not eligible; 15 January 2026 is. -/
theorem contract_boundary :
    contractSignedInTime contractSignatureCutoff = false ∧
    contractSignedInTime ⟨2026, 1, 15⟩ = true := by decide

/-- Art. 13(11): the cumulative conditions for a third country without an agreement under
    Art. 17 of Regulation (EU) 2025/1106, determined by a Council implementing act. -/
structure ThirdCountryConditions where
  /-- Art. 13(11)(a): a fair and proportionate financial contribution to the borrowing costs, as
      cash to the borrowing costs subsidy (external assigned revenue under Art. 21(2)(e) of
      Regulation (EU, Euratom) 2024/2509). -/
  fairContribution : Bool
  /-- Art. 13(11)(b): a Security and Defence Partnership with the Union. -/
  securityPartnership : Bool
  /-- Art. 13(11)(c): significant financial and military support to Ukraine. -/
  significantSupport : Bool
  deriving DecidableEq, Repr

/-- Art. 13(11): all three conditions must be fulfilled. -/
def ThirdCountryConditions.fulfilled (c : ThirdCountryConditions) : Bool :=
  c.fairContribution && c.securityPartnership && c.significantSupport

/-- Art. 13(10) and (11): upon entry into force of the delegated act or the Council implementing
    act, the third country counts among the EEA EFTA States and Ukraine for Art. 13(4). -/
def countsForArt13_4 (actInForce : Bool) (c : ThirdCountryConditions) : Bool :=
  actInForce && c.fulfilled

/-! ## Schedules, the Expert Group, the special account and monitoring (Arts. 14 to 17) -/

/-- Art. 14(1): the product schedule for each activity, expenditure or measure. -/
structure ProductSchedule where
  /-- Art. 14(1)(a): a description of the defence product or other product for defence
      purposes. -/
  description : String
  /-- Art. 14(1)(b): information on compliance with Art. 13. -/
  art13Compliance : Bool
  deriving DecidableEq, Repr

/-- Art. 14(3): no schedule is required for contributions under Art. 13(8)(e). -/
def scheduleRequired (method : ImplementationMethod) : Bool :=
  method != .contributionUnionProgramme

/-- Art. 15(1) and (2): Ukraine's Defence Industrial Capacities Expert Group. -/
def expertGroupMembers : List String :=
  ["Commission", "EEAS", "EDA", "Participating Member States", "EEA EFTA States"]

/-- Art. 16: the special account for the management of the defence industrial capacities
    assistance. -/
structure SpecialAccount where
  /-- Art. 16(a): all payments of the supported contracts or agreements are paid from the
      account. -/
  allPaymentsFromAccount : Bool
  /-- Art. 16(b): the Commission has monitoring rights over the account. -/
  commissionMonitoring : Bool
  /-- Art. 16(c): the monthly report is submitted within 10 working days of the end of each
      month. -/
  monthlyReportTimely : Bool
  deriving DecidableEq, Repr

/-- Art. 16(c) with Regulation No 1182/71 Art. 3: the monthly report is due within 10 working
    days of the end of the month (day number of the last day). -/
def monthlyReportDeadline (hol : List Date) (monthEnd : Date) : Nat :=
  workingDaysPeriodEnd hol monthEnd 10

/-- Art. 16(c): the deadline is never earlier than 10 calendar days after the month end. -/
theorem monthlyReportDeadline_min (hol : List Date) (monthEnd : Date) :
    monthEnd.toDays + 10 ≤ monthlyReportDeadline hol monthEnd :=
  days_le_workingDays hol monthEnd 10

/-- Art. 17(2) to (7): who monitors the implementation and the delivery, per method of
    Art. 13(8). -/
def monitorOf (method : ImplementationMethod) (validatedByCommission : Bool) : String :=
  match method with
  | .procurementValidated =>
      if validatedByCommission then "Commission" else "Participating Member State"
  | .commonProcurement => "Participating Member States"
  | .agreementMsOrEda => "Member State or EDA"
  | .internationalOrganisation => "international organisation"
  | .contributionUnionProgramme => "none (Art. 17(1) to (7) do not apply)"

/-- Art. 17(8): below EUR 7 000 000 for other products for defence purposes, Art. 17(1) to (7)
    do not apply, but Ukraine regularly reports and the Commission undertakes risk-based
    controls. -/
def belowThresholdMonitoringOk (regularlyReports riskBasedControls : Bool) (amount : Nat) :
    Bool :=
  !belowThreshold amount || (regularlyReports && riskBasedControls)

/-- Art. 17(9): on non-implementation or non-delivery, the Commission engages with Ukraine to
    repurpose the funds. -/
def repurposeEngaged (notifiedOrAware : Bool) : Bool := notifiedOrAware

/-! ## Modification of framework agreements (Art. 18) -/

/-- Art. 18(2): a contracting authority of a Participating Member State may add Ukraine as a
    party to an existing framework agreement or contract with an undertaking complying with
    criteria equivalent to Art. 13(4) and (5). -/
def mayAddUkraine (undertakingCompliant equivalentCriteria : Bool) : Bool :=
  undertakingCompliant && equivalentCriteria

/-- Art. 18(3): by derogation from Art. 29(2) of Directive 2009/81/EC, substantial amendments to
    the quantities are allowed only insofar as strictly necessary for Art. 18(2). -/
def quantityAmendmentOk (strictlyNecessary : Bool) : Bool := strictlyNecessary

/-! ## Voluntary prioritisation of defence products (Art. 19) -/

/-- Art. 19(12): fines for non-compliance with a prioritisation measure, at most EUR 300 000,
    in euro cents. -/
def fineCap : Nat := 30000000

/-- Art. 19(12): a fine is within the cap. -/
def fineOk (fine : Nat) : Bool := decide (fine ≤ fineCap)

/-- Art. 19(12): exactly EUR 300 000 is allowed, one cent more is not. -/
theorem fine_boundary : fineOk fineCap = true ∧ fineOk (fineCap + 1) = false := by decide

/-- Art. 19(16): the time limit for observations on the preliminary findings may not be less
    than 14 working days. -/
def minObservationWorkingDays : Nat := 14

/-- Art. 19(16) with Regulation No 1182/71 Art. 3: the observations deadline, in day numbers. -/
def observationsDeadline (hol : List Date) (preliminaryFindings : Date) : Nat :=
  workingDaysPeriodEnd hol preliminaryFindings minObservationWorkingDays

/-- Art. 19(16): the deadline leaves at least 14 calendar days after the findings. -/
theorem observationsDeadline_min (hol : List Date) (d : Date) :
    d.toDays + minObservationWorkingDays ≤ observationsDeadline hol d :=
  days_le_workingDays hol d minObservationWorkingDays

/-- Art. 19(7): no liability for a breach of a contract governed by the law of a Participating
    Member State where the breach is strictly necessary, the implementing act was complied
    with, and the request was not solely to avoid a prior obligation. -/
def liabilityWaived (breachStrictlyNecessary actComplied notSolePurpose : Bool) : Bool :=
  breachStrictlyNecessary && actComplied && notSolePurpose

/-! ## The Loan Agreement, repayment triggers, requests and the borrowing costs subsidy
    (Arts. 20 to 22) -/

/-- Art. 20(2)(j)(i) to (iv): the four repayment triggers. -/
inductive RepaymentTrigger where
  /-- Art. 20(2)(j)(i): cash received by Ukraine for war reparations, indemnities or any
      financial settlement from Russia. -/
  | cashReparations
  /-- Art. 20(2)(j)(ii): non-monetary assets received for war reparations (except territory),
      90 days after receipt. -/
  | nonMonetaryAssets
  /-- Art. 20(2)(j)(iii): breach of the Art. 5(1) precondition (Art. 20(2)(h)). -/
  | preconditionBreach
  /-- Art. 20(2)(j)(iv): fraud, corruption or other illegal activity detrimental to the
      financial interests of the Union. -/
  | fraud
  deriving DecidableEq, Repr

/-- Art. 20(2)(j): Ukraine is liable for the repayment of the principal within 30 days of the
    trigger. -/
def principalRepaymentDeadline (triggerDate : Date) : Date := triggerDate.addDays 30

/-- Art. 20(2)(j)(ii): the trigger for non-monetary assets arises 90 days after their receipt; the
    Commission may grant a strictly warranted extension on request. -/
def nonMonetaryTriggerDate (received : Date) : Date := received.addDays 90

/-- Art. 20(2)(k)(i): where trigger (j)(i) or (ii) occurred, Ukraine repays the monetary value
    of the settlement in proportion to the loan outstanding against the sum of the loan
    outstanding, outstanding G7 reparations loans and outstanding ERA Loans liabilities. The
    division rounds down (documented rounding). -/
def proportionalRepayment (settlement loanOutstanding g7ReparationsLoans eraLoans : Nat) : Nat :=
  settlement * loanOutstanding / (loanOutstanding + g7ReparationsLoans + eraLoans)

/-- Art. 20(2)(k)(i): the proportional repayment never exceeds the settlement received. -/
theorem proportionalRepayment_le_settlement (s o g e : Nat) :
    proportionalRepayment s o g e ≤ s := by
  unfold proportionalRepayment
  by_cases h : o + g + e = 0
  · simp [h]
  · have h0 : 0 < o + g + e := by omega
    have h1 : (s * o / (o + g + e)) * (o + g + e) ≤ s * o := by
      have h' := Nat.mul_div_le (s * o) (o + g + e)
      rwa [Nat.mul_comm] at h'
    have h2 : s * o ≤ s * (o + g + e) := Nat.mul_le_mul_left s (by omega)
    exact Nat.le_of_mul_le_mul_right (by omega) h0

/-- Art. 20(2)(k)(i): rounding down never overstates the proportional share. -/
theorem proportionalRepayment_mul_le (s o g e : Nat) :
    proportionalRepayment s o g e * (o + g + e) ≤ s * o := by
  unfold proportionalRepayment
  have h := Nat.mul_div_le (s * o) (o + g + e)
  rwa [Nat.mul_comm] at h

/-- Art. 20(2)(k)(ii): on a precondition breach, the total outstanding amount of the loan is
    repayable. -/
def breachRepayment (loanOutstanding : Nat) : Nat := loanOutstanding

/-- Arts. 20(2)(k)(i) and (ii): where the settlement does not exceed the total liabilities, the
    proportional repayment is bounded by the total outstanding (the breach amount). -/
theorem proportionalRepayment_le_breach (s o g e : Nat) (hs : s ≤ o + g + e) :
    proportionalRepayment s o g e ≤ breachRepayment o := by
  unfold proportionalRepayment breachRepayment
  by_cases h : o + g + e = 0
  · simp [h]
  · have h0 : 0 < o + g + e := by omega
    have h1 : (s * o / (o + g + e)) * (o + g + e) ≤ s * o := by
      have h' := Nat.mul_div_le (s * o) (o + g + e)
      rwa [Nat.mul_comm] at h'
    have h2 : s * o ≤ o * (o + g + e) := by
      have h' := Nat.mul_le_mul_right o hs
      rwa [Nat.mul_comm (o + g + e) o] at h'
    exact Nat.le_of_mul_le_mul_right (by omega) h0

/-- Art. 20(2)(k)(iii): on fraud, Ukraine repays the value of the fraudulent activity. -/
def fraudRepayment (fraudValue : Nat) : Nat := fraudValue

/-- Art. 20(3): non-compliance with the Loan Agreement lets the Commission suspend or cancel,
    in full or in part, the release of the instalment or tranches. -/
def maySuspendRelease (nonCompliance : Bool) : Bool := nonCompliance

/-- Art. 20(3), second sentence: non-compliance with the repayment terms additionally makes
    the total or part of the outstanding amount due and payable. -/
def mayAccelerate (nonCompliance repaymentNonCompliance : Bool) : Bool :=
  nonCompliance && repaymentNonCompliance

/-- Art. 20(3): acceleration needs the repayment non-compliance; suspension needs only the
    general non-compliance (the asymmetry). -/
theorem suspension_acceleration_asymmetry :
    maySuspendRelease true = true ∧ mayAccelerate true false = false ∧
    mayAccelerate true true = true := by decide

/-- Art. 20(3): whenever acceleration is possible, suspension is possible too. -/
theorem acceleration_implies_suspension (nc rpc : Bool)
    (h : mayAccelerate nc rpc = true) : maySuspendRelease nc = true := by
  simp only [mayAccelerate, Bool.and_eq_true] at h
  simp [maySuspendRelease, h.1]

/-- Art. 21(1): Ukraine may submit a request for funds, in principle, six times per year. -/
def requestsPerYearPrinciple : Nat := 6

/-- Art. 21(1): at most six requests for funds per calendar year. -/
def requestsPerYearOk (year : Nat) (requests : List Date) : Bool :=
  (requests.filter (fun r => r.year == year)).length ≤ requestsPerYearPrinciple

/-- Art. 21(4)(b): a request for funding above 20 % of the amount made accessible under the
    Art. 8 Council implementing decision needs a detailed justification. -/
def needsDetailedJustification (requested accessible : Nat) : Bool :=
  10000 * requested > 2000 * accessible

/-- Art. 22(1): the borrowing costs the Union may bear. -/
inductive BorrowingCost where
  /-- Cost of funding. -/
  | funding
  /-- Cost of liquidity management. -/
  | liquidityManagement
  /-- Cost of service for administrative overheads. -/
  | administrativeOverheads
  deriving DecidableEq, Repr

/-- Art. 22(1): all three kinds of service costs are eligible for the subsidy. -/
def BorrowingCost.subsidyEligible (_c : BorrowingCost) : Bool := true

/-- Art. 22(2): the borrowing costs subsidy awarded for a year, within the appropriations made
    available in the budgetary procedure. -/
def subsidyAward (requested appropriations : Nat) : Nat := min requested appropriations

/-- Art. 22(2): the award never exceeds the available appropriations. -/
theorem subsidyAward_le (r a : Nat) : subsidyAward r a ≤ a := Nat.min_le_right r a

/-! ## Release of assistance and financing (Arts. 23 and 24) -/

/-- Art. 23(1): the requirements the Commission assesses before deciding on the release. -/
structure ReleaseAssessment where
  /-- Art. 23(1)(a)(i) and (b)(i), monitored under Art. 5(2): the Art. 5(1) precondition. -/
  precondition : Precondition
  /-- Art. 23(1)(a)(ii): satisfactory fulfilment of the MoU policy conditions. -/
  mouFulfilled : Bool
  /-- Art. 23(1)(a)(iii) and (b)(iv): compliance with the Ukraine Support Loan Agreement of
      Art. 20. -/
  loanAgreementCompliant : Bool
  /-- Art. 23(1)(b)(ii): the contracts or agreements are for products compliant with Art. 13. -/
  contractsArt13 : Bool
  /-- Art. 23(1)(b)(ii): the Commission does not object to the methods of implementation. -/
  methodsNotObjected : Bool
  /-- Art. 23(1)(b)(iii): broad respect of the steps in the Annex to Council Implementing
      Decision (EU) 2024/1447. -/
  steps2024_1447 : Bool
  /-- Art. 23(1)(b)(iv): compliance with the Art. 16 obligations. -/
  art16Obligations : Bool
  /-- Art. 23(1)(b)(v): adequacy of the detailed justification under Art. 21(4)(b). -/
  justificationAdequate : Bool
  deriving DecidableEq, Repr

/-- Art. 23(1)(a): the requirements for macro-financial assistance. -/
def mfaReleaseOk (a : ReleaseAssessment) : Bool :=
  a.precondition.met && a.mouFulfilled && a.loanAgreementCompliant

/-- Art. 23(1)(b): the requirements for assistance to defence industrial capacities. -/
def defenceReleaseOk (a : ReleaseAssessment) : Bool :=
  a.precondition.met && a.contractsArt13 && a.methodsNotObjected && a.steps2024_1447 &&
    a.art16Obligations && a.loanAgreementCompliant && a.justificationAdequate

/-- Art. 23(1)(a)(i): no release of macro-financial assistance without the precondition. -/
theorem no_mfa_release_without_precondition (a : ReleaseAssessment)
    (h : a.precondition.met = false) : mfaReleaseOk a = false := by
  simp [mfaReleaseOk, h]

/-- Art. 23(1)(b)(i): no release of defence assistance without the precondition. -/
theorem no_defence_release_without_precondition (a : ReleaseAssessment)
    (h : a.precondition.met = false) : defenceReleaseOk a = false := by
  simp [defenceReleaseOk, h]

/-- Art. 23(2): for defence assistance, the amount disbursed equals the value of the contracts
    or agreements in the request, capped by the amount made accessible under Art. 8. -/
def disbursedDefence (contractValues : List Nat) (accessible : Nat) : Nat :=
  min contractValues.sum accessible

/-- Art. 23(2): the disbursed defence amount never exceeds the accessible amount. -/
theorem disbursedDefence_le (cv : List Nat) (acc : Nat) : disbursedDefence cv acc ≤ acc :=
  Nat.min_le_right _ _

/-- Art. 23(2): within the accessible amount, the disbursement equals the contract value. -/
theorem disbursedDefence_eq_of_le (cv : List Nat) (acc : Nat) (h : cv.sum ≤ acc) :
    disbursedDefence cv acc = cv.sum := by
  simp [disbursedDefence, Nat.min_eq_left h]

/-- Art. 23(2) with Art. 21(1): the release decision comes no earlier than the request for
    funds (the release clock runs from the request). -/
def releaseClockOk (request decision : Date) : Bool := decide (request ≤ decision)

/-- Art. 24(2): the borrowing and lending operations are carried out in euro. -/
def operationCurrency : String := "EUR"

/-- Art. 24(3): the assistance is not supported by the External Action Guarantee. -/
def externalActionGuarantee : Bool := false

/-- Art. 24(3): no provisioning is constituted and no provisioning rate is set (0 basis
    points). -/
def provisioningRateBp : Nat := 0

/-! ## Classified information, delegation and committee procedure (Arts. 25 to 27) -/

/-- Art. 25(2): the Commission uses a secured exchange system for classified and sensitive
    information with Ukraine. -/
def securedExchangeSystem : Bool := true

/-- Art. 25(4): information received is used only for the purpose for which it was requested. -/
def purposeLimitation (usedOnlyAsRequested : Bool) : Bool := usedOnlyAsRequested

/-- Art. 26(6): the objection period for a delegated act under Art. 13(10): two months from
    notification, extended by two months at the initiative of the European Parliament or the
    Council. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 26(6): a delegated act notified on 31 December 2026 can be objected to until
    28 February 2027, or 30 April 2027 with the extension. -/
theorem objection_example :
    objectionEnd ⟨2026, 12, 31⟩ false = ⟨2027, 2, 28⟩ ∧
    objectionEnd ⟨2026, 12, 31⟩ true = ⟨2027, 4, 30⟩ := by
  decide

/-- Art. 26(3): a revocation decision takes effect on the day following its publication in the
    Official Journal (or a later date specified in the decision). -/
def revocationEffective (publishedDecision : Date) : Date := publishedDecision.addDays 1

/-- Art. 27(1) and (3): the committee of representatives of the Participating Member States
    within the meaning of Regulation (EU) No 182/2011; the examination procedure (Art. 5 of that
    Regulation) applies. -/
def examinationProcedureApplies : Bool := true

/-! ## Dialogue, information and entry into force (Arts. 28 to 30) -/

/-- Art. 28(1) and (2): the Ukraine Support Loan dialogue; the European Parliament may express
    its views in resolutions. -/
def dialogueEnhanced : Bool := true

/-- Art. 29(1): the Commission informs the European Parliament and the Council of developments
    without undue delay. -/
def informedWithoutDelay (informed : Bool) : Bool := informed

/-- Art. 30, third paragraph: binding in its entirety and directly applicable in the
    participating Member States. -/
def directlyApplicableInParticipating : Bool := true

end EuLaw.Programmes.UkraineSupportLoan
