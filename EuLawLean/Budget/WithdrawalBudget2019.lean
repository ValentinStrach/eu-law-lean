import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# 2019 budget implementation in relation to the withdrawal of the United Kingdom:
Council Regulation (EU, Euratom) 2019/1197

Source: Council Regulation (EU, Euratom) 2019/1197 of 9 July 2019 on measures concerning the
implementation and financing of the general budget of the Union in 2019 in relation to the
withdrawal of the United Kingdom from the Union, OJ L 189, 15.7.2019, p. 1, ELI
<http://data.europa.eu/eli/reg/2019/1197/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the rules on the 2019 budget in relation to the withdrawal, without prejudice to
  the PEACE IV and Erasmus+ continuation Regulations.
* Art. 2: continued eligibility of the United Kingdom (or its persons and entities) for
  2019 expenditure after withdrawal requires the written contribution confirmation by
  30 April 2019, the first payment by 13 May 2019, the written commitment to accept
  controls and audits by 30 April 2019, and the Commission's decision on the three
  conditions. The contribution is split into equal instalments, one per full month from
  withdrawal to the end of 2019.
* Art. 3: eligibility continues while the monthly instalments are paid up to August 2019,
  the remaining ones on the first working day of September 2019 (or another schedule told
  by 31 August 2019), and no significant deficiencies are found. A failed condition leads
  to a Commission decision from which the United Kingdom ceases to be eligible and Art. 5
  ceases to apply.
* Art. 4: the United Kingdom is eligible for calls to the same extent as Member States,
  except for contracts under Title VII implemented per their terms, the 2019 direct
  payments scheme, security-limited calls and financial operations (EFSI, EFSD).
* Art. 5: the United Kingdom is treated as a Member State but may not sit in management
  committees or expert groups, except monitoring committees.
* Art. 6: eligibility of actions relating to the United Kingdom where Member States
  receive the funds.
* Art. 7: delegation for an indeterminate period, one month objection period, extended by
  one month at the initiative of the Parliament or the Council.
* Art. 8: urgency procedure, immediate entry into force of the delegated acts.
* Art. 9: entry into force on the day following publication (15 July 2019, so 16 July
  2019), application from the day after the Treaties cease to apply, and no application
  where a withdrawal agreement has entered into force by then.

Assumptions: none. Not modelled: the amounts of the 2019 budget table 7 and the detailed
payment arithmetic of Art. 2(1)(b), which the Regulation itself states as a formula.
-/

namespace EuLaw.Budget.WithdrawalBudget2019

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Conditions of continued eligibility (Art. 2) -/

/-- Art. 2(1): continued eligibility requires the three conditions and the Commission
    decision confirming them. -/
def continuedEligibility (confirmedContribution firstPayment controlsAccepted
    decisionAdopted : Bool) : Bool :=
  confirmedContribution && firstPayment && controlsAccepted && decisionAdopted

/-- Without the contribution confirmation nothing continues. -/
theorem no_confirmation (b c d : Bool) : continuedEligibility false b c d = false := rfl

/-- Without the first payment nothing continues. -/
theorem no_first_payment (a c d : Bool) : continuedEligibility a false c d = false := by
  cases a <;> cases c <;> cases d <;> rfl

/-- Without the controls commitment nothing continues. -/
theorem no_controls (a b d : Bool) : continuedEligibility a b false d = false := by
  cases a <;> cases b <;> cases d <;> rfl

/-- Without the Commission decision nothing continues. -/
theorem no_decision (a b c : Bool) : continuedEligibility a b c false = false := by
  cases a <;> cases b <;> cases c <;> rfl

/-- All four together continue the eligibility. -/
theorem all_conditions : continuedEligibility true true true true = true := rfl

/-- The confirmation and controls deadlines (30 April 2019). -/
def confirmationDeadline : Date := ⟨2019, 4, 30⟩

/-- The first payment deadline (13 May 2019). -/
def firstPaymentDeadline : Date := ⟨2019, 5, 13⟩

/-- The payment deadline comes after the confirmation deadline. -/
theorem payment_after_confirmation :
    confirmationDeadline.toDays < firstPaymentDeadline.toDays := by decide

/-- The number of equal instalments: one per full month between the withdrawal date and the
    end of 2019, the withdrawal month not counting. -/
def instalments (withdrawalMonth : Nat) : Nat :=
  12 - withdrawalMonth

/-- A withdrawal in March 2019 gives nine instalments. -/
theorem instalments_march : instalments 3 = 9 := rfl

