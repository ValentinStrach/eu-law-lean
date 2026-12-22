import EuLawLean.Tax.VAT.Rates

/-!
# VAT Directive 2006/112/EC, Titles VII and VIII: taxable amount, remaining rules on rates

Arts. 72 to 95, 98a, 100, 101a, 104, 105a and 129a of Directive 2006/112/EC (consolidated version
02006L0112-20250414). The structure of rates (Arts. 96 to 98, 105b) is in `Rates`.

Amounts are in cents, exclusive of VAT unless stated; rates in tenths of a percent as in `Rates`.
-/

namespace EuLaw.Tax.VAT.TaxableAmount

open EuLaw.Time EuLaw.Tax.VAT

/-! ## Taxable amount of supplies (Arts. 72 to 82) -/

/-- Arts. 74 to 76: purchase price of the goods or similar goods, or else cost price. -/
def purchaseOrCost (purchase : Option Nat) (cost : Nat) : Nat := purchase.getD cost

/-- Art. 72: open market value: a comparable arm's-length price, or else, for goods, at least the
    purchase or cost price, and for services at least the full cost. -/
def openMarketValue (comparable : Option Nat) (goods : Bool) (purchase : Option Nat) (cost : Nat) :
    Nat := comparable.getD (if goods then purchaseOrCost purchase cost else cost)

/-- Arts. 73, 78 and 79: components of an ordinary price. -/
structure Price where
  fromCustomer : Nat
  fromThirdParty : Nat := 0
  /-- Subsidies directly linked to the price. -/
  linkedSubsidy : Nat := 0
  /-- Art. 78(a): taxes, duties, levies, other than VAT. -/
  taxes : Nat := 0
  /-- Art. 78(b): commission, packing, transport, insurance. -/
  incidental : Nat := 0
  /-- Art. 79(a) and (b): discounts for early payment and at the time of supply. -/
  discounts : Nat := 0
  /-- Art. 79(c): repayments of expenditure in the customer's name, in a suspense account. -/
  disbursements : Nat := 0
  /-- Subsidy not linked to the price: outside the taxable amount. -/
  generalSubsidy : Nat := 0
  deriving Repr

/-- Arts. 73, 78 and 79: the taxable amount. Disbursements and general subsidies stay out. -/
def Price.taxable (p : Price) : Nat :=
  p.fromCustomer + p.fromThirdParty + p.linkedSubsidy + p.taxes + p.incidental - p.discounts

/-- Art. 79(c): disbursements do not affect the taxable amount. -/
theorem disbursement_neutral (p : Price) (d : Nat) :
    { p with disbursements := d }.taxable = p.taxable := rfl

/-- Arts. 78, second paragraph, and 79(c): expenses under a separate agreement are incidental only by
    national option; VAT on disbursements is never deductible by the intermediary. -/
def incidentalIncluded (separateAgreement optionUsed : Bool) : Bool := !separateAgreement || optionUsed

/-- Art. 73a: goods supplied for a multi-purpose voucher: consideration paid for it, or its face
    value, less the VAT it contains. `rate` in tenths of a percent. -/
def voucherAmount (paid : Option Nat) (faceValue rate : Nat) : Nat :=
  paid.getD faceValue * 1000 / (1000 + rate)

/-- Transactions without a price. -/
inductive Priceless where
  /-- Arts. 16 and 18: private use of goods, retention of goods. -/
  | selfSupply
  /-- Art. 26: private use of assets, free services. -/
  | freeService
  /-- Art. 17: transfer to another Member State. -/
  | transfer
  /-- Art. 27: internal service. -/
  | internalService
  deriving DecidableEq, Repr

/-- Arts. 74 to 77: their taxable amount. -/
def Priceless.amount (p : Priceless) (purchase : Option Nat) (cost marketValue : Nat) : Nat :=
  match p with
  | .selfSupply | .transfer => purchaseOrCost purchase cost
  | .freeService => cost
  | .internalService => marketValue

/-- Art. 80(1): a supply between connected persons. -/
structure Connected where
  consideration : Nat
  marketValue : Nat
  recipientFullDeduction : Bool
  supplierFullDeduction : Bool
  /-- The supply is exempt under one of the Articles listed in Art. 80(1)(b). -/
  exemptSupply : Bool
  deriving Repr

