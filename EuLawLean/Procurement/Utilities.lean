import EuLawLean.Procurement.Thresholds
import EuLawLean.Procurement.Value
import EuLawLean.Procurement.TimeLimits
import EuLawLean.Procurement.Modification
import EuLawLean.Procurement.InHouse
import EuLawLean.Institutions.AccessToDocuments

/-!
# Directive 2014/25/EU: procurement by entities in the water, energy, transport and postal services sectors

Source: Directive 2014/25/EU of the European Parliament and of the Council of 26 February 2014
on procurement by entities operating in the water, energy, transport and postal services sectors
and repealing Directive 2004/17/EC (OJ L 94, 28.3.2014, p. 243),
ELI http://data.europa.eu/eli/dir/2014/25/oj, consolidated version 02014L0025-20260101 retrieved
from CELLAR on 11 December 2026. The only amendments are the biennial revisions of Art. 15(a) and
(b) by Commission Delegated Regulations under Art. 17 (M1 2015/2171, M2 2017/2364, M3 2019/1829,
M4 2021/1953, M5 2023/2496, M6 2025/2150), plus the corrigendum of 3.11.2023.

## What is modelled

* Contracting entities (Art. 4): contracting authorities and public undertakings pursuing a
  relevant activity, and other entities pursuing one on the basis of special or exclusive rights.
  Dominant influence is presumed from majority capital, majority votes or the power to appoint
  more than half of the board (Art. 4(2)); rights granted after adequate publicity on objective
  criteria are not special or exclusive rights (Art. 4(3) second subparagraph).
* Relevant activities (Arts. 7 to 14) as an enumerated type, with the carve-outs for supply to
  public networks by entities other than contracting authorities (Art. 8(2): not more than 20 % of
  turnover; Arts. 9(2), 10(3): not more than 30 % of production), the water-connected contracts
  of Art. 10(2) (more than 20 % of the water volume for drinking water) and the other postal
  services of Art. 13(1)(b).
* A contracting entity is subject to the Directive only for contracts awarded for its relevant
  activity (Arts. 1(2), 19(1)). *Ing. Aigner*, C-393/06 (judgment of 10 April 2008, read on
  CELLAR), decided under the predecessor Art. 20(1) of Directive 2004/17/EC: the utilities
  procedures apply only to contracts relating to the sector activities, and all other contracts
  of an entity which is a contracting authority fall under the public sector Directive (now
  2014/24/EU), even if internal accounts separate the activities (operative part 1 and 3).
* Mixed procurement (Art. 5) and procurement covering several activities (Art. 6, main activity
  rule and the tie-break rules of Art. 6(3)).
* Thresholds (Art. 15) and estimated value (Art. 16), reusing `EuLaw.Procurement.Value`: Art. 16(1)
  and (7) are worded as Art. 5(1) and (7) of Directive 2014/24 (options, renewals, prizes, supplies
  made available for works), Art. 16(8) to (10) as Art. 5(8) to (10) (lots; EUR 80 000 and
  EUR 1 000 000 small lots up to 20 % of the aggregate), Art. 16(12) and (14) as Art. 5(12) and (14)
  (leasing; 48 months). Art. 16(2) (operational units) is modelled here; Art. 16(5), (6), (11) and
  (13) are not.
* Exclusions: Arts. 18, 19, 20, 21, 22, 23, 24, 28 (reusing `EuLaw.Procurement.InHouse`), 29
  (affiliated undertakings, at least 80 % of the average turnover over three years), 30 (joint
  ventures of at least three years) and 32 (research and development).
* Activities directly exposed to competition (Art. 34) and the Art. 35 procedure, with the
  Annex IV periods for the Commission's implementing act (90 or 130 working days, plus 15 without
  a reasoned position of an independent national authority), counted in working days with
  `EuLaw.Institutions.AccessToDocuments.addWorkingDays`, and the tacit exemption of Art. 35(3)(b).
* Choice of procedures (Art. 44; Art. 50 grounds as an enumerated input), periodic indicative
  notices (Art. 67), time limits (Arts. 45 to 47, Art. 73(1) prolongation), counted under
  Regulation (EEC, Euratom) No 1182/71 (Recital 112) with `EuLaw.Procurement.TimeLimits`.
* Modification of contracts (Art. 89): as Art. 72 of Directive 2014/24 but without the 50 % cap on
  points (b) and (c); the de minimis rule of Art. 89(2) reuses `EuLaw.Procurement.Modification`.

## Thresholds (Art. 15)

Commission Delegated Regulation (EU) 2025/2150 of 22 October 2025 (read on CELLAR), applicable
from 1 January 2026, replaced in Art. 15 EUR 443 000 by EUR 432 000 (point (a), supplies,
services and design contests) and EUR 5 538 000 by EUR 5 404 000 (point (b), works). Point (c),
social and other specific services of Annex XVII, stays at EUR 1 000 000 (not revised under
Art. 17). Unlike Directive 2014/24, Art. 15 does not distinguish central and sub-central
entities: the existing `Thresholds` table is reused with the same figure for both.

## Left out

Selection and qualification systems (Arts. 76 to 81), award criteria and abnormally low tenders
(Arts. 82 to 84), techniques and instruments for electronic and aggregated procurement (Arts. 51
to 57), general principles and communication (Arts. 36 to 43), market consultation, technical
specifications, lots and the general rule on setting time limits (Arts. 58 to 66), competitive
dialogue and innovation partnerships beyond their availability (Arts. 48, 49), notices other than the PIN (Arts. 68 to 72),
invitations and information to candidates (Arts. 74, 75), third-country tenders (Arts. 85, 86),
performance, subcontracting and termination (Arts. 87, 88, 90), social and other specific services
(Arts. 91 to 94), design contests (Arts. 95 to 98), governance and final provisions (Arts. 99 to
110), the defence rules of Arts. 24 to 27 beyond a finding, and the special arrangements of
Art. 33.

Pending reform (not modelled): the Commission proposal for a Public Procurement Act, COM(2026)
590 of 9 September 2026, would repeal Directives 2014/23, 2014/24 and 2014/25; it is in first
reading.

## Assumptions

* Amounts are natural numbers of euros, net of VAT. Percentages are compared by
  cross-multiplication, exactly. Averages over several years have the same denominator on both
  sides, so sums are compared.
