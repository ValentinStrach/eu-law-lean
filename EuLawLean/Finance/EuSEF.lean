import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.UCITS
import EuLawLean.Finance.AIFMD

/-!
# European social entrepreneurship funds, Regulation (EU) No 346/2013 (EuSEF, partial)

Regulation (EU) No 346/2013 of the European Parliament and of the Council of 17 April 2013 on
European social entrepreneurship funds, OJ L 115, 25.4.2013, p. 18,
ELI http://data.europa.eu/eli/reg/2013/346/oj.

## Version used

Consolidated version 02013R0346-20240109 (CELLAR), which incorporates M1 Regulation (EU)
2017/1991 (Art. 2(2) opening the designation to authorised AIFMs, Arts. 15a, 15b and 17a, the
fund registration, the definitions of Art. 3(1)(k) to (n), the new Arts. 15(4) to (9), 17(1) and
(2), 19(1a) and (1b), 21(3), 22 and 22a, and the review dates of Arts. 21(2) and 27(2)),
M2 Regulation (EU) 2019/1156 (pre-marketing: Art. 3(1)(o) and Art. 4a) and M3 Regulation (EU)
2023/2869 (Art. 18a, European single access point). CELLAR records no amending act later than
2023/2869, so the text as consolidated on 9 January 2024 is the text applicable on
11 December 2026. Pending proposals were not checked against their text; none is modelled.

No judgment of the Court of Justice is linked to the Regulation by CELLAR; none is cited.

## Checked figures and rules

* Art. 2(1): managers with assets under management not above the threshold of point (b) of
  Art. 3(2) of Directive 2011/61/EU (EUR 500 000 000, reused from `AIFMD.unleveragedThreshold`),
  established in the Union, registered under Art. 3(3)(a) of that Directive and managing
  qualifying social entrepreneurship funds; Art. 2(2): AIFMs authorised under Art. 6 of that
  Directive, whatever their size, to which only Arts. 3 to 6, 10 and 13, points (d), (e) and (f)
  of Art. 14(1), Arts. 15a to 20, the second subparagraph of Art. 21(3) and Arts. 22 and 22a
  apply; Art. 2(3): registered external managers may also manage UCITS, subject to authorisation.
* Art. 3(1)(b): qualifying social entrepreneurship fund: (i) intends to invest at least 70 % of
  its aggregate capital contributions and uncalled committed capital in qualifying investments,
  (ii) uses at most 30 % for other assets, both computed on amounts investible after relevant
  costs and cash holdings, (iii) established in a Member State.
* Art. 3(1)(d): qualifying portfolio undertaking: (i) not admitted to trading on a regulated
  market or MTF at the time of the investment, (ii) measurable, positive social impacts as primary
  objective under its statutes, through one of three routes (goods or services with a social
  return, a method of production embodying the social objective, financial support exclusively to
  such social undertakings), (iii) profits used primarily for that objective with predefined
  distribution rules, (iv) accountable and transparent management, (v) established in a Member
  State or in a third country not listed as non-cooperative by the FATF and with tax information
  agreements (Art. 26 OECD Model) with the home Member State and every Member State of marketing.
* Art. 3(1)(e): qualifying investments: equity or quasi-equity of a qualifying portfolio
  undertaking (including the parent-company exchange of the third indent), its debt
  instruments, units of other qualifying funds that have invested at most 10 % in qualifying
  funds, loans to it and any other participation in it.
* Art. 3(1), second subparagraph: an internally managed fund registered as manager may not be
  registered as external manager of other undertakings.
* Art. 4: managers complying with Chapter II may use the designation 'EuSEF' across the Union.
* Art. 4a(1): pre-marketing allowed unless the information allows a commitment, amounts to
  subscription forms or to final constitutional or offering documents; drafts must carry the two
  statements; Art. 4a(3): subscriptions by professional investors within 18 months of the start
  of pre-marketing are marketing; Art. 4a(4): informal letter within two weeks; Art. 4a(5):
  third parties authorised under MiFID II, CRD, UCITS, AIFMD or tied agents.
* Art. 5(1): at most 30 % in non-qualifying assets, after relevant costs, cash not counted;
  Art. 5(2): no increase of exposure beyond committed capital; Art. 5(3): borrowing, debt
  obligations and guarantees only if covered by uncalled commitments.
* Art. 6(1): marketing only to professional clients (Section I or, on request, Section II of
  Annex II to Directive 2004/39/EC) or to investors committing at least EUR 100 000 with a
  written statement of risk awareness in a document separate from the commitment contract;
  Art. 6(2): not applicable to the manager's executives, directors and employees investing in the
  funds they manage.
* Art. 11(2): initial capital EUR 50 000 for internally managed funds and external managers;
  Art. 11(3): own funds at least one eighth of the preceding year's fixed overheads; Art. 11(4):
  additional own funds of 0,02 % of the value of the funds above EUR 250 000 000 (no cap, unlike
  Art. 9(3) AIFMD); Art. 11(5): a guarantee may replace up to 50 % of the additional amount.
* Art. 13(1): annual report by six months after the end of the financial year; Art. 13(2):
  minimum content, points (a) to (f).
* Art. 14(1): information to investors before the investment decision, points (a) to (m).
* Art. 15(1) and (2): registration of the manager on complete information, good repute and
  suitable arrangements; Art. 15(3): valid in the whole Union; Art. 15(4): decision no later than
  two months after all information is provided; Art. 15(5): it counts as an AIFMD registration;
  Art. 15(6): material changes, objection within one month, extendable by up to one month.
* Art. 15a: registration of each fund of an authorised AIFM with the authority of the fund;
  Art. 15a(3): the home authority answers within one month; Art. 15a(6): decision within two
  months; Art. 15a(7): valid in the whole Union.
* Art. 15b: right of appeal against a refusal, and where no decision is taken within two months.
* Art. 16: notification of a new fund or of a Member State not on the Art. 15(1)(d) list.
* Art. 17(2): host Member States impose no requirements, procedures, fees or prior approval;
  Art. 19(3): host measures only after persistent clear breaches, after informing the home
  authority; Art. 19(1b): the fund's authority supervises Arts. 5 and 6 and Art. 14(1)(c) and (i).
* Art. 18a: ESAP accessibility from 10 January 2028.
* Art. 22(1): nine breaches, (h) and (i) only if repeated; Art. 22(2): measures to ensure
  compliance, or prohibition of the designation and removal from the register; Art. 22(4): the
  right to market expires with immediate effect from the date of the prohibition decision.
* Art. 29: entry into force on the twentieth day following publication (25 April 2013), i.e.
  15 May 2013, checked with `OfficialJournal.entryIntoForce`, which is also the date from which
  Arts. 3(2), 9(5), 10(2) and 14(4) apply (Art. 26(2)); application from 22 July 2013.

