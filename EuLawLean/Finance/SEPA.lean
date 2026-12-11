import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Economy.Euro
import EuLawLean.Finance.CrossBorderPayments

/-!
# SEPA Regulation (EU) No 260/2012, with the instant payments rules of Regulation (EU) 2024/886 (partial)

Regulation (EU) No 260/2012 of the European Parliament and of the Council of 14 March 2012
establishing technical and business requirements for credit transfers and direct debits in euro
and amending Regulation (EC) No 924/2009, OJ L 94, 30.3.2012, p. 22,
ELI http://data.europa.eu/eli/reg/2012/260/oj.

## Version used

Consolidated version 02012R0260-20240408 (CELLAR), which incorporates M1 Regulation (EU)
No 248/2014 (migration deadlines, Art. 16(1)) and M2 Regulation (EU) 2024/886 (instant credit
transfers: Arts. 2(1a) to (1f), 5a to 5d, 11(1a) to (1d), 15(2) to (6), 16(9)). CELLAR records
no other amending act; 2024/886 entered into force on 8 April 2024 (see
`CrossBorderPayments.amendInForce_eq`), the date of the consolidated version. The text as
consolidated on 8 April 2024 is therefore the text applicable on 11 December 2026.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(1) and (2): credit transfers and direct debits in euro where both PSPs, or the sole
  PSP, are in the Union; exclusions for own-account transactions of PSPs, large-value payment
  systems (except direct debits the payer did not ask to route there), cards and devices
  (unless they only generate a credit transfer or direct debit to or from an account identified
  by BBAN or IBAN), money remittance, electronic money (same proviso).
* Art. 2(1a): instant credit transfer, executed immediately, 24 hours a day and on any calendar
  day; Art. 2(26) and (27): cross-border and national payment transactions.
* Art. 3(1) and (2): a PSP reachable for national credit transfers (direct debits) is reachable
  for Union-wide scheme transactions from any Member State; Art. 3(3): for direct debits only
  where the direct debit is available to consumers as payers.
* Art. 4(1): same rules for national and cross-border transactions; participants are a
  majority of PSPs within a majority of Member States and a majority of PSPs within the Union;
  only Member States and PSPs offering the service count where neither party is a consumer.
  Art. 4(4): temporary exemption for a new entrant scheme with participants in at least eight
  Member States, for at most 3 years. Art. 4(5): effective by 1 February 2014.
* Art. 5(3)(d): payer rights to limit, verify and block direct debits, not required where
  neither payer nor payee is a consumer; Art. 5(6): verification of each direct debit when the
  framework agreement gives no refund right; Art. 5(7): no BIC required after 1 February 2014
  (national) and 1 February 2016 (cross-border); Art. 5(8): no charge for card read-out
  mandates.
* Art. 5a(1): a PSP offering credit transfers offers instant credit transfers to all PSUs, and
  every account reachable for credit transfers is reachable for instant ones at all times.
* Art. 5a(2): non-euro derogation with prior permission, limit per transaction set by the
  authority and not lower than EUR 25 000, permission for one year, renewable.
* Art. 5a(3): time of receipt (moment of receipt, agreed time, input of a non-electronic
  order, unpacking of a package, conversion into euro).
* Art. 5a(4)(c): funds available on the payee's account and completion confirmed within
  10 seconds of the time of receipt; Art. 5a(4)(e): the payer is informed on confirmation or
  at the 10 seconds mark; Art. 5a(5): the payer's account is restored if no confirmation is
  received within 10 seconds.
* Art. 5a(6): user limit per day or per transaction; an order exceeding it is not executed.
* Art. 5a(7): packages of instant transfers offered as for other transfers, with no lower
  limit on the number of orders.
* Art. 5a(8): euro area PSPs receive by 9 January 2025 and send by 9 October 2025; non-euro
  PSPs receive by 9 January 2027 and send by 9 July 2027, with a derogation for sending from
  national-currency accounts until 9 June 2028; electronic money and payment institutions by
  9 April 2027 (euro area), receive by 9 April 2027 and send by 9 July 2027 (non-euro).
* Art. 5b(1): charges for instant credit transfers not higher than for other credit transfers
  of corresponding type; Art. 5b(2): verification of the payee free of charge; Art. 5b(3):
  9 January 2025 (euro) and 9 January 2027 (non-euro).
* Art. 5c(1): verification of the payee before authorisation (match, close match with the
  name shown, no match with a notification and a warning); Art. 5c(5): the payer can always
  authorise; Art. 5c(6): opt-out for non-consumers submitting packages; Art. 5c(8): no
  liability where the PSP complied, refund where the payer's PSP or the PISP failed and the
  transaction was defectively executed, recourse against the payee's PSP or PISP;
  Art. 5c(9): 9 October 2025 (euro) and 9 July 2027 (non-euro).
* Art. 5d: screening of PSUs against targeted financial restrictive measures at least once
  every calendar day and immediately after new measures, no screening of that kind during the
  execution of an instant transfer; from 9 January 2025.
* Art. 6: technical requirements by 1 February 2014; Art. 8(1) for direct debits by
  1 November 2012 (cross-border) and 1 February 2017 (national).
* Art. 7: legacy mandates given before 1 February 2014 remain valid; unconditional refunds only
  where the existing mandate provided for them.
* Art. 8: no multilateral interchange fee per direct debit; for R-transactions only under the
  conditions of Art. 8(2), the fee not exceeding the costs of the most cost-efficient
  comparable PSP; Art. 8(3): also for unilateral and bilateral arrangements.
* Art. 9(1) and (2): neither the payer nor the payee may specify the Member State of the
  other's payment account, provided that it is reachable under Art. 3; read with Case C-28/18
  Verein für Konsumenteninformation v Deutsche Bahn (operative part and paras 29 to 34 read
  in this run): a clause excluding SEPA direct debit for payers not resident in the payee's
  Member State is precluded, whatever other payment methods are offered.
* Art. 11(1a): penalties for Arts. 5a to 5d by 9 April 2025; Art. 11(1b): maximum fines for
  Art. 5d of at least 10 % of total annual net turnover (legal persons) or EUR 5 000 000
  (natural persons); Art. 11(1c): no penalty for announced planned maintenance; Art. 11(2):
  no penalties on consumers.
* Art. 14(2): delegation for 5 years from 31 March 2012, tacitly extended; Art. 14(5):
  objection period of 3 months, extendable by 3 months.
* Art. 15(2): Commission report by 9 October 2028; Art. 15(3): PSP reports every 12 months,
  the first on 9 April 2025; Art. 15(6): report by 9 April 2027.
* Art. 16(1): legacy formats until 1 August 2014, penalties from 2 August 2014, BBAN
  conversion services until 1 February 2016; Art. 16(2) and (8): non-euro Member States by
  31 October 2016; Art. 16(3): waiver for niche products below 10 % market share until
  1 February 2016; Art. 16(9): a Member State adopting the euro before 9 April 2027.
* Art. 18: entry into force on the day following publication (31 March 2012).
* Annex point 1: IBAN, ISO 20022 XML, remittance field of 140 characters, no minimum amount,
  schemes not obliged above EUR 999 999 999,99.

## Not modelled

Art. 2 (other definitions), Art. 5(1), (2) and (3)(a) to (c) and the data elements of Annex
points 2 and 3 (lists of fields), Art. 4(2) and (3) (technical interoperability, qualitative),
Art. 5c(2) to (4) (payment initiation service providers, robust procedures, paper orders), Art. 10 (competent authorities), Art. 12
(out-of-court redress), Art. 13 (delegation), Art. 17 (amendments to Regulation 924/2009, since
codified as Regulation 2021/1230, see `CrossBorderPayments`).

The refund right of eight weeks for direct debits is not stated in this Regulation: it is in
Art. 76 of Directive (EU) 2015/2366, modelled in `EuLawLean.Finance.PaymentServices`. This
Regulation only presupposes refund rights (Art. 5(3)(d)(ii), Art. 5(6)) and keeps those of
legacy mandates (Art. 7(2)).

## Assumptions

1. Amounts are in cents; instant transfer times are in milliseconds on a continuous clock,
   since instant transfers run 24 hours a day on any calendar day (Art. 2(1a)), so no working
   day rule applies. "Within 10 seconds" is read as at most 10 000 ms after the time of
   receipt.
