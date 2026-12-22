import EuLawLean.Time.Calendar

/-!
# Directive 72/160/EEC: cessation of farming and reallocation of agricultural area

Source: Council Directive 72/160/EEC of 17 April 1972 concerning measures to encourage the
cessation of farming and the reallocation of utilised agricultural area for the purposes of
structural improvement, consolidated version of 1 January 1985 (`01972L0160-19850101`),
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/01972L0160-19850101>) on
17 December 2026.

## Legal status on 17 December 2026

* The common measures of the Directive were time-limited (Art. 7: until 30 September 1985 as
  amended); the consolidated text used here is the one in force on 1 January 1985.

## Provisions modelled

* Art. 2(1)(a): the annuity age band, 55 to 65, with all four boundaries proved (54 and 66
  refused, 55 and 65 accepted); the annual caps, 900 units of account for a married farmer,
  600 for a single one and 600 for workers, proved ordered.
* Art. 2(1)(a): the cases of the first five years, the small-farm case needing a working
  agricultural population strictly above 15 % AND a farm of at most 15 hectares (each boundary
  proved) and the disability case needing strictly more than 50 %.
* Art. 2(1)(b): the premium is not eligible for EAGGF assistance while the annuity is.
* Art. 3(b): main occupation, at least five years in agriculture, at least 50 % of working
  hours and at least 50 % of earned income, each proved necessary, and the spouse exception to
  the five-year condition.
* Art. 5(1): at least 85 % of the released area must be reallocated or withdrawn from
  agricultural use, the boundary proved.

* Second part of the module: framework (Art. 1), workers' annuities and the other definitions
  (Arts. 2(1)(c) and 3), debarment (Art. 4), fallback and land agencies (Art. 5(2) and (3)),
  duration, examination, financing and final provisions (Arts. 6 to 18).

## Assumptions and readings

* "Aged between fifty-five and sixty-five" is read as both ends included; the text does not
  settle it, so the band is stated as a closed interval and every boundary is a theorem.
* Percentages are given in basis points (15 % is 1500) and hectares and years are naturals.
* The units of account are counted as plain naturals.
* "Significantly" and "the last few years" (Art. 4), and the area a recipient may keep
  (Art. 3(d)), are left to the Member States and are inputs.
* The weights of the votes in the Standing Committee (Art. 9(2)) are not reproduced: only the
  majority of 41 votes set by Directive 73/358/EEC.
-/

namespace EuLaw.Agriculture.CessationOfFarming

open EuLaw.Time

/-! ## Art. 2(1)(a): the annuity -/

/-- Art. 2(1)(a): lower age limit. -/
def minAge : Nat := 55

/-- Art. 2(1)(a): upper age limit. -/
def maxAge : Nat := 65

/-- Art. 2(1)(a): the annuity age band, both ends included. -/
def annuityAge (age : Nat) : Bool :=
  decide (minAge ≤ age ∧ age ≤ maxAge)

/-- 54 is too young. -/
theorem age_54_refused : annuityAge 54 = false := by decide

/-- 55 is old enough. -/
theorem age_55_accepted : annuityAge 55 = true := by decide

/-- 65 is still old enough. -/
theorem age_65_accepted : annuityAge 65 = true := by decide

/-- 66 is too old. -/
theorem age_66_refused : annuityAge 66 = false := by decide

/-- Art. 2(1)(a): annual cap, 900 units of account for a married farmer, 600 for a single one. -/
def annuityCap (married : Bool) : Nat :=
  if married then 900 else 600

/-- Marriage raises the cap. -/
theorem married_higher : annuityCap false < annuityCap true := by decide

/-- Art. 2(1)(c): the cap for hired or family workers, one annuity of 600 per farm. -/
def workerAnnuityCap : Nat := 600

/-- A worker's cap equals a single farmer's. -/
theorem worker_cap_eq_single : workerAnnuityCap = annuityCap false := rfl

/-- And is below a married farmer's. -/
theorem worker_cap_below_married : workerAnnuityCap < annuityCap true := by decide

/-- Art. 2(1)(a), first five years, case (i): the Member State's working agricultural
    population must EXCEED 15 % and the farm must not exceed 15 hectares. -/
