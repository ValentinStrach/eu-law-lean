import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 1941/81: integrated development programme for Belgium's less-favoured areas

Source: Council Regulation (EEC) No 1941/81 of 30 June 1981 on an integrated development
programme for the less-favoured areas of Belgium, OJ L 197, 20.7.1981, p. 13, consolidated
version of 1 January 1986 (`01981R1941-19860101`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01981R1941-19860101>) on 17 December 2026.

## Legal status on 17 December 2026

* A common measure under Regulation 729/70, limited to five years from the notification of the
  Commission's opinion (Art. 10(1)); the consolidated text used here is the one in force on
  1 January 1986.

## Provisions modelled

* Art. 9: projects which may benefit under other common measures are outside this one,
  both directions proved.
* Art. 10(1), (2): the five-year duration from notification, computed on a date, and the
  fourth-year progress report with the extension decision before the end of the period, proved
  ordered.
* Art. 10(3): the estimated cost to the Fund, five million ECU.
* Art. 11(2): the grant at most 35 % of the actual cost, compared by cross-multiplication in one
  common unit (basis points times the cost), with exactly 35 % accepted, 35.01 % refused and
  monotonicity in the project cost proved.
* Art. 14: entry into force on the third day following publication, a Regulation 1182/71
  period, proved to end on 23 July 1981 for the OJ of 20 July 1981.

## Assumptions and readings

* The 35 % cap is compared exactly: `grant * 10000 ≤ 3500 * cost`, no division, so no rounding
  hides a wrong threshold. The grant and the cost are in the same unit (cents).
* "The third day following publication" is a period of three days under Regulation 1182/71.
* Arts. 1 to 8, 11(1), 12 and 13 (framework, programme content, projects, applications, payment,
  recovery and committee procedure) are in the last section. The 45-vote majority of Art. 13(2)
  is the figure of the original text; later accessions changed the weighting of Art. 148(2).
-/

namespace EuLaw.Regional.BelgiumDevelopmentProgramme

open EuLaw.Time

/-! ## Art. 9: cumulation with other common measures -/

/-- Art. 9: a project already eligible under another common measure is outside this one. -/
def inScope (alreadyAidedElsewhere : Bool) : Bool :=
  !alreadyAidedElsewhere

theorem already_aided_out : inScope true = false := rfl

theorem new_project_in : inScope false = true := rfl

/-! ## Art. 10: duration and estimate -/

/-- Art. 10(1): the duration is limited to five years from the notification of the opinion. -/
def durationYears : Nat := 5

/-- Art. 10(1): the end of the common measure, five years after notification. -/
def measureEnd (notified : Date) : Date :=
  notified.addMonths (12 * durationYears)

/-- A notification on 1 January 2026 ends the measure on 1 January 2031. -/
theorem measureEnd_example : measureEnd ⟨2026, 1, 1⟩ = ⟨2031, 1, 1⟩ := by decide

/-- Art. 10(2): the progress report comes in the fourth year. -/
def progressReportYear : Nat := 4

/-- The extension decision comes before the end of the five-year period. -/
theorem report_within_duration : progressReportYear < durationYears := by decide

/-- Art. 10(3): the estimated cost to the Fund, five million ECU. -/
def estimatedCost : Nat := 5000000

/-! ## Art. 11(2): the 35 % grant cap -/

/-- Art. 11(2): the maximum grant, 35 % in basis points. -/
def maxGrantBp : Nat := 3500

/-- Art. 11(2): the grant is at most 35 % of the actual cost, cross-multiplied so that no
    division rounds the comparison. -/
def grantWithinCap (actualCost grant : Nat) : Bool :=
  decide (grant * 10000 ≤ maxGrantBp * actualCost)

/-- Exactly 35 % of 1 000 is accepted. -/
theorem exactly_35 : grantWithinCap 100000 35000 = true := by decide

/-- One cent more is refused. -/
theorem above_35 : grantWithinCap 100000 35001 = false := by decide

/-- The same share of a bigger project is accepted. -/
theorem double_cost : grantWithinCap 200000 70000 = true := by decide

/-- A bigger project accepts at least the same grant. -/
theorem grantWithinCap_mono_cost {a b g : Nat} (h : a ≤ b) (ha : grantWithinCap a g = true) :
    grantWithinCap b g = true := by
  unfold grantWithinCap at *
  simp only [decide_eq_true_eq] at ha ⊢
  exact Nat.le_trans ha (Nat.mul_le_mul_left maxGrantBp h)

/-- A smaller grant is always within the cap when a bigger one is. -/
theorem grantWithinCap_mono_grant {a g1 g2 : Nat} (h : g2 ≤ g1) (ha : grantWithinCap a g1 = true) :
    grantWithinCap a g2 = true := by
  unfold grantWithinCap at *
  simp only [decide_eq_true_eq] at ha ⊢
  exact Nat.le_trans (Nat.mul_le_mul_right _ h) ha

/-! ## Art. 14: entry into force -/

/-- OJ L 197 of 20 July 1981. -/
def publication : Date := ⟨1981, 7, 20⟩