2. Art. 5a(4)(c) requires the payee's PSP both to credit and to confirm within 10 seconds;
   Art. 5a(5) looks at receipt of the confirmation by the payer's PSP. The model keeps both
   times: a late confirmation triggers the restoration of the payer's account even if the
   payee was credited in time.
3. Art. 5a(8): "by" a date is read as "from that date". The derogation of the third
   subparagraph ("until 9 June 2028") is read as applying on days before 9 June 2028, and only
   to PSPs under the second subparagraph (not to electronic money and payment institutions,
   which have their own fifth subparagraph).
4. Art. 16(9): "within one year" of the introduction of the euro is the same calendar date one
   year later (`Date.addMonths 12`); the result is capped by the non-euro date and floored by
   the euro date of the Article concerned, for each PSP category. For a Member State that
   adopted the euro long before 2024 the formula gives the euro date. For a Member State that
   has not adopted the euro by 9 April 2027 the non-euro date applies.
5. Euro adoption dates are those of `Economy.Euro.adoption` (Bulgaria 1 January 2026); the
   cross-check with `CrossBorderPayments.nationalCurrency` on 11 December 2026 is proved.
6. Art. 9: the proviso "reachable in accordance with Article 3" is read through Art. 3(3): for
   direct debits, only direct debits available to consumers as payers make an account
   reachable under Art. 3(2). Following C-28/18 paras 29 to 31, a residence condition is
   treated as an indirect specification of the Member State of the account; the model extends
   this to any residence list that excludes a Member State (the operative part concerns
   residence in the payee's own Member State). For credit transfers accepted by a payee
   (Art. 9(2)), the payer's account is taken as reachable when the payer's PSP is reachable for
   national credit transfers: Art. 3(1) speaks of the payee's PSP, so the model applies it by
   analogy to the PSP holding the account whose location would be specified.
7. Art. 4(1)(b): "majority" is read as strictly more than half. For consumer schemes the
   majority of Member States is counted against all 27 Member States (a Member State missing
   from the counts has no participants); for business-to-business schemes only the listed
   Member States with PSPs offering the service count.
8. Art. 5b(1): "corresponding type" is modelled by a type of transfer (sending or receiving,
   initiation channel, national or cross-border); the comparison is made type by type.
9. Art. 5c(1)(a): a close match is answered by showing the name of the account holder; a
   mismatch by a notification and the warning of Art. 5c(7). The payee's PSP's failure is
   treated as a failure of the service of Art. 5c(1), as the third subparagraph of Art. 5c(8)
   assumes.
10. Art. 5d(1): "immediately" after new measures is read at day granularity (same calendar
    day).
11. Art. 2(8) and Arts. 5 and 10 still refer to Directive 2007/64/EC and Directive 95/46/EC;
    the references are kept as in the text.
-/

namespace EuLaw.Finance.SEPA

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 4(5), 5(7), 6, 14, 15, 16, 18) -/

/-- Art. 18: publication in OJ L 94 of 30 March 2012. -/
def published : Date := ⟨2012, 3, 30⟩

/-- Art. 18: entry into force on the day following that of its publication. -/
def inForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 18: the Regulation entered into force on 31 March 2012 (also the start of the
    delegation period of Art. 14(2)). -/
theorem inForce_eq : inForce = ⟨2012, 3, 31⟩ := by decide

/-- Art. 4(5), Art. 6(1) and (2): SEPA migration end-date, 1 February 2014. -/
def migrationDate : Date := ⟨2014, 2, 1⟩

/-- Art. 5(7), Art. 16(1) third subparagraph, (3) to (6): end-date for cross-border BIC and the
    transitional waivers, 1 February 2016. -/
def waiverEnd : Date := ⟨2016, 2, 1⟩

/-- Art. 16(1), first subparagraph: legacy formats may be processed until 1 August 2014. -/
def legacyFormatEnd : Date := ⟨2014, 8, 1⟩

/-- Art. 16(1), second subparagraph: penalties for Art. 6(1) and (2) apply from 2 August 2014. -/
def legacyPenaltiesFrom : Date := ⟨2014, 8, 2⟩

/-- Art. 16(2) and (8): non-euro Member States comply with Arts. 3, 4 and 5 by
    31 October 2016. -/
def nonEuroSepaDate : Date := ⟨2016, 10, 31⟩

/-- Art. 6(3): Art. 8(1) applies to cross-border direct debits by 1 November 2012. -/
def mifBanCrossBorder : Date := ⟨2012, 11, 1⟩

/-- Art. 6(3): Art. 8(1) applies to national direct debits by 1 February 2017. -/
def mifBanNational : Date := ⟨2017, 2, 1⟩

/-- Art. 6(3): date from which no multilateral interchange fee may apply to a direct debit. -/
def mifBanFrom (crossBorder : Bool) : Date :=
  if crossBorder then mifBanCrossBorder else mifBanNational

/-- Art. 16(1): the transitional periods end in the order legacy formats, penalties, waivers. -/
theorem transition_ordered :
    migrationDate < legacyFormatEnd ∧ legacyFormatEnd < legacyPenaltiesFrom ∧
      legacyPenaltiesFrom < waiverEnd ∧ waiverEnd < nonEuroSepaDate := by decide

/-- Art. 16(1), second subparagraph: penalties start the day after the legacy format period. -/
theorem penalties_next_day : legacyPenaltiesFrom = legacyFormatEnd.addDays 1 := by decide

/-- Art. 14(2): the delegation runs for periods of 5 years from 31 March 2012; `n` is the
    number of tacit extensions. -/
def delegationEnd (n : Nat) : Date := inForce.addMonths (60 * (n + 1))

/-- Art. 14(5): end of the objection period to a delegated act (3 months, plus 3 months if
    extended). -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 6 else 3)

/-- Art. 15(2): Commission report by 9 October 2028. -/
def reviewReport2028 : Date := ⟨2028, 10, 9⟩

/-- Art. 15(6): report on remaining obstacles to instant credit transfers by 9 April 2027. -/
def obstaclesReport : Date := ⟨2027, 4, 9⟩

/-- Art. 15(3): PSP reports every 12 months, the first on 9 April 2025; `n` counts from 0. -/
def pspReportDue (n : Nat) : Date := (⟨2025, 4, 9⟩ : Date).addMonths (12 * n)

/-! ## Scope (Art. 1) and definitions (Art. 2) -/

/-- Art. 1(2): the kind of payment instrument behind a transaction. -/
inductive Instrument where
  /-- Art. 2(1): credit transfer. -/
  | creditTransfer
  /-- Art. 2(2): direct debit. -/
  | directDebit
  /-- Art. 1(2)(c): payment card or similar device. -/
  | card
  /-- Art. 1(2)(d): telecommunication, digital or IT device. -/
  | device
  /-- Art. 1(2)(e): money remittance. -/
  | moneyRemittance
  /-- Art. 1(2)(f): transfer of electronic money. -/
  | eMoney
  deriving DecidableEq, Repr

/-- Art. 1: the facts relevant to the scope of the Regulation. -/
structure Transaction where
  /-- Art. 1(1): denominated in euro. -/
  euro : Bool
  /-- Art. 1(1): both PSPs, or the sole PSP, located in the Union. -/
  pspsInUnion : Bool
  /-- Art. 1(2)(a): between or within PSPs for their own account. -/
  ownAccount : Bool
  /-- Art. 1(2)(b): processed and settled through a large-value payment system. -/
  viaLargeValue : Bool
  /-- Art. 1(2)(b): the payer explicitly requested routing via a large-value system. -/
  payerRequestedLargeValue : Bool
  /-- Instrument used. -/
  instrument : Instrument
  /-- Art. 1(2)(c), (d), (f): the card, device or e-money only generates, or results in, a
      credit transfer or direct debit to or from an account identified by BBAN or IBAN. -/
  resultsInAccountTransfer : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2)(b): the large-value exclusion, which does not cover direct debits the payer did
    not ask to route through a large-value payment system. -/
def Transaction.largeValueExcluded (t : Transaction) : Bool :=
  t.viaLargeValue && !(t.instrument == .directDebit && !t.payerRequestedLargeValue)