def smallFarmCase (workingPopulationBp farmHa : Nat) : Bool :=
  decide (1500 < workingPopulationBp) && decide (farmHa ≤ 15)

/-- Exactly 15 % is not "more than 15 %". -/
theorem exactly_15_pct_not_enough : smallFarmCase 1500 10 = false := by decide

/-- Above 15 % with a small farm: eligible. -/
theorem above_15_pct : smallFarmCase 1501 10 = true := by decide

/-- Exactly 15 hectares is small enough. -/
theorem farm_15_ha : smallFarmCase 2000 15 = true := by decide

/-- 16 hectares is not. -/
theorem farm_16_ha : smallFarmCase 2000 16 = false := by decide

/-- Art. 2(1)(a), case (iii): more than 50 % disabled. -/
def disabilityCase (disabilityPct : Nat) : Bool :=
  decide (50 < disabilityPct)

/-- 50 % is not enough. -/
theorem half_disabled_not_enough : disabilityCase 50 = false := by decide

/-- 51 % is. -/
theorem disabled_over_half : disabilityCase 51 = true := by decide

/-! ## Art. 2(1)(b) and (2): premium against annuity -/

/-- Art. 2(1)(b), (2): the premium is not eligible for EAGGF assistance, the annuity is. -/
def assistanceEligible (isPremium : Bool) : Bool :=
  !isPremium

/-- The premium is not eligible. -/
theorem premium_not_eligible : assistanceEligible true = false := rfl

/-- The annuity is. -/
theorem annuity_eligible : assistanceEligible false = true := rfl

/-! ## Art. 3(b): main occupation -/

/-- Art. 3(b): at least five years in agriculture, at least 50 % of working hours and at least
    50 % of earned income, in basis points for the shares. -/
def mainOccupation (yearsInAgriculture workingHoursBp earnedIncomeBp : Nat) : Bool :=
  decide (5 ≤ yearsInAgriculture) && decide (5000 ≤ workingHoursBp) &&
    decide (5000 ≤ earnedIncomeBp)

/-- Four years are not enough. -/
theorem four_years : mainOccupation 4 10000 10000 = false := by decide

/-- Five years, half the hours and half the income: enough. -/
theorem five_years_half : mainOccupation 5 5000 5000 = true := by decide

/-- Just under half the hours: not enough. -/
theorem under_half_hours : mainOccupation 5 4999 10000 = false := by decide

/-- Just under half the income: not enough. -/
theorem under_half_income : mainOccupation 5 10000 4999 = false := by decide

/-- Each of the three conditions is necessary. -/
theorem needs_every_condition (y h i : Nat) (hy : mainOccupation y h i = true) :
    y ≥ 5 ∧ h ≥ 5000 ∧ i ≥ 5000 := by
  simp only [mainOccupation, Bool.and_eq_true, decide_eq_true_eq] at hy
  exact ⟨hy.1.1, hy.1.2, hy.2⟩

/-- Art. 3(b): the five-year condition, with the exception for the spouse's decease case where
    the spouse satisfied it. -/
def fiveYearCondition (ownYears spouseYears : Nat) (spouseCase : Bool) : Bool :=
  decide (5 ≤ ownYears) || (spouseCase && decide (5 ≤ spouseYears))

/-- Own five years suffice. -/
theorem own_five_years : fiveYearCondition 5 0 false = true := by decide

/-- Four years without the spouse case do not. -/
theorem four_years_without_spouse : fiveYearCondition 4 5 false = false := by decide

/-- Four own years pass when the spouse case applies and the spouse had five. -/
theorem four_years_with_spouse : fiveYearCondition 4 5 true = true := by decide

/-- But not when the spouse had only four. -/
theorem four_years_spouse_four : fiveYearCondition 4 4 true = false := by decide

/-! ## Art. 5(1): reallocation of the released area -/

/-- Art. 5(1): the minimum share of the released area that must be leased, conveyed or
    permanently withdrawn, as a percentage. -/
def reallocationPct : Nat := 85

/-- Art. 5(1): a share of the released area in basis points meets the minimum. -/
def reallocationOk (shareBp : Nat) : Bool :=
  decide (reallocationPct * 100 ≤ shareBp)

/-- 85 % meets it. -/
theorem eighty_five_ok : reallocationOk 8500 = true := by decide

