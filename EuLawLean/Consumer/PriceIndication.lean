import EuLawLean.Consumer.UnfairCommercialPractices

/-!
# Directive 98/6/EC on consumer protection in the indication of the prices of products

ELI: <http://data.europa.eu/eli/dir/1998/6/oj>. Consolidated text of 28 May 2022
(01998L0006-20220528), retrieved from CELLAR on 11 December 2026. Published in OJ L 80 of
18 March 1998, p. 27. The only amending act recorded by CELLAR is Directive (EU) 2019/2161 (the
"Omnibus" Directive), which inserted Art. 6a (prior price in price reduction announcements) and
replaced Art. 8 (penalties); it is included in the consolidated text, and no later amendment is
recorded. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: purpose; products offered by traders to consumers (Art. 2(d) and (e)).
* Art. 2(a): the selling price is the final price for a unit or a given quantity, including VAT
  and all other taxes. Case law (operative parts read in this run):
  - C-476/14 Citroën Commerce (7 July 2016): transfer costs from manufacturer to dealer payable by
    the consumer must be included in the selling price indicated in an advertisement which, in the
    eyes of the consumer, sets out an offer;
  - C-543/21 Verband Sozialer Wettbewerb (29 June 2023): the selling price does not include the
    deposit on returnable containers;
  - C-62/25 (26 March 2026): flat-rate processing costs that vary with the total order and are
    payable only below a minimum order value need not be included, in so far as they are
    indicated clearly and the minimum is not set so as to make payment unavoidable in practice.
* Art. 2(b): the unit price is the final price per kilogram, litre, metre, square metre or cubic
  metre, or per a different customary unit of quantity.
* Art. 2(c): products sold in bulk are not pre-packaged and are measured in the consumer's
  presence.
* Art. 3(1): selling price and unit price for all products, the unit price subject to Art. 5;
  the unit price need not be indicated if identical to the selling price.
* Art. 3(2): Member State options for products supplied in the course of a service, and for
  sales by auction and of works of art and antiques.
* Art. 3(3): for products sold in bulk, only the unit price.
* Art. 3(4): an advertisement mentioning the selling price also indicates the unit price, subject
  to Art. 5.
* Art. 4(1): the prices must be unambiguous, easily identifiable and clearly legible; Member
  States may limit the maximum number of prices. Art. 4(2): unit price of the declared quantity;
  where net weight and net drained weight are both required, the drained weight suffices.
* Art. 5(1): national waiver where the unit price is not useful or would be confusing; Art. 5(2):
  for non-food products, a national list of products for which the obligation remains.
* Art. 6: transitional national exemption from the unit price for certain small retail
  businesses, except for products sold in bulk, subject to Art. 12.
* Art. 6a (inserted by Directive 2019/2161, applicable from 28 May 2022, the date recorded as
  `UnfairCommercialPractices.omnibusDate`, Art. 7(1) of Directive 2019/2161, which is also the
  date of the consolidated version): (1) any announcement of a price reduction indicates the prior
  price; (2) the prior price is the lowest price applied by the trader during a period of not less
  than 30 days before the reduction; (3) different rules for goods liable to deteriorate or expire
  rapidly; (4) a shorter period for products on the market for less than 30 days; (5) for
  progressively increased reductions, the price without reduction before the first application.
  C-330/23 Aldi Süd (26 September 2024), operative part: a reduction announced as a percentage or
  by a promotional statement must be determined on the basis of the prior price; para. 27: the
  reduced price cannot be equal to or higher than the prior price.
  For a general announcement covering shops with different prices, the Commission applies this
  rule to each shop's own public prices. Its guidance distinguishes genuinely individual offers,
  new arrivals, seasonal restocking and uninterrupted progressive campaigns (Notice 2021/C 526/02,
  sections 2.1, 2.3, 4.2 and 4.3, OJ C 526, pp. 135–140,
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52021XC1229(06)>).
* Art. 7: measures to inform the persons concerned of the national law.
* Art. 8 (as replaced by Directive 2019/2161): effective, proportionate and dissuasive penalties;
  the indicative criteria (a) to (f); notification of the rules by 28 November 2021.
* Art. 9: the transition period of Directive 95/58/EC is extended until, and Directives
  79/581/EEC and 88/314/EEC are repealed with effect from, the date of Art. 11(1).
* Art. 10: Member States may adopt or keep provisions more favourable to consumer information and
  price comparison, without prejudice to the Treaty.
* Art. 11(1): national measures in force and applicable by 18 March 2000.
* Art. 12: Commission report within three years of 18 March 2000; the Parliament and Council act
  within three years of the Commission's proposal.
* Art. 13: entry into force on the day of publication, 18 March 1998.

## Assumptions

* Amounts are in euro cents. The unit price is rounded down to the cent; rounding is a matter of
  national practice and is not regulated by the Directive.
* Quantities are given in a base subunit (gram, millilitre, millimetre, square or cubic
  centimetre, or item); the reference unit of Art. 2(b) is a number of subunits (1000 g for one
  kilogram, or 100 g where that unit is customary in the Member State).
* C-476/14: costs payable by the consumer that are unavoidable (`compulsoryCharges`) are part of
  the selling price whenever the indication is an offer; whether it is one is an input.
* Art. 3(2): an exclusion of Art. 3(1) also removes the bulk rule of Art. 3(3), which derogates
  from Art. 3(1); it does not reach advertisements, which are governed by Art. 3(4).
* Art. 5: a national waiver cannot remove the unit price of products sold in bulk, which is then
  the only price indicated (Art. 3(3)); Art. 3(1), last sentence (identical prices), and Art. 6
  (small retailers) also apply to the unit price of Art. 3(4).
