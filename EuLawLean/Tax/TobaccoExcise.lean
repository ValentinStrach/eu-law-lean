import EuLawLean.Tax.Excise
import EuLawLean.Institutions.Population2026

/-!
# Excise duty on manufactured tobacco: Council Directive 2011/64/EU (codification)

Council Directive 2011/64/EU of 21 June 2011 on the structure and rates of excise duty applied to
manufactured tobacco (codification) (OJ L 176, 5.7.2011, p. 24),
ELI <http://data.europa.eu/eli/dir/2011/64/oj>. Version used: the text as adopted, CELEX
32011L0064, retrieved from CELLAR on 11 December 2026. CELLAR records no amending act and no
corrigendum, and the act appears in the CELLAR extraction of basic acts in force
(`tools/coverage/data/acts.tsv`), so it has not been repealed and the original text is the text
in force (23 articles, none deleted). The
Directive codified and repealed Directives 92/79/EEC, 92/80/EEC and 95/59/EC (Art. 21). The
general arrangements for excise duty (chargeability, movements) are those of Directive (EU)
2020/262, modelled in `EuLaw.Tax.Excise`; manufactured tobacco is its `tobacco` class.
Pending proposals were not checked against their text; none is modelled.

Case law used (operative parts read on CELLAR in this run):
* C-428/13 Yesmoke Tobacco: Arts. 7(2) and 8(6) preclude a minimum excise duty that applies only
  to cigarettes priced below the most popular price category instead of to all cigarettes.
* C-674/19 Skonis ir kvapas: water-pipe tobacco with 24 % tobacco and other substances is, in its
  entirety, smoking tobacco (Arts. 2(2) and 5).
* C-638/17 Skonis ir kvapas: a roll whose natural tobacco wrapper is partly covered by paper at the filter
  remains a cigar or cigarillo under Art. 4(1)(a).
* C-638/15 Eko-Tabak: partly stripped dried leaf tobacco that can be smoked after simple crushing
  or hand-cutting is smoking tobacco (Arts. 2(1)(c) and 5(1)).
* C-221/15 Etablissements Fr. Colruyt: Art. 15(1) does not preclude a ban on retail sale below the
  price on the tax stamp, provided that price was freely determined by the manufacturer or
  importer.
* C-55/21 IMPERIAL TOBACCO BULGARIA: Art. 17, first paragraph, point (b) does not require Member
  States to refund duty on tobacco destroyed under customs supervision after release for
  consumption.

## Checked figures and rules
* Art. 2: four groups (cigarettes; cigars and cigarillos; fine-cut tobacco; other smoking
  tobacco); products partly or wholly of other substances are treated as cigarettes or smoking
  tobacco; tobacco-free products used exclusively for medical purposes are excluded.
* Art. 3: cigarette definitions; a roll longer than 8 cm (without filter) counts as two
  cigarettes up to 11 cm, three up to 14 cm, and so on.
* Art. 4: cigars and cigarillos: natural wrapper, or reconstituted wrapper with unit weight
  2,3 g to 10 g and circumference at least 34 mm over one third of the length; derogation for
  Germany and Hungary until 31 December 2014.
* Art. 5: smoking tobacco; fine-cut if more than 25 % by weight of particles have a cut width
  below 1,5 mm (optional extension to coarser tobacco sold for rolling).
* Art. 6: manufacturer.
* Art. 7: mixed structure (ad valorem on the maximum retail selling price, customs duties
  optionally excluded, plus specific per unit), same rate and amount for all cigarettes;
  optional minimum excise duty.
* Art. 8: weighted average retail selling price (WAP), set by 1 March from the previous year's
  releases; specific component between 5 % (until 2013) or 7,5 % (from 2014) and 76,5 % of the
  total tax burden at the WAP; grace until 1 January of the second following year.
* Art. 9: the taxes concerned (specific, ad valorem, VAT).
* Art. 10: overall excise at least 57 % of the WAP and EUR 64 per 1 000 (exempt from 57 % at
  EUR 101); from 2014 at least 60 % and EUR 90 (exempt from 60 % at EUR 115); transitional
  period until 31 December 2017 for BG, EE, EL, LV, LT, HU, PL, RO.
* Art. 11: grace after a WAP change and after a VAT increase, for the percentage only.
* Art. 12: Portugal (Azores and Madeira, up to 50 % less, producers of at most 500 tonnes);
  France (Corsica, 2010 to 2015).
* Art. 13: the three other groups.
* Art. 14: ad valorem, specific or mixed duty; minima 5 % or EUR 12 (cigars, per 1 000 items or
  per kg), fine-cut 40 %/EUR 40, 43 %/47 (2013), 46 %/54 (2015), 48 %/60 (2018), 50 %/60
  (2020), other smoking tobacco 20 % or EUR 22 per kg; Corsica 2010 to 2015.
* Art. 15: free determination of the maximum retail selling price; price scales.
* Art. 16: tax stamps available to manufacturers and dealers of other Member States.
* Art. 17: optional exemptions and refunds (a) to (d).
* Art. 18: euro rates of the first working day of October apply from 1 January; amounts may be
  kept if the increase is below 5 % or EUR 5, whichever is lower.
* Art. 19: Commission report every four years (only the period is modelled).
* Art. 21: Directives 92/79/EEC, 92/80/EEC and 95/59/EC repealed (correlation table not
  modelled).
* Art. 22: entry into force on 1 January 2011.

## Assumptions
* Amounts are in euro cents (per 1 000 cigarettes, per kilogram or per 1 000 items); rates and
  shares are in basis points. Divisions round down.
* VAT is included in the retail selling price, so the VAT on a price `p` at rate `r` is
  `p * r / (1 + r)`.
* "Overall excise duty" in Art. 10 is the specific duty plus the ad valorem duty at the WAP, as
  worded ("specific duty and ad valorem duty"); a minimum excise duty under Art. 7(4) is not
  added. `art10_with_minimum` shows that counting it can only help.
* Art. 10(1) has no end date, so it stays binding after 2014; Art. 10(2) applies from 2014, or
  from 2018 for the eight Member States of the transitional period.
* Art. 11 relieves only the percentage requirement ("first sentence"); the EUR floors still
  apply. A grace period runs while the year is before the second year after the event.
* Art. 12(1) "up to 50 % less": the Art. 10 test is applied to twice the duty.
* Art. 14(2): the "or" between the percentage and the amount is a disjunction: either suffices.
* Thresholds tied to 1 January depend only on the calendar year of the date.
* Classification: the cigar test (Art. 4) runs before the cigarette test (Art. 3); a roll with no
  tobacco is never a cigar (Art. 4(3) says "in part") and is a cigarette if it has a cigarette
  form (Art. 2(2)).
