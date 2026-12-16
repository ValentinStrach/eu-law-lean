import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Agriculture.VegetableSeed

/-!
# Marketing of vegetable propagating and planting material, Directive 2008/72/EC

Council Directive 2008/72/EC of 15 July 2008 on the marketing of vegetable propagating and
planting material, other than seed (codified version) (OJ L 205, 1.8.2008, p. 28),
ELI <http://data.europa.eu/eli/dir/2008/72/oj>, consolidated version 02008L0072-20220816,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02008L0072-20220816>, retrieved from
CELLAR in December 2026. Amendments checked: M1 Implementing Decision 2013/166/EU (extension of
the Art. 16(2) import derogation; its date is no longer visible, having been replaced by M4),
M2 Implementing Directive 2013/45/EU (no change visible in the consolidated text, Annex II having
been replaced by M3), M3 Implementing Directive (EU) 2019/990 (Annex II replaced, list by
species and groups), M4 Implementing Decision (EU) 2022/1400 (Art. 16(2) date: 31 December 2029).
CELLAR records no amending act after the consolidated version. No judgment of the Court of
Justice is linked to the act by CELLAR. Pending proposals were not checked against their text;
none is modelled.

The species of Annex II are those of Art. 2(1)(b) of Directive 2002/55/EC as modelled in
`EuLaw.Agriculture.VegetableSeed`, whose `Species` type is reused; Art. 9 reuses its variety
acceptance (`acceptable`, `acceptanceExpiry`, `freeFromVarietalRestrictions`). Deadlines use
`EuLaw.Time.Reg1182_71` and entry into force uses `EuLaw.Institutions.OfficialJournal`. Amounts
are in euro cents.

## Checked figures and rules
* Art. 1(1): material other than seed; Art. 1(2): Arts. 2 to 20 and 23 apply to the genera and
  species of Annex II and their hybrids, and to rootstocks and other parts of plants of other
  genera on which such material is or has to be grafted.
* Art. 2: not material shown to be intended for export to third countries, properly identified
  and kept sufficiently isolated.
* Art. 3(a), (b): propagating and planting material; Art. 3(c): supplier, carrying out
  professionally at least one of reproducing, producing, preserving and/or treating and
  marketing; Art. 3(d): marketing includes holding available or in stock; Art. 3(e): responsible
  official body, delegation only to a legal person charged exclusively with specific public
  functions and with no personal interest in the outcome; Art. 3(f) to (h): official measures,
  inspection and statement are those of that body.
* Art. 4: the schedules of Annex I: Part A for planting material, Part B for propagating
  material.
* Art. 5(2): critical points, monitoring methods, sampling in an accredited laboratory, records
  kept at least one year; distributors of material produced and packaged on other premises keep
  only records of buying, selling and/or delivery; Art. 5(2) does not apply to suppliers of small
  quantities to non-professional final consumers. Art. 5(3): immediate report of harmful
  organisms of Directive 2000/29/EC, or of schedule organisms above normal quantities.
* Art. 6(1), (2): accreditation of suppliers and laboratories, renewed for new activities.
* Art. 8(1): marketing only by accredited suppliers and if the schedule is met; Art. 8(2):
  not for trials or scientific purposes, selection work, or preserving genetic diversity.
* Art. 9(1): species also covered by Directive 2002/55/EC: variety accepted under it.
  Art. 9(2): other species: variety officially accepted in at least one Member State, on the
  conditions of Arts. 4 and 5 of that Directive. Art. 9(3): entry in the Common Catalogue.
* Art. 10(1): separate lots while growing and at lifting; Art. 10(2): records of composition
  and origin of mixed lots.
* Art. 11(1): sufficiently homogeneous lots, supplier's document under the schedule, official
  statement clearly separated; Art. 11(2): retail to non-professional final consumers, labelling
  may be confined to product information.
* Art. 12(1): optional exemption of local circulation by small producers from Art. 11 and from
  the controls and official inspection.
* Art. 13: less stringent requirements in temporary supply difficulties, plant health rules
  unaffected.
* Art. 14: no restrictions as regards supplier, plant health, growing medium, inspection, or
  (for varieties in the Common Catalogue) variety, other than those of the Directive. Art. 15:
  no more stringent conditions than the schedules or, failing them, those existing on
  28 April 1992.
* Art. 16(1): equivalence of third-country material in all nine respects listed. Art. 16(2):
  national import conditions until 31 December 2029 (as amended by M4), deferrable per third
  country; at least equivalent to the schedules or, failing them, to domestic production rules.
* Art. 17: official inspection by sampling during production and marketing.
* Art. 19: action to restore compliance or ban marketing; measures against suppliers; Commission
  and Member States notified of a marketing ban; withdrawal once future compliance is
  established with adequate certainty.
* Art. 20: trials and Community comparative tests and trials; Art. 20(5): contribution not above
  the annual appropriations; Art. 20(7): performed only by State authorities or legal persons
  acting under the responsibility of the State.
* Art. 21: committee procedures; one month (Art. 4(3) of Decision 1999/468/EC) and three months
  (Art. 5(6)).
* Art. 24: Arts. 5 to 11, 14, 15, 17, 19 and 23 apply to each genus or species from the date
  fixed when its schedule is drawn up.
* Art. 25 and Annex IV: repeal of Directive 92/33/EEC and correlation table.
* Art. 26: entry into force on the twentieth day after publication (1 August 2008):
  21 August 2008. Art. 27: addressed to the Member States.

## Assumptions
* Annex II groups: for species listed only by some groups (e.g. Foeniculum vulgare, Azoricum
  Group only; Zea mays, Sweet Corn and Popcorn Groups) whether the material belongs to a listed
  group is an input; species listed with "all varieties", and the constructors of `Species`
  that already name a single listed group, need no such input.