* Art. 6: whether the national exemption is still in force for a business is an input (the
  transitional period has no end date in the text).
* Art. 6a(3): the different rule for perishable goods is modelled as a different reference
  period; Art. 6a(4): the shorter period applies only while the product has been on the market for
  less than 30 days. A new arrival on continuous sale must have completed the applicable
  reference period. A shorter fixed national period must be positive (Commission Notice
  2021/C 526/02, section 4.2). A returning product can use a longer reference window with
  at least 30 distinct days of offers. The optional national route allowing traders to choose
  and disclose a shorter period for new arrivals is outside the model.
* Art. 6a(5): "the price without the price reduction before the first application" is read as the
  prior price computed on the day of the first reduction. The caller establishes the continuous
  campaign, its start and each further reduction. Separate campaigns following a price increase
  use the ordinary rule (Notice section 4.3).
* Price history: the trader's prices are spells of days `[start, stop)`; a price is "applied
  during" the reference period if its spell has at least one day in the period. Where no price was
  applied in the period, no prior price exists and a reduction announcement cannot comply.
  A single-shop history contains all public offers. The multi-shop entry point filters records
  by shop and public availability. For restocking it checks the seller's chosen window;
  whether the age of a previous season's price must also be disclosed under Art. 7 of the
  Unfair Commercial Practices Directive is a separate, case-specific question.
* C-330/23: an announced percentage complies if it is positive and does not exceed the reduction
  computed on the prior price (in basis points, rounded down); a "price highlight" without a
  percentage complies if the reduced price is below the prior price.
* Evaluative findings (legibility, usefulness of the unit price, more favourable national rules,
  adequacy of penalties) are Boolean inputs.
-/

namespace EuLaw.Consumer.PriceIndication

open EuLaw.Time

/-! ## Dates: Arts. 6a, 8, 9, 11, 12 and 13 -/

/-- Art. 13: publication in OJ L 80 of 18 March 1998. -/
def publication : Date := ⟨1998, 3, 18⟩

/-- Art. 13: entry into force on the day of publication. -/
def entryIntoForce : Date := publication

/-- Art. 11(1): national measures in force and applicable not later than 18 March 2000. -/
def applicationDate : Date := ⟨2000, 3, 18⟩

/-- Art. 9(2): Directives 79/581/EEC and 88/314/EEC are repealed with effect from the date of
    Art. 11(1); Art. 9(1): the transition period of Directive 95/58/EC runs until then. -/
def oldDirectivesRepealed : Date := applicationDate

/-- Art. 9(2): Directives 79/581/EEC and 88/314/EEC still apply on day `d`. -/
def oldDirectivesApply (d : Date) : Bool := decide (d < oldDirectivesRepealed)

/-- Art. 12, first paragraph: the Commission report is due three years after the date of
    Art. 11(1). -/
def reviewReportDeadline : Date := applicationDate.addMonths 36

/-- Art. 12, second paragraph: the Parliament and Council act within three years of the
    Commission's proposal. -/
def reexaminationDeadline (proposal : Date) : Date := proposal.addMonths 36

/-- Art. 8(3): the penalty rules are notified to the Commission by 28 November 2021. -/
def penaltyNotificationDeadline : Date := ⟨2021, 11, 28⟩

/-- Art. 6a, inserted by Directive 2019/2161: applicable from 28 May 2022 (Art. 7(1) of that
    Directive), the date already recorded for the Unfair Commercial Practices Directive. -/
def priorPriceRuleDate : Date := UnfairCommercialPractices.omnibusDate

/-- Art. 11(1): the national rules apply on day `d`. -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Art. 6a: the prior price rule applies on day `d`. -/
def art6aApplies (d : Date) : Bool := decide (priorPriceRuleDate ≤ d)

/-- Arts. 8(3), 11(1), 12 and 13: the dates are in chronological order. -/
theorem dates_in_order :
    entryIntoForce ≤ applicationDate ∧ applicationDate ≤ reviewReportDeadline ∧
      penaltyNotificationDeadline ≤ priorPriceRuleDate := by
  decide

/-! ## Scope: Arts. 1 and 2(d) and (e) -/

/-- Art. 1 with Art. 2(d) and (e): the product is offered by a trader acting within his
    commercial or professional activity to a natural person buying outside his own. The facts are
    those of the Unfair Commercial Practices Directive scope record, whose definitions of consumer
    and trader have the same elements. -/
def inScope (s : UnfairCommercialPractices.Scope) : Bool :=
  UnfairCommercialPractices.isConsumer s && s.traderForTrade

/-! ## Selling price: Art. 2(a) -/

/-- Art. 2(a) as read in C-62/25: a flat-rate processing fee charged on an order. -/
structure ProcessingFee where
  /-- Amount in cents. -/
  amount : Nat
  /-- Point (i) of the ruling: the fee varies with the total amount of the order. -/
  variesWithOrderTotal : Bool
  /-- Point (ii) of the ruling: the fee is payable only below a minimum order value. -/
  onlyBelowMinimumOrder : Bool
  /-- The fee is indicated clearly. -/
  indicatedClearly : Bool
  /-- The minimum is set so that paying the fee is unavoidable in practice. -/
  unavoidableInPractice : Bool
  deriving DecidableEq, Repr

/-- Art. 2(a), C-62/25 (operative part): the fee need not be part of the selling price. -/
def ProcessingFee.excluded (f : ProcessingFee) : Bool :=
  f.variesWithOrderTotal && f.onlyBelowMinimumOrder && f.indicatedClearly &&
    !f.unavoidableInPractice