* The three-year windows of Arts. 8(2)(b), 9(2)(b) and 10(3)(b) ("the preceding three years,
  including the current year") are given as a list of years; which years belong to it is an input.
* Findings are inputs: control and dominant influence beyond the presumptions, the existence of a
  network (Art. 11 second paragraph), direct exposure to competition (Art. 34(1), (2)), urgency,
  the Art. 50 grounds, the qualitative conditions of Art. 89.
* The Art. 4(2) presumption may be rebutted; whether it is rebutted is an input.
* Art. 19: a contract for a relevant activity in a third country without physical use of a network
  or area in the Union is treated as outside both Directives (Art. 7 of Directive 2014/24 leaves
  out contracts awarded for the pursuit of the relevant activities). Other contracts of a
  contracting authority fall under Directive 2014/24 (*Aigner*); those of a public undertaking or
  of an entity with special or exclusive rights fall under neither.
* Art. 5(2): when the two estimated values are equal, the part given first characterises the
  contract (the text does not say).
* The percentage tests of Arts. 8(2), 9(2), 10(3) and 29(4) need a positive reference amount: with
  no data (or zero turnover) the carve-out or exclusion is not established.
* Annex IV(1): suspensions under Annex IV(2) and extensions agreed under the fourth subparagraph
  are given in working days. A positive implementing act takes effect on its adoption date.
* The PIN window "between 35 days and 12 months" (Arts. 45(2)(b), 67(2)(d)) is inclusive at both
  ends.
-/

namespace EuLaw.Procurement.Utilities

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays addWorkingDays_mono)

/-! ## Relevant activities (Arts. 7 to 14) -/

/-- The activities of Arts. 8 to 14. -/
inductive Activity where
  /-- Art. 8: fixed networks for gas or heat, and supply of gas or heat to them. -/
  | gasHeat
  /-- Art. 9: fixed networks for electricity, and supply of electricity to them. -/
  | electricity
  /-- Art. 10(1): fixed networks for drinking water, and supply of drinking water to them. -/
  | water
  /-- Art. 11: networks providing a public service of transport by railway, automated systems,
      tramway, trolley bus, bus or cable. -/
  | transport
  /-- Art. 12: provision of airports, maritime or inland ports or other terminal facilities. -/
  | portsAirports
  /-- Art. 13(1)(a): postal services (clearance, sorting, routing and delivery, Art. 13(2)(b)). -/
  | postal
  /-- Art. 14(a): extracting oil or gas (Art. 7: including production of gas by extraction). -/
  | oilGas
  /-- Art. 14(b): exploring for, or extracting, coal or other solid fuels. -/
  | solidFuels
  deriving DecidableEq, Repr

/-- The energy activities of Arts. 8(1), 9(1) and 14, for the exclusion of Art. 23(b). -/
def Activity.energy : Activity → Bool
  | .gasHeat | .electricity | .oilGas | .solidFuels => true
  | _ => false

/-- Supply of gas, heat, electricity or drinking water to a public network by an entity whose
    production is a by-product of another activity (Arts. 8(2), 9(2), 10(3)). -/
structure OwnProduction where
  /-- Art. 8(2)(a): the production is the unavoidable consequence of another activity; Arts.
      9(2)(a), 10(3)(a): it takes place because its consumption is necessary for another
      activity. -/
  linkedToOtherActivity : Bool
  /-- Art. 8(2)(b): the supply aims only at the economic exploitation of the production; Arts.
      9(2)(b), 10(3)(b): it depends only on the entity's own consumption. -/
  onlyOwnExploitation : Bool
  /-- Per year: (amount supplied to the public network, reference amount). The reference is the
      entity's turnover (Art. 8(2)(b)), its total production of energy (Art. 9(2)(b)) or of
      drinking water (Art. 10(3)(b)). -/
  years : List (Nat × Nat)
  deriving Repr

/-- Helper for Arts. 8(2), 9(2), 10(3): sum of the amounts supplied. -/
def OwnProduction.supplied (o : OwnProduction) : Nat := o.years.foldr (fun y acc => y.1 + acc) 0

/-- Helper for Arts. 8(2), 9(2), 10(3): sum of the reference amounts. -/
def OwnProduction.reference (o : OwnProduction) : Nat := o.years.foldr (fun y acc => y.2 + acc) 0

/-- The ceiling of Art. 8(2)(b) (20 % of turnover) and Arts. 9(2)(b), 10(3)(b) (30 % of
    production); `none` for activities without such a carve-out. -/
def carveOutPct : Activity → Option Nat
  | .gasHeat => some 20
  | .electricity | .water => some 30
  | _ => none

/-- Arts. 8(2), 9(2), 10(3): the supply to the public network is not a relevant activity. Only an
    entity other than a contracting authority can use the carve-out. -/
def supplyNotRelevant (a : Activity) (contractingAuthority : Bool) (o : OwnProduction) : Bool :=
  match carveOutPct a with
  | none => false
  | some pct =>
    !contractingAuthority && o.linkedToOtherActivity && o.onlyOwnExploitation &&
    decide (0 < o.reference) && decide (100 * o.supplied ≤ pct * o.reference)

/-- Art. 10(2): contracts connected with water projects, awarded by an entity pursuing an
    activity of Art. 10(1). -/
inductive WaterConnection where
  /-- Art. 10(2)(a): hydraulic engineering, irrigation or land drainage, with the volume for
      drinking water and the total volume made available. -/
  | hydraulic (drinking total : Nat)
  /-- Art. 10(2)(b): disposal or treatment of sewage. -/
  | sewage
  deriving Repr

/-- Art. 10(2): the connected contract is covered (more than 20 % of the volume for drinking
    water, or sewage). -/
def waterConnectedCovered (pursuesWater : Bool) : WaterConnection → Bool
  | .hydraulic d t => pursuesWater && decide (20 * t < 100 * d)
  | .sewage => pursuesWater

/-- Art. 13(1)(b): services other than postal services are covered when provided by an entity
    that also provides postal services, unless the postal services are directly exposed to
    competition under Art. 34(1). -/
def otherPostalServicesCovered (alsoPostal postalExposed : Bool) : Bool :=
  alsoPostal && !postalExposed

/-! ## Contracting entities (Art. 4) -/

/-- An entity, with the facts relevant to Art. 4. -/
structure Entity where
  /-- A contracting authority (State, regional or local authority, body governed by public law,
      or association of them, Art. 3). -/
  contractingAuthority : Bool := false
  /-- Art. 4(2)(a): contracting authorities hold the majority of the subscribed capital. -/
  majorityCapital : Bool := false
  /-- Art. 4(2)(b): they control the majority of the votes. -/
  majorityVotes : Bool := false
  /-- Art. 4(2)(c): they can appoint more than half of the administrative, management or
      supervisory body. -/
  appointsMajority : Bool := false
  /-- Art. 4(2): the presumption has been rebutted (assumption: the presumption is rebuttable). -/
  presumptionRebutted : Bool := false
  /-- Art. 4(2) first subparagraph: dominant influence shown otherwise (ownership, financial
      participation, rules). -/
  otherDominantInfluence : Bool := false
  /-- Art. 4(3) first subparagraph: rights limiting a relevant activity to one or more entities
      and substantially affecting the ability of others to carry it out. -/
  rightsLimitingActivity : Bool := false
  /-- Art. 4(3) second subparagraph: the rights were granted in a procedure with adequate
      publicity and on objective criteria (Art. 4(3)(a), (b), Annex II). -/
  rightsGrantedOpenly : Bool := false
  /-- The relevant activities the entity pursues (Arts. 8 to 14). -/
  activities : List Activity := []
  deriving Repr

