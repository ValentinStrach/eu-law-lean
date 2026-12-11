import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Finance.Markets

/-!
# UCITS Directive 2009/65/EC (partial)

Directive 2009/65/EC of the European Parliament and of the Council of 13 July 2009 on the
coordination of laws, regulations and administrative provisions relating to undertakings for
collective investment in transferable securities (UCITS) (recast), OJ L 302, 17.11.2009, p. 32,
ELI http://data.europa.eu/eli/dir/2009/65/oj.

## Version used

Consolidated version 02009L0065-20260416 (CELLAR), which incorporates M1 2010/78, M2 2011/61,
M3 2013/14, M4 2014/91, M5 Regulation 2017/2402, M6 2019/1160, M7 2019/2034, M8 2019/2162,
M9 2021/2261, M10 2022/2556, M11 2023/2864, M12 Directive (EU) 2024/927 (liquidity management
tools, delegation, loan origination by AIFs) and M13 Directive (EU) 2024/2994 (derivatives not
centrally cleared, EMIR 3 package). No amending act later than the consolidated version is
recorded by CELLAR. The text as consolidated on 16 April 2026 is the text applicable on
11 December 2026.

Directive (EU) 2024/927: the consolidation date 16 April 2026 is the date from which the
Member States apply its UCITS provisions (Arts. 18a, 84 and Annex IIA as amended). This is an
inference from the consolidation date and from the text present in it; Art. 3 of 2024/927 was
not read in this run (see Assumptions). The model puts the Art. 18a rules behind the date
switch `lmtRulesApply`.

## Checked figures and rules

* Art. 5(4): the applicant is informed within two months of a complete application whether
  the UCITS is authorised.
* Art. 7(1)(a): initial capital EUR 125 000; above EUR 250 000 000 of portfolios, additional
  own funds of 0,02 % of the excess; initial capital plus additional amount capped at
  EUR 10 000 000; (iii) own funds never below the amount of Art. 13 of Regulation (EU)
  2019/2033; last subparagraph: up to 50 % of the additional amount may be covered by a
  guarantee.
* Art. 7(1)(b): at least two natural persons, of good repute and experienced, domiciled in the
  Union; (d) head office and registered office in the same Member State.
* Art. 7(3): decision within six months of a complete application; Art. 7(5)(a): authorisation
  not used within 12 months, or activity ceased more than six months previously.
* Art. 18a(2): at least two liquidity management tools from Annex IIA points 2 to 8, not only
  points 5 and 6; one is enough for a money market fund; redemption in kind (point 8) only for
  professional investors and pro rata, unless the UCITS is marketed only to professional
  investors or is an index-tracking ETF.
* Art. 50(1)(e)(iv): a target fund may invest at most 10 % in other funds; Art. 50(2): at most
  10 % in other transferable securities and money market instruments, no precious metals.
* Art. 52(1): 5 % per issuer in transferable securities and money market instruments, 20 % in
  deposits with the same body; risk exposure to a counterparty in a derivative not centrally
  cleared 10 % (credit institution of Art. 50(1)(f)) or 5 %.
* Art. 52(2): the 5 % limit may be raised to 10 %, the total in issuers above 5 % being at most
  40 %; combined limit of 20 % per body (securities, deposits, uncleared derivatives).
* Art. 52(3): 35 % for securities issued or guaranteed by a Member State, its local
  authorities, a third country or a public international body.
* Art. 52(4): 25 % for covered bonds (and bonds issued before 8 July 2022 meeting the former
  requirements); if more than 5 % per issuer, total at most 80 %.
* Art. 52(5): paragraphs 3 and 4 securities excluded from the 40 % bucket; overall 35 % per
  body; a group is a single body; optional 20 % group limit.
* Art. 53: index-tracking UCITS 20 %, up to 35 % for a single issuer in exceptional market
  conditions.
* Art. 54: up to 100 % in public debt, at least six different issues, at most 30 % per issue.
* Art. 55: 10 % per fund (Member States may raise to 20 %), 30 % in aggregate in non-UCITS
  funds.
* Art. 56(2): at most 10 % of non-voting shares, debt securities or money market instruments of
  an issuer and 25 % of the units of a single fund.
* Art. 57(1): Member States may allow a newly authorised UCITS to derogate from Arts. 52 to 55
  for six months after authorisation; Art. 57(3): segregated side-pocket assets may be
  excluded.
* Art. 83: no borrowing, except (Member State option) temporary borrowing up to 10 % and, for an
  investment company, borrowing for essential immovable property up to 10 %, at most 15 % in
  total; back-to-back loans for foreign currency are not borrowing.
