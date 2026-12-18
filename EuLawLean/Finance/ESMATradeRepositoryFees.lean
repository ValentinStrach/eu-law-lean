import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fees charged by ESMA to trade repositories:
Commission Delegated Regulation (EU) No 1003/2013

Source: Commission Delegated Regulation (EU) No 1003/2013 of 12 July 2013 supplementing
Regulation (EU) No 648/2012 of the European Parliament and of the Council with regard to
fees charged by the European Securities and Markets Authority to trade repositories, OJ
L 279, 19.10.2013, p. 4, ELI <http://data.europa.eu/eli/reg_del/2013/1003/oj>, consolidated
version of 1 January 2025 (`02013R1003-20250101`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: fees for the registration, supervision and recognition of trade repositories.
* Art. 2: the fees cover the supervisory costs in full, including the reimbursement of
  competent authorities' costs.
* Art. 3: the applicable turnover, a share of the core and ancillary revenues over the
  total ones, from the audited accounts of year (n-2), submitted by 30 September of
  year (n-1), converted at the ECB reference rate where needed.
* Art. 5: two fee types for Union trade repositories (registration, annual supervision)
  and two for third-country ones (recognition, annual supervision).
* Art. 6: the registration fee of EUR 45 000, EUR 65 000 or EUR 100 000 according to the
  number of activities, with the difference charged after a material change.
* Art. 7: the annual supervisory fee in proportion to turnover, with a floor of
  EUR 30 000, and the first-year fee payable within 30 calendar days of the invoice.
* Art. 8: the recognition fee of EUR 20 000 plus EUR 35 000 shared among the trade
  repositories of the same third country, and the annual fee of EUR 5 000.
* Arts. 9 to 12: payment in euro, default interest, 30 calendar days for the payment of
  registration and recognition fees, the annual fee due by the end of March with the
  invoice at least 30 days before, no reimbursement after withdrawal or refusal.
* Art. 13: only ESMA charges the fees, and it reimburses the competent authorities' actual
  costs.
* Art. 14: the 2013 deadlines, 30 or 60 days after entry into force or after the event,
  whichever is later.
* Art. 15: the 2014 fee for repositories registered in 2013, one third of each of three
  shares.
* Art. 15a: the 2021 fee, the same one-third weighting, reduced by the amount already paid
  before 26 May 2021.
* Art. 16: entry into force on the third day following publication.

Assumptions: amounts in cents; the division of the shared EUR 35 000 is only stated for
at least one trade repository of the third country. Not modelled: the exact first-year
supervisory fee formula of Art. 7(4) and the detailed turnover calculation.
-/

namespace EuLaw.Finance.ESMATradeRepositoryFees

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Fees (Arts. 1 and 5) -/

/-- Art. 1: the three purposes of the fees. -/
def feePurposes : List String := ["registration", "supervision", "recognition"]

/-- Three purposes. -/
theorem purposes_count : feePurposes.length = 3 := rfl

/-- Art. 5: the fee types for a trade repository established in the Union or in a third
    country. -/
def feeTypes (establishedInUnion : Bool) : List String :=
  if establishedInUnion then ["registration", "annual supervisory"]
  else ["recognition", "annual supervisory"]

/-- Two fee types for a Union repository. -/
theorem union_types :
    feeTypes true = ["registration", "annual supervisory"] := rfl

/-- Two for a third-country one. -/
theorem third_country_types :
    feeTypes false = ["recognition", "annual supervisory"] := rfl

/-- In both cases two types. -/
theorem two_types (b : Bool) : (feeTypes b).length = 2 := by
  cases b <;> rfl

/-! ## Turnover share (Art. 3) -/

/-- Art. 3(3): the numerator of a trade repository's share, its core and ancillary
    revenues. -/
def shareNumerator (ownCore ownAncillary : Nat) : Nat :=
  ownCore + ownAncillary

/-- The denominator, the total core and ancillary revenues of all repositories. -/
def shareDenominator (totalCore totalAncillary : Nat) : Nat :=
  totalCore + totalAncillary

/-- A share never exceeds the whole when the revenues are within the totals. -/
theorem share_le_whole {oc oa tc ta : Nat} (h : oc + oa ≤ tc + ta) :
    shareNumerator oc oa ≤ shareDenominator tc ta :=
  h

/-- The shares of two repositories whose revenues make up the totals add up to the
    whole. -/
theorem shares_add_up {a c b d : Nat} (hc : a + c = b) :
    shareNumerator a d + shareNumerator c 0 = shareDenominator b d := by
  unfold shareNumerator shareDenominator
  omega

/-- Art. 3(4): the audited accounts of year (n-1) are submitted by 30 September. -/
def accountsDeadline (n : Nat) : Date := ⟨n - 1, 9, 30⟩

/-- For 2025, 30 September 2024. -/
theorem accounts_2025 : accountsDeadline 2025 = ⟨2024, 9, 30⟩ := rfl

/-- The turnover used is that of year (n-2), before the submission year. -/
theorem reference_year_before (n : Nat) : n - 2 ≤ n - 1 := by
  omega

/-! ## Registration fee (Art. 6) -/

/-- The three levels of expected turnover (Art. 6(4) to (6)). -/
inductive ActivityLevel where
  | none
  | one
  | both
  deriving DecidableEq, Repr

/-- The registration fee in cents: EUR 45 000, 65 000 or 100 000. -/
def registrationFeeCents : ActivityLevel → Nat
  | .none => 4500000
  | .one => 6500000
  | .both => 10000000

/-- The no-activity fee. -/
theorem fee_none : registrationFeeCents .none = 4500000 := rfl

/-- The one-activity fee. -/
theorem fee_one : registrationFeeCents .one = 6500000 := rfl

/-- The both-activity fee. -/
theorem fee_both : registrationFeeCents .both = 10000000 := rfl

/-- The fees increase with the activity. -/
theorem fees_increasing :
    registrationFeeCents .none < registrationFeeCents .one ∧
    registrationFeeCents .one < registrationFeeCents .both := by decide

/-- Art. 6(7): after a material change, the difference between the higher and the paid fee
    is charged. -/
def extraFee (initial higher : Nat) : Nat :=
  higher - initial

/-- The initial and the extra fee make the higher one. -/
theorem extra_completes {i h : Nat} (hle : i ≤ h) : i + extraFee i h = h := by
  unfold extraFee
  omega

/-- No extra fee when nothing changed. -/
theorem no_extra (i : Nat) : extraFee i i = 0 := by
  unfold extraFee
  exact Nat.sub_self i

/-! ## Annual supervisory fee (Art. 7) -/

/-- Art. 7(3): the floor, EUR 30 000, in cents. -/
def supervisoryFloorCents : Nat := 3000000

/-- The fee with its floor. -/
def annualFee (computed : Nat) : Nat :=
  max computed supervisoryFloorCents

/-- The floor always applies. -/
theorem annual_at_least_floor (c : Nat) : supervisoryFloorCents ≤ annualFee c :=
  Nat.le_max_right c supervisoryFloorCents

/-- Above the floor, the computed amount. -/
theorem annual_exact_above {c : Nat} (h : supervisoryFloorCents ≤ c) :
    annualFee c = c :=
  Nat.max_eq_left h

/-- Below it, the floor. -/
theorem annual_floor {c : Nat} (h : c ≤ supervisoryFloorCents) :
    annualFee c = supervisoryFloorCents :=
  Nat.max_eq_right h

/-- Art. 7(4): the first-year fee is paid within 30 calendar days of the invoice. -/
def firstYearPaymentDays : Nat := 30

/-- Thirty. -/
theorem first_year_days : firstYearPaymentDays = 30 := rfl

/-! ## Recognition fee (Art. 8) -/

/-- Art. 8(1): EUR 20 000 plus EUR 35 000 divided among the repositories of the same third
    country, in cents. -/
def recognitionFeeCents (sameCountryRepositories : Nat) : Nat :=
  2000000 + 3500000 / sameCountryRepositories

/-- With one repository, EUR 55 000. -/
theorem recognition_one : recognitionFeeCents 1 = 5500000 := rfl

/-- With seven, EUR 25 000. -/
theorem recognition_seven : recognitionFeeCents 7 = 2500000 := rfl

/-- A larger group pays less per repository. -/
theorem recognition_decreasing : recognitionFeeCents 7 < recognitionFeeCents 1 := by decide

/-- Art. 8(2): the annual fee of a recognised repository, EUR 5 000 in cents. -/
def recognisedAnnualFeeCents : Nat := 500000

/-- Below the floor of registered repositories, as the two regimes differ. -/
theorem recognised_below_floor : recognisedAnnualFeeCents < supervisoryFloorCents := by decide

/-! ## Payment (Arts. 9 to 12) -/

/-- Art. 10 and 12: registration and recognition fees are paid within 30 calendar days of
    the invoice. -/
def paymentDays : Nat := 30

/-- Art. 11(2): the invoice is sent at least 30 calendar days before the payment date. -/
def invoiceLeadDays : Nat := 30

/-- The two periods coincide. -/
theorem lead_eq_payment : invoiceLeadDays = paymentDays := rfl

/-- Art. 11(1): the annual fee is due by the end of March of the year concerned. -/
def annualFeeDue (year : Nat) : Date := ⟨year, 3, 31⟩

/-- An invoice sent on 1 March 2025 is exactly 30 days before the due date. -/
theorem invoice_by_march_first :
    (⟨2025, 3, 1⟩ : Date).addDays 30 = ⟨2025, 3, 31⟩ := by decide

/-- Art. 10 and 12: no reimbursement after withdrawal or refusal. -/
def reimbursed (withdrawn refused : Bool) : Bool :=
  !(withdrawn || refused)

/-- Not after a withdrawal. -/
theorem not_reimbursed_withdrawn : reimbursed true false = false := rfl

/-- Not after a refusal. -/
theorem not_reimbursed_refused : reimbursed false true = false := rfl

/-- Reimbursed otherwise. -/
theorem reimbursed_otherwise : reimbursed false false = true := rfl

/-! ## Weighted turnover of the transitional fees (Arts. 15 and 15a) -/

/-- The three shares of the transitional applicable turnover, each weighted by one third. -/
def shareWeights : List Nat := [1, 1, 1]

/-- Three shares. -/
theorem shareWeights_count : shareWeights.length = 3 := rfl

/-- The weights sum to three, so each is one third. -/
theorem shareWeights_sum : shareWeights.foldl (· + ·) 0 = 3 := by decide

/-! ## Entry into force (Art. 16) -/

/-- Published on 19 October 2013 (OJ L 279). -/
def publishedOn : Date := ⟨2013, 10, 19⟩

/-- Art. 16: entry on the third day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 3))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 22 October 2013. -/
theorem inForceOn_eq : inForceOn = ⟨2013, 10, 22⟩ := by decide

end EuLaw.Finance.ESMATradeRepositoryFees
