import EuLawLean.Tax.VATAdmin

/-!
# VAT Implementing Regulation (EU) No 282/2011: service rules, exemptions, records and schemes

Source: Council Implementing Regulation (EU) No 282/2011 of 15 March 2011 (CELEX 32011R0282),
consolidated version 02011R0282-20250414 (as amended up to Implementing Regulation (EU) 2025/518).

This file completes `EuLawLean/Tax/VATAdmin.lean`, which has the place of establishment
(Arts. 10, 11, 53), the status and location of the customer (Arts. 18, 19, 21, 24 to 24b, 24f),
electronic services and platforms (Arts. 5b, 7, 9a), the proof of transport (Art. 45a) and the
core of the special schemes (Arts. 57c, 57d, 57g, 58a, 58b, 60, 61).

Conventions: a definition returning `Bool` tests the conditions of the article; articles of
"the Directive" are those of Directive 2006/112/EC. Amounts are in cents.

Outside the model: the full list of examples of Annex I and the form of the exemption certificate
in Annex II (its use is modelled, not its boxes). Annex III is modelled (Art. 56).
-/

namespace EuLaw.Tax.VATImplementing

open EuLaw.Time
open EuLaw.Tax.VATAdmin (Scheme ExclusionReason)

/-! ## Subject matter and scope (Arts. 1 to 4) -/

/-- Art. 1: the Titles of the Directive that the Regulation implements (I to V and VII to XII;
    the text still omits Title VI although Art. 41a implements it). -/
def implementedTitles : List Nat := [1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12]

/-- Art. 1: Title VI (chargeable event) is not named. -/
example : implementedTitles.contains 6 = false := by decide

/-- Art. 2: movements of a new means of transport by a non-taxable person. -/
inductive NewVehicleMove where
  /-- Point (a): transfer on a change of residence; `couldBeExempt` when the exemption of
      Art. 138(2)(a) of the Directive could have applied at the time of supply. -/
  | changeOfResidence (couldBeExempt : Bool)
  /-- Point (b): return to the Member State of the initial supply; `suppliedExempt` when it had
      been supplied under Art. 138(2)(a). -/
  | returnToOrigin (suppliedExempt : Bool)
  | otherMove
  deriving DecidableEq, Repr

/-- Art. 2: the movement does not result in an intra-Community acquisition under Art. 2(1)(b) of
    the Directive. -/
def NewVehicleMove.noAcquisition : NewVehicleMove → Bool
  | .changeOfResidence couldBeExempt => !couldBeExempt
  | .returnToOrigin suppliedExempt => suppliedExempt
  | .otherMove => false

/-- Art. 3: the services not subject to VAT when the customer is shown to be outside the
    Community. -/
inductive OutsideService where
  /-- Point (a): long-term hiring of means of transport, Art. 56(2) first subparagraph. -/
  | longTermHire
  /-- Point (b): Art. 58 of the Directive (telecommunications, broadcasting, electronic). -/
  | art58
  /-- Point (c): Art. 59 of the Directive. -/
  | art59
  deriving DecidableEq, Repr

/-- Arts. 3 and 65: date from which each point applies. -/
def OutsideService.appliesFrom : OutsideService → Date
  | .longTermHire => ⟨2013, 1, 1⟩
  | .art58 => ⟨2015, 1, 1⟩
  | .art59 => ⟨2011, 7, 1⟩

/-- Art. 3: the supply is not subject to VAT if the supplier demonstrates that the place of supply
    is outside the Community, without prejudice to the use-and-enjoyment rule of Art. 59a(b) of
    the Directive. -/
def notSubjectToVat (s : OutsideService) (on : Date) (shownOutside usedInMemberState59a : Bool) :
    Bool :=
  decide (s.appliesFrom ≤ on) && shownOutside && !usedInMemberState59a

/-- Art. 3: without the proof there is VAT. -/
theorem notSubjectToVat_needs_proof (s : OutsideService) (d : Date) (u : Bool) :
    notSubjectToVat s d false u = false := by simp [notSubjectToVat]

/-- Art. 4: a person entitled to non-taxation of its intra-Community acquisitions (Art. 3 of the
    Directive) that has a VAT number only for services, Art. 214(1)(d) or (e), stays entitled,
    unless it communicates that number to a supplier of goods: that is the option of Art. 3(3). -/
def acquisitionsNotTaxed (entitledUnderArt3 numberGivenToGoodsSupplier : Bool) : Bool :=
  entitledUnderArt3 && !numberGivenToGoodsSupplier

/-! ## Taxable persons and transactions (Arts. 5 to 9) -/

/-- Art. 5: a European Economic Interest Grouping supplying goods or services for consideration,
    to its members or to third parties, is a taxable person. -/
def eeigTaxable (suppliesForConsideration _toMembersOnly : Bool) : Bool := suppliesForConsideration

/-- Art. 5: it does not matter that the customers are the grouping's own members. -/
theorem eeigTaxable_members (c a b : Bool) : eeigTaxable c a = eeigTaxable c b := rfl

/-- Art. 5a: how the supplier takes part in the dispatch of goods sold at a distance. -/
structure DispatchRole where
  /-- The supplier dispatches the goods itself. -/
  dispatches : Bool := false
  /-- Point (a): subcontracted by the supplier to a third party who delivers. -/
  subcontracts : Bool := false
  /-- Point (b): the supplier bears total or partial responsibility for the delivery. -/
  bearsResponsibility : Bool := false
  /-- Point (c): invoices and collects the transport fees and remits them to a third party. -/
  collectsFees : Bool := false
  /-- Point (d): promotes the delivery services of a third party, puts the parties in contact or
      gives the third party the information needed for the delivery. -/
  promotesOrConnects : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5a: goods are dispatched or transported "by or on behalf of the supplier", also when it
    intervenes only indirectly. -/
def DispatchRole.onBehalfOfSupplier (r : DispatchRole) : Bool :=
  r.dispatches || r.subcontracts || r.bearsResponsibility || r.collectsFees || r.promotesOrConnects

/-- Art. 5a second paragraph: no direct or indirect intervention, the customer carrying the goods
    or arranging the delivery alone, means no distance sale. -/
theorem DispatchRole.none_not_on_behalf : ({} : DispatchRole).onBehalfOfSupplier = false := rfl

/-- Art. 5c: conditions protecting an interface deemed to be the supplier (Art. 14a of the
    Directive) against VAT above what it declared and paid. -/
structure InterfaceGoodFaith where
  /-- (a): dependent on information from the sellers or other third parties. -/
  dependsOnSellers : Bool
  /-- (b): that information is erroneous. -/
  informationWrong : Bool
  /-- (c): it can show that it did not and could not reasonably know. -/
  couldNotKnow : Bool
  deriving DecidableEq, Repr

/-- Art. 5c: VAT still owed by the interface, given the amount due and the amount declared and
    paid: nothing more when the three conditions are met. -/
def interfaceStillOwes (g : InterfaceGoodFaith) (due paid : Nat) : Nat :=
  if g.dependsOnSellers && g.informationWrong && g.couldNotKnow then 0 else due - paid

/-- Art. 5c: an interface that could have known the error remains liable for the difference. -/
example : interfaceStillOwes ⟨true, true, false⟩ 10000 6000 = 4000 := by decide

/-- Art. 5d: what the interface deemed supplier assumes: `none` when it has no information,
    `some b` when it knows whether the person is a taxable person. The seller is regarded as
    taxable, the buyer as non-taxable. -/
def sellerRegardedTaxable (known : Option Bool) : Bool := known.getD true

/-- Art. 5d(b): the buyer is regarded as a non-taxable person unless information to the
    contrary. -/
def buyerRegardedTaxable (known : Option Bool) : Bool := known.getD false

/-- Art. 6: a supply of food or beverages. -/
structure FoodSupply where
  /-- Accompanied by sufficient support services allowing immediate consumption. -/
  supportServices : Bool
  /-- The services predominate over the provision of food. -/
  servicesPredominate : Bool
  /-- On the premises of the supplier. -/
  onSupplierPremises : Bool
  deriving DecidableEq, Repr

/-- Art. 6: classification of the supply. -/
inductive FoodClass where
  | restaurant
  | catering
  | notRestaurantOrCatering
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): restaurant service on the supplier's premises, catering service off them;
    without support services (even with transport) it is neither. -/