/-- 84.99 % does not. -/
theorem below_85_not_ok : reallocationOk 8499 = false := by decide

/-! ## Framework, debarment and duration (Arts. 1, 4, 6 and 7) -/

/-- Art. 1(1): a national system encourages both the cessation of farming and the reallocation
    of the land. -/
def systemCompliant (encouragesCessation encouragesReallocation : Bool) : Bool :=
  encouragesCessation && encouragesReallocation

/-- Art. 1(2): the regional variations open to a Member State. -/
inductive RegionalOption where
  | varyIncentive
  | notApplyMeasure
  deriving DecidableEq, Repr

/-- Art. 1(2): both options depend on general provisions adopted by the Council. -/
def regionalOptionOpen (_o : RegionalOption) (councilProvisions : Bool) : Bool := councilProvisions

/-- Art. 4: a farmer whose farm decreased significantly in the last few years is debarred,
    unless by expropriation or acquisition in the public interest. "Significantly" and "few
    years" are left to the Member State (inputs). -/
def debarred (significantDecrease expropriatedOrPublicInterest : Bool) : Bool :=
  significantDecrease && !expropriatedOrPublicInterest

/-- Art. 4: an expropriated farmer keeps the annuity. -/
theorem expropriated_not_debarred (s : Bool) : debarred s true = false := by cases s <;> rfl

/-- Arts. 6 and 7(1): the successive end dates of the common measures (Directives 82/436, 84/140
    and 84/513/EEC, then Regulation (EEC) No 797/85, Art. 33(1)). -/
def commonMeasureEnds : List Date :=
  [⟨1983, 12, 31⟩, ⟨1984, 6, 30⟩, ⟨1984, 12, 31⟩, ⟨1985, 9, 30⟩]

/-- Art. 7(1): each extension is later than the one before. -/
theorem extensions_increasing : commonMeasureEnds.Pairwise (· < ·) := by decide

/-- Art. 7(2): the estimated EAGGF contribution for the first five years, in units of account. -/
def estimatedContribution : Nat := 288000000

/-- Art. 7(2): 57.6 million units of account per year on average. -/
theorem contribution_per_year : estimatedContribution = 5 * 57600000 := by decide

/-! ## Examination of national provisions (Arts. 8 and 9) -/

/-- Art. 8(1) and (2): drafts and existing provisions are sent with an explanatory
    memorandum. -/
def submissionComplete (text memorandum : Bool) : Bool := text && memorandum

/-- Arts. 8(3) and 9(1): the opinion on a draft, and the draft decision on a text, are due
    within two months of receipt. -/
def examinationDue (received : Date) : Date := received.addMonths 2

/-- Art. 9(2), as amended by Directive 73/358/EEC: the Committee's majority, 41 votes. -/
def committeeMajority : Nat := 41

/-- Art. 9(2): forty votes are not an opinion. -/
def committeeOpinion (votesFor : Nat) : Bool := decide (committeeMajority ≤ votesFor)

theorem committee_boundary : committeeOpinion 40 = false ∧ committeeOpinion 41 = true := by decide

/-- Art. 9(3): the Commission always adopts the decision; only a decision against the opinion is
    communicated to the Council, which may decide otherwise within one month. -/
def councilMayReplace (accordsWithOpinion : Bool) (communicated councilActs : Date) : Bool :=
  !accordsWithOpinion && decide (councilActs ≤ communicated.addMonths 1)

/-- Art. 9(3): a decision that follows the opinion is out of the Council's reach. -/
theorem following_opinion (a b : Date) : councilMayReplace true a b = false := rfl

/-! ## Financing (Arts. 10 to 13) -/

/-- Art. 10(3): the two cumulative conditions of a region with unfavourable conditions. Shares
    in basis points, product per head in any consistent unit. -/
def unfavourableRegion (agriculturalShare communityShare gdpPerCapita communityGdp : Nat) : Bool :=
  decide (communityShare < agriculturalShare) && decide (gdpPerCapita < communityGdp)

/-- Art. 10(3): a region at the Community average on one criterion does not qualify. -/
theorem average_region_excluded (s g cg : Nat) : unfavourableRegion s s g cg = false := by
  simp [unfavourableRegion]

