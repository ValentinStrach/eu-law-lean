import EuLawLean.Time.Calendar

/-!
# Common Market Organisation: public intervention

Regulation (EU) No 1308/2013 (CMO Regulation), Part II, Title I, Chapter I, Section 2
(Arts. 11 to 15), consolidated version 02013R1308-20260818 (last amended by Regulation (EU)
2026/1739), <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02013R1308-20260818>,
and Council Regulation (EU) No 1370/2013, consolidated version 02013R1370-20181019 (last
amended by Council Regulation (EU) 2018/1554),
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02013R1370-20181019>. Both texts
retrieved from CELLAR on 10 December 2026.

Where the figures are: Arts. 14 and 15 of the CMO Regulation leave the buying-in prices and the
quantitative limitations to the Council under Art. 43(3) TFEU, so they are in Regulation
1370/2013, not in the CMO Regulation:
* Reg. 1370/2013, Art. 1a(1) (inserted by Council Regulation (EU) 2016/2145): reference
  thresholds. The same figures are also in Art. 7(1) of the CMO Regulation; Art. 1a(3) says
  that references to reference thresholds in the CMO Regulation are to be construed as
  references to Art. 1a(1).
* Reg. 1370/2013, Art. 2(1): public intervention price. Equal to the reference threshold for
  common wheat, durum wheat, barley, maize, paddy rice and skimmed milk powder when buying in at a
  fixed price, and not above it when tendering; for butter 90 % of the threshold (fixed price),
  not above 90 % (tendering); for beef and veal not above 85 % of the threshold.
* Reg. 1370/2013, Art. 3(1): when intervention is open under Art. 13(1)(a) of the CMO
  Regulation, buying-in is at the fixed price up to 3 million tonnes of common wheat, 50 000
  tonnes of butter and 109 000 tonnes of skimmed milk powder per intervention period; year
  derogations: 2016 butter 100 000 t and SMP 350 000 t (Reg. 2016/1042), 2018 SMP 0 t
  (Reg. 2018/147), 2019 SMP 0 t (Reg. 2018/1554).
* Reg. 1370/2013, Art. 3(2): beyond those limits, and always for durum wheat, barley, maize,
  paddy rice and beef and veal, buying-in is by tender; the maximum buying-in price does not
  exceed the level of Art. 2(1).

From the CMO Regulation:
* Art. 11: eligible products: common wheat, durum wheat, barley, maize; paddy rice; beef and
  veal; butter (at least 82 % butterfat, at most 16 % water); skimmed milk powder (at least
  34.0 % protein in the fat-free dry matter).
* Art. 12 (as replaced by Regulation (EU) 2021/2117): common wheat from 1 October to 31 May;
  durum wheat, barley, maize, paddy rice, beef and veal throughout the year; butter and SMP from
  1 February to 30 September. (Before 2021/2117: 1 November to 31 May and 1 March to
  30 September.)
* Art. 13(1): during those periods intervention (a) is open for common wheat, butter and SMP;
  (b) may be opened by the Commission for durum wheat, barley, maize and paddy rice; (c) may be
  opened for beef and veal if the average market price over a representative period is below
  85 % of the beef reference threshold.

Reference thresholds (Reg. 1370/2013, Art. 1a(1), verified): cereals EUR 101.31/t; paddy rice
EUR 150/t; white sugar EUR 404.4/t; raw sugar EUR 335.2/t; beef carcasses R3 EUR 2 224/t;
butter EUR 246.39 per 100 kg; skimmed milk powder EUR 169.80 per 100 kg; pig carcasses
EUR 1 509.39/t; extra virgin olive oil EUR 1 779/t; virgin olive oil EUR 1 710/t; lampante
olive oil (2 degrees of free acidity) EUR 1 524/t, less EUR 36.70/t per additional degree.

Units: euro cents per tonne (`Nat`); quantities in tonnes. EUR 246.39 per 100 kg is
EUR 2 463.90/t, so the butter fixed price is 90 % of that, EUR 2 217.51/t (exact in cents).

Assumptions:
* The intervention period of butter and SMP lies within one calendar year, so the year
  derogations of Reg. 1370/2013 Art. 3(1) are indexed by the calendar year of the period. The
  common wheat period starts in October; it is indexed by the year in which it starts (no
  derogation concerns wheat).
* The Commission opening decisions of Art. 13(1)(b) and (c) are inputs; the 85 % condition of
  Art. 13(1)(c) is computed from the recorded average price, an input.
* The quality adjustments (increases and reductions) of Reg. 1370/2013 Art. 2(2) and 3(4), and
  regional prices under Art. 3(3)(b), are not modelled.
* The quality criteria of Art. 11(d) and (e) are checked on butter and SMP only.

Not modelled: aid for private storage (Arts. 17 and 18), disposal (Art. 16).
-/

