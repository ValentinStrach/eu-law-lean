import EuLawLean.Time.Reg1182_71
import EuLawLean.Competition.MergerProcedure

/-!
# Regulation (EU, Euratom) No 609/2014: making available the traditional, VAT and GNI-based own resources

## Sources

* Council Regulation (EU, Euratom) No 609/2014 of 26 May 2014 on the methods and procedure for
  making available the traditional, VAT and GNI-based own resources and on the measures to meet
  cash requirements (recast), OJ L 168, 7.6.2014, p. 39, CELEX 32014R0609, ELI
  <http://data.europa.eu/eli/reg/2014/609/oj>.
* Version used: consolidated version 02014R0609-20220503, retrieved from CELLAR on
  11 December 2026. It includes the two amending acts recorded by CELLAR: Council Regulation
  (EU, Euratom) 2016/804 of 17 May 2016 (M1) and Council Regulation (EU, Euratom) 2022/615 of
  5 April 2022 (M2, which among others introduced the 14-point cap of Art. 12(4) and (5), the
  review procedure of Art. 13b and the March due date of Art. 10b(5)). CELLAR records no later
  amending act.
* The consolidated text still refers to Decision 2014/335/EU, Euratom for the own resources and
  for the collection costs (Art. 1, Art. 10(1)); Art. 12(1) already refers to Decision
  2020/2053. The plastic packaging waste own resource does not appear in this text, so it is not
  modelled here. The collection-cost rate is set by the Own Resources Decision, not by this
  Regulation, and is a parameter (`collectionCostBp`).
* Working days use `EuLaw.Time.Reg1182_71.nextWorkingDay` and
  `EuLaw.Competition.MergerProcedure.addWorkingDays`; the list of holidays is an input.
* Court of Justice: judgment of 8 March 2022, Commission v United Kingdom, C-213/19,
  EU:C:2022:167 (operative part read on CELLAR): failing to enter in the accounts the correct
  amounts of customs duties and to make available the correct amount of traditional own
  resources infringed, among others, Arts. 2, 6, 9, 10, 12 and 13 of this Regulation (as amended
  by 2016/804). Its grounds recall that an established entitlement not yet recovered and without
  security goes to the separate ("B") account of Art. 6(3) and that any delay in the entry in
  the Art. 9 account gives rise to interest (Art. 12(1)). See `account` and `interestDays`.

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: the Regulation covers the resources of Art. 2(1)(a), (b) and (c) of Decision
  2014/335: traditional, VAT-based and GNI-based own resources.
* Art. 2: establishment of traditional own resources when the customs conditions on entry in
  the accounts and notification of the debtor are met; date = entry in the accounting ledgers;
  sugar levies: date of notification, failing that the date the Member State establishes the
  amounts; disputed cases: first administrative decision, or the calculation following judicial
  proceedings if brought first; corrections (Art. 2(4)).
* Art. 3: supporting documents kept at least three calendar years from the end of the year
  concerned; GNI statistical and VAT base documents until 30 November of the fourth year after
  the financial year; documents for financial follow-up within two months after a settlement.
* Art. 5: uniform GNI rate covers the part of the budget not financed by other revenue.
* Art. 6(2): the accounting month ends no earlier than 1 p.m. on the last working day.
* Art. 6(3): entry at the latest on the first working day after the 19th day of the second
  month following the month of establishment; separate accounts for amounts not recovered and
  without security (optional for secured but challenged amounts); twelfths recorded on the first
  working day of each month; sugar entitlements in the A account with a possible correction.
* Art. 6(4): monthly statement of the A account, quarterly statement of the separate accounts.
* Art. 7: no corrections to the monthly statements of a year after 31 December of the third
  following year, except on points notified before that date.
* Art. 8: corrections of establishments recorded according to their own date.
* Art. 9(1): negative interest compensated at the latest on the first working day of the second
  month after it is applied. Art. 9(2): credit advice on the day of crediting, statement at the
  latest on the second working day after. Art. 9(2a): four-month cash forecast.
* Art. 10(1): traditional own resources, after deduction of collection costs, entered at the
  latest on the first working day following the 19th day of the second month following the
  month of establishment, or of recovery for separate-account entitlements. Art. 10(2): entry
  brought forward by one month on information of the 15th, offset the next month.
* Art. 10a(1): VAT and GNI resources credited on the first working day of each month, one
  twelfth of the budget totals. Art. 10a(2): EAGF advances up to two months in the first quarter,
  ESIF advances up to an additional half twelfth in the first six months, at most two additional
  twelfths in one month, at most one twelfth per month after six months; notice two weeks before
  (six weeks for the intention of an ESIF advance); advances requested by a Member State with
  seven working days' notice and Commission authorisation. Art. 10a(3) and (5): readjustment at
  the first entry after adoption if adopted before the 16th, otherwise at the second.
  Art. 10a(5): provisional twelfths if the budget is not adopted two weeks before the January
  entry.
* Art. 10b: VAT balance with the base capped at a percentage of GNI; GNI balance; changes to GNI
  not taken into account after 30 November of the fourth year following the financial year
  except notified points; net amount = own adjustment minus GNI share of the total; information
  before 1 February, entry on the first working day of March of the following year.
* Art. 11: opt-out adjustment = expenditure (without third-country financing) times the GNI
  share of the Member State; financed by participants by GNI scale; credited on the first
  working day of December.
* Art. 12: interest on any delay; for traditional own resources from the due date to payment,
  none for five years from establishment for amounts properly kept in the separate accounts;
  for VAT and GNI only the four listed delays; recovery of interest below EUR 1 000 waived; rate
  = main refinancing rate (at least 0 %) on the first day of the month of the due date plus
  2.5 points, plus 0.25 point per month of delay, total increase at most 14 points (for interest
  not communicated before 3 May 2022), applied to the whole period.
* Art. 13: release for force majeure, reasons not attributable, errors without influence on
  irrecoverability; optional release for deferral in a criminal investigation; deemed
  irrecoverable after five years; report for amounts above EUR 100 000 within three months;
  Commission comments within three months, extendable once by three.
* Art. 13a: payment under reservation interrupts the interest period.
* Art. 13b: review request within six months; comments within three months, extendable once by
  three; procedure ends at the latest two years after the request.
* Art. 14: drawing on the accounts, excess drawing within the budget, loan-default exception,
  division of the remaining assets in proportion to estimated revenue.
* Art. 15: payment orders executed within three working days of receipt; statement by the second
  working day after each transaction.
* Art. 17: old interest rate for due dates before 1 December 2004.
* Arts. 18 and 19: repeal of Regulation 1150/2000 from 1 January 2014; application from
  1 January 2014.

## Assumptions

* Art. 2(3): "if this occurs first" is read as a strict comparison: the judicial calculation
  date applies only when proceedings were brought strictly before the first decision.
* Art. 6(3) second subparagraph: an entitlement secured and not challenged stays in the A
  account; the option for secured and challenged amounts is a Boolean input.
* Art. 10a(2): "bring forward by up to 2 months ... the entry of one-twelfth, or a fraction
  thereof" is read as up to two additional twelfths in one month of the first quarter.
* Art. 10a(3) and (5): the "first entry following adoption" is the first monthly due date
  strictly after the day of adoption.
* Art. 10a(2) eighth subparagraph: "at least 7 working days' prior notice" means the advance
  payment is made no earlier than the seventh working day after the notice.
* Art. 11(3): the December credit is that of the year in which the Commission calculates the
  adjustment (the year following the financial year).
* Arts. 12(1) and 13(2): when part payments have been received, the five years start from the
  last part payment if it is later than the establishment or final decision.