## Not modelled

Arts. 1, 7 to 10 (only Art. 7(a) and (b) appear, as breaches of Art. 22(1)(f) and (g)), 12, 17a,
18, 20, 21, 22a, 23 to 28; the content of Art. 13(3) to (5) and Art. 14(2) to (4); the
delegated and implementing acts.

## Assumptions

* Amounts in euro cents, percentages in basis points.
* Art. 2(1)(a) refers only to the amount of point (b) of Art. 3(2) AIFMD (EUR 500 000 000), not
  to its condition of unleveraged funds without redemption rights for five years; `aum` is the
  total computed as for that Directive.
* Art. 2(2): "Articles 3 to 6" and "Articles 15a to 20" are read as including the articles
  inserted later inside those ranges (Arts. 4a, 15b, 17a, 18a).
* Art. 3(1)(b) and Art. 5(1): the base is the aggregate capital contributions and uncalled
  committed capital minus relevant costs and cash holdings; cash is neither qualifying nor
  non-qualifying. The 70 % of point (b)(i) is an intention to be met by the end of the time frame
  in the fund rules (`qualifyingTargetMet`); the 30 % of Art. 5(1) binds at all times.
* Art. 3(1)(e): equity of a qualifying portfolio undertaking qualifies however acquired, since
  point (v) covers "any other type of participation"; the acquisition routes of point (i) matter
  only for the parent-company equity of the third indent.
* Art. 5(3): borrowings, debt obligations and guarantees are covered in aggregate by the uncalled
  commitments.
* Art. 6(1): the client status is an input; a per se professional client who asked to be treated
  as a non-professional is treated as retail and may still qualify through point (a) and (b).
* Art. 11: paragraphs 2 to 4 are read as in Art. 9 AIFMD: own funds at least the initial capital
  plus the additional amount (minus the guarantee relief of paragraph 5), and at least one eighth
  of the fixed overheads; the guarantee relief is rounded down to the cent.
* Deadlines of Arts. 4a(4), 13(1), 15(4), 15(6), 15a(3), 15a(6) and 15b are computed under
  Regulation (EEC, Euratom) No 1182/71 (`periodEnd`). The 18 months of Art. 4a(3) are a window,
  not a time limit for an act: they end on the day bearing the same date, without working-day
  roll, and include that day.
* Art. 22(4): on the date of the prohibition decision marketing is no longer allowed.
-/

namespace EuLaw.Finance.EuSEF

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Helper for Arts. 2, 6 and 11: amounts in euro cents. -/
abbrev eur (n : Nat) : Nat := UCITS.eur n

/-! ## Dates (Arts. 18a, 26 and 29) -/

/-- Art. 29: publication in the Official Journal, OJ L 115, 25.4.2013. -/
def published : Date := ⟨2013, 4, 25⟩

/-- Art. 29 first paragraph: entry into force, 15 May 2013. -/
def inForce : Date := ⟨2013, 5, 15⟩

/-- Art. 29 second paragraph: application from 22 July 2013. -/
def applicationDate : Date := ⟨2013, 7, 22⟩

/-- Art. 29: the twentieth day following publication is 15 May 2013. -/
theorem inForce_eq : Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 26(2) and Art. 29: the delegated powers start on 15 May 2013, the day of entry into
    force, from which Arts. 3(2), 9(5), 10(2) and 14(4) apply. -/
def delegationStart : Date := ⟨2013, 5, 15⟩

/-- Art. 26(2) and Art. 29: the two dates coincide. -/
theorem delegationStart_eq_inForce : delegationStart = inForce := rfl

/-- Art. 29: the Regulation (other than the delegation articles) applies on day `d`. -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Art. 18a: date from which the Art. 18(1) information is accessible on ESAP. -/
def esapDate : Date := ⟨2028, 1, 10⟩

/-- Art. 18a: the ESAP accessibility duty applies on day `d`. -/
def esapApplies (d : Date) : Bool := decide (esapDate ≤ d)

/-- Art. 18a: not yet applicable on 11 December 2026. -/
theorem esap_not_yet : esapApplies ⟨2026, 12, 11⟩ = false := by decide

/-! ## Scope (Art. 2) -/

/-- Art. 2(1)(a): the threshold of point (b) of Art. 3(2) of Directive 2011/61/EU,
    EUR 500 000 000. -/
def aumThreshold : Nat := AIFMD.unleveragedThreshold

/-- Art. 2(1)(a): the threshold is EUR 500 million. -/
theorem aumThreshold_eq : aumThreshold = eur 500000000 := rfl

/-- Art. 2: facts about a manager. -/
structure Manager where
  /-- Art. 2(1)(a): total assets under management, in cents. -/
  aum : Nat
  /-- Art. 2(1)(b): established in the Union. -/
  establishedInUnion : Bool
  /-- Art. 2(1)(c): registered under Art. 3(3)(a) of Directive 2011/61/EU. -/
  aifmdRegistered : Bool
  /-- Art. 2(2): authorised under Art. 6 of Directive 2011/61/EU. -/
  authorisedAIFM : Bool
  /-- Art. 2(1)(d) and (2): manages qualifying social entrepreneurship funds. -/
  managesQualifyingFund : Bool
  /-- Art. 2(2): intends to use the designation 'EuSEF'. -/
  intendsDesignation : Bool
  deriving DecidableEq, Repr

/-- Art. 2: the regime of a manager. -/
inductive Regime where
  /-- Art. 2(1): sub-threshold manager, registered under Art. 15. -/
  | registered
  /-- Art. 2(2): authorised AIFM, funds registered under Art. 15a. -/
  | authorised
  /-- Outside the Regulation. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): the regime applicable to a manager. -/
def Manager.regime (m : Manager) : Regime :=
  if m.authorisedAIFM then
    (if m.managesQualifyingFund && m.intendsDesignation then .authorised else .outside)
  else if decide (m.aum ≤ aumThreshold) && m.establishedInUnion && m.aifmdRegistered &&
      m.managesQualifyingFund then .registered
  else .outside

/-- Art. 2(1)(a): a manager under Art. 2(1) manages at most EUR 500 million. -/
theorem registered_le_threshold (m : Manager) (h : m.regime = .registered) :
    m.aum ≤ aumThreshold := by
  unfold Manager.regime at h
  by_cases ha : m.authorisedAIFM <;> simp [ha] at h
  · split at h <;> simp at h
  · by_cases hq : m.aum ≤ aumThreshold
    · exact hq
    · simp [hq] at h