* Art. 84(3): notification without delay of activation of Annex IIA point 1 and of points 2 to 8
  outside the ordinary course of business; point 9 notified a reasonable time before.
* Art. 93(3): the home authority transmits the complete documentation to the host authority
  within 10 working days of receipt; Art. 93(8): changes notified at least one month before
  implementation, objection within 15 working days.

## Not modelled

Chapters on depositaries (Arts. 22 to 26b), mergers (Arts. 37 to 48), master-feeder
structures (Arts. 58 to 67), disclosure and key information (Arts. 68 to 82b), management
company passport (Arts. 16 to 21), supervision and penalties (Arts. 97 to 110a), remuneration,
delegation details (Art. 13), Annex IIA tool characteristics, Art. 51 risk management beyond
the 52 limits, Art. 56(1) significant influence, Art. 56(3) waivers.

## Assumptions

* Amounts in euro cents; limits in basis points, tested by exact cross-multiplication.
* Member State options are parameters (`Options`); `Options.Valid` checks they stay within the
  maxima of the Directive.
* The 20 % combined limit of Art. 52(2) binds bodies under the ordinary 5 % or 10 % regime; for
  issuers under Art. 52(3) or (4) the combined ceiling is the 35 % of Art. 52(5).
* Bodies of the same group are already aggregated into one `Body` (Art. 52(5) third
  subparagraph); the optional 20 % group limit is a separate check.
* The additional own funds of Art. 7(1)(a)(i) are rounded up to the cent.
* Annex IIA was not in the text extracted for this run; its tools are identified by point
  number (1 to 9) only, using what Arts. 18a and 84 say about points 1, 5, 6, 8 and 9.
* A money market fund using the derogation of Art. 18a(2) second subparagraph may select any
  single tool from points 2 to 8; with two or more tools the "not only 5 and 6" rule applies.
* Directive (EU) 2024/927 applies from 16 April 2026 (consolidation date; not read in its own
  Art. 3); no transitional period for existing UCITS is modelled.
-/

namespace EuLaw.Finance.UCITS

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Units and percentages -/

/-- Helper for Art. 7(1)(a): euro amount in cents. -/
def eur (n : Nat) : Nat := n * 100

/-- Helper for Arts. 50 to 55 and 83: `amount` is at most `bp` basis points of `total`. -/
def withinBp (amount bp total : Nat) : Bool := decide (amount * 10000 ≤ bp * total)

/-- Helper for Art. 52(2) and (4): `amount` is strictly more than `bp` basis points of `total`. -/
def aboveBp (amount bp total : Nat) : Bool := decide (bp * total < amount * 10000)

/-- Helper for Arts. 52 and 55: sum of a list of amounts. -/
def sumNat : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumNat xs

/-! ## Dates -/

/-- Arts. 18a and 84 as amended by Directive (EU) 2024/927 (M12): date from which they apply
    (Assumptions). -/
def amend2024_927Applies : Date := ⟨2026, 4, 16⟩

/-- Art. 18a as inserted by Directive (EU) 2024/927: the liquidity management tool rules apply
    on day `d`. -/
def lmtRulesApply (d : Date) : Bool := decide (amend2024_927Applies ≤ d)

/-! ## Authorisation (Arts. 5 and 7) -/

/-- Art. 5(4) second subparagraph: last day for informing the applicant of the decision on the
    authorisation of a UCITS, two months from the complete application (Reg 1182/71). -/
def ucitsDecisionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.months 2)

/-- Art. 7(3): last day for the decision on the authorisation of a management company, six
    months from the complete application (Reg 1182/71). -/
def mgmtCoDecisionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.months 6)

/-- Art. 5(4): the UCITS decision deadline falls on a working day. -/
theorem ucitsDecisionDeadline_isWorking (hol : List Date) (c : Date) :
    isWorkingDay hol (ucitsDecisionDeadline hol c) = true :=
  periodEnd_isWorking hol c _

/-- Art. 7(3): the management company deadline is no earlier than six calendar months. -/
theorem mgmtCoDecisionDeadline_after (hol : List Date) (c : Date) :
    (c.addMonths 6).toDays ≤ mgmtCoDecisionDeadline hol c :=
  lastDay_le_periodEnd hol c (.months 6)

/-- Art. 7(1)(a): initial capital, EUR 125 000. -/
def baseCapital : Nat := eur 125000

/-- Art. 7(1)(a)(i): value of portfolios above which additional own funds are due,
    EUR 250 000 000. -/
def portfolioThreshold : Nat := eur 250000000

/-- Art. 7(1)(a)(i): cap on initial capital plus additional amount, EUR 10 000 000. -/
def capitalCap : Nat := eur 10000000

