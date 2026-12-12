import EuLawLean.Banking.Funding

/-!
# Spreading the Single Resolution Fund's ex ante contributions

Commission Delegated Regulation (EU) 2017/747, Arts. 1 to 5 and Annex:
<https://eur-lex.europa.eu/eli/reg_del/2017/747/oj>. Parent act: Regulation (EU) No 806/2014,
Arts. 67(4), 69(1)-(5) and 70(2), <https://eur-lex.europa.eu/eli/reg/2014/806/2026-06-11/eng>.
Both texts checked against CELLAR on 12 December 2026.

All monetary inputs are aggregate euro cents. Institutional assessments, the selection and
weighing of additional indicators, whether spreading is as even as possible, and expected
amounts under the Board's projections are findings. Equal treatment concerns the timing
decision, not the euro assessment of each bank. This module does not allocate individual
risk-based contributions. The ex ante routes use the law before the changes applicable on
11 May 2028 under Regulation 2026/808. The Act's ex post deferral route is separate.
-/

namespace EuLaw.Banking.FundSpreading

open EuLaw.Time
open EuLaw.Banking.Funding (annualCap srfTarget srfTargetReached)

/-- Arts. 1(1)-(3), 2(1) and 806/2014 Art. 69(1),(3). Eight years from 1 January 2016
(or the alternative Art. 99(6) date), plus any extension already granted, at most four years. -/
structure InitialPeriod where
  start : Date := ⟨2016, 1, 1⟩
  extendedYears : Nat := 0
  deriving Repr

/-- Arts. 2-5: select only periods governed by the reviewed ex ante provisions. -/
inductive Phase where
  | initial | afterInitial | outsideReviewedPeriod
  deriving DecidableEq, Repr

/-- Arts. 2(1), 4(2) and 9; 806/2014 Art. 69(1). The ordinary initial period ends on
31 December 2023. The first date after it is computed from its actual start and extensions. -/
def InitialPeriod.phaseOn (p : InitialPeriod) (day : Date) : Phase :=
  if p.extendedYears > 4 || day < p.start || day < (⟨2017, 5, 19⟩ : Date) ||
      (⟨2028, 5, 11⟩ : Date) ≤ day then .outsideReviewedPeriod
  else if day < p.start.addMonths (12 * (8 + p.extendedYears)) then .initial else .afterInitial

/-- Art. 3(1), Annex. These are the required evidence categories from the named dashboards.
For the EBA categories the Annex gives examples, not mandatory individual ratios. -/
inductive Indicator where
  | commissionGDPGrowthForecast | commissionEconomicSentiment | ecbEuroAreaGDPGrowth
  | commissionPrivateCreditFlowToGDP | commissionChangeInFinancialSectorLiabilities
  | esrbCompositeSystemicStress | esrbSimultaneousDefaultProbability
  | esrbHousePurchaseCreditStandards | esrbNonFinancialCorporateCreditStandards
  | ebaLargeGroupProfitability | ebaLargeGroupSolvency
  deriving DecidableEq, Repr

/-- Art. 3(1), Annex. The Commission macroeconomic indicators include its sentiment index;
the ECB series is its euro-area GDP growth projection. The ESRB default series concerns
two or more large complex banking groups. EBA profitability may use return on equity
or net interest income to operating income; solvency may use Tier 1 capital to tangible
assets or impaired and past-due loans to total loans. -/
def requiredIndicators : List Indicator :=
  [.commissionGDPGrowthForecast, .commissionEconomicSentiment, .ecbEuroAreaGDPGrowth,
   .commissionPrivateCreditFlowToGDP, .commissionChangeInFinancialSectorLiabilities,
   .esrbCompositeSystemicStress, .esrbSimultaneousDefaultProbability,
   .esrbHousePurchaseCreditStandards, .esrbNonFinancialCorporateCreditStandards,
   .ebaLargeGroupProfitability, .ebaLargeGroupSolvency]

/-- Art. 3(1)-(2). Each observation records an indicator actually considered and whether
it was determined for all participating Member States jointly. Extra indicators are permitted.
Merely consulting each country's separate series does not meet the collective requirement. -/
structure Observation where
  indicator : Indicator
  allParticipatingStatesJointly : Bool
  deriving Repr

/-- Art. 3(1)-(2), also referred to by Arts. 4(1)(b) and 5. All required categories must be
considered collectively. The official text prescribes no numerical trigger or relative weights. -/
def hasAnnexAssessment (observations : List Observation) : Bool :=
  requiredIndicators.all fun i => observations.any fun o =>
    o.indicator == i && o.allParticipatingStatesJointly