/-- Art. 4(2) second subparagraph: dominant influence is presumed in cases (a) to (c). -/
def Entity.presumedDominance (e : Entity) : Bool :=
  (e.majorityCapital || e.majorityVotes || e.appointsMajority) && !e.presumptionRebutted

/-- Art. 4(2): a public undertaking. -/
def Entity.publicUndertaking (e : Entity) : Bool :=
  e.presumedDominance || e.otherDominantInfluence

/-- Art. 4(3): special or exclusive rights. -/
def Entity.specialOrExclusiveRights (e : Entity) : Bool :=
  e.rightsLimitingActivity && !e.rightsGrantedOpenly

/-- Art. 4(1): a contracting entity: (a) a contracting authority or public undertaking pursuing a
    relevant activity, or (b) another entity pursuing one on the basis of special or exclusive
    rights. -/
def Entity.isContractingEntity (e : Entity) : Bool :=
  !e.activities.isEmpty &&
  (e.contractingAuthority || e.publicUndertaking || e.specialOrExclusiveRights)

/-- The legal regime governing a contract (Arts. 5, 6, 19; *Aigner*, C-393/06). -/
inductive Regime where
  /-- This Directive. -/
  | utilities
  /-- Directive 2014/24/EU. -/
  | publicSector
  /-- Directive 2014/23/EU. -/
  | concessions
  /-- None of the three Directives. -/
  | outside
  deriving DecidableEq, Repr

/-- Arts. 1(2), 19(1): the regime for a contract of entity `e` awarded for the activity `purpose`
    (`none`: for another purpose). Contracts for a relevant activity the entity pursues fall under
    this Directive, unless pursued in a third country without use of a Union network or area
    (Art. 19(1)). Other contracts of a contracting authority fall under Directive 2014/24
    (*Aigner*, C-393/06, operative part 3). -/
def contractRegime (e : Entity) (purpose : Option Activity) (thirdCountryNoNetwork : Bool) :
    Regime :=
  match purpose with
  | some a =>
    if e.isContractingEntity && e.activities.contains a then
      (if thirdCountryNoNetwork then .outside else .utilities)
    else if e.contractingAuthority then .publicSector else .outside
  | none => if e.contractingAuthority then .publicSector else .outside

/-! ## Mixed procurement (Arts. 5, 6) -/

/-- Art. 5(2) second subparagraph: for a contract partly of services and partly of supplies (or
    of social services of Title III Chapter I and other services), the main subject is the part
    with the highest estimated value. Ties go to the first part (assumption). -/
def mainSubject (a b : ContractType × Nat) : ContractType :=
  if a.2 < b.2 then b.1 else a.1

/-- The other part of a separable mixed contract awarded as a single contract (Art. 5(4)). -/
inductive OtherPart where
  /-- Procurement covered by none of the procurement Directives. -/
  | notCovered
  /-- A concession (Directive 2014/23). -/
  | concession
  deriving DecidableEq, Repr

/-- Art. 5(4) second and third subparagraphs: a single contract with separable parts. With a part
    not covered by any Directive, this Directive governs the whole contract irrespective of the
    value of that other part (the result only selects the regime: the Art. 15 threshold still
    applies to the contract); with a concession, it applies if the part covered by this Directive
    reaches the Art. 15 threshold (value under Art. 16). -/
def mixedSingleContract (t : Thresholds) (p : Procurement) (coveredPartValue : Nat) :
    OtherPart → Bool
  | .notCovered => true
  | .concession => t.covered p coveredPartValue

/-- Art. 6(2), (3): a single contract covering several activities, one of which is subject to this
    Directive. `principal` is the regime of the activity for which it is principally intended, if
    that can be determined; `other` is the regime of the other activity. -/
def severalActivities (principal : Option Regime) (other : Regime) : Regime :=
  match principal with
  | some r => r
  | none =>
    match other with
    | .publicSector => .publicSector
    | _ => .utilities

/-! ## Thresholds (Art. 15) -/

/-- Art. 15 as amended by Delegated Regulation (EU) 2023/2496, applicable in 2024 and 2025:
    (a) EUR 443 000, (b) EUR 5 538 000, (c) EUR 1 000 000. -/
def utilThresholds2024 : Thresholds :=
  { works := 5538000, central := 443000, subCentral := 443000, social := 1000000 }

/-- Art. 15 as amended by Delegated Regulation (EU) 2025/2150, applicable in 2026 and 2027:
    (a) EUR 432 000, (b) EUR 5 404 000, (c) EUR 1 000 000. -/
def utilThresholds2026 : Thresholds :=
  { works := 5404000, central := 432000, subCentral := 432000, social := 1000000 }

/-- Art. 17(1): thresholds revised every two years with effect from 1 January. `none` outside
    2024 to 2027. -/
def utilThresholdsAt (d : Date) : Option Thresholds :=
  if d.year = 2024 ∨ d.year = 2025 then some utilThresholds2024
  else if d.year = 2026 ∨ d.year = 2027 then some utilThresholds2026
  else none

/-- Art. 16(2): an entity with separate operational units counts the value for all units, unless
    the unit is independently responsible for the procurement. -/
def operationalUnitsValue (independent : Bool) (thisUnit : Nat) (allUnits : List Nat) : Nat :=
  if independent then thisUnit else Value.total allUnits

/-! ## Exclusions (Arts. 18 to 32) -/

/-- Art. 21: the excluded service contracts, points (a) to (i). -/
inductive ExcludedService where
  /-- Art. 21(a): land, existing buildings, other immovable property. -/
  | land
  /-- Art. 21(b): arbitration and conciliation. -/
  | arbitration
  /-- Art. 21(c): the legal services of points (i) to (v). -/
  | legal
  /-- Art. 21(d): financial services relating to securities, EFSF and ESM operations. -/
  | financial
  /-- Art. 21(e): loans. -/
  | loans
  /-- Art. 21(f): employment contracts. -/
  | employment
  /-- Art. 21(g): public passenger transport services by rail or metro. -/
  | railMetroPassenger
  /-- Art. 21(h): civil defence and danger prevention by non-profit organisations (listed CPV
      codes, except patient transport ambulance services). -/
  | civilDefence
  /-- Art. 21(i): broadcasting time or programme provision awarded to media service providers. -/
  | broadcasting
  deriving DecidableEq, Repr

