import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Money Market Funds Regulation (EU) 2017/1131 (partial)

Regulation (EU) 2017/1131 of the European Parliament and of the Council of 14 June 2017 on money
market funds, OJ L 169, 30.6.2017, p. 8, ELI http://data.europa.eu/eli/reg/2017/1131/oj.

## Version used

Consolidated version 02017R1131-20241224 (CELLAR), which incorporates M1 Commission Delegated
Regulation (EU) 2018/990 (Art. 11(1)(c) cross-reference to the STS criteria of Regulation (EU)
2017/2402), M2 Regulation (EU) 2023/2869 (ESAP, Art. 37a) and M3 Regulation (EU) 2024/2987
(EMIR 3: Art. 2(24) CCP, the CCP split in Arts. 14(d) and (da), 17(4), 17(5) and 17(6)(c)).
CELLAR records no amending act later than 2024/2987, so the text as consolidated on
24 December 2024 is the text applicable on 11 December 2026. No CJEU judgment is linked to the
Regulation by CELLAR; none is cited. Pending proposals were not checked against their text; none
is modelled.

## Checked figures and rules

* Art. 1(1): scope: UCITS or AIFs that invest in short-term assets and aim at money market
  returns or at preserving the value of the investment; Art. 2(1): short-term assets have a
  residual maturity not exceeding 2 years.
* Art. 2(11)(d): a public debt CNAV MMF invests at least 99,5 % in Art. 17(7) instruments,
  reverse repos secured with such debt and cash.
* Art. 3(1): three types, VNAV, public debt CNAV and LVNAV; Art. 24(3): all may be short-term;
  Art. 25(3): a standard MMF cannot be a public debt CNAV or LVNAV MMF.
* Art. 5(2): the competent authority of the AIFM answers within 10 working days; Art. 5(6):
  decision on an AIF application within 2 months of a complete application.
* Art. 6(1): the designation "MMF" only for authorised funds, nor substantially similar
  characteristics.
* Art. 9(1): seven categories of eligible assets; Art. 9(2): prohibited activities (short sales
  of money market instruments, securitisations, ABCPs and MMF units; equity or commodity
  exposure; securities lending or borrowing and encumbrance; borrowing and lending cash);
  Art. 9(3): ancillary liquid assets.
* Art. 10(1): money market instruments: legal maturity at issuance or residual maturity of
  397 days or less, favourable credit assessment; Art. 10(2): standard MMFs also up to 2 years
  residual maturity if the next interest rate reset is within 397 days; Art. 10(3): no credit
  assessment for Union and Member State sovereign issuers.
* Art. 11(2) and (3): maturity conditions for securitisations and ABCPs (2 years and 397 days;
  amortising instruments with a WAL of 2 years or less).
* Art. 12: deposits repayable on demand, maturing in no more than 12 months, with a credit
  institution in a Member State or under equivalent prudential rules.
* Art. 13: derivatives on interest rates, exchange rates, currencies or indices on them, for
  hedging only; OTC counterparties approved and daily valuation.
* Art. 14: repos at most seven working days, terminable on two working days' notice; cash
  received at most 10 % of assets (not centrally cleared) and 15 % (centrally cleared).
* Art. 15: reverse repos terminable on two working days' notice, collateral at least the cash
  paid, no securitisations or ABCPs, at most 15 % of NAV per collateral issuer unless Art. 17(7)
  instruments.
* Art. 16: target MMF may hold at most 10 % in other MMFs and no units of the acquirer; at most
  5 % per MMF and 17,5 % in aggregate; employee savings derogation; disclosure of management fees
  from 10 %; short-term MMFs only in short-term MMFs.
* Art. 17(1): 5 % per body in money market instruments, securitisations and ABCPs; 10 % in
  deposits per credit institution (15 % where the banking sector is insufficient); Art. 17(2):
  VNAV up to 10 % per body, total of the bodies above 5 % at most 40 %; Art. 17(3): securitisations
  and ABCPs at most 15 % before, and 20 % (of which at most 15 % non-STS) after, the delegated act
  of Art. 11(4); Art. 17(4): 5 % per counterparty for derivatives not centrally cleared;
  Art. 17(5): 15 % cash per counterparty in reverse repos not centrally cleared, 15 % per
  centrally cleared agreement; Art. 17(6): 15 % combined per body (20 % where the financial market
  is insufficient); Art. 17(7): up to 100 % in public issuers with at least six issues and at most
  30 % per issue; Art. 17(8): covered bonds 10 % per issuer, 40 % for those above 5 %;
  Art. 17(9): LCR bonds 20 % per issuer, 60 % for those above 5 %.
* Art. 18: at most 10 % of the instruments issued by a single body, except public issuers.
* Art. 19(4)(c) and (e): credit assessments and methodologies reviewed at least annually.
* Art. 24(1): short-term MMFs: WAM at most 60 days, WAL at most 120 days; daily maturing assets
  10 % (LVNAV and public debt CNAV) or 7,5 % (VNAV); weekly maturing assets 30 % or 15 %; up to
  17,5 % of Art. 17(7) assets with residual maturity up to 190 days count as weekly for LVNAV and
  CNAV, up to 7,5 % of money market instruments or MMF units for VNAV; acquisition restriction.
* Art. 25(1): standard MMFs: WAM at most 6 months, WAL at most 12 months, daily 7,5 %, weekly
  15 %, up to 7,5 % of other instruments counted as weekly.
* Art. 28(3): stress tests at least bi-annually; Art. 28(5): reports kept at least 5 years.
* Art. 29(1): daily valuation; Art. 29(4): no amortised cost with mark-to-model; Art. 29(6):
  amortised cost for public debt CNAV MMFs; Art. 29(7): for LVNAV assets of residual maturity up
  to 75 days, if within 10 basis points of the mark-to-market or model price.
* Art. 30(2): NAV rounded to the nearest basis point; Arts. 31(2) and 32(2): constant NAV rounded
  to the nearest percentage point.
* Art. 33(2)(b): an LVNAV MMF deals at the constant NAV only within 20 basis points of the NAV,
  otherwise at the NAV.
* Art. 34(1)(a): weekly assets below 30 % and net daily redemptions above 10 %: liquidity fees,
  gates (at most 10 % a day, up to 15 working days), suspension (up to 15 working days) or no
  immediate action; Art. 34(1)(b): weekly assets below 10 %: liquidity fees or suspension up to
  15 working days; Art. 34(2): suspensions totalling more than 15 days within 90 days end the
  CNAV or LVNAV status.
* Art. 35: no external support; forms (a) to (e).
* Art. 36(3) and (4): mandatory statements in marketing documents, no suggestion of a guarantee.
* Art. 37(1): quarterly reporting, annual for MMFs with assets under management not exceeding
  EUR 100 000 000; Art. 37(3): LVNAV deviation events (10 and 20 basis points); Art. 37(5):
  transmission to ESMA within 30 days of the end of the quarter.
* Art. 44: existing funds apply by 21 January 2019; decision within 2 months.
* Art. 47: entry into force on the twentieth day following publication (30 June 2017), so on
  20 July 2017; application from 21 July 2018, Arts. 11(4), 15(7), 22 and 37(4) from
  20 July 2017.

## Not modelled

Arts. 7, 8, 20 to 23 and Art. 19 beyond the review periods (governance of the credit quality assessment),
26 and 27 (know your customer) beyond Booleans, the content of Art. 28 stress scenarios, Art. 36(2)
weekly investor information, Art. 37(2) report content, Arts. 38 to 43 (supervision, penalties,
ESMA), Arts. 45 and 46 (delegation, review), Art. 37a (ESAP, from 10 January 2030).