/-- Art. 3(4); 806/2014 Art. 69(1). Available means and all participating institutions'
covered deposits at the same projected date. The statutory target is at least 1%. -/
structure FundLevel where
  availableCents : Nat
  coveredDepositsCents : Nat
  deriving Repr

/-- Art. 3(4); 806/2014 Art. 69(1). The aggregate target is evaluated at the projected
deposit level, not necessarily today's deposit base. -/
def FundLevel.atTarget (f : FundLevel) : Bool :=
  srfTargetReached f.availableCents f.coveredDepositsCents

/-- Art. 3(4). The SRB must verify on conservative projections that the final target is
reachable by the end of the actual initial period under the proposed contribution. -/
structure EndProjection where
  levelAtEnd : FundLevel
  conservative : Bool
  verifiedByBoard : Bool
  deriving Repr

/-- Art. 3(4). The evidence must support reachability by the end of the period. -/
def EndProjection.supportsLowerContribution (p : EndProjection) : Bool :=
  p.conservative && p.verifiedByBoard && p.levelAtEnd.atTarget

/-- Art. 3(3)-(4); 806/2014 Arts. 69(1)-(2), 70(2). The applicable forecast final target
and statutory average are supplied by the assessment. Represent the average as a total
over a positive number of years; rounding it down could change the lower-than-average test.
The final target is the monetary target used for the annual 12.5% cap, not current balances. -/
structure InitialProposal where
  annualCents : Nat
  forecastFinalTargetCents : Nat
  benchmarkTotalCents : Nat
  benchmarkYears : Nat
  asEvenAsPossibleGivenCycle : Bool
  equalTimingForAll : Bool
  projection : Option EndProjection := none
  deriving Repr

/-- Art. 3, 806/2014 Arts. 69(2), 70(2). A low year is possible only with a verified
conservative projection. The initial-period 12.5% aggregate cap uses the forecast final
target, also in General Court T-395/22, paras. 98-108 and 114. -/
def initialSpreadingPasses (period : InitialPeriod) (day : Date) (observations : List Observation)
    (p : InitialProposal) : Bool :=
  period.phaseOn day == .initial && hasAnnexAssessment observations &&
  p.equalTimingForAll && p.asEvenAsPossibleGivenCycle && decide (0 < p.benchmarkYears) &&
  decide (p.annualCents ≤ annualCap p.forecastFinalTargetCents) &&
  (decide (p.benchmarkTotalCents ≤ p.annualCents * p.benchmarkYears) ||
    p.projection.any EndProjection.supportsLowerContribution)

/-- Art. 4(1)(a), in cents. The minimum term for a fixed shortfall at at most twice the
initial-period mean. Double before dividing to preserve fractional cents in the mean.
An uncovered shortfall at zero capacity has no finite term. This is a statutory input to
deliberation, not an instruction to select that many years or a fresh Art. 70(2) annual cap. -/
def minimumYearsAtDoubleAverage (shortfall totalInitialContributions numberOfYears : Nat) :
    Option Nat :=
  if numberOfYears == 0 then none
  else if shortfall == 0 then some 0
  else
    let annual := 2 * totalInitialContributions / numberOfYears
    if annual == 0 then none else some ((shortfall + annual - 1) / annual)

/-- Art. 4 and 806/2014 Art. 69(3). More than 0.5% of all covered deposits in cumulative
Fund disbursements. Exactly 0.5% does not trigger an extension. -/
def excessDisbursements (disbursedCents coveredDepositsCents : Nat) : Bool :=
  decide (coveredDepositsCents < 200 * disbursedCents)

/-- Art. 4(1)(a)-(c). The Board must consider the actual minimum-years calculation,
cyclical evidence and all expected additional Fund disbursements in the next four years
after consulting the ESRB. Some zero means that the forecast is zero; none is absent evidence. -/
structure ExtensionEvidence where
  level : FundLevel
  cumulativeDisbursementsCents : Nat
  initialContributionsCents : Nat
  observations : List Observation
  minimumYearsConsidered : Option (Option Nat)
  nextFourYearsDisbursementsAfterESRBConsultation : Option Nat
  deriving Repr