/-- Art. 29(1), (2): how the undertaking is affiliated with the contracting entity. -/
inductive Affiliation where
  /-- Art. 29(1): accounts consolidated with those of the entity under Directive 2013/34/EU. -/
  | consolidated
  /-- Art. 29(2)(a): the entity may exercise a dominant influence over it. -/
  | dominatedByEntity
  /-- Art. 29(2)(b): it may exercise a dominant influence over the entity. -/
  | dominatesEntity
  /-- Art. 29(2)(c): both are subject to the dominant influence of another undertaking. -/
  | commonParent
  /-- Not affiliated. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 29(1), (2): the undertaking is affiliated. -/
def Affiliation.affiliated : Affiliation → Bool
  | .none => false
  | _ => true

/-- One year of turnover of the affiliated undertaking (Art. 29(4)), for the type of contract
    concerned (services, supplies or works): from the contracting entity and its affiliates, and in
    total. -/
structure YearTurnover where
  toGroup : Nat
  total : Nat
  deriving Repr

/-- Helper for Art. 29(4): turnover from the group. -/
def sumGroup (ys : List YearTurnover) : Nat := ys.foldr (fun y acc => y.toGroup + acc) 0

/-- Helper for Art. 29(4): total turnover. -/
def sumTotal (ys : List YearTurnover) : Nat := ys.foldr (fun y acc => y.total + acc) 0

/-- Art. 29(4)(a) to (c): at least 80 % of the average total turnover of the preceding three years
    derives from the group. The average has the same denominator on both sides, so sums are
    compared. Art. 29(6): for several affiliates providing the same services, supplies or works,
    their lists are concatenated (the sums are then the group totals). -/
def eightyPercent (ys : List YearTurnover) : Bool :=
  decide (80 * sumTotal ys ≤ 100 * sumGroup ys)

/-- Art. 29(4), (5): three years of turnover, or projections for an undertaking created or which
    commenced activities more recently; in both cases some turnover (assumption). -/
def turnoverDataOk (ys : List YearTurnover) (newUndertaking : Bool) : Bool :=
  decide (0 < sumTotal ys) && (ys.length == 3 || newUndertaking)

/-- The exclusions of Arts. 18 to 32, with the facts on which they depend. -/
inductive Exclusion where
  /-- Art. 18(1): purchase for resale or lease, the entity has no special or exclusive right to
      sell or lease, and others are free to do so under the same conditions. -/
  | resale (noSpecialRight othersFree : Bool)
  /-- Art. 20: contract the entity must award under international rules (agreement with third
      countries, international organisation) or fully financed by an international organisation. -/
  | internationalRules
  /-- Art. 21: an excluded service contract. -/
  | service (s : ExcludedService)
  /-- Art. 22: services awarded to a contracting authority (or association of them) on the basis
      of an exclusive right under a law compatible with the TFEU. -/
  | exclusiveRight (awardeeIsAuthority rightCompatible : Bool)
  /-- Art. 23(a): purchase of water by an entity in drinking water. -/
  | waterPurchase
  /-- Art. 23(b): supply of energy or of fuels for energy production to an entity in the energy
      sector. -/
  | energySupply
  /-- Art. 24: defence and security (a finding). -/
  | defence
  /-- Art. 28(1) to (3): in-house award by a contracting authority (Teckal conditions). -/
  | inHouse (c : InHouse.Control) (ys : List InHouse.YearActivity) (pc : InHouse.PrivateCapital)
  /-- Art. 28(4): cooperation between contracting authorities. -/
  | cooperation (common publicInterestOnly : Bool) (market total : List Nat)
  /-- Art. 29(3), (4): award to an affiliated undertaking (or by a joint venture of contracting
      entities to an undertaking affiliated with one of them). -/
  | affiliated (a : Affiliation) (ys : List YearTurnover) (newUndertaking : Bool)
  /-- Art. 30: award by a joint venture of contracting entities to a member or by a member to the
      joint venture. Durations in months: the period for which the joint venture is set up, and the
      period for which the instrument binds the members. -/
  | jointVenture (exclusivelyEntities forRelevantActivity : Bool) (jvMonths membersMonths : Nat)
  /-- Art. 32: research and development services (listed CPV codes): the Directive applies only
      when the benefits accrue exclusively to the entity and it wholly remunerates the service. -/
  | research (benefitsExclusive whollyRemunerated : Bool)
  deriving Repr

/-- Art. 30: the joint venture exclusion. -/
def jointVentureOk (exclusivelyEntities forRelevantActivity : Bool) (jvMonths membersMonths : Nat) :
    Bool :=
  exclusivelyEntities && forRelevantActivity && decide (36 ≤ jvMonths) &&
  decide (jvMonths ≤ membersMonths)

/-- Arts. 18 to 32: the exclusion applies to a contract of entity `e`. Art. 28 is available only
    to contracting authorities. -/
def Exclusion.applies (e : Entity) : Exclusion → Bool
  | .resale noRight free => noRight && free
  | .internationalRules => true
  | .service _ => true
  | .exclusiveRight auth compat => auth && compat
  | .waterPurchase => e.activities.contains .water
  | .energySupply => e.activities.any Activity.energy
  | .defence => true
  | .inHouse c ys pc => e.contractingAuthority && InHouse.inHouse c ys pc
  | .cooperation common pub market total =>
    e.contractingAuthority && InHouse.cooperation common pub market total
  | .affiliated a ys new => a.affiliated && turnoverDataOk ys new && eightyPercent ys
  | .jointVenture ex rel jv mem => jointVentureOk ex rel jv mem
  | .research benefits paid => !(benefits && paid)

/-! ## The contract and the scope test -/

/-- A contract of a contracting entity (Arts. 1(2), 15, 16). -/
structure Contract where
  /-- The activity it is awarded for (`none`: another purpose, Art. 19(1)). -/
  purpose : Option Activity
  /-- Art. 19(1): pursuit of the activity in a third country without physical use of a network or
      geographical area within the Union. -/
  thirdCountryNoNetwork : Bool := false
  /-- Type of contract, for the threshold (Art. 15). -/
  procurement : Procurement
  /-- Estimated value net of VAT (Art. 16). -/
  value : Nat
  /-- Exclusions invoked (Arts. 18 to 32). -/
  exclusions : List Exclusion := []
  /-- Art. 34: the activity has been established as directly exposed to competition (see
      `exemptOn` for Art. 35). -/
  exposed : Bool := false
  deriving Repr

/-- Arts. 1, 4, 15, 18 to 34: the Directive applies to the contract. -/
def appliesTo (t : Thresholds) (e : Entity) (c : Contract) : Bool :=
  contractRegime e c.purpose c.thirdCountryNoNetwork == .utilities &&
  t.covered c.procurement c.value &&
  !c.exposed &&
  !(c.exclusions.any (·.applies e))