/-- Art. 2(a): the components of the price of a unit or given quantity of a product, in cents. -/
structure PriceItems where
  /-- Price before taxes. -/
  net : Nat
  /-- Art. 2(a): VAT. -/
  vat : Nat
  /-- Art. 2(a): all other taxes. -/
  otherTaxes : Nat := 0
  /-- C-476/14: unavoidable costs payable by the consumer (such as transfer costs of a car). -/
  compulsoryCharges : Nat := 0
  /-- C-543/21: deposit on a returnable container. -/
  deposit : Nat := 0
  /-- C-62/25: a flat-rate processing fee, if any. -/
  processingFee : Option ProcessingFee := none
  deriving DecidableEq, Repr

/-- Helper for Art. 2(a): the part of a processing fee included in the selling price. -/
def feeIncluded : Option ProcessingFee → Nat
  | none => 0
  | some f => if f.excluded then 0 else f.amount

/-- Art. 2(a): the selling price, the final price including VAT and all other taxes. -/
def sellingPrice (p : PriceItems) : Nat :=
  p.net + p.vat + p.otherTaxes + p.compulsoryCharges + feeIncluded p.processingFee

/-- Art. 2(a): the selling price includes VAT and all other taxes. -/
theorem taxes_le_sellingPrice (p : PriceItems) :
    p.net + p.vat + p.otherTaxes ≤ sellingPrice p := by
  unfold sellingPrice; omega

/-- Art. 2(a), C-476/14: unavoidable charges payable by the consumer are in the selling price. -/
theorem compulsory_le_sellingPrice (p : PriceItems) : p.compulsoryCharges ≤ sellingPrice p := by
  unfold sellingPrice; omega

/-- Art. 2(a), C-543/21: the deposit does not change the selling price. -/
theorem deposit_irrelevant (p : PriceItems) (d : Nat) :
    sellingPrice { p with deposit := d } = sellingPrice p := rfl

/-- Art. 2(a), C-62/25: a fee meeting the conditions of the ruling is not in the selling price. -/
theorem excluded_fee_irrelevant (p : PriceItems) (f : ProcessingFee) (h : f.excluded = true) :
    sellingPrice { p with processingFee := some f } =
      sellingPrice { p with processingFee := none } := by
  simp [sellingPrice, feeIncluded, h]

/-- Art. 2(a), C-62/25, counterexample: a fee that is unavoidable in practice stays in the
    selling price even if it varies with the order and is indicated clearly. -/
theorem unavoidable_fee_included (p : PriceItems) (a : Nat) :
    sellingPrice { p with processingFee := some ⟨a, true, true, true, true⟩ } =
      sellingPrice { p with processingFee := none } + a := by
  simp [sellingPrice, feeIncluded, ProcessingFee.excluded]

/-! ## Unit price: Arts. 2(b), 3(1) and 4(2) -/

/-- Art. 2(b): the quantity of the product and the reference unit, in the same base subunit
    (1000 g for one kilogram, 1000 ml for one litre, or a customary unit such as 100 g). -/
structure Quantity where
  /-- Quantity of the product, in subunits (Art. 4(2): the declared quantity). -/
  amount : Nat
  /-- Subunits in the reference unit of Art. 2(b). -/
  reference : Nat
  deriving DecidableEq, Repr

/-- Art. 2(b): the unit price in cents, rounded down. -/
def unitPrice (sp : Nat) (q : Quantity) : Nat := sp * q.reference / q.amount

/-- Art. 3(1), last sentence: when the quantity is one reference unit, the unit price is identical
    to the selling price and need not be indicated. -/
theorem unitPrice_identical (sp : Nat) (q : Quantity) (hq : q.amount = q.reference)
    (hpos : 0 < q.reference) : unitPrice sp q = sp := by
  unfold unitPrice; rw [hq]; exact Nat.mul_div_cancel sp hpos

/-- Art. 2(b): the unit price rises with the selling price. -/
theorem unitPrice_mono_price {a b : Nat} (h : a ≤ b) (q : Quantity) :
    unitPrice a q ≤ unitPrice b q := by
  unfold unitPrice; exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 2(b): for the same selling price, a larger pack has a lower or equal unit price. -/
theorem unitPrice_anti_amount (sp : Nat) {q₁ q₂ : Quantity} (hr : q₁.reference = q₂.reference)
    (hpos : 0 < q₁.amount) (h : q₁.amount ≤ q₂.amount) : unitPrice sp q₂ ≤ unitPrice sp q₁ := by
  unfold unitPrice; rw [hr]; exact Nat.div_le_div_left h hpos

/-- Art. 4(2): the quantity on which a unit price is computed. -/
inductive Basis where
  /-- The quantity declared under national and Union provisions. -/
  | declared
  /-- The net drained weight. -/
  | netDrained
  deriving DecidableEq, Repr

/-- Art. 4(2): the basis is acceptable; the net drained weight suffices where net weight and net
    drained weight are both required. -/
def basisAcceptable (netAndDrainedRequired : Bool) : Basis → Bool
  | .declared => true
  | .netDrained => netAndDrainedRequired

/-! ## Which prices must be indicated: Arts. 3, 5 and 6 -/

/-- Arts. 3(1) and 3(4): the two indications. -/
inductive Indication where
  /-- Art. 2(a). -/
  | sellingPrice
  /-- Art. 2(b). -/
  | unitPrice
  deriving DecidableEq, Repr

/-- Arts. 3(1) and 3(4): an offer of a product, or an advertisement. -/
inductive Medium where
  /-- Art. 3(1): products offered to consumers. -/
  | offer
  /-- Art. 3(4): an advertisement. -/
  | advertisement
  deriving DecidableEq, Repr

