import EuLawLean.CivilJustice.Jurisdiction
import EuLawLean.Time.Calendar

/-!
# Regulation (EC) No 593/2008 (Rome I): the law applicable to contractual obligations

Source: Regulation (EC) No 593/2008 of the European Parliament and of the Council of 17 June 2008
on the law applicable to contractual obligations (Rome I), OJ L 177, 4.7.2008, p. 6, ELI
<http://data.europa.eu/eli/reg/2008/593/oj>. Text used: the consolidated version
02008R0593-20080724 retrieved from CELLAR on 11 December 2026
(<http://publications.europa.eu/resource/celex/02008R0593-20080724>), the only consolidated
version. It incorporates the corrigendum of OJ L 309, 24.11.2009, p. 87, which made Art. 28 read
"concluded as from 17 December 2009". CELLAR has no later consolidated version, so no amending
act is recorded. The directives referred to in Art. 1(2)(j), Art. 4(1)(h), Art. 6(4) and Art. 7
are read as concepts here; their current versions are not modelled.

Territorial application (recitals 44 to 46 of the original text 32008R0593): Ireland takes
part; Denmark is not bound (Art. 1(4): "Member State" means the Member States to which the
Regulation applies, except in Art. 3(4) and Art. 7, where it means all of them). Danish courts
still apply the 1980 Rome Convention, which the Regulation replaces only in the other Member
States (Art. 24). The United Kingdom, which did not take part in the adoption (recital 45), is a
third State today and is treated as such.

## What is modelled

A decision procedure `applicableLaw` returning, for a contract before a given forum, the law
that governs it and the protective overlays that the Regulation keeps alongside a chosen law:

1. Gates: the forum must be bound (Art. 1(4), recital 46), the matter in scope (Art. 1(1) to
   (3)), the contract concluded as from 17 December 2009 (Art. 28; C-135/15 Nikiforidis for
   contracts varied into a new contract).
2. Specific contracts first, as Art. 4(1) is "without prejudice to Articles 5 to 8": carriage
   (Art. 5), insurance within Art. 7(1) (Art. 7(2) and (3)), consumer contracts (Art. 6(1) to
   (4), "without prejudice to Articles 5 and 7"), individual employment contracts (Art. 8).
3. Otherwise freedom of choice (Art. 3(1)) and, failing a choice, Art. 4: the eight contract
   types of Art. 4(1), characteristic performance for other or mixed contracts (Art. 4(2)), the
   escape clause (Art. 4(3)) and the closest connection (Art. 4(4)).
4. Overlays on a chosen law: mandatory rules of the country of a purely domestic situation
   (Art. 3(3)), mandatory Union law for Union-internal situations (Art. 3(4)), the protection
   floor of the consumer (Art. 6(2)) and of the employee (Art. 8(1)).

Also: universal application (Art. 2), overriding mandatory provisions (Art. 9, with
C-135/15 Nikiforidis), consent and material validity (Art. 10), formal validity (Art. 11),
the matters governed by the applicable law (Art. 12), incapacity (Art. 13), assignment and
subrogation (Arts. 14 and 15), multiple liability (Art. 16), set-off (Art. 17), habitual
residence (Art. 19), exclusion of renvoi (Art. 20), public policy (Art. 21), application in
time and entry into force (Arts. 28 and 29).

## Case law

* C-135/15 Nikiforidis (Grand Chamber, 18 October 2016), operative part: (1) under Art. 28 a
  contractual relationship that came into being before 17 December 2009 falls within the
  Regulation only in so far as a variation agreed on or after that date is so substantial that a
  new contract must be regarded as concluded on or after that date; (2) Art. 9(3) precludes
  overriding mandatory provisions of States other than the forum and the place of performance
  from being applied as legal rules, but they may be taken into account as matters of fact where
  the applicable national law so provides.
* Predecessor case law on the 1980 Rome Convention (not on Rome I): C-133/08 ICF
  (6 October 2009), operative part, point 3: under Art. 4(5) of the Convention the court
  disregards the presumptions where the contract is more closely connected with another country;
  C-64/12 Schlecker (12 September 2013), operative part: under Art. 6(2) of the Convention the
  law of the country of the habitual workplace may be disregarded even where the work is carried
  out there habitually, for a long period and without interruption, if the contract is more
  closely connected with another country. Rome I carries both escape clauses forward (Art. 4(3)
  with the added word "manifestly"; Art. 8(4) without it).

## Assumptions

* Art. 3(1)-(5): one law governs the whole contract. `choice` and `otherElements` describe the
  original position. An optional later agreement can select a law even if the original law was
  determined objectively. Its existence and validity under Arts. 10, 11 and 13 are factual
  inputs distinct from the original contract's formal validity. The new choice is tested with
  the relevant elements at its own date. An unsuccessful attempt to choose a different law is
  assumed to leave any earlier agreement in place, absent a separate revocation.
  [Rome I, Art. 3](https://eur-lex.europa.eu/eli/reg/2008/593/2008-07-24/eng#art_3).
* The assessment date tests whether the parties have already agreed the change. It is not the
  date on which a claim accrued. The intended temporal reach of the agreement between the
  parties and the treatment of partial choices are outside the model. The same contract retains
  its date of conclusion and original Art. 6 facts.
  [AY v Liechtensteinische Landesbank, C-279/24, paras. 32 to 39](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62024CJ0279).
* Habitual residences (Art. 19), the places of Art. 5, the location of the risk (Art. 7(6)), the
  habitual workplace (Art. 8(2)) and the connections of the escape clauses are inputs, taken at
  the time of conclusion of the contract (Art. 19(3)).
* An escape clause naming the country already designated changes nothing.
* Art. 4(1)(g): when the place of the auction cannot be determined, the sale is treated as a
  sale of goods under point (a) (the law of the seller), the auction being a sale of goods.
* Art. 5(2): a choice of a law outside the list of the second subparagraph is treated as no
  choice.
* Art. 6: "directing" activities and "within the scope of such activities" are inputs.
  Contracts of carriage reach Art. 5 before Art. 6 (Art. 6(1) "without prejudice to
  Articles 5 and 7", Art. 6(4)(b)); a package travel contract is entered as a general contract.
* Art. 7: one risk situation per contract (the splitting rule of Art. 7(5) is not modelled);
  for Art. 7(3)(e) the input lists the distinct Member States where the risks are situated.
* Art. 6(2) and Art. 8(1) are modelled as a floor: the consumer or employee keeps at least the
  protection of the mandatory rules of the objectively applicable law. The level of protection of
  each law is an abstract input (`level : Country -> Nat`), the comparison being for the court.
* Art. 7(3): a choice of a law outside points (a) to (e) is treated as no choice, so the law of
  the Member State where the risk is situated applies.
* Art. 3(3) and (4) can apply together: a purely domestic situation in a Member State with a
  third-State law chosen keeps both the domestic mandatory rules and mandatory Union law.
* Art. 11(5): the situs requirements of form are cumulative with Art. 11(1) to (4).
* Art. 17: `setOffLaw` takes the law agreed by the parties for set-off, if any (the Article
  applies only where the right to set-off is not agreed).

Not modelled: partial choice under Art. 3(1), Art. 7(3) second subparagraph, Art. 7(4) and (5) (compulsory
insurance, risks in several Member States), Art. 18 (burden of proof), Art. 22 (States with
several legal systems), Arts. 23, 25 and 26 (other Union law, existing conventions), Art. 27
(review). No proposal to amend the Regulation is modelled.
-/

namespace EuLaw.CivilJustice.RomeI

open EuLaw.Time

/-- Countries, reusing the type of the Brussels Ia model (the 27 Member States and some third
    States). Under Art. 2 any of them can supply the applicable law. -/
abbrev Country := EuLaw.CivilJustice.BrusselsIa.Country

open EuLaw.CivilJustice.BrusselsIa.Country

/-- Art. 1(4) second sentence: in Art. 3(4) and Art. 7 "Member State" means all the Member
    States, Denmark included. -/
def euMS (c : Country) : Bool := c.isMS

/-- Art. 1(4) first sentence, recitals 44 to 46: the Member States bound by the Regulation, all
    except Denmark. -/
def bound (c : Country) : Bool := c.isMS && c != DK

/-! ## Scope (Art. 1) and application in time (Arts. 28 and 29) -/

/-- The subject matter, Art. 1(1) to (3). -/
inductive Matter where
  /-- Art. 1(1): contractual obligations in civil and commercial matters. -/
  | contractual
  /-- Art. 1(1) second sentence: revenue, customs or administrative matters. -/
  | revenueCustomsAdministrative
  /-- Art. 1(2)(a): status or legal capacity of natural persons (without prejudice to Art. 13). -/
  | statusCapacity
  /-- Art. 1(2)(b): obligations arising out of family relationships, including maintenance. -/
  | family
  /-- Art. 1(2)(c): matrimonial and comparable property regimes, wills and succession. -/
  | propertyRegimesSuccession
  /-- Art. 1(2)(d): bills of exchange, cheques, promissory notes, negotiable instruments. -/
  | negotiableInstruments
  /-- Art. 1(2)(e): arbitration agreements and agreements on the choice of court. -/
  | arbitrationOrChoiceOfCourt
  /-- Art. 1(2)(f): questions governed by the law of companies and other bodies. -/
  | companyLaw
  /-- Art. 1(2)(g): whether an agent or organ can bind a principal or company to a third party. -/
  | agencyAuthority
  /-- Art. 1(2)(h): constitution of trusts and relations between settlor, trustee, beneficiary. -/
  | trusts
  /-- Art. 1(2)(i): obligations arising out of dealings prior to the conclusion of a contract. -/
  | preContractual
  /-- Art. 1(2)(j): group insurance by organisations other than life assurance undertakings. -/
  | occupationalSchemes
  /-- Art. 1(3): evidence and procedure (without prejudice to Art. 18). -/
  | evidenceProcedure
  deriving DecidableEq, Repr

/-- Art. 1(1) to (3): only contractual obligations in civil and commercial matters that are not
    excluded, and only in situations involving a conflict of laws. -/
def inScope (m : Matter) (conflictOfLaws : Bool) : Bool :=
  conflictOfLaws && m == .contractual

/-- Arts. 28 and 29: the date from which the Regulation applies, 17 December 2009. -/
def applicationStart : Date := ⟨2009, 12, 17⟩

/-- Art. 28 (as corrected, OJ L 309, 24.11.2009): the Regulation applies to contracts concluded
    as from 17 December 2009, that day included. Under C-135/15 Nikiforidis the date is that of
    the new contract when an older relationship was varied by mutual agreement so substantially
    that a new contract must be regarded as concluded. -/
def inTime (concluded : Date) : Bool := decide (applicationStart ≤ concluded)

/-- Art. 29: entry into force on the 20th day following publication in the Official Journal
    (OJ L 177, 4 July 2008). -/
def entryIntoForce : Date := Date.addDays ⟨2008, 7, 4⟩ 20

/-- Art. 29 second paragraph: Art. 26 (notification of existing conventions) applies from
    17 June 2009, before the rest of the Regulation. -/
def art26Start : Date := ⟨2009, 6, 17⟩

/-! ## Habitual residence (Art. 19) -/

/-- A party, for the purposes of Art. 19. -/
inductive Party where
  /-- Art. 19(1) first subparagraph: a company or other body; habitual residence at its place
      of central administration. -/
  | body (centralAdministration : Country)
  /-- Art. 19(1) second subparagraph: a natural person acting in the course of business;
      habitual residence at the principal place of business. -/
  | trader (principalPlaceOfBusiness : Country)
  /-- A natural person not acting in the course of business: Art. 19 does not define the
      habitual residence, which is an input. -/
  | individual (residence : Country)
  deriving DecidableEq, Repr

/-- Art. 19: habitual residence. Under Art. 19(2) the place of a branch, agency or other
    establishment through which the contract is concluded, or which is responsible for
    performance, prevails. Art. 19(3): taken at the time of conclusion (the inputs are). -/
def habitualResidence (p : Party) (branch : Option Country := none) : Country :=
  match branch with
  | some b => b
  | none =>
    match p with
    | .body c => c
    | .trader c => c
    | .individual c => c

/-! ## Art. 4: the law applicable in the absence of choice -/

/-- The contract types of Art. 4(1)(a) to (h), each with its connecting factor. -/
inductive Art4Point where
  /-- Art. 4(1)(a): sale of goods; habitual residence of the seller. -/
  | saleOfGoods (seller : Country)
  /-- Art. 4(1)(b): provision of services; habitual residence of the service provider. -/
  | services (provider : Country)
  /-- Art. 4(1)(c): right in rem in immovable property; country where it is situated. -/
  | rightInRem (situs : Country)
  /-- Art. 4(1)(c) and (d): tenancy of immovable property, with the facts for point (d). -/
  | tenancy (situs landlord tenant : Country) (months : Nat)
      (temporaryPrivateUse tenantNatural : Bool)
  /-- Art. 4(1)(e): franchise; habitual residence of the franchisee. -/
  | franchise (franchisee : Country)
  /-- Art. 4(1)(f): distribution; habitual residence of the distributor. -/
  | distribution (distributor : Country)
  /-- Art. 4(1)(g): sale of goods by auction; place of the auction if it can be determined
      (otherwise point (a), see the assumptions). -/
  | auction (place : Option Country) (seller : Country)
  /-- Art. 4(1)(h): contract concluded within a multilateral system governed by a single law. -/
  | multilateralSystem (systemLaw : Country)
  deriving DecidableEq, Repr

/-- Art. 4(1)(d): a tenancy for temporary private use of at most six consecutive months, with a
    tenant who is a natural person habitually resident in the landlord's country. -/
def shortTenancy (landlord tenant : Country) (months : Nat)
    (temporaryPrivateUse tenantNatural : Bool) : Bool :=
  temporaryPrivateUse && tenantNatural && months ≤ 6 && landlord == tenant

/-- Art. 4(1)(a) to (h): the law designated by each point. -/
def Art4Point.law : Art4Point → Country
  | .saleOfGoods s => s
  | .services p => p
  | .rightInRem s => s
  | .tenancy situs landlord tenant months priv nat =>
      if shortTenancy landlord tenant months priv nat then landlord else situs
  | .franchise f => f
  | .distribution d => d
  | .auction place seller => place.getD seller
  | .multilateralSystem l => l

/-- The facts that Art. 4 needs. -/
structure Art4Facts where
  /-- Art. 4(1) and (2): the points of Art. 4(1) that cover the elements of the contract. -/
  points : List Art4Point := []
  /-- Art. 4(2): habitual residence of the party effecting the characteristic performance,
      `none` if it cannot be identified. -/
  characteristicPerformer : Option Country := none
  /-- Art. 4(3): a country with which the contract is manifestly more closely connected. -/
  manifestlyCloser : Option Country := none
  /-- Art. 4(4): the country with which the contract is most closely connected. -/
  closest : Country
  deriving DecidableEq, Repr

/-- The provision of Arts. 3 to 8 on which the applicable law is designated. -/
inductive Basis where
  /-- Art. 3(1) (also Arts. 5(2), 6(2), 7(2), 7(3) and 8(1)): the law chosen by the parties. -/
  | choice
  /-- Art. 4(1): the point that covers the contract. -/
  | art4_1 (p : Art4Point)
  /-- Art. 4(2): characteristic performance. -/
  | art4_2
  /-- Art. 4(3): escape clause, manifestly closer connection. -/
  | art4_3
  /-- Art. 4(4): closest connection. -/
  | art4_4
  /-- Art. 5(1) first sentence: the carrier's habitual residence. -/
  | art5_1Carrier
  /-- Art. 5(1) second sentence: the agreed place of delivery. -/
  | art5_1Delivery
  /-- Art. 5(2) first subparagraph, first sentence: the passenger's habitual residence. -/
  | art5_2Passenger
  /-- Art. 5(2) first subparagraph, second sentence: the carrier's habitual residence. -/
  | art5_2Carrier
  /-- Art. 5(3): escape clause for carriage. -/
  | art5_3
  /-- Art. 6(1): the consumer's habitual residence. -/
  | art6_1
  /-- Art. 7(2) second subparagraph: the insurer's habitual residence. -/
  | art7_2Insurer
  /-- Art. 7(2) second subparagraph, second sentence: escape clause for large risks. -/
  | art7_2Escape
  /-- Art. 7(3) third subparagraph: the Member State where the risk is situated. -/
  | art7_3Risk
  /-- Art. 8(2): the country in or from which the employee habitually works. -/
  | art8_2
  /-- Art. 8(3): the engaging place of business. -/
  | art8_3
  /-- Art. 8(4): closer connection. -/
  | art8_4
  deriving DecidableEq, Repr

/-- Art. 4(1) and (2): the law before the escape clause, `none` when neither paragraph
    determines it. Exactly one covering point gives Art. 4(1); no point, or several points,
    gives Art. 4(2). -/
def art4Base (f : Art4Facts) : Option (Country × Basis) :=
  match f.points with
  | [p] => some (p.law, .art4_1 p)
  | _ => f.characteristicPerformer.map fun c => (c, .art4_2)

/-- Helper for Arts. 4(3), 5(3), 7(2) and 8(4): an escape clause naming another country
    displaces the designated law. -/
def escape (closer : Option Country) (tag : Basis) (base : Country × Basis) : Country × Basis :=
  match closer with
  | some d => if d == base.1 then base else (d, tag)
  | none => base

/-- Art. 4: the law applicable in the absence of choice, with Art. 4(3) applied to the result of
    paragraphs 1 and 2 and Art. 4(4) when they determine nothing. -/
def art4 (f : Art4Facts) : Country × Basis :=
  match art4Base f with
  | some b => escape f.manifestlyCloser .art4_3 b
  | none => (f.closest, .art4_4)

/-! ## Result of the designation -/

/-- The outcome of Chapter II (Arts. 3 to 8): the governing law, its basis, and the overlays. -/
structure Result where
  /-- The governing law (Art. 20: its substantive rules only). -/
  law : Country
  /-- The provision that designates it. -/
  basis : Basis
  /-- Arts. 6(2) and 8(1): a law whose protective mandatory provisions the weaker party keeps. -/
  floor : Option Country := none
  /-- Art. 3(3): the country of a purely domestic situation, whose mandatory provisions apply. -/
  domesticMandatory : Option Country := none
  /-- Art. 3(4): mandatory provisions of Union law apply despite the choice of a third-State
      law. -/
  unionMandatory : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 3(1) and 4: the general rule, a chosen law or else Art. 4. -/
def generalRule (choice : Option Country) (f : Art4Facts) : Result :=
  match choice with
  | some c => { law := c, basis := .choice }
  | none => let r := art4 f; { law := r.1, basis := r.2 }

/-! ## Contracts of carriage (Art. 5) -/

/-- The facts of a contract for the carriage of goods, Art. 5(1). -/
structure GoodsCarriage where
  /-- Habitual residence of the carrier. -/
  carrier : Country
  /-- Place of receipt. -/
  receipt : Country
  /-- Place of delivery as agreed by the parties. -/
  delivery : Country
  /-- Habitual residence of the consignor. -/
  consignor : Country
  /-- Art. 5(3): a manifestly more closely connected country. -/
  manifestlyCloser : Option Country := none
  deriving DecidableEq, Repr

/-- Art. 5(1) and (3): carriage of goods without choice. The carrier's law applies if the place
    of receipt, the place of delivery or the consignor's residence is also there; otherwise the
    agreed place of delivery. -/
def goodsCarriageNoChoice (g : GoodsCarriage) : Country × Basis :=
  let base :=
    if g.receipt == g.carrier || g.delivery == g.carrier || g.consignor == g.carrier then
      (g.carrier, Basis.art5_1Carrier)
    else (g.delivery, Basis.art5_1Delivery)
  escape g.manifestlyCloser .art5_3 base

/-- Art. 5(1): any law may be chosen under Art. 3 for the carriage of goods. -/
def goodsCarriageRule (choice : Option Country) (g : GoodsCarriage) : Result :=
  match choice with
  | some c => { law := c, basis := .choice }
  | none => let r := goodsCarriageNoChoice g; { law := r.1, basis := r.2 }

/-- The facts of a contract for the carriage of passengers, Art. 5(2). -/
structure PassengerCarriage where
  /-- Habitual residence of the passenger. -/
  passenger : Country
  /-- Habitual residence of the carrier. -/
  carrier : Country
  /-- Place of central administration of the carrier. -/
  carrierCentralAdministration : Country
  /-- Place of departure. -/
  departure : Country
  /-- Place of destination. -/
  destination : Country
  /-- Art. 5(3): a manifestly more closely connected country. -/
  manifestlyCloser : Option Country := none
  deriving DecidableEq, Repr

/-- Art. 5(2) second subparagraph, points (a) to (e): the laws that may be chosen. -/
def PassengerCarriage.choosable (p : PassengerCarriage) (c : Country) : Bool :=
  [p.passenger, p.carrier, p.carrierCentralAdministration, p.departure, p.destination].contains c

/-- Art. 5(2) first subparagraph and Art. 5(3): passenger carriage without choice. -/
def passengerCarriageNoChoice (p : PassengerCarriage) : Country × Basis :=
  let base :=
    if p.departure == p.passenger || p.destination == p.passenger then
      (p.passenger, Basis.art5_2Passenger)
    else (p.carrier, Basis.art5_2Carrier)
  escape p.manifestlyCloser .art5_3 base

/-- Art. 5(2): a choice is effective only among the laws of the second subparagraph. -/
def passengerCarriageRule (choice : Option Country) (p : PassengerCarriage) : Result :=
  match choice with
  | some c =>
    if p.choosable c then { law := c, basis := .choice }
    else let r := passengerCarriageNoChoice p; { law := r.1, basis := r.2 }
  | none => let r := passengerCarriageNoChoice p; { law := r.1, basis := r.2 }

/-! ## Consumer contracts (Art. 6) -/

/-- The contracts that Art. 6(4) takes out of Art. 6(1) and (2). -/
inductive Art6Exclusion where
  /-- Art. 6(4)(a): services supplied to the consumer exclusively outside his country. -/
  | servicesExclusivelyAbroad
  /-- Art. 6(4)(b): carriage other than package travel. -/
  | carriage
  /-- Art. 6(4)(c): rights in rem or tenancies of immovable property other than timeshare. -/
  | immovable
  /-- Art. 6(4)(d): financial instruments, public offers, take-over bids, units in collective
      investment undertakings (unless a financial service). -/
  | financialInstruments
  /-- Art. 6(4)(e): contracts within a multilateral system of Art. 4(1)(h). -/
  | multilateralSystem
  deriving DecidableEq, Repr

/-- The facts of a consumer contract, Art. 6(1). -/
structure ConsumerFacts where
  /-- Habitual residence of the consumer. -/
  consumer : Country
  /-- Art. 6(1)(a): the professional pursues activities in that country. -/
  pursuesThere : Bool := false
  /-- Art. 6(1)(b): the professional directs activities to that country, by any means. -/
  directsThere : Bool := false
  /-- Art. 6(1), last words: the contract falls within the scope of those activities. -/
  withinActivities : Bool := true
  /-- Art. 6(4): an excluded contract, if any. -/
  exclusion : Option Art6Exclusion := none
  deriving DecidableEq, Repr

/-- Art. 6(1) and (4): the consumer is protected by Art. 6. -/
def ConsumerFacts.isProtected (k : ConsumerFacts) : Bool :=
  (k.pursuesThere || k.directsThere) && k.withinActivities && k.exclusion.isNone

/-- Art. 6: for a protected consumer the law of the habitual residence applies, and a chosen law
    keeps it as a floor (Art. 6(2)); otherwise Arts. 3 and 4 (Art. 6(3) and (4)). -/
def consumerRule (choice : Option Country) (k : ConsumerFacts) (f : Art4Facts) : Result :=
  if k.isProtected then
    match choice with
    | some c => { law := c, basis := .choice, floor := some k.consumer }
    | none => { law := k.consumer, basis := .art6_1 }
  else generalRule choice f

/-! ## Insurance contracts (Art. 7) -/

/-- The facts of an insurance contract, Art. 7. -/
structure InsuranceFacts where
  /-- Art. 7(1): reinsurance contracts are outside Art. 7. -/
  reinsurance : Bool := false
  /-- Art. 7(2): a large risk (Art. 5(d) of Directive 73/239/EEC). -/
  largeRisk : Bool := false
  /-- Art. 7(2): habitual residence of the insurer. -/
  insurer : Country
  /-- Art. 7(6): the country where the risk is situated. -/
  riskSituated : Country
  /-- Art. 7(3)(b): habitual residence of the policy holder. -/
  policyHolder : Country
  /-- Art. 7(3)(c): life assurance. -/
  life : Bool := false
  /-- Art. 7(3)(c): nationality of the policy holder. -/
  policyHolderNationality : Option Country := none
  /-- Art. 7(3)(d): the Member State to whose territory the insured events are limited. -/
  eventsLimitedTo : Option Country := none
  /-- Art. 7(3)(e): for a policy holder in commercial, industrial or liberal activity, the
      distinct Member States where its two or more business risks are situated. -/
  businessRisksIn : List Country := []
  /-- Art. 7(2) second subparagraph: a manifestly more closely connected country. -/
  manifestlyCloser : Option Country := none
  /-- Outside Art. 7, Arts. 3 and 4 apply. -/
  otherwise : Art4Facts
  deriving DecidableEq, Repr

/-- Art. 7(1): Art. 7 covers large risks wherever situated and other risks situated in a
    Member State (all Member States, Art. 1(4)), but not reinsurance. -/
def InsuranceFacts.underArt7 (i : InsuranceFacts) : Bool :=
  !i.reinsurance && (i.largeRisk || euMS i.riskSituated)

/-- Art. 7(3) first subparagraph, points (a) to (e): the laws that may be chosen for a contract
    not covering a large risk. -/
def InsuranceFacts.choosable (i : InsuranceFacts) (c : Country) : Bool :=
  (euMS c && c == i.riskSituated)
  || c == i.policyHolder
  || (i.life && euMS c && i.policyHolderNationality == some c)
  || (euMS c && c != i.riskSituated && i.eventsLimitedTo == some c)
  || (2 ≤ i.businessRisksIn.length && (i.businessRisksIn.contains c && euMS c))

/-- Art. 7(2) and (3): the law of an insurance contract within Art. 7(1). Large risks: free
    choice, else the insurer's residence subject to the escape clause. Other risks: a choice
    among Art. 7(3)(a) to (e), else the Member State where the risk is situated. -/
def insuranceRule (choice : Option Country) (i : InsuranceFacts) : Result :=
  if i.largeRisk then
    match choice with
    | some c => { law := c, basis := .choice }
    | none =>
      let r := escape i.manifestlyCloser .art7_2Escape (i.insurer, .art7_2Insurer)
      { law := r.1, basis := r.2 }
  else
    match choice with
    | some c =>
      if i.choosable c then { law := c, basis := .choice }
      else { law := i.riskSituated, basis := .art7_3Risk }
    | none => { law := i.riskSituated, basis := .art7_3Risk }

/-! ## Individual employment contracts (Art. 8) -/

/-- The facts of an individual employment contract, Art. 8. -/
structure EmploymentFacts where
  /-- Art. 8(2): the country in which, or failing that from which, the employee habitually
      works; a temporary posting abroad does not change it. `none` if it cannot be determined. -/
  habitualWork : Option Country
  /-- Art. 8(3): the place of business through which the employee was engaged. -/
  engagingPlace : Country
  /-- Art. 8(4): a more closely connected country (no "manifestly", cf. C-64/12 Schlecker on
      the Rome Convention). -/
  closer : Option Country := none
  deriving DecidableEq, Repr

/-- Art. 8(2) to (4): the law applicable in the absence of choice. -/
def employmentObjective (e : EmploymentFacts) : Country × Basis :=
  let base := match e.habitualWork with
    | some w => (w, Basis.art8_2)
    | none => (e.engagingPlace, Basis.art8_3)
  escape e.closer .art8_4 base

/-- Art. 8(1): a chosen law governs, but the employee keeps the protection of the mandatory
    provisions of the law under Art. 8(2) to (4). -/
def employmentRule (choice : Option Country) (e : EmploymentFacts) : Result :=
  let o := employmentObjective e
  match choice with
  | some c => { law := c, basis := .choice, floor := some o.1 }
  | none => { law := o.1, basis := o.2 }

/-! ## The contract and the whole procedure -/

/-- The type of contract, which selects the rule of Chapter II (Arts. 4 to 8). -/
inductive Kind where
  /-- Arts. 3 and 4 (and Art. 6 for a consumer): any contract not listed below. -/
  | general (f : Art4Facts)
  /-- Art. 5(1): carriage of goods. -/
  | goodsCarriage (g : GoodsCarriage)
  /-- Art. 5(2): carriage of passengers. -/
  | passengerCarriage (p : PassengerCarriage)
  /-- Art. 7: insurance. -/
  | insurance (i : InsuranceFacts)
  /-- Art. 8: individual employment contract. -/
  | employment (e : EmploymentFacts)
  deriving DecidableEq, Repr

/-- A contract before a court, with the facts that Arts. 1, 3 to 8 and 28 need. -/
structure Contract where
  /-- The forum State (Art. 1(4): only courts of a bound Member State apply the Regulation). -/
  forum : Country
  /-- Art. 1: the subject matter. -/
  matter : Matter := .contractual
  /-- Art. 1(1): the situation involves a conflict of laws. -/
  conflictOfLaws : Bool := true
  /-- Art. 28: date of conclusion (of the new contract, C-135/15 Nikiforidis). -/
  concluded : Date
  /-- Art. 3(1): the law chosen expressly or clearly demonstrated, if any. -/
  choice : Option Country := none
  /-- Art. 3(3) and (4): the countries where all other elements relevant to the situation are
      located at the time of the choice. -/
  otherElements : List Country := []
  /-- The type of contract. -/
  contractType : Kind
  /-- Art. 6(1): the facts making it a consumer contract, if it is one. -/
  consumer : Option ConsumerFacts := none
  deriving DecidableEq, Repr

/-- Art. 3(3): all other elements are located in a single country other than that of the chosen
    law; that country's non-derogable provisions apply. -/
def domesticCountry (chosen : Country) (others : List Country) : Option Country :=
  match others with
  | [] => none
  | x :: xs => if xs.all (· == x) && x != chosen then some x else none

/-- Art. 3(4): all other elements are located in one or more Member States (all of them,
    Art. 1(4)) and a third-State law is chosen; mandatory Union law applies. -/
def unionInternal (chosen : Country) (others : List Country) : Bool :=
  !others.isEmpty && others.all euMS && !euMS chosen

/-- Art. 3(3) and (4): the overlays on an effective choice of law. -/
def overlay (others : List Country) (r : Result) : Result :=
  if r.basis == .choice then
    { r with domesticMandatory := domesticCountry r.law others,
             unionMandatory := unionInternal r.law others }
  else r

/-- Chapter II (Arts. 3 to 8): the rule for each type of contract, in the order the text sets:
    Arts. 5 and 7 before Art. 6 (Art. 6(1)), Arts. 5 to 8 before Art. 4 (Art. 4(1)). -/
def chapterII (c : Contract) : Result :=
  let consumerOr (f : Art4Facts) : Result :=
    match c.consumer with
    | some k => consumerRule c.choice k f
    | none => generalRule c.choice f
  let r := match c.contractType with
    | .general f => consumerOr f
    | .goodsCarriage g => goodsCarriageRule c.choice g
    | .passengerCarriage p => passengerCarriageRule c.choice p
    | .insurance i => if i.underArt7 then insuranceRule c.choice i else consumerOr i.otherwise
    | .employment e => employmentRule c.choice e
  overlay c.otherElements r

/-- Art. 3(1)-(5): assessment of a later whole-contract choice. `agreedOn` is the date of
    actual express or clearly demonstrated agreement by both parties, or `none` for a mere
    proposal. `validAgreement` is the finding on that agreement under Arts. 10, 11 and 13.
    `otherElements` are the connections at the time of this choice. -/
structure LaterChoice where
  law : Country
  agreedOn : Option Date
  assessedOn : Date
  validAgreement : Bool
  otherElements : List Country
  deriving DecidableEq, Repr

/-- Art. 3(2),(5): the later agreement concerns this already concluded contract and exists
    at the time of assessment. For events on the same calendar day, a supplied agreement
    date presupposes the agreement followed formation and has occurred by assessment. -/
def LaterChoice.inEffect (change : LaterChoice) (concluded : Date) : Bool :=
  change.validAgreement && change.agreedOn.any (fun d => decide (concluded ≤ d ∧ d ≤ change.assessedOn))

/-- Art. 3(2)-(5), Arts. 5 to 8 and 19(3): apply the change through the same classification
    and choice restrictions as the original designation. Only the choice and its Art. 3(3)-(4)
    connections change. A prohibited choice cannot displace an earlier effective choice. -/
def chapterIIAfterChoice (c : Contract) (change : LaterChoice) : Result :=
  if change.inEffect c.concluded then
    let candidate := chapterII { c with choice := some change.law, otherElements := change.otherElements }
    if candidate.basis == .choice then candidate else chapterII c
  else chapterII c

/-- Art. 3(2),(5): an ineffective later agreement leaves the entire original result in place. -/
theorem ineffective_change_preserves_designation (c : Contract) (change : LaterChoice)
    (h : change.inEffect c.concluded = false) : chapterIIAfterChoice c change = chapterII c := by
  simp [chapterIIAfterChoice, h]

/-- The outcome of the Regulation for a contract before a forum. -/
inductive Outcome where
  /-- Art. 1(4), recital 46: the forum is not bound (Denmark, which keeps the Rome Convention,
      Art. 24, or a third State). -/
  | forumNotBound
  /-- Art. 1: outside the material scope. -/
  | outsideScope
  /-- Art. 28: concluded before 17 December 2009. -/
  | notInTime
  /-- Arts. 3 to 8: the law that governs. -/
  | governed (r : Result)
  deriving DecidableEq, Repr

/-- Art. 1(4), Art. 1 and Art. 28 gate the original contract. The optional Art. 3(2)
    agreement determines the applicable law between the parties at assessment. -/
def applicableLaw (c : Contract) (change : Option LaterChoice := none) : Outcome :=
  if !bound c.forum then .forumNotBound
  else if !inScope c.matter c.conflictOfLaws then .outsideScope
  else if !inTime c.concluded then .notInTime
  else .governed (match change with
    | none => chapterII c
    | some later => chapterIIAfterChoice c later)

/-- Arts. 6(2) and 8(1): the protection the weaker party enjoys, given an abstract level of
    protection of the mandatory rules of each law: the better of the governing law and the
    floor. -/
def Result.protection (level : Country → Nat) (r : Result) : Nat :=
  match r.floor with
  | some f => max (level r.law) (level f)
  | none => level r.law

/-! ## Overriding mandatory provisions (Art. 9) -/

/-- Art. 9(2) and (3), with C-135/15 Nikiforidis: the overriding mandatory provisions of a
    State may be applied as legal rules only if it is the forum (always, Art. 9(2)) or a place
    where the obligations have to be or have been performed and they render performance
    unlawful (Art. 9(3), a discretion). Those of any other State can at most be taken into
    account as facts. -/
def overridingMayApply (forum : Country) (performance : List Country) (rendersUnlawful : Bool)
    (state : Country) : Bool :=
  state == forum || (performance.contains state && rendersUnlawful)

/-! ## Consent and validity (Arts. 10, 11 and 13) -/

/-- Art. 10: whether a party establishes that he did not consent. Under Art. 10(1) the putative
    applicable law decides; under Art. 10(2) the party may also rely on the law of his habitual
    residence if applying the putative law to his conduct would not be reasonable. -/
def noConsent (consentsUnder : Country → Bool) (putative residence : Country)
    (unreasonable : Bool) : Bool :=
  !consentsUnder putative || (unreasonable && !consentsUnder residence)

/-- The facts for formal validity, Art. 11. -/
structure FormFacts where
  /-- The law governing the contract in substance under the Regulation. -/
  lexCausae : Country
  /-- The countries where the parties or their agents are present at conclusion. -/
  presentIn : List Country
  /-- The countries of habitual residence of the parties at that time. -/
  residences : List Country
  /-- Art. 11(4): the consumer's habitual residence, if the contract falls within Art. 6. -/
  consumerResidence : Option Country := none
  /-- Art. 11(5): the situs of immovable property whose law imposes overriding requirements of
      form (irrespective of place of conclusion and governing law, non-derogable). -/
  situsMandatoryForm : Option Country := none
  deriving DecidableEq, Repr

/-- Art. 11(1): all parties or agents are in the same country at conclusion. -/
def FormFacts.sameCountry (ff : FormFacts) : Bool :=
  match ff.presentIn with
  | [] => true
  | x :: xs => xs.all (· == x)

/-- Art. 11(1) and (2): the laws whose formal requirements suffice. Between present parties:
    the lex causae or the place of conclusion; between absent parties also any place of presence
    or habitual residence. -/
def FormFacts.alternatives (ff : FormFacts) : List Country :=
  if ff.sameCountry then ff.lexCausae :: ff.presentIn
  else ff.lexCausae :: ff.presentIn ++ ff.residences

/-- Art. 11: formal validity of a contract. Art. 11(4): a consumer contract within Art. 6 takes
    the form of the consumer's habitual residence only. Art. 11(5): mandatory situs requirements
    must be met (assumed cumulative with the other paragraphs). -/
def formallyValid (ff : FormFacts) (satisfies : Country → Bool) : Bool :=
  let base := match ff.consumerResidence with
    | some r => satisfies r
    | none => ff.alternatives.any satisfies
  match ff.situsMandatoryForm with
  | some s => base && satisfies s
  | none => base

/-- Art. 11(1),(2),(4),(5): test the original form under one substantive designation. The
    unchanged classification at formation determines whether Art. 6(1) supplies the exclusive
    consumer form law. The other locations are likewise facts at formation. -/
def Contract.formallyValidUnder (c : Contract) (law : Country) (presentIn residences : List Country)
    (satisfies : Country → Bool) (situsMandatoryForm : Option Country := none) : Bool :=
  let objective := chapterII { c with choice := none }
  let consumerResidence := if objective.basis == .art6_1 then some objective.law else none
  formallyValid { lexCausae := law, presentIn, residences, consumerResidence, situsMandatoryForm } satisfies

/-- Art. 3(2) and Art. 11: a valid original form is preserved. The form may also satisfy
    Art. 11 under the effective new governing law. `none` means Rome I does not govern. -/
def formallyValidAfterChoice (c : Contract) (change : LaterChoice) (presentIn residences : List Country)
    (satisfies : Country → Bool) (situsMandatoryForm : Option Country := none) : Option Bool :=
  match applicableLaw c, applicableLaw c (some change) with
  | .governed prior, .governed current =>
    let validUnder := fun law => c.formallyValidUnder law presentIn residences satisfies situsMandatoryForm
    some (validUnder prior.law || validUnder current.law)
  | _, _ => none

/-- Art. 3(2): a change of governing law cannot invalidate an originally valid form. -/
theorem prior_form_preserved (c : Contract) (change : LaterChoice) (prior current : Result)
    (presentIn residences : List Country) (satisfies : Country → Bool) (situs : Option Country)
    (before : applicableLaw c = .governed prior) (after : applicableLaw c (some change) = .governed current)
    (valid : c.formallyValidUnder prior.law presentIn residences satisfies situs = true) :
    formallyValidAfterChoice c change presentIn residences satisfies situs = some true := by
  simp [formallyValidAfterChoice, before, after, valid]

/-- Art. 3(2): effect of a later choice on one third-party entitlement. `entitlement` evaluates
    the same facts under the two designations, including any independently applicable law.
    `impaired` is the legal comparison for this particular right. An existing right cannot be
    removed or reduced by the choice. Other rights and the law between the parties are assessed
    separately. `none` denotes no entitlement established under this mechanism. -/
def thirdPartyEntitlementAfterChoice {α : Type} (c : Contract) (change : LaterChoice)
    (entitlement : Result → Option α) (impaired : α → α → Bool) : Option α :=
  match applicableLaw c, applicableLaw c (some change) with
  | .governed prior, .governed current =>
    match entitlement prior, entitlement current with
    | some old, none => some old
    | some old, some new => some (if impaired old new then old else new)
    | none, new => new
  | _, _ => none

/-- Art. 3(2): a change between the contracting parties cannot extinguish a third-party right
    solely because the newly designated law would give the third party no entitlement. -/
theorem third_party_entitlement_preserved {α : Type} (c : Contract) (change : LaterChoice)
    (entitlement : Result → Option α) (impaired : α → α → Bool) (prior current : Result) (right : α)
    (before : applicableLaw c = .governed prior) (after : applicableLaw c (some change) = .governed current)
    (existsBefore : entitlement prior = some right) (lost : entitlement current = none) :
    thirdPartyEntitlementAfterChoice c change entitlement impaired = some right := by
  simp [thirdPartyEntitlementAfterChoice, before, after, existsBefore, lost]

/-- Art. 11(3): a unilateral act relating to a contract is formally valid under the law that
    governs (or would govern) the contract, the law of the place where it was done, or the law of
    the author's habitual residence. -/
def unilateralActFormallyValid (lexCausae placeDone authorResidence : Country)
    (satisfies : Country → Bool) : Bool :=
  satisfies lexCausae || satisfies placeDone || satisfies authorResidence

/-- Art. 13: in a contract between persons in the same country, a natural person capable under
    the law of that country may invoke incapacity under another law only if the other party knew
    of it, or did not know through negligence. -/
def mayInvokeIncapacity (sameCountry capableLocally otherAware otherNegligent : Bool) : Bool :=
  !(sameCountry && capableLocally) || otherAware || otherNegligent

/-! ## Scope of the applicable law, assignment, subrogation, set-off (Arts. 12 and 14 to 17) -/

/-- Questions about a contract, Art. 12. -/
inductive Question where
  /-- Art. 12(1)(a). -/
  | interpretation
  /-- Art. 12(1)(b). -/
  | performance
  /-- Art. 12(1)(c): consequences of breach, including assessment of damages. -/
  | breach
  /-- Art. 12(1)(d): extinction of obligations, prescription and limitation. -/
  | extinction
  /-- Art. 12(1)(e): consequences of nullity. -/
  | nullity
  /-- Art. 12(2): manner of performance and steps on defective performance. -/
  | mannerOfPerformance
  deriving DecidableEq, Repr

/-- Art. 12: the laws to which regard is had on a question: the applicable law, and for the
    manner of performance also the law of the place of performance (Art. 12(2)). -/
def lawsForQuestion (q : Question) (lexCausae placeOfPerformance : Country) : List Country :=
  match q with
  | .mannerOfPerformance => [lexCausae, placeOfPerformance]
  | _ => [lexCausae]

/-- Questions in a voluntary assignment or contractual subrogation, Art. 14. -/
inductive AssignmentIssue where
  /-- Art. 14(1): relationship between assignor and assignee. -/
  | assignorAssignee
  /-- Art. 14(2): assignability of the claim. -/
  | assignability
  /-- Art. 14(2): relationship between assignee and debtor. -/
  | assigneeDebtor
  /-- Art. 14(2): conditions for invoking the assignment against the debtor. -/
  | invocableAgainstDebtor
  /-- Art. 14(2): whether the debtor's obligations have been discharged. -/
  | discharge
  deriving DecidableEq, Repr

/-- Art. 14: the law governing an issue of assignment (Art. 14(3): outright transfers, security
    transfers and pledges included): the law of the assignor and assignee contract for their
    relationship, the law of the assigned claim for everything that concerns the debtor. -/
def assignmentLaw (issue : AssignmentIssue) (assignmentContractLaw claimLaw : Country) :
    Country :=
  match issue with
  | .assignorAssignee => assignmentContractLaw
  | _ => claimLaw

/-- Art. 15: whether and how far a third person who satisfies the creditor may exercise the
    creditor's rights against the debtor is governed by the law of the third person's duty. -/
def subrogationLaw (dutyLaw : Country) : Country := dutyLaw

/-- Art. 16: the recourse of a co-debtor who has paid is governed by the law of its own
    obligation towards the creditor; the other debtors keep their defences under the laws
    governing their own obligations. -/
def recourseLaw (payingDebtorObligationLaw : Country) : Country := payingDebtorObligationLaw

/-- Art. 17: set-off not agreed by the parties is governed by the law applicable to the claim
    against which the right of set-off is asserted. -/
def setOffLaw (agreed : Option Country) (claimLaw : Country) : Country := agreed.getD claimLaw

/-! ## Renvoi and public policy (Arts. 20 and 21) -/

/-- A reference to the law of a country, Art. 20. -/
structure Reference where
  /-- The country. -/
  country : Country
  /-- Whether its rules of private international law are included. -/
  includesPIL : Bool
  deriving DecidableEq, Repr

/-- Art. 20: the law designated is applied without its rules of private international law. -/
def designate (r : Result) : Reference := { country := r.law, includesPIL := false }

/-- Art. 20: the law finally applied. Since the reference excludes private international law, a
    national conflict rule `pil` is never followed. -/
def lawApplied (pil : Country → Country) (ref : Reference) : Country :=
  if ref.includesPIL then pil ref.country else ref.country

/-- The degree of conflict of a foreign provision with the forum's public policy, Art. 21. -/
inductive PolicyConflict where
  /-- No conflict. -/
  | none
  /-- Incompatible, but not manifestly so. -/
  | incompatible
  /-- Art. 21: manifestly incompatible with the public policy (ordre public) of the forum. -/
  | manifest
  deriving DecidableEq, Repr

/-- Art. 21: a provision of the designated law may be refused only if its application is
    manifestly incompatible with the public policy of the forum. -/
def mayRefuse (p : PolicyConflict) : Bool := p == .manifest

/-! ## Theorems -/

/-- Art. 1(4), recital 46: Danish courts never apply the Regulation. -/
theorem denmark_not_bound (c : Contract) (h : c.forum = DK) :
    applicableLaw c = .forumNotBound := by
  simp [applicableLaw, h, bound]

/-- Art. 1(4): Denmark still counts as a Member State for Art. 3(4) and Art. 7. -/
theorem denmark_member_state_for_art3_4_and_art7 : euMS DK = true ∧ bound DK = false := by
  decide

/-- Art. 28: a contract concluded before 17 December 2009 is not governed by the Regulation. -/
theorem art28_before (d : Date) (h : d.toDays < applicationStart.toDays) : inTime d = false := by
  unfold inTime
  exact decide_eq_false (Nat.not_le.mpr h)

/-- Art. 28: once in time, any later contract is in time. -/
theorem art28_monotone (d e : Date) (hd : inTime d = true) (h : d.toDays ≤ e.toDays) :
    inTime e = true := by
  unfold inTime at *
  have hd' : applicationStart.toDays ≤ d.toDays := of_decide_eq_true hd
  exact decide_eq_true (Nat.le_trans hd' h)

/-- Art. 28, with the top-level procedure: a contract concluded before the cut-off, before a
    bound forum and within scope, gives `notInTime`. -/
theorem applicableLaw_before_cutoff (c : Contract) (hb : bound c.forum = true)
    (hs : inScope c.matter c.conflictOfLaws = true)
    (h : c.concluded.toDays < applicationStart.toDays) : applicableLaw c = .notInTime := by
  simp [applicableLaw, hb, hs, art28_before _ h]

/-- Art. 4(1) before Art. 4(2): when exactly one point covers the contract and no escape clause
    applies, its law governs whatever the residence of the characteristic performer. -/
theorem art4_1_before_art4_2 (f : Art4Facts) (p : Art4Point) (hp : f.points = [p])
    (he : f.manifestlyCloser = none) : art4 f = (p.law, .art4_1 p) := by
  simp [art4, art4Base, hp, escape, he]

/-- Art. 4(2): a contract covered by two or more points of Art. 4(1) goes to characteristic
    performance. -/
theorem art4_mixed_contract (f : Art4Facts) (p q : Art4Point) (rest : List Art4Point)
    (hp : f.points = p :: q :: rest) (c : Country) (hc : f.characteristicPerformer = some c)
    (he : f.manifestlyCloser = none) : art4 f = (c, .art4_2) := by
  simp [art4, art4Base, hp, hc, escape, he]

/-- Helper for Art. 4(1) and (2): paragraphs 1 and 2 never designate on the basis of
    Art. 4(4). -/
theorem art4Base_basis (f : Art4Facts) (b : Country × Basis) (h : art4Base f = some b) :
    b.2 ≠ .art4_4 := by
  unfold art4Base at h
  split at h
  · cases h; simp
  · cases hc : f.characteristicPerformer <;> simp [hc] at h
    subst h; simp

/-- Helper for Arts. 4(3), 5(3), 7(2) and 8(4): an escape clause keeps the basis or replaces it
    by its own. -/
theorem escape_basis (cl : Option Country) (tag : Basis) (b : Country × Basis) :
    (escape cl tag b).2 = b.2 ∨ (escape cl tag b).2 = tag := by
  unfold escape
  split
  · split
    · exact Or.inl rfl
    · exact Or.inr rfl
  · exact Or.inl rfl

/-- Art. 4(4) applies only when paragraphs 1 and 2 determine nothing. -/
theorem art4_4_only_as_last_resort (f : Art4Facts) (h : (art4 f).2 = .art4_4) :
    art4Base f = none := by
  unfold art4 at h
  cases hb : art4Base f with
  | none => rfl
  | some b =>
    rw [hb] at h
    rcases escape_basis f.manifestlyCloser .art4_3 b with e | e
    · exact absurd (e ▸ h) (art4Base_basis f b hb)
    · rw [e] at h; cases h

/-- Art. 4(3), counterexample to "the law of Art. 4(1) always governs": a sale of goods by a
    German seller manifestly more closely connected with France is governed by French law
    (cf. C-133/08 ICF on Art. 4(5) of the Rome Convention). -/
theorem art4_escape_overrides_art4_1 :
    art4 { points := [.saleOfGoods DE], manifestlyCloser := some FR, closest := FR }
      = (FR, .art4_3) := by
  decide

/-- Art. 4(1)(d) against (c): a holiday flat let for three months by a Dutch landlord to a Dutch
    private tenant is governed by Dutch law, not the law of the Spanish situs; one more month
    beyond six restores the situs. -/
theorem art4_1_d_short_tenancy :
    (Art4Point.tenancy ES NL NL 3 true true).law = NL ∧
    (Art4Point.tenancy ES NL NL 7 true true).law = ES := by
  decide

/-- Art. 6(2): a choice of law never deprives a protected consumer of the protection of the law
    of his habitual residence; the chosen law still governs. -/
theorem consumer_choice_keeps_floor (k : ConsumerFacts) (f : Art4Facts) (c : Country)
    (hk : k.isProtected = true) (level : Country → Nat) :
    (consumerRule (some c) k f).law = c ∧
    level k.consumer ≤ (consumerRule (some c) k f).protection level := by
  simp [consumerRule, hk, Result.protection, Nat.le_max_right]

/-- Art. 6(1): without a choice, a protected consumer gets the law of his habitual residence. -/
theorem consumer_no_choice (k : ConsumerFacts) (f : Art4Facts) (hk : k.isProtected = true) :
    (consumerRule none k f).law = k.consumer := by
  simp [consumerRule, hk]

/-- Art. 6(3) and (4): a consumer outside Art. 6(1), or in an excluded contract, gets no floor
    and the general rules apply. -/
theorem consumer_unprotected_no_floor (k : ConsumerFacts) (f : Art4Facts) (ch : Option Country)
    (hk : k.isProtected = false) :
    consumerRule ch k f = generalRule ch f ∧ (consumerRule ch k f).floor = none := by
  refine ⟨by simp [consumerRule, hk], ?_⟩
  simp only [consumerRule, hk]
  cases ch <;> rfl

private theorem chapterII_consumer_floor (c : Contract) (f : Art4Facts) (k : ConsumerFacts)
    (hkind : c.contractType = .general f) (hc : c.consumer = some k)
    (hk : k.isProtected = true) (level : Country → Nat) :
    level k.consumer ≤ (chapterII c).protection level := by
  cases hch : c.choice <;>
    simp [chapterII, hkind, hc, consumerRule, hk, hch, overlay, Result.protection, Nat.le_max_right]

/-- Art. 6(2) through the whole procedure: a protected consumer keeps the mandatory floor
    of the habitual residence, even when the parties exercise the later choice of Art. 3(2). -/
theorem applicableLaw_consumer_floor (c : Contract) (f : Art4Facts) (k : ConsumerFacts)
    (hb : bound c.forum = true) (hs : inScope c.matter c.conflictOfLaws = true)
    (ht : inTime c.concluded = true) (hkind : c.contractType = .general f)
    (hc : c.consumer = some k) (hk : k.isProtected = true) (level : Country → Nat)
    (change : Option LaterChoice := none) :
    ∃ r, applicableLaw c change = .governed r ∧ level k.consumer ≤ r.protection level := by
  have prior := chapterII_consumer_floor c f k hkind hc hk level
  cases change with
  | none => exact ⟨chapterII c, by simp [applicableLaw, hb, hs, ht], prior⟩
  | some later =>
    refine ⟨chapterIIAfterChoice c later, by simp [applicableLaw, hb, hs, ht], ?_⟩
    have proposed := chapterII_consumer_floor
      { c with choice := some later.law, otherElements := later.otherElements } f k hkind hc hk level
    unfold chapterIIAfterChoice
    split
    · dsimp only
      split <;> assumption
    · exact prior

/-- Art. 6(1)(b) and (2), non-vacuity witness for `applicableLaw_consumer_floor`: a German
    consumer buying from an online shop that directs activities to Germany, under a chosen Irish
    law. -/
theorem consumer_floor_witness :
    applicableLaw
      { forum := DE, concluded := ⟨2025, 3, 1⟩, choice := some IE,
        contractType := .general { points := [.saleOfGoods IE], closest := IE },
        consumer := some { consumer := DE, directsThere := true } }
    = .governed { law := IE, basis := .choice, floor := some DE } := by
  decide

/-- Art. 8(1): a chosen law never deprives the employee of the protection of the law that
    would apply under Art. 8(2) to (4). -/
theorem employment_choice_keeps_floor (e : EmploymentFacts) (c : Country)
    (level : Country → Nat) :
    (employmentRule (some c) e).law = c ∧
    level (employmentObjective e).1 ≤ (employmentRule (some c) e).protection level := by
  simp [employmentRule, Result.protection, Nat.le_max_right]

/-- Art. 8(4), counterexample to "the habitual workplace always governs" (cf. C-64/12
    Schlecker on Art. 6(2) of the Rome Convention): work habitually done in the Netherlands, but
    a contract more closely connected with Germany, is governed by German law. -/
theorem employment_closer_overrides_workplace :
    employmentObjective { habitualWork := some NL, engagingPlace := NL, closer := some DE }
      = (DE, .art8_4) := by
  decide

/-- Art. 5(2): a choice outside the permitted laws is ineffective: the law is that which applies
    without a choice. -/
theorem passenger_invalid_choice (p : PassengerCarriage) (c : Country)
    (h : p.choosable c = false) :
    passengerCarriageRule (some c) p = passengerCarriageRule none p := by
  simp [passengerCarriageRule, h]

/-- Art. 5(1): without a choice or escape clause, goods carriage is governed by the carrier's
    law or by the law of the place of delivery. -/
theorem goods_carriage_carrier_or_delivery (g : GoodsCarriage) (h : g.manifestlyCloser = none) :
    (goodsCarriageNoChoice g).1 = g.carrier ∨ (goodsCarriageNoChoice g).1 = g.delivery := by
  unfold goodsCarriageNoChoice
  simp only [h, escape]
  split <;> simp

/-- Art. 7(2): for a large risk any chosen law governs, even a third-State law. -/
theorem large_risk_free_choice (i : InsuranceFacts) (c : Country) (h : i.largeRisk = true) :
    (insuranceRule (some c) i).law = c := by
  simp [insuranceRule, h]

/-- Art. 7(3): for a mass risk the law that governs is either a permitted choice or the law of
    the Member State where the risk is situated. -/
theorem mass_risk_restricted (i : InsuranceFacts) (ch : Option Country)
    (h : i.largeRisk = false) :
    (insuranceRule ch i).law = i.riskSituated ∨
    ∃ c, ch = some c ∧ i.choosable c = true ∧ (insuranceRule ch i).law = c := by
  cases ch with
  | none => left; simp [insuranceRule, h]
  | some c =>
    by_cases hc : i.choosable c = true
    · right; exact ⟨c, rfl, hc, by simp [insuranceRule, h, hc]⟩
    · left; simp [insuranceRule, h, hc]

/-- Art. 3(3): a purely domestic French contract with a chosen English law keeps the French
    non-derogable rules; Art. 3(4): an all-Union contract (Danish element included, Art. 1(4))
    with a chosen New York law keeps mandatory Union law. -/
theorem art3_overlays :
    domesticCountry UK [FR, FR] = some FR ∧ unionInternal US [DK, DE] = true ∧
    unionInternal US [DE, CH] = false := by
  decide

/-- Art. 9(3), C-135/15 Nikiforidis: the overriding mandatory provisions of a State that is
    neither the forum nor a place of performance are never applied as legal rules. -/
theorem nikiforidis_third_state_overriding (forum state : Country) (perf : List Country)
    (u : Bool) (hf : state ≠ forum) (hp : perf.contains state = false) :
    overridingMayApply forum perf u state = false := by
  simp only [overridingMayApply, hp, Bool.false_and, Bool.or_false]
  simpa using hf

/-- Art. 9(2): the forum's overriding mandatory provisions always may apply. -/
theorem forum_overriding_always (forum : Country) (perf : List Country) (u : Bool) :
    overridingMayApply forum perf u forum = true := by
  simp [overridingMayApply]

/-- Art. 10(2): the law of the habitual residence can only help a party deny consent; if the
    putative law finds no consent, there is none. -/
theorem art10_2_cannot_create_consent (cu : Country → Bool) (putative res : Country) (u : Bool)
    (h : cu putative = false) : noConsent cu putative res u = true := by
  simp [noConsent, h]

/-- Art. 11(1) and (2): a contract that meets the form of the lex causae is formally valid,
    outside Art. 11(4) and (5). -/
theorem lexCausae_form_suffices (ff : FormFacts) (sat : Country → Bool)
    (hc : ff.consumerResidence = none) (hs : ff.situsMandatoryForm = none)
    (h : sat ff.lexCausae = true) : formallyValid ff sat = true := by
  unfold formallyValid FormFacts.alternatives
  simp only [hc, hs]
  split <;> simp [h]

/-- Art. 11(1), counterexample: between parties present in the same country, the form of a
    party's habitual residence does not suffice (it does under Art. 11(2) between absent
    parties). -/
theorem residence_form_only_between_absent :
    formallyValid { lexCausae := DE, presentIn := [FR, FR], residences := [IT] } (· == IT)
      = false ∧
    formallyValid { lexCausae := DE, presentIn := [FR, ES], residences := [IT] } (· == IT)
      = true := by
  decide

/-- Art. 20: the law applied is the designated law, whatever its conflict rules say. -/
theorem no_renvoi (pil : Country → Country) (r : Result) :
    lawApplied pil (designate r) = r.law := rfl

/-- Art. 20, counterexample: a reference including private international law would follow a
    renvoi (here an English conflict rule sending back to French law). -/
theorem renvoi_would_differ :
    lawApplied (fun _ => FR) { country := UK, includesPIL := true } = FR ∧
    lawApplied (fun _ => FR) (designate { law := UK, basis := .choice }) = UK := by
  decide

/-- Art. 21: mere incompatibility with public policy, not manifest, never allows refusal. -/
theorem public_policy_manifest_only : mayRefuse .incompatible = false ∧
    mayRefuse .manifest = true := by
  decide

/-- Art. 2: universal application; a contract before a French court can be governed by the law
    of a third State (here a service provider in the United States). -/
theorem universal_application :
    applicableLaw
      { forum := FR, concluded := ⟨2020, 1, 1⟩,
        contractType := .general { points := [.services US], closest := US } }
    = .governed { law := US, basis := .art4_1 (.services US) } := by
  decide

/-- Arts. 28 and 29: entry into force on 24 July 2008, application from 17 December 2009, Art. 26
    from 17 June 2009. -/
theorem dates : entryIntoForce = ⟨2008, 7, 24⟩ ∧ inTime ⟨2009, 12, 17⟩ = true ∧
    inTime ⟨2009, 12, 16⟩ = false ∧ art26Start < applicationStart := by
  decide

end EuLaw.CivilJustice.RomeI
