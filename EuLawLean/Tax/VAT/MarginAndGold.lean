import EuLawLean.Tax.VAT.Scope

/-!
# VAT Directive 2006/112/EC, Title XII, Chapters 4 and 5: margin scheme, auctions, investment gold

Arts. 311 to 356 of Directive 2006/112/EC (consolidated version 02006L0112-20250414). Amounts in
cents; rates in tenths of a percent. VAT contained in an amount `a` is `a * rate / (1000 + rate)`.
-/

namespace EuLaw.Tax.VAT.MarginAndGold

open EuLaw.Time EuLaw.Tax.VAT

/-- VAT included in an amount. -/
def vatWithin (amount rate : Nat) : Nat := amount * rate / (1000 + rate)

/-! ## Definitions (Arts. 311 and 312) -/

/-- Art. 311(1): goods; the lists of works of art, collectors' items and antiques are Annex IX. -/
inductive Goods where
  /-- (1) movable, suitable for further use as is or after repair. -/
  | secondHand (preciousMetalOrStone : Bool)
  /-- (2) `points5to7`: objects of points (5) to (7) of Annex IX, Part A, which a State need not
      regard as works of art (Art. 311(2)). -/
  | workOfArt (points5to7 : Bool)
  | collectorsItem
  | antique
  | newTransport
  deriving DecidableEq, Repr

/-- Arts. 311 and 313(2): eligible for the margin scheme. A new means of transport sent to another
    Member State never is. -/
def Goods.eligible (excludes5to7 : Bool) : Goods → Bool
  | .secondHand p => !p
  | .workOfArt p => !(p && excludes5to7)
  | .collectorsItem | .antique => true
  | .newTransport => false

/-- Art. 311(1)(5): taxable dealer: buys, applies or imports with a view to resale, in the course of
    an economic activity, for itself or under a commission contract. -/
def taxableDealer (economicActivity viewToResale : Bool) : Bool := economicActivity && viewToResale

/-- Art. 311(3): auction contract: the organiser offers and hands over the goods in its own name but
    on behalf of the principal. -/
def auctionContract (ownName onBehalfOfPrincipal commissionOnSale : Bool) : Bool :=
  ownName && onBehalfOfPrincipal && commissionOnSale

/-- Art. 312: selling and purchase price: consideration with taxes and incidental expenses, without
    the items of Art. 79. -/
def price312 (consideration taxes incidental art79Items : Nat) : Nat :=
  consideration + taxes + incidental - art79Items

/-! ## Margin scheme (Arts. 313 to 325) -/

/-- Arts. 314 and 316: from whom the dealer has the goods. -/
inductive Source where
  /-- 314(a) -/
  | nonTaxable
  /-- 314(b) supply exempt under Art. 136. -/
  | exempt136
  /-- 314(c) small enterprise, capital goods. -/
  | smallEnterprise (capitalGoods : Bool)
  /-- 314(d) other dealer under the margin scheme. -/
  | otherDealer (marginApplied : Bool)
  /-- 316(1)(a) own import of works of art, collectors' items, antiques. -/
  | ownImport
  /-- 316(1)(b) creators or successors in title. -/
  | creator
  /-- 316(1)(c) taxable person other than a dealer. -/
  | taxableNonDealer
  deriving DecidableEq, Repr

/-- Art. 314: margin scheme as of right. -/
def Source.ofRight : Source → Bool
  | .nonTaxable | .exempt136 => true
  | .smallEnterprise c => c
  | .otherDealer m => m
  | _ => false

/-- Art. 316: margin scheme by option: art, collectors' items and antiques for own imports, works of
    art for (b) and (c), and only if no reduced rate was applied to the purchase or importation. -/
def Source.byOption (s : Source) (g : Goods) (reducedRateApplied : Bool) : Bool :=
  !reducedRateApplied && match s, g with
    | .ownImport, .workOfArt _ | .ownImport, .collectorsItem | .ownImport, .antique => true
    | .creator, .workOfArt _ | .taxableNonDealer, .workOfArt _ => true
    | _, _ => false

/-- Arts. 313 to 316 and 319: the margin scheme applies: eligible goods, a source of Art. 314 or the
    option, and no choice of the normal arrangements for this supply. -/
def marginApplies (s : Source) (g : Goods) (excludes5to7 option316 reducedRate normalChosen : Bool) :
    Bool :=
  g.eligible excludes5to7 && (s.ofRight || (option316 && s.byOption g reducedRate)) && !normalChosen

