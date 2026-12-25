import EuLawLean.Social.MinimumWages

/-!
# Directive (EU) 2022/2041: the promotion, enforcement and reporting duties in detail

Directive (EU) 2022/2041 on adequate minimum wages, OJ L 275, 25.10.2022, p. 33,
ELI <http://data.europa.eu/eli/dir/2022/2041/oj>, CELEX 32022L2041; text read on CELLAR on
25 December 2026, as it stands after C-19/23. This module completes `MinimumWages.lean` with
Arts. 1(1) to (4), 4(1), 5(1) and (6), 6, 7, 8, 9, 10, 11, 12, 13, 14, 16 and 17.

## Assumptions

* Assessments left to the Member States ("as appropriate", effectiveness, proportionality, equal
  footing) are Boolean inputs; the structure of each duty and who owes it follow the text.
* Art. 4(1) is owed by every Member State, whatever its system or its coverage (C-19/23 upheld
  Art. 4(1)(d) and Art. 4(2)).
* Art. 10(3): the Commission reports "every second year", without a fixed day; only the cycle is
  modelled.
-/

namespace EuLaw.Social.MinimumWages

open EuLaw.Time

/-! ## Subject matter and what the Directive never requires (Art. 1) -/

/-- Art. 1(1)(a) to (c): the parts of the framework. -/
inductive FrameworkPart where
  /-- (a) Adequacy of statutory minimum wages. -/
  | adequacy
  /-- (b) Promoting collective bargaining on wage-setting. -/
  | collectiveBargaining
  /-- (c) Effective access to rights to minimum wage protection, where provided for. -/
  | effectiveAccess
  deriving DecidableEq, Repr

/-- Art. 1(1), (3), (5): the part concerns the Member State: (a) only those with a statutory
minimum wage, (b) all, (c) only where national law or collective agreements give the right. -/
def FrameworkPart.concerns (sys : WageSystem) (rightProvided : Bool) : FrameworkPart → Bool
  | .adequacy => sys.hasStatutory
  | .collectiveBargaining => true
  | .effectiveAccess => rightProvided

/-- Art. 1(2) to (4): what a Member State might be asked to do. -/
inductive Demand where
  /-- Art. 1(3): set a given level of the minimum wage. -/
  | setLevel
  /-- Art. 1(3), (4)(a): introduce a statutory minimum wage. -/
  | introduceStatutory
  /-- Art. 1(4)(b): declare a collective agreement universally applicable. -/
  | declareUniversal
  /-- Art. 1(2): override the autonomy of the social partners. -/
  | overrideSocialPartners
  /-- Art. 4(1): promote collective bargaining. -/
  | promoteBargaining
  deriving DecidableEq, Repr

/-- Art. 1(2) to (4): only the promotion of bargaining can be required by the Directive. -/
def Demand.imposedByDirective : Demand → Bool
  | .promoteBargaining => true
  | _ => false

/-- Art. 1(3), (4): neither a level, nor a statutory wage, nor an extension is imposed. -/
theorem nothing_imposed_on_pay : Demand.imposedByDirective .setLevel = false ∧
    Demand.imposedByDirective .introduceStatutory = false ∧
    Demand.imposedByDirective .declareUniversal = false := by decide

/-! ## Promotion of collective bargaining (Art. 4(1)) -/

/-- Art. 4(1)(a) to (d): the measures of a Member State. -/
structure PromotionMeasures where
  /-- With the involvement of the social partners. -/
  partnersInvolved : Bool
  /-- (a) Capacity of the social partners, in particular at sector or cross-industry level. -/
  capacityBuilding : Bool
  /-- (b) Constructive, meaningful and informed negotiations, on an equal footing, both parties
  having access to appropriate information. -/
  informedNegotiations : Bool
  /-- (c) Protection of the right to bargain, and of workers and trade union representatives
  against discrimination in employment for taking part. -/
  protectionOfWorkers : Bool
  /-- (d) Protection of trade unions and employers' organisations against interference by each
  other. -/
  protectionAgainstInterference : Bool
  /-- (c), (d) "as appropriate": measures of protection are needed in the Member State. -/
  protectionNeeded : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(1): the promotion duty is met. -/
