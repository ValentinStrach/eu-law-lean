import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Marketing of fruit plant propagating material and fruit plants, Directive 2008/90/EC

Council Directive 2008/90/EC of 29 September 2008 on the marketing of fruit plant propagating
material and fruit plants intended for fruit production (Recast version) (OJ L 267, 8.10.2008,
p. 8), ELI <http://data.europa.eu/eli/dir/2008/90/oj>, consolidated version 02008L0090-20221013,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02008L0090-20221013>, retrieved from
CELLAR in December 2026. Amendments checked: M1 Commission Decision 2010/777/EU and M3 Commission
Implementing Decision (EU) 2019/120 (both extended the Art. 12(2) date for imports, since
superseded), M2 Regulation (EU) No 652/2014 (Art. 19(1): Standing Committee on Plants, Animals,
Food and Feed), M4 Commission Implementing Decision (EU) 2022/1933 (Art. 12(2): 31 December
2025). CELLAR records no amending act after the consolidated version.
Pending proposals were not checked against their text; none is modelled.

No module on forest reproductive material (Directive 1999/105/EC) exists, so nothing is reused
from it; dates use `EuLaw.Time` and the Official Journal entry-into-force rule.

## Checked figures and rules
* Art. 1(1) and (2): marketing within the Community of the genera and species of Annex I and
  their hybrids, and of rootstocks and other parts of plants of other genera or species onto
  which Annex I material is or is to be grafted. Art. 1(4): not material shown to be intended
  for export to third countries, identified as such and kept sufficiently isolated.
* Annex I: 23 entries (9 genera, 14 species): Castanea sativa, Citrus, Corylus avellana, Cydonia
  oblonga, Ficus carica, Fortunella, Fragaria, Juglans regia, Malus, Olea europaea, Pistacia
  vera, Poncirus, Prunus amygdalus, P. armeniaca, P. avium, P. cerasus, P. domestica, P. persica,
  P. salicina, Pyrus, Ribes, Rubus, Vaccinium.
* Art. 2(5): pre-basic material (propagating material; maintenance of identity and prevention of
  diseases; intended for basic material or certified material other than fruit plants; Art. 4
  requirements; official inspection). Art. 2(6): basic material, directly or in a known number of
  vegetative stages from pre-basic material, intended for certified material. Art. 2(7)(a):
  certified propagating material, directly and vegetatively from basic or pre-basic material, or
  for rootstocks by certified seeds; intended for fruit plants. Art. 2(7)(b): certified fruit
  plants, directly from certified, basic or pre-basic propagating material, intended for fruit
  production. Art. 2(8): CAC material, varietal identity and adequate varietal purity, Art. 4
  requirements, no official inspection. Art. 2(9): supplier. Art. 2(10): marketing, whether or
  not for consideration.
* Art. 3(1): propagating material only if officially certified as pre-basic, basic or certified
  material, or qualifying as CAC material; fruit plants only if certified material or CAC.
  Art. 3(2) and (3): GMO and GM food or feed authorisations. Art. 3(4): Member States may
  authorise suppliers on their territory to market appropriate quantities for trials or
  scientific purposes, selection work or the preservation of genetic diversity, notwithstanding
  paragraph 1 only.
* Art. 4: the specific requirements per genus or species, taken as inputs per category.
* Art. 5(1): official registration of suppliers; Art. 5(2): optional exemption of suppliers
  marketing only to non-professional final consumers.
* Art. 6(1): four production duties; Art. 6(2): reporting of harmful organisms above the allowed
  level; Art. 6(3): records of sales or purchases for at least 3 years, not for suppliers exempt
  under Art. 5(2).
* Art. 7(1): reference to the variety, or for rootstocks not belonging to a variety to the species
  or interspecific hybrid. Art. 7(2): protected, officially registered or commonly known
  (registered in another Member State, under application, or marketed before 30 September 2012
  with an officially recognised description); varieties of no intrinsic value only as CAC
  material in the Member State concerned, with a label reference. Art. 7(4): registration on
  officially approved conditions and an official description, or on marketing before 30 September
  2012 with a recognised description; GMO and food or feed authorisations.
* Art. 8: separate lots while growing and lifting; records of composition and origin of mixed lots.
* Art. 9(1): sufficiently homogeneous lots; CAC material with a supplier's document (official
  declaration clearly separate), other categories officially certified. Art. 9(2): retail supply
  to non-professional final consumers may be confined to product information. Art. 9(3): GM
  indication on every label and document.
* Art. 10(1): local circulation exemption from Art. 9(1) and from the Art. 13 checks.
* Art. 12(1): equivalence decisions for third-country material. Art. 12(2): national import
  conditions pending the decision until 31 December 2025 (as amended by 2022/1933), extendable per
  third country; imports under them move freely as regards the Art. 12(1) matters.
* Art. 13(1): official inspection with free access at all reasonable times; Art. 13(2):
  delegation to legal persons charged exclusively with specific public functions and with no
  personal interest.
* Art. 16(2): bring into compliance or, if that is not possible, ban marketing in the Community.
  Art. 16(3): measures against the supplier, Commission and Member States informed of a ban.
  Art. 16(4): withdrawal once future compliance is established with sufficient certainty.
* Art. 17(2): no more stringent conditions than those of the Directive, of the Art. 4 specific
  requirements or those existing on 28 April 1992.
* Art. 19(2) and (3): periods of one month and three months; the procedure for each empowerment.
* Art. 20(1): transposition by 31 March 2010, application from 30 September 2012.
* Art. 21: until 31 December 2018, own-territory marketing of material from parent plants existing
  before 30 September 2012, certified or CAC before 31 December 2018, with a label reference.
* Art. 22(1): Directive 92/34/EEC repealed with effect from 30 September 2012.
* Art. 23: entry into force on the twentieth day following publication (28 October 2008).

## Assumptions
* Art. 1(2): a hybrid is in scope if at least one parent is an Annex I genus or species.
* Art. 2(10): "to third parties" qualifies the whole definition; a sale or offer counts as
  marketing, as does any other commercial disposal.