/-- Art. 7(1)(a)(i): additional own funds, 0,02 % (1/5000) of the portfolios in excess of
    EUR 250 000 000, rounded up to the cent. -/
def additionalOwnFunds (portfolio : Nat) : Nat :=
  (portfolio - portfolioThreshold + 4999) / 5000

/-- Art. 7(1)(a) and (i): required initial capital plus additional amount, capped at
    EUR 10 000 000. -/
def capitalRequirement (portfolio : Nat) : Nat :=
  min capitalCap (baseCapital + additionalOwnFunds portfolio)

/-- Art. 7(1)(a)(iii): own funds never below the amount under Art. 13 of Regulation (EU)
    2019/2033 (`ifrFloor`, an input), whatever the capped amount. -/
def ownFundsRequirement (portfolio ifrFloor : Nat) : Nat :=
  max (capitalRequirement portfolio) ifrFloor

/-- Art. 7(1) last subparagraph: part of the additional amount that a guarantee `g` may replace,
    at most 50 % of the additional amount (after the cap). -/
def guaranteeRelief (portfolio g : Nat) : Nat :=
  min g ((capitalRequirement portfolio - baseCapital) / 2)

/-- Art. 7(1)(a): the additional amount grows with the value of the portfolios. -/
theorem additionalOwnFunds_mono {p q : Nat} (h : p ≤ q) :
    additionalOwnFunds p ≤ additionalOwnFunds q := by
  unfold additionalOwnFunds
  apply Nat.div_le_div_right
  omega

/-- Art. 7(1)(a): the capital requirement is monotone in the value of the portfolios. -/
theorem capitalRequirement_mono {p q : Nat} (h : p ≤ q) :
    capitalRequirement p ≤ capitalRequirement q := by
  have := additionalOwnFunds_mono h
  unfold capitalRequirement
  omega

/-- Art. 7(1)(a)(i): the capital requirement never exceeds EUR 10 000 000. -/
theorem capitalRequirement_le_cap (p : Nat) : capitalRequirement p ≤ capitalCap := by
  unfold capitalRequirement
  omega

/-- Art. 7(1)(a): the capital requirement is at least EUR 125 000. -/
theorem baseCapital_le_capitalRequirement (p : Nat) : baseCapital ≤ capitalRequirement p := by
  unfold capitalRequirement capitalCap baseCapital eur
  omega

/-- Art. 7(1)(a): up to EUR 250 000 000 of portfolios, only the initial capital is due. -/
theorem capitalRequirement_of_le {p : Nat} (h : p ≤ portfolioThreshold) :
    capitalRequirement p = baseCapital := by
  unfold capitalRequirement additionalOwnFunds
  have : p - portfolioThreshold = 0 := by omega
  rw [this]
  decide

/-- Art. 7(1)(a)(i): the cap is reached exactly at EUR 49 625 000 000 of portfolios. -/
theorem capitalRequirement_cap_point : capitalRequirement (eur 49625000000) = capitalCap := by
  decide

/-- Art. 7(1)(a)(i): from EUR 49 625 000 000 of portfolios the requirement is the cap. -/
theorem capitalRequirement_eq_cap {p : Nat} (h : eur 49625000000 ≤ p) :
    capitalRequirement p = capitalCap :=
  Nat.le_antisymm (capitalRequirement_le_cap p)
    (capitalRequirement_cap_point ▸ capitalRequirement_mono h)

/-- Art. 7(1)(a)(iii): the floor of Regulation (EU) 2019/2033 can exceed the EUR 10 000 000
    cap: the cap limits only initial capital plus additional amount. -/
theorem ownFunds_floor_beyond_cap :
    capitalCap < ownFundsRequirement (eur 100000000000) (eur 12000000) := by decide

/-- Art. 7(1) last subparagraph: the guarantee covers at most half of the additional amount. -/
theorem guaranteeRelief_le_half (p g : Nat) :
    2 * guaranteeRelief p g ≤ capitalRequirement p - baseCapital := by
  unfold guaranteeRelief
  omega

/-- Art. 7(1)(b) to (d): the qualitative conditions for authorising a management company, as
    Boolean inputs. -/
