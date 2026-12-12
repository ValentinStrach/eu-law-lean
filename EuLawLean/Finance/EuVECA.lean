import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.UCITS
import EuLawLean.Finance.AIFMD

/-!
# European venture capital funds, Regulation (EU) No 345/2013 (EuVECA, partial)

Regulation (EU) No 345/2013 of the European Parliament and of the Council of 17 April 2013 on
European venture capital funds, OJ L 115, 25.4.2013, p. 1,
ELI http://data.europa.eu/eli/reg/2013/345/oj.

## Version used

Consolidated version 02013R0345-20240109 (CELLAR), which incorporates:
* M1 Regulation (EU) 2017/1991 (OJ L 293, 10.11.2017, p. 1): scope opened to managers authorised
  under Directive 2011/61/EU (Arts. 2(2), 14a), qualifying portfolio undertakings up to 499
  persons or SMEs listed on an SME growth market (Art. 3(d)(i)), the own funds rules of Art. 10,
  the registration conditions of Art. 14(2) and the measures of Art. 21;
* M2 Regulation (EU) 2019/1156 (OJ L 188, 12.7.2019, p. 55): pre-marketing (Arts. 3(o), 4a) and
  the notification rules of Art. 16(1);
* M3 Regulation (EU) 2023/2869 (OJ L, 20.12.2023): Art. 17a, accessibility on the European single
  access point from 10 January 2028.

CELLAR records no amending act later than the consolidated version. The text as consolidated on
9 January 2024 is therefore the text applicable on 11 December 2026. The text before Regulation
(EU) 2017/1991 is not modelled. Pending proposals were not checked against their text; none is
modelled. No judgment of the Court of Justice is linked to the act by CELLAR, and none is cited.

## Checked figures and rules

* Art. 2(1): managers established in the Union, subject to registration under Art. 3(3)(a) of
  Directive 2011/61/EU, managing qualifying venture capital funds, whose assets under management
  do not exceed the threshold of Art. 3(2)(b) of that Directive (EUR 500 000 000, reused from
  `AIFMD.unleveragedThreshold`). Art. 2(2): AIFMD-authorised managers are bound only by Arts. 3
  to 6, 12, 13(1)(c) and (i), 14a to 19, 20(3) second subparagraph, 21 and 21a. Art. 2(3): a
  registered external manager may also manage UCITS, subject to authorisation.
* Art. 3(b): at least 70 % of aggregate capital contributions and uncalled committed capital is
  intended for qualifying investments; at most 30 % for other assets; both on amounts investible
  after relevant costs and cash; fund established in a Member State.
* Art. 3(d): qualifying portfolio undertaking, at the time of the first investment, either not
  admitted to trading on a regulated market or MTF and employing up to 499 persons, or an SME
  listed on an SME growth market; not a collective investment undertaking; not a credit
  institution, investment firm, insurance undertaking, financial or mixed-activity holding
  company; established in a Member State or in a third country not listed by the FATF and with
  tax information agreements.
* Art. 3(e): qualifying investments; loans only to an undertaking already held, at most 30 % of
  aggregate capital contributions and uncalled committed capital; units of other qualifying
  funds which have not invested more than 10 % in qualifying funds. Art. 3, last subparagraph:
  an internal manager may not be the external manager of other undertakings.
* Art. 4: the designation 'EuVECA' for managers complying with Chapter II.
* Art. 4a: pre-marketing excluded for information sufficient to commit, subscription forms or
  final documents of a fund not yet established; drafts carry the two statements; subscription
  by professional investors within 18 months is marketing; informal letter within two weeks;
  third parties limited to authorised firms and tied agents.
* Art. 5(1): at most 30 % in non-qualifying assets, after relevant costs, cash excluded.
  Art. 5(2): exposure not beyond committed capital. Art. 5(3): borrowing, debt and guarantees
  only if covered by uncalled commitments.
* Art. 6(1): professional clients (Section I of Annex II to Directive 2004/39/EC), clients who
  may on request be treated as professional (Section II), or investors committing at least
  EUR 100 000 who state in writing, in a separate document, their awareness of the risks.
  Art. 6(2): executives, directors and employees investing in the funds they manage.
* Art. 10: initial capital EUR 50 000; own funds at least one eighth of fixed overheads;
  additional 0,02 % of the value above EUR 250 000 000 (no cap); up to 50 % of the additional
  amount may be replaced by a guarantee.
* Art. 12(1): annual report within six months of the end of the financial year.
* Art. 13(1): the ten items of information, points (a) to (j); Art. 2(2) keeps only (c) and (i)
  for authorised managers.
* Art. 14(2): registration if good repute and experience, complete information and suitable
  arrangements; Art. 14(3): valid in the whole Union; Art. 14(4): decision within two months of
  complete information; Art. 14(6): material changes, opposition within one month, extendable by
  up to one month, otherwise tacit approval.
* Art. 14a: fund registration for authorised managers; Art. 14a(3): answer of the home authority
  within one month; Art. 14a(5): conditions of Art. 14(2); Art. 14a(6): two months.
* Art. 14b: refusal substantiated and open to appeal; appeal also where no decision within two
  months.
* Art. 15: notification for a new fund or a Member State not on the Art. 14(1)(d) list.
  Art. 16(2): no requirement, procedure, fee or approval in the host Member State.
* Art. 17a: ESAP accessibility from 10 January 2028.
* Art. 21(1): the nine breaches, (h) and (i) only if repeated; Art. 21(2)(b) and (4): prohibition
  of the designation, with immediate effect.
* Art. 28: entry into force on the twentieth day after publication (15 May 2013), application
  from 22 July 2013, Art. 9(5) from 15 May 2013.

## Assumptions

