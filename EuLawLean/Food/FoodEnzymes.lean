import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Food enzymes: Regulation (EC) No 1332/2008

Regulation (EC) No 1332/2008 of the European Parliament and of the Council of 16 December 2008
on food enzymes (OJ L 354, 31.12.2008, p. 7), ELI <http://data.europa.eu/eli/reg/2008/1332/oj>.

Version used: consolidated version 02008R1332-20121203 (3 December 2012), retrieved from CELLAR.
CELLAR records a single amending act, Commission Regulation (EU) No 1056/2012 of 12 November
2012 (OJ L 313, 13.11.2012, p. 9), which is consolidated in the version used: it replaced the
application deadline of Art. 17(2) (24 months) by 42 months after the date of application of
the implementing measures laid down under Article 9(1) of Regulation (EC) No 1331/2008, modelled
as `applicationDeadlineMonths` and `applicationDeadline`. The Regulation also amends Council
Directive 83/417/EEC, Council Regulation (EC) No 1493/1999, Directive 2000/13/EC, Council
Directive 2001/112/EC and Regulation (EC) No 258/97 (Arts. 19 to 23); those amendments are
modelled as data in `amendments`. Pending proposals were not checked against their text; none is
modelled.

Checked figures and rules:
* Art. 1: subject matter and the three things the Regulation provides: a Community list of
  approved food enzymes, conditions of use, and labelling rules for enzymes sold as such.
* Art. 2(1) to (4): scope; the Regulation does not apply to food enzymes when and insofar as they
  are used in the production of food additives under Regulation (EC) No 1333/2008 or of
  processing aids, and not to traditionally used microbial cultures that only incidentally
  produce enzymes; Art. 2(3) applies without prejudice to specific Community rules.
* Art. 3(2)(a), (b): the definitions of food enzyme (product from plants, animals or
  micro-organisms or products thereof, including a fermentation product, containing enzymes
  catalyzing a specific biochemical reaction, added to food for a technological purpose at any
  stage of manufacturing, processing, preparation, treatment, packaging, transport or storage)
  and of food enzyme preparation (formulation of one or more food enzymes with incorporated
  substances to facilitate storage, sale, standardisation, dilution or dissolution).
* Arts. 4, 5: only listed food enzymes may be placed on the market as such and used in foods; no
  person may place on the market a food enzyme, or a food containing it, whose use does not
  comply with the Regulation.
* Art. 6: the general conditions for inclusion: no safety concern at the proposed level of use,
  reasonable technological need, no misleading of the consumer (the six aspects listed are
  examples, not an exhaustive list).
* Art. 7: inclusion under the procedure of Regulation (EC) No 1331/2008 and the six points an
  entry specifies, including the quantum satis rule when no maximum level is fixed.
* Art. 8: food enzymes within Regulation (EC) No 1829/2003 need that authorisation; a new GM source
  needs no new authorisation if it is covered by a Regulation (EC) No 1829/2003 authorisation and
  the specifications are met.
* Art. 9: interpretation decisions (food enzyme definition, food category) under the regulatory
  procedure of Art. 15(2).
* Arts. 10 to 13: labelling of enzymes and preparations not intended for the final consumer
  (eleven particulars, language rules, the "not for retail sale" and tanker derogations), of those
  intended for the final consumer (name and use statement), and Art. 13's reservation.
* Art. 14: information obligations: immediate notice of new safety-relevant information, data
  before marketing a significantly modified approved enzyme, actual use on request shared with the
  Member States.
* Art. 15: the Standing Committee on the Food Chain and Animal Health, the regulatory procedure
  with the Art. 5(6) of Decision 1999/468/EC period of three months, and the regulatory
  procedure with scrutiny.
* Art. 16: the financing legal basis, Art. 66(1)(c) of Regulation (EC) No 882/2004.
* Art. 17: the Register, the application deadline of 42 months (as amended by Commission
  Regulation (EU) No 1056/2012; 24 months before it) after the application of the Art. 9(1)
  implementing measures of Regulation (EC) No 1331/2008, adoption of the list once the Authority
  has opined on every registered enzyme, and transitional measures under scrutiny.
* Art. 18: the mandatory inclusions (E 1103 Invertase, E 1105 Lysozyme, urease, beta-glucanase
  and lysozyme for wine) and the sell-off of products placed on the market or labelled before
  20 January 2010 until their date of minimum durability or use-by date.
* Arts. 19 to 23: amendments to Directive 83/417/EEC (rennet and other milk-coagulating enzymes),
  Regulation (EC) No 1493/1999 (oenological enzymes), Directive 2000/13/EC (enzymes as
  ingredients), Directive 2001/112/EC (pectolytic, proteolytic, amylolytic enzymes) and Regulation
  (EC) No 258/97 (food enzymes excluded from the novel foods procedure).
* Art. 24: entry into force on the 20th day following publication (20 January 2009); Art. 4
  applies from the date of application of the Community list, national provisions until then;
  Arts. 10 to 13 apply from 20 January 2010; binding in its entirety and directly applicable.

Assumptions:
* Art. 2(2) "when and insofar as": the exclusion is modelled per use; an enzyme used both to
  produce an additive and as such in food is out of scope only for the first use.
