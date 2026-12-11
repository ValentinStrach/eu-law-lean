import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Banking.Prudential
import EuLawLean.Finance.MiFID

/-!
# Regulation (EU) 2019/2033: prudential requirements of investment firms (IFR)

Regulation (EU) 2019/2033 of the European Parliament and of the Council of 27 November 2019 on
the prudential requirements of investment firms and amending Regulations (EU) No 1093/2010,
(EU) No 575/2013, (EU) No 600/2014 and (EU) No 806/2014, OJ L 314, 5.12.2019, p. 1,
ELI <http://data.europa.eu/eli/reg/2019/2033/oj>, retrieved from CELLAR (CELEX 32019R2033) on
11 December 2026.

## Version and amendments

Consolidated version 02019R2033-20240109. It includes the only amending act recorded by CELLAR,
Regulation (EU) 2023/2869 (M1, which inserted Art. 46a on the European single access point), and
the corrigenda OJ L 20, 24.1.2020 (C1) and OJ L 405, 2.12.2020 (C2). CELLAR records no later
amending act, so the consolidated text is the text in force.
Pending proposals were not checked against their text; none is modelled.

Art. 14 refers to Art. 9 of Directive (EU) 2019/2034 (IFD). That article was read in the text of
the Directive retrieved from CELLAR (CELEX 32019L2034) on 11 December 2026.

## Checked figures and rules

* Art. 1(2): an investment firm dealing on own account or underwriting on a firm commitment
  basis (MiFID Annex I, Section A, points (3) and (6)) applies the CRR where its consolidated
  assets are at least EUR 15 billion, or where they are below that figure but the group total of
  such undertakings with individual assets below EUR 15 billion is at least EUR 15 billion, or
  where the authority so decides under IFD Art. 5; commodity and emission allowance dealers,
  collective investment undertakings and insurance undertakings are excluded.
* Art. 9(1): own funds are the sum of CET1, AT1 and T2 as defined in the CRR
  (`Prudential.Capital.ownFunds`), compared with D.
* Art. 11(1), (2): D is the highest of the fixed overheads requirement, the permanent minimum
  capital requirement and the K-factor requirement; for a small and non-interconnected investment
  firm, the highest of the first two only.
* Art. 12(1)(a) to (i): AUM below EUR 1,2 billion; COH below EUR 100 million a day for cash
  trades and EUR 1 billion a day for derivatives; ASA, CMH, DTF, NPR or CMG and TCD zero;
  on- and off-balance-sheet total below EUR 100 million; total annual gross revenue below
  EUR 30 million as the average of the two preceding years.
* Art. 12(2): points (a), (b), (h) and (i) on a combined basis for the investment firms of a
  group; points (c) to (g) individually.
* Art. 12(3): breach of any of (c) to (g) ends the status with immediate effect; a breach of
  (a), (b), (h) or (i) only ends it after three months from the date the threshold was exceeded.
  Art. 12(4): status regained only six months after all conditions are met, with no breach in
  that period and notification.
* Art. 13(1), (3): one quarter of the fixed overheads of the preceding year; projected fixed
  overheads for the first 12 months for a firm not yet in business for one year; Art. 13(4)
  lists deductions (an input here).
* Art. 14 with IFD Art. 9: EUR 750 000 for points (3) or (6) of Section A of MiFID Annex I and
  for point (9) where the firm deals or may deal on own account; EUR 75 000 for firms providing
  only points (1), (2), (4), (5) and (7) and not permitted to hold client money or securities;
  EUR 150 000 otherwise.
* Art. 15(1), (2), Arts. 16 and 24: K-factor requirement = RtC + RtM + RtF; coefficients of
  Table 1: K-AUM 0,02 %, K-CMH 0,4 % (segregated) or 0,5 % (non-segregated), K-ASA 0,04 %,
  K-COH 0,1 % (cash) or 0,01 % (derivatives), K-DTF 0,1 % (cash) or 0,01 % (derivatives).
* Art. 17(1): AUM is the mean of the 12 monthly values that remain after excluding the three most
  recent of the previous 15. Arts. 18(1), 19(1), 33(1): CMH, ASA and DTF are the mean of the
  daily values of six months after excluding the three most recent of nine. Art. 20(1): COH, the
  mean of the daily values of three months after excluding the three most recent of six.
* Art. 20(2), Art. 33(2), (3): buys and sells in absolute value; cash amount or notional; the
  notional of interest rate derivatives is multiplied by time to maturity in years / 10; COH
  excludes own-name transactions, transactions where K-AUM is already calculated and (optional)
  orders cancelled in time by the client; DTF includes own-name transactions and excludes fund
  portfolio management transactions.
* Art. 21(1): RtM is K-NPR (Art. 22, CRR approaches, an input) or K-CMG. Art. 23(2): K-CMG is
  the third highest daily total margin over the preceding three months times 1,3.
* Art. 26: K-TCD = 1,2 x EV x RF x CVA; Table 2: RF 1,6 % for central governments, central
  banks, public sector entities, credit institutions and investment firms, 8 % otherwise.
  Art. 32: CVA 1,5, or 1 for the transactions listed in points (a) to (e).
* Art. 37(1), (2): concentration limit of 25 % of own funds; for a credit institution or
  investment firm, the higher of 25 % and EUR 150 million (the CRR Art. 395(1) figure,
  `Prudential.institutionFloor`), capped at 100 % of own funds; exposure value excess EV - L.
* Art. 43(1): liquid assets of at least one third of the fixed overheads requirement; an SNI may
  be exempted; liquid assets (a) to (d), with the EUR 50 million cap on the Art. 15 assets of
  Delegated Regulation (EU) 2015/61 and the 55 % haircut on other liquid instruments.
  Art. 43(2): client assets are never liquid assets. Art. 43(3): receivables within 30 days
  (SNIs and firms not dealing on own account or underwriting) with a 50 % haircut, up to one
  third of the minimum liquidity requirement.
* Art. 44(2): compliance restored within 30 days of a reduction (Reg. 1182/71).
* Art. 45: liquid assets increased by 1,6 % of the guarantees provided to clients.
* Art. 54(1): quarterly reporting; annual for SNIs.
* Art. 57(1): Arts. 43 to 51 apply to commodity and emission allowance dealers from 26 June 2026.
  Art. 57(3), (4), (6): transitional lower requirements for five years from 26 June 2021, with
  the floors of EUR 50 000 plus EUR 5 000 a year (57(4)(c)) and EUR 250 000 plus EUR 100 000 a
  year (57(6)).
* Art. 66: entry into force on the twentieth day after publication (OJ L 314, 5.12.2019), so
  25 December 2019; application from 26 June 2021.

