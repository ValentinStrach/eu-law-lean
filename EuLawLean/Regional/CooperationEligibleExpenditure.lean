import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Eligible expenditure of cooperation programmes: Delegated Regulation (EU) No 481/2014

Source: Commission Delegated Regulation (EU) No 481/2014 of 4 March 2014 supplementing
Regulation (EU) No 1299/2013 as regards specific rules on the eligibility of expenditure for
cooperation programmes, OJ L 138, 13.5.2014, p. 45, ELI
<http://data.europa.eu/eli/reg_del/2014/481/oj>, consolidated text 02014R0481-20190507,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): five categories of expenditure, staff costs, office and administrative expenditure,
  travel and accommodation, external expertise and services, and equipment.
* Art. 1(2): the participating Member States may agree other simplified forms.
* Art. 2(1): eligible expenditure relates to the operation.
* Art. 2(2): ineligible are fines, penalties and litigation costs, gifts except up to
  EUR 50 for promotional purposes, and exchange-rate fluctuation costs.
* Art. 3: staff costs, the four ways of employment, the limited elements, simplified forms, and
  part-time calculations.
* Art. 4: the limited elements of office and administrative expenditure.
* Art. 5: travel and accommodation, five elements, a cost covered by a daily allowance not
  reimbursed in addition, and external experts under Art. 6.
* Art. 6: external expertise and services, provided by a body other than the beneficiary.
* Art. 7: equipment, eight kinds, and second-hand equipment only under three conditions.
* Art. 8: entry into force on the day following publication.

Assumptions: the detailed cost elements are data, not modelled one by one.
-/

namespace EuLaw.Regional.CooperationEligibleExpenditure

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Categories and ineligible costs (Arts. 1 and 2) -/

/-- Art. 1(1): the five expenditure categories. -/
inductive Category where
  /-- Staff costs. -/
  | staff
  /-- Office and administrative expenditure. -/
  | officeAndAdmin
  /-- Travel and accommodation costs. -/
  | travel
  /-- External expertise and services. -/
  | expertise
  /-- Equipment expenditure. -/
  | equipment
  deriving DecidableEq, Repr

/-- Art. 1(1): the five categories. -/
def categories : List Category := [.staff, .officeAndAdmin, .travel, .expertise, .equipment]

/-- Art. 1(1): five categories are listed. -/
theorem category_count : categories.length = 5 := rfl

/-- Art. 2(2): the ineligible costs, by their kind. -/
inductive CostKind where
  /-- Fines, penalties and litigation. -/
  | finesAndLitigation
  /-- Gifts. -/
  | gift
  /-- Exchange-rate fluctuations. -/
  | exchangeRate
  /-- Any other cost. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(2): whether a cost is eligible, given its kind and, for gifts, its amount.
    Fines and exchange-rate costs are never eligible, a gift only up to EUR 50. -/
def costEligible (kind : CostKind) (giftAmount : Nat) : Bool :=
  match kind with
  | .finesAndLitigation => false
  | .exchangeRate => false
  | .gift => decide (giftAmount ≤ 50)
  | .other => true

/-- Art. 2(2): fines and litigation costs are not eligible. -/
theorem fines_not_eligible : costEligible .finesAndLitigation 0 = false := rfl

/-- Art. 2(2): exchange-rate costs are not eligible. -/
theorem exchange_not_eligible : costEligible .exchangeRate 0 = false := rfl

/-- Art. 2(2): a gift of EUR 50 is eligible. -/
theorem gift_50 : costEligible .gift 50 = true := by decide

/-- Art. 2(2): a gift of EUR 51 is not. -/
theorem gift_51 : costEligible .gift 51 = false := by decide

/-- Art. 1(2): the Member States may agree on simplified forms. -/
def simplifiedAgreed (_agreed : Bool) : Bool := true

/-! ## Staff and office costs (Arts. 3 and 4) -/

/-- Art. 3(1): the four ways of employing staff. -/
def employmentForms : List String := ["full time", "part-time fixed", "part-time flexible", "hourly"]

/-- Art. 3(1): four forms are listed. -/
theorem employment_form_count : employmentForms.length = 4 := rfl

/-- Art. 3(4): a part-time share is a share of the gross employment costs. -/
def partTimeCost (gross shareBp : Nat) : Nat :=
  gross * shareBp / 10000

/-- Art. 3(4): a zero share gives nothing. -/
theorem zero_share (g : Nat) : partTimeCost g 0 = 0 := by
  unfold partTimeCost
  simp

/-- Art. 4: the office and administrative elements are limited to the listed ones. -/
def officeElements : List String :=
  ["office rent", "insurance and taxes", "utilities", "office supplies", "general accounting",
   "archives", "maintenance and cleaning", "security", "IT systems", "communication",
   "bank charges"]

/-- Art. 4: eleven elements are listed. -/
theorem office_element_count : officeElements.length = 11 := rfl

/-! ## Travel and equipment (Arts. 5 and 7) -/

/-- Art. 5(2): a cost covered by a daily allowance is not reimbursed in addition. -/
def reimbursed (coveredByAllowance : Bool) : Bool := !coveredByAllowance

/-- Art. 5(2): a cost covered by the allowance is not reimbursed. -/
theorem no_double_reimbursement : reimbursed true = false := rfl

/-- Art. 5(1): the five travel elements. -/
def travelElements : List String :=
  ["travel", "meals", "accommodation", "visa", "daily allowances"]

/-- Art. 5(1): five elements are listed. -/
theorem travel_element_count : travelElements.length = 5 := rfl

/-- Art. 7(2): second-hand equipment is eligible only if no other assistance was received,
    its price is at most the market price, and it has the necessary technical characteristics. -/
def secondHandEligible (noOtherAssistance priceAtMostMarket technicalOk : Bool) : Bool :=
  noOtherAssistance && priceAtMostMarket && technicalOk

/-- Art. 7(2): all three conditions are needed. -/
theorem second_hand_needs_all (a p : Bool) :
    secondHandEligible a p false = false := by
  cases a <;> cases p <;> rfl

/-- Art. 6: expertise is provided by a body other than the beneficiary. -/
def expertiseProvider (isBeneficiary : Bool) : Bool := !isBeneficiary

/-! ## Entry into force (Art. 8) -/

/-- Art. 8: entry into force on the day following publication, under the Official Journal
    model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .dayFollowing)

/-- Art. 8: entry into force is exactly one day after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .dayFollowing 1 rfl

end EuLaw.Regional.CooperationEligibleExpenditure