## Assumptions

* Amounts in euro cents; limits in basis points, tested by exact cross-multiplication.
* Companies of the same group are already aggregated into one `Body` (Art. 17(10)).
* "2 years", "6 months" and "12 months" are calendar periods from the valuation date (or the
  issue date for maturity at issuance), computed with `Date.addMonths`; 397 days are days.
* Art. 12(b): the 12 months of a deposit run from the date of the assessment (`asOf`).
* Art. 17(7): bodies using the public-issuer derogation are outside the 40 % bucket of
  Art. 17(2) and their money market instruments outside the 15 % combined limit of Art. 17(6);
  covered bonds (Art. 17(8)) and LCR bonds (Art. 17(9)) are a separate bucket, outside
  Art. 17(1)(a) and 17(6).
* Art. 14(d) and (da): the 10 % and 15 % caps apply to the aggregate cash received under repos.
* Arts. 24 and 25: daily maturing assets also count as weekly maturing assets; the extra assets
  of Art. 24(1)(g) and (h) and Art. 25(1)(e) are those not already weekly maturing.
* Arts. 29(7), 33(2)(b) and 37(3): the deviation in basis points is measured relative to the
  mark-to-market or mark-to-model price or NAV (the reference value of Art. 30).
* Art. 30(2): a basis point is one ten-thousandth of the currency unit, so the NAV per unit is
  rounded to four decimals; Arts. 31(2) and 32(2): to two decimals. Halves round up.
* Art. 33(2)(a): a public debt CNAV MMF that uses the option deals at the constant NAV.
* Art. 34(2): suspensions are given as the list of distinct day numbers suspended; "15 days"
  counts calendar days in any window of 90 consecutive days.
* Art. 28(3): "bi-annual" read as at least twice a year, so the next stress test is due within
  6 months.
* Art. 17(3): whether the delegated act of Art. 11(4) applies is a Boolean input
  (`stsRegime`); the consolidated text already contains the STS cross-reference inserted by M1.
-/

namespace EuLaw.Finance.MoneyMarketFunds

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Units and percentages -/

/-- Helper for Art. 37(1): euro amount in cents. -/
def eur (n : Nat) : Nat := n * 100

/-- Helper for Arts. 14 to 18: `amount` is at most `bp` basis points of `total`. -/
def withinBp (amount bp total : Nat) : Bool := decide (amount * 10000 ≤ bp * total)

/-- Helper for Arts. 17(2), 34 and 37(3): `amount` is strictly more than `bp` basis points of
    `total`. -/
def aboveBp (amount bp total : Nat) : Bool := decide (bp * total < amount * 10000)

/-- Helper for Arts. 2(11)(d), 24 and 25: `amount` is at least `bp` basis points of `total`. -/
def atLeastBp (amount bp total : Nat) : Bool := decide (bp * total ≤ amount * 10000)

/-- Helper for Arts. 16, 17, 24 and 25: sum of a list of amounts. -/
def sumNat : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumNat xs

/-- Helper for Arts. 29(7), 33(2)(b) and 37(3): `a` deviates from the reference `ref` by at
    most `bp` basis points of `ref`. -/
def closeWithin (a ref bp : Nat) : Bool :=
  decide ((if a ≤ ref then ref - a else a - ref) * 10000 ≤ bp * ref)

/-- Helper for Arts. 10 and 11: number of days from `a` to `b` (0 if `b` is before `a`). -/
def daysBetween (a b : Date) : Nat := b.toDays - a.toDays

/-- Helper for Arts. 2(1), 10(2) and 11: `later` is at most `n` months after `start`. -/
def withinMonths (start later : Date) (n : Nat) : Bool := decide (later ≤ start.addMonths n)

/-! ## Dates (Arts. 44 and 47) -/

/-- Art. 47: publication in the Official Journal, OJ L 169, 30.6.2017. -/
def published : Date := ⟨2017, 6, 30⟩

/-- Art. 47 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 47 second paragraph: general date of application. -/
def applicationDate : Date := ⟨2018, 7, 21⟩

/-- Art. 47 second paragraph: Arts. 11(4), 15(7), 22 and 37(4) apply from 20 July 2017. -/
def earlyApplicationDate : Date := ⟨2017, 7, 20⟩

/-- Art. 44(1): existing UCITS and AIFs apply for authorisation by 21 January 2019. -/
def existingFundsDeadline : Date := ⟨2019, 1, 21⟩

/-- Art. 47: the Regulation entered into force on 20 July 2017, the day from which the
    empowerments apply. -/
theorem inForce_eq : inForce = ⟨2017, 7, 20⟩ := by decide

/-- Art. 47: the early provisions apply from entry into force. -/
theorem early_eq_inForce : earlyApplicationDate = inForce := by decide

/-- Art. 47: entry into force precedes general application, which precedes the deadline of
    Art. 44(1). -/
theorem dates_in_order : inForce < applicationDate ∧ applicationDate < existingFundsDeadline := by
  decide

/-- Art. 47 second paragraph: a provision applies on day `d`
    (`early` marks Arts. 11(4), 15(7), 22 and 37(4)). -/
def applies (early : Bool) (d : Date) : Bool :=
  if early then decide (earlyApplicationDate ≤ d) else decide (applicationDate ≤ d)

/-! ## Types of MMF (Arts. 1, 2, 3, 24(3) and 25(3)) -/

/-- Art. 3(1): the three types of MMF. -/
inductive MMFType where
  /-- Art. 2(13): variable net asset value MMF. -/
  | vnav
  /-- Art. 2(11): public debt constant net asset value MMF. -/
  | publicDebtCnav
  /-- Art. 2(12): low volatility net asset value MMF. -/
  | lvnav
  deriving DecidableEq, Repr

/-- Art. 2(14) and (15): short-term or standard MMF. -/
inductive Maturity where
  /-- Art. 2(14): short-term MMF, portfolio rules of Art. 24. -/
  | shortTerm
  /-- Art. 2(15): standard MMF, portfolio rules of Art. 25. -/
  | standard
  deriving DecidableEq, Repr

/-- Arts. 31 to 34: the type uses a constant NAV per unit (public debt CNAV and LVNAV). -/
def MMFType.constantNav : MMFType → Bool
  | .vnav => false
  | .publicDebtCnav => true
  | .lvnav => true

/-- Arts. 3(2) and 4(7): the form of an MMF as stated in its authorisation. -/
structure Form where
  /-- Art. 3(1): type. -/
  type : MMFType
  /-- Art. 4(7): short-term or standard. -/
  maturity : Maturity
  deriving DecidableEq, Repr

/-- Arts. 24(3) and 25(3): every type may be short-term; a standard MMF is a VNAV MMF. -/
def Form.valid (f : Form) : Bool := f.maturity == .shortTerm || f.type == .vnav

/-- Art. 3(1) with Arts. 24(3) and 25(3): every combination of type and maturity. -/
def allForms : List Form :=
  [⟨.vnav, .shortTerm⟩, ⟨.vnav, .standard⟩, ⟨.publicDebtCnav, .shortTerm⟩,
   ⟨.publicDebtCnav, .standard⟩, ⟨.lvnav, .shortTerm⟩, ⟨.lvnav, .standard⟩]

