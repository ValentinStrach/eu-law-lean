import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Economy.FiscalRules

/-!
# Budgetary Frameworks Directive: Council Directive 2011/85/EU

Council Directive 2011/85/EU of 8 November 2011 on requirements for budgetary frameworks of the
Member States (OJ L 306, 23.11.2011, p. 41, CELEX 32011L0085, ELI
<https://eur-lex.europa.eu/eli/dir/2011/85/oj>), as amended by Council Directive (EU) 2024/1265
of 29 April 2024 (OJ L, 2024/1265, 30.4.2024, ELI
<https://eur-lex.europa.eu/eli/dir/2024/1265/oj>, entered into force on 30 April 2024; note that
the published English text of Art. 3 of Directive 2024/1265 prints "Official Journey" for
"Official Journal").

Source: consolidated version `02011L0085-20240430` retrieved from CELLAR on 11 December 2026
(18 articles in force: Arts. 1 to 7, 8a, 9 to 18; Art. 8, Art. 4(4), Art. 4(7) and Art. 9(3) were
deleted by Directive 2024/1265).

## Articles covered (Articles 1 to 7, 8a, 9 to 18)

* Art. 1: subject matter and purpose (rules on Member States' budgetary frameworks to ensure
  compliance with TFEU obligations on avoiding excessive government deficits).
* Art. 2: definitions ('government', 'deficit', 'investment' per Protocol No 12 Art. 2;
  general government sub-sectors per Annex A to Regulation (EU) No 549/2013; and the eight
  components (a) to (h) of a 'budgetary framework').
* Art. 3: public accounting systems covering all sub-sectors with ESA accrual capability,
  internal control and independent audits; quarterly sub-sector fiscal data publication (with
  the integrated harmonised accrual system exemption for separate deficit publication); and
  Eurostat quarterly GFS publication (tables 25, 27 and 28 of Annex B to Regulation 549/2013).
* Art. 4: realistic macrofiscal forecasts based on most likely or more prudent scenarios,
  comparison and explanation against Commission forecasts, public Commission methodologies and
  MFF expenditure forecasts, specification and publication of official forecasts with annual
  technical dialogues, and independent ex-post evaluations (including the four-consecutive-year
  significant-bias corrective action duty).
* Art. 5: country-specific multiannual numerical fiscal rules for general government promoting
  Protocol No 12 deficit/debt compliance and Regulation (EU) 2024/1263 medium-term horizons.
* Art. 6: required rule elements (target/scope, independent monitoring by an Art. 8a IFI or
  functionally autonomous body, consequences of non-compliance) and bounded escape clauses.
* Art. 7: consistency of annual budget legislation with country-specific numerical fiscal rules.
* Art. 8a: independent fiscal institutions (IFIs), inserted by Directive 2024/1265: legal basis,
  possibility of multiple IFIs, competence-based transparent appointment, five independence and
  resource guarantees (a) to (e), five core tasks (a) to (e), and comply-or-explain duty with
  public explanation within two months under Regulation 1182/71.
* Art. 9: credible, effective national medium-term budgetary frameworks with a fiscal planning
  horizon of at least three years and procedures covering items (a) to (d).
* Art. 10: consistency of annual budget legislation with medium-term national budgetary
  objectives, with due explanation for any departure.
* Art. 11: optional update of the medium-term budgetary plan upon appointment of a new
  government, indicating differences from the previous plan.
* Art. 12: sub-sector consistency across Chapters II, III and IV, consistent accounting rules,
  and integrity of data collection and processing systems.
* Art. 13: coordination mechanisms across all general government sub-sectors and clear budgetary
  responsibilities.
* Art. 14: fiscal transparency disclosures (extra-budgetary bodies/funds and combined debt and
  balance impact, tax expenditure impact, contingent liabilities including guarantees, NPLs,
  public corporations, disaster and climate-related contingent liabilities and fiscal shock
  costs where possible, and significant corporate equity participations).
* Art. 15: original transposition deadline (31 December 2013), interim report deadline
  (14 December 2012), correlation tables, and Directive 2024/1265 interim and transposition
  deadlines (30 June 2025 and 31 December 2025).
* Art. 16: five-yearly Commission state-of-play reports on public accounting (IPSAS) and IFI
  capacity from 31 December 2025, and five-yearly effectiveness reviews from 31 December 2030.
* Art. 17: entry into force on the twentieth day following OJ publication (13 December 2011 for
  Directive 2011/85/EU; 30 April 2024 for Directive 2024/1265).
* Art. 18: addressees (the Member States).

## Assumptions

* Deficit and debt ratios to GDP reuse the signed integer basis-point representation of
  `EuLaw.Economy.FiscalRules` (`deficitRef = 300`, `debtRef = 6000`).
* In Art. 3(2), the phrase "before the end of the following quarter or after publication of the
  relevant data by the Commission (Eurostat)" is modelled as satisfied when either timing
  condition holds, while quarterly sub-sector debt publication is always mandatory and separate
  quarterly sub-sector deficit publication is waived only when an integrated, comprehensive and
  nationally harmonised accrual financial accounting system is in place.
* In Art. 4(6), "a period of at least four consecutive years" is modelled as a maximal run of at
  least 4 consecutive `true` entries in a chronological Boolean list of significant forecast bias
  findings.
* In Art. 8a(6), the "two months from the date of issuance" period for publishing a public
  explanation when not complying with an IFI assessment is computed using Regulation (EEC,
  Euratom) No 1182/71 (`Reg1182_71.periodEndDate`), parameterised by the Member State public
  holiday list `hol`.
* Under Art. 17 (and Art. 3 of Directive 2024/1265), entry-into-force dates use
  `OfficialJournal.entryIntoForce` without working-day extension, matching institutional practice.
* Qualitative legal assessments (such as whether forecasts are "realistic", escape clauses are
  "limited", or explanations are "duly explained") are represented as structured Boolean inputs.
-/

namespace EuLaw.Economy.BudgetaryFrameworks

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal
open EuLaw.Economy.FiscalRules

/-! ## Art. 1 and Art. 2: Subject matter and definitions -/

/-- Art. 1: the Directive lays down detailed budgetary framework rules applicable to the Member
    States to ensure TFEU compliance on avoiding excessive government deficits. -/
def appliesToAllMemberStates : Bool := true

/-- Art. 2 (referencing Annex A to Regulation (EU) No 549/2013) and Art. 3(2): the four
    sub-sectors of general government. -/
inductive GeneralGovSubSector where
  | centralGovernment
  | stateGovernment
  | localGovernment
  | socialSecurityFunds
  deriving DecidableEq, Repr

def allSubSectors : List GeneralGovSubSector :=
  [.centralGovernment, .stateGovernment, .localGovernment, .socialSecurityFunds]

theorem mem_allSubSectors (s : GeneralGovSubSector) : s ∈ allSubSectors := by
  cases s <;> decide

/-- Art. 2, second paragraph, points (a) to (h): the eight constituent components of a national
    budgetary framework. -/
inductive FrameworkComponent where
  /-- (a) systems of public accounting and statistical reporting by the general government. -/
  | publicAccountingAndStats
  /-- (b) rules and procedures governing the preparation of forecasts for budgetary planning. -/
  | forecastRules
  /-- (c) country-specific numerical fiscal rules. -/
  | numericalFiscalRules
  /-- (d) budgetary procedures underpinning the budget process at all stages. -/
  | budgetaryProcedures
  /-- (e) medium-term budgetary frameworks. -/
  | mediumTermFrameworks
  /-- (f) arrangements for independent monitoring and analysis. -/
  | independentMonitoring
  /-- (g) mechanisms and rules regulating fiscal relationships across sub-sectors. -/
  | subSectorCoordination
  /-- (h) independent fiscal institutions established in accordance with Art. 8a. -/
  | independentFiscalInstitutions
  deriving DecidableEq, Repr

def allFrameworkComponents : List FrameworkComponent :=
  [.publicAccountingAndStats, .forecastRules, .numericalFiscalRules, .budgetaryProcedures,
   .mediumTermFrameworks, .independentMonitoring, .subSectorCoordination,
   .independentFiscalInstitutions]

theorem mem_allFrameworkComponents (c : FrameworkComponent) : c ∈ allFrameworkComponents := by
  cases c <;> decide

/-! ## Art. 3: Accounting and statistics -/

/-- Art. 3(1): requirements on national public accounting systems. -/
structure PublicAccountingSystem where
  coversAllSubSectorsComprehensivelyAndConsistently : Bool
  containsAccrualDataForESA : Bool
  subjectToInternalControl : Bool
  subjectToIndependentAudits : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): compliance of a Member State's public accounting system. -/