Not modelled: Arts. 2 to 8 (powers, consolidation, group capital test), Art. 9(1)(a) to (c) (the
three tier ratios are printed as formula images that the CELLAR text does not carry), Arts. 9(2)
to (5) and 10 (deductions), Arts. 22, 25, 27 to 31 (K-NPR approaches and the exposure value of
K-TCD), Art. 39 (K-CON, its OFRE formula is also an image), Arts. 35, 36, 38, 40 to 42, Parts Six
and Seven except Art. 54(1), Arts. 46a, 55, 56, 58 to 65.

## Assumptions

* Art. 12(1)(b) "less than either": read as two conditions that must both hold (COH for cash
  trades below EUR 100 million and COH for derivatives below EUR 1 billion).
* Art. 12(1)(f): the firm uses one of K-NPR or K-CMG (Art. 21(1)); the measure it uses must be
  zero.
* Art. 12(2): intra-group double counting of revenue, which "may" be excluded, is removed from
  the input figures beforehand.
* Rounding: amounts are in euro cents. K-factor amounts, the fixed overheads requirement, the
  liquidity requirement and K-CMG are rounded up (prudent side); averages, haircut values and
  the concentration limit are rounded down.
* Art. 43(1) second subparagraph and Art. 45: an SNI exempted from the one-third requirement
  still holds the Art. 45 add-on for client guarantees, which is stated as a separate obligation.
* Art. 43(1)(b): the EUR 50 million cap applies to the value after the haircuts.
* Art. 43(3)(a): "one third of the minimum liquidity requirements" is one third of the
  Art. 43(1) amount.
* Art. 57: "a period of five years from 26 June 2021" ends before 26 June 2026, the date from
  which Art. 57(1) applies Arts. 43 to 51 to commodity dealers.
* Art. 20(2): portfolio management transactions for investment funds are treated as client
  orders not executed in the firm's own name.
-/

namespace EuLaw.Banking.InvestmentFirms

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Finance.MiFID (InvestmentService)

/-- Helper for Arts. 1(2), 12(1), 14, 37 and 43: euros to cents. -/
def eur (n : Nat) : Nat := n * 100

/-! ## Scope: investment firms that apply the CRR (Art. 1(2)) -/

/-- Art. 1(2): EUR 15 billion of consolidated assets. -/
def crrThreshold : Nat := eur 15000000000

/-- Art. 1(2): facts relevant to the application of the CRR to an investment firm. -/
structure ScopeFacts where
  /-- Art. 1(2): carries out points (3) or (6) of Section A of MiFID Annex I. -/
  dealsOrUnderwrites : Bool
  /-- Art. 1(2): commodity and emission allowance dealer, CIU or insurance undertaking. -/
  excludedType : Bool := false
  /-- Art. 1(2)(a): consolidated assets, 12-month average (cents). -/
  consolidatedAssets : Nat
  /-- Art. 1(2)(b): group total of undertakings with assets below EUR 15 billion each carrying
      out points (3) or (6) (cents). -/
  groupAssets : Nat := 0
  /-- Art. 1(2)(c): decision of the competent authority under IFD Art. 5. -/
  art5Decision : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(2)(a) to (c): the investment firm applies Regulation (EU) No 575/2013. -/
def appliesCRR (s : ScopeFacts) : Bool :=
  s.dealsOrUnderwrites && !s.excludedType &&
    (decide (crrThreshold ≤ s.consolidatedAssets) ||
      (decide (s.consolidatedAssets < crrThreshold) && decide (crrThreshold ≤ s.groupAssets)) ||
      s.art5Decision)

/-- Art. 1(2): a firm that neither deals on own account nor underwrites never falls under the
    CRR by virtue of Art. 1(2). -/
theorem no_dealing_no_crr (s : ScopeFacts) (h : s.dealsOrUnderwrites = false) :
    appliesCRR s = false := by
  simp [appliesCRR, h]