* Art. 3(1): official certification presupposes that the material meets the Art. 2 definition of
  the category; a certificate for a category whose definition is not met does not count.
* Art. 3(4): the authorisation releases the quantities concerned from the category requirements of
  Art. 3(1) and Art. 9(1) and from the variety rules of Art. 7(2), which presuppose a category or a
  registered variety; it does not release them from Art. 3(2) and (3) or Art. 9(3).
* Art. 6(3): "when propagating material or fruit plants are marketed" means a transaction that is
  marketing within Art. 2(10).
* Art. 9(3): the genetically modified variety is the GMO of Art. 3(2).
* Art. 12(2): an extension for a third country replaces the 31 December 2025 date for it.
* Art. 17(2): "existing on 28 April 1992" is an input (the measure was in force on that date).
* Art. 2(5)(b) lists only basic material and certified propagating material as purposes of
  pre-basic material, while Art. 2(7)(b)(i) lets certified fruit plants be produced directly from
  pre-basic material; both definitions are modelled literally.

Not modelled: the Art. 4 specific requirements themselves (implementing acts, e.g. on the
labelling, sealing and packaging, Implementing Directive 2014/96/EU as listed in the repository's
act list; not read in this run), hence no official label colours, which the Directive does not
set; Art. 2(3), (4), (11) to (13) definitions; the empowerments of Arts. 7(3), (5), (6), 10(2), 11,
13(3), 14, 15 and 18 beyond their committee procedure; Art. 24. No CJEU judgment is linked to the
act by CELLAR.
-/

namespace EuLaw.Agriculture.FruitPlants

open EuLaw.Time

/-! ## Annex I and scope (Art. 1) -/

/-- Annex I: the genera and species to which the Directive applies (Art. 1(2)). -/
inductive Taxon where
  | castaneaSativa | citrus | corylusAvellana | cydoniaOblonga | ficusCarica | fortunella
  | fragaria | juglansRegia | malus | oleaEuropaea | pistaciaVera | poncirus | prunusAmygdalus
  | prunusArmeniaca | prunusAvium | prunusCerasus | prunusDomestica | prunusPersica
  | prunusSalicina | pyrus | ribes | rubus | vaccinium
  deriving DecidableEq, Repr

/-- Annex I: the botanical names with their authorities, as printed. -/
def Taxon.botanicalName : Taxon → String
  | .castaneaSativa => "Castanea sativa Mill."
  | .citrus => "Citrus L."
  | .corylusAvellana => "Corylus avellana L."
  | .cydoniaOblonga => "Cydonia oblonga Mill."
  | .ficusCarica => "Ficus carica L."
  | .fortunella => "Fortunella Swingle"
  | .fragaria => "Fragaria L."
  | .juglansRegia => "Juglans regia L."
  | .malus => "Malus Mill."
  | .oleaEuropaea => "Olea europaea L."
  | .pistaciaVera => "Pistacia vera L."
  | .poncirus => "Poncirus Raf."
  | .prunusAmygdalus => "Prunus amygdalus Batsch"
  | .prunusArmeniaca => "Prunus armeniaca L."
  | .prunusAvium => "Prunus avium (L.) L."
  | .prunusCerasus => "Prunus cerasus L."
  | .prunusDomestica => "Prunus domestica L."
  | .prunusPersica => "Prunus persica (L.) Batsch"
  | .prunusSalicina => "Prunus salicina Lindley"
  | .pyrus => "Pyrus L."
  | .ribes => "Ribes L."
  | .rubus => "Rubus L."
  | .vaccinium => "Vaccinium L."

/-- Annex I: whether the entry is a whole genus (all its species are covered) rather than a
    single species. -/
def Taxon.isGenus : Taxon → Bool
  | .citrus | .fortunella | .fragaria | .malus | .poncirus | .pyrus | .ribes | .rubus
  | .vaccinium => true
  | _ => false

/-- Annex I: the list, in the order of the Annex. -/
def annexI : List Taxon :=
  [.castaneaSativa, .citrus, .corylusAvellana, .cydoniaOblonga, .ficusCarica, .fortunella,
   .fragaria, .juglansRegia, .malus, .oleaEuropaea, .pistaciaVera, .poncirus, .prunusAmygdalus,
   .prunusArmeniaca, .prunusAvium, .prunusCerasus, .prunusDomestica, .prunusPersica,
   .prunusSalicina, .pyrus, .ribes, .rubus, .vaccinium]

/-- Annex I has 23 entries, none repeated. -/
theorem annexI_length : annexI.length = 23 ∧ annexI.Nodup := by decide

/-- Annex I: 9 genera and 14 single species. -/
theorem annexI_genera :
    (annexI.filter Taxon.isGenus).length = 9 ∧
    (annexI.filter (fun t => !t.isGenus)).length = 14 := by decide

/-- Annex I: every taxon of the model is in the Annex (the enumeration is the Annex). -/
theorem mem_annexI (t : Taxon) : t ∈ annexI := by cases t <;> decide

/-- Art. 1(2): the botanical identity of the material. -/
inductive Botanical where
  /-- A genus or species listed in Annex I. -/
  | listed (t : Taxon)
  /-- A hybrid of a listed genus or species (Assumption: one listed parent suffices). -/
  | hybrid (t : Taxon)
  /-- Another genus or species. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1: the facts relevant to scope. -/
structure ScopeFacts where
  /-- Art. 1(2): the genus or species. -/
  botanical : Botanical
  /-- Art. 1(2), second sentence: Annex I material is or is to be grafted onto this rootstock or
      other part of a plant. -/
  graftedWithAnnexI : Bool
  /-- Art. 1(4): shown to be intended for export to third countries. -/
  forExport : Bool
  /-- Art. 1(4): identified as such. -/
  identifiedForExport : Bool
  /-- Art. 1(4): kept sufficiently isolated. -/
  keptIsolated : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2): the genus or species is covered (Annex I, hybrids, grafted rootstocks). -/