* Art. 12(4) and (5): "months of delay" is an input; the day-count basis of the interest amount
  (not set by the text) is a parameter. Interest communicated before 3 May 2022 falls under the
  earlier text, not read in this run, and is outside the model (`none`).
* "Working day" is not defined by the Regulation; the holidays are an input list.
-/

namespace EuLaw.Budget.OwnResourcesAvailability

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Competition.MergerProcedure (addWorkingDays)

/-! ## Art. 1: subject matter -/

/-- Art. 1: the own resources whose making available this Regulation governs (Art. 2(1)(a), (b)
    and (c) of Decision 2014/335/EU, Euratom). -/
inductive Resource where
  /-- Traditional own resources (customs duties, sugar levies). -/
  | traditional
  /-- VAT-based own resource. -/
  | vat
  /-- GNI-based own resource. -/
  | gni
  deriving DecidableEq, Repr

/-- Art. 10a: the VAT and GNI-based resources are paid in monthly twelfths. -/
def Resource.paidInTwelfths : Resource → Bool
  | .traditional => false
  | _ => true

/-! ## Months and working days (helpers) -/

/-- Helper for Arts. 6, 9, 10, 10a: a calendar month. -/
structure Month where
  /-- Year. -/
  year : Nat
  /-- Month, 1 to 12. -/
  month : Nat
  deriving DecidableEq, Repr

/-- Helper for Art. 10(1): the month containing a date. -/
def Month.ofDate (d : Date) : Month := ⟨d.year, d.month⟩

/-- Helper for Art. 10(1): linear index of a month. -/
def Month.index (m : Month) : Nat := m.year * 12 + (m.month - 1)

/-- Helper for Art. 10(1): the `k`-th month following `m`. -/
def Month.plus (m : Month) (k : Nat) : Month :=
  let idx := m.index + k
  ⟨idx / 12, idx % 12 + 1⟩

/-- Helper for Art. 10a(3): the following month. -/
def Month.next (m : Month) : Month := m.plus 1

/-- Helper for Art. 10(1): day `d` of month `m`. -/
def Month.day (m : Month) (d : Nat) : Date := ⟨m.year, m.month, d⟩

/-- Helper for Art. 10(1): `plus` adds `k` to the index of a well-formed month. -/
theorem Month.index_plus (m : Month) (h1 : 1 ≤ m.month) (k : Nat) :
    (m.plus k).index = m.index + k := by
  unfold Month.plus Month.index; simp only; omega

/-- Helper for Art. 10(1): `plus` keeps the month between 1 and 12. -/
theorem Month.plus_month (m : Month) (k : Nat) :
    1 ≤ (m.plus k).month ∧ (m.plus k).month ≤ 12 := by
  unfold Month.plus; simp only; omega