/-- Art. 1(2)(a): more consolidated assets never take a firm out of the CRR. -/
theorem appliesCRR_mono (s : ScopeFacts) (a : Nat) (ha : s.consolidatedAssets ≤ a)
    (h : appliesCRR s = true) : appliesCRR { s with consolidatedAssets := a } = true := by
  simp only [appliesCRR, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨h0, h2⟩ := h
  refine ⟨h0, ?_⟩
  rcases h2 with (h1 | ⟨_, h1⟩) | h1
  · exact Or.inl (Or.inl (by omega))
  · by_cases hc : crrThreshold ≤ a
    · exact Or.inl (Or.inl hc)
    · exact Or.inl (Or.inr ⟨by omega, h1⟩)
  · exact Or.inr h1

/-! ## Small and non-interconnected investment firms (Art. 12) -/

/-- Art. 12(1)(a): EUR 1,2 billion of assets under management. -/
def aumThreshold : Nat := eur 1200000000
/-- Art. 12(1)(b)(i): EUR 100 million a day of client orders handled, cash trades. -/
def cohCashThreshold : Nat := eur 100000000
/-- Art. 12(1)(b)(ii): EUR 1 billion a day of client orders handled, derivatives. -/
def cohDerivThreshold : Nat := eur 1000000000
/-- Art. 12(1)(h): EUR 100 million of on- and off-balance-sheet total. -/
def balanceSheetThreshold : Nat := eur 100000000
/-- Art. 12(1)(i): EUR 30 million of total annual gross revenue. -/
def revenueThreshold : Nat := eur 30000000

/-- Art. 12(1): the figures measured for the conditions (cents). -/
structure SniFigures where
  /-- Art. 12(1)(a): AUM (Art. 17). -/
  aum : Nat := 0
  /-- Art. 12(1)(b)(i): COH for cash trades (Art. 20), per day. -/
  cohCash : Nat := 0
  /-- Art. 12(1)(b)(ii): COH for derivatives (Art. 20), per day. -/
  cohDeriv : Nat := 0
  /-- Art. 12(1)(c): ASA (Art. 19). -/
  asa : Nat := 0
  /-- Art. 12(1)(d): CMH (Art. 18). -/
  cmh : Nat := 0
  /-- Art. 12(1)(e): DTF (Art. 33). -/
  dtf : Nat := 0
  /-- Art. 12(1)(f): NPR or CMG, whichever the firm uses (Arts. 22 and 23). -/
  nprOrCmg : Nat := 0
  /-- Art. 12(1)(g): TCD (Art. 26). -/
  tcd : Nat := 0
  /-- Art. 12(1)(h): on- and off-balance-sheet total. -/
  balanceSheet : Nat := 0
  /-- Art. 12(1)(i): gross revenue from investment services, last year. -/
  revenueLastYear : Nat := 0
  /-- Art. 12(1)(i): gross revenue from investment services, the year before. -/
  revenueYearBefore : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 12(1)(a) to (i): the nine conditions. -/
inductive SniCondition where
  | aum | coh | asa | cmh | dtf | rtm | tcd | balanceSheet | revenue
  deriving DecidableEq, Repr

/-- Art. 12(1): whether a given condition is met. Point (i) compares the two-year average with
    EUR 30 million without rounding (sum below twice the threshold). -/
def holds (x : SniFigures) : SniCondition → Bool
  | .aum => decide (x.aum < aumThreshold)
  | .coh => decide (x.cohCash < cohCashThreshold) && decide (x.cohDeriv < cohDerivThreshold)
  | .asa => x.asa == 0
  | .cmh => x.cmh == 0
  | .dtf => x.dtf == 0
  | .rtm => x.nprOrCmg == 0
  | .tcd => x.tcd == 0
  | .balanceSheet => decide (x.balanceSheet < balanceSheetThreshold)
  | .revenue => decide (x.revenueLastYear + x.revenueYearBefore < 2 * revenueThreshold)

/-- Art. 12(1) and 12(2) first subparagraph: the size conditions (a), (b), (h) and (i). -/
def holdsSize (x : SniFigures) : Bool :=
  holds x .aum && holds x .coh && holds x .balanceSheet && holds x .revenue

/-- Art. 12(1) and 12(2) second subparagraph: the activity conditions (c) to (g). -/
def holdsActivity (x : SniFigures) : Bool :=
  holds x .asa && holds x .cmh && holds x .dtf && holds x .rtm && holds x .tcd

/-- Art. 12(1): small and non-interconnected investment firm (all conditions met). -/
def isSni (x : SniFigures) : Bool :=
  holds x .aum && holds x .coh && holds x .asa && holds x .cmh && holds x .dtf && holds x .rtm &&
    holds x .tcd && holds x .balanceSheet && holds x .revenue

/-- Art. 12(1): failing any one condition excludes the firm from SNI status. -/
theorem fails_excludes (x : SniFigures) (c : SniCondition) (h : holds x c = false) :
    isSni x = false := by
  cases c <;> simp [isSni, h]

/-- Art. 12(1): a firm is an SNI exactly when every condition holds. -/
theorem isSni_iff (x : SniFigures) : isSni x = true ↔ ∀ c, holds x c = true := by
  constructor
  · intro h c
    cases hc : holds x c
    · rw [fails_excludes x c hc] at h; exact absurd h (by decide)
    · rfl
  · intro h
    simp [isSni, h]

/-- Art. 12(1): the conditions split into size and activity conditions. -/
theorem isSni_split (x : SniFigures) : isSni x = (holdsSize x && holdsActivity x) := by
  simp only [isSni, holdsSize, holdsActivity]
  cases holds x .aum <;> cases holds x .coh <;> cases holds x .asa <;> cases holds x .cmh <;>
    cases holds x .dtf <;> cases holds x .rtm <;> cases holds x .tcd <;>
    cases holds x .balanceSheet <;> cases holds x .revenue <;> rfl

/-- Art. 12(1)(a): AUM of EUR 1,2 billion or more excludes SNI status. -/
theorem large_aum_not_sni (x : SniFigures) (h : aumThreshold ≤ x.aum) : isSni x = false :=
  fails_excludes x .aum (by simp [holds]; omega)

/-- Art. 12(1)(c): any assets safeguarded and administered exclude SNI status. -/
theorem asa_not_sni (x : SniFigures) (h : 0 < x.asa) : isSni x = false :=
  fails_excludes x .asa (by simp [holds]; omega)

/-- Art. 12(1)(d): any client money held excludes SNI status. -/
theorem cmh_not_sni (x : SniFigures) (h : 0 < x.cmh) : isSni x = false :=
  fails_excludes x .cmh (by simp [holds]; omega)

/-- Art. 12(1)(i): a two-year average revenue of EUR 30 million or more excludes SNI status. -/
theorem revenue_not_sni (x : SniFigures)
    (h : 2 * revenueThreshold ≤ x.revenueLastYear + x.revenueYearBefore) : isSni x = false :=
  fails_excludes x .revenue (by simp [holds]; omega)

/-- Art. 12(1): lower size figures keep the size conditions met (helper for Art. 12(2)). -/
theorem holdsSize_antitone (x y : SniFigures) (ha : x.aum ≤ y.aum) (hb : x.cohCash ≤ y.cohCash)
    (hc : x.cohDeriv ≤ y.cohDeriv) (hd : x.balanceSheet ≤ y.balanceSheet)
    (he : x.revenueLastYear ≤ y.revenueLastYear)
    (hf : x.revenueYearBefore ≤ y.revenueYearBefore)
    (h : holdsSize y = true) : holdsSize x = true := by
  simp only [holdsSize, holds, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 12(2): adds the size figures of two firms (activity figures are not combined). -/
def addSize (x y : SniFigures) : SniFigures :=
  { aum := x.aum + y.aum, cohCash := x.cohCash + y.cohCash, cohDeriv := x.cohDeriv + y.cohDeriv,
    balanceSheet := x.balanceSheet + y.balanceSheet,
    revenueLastYear := x.revenueLastYear + y.revenueLastYear,
    revenueYearBefore := x.revenueYearBefore + y.revenueYearBefore }

/-- Art. 12(2) first subparagraph: combined size figures of the investment firms of a group. -/
def groupSize : List SniFigures → SniFigures
  | [] => {}
  | x :: xs => addSize x (groupSize xs)

/-- Art. 12(2): SNI status of a firm in a group: size conditions on a combined basis, activity
    conditions individually. -/
def isSniInGroup (x : SniFigures) (group : List SniFigures) : Bool :=
  holdsActivity x && holdsSize (groupSize group)

/-- Helper for Art. 12(2): each member's size figures are at most the group's. -/
theorem le_groupSize (x : SniFigures) (g : List SniFigures) (hx : x ∈ g) :
    x.aum ≤ (groupSize g).aum ∧ x.cohCash ≤ (groupSize g).cohCash ∧
      x.cohDeriv ≤ (groupSize g).cohDeriv ∧ x.balanceSheet ≤ (groupSize g).balanceSheet ∧
      x.revenueLastYear ≤ (groupSize g).revenueLastYear ∧
      x.revenueYearBefore ≤ (groupSize g).revenueYearBefore := by
  induction g with
  | nil => cases hx
  | cons y ys ih =>
    simp only [groupSize, addSize]
    rcases List.mem_cons.mp hx with h | h
    · subst h; omega
    · have := ih h; omega

/-- Art. 12(2): a firm that is an SNI on the group's combined figures is an SNI on its own. -/
theorem sniInGroup_implies_sni (x : SniFigures) (g : List SniFigures) (hx : x ∈ g)
    (h : isSniInGroup x g = true) : isSni x = true := by
  simp only [isSniInGroup, Bool.and_eq_true] at h
  have hl := le_groupSize x g hx
  have hs := holdsSize_antitone x (groupSize g) hl.1 hl.2.1 hl.2.2.1 hl.2.2.2.1 hl.2.2.2.2.1
    hl.2.2.2.2.2 h.2
  rw [isSni_split, hs, h.1]; rfl

/-- Art. 12(3): kind of breach of the conditions. -/
inductive Breach where
  /-- Art. 12(3) second subparagraph: only (a), (b), (h) or (i) are breached. -/
  | sizeOnly
  /-- Art. 12(3) first subparagraph: one of (c) to (g) is breached. -/
  | activity
  deriving DecidableEq, Repr

/-- Art. 12(3): the breach, if any, shown by the figures. -/
def breachOf (x : SniFigures) : Option Breach :=
  if isSni x then none else if holdsActivity x then some .sizeOnly else some .activity

/-- Art. 12(3): the date from which the firm ceases to be an SNI, given the date the
    threshold was exceeded (immediately, or after three months for a size breach only). -/
def ceasesOn (exceeded : Date) : Breach → Date
  | .sizeOnly => exceeded.addMonths 3
  | .activity => exceeded

/-- Art. 12(3): the status never ends before the breach. -/
theorem exceeded_le_ceasesOn (d : Date) (hd : d.Valid) (b : Breach) :
    d.key ≤ (ceasesOn d b).key := by
  cases b
  · exact Date.key_le_addMonths hd 3
  · exact Nat.le_refl _

/-- Art. 12(4): the date from which a firm that meets all conditions again is an SNI. -/
def regainsOn (conditionsMet : Date) : Date := conditionsMet.addMonths 6

/-- Art. 12(4): SNI status regained on `today` (six months passed, no breach in that period,
    authority notified). -/
def regained (conditionsMet today : Date) (breachInPeriod notified : Bool) : Bool :=
  decide (regainsOn conditionsMet ≤ today) && !breachInPeriod && notified

/-- Art. 12(4): a breach during the six months prevents requalification. -/
theorem breach_blocks_regain (m t : Date) (n : Bool) : regained m t true n = false := by
  simp [regained]

/-! ## Own funds requirement (Arts. 9, 11, 13, 14) -/

/-- Art. 13(1), (3), (4): the figures for fixed overheads (cents). -/
structure Overheads where
  /-- Art. 13(1): total expenses of the preceding year (applicable accounting framework). -/
  totalExpenses : Nat
  /-- Art. 13(4)(a) to (f): deductible items (variable remuneration, shared fees, tied agents'
      fees, non-recurring expenses), as specified by the regulatory technical standards. -/
  deductions : Nat := 0
  /-- Art. 13(3): projected fixed overheads for the first 12 months' trading. -/
  projected : Nat := 0
  /-- Art. 13(3): the firm has been in business for one year. -/
  oneYearInBusiness : Bool := true
  deriving DecidableEq, Repr

/-- Art. 13(1), (3): the fixed overheads used for the requirement. -/
def Overheads.fixed (o : Overheads) : Nat :=
  if o.oneYearInBusiness then o.totalExpenses - o.deductions else o.projected

/-- Art. 13(1): one quarter of the fixed overheads (rounded up). -/
def fixedOverheadsRequirement (fixedOverheads : Nat) : Nat := (fixedOverheads + 3) / 4

/-- Art. 13(1): the requirement is at least one quarter of the fixed overheads. -/
theorem fixedOverheadsRequirement_spec (f : Nat) : f ≤ 4 * fixedOverheadsRequirement f := by
  unfold fixedOverheadsRequirement; omega

/-- Art. 13(1): higher fixed overheads never lower the requirement. -/
theorem fixedOverheadsRequirement_mono {f g : Nat} (h : f ≤ g) :
    fixedOverheadsRequirement f ≤ fixedOverheadsRequirement g := by
  unfold fixedOverheadsRequirement; omega

/-- Art. 14 and IFD Art. 9: the authorisation profile of the firm. -/
structure Licence where
  /-- Investment services and activities authorised (MiFID Annex I, Section A). -/
  services : List InvestmentService
  /-- IFD Art. 9(2): the firm is permitted to hold client money or securities. -/
  holdsClientAssets : Bool := false
  /-- IFD Art. 9(4): an OTF operator that deals or is permitted to deal on own account. -/
  otfDealsOwnAccount : Bool := false
  deriving DecidableEq, Repr

/-- IFD Art. 9(1): points (3) and (6) of Section A. -/
def isDealingOrUnderwriting : InvestmentService → Bool
  | .dealingOwnAccount | .underwritingFirmCommitment => true
  | _ => false

/-- IFD Art. 9(2): points (1), (2), (4), (5) and (7) of Section A. -/
def isLimitedService : InvestmentService → Bool
  | .receptionTransmission | .execution | .portfolioManagement | .investmentAdvice
  | .placingWithoutFirmCommitment => true
  | _ => false

/-- Art. 14 with IFD Art. 9(1) to (4): permanent minimum capital requirement (cents). -/
def permanentMinimumCapital (l : Licence) : Nat :=
  if l.services.any isDealingOrUnderwriting then eur 750000
  else if l.services.contains .operationOTF && l.otfDealsOwnAccount then eur 750000
  else if l.services.all isLimitedService && !l.holdsClientAssets then eur 75000
  else eur 150000

/-- Art. 14 with IFD Art. 9: the requirement is one of the three levels. -/
theorem pmc_levels (l : Licence) : permanentMinimumCapital l = eur 75000 ∨
    permanentMinimumCapital l = eur 150000 ∨ permanentMinimumCapital l = eur 750000 := by
  unfold permanentMinimumCapital
  split
  · exact Or.inr (Or.inr rfl)
  · split
    · exact Or.inr (Or.inr rfl)
    · split
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)

/-- Art. 14 with IFD Art. 9: never below EUR 75 000. -/
theorem pmc_ge (l : Licence) : eur 75000 ≤ permanentMinimumCapital l := by
  rcases pmc_levels l with h | h | h <;> rw [h] <;> decide

/-- Art. 14 with IFD Art. 9(1): dealing on own account requires EUR 750 000. -/
theorem pmc_dealing (l : Licence) (h : InvestmentService.dealingOwnAccount ∈ l.services) :
    permanentMinimumCapital l = eur 750000 := by
  have : l.services.any isDealingOrUnderwriting = true :=
    List.any_eq_true.mpr ⟨_, h, rfl⟩
  simp [permanentMinimumCapital, this]

/-- Art. 11(1), (2): the three components of D (cents). -/
structure Components where
  /-- Art. 11(1)(a): fixed overheads requirement (Art. 13). -/
  fixedOverheads : Nat
  /-- Art. 11(1)(b): permanent minimum capital requirement (Art. 14). -/
  permanentMinimum : Nat
  /-- Art. 11(1)(c): K-factor requirement (Art. 15). -/
  kFactor : Nat
  deriving DecidableEq, Repr

/-- Art. 11(1), (2): D, the own funds requirement. For an SNI the K-factor requirement is
    disregarded. -/
def ownFundsRequirement (sni : Bool) (c : Components) : Nat :=
  if sni then max c.fixedOverheads c.permanentMinimum
  else max (max c.fixedOverheads c.permanentMinimum) c.kFactor

/-- Art. 11(1)(a), (2): D is at least the fixed overheads requirement. -/
theorem fixedOverheads_le (sni : Bool) (c : Components) :
    c.fixedOverheads ≤ ownFundsRequirement sni c := by
  unfold ownFundsRequirement; cases sni <;> simp <;> omega

/-- Art. 11(1)(b), (2): D is at least the permanent minimum capital requirement. -/
theorem permanentMinimum_le (sni : Bool) (c : Components) :
    c.permanentMinimum ≤ ownFundsRequirement sni c := by
  unfold ownFundsRequirement; cases sni <;> simp <;> omega

/-- Art. 11(1)(c): for a firm that is not an SNI, D is at least the K-factor requirement. -/
theorem kFactor_le (c : Components) : c.kFactor ≤ ownFundsRequirement false c := by
  unfold ownFundsRequirement; exact Nat.le_max_right _ _

/-- Art. 11(1): D equals one of its components. -/
theorem ownFundsRequirement_eq (sni : Bool) (c : Components) :
    ownFundsRequirement sni c = c.fixedOverheads ∨
      ownFundsRequirement sni c = c.permanentMinimum ∨
      ownFundsRequirement sni c = c.kFactor := by
  unfold ownFundsRequirement; cases sni <;> simp <;> omega

/-- Art. 11(2): SNI status never raises D. -/
theorem sni_le (c : Components) : ownFundsRequirement true c ≤ ownFundsRequirement false c := by
  simp [ownFundsRequirement]; omega

/-- Art. 11(2): for an SNI, D can be below the K-factor requirement (counterexample to
    Art. 11(1)(c) applying to SNIs). -/
theorem sni_below_kFactor : ∃ c : Components, ownFundsRequirement true c < c.kFactor :=
  ⟨⟨1, 2, 3⟩, by decide⟩

/-- Art. 11(1): D is monotone in every component. -/
theorem ownFundsRequirement_mono (sni : Bool) (c d : Components)
    (h1 : c.fixedOverheads ≤ d.fixedOverheads) (h2 : c.permanentMinimum ≤ d.permanentMinimum)
    (h3 : c.kFactor ≤ d.kFactor) : ownFundsRequirement sni c ≤ ownFundsRequirement sni d := by
  unfold ownFundsRequirement; cases sni <;> simp <;> omega

/-- Art. 9(1) and Art. 11(1): own funds (CET1 + AT1 + T2 as defined in the CRR) cover D. The
    three tier ratios of Art. 9(1)(a) to (c) are not modelled. -/
def meetsOwnFunds (capital : Prudential.Capital) (d : Nat) : Bool :=
  decide (d ≤ capital.ownFunds)

/-- Art. 9(1): more own funds keep compliance. -/
theorem meetsOwnFunds_mono (c c' : Prudential.Capital) (d : Nat)
    (h : c.ownFunds ≤ c'.ownFunds) (hm : meetsOwnFunds c d = true) :
    meetsOwnFunds c' d = true := by
  simp only [meetsOwnFunds, decide_eq_true_eq] at hm ⊢; omega

/-! ## K-factor requirement (Arts. 15 to 33) -/

/-- Art. 15(2), Table 1: K-AUM coefficient, 0,02 % (basis points). -/
def kAumBp : Nat := 2
/-- Art. 15(2), Table 1: K-CMH on segregated accounts, 0,4 %. -/
def kCmhSegBp : Nat := 40
/-- Art. 15(2), Table 1: K-CMH on non-segregated accounts, 0,5 %. -/
def kCmhNonSegBp : Nat := 50
/-- Art. 15(2), Table 1: K-ASA, 0,04 %. -/
def kAsaBp : Nat := 4
/-- Art. 15(2), Table 1: K-COH and K-DTF for cash trades, 0,1 %. -/
def kCashBp : Nat := 10
/-- Art. 15(2), Table 1: K-COH and K-DTF for derivatives, 0,01 %. -/
def kDerivBp : Nat := 1

/-- Arts. 16 and 24: the measured K-factor inputs (cents). -/
structure KMetrics where
  /-- Art. 17: AUM. -/
  aum : Nat := 0
  /-- Art. 18: CMH on segregated accounts. -/
  cmhSegregated : Nat := 0
  /-- Art. 18: CMH on non-segregated accounts. -/
  cmhNonSegregated : Nat := 0
  /-- Art. 19: ASA. -/
  asa : Nat := 0
  /-- Art. 20: COH, cash trades. -/
  cohCash : Nat := 0
  /-- Art. 20: COH, derivatives. -/
  cohDeriv : Nat := 0
  /-- Art. 33: DTF, cash trades. -/
  dtfCash : Nat := 0
  /-- Art. 33: DTF, derivatives. -/
  dtfDeriv : Nat := 0
  /-- Art. 21(1): K-NPR (Art. 22) or K-CMG (Art. 23), an amount. -/
  rtm : Nat := 0
  /-- Art. 26: K-TCD, an amount. -/
  kTcd : Nat := 0
  /-- Art. 39: K-CON, an amount. -/
  kCon : Nat := 0
  deriving DecidableEq, Repr

open EuLaw.Banking.Prudential (bpUp) in
/-- Art. 16: K-AUM. -/
def KMetrics.kAum (m : KMetrics) : Nat := bpUp kAumBp m.aum

open EuLaw.Banking.Prudential (bpUp) in
/-- Art. 16: K-CMH, segregated and non-segregated accounts. -/
def KMetrics.kCmh (m : KMetrics) : Nat :=
  bpUp kCmhSegBp m.cmhSegregated + bpUp kCmhNonSegBp m.cmhNonSegregated

open EuLaw.Banking.Prudential (bpUp) in
/-- Art. 16: K-ASA. -/
def KMetrics.kAsa (m : KMetrics) : Nat := bpUp kAsaBp m.asa

open EuLaw.Banking.Prudential (bpUp) in
/-- Art. 16: K-COH, cash trades and derivatives. -/
def KMetrics.kCoh (m : KMetrics) : Nat := bpUp kCashBp m.cohCash + bpUp kDerivBp m.cohDeriv

open EuLaw.Banking.Prudential (bpUp) in
/-- Art. 24: K-DTF, cash trades and derivatives. -/
def KMetrics.kDtf (m : KMetrics) : Nat := bpUp kCashBp m.dtfCash + bpUp kDerivBp m.dtfDeriv

/-- Art. 16: RtC = K-AUM + K-CMH + K-ASA + K-COH. -/
def KMetrics.rtc (m : KMetrics) : Nat := m.kAum + m.kCmh + m.kAsa + m.kCoh

/-- Art. 24: RtF = K-TCD + K-DTF + K-CON. -/
def KMetrics.rtf (m : KMetrics) : Nat := m.kTcd + m.kDtf + m.kCon

/-- Art. 15(1): K-factor requirement = RtC + RtM + RtF. -/
def KMetrics.requirement (m : KMetrics) : Nat := m.rtc + m.rtm + m.rtf

/-- Art. 15(1): the K-factor requirement is monotone in every measured input. -/
theorem kRequirement_mono (m n : KMetrics) (h1 : m.aum ≤ n.aum)
    (h2 : m.cmhSegregated ≤ n.cmhSegregated) (h3 : m.cmhNonSegregated ≤ n.cmhNonSegregated)
    (h4 : m.asa ≤ n.asa) (h5 : m.cohCash ≤ n.cohCash) (h6 : m.cohDeriv ≤ n.cohDeriv)
    (h7 : m.dtfCash ≤ n.dtfCash) (h8 : m.dtfDeriv ≤ n.dtfDeriv) (h9 : m.rtm ≤ n.rtm)
    (h10 : m.kTcd ≤ n.kTcd) (h11 : m.kCon ≤ n.kCon) : m.requirement ≤ n.requirement := by
  simp only [KMetrics.requirement, KMetrics.rtc, KMetrics.rtf, KMetrics.kAum, KMetrics.kCmh,
    KMetrics.kAsa, KMetrics.kCoh, KMetrics.kDtf, Prudential.bpUp, kAumBp, kCmhSegBp,
    kCmhNonSegBp, kAsaBp, kCashBp, kDerivBp]
  omega

/-- Art. 15(2), Table 1: client money on non-segregated accounts never costs less. -/
theorem nonSegregated_costlier (x : Nat) :
    Prudential.bpUp kCmhSegBp x ≤ Prudential.bpUp kCmhNonSegBp x := by
  simp only [Prudential.bpUp, kCmhSegBp, kCmhNonSegBp]; omega

/-- Art. 16 and Art. 12(1)(c) to (e): with no ASA, CMH or DTF, only AUM, COH, RtM, K-TCD and
    K-CON contribute. -/
theorem requirement_without_activity (m : KMetrics) (h1 : m.asa = 0) (h2 : m.cmhSegregated = 0)
    (h3 : m.cmhNonSegregated = 0) (h4 : m.dtfCash = 0) (h5 : m.dtfDeriv = 0) :
    m.requirement = m.kAum + m.kCoh + m.rtm + m.kTcd + m.kCon := by
  simp only [KMetrics.requirement, KMetrics.rtc, KMetrics.rtf, KMetrics.kCmh, KMetrics.kAsa,
    KMetrics.kDtf, Prudential.bpUp, h1, h2, h3, h4, h5]
  omega

/-- Helper for Arts. 17 to 20 and 33: arithmetic mean, rounded down (0 for no values). -/
def mean (xs : List Nat) : Nat := if xs.length = 0 then 0 else xs.sum / xs.length

/-- Art. 17(1): AUM from the monthly values of the previous 15 months, newest first: the three
    most recent are excluded and the remaining 12 averaged. -/
def aumAverage (monthlyNewestFirst : List Nat) : Nat := mean ((monthlyNewestFirst.drop 3).take 12)

/-- Arts. 18(1), 19(1), 20(1), 33(1): average of daily values, months newest first, after
    excluding the three most recent months and keeping `window` months. -/
def dailyAverage (window : Nat) (monthsNewestFirst : List (List Nat)) : Nat :=
  mean ((monthsNewestFirst.drop 3).take window).flatten

/-- Art. 18(1): CMH, six months out of the previous nine. -/
def cmhAverage : List (List Nat) → Nat := dailyAverage 6
/-- Art. 19(1): ASA, six months out of the previous nine. -/
def asaAverage : List (List Nat) → Nat := dailyAverage 6
/-- Art. 20(1): COH, three months out of the previous six. -/
def cohAverage : List (List Nat) → Nat := dailyAverage 3
/-- Art. 33(1): DTF, six months out of the previous nine. -/
def dtfAverage : List (List Nat) → Nat := dailyAverage 6

/-- Art. 17(1): the three most recent monthly values do not affect AUM. -/
theorem aum_ignores_recent (a b c a' b' c' : Nat) (rest : List Nat) :
    aumAverage (a :: b :: c :: rest) = aumAverage (a' :: b' :: c' :: rest) := by
  simp [aumAverage]

/-- Arts. 18(1) to 20(1), 33(1): the three most recent months do not affect the averages. -/
theorem daily_ignores_recent (w : Nat) (a b c a' b' c' : List Nat) (rest : List (List Nat)) :
    dailyAverage w (a :: b :: c :: rest) = dailyAverage w (a' :: b' :: c' :: rest) := by
  simp [dailyAverage]

/-- Art. 20(2), Art. 33(2), (3), Art. 24: a transaction for the COH and DTF measures. -/
structure Trade where
  /-- Art. 20(2)(a), 33(2)(a): amount paid or received; (b): notional of a derivative (cents). -/
  amount : Nat
  /-- Art. 20(2)(b), 33(2)(b): derivative. -/
  derivative : Bool := false
  /-- Art. 20(2), 33(2): interest rate derivative (notional adjusted for maturity). -/
  interestRate : Bool := false
  /-- Art. 20(2), 33(2): time to maturity in months. -/
  maturityMonths : Nat := 0
  /-- Art. 20(2) sixth subparagraph, Art. 33(3): executed in the firm's own name. -/
  ownName : Bool := false
  /-- Art. 20(2) fifth subparagraph: client portfolio for which K-AUM is already calculated. -/
  kaumCovered : Bool := false
  /-- Art. 20(2) last subparagraph: not executed because cancelled in time by the client. -/
  cancelledByClient : Bool := false
  /-- Art. 20(2) third subparagraph, Art. 33(3): portfolio management for investment funds. -/
  fundManagement : Bool := false
  deriving DecidableEq, Repr

/-- Art. 20(2), 33(2): value of a trade; interest rate derivatives are multiplied by the
    duration, time to maturity in years / 10 (months / 120). -/
def Trade.value (t : Trade) : Nat :=
  if t.derivative && t.interestRate then t.amount * t.maturityMonths / 120 else t.amount

/-- Art. 20(2): the trade counts for COH. -/
def Trade.inCoh (t : Trade) : Bool := !t.ownName && !t.kaumCovered && !t.cancelledByClient

/-- Art. 33(3) and Art. 24: the trade counts for DTF. -/
def Trade.inDtf (t : Trade) : Bool := t.ownName && !t.fundManagement

/-- Arts. 20(2) and 33(3): no trade counts both for COH and for DTF. -/
theorem coh_dtf_exclusive (t : Trade) : (t.inCoh && t.inDtf) = false := by
  cases h : t.ownName <;> simp [Trade.inCoh, Trade.inDtf, h]

/-- Art. 20(2): the daily COH value, cash trades (`derivs = false`) or derivatives. -/
def dailyCoh (derivs : Bool) (ts : List Trade) : Nat :=
  ((ts.filter (fun t => t.inCoh && t.derivative == derivs)).map Trade.value).sum

/-- Art. 33(2): the daily DTF value, cash trades or derivatives. -/
def dailyDtf (derivs : Bool) (ts : List Trade) : Nat :=
  ((ts.filter (fun t => t.inDtf && t.derivative == derivs)).map Trade.value).sum

/-- Helper for Art. 23(2): inserts a value in a list sorted in decreasing order. -/
def insertDesc (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if y < x then x :: y :: ys else y :: insertDesc x ys

/-- Helper for Art. 23(2): the values sorted in decreasing order. -/
def sortDesc (xs : List Nat) : List Nat := xs.foldr insertDesc []

/-- Art. 23(2): K-CMG, the third highest daily total margin over the preceding three months,
    times 1,3 (rounded up). -/
def kCmg (dailyMargins : List Nat) : Nat := (13 * (sortDesc dailyMargins).getD 2 0 + 9) / 10

/-- Art. 26, Table 2: counterparty types. -/
inductive Counterparty where
  /-- Central governments, central banks and public sector entities. -/
  | publicSector
  /-- Credit institutions and investment firms. -/
  | institution
  /-- Other counterparties. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 26, Table 2: risk factor (basis points). -/
def riskFactorBp : Counterparty → Nat
  | .publicSector => 160
  | .institution => 160
  | .other => 800

/-- Art. 32: CVA in tenths: 1,5, or 1 for the transactions of points (a) to (e). -/
def cvaTenths (listedTransaction : Bool) : Nat := if listedTransaction then 10 else 15

/-- Art. 26: K-TCD for one counterparty, 1,2 x EV x RF x CVA (cents, rounded up). EV is
    computed under Art. 27 (an input). -/
def kTcd (cp : Counterparty) (ev : Nat) (listedTransaction : Bool) : Nat :=
  (12 * ev * riskFactorBp cp * cvaTenths listedTransaction + 999999) / 1000000

/-- Art. 26, Table 2: other counterparties never cost less than institutions. -/
theorem kTcd_other_ge (ev : Nat) (b : Bool) : kTcd .institution ev b ≤ kTcd .other ev b := by
  cases b <;> simp only [kTcd, riskFactorBp, cvaTenths] <;> simp <;> omega

/-! ## Concentration risk (Art. 37) -/

/-- Art. 37(1): EUR 150 million, the CRR Art. 395(1) figure. -/
def institutionFloor : Nat := eur 150000000

/-- Art. 37(1): the same EUR 150 million as `Prudential.institutionFloor` (EUR million). -/
theorem institutionFloor_crr : institutionFloor = eur (Prudential.institutionFloor * 1000000) := by
  decide

/-- Art. 37(1): limit for one client or group of connected clients (cents). -/
def concentrationLimit (ownFunds : Nat) (institutionClient : Bool) : Nat :=
  if institutionClient then min (max (ownFunds / 4) institutionFloor) ownFunds else ownFunds / 4

/-- Art. 37(1) third subparagraph: the limit never exceeds own funds. -/
theorem concentrationLimit_le (o : Nat) (b : Bool) : concentrationLimit o b ≤ o := by
  unfold concentrationLimit; cases b <;> simp <;> omega

/-- Art. 37(1): the limit is at least 25 % of own funds. -/
theorem quarter_le_concentrationLimit (o : Nat) (b : Bool) : o / 4 ≤ concentrationLimit o b := by
  unfold concentrationLimit; cases b <;> simp <;> omega

/-- Art. 37(2): exposure value excess, EV - L. -/
def exposureExcess (ev ownFunds : Nat) (institutionClient : Bool) : Nat :=
  ev - concentrationLimit ownFunds institutionClient

/-! ## Liquidity (Arts. 43 to 45) -/

/-- Art. 43(1)(b): EUR 50 million cap on the Art. 15 assets of Delegated Regulation 2015/61. -/
def art15AssetsCap : Nat := eur 50000000

/-- Art. 45: 1,6 % of guarantees to clients (basis points). -/
def guaranteeBp : Nat := 160

/-- Art. 43(1), (2), (3): holdings by category (cents). -/
structure LiquidAssets where
  /-- Art. 43(1)(a): assets of Arts. 10 to 13 of Delegated Regulation 2015/61, after haircuts. -/
  hqla : Nat := 0
  /-- Art. 43(1)(b): assets of Art. 15 of Delegated Regulation 2015/61, after haircuts. -/
  art15Assets : Nat := 0
  /-- Art. 43(1)(c): other financial instruments traded on a liquid venue, market value. -/
  otherInstruments : Nat := 0
  /-- Art. 43(1)(d): unencumbered short-term deposits at a credit institution. -/
  deposits : Nat := 0
  /-- Art. 43(3): receivables and fees receivable within 30 days, nominal. -/
  receivables : Nat := 0
  /-- Art. 43(2): cash, deposits and instruments belonging to clients. -/
  clientAssets : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 43(1): the minimum liquidity requirement, one third of the fixed overheads
    requirement (rounded up). -/
def minLiquidity (forAmount : Nat) : Nat := (forAmount + 2) / 3

/-- Art. 43(3): receivables may count (SNIs, and firms that neither deal on own account nor
    underwrite). -/
def receivablesEligible (sni : Bool) (l : Licence) : Bool :=
  sni || !(l.services.any isDealingOrUnderwriting)

/-- Art. 43(1) (a) to (d), (2), (3): the liquid assets counted, for a fixed overheads
    requirement `forAmount`. -/
def LiquidAssets.counted (a : LiquidAssets) (forAmount : Nat) (receivablesOk : Bool) : Nat :=
  a.hqla + min a.art15Assets art15AssetsCap + a.otherInstruments * 45 / 100 + a.deposits +
    (if receivablesOk then min (a.receivables / 2) (minLiquidity forAmount / 3) else 0)

/-- Art. 43(2): client assets never count. -/
theorem clientAssets_ignored (a : LiquidAssets) (f : Nat) (b : Bool) (x : Nat) :
    ({ a with clientAssets := x }).counted f b = a.counted f b := rfl

/-- Art. 43(3)(a): receivables count for at most one third of the minimum requirement. -/
theorem receivables_capped (a : LiquidAssets) (f : Nat) (b : Bool) :
    a.counted f b ≤ ({ a with receivables := 0 }).counted f b + minLiquidity f / 3 := by
  unfold LiquidAssets.counted; cases b <;> simp <;> omega

/-- Arts. 43(1) and 45: the liquidity requirement (cents). An exempted SNI keeps the Art. 45
    add-on. -/
def liquidityRequirement (exempted : Bool) (forAmount guarantees : Nat) : Nat :=
  (if exempted then 0 else minLiquidity forAmount) + Prudential.bpUp guaranteeBp guarantees

/-- Art. 43(1) second subparagraph: only an SNI can be exempted by the authority. -/
def exempted (sni authorityExempts : Bool) : Bool := sni && authorityExempts

/-- Arts. 43 and 45: compliance with the liquidity requirement. -/
def meetsLiquidity (a : LiquidAssets) (sni authorityExempts : Bool) (l : Licence)
    (forAmount guarantees : Nat) : Bool :=
  decide (liquidityRequirement (exempted sni authorityExempts) forAmount guarantees ≤
    a.counted forAmount (receivablesEligible sni l))

/-- Art. 43(1): without exemption, the requirement covers one third of the fixed overheads
    requirement. -/
theorem liquidity_third (f g : Nat) : f ≤ 3 * liquidityRequirement false f g := by
  simp only [liquidityRequirement, minLiquidity, Prudential.bpUp]; simp; omega

/-- Art. 43(1) second subparagraph: a firm that is not an SNI cannot be exempted. -/
theorem nonSni_not_exempted (b : Bool) : exempted false b = false := rfl

/-- Art. 45: guarantees to clients never lower the requirement. -/
theorem liquidity_mono_guarantees (e : Bool) (f : Nat) {g h : Nat} (hg : g ≤ h) :
    liquidityRequirement e f g ≤ liquidityRequirement e f h := by
  simp only [liquidityRequirement, Prudential.bpUp, guaranteeBp]; omega

/-- Art. 44(2): the date by which compliance with Art. 43(1) is restored after a reduction,
    30 days computed under Reg. 1182/71. -/
def restoreBy (hol : List Date) (reduction : Date) : Date :=
  periodEndDate hol reduction (.days 30)

/-! ## Reporting (Art. 54) -/

/-- Art. 54(1): reporting interval in months: quarterly, annually for SNIs. -/
def reportingIntervalMonths (sni : Bool) : Nat := if sni then 12 else 3

/-! ## Dates and transitional provisions (Arts. 57 and 66) -/

/-- Art. 66(1): publication in OJ L 314, 5.12.2019. -/
def published : Date := ⟨2019, 12, 5⟩

/-- Art. 66(1): entry into force, the twentieth day after publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 66(1): the Regulation entered into force on 25 December 2019. -/
theorem inForce_eq : inForce = ⟨2019, 12, 25⟩ := by decide

/-- Art. 66(2): date of application, 26 June 2021. -/
def application : Date := ⟨2021, 6, 26⟩

/-- Art. 57(3), (4), (6): end of the five-year transitional period (26 June 2026, first day
    on which it no longer runs). -/
def transitionalEnd : Date := application.addMonths 60

/-- Art. 57(3), (4), (6): the five years end on 26 June 2026. -/
theorem transitionalEnd_eq : transitionalEnd = ⟨2026, 6, 26⟩ := by decide

/-- Art. 57(3), (4), (6): the transitional lower requirements are available on day `d`. -/
def transitionalAvailable (d : Date) : Bool :=
  decide (application ≤ d) && decide (d < transitionalEnd)

/-- Art. 57(1): Arts. 43 to 51 apply on day `d` (from 26 June 2026 for commodity and emission
    allowance dealers). -/
def liquidityApplies (commodityDealer : Bool) (d : Date) : Bool :=
  decide (application ≤ d) && (!commodityDealer || decide (transitionalEnd ≤ d))

/-- Art. 57(4)(c): floor of the permanent minimum capital requirement, EUR 50 000 plus at least
    EUR 5 000 a year (`years` full years since 26 June 2021). -/
def floor57_4c (years : Nat) : Nat := eur 50000 + years * eur 5000

/-- Art. 57(6): floor of the own funds requirement, EUR 250 000 plus at least EUR 100 000 a
    year. -/
def floor57_6 (years : Nat) : Nat := eur 250000 + years * eur 100000

/-- Art. 57: the transitional period and the commodity dealers' liquidity start coincide: on
    any day, exactly one of the two holds for a commodity dealer after 26 June 2021. -/
theorem transition_then_liquidity (d : Date) (h : application ≤ d) :
    transitionalAvailable d = !liquidityApplies true d := by
  have e1 : (transitionalEnd ≤ d) = (transitionalEnd.toDays ≤ d.toDays) := rfl
  have e2 : (d < transitionalEnd) = (d.toDays < transitionalEnd.toDays) := rfl
  simp only [transitionalAvailable, liquidityApplies, e1, e2, decide_eq_true h]
  by_cases h2 : transitionalEnd.toDays ≤ d.toDays
  · have h3 : ¬ d.toDays < transitionalEnd.toDays := by omega
    simp [h2, h3]
  · have h3 : d.toDays < transitionalEnd.toDays := by omega
    simp [h2, h3]

end EuLaw.Banking.InvestmentFirms