* Art. 8(2) disapplies only Art. 8(1); read literally, Art. 9 (varieties) and Art. 11
  (document) still apply to material for trials, selection or genetic diversity.
* Art. 9 requires a variety only for material that itself belongs to an Annex II genus or
  species; rootstocks of other genera (Art. 1(2), second subparagraph) need none.
* Art. 5(2) retention: "at least one year" runs from the date of the record, computed under
  Regulation 1182/71 (Art. 3(2)(c)); the working-day extension of Art. 3(4) is not applied to a
  minimum keeping period.
* Art. 15: a condition "existing on 28 April 1992" is one introduced on or before that date.
* Art. 16(2): a deferral under the second subparagraph can only postpone the date.
* Art. 24: until a date of application is fixed for the genus, the listed articles do not apply;
  whether and when the implementing schedules fixed those dates is an input (not checked here).
* Qualitative duties (critical points, monitoring, homogeneity, equivalence of guarantees) are
  Boolean inputs.

Not modelled: the content of the Annex I schedules (implementing measures), Commission
on-the-spot checks (Art. 7), the detailed rules of Arts. 18 and 22.
-/

namespace EuLaw.Agriculture.VegetablePropagating

open EuLaw.Time
open EuLaw.Agriculture

/-! ## Scope (Arts. 1 and 2, Annex II) -/

/-- Annex II (as replaced by Implementing Directive 2019/990): the genera and species, reusing
    the species of Art. 2(1)(b) of Directive 2002/55/EC, which list the same species. -/
abbrev Species := VegetableSeed.Species

/-- Annex II: species listed by groups only, where it must be checked that the material belongs
    to a listed group (Allium cepa: Cepa and Aggregatum Groups; Apium graveolens: Celery and
    Celeriac Groups; Brassica oleracea, other than cauliflower: Kale, Capitata, Brussels Sprouts,
    Kohlrabi, Savoy Cabbage, Broccoli, Palm Kale and Tronchuda Groups; Cucumis sativus: Cucumber
    and Gherkin Groups; Cynara cardunculus: Globe Artichoke and Cardoon Groups; Foeniculum
    vulgare: Azoricum Group; Petroselinum crispum: Leaf and Root Parsley Groups; Phaseolus
    vulgaris: Dwarf and Climbing French Bean Groups; Pisum sativum: Round, Wrinkled and Sugar Pea
    Groups; Raphanus sativus: Radish and Black Radish Groups; Zea mays: Sweet Corn and Popcorn
    Groups). -/
def groupRestricted : Species → Bool
  | .alliumCepa | .apiumGraveolens | .brassicaOleraceaOther | .cucumisSativus
  | .cynaraCardunculus | .foeniculumVulgare | .petroselinumCrispum | .phaseolusVulgaris
  | .pisumSativum | .raphanusSativus | .zeaMays => true
  | _ => false

/-- Art. 1(1) and (2), Art. 2: the facts on a batch of material that determine scope. -/
structure Material where
  /-- Annex II species of the material itself, `none` for another genus or species. -/
  species : Option Species
  /-- Annex II: the material belongs to one of the groups listed for its species. -/
  inListedGroup : Bool
  /-- Art. 1(1): the material is seed (outside this Directive). -/
  isSeed : Bool
  /-- Art. 1(2), second subparagraph: a rootstock or other part of a plant on which material of
      an Annex II genus or species is, or has to be, grafted. -/
  graftHost : Bool
  /-- Art. 2: shown to be intended for export to third countries, properly identified and kept
      sufficiently isolated. -/
  exportIdentifiedIsolated : Bool
  deriving DecidableEq, Repr

/-- Annex II and Art. 1(2), first subparagraph: the material belongs to a listed genus or
    species (and, where the species is listed by groups, to a listed group). -/
def annexII (m : Material) : Bool :=
  match m.species with
  | some s => !groupRestricted s || m.inListedGroup
  | none => false

/-- Arts. 1 and 2: the Directive applies: not seed, Annex II material or a graft host, and not
    identified and isolated export material. -/
def inScope (m : Material) : Bool :=
  !m.isSeed && (annexII m || m.graftHost) && !m.exportIdentifiedIsolated

/-- Art. 2: material identified and isolated for export is outside the Directive. -/
theorem export_outOfScope (m : Material) (h : m.exportIdentifiedIsolated = true) :
    inScope m = false := by
  simp [inScope, h]

/-- Art. 1(1): seed is outside the Directive (it falls under Directive 2002/55/EC). -/
theorem seed_outOfScope (m : Material) (h : m.isSeed = true) : inScope m = false := by
  simp [inScope, h]

/-- Annex II: a species listed with "all varieties" is covered whatever the group flag. -/
theorem allVarieties_annexII (s : Species) (h : groupRestricted s = false) (g : Bool) :
    annexII ⟨some s, g, false, false, false⟩ = true := by
  simp [annexII, h]

/-! ## Definitions (Art. 3) and schedules (Art. 4) -/

/-- Art. 3(a) and (b): propagating material or planting material. -/
inductive Kind where
  /-- Art. 3(a): parts of plants and plant material, including rootstocks, for propagation. -/
  | propagating
  /-- Art. 3(b): entire plants and parts of plants for planting. -/
  | planting
  deriving DecidableEq, Repr

/-- Art. 4 and Annex I: the parts of the schedules. -/
inductive AnnexIPart where
  /-- Art. 4(a), Annex I Part A: conditions for planting material. -/
  | partA
  /-- Art. 4(b), Annex I Part B: conditions for propagating material. -/
  | partB
  deriving DecidableEq, Repr

/-- Art. 4(a) and (b): the part of the schedule that applies to each kind of material. -/
def schedulePart : Kind → AnnexIPart
  | .planting => .partA
  | .propagating => .partB