/-- A withdrawal at the end of 2019 gives none. -/
theorem instalments_december : instalments 12 = 0 := rfl

/-- A later withdrawal never gives more instalments. -/
theorem instalments_mono {a b : Nat} (h : a ≤ b) : instalments b ≤ instalments a := by
  unfold instalments; omega

/-- At most twelve. -/
theorem instalments_le_year (m : Nat) : instalments m ≤ 12 := by
  unfold instalments; omega

/-! ## Continuation and cessation (Art. 3) -/

/-- Art. 3(1): continuation needs the monthly payments, the remaining payment and no
    significant deficiency. -/
def eligibilityContinues (monthlyPaid remainingPaid noDeficiency : Bool) : Bool :=
  monthlyPaid && remainingPaid && noDeficiency

/-- Without the monthly payments it stops. -/
theorem no_monthly (b c : Bool) : eligibilityContinues false b c = false := rfl

/-- Without the remaining payment it stops. -/
theorem no_remaining (a c : Bool) : eligibilityContinues a false c = false := by
  cases a <;> cases c <;> rfl

/-- With a significant deficiency it stops. -/
theorem deficiency (a b : Bool) : eligibilityContinues a b false = false := by
  cases a <;> cases b <;> rfl

/-- All three continue it. -/
theorem all_continues : eligibilityContinues true true true = true := rfl

/-- Art. 3(2): from the entry into force of the Commission's decision, the United Kingdom
    ceases to be eligible and Art. 5 ceases to apply. -/
def ceases (decisionInForce : Bool) : Bool :=
  decisionInForce

/-- After the decision, it has ceased. -/
theorem ceased : ceases true = true := rfl

/-- Before it, not. -/
theorem not_ceased : ceases false = false := rfl

/-- The remaining payment date, first working day of September 2019 (or another schedule
    told by 31 August 2019). -/
def remainingPaymentDate : Date := ⟨2019, 9, 2⟩

/-- The alternative schedule deadline, 31 August 2019. -/
def scheduleDeadline : Date := ⟨2019, 8, 31⟩

/-- The deadline precedes the payment date it may change. -/
theorem schedule_before_payment : scheduleDeadline.toDays < remainingPaymentDate.toDays := by
  decide

/-! ## Participation and committees (Arts. 4 and 5) -/

/-- Art. 4: eligibility to the same extent as Member States, unless the participation is
    limited for security reasons or the operation is a financial one. -/
def mayParticipate (securityLimited financialOperation : Bool) : Bool :=
  !securityLimited && !financialOperation

/-- An ordinary call is open. -/
theorem ordinary_open : mayParticipate false false = true := rfl

/-- A security-limited call is not. -/
theorem security_closed : mayParticipate true false = false := rfl

/-- A financial operation is not. -/
theorem financial_closed : mayParticipate false true = false := rfl

/-- Art. 5: the United Kingdom may sit only in monitoring-like committees.
    -/
def maySitInCommittee (monitoring : Bool) : Bool :=
  monitoring

/-- In a monitoring committee, yes. -/
theorem monitoring_may : maySitInCommittee true = true := rfl

/-- In a management committee, no. -/
theorem management_may_not : maySitInCommittee false = false := rfl

/-! ## Delegation (Arts. 7 and 8) -/

/-- Art. 7(6): the objection period is one month, extended by one month at the initiative
    of the Parliament or the Council. -/
def objectionMonths (extended : Bool) : Nat :=
  if extended then 2 else 1

/-- One month by default. -/
theorem objection_one : objectionMonths false = 1 := rfl

/-- Two when extended. -/
theorem objection_two : objectionMonths true = 2 := rfl

/-! ## Entry into force and application (Art. 9) -/

/-- Published on 15 July 2019 (OJ L 189). -/
def publishedOn : Date := ⟨2019, 7, 15⟩

/-- Art. 9: entry on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 16 July 2019. -/
theorem inForceOn_eq : inForceOn = ⟨2019, 7, 16⟩ := by decide

/-- Art. 9: the Regulation does not apply where a withdrawal agreement has entered into
    force by the withdrawal date. -/
def applies (withdrawalAgreementInForce : Bool) : Bool :=
  !withdrawalAgreementInForce

/-- Without an agreement it applies. -/
theorem applies_without_agreement : applies false = true := rfl

/-- With one, it does not. -/
theorem not_applies_with_agreement : applies true = false := rfl

end EuLaw.Budget.WithdrawalBudget2019
