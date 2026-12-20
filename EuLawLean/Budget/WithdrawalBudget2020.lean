import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# 2020 budget implementation in relation to the withdrawal of the United Kingdom:
Council Regulation (EU, Euratom) 2019/2234

Source: Council Regulation (EU, Euratom) 2019/2234 of 19 December 2019 on measures
concerning the implementation and financing of the general budget of the Union in 2020 in
relation to the withdrawal of the United Kingdom from the Union, OJ L 336, 30.12.2019,
p. 1, ELI <http://data.europa.eu/eli/reg/2019/2234/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the 2020 budget rules in relation to a withdrawal without agreement, without
  prejudice to the PEACE IV and Erasmus+ continuation Regulations.
* Art. 2: continuation of the eligibility of the United Kingdom and its persons and
  entities requires five conditions: the written contribution confirmation on 1 January
  2020 or within 7 calendar days after entry into force or application, the first payment
  on 20 January 2020 or within 20 calendar days, the written controls commitment, the
  absence of a cessation decision where the 2019 Regulation applied, and the Commission's
  decision. The first payment is 3,5 twelfths of the contribution, the rest split into
  instalments, one per full month to the end of 2020.
* Art. 3: continuation depends on the monthly instalments up to August 2020, the remaining
  ones on the first working day of September 2020, and no significant deficiencies. A
  failed condition leads to a cessation decision.
* Art. 4: the United Kingdom is eligible to the same extent as Member States, except for
  the 2020 direct payments scheme, the European Globalisation Fund and the Solidarity Fund.
* Art. 5: the United Kingdom is treated as a Member State, without a seat in the committees
  or expert groups other than monitoring ones.
* Art. 6: eligibility of actions relating to the United Kingdom where Member States
  receive the funds.
* Art. 7: the delegation and its one-month objection period, extended by one month.
* Art. 8: the urgency procedure for delegated acts.
* Art. 9: by derogation, the 2019 direct payments become eligible after the Art. 2(4)
  decision, unless a cessation decision is adopted.
* Art. 10: entry into force on the day following publication (30 December 2019, so
  31 December 2019), application from the day after the Treaties cease to apply, or no
  application where a withdrawal agreement has entered into force.

Assumptions: the formula of Art. 2(1)(a) is modelled as the set of its named components,
not computed. Not modelled: the amounts of the 2020 draft budget table 7.
-/

namespace EuLaw.Budget.WithdrawalBudget2020

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Eligibility conditions (Art. 2) -/

/-- Art. 2(1): the five conditions of continued eligibility. -/
def continuedEligibility (confirmedContribution firstPayment controlsAccepted
    noCessationDecision decisionAdopted : Bool) : Bool :=
  confirmedContribution && firstPayment && controlsAccepted && noCessationDecision &&
    decisionAdopted

/-- Without the contribution confirmation nothing continues. -/
theorem no_confirmation (b c d e : Bool) : continuedEligibility false b c d e = false := rfl

/-- Without the first payment nothing continues. -/
theorem no_first_payment (a c d e : Bool) : continuedEligibility a false c d e = false := by
  cases a <;> cases c <;> cases d <;> cases e <;> rfl

/-- A cessation decision blocks continuation even when everything else is met. -/
theorem cessation_blocks (a b c e : Bool) : continuedEligibility a b c false e = false := by
  cases a <;> cases b <;> cases c <;> cases e <;> rfl

/-- Without the Commission decision nothing continues. -/
theorem no_decision (a b c d : Bool) : continuedEligibility a b c d false = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

/-- All five together continue the eligibility. -/
theorem all_conditions : continuedEligibility true true true true true = true := rfl

/-- The two fixed deadlines in the article: 1 January 2020 for the confirmations and
    20 January 2020 for the payment. -/
def confirmationDate : Date := ⟨2020, 1, 1⟩
def paymentDate : Date := ⟨2020, 1, 20⟩

/-- The payment date is later. -/
theorem payment_later : confirmationDate.toDays < paymentDate.toDays := by decide

/-- The two day counts: 7 calendar days for the confirmations and 20 for the payment. -/
def confirmationDays : Nat := 7
def paymentDays : Nat := 20

/-- The payment window is the longer. -/
theorem payment_window_longer : confirmationDays < paymentDays := by decide

/-- A deadline is met from the fixed date or within the stated days after entry into
    force or application, whichever is later, so either route suffices. -/
def deadlineMet (byFixedDate withinDaysAfterEntry : Bool) : Bool :=
  byFixedDate || withinDaysAfterEntry

/-- Either route meets it. -/
theorem either_route (b : Bool) : deadlineMet true b = true := rfl

/-- Neither fails. -/
theorem neither_route : deadlineMet false false = false := rfl