def taxonCovered : Botanical → Bool → Bool
  | .listed _, _ => true
  | .hybrid _, _ => true
  | .other, grafted => grafted

/-- Art. 1(4): the export exclusion requires all three conditions. -/
def exportExcluded (s : ScopeFacts) : Bool :=
  s.forExport && s.identifiedForExport && s.keptIsolated

/-- Art. 1(1), (2) and (4): the Directive applies. -/
def inScope (s : ScopeFacts) : Bool :=
  taxonCovered s.botanical s.graftedWithAnnexI && !exportExcluded s

/-- Art. 1(4): export material not kept isolated stays within the Directive. -/
theorem export_not_isolated_inScope (s : ScopeFacts) (ht : taxonCovered s.botanical s.graftedWithAnnexI = true)
    (hi : s.keptIsolated = false) : inScope s = true := by
  simp [inScope, exportExcluded, ht, hi]

/-! ## Definitions (Art. 2) -/

/-- Art. 2(10): a transfer of propagating material or fruit plants. -/
structure Transfer where
  /-- Art. 2(10): sale, holding with a view to sale or offer for sale. -/
  saleOrOffer : Bool
  /-- Art. 2(10): any other disposal, supply or transfer aimed at commercial exploitation. -/
  commercialDisposal : Bool
  /-- Art. 2(10): to third parties. -/
  toThirdParty : Bool
  /-- Art. 2(10): for consideration (irrelevant: "whether or not for consideration"). -/
  forConsideration : Bool
  deriving DecidableEq, Repr

/-- Art. 2(10): marketing. -/
def isMarketing (t : Transfer) : Bool := (t.saleOrOffer || t.commercialDisposal) && t.toThirdParty

/-- Art. 2(10): consideration does not matter. -/
theorem marketing_free_of_consideration (t : Transfer) (b : Bool) :
    isMarketing { t with forConsideration := b } = isMarketing t := rfl

/-- Art. 2(9): the professional activities that make a person a supplier. -/
inductive Activity where
  | reproducing | producing | preserving | treating | importing | marketing
  deriving DecidableEq, Repr

/-- Arts. 2(9) and 5: a natural or legal person dealing with propagating material or fruit
    plants. -/
structure Operator where
  /-- Art. 2(9): the activities are carried out professionally. -/
  professional : Bool
  /-- Art. 2(9): the activities carried out. -/
  activities : List Activity
  /-- Art. 5(2): markets only to non-professional final consumers. -/
  onlyNonProfessionalConsumers : Bool
  deriving DecidableEq, Repr

/-- Art. 2(9): supplier: carrying out professionally at least one listed activity. -/
def isSupplier (o : Operator) : Bool := o.professional && !o.activities.isEmpty

/-- Art. 2(1) and (2): propagating material or fruit plants. -/
inductive Kind where
  | propagatingMaterial | fruitPlant
  deriving DecidableEq, Repr

/-- Art. 2(1): the material is propagating material. -/
def Kind.isPropagating : Kind → Bool
  | .propagatingMaterial => true
  | .fruitPlant => false

/-- Art. 2(5) to (8): the categories. -/
inductive Category where
  | preBasic | basic | certified | cac
  deriving DecidableEq, Repr

/-- Art. 2(5)(b), 2(6)(b), 2(7)(a)(ii), 2(7)(b)(ii) and 2(8)(b): what the material is intended for. -/
inductive Purpose where
  /-- Art. 2(5)(b): production of basic material. -/
  | basicMaterial
  /-- Art. 2(5)(b), 2(6)(b): production of certified propagating material. -/
  | certifiedPropagating
  /-- Art. 2(6)(b): production of certified fruit plants. -/
  | certifiedFruitPlants
  /-- Art. 2(7)(a)(i): production of rootstocks. -/
  | rootstocks
  /-- Art. 2(7)(a)(ii), 2(8)(b): production of fruit plants. -/
  | fruitPlants
  /-- Art. 2(7)(b)(ii), 2(8)(b): production of fruits. -/
  | fruits
  /-- Art. 2(8)(b): production of propagating material. -/
  | propagatingMaterial
  deriving DecidableEq, Repr

/-- Art. 2(5) to (8): the facts that decide the category of a lot. -/
structure Material where
  /-- Art. 2(1) and (2). -/
  kind : Kind
  /-- Art. 2(5)(a), 2(6)(a): produced according to generally accepted methods for the maintenance
      of the identity of the variety (with the pomological characteristics) and the prevention of
      diseases. -/
  maintenanceMethods : Bool
  /-- Art. 2(6)(a), 2(7): the category of the material it was produced from directly. -/
  directSource : Option Category
  /-- Art. 2(6)(a): produced from pre-basic material in a known number of stages. -/
  knownStagesFromPreBasic : Bool
  /-- Art. 2(6)(a), 2(7)(a)(i): produced in a vegetative way. -/
  vegetative : Bool
  /-- Art. 2(7)(a)(i): produced by certified seeds from basic or certified rootstock material. -/
  certifiedRootstockSeed : Bool
  /-- What the material is intended for. -/
  purposes : List Purpose
  /-- Art. 4: the categories whose specific requirements the material satisfies. -/
  specificMet : List Category
  /-- Art. 2(5)(d), 2(6)(d), 2(7)(a)(iv), 2(7)(b)(iv): found by official inspection to satisfy the
      conditions. -/
  officiallyInspected : Bool
  /-- Art. 2(8)(a): varietal identity. -/
  varietalIdentity : Bool
  /-- Art. 2(8)(a): adequate varietal purity. -/
  adequatePurity : Bool
  deriving DecidableEq, Repr

/-- Art. 2(5) to (8): the material is intended for the purpose. -/
def Material.hasPurpose (m : Material) (p : Purpose) : Bool := m.purposes.contains p