* Art. 11(2): the allowance is the rise in the VAT share of a VAT-inclusive price (new rate over
  one plus new rate, minus the same for the old rate), subtracted from the Art. 10 percentage.
* Arts. 8(5) and 11(1): the grace requires that the duty met the band or the minimum at the
  previous WAP.
* Art. 18(2): "less than 5 % or less than EUR 5, whichever is the lower" is read as requiring
  both conditions (the increase is below the lower of the two).
* The monotonicity theorems hold at a fixed WAP; in reality a duty increase may change prices
  and so the WAP.
* Qualitative criteria (consumer expectations, simple non-industrial handling, freely
  determined prices, scales of sufficient scope) are Boolean inputs.

Arts. 1, 6, 7(2) to (4), 15, 16, 17, 19 to 21 and 23 are completed in the last section.
Not modelled: Art. 14(3) beyond Boolean inputs, the content of the Art. 19 reports, Annexes I
and II (list of repealed Directives and correlation table).
-/

namespace EuLaw.Tax.TobaccoExcise

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Arts. 2 to 6: categories -/

/-- Art. 2(1): the groups of manufactured tobacco. -/
inductive Category where
  /-- Art. 2(1)(a). -/
  | cigarettes
  /-- Art. 2(1)(b). -/
  | cigarsCigarillos
  /-- Art. 2(1)(c)(i): fine-cut tobacco for the rolling of cigarettes. -/
  | fineCut
  /-- Art. 2(1)(c)(ii). -/
  | otherSmoking
  deriving DecidableEq, Repr

/-- Art. 2(1)(c): fine-cut and other smoking tobacco form smoking tobacco. -/
def Category.isSmokingTobacco : Category → Bool
  | .fineCut | .otherSmoking => true
  | _ => false

/-- Art. 1 read with Directive 2020/262, Art. 1(1): every group is an excise good of the
    `tobacco` class of `EuLaw.Tax.Excise`. -/
def Category.exciseGood (_ : Category) : EuLaw.Tax.Excise.ExciseGood := .tobacco

/-- Art. 1 with Delegated Regulation 2022/1636: the common partial loss threshold for every group
    of manufactured tobacco is 0 %. -/
theorem lossThreshold_zero (c : Category) :
    EuLaw.Tax.Excise.commonThreshold c.exciseGood = some 0 := rfl

/-- Arts. 3 and 4: features of a roll of tobacco. Lengths and circumferences in tenths of a
    millimetre, weights in milligrams, angles in degrees. -/
structure Roll where
  /-- Art. 3(1)(a), Art. 4(2): can be smoked as it is. -/
  smokableAsIs : Bool
  /-- Art. 4(1): given its properties and normal consumer expectations, exclusively intended to
      be smoked as it is. -/
  exclusivelyForSmokingAsIs : Bool
  /-- Art. 3(1)(b): inserted into a cigarette-paper tube by simple non-industrial handling. -/
  tubeInsertion : Bool
  /-- Art. 3(1)(c): wrapped in cigarette paper by simple non-industrial handling. -/
  paperWrapping : Bool
  /-- Art. 4(2)(a): made entirely of natural tobacco. -/
  entirelyNatural : Bool
  /-- Art. 4(1)(a), 4(2)(b): outer wrapper of natural tobacco (C-638/17: also when partly covered
      by paper at the filter). -/
  naturalWrapper : Bool
  /-- Art. 4(1)(b): threshed blend filler. -/
  threshedBlendFiller : Bool
  /-- Art. 4(1)(b): outer wrapper of reconstituted tobacco, normal colour of a cigar, covering the
      product in full (filter included, tip of tipped cigars excluded). -/
  reconstitutedWrapperFull : Bool
  /-- Art. 4(2)(c): binder of reconstituted tobacco. -/
  reconstitutedBinder : Bool
  /-- Art. 4(2)(c): angle of the spiral wrapper to the longitudinal axis, in degrees. -/
  spiralAngleDeg : Nat
  /-- Arts. 4(1)(b) and 4(2): unit weight without filter or mouthpiece, in milligrams. -/
  unitWeightMg : Nat
  /-- Art. 4(1)(b): circumference over at least one third of the length, tenths of a mm. -/
  circumference : Nat
  /-- Art. 3(2): length without filter or mouthpiece, tenths of a mm. -/
  length : Nat
  deriving Repr

/-- Art. 4(1): a roll is a cigar or cigarillo. -/
def isCigarArt4_1 (r : Roll) : Bool :=
  r.smokableAsIs && r.exclusivelyForSmokingAsIs &&
    (r.naturalWrapper ||
      (r.threshedBlendFiller && r.reconstitutedWrapperFull && decide (2300 ≤ r.unitWeightMg) &&
        decide (r.unitWeightMg ≤ 10000) && decide (340 ≤ r.circumference)))

/-- Art. 4(2), second subparagraph: the older criteria Germany and Hungary may keep applying. -/
def isCigarArt4_2 (r : Roll) : Bool :=
  r.smokableAsIs &&
    (r.entirelyNatural || r.naturalWrapper ||
      (r.threshedBlendFiller && r.reconstitutedWrapperFull && r.reconstitutedBinder &&
        decide (1200 ≤ r.unitWeightMg) && decide (30 ≤ r.spiralAngleDeg)) ||
      (r.threshedBlendFiller && r.reconstitutedWrapperFull && decide (2300 ≤ r.unitWeightMg) &&
        decide (340 ≤ r.circumference)))

/-- Art. 4(2), first subparagraph: Germany and Hungary until 31 December 2014. -/
def art4_2Derogation (ms : MemberState) (year : Nat) : Bool :=
  (ms == .germany || ms == .hungary) && decide (year ≤ 2014)

/-- Art. 4(1) and (2): cigar test applicable in `ms` in `year`. -/
def isCigar (ms : MemberState) (year : Nat) (r : Roll) : Bool :=
  isCigarArt4_1 r || (art4_2Derogation ms year && isCigarArt4_2 r)

/-- Art. 4(2): from 2015 the cigar test is the same in every Member State. -/
theorem isCigar_uniform_from_2015 (ms : MemberState) (year : Nat) (h : 2015 ≤ year)
    (r : Roll) : isCigar ms year r = isCigarArt4_1 r := by
  have : decide (year ≤ 2014) = false := by simp; omega
  simp [isCigar, art4_2Derogation, this]