structure MgmtCoApplication where
  /-- Value of the portfolios deemed those of the company, Art. 7(1)(a)(ii), in cents. -/
  portfolios : Nat
  /-- Own funds held, in cents. -/
  ownFunds : Nat
  /-- Amount under Art. 13 of Regulation (EU) 2019/2033, in cents. -/
  ifrFloor : Nat
  /-- Guarantee from a credit institution or insurer, Art. 7(1) last subparagraph, in cents. -/
  guarantee : Nat := 0
  /-- Member State allows the guarantee option. -/
  guaranteeOption : Bool := false
  /-- Number of natural persons of good repute and experience, full-time, domiciled in the
      Union, who decide the conduct of the business, Art. 7(1)(b). -/
  qualifiedDirectors : Nat
  /-- Programme of activity provided, Art. 7(1)(c). -/
  programme : Bool
  /-- Head office and registered office in the same Member State, Art. 7(1)(d). -/
  sameMemberState : Bool
  /-- Delegation information provided, Art. 7(1)(e). -/
  delegationInfo : Bool
  /-- Close links do not prevent supervision, Art. 7(2). -/
  closeLinksOk : Bool := true

/-- Art. 7(1) and (2): the conditions for authorising a management company are met. -/
def MgmtCoApplication.authorisable (a : MgmtCoApplication) : Bool :=
  let relief := if a.guaranteeOption then guaranteeRelief a.portfolios a.guarantee else 0
  decide (max (capitalRequirement a.portfolios - relief) a.ifrFloor ≤ a.ownFunds) &&
  decide (2 ≤ a.qualifiedDirectors) && a.programme && a.sameMemberState && a.delegationInfo &&
  a.closeLinksOk

/-- Art. 7(1)(b): a company run by a single person cannot be authorised. -/
theorem single_director_refused (a : MgmtCoApplication) (h : a.qualifiedDirectors < 2) :
    a.authorisable = false := by
  unfold MgmtCoApplication.authorisable
  have : decide (2 ≤ a.qualifiedDirectors) = false := by simp; omega
  simp [this]

/-- Art. 7(5)(a): the authorisation may be withdrawn on day `today` if it was not used within
    12 months of `granted`, or if the activity ceased (on `ceased`) more than six months
    previously. -/
def withdrawableForNonUse (granted today : Date) (used : Bool) (ceased : Option Date) : Bool :=
  (!used && decide (granted.addMonths 12 < today)) ||
  match ceased with
  | some c => decide (c.addMonths 6 < today)
  | none => false

/-! ## Member State options for the investment limits -/

/-- Arts. 52, 53 and 55: limits chosen by the Member State, in basis points. -/
structure Options where
  /-- Art. 52(1) and (2): per-issuer limit, 5 % or raised up to 10 %. -/
  issuerLimitBp : Nat := 500
  /-- Art. 52(3): limit for public issuers, up to 35 %. -/
  publicLimitBp : Nat := 500
  /-- Art. 52(4): limit for covered bonds, up to 25 %. -/
  coveredLimitBp : Nat := 500
  /-- Art. 55(1): limit per fund, 10 % or raised up to 20 %. -/
  fundLimitBp : Nat := 1000
  /-- Art. 52(5) fourth subparagraph: optional group limit, 20 %. -/
  groupLimitBp : Option Nat := none
  deriving Repr

/-- Arts. 52(1) to (4) and 55(1): the options stay within the maxima of the Directive. -/
def Options.Valid (o : Options) : Prop :=
  500 ≤ o.issuerLimitBp ∧ o.issuerLimitBp ≤ 1000 ∧
  500 ≤ o.publicLimitBp ∧ o.publicLimitBp ≤ 3500 ∧
  500 ≤ o.coveredLimitBp ∧ o.coveredLimitBp ≤ 2500 ∧
  1000 ≤ o.fundLimitBp ∧ o.fundLimitBp ≤ 2000

/-- Helper for Arts. 52 and 55: validity of the options is decidable. -/
instance (o : Options) : Decidable o.Valid := by unfold Options.Valid; infer_instance

/-- Art. 52(2) and (3): a Member State using every option at its maximum (35 % public, 25 %
    covered bonds, 10 % issuers, 20 % funds). -/
def maxOptions : Options :=
  { issuerLimitBp := 1000, publicLimitBp := 3500, coveredLimitBp := 2500, fundLimitBp := 2000 }

/-! ## Art. 52: spreading of risks -/

/-- Art. 52(1), (3) and (4): regime of the issuer of the securities held. -/
inductive IssuerKind where
  /-- Art. 52(1) and (2): ordinary issuer. -/
  | ordinary
  /-- Art. 52(3): Member State, local authority, third country, public international body. -/
  | publicDebt
  /-- Art. 52(4): covered bonds (or bonds issued before 8 July 2022 meeting the old rules). -/
  | coveredBond
  deriving DecidableEq, Repr