/-- Art. 2(5): pre-basic material. -/
def preBasicOk (m : Material) : Bool :=
  m.kind.isPropagating && m.maintenanceMethods &&
    (m.hasPurpose .basicMaterial || m.hasPurpose .certifiedPropagating) &&
    m.specificMet.contains .preBasic && m.officiallyInspected

/-- Art. 2(6): basic material. -/
def basicOk (m : Material) : Bool :=
  m.kind.isPropagating && m.vegetative &&
    (m.directSource == some .preBasic || m.knownStagesFromPreBasic) && m.maintenanceMethods &&
    (m.hasPurpose .certifiedPropagating || m.hasPurpose .certifiedFruitPlants) &&
    m.specificMet.contains .basic && m.officiallyInspected

/-- Art. 2(7)(a)(i), (ii) and 2(7)(b)(i), (ii): origin and purpose of certified material. -/
def certifiedOrigin (m : Material) : Bool :=
  (m.kind.isPropagating &&
    ((m.vegetative && (m.directSource == some .basic || m.directSource == some .preBasic)) ||
      (m.certifiedRootstockSeed && m.hasPurpose .rootstocks)) &&
    m.hasPurpose .fruitPlants) ||
  (!m.kind.isPropagating &&
    (m.directSource == some .certified || m.directSource == some .basic ||
      m.directSource == some .preBasic) &&
    m.hasPurpose .fruits)

/-- Art. 2(7): certified material. -/
def certifiedOk (m : Material) : Bool :=
  certifiedOrigin m && m.specificMet.contains .certified && m.officiallyInspected

/-- Art. 2(8): CAC material; no official inspection is part of the definition. -/
def cacOk (m : Material) : Bool :=
  m.varietalIdentity && m.adequatePurity &&
    (m.hasPurpose .propagatingMaterial || m.hasPurpose .fruitPlants || m.hasPurpose .fruits) &&
    m.specificMet.contains .cac

/-- Art. 2(5) to (8): the material meets the definition of the category. -/
def qualifies : Category → Material → Bool
  | .preBasic, m => preBasicOk m
  | .basic, m => basicOk m
  | .certified, m => certifiedOk m
  | .cac, m => cacOk m

/-- Art. 2(5) to (7): the three official categories require an official inspection. -/
theorem official_inspection_needed (c : Category) (m : Material) (hc : c ≠ .cac)
    (h : qualifies c m = true) : m.officiallyInspected = true := by
  cases c with
  | preBasic => simp only [qualifies, preBasicOk, Bool.and_eq_true] at h; exact h.2
  | basic => simp only [qualifies, basicOk, Bool.and_eq_true] at h; exact h.2
  | certified => simp only [qualifies, certifiedOk, Bool.and_eq_true] at h; exact h.2
  | cac => exact absurd rfl hc

/-- Art. 2(5) and (6): fruit plants are never pre-basic or basic material. -/
theorem fruitPlant_not_preBasic_basic (m : Material) (hk : m.kind = .fruitPlant) :
    qualifies .preBasic m = false ∧ qualifies .basic m = false := by
  simp [qualifies, preBasicOk, basicOk, hk, Kind.isPropagating]

/-- Art. 2(5) to (8): every category needs its Art. 4 specific requirements. -/
theorem specific_requirements_needed (c : Category) (m : Material)
    (h : qualifies c m = true) : m.specificMet.contains c = true := by
  cases c with
  | preBasic => simp only [qualifies, preBasicOk, Bool.and_eq_true] at h; exact h.1.2
  | basic => simp only [qualifies, basicOk, Bool.and_eq_true] at h; exact h.1.2
  | certified => simp only [qualifies, certifiedOk, Bool.and_eq_true] at h; exact h.1.2
  | cac => simp only [qualifies, cacOk, Bool.and_eq_true] at h; exact h.2

/-! ## Marketing conditions (Art. 3) -/

/-- Art. 3(1): the categories for which each kind of material may be officially certified. -/
def officiallyCertifiable : Category → Kind → Bool
  | .preBasic, .propagatingMaterial => true
  | .basic, .propagatingMaterial => true
  | .certified, _ => true
  | _, _ => false

/-- Art. 3(1): the category under which the material may be marketed: an official certificate
    (if valid for the kind and the material meets the definition), otherwise CAC material. -/
def marketedCategory (m : Material) (certificate : Option Category) : Option Category :=
  match certificate with
  | some c =>
    if officiallyCertifiable c m.kind && qualifies c m then some c
    else if qualifies .cac m then some .cac else none
  | none => if qualifies .cac m then some .cac else none

/-- Art. 3(1)(b): fruit plants are marketed only as certified or CAC material. -/
theorem fruitPlant_categories (m : Material) (cert : Option Category) (c : Category)
    (hk : m.kind = .fruitPlant) (h : marketedCategory m cert = some c) :
    c = .certified ∨ c = .cac := by
  unfold marketedCategory at h
  cases cert with
  | none => split at h <;> simp_all
  | some c' =>
    cases c' <;>
    · by_cases h1 : qualifies .certified m = true <;> by_cases h2 : qualifies .cac m = true <;>
        simp_all [officiallyCertifiable]

/-- Art. 3(2) and (3): the GMO and GM food or feed authorisations. -/
structure Authorisations where
  /-- Art. 3(2): the material consists of a genetically modified organism. -/
  gmo : Bool
  /-- Art. 3(2): authorised under Directive 2001/18/EC or Regulation (EC) No 1829/2003. -/
  gmoAuthorised : Bool
  /-- Art. 3(3): derived products intended as or in food or feed within Regulation 1829/2003. -/
  foodFeedUse : Bool
  /-- Art. 3(3): that food or feed is authorised under Regulation 1829/2003. -/
  foodFeedAuthorised : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2) and (3): both authorisation conditions hold. -/
def authorisationsOk (a : Authorisations) : Bool :=
  (!a.gmo || a.gmoAuthorised) && (!a.foodFeedUse || a.foodFeedAuthorised)