/-- Art. 1(2)(c) to (f): the instrument-based exclusions. -/
def Transaction.instrumentCovered (t : Transaction) : Bool :=
  match t.instrument with
  | .creditTransfer | .directDebit => true
  | .card | .device | .eMoney => t.resultsInAccountTransfer
  | .moneyRemittance => false

/-- Art. 1(1) and (2): the transaction is within the scope of the Regulation. -/
def Transaction.inScope (t : Transaction) : Bool :=
  t.euro && t.pspsInUnion && !t.ownAccount && !t.largeValueExcluded && t.instrumentCovered

/-- Art. 1(2)(e): money remittance is always outside the scope. -/
theorem remittance_excluded (t : Transaction) (h : t.instrument = .moneyRemittance) :
    t.inScope = false := by
  simp [Transaction.inScope, Transaction.instrumentCovered, h]

/-- Art. 1(1): a transaction not in euro is outside the scope. -/
theorem nonEuro_excluded (t : Transaction) (h : t.euro = false) : t.inScope = false := by
  simp [Transaction.inScope, h]

/-- Art. 1(2)(b): a direct debit routed via a large-value system without the payer's request
    stays within the scope (if the other conditions hold). -/
theorem directDebit_largeValue_kept (t : Transaction) (h1 : t.instrument = .directDebit)
    (h2 : t.payerRequestedLargeValue = false) : t.largeValueExcluded = false := by
  simp [Transaction.largeValueExcluded, h1, h2]

/-- Art. 2(26): a cross-border payment transaction (PSPs in different Member States). -/
def isCrossBorder (payerPSP payeePSP : MemberState) : Bool := decide (payerPSP ≠ payeePSP)

/-- Art. 2(27): a national payment transaction (PSPs in the same Member State). -/
def isNational (payerPSP payeePSP : MemberState) : Bool := decide (payerPSP = payeePSP)

/-- Art. 2(26) and (27): every payment transaction is either national or cross-border. -/
theorem national_xor_crossBorder (a b : MemberState) : isNational a b = !isCrossBorder a b := by
  by_cases h : a = b <;> simp [isNational, isCrossBorder, h]

/-! ## Euro area membership (Arts. 5a(8), 5b(3), 5c(9), 16(9)) -/

/-- Helper for Art. 16(9): the Member State as a participating Member State of Regulation
    974/98, if it has adopted the euro. -/
def euroCountry : MemberState → Option Economy.Euro.Country
  | .belgium => some .belgium | .bulgaria => some .bulgaria | .germany => some .germany
  | .estonia => some .estonia | .ireland => some .ireland | .greece => some .greece
  | .spain => some .spain | .france => some .france | .croatia => some .croatia
  | .italy => some .italy | .cyprus => some .cyprus | .latvia => some .latvia
  | .lithuania => some .lithuania | .luxembourg => some .luxembourg | .malta => some .malta
  | .netherlands => some .netherlands | .austria => some .austria
  | .portugal => some .portugal | .slovenia => some .slovenia | .slovakia => some .slovakia
  | .finland => some .finland
  | _ => none

/-- Art. 16(9): the date on which the euro was introduced as the currency of a Member State
    (none for a Member State whose currency is not the euro). -/
def euroAdoption (ms : MemberState) : Option Date := (euroCountry ms).map Economy.Euro.adoption

/-- Arts. 5a(8), 5b(3), 5c(9): on date `t` the currency of the Member State is the euro. -/
def isEuroState (ms : MemberState) (t : Date) : Bool :=
  match euroAdoption ms with
  | some a => decide (a ≤ t)
  | none => false

/-- Arts. 5a(8), 5b(3), 5c(9): on 11 December 2026 the euro area is exactly the set of Member
    States whose national currency is the euro in `CrossBorderPayments` (cross-check). -/
theorem euroState_consistent (ms : MemberState) :
    isEuroState ms ⟨2026, 12, 11⟩ = decide (CrossBorderPayments.nationalCurrency ms = .eur) := by
  cases ms <;> decide

/-! ## Application dates and Art. 16(9) -/

/-- Helper for Art. 16(9): the later of two dates. -/
def later (a b : Date) : Date := if a.toDays ≤ b.toDays then b else a

/-- Helper for Art. 16(9): the earlier of two dates. -/
def earlier (a b : Date) : Date := if a.toDays ≤ b.toDays then a else b

/-- Helper for Art. 16(9). -/
theorem le_later_left (a b : Date) : a.toDays ≤ (later a b).toDays := by
  unfold later; split <;> omega

/-- Helper for Art. 16(9). -/
theorem later_le {a b c : Date} (ha : a.toDays ≤ c.toDays) (hb : b.toDays ≤ c.toDays) :
    (later a b).toDays ≤ c.toDays := by
  unfold later; split <;> omega

/-- Helper for Art. 16(9). -/
theorem earlier_le_right (a b : Date) : (earlier a b).toDays ≤ b.toDays := by
  unfold earlier; split <;> omega

/-- Helper for Art. 16(9): day number of the later date. -/
theorem later_toDays (a b : Date) : (later a b).toDays = max a.toDays b.toDays := by
  unfold later; split <;> omega

/-- Helper for Art. 16(9): day number of the earlier date. -/
theorem earlier_toDays (a b : Date) : (earlier a b).toDays = min a.toDays b.toDays := by
  unfold earlier; split <;> omega

/-- Art. 16(9): cut-off date, 9 April 2027. -/
def art16_9Cutoff : Date := ⟨2027, 4, 9⟩

/-- Art. 16(9): the date by which a PSP must comply with a provision whose euro area date is
    `euroD` and non-euro date is `nonEuroD`, given the euro adoption date of its Member State:
    within one year of the introduction of the euro, not later than the non-euro date and not
    earlier than the euro date. Without adoption before 9 April 2027, the non-euro date. -/
def art16_9 (euroD nonEuroD : Date) : Option Date → Date
  | some a => if a < art16_9Cutoff then later euroD (earlier (a.addMonths 12) nonEuroD)
              else nonEuroD
  | none => nonEuroD

/-- Art. 16(9): the applicable date lies between the euro date and the non-euro date. -/
theorem art16_9_bounds (e n : Date) (h : e ≤ n) (ad : Option Date) :
    e ≤ art16_9 e n ad ∧ art16_9 e n ad ≤ n := by
  have h' : e.toDays ≤ n.toDays := h
  cases ad with
  | none => exact ⟨h, Nat.le_refl _⟩
  | some a =>
    show e.toDays ≤ (art16_9 e n (some a)).toDays ∧ (art16_9 e n (some a)).toDays ≤ n.toDays
    by_cases hc : a < art16_9Cutoff
    · simp only [art16_9, hc, ↓reduceIte]
      exact ⟨le_later_left _ _, later_le h' (earlier_le_right _ _)⟩
    · simp only [art16_9, hc, ↓reduceIte]
      exact ⟨h', Nat.le_refl _⟩

/-- Art. 16(9): a Member State that adopted the euro more than a year before the euro date
    keeps the euro date (e.g. the founding Member States). -/
theorem art16_9_early (e n a : Date) (ha : a < art16_9Cutoff)
    (h1 : (a.addMonths 12).toDays ≤ e.toDays) :
    (art16_9 e n (some a)).toDays = e.toDays := by
  simp only [art16_9, ha, ↓reduceIte]
  rw [later_toDays, earlier_toDays]; omega

/-- Art. 16(9): until the euro is adopted, a Member State is bound exactly as a non-euro
    Member State: whatever the later adoption date, the obligation is in force on a date before
    the adoption iff the non-euro date has passed. -/
theorem art16_9_before_adoption (e n a t : Date) (ha : a.Valid) (hen : e ≤ n) (ht : t < a) :
    (art16_9 e n (some a) ≤ t ↔ n ≤ t) := by
  have hen' : e.toDays ≤ n.toDays := hen
  have ht' : t.toDays < a.toDays := ht
  have hy := Date.toDays_le_addMonths ha 12
  show (art16_9 e n (some a)).toDays ≤ t.toDays ↔ n.toDays ≤ t.toDays
  by_cases hc : a < art16_9Cutoff
  · simp only [art16_9, hc, ↓reduceIte]
    rw [later_toDays, earlier_toDays]
    constructor <;> intro h <;> omega
  · simp only [art16_9, hc, ↓reduceIte]

