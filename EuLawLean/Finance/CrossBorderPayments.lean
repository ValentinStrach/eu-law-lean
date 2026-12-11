import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Cross-border payments in the Union: Regulation (EU) 2021/1230

Regulation (EU) 2021/1230 of the European Parliament and of the Council of 14 July 2021 on
cross-border payments in the Union (codification), OJ L 274, 30.7.2021, p. 20, CELEX 32021R1230,
ELI `https://eur-lex.europa.eu/eli/reg/2021/1230/oj`. It codifies and repeals Regulation (EC)
No 924/2009 (as amended by Regulations (EU) No 260/2012 and (EU) 2019/518).

## Legal status on 11 December 2026

* Latest consolidated version 02021R1230-20240408 (CELLAR, retrieved 11 December 2026), which
  incorporates its only amendment, M1 Regulation (EU) 2024/886 of 13 March 2024 (Instant
  Payments Regulation, OJ L, 2024/886, 19.3.2024), Art. 2: new Art. 3(5) and a replaced
  Art. 6(2). Regulation 2024/886 entered into force on 8 April 2024 (Art. 6 of 2024/886,
  twentieth day following publication), the date of the consolidated version. A SPARQL query
  on `cdm:resource_legal_amends_resource_legal` (CELLAR, 11 December 2026) lists 32024R0886 as
  the only act amending 32021R1230, so no later amendment awaits consolidation.
* Regulation (EU) No 260/2012 was checked in its consolidated version 02012R0260-20240408
  (amended by 248/2014 and 2024/886 only, same query): Art. 5b(1) and (3) as used below.
* 2021/1230 entered into force on 19 August 2021 (Art. 16, twentieth day following publication
  on 30 July 2021) and has no separate date of application.
* Bulgaria adopted the euro on 1 January 2026; on 11 December 2026 the Member States whose
  currency is not the euro are Czechia, Denmark, Hungary, Poland, Romania and Sweden.

## What is modelled

* Art. 1: subject matter and scope (cross-border payments in euro or in an opted-in national
  currency; Arts. 4 and 5 also for national payments with currency conversion; payments of
  payment service providers on their own account excluded).
* Art. 2: the definitions (cross-border and national payment, payer and payee, payment
  service provider with the exclusion of waived institutions, payment transaction and order,
  charge, consumer, micro-enterprise with the thresholds of Art. 2(3) of the Annex to
  Recommendation 2003/361/EC). Points (13) to (15) (interchange fee, direct debit, direct debit
  scheme) are not used by any operative provision of the codified text.
* Art. 3: equal charges for cross-border payments in euro and corresponding national payments
  in the national currency (paragraph 1), in an opted-in currency (paragraph 2), identification
  of the corresponding national payment (paragraph 3), exclusion of currency conversion charges
  (paragraph 4), and the instant credit transfer exception of paragraph 5 read with Art. 5b(1)
  and (3) of Regulation (EU) No 260/2012 as amended by 2024/886.
* Art. 4: currency conversion charges for card-based transactions: the mark-up over the latest
  ECB euro foreign exchange reference rate, computed exactly in basis points; disclosure duties
  at the ATM or point of sale; electronic messages per card, once a month per currency, with the
  opt-out and the non-consumer waiver; free and neutral information.