/-- Art. 4(1)-(2); 806/2014 Art. 69(3). When the statutory trigger and criteria are met,
the Board shall extend. This checks a positive proposed duration including previous extensions;
none of the individual factors determines the number of years by itself. The planning
shortfall is at the identified deposit base; forecast subsequent disbursements are a separate
required consideration. -/
def extensionPasses (period : InitialPeriod) (day : Date) (e : ExtensionEvidence)
    (additionalYears : Nat) : Bool :=
  let shortfall := srfTarget e.level.coveredDepositsCents - e.level.availableCents
  let minimum := minimumYearsAtDoubleAverage shortfall e.initialContributionsCents (8 + period.extendedYears)
  period.phaseOn day == .initial && excessDisbursements e.cumulativeDisbursementsCents e.level.coveredDepositsCents &&
  hasAnnexAssessment e.observations && e.minimumYearsConsidered == some minimum &&
  e.nextFourYearsDisbursementsAfterESRBConsultation.isSome &&
  decide (0 < additionalYears ∧ period.extendedYears + additionalYears ≤ 4)

/-- Art. 5 and 806/2014 Art. 69(4). A target shortfall ordinarily requires regular contributions.
The six-year obligation uses a strict two-thirds threshold after the target was first reached. -/
inductive RebuildingDuty where
  | targetReached | raiseUntilTarget | restoreWithin (remainingYears : Nat)
  deriving DecidableEq, Repr

/-- Art. 5 and 806/2014 Art. 69(4). An open episode records a qualifying reduction
after first reaching the target, with no intervening restoration. Elapsed full contribution
years are measured from that reduction. -/
inductive TargetHistory where
  | neverReached
  | previouslyReached (subsequentReduction : Bool)
  | openEpisode (elapsedYears : Nat)
  deriving DecidableEq, Repr

/-- Art. 5 and 806/2014 Art. 69(4). Do not restart the six-year clock each year, including
if means recover above two thirds but remain below the target. For a new episode both the
previous attainment and the subsequent reduction are findings. Compare against two thirds
of the exact 1% target before rounding. The amount to raise may still require whole cents. -/
def rebuildingDuty (level : FundLevel) (history : TargetHistory) : RebuildingDuty :=
  if level.atTarget then .targetReached
  else match history with
    | .openEpisode elapsed => .restoreWithin (6 - elapsed)
    | .previouslyReached true =>
      if 300 * level.availableCents < 2 * level.coveredDepositsCents then .restoreWithin 6
      else .raiseUntilTarget
    | .neverReached | .previouslyReached false => .raiseUntilTarget

/-- Art. 5 and 806/2014 Art. 69(4). Forecast Fund levels at the annual checkpoints in
the order in which they fall due. Supply the actual remaining time in the episode in whole
contribution years. A plan for a six-year episode must show target restoration within that
remaining time. It need not wait for the last permitted year. This checks the rebuilding plan
and cyclical assessment only. Recital 6 expressly envisages contributions above 12.5% for
post-initial rebuilding; the initial-period cap check is not reused as a veto on the plan. -/
def rebuildingPlanPasses (period : InitialPeriod) (day : Date) (observations : List Observation)
    (level : FundLevel) (history : TargetHistory) (regularContributionsPlanned : Bool)
    (annualProjections : List FundLevel) : Bool :=
  period.phaseOn day == .afterInitial &&
  match rebuildingDuty level history with
  | .targetReached => true
  | .raiseUntilTarget => hasAnnexAssessment observations && regularContributionsPlanned
  | .restoreWithin years => hasAnnexAssessment observations && regularContributionsPlanned &&
      (annualProjections.take years).any FundLevel.atTarget

/-- Art. 4(2). A proposal passing the extension criteria never extends the original initial
period by more than four years cumulatively. -/
theorem extension_total_at_most_four (period : InitialPeriod) (day : Date)
    (e : ExtensionEvidence) (n : Nat) (h : extensionPasses period day e n = true) :
    period.extendedYears + n ≤ 4 := by
  simp only [extensionPasses, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2.2

/-- Art. 3(4). A below-average annual amount cannot pass without the verified conservative
projection even when the annual cap and all the qualitative requirements are met. -/
theorem lower_year_needs_projection (period : InitialPeriod) (day : Date)
    (obs : List Observation) (p : InitialProposal)
    (below : p.annualCents * p.benchmarkYears < p.benchmarkTotalCents)
    (ok : initialSpreadingPasses period day obs p = true) :
    p.projection.any EndProjection.supportsLowerContribution = true := by
  simp only [initialSpreadingPasses, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at ok
  exact ok.2.resolve_left (Nat.not_le.mpr below)

end EuLaw.Banking.FundSpreading