/-- Art. 52: the exposures of a UCITS to one body (a group counts as one body, Art. 52(5)). -/
structure Body where
  /-- Regime of the transferable securities and money market instruments issued by the body. -/
  kind : IssuerKind := .ordinary
  /-- Transferable securities and money market instruments issued by the body, in cents. -/
  securities : Nat := 0
  /-- Deposits with the body, in cents. -/
  deposits : Nat := 0
  /-- Risk exposure to the body as counterparty in derivatives not centrally cleared through
      an authorised or recognised CCP, in cents. -/
  otcExposure : Nat := 0
  /-- The body is a credit institution referred to in Art. 50(1)(f). -/
  creditInstitution : Bool := false
  deriving Repr

/-- Art. 52(1) to (4): per-body limit for securities, by regime. -/
def securitiesLimitBp (o : Options) : IssuerKind → Nat
  | .ordinary => o.issuerLimitBp
  | .publicDebt => o.publicLimitBp
  | .coveredBond => o.coveredLimitBp

/-- Art. 52(1) second subparagraph: counterparty limit, 10 % for a credit institution, 5 %
    otherwise. -/
def otcLimitBp (b : Body) : Nat := if b.creditInstitution then 1000 else 500

/-- Art. 52(2) second subparagraph and 52(5) second subparagraph: combined ceiling per body,
    20 % (ordinary) or 35 % (Assumptions). -/
def combinedLimitBp : IssuerKind → Nat
  | .ordinary => 2000
  | _ => 3500

/-- Art. 52(2) second subparagraph: combined securities, deposits and uncleared derivatives. -/
def Body.combined (b : Body) : Nat := b.securities + b.deposits + b.otcExposure

/-- Art. 52(1), (2) second subparagraph, (3), (4) and (5): every per-body limit. -/
def bodyOk (o : Options) (total : Nat) (b : Body) : Bool :=
  withinBp b.securities (securitiesLimitBp o b.kind) total &&
  withinBp b.deposits 2000 total &&
  withinBp b.otcExposure (otcLimitBp b) total &&
  withinBp b.combined (combinedLimitBp b.kind) total

/-- Art. 52(2): holdings strictly above 5 % of the assets. -/
def over5 (total : Nat) (xs : List Nat) : List Nat := xs.filter (fun x => aboveBp x 500 total)

/-- Art. 52(2) and (5) first subparagraph: securities of ordinary issuers, the only ones
    counted in the 40 % bucket. -/
def ordinarySecurities (bs : List Body) : List Nat :=
  (bs.filter (fun b => b.kind == IssuerKind.ordinary)).map (·.securities)

/-- Art. 52(4) second subparagraph: covered bond holdings. -/
def coveredSecurities (bs : List Body) : List Nat :=
  (bs.filter (fun b => b.kind == IssuerKind.coveredBond)).map (·.securities)

/-- Art. 52(2): issuers above 5 % together at most 40 %. -/
def fortyOk (total : Nat) (bs : List Body) : Bool :=
  withinBp (sumNat (over5 total (ordinarySecurities bs))) 4000 total

/-- Art. 52(4) second subparagraph: covered bonds of issuers above 5 % together at most 80 %. -/
def eightyOk (total : Nat) (bs : List Body) : Bool :=
  withinBp (sumNat (over5 total (coveredSecurities bs))) 8000 total

/-- Art. 52: all limits on a list of bodies, for a UCITS with assets `total`. -/
def art52Ok (o : Options) (total : Nat) (bs : List Body) : Bool :=
  bs.all (bodyOk o total) && fortyOk total bs && eightyOk total bs

/-- Art. 52(5) fourth subparagraph: optional limit of 20 % for securities within one group,
    given as the list of group holdings. -/
def groupOk (o : Options) (total : Nat) (groups : List Nat) : Bool :=
  match o.groupLimitBp with
  | some l => groups.all (fun g => withinBp g l total)
  | none => true

/-- Art. 52(1) and (2): the 5/10/40 rule on the issuer weights `xs`. -/
def fiveTenForty (total : Nat) (xs : List Nat) : Bool :=
  xs.all (fun x => withinBp x 1000 total) && withinBp (sumNat (over5 total xs)) 4000 total

/-- Art. 52(2): a portfolio meeting the 5/10/40 rule never has more than 10 % with one
    issuer. -/
theorem fiveTenForty_le_ten {total : Nat} {xs : List Nat} (h : fiveTenForty total xs = true)
    {x : Nat} (hx : x ∈ xs) : x * 10000 ≤ 1000 * total := by
  simp only [fiveTenForty, Bool.and_eq_true, List.all_eq_true, withinBp,
    decide_eq_true_eq] at h
  exact h.1 x hx