/-- Helper for Art. 10(1): every month has at least 19 days. -/
theorem nineteen_le_daysInMonth (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    19 ≤ daysInMonth y m := by
  unfold daysInMonth
  split
  · split <;> omega
  · split
    · omega
    · split <;> omega

/-- Helper for Art. 10(1): the 19th day of a well-formed month is a valid date. -/
theorem day19_valid (m : Month) (hy : 1 ≤ m.year) (h1 : 1 ≤ m.month) (h2 : m.month ≤ 12) :
    (m.day 19).Valid := by
  have := nineteen_le_daysInMonth m.year m.month h1 h2
  unfold Month.day Date.Valid; simp only; omega

/-- Helper for Arts. 6(3), 9, 10: the first working day on or after `d`. -/
def firstWorkingDayFrom (hol : List Date) (d : Date) : Date :=
  Date.ofDays (nextWorkingDay hol d.toDays)

/-- Helper for Art. 10(1): the first working day strictly after `d`. -/
def firstWorkingDayAfter (hol : List Date) (d : Date) : Date :=
  Date.ofDays (nextWorkingDay hol (d.toDays + 1))

/-- Helper for Arts. 6(3), 10a(1): the first working day of a month. -/
def firstWorkingDayOf (hol : List Date) (m : Month) : Date :=
  firstWorkingDayFrom hol (m.day 1)

/-- Helper for Arts. 9(2), 10a(2), 15: the `k`-th working day after `d`. -/
def workingDaysAfter (hol : List Date) (d : Date) (k : Nat) : Date :=
  Date.ofDays (addWorkingDays hol d.toDays k)

/-! ## Art. 2: establishment of traditional own resources -/

/-- Art. 2(2): the kinds of traditional own resources, which fix the date of establishment. -/
inductive TorKind where
  /-- Customs duties: date of entry in the accounting ledgers (first subparagraph). -/
  | customs
  /-- Sugar levies with an explicit notification (second subparagraph). -/
  | sugarNotified
  /-- Sugar levies without explicit notification: date the Member State establishes the
      amounts due (third subparagraph). -/
  | sugarOther
  deriving DecidableEq, Repr

/-- Art. 2(2): the dates relevant to the establishment of an entitlement. -/
structure EstablishmentFacts where
  /-- Kind of resource. -/
  kind : TorKind
  /-- Date of entry in the accounting ledgers under the customs regulations. -/
  ledgerEntry : Date
  /-- Date of notification under the sugar regulations. -/
  sugarNotification : Date
  /-- Date the Member State established the amounts due by the debtors. -/
  memberStateEstablishment : Date
  deriving Repr

/-- Art. 2(2): the date of establishment in undisputed cases. -/
def establishmentDate (f : EstablishmentFacts) : Date :=
  match f.kind with
  | .customs => f.ledgerEntry
  | .sugarNotified => f.sugarNotification
  | .sugarOther => f.memberStateEstablishment

/-- Art. 2(1): the entitlement is established once the customs conditions on its entry in the
    accounts and on the notification of the debtor are met. -/
def established (entryConditionsMet debtorNotified : Bool) : Bool :=
  entryConditionsMet && debtorNotified

/-- Art. 2(3): a disputed case. -/
structure Dispute where
  /-- Date of the first administrative decision notifying the debtor, if any. -/
  firstDecision : Option Date
  /-- Date judicial proceedings were brought, if any. -/
  proceedingsBrought : Option Date
  /-- Date of the calculation made following the initiation of judicial proceedings. -/
  calculationAfterProceedings : Date
  deriving Repr

/-- Art. 2(3): the date of establishment in disputed cases: the first administrative decision,
    or the calculation following judicial proceedings if those were brought first. -/
def disputedEstablishment (d : Dispute) : Option Date :=
  match d.firstDecision, d.proceedingsBrought with
  | some dec, some pr =>
      if pr.toDays < dec.toDays then some d.calculationAfterProceedings else some dec
  | some dec, none => some dec
  | none, some _ => some d.calculationAfterProceedings
  | none, none => none

/-- Art. 2(3): with a decision and no judicial proceedings, the decision date governs. -/
theorem disputed_decision_only (dec c : Date) :
    disputedEstablishment ⟨some dec, none, c⟩ = some dec := rfl

/-- Art. 2(3): without either event the entitlement is not yet deemed calculable. -/
theorem disputed_none (c : Date) : disputedEstablishment ⟨none, none, c⟩ = none := rfl

/-! ## Art. 3: conservation of supporting documents -/

/-- Art. 3, first paragraph: documents on establishment and making available are kept at least
    until the end of the third calendar year after the year they refer to. -/
def keepUntil (year : Nat) : Date := ⟨year + 3, 12, 31⟩

/-- Art. 3, second paragraph: GNI statistical and VAT base documents are kept until 30 November
    of the fourth year following the financial year. -/
def keepStatisticalUntil (financialYear : Nat) : Date := ⟨financialYear + 4, 11, 30⟩

/-- Art. 3, fourth paragraph: after a settlement by agreement or by the Court of Justice, the
    documents for financial follow-up are sent within two months. -/
def followUpDeadline (settlement : Date) : Date := settlement.addMonths 2

/-- Art. 3: the statistical documents are kept longer than the general ones. -/
theorem keepStatistical_later (y : Nat) : (keepUntil y).key < (keepStatisticalUntil y).key := by
  unfold keepUntil keepStatisticalUntil Date.key; simp only; omega

/-! ## Art. 5: uniform GNI rate -/

/-- Art. 5: the amount the GNI resource must cover: the budget not financed by the traditional
    and VAT resources, supplementary research programme contributions and other revenue. -/
def gniCall (expenditure traditional vatRes research other : Nat) : Nat :=
  expenditure - (traditional + vatRes + research + other)

/-- Art. 5: with the uniform rate, a Member State's GNI contribution, scaled by total GNI
    (the rate is `gniCall / totalGni`, with as many decimals as needed). -/
def gniContributionScaled (call gniMs : Nat) : Nat := call * gniMs

/-- Art. 5: the GNI call fully covers the residual expenditure when the other revenue does not
    exceed it. -/
theorem gniCall_covers (e t v r o : Nat) (h : t + v + r + o ≤ e) :
    gniCall e t v r o + (t + v + r + o) = e := by
  unfold gniCall; omega

/-! ## Art. 6: accounts -/

/-- Art. 6(3): the two accounts: the A account (first subparagraph) and the separate accounts
    ("B account", second subparagraph). -/
inductive Account where
  /-- Accounts of the first subparagraph of Art. 6(3). -/
  | a
  /-- Separate accounts of the second subparagraph of Art. 6(3). -/
  | b
  deriving DecidableEq, Repr

/-- Art. 6(3): the facts deciding the account. -/
structure AccountFacts where
  /-- The entitlement has been recovered. -/
  recovered : Bool
  /-- Security has been provided. -/
  securityProvided : Bool
  /-- The secured entitlement has been challenged and might change. -/
  challenged : Bool
  /-- The Member State chooses the separate account for secured and challenged amounts. -/
  memberStateOption : Bool
  /-- Sugar levies not recovered in time, corrected into the separate account (fourth
      subparagraph). -/
  sugarCorrected : Bool := false
  deriving Repr

/-- Art. 6(3): the account in which an established entitlement is entered. Unrecovered
    entitlements without security go to the B account (see C-213/19); secured and challenged
    ones may go there at the Member State's option. -/
def account (f : AccountFacts) : Account :=
  if f.recovered then .a
  else if !f.securityProvided then .b
  else if f.challenged && f.memberStateOption then .b
  else if f.sugarCorrected then .b
  else .a

/-- Art. 6(3): an unrecovered, unsecured entitlement always goes to the B account. -/
theorem unsecured_b (f : AccountFacts) (h1 : f.recovered = false) (h2 : f.securityProvided = false) :
    account f = .b := by
  simp [account, h1, h2]

/-- Art. 6(3): a recovered entitlement always goes to the A account. -/
theorem recovered_a (f : AccountFacts) (h : f.recovered = true) : account f = .a := by
  simp [account, h]

/-- Art. 6(3), Art. 10(1): the deadline for entry in the A account and for making traditional own
    resources available: the first working day after the 19th day of the second month following
    the month of `d` (the month of establishment, or of recovery for the B account). -/
def secondMonthDeadline (hol : List Date) (d : Date) : Date :=
  firstWorkingDayAfter hol (((Month.ofDate d).plus 2).day 19)

/-- Art. 6(2): the last working day of a month, searching backwards with fuel. -/
def prevWorkingDay (hol : List Date) : Nat → Nat → Nat
  | 0, n => n
  | f + 1, n => if isWorkingDay hol n then n else prevWorkingDay hol f (n - 1)

/-- Art. 6(2): the last working day of month `m` (a day number). -/
def lastWorkingDay (hol : List Date) (m : Month) : Nat :=
  prevWorkingDay hol 31 (m.day (daysInMonth m.year m.month)).toDays

/-- Art. 6(2): a Member State may close the accounting month `m` at day `d` and hour `hour` only
    from 1 p.m. on the last working day of the month. -/
def mayCloseMonth (hol : List Date) (m : Month) (d : Date) (hour : Nat) : Bool :=
  lastWorkingDay hol m < d.toDays || (d.toDays == lastWorkingDay hol m && 13 ≤ hour)

/-- Art. 6(4): the statements sent to the Commission. -/
inductive Statement where
  /-- Monthly statement of the A account (point (a)). -/
  | monthly
  /-- Quarterly statement of the separate accounts (point (b)). -/
  | quarterly
  deriving DecidableEq, Repr

/-- Art. 6(4): the statement covering each account. -/
def Account.statement : Account → Statement
  | .a => .monthly
  | .b => .quarterly

/-! ## Art. 7: accounting corrections -/

/-- Art. 7: the last day for corrections to the monthly statements of `year`. -/
def correctionCutoff (year : Nat) : Date := ⟨year + 3, 12, 31⟩

/-- Art. 7: a correction made on `d` to the statements of `year` is allowed unless it comes after
    the cut-off on a point not notified before it. -/
def correctionAllowed (year : Nat) (d : Date) (notifiedBefore : Bool) : Bool :=
  notifiedBefore || decide (d.toDays ≤ (correctionCutoff year).toDays)

/-- Art. 7: a notified point may always be corrected. -/
theorem correction_notified (y : Nat) (d : Date) : correctionAllowed y d true = true := by
  simp [correctionAllowed]

/-! ## Art. 8: corrections of establishments -/

/-- Art. 8: corrections under Art. 2(4) are added to or subtracted from the total of established
    entitlements. -/
def correctedTotal (total : Int) (corrections : List Int) : Int := total + corrections.sum

/-- Art. 8: a correction is recorded according to its own date, so its deadline is that of an
    entitlement established on the date of the correction. -/
def correctionDeadline (hol : List Date) (correctionDate : Date) : Date :=
  secondMonthDeadline hol correctionDate

/-! ## Art. 9: treasury and accounting arrangements -/

/-- Art. 9(1): the account chosen by the Member State. -/
inductive CreditAccount where
  /-- Point (a): account with the Member State's treasury. -/
  | treasury
  /-- Point (b): account with the national central bank. -/
  | centralBank
  /-- Point (c): central account in a public financial institution chosen by the Commission. -/
  | central
  deriving DecidableEq, Repr

/-- Art. 9(1), third subparagraph: accounts (a) and (b) are kept in national currency, free of
    charge and interest. -/
def CreditAccount.freeOfCharge : CreditAccount → Bool
  | .central => false
  | _ => true

/-- Art. 9(1), third and fourth subparagraphs: negative interest applied in a month must be
    compensated at the latest on the first working day of the second month following. -/
def negativeInterestDeadline (hol : List Date) (applied : Date) : Date :=
  firstWorkingDayOf hol ((Month.ofDate applied).plus 2)

/-- Art. 9(2)(b): the statement of account is due at the latest on the second working day after
    the crediting. -/
def statementDeadline (hol : List Date) (credited : Date) : Date :=
  workingDaysAfter hol credited 2

/-- Art. 9(2a): the Commission's monthly forecast covers the following four months. -/
def forecastMonths : Nat := 4

/-! ## Art. 10: traditional own resources -/

/-- Art. 10(1): collection costs retained under Art. 2(3) of the Own Resources Decision, with the
    rate in basis points as a parameter (the rate is not set by this Regulation). -/
def collectionCosts (gross collectionCostBp : Nat) : Nat := gross * collectionCostBp / 10000

/-- Art. 10(1): the amount entered after deduction of collection costs. -/
def netTraditional (gross collectionCostBp : Nat) : Nat :=
  gross - collectionCosts gross collectionCostBp

/-- Art. 10(1): collection costs never exceed the gross amount when the rate is at most 100 %. -/
theorem collectionCosts_le (g r : Nat) (h : r ≤ 10000) : collectionCosts g r ≤ g := by
  unfold collectionCosts
  have : g * r ≤ g * 10000 := Nat.mul_le_mul_left g h
  have h2 : g * r / 10000 ≤ g * 10000 / 10000 := Nat.div_le_div_right this
  rw [Nat.mul_div_cancel g (by decide)] at h2
  exact h2

/-- Art. 10(1): collection costs and the net amount add up to the gross amount. -/
theorem net_add_costs (g r : Nat) (h : r ≤ 10000) :
    netTraditional g r + collectionCosts g r = g := by
  have := collectionCosts_le g r h
  unfold netTraditional; omega

/-- Art. 10(1): the net amount entered never exceeds the gross entitlement. -/
theorem net_le_gross (g r : Nat) : netTraditional g r ≤ g := Nat.sub_le _ _

/-- Art. 10(1): the deadline for making a traditional own resource available: second-month rule
    from the month of establishment (A account) or of recovery (B account). -/
def torDeadline (hol : List Date) (acc : Account) (establishedOn recoveredOn : Date) : Date :=
  match acc with
  | .a => secondMonthDeadline hol establishedOn
  | .b => secondMonthDeadline hol recoveredOn

/-- Art. 10(1): the deadline falls strictly after the 19th day of the second month following. -/
theorem secondMonthDeadline_after (hol : List Date) (d : Date) :
    (((Month.ofDate d).plus 2).day 19).toDays < (secondMonthDeadline hol d).toDays := by
  unfold secondMonthDeadline firstWorkingDayAfter
  rw [(Date.ofDays_spec _).2]
  have := le_nextWorkingDay hol ((((Month.ofDate d).plus 2).day 19).toDays + 1)
  omega

/-- Art. 10(1): the deadline is a working day. -/
theorem secondMonthDeadline_working (hol : List Date) (d : Date) :
    isWorkingDay hol (secondMonthDeadline hol d).toDays = true := by
  unfold secondMonthDeadline firstWorkingDayAfter
  rw [(Date.ofDays_spec _).2]
  exact nextWorkingDay_isWorking hol _

/-- Helper for Art. 10(1): the month `k` months later of a date has a positive year. -/
theorem Month.plus_year_pos (m : Month) (hy : 1 ≤ m.year) (k : Nat) : 1 ≤ (m.plus k).year := by
  unfold Month.plus Month.index; simp only; omega

/-- Helper for Art. 10(1): the 19th day of the second following month is a valid date. -/
theorem day19_plus_valid {d : Date} (hd : d.Valid) :
    (((Month.ofDate d).plus 2).day 19).Valid := by
  have hm := Month.plus_month (Month.ofDate d) 2
  exact day19_valid _ (Month.plus_year_pos _ hd.1 2) hm.1 hm.2

/-- Helper for Art. 10(1): the deadline is later than the event itself. -/
theorem secondMonthDeadline_later (hol : List Date) {d : Date} (hd : d.Valid) :
    d.toDays < (secondMonthDeadline hol d).toDays := by
  have hk : d.key < (((Month.ofDate d).plus 2).day 19).key := by
    have h2 := hd.2.1
    have h3 := hd.2.2.1
    have h5 := hd.2.2.2.2
    have := daysInMonth_le d.year d.month
    unfold Date.key Month.day Month.plus Month.index Month.ofDate
    simp only
    omega
  have := Date.toDays_lt_of_key_lt hd (day19_plus_valid hd) hk
  have := secondMonthDeadline_after hol d
  omega

/-- Art. 10(1): a later establishment never gives an earlier deadline. -/
theorem secondMonthDeadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : secondMonthDeadline hol a ≤ secondMonthDeadline hol b := by
  have hk := Date.key_le_of_toDays_le ha hb h
  have hkey : (((Month.ofDate a).plus 2).day 19).key ≤ (((Month.ofDate b).plus 2).day 19).key := by
    have a2 := ha.2.1
    have a3 := ha.2.2.1
    have a4 := ha.2.2.2.1
    have a5 := ha.2.2.2.2
    have b2 := hb.2.1
    have b3 := hb.2.2.1
    have b4 := hb.2.2.2.1
    have b5 := hb.2.2.2.2
    have := daysInMonth_le a.year a.month
    have := daysInMonth_le b.year b.month
    have hidx : a.year * 12 + (a.month - 1) ≤ b.year * 12 + (b.month - 1) := by
      unfold Date.key at hk; omega
    unfold Date.key Month.day Month.plus Month.index Month.ofDate
    simp only
    generalize a.year * 12 + (a.month - 1) = ia at hidx ⊢
    generalize b.year * 12 + (b.month - 1) = ib at hidx ⊢
    omega
  have hd := Date.toDays_le_of_key_le (day19_plus_valid ha) (day19_plus_valid hb) hkey
  show (secondMonthDeadline hol a).toDays ≤ (secondMonthDeadline hol b).toDays
  unfold secondMonthDeadline firstWorkingDayAfter
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  exact nextWorkingDay_mono hol (by omega)

/-- Art. 10(1): for the B account the deadline runs from recovery, so it is never earlier than
    the A-account deadline when recovery follows establishment. -/
theorem b_deadline_not_earlier (hol : List Date) {e r : Date} (he : e.Valid) (hr : r.Valid)
    (h : e ≤ r) : torDeadline hol .a e r ≤ torDeadline hol .b e r :=
  secondMonthDeadline_mono hol he hr h

/-- Art. 10(2): an entry brought forward by one month is offset by a negative entry of the same
    amount the following month. -/
def entryAfterAdvance (regular advanced : Int) : Int := regular - advanced

/-- Art. 10(2): the advance and the adjusted entry together equal the regular entry. -/
theorem advance_neutral (regular advanced : Int) :
    advanced + entryAfterAdvance regular advanced = regular := by
  unfold entryAfterAdvance; omega

/-- Art. 10(2): an advance may only concern resources other than VAT and GNI. -/
def advanceAllowedFor (r : Resource) : Bool := !r.paidInTwelfths

/-- Art. 10(2): the advance is based on the information available on the 15th of the month. -/
def advanceInformationDate (m : Month) : Date := m.day 15

/-! ## Art. 10a: VAT and GNI-based own resources -/

/-- Art. 10a(1): one twelfth of the budget total (amounts in cents, rounded down). -/
def twelfth (budgetTotal : Nat) : Nat := budgetTotal / 12

/-- Art. 10a(1), Art. 6(3): the due date of the twelfth of month `m`. -/
def twelfthDueDate (hol : List Date) (m : Month) : Date := firstWorkingDayOf hol m

/-- Art. 10a(1): twelve twelfths never exceed the budget total. -/
theorem twelve_twelfths_le (t : Nat) : 12 * twelfth t ≤ t := by
  unfold twelfth; omega

/-- Art. 10a(1): conversion into national currency with the exchange rate (national units per
    euro, in millionths) of the last day of quotation of the preceding year. -/
def toNational (euroCents rateMillionths : Nat) : Nat := euroCents * rateMillionths / 1000000

/-- Art. 10a(2): an advance requested by the Commission for one month. -/
structure AdvanceRequest where
  /-- Month of the financial year (1 to 12). -/
  month : Nat
  /-- One twelfth of the VAT and GNI resources (cents). -/
  twelfth : Nat
  /-- Amount brought forward for EAGF needs (first subparagraph). -/
  eagf : Nat
  /-- Amount brought forward for ESIF needs (second subparagraph). -/
  esif : Nat
  deriving Repr

/-- Art. 10a(2), first to fourth subparagraphs: the limits on advances: EAGF up to two twelfths
    in the first quarter; ESIF up to half a twelfth in the first six months; at most two
    additional twelfths in one month; none after the first six months. -/
def AdvanceRequest.withinLimits (r : AdvanceRequest) : Bool :=
  (r.eagf == 0 || r.month ≤ 3) && r.eagf ≤ 2 * r.twelfth &&
  (r.esif == 0 || r.month ≤ 6) && 2 * r.esif ≤ r.twelfth &&
  r.eagf + r.esif ≤ 2 * r.twelfth

/-- Art. 10a(2): the monthly entry requested, regular twelfth plus advances. -/
def AdvanceRequest.entry (r : AdvanceRequest) : Nat := r.twelfth + r.eagf + r.esif

/-- Art. 10a(2), third subparagraph: a lawful request never exceeds three twelfths in a month. -/
theorem entry_le_three_twelfths (r : AdvanceRequest) (h : r.withinLimits = true) :
    r.entry ≤ 3 * r.twelfth := by
  unfold AdvanceRequest.withinLimits at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  unfold AdvanceRequest.entry; omega

/-- Art. 10a(2), fourth subparagraph: after the first six months a lawful request is one twelfth. -/
theorem entry_after_six_months (r : AdvanceRequest) (h : r.withinLimits = true)
    (hm : 6 < r.month) : r.entry = r.twelfth := by
  unfold AdvanceRequest.withinLimits at h
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq] at h
  unfold AdvanceRequest.entry; omega