/-- Art. 3(c): activities of a supplier. -/
inductive Activity where
  /-- Art. 3(c): reproducing. -/
  | reproducing
  /-- Art. 3(c): producing. -/
  | producing
  /-- Art. 3(c): preserving and/or treating. -/
  | preservingOrTreating
  /-- Art. 3(c): marketing. -/
  | marketing
  deriving DecidableEq, Repr

/-- Art. 3(c): a supplier carries out professionally at least one of the listed activities. -/
def isSupplier (professional : Bool) (activities : List Activity) : Bool :=
  professional && !activities.isEmpty

/-- Art. 3(d): the acts that constitute marketing. -/
inductive MarketingAct where
  /-- Art. 3(d): holding available. -/
  | holdingAvailable
  /-- Art. 3(d): holding in stock. -/
  | holdingInStock
  /-- Art. 3(d): displaying or offering for sale. -/
  | displayingOrOffering
  /-- Art. 3(d): selling. -/
  | selling
  /-- Art. 3(d): delivering to another person, in whatever form. -/
  | delivering
  deriving DecidableEq, Repr

/-- Art. 3(d): any one of the listed acts is marketing; there is no exception for supply to
    official testing bodies (unlike Art. 2(1)(a) of Directive 2002/55/EC). -/
def isMarketing (acts : List MarketingAct) : Bool := !acts.isEmpty

/-- Art. 3(d): holding in stock alone is marketing. -/
theorem stock_is_marketing : isMarketing [.holdingInStock] = true := rfl

/-- Art. 3(e): the bodies that may act as responsible official body. -/
inductive Body where
  /-- Art. 3(e)(i): the sole and central authority. -/
  | central
  /-- Art. 3(e)(ii): a State authority at national level. -/
  | stateNational
  /-- Art. 3(e)(ii): a State authority at regional level, under national supervision. -/
  | stateRegional (underNationalSupervision : Bool)
  /-- Art. 3(e), second subparagraph: delegate; facts: legal person, charged exclusively with
      specific public functions under an officially approved statute, personal interest of the
      person or its members in the outcome. -/
  | delegate (legalPerson exclusivelyPublic personalInterest : Bool)
  /-- Art. 3(e), fourth subparagraph: another legal person established on behalf of a body,
      approved under Art. 21(2); facts: approved, personal interest. -/
  | approved (approvedArt21_2 personalInterest : Bool)
  deriving DecidableEq, Repr

/-- Art. 3(e): whether the body may carry out the tasks of the responsible official body. -/
def Body.qualifies : Body → Bool
  | .central => true
  | .stateNational => true
  | .stateRegional s => s
  | .delegate lp ex pi => lp && ex && !pi
  | .approved a pi => a && !pi

/-- Art. 3(e): a delegate with a personal interest in the outcome never qualifies. -/
theorem interested_delegate (lp ex : Bool) : (Body.delegate lp ex true).qualifies = false := by
  simp [Body.qualifies]

/-- Art. 3(g): an inspection is official only if carried out by a qualifying responsible
    official body. -/
def isOfficialInspection (b : Body) : Bool := b.qualifies

/-! ## Supplier checks and records (Art. 5) -/

/-- Art. 5(2): who may carry out the supplier's checks. -/
inductive Checker where
  /-- Art. 5(2): the supplier itself. -/
  | self
  /-- Art. 5(2): an accredited supplier. -/
  | accreditedSupplier
  /-- Art. 5(2): a responsible official body. -/
  | officialBody
  /-- Any other person (not allowed). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(2): the checks are carried out by the supplier, an accredited supplier or a
    responsible official body. -/
def checkerOk : Checker → Bool
  | .other => false
  | _ => true

/-- Art. 5(2): the duties a supplier may have. -/
inductive Duty where
  /-- Art. 5(2), first indent: identify critical points. -/
  | identifyCriticalPoints
  /-- Art. 5(2), second indent: monitoring and checking methods. -/
  | monitorCriticalPoints
  /-- Art. 5(2), third indent: samples analysed in an accredited laboratory. -/
  | laboratorySampling
  /-- Art. 5(2), fourth indent: records of the above and of production and marketing. -/
  | fullRecords
  /-- Art. 5(2), second subparagraph: records of buying, selling and/or delivery only. -/
  | tradeRecords
  deriving DecidableEq, Repr

/-- Art. 5(2): profile of the supplier's activity. -/
structure SupplierProfile where
  /-- Art. 5(2), second subparagraph: activity confined to distribution of material produced
      and packaged on premises other than the supplier's own. -/
  distributorOnly : Bool
  /-- Art. 5(2), third subparagraph: activity confined to the supply of small quantities to
      non-professional final consumers. -/
  smallQuantitiesToConsumers : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): the duties that apply to a supplier with the given profile. -/
def art5Duties (p : SupplierProfile) : List Duty :=
  if p.smallQuantitiesToConsumers then []
  else if p.distributorOnly then [.tradeRecords]
  else [.identifyCriticalPoints, .monitorCriticalPoints, .laboratorySampling, .fullRecords]

/-- Art. 5(2): a producer (neither exemption) has the four check duties. -/
theorem producer_duties : art5Duties ⟨false, false⟩ =
    [.identifyCriticalPoints, .monitorCriticalPoints, .laboratorySampling, .fullRecords] := rfl

/-- Art. 5(2), third subparagraph: the small-quantities exemption prevails. -/
theorem small_quantities_exempt (d : Bool) : art5Duties ⟨d, true⟩ = [] := by
  simp [art5Duties]

/-- Art. 5(2), fourth indent: last day of the minimum keeping period of one year from the date
    of the record (Regulation 1182/71, Art. 3(2)(c)), as a day number. -/
def retentionLastDay (recorded : Date) : Nat :=
  Reg1182_71.Period.lastDay recorded (.years 1)

/-- Art. 5(2), fourth indent: documents and records may be discarded only after the one-year
    period. -/
def mayDiscard (recorded d : Date) : Bool := decide (retentionLastDay recorded < d.toDays)