* Art. 5: currency conversion charges for online credit transfers (estimated charges, estimated
  total in the payer's currency including fees, estimated amount for the payee).
* Art. 6: IBAN and BIC, free of charge; additional charges for payments without IBAN
  (paragraph 2 as replaced by 2024/886); suppliers' invoices.
* Art. 7: no settlement-based balance of payments reporting; aggregated collection.
* Arts. 8 to 12: competent authorities, complaints, out-of-court redress (with the option to
  limit it to consumers and micro-enterprises), cooperation, penalties.
* Art. 13: extension to a national currency, 14 days after publication of the notification.
* Art. 14: review report and period covered.
* Art. 15: repeal of Regulation 924/2009 and the correlation table of Annex II.
* Art. 16: entry into force.

## Assumptions

1. Amounts are in cents (or the minor unit of the currency concerned), rates in basis points.
   ECB reference rates are expressed as units of the currency per euro times 10 000 (a
   modelling choice of scale: four decimals); the euro itself has the rate 10 000.
2. Art. 4(1) does not say how the "percentage mark-up" is rounded. The model computes it from
   the amount paid by the payer and the amount received by the payee and rounds it down to a
   whole basis point (one hundredth of a percentage point). Cross rates between two non-euro
   currencies are taken through the euro reference rates of both.
3. Art. 3(1) compares payments "of the same value": the value of the cross-border euro payment
   expressed in the national currency is an input (the Regulation does not fix the conversion).
4. Art. 3(1) and (5): for a cross-border instant credit transfer in euro, the corresponding
   national payment is a national instant credit transfer in the national currency, as recital
   30 of Regulation 2024/886 assumes. The charge that Art. 5b(1) of Regulation 260/2012 compares
   with is the charge for a cross-border non-instant credit transfer in euro, which Art. 3(1)
   sets at the charge for a national non-instant credit transfer in the national currency.
   Art. 5b binds payment service providers in a Member State whose currency is not the euro
   from 9 January 2027 (Art. 5b(3), second subparagraph, of 260/2012), so Art. 3(5) can only
   take effect from that date.
5. Art. 4(5), second subparagraph: "once every month" is read as at most one message per card,
   per currency and per calendar month, sent for the first order in that currency in the month.
6. Art. 5(2) is read within the scope of Art. 5(1) (credit transfers initiated online with a
   currency conversion offered by the payer's payment service provider).
7. Art. 6(2): charges "appropriate and in line with the costs" are read as not exceeding the
   payment service provider's cost of handling the payment without IBAN.
8. Art. 13: which Member States have notified an extension is an input (`Notification`); no
   actual notification is encoded. Not verified in the Official Journal: a 2018 Commission
   study on extending Regulation 924/2009 reports that Sweden notified an extension to the
   krona on 28 June 2002 (under Regulation 2560/2001); Commission sources disagree on whether
   Romania also did. 2021/1230 has no transitional rule on notifications made under 924/2009;
   Art. 15 and the references in Arts. 8, 10 and 12 suggest they continue to apply. The tests
   use a hypothetical future notification.
9. Arts. 8 to 12 oblige Member States; they are modelled as checks on a national framework
   (`NationalFramework`), not as an assessment of any Member State's law.
-/

namespace EuLaw.Finance.CrossBorderPayments

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Dates (Art. 14, Art. 16) -/

/-- Adoption of Regulation 2021/1230. -/
def adopted : Date := ⟨2021, 7, 14⟩
/-- Publication in OJ L 274 of 30 July 2021. -/
def published : Date := ⟨2021, 7, 30⟩
/-- Art. 16: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 16: 19 August 2021. -/
theorem inForce_eq : inForce = ⟨2021, 8, 19⟩ := by decide

/-- Publication of the amending Regulation 2024/886 (OJ L, 2024/886, 19.3.2024). -/
def amendPublished : Date := ⟨2024, 3, 19⟩
/-- Art. 6 of 2024/886: entry into force on the twentieth day following publication. -/
def amendInForce : Date := Institutions.OfficialJournal.entryIntoForce amendPublished none

/-- Art. 3(5) and Art. 6(2) in their current wording apply from 8 April 2024. -/
theorem amendInForce_eq : amendInForce = ⟨2024, 4, 8⟩ := by decide

/-- Art. 5b(3), second subparagraph, of Regulation 260/2012 (inserted by 2024/886): payment
    service providers in a Member State whose currency is not the euro comply with Art. 5b
    by 9 January 2027. -/
def nonEuroInstantChargeDate : Date := ⟨2027, 1, 9⟩

/-- Art. 14(1): the Commission's review report was due by 19 April 2022. -/
def reviewReportDue : Date := ⟨2022, 4, 19⟩
/-- Art. 14(2): the report covers at least 15 December 2019 to 19 October 2021. -/
def reviewPeriodStart : Date := ⟨2019, 12, 15⟩
/-- Art. 14(2): end of the period covered. -/
def reviewPeriodEnd : Date := ⟨2021, 10, 19⟩
/-- Art. 14(1)(b): date of adoption of Regulation 2019/518, start of the evaluation of
    volumes and charges. -/
def reg2019_518Adopted : Date := ⟨2019, 3, 19⟩

/-- Art. 14: the review period ends before the report is due, and the report falls due after
    the codification entered into force. -/
theorem review_dates_ordered :
    reg2019_518Adopted < reviewPeriodStart ∧ reviewPeriodStart < reviewPeriodEnd ∧
      reviewPeriodEnd < reviewReportDue ∧ inForce < reviewReportDue := by decide

/-! ## Currencies and Member States (Art. 1(2), Art. 13) -/

/-- Union currencies on 11 December 2026 (the euro and the six other national currencies of
    Member States) and, for completeness, any currency that is not a Union currency. -/
inductive Currency where
  | eur | czk | dkk | huf | pln | ron | sek
  | nonUnion
  deriving DecidableEq, Repr

/-- A currency of a Member State (Art. 4(5): "any Union currency"). -/
def Currency.isUnion : Currency → Bool
  | .nonUnion => false
  | _ => true

/-- National currency of each Member State on 11 December 2026 (Bulgaria: euro since
    1 January 2026). -/
def nationalCurrency : MemberState → Currency
  | .czechia => .czk
  | .denmark => .dkk
  | .hungary => .huf
  | .poland => .pln
  | .romania => .ron
  | .sweden => .sek
  | _ => .eur

/-- Art. 13: notification by a Member State whose currency is not the euro that it extends the
    Regulation to its national currency, with the date of publication in the Official Journal. -/
structure Notification where
  state : MemberState
  publishedOn : Date
  deriving DecidableEq, Repr

/-- Art. 13, second paragraph: the extension takes effect 14 days after publication. -/
def Notification.effective (n : Notification) : Date := n.publishedOn.addDays 14

/-- Art. 13: on date `t`, the Regulation has been extended to currency `c` by one of the
    notifications `ns`. Only a Member State that does not have the euro can notify. -/
def extendedTo (ns : List Notification) (t : Date) (c : Currency) : Bool :=
  ns.any fun n =>
    nationalCurrency n.state != .eur && nationalCurrency n.state == c && decide (n.effective ≤ t)

/-- Art. 1(2), first subparagraph: currencies covered on date `t`. -/
def coveredCurrency (ns : List Notification) (t : Date) (c : Currency) : Bool :=
  c == .eur || extendedTo ns t c

/-- Art. 13: an extension never takes effect before the fourteenth day after publication. -/
theorem extendedTo_after (n : Notification) (t : Date) (c : Currency)
    (h : extendedTo [n] t c = true) : n.publishedOn.toDays + 14 ≤ t.toDays := by
  simp [extendedTo] at h
  have h3 := h.2
  have : (n.publishedOn.addDays 14).toDays = n.publishedOn.toDays + 14 := by
    simp [Date.addDays]
  show n.publishedOn.toDays + 14 ≤ t.toDays
  have h4 : (n.effective).toDays ≤ t.toDays := h3
  simp only [Notification.effective] at h4
  omega

/-- Without any notification, only the euro is covered. -/
theorem covered_nil (t : Date) (c : Currency) : coveredCurrency [] t c = true ↔ c = .eur := by
  cases c <;> simp [coveredCurrency, extendedTo]

/-! ## Payments, definitions and scope (Arts. 1 and 2) -/

/-- Kinds of entity offering payment services (Art. 2, point (5)). -/
inductive ProviderKind where
  /-- A category of legal person in Art. 1(1) of Directive (EU) 2015/2366. -/
  | psd2Category
  /-- A natural or legal person referred to in Art. 32 of Directive 2015/2366. -/
  | art32Person
  /-- An institution listed in points (2) to (23) of Art. 2(5) of Directive 2013/36/EU that
      benefits from a Member State waiver under Art. 2(5) of Directive 2015/2366. -/
  | waivedInstitution
  deriving DecidableEq, Repr

/-- Art. 2, point (5): payment service provider. The duties of Arts. 3 to 6 bind only payment
    service providers, so waived institutions are outside them. -/
def ProviderKind.isPSP : ProviderKind → Bool
  | .waivedInstitution => false
  | _ => true

/-- Art. 2, point (5): a waived institution is never a payment service provider. -/
theorem waived_not_psp : ProviderKind.isPSP .waivedInstitution = false := rfl

/-- An electronically processed payment transaction (Art. 2, points (1), (2) and (7): placing,
    transferring or withdrawing funds, Art. 2, point (10)), initiated by a payment order
    (Art. 2, point (8)) of the payer or the payee (Art. 2, points (3), (4) and (6)). -/
structure Payment where
  /-- Location of the payer's payment service provider. -/
  payerPSP : MemberState
  /-- Location of the payee's payment service provider. -/
  payeePSP : MemberState
  /-- Kind of the payment service provider whose obligations are tested (Art. 2, point (5)). -/
  providerKind : ProviderKind := .psd2Category
  currency : Currency
  electronic : Bool := true
  /-- Art. 1(3): made by a payment service provider on its own account or on behalf of another
      payment service provider. -/
  pspOwnAccount : Bool := false
  /-- A currency conversion service is involved (Art. 1(2), second subparagraph). -/
  conversion : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2, point (1): cross-border payment. -/
def Payment.isCrossBorder (p : Payment) : Bool := p.electronic && decide (p.payerPSP ≠ p.payeePSP)

/-- Art. 2, point (2): national payment. -/
def Payment.isNational (p : Payment) : Bool := p.electronic && decide (p.payerPSP = p.payeePSP)

/-- Art. 1(2), first subparagraph, and Art. 1(3): scope of the Regulation (Arts. 3 and 6 in
    particular) on date `t`. -/
def inScope (ns : List Notification) (t : Date) (p : Payment) : Bool :=
  p.isCrossBorder && coveredCurrency ns t p.currency && !p.pspOwnAccount && p.providerKind.isPSP

/-- Art. 1(2), second subparagraph, and Art. 1(3): scope of Arts. 4 and 5 (national or
    cross-border payments in a Union currency involving a currency conversion service). -/
def inConversionScope (p : Payment) : Bool :=
  p.electronic && p.currency.isUnion && p.conversion && !p.pspOwnAccount && p.providerKind.isPSP

/-- Art. 2, points (1) and (2): an electronic payment is national or cross-border, never both. -/
theorem national_xor_crossBorder (p : Payment) (h : p.electronic = true) :
    (p.isNational = true ↔ p.isCrossBorder = false) := by
  by_cases hs : p.payerPSP = p.payeePSP <;> simp [Payment.isNational, Payment.isCrossBorder, h, hs]

/-- Art. 1(2): every cross-border euro payment is in scope, unless made by a payment service
    provider on its own account (Art. 1(3)) or the provider is a waived institution (Art. 2,
    point (5)). -/
theorem euro_crossBorder_inScope (ns : List Notification) (t : Date) (p : Payment)
    (hc : p.isCrossBorder = true) (he : p.currency = .eur) (ho : p.pspOwnAccount = false)
    (hk : p.providerKind.isPSP = true) : inScope ns t p = true := by
  simp [inScope, coveredCurrency, hc, he, ho, hk]

/-- Art. 1(2): a national payment is outside Art. 3 even in euro. -/
theorem national_not_inScope (ns : List Notification) (t : Date) (p : Payment)
    (h : p.isNational = true) : inScope ns t p = false := by
  have hcb : p.isCrossBorder = false := by
    by_cases hs : p.payerPSP = p.payeePSP
    · simp [Payment.isCrossBorder, hs]
    · simp [Payment.isNational, hs] at h
  simp [inScope, hcb]

/-- Art. 1(3): payments on a payment service provider's own account are never covered. -/
theorem ownAccount_excluded (ns : List Notification) (t : Date) (p : Payment)
    (h : p.pspOwnAccount = true) : inScope ns t p = false ∧ inConversionScope p = false := by
  simp [inScope, inConversionScope, h]

/-- Art. 1(2), second subparagraph: the conversion rules reach national payments, which the
    rest of the Regulation does not (a counterexample to "Arts. 4 and 5 only apply in scope"). -/
theorem conversion_scope_wider :
    ∃ p : Payment, inConversionScope p = true ∧ inScope [] ⟨2026, 12, 11⟩ p = false :=
  ⟨{ payerPSP := .sweden, payeePSP := .sweden, currency := .eur, conversion := true }, by decide⟩

/-- Users relevant for Art. 4(6) and Art. 10(3) (Art. 2, points (11) and (12)). -/
inductive UserKind where
  | consumer | microEnterprise | other
  deriving DecidableEq, Repr

/-- Art. 2, point (12), with Art. 2(3) of the Annex to Recommendation 2003/361/EC: fewer than
    10 persons and annual turnover or annual balance sheet total not exceeding EUR 2 million
    (amounts in cents), at the time of conclusion of the payment service contract. -/
def isMicroEnterprise (staff turnover balanceSheet : Nat) : Bool :=
  decide (staff < 10) && (decide (turnover ≤ 200000000) || decide (balanceSheet ≤ 200000000))

/-- Art. 2, point (9): a charge splits into the part linked to the payment transaction and the
    part for a currency conversion service. -/
structure Charge where
  transaction : Nat
  conversion : Nat
  deriving DecidableEq, Repr

/-- The total amount levied (Art. 2, point (9), "or a combination thereof"). -/
def Charge.total (c : Charge) : Nat := c.transaction + c.conversion

/-! ## Equal charges (Art. 3) -/

/-- Art. 3(1) and (2): the charge (excluding currency conversion charges, Art. 3(4)) that a
    payment service provider located in `home` must levy on a cross-border payment in currency
    `c`: its charge `natCharge` for the corresponding national payment of the same value, in the
    national currency of `home` for a payment in euro (paragraph 1), in the same currency for an
    opted-in currency (paragraph 2). `value` is the value in the comparison currency
    (assumption 3). Art. 3(3): identifying the corresponding national payment (`natCharge`) is
    the provider's task, guided where necessary by the competent authorities. -/
def art3Level (natCharge : Currency → Nat → Nat) (home : MemberState) (c : Currency)
    (value : Nat) : Nat :=
  if c = .eur then natCharge (nationalCurrency home) value else natCharge c value

/-- Art. 3(1): in the euro area the comparison is with national euro payments. -/
theorem art3Level_euroArea (f : Currency → Nat → Nat) (home : MemberState) (c : Currency)
    (v : Nat) (h : nationalCurrency home = .eur) : art3Level f home c v = f c v := by
  unfold art3Level; split <;> simp_all

/-- A cross-border credit transfer in euro by a user of a payment service provider located in
    `home`, on date `date` (Art. 3(1) and (5)). -/
structure CrossBorderEuroCT where
  home : MemberState
  instant : Bool
  date : Date
  deriving DecidableEq, Repr

/-- The provider's charges for national credit transfers in the national currency of the
    same value: instant and non-instant (assumption 4). -/
structure NationalCharges where
  instant : Nat
  nonInstant : Nat
  deriving DecidableEq, Repr

/-- Art. 3(1): the charge for the corresponding national payment. -/
def art31Level (nc : NationalCharges) (instant : Bool) : Nat :=
  if instant then nc.instant else nc.nonInstant

/-- Art. 3(5) (inserted by 2024/886): Art. 3(1) does not apply where Art. 5b(1) of Regulation
    260/2012 would require a provider located in a Member State without the euro to levy, on a
    cross-border instant credit transfer in euro, a lower charge than Art. 3(1) would give, that
    is where its national instant transfers cost more than its non-instant ones (assumption 4).
    Art. 5b binds such providers from 9 January 2027. -/
def art35Disapplies (x : CrossBorderEuroCT) (nc : NationalCharges) : Bool :=
  x.instant && nationalCurrency x.home != .eur && decide (nonEuroInstantChargeDate ≤ x.date) &&
    decide (nc.nonInstant < nc.instant)

/-- Art. 3(1), with Art. 3(5) and Art. 5b(1) of Regulation 260/2012: the transaction charge
    `charge` on the cross-border euro credit transfer complies. Where Art. 3(5) applies, Art. 5b(1)
    caps the charge at the charge for a cross-border non-instant credit transfer in euro. -/
def compliant (x : CrossBorderEuroCT) (nc : NationalCharges) (charge : Nat) : Bool :=
  if art35Disapplies x nc then decide (charge ≤ nc.nonInstant)
  else charge == art31Level nc x.instant

/-- Art. 3(4): currency conversion charges are outside the comparison: only the transaction
    part of the charge is tested. -/
def compliantCharge (x : CrossBorderEuroCT) (nc : NationalCharges) (c : Charge) : Bool :=
  compliant x nc c.transaction

/-- Art. 3(4): the currency conversion charge never affects compliance with Art. 3. -/
theorem conversion_irrelevant (x : CrossBorderEuroCT) (nc : NationalCharges) (t a b : Nat) :
    compliantCharge x nc ⟨t, a⟩ = compliantCharge x nc ⟨t, b⟩ := rfl

/-- Art. 3(5) concerns only providers in a Member State whose currency is not the euro. -/
theorem art35_euroArea (x : CrossBorderEuroCT) (nc : NationalCharges)
    (h : nationalCurrency x.home = .eur) : art35Disapplies x nc = false := by
  simp [art35Disapplies, h]

/-- Art. 3(5) cannot take effect before 9 January 2027 (Art. 5b(3) of 260/2012). -/
theorem art35_not_before (x : CrossBorderEuroCT) (nc : NationalCharges)
    (h : x.date < nonEuroInstantChargeDate) : art35Disapplies x nc = false := by
  have : ¬ (nonEuroInstantChargeDate ≤ x.date) := fun h' =>
    Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [art35Disapplies, this]

/-- Art. 3(5) never touches non-instant credit transfers. -/
theorem art35_instant_only (x : CrossBorderEuroCT) (nc : NationalCharges)
    (h : x.instant = false) : art35Disapplies x nc = false := by
  simp [art35Disapplies, h]

/-- Art. 3(1) and (5): a compliant cross-border euro credit transfer never costs more than the
    corresponding national payment in the national currency. -/
theorem compliant_le_national (x : CrossBorderEuroCT) (nc : NationalCharges) (charge : Nat)
    (h : compliant x nc charge = true) : charge ≤ art31Level nc x.instant := by
  unfold compliant at h
  cases hd : art35Disapplies x nc
  · simp only [hd] at h
    simp at h
    omega
  · simp [hd] at h
    simp [art35Disapplies] at hd
    have hi : x.instant = true := hd.1.1.1
    have hlt := hd.2
    simp [art31Level, hi]
    omega

/-- Art. 3(1): outside Art. 3(5) the charge is exactly that of the corresponding national
    payment: neither more nor less. -/
theorem compliant_iff_eq (x : CrossBorderEuroCT) (nc : NationalCharges) (charge : Nat)
    (h : art35Disapplies x nc = false) :
    compliant x nc charge = true ↔ charge = art31Level nc x.instant := by
  simp [compliant, h]

/-- Art. 3(5) with Art. 5b(1) of 260/2012: from 9 January 2027, a compliant cross-border
    instant credit transfer in euro by a provider outside the euro area never costs more than
    a cross-border non-instant one (recital 30 of 2024/886). -/
theorem instant_le_nonInstant (x : CrossBorderEuroCT) (nc : NationalCharges) (charge : Nat)
    (hi : x.instant = true) (hne : nationalCurrency x.home ≠ .eur)
    (hd : nonEuroInstantChargeDate ≤ x.date) (h : compliant x nc charge = true) :
    charge ≤ nc.nonInstant := by
  by_cases hlt : nc.nonInstant < nc.instant
  · have hdis : art35Disapplies x nc = true := by simp [art35Disapplies, hi, hne, hd, hlt]
    simp [compliant, hdis] at h
    exact h
  · have hdis : art35Disapplies x nc = false := by simp [art35Disapplies, hlt]
    simp [compliant, hdis, art31Level, hi] at h
    omega

/-- Before 9 January 2027, Art. 3(1) can oblige a provider outside the euro area to charge
    more for a cross-border instant credit transfer in euro than for a non-instant one: the
    conflict that Art. 3(5) resolves only from that date. -/
theorem instant_dearer_before_2027 :
    ∃ (x : CrossBorderEuroCT) (nc : NationalCharges),
      compliant x nc 500 = true ∧ compliant x nc 0 = false ∧ nc.nonInstant = 0 :=
  ⟨⟨.sweden, true, ⟨2026, 12, 11⟩⟩, ⟨500, 0⟩, by decide, by decide, rfl⟩

/-! ## Currency conversion mark-up (Art. 4(1) and (2)) -/

/-- Art. 4(1): the total currency conversion charges expressed as a percentage mark-up over the
    latest available ECB euro foreign exchange reference rates, in basis points (assumption 2).
    The payer pays `paid` minor units of a currency whose reference rate is `rPayer` (units per
    euro times 10 000) and the payee receives `received` minor units of a currency with rate
    `rPayee`. The mark-up is `paid * rPayee / (received * rPayer) - 1`, rounded down; zero if the
    payer pays no more than at the reference rate. -/
def markUpBps (paid received rPayer rPayee : Nat) : Nat :=
  (paid * rPayee - received * rPayer) * 10000 / (received * rPayer)

/-- The ECB reference rate of the euro itself (1.0000). -/
def euroRate : Nat := 10000

/-- The amount, in the payer's currency, that a provider applying a mark-up of `m` basis points
    over the reference rate charges for `received` units for the payee (rounded down). -/
def quote (received rPayer rPayee m : Nat) : Nat :=
  received * rPayer * (10000 + m) / (rPayee * 10000)

/-- Art. 4(1): a provider that prices with the mark-up it discloses never charges more than
    the disclosed mark-up: the computed mark-up is at most the disclosed one. -/
theorem markUp_quote_le (received rPayer rPayee m : Nat) :
    markUpBps (quote received rPayer rPayee m) received rPayer rPayee ≤ m := by
  unfold markUpBps quote
  have h1 := Nat.div_mul_le_self (received * rPayer * (10000 + m)) (rPayee * 10000)
  generalize received * rPayer * (10000 + m) / (rPayee * 10000) = A at h1 ⊢
  generalize hB : received * rPayer = B at h1 ⊢
  apply Nat.div_le_of_le_mul
  rw [← Nat.mul_assoc, Nat.mul_add] at h1
  rw [Nat.sub_mul]
  generalize A * rPayee = P at h1 ⊢
  generalize B * m = R at h1 ⊢
  omega

/-- Art. 4(1): a higher amount for the payer never shows a lower mark-up. -/
theorem markUp_mono {p q : Nat} (h : p ≤ q) (received rPayer rPayee : Nat) :
    markUpBps p received rPayer rPayee ≤ markUpBps q received rPayer rPayee := by
  unfold markUpBps
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_right
  apply Nat.sub_le_sub_right
  exact Nat.mul_le_mul_right _ h

/-- Art. 4(1): paying no more than at the reference rate means a zero mark-up. -/
theorem markUp_zero {paid received rPayer rPayee : Nat}
    (h : paid * rPayee ≤ received * rPayer) : markUpBps paid received rPayer rPayee = 0 := by
  simp [markUpBps, Nat.sub_eq_zero_of_le h]

/-- Art. 4(1): the disclosed mark-up matches the one computed from the amounts. -/
def disclosureCorrect (disclosed paid received rPayer rPayee : Nat) : Bool :=
  disclosed == markUpBps paid received rPayer rPayee

/-- Art. 4(1) and (2): disclosure duties of the payer's payment service provider. -/
structure ProviderDisclosure where
  /-- Art. 4(1): mark-up disclosed to the payer before the payment transaction is initiated. -/
  markUpBeforeInitiation : Bool
  /-- Art. 4(2): mark-up made public on a broadly available electronic platform. -/
  markUpPublished : Bool
  /-- Art. 4(7): free of charge. -/
  free : Bool
  /-- Art. 4(7): neutral and comprehensible. -/
  neutral : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1), (2) and (7) for the payer's provider. -/
def ProviderDisclosure.compliant (d : ProviderDisclosure) : Bool :=
  d.markUpBeforeInitiation && d.markUpPublished && d.free && d.neutral

/-! ## Conversion at the ATM or point of sale (Art. 4(3), (4) and (7)) -/

/-- What a party offering currency conversion at an ATM or point of sale shows. -/
structure PointOfSaleDisclosure where
  /-- Art. 4(1) and (4): mark-up disclosed and clearly displayed before initiation. -/
  markUpShown : Bool
  /-- Art. 4(3)(a): amount to be paid to the payee in the payee's currency. -/
  payeeAmountShown : Bool
  /-- Art. 4(3)(b): amount to be paid by the payer in the currency of the payer's account. -/
  payerAmountShown : Bool
  /-- Art. 4(4): payer told that it can pay in the payee's currency and have its own provider
      convert. -/
  payeeCurrencyOptionShown : Bool
  /-- Art. 4(4): the information of Art. 4(1) and (3) on a durable medium after initiation. -/
  durableMedium : Bool
  /-- Art. 4(7). -/
  free : Bool
  /-- Art. 4(7). -/
  neutral : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1), (3), (4) and (7) for the party offering conversion at an ATM or point of sale. -/