/-- Art. 10a(2), fourth subparagraph: the year's entries stay within the budget amount. -/
def withinBudget (entries : List Nat) (budgetTotal : Nat) : Bool := entries.sum ≤ budgetTotal

/-- Art. 10a(2), fifth subparagraph: the Commission notifies a requested advance at least two
    weeks before the entry. -/
def advanceNoticeOk (notice entry : Date) : Bool := notice.toDays + 14 ≤ entry.toDays

/-- Art. 10a(2), sixth subparagraph: the intention to request an ESIF advance is announced at
    least six weeks before the entry. -/
def esifIntentionOk (intention entry : Date) : Bool := intention.toDays + 42 ≤ entry.toDays

/-- Art. 10a(2), eighth subparagraph: an advance requested by a Member State needs Commission
    authorisation and seven working days' prior notice. -/
def memberStateAdvanceOk (hol : List Date) (notice payment : Date) (authorised : Bool) : Bool :=
  authorised && decide ((workingDaysAfter hol notice 7).toDays ≤ payment.toDays)

/-- Art. 10a(2): without authorisation a Member State may not pay in advance. -/
theorem memberStateAdvance_needs_authorisation (hol : List Date) (n p : Date) :
    memberStateAdvanceOk hol n p false = false := rfl

/-- Art. 10a(3) and (5): the first monthly entry strictly after `d`. -/
def firstEntryAfter (hol : List Date) (d : Date) : Month :=
  let m := Month.ofDate d
  if d.toDays < (twelfthDueDate hol m).toDays then m else m.next