/-! ## Activities directly exposed to competition (Arts. 34, 35, Annex IV) -/

/-- A request under Art. 35(1). -/
structure ExposureRequest where
  /-- The date the Commission received the request. -/
  received : Date
  /-- Annex IV(1) third subparagraph: the date the complete information was received, if the
      request was incomplete. -/
  completeOn : Option Date := none
  /-- Art. 34(3) first subparagraph: free access to the market is presumed because the Member
      State implemented and applies the legislation of Annex III. -/
  freeAccessPresumed : Bool
  /-- Annex IV(1) second subparagraph: the request is accompanied by a reasoned and substantiated
      position of an independent national authority. -/
  nraPosition : Bool
  /-- Annex IV(1) fourth subparagraph: extension agreed with the requester, in working days. -/
  agreedExtension : Nat := 0
  /-- Annex IV(2): suspension for late or incomplete answers, in working days (assumption). -/
  suspension : Nat := 0
  deriving Repr

/-- Annex IV(1)(a), (b) and second subparagraph: 90 working days where free access is presumed,
    130 otherwise, plus 15 without a position of an independent national authority. -/
def ExposureRequest.basePeriod (r : ExposureRequest) : Nat :=
  (if r.freeAccessPresumed then 90 else 130) + (if r.nraPosition then 0 else 15)

/-- Annex IV(1): the whole period in working days. -/
def ExposureRequest.period (r : ExposureRequest) : Nat :=
  r.basePeriod + r.agreedExtension + r.suspension

/-- Annex IV(1) third subparagraph: the day from which the period runs (it commences on the first
    working day after receipt of the request, or of the complete information). -/
def ExposureRequest.start (r : ExposureRequest) : Nat := (r.completeOn.getD r.received).toDays

/-- Art. 35(3), Annex IV(1): the last day (day number) for the implementing act. -/
def ExposureRequest.deadline (hol : List Date) (r : ExposureRequest) : Nat :=
  addWorkingDays hol r.start r.period

/-- Art. 35(3) second subparagraph: on day `d`, contracts for the activity are no longer subject
    to the Directive: (a) the Commission adopted, within the period, an implementing act
    establishing that Art. 34(1) applies (`decision = some (date, true)`), or (b) it adopted no
    implementing act within the period and the period has expired. A negative act adopted in time
    keeps the activity subject to the Directive; an act adopted late is case (b). -/
def exemptOn (hol : List Date) (r : ExposureRequest) (decision : Option (Date × Bool)) (d : Date) :
    Bool :=
  let dl := r.deadline hol
  match decision with
  | some (adopted, establishes) =>
    if adopted.toDays ≤ dl then establishes && decide (adopted.toDays ≤ d.toDays)
    else decide (dl < d.toDays)
  | none => decide (dl < d.toDays)

/-! ## Choice of procedures (Art. 44) and periodic indicative notices (Art. 67) -/

/-- The procedures of Art. 44. -/
inductive Procedure where
  /-- Art. 45. -/
  | openProcedure
  /-- Art. 46. -/
  | restricted
  /-- Art. 47. -/
  | negotiatedWithCall
  /-- Art. 48. -/
  | competitiveDialogue
  /-- Art. 49. -/
  | innovationPartnership
  /-- Art. 50. -/
  | negotiatedWithoutCall
  deriving DecidableEq, Repr

/-- Art. 50(a) to (j): the cases for a negotiated procedure without prior call for competition. -/
inductive Art50Ground where
  /-- Art. 50(a): no (suitable) tenders or requests in a procedure with a prior call. -/
  | noSuitableTenders
  /-- Art. 50(b): purely research, experiment, study or development. -/
  | research
  /-- Art. 50(c): only one operator (art, technical reasons, exclusive rights). -/
  | singleOperator
  /-- Art. 50(d): extreme urgency brought about by unforeseeable events. -/
  | extremeUrgency
  /-- Art. 50(e): additional deliveries by the original supplier. -/
  | additionalDeliveries
  /-- Art. 50(f): repetition of similar works or services under a basic project. -/
  | repetition
  /-- Art. 50(g): supplies quoted and purchased on a commodity market. -/
  | commodityMarket
  /-- Art. 50(h): bargain purchases. -/
  | bargain
  /-- Art. 50(i): purchases from a supplier winding up or in insolvency. -/
  | windingUp
  /-- Art. 50(j): service contract following a design contest. -/
  | designContest
  deriving DecidableEq, Repr

/-- Art. 44(2), (3), (5): open, restricted and negotiated procedures with prior call, competitive
    dialogues and innovation partnerships are freely available; the negotiated procedure without
    prior call only in the cases of Art. 50. -/
def available (ground : Option Art50Ground) : Procedure → Bool
  | .negotiatedWithoutCall => ground.isSome
  | _ => true

/-- The means of calling for competition (Art. 44(4)). -/
inductive CallMeans where
  /-- Art. 44(4)(a), Art. 67: a periodic indicative notice. -/
  | pin
  /-- Art. 44(4)(b), Art. 68: a notice on the existence of a qualification system. -/
  | qualificationNotice
  /-- Art. 44(4)(c), Art. 69: a contract notice. -/
  | contractNotice
  deriving DecidableEq, Repr

/-- Art. 44(4): which means may call for competition for which procedure. -/
def callAllowed : CallMeans → Procedure → Bool
  | .pin, .restricted | .pin, .negotiatedWithCall => true
  | .qualificationNotice, .restricted | .qualificationNotice, .negotiatedWithCall
  | .qualificationNotice, .competitiveDialogue | .qualificationNotice, .innovationPartnership =>
    true
  | .contractNotice, p => p != .negotiatedWithoutCall
  | _, _ => false

/-- Arts. 45(2)(b), 67(2)(d): the notice was sent between 35 days and 12 months before `later`. -/
def withinPinWindow (pinSent later : Date) : Bool :=
  decide (pinSent.toDays + 35 ≤ later.toDays) &&
  decide (later.toDays ≤ (pinSent.addMonths 12).toDays)

/-- A periodic indicative notice (Art. 67). -/
structure Pin where
  /-- The date it was sent for publication. -/
  sent : Date
  /-- Art. 67(2)(a): it refers specifically to the subject of the contract. -/
  refersSpecifically : Bool := true
  /-- Art. 67(2)(b): it indicates the restricted or negotiated procedure without further call and
      invites expressions of interest. -/
  indicatesProcedure : Bool := true
  /-- Art. 67(2)(c), Art. 45(2)(a): it contains the information of Annex VI Part A section II. -/
  sectionII : Bool := true
  /-- Art. 67(2) second subparagraph: published on a buyer profile. -/
  onBuyerProfile : Bool := false
  deriving Repr