def PromotionMeasures.compliant (p : PromotionMeasures) : Bool :=
  p.partnersInvolved && p.capacityBuilding && p.informedNegotiations &&
    (!p.protectionNeeded || (p.protectionOfWorkers && p.protectionAgainstInterference))

/-- Art. 4(1)(c), (d): conduct in the field of collective bargaining. -/
inductive BargainingConduct where
  /-- (c) Employment discrimination because a worker or a representative takes part, or wishes to
  take part, in collective bargaining on wage-setting. -/
  | employmentDiscrimination (becauseOfBargaining : Bool)
  /-- (d) Interference of one side, its agents or members, in the establishment, functioning or
  administration of the other. -/
  | interference (byOtherSide : Bool)
  deriving DecidableEq, Repr

/-- Art. 4(1)(c), (d): conduct against which protection is due. -/
def BargainingConduct.protectedAgainst : BargainingConduct → Bool
  | .employmentDiscrimination b => b
  | .interference b => b

/-- Art. 4: the whole of Art. 4: promotion for all, framework and plan below 80 %. -/
def art4Compliant (p : PromotionMeasures) (b : Bargaining) (asOf : Date) : Bool :=
  p.compliant && art4_2Compliant b asOf

/-- Art. 4(1), (2): reaching 80 % does not end the promotion duty of paragraph 1. -/
theorem promotion_owed_above_threshold (p : PromotionMeasures) (b : Bargaining) (asOf : Date)
    (hb : b.coverage.belowThreshold = false) : art4Compliant p b asOf = p.compliant := by
  simp [art4Compliant, art4_2_not_triggered b asOf hb]

/-- Art. 4(2), first and second sentences: below 80 %, the framework is needed besides the
plan. -/
theorem framework_needed (b : Bargaining) (asOf : Date)
    (h : b.coverage.belowThreshold = true) (hf : b.framework = none) :
    art4_2Compliant b asOf = false := by
  simp [art4_2Compliant, h, hf]

/-! ## Procedure, variations, social partners (Arts. 5(1), 5(6), 6, 7) -/

/-- Art. 5(1), second sentence: the aims of the criteria. -/
inductive AdequacyAim where
  | decentStandardOfLiving
  | reduceInWorkPoverty
  | socialCohesionAndConvergence
  | reduceGenderPayGap
  deriving DecidableEq, Repr

/-- Art. 5(1): the criteria pursue all the aims listed. -/
def aimsPursued (as : List AdequacyAim) : Bool :=
  [AdequacyAim.decentStandardOfLiving, .reduceInWorkPoverty, .socialCohesionAndConvergence,
    .reduceGenderPayGap].all as.contains

/-- Art. 5(1), fifth sentence as it stands after C-19/23: a decision based on national criteria
with weights chosen by the Member State: the weighted score of `(weight, value)` pairs. No
weighting is excluded by the Directive. -/
def weightedScore (cs : List (Nat × Nat)) : Nat := (cs.map fun p => p.1 * p.2).foldr (· + ·) 0

/-- Art. 5(1): a criterion may be given no weight at all. -/
theorem zero_weight_allowed (v : Nat) (cs : List (Nat × Nat)) :
    weightedScore ((0, v) :: cs) = weightedScore cs := by simp [weightedScore]

/-- Art. 5(6): a consultative body: designated or established, able to operate, and advising the
competent authorities on statutory minimum wages. -/
structure ConsultativeBody where
  designatedOrEstablished : Bool
  operational : Bool
  deriving DecidableEq, Repr

/-- Art. 5(6): one or more bodies, every one enabled to function. -/
def consultativeBodiesOk (bs : List ConsultativeBody) : Bool :=
  !bs.isEmpty && bs.all fun b => b.designatedOrEstablished && b.operational

/-- Art. 6(1): the pay of a worker, in cents, under a statutory minimum wage `smw` reduced by
`reduction` through a variation or deduction, which counts only if permitted. -/
def lawfulMinimum (smw reduction : Nat) (v : Variation) : Nat :=
  if v.permitted then smw - reduction else smw

/-- Art. 6(1): a discriminatory variation leaves the full statutory minimum wage due. -/
theorem discriminatory_variation_void (s r : Nat) (v : Variation)
    (h : v.nonDiscriminatory = false) : lawfulMinimum s r v = s := by
  simp [lawfulMinimum, Variation.permitted, h]