/-- Art. 25(3): exactly four of the six combinations are permitted. -/
theorem four_valid_forms : (allForms.filter Form.valid).length = 4 := by decide

/-- Art. 25(3): a valid standard MMF is a VNAV MMF. -/
theorem standard_is_vnav (f : Form) (h : f.valid = true) (hs : f.maturity = .standard) :
    f.type = .vnav := by
  cases f with
  | mk t m =>
    simp only at hs
    subst hs
    cases t <;> simp_all [Form.valid]

/-- Art. 25(3): a valid public debt CNAV or LVNAV MMF is a short-term MMF. -/
theorem constantNav_shortTerm (f : Form) (h : f.valid = true) (hc : f.type.constantNav = true) :
    f.maturity = .shortTerm := by
  cases f with
  | mk t m => cases t <;> cases m <;> simp_all [Form.valid, MMFType.constantNav]

/-- Art. 1(1) and Art. 6(1): a collective investment undertaking. -/
structure Undertaking where
  /-- Art. 1(1)(a): a UCITS or an AIF. -/
  ucitsOrAif : Bool
  /-- Art. 1(1)(b): invests in short-term assets. -/
  investsShortTerm : Bool
  /-- Art. 1(1)(c): money market returns or preserving the value of the investment. -/
  moneyMarketObjective : Bool
  /-- Art. 4(1): authorised as an MMF. -/
  authorisedAsMMF : Bool
  /-- Art. 6(1) and (2): uses the designation "MMF" or a designation suggesting it. -/
  usesDesignation : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1): the undertaking has the characteristics of an MMF. -/
def Undertaking.inScope (u : Undertaking) : Bool :=
  u.ucitsOrAif && u.investsShortTerm && u.moneyMarketObjective

/-- Art. 6(1): no use of the designation, and no substantially similar characteristics, without
    authorisation as an MMF. -/
def Undertaking.art6Compliant (u : Undertaking) : Bool :=
  u.authorisedAsMMF || (!u.usesDesignation && !u.inScope)

/-- Art. 2(1): a financial asset maturing on `maturity` is a short-term asset on `asOf`
    (residual maturity not exceeding 2 years). -/
def isShortTermAsset (asOf maturity : Date) : Bool := withinMonths asOf maturity 24

/-- Art. 2(11)(d): a public debt CNAV MMF invests at least 99,5 % of its assets in Art. 17(7)
    instruments, reverse repos secured with them and cash. -/
def publicDebtShareOk (publicDebtAndCash total : Nat) : Bool := atLeastBp publicDebtAndCash 9950 total

/-! ## Authorisation (Arts. 5 and 44) -/

/-- Art. 5(2) second subparagraph: the competent authority of the AIFM responds within 10 working
    days of the request (day number). -/
def aifmResponseDeadline (hol : List Date) (request : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol request.toDays 10

/-- Art. 5(6): the AIFM is informed within 2 months of a complete application (day number,
    Regulation 1182/71 applied). -/
def aifDecisionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.months 2)

/-- Art. 44(2): decision on an existing fund within 2 months of a complete application. -/
def existingFundDecisionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.months 2)

/-- Art. 5(6): the decision deadline is never before the application. -/
theorem aifDecision_after (hol : List Date) (complete : Date) (hv : complete.Valid) :
    complete.toDays ≤ aifDecisionDeadline hol complete := by
  have h1 := lastDay_le_periodEnd hol complete (.months 2)
  have h2 := Date.toDays_le_addMonths hv 2
  unfold aifDecisionDeadline
  simp only [Period.lastDay] at h1
  omega

/-! ## Eligible assets (Art. 9) -/

/-- Art. 9: categories of assets. -/
inductive AssetCategory where
  /-- Art. 9(1)(a): money market instruments. -/
  | moneyMarketInstrument
  /-- Art. 9(1)(b): eligible securitisations and ABCPs. -/
  | securitisation
  /-- Art. 9(1)(c): deposits with credit institutions. -/
  | deposit
  /-- Art. 9(1)(d): financial derivative instruments. -/
  | derivative
  /-- Art. 9(1)(e): repurchase agreements. -/
  | repo
  /-- Art. 9(1)(f): reverse repurchase agreements. -/
  | reverseRepo
  /-- Art. 9(1)(g): units or shares of other MMFs. -/
  | mmfUnits
  /-- Art. 9(3): ancillary liquid assets. -/
  | ancillaryLiquid
  /-- Art. 9(2)(c): equities. -/
  | equity
  /-- Art. 9(2)(c): commodities. -/
  | commodity
  /-- Art. 9(2)(a): any other asset. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 9(1) and (3): the category may be held by an MMF. -/
def AssetCategory.eligible : AssetCategory → Bool
  | .equity => false
  | .commodity => false
  | .other => false
  | _ => true

/-- Art. 9(2): activities of an MMF. -/
inductive Activity where
  /-- Art. 9(2)(b): a short sale of an instrument of the given category. -/
  | shortSale (c : AssetCategory)
  /-- Art. 9(2)(c): direct or indirect exposure to equity or commodities. -/
  | equityOrCommodityExposure
  /-- Art. 9(2)(d): securities lending or borrowing, or another encumbrance. -/
  | lendingBorrowingOrEncumbrance
  /-- Art. 9(2)(e): borrowing or lending cash. -/
  | cashBorrowingOrLending
  deriving DecidableEq, Repr

/-- Art. 9(2): the activity is prohibited. -/
def Activity.prohibited : Activity → Bool
  | .shortSale c => c == .moneyMarketInstrument || c == .securitisation || c == .mmfUnits
  | _ => true

/-! ## Money market instruments (Art. 10) -/

/-- Art. 10: a money market instrument. -/
structure MMI where
  /-- Art. 10(1)(a): falls within Art. 50(1)(a), (b), (c) or (h) of Directive 2009/65/EC. -/
  ucitsCategory : Bool
  /-- Art. 10(1)(b)(i): issue date. -/
  issued : Date
  /-- Art. 2(18): legal maturity. -/
  legalMaturity : Date
  /-- Art. 10(2): next interest rate reset date, if floating or swapped to floating. -/
  nextReset : Option Date
  /-- Art. 10(1)(c): favourable credit quality assessment under Arts. 19 to 22. -/
  favourableAssessment : Bool
  /-- Art. 10(3): issued or guaranteed by the Union, a Member State central authority or central
      bank, the ECB, the EIB, the ESM or the EFSF. -/
  sovereignExempt : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1)(b): legal maturity at issuance or residual maturity of 397 days or less. -/
def MMI.maturityOk (m : MMI) (asOf : Date) : Bool :=
  daysBetween m.issued m.legalMaturity ≤ 397 || daysBetween asOf m.legalMaturity ≤ 397

/-- Art. 10(2): days until the next interest rate reset (legal maturity for a fixed rate). -/
def MMI.resetDays (m : MMI) (asOf : Date) : Nat :=
  daysBetween asOf (m.nextReset.getD m.legalMaturity)

/-- Art. 10(2): residual maturity of at most 2 years and next reset within 397 days. -/
def MMI.standardMaturityOk (m : MMI) (asOf : Date) : Bool :=
  withinMonths asOf m.legalMaturity 24 && m.resetDays asOf ≤ 397

/-- Art. 10(1) to (3): the instrument is eligible for an MMF of the given maturity class. -/
def MMI.eligible (m : MMI) (mat : Maturity) (asOf : Date) : Bool :=
  m.ucitsCategory
    && (m.maturityOk asOf || (mat == .standard && m.standardMaturityOk asOf))
    && (m.favourableAssessment || m.sovereignExempt)

