import EuLawLean.Tax.VAT.PlaceOfSupply
import EuLawLean.Tax.VAT.Scope

/-!
# VAT Directive 2006/112/EC, Titles V and VI: place, chargeable event

Arts. 31 to 71 of Directive 2006/112/EC (consolidated version 02006L0112-20250414), other than the
rules already in `PlaceOfSupply`: Arts. 44, 45, 58 and 59c, and the thresholds of distance sales.

A place is a value of `Place`: a Member State or somewhere outside the Community. Open facts (where
the goods are, where an event takes place) are inputs, the functions choose the one that counts.
-/

namespace EuLaw.Tax.VAT.PlaceRules

open EuLaw.Time EuLaw.Tax.VAT

/-- Where something is located. -/
inductive Place where
  | inState (m : MemberState)
  | outside
  deriving DecidableEq, Repr

/-- Whether the place lies in the Community. -/
def Place.inCommunity : Place → Bool
  | .inState _ => true
  | .outside => false

/-! ## Supply of goods (Arts. 31 to 39) -/

/-- Arts. 31 to 36b: how the goods reach the customer. -/
inductive Delivery where
  /-- Art. 31: no transport; place at the time of supply. -/
  | noTransport (location : Place)
  /-- Art. 32: transport from `start`; for an import, `importState` is the State of importation. -/
  | transported (start : Place) (importState : MemberState)
  /-- Art. 36: installed or assembled by the supplier at `site`. -/
  | installed (site : Place)
  /-- Art. 33(a): intra-Community distance sale, above the threshold of Art. 59c. -/
  | distanceIntra (finish : MemberState)
  /-- Art. 33(b) and (c): imported distance sale. -/
  | distanceImported (importState finish : MemberState) (importScheme : Bool)
  deriving DecidableEq, Repr

/-- Arts. 31, 32, 33 and 36: place of the supply. For an imported distance sale ending in the State
    of importation, Art. 33(c) needs the import scheme; otherwise Art. 32 applies: the place is then
    where transport began, outside the Community, unless the supplier is the importer. -/
def Delivery.place (d : Delivery) (supplierIsImporter : Bool) : Place :=
  match d with
  | .noTransport l => l
  | .transported (.inState m) _ => .inState m
  | .transported .outside i => if supplierIsImporter then .inState i else .outside
  | .installed s => s
  | .distanceIntra f => .inState f
  | .distanceImported i f scheme =>
      if i ≠ f then .inState f
      else if scheme then .inState f
      else if supplierIsImporter then .inState i else .outside

/-- Art. 32, second paragraph: the importer's supply is made where the goods are imported. -/
theorem importer_supply (i : MemberState) :
    (Delivery.transported .outside i).place true = .inState i := rfl

/-- Art. 35: distance sale rules do not apply to goods sold under the special arrangements for
    second-hand goods, works of art and used means of transport: Art. 32 governs. -/
def distanceRuleApplies (secondHandArrangement : Bool) : Bool := !secondHandArrangement

/-- Art. 36a: which supply of a chain A to B to C carries the transport, B arranging it. -/
inductive ChainLink where
  | supplyToIntermediary
  | supplyByIntermediary
  deriving DecidableEq, Repr

/-- Arts. 36a and 36b: ascription: to the supply made to the intermediary, unless it gave its
    supplier the VAT number of the State of departure; for a platform deemed supplier (Art. 14a), to
    the supply made by the platform. -/
def ascription (deemedSupplier14a gaveDepartureNumber : Bool) : ChainLink :=
  if deemedSupplier14a || gaveDepartureNumber then .supplyByIntermediary else .supplyToIntermediary

/-- Art. 36a: exactly one supply of the chain can be an exempt intra-Community supply. -/
def exemptLinks (d g : Bool) : List ChainLink :=
  [ChainLink.supplyToIntermediary, .supplyByIntermediary].filter (· == ascription d g)

/-- Art. 36a(1) and (2): one link and only one. -/
theorem one_exempt_link (d g : Bool) : (exemptLinks d g).length = 1 := by
  cases d <;> cases g <;> rfl

/-- Arts. 37(2) and 57(2): stops of a scheduled passenger journey, in order; `embark`/`disembark`
    tell whether passengers may board or leave. -/
structure Stop where
  place : Place
  embark : Bool := true
  disembark : Bool := true
  deriving Repr

