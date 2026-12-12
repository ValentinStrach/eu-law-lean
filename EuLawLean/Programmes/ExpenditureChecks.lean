import EuLawLean.Programmes.HomeAffairsFunds2014

/-!
# Expenditure checks under Implementing Regulation (EU) 2015/840

Consolidated text 02015R0840-20200715
<https://eur-lex.europa.eu/eli/reg_impl/2015/840/2020-07-15/eng>, including
<https://eur-lex.europa.eu/eli/reg_impl/2020/1019/oj>. This model concerns the national
programmes governed by Regulation 514/2014, including obligations surviving closure.
See <https://eur-lex.europa.eu/eli/reg/2014/514/2022-04-12/eng>, Arts. 38 to 40.

All financial amounts are cents of Union contribution. Annual totals are for projects
declared finalised, whereas the operational sample counts distinct projects in progress.
Use valid civil dates. National rules, applicability to a programme and evidence that a
check actually addressed the required subject are findings. A check can identify an
irregularity and itself comply with this Regulation.
-/

namespace EuLaw.Programmes.ExpenditureChecks

open EuLaw.Time
open EuLaw.Programmes.HomeAffairsFunds2014 (financialYearOf fyEnd)

/-- Art. 10. OJ L 134 of 30 May 2015, applicable in the Member States bound under
    the Treaties from the day following publication. -/
def inForce : Date := (⟨2015, 5, 30⟩ : Date).addDays 1

/-- Art. 5(2) as amended by Regulation 2020/1019, Art. 2. OJ L 225 of 14 July 2020. -/
def amendment : Date := (⟨2020, 7, 14⟩ : Date).addDays 1

/-- Art. 1(3). Additional evidence if an independent audit was required. -/
structure Audit where
  independent : Bool
  certificateAndReport : Bool
  formalAndArithmetic : Bool
  expenditureReview : Bool
  authoritySpecifiedScopeAndTemplate : Bool
  deriving Repr

/-- Art. 1(3). The auditor's required scope covers (a) and (c). -/
def Audit.complies (a : Audit) : Bool :=
  a.independent && a.certificateAndReport && a.formalAndArithmetic &&
    a.expenditureReview && a.authoritySpecifiedScopeAndTemplate

/-- Art. 1. One entry for each financial declaration seeking Union funds. The optional
    audit records the requirements imposed, including any shortcomings in delivery. -/
structure Declaration where
  formAndArithmeticChecked : Bool
  achievementOrProgressChecked : Bool
  relevanceAndComplianceReviewed : Bool
  inconsistencyOrIrregularity : Bool
  detailedLegalityAndRegularityChecks : Bool
  requiredAudit : Option Audit := none
  deriving Repr

/-- Art. 1(1) to (3). An independent audit supplements the authority's own checks. -/
def administrative (declarations : List Declaration) : Bool :=
  declarations.all fun d =>
    d.formAndArithmeticChecked && d.achievementOrProgressChecked &&
    d.relevanceAndComplianceReviewed &&
    (!d.inconsistencyOrIrregularity || d.detailedLegalityAndRegularityChecks) &&
    d.requiredAudit.all Audit.complies

/-- Art. 2. One visit, based on the beneficiary's records. An unannounced visit
    requires both legal authority and a risk to assurance from advance notice. -/
def visit (beneficiaryRecords unannounced allowedByNationalLaw noticeRisksAssurance : Bool) : Bool :=
  beneficiaryRecords && (!unannounced || (allowedByNationalLaw && noticeRisksAssurance))

/-- Art. 3(1) and (2). The authority checks the underlying transactions and contracts
    for legality and regularity, including the three specified verifications. -/
def financialChecks (assuranceOnTransactionsAndContracts matchedAccountsAndDocuments
    eligibilityChecked financingSourcesChecked : Bool) : Bool :=
  assuranceOnTransactionsAndContracts && matchedAccountsAndDocuments &&
    eligibilityChecked && financingSourcesChecked

/-- Arts. 3(3) and 4. The numerator and denominator always concern the same population. -/
structure Coverage where
  checked : Nat
  finalised : Nat
  deriving Repr, DecidableEq

/-- Arts. 3(3) and 4. A sample cannot exceed its population. -/
def Coverage.valid (c : Coverage) : Bool := decide (c.checked ≤ c.finalised)