* Art. 3(2)(a)(ii): "at any stage of" is read as "at one or more of the seven listed stages".
* The Community list itself is a parameter (as in Food/Flavourings): the Union list established
  by Commission Implementing Regulation (EU) 2017/1399 is not reproduced; a two-entry sample is
  used in the tests.
* The date of application of the Art. 9(1) implementing measures of Regulation (EC) No 1331/2008
  is an input; the tests use 11 January 2013.
-/

namespace EuLaw.Food.FoodEnzymes

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: subject matter -/

/-- Art. 1(a) to (c): what the Regulation provides for. -/
inductive Provision where
  /-- Art. 1(a): a Community list of approved food enzymes. -/
  | communityList
  /-- Art. 1(b): conditions of use of food enzymes in foods. -/
  | conditionsOfUse
  /-- Art. 1(c): rules on the labelling of food enzymes sold as such. -/
  | labellingRules
  deriving DecidableEq, Repr

/-- Art. 1: the three provisions. -/
def provisions : List Provision := [.communityList, .conditionsOfUse, .labellingRules]

/-- Art. 1: all three provisions are provided for, and there are exactly three. -/
theorem provisions_complete : provisions.length = 3 ∧ ∀ p : Provision, p ∈ provisions := by
  refine ⟨rfl, fun p => ?_⟩
  cases p <;> decide

/-! ## Art. 2: scope -/

/-- Art. 2(2)(a), (b): the two production uses for which the Regulation does not apply. -/
inductive ProductionUse where
  /-- Art. 2(2)(a): food additives falling within the scope of Regulation (EC) No 1333/2008. -/
  | foodAdditive
  /-- Art. 2(2)(b): processing aids. -/
  | processingAid
  deriving DecidableEq, Repr

/-- Art. 2(2): the Regulation does not apply to a food enzyme when and insofar as it is used in
    the production of a food additive or of a processing aid. -/
def excludedByProductionUse (use : Option ProductionUse) : Bool := use.isSome

/-- Art. 2(4): a microbial culture traditionally used in the production of food which may
    incidentally produce enzymes, but is not specifically used to produce them, is not covered. -/
def microbialCultureExcluded (traditionallyUsed incidentallyProduces specificallyUsedToProduce
    : Bool) : Bool :=
  traditionallyUsed && incidentallyProduces && !specificallyUsedToProduce

/-- Art. 2(1) with Art. 2(2) and (4): whether a product is within the scope of the Regulation.
    `enzyme` marks a product meeting the Art. 3(2)(a) definition; Art. 2(3) leaves specific
    Community rules untouched and does not change the scope. -/
def inScope (enzyme : Bool) (use : Option ProductionUse) (microbialCulture : Bool) : Bool :=
  enzyme && !excludedByProductionUse use && !microbialCulture

/-- Art. 2(2)(a) and recital (5): an enzyme used to produce a food additive is out of scope,
    but the same enzyme used as such in food is covered. -/
theorem scope_additive_production :
    inScope true (some .foodAdditive) false = false ∧ inScope true none false = true := by
  decide

/-- Art. 2(2)(b): an enzyme used to produce a processing aid is out of scope. -/
theorem scope_processing_aid : inScope true (some .processingAid) false = false := by decide

/-- Art. 2(4), counterexample: a microbial culture specifically used to produce enzymes is not
    excluded by Art. 2(4). -/
theorem culture_specifically_used_not_excluded :
    microbialCultureExcluded true true true = false := rfl

/-! ## Art. 3: definitions -/

/-- Art. 3(2)(a): the sources from which a food enzyme is obtained. -/
inductive EnzymeSource where
  | plants
  | animals
  | microOrganisms
  /-- Products of plants, animals or micro-organisms. -/
  | productsThereof
  /-- A product obtained by a fermentation process using micro-organisms. -/
  | fermentationProduct
  deriving DecidableEq, Repr

/-- Art. 3(2)(a)(ii): the stages at which a food enzyme may be added to food. -/
inductive Stage where
  | manufacturing | processing | preparation | treatment | packaging | transport | storage
  deriving DecidableEq, Repr

/-- Art. 3(2)(a)(ii): the seven stages named. -/
def allStages : List Stage :=
  [.manufacturing, .processing, .preparation, .treatment, .packaging, .transport, .storage]

/-- Art. 3(2)(a)(ii): seven stages. -/
theorem allStages_length : allStages.length = 7 := rfl

/-- Art. 3(2)(a): the facts of a food enzyme. -/
structure FoodEnzymeFacts where
  source : EnzymeSource
  /-- Art. 3(2)(a)(i): contains one or more enzymes capable of catalyzing a specific biochemical
      reaction. -/
  catalyzesSpecificReaction : Bool
  /-- Art. 3(2)(a)(ii): added to food for a technological purpose. -/
  technologicalPurpose : Bool
  /-- Art. 3(2)(a)(ii): added at a stage of manufacturing, processing, preparation, treatment,
      packaging, transport or storage. -/
  addedAt : List Stage
  deriving DecidableEq, Repr