/-- Arts. 37(2) and 57(2): the section within the Community containing the given stop index starts at
    the first embarkation point after the last stop outside. -/
def departurePoint (stopsSoFar : List Stop) : Option Place :=
  ((stopsSoFar.reverse.takeWhile (·.place.inCommunity)).reverse.find? (·.embark)).map (·.place)

/-- Art. 37(1): place of a sale on board, the stops made before the sale being given. `none` means
    that the sale is outside the Community section. -/
def onBoardGoods (stopsSoFar : List Stop) : Option Place := departurePoint stopsSoFar

/-- Art. 57(1): restaurant services on board follow the same point of departure. -/
def onBoardRestaurant (stopsSoFar : List Stop) : Option Place := departurePoint stopsSoFar

/-- Art. 37(3): goods for consumption on board may be exempted with deduction meanwhile. -/
def onBoardExemptionAllowed (forConsumptionOnBoard : Bool) : Bool := forConsumptionOnBoard

/-- Arts. 38 and 39: the customer of gas, electricity, heat or cooling through networks. -/
structure NetworkCustomer where
  /-- Art. 38(2): mainly resells, own consumption negligible. -/
  dealer : Bool
  /-- Seat, or fixed establishment supplied, or else residence. -/
  establishment : Place
  consumption : Place
  /-- Quantities supplied and actually consumed. -/
  supplied : Nat
  consumed : Nat
  deriving Repr

/-- Arts. 38 and 39: quantity taxed at each place: a dealer at the establishment, another customer
    where it consumes, the unconsumed part at the establishment. -/
def NetworkCustomer.split (c : NetworkCustomer) : List (Place × Nat) :=
  if c.dealer then [(c.establishment, c.supplied)]
  else [(c.consumption, min c.consumed c.supplied), (c.establishment, c.supplied - c.consumed)]

/-- Art. 39: the whole supply is located, nothing more and nothing less. -/
theorem split_total (c : NetworkCustomer) : ((c.split).map (·.2)).sum = c.supplied := by
  unfold NetworkCustomer.split; split <;> simp <;> omega

/-! ## Intra-Community acquisitions (Arts. 40 to 42) -/

/-- Arts. 40 to 42: an acquisition, the State of arrival and the State of the VAT number used. -/
structure AcquisitionPlace where
  arrival : MemberState
  numberIssuedBy : MemberState
  taxedAtArrival : Bool
  /-- Art. 42(a): triangulation: resale at arrival with the customer liable under Art. 197. -/
  triangulation : Bool := false
  /-- Art. 42(b): recapitulative statement of Art. 265 submitted. -/
  statementFiled : Bool := false
  deriving Repr

/-- Art. 40: the acquisition takes place where the transport ends. -/
def AcquisitionPlace.basic (a : AcquisitionPlace) : MemberState := a.arrival

/-- Arts. 41 and 42: whether the State of the VAT number also taxes. -/
def AcquisitionPlace.numberStateTaxes (a : AcquisitionPlace) : Bool :=
  a.numberIssuedBy != a.arrival && !a.taxedAtArrival && !(a.triangulation && a.statementFiled)

/-- Art. 41, second paragraph: when the arrival State taxes later, the amount taxed in the State of
    the number is reduced accordingly. -/
def reducedAmount (taxedInNumberState laterTaxedAtArrival : Nat) : Nat :=
  taxedInNumberState - laterTaxedAtArrival

/-- Art. 41: using the number of the State of arrival never leads to double taxation. -/
theorem same_state_single_tax (a : AcquisitionPlace) (h : a.numberIssuedBy = a.arrival) :
    a.numberStateTaxes = false := by simp [AcquisitionPlace.numberStateTaxes, h]

/-- Art. 42: triangulation with the statement filed is safe. -/
theorem triangulation_safe (a : AcquisitionPlace) (h1 : a.triangulation = true)
    (h2 : a.statementFiled = true) : a.numberStateTaxes = false := by
  simp [AcquisitionPlace.numberStateTaxes, h1, h2]

/-! ## Supply of services (Arts. 43, 46 to 57, 59, 59a) -/

/-- Art. 43: who counts as a taxable person for the place of services: a partly taxable person for
    all services received, and a non-taxable legal person identified for VAT. -/