def satisfiesArt3_1 (p : PublicAccountingSystem) : Bool :=
  p.coversAllSubSectorsComprehensivelyAndConsistently &&
    p.containsAccrualDataForESA &&
    p.subjectToInternalControl &&
    p.subjectToIndependentAudits

theorem noAudit_fails_art3_1 (p : PublicAccountingSystem)
    (h : p.subjectToIndependentAudits = false) :
    satisfiesArt3_1 p = false := by
  simp [satisfiesArt3_1, h]

theorem noInternalControl_fails_art3_1 (p : PublicAccountingSystem)
    (h : p.subjectToInternalControl = false) :
    satisfiesArt3_1 p = false := by
  simp [satisfiesArt3_1, h]

/-- Calendar quarter (Q1 to Q4). -/
inductive Quarter where
  | q1
  | q2
  | q3
  | q4
  deriving DecidableEq, Repr

/-- Last day of quarter `q` in calendar year `year`. -/
def quarterEndDate (year : Nat) : Quarter → Date
  | .q1 => ⟨year, 3, 31⟩
  | .q2 => ⟨year, 6, 30⟩
  | .q3 => ⟨year, 9, 30⟩
  | .q4 => ⟨year, 12, 31⟩

/-- Art. 3(2): end of the quarter following quarter `q` in `year`. -/
def followingQuarterEnd (year : Nat) : Quarter → Date
  | .q1 => ⟨year, 6, 30⟩
  | .q2 => ⟨year, 9, 30⟩
  | .q3 => ⟨year, 12, 31⟩
  | .q4 => ⟨year + 1, 3, 31⟩

