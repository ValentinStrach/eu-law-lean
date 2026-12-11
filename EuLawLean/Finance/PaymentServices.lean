import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.CrossBorderPayments
import EuLawLean.Competition.MergerProcedure

/-!
# Payment services: Directive (EU) 2015/2366 (PSD2)

Directive (EU) 2015/2366 of the European Parliament and of the Council of 25 November 2015 on
payment services in the internal market, amending Directives 2002/65/EC, 2009/110/EC and
2013/36/EU and Regulation (EU) No 1093/2010, and repealing Directive 2007/64/EC (OJ L 337,
23.12.2015, p. 35), CELEX 32015L2366, ELI `http://data.europa.eu/eli/dir/2015/2366/oj`.

## Version used and amendments checked (CELLAR, 11 December 2026)

* Consolidated version 02015L2366-20250117, which incorporates:
  * M1 Directive (EU) 2022/2556 (OJ L 333, 27.12.2022, p. 153), the DORA omnibus: Art. 3(j),
    Art. 5(1) (ICT and security points), Art. 19(6), Art. 95(1), Art. 96(7) and Art. 98(5);
  * M2 Regulation (EU) 2024/886 (Instant Payments Regulation, OJ L, 2024/886): Art. 10(1),
    Art. 35(2) and (3) and the new Art. 35a (participation of payment and electronic money
    institutions in designated payment systems).
  None of the provisions modelled below is changed by M1 or M2 except Art. 3(j) (technical
  service providers), which is read in its amended wording.
* A SPARQL query on CELLAR (11 December 2026) lists 32022L2556 and 32024R0886 as the only acts
  amending the Directive and no repealing act. It also records an "implicitly repeals" link
  from 32023L2673 (Directive (EU) 2023/2673); that act was not read here. PSD2 itself amended
  Directive 2002/65/EC (Art. 110).
* The Commission's 2023 proposals for a third Payment Services Directive (PSD3) and a Payment
  Services Regulation (PSR) would replace this Directive. CELLAR records no adopted repealing act
  on 11 December 2026, so PSD2 applies; the proposals are mentioned only and not modelled.

## Checked figures and rules

* Art. 2: scope; Title IV applies in full to payment transactions in a Member State currency with
  all payment service providers in the Union (paragraph 2); for other currencies Arts. 81 to 86
  are excluded (paragraph 3); for "one leg" transactions Arts. 76, 77, 81, 83(1), 89 and 92 are
  excluded (paragraph 4).
* Art. 3: the fifteen exclusions (a) to (o); point (l): electronic communications payments up to
  EUR 50 per transaction and EUR 300 per month cumulatively for a subscriber (also where the
  subscriber pre-funds its account).
* Art. 7: initial capital of EUR 20 000 (money remittance only, Annex I point 6), EUR 50 000
  (payment initiation, point 7), EUR 125 000 (points 1 to 5); Art. 33(1): account information
  service providers are exempt from Section 1 and so from Art. 7.
* Art. 12: decision on an application within 3 months of receipt (or of the complete
  information).
* Art. 61(1): a non-consumer may contract out of Arts. 72, 74, 76 and 77 and agree other time
  limits than those of Art. 71.
* Art. 63(1)(b): low-value instruments (single transactions up to EUR 30, or spending limit or
  stored funds up to EUR 150) used anonymously: Arts. 73 and 74(1) and (3) may be disapplied by
  agreement. *DenizBank*, C-287/19, judgment of 11 November 2020 (CELEX 62019CJ0287, operative
  part read on CELLAR): a contactless low-value NFC payment with a personalised multifunctional
  bank card is "anonymous" use within Art. 63(1)(b) (point 3), and the NFC functionality is a
  payment instrument within Art. 4(14) (point 2).
* Art. 71: notification without undue delay and no later than 13 months after the debit date;
  the limit does not apply where the provider failed to provide the Title III information.
  *CRCAM*, C-337/20, judgment of 2 September 2021 (CELEX 62020CJ0337, operative part read on
  CELLAR), ruled on Arts. 58 and 60(1) of Directive 2007/64/EC, which Annex II of this Directive
  maps to Art. 71(1) and Art. 73(1): a user who failed to notify cannot rely on another liability
  regime (point 1).
* Art. 73: refund of an unauthorised transaction by the end of the following business day after
  noting or notification, except reasonable grounds for suspecting fraud communicated in writing
  to the national authority.
* Art. 74: payer's liability up to EUR 50 for a lost, stolen or misappropriated instrument
  (paragraph 1), not where the loss was not detectable or was caused on the provider's side, all
  losses for fraud or intentional or grossly negligent breach of Art. 69; nothing where the
  provider did not require strong customer authentication (paragraph 2) or after notification or
  without means of notification (paragraph 3), always except fraud.
* Arts. 76 and 77: refunds of payee-initiated transactions; conditions (a) and (b) of
  Art. 76(1); unconditional right for direct debits under Regulation 260/2012; contractual
  exclusion under Art. 76(3) (consent given to the provider, information at least 4 weeks before
  the due date); request within 8 weeks of the debit; answer within 10 business days; no refusal
  for the unconditional direct debit refund.
* Art. 78: time of receipt, next business day for orders received on a non-business day or after
  the cut-off time, agreed execution day.
* Art. 82: scope of Section 2 (euro, national transactions in a non-euro Member State currency,
  one conversion euro and non-euro currency in the non-euro Member State); other transactions
  only by default, with an agreed longer period of at most 4 business days.
* Art. 83(1): credit to the payee's provider by the end of the following business day after
  receipt, one more business day for paper-initiated transactions.