/-- The facts of an offer or advertisement relevant to Arts. 3, 5 and 6. -/
structure Offer where
  /-- Art. 3(1) or 3(4). -/
  medium : Medium := .offer
  /-- Art. 2(c), Art. 3(3): sold in bulk. -/
  bulk : Bool := false
  /-- Art. 3(4): the advertisement mentions the selling price. -/
  mentionsSellingPrice : Bool := true
  /-- Art. 3(1), last sentence: the unit price is identical to the selling price. -/
  unitPriceIdentical : Bool := false
  /-- Art. 3(2), first indent: product supplied in the course of the provision of a service. -/
  inService : Bool := false
  /-- Art. 3(2), second indent: sale by auction, or of works of art or antiques. -/
  auctionArtAntiques : Bool := false
  /-- Art. 5(2): a non-food product. -/
  nonFood : Bool := false
  deriving DecidableEq, Repr

/-- The options taken by the Member State (Arts. 3(2), 5 and 6), as they bear on the offer. -/
structure Options where
  /-- Art. 3(2), first indent. -/
  exemptServices : Bool := false
  /-- Art. 3(2), second indent. -/
  exemptAuctionsArt : Bool := false
  /-- Art. 5(1): national law waives the unit price for this product. -/
  art5Waiver : Bool := false
  /-- Art. 5(2): the non-food product is on the national list where the obligation remains. -/
  onNonFoodList : Bool := false
  /-- Art. 6: the national small-retail exemption covers the business. -/
  art6SmallRetail : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(2): the Member State has excluded the offer from Art. 3(1). -/
def art3_2Excluded (o : Offer) (m : Options) : Bool :=
  (m.exemptServices && o.inService) || (m.exemptAuctionsArt && o.auctionArtAntiques)

/-- Art. 5(1) and (2): the unit price is waived by national law; for a non-food product on the
    national list of Art. 5(2) the obligation remains. -/
def art5Waived (o : Offer) (m : Options) : Bool :=
  m.art5Waiver && !(o.nonFood && m.onNonFoodList)

/-- Arts. 3(1), 5 and 6: the unit price of a pre-packaged product need not be indicated. -/
def unitPriceExempt (o : Offer) (m : Options) : Bool :=
  o.unitPriceIdentical || art5Waived o m || (m.art6SmallRetail && !o.bulk)

/-- Arts. 3(1) to 3(4), 5 and 6: the indications required. -/
def required (o : Offer) (m : Options) : List Indication :=
  match o.medium with
  | .offer =>
    if art3_2Excluded o m then []
    else if o.bulk then [.unitPrice]
    else .sellingPrice :: (if unitPriceExempt o m then [] else [.unitPrice])
  | .advertisement =>
    if o.mentionsSellingPrice && !unitPriceExempt o m then [.unitPrice] else []

/-- Art. 3(1): a pre-packaged product not excluded under Art. 3(2) always bears its selling
    price. -/
theorem sellingPrice_required (o : Offer) (m : Options) (hm : o.medium = .offer)
    (hx : art3_2Excluded o m = false) (hb : o.bulk = false) :
    Indication.sellingPrice ∈ required o m := by
  simp [required, hm, hx, hb]

/-- Art. 3(3): for products sold in bulk, only the unit price. -/
theorem bulk_only_unitPrice (o : Offer) (m : Options) (hm : o.medium = .offer)
    (hx : art3_2Excluded o m = false) (hb : o.bulk = true) :
    required o m = [.unitPrice] := by
  simp [required, hm, hx, hb]

/-- Art. 6: the small-retail exemption does not reach products sold in bulk. -/
theorem art6_not_bulk (o : Offer) (m : Options) (hm : o.medium = .offer)
    (hx : art3_2Excluded o m = false) (hb : o.bulk = true) :
    Indication.unitPrice ∈ required o m := by
  simp [required, hm, hx, hb]

/-- Art. 3(1), last sentence: no unit price where it is identical to the selling price. -/
theorem identical_no_unitPrice (o : Offer) (m : Options) (hb : o.bulk = false)
    (hi : o.unitPriceIdentical = true) : Indication.unitPrice ∉ required o m := by
  unfold required
  cases o.medium <;> simp [unitPriceExempt, hb, hi] <;> split <;> simp

/-- Art. 5(2): for a non-food product on the national list, a waiver does not remove the unit
    price. -/
theorem nonFoodList_keeps_unitPrice (o : Offer) (m : Options) (hn : o.nonFood = true)
    (hl : m.onNonFoodList = true) : art5Waived o m = false := by
  simp [art5Waived, hn, hl]

/-- Art. 3(4): an advertisement never requires the selling price, only the unit price. -/
theorem advertisement_unitPrice_only (o : Offer) (m : Options) (hm : o.medium = .advertisement) :
    Indication.sellingPrice ∉ required o m := by
  simp only [required, hm]; split <;> simp

/-- Arts. 3(1) and 3(4), non-vacuity: an ordinary pre-packaged product requires both prices. -/
theorem default_requires_both : required {} {} = [.sellingPrice, .unitPrice] := by decide

/-! ## Presentation: Art. 4(1) -/

/-- Art. 4(1): how the prices are displayed. -/
structure Display where
  /-- Art. 4(1): unambiguous. -/
  unambiguous : Bool
  /-- Art. 4(1): easily identifiable. -/
  easilyIdentifiable : Bool
  /-- Art. 4(1): clearly legible. -/
  clearlyLegible : Bool
  /-- Number of prices indicated. -/
  pricesShown : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1): the display complies; `maxPrices` is the optional national limit on the number of
    prices to be indicated. -/
def art4Compliant (maxPrices : Option Nat) (d : Display) : Bool :=
  d.unambiguous && d.easilyIdentifiable && d.clearlyLegible &&
    (match maxPrices with
     | none => true
     | some k => decide (d.pricesShown ≤ k))

/-! ## Prior price in price reduction announcements: Art. 6a -/