/-- Art. 10(2): every instrument eligible for a short-term MMF is eligible for a standard MMF. -/
theorem eligible_shortTerm_standard (m : MMI) (asOf : Date)
    (h : m.eligible .shortTerm asOf = true) : m.eligible .standard asOf = true := by
  unfold MMI.eligible at *
  cases h1 : m.ucitsCategory <;> cases h2 : m.maturityOk asOf <;> simp_all

/-! ## Securitisations and ABCPs (Art. 11) -/

/-- Art. 11(1): the three kinds of eligible securitisations and ABCPs. -/
inductive SecKind where
  /-- Art. 11(1)(a): a securitisation under Art. 13 of Delegated Regulation (EU) 2015/61. -/
  | lcr
  /-- Art. 11(1)(b): an ABCP of a fully supported programme. -/
  | abcp
  /-- Art. 11(1)(c): an STS securitisation or STS ABCP under Regulation (EU) 2017/2402. -/
  | sts
  deriving DecidableEq, Repr

/-- Art. 11: a securitisation or ABCP. -/
structure Securitisation where
  /-- Art. 11(1)(a) to (c). -/
  kind : SecKind
  /-- Art. 11(1): sufficiently liquid. -/
  liquid : Bool
  /-- Art. 11(1): favourable assessment under Arts. 19 to 22. -/
  favourable : Bool
  /-- Art. 11(1)(b)(i) to (iii): full support, no re-securitisation, no synthetic securitisation
      (relevant for `abcp` only). -/
  programmeOk : Bool
  /-- Issue date. -/
  issued : Date
  /-- Legal maturity. -/
  legalMaturity : Date
  /-- Next interest rate reset date, if any. -/
  nextReset : Option Date
  /-- Art. 11(2)(c) and (3)(b): an amortising instrument. -/
  amortising : Bool
  /-- Art. 11(2)(c) and (3)(b): weighted average life, in days. -/
  walDays : Nat
  deriving DecidableEq, Repr

/-- Helper for Art. 11: number of days in the 2 years following `asOf`. -/
def twoYearsDays (asOf : Date) : Nat := daysBetween asOf (asOf.addMonths 24)

/-- Art. 11(2)(c) and (3)(b): amortising LCR or STS securitisation with a WAL of 2 years or
    less. -/
def Securitisation.amortisingOk (s : Securitisation) (asOf : Date) : Bool :=
  (s.kind == .lcr || s.kind == .sts) && s.amortising && s.walDays ≤ twoYearsDays asOf

/-- Helper for Art. 11: days to the next reset (legal maturity for a fixed rate). -/
def Securitisation.resetDays (s : Securitisation) (asOf : Date) : Nat :=
  daysBetween asOf (s.nextReset.getD s.legalMaturity)

/-- Art. 11(2): maturity conditions for a short-term MMF. -/
def Securitisation.shortTermOk (s : Securitisation) (asOf : Date) : Bool :=
  (s.kind == .lcr && withinMonths s.issued s.legalMaturity 24 && s.resetDays asOf ≤ 397)
    || ((s.kind == .abcp || s.kind == .sts)
        && (daysBetween s.issued s.legalMaturity ≤ 397 || daysBetween asOf s.legalMaturity ≤ 397))
    || s.amortisingOk asOf

/-- Art. 11(3): maturity conditions for a standard MMF. -/
def Securitisation.standardOk (s : Securitisation) (asOf : Date) : Bool :=
  ((withinMonths s.issued s.legalMaturity 24 || withinMonths asOf s.legalMaturity 24)
      && s.resetDays asOf ≤ 397)
    || s.amortisingOk asOf

/-- Art. 11(1) to (3): the securitisation or ABCP is eligible for an MMF of the given class. -/
def Securitisation.eligible (s : Securitisation) (mat : Maturity) (asOf : Date) : Bool :=
  s.liquid && s.favourable && (s.kind != .abcp || s.programmeOk)
    && (match mat with
        | .shortTerm => s.shortTermOk asOf
        | .standard => s.standardOk asOf)

/-! ## Deposits, derivatives, repos and reverse repos (Arts. 12 to 15) -/

/-- Art. 12: a deposit with a credit institution. -/
structure Deposit where
  /-- Art. 12(a): repayable on demand or withdrawable at any time. -/
  onDemand : Bool
  /-- Art. 12(b): maturity date. -/
  maturity : Date
  /-- Art. 12(c): registered office in a Member State or equivalent prudential rules. -/
  euOrEquivalent : Bool
  deriving DecidableEq, Repr

/-- Art. 12: the deposit is eligible on `asOf` (maturity in no more than 12 months). -/
def Deposit.eligible (d : Deposit) (asOf : Date) : Bool :=
  d.onDemand && withinMonths asOf d.maturity 12 && d.euOrEquivalent

/-- Art. 13(a): the underlying of a derivative. -/
inductive Underlying where
  | interestRate | exchangeRate | currency | indexOfThose | equity | commodity | credit | other
  deriving DecidableEq, Repr

/-- Art. 13: a financial derivative instrument. -/
structure Derivative where
  /-- Art. 13(a). -/
  underlying : Underlying
  /-- Art. 13(b): only for hedging interest rate or exchange rate risks of other investments. -/
  hedgingOnly : Bool
  /-- Art. 13: dealt in OTC rather than on a regulated market. -/
  otc : Bool
  /-- Art. 13(c): counterparty supervised and of an approved category. -/
  counterpartyApproved : Bool
  /-- Art. 13(d): daily reliable valuation and close-out at fair value at any time. -/
  dailyValuation : Bool
  deriving DecidableEq, Repr

/-- Art. 13: the derivative is eligible. -/
def Derivative.eligible (d : Derivative) : Bool :=
  (d.underlying == .interestRate || d.underlying == .exchangeRate || d.underlying == .currency
      || d.underlying == .indexOfThose)
    && d.hedgingOnly && (!d.otc || (d.counterpartyApproved && d.dailyValuation))

/-- Art. 14: a repurchase agreement. -/
structure Repo where
  /-- Art. 14(a): duration in working days. -/
  workingDays : Nat
  /-- Art. 14(a): only for liquidity management. -/
  liquidityOnly : Bool
  /-- Art. 14(b): the counterparty may not dispose of the collateral without consent. -/
  collateralRestricted : Bool
  /-- Art. 14(c): the cash received is only placed on deposits or invested in Art. 15(6) assets. -/
  cashUseOk : Bool
  /-- Art. 14(e): prior notice for termination, in working days. -/
  noticeWorkingDays : Nat
  deriving DecidableEq, Repr

/-- Art. 14(a), (b), (c) and (e): the repo is eligible. -/
def Repo.eligible (r : Repo) : Bool :=
  r.workingDays ≤ 7 && r.liquidityOnly && r.collateralRestricted && r.cashUseOk
    && r.noticeWorkingDays ≤ 2

/-- Art. 14(d) and (da): cash received under repos not centrally cleared at most 10 % and under
    centrally cleared repos at most 15 % of the assets. -/
def repoCashOk (nonCcpCash ccpCash total : Nat) : Bool :=
  withinBp nonCcpCash 1000 total && withinBp ccpCash 1500 total