theorem quarterEndDate_valid {year : Nat} (hy : 1 ≤ year) (q : Quarter) :
    (quarterEndDate year q).Valid := by
  cases q <;> simp only [quarterEndDate, Date.Valid]
  all_goals
    have hm3 : daysInMonth year 3 = 31 := by simp [daysInMonth]
    have hm6 : daysInMonth year 6 = 30 := by simp [daysInMonth]
    have hm9 : daysInMonth year 9 = 30 := by simp [daysInMonth]
    have hm12 : daysInMonth year 12 = 31 := by simp [daysInMonth]
    omega

theorem followingQuarterEnd_valid {year : Nat} (hy : 1 ≤ year) (q : Quarter) :
    (followingQuarterEnd year q).Valid := by
  cases q <;> simp only [followingQuarterEnd, Date.Valid]
  all_goals
    have hm6 : daysInMonth year 6 = 30 := by simp [daysInMonth]
    have hm9 : daysInMonth year 9 = 30 := by simp [daysInMonth]
    have hm12 : daysInMonth year 12 = 31 := by simp [daysInMonth]
    have hm3n : daysInMonth (year + 1) 3 = 31 := by simp [daysInMonth]
    omega

theorem quarterEnd_lt_followingQuarterEnd {year : Nat} (hy : 1 ≤ year) (q : Quarter) :
    quarterEndDate year q < followingQuarterEnd year q := by
  apply Date.toDays_lt_of_key_lt (quarterEndDate_valid hy q) (followingQuarterEnd_valid hy q)
  cases q <;> simp only [quarterEndDate, followingQuarterEnd, Date.key] <;> omega

/-- Art. 3(2): quarterly sub-sector debt and deficit publication obligations. -/
structure QuarterlyFiscalData where
  hasIntegratedHarmonisedAccrualSystem : Bool
  publishesSubSectorDebt : Bool
  publishesSubSectorDeficit : Bool
  publishedBeforeFollowingQuarterEnd : Bool
  publishedAfterEurostat : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2): quarterly debt must always be published; quarterly deficit must be published
    separately unless the Member State operates an integrated, comprehensive and nationally
    harmonised accrual financial accounting system; publication must occur before the end of the
    following quarter or after Eurostat publication. -/
def satisfiesArt3_2 (d : QuarterlyFiscalData) : Bool :=
  d.publishesSubSectorDebt &&
    (d.hasIntegratedHarmonisedAccrualSystem || d.publishesSubSectorDeficit) &&
    (d.publishedBeforeFollowingQuarterEnd || d.publishedAfterEurostat)

theorem quarterly_debt_never_exempt (d : QuarterlyFiscalData)
    (h : d.publishesSubSectorDebt = false) :
    satisfiesArt3_2 d = false := by
  simp [satisfiesArt3_2, h]

theorem accrual_exempts_separate_deficit (b1 b2 : Bool) (h : b1 = true ∨ b2 = true) :
    satisfiesArt3_2 ⟨true, true, false, b1, b2⟩ = true := by
  rcases h with rfl | rfl <;> simp [satisfiesArt3_2]

theorem no_accrual_requires_deficit (d : QuarterlyFiscalData)
    (hacc : d.hasIntegratedHarmonisedAccrualSystem = false)
    (hdef : d.publishesSubSectorDeficit = false) :
    satisfiesArt3_2 d = false := by
  simp [satisfiesArt3_2, hacc, hdef]

/-- Art. 3(3): Annex B tables of Regulation (EU) No 549/2013 published by Eurostat every three
    months. -/
def eurostatGFSTables : List Nat := [25, 27, 28]

/-- Art. 3(3): Eurostat quarterly GFS publication interval in months. -/
def eurostatPublicationMonths : Nat := 3

/-! ## Art. 4: Forecasts -/

/-- Art. 4(1): macrofiscal scenario basis for annual and multiannual fiscal planning. Only the
    most likely or a more prudent scenario is permitted. -/
inductive ForecastScenario where
  | mostLikely
  | morePrudent
  | optimistic
  deriving DecidableEq, Repr

/-- Art. 4(1): checks whether the chosen macrofiscal scenario is lawful. -/
def scenarioPermitted : ForecastScenario → Bool
  | .mostLikely => true
  | .morePrudent => true
  | .optimistic => false

theorem optimistic_scenario_forbidden : scenarioPermitted .optimistic = false := rfl

/-- Art. 4(1) and (5): preparation, comparison, publication and Commission dialogue duties for
    official macroeconomic and budgetary forecasts. -/
structure ForecastCompliance where
  realisticAndUpToDate : Bool
  scenario : ForecastScenario
  comparedWithCommission : Bool
  significantDifferencesExplained : Bool
  responsibleInstitutionSpecified : Bool
  officialForecastsPublic : Bool
  /-- Art. 4(5): technical dialogues held with the Commission in the year (at least 1). -/
  annualTechnicalDialogues : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1) and (5): checks forecast preparation, comparison and annual dialogue rules. -/
def satisfiesArt4_1_5 (f : ForecastCompliance) : Bool :=
  f.realisticAndUpToDate &&
    scenarioPermitted f.scenario &&
    f.comparedWithCommission &&
    f.significantDifferencesExplained &&
    f.responsibleInstitutionSpecified &&
    f.officialForecastsPublic &&
    decide (1 ≤ f.annualTechnicalDialogues)