/-- Art. 16(9): a later adoption of the euro never brings the date forward. -/
theorem art16_9_mono (e n a b : Date) (ha : a.Valid) (hb : b.Valid) (hab : a ≤ b)
    (hca : a < art16_9Cutoff) (hcb : b < art16_9Cutoff) :
    art16_9 e n (some a) ≤ art16_9 e n (some b) := by
  have hm : (a.addMonths 12).toDays ≤ (b.addMonths 12).toDays := Date.addMonths_mono ha hb hab 12
  show (art16_9 e n (some a)).toDays ≤ (art16_9 e n (some b)).toDays
  simp only [art16_9, hca, hcb, ↓reduceIte]
  rw [later_toDays, later_toDays, earlier_toDays, earlier_toDays]; omega

/-- Art. 16(9): later euro and non-euro dates give a later applicable date. -/
theorem art16_9_mono_dates {e1 e2 n1 n2 : Date} (he : e1 ≤ e2) (hn : n1 ≤ n2)
    (ad : Option Date) : art16_9 e1 n1 ad ≤ art16_9 e2 n2 ad := by
  have he' : e1.toDays ≤ e2.toDays := he
  have hn' : n1.toDays ≤ n2.toDays := hn
  cases ad with
  | none => exact hn
  | some a =>
    show (art16_9 e1 n1 (some a)).toDays ≤ (art16_9 e2 n2 (some a)).toDays
    by_cases hc : a < art16_9Cutoff
    · simp only [art16_9, hc, ↓reduceIte]
      rw [later_toDays, later_toDays, earlier_toDays, earlier_toDays]; omega
    · simp only [art16_9, hc, ↓reduceIte]; exact hn'

/-- Art. 5a(8): the category of PSP, since electronic money institutions and payment
    institutions have their own dates (fourth and fifth subparagraphs). -/
inductive PSPKind where
  /-- Credit institutions and other PSPs under the first and second subparagraphs. -/
  | general
  /-- Electronic money institutions (Art. 2(1) of Directive 2009/110/EC) and payment
      institutions (Art. 4(4) of Directive (EU) 2015/2366). -/
  | emiOrPI
  deriving DecidableEq, Repr

/-- Art. 5a(8): the service of receiving or of sending instant credit transfers in euro. -/
inductive Service where
  | receive
  | send
  deriving DecidableEq, Repr

/-- Art. 5a(8), first and fourth subparagraphs: the date for PSPs in a euro area Member
    State. -/
def art5aEuroDate : PSPKind → Service → Date
  | .general, .receive => ⟨2025, 1, 9⟩
  | .general, .send => ⟨2025, 10, 9⟩
  | .emiOrPI, _ => ⟨2027, 4, 9⟩

/-- Art. 5a(8), second and fifth subparagraphs: the date for PSPs in a Member State whose
    currency is not the euro. -/
def art5aNonEuroDate : PSPKind → Service → Date
  | .general, .receive => ⟨2027, 1, 9⟩
  | .general, .send => ⟨2027, 7, 9⟩
  | .emiOrPI, .receive => ⟨2027, 4, 9⟩
  | .emiOrPI, .send => ⟨2027, 7, 9⟩

/-- Art. 5a(8): the euro date is never later than the non-euro date. -/
theorem art5a_euro_le_nonEuro (k : PSPKind) (s : Service) :
    art5aEuroDate k s ≤ art5aNonEuroDate k s := by
  cases k <;> cases s <;> decide

/-- Art. 5a(8): receiving is required no later than sending. -/
theorem art5a_receive_first (k : PSPKind) (ad : Option Date) :
    art16_9 (art5aEuroDate k .receive) (art5aNonEuroDate k .receive) ad ≤
      art16_9 (art5aEuroDate k .send) (art5aNonEuroDate k .send) ad := by
  cases k <;> exact art16_9_mono_dates (by decide) (by decide) ad

/-- Art. 5a(8) with Art. 16(9): the date from which a PSP of the given kind in the given
    Member State must offer the service. -/
def art5aDate (k : PSPKind) (s : Service) (ms : MemberState) : Date :=
  art16_9 (art5aEuroDate k s) (art5aNonEuroDate k s) (euroAdoption ms)

/-- Art. 5a(8), third subparagraph: until 9 June 2028, a non-euro PSP need not offer sending
    instant credit transfers in euro from national-currency accounts while it neither sends nor
    receives non-instant euro credit transfers on those accounts. -/
def nationalCurrencyDerogationEnd : Date := ⟨2028, 6, 9⟩

/-- Art. 5a(8): a PSP must offer the service on date `t`. `nationalAccount` and
    `noNonInstantEuro` describe the third subparagraph derogation (sending from an account in
    the national currency of a non-euro Member State, no non-instant euro transfers on it). -/
def mustOfferInstant (k : PSPKind) (s : Service) (ms : MemberState) (t : Date)
    (nationalAccount noNonInstantEuro : Bool) : Bool :=
  let derogation := k == .general && s == .send && !isEuroState ms t && nationalAccount &&
    noNonInstantEuro && decide (t < nationalCurrencyDerogationEnd)
  decide (art5aDate k s ms ≤ t) && !derogation

/-- Art. 5b(3): the date for the charges parity and the free verification of the payee
    (9 January 2025 in the euro area, 9 January 2027 elsewhere, with Art. 16(9)). -/
def art5bDate (ms : MemberState) : Date := art16_9 ⟨2025, 1, 9⟩ ⟨2027, 1, 9⟩ (euroAdoption ms)

/-- Art. 5b(3), second subparagraph: the non-euro date is the one used in
    `CrossBorderPayments` for Art. 3(5) of Regulation 2021/1230. -/
theorem art5b_nonEuro_date : art5bDate .poland = CrossBorderPayments.nonEuroInstantChargeDate :=
  by decide

/-- Art. 5c(9): the date for the verification of the payee (9 October 2025 in the euro area,
    9 July 2027 elsewhere, with Art. 16(9)). -/
def art5cDate (ms : MemberState) : Date := art16_9 ⟨2025, 10, 9⟩ ⟨2027, 7, 9⟩ (euroAdoption ms)

/-- Art. 5d(3): all PSPs comply with the screening rules by 9 January 2025. -/
def art5dDate : Date := ⟨2025, 1, 9⟩

/-- Art. 11(1a): Member States lay down penalties for Arts. 5a to 5d by 9 April 2025. -/
def art11PenaltyRules : Date := ⟨2025, 4, 9⟩

/-- Art. 11(1a): the penalty rules were due after the first instant payment duties applied. -/
theorem penalties_after_duties : art5dDate < art11PenaltyRules ∧
    art5aEuroDate .general .receive < art11PenaltyRules := by decide

/-! ## Reachability (Art. 3) and payment accessibility (Art. 9) -/

/-- Art. 3: what a PSP is reachable for under a national payment scheme. -/
structure Reach where
  /-- Art. 3(1): reachable for national credit transfers. -/
  nationalCT : Bool
  /-- Art. 3(2): reachable for national direct debits. -/
  nationalDD : Bool
  /-- Art. 3(3): those direct debits are available to consumers as payers. -/
  ddForConsumers : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the payee's PSP must be reachable for Union-wide credit transfers from any
    Member State. -/
def mustReachCT (r : Reach) : Bool := r.nationalCT

/-- Art. 3(2) and (3): the payer's PSP must be reachable for Union-wide direct debits, only for
    direct debits available to consumers. -/
def mustReachDD (r : Reach) : Bool := r.nationalDD && r.ddForConsumers

/-- Art. 3(3): a business-to-business-only direct debit scheme triggers no Art. 3(2) duty. -/
theorem b2b_no_dd_reach (r : Reach) (h : r.ddForConsumers = false) : mustReachDD r = false := by
  simp [mustReachDD, h]

/-- Arts. 3 and 18, Art. 16(2): the date from which a PSP must comply with Art. 3 for euro
    services: entry into force (31 March 2012) in the euro area, 31 October 2016 for a PSP in a
    Member State whose currency is not the euro. -/
def art3Date (euroArea : Bool) : Date := if euroArea then inForce else nonEuroSepaDate

