import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.EMIR
import EuLawLean.Company.Accounting

/-!
# SFTR, Regulation (EU) 2015/2365 (partial)

Regulation (EU) 2015/2365 of the European Parliament and of the Council of 25 November 2015 on
transparency of securities financing transactions and of reuse and amending Regulation (EU)
No 648/2012, OJ L 337, 23.12.2015, p. 1, ELI http://data.europa.eu/eli/reg/2015/2365/oj.

## Version used

Consolidated version 02015R2365-20240109 (CELLAR), which incorporates M1 Commission Delegated
Regulation (EU) 2019/463 (Art. 2(2)(c): the central bank and public debt bodies of the United
Kingdom), M2 Regulation (EU) 2021/23 (CCP recovery and resolution: Art. 12(2)(n)) and
M3 Regulation (EU) 2023/2869 (ESAP: Art. 32a). CELLAR records no amending act later than
2023/2869, so the text as consolidated on 9 January 2024 is the text applicable on
11 December 2026.

EMIR Refit, Regulation (EU) 2019/834, is not recorded by CELLAR as amending this Regulation and
the consolidated text carries no marker from it: the allocation of reporting in Art. 4(3) is the
original 2015 text (the Refit introduced the analogous rule in Art. 9(1a) of EMIR, modelled in
`EuLaw.Finance.EMIR`). Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(1): counterparties to an SFT established in the Union (all branches, wherever located)
  or in a third country for SFTs of a Union branch; UCITS management and investment companies,
  AIFMs; counterparties engaging in reuse, also third-country ones where the reuse is effected by
  a Union branch or concerns collateral provided by a Union counterparty or Union branch.
* Art. 2(2): Arts. 4 and 15 do not apply to ESCB members, similar Member State bodies, Union
  public debt bodies, the BIS and (M1) the United Kingdom central bank and public debt bodies;
  Art. 2(3): Art. 4 does not apply to transactions to which an ESCB member is a counterparty.
* Art. 3(3), (4), (11), (12): financial counterparties (points (a) to (i)), non-financial
  counterparties, the four kinds of SFT, reuse excluding liquidation on default.
* Art. 4(1): report conclusion, modification or termination no later than the working day
  following it; SFTs concluded before the Art. 33(2)(a) date and outstanding on it are reported
  if their remaining maturity exceeds 180 days, or if they have an open maturity and remain
  outstanding 180 days after that date, within 190 days of that date.
* Art. 4(2): reporting may be delegated; Art. 4(3): the financial counterparty reports for both
  where the non-financial counterparty does not exceed at least two of the three criteria of
  Art. 3(3) of Directive 2013/34/EU; the management company reports for a UCITS it manages, the
  AIFM for an AIF.
* Art. 4(4): records kept for at least five years following termination; Art. 4(5): report to
  ESMA where no trade repository is available; Art. 4(7), (8): reporting does not infringe
  disclosure restrictions and gives rise to no liability.
* Art. 5(6): completeness assessed within 20 working days of receipt; Art. 7(1): decision within
  40 working days of the notification of completeness; Art. 7(2): effect on the fifth working day
  following adoption; Art. 8(1) and (3): notification to the trade repository and update of the
  list within five working days.
* Art. 10(1): withdrawal of registration on renunciation, no services for the preceding six
  months, false statements, or conditions no longer met.
* Art. 12(2): the fourteen entities, points (a) to (n), with direct and immediate access.
* Art. 13: information in the UCITS half-yearly and annual reports and the AIF annual report,
  Section A of the Annex (maturity buckets); Art. 14: prospectus and AIF disclosure, Section B
  of the Annex (twelve items).
* Art. 15(1) and (2): right of reuse only after written information on risks and consequences
  (at least on default of the receiving counterparty) and prior express consent; exercise only
  within the terms of the collateral arrangement and by transfer from the account of the
  providing counterparty, or, for a third-country counterparty with a third-country account, by
  other appropriate means.
* Art. 17(2): refusal to cooperate only for pending proceedings or a final judgment.
* Art. 19(6), (7): recognition of third-country trade repositories, 30 working days for
  completeness and 180 working days for the decision.
* Art. 21(2): deemed compliance with Art. 4 under an equivalence act.
* Art. 22(4)(e) to (g): maxima of at least three times the profits gained or losses avoided;
  EUR 5 000 000 for natural persons; for legal persons EUR 5 000 000 or 10 % of total annual
  turnover (Art. 4) and EUR 15 000 000 or 10 % of total annual turnover (Art. 15); Art. 22(5):
  an Art. 4 breach does not affect validity or enforceability and gives no compensation right;
  Art. 22(6): criminal sanctions in place before 13 January 2018.
* Art. 26(6): published decisions accessible for at least five years; Art. 27: appeal where no
  decision is taken within six months.
* Art. 32a: ESAP from 10 January 2030.
* Art. 33: entry into force on the twentieth day following publication (12 January 2016);
  application from 12 January 2016; Art. 4(1) 12, 15, 18 and 21 months after the entry into
  force of the delegated act under Art. 4(9) for credit institutions and investment firms, CCPs
  and CSDs, other financial counterparties, and non-financial counterparties; Art. 13 from
  13 January 2017; Art. 14 from 13 July 2017 for funds constituted before 12 January 2016;
  Art. 15 from 13 July 2016, including existing collateral arrangements.

## Assumptions

* The delegated act under Art. 4(9) was not read in this run: its date of entry into force is a
  parameter (`rtsInForce`). The tests use 11 April 2019 as an input, not as a checked figure.
* Third-country entities of Art. 3(3)(i) follow the phase-in of the category they would belong
  to in the Union.
* "Outstanding on" a date: concluded on or before it and not terminated on or before it.
  "Remaining maturity exceeds 180 days": the maturity date is more than 180 days after the
  application date.
* "Within 190 days" is computed with Regulation 1182/71 (the period ends on the next working day
  if its last day is a holiday or a weekend); "working day" in Arts. 4(1), 5 to 8 and 19 is any
  day other than a weekend or a listed holiday.