/-- Art. 316(1), as amended by Directive 2022/542: a reduced rate upstream excludes the option. -/
theorem reduced_rate_excludes (g : Goods) (e o n : Bool) :
    marginApplies .creator g e o true n = false := by
  simp [marginApplies, Source.ofRight, Source.byOption]

/-- Art. 316(2): the option lasts at least two calendar years. -/
def optionPeriodLawful (years : Nat) : Bool := 2 ≤ years

/-- Art. 315: the margin and the VAT it contains; a loss is a nil margin. -/
def marginVat (selling purchase rate : Nat) : Nat := vatWithin (selling - purchase) rate

/-- Art. 315: taxable amount: margin less the VAT on it. -/
def marginTaxable (selling purchase rate : Nat) : Nat :=
  (selling - purchase) - marginVat selling purchase rate

/-- Art. 315: selling at a loss: no tax. -/
theorem loss_no_vat (s p r : Nat) (h : s ≤ p) : marginVat s p r = 0 := by
  simp [marginVat, vatWithin, Nat.sub_eq_zero_of_le h]

/-- Art. 317: purchase price of goods imported by the dealer: taxable amount on importation plus the
    import VAT. -/
def importedPurchasePrice (importTaxable importVat : Nat) : Nat := importTaxable + importVat

/-- Art. 318: global margin for a period, for goods taxed at one rate: total sales less total
    purchases, so that losses offset profits. -/
def globalMargin (sales purchases : List Nat) : Nat := sales.sum - purchases.sum

/-- Art. 318: the global margin is never above the sum of the individual positive margins. -/
theorem global_le_individual (l : List (Nat × Nat)) :
    globalMargin (l.map (·.1)) (l.map (·.2)) ≤ (l.map fun x => x.1 - x.2).sum := by
  unfold globalMargin
  induction l with
  | nil => simp
  | cons a t ih => simp only [List.map_cons, List.sum_cons]; omega

/-- Art. 318(1): the simplification needs a consultation of the VAT Committee. -/
def globalMarginAllowed (committeeConsulted optionForCategory : Bool) : Bool :=
  committeeConsulted && optionForCategory

/-- Arts. 320 and 322: deduction by the dealer of the VAT on own imports, works by creators or by
    other taxable persons: only under the normal arrangements. -/
def dealerDeducts (s : Source) (marginUsed : Bool) : Bool :=
  !marginUsed && (s == .ownImport || s == .creator || s == .taxableNonDealer)

/-- Art. 320(2): under the normal arrangements the right arises when the tax on the resale becomes
    chargeable, not at the purchase. -/
def dealerDeductionDate (_purchase resaleChargeable : Date) : Date := resaleChargeable

/-- Art. 321: exempt when exported, or under Arts. 147, 148 or 151. -/
def marginSupplyExempt (article : Nat) : Bool := [146, 147, 148, 151].contains article

/-- Arts. 323, 325, 331, 332 and 339: a buyer never deducts VAT on goods sold under the margin, the
    transitional or the auction arrangements, and the invoice may not show it. -/
def buyerDeducts (specialArrangement : Bool) (vat : Nat) : Nat := if specialArrangement then 0 else vat

/-- Art. 324: separate accounts when both arrangements are used. -/
def separateAccounts (usesNormal usesMargin : Bool) : Bool := usesNormal && usesMargin

/-! ## Second-hand means of transport (Arts. 326 to 332) -/

/-- Art. 326: States allowed: those with other special arrangements on 31 December 1992, and
    Denmark. -/
def transitionalAllowed (m : MemberState) (hadArrangements1992 : Bool) : Bool :=
  hadArrangements1992 || m == .DK

/-- Art. 327(3): a second-hand means of transport: large enough, second-hand and not new. -/
def secondHandTransport (t : Scope.Transport) : Bool := t.isMeans && !t.isNew

/-- Arts. 328 to 330: VAT due: tax on the full price less the tax deemed to be in the purchase price
    at the rate of the State of purchase, but not less than under the margin scheme (the margin being
    at least 10 % of the selling price if the State so provides). -/
def transitionalVat (sellingExclVat rate purchase purchaseRate : Nat) (minimumMargin : Bool) : Nat :=
  let full := sellingExclVat * rate / 1000
  let selling := sellingExclVat + full
  let margin := max (selling - purchase) (if minimumMargin then selling / 10 else 0)
  max (full - vatWithin purchase purchaseRate) (vatWithin margin rate)