/-- Art. 15: a reverse repurchase agreement. -/
structure ReverseRepo where
  /-- Art. 15(1)(a): prior notice for termination, in working days. -/
  noticeWorkingDays : Nat
  /-- Cash paid out. -/
  cash : Nat
  /-- Art. 15(1)(b): market value of the assets received. -/
  collateralValue : Nat
  /-- Art. 15(2) and (6): assets received meet Art. 10 or Art. 15(6). -/
  collateralEligible : Bool
  /-- Art. 15(3): securitisations or ABCPs received. -/
  collateralHasSecuritisation : Bool
  /-- Art. 15(2) second subparagraph: assets received sold, reinvested or pledged. -/
  collateralReused : Bool
  /-- Art. 15(4): amounts received per issuer, with a flag for Art. 17(7) instruments. -/
  collateralByIssuer : List (Nat × Bool)
  /-- Art. 15(4): issuers independent from, and not highly correlated with, the counterparty. -/
  issuerIndependent : Bool
  /-- Art. 15(5): the full cash is recallable at any time. -/
  recallable : Bool
  deriving DecidableEq, Repr

/-- Art. 15(1) to (5): the reverse repo is eligible for an MMF with net asset value `nav`. -/
def ReverseRepo.eligible (r : ReverseRepo) (nav : Nat) : Bool :=
  r.noticeWorkingDays ≤ 2 && decide (r.cash ≤ r.collateralValue) && r.collateralEligible
    && !r.collateralHasSecuritisation && !r.collateralReused
    && r.collateralByIssuer.all (fun p => p.2 || withinBp p.1 1500 nav)
    && r.issuerIndependent && r.recallable

/-! ## Units of other MMFs (Art. 16) -/

/-- Art. 16: a targeted MMF. -/
structure TargetMMF where
  /-- Art. 16(1)(a): maximum share of its assets its rules allow in other MMFs, basis points. -/
  maxInOtherMMFsBp : Nat
  /-- Art. 16(1)(b): it holds units of the acquiring MMF. -/
  holdsAcquirer : Bool
  /-- Art. 16(4)(a): authorised under this Regulation. -/
  authorised : Bool
  /-- Art. 16(4)(b): a linked manager charges subscription or redemption fees. -/
  linkedManagerCharges : Bool
  /-- Arts. 16(6) and (7): its maturity class. -/
  maturity : Maturity
  deriving DecidableEq, Repr

/-- Art. 16(1), (4), (6) and (7): units of the target are eligible for an acquirer of class
    `acq`. -/
def TargetMMF.eligible (t : TargetMMF) (acq : Maturity) : Bool :=
  t.maxInOtherMMFsBp ≤ 1000 && !t.holdsAcquirer && t.authorised && !t.linkedManagerCharges
    && (acq == .standard || t.maturity == .shortTerm)

/-- Art. 16(2), (3) and (5): at most 5 % per MMF and 17,5 % in aggregate, unless the employee
    savings derogation of Art. 16(5) applies. -/
def mmfUnitsLimitsOk (employeeSavings : Bool) (perTarget : List Nat) (total : Nat) : Bool :=
  employeeSavings
    || (perTarget.all (fun x => withinBp x 500 total) && withinBp (sumNat perTarget) 1750 total)

/-- Art. 16(4)(c): management fee disclosure from 10 % of the assets in other MMFs. -/
def feeDisclosureRequired (perTarget : List Nat) (total : Nat) : Bool :=
  atLeastBp (sumNat perTarget) 1000 total

/-! ## Diversification and concentration (Arts. 17 and 18) -/

/-- Art. 17: exposures of an MMF to one body (a group counts as one body, Art. 17(10)). -/
structure Body where
  /-- Art. 17(1)(a) and (7): money market instruments, securitisations and ABCPs issued, by
      issue. -/
  issues : List Nat
  /-- Art. 17(1)(b): deposits with the body. -/
  deposits : Nat
  /-- Art. 17(4) and (6)(c): counterparty exposure from derivatives not centrally cleared. -/
  otcDerivatives : Nat
  /-- Art. 17(5): cash in reverse repos with the body not centrally cleared. -/
  reverseRepoCash : Nat
  /-- Art. 17(8): covered bonds issued by the body. -/
  coveredBonds : Nat
  /-- Art. 17(9): other bonds meeting Art. 10(1)(f) or 11(1)(c) of Delegated Regulation
      2015/61. -/
  lcrBonds : Nat
  /-- Art. 17(7): a public issuer or guarantor listed there. -/
  publicIssuer : Bool
  deriving DecidableEq, Repr

/-- Art. 17(1)(a): total money market instruments, securitisations and ABCPs of the body. -/
def Body.mmi (b : Body) : Nat := sumNat b.issues

/-- Art. 17: derogations available to the MMF. -/
structure Derogations where
  /-- Art. 17(1)(b): insufficient viable credit institutions in the home Member State. -/
  bankingSectorInsufficient : Bool
  /-- Art. 17(6) second subparagraph: insufficient viable financial institutions. -/
  financialMarketInsufficient : Bool
  /-- Art. 17(7): authorisation by the competent authority, with the disclosures of points (c)
      and (d). -/
  publicDebtAuthorised : Bool
  /-- Art. 17(3): the delegated act of Art. 11(4) applies (STS regime). -/
  stsRegime : Bool
  deriving DecidableEq, Repr

/-- Art. 17(7): the body qualifies for the up to 100 % derogation (six issues, 30 % per issue). -/
def Body.publicDerogation (b : Body) (d : Derogations) (total : Nat) : Bool :=
  b.publicIssuer && d.publicDebtAuthorised && decide (6 ≤ b.issues.length)
    && b.issues.all (fun x => withinBp x 3000 total)

/-- Art. 17(1)(a), (2) and (7): the per-body limit for instruments of the body. -/
def Body.issuerOk (b : Body) (t : MMFType) (d : Derogations) (total : Nat) : Bool :=
  withinBp b.mmi 500 total || (t == .vnav && withinBp b.mmi 1000 total)
    || b.publicDerogation d total

/-- Art. 17(2): sum of instruments of the bodies above 5 % that do not use Art. 17(7). -/
def bucket40 (bs : List Body) (d : Derogations) (total : Nat) : Nat :=
  sumNat ((bs.filter (fun b => aboveBp b.mmi 500 total && !b.publicDerogation d total)).map
    Body.mmi)

/-- Art. 17(6): combined exposure to one body (instruments under Art. 17(7) excluded). -/
def Body.combined (b : Body) (d : Derogations) (total : Nat) : Nat :=
  (if b.publicDerogation d total then 0 else b.mmi) + b.deposits + b.otcDerivatives

/-- Art. 17(8) and (9): sum of the covered bonds of the issuers above 5 %. -/
def coveredBucket (bs : List Body) (total : Nat) : Nat :=
  sumNat ((bs.filter (fun b => aboveBp b.coveredBonds 500 total)).map Body.coveredBonds)

/-- Art. 17(9): sum of covered and LCR bonds of the issuers above 5 %. -/
def lcrBucket (bs : List Body) (total : Nat) : Nat :=
  sumNat ((bs.filter (fun b => aboveBp (b.coveredBonds + b.lcrBonds) 500 total)).map
    (fun b => b.coveredBonds + b.lcrBonds))

/-- Art. 17(1), (4), (5) first subparagraph, (6), (8) and (9): limits for one body. -/
def Body.ok (b : Body) (t : MMFType) (d : Derogations) (total : Nat) : Bool :=
  b.issuerOk t d total
    && withinBp b.deposits (if d.bankingSectorInsufficient then 1500 else 1000) total
    && withinBp b.otcDerivatives 500 total
    && withinBp b.reverseRepoCash 1500 total
    && withinBp (b.combined d total) (if d.financialMarketInsufficient then 2000 else 1500) total
    && withinBp b.coveredBonds 1000 total
    && withinBp (b.coveredBonds + b.lcrBonds) 2000 total