* Art. 87: credit value date no later than the business day of credit to the payee's provider;
  immediate availability without conversion or with a conversion between Member State
  currencies; debit value date no earlier than the debit.
* Art. 97(1) and (2): strong customer authentication for online account access, initiation of an
  electronic payment transaction and risky remote actions; dynamic linking for electronic remote
  transactions.
* Art. 101(2): reply to complaints within 15 business days; in exceptional situations a holding
  reply and a final reply within 35 business days.
* Arts. 115 and 116: entry into force on the twentieth day after publication (12 January 2016),
  application from 13 January 2018, security measures (Arts. 65, 66, 67 and 97) 18 months after
  the entry into force of the regulatory technical standards of Art. 98. Those standards,
  Commission Delegated Regulation (EU) 2018/389 (OJ L 69, 13.3.2018, p. 23, read on CELLAR),
  enter into force on the day following publication, 14 March 2018, and apply from
  14 September 2019 (its Art. 38(1) and (2)).

Not modelled: authorisation conditions other than capital (Arts. 5, 6, 8 to 11, 13 to 32 and
34 to 37, including own funds methods A to C of Art. 9 and safeguarding), Art. 35a, the rest of
Art. 33, transparency (Title III), Arts. 62, 64 to 70, 72, 75, 79 to 81, 84 to 86, 88 to 96,
98 to 100, 102 to 114 and 117, and the exemptions of the regulatory technical standards on
strong customer authentication.

## Assumptions

1. Amounts are in euro cents. Day numbers are those of `EuLaw.Time.Date.toDays`.
2. Business days (Art. 4(37): days on which the provider is open for business) are taken as
   Monday to Friday except the listed closing days `hol`, i.e. the working days of
   `Reg1182_71.isWorkingDay`; a provider's actual opening days are national and contractual.
3. Periods in months and weeks (Arts. 12, 71 and 77(1)) are computed with Regulation 1182/71
   (`Reg1182_71.periodEnd`), as national transposition usually provides; periods in business
   days with `MergerProcedure.addWorkingDays`.
4. Art. 74(1): the EUR 50 cap is applied to the losses from one loss, theft or misappropriation
   of an instrument, given as a single amount. The Member State option to reduce the liability
   (fourth subparagraph) is not modelled. Losses incurred partly before and partly after
   notification are split by the caller.
5. Art. 74 precedence: fraud makes the payer bear all losses in every case; otherwise
   Art. 74(2) (no strong customer authentication required) and Art. 74(3) (after notification,
   or no means of notification) exclude any liability, even for gross negligence; gross
   negligence or intent then makes the payer bear all losses, including where the loss was not
   detectable or caused on the provider's side (Art. 74(1), third subparagraph, read as
   independent of points (a) and (b)).
6. Whether the provider in fact required strong customer authentication (Art. 74(2)) is an input,
   not derived from Art. 97, because the exemptions sit in the regulatory technical standards.
7. Art. 63(1)(b): where the derogation is agreed, Art. 74(2) still applies (only Art. 74(1) and
   (3) are disapplied); otherwise the Directive does not allocate the loss (`none`).
8. Art. 7: point 8 (account information) is ignored when combined with other services, so the
   highest tier among the services provided applies; Art. 7 does not address the combination of
   point 6 with point 8 expressly.
9. Art. 82(2): agreed periods apply to intra-Union transactions; under Art. 2(2) all providers
   are in the Union, so every agreed longer period is capped at 4 business days.
10. Art. 82(1)(b): a "national" transfer in a Member State currency is read as one in the
   currency of the Member State where it takes place (the caller sets `national` only then).
-/

namespace EuLaw.Finance.PaymentServices

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Finance.CrossBorderPayments (Currency)
open EuLaw.Competition.MergerProcedure (addWorkingDays addWorkingDays_lt_succ
  addWorkingDays_mono_days)

/-! ## Dates (Arts. 115 and 116) -/

/-- Art. 116: publication in OJ L 337 of 23 December 2015. -/
def published : Date := ⟨2015, 12, 23⟩

/-- Art. 116: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 116: 12 January 2016. -/
theorem inForce_eq : inForce = ⟨2016, 1, 12⟩ := by decide

/-- Art. 115(1) and (2): transposition by and application from 13 January 2018. -/
def application : Date := ⟨2018, 1, 13⟩

/-- Art. 115(4): entry into force of the regulatory technical standards of Art. 98 (Delegated
    Regulation (EU) 2018/389, Art. 38(1): the day following publication on 13 March 2018). -/
def rtsInForce : Date := ⟨2018, 3, 14⟩

/-- Art. 115(4): the security measures of Arts. 65, 66, 67 and 97 apply 18 months after the
    entry into force of the regulatory technical standards. -/
def scaApplication : Date := rtsInForce.addMonths 18

/-- Art. 115(4): 14 September 2019. -/
theorem scaApplication_eq : scaApplication = ⟨2019, 9, 14⟩ := by decide

/-- Art. 115(2): the transposed rules apply on day `d`. -/
def applies (d : Date) : Bool := decide (application ≤ d)

/-- Art. 115(4): strong customer authentication (Art. 97) applies on day `d`. -/
def scaApplies (d : Date) : Bool := decide (scaApplication ≤ d)

/-- Arts. 115 and 116: publication, entry into force, application and the application of
    strong customer authentication follow each other. -/
theorem dates_ordered :
    published < inForce ∧ inForce < application ∧ application < scaApplication := by decide

/-! ## Scope (Art. 2) -/