/-- Art. 2(1)(a): above EUR 500 million, a manager that is not an authorised AIFM is outside. -/
theorem above_threshold_outside (m : Manager) (ha : m.authorisedAIFM = false)
    (h : aumThreshold < m.aum) : m.regime = .outside := by
  have : ¬ m.aum ≤ aumThreshold := by omega
  simp [Manager.regime, ha, this]

/-- Art. 2(2): an authorised AIFM may use the designation whatever its size. -/
theorem authorised_any_size (m : Manager) (ha : m.authorisedAIFM = true)
    (hq : m.managesQualifyingFund = true) (hi : m.intendsDesignation = true) :
    m.regime = .authorised := by
  simp [Manager.regime, ha, hq, hi]

/-- Art. 2(1): the sub-threshold regime is kept by a smaller manager. -/
theorem registered_mono (m : Manager) (h : m.regime = .registered) {a : Nat} (ha : a ≤ m.aum) :
    ({ m with aum := a } : Manager).regime = .registered := by
  have hle := registered_le_threshold m h
  unfold Manager.regime at h ⊢
  by_cases hA : m.authorisedAIFM
  · simp only [hA, ↓reduceIte] at h
    split at h <;> simp at h
  · have h2 : a ≤ aumThreshold := by omega
    simp only [hA, Bool.false_eq_true, ↓reduceIte] at h ⊢
    simp only [decide_eq_true h2, Bool.true_and]
    simp only [decide_eq_true hle, Bool.true_and] at h
    exact h

/-- Art. 2(2) and 2(1): provisions of the Regulation, for the table of Art. 2(2). -/
inductive Provision where
  | art3 | art4 | art4a | art5 | art6 | art7 | art8 | art9 | art10 | art11 | art12 | art13
  /-- Art. 14(1), point numbered 1 for (a) to 13 for (m). -/
  | art14_1 (point : Nat)
  | art15 | art15a | art15b | art16 | art17 | art17a | art18 | art18a | art19 | art20
  /-- Art. 21(1) and (2). -/
  | art21_1_2
  /-- Art. 21(3) first subparagraph. -/
  | art21_3_first
  /-- Art. 21(3) second subparagraph. -/
  | art21_3_second
  | art22 | art22a
  deriving DecidableEq, Repr

/-- Art. 2(2): the provisions that apply to authorised AIFMs using the designation. -/
def appliesToAuthorised : Provision → Bool
  | .art3 | .art4 | .art4a | .art5 | .art6 | .art10 | .art13 => true
  | .art14_1 p => p == 4 || p == 5 || p == 6
  | .art15a | .art15b | .art16 | .art17 | .art17a | .art18 | .art18a | .art19 | .art20 => true
  | .art21_3_second | .art22 | .art22a => true
  | _ => false

/-- Art. 2(2): the own funds of Art. 11, the conduct rules of Art. 7 and the registration of the
    manager under Art. 15 do not apply to authorised AIFMs (they are under Directive 2011/61/EU). -/
theorem authorised_excluded :
    appliesToAuthorised .art7 = false ∧ appliesToAuthorised .art11 = false ∧
      appliesToAuthorised .art15 = false ∧ appliesToAuthorised .art21_3_first = false := by
  decide

/-- Art. 19(1b): provisions whose compliance the authority of the fund supervises for a fund
    managed by an authorised AIFM: Arts. 5 and 6 and points (c) and (i) of Art. 14(1). -/
def fundAuthoritySupervises : List Provision := [.art5, .art6, .art14_1 3, .art14_1 9]

/-- Art. 19(1b) against Art. 2(2) (counterexample): points (c) and (i) of Art. 14(1), which the
    fund's authority supervises, are not among the provisions that Art. 2(2) applies to
    authorised AIFMs. -/
theorem art19_1b_gap :
    fundAuthoritySupervises.filter (fun p => !appliesToAuthorised p) = [.art14_1 3, .art14_1 9] := by
  decide

/-- Art. 2(3): a registered external manager may also manage UCITS, subject to authorisation
    under Directive 2009/65/EC. -/
def mayManageUCITS (external registeredArt15 ucitsAuthorised : Bool) : Bool :=
  external && registeredArt15 && ucitsAuthorised

/-- Art. 3(1), second subparagraph: a fund registered as its own (internal) manager may not be
    registered as external manager of other collective investment undertakings. -/
def mayRegisterAsExternal (registeredAsInternalManager : Bool) : Bool :=
  !registeredAsInternalManager

/-! ## Portfolio composition (Art. 3(1)(b) and Art. 5(1)) -/

/-- Art. 3(1)(b) and Art. 5(1): the portfolio of a fund, amounts in cents. -/
structure Portfolio where
  /-- Aggregate capital contributions and uncalled committed capital. -/
  commitments : Nat
  /-- Art. 3(1)(f): relevant costs borne by investors. -/
  relevantCosts : Nat
  /-- Holdings in cash and cash equivalents. -/
  cash : Nat
  /-- Amounts invested in qualifying investments (Art. 3(1)(e)). -/
  qualifying : Nat
  /-- Amounts used to acquire other assets. -/
  nonQualifying : Nat
  deriving DecidableEq, Repr

/-- Art. 3(1)(b)(i) and (ii), Art. 5(1): amounts investible after relevant costs and cash. -/
def Portfolio.base (p : Portfolio) : Nat := p.commitments - p.relevantCosts - p.cash

/-- Art. 5(1) and Art. 3(1)(b)(ii): at most 30 % of the base in non-qualifying assets. -/
def Portfolio.nonQualifyingOk (p : Portfolio) : Bool := UCITS.withinBp p.nonQualifying 3000 p.base

/-- Art. 3(1)(b)(i): at least 70 % of the base in qualifying investments. -/
def Portfolio.qualifyingTargetMet (p : Portfolio) : Bool :=
  decide (7000 * p.base ≤ p.qualifying * 10000)

/-- Art. 3(1)(b)(i) and Art. 5(1): for a fully invested fund the 70 % and 30 % tests coincide. -/
theorem fully_invested_tests_agree (p : Portfolio) (h : p.qualifying + p.nonQualifying = p.base) :
    p.nonQualifyingOk = true ↔ p.qualifyingTargetMet = true := by
  simp only [Portfolio.nonQualifyingOk, Portfolio.qualifyingTargetMet, UCITS.withinBp,
    decide_eq_true_eq]
  omega

/-- Art. 3(1)(b)(i) and Art. 5(1) (counterexample): a fund 20 % invested, with no other assets,
    meets the 30 % limit but not the 70 % target, which is only an intention within the time
    frame of the fund rules. -/