/-- Art. 4(2) and (3): Commission duties to publish forecast methodologies/assumptions and
    provide Union MFF expenditure forecasts. -/
def commissionForecastDuties (methodologiesPublic mffExpenditureForecastsProvided : Bool) : Bool :=
  methodologiesPublic && mffExpenditureForecastsProvided

/-- Art. 4(6): threshold of consecutive years with significant forecast bias triggering mandatory
    public corrective action (4 consecutive years). -/
def biasThresholdYears : Nat := 4

private def maxConsecutiveTrueAux (cur best : Nat) : List Bool → Nat
  | [] => best
  | true :: xs =>
    let cur' := cur + 1
    maxConsecutiveTrueAux cur' (max cur' best) xs
  | false :: xs =>
    maxConsecutiveTrueAux 0 best xs

/-- Length of the longest run of consecutive `true` entries in a history list. -/
def maxConsecutiveTrue (history : List Bool) : Nat :=
  maxConsecutiveTrueAux 0 0 history

/-- Art. 4(6): returns `true` when an ex-post evaluation detects a significant bias affecting
    macroeconomic forecasts over a period of at least four consecutive years. -/
def hasSignificantFourYearBias (history : List Bool) : Bool :=
  decide (biasThresholdYears ≤ maxConsecutiveTrue history)

/-- Art. 4(6): independent ex-post forecast evaluation requirements. -/
structure ExPostEvaluation where
  producerId : Nat
  evaluatorId : Nat
  evaluatorIndependentOrAutonomous : Bool
  resultsPublic : Bool
  takenIntoAccountInFuture : Bool
  yearlySignificantBias : List Bool
  correctiveActionTaken : Bool
  correctiveActionPublic : Bool
  deriving DecidableEq, Repr

/-- Art. 4(6): the evaluator must be distinct from the producing body and functionally
    autonomous or independent, results must be public and used in future forecasts, and a
    significant bias over at least four consecutive years requires public corrective action. -/
def satisfiesArt4_6 (e : ExPostEvaluation) : Bool :=
  decide (e.evaluatorId ≠ e.producerId) &&
    e.evaluatorIndependentOrAutonomous &&
    e.resultsPublic &&
    e.takenIntoAccountInFuture &&
    (!hasSignificantFourYearBias e.yearlySignificantBias ||
      (e.correctiveActionTaken && e.correctiveActionPublic))

/-- Art. 4(6): self-evaluation by the forecast-producing body never complies. -/
theorem selfEvaluation_fails_art4_6 (e : ExPostEvaluation) (h : e.evaluatorId = e.producerId) :
    satisfiesArt4_6 e = false := by
  unfold satisfiesArt4_6
  simp [h]

/-- Art. 4(6): a significant bias over four consecutive years mandates corrective action that
    is made public. -/
theorem fourConsecutiveBias_requires_public_action (e : ExPostEvaluation)
    (hbias : hasSignificantFourYearBias e.yearlySignificantBias = true)
    (hok : satisfiesArt4_6 e = true) :
    e.correctiveActionTaken = true ∧ e.correctiveActionPublic = true := by
  unfold satisfiesArt4_6 at hok
  simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true'] at hok
  rcases hok with ⟨⟨⟨⟨_, _⟩, _⟩, _⟩, hc⟩
  rcases hc with hnb | hact
  · simp [hbias] at hnb
  · exact hact

/-- Counterexample showing non-consecutive years do not satisfy "at least four consecutive years":
    six biased years split 3 + 3 by one unbiased year do not trigger the Art. 4(6) duty, whereas
    four consecutive biased years at the end do. -/
theorem threeBiasedYears_split_counterexample :
    hasSignificantFourYearBias [true, true, true, false, true, true, true] = false ∧
      hasSignificantFourYearBias [false, true, true, true, true] = true := by
  decide

/-! ## Arts. 5, 6 and 7: Numerical fiscal rules -/

/-- Art. 5(a): checks whether general government deficit and debt (in basis points of GDP) respect
    the Protocol No 12 reference values imported from `EuLaw.Economy.FiscalRules`
    (`deficitRef = 300`, `debtRef = 6000`). -/
def respectsProtocol12ReferenceValues (deficitBp debtBp : Int) : Bool :=
  decide (deficitBp ≤ deficitRef ∧ debtBp ≤ debtRef)

/-- Art. 5: requirements on each Member State's country-specific numerical fiscal rules. -/
structure NumericalFiscalRuleFramework where
  coversGeneralGovernmentAsWhole : Bool
  multiannualPeriod : Bool
  promotesProtocol12Compliance : Bool
  consistentWithReg2024_1263Horizon : Bool
  deriving DecidableEq, Repr

/-- Art. 5: checks whether the framework satisfies the Treaty-compliance and medium-term horizon
    objectives. -/
def satisfiesArt5 (r : NumericalFiscalRuleFramework) : Bool :=
  r.coversGeneralGovernmentAsWhole && r.multiannualPeriod &&
    r.promotesProtocol12Compliance && r.consistentWithReg2024_1263Horizon