/-- Art. 9 (and C-28/18): a condition placed by a payer or payee on the other party. -/
inductive Clause where
  /-- No condition on location. -/
  | none
  /-- The payment account must be located in one of the listed Member States (Art. 9). -/
  | accountIn (states : List MemberState)
  /-- The other party must reside in one of the listed Member States (C-28/18, paras 29 to
      31: an indirect indication of the Member State of the account). -/
  | residenceIn (states : List MemberState)
  deriving Repr

/-- Helper for Art. 9: the list excludes at least one Member State. -/
def excludesSome (l : List MemberState) : Bool :=
  Institutions.allStates.any (fun s => !l.contains s)

/-- Art. 9 read with C-28/18: the clause specifies, directly or indirectly, the Member State in
    which the account is to be located. -/
def Clause.specifiesState : Clause → Bool
  | .none => false
  | .accountIn l => excludesSome l
  | .residenceIn l => excludesSome l

/-- Art. 9(2): how a payee accepts payments. -/
structure PayeeTerms where
  /-- Accepts credit transfers. -/
  acceptsCT : Bool
  /-- Condition attached to credit transfers. -/
  ctClause : Clause
  /-- Offers payment by direct debit. -/
  offersDD : Bool
  /-- Condition attached to direct debits. -/
  ddClause : Clause
  /-- Offers other payment methods (e.g. card); irrelevant under C-28/18, para 34. -/
  otherMethods : Bool
  deriving Repr

/-- Art. 9(1): a payer making a credit transfer breaches Art. 9 by specifying the Member State
    of the payee's account, where that account is reachable under Art. 3(1). -/
def art9_1Breach (payerClause : Clause) (payeePSP : Reach) : Bool :=
  mustReachCT payeePSP && payerClause.specifiesState

/-- Art. 9(2): a payee breaches Art. 9 by specifying the Member State of the payer's account
    for credit transfers it accepts or direct debits it uses, where the account is reachable
    under Art. 3. -/
def art9_2Breach (p : PayeeTerms) (payerPSP : Reach) : Bool :=
  (p.acceptsCT && mustReachCT payerPSP && p.ctClause.specifiesState) ||
    (p.offersDD && mustReachDD payerPSP && p.ddClause.specifiesState)

/-- Helper for Art. 9: the payee's own Member State is a list missing 26 others. -/
theorem excludes_single (s : MemberState) : excludesSome [s] = true := by
  cases s <;> decide

/-- Art. 9(2) and C-28/18 (operative part): a clause excluding SEPA direct debit for payers not
    resident in the payee's Member State is precluded, where the payer's account is reachable,
    whatever the payee's Member State. -/
theorem c28_18 (s : MemberState) (ct : Bool) (cc : Clause) (other : Bool) (r : Reach)
    (h1 : r.nationalDD = true) (h2 : r.ddForConsumers = true) :
    art9_2Breach ⟨ct, cc, true, .residenceIn [s], other⟩ r = true := by
  simp [art9_2Breach, mustReachDD, h1, h2, Clause.specifiesState, excludes_single]

/-- Art. 9(2) and C-28/18, para 34: offering alternative payment methods does not cure a
    breach. -/
theorem otherMethods_irrelevant (p : PayeeTerms) (r : Reach) (b : Bool) :
    art9_2Breach { p with otherMethods := b } r = art9_2Breach p r := rfl

/-- Art. 9(2) and C-28/18, para 34: a payee remains free not to offer direct debit at all. -/
theorem no_dd_no_breach (p : PayeeTerms) (r : Reach) (h1 : p.offersDD = false)
    (h2 : p.acceptsCT = false) : art9_2Breach p r = false := by
  simp [art9_2Breach, h1, h2]

/-- Art. 9(2): a clause accepting accounts in every Member State is not a specification. -/
theorem allStates_no_breach (p : PayeeTerms) (r : Reach)
    (h1 : p.ctClause = .accountIn Institutions.allStates)
    (h2 : p.ddClause = .residenceIn Institutions.allStates) : art9_2Breach p r = false := by
  have : excludesSome Institutions.allStates = false := by decide
  simp [art9_2Breach, h1, h2, Clause.specifiesState, this]

/-- Art. 9(2) with Art. 3(3): a residence clause in a business-to-business-only direct debit
    scheme falls outside Art. 9(2) (counterexample to a general ban). -/
theorem b2b_scheme_outside (s : MemberState) :
    art9_2Breach ⟨false, .none, true, .residenceIn [s], false⟩ ⟨true, true, false⟩ = false := by
  simp [art9_2Breach, mustReachDD]

/-! ## Interoperability (Art. 4) -/

/-- Art. 4(1)(b): PSPs offering the service in one Member State, and those participating in
    the scheme. -/
structure StateCount where
  /-- PSPs providing credit transfers (or direct debits) in the Member State. -/
  psps : Nat
  /-- Those taking part in the payment scheme. -/
  participants : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1)(b): the participants are a majority of PSPs in that Member State. -/
def StateCount.majority (c : StateCount) : Bool := decide (c.psps < 2 * c.participants)

/-- Helper for Art. 4(1)(b): total over a list of counts. -/
def totalPsps (cs : List StateCount) : Nat := (cs.map StateCount.psps).foldr (· + ·) 0

/-- Helper for Art. 4(1)(b): total participants. -/
def totalParticipants (cs : List StateCount) : Nat :=
  (cs.map StateCount.participants).foldr (· + ·) 0

/-- Art. 4(1)(b) and second subparagraph: the scheme's participants are a majority of PSPs in
    a majority of Member States (of the 27) and a majority of PSPs in the Union. Where neither
    payer nor payee is a consumer (`b2b`), only Member States with PSPs offering the service
    count. -/
def art4_1bOk (b2b : Bool) (cs : List StateCount) : Bool :=
  let cs := if b2b then cs.filter (fun c => 0 < c.psps) else cs
  let states := if b2b then cs.length else Institutions.allStates.length
  decide (states < 2 * (cs.filter StateCount.majority).length) &&
    decide (totalPsps cs < 2 * totalParticipants cs)

/-- Art. 4(1): a scheme complies with points (a) and (b). -/
def art4_1Ok (sameRules b2b : Bool) (cs : List StateCount) : Bool := sameRules && art4_1bOk b2b cs

/-- Art. 4(1)(b) (business-to-business counting): a majority in most Member States does not
    imply a Union-wide majority (one large Member State left out). -/
theorem states_majority_not_union :
    (([⟨10, 6⟩, ⟨10, 6⟩, ⟨1000, 0⟩] : List StateCount).filter StateCount.majority).length = 2 ∧
      art4_1bOk true [⟨10, 6⟩, ⟨10, 6⟩, ⟨1000, 0⟩] = false := by decide

/-- Art. 4(1)(b) (business-to-business counting): a Union-wide majority does not imply a
    majority in most Member States (participants concentrated in one Member State). -/
theorem union_majority_not_states :
    totalPsps [⟨1000, 900⟩, ⟨10, 0⟩, ⟨10, 0⟩] < 2 * totalParticipants [⟨1000, 900⟩, ⟨10, 0⟩, ⟨10, 0⟩] ∧
      art4_1bOk true [⟨1000, 900⟩, ⟨10, 0⟩, ⟨10, 0⟩] = false := by decide

/-- Art. 4(1), second subparagraph: for a business-to-business scheme, Member States where no
    PSP offers the service are not counted. -/
theorem b2b_ignores_empty_states :
    art4_1bOk true [⟨10, 6⟩, ⟨0, 0⟩, ⟨0, 0⟩] = true ∧
      art4_1bOk false [⟨10, 6⟩, ⟨0, 0⟩, ⟨0, 0⟩] = false := by decide

/-- Art. 4(4): a temporary exemption from Art. 4(1)(b) may be granted to a new entrant scheme
    with participants in at least eight Member States, for at most 3 years (36 months). -/
def art4_4ExemptionOk (participantStates months : Nat) : Bool :=
  decide (8 ≤ participantStates) && decide (months ≤ 36)

/-! ## Technical requirements (Art. 5, Annex) -/

/-- Annex point 1(a): payment account identifiers. -/
inductive AccountId where
  | iban
  | bban
  | other
  deriving DecidableEq, Repr

/-- Annex point 1(a) and Art. 16(1), third subparagraph: IBAN is required; a consumer may still
    use BBAN for national transactions until 1 February 2016 where the Member State allows a
    conversion service. -/