def PointOfSaleDisclosure.compliant (d : PointOfSaleDisclosure) : Bool :=
  d.markUpShown && d.payeeAmountShown && d.payerAmountShown && d.payeeCurrencyOptionShown &&
    d.durableMedium && d.free && d.neutral

/-- Art. 4(4): hiding the option to pay in the payee's currency is always a breach. -/
theorem pos_needs_option (d : PointOfSaleDisclosure) (h : d.payeeCurrencyOptionShown = false) :
    d.compliant = false := by
  simp [PointOfSaleDisclosure.compliant, h]

/-! ## Electronic messages (Art. 4(5) and (6)) -/

/-- A payment card linked to an account and the user's choices under Art. 4(6). -/
structure Card where
  accountCurrency : Currency
  /-- Art. 4(6), second subparagraph: opt-out from the electronic messages. -/
  optedOut : Bool := false
  user : UserKind := .consumer
  /-- Art. 4(6), third subparagraph: agreement that Art. 4(5) and (6) do not apply (possible
      only where the user is not a consumer). -/
  waiver : Bool := false
  deriving DecidableEq, Repr

/-- Where the card is used. -/
inductive Channel where
  | atm | pointOfSale
  deriving DecidableEq, Repr

/-- A payment order received by the payer's provider (cash withdrawal or payment). -/
structure Order where
  date : Date
  currency : Currency
  channel : Channel := .pointOfSale
  deriving DecidableEq, Repr