/-- Art. 6(1) and (2): required elements of country-specific numerical fiscal rules and escape
    clause constraints. -/
structure NumericalFiscalRuleSpec where
  /-- Art. 6(1)(a): target definition and scope of the rules. -/
  targetAndScopeDefined : Bool
  /-- Art. 6(1)(b): effective and timely monitoring by an Art. 8a IFI or autonomous body. -/
  monitoredByIFIOrAutonomousBody : Bool
  /-- Art. 6(1)(c): consequences in the event of non-compliance. -/
  nonComplianceConsequencesSpecified : Bool
  /-- Art. 6(2): whether the rules include escape clauses. -/
  hasEscapeClauses : Bool
  /-- Art. 6(2): if present, escape clauses set out limited specific circumstances consistent with
      TFEU and Regulation (EU) 2024/1263. -/
  escapeClausesLimitedAndConsistent : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): checks the mandatory specification elements and escape clause bounds. -/
def satisfiesArt6 (s : NumericalFiscalRuleSpec) : Bool :=
  s.targetAndScopeDefined &&
    s.monitoredByIFIOrAutonomousBody &&
    s.nonComplianceConsequencesSpecified &&
    (!s.hasEscapeClauses || s.escapeClausesLimitedAndConsistent)

theorem unboundedEscapeClause_fails_art6 (s : NumericalFiscalRuleSpec)
    (h1 : s.hasEscapeClauses = true) (h2 : s.escapeClausesLimitedAndConsistent = false) :
    satisfiesArt6 s = false := by
  simp [satisfiesArt6, h1, h2]

theorem noEscapeClause_satisfies_art6_2 (b : Bool) :
    satisfiesArt6 ⟨true, true, true, false, b⟩ = true := by
  simp [satisfiesArt6]

/-- Art. 7: annual budget legislation of Member States must be consistent with country-specific
    numerical fiscal rules in force. -/
def annualBudgetConsistentWithFiscalRules (consistent : Bool) : Bool :=
  consistent

/-! ## Art. 8a: Independent fiscal institutions -/

/-- Art. 8a(5)(a) to (e) (inserted by Directive 2024/1265): the five core tasks of independent
    fiscal institutions. -/
inductive IFITask where
  /-- (a) producing, assessing or endorsing annual and multiannual macroeconomic forecasts. -/
  | macroForecasts
  /-- (b) monitoring compliance with country-specific numerical fiscal rules. -/
  | monitorFiscalRules
  /-- (c) undertaking tasks under Arts. 11, 15(3) and 23 of Reg 2024/1263 and Art. 3(5) of Reg 1467/97. -/
  | governanceRegTasks
  /-- (d) assessing consistency, coherence and effectiveness of the national budgetary framework. -/
  | assessBudgetaryFramework
  /-- (e) upon invitation, participating in regular hearings and discussions at national Parliament. -/
  | parliamentaryHearings
  deriving DecidableEq, Repr

def allIFITasks : List IFITask :=
  [.macroForecasts, .monitorFiscalRules, .governanceRegTasks, .assessBudgetaryFramework,
   .parliamentaryHearings]

theorem mem_allIFITasks (t : IFITask) : t ∈ allIFITasks := by
  cases t <;> decide

/-- Art. 8a(6): assessments issued in the context of Art. 8a(5)(a), (b), (c) or (d) trigger the
    comply-or-explain obligation, whereas parliamentary hearings under (e) do not. -/
def triggersComplyOrExplain : IFITask → Bool
  | .macroForecasts => true
  | .monitorFiscalRules => true
  | .governanceRegTasks => true
  | .assessBudgetaryFramework => true
  | .parliamentaryHearings => false

/-- Art. 8a(1) and (2): Member States must establish at least one IFI and may establish more than
    one. -/
def ifiCountValid (count : Nat) : Bool :=
  decide (1 ≤ count)

theorem multiple_ifis_permitted : ifiCountValid 2 = true := by decide

/-- Art. 8a(1), (3) and (4): statutory basis, transparent competence-based appointment, and five
    independence/resource guarantees (a) to (e). -/
structure IndependentFiscalInstitution where
  establishedByBindingNationalProvision : Bool
  meritAndTransparentAppointment : Bool
  noInstructions : Bool
  timelyPublicCommunication : Bool
  adequateAndStableResources : Bool
  adequateAndTimelyInfoAccess : Bool
  regularExternalEvaluations : Bool
  deriving DecidableEq, Repr

/-- Art. 8a(1), (3) and (4): checks institutional setup and guarantees of an IFI. -/
def satisfiesArt8a_1_to_4 (i : IndependentFiscalInstitution) : Bool :=
  i.establishedByBindingNationalProvision &&
    i.meritAndTransparentAppointment &&
    i.noInstructions &&
    i.timelyPublicCommunication &&
    i.adequateAndStableResources &&
    i.adequateAndTimelyInfoAccess &&
    i.regularExternalEvaluations

/-- Art. 8a(6): deadline to present a public explanation when not complying with an IFI
    assessment (within two months from the date of issuance, using Regulation 1182/71). -/
def complyOrExplainDeadline (hol : List Date) (issuanceDate : Date) : Date :=
  periodEndDate hol issuanceDate (.months 2)