def accountIdOk (id : AccountId) (t : Date) (national consumer conversionAllowed : Bool) : Bool :=
  match id with
  | .iban => true
  | .bban => national && consumer && conversionAllowed && decide (t ≤ waiverEnd)
  | .other => false

/-- Art. 5(7) with Art. 16(6): after 1 February 2014 (national, or 1 February 2016 where the
    Member State deferred it) and 1 February 2016 (cross-border) PSPs may not require the BIC. -/
def bicMayBeRequired (crossBorder deferred : Bool) (t : Date) : Bool :=
  decide (t ≤ (if crossBorder || deferred then waiverEnd else migrationDate))

/-- Art. 5(7): the BIC can no longer be required for any transaction after 1 February 2016. -/
theorem no_bic_after_2016 (cb d : Bool) (t : Date) (h : waiverEnd < t) :
    bicMayBeRequired cb d t = false := by
  have h' : waiverEnd.toDays < t.toDays := h
  have hm : migrationDate.toDays < waiverEnd.toDays := by decide
  unfold bicMayBeRequired
  rw [decide_eq_false_iff_not]
  intro hle
  have hle' : t.toDays ≤ (if (cb || d) = true then waiverEnd else migrationDate).toDays := hle
  split at hle' <;> omega

/-- Annex point 1(c): the remittance field allows at least 140 characters (or the technical
    limit of the device used). -/
def remittanceFieldOk (schemeMax : Nat) (deviceLimit : Option Nat) : Bool :=
  match deviceLimit with
  | some d => decide (min 140 d ≤ schemeMax)
  | none => decide (140 ≤ schemeMax)

/-- Annex point 1(g): EUR 999 999 999,99, in cents. -/
def maxObligedAmount : Nat := 99999999999

/-- Annex point 1(f) and (g): a scheme must process any positive amount up to
    EUR 999 999 999,99; it sets no minimum and need not process zero amounts. -/
def schemeMustProcess (amount : Nat) : Bool := decide (0 < amount) && decide (amount ≤ maxObligedAmount)

/-- Annex point 1(f): one cent must be processed (no minimum threshold). -/
theorem one_cent_processed : schemeMustProcess 1 = true := by decide

/-- Art. 5(3)(d), second subparagraph: the payer's rights to limit, verify and block direct
    debits are not required where neither payer nor payee is a consumer. -/
def ddRightsRequired (payerConsumer payeeConsumer : Bool) : Bool := payerConsumer || payeeConsumer

/-- Art. 5(6): without a refund right in the framework agreement, the payer's PSP verifies that
    the amount and periodicity match the mandate before debiting. -/
def ddMayBeDebited (refundRight : Bool) (amount mandateAmount periodDays mandatePeriodDays : Nat) :
    Bool :=
  refundRight || (amount == mandateAmount && periodDays == mandatePeriodDays)

/-- Art. 5(8): no charge on the read-out at the point of sale that generates a mandate. -/
def readOutChargeOk (charge : Nat) : Bool := charge == 0

/-! ## Instant credit transfers (Art. 5a) -/

/-- Art. 5a(4)(c), Art. 5a(5): 10 seconds, in milliseconds. -/
def tenSeconds : Nat := 10000

/-- Art. 5a(3): how the payment order was placed, with the relevant instant in milliseconds. -/
inductive Order where
  /-- First subparagraph: received by the payer's PSP, at any hour on any calendar day. -/
  | electronic (receivedAt : Nat)
  /-- Second subparagraph: execution at an agreed time or once funds are put at disposal. -/
  | agreed (agreedAt : Nat)
  /-- Third subparagraph, point (a): non-electronic order, input in the PSP's system. -/
  | nonElectronic (introducedAt : Nat)
  /-- Point (b): order in a package, unpacked by the payer's PSP. -/
  | packaged (unpackedAt : Nat)
  /-- Point (c): order from an account not in euro, converted into euro. -/
  | nonEuroAccount (convertedAt : Nat)
  deriving DecidableEq, Repr

/-- Art. 5a(3): the time of receipt of the payment order. -/
def Order.timeOfReceipt : Order → Nat
  | .electronic t | .agreed t | .nonElectronic t | .packaged t | .nonEuroAccount t => t

/-- Art. 5a(4)(c) and (5): what happened after the time of receipt. -/
structure Execution where
  /-- Art. 5a(3): time of receipt. -/
  receipt : Nat
  /-- Art. 5a(4)(c): when the amount was made available on the payee's account. -/
  creditedAt : Option Nat
  /-- Art. 5a(4)(c), (e) and (5): when the confirmation reached the payer's PSP. -/
  confirmedAt : Option Nat
  deriving DecidableEq, Repr

/-- Art. 5a(4)(c), Art. 5a(5): the event happened within 10 seconds of the time of receipt. -/
def withinTen (receipt : Nat) : Option Nat → Bool
  | some t => decide (receipt ≤ t) && decide (t ≤ receipt + tenSeconds)
  | none => false

/-- Art. 5a(4)(c): the payee's PSP credited the payee and confirmed within 10 seconds. -/
def Execution.payeePSPCompliant (e : Execution) : Bool :=
  withinTen e.receipt e.creditedAt && withinTen e.receipt e.confirmedAt

/-- Art. 5a(5): without confirmation within 10 seconds, the payer's PSP restores the payer's
    account immediately. -/
def Execution.mustRestore (e : Execution) : Bool := !withinTen e.receipt e.confirmedAt

/-- Art. 5a(4)(e): the time by which the payer is informed (on confirmation, or at the
    10 seconds mark). -/
def Execution.informBy (e : Execution) : Nat :=
  match e.confirmedAt with
  | some t => if withinTen e.receipt (some t) then t else e.receipt + tenSeconds
  | none => e.receipt + tenSeconds

/-- Art. 5a(4)(e): the payer is always informed within 10 seconds of the time of receipt. -/
theorem informBy_le (e : Execution) : e.informBy ≤ e.receipt + tenSeconds := by
  unfold Execution.informBy
  cases e.confirmedAt with
  | none => exact Nat.le_refl _
  | some t =>
    simp only
    by_cases hw : withinTen e.receipt (some t) = true
    · simp only [hw, ↓reduceIte]; simp [withinTen] at hw; omega
    · simp only [hw, ↓reduceIte, Bool.false_eq_true]; exact Nat.le_refl _

/-- Art. 5a(4)(c) and (5): a compliant payee's PSP never triggers the restoration duty. -/
theorem compliant_no_restore (e : Execution) (h : e.payeePSPCompliant = true) :
    e.mustRestore = false := by
  simp only [Execution.payeePSPCompliant, Bool.and_eq_true] at h
  simp [Execution.mustRestore, h.2]

/-- Art. 5a(5) (counterexample to "credited in time is enough"): the payee was credited after
    4 seconds but the confirmation arrived after 12 seconds, so the payer's account must be
    restored. -/
theorem late_confirmation_restores :
    (Execution.mk 0 (some 4000) (some 12000)).mustRestore = true ∧
      withinTen 0 (some 4000) = true := by decide

/-- Art. 5a(6): basis of the user limit, at the sole discretion of the PSU. -/
inductive LimitBasis where
  | perDay
  | perTransaction
  deriving DecidableEq, Repr

/-- Art. 5a(6): a maximum amount set by the PSU. -/
structure UserLimit where
  /-- Per day or per transaction. -/
  basis : LimitBasis
  /-- Maximum amount, in cents. -/
  maxAmount : Nat
  deriving DecidableEq, Repr

/-- Art. 5a(6): the payer's PSP executes the order unless it exceeds, or leads to exceeding,
    the maximum amount (`sentToday`: instant transfers already sent that day). -/
def executes (lim : Option UserLimit) (amount sentToday : Nat) : Bool :=
  match lim with
  | none => true
  | some ⟨.perTransaction, m⟩ => decide (amount ≤ m)
  | some ⟨.perDay, m⟩ => decide (sentToday + amount ≤ m)

/-- Art. 5a(6): a smaller order is executed whenever a larger one would be. -/
theorem executes_mono (lim : Option UserLimit) {a b : Nat} (s : Nat) (hab : a ≤ b)
    (h : executes lim b s = true) : executes lim a s = true := by
  cases lim with
  | none => rfl
  | some l =>
    obtain ⟨bs, m⟩ := l
    cases bs <;> simp [executes] at h ⊢ <;> omega