* Art. 2(1)(a) refers to the amount of Art. 3(2)(b) of Directive 2011/61/EU only (EUR 500
  million, not exceeded, so `≤`); the leverage and redemption conditions of that point are not
  imported. Registration under Art. 3(3)(a) of that Directive (Art. 2(1)(c)) is a Boolean input.
* Art. 2(2): "Articles 3 to 6" is read as including Art. 4a, inserted between them.
* Arts. 3(b) and 5(1): the base of the 70 % and 30 % tests is the aggregate capital contributions
  and uncalled committed capital minus relevant costs minus cash and cash equivalents (truncated
  at zero). The 30 % loan limit of Art. 3(e)(ii) and the 10 % test of Art. 3(e)(iv) use the
  gross amount, as their text makes no deduction.
* Art. 3(d)(i): "SME" (Art. 4(1)(13) of Directive 2014/65/EU) and "SME growth market" are
  Boolean inputs; the MiFID II figures were not read in this run. The size test is applied to
  the facts at the time of the first investment, given as inputs.
* Art. 6(1): being a client who "may, on request, be treated" as professional is a Boolean input;
  no actual opt-up is required on the face of the text. This differs from
  `MiFID.ClientFacts.professional`, which is not reused.
* Art. 10: the additional amount (paragraph 4) comes on top of the greater of the initial capital
  (paragraph 2) and one eighth of fixed overheads (paragraph 3). One eighth is rounded up to the
  cent; the 0,02 % amount reuses `UCITS.additionalOwnFunds` (rounded up to the cent).
* Art. 14(6): the extension is modelled at its maximum, the whole period then being two months
  from receipt of the notification. Late opposition is treated as no opposition.
* Arts. 4a(4), 12(1), 14(4), 14(6), 14a(3), 14a(6) and 14b: periods computed under Regulation
  (EEC, Euratom) No 1182/71 (`periodEnd`), with the working-day extension.
* Art. 4a(3): the 18-month window ends on the last day of the period (`Period.lastDay`), without
  working-day extension, the subscription day counting if it falls on that day.
* Art. 21(4): the right to use the designation ends on the day of the decision itself.

## Not modelled

Arts. 1, 7 to 9 (conduct, delegation, conflicts of interest) and 11 (valuation) as qualitative
duties beyond the Art. 21 breaches; Arts. 16(1), 16a, 17 (notification and the ESMA database),
18 to 20 (supervision, powers, penalties), 21a to 24 (cooperation, secrecy, disagreement), 25 to
27 (delegated acts and reviews).
-/

namespace EuLaw.Finance.EuVECA

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Helper for Arts. 6 and 10: EUR amounts in cents, as in `UCITS.eur`. -/
abbrev eur (n : Nat) : Nat := UCITS.eur n

/-- Helper for Art. 3(b)(i): `amount` is at least `bp` basis points of `total`. -/
def atLeastBp (amount bp total : Nat) : Bool := decide (bp * total ≤ amount * 10000)

/-! ## Dates (Arts. 17a and 28) -/

/-- Art. 28: publication in OJ L 115 of 25 April 2013. -/
def published : Date := ⟨2013, 4, 25⟩

/-- Art. 28 first paragraph: entry into force, 15 May 2013 (also the date of application of
    Art. 9(5)). -/
def inForce : Date := ⟨2013, 5, 15⟩

/-- Art. 28 second paragraph: date of application, 22 July 2013. -/
def applicationDate : Date := ⟨2013, 7, 22⟩

/-- Art. 17a: date from which the Art. 17(1) information is accessible on ESAP. -/
def esapDate : Date := ⟨2028, 1, 10⟩

/-- Art. 28: the twentieth day after publication is 15 May 2013. -/
theorem art28_entryIntoForce :
    Institutions.OfficialJournal.entryIntoForce published none = inForce := by decide

/-- Art. 28: the Regulation applies on date `d`. -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Art. 17a: the ESAP accessibility rule applies on date `d`. -/
def esapApplies (d : Date) : Bool := decide (esapDate ≤ d)

/-- Arts. 17a and 28: on 11 December 2026 the Regulation applies and Art. 17a does not yet. -/
theorem dates_on_11_december_2026 :
    applies ⟨2026, 12, 11⟩ = true ∧ esapApplies ⟨2026, 12, 11⟩ = false := by decide

/-! ## Scope (Art. 2) -/

/-- Art. 2(1)(a): the threshold of Art. 3(2)(b) of Directive 2011/61/EU, EUR 500 000 000. -/
def aumThreshold : Nat := AIFMD.unleveragedThreshold

/-- Art. 2(1)(a): the threshold is EUR 500 million. -/
theorem aumThreshold_eq : aumThreshold = eur 500000000 := rfl

/-- Art. 2: facts about a manager of collective investment undertakings. -/
structure Manager where
  /-- Art. 2(1)(a): assets under management in total, in cents. -/
  aum : Nat
  /-- Art. 2(1)(b): established in the Union. -/
  establishedInUnion : Bool
  /-- Art. 2(1)(c): subject to registration under Art. 3(3)(a) of Directive 2011/61/EU. -/
  aifmdRegistered : Bool
  /-- Art. 2(2): authorised under Art. 6 of Directive 2011/61/EU. -/
  aifmdAuthorised : Bool
  /-- Art. 2(1)(d) and (2): manages portfolios of qualifying venture capital funds. -/
  managesQvcf : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): the manager is within the registration regime of the Regulation. -/
def Manager.subThresholdScope (m : Manager) : Bool :=
  decide (m.aum ≤ aumThreshold) && m.establishedInUnion && m.aifmdRegistered && m.managesQvcf

/-- Art. 2(2): the manager is an authorised AIFM managing qualifying venture capital funds. -/
def Manager.authorisedScope (m : Manager) : Bool := m.aifmdAuthorised && m.managesQvcf