/-- Art. 17: a portfolio for the diversification test. -/
structure Portfolio where
  /-- Art. 3(1): type of MMF. -/
  type : MMFType
  /-- Total assets. -/
  total : Nat
  /-- Art. 17: exposures per body. -/
  bodies : List Body
  /-- Art. 17(3): all securitisations and ABCPs. -/
  securitisations : Nat
  /-- Art. 17(3): of which not STS. -/
  nonSts : Nat
  /-- Art. 17(5) second subparagraph: cash per centrally cleared reverse repo. -/
  ccpReverseRepos : List Nat
  deriving DecidableEq, Repr

/-- Art. 17(3): aggregate limits for securitisations and ABCPs. -/
def securitisationOk (stsRegime : Bool) (all nonSts total : Nat) : Bool :=
  if stsRegime then withinBp all 2000 total && withinBp nonSts 1500 total
  else withinBp all 1500 total

/-- Art. 17: the portfolio meets all diversification limits. -/
def Portfolio.diversified (p : Portfolio) (d : Derogations) : Bool :=
  p.bodies.all (fun b => b.ok p.type d p.total)
    && (p.type != .vnav || withinBp (bucket40 p.bodies d p.total) 4000 p.total)
    && securitisationOk d.stsRegime p.securitisations p.nonSts p.total
    && p.ccpReverseRepos.all (fun x => withinBp x 1500 p.total)
    && withinBp (coveredBucket p.bodies p.total) 4000 p.total
    && withinBp (lcrBucket p.bodies p.total) 6000 p.total

/-- Art. 17(2): the per-body limit of a VNAV MMF is never stricter than that of another type. -/
theorem issuerOk_vnav (b : Body) (t : MMFType) (d : Derogations) (total : Nat)
    (h : b.issuerOk t d total = true) : b.issuerOk .vnav d total = true := by
  unfold Body.issuerOk at *
  cases h1 : withinBp b.mmi 500 total <;> cases h2 : withinBp b.mmi 1000 total <;>
    cases h3 : b.publicDerogation d total <;> cases t <;> simp_all

/-- Helper for Art. 17: `withinBp` is antitone in the amount. -/
theorem withinBp_mono {a a' bp total : Nat} (h : a' ≤ a) (ha : withinBp a bp total = true) :
    withinBp a' bp total = true := by
  unfold withinBp at *
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right 10000 h) ha

/-- Helper for Art. 17: `withinBp` is monotone in the limit. -/
theorem withinBp_limit_mono {a bp bp' total : Nat} (h : bp ≤ bp') (ha : withinBp a bp total = true) :
    withinBp a bp' total = true := by
  unfold withinBp at *
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans ha (Nat.mul_le_mul_right total h)

/-- Art. 17(1)(b): the 15 % derogation for deposits only relaxes the limit. -/
theorem deposits_derogation_relaxes (x total : Nat) (h : withinBp x 1000 total = true) :
    withinBp x 1500 total = true := withinBp_limit_mono (by decide) h

/-- Art. 18: holding of instruments of one body against the amount the body issued. -/
def concentrationOk (held issuedByBody : Nat) (publicIssuer : Bool) : Bool :=
  publicIssuer || withinBp held 1000 issuedByBody

/-! ## Portfolio rules (Arts. 24 and 25) -/

/-- Arts. 24 and 25: a holding of the portfolio. -/
structure Holding where
  /-- Value of the holding. -/
  value : Nat
  /-- Art. 2(19): days to legal maturity or, if shorter, to the next reset. -/
  wamDays : Nat
  /-- Art. 2(20), Art. 24(1) and 25(1) second and third subparagraphs: days to legal maturity,
      put exercise or under the amortisation profile. -/
  walDays : Nat
  /-- Art. 24(1)(g): residual maturity in days. -/
  residualDays : Nat
  /-- Arts. 24(1)(c), (d) and 25(1)(c): daily maturing asset, reverse repo or cash on one
      working day's notice. -/
  daily : Bool
  /-- Arts. 24(1)(e), (f) and 25(1)(d): weekly maturing asset, reverse repo or cash on five
      working days' notice. -/
  weekly : Bool
  /-- Art. 24(1)(g): Art. 17(7) asset, highly liquid, redeemed and settled within one working
      day. -/
  publicLiquid : Bool
  /-- Arts. 24(1)(h) and 25(1)(e): money market instrument or MMF unit redeemed and settled
      within five working days. -/
  fiveDaySettle : Bool
  deriving DecidableEq, Repr

/-- Helper for Arts. 24 and 25: total value of the holdings. -/
def totalValue (hs : List Holding) : Nat := sumNat (hs.map Holding.value)

/-- Arts. 24(1)(a) and 25(1)(a): WAM limit in days on `asOf` (60 days; 6 months). -/
def wamLimit (mat : Maturity) (asOf : Date) : Nat :=
  match mat with
  | .shortTerm => 60
  | .standard => daysBetween asOf (asOf.addMonths 6)

/-- Arts. 24(1)(b) and 25(1)(b): WAL limit in days on `asOf` (120 days; 12 months). -/
def walLimit (mat : Maturity) (asOf : Date) : Nat :=
  match mat with
  | .shortTerm => 120
  | .standard => daysBetween asOf (asOf.addMonths 12)

/-- Art. 2(19) and Arts. 24(1)(a), 25(1)(a): the value-weighted average maturity is at most
    `limit` days. -/
def wamOk (limit : Nat) (hs : List Holding) : Bool :=
  decide (sumNat (hs.map (fun h => h.value * h.wamDays)) ≤ limit * totalValue hs)

/-- Art. 2(20) and Arts. 24(1)(b), 25(1)(b): the value-weighted average life is at most `limit`
    days. -/
def walOk (limit : Nat) (hs : List Holding) : Bool :=
  decide (sumNat (hs.map (fun h => h.value * h.walDays)) ≤ limit * totalValue hs)

/-- Arts. 24(1)(c), (d) and 25(1)(c): minimum daily maturing assets, basis points. -/
def dailyMin (t : MMFType) : Nat := if t.constantNav then 1000 else 750

/-- Arts. 24(1)(e), (f) and 25(1)(d): minimum weekly maturing assets, basis points. -/
def weeklyMin (t : MMFType) : Nat := if t.constantNav then 3000 else 1500

/-- Arts. 24(1)(g), (h) and 25(1)(e): cap on additional assets counted as weekly, basis points. -/
def weeklyExtraCap (t : MMFType) : Nat := if t.constantNav then 1750 else 750

/-- Helper for Arts. 24 and 25: value of daily maturing assets. -/
def dailyValue (hs : List Holding) : Nat :=
  sumNat ((hs.filter Holding.daily).map Holding.value)

/-- Helper for Arts. 24 and 25: value of weekly maturing assets (daily ones included). -/
def weeklyValue (hs : List Holding) : Nat :=
  sumNat ((hs.filter (fun h => h.daily || h.weekly)).map Holding.value)

/-- Arts. 24(1)(g), (h) and 25(1)(e): value of the additional assets that may count as weekly. -/
def extraValue (t : MMFType) (hs : List Holding) : Nat :=
  sumNat ((hs.filter (fun h => !(h.daily || h.weekly) &&
    (if t.constantNav then h.publicLiquid && decide (h.residualDays ≤ 190) else h.fiveDaySettle))).map
    Holding.value)

