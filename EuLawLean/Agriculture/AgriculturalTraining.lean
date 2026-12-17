import EuLawLean.Time.Reg1182_71

/-!
# Directive 72/161/EEC: vocational training and socio-economic guidance in agriculture

Source: Council Directive 72/161/EEC of 17 April 1972 concerning the provision of socio-economic
guidance for and the acquisition of occupational skills by persons engaged in agriculture,
consolidated version of 1 January 1985 (`01972L0161-19850101`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01972L0161-19850101>) on 17 December 2026.

## Legal status on 17 December 2026

* The common measures were time-limited (Art. 9(1): until 30 September 1985 as amended); the
  consolidated text used here is the one in force on 1 January 1985.

## Provisions modelled

* Art. 5(1): the schemes of vocational advancement are for persons aged eighteen or over,
  both boundaries proved.
* Art. 9: the 110 million units of account estimated EAGGF contribution and the 30 September
  1985 end of the common measures.
* Art. 10(3): the Commission's opinion within two months of a draft, as a Regulation 1182/71
  period.
* Art. 11(3): the one-month deferral of the decision and the Council's decision within it,
  proved to be the same window.
* Art. 12(2): the 25 % refund of the 9 068 ECU standard amount and of the 5 441 and 2 902 ECU
  overall amounts, computed exactly and proved ordered.
* Art. 14(1): applications for reimbursement before 1 July of the following year.
* Art. 16: the annual report examined before 1 August, proved after the year's reimbursement
  deadline.

## Assumptions and readings

* Amounts are whole ECU with exact natural arithmetic; the refund keeps the integer division
  by 100, documented by its guards.
* The units of account of Art. 9 are counted as plain naturals.
* Arts. 1 to 4, 6, 8, 10(1), (2), (4), 11(1), (2), 12(1), (3), 13, 15, 17 to 19 are completed
  in the last section. The committee majority of Art. 11(2) (twelve weighted votes in the 1972
  text, changed by later accessions) is an input.
-/

namespace EuLaw.Agriculture.AgriculturalTraining

open EuLaw.Time

/-! ## Art. 5(1): minimum age -/

/-- Art. 5(1): the schemes are for persons aged eighteen or over. -/
def minAge : Nat := 18

/-- Art. 5(1): the age condition. -/
def isAdult (age : Nat) : Bool :=
  decide (minAge ≤ age)

/-- 17 is too young. -/
theorem age_17_refused : isAdult 17 = false := by decide

/-- 18 is old enough. -/
theorem age_18_accepted : isAdult 18 = true := by decide

/-! ## Art. 9: estimate and duration -/

/-- Art. 9(3): the EAGGF contribution estimated at 110 million units of account for the first
    five years. -/
def estimatedContribution : Nat := 110000000

/-- Art. 9(1): the common measures run until 30 September 1985. -/
def measuresEnd : Date := ⟨1985, 9, 30⟩

/-- The end of the measures is a date of 1985. -/
theorem measuresEnd_year : measuresEnd.year = 1985 := rfl

/-! ## Arts. 10(3) and 11(3): periods -/

/-- Art. 10(3): the Commission's opinion within two months of a draft (a Regulation 1182/71
    period, holidays are a parameter). -/
def opinionDeadline (hol : List Date) (draft : Date) : Nat :=
  Reg1182_71.periodEnd hol draft (.months 2)

/-- The deadline never falls before two months after the draft. -/
theorem lastDay_le_opinionDeadline (hol : List Date) (d : Date) :
    (d.addMonths 2).toDays ≤ opinionDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 2)

/-- Art. 11(3): the Commission may defer application by at most one month. -/
def maxDeferralMonths : Nat := 1

/-- The Council decides within that month. -/
def councilWindowMonths : Nat := maxDeferralMonths

/-- Both are one month. -/
theorem councilWindow_eq : councilWindowMonths = 1 := rfl

/-- A two-month deferral would exceed the maximum. -/
theorem two_months_exceed : maxDeferralMonths < 2 := by decide

/-! ## Art. 12(2): refunds -/

/-- Art. 12(2): the Guidance Section refunds 25 %. -/
def refundRatePct : Nat := 25

/-- The refunded amount (integer division by 100, documented). -/
def refund (amount : Nat) : Nat :=
  amount * refundRatePct / 100

/-- The standard amount per counsellor beginning his duties, 9 068 ECU. -/
def counsellorFirstAppointment : Nat := 9068

/-- The overall amount for each counsellor trained, 5 441 ECU. -/
def counsellorTrainingCap : Nat := 5441

/-- The overall amount for each farmer or worker trained, 2 902 ECU. -/
def farmerTrainingCap : Nat := 2902

/-- The overall amount per person in a further-training course, also 2 902 ECU. -/
def followUpCourseCap : Nat := 2902

/-- 25 % of 9 068 is 2 267. -/
theorem refund_counsellor : refund counsellorFirstAppointment = 2267 := by decide

/-- 25 % of 5 441 is 1 360. -/
theorem refund_training : refund counsellorTrainingCap = 1360 := by decide

/-- 25 % of 2 902 is 725. -/
theorem refund_farmer : refund farmerTrainingCap = 725 := by decide

/-- Training a counsellor costs the Fund less than his first appointment. -/
theorem training_below_appointment : counsellorTrainingCap < counsellorFirstAppointment := by
  decide