/-- Art. 2(2) to (4): where the payment service providers of a transaction are located. -/
inductive PSPLocation where
  /-- Both providers, or the sole provider, are located in the Union. -/
  | allInUnion
  /-- Only one of the providers is located in the Union. -/
  | oneInUnion
  /-- No provider in the Union. -/
  | noneInUnion
  deriving DecidableEq, Repr

/-- Art. 2(2) to (4): the regime of Titles III and IV for a transaction. -/
inductive Regime where
  /-- Art. 2(2): currency of a Member State, all providers in the Union. -/
  | full
  /-- Art. 2(3): other currency, all providers in the Union. -/
  | otherCurrency
  /-- Art. 2(4): only one provider in the Union, any currency. -/
  | oneLeg
  /-- Art. 2(1): not a payment service provided within the Union. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 2(2) to (4): the regime given the currency and the location of the providers
    (`Currency.isUnion` is a Member State currency, from Regulation 2021/1230). -/
def regime (c : Currency) : PSPLocation → Regime
  | .allInUnion => if c.isUnion then .full else .otherCurrency
  | .oneInUnion => .oneLeg
  | .noneInUnion => .outside

/-- Title IV rules modelled here, for the scope test of Art. 2. -/
inductive Rule where
  /-- Art. 71. -/
  | art71
  /-- Art. 73. -/
  | art73
  /-- Art. 74. -/
  | art74
  /-- Art. 76. -/
  | art76
  /-- Art. 77. -/
  | art77
  /-- Art. 78. -/
  | art78
  /-- Art. 83(1). -/
  | art83_1
  /-- Art. 87. -/
  | art87
  /-- Art. 97. -/
  | art97
  /-- Art. 101. -/
  | art101
  deriving DecidableEq, Repr

/-- Art. 2(2) to (4): whether a modelled rule applies under a regime. Art. 2(3) excludes
    Arts. 81 to 86; Art. 2(4) excludes Arts. 76, 77, 81, 83(1), 89 and 92. -/
def Rule.appliesIn : Regime → Rule → Bool
  | .full, _ => true
  | .otherCurrency, .art83_1 => false
  | .otherCurrency, _ => true
  | .oneLeg, .art76 | .oneLeg, .art77 | .oneLeg, .art83_1 => false
  | .oneLeg, _ => true
  | .outside, _ => false

/-- Art. 2(2) to (4): the liability rules of Arts. 71, 73 and 74 apply to every transaction with
    at least one provider in the Union. -/
theorem liability_rules_apply (r : Regime) (h : r ≠ .outside) :
    Rule.appliesIn r .art71 = true ∧ Rule.appliesIn r .art73 = true ∧
      Rule.appliesIn r .art74 = true := by
  cases r <;> simp_all [Rule.appliesIn]

/-- Art. 2(4): no direct debit refund rights (Arts. 76 and 77) for one-leg transactions. -/
theorem oneLeg_no_refund : Rule.appliesIn .oneLeg .art76 = false ∧
    Rule.appliesIn .oneLeg .art77 = false := ⟨rfl, rfl⟩

/-! ## Exclusions (Art. 3) -/

/-- Art. 3: the exclusions from the Directive, points (a) to (o). -/
inductive Exclusion where
  /-- Art. 3(a): cash payments directly from payer to payee. -/
  | cash
  /-- Art. 3(b): commercial agent acting for only the payer or only the payee. -/
  | commercialAgent
  /-- Art. 3(c): professional physical transport of banknotes and coins. -/
  | cashTransport
  /-- Art. 3(d): non-professional cash collection for a charity. -/
  | charityCash
  /-- Art. 3(e): cashback at the point of sale. -/
  | cashBack
  /-- Art. 3(f): cash-to-cash currency exchange. -/
  | currencyExchange
  /-- Art. 3(g): paper cheques, drafts, vouchers, traveller's cheques, postal money orders. -/
  | paperInstrument
  /-- Art. 3(h): transactions within a payment or securities settlement system. -/
  | settlementSystem
  /-- Art. 3(i): securities asset servicing. -/
  | securitiesServicing
  /-- Art. 3(j): technical service providers (as amended by Directive 2022/2556). -/
  | technicalProvider
  /-- Art. 3(k): limited network or limited range instruments. -/
  | limitedNetwork
  /-- Art. 3(l): electronic communications payments within the limits. -/
  | electronicCommunications
  /-- Art. 3(m): transactions between providers for their own account. -/
  | ownAccount
  /-- Art. 3(n): intra-group transactions. -/
  | intraGroup
  /-- Art. 3(o): independent ATM deployers. -/
  | independentATM
  deriving DecidableEq, Repr

/-- Art. 3: the Directive applies only if no exclusion applies (the grounds are inputs). -/
def inScope (grounds : List Exclusion) : Bool := grounds.isEmpty

/-- Art. 3(l)(i) and (ii): purpose of a payment by an electronic communications provider. -/
inductive ECPurpose where
  /-- Point (i): digital content and voice-based services charged to the bill. -/
  | digitalContentOrVoice
  /-- Point (ii): charitable activity. -/
  | charity
  /-- Point (ii): purchase of tickets. -/
  | tickets
  /-- Any other purchase (physical goods, for example). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(l): a payment by a provider of electronic communications networks or services, with
    the cumulative monthly value for the subscriber (or for its pre-funded account), this payment
    included, in cents. -/
structure ECPayment where
  purpose : ECPurpose
  amount : Nat
  monthlyCumulative : Nat
  deriving Repr

/-- Art. 3(l): EUR 50 per single payment transaction. -/
def ecSingleLimit : Nat := 5000

/-- Art. 3(l): EUR 300 per month. -/
def ecMonthlyLimit : Nat := 30000