* Art. 4(3): `facingFC` means that the other side is a financial counterparty subject to Art. 4;
  where that financial counterparty is a UCITS or an AIF, it reports through its manager. The
  thresholds of Art. 3(3) of Directive 2013/34/EU are taken in the version applicable to the
  balance sheet dates (a dynamic reference), given as an `Accounting.Regime`. Amounts of
  `Accounting.Figures` are in euros, as in that module.
* Five years (Arts. 4(4) and 26(6)) are 60 calendar months.
* Art. 22(4)(g): "EUR 5 000 000 ... or up to 10 % of the total annual turnover" is read as the
  higher of the two, as in `EuLaw.Finance.MarketAbuse`; turnover percentages are rounded down.
  A profit that cannot be determined is given as 0.
* Annex, Section A: maturity buckets measured from the reporting date; "less than one day" is a
  maturity on that date; upper bounds of the other buckets are inclusive (7 days, one, three and
  twelve calendar months).
* Art. 27: the appeal against inaction is open once six calendar months have elapsed since
  submission without a decision.
-/

namespace EuLaw.Finance.SFTR

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays addWorkingDays_add le_addWorkingDays
  addWorkingDays_mono)

/-- Amounts are in euro cents (Art. 22(4)(f) and (g)). -/
def eur (n : Nat) : Nat := n * 100

/-! ## Dates (Arts. 32a and 33) -/

/-- Art. 33(1): publication in OJ L 337 of 23 December 2015. -/
def published : Date := ⟨2015, 12, 23⟩

/-- Art. 33(1): entry into force, 12 January 2016. -/
def inForce : Date := ⟨2016, 1, 12⟩

/-- Art. 33(1): twentieth day following publication. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by decide

/-- Art. 33(2), first subparagraph: general date of application, 12 January 2016. -/
def appliesFrom : Date := ⟨2016, 1, 12⟩

/-- Art. 33(2)(b): Art. 13 applies from 13 January 2017. -/
def art13From : Date := ⟨2017, 1, 13⟩

/-- Art. 33(2)(c): Art. 14 applies from 13 July 2017 to funds constituted before
    12 January 2016. -/
def art14ExistingFrom : Date := ⟨2017, 7, 13⟩

/-- Art. 33(2)(d): Art. 15 applies from 13 July 2016, including to existing collateral
    arrangements. -/
def art15From : Date := ⟨2016, 7, 13⟩

/-- Art. 32a(1), (4), (5): information made accessible on ESAP from 10 January 2030. -/
def esapFrom : Date := ⟨2030, 1, 10⟩

/-- Art. 33(2)(c): date from which Art. 14 applies to a fund, given whether it was constituted
    before 12 January 2016. -/
def art14AppliesFrom (constitutedBefore : Bool) : Date :=
  if constitutedBefore then art14ExistingFrom else appliesFrom

/-- Art. 33(2): the general date of application is the date of entry into force. -/
theorem appliesFrom_eq_inForce : appliesFrom = inForce := rfl

/-- Art. 33(2): Art. 15 applied before Art. 13, which applied before Art. 14 for existing funds. -/
theorem staggered_dates : appliesFrom < art15From ∧ art15From < art13From ∧
    art13From < art14ExistingFrom := by decide

/-- Art. 32a: information to be submitted to ESAP on date `d`. -/
def esapRequired (d : Date) : Bool := decide (esapFrom ≤ d)

/-! ## Counterparties and the phase-in of reporting (Arts. 3(2) to (4) and 33(2)(a)) -/

/-- Art. 3(3)(a) to (h): categories of financial counterparty. -/
inductive FCType where
  /-- Art. 3(3)(a): investment firm (Directive 2014/65/EU). -/
  | investmentFirm
  /-- Art. 3(3)(b): credit institution. -/
  | creditInstitution
  /-- Art. 3(3)(c): insurance or reinsurance undertaking. -/
  | insurance
  /-- Art. 3(3)(d): UCITS and, where relevant, its management company. -/
  | ucits
  /-- Art. 3(3)(e): AIF managed by an AIFM. -/
  | aif
  /-- Art. 3(3)(f): institution for occupational retirement provision. -/
  | iorp
  /-- Art. 3(3)(g): central counterparty. -/
  | ccp
  /-- Art. 3(3)(h): central securities depository. -/
  | csd
  deriving DecidableEq, Repr

/-- Art. 3(2) to (4): a counterparty. `thirdCountry` marks a third-country entity of
    Art. 3(3)(i), which would need authorisation as `t` if established in the Union. -/
inductive Counterparty where
  /-- Art. 3(3): financial counterparty. -/
  | financial (t : FCType) (thirdCountry : Bool)
  /-- Art. 3(4): non-financial counterparty. -/
  | nonFinancial
  deriving DecidableEq, Repr

/-- Art. 33(2)(a)(i) to (iv): months after the entry into force of the delegated act adopted
    under Art. 4(9) from which Art. 4(1) applies. -/
def phaseMonths : Counterparty → Nat
  | .financial .investmentFirm _ => 12
  | .financial .creditInstitution _ => 12
  | .financial .ccp _ => 15
  | .financial .csd _ => 15
  | .financial _ _ => 18
  | .nonFinancial => 21

/-- Art. 33(2)(a): date from which the reporting obligation of Art. 4(1) applies. -/
def reportingFrom (rtsInForce : Date) (c : Counterparty) : Date :=
  rtsInForce.addMonths (phaseMonths c)

/-- Art. 33(2)(a): every phase lies between 12 and 21 months. -/
theorem phaseMonths_bounds (c : Counterparty) : 12 ≤ phaseMonths c ∧ phaseMonths c ≤ 21 := by
  cases c with
  | financial t b => cases t <;> cases b <;> decide
  | nonFinancial => decide

/-- Art. 33(2)(a)(iv): non-financial counterparties come last. -/
theorem nonFinancial_last (c : Counterparty) : phaseMonths c ≤ phaseMonths .nonFinancial :=
  (phaseMonths_bounds c).2