theorem early_fund_counterexample :
    let p : Portfolio := ⟨eur 1000000, 0, 0, eur 200000, 0⟩
    p.nonQualifyingOk = true ∧ p.qualifyingTargetMet = false := by
  decide

/-- Art. 5(1): reducing the non-qualifying assets keeps the fund within the 30 % limit. -/
theorem nonQualifyingOk_mono (p : Portfolio) (h : p.nonQualifyingOk = true) {n : Nat}
    (hn : n ≤ p.nonQualifying) : ({ p with nonQualifying := n } : Portfolio).nonQualifyingOk = true := by
  have hb : ({ p with nonQualifying := n } : Portfolio).base = p.base := rfl
  unfold Portfolio.nonQualifyingOk at h ⊢
  rw [hb]
  unfold UCITS.withinBp at h ⊢
  rw [decide_eq_true_iff] at h ⊢
  exact Nat.le_trans (Nat.mul_le_mul_right 10000 hn) h

/-- Art. 5(1): cash is not taken into account; holding more cash does not by itself breach the
    limit when the non-qualifying assets stay within 30 % of the reduced base (cash is not a
    non-qualifying asset). -/
theorem cash_not_nonQualifying :
    let p : Portfolio := ⟨eur 1000000, eur 50000, eur 150000, eur 600000, eur 200000⟩
    p.base = eur 800000 ∧ p.nonQualifyingOk = true ∧ p.qualifyingTargetMet = true := by
  decide

/-! ## Qualifying portfolio undertakings (Art. 3(1)(d)) -/

/-- Art. 3(1)(d)(ii): the three ways an undertaking pursues its social objective. -/
inductive ImpactRoute where
  /-- First indent: services or goods generating a social return. -/
  | socialReturn
  /-- Second indent: a method of production embodying the social objective. -/
  | productionMethod
  /-- Third indent: financial support exclusively to social undertakings of the first two indents. -/
  | financesSocialUndertakings
  deriving DecidableEq, Repr

/-- Art. 3(1)(d)(v): where the undertaking is established. -/
inductive Location where
  /-- Established in a Member State. -/
  | memberState
  /-- Established in a third country; `fatfListed` is the FATF non-cooperative listing,
      `agreements` the Member States (numbered) with which it has signed a tax information
      agreement meeting Art. 26 of the OECD Model Tax Convention. -/
  | thirdCountry (fatfListed : Bool) (agreements : List Nat)
  deriving DecidableEq, Repr

/-- Art. 3(1)(d)(v): the location condition, given the home Member State of the manager and the
    Member States where the fund is to be marketed. -/
def Location.ok (home : Nat) (marketedIn : List Nat) : Location → Bool
  | .memberState => true
  | .thirdCountry fatf ag => !fatf && ag.contains home && marketedIn.all (fun m => ag.contains m)

/-- Art. 3(1)(d)(v): a location that is acceptable for a wider marketing list is acceptable for a
    narrower one. -/
theorem Location.ok_of_cons {loc : Location} {home m : Nat} {l : List Nat}
    (h : loc.ok home (m :: l) = true) : loc.ok home l = true := by
  cases loc with
  | memberState => rfl
  | thirdCountry f ag =>
    simp only [Location.ok, List.all_cons, Bool.and_eq_true] at h ⊢
    exact ⟨h.1, h.2.2⟩

/-- Art. 3(1)(d): facts about an undertaking. -/
structure Undertaking where
  /-- Art. 3(1)(d)(i): admitted to trading on a regulated market or MTF when the fund invests. -/
  listedAtInvestment : Bool
  /-- Art. 3(1)(d)(ii): measurable, positive social impacts as primary objective in its statutes. -/
  primarySocialObjective : Bool
  /-- Art. 3(1)(d)(ii): the route through which it pursues that objective, if any. -/
  route : Option ImpactRoute
  /-- Art. 3(1)(d)(iii): profits used primarily to achieve the primary social objective. -/
  profitsPrimarilyForObjective : Bool
  /-- Art. 3(1)(d)(iii): predefined procedures and rules on distributions of profits. -/
  predefinedDistributionRules : Bool
  /-- Art. 3(1)(d)(iv): managed in an accountable and transparent way. -/
  accountableManagement : Bool
  /-- Art. 3(1)(d)(v): place of establishment. -/
  location : Location
  deriving DecidableEq, Repr

/-- Art. 3(1)(d)(i) to (iv): the conditions other than the location. -/
def Undertaking.core (u : Undertaking) : Bool :=
  !u.listedAtInvestment && u.primarySocialObjective && u.route.isSome &&
    u.profitsPrimarilyForObjective && u.predefinedDistributionRules && u.accountableManagement

/-- Art. 3(1)(d): the undertaking is a qualifying portfolio undertaking. -/
def Undertaking.qualifies (u : Undertaking) (home : Nat) (marketedIn : List Nat) : Bool :=
  u.core && u.location.ok home marketedIn

/-- Art. 3(1)(d)(i): an undertaking listed when the fund invests never qualifies. -/
theorem listed_not_qualifying (u : Undertaking) (h : u.listedAtInvestment = true) (home : Nat)
    (l : List Nat) : u.qualifies home l = false := by
  simp [Undertaking.qualifies, Undertaking.core, h]

/-- Art. 3(1)(d)(v): an undertaking of a third country listed by the FATF never qualifies. -/
theorem fatf_listed_excluded (u : Undertaking) (ag : List Nat)
    (h : u.location = .thirdCountry true ag) (home : Nat) (l : List Nat) :
    u.qualifies home l = false := by
  simp [Undertaking.qualifies, h, Location.ok]

/-- Art. 3(1)(d)(v): marketing in one more Member State can only remove eligibility. -/
theorem qualifies_of_cons (u : Undertaking) {home m : Nat} {l : List Nat}
    (h : u.qualifies home (m :: l) = true) : u.qualifies home l = true := by
  simp only [Undertaking.qualifies, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, Location.ok_of_cons h.2⟩

/-! ## Qualifying investments (Art. 3(1)(e)) -/

/-- Art. 3(1)(e): kinds of instruments held by the fund. -/
inductive Instrument where
  /-- Points (i) first and second indents and (v): equity of the undertaking. -/
  | equity
  /-- Point (i) and Art. 3(1)(h): quasi-equity of the undertaking. -/
  | quasiEquity
  /-- Point (i) third indent: equity of an undertaking of which the qualifying portfolio
      undertaking is a majority-owned subsidiary, acquired in exchange for its equity. -/
  | parentEquity (subsidiaryMajorityOwned : Bool)
  /-- Point (ii): securitised and un-securitised debt instruments. -/
  | debt
  /-- Point (iii): units of another fund, with that fund's own holdings in qualifying funds and its
      aggregate capital contributions and uncalled committed capital. -/
  | fundUnits (holdingsInQualifyingFunds aggregate : Nat)
  /-- Point (iv): secured or unsecured loans granted by the fund. -/
  | loan
  /-- Point (v): any other type of participation. -/
  | otherParticipation
  /-- Any other asset. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1)(e): the instrument is a qualifying investment; `issuerQualifies` says that the
    undertaking concerned (the subsidiary in the third indent of point (i)) is a qualifying
    portfolio undertaking; for point (iii) the target must itself be a qualifying fund. -/