/-- The farmer and further-training ceilings coincide. -/
theorem farmer_eq_followUp : farmerTrainingCap = followUpCourseCap := rfl

/-- A larger eligible amount never refunds less. -/
theorem refund_mono {a b : Nat} (h : a ≤ b) : refund a ≤ refund b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right refundRatePct h)

/-! ## Arts. 14(1) and 16: deadlines -/

/-- Art. 14(1): applications for reimbursement before 1 July of the following year. -/
def applicationDeadline (year : Nat) : Date :=
  ⟨year + 1, 7, 1⟩

/-- The application for 2026 expenditure is due on 1 July 2027, after the year. -/
theorem application_after_year : (⟨2026, 12, 31⟩ : Date) < applicationDeadline 2026 := by
  decide

/-- Art. 16: before 1 August in each year the annual report is examined. -/
def reportDeadline (year : Nat) : Date :=
  ⟨year, 8, 1⟩

/-- The 2026 report comes after the 1 July 2026 deadline for 2025 expenditure. -/
theorem report_after_application : applicationDeadline 2025 < reportDeadline 2026 := by
  decide

/-! ## Completion: Arts. 1 to 4, 6, 8, 10 to 13, 15 and 17 to 19 -/

/-- Art. 1(1): socio-economic guidance schemes for farmers and their hired and family labour;
Art. 1(2): incentives may vary by region and measures may be left out in some regions. -/
def regionalVariationAllowed : Bool := true

/-- Art. 2: the two components of a guidance scheme. -/
inductive SchemeComponent where
  /-- Art. 2(a): public or approved guidance services, or special departments. -/
  | guidanceServices
  /-- Art. 2(b): the State bears the cost of training counsellors. -/
  | counsellorTraining
  deriving DecidableEq, Repr

/-- Art. 2(a): a guidance service is public or expressly appointed and approved. -/
def serviceEligible (isPublic appointedAndApproved : Bool) : Bool := isPublic || appointedAndApproved

/-- Art. 3: the six aims of guidance, points (a) to (f). -/
inductive GuidanceAim where
  | informGenerally
  | studyIndividualCases
  | contactAdvisoryService
  | adviseOnOccupation
  | informOnTraining
  | directToSpecialisedServices
  deriving DecidableEq, Repr

/-- Art. 3(d): the three occupational choices on which advice is given. -/
inductive OccupationalChoice where
  | continueInAgriculture
  | occupationOutsideAgriculture
  | retirement
  deriving DecidableEq, Repr

/-- Art. 4(2) and Art. 6(2): the minimum requirements Member States lay down for approval. -/
structure CourseRequirements where
  admissionQualifications : Bool
  minimumProgramme : Bool
  minimumLength : Bool
  structureQualityAndCost : Bool
  deriving Repr

def CourseRequirements.approvable (c : CourseRequirements) : Bool :=
  c.admissionQualifications && c.minimumProgramme && c.minimumLength && c.structureQualityAndCost

/-- Art. 4(2)(d): counsellor courses also need the means of attesting the training. -/
def counsellorCourseApprovable (c : CourseRequirements) (attestation : Bool) : Bool :=
  c.approvable && attestation

/-- Art. 6(1): training through public or approved centres or in-service courses; Art. 6(3):
establishment of centres and grants for attendance. -/
def trainingProviderEligible (isPublic appointedAndApproved : Bool) : Bool :=
  isPublic || appointedAndApproved

/-- Art. 8: the measures are common measures under Art. 6(1) of Regulation 729/70. -/
def commonMeasureOf : String := "Art. 6(1) of Regulation (EEC) No 729/70"

/-- Art. 10(1), (2), (4): drafts, existing texts with an explanatory memorandum on regional
conditions, and adopted texts are sent to the Commission. -/
inductive Transmission where
  | draft
  | existingText
  | adoptedText
  deriving DecidableEq, Repr

def memorandumRequired : Transmission → Bool
  | .adoptedText => false
  | _ => true

/-- Art. 11(1): two months to submit a draft decision; Art. 11(2): the committee decides by the
weighted majority of Art. 148(2) (input); Art. 11(3): deferral up to one month. -/
def draftDecisionMonths : Nat := 2

def committeeFavourable (votes majority : Nat) : Bool := decide (majority ≤ votes)

/-- Art. 12(1): eligible expenditure under Arts. 2, 6(3) and 7; Art. 12(3): detailed rules
under Art. 13 of Regulation 729/70. -/
def eligibleArticle (art : Nat) : Bool := art == 2 || art == 6 || art == 7

/-- Art. 13(1): no contribution without a favourable Art. 11 decision; Art. 13(2): only aid
decided after the Directive took effect. -/
def contributionEligible (favourableDecision decidedAfterEffect : Bool) : Bool :=
  favourableDecision && decidedAfterEffect

theorem no_decision_no_contribution (b : Bool) : contributionEligible false b = false := rfl

/-- Art. 15: additional national aid is allowed if compatible with Arts. 92 to 94 of the Treaty;
Art. 17: Member States may add implementing conditions. -/
def additionalAidAllowed (stateAidCompatible : Bool) : Bool := stateAidCompatible

/-- Art. 18: compliance within one year of notification. -/
def complianceMonths : Nat := 12

/-- Art. 19: addressed to the Member States. -/
def addressees : String := "Member States"

end EuLaw.Agriculture.AgriculturalTraining