/-- Art. 33(2)(a): a third-country entity of Art. 3(3)(i) has the phase of its Union
    counterpart. -/
theorem thirdCountry_same_phase (t : FCType) :
    phaseMonths (.financial t true) = phaseMonths (.financial t false) := by
  cases t <;> rfl

/-- Art. 33(2)(a): reporting never applies before the delegated act is in force. -/
theorem rtsInForce_le_reportingFrom {d : Date} (hd : d.Valid) (c : Counterparty) :
    d ≤ reportingFrom d c :=
  Date.toDays_le_addMonths hd _

/-! ## Scope and exemptions (Art. 2) -/

/-- Art. 2(1)(a): a counterparty to an SFT is covered if established in the Union (with all its
    branches), or if the SFT is concluded by its Union branch. -/
def sftScope (establishedInUnion viaUnionBranch : Bool) : Bool :=
  establishedInUnion || viaUnionBranch

/-- Art. 2(1)(d): a counterparty engaging in reuse is covered if established in the Union, if
    the reuse is effected by its Union branch, or if the collateral was provided by a Union
    counterparty or a Union branch. -/
def reuseScope (establishedInUnion viaUnionBranch collateralFromUnion : Bool) : Bool :=
  establishedInUnion || viaUnionBranch || collateralFromUnion

/-- Art. 2(1)(a) and (d): the reuse scope is wider than the SFT scope. -/
theorem sftScope_le_reuseScope (e b c : Bool) (h : sftScope e b = true) :
    reuseScope e b c = true := by
  cases e <;> cases b <;> cases c <;> simp_all [sftScope, reuseScope]

/-- Art. 2(1)(d)(ii), second indent: a third-country counterparty with no Union branch is caught
    for reuse of collateral provided from the Union, though not for its SFTs. -/
theorem reuse_reaches_further : reuseScope false false true = true ∧ sftScope false false = false :=
  ⟨rfl, rfl⟩

/-- Art. 2(2): public bodies exempt from Arts. 4 and 15. -/
inductive PublicBody where
  /-- Art. 2(2)(a): member of the ESCB. -/
  | escbMember
  /-- Art. 2(2)(a): other Member State body performing similar functions. -/
  | similarMemberStateBody
  /-- Art. 2(2)(a): Union public body managing or intervening in the management of public
      debt. -/
  | unionPublicDebtBody
  /-- Art. 2(2)(b): Bank for International Settlements. -/
  | bis
  /-- Art. 2(2)(c) (M1, Delegated Regulation 2019/463): United Kingdom central bank and public
      debt bodies. -/
  | ukCentralBankOrDebtBody
  deriving DecidableEq, Repr

/-- Art. 2(1), (2), (3): Art. 4 applies to a counterparty in scope, unless it is an exempt body
    (`self`) or the other counterparty is a member of the ESCB. -/
def art4Applies (inScope : Bool) (self : Option PublicBody) (otherIsEscb : Bool) : Bool :=
  inScope && self.isNone && !otherIsEscb

/-- Art. 2(1), (2): Art. 15 applies to a counterparty in scope, unless it is an exempt body. -/
def art15Applies (inScope : Bool) (self : Option PublicBody) : Bool :=
  inScope && self.isNone

/-- Art. 2(3): a private counterparty facing an ESCB member does not report. -/
theorem escb_transaction_not_reported (s : Bool) (self : Option PublicBody) :
    art4Applies s self true = false := by
  cases s <;> simp [art4Applies]

/-- Art. 2(3) covers only ESCB members: a bank facing the BIS still reports, although the BIS
    itself is exempt under Art. 2(2)(b). -/
theorem bis_counterparty_still_reported :
    art4Applies true none false = true ∧ art4Applies true (some .bis) false = false :=
  ⟨rfl, rfl⟩

/-- Art. 2(2): exempt bodies are outside both Arts. 4 and 15. -/
theorem exempt_body (s o : Bool) (b : PublicBody) :
    art4Applies s (some b) o = false ∧ art15Applies s (some b) = false := by
  cases s <;> simp [art4Applies, art15Applies]

/-! ## Securities financing transactions and reuse (Art. 3(7) to (12), (18)) -/

/-- Art. 3(7) to (10), (18): kinds of transaction. -/
inductive Transaction where
  /-- Art. 3(9): repurchase transaction. -/
  | repo
  /-- Art. 3(7): securities lending or borrowing. -/
  | securitiesLending
  /-- Art. 3(7): commodities lending or borrowing. -/
  | commoditiesLending
  /-- Art. 3(8): buy-sell back or sell-buy back. -/
  | buySellBack
  /-- Art. 3(10): margin lending. -/
  | marginLending
  /-- Art. 3(10): other loans secured by securities, excluded from margin lending. -/
  | otherSecuredLoan
  /-- Art. 3(18): total return swap. -/
  | totalReturnSwap
  /-- Any other derivative. -/
  | otherDerivative
  deriving DecidableEq, Repr

/-- Art. 3(11): the four kinds of SFT. -/
def Transaction.isSFT : Transaction → Bool
  | .repo | .securitiesLending | .commoditiesLending | .buySellBack | .marginLending => true
  | _ => false

/-- Arts. 13(1) and 14(1): the fund disclosures cover SFTs and total return swaps. -/
def Transaction.fundDisclosure (t : Transaction) : Bool := t.isSFT || t == .totalReturnSwap

/-- Art. 3(11), Art. 4(1): a total return swap is not an SFT and is not reported under Art. 4
    (it is a derivative reported under EMIR), but it is disclosed to fund investors. -/
theorem trs_not_sft : Transaction.totalReturnSwap.isSFT = false ∧
    Transaction.totalReturnSwap.fundDisclosure = true := ⟨rfl, rfl⟩

/-- Art. 3(12): uses of collateral received under a collateral arrangement. -/
inductive Use where
  /-- Transfer of title, in its own name. -/
  | transferOfTitle
  /-- Exercise of a right of use under Art. 5 of Directive 2002/47/EC. -/
  | rightOfUse
  /-- Liquidation on default of the providing counterparty. -/
  | liquidationOnDefault
  deriving DecidableEq, Repr

