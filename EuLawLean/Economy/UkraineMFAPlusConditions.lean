import EuLawLean.Economy.UkraineMFAPlus
import EuLawLean.Institutions.Comitology

/-!
# Macro-financial assistance + to Ukraine, Regulation (EU) 2022/2463: conditions and reporting

Regulation (EU) 2022/2463 of 14 December 2022, OJ L 322, 16.12.2022, p. 1,
ELI <http://data.europa.eu/eli/reg/2022/2463/oj>, CELEX 32022R2463; text read on CELLAR on
25 December 2026. This module completes `UkraineMFAPlus.lean` with Arts. 1 to 3, 8 to 11, 14, 15
and 18 to 20: the objectives and areas, the monitoring of the precondition, the memorandum of
understanding (MoU), the timing of instalments, the assessments and the information duties.

## Assumptions

* The actual MoU concluded with Ukraine is outside the module: its elements are inputs.
* Art. 18: points (a), (b) and (c) of Art. 220(5) of Regulation (EU, Euratom) 2018/1046 are kept
  as letters, as in `financingAgreementPoints`.
* Art. 20(1) sets no day for the annual report; the title of the Article gives the yearly cycle.
-/

namespace EuLaw.Economy.UkraineMFAPlus

open EuLaw.Time

/-! ## Subject matter, objectives, areas (Arts. 1 to 3) -/

/-- Art. 1(1): the complete list of forms of support. -/
def allForms : List Form := [.loan, .nonRepayable, .interestSubsidy]

/-- Art. 1(1): there is no other form. -/
theorem allForms_complete (f : Form) : f ∈ allForms := by cases f <;> decide

/-- Art. 1(2): what the Regulation lays down. -/
inductive Content where
  | objectives | financing | formsOfFunding | rulesForFunding
  deriving DecidableEq, Repr

/-- Art. 2(1): the qualities of the short-term relief. -/
structure Relief where
  predictable : Bool
  continuous : Bool
  orderly : Bool
  timely : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): the relief corresponds to the general objective. -/
def Relief.meetsGeneralObjective (r : Relief) : Bool :=
  r.predictable && r.continuous && r.orderly && r.timely

/-- Arts. 2(2) and 3: the specific objective which an area of support serves first. -/
def Area.objective : Area → Objective
  | .fundingNeeds => .macroFinancialStability
  | .rehabilitation | .reconstructionPreparation => .rehabilitation
  | .reforms | .alignment | .administrativeCapacity => .reformAgenda

/-- Arts. 3 and 4(3): an area may be financed by non-repayable support when its objective is one of
    Art. 2(2)(b) and (c). -/
def Area.nonRepayableEligible (a : Area) : Bool := a.objective.nonRepayableEligible

/-- Arts. 3(a) and 4(3): only the general funding needs are left to loans. -/
theorem only_funding_needs_excluded (a : Area) :
    a.nonRepayableEligible = false ↔ a = .fundingNeeds := by
  cases a <;> simp [Area.nonRepayableEligible, Area.objective, Objective.nonRepayableEligible]

/-- Art. 3(b): examples of what rehabilitation covers. -/
def rehabilitationExamples : List String :=
  ["energy infrastructure", "water systems", "transport networks", "internal roads", "bridges",
   "healthcare facilities", "schools", "housing for relocated persons"]

/-! ## Precondition (Art. 8) -/

/-- Art. 8(2), (3): a monitoring of the precondition by the Commission and the European External
    Action Service, under Decision 2010/427/EU. -/
structure Monitoring where
  date : Date
  byCommission : Bool
  byEEAS : Bool
  /-- The regular enlargement report was duly taken into account, as appropriate. -/
  enlargementReport : Bool
  /-- The circumstances in Ukraine and the consequences of martial law were considered. -/
  martialLawConsidered : Bool
  finding : Precondition

/-- Art. 8(2): the monitoring was properly carried out. -/
def Monitoring.proper (m : Monitoring) : Bool :=
  m.byCommission && m.byEEAS && m.enlargementReport && m.martialLawConsidered

/-- Art. 8(1), (2): a disbursement on `d` is preceded by a proper monitoring, not later than `d`,
    which finds the precondition met. -/
def monitoredBefore (d : Date) (ms : List Monitoring) : Bool :=
  ms.any fun m => m.proper && m.finding.met && decide (m.date ≤ d)

/-- Art. 8(2): without any monitoring there is no basis for a disbursement. -/
theorem no_monitoring (d : Date) : monitoredBefore d [] = false := rfl

/-! ## Memorandum of understanding and reporting (Arts. 9, 10) -/

/-- Art. 9(1), third sentence: the commitments among the policy conditions. -/
inductive Commitment where
  /-- Sound financial management: anti-corruption. -/
  | antiCorruption
  /-- Fight against organised crime. -/
  | organisedCrime
  /-- Anti-fraud. -/
  | antiFraud
  /-- Avoidance of conflict of interests. -/
  | conflictOfInterests
  /-- Transparent and accountable framework for rehabilitation and, where appropriate,
      reconstruction. -/
  | accountableRehabilitation
  deriving DecidableEq, Repr