/-- Art. 2(1) and (2): the two routes to the designation. -/
inductive Route where
  /-- Art. 2(1): sub-threshold manager registered under Art. 14. -/
  | registered
  /-- Art. 2(2): AIFMD-authorised manager, funds registered under Art. 14a. -/
  | authorised
  /-- Neither Art. 2(1) nor Art. 2(2). -/
  | outOfScope
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): the route of a manager. -/
def Manager.route (m : Manager) : Route :=
  if m.authorisedScope then .authorised
  else if m.subThresholdScope then .registered
  else .outOfScope

/-- Art. 2(1)(a): a smaller manager stays within Art. 2(1). -/
theorem subThresholdScope_mono (m : Manager) {a : Nat} (ha : a ≤ m.aum)
    (h : m.subThresholdScope = true) :
    ({ m with aum := a } : Manager).subThresholdScope = true := by
  simp only [Manager.subThresholdScope, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨⟨⟨Nat.le_trans ha h.1.1.1, h.1.1.2⟩, h.1.2⟩, h.2⟩

/-- Art. 2(1)(a) and (2): counterexample, a manager with EUR 600 million is outside Art. 2(1),
    but can still use the designation through Art. 2(2) once authorised under the AIFMD. -/
theorem large_manager_authorised_route :
    ({ aum := eur 600000000, establishedInUnion := true, aifmdRegistered := true,
       aifmdAuthorised := false, managesQvcf := true } : Manager).route = .outOfScope ∧
    ({ aum := eur 600000000, establishedInUnion := true, aifmdRegistered := false,
       aifmdAuthorised := true, managesQvcf := true } : Manager).route = .authorised := by decide

/-- Art. 2(2): groups of provisions of the Regulation, for the applicability table. -/
inductive Provision where
  /-- Art. 3: definitions, including the qualifying fund conditions. -/
  | definitions
  /-- Art. 4: use of the designation. -/
  | designation
  /-- Art. 4a: pre-marketing. -/
  | preMarketing
  /-- Art. 5: portfolio composition and leverage. -/
  | portfolio
  /-- Art. 6: eligible investors. -/
  | eligibleInvestors
  /-- Arts. 7 to 9: conduct, delegation, conflicts of interest. -/
  | conduct
  /-- Art. 10: own funds. -/
  | ownFunds
  /-- Art. 11: valuation. -/
  | valuation
  /-- Art. 12: annual report. -/
  | annualReport
  /-- Art. 13(1)(c) and (i): investment strategy and support services. -/
  | infoStrategyAndSupport
  /-- Art. 13, other points. -/
  | infoOther
  /-- Art. 14: registration of the manager. -/
  | managerRegistration
  /-- Arts. 14a to 19: fund registration, appeal, marketing, notification, supervision. -/
  | fundRegistrationAndMarketing
  /-- Art. 20(3) first subparagraph: liability of Art. 2(1) managers. -/
  | liabilityRegistered
  /-- Art. 20(3) second subparagraph: liability of Art. 2(2) managers. -/
  | liabilityAuthorised
  /-- Art. 21: measures of the competent authority. -/
  | measures
  /-- Art. 21a: AIFMD powers for Art. 2(2) managers. -/
  | aifmdPowers
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): whether a group of provisions binds a manager on the route. The provisions
    on Art. 2(2) managers (Art. 14a registration, Art. 20(3) second subparagraph, Art. 21a) do
    not concern Art. 2(1) managers. Within the group of Arts. 14a to 19, a registered manager is
    bound by Arts. 15 to 19 but not by Art. 14a; the group is counted as applicable to both. -/
def binds : Route → Provision → Bool
  | .outOfScope, _ => false
  | .registered, .liabilityAuthorised | .registered, .aifmdPowers => false
  | .registered, _ => true
  | .authorised, .conduct | .authorised, .ownFunds | .authorised, .valuation => false
  | .authorised, .infoOther | .authorised, .managerRegistration => false
  | .authorised, .liabilityRegistered => false
  | .authorised, _ => true

/-- Art. 2(2): the Art. 10 own funds rules do not bind an AIFMD-authorised manager. -/
theorem ownFunds_not_for_authorised : binds .authorised .ownFunds = false := rfl

/-- Art. 2(2): the portfolio and investor rules (Arts. 5 and 6) bind both routes. -/
theorem portfolio_and_investors_bind_all (r : Route) (hr : r ≠ .outOfScope) :
    binds r .portfolio = true ∧ binds r .eligibleInvestors = true := by
  cases r <;> simp_all [binds]

/-- Art. 2(3): a registered external manager may also manage UCITS, if authorised under
    Directive 2009/65/EC. -/
def mayManageUcits (external registered ucitsAuthorised : Bool) : Bool :=
  external && registered && ucitsAuthorised

/-- Art. 3, last subparagraph: a fund registered as internal manager may not be registered as
    external manager of other collective investment undertakings. -/
def mayBeExternalManagerOfOthers (internallyManagedFund : Bool) : Bool := !internallyManagedFund

/-! ## Qualifying portfolio undertakings (Art. 3(d)) -/

/-- Art. 3(d)(i), first indent: at most 499 persons employed. -/
def maxEmployees : Nat := 499

/-- Art. 3(d)(i): size test at the time of the first investment; `admitted` is admission to
    trading on a regulated market or MTF, `smeOnGrowthMarket` an SME listed on an SME growth
    market. -/
def sizeOk (admitted : Bool) (employees : Nat) (smeOnGrowthMarket : Bool) : Bool :=
  (!admitted && decide (employees ≤ maxEmployees)) || smeOnGrowthMarket