/-- Art. 7: the quality of the involvement on one matter. -/
structure Involvement where
  /-- Timely and effective. -/
  timelyAndEffective : Bool
  /-- Voluntary participation in the discussions throughout the decision-making process. -/
  throughoutProcess : Bool
  /-- Including through the consultative bodies of Art. 5(6). -/
  throughConsultativeBodies : Bool
  deriving DecidableEq, Repr

/-- Art. 7: the involvement on one matter is sufficient. -/
def Involvement.ok (i : Involvement) : Bool :=
  i.timelyAndEffective && i.throughoutProcess && i.throughConsultativeBodies

/-- Art. 7(a) to (e): sufficient involvement on every matter; the matters on indexation and
variations have an object only where they exist, which the caller reflects in `inv`. -/
def involvementOk (inv : Matter → Involvement) : Bool := art7Compliant fun m => (inv m).ok

/-- Art. 7: a hurried consultation on the updates alone breaks the duty. -/
theorem late_involvement_fails (inv : Matter → Involvement)
    (h : (inv .updates).timelyAndEffective = false) : involvementOk inv = false :=
  art7_each _ .updates (by simp [Involvement.ok, h])

/-! ## Enforcement and procurement (Arts. 8, 9) -/

/-- Art. 8(a): controls and field inspections by labour inspectorates or other enforcement
bodies. -/
structure Controls where
  effective : Bool
  proportionate : Bool
  nonDiscriminatory : Bool
  deriving DecidableEq, Repr

/-- Art. 8: the measures for effective access to statutory minimum wages. -/
structure AccessMeasures where
  /-- With the involvement of the social partners. -/
  partnersInvolved : Bool
  /-- (a). -/
  controls : Controls
  /-- (b) Training and guidance, so that authorities proactively target non-compliant
  employers. -/
  trainingAndGuidance : Bool
  proactiveTargeting : Bool
  deriving DecidableEq, Repr

/-- Art. 8 (Chapter II, hence only for statutory minimum wages, Art. 1(5) aside): the duty is
met. -/
def AccessMeasures.compliant (sys : WageSystem) (a : AccessMeasures) : Bool :=
  !sys.hasStatutory ||
    (a.partnersInvolved && a.controls.effective && a.controls.proportionate &&
      a.controls.nonDiscriminatory && a.trainingAndGuidance && a.proactiveTargeting)

/-- Art. 9: the obligations which operators and subcontractors must respect in public
procurement and concession contracts. -/
inductive ProcurementObligation where
  /-- Applicable obligations regarding wages. -/
  | wages
  /-- The right to organise (ILO Convention No 87). -/
  | rightToOrganise
  /-- Collective bargaining on wage-setting (ILO Convention No 98). -/
  | collectiveBargaining
  deriving DecidableEq, Repr

/-- Art. 9: the Directives under which the measures are taken. -/
def procurementDirectives : List String := ["2014/23/EU", "2014/24/EU", "2014/25/EU"]

/-- Art. 9: a firm in the contract chain: contractor or subcontractor, with the obligations it
breaks. -/
structure ChainMember where
  subcontractor : Bool
  broken : List ProcurementObligation
  deriving DecidableEq, Repr

/-- Art. 9: the award or performance is in order if no member of the chain breaks an
obligation. -/
def chainOk (c : List ChainMember) : Bool := c.all fun m => m.broken.isEmpty

/-- Art. 9: the breach of a subcontractor counts like that of the contractor. -/
theorem subcontractor_counts (o : ProcurementObligation) (c : List ChainMember) :
    chainOk (⟨true, [o]⟩ :: c) = false := by simp [chainOk]

/-! ## Monitoring and data collection (Art. 10) -/

/-- Art. 10(2), third subparagraph: the breakdowns of the statistics. -/
inductive Breakdown where
  | gender | age | disability | companySize | sector
  deriving DecidableEq, Repr

/-- Art. 10(2), third subparagraph: the breakdowns are given as far as available. -/
def breakdownsOk (available provided : List Breakdown) : Bool := available.all provided.contains

/-- Art. 10(2), second subparagraph: the kinds of collective agreement on which point (c)(i) is
reported. -/
inductive AgreementLevel where
  | sectoral | geographical | otherMultiEmployer | singleEmployer
  deriving DecidableEq, Repr