/-- Art. 3(2)(a): whether the facts make a food enzyme. -/
def FoodEnzymeFacts.isFoodEnzyme (f : FoodEnzymeFacts) : Bool :=
  f.catalyzesSpecificReaction && f.technologicalPurpose && !f.addedAt.isEmpty &&
    f.addedAt.all (fun s => allStages.contains s)

/-- Art. 3(2)(b): the purposes facilitated by the incorporated substances. -/
inductive Facilitation where
  | storage | sale | standardisation | dilution | dissolution
  deriving DecidableEq, Repr

/-- Art. 3(2)(b): the facts of a food enzyme preparation. -/
structure PreparationFacts where
  /-- One or more food enzymes. -/
  enzymeCount : Nat
  enzymesAreFoodEnzymes : Bool
  /-- Substances such as food additives and/or other food ingredients are incorporated. -/
  incorporatesSubstances : Bool
  /-- The incorporation facilitates storage, sale, standardisation, dilution or dissolution. -/
  facilitates : List Facilitation
  deriving DecidableEq, Repr

/-- Art. 3(2)(b): whether the facts make a food enzyme preparation. -/
def PreparationFacts.isFoodEnzymePreparation (p : PreparationFacts) : Bool :=
  0 < p.enzymeCount && p.enzymesAreFoodEnzymes && p.incorporatesSubstances &&
    !p.facilitates.isEmpty

/-- Recital (4) with Art. 3(2)(a)(ii): an enzyme intended for human consumption, not added to
    food for a technological purpose, is not a food enzyme. -/
theorem digestive_enzyme_not_food_enzyme (f : FoodEnzymeFacts) (h : f.technologicalPurpose = false) :
    f.isFoodEnzyme = false := by
  simp [FoodEnzymeFacts.isFoodEnzyme, h]

/-- Art. 3(2)(a)(ii): an enzyme never added to food at any stage is not a food enzyme. -/
theorem not_added_not_food_enzyme (f : FoodEnzymeFacts) (h : f.addedAt = []) :
    f.isFoodEnzyme = false := by
  simp [FoodEnzymeFacts.isFoodEnzyme, h]

/-- Art. 3(2)(b): a preparation consists of one or more food enzymes. -/
theorem preparation_needs_enzyme (p : PreparationFacts) (h : p.enzymeCount = 0) :
    p.isFoodEnzymePreparation = false := by
  simp [PreparationFacts.isFoodEnzymePreparation, h]

/-! ## Arts. 4 to 7: the Community list -/

/-- Art. 7(2)(d): the maximum level of use; `none` means no maximum level is fixed and the food
    enzyme is used in accordance with the quantum satis principle. -/
structure UseLimit where
  maxLevel : Option Nat
  deriving DecidableEq, Repr

/-- Art. 7(2)(d): whether an amount complies with the limit. -/
def UseLimit.allows (l : UseLimit) (amount : Nat) : Bool :=
  match l.maxLevel with
  | none => true
  | some m => decide (amount ≤ m)

/-- Art. 7(2)(d), quantum satis: without a fixed maximum level every amount is allowed. -/
theorem quantum_satis_allows_all (amount : Nat) : (⟨none⟩ : UseLimit).allows amount = true := rfl

/-- Art. 7(2)(d), counterexample: with a fixed maximum level, an amount above it is not
    allowed. -/
theorem above_max_forbidden (m amount : Nat) (h : m < amount) :
    (⟨some m⟩ : UseLimit).allows amount = false := by
  simp only [UseLimit.allows, decide_eq_false_iff_not]
  omega

/-- Art. 7(2): an entry in the Community list of food enzymes. -/
structure ListEntry where
  /-- Art. 7(2)(a): the name of the food enzyme. -/
  name : String
  /-- Art. 7(2)(b): the specifications, including origin, purity criteria and any other
      necessary information. -/
  specifications : String
  /-- Art. 7(2)(c): the foods to which the food enzyme may be added. -/
  foods : List String
  /-- Art. 7(2)(d): the conditions under which the food enzyme may be used. -/
  conditions : String
  limit : UseLimit
  /-- Art. 7(2)(e): whether the sale directly to the final consumer is restricted. -/
  saleToFinalConsumerRestricted : Bool
  /-- Art. 7(2)(f): specific labelling requirements for food in which the enzyme is used. -/
  foodLabelling : List String
  deriving DecidableEq, Repr

/-- Art. 4: the Community list of approved food enzymes (a parameter). -/
abbrev CommunityList := List ListEntry

/-- Art. 4: the entry for a name, if the food enzyme is listed. -/
def CommunityList.lookup (l : CommunityList) (name : String) : Option ListEntry :=
  l.find? (·.name == name)

/-- Art. 4: only a food enzyme included in the Community list may be placed on the market as such
    and used in foods. -/
def mayPlaceAsSuch (l : CommunityList) (name : String) : Bool := (l.lookup name).isSome

/-- Arts. 4 and 7(2)(c), (d): whether a use in a food complies with the entry: the food must be
    one of those the enzyme may be added to and the amount within the limit. -/