def FoodSupply.classify (f : FoodSupply) : FoodClass :=
  if f.supportServices && f.servicesPredominate then
    if f.onSupplierPremises then .restaurant else .catering
  else .notRestaurantOrCatering

/-- Art. 6(2): a takeaway or a plain delivery is not a restaurant or catering service. -/
theorem FoodSupply.takeaway (f : FoodSupply) (h : f.supportServices = false) :
    f.classify = .notRestaurantOrCatering := by simp [FoodSupply.classify, h]

/-- Arts. 6a and 6b: services delivered through communications networks. -/
inductive NetworkService where
  -- Art. 6a(1)
  | telephony | internetTelephony | callManagement | paging | audiotext | faxTelegraphTelex
  | internetAccess | privateNetwork
  -- Art. 6b(1) and (2)
  | scheduledProgramme | simultaneousStreaming
  -- Art. 6b(3)
  | onDemandProgramme | broadcastingRights | receptionEquipmentLease | nonSimultaneousStreaming
  /-- Electronically supplied services (Art. 7). -/
  | electronicallySupplied
  deriving DecidableEq, Repr

/-- Art. 6a(1): telecommunications services within the meaning of Art. 24(2) of the Directive;
    Art. 6a(2): neither electronically supplied services nor broadcasting. -/
def NetworkService.telecommunications : NetworkService → Bool
  | .telephony | .internetTelephony | .callManagement | .paging | .audiotext
  | .faxTelegraphTelex | .internetAccess | .privateNetwork => true
  | _ => false

/-- Art. 6b(1) to (3): broadcasting services: programmes to the general public, under the editorial
    responsibility of a media service provider, on a schedule, including streaming only when
    simultaneous to the broadcast. -/
def NetworkService.broadcasting : NetworkService → Bool
  | .scheduledProgramme | .simultaneousStreaming => true
  | _ => false

/-- Arts. 6a(2)(b) and 6b(3)(a): the two categories never overlap. -/
theorem NetworkService.exclusive (s : NetworkService) :
    (s.telecommunications && s.broadcasting) = false := by cases s <;> rfl

/-- Arts. 6a(2)(a) and 6b(3)(b): electronically supplied services are in neither. -/
theorem NetworkService.electronic_apart :
    NetworkService.electronicallySupplied.telecommunications = false ∧
    NetworkService.electronicallySupplied.broadcasting = false := ⟨rfl, rfl⟩

/-- Supply of goods or of services. -/
inductive SupplyKind where
  | goods
  | services
  deriving DecidableEq, Repr

/-- Art. 8: a person who only assembles the parts of a machine makes a supply of services when all
    the parts came from the customer; otherwise the article does not settle the question. -/
def assemblyKind (allPartsFromCustomer onlyAssembles : Bool) : Option SupplyKind :=
  if allPartsFromCustomer && onlyAssembles then some .services else none

/-- Art. 9: the sale of an option falling within Art. 135(1)(f) of the Directive is a supply of
    services, distinct from the underlying transactions. The result is the kind of the option's
    sale and the number of distinct supplies when the underlying transaction also takes place. -/
def optionSale (withinArt135_1f underlyingCarriedOut : Bool) : Option (SupplyKind × Nat) :=
  if withinArt135_1f then some (.services, if underlyingCarriedOut then 2 else 1) else none

/-! ## Concepts for the place of transactions (Arts. 12, 13, 13a, 13b, 15, 16) -/

/-- Art. 12: the permanent address of a natural person is the one in the population register, or
    the one indicated to the tax authorities, unless evidence shows it does not reflect reality. -/
def permanentAddress {α : Type} (inRegister toTaxAuthority : Option α) (notReality : Bool) :
    Option α :=
  if notReality then none else inRegister <|> toTaxAuthority

/-- Art. 13: the place where a natural person usually resides: where the ties are; if the
    occupational ties are in another country, or do not exist, the personal ties decide. -/
def usualResidence {α : Type} (personal : α) (_occupational : Option α) : α := personal