/-- Art. 3(12): liquidation on default of the provider is not reuse. -/
def Use.isReuse : Use → Bool
  | .liquidationOnDefault => false
  | _ => true

/-! ## Reporting obligation (Art. 4) -/

/-- Art. 4(1): an SFT, with its maturity (`none` for an open maturity) and its termination
    (`none` while it runs). -/
structure SFT where
  /-- Date of conclusion. -/
  concluded : Date
  /-- Maturity date; `none` for an open maturity. -/
  maturity : Option Date
  /-- Date of termination, if terminated. -/
  terminated : Option Date
  deriving DecidableEq, Repr

/-- Art. 4(1)(a): the SFT is outstanding on `d` (concluded by then and not yet terminated). -/
def SFT.outstandingOn (s : SFT) (d : Date) : Bool :=
  decide (s.concluded ≤ d) &&
    (match s.terminated with
     | none => true
     | some t => decide (d < t))

/-- Art. 4(1), second subparagraph: the SFT must be reported, given the date of application
    `app` of Art. 33(2)(a) for the counterparty. -/
def SFT.reportable (s : SFT) (app : Date) : Bool :=
  if app ≤ s.concluded then true
  else
    s.outstandingOn app &&
      (match s.maturity with
       | some m => decide (app.toDays + 180 < m.toDays)
       | none => s.outstandingOn (app.addDays 180))

/-- Art. 4(1)(b): every SFT concluded on or after the date of application is reported. -/
theorem reportable_new (s : SFT) (app : Date) (h : app ≤ s.concluded) :
    s.reportable app = true := by
  simp [SFT.reportable, h]

/-- Art. 4(1)(a): an SFT terminated before the date of application is never reported. -/
theorem not_reportable_terminated (s : SFT) (app t : Date) (hc : s.concluded < app)
    (ht : s.terminated = some t) (htl : t ≤ app) : s.reportable app = false := by
  have h1 : ¬ app ≤ s.concluded := by
    show ¬ app.toDays ≤ s.concluded.toDays
    have : s.concluded.toDays < app.toDays := hc
    omega
  have h2 : ¬ app < t := by
    show ¬ app.toDays < t.toDays
    have : t.toDays ≤ app.toDays := htl
    omega
  simp [SFT.reportable, SFT.outstandingOn, h1, ht, h2]

/-- Art. 4(1): deadline for reporting a conclusion, modification or termination on `event`:
    the working day following it (day number). The rule is the one of Art. 9(1) of EMIR. -/
def reportingDeadline (hol : List Date) (event : Date) : Nat :=
  EMIR.reportingDeadline hol event

/-- Art. 4(1): the deadline falls after the event, on a working day. -/
theorem reportingDeadline_spec (hol : List Date) (e : Date) :
    e.toDays < reportingDeadline hol e ∧ isWorkingDay hol (reportingDeadline hol e) = true :=
  EMIR.reportingDeadline_spec hol e

/-- Art. 4(1): a report submitted on day `submitted` is in time. -/
def timely (hol : List Date) (event : Date) (submitted : Nat) : Bool :=
  decide (submitted ≤ reportingDeadline hol event)

/-- Art. 4(1), third subparagraph: SFTs concluded before the date of application are reported
    within 190 days of it (day number, Regulation 1182/71). -/
def backloadingDeadline (hol : List Date) (app : Date) : Nat :=
  periodEnd hol app (.days 190)

/-- Art. 4(1), third subparagraph: the backloading deadline is at least 190 days after the date
    of application, and on a working day. -/
theorem backloadingDeadline_spec (hol : List Date) (app : Date) :
    app.toDays + 190 ≤ backloadingDeadline hol app ∧
      isWorkingDay hol (backloadingDeadline hol app) = true :=
  ⟨days_le_periodEnd hol app 190, periodEnd_isWorking hol app _⟩

/-- Art. 4(1), second subparagraph (a)(i): the outstanding SFTs reported must still run after
    the 180-day mark, so the backloading window ends after it. -/
theorem backloading_after_threshold (hol : List Date) (app : Date) :
    app.toDays + 180 < backloadingDeadline hol app := by
  have := (backloadingDeadline_spec hol app).1
  omega

/-- Art. 4(5): recipient of the report. -/
inductive Recipient where
  /-- Art. 4(1): a trade repository registered under Art. 5 or recognised under Art. 19. -/
  | tradeRepository
  /-- Art. 4(5): ESMA, where no trade repository is available. -/
  | esma
  deriving DecidableEq, Repr

/-- Art. 4(1) and (5): where to report. -/
def recipient (trAvailable : Bool) : Recipient :=
  if trAvailable then .tradeRepository else .esma

/-- Art. 4(2) and (3): the entity responsible for reporting a counterparty's side. -/
inductive Reporter where
  /-- Art. 4(1): the counterparty itself. -/
  | itself
  /-- Art. 4(3), first subparagraph: the financial counterparty, on behalf of both. -/
  | financialCounterparty
  /-- Art. 4(3), second subparagraph: the UCITS management company. -/
  | managementCompany
  /-- Art. 4(3), third subparagraph: the AIFM. -/
  | aifm
  deriving DecidableEq, Repr

/-- Art. 4(3): the side whose reporting is allocated. -/
inductive Side where
  /-- A financial counterparty other than a fund. -/
  | fc
  /-- A UCITS; `managed` if it is managed by a management company. -/
  | ucits (managed : Bool)
  /-- An AIF. -/
  | aif
  /-- A non-financial counterparty with its figures on its balance sheet date (in euros). -/
  | nfc (f : EuLaw.Company.Accounting.Figures)
  deriving DecidableEq, Repr

/-- Art. 4(3), first subparagraph: the non-financial counterparty does not exceed the limits of
    at least two of the three criteria of Art. 3(3) of Directive 2013/34/EU. -/