/-- Art. 3(d)(i): fewer employees never fail the size test. -/
theorem sizeOk_mono {a s : Bool} {k n : Nat} (hk : k ≤ n) (h : sizeOk a n s = true) :
    sizeOk a k s = true := by
  unfold sizeOk at *
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at *
  rcases h with ⟨h1, h2⟩ | h3
  · exact Or.inl ⟨h1, Nat.le_trans hk h2⟩
  · exact Or.inr h3

/-- Art. 3(d)(i): counterexample, the second indent has no employee limit: an SME on an SME
    growth market with 1 200 persons qualifies, an unlisted undertaking with 500 does not. -/
theorem growth_market_no_headcount :
    sizeOk true 1200 true = true ∧ sizeOk false 500 false = false := by decide

/-- Art. 3(d): facts about an undertaking at the time of the first investment. -/
structure Undertaking where
  /-- Art. 3(d)(i): admitted to trading on a regulated market or an MTF. -/
  admitted : Bool
  /-- Art. 3(d)(i): persons employed. -/
  employees : Nat
  /-- Art. 3(d)(i): SME listed on an SME growth market. -/
  smeOnGrowthMarket : Bool
  /-- Art. 3(d)(ii): itself a collective investment undertaking. -/
  isCiu : Bool
  /-- Art. 3(d)(iii): credit institution, investment firm, insurance undertaking, financial
      holding company or mixed-activity holding company. -/
  excludedFinancial : Bool
  /-- Art. 3(d)(iv): established in a Member State. -/
  inMemberState : Bool
  /-- Art. 3(d)(iv): third country listed as non-cooperative by the FATF. -/
  fatfNonCooperative : Bool
  /-- Art. 3(d)(iv): agreements under Art. 26 of the OECD Model Tax Convention with the home
      Member State and each Member State of marketing. -/
  taxAgreements : Bool
  deriving DecidableEq, Repr

/-- Art. 3(d)(iv): location test. -/
def Undertaking.locationOk (u : Undertaking) : Bool :=
  u.inMemberState || (!u.fatfNonCooperative && u.taxAgreements)

/-- Art. 3(d): qualifying portfolio undertaking. -/
def Undertaking.qualifying (u : Undertaking) : Bool :=
  sizeOk u.admitted u.employees u.smeOnGrowthMarket && !u.isCiu && !u.excludedFinancial &&
    u.locationOk

/-- Art. 3(d)(iii): a credit institution never qualifies, whatever its size. -/
theorem excluded_never_qualifies (u : Undertaking) (h : u.excludedFinancial = true) :
    u.qualifying = false := by
  simp [Undertaking.qualifying, h]

/-! ## Qualifying investments (Art. 3(e)) -/

/-- Art. 3(e): kinds of instruments. -/
inductive Instrument where
  /-- Art. 3(e)(i), first indent: equity or quasi-equity acquired directly from the
      undertaking. -/
  | equityDirect
  /-- Art. 3(e)(i), second indent: issued in exchange for an equity security of the
      undertaking. -/
  | equityExchange
  /-- Art. 3(e)(i), third indent: issued by the parent of a majority-owned qualifying
      undertaking, in exchange for its equity. -/
  | equityParentExchange
  /-- Art. 3(e)(ii): loan; `alreadyHeld` says the fund already holds qualifying investments in
      the undertaking. -/
  | loan (alreadyHeld : Bool)
  /-- Art. 3(e)(iii): shares acquired from existing shareholders. -/
  | secondaryShares
  /-- Art. 3(e)(iv): units of another qualifying fund that has invested `inFunds` of its
      `capital` (aggregate contributions and uncalled capital) in qualifying funds. -/
  | fundUnits (inFunds capital : Nat)
  deriving DecidableEq, Repr

/-- Art. 3(e): the instrument is a qualifying investment; `qpu` says the undertaking concerned is
    a qualifying portfolio undertaking (ignored for fund units). -/
def Instrument.qualifies (qpu : Bool) : Instrument → Bool
  | .loan alreadyHeld => qpu && alreadyHeld
  | .fundUnits inFunds capital => UCITS.withinBp inFunds 1000 capital
  | _ => qpu

/-- Art. 3(e)(ii): counterexample, a first-round loan to a qualifying undertaking is not a
    qualifying investment. -/
theorem first_loan_not_qualifying : (Instrument.loan false).qualifies true = false := rfl

/-! ## Portfolio composition and leverage (Arts. 3(b) and 5) -/

/-- Arts. 3(b), 3(e) and 5(1): portfolio figures of a fund, in cents. -/
structure Portfolio where
  /-- Aggregate capital contributions and uncalled committed capital. -/
  capital : Nat
  /-- Art. 3(f): relevant costs. -/
  relevantCosts : Nat
  /-- Cash and cash equivalents. -/
  cash : Nat
  /-- Amount in qualifying investments (loans included). -/
  qualifying : Nat
  /-- Art. 3(e)(ii): part of `qualifying` used for loans. -/
  loans : Nat
  /-- Art. 3(e)(iv): amount the fund itself has invested in qualifying funds. -/
  inFunds : Nat
  /-- Amount used for assets other than qualifying investments. -/
  nonQualifying : Nat
  deriving DecidableEq, Repr

/-- Arts. 3(b) and 5(1): amount investible, after relevant costs and cash. -/
def Portfolio.investible (p : Portfolio) : Nat := p.capital - p.relevantCosts - p.cash

/-- Arts. 3(b)(ii) and 5(1): at most 30 % in assets other than qualifying investments. -/
def Portfolio.nonQualifyingOk (p : Portfolio) : Bool :=
  UCITS.withinBp p.nonQualifying 3000 p.investible

/-- Art. 3(b)(i): at least 70 % in qualifying investments (the target the fund intends to reach
    within the time frame of its rules). -/
def Portfolio.targetMet (p : Portfolio) : Bool := atLeastBp p.qualifying 7000 p.investible