/-- Art. 3(1): the roll has one of the cigarette forms. -/
def hasCigaretteForm (r : Roll) : Bool :=
  r.smokableAsIs || r.tubeInsertion || r.paperWrapping

/-- Art. 3(2): number of cigarettes a roll counts as, from its length without filter (tenths of
    a mm): one up to 8 cm, two up to 11 cm, three up to 14 cm, and so on. -/
def cigaretteCount (length : Nat) : Nat :=
  if length ≤ 800 then 1 else (length - 800 + 299) / 300 + 1

/-- Art. 3(2): a roll counts as at least one cigarette. -/
theorem one_le_cigaretteCount (l : Nat) : 1 ≤ cigaretteCount l := by
  unfold cigaretteCount; split <;> omega

/-- Art. 3(2): a longer roll never counts as fewer cigarettes. -/
theorem cigaretteCount_mono {a b : Nat} (h : a ≤ b) : cigaretteCount a ≤ cigaretteCount b := by
  unfold cigaretteCount
  split <;> split
  · omega
  · omega
  · omega
  · have : (a - 800 + 299) / 300 ≤ (b - 800 + 299) / 300 := Nat.div_le_div_right (by omega)
    omega

/-- Art. 5: features of loose tobacco. Shares in basis points of weight. -/
structure LooseTobacco where
  /-- Art. 5(1)(a): cut or otherwise split, twisted or pressed into blocks. -/
  cutOrPressed : Bool
  /-- Art. 5(1)(a): capable of being smoked without further industrial processing (C-638/15:
      simple crushing or hand-cutting is not industrial processing). -/
  smokableWithoutIndustrialProcessing : Bool
  /-- Art. 5(1)(b): tobacco refuse put up for retail sale, not a cigarette or cigar, which can
      be smoked. -/
  refuseForRetail : Bool
  /-- Art. 5(2): share by weight of particles with a cut width below 1,5 mm. -/
  fineShare : Nat
  /-- Art. 5(2), second subparagraph: sold or intended to be sold for the rolling of
      cigarettes. -/
  soldForRolling : Bool
  deriving Repr

/-- Art. 5(1): smoking tobacco. -/
def isSmokingTobacco (t : LooseTobacco) : Bool :=
  (t.cutOrPressed && t.smokableWithoutIndustrialProcessing) || t.refuseForRetail

/-- Art. 5(2): fine-cut tobacco; `option` is the Member State's choice under the second
    subparagraph for coarser tobacco sold for rolling. -/
def isFineCut (option : Bool) (t : LooseTobacco) : Bool :=
  isSmokingTobacco t &&
    (decide (2500 < t.fineShare) ||
      (option && t.soldForRolling && decide (2500 < 10000 - t.fineShare)))

/-- Art. 2(2): tobacco content of a product. -/
inductive TobaccoContent where
  | whole | partly | noTobacco
  deriving DecidableEq, Repr

/-- Arts. 2 to 5: physical form of a product. -/
inductive Form where
  | roll (r : Roll)
  | loose (t : LooseTobacco)
  | other
  deriving Repr

/-- Art. 2: a product submitted for classification. -/
structure Item where
  /-- Art. 2(2): tobacco content. -/
  content : TobaccoContent
  /-- Art. 2(2), second subparagraph: used exclusively for medical purposes. -/
  medicalOnly : Bool
  /-- Physical form. -/
  form : Form
  deriving Repr

/-- Arts. 2 to 5: the group of manufactured tobacco of an item, if any. `fineCutOption` is the
    Member State's choice under Art. 5(2), second subparagraph. Cigars require some tobacco
    (Art. 4(3) covers products only "in part" of other substances); cigarettes and smoking
    tobacco may contain none (Art. 2(2)). -/
def classify (ms : MemberState) (year : Nat) (fineCutOption : Bool) (i : Item) :
    Option Category :=
  if i.content = .noTobacco && i.medicalOnly then none else
  match i.form with
  | .roll r =>
    if i.content ≠ .noTobacco && isCigar ms year r then some .cigarsCigarillos
    else if hasCigaretteForm r then some .cigarettes
    else none
  | .loose t =>
    if isSmokingTobacco t then
      some (if isFineCut fineCutOption t then .fineCut else .otherSmoking)
    else none
  | .other => none

/-- Art. 2(2), second subparagraph: tobacco-free products for exclusively medical use are never
    manufactured tobacco. -/
theorem medical_excluded (ms : MemberState) (y : Nat) (o : Bool) (f : Form) :
    classify ms y o ⟨.noTobacco, true, f⟩ = none := by
  simp [classify]

/-- Art. 6: manufacturer. -/
def isManufacturer (establishedInUnion convertsIntoRetailProducts : Bool) : Bool :=
  establishedInUnion && convertsIntoRetailProducts

/-! ## Arts. 7 to 9: structure of the duty on cigarettes -/

/-- Arts. 7(4) and 8(6): a national minimum excise duty on cigarettes (cents per 1 000). -/
inductive MinimumRule where
  | none
  /-- One minimum amount for all cigarettes. -/
  | uniform (amount : Nat)
  /-- A minimum only for cigarettes priced below `threshold` (cents per 1 000). -/
  | belowPrice (amount threshold : Nat)
  deriving DecidableEq, Repr

/-- Arts. 7(2) and 8(6) as read in C-428/13: a minimum excise duty must apply identically to all
    cigarettes. -/
def MinimumRule.lawful : MinimumRule → Bool
  | .none | .uniform _ => true
  | .belowPrice _ _ => false

/-- Arts. 7(2) and 8(6), C-428/13: a minimum duty limited to cigarettes below the most popular price category is
    precluded. -/
theorem c428_13 (a t : Nat) : (MinimumRule.belowPrice a t).lawful = false := rfl

/-- Arts. 7 and 8: a Member State's duty on cigarettes. -/
structure CigaretteDuty where
  /-- Art. 7(1): specific duty, cents per 1 000 cigarettes. -/
  specific : Nat
  /-- Art. 7(1): ad valorem rate, basis points of the maximum retail selling price. -/
  adValoremBp : Nat
  /-- Art. 7(1), second subparagraph: customs duties excluded from the ad valorem base. -/
  excludeCustoms : Bool
  /-- Arts. 7(4) and 8(6): minimum excise duty. -/
  minimum : MinimumRule
  deriving Repr

/-- Art. 7(1): ad valorem base: the maximum retail selling price, including customs duties
    unless the Member State excludes them. -/