/-- Art. 9(1): the commitments required. -/
def requiredCommitments : List Commitment :=
  [.antiCorruption, .organisedCrime, .antiFraud, .conflictOfInterests, .accountableRehabilitation]

/-- Arts. 9(1) and 10(1): the MoU. -/
structure MoU where
  /-- Policy conditions, linked to Arts. 2, 3 and 8. -/
  policyConditions : Bool
  linkedToObjectives : Bool
  commitments : List Commitment
  /-- Indicative financial planning. -/
  financialPlanning : Bool
  /-- Art. 10(1): reporting requirements ensuring efficiency, transparency and accountability. -/
  reportingRequirements : Bool
  deriving DecidableEq, Repr

/-- Arts. 9(1) and 10(1): the MoU has the required content. -/
def MoU.complete (m : MoU) : Bool :=
  m.policyConditions && m.linkedToObjectives && requiredCommitments.all m.commitments.contains &&
    m.financialPlanning && m.reportingRequirements

/-- Art. 9(1): leaving out the anti-fraud commitment makes the MoU incomplete. -/
theorem antifraud_needed (m : MoU) (h : m.commitments.contains .antiFraud = false) :
    m.complete = false := by
  have h' : requiredCommitments.all m.commitments.contains = false := by
    simp only [requiredCommitments, List.all_cons, h, Bool.false_and, Bool.and_false]
  simp only [MoU.complete, h', Bool.false_and, Bool.and_false]

/-- Art. 9(2): amending the MoU is possible after the mid-term review, which is optional. -/
def mayAmendMoU (reviewedAtMidTerm : Bool) : Bool := reviewedAtMidTerm

/-- Arts. 9(3) and 19(1), (2): the adoption or amendment of the MoU by the examination procedure
    (Art. 5 of Regulation (EU) No 182/2011). -/
def mouOutcome (ctx : EuLaw.Institutions.Comitology.Context)
    (b : EuLaw.Institutions.Ballot) : EuLaw.Institutions.Comitology.Outcome :=
  EuLaw.Institutions.Comitology.examinationOutcome ctx b

/-- Arts. 9(3) and 19(2): a negative opinion of the committee stops the MoU at that stage. -/
theorem negative_opinion_blocks (ctx : EuLaw.Institutions.Comitology.Context)
    (b : EuLaw.Institutions.Ballot)
    (h : EuLaw.Institutions.Comitology.examinationOpinion ctx.allParticipate b = .negative) :
    mouOutcome ctx b = .cannotAdopt := by
  simp [mouOutcome, EuLaw.Institutions.Comitology.examinationOutcome, h]

/-- Art. 10(2): the verification of the Commission: at regular intervals (`months`, an input), on
    reporting and progress, with the results sent to the Parliament and the Council. -/
def verificationsRegular (months : Nat) : List (Date × Bool) → Bool
  | (a, i) :: (b, j) :: rest =>
      i && decide (b ≤ a.addMonths months) && verificationsRegular months ((b, j) :: rest)
  | [(_, i)] => i
  | [] => false

/-! ## Release, assessment, information (Arts. 11, 14, 15) -/

/-- Art. 11(1), (2): the plan of disbursement decided by the Commission for an instalment: a
    timeframe, and tranches each falling within it. -/
structure DisbursementPlan where
  from_ : Date
  until_ : Date
  /-- Date and amount of each tranche, in cents. -/
  tranches : List (Date × Nat)
  deriving DecidableEq, Repr

/-- Art. 11(1): the plan is in order: at least one tranche, all within the timeframe, which itself
    ends by 31 March 2024 for loans (Art. 4(1)). -/
def DisbursementPlan.ok (p : DisbursementPlan) : Bool :=
  !p.tranches.isEmpty && decide (p.until_ ≤ disbursementDeadline) &&
    p.tranches.all fun t => decide (p.from_ ≤ t.1) && decide (t.1 ≤ p.until_)

/-- Art. 11(1): the instalment paid by the plan. -/
def DisbursementPlan.instalment (p : DisbursementPlan) : Instalment := ⟨p.tranches.map (·.2)⟩

/-- Art. 11(1): a proper plan gives a well-formed instalment. -/
theorem plan_wellFormed (p : DisbursementPlan) (h : p.ok = true) : p.instalment.wellFormed = true := by
  simp only [DisbursementPlan.ok, Bool.and_eq_true] at h
  have h1 := h.1.1
  cases hp : p.tranches <;> simp_all [DisbursementPlan.instalment, Instalment.wellFormed]

/-- Art. 14: the operational assessment of Ukraine's systems. -/
structure OperationalAssessment where
  /-- Soundness of the financial arrangements. -/
  financialArrangements : Bool
  administrativeProcedures : Bool
  /-- Internal and external control mechanisms. -/
  controlMechanisms : Bool
  /-- Conducted during the implementation of the Instrument. -/
  duringImplementation : Bool
  /-- Conducted together with that of Decisions 2022/1201 and 2022/1628 (optional). -/
  joint : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14: the assessment covers everything required. -/
def OperationalAssessment.complete (a : OperationalAssessment) : Bool :=
  a.financialArrangements && a.administrativeProcedures && a.controlMechanisms &&
    a.duringImplementation

/-- Art. 14: carrying it out jointly is a free choice. -/
theorem joint_assessment_optional (a : OperationalAssessment) :
    ({ a with joint := true } : OperationalAssessment).complete = a.complete := rfl

/-- Art. 15: what the Parliament and the Council are told. -/
inductive InformationEvent where
  /-- Developments, disbursements included, with the relevant documents in due time. -/
  | development
  | disbursement
  /-- Suspension or cancellation under Art. 13(2), with the reasons. -/
  | suspensionOrCancellation
  deriving DecidableEq, Repr

/-- Art. 15: the information must be given without delay, with reasons (others: in due time). -/
def InformationEvent.withoutDelay : InformationEvent → Bool
  | .suspensionOrCancellation => true
  | _ => false

/-! ## Financing agreement, annual report (Arts. 18, 20) -/

/-- Art. 18: the financing agreement for non-repayable support. -/
structure FinancingAgreement where
  /-- Points of Art. 220(5) of the Financial Regulation reproduced. -/
  points : List Char
  protectsFinancialInterests : Bool
  checksAndAudits : Bool
  preventsFraud : Bool
  recovery : Bool
  deriving DecidableEq, Repr

/-- Art. 18: the agreement is in order: among the provisions of Art. 220(5) only points (a) to (c),
    and the provisions on the protection of the financial interests. -/
def FinancingAgreement.ok (f : FinancingAgreement) : Bool :=
  f.points.all financingAgreementPoints.contains && f.protectsFinancialInterests &&
    f.checksAndAudits && f.preventsFraud && f.recovery

/-- Art. 18: a clause from point (d) of Art. 220(5) is excluded. -/
theorem point_d_excluded (f : FinancingAgreement) (h : f.points = ['d']) : f.ok = false := by
  simp [FinancingAgreement.ok, h, financingAgreementPoints]

/-- Art. 20(1)(a) to (c): the parts of the annual report. -/
inductive AnnualReportPart where
  /-- (a) Progress in implementing the support. -/
  | progress
  /-- (b) Economic situation and prospects, implementation of the conditions of Section 2. -/
  | economyAndConditions
  /-- (c) Connection between the MoU conditions, the macro-financial situation and the decisions to
      release instalments. -/
  | connectionWithReleases
  deriving DecidableEq, Repr

/-- Art. 20(1): the report has the three parts and an evaluation of the implementation. -/
def annualReportOk (parts : List AnnualReportPart) (evaluation : Bool) : Bool :=
  [AnnualReportPart.progress, .economyAndConditions, .connectionWithReleases].all parts.contains &&
    evaluation

/-- Art. 20(2): what the ex-post evaluation assesses, and its deadline. -/
def expostReportOk (sent endOfAvailability : Date) (resultsAndEfficiency contributionToAims : Bool) :
    Bool :=
  decide (sent ≤ expostDeadline endOfAvailability) && resultsAndEfficiency && contributionToAims

/-! ## Concrete cases -/

/-- A complete MoU. -/
def sampleMoU : MoU := ⟨true, true, requiredCommitments, true, true⟩

#guard sampleMoU.complete
#guard !{ sampleMoU with commitments := [.antiCorruption] }.complete
#guard DisbursementPlan.ok ⟨⟨2023, 1, 17⟩, ⟨2023, 3, 31⟩, [(⟨2023, 1, 17⟩, 300000000000)]⟩
#guard !DisbursementPlan.ok ⟨⟨2024, 3, 1⟩, ⟨2024, 4, 1⟩, [(⟨2024, 3, 1⟩, 1)]⟩
#guard monitoredBefore ⟨2023, 3, 1⟩
  [⟨⟨2023, 2, 20⟩, true, true, true, true, ⟨true, true, true⟩⟩]
#guard !monitoredBefore ⟨2023, 3, 1⟩
  [⟨⟨2023, 3, 2⟩, true, true, true, true, ⟨true, true, true⟩⟩]
#guard verificationsRegular 3 [(⟨2023, 1, 1⟩, true), (⟨2023, 4, 1⟩, true)]
#guard !verificationsRegular 3 [(⟨2023, 1, 1⟩, true), (⟨2023, 4, 2⟩, true)]
#guard FinancingAgreement.ok ⟨['a', 'c'], true, true, true, true⟩
#guard Area.nonRepayableEligible .reforms
#guard !expostReportOk ⟨2026, 1, 1⟩ periodEnd true true

end EuLaw.Economy.UkraineMFAPlus