/-- An Art. 8a(6) two-month explanation deadline never precedes the issuance date. -/
theorem issuance_le_complyOrExplainDeadline (hol : List Date) {issuanceDate : Date}
    (hv : issuanceDate.Valid) :
    issuanceDate ≤ complyOrExplainDeadline hol issuanceDate := by
  change issuanceDate.toDays ≤ (periodEndDate hol issuanceDate (.months 2)).toDays
  simp only [periodEndDate, Date.toDays_ofDays]
  have h1 : issuanceDate.toDays ≤ (issuanceDate.addMonths 2).toDays :=
    Date.toDays_le_addMonths hv 2
  have h2 : Period.lastDay issuanceDate (.months 2) ≤ periodEnd hol issuanceDate (.months 2) :=
    lastDay_le_periodEnd hol issuanceDate (.months 2)
  exact Nat.le_trans h1 h2

/-- A later IFI assessment issuance date never yields an earlier two-month explanation deadline. -/
theorem complyOrExplainDeadline_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (hol : List Date) :
    complyOrExplainDeadline hol a ≤ complyOrExplainDeadline hol b := by
  change (periodEndDate hol a (.months 2)).toDays ≤ (periodEndDate hol b (.months 2)).toDays
  simp only [periodEndDate, Date.toDays_ofDays]
  exact periodEnd_mono ha hb h hol (.months 2)

/-- Art. 8a(6): comply-or-explain case record for an IFI output. -/
structure ComplyOrExplainCase where
  task : IFITask
  issuanceDate : Date
  complied : Bool
  explanationPublic : Bool
  explanationDate : Option Date
  deriving DecidableEq, Repr

/-- Art. 8a(6): Member States shall comply with assessments in the context of Art. 8a(5)(a) to (d)
    or publicly explain why not within two months from issuance. -/
def satisfiesArt8a_6 (hol : List Date) (c : ComplyOrExplainCase) : Bool :=
  if !triggersComplyOrExplain c.task || c.complied then true
  else
    c.explanationPublic &&
      match c.explanationDate with
      | none => false
      | some d => decide (d ≤ complyOrExplainDeadline hol c.issuanceDate)

theorem parliamentaryHearing_no_complyOrExplain (hol : List Date) (iss : Date)
    (complied expPub : Bool) (expDate : Option Date) :
    satisfiesArt8a_6 hol ⟨.parliamentaryHearings, iss, complied, expPub, expDate⟩ = true := by
  simp [satisfiesArt8a_6, triggersComplyOrExplain]

theorem comply_always_satisfies_art8a_6 (hol : List Date) (c : ComplyOrExplainCase)
    (h : c.complied = true) :
    satisfiesArt8a_6 hol c = true := by
  simp [satisfiesArt8a_6, h]

theorem nonCompliance_without_public_explanation_fails (hol : List Date) (c : ComplyOrExplainCase)
    (ht : triggersComplyOrExplain c.task = true)
    (hnc : c.complied = false)
    (hnp : c.explanationPublic = false) :
    satisfiesArt8a_6 hol c = false := by
  simp [satisfiesArt8a_6, ht, hnc, hnp]

theorem late_explanation_fails_art8a_6 (hol : List Date) (c : ComplyOrExplainCase) (d : Date)
    (ht : triggersComplyOrExplain c.task = true)
    (hnc : c.complied = false)
    (hed : c.explanationDate = some d)
    (hlate : complyOrExplainDeadline hol c.issuanceDate < d) :
    satisfiesArt8a_6 hol c = false := by
  have hnot : ¬(d ≤ complyOrExplainDeadline hol c.issuanceDate) := Nat.not_le.mpr hlate
  simp [satisfiesArt8a_6, ht, hnc, hed, hnot]

/-! ## Arts. 9, 10 and 11: Medium-term budgetary frameworks -/

/-- Art. 9(1): minimum fiscal planning horizon in years for national medium-term budgetary
    frameworks (3 years). -/
def minPlanningHorizonYears : Nat := 3

/-- Art. 9(1): checks whether a planning horizon meets the three-year minimum. -/
def horizonCompliant (years : Nat) : Bool :=
  decide (minPlanningHorizonYears ≤ years)

theorem horizonCompliant_mono {y₁ y₂ : Nat} (hle : y₁ ≤ y₂)
    (h : horizonCompliant y₁ = true) :
    horizonCompliant y₂ = true := by
  unfold horizonCompliant at h ⊢
  simp only [decide_eq_true_eq] at h ⊢
  omega

theorem twoYearHorizon_fails : horizonCompliant 2 = false := by decide

/-- Art. 9(1) and (2)(a) to (d): national medium-term budgetary framework requirements. -/
structure MediumTermFramework where
  planningHorizonYears : Nat
  /-- Art. 9(2)(a): transparent medium-term objectives consistent with fiscal rules and Reg 2024/1263. -/
  objectivesConsistentWithRulesAndReg2024_1263 : Bool
  /-- Art. 9(2)(b): unchanged-policy projections by major item (central govt and social security). -/
  unchangedPolicyProjectionsWithDetail : Bool
  /-- Art. 9(2)(c): medium-term policies (reforms and investment) showing adjustment path. -/
  mediumTermPoliciesWithReformsAndInvestment : Bool
  /-- Art. 9(2)(d): medium/long-term sustainability assessment incl. climate risks where possible. -/
  sustainabilityAssessmentWithClimateRisks : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2): compliance of a national medium-term budgetary framework. -/