/-- Art. 4(5), first subparagraph: an order in a Union currency other than the account
    currency calls for a message. -/
def triggers (c : Card) (o : Order) : Bool :=
  o.currency.isUnion && o.currency != c.accountCurrency

/-- Same calendar month (assumption 5). -/
def sameMonth (a b : Date) : Bool := a.year == b.year && a.month == b.month

/-- Art. 4(5), second subparagraph: walk through the orders in chronological order, sending a
    message for the first triggering order in each currency in each calendar month. `sent`
    holds the messages already sent (most recent first). -/
def messagesAux (c : Card) : List Order → List Order → List Order
  | sent, [] => sent.reverse
  | sent, o :: os =>
    if triggers c o && !(sent.any fun m => m.currency == o.currency && sameMonth m.date o.date)
    then messagesAux c (o :: sent) os
    else messagesAux c sent os

/-- Art. 4(6): the waiver only works for a user that is not a consumer. -/
def Card.exempt (c : Card) : Bool := c.optedOut || (c.waiver && c.user != .consumer)

/-- Art. 4(5) and (6): the orders for which the provider sends an electronic message with the
    mark-up. -/
def messages (c : Card) (os : List Order) : List Order :=
  if c.exempt then [] else messagesAux c [] os

/-- Art. 4(6), second subparagraph: after an opt-out no message is sent. -/
theorem messages_optedOut (c : Card) (os : List Order) (h : c.optedOut = true) :
    messages c os = [] := by
  simp [messages, Card.exempt, h]