def treatedAsTaxable (carriesOutTaxable legalPerson vatIdentified : Bool) : Bool :=
  carriesOutTaxable || (legalPerson && vatIdentified)

/-- The parties and facts used by the special rules. -/
structure ServiceFacts where
  /-- Customer treated as a taxable person (Art. 43). -/
  taxableCustomer : Bool
  supplierPlace : Place
  customerPlace : Place
  /-- Place where the property lies, the event occurs, the service is carried out, the vehicle is
      handed over or the transport departs, according to the service. -/
  factualPlace : Place
  deriving Repr

/-- Services with a special rule in Arts. 46 to 57 and 59. -/
inductive Service where
  /-- Art. 46: intermediary; `factualPlace` is the place of the underlying transaction. -/
  | intermediary
  /-- Art. 47: connected with immovable property. -/
  | immovable
  /-- Art. 48: passenger transport. -/
  | passengerTransport
  /-- Arts. 49 to 51: transport of goods, intra-Community or not. -/
  | goodsTransport (intraCommunity : Bool)
  /-- Art. 53: admission to events (taxable customer), Art. 54(1): events for others. -/
  | event (admission virtualAttendance : Bool)
  /-- Art. 54(2): handling, valuation of and work on movable goods. -/
  | workOnGoods
  /-- Art. 55: restaurant and catering on land. -/
  | restaurant
  /-- Art. 56: hire of a means of transport: days, vessel, pleasure boat supplied from the
      supplier's establishment at the place of delivery. -/
  | transportHire (days : Nat) (vessel pleasureBoatFromEstablishment : Bool)
  /-- Art. 59: intangible services listed in points (a) to (h). -/
  | listed59
  /-- Any other service. -/
  | general
  deriving DecidableEq, Repr

/-- Art. 56(3): short-term hire: at most 30 days, 90 for vessels. -/
def shortTerm (days : Nat) (vessel : Bool) : Bool := days ≤ (if vessel then 90 else 30)

/-- Arts. 44 and 45: the general rules, as the fallback. -/
def generalRule (f : ServiceFacts) : Place :=
  if f.taxableCustomer then f.customerPlace else f.supplierPlace

/-- Arts. 46 to 57 and 59: place of supply of a service. -/
def servicePlace (s : Service) (f : ServiceFacts) : Place :=
  match s with
  | .immovable | .passengerTransport | .restaurant => f.factualPlace
  | .intermediary | .goodsTransport _ | .workOnGoods =>
      if f.taxableCustomer then f.customerPlace else f.factualPlace
  | .event admission isVirtual =>
      if f.taxableCustomer then
        if admission && !isVirtual then f.factualPlace else f.customerPlace
      else if isVirtual then f.customerPlace else f.factualPlace
  | .transportHire d v boat =>
      if shortTerm d v then f.factualPlace
      else if f.taxableCustomer then f.customerPlace
      else if boat then f.factualPlace else f.customerPlace
  | .listed59 =>
      if !f.taxableCustomer && !f.customerPlace.inCommunity then f.customerPlace
      else generalRule f
  | .general => generalRule f

/-- Art. 47: the customer's status is irrelevant for a hotel room. -/
theorem immovable_status_irrelevant (f : ServiceFacts) (b : Bool) :
    servicePlace .immovable { f with taxableCustomer := b } = servicePlace .immovable f := rfl

/-- Arts. 53 and 54: a virtual event is taxed where the customer is, whoever the customer is. -/
theorem virtual_event (f : ServiceFacts) (a : Bool) :
    servicePlace (.event a true) f = f.customerPlace := by
  cases h : f.taxableCustomer <;> cases a <;> simp [servicePlace, h]

/-- Art. 59: advice to a private customer outside the Community is not taxed here. -/
theorem advice_outside (f : ServiceFacts) (h1 : f.taxableCustomer = false)
    (h2 : f.customerPlace = .outside) : servicePlace .listed59 f = .outside := by
  simp [servicePlace, h1, h2, Place.inCommunity]

/-- Arts. 48 and 49: apportionment by distance: the taxable amount in one State. -/
def byDistance (price km totalKm : Nat) : Nat := price * km / totalKm

/-- Art. 51: intra-Community transport of goods. -/
def isIntraCommunityTransport (departure arrival : Place) : Bool :=
  match departure, arrival with
  | .inState a, .inState b => a != b
  | _, _ => false