/-- Art. 10a(3) and (5): the month of the entry with which a readjustment is made after the
    adoption of a (amending) budget: the first entry following adoption if adopted before the
    16th, otherwise the second. -/
def readjustmentMonth (hol : List Date) (adoption : Date) : Month :=
  let f := firstEntryAfter hol adoption
  if adoption.day < 16 then f else f.next

/-- Art. 10a(3): adoption on or after the 16th postpones the readjustment by one entry. -/
theorem readjustment_late (hol : List Date) (d : Date) (h : 16 ≤ d.day) :
    readjustmentMonth hol d = (firstEntryAfter hol d).next := by
  unfold readjustmentMonth; simp only; rw [ite_eq_right_iff.mpr (fun h' => absurd h' (by omega))]

/-- Art. 10a(4): the January twelfths are based on the draft budget and adjusted with the entry
    for the following month (February). -/
def januaryAdjustmentMonth (budgetYear : Nat) : Month := ⟨budgetYear, 2⟩

/-- Art. 10a(4): January rates of exchange are those of the first quotation day after
    15 December of the preceding year. -/
def januaryRateAfter (budgetYear : Nat) : Date := ⟨budgetYear - 1, 12, 15⟩

/-- Art. 10a(5): provisional twelfths of the last adopted budget apply when the budget has not
    been finally adopted at the latest two weeks before the January entry. -/
def provisionalTwelfths (hol : List Date) (budgetYear : Nat) (adopted : Option Date) : Bool :=
  match adopted with
  | none => true
  | some a => !decide (a.toDays + 14 ≤ (twelfthDueDate hol ⟨budgetYear, 1⟩).toDays)

/-- Art. 10a(5): without an adopted budget the provisional twelfths apply. -/
theorem provisional_none (hol : List Date) (y : Nat) : provisionalTwelfths hol y none = true := rfl

/-- Art. 10a(6): GNI data modifications do not reopen the financing of the gross reductions. -/
def grossReductionRevised (_gniDataModified : Bool) : Bool := false

/-! ## Art. 10b: adjustments of previous years -/

/-- Art. 10b(1): the capped VAT base: at most the percentage of GNI set by the Own Resources
    Decision (parameter, basis points). -/
def cappedVatBase (vatBase gni capBp : Nat) : Nat := min vatBase (gni * capBp / 10000)

/-- Art. 10b(1): the VAT balance: the uniform rate (in millionths) applied to the capped base,
    minus the twelve payments made. -/
def vatBalance (vatBase gni capBp rateMillionths paid : Nat) : Int :=
  ((cappedVatBase vatBase gni capBp * rateMillionths / 1000000 : Nat) : Int) - paid

/-- Art. 10b(1): the cap never raises the base. -/
theorem cappedVatBase_le (v g c : Nat) : cappedVatBase v g c ≤ v := Nat.min_le_left _ _

/-- Art. 10b(3): the GNI balance: the rate (in millionths) applied to GNI, minus the payments. -/
def gniBalance (gni rateMillionths paid : Nat) : Int :=
  ((gni * rateMillionths / 1000000 : Nat) : Int) - paid

/-- Art. 10b(2)(a): corrections made by 31 July give rise to a general adjustment in the
    following year. -/
def generalAdjustmentYear (correction : Date) : Nat :=
  if correction.month ≤ 7 then correction.year + 1 else correction.year + 2

/-- Art. 10b(4): the cut-off for changes to the GNI of a financial year. -/
def gniCutoff (financialYear : Nat) : Date := ⟨financialYear + 4, 11, 30⟩

/-- Art. 10b(4): a change to GNI is taken into account unless made after the cut-off on a point
    not notified within it. -/
def gniChangeCounts (financialYear : Nat) (d : Date) (notifiedPoint : Bool) : Bool :=
  notifiedPoint || decide (d.toDays ≤ (gniCutoff financialYear).toDays)

/-- Art. 10b(5): the net amount of a Member State, scaled by total GNI: its own adjustment times
    total GNI minus the total adjustment times its GNI (the pair is adjustment, GNI). -/
def netScaled (totalAdj totalGni : Int) (p : Int × Int) : Int := p.1 * totalGni - totalAdj * p.2