/-- Art. 3(e)(ii): loans at most 30 % of the gross aggregate capital. -/
def Portfolio.loansOk (p : Portfolio) : Bool := UCITS.withinBp p.loans 3000 p.capital

/-- Art. 3(e)(iv): the fund can itself be a target of a fund of funds if it has not invested more
    than 10 % in qualifying funds. -/
def Portfolio.eligibleTarget (p : Portfolio) : Bool := UCITS.withinBp p.inFunds 1000 p.capital

/-- Arts. 3(b), 3(e)(ii) and 5(1): the composition rules checked together. -/
def Portfolio.compliant (p : Portfolio) : Bool := p.nonQualifyingOk && p.loansOk

/-- Arts. 3(b) and 5(1): once the investible amount is fully invested, reaching 70 % in
    qualifying investments is the same as staying within 30 % of other assets. -/
theorem target_iff_cap (p : Portfolio) (h : p.qualifying + p.nonQualifying = p.investible) :
    p.targetMet = p.nonQualifyingOk := by
  unfold Portfolio.targetMet Portfolio.nonQualifyingOk atLeastBp UCITS.withinBp
  rw [← h]
  apply decide_eq_decide.mpr
  constructor <;> intro <;> omega

/-- Helper for Arts. 3(e) and 5(1): a smaller amount stays within a basis-point limit. -/
theorem withinBp_antitone {x n bp t : Nat} (hx : x ≤ n) (h : UCITS.withinBp n bp t = true) :
    UCITS.withinBp x bp t = true := by
  simp only [UCITS.withinBp, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right 10000 hx) h

/-- Art. 5(1): selling non-qualifying assets never breaks the 30 % limit. -/
theorem nonQualifyingOk_antitone (p : Portfolio) {x : Nat} (hx : x ≤ p.nonQualifying)
    (h : p.nonQualifyingOk = true) :
    ({ p with nonQualifying := x } : Portfolio).nonQualifyingOk = true :=
  withinBp_antitone hx h

/-- Art. 5(1): counterexample, costs count: 27 % of the gross capital in other assets is too much
    once 20 % of costs are deducted. -/
theorem costs_count :
    ({ capital := 100, relevantCosts := 0, cash := 0, qualifying := 73, loans := 0,
       inFunds := 0, nonQualifying := 27 } : Portfolio).nonQualifyingOk = true ∧
    ({ capital := 100, relevantCosts := 20, cash := 0, qualifying := 53, loans := 0,
       inFunds := 0, nonQualifying := 27 } : Portfolio).nonQualifyingOk = false := by decide

/-- Art. 5(2) and (3): leverage figures at fund level, in cents. -/
structure Leverage where
  /-- Art. 5(2): exposure of the fund. -/
  exposure : Nat
  /-- Art. 5(2): committed capital. -/
  committed : Nat
  /-- Art. 5(3): borrowings, debt obligations and guarantees. -/
  borrowings : Nat
  /-- Art. 5(3): uncalled commitments. -/
  uncalled : Nat
  deriving DecidableEq, Repr

/-- Art. 5(2) and (3): no exposure beyond committed capital, borrowings covered by uncalled
    commitments. -/
def Leverage.ok (l : Leverage) : Bool :=
  decide (l.exposure ≤ l.committed) && decide (l.borrowings ≤ l.uncalled)

/-- Art. 5(3): a fully called fund may not borrow at all. -/
theorem fully_called_no_borrowing (l : Leverage) (hu : l.uncalled = 0) (h : l.ok = true) :
    l.borrowings = 0 := by
  simp only [Leverage.ok, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-! ## Eligible investors (Art. 6) -/

/-- Art. 6(1)(a): minimum commitment, EUR 100 000. -/
def minCommitment : Nat := eur 100000

/-- Art. 6: facts about an investor. -/
structure Investor where
  /-- Art. 6(1): professional client under Section I of Annex II to Directive 2004/39/EC. -/
  perSeProfessional : Bool
  /-- Art. 6(1): may, on request, be treated as professional (Section II). -/
  mayBeTreatedAsProfessional : Bool
  /-- Art. 6(1)(a): commitment, in cents. -/
  commitment : Nat
  /-- Art. 6(1)(b): written risk statement in a separate document. -/
  separateRiskStatement : Bool
  /-- Art. 6(2): executive, director or employee of the manager investing in its funds. -/
  managementInsider : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): the fund may be marketed to the investor. -/
def Investor.eligible (i : Investor) : Bool :=
  i.managementInsider || i.perSeProfessional || i.mayBeTreatedAsProfessional ||
    (decide (minCommitment ≤ i.commitment) && i.separateRiskStatement)

