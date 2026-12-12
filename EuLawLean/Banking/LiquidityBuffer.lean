import EuLawLean.Banking.Prudential

/-!
# Liquidity buffer under Delegated Regulation (EU) 2015/61

Original <https://eur-lex.europa.eu/eli/reg_del/2015/61/oj>. Consolidation and Annex I checked
against CELLAR on 12 December 2026: <https://eur-lex.europa.eu/eli/reg_del/2015/61/2022-07-08/eng>
(02015R0061-20220708, including 2018/1620 and 2022/786). The current Annex I deducts excess
calculated on *adjusted* assets from the stock held on the calculation date.

The asset selection examples concern directly held corporate debt and Union covered bonds in
the ordinary (unhedged) route. Source classifications, the general and operational findings
and continuous cover-pool compliance are inputs. Separate rules, including CIUs, hedges,
special facilities, encumbered cover pools, temporary continued recognition and currency
derogations, must be assessed separately before passing holdings to the composition formula.
Values transferred at unwind are post-haircut, operationally available amounts. Stock units
are ten-thousandths of a cent; the final rational value is in cents, without rounding.
-/

namespace EuLaw.Banking.LiquidityBuffer

open EuLaw.Time
open EuLaw.Banking.Prudential (Liquidity lcrScale)

/-- Art. 17 and Annex I(3)(a)-(d), in 1/10,000 of one cent after haircuts. The first
bucket excludes extremely high quality covered bonds; the second contains only those bonds. -/
structure Stock where
  level1 : Nat := 0
  level1Covered : Nat := 0
  level2A : Nat := 0
  level2B : Nat := 0
  deriving DecidableEq, Repr

/-- Annex I(2)-(4): sum all four distinct buckets. -/
def Stock.total (s : Stock) : Nat := s.level1 + s.level1Covered + s.level2A + s.level2B

/-- Annex I(3): aggregate stock and the two directions of settlement by bucket. -/
def Stock.plus (a b : Stock) : Stock :=
  ⟨a.level1 + b.level1, a.level1Covered + b.level1Covered, a.level2A + b.level2A, a.level2B + b.level2B⟩

/-- Annex I(3): return no adjusted stock if more is returned than is available in any
bucket. A shortage of level 2A cannot silently draw on level 1. -/
def Stock.minus? (a b : Stock) : Option Stock :=
  if b.level1 ≤ a.level1 && b.level1Covered ≤ a.level1Covered &&
      b.level2A ≤ a.level2A && b.level2B ≤ a.level2B then
    some ⟨a.level1 - b.level1, a.level1Covered - b.level1Covered, a.level2A - b.level2A, a.level2B - b.level2B⟩
  else none

/-- Art. 6 and Art. 9. These two findings cover all applicable general and operational
requirements for the asset, independently of its classification under Chapter 2. -/
structure Eligibility where
  generalArticle7 : Bool
  operationalArticle8 : Bool
  deriving Repr

/-- Arts. 9-12. Direct unhedged positions with a known classification: ordinary level 1,
extremely high quality covered bond, level 2A, or the Art. 12(1)(b) corporate debt route. -/
inductive DirectClass where
  | ordinaryLevel1 | coveredLevel1 | level2A | corporateLevel2B
  deriving DecidableEq, Repr

/-- Art. 10(2), Art. 11(2) and Art. 12(2)(b): minimum haircuts in basis points for the
specified direct classes. CIU shares/units do not use this table. -/
def DirectClass.minimumHaircut : DirectClass → Nat
  | .ordinaryLevel1 => 0
  | .coveredLevel1 => 700
  | .level2A => 1500
  | .corporateLevel2B => 5000

/-- Arts. 6 and 9-12. Start from market value in cents and the actual haircut in whole
basis points. Fail on missing eligibility, an insufficient haircut, or one above 100%.
Multiplication retains the full fractional-cent post-haircut value in stock units. -/
def directHolding (e : Eligibility) (asset : DirectClass) (marketValueCents haircutBP : Nat) :
    Option Stock := do
  if !e.generalArticle7 || !e.operationalArticle8 || haircutBP < asset.minimumHaircut ||
      haircutBP > 10000 then none
  else
    let amount := marketValueCents * (10000 - haircutBP)
    return match asset with
    | .ordinaryLevel1 => { level1 := amount }
    | .coveredLevel1 => { level1Covered := amount }
    | .level2A => { level2A := amount }
    | .corporateLevel2B => { level2B := amount }