/-- Arts. 3(3) and 4. Cross multiply to avoid rounding down a minimum. -/
def Coverage.tenth (c : Coverage) : Bool := decide (c.finalised ≤ 10 * c.checked)

/-- Art. 4(2) and (3). Append the year to cumulative totals, without averaging rates. -/
def Coverage.add (c y : Coverage) : Coverage :=
  ⟨c.checked + y.checked, c.finalised + y.finalised⟩

/-- Art. 4(1). Record the measured amount in error and the actual sample for year N.
    The last field identifies increased controls under paragraph 3 in year N. -/
structure Year where
  annual : Coverage
  errors : Nat
  increasedUnderArt4 : Bool := false
  deriving Repr

/-- Art. 4(1). No percentage is inferred from zero checks or inconsistent data. -/
def Year.rateAvailable (y : Year) : Bool :=
  y.annual.valid && decide (0 < y.annual.checked) && decide (y.errors ≤ y.annual.checked)

/-- Art. 4(2)(a) and (3). Test at least two percent using the amount checked. -/
def Year.high (y : Year) : Bool := decide (y.annual.checked ≤ 50 * y.errors)

/-- Art. 4(3). Analyse the extent, impact and representativeness of the errors,
    take preventive and corrective measures including additional checks, and report
    the analysis in the annual summary. -/
def errorResponse (y : Year) (analysis actionIncludingExtraChecks annualSummary : Bool) : Bool :=
  y.rateAvailable && (!y.high || (analysis && actionIncludingExtraChecks && annualSummary))

/-- Arts. 3(3) and 4. A reduction is discretionary. A missing rate yields no decision. -/
inductive Rule where
  | ordinary | mayReduce | mustIncrease | undetermined
  deriving DecidableEq, Repr

/-- Art. 4(2) and (3). The cumulative argument includes year N. When a previous increase
    brings the rate below two percent, the specific N+2 floor takes priority over the
    general option to reduce. A documented year with no finalised contribution and
    no checks or errors supplies no error rate and cannot justify a reduction. -/
def followingRule (y : Year) (cumulative : Coverage) : Rule :=
  if !cumulative.valid || cumulative.checked < y.annual.checked ||
      cumulative.finalised < y.annual.finalised ||
      cumulative.finalised - y.annual.finalised < cumulative.checked - y.annual.checked then
    .undetermined
  else if y.annual == ⟨0, 0⟩ && y.errors == 0 then .ordinary
  else if !y.rateAvailable then .undetermined
  else if y.high then .mustIncrease
  else if !y.increasedUnderArt4 && cumulative.tenth then .mayReduce
  else .ordinary

/-- Art. 4(3). Increasing the cash amount alone is insufficient. The annual percentage
    must rise strictly. Check both the new annual and updated cumulative floors. -/
def increased (previous cumulative next : Coverage) : Bool :=
  decide (previous.checked * next.finalised < next.checked * previous.finalised) &&
    next.tenth && (cumulative.add next).tenth

/-- Arts. 3(3) and 4. The first programme year has no predecessor. In later years
    distinguish the preceding accounts and cumulative totals from missing evidence. -/
inductive SampleHistory where
  | firstYear
  | previous (year : Year) (cumulative : Coverage)
  | missing
  deriving Repr

/-- Arts. 3(3) and 4. Check the percentage rules for a year with finalised projects.
    The ordinary floor applies in the first year. Paragraph 2 supplies no substitute
    numeric floor. A reduction under it still leaves the Art. 2 requirement for
    financial visits to be checked separately. -/
def financialSample (history : SampleHistory) (next : Coverage) : Option Bool :=
  if !next.valid || next.finalised == 0 then none
  else match history with
    | .firstYear => some next.tenth
    | .missing => none
    | .previous y cumulative =>
      match followingRule y cumulative with
      | .undetermined => none
      | .ordinary => some next.tenth
      | .mayReduce => some true
      | .mustIncrease => some (increased y.annual cumulative next)

/-- Art. 3(3). In the first year a positive, valid population passes exactly when
    the sample reaches ten percent, including at the boundary. -/