def adValoremBase (excludeCustoms : Bool) (mrsp customs : Nat) : Nat :=
  if excludeCustoms then mrsp - customs else mrsp

/-- Art. 7(1): ad valorem duty at rate `bp` on `base` (cents). -/
def adValorem (bp base : Nat) : Nat := base * bp / 10000

/-- Art. 7(1) and Art. 10: specific plus ad valorem duty on a price (cents per 1 000). -/
def overall (specific bp price : Nat) : Nat := specific + adValorem bp price

/-- Arts. 7(1) and 7(4): duty actually due on cigarettes with maximum retail selling price
    `mrsp`, after any minimum excise duty. -/
def CigaretteDuty.dutyOn (t : CigaretteDuty) (mrsp customs : Nat) : Nat :=
  let mixed := t.specific + adValorem t.adValoremBp (adValoremBase t.excludeCustoms mrsp customs)
  match t.minimum with
  | .none => mixed
  | .uniform m => max mixed m
  | .belowPrice m th => if mrsp < th then max mixed m else mixed

/-- Art. 9(2)(c): VAT included in a retail selling price `price` at rate `vatBp`. -/
def vatIncluded (price vatBp : Nat) : Nat := price * vatBp / (10000 + vatBp)

/-- Art. 8(3)(b) and 8(4)(b): total tax burden at the WAP: specific duty, ad valorem duty and
    VAT on the WAP. -/
def totalTaxBurden (specific bp vatBp wap : Nat) : Nat :=
  specific + adValorem bp wap + vatIncluded wap vatBp

/-- Arts. 8(3) and 8(4): lower bound of the specific share, in basis points: 5 % until 2013,
    7,5 % from 1 January 2014. -/
def bandLower (year : Nat) : Nat := if year < 2014 then 500 else 750

/-- Arts. 8(3) and 8(4): upper bound of the specific share: 76,5 %. -/
def bandUpper : Nat := 7650

/-- Arts. 8(3) and 8(4): the specific component lies within the band of the total tax burden. -/
def bandMet (year specific bp vatBp wap : Nat) : Bool :=
  let ttb := totalTaxBurden specific bp vatBp wap
  decide (bandLower year * ttb ≤ 10000 * specific) && decide (10000 * specific ≤ bandUpper * ttb)

/-- Art. 8(5): the band is met, or it was met at the previous WAP `oldWap` and the WAP changed in
    `changeYear`, and the year is before 1 January of the second year after the change. -/
def bandCompliant (year specific bp vatBp wap : Nat) (change : Option (Nat × Nat)) : Bool :=
  bandMet year specific bp vatBp wap ||
    match change with
    | none => false
    | some (y, oldWap) => decide (year < y + 2) && bandMet year specific bp vatBp oldWap

/-- Art. 8(4): raising the specific duty never breaks the 7,5 % (or 5 %) lower bound. -/
theorem bandLower_mono_specific (year bp vatBp wap : Nat) {s s' : Nat} (h : s ≤ s')
    (hm : bandLower year * totalTaxBurden s bp vatBp wap ≤ 10000 * s) :
    bandLower year * totalTaxBurden s' bp vatBp wap ≤ 10000 * s' := by
  unfold totalTaxBurden bandLower at *
  by_cases hy : year < 2014 <;> simp only [hy, ite_true, ite_false] at hm ⊢ <;> omega

/-- Art. 8(4): raising the specific duty can break the 76,5 % upper bound (WAP EUR 400 per 1 000,
    1 % ad valorem, 20 % VAT: a specific duty of EUR 200 is within the band, EUR 250 is not). -/
theorem bandUpper_not_mono :
    bandMet 2026 20000 100 2000 40000 = true ∧ bandMet 2026 25000 100 2000 40000 = false := by
  decide

/-- Art. 8(2): one item of release for consumption: retail selling price including all taxes
    (cents per unit) and quantity (units). -/
structure Release where
  /-- Retail selling price including all taxes, cents per unit of quantity (1 000 cigarettes, or
      a kilogram of fine-cut tobacco). -/
  price : Nat
  /-- Quantity released for consumption, in the same units. -/
  units : Nat
  deriving Repr

/-- Art. 8(2): total value of the releases. -/
def totalValue (rs : List Release) : Nat := (rs.map fun r => r.price * r.units).sum

/-- Art. 8(2): total quantity released. -/
def totalQuantity (rs : List Release) : Nat := (rs.map (·.units)).sum

/-- Arts. 8(2) and 14(2): weighted average retail selling price: total value divided by total
    quantity. -/
def wap (rs : List Release) : Nat := totalValue rs / totalQuantity rs

/-- Helper for Art. 8(2): the value is at most `M` times the quantity when all prices are at most
    `M`. -/
theorem totalValue_le (M : Nat) :
    ∀ rs : List Release, (∀ r ∈ rs, r.price ≤ M) → totalValue rs ≤ M * totalQuantity rs
  | [], _ => by simp [totalValue, totalQuantity]
  | r :: rs, h => by
    have ih := totalValue_le M rs (fun x hx => h x (by simp [hx]))
    have hr : r.price * r.units ≤ M * r.units := Nat.mul_le_mul_right _ (h r (by simp))
    simp only [totalValue, totalQuantity, List.map_cons, List.sum_cons] at ih ⊢
    rw [Nat.mul_add]; omega

/-- Helper for Art. 8(2): the value is at least `m` times the quantity when all prices are at
    least `m`. -/
theorem le_totalValue (m : Nat) :
    ∀ rs : List Release, (∀ r ∈ rs, m ≤ r.price) → m * totalQuantity rs ≤ totalValue rs
  | [], _ => by simp [totalValue, totalQuantity]
  | r :: rs, h => by
    have ih := le_totalValue m rs (fun x hx => h x (by simp [hx]))
    have hr : m * r.units ≤ r.price * r.units := Nat.mul_le_mul_right _ (h r (by simp))
    simp only [totalValue, totalQuantity, List.map_cons, List.sum_cons] at ih ⊢
    rw [Nat.mul_add]; omega

/-- Art. 8(2): the WAP never exceeds the highest retail selling price. -/
theorem wap_le (M : Nat) (rs : List Release) (h : ∀ r ∈ rs, r.price ≤ M) : wap rs ≤ M := by
  unfold wap
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm]; exact totalValue_le M rs h

/-- Art. 8(2): the WAP is at least the lowest retail selling price when something was
    released. -/
theorem le_wap (m : Nat) (rs : List Release) (h : ∀ r ∈ rs, m ≤ r.price)
    (hq : 0 < totalQuantity rs) : m ≤ wap rs := by
  unfold wap
  have := le_totalValue m rs h
  exact (Nat.le_div_iff_mul_le hq).2 this