/-- Art. 330: the floor. -/
theorem transitional_floor (s r p q : Nat) :
    vatWithin ((s + s * r / 1000) / 10) r ≤ transitionalVat s r p q true := by
  refine Nat.le_trans ?_ (Nat.le_max_right _ _)
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_max_right _ _))

/-! ## Public auctions (Arts. 333 to 341) -/

/-- Arts. 333, 334 and 341: principals for whom the arrangement applies. -/
inductive Principal where
  | nonTaxable
  | exempt136
  | smallEnterprise (capitalGoods : Bool)
  /-- (d) dealer under the margin scheme, or (Art. 341) under the transitional arrangements. -/
  | dealer (marginOrTransitional : Bool)
  | otherTaxable
  deriving DecidableEq, Repr

/-- Arts. 333, 334 and 341. -/
def Principal.covered : Principal → Bool
  | .nonTaxable | .exempt136 => true
  | .smallEnterprise c => c
  | .dealer m => m
  | .otherTaxable => false

/-- Arts. 336, 337 and 339: an auction sale. -/
structure Auction where
  hammerPrice : Nat
  /-- Taxes, commission, packing, transport and insurance charged to the buyer. -/
  buyerCharges : Nat
  /-- Commission from the principal. -/
  sellerCommission : Nat
  deriving Repr

/-- Art. 339: total invoiced to the buyer. -/
def Auction.invoiced (a : Auction) : Nat := a.hammerPrice + a.buyerCharges

/-- Arts. 337 and 340: net amount due to the principal, also stated in the account given to the
    principal, which serves as the principal's invoice. -/
def Auction.toPrincipal (a : Auction) : Nat := a.hammerPrice - a.sellerCommission

/-- Art. 336: margin of the organiser, VAT included. -/
def Auction.margin (a : Auction) : Nat := a.invoiced - a.toPrincipal

/-- Art. 336: taxable amount. -/
def Auction.taxable (a : Auction) (rate : Nat) : Nat := a.margin - vatWithin a.margin rate

/-- Arts. 336 and 337: the margin is the sum of the two commissions. -/
theorem auction_margin (a : Auction) (h : a.sellerCommission ≤ a.hammerPrice) :
    a.margin = a.buyerCharges + a.sellerCommission := by
  unfold Auction.margin Auction.invoiced Auction.toPrincipal; omega

/-- Art. 335: the supply to the organiser takes place when the auction does. -/
def supplyToOrganiserDate (_entrusted auctionDay : Date) : Date := auctionDay

/-- Art. 338: suspense accounts: amounts from the buyer and to the seller, duly substantiated. -/
def suspenseAccountsValid (fromBuyer toSeller substantiated : Bool) : Bool :=
  fromBuyer && toSeller && substantiated

/-! ## Measures against distortion and evasion (Arts. 342 and 343) -/

/-- Art. 343: with a Council authorisation, a minimum margin as a percentage of the selling price. -/
def minimumMarginVat (selling purchase rate minPercent : Nat) (authorised : Bool) : Nat :=
  let floor := if authorised then vatWithin (selling * minPercent / 100) rate else 0
  max (marginVat selling purchase rate) floor

/-- Art. 342: correction of deductions so that dealers gain or lose nothing unjustified. -/
def deductionCorrection (advantage harm : Nat) : Int := (harm : Int) - advantage

/-! ## Investment gold (Arts. 344 to 356) -/

/-- Art. 344(1): bars and coins. -/
inductive Gold where
  /-- Purity in thousandths, weight in milligrams, weight accepted by bullion markets. -/
  | bar (purity milligrams : Nat) (acceptedWeight : Bool)
  /-- Purity, year of minting, legal tender in the country of origin, price and gold value. -/
  | coin (purity minted : Nat) (legalTender : Bool) (price goldValue : Nat)
  deriving DecidableEq, Repr

/-- Art. 344(1) and (2): investment gold; the State may exclude bars of 1 g or less. -/
def Gold.investment (excludesSmallBars : Bool) : Gold → Bool
  | .bar p mg w => 995 ≤ p && w && !(excludesSmallBars && mg ≤ 1000)
  | .coin p y t price value => 900 ≤ p && 1800 < y && t && price * 100 ≤ value * 180

/-- Art. 345: a coin on the list published by the Commission for a year meets the criteria for that
    year. -/