/-- Art. 5a(2): the limit set by the competent authority is not lower than EUR 25 000. -/
def art5a2MinLimit : Nat := 2500000

/-- Art. 5a(2): prior permission of the competent authority for a non-euro PSP, granted (or
    extended) for one year. -/
structure Permission where
  /-- Start of the one-year period. -/
  from_ : Date
  /-- Per transaction limit set by the authority, in cents. -/
  limit : Nat
  deriving DecidableEq, Repr

/-- Art. 5a(2): the permission is lawful (limit at least EUR 25 000). -/
def Permission.lawful (p : Permission) : Bool := decide (art5a2MinLimit ≤ p.limit)

/-- Art. 5a(2): the permission covers date `t` (one year). -/
def Permission.active (p : Permission) (t : Date) : Bool :=
  decide (p.from_ ≤ t) && decide (t < p.from_.addMonths 12)

/-- Art. 5a(2): a non-euro PSP must send an instant euro transfer from a national-currency
    account unless a lawful active permission covers it, it sends and receives no non-instant
    euro transfers on such accounts, and the amount exceeds the limit. -/
def mustSendDespitePermission (p : Option Permission) (t : Date) (noNonInstantEuro : Bool)
    (amount : Nat) : Bool :=
  match p with
  | none => true
  | some p => !(p.lawful && p.active t && noNonInstantEuro && decide (p.limit < amount))

/-- Art. 5a(2): up to EUR 25 000 a transfer must always be offered, whatever the permission. -/
theorem upTo25000_always (p : Option Permission) (t : Date) (b : Bool) (amount : Nat)
    (h : amount ≤ art5a2MinLimit) : mustSendDespitePermission p t b amount = true := by
  cases p with
  | none => rfl
  | some q =>
    simp only [mustSendDespitePermission]
    by_cases hl : art5a2MinLimit ≤ q.limit
    · have : decide (q.limit < amount) = false := by simp; omega
      simp [this]
    · have : q.lawful = false := by simp [Permission.lawful, hl]
      simp [this]

/-- Art. 5a(1): what a PSP offers. -/
structure Offer where
  /-- Offers sending and receiving credit transfers. -/
  offersCT : Bool
  /-- Offers sending and receiving instant credit transfers to all PSUs. -/
  offersInstantToAll : Bool
  /-- Accounts reachable for credit transfers but not for instant ones at all times. -/
  accountsNotInstantReachable : Nat
  /-- Art. 5a(4)(a): initiation channels for credit transfers without instant transfers. -/
  channelsWithoutInstant : Nat
  /-- Art. 5a(7): maximum number of orders in a package of other credit transfers (none if no
      packages are offered). -/
  ctPackageLimit : Option Nat
  /-- Art. 5a(7): maximum number of orders in a package of instant transfers. -/
  instantPackageLimit : Option Nat
  deriving DecidableEq, Repr

/-- Art. 5a(7): packages of instant transfers are offered whenever they are for other credit
    transfers, without a lower limit on the number of orders. -/
def packagesOk : Option Nat → Option Nat → Bool
  | none, _ => true
  | some _, none => false
  | some c, some i => decide (c ≤ i)

/-- Art. 5a(1), (4)(a) and (7): the PSP's instant offer complies. -/
def Offer.compliant (o : Offer) : Bool :=
  !o.offersCT ||
    (o.offersInstantToAll && o.accountsNotInstantReachable == 0 && o.channelsWithoutInstant == 0
      && packagesOk o.ctPackageLimit o.instantPackageLimit)

/-! ## Charges (Art. 5b) -/

/-- Art. 5b(1): initiation channel (Art. 2(1b)). -/
inductive Channel where
  | online
  | mobile
  | atm
  | branch
  deriving DecidableEq, Repr

/-- Art. 5b(1): a type of credit transfer for the comparison of charges. -/
structure TransferType where
  /-- Sending (payer side) or receiving (payee side). -/
  sending : Bool
  /-- Initiation channel. -/
  channel : Channel
  /-- Cross-border (Art. 2(26)) or national (Art. 2(27)). -/
  crossBorder : Bool
  deriving DecidableEq, Repr

/-- Helper for Art. 5b(1): every type of transfer. -/
def allTypes : List TransferType :=
  [true, false].flatMap fun s => [Channel.online, .mobile, .atm, .branch].flatMap fun c =>
    [true, false].map fun x => ⟨s, c, x⟩

/-- Helper for Art. 5b(1). -/
theorem mem_allTypes (k : TransferType) : k ∈ allTypes := by
  obtain ⟨s, c, x⟩ := k
  cases s <;> cases c <;> cases x <;> decide

/-- Art. 5b(1): a PSP's charges, in cents, per type of transfer. -/
abbrev Schedule := TransferType → Nat

/-- Art. 5b(1): instant charges never exceed the charges for other credit transfers of
    corresponding type. -/
def art5bOk (instant regular : Schedule) : Bool :=
  allTypes.all fun k => decide (instant k ≤ regular k)

/-- Art. 5b(1): the check is the type-by-type comparison. -/
theorem art5bOk_iff (i r : Schedule) : art5bOk i r = true ↔ ∀ k, i k ≤ r k := by
  unfold art5bOk
  rw [List.all_eq_true]
  constructor
  · intro h k; simpa using h k (mem_allTypes k)
  · intro h k _; simpa using h k

/-- Art. 5b(1): where other credit transfers of a type are free, instant ones are free too. -/
theorem free_regular_free_instant (i r : Schedule) (h : art5bOk i r = true) (k : TransferType)
    (hk : r k = 0) : i k = 0 := by
  have := (art5bOk_iff i r).1 h k; omega

/-- Art. 5b(1) (counterexample to an average-based test): instant transfers cheaper in branch
    but dearer online breach Art. 5b(1) although the sum of instant charges is lower. -/
theorem average_not_enough :
    let i : Schedule := fun k => if k.channel == .online then 50 else 0
    let r : Schedule := fun k => if k.channel == .online then 0 else 100
    art5bOk i r = false ∧ (allTypes.map i).foldr (· + ·) 0 < (allTypes.map r).foldr (· + ·) 0 := by
  decide

/-- Art. 5b(2): the verification of the payee is free of charge. -/
def vopChargeOk (charge : Nat) : Bool := charge == 0

/-- Art. 5b with Art. 5b(3): the PSP's charges comply on date `t`. -/
def chargesCompliant (ms : MemberState) (t : Date) (instant regular : Schedule) (vop : Nat) : Bool :=
  !decide (art5bDate ms ≤ t) || (art5bOk instant regular && vopChargeOk vop)

/-! ## Verification of the payee (Art. 5c) -/

/-- Art. 5c(1)(a) to (c): result of the check by the payee's PSP. -/
inductive VoPResult where
  | match
  | closeMatch
  | noMatch
  deriving DecidableEq, Repr

/-- Art. 5c(1) and (7): what the payer's PSP must do. -/
structure VoPAction where
  /-- Notify the payer of the mismatch. -/
  notify : Bool
  /-- Show the name of the payee associated with the IBAN (close match, point (a)). -/
  showName : Bool
  /-- Art. 5c(7): warn that authorising might send the funds to another account holder. -/
  warn : Bool
  /-- Art. 5c(5): the payer can still authorise the transfer. -/
  mayAuthorise : Bool
  deriving DecidableEq, Repr

/-- Art. 5c(1)(a), (5) and (7): the action of the payer's PSP for each result. -/
def vopAction : VoPResult → VoPAction
  | .match => ⟨false, false, false, true⟩
  | .closeMatch => ⟨false, true, false, true⟩
  | .noMatch => ⟨true, false, true, true⟩

/-- Art. 5c(5): the verification never prevents the payer from authorising the transfer. -/
theorem vop_never_blocks (r : VoPResult) : (vopAction r).mayAuthorise = true := by
  cases r <;> rfl

/-- Art. 5c(1)(a) and (7): every notification comes with the warning. -/
theorem notify_implies_warn (r : VoPResult) (h : (vopAction r).notify = true) :
    (vopAction r).warn = true := by
  cases r <;> simp_all [vopAction]

