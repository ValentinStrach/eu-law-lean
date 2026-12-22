import EuLawLean.Tax.VAT.Basic

/-!
# VAT Directive 2006/112/EC, Titles I to IV: scope, territory, taxable persons, transactions

Arts. 1 to 30b of Directive 2006/112/EC, consolidated version 02006L0112-20250414 (retrieved from
CELLAR on 22 December 2026). Art. 14a (platforms) is in `PlaceOfSupply`.

Conventions: amounts in whole euros unless stated; technical limits of Art. 2(2) in integers (power
in tenths of a kilowatt, length in tenths of a metre). Open notions ("economic activity",
"distortion of competition") are Boolean inputs; each option left to Member States is a Boolean
or `Option` parameter.
-/

namespace EuLaw.Tax.VAT.Scope

open EuLaw.Time EuLaw.Tax.VAT

/-! ## Title I: subject matter and scope (Arts. 1 to 4) -/

/-- Art. 1(2): VAT payable at one stage: tax on the price less the tax borne by the cost
    components. Amounts in cents, rate per thousand. -/
def stageTax (rate price deductible : Nat) : Int := (rate * price / 1000 : Nat) - (deductible : Int)

/-- Sum of the tax paid along a chain of successive prices, each trader deducting the tax invoiced
    by the previous one. -/
def chainTax (rate : Nat) : Nat → List Nat → Int
  | _, [] => 0
  | prev, p :: rest => stageTax rate p (rate * prev / 1000) + chainTax rate p rest

/-- Art. 1(2): neutrality: whatever the number of transactions, the total tax is the rate applied to
    the last price. -/
theorem chain_neutral (rate prev : Nat) (prices : List Nat) (last : Nat) :
    chainTax rate prev (prices ++ [last]) =
      (rate * last / 1000 : Nat) - ((rate * prev / 1000 : Nat) : Int) := by
  induction prices generalizing prev with
  | nil => simp [chainTax, stageTax]
  | cons p rest ih => simp only [List.cons_append, chainTax, stageTax, ih]; omega

/-- Who makes an acquisition or a supply. -/
inductive Person where
  /-- Taxable person acting as such. -/
  | taxable
  | nonTaxableLegal
  | privatePerson
  deriving DecidableEq, Repr

/-- Art. 2(1): the four taxable transactions. -/
inductive Transaction where
  | supplyOfGoods (forConsideration : Bool) (supplier : Person)
  | supplyOfServices (forConsideration : Bool) (supplier : Person)
  | importation
  deriving DecidableEq, Repr

/-- Art. 2(1)(a), (c), (d): supplies need consideration and a taxable person acting as such;
    importation is taxed whoever imports. -/
def Transaction.subjectToVat : Transaction → Bool
  | .supplyOfGoods c s | .supplyOfServices c s => c && s == .taxable
  | .importation => true