/-- Art. 5(2): a record may not be discarded on the day it is made or before. -/
theorem not_discard_early {recorded d : Date} (hv : recorded.Valid) (h : d.toDays ≤ recorded.toDays) :
    mayDiscard recorded d = false := by
  unfold mayDiscard retentionLastDay Reg1182_71.Period.lastDay
  have := Date.toDays_le_addMonths hv (12 * 1)
  simp only [decide_eq_false_iff_not]
  omega

/-- Art. 5(2): once the period has run, the record may be discarded on any later day. -/
theorem mayDiscard_mono {recorded a b : Date} (hab : a.toDays ≤ b.toDays)
    (h : mayDiscard recorded a = true) : mayDiscard recorded b = true := by
  simp only [mayDiscard, decide_eq_true_eq] at *
  omega

/-- Art. 5(3): the supplier must report immediately to the responsible official body: a harmful
    organism of Directive 2000/29/EC, or a schedule organism in quantities greater than those
    normally allowed. -/
def mustReport (quarantineOrganism : Bool) (scheduleCount normalAllowance : Nat) : Bool :=
  quarantineOrganism || decide (normalAllowance < scheduleCount)

/-- Art. 5(3): more schedule organisms never remove the duty to report. -/
theorem mustReport_mono (q : Bool) {a b : Nat} (n : Nat) (hab : a ≤ b)
    (h : mustReport q a n = true) : mustReport q b n = true := by
  simp only [mustReport, Bool.or_eq_true, decide_eq_true_eq] at *
  rcases h with h | h
  · exact Or.inl h
  · exact Or.inr (by omega)

/-! ## Accreditation (Art. 6) -/

/-- Art. 6(1) and (2): accreditation must be renewed when the supplier or laboratory plans an
    activity not covered by its accreditation. -/
def renewalNeeded {α : Type} [DecidableEq α] (accredited planned : List α) : Bool :=
  planned.any (fun a => !accredited.contains a)

/-- Art. 6(1): no renewal for activities already accredited. -/
theorem no_renewal_same (acc : List Activity) : renewalNeeded acc acc = false := by
  simp [renewalNeeded]

/-- Art. 6(1) and (2): accreditation is granted once production methods and establishments (or
    laboratory methods and establishments) are verified to meet the requirements. -/
def accreditable (methodsOk establishmentsOk : Bool) : Bool := methodsOk && establishmentsOk

/-! ## Marketing conditions (Arts. 8 to 11) -/

/-- Art. 8(2): the purpose for which the material is intended. -/
inductive Purpose where
  /-- Ordinary marketing. -/
  | ordinary
  /-- Art. 8(2)(a): trials or scientific purposes. -/
  | trialsOrScience
  /-- Art. 8(2)(b): selection work. -/
  | selectionWork
  /-- Art. 8(2)(c): measures aimed at preserving genetic diversity. -/
  | geneticDiversity
  deriving DecidableEq, Repr

/-- Art. 8(2): Art. 8(1) does not apply to the three special purposes. -/
def art8Exempt : Purpose → Bool
  | .ordinary => false
  | _ => true

/-- Art. 8(1): marketed only by accredited suppliers and if the schedule requirements are met,
    unless Art. 8(2) applies. -/
def art8Ok (p : Purpose) (accreditedSupplier meetsSchedule : Bool) : Bool :=
  art8Exempt p || (accreditedSupplier && meetsSchedule)

/-- Art. 13: the schedule requirement, with the less stringent requirements of a measure for
    temporary supply difficulties, which never affects the plant health rules. -/
def scheduleMet (full relaxed measureAdopted plantHealthOk : Bool) : Bool :=
  plantHealthOk && (full || (measureAdopted && relaxed))

/-- Art. 13: no temporary measure overrides the plant health rules. -/
theorem art13_plantHealth (f r m : Bool) : scheduleMet f r m false = false := by
  simp [scheduleMet]

/-- Art. 9: the facts on the variety of the material. -/
structure VarietyFacts where
  /-- Art. 9(1): the genus or species is also covered by Directive 2002/55/EC. -/
  coveredBy2002_55 : Bool
  /-- Art. 9(1): the variety is accepted in accordance with Directive 2002/55/EC. -/
  acceptedUnder2002_55 : Bool
  /-- Art. 9(2): the variety is officially accepted in at least one Member State. -/
  acceptedInOneMemberState : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2): the variety condition for material of an Annex II genus or species. -/
def varietyOk (annexIIMaterial : Bool) (v : VarietyFacts) : Bool :=
  if !annexIIMaterial then true
  else if v.coveredBy2002_55 then v.acceptedUnder2002_55 else v.acceptedInOneMemberState

/-- Art. 9(1): for species also under Directive 2002/55/EC, acceptance in a Member State outside
    that Directive does not suffice. -/
theorem art9_1_needs_2002_55 (v : VarietyFacts) (hc : v.coveredBy2002_55 = true)
    (ha : v.acceptedUnder2002_55 = false) : varietyOk true v = false := by
  simp [varietyOk, hc, ha]

/-- Art. 9(2), second subparagraph: conditions for acceptance are those of Arts. 4 and 5 (and
    the procedure of Art. 7, mutatis mutandis) of Directive 2002/55/EC. -/
def art9_2Acceptable (a : VegetableSeed.VarietyApplication) : Bool := VegetableSeed.acceptable a

/-- Art. 9(2), third subparagraph, applying Art. 12(1) of Directive 2002/55/EC: end of validity
    of an acceptance. -/
def acceptanceExpiry (accepted : Date) : Date := VegetableSeed.acceptanceExpiry accepted

/-- Art. 9(3) and Art. 14(2): a variety entered in the Common Catalogue is free of varietal
    restrictions from its publication (Art. 17 of Directive 2002/55/EC). -/
def freeOfVarietalRestrictions (published : Option Date) (d : Date) : Bool :=
  VegetableSeed.freeFromVarietalRestrictions published d