/-- Art. 3(l): the payment is excluded from the Directive. -/
def ECPayment.excluded (p : ECPayment) : Bool :=
  decide (p.purpose ≠ .other) && decide (p.amount ≤ ecSingleLimit) &&
    decide (p.monthlyCumulative ≤ ecMonthlyLimit)

/-- Art. 3(l): above EUR 50 the payment is never excluded. -/
theorem ec_over_single (p : ECPayment) (h : ecSingleLimit < p.amount) : p.excluded = false := by
  have : ¬ p.amount ≤ ecSingleLimit := Nat.not_le.mpr h
  simp [ECPayment.excluded, this]

/-- Art. 3(l): above EUR 300 in the month the payment is never excluded. -/
theorem ec_over_monthly (p : ECPayment) (h : ecMonthlyLimit < p.monthlyCumulative) :
    p.excluded = false := by
  have : ¬ p.monthlyCumulative ≤ ecMonthlyLimit := Nat.not_le.mpr h
  simp [ECPayment.excluded, this]

/-- Art. 3(l): a smaller payment, in a month with less spending, for the same purpose, stays
    excluded. -/
theorem ec_excluded_mono (p q : ECPayment) (hp : p.purpose = q.purpose)
    (ha : p.amount ≤ q.amount) (hm : p.monthlyCumulative ≤ q.monthlyCumulative)
    (hq : q.excluded = true) : p.excluded = true := by
  simp only [ECPayment.excluded, Bool.and_eq_true, decide_eq_true_eq] at hq ⊢
  obtain ⟨⟨h1, h2⟩, h3⟩ := hq
  exact ⟨⟨hp ▸ h1, Nat.le_trans ha h2⟩, Nat.le_trans hm h3⟩

/-! ## Initial capital (Art. 7, Annex I, Art. 33) -/

/-- Annex I: the eight payment services. -/
inductive Service where
  /-- Point 1: cash placement on a payment account. -/
  | cashPlacement
  /-- Point 2: cash withdrawal from a payment account. -/
  | cashWithdrawal
  /-- Point 3: execution of payment transactions (direct debits, cards, credit transfers). -/
  | execution
  /-- Point 4: execution where the funds are covered by a credit line. -/
  | executionCredit
  /-- Point 5: issuing of payment instruments and acquiring. -/
  | issuingAcquiring
  /-- Point 6: money remittance. -/
  | moneyRemittance
  /-- Point 7: payment initiation services. -/
  | paymentInitiation
  /-- Point 8: account information services. -/
  | accountInformation
  deriving DecidableEq, Repr

/-- Art. 7(a) to (c) and Art. 33(1): the initial capital required for one service, in cents. -/
def capitalOf : Service → Nat
  | .moneyRemittance => 2_000_000
  | .paymentInitiation => 5_000_000
  | .accountInformation => 0
  | _ => 12_500_000

/-- Art. 7: the initial capital of a payment institution providing the listed services: the
    highest tier applicable (Assumption 8). -/
def initialCapital (l : List Service) : Nat :=
  l.foldr (fun s acc => max (capitalOf s) acc) 0