/-- Art. 6a(2): a price applied by the trader on the days `[start, stop)`. -/
structure PriceSpell where
  /-- First day the price is applied. -/
  start : Date
  /-- First day it is no longer applied. -/
  stop : Date
  /-- Price in cents. -/
  price : Nat
  deriving DecidableEq, Repr

/-- Art. 6a(2): the price was applied on at least one day of the period `[a, b)` (day numbers). -/
def PriceSpell.overlaps (s : PriceSpell) (a b : Nat) : Bool :=
  decide (max a s.start.toDays < min b s.stop.toDays)

/-- Art. 6a(2): the prices applied during the period `[a, b)`. -/
def pricesIn (h : List PriceSpell) (a b : Nat) : List Nat :=
  (h.filter (fun s => s.overlaps a b)).map (·.price)

/-- Art. 6a(2): the lowest of a list of prices, if any. -/
def lowest : List Nat → Option Nat
  | [] => none
  | x :: xs =>
    match lowest xs with
    | none => some x
    | some m => some (min x m)

/-- Art. 6a(2): the lowest price applied during the `period` days before the day `r` on which the
    reduction is applied. -/
def priorPriceOver (h : List PriceSpell) (r : Date) (period : Nat) : Option Nat :=
  lowest (pricesIn h (r.toDays - period) r.toDays)

/-- Art. 6a(2) to (5): the reference period chosen by the Member State. -/
structure Art6aOptions where
  /-- Art. 6a(2): not shorter than 30 days. -/
  period : Nat := 30
  /-- Art. 6a(3): a different period for goods liable to deteriorate or expire rapidly. -/
  perishablePeriod : Option Nat := none
  /-- Art. 6a(4): a shorter period for products on the market for less than 30 days. -/
  newProductPeriod : Option Nat := none
  /-- Art. 6a(5): the rule for progressively increased reductions. -/
  progressiveRule : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6a(2) and (4): the options respect the Directive (general period of at least 30 days, the
    period for new products shorter than the general one). -/
def Art6aOptions.valid (o : Art6aOptions) : Bool :=
  decide (30 ≤ o.period) &&
    (match o.newProductPeriod with
     | none => true
     | some k => decide (0 < k ∧ k < o.period))

/-- Art. 6a(3) and (4): the product reduced. -/
structure Product where
  /-- Art. 6a(3): liable to deteriorate or expire rapidly. -/
  perishable : Bool := false
  /-- Art. 6a(4), Commission Notice 2021/C 526/02, section 4.2: days since the same
      trader first offered the product at the time of this step, assuming continuous sale. -/
  daysOnMarket : Nat := 365
  deriving DecidableEq, Repr

/-- Art. 6a(2) to (4): the reference period for the product. -/
def referencePeriod (o : Art6aOptions) (p : Product) : Nat :=
  match p.perishable, o.perishablePeriod with
  | true, some k => k
  | _, _ =>
    if p.daysOnMarket < 30 then o.newProductPeriod.getD o.period else o.period

/-- Art. 6a(2): with valid options, an ordinary product established on the market is compared
    with at least 30 days of prices. -/
theorem referencePeriod_ge_30 (o : Art6aOptions) (p : Product) (hv : o.valid = true)
    (hp : p.perishable = false) (hm : 30 ≤ p.daysOnMarket) : 30 ≤ referencePeriod o p := by
  simp only [Art6aOptions.valid, Bool.and_eq_true, decide_eq_true_eq] at hv
  simp only [referencePeriod, hp]
  have : ¬ p.daysOnMarket < 30 := by omega
  simp [this]; exact hv.1

/-- Art. 6a(1): a price reduction announcement. -/
structure Announcement where
  /-- Day on which the (current step of the) reduction is applied. -/
  day : Date
  /-- Art. 6a(5), Notice section 4.3: successive increases of the discount within the same
      uninterrupted campaign, with no price increase in between. -/
  progressive : Bool := false
  /-- Art. 6a(5): day of the first application of the reduction. -/
  firstReductionDay : Date := day
  /-- Art. 6a(1): the prior price indicated, in cents. -/
  indicatedPrior : Nat
  /-- The reduced selling price, in cents. -/
  reducedPrice : Nat
  /-- C-330/23: the percentage announced, in basis points, if any. -/
  percentBp : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 6a(2) and (5): the day before which the reference period runs. -/
def referenceDay (o : Art6aOptions) (a : Announcement) : Date :=
  if o.progressiveRule && a.progressive then a.firstReductionDay else a.day

/-- Art. 6a(4) and (5): in an uninterrupted progressive campaign using the national
    option, the initial reference price is fixed at the first reduction. Assess a new
    product's age on that day even if it is over 30 days old at a later step. -/
def productAtReference (o : Art6aOptions) (p : Product) (a : Announcement) : Product :=
  { p with daysOnMarket := p.daysOnMarket - (a.day.toDays - (referenceDay o a).toDays) }

/-- Art. 6a(2) to (5): the minimum in the selected window, given the history of the same
    trader's product at the point of sale concerned. The separate test in `compliant` checks
    that a new arrival has been on sale for the required period. -/
def priorPrice (o : Art6aOptions) (p : Product) (h : List PriceSpell) (a : Announcement) :
    Option Nat :=
  priorPriceOver h (referenceDay o a) (referencePeriod o (productAtReference o p a))

/-- C-330/23: the reduction from the prior price, in basis points, rounded down. -/
def reductionBp (prior reduced : Nat) : Nat := (prior - reduced) * 10000 / prior

/-- Art. 6a(1) and (2) as read in C-330/23: an announced percentage is positive and is determined
    on the basis of the prior price. -/