/-- Art. 51: distances covered to reach the goods do not count: the departure is where the transport
    of the goods begins. -/
def departureOfTransport (_truckStart goodsStart : Place) : Place := goodsStart

/-- Art. 52: the part over waters outside the Community may be left untaxed (private customers). -/
def overWatersTaxed (optionUsed : Bool) (price waterKm totalKm : Nat) : Nat :=
  if optionUsed then price - byDistance price waterKm totalKm else price

/-- Art. 59(a) to (h): the listed services. -/
inductive Listed where
  | intellectualProperty
  | advertising
  | consultancyAndData
  | obligationToRefrain
  /-- Hire of safes excluded. -/
  | bankingInsurance (safeHire : Bool)
  | staff
  /-- Means of transport excluded. -/
  | movableHire (transport : Bool)
  | energyNetworks
  deriving DecidableEq, Repr

/-- Art. 59: which of them are covered. -/
def Listed.covered : Listed → Bool
  | .bankingInsurance s => !s
  | .movableHire t => !t
  | _ => true

/-- Art. 59a: articles whose place of supply a Member State may shift by effective use. -/
def shiftable (article : Nat) (virtualEvent : Bool) : Bool :=
  [44, 45, 56, 58, 59].contains article || (article == 54 && virtualEvent)

/-- Art. 59a: effective use and enjoyment, from the point of view of `state`: (a) a place at home
    moves outside when the use is outside; (b) a place outside moves home when the use is at home. -/
def effectiveUse (state : MemberState) (optionA optionB : Bool) (place use : Place) : Place :=
  if optionA && place == .inState state && !use.inCommunity then .outside
  else if optionB && !place.inCommunity && use == .inState state then .inState state
  else place

/-- Art. 59a: a place in another Member State is never affected. -/
theorem effectiveUse_other (s t : MemberState) (a b : Bool) (u : Place) (h : t ≠ s) :
    effectiveUse s a b (.inState t) u = .inState t := by
  simp [effectiveUse, h, Place.inCommunity]

/-! ## Importation (Arts. 60 and 61) -/

/-- Arts. 60 and 61: the place of importation is the State of entry, or, for goods placed under an
    arrangement (Arts. 156, 276, 277, temporary importation, external transit), the State where they
    leave it. -/
def importationPlace (entry : MemberState) (leavesArrangement : Option MemberState) : MemberState :=
  leavesArrangement.getD entry

/-! ## Title VI: chargeable event and chargeability (Arts. 62 to 71) -/

/-- Art. 62: the chargeable event creates the conditions of the tax; chargeability is the moment
    from which the State may claim it. -/
structure TaxPoint where
  event : Date
  chargeable : Date
  deriving DecidableEq, Repr

/-- Art. 66: the derogations a Member State may apply. -/
inductive Derogation66 where
  | none
  /-- (a) no later than the issue of the invoice. -/
  | onInvoice
  /-- (b) no later than receipt of the payment. -/
  | onPayment
  /-- (c) within a period from the event, when no invoice, or a late one, is issued. -/
  | withinDays (n : Nat)
  deriving DecidableEq, Repr

/-- Arts. 63, 65 and 66: a domestic supply: payment on account makes the tax chargeable on receipt;
    otherwise the day of the supply, subject to the derogation. The derogation does not apply to
    services taxed by the customer (Art. 196) nor to exempt intra-Community supplies. -/
def supplyChargeable (supplied : Date) (advancePayment invoice payment : Option Date)
    (d : Derogation66) (excludedFrom66 : Bool) : Date :=
  match advancePayment with
  | some a => if a < supplied then a else supplied
  | none =>
    if excludedFrom66 then supplied else
    match d with
    | .none => supplied
    | .onInvoice => invoice.getD supplied
    | .onPayment => payment.getD supplied
    | .withinDays n => supplied.addDays n

/-- Art. 63: without derogation or advance payment, event and chargeability coincide. -/
theorem same_day (s : Date) (i p : Option Date) (e : Bool) :
    supplyChargeable s none i p .none e = s := by cases e <;> rfl

/-- Art. 64: how a continuous supply is split into completed supplies. -/
inductive ContinuousRule where
  /-- (1) successive statements or payments: end of each period. -/
  | statementPeriod
  /-- (2), first subparagraph: exempt intra-Community supplies over more than a month: monthly. -/
  | monthly
  /-- (2), second subparagraph: reverse-charge services over more than a year without statements or
      payments: yearly. -/
  | yearly
  /-- Not split. -/
  | atEnd
  deriving DecidableEq, Repr