/-- Art. 10: the facts on lots. -/
structure LotFacts where
  /-- Art. 10(1): kept in separate lots while growing and during lifting or removal. -/
  keptSeparate : Bool
  /-- Art. 10(2): material of different origins put together or mixed. -/
  mixed : Bool
  /-- Art. 10(2): records of the composition of the lot. -/
  compositionRecorded : Bool
  /-- Art. 10(2): records of the origin of the individual components. -/
  originsRecorded : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1) and (2): lot separation and records of mixed lots. -/
def art10Ok (l : LotFacts) : Bool :=
  l.keptSeparate && (!l.mixed || (l.compositionRecorded && l.originsRecorded))

/-- Art. 11(1): the supplier's document. -/
structure Document where
  /-- Art. 11(1): made out by the supplier. -/
  bySupplier : Bool
  /-- Art. 11(1): in accordance with the conditions of the schedule under Art. 4. -/
  perSchedule : Bool
  /-- Art. 11(1): an official statement appears on it. -/
  officialStatement : Bool
  /-- Art. 11(1): the official statement is clearly separated from all other contents. -/
  statementSeparated : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1): the supplier's document is in order. -/
def documentOk (d : Document) : Bool :=
  d.bySupplier && d.perSchedule && (!d.officialStatement || d.statementSeparated)

/-- Art. 11(1): an official statement mixed in with the other contents is not in order. -/
theorem statement_not_separated (d : Document) (h1 : d.officialStatement = true)
    (h2 : d.statementSeparated = false) : documentOk d = false := by
  simp [documentOk, h1, h2]

/-- Art. 11(1) and (2): labelling meets the schedule, or, for supply by a retailer to a
    non-professional final consumer, gives appropriate product information. -/
def labellingOk (retailToConsumer fullSchedule productInformation : Bool) : Bool :=
  fullSchedule || (retailToConsumer && productInformation)

/-- Art. 12(1)(a): local circulation: a small producer all of whose production and sales are for
    final use by non-professional persons on the local market. -/
def localCirculation (smallProducer allForLocalNonProfessionals : Bool) : Bool :=
  smallProducer && allForLocalNonProfessionals

/-- Art. 12(1): the exemptions used by the Member State apply to local circulation only:
    (a) from Art. 11, (b) from the controls and official inspection. -/
def art12Exempt (memberStateUses : Bool) (smallProducer allLocal : Bool) : Bool :=
  memberStateUses && localCirculation smallProducer allLocal

/-! ## Date of application (Art. 24) -/

/-- Art. 24: the articles whose application to a genus or species depends on the date fixed when
    its schedule is drawn up. -/
def deferredArticles : List Nat := [5, 6, 7, 8, 9, 10, 11, 14, 15, 17, 19, 23]

/-- Art. 24: an article applies to a genus or species on day `d`. -/
def articleApplies (art : Nat) (fixed : Option Date) (d : Date) : Bool :=
  if deferredArticles.contains art then
    match fixed with
    | some f => decide (f.toDays ≤ d.toDays)
    | none => false
  else true

/-- Art. 24: Art. 16 (third-country equivalence) does not depend on a date of application. -/
theorem art16_not_deferred (f : Option Date) (d : Date) : articleApplies 16 f d = true := rfl

/-! ## Marketing verdict (Arts. 1, 2, 8 to 12, 24) -/

/-- Arts. 8 to 12: a proposed marketing of material. -/
structure Case where
  /-- Arts. 1 and 2: the material. -/
  material : Material
  /-- Art. 8(2): purpose. -/
  purpose : Purpose
  /-- Art. 8(1) and Art. 6(1): the supplier is accredited. -/
  accreditedSupplier : Bool
  /-- Art. 8(1) and Art. 13: the schedule requirements are met. -/
  meetsSchedule : Bool
  /-- Art. 9: variety facts. -/
  variety : VarietyFacts
  /-- Art. 10: lot facts. -/
  lots : LotFacts
  /-- Art. 11(1): sufficiently homogeneous lots. -/
  homogeneous : Bool
  /-- Art. 11(1): the supplier's document. -/
  document : Document
  /-- Art. 12(1)(a): exempt local circulation. -/
  localExempt : Bool
  /-- Art. 24: date of application fixed for the genus or species. -/
  applicationDate : Option Date
  /-- Day of the marketing. -/
  date : Date
  deriving DecidableEq, Repr

/-- Arts. 8 to 11: grounds for refusing the marketing. -/
inductive Refusal where
  /-- Art. 8(1): not an accredited supplier. -/
  | notAccredited
  /-- Art. 8(1): schedule requirements not met. -/
  | scheduleNotMet
  /-- Art. 9: variety not accepted. -/
  | varietyNotAccepted
  /-- Art. 10: lots not kept separate or mixed lots without records. -/
  | lots
  /-- Art. 11(1): lot not homogeneous or document not in order. -/
  | document
  deriving DecidableEq, Repr

/-- Arts. 1, 2, 8 to 12 and 24: outcome of a proposed marketing. -/
inductive Verdict where
  /-- Arts. 1 and 2: outside the Directive. -/
  | outOfScope
  /-- Art. 24: the marketing articles do not yet apply to the genus or species. -/
  | notYetApplicable
  /-- Marketing permitted. -/
  | permitted
  /-- Marketing refused on the given ground. -/
  | refused (r : Refusal)
  deriving DecidableEq, Repr

/-- Arts. 1, 2, 8 to 12 and 24: the marketing verdict, checking the grounds in text order. -/
def verdict (c : Case) : Verdict :=
  if !inScope c.material then .outOfScope
  else if !articleApplies 8 c.applicationDate c.date then .notYetApplicable
  else if !art8Exempt c.purpose && !c.accreditedSupplier then .refused .notAccredited
  else if !art8Exempt c.purpose && !c.meetsSchedule then .refused .scheduleNotMet
  else if !varietyOk (annexII c.material) c.variety then .refused .varietyNotAccepted
  else if !art10Ok c.lots then .refused .lots
  else if !c.localExempt && !(c.homogeneous && documentOk c.document) then .refused .document
  else .permitted