def percentOk (prior : Nat) (a : Announcement) : Bool :=
  match a.percentBp with
  | none => true
  | some bp => decide (0 < bp) && decide (bp ≤ reductionBp prior a.reducedPrice)

/-- Art. 6a(1)-(2), C-330/23: check the price shown and the reduction against the
    reference price established for this announcement. -/
def Announcement.matchesPrior (a : Announcement) (prior : Nat) : Bool :=
  (a.indicatedPrior == prior) && decide (a.reducedPrice < prior) && percentOk prior a

/-- Art. 6a(1) and (2), C-330/23: the announcement indicates the prior price, the reduced price is
    below it, and any percentage is computed on it. -/
def compliant (o : Art6aOptions) (p : Product) (h : List PriceSpell) (a : Announcement) : Bool :=
  match priorPrice o p h a with
  | none => false
  | some pp =>
      let atReference := productAtReference o p a
      decide (referencePeriod o atReference ≤ atReference.daysOnMarket) &&
        a.matchesPrior pp

/-- Art. 6a(1) and (2), Commission Notice 2021/C 526/02, section 2.1: a price for the same
    trader and product, at the physical or online shop identified by `pointOfSale`. -/
structure PointOfSalePrice where
  pointOfSale : String
  spell : PriceSpell
  /-- Art. 6a(2), Commission Notice section 2.3: include offers available to the public,
      including an advertised short-term code accessible to many customers. An individual
      birthday voucher or individually negotiated price is outside that public history. -/
  publiclyAvailable : Bool := true
  deriving DecidableEq, Repr

/-- Art. 6a(2), Commission Notice 2021/C 526/02, section 2.1: the price history for the shop
    in which the consumer sees the reduction. -/
def historyAt (h : List PointOfSalePrice) (pointOfSale : String) : List PriceSpell :=
  h.filterMap fun row => if row.pointOfSale = pointOfSale && row.publiclyAvailable then some row.spell else none

/-- Art. 6a(2), Commission Notice section 4.2: distinct days on which the same good was
    offered in the reference window. Two overlapping public prices count the day once. -/