def Gold.investmentWithList (g : Gold) (excludesSmallBars onListForYear : Bool) : Bool :=
  onListForYear || g.investment excludesSmallBars

/-- Art. 345: yearly calendar: information by 1 July, list before 1 December. -/
def coinListDates (year : Nat) : Date × Date := (⟨year, 7, 1⟩, ⟨year, 12, 1⟩)

/-- Arts. 348 to 350: who may opt for taxation of a supply to a taxable person. -/
inductive GoldSupplier where
  /-- Art. 348: producer or transformer: by right. -/
  | producer
  /-- Art. 349: supplier of industrial gold, bars only, if the State allows it. -/
  | industrial
  | other
  deriving DecidableEq, Repr

/-- Arts. 348 and 349: whether the option is available. -/
def GoldSupplier.mayOpt (s : GoldSupplier) (toTaxablePerson isBar stateAllows349 : Bool) : Bool :=
  toTaxablePerson && match s with
    | .producer => true
    | .industrial => isBar && stateAllows349
    | .other => false

/-- Arts. 346, 347, 350: investment gold and the agents in its supply: exempt unless the supplier
    opted; the agent may then opt too. -/
def goldExempt (supplierOpted : Bool) : Bool := !supplierOpted

/-- Arts. 347 and 350: agent's service. -/
def goldAgentExempt (supplierOpted agentOpted : Bool) : Bool := !(supplierOpted && agentOpted)

/-- Art. 350: the agent cannot opt alone. -/
theorem agent_follows (b : Bool) : goldAgentExempt false b = true := rfl

/-- Arts. 352 and 353: taxation on a regulated bullion market, after consultation of the VAT
    Committee, never for intra-Community supplies and exports. Between two members the tax is
    suspended. -/
inductive BullionTax where
  | exempt | taxedSuspended | taxed
  deriving DecidableEq, Repr

/-- Arts. 352 and 353. -/
def bullionMarket (optionUsed committeeConsulted oneMember bothMembers intraOrExport : Bool) :
    BullionTax :=
  if !(optionUsed && committeeConsulted) || intraOrExport then .exempt
  else if bothMembers then .taxedSuspended else if oneMember then .taxed else .exempt

/-- Arts. 354 and 355: input tax deductible although the resale is exempt. -/
inductive GoldInput where
  /-- 354(a) investment gold bought from a supplier who opted or on the bullion market. -/
  | taxedInvestmentGold
  /-- 354(b) other gold, later transformed into investment gold. -/
  | goldForTransformation (transformed : Bool)
  /-- 354(c) change of form, weight or purity. -/
  | workingServices
  /-- 355 goods and services linked to production or transformation, for producers only. -/
  | productionCost (byProducer : Bool)
  | generalCost
  deriving DecidableEq, Repr

/-- Arts. 354 and 355. -/
def GoldInput.deductible : GoldInput → Bool
  | .taxedInvestmentGold | .workingServices => true
  | .goldForTransformation t => t
  | .productionCost p => p
  | .generalCost => false

/-- Art. 356: accounts of substantial transactions and customer identification kept at least five
    years; equivalent anti-money-laundering duties may be accepted. -/
def goldRecordsSufficient (years : Nat) (identifiesCustomers amlEquivalentAccepted : Bool) : Bool :=
  (5 ≤ years && identifiesCustomers) || amlEquivalentAccepted

/-- Art. 351: rules on the options are set by the States, which inform the Commission. -/
def optionRulesInForce (rulesAdopted commissionInformed : Bool) : Bool :=
  rulesAdopted && commissionInformed

/-! ## Worked examples -/

example : marginVat 150000 90000 200 = 10000 := by decide
example : marginTaxable 150000 90000 200 = 50000 := by decide
example : globalMargin [1000, 500] [600, 800] = 100 := by decide
example : (⟨100000, 20000, 10000⟩ : Auction).taxable 200 = 25000 := by decide
example : (Gold.coin 917 1967 true 2100 2000).investment false = true := by decide
example : (Gold.bar 995 1000 true).investment true = false := by decide
example : GoldSupplier.industrial.mayOpt true false true = false := by decide
/-- Car bought for EUR 12 000 and sold for EUR 15 000 excluding VAT at 20 %. -/
example : transitionalVat 1500000 200 1200000 200 false = 100000 := by decide

end EuLaw.Tax.VAT.MarginAndGold