/-- Art. 14: the third day following publication, as a Regulation 1182/71 period (holidays are
    a parameter). -/
def entryDeadline (hol : List Date) (d : Date) : Nat :=
  Reg1182_71.periodEnd hol d (.days 3)

/-- With no holidays, 20 July 1981 gives 23 July 1981. -/
theorem entryDeadline_eq : entryDeadline [] publication = (⟨1981, 7, 23⟩ : Date).toDays := by
  decide

/-- The deadline never falls before three days after publication. -/
theorem three_days_le_entryDeadline (hol : List Date) (d : Date) :
    d.toDays + 3 ≤ entryDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 3

/-! ## Arts. 1 to 8, 12 and 13 -/

/-- Art. 1(1): the common measure covers Belgium's less-favoured areas under Directive 75/269. -/
def commonMeasureArea (lessFavouredUnder75_269 : Bool) : Bool := lessFavouredUnder75_269

/-- Art. 1(2): Fund participation needs a programme with a favourable opinion (Art. 4(3)). -/
def fundMayParticipate (favourableOpinion : Bool) : Bool := favourableOpinion

/-- Art. 2: the programme covers agriculture and the complementary socio-economic activities. -/
inductive ProgrammeField where
  | agriculture
  | marketingAndProcessing
  | infrastructure
  | tourism
  | craftsAndIndustry
  | otherComplementary
  deriving DecidableEq, Repr

/-- Art. 3(1): the seven items of the programme. -/
def programmeItems : List String :=
  ["present situation", "objectives and priorities", "measures under way and funds",
   "further measures", "costs, funds and timetable", "other Community instruments",
   "implementation period"]

theorem seven_items : programmeItems.length = 7 := rfl

/-- Art. 3(1) last indent: the period should not in principle exceed five years. -/
def periodInPrinciple (years : Nat) : Bool := decide (years ≤ durationYears)

/-- Art. 3(2): measures fit the regional development programme of Art. 6 of Regulation 724/75. -/
def withinRegionalProgramme (fits : Bool) : Bool := fits

/-- Art. 4: Belgium forwards the programme, the Commission gives an opinion. -/
inductive ProgrammeStep where
  | forwardedByBelgium
  | additionalInformation
  | commissionOpinion
  | progressReportingArrangements
  deriving DecidableEq, Repr

/-- Art. 5(1): the three kinds of project financed. -/
inductive ProjectKind where
  | farmLevelProblems
  | experimentalCentres
  | agriculturalInfrastructure
  deriving DecidableEq, Repr

/-- Art. 5(2): farm-level measures not by a public service and not advisory work. -/
def farmMeasureEligible (byPublicService advisoryWork : Bool) : Bool :=
  !byPublicService && !advisoryWork

/-- Art. 6: a project is a material investment or a specific public action. -/
def isProject (materialInvestment specificPublicAction : Bool) : Bool :=
  materialInvestment || specificPublicAction

/-- Art. 7: an application goes through Belgium, has its favourable opinion, Belgian
co-financing and the Title I documentation with progress information. -/
structure Application where
  throughBelgium : Bool
  belgianFavourableOpinion : Bool
  belgianCofinancing : Bool
  documentation : Bool
  deriving Repr

def Application.admissible (a : Application) : Bool :=
  a.throughBelgium && a.belgianFavourableOpinion && a.belgianCofinancing && a.documentation

theorem no_cofinancing_inadmissible :
    Application.admissible ⟨true, true, false, true⟩ = false := rfl

/-- Art. 8: the Commission decides under Art. 13 and notifies Belgium and the recipient. -/
def notifiedParties : List String := ["Kingdom of Belgium", "recipient"]

/-- Art. 12(2): grounds to suspend, reduce or withdraw aid; work not started within two years. -/
def startYears : Nat := 2

def mayWithdraw (notImplemented conditionsUnmet : Bool) (yearsWithoutStart : Nat)
    (guarantees : Bool) : Bool :=
  notImplemented || conditionsUnmet || (decide (startYears ≤ yearsWithoutStart) && !guarantees)

theorem guarantees_save_late_start : mayWithdraw false false 3 true = false := rfl
theorem late_start_without_guarantees : mayWithdraw false false 2 false = true := rfl

/-- Art. 12(3): freed appropriations may finance other Art. 5 projects. -/
def freedAppropriationsReusable : Bool := true

/-- Art. 13(2): the Standing Committee on Agricultural Structures opines by 45 weighted votes
(original text). -/
def committeeMajority : Nat := 45

def favourableOpinion (votes : Nat) : Bool := decide (committeeMajority ≤ votes)

/-- Art. 13(3): deferral of at most one month, and the Council may decide differently within one month. -/
def deferralMonths : Nat := 1

def councilMonthsArt13 : Nat := 1

theorem opinion_threshold : favourableOpinion 44 = false ∧ favourableOpinion 45 = true := by decide

/-- Art. 11(1): aid is a capital grant paid in one or more instalments. -/
def validInstalments (n : Nat) : Bool := decide (1 ≤ n)

end EuLaw.Regional.BelgiumDevelopmentProgramme