def smallNFC (r : EuLaw.Company.Accounting.Regime) (f : EuLaw.Company.Accounting.Figures) : Bool :=
  EuLaw.Company.Accounting.withinLimits (EuLaw.Company.Accounting.mediumLimits r) f

/-- Art. 4(3): responsible reporter for `side`, where `facingFC` says whether the other side is a
    financial counterparty. There is no opt-out for the small non-financial counterparty. -/
def responsibleReporter (r : EuLaw.Company.Accounting.Regime) (side : Side) (facingFC : Bool) :
    Reporter :=
  match side with
  | .ucits true => .managementCompany
  | .aif => .aifm
  | .nfc f => if facingFC && smallNFC r f then .financialCounterparty else .itself
  | _ => .itself

/-- Art. 4(3), first subparagraph: a small non-financial counterparty facing a financial
    counterparty never reports itself. -/
theorem small_nfc_relieved (r : EuLaw.Company.Accounting.Regime)
    (f : EuLaw.Company.Accounting.Figures) (h : smallNFC r f = true) :
    responsibleReporter r (.nfc f) true = .financialCounterparty := by
  simp [responsibleReporter, h]

/-- Art. 4(1) and (3): a non-financial counterparty facing another non-financial counterparty
    reports itself, whatever its size. -/
theorem nfc_pair_reports_itself (r : EuLaw.Company.Accounting.Regime)
    (f : EuLaw.Company.Accounting.Figures) :
    responsibleReporter r (.nfc f) false = .itself := by
  simp [responsibleReporter]

/-- Art. 4(3) compared with Art. 9(1a) of EMIR: under EMIR a small non-financial counterparty may
    elect to report itself; under SFTR the financial counterparty remains responsible. -/
theorem no_opt_out_unlike_emir :
    EMIR.reporterFor .nfcBelow true false true false = .itself ∧
    responsibleReporter .delegated2023 (.nfc ⟨1000000, 2000000, 20⟩) true =
      .financialCounterparty := by
  decide

/-- Art. 4(4): records kept until at least this date after termination (five years). -/
def recordsUntil (termination : Date) : Date := EMIR.recordsUntil termination

/-- Art. 4(4): the retention period ends after termination. -/
theorem termination_le_recordsUntil {t : Date} (ht : t.Valid) : t ≤ recordsUntil t :=
  Date.toDays_le_addMonths ht 60

/-- Art. 4(7): a disclosure restriction is infringed only by a disclosure made otherwise than by
    reporting under Art. 4 (to a trade repository or to ESMA). -/
def disclosureInfringes (restricted reportedUnderArt4 : Bool) : Bool :=
  restricted && !reportedUnderArt4

/-- Art. 4(7), (8): a report under Art. 4 never infringes a disclosure restriction. -/
theorem report_never_infringes (restricted : Bool) : disclosureInfringes restricted true = false := by
  cases restricted <;> rfl

/-- Art. 21(2): under an equivalence act, Art. 4 is deemed fulfilled where at least one
    counterparty is established in the third country and the parties complied with its rules. -/
def deemedCompliant (equivalenceAct oneEstablishedThere compliedThere : Bool) : Bool :=
  equivalenceAct && oneEstablishedThere && compliedThere

/-! ## Trade repositories (Arts. 5 to 8, 10, 12, 19) -/

/-- Art. 5(6): completeness assessed within 20 working days of receipt (day number). -/
def completenessDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 20

/-- Art. 7(1): decision within 40 working days of the notification of completeness. -/
def decisionDeadline (hol : List Date) (notified : Date) : Nat :=
  addWorkingDays hol notified.toDays 40

/-- Art. 7(2): the decision takes effect on the fifth working day following its adoption. -/
def decisionEffective (hol : List Date) (adopted : Date) : Nat :=
  addWorkingDays hol adopted.toDays 5

/-- Art. 8(1) and (3): notification to the trade repository and update of ESMA's list within five
    working days of the decision. -/
def notificationDeadline (hol : List Date) (adopted : Date) : Nat :=
  addWorkingDays hol adopted.toDays 5

/-- Arts. 5(6) and 7(1): if ESMA takes the full time for both steps, the decision is due 60
    working days after receipt. -/
theorem registration_total (hol : List Date) (received : Date) :
    addWorkingDays hol (completenessDeadline hol received) 40 =
      addWorkingDays hol received.toDays 60 :=
  (addWorkingDays_add hol received.toDays 20 40).symm

/-- Art. 7(2): a decision takes effect after its adoption. -/
theorem decision_effective_after (hol : List Date) (a : Date) :
    a.toDays < decisionEffective hol a := by
  have := le_addWorkingDays hol a.toDays 5
  unfold decisionEffective; omega

/-- Art. 19(6): completeness of an application for recognition within 30 working days. -/
def recognitionCompletenessDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 30

/-- Art. 19(7): decision on recognition within 180 working days of a complete application. -/
def recognitionDecisionDeadline (hol : List Date) (complete : Date) : Nat :=
  addWorkingDays hol complete.toDays 180

/-- Arts. 7(1) and 19(7): recognition of a third-country repository may take longer than
    registration of a Union repository from the same date. -/
theorem recognition_slower (hol : List Date) (d : Date) :
    decisionDeadline hol d ≤ recognitionDecisionDeadline hol d :=
  addWorkingDays_mono hol _ (by decide)

/-- Art. 10(1): grounds on which ESMA must withdraw registration. -/
def mustWithdraw (renounced : Bool) (monthsWithoutServices : Nat)
    (falseStatements noLongerMeetsConditions : Bool) : Bool :=
  renounced || decide (6 ≤ monthsWithoutServices) || falseStatements || noLongerMeetsConditions