/-- Art. 6(1)(a): a larger commitment never makes an eligible investor ineligible. -/
theorem eligible_mono (i : Investor) {c : Nat} (hc : i.commitment ≤ c) (h : i.eligible = true) :
    ({ i with commitment := c } : Investor).eligible = true := by
  simp only [Investor.eligible, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at *
  rcases h with ((h | h) | h) | ⟨h1, h2⟩
  · exact Or.inl (Or.inl (Or.inl h))
  · exact Or.inl (Or.inl (Or.inr h))
  · exact Or.inl (Or.inr h)
  · exact Or.inr ⟨Nat.le_trans h1 hc, h2⟩

/-- Art. 6(1)(b): counterexample, EUR 1 million without the separate statement is not enough. -/
theorem statement_required :
    ({ perSeProfessional := false, mayBeTreatedAsProfessional := false,
       commitment := eur 1000000, separateRiskStatement := false,
       managementInsider := false } : Investor).eligible = false := by decide

/-- Art. 6(1)(a): EUR 99 999,99 with the statement is one cent short. -/
theorem one_cent_short :
    ({ perSeProfessional := false, mayBeTreatedAsProfessional := false,
       commitment := eur 100000 - 1, separateRiskStatement := true,
       managementInsider := false } : Investor).eligible = false := by decide

/-! ## Own funds (Art. 10) -/

/-- Art. 10(2): initial capital, EUR 50 000. -/
def initialCapital : Nat := eur 50000

/-- Art. 10(3): one eighth of the fixed overheads of the preceding year (or of the business
    plan), rounded up to the cent. -/
def overheadsRequirement (fixedOverheads : Nat) : Nat := (fixedOverheads + 7) / 8

/-- Art. 10(4): additional amount, 0,02 % of the value above EUR 250 000 000 (same formula as
    `UCITS.additionalOwnFunds`). -/
def additionalOwnFunds (value : Nat) : Nat := UCITS.additionalOwnFunds value

/-- Art. 10(2) to (4): own funds required (see Assumptions). -/
def ownFundsRequirement (fixedOverheads value : Nat) : Nat :=
  max initialCapital (overheadsRequirement fixedOverheads) + additionalOwnFunds value

/-- Art. 10(5): part of the additional amount a guarantee `g` may replace, at most 50 %. -/
def guaranteeRelief (value g : Nat) : Nat := min g (additionalOwnFunds value / 2)

/-- Art. 10(2) to (5): own funds required after the guarantee relief. -/
def ownFundsWithGuarantee (fixedOverheads value g : Nat) : Nat :=
  ownFundsRequirement fixedOverheads value - guaranteeRelief value g

/-- Art. 10(3): the requirement covers one eighth of the overheads. -/
theorem overheads_covered (o : Nat) : o ≤ 8 * overheadsRequirement o := by
  unfold overheadsRequirement
  omega

/-- Art. 10(4): no additional amount up to EUR 250 million. -/
theorem no_additional_below (v : Nat) (h : v ≤ eur 250000000) : additionalOwnFunds v = 0 := by
  simp only [additionalOwnFunds, UCITS.additionalOwnFunds, UCITS.portfolioThreshold,
    UCITS.eur] at *
  omega

/-- Art. 10(4): the requirement grows with the value of the funds managed. -/
theorem ownFundsRequirement_mono (o : Nat) {v w : Nat} (h : v ≤ w) :
    ownFundsRequirement o v ≤ ownFundsRequirement o w := by
  have := UCITS.additionalOwnFunds_mono h
  unfold ownFundsRequirement additionalOwnFunds
  omega

/-- Art. 10(4): counterexample, unlike Art. 9 of the AIFMD there is no EUR 10 million cap: with
    EUR 100 billion of funds the requirement exceeds the AIFMD cap. -/
theorem no_cap :
    AIFMD.capitalCap < ownFundsRequirement 0 (eur 100000000000) := by decide

/-- Art. 10(5): the guarantee never replaces more than half of the additional amount. -/
theorem guaranteeRelief_le_half (v g : Nat) :
    2 * guaranteeRelief v g ≤ additionalOwnFunds v := by
  unfold guaranteeRelief
  omega

/-- Art. 10(2) and (5): the initial capital is never replaced by a guarantee. -/
theorem initial_capital_floor (o v g : Nat) : initialCapital ≤ ownFundsWithGuarantee o v g := by
  unfold ownFundsWithGuarantee ownFundsRequirement guaranteeRelief
  omega

/-! ## Pre-marketing (Art. 4a) -/

/-- Art. 4a(1): content of the information presented to potential investors. -/
structure PreMarketingInfo where
  /-- Art. 4a(1)(a): sufficient to commit to acquiring units or shares. -/
  sufficientToCommit : Bool
  /-- Art. 4a(1)(b): subscription forms or similar documents, draft or final. -/
  subscriptionForms : Bool
  /-- Art. 4a(1)(c): final constitutional or offering documents of a fund not yet
      established. -/
  finalDocsUnestablished : Bool
  /-- Art. 4a(1) second subparagraph: draft prospectus or offering documents provided. -/
  drafts : Bool
  /-- The drafts allow an investment decision. -/
  draftsAllowDecision : Bool
  /-- The drafts carry the statements of points (a) and (b). -/
  draftsCarryStatements : Bool
  deriving DecidableEq, Repr

/-- Art. 4a(1): the communication is permitted pre-marketing. -/
def PreMarketingInfo.permitted (i : PreMarketingInfo) : Bool :=
  !i.sufficientToCommit && !i.subscriptionForms && !i.finalDocsUnestablished &&
    (!i.drafts || (!i.draftsAllowDecision && i.draftsCarryStatements))

/-- Art. 4a(4): last day for the informal letter, two weeks after pre-marketing begins. -/
def letterDeadline (hol : List Date) (start : Date) : Nat := periodEnd hol start (.weeks 2)

/-- Art. 4a(3): a subscription by a professional investor within 18 months of the start of
    pre-marketing is the result of marketing (Art. 15 notification applies). -/
def deemedMarketing (start subscription : Date) (professional : Bool) : Bool :=
  professional && decide (subscription.toDays ≤ (Period.months 18).lastDay start)

/-- Art. 4a(5): third parties that pre-market on behalf of a manager. -/
inductive ThirdParty where
  /-- Investment firm under Directive 2014/65/EU. -/
  | investmentFirm
  /-- Credit institution under Directive 2013/36/EU. -/
  | creditInstitution
  /-- UCITS management company under Directive 2009/65/EC. -/
  | ucitsManCo
  /-- AIFM under Directive 2011/61/EU. -/
  | aifm
  /-- Tied agent under Directive 2014/65/EU. -/
  | tiedAgent
  /-- Any other person. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4a(5): the third party may pre-market. -/
def ThirdParty.mayPreMarket : ThirdParty → Bool
  | .other => false
  | _ => true

/-- Art. 4a(4): the letter is due on a working day, no earlier than two weeks after the start. -/
theorem letterDeadline_spec (hol : List Date) (s : Date) :
    s.toDays + 14 ≤ letterDeadline hol s ∧ isWorkingDay hol (letterDeadline hol s) = true :=
  ⟨lastDay_le_periodEnd hol s (.weeks 2), periodEnd_isWorking hol s (.weeks 2)⟩

/-! ## Annual report (Art. 12) -/

/-- Art. 12(1): last day for the annual report, six months after the end of the financial
    year. -/
def annualReportDeadline (hol : List Date) (yearEnd : Date) : Nat :=
  periodEnd hol yearEnd (.months 6)

/-! ## Information to investors (Art. 13) -/

/-- Art. 13(1): items of information given before the investment decision. -/
structure Disclosure where
  /-- Art. 13(1)(a): identity of the manager and service providers. -/
  identity : Bool
  /-- Art. 13(1)(b): own funds available. -/
  ownFunds : Bool
  /-- Art. 13(1)(c): investment strategy and objectives. -/
  strategy : Bool
  /-- Art. 13(1)(d): risk profile. -/
  riskProfile : Bool
  /-- Art. 13(1)(e): valuation procedure and pricing. -/
  valuation : Bool
  /-- Art. 13(1)(f): remuneration of the manager. -/
  remuneration : Bool
  /-- Art. 13(1)(g): relevant costs and their maxima. -/
  costs : Bool
  /-- Art. 13(1)(h): historical performance, where available. -/
  performance : Bool
  /-- Art. 13(1)(i): business support services, or why none. -/
  supportServices : Bool
  /-- Art. 13(1)(j): procedure to change the strategy. -/
  changeProcedure : Bool
  deriving DecidableEq, Repr

/-- Arts. 13(1) and 2(2): the information owed on the route is given. -/
def Disclosure.complete (r : Route) (x : Disclosure) : Bool :=
  match r with
  | .authorised => x.strategy && x.supportServices
  | _ => x.identity && x.ownFunds && x.strategy && x.riskProfile && x.valuation &&
      x.remuneration && x.costs && x.performance && x.supportServices && x.changeProcedure

/-- Arts. 13(1) and 2(2): what is complete for a registered manager is complete for an
    authorised one. -/
theorem complete_registered_authorised (x : Disclosure) (h : x.complete .registered = true) :
    x.complete .authorised = true := by
  simp only [Disclosure.complete, Bool.and_eq_true] at *
  exact ⟨h.1.1.1.1.1.1.1.2, h.1.2⟩

/-! ## Registration (Arts. 14, 14a, 14b) -/

/-- Art. 14(2): file of the manager. -/
structure RegistrationFile where
  /-- Art. 14(2)(a): persons conducting the business of sufficiently good repute. -/
  goodRepute : Bool
  /-- Art. 14(2)(a): sufficiently experienced, also for the strategies pursued. -/
  experienced : Bool
  /-- Art. 14(2)(b): information under Art. 14(1) complete. -/
  complete : Bool
  /-- Art. 14(2)(c): arrangements suitable for Chapter II. -/
  arrangementsSuitable : Bool
  deriving DecidableEq, Repr

/-- Arts. 14(2) and 14a(5): the manager (or the fund) is registered. -/
def RegistrationFile.registrable (f : RegistrationFile) : Bool :=
  f.goodRepute && f.experienced && f.complete && f.arrangementsSuitable

/-- Arts. 14(4), 14a(6) and 14b: last day for the registration decision, two months after the
    complete information. -/
def registrationDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.months 2)