/-- Art. 8(1): permitted ordinary marketing is by an accredited supplier meeting the schedule. -/
theorem permitted_ordinary (c : Case) (hp : c.purpose = .ordinary)
    (h : verdict c = .permitted) : c.accreditedSupplier = true ∧ c.meetsSchedule = true := by
  unfold verdict at h
  simp only [hp, art8Exempt] at h
  by_cases h1 : inScope c.material <;> simp [h1] at h
  by_cases h2 : articleApplies 8 c.applicationDate c.date <;> simp [h2] at h
  by_cases h3 : c.accreditedSupplier <;> simp [h3] at h
  by_cases h4 : c.meetsSchedule <;> simp [h4] at h
  exact ⟨h3, h4⟩

/-- Art. 9: permitted marketing of Annex II material satisfies the variety condition. -/
theorem permitted_variety (c : Case) (h : verdict c = .permitted) :
    varietyOk (annexII c.material) c.variety = true := by
  cases hv : varietyOk (annexII c.material) c.variety
  · exfalso
    unfold verdict at h
    rw [hv] at h
    by_cases h1 : inScope c.material <;> by_cases h2 : articleApplies 8 c.applicationDate c.date <;>
      by_cases h3 : art8Exempt c.purpose <;> by_cases h4 : c.accreditedSupplier <;>
      by_cases h5 : c.meetsSchedule <;> simp_all
  · rfl

/-- Art. 2: export material is never subject to the marketing rules. -/
theorem verdict_export (c : Case) (h : c.material.exportIdentifiedIsolated = true) :
    verdict c = .outOfScope := by
  simp [verdict, export_outOfScope c.material h]

/-- Art. 9: a rootstock of another genus on which tomato is grafted needs no accepted variety. -/
theorem graftHost_no_variety (v : VarietyFacts) :
    varietyOk (annexII ⟨none, false, false, true, false⟩) v = true := rfl

/-- Witness for Arts. 8 to 11: tomato planting material marketed in 2027 by an accredited
    supplier, variety accepted under Directive 2002/55/EC, all conditions met. -/
def witnessCase : Case :=
  ⟨⟨some .solanumLycopersicum, false, false, false, false⟩, .ordinary, true, true,
    ⟨true, true, false⟩, ⟨true, false, false, false⟩, true, ⟨true, true, false, false⟩, false,
    some ⟨1993, 1, 1⟩, ⟨2027, 3, 15⟩⟩

/-- Non-vacuity of Arts. 8 to 11: some marketing is permitted. -/
theorem exists_permitted : ∃ c, verdict c = .permitted := ⟨witnessCase, by decide⟩

/-- Art. 8(2) read literally: material for selection work is exempt from Art. 8(1) but still
    needs an accepted variety (Art. 9). -/
theorem selection_still_needs_variety :
    verdict ⟨witnessCase.material, .selectionWork, false, witnessCase.meetsSchedule,
      ⟨true, false, false⟩, witnessCase.lots, true, witnessCase.document, false,
      witnessCase.applicationDate, witnessCase.date⟩ = .refused .varietyNotAccepted := by
  decide

/-! ## Free movement (Arts. 14 and 15) -/

/-- Art. 14(1): aspects on which no restriction other than those of the Directive may be
    imposed on compliant material. -/
inductive Aspect where
  /-- Art. 14(1): supplier. -/
  | supplier
  /-- Art. 14(1): plant health. -/
  | plantHealth
  /-- Art. 14(1): growing medium. -/
  | growingMedium
  /-- Art. 14(1): inspection arrangements. -/
  | inspection
  /-- Art. 14(2): variety (Common Catalogue varieties). -/
  | variety
  deriving DecidableEq, Repr

/-- Art. 14: a restriction on compliant material on a protected aspect is lawful only if laid
    down in the Directive; a varietal restriction is barred only for Common Catalogue
    varieties. -/
def restrictionLawful (a : Aspect) (compliant inCommonCatalogue laidDownInDirective : Bool) :
    Bool :=
  match a with
  | .variety => !inCommonCatalogue || laidDownInDirective
  | _ => !compliant || laidDownInDirective

/-- Art. 15: the reference date for conditions existing before the schedules. -/
def art15ReferenceDate : Date := ⟨1992, 4, 28⟩

/-- Art. 15: a national condition on Annex II products is allowed only if laid down in a
    schedule or, where no schedule exists, existing on 28 April 1992 (introduced on or before
    that date). -/
def art15ConditionAllowed (scheduleExists inSchedule : Bool) (introduced : Option Date) : Bool :=
  if scheduleExists then inSchedule
  else match introduced with
    | some d => decide (d.toDays ≤ art15ReferenceDate.toDays)
    | none => false

/-- Art. 15: a condition introduced after 28 April 1992 without a schedule is not allowed. -/
theorem art15_new_condition :
    art15ConditionAllowed false false (some ⟨1995, 1, 1⟩) = false := by decide

/-! ## Third countries (Art. 16) -/

/-- Art. 16(1): the respects in which third-country material must afford the same guarantees. -/
inductive Guarantee where
  /-- Art. 16(1): obligations on the supplier. -/
  | supplierObligations
  /-- Art. 16(1): identity. -/
  | identity
  /-- Art. 16(1): characteristics. -/
  | characteristics
  /-- Art. 16(1): plant health. -/
  | plantHealth
  /-- Art. 16(1): growing medium. -/
  | growingMedium
  /-- Art. 16(1): packaging. -/
  | packaging
  /-- Art. 16(1): inspection arrangements. -/
  | inspection
  /-- Art. 16(1): marking. -/
  | marking
  /-- Art. 16(1): sealing. -/
  | sealing
  deriving DecidableEq, Repr