/-- Art. 67(2): the PIN is a valid call for competition for an invitation to confirm interest sent
    on `invitation`. -/
def Pin.validCall (p : Pin) (invitation : Date) : Bool :=
  p.refersSpecifically && p.indicatesProcedure && p.sectionII && !p.onBuyerProfile &&
  withinPinWindow p.sent invitation

/-- Art. 45(2): a PIN not used as a call allows the 15-day open procedure for a contract notice
    sent on `notice`. -/
def Pin.allowsOpenReduction (p : Pin) (notice : Date) : Bool :=
  p.sectionII && withinPinWindow p.sent notice

/-- Art. 67(2) third subparagraph: the PIN covers at most 12 months from transmission, except for
    social and other specific services (Art. 92(1)(b)). -/
def Pin.covers (p : Pin) (social : Bool) (d : Date) : Bool :=
  social || decide (d.toDays ≤ (p.sent.addMonths 12).toDays)

/-! ## Time limits (Arts. 45 to 47, 73) -/

/-- Art. 45 with Art. 73(1): minimum time limit for tenders in an open procedure. The figures are
    those of Art. 27 of Directive 2014/24 (35 days; 30 with electronic submission, Art. 45(4); 15
    with a PIN, Art. 45(2); 15 in urgency, Art. 45(3); five more days where documents are not
    available electronically, except in urgency, Art. 73(1)), so `TimeLimits.openCandidates` is
    reused, its `pin` field standing for the conditions of Art. 45(2). -/
def openMinDays (o : TimeLimits.Options) : Nat :=
  TimeLimits.minOf (TimeLimits.openCandidates o).1 (TimeLimits.openCandidates o).2