/-- Art. 14a(3): last day for the answer of the home authority, one month after the request. -/
def homeAnswerDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 1)

/-- Art. 14(6): end of the assessment of material changes, one month, or two with the
    extension. -/
def changeAssessmentEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  periodEnd hol notified (.months (if extended then 2 else 1))

/-- Art. 14(6): the changes may be implemented on `d` if not opposed within the period and the
    period has ended. -/
def mayImplementChange (hol : List Date) (notified : Date) (extended opposedInTime : Bool)
    (d : Date) : Bool :=
  !opposedInTime && decide (changeAssessmentEnd hol notified extended < d.toDays)

/-- Art. 14b: right of appeal, after a refusal or where no decision was taken within two
    months of the complete information. -/
def appealAvailable (hol : List Date) (complete : Date) (refused decided : Bool) (d : Date) :
    Bool :=
  refused || (!decided && decide (registrationDeadline hol complete < d.toDays))

/-- Arts. 14(4) and 14b: the decision deadline is a working day, at least two calendar months
    after the complete information. -/
theorem registrationDeadline_spec (hol : List Date) (c : Date) :
    (Period.months 2).lastDay c ≤ registrationDeadline hol c ∧
      isWorkingDay hol (registrationDeadline hol c) = true :=
  ⟨lastDay_le_periodEnd hol c (.months 2), periodEnd_isWorking hol c (.months 2)⟩

/-- Art. 14b: silence is never a ground of appeal before the decision deadline has passed. -/
theorem no_appeal_before_deadline (hol : List Date) (c d : Date)
    (hd : d.toDays ≤ registrationDeadline hol c) :
    appealAvailable hol c false false d = false := by
  simp only [appealAvailable, Bool.false_or, Bool.not_false, Bool.true_and,
    decide_eq_false_iff_not, Nat.not_lt]
  exact hd

/-! ## Designation and marketing (Arts. 4, 14(3), 14a(7), 15, 16(2), 21) -/