/-- Helper for Art. 7: every service provided requires at most the capital required. -/
theorem le_initialCapital {s : Service} : ∀ {l : List Service}, s ∈ l → capitalOf s ≤ initialCapital l
  | [], h => by cases h
  | t :: l, h => by
    show capitalOf s ≤ max (capitalOf t) (initialCapital l)
    rcases List.mem_cons.mp h with rfl | h'
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (le_initialCapital h') (Nat.le_max_right _ _)

/-- Helper for Art. 7: the capital required is bounded by any bound on each service. -/
theorem initialCapital_le {b : Nat} : ∀ {l : List Service}, (∀ s ∈ l, capitalOf s ≤ b) →
    initialCapital l ≤ b
  | [], _ => Nat.zero_le _
  | t :: l, h => by
    show max (capitalOf t) (initialCapital l) ≤ b
    exact Nat.max_le.mpr ⟨h t (by simp), initialCapital_le (fun s hs => h s (by simp [hs]))⟩

/-- Art. 7: adding services never lowers the initial capital required. -/
theorem initialCapital_mono {l₁ l₂ : List Service} (h : ∀ s ∈ l₁, s ∈ l₂) :
    initialCapital l₁ ≤ initialCapital l₂ :=
  initialCapital_le (fun s hs => le_initialCapital (h s hs))

/-- Art. 7(c): EUR 125 000 is the highest tier. -/
theorem capitalOf_le (s : Service) : capitalOf s ≤ 12_500_000 := by cases s <;> decide

/-- Art. 7(c): any of the services of Annex I points 1 to 5 (those with the EUR 125 000 tier)
    requires EUR 125 000. -/
theorem initialCapital_core {l : List Service} {s : Service} (h : s ∈ l)
    (hs : capitalOf s = 12_500_000) : initialCapital l = 12_500_000 :=
  Nat.le_antisymm (initialCapital_le (fun s _ => capitalOf_le s)) (hs ▸ le_initialCapital h)

/-- Art. 7(c): the services of Annex I points 1 to 5 are exactly those of the top tier. -/
theorem core_services (s : Service) :
    capitalOf s = 12_500_000 ↔ s ∈ [.cashPlacement, .cashWithdrawal, .execution,
      .executionCredit, .issuingAcquiring] := by
  cases s <;> decide

/-! ## Authorisation (Art. 12) -/

/-- Art. 12: the competent authority informs the applicant within 3 months of receipt of the
    application or of the complete information. -/
def decisionDeadline (hol : List Date) (complete : Date) : Date :=
  periodEndDate hol complete (.months 3)

/-! ## Users and contractual derogations (Arts. 61 and 63) -/

/-- Art. 61(1) and Art. 63(1): the contractual position of the payment service user. -/
structure Contract where
  /-- Art. 4(20): the user is a consumer. -/
  consumer : Bool
  /-- Art. 61(1): a non-consumer agreed that Art. 74 does not apply. -/
  art74Excluded : Bool := false
  /-- Art. 61(1): a non-consumer agreed that Arts. 76 and 77 do not apply. -/
  refundsExcluded : Bool := false
  /-- Art. 61(1): a non-consumer agreed a notification period in months instead of Art. 71. -/
  agreedNotificationMonths : Option Nat := none
  /-- Art. 63(1)(b): low-value instrument used anonymously, derogation agreed. -/
  lowValueAnonymous : Bool := false
  deriving Repr

/-- Art. 63(1): a low-value payment instrument (single transactions up to EUR 30, or a spending
    limit or stored funds up to EUR 150), before any national adjustment under Art. 63(2). -/
def lowValueInstrument (maxSingle maxSpendOrStored : Nat) : Bool :=
  decide (maxSingle ≤ 3000) || decide (maxSpendOrStored ≤ 15000)

/-! ## Notification (Art. 71) -/

/-- Art. 71(1) and Art. 61(1): the notification period in months. -/
def notificationMonths (c : Contract) : Nat :=
  if c.consumer then 13 else c.agreedNotificationMonths.getD 13

/-- Art. 71(1): the last day for notifying an unauthorised or incorrectly executed transaction
    debited on `debit`; `none` where the provider failed to provide the Title III information. -/
def notificationDeadline (hol : List Date) (c : Contract) (debit : Date) (infoProvided : Bool) :
    Option Date :=
  if infoProvided then some (periodEndDate hol debit (.months (notificationMonths c))) else none

/-- Art. 71(1): the user obtains rectification if it notified without undue delay and within the
    time limit (where one applies). -/
def rectificationAvailable (hol : List Date) (c : Contract) (debit notified : Date)
    (infoProvided withoutUndueDelay : Bool) : Bool :=
  withoutUndueDelay &&
    match notificationDeadline hol c debit infoProvided with
    | none => true
    | some d => decide (notified ≤ d)

/-- Art. 71(1), second subparagraph: without the Title III information there is no time limit. -/
theorem no_limit_without_info (hol : List Date) (c : Contract) (debit notified : Date) :
    rectificationAvailable hol c debit notified false true = true := rfl

/-- Art. 71(1) and Art. 61(1): a consumer always has 13 months. -/
theorem consumer_thirteen_months (c : Contract) (h : c.consumer = true) :
    notificationMonths c = 13 := by simp [notificationMonths, h]

/-! ## Refund of unauthorised transactions (Art. 73) -/

/-- Art. 73(1): the day by which the payer's provider refunds an unauthorised transaction noted
    or notified on day `noted`: the end of the following business day; `none` where it has
    reasonable grounds for suspecting fraud and communicated them in writing to the national
    authority. -/
def refundDeadline (hol : List Date) (noted : Nat) (fraudSuspicionReported : Bool) : Option Nat :=
  if fraudSuspicionReported then none else some (addWorkingDays hol noted 1)

/-! ## Payer's liability (Art. 74) -/

/-- Art. 74(1): how the instrument came to be used. -/
inductive LossCause where
  /-- Lost or stolen payment instrument. -/
  | lostOrStolen
  /-- Misappropriated payment instrument. -/
  | misappropriated
  /-- Any other unauthorised transaction. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 74: the facts of an unauthorised transaction (or of the transactions following one
    loss, theft or misappropriation), amounts in cents. -/
structure Unauthorised where
  /-- The losses relating to the unauthorised transactions. -/
  loss : Nat
  /-- Art. 74(1): cause. -/
  cause : LossCause
  /-- Art. 74(1) to (3): the payer acted fraudulently. -/
  fraud : Bool := false
  /-- Art. 74(1), third subparagraph: intentional or grossly negligent breach of Art. 69. -/
  grossNegligence : Bool := false
  /-- Art. 74(2): the payer's provider required strong customer authentication. -/
  scaRequired : Bool := true
  /-- Art. 74(3): the losses arose after notification under Art. 69(1)(b). -/
  afterNotification : Bool := false
  /-- Art. 74(3) and Art. 70(1)(c): the provider offered means of notification at all times. -/
  notificationMeansProvided : Bool := true
  /-- Art. 74(1)(a): the loss, theft or misappropriation was detectable before the payment. -/
  detectable : Bool := true
  /-- Art. 74(1)(b): caused by an employee, agent, branch or outsourcee of a provider. -/
  pspSideCause : Bool := false
  deriving Repr

/-- Art. 74(1): the cap of EUR 50 on the payer's liability. -/
def payerCap : Nat := 5000

/-- Art. 74: the losses borne by the payer where Art. 74 applies (precedence: Assumption 5). -/
def art74Liability (u : Unauthorised) : Nat :=
  if u.fraud then u.loss
  else if !u.scaRequired then 0
  else if u.afterNotification || !u.notificationMeansProvided then 0
  else if u.grossNegligence then u.loss
  else if u.cause = .other then 0
  else if !u.detectable || u.pspSideCause then 0
  else min u.loss payerCap

/-- Arts. 73 and 74: the amount the payer's provider refunds and bears. -/
def providerBears (u : Unauthorised) : Nat := u.loss - art74Liability u

/-- Arts. 61(1), 63(1)(b) and 74: the payer's liability under the Directive; `none` where a
    non-consumer contracted out of Art. 74, or where the low-value derogation leaves the loss
    unallocated (Assumption 7). -/
def payerLiability (c : Contract) (u : Unauthorised) : Option Nat :=
  if !c.consumer && c.art74Excluded then none
  else if c.lowValueAnonymous then (if !u.scaRequired && !u.fraud then some 0 else none)
  else some (art74Liability u)

/-- Art. 74: the payer never bears more than the loss. -/
theorem liability_le_loss (u : Unauthorised) : art74Liability u ≤ u.loss := by
  unfold art74Liability
  repeat' split
  all_goals omega

/-- Art. 74(1): absent fraud, intent and gross negligence, the payer bears at most EUR 50. -/
theorem liability_le_cap (u : Unauthorised) (hf : u.fraud = false)
    (hg : u.grossNegligence = false) : art74Liability u ≤ payerCap := by
  unfold art74Liability
  simp only [hf, hg]
  repeat' split
  all_goals simp_all [payerCap] <;> omega

/-- Art. 74(2): where the provider does not require strong customer authentication, the payer
    bears nothing unless it acted fraudulently, even if grossly negligent. -/
theorem no_sca_no_liability (u : Unauthorised) (hf : u.fraud = false)
    (hs : u.scaRequired = false) : art74Liability u = 0 := by
  simp [art74Liability, hf, hs]

/-- Art. 74(3): after notification the payer bears nothing unless it acted fraudulently. -/
theorem after_notification_no_liability (u : Unauthorised) (hf : u.fraud = false)
    (hn : u.afterNotification = true) : art74Liability u = 0 := by
  simp [art74Liability, hf, hn]

/-- Art. 74(1), third subparagraph: fraud makes the payer bear all losses. -/
theorem fraud_full_liability (u : Unauthorised) (hf : u.fraud = true) :
    art74Liability u = u.loss := by simp [art74Liability, hf]

/-- Arts. 73 and 74: the loss is shared exactly between payer and provider. -/
theorem shares_add (u : Unauthorised) : art74Liability u + providerBears u = u.loss := by
  have := liability_le_loss u
  unfold providerBears; omega

/-- Arts. 61(1) and 74: a consumer without the low-value derogation always has its liability
    fixed by Art. 74. -/
theorem consumer_liability (c : Contract) (u : Unauthorised) (hc : c.consumer = true)
    (hl : c.lowValueAnonymous = false) : payerLiability c u = some (art74Liability u) := by
  simp [payerLiability, hc, hl]

/-- Art. 74, counterexample: gross negligence does not always make the payer liable; without
    required strong customer authentication it bears nothing (Art. 74(2)). -/
theorem grossNegligence_not_sufficient :
    ∃ u : Unauthorised, u.grossNegligence = true ∧ u.loss > 0 ∧ art74Liability u = 0 :=
  ⟨{ loss := 80000, cause := .lostOrStolen, grossNegligence := true, scaRequired := false },
    rfl, by decide, by decide⟩

/-- Art. 74, counterexample: the EUR 50 cap is not a general ceiling; a grossly negligent payer
    bears more. -/
theorem cap_not_general :
    ∃ u : Unauthorised, u.fraud = false ∧ art74Liability u > payerCap :=
  ⟨{ loss := 80000, cause := .lostOrStolen, grossNegligence := true }, rfl, by decide⟩

/-- Art. 74(1), non-vacuity: a stolen card used for EUR 300 before notification, with strong
    customer authentication required: the payer bears exactly EUR 50. -/
theorem cap_attained :
    ∃ u : Unauthorised, art74Liability u = payerCap ∧ providerBears u = 25000 :=
  ⟨{ loss := 30000, cause := .lostOrStolen }, by decide, by decide⟩

/-! ## Refunds of payee-initiated transactions (Arts. 76 and 77) -/

/-- Arts. 76 and 77: a payee-initiated transaction for which a refund is sought. -/
structure RefundCase where
  /-- Art. 2: the regime of the transaction. -/
  regime : Regime
  /-- Art. 76(1), fourth subparagraph: a direct debit under Art. 1 of Regulation 260/2012. -/
  directDebit : Bool
  /-- Art. 76(1)(a): the authorisation specified the exact amount. -/
  exactAmountAuthorised : Bool
  /-- Art. 76(1)(b) and (2): the amount exceeded what the payer could reasonably expect. -/
  exceedsExpectation : Bool
  /-- Art. 76(3): the framework contract excludes the refund. -/
  art76_3Agreed : Bool := false
  /-- Art. 76(3)(a): consent given directly to the payer's provider. -/
  consentToProvider : Bool := false
  /-- Art. 76(3)(b): days before the due date on which the information was provided, where
      applicable. -/
  infoDaysBeforeDue : Option Nat := none
  /-- Art. 61(1): a non-consumer contracted out of Arts. 76 and 77. -/
  nonConsumerOptOut : Bool := false
  deriving Repr

/-- Art. 76(3): the contractual exclusion of the refund operates (information at least 4 weeks
    before the due date, where applicable). -/
def RefundCase.excludedByContract (r : RefundCase) : Bool :=
  r.art76_3Agreed && r.consentToProvider &&
    match r.infoDaysBeforeDue with
    | none => true
    | some n => decide (28 ≤ n)

/-- Art. 76(1): the payer is entitled to a refund (conditions (a) and (b), or the unconditional
    direct debit right), subject to Art. 2(4), Art. 61(1) and Art. 76(3). -/
def RefundCase.entitled (r : RefundCase) : Bool :=
  Rule.appliesIn r.regime .art76 && !r.nonConsumerOptOut && !r.excludedByContract &&
    (r.directDebit || (!r.exactAmountAuthorised && r.exceedsExpectation))

/-- Art. 77(1): last day for requesting a refund of a transaction debited on `debit` (8 weeks). -/
def refundRequestDeadline (hol : List Date) (debit : Date) : Date :=
  periodEndDate hol debit (.weeks 8)

/-- Art. 77(2): the provider refunds or justifies a refusal within 10 business days of the
    request received on day `request`. -/
def refundAnswerDeadline (hol : List Date) (request : Nat) : Nat :=
  addWorkingDays hol request 10

/-- Art. 77(2), second subparagraph: the provider may refuse only outside the unconditional
    direct debit right. -/
def RefundCase.mayRefuse (r : RefundCase) : Bool := !r.directDebit

/-- Art. 76(1), fourth subparagraph: a direct debit in the full regime, without contractual
    exclusion, is refundable whatever the amount. -/
theorem directDebit_unconditional (r : RefundCase) (hr : r.regime = .full)
    (hd : r.directDebit = true) (ho : r.nonConsumerOptOut = false)
    (hx : r.excludedByContract = false) : r.entitled = true := by
  simp [RefundCase.entitled, hr, hd, ho, hx, Rule.appliesIn]

/-- Art. 76(3), counterexample: the "unconditional" direct debit right yields to the
    contractual exclusion. -/
theorem directDebit_excludable :
    ∃ r : RefundCase, r.directDebit = true ∧ r.regime = .full ∧ r.entitled = false :=
  ⟨{ regime := .full, directDebit := true, exactAmountAuthorised := false,
     exceedsExpectation := true, art76_3Agreed := true, consentToProvider := true,
     infoDaysBeforeDue := some 30 }, rfl, rfl, rfl⟩

/-! ## Execution time and value date (Arts. 78, 82, 83 and 87) -/

/-- Art. 78(1): the time of receipt of an order received on day `day`: the next business day if
    `day` is not one, or if the order arrived after the cut-off time on a business day. -/
def timeOfReceipt (hol : List Date) (day : Nat) (afterCutOff : Bool) : Nat :=
  if isWorkingDay hol day && afterCutOff then nextWorkingDay hol (day + 1)
  else nextWorkingDay hol day

/-- Art. 78(2): for an agreed execution day, the time of receipt is that day, or the next
    business day if it is not one. -/
def agreedReceipt (hol : List Date) (agreedDay : Nat) : Nat := nextWorkingDay hol agreedDay

/-- Art. 78(1): the time of receipt is never before the order arrived, and is a business day. -/
theorem timeOfReceipt_spec (hol : List Date) (day : Nat) (c : Bool) :
    day ≤ timeOfReceipt hol day c ∧ isWorkingDay hol (timeOfReceipt hol day c) = true := by
  unfold timeOfReceipt
  split
  · exact ⟨Nat.le_trans (Nat.le_succ _) (le_nextWorkingDay hol _), nextWorkingDay_isWorking hol _⟩
  · exact ⟨le_nextWorkingDay hol _, nextWorkingDay_isWorking hol _⟩

/-- Art. 82 and Art. 83: a payment transaction to a payment account. -/
structure Transfer where
  /-- Currency of the transaction. -/
  currency : Currency
  /-- Art. 2: location of the providers. -/
  location : PSPLocation
  /-- Art. 82(1)(b): national transaction, in the currency of the Member State where it takes
      place (Assumption 10). -/
  national : Bool
  /-- Art. 82(1)(c): one conversion between the euro and a non-euro Member State currency,
      carried out in that Member State, the cross-border transfer being in euro. -/
  singleConversionInNonEuroState : Bool := false
  /-- Art. 83(1): paper-initiated. -/
  paper : Bool := false
  /-- Art. 82(2): execution period agreed by the parties, in business days. -/
  agreedBusinessDays : Option Nat := none
  deriving Repr

/-- Art. 82(1): the transaction is within the mandatory scope of Section 2. -/
def Transfer.art82_1 (t : Transfer) : Bool :=
  decide (t.currency = .eur) || (t.national && t.currency.isUnion) ||
    t.singleConversionInNonEuroState

/-- Art. 83(1): one business day, two for paper-initiated transactions. -/
def statutoryDays (paper : Bool) : Nat := if paper then 2 else 1

/-- Arts. 2, 82 and 83(1): the maximum execution time in business days after receipt; `none`
    where Art. 83(1) does not apply (Art. 2(3) and (4)). -/
def Transfer.executionDays (t : Transfer) : Option Nat :=
  if Rule.appliesIn (regime t.currency t.location) .art83_1 then
    if t.art82_1 then some (statutoryDays t.paper)
    else match t.agreedBusinessDays with
      | none => some (statutoryDays t.paper)
      | some k => some (min k 4)
  else none

/-- Art. 83(1): the day by whose end the payee's provider must be credited, for a time of
    receipt `receipt` (from `timeOfReceipt` or `agreedReceipt`). -/
def creditDeadline (hol : List Date) (t : Transfer) (receipt : Nat) : Option Nat :=
  t.executionDays.map (addWorkingDays hol receipt)

/-- Art. 82(2): no execution period exceeds 4 business days. -/
theorem executionDays_le_four (t : Transfer) {k : Nat} (h : t.executionDays = some k) :
    k ≤ 4 := by
  unfold Transfer.executionDays at h
  cases h1 : Rule.appliesIn (regime t.currency t.location) .art83_1
  · simp [h1] at h
  · cases h2 : t.art82_1
    · cases ha : t.agreedBusinessDays with
      | none => cases hp : t.paper <;> simp [statutoryDays, h1, h2, hp, ha] at h <;> omega
      | some j => simp [h1, h2, ha] at h; omega
    · cases hp : t.paper <;> simp [statutoryDays, h1, h2, hp] at h <;> omega

/-- Art. 82(1) and 83(1): a euro credit transfer between Union providers must reach the payee's
    provider within one business day (two on paper), whatever the parties agreed. -/
theorem euro_execution (t : Transfer) (hc : t.currency = .eur)
    (hl : t.location = .allInUnion) :
    t.executionDays = some (statutoryDays t.paper) := by
  simp [Transfer.executionDays, Transfer.art82_1, hc, hl, regime, Currency.isUnion,
    Rule.appliesIn]

/-- Art. 2(4): Art. 83(1) does not apply to one-leg transactions. -/
theorem oneLeg_no_execution_time (t : Transfer) (hl : t.location = .oneInUnion) :
    t.executionDays = none := by
  simp [Transfer.executionDays, hl, regime, Rule.appliesIn]

/-- Art. 87(1): the credit value date is no later than the business day of credit to the
    payee's provider. -/
def creditValueDateOk (creditedToPayeePSP valueDate : Nat) : Bool :=
  decide (valueDate ≤ creditedToPayeePSP)

/-- Art. 87(3): the debit value date is no earlier than the debit. -/
def debitValueDateOk (debited valueDate : Nat) : Bool := decide (debited ≤ valueDate)

/-- Art. 87(2): currency conversion on the payee provider's side. -/
inductive Conversion where
  /-- No conversion. -/
  | none
  /-- Between the euro and a Member State currency or between two Member State currencies. -/
  | unionCurrencies
  /-- Any other conversion. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 87(2): the amount must be at the payee's disposal immediately after it is credited to
    the payee's provider. -/
def immediateAvailability : Conversion → Bool
  | .other => false
  | _ => true

/-! ## Strong customer authentication (Art. 97) -/

/-- Art. 97(1) and (2): what the payer does. -/
structure Access where
  /-- Art. 97(1)(a): accesses its payment account online. -/
  onlineAccountAccess : Bool := false
  /-- Art. 97(1)(b): initiates an electronic payment transaction. -/
  initiatesElectronic : Bool := false
  /-- Art. 97(1)(c): action through a remote channel implying a risk of fraud or abuse. -/
  riskyRemoteAction : Bool := false
  /-- Art. 97(2): the transaction is remote. -/
  remote : Bool := false
  deriving Repr

/-- Art. 97(1): strong customer authentication is required (before the exemptions of the
    regulatory technical standards). -/
def Access.scaRequired (a : Access) : Bool :=
  a.onlineAccountAccess || a.initiatesElectronic || a.riskyRemoteAction

/-- Art. 97(2): dynamic linking to the amount and the payee is required. -/
def Access.dynamicLinking (a : Access) : Bool := a.initiatesElectronic && a.remote

/-- Art. 97(2): dynamic linking implies strong customer authentication. -/
theorem dynamicLinking_sca (a : Access) (h : a.dynamicLinking = true) : a.scaRequired = true := by
  simp only [Access.dynamicLinking, Bool.and_eq_true] at h
  simp [Access.scaRequired, h.1]

/-! ## Complaints (Art. 101) -/

/-- Art. 101(2): the reply to a complaint received on day `receipt` is due within 15 business
    days, or 35 business days in exceptional situations with a holding reply. -/
def complaintDeadline (hol : List Date) (receipt : Nat) (exceptional : Bool) : Nat :=
  addWorkingDays hol receipt (if exceptional then 35 else 15)

/-! ## Deadlines in order -/

/-- Helper for Arts. 73, 77, 83 and 101: more business days, a strictly later day. -/
theorem addWorkingDays_lt (hol : List Date) (n : Nat) {a b : Nat} (h : a < b) :
    addWorkingDays hol n a < addWorkingDays hol n b :=
  Nat.lt_of_lt_of_le (addWorkingDays_lt_succ hol n a) (addWorkingDays_mono_days hol n h)

/-- Arts. 73(1), 77(2), 83(1) and 101(2): from the same day, the refund of an unauthorised
    transaction (1 business day) comes before the end of the paper execution period (2), the
    answer to a refund request (10), the reply to a complaint (15) and the exceptional final
    reply (35). -/
theorem deadlines_ordered (hol : List Date) (n : Nat) :
    addWorkingDays hol n 1 < addWorkingDays hol n (statutoryDays true) ∧
      addWorkingDays hol n (statutoryDays true) < refundAnswerDeadline hol n ∧
      refundAnswerDeadline hol n < complaintDeadline hol n false ∧
      complaintDeadline hol n false < complaintDeadline hol n true :=
  ⟨addWorkingDays_lt hol n (by decide), addWorkingDays_lt hol n (by decide),
    addWorkingDays_lt hol n (by decide), addWorkingDays_lt hol n (by decide)⟩

/-- Arts. 73(1) and 101(2): an unauthorised transaction is refunded before the complaint
    deadline runs out. -/
theorem refund_before_complaint (hol : List Date) (n d : Nat)
    (h : refundDeadline hol n false = some d) : d < complaintDeadline hol n false := by
  simp only [refundDeadline] at h
  cases h
  exact addWorkingDays_lt hol n (by decide)

/-- Art. 83(1): paper-initiated transactions get exactly one more business day. -/
theorem paper_one_more_day (hol : List Date) (r : Nat) :
    addWorkingDays hol r (statutoryDays true) =
      nextWorkingDay hol (addWorkingDays hol r (statutoryDays false) + 1) := rfl

end EuLaw.Finance.PaymentServices