/-- Art. 2(2)(a) and (b): means of transport, with the data that make them "new". -/
inductive Transport where
  /-- Capacity in cm³, power in tenths of a kW, months since first entry into service, km. -/
  | landVehicle (cc power10 months km : Nat)
  /-- Length in tenths of a metre, months, hours sailed, excluded professional use. -/
  | vessel (length10 months hours : Nat) (excludedUse : Bool)
  /-- Take-off weight in kg, months, hours flown, airline on international routes. -/
  | aircraft (weight months hours : Nat) (airline : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(2)(a): above the size limits and outside the professional exceptions. -/
def Transport.isMeans : Transport → Bool
  | .landVehicle cc p _ _ => cc > 48 || p > 72
  | .vessel l _ _ e => l > 75 && !e
  | .aircraft w _ _ a => w > 1550 && !a

/-- Art. 2(2)(b): new by age or by use: either criterion is enough. -/
def Transport.isNew : Transport → Bool
  | .landVehicle _ _ m km => m ≤ 6 || km ≤ 6000
  | .vessel _ m h _ => m ≤ 3 || h ≤ 100
  | .aircraft _ m h _ => m ≤ 3 || h ≤ 40

/-- Art. 2(2): a new means of transport. -/
def Transport.newMeans (t : Transport) : Bool := t.isMeans && t.isNew

/-- Art. 2(3): products subject to excise duty: gas in the natural gas system is left out. -/
inductive Excisable where
  | energyProduct
  | alcohol
  | tobacco
  | gasInNetwork
  | notExcisable
  deriving DecidableEq, Repr

/-- Art. 2(3). -/
def Excisable.isProduct : Excisable → Bool
  | .energyProduct | .alcohol | .tobacco => true
  | _ => false

/-- Classes of goods acquired from another Member State. -/
inductive Acquired where
  | newTransport
  | excise
  | ordinary
  deriving DecidableEq, Repr

/-- Arts. 2(1)(b), 3 and 4: an acquisition of goods from another Member State. -/
structure Acquisition where
  acquirer : Person
  goods : Acquired
  /-- The vendor is a taxable person acting as such, not a small enterprise exempt under Art. 284
      nor covered by Art. 33 or 36. -/
  vendorNormal : Bool
  /-- Art. 3(1)(a): a domestic supply would be exempt under Art. 148 or 151. -/
  domesticSupplyExempt : Bool := false
  /-- Art. 3(1)(b): flat-rate farmer, fully exempt trader or non-taxable legal person. -/
  derogationGroup : Bool := false
  /-- Art. 3(2): acquisitions of the current and previous calendar years, without VAT. -/
  thisYear : Nat := 0
  lastYear : Nat := 0
  /-- Art. 3(2)(a): national threshold. -/
  threshold : Nat := 10000
  /-- Art. 3(3): option for taxation. -/
  opted : Bool := false
  /-- Art. 4: taxed at departure under a margin or auction scheme. -/
  marginTaxedAtOrigin : Bool := false
  deriving Repr

/-- Art. 3(2)(a): a national threshold may not be below EUR 10 000. -/
def thresholdLawful (t : Nat) : Bool := 10000 ≤ t

/-- Art. 3(1)(b) and (2): the acquisition escapes tax below the threshold, unless opted in. -/
def Acquisition.belowThreshold (a : Acquisition) : Bool :=
  a.derogationGroup && a.goods == .ordinary && a.thisYear ≤ a.threshold
    && a.lastYear ≤ a.threshold && !a.opted

/-- Arts. 2(1)(b), 3 and 4: whether the acquisition is subject to VAT. New means of transport are
    taxed even for private persons and whatever the vendor; excise goods for professional buyers. -/
def Acquisition.taxed (a : Acquisition) : Bool :=
  !a.domesticSupplyExempt && !a.marginTaxedAtOrigin &&
  match a.goods with
  | .newTransport => true
  | .excise => a.acquirer != .privatePerson
  | .ordinary => a.acquirer != .privatePerson && a.vendorNormal && !a.belowThreshold

/-- Art. 2(1)(b)(ii): a private person buying a new car abroad is taxed. -/
theorem private_new_car : ({ acquirer := .privatePerson, goods := .newTransport, vendorNormal := false }
    : Acquisition).taxed = true := by decide

/-- Art. 3(3): opting for the general scheme makes an ordinary acquisition taxable. -/
theorem opted_taxed (a : Acquisition) (h1 : a.opted = true) (h2 : a.goods = .ordinary)
    (h3 : a.acquirer ≠ .privatePerson) (h4 : a.vendorNormal = true) (h5 : a.domesticSupplyExempt = false)
    (h6 : a.marginTaxedAtOrigin = false) : a.taxed = true := by
  simp [Acquisition.taxed, Acquisition.belowThreshold, h1, h2, h3, h4, h5, h6]

/-- Art. 3(3): the option covers at least two calendar years. -/
def optionEarliestEnd (firstYear : Nat) : Nat := firstYear + 2

/-- Art. 4: the three margin schemes that keep the acquisition out of VAT, with the kind of vendor
    each requires. -/
inductive MarginOrigin where
  /-- (a) taxable dealer, margin scheme of Arts. 312 to 325. -/
  | dealerMargin
  /-- (b) dealer in second-hand means of transport, transitional arrangements. -/
  | transitionalTransport
  /-- (c) organiser of sales by public auction. -/
  | publicAuction
  deriving DecidableEq, Repr

/-- Art. 4: goods that may benefit: works of art and the like fall under (a) and (c) only. -/
def MarginOrigin.covers (m : MarginOrigin) (secondHandTransport artOrAntique otherSecondHand : Bool) :
    Bool :=
  match m with
  | .transitionalTransport => secondHandTransport
  | _ => secondHandTransport || artOrAntique || otherSecondHand

/-! ## Title II: territorial scope (Arts. 5 to 8) -/

/-- Arts. 6 and 7: territories with a special status. -/
inductive Territory where
  | mountAthos | canaryIslands | frenchOverseas | alandIslands | channelIslands
  | campione | lakeLuganoWaters
  | heligoland | busingen | ceuta | melilla | livigno
  | monaco | isleOfMan | akrotiriDhekelia
  /-- Any other part of a Member State. -/
  | mainland
  /-- Art. 5(4): a State or territory to which the Treaty does not apply. -/
  | outsideTreaty
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): customs status of the excluded territories. -/
inductive Exclusion where
  | insideCustomsTerritory
  | outsideCustomsTerritory
  deriving DecidableEq, Repr