/-- Art. 80(1)(a) to (c): when the open market value may replace the price. -/
def Connected.revaluable (c : Connected) : Bool :=
  (c.consideration < c.marketValue && !c.recipientFullDeduction)
    || (c.consideration < c.marketValue && !c.supplierFullDeduction && c.exemptSupply)
    || (c.marketValue < c.consideration && !c.supplierFullDeduction)

/-- Art. 80: taxable amount when the Member State uses the option for this category. -/
def Connected.amount (c : Connected) (optionUsed : Bool) : Nat :=
  if optionUsed && c.revaluable then c.marketValue else c.consideration

/-- Art. 80: between fully deducting persons the price always stands. -/
theorem full_deduction_price (c : Connected) (h1 : c.recipientFullDeduction = true)
    (h2 : c.supplierFullDeduction = true) (o : Bool) : c.amount o = c.consideration := by
  simp [Connected.amount, Connected.revaluable, h1, h2]

/-- Art. 80(3): the VAT Committee must be informed unless the measure was authorised before
    13 August 2006 under Art. 27 of the Sixth Directive. -/
def mustInformCommittee (authorised : Option Date) : Bool :=
  match authorised with
  | some d => !(decide (d < (⟨2006, 8, 13⟩ : Date)))
  | none => true

/-- Arts. 81 and 89: works of art: a fraction (per thousand) of the ordinary taxable amount, for
    States without a reduced rate on 1 January 1993, such that the VAT is at least 5 % of the
    ordinary amount. `rate` in tenths of a percent. -/
def artFractionLawful (fraction rate : Nat) : Bool := 50 * 1000 ≤ fraction * rate

/-- Arts. 81 and 89: with a 20 % rate the fraction must be at least a quarter. -/
example : artFractionLawful 250 200 = true ∧ artFractionLawful 249 200 = false := by decide

/-- Art. 82: option to include the investment gold provided by the customer, at open market value. -/
def withCustomerGold (amount goldValue : Nat) (option82 : Bool) : Nat :=
  if option82 then amount + goldValue else amount

/-! ## Acquisitions and imports (Arts. 83 to 89) -/

/-- Arts. 83 and 84: acquisition: same factors as a domestic supply (purchase or cost price for
    Arts. 21 and 22), plus the excise duty due from or paid by the acquirer, less the excise duty
    refunded in the State of departure. -/
def acquisitionAmount (base excise exciseRefunded : Nat) : Nat := base + excise - exciseRefunded

/-- Arts. 85 to 87: importation. -/
structure ImportValue where
  customsValue : Nat
  /-- Art. 86(1)(a): duties and levies due abroad or by reason of importation, not VAT. -/
  duties : Nat
  /-- Art. 86(1)(b): incidental expenses up to the first place of destination. -/
  toFirstDestination : Nat
  /-- Art. 86(1)(b): transport to another place in the Community, `none` when not known at the time
      of the chargeable event. -/
  toFurtherDestination : Option Nat
  /-- Art. 87: early-payment discounts and rebates obtained at importation. -/
  discounts : Nat
  deriving Repr

/-- Arts. 85 to 87: the taxable amount, the additions not being already in the customs value. -/
def ImportValue.taxable (v : ImportValue) : Nat :=
  v.customsValue + v.duties + v.toFirstDestination + v.toFurtherDestination.getD 0 - v.discounts

/-- Art. 86(2): first place of destination: the one on the consignment note, or else the place of
    the first transfer of cargo in the State of importation. -/
def firstDestination (onConsignmentNote : Option String) (firstTransfer : String) : String :=
  onConsignmentNote.getD firstTransfer

/-- Art. 88: re-importation after repair or processing abroad: taxed as if the work had been done in
    the Member State, that is on the work and materials added, not on the goods themselves. -/
def reimportAmount (_goodsValue workAndMaterials : Nat) : Nat := workAndMaterials

/-! ## Miscellaneous (Arts. 90 to 92) -/

/-- Art. 90: events after the supply. -/
inductive LaterEvent where
  /-- Cancellation or refusal, or price reduction, by the given amount. -/
  | reduction (amount : Nat)
  /-- Total or partial non-payment. -/
  | nonPayment (amount : Nat)
  deriving DecidableEq, Repr

/-- Art. 90: the taxable amount is reduced accordingly; a State may derogate for non-payment only. -/
def LaterEvent.adjust (derogation90_2 : Bool) (amount : Nat) : LaterEvent → Nat
  | .reduction r => amount - r
  | .nonPayment r => if derogation90_2 then amount else amount - r