def Instrument.qualifying (issuerQualifies : Bool) : Instrument → Bool
  | .equity | .quasiEquity | .debt | .loan | .otherParticipation => issuerQualifies
  | .parentEquity s => issuerQualifies && s
  | .fundUnits h a => issuerQualifies && UCITS.withinBp h 1000 a
  | .other => false

/-- Art. 3(1)(e)(iii) (counterexample): units of a qualifying fund that has itself invested 15 %
    in qualifying funds are not a qualifying investment. -/
theorem fund_of_funds_limit :
    (Instrument.fundUnits (eur 150000) (eur 1000000)).qualifying true = false ∧
      (Instrument.fundUnits (eur 100000) (eur 1000000)).qualifying true = true := by
  decide

/-- Art. 3(1)(e): nothing issued by a non-qualifying undertaking is a qualifying investment. -/
theorem nonQualifying_issuer (i : Instrument) : i.qualifying false = false := by
  cases i <;> rfl

/-! ## Leverage (Art. 5(2) and (3)) -/

/-- Art. 5(2) and (3): the fund-level position, amounts in cents. -/
structure Leverage where
  /-- Art. 3(1)(j): committed capital. -/
  committed : Nat
  /-- Exposure of the fund by any method (borrowing, derivatives, other means). -/
  exposure : Nat
  /-- Uncalled commitments. -/
  uncalled : Nat
  /-- Borrowings, debt obligations issued and guarantees given at fund level. -/
  borrowing : Nat
  deriving DecidableEq, Repr

/-- Art. 5(2) and (3): exposure within committed capital, and borrowing, debt obligations and
    guarantees covered by uncalled commitments. -/
def Leverage.ok (l : Leverage) : Bool :=
  decide (l.exposure ≤ l.committed) && decide (l.borrowing ≤ l.uncalled)

/-- Art. 5(3): once all commitments are called, the fund may not borrow. -/
theorem fully_called_no_borrowing (l : Leverage) (h : l.uncalled = 0) (hok : l.ok = true) :
    l.borrowing = 0 := by
  simp only [Leverage.ok, Bool.and_eq_true, decide_eq_true_eq] at hok
  omega

/-- Art. 5(2): exposure beyond committed capital is never allowed. -/
theorem exposure_bounded (l : Leverage) (hok : l.ok = true) : l.exposure ≤ l.committed := by
  simp only [Leverage.ok, Bool.and_eq_true, decide_eq_true_eq] at hok
  exact hok.1

/-! ## Eligible investors (Art. 6) -/

/-- Art. 6(1): client status under Annex II to Directive 2004/39/EC. -/
inductive ClientStatus where
  /-- Section I of Annex II: professional client per se. -/
  | professionalPerSe
  /-- Section II of Annex II: treated as professional on request. -/
  | professionalOnRequest
  /-- Any other investor. -/
  | retail
  deriving DecidableEq, Repr

/-- Art. 6(1): the investor is a professional client of Section I or Section II. -/
def ClientStatus.professional : ClientStatus → Bool
  | .retail => false
  | _ => true

/-- Art. 6: facts about an investor. -/
structure Investor where
  /-- Art. 6(1): client status. -/
  status : ClientStatus
  /-- Art. 6(1)(a): commitment, in cents. -/
  commitment : Nat
  /-- Art. 6(1)(b): written statement of awareness of the risks, separate from the contract. -/
  separateRiskStatement : Bool
  /-- Art. 6(2): executive, director or employee involved in the management of the manager,
      investing in a fund it manages. -/
  managementInsider : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1)(a): minimum commitment of EUR 100 000. -/
def minimumCommitment : Nat := eur 100000

/-- Art. 6: the fund may be marketed to the investor. -/
def Investor.eligible (i : Investor) : Bool :=
  i.managementInsider || i.status.professional ||
    (decide (minimumCommitment ≤ i.commitment) && i.separateRiskStatement)

/-- Art. 6(1)(a): a retail investor committing less than EUR 100 000 is not eligible. -/
theorem retail_below_minimum (i : Investor) (hs : i.status = .retail)
    (hc : i.commitment < minimumCommitment) (hi : i.managementInsider = false) :
    i.eligible = false := by
  have : ¬ minimumCommitment ≤ i.commitment := by omega
  simp [Investor.eligible, hs, hi, ClientStatus.professional, this]

/-- Art. 6(1)(b) (counterexample): a EUR 1 million commitment without the separate written
    statement does not make a retail investor eligible. -/
theorem statement_required :
    (⟨.retail, eur 1000000, false, false⟩ : Investor).eligible = false := by decide