/-- Helper for Art. 52(2): `n` holdings each above `T / 20` sum to more than `n * T / 20`. -/
theorem length_mul_le_sum (T : Nat) :
    ∀ xs : List Nat, (∀ x ∈ xs, T < 20 * x) → xs.length * (T + 1) ≤ 20 * sumNat xs
  | [], _ => by simp [sumNat]
  | x :: xs, h => by
    have h1 := h x (by simp)
    have ih := length_mul_le_sum T xs (fun y hy => h y (by simp [hy]))
    simp only [List.length_cons, sumNat, Nat.succ_mul]
    omega

/-- Art. 52(2): under the 5/10/40 rule at most seven issuers exceed 5 %. -/
theorem fiveTenForty_at_most_seven {total : Nat} {xs : List Nat}
    (h : fiveTenForty total xs = true) : (over5 total xs).length ≤ 7 := by
  have hs : sumNat (over5 total xs) * 10000 ≤ 4000 * total := by
    simp only [fiveTenForty, Bool.and_eq_true, withinBp, decide_eq_true_eq] at h
    exact h.2
  have hl := length_mul_le_sum total (over5 total xs) (by
    intro x hx
    simp only [over5, List.mem_filter, aboveBp, decide_eq_true_eq] at hx
    omega)
  by_cases hc : (over5 total xs).length ≤ 7
  · exact hc
  · have : 8 * (total + 1) ≤ (over5 total xs).length * (total + 1) :=
      Nat.mul_le_mul_right _ (by omega)
    omega

/-- Art. 52(2) counterexample: five issuers at 9 % each respect the 10 % limit but break the
    40 % limit. -/
theorem forty_binds : fiveTenForty 100 [9, 9, 9, 9, 9] = false := by decide

/-- Art. 52(2) non-vacuity: four issuers at 10 % and the rest at 5 % or less comply. -/
theorem fiveTenForty_witness :
    fiveTenForty 100 [10, 10, 10, 10, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 0] = true := by decide

/-- Art. 52 with valid options: no ordinary issuer exceeds 10 % of the assets. -/
theorem art52_ordinary_le_ten {o : Options} (ho : o.Valid) {total : Nat} {bs : List Body}
    (h : art52Ok o total bs = true) {b : Body} (hb : b ∈ bs) (hk : b.kind = .ordinary) :
    b.securities * 10000 ≤ 1000 * total := by
  simp only [art52Ok, Bool.and_eq_true, List.all_eq_true] at h
  have hb' := h.1.1 b hb
  simp only [bodyOk, Bool.and_eq_true, withinBp, decide_eq_true_eq, hk,
    securitiesLimitBp] at hb'
  have := Nat.mul_le_mul_right total ho.2.1
  omega

/-- Art. 52(5) second subparagraph: no body ever takes more than 35 % of the assets. -/
theorem art52_body_le_35 {o : Options} {total : Nat} {bs : List Body}
    (h : art52Ok o total bs = true) {b : Body} (hb : b ∈ bs) :
    b.combined * 10000 ≤ 3500 * total := by
  simp only [art52Ok, Bool.and_eq_true, List.all_eq_true] at h
  have hb' := h.1.1 b hb
  simp only [bodyOk, Bool.and_eq_true, withinBp, decide_eq_true_eq] at hb'
  have hc : combinedLimitBp b.kind ≤ 3500 := by cases b.kind <;> decide
  have := Nat.mul_le_mul_right total hc
  omega

/-- Art. 52(3) counterexample: a 30 % government bond holding is allowed under the 35 % option
    but would break the 20 % combined limit of an ordinary issuer. -/
theorem public_vs_ordinary :
    art52Ok maxOptions 100 [{ kind := .publicDebt, securities := 30 }] = true ∧
    art52Ok maxOptions 100 [{ kind := .ordinary, securities := 30 }] = false := by decide

/-! ## Art. 53: index-tracking UCITS -/

/-- Art. 53: weights of an index-tracking UCITS, at most 20 % per issuer, or in exceptional
    market conditions one single issuer up to 35 %. -/
def indexTrackingOk (exceptional : Bool) (total : Nat) (xs : List Nat) : Bool :=
  xs.all (fun x => withinBp x 3500 total) &&
  decide ((xs.filter (fun x => aboveBp x 2000 total)).length ≤ (if exceptional then 1 else 0))

/-- Art. 53(2): the 35 % is permitted for a single issuer only. -/
theorem index_single_issuer : indexTrackingOk true 100 [30, 25, 20] = false := by decide

/-! ## Art. 54: public debt UCITS -/

/-- Art. 54(1) third subparagraph: at least six issues, none above 30 % of the assets. -/
def publicDebtOk (total : Nat) (issues : List Nat) : Bool :=
  decide (6 ≤ issues.length) && issues.all (fun x => withinBp x 3000 total)