/-- Art. 6: third territories. Since 2020 Campione d'Italia and the Italian waters of Lake Lugano
    are in the first list and Livigno stays in the second. -/
def Territory.exclusion : Territory → Option Exclusion
  | .mountAthos | .canaryIslands | .frenchOverseas | .alandIslands | .channelIslands | .campione
  | .lakeLuganoWaters => some .insideCustomsTerritory
  | .heligoland | .busingen | .ceuta | .melilla | .livigno => some .outsideCustomsTerritory
  | _ => none

/-- Art. 5: how a territory is classified. -/
inductive TerritoryClass where
  | community
  | thirdTerritory
  | thirdCountry
  deriving DecidableEq, Repr

/-- Arts. 5 to 7: classification; Monaco, the Isle of Man and the Sovereign Base Areas are not
    third countries. -/
def Territory.classify (t : Territory) : TerritoryClass :=
  match t with
  | .outsideTreaty => .thirdCountry
  | t => if t.exclusion.isSome then .thirdTerritory else .community

/-- Art. 7(2): the State with which transactions are treated as linked. The United Kingdom has left
    the Union, but the text still names it. -/
def Territory.treatedAs : Territory → Option String
  | .monaco => some "FR"
  | .isleOfMan => some "UK"
  | .akrotiriDhekelia => some "CY"
  | _ => none

/-- Arts. 5 and 6: the Canary Islands are a third territory, though in the customs territory. -/
theorem canaries : Territory.canaryIslands.classify = .thirdTerritory ∧
    Territory.canaryIslands.exclusion = some .insideCustomsTerritory := by decide

/-- Art. 7(1): Monaco is not a third country. -/
theorem monaco_community : Territory.monaco.classify = .community := rfl

/-- Art. 8: proposals are due when the Commission finds Arts. 6 and 7 no longer justified. -/
def commissionProposalDue (stillJustified : Bool) : Bool := !stillJustified

/-! ## Title III: taxable persons (Arts. 9 to 13) -/

/-- Arts. 9 to 12: a person carrying out an activity. -/
structure Operator where
  economicActivity : Bool
  /-- Art. 10: bound by a contract of employment or similar ties. -/
  employed : Bool := false
  /-- Art. 9(2): occasional supply of a new means of transport to another Member State. -/
  occasionalNewTransport : Bool := false
  /-- Art. 12(1): occasional supply of a new building or building land. -/
  occasionalBuilding : Bool := false
  deriving Repr

/-- Arts. 9, 10 and 12: taxable person; Art. 12 is an option for the Member State. -/
def Operator.isTaxable (o : Operator) (option12 : Bool) : Bool :=
  (o.economicActivity && !o.employed) || o.occasionalNewTransport
    || (option12 && o.occasionalBuilding)

/-- Art. 10: an employee is not a taxable person for the employment. -/
theorem employee_not_taxable (o : Operator) (h : o.employed = true)
    (h1 : o.occasionalNewTransport = false) (h2 : o.occasionalBuilding = false) (b : Bool) :
    o.isTaxable b = false := by simp [Operator.isTaxable, h, h1, h2]

/-- Art. 11: a VAT group: persons of one Member State, legally independent, with the three links. -/
structure Group where
  members : List MemberState
  financialLinks : Bool
  economicLinks : Bool
  organisationalLinks : Bool
  deriving Repr

/-- Art. 11: a group may be recognised by `state` after consultation of the VAT Committee. -/
def Group.eligible (g : Group) (state : MemberState) (committeeConsulted : Bool) : Bool :=
  g.members.all (· == state) && g.financialLinks && g.economicLinks && g.organisationalLinks
    && committeeConsulted