/-- Art. 91: source of an exchange rate. -/
inductive RateSource where
  | customsValuation
  | representativeMarket
  | europeanCentralBank
  deriving DecidableEq, Repr

/-- Art. 91: acceptable sources: customs rules on importation; otherwise the latest selling rate or,
    by right, the ECB rate; the customs rate if the State allows it for the category. -/
def rateSourceAllowed (importation customsRateOption : Bool) : RateSource → Bool
  | .customsValuation => importation || customsRateOption
  | .representativeMarket | .europeanCentralBank => !importation

/-- Art. 91(2): conversion between two non-euro currencies goes through the euro rates of each
    (units per euro, in ten-thousandths). -/
def convertThroughEuro (amount fromPerEuro toPerEuro : Nat) : Nat := amount * toPerEuro / fromPerEuro

/-- Art. 92: returnable packing: excluded, then adjusted if not returned; or included, then adjusted
    if returned. -/
def packingAmount (price packing : Nat) (_included returned : Bool) : Nat :=
  if returned then price else price + packing

/-- Art. 92: initial amount before the packing comes back or not. -/
def packingInitial (price packing : Nat) (included : Bool) : Nat :=
  if included then price + packing else price

/-- Art. 92: the two methods end with the same amount. -/
theorem packing_methods_agree (p k : Nat) (r : Bool) :
    packingAmount p k true r = packingAmount p k false r := rfl

/-! ## Application of rates (Arts. 93 to 95, 98a) -/

/-- Art. 93: cases in which the rate at the time of chargeability applies. -/
inductive RateCase where
  | ordinary
  /-- (a) Arts. 65 and 66. -/
  | advanceOrDerogation
  /-- (b) intra-Community acquisition. -/
  | acquisition
  /-- (c) imports subject to customs duties or to their rules. -/
  | dutiableImport
  deriving DecidableEq, Repr

/-- Art. 93: date that fixes the applicable rate. -/
def rateDate (c : RateCase) (event chargeable : Date) : Date :=
  match c with
  | .ordinary => event
  | _ => chargeable

/-- Art. 94: rate of an acquisition or importation: that of the domestic supply of like goods; for
    works of art, collectors' items and antiques taxed at the standard rate at home, a reduced rate
    may apply on importation only. -/
def crossBorderRate (domestic : Nat) (importation artAtStandardRate : Bool)
    (importReduced : Option Nat) : Nat :=
  if importation && artAtStandardRate then importReduced.getD domestic else domestic

/-- Art. 95: after a change of rate, adjustment of an advance payment to the rate of the supply:
    additional tax due (negative: credit). -/
def rateChangeAdjustment (amount rateAtPayment rateAtSupply : Nat) : Int :=
  (amount * rateAtSupply / 1000 : Nat) - ((amount * rateAtPayment / 1000 : Nat) : Int)

/-- Art. 98a: reduced rates and exemptions are not combined with the margin scheme for works of art,
    collectors' items and antiques. -/
def reducedRateAllowed (eligible marginScheme : Bool) : Bool := eligible && !marginScheme

/-- Art. 98a. -/
theorem margin_no_reduced (e : Bool) : reducedRateAllowed e true = false := by cases e <;> rfl

/-! ## Reports and particular provisions (Arts. 100, 101a, 104, 105a, 129a) -/

/-- Art. 100: reports on the scope of Annex III: by 31 December 2028, then every five years. -/
def annexIIIReport (n : Nat) : Date := ⟨2028 + 5 * n, 12, 31⟩

/-- Art. 101a: exemption with deduction for goods and related services for disaster victims: a
    Commission authorisation under Art. 53 of Directive 2009/132/EC is needed, the VAT Committee is
    informed, and the use must stay within Title VIII, Chapter 4 of that Directive. -/
def disasterExemption (authorised committeeInformed useRespected : Bool) : Bool :=
  authorised && committeeInformed && useRespected

/-- Art. 104: regions with their own rates. -/
inductive Region where
  /-- Jungholz and Mittelberg. -/
  | austrianCommunes
  /-- Lesbos, Chios, Samos, the Dodecanese, the Cyclades and four other islands. -/
  | greekIslands
  | azoresMadeira
  deriving DecidableEq, Repr

/-- Art. 104(1) to (3): whether a regional rate is lawful, given the mainland rate: Austria at least
    15 %, Greece up to 30 % lower, Portugal lower without a floor in the text. -/