/-- Art. 13 second paragraph: the occupational ties never displace the personal ones. -/
theorem usualResidence_personal {α : Type} (p : α) (o o' : Option α) :
    usualResidence p o = usualResidence p o' := rfl

/-- Art. 13a: where a non-taxable legal person is established: the place of its central
    administration, or of any other establishment with a sufficient degree of permanence and a
    suitable structure to receive and use the services for its own needs. -/
def legalPersonPlaces {α : Type} (centralAdministration : α)
    (others : List (α × VATAdmin.Establishment)) : List α :=
  centralAdministration :: (others.filter (fun p => p.2.fixedAsCustomer)).map (·.1)

/-- Art. 13a(a): there is always such a place. -/
theorem legalPersonPlaces_ne_nil {α : Type} (c : α) (o : List (α × VATAdmin.Establishment)) :
    legalPersonPlaces c o ≠ [] := by simp [legalPersonPlaces]

/-- Art. 13b: things that may be immovable property. -/
inductive Thing where
  /-- (a): a specific part of the earth over which title and possession can be created. -/
  | land (titlePossible : Bool)
  /-- (b): a building or construction fixed to or in the ground, above or below sea level. -/
  | building (easilyDismantled : Bool)
  /-- (c): an item installed in a building, making up an integral part without which the building
      is incomplete (doors, windows, roofs, staircases, lifts). -/
  | integralPart (buildingIncompleteWithout : Bool)
  /-- (d): an item, equipment or machine permanently installed. -/
  | installedMachine (movableWithoutDamage : Bool)
  | otherThing
  deriving DecidableEq, Repr

/-- Art. 13b: "immovable property" for the application of the Directive. -/
def Thing.immovable : Thing → Bool
  | .land titlePossible => titlePossible
  | .building easilyDismantled => !easilyDismantled
  | .integralPart needed => needed
  | .installedMachine movable => !movable
  | .otherThing => false

/-- Arts. 15 and 35: the section of a passenger transport operation effected within the Community
    (Arts. 37 and 57 of the Directive) is determined by the journey of the means of transport, not
    by that of each passenger. -/
def sectionWithinCommunity {α : Type} (vehicleJourney : α × α) (_passengerJourney : α × α) :
    α × α := vehicleJourney

/-- Arts. 15 and 35: a passenger who leaves early changes nothing. -/
theorem sectionWithinCommunity_passenger {α : Type} (v p p' : α × α) :
    sectionWithinCommunity v p = sectionWithinCommunity v p' := rfl

/-- Art. 16: the Member State of arrival taxes an intra-Community acquisition whatever the
    treatment (exempt or taxed) of the transaction in the Member State of departure. -/
def arrivalStateTaxes (isAcquisition _taxedAtDeparture : Bool) : Bool := isAcquisition

/-- Art. 16 second paragraph: the Member State whose rules govern the correction of the VAT wrongly
    invoiced by the supplier: the one of departure. -/
def correctionRules {α : Type} (departure _arrival : α) : α := departure

/-! ## Status and location of the customer (Arts. 17, 20, 22, 23, 24c to 24e, 25) -/

/-- Art. 17(1): the articles of the Directive on which the customer's status is determined. -/
def statusArticles : List Nat := [9, 10, 11, 12, 13, 43]

/-- Art. 17(2): a non-taxable legal person identified, or required to be identified, for VAT under
    Art. 214(1)(b) of the Directive because of its intra-Community acquisitions (taxed by
    law or by option) is a taxable person within the meaning of Art. 43. -/
def treatedAsTaxableForServices (taxablePerson legalPerson identifiedOrRequired214_1b : Bool) :
    Bool :=
  taxablePerson || (legalPerson && identifiedOrRequired214_1b)

/-- Art. 20: a business customer established in one country, or without any establishment, living
    in one country: the service falling within Art. 44 of the Directive is taxable there. -/
def singleCountry {α : Type} (establishment permanentAddressAndResidence : Option α) : Option α :=
  establishment <|> permanentAddressAndResidence

/-- Arts. 20 and 23: what the supplier relied on to establish the place. -/
structure PlaceCheck where
  /-- Factual information provided by the customer (may include its VAT number, Art. 20). -/
  fromCustomer : Bool
  /-- Verified by normal commercial security measures, such as identity or payment checks. -/
  verified : Bool
  deriving DecidableEq, Repr

/-- Arts. 20 second paragraph and 23(1) and (2): the supplier has done its duty. -/
def PlaceCheck.sufficient (c : PlaceCheck) : Bool := c.fromCustomer && c.verified

/-- Arts. 23(1) and 65: the rule on Art. 56(2) of the Directive applies from 1 January 2013. -/
def art23AppliesFrom : Date := ⟨2013, 1, 1⟩

/-- Art. 22(1): the clues for identifying the customer's fixed establishment receiving the
    service. -/
structure FixedEstablishmentClues (α : Type) where
  /-- First subparagraph: the nature and use of the service point to an establishment. -/
  natureAndUse : Option α
  /-- Second subparagraph: the contract, order form and VAT number identify it as the customer and
      it pays for the service. -/
  contractOrderNumberPayment : Option α
  /-- Third subparagraph: a contract covering services used in an unidentifiable and
      non-quantifiable manner. -/
  unquantifiableUse : Bool := false

/-- Art. 22(1): the place: nature and use first, then the documents, then the seat of the
    customer's business. -/
def FixedEstablishmentClues.place {α : Type} (c : FixedEstablishmentClues α) (seat : α) : α :=
  if c.unquantifiableUse then seat
  else (c.natureAndUse <|> c.contractOrderNumberPayment).getD seat

/-- Art. 22(1): nature and use prevail over the documents. -/
theorem FixedEstablishmentClues.nature_first {α : Type} (a : α) (o : Option α) (s : α) :
    (FixedEstablishmentClues.mk (some a) o false).place s = a := rfl

/-- Art. 22(1) third subparagraph: with no clue, the seat. -/
theorem FixedEstablishmentClues.no_clue {α : Type} (s : α) :
    (FixedEstablishmentClues.mk none none false).place s = s := rfl

/-- Art. 22(2): the rule leaves the customer's own obligations untouched. -/
def customerObligationsPreserved : Bool := true

/-- Art. 24e: evidence for the hiring of means of transport. -/
inductive HireEvidence where
  /-- (a) -/ | billingAddress
  /-- (b): location of the account or billing address held by the bank. -/ | bankDetails
  /-- (c): registration details of the hired means of transport. -/ | registration
  /-- (d) -/ | otherCommercial
  deriving DecidableEq, Repr

/-- Art. 24c: long-term hiring to a non-taxable person: the customer is presumed to be at the place
    identified by the supplier on two items of non-contradictory evidence of Art. 24e. -/
def hirePresumption {α : Type} [DecidableEq α] (claimed : α) (ev : List (HireEvidence × α)) :
    Bool :=
  decide (2 ≤ ((ev.filter (fun e => e.2 = claimed)).map (·.1)).eraseDups.length)

/-- Art. 24c: twice the same kind of evidence counts once. -/
example : hirePresumption "FR" [(.bankDetails, "FR"), (.bankDetails, "FR")] = false := by decide

/-- Arts. 24c and 24e: billing address and registration agree. -/
example : hirePresumption "FR" [(.billingAddress, "FR"), (.registration, "FR")] = true := by decide

/-- Art. 24d: who may rebut a presumption on the location of the customer. -/
inductive Rebutter where
  | supplier (nonContradictoryItems : Nat)
  | taxAuthority (misuseOrAbuseIndicated : Bool)
  deriving DecidableEq, Repr

/-- The presumptions of Arts. 24a, 24b(a) to (c), 24b(d) and 24c. -/
inductive Presumption where
  | art24a
  | art24bAtoC
  | art24bD
  | art24c
  deriving DecidableEq, Repr

/-- Art. 24d(1): the supplier rebuts the presumptions of Arts. 24a and 24b(a) to (c) with three
    items; Art. 24d(2): the tax authority may rebut any of them on indications of misuse or
    abuse by the supplier. -/
def Rebutter.mayRebut : Rebutter → Presumption → Bool
  | .supplier n, .art24a | .supplier n, .art24bAtoC => decide (3 ≤ n)
  | .supplier _, .art24bD | .supplier _, .art24c => false
  | .taxAuthority misuse, _ => misuse

/-- Art. 24d(1): two items build a presumption, they do not rebut one. -/
theorem Rebutter.two_items_not_enough (p : Presumption) :
    (Rebutter.supplier 2).mayRebut p = false := by cases p <;> rfl

/-- Art. 25: only the circumstances at the time of the chargeable event count; a later change in the
    use of the service has no effect, unless there is an abusive practice. -/
def placeAfterChange {α : Type} (atChargeableEvent later : α) (abusive : Bool) : α :=
  if abusive then later else atChargeableEvent

/-- Art. 25: without abuse the later use is irrelevant. -/
theorem placeAfterChange_no_abuse {α : Type} (a b : α) : placeAfterChange a b false = a := rfl

/-! ## Services under the general and special rules (Arts. 26 to 34, 36 to 41) -/

/-- Articles of the Directive that fix the place of a service. -/
inductive PlaceRule where
  | art44 | art45 | art46 | art47 | art53 | art54 | art55 | art57 | art59c
  deriving DecidableEq, Repr

/-- The customer of a service, for the choice of the rule. -/
inductive Recipient where
  /-- A taxable person acting as such, or a non-taxable legal person deemed to be one. -/
  | business
  | consumer
  /-- A non-taxable person established outside the Community. -/
  | consumerOutside
  deriving DecidableEq, Repr

/-- Services whose rule the Regulation settles. -/
inductive NamedService where
  /-- Art. 26: assignment of television broadcasting rights for football matches (to taxable
      persons). -/
  | footballRights
  /-- Art. 27: applying for or receiving VAT refunds under Directive 2008/9/EC. -/
  | vatRefundService
  /-- Art. 28: organising a funeral, as a single service. -/
  | funeral
  /-- Art. 29 and 41: translation of texts. -/
  | translation
  /-- Art. 31: intermediation in hotel accommodation in the name and on behalf of another. -/
  | hotelIntermediary
  /-- Art. 33a: resale of event tickets by an intermediary in its own name or by a third party on
      its own behalf. -/
  | eventTicketResale
  /-- Art. 34: assembly of a machine from parts all provided by the customer; `intoLand` when the
      goods become part of immovable property. -/
  | assembly (intoLand : Bool)
  deriving DecidableEq, Repr

/-- Arts. 26 to 29, 31, 33a, 34 and 41: the rule for each service and recipient, when the
    Regulation settles it. -/
def NamedService.rule : NamedService → Recipient → Option PlaceRule
  | .footballRights, .business => some .art44
  | .footballRights, _ => none
  | .vatRefundService, .business => some .art44
  | .vatRefundService, _ => none
  | .funeral, .business => some .art44
  | .funeral, _ => some .art45
  | .translation, .business => some .art44
  | .translation, .consumer => some .art45
  | .translation, .consumerOutside => some .art59c
  | .hotelIntermediary, .business => some .art44
  | .hotelIntermediary, _ => some .art46
  | .eventTicketResale, .business => some .art53
  | .eventTicketResale, _ => some .art54
  | .assembly true, _ => none
  | .assembly false, .business => none
  | .assembly false, _ => some .art54

/-- Arts. 29 and 41: only the translation for a consumer outside the Community leaves the general
    rules. -/
theorem translation_outside (r : Recipient) :
    NamedService.translation.rule r = some .art59c ↔ r = .consumerOutside := by
  cases r <;> simp [NamedService.rule]

/-- Art. 30: on whose behalf an intermediary acts. -/
inductive ActsFor where
  | recipientOfService
  | providerOfService
  | ownName
  deriving DecidableEq, Repr

/-- Art. 30: Art. 46 of the Directive covers intermediaries acting in the name and on behalf of
    either the recipient or the provider of the services procured. -/
def ActsFor.intermediary46 : ActsFor → Bool
  | .recipientOfService | .providerOfService => true
  | .ownName => false

/-- Art. 31a(2) and (3): services listed as connected, or not, with immovable property. -/
inductive PropertyService where
  /-- 2(a) and 3(a): plans of a building, designated or not for a particular plot of land. -/
  | plans (particularPlot : Bool)
  /-- 2(b) -/ | siteSupervisionOrSecurity
  /-- 2(c) and (d) -/ | constructionOrDemolition
  /-- 2(e) -/ | workOnLand
  /-- 2(f) -/ | surveying
  /-- 2(g) -/ | valuation
  /-- 2(h) and 3(b): storage, a specific part being assigned or not for exclusive use. -/
  | storage (specificPartExclusive : Bool)
  /-- 2(h) -/ | letting
  /-- 2(i) -/ | hotelAccommodation
  /-- 2(j): fishing and hunting rights, airport lounges, toll bridges and tunnels. -/
  | rightToUse
  /-- 2(k) and (l) -/ | maintenanceOfBuilding
  /-- 2(m), 2(n) and 3(f): installation, maintenance, inspection of machines, which qualify or
      not as immovable property. -/
  | machines (qualifyAsImmovable : Bool)
  /-- 2(o) and 3(g): property management, or portfolio management of real estate investments. -/
  | management (portfolio : Bool)
  /-- 2(p) and 3(d): intermediation; `hotelInAnothersName` is the hotel intermediation excluded. -/
  | intermediation (hotelInAnothersName : Bool)
  /-- 2(q) and 3(h): legal services, specific or not to a transfer of title or of rights. -/
  | legal (specificToTransfer : Bool)
  /-- 3(c) -/ | advertising
  /-- 3(e) -/ | exhibitionStand
  deriving DecidableEq, Repr

/-- Art. 31a(2) and (3): connected with immovable property (Art. 47 of the Directive). -/
def PropertyService.connected : PropertyService → Bool
  | .plans p => p
  | .storage e => e
  | .machines q => q
  | .management portfolio => !portfolio
  | .intermediation hotel => !hotel
  | .legal s => s
  | .advertising | .exhibitionStand => false
  | _ => true

/-- Art. 31a(1): the general test for a service that is not listed. -/
structure ConnectionTest where
  /-- (a): derived from the property, which is a constituent element, central and essential. -/
  propertyCentralAndEssential : Bool
  /-- (b): directed towards the property, with its legal or physical alteration as object. -/
  aimsAtAlteration : Bool
  deriving DecidableEq, Repr

/-- Art. 31a(1): sufficiently direct connection. -/
def ConnectionTest.direct (t : ConnectionTest) : Bool :=
  t.propertyCentralAndEssential || t.aimsAtAlteration

/-- Art. 31b: equipment put at the disposal of a customer for work on immovable property: a
    connected service only if the supplier is responsible for the execution of the work, which is
    presumed when it also provides sufficient staff; the presumption is rebuttable. -/
def equipmentConnected (assumesResponsibility withSufficientStaff rebutted : Bool) : Bool :=
  assumesResponsibility || (withSufficientStaff && !rebutted)

/-- Art. 31b: equipment alone, without responsibility, is not connected with the property. -/
theorem equipmentConnected_bare (r : Bool) : equipmentConnected false false r = false := by
  cases r <;> rfl

/-- Art. 31c: telecommunications, broadcasting or electronic services supplied in its own name by
    a hotel (or similar) together with the accommodation are supplied at the hotel. -/
def hotelNetworkPlace {α : Type} (hotel customerPlace : α) (ownName withAccommodation : Bool) : α :=
  if ownName && withAccommodation then hotel else customerPlace

/-- Arts. 32 and 33: services around an event. -/
inductive EventService where
  /-- Art. 32(1) and (2): right of admission against a ticket or payment, including a subscription,
      a season ticket or a periodic fee. -/
  | admission
  /-- Art. 32(3): use of facilities such as gymnastics halls against a fee. -/
  | useOfFacilities
  /-- Art. 33: cloakrooms, sanitary facilities, supplied separately to a person attending. -/
  | cloakroom
  /-- Art. 33: mere intermediary services relating to the sale of tickets. -/
  | ticketIntermediary
  deriving DecidableEq, Repr

/-- Art. 32: services in respect of admission. -/
def EventService.isAdmission : EventService → Bool
  | .admission => true
  | _ => false

/-- Art. 33: ancillary services directly related to admission. -/
def EventService.isAncillary : EventService → Bool
  | .cloakroom => true
  | _ => false

/-- Arts. 32 and 33: services within Art. 53 of the Directive. -/
def EventService.within53 (s : EventService) : Bool := s.isAdmission || s.isAncillary

/-- Arts. 32(3) and 33: a gym fee and a ticket agency's service are outside. -/
theorem EventService.outside53 :
    EventService.useOfFacilities.within53 = false ∧
    EventService.ticketIntermediary.within53 = false := ⟨rfl, rfl⟩

/-- Art. 36: restaurant and catering services on board during the section of a passenger transport
    within the Community fall under Art. 57 of the Directive, otherwise under Art. 55. -/
def onBoardRule (duringSectionWithinCommunity : Bool) : PlaceRule :=
  if duringSectionWithinCommunity then .art57 else .art55

/-- Art. 37: a meal served partly during the section and partly outside it is governed entirely by
    the rule applicable at its beginning. -/
def straddlingMealRule (startsDuringSection _endsDuringSection : Bool) : PlaceRule :=
  onBoardRule startsDuringSection

/-- Art. 38: candidates for "means of transport". -/
inductive Equipment where
  -- Art. 38(2)
  | landVehicle | trailer | railwayWagon | vessel | aircraft | ambulance | agriculturalTractor
  | poweredInvalidCarriage
  -- Art. 38(3)
  | container
  deriving DecidableEq, Repr

/-- Art. 38: means of transport for Arts. 56 and 59(g) of the Directive; permanently immobilised
    vehicles and containers are not. -/
def Equipment.meansOfTransport (e : Equipment) (permanentlyImmobilised : Bool) : Bool :=
  !permanentlyImmobilised && decide (e ≠ .container)

/-- Art. 38(3): an immobilised caravan is not a means of transport. -/
theorem Equipment.immobilised (e : Equipment) : e.meansOfTransport true = false := rfl

/-- Art. 39: one hiring contract between two given parties. Days are counted. -/
structure HireContract where
  /-- Identifies the vehicle. -/
  vehicle : Nat
  days : Nat
  vessel : Bool := false
  /-- Extra days due to force majeure (Art. 39(1) third subparagraph). -/
  forceMajeureDays : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 56(2) of the Directive: short-term hiring is not more than 30 days, 90 for vessels. -/
def shortTermMaxDays (vessel : Bool) : Nat := if vessel then 90 else 30

/-- Art. 39(1): the duration comes from the contract (rebuttable: `actual` when proved); an excess
    due to force majeure does not count. -/
def HireContract.duration (c : HireContract) (actual : Option Nat) : Nat :=
  match actual with
  | none => c.days
  | some n => n - c.forceMajeureDays

/-- Art. 39(2) and (3): the duration of consecutive contracts between the same parties for the same
    vehicle is that of the whole; contracts for different vehicles are not added up unless there
    is an abusive practice. -/
def totalDuration (vehicle : Nat) (cs : List HireContract) (abusive : Bool) : Nat :=
  ((cs.filter (fun c => abusive || c.vehicle == vehicle)).map (·.days)).sum

/-- Art. 39(2): for each contract in order, is it short-term? A contract is judged on the total
    up to and including it, so the short-term contracts preceding a long-term one are not called
    into question (no abusive practice assumed). -/
def shortTermFlags (vessel : Bool) : Nat → List Nat → List Bool
  | _, [] => []
  | acc, d :: ds => decide (acc + d ≤ shortTermMaxDays vessel) :: shortTermFlags vessel (acc + d) ds

/-- Art. 39(2): three contracts of 20, 10 and 5 days for the same car: the first two stay
    short-term, the third is long-term. -/
example : shortTermFlags false 0 [20, 10, 5] = [true, true, false] := by decide

/-- Art. 39(3): different cars are not added up. -/
example : totalDuration 1 [⟨1, 20, false, 0⟩, ⟨2, 20, false, 0⟩] false = 20 := by decide

/-- Art. 40: the vehicle is put at the disposal of the customer where the customer, or a third party
    acting for it, takes physical possession. -/
def putAtDisposal {α : Type} (physicalPossession _contractSigned : α) : α := physicalPossession

/-! ## Chargeability, taxable amount and rates (Arts. 41a, 42, 43, 61b) -/

/-- Arts. 41a and 61b: the events that show acceptance of the payment. -/
structure PaymentEvents where
  confirmation : Option Date := none
  authorisation : Option Date := none
  commitment : Option Date := none
  /-- When the money is actually paid: irrelevant. -/
  moneyReceived : Option Date := none
  deriving Repr

/-- The earlier of two optional dates. -/
def earliest : Option Date → Option Date → Option Date
  | none, d => d
  | d, none => d
  | some a, some b => some (if a ≤ b then a else b)

/-- Arts. 41a (Art. 66a of the Directive) and 61b (Art. 369n, import scheme): the payment is
    accepted when the first of the confirmation, the authorisation message or the commitment is
    received, regardless of the actual payment. -/
def PaymentEvents.acceptedOn (p : PaymentEvents) : Option Date :=
  earliest (earliest p.confirmation p.authorisation) p.commitment

/-- Arts. 41a and 61b: the date of the actual payment has no effect. -/
theorem PaymentEvents.money_irrelevant (p : PaymentEvents) (d : Option Date) :
    ({ p with moneyReceived := d } : PaymentEvents).acceptedOn = p.acceptedOn := rfl

/-- Arts. 41a and 61b: the authorisation received first sets the date. -/
example : ({ confirmation := some ⟨2026, 3, 5⟩, authorisation := some ⟨2026, 3, 2⟩,
             moneyReceived := some ⟨2026, 3, 1⟩ } : PaymentEvents).acceptedOn
    = some ⟨2026, 3, 2⟩ := by decide

/-- Art. 42: a card fee required as a condition for accepting payment by card is part of the taxable
    amount when the total price is the same however payment is made. -/
def taxableAmountWithCardFee (price cardFee : Nat) (samePriceWhateverPayment : Bool) : Nat :=
  if samePriceWhateverPayment then price + cardFee else price

/-- Art. 43: installations hired out on camping sites. -/
inductive CampingItem where
  | tent
  | caravan
  | mobileHome
  deriving DecidableEq, Repr

/-- Art. 43: their hiring is "provision of holiday accommodation" (Annex III, point 12, of the
    Directive) when they are installed on a camping site and used as accommodation. -/
def holidayAccommodation (_ : CampingItem) (installedOnCampingSite usedAsAccommodation : Bool) :
    Bool :=
  installedOnCampingSite && usedAsAccommodation

/-! ## Exemptions and deduction (Arts. 44 to 52) -/

/-- Art. 44: vocational training or retraining (Art. 132(1)(i) of the Directive): instruction
    directly relating to a trade or profession, or aimed at acquiring or updating knowledge for
    vocational purposes, whatever its duration. -/
def vocationalTraining (relatesToTrade updatesKnowledge : Bool) (_durationHours : Nat) : Bool :=
  relatesToTrade || updatesKnowledge

/-- Art. 44 second sentence: the duration is irrelevant. -/
theorem vocationalTraining_duration (a b : Bool) (h h' : Nat) :
    vocationalTraining a b h = vocationalTraining a b h' := rfl

/-- Art. 45: the currency exemption of Art. 135(1)(e) of the Directive does not apply to platinum
    nobles. -/
def currencyExemption (withinArt135_1e platinumNoble : Bool) : Bool :=
  withinArt135_1e && !platinumNoble

/-- Art. 46: the exemption of Art. 144 of the Directive covers transport connected with the
    importation of movable property on a change of residence. -/
def removalTransportExempt (transportOfImportedMovables changeOfResidence : Bool) : Bool :=
  transportOfImportedMovables && changeOfResidence

/-- Art. 47: "means of transport for private use" (Art. 146(1)(b) of the Directive) include those
    used for non-business purposes by persons other than natural persons, such as public bodies
    and associations. -/
def privateUseTransport (_naturalPerson nonBusinessUse : Bool) : Bool := nonBusinessUse

/-- Art. 48: goods bought by a traveller, for the threshold of Art. 147(1)(c) of the Directive. -/
structure TravellerItem where
  valueCents : Nat
  invoice : Nat
  deriving DecidableEq, Repr

/-- Art. 48: the invoice value; values are aggregated only on one same invoice of the same supplier
    to the same customer. -/
def invoiceValue (inv : Nat) (items : List TravellerItem) : Nat :=
  ((items.filter (·.invoice == inv)).map (·.valueCents)).sum

/-- Art. 48: whether the threshold is exceeded on invoice `inv`. -/
def thresholdExceeded (thresholdCents inv : Nat) (items : List TravellerItem) : Bool :=
  decide (thresholdCents < invoiceValue inv items)

/-- Art. 48: EUR 100 and EUR 90 on two invoices do not exceed EUR 175; on one they do. -/
example : thresholdExceeded 17500 1 [⟨10000, 1⟩, ⟨9000, 2⟩] = false ∧
    thresholdExceeded 17500 1 [⟨10000, 1⟩, ⟨9000, 1⟩] = true := by decide

/-- Art. 49: the exemption of Art. 151 of the Directive (embassies, international bodies) also
    covers electronic services supplied under the special scheme of Arts. 357 to 369. -/
def art151CoversElectronic (recipientEligible151 _supplierUnderSpecialScheme : Bool) : Bool :=
  recipientEligible151

/-- Art. 50(1): conditions for a European Research Infrastructure Consortium (Reg 723/2009) to
    qualify as an international body. -/
structure ERIC where
  /-- (a) -/ legalPersonalityAndCapacity : Bool
  /-- (b) -/ underUnionLaw : Bool
  /-- (c): includes Member States. -/ membersIncludeStates : Bool
  /-- (c): no private bodies. -/ hasPrivateMembers : Bool
  /-- (d) -/ legitimateNonEconomicObjectives : Bool
  deriving DecidableEq, Repr

/-- Art. 50(1): the four conditions. -/
def ERIC.qualifies (e : ERIC) : Bool :=
  e.legalPersonalityAndCapacity && e.underUnionLaw && e.membersIncludeStates &&
    !e.hasPrivateMembers && e.legitimateNonEconomicObjectives

/-- Art. 50(2): the exemptions of Arts. 143(1)(g) and 151(1)(b) of the Directive apply when the host
    Member State also recognises the ERIC as an international body. -/
def ERIC.exempt (e : ERIC) (recognisedByHost : Bool) : Bool := e.qualifies && recognisedByHost

/-- Art. 50(2) third subparagraph: for goods that stay in the Member State of supply, and for
    services, the exemption may be given by way of a refund. -/
def ERIC.refundAllowed (isService goodsLeaveState : Bool) : Bool := isService || !goodsLeaveState

/-- Art. 50(1)(c): one private member is enough to exclude the qualification. -/
theorem ERIC.private_member_excludes (e : ERIC) (h : e.hasPrivateMembers = true) (r : Bool) :
    e.exempt r = false := by simp [ERIC.exempt, ERIC.qualifies, h]

/-- Art. 51: the use of the VAT and/or excise duty exemption certificate (Annex II). -/
structure ExemptionCertificate where
  /-- Art. 51(1): recipient established in the Community, not in the Member State of supply. -/
  recipientInOtherMemberState : Bool
  /-- Art. 51(2): stamped by the host Member State. -/
  stamped : Bool
  /-- Goods or services intended for official use. -/
  officialUse : Bool
  /-- The host Member State has dispensed the recipient from the stamp. -/
  dispensed : Bool
  /-- The dispensation was withdrawn for abuse. -/
  withdrawnForAbuse : Bool := false
  deriving DecidableEq, Repr

/-- Art. 51(1) and (2): the certificate confirms the exemption of Art. 151 of the Directive. The
    dispensation from the stamp exists only for official use. -/
def ExemptionCertificate.confirms (c : ExemptionCertificate) : Bool :=
  c.recipientInOtherMemberState &&
    (c.stamped || (c.officialUse && c.dispensed && !c.withdrawnForAbuse))

/-- Art. 51(2): for personal use the stamp is always needed. -/
theorem ExemptionCertificate.personal_needs_stamp (c : ExemptionCertificate)
    (h : c.officialUse = false) (h' : c.stamped = false) : c.confirms = false := by
  simp [ExemptionCertificate.confirms, h, h']

/-- Art. 51(3): what is done with the certificate. -/
inductive CertificateUse where
  /-- Direct exemption: the supplier obtains it and keeps it in its records. -/
  | keptBySupplier
  /-- Exemption by refund (Art. 151(2) of the Directive): attached to the request. -/
  | attachedToRefundRequest
  deriving DecidableEq, Repr

/-- Art. 51(3): direct exemption or refund. -/
def certificateUse (byRefund : Bool) : CertificateUse :=
  if byRefund then .attachedToRefundRequest else .keptBySupplier

/-- Art. 52: "import document" (Art. 178(e) of the Directive) covers an electronic version when the
    Member State has an electronic customs system and it allows the right of deduction to be
    checked. -/
def importDocumentAccepted (electronic electronicSystem allowsCheck : Bool) : Bool :=
  !electronic || (electronicSystem && allowsCheck)

/-! ## Persons liable, registers and records (Arts. 54 to 55) -/

/-- Art. 54: Art. 192a of the Directive (a taxable person regarded as not established) does not apply
    when the place of business is in the Member State where the VAT is due, whether or not it
    intervenes in the supply. Otherwise it applies when the local fixed establishment does not
    intervene. -/
def regardedAsNotEstablished (seatInTaxingState localFixedEstablishment itIntervenes : Bool) :
    Bool :=
  !seatInTaxingState && localFixedEstablishment && !itIntervenes

/-- Art. 54: with the seat there, never. -/
theorem regardedAsNotEstablished_seat (a b : Bool) :
    regardedAsNotEstablished true a b = false := rfl

/-- Art. 54a: entries of the call-off stock registers (Art. 243(3) of the Directive). -/
inductive StockEntry where
  | dispatchStateAndDate
  | intendedAcquirerNumber
  | arrivalStateWarehouseAndDate
  | arrivedValueDescriptionQuantity
  | substituteAcquirerNumber
  | suppliedAmountQuantityDateBuyer
  | conditionLostAmountDateGround
  | returnedValueQuantityDate
  | transferorNumber
  | intendedDescriptionQuantity
  | arrivalDate
  | acquiredAmountQuantityDate
  | removedQuantityDate
  | destroyedOrMissingQuantityDate
  deriving DecidableEq, Repr

/-- Art. 54a(1)(a) to (h): register of the person who transfers the goods. -/
def transferorRegister : List StockEntry :=
  [.dispatchStateAndDate, .intendedAcquirerNumber, .arrivalStateWarehouseAndDate,
   .arrivedValueDescriptionQuantity, .substituteAcquirerNumber, .suppliedAmountQuantityDateBuyer,
   .conditionLostAmountDateGround, .returnedValueQuantityDate]

/-- Art. 54a(2): register of the person to whom the goods are supplied: points (a) to (f), without
    (c), (e) and (f) when the goods go to a separate warehouse keeper. -/
def acquirerRegister (separateWarehouseKeeper : Bool) : List StockEntry :=
  if separateWarehouseKeeper then
    [.transferorNumber, .intendedDescriptionQuantity, .acquiredAmountQuantityDate]
  else
    [.transferorNumber, .intendedDescriptionQuantity, .arrivalDate, .acquiredAmountQuantityDate,
     .removedQuantityDate, .destroyedOrMissingQuantityDate]

/-- Art. 54a: eight entries for the transferor, six (or three) for the acquirer. -/
example : transferorRegister.length = 8 ∧ (acquirerRegister false).length = 6 ∧
    (acquirerRegister true).length = 3 := by decide

/-- Art. 54a(2) second subparagraph: the reduced register is part of the full one. -/
theorem acquirerRegister_subset :
    (acquirerRegister true).all (acquirerRegister false).contains = true := by decide

/-- Art. 54b: an electronic interface through which goods or services are supplied. -/
structure RecordKeepingInterface where
  setsTerms : Bool := false
  authorisesCharge : Bool := false
  /-- Involved in the ordering or delivery of the goods or in the supply of the services. -/
  involvedInSupply : Bool := false
  /-- Art. 54b(2): it only processes payments, only lists or advertises, or only redirects. -/
  onlyAncillary : Bool := false
  deriving DecidableEq, Repr

/-- Art. 54b: the interface "facilitates" a supply for the record-keeping duty of Art. 242a of the
    Directive. -/
def RecordKeepingInterface.facilitates (i : RecordKeepingInterface) : Bool :=
  !i.onlyAncillary && (i.setsTerms || i.authorisesCharge || i.involvedInSupply)

/-- Art. 54b(1): the exclusion needs all three conditions: one involvement is enough to
    facilitate. -/
theorem RecordKeepingInterface.one_is_enough (i : RecordKeepingInterface)
    (h : i.onlyAncillary = false) (h' : i.setsTerms = true) : i.facilitates = true := by
  simp [RecordKeepingInterface.facilitates, h, h']

/-- Art. 54c: which records the interface keeps for a supply. -/
inductive InterfaceRecords where
  /-- Art. 54c(1)(a): those of Art. 63c. -/
  | art63c
  /-- Art. 54c(1)(b): the general accounts of Art. 242 of the Directive. -/
  | art242
  /-- Art. 54c(2): the information on the supplier and the supply. -/
  | facilitatedSupply
  deriving DecidableEq, Repr

/-- Art. 54c(1) and (2): the records depend on whether the interface is the (deemed) supplier and on
    its choice of a special scheme. -/
def interfaceRecords (deemedSupplier usesSpecialScheme : Bool) : InterfaceRecords :=
  if deemedSupplier then (if usesSpecialScheme then .art63c else .art242) else .facilitatedSupply

/-- Art. 54c(2): information on a facilitated supply. -/
structure FacilitatedSupplyRecord where
  /-- (a): name, postal address and electronic address or website of the supplier. -/
  supplierNameAndAddresses : Bool
  /-- (a)(i), if available: `none` when not available. -/
  vatOrTaxNumber : Option Bool := none
  /-- (a)(ii), if available. -/
  bankAccount : Option Bool := none
  /-- (b) or (c): description, value, place (end of transport, or information establishing the
      place of supply) and time of supply. -/
  descriptionValuePlaceTime : Bool
  /-- (b) or (c), if available: order number or unique transaction number. -/
  orderNumber : Option Bool := none
  deriving DecidableEq, Repr

/-- Art. 54c(2): the record is complete: the mandatory items and each available optional one. -/
def FacilitatedSupplyRecord.complete (r : FacilitatedSupplyRecord) : Bool :=
  r.supplierNameAndAddresses && r.descriptionValuePlaceTime && r.vatOrTaxNumber.getD true &&
    r.bankAccount.getD true && r.orderNumber.getD true

/-- Art. 55: duty to communicate the VAT number to suppliers for the transactions of Art. 262 of the
    Directive. `onlyServiceNumber`: a person of Art. 3(1)(b), entitled to non-taxation of its
    acquisitions (Art. 4), whose number was given under Art. 214(1)(d) or (e); it need not
    communicate it to suppliers of goods. -/
def mustCommunicateNumber (hasNumber onlyServiceNumber : Bool) (supply : SupplyKind) : Bool :=
  hasNumber && !(onlyServiceNumber && decide (supply = .goods))

/-! ## Investment gold (Arts. 56 and 57, Annex III) -/

/-- Art. 56, Annex III: units in which gold is traded. -/
inductive GoldUnit where
  | kilogram | gram | ounce | tael | tola
  deriving DecidableEq, Repr

/-- Art. 56, Annex III: weights traded, in quarters of the unit (so 1/4 oz is 1 and 12,5 kg is 50;
    grams 2,5 is 10). -/
def GoldUnit.weightsInQuarters : GoldUnit → List Nat
  | .kilogram => [50, 4]
  | .gram => [2000, 1000, 400, 200, 80, 40, 20, 10, 8]
  | .ounce => [400, 40, 20, 4, 2, 1]
  | .tael => [40, 20, 4]
  | .tola => [40]

/-- Art. 56: a weight at least covered by "weights accepted by the bullion markets"
    (Art. 344(1) of the Directive). -/
def GoldUnit.accepted (u : GoldUnit) (quarters : Nat) : Bool := u.weightsInQuarters.contains quarters

/-- Art. 56: a 100 g bar is accepted, a 3 g one is not in the list. -/
example : GoldUnit.gram.accepted 400 = true ∧ GoldUnit.gram.accepted 12 = false := by decide

/-- Art. 57: the price and open market value of gold coins (Art. 344(1)(2) of the Directive) are
    those of 1 April, or of the next day on which they are fixed. `fixed` tells whether values
    are fixed on a day number; `fuel` bounds the search. -/
def goldPriceDay (fixed : Nat → Bool) (year : Nat) (fuel : Nat := 30) : Option Date :=
  let start := (⟨year, 4, 1⟩ : Date).toDays
  ((List.range fuel).find? (fun i => fixed (start + i))).map
    fun i => (⟨year, 4, 1⟩ : Date).addDays i

/-- Art. 57: when the values are fixed on 1 April, that day. -/
example : goldPriceDay (fun _ => true) 2026 = some ⟨2026, 4, 1⟩ := by decide +kernel

/-! ## Special schemes: definitions and identification (Arts. 57a, 57e, 57f, 57h) -/

/-- Art. 57a(1) to (3): the section of Chapter 6 of Title XII of the Directive that contains each
    scheme. -/
def schemeSection : Scheme → Nat
  | .nonUnion => 2
  | .union => 3
  | .importScheme => 4

/-- Art. 57a(5): the article of the Directive that says who may use the scheme. -/
def schemeUserArticle : Scheme → String
  | .nonUnion => "Article 359"
  | .union => "Article 369b"
  | .importScheme => "Article 369m"

/-- Art. 57a(6): the definition of the intermediary, who exists only in the import scheme. -/
def schemeHasIntermediary : Scheme → Bool
  | .importScheme => true
  | _ => false

/-- Art. 57e: uses of the identification numbers. -/
inductive NumberUse where
  /-- First paragraph: the ordinary VAT number identifies the user of the Union scheme. -/
  | unionSchemeIdentification
  /-- Second paragraph: the intermediary's number allows it to act for users of the import scheme. -/
  | actAsIntermediary
  /-- Second paragraph: declaring VAT on taxable transactions. -/
  | declareVat
  deriving DecidableEq, Repr

/-- Art. 57e: what the intermediary's own number (Art. 369q(2) of the Directive) allows. -/
def intermediaryNumberAllows : NumberUse → Bool
  | .actAsIntermediary => true
  | _ => false

/-- Art. 57f: situation of a person that no longer meets the conditions in its Member State of
    identification. -/
structure Relocation (α : Type) where
  /-- It still fulfils the conditions for using the scheme. -/
  stillEligible : Bool
  /-- New seat of the business in the Community. -/
  seat : Option α
  /-- A Member State with a fixed establishment. -/
  fixedEstablishment : Option α
  /-- For goods under the Union scheme, a Member State of dispatch. -/
  dispatchFrom : Option α := none

/-- Art. 57f(1) and (2): the new Member State of identification: the seat, else a fixed
    establishment, else (Union scheme, goods, person not established in the Community) a Member
    State of dispatch. None when the person no longer qualifies. -/
def Relocation.newIdentification {α : Type} (r : Relocation α) (s : Scheme) : Option α :=
  if r.stillEligible then
    r.seat <|> r.fixedEstablishment <|> (if s = .union then r.dispatchFrom else none)
  else none

/-- Art. 57f(1) third and (2) third subparagraphs: the change applies from the day the seat,
    establishment or dispatch in the former Member State ends. -/
def Relocation.appliesFrom (ceasedOn _notifiedOn : Date) : Date := ceasedOn

/-- Art. 57f: the dispatch criterion does not exist in the import scheme. -/
theorem Relocation.no_dispatch_import {α : Type} (d : α) :
    (Relocation.mk true none none (some d)).newIdentification .importScheme = none := rfl

/-- Art. 57h(1) and (2): cessation, changes ending the right to the scheme, changes of information
    and change of the Member State of identification are notified by the tenth day of the next
    month. -/
def changeNoticeDue (event : Date) : Date :=
  let next := (⟨event.year, event.month, 1⟩ : Date).addMonths 1
  ⟨next.year, next.month, 10⟩

/-- Art. 57h: an event of 31 December is notified by 10 January. -/
example : changeNoticeDue ⟨2026, 12, 31⟩ = ⟨2027, 1, 10⟩ := by decide +kernel

/-- Art. 57h: the Member States to inform: both when the identification changes (Art. 57h(2)). -/
def changeNoticeTo {α : Type} (former : α) (new : Option α) : List α := former :: new.toList

/-! ## Exclusion, returns and payments (Arts. 58, 58c, 59, 59a, 60a, 61a, 61c, 62, 63 to 63b) -/

/-- Art. 58(1) and (5): the authority that may exclude a taxable person or delete an intermediary:
    only the Member State of identification, on any information including from others. -/
def mayExclude {α : Type} [DecidableEq α] (identification authority : α) : Bool :=
  decide (authority = identification)

/-- Art. 58(5): date from which the deletion of an intermediary, and the exclusion of those it
    represents, takes effect. Same rule as Art. 58(3) for the import scheme. -/
def intermediaryDeletionEffective (r : ExclusionReason) (sent : Date) : Date :=
  VATAdmin.exclusionEffective .importScheme r sent

/-- Art. 58(5)(b): persistent failure takes effect the day after the decision is sent, other grounds
    on the first day of the next month. -/
example : intermediaryDeletionEffective .persistentFailure ⟨2026, 5, 12⟩ = ⟨2026, 5, 13⟩ ∧
    intermediaryDeletionEffective .other ⟨2026, 5, 12⟩ = ⟨2026, 6, 1⟩ := by decide +kernel

/-- Art. 58(4): the import number survives exclusion only for the goods supplied before, and for
    at most two months (see `VATAdmin.iossNumberValidUntil`). -/
def iossNumberUsable (r : ExclusionReason) (effective suppliedOn importedOn : Date) : Bool :=
  decide (suppliedOn < effective) &&
    match VATAdmin.iossNumberValidUntil r effective with
    | some last => decide (importedOn ≤ last)
    | none => false

/-- Art. 58(4): not after persistent failure. -/
theorem iossNumberUsable_failure (e s i : Date) :
    iossNumberUsable .persistentFailure e s i = false := by
  simp [iossNumberUsable, VATAdmin.iossNumberValidUntil]

/-- Where a VAT obligation is discharged. -/
inductive Authority where
  | identification
  | consumption
  deriving DecidableEq, Repr

/-- Art. 58c: after exclusion from the non-Union or Union scheme, obligations arising after the
    effective date are discharged directly with the Member State of consumption. -/
def dischargeWith (excludedFrom : Option Date) (arisesOn : Date) : Authority :=
  match excludedFrom with
  | some d => if d < arisesOn then .consumption else .identification
  | none => .identification

/-- Art. 59(3) and (4): the returns to file for one period: one per scheme used, and one for each of
    the former and new Member States of identification when the change comes after the first day
    of the period. -/
def returnsForPeriod (schemesUsed : Nat) (identificationChangedOn : Option Date)
    (periodStart : Date) : Nat :=
  match identificationChangedOn with
  | some d => if periodStart < d then 2 * schemesUsed else schemesUsed
  | none => schemesUsed

/-- Art. 59(1): each return period is separate; Art. 59(2): when the scheme starts with the first
    supply (Art. 57d(1) second subparagraph), a separate return covers the calendar quarter of
    that supply. The result is the first month of that quarter. -/
def firstReturnQuarterStart (firstSupply : Date) : Date :=
  ⟨firstSupply.year, (firstSupply.month - 1) / 3 * 3 + 1, 1⟩

/-- Art. 59(2): a first supply on 20 May is reported in the second quarter. -/
example : firstReturnQuarterStart ⟨2026, 5, 20⟩ = ⟨2026, 4, 1⟩ := by decide

/-- Arts. 59 and 59a: what must be filed for a period. -/
inductive ReturnKind where
  | ordinary
  /-- Art. 59a: no supplies in any Member State and no corrections. -/
  | nil
  deriving DecidableEq, Repr

/-- Art. 59a: a return is always filed; it is a nil return without supplies or corrections. -/
def returnKind (supplies corrections : Nat) : ReturnKind :=
  if supplies = 0 ∧ corrections = 0 then .nil else .ordinary

/-- Arts. 60a and 63a: after the first reminder by the Member State of identification (on the tenth
    day following the due date, see `VATAdmin.reminderDate`), who acts. -/
inductive ReminderStep where
  /-- The first reminder, by electronic means; the other Member States are informed. -/
  | first
  /-- Any subsequent reminder and the assessment and collection of the VAT. -/
  | subsequent
  deriving DecidableEq, Repr

/-- Arts. 60a second and third paragraphs, and 63a first and third: the authority responsible. -/
def ReminderStep.authority : ReminderStep → Authority
  | .first => .identification
  | .subsequent => .consumption

/-- Art. 60a fourth paragraph: the late return always goes to the Member State of identification;
    Art. 63a third paragraph: the late payment goes to the Member State of consumption once that
    State has issued a reminder. -/
def lateGoesTo (isPayment consumptionReminded : Bool) : Authority :=
  if isPayment && consumptionReminded then .consumption else .identification

/-- Art. 60a: whatever reminders were issued, the return is filed in the same place. -/
theorem lateReturn_always_identification (b : Bool) : lateGoesTo false b = .identification := by
  cases b <;> rfl

/-- Art. 61a(1) and (2): events after which a final return is due. -/
inductive FinalEvent where
  /-- (1)(a) -/ | cessation
  /-- (1)(b) and (2)(a) -/ | exclusionOrDeletion
  /-- (1)(c) and (2)(b) -/ | changeOfIdentification
  deriving DecidableEq, Repr

/-- Art. 61a: the final return, late earlier returns and their payments go to the Member State of
    identification at the time of the event; corrections after the final return go directly to
    the Member State of consumption. -/
def finalReturnAuthority (_ : FinalEvent) (correctionAfterFinal : Bool) : Authority :=
  if correctionAfterFinal then .consumption else .identification

/-- Art. 61c: a Member State of identification outside the euro may have the returns made out in its
    currency; the choice then applies to all users of the special schemes. `choices` lists the
    currency asked from each user. -/
def currencyChoiceValid (euroMember : Bool) (national : String) (choices : List String) : Bool :=
  if euroMember then choices.all (· == "EUR")
  else choices.all (· == national) || choices.all (· == "EUR")

/-- Art. 61c: a mix of currencies is not allowed. -/
example : currencyChoiceValid false "SEK" ["SEK", "EUR"] = false := by decide

/-- Art. 62: a payment under Arts. 367, 369i or 369v of the Directive. -/
structure SchemePayment where
  /-- Reference number of the return that it names. -/
  returnRef : Nat
  amountCents : Nat
  deriving DecidableEq, Repr

/-- Art. 62 second paragraph: what has been paid for a given return: only the payments that refer to
    it; no allocation to another return. -/
def paidFor (ref : Nat) (ps : List SchemePayment) : Nat :=
  ((ps.filter (·.returnRef == ref)).map (·.amountCents)).sum

/-- Art. 62: a payment made for another return changes nothing. -/
theorem paidFor_other (ref : Nat) (p : SchemePayment) (ps : List SchemePayment)
    (h : p.returnRef ≠ ref) : paidFor ref (p :: ps) = paidFor ref ps := by
  simp [paidFor, h]

/-- Art. 63 first paragraph: overpayment reimbursed directly by the Member State of identification. -/
def overpayment (due : Nat) (ref : Nat) (ps : List SchemePayment) : Nat := paidFor ref ps - due

/-- Art. 63 second and third paragraphs: a return found incorrect after the amount was distributed.
    The Member State of consumption reimburses its part; for periods up to the last of 2018 the
    Member State of identification reimburses the relevant portion of the amount it had retained
    (Art. 46(3) of Reg 904/2010). Result: (identification, consumption). -/
def reimbursementAfterDistribution (overpaid retainedPortion periodYear : Nat) : Nat × Nat :=
  if periodYear ≤ 2018 then (min retainedPortion overpaid, overpaid - min retainedPortion overpaid)
  else (0, overpaid)

/-- Art. 63: the two shares always add up to the overpayment. -/
theorem reimbursement_total (o r y : Nat) :
    (reimbursementAfterDistribution o r y).1 + (reimbursementAfterDistribution o r y).2 = o := by
  unfold reimbursementAfterDistribution
  split <;> simp <;> omega

/-- Art. 63b: interest, penalties and other charges for missing, late or wrong returns or late
    payment are assessed by, and paid to, the Member State of consumption. -/
def penaltiesAuthority : Authority := .consumption

/-! ## Records of the special schemes and import VAT (Arts. 63c and 63d) -/

/-- Art. 63c: items of the records. -/
inductive RecordItem where
  | memberStateOfConsumption | descriptionAndQuantity | dateOfSupply | taxableAmountAndCurrency
  | laterIncreaseOrReduction | rate | vatPayableAndCurrency | paymentsReceived
  | paymentsOnAccount | invoiceInformation | placeInformation | proofOfReturns
  | orderNumber | consignmentNumber
  deriving DecidableEq, Repr

/-- Art. 63c(1)(a) to (l): records of the non-Union and Union schemes. -/
def recordsUnion : List RecordItem :=
  [.memberStateOfConsumption, .descriptionAndQuantity, .dateOfSupply, .taxableAmountAndCurrency,
   .laterIncreaseOrReduction, .rate, .vatPayableAndCurrency, .paymentsReceived, .paymentsOnAccount,
   .invoiceInformation, .placeInformation, .proofOfReturns]

/-- Art. 63c(2)(a) to (m): records of the import scheme. The consignment number is needed only when
    the taxable person is directly involved in the delivery. -/
def recordsImport (involvedInDelivery : Bool) : List RecordItem :=
  [.memberStateOfConsumption, .descriptionAndQuantity, .dateOfSupply, .taxableAmountAndCurrency,
   .laterIncreaseOrReduction, .rate, .vatPayableAndCurrency, .paymentsReceived,
   .invoiceInformation, .placeInformation, .proofOfReturns, .orderNumber]
  ++ (if involvedInDelivery then [.consignmentNumber] else [])

/-- Art. 63c: records required under each scheme. -/
def requiredRecords (s : Scheme) (involvedInDelivery : Bool) : List RecordItem :=
  if s = .importScheme then recordsImport involvedInDelivery else recordsUnion

/-- Art. 63c(1) and (2): twelve and thirteen points. -/
example : recordsUnion.length = 12 ∧ (recordsImport true).length = 13 := by decide

/-- Art. 63c(1)(i): payments on account are recorded only outside the import scheme. -/
theorem no_payments_on_account_import (b : Bool) :
    (recordsImport b).contains .paymentsOnAccount = false := by cases b <;> decide

/-- Art. 63c(3): the Member State of identification reminds the person who has not submitted the
    requested records within 20 days of the date of the request. -/
def recordsReminderDue (requested today : Date) (submitted : Bool) : Bool :=
  !submitted && decide (requested.addDays 20 < today)

/-- Art. 63d first paragraph: the monthly payment of import VAT (Arts. 369y to 369zb of the
    Directive) may be subject to the conditions for deferment of customs duty (Reg 952/2013).
    Second paragraph: "presenting the goods to customs on behalf of the person for whom they are
    destined" may be regarded as fulfilled by a declaration of intent to use the arrangements and
    to collect the VAT. -/
def importArrangementsOpen (stateRequiresDefermentConditions defermentConditionsMet
    declaresIntentAndCollection stateAcceptsDeclaration actsOnBehalf : Bool) : Bool :=
  (!stateRequiresDefermentConditions || defermentConditionsMet) &&
    (actsOnBehalf || (stateAcceptsDeclaration && declaresIntentAndCollection))

/-! ## Entry into force (Art. 65) -/

/-- Art. 65: general date of application. -/
def appliesFrom : Date := ⟨2011, 7, 1⟩

/-- Art. 65 second paragraph: provisions with their own dates: (provision, from, until). -/
def specialDates : List (String × Option Date × Option Date) :=
  [("Article 3(a)", some ⟨2013, 1, 1⟩, none),
   ("Article 11(2)(b)", some ⟨2013, 1, 1⟩, none),
   ("Article 23(1)", some ⟨2013, 1, 1⟩, none),
   ("Article 24(1)", some ⟨2013, 1, 1⟩, none),
   ("Article 3(b)", some ⟨2015, 1, 1⟩, none),
   ("Article 11(2)(c)", none, some ⟨2014, 12, 31⟩)]

/-- Arts. 3 and 65: the dates of Art. 3 are the same in both articles. -/
example : OutsideService.longTermHire.appliesFrom = ⟨2013, 1, 1⟩ ∧
    OutsideService.art58.appliesFrom = ⟨2015, 1, 1⟩ ∧
    OutsideService.art59.appliesFrom = appliesFrom := by decide

end EuLaw.Tax.VATImplementing