/-- Art. 54(1) counterexample: four issues of 25 % each respect 30 % but not six issues. -/
theorem public_debt_six_issues : publicDebtOk 100 [25, 25, 25, 25] = false := by decide

/-! ## Arts. 50, 55 and 56: eligible assets and funds of funds -/

/-- Art. 50(2): other investments of the UCITS. -/
structure OtherAssets where
  /-- Transferable securities and money market instruments outside Art. 50(1), in cents. -/
  ineligibleSecurities : Nat := 0
  /-- Precious metals or certificates representing them are held. -/
  preciousMetals : Bool := false
  deriving Repr

/-- Art. 50(2): at most 10 % in other securities and no precious metals. -/
def otherAssetsOk (total : Nat) (a : OtherAssets) : Bool :=
  withinBp a.ineligibleSecurities 1000 total && !a.preciousMetals

/-- Arts. 50(1)(e), 55 and 56(2)(c): a holding in units of another fund. -/
structure FundHolding where
  /-- Value of the holding, in cents. -/
  value : Nat
  /-- The target fund is a UCITS. -/
  isUcits : Bool
  /-- Maximum share of the target fund's assets that its rules allow in other funds, in basis
      points (Art. 50(1)(e)(iv)). -/
  targetOtherFundsBp : Nat
  /-- Share of the target fund's units held, in basis points (Art. 56(2)(c)). -/
  unitsHeldBp : Nat
  deriving Repr

/-- Art. 50(1)(e)(iv), 55(1), 55(2) and 56(2)(c): limits on holdings in other funds. -/
def fundsOk (o : Options) (total : Nat) (fs : List FundHolding) : Bool :=
  fs.all (fun f => withinBp f.value o.fundLimitBp total && decide (f.targetOtherFundsBp ≤ 1000) &&
    decide (f.unitsHeldBp ≤ 2500)) &&
  withinBp (sumNat ((fs.filter (fun f => !f.isUcits)).map (·.value))) 3000 total

/-- Art. 55(2): holdings in non-UCITS funds that comply are at most 30 % in aggregate. -/
theorem fundsOk_nonUcits_le {o : Options} {total : Nat} {fs : List FundHolding}
    (h : fundsOk o total fs = true) :
    sumNat ((fs.filter (fun f => !f.isUcits)).map (·.value)) * 10000 ≤ 3000 * total := by
  simp only [fundsOk, Bool.and_eq_true, withinBp, decide_eq_true_eq] at h
  exact h.2

/-! ## Art. 57: start-up derogation -/

/-- Art. 57(1) second subparagraph: on day `d` a UCITS authorised on `authorised` may derogate
    from Arts. 52 to 55 if the Member State allows it and six months have not passed. -/
def startupDerogation (allowed : Bool) (authorised d : Date) : Bool :=
  allowed && decide (d < authorised.addMonths 6)

/-! ## Art. 83: borrowing -/

/-- Art. 83: borrowing of a UCITS. -/
structure Borrowing where
  /-- Temporary borrowing, Art. 83(2)(a), in cents. -/
  temporary : Nat := 0
  /-- Borrowing for immovable property essential to the business, Art. 83(2)(b), in cents. -/
  property : Nat := 0
  /-- The UCITS is an investment company (not a common fund). -/
  investmentCompany : Bool := false
  deriving Repr

/-- Art. 83: lawful borrowing; `allowed` is the Member State option of paragraph 2.
    Back-to-back loans (paragraph 1) are not counted. -/
def borrowingOk (allowed : Bool) (total : Nat) (b : Borrowing) : Bool :=
  (allowed || (b.temporary == 0 && b.property == 0)) &&
  withinBp b.temporary 1000 total &&
  (b.property == 0 || (b.investmentCompany && withinBp b.property 1000 total)) &&
  withinBp (b.temporary + b.property) 1500 total

/-- Art. 83(2) last subparagraph: lawful borrowing is at most 15 % of the assets. -/
theorem borrowing_le_15 {a : Bool} {total : Nat} {b : Borrowing}
    (h : borrowingOk a total b = true) : (b.temporary + b.property) * 10000 ≤ 1500 * total := by
  simp only [borrowingOk, Bool.and_eq_true, withinBp, decide_eq_true_eq] at h
  exact h.2

/-- Art. 83(2)(b): a common fund cannot borrow to buy immovable property. -/
theorem commonFund_no_property {a : Bool} {total : Nat} {b : Borrowing}
    (hc : b.investmentCompany = false) (h : borrowingOk a total b = true) : b.property = 0 := by
  unfold borrowingOk at h
  rw [hc] at h
  cases hp : (b.property == 0) <;> simp_all