/-- Arts. 24(1)(c), (d) and 25(1)(c): daily liquidity requirement. -/
def dailyOk (t : MMFType) (hs : List Holding) : Bool :=
  atLeastBp (dailyValue hs) (dailyMin t) (totalValue hs)

/-- Arts. 24(1)(e) to (h) and 25(1)(d), (e): weekly liquidity requirement, with the capped
    additional assets. -/
def weeklyOk (t : MMFType) (hs : List Holding) : Bool :=
  decide (weeklyMin t * totalValue hs ≤
    weeklyValue hs * 10000 + min (extraValue t hs * 10000) (weeklyExtraCap t * totalValue hs))

/-- Arts. 24(1) and 25(1): all portfolio rules of an MMF of form `f` on `asOf`. -/
def portfolioOk (f : Form) (asOf : Date) (hs : List Holding) : Bool :=
  wamOk (wamLimit f.maturity asOf) hs && walOk (walLimit f.maturity asOf) hs
    && dailyOk f.type hs && weeklyOk f.type hs

/-- Arts. 24(1)(c) to (f) and 25(1)(c), (d) second sentences: an asset other than a daily
    (weekly) maturing one may not be acquired if the daily (weekly) share would fall below the
    minimum. -/
def mayAcquire (t : MMFType) (hs : List Holding) (new : Holding) : Bool :=
  (new.daily || dailyOk t (hs ++ [new])) && (new.daily || new.weekly || weeklyOk t (hs ++ [new]))

/-- Arts. 24(1)(c) and (d): the daily requirement of a VNAV MMF is weaker than that of a
    public debt CNAV or LVNAV MMF. -/
theorem dailyOk_vnav (t : MMFType) (hs : List Holding) (h : dailyOk t hs = true) :
    dailyOk .vnav hs = true := by
  unfold dailyOk atLeastBp at *
  simp only [decide_eq_true_eq] at *
  have : dailyMin .vnav ≤ dailyMin t := by cases t <;> decide
  exact Nat.le_trans (Nat.mul_le_mul_right _ this) h

/-- Arts. 24(1)(c) to (f) and 25(1)(c), (d): a daily maturing asset may always be acquired. -/
theorem mayAcquire_daily (t : MMFType) (hs : List Holding) (new : Holding)
    (h : new.daily = true) : mayAcquire t hs new = true := by
  simp [mayAcquire, h]

/-! ## Valuation and NAV (Arts. 29 to 33) -/

/-- Art. 29(7): an asset of an LVNAV MMF may be valued at amortised cost (residual maturity up to
    75 days, within 10 basis points of the Art. 29(2) to (4) price). -/
def lvnavAmortisedCostOk (residualDays amortisedPrice marketPrice : Nat) : Bool :=
  decide (residualDays ≤ 75) && closeWithin amortisedPrice marketPrice 10

/-- Art. 29: valuation methods. -/
inductive Method where
  | markToMarket | markToModel | amortisedCost
  deriving DecidableEq, Repr

/-- Art. 29(2), (4), (6) and (7): the method is permitted for an asset of an MMF of type `t`
    (`marketAvailable`: mark-to-market possible with good quality data; `lvnavOk`: the
    conditions of Art. 29(7) are met). -/
def methodPermitted (t : MMFType) (marketAvailable lvnavOk : Bool) : Method → Bool
  | .markToMarket => marketAvailable
  | .markToModel => !marketAvailable
  | .amortisedCost => t == .publicDebtCnav || (t == .lvnav && lvnavOk)

/-- Art. 29(4) and (6): a VNAV MMF never uses the amortised cost method. -/
theorem vnav_no_amortised (m l : Bool) : methodPermitted .vnav m l .amortisedCost = false := by
  simp [methodPermitted]

/-- Helper for Arts. 30 to 32: division rounded to the nearest integer, halves up. -/
def roundDiv (n d : Nat) : Nat := (2 * n + d) / (2 * d)

/-- Art. 30(1) and (2): NAV per unit in ten-thousandths of the currency unit (assets and
    liabilities in cents), rounded to the nearest basis point. -/
def navPerUnit (assets liabilities units : Nat) : Nat :=
  roundDiv ((assets - liabilities) * 100) units

/-- Art. 31(1) and (2) and Art. 32(1) and (2): constant NAV per unit from assets at amortised cost, rounded
    to the nearest percentage point (cent), expressed in ten-thousandths of the currency unit. -/
def constantNavPerUnit (amortisedAssets liabilities units : Nat) : Nat :=
  roundDiv (amortisedAssets - liabilities) units * 100

/-- Art. 33(2)(b): the constant NAV is within 20 basis points of the NAV. -/
def lvnavCollarOk (cnav nav : Nat) : Bool := closeWithin cnav nav 20

/-- Art. 33(1) and (2): the price at which units are issued or redeemed. -/
def dealingPrice (t : MMFType) (cnav nav : Nat) : Nat :=
  match t with
  | .vnav => nav
  | .publicDebtCnav => cnav
  | .lvnav => if lvnavCollarOk cnav nav then cnav else nav

/-- Art. 33(1): a VNAV MMF deals at the NAV. -/
theorem vnav_deals_at_nav (c n : Nat) : dealingPrice .vnav c n = n := rfl

/-- Art. 33(2)(b): an LVNAV MMF always deals within 20 basis points of the NAV. -/
theorem lvnav_price_in_collar (c n : Nat) : closeWithin (dealingPrice .lvnav c n) n 20 = true := by
  unfold dealingPrice
  by_cases hc : lvnavCollarOk c n = true
  · simp only [hc, ite_true]
    simpa [lvnavCollarOk] using hc
  · simp only [hc]
    simp [closeWithin]

/-! ## Liquidity fees, gates and suspensions (Art. 34) -/

/-- Art. 34(1): situation of a public debt CNAV or LVNAV MMF on a working day. -/
structure Liquidity where
  /-- Total assets. -/
  total : Nat
  /-- Art. 24(1)(e): weekly maturing assets. -/
  weekly : Nat
  /-- Art. 34(1)(a): net redemptions on that working day. -/
  netRedemptions : Nat
  deriving DecidableEq, Repr

/-- Art. 34(1)(a): weekly assets below 30 % and net daily redemptions above 10 %. -/
def triggerA (s : Liquidity) : Bool :=
  !atLeastBp s.weekly 3000 s.total && aboveBp s.netRedemptions 1000 s.total

/-- Art. 34(1)(b): weekly assets below 10 %. -/
def triggerB (s : Liquidity) : Bool := !atLeastBp s.weekly 1000 s.total

/-- Art. 34(1): measures the board may take. -/
inductive Measure where
  /-- Art. 34(1)(a)(i) and (b)(i): liquidity fees on redemptions. -/
  | liquidityFee
  /-- Art. 34(1)(a)(ii): redemption gate limiting daily redemptions to `bp` of the units, for
      `days` working days. -/
  | gate (bp days : Nat)
  /-- Art. 34(1)(a)(iii) and (b)(ii): suspension of redemptions for `days` working days. -/
  | suspension (days : Nat)
  /-- Art. 34(1)(a)(iv): no immediate action beyond Art. 24(2). -/
  | noAction
  deriving DecidableEq, Repr