theorem first_year_passes_iff (c : Coverage) :
    financialSample .firstYear c = some true ↔
      0 < c.finalised ∧ c.checked ≤ c.finalised ∧ c.finalised ≤ 10 * c.checked := by
  by_cases valid : c.checked ≤ c.finalised <;> by_cases empty : c.finalised = 0 <;>
    simp [financialSample, Coverage.valid, Coverage.tenth, valid, empty, Nat.pos_of_ne_zero]

/-- Art. 4(3). A result of exactly two percent requires a response, even when the
    cumulative programme sample has exceeded the ordinary minimum. -/
theorem equality_requires_action (y : Year) (h : y.annual.checked = 50 * y.errors)
    (analysis reported : Bool) : errorResponse y analysis false reported = false := by
  simp [errorResponse, Year.high, h]

/-- Art. 4(3). Maintaining the previous ratio never fulfils the increase requirement. -/
theorem unchanged_insufficient (previous cumulative next : Coverage)
    (h : previous.checked * next.finalised = next.checked * previous.finalised) :
    increased previous cumulative next = false := by
  simp [increased, h]

/-- Art. 4(3). Passing an increase entails both ten-percent floors. -/
theorem both_floors (previous cumulative next : Coverage)
    (h : increased previous cumulative next = true) :
    next.finalised ≤ 10 * next.checked ∧
    cumulative.finalised + next.finalised ≤ 10 * (cumulative.checked + next.checked) := by
  simp [increased, Coverage.tenth, Coverage.add] at h
  exact ⟨h.1.2, of_decide_eq_true h.2⟩

/-- Art. 5(1). Verify implementation under the grant agreement, the reliability of
    indicators and progress without undue delay. -/
def operationalChecks (implementation indicators delays : Bool) : Bool :=
  implementation && indicators && delays

/-- Art. 5(2). Smallest integer number of distinct projects reaching one fifth. -/
def minimumVisits (projects : Nat) : Nat := (projects + 4) / 5

/-- Art. 5(2). The rounded minimum is exactly the test against the unrounded fraction. -/
theorem minimumVisits_iff (projects visited : Nat) :
    minimumVisits projects ≤ visited ↔ projects ≤ 5 * visited := by
  unfold minimumVisits
  omega

/-- Art. 5(2). Distinguish an outstanding deferred visit from a completed one. -/
inductive Operational where
  | invalidData | complete | deferred (outstanding : Nat) | shortfall (missing : Nat)
  deriving Repr, DecidableEq

/-- Art. 5(2). Assess at the annual check date and update for distinct make-up visits
    later in the programming period. Only pandemic impossibility permits deferral.
    The final flag indicates whether another in-period visit is still possible. -/
def operationalSample (annualCheck : Date) (projects visited laterInPeriod : Nat)
    (pandemicPrevented canStillVisit : Bool) : Operational :=
  let minimum := minimumVisits projects
  if projects < visited + laterInPeriod then .invalidData
  else if minimum ≤ visited then .complete
  else if annualCheck < amendment || !pandemicPrevented then .shortfall (minimum - visited)
  else if minimum ≤ visited + laterInPeriod then .complete
  else if canStillVisit then .deferred (minimum - visited - laterInPeriod)
  else .shortfall (minimum - visited - laterInPeriod)

/-- Art. 5(2). Without the pandemic condition a later visit cannot cure an annual shortfall. -/
theorem no_ordinary_carryover (day : Date) (projects visited later : Nat) (openPeriod : Bool)
    (valid : visited + later ≤ projects) (short : visited < minimumVisits projects) :
    operationalSample day projects visited later false openPeriod =
      .shortfall (minimumVisits projects - visited) := by
  simp [operationalSample, Nat.not_lt.mpr valid, Nat.not_le.mpr short]

/-- Arts. 2 and 6. Check that the programme includes both kinds of on-site control
    and that the sample balances the prescribed factors. -/
def sampleDesign (financial operational projectTypesAndSizes transactions beneficiaries
    implementingModes risks costBenefit : Bool) : Bool :=
  financial && operational && projectTypesAndSizes && transactions && beneficiaries &&
    implementingModes && risks && costBenefit

/-- Art. 7(1). Each field records inclusion of the corresponding information, including
    a zero ineligible amount when appropriate. -/
