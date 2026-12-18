import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fees and charges of the European Union Agency for Railways:
Commission Implementing Regulation (EU) 2018/764

Source: Commission Implementing Regulation (EU) 2018/764 of 2 May 2018 on the fees and
charges payable to the European Union Agency for Railways and their conditions of payment,
OJ L 129, 26.5.2018, p. 1, ELI <http://data.europa.eu/eli/reg_impl/2018/764/oj>,
consolidated version of 1 October 2024 (`02018R0764-20241001`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the fees and charges for the processing of applications under Regulation
  2016/796 and the use of the one-stop shop, the transparency of the national safety
  authorities' costs, and the excluded national activities.
* Art. 2: the cases in which the Agency levies fees and charges, including appeals and
  registrations.
* Art. 3: calculation: a fixed OSS fee, an hourly fee (hours times the hourly rate plus
  the NSA costs), fixed fees for certain applications, charges for services, and a 20 %
  reduction for micro, small and medium-sized enterprises, to be proved within 1 month.
  The Annex gives an hourly rate of EUR 265 and a fixed OSS fee of EUR 464 for each of the
  five groups.
* Art. 4: non-binding estimates, information when costs exceed the estimate by more than
  15 %, the 10 working-day suspension of the procedure deadlines.
* Art. 5: the invoice within 60 calendar days, the NSA statement within 30, the minimum
  10-day notice before suspension, resumption or rejection at 20 days, payment within
  60 days.
* Art. 6: interest at the ECB rate plus 8 percentage points, bank guarantee within 15 days
  where the financial ability is at risk.
* Art. 7: the appeal fee, EUR 10 000 or the fee appealed, whichever is lower, payable
  within 30 days.
* Art. 8: publication of the rates.
* Art. 9: separate account and budgetary reserve for any excess.
* Art. 10: annual assessment and indexation of the Annex amounts from 1 January 2023.
* Art. 11: transitional provisions.
* Art. 12: entry into force on the twentieth day following publication, application from
  16 February 2019.

Assumptions: amounts in cents. Not modelled: the full Annex tables of fixed fees and the
Board of Appeal procedure.
-/

namespace EuLaw.Institutions.RailAgencyFees

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The fee calculation (Art. 3) -/

/-- The hourly rate of the Annex, EUR 265 in cents. -/
def hourlyRateCents : Nat := 26500

/-- Art. 3(2): a processing fee is the hours spent times the hourly rate, plus the NSA
    costs. -/
def processingFee (hours rate nsaCosts : Nat) : Nat :=
  hours * rate + nsaCosts

/-- One hour at the Annex rate costs EUR 265. -/
theorem one_hour : processingFee 1 hourlyRateCents 0 = 26500 := rfl

/-- A larger number of hours never costs less. -/
theorem processingFee_mono {a b : Nat} (h : a ≤ b) (rate nsa : Nat) :
    processingFee a rate nsa ≤ processingFee b rate nsa := by
  unfold processingFee
  exact Nat.add_le_add_right (Nat.mul_le_mul_right rate h) nsa

/-- The fixed OSS fee of the five groups of Table A, in euro, all equal to 464. -/
def ossFees : List Nat := [464, 464, 464, 464, 464]

/-- Five groups. -/
theorem ossFees_count : ossFees.length = 5 := rfl

/-- All equal. -/
theorem ossFees_equal : ossFees.all (fun f => f == 464) = true := by decide

/-- The maximum is 464. -/
theorem ossFees_max : ossFees.foldl max 0 = 464 := by decide

/-- Art. 3(5): the 20 % SME reduction, in per cent of the fee kept, 80. -/
def smeKeptPercent : Nat := 80

/-- The reduced fee, truncated. -/
def smeFee (fee : Nat) : Nat :=
    fee * smeKeptPercent / 100

/-- A fee of EUR 1000 becomes EUR 800. -/
theorem sme_example : smeFee 1000 = 800 := rfl

/-- A larger fee gives a larger reduced fee. -/
theorem sme_mono {a b : Nat} (h : a ≤ b) : smeFee a ≤ smeFee b := by
  unfold smeFee
  exact Nat.div_le_div_right (Nat.mul_le_mul_right smeKeptPercent h)

/-- Art. 3(5): the SME proof is due within 1 month of the application. -/
def smeProofMonths : Nat := 1

/-- One month.
    -/
theorem sme_proof_one : smeProofMonths = 1 := rfl

/-! ## Estimates (Art. 4) -/

/-- Art. 4(2): the applicant is informed when the costs risk exceeding the estimate by
    more than 15 %. -/
def exceedsBy15 (actual estimate : Nat) : Bool :=
  decide (estimate * 115 < actual * 100)

/-- At exactly 15 % over, not more than 15 %. -/
theorem at_15 : exceedsBy15 11500 10000 = false := by decide

/-- One cent more, yes. -/
theorem above_15 : exceedsBy15 11501 10000 = true := by decide

/-- Art. 4(4): the procedure deadlines may be suspended for at most 10 working days. -/
def maxSuspensionWorkingDays : Nat := 10

/-- Ten days.
    -/
theorem suspension_ten : maxSuspensionWorkingDays = 10 := rfl

/-! ## Payment (Arts. 5 and 6) -/

/-- Art. 5(1) and (8): the invoice and the payment run on 60 calendar days. -/
def invoiceDays : Nat := 60

/-- Art. 5(3): the NSA statement is due within 30 calendar days. -/
def nsaStatementDays : Nat := 30

/-- The statement is due before the payment.
    -/
theorem statement_before_payment : nsaStatementDays < invoiceDays := by decide

/-- Art. 5(4a): the payment notice gives at least 10 calendar days. -/
def minimumNoticeDays : Nat := 10

/-- Art. 5(4a): the processing resumes if payment comes within 20 days, and the
    application may be rejected after. -/
def resumeOrReject (paidWithin20Days : Bool) : Bool :=
  paidWithin20Days

/-- Paid in time, resumed. -/
theorem resumed : resumeOrReject true = true := rfl

/-- Not paid, rejected. -/
theorem rejected : resumeOrReject false = false := rfl

/-- The notice is shorter than the payment window.
    -/
theorem notice_shorter : minimumNoticeDays < 20 := by decide

/-- Art. 6(2): the interest is the ECB rate plus 8 percentage points, in basis points. -/
def interestBp (ecbRateBp : Nat) : Nat :=
  ecbRateBp + 800

/-- The increase is 8 points. -/
theorem interest_increase : interestBp 200 = 1000 := rfl

/-- Art. 6(3): a bank guarantee may be required within 15 days. -/
def guaranteeDays : Nat := 15

/-- Fifteen days.
    -/
theorem guarantee_fifteen : guaranteeDays = 15 := rfl

/-! ## Appeal (Art. 7) -/

/-- Art. 7(2): the appeal fee is EUR 10 000 or the fee appealed, whichever is lower, in
    cents. -/
def appealFee (decisionFee : Nat) : Nat :=
  min decisionFee 1000000

/-- Never above EUR 10 000. -/
theorem appeal_le_cap (f : Nat) : appealFee f ≤ 1000000 := Nat.min_le_right _ _

/-- Never above the fee appealed. -/
theorem appeal_le_decision (f : Nat) : appealFee f ≤ f := Nat.min_le_left _ _

/-- For a large decision fee, the cap applies. -/
theorem appeal_cap {f : Nat} (h : 1000000 ≤ f) : appealFee f = 1000000 :=
  Nat.min_eq_right h

/-- For a small one, the decision fee applies. -/
theorem appeal_small {f : Nat} (h : f ≤ 1000000) : appealFee f = f :=
  Nat.min_eq_left h

/-- Art. 7(3): the appeal fee is payable within 30 days. -/
def appealPaymentDays : Nat := 30

/-- Thirty days.
    -/
theorem appeal_thirty : appealPaymentDays = 30 := rfl

/-! ## Indexation (Art. 10) -/

/-- Art. 10(1a): the Annex amounts are indexed from 1 January 2023 and every year after. -/
def indexedFrom (year : Nat) : Bool :=
  year ≥ 2023

/-- Not in 2022. -/
theorem not_2022 : indexedFrom 2022 = false := by decide

/-- From 2023. -/
theorem yes_2023 : indexedFrom 2023 = true := by decide

/-- And later. -/
theorem yes_2024 : indexedFrom 2024 = true := by decide

/-! ## Application (Art. 12) -/

/-- Art. 12: the Regulation applies from 16 February 2019. -/
def appliesFrom : Date := ⟨2019, 2, 16⟩

/-- Art. 12: entry on the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d none

/-- The entry is twenty days after publication. -/
theorem entry_offset (d : Date) : (entryOn d).toDays = d.toDays + 20 := twentieth_toDays d

/-- The application date is recorded as fixed by the article. -/
theorem appliesFrom_eq : appliesFrom = ⟨2019, 2, 16⟩ := rfl

end EuLaw.Institutions.RailAgencyFees