/-- Art. 11: a group cannot include a company established in another Member State. -/
theorem group_single_state (g : Group) (s m : MemberState) (c : Bool) (hm : m ∈ g.members)
    (h : m ≠ s) : g.eligible s c = false := by
  have : g.members.all (· == s) = false := by
    rw [List.all_eq_false]; exact ⟨m, hm, by simp [h]⟩
  simp [Group.eligible, this]

/-- Art. 12(2): alternative criteria for a "new" building: periods in years within the maxima of five
    (completion to first supply) and two (first occupation to later supply). -/
def buildingCriteriaLawful (completionYears occupationYears : Nat) : Bool :=
  completionYears ≤ 5 && occupationYears ≤ 2

/-- Art. 13(1): a body governed by public law and one of its activities. -/
structure PublicActivity where
  asPublicAuthority : Bool
  /-- Non-taxation would lead to significant distortions of competition. -/
  distortion : Bool
  /-- Listed in Annex I (telecommunications, water, gas, transport, ports, fairs, ...). -/
  annexI : Bool
  negligible : Bool
  deriving Repr

/-- Art. 13(1): taxable when acting outside public authority, on distortion, or for an Annex I
    activity that is not negligible. -/
def PublicActivity.taxable (p : PublicActivity) : Bool :=
  !p.asPublicAuthority || p.distortion || (p.annexI && !p.negligible)

/-- Art. 13(1): charging a fee is irrelevant for an activity of public authority. -/
theorem authority_not_taxable : (⟨true, false, false, false⟩ : PublicActivity).taxable = false := rfl

/-- Art. 13(2): exempt activities a Member State may treat as public-authority activities: those of
    Arts. 132, 135, 136, 371, 374 to 377, 378(2), 379(2) and 380 to 390b. -/
def assimilable (article : Nat) : Bool :=
  [132, 135, 136, 371].contains article || (374 ≤ article && article ≤ 390)

/-! ## Title IV, Chapter 1: supply of goods (Arts. 14 to 19) -/

/-- Arts. 14(1), (2), (3), 15, 16, 17 and 18: events that may be a supply of goods. -/
inductive GoodsEvent where
  /-- Art. 14(1): transfer of the right to dispose of the goods as owner. -/
  | transferOfRight
  /-- Art. 14(2)(a): compulsory transfer against compensation. -/
  | compulsoryTransfer (compensation : Bool)
  /-- Art. 14(2)(b): hire or deferred sale with ownership passing at the last instalment. -/
  | hirePurchase (ownershipPasses : Bool)
  /-- Art. 14(2)(c): contract with a commission on purchase or sale. -/
  | commissionContract
  /-- Art. 14(3): works of construction, option. -/
  | constructionWork
  /-- Art. 16: private use, gift or non-business use of business goods. -/
  | selfSupply (deducted sampleOrSmallGift : Bool)
  /-- Art. 18(a) to (c): use in the business, exempt use, or retention on ceasing, option. -/
  | assimilated (point : Fin 3) (condition : Bool)
  deriving DecidableEq, Repr

/-- The options of Arts. 14(3) and 18 taken by the Member State. -/
structure SupplyOptions where
  construction : Bool := false
  /-- Art. 18(a), (b), (c). -/
  art18 : Fin 3 → Bool := fun _ => false

/-- Arts. 14, 16 and 18: whether the event is a supply of goods. For Art. 18(a) the condition is
    that the VAT would not have been wholly deductible; for (b) and (c) that it was deducted. -/
def GoodsEvent.isSupply (o : SupplyOptions) : GoodsEvent → Bool
  | .transferOfRight | .commissionContract => true
  | .compulsoryTransfer c => c
  | .hirePurchase p => p
  | .constructionWork => o.construction
  | .selfSupply d s => d && !s
  | .assimilated p c => o.art18 p && c

/-- Art. 16: a sample is never a taxable self-supply. -/
theorem sample_not_supply (o : SupplyOptions) (d : Bool) :
    (GoodsEvent.selfSupply d true).isSupply o = false := by cases d <;> rfl

/-- Art. 14(4): the two kinds of distance sales, by origin of the goods. -/
inductive DistanceSale where
  | intraCommunity
  | imported
  deriving DecidableEq, Repr

/-- Art. 14(4): dispatched by or for the supplier (even indirectly) to a customer whose acquisitions
    are not taxed, other than new means of transport and goods installed by the supplier. -/