/-- Art. 10b(5): the sum of scaled net amounts. -/
theorem sum_netScaled (totalAdj totalGni : Int) :
    ∀ l : List (Int × Int), (l.map (netScaled totalAdj totalGni)).sum =
      (l.map Prod.fst).sum * totalGni - totalAdj * (l.map Prod.snd).sum
  | [] => by simp
  | p :: l => by
    simp only [List.map_cons, List.sum_cons]
    rw [sum_netScaled totalAdj totalGni l]
    unfold netScaled
    rw [Int.add_mul, Int.mul_add]
    omega

/-- Art. 10b(5): the net amounts are budget-neutral: they sum to zero over all Member States. -/
theorem net_amounts_neutral (l : List (Int × Int)) :
    (l.map (netScaled (l.map Prod.fst).sum (l.map Prod.snd).sum)).sum = 0 := by
  rw [sum_netScaled]
  rw [Int.mul_comm]
  exact Int.sub_self _

/-- Art. 10b(5): the Commission informs the Member States before 1 February of the year following
    the year in which the data were supplied. -/
def netInformationDeadline (supplyYear : Nat) : Date := ⟨supplyYear + 1, 2, 1⟩

/-- Art. 10b(5): the net amount is entered on the first working day of March of the year
    following that in which the Commission informed the Member States. -/
def netEntryDate (hol : List Date) (informedYear : Nat) : Date :=
  firstWorkingDayOf hol ⟨informedYear + 1, 3⟩

/-! ## Art. 11: opt-out adjustment -/

/-- Art. 11(2): the adjustment for a non-participating Member State: expenditure without
    third-country financing, times its share of the GNI of all Member States. -/
def optOutAdjustment (expenditure thirdCountry gniMs gniAll : Nat) : Nat :=
  (expenditure - thirdCountry) * gniMs / gniAll

/-- Art. 11(2): the share of a participating Member State in financing the adjustment. -/
def optOutFinancing (adjustment gniParticipant gniParticipants : Nat) : Nat :=
  adjustment * gniParticipant / gniParticipants

/-- Art. 11(2): the adjustment never exceeds the expenditure. -/
theorem optOut_le (e t g G : Nat) (h : g ≤ G) : optOutAdjustment e t g G ≤ e - t := by
  unfold optOutAdjustment
  rcases Nat.eq_zero_or_pos G with hG | hG
  · subst hG; simp
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm G]
    exact Nat.mul_le_mul_left _ h

/-- Art. 11(3): the adjustment is credited on the first working day of December of the year in
    which it is calculated, the year following the financial year. -/
def optOutCreditDate (hol : List Date) (financialYear : Nat) : Date :=
  firstWorkingDayOf hol ⟨financialYear + 1, 12⟩

/-! ## Art. 12: interest on late payment -/

/-- Art. 12(2): the VAT and GNI delays that bear interest. -/
inductive VatGniDelay where
  /-- Point (a): twelfths of Art. 10a. -/
  | twelfths
  /-- Point (b): net amounts of Art. 10b(5). -/
  | netAmount
  /-- Point (c): particular VAT adjustments of Art. 10b(2)(c). -/
  | particularVat
  /-- Point (d): failure to provide GNI corrections within the Commission's time limit. -/
  | gniCorrections
  /-- Any other delay. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 12(2): interest is payable for VAT and GNI resources only for the four listed delays. -/
def VatGniDelay.bearsInterest : VatGniDelay → Bool
  | .other => false
  | _ => true

/-- Art. 12(2)(d): interest on GNI corrections runs from the first working day of June of the
    year following that in which the Commission's time limit expired. -/
def gniCorrectionInterestStart (hol : List Date) (limitExpired : Date) : Date :=
  firstWorkingDayOf hol ⟨limitExpired.year + 1, 6⟩

/-- Arts. 12(1) and 13(2): the start of the five-year periods: establishment, or the final
    decision on an appeal, or the last part payment if later. -/
def fiveYearStart (establishedOn : Date) (finalDecision lastPartPayment : Option Date) : Date :=
  let s := finalDecision.getD establishedOn
  match lastPartPayment with
  | some p => if s.toDays < p.toDays then p else s
  | none => s

/-- Art. 12(1), third subparagraph: the end of the interest-free period for amounts properly
    kept in the separate accounts. -/
def interestFreeEnd (establishedOn : Date) (finalDecision lastPartPayment : Option Date) : Date :=
  (fiveYearStart establishedOn finalDecision lastPartPayment).addMonths 60

/-- Art. 12(1) and Art. 13a(3): the number of days of interest for traditional own resources:
    from the due date (or the end of the interest-free period, for properly kept B-account
    amounts) to the actual payment, or to an earlier payment under reservation. -/
def interestDays (due paid : Date) (reservation : Option Date) (freeUntil : Option Date) : Nat :=
  let stop := match reservation with
    | some r => min paid.toDays r.toDays
    | none => paid.toDays
  let start := match freeUntil with
    | some f => max due.toDays f.toDays
    | none => due.toDays
  stop - start

/-- Art. 12(1): payment on or before the due date bears no interest. -/
theorem interestDays_timely (due paid : Date) (h : paid ≤ due) :
    interestDays due paid none none = 0 := by
  unfold interestDays; simp only
  have : paid.toDays ≤ due.toDays := h
  omega

/-- Art. 13a(3): a payment under reservation never increases the interest period. -/
theorem reservation_reduces (due paid r : Date) (f : Option Date) :
    interestDays due paid (some r) f ≤ interestDays due paid none f := by
  unfold interestDays; simp only
  cases f <;> simp only <;> omega

/-- Art. 12(1): the interest-free period never increases the interest period. -/
theorem freePeriod_reduces (due paid fr : Date) (r : Option Date) :
    interestDays due paid r (some fr) ≤ interestDays due paid r none := by
  unfold interestDays; simp only
  cases r <;> simp only <;> omega

/-- Art. 12(4) and (5): the increase over the reference rate, in basis points: 2.5 points plus
    0.25 point per month of delay, at most 14 points in total. -/
def increaseBp (monthsOfDelay : Nat) : Nat := min (250 + 25 * monthsOfDelay) 1400

/-- Art. 12(4) and (5): the interest rate in basis points: the main refinancing rate on the first
    day of the month of the due date, or 0 % if higher, plus the increase. -/
def rateBp (referenceBp : Int) (monthsOfDelay : Nat) : Nat :=
  referenceBp.toNat + increaseBp monthsOfDelay

/-- Art. 12(4) and (5): the 14-point cap applies to interest not communicated before
    3 May 2022; earlier communicated interest follows the earlier text (outside the model). -/
def capApplies (communicated : Option Date) : Bool :=
  match communicated with
  | none => true
  | some c => decide ((⟨2022, 5, 3⟩ : Date).toDays ≤ c.toDays)

/-- Art. 12(4) and (5): the applicable rate, or `none` for interest communicated before
    3 May 2022. -/
def applicableRateBp (referenceBp : Int) (monthsOfDelay : Nat) (communicated : Option Date) :
    Option Nat :=
  if capApplies communicated then some (rateBp referenceBp monthsOfDelay) else none

/-- Art. 12(4): the increase is at least 2.5 points. -/
theorem increase_ge (m : Nat) : 250 ≤ increaseBp m := by unfold increaseBp; omega

/-- Art. 12(4): the increase is at most 14 points. -/
theorem increase_le (m : Nat) : increaseBp m ≤ 1400 := by unfold increaseBp; omega

/-- Art. 12(4): the increase grows with the months of delay. -/
theorem increase_mono {m n : Nat} (h : m ≤ n) : increaseBp m ≤ increaseBp n := by
  unfold increaseBp; omega

/-- Art. 12(4): the cap is reached exactly from the 46th month of delay. -/
theorem increase_cap_iff (m : Nat) : increaseBp m = 1400 ↔ 46 ≤ m := by
  unfold increaseBp; omega