structure Report where
  projectAndGrant : Bool
  controllerNameAndSignature : Bool
  beneficiary : Bool
  kindOfControl : Bool
  scopeRequired : Bool
  scope : Bool
  expenditureInScopeAndVerified : Bool
  ineligibleAmount : Bool
  findingsActionsAndReaction : Bool
  checklist : Bool
  deriving Repr

/-- Art. 7(1) and (2). One report per control. A checklist must carry the same data. -/
def Report.complete (r : Report) : Bool :=
  r.projectAndGrant && r.controllerNameAndSignature && r.beneficiary && r.kindOfControl &&
    (!r.scopeRequired || r.scope) && r.expenditureInScopeAndVerified &&
    r.ineligibleAmount && r.findingsActionsAndReaction

/-- Art. 7(1). Record a missing report as none. The list has one slot for each control,
    including an administrative control or a combined visit. -/
def reportsComplete (slots : List (Option Report)) : Bool :=
  slots.all (fun r => r.any Report.complete)

/-- Art. 7(2). Checklist and narrative formats are interchangeable for the completeness test. -/
theorem format_independent (r : Report) :
    Report.complete { r with checklist := true } = Report.complete { r with checklist := false } := rfl

/-- Art. 8. Functional independence from project managers is required when the
    Responsible Authority is itself the executing body. -/
def independence (executes independentController : Bool) : Bool :=
  !executes || independentController

/-- Art. 9(2) to (4). A clock cannot expire before its triggering event occurs. -/
inductive Event where
  | absent | pending | completed (year : Nat)
  deriving Repr, DecidableEq

/-- Art. 9(2) to (4). For these paragraphs read unqualified years as calendar years,
    distinct from the expressly financial year in paragraph 1. -/
def Event.retentionDue (e : Event) (years : Nat) (day : Date) : Bool :=
  match e with
  | .absent => false
  | .pending => true
  | .completed y => decide (day.year ≤ y + years)

/-- Art. 9. Final payment declaration is pending if the date is absent. Recovery is
    complete only upon both full recovery and credit to the programme. -/
structure FileHistory where
  finalPaymentDeclared : Option Date
  recovery : Event := .absent
  clearance : Event := .absent
  proceedings : Event := .absent
  nationalThrough : Option Date := none
  deriving Repr

/-- Art. 9(1). Retain through four years after the financial year of declaration.
    Use Art. 38 of Regulation 514/2014 for the financial year. Its Art. 40(2) limits
    expenditure in the last accounts without changing the general year definition. -/
def FileHistory.baseline (f : FileHistory) (day : Date) : Bool :=
  match f.finalPaymentDeclared with
  | none => true
  | some d => decide (day ≤ fyEnd (financialYearOf d + 4))

/-- Art. 9(1) to (4) and (6). The baseline covers Commission (including OLAF) and Court
    of Auditors access. The three extensions are for Commission access. A longer national
    retention period is checked separately from these EU access rights. -/
def FileHistory.commissionAccess (f : FileHistory) (day : Date) : Bool :=
  f.baseline day || f.recovery.retentionDue 3 day || f.clearance.retentionDue 1 day ||
    f.proceedings.retentionDue 1 day

/-- Art. 9(6). A national period can only extend the combined minimum. -/
def FileHistory.keep (f : FileHistory) (day : Date) : Bool :=
  f.commissionAccess day || f.nationalThrough.any (day ≤ ·)

/-- Art. 9(1) and (5). Check retention rules and access for records, documents and
    metadata. An exclusively electronic file needs admissibility under national law. -/
def FileHistory.compliant (f : FileHistory) (day : Date) (beneficiaryRules paper electronic
    electronicEvidenceAllowed availableToCommission availableToCourt : Bool) : Bool :=
  beneficiaryRules && (!f.keep day || paper || (electronic && electronicEvidenceAllowed)) &&
    (!f.commissionAccess day || availableToCommission) &&
    (!f.baseline day || availableToCourt)

/-- Art. 9(2). An unresolved irregularity prevents release at the ordinary cutoff. -/
theorem pending_recovery (f : FileHistory) (day : Date) :
    FileHistory.keep { f with recovery := .pending } day = true := by
  simp [FileHistory.keep, FileHistory.commissionAccess, Event.retentionDue]

end EuLaw.Programmes.ExpenditureChecks