/-- Art. 6(1)(a): a larger commitment keeps an investor eligible. -/
theorem eligible_mono (i : Investor) (h : i.eligible = true) {c : Nat} (hc : i.commitment ≤ c) :
    ({ i with commitment := c } : Investor).eligible = true := by
  simp only [Investor.eligible, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with (h | h) | ⟨h1, h2⟩
  · exact Or.inl (Or.inl h)
  · exact Or.inl (Or.inr h)
  · exact Or.inr ⟨Nat.le_trans h1 hc, h2⟩

/-- Art. 6(2): the manager's own staff may always invest in the funds it manages. -/
theorem insider_eligible (i : Investor) (h : i.managementInsider = true) : i.eligible = true := by
  simp [Investor.eligible, h]

/-- Art. 6(1): non-vacuity, a retail investor committing exactly EUR 100 000 with the statement
    is eligible. -/
theorem minimum_exact : (⟨.retail, eur 100000, true, false⟩ : Investor).eligible = true := by
  decide

/-! ## Own funds (Art. 11, managers under Art. 2(1)) -/

/-- Art. 11(2): initial capital of EUR 50 000. -/
def initialCapital : Nat := eur 50000

/-- Art. 11(4): additional own funds, 0,02 % of the value of the funds above EUR 250 000 000,
    rounded up to the cent (same formula as Art. 7(1)(a)(i) UCITS, reused). -/
def additionalOwnFunds (value : Nat) : Nat := UCITS.additionalOwnFunds value

/-- Art. 11(5): part of the additional amount that a guarantee `g` may replace, at most 50 %. -/
def guaranteeRelief (value g : Nat) : Nat := min g (additionalOwnFunds value / 2)

/-- Art. 11(2), (4) and (5): own funds required besides the overheads test. -/
def capitalRequirement (value g : Nat) : Nat :=
  initialCapital + additionalOwnFunds value - guaranteeRelief value g

/-- Art. 11(2) to (5): own funds `ownFunds` are sufficient, given the fixed overheads of the
    preceding year (or of the business plan), the value of the funds managed and a guarantee. -/
def ownFundsOk (ownFunds overheads value g : Nat) : Bool :=
  decide (overheads ≤ 8 * ownFunds) && decide (capitalRequirement value g ≤ ownFunds)

/-- Art. 11(4): no additional amount up to EUR 250 million. -/
theorem additional_zero {v : Nat} (h : v ≤ UCITS.portfolioThreshold) : additionalOwnFunds v = 0 := by
  simp [additionalOwnFunds, UCITS.additionalOwnFunds, Nat.sub_eq_zero_of_le h]

/-- Art. 11(4): the additional amount grows with the value of the funds. -/
theorem additional_mono {p q : Nat} (h : p ≤ q) : additionalOwnFunds p ≤ additionalOwnFunds q :=
  UCITS.additionalOwnFunds_mono h

/-- Art. 11(4) (counterexample to the AIFMD and UCITS caps): with EUR 100 billion of funds the
    additional amount exceeds EUR 10 million, since the Regulation sets no cap. -/
theorem no_cap : eur 10000000 < additionalOwnFunds (eur 100000000000) := by decide

/-- Art. 11(2) and (5): the requirement never falls below the initial capital. -/
theorem initial_le_requirement (v g : Nat) : initialCapital ≤ capitalRequirement v g := by
  unfold capitalRequirement guaranteeRelief
  have := Nat.min_le_right g (additionalOwnFunds v / 2)
  have := Nat.div_le_self (additionalOwnFunds v) 2
  omega

/-- Art. 11(5): the guarantee relief is at most half of the additional amount. -/
theorem guaranteeRelief_le_half (v g : Nat) : 2 * guaranteeRelief v g ≤ additionalOwnFunds v := by
  unfold guaranteeRelief
  have := Nat.min_le_right g (additionalOwnFunds v / 2)
  have := Nat.div_mul_le_self (additionalOwnFunds v) 2
  omega

/-- Art. 11(3): more own funds never make a compliant manager non-compliant. -/
theorem ownFundsOk_mono {o o' ov v g : Nat} (h : ownFundsOk o ov v g = true) (ho : o ≤ o') :
    ownFundsOk o' ov v g = true := by
  simp only [ownFundsOk, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-! ## Annual report and information to investors (Arts. 13 and 14) -/

/-- Art. 13(1): last day to make the annual report available, six months after the end of the
    financial year (Reg 1182/71). -/
def annualReportDeadline (hol : List Date) (yearEnd : Date) : Nat :=
  periodEnd hol yearEnd (.months 6)

/-- Art. 13(1): the deadline falls on a working day. -/
theorem annualReportDeadline_isWorking (hol : List Date) (y : Date) :
    isWorkingDay hol (annualReportDeadline hol y) = true :=
  periodEnd_isWorking hol y _

/-- Art. 13(1) and (2): content of the annual report. -/
structure AnnualReport where
  /-- Art. 13(1): portfolio composition and activities of the previous year. -/
  compositionAndActivities : Bool
  /-- Art. 13(1): audited financial accounts. -/
  auditedAccounts : Bool
  /-- Art. 13(2)(a): overall social outcomes and measurement method. -/
  socialOutcomes : Bool
  /-- Art. 13(2)(b): divestments in qualifying portfolio undertakings. -/
  divestmentsQualifying : Bool
  /-- Art. 13(2)(c): divestments of other assets, against the Art. 14(1)(f) criteria. -/
  divestmentsOther : Bool
  /-- Art. 13(2)(d): activities of the manager under Art. 14(1)(l). -/
  supportActivities : Bool
  /-- Art. 13(2)(e): nature, value and purpose of non-qualifying investments. -/
  nonQualifyingInvestments : Bool
  /-- Art. 13(2)(f): environmental and climate-related risks. -/
  climateRisks : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1) and (2): the report has the required content. -/
def AnnualReport.complete (r : AnnualReport) : Bool :=
  r.compositionAndActivities && r.auditedAccounts && r.socialOutcomes && r.divestmentsQualifying &&
    r.divestmentsOther && r.supportActivities && r.nonQualifyingInvestments && r.climateRisks

/-- Art. 14(1): items of information to investors, points (a) to (m). -/
inductive InfoItem where
  | identity | ownFunds | strategy | socialImpactTargeted | impactMethodology | otherAssets
  | riskProfile | valuation | remuneration | costs | performance | supportServices
  | strategyChange
  deriving DecidableEq, Repr

/-- Art. 14(1): the thirteen items, points (a) to (m). -/
def allInfo : List InfoItem :=
  [.identity, .ownFunds, .strategy, .socialImpactTargeted, .impactMethodology, .otherAssets,
    .riskProfile, .valuation, .remuneration, .costs, .performance, .supportServices,
    .strategyChange]

/-- Art. 14(1) and Art. 2(2): the items due by a manager of the given regime; an authorised AIFM
    owes only points (d), (e) and (f) under this Regulation. -/
def requiredInfo : Regime → List InfoItem
  | .registered => allInfo
  | .authorised => [.socialImpactTargeted, .impactMethodology, .otherAssets]
  | .outside => []

/-- Art. 14(1): the items missing from the information given. -/
def missingInfo (r : Regime) (provided : List InfoItem) : List InfoItem :=
  (requiredInfo r).filter (fun x => !provided.contains x)

/-- Art. 14(1): thirteen items. -/
theorem allInfo_length : allInfo.length = 13 := rfl

/-- Art. 2(2) and Art. 14(1): the items due by an authorised AIFM are among the full list. -/
theorem authorised_info_sub (x : InfoItem) (h : x ∈ requiredInfo .authorised) : x ∈ allInfo := by
  simp [requiredInfo] at h
  rcases h with h | h | h <;> subst h <;> decide

/-! ## Registration (Arts. 15, 15a and 15b) -/

/-- Art. 15(1) and (2): the manager's application. -/
structure Application where
  /-- Art. 15(1)(a): identity of the persons effectively conducting the business. -/
  personsIdentified : Bool
  /-- Art. 15(1)(b): identity and investment strategies of the funds to be marketed. -/
  fundsIdentified : Bool
  /-- Art. 15(1)(c): arrangements for complying with Chapter II. -/
  arrangementsDescribed : Bool
  /-- Art. 15(1)(d): Member States of intended marketing (numbered). -/
  memberStates : List Nat
  /-- Art. 15(2)(a): good repute and experience of those persons. -/
  goodRepute : Bool
  /-- Art. 15(2)(c): the arrangements are suitable. -/
  arrangementsSuitable : Bool
  deriving DecidableEq, Repr

/-- Art. 15(2)(b): the information of Art. 15(1) is complete. -/
def Application.complete (a : Application) : Bool :=
  a.personsIdentified && a.fundsIdentified && a.arrangementsDescribed

/-- Art. 15(2): the authority registers the manager only if all three conditions are met. -/
def Application.registrable (a : Application) : Bool :=
  a.goodRepute && a.complete && a.arrangementsSuitable

/-- Art. 15(2)(a): without good repute there is no registration. -/
theorem no_repute_no_registration (a : Application) (h : a.goodRepute = false) :
    a.registrable = false := by
  simp [Application.registrable, h]

/-- Art. 15(4): last day to inform the manager of the registration decision, two months after all
    the information is provided (Reg 1182/71). -/
def registrationDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.months 2)