def ListEntry.allowsUse (e : ListEntry) (food : String) (amount : Nat) : Bool :=
  e.foods.contains food && e.limit.allows amount

/-- Art. 5: no person shall place on the market a food enzyme, or any food in which such a food
    enzyme has been used, if the use does not comply with the Regulation. -/
def mayPlaceOnMarket (l : CommunityList) (name : String) (food : String) (amount : Nat) : Bool :=
  match l.lookup name with
  | none => false
  | some e => e.allowsUse food amount

/-- Arts. 4 and 5: an unlisted food enzyme may be neither placed on the market as such nor used in
    food, whatever the amount. -/
theorem unlisted_forbidden (l : CommunityList) (name food : String) (amount : Nat)
    (h : l.lookup name = none) : mayPlaceOnMarket l name food amount = false ∧
    mayPlaceAsSuch l name = false := by
  simp [mayPlaceOnMarket, mayPlaceAsSuch, h]

/-- Art. 6: the general conditions for inclusion in the Community list. -/
def inclusionConditions (safetyConcern technologicalNeed misleading : Bool) : Bool :=
  !safetyConcern && technologicalNeed && !misleading

/-- Art. 6, non-vacuity: a safe, needed, non-misleading food enzyme meets the conditions. -/
theorem conditions_met : inclusionConditions false true false = true := rfl

/-- Art. 6(a): a safety concern at the proposed level of use bars inclusion, whatever the need. -/
theorem safety_concern_bars (need misleading : Bool) :
    inclusionConditions true need misleading = false := by
  simp [inclusionConditions]

/-- Art. 6(b): without a reasonable technological need there is no inclusion. -/
theorem no_need_bars (safety misleading : Bool) :
    inclusionConditions safety false misleading = false := by
  simp [inclusionConditions]

/-- Art. 6(c): a use that misleads the consumer bars inclusion. -/
theorem misleading_bars (safety need : Bool) :
    inclusionConditions safety need true = false := by
  simp [inclusionConditions]

/-- Art. 6(c): the aspects listed (nature, freshness, quality of ingredients, naturalness of
    product or production process, nutritional quality) are examples: "includes, but is not
    limited to". -/
inductive MisleadingAspect where
  | nature | freshness | qualityOfIngredients | naturalnessOfProduct | naturalnessOfProcess
  | nutritionalQuality
  deriving DecidableEq, Repr

/-- Art. 6(c): the six aspects named in the Article. -/
def misleadingAspects : List MisleadingAspect :=
  [.nature, .freshness, .qualityOfIngredients, .naturalnessOfProduct, .naturalnessOfProcess,
   .nutritionalQuality]

/-- Art. 6(c): six aspects. -/
theorem misleadingAspects_length : misleadingAspects.length = 6 := rfl

/-- Art. 7(1): a food enzyme complying with Art. 6 may be included in the Community list in
    accordance with the procedure of Regulation (EC) No 1331/2008. -/
def mayBeIncluded (art6met procedure1331 : Bool) : Bool := art6met && procedure1331

/-- Art. 7(1): without the Art. 6 conditions there is no inclusion, even under the procedure. -/
theorem not_included_without_art6 (procedure : Bool) :
    mayBeIncluded false procedure = false := by
  simp [mayBeIncluded]

/-- Art. 7(3): the Community list is amended in accordance with the procedure of Regulation (EC)
    No 1331/2008. -/
def listAmendedBy1331 (procedureFollowed : Bool) : Bool := procedureFollowed

/-! ## Art. 8: food enzymes within Regulation (EC) No 1829/2003 -/

/-- Art. 8(1): a food enzyme falling within the scope of Regulation (EC) No 1829/2003 may be
    included in the Community list only when covered by an authorisation under that Regulation. -/
def gmoAuthorisationNeeded (within1829 gmAuthorised : Bool) : Bool := !within1829 || gmAuthorised

/-- Art. 8(1), counterexample: a GM food enzyme without an authorisation under Regulation (EC)
    No 1829/2003 cannot be included. -/
theorem gmo_needs_authorisation : gmoAuthorisationNeeded true false = false := rfl

/-- Art. 8(2): a listed food enzyme produced from a different GM source needs no new
    authorisation under this Regulation if the new source is covered by a Regulation (EC) No
    1829/2003 authorisation and the specifications are met. -/
def newSourceNeedsAuthorisation (sourceAuthorised1829 specificationsMet : Bool) : Bool :=
  !(sourceAuthorised1829 && specificationsMet)

/-- Art. 8(2): an authorised source meeting the specifications needs no new authorisation. -/
theorem new_source_exempt : newSourceNeedsAuthorisation true true = false := rfl

/-! ## Art. 15: the committee (procedure referred to by Arts. 9 and 17(5)) -/

/-- Art. 15(1): the committee assisting the Commission. -/
def committeeName : String := "Standing Committee on the Food Chain and Animal Health"

/-- Art. 15(2), (3): the two procedures. -/
inductive CommitteeProcedure where
  /-- Art. 15(2): Arts. 5 and 7 of Decision 1999/468/EC. -/
  | regulatory
  /-- Art. 15(3): Art. 5a(1) to (4) and Art. 7 of Decision 1999/468/EC. -/
  | regulatoryWithScrutiny
  deriving DecidableEq, Repr