/-- Art. 10(2): 25 %, or 65 % in a listed region without cessation measures when the Directive
    took effect. -/
def refundPercent (listedRegion measuresAlreadyInOperation : Bool) : Nat :=
  if listedRegion && !measuresAlreadyInOperation then 65 else 25

/-- Art. 10(2): the refund on an eligible expenditure. -/
def refund (percent expenditure : Nat) : Nat := expenditure * percent / 100

/-- Art. 10(2): one million units give 250 000 or 650 000. -/
theorem refund_examples :
    refund (refundPercent false false) 1000000 = 250000 ∧
      refund (refundPercent true false) 1000000 = 650000 ∧
      refund (refundPercent true true) 1000000 = 250000 := by decide

/-- Art. 10(1)(b): an annuity granted below the minimum age becomes eligible only when the
    recipient reaches it. -/
def expenditureEligible (age minimumAge : Nat) (landReallocated : Bool) : Bool :=
  decide (minimumAge ≤ age) && landReallocated

/-- Art. 10(1)(b): at 54, with a minimum age of 55, nothing is refunded yet. -/
theorem early_annuity_not_eligible :
    expenditureEligible 54 minAge true = false ∧ expenditureEligible 55 minAge true = true := by
  decide

/-- Art. 11: a Community contribution needs a favourable Art. 9 decision and an aid granted
    after the Directive took effect. -/
def contributionPossible (favourableDecision grantedAfterEffect : Bool) : Bool :=
  favourableDecision && grantedAfterEffect

/-- Art. 12(1): applications for the expenditure of a year are filed before 1 July of the
    next. -/
def reimbursementInTime (year : Nat) (filed : Date) : Bool := decide (filed < ⟨year + 1, 7, 1⟩)

/-- Art. 12(1): 30 June is in time, 1 July is not. -/
theorem reimbursement_boundary :
    reimbursementInTime 1980 ⟨1981, 6, 30⟩ = true ∧
      reimbursementInTime 1980 ⟨1981, 7, 1⟩ = false := by decide

/-- Art. 13(2) and (3): the Community share of a sum recovered, or of a loss, follows its share
    of the financing. -/
def communityShare (percent amount : Nat) : Nat := amount * percent / 100

/-- Art. 13(3): the Community never bears more than the whole loss. -/
theorem community_share_le (p a : Nat) (h : p ≤ 100) : communityShare p a ≤ a := by
  unfold communityShare
  exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm 100 a]; exact Nat.mul_le_mul_left a h)

/-! ## Final provisions (Arts. 14 to 18) -/

/-- Art. 14: additional national aid, even on other terms or above the ceilings, is allowed if
    it accords with Articles 92 to 94 of the Treaty. -/
def additionalAidAllowed (accordsWithStateAidRules : Bool) : Bool := accordsWithStateAidRules

/-- Art. 15(1): the annual examination takes place before 1 August. -/
def annualExaminationInTime (d : Date) : Bool := decide (d < ⟨d.year, 8, 1⟩)

/-- Art. 16: Member States may add conditions, so an applicant meets both sets. -/
def aidConditionsMet (directiveConditions nationalConditions : Bool) : Bool :=
  directiveConditions && nationalConditions

/-- Art. 17: the first time limit, one year from notification (20 April 1973 according to the
    recital of Directive 73/210/EEC), and the one set by that Directive. -/
def transpositionLimits : List Date := [⟨1973, 4, 20⟩, ⟨1973, 12, 31⟩]

/-- Art. 17: the extension is worth 255 days. -/
theorem transposition_extension :
    (⟨1973, 12, 31⟩ : Date).toDays - (⟨1973, 4, 20⟩ : Date).toDays = 255 := by decide

/-- Art. 18: the Directive is addressed to the Member States. -/
def addressees : List String := ["Member States"]

/-! ## The rest of the definitions and conditions (Arts. 2, 3 and 5) -/

/-- Art. 2(1)(a): an annuity granted while a development plan is implemented on the farm is not
    eligible for assistance. -/
def annuityEligible (developmentPlanRunning : Bool) : Bool := !developmentPlanRunning