/-- Art. 12(2)(a) to (n): entities with direct and immediate access to SFT details. -/
inductive Authority where
  /-- Art. 12(2)(a). -/
  | esma
  /-- Art. 12(2)(b). -/
  | eba
  /-- Art. 12(2)(c). -/
  | eiopa
  /-- Art. 12(2)(d). -/
  | esrb
  /-- Art. 12(2)(e): authority supervising the trading venue. -/
  | venueAuthority
  /-- Art. 12(2)(f): relevant ESCB members, including the ECB in the SSM. -/
  | escb
  /-- Art. 12(2)(g): third-country authorities under an Art. 19(1) act. -/
  | thirdCountry
  /-- Art. 12(2)(h): takeover bid supervisors (Directive 2004/25/EC). -/
  | takeoverSupervisor
  /-- Art. 12(2)(i): relevant Union securities and market authorities. -/
  | marketAuthority
  /-- Art. 12(2)(j): ACER. -/
  | acer
  /-- Art. 12(2)(k): resolution authorities under Directive 2014/59/EU. -/
  | brrdResolution
  /-- Art. 12(2)(l): the Single Resolution Board. -/
  | srb
  /-- Art. 12(2)(m): competent authorities of Art. 16(1). -/
  | competentAuthority
  /-- Art. 12(2)(n) (M2): CCP resolution authorities under Regulation (EU) 2021/23. -/
  | ccpResolution
  deriving DecidableEq, Repr

/-- Art. 12(2): the full list. -/
def Authority.all : List Authority :=
  [.esma, .eba, .eiopa, .esrb, .venueAuthority, .escb, .thirdCountry, .takeoverSupervisor,
   .marketAuthority, .acer, .brrdResolution, .srb, .competentAuthority, .ccpResolution]

/-- Art. 12(2): every entity is listed, and there are fourteen. -/
theorem Authority.all_complete (a : Authority) : a ∈ Authority.all ∧ Authority.all.length = 14 := by
  cases a <;> decide

/-! ## Transparency towards investors (Arts. 13 and 14, Annex) -/

/-- Arts. 13(1) and 14(1): the fund managers concerned. -/
inductive Manager where
  /-- UCITS management company. -/
  | ucitsManagementCompany
  /-- UCITS investment company. -/
  | ucitsInvestmentCompany
  /-- AIFM. -/
  | aifm
  deriving DecidableEq, Repr

/-- Art. 13(1): periodic reports. -/
inductive Report where
  /-- Half-yearly report (Art. 68 of Directive 2009/65/EC). -/
  | halfYearly
  /-- Annual report (Art. 68 of Directive 2009/65/EC, Art. 22 of Directive 2011/61/EU). -/
  | annual
  deriving DecidableEq, Repr

/-- Art. 13(1)(a), (b): reports carrying Section A information. -/
def reports : Manager → List Report
  | .aifm => [.annual]
  | _ => [.halfYearly, .annual]

/-- Art. 13(1) and Art. 33(2)(b): the report `r` published on `d` must contain the Section A
    information on the use of SFTs and total return swaps. -/
def art13Disclosure (m : Manager) (r : Report) (d : Date) (usesSFTorTRS : Bool) : Bool :=
  usesSFTorTRS && decide (art13From ≤ d) && (reports m).contains r

/-- Art. 13(1)(b): an AIF half-yearly report is not required to carry Section A. -/
theorem aifm_annual_only (d : Date) (u : Bool) :
    art13Disclosure .aifm .halfYearly d u = false := by
  simp [art13Disclosure, reports]

/-- Annex, Section A: maturity buckets for collateral and for SFTs and total return swaps. -/
inductive MaturityBucket where
  /-- Less than one day. -/
  | lessThanOneDay
  /-- One day to one week. -/
  | oneDayToOneWeek
  /-- One week to one month. -/
  | oneWeekToOneMonth
  /-- One to three months. -/
  | oneToThreeMonths
  /-- Three months to one year. -/
  | threeMonthsToOneYear
  /-- Above one year. -/
  | aboveOneYear
  /-- Open maturity or open transactions. -/
  | openMaturity
  deriving DecidableEq, Repr

/-- Annex, Section A: order of the buckets. -/
def MaturityBucket.rank : MaturityBucket → Nat
  | .lessThanOneDay => 0
  | .oneDayToOneWeek => 1
  | .oneWeekToOneMonth => 2
  | .oneToThreeMonths => 3
  | .threeMonthsToOneYear => 4
  | .aboveOneYear => 5
  | .openMaturity => 6

/-- Helper for the Annex, Section A: number of thresholds strictly below `x`. -/
def countBelow : List Nat → Nat → Nat
  | [], _ => 0
  | t :: ts, x => (if t < x then 1 else 0) + countBelow ts x

/-- Helper for the Annex, Section A: `countBelow` is monotone. -/
theorem countBelow_mono : ∀ (ths : List Nat) {x y : Nat}, x ≤ y → countBelow ths x ≤ countBelow ths y
  | [], _, _, _ => Nat.le_refl _
  | _ :: ts, _, _, h => by
    have ih := countBelow_mono ts h
    simp only [countBelow]
    split <;> split <;> omega

/-- Annex, Section A: upper bounds of the fixed-maturity buckets from the reporting date `ref`. -/
def bucketThresholds (ref : Date) : List Nat :=
  [ref.toDays, ref.toDays + 7, (ref.addMonths 1).toDays, (ref.addMonths 3).toDays,
   (ref.addMonths 12).toDays]

/-- Helper for the Annex, Section A: bucket of a given rank. -/
def bucketOfRank : Nat → MaturityBucket
  | 0 => .lessThanOneDay
  | 1 => .oneDayToOneWeek
  | 2 => .oneWeekToOneMonth
  | 3 => .oneToThreeMonths
  | 4 => .threeMonthsToOneYear
  | _ => .aboveOneYear

/-- Helper for the Annex, Section A: the rank of `bucketOfRank n` is `min n 5`. -/
theorem rank_bucketOfRank (n : Nat) : (bucketOfRank n).rank = min n 5 := by
  match n with
  | 0 => rfl
  | 1 => rfl
  | 2 => rfl
  | 3 => rfl
  | 4 => rfl
  | k + 5 =>
    show MaturityBucket.rank .aboveOneYear = min (k + 5) 5
    simp only [MaturityBucket.rank]
    omega

