/-!
# Basic Anti-Dumping Regulation (EU) 2016/1036: determination of dumping, Art. 2

Source: Regulation (EU) 2016/1036 of the European Parliament and of the Council of 8 June 2016
on protection against dumped imports from countries not members of the European Union
(codification), OJ L 176, 30.6.2016, p. 21, consolidated version 02016R1036-20200811 retrieved
from CELLAR on 10 December 2026. Amendments (CELLAR `amends` relation, checked on the same day):

* Regulation (EU) 2017/2321 (M1): Art. 2(6a), significant distortions; new Art. 2(7), limited to
  non-WTO countries listed in Annex I to Regulation (EU) 2015/755; transitional Art. 11(3), (4).
* Regulation (EU) 2018/825 (M2, "modernisation"): Art. 7(1) timing, pre-disclosure, Art. 7(2a) to
  (2d) (raw material distortions, target profit of at least 6 %, MEA and ILO costs), Art. 9(3)
  and (4), Art. 17(1), (2), SME helpdesk, trade unions.
* Commission Delegated Regulation (EU) 2020/1173 (M3): replaces Art. 19a, pre-disclosure four
  weeks (from three) for investigations initiated after its entry into force.

No amendment was adopted in 2021 to 2026: the 2025 and 2026 acts that cite the Regulation
(for example Regulations (EU) 2026/366, 2026/843, 2026/1747) are case-specific measures
(registration, new exporting producer treatment), and no Commission proposal to amend it was
pending on 10 December 2026.

## What this module models (Art. 2)

* Art. 2(1), (2): normal value on domestic sales in the ordinary course of trade, which are used
  if their volume is 5 % or more of the sales volume to the Union.
* Art. 2(4): sales below unit cost may be disregarded only if made in substantial quantities:
  the weighted average selling price is below the weighted average unit cost, or the volume sold
  below unit cost is not less than 20 % of the sales used; prices above the weighted average cost
  of the investigation period are deemed to recover costs (second subparagraph).
* Art. 2(3), (6): constructed normal value: cost of production plus SG&A and profit.
* Art. 2(6a) (2017/2321): where significant distortions exist in the exporting country, the
  normal value is constructed exclusively from undistorted costs and benchmarks (representative
  country, international prices, or domestic costs positively established not to be distorted),
  with an undistorted and reasonable amount for SG&A and profit; parties get 10 days to comment
  on the sources.
* Art. 2(7): non-WTO countries listed in Annex I to Regulation 2015/755: representative country
  (10 days to comment on the country envisaged).
* Art. 2(8), (9): export price, or constructed export price (resale price to the first
  independent buyer less costs between importation and resale and a reasonable margin for SG&A
  and profit).
* Art. 2(10): fair comparison at the same level of trade, with adjustments (a) to (k); (b)
  (import charges and indirect taxes) is an adjustment "to the normal value"; duplication is to
  be avoided.
* Art. 2(11), (12): the margin is the amount by which the normal value exceeds the export price,
  normally weighted average to weighted average (W-W) or transaction to transaction; weighted
  average to transaction (W-T) only for targeted dumping.

## Zeroing

The Regulation does not mention "zeroing". In Case C-351/04 Ikea Wholesale, EU:C:2007:547,
paras. 55 to 57 and operative part 1, the Court of Justice held that applying zeroing of negative
dumping margins per product type, when comparing weighted averages under Art. 2(11), is a
manifest error of assessment because the comparison then does not reflect all comparable export
prices; Regulation 2398/97 (cotton-type bed linen) was invalid to that extent (following the WTO
Appellate Body in EC - Bed Linen, WT/DS141/AB/R). Here the margin is computed per product type
(the "model" or PCN) and the per-type results, positive and negative, are summed: `wwAmount`.
`zeroedAmount` computes the prohibited method, to state the theorems that zeroing can only
inflate the margin and can create a margin where none exists.

## Units and rounding