/-- Art. 16(1): all the respects listed. -/
def allGuarantees : List Guarantee :=
  [.supplierObligations, .identity, .characteristics, .plantHealth, .growingMedium, .packaging,
    .inspection, .marking, .sealing]

/-- Art. 16(1): nine respects. -/
theorem allGuarantees_length : allGuarantees.length = 9 := rfl

/-- Art. 16(1): equivalence requires the same guarantees "in all these respects". -/
def equivalent (afforded : List Guarantee) : Bool := allGuarantees.all afforded.contains

/-- Art. 16(1): missing sealing guarantees prevents equivalence. -/
theorem no_sealing_not_equivalent :
    equivalent (allGuarantees.filter (· != .sealing)) = false := by decide

/-- Art. 16(2), as amended by Implementing Decision 2022/1400: end of the national import
    regime pending the equivalence decision. -/
def nationalImportEnd : Date := ⟨2029, 12, 31⟩

/-- Art. 16(2), second subparagraph: the date as possibly deferred for a third country. -/
def importEnd (deferred : Option Date) : Date :=
  match deferred with
  | some x => if nationalImportEnd.toDays ≤ x.toDays then x else nationalImportEnd
  | none => nationalImportEnd

/-- Art. 16(2): a deferral never brings the date forward. -/
theorem importEnd_ge (deferred : Option Date) :
    nationalImportEnd.toDays ≤ (importEnd deferred).toDays := by
  unfold importEnd
  split
  · split <;> omega
  · omega

/-- Art. 16(2): a Member State may apply its own import conditions on day `d` while no
    equivalence decision has been taken and the (deferred) date has not passed. -/
def nationalImportAllowed (decisionTaken : Bool) (deferred : Option Date) (d : Date) : Bool :=
  !decisionTaken && decide (d.toDays ≤ (importEnd deferred).toDays)

/-- Art. 16(2): national conditions are allowed on 31 December 2029 but not on 1 January 2030
    (without deferral). -/
theorem import_window :
    nationalImportAllowed false none ⟨2029, 12, 31⟩ = true ∧
      nationalImportAllowed false none ⟨2030, 1, 1⟩ = false := by decide

/-- Art. 16(2), first subparagraph: national import conditions at least equivalent to those of
    the schedules or, failing them, to those for production in the Member State. -/
def importConditionsOk (scheduleHasConditions eqSchedule eqDomestic : Bool) : Bool :=
  if scheduleHasConditions then eqSchedule else eqDomestic

/-! ## Official control (Arts. 17, 19 and 20) -/

/-- Art. 17: official inspection by sampling during both production and marketing. -/
def art17Ok (duringProduction duringMarketing : Bool) : Bool :=
  duringProduction && duringMarketing

/-- Art. 19(1): what supervision, inspection or trials find. -/
inductive Finding where
  /-- The material complies. -/
  | compliant
  /-- Non-compliant, but compliance can be ensured. -/
  | remediable
  /-- Non-compliant and compliance is not possible. -/
  | irremediable
  deriving DecidableEq, Repr

/-- Art. 19(1): action of the responsible official body. -/
inductive Action where
  /-- No action. -/
  | none
  /-- Art. 19(1): appropriate action to ensure compliance. -/
  | ensureCompliance
  /-- Art. 19(1): ban on marketing in the Community. -/
  | banMarketing
  deriving DecidableEq, Repr

/-- Art. 19(1): the action that follows a finding. -/
def art19Action : Finding → Action
  | .compliant => .none
  | .remediable => .ensureCompliance
  | .irremediable => .banMarketing

/-- Art. 19(1): a ban only when compliance is not possible. -/
theorem ban_only_irremediable (f : Finding) (h : art19Action f = .banMarketing) :
    f = .irremediable := by
  cases f <;> simp_all [art19Action]

/-- Art. 19(2): recipients of the notification that a supplier is forbidden to market. -/
inductive Recipient where
  /-- Art. 19(2): the Commission. -/
  | commission
  /-- Art. 19(2): the competent national authorities in the Member States. -/
  | nationalAuthorities
  deriving DecidableEq, Repr

/-- Art. 19(2): notification required when the supplier is forbidden to market. -/
def notifications (supplierForbidden : Bool) : List Recipient :=
  if supplierForbidden then [.commission, .nationalAuthorities] else []

/-- Art. 19(3): a measure against a supplier stays in force until future compliance is
    established with adequate certainty. -/
def measureInForce (taken futureComplianceEstablished : Bool) : Bool :=
  taken && !futureComplianceEstablished

/-- Art. 20(7): who may perform Community comparative tests and trials. -/
inductive Performer where
  /-- Art. 20(7): a State authority. -/
  | stateAuthority
  /-- Art. 20(7): a legal person acting under the responsibility of the State. -/
  | legalPersonUnderState
  /-- Any other person. -/
  | privateBody
  deriving DecidableEq, Repr

/-- Art. 20(7): only State authorities or legal persons acting under the State's
    responsibility. -/
def performerOk : Performer → Bool
  | .privateBody => false
  | _ => true

/-- Art. 20(5): the Community contribution (cents) does not exceed the annual appropriations. -/
def contributionOk (contribution appropriations : Nat) : Bool :=
  decide (contribution ≤ appropriations)

/-- Art. 20(5): a smaller contribution remains within the appropriations. -/
theorem contributionOk_anti {a b n : Nat} (hab : a ≤ b) (h : contributionOk b n = true) :
    contributionOk a n = true := by
  simp only [contributionOk, decide_eq_true_eq] at *
  omega