/-- Art. 15(2), second subparagraph: the period of Art. 5(6) of Decision 1999/468/EC, in months. -/
def art5_6PeriodMonths : Nat := 3

/-- Art. 15(2): three months. -/
theorem art5_6Period_eq : art5_6PeriodMonths = 3 := rfl

/-! ## Art. 9: interpretation decisions -/

/-- Art. 9(a), (b): the two interpretation questions. -/
inductive InterpretationQuestion where
  /-- Art. 9(a): whether a given substance meets the definition of food enzyme in Art. 3. -/
  | meetsFoodEnzymeDefinition
  /-- Art. 9(b): whether a particular food belongs to a category of food in the Community list. -/
  | foodBelongsToListedCategory
  deriving DecidableEq, Repr

/-- Art. 9, read with Art. 15(2): an interpretation decision uses the regulatory procedure. -/
def interpretationProcedure : CommitteeProcedure := .regulatory

/-! ## Arts. 10 to 13: labelling -/

/-- Art. 10(1): the labelling must be easily visible, clearly legible and indelible, and the
    Art. 11 information in a language easily understandable to purchasers; Art. 10(2): the Member
    State may require one or more of its official languages. -/
def b2bLabellingOk (visibleLegibleIndelible understandableLanguage officialLanguageOk : Bool) :
    Bool :=
  visibleLegibleIndelible && understandableLanguage && officialLanguageOk

/-- Art. 10(1), counterexample: illegible labelling never complies. -/
theorem illegible_forbidden (u l : Bool) : b2bLabellingOk false u l = false := by
  simp [b2bLabellingOk]

/-- Art. 10(1): an unintelligible language never complies. -/
theorem unintelligible_forbidden (v l : Bool) : b2bLabellingOk v false l = false := by
  simp [b2bLabellingOk]

/-- Art. 11(1)(a) to (k): the eleven particulars for food enzymes and food enzyme preparations
    not intended for sale to the final consumer. -/
inductive B2BParticular where
  /-- Art. 11(1)(a): the name under this Regulation, a sales description including the name, or
      the IUBMB accepted name. -/
  | name
  /-- Art. 11(1)(b): "for food", "restricted use in food" or a more specific reference. -/
  | useStatement
  /-- Art. 11(1)(c): special conditions of storage and/or use, if necessary. -/
  | storageConditions
  /-- Art. 11(1)(d): a mark identifying the batch or lot. -/
  | batchMark
  /-- Art. 11(1)(e): instructions for use, if omission would preclude appropriate use. -/
  | instructions
  /-- Art. 11(1)(f): name or business name and address of the manufacturer, packager or seller. -/
  | operator
  /-- Art. 11(1)(g): the maximum quantity of each limited component, numerically or by the
      quantum satis principle. -/
  | quantityLimit
  /-- Art. 11(1)(h): the net quantity. -/
  | netQuantity
  /-- Art. 11(1)(i): the activity of the food enzyme(s). -/
  | activity
  /-- Art. 11(1)(j): the date of minimum durability or use-by date. -/
  | durabilityDate
  /-- Art. 11(1)(k): where relevant, information on substances of Annex IIIa to Directive
      2000/13/EC. -/
  | allergenInfo
  deriving DecidableEq, Repr

/-- Art. 11(1): all eleven particulars. -/
def allB2BParticulars : List B2BParticular :=
  [.name, .useStatement, .storageConditions, .batchMark, .instructions, .operator, .quantityLimit,
   .netQuantity, .activity, .durabilityDate, .allergenInfo]

/-- Art. 11(1): eleven particulars. -/
theorem allB2BParticulars_length : allB2BParticulars.length = 11 := rfl

/-- Art. 11(1): the list is exhaustive. -/
theorem allB2BParticulars_complete (p : B2BParticular) : p ∈ allB2BParticulars := by
  cases p <;> decide

/-- Art. 11(1): whether a particular is required on the facts ((c) "if necessary", (e) only if the
    omission would preclude appropriate use, (k) "where relevant"). -/
def B2BParticular.required (specialConditionsNeeded omissionPrecludesUse allergenRelevant : Bool)
    (p : B2BParticular) : Bool :=
  match p with
  | .storageConditions => specialConditionsNeeded
  | .instructions => omissionPrecludesUse
  | .allergenInfo => allergenRelevant
  | _ => true

/-- Art. 11(1) with (4) and (5): whether a required particular must appear on the packaging or
    container itself. `notForRetailMarked` is the "not for retail sale" indication of Art. 11(4);
    `tanker` is supply in tankers (Art. 11(5)). -/
def B2BParticular.onPackaging (p : B2BParticular) (required notForRetailMarked tanker : Bool) :
    Bool :=
  required && !tanker &&
    !(notForRetailMarked && (p == .instructions || p == .operator || p == .quantityLimit))

/-- Art. 11(5): supplied in tankers, no particular has to be on the packaging; all of the
    information may appear on the accompanying documents. -/