/-- Art. 12(4): a negative reference rate counts as 0 %. -/
theorem rate_negative_reference (r : Int) (m : Nat) (h : r ≤ 0) : rateBp r m = increaseBp m := by
  unfold rateBp
  have : r.toNat = 0 := Int.toNat_of_nonpos h
  omega

/-- Art. 12(4): the rate is bounded by the reference rate plus 14 points. -/
theorem rate_le (r : Int) (m : Nat) : rateBp r m ≤ r.toNat + 1400 := by
  have := increase_le m
  unfold rateBp; omega

/-- Art. 12(4): the rate rises with the months of delay. -/
theorem rate_mono (r : Int) {m n : Nat} (h : m ≤ n) : rateBp r m ≤ rateBp r n := by
  have := increase_mono h
  unfold rateBp; omega

/-- Art. 12(4) last sentence: the interest amount, the rate applied to the whole period of delay,
    with a day-count basis as parameter (not set by the text). -/
def interestAmount (amount rate days basis : Nat) : Nat := amount * rate * days / (10000 * basis)

/-- Art. 12(3): recovery of interest below EUR 1 000 (100 000 cents) is waived. -/
def interestRecovered (interestCents : Nat) : Bool := 100000 ≤ interestCents

/-- Art. 17: due dates before 1 December 2004 keep the rate of Regulation 1150/2000 before
    Regulation 2028/2004. -/
def oldRateApplies (due : Date) : Bool := decide (due.toDays < (⟨2004, 12, 1⟩ : Date).toDays)

/-! ## Art. 13: irrecoverable amounts -/

/-- Art. 13(2): grounds for release from the obligation to make amounts available. -/
inductive ReleaseGround where
  /-- Point (a): force majeure. -/
  | forceMajeure
  /-- Point (b): other reasons not attributable to the Member State. -/
  | notAttributable
  /-- Second subparagraph: an error of the Member State after establishment that had no
      influence on irrecoverability. -/
  | errorWithoutInfluence
  /-- Third subparagraph: deferral of entry or notification so as not to prejudice a criminal
      investigation affecting the Union's financial interests. -/
  | criminalInvestigation
  /-- Any other reason (e.g. an error that caused the loss). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 13(2): the effect of a release ground. -/
inductive Release where
  /-- The Member State is released ("shall be released"). -/
  | mandatory
  /-- The Member State may be released. -/
  | discretionary
  /-- No release: the amount must be made available. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 13(2): the release attached to each ground (see C-213/19 for a failure to make
    available without an Art. 13(2) condition being met). -/
def ReleaseGround.release : ReleaseGround → Release
  | .forceMajeure => .mandatory
  | .notAttributable => .mandatory
  | .errorWithoutInfluence => .mandatory
  | .criminalInvestigation => .discretionary
  | .other => .none

/-- Art. 13(2), fifth subparagraph: the date at which amounts are deemed irrecoverable at the
    latest: five years after establishment, the final decision on appeal, or the last part
    payment. -/
def deemedIrrecoverable (establishedOn : Date) (finalDecision lastPartPayment : Option Date) :
    Date :=
  (fiveYearStart establishedOn finalDecision lastPartPayment).addMonths 60

/-- Arts. 12(1) and 13(2): the interest-free period of a properly kept B-account amount ends when
    the amount is deemed irrecoverable. -/
theorem interestFree_eq_irrecoverable (e : Date) (f p : Option Date) :
    interestFreeEnd e f p = deemedIrrecoverable e f p := rfl

/-- Art. 13(2): with a later part payment, the five years start from it. -/
theorem fiveYearStart_partPayment (e p : Date) (h : e.toDays < p.toDays) :
    fiveYearStart e none (some p) = p := by
  simp [fiveYearStart, h]

/-- Art. 13(3): a report is required when the entitlements exceed EUR 100 000 (cents). -/
def reportRequired (amountCents : Nat) : Bool := 10000000 < amountCents

/-- Art. 13(3): the report is due within three months of the administrative decision. -/
def reportDeadline (decision : Date) : Date := decision.addMonths 3

/-- Art. 13(4), Art. 13b(2): Commission comments within three months, extendable once by
    another three. -/
def commentDeadline (receipt : Date) (extended : Bool) : Date :=
  receipt.addMonths (if extended then 6 else 3)

/-- Art. 13(4), Art. 13b(3): additional information within three months, extended once by three
    at the Member State's request. -/
def additionalInfoDeadline (request : Date) (extended : Bool) : Date :=
  request.addMonths (if extended then 6 else 3)

/-- Art. 13(4): an extension never shortens the time limit. -/
theorem comment_extension_later (r : Date) (hr : r.Valid) :
    (commentDeadline r false).toDays ≤ (commentDeadline r true).toDays := by
  unfold commentDeadline
  simp only [Bool.false_eq_true, ite_false, ite_true]
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hr 3) (Date.addMonths_valid hr 6)
  unfold Date.addMonths Date.key
  simp only
  have := daysInMonth_le ((r.year * 12 + (r.month - 1) + 3) / 12)
    ((r.year * 12 + (r.month - 1) + 3) % 12 + 1)
  have := daysInMonth_le ((r.year * 12 + (r.month - 1) + 6) / 12)
    ((r.year * 12 + (r.month - 1) + 6) % 12 + 1)
  omega

/-! ## Art. 13a: payment under reservation -/

/-- Art. 13a(1): reservations may concern traditional own resources or VAT amounts subject to the
    measures of Art. 12(2)(c). -/
def reservationPossible (r : Resource) (particularVatMeasure : Bool) : Bool :=
  match r with
  | .traditional => true
  | .vat => particularVatMeasure
  | .gni => false

/-- Art. 13a(2): if the disagreement is resolved in its favour, the Member State deducts the
    amount from its next payment. -/
def nextPaymentAfterResolution (nextPayment paidUnderReservation : Int) (favourable : Bool) : Int :=
  if favourable then nextPayment - paidUnderReservation else nextPayment

/-- Art. 13a(4): the annual information note is due by the end of September. -/
def informationNoteDeadline (year : Nat) : Date := ⟨year, 9, 30⟩

/-! ## Art. 13b: review procedure -/

/-- Art. 13b(1): the review request is made within six months from receipt of the Commission's
    assessment. -/
def reviewRequestDeadline (assessmentReceived : Date) : Date := assessmentReceived.addMonths 6

/-- Art. 13b(5): the review procedure ends at the latest two years after the request. -/
def reviewEnd (request : Date) : Date := request.addMonths 24

/-- Art. 13b(1): the request does not suspend the obligation to make resources available. -/
def dueDateDuringReview (dueDate : Date) (_reviewPending : Bool) : Date := dueDate

/-- Art. 13b(6): at most one high-level meeting per year at the Member State's request. -/
def highLevelMeetingsAllowed (requestedThisYear : Nat) : Bool := requestedThisYear ≤ 1

/-! ## Art. 14: management of cash resources -/

/-- Art. 14(1) to (3): whether the Commission may draw `requirement` on accounts holding
    `assets`: within the assets; beyond them only within budget appropriations and own resources
    entered in the budget, or in the loan-default case. -/
def drawingAllowed (requirement assets : Nat) (appropriationsAvailable withinOwnResources
    loanDefault : Bool) : Bool :=
  requirement ≤ assets || (appropriationsAvailable && withinOwnResources) || loanDefault

/-- Art. 14(4): the share of the difference between assets and requirements borne by a Member
    State, in proportion to its estimated budget revenue. -/
def cashShare (difference revenueMs revenueAll : Nat) : Nat := difference * revenueMs / revenueAll