/-- Art. 3(4): the purposes of a derogation. -/
inductive DerogationPurpose where
  /-- Art. 3(4)(a): trials or scientific purposes. -/
  | trialsOrScience
  /-- Art. 3(4)(b): selection work. -/
  | selectionWork
  /-- Art. 3(4)(c): to help preserve genetic diversity. -/
  | geneticDiversity
  deriving DecidableEq, Repr

/-- Art. 3(4): a national authorisation notwithstanding Art. 3(1). -/
structure Derogation where
  /-- Art. 3(4)(a) to (c). -/
  purpose : DerogationPurpose
  /-- Art. 3(4): authorised by the Member State. -/
  authorised : Bool
  /-- Art. 3(4): the supplier is on the territory of that Member State. -/
  supplierOnTerritory : Bool
  /-- Art. 3(4): appropriate quantities. -/
  appropriateQuantities : Bool
  deriving DecidableEq, Repr

/-- Art. 3(4): the derogation applies. -/
def derogationApplies (d : Derogation) : Bool :=
  d.authorised && d.supplierOnTerritory && d.appropriateQuantities

/-! ## Suppliers (Arts. 5, 6 and 8) -/

/-- Art. 5(1) and (2): official registration is required (`msExempts`: the Member State uses the
    Art. 5(2) option). -/
def registrationRequired (o : Operator) (msExempts : Bool) : Bool :=
  isSupplier o && !(msExempts && o.onlyNonProfessionalConsumers)

/-- Art. 6(3): records of sales or purchases must be kept, except by suppliers exempt under
    Art. 5(2). -/
def recordsRequired (o : Operator) (msExempts transactionIsMarketing : Bool) : Bool :=
  registrationRequired o msExempts && transactionIsMarketing

/-- Art. 6(3): the records are kept for at least 3 years (36 months) from the transaction. -/
def recordsKeptUntil (transaction : Date) : Date := transaction.addMonths 36

/-- Art. 6(3): the retention date is not before the transaction. -/
theorem transaction_le_recordsKeptUntil {d : Date} (hd : d.Valid) : d ≤ recordsKeptUntil d :=
  Date.toDays_le_addMonths hd 36

/-- Art. 6(3), second subparagraph: no records for a supplier exempt from registration. -/
theorem exempt_no_records (o : Operator) (b : Bool) (h : o.onlyNonProfessionalConsumers = true) :
    recordsRequired o true b = false := by
  simp [recordsRequired, registrationRequired, h]

/-- Art. 6(1): the duties of suppliers producing or reproducing material. -/
structure ProductionDuties where
  /-- First indent: identify and monitor critical points. -/
  criticalPointsMonitored : Bool
  /-- Second indent: keep the monitoring information available. -/
  monitoringInfoKept : Bool
  /-- Third indent: take samples where necessary. -/
  samplesTaken : Bool
  /-- Fourth indent: lots remain separately identifiable. -/
  lotsIdentifiable : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): all four duties are met. -/
def productionDutiesOk (p : ProductionDuties) : Bool :=
  p.criticalPointsMonitored && p.monitoringInfoKept && p.samplesTaken && p.lotsIdentifiable

/-- Art. 6(2): a harmful organism (listed in Directive 2000/29/EC or referred to in the Art. 4
    requirements) appearing above the allowed level must be reported without delay. -/
def mustReport (regulatedOrganism : Bool) (allowedLevel level : Nat) : Bool :=
  regulatedOrganism && decide (allowedLevel < level)

/-- Art. 6(2): the reporting duty is monotone in the level found. -/
theorem mustReport_mono {r : Bool} {a l l' : Nat} (hl : l ≤ l') (h : mustReport r a l = true) :
    mustReport r a l' = true := by
  simp only [mustReport, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-- Art. 8: lot handling. -/
structure LotHandling where
  /-- Art. 8(1): kept in separate lots while growing and during lifting or removal. -/
  keptSeparate : Bool
  /-- Art. 8(2): material of different origins put together or mixed. -/
  mixedOrigins : Bool
  /-- Art. 8(2): records of the composition of the lot and the origin of its components. -/
  compositionRecorded : Bool
  deriving DecidableEq, Repr

/-- Art. 8: lot composition and identification are respected. -/
def lotHandlingOk (l : LotHandling) : Bool :=
  l.keptSeparate && (!l.mixedOrigins || l.compositionRecorded)

/-! ## Varieties (Art. 7) -/

/-- Art. 7(2)(c)(iii) and 7(4): the cut-off date, 30 September 2012 (strictly before). -/
def cutoff2012 : Date := ⟨2012, 9, 30⟩

/-- Art. 7(2)(c)(iii) and 7(4): first marketed before 30 September 2012. -/
def marketedBefore2012 : Option Date → Bool
  | some d => decide (d < cutoff2012)
  | none => false

/-- Art. 7(1) and (2): the status of the variety referred to. -/
structure Variety where
  /-- Art. 7(1): a rootstock that does not belong to a variety. -/
  rootstockWithoutVariety : Bool
  /-- Art. 7(2)(a): protected by a plant variety right. -/
  plantVarietyRight : Bool
  /-- Art. 7(2)(b): officially registered under Art. 7(4). -/
  registered : Bool
  /-- Art. 7(2)(c)(i): officially registered in another Member State. -/
  registeredOtherState : Bool
  /-- Art. 7(2)(c)(ii): an application for registration or for a plant variety right pending. -/
  applicationPending : Bool
  /-- Art. 7(2)(c)(iii): date of first marketing in a Member State. -/
  firstMarketed : Option Date
  /-- Art. 7(2)(c)(iii) and second subparagraph: officially recognised description. -/
  recognisedDescription : Bool
  /-- Art. 7(2), second subparagraph: of no intrinsic value for commercial crop production. -/
  noIntrinsicValue : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2)(c): commonly known. -/
def commonlyKnown (v : Variety) : Bool :=
  v.registeredOtherState || v.applicationPending ||
    (marketedBefore2012 v.firstMarketed && v.recognisedDescription)