/-- Arts. 2(1)(c) and 3(c): a permanent hired or family worker. -/
structure Worker where
  age : Nat
  yearsInAgriculture : Nat
  /-- Share of working hours in agriculture, in basis points. -/
  hoursBp : Nat
  /-- Years on the farm ceasing business, immediately before the application. -/
  yearsOnFarm : Nat
  farmerBenefits : Bool
  socialSecurity : Bool
  ceasesAgriculture : Bool
  deriving DecidableEq, Repr

/-- Arts. 2(1)(c) and 3(c): the conditions of the worker's annuity. -/
def Worker.annuity (w : Worker) : Bool :=
  annuityAge w.age && decide (5 ≤ w.yearsInAgriculture) && decide (5000 ≤ w.hoursBp) &&
    decide (2 ≤ w.yearsOnFarm) && w.farmerBenefits && w.socialSecurity && w.ceasesAgriculture

/-- Art. 3(c): two years on the farm are needed, one is not enough. -/
theorem worker_two_years :
    (Worker.mk 58 5 5000 2 true true true).annuity = true ∧
      (Worker.mk 58 5 5000 1 true true true).annuity = false := by decide

/-- Art. 2(1)(c): the EAGGF contributes for a single worker's annuity per farm, up to the cap. -/
def eligibleWorkerExpenditure (annuities : List Nat) : Nat :=
  match annuities with
  | [] => 0
  | a :: _ => min a workerAnnuityCap

/-- Art. 2(1)(c): whatever the number of workers, the farm never exceeds one cap. -/
theorem worker_expenditure_le (l : List Nat) : eligibleWorkerExpenditure l ≤ workerAnnuityCap := by
  cases l with
  | nil => exact Nat.zero_le _
  | cons a _ => exact Nat.min_le_right a _

/-- Art. 2(2): every grant needs the cessation of work in agriculture; a farmer's land is also
    reallocated under Art. 5. -/
def grantCondition (ceases isFarmer landReallocated : Bool) : Bool :=
  ceases && (!isFarmer || landReallocated)

/-- Art. 2(3): only a worker's annuity may be reduced on account of unemployment benefit. -/
def mayReduceForUnemploymentBenefit (workerAnnuity unemploymentBenefit : Bool) : Bool :=
  workerAnnuity && unemploymentBenefit

/-- Art. 3(a): one farmer only per utilised area. -/
def farmerDefinitionValid (farmersPerArea : Nat) : Bool := decide (farmersPerArea ≤ 1)

/-- Art. 3(d): farming has ceased when nothing is produced for the market and the land retained
    stays within the national maximum (an input). -/
def farmingCeased (marketsProduce : Bool) (retained nationalMaximum : Nat) : Bool :=
  !marketsProduce && decide (retained ≤ nationalMaximum)

/-- Art. 3(d): retaining a small plot does not help a farmer who still sells produce. -/
theorem still_marketing (r m : Nat) : farmingCeased true r m = false := rfl

/-- Art. 5(1) to (3): what the released land may become. -/
inductive Release where
  /-- Art. 5(1)(a): sold, or leased for some years, to a farmer with a development plan. -/
  | modernisingFarmer (soldOutright : Bool) (leaseYears : Nat)
  /-- Art. 5(1)(b): permanently withdrawn from agricultural use. -/
  | withdrawn
  /-- Art. 5(2): another farm. -/
  | otherFarm
  /-- Art. 5(3): a land agency, by sale or by lease. -/
  | landAgency (sold : Bool) (leaseYears : Nat)
  deriving DecidableEq, Repr

/-- Art. 5(1) to (3): the release counts towards the 85 %; another farm only when no modernising
    farmer can be found; leases run for at least twelve years. -/
def Release.counts (modernisingFarmerFound : Bool) : Release → Bool
  | .modernisingFarmer sold years => sold || decide (12 ≤ years)
  | .withdrawn => true
  | .otherFarm => !modernisingFarmerFound
  | .landAgency sold years => sold || decide (12 ≤ years)

/-- Art. 5: an eleven-year lease never counts, and another farm is only a fallback. -/
theorem release_boundaries :
    (Release.modernisingFarmer false 12).counts true = true ∧
      (Release.modernisingFarmer false 11).counts true = false ∧
      Release.otherFarm.counts true = false ∧ Release.otherFarm.counts false = true := by decide

end EuLaw.Agriculture.CessationOfFarming