/-- Art. 11(1)(e) and Art. 12(1)(b). Use the nominated ECAI's applicable CRR step,
the euro-equivalent issue size and original time to maturity (valid civil dates).
The separate Art. 12(3) authorisation for certain non-interest-bearing securities is outside
this ordinary corporate debt route. -/
def corporateDebtClass (creditStep : Nat) (issueSizeCents : Nat) (issue maturity : Date) :
    Option DirectClass :=
  if issueSizeCents < 25_000_000_000 || maturity < issue || issue.addMonths 120 < maturity then none
  else if creditStep == 1 then some .level2A
  else if creditStep == 2 || creditStep == 3 then some .corporateLevel2B else none

/-- Art. 10(1)(f)(v), Art. 11(1)(c)(v). An unrated issue uses its assigned risk weight;
a rated issue uses the nominated ECAI's long-term step or equivalent short-term step. -/
inductive CoveredCredit where
  | rated (step : Nat)
  | unrated (riskWeightBP : Nat)
  deriving DecidableEq, Repr

/-- Art. 10(1)(f), Art. 11(1)(c). For a legacy issue the UCITS conditions must have
been met under the law at issuance and the preferential treatment must persist to maturity.
Overcollateralisation is evidenced by the minimum cover maintained over the relevant period,
in basis points in excess of the required cover. -/
structure UnionCoveredBond where
  issueDate : Date
  directive2019CoveredBond : Bool
  legacyUCITSEligible : Bool
  institutionExposuresComplyWithCRR : Bool
  issueSizeCents : Nat
  credit : CoveredCredit
  minimumExcessCoverBP : Nat
  deriving Repr

/-- Art. 10(1)(f) and Art. 11(1)(c). A rated step-1 issue below EUR 500m can use the
2% cover exception for level 2A at or above EUR 250m. Other ordinary level 2A cases need
7% excess cover. A finding of none addresses these two categories only. -/
def UnionCoveredBond.classify (b : UnionCoveredBond) : Option DirectClass :=
  let eligibleForm := b.directive2019CoveredBond ||
    (decide (b.issueDate < (⟨2022, 7, 8⟩ : Date)) && b.legacyUCITSEligible)
  let large := decide (50_000_000_000 ≤ b.issueSizeCents)
  if !eligibleForm || !b.institutionExposuresComplyWithCRR || b.issueSizeCents < 25_000_000_000 then none
  else if large && (b.credit == .rated 1 || b.credit == .unrated 1000) && b.minimumExcessCoverBP ≥ 200 then
    some .coveredLevel1
  else if (b.credit == .rated 1 || b.credit == .rated 2 || b.credit == .unrated 2000) &&
      b.minimumExcessCoverBP ≥ (if !large && b.credit == .rated 1 then 200 else 700) then
    some .level2A
  else none

/-- Art. 17(2), Annex I(3) as amended by 2018/1620. The current text lists three kinds
of transaction. The mere fact that a derivative has collateral does not add a fourth kind. -/
inductive TransactionKind where
  | securedFunding | securedLending | collateralSwap | other
  deriving DecidableEq, Repr

/-- Art. 17(4)(a),(c). National central banks of Eurosystem and other Member States have
different consultation requirements. A third-country central bank is not a qualifying counterparty. -/
inductive Counterparty where
  | ecb | eurosystemNationalCentralBank | otherMemberStateCentralBank | other
  deriving DecidableEq, Repr

/-- Art. 17(4). The competent authority actually granted a case-specific waiver for the
specified transaction or portion, after the applicable consultations, amid exceptional
circumstances posing a systemic risk to the banking sector of one or more Member States. -/
structure Waiver where
  authorityGranted : Bool
  exceptionalSystemicBankingRisk : Bool
  consultedCounterpartyBeforeGrant : Bool
  consultedECBBeforeGrant : Bool
  deriving Repr