def satisfiesArt9 (m : MediumTermFramework) : Bool :=
  horizonCompliant m.planningHorizonYears &&
    m.objectivesConsistentWithRulesAndReg2024_1263 &&
    m.unchangedPolicyProjectionsWithDetail &&
    m.mediumTermPoliciesWithReformsAndInvestment &&
    m.sustainabilityAssessmentWithClimateRisks

/-- Art. 10: annual budget legislation must be consistent with medium-term national budgetary
    objectives, or any departure must be duly explained. -/
structure AnnualBudgetMediumTermCheck where
  consistentWithMediumTermObjectives : Bool
  departureDulyExplained : Bool
  deriving DecidableEq, Repr

def satisfiesArt10 (c : AnnualBudgetMediumTermCheck) : Bool :=
  c.consistentWithMediumTermObjectives || c.departureDulyExplained

theorem unexplainedDeparture_fails_art10 :
    satisfiesArt10 ⟨false, false⟩ = false := by decide

/-- Art. 11: a newly appointed government may update its medium-term budgetary plan to reflect
    new policy priorities, provided it indicates differences from the previous plan. -/
structure NewGovernmentPlanUpdate where
  newGovernmentAppointed : Bool
  updatesPlan : Bool
  differencesFromPreviousIndicated : Bool
  deriving DecidableEq, Repr

def satisfiesArt11 (u : NewGovernmentPlanUpdate) : Bool :=
  !u.updatesPlan || (u.newGovernmentAppointed && u.differencesFromPreviousIndicated)

theorem noUpdate_always_satisfies_art11 (b1 b2 : Bool) :
    satisfiesArt11 ⟨b1, false, b2⟩ = true := by
  simp [satisfiesArt11]

theorem updateWithoutDifferences_fails_art11 (b : Bool) :
    satisfiesArt11 ⟨b, true, false⟩ = false := by
  simp [satisfiesArt11]

/-! ## Arts. 12, 13 and 14: Transparency of general government finances -/

/-- Art. 12: consistency and comprehensive sub-sector coverage across Chapters II, III and IV. -/
structure SubSectorConsistency where
  consistentAndComprehensiveAcrossChII_III_IV : Bool
  consistentAccountingRulesAndProcedures : Bool
  underlyingDataCollectionAndProcessingIntegrity : Bool
  deriving DecidableEq, Repr

def satisfiesArt12 (c : SubSectorConsistency) : Bool :=
  c.consistentAndComprehensiveAcrossChII_III_IV &&
    c.consistentAccountingRulesAndProcedures &&
    c.underlyingDataCollectionAndProcessingIntegrity

/-- Art. 13(1) and (2): sub-sector coordination mechanisms and clear allocation of budgetary
    responsibilities. -/
structure SubSectorCoordination where
  coordinationMechanismsAcrossSubSectors : Bool
  clearBudgetaryResponsibilities : Bool
  deriving DecidableEq, Repr

def satisfiesArt13 (c : SubSectorCoordination) : Bool :=
  c.coordinationMechanismsAcrossSubSectors && c.clearBudgetaryResponsibilities

/-- Art. 14(1) to (3): transparency disclosures across all general government sub-sectors. -/
structure FiscalTransparencyDisclosures where
  /-- Art. 14(1): extra-budgetary bodies/funds and their combined impact on balance and debt. -/
  extraBudgetaryBodiesAndCombinedImpactPublished : Bool
  /-- Art. 14(2): detailed information on the impact of tax expenditure on revenues. -/
  taxExpenditureImpactPublished : Bool
  /-- Art. 14(3): contingent liabilities (guarantees, NPLs, public corporations) published. -/
  contingentLiabilitiesPublished : Bool
  /-- Art. 14(3): disaster and climate-related contingent liabilities and shock costs published
      to the extent possible. -/
  disasterClimateLiabilitiesWherePossible : Bool
  /-- Art. 14(3): general government equity participations of economically significant amounts. -/
  significantCorporateParticipationsPublished : Bool
  deriving DecidableEq, Repr

def satisfiesArt14 (t : FiscalTransparencyDisclosures) : Bool :=
  t.extraBudgetaryBodiesAndCombinedImpactPublished &&
    t.taxExpenditureImpactPublished &&
    t.contingentLiabilitiesPublished &&
    t.disasterClimateLiabilitiesWherePossible &&
    t.significantCorporateParticipationsPublished

/-! ## Arts. 15, 16, 17 and 18: Transposition, reporting, review and entry into force -/

/-- Art. 15(3): deadline for the Commission's interim progress report on Directive 2011/85/EU
    (14 December 2012). -/
def originalInterimReportDeadline : Date := ⟨2012, 12, 14⟩

/-- Art. 15(1): transposition deadline for original Directive 2011/85/EU (31 December 2013). -/
def originalTranspositionDeadline : Date := ⟨2013, 12, 31⟩