/-- Art. 7(2), first subparagraph: (a) protected, (b) registered or (c) commonly known. -/
def varietyAdmissible (v : Variety) : Bool :=
  v.plantVarietyRight || v.registered || commonlyKnown v

/-- Art. 7(1) and (2): the reference requirement, given the category under which the material
    is marketed, whether it is marketed in the Member State that recognised the description, and
    whether the label or document refers to Art. 7(2). -/
def varietyOk (v : Variety) (c : Category) (inRecognisingState labelReference : Bool) : Bool :=
  v.rootstockWithoutVariety || varietyAdmissible v ||
    (v.noIntrinsicValue && v.recognisedDescription && c == .cac && inRecognisingState &&
      labelReference)

/-- Art. 7(2), second subparagraph: a variety of no intrinsic value that is not otherwise
    admissible may not be marketed as certified material. -/
theorem noIntrinsicValue_only_cac (v : Variety) (a b : Bool) (hr : v.rootstockWithoutVariety = false)
    (hv : varietyAdmissible v = false) : varietyOk v .certified a b = false := by
  simp [varietyOk, hr, hv]

/-- Art. 7(4): an application for official registration. -/
structure RegistrationCase where
  /-- Art. 7(4): found to satisfy the officially approved conditions. -/
  meetsConditions : Bool
  /-- Art. 7(4): has an official description. -/
  officialDescription : Bool
  /-- Art. 7(4): first marketed in the Member State concerned. -/
  firstMarketed : Option Date
  /-- Art. 7(4): officially recognised description. -/
  recognisedDescription : Bool
  /-- Art. 7(4), second and third subparagraphs: GMO and food or feed authorisations. -/
  auth : Authorisations
  deriving DecidableEq, Repr

/-- Art. 7(4): the variety may be officially registered. -/
def mayBeRegistered (r : RegistrationCase) : Bool :=
  ((r.meetsConditions && r.officialDescription) ||
    (marketedBefore2012 r.firstMarketed && r.recognisedDescription)) &&
    authorisationsOk r.auth

/-! ## Labelling (Art. 9) and local circulation (Art. 10) -/

/-- Art. 9(1) and (2): the accompanying document or label. -/
inductive Document where
  /-- Art. 9(1)(a): a document made out by the supplier. -/
  | supplierDocument
  /-- Art. 9(1)(b): certification by the responsible official body. -/
  | officialCertification
  /-- Art. 9(2): appropriate product information for retail to non-professionals. -/
  | productInformation
  deriving DecidableEq, Repr

/-- Art. 9(1): the document required for each category. -/
def requiredDocument : Category → Document
  | .cac => .supplierDocument
  | _ => .officialCertification

/-- Art. 9: the labelling facts of a lot. -/
structure Labelling where
  /-- Art. 9(1): sufficiently homogeneous lot. -/
  homogeneousLot : Bool
  /-- Art. 9(1) and (2): the document or label used. -/
  document : Document
  /-- Art. 9(1)(a): an official declaration appears on the supplier's document. -/
  officialDeclaration : Bool
  /-- Art. 9(1)(a): that declaration is clearly separate from the other information. -/
  declarationSeparate : Bool
  /-- Art. 9(2): retail supply to a non-professional final consumer. -/
  retailNonProfessional : Bool
  /-- Art. 9(3): the labels and documents indicate the GM variety and identify the GMO. -/
  gmIndicated : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2) (`msConfinesRetail`: the Member State uses the Art. 9(2) option). -/
def labellingOk (c : Category) (msConfinesRetail : Bool) (l : Labelling) : Bool :=
  l.homogeneousLot &&
    (l.document == requiredDocument c ||
      (msConfinesRetail && l.retailNonProfessional && l.document == .productInformation)) &&
    (!l.officialDeclaration || l.declarationSeparate)

/-- Art. 9(3): GM indication on every label and document. -/
def gmIndicationOk (gm : Bool) (l : Labelling) : Bool := !gm || l.gmIndicated

/-- Art. 10(1)(a): local circulation by a small producer. -/
structure LocalCirculation where
  /-- Art. 10(1)(a): a small producer. -/
  smallProducer : Bool
  /-- Art. 10(1)(a): all production and sales intended for final use by persons on the local
      market who are not professionally involved in plant production. -/
  allLocalNonProfessional : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1): the exemption from Art. 9(1) applies (`msExempts`: the Member State uses it). -/
def localExempt (msExempts : Bool) (lc : LocalCirculation) : Bool :=
  msExempts && lc.smallProducer && lc.allLocalNonProfessional

/-- Art. 10(1)(b): official inspections under Art. 13 are required unless exempted. -/
def art13InspectionRequired (msExempts : Bool) (lc : LocalCirculation) : Bool :=
  !localExempt msExempts lc

/-! ## Whether a lot may be marketed (Arts. 1, 3, 7, 9 and 10) -/

/-- Arts. 5(2), 9(2) and 10(1): the options taken by the Member State. -/
structure MemberStateOptions where
  /-- Art. 5(2). -/
  exemptNonProfessionalSuppliers : Bool
  /-- Art. 9(2). -/
  confineRetailLabelling : Bool
  /-- Art. 10(1). -/
  exemptLocalCirculation : Bool
  deriving DecidableEq, Repr

/-- Arts. 1, 3, 7, 9 and 10: an offer of a lot for marketing. -/
structure Offer where
  /-- Art. 1. -/
  scope : ScopeFacts
  /-- Art. 2(5) to (8). -/
  material : Material
  /-- Art. 3(1): the official certificate, if any. -/
  certificate : Option Category
  /-- Art. 3(2) and (3). -/
  auth : Authorisations
  /-- Art. 3(4). -/
  derogation : Option Derogation
  /-- Art. 7. -/
  variety : Variety
  /-- Art. 7(2), second subparagraph: marketed in the Member State that recognised the
      description. -/
  inRecognisingState : Bool
  /-- Art. 7(2), second subparagraph: label or document refers to that provision. -/
  art7LabelReference : Bool
  /-- Art. 9. -/
  labelling : Labelling
  /-- Art. 10. -/
  localCirculation : LocalCirculation
  deriving DecidableEq, Repr