/-- Art. 4(6), third subparagraph: a consumer cannot waive the messages by agreement. -/
theorem consumer_waiver_ineffective (c : Card) (os : List Order) (hc : c.user = .consumer)
    (ho : c.optedOut = false) : messages c os = messagesAux c [] os := by
  simp [messages, Card.exempt, hc, ho]

theorem messagesAux_none (c : Card) (os : List Order) (h : ∀ o ∈ os, triggers c o = false) :
    ∀ sent, messagesAux c sent os = sent.reverse := by
  induction os with
  | nil => intro sent; rfl
  | cons o os ih =>
    intro sent
    have ho : triggers c o = false := h o (List.mem_cons_self ..)
    simp only [messagesAux, ho, Bool.false_and]
    exact ih (fun o' ho' => h o' (List.mem_cons_of_mem _ ho')) sent

/-- Art. 4(5): orders in the currency of the account never trigger a message. -/
theorem messages_accountCurrency (c : Card) (os : List Order)
    (h : ∀ o ∈ os, o.currency = c.accountCurrency) : messages c os = [] := by
  unfold messages
  split
  · rfl
  · rw [messagesAux_none c os (fun o ho => by simp [triggers, h o ho]) []]
    rfl

/-- Art. 4(5): orders in a currency that is not a Union currency never trigger a message. -/
theorem messages_nonUnion (c : Card) (os : List Order)
    (h : ∀ o ∈ os, o.currency = .nonUnion) : messages c os = [] := by
  unfold messages
  split
  · rfl
  · rw [messagesAux_none c os (fun o ho => by simp [triggers, h o ho, Currency.isUnion]) []]
    rfl