/-- The first payment is 3,5 twelfths, i.e. 7 half-twelfths of 24. -/
def firstPaymentNumerator : Nat := 7
def firstPaymentDenominator : Nat := 24

/-- It is less than the whole contribution. -/
theorem first_payment_partial : firstPaymentNumerator < firstPaymentDenominator := by decide

/-- And more than a quarter. -/
theorem first_payment_above_quarter :
    firstPaymentDenominator < 4 * firstPaymentNumerator := by decide

/-- And less than a third. -/
theorem first_payment_below_third :
    3 * firstPaymentNumerator < firstPaymentDenominator := by decide

/-- The remaining instalments: one per full month from the first payment to the end of
    2020, the payment month not counting. -/
def instalments (firstPaymentMonth : Nat) : Nat :=
  12 - firstPaymentMonth

/-- A January payment leaves eleven instalments. -/
theorem instalments_january : instalments 1 = 11 := rfl

/-- A December payment leaves none. -/
theorem instalments_december : instalments 12 = 0 := rfl

/-- A later first payment never gives more instalments. -/
theorem instalments_mono {a b : Nat} (h : a ≤ b) : instalments b ≤ instalments a := by
  unfold instalments; omega

/-! ## Continuation and cessation (Art. 3) -/

/-- Art. 3(1): continuation needs the monthly payments, the remaining payment and no
    significant deficiency. -/
def eligibilityContinues (monthlyPaid remainingPaid noDeficiency : Bool) : Bool :=
  monthlyPaid && remainingPaid && noDeficiency

/-- All three continue it. -/
theorem all_continues : eligibilityContinues true true true = true := rfl

/-- A deficiency stops it. -/
theorem deficiency (a b : Bool) : eligibilityContinues a b false = false := by
  cases a <;> cases b <;> rfl

/-- Art. 3(2): from the entry into force of the cessation decision, eligibility stops. -/
def ceases (decisionInForce : Bool) : Bool :=
  decisionInForce

/-- After the decision. -/
theorem ceased : ceases true = true := rfl

/-- Before it. -/
theorem not_ceased : ceases false = false := rfl

/-- The alternative payment schedule deadline, 31 August 2020. -/
def scheduleDeadline : Date := ⟨2020, 8, 31⟩

/-- The September payment date, first working day of September 2020. -/
def remainingPaymentDate : Date := ⟨2020, 9, 1⟩

/-- The deadline precedes the payment it may change. -/
theorem schedule_before_payment : scheduleDeadline.toDays < remainingPaymentDate.toDays := by
  decide

/-! ## Participation (Art. 4) -/

/-- Art. 4: eligibility to the same extent as Member States, unless the scheme is the
    direct payments scheme, the Globalisation Fund or the Solidarity Fund. -/
def mayReceive (directPayments globalisationFund solidarityFund : Bool) : Bool :=
  !directPayments && !globalisationFund && !solidarityFund

/-- An ordinary action is open. -/
theorem ordinary_open : mayReceive false false false = true := rfl

/-- The direct payments scheme is closed. -/
theorem direct_payments_closed : mayReceive true false false = false := rfl

/-- The Globalisation Fund is closed. -/
theorem globalisation_closed : mayReceive false true false = false := rfl

/-- The Solidarity Fund is closed. -/
theorem solidarity_closed : mayReceive false false true = false := rfl

/-! ## Transitional provision (Art. 9) -/

/-- Art. 9: the 2019 direct payments become eligible after the Art. 2(4) decision, unless
    a Art. 3(2) decision is adopted. -/
def transitionalEligible (art2Decision art3Decision : Bool) : Bool :=
  art2Decision && !art3Decision

/-- With the first decision only, eligible. -/
theorem transitional_eligible : transitionalEligible true false = true := rfl

/-- With the cessation decision, not. -/
theorem transitional_blocked : transitionalEligible true true = false := rfl

/-- Without the first decision, not. -/
theorem transitional_not_yet : transitionalEligible false false = false := rfl

/-! ## Entry into force and application (Art. 10) -/

/-- Published on 30 December 2019 (OJ L 336). -/
def publishedOn : Date := ⟨2019, 12, 30⟩

/-- Art. 10: entry on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 31 December 2019. -/
theorem inForceOn_eq : inForceOn = ⟨2019, 12, 31⟩ := by decide

/-- The Regulation does not apply where a withdrawal agreement has entered into force. -/
def applies (withdrawalAgreementInForce : Bool) : Bool :=
  !withdrawalAgreementInForce

/-- Without an agreement it applies. -/
theorem applies_without_agreement : applies false = true := rfl

/-- With one, it does not. -/
theorem not_applies_with_agreement : applies true = false := rfl

end EuLaw.Budget.WithdrawalBudget2020