def distanceSale (fromThirdCountry originIsDestination bySupplier customerAcquisitionsUntaxed
    newTransport installed : Bool) : Option DistanceSale :=
  if !bySupplier || !customerAcquisitionsUntaxed || newTransport || installed then none
  else if fromThirdCountry then some .imported
  else if originIsDestination then none else some .intraCommunity

/-- Art. 15: tangible property: energy always; interests in immovable property by option. -/
inductive Property where
  | corporeal
  | energy
  /-- Art. 15(2)(a) to (c). -/
  | immovableInterest
  | intangible
  deriving DecidableEq, Repr

/-- Art. 15. -/
def Property.isTangible (option15 : Bool) : Property → Bool
  | .corporeal | .energy => true
  | .immovableInterest => option15
  | .intangible => false

/-- Art. 17(2): purposes for which moving one's own goods is not a transfer. -/
inductive MovePurpose where
  /-- (a) supply under Art. 33. -/
  | distanceSale
  /-- (b) installation, Art. 36. -/
  | installation
  /-- (c) supply on board, Art. 37. -/
  | onBoard
  /-- (d) gas, electricity, heat or cooling through networks, Arts. 38 and 39. -/
  | networks
  /-- (e) exempt supply, Arts. 138, 146, 147, 148, 151 or 152. -/
  | exemptSupply
  /-- (f) valuation or work, the goods coming back. -/
  | workAndReturn (returned : Bool)
  /-- (g) temporary use to supply services, by a person established where the transport began. -/
  | temporaryService (establishedAtOrigin : Bool)
  /-- (h) temporary use of at most 24 months that would qualify for temporary importation. -/
  | temporaryUse (months : Nat) (importReliefAvailable : Bool)
  /-- Any other business purpose. -/
  | ownStock
  deriving DecidableEq, Repr

/-- Art. 17: a transfer to another Member State is treated as a supply unless a purpose of
    paragraph 2 applies and its conditions remain met. -/
def transferIsSupply : MovePurpose → Bool
  | .ownStock => true
  | .workAndReturn r => !r
  | .temporaryService e => !e
  | .temporaryUse m i => !(m ≤ 24 && i)
  | _ => false

/-- Art. 17(3): the transfer takes place when the condition ceases to be met. -/
def transferDate (p : MovePurpose) (dispatch : Date) (conditionCeased : Option Date) :
    Option Date := conditionCeased <|> (if transferIsSupply p then some dispatch else none)

/-- Art. 17a(2): conditions of call-off stock. -/
structure CallOff where
  agreement : Bool
  /-- Art. 17a(2)(b): the supplier is established in the Member State of arrival. -/
  supplierEstablishedThere : Bool
  customerIdentifiedAndKnown : Bool
  /-- Art. 17a(2)(d): register of Art. 243(3) and recapitulative statement. -/
  recorded : Bool
  arrival : Date
  deriving Repr

/-- Art. 17a(2). -/
def CallOff.valid (c : CallOff) : Bool :=
  c.agreement && !c.supplierEstablishedThere && c.customerIdentifiedAndKnown && c.recorded

/-- What happened to the stock. -/
inductive StockEvent where
  /-- Art. 17a(3): taken by the intended (or substituted, Art. 17a(6)) customer. -/
  | suppliedToCustomer (day : Date)
  /-- Art. 17a(5): returned and recorded. -/
  | returned (day : Date) (recorded : Bool)
  /-- Art. 17a(7): sold to someone else, moved elsewhere, lost, or condition lapsed. -/
  | conditionLost (day : Date)
  | stillThere
  deriving Repr

/-- Tax consequence of call-off stock. -/
inductive StockOutcome where
  /-- Art. 17a(3): exempt intra-Community supply and acquisition by the customer that day. -/
  | intraCommunitySupply (day : Date)
  /-- A transfer under Art. 17, deemed to occur that day. -/
  | transfer (day : Date)
  | nothing
  deriving DecidableEq, Repr

/-- Art. 17a(4): last day of the 12 months. -/
def CallOff.limit (c : CallOff) : Date := c.arrival.addMonths 12