/-- Annex, Section A: maturity bucket of a maturity date (`none` for open maturity) seen from the
    reporting date `ref`. -/
def maturityBucket (ref : Date) : Option Date → MaturityBucket
  | none => .openMaturity
  | some m => bucketOfRank (countBelow (bucketThresholds ref) m.toDays)

/-- Annex, Section A: a later maturity never falls in an earlier bucket. -/
theorem maturityBucket_mono (ref : Date) {m₁ m₂ : Date} (h : m₁ ≤ m₂) :
    (maturityBucket ref (some m₁)).rank ≤ (maturityBucket ref (some m₂)).rank := by
  simp only [maturityBucket, rank_bucketOfRank]
  have := countBelow_mono (bucketThresholds ref) (show m₁.toDays ≤ m₂.toDays from h)
  omega

/-- Annex, Section A: a fixed maturity is never classed as open. -/
theorem fixed_not_open (ref m : Date) : maturityBucket ref (some m) ≠ .openMaturity := by
  intro h
  simp only [maturityBucket] at h
  have := rank_bucketOfRank (countBelow (bucketThresholds ref) m.toDays)
  rw [h] at this
  simp only [MaturityBucket.rank] at this
  omega

/-- Annex, Section B: items of the UCITS prospectus and AIF disclosure. -/
inductive SectionB where
  /-- General description and rationale. -/
  | description
  /-- Overall data for each type. -/
  | overallData
  /-- Types of assets. -/
  | assetTypes
  /-- Maximum proportion of AUM. -/
  | maxProportion
  /-- Expected proportion of AUM. -/
  | expectedProportion
  /-- Counterparty selection criteria. -/
  | counterpartyCriteria
  /-- Acceptable collateral. -/
  | acceptableCollateral
  /-- Collateral valuation. -/
  | collateralValuation
  /-- Risk management. -/
  | riskManagement
  /-- Safekeeping. -/
  | safekeeping
  /-- Restrictions on reuse of collateral. -/
  | reuseRestrictions
  /-- Policy on sharing of return. -/
  | returnSharing
  deriving DecidableEq, Repr

/-- Annex, Section B: all twelve items. -/
def SectionB.all : List SectionB :=
  [.description, .overallData, .assetTypes, .maxProportion, .expectedProportion,
   .counterpartyCriteria, .acceptableCollateral, .collateralValuation, .riskManagement,
   .safekeeping, .reuseRestrictions, .returnSharing]

/-- Art. 14(1), (2) and Art. 33(2)(c): the pre-contractual document published on `d` of a fund
    authorised to use SFTs or total return swaps complies: it states that they are used and
    contains every Section B item. Before Art. 14 applies to the fund, it complies trivially. -/
def art14Compliant (constitutedBefore : Bool) (d : Date) (authorisedToUse statesUse : Bool)
    (items : List SectionB) : Bool :=
  !decide (art14AppliesFrom constitutedBefore ≤ d) || !authorisedToUse ||
    (statesUse && SectionB.all.all items.contains)

/-- Art. 14(2): omitting any Section B item breaches Art. 14 once it applies. -/
theorem art14_missing_item (c : Bool) (d : Date) (h : art14AppliesFrom c ≤ d) (s : Bool)
    (i : SectionB) (items : List SectionB) (hi : i ∉ items) :
    art14Compliant c d true s items = false := by
  have hall : SectionB.all.all items.contains = false := by
    rw [List.all_eq_false]
    exact ⟨i, by cases i <;> decide, by simpa using hi⟩
  simp [art14Compliant, h, hall]

/-! ## Reuse (Art. 15) -/

/-- Art. 15(1)(b): the collateral arrangement. -/
inductive Arrangement where
  /-- Security collateral arrangement providing a right of use (Art. 5 of Directive
      2002/47/EC). -/
  | securityWithRightOfUse
  /-- Title transfer collateral arrangement. -/
  | titleTransfer
  deriving DecidableEq, Repr

/-- Art. 15: facts on the reuse of collateral received. -/
structure ReuseFacts where
  /-- Art. 15(1)(b): the arrangement. -/
  arrangement : Arrangement
  /-- Art. 15(1)(a): provider informed in writing of the risks and consequences of granting a
      right of use or of concluding a title transfer arrangement. -/
  informedInWriting : Bool
  /-- Art. 15(1), second subparagraph: the information covers at least default of the
      receiving counterparty. -/
  informedOfDefault : Bool
  /-- Art. 15(1)(b): prior express consent, evidenced by signature in writing or in a legally
      equivalent manner (security arrangement), or express agreement (title transfer). -/
  expressConsent : Bool
  /-- Art. 15(2)(a): reuse within the terms of the arrangement. -/
  withinTerms : Bool
  /-- Art. 15(2)(b): transfer from the account of the providing counterparty. -/
  transferredFromAccount : Bool
  /-- Art. 15(2), second subparagraph: a counterparty is established in a third country and the
      provider's account is maintained in and subject to the law of a third country. -/
  thirdCountryAccount : Bool
  /-- Art. 15(2), second subparagraph: other appropriate evidence of the reuse. -/
  otherEvidence : Bool
  deriving DecidableEq, Repr

/-- Art. 15(1): the right of reuse exists. -/
def ReuseFacts.rightOfReuse (f : ReuseFacts) : Bool :=
  f.informedInWriting && f.informedOfDefault && f.expressConsent

/-- Art. 15(2)(b) and second subparagraph: the reuse is evidenced as required. -/
def ReuseFacts.evidenced (f : ReuseFacts) : Bool :=
  f.transferredFromAccount || (f.thirdCountryAccount && f.otherEvidence)

/-- Art. 15(1), (2) and Art. 33(2)(d): the exercise of reuse on `d` meets the minimum conditions
    of Art. 15 (stricter sectoral or national law is preserved, Art. 15(3)). Before 13 July 2016
    Art. 15 did not apply. -/
def reuseLawful (d : Date) (f : ReuseFacts) : Bool :=
  !decide (art15From ≤ d) || (f.rightOfReuse && f.withinTerms && f.evidenced)