/-- Art. 17(4)(a)-(c). If the counterparty is the ECB, consultation with that counterparty
already is ECB consultation. A Eurosystem national central bank requires consultation with both. -/
def Waiver.applies (w : Waiver) (counterparty : Counterparty) : Bool :=
  w.authorityGranted && w.exceptionalSystemicBankingRisk && w.consultedCounterpartyBeforeGrant &&
  match counterparty with
  | .ecb | .otherMemberStateCentralBank => true
  | .eurosystemNationalCentralBank => w.consultedECBBeforeGrant
  | .other => false

/-- Art. 17(2), Annex I(3). A liquid leg is identified even if its recognised value after
haircuts happens to be zero. A non-liquid leg brings no eligible value into the stock. -/
inductive Leg where
  | liquid (stock : Stock)
  | nonLiquid
  deriving Repr

/-- Annex I(3). Post-haircut eligible stock delivered on this leg at maturity. -/
def Leg.stock : Leg → Stock
  | .liquid s => s
  | .nonLiquid => {}

/-- Art. 17(2): at least one exchanged leg must be liquid. -/
def Leg.isLiquid : Leg → Bool
  | .liquid _ => true
  | .nonLiquid => false

/-- Art. 17(2),(4), Annex I(3). A transaction outstanding on the calculation date,
with calendar days remaining to maturity. Directions are from the reporting bank's
perspective at unwind. For a partial waiver, split off exactly the portion covered by the
authority's decision as a separate entry; the other portion must unwind normally. -/
structure Unwind where
  kind : TransactionKind
  daysToMaturity : Nat
  receivedAtMaturity : Leg
  deliveredAtMaturity : Leg
  counterparty : Counterparty := .other
  waiver : Option Waiver := none
  deriving Repr

/-- Art. 17(2),(4). A waiver with unmet prerequisites cannot remove an otherwise required unwind. -/
def Unwind.required (t : Unwind) : Bool :=
  t.kind != .other && decide (t.daysToMaturity ≤ 30) &&
  (t.receivedAtMaturity.isLiquid || t.deliveredAtMaturity.isLiquid) &&
  !t.waiver.any (fun w => w.applies t.counterparty)

/-- Annex I(3). Aggregate all relevant settlements before subtracting deliveries to avoid
order-dependent truncation. Inputs must reconcile by bucket; each transaction or split
portion is supplied once. -/
def adjustedStock (current : Stock) (transactions : List Unwind) : Option Stock :=
  let transfers := transactions.foldl (fun (acc : Stock × Stock) t =>
    if t.required then
      (acc.1.plus t.receivedAtMaturity.stock, acc.2.plus t.deliveredAtMaturity.stock)
    else acc) ({}, {})
  (current.plus transfers.1).minus? transfers.2

/-- Art. 17(1),(3) and Annex I(4). The existing Prudential composition calculation retains
only assets meeting the 30% non-covered level 1 floor, the 60% aggregate level 1 floor
and the 15% level 2B ceiling. Its result has the additional exact 3060 scale. -/
def Stock.retainedScaled (s : Stock) : Nat :=
  Liquidity.bufferScaled
    { level1 := s.level1, level1CB := s.level1Covered, level2A := s.level2A,
      level2B := s.level2B, outflows := 0 }