/-- Art. 2(5) of amending Directive (EU) 2024/1265: deadline for the Commission's interim
    progress report on the 2024 amendments (30 June 2025). -/
def amend2024InterimReportDeadline : Date := ⟨2025, 6, 30⟩

/-- Art. 2(1) of amending Directive (EU) 2024/1265: transposition deadline for the 2024
    amendments (31 December 2025). -/
def amend2024TranspositionDeadline : Date := ⟨2025, 12, 31⟩

/-- Art. 15 (and Directive 2024/1265 Art. 2): transposition and interim-report deadlines are in
    strict chronological order. -/
theorem transposition_timeline_ordered :
    originalInterimReportDeadline < originalTranspositionDeadline ∧
      originalTranspositionDeadline < amend2024InterimReportDeadline ∧
      amend2024InterimReportDeadline < amend2024TranspositionDeadline := by
  decide

/-- Art. 15(1), (2), (4): transposition reference and communication duties. -/
structure TranspositionCompliance where
  measuresInForceByDeadline : Bool
  officialReferenceIncluded : Bool
  mainProvisionsCommunicatedToCommission : Bool
  deriving DecidableEq, Repr

def satisfiesArt15 (t : TranspositionCompliance) : Bool :=
  t.measuresInForceByDeadline && t.officialReferenceIncluded &&
    t.mainProvisionsCommunicatedToCommission

/-- Art. 16(1) (replaced by Directive 2024/1265): date of the `k`-th five-yearly Commission
    state-of-play report on general government public accounting (IPSAS) and IFI capacity and
    tasks (31 December 2025 and every five years thereafter). -/
def stateOfPlayReportDate (k : Nat) : Date :=
  ⟨2025 + 5 * k, 12, 31⟩

theorem stateOfPlayReportDate_valid (k : Nat) : (stateOfPlayReportDate k).Valid := by
  have hd : daysInMonth (2025 + 5 * k) 12 = 31 := by simp [daysInMonth]
  simp only [stateOfPlayReportDate, Date.Valid, hd]
  omega

theorem stateOfPlayReportDate_strictMono {a b : Nat} (h : a < b) :
    stateOfPlayReportDate a < stateOfPlayReportDate b := by
  apply Date.toDays_lt_of_key_lt (stateOfPlayReportDate_valid a) (stateOfPlayReportDate_valid b)
  simp only [stateOfPlayReportDate, Date.key]
  omega

/-- Art. 16(2) (replaced by Directive 2024/1265): date of the `k`-th five-yearly Commission
    effectiveness review of the Directive (31 December 2030 and every five years thereafter). -/
def effectivenessReviewDate (k : Nat) : Date :=
  ⟨2030 + 5 * k, 12, 31⟩

theorem effectivenessReviewDate_valid (k : Nat) : (effectivenessReviewDate k).Valid := by
  have hd : daysInMonth (2030 + 5 * k) 12 = 31 := by simp [daysInMonth]
  simp only [effectivenessReviewDate, Date.Valid, hd]
  omega

theorem effectivenessReviewDate_strictMono {a b : Nat} (h : a < b) :
    effectivenessReviewDate a < effectivenessReviewDate b := by
  apply Date.toDays_lt_of_key_lt (effectivenessReviewDate_valid a)
    (effectivenessReviewDate_valid b)
  simp only [effectivenessReviewDate, Date.key]
  omega

/-- Art. 16(1) and (2): each effectiveness review shares the exact five-year cadence date of the
    subsequent state-of-play report. -/
theorem effectivenessReview_aligns_with_stateOfPlay (k : Nat) :
    effectivenessReviewDate k = stateOfPlayReportDate (k + 1) := by
  simp only [effectivenessReviewDate, stateOfPlayReportDate]
  have heq : 2030 + 5 * k = 2025 + 5 * (k + 1) := by omega
  rw [heq]

/-- Art. 17: Official Journal publication date of Directive 2011/85/EU (23 November 2011). -/
def publishedDate : Date := ⟨2011, 11, 23⟩

/-- Art. 17: entry into force on the twentieth day following OJ publication. -/
def entryIntoForceDate : Date :=
  entryIntoForce publishedDate none

/-- Art. 17: Directive 2011/85/EU entered into force on 13 December 2011. -/
theorem entryIntoForce_eq : entryIntoForceDate = ⟨2011, 12, 13⟩ := by decide

/-- Art. 3 of amending Directive (EU) 2024/1265: publication date in the Official Journal
    (30 April 2024). -/
def amend2024PublishedDate : Date := ⟨2024, 4, 30⟩

/-- Art. 3 of amending Directive (EU) 2024/1265: entry into force on the day of publication. -/
def amend2024EntryIntoForceDate : Date :=
  entryIntoForce amend2024PublishedDate (some .dayOfPublication)

theorem amend2024_entryIntoForce_eq :
    amend2024EntryIntoForceDate = ⟨2024, 4, 30⟩ := by decide

theorem amendment_after_original :
    entryIntoForceDate < amend2024EntryIntoForceDate := by decide

/-- Art. 18: the Directive is addressed to the Member States. -/
def addressedToMemberStates : Bool := true

end EuLaw.Economy.BudgetaryFrameworks