theorem tanker_documents_only (p : B2BParticular) (r m : Bool) :
    p.onPackaging r m true = false := by
  simp [B2BParticular.onPackaging]

/-- Art. 11(4): with "not for retail sale" marked, only points (e) to (g) may appear merely on
    the consignment documents. -/
theorem notForRetail_moves_e_f_g (r : Bool) :
    B2BParticular.instructions.onPackaging r true false = false ∧
    B2BParticular.operator.onPackaging r true false = false ∧
    B2BParticular.quantityLimit.onPackaging r true false = false := by
  simp [B2BParticular.onPackaging]

/-- Art. 11(4): every other required particular stays on the packaging even with "not for retail
    sale" marked. -/
theorem notForRetail_keeps_others (p : B2BParticular) (r : Bool)
    (hp : p ≠ .instructions ∧ p ≠ .operator ∧ p ≠ .quantityLimit) :
    p.onPackaging r true false = r := by
  cases p <;> simp_all [B2BParticular.onPackaging]

/-- Art. 11(2), (3): an ingredient or component list in descending order of percentage by
    weight of the total. -/
def descendingByWeight : List Nat → Bool
  | [] => true
  | [_] => true
  | a :: b :: rest => decide (b ≤ a) && descendingByWeight (b :: rest)

/-- Art. 11(2), (3): a descending list. -/
theorem descending_witness : descendingByWeight [50, 30, 20] = true := by decide

/-- Art. 11(2), (3), counterexample: [50, 60, 20] is not in descending order. -/
theorem not_descending : descendingByWeight [50, 60, 20] = false := by decide

/-- Art. 12(1)(a), (b): the particulars for food enzymes and preparations intended for sale to
    the final consumer. -/
inductive ConsumerParticular where
  /-- Art. 12(1)(a): the name or sales description. -/
  | name
  /-- Art. 12(1)(b): the "for food" / "restricted use in food" / specific use statement. -/
  | useStatement
  deriving DecidableEq, Repr

/-- Art. 12(1): the final-consumer packaging bears the name and the use statement; Art. 12(2)
    applies Art. 13(2) of Directive 2000/13/EC (language) accordingly. -/
def consumerParticulars : List ConsumerParticular := [.name, .useStatement]

/-- Art. 12(1): two particulars. -/
theorem consumerParticulars_length : consumerParticulars.length = 2 := rfl

/-- Arts. 11 and 12: the final consumer gets only the name and the use statement, far fewer than
    the eleven B2B particulars. -/
theorem consumer_fewer_than_b2b : consumerParticulars.length < allB2BParticulars.length := by
  decide

/-- Art. 13: Arts. 10 to 12 are without prejudice to more detailed or more extensive provisions
    on these three subjects. -/
def otherLabellingLaws : List String :=
  ["weights and measures", "dangerous substances and preparations",
   "transport of such substances and preparations"]

/-- Art. 13: three reserved subjects. -/
theorem otherLabellingLaws_length : otherLabellingLaws.length = 3 := rfl

/-! ## Art. 14: information obligation -/

/-- Art. 14(1): a producer or user informs the Commission immediately of any new scientific or
    technical information which might affect the safety assessment. -/
def informImmediately (newInfo mightAffectSafety : Bool) : Bool := newInfo && mightAffectSafety

/-- Art. 14(2): for an approved food enzyme prepared by significantly different production
    methods or starting materials, the data must be submitted before marketing. -/
def dataDueBeforeMarketing (approved significantlyDifferent : Bool) : Bool :=
  approved && significantlyDifferent

/-- Art. 14(3): on the Commission's request the actual use is reported and made available to the
    Member States. -/
def actualUseReported (requested reported madeAvailableToMemberStates : Bool) : Bool :=
  !requested || (reported && madeAvailableToMemberStates)

/-- Art. 14(2): significantly different methods trigger the duty even for an approved enzyme. -/
theorem modified_method_needs_data : dataDueBeforeMarketing true true = true := rfl

/-- Art. 14(3): without a request there is no duty. -/
theorem no_request_no_duty : actualUseReported false false false = true := rfl

/-! ## Art. 16: Community financing -/

/-- Art. 16: the legal basis for the financing of measures resulting from this Regulation. -/
def financingLegalBasis : String := "Art. 66(1)(c) of Regulation (EC) No 882/2004"

/-! ## Art. 17: establishment of the Community list -/

/-- Art. 17(2) as amended by Commission Regulation (EU) No 1056/2012: the deadline for submitting
    applications is 42 months after the date of application of the implementing measures laid
    down under Art. 9(1) of Regulation (EC) No 1331/2008. -/
def applicationDeadlineMonths : Nat := 42

/-- Art. 17(2) before the amendment by Commission Regulation (EU) No 1056/2012: 24 months. -/
def originalApplicationDeadlineMonths : Nat := 24

/-- Art. 17(2) as amended: the application deadline. -/
def applicationDeadline (measuresApplication : Date) : Date :=
  measuresApplication.addMonths applicationDeadlineMonths