/-- Art. 3(4): the derogation route. -/
def derogationRoute (o : Offer) : Bool :=
  match o.derogation with
  | some d => derogationApplies d
  | none => false

/-- Arts. 3(1), 7 and 9(1), with the exemptions of Arts. 9(2) and 10(1). -/
def regularRoute (ms : MemberStateOptions) (o : Offer) : Bool :=
  match marketedCategory o.material o.certificate with
  | none => false
  | some c =>
    varietyOk o.variety c o.inRecognisingState o.art7LabelReference &&
      (localExempt ms.exemptLocalCirculation o.localCirculation ||
        labellingOk c ms.confineRetailLabelling o.labelling)

/-- Arts. 3, 7 and 9: the lot may lawfully be marketed (when the Directive applies). -/
def lawful (ms : MemberStateOptions) (o : Offer) : Bool :=
  authorisationsOk o.auth && gmIndicationOk o.auth.gmo o.labelling &&
    (derogationRoute o || regularRoute ms o)

/-- Art. 1 and Art. 3: the verdict on an offer. -/
inductive Verdict where
  /-- Art. 1: the Directive does not apply. -/
  | outOfScope
  /-- The lot may be marketed. -/
  | allowed
  /-- The lot may not be marketed. -/
  | prohibited
  deriving DecidableEq, Repr

/-- Arts. 1, 3, 7, 9 and 10: the verdict. -/
def verdict (ms : MemberStateOptions) (o : Offer) : Verdict :=
  if inScope o.scope then (if lawful ms o then .allowed else .prohibited) else .outOfScope