namespace EuLaw.Agriculture.CMO.Intervention

open EuLaw.Time

/-! ## Reference thresholds (Reg. 1370/2013, Art. 1a(1)) -/

/-- Products with a reference threshold. -/
inductive ThresholdProduct where
  | cereals | paddyRice | whiteSugar | rawSugar | beefCarcassR3 | butter | skimmedMilkPowder
  | pigCarcass | extraVirginOliveOil | virginOliveOil
  /-- Lampante olive oil with the given degrees of free acidity (2 is the standard). -/
  | lampanteOliveOil (acidity : Nat)
  deriving DecidableEq, Repr

/-- Reference threshold in euro cents per tonne. -/
def threshold : ThresholdProduct → Nat
  | .cereals => 10131
  | .paddyRice => 15000
  | .whiteSugar => 40440
  | .rawSugar => 33520
  | .beefCarcassR3 => 222400
  | .butter => 246390             -- EUR 246.39 per 100 kg
  | .skimmedMilkPowder => 169800  -- EUR 169.80 per 100 kg
  | .pigCarcass => 150939
  | .extraVirginOliveOil => 177900
  | .virginOliveOil => 171000
  | .lampanteOliveOil a => 152400 - 3670 * (a - 2)

/-! ## Products eligible for public intervention (CMO Art. 11) -/

/-- Products eligible for public intervention. -/
inductive Product where
  | commonWheat | durumWheat | barley | maize | paddyRice | beefVeal | butter | skimmedMilkPowder
  deriving DecidableEq, Repr

/-- The reference threshold relevant to each product. -/
def Product.threshold : Product → Nat
  | .commonWheat | .durumWheat | .barley | .maize => Intervention.threshold .cereals
  | .paddyRice => Intervention.threshold .paddyRice
  | .beefVeal => Intervention.threshold .beefCarcassR3
  | .butter => Intervention.threshold .butter
  | .skimmedMilkPowder => Intervention.threshold .skimmedMilkPowder

/-- Art. 11(d): butter of at least 82 % butterfat and at most 16 % water (per mille by weight). -/
def butterEligible (fatPerMille waterPerMille : Nat) : Bool :=
  820 ≤ fatPerMille && waterPerMille ≤ 160

/-- Art. 11(e): SMP with at least 34.0 % protein in the fat-free dry matter (per mille). -/
def smpEligible (proteinPerMille : Nat) : Bool := 340 ≤ proteinPerMille

/-! ## Intervention periods (CMO Art. 12) -/

/-- Month and day as a single number (`mmdd`), to compare dates within a year. -/
def monthDay (d : Date) : Nat := d.month * 100 + d.day

/-- Art. 12: whether the date falls within the public intervention period of the product. -/
def inPeriod (p : Product) (d : Date) : Bool :=
  match p with
  | .commonWheat => 1001 ≤ monthDay d || monthDay d ≤ 531
  | .butter | .skimmedMilkPowder => 201 ≤ monthDay d && monthDay d ≤ 930
  | _ => true

/-- The year identifying the intervention period that contains `d` (see assumptions): for
common wheat, a date from January to May belongs to the period that started the previous
October. -/
def periodYear (p : Product) (d : Date) : Nat :=
  match p with
  | .commonWheat => if monthDay d ≤ 531 then d.year - 1 else d.year
  | _ => d.year

/-! ## Opening (CMO Art. 13(1)) -/

/-- Art. 13(1)(c): the beef opening condition, the average market price (cents per tonne) is
below 85 % of the reference threshold. -/
def beefOpeningCondition (avgPrice : Nat) : Bool :=
  100 * avgPrice < 85 * threshold .beefCarcassR3

/-- Whether intervention is open on date `d`. `commissionOpened` is the Commission decision of
Art. 13(1)(b) or (c); for beef it must also meet the 85 % condition on `avgBeefPrice`. -/
def isOpen (p : Product) (d : Date) (commissionOpened : Bool) (avgBeefPrice : Nat) : Bool :=
  inPeriod p d &&
    match p with
    | .commonWheat | .butter | .skimmedMilkPowder => true
    | .beefVeal => commissionOpened && beefOpeningCondition avgBeefPrice
    | _ => commissionOpened

/-! ## Prices (Reg. 1370/2013, Art. 2(1)) -/

/-- Price level of Art. 2(1), cents per tonne: the fixed price where buying-in is at a fixed
price, and the ceiling of the tender price in every case. -/
def priceLevel (p : Product) : Nat :=
  match p with
  | .butter => p.threshold * 90 / 100
  | .beefVeal => p.threshold * 85 / 100
  | _ => p.threshold