/-- Art. 15(4): the deadline falls on a working day. -/
theorem registrationDeadline_isWorking (hol : List Date) (c : Date) :
    isWorkingDay hol (registrationDeadline hol c) = true :=
  periodEnd_isWorking hol c _

/-- Art. 15(4): the deadline is no earlier than two calendar months. -/
theorem registrationDeadline_after (hol : List Date) (c : Date) :
    (c.addMonths 2).toDays ≤ registrationDeadline hol c :=
  lastDay_le_periodEnd hol c (.months 2)

/-- Art. 15(4): a later complete application never has an earlier deadline. -/
theorem registrationDeadline_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (hol : List Date) : registrationDeadline hol a ≤ registrationDeadline hol b :=
  periodEnd_mono ha hb h hol _

/-- Art. 15(6): last day for the authority to restrict or reject material changes, one month from
    receipt of the notification, extended by `ext` months (at most one). -/
def changeDeadline (hol : List Date) (received : Date) (ext : Nat) : Nat :=
  periodEnd hol received (.months (1 + min ext 1))

/-- Art. 15(6): the extension is capped at one month. -/
theorem changeDeadline_cap (hol : List Date) (r : Date) {e : Nat} (h : 1 ≤ e) :
    changeDeadline hol r e = changeDeadline hol r 1 := by
  unfold changeDeadline
  have : min e 1 = 1 := by omega
  rw [this]
  rfl

/-- Art. 15(6): the changes may be implemented on day `d` if the authority has not opposed them
    and the assessment period has ended. -/
def mayImplementChange (hol : List Date) (received : Date) (ext : Nat) (opposed : Bool)
    (d : Date) : Bool :=
  !opposed && decide (changeDeadline hol received ext < d.toDays)

/-- Art. 15a(2): an authorised AIFM's application for the registration of a fund. -/
structure FundApplication where
  /-- Art. 15a(2)(a): rules or instruments of incorporation of the fund. -/
  rules : Bool
  /-- Art. 15a(2)(b): identity of the depositary. -/
  depositary : Bool
  /-- Art. 15a(2)(c): the information of Art. 15(1), with the conditions of Art. 15(2). -/
  manager : Application
  /-- Art. 15a(2)(d): Member States where funds are or will be established. -/
  establishedIn : List Nat
  deriving DecidableEq, Repr

/-- Art. 15a(5): the fund is registered if the documentation is there and the manager meets the
    conditions of Art. 15(2). -/
def FundApplication.registrable (f : FundApplication) : Bool :=
  f.rules && f.depositary && f.manager.registrable

/-- Art. 15a(3): last day for the home authority to answer the fund authority, one month from
    receipt of the request. -/
def homeAnswerDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 1)

/-- Art. 15a(6): last day to inform the manager whether the fund is registered, two months after
    all the documentation is provided. -/
def fundRegistrationDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.months 2)

/-- Arts. 15(4) and 15a(6): the two registration deadlines are the same. -/
theorem fund_and_manager_deadlines (hol : List Date) (c : Date) :
    fundRegistrationDeadline hol c = registrationDeadline hol c := rfl

/-- Art. 15b: state of a registration procedure. -/
inductive Outcome where
  | registered
  | refused
  | pending
  deriving DecidableEq, Repr

/-- Art. 15b: a right of appeal exists on day `d` against a refusal, or where no decision has been
    taken within two months of the complete information. -/
def appealAvailable (hol : List Date) (complete d : Date) : Outcome → Bool
  | .refused => true
  | .registered => false
  | .pending => decide (registrationDeadline hol complete < d.toDays)

/-- Art. 15b: no appeal for silence before the two months have run. -/
theorem no_silence_appeal_early (hol : List Date) (c d : Date)
    (h : d.toDays ≤ registrationDeadline hol c) : appealAvailable hol c d .pending = false := by
  simp only [appealAvailable, decide_eq_false_iff_not]
  omega

/-! ## Marketing passport (Arts. 4, 15(3), 16, 17, 19 and 22) -/

/-- Art. 16: the manager must inform the home authority before marketing fund `fund` in Member
    State `ms`, given the funds and Member States already notified. -/
def notificationNeeded (notifiedFunds notifiedStates : List Nat) (fund ms : Nat) : Bool :=
  !notifiedFunds.contains fund || !notifiedStates.contains ms

/-- Art. 16(b): a Member State already on the list needs no new notification for a notified fund. -/
theorem listed_no_notification (fs ss : List Nat) (f m : Nat) (hf : fs.contains f = true)
    (hs : ss.contains m = true) : notificationNeeded fs ss f m = false := by
  unfold notificationNeeded
  rw [hf, hs]
  rfl

/-- Arts. 17(2) and 19(3): measures a host Member State might take. -/
inductive HostMeasure where
  | fee
  | priorApproval
  | additionalRequirement
  /-- Art. 19(3): measures to protect investors, including a marketing ban. -/
  | protectiveMeasure
  deriving DecidableEq, Repr

/-- Arts. 17(2) and 19(3): the host Member State may take the measure; only protective measures,
    after persistent clear breaches and after informing the home authority. -/
def hostMayImpose (persistentClearBreach homeInformed : Bool) : HostMeasure → Bool
  | .protectiveMeasure => persistentClearBreach && homeInformed
  | _ => false

/-- Art. 17(2): fees, prior approval and additional requirements are never allowed. -/
theorem no_host_fees (p i : Bool) :
    hostMayImpose p i .fee = false ∧ hostMayImpose p i .priorApproval = false ∧
      hostMayImpose p i .additionalRequirement = false := ⟨rfl, rfl, rfl⟩