def daysOffered (h : List PriceSpell) (endDay : Date) (window : Nat) : Nat :=
  let first := endDay.toDays - window
  (List.range' first (endDay.toDays - first)).countP fun d =>
    h.any fun spell => spell.overlaps d (d + 1)

/-- Art. 6a(2),(4), Notice section 4.2: the same seller resumes offering the same good
    after an interruption. This ordinary (non-perishable) route uses the seller's selected
    window, at least as long as the general reference period, with at least 30 days of
    actual offers. The minimum includes every public price in that window. -/
def resumedPriorPrice (o : Art6aOptions) (h : List PriceSpell) (a : Announcement)
    (window : Nat) : Option Nat :=
  let endDay := referenceDay o a
  if max 30 o.period ≤ window ∧ 30 ≤ daysOffered h endDay window then
    priorPriceOver h endDay window
  else none

/-- Art. 6a(2), Notice section 4.2: an eligible reference for a resumed offer is always
    supported by at least 30 distinct days of offers in the seller's chosen window. -/
theorem resumed_price_needs_thirty_days {o : Art6aOptions} {h : List PriceSpell} {a : Announcement}
    {window prior : Nat} (eligible : resumedPriorPrice o h a window = some prior) :
    30 ≤ daysOffered h (referenceDay o a) window := by
  simp only [resumedPriorPrice] at eligible
  split at eligible
  · next valid => exact valid.2
  · contradiction

/-- Art. 6a(1)-(5), Notice sections 2.1–2.3 and 4.2: check one shop's general promotion.
    For a continuous offer use the product's age. For the same ordinary good offered again
    after an interruption, supply the chosen lookback in days. Its eligibility is established
    from this shop's offers, independently of any shorter new-arrival option. -/
def compliantAt (o : Art6aOptions) (p : Product) (h : List PointOfSalePrice) (pointOfSale : String)
    (a : Announcement) (resumedWindow : Option Nat := none) : Bool :=
  let prices := historyAt h pointOfSale
  match resumedWindow with
  | none => compliant o p prices a
  | some window => (resumedPriorPrice o prices a window).any a.matchesPrior

/-- Art. 6a(2), Commission Notice 2021/C 526/02, section 2.1: a price applied at another
    shop anywhere in the trader's history cannot affect this shop's price reduction. -/
theorem other_shop_preserves_compliance (o : Art6aOptions) (p : Product)
    (before after : List PointOfSalePrice) (row : PointOfSalePrice) (pointOfSale : String)
    (other : row.pointOfSale ≠ pointOfSale) (a : Announcement) (resumedWindow : Option Nat := none) :
    compliantAt o p (before ++ row :: after) pointOfSale a resumedWindow =
      compliantAt o p (before ++ after) pointOfSale a resumedWindow := by
  simp [compliantAt, historyAt, other]

/-- Art. 6a(2), Commission Notice section 2.3: a price offered privately to one customer
    cannot change the prior price against which the general promotion is tested. -/
theorem personal_offer_preserves_compliance (o : Art6aOptions) (p : Product)
    (before after : List PointOfSalePrice) (shop : String) (s : PriceSpell) (a : Announcement)
    (resumedWindow : Option Nat := none) :
    compliantAt o p (before ++ ⟨shop, s, false⟩ :: after) shop a resumedWindow =
      compliantAt o p (before ++ after) shop a resumedWindow := by
  simp [compliantAt, historyAt]

/-- Art. 6a(2), Notice section 4.2: repeating a record cannot add days to the offer history. -/
theorem duplicate_spell_preserves_days (s : PriceSpell) (h : List PriceSpell) (d : Date) (w : Nat) :
    daysOffered (s :: s :: h) d w = daysOffered (s :: h) d w := by
  simp [daysOffered, List.any_cons]

/-- Helper for Art. 6a(2): an empty list has no lowest price, and only it. -/
theorem lowest_eq_none {l : List Nat} (h : lowest l = none) : l = [] := by
  cases l with
  | nil => rfl
  | cons x xs => simp only [lowest] at h; split at h <;> simp at h

/-- Helper for Art. 6a(2): the lowest price is at most every price of the list. -/
theorem lowest_le : ∀ (l : List Nat) (m : Nat), lowest l = some m → ∀ x ∈ l, m ≤ x
  | [], _, h, _, _ => by simp [lowest] at h
  | x :: xs, m, h, y, hy => by
    simp only [lowest] at h
    split at h
    · next hn =>
      have := lowest_eq_none hn
      subst this
      simp at h hy
      omega
    · next m' hm' =>
      simp at h
      have ih := lowest_le xs m' hm'
      rcases List.mem_cons.mp hy with rfl | hy'
      · omega
      · have := ih y hy'
        omega

/-- Helper for Art. 6a(2): the lowest price is one of the prices of the list. -/
theorem lowest_mem : ∀ (l : List Nat) (m : Nat), lowest l = some m → m ∈ l
  | [], _, h => by simp [lowest] at h
  | x :: xs, m, h => by
    simp only [lowest] at h
    split at h
    · simp at h; simp [h]
    · next m' hm' =>
      simp at h
      have ih := lowest_mem xs m' hm'
      by_cases hc : x ≤ m'
      · rw [Nat.min_eq_left hc] at h; simp [h]
      · rw [Nat.min_eq_right (by omega)] at h; subst h; exact List.mem_cons_of_mem _ ih

/-- Helper for Art. 6a(2): the prices applied in a period. -/
theorem mem_pricesIn {h : List PriceSpell} {a b x : Nat} :
    x ∈ pricesIn h a b ↔ ∃ s ∈ h, s.overlaps a b = true ∧ s.price = x := by
  simp only [pricesIn, List.mem_map, List.mem_filter]
  constructor
  · rintro ⟨s, ⟨hs, ho⟩, hp⟩; exact ⟨s, hs, ho, hp⟩
  · rintro ⟨s, hs, ho, hp⟩; exact ⟨s, ⟨hs, ho⟩, hp⟩

/-- Art. 6a(2): the prior price is never above any price applied by the trader in the reference
    period. -/
theorem priorPriceOver_le {h : List PriceSpell} {r : Date} {period pp : Nat}
    (hp : priorPriceOver h r period = some pp) (s : PriceSpell) (hs : s ∈ h)
    (ho : s.overlaps (r.toDays - period) r.toDays = true) : pp ≤ s.price :=
  lowest_le _ pp hp s.price (mem_pricesIn.mpr ⟨s, hs, ho, rfl⟩)

/-- Art. 6a(2): the prior price is a price actually applied by the trader in the reference
    period. -/
theorem priorPriceOver_applied {h : List PriceSpell} {r : Date} {period pp : Nat}
    (hp : priorPriceOver h r period = some pp) :
    ∃ s ∈ h, s.overlaps (r.toDays - period) r.toDays = true ∧ s.price = pp :=
  mem_pricesIn.mp (lowest_mem _ pp hp)

/-- Art. 6a(2): a longer reference period (above the 30-day minimum, by national choice or
    Art. 10) can only lower the prior price. -/
theorem priorPriceOver_antitone {h : List PriceSpell} {r : Date} {k₁ k₂ a b : Nat}
    (hk : k₁ ≤ k₂) (h₁ : priorPriceOver h r k₁ = some a) (h₂ : priorPriceOver h r k₂ = some b) :
    b ≤ a := by
  obtain ⟨s, hs, ho, rfl⟩ := priorPriceOver_applied h₁
  apply priorPriceOver_le h₂ s hs
  simp only [PriceSpell.overlaps, decide_eq_true_eq] at ho ⊢
  omega

/-- Art. 6a(1) and (2), C-330/23 para. 27: in a compliant announcement, the indicated prior price
    is not above, and the reduced price is strictly below, every price applied in the reference
    period. -/
theorem compliant_below_period {o : Art6aOptions} {p : Product} {h : List PriceSpell}
    {a : Announcement} (hc : compliant o p h a = true) (s : PriceSpell) (hs : s ∈ h)
    (ho : s.overlaps ((referenceDay o a).toDays - referencePeriod o (productAtReference o p a))
      (referenceDay o a).toDays = true) :
    a.indicatedPrior ≤ s.price ∧ a.reducedPrice < s.price := by
  unfold compliant at hc
  split at hc
  · simp at hc
  · next pp hpp =>
    simp only [Announcement.matchesPrior, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hc
    have := priorPriceOver_le hpp s hs ho
    omega

/-- Art. 6a(2): without the Art. 6a(5) rule the reference period runs before the day of the
    announced reduction. -/
theorem referenceDay_of_not_progressive (o : Art6aOptions) (a : Announcement)
    (h : a.progressive = false) : referenceDay o a = a.day := by
  simp [referenceDay, h]

/-- Art. 6a(1) and (2), C-330/23 para. 27: the reduced price is below the prior price
    indicated. -/
theorem compliant_reduced_lt {o : Art6aOptions} {p : Product} {h : List PriceSpell}
    {a : Announcement} (hc : compliant o p h a = true) : a.reducedPrice < a.indicatedPrior := by
  unfold compliant at hc
  split at hc
  · simp at hc
  · simp only [Announcement.matchesPrior, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hc
    omega

/-- Art. 6a(5), witness history: 10.00 until 1 March 2024, 9.00 (first reduction) from 1 to
    10 March, 8.00 (second step) from 11 March. -/
def progressiveHistory : List PriceSpell :=
  [⟨⟨2024, 1, 1⟩, ⟨2024, 3, 1⟩, 1000⟩, ⟨⟨2024, 3, 1⟩, ⟨2024, 3, 11⟩, 900⟩,
   ⟨⟨2024, 3, 11⟩, ⟨2024, 4, 1⟩, 800⟩]

/-- Art. 6a(5), witness announcement of the second step, "was 10.00, now 8.00". -/
def progressiveStep : Announcement :=
  { day := ⟨2024, 3, 11⟩, progressive := true, firstReductionDay := ⟨2024, 3, 1⟩,
    indicatedPrior := 1000, reducedPrice := 800 }

/-- Art. 6a(5), counterexample: under the progressive reduction rule the announced prior price
    (10.00) is compliant yet above a price (9.00) applied in the 30 days before the current step,
    so "the prior price is never above a price of the last 30 days" fails for progressive
    reductions; without the option the same announcement does not comply. -/
theorem progressive_counterexample :
    compliant { progressiveRule := true } {} progressiveHistory progressiveStep = true ∧
      ∃ s ∈ progressiveHistory,
        s.overlaps (progressiveStep.day.toDays - 30) progressiveStep.day.toDays = true ∧
          s.price < progressiveStep.indicatedPrior ∧
      compliant {} {} progressiveHistory progressiveStep = false := by
  refine ⟨by decide, ⟨⟨2024, 3, 1⟩, ⟨2024, 3, 11⟩, 900⟩, by decide, by decide, by decide, by decide⟩

/-! ## National measures: Arts. 7, 8 and 10 -/

/-- Art. 8(2)(a) to (f): the indicative criteria for penalties, with the same wording as
    Art. 13(2) of the Unfair Commercial Practices Directive, so the type is reused. -/
abbrev Criterion := UnfairCommercialPractices.Criterion

/-- Art. 8(2): all the indicative criteria. -/
def criteria : List Criterion :=
  [.natureGravityScaleDuration, .mitigationByTrader, .previousInfringements, .financialBenefits,
   .penaltiesInOtherMemberStates, .otherFactors]

/-- Art. 8(1): the penalties are effective, proportionate and dissuasive, and Art. 7: the persons
    concerned are informed of the national law. -/
def nationalMeasuresAdequate (effective proportionate dissuasive informed : Bool) : Bool :=
  effective && proportionate && dissuasive && informed

/-- Art. 10: a national provision going beyond the Directive is allowed if it is more favourable
    to consumer information and price comparison and compatible with the Treaty. -/
def moreFavourableAllowed (moreFavourable treatyCompatible : Bool) : Bool :=
  moreFavourable && treatyCompatible

/-! ## Wave completion: Arts. 4 to 8, 10 and 14 -/

/-- Art. 4(1): a Member State may cap the number of prices to be indicated. -/
def priceCountOk (cap : Option Nat) (shown : Nat) : Bool :=
  match cap with
  | some c => decide (shown ≤ c)
  | none => true

/-- Art. 4(2): with both net and net drained weight required, the drained weight unit price
    suffices. -/
def unitPriceQuantity (drainedWeightRequired : Bool) : String :=
  if drainedWeightRequired then "net drained weight" else "declared quantity"

/-- Art. 5(1): grounds for waiving the unit price. -/
inductive WaiverGround where
  | notUsefulByNature | notUsefulByPurpose | liableToConfuse
  deriving DecidableEq, Repr

/-- Art. 5(2): the positive list technique applies only to non-food products. -/
def positiveListAllowed (food : Bool) : Bool := !food

/-- Art. 6: grounds of excessive burden for small retailers. -/
inductive BurdenGround where
  | numberOfProducts | salesArea | placeOfSale | notDirectlyAccessible | formOfBusiness
  deriving DecidableEq, Repr

/-- Art. 6: the transitional exemption needs a small retail business and an excessive burden,
    and never covers bulk products. -/
def art6ExemptionAvailable (small excessiveBurden bulk : Bool) : Bool := small && excessiveBurden && !bulk

theorem art6_never_bulk (s b : Bool) : art6ExemptionAvailable s b true = false := by
  cases s <;> cases b <;> rfl

/-- Art. 6a(2): the reference period for the prior price is at least 30 days. -/
def art6aMinimumDays : Nat := 30

/-- Art. 6a(3)-(5): the Member State options. -/
inductive Art6aOption where
  | perishableRules | shorterPeriodNewProduct | progressiveReference
  deriving DecidableEq, Repr

/-- Art. 6a(4): the shorter period is only for a product on the market for less than 30 days. -/
def shorterPeriodAvailable (daysOnMarket : Nat) : Bool := decide (daysOnMarket < art6aMinimumDays)

/-- Art. 7: Member States inform all persons concerned of the transposing law. -/
def art7Ok (informationMeasures : Bool) : Bool := informationMeasures

/-- Art. 8(1): penalties effective, proportionate and dissuasive and actually implemented. -/
def art8PenaltiesOk (effective proportionate dissuasive implemented : Bool) : Bool :=
  effective && proportionate && dissuasive && implemented

/-- Art. 8(2)(e): cross-border penalties are taken into account only where information is
    available through the mechanism of Regulation 2017/2394. -/
def crossBorderPenaltyConsidered (crossBorder infoViaCPC : Bool) : Bool := crossBorder && infoViaCPC

/-- Art. 10: more favourable provisions on consumer information and price comparison are allowed,
    within the Treaty. -/
def art10Allowed (moreFavourable treatyCompatible : Bool) : Bool := moreFavourable && treatyCompatible

/-- Art. 14: addressees. -/
def addresseesArt14 : String := "the Member States"

end EuLaw.Consumer.PriceIndication