/-- Reg. 1370/2013 Art. 3(1): the fixed buying-in price, for the products bought in at a fixed
price (common wheat, butter, SMP); `none` for products bought in only by tender. -/
def fixedPrice (p : Product) : Option Nat :=
  match p with
  | .commonWheat | .butter | .skimmedMilkPowder => some (priceLevel p)
  | _ => none

/-- Reg. 1370/2013 Art. 3(2): a maximum buying-in price fixed by tender is lawful if it does not
exceed the level of Art. 2(1). -/
def tenderPriceLawful (p : Product) (maxPrice : Nat) : Bool := maxPrice ≤ priceLevel p

/-! ## Quantitative limitations (Reg. 1370/2013, Art. 3(1)) -/

/-- Quantity (tonnes) that may be bought in at the fixed price in the period identified by
`year`; 0 for products bought in only by tender. -/
def fixedPriceLimit (p : Product) (year : Nat) : Nat :=
  match p with
  | .commonWheat => 3000000
  | .butter => if year = 2016 then 100000 else 50000
  | .skimmedMilkPowder =>
      if year = 2016 then 350000 else if year = 2018 ∨ year = 2019 then 0 else 109000
  | _ => 0

/-- How an offer of `offered` tonnes is bought in, given `alreadyBought` tonnes already bought
at the fixed price in the same period: the part at fixed price and the part going to tender. -/
structure Allocation where
  atFixedPrice : Nat
  byTender : Nat
  deriving DecidableEq, Repr

/-- Art. 3(1) and (2): fixed price up to the limit, tender beyond. -/
def allocate (p : Product) (year alreadyBought offered : Nat) : Allocation :=
  let room := fixedPriceLimit p year - alreadyBought
  let fixed := min offered room
  { atFixedPrice := fixed, byTender := offered - fixed }

/-! ## Theorems -/

theorem butter_level : priceLevel .butter = 221751 := by decide
theorem smp_level : priceLevel .skimmedMilkPowder = 169800 := by decide
theorem beef_level : priceLevel .beefVeal = 189040 := by decide

/-- The price level never exceeds the reference threshold. -/
theorem priceLevel_le_threshold (p : Product) : priceLevel p ≤ p.threshold := by
  cases p <;> decide

/-- The fixed buying-in price never exceeds the reference threshold. -/
theorem fixedPrice_le_threshold (p : Product) (x : Nat) (h : fixedPrice p = some x) :
    x ≤ p.threshold := by
  cases p <;> simp [fixedPrice] at h <;> subst h <;> decide

/-- Only common wheat, butter and SMP are ever bought in at a fixed price. -/
theorem fixedPrice_isSome (p : Product) :
    (fixedPrice p).isSome ↔ p = .commonWheat ∨ p = .butter ∨ p = .skimmedMilkPowder := by
  cases p <;> decide

/-- A tender price lawful under Art. 3(2) never exceeds the reference threshold. -/
theorem tender_le_threshold (p : Product) (x : Nat) (h : tenderPriceLawful p x = true) :
    x ≤ p.threshold := by
  have := priceLevel_le_threshold p
  simp [tenderPriceLawful] at h
  omega

/-- Intervention is open only within the period of Art. 12. -/
theorem isOpen_inPeriod (p : Product) (d : Date) (c : Bool) (a : Nat)
    (h : isOpen p d c a = true) : inPeriod p d = true := by
  simp [isOpen] at h
  exact h.1

/-- Butter and SMP intervention is closed in January, October, November and December. -/
theorem dairy_closed (p : Product) (hp : p = .butter ∨ p = .skimmedMilkPowder) (d : Date)
    (hm : d.month = 1 ∨ 10 ≤ d.month) (hd : d.day ≤ 31) (c : Bool) (a : Nat) :
    isOpen p d c a = false := by
  have : inPeriod p d = false := by
    rcases hp with rfl | rfl <;> unfold inPeriod monthDay <;> simp <;> omega
  simp [isOpen, this]

/-- The quantity bought at the fixed price never takes the period total beyond the limit. -/
theorem allocate_within_limit (p : Product) (year bought q : Nat)
    (h : bought ≤ fixedPriceLimit p year) :
    bought + (allocate p year bought q).atFixedPrice ≤ fixedPriceLimit p year := by
  simp only [allocate]
  omega

/-- Nothing is lost: the offer is split between fixed price and tender. -/
theorem allocate_total (p : Product) (year bought q : Nat) :
    (allocate p year bought q).atFixedPrice + (allocate p year bought q).byTender = q := by
  simp only [allocate]
  omega

/-- Products without a fixed price go entirely to tender. -/
theorem allocate_tender_only (p : Product) (hp : fixedPrice p = none) (year bought q : Nat) :
    allocate p year bought q = ⟨0, q⟩ := by
  cases p <;> simp [fixedPrice] at hp <;> simp [allocate, fixedPriceLimit]

end EuLaw.Agriculture.CMO.Intervention
