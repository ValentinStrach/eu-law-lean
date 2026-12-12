import EuLawLean.Time.Calendar
import EuLawLean.Climate.FreeAllocation

/-!
# Activity and climate-neutrality reports and changes to conditional allocation

Commission Implementing Regulation (EU) 2019/1842, EU ETS
https://eur-lex.europa.eu/eli/reg_impl/2019/1842/oj/eng
Consolidation 02019R1842-20260101, checked on 12 December 2026.
https://eur-lex.europa.eu/eli/reg_impl/2019/1842/2026-01-01/eng
Amendment (EU) 2025/772, Art. 3, for allocations from 1 January 2026.
https://eur-lex.europa.eu/eli/reg_impl/2025/772/oj/eng
See also Delegated Regulation (EU) 2019/331, Arts. 22a, 22b and 23(4)
https://eur-lex.europa.eu/eli/reg_del/2019/331/2024-01-01/eng

Scope is the 2021 to 2030 trading period, applying the revised decision rules to the
2026 to 2030 allocation period only. No reconstruction of past reporting regimes.
Dates are valid Gregorian dates. The limit below is the nominal statutory date before
any applicable calendar adjustment. Comparisons use the effective deadline supplied.
Professional findings, plans, verification opinions and authority decisions are inputs.
-/

namespace EuLaw.Climate.ActivityReports

open EuLaw.Time

/-- Art. 7. Twentieth day after publication (OJ L 282 of 4 November 2019, p. 20). -/
def entryIntoForce : Date := (Date.mk 2019 11 4).addDays 20

/-- Art. 1. Free allocation under Art. 10a of Directive 2003/87/EC, 2021 to 2030. -/
def inScope (year : Nat) (freeUnder10a : Bool) : Bool :=
  freeUnder10a && 2021 ≤ year && year ≤ 2030

/-- Art. 3(1). Years for which data are due from each sub-installation. The first
report of each allocation period includes both preceding calendar years. -/
def dataYears (year : Nat) (freeUnder10a : Bool) : List Nat :=
  if !inScope year freeUnder10a then []
  else if year = 2021 ∨ year = 2026 then [year - 2, year - 1] else [year - 1]

/-- Art. 3(1), last sentence. Optional filing year for a new entrant's reports
under Art. 5(2) of Regulation 2019/331. -/
def newEntrantYear (firstDay : Date) : Nat := firstDay.year + 1

/-- Art. 3(3), Art. 3b(2) and Art. 3d(2). The authority can shorten this
time limit. The earlier limit, if any, is for the filing concerned. -/
def nominalLimit (year : Nat) (localLimit : Option Date) : Date :=
  let march := Date.mk year 3 31
  match localLimit with
  | none => march
  | some d => if d.toDays < march.toDays then d else march

/-- Art. 3(3) and Art. 3b(2). The nominal limit can never be postponed by
specifying a later local date. -/
theorem no_extension (year : Nat) (localLimit : Option Date) :
    (nominalLimit year localLimit).toDays ≤ (Date.mk year 3 31).toDays := by
  cases localLimit with
  | none => exact Nat.le_refl _
  | some d =>
    unfold nominalLimit
    dsimp
    split <;> omega

/-- Art. 3(2). Information blocks, including the optional additional Annex IV
requirements actually imposed on the operator. -/
structure ActivityData where
  allSubInstallations : Bool
  annexIVSection1Except13c : Bool
  annexIVSections23to27 : Bool
  belongsToGroup : Bool
  groupStructure : Bool
  cessationStatus : Bool
  requestedExtrasProvided : Bool

/-- Art. 3(2). Information required for each report, independent of its opinion. -/
def ActivityData.complete (r : ActivityData) : Bool :=
  r.allSubInstallations && r.annexIVSection1Except13c && r.annexIVSections23to27 &&
  (!r.belongsToGroup || r.groupStructure) && r.cessationStatus && r.requestedExtrasProvided

/-- Art. 3(3). Distinguish no verified submission from the negative or qualified
outcomes of Art. 27(1)(b), (c) and (d) of Regulation 2018/2067. -/
inductive Opinion where
  | noVerifiedReport | satisfactory | adverseB | adverseC | adverseD
  deriving DecidableEq, Repr

/-- Art. 3(3). Effect on issuance under this paragraph alone. -/
inductive Suspension where
  | required | permitted | ended
  deriving DecidableEq, Repr

/-- Art. 3(3). At assessment, suspension is mandatory for a missing verified filing
or any of the three adverse opinions. Either statutory resolution ends the hold. -/
def suspension (report : Opinion) (noChangeEstablished commissionDecision : Bool) :
    Suspension :=
  if noChangeEstablished || commissionDecision then .ended
  else if report = .satisfactory then .permitted else .required

