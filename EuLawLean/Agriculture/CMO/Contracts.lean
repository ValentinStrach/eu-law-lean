import EuLawLean.Time.Calendar

/-!
# Common Market Organisation: written contracts (Arts. 148 and 168)

Regulation (EU) No 1308/2013, consolidated version 02013R1308-20260818,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02013R1308-20260818>, and Regulation
(EU) 2026/1739 of 8 July 2026 amending it as regards the strengthening of the position of
farmers in the food supply chain (OJ L, 29.7.2026,
<https://eur-lex.europa.eu/eli/reg/2026/1739/oj>), both retrieved from CELLAR on
10 December 2026. Regulation 2026/1739 entered into force on 18 August 2026 (twentieth day after
publication), but Art. 1, points (4) and (9), which replace Arts. 148 and 168, apply from
19 August 2028 (Art. 5); the consolidated text of 18 August 2026 therefore still shows the old
articles.

## Until 18 August 2028 (Arts. 148 and 168 as amended by Regulation (EU) 2017/2393)

* Art. 148(1) (milk) and 168(1) (other sectors, except milk and sugar): a Member State may
  decide that deliveries by a farmer (producer) to a processor (for Art. 168 also a distributor)
  must be covered by a written contract and/or that first purchasers must make a written offer.
* Arts. 148(1a) and 168(1a): where the Member State has not done so, a producer, a producer
  organisation or an association of producer organisations may require a written contract,
  unless the first purchaser is a micro, small or medium-sized enterprise.
* Arts. 148(3) and 168(5): no contract is required for deliveries by a member to its
  cooperative whose statutes have similar effects.

## From 19 August 2028 (Arts. 148 and 168 as replaced by Regulation 2026/1739)

* Para. 1: deliveries in the Union by farmers, farmers' associations, producer organisations or
  their associations to processors, distributors or retailers (for milk also collectors)
  "shall be covered by a written contract".
* Para. 2: Member States may extend the obligation to other operators, or make written offers
  mandatory.
* Para. 4: the contract is made in advance, in writing (including electronic form), and states
  price, quantity, duration, payment, delivery arrangements and force majeure; a contract with a
  minimum duration longer than six months (milk) or twelve months (other sectors) includes a
  revision clause that the farmer side can trigger.
* Para. 5 (derogations): (a) delivery by a member to its producer organisation or cooperative
  whose statutes provide transparent, democratically decided price rules made known in advance;
  (b) free delivery or disposal of products no longer fit for sale.
* Para. 6 (Member State options): no contract where (a) the first purchaser is a micro or small
  enterprise; (b) the value does not exceed a limit set by the Member State, at most EUR 10 000;
  (c) milk: conclusion and payment at the time of delivery; other sectors: delivery and payment
  simultaneous or, for justified reasons, within 3 working days; (d) seasonal fluctuations or
  perishability; (e) traditional or customary selling practices; (f) other sectors only:
  products for which the Member State considers the aims achieved or the obligation not
  appropriate or proportionate.
* Para. 7: where no contract is required under para. 5(b) or 6, the farmer side may still
  require one.
* Para. 8: Member States may require a minimum duration of at least six months, which the farmer
  side may refuse in writing.

Findings:
* The cooperative and producer organisation derogation of para. 5(a) is not among the cases in
  which the farmer may require a contract under para. 7 (`coop_not_overridable`).
* The size exemption narrows: the old "micro, small or medium-sized" purchaser exemption of
  para. 1a becomes an optional "micro or small" exemption (`medium_purchaser_new`).

Assumptions:
* The seller is taken to produce the products on its holding (para. 1, second subparagraph).
* Under the old rules, a Member State decision of para. 1 is taken to cover every stage of the
  delivery; the written-offer variant and the collector stages are not distinguished.
* Para. 7 is read literally: where both para. 5(a) and para. 6 apply, the farmer may require a
  contract.
* The working days of para. 6(c) are counted by the caller (see `EuLaw.Time.Reg1182_71`).
* Sugar (Art. 125) is outside both articles: no obligation is computed.
-/

namespace EuLaw.Agriculture.CMO.Contracts

open EuLaw.Time

inductive Sector where
  | milk | sugar | other
  deriving DecidableEq, Repr

inductive Seller where
  | farmer | farmersAssociation | producerOrganisation
  /-- An operator not covered by para. 1 (for example a trader). -/
  | otherOperator
  deriving DecidableEq, Repr

inductive Buyer where
  | processor | collector | distributor | retailer
  deriving DecidableEq, Repr

/-- Size of the first purchaser (Recommendation 2003/361/EC). -/
inductive Size where
  | micro | small | medium | large
  deriving DecidableEq, Repr

inductive Organisation where
  | cooperative | producerOrganisation
  deriving DecidableEq, Repr

/-- A delivery. -/
structure Delivery where
  date : Date
  sector : Sector
  seller : Seller
  buyer : Buyer
  purchaserSize : Size
  /-- Delivery by a member to its own organisation, if so. -/
  toOwnOrganisation : Option Organisation := none
  /-- The statutes meet para. 5(a) (new) or have similar effects (old). -/
  statutesQualify : Bool := false
  /-- Para. 5(b): free delivery, or disposal of products no longer fit for sale. -/
  freeOrDisposal : Bool := false
  /-- Value of the deliveries agreed, in euros. -/
  value : Nat
  /-- Milk, para. 6(c): conclusion and payment at the time of delivery. -/
  paidAtDelivery : Bool := false
  /-- Other sectors, para. 6(c): working days between delivery and payment, if paid. -/
  paymentDelay : Option Nat := none
  delayJustified : Bool := false
  seasonalOrPerishable : Bool := false
  traditionalPractice : Bool := false
  /-- The seller requires a written contract (old para. 1a, new para. 7). -/
  sellerRequests : Bool := false
  deriving DecidableEq, Repr

/-- Member State choices. -/
structure MSOptions where
  /-- Old para. 1: written contracts compulsory. -/
  compulsory : Bool := false
  /-- New para. 2(a): extension to operators not covered by para. 1. -/
  extendToOthers : Bool := false
  /-- New para. 6(a) to (f). -/
  exemptSmallPurchaser : Bool := false
  valueLimit : Option Nat := none
  exemptImmediatePayment : Bool := false
  exemptSeasonal : Bool := false
  exemptTraditional : Bool := false
  /-- Para. 6(f) (other sectors): the Member State decision for the products concerned. -/
  exemptAimsAchieved : Bool := false
  deriving DecidableEq, Repr

/-- Date from which the 2026/1739 versions apply. -/
def newRulesDate : Date := ⟨2028, 8, 19⟩

def newRulesApply (d : Date) : Bool := newRulesDate.toDays ≤ d.toDays

/-- The seller is a farmer, farmers' association or producer organisation. -/
def Seller.covered : Seller → Bool
  | .otherOperator => false
  | _ => true

/-! ## Old rules (until 18 August 2028) -/

def oldBuyerCovered (s : Sector) (b : Buyer) : Bool :=
  match s, b with
  | .milk, .processor | .milk, .collector => true
  | .other, .processor | .other, .distributor => true
  | _, _ => false

def oldCoopExempt (del : Delivery) : Bool :=
  del.toOwnOrganisation == some .cooperative && del.statutesQualify

def Size.isSME : Size → Bool
  | .large => false
  | _ => true

/-- Arts. 148(1), (1a), (3) and 168(1), (1a), (5) before 19 August 2028. -/
def oldRequired (ms : MSOptions) (del : Delivery) : Bool :=
  del.sector != .sugar && del.seller.covered && oldBuyerCovered del.sector del.buyer &&
    !oldCoopExempt del &&
    (ms.compulsory || (del.sellerRequests && !del.purchaserSize.isSME))

/-! ## New rules (from 19 August 2028) -/

def newBuyerCovered (s : Sector) (b : Buyer) : Bool :=
  match s, b with
  | .milk, _ => true
  | .other, .collector => false
  | .other, _ => true
  | .sugar, _ => false

/-- Para. 5(a). -/
def exempt5a (del : Delivery) : Bool := del.toOwnOrganisation.isSome && del.statutesQualify

/-- Para. 6(b): the Member State limit, capped at EUR 10 000. -/
def effectiveValueLimit (ms : MSOptions) : Option Nat := ms.valueLimit.map (min 10000)

/-- Para. 6(c). -/
def immediatePayment (del : Delivery) : Bool :=
  match del.sector with
  | .milk => del.paidAtDelivery
  | _ => match del.paymentDelay with
    | some n => n == 0 || (del.delayJustified && n ≤ 3)
    | none => false

/-- Para. 6: an exemption chosen by the Member State applies. -/
def exempt6 (ms : MSOptions) (del : Delivery) : Bool :=
  (ms.exemptSmallPurchaser && (del.purchaserSize == .micro || del.purchaserSize == .small)) ||
  (match effectiveValueLimit ms with
    | some l => decide (del.value ≤ l)
    | none => false) ||
  (ms.exemptImmediatePayment && immediatePayment del) ||
  (ms.exemptSeasonal && del.seasonalOrPerishable) ||
  (ms.exemptTraditional && del.traditionalPractice) ||
  (del.sector == .other && ms.exemptAimsAchieved)

/-- Paras. 1, 2(a), 5, 6 and 7 of the new Arts. 148 and 168. -/
def newRequired (ms : MSOptions) (del : Delivery) : Bool :=
  let covered := del.seller.covered && newBuyerCovered del.sector del.buyer
  let inScope := del.sector != .sugar && (covered || ms.extendToOthers)
  let base := inScope && !exempt5a del && !del.freeOrDisposal && !exempt6 ms del
  let para7 := covered && del.sellerRequests && (del.freeOrDisposal || exempt6 ms del)
  base || para7

/-- Whether a written contract is required, on the date of the delivery. -/
def required (ms : MSOptions) (del : Delivery) : Bool :=
  if newRulesApply del.date then newRequired ms del else oldRequired ms del

/-- New para. 4(c)(iii): a revision clause is needed for a minimum duration (months) longer than
six months (milk) or twelve months (other sectors). -/
def revisionClauseRequired (s : Sector) (minDurationMonths : Nat) : Bool :=
  match s with
  | .milk => 6 < minDurationMonths
  | _ => 12 < minDurationMonths

/-- New para. 8: a national minimum duration is valid only if at least six months. -/
def minDurationValid (months : Nat) : Bool := 6 ≤ months

/-! ## Theorems -/

/-- From 19 August 2028, a covered delivery with no derogation needs a written contract,
whatever the Member State has chosen, unless it used a para. 6 option. -/
theorem new_required_of_no_exemption (ms : MSOptions) (del : Delivery)
    (hs : del.sector ≠ .sugar) (hc : del.seller.covered = true)
    (hb : newBuyerCovered del.sector del.buyer = true)
    (h5a : exempt5a del = false) (h5b : del.freeOrDisposal = false)
    (h6 : exempt6 ms del = false) : newRequired ms del = true := by
  simp [newRequired, hs, hc, hb, h5a, h5b, h6]

/-- Para. 6(b): a delivery worth more than EUR 10 000 is never exempt on account of its value. -/
theorem value_limit_capped (ms : MSOptions) (l : Nat) (h : effectiveValueLimit ms = some l) :
    l ≤ 10000 := by
  cases hv : ms.valueLimit <;> simp [effectiveValueLimit, hv] at h
  omega

/-- Para. 7: where the Member State exempts a delivery under para. 6, the farmer side may still
obtain a contract. -/
theorem para7 (ms : MSOptions) (del : Delivery) (hc : del.seller.covered = true)
    (hb : newBuyerCovered del.sector del.buyer = true) (hr : del.sellerRequests = true)
    (h6 : exempt6 ms del = true) : newRequired ms del = true := by
  simp [newRequired, hc, hb, hr, h6]

/-- The para. 5(a) derogation cannot be overridden by a request of the farmer. -/
theorem coop_not_overridable (ms : MSOptions) (del : Delivery) (h5a : exempt5a del = true)
    (h5b : del.freeOrDisposal = false) (h6 : exempt6 ms del = false) :
    newRequired ms del = false := by
  simp [newRequired, h5a, h5b, h6]

/-- A medium-sized purchaser can no longer escape the obligation on account of its size. -/
theorem medium_purchaser_new (ms : MSOptions) (del : Delivery) (hm : del.purchaserSize = .medium)
    (hs : del.sector ≠ .sugar) (hc : del.seller.covered = true)
    (hb : newBuyerCovered del.sector del.buyer = true) (h5a : exempt5a del = false)
    (h5b : del.freeOrDisposal = false) (hv : ms.valueLimit = none)
    (hi : ms.exemptImmediatePayment = false) (hse : ms.exemptSeasonal = false)
    (ht : ms.exemptTraditional = false) (ha : ms.exemptAimsAchieved = false) :
    newRequired ms del = true := by
  apply new_required_of_no_exemption ms del hs hc hb h5a h5b
  simp [exempt6, effectiveValueLimit, hm, hv, hi, hse, ht, ha]

/-- Under the old rules, without a Member State decision, an SME purchaser need not sign a
written contract even if the farmer asks for one. -/
theorem medium_purchaser_old (ms : MSOptions) (del : Delivery) (hm : del.purchaserSize = .medium)
    (hc : ms.compulsory = false) : oldRequired ms del = false := by
  simp [oldRequired, hm, hc, Size.isSME]

end EuLaw.Agriculture.CMO.Contracts