/-! ## Credit transfers initiated online (Art. 5) -/

/-- An online credit transfer with currency conversion by the payer's provider. -/
structure OnlineTransfer where
  /-- Art. 5(1): initiated online directly, on the provider's website or mobile app. -/
  online : Bool
  /-- Art. 5(1): currency conversion service offered by the payer's provider. -/
  conversionByPayerPSP : Bool
  /-- Amount in the payer's account currency at the reference rate. -/
  principal : Nat
  /-- Estimated currency conversion charges. -/
  conversionCharges : Nat
  /-- Transaction fee. -/
  fee : Nat
  deriving DecidableEq, Repr

/-- What the provider communicates before initiation. -/
structure TransferDisclosure where
  estimatedConversionCharges : Option Nat
  estimatedTotal : Option Nat
  estimatedPayeeAmount : Option Nat
  clearNeutral : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1) and (2) apply (assumption 6). -/
def OnlineTransfer.art5Applies (x : OnlineTransfer) : Bool := x.online && x.conversionByPayerPSP

/-- Art. 5(2): estimated total amount in the payer's currency, including any transaction fee
    and any currency conversion charges. -/
def OnlineTransfer.estimatedTotal (x : OnlineTransfer) : Nat :=
  x.principal + x.conversionCharges + x.fee