/-- Art. 20(2): optional contents of the comparative tests and trials. -/
inductive TrialContent where
  /-- Art. 20(2), first indent: material produced in third countries. -/
  | thirdCountry
  /-- Art. 20(2), second indent: material suitable for organic farming. -/
  | organic
  /-- Art. 20(2), third indent: material marketed for preserving genetic diversity. -/
  | geneticDiversity
  deriving DecidableEq, Repr

/-! ## Committee (Arts. 21 and 22) -/

/-- Art. 21(2) and (3): the procedures. -/
inductive Procedure where
  /-- Art. 21(2): Arts. 4 and 7 of Decision 1999/468/EC (management). -/
  | art21_2
  /-- Art. 21(3): Arts. 5 and 7 of Decision 1999/468/EC (regulatory). -/
  | art21_3
  deriving DecidableEq, Repr

/-- Art. 21(2) and (3): the period, in months: one month (Art. 4(3) of Decision 1999/468/EC)
    and three months (Art. 5(6)). -/
def periodMonths : Procedure → Nat
  | .art21_2 => 1
  | .art21_3 => 3

/-- Art. 21(2) and (3): last day of the period from the referral (Regulation 1182/71). -/
def periodLastDay (referral : Date) (p : Procedure) : Nat :=
  Reg1182_71.Period.lastDay referral (.months (periodMonths p))

/-- Arts. 1(3), 4, 13, 16(1), 22 and 24: the matters decided under the committee procedures. -/
inductive Matter where
  /-- Art. 1(3): amendments to Annex II. -/
  | annexIIAmendment
  /-- Art. 4: establishing the schedules. -/
  | schedules
  /-- Art. 22: amendments to the schedules and implementing rules. -/
  | scheduleAmendment
  /-- Art. 16(1): third-country equivalence. -/
  | equivalence
  /-- Art. 13: temporary difficulties in supply. -/
  | temporaryDifficulties
  /-- Art. 24: date of application for a genus or species. -/
  | applicationDate
  deriving DecidableEq, Repr

/-- Arts. 1(3), 4, 13, 16(1), 22 and 24: the procedure for each matter. -/
def procedureFor : Matter → Procedure
  | .annexIIAmendment | .schedules => .art21_3
  | _ => .art21_2

/-! ## Repeal and final provisions (Arts. 25 to 27) -/

/-- Art. 25 and Annex IV: the article of this Directive corresponding (wholly or for its main
    part) to an article of repealed Directive 92/33/EEC. -/
def correlation (n : Nat) : Option Nat :=
  if 1 ≤ n ∧ n ≤ 21 then some n
  else match n with
    | 22 => some 21
    | 23 => some 22
    | 24 => some 23
    | 25 => some 24
    | 26 => some 27
    | _ => none

/-- Annex IV: Art. 26 of Directive 92/33/EEC corresponds to Art. 27 of this Directive. -/
theorem correlation_26 : correlation 26 = some 27 := by decide

/-- Art. 26: publication in OJ L 205 of 1 August 2008. -/
def published : Date := ⟨2008, 8, 1⟩

/-- Art. 26: entry into force on the twentieth day following publication: 21 August 2008. -/
theorem entryIntoForce_2008 :
    Institutions.OfficialJournal.entryIntoForce published none = ⟨2008, 8, 21⟩ := by
  decide

/-- Art. 27: the Directive is addressed to the Member States. -/
def addressedToMemberStates : Bool := true

/-! ## Wave completion: Arts. 4, 6, 7, 13, 17, 18, 20 and 23 -/

/-- Art. 4: a schedule is needed for every Annex II genus or species, and for rootstocks of
    other genera when Annex II material is or has to be grafted on them. -/
def scheduleRequired (annexIIGenus rootstockForAnnexII : Bool) : Bool := annexIIGenus || rootstockForAnnexII

/-- Art. 4(a)-(b): planting material conditions go to Annex I Part A, propagating material to
    Part B. -/
def annexIPartFor (planting : Bool) : String := if planting then "Annex I, Part A" else "Annex I, Part B"

/-- Art. 6(2): laboratories are accredited after verification and re-accredited for new
    activities. -/
def laboratoryRenewal (newActivity : Bool) : Bool := newActivity

/-- Art. 6(3)-(4): action when requirements cease to be met, taking account of Art. 7 checks;
    free access at all times. -/
def art6Action (requirementsMet : Bool) : Bool := !requirementsMet
def supervisorFreeAccess : Bool := true

/-- Art. 7(1): Commission on-the-spot checks only as far as necessary for uniform application,
    with the Member State's assistance; results go to the Member States. -/
def art7CheckAllowed (necessaryForUniformity : Bool) : Bool := necessaryForUniformity

/-- Art. 13: temporary supply difficulties allow less stringent requirements, plant health rules
    unaffected. -/
def art13MeasureAllowed (temporaryDifficulty : Bool) : Bool := temporaryDifficulty

/-- Art. 17: official sampling inspections during production and marketing. -/
inductive InspectionStage where
  | production | marketing
  deriving DecidableEq, Repr

def art17Stages : List InspectionStage := [.production, .marketing]

/-- Art. 18: implementing procedures cover the controls of Art. 5 and the inspections of
    Arts. 10 and 17, including sampling methods. -/
def art18Covers : List Nat := [5, 10, 17]

/-- Art. 20(2): optional content of comparative trials. -/
inductive ComparativeContent where
  | thirdCountryMaterial | organicMaterial | geneticDiversityMaterial
  deriving DecidableEq, Repr

/-- Art. 20(4): plant health problems are notified to the Standing Committee on Plant Health. -/
def notifyPlantHealthCommittee (plantHealthProblem : Bool) : Bool := plantHealthProblem

/-- Art. 23(1): material produced for marketing must comply; Art. 23(2) a plant health failure
    requires official measures to eliminate the risk. -/
def art23MeasuresRequired (plantHealthFailure : Bool) : Bool := plantHealthFailure

end EuLaw.Agriculture.VegetablePropagating