/-- Art. 17a: the outcome, `today` being used for stock still in place. -/
def CallOff.outcome (c : CallOff) (e : StockEvent) (today : Date) : StockOutcome :=
  let late := .transfer (c.limit.addDays 1)
  if !c.valid then .transfer c.arrival else
  match e with
  | .suppliedToCustomer d => if d ≤ c.limit then .intraCommunitySupply d else late
  | .returned d r => if d ≤ c.limit then (if r then .nothing else .transfer d) else late
  | .conditionLost d => if d ≤ c.limit then .transfer d else late
  | .stillThere => if today ≤ c.limit then .nothing else late

/-- Art. 19 (and Art. 29 for services): transfer of a totality of assets: no supply if the Member
    State uses the option; the recipient succeeds the transferor. -/
def goingConcernIsSupply (optionUsed totalityOrPart : Bool) : Bool := !(optionUsed && totalityOrPart)

/-! ## Title IV, Chapter 2: intra-Community acquisitions (Arts. 20 to 23) -/

/-- Art. 20, first paragraph: goods moved to the acquirer in another Member State. -/
def isAcquisition (rightAcquired movable : Bool) (origin arrival : MemberState) : Bool :=
  rightAcquired && movable && origin != arrival

/-- Art. 20, second paragraph: goods imported by a non-taxable legal person in one Member State and
    ending in another are treated as dispatched from the State of importation, which refunds the
    import VAT once the acquisition was taxed at arrival. -/
def importRefund (importState arrival : MemberState) (taxedAtArrival : Bool) (importVat : Nat) :
    Nat := if importState != arrival && taxedAtArrival then importVat else 0

/-- Art. 21: a business bringing its own goods from another Member State makes an acquisition. -/
def ownGoodsAcquisition (businessPurpose fromOtherState : Bool) : Bool :=
  businessPurpose && fromOtherState

/-- Art. 22: armed forces, in a common defence effort of the Union or in NATO. -/
inductive Forces where
  | unionDefenceEffort
  | nato
  deriving DecidableEq, Repr

/-- Art. 22: goods not bought under the general tax rules are an acquisition when their importation
    would not be exempt under Art. 143(1)(ga) or (h). -/
def forcesAcquisition (_f : Forces) (boughtUnderGeneralRules importExempt : Bool) : Bool :=
  !boughtUnderGeneralRules && !importExempt

/-- Art. 22: the import exemption that is tested. -/
def Forces.importExemption : Forces → String
  | .unionDefenceEffort => "143(1)(ga)"
  | .nato => "143(1)(h)"

/-- Art. 23: what would be a supply of goods at home is an acquisition when it comes from another
    Member State: the same test decides both. -/
def mirrorsSupply (o : SupplyOptions) (e : GoodsEvent) : Bool := e.isSupply o

/-! ## Title IV, Chapter 3: supply of services (Arts. 24 to 29) -/

/-- Art. 24(1): every transaction that is not a supply of goods is a supply of services. -/
def isService (isSupplyOfGoods : Bool) : Bool := !isSupplyOfGoods

/-- Art. 24(2): telecommunications: transmission of signals, capacity, internet access. -/
def isTelecommunication (transmission capacityRights internetAccess : Bool) : Bool :=
  transmission || capacityRights || internetAccess

/-- Art. 25: examples of services. -/
inductive ServiceExample where
  | assignmentOfIntangible
  | obligationToRefrain
  | byPublicOrder
  deriving DecidableEq, Repr

/-- Art. 26(1): services deemed for consideration: (a) private use of business goods, if the tax was
    deducted; (b) free services for non-business purposes, whether or not tax was deducted. -/
inductive DeemedService where
  | privateUseOfGoods (deducted : Bool)
  | freeService (nonBusiness : Bool)
  /-- Art. 27: internal service whose VAT would not be wholly deductible, option after
      consultation of the VAT Committee. -/
  | internalService (notWhollyDeductible : Bool)
  deriving DecidableEq, Repr

/-- Arts. 26 and 27: `derogation26` is the option of Art. 26(2), lawful only without distortion. -/
def DeemedService.taxed (derogation26 distortion option27 : Bool) : DeemedService → Bool
  | .privateUseOfGoods d => d && !(derogation26 && !distortion)
  | .freeService n => n && !(derogation26 && !distortion)
  | .internalService n => option27 && n

/-- Art. 26(2): the derogation falls away when it distorts competition. -/
theorem derogation_no_distortion (o : Bool) :
    (DeemedService.freeService true).taxed true true o = true := rfl