/-- Art. 5(1) and (2): the disclosure before initiation complies. -/
def art5Compliant (x : OnlineTransfer) (d : TransferDisclosure) : Bool :=
  !x.art5Applies ||
    (d.estimatedConversionCharges == some x.conversionCharges &&
      d.estimatedTotal == some x.estimatedTotal && d.estimatedPayeeAmount.isSome && d.clearNeutral)

/-- Art. 5(2): the total disclosed covers the fee and the conversion charges. -/
theorem art5_total_includes (x : OnlineTransfer) (d : TransferDisclosure) (tot : Nat)
    (ha : x.art5Applies = true) (hc : art5Compliant x d = true) (ht : d.estimatedTotal = some tot) :
    x.fee + x.conversionCharges ≤ tot := by
  simp [art5Compliant, ha, ht] at hc
  have := hc.1.1.2
  simp [OnlineTransfer.estimatedTotal] at this
  omega

/-! ## IBAN and BIC (Art. 6) -/

/-- Art. 6(1): IBAN and BIC are communicated, and shown on statements, free of charge. -/
def art61Compliant (communicated onStatements : Bool) (fee : Nat) : Bool :=
  communicated && onStatements && fee == 0

/-- Art. 6(2) as replaced by 2024/886: a payment instructed without IBAN (and, where
    appropriate, BIC). -/
structure IbanCase where
  ibanGiven : Bool
  /-- The related BIC was given, where appropriate under Regulation 260/2012 (`true` when the
      BIC is not required). -/
  bicGivenWhereAppropriate : Bool
  /-- The additional charges were agreed with the user. -/
  agreed : Bool
  /-- The user was informed of their amount in good time before being bound. -/
  informedInGoodTime : Bool
  /-- The provider's cost of handling the payment without IBAN (assumption 7). -/
  cost : Nat
  deriving DecidableEq, Repr

/-- Art. 6(2): whether an additional charge `extra` on top of the Art. 3(1) charge is allowed. -/
def additionalChargeAllowed (c : IbanCase) (extra : Nat) : Bool :=
  extra == 0 ||
    (!(c.ibanGiven && c.bicGivenWhereAppropriate) && c.agreed && c.informedInGoodTime &&
      decide (extra ≤ c.cost))

/-- Art. 6(2): when the user gives the IBAN and, where appropriate, the BIC, no charge on top of
    Art. 3(1) is allowed. -/
theorem iban_no_extra (c : IbanCase) (extra : Nat) (hi : c.ibanGiven = true)
    (hb : c.bicGivenWhereAppropriate = true) (h : additionalChargeAllowed c extra = true) :
    extra = 0 := by
  simp [additionalChargeAllowed, hi, hb] at h
  exact h

/-- Art. 6(2): any additional charge is bounded by the cost. -/
theorem extra_le_cost (c : IbanCase) (extra : Nat) (h : additionalChargeAllowed c extra = true) :
    extra ≤ c.cost := by
  simp [additionalChargeAllowed] at h
  omega

/-- Art. 6(3): a supplier accepting payments covered by the Regulation communicates its IBAN
    and its provider's BIC on its invoices, where appropriate. -/