/-- Art. 10(2), second subparagraph: the lowest pay rates are reported at least for sectoral,
geographical and other multi-employer agreements, universally applicable ones included. -/
def AgreementLevel.mustReport : AgreementLevel → Bool
  | .singleEmployer => false
  | _ => true

/-- Art. 10(2)(c): an estimate replaces data only where accurate data are not available to the
national authorities. -/
def estimateAllowed (accurateDataAvailable : Bool) : Bool := !accurateDataAvailable

/-- Art. 10(2), fourth subparagraph: an item may be left out of the first report if it was not
available before 15 November 2024. -/
def mayOmit (reportYear : Nat) (availableFrom : Date) : Bool :=
  reportYear == 2025 && decide (dataCutoff ≤ availableFrom)

/-- Art. 10(2): the omission is limited to the first report. -/
theorem no_omission_later (y : Nat) (d : Date) (h : y ≠ 2025) : mayOmit y d = false := by
  simp [mayOmit, h]

/-- Art. 10(1), (2): the national reporting system: effective data collection tools, a report in
time with the required items, and the breakdowns available. -/
def monitoringOk (toolsInPlace : Bool) (sys : WageSystem) (y : Nat) (items : List ReportItem)
    (submitted : Date) (available provided : List Breakdown) : Bool :=
  toolsInPlace && reportCompliant sys y items submitted && breakdownsOk available provided

/-- Art. 10(3): the Commission's report: analysis of the national reports and of the action plans
of Art. 4(2), sent every second year to the Parliament and the Council, with simultaneous
publication of the data. -/
structure CommissionReport where
  year : Nat
  analysesReports : Bool
  analysesActionPlans : Bool
  toParliamentAndCouncil : Bool
  dataPublishedSimultaneously : Bool
  deriving DecidableEq, Repr

/-- Art. 10(3): the report `r` following the report of year `previous` is in order. -/
def CommissionReport.ok (r : CommissionReport) (previous : Nat) : Bool :=
  r.year == previous + 2 && r.analysesReports && r.analysesActionPlans &&
    r.toParliamentAndCouncil && r.dataPublishedSimultaneously

/-! ## Information, redress, penalties (Arts. 11 to 14) -/

/-- Art. 11: the information to be made public. -/
structure PublicInformation where
  statutoryWages : Bool
  universallyApplicableAgreements : Bool
  redressMechanisms : Bool
  /-- In the most relevant language, where necessary. -/
  relevantLanguage : Bool
  comprehensiveAndAccessible : Bool
  accessibleToPersonsWithDisabilities : Bool
  deriving DecidableEq, Repr

/-- Art. 11: the information duty is met; the part on statutory wages has an object only where
they exist, the part on agreements where some are universally applicable. -/
def PublicInformation.compliant (sys : WageSystem) (universalAgreementsExist : Bool)
    (i : PublicInformation) : Bool :=
  (!sys.hasStatutory || i.statutoryWages) &&
    (!universalAgreementsExist || i.universallyApplicableAgreements) && i.redressMechanisms &&
    i.relevantLanguage && i.comprehensiveAndAccessible && i.accessibleToPersonsWithDisabilities

/-- Art. 12(1): who has access to dispute resolution and redress: workers, those whose employment
relationship has ended included, for rights provided for in national law or collective
agreements. -/
def hasRedress (worker relationshipEnded rightProvided : Bool) : Bool :=
  (worker || relationshipEnded) && rightProvided

/-- Art. 12(1): dismissal does not remove the right to redress. -/
theorem former_worker_has_redress : hasRedress false true true = true := rfl

/-- Art. 12(2): the reaction of an employer after a complaint or proceedings. -/
structure Reaction where
  /-- The person is a worker or a workers' representative (trade union members or representatives
  included). -/
  protectedPerson : Bool
  /-- Adverse treatment or consequence. -/
  adverse : Bool
  /-- It results from a complaint lodged with the employer. -/
  afterComplaint : Bool
  /-- It results from proceedings to enforce compliance. -/
  afterProceedings : Bool
  deriving DecidableEq, Repr

/-- Art. 12(2): the reaction is one against which protection is due. -/
def Reaction.protectedAgainst (r : Reaction) : Bool :=
  r.protectedPerson && r.adverse && (r.afterComplaint || r.afterProceedings)