/-- Arts. 4, 15(3), 15a(7) and 22(4): the marketing status of a fund. -/
structure Status where
  /-- Art. 2: regime of the manager. -/
  regime : Regime
  /-- Art. 15: the manager is registered. -/
  managerRegistered : Bool
  /-- Art. 15a: the fund is registered. -/
  fundRegistered : Bool
  /-- Art. 3(1)(b)(iii): the fund is established in a Member State. -/
  fundInMemberState : Bool
  /-- Art. 22(2)(b): date of a decision prohibiting the designation, if any. -/
  prohibitedOn : Option Date
  deriving DecidableEq, Repr

/-- Arts. 4, 15(3), 15a(7), 22(1)(c), (d) and 22(4): the fund may be marketed as 'EuSEF' across
    the Union on day `d`. -/
def Status.mayMarket (s : Status) (d : Date) : Bool :=
  let reg := match s.regime with
    | .registered => s.managerRegistered
    | .authorised => s.fundRegistered
    | .outside => false
  reg && s.fundInMemberState &&
    (match s.prohibitedOn with
     | none => true
     | some p => decide (d < p))

/-- Art. 22(4): from the date of the prohibition decision, marketing as 'EuSEF' is over. -/
theorem prohibited_no_marketing (s : Status) (p d : Date) (hp : s.prohibitedOn = some p)
    (h : p ≤ d) : s.mayMarket d = false := by
  have : ¬ d < p := fun h' => absurd (Nat.lt_of_lt_of_le h' h) (Nat.lt_irrefl _)
  simp [Status.mayMarket, hp, this]

/-- Art. 22(1)(d): a fund established outside the Union may not use the designation. -/
theorem third_country_fund_no_marketing (s : Status) (h : s.fundInMemberState = false) (d : Date) :
    s.mayMarket d = false := by
  simp [Status.mayMarket, h]

/-- Art. 22(1): the breaches that call for measures. -/
inductive Breach where
  /-- Point (a): portfolio composition, Art. 5. -/
  | portfolio
  /-- Point (b): marketing to non-eligible investors, Art. 6. -/
  | ineligibleInvestors
  /-- Point (c): designation used without registration under Art. 15 or 15a. -/
  | unregistered
  /-- Point (d): fund not established in a Member State. -/
  | fundOutsideUnion
  /-- Point (e): registration obtained through false statements. -/
  | falseStatements
  /-- Point (f): Art. 7(a). -/
  | dishonesty
  /-- Point (g): Art. 7(b). -/
  | noMalpracticePolicies
  /-- Point (h): Art. 13, relevant only if `repeated`. -/
  | annualReport (repeated : Bool)
  /-- Point (i): Art. 14, relevant only if `repeated`. -/
  | investorInformation (repeated : Bool)
  deriving DecidableEq, Repr

/-- Art. 22(1): the breach triggers the measures of Art. 22(2). -/
def Breach.triggers : Breach → Bool
  | .annualReport r => r
  | .investorInformation r => r
  | _ => true

/-- Art. 22(2): measures of the competent authority. -/
inductive Measure where
  /-- Point (a): measures to ensure compliance. -/
  | ensureCompliance
  /-- Point (b): prohibition of the designation and removal from the register. -/
  | prohibitAndRemove
  deriving DecidableEq, Repr

/-- Art. 22(2): the measures available for a breach, applied "as appropriate". -/
def measuresAvailable (b : Breach) : List Measure :=
  if b.triggers then [.ensureCompliance, .prohibitAndRemove] else []

/-- Art. 22(1)(h): a single failure on the annual report does not trigger Art. 22. -/
theorem single_report_failure : measuresAvailable (.annualReport false) = [] := rfl

/-- Art. 22(1)(b): marketing to ineligible investors can lead to removal from the register. -/
theorem ineligible_can_remove : Measure.prohibitAndRemove ∈ measuresAvailable .ineligibleInvestors := by
  decide

/-! ## Pre-marketing (Art. 4a) -/

/-- Art. 4a(1): content of the information presented in pre-marketing. -/
structure PreMarketing where
  /-- Point (a): sufficient to allow investors to commit. -/
  sufficientToCommit : Bool
  /-- Point (b): subscription forms or similar documents, draft or final. -/
  subscriptionForms : Bool
  /-- Point (c): final constitutional or offering documents of a not-yet-established fund. -/
  finalDocuments : Bool
  /-- Second subparagraph: a draft prospectus or offering document is provided. -/
  draftProvided : Bool
  /-- Second subparagraph: the draft is sufficient to take an investment decision. -/
  draftSufficient : Bool
  /-- Second subparagraph (a) and (b): the draft carries both statements. -/
  draftStatements : Bool
  deriving DecidableEq, Repr

/-- Art. 4a(1): the communication is allowed pre-marketing. -/
def PreMarketing.allowed (p : PreMarketing) : Bool :=
  !p.sufficientToCommit && !p.subscriptionForms && !p.finalDocuments &&
    (!p.draftProvided || (!p.draftSufficient && p.draftStatements))

/-- Art. 4a(1)(b): a draft subscription form is never pre-marketing. -/
theorem draft_forms_not_allowed (p : PreMarketing) (h : p.subscriptionForms = true) :
    p.allowed = false := by
  simp [PreMarketing.allowed, h]

/-- Art. 4a(4): last day to send the informal letter, two weeks after pre-marketing began. -/
def letterDeadline (hol : List Date) (start : Date) : Nat := periodEnd hol start (.weeks 2)

/-- Art. 4a(4): at least fourteen days. -/
theorem letterDeadline_after (hol : List Date) (s : Date) : s.toDays + 14 ≤ letterDeadline hol s := by
  have := lastDay_le_periodEnd hol s (.weeks 2)
  simpa [Period.lastDay, letterDeadline] using this

/-- Art. 4a(3) second subparagraph: a subscription by a professional investor on day `sub` within
    18 months of the start of pre-marketing is the result of marketing. -/
def deemedMarketing (start sub : Date) (professional : Bool) : Bool :=
  professional && decide (start ≤ sub) && decide (sub.toDays ≤ (start.addMonths 18).toDays)

/-- Art. 4a(5): third parties that may pre-market on behalf of a manager. -/
inductive ThirdParty where
  | investmentFirm | creditInstitution | ucitsManagementCompany | aifm | tiedAgent | other
  deriving DecidableEq, Repr

/-- Art. 4a(5): the third party may engage in pre-marketing. -/
def ThirdParty.mayPreMarket : ThirdParty → Bool
  | .other => false
  | _ => true

end EuLaw.Finance.EuSEF