/-- Art. 83(1): without the Member State option a UCITS cannot borrow. -/
theorem no_option_no_borrowing {total : Nat} {b : Borrowing}
    (h : borrowingOk false total b = true) : b.temporary = 0 ∧ b.property = 0 := by
  simp only [borrowingOk, Bool.and_eq_true, Bool.false_or, beq_iff_eq] at h
  exact h.1.1.1

/-! ## Liquidity management tools (Arts. 18a and 84, from 16 April 2026) -/

/-- Art. 18a(2) first and second subparagraphs: selection of liquidity management tools, as
    point numbers of Annex IIA; `mmf` marks a money market fund under Regulation (EU) 2017/1131. -/
def selectionOk (mmf : Bool) (sel : List Nat) : Bool :=
  let s := sel.eraseDups
  s.all (fun p => decide (2 ≤ p ∧ p ≤ 8)) &&
  (decide (2 ≤ s.length) && !(s.all (fun p => p == 5 || p == 6)) ||
    (mmf && decide (1 ≤ s.length)))

/-- Art. 18a(2) with the date switch: the selection rule binds on day `d` only once Directive
    (EU) 2024/927 applies. -/
def selectionCompliant (d : Date) (mmf : Bool) (sel : List Nat) : Bool :=
  !lmtRulesApply d || selectionOk mmf sel

/-- Art. 18a(2): an ordinary UCITS cannot choose only points 5 and 6. -/
theorem only_five_six_refused : selectionOk false [5, 6] = false := by decide

/-- Art. 18a(2) second subparagraph: a money market fund may select a single tool. -/
theorem mmf_single_tool : selectionOk true [2] = true ∧ selectionOk false [2] = false := by
  decide

/-- Art. 18a(2) fourth and fifth subparagraphs: redemption in kind (Annex IIA point 8) for a
    request by a professional investor; pro rata unless the UCITS is marketed only to
    professional investors or is an index-tracking ETF. -/
def inKindAllowed (professionalRequester proRata professionalOnly indexEtf : Bool) : Bool :=
  professionalRequester && (proRata || professionalOnly || indexEtf)

/-- Art. 18a(2) fourth subparagraph: redemption in kind is never imposed on a retail
    redemption request. -/
theorem inKind_retail (a b c : Bool) : inKindAllowed false a b c = false := rfl

/-- Art. 84(3) first subparagraph: activation or deactivation of Annex IIA point `p` must be
    notified without delay; `ordinaryCourse` means use as envisaged in the fund rules. -/
def notifyWithoutDelay (p : Nat) (ordinaryCourse : Bool) : Bool :=
  p == 1 || (decide (2 ≤ p ∧ p ≤ 8) && !ordinaryCourse)

/-- Art. 84(3) second subparagraph: side pockets (point 9) are notified a reasonable time
    before activation or deactivation. -/
def notifyInAdvance (p : Nat) : Bool := p == 9

/-! ## Art. 93: marketing passport -/

/-- Art. 93(3) second subparagraph: last day for the home authority to transmit the complete
    documentation to the host authority, 10 working days after receipt. -/
def transmissionDeadline (hol : List Date) (receipt : Date) : Nat :=
  Markets.addBusinessDays hol receipt.toDays 10

/-- Art. 93(8) second subparagraph: last day for the home authority to tell the UCITS not to
    implement a change, 15 working days after receipt of the information. -/
def objectionDeadline (hol : List Date) (receipt : Date) : Nat :=
  Markets.addBusinessDays hol receipt.toDays 15

/-- Art. 93(8) first subparagraph: a change is notified at least one month before it is
    implemented. -/
def changeNoticeTimely (notice implementation : Date) : Bool :=
  decide (notice.addMonths 1 ≤ implementation)

/-- Art. 93(3): the transmission deadline is a working day. -/
theorem transmissionDeadline_isWorking (hol : List Date) (r : Date) :
    isWorkingDay hol (transmissionDeadline hol r) = true :=
  Markets.addBusinessDays_isWorking hol _ 9

/-- Art. 93(3): at least ten calendar days are available for the transmission. -/
theorem transmissionDeadline_after (hol : List Date) (r : Date) :
    r.toDays + 10 ≤ transmissionDeadline hol r :=
  Markets.le_addBusinessDays hol _ 10

/-- Art. 93(3) and (8): the 15-working-day objection period ends no earlier than the
    10-working-day transmission period for the same receipt day. -/
theorem transmission_le_objection (hol : List Date) (r : Date) :
    transmissionDeadline hol r ≤ objectionDeadline hol r :=
  Markets.addBusinessDays_mono hol _ (by decide)

end EuLaw.Finance.UCITS