/-- Arts. 8(2) and 14(2): the WAP for `year` must be determined by 1 March of that year. -/
def wapDeadline (year : Nat) : Date := ⟨year, 3, 1⟩

/-- Arts. 8(2) and 14(2): the WAP for `year` is based on the releases of the preceding calendar
    year. -/
def wapReferenceYear (year : Nat) : Nat := year - 1

/-! ## Arts. 10 to 12: minimum excise duty on cigarettes -/

/-- Art. 10: a set of minimum levels: percentage of the WAP (basis points), floor and the
    amount from which the percentage is waived (cents per 1 000 cigarettes). -/
structure Levels where
  /-- Percentage of the WAP, basis points. -/
  pctBp : Nat
  /-- Floor irrespective of the WAP, cents per 1 000. -/
  floor : Nat
  /-- Duty at the WAP from which the percentage need not be met, cents per 1 000. -/
  exemptAt : Nat
  deriving DecidableEq, Repr

/-- Art. 10(1): 57 % of the WAP, EUR 64, percentage waived from EUR 101. -/
def para1 : Levels := ⟨5700, 6400, 10100⟩

/-- Art. 10(2): from 1 January 2014, 60 % of the WAP, EUR 90, percentage waived from EUR 115. -/
def para2 : Levels := ⟨6000, 9000, 11500⟩

/-- Art. 10(2), third subparagraph: Member States with a transitional period until
    31 December 2017. -/
def transitional (ms : MemberState) : Bool :=
  match ms with
  | .bulgaria | .estonia | .greece | .latvia | .lithuania | .hungary | .poland | .romania => true
  | _ => false

/-- Art. 10(2): the 60 %/EUR 90 levels bind from 2014, or from 2018 in the transitional
    States. -/
def para2Applies (ms : MemberState) (year : Nat) : Bool :=
  if transitional ms then decide (2018 ≤ year) else decide (2014 ≤ year)

/-- Arts. 10 and 11(2): the levels `L` are met by the overall duty `o` at WAP `w`, with the
    percentage reduced by `allowance` basis points (Art. 11(2); 0 otherwise). -/
def levelsMetWith (allowance : Nat) (L : Levels) (o w : Nat) : Bool :=
  decide (L.floor ≤ o) && (decide ((L.pctBp - allowance) * w ≤ 10000 * o) || decide (L.exemptAt ≤ o))

/-- Arts. 10(1) and 10(2) with a percentage allowance (Art. 11(2)). -/
def art10MetWith (allowance : Nat) (ms : MemberState) (year o w : Nat) : Bool :=
  levelsMetWith allowance para1 o w && (!para2Applies ms year || levelsMetWith allowance para2 o w)

/-- Art. 10: the overall excise duty `o` (cents per 1 000 cigarettes) meets the minimum at
    WAP `w` in `year`. -/
def art10Met (ms : MemberState) (year o w : Nat) : Bool := art10MetWith 0 ms year o w

/-- Art. 10: meeting the levels of Art. 10(2) implies meeting those of Art. 10(1). -/
theorem para2_implies_para1 (a o w : Nat) (h : levelsMetWith a para2 o w = true) :
    levelsMetWith a para1 o w = true := by
  have : (5700 - a) * w ≤ (6000 - a) * w := Nat.mul_le_mul_right _ (by omega)
  simp only [levelsMetWith, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_iff] at h ⊢
  simp only [para1, para2] at h ⊢
  omega

/-- Art. 10(2), second subparagraph: an overall excise duty of at least EUR 115 per 1 000
    cigarettes always satisfies the minimum, in every Member State, year and WAP. -/
theorem art10_of_115 (ms : MemberState) (year o w : Nat) (h : 11500 ≤ o) :
    art10Met ms year o w = true := by
  have h1 : 6400 ≤ o := by omega
  have h2 : 10100 ≤ o := by omega
  have h3 : 9000 ≤ o := by omega
  simp [art10Met, art10MetWith, levelsMetWith, para1, para2, h, h1, h2, h3]

/-- Helper for Art. 10: the levels are monotone in the duty. -/
theorem levelsMetWith_mono (a : Nat) (L : Levels) (w : Nat) {o o' : Nat} (hle : o ≤ o')
    (h : levelsMetWith a L o w = true) : levelsMetWith a L o' w = true := by
  simp only [levelsMetWith, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_iff] at *
  omega