/-- Helper: adding more months never gives an earlier date. -/
theorem addMonths_le_of_le {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  rcases Nat.lt_or_eq_of_le h with hlt | heq
  · have hm := Date.addMonths_valid hd m
    have hn := Date.addMonths_valid hd n
    refine Date.toDays_le_of_key_le hm hn ?_
    have hday : d.day ≤ 31 := Nat.le_trans hd.2.2.2.2 (daysInMonth_le _ _)
    have h31m : (if d.day ≤ daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
        ((d.year * 12 + (d.month - 1) + m) % 12 + 1) then d.day
        else daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
          ((d.year * 12 + (d.month - 1) + m) % 12 + 1)) ≤ 31 := by
      rw [← Nat.min_def]
      exact Nat.le_trans (Nat.min_le_left _ _) hday
    simp only [Date.addMonths, Date.key, Nat.min_def]
    omega
  · subst heq
    show (d.addMonths m).toDays ≤ (d.addMonths m).toDays
    exact Nat.le_refl _

/-- Commission Regulation (EU) No 1056/2012 extends the application window: the amended 42-month
    deadline of Art. 17(2) is never earlier than the original 24-month one. -/
theorem m1_extends_deadline {d : Date} (hd : d.Valid) :
    d.addMonths originalApplicationDeadlineMonths ≤ applicationDeadline d := by
  simp only [applicationDeadline]
  exact addMonths_le_of_le hd (by decide)

/-- Art. 17(2): a later application of the implementing measures gives a later deadline. -/
theorem applicationDeadline_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    applicationDeadline a ≤ applicationDeadline b := by
  simp only [applicationDeadline]
  exact Date.addMonths_mono ha hb h applicationDeadlineMonths

/-- Art. 17(3): the Register of food enzymes with a valid application. -/
structure Register where
  enzymes : List String
  /-- Art. 17(3): the Register is made available to the public. -/
  isPublic : Bool
  /-- Art. 17(3): the applications are submitted to the Authority for its opinion. -/
  submittedToAuthority : Bool
  deriving DecidableEq, Repr

/-- Art. 17(3): a compliant Register. -/
def Register.compliant (r : Register) : Bool := r.isPublic && r.submittedToAuthority

/-- Art. 17(4): the Community list is adopted once the Authority has issued an opinion on each
    food enzyme in the Register; Art. 17(4)(b): the first adoption follows the opinions on all
    registered enzymes. -/
def listAdoptable (allOpinionsIssued : Bool) : Bool := allOpinionsIssued

/-- Art. 17(4), counterexample: without an opinion on every registered enzyme the list cannot be
    adopted. -/
theorem no_list_without_opinions : listAdoptable false = false := rfl

/-- Art. 17(4)(a): Art. 5(1) of Regulation (EC) No 1331/2008 (the nine-month opinion period) does
    not apply to the Authority's adoption of its opinion. -/
def nineMonthOpinionPeriodApplies : Bool := false

/-- Art. 17(5): transitional measures use the regulatory procedure with scrutiny (Art. 15(3)). -/
def transitionalMeasuresProcedure : CommitteeProcedure := .regulatoryWithScrutiny

/-! ## Art. 18: transitional measures -/

/-- Art. 18(1)(a), (b): the food enzymes the Community list must include when drawn up:
    E 1103 Invertase and E 1105 Lysozyme (conditions of Directive 95/2/EC), and urease,
    beta-glucanase and lysozyme for use in wine (Regulation (EC) No 1493/1999). -/
def mandatoryInclusions : List String :=
  ["E 1103 Invertase", "E 1105 Lysozyme", "Urease", "Beta-glucanase", "Lysozyme for use in wine"]

/-- Art. 18(1): five mandatory inclusions. -/
theorem mandatoryInclusions_length : mandatoryInclusions.length = 5 := rfl

/-- Art. 18(2) with Art. 24, third paragraph: the labelling cutoff, 20 January 2010. -/
def labellingCutoff : Date := ⟨2010, 1, 20⟩

/-- Art. 18(2): food enzymes, food enzyme preparations and food containing food enzymes placed on
    the market or labelled before 20 January 2010 which do not comply with Arts. 10 to 12 may be
    marketed until their date of minimum durability or use-by date. -/
def mayStillBeMarketed (compliant : Bool) (placedOrLabelled durability today : Date) : Bool :=
  compliant || (decide (placedOrLabelled < labellingCutoff) && decide (today ≤ durability))

/-- Art. 18(2): a compliant product may always be marketed. -/
theorem compliant_always_marketed (p d t : Date) : mayStillBeMarketed true p d t = true := by
  simp [mayStillBeMarketed]

/-- Art. 18(2), counterexample: a product placed on the market exactly on the cutoff day is not
    covered by the sell-off rule. -/
theorem cutoff_day_not_covered (d t : Date) :
    mayStillBeMarketed false labellingCutoff d t = false := by
  unfold mayStillBeMarketed
  have h : decide (labellingCutoff < labellingCutoff) = false := by
    rw [decide_eq_false_iff_not]
    show ¬ (labellingCutoff.toDays < labellingCutoff.toDays)
    omega
  simp [h]

/-- Art. 18(2): the sell-off requires both placement before the cutoff and marketing not later
    than the durability date. -/
theorem sellOff_conditions (p d t : Date) (h : mayStillBeMarketed false p d t = true) :
    (p < labellingCutoff) ∧ (t ≤ d) := by
  simp only [mayStillBeMarketed, Bool.false_or, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

/-! ## Arts. 19 to 23: amendments to other acts -/

/-- An amendment made by an article of this Regulation. -/
structure Amendment where
  art : Nat
  target : String
  subject : String
  deriving DecidableEq, Repr

/-- Arts. 19 to 23: the five amendments. -/
def amendments : List Amendment :=
  [ ⟨19, "Directive 83/417/EEC, Annex I, Section III(d)",
      "rennet and other milk-coagulating enzymes must meet this Regulation"⟩,
    ⟨20, "Regulation (EC) No 1493/1999, Art. 43(3)",
      "enzymes and enzymatic preparations used in authorised oenological practices must meet this Regulation"⟩,
    ⟨21, "Directive 2000/13/EC, Art. 6(4) and (6)",
      "enzymes count as ingredients and are designated by category followed by their specific name"⟩,
    ⟨22, "Directive 2001/112/EC, Annex I, Section II(2)",
      "pectolytic, proteolytic and amylolytic enzymes must meet this Regulation"⟩,
    ⟨23, "Regulation (EC) No 258/97, Art. 2(1)(d)",
      "food enzymes within the scope of this Regulation are excluded from the novel foods procedure"⟩ ]

/-- Arts. 19 to 23: five amendments. -/
theorem amendments_length : amendments.length = 5 := rfl

/-- Art. 23: a food enzyme falling within the scope of this Regulation is excluded from
    Regulation (EC) No 258/97 on novel foods and novel food ingredients. -/
def novelFoodsExclusion (inScope1332 : Bool) : Bool := inScope1332

/-- Art. 23: an in-scope food enzyme is not a novel food. -/
theorem enzyme_not_novel_food : novelFoodsExclusion true = true := rfl

/-! ## Art. 24: entry into force and application -/

/-- Art. 24: publication (OJ L 354, 31.12.2008, p. 7). -/
def published : Date := ⟨2008, 12, 31⟩

/-- Art. 24, first paragraph: entry into force on the 20th day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 24, first paragraph: 20 January 2009. -/
theorem inForce_eq : inForce = ⟨2009, 1, 20⟩ := by decide

/-- Art. 24, second paragraph: Art. 4 applies from the date of application of the Community
    list. -/
def art4Applies (listApplication today : Date) : Bool := decide (listApplication ≤ today)

/-- Art. 24, second paragraph: until the Community list applies, the national provisions in
    force concerning the placing on the market and use of food enzymes continue to apply. -/
def nationalRulesApply (listApplication today : Date) : Bool := decide (today < listApplication)

/-- Art. 24, second paragraph: the Community regime and the national regimes are complementary. -/
theorem national_iff_not_art4 (l t : Date) : nationalRulesApply l t = !(art4Applies l t) := by
  unfold nationalRulesApply art4Applies
  by_cases h : t.toDays < l.toDays
  · have e1 : decide (t < l) = true := by rw [decide_eq_true_eq]; exact h
    have e2 : decide (l ≤ t) = false := by
      rw [decide_eq_false_iff_not]
      show ¬ (l.toDays ≤ t.toDays)
      omega
    simp [e1, e2]
  · have e1 : decide (t < l) = false := by
      rw [decide_eq_false_iff_not]
      show ¬ (t.toDays < l.toDays)
      omega
    have e2 : decide (l ≤ t) = true := by
      rw [decide_eq_true_eq]
      show l.toDays ≤ t.toDays
      omega
    simp [e1, e2]

/-- Art. 24, third paragraph: Arts. 10 to 13 apply from 20 January 2010. -/
def labellingAppliesFrom : Date := ⟨2010, 1, 20⟩

/-- Art. 24, third paragraph: the same date as the Art. 18(2) sell-off cutoff. -/
theorem labellingAppliesFrom_eq_cutoff : labellingAppliesFrom = labellingCutoff := rfl

/-- Art. 24: entry into force (20 January 2009) precedes the application of Arts. 10 to 13
    (20 January 2010). -/
theorem inForce_before_labelling : inForce < labellingAppliesFrom := by decide

/-! ## Commission Regulation (EU) No 1056/2012 (M1) -/

/-- M1, Commission Regulation (EU) No 1056/2012 of 12 November 2012: publication (OJ L 313,
    13.11.2012, p. 9). -/
def m1Published : Date := ⟨2012, 11, 13⟩

/-- M1, Art. 2: entry into force on the 20th day following publication. -/
def m1InForce : Date := entryIntoForce m1Published none

/-- M1: in force on 3 December 2012, the date of the consolidated version used. -/
theorem m1InForce_eq : m1InForce = ⟨2012, 12, 3⟩ := by decide

/-- Art. 24 with M1: the application of Arts. 10 to 13 (20 January 2010) precedes the entry
    into force of M1 (3 December 2012). -/
theorem labelling_before_m1 : labellingAppliesFrom < m1InForce := by decide

end EuLaw.Food.FoodEnzymes