Prices and values are natural numbers of cents (or any smallest currency unit). Signed amounts
(per-type margins, which may be negative) are integers. Unit values from totals are rounded down
(`value / qty`), which favours the exporter for the normal value. Margins in percent are
reported in basis points of the CIF Union frontier value (`Art. 9(3)`: "expressed as a
percentage of the export price"), rounded towards negative infinity (`Int.ediv`); every
threshold test is made exactly on the amounts, without rounding.

Not modelled: the like-product and product-type definitions (taken as given), the choice of the
representative country and benchmarks under Art. 2(6a)(a) (their outcome is an input), currency
conversion (Art. 2(10)(j)), the W-T and T-T methods, and start-up cost adjustments (Art. 2(5)).
-/

namespace EuLaw.Trade.Dumping

/-! ## Sales and weighted averages -/

/-- One sale (or a group of sales at the same unit price): quantity and net unit price, in
    cents. -/
structure Sale where
  qty : Nat
  price : Nat
  deriving DecidableEq, Repr

/-- Total quantity. -/
def totalQty : List Sale → Nat
  | [] => 0
  | s :: l => s.qty + totalQty l

/-- Total value (quantity times unit price). -/
def totalValue : List Sale → Nat
  | [] => 0
  | s :: l => s.qty * s.price + totalValue l

/-- Weighted average unit price, rounded down (0 if no quantity). -/
def wavgPrice (l : List Sale) : Nat := totalValue l / totalQty l

/-! ## Normal value (Art. 2(1) to 2(7)) -/

/-- Art. 2(2): domestic sales are representative if their volume is 5 % or more of the sales
    volume of the product to the Union. (A lower volume may still be used when the prices are
    representative: `lowerVolumeAccepted`.) -/
def representative (domesticQty unionQty : Nat) (lowerVolumeAccepted : Bool := false) : Bool :=
  decide (5 * unionQty ≤ 100 * domesticQty) || lowerVolumeAccepted

/-- Art. 2(4) second subparagraph: a sale below unit cost at the time of sale whose price is at
    or above the weighted average unit cost of the investigation period recovers costs; so a sale
    is "below cost" for Art. 2(4) iff its price is below that weighted average cost. -/
def belowCost (wavgCost : Nat) (s : Sale) : Bool := decide (s.price < wavgCost)

/-- The sales below cost. -/
def belowCostSales (wavgCost : Nat) (l : List Sale) : List Sale := l.filter (belowCost wavgCost)

/-- The sales at or above cost (in the ordinary course of trade by reason of price). -/
def profitableSales (wavgCost : Nat) (l : List Sale) : List Sale :=
  l.filter (fun s => !belowCost wavgCost s)

/-- Art. 2(4) third subparagraph: sales below cost are made in substantial quantities when the
    weighted average selling price is below the weighted average unit cost, or the volume sold
    below cost is not less than 20 % of the sales used to determine normal value. -/
def substantialBelowCost (wavgCost : Nat) (l : List Sale) : Bool :=
  decide (totalValue l < wavgCost * totalQty l) ||
  decide (100 * totalQty (belowCostSales wavgCost l) ≥ 20 * totalQty l)

/-- Art. 2(4): the sales used to determine normal value. Below-cost sales are disregarded only
    if made in substantial quantities (the extended period, normally one year and at least six
    months, is taken to be the investigation period). -/
def ordinaryCourseSales (wavgCost : Nat) (l : List Sale) : List Sale :=
  if substantialBelowCost wavgCost l then profitableSales wavgCost l else l

/-- The basis on which the normal value is established. -/
inductive NVBasis where
  /-- Art. 2(1), (2): domestic prices in the ordinary course of trade. -/
  | domesticPrices
  /-- Art. 2(3), (6): cost of production plus SG&A and profit. -/
  | constructedValue
  /-- Art. 2(6a): constructed exclusively from undistorted costs and benchmarks. -/
  | undistortedBenchmarks
  /-- Art. 2(7): non-WTO country listed in Annex I to Regulation 2015/755: representative
      country. -/
  | representativeCountry
  deriving DecidableEq, Repr

/-- Facts of one exporting producer relevant to the choice of normal value. -/
structure NVFacts where
  /-- The exporting country is not a WTO member and is listed in Annex I to Regulation
      2015/755 at the date of initiation (Art. 2(7)). -/
  nonWTOAnnexI : Bool := false
  /-- Significant distortions within the meaning of Art. 2(6a)(b) are found. -/
  significantDistortions : Bool := false
  /-- A particular market situation that prevents a proper comparison (Art. 2(3)). -/
  particularMarketSituation : Bool := false
  /-- Domestic sales of the like product. -/
  domestic : List Sale
  /-- Sales volume of the product under consideration to the Union. -/
  unionQty : Nat
  /-- Weighted average unit cost of production plus SG&A over the investigation period. -/
  wavgCost : Nat
  /-- Art. 2(2) second sentence: prices representative despite a volume below 5 %. -/
  lowerVolumeAccepted : Bool := false
  deriving Repr

/-- The basis of the normal value. Art. 2(7) and Art. 2(6a) displace the general rules; otherwise
    domestic prices are used if domestic sales are representative (Art. 2(2)), some sales are in
    the ordinary course of trade (Art. 2(4)), and there is no particular market situation
    (Art. 2(3)); failing that, the normal value is constructed. -/
def NVFacts.basis (f : NVFacts) : NVBasis :=
  if f.nonWTOAnnexI then .representativeCountry
  else if f.significantDistortions then .undistortedBenchmarks
  else if representative (totalQty f.domestic) f.unionQty f.lowerVolumeAccepted &&
      totalQty (ordinaryCourseSales f.wavgCost f.domestic) != 0 &&
      !f.particularMarketSituation then .domesticPrices
  else .constructedValue

/-- Per-unit elements of a constructed normal value (Art. 2(3), (6) and (6a)(a)): cost of
    production, SG&A, profit. Under Art. 2(6a) they are the undistorted figures. -/
structure CostBuildUp where
  production : Nat
  sga : Nat
  profit : Nat
  deriving DecidableEq, Repr

/-- The constructed unit normal value. -/
def CostBuildUp.value (c : CostBuildUp) : Nat := c.production + c.sga + c.profit

/-- The unit normal value: weighted average of the ordinary-course domestic sales, or the
    constructed value (domestic costs for Art. 2(3), undistorted ones for Art. 2(6a), the
    representative-country value for Art. 2(7)), which is an input. -/
def NVFacts.normalValue (f : NVFacts) (constructed : CostBuildUp) : Nat :=
  match f.basis with
  | .domesticPrices => wavgPrice (ordinaryCourseSales f.wavgCost f.domestic)
  | _ => constructed.value

/-! ## Export price (Art. 2(8), (9)) -/

/-- Art. 2(9): constructed export price at the Union frontier level: resale price to the first
    independent buyer, less all costs incurred between importation and resale (including duties
    and taxes) and a reasonable margin for SG&A and profit. Truncated at 0. -/
def constructedExportPrice (resalePrice costsAfterImport sgaAndProfit : Nat) : Nat :=
  resalePrice - costsAfterImport - sgaAndProfit

/-! ## Fair comparison (Art. 2(10)) -/

/-- Art. 2(10)(a) to (k): factors for which an adjustment may be made. -/
inductive Factor where
  | physicalCharacteristics
  | importChargesIndirectTaxes
  | discountsRebatesQuantities
  | levelOfTrade
  | transportInsuranceHandling
  | packing
  | credit
  | afterSalesCosts
  | commissions
  | currencyConversion
  | other
  deriving DecidableEq, Repr

/-- The price an adjustment applies to. -/
inductive Side where
  | normalValue
  | exportPrice
  deriving DecidableEq, Repr

/-- An adjustment, as a per-unit amount (in cents) deducted from the price on its side; it is
    signed because physical-characteristics adjustments may go either way. -/
structure Adjustment where
  factor : Factor
  side : Side
  amount : Int
  deriving DecidableEq, Repr

/-- Art. 2(10)(b) allows the import-charges adjustment only on the normal value, and "any
    duplication when making adjustments shall be avoided": at most one adjustment per factor and
    side. -/
def validAdjustments : List Adjustment → Bool
  | [] => true
  | a :: l =>
      !(a.factor == .importChargesIndirectTaxes && a.side == .exportPrice) &&
      !(l.any fun b => b.factor == a.factor && b.side == a.side) && validAdjustments l

/-- Total deduction on one side. -/
def deduction (s : Side) : List Adjustment → Int
  | [] => 0
  | a :: l => (if a.side = s then a.amount else 0) + deduction s l

/-- Price brought to the comparison level (normally ex-works). -/
def adjusted (price : Nat) (s : Side) (adjs : List Adjustment) : Int := price - deduction s adjs

/-! ## Dumping margin (Art. 2(11), (12)) -/

/-- One product type (model) in the W-W comparison: the adjusted weighted average unit normal
    value, and the export quantity, the total adjusted export value at the comparison level, and
    the total CIF Union frontier value of that type. -/
structure TypeComparison where
  normalValue : Int
  exportQty : Nat
  exportValue : Int
  cifValue : Nat
  deriving DecidableEq, Repr

/-- Art. 2(12): the per-type dumping amount: normal value times quantity, less export value.
    Negative when the type is sold to the Union above normal value. -/
def TypeComparison.amount (t : TypeComparison) : Int := t.normalValue * t.exportQty - t.exportValue

/-- Art. 2(11), (12) as read in C-351/04 Ikea Wholesale: the total dumping amount, summing the
    per-type amounts, negative ones included. -/
def wwAmount : List TypeComparison → Int
  | [] => 0
  | t :: l => t.amount + wwAmount l

/-- Zeroing (prohibited, C-351/04): negative per-type amounts are set to zero. -/
def zeroedAmount : List TypeComparison → Int
  | [] => 0
  | t :: l => max t.amount 0 + zeroedAmount l

/-- Total CIF Union frontier value, the denominator of the margin (Art. 9(3)). -/
def totalCif : List TypeComparison → Nat
  | [] => 0
  | t :: l => t.cifValue + totalCif l

/-- Total normal value of the exported quantities. -/
def totalNV : List TypeComparison → Int
  | [] => 0
  | t :: l => t.normalValue * t.exportQty + totalNV l

/-- Total adjusted export value. -/
def totalExport : List TypeComparison → Int
  | [] => 0
  | t :: l => t.exportValue + totalExport l

/-- The dumping margin in basis points of the CIF value, rounded down (0 if no exports). -/
def marginBp (l : List TypeComparison) : Int := wwAmount l * 10000 / (totalCif l : Int)

/-- Dumping exists (Art. 2(12)): the normal value exceeds the export price overall. -/
def dumping (l : List TypeComparison) : Bool := decide (0 < wwAmount l)

/-- Art. 9(3): the margin is de minimis if below 2 % of the export price (CIF), tested exactly. -/
def deMinimis (l : List TypeComparison) : Bool := decide (wwAmount l * 100 < 2 * (totalCif l : Int))

/-! ## Theorems -/

/-- The W-W amount is total normal value less total export value: pooling the types
    (C-351/04 para. 56: the comparison must reflect all comparable export prices). -/
theorem wwAmount_eq (l : List TypeComparison) : wwAmount l = totalNV l - totalExport l := by
  induction l with
  | nil => rfl
  | cons t l ih => simp only [wwAmount, totalNV, totalExport, TypeComparison.amount, ih]; omega

/-- Zeroing never lowers the margin: the zeroing-free margin is at most the zeroed one. -/
theorem wwAmount_le_zeroed (l : List TypeComparison) : wwAmount l ≤ zeroedAmount l := by
  induction l with
  | nil => exact Int.le_refl 0
  | cons t l ih => simp only [wwAmount, zeroedAmount]; omega

/-- A zeroed margin is never negative. -/
theorem zeroed_nonneg (l : List TypeComparison) : 0 ≤ zeroedAmount l := by
  induction l with
  | nil => exact Int.le_refl 0
  | cons t l ih => simp only [zeroedAmount]; omega

/-- Zeroing and W-W coincide when no type is sold above normal value; zeroing matters only for
    negative types. -/
theorem wwAmount_eq_zeroed_of_nonneg (l : List TypeComparison)
    (h : ∀ t ∈ l, 0 ≤ t.amount) : wwAmount l = zeroedAmount l := by
  induction l with
  | nil => rfl
  | cons t l ih =>
    have ht := h t (List.mem_cons_self ..)
    have := ih (fun u hu => h u (List.mem_cons_of_mem _ hu))
    simp only [wwAmount, zeroedAmount]; omega

/-- Bound on the zeroing-free margin: between minus the total export value and the total normal
    value (with non-negative prices, the dumping amount never exceeds the value of the exported
    goods at normal value). -/
theorem wwAmount_bounds (l : List TypeComparison) (hnv : 0 ≤ totalNV l) (hex : 0 ≤ totalExport l) :
    -totalExport l ≤ wwAmount l ∧ wwAmount l ≤ totalNV l := by
  rw [wwAmount_eq]; omega

/-- Ikea Wholesale counterexample: zeroing can turn an export trade with no overall dumping into
    a positive margin. Two types: one sold at 10 below normal value, one at 30 above. -/
theorem zeroing_creates_margin :
    ∃ l : List TypeComparison, wwAmount l < 0 ∧ 0 < zeroedAmount l :=
  ⟨[⟨100, 1, 90, 90⟩, ⟨100, 1, 130, 130⟩], by decide, by decide⟩

/-- A higher export value for one type (a price increase, e.g. under an undertaking) never
    increases the margin. -/
theorem wwAmount_anti (t : TypeComparison) (l : List TypeComparison) (v : Int)
    (h : t.exportValue ≤ v) : wwAmount ({ t with exportValue := v } :: l) ≤ wwAmount (t :: l) := by
  simp only [wwAmount, TypeComparison.amount]; omega

/-- With no dumping there is a de minimis margin (if anything is exported). -/
theorem deMinimis_of_not_dumping (l : List TypeComparison) (h : dumping l = false)
    (hc : 0 < totalCif l) : deMinimis l = true := by
  simp only [dumping, deMinimis, decide_eq_false_iff_not, decide_eq_true_eq] at *; omega

/-- A zeroed margin above the de minimis threshold can coexist with a de minimis W-W margin. -/
theorem zeroing_defeats_deMinimis :
    ∃ l : List TypeComparison, deMinimis l = true ∧ zeroedAmount l * 100 ≥ 2 * (totalCif l : Int) :=
  ⟨[⟨100, 10, 900, 900⟩, ⟨100, 10, 1100, 1100⟩], by decide, by decide⟩

/-- Art. 2(4): if below-cost sales are not substantial, all sales are used. -/
theorem ordinaryCourse_of_not_substantial (c : Nat) (l : List Sale)
    (h : substantialBelowCost c l = false) : ordinaryCourseSales c l = l := by
  simp [ordinaryCourseSales, h]

/-- Art. 2(4): the sales used never include a below-cost sale when below-cost sales are
    substantial. -/
theorem no_belowCost_used (c : Nat) (l : List Sale) (h : substantialBelowCost c l = true) :
    ∀ s ∈ ordinaryCourseSales c l, belowCost c s = false := by
  intro s hs
  simp only [ordinaryCourseSales, h, ite_true, profitableSales, List.mem_filter] at hs
  simpa using hs.2

/-- Art. 2(6a): where significant distortions are found (and the country is not an Art. 2(7)
    country), domestic prices are never used. -/
theorem distortions_exclude_domestic (f : NVFacts) (h : f.significantDistortions = true) :
    f.basis ≠ .domesticPrices := by
  unfold NVFacts.basis; cases f.nonWTOAnnexI <;> simp [h]

/-- Art. 2(2): below 5 % of the Union volume (and unless the prices are accepted as
    representative), domestic prices are not used. -/
theorem unrepresentative_excludes_domestic (f : NVFacts)
    (h : 100 * totalQty f.domestic < 5 * f.unionQty) (hl : f.lowerVolumeAccepted = false) :
    f.basis ≠ .domesticPrices := by
  have hr : representative (totalQty f.domestic) f.unionQty f.lowerVolumeAccepted = false := by
    simp [representative, hl]; omega
  unfold NVFacts.basis
  cases f.nonWTOAnnexI <;> cases f.significantDistortions <;> simp [hr]

/-- Art. 2(10)(b): an import-charges adjustment to the export price is invalid. -/
example : validAdjustments [⟨.importChargesIndirectTaxes, .exportPrice, 5⟩] = false := by decide

/-- Art. 2(10): duplicated adjustments for the same factor are invalid. -/
example : validAdjustments [⟨.transportInsuranceHandling, .exportPrice, 5⟩,
    ⟨.transportInsuranceHandling, .exportPrice, 3⟩] = false := by decide

end EuLaw.Trade.Dumping