/-- Art. 13: an infringement gives rise to a penalty under the Directive only for rights and
obligations within its scope which are provided for in national law or collective agreements. -/
def penaltyDue (withinDirective providedForNationally infringed : Bool) : Bool :=
  withinDirective && providedForNationally && infringed

/-- Art. 13: the Directive creates no penalty for a right that national law does not give. -/
theorem no_penalty_without_national_right (w i : Bool) : penaltyDue w false i = false := by
  cases w <;> rfl

/-- Art. 14: who must be told of the transposing measures and the provisions in force. -/
inductive Audience where
  | workers
  | employers
  /-- Small and medium-sized enterprises among the employers. -/
  | smes
  deriving DecidableEq, Repr

/-- Art. 14: the dissemination reaches every audience. -/
def disseminationOk (reached : List Audience) : Bool :=
  [Audience.workers, .employers, .smes].all reached.contains

/-! ## Non-regression, transposition (Arts. 16, 17) -/

/-- Art. 16(1), (2): a change of the national level of protection. -/
inductive Change where
  /-- Lowering or abolishing minimum wages, or reducing the general level of protection. -/
  | reduction
  /-- More favourable rules or agreements, higher statutory minimum wages. -/
  | improvement
  deriving DecidableEq, Repr

/-- Art. 16(1), (2): the Directive may be relied on as a ground for the change (it bars nothing
that has another basis in national law, subject to Art. 16(3)). -/
def Change.mayRelyOnDirective : Change → Bool
  | .reduction => false
  | .improvement => true

/-- Art. 16(3): a right given by another act of the Union survives. -/
def rightSurvives (givenByOtherUnionAct givenByDirective : Bool) : Bool :=
  givenByOtherUnionAct || givenByDirective

/-- Art. 17(1), (2), (4): the transposition file of a Member State. -/
structure Transposition where
  adoptedOn : Date
  /-- Art. 17(1): Commission informed immediately. -/
  commissionInformed : Bool
  /-- Art. 17(1): reference to the Directive in the measures or on their publication. -/
  containsReference : Bool
  /-- Art. 17(2): main measures communicated. -/
  textCommunicated : Bool
  /-- Art. 17(4): with a description of the involvement of the social partners. -/
  involvementDescribed : Bool
  /-- Art. 17(3): effective involvement of the social partners. -/
  partnersInvolved : Bool
  deriving DecidableEq, Repr

/-- Art. 17(1) to (4): the transposition is complete and in time. -/
def Transposition.compliant (t : Transposition) : Bool :=
  transposedInTime t.adoptedOn && t.commissionInformed && t.containsReference &&
    t.textCommunicated && t.involvementDescribed && t.partnersInvolved

/-- Art. 17(3): when implementation is entrusted to the social partners, the Member State answers
for the result at all times. -/
def memberStateLiable (_entrusted : Bool) (obligationsMet : Bool) : Bool := !obligationsMet

/-- Art. 17(3): entrusting the social partners does not shift responsibility. -/
theorem entrusting_shifts_nothing (o : Bool) :
    memberStateLiable true o = memberStateLiable false o := rfl

/-! ## Concrete cases -/

/-- A Member State which does everything under Art. 4(1). -/
def fullPromotion : PromotionMeasures := ⟨true, true, true, true, true, true⟩

#guard art4Compliant fullPromotion ⟨⟨85, 100⟩, none, none⟩ ⟨2026, 1, 1⟩
#guard !art4Compliant { fullPromotion with capacityBuilding := false } ⟨⟨85, 100⟩, none, none⟩
  ⟨2026, 1, 1⟩
#guard lawfulMinimum 150000 20000 ⟨true, true, true⟩ == 130000
#guard mayOmit 2025 ⟨2025, 1, 10⟩
#guard !mayOmit 2025 ⟨2024, 11, 14⟩
#guard monitoringOk true .collectiveOnly 2027 [.coverageRate, .lowestCollectiveRates, .uncoveredWages]
  ⟨2027, 9, 30⟩ [.gender] [.gender, .age]
#guard !monitoringOk true .collectiveOnly 2027
  [.coverageRate, .lowestCollectiveRates, .uncoveredWages] ⟨2027, 10, 1⟩ [] []
#guard !(Transposition.mk ⟨2024, 11, 16⟩ true true true true true).compliant

end EuLaw.Social.MinimumWages