/-- Arts. 10 and 11(2): a higher overall duty never breaks the minimum. -/
theorem art10MetWith_mono (a : Nat) (ms : MemberState) (year w : Nat) {o o' : Nat}
    (hle : o ≤ o') (h : art10MetWith a ms year o w = true) :
    art10MetWith a ms year o' w = true := by
  cases hp : para2Applies ms year <;>
    simp only [art10MetWith, hp, Bool.not_false, Bool.not_true, Bool.true_or, Bool.false_or,
      Bool.and_true, Bool.and_eq_true] at h ⊢
  · exact levelsMetWith_mono a _ w hle h
  · exact ⟨levelsMetWith_mono a _ w hle h.1, levelsMetWith_mono a _ w hle h.2⟩

/-- Art. 10: raising the specific component never breaks the minimum. -/
theorem art10_mono_specific (ms : MemberState) (year bp w : Nat) {s s' : Nat} (hs : s ≤ s')
    (h : art10Met ms year (overall s bp w) w = true) :
    art10Met ms year (overall s' bp w) w = true :=
  art10MetWith_mono 0 ms year w (by unfold overall; omega) h

/-- Art. 10: raising the ad valorem rate never breaks the minimum. -/
theorem art10_mono_adValorem (ms : MemberState) (year s w : Nat) {b b' : Nat} (hb : b ≤ b')
    (h : art10Met ms year (overall s b w) w = true) :
    art10Met ms year (overall s b' w) w = true := by
  apply art10MetWith_mono 0 ms year w _ h
  unfold overall adValorem
  have : w * b / 10000 ≤ w * b' / 10000 := Nat.div_le_div_right (Nat.mul_le_mul_left _ hb)
  omega

/-- Art. 7(4) and Assumptions: counting a minimum excise duty in the overall duty can only help
    meet Art. 10. -/
theorem art10_with_minimum (ms : MemberState) (year s bp w m : Nat)
    (h : art10Met ms year (overall s bp w) w = true) :
    art10Met ms year (max (overall s bp w) m) w = true :=
  art10MetWith_mono 0 ms year w (Nat.le_max_left _ _) h

/-- Art. 10(2): 60 % of the WAP is not enough when it is below EUR 90 (WAP EUR 140: 60 % is
    EUR 84). -/
theorem floor_binds : art10Met .france 2026 8400 14000 = false := by decide

/-- Art. 10(2): a rise in the WAP can bring a duty below 60 % (EUR 100 at WAP EUR 160 meets it,
    at WAP EUR 180 it does not): the case of Art. 11(1). -/
theorem wap_rise_breaks : art10Met .france 2026 10000 16000 = true ∧
    art10Met .france 2026 10000 18000 = false := by decide

/-- Art. 11(2): allowance after a VAT increase from `oldVat` to `newVat` (basis points of the
    price, VAT included), expressed in basis points of the WAP. -/
def vatAllowance (oldVat newVat : Nat) : Nat :=
  newVat * 10000 / (10000 + newVat) - oldVat * 10000 / (10000 + oldVat)

/-- Art. 11: event giving a temporary relief from the percentage of Art. 10. -/
inductive Relief where
  | none
  /-- Art. 11(1): WAP changed in `year`; `oldWap` is the WAP before the change. -/
  | wapChange (year oldWap : Nat)
  /-- Art. 11(2): VAT rate raised in `year` from `oldVat` to `newVat` basis points. -/
  | vatIncrease (year oldVat newVat : Nat)
  deriving DecidableEq, Repr

/-- Arts. 10 and 11: compliance in `year`, with any relief. Under Art. 11(1) the duty must have
    met Art. 10 at the previous WAP; under Art. 11(2) the percentage is reduced by the VAT
    allowance. The relief ends on 1 January of the second year after the event and never covers
    the EUR floors. -/
def art10Compliant (ms : MemberState) (year o w : Nat) : Relief → Bool
  | .none => art10Met ms year o w
  | .wapChange y oldWap =>
    art10Met ms year o w || (decide (year < y + 2) && art10Met ms year o oldWap)
  | .vatIncrease y oldVat newVat =>
    art10Met ms year o w ||
      (decide (year < y + 2) && decide (oldVat < newVat) &&
        art10MetWith (vatAllowance oldVat newVat) ms year o w)

/-- Art. 11: no relief covers a duty below EUR 90 once Art. 10(2) applies. -/
theorem art11_not_below_floor (ms : MemberState) (year o w : Nat) (r : Relief)
    (hp : para2Applies ms year = true) (ho : o < 9000) : art10Compliant ms year o w r = false := by
  have h2 : ∀ a w', levelsMetWith a para2 o w' = false := by
    intro a w'
    simp only [levelsMetWith, Bool.and_eq_false_iff, Bool.or_eq_false_iff, decide_eq_false_iff_not]
    simp only [para2]
    omega
  have key : ∀ a w', art10MetWith a ms year o w' = false := by
    intro a w'
    simp [art10MetWith, hp, h2]
  cases r <;> simp [art10Compliant, art10Met, key]

/-- Arts. 10 and 11: raising the specific component never breaks compliance, whatever the
    relief. -/
theorem art10Compliant_mono_specific (ms : MemberState) (year bp w : Nat) (r : Relief)
    {s s' : Nat} (hs : s ≤ s') (h : art10Compliant ms year (overall s bp w) w r = true) :
    art10Compliant ms year (overall s' bp w) w r = true := by
  have hle : overall s bp w ≤ overall s' bp w := by unfold overall; omega
  cases r <;> simp only [art10Compliant, art10Met, Bool.or_eq_true, Bool.and_eq_true] at h ⊢
  · exact art10MetWith_mono 0 ms year w hle h
  · rcases h with h | ⟨h1, h2⟩
    · exact Or.inl (art10MetWith_mono 0 ms year w hle h)
    · exact Or.inr ⟨h1, art10MetWith_mono 0 ms year _ hle h2⟩
  · rcases h with h | ⟨⟨h1, h2⟩, h3⟩
    · exact Or.inl (art10MetWith_mono 0 ms year w hle h)
    · exact Or.inr ⟨⟨h1, h2⟩, art10MetWith_mono _ ms year w hle h3⟩

/-- Art. 11: EUR 115 per 1 000 cigarettes is compliant whatever the relief claimed. -/
theorem art10Compliant_of_115 (ms : MemberState) (year o w : Nat) (r : Relief)
    (h : 11500 ≤ o) : art10Compliant ms year o w r = true := by
  have := art10_of_115 ms year o w h
  cases r <;> simp_all [art10Compliant]

/-- Art. 12(1): the Portuguese reduced rate for the Azores and Madeira: small-scale
    manufacturers producing at most 500 tonnes a year. -/
def art12PortugalEligible (annualTonnes : Nat) : Bool := decide (annualTonnes ≤ 500)

/-- Art. 12(1): a rate up to 50 % less than Art. 10: the Art. 10 test applied to twice the
    duty. -/
def art12PortugalMet (year o w : Nat) : Bool := art10Met .portugal year (2 * o) w

/-- Art. 12(1): the reduced rate is always met when the full Art. 10 minimum is. -/
theorem art12_of_art10 (year o w : Nat) (h : art10Met .portugal year o w = true) :
    art12PortugalMet year o w = true :=
  art10MetWith_mono 0 .portugal year w (by omega) h

/-- Art. 12(2): France, Corsica, 2010 to 2015: minimum percentage (basis points) and floor
    (cents per 1 000). Until 2012 the percentage applies to the price of the most demanded price
    category in Corsica and there is no floor; from 2013 it applies to the WAP. -/
def corsicaCigarettes (year : Nat) : Option (Nat × Nat) :=
  if year < 2010 || 2015 < year then none
  else if year ≤ 2012 then some (4400, 0)
  else if year ≤ 2014 then some (5000, 8800)
  else some (5700, 9000)

/-! ## Arts. 13 and 14: manufactured tobacco other than cigarettes -/

/-- Art. 13: the groups subject to the minimum excise duty of Art. 14. -/
inductive OtherGroup where
  | cigarsCigarillos | fineCut | otherSmoking
  deriving DecidableEq, Repr

/-- Art. 13: the group of a category, if it is not cigarettes. -/
def OtherGroup.ofCategory : Category → Option OtherGroup
  | .cigarettes => none
  | .cigarsCigarillos => some .cigarsCigarillos
  | .fineCut => some .fineCut
  | .otherSmoking => some .otherSmoking

/-- Art. 14(1): form of the duty. -/
inductive DutyForm where
  | adValorem | specific | mixed
  deriving DecidableEq, Repr

/-- Art. 14(1), second subparagraph: a minimum amount may be set for ad valorem or mixed
    duties. -/
def minimumAmountAllowed : DutyForm → Bool
  | .specific => false
  | _ => true

/-- Art. 14(2)(b) and its later subparagraphs: fine-cut tobacco, percentage of the WAP (basis
    points): 40 %, 43 % from 2013, 46 % from 2015, 48 % from 2018, 50 % from 2020. -/
def fineCutPct (year : Nat) : Nat :=
  if year < 2013 then 4000
  else if year < 2015 then 4300
  else if year < 2018 then 4600
  else if year < 2020 then 4800
  else 5000

/-- Art. 14(2)(b) and its later subparagraphs: fine-cut tobacco, amount per kilogram (cents):
    EUR 40, 47 from 2013, 54 from 2015, 60 from 2018. -/
def fineCutAmount (year : Nat) : Nat :=
  if year < 2013 then 4000
  else if year < 2015 then 4700
  else if year < 2018 then 5400
  else 6000

/-- Art. 14(2): minimum percentage, in basis points of the retail selling price inclusive of all
    taxes (cigars, other smoking tobacco) or of the WAP (fine-cut). -/
def minPct (g : OtherGroup) (year : Nat) : Nat :=
  match g with
  | .cigarsCigarillos => 500
  | .fineCut => fineCutPct year
  | .otherSmoking => 2000

/-- Art. 14(2): minimum amount, in cents per kilogram, or per 1 000 items or per kilogram for
    cigars and cigarillos: EUR 12, fine-cut as above, EUR 22. -/
def minAmount (g : OtherGroup) (year : Nat) : Nat :=
  match g with
  | .cigarsCigarillos => 1200
  | .fineCut => fineCutAmount year
  | .otherSmoking => 2200

/-- Art. 14(2): the overall excise duty `duty` reaches the percentage of `price` or the amount
    (either suffices). -/
def art14Met (g : OtherGroup) (year duty price : Nat) : Bool :=
  decide (minPct g year * price ≤ 10000 * duty) || decide (minAmount g year ≤ duty)

/-- Art. 14(2): fine-cut percentages never fall over time. -/
theorem fineCutPct_mono {y y' : Nat} (h : y ≤ y') : fineCutPct y ≤ fineCutPct y' := by
  unfold fineCutPct
  repeat' split
  all_goals omega

/-- Art. 14(2): fine-cut amounts never fall over time. -/
theorem fineCutAmount_mono {y y' : Nat} (h : y ≤ y') : fineCutAmount y ≤ fineCutAmount y' := by
  unfold fineCutAmount
  repeat' split
  all_goals omega

/-- Art. 14(2): the fine-cut amount never exceeds EUR 60 per kilogram. -/
theorem fineCutAmount_le (y : Nat) : fineCutAmount y ≤ 6000 := by
  unfold fineCutAmount
  repeat' split
  all_goals omega

/-- Art. 14(2): from 2020, fine-cut tobacco is at 50 % of the WAP or EUR 60 per kilogram. -/
theorem fineCut_2020 (year : Nat) (h : 2020 ≤ year) :
    minPct .fineCut year = 5000 ∧ minAmount .fineCut year = 6000 := by
  simp only [minPct, minAmount, fineCutPct, fineCutAmount]
  repeat' split
  all_goals omega

/-- Art. 14(2): EUR 60 per kilogram of fine-cut tobacco always satisfies the minimum. -/
theorem fineCut_of_60 (year duty price : Nat) (h : 6000 ≤ duty) :
    art14Met .fineCut year duty price = true := by
  have h2 := fineCutAmount_le year
  simp only [art14Met, Bool.or_eq_true, decide_eq_true_iff]
  simp only [minAmount]
  omega

/-- Art. 14(2): a fine-cut duty meeting the minimum of a year meets that of every earlier
    year. -/
theorem fineCut_earlier (y y' duty price : Nat) (h : y ≤ y')
    (hm : art14Met .fineCut y' duty price = true) : art14Met .fineCut y duty price = true := by
  simp only [art14Met, Bool.or_eq_true, decide_eq_true_iff] at *
  simp only [minPct, minAmount] at *
  have h1 := Nat.mul_le_mul_right price (fineCutPct_mono h)
  have h2 := fineCutAmount_mono h
  omega

/-- Art. 14(2): a higher duty never breaks the minimum. -/
theorem art14Met_mono (g : OtherGroup) (year price : Nat) {d d' : Nat} (h : d ≤ d')
    (hm : art14Met g year d price = true) : art14Met g year d' price = true := by
  simp only [art14Met, Bool.or_eq_true, decide_eq_true_iff] at *
  omega

/-- Art. 14(2): 48 % of the WAP sufficed in 2019 but not in 2020 (WAP EUR 120 per kg, duty
    EUR 58 per kg, i.e. 48,3 % and below EUR 60). -/
theorem fineCut_2020_stricter :
    art14Met .fineCut 2019 5800 12000 = true ∧ art14Met .fineCut 2020 5800 12000 = false := by
  decide

/-- Art. 14(4): France, Corsica, 2010 to 2015: minimum percentage of the retail selling price
    (basis points) for other manufactured tobacco. -/
def corsicaOther (g : OtherGroup) (year : Nat) : Option Nat :=
  if year < 2010 || 2015 < year then none else
  match g with
  | .cigarsCigarillos => some 1000
  | .fineCut => some (if year ≤ 2012 then 2700 else if year ≤ 2014 then 3000 else 3500)
  | .otherSmoking => some 2200

/-! ## Arts. 15 to 18: prices, collection, exemptions, euro conversion -/

/-- Art. 15(1) as read in C-221/15: a national ban on selling below the price on the tax stamp is
    compatible if that price was freely determined by the manufacturer or importer. -/
def minimumSalePriceRuleCompatible (priceFreelyDetermined : Bool) : Bool :=
  priceFreelyDetermined

/-- Art. 15(2): a scale of retail selling prices is allowed if it has sufficient scope and
    variety and applies to the whole group without distinction. -/
def priceScaleLawful (sufficientScope appliesWithoutDistinction : Bool) : Bool :=
  sufficientScope && appliesWithoutDistinction

/-- Art. 16(1): a Member State collecting by tax stamps must make them available to
    manufacturers and dealers of other Member States. -/
def collectionCompliant (usesTaxStamps stampsAvailableToOthers : Bool) : Bool :=
  !usesTaxStamps || stampsAvailableToOthers

/-- Art. 17: grounds on which a Member State may exempt or refund. -/
inductive ExemptionGround where
  /-- (a) denatured tobacco for industrial or horticultural purposes. -/
  | denaturedIndustrial
  /-- (b) destroyed under administrative supervision. -/
  | destroyed
  /-- (c) solely for scientific tests and product quality tests. -/
  | scientificTests
  /-- (d) reworked by the producer. -/
  | reworked
  deriving DecidableEq, Repr

/-- Art. 17: every ground is optional ("may"); C-55/21: point (b) does not require a refund for
    tobacco destroyed under customs supervision after release for consumption. -/
def exemptionMandatory (_ : ExemptionGround) : Bool := false

/-- C-55/21: no refund is required under Art. 17(b). -/
theorem c55_21 : exemptionMandatory .destroyed = false := rfl

/-- Art. 18(1): the euro rate is that of the first working day of October of `year`, as a day
    number, given the holidays `hol`. -/
def exchangeRateDay (hol : List Date) (year : Nat) : Nat :=
  Reg1182_71.nextWorkingDay hol (Date.toDays ⟨year, 10, 1⟩)

/-- Art. 18(1): the euro rate fixed in October of `year` applies from 1 January of the next
    year. -/
def exchangeRateAppliesFrom (year : Nat) : Date := ⟨year + 1, 1, 1⟩

/-- Art. 18(1): the rate day is never before 1 October. -/
theorem exchangeRateDay_ge (hol : List Date) (year : Nat) :
    Date.toDays ⟨year, 10, 1⟩ ≤ exchangeRateDay hol year :=
  Reg1182_71.le_nextWorkingDay hol _

/-- Art. 18(2): a Member State may keep its amounts if the conversion would raise the duty in
    national currency by less than 5 % and by less than the national equivalent of EUR 5
    (`eur5`), i.e. by less than the lower of the two. -/
def mayKeepAmount (old new eur5 : Nat) : Bool :=
  decide ((new - old) * 10000 < 500 * old) && decide (new - old < eur5)

/-- Art. 18(2): an unchanged amount may always be kept. -/
theorem mayKeep_same (old eur5 : Nat) (h0 : 0 < old) (h5 : 0 < eur5) :
    mayKeepAmount old old eur5 = true := by
  simp [mayKeepAmount]; omega

/-- Art. 19(1): the Commission reports every four years; next report year after one made in
    `lastReportYear`. -/
def nextReportYear (lastReportYear : Nat) : Nat := lastReportYear + 4

/-- Art. 21: the Directives repealed (as amended by the acts in Annex I, Part A). -/
def repealed : List String := ["92/79/EEC", "92/80/EEC", "95/59/EC"]

/-- Art. 22: entry into force on 1 January 2011. -/
def entryIntoForce : Date := ⟨2011, 1, 1⟩

/-! ## Non-vacuity -/

/-- Arts. 8 and 10: a realistic structure (EUR 100 specific, 20 % ad valorem, 20 % VAT, WAP
    EUR 300 per 1 000) meets the band and the minimum: the overall duty of EUR 160 is below 60 %
    of the WAP, but above EUR 115. -/
theorem witness :
    bandMet 2026 10000 2000 2000 30000 = true ∧
    art10Met .germany 2026 (overall 10000 2000 30000) 30000 = true ∧
    decide (6000 * 30000 ≤ 10000 * overall 10000 2000 30000) = false := by
  decide

/-! ## Completion: Arts. 1, 6, 7, 15 to 17, 19 to 21 and 23 -/

/-- Art. 1: the Directive harmonises the structure and rates of excise duty on manufactured tobacco. -/
inductive Harmonised where
  | structure
  | rates
  deriving DecidableEq, Repr

/-- Art. 6: a converter not established in the Union is not a manufacturer. -/
theorem outside_union_not_manufacturer (c : Bool) : isManufacturer false c = false := rfl

/-- Art. 7(2): one ad valorem rate and one specific amount for all cigarettes. -/
def uniformRates (adValoremRates specificAmounts : List Nat) : Bool :=
  adValoremRates.all (· == adValoremRates.headD 0) && specificAmounts.all (· == specificAmounts.headD 0)

theorem two_rates_not_uniform : uniformRates [500, 600] [100, 100] = false := by decide

/-- Art. 7(3): at the final stage, the same ratio between the specific duty and the ad valorem
duty plus turnover tax in all Member States (ratios compared by cross-multiplication). -/
def sameRatio (spec1 adv1 spec2 adv2 : Nat) : Bool := spec1 * adv2 == spec2 * adv1

theorem ratio_example : sameRatio 1 3 2 6 = true := by decide

/-- Art. 7(4): a minimum tax component is allowed if the mixed structure and the Art. 8 band of
the specific component are respected. -/
def minimumComponentAllowed (mixedStructureKept art8BandRespected : Bool) : Bool :=
  mixedStructureKept && art8BandRespected

/-- Art. 15(1): who fixes the maximum retail selling price; national price controls compatible
with Union law are not hindered. -/
inductive PriceSetter where
  | manufacturer
  | representative
  | importer
  | memberState
  deriving DecidableEq, Repr

def mayFixMaxRetailPrice : PriceSetter → Bool
  | .memberState => false
  | _ => true

/-- Art. 16(1): collection by other means must not obstruct intra-Union trade; Art. 16(2):
importers and Union manufacturers follow the same system. -/
def otherMeansCompliant (obstacleToTrade : Bool) : Bool := !obstacleToTrade

/-- Art. 17 last paragraph: Member States set the conditions and formalities. -/
def conditionsSetBy : String := "Member States"

/-- Art. 19(3), (4): statistical data exclude individual persons and entities, and no trade
secrets are divulged. -/
def dataMayBeListed (individualPersonData : Bool) : Bool := !individualPersonData

def mayDivulge (revealsSecret : Bool) : Bool := !revealsSecret

/-- Art. 20: the main provisions of national law are communicated to the Commission. -/
def communicationRequired (mainProvisionAdopted : Bool) : Bool := mainProvisionAdopted

/-- Art. 21: references to the repealed Directives read as references to this Directive. -/
def readReference (ref : String) : String :=
  if ref == "92/79/EEC" || ref == "92/80/EEC" || ref == "95/59/EC" then "2011/64/EU" else ref

theorem old_reference : readReference "95/59/EC" = "2011/64/EU" := by decide

/-- Art. 23: addressed to the Member States. -/
def addressees : String := "Member States"

end EuLaw.Tax.TobaccoExcise