/-- Annex I(4)(e)-(h). The four explicit bounds are exactly the retained stock computed
by the bucket algorithm. Multiplication by 3060 clears all three statutory denominators. -/
theorem Stock.retained_eq_annex (s : Stock) :
    s.retainedScaled = min (3060 * s.total) (min (10200 * s.level1)
      (min (5100 * (s.level1 + s.level1Covered))
        (3600 * (s.level1 + s.level1Covered + s.level2A)))) := by
  let l : Liquidity :=
    { level1 := s.level1, level1CB := s.level1Covered, level2A := s.level2A,
      level2B := s.level2B, outflows := 0 }
  change 3060 * s.level1 + l.cb + l.l2a + l.l2b =
    min (3060 * (s.level1 + s.level1Covered + s.level2A + s.level2B)) _
  have covered : l.cb = min (3060 * s.level1Covered) (7140 * s.level1) := rfl
  have twoA : l.l2a = min (3060 * s.level2A)
      (min (2 * (3060 * s.level1 + l.cb) / 3) (7140 * s.level1 - l.cb)) := rfl
  have twoB : l.l2b = min (3060 * s.level2B)
      (min (3 * (3060 * s.level1 + l.cb + l.l2a) / 17)
        (min (2 * (3060 * s.level1 + l.cb) / 3 - l.l2a)
          (7140 * s.level1 - l.cb - l.l2a))) := rfl
  by_cases fullCovered : 7140 * s.level1 ≤ 3060 * s.level1Covered
  · rw [Nat.min_eq_right fullCovered] at covered
    have noA : l.l2a = 0 := by rw [covered] at twoA; omega
    have noB : l.l2b = 0 := by rw [covered, noA] at twoB; omega
    rw [covered, noA, noB]
    omega
  · rw [Nat.min_eq_left (by omega)] at covered
    rw [covered] at twoA twoB ⊢
    have exact60 : 2 * (3060 * s.level1 + 3060 * s.level1Covered) / 3 =
        2040 * (s.level1 + s.level1Covered) := by omega
    rw [exact60] at twoA twoB
    by_cases allA : l.l2a = 3060 * s.level2A
    · rw [allA] at twoB ⊢
      have exact85 : 3 * (3060 * s.level1 + 3060 * s.level1Covered + 3060 * s.level2A) / 17 =
          540 * (s.level1 + s.level1Covered + s.level2A) := by omega
      rw [exact85] at twoB
      omega
    · have other : l.l2a = 2040 * (s.level1 + s.level1Covered) ∨
          l.l2a = 7140 * s.level1 - 3060 * s.level1Covered := by omega
      rcases other with cap60 | cap30
      · have noB : l.l2b = 0 := by omega
        rw [noB, cap60]
        omega
      · have noB : l.l2b = 0 := by omega
        rw [noB, cap30]
        omega

/-- Annex I(2)-(4). The haircut-adjusted stock currently held loses the excess measured
on the stock *after* unwind. The deduction cannot exceed today's stock; the Nat subtraction
implements exactly this cap. The result is in cents as an exact rational. -/
def bufferCents (current adjusted : Stock) : Rat :=
  let excess := lcrScale * adjusted.total - adjusted.retainedScaled
  let retained := lcrScale * current.total - excess
  (retained : Rat) / (3060 * 10000)

/-- Art. 17 and Annex I. End-to-end result in cents, or none if the submitted movements
cannot form a nonnegative post-unwind stock. -/
def computedBufferCents (current : Stock) (transactions : List Unwind) : Option Rat :=
  (adjustedStock current transactions).map (bufferCents current)

/-- Annex I(2)-(4). When the adjusted and current stocks coincide, the new computation
agrees exactly with the existing Prudential buffer, including fractional cents. -/
theorem buffer_without_adjustment (s : Stock) :
    bufferCents s s = (s.retainedScaled : Rat) / (3060 * 10000) := by
  let l : Liquidity :=
    { level1 := s.level1, level1CB := s.level1Covered, level2A := s.level2A,
      level2B := s.level2B, outflows := 0 }
  have bound : s.retainedScaled ≤ lcrScale * s.total := Prudential.buffer_le_sum l
  have eqn : lcrScale * s.total - (lcrScale * s.total - s.retainedScaled) = s.retainedScaled := by omega
  simp [bufferCents, eqn]

/-- Art. 17(2): a transaction outside the thirty-day window cannot change the adjusted stock. -/
theorem outside_window_no_unwind (t : Unwind) (h : 30 < t.daysToMaturity) :
    t.required = false := by simp [Unwind.required, Nat.not_le.mpr h]

end EuLaw.Banking.LiquidityBuffer