/-! ## Art. 15: payment orders -/

/-- Art. 15(1): payment orders are executed within three working days of receipt. -/
def paymentOrderDeadline (hol : List Date) (receipt : Date) : Date := workingDaysAfter hol receipt 3

/-- Art. 15(2): the statement of account is sent by the second working day after the
    transaction. -/
def transactionStatementDeadline (hol : List Date) (transaction : Date) : Date :=
  workingDaysAfter hol transaction 2

/-- Arts. 9(2) and 15: the statement deadline precedes the payment-order deadline for the same
    day. -/
theorem statement_before_order (hol : List Date) (d : Date) :
    (transactionStatementDeadline hol d).toDays < (paymentOrderDeadline hol d).toDays := by
  unfold transactionStatementDeadline paymentOrderDeadline workingDaysAfter
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  exact EuLaw.Competition.MergerProcedure.addWorkingDays_lt_succ hol _ 2

/-! ## Arts. 18 and 19: repeal and application -/

/-- Art. 18(1), Art. 19: Regulation 1150/2000 is repealed and this Regulation applies from
    1 January 2014. -/
def applicationDate : Date := ⟨2014, 1, 1⟩

/-- Art. 19: the Regulation governs a due date from its date of application. -/
def applies (d : Date) : Bool := decide (applicationDate.toDays ≤ d.toDays)

/-- Arts. 17 and 19: no due date is both under the old interest rate and in the application
    period of this Regulation. -/
theorem oldRate_before_application (d : Date) (h : applies d = true) :
    oldRateApplies d = false := by
  unfold applies at h; unfold oldRateApplies
  simp only [decide_eq_true_eq] at h
  have : (⟨2004, 12, 1⟩ : Date).toDays ≤ applicationDate.toDays := by decide
  simp only [decide_eq_false_iff_not]; omega

/-! ## Non-vacuity -/

/-- Art. 10a(2), non-vacuity: a lawful EAGF advance in February of two twelfths. -/
theorem advance_witness : (AdvanceRequest.mk 2 1200 2400 0).withinLimits = true := by decide

/-- Art. 10a(2), counterexample: an EAGF advance in April is not allowed. -/
theorem advance_april_refused : (AdvanceRequest.mk 4 1200 1200 0).withinLimits = false := by
  decide

/-- Art. 10a(2), counterexample: EAGF and ESIF advances together above two twelfths are refused even if each
    alone is within its limit. -/
theorem advance_combined_refused : (AdvanceRequest.mk 2 1200 2400 600).withinLimits = false := by
  decide

/-! ## Wave completion: Arts. 4, 5, 9, 10b, 14, 16, 18 and 19 -/

/-- Art. 4(1): the three items each Member State notifies to the Commission. -/
inductive Art4Item where
  | departmentsAndRules | generalProvisions | recordTitles
  deriving DecidableEq, Repr

/-- Art. 4(1), last subparagraph: changes are notified immediately; Art. 4(2) the Commission
    forwards the information to all Member States on a Member State's request. -/
def mustForwardToAll (memberStateRequested : Bool) : Bool := memberStateRequested

/-- Art. 5: the uniform GNI rate covers the part of the budget not financed by traditional own
    resources, VAT, research contributions and other revenue (amounts in euros). -/
def gniToCover (expenditure traditional vat research other : Nat) : Nat :=
  expenditure - (traditional + vat + research + other)

/-- Art. 5: the rate (as a rational) fully divides the GNI resource among the Member States. -/
def uniformGniRate (expenditure traditional vat research other forecastGni : Nat) : Rat :=
  if forecastGni = 0 then 0
  else (gniToCover expenditure traditional vat research other : Rat) / forecastGni

theorem gniToCover_example : gniToCover 1000 100 100 50 50 = 700 := rfl

/-- Art. 9(1): the three account choices. -/
inductive AccountChoice where
  | treasury | nationalCentralBank | centralAccount
  deriving DecidableEq, Repr

/-- Art. 9(1): treasury and central bank accounts are in national currency and free of charge or
    interest; the central account receives national currency too. -/
def inNationalCurrency (_ : AccountChoice) : Bool := true

/-- Art. 9(1): the account is debited only on Commission instruction, except negative interest. -/
def debitAllowed (commissionInstruction negativeInterest : Bool) : Bool :=
  commissionInstruction || negativeInterest

/-- Art. 9(1): report on the central account within three years of entry into force. -/
def centralAccountReportYears : Nat := 3

/-- Art. 9(3): amounts accounted in euro under the Financial Regulation 966/2012 and Delegated
    Regulation 1268/2012. -/
def accountingCurrency : String := "euro"

/-- Art. 10b(1): VAT balance, debit at the uniform rate on the capped base, credit of the twelve
    payments (euros). -/
def vatAdjustment (cappedBaseRateApplied paidTwelve : Int) : Int := cappedBaseRateApplied - paidTwelve

/-- Art. 10b(2)(a): corrections made by 31 July give a general adjustment in the following year. -/
def correctionGivesGeneralAdjustment (correctionMonth correctionDay : Nat) : Bool :=
  decide (correctionMonth < 7 ∨ (correctionMonth = 7 ∧ correctionDay ≤ 31))

/-- Art. 10b(2)(b)-(c): particular adjustments by agreement or on the date set by the Commission;
    they are excluded from the net amount of Art. 10b(5). -/
inductive Adjustment where
  | general | particularByAgreement | particularByCommission
  deriving DecidableEq, Repr

def inNetAmount : Adjustment → Bool
  | .general => true
  | _ => false

/-- Art. 10b(4): GNI changes after 30 November of the fourth following year are ignored unless
    the point was notified in time. -/
def gniChangeCountsArt10b (financialYear changeYear changeMonth : Nat) (notifiedPoint : Bool) : Bool :=
  notifiedPoint || decide (changeYear < financialYear + 4 ∨
    (changeYear = financialYear + 4 ∧ changeMonth < 12))

/-- Art. 14(2): drawing in excess of the assets requires appropriations, the budgeted own
    resources limit and advance information. -/
def excessDrawingAllowed (appropriations withinLimit informedInAdvance : Bool) : Bool :=
  appropriations && withinLimit && informedInAdvance

/-- Art. 14(3): loan default allows provisional application irrespective of Art. 14(2). -/
def loanDefaultOverride (defaultUnderCouncilLoan otherMeasuresTooLate : Bool) : Bool :=
  defaultUnderCouncilLoan && otherMeasuresTooLate

/-- Art. 16: the Advisory Committee on Own Resources, advisory procedure of Art. 4 of 182/2011. -/
def art16Committee : String := "Advisory Committee on Own Resources (Regulation 608/2014, Art. 7)"
def art16Procedure : String := "Regulation (EU) No 182/2011, Art. 4"

/-- Art. 18(1): Regulation 1150/2000 repealed from 1 January 2014; Art. 18(3) references read via
    Annex II. -/
def repealedRegulation : String := "Regulation (EC, Euratom) No 1150/2000"
def repealFrom : Date := ⟨2014, 1, 1⟩

/-- Art. 18(2): Art. 10(7a) of 1150/2000 is repealed only from entry into force of this
    Regulation, later than the general repeal date. -/
def art10_7aRepealFrom (entryIntoForceDate : Date) : Date := entryIntoForceDate

/-- Art. 19: entry into force with Decision 2014/335, application from 1 January 2014. -/
def entersWith : String := "Decision 2014/335/EU, Euratom"

theorem applies_from_repeal : repealFrom = ⟨2014, 1, 1⟩ := rfl

end EuLaw.Budget.OwnResourcesAvailability