/-- Art. 5c(6): only PSUs that are not consumers may opt out, and only for packages. -/
def mayOptOut (consumer package : Bool) : Bool := !consumer && package

/-- Art. 5c(8): who failed to comply in a defectively executed transfer. -/
structure VoPFailure where
  /-- The payer's PSP failed to comply with Art. 5c(1). -/
  payerPSP : Bool
  /-- The payee's PSP failed to comply with its obligations under Art. 5c. -/
  payeePSP : Bool
  /-- The payment initiation service provider failed to comply with Art. 5c(2). -/
  pisp : Bool
  /-- The failure resulted in a defectively executed payment transaction. -/
  defective : Bool
  deriving DecidableEq, Repr

/-- Art. 5c(8), second subparagraph: the payer's PSP refunds the payer without delay. -/
def VoPFailure.refund (f : VoPFailure) : Bool := f.defective && (f.payerPSP || f.payeePSP || f.pisp)

/-- Art. 5c(8), third subparagraph: the payee's PSP compensates the payer's PSP. -/
def VoPFailure.payeePSPCompensates (f : VoPFailure) : Bool := f.refund && f.payeePSP

/-- Art. 5c(8), third subparagraph: the PISP compensates the payer's PSP. -/
def VoPFailure.pispCompensates (f : VoPFailure) : Bool := f.refund && f.pisp

/-- Art. 5c(8), first subparagraph: where every PSP fulfilled Art. 5c, no refund is owed under
    Art. 5c(8) (Art. 88 of Directive 2015/2366 applies). -/
theorem complied_no_refund (d : Bool) : (VoPFailure.mk false false false d).refund = false := by
  simp [VoPFailure.refund]

/-- Art. 5c(8): recourse is only available after a refund to the payer. -/
theorem recourse_needs_refund (f : VoPFailure) (h : f.payeePSPCompensates = true) :
    f.refund = true := by
  simp only [VoPFailure.payeePSPCompensates, Bool.and_eq_true] at h; exact h.1

/-! ## Screening for restrictive measures (Art. 5d) -/

/-- Art. 5d(1): all calendar days from `fromDay` to `toDay` (day numbers, `Date.toDays`) have
    a screening of all PSUs, and so does every day on which new or amended targeted financial
    restrictive measures entered into force. -/
def screeningOk (screened newMeasures : List Nat) (fromDay toDay : Nat) : Bool :=
  (List.range (toDay + 1 - fromDay)).all (fun i => screened.contains (fromDay + i)) &&
    newMeasures.all screened.contains

/-- Art. 5d(2): the grounds on which a PSP might verify a payer or payee. -/
inductive ScreeningGround where
  /-- Targeted financial restrictive measures under Art. 215 TFEU (Art. 2(1e)). -/
  | targetedFinancial
  /-- Other Art. 215 TFEU restrictive measures. -/
  | otherArt215
  /-- Restrictive measures not adopted under Art. 215 TFEU. -/
  | nonArt215
  /-- Union law on money laundering and terrorist financing. -/
  | antiMoneyLaundering
  deriving DecidableEq, Repr

/-- Art. 5d(2): verification during the execution of an instant transfer is allowed except on
    the ground of targeted financial restrictive measures. -/
def mayScreenDuringExecution : ScreeningGround → Bool
  | .targetedFinancial => false
  | _ => true

/-- Art. 5d(1): skipping one calendar day breaches the daily screening duty. -/
theorem missed_day_breach :
    screeningOk [0, 1, 3] [] 0 3 = false ∧ screeningOk [0, 1, 2, 3] [2] 0 3 = true := by decide

/-! ## Interchange fees (Art. 8) and legacy mandates (Art. 7) -/

/-- Art. 8(2)(a) to (e): the qualitative conditions for an R-transaction fee. -/
structure RConditions where
  /-- (a) efficient allocation of costs, no automatic charge to the payer. -/
  allocatesCosts : Bool
  /-- (b) strictly cost based. -/
  costBased : Bool
  /-- (d) no additional fees to PSUs for costs covered. -/
  noDoubleCharging : Bool
  /-- (e) no practical and economically viable alternative. -/
  noAlternative : Bool
  deriving DecidableEq, Repr

/-- Art. 8(3): the kind of arrangement, irrelevant to the outcome. -/
inductive Arrangement where
  | multilateral
  | bilateral
  | unilateral
  deriving DecidableEq, Repr

/-- Art. 8(1) to (3): an interchange fee per direct debit is allowed only for R-transactions
    meeting the conditions of Art. 8(2), with a fee not exceeding (point (c)) the actual costs of
    the most cost-efficient comparable PSP. -/
def interchangeFeeAllowed (_arr : Arrangement) (rTransaction : Bool) (c : RConditions)
    (fee benchmarkCost : Nat) : Bool :=
  rTransaction && c.allocatesCosts && c.costBased && c.noDoubleCharging && c.noAlternative &&
    decide (fee ≤ benchmarkCost)

/-- Art. 8(1): no interchange fee on an ordinary direct debit. -/
theorem no_mif_ordinary (a : Arrangement) (c : RConditions) (f b : Nat) :
    interchangeFeeAllowed a false c f b = false := by simp [interchangeFeeAllowed]

/-- Art. 8(3): bilateral and unilateral arrangements are treated like multilateral ones. -/
theorem arrangement_irrelevant (a : Arrangement) (r : Bool) (c : RConditions) (f b : Nat) :
    interchangeFeeAllowed a r c f b = interchangeFeeAllowed .multilateral r c f b := rfl

/-- Art. 8(2)(c): lowering the fee keeps an allowed fee allowed. -/
theorem mif_mono (a : Arrangement) (r : Bool) (c : RConditions) {f g : Nat} (b : Nat)
    (hfg : f ≤ g) (h : interchangeFeeAllowed a r c g b = true) :
    interchangeFeeAllowed a r c f b = true := by
  simp only [interchangeFeeAllowed, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨h.1, by omega⟩

/-- Art. 7(1): a payee authorisation to collect recurring direct debits in a legacy scheme,
    valid before 1 February 2014, stays valid as consent to the payer's PSP. -/
def legacyMandateValid (givenOn : Date) (validBefore : Bool) : Bool :=
  validBefore && decide (givenOn < migrationDate)

/-- Art. 7(2): a legacy mandate allows unconditional and backdated refunds only where the
    existing mandate provided for them. -/
def legacyRefund (providedInMandate : Bool) : Bool := providedInMandate

/-! ## Penalties (Art. 11) and transitional waivers (Art. 16) -/

/-- Art. 11(1b): Member State rules on penalties for Art. 5d set a maximum fine of at least
    10 % of total annual net turnover (legal persons; consolidated turnover of the ultimate
    parent for a subsidiary) or EUR 5 000 000 (natural persons). Amounts in cents. -/
def art11_1bOk (legalPerson : Bool) (turnover maxFine : Nat) : Bool :=
  if legalPerson then decide (turnover ≤ 10 * maxFine) else decide (500000000 ≤ maxFine)

/-- Art. 11(1b)(a): a maximum of 10 % of turnover satisfies the floor. -/
theorem tenPercent_ok (turnover : Nat) : art11_1bOk true turnover (turnover / 10 + 1) = true := by
  show decide (turnover ≤ 10 * (turnover / 10 + 1)) = true
  simp only [decide_eq_true_eq]; omega

/-- Art. 11(1c) and (2): a penalty for an infringement may be applied, except to consumers and,
    for the reachability duty of Art. 5a(1), during announced planned maintenance or scheme
    downtime. -/
def penaltyApplicable (consumer reachabilityBreach plannedAndAnnounced : Bool) : Bool :=
  !consumer && !(reachabilityBreach && plannedAndAnnounced)

/-- Art. 16(3): until 1 February 2016, a Member State may allow its competent authority to
    waive the requirements for niche products below 10 % (1 000 basis points) of transactions. -/
def nicheWaiverPossible (shareBps : Nat) (t : Date) : Bool :=
  decide (shareBps < 1000) && decide (t ≤ waiverEnd)

/-- Art. 16(4) and (5): waivers for card-generated direct debits and bundled transmissions, until
    1 February 2016. -/
def cardOrBundleWaiverPossible (t : Date) : Bool := decide (t ≤ waiverEnd)

end EuLaw.Finance.SEPA