/-- Art. 28: supplies in a chain through an undisclosed agent (own name, for another): the agent is
    deemed to receive and to supply the service. -/
def undisclosedAgent (principal agent customer : String) : List (String × String) :=
  [(principal, agent), (agent, customer)]

/-- Art. 29: Art. 19 applies to services in the same way. -/
theorem services_going_concern (o t : Bool) :
    goingConcernIsSupply o t = !(o && t) := rfl

/-! ## Title IV, Chapter 4: importation (Art. 30) -/

/-- Art. 30: entry of goods not in free circulation, or of goods in free circulation from a third
    territory inside the customs territory. -/
def isImportation (inFreeCirculation : Bool) (origin : Territory) : Bool :=
  match origin.classify with
  | .community => false
  | _ => !inFreeCirculation || origin.exclusion == some .insideCustomsTerritory

/-- Art. 30, second paragraph: goods in free circulation coming from the Canary Islands are
    imported for VAT purposes. -/
theorem canaries_importation : isImportation true .canaryIslands = true := rfl

/-! ## Title IV, Chapter 5: vouchers (Arts. 30a and 30b) -/

/-- Art. 30a: an instrument and what is known when it is issued. -/
structure Voucher where
  /-- Must be accepted as consideration, goods or suppliers being indicated. -/
  mustBeAccepted : Bool
  placeKnown : Bool
  vatKnown : Bool
  deriving Repr

/-- Art. 30a: the kinds of voucher. -/
inductive VoucherKind where
  | singlePurpose
  | multiPurpose
  | notAVoucher
  deriving DecidableEq, Repr

/-- Art. 30a(1) to (3): multi-purpose is the residual kind. -/
def Voucher.kind (v : Voucher) : VoucherKind :=
  if !v.mustBeAccepted then .notAVoucher
  else if v.placeKnown && v.vatKnown then .singlePurpose else .multiPurpose

/-- Art. 30b: tax on the two moments: each transfer of the voucher, and its redemption. -/
def voucherTaxed (k : VoucherKind) (redemption : Bool) : Bool :=
  match k with
  | .singlePurpose => !redemption
  | .multiPurpose => redemption
  | .notAVoucher => true

/-- Art. 30b: a voucher supply is taxed at exactly one of the two moments. -/
theorem voucher_taxed_once (k : VoucherKind) (h : k ≠ .notAVoucher) :
    voucherTaxed k true = !voucherTaxed k false := by cases k <;> simp_all [voucherTaxed]

/-- Art. 30b(2), second subparagraph: the distribution service of an intermediary in a multi-purpose
    voucher is taxed, if it can be identified. -/
def distributionTaxed (k : VoucherKind) (identifiable : Bool) : Bool :=
  k == .multiPurpose && identifiable

/-! ## Worked examples -/

example : chainTax 200 0 [10000, 25000, 40000] = 8000 := by decide
example : (Transport.landVehicle 1600 900 14 5900).newMeans = true := by decide
example : (Transport.landVehicle 1600 900 7 6001).newMeans = false := by decide
example : (Transport.vessel 75 1 10 false).newMeans = false := by decide
example : ({ acquirer := .nonTaxableLegal, goods := .ordinary, vendorNormal := true,
             derogationGroup := true, thisYear := 9000, lastYear := 4000 } : Acquisition).taxed
    = false := by decide
example : ({ acquirer := .nonTaxableLegal, goods := .ordinary, vendorNormal := true,
             derogationGroup := true, thisYear := 9000, lastYear := 10001 } : Acquisition).taxed
    = true := by decide
example : distanceSale true true true true false false = some .imported := rfl
example : distanceSale false true true true false false = none := rfl
example : transferIsSupply (.temporaryUse 25 true) = true := by decide

/-- Stock arriving on 10 March 2026 in a valid arrangement. -/
def stock : CallOff := ⟨true, false, true, true, ⟨2026, 3, 10⟩⟩

example : stock.outcome (.suppliedToCustomer ⟨2026, 9, 1⟩) ⟨2026, 9, 1⟩
    = .intraCommunitySupply ⟨2026, 9, 1⟩ := by decide
example : stock.outcome .stillThere ⟨2027, 4, 1⟩ = .transfer ⟨2027, 3, 11⟩ := by decide +kernel
example : (⟨true, true, false⟩ : Voucher).kind = .multiPurpose := rfl

end EuLaw.Tax.VAT.Scope