/-- Art. 64: the rule that applies; hire purchase (Art. 14(2)(b)) is outside paragraph 1. -/
def continuousRule (intraCommunityExempt overOneMonth reverseCharge overOneYear statements
    hirePurchase : Bool) : ContinuousRule :=
  if intraCommunityExempt && overOneMonth then .monthly
  else if statements && !hirePurchase then .statementPeriod
  else if reverseCharge && overOneYear && !statements then .yearly
  else .atEnd

/-- Arts. 66 and 222: a specified time for late invoices cannot exceed the invoicing time limit, where
    one is imposed. -/
def lateInvoicePeriodLawful (days : Nat) (invoiceLimit : Option Nat) : Bool :=
  match invoiceLimit with
  | some l => days ≤ l
  | none => true

/-- Art. 66a: supplies by and to a platform deemed supplier: event and chargeability when the payment
    has been accepted. -/
def platformTaxPoint (paymentAccepted : Date) : TaxPoint := ⟨paymentAccepted, paymentAccepted⟩

/-- Art. 222, first paragraph: the 15th day of the month following the chargeable event. -/
def invoiceDeadline (event : Date) : Date :=
  let next := (Date.mk event.year event.month 1).addMonths 1
  ⟨next.year, next.month, 15⟩

/-- Arts. 67 to 69: exempt intra-Community supplies and transfers, and intra-Community acquisitions,
    whose event is that of similar domestic supplies: chargeable on issue of the invoice, or when the
    time limit of Art. 222 expires without one. -/
def intraCommunityTaxPoint (event : Date) (invoice : Option Date) : TaxPoint :=
  let limit := invoiceDeadline event
  match invoice with
  | some i => ⟨event, if i ≤ limit then i else limit⟩
  | none => ⟨event, limit⟩

/-- Arts. 67 and 69: chargeability never comes after the invoicing time limit. -/
theorem intra_no_later (e : Date) (i : Option Date) :
    (intraCommunityTaxPoint e i).chargeable = invoiceDeadline e ∨
      ∃ d, i = some d ∧ d ≤ invoiceDeadline e ∧ (intraCommunityTaxPoint e i).chargeable = d := by
  cases i with
  | none => exact Or.inl rfl
  | some d =>
    by_cases h : d ≤ invoiceDeadline e
    · exact Or.inr ⟨d, rfl, h, by simp [intraCommunityTaxPoint, h]⟩
    · exact Or.inl (by simp [intraCommunityTaxPoint, h])

/-- Arts. 70 and 71: importation: on import, or when the goods leave the arrangement; when customs
    duties, levies or similar charges are due, or would be if any applied (Art. 71(2)), when those
    duties become chargeable. -/
def importTaxPoint (imported : Date) (leavesArrangement dutiesChargeable : Option Date) : TaxPoint :=
  let d := dutiesChargeable.getD (leavesArrangement.getD imported)
  ⟨d, d⟩

/-- Art. 70: the ordinary case. -/
theorem import_ordinary (d : Date) : importTaxPoint d none none = ⟨d, d⟩ := rfl

/-! ## Worked examples -/

example : (Delivery.distanceIntra .DE).place false = .inState .DE := rfl
example : departurePoint [⟨.inState .FR, true, true⟩, ⟨.outside, true, true⟩,
    ⟨.inState .IT, false, true⟩, ⟨.inState .EL, true, true⟩] = some (.inState .EL) := by decide
example : servicePlace (.transportHire 30 false false)
    ⟨true, .inState .FR, .inState .DE, .inState .ES⟩ = .inState .ES := by decide
example : servicePlace (.transportHire 31 false false)
    ⟨true, .inState .FR, .inState .DE, .inState .ES⟩ = .inState .DE := by decide
example : invoiceDeadline ⟨2026, 12, 3⟩ = ⟨2027, 1, 15⟩ := by decide +kernel
example : (intraCommunityTaxPoint ⟨2026, 3, 10⟩ (some ⟨2026, 5, 2⟩)).chargeable = ⟨2026, 4, 15⟩ := by
  decide +kernel

end EuLaw.Tax.VAT.PlaceRules