/-- Art. 3(2) and (3): no derogation lifts the GMO and food or feed authorisations. -/
theorem lawful_needs_authorisations (ms : MemberStateOptions) (o : Offer)
    (h : lawful ms o = true) : authorisationsOk o.auth = true := by
  simp only [lawful, Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 3(1) with Art. 10: without a category and without an Art. 3(4) derogation, a lot is
    never lawful, whatever exemption the Member State grants for local circulation. -/
theorem no_category_not_lawful (ms : MemberStateOptions) (o : Offer) (hd : o.derogation = none)
    (hc : marketedCategory o.material o.certificate = none) : lawful ms o = false := by
  simp [lawful, derogationRoute, regularRoute, hd, hc]

/-- Art. 9(3): an unlabelled GM variety is never lawful, even under Art. 3(4) or Art. 10. -/
theorem gm_unlabelled_not_lawful (ms : MemberStateOptions) (o : Offer) (hg : o.auth.gmo = true)
    (hl : o.labelling.gmIndicated = false) : lawful ms o = false := by
  simp [lawful, gmIndicationOk, hg, hl]

/-- Art. 1 and Art. 3: the verdict is `allowed` exactly when in scope and lawful. -/
theorem verdict_allowed_iff (ms : MemberStateOptions) (o : Offer) :
    verdict ms o = .allowed ↔ inScope o.scope = true ∧ lawful ms o = true := by
  unfold verdict
  by_cases h1 : inScope o.scope = true <;> by_cases h2 : lawful ms o = true <;> simp [h1, h2]

/-! ## Third countries (Art. 12) -/

/-- Art. 12(2) as amended by Implementing Decision (EU) 2022/1933: 31 December 2025. -/
def importDeadline : Date := ⟨2025, 12, 31⟩

/-- Art. 12(2), second subparagraph: the end date for a third country, with an extension if one
    was adopted for it. -/
def importEnd (extension : Option Date) : Date := extension.getD importDeadline

/-- Art. 12(2), first subparagraph: a Member State may still apply national import conditions on
    date `d`, pending an equivalence decision under Art. 12(1). -/
def nationalImportRegime (equivalenceDecided : Bool) (extension : Option Date) (d : Date) : Bool :=
  !equivalenceDecided && decide (d ≤ importEnd extension)

/-- Art. 12(2): if the national regime is available on a date, it was available on every
    earlier date. -/
theorem nationalImportRegime_antitone {b : Bool} {e : Option Date} {d₁ d₂ : Date} (h12 : d₁ ≤ d₂)
    (h : nationalImportRegime b e d₂ = true) : nationalImportRegime b e d₁ = true := by
  simp only [nationalImportRegime, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_trans (show d₁.toDays ≤ d₂.toDays from h12) h.2⟩

/-- Art. 12(1) and (2): once an equivalence decision is taken, national conditions no longer
    apply. -/
theorem equivalence_ends_national (e : Option Date) (d : Date) :
    nationalImportRegime true e d = false := rfl

/-- Art. 12(2), third subparagraph: other Member States may impose marketing restrictions on
    imported material as regards the Art. 12(1) matters only if it was not imported under a
    national decision taken pursuant to Art. 12(2). -/
def otherStatesMayRestrict (importedUnderNationalDecision : Bool) : Bool :=
  !importedUnderNationalDecision

/-! ## Control (Arts. 13 and 16) -/

/-- Art. 13(2), first subparagraph: delegation to a legal person charged exclusively with
    specific public functions, with no personal interest in the outcome. -/
def mayDelegate (exclusivelyPublicFunctions noPersonalInterest : Bool) : Bool :=
  exclusivelyPublicFunctions && noPersonalInterest

/-- Art. 16(2): the follow-up to a finding of non-compliance. -/
inductive FollowUp where
  /-- The material complies. -/
  | none
  /-- Art. 16(2): action to ensure compliance. -/
  | bringIntoCompliance
  /-- Art. 16(2): ban on marketing in the Community. -/
  | banMarketing
  deriving DecidableEq, Repr

/-- Art. 16(2): compliance first, a ban only if compliance is not possible. -/
def followUp (compliant remediable : Bool) : FollowUp :=
  if compliant then .none else if remediable then .bringIntoCompliance else .banMarketing

/-- Art. 16(2): a ban requires non-compliance that cannot be remedied. -/
theorem ban_only_if_irremediable (c r : Bool) (h : followUp c r = .banMarketing) :
    c = false ∧ r = false := by
  cases c <;> cases r <;> simp_all [followUp]

/-- Art. 16(3) and (4): measures against a supplier stay until future compliance is established
    with sufficient certainty. -/
def supplierMeasuresInForce (nonCompliant futureComplianceEstablished : Bool) : Bool :=
  nonCompliant && !futureComplianceEstablished

/-- Art. 16(3): a marketing ban on a supplier must be notified to the Commission and the national
    bodies of the Member States. -/
def mustInformCommission (supplierForbidden : Bool) : Bool := supplierForbidden

/-! ## Free movement (Art. 17) -/

/-- Art. 17(2): the date of reference for existing national conditions, 28 April 1992. -/
def existingMeasuresDate : Date := ⟨1992, 4, 28⟩

/-- Art. 17(2): a national condition or restriction on Annex I material. -/
structure NationalMeasure where
  /-- More stringent than, or other than, the Directive. -/
  moreStringent : Bool
  /-- Laid down in the Directive or in the Art. 4 specific requirements. -/
  inDirectiveOrSpecific : Bool
  /-- Existing on 28 April 1992. -/
  existingOn1992 : Bool
  deriving DecidableEq, Repr

/-- Art. 17(2): the national measure is permitted. -/
def nationalMeasureAllowed (n : NationalMeasure) : Bool :=
  !n.moreStringent || n.inDirectiveOrSpecific || n.existingOn1992

/-! ## Committee (Art. 19) -/

/-- Art. 19(2) and (3): the two procedures. -/
inductive Procedure where
  /-- Art. 19(2): Articles 4 and 7 of Decision 1999/468/EC (management). -/
  | management
  /-- Art. 19(3): Articles 5 and 7 of Decision 1999/468/EC (regulatory). -/
  | regulatory
  deriving DecidableEq, Repr

/-- Art. 19(2) and (3): one month and three months. -/
def periodMonths : Procedure → Nat
  | .management => 1
  | .regulatory => 3

/-- Art. 19: the empowerments of the Directive. -/
inductive Empowerment where
  /-- Art. 1(4), second subparagraph: export identification and isolation. -/
  | exportMeasures
  /-- Art. 3(4), second subparagraph: conditions for derogations. -/
  | derogationConditions
  /-- Art. 4: specific requirements per genus or species. -/
  | specificRequirements
  /-- Arts. 5(3) and 6(4): detailed rules on suppliers. -/
  | supplierRules
  /-- Art. 7(3), (5) and (6): denominations, registration requirements, notification and common
      list. -/
  | varietyRules
  /-- Art. 9(1), second subparagraph: labelling, sealing and packaging. -/
  | labelling
  /-- Art. 10(2): local circulation. -/
  | localCirculation
  /-- Art. 11: temporary difficulties in supply. -/
  | temporaryDifficulties
  /-- Art. 12: third-country equivalence and extensions. -/
  | thirdCountries
  /-- Art. 13(2) and (3): approval of legal persons and rules on inspection. -/
  | inspection
  /-- Arts. 14(4), (6) and 15(2): comparative trials and Community checks. -/
  | monitoring
  /-- Art. 18: amendment of Annex I. -/
  | annexI
  deriving DecidableEq, Repr

/-- Arts. 4, 9(1) and 18 refer to Art. 19(3); every other empowerment refers to Art. 19(2). -/
def procedureFor : Empowerment → Procedure
  | .specificRequirements | .labelling | .annexI => .regulatory
  | _ => .management

/-- Art. 18 with Art. 19(3): Annex I is amended with a three-month period. -/
theorem annexI_amendment_period : periodMonths (procedureFor .annexI) = 3 := rfl

/-! ## Transposition, transition, repeal and entry into force (Arts. 20 to 23) -/

/-- Art. 20(1): transposition by 31 March 2010. -/
def transpositionDeadline : Date := ⟨2010, 3, 31⟩

/-- Art. 20(1): application from 30 September 2012. -/
def applicationDate : Date := ⟨2012, 9, 30⟩

/-- Art. 20(1): transposition precedes application. -/
theorem transposition_before_application : transpositionDeadline < applicationDate := by decide

/-- Art. 21: the transitional period runs until 31 December 2018. -/
def transitionalEnd : Date := ⟨2018, 12, 31⟩

/-- Art. 21: on date `d`, own-territory marketing of material from parent plants existing since
    `parentSince` and certified or qualified as CAC on `qualifiedOn`. -/
def transitionalMarketing (d parentSince qualifiedOn : Date) (ownTerritory labelReference : Bool) :
    Bool :=
  decide (d ≤ transitionalEnd) && decide (parentSince < applicationDate) &&
    decide (qualifiedOn < transitionalEnd) && ownTerritory && labelReference

/-- Art. 21, last sentence: after 31 December 2018 the transitional regime is closed. -/
theorem transitional_expired {d p q : Date} {a b : Bool} (h : transitionalEnd < d) :
    transitionalMarketing d p q a b = false := by
  have h' : ¬ d ≤ transitionalEnd := Nat.not_le.mpr h
  simp [transitionalMarketing, h']

/-- Art. 22(1): Directive 92/34/EEC applies only before 30 September 2012. -/
def repealedDirectiveApplies (d : Date) : Bool := decide (d < applicationDate)

/-- Art. 23: publication in the Official Journal, OJ L 267, 8.10.2008. -/
def published : Date := ⟨2008, 10, 8⟩

/-- Art. 23: entry into force on the twentieth day following publication: 28 October 2008. -/
theorem entryIntoForce_2008 :
    Institutions.OfficialJournal.entryIntoForce published none = ⟨2008, 10, 28⟩ := by
  decide

end EuLaw.Agriculture.FruitPlants