/-- Art. 3(3)(a)-(b). With neither resolution, discretionary suspension is
available only with a satisfactory verification opinion. -/
theorem pending_requires_hold (r : Opinion) (h : r ≠ .satisfactory) :
    suspension r false false = .required := by simp [suspension, h]

/-- Art. 3(3). Excess allowances to be recovered under Art. 48(4) of Regulation
2019/1122. A shortfall does not give rise to a negative recovery. -/
def recoverExcess (issued due : Nat) : Nat := issued - due

/-- Art. 3(4). Modalities of conservative estimation. An uncorrected non-material
misstatement still requires assessment and communication even if no estimate is possible. -/
inductive Estimate where
  | required | permitted | unavailable | noGround
  deriving DecidableEq, Repr

/-- Art. 3(4)(b)-(c) and final subparagraph. Mandatory estimation where possible
for reported uncorrected non-material misstatements takes precedence. -/
def estimate (possible uncorrected nonCompliantValue unverified : Bool) : Estimate :=
  if !possible then .unavailable
  else if uncorrected then .required
  else if nonCompliantValue || unverified then .permitted else .noGround

/-- Art. 6b. Select Art. 3(2) data of all Art. 3(1), (3) filings as soon as assessed,
without a further test for an allocation change. No invented length for undue delay. -/
def forward {α : Type} (reports : List α) (assessed : α → Bool)
    (information : α → ActivityData) : List ActivityData :=
  (reports.filter assessed).map information

/-- Art. 6b. Every assessed report in the filing set contributes information. -/
theorem all_assessed {α : Type} {reports : List α} {r : α} {assessed : α → Bool}
    (filed : r ∈ reports) (done : assessed r = true) (info : α → ActivityData) :
    info r ∈ forward reports assessed info := by
  exact List.mem_map.mpr ⟨r, List.mem_filter.mpr ⟨filed, done⟩, rfl⟩

/-- Art. 3a(1). The verifier confirms either completion of every outstanding
recommendation or both completion and equivalent in-installation reductions from
alternative measures implemented during or after the baseline. -/
def energyEvidence (recommendationsConfirmed alternativesInTime completionConfirmed
    equivalentCutsConfirmed : Bool) : Bool :=
  recommendationsConfirmed ||
    (alternativesInTime && completionConfirmed && equivalentCutsConfirmed)

/-- Art. 3a(2). After an Art. 22a reduction, recovery of that reduction runs from
the verified request year, subject to the authority finding and Commission decision.
A separate Art. 22b reduction is outside this test. -/
def energyRecovery (requestYear year : Nat) (verifiedRequest evidence authorityAgrees
    commissionDecision : Bool) : Bool :=
  verifiedRequest && evidence && authorityAgrees && commissionDecision &&
    2026 ≤ requestYear && requestYear ≤ year && year ≤ 2030

/-- Art. 3a(2). Recovery cannot be backdated before the request. -/
theorem energy_not_retroactive {r y : Nat} (h : y < r) (v e a c : Bool) :
    energyRecovery r y v e a c = false := by
  simp [energyRecovery, Nat.not_le.mpr h]

/-- Art. 3b(1)-(2). For operators with a submitted plan, give the last year
of the reporting period. The first report covers the period through 2025,
subsequent reports cover the preceding five years. -/
def climatePeriodEnd (year : Nat) (submittedPlan : Bool) : Option Nat :=
  if submittedPlan && 2026 ≤ year && (year - 2026) % 5 == 0 then some (year - 1) else none

/-- Art. 3b(1)-(5), Annex II. The three information groups in section 1 and
the two in section 2 include all applicable fields. Filing is with the competent
authority. The national format, when mandated, replaces the Commission format. -/
structure ClimateReport where
  installationAndOperator : Bool
  verifierAndAccreditation : Bool
  planVersionsChangesAndPeriod : Bool
  periodEndYear : Nat
  allMilestonesReported : Bool
  applicableTargetsReported : Bool
  nationalFormatRequired : Bool
  nationalFormat : Bool
  commissionFormat : Bool
  filed : Date
  verificationAttached : Bool
  satisfactory : Bool
  milestonesAndTargetsConfirmed : Bool
  deriving Repr

/-- Art. 3b(1), (3)-(5). Report content and applicable format. -/
def ClimateReport.complete (r : ClimateReport) : Bool :=
  r.installationAndOperator && r.verifierAndAccreditation && r.planVersionsChangesAndPeriod &&
    r.allMilestonesReported && r.applicableTargetsReported &&
    (if r.nationalFormatRequired then r.nationalFormat else r.commissionFormat)