/-- Art. 34(1)(a): the measure is among those of point (a), within its limits. -/
def Measure.validA : Measure → Bool
  | .liquidityFee => true
  | .gate bp days => bp ≤ 1000 && days ≤ 15
  | .suspension days => days ≤ 15
  | .noAction => true

/-- Art. 34(1)(b): the measure is among those of point (b), within its limits. -/
def Measure.validB : Measure → Bool
  | .liquidityFee => true
  | .suspension days => days ≤ 15
  | _ => false

/-- Art. 34(1): the board decision `ms` answers the triggers that apply. -/
def boardDecisionOk (s : Liquidity) (ms : List Measure) : Bool :=
  (!triggerA s || (!ms.isEmpty && ms.all Measure.validA))
    && (!triggerB s || (!ms.isEmpty && ms.all Measure.validB))

/-- Art. 34(1)(b): below 10 % weekly assets, taking no action is not enough. -/
theorem noAction_not_enough (s : Liquidity) (h : triggerB s = true) :
    boardDecisionOk s [.noAction] = false := by
  simp [boardDecisionOk, h, Measure.validB]

/-- Art. 34(1)(b) and (a): every measure of point (b) is also a measure of point (a). -/
theorem validB_validA (m : Measure) (h : m.validB = true) : m.validA = true := by
  cases m <;> simp_all [Measure.validA, Measure.validB]

/-- Helper for Art. 34(2): number of suspended days in the 90 days starting on day `start`. -/
def suspendedIn (days : List Nat) (start : Nat) : Nat :=
  (days.filter (fun d => decide (start ≤ d) && decide (d < start + 90))).length

/-- Art. 34(2): suspensions totalling more than 15 days within 90 days (`days`: the distinct
    day numbers suspended). -/
def ceasesConstantNav (days : List Nat) : Bool :=
  days.any (fun s => decide (15 < suspendedIn days s))

/-- Helper for Art. 34(2): more suspension days never reduce the count. -/
theorem suspendedIn_append (a b : List Nat) (s : Nat) :
    suspendedIn a s ≤ suspendedIn (a ++ b) s := by
  unfold suspendedIn
  simp [List.filter_append]

/-- Art. 34(2): once the threshold is crossed, further suspensions do not restore the status. -/
theorem ceases_mono (a b : List Nat) (h : ceasesConstantNav a = true) :
    ceasesConstantNav (a ++ b) = true := by
  unfold ceasesConstantNav at *
  rw [List.any_eq_true] at *
  obtain ⟨s, hs, hgt⟩ := h
  refine ⟨s, List.mem_append_left _ hs, ?_⟩
  have := suspendedIn_append a b s
  simp only [decide_eq_true_eq] at *
  omega

/-- Art. 34(2): the type of the MMF after the suspensions `days`; `none` once a public debt CNAV
    or LVNAV MMF ceases to be one. -/
def typeAfterSuspensions (t : MMFType) (days : List Nat) : Option MMFType :=
  if t.constantNav && ceasesConstantNav days then none else some t

/-! ## External support (Art. 35) -/

/-- Art. 35(2) second subparagraph: listed forms of external support. -/
inductive SupportForm where
  /-- Art. 35(2)(a). -/
  | cashInjection
  /-- Art. 35(2)(b). -/
  | assetPurchaseAtInflatedPrice
  /-- Art. 35(2)(c). -/
  | unitPurchaseForLiquidity
  /-- Art. 35(2)(d). -/
  | guaranteeOrLetterOfSupport
  /-- Art. 35(2)(e). -/
  | actionToMaintainLiquidityAndNav
  deriving DecidableEq, Repr

/-- Art. 35(2): who offers the support. -/
inductive Party where
  | fundItself | sponsor | manager | otherThirdParty
  deriving DecidableEq, Repr

/-- Art. 35(2): an action benefiting an MMF. -/
structure SupportAction where
  /-- Who acts. -/
  party : Party
  /-- Art. 35(2)(a) to (e): a listed form, if any. -/
  form : Option SupportForm
  /-- Art. 35(2) first subparagraph: intended for or in effect guaranteeing liquidity or
      stabilising the NAV. -/
  guaranteesLiquidityOrNav : Bool
  deriving DecidableEq, Repr

/-- Art. 35(2): the action is external support (third parties include the sponsor). -/
def SupportAction.isExternal (a : SupportAction) : Bool :=
  a.party != .fundItself && (a.form.isSome || a.guaranteesLiquidityOrNav)

/-- Art. 35(1): no external support is received. -/
def noExternalSupport (as : List SupportAction) : Bool := as.all (fun a => !a.isExternal)

/-- Art. 35(2): every listed form offered by the sponsor is external support. -/
theorem sponsor_listed_form (f : SupportForm) (g : Bool) :
    (SupportAction.mk .sponsor (some f) g).isExternal = true := by
  simp [SupportAction.isExternal]

/-! ## Transparency and reporting (Arts. 36 and 37) and review periods -/

/-- Art. 36(3) and (4): statements of a marketing document. -/
structure Marketing where
  /-- Art. 36(3)(a). -/
  notGuaranteed : Bool
  /-- Art. 36(3)(b). -/
  differentFromDeposit : Bool
  /-- Art. 36(3)(c). -/
  noExternalSupport : Bool
  /-- Art. 36(3)(d). -/
  investorBearsLoss : Bool
  /-- Art. 36(4): suggests a guarantee. -/
  suggestsGuarantee : Bool
  deriving DecidableEq, Repr

/-- Art. 36(3) and (4): the marketing document complies. -/
def Marketing.ok (m : Marketing) : Bool :=
  m.notGuaranteed && m.differentFromDeposit && m.noExternalSupport && m.investorBearsLoss
    && !m.suggestsGuarantee

/-- Art. 37(1): reporting interval in months (quarterly; annual at most EUR 100 000 000). -/
def reportingIntervalMonths (assetsUnderManagement : Nat) : Nat :=
  if assetsUnderManagement ≤ eur 100000000 then 12 else 3

/-- Art. 37(5): competent authorities transmit to ESMA within 30 days of the quarter end. -/
def esmaTransmissionDeadline (quarterEnd : Date) : Date := quarterEnd.addDays 30

/-- Art. 37(3)(a) and (b): reportable LVNAV deviation events (asset above 10 basis points;
    constant NAV above 20 basis points). -/
def lvnavReportable (amortisedPrice marketPrice cnav nav : Nat) : Bool :=
  !closeWithin amortisedPrice marketPrice 10 || !lvnavCollarOk cnav nav

/-- Art. 37(3)(b) with Art. 33(2)(b): whenever an LVNAV MMF must deal at the NAV instead of the
    constant NAV, the event is reportable. -/
theorem collar_breach_reportable (a m c n : Nat) (h : dealingPrice .lvnav c n ≠ c) :
    lvnavReportable a m c n = true := by
  unfold dealingPrice at h
  unfold lvnavReportable
  cases hc : lvnavCollarOk c n <;> simp_all

/-- Art. 19(4)(c) and (e): next review of the credit assessments and methodologies (at least
    annually). -/
def creditReviewDue (last : Date) : Date := last.addMonths 12

/-- Art. 28(3): next stress test due (at least bi-annually, see Assumptions). -/
def stressTestDue (last : Date) : Date := last.addMonths 6

/-- Art. 28(5): the stress test report and action plan are kept at least 5 years. -/
def stressReportKeptUntil (report : Date) : Date := report.addMonths 60

end EuLaw.Finance.MoneyMarketFunds