def Region.rateLawful (r : Region) (mainland regional : Nat) : Bool :=
  match r with
  | .austrianCommunes => regional < mainland && 150 ≤ regional
  | .greekIslands => regional ≤ mainland && mainland * 70 ≤ regional * 100
  | .azoresMadeira => regional < mainland

/-- Art. 104(4): Portugal may tax Lisbon bridge tolls at one of its two reduced rates. -/
def lisbonTollLawful (rate : Nat) (reducedRates : List Nat) : Bool := reducedRates.contains rate

/-- Art. 105a: kinds of historic reduced treatment applied on 1 January 2021. -/
inductive Historic where
  /-- (1), first subparagraph: below 5 %, or zero, on Annex III points other than (1) to (6) and
      (10c). -/
  | superReducedOtherPoints
  /-- (1), second subparagraph: below 5 % on housing outside a social policy. -/
  | housing
  /-- (2): below 12 %, or zero, outside Annex III. -/
  | belowTwelveOutside
  /-- (3): 12 % or more outside Annex III. -/
  | parking
  deriving DecidableEq, Repr

/-- Art. 105a(1) to (3): last day of the historic treatment: only paragraph 2 has a term,
    1 January 2032, or the definitive arrangements if they come first. -/
def Historic.endsOn (h : Historic) (definitive : Option Date) : Option Date :=
  match h with
  | .belowTwelveOutside =>
      let max : Date := ⟨2032, 1, 1⟩
      some (match definitive with | some d => if d < max then d else max | none => max)
  | _ => none

/-- Art. 105a(1), fourth subparagraph, and (3), third subparagraph: other Member States may copy the
    treatments of paragraphs 1 and 3, not those of paragraph 2. -/
def Historic.openToOthers : Historic → Bool
  | .belowTwelveOutside => false
  | _ => true

/-- Art. 105a(4): products whose reduced treatment ends in any case. -/
inductive Polluting where
  | fossilFuelsPeatFirewood
  | pesticidesFertilisers
  deriving DecidableEq, Repr

/-- Art. 105a(4). -/
def Polluting.endsBy : Polluting → Date
  | .fossilFuelsPeatFirewood => ⟨2030, 1, 1⟩
  | .pesticidesFertilisers => ⟨2032, 1, 1⟩

/-- Art. 105a(1), (3), (5) and (6): communication of existing rules, adoption by the States that
    copy them, report of the Commission. -/
def deadlines105a : Date × Date × Date := (⟨2022, 7, 7⟩, ⟨2023, 10, 7⟩, ⟨2025, 7, 1⟩)

/-- Art. 129a: COVID-19 products. -/
inductive CovidProduct where
  /-- In vitro diagnostic devices, conforming to Directive 98/79 or Regulation 2017/746. -/
  | diagnostic (conforming : Bool)
  /-- Vaccines authorised by the Commission or a Member State. -/
  | vaccine (authorised : Bool)
  deriving DecidableEq, Repr

/-- Art. 129a: (reduced rate possible, exemption with deduction possible) on a date; the Article
    applied until 31 December 2022. -/
def CovidProduct.options (p : CovidProduct) (on : Date) : Bool × Bool :=
  if (⟨2022, 12, 31⟩ : Date) < on then (false, false) else
  match p with
  | .diagnostic c => (c, c)
  | .vaccine a => (false, a)

/-! ## Worked examples -/

example : ({ fromCustomer := 10000, taxes := 500, incidental := 300, discounts := 200,
             disbursements := 900 } : Price).taxable = 10600 := by decide
example : voucherAmount (some 12000) 15000 200 = 10000 := by decide
example : (⟨5000, 8000, false, true, false⟩ : Connected).amount true = 8000 := by decide
example : (⟨10000, 1000, 400, none, 0⟩ : ImportValue).taxable = 11400 := by decide
example : rateChangeAdjustment 100000 190 160 = -3000 := by decide
example : Region.greekIslands.rateLawful 240 170 = true := by decide
example : Region.greekIslands.rateLawful 240 160 = false := by decide
example : annexIIIReport 1 = ⟨2033, 12, 31⟩ := rfl
example : (CovidProduct.vaccine true).options ⟨2023, 1, 1⟩ = (false, false) := by decide

end EuLaw.Tax.VAT.TaxableAmount