/-- Art. 15(1): lawful reuse from 13 July 2016 requires written information and prior express
    consent. -/
theorem reuse_requires_consent (d : Date) (h : art15From ≤ d) (f : ReuseFacts)
    (hl : reuseLawful d f = true) : f.informedInWriting = true ∧ f.expressConsent = true := by
  simp only [reuseLawful, ReuseFacts.rightOfReuse, h, decide_true, Bool.not_true,
    Bool.false_or, Bool.and_eq_true] at hl
  exact ⟨hl.1.1.1.1, hl.1.1.2⟩

/-- Art. 15(2), second subparagraph: other evidence replaces the account transfer only in the
    third-country case. -/
theorem other_evidence_only_third_country (f : ReuseFacts) (h1 : f.transferredFromAccount = false)
    (h2 : f.thirdCountryAccount = false) : f.evidenced = false := by
  simp [ReuseFacts.evidenced, h1, h2]

/-! ## Sanctions and review (Arts. 17, 22, 26, 27) -/

/-- Art. 17(2): grounds to refuse cooperation. -/
def mayRefuseCooperation (proceedingsInitiated finalJudgment : Bool) : Bool :=
  proceedingsInitiated || finalJudgment

/-- Art. 22(1): infringements for which administrative sanctions are required. -/
inductive Infringement where
  /-- Art. 4 (reporting and records). -/
  | art4
  /-- Art. 15 (reuse). -/
  | art15
  deriving DecidableEq, Repr

/-- Art. 22(4)(f), (g): the person sanctioned. -/
inductive Person where
  /-- Natural person. -/
  | natural
  /-- Legal person; for group members, turnover is the consolidated turnover of the ultimate
      parent (Art. 22(4), second subparagraph). -/
  | legal
  deriving DecidableEq, Repr

/-- Art. 22(4)(a) to (d): non-pecuniary measures. -/
inductive Measure where
  /-- Art. 22(4)(a): cease and desist order. -/
  | ceaseAndDesist
  /-- Art. 22(4)(b): public statement (Art. 26). -/
  | publicStatement
  /-- Art. 22(4)(c): withdrawal or suspension of authorisation. -/
  | withdrawal
  /-- Art. 22(4)(d): temporary management ban. -/
  | managementBan
  deriving DecidableEq, Repr

/-- Helper for Art. 22(4)(g): `bps` basis points of the turnover, rounded down. -/
def pctOf (bps turnover : Nat) : Nat := turnover * bps / 10000

/-- Art. 22(4)(f), (g): the fixed or turnover-based minimum of the maximum fine (cents). -/
def baseMaximum (p : Person) (i : Infringement) (turnover : Nat) : Nat :=
  match p, i with
  | .natural, _ => eur 5000000
  | .legal, .art4 => max (eur 5000000) (pctOf 1000 turnover)
  | .legal, .art15 => max (eur 15000000) (pctOf 1000 turnover)

/-- Art. 22(4)(e) to (g): the lowest maximum fine a Member State may provide (cents); `profit`
    is the profit gained or loss avoided, 0 if it cannot be determined. -/
def minimumMaximum (p : Person) (i : Infringement) (turnover profit : Nat) : Nat :=
  max (baseMaximum p i turnover) (3 * profit)

/-- Art. 22(4)(e): the profit-based maximum applies even above points (f) and (g). -/
theorem three_times_profit (p : Person) (i : Infringement) (t g : Nat) :
    3 * g ≤ minimumMaximum p i t g := Nat.le_max_right _ _

/-- Art. 22(4)(g): Art. 15 breaches carry a higher floor than Art. 4 breaches. -/
theorem art15_ge_art4 (p : Person) (t g : Nat) :
    minimumMaximum p .art4 t g ≤ minimumMaximum p .art15 t g := by
  cases p <;> simp only [minimumMaximum, baseMaximum, eur] <;> omega

/-- Art. 22(4)(f), (g): never below EUR 5 000 000. -/
theorem at_least_five_million (p : Person) (i : Infringement) (t g : Nat) :
    eur 5000000 ≤ minimumMaximum p i t g := by
  cases p <;> cases i <;> simp only [minimumMaximum, baseMaximum, eur] <;> omega

/-- Art. 22(4)(g): the maximum grows with turnover. -/
theorem minimumMaximum_mono_turnover (p : Person) (i : Infringement) {t₁ t₂ : Nat} (h : t₁ ≤ t₂)
    (g : Nat) : minimumMaximum p i t₁ g ≤ minimumMaximum p i t₂ g := by
  have hp : pctOf 1000 t₁ ≤ pctOf 1000 t₂ :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  cases p <;> cases i <;> simp only [minimumMaximum, baseMaximum] <;> omega

/-- Art. 22(5): an Art. 4 infringement does not affect the validity or enforceability of the SFT;
    the SFT is enforceable as it would otherwise be. -/
def sftEnforceable (validOtherwise _art4Infringed : Bool) : Bool := validOtherwise

/-- Art. 22(5): an Art. 4 infringement gives no compensation right. -/
def compensationRight (_art4Infringed : Bool) : Bool := false

/-- Art. 22(6): cut-off for criminal sanctions replacing administrative ones. -/
def criminalCutoff : Date := ⟨2018, 1, 13⟩

/-- Art. 22(6): the Member State may dispense with administrative sanctions if the infringements
    were subject to criminal sanctions before 13 January 2018. -/
def mayRelyOnCriminalLaw (criminalSince : Option Date) : Bool :=
  match criminalSince with
  | none => false
  | some d => decide (d < criminalCutoff)

/-- Art. 26(6): a published decision stays accessible until at least this date. -/
def publishedUntil (published : Date) : Date := published.addMonths 60

/-- Art. 27: appeal against the absence of a decision on a complete application, open once six
    months have elapsed since submission. -/
def appealForInaction (submitted today : Date) (decided : Bool) : Bool :=
  !decided && decide (submitted.addMonths 6 < today)

end EuLaw.Finance.SFTR