/-- Arts. 46(1), 47(1): requests to participate: 30 days as a general rule, in any event not less
    than 15 days (`departs` is the entity's choice to depart from the general rule). -/
def requestsMinDays (departs : Bool) : Nat := if departs then 15 else 30

/-- Arts. 46(2), 47(2): tenders in a restricted or negotiated procedure. The time limit may be set
    by mutual agreement with all selected candidates, giving them the same time (`agreed`); absent
    agreement it is at least 10 days from the invitation to tender. Art. 73(1): five more days
    where documents are not available electronically, but not for an agreed time limit. -/
def tenderMinDays (agreed : Option Nat) (documentsNotElectronic : Bool) : Nat :=
  match agreed with
  | some d => d
  | none => 10 + (if documentsNotElectronic then 5 else 0)

/-- Recital 112, Arts. 45 to 47: a deadline complies with a minimum of `days` days counted from the
    day the notice or invitation was sent, under Regulation 1182/71. -/
def compliant (hol : List Date) (sent deadline : Date) (days : Nat) : Bool :=
  decide (TimeLimits.earliestDeadline hol sent days ≤ deadline.toDays)

/-! ## Modification of contracts (Art. 89) -/

/-- Art. 89(1), (2): the modification is allowed without a new procedure. Same grounds as Art. 72
    of Directive 2014/24 (`Modification.Ground`), but points (b) and (c) apply "irrespective of
    their value" in (b) and with no price cap in (c): no 50 % limit. Art. 89(2) uses the Art. 15
    thresholds and 10 % or 15 % of the initial value, as in `Modification.deMinimis`; Art. 89(3):
    the indexed price is the reference. -/
def allowed (t : Thresholds) (c : Modification.Contract) : Modification.Ground → Bool
  | .reviewClause clear alters => clear && !alters
  | .additional cannot inconv _ => cannot && inconv
  | .unforeseen unf alters _ => unf && !alters
  | .replacement ok => ok
  | .notSubstantial md a b sc nc => !(md || a || b || sc || nc)
  | .deMinimis mods alters => Modification.deMinimis t c mods alters

/-! ## Theorems -/

/-- Art. 4(1): a contracting entity pursues at least one relevant activity. -/
theorem contractingEntity_has_activity (e : Entity) (h : e.isContractingEntity = true) :
    e.activities ≠ [] := by
  intro he
  simp [Entity.isContractingEntity, he] at h

/-- Art. 4(1)(a), (2)(a): an undertaking majority-owned by contracting authorities and pursuing a
    relevant activity is a contracting entity, unless the presumption is rebutted. -/
theorem majority_owned_is_entity (e : Entity) (a : Activity) (hc : e.majorityCapital = true)
    (hr : e.presumptionRebutted = false) (ha : e.activities = [a]) :
    e.isContractingEntity = true := by
  simp [Entity.isContractingEntity, Entity.publicUndertaking, Entity.presumedDominance, hc, hr, ha]

/-- Art. 4(3) second subparagraph: rights granted openly on objective criteria never make a private
    entity a contracting entity. -/
theorem open_rights_not_entity (e : Entity) (hca : e.contractingAuthority = false)
    (hpu : e.publicUndertaking = false) (ho : e.rightsGrantedOpenly = true) :
    e.isContractingEntity = false := by
  simp [Entity.isContractingEntity, Entity.specialOrExclusiveRights, hca, hpu, ho]

/-- Arts. 1(2), 19(1): the Directive governs a contract only if the entity is a contracting entity
    and the contract is awarded for a relevant activity it pursues. -/
theorem utilities_regime_spec (e : Entity) (p : Option Activity) (tc : Bool)
    (h : contractRegime e p tc = .utilities) :
    e.isContractingEntity = true ∧ ∃ a, p = some a ∧ e.activities.contains a = true := by
  cases p with
  | none =>
    unfold contractRegime at h
    cases hca : e.contractingAuthority <;> simp [hca] at h
  | some a =>
    simp only [contractRegime] at h
    cases hc : e.isContractingEntity <;> cases ha : e.activities.contains a <;>
      rw [hc, ha] at h <;> cases hca : e.contractingAuthority <;> cases tc <;>
      simp [hca] at h
    all_goals exact ⟨rfl, a, rfl, ha⟩

/-- Helper for Arts. 4(1)(b), 19(1): a private generator holding an exclusive grid right (not
    granted in an open procedure) that also runs a hotel. -/
def generatorCo : Entity :=
  { rightsLimitingActivity := true, activities := [.electricity] }

/-- Counterexample (Arts. 4(1)(b), 19(1)): an entity can be a contracting entity and still award
    contracts outside the Directive: those not for its relevant activity. Being a contracting
    entity is a status for the relevant activity only. -/
theorem entity_only_for_relevant_activity :
    generatorCo.isContractingEntity = true ∧
    contractRegime generatorCo none false = .outside ∧
    contractRegime generatorCo (some .electricity) false = .utilities := by decide

/-- *Aigner*, C-393/06, operative part 3: a contracting authority which is also a contracting
    entity awards its contracts for other activities under Directive 2014/24, never as a utility. -/
theorem aigner_other_contracts_public (e : Entity) (h : e.contractingAuthority = true) :
    contractRegime e none false = .publicSector := by
  simp [contractRegime, h]

/-- Art. 6(3)(a): where the principal activity cannot be determined between this Directive and
    Directive 2014/24, Directive 2014/24 governs; Art. 6(3)(b), (c): otherwise this Directive. -/
theorem severalActivities_tie :
    severalActivities none .publicSector = .publicSector ∧
    severalActivities none .concessions = .utilities ∧
    severalActivities none .outside = .utilities := by decide

/-- Art. 15: the threshold does not depend on the kind of contracting entity (no central and
    sub-central figures as in Directive 2014/24 Art. 4). -/
theorem util_threshold_authority_free (type : ContractType) (a b : AuthorityKind)
    (d d' x x' : Bool) :
    utilThresholds2026.threshold ⟨type, a, d, x⟩ =
      utilThresholds2026.threshold ⟨type, b, d', x'⟩ := by
  cases type <;> cases a <;> cases b <;> cases d <;> cases d' <;> cases x <;> cases x' <;> decide

/-- Art. 15 compared with Art. 4 of Directive 2014/24 (2026-2027): a utility threshold is never
    lower than the public sector threshold for the same contract. -/
theorem util_threshold_ge_public (p : Procurement) :
    thresholds2026.threshold p ≤ utilThresholds2026.threshold p := by
  cases p with
  | mk type authority defence annexIII =>
    cases type <;> cases authority <;> cases defence <;> cases annexIII <;> decide

/-- Art. 17: the 2025/2150 revision lowered the indexed thresholds: a contract covered in 2024-2025
    is covered at the same value in 2026-2027. -/
theorem util_covered_2024_imp_2026 (p : Procurement) (v : Nat)
    (h : utilThresholds2024.covered p v = true) : utilThresholds2026.covered p v = true := by
  have hle : utilThresholds2026.threshold p ≤ utilThresholds2024.threshold p := by
    cases p with
    | mk type authority defence annexIII =>
      cases type <;> cases authority <;> cases defence <;> cases annexIII <;> decide
  unfold Thresholds.covered at *
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans hle h

/-- Art. 29(4): the affiliated-undertaking exclusion requires at least 80 % of the turnover from
    the group. -/
theorem affiliated_eighty (e : Entity) (a : Affiliation) (ys : List YearTurnover) (n : Bool)
    (h : (Exclusion.affiliated a ys n).applies e = true) :
    80 * sumTotal ys ≤ 100 * sumGroup ys := by
  simp only [Exclusion.applies, eightyPercent, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 29(4): with three years of data and an affiliation, the 80 % test is also sufficient. -/
theorem affiliated_of_eighty (e : Entity) (a : Affiliation) (ys : List YearTurnover)
    (ha : a.affiliated = true) (hl : ys.length = 3) (hp : 0 < sumTotal ys)
    (h : 80 * sumTotal ys ≤ 100 * sumGroup ys) :
    (Exclusion.affiliated a ys false).applies e = true := by
  simp [Exclusion.applies, eightyPercent, turnoverDataOk, ha, hl, hp, h]

/-- Art. 29 against Art. 28: exactly 80 % of the turnover from the group satisfies Art. 29(4)
    ("at least 80 %") but not Art. 28(1)(b) ("more than 80 %", `InHouse.activityTest`). -/
theorem art29_vs_art28 (t : Nat) :
    eightyPercent [⟨80 * t, 100 * t⟩] = true ∧
      InHouse.activityTest [⟨80 * t, 100 * t⟩] = false := by
  refine ⟨?_, InHouse.exactly_80_fails t⟩
  simp only [eightyPercent, sumTotal, sumGroup, List.foldr]
  exact decide_eq_true (by omega)

/-- Art. 29(4): more turnover from the group, with the total growing by the same amount, never
    breaks the 80 % test. -/
theorem eighty_mono (ys : List YearTurnover) (x : Nat) (h : eightyPercent ys = true) :
    eightyPercent (⟨x, x⟩ :: ys) = true := by
  simp only [eightyPercent, sumTotal, sumGroup, List.foldr] at *
  have := of_decide_eq_true h
  exact decide_eq_true (by omega)

/-- Art. 29(4): an excluded affiliate never earns more than 20 % of the turnover outside the
    group. -/
theorem affiliated_outside_le_20 (ys : List YearTurnover) (h : eightyPercent ys = true)
    (hle : sumGroup ys ≤ sumTotal ys) :
    100 * (sumTotal ys - sumGroup ys) ≤ 20 * sumTotal ys := by
  have := of_decide_eq_true h
  rw [Nat.mul_sub]
  omega

/-- Art. 30: a joint venture set up for less than three years never benefits from the
    exclusion. -/
theorem jointVenture_three_years (ex rel : Bool) (jv mem : Nat) (h : jv < 36) :
    jointVentureOk ex rel jv mem = false := by
  simp [jointVentureOk]
  intro _ _ h'
  omega

/-- Arts. 15, 34: the Directive applies only from the threshold, only to contracting entities, and
    an invoked exclusion that applies takes the contract out. -/
theorem appliesTo_spec (t : Thresholds) (e : Entity) (c : Contract) (h : appliesTo t e c = true) :
    e.isContractingEntity = true ∧ t.threshold c.procurement ≤ c.value ∧ c.exposed = false ∧
    ∀ x ∈ c.exclusions, x.applies e = false := by
  simp only [appliesTo, Bool.and_eq_true, beq_iff_eq, Bool.not_eq_true',
    List.any_eq_false] at h
  obtain ⟨⟨⟨hr, hv⟩, hx⟩, he⟩ := h
  refine ⟨(utilities_regime_spec e _ _ hr).1, ?_, hx, ?_⟩
  · simpa [Thresholds.covered] using hv
  · intro x hm
    simpa using he x hm

/-- Annex IV(1): the period is at least 90 working days. -/
theorem period_ge_90 (r : ExposureRequest) : 90 ≤ r.period := by
  unfold ExposureRequest.period ExposureRequest.basePeriod
  split <;> split <;> omega

/-- Annex IV(1): the implementing act is due no earlier than 90 calendar days after the start. -/
theorem deadline_ge_start (hol : List Date) (r : ExposureRequest) :
    r.start + 90 ≤ r.deadline hol := by
  have h1 := le_addWorkingDays hol r.start r.period
  have h2 := period_ge_90 r
  unfold ExposureRequest.deadline
  omega

/-- Annex IV(1) second subparagraph: a request without a position of an independent national
    authority never gets an earlier deadline. -/
theorem no_nra_later (hol : List Date) (r : ExposureRequest) :
    r.deadline hol ≤ ({ r with nraPosition := false }).deadline hol := by
  unfold ExposureRequest.deadline ExposureRequest.start
  apply addWorkingDays_mono
  unfold ExposureRequest.period ExposureRequest.basePeriod
  cases r.nraPosition <;> simp <;> omega

/-- Art. 35(3)(b): Commission silence exempts the activity once the period has expired. -/
theorem silence_exempts (hol : List Date) (r : ExposureRequest) (d : Date)
    (h : r.deadline hol < d.toDays) : exemptOn hol r none d = true := by
  simp [exemptOn, h]

/-- Art. 35(3): a negative implementing act adopted within the period keeps the activity subject to
    the Directive, whatever the date. -/
theorem refusal_in_time (hol : List Date) (r : ExposureRequest) (adopted d : Date)
    (h : adopted.toDays ≤ r.deadline hol) : exemptOn hol r (some (adopted, false)) d = false := by
  simp [exemptOn, h]

/-- Art. 35(3): before the period expires and without a positive act, the activity is still subject
    to the Directive. -/
theorem not_exempt_before_deadline (hol : List Date) (r : ExposureRequest) (d : Date)
    (h : d.toDays ≤ r.deadline hol) : exemptOn hol r none d = false := by
  simp [exemptOn]
  omega

/-- Art. 44(2): the negotiated procedure with prior call for competition is always available to
    utilities (under Directive 2014/24 its counterpart needs the grounds of Art. 26(4)). -/
theorem negotiated_always_available (g : Option Art50Ground) :
    available g .negotiatedWithCall = true := rfl

/-- Arts. 44(5), 50: without an Art. 50 ground, no negotiated procedure without prior call. -/
theorem without_call_needs_ground : available none .negotiatedWithoutCall = false := rfl

/-- Art. 44(4): an open procedure can only be called by a contract notice. -/
theorem open_only_contract_notice (m : CallMeans) (h : callAllowed m .openProcedure = true) :
    m = .contractNotice := by
  cases m <;> simp [callAllowed] at h ⊢

/-- Art. 67(2)(d): a PIN used as a call was sent at least 35 days before the invitation to confirm
    interest. -/
theorem pin_35_days (p : Pin) (inv : Date) (h : p.validCall inv = true) :
    p.sent.toDays + 35 ≤ inv.toDays := by
  simp only [Pin.validCall, withinPinWindow, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2.1

/-- Art. 45: the open procedure time limit for tenders is never below 15 days. -/
theorem open_ge_15 (o : TimeLimits.Options) : 15 ≤ openMinDays o := by
  have := TimeLimits.openCandidates_ge o
  exact TimeLimits.le_minOf 15 _ _ this.1 this.2

/-- Art. 45(1): without reductions, 35 days. -/
theorem open_standard : openMinDays {} = 35 := by decide

/-- Art. 45 with Art. 73(1): reductions only ever shorten the standard 35 days (plus five). -/
theorem open_le_standard (o : TimeLimits.Options) :
    openMinDays o ≤ 35 + TimeLimits.docsExtra o :=
  TimeLimits.minOf_le_head _ _

/-- Arts. 46(1), 47(1): requests to participate never below 15 days. -/
theorem requests_ge_15 (b : Bool) : 15 ≤ requestsMinDays b := by
  cases b <;> decide

/-- Arts. 46(2), 47(2): absent agreement, the tender time limit is never below 10 days. -/
theorem restricted_tenders_ge_10 (docs : Bool) : 10 ≤ tenderMinDays none docs := by
  simp [tenderMinDays]

/-- Counterexample: the 10-day floor does not bind an agreed time limit (Arts. 46(2), 47(2) second
    subparagraph); 7 days agreed with all candidates is allowed, and Art. 73(1) adds nothing. -/
theorem agreed_below_10 : tenderMinDays (some 7) true = 7 ∧ tenderMinDays (some 7) true < 10 := by
  decide

/-- Arts. 46, 47 against Art. 28 of Directive 2014/24: absent agreement, utilities may ask for
    tenders in 10 days, a third of the 30-day public sector standard. -/
theorem utilities_vs_public_restricted :
    tenderMinDays none false = 10 ∧
    TimeLimits.minDays .restricted .tenders {} = some 30 := by decide

/-- Recital 112: a compliant deadline is at least the minimum number of days after sending. -/
theorem compliant_ge (hol : List Date) (sent deadline : Date) (days : Nat)
    (h : compliant hol sent deadline days = true) : sent.toDays + days ≤ deadline.toDays := by
  simp only [compliant, decide_eq_true_eq] at h
  exact Nat.le_trans (days_le_periodEnd hol sent days) h

/-- Art. 89(1)(c): no price cap: a modification for unforeseeable circumstances that does not alter
    the overall nature is allowed whatever its value. -/
theorem unforeseen_no_cap (t : Thresholds) (c : Modification.Contract) (inc : Nat) :
    allowed t c (.unforeseen true false inc) = true := rfl

/-- Every modification allowed under Art. 72 of Directive 2014/24 is allowed under Art. 89. -/
theorem public_allowed_imp_utilities (t : Thresholds) (c : Modification.Contract)
    (g : Modification.Ground) (h : Modification.allowed t c g = true) : allowed t c g = true := by
  cases g <;> simp_all [Modification.allowed, allowed]

/-- A sample works contract of EUR 20 000 000 (helper for Art. 89). -/
def sampleWorks : Modification.Contract :=
  { procurement := ⟨.works, .subCentral, false, true⟩, initialValue := 20000000 }

/-- The converse fails (Art. 89(1)(c) against Art. 72(1)(c) of Directive 2014/24): a 55 %
    increase for unforeseeable circumstances is allowed to a utility, not to a public authority. -/
theorem utilities_beyond_half :
    allowed utilThresholds2026 sampleWorks (.unforeseen true false 11000000) = true ∧
    Modification.allowed thresholds2026 sampleWorks (.unforeseen true false 11000000) = false := by
  decide

/-- Non-vacuity witness (Arts. 4, 15, 29): a municipal water company's EUR 600 000 services
    contract for its water network is subject to the Directive, and the same contract awarded to
    an affiliate earning 85 % of its service turnover from the group is excluded. -/
theorem witness :
    let e : Entity := { majorityCapital := true, activities := [.water] }
    let c : Contract := { purpose := some .water,
                          procurement := ⟨.services, .subCentral, false, true⟩,
                          value := 600000 }
    appliesTo utilThresholds2026 e c = true ∧
    appliesTo utilThresholds2026 e
      { c with exclusions := [.affiliated .consolidated
          [⟨850, 1000⟩, ⟨850, 1000⟩, ⟨850, 1000⟩] false] } = false := by
  decide

end EuLaw.Procurement.Utilities