def art63Compliant (appropriate ibanOnInvoice bicOnInvoice : Bool) : Bool :=
  !appropriate || (ibanOnInvoice && bicOnInvoice)

/-! ## Balance of payments reporting (Art. 7) -/

/-- National reporting for balance of payments statistics. -/
inductive BopReporting where
  /-- Art. 7(1): settlement-based reporting obligations on providers. -/
  | settlementBased
  /-- Art. 7(2): collection of aggregated data or readily available information. -/
  | aggregated (noStpImpact fullyAutomatable : Bool)
  deriving DecidableEq, Repr

/-- Art. 7: whether a Member State may impose the reporting. -/
def bopAllowed : BopReporting → Bool
  | .settlementBased => false
  | .aggregated s a => s && a

/-! ## Enforcement and redress (Arts. 8 to 12) -/

/-- Art. 12: penalties. -/
structure Penalties where
  laidDown : Bool
  effective : Bool
  proportionate : Bool
  dissuasive : Bool
  deriving DecidableEq, Repr

/-- What a Member State must have in place under Arts. 8 to 12. -/
structure NationalFramework where
  /-- Art. 8, first paragraph. -/
  competentAuthorities : Bool
  /-- Art. 8, third paragraph: effective monitoring and all necessary measures. -/
  monitoring : Bool
  /-- Art. 8, second paragraph, Art. 10(2) and Art. 12: changes notified to the Commission
      without delay. -/
  changesNotified : Bool
  /-- Art. 9(1): complaint procedures before the competent authorities. -/
  complaints : Bool
  /-- Art. 9(2): complainants informed of out-of-court procedures, where appropriate. -/
  informsOfRedress : Bool
  /-- Art. 10(1): out-of-court complaint and redress bodies. -/
  adrBodies : Bool
  /-- Art. 10(3): option to limit Art. 10 to consumers and micro-enterprises. -/
  adrLimited : Bool
  /-- Art. 10(3): the Commission informed of the limitation. -/
  limitationNotified : Bool
  /-- Art. 11: cross-border cooperation ensured. -/
  cooperation : Bool
  /-- Art. 12. -/
  penalties : Penalties
  deriving DecidableEq, Repr

/-- Arts. 8 to 12: the framework complies. -/
def NationalFramework.compliant (f : NationalFramework) : Bool :=
  f.competentAuthorities && f.monitoring && f.changesNotified && f.complaints &&
    f.informsOfRedress && f.adrBodies && (!f.adrLimited || f.limitationNotified) &&
    f.cooperation && f.penalties.laidDown && f.penalties.effective &&
    f.penalties.proportionate && f.penalties.dissuasive

/-- Art. 10(1) and (3): whether a user of kind `k` has access to out-of-court redress. -/
def adrAvailable (f : NationalFramework) (k : UserKind) : Bool :=
  f.adrBodies && (!f.adrLimited || k != .other)

/-- Art. 10(3): consumers and micro-enterprises always keep access to out-of-court redress in a
    compliant Member State. -/
theorem adr_consumer_micro (f : NationalFramework) (k : UserKind) (h : f.compliant = true)
    (hk : k ≠ .other) : adrAvailable f k = true := by
  simp [NationalFramework.compliant] at h
  cases k <;> simp_all [adrAvailable]

/-! ## Repeal and correlation table (Art. 15, Annex II) -/

/-- Annex II: provisions of Regulation 924/2009 and their counterpart in 2021/1230 (`none`:
    no counterpart). -/
def correlation : List (String × Option String) :=
  [("Article 1(1), (2) and (3)", some "Article 1(1), (2) and (3)"),
   ("Article 1(4)", none),
   ("Article 2", some "Article 2"),
   ("Article 3(1)", some "Article 3(1)"),
   ("Article 3(1a)", some "Article 3(2)"),
   ("Article 3(2)", some "Article 3(3)"),
   ("Article 3(4)", some "Article 3(4)"),
   ("Article 3a", some "Article 4"),
   ("Article 3b", some "Article 5"),
   ("Article 4(1)", some "Article 6(1)"),
   ("Article 4(3)", some "Article 6(2)"),
   ("Article 4(4)", some "Article 6(3)"),
   ("Article 5", some "Article 7"),
   ("Article 6", none),
   ("Article 7", none),
   ("Article 9, first paragraph", some "Article 8, first paragraph"),
   ("Article 9, second paragraph", some "Article 8, second paragraph"),
   ("Article 9, third paragraph", none),
   ("Article 9, fourth paragraph", some "Article 8, third paragraph"),
   ("Article 10(1), first subparagraph", some "Article 9(1)"),
   ("Article 10(1), second subparagraph", none),
   ("Article 10(2)", some "Article 9(2)"),
   ("Article 11", some "Article 10"),
   ("Article 12", some "Article 11"),
   ("Article 13", some "Article 12"),
   ("Article 14(1)", some "Article 13"),
   ("Article 14(2)", none),
   ("Article 14(3)", none),
   ("Article 15", some "Article 14"),
   ("Article 16", some "Article 15"),
   ("Article 17", some "Article 16")]

/-- Art. 15, second paragraph: a reference to a provision of the repealed Regulation 924/2009
    is read as a reference to its counterpart (`none` when the provision has no counterpart or is
    not in the table). -/
def construeReference (old : String) : Option String :=
  (correlation.find? (·.1 == old)).bind (·.2)

/-- Art. 15: Regulation 924/2009 is repealed from the entry into force of 2021/1230 (Art. 16). -/
def reg924Repealed (t : Date) : Bool := decide (inForce ≤ t)

end EuLaw.Finance.CrossBorderPayments