/-- Arts. 4, 14 and 14a: state of a manager for one fund. -/
structure Status where
  /-- Art. 2: route of the manager. -/
  route : Route
  /-- Art. 14: manager registered. -/
  managerRegistered : Bool
  /-- Art. 14a: fund registered. -/
  fundRegistered : Bool
  /-- Art. 3(b)(iii): fund established in a Member State. -/
  fundInMemberState : Bool
  /-- Art. 21(2)(b): date of a decision prohibiting the designation, if any. -/
  prohibitedOn : Option Date
  deriving DecidableEq, Repr

/-- Arts. 14 and 14a: the registration required on the route is in place. -/
def Status.registrationOk (s : Status) : Bool :=
  match s.route with
  | .registered => s.managerRegistered
  | .authorised => s.fundRegistered
  | .outOfScope => false

/-- Arts. 4, 14(3), 14a(7), 21(1)(c), (d) and 21(4): the designation 'EuVECA' may be used on
    date `d`. -/
def Status.mayUseDesignation (s : Status) (d : Date) : Bool :=
  s.registrationOk && s.fundInMemberState &&
    (match s.prohibitedOn with
     | none => true
     | some p => decide (d < p))

/-- Arts. 14(1)(d) and 15: marketing in a Member State requires the designation and the Member
    State on the notified list. Art. 16(2): no host approval, procedure or fee is an input. -/
def Status.mayMarketIn {α : Type} [DecidableEq α] (s : Status) (d : Date) (listed : List α)
    (ms : α) : Bool :=
  s.mayUseDesignation d && decide (ms ∈ listed)

/-- Art. 15: the home authority must be informed before marketing a new fund or marketing in a
    Member State not on the list. -/
def notificationRequired {α : Type} [DecidableEq α] (listed : List α) (ms : α)
    (newFund : Bool) : Bool :=
  newFund || !decide (ms ∈ listed)

/-- Art. 21(4): from the day of the prohibition decision the designation is lost. -/
theorem prohibition_immediate (s : Status) (p d : Date) (hs : s.prohibitedOn = some p)
    (hd : p ≤ d) : s.mayUseDesignation d = false := by
  have : ¬ d < p := by
    show ¬ d.toDays < p.toDays
    have : p.toDays ≤ d.toDays := hd
    omega
  simp [Status.mayUseDesignation, hs, this]

/-- Art. 21(1)(c): without the registration required on its route a manager may not use the
    designation. -/
theorem registration_required (s : Status) (d : Date) (h : s.registrationOk = false) :
    s.mayUseDesignation d = false := by
  simp [Status.mayUseDesignation, h]

/-- Art. 21(1): breaches that trigger measures. -/
inductive Breach where
  /-- Art. 21(1)(a): portfolio composition (Art. 5). -/
  | portfolio
  /-- Art. 21(1)(b): marketing to non-eligible investors (Art. 6). -/
  | ineligibleInvestors
  /-- Art. 21(1)(c): designation without registration. -/
  | unregistered
  /-- Art. 21(1)(d): fund not established in a Member State. -/
  | fundOutsideUnion
  /-- Art. 21(1)(e): registration obtained through false statements. -/
  | irregularRegistration
  /-- Art. 21(1)(f): Art. 7(a). -/
  | dishonesty
  /-- Art. 21(1)(g): Art. 7(b). -/
  | malpracticePolicies
  /-- Art. 21(1)(h): Art. 12 annual report. -/
  | annualReport
  /-- Art. 21(1)(i): Art. 13 information. -/
  | investorInformation
  deriving DecidableEq, Repr

/-- Art. 21(1): the breach, committed `n` times, triggers the measures of Art. 21(2); points (h)
    and (i) require repeated failures. -/
def Breach.triggers : Breach → Nat → Bool
  | .annualReport, n | .investorInformation, n => decide (2 ≤ n)
  | _, n => decide (1 ≤ n)

/-- Art. 21(1)(h): counterexample, a single late annual report does not trigger measures, a
    single portfolio breach does. -/
theorem single_late_report :
    Breach.annualReport.triggers 1 = false ∧ Breach.portfolio.triggers 1 = true := by decide

/-- Art. 21(1): triggering is monotone in the number of failures. -/
theorem triggers_mono (b : Breach) {m n : Nat} (h : m ≤ n) (hm : b.triggers m = true) :
    b.triggers n = true := by
  cases b <;> simp_all [Breach.triggers] <;> omega

/-! ## Non-vacuity witness -/

/-- Witness for Arts. 3(b), 3(d), 5 and 6: a sub-threshold manager, a seed fund and its first
    investment. -/
def witnessManager : Manager :=
  { aum := eur 80000000, establishedInUnion := true, aifmdRegistered := true,
    aifmdAuthorised := false, managesQvcf := true }

/-- Witness for Art. 3(d): an unlisted start-up with 40 employees in a Member State. -/
def witnessStartup : Undertaking :=
  { admitted := false, employees := 40, smeOnGrowthMarket := false, isCiu := false,
    excludedFinancial := false, inMemberState := true, fatfNonCooperative := false,
    taxAgreements := false }

/-- Witness for Arts. 3(b) and 5(1): EUR 60 million committed, EUR 6 million of costs. -/
def witnessPortfolio : Portfolio :=
  { capital := eur 60000000, relevantCosts := eur 6000000, cash := 0,
    qualifying := eur 40000000, loans := eur 5000000, inFunds := 0,
    nonQualifying := eur 14000000 }

/-- Non-vacuity of Arts. 2(1), 3(b), 3(d), 3(e) and 5(1). -/
theorem witness_ok :
    witnessManager.route = .registered ∧ witnessStartup.qualifying = true ∧
      witnessPortfolio.compliant = true ∧ witnessPortfolio.targetMet = true ∧
      Instrument.equityDirect.qualifies witnessStartup.qualifying = true := by decide

end EuLaw.Finance.EuVECA