/-- Art. 3c(2)(a)-(c) and Art. 3d(4)(a)-(c). The report and verification must
arrive together on time. For the 2026 to 2030 award this tests the report
through 2025, due in 2026. A report through 2030 cannot replace it. Subsequent
verification for retaining a district heating supplement is separate (Art. 3d(7)). -/
def ClimateReport.confirmed (r : ClimateReport) (deadline : Date) : Bool :=
  r.periodEndYear == 2025 && deadline.year == 2026 && r.filed.year == 2026 &&
    r.filed.toDays ≤ deadline.toDays && r.verificationAttached && r.satisfactory &&
    r.milestonesAndTargetsConfirmed && r.complete

/-- Art. 3c(1)-(2). After reduction under Art. 22b(1), the timely plan and
authority approval in points (a) and (c) remain necessary alongside point (b).
Restoration covers every year of the allocation period. -/
def planRecovery (year : Nat) (timelyPlan approvedPlan : Bool)
    (report : ClimateReport) (deadline : Date) : Bool :=
  2026 ≤ year && year ≤ 2030 && timelyPlan && approvedPlan && report.confirmed deadline

/-- Art. 3c(2)(a). A report for a later period cannot establish a timely
verification of the period ending in 2025. -/
theorem later_report_excluded {r : ClimateReport} (h : r.periodEndYear ≠ 2025)
    (deadline : Date) : r.confirmed deadline = false := by
  simp [ClimateReport.confirmed, h]

/-- Art. 3a(2) and Art. 3c(1), with Art. 22c of Regulation 2019/331. For a given
year remove only grounds successfully remedied for that year. The single remaining
factor is in per mille. The recovery decisions do not create two separate credits. -/
def restoredFactor (auditCut planCut auditRestored planRestored : Bool) : Nat :=
  FreeAllocation.Conditionality.factor ⟨auditCut && !auditRestored, planCut && !planRestored⟩

/-- Art. 3a(2) and Art. 3c(1). Resolving only one of two applicable grounds
leaves the 20% reduction in place. -/
theorem one_ground_left (a p : Bool) (different : a ≠ p) :
    restoredFactor true true a p = 800 := by
  cases a <;> cases p <;> first | contradiction | rfl

/-- Art. 3d(1)-(3). Filing of the commitment and evidence of significant
pre-2030 cuts for the district heating supplement. The verified companion
report changes after 2026. Use the applicable deadline for this filing. -/
def investmentFiling (year : Nat) (filed deadline : Date)
    (commitment reductions verifiedClimate verifiedActivity : Bool) : Bool :=
  2026 ≤ year && year ≤ 2030 && filed.toDays ≤ deadline.toDays &&
    commitment && reductions && (if year = 2026 then verifiedClimate else verifiedActivity)

/-- Art. 3d(3)-(6). Years paid in a given year under a positive authority decision
on the Art. 22b(3) conditions, including Art. 3d(4) evidence. The decision year
includes arrears as well as that year's ordinary supplement. Later years are
annual. A finding of improper verification stops disbursement. -/
def supplementYears (decision payment : Nat) (approved improperVerification : Bool) :
    List Nat :=
  if approved && !improperVerification && 2026 ≤ decision && decision ≤ payment && payment ≤ 2030
  then if payment = decision then List.range' 2026 (decision + 1 - 2026) else [payment]
  else []

/-- Art. 3d(5), Art. 22b(3) of Regulation 2019/331. The additional 30% is
calculated on the Art. 16(2) amount before the exposure factor in Art. 16(3).
Use exact quantities before any rounding of the resulting allocation. -/
def supplement (years : List Nat) (beforeExposure : Nat → Rat) : Rat :=
  (years.map beforeExposure).sum * 30 / 100

/-- Art. 3d(7)-(8). Distinguish the duty to return without delay from a failure
to return that triggers a registry request and notification to the Commission. -/
inductive ReturnAction where
  | none | returnNow | stopAndNotify
  deriving DecidableEq, Repr

/-- Art. 3d(7)-(8). Either failed condition suffices. A request to stop all
distribution lasts until the additional allocation has been returned. -/
def districtReturn (targetsNotConfirmed investmentFailed returned failedToReturn : Bool) :
    ReturnAction :=
  if returned || !(targetsNotConfirmed || investmentFailed) then .none
  else if failedToReturn then .stopAndNotify else .returnNow

/-- Art. 3d(8). Returning the additional amount lifts this particular block. -/
theorem returned_ends_hold (targets investment failure : Bool) :
    districtReturn targets investment true failure = .none := by
  simp [districtReturn]

end EuLaw.Climate.ActivityReports
