import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Food.FoodInformation
import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Food additives, Regulation (EC) No 1333/2008

Regulation (EC) No 1333/2008 of the European Parliament and of the Council of 16 December 2008
on food additives (OJ L 354, 31.12.2008, p. 16), ELI <http://data.europa.eu/eli/reg/2008/1333/oj>.

Version used: consolidated text 02008R1333-20261108 (8 November 2026), read on CELLAR. CELLAR
records some 130 amending acts; almost all of them are Commission Regulations amending or
correcting Annexes II and III; according to their titles Regulations 510/2013 and 2019/891
also amend Annex I (point 27, contrast enhancers, and the wording of point 24 are amendments),
and Regulation 238/2010 amended Annex V. The last one, Commission Regulation (EU) 2026/2298 of
16 October 2026 (Annex II), is dated before the consolidation date. The operative articles
are those of the original text: no amending act recorded by CELLAR changes Arts. 1 to 35.
References to Directive 89/398/EEC are now read as references to Regulation (EU) No 609/2013,
as Annex II, Part A, Table 1, item 13 does; references to Directive 2000/13/EC as references
to Regulation (EU) No 1169/2011 (module `Food/FoodInformation`). Pending proposals were not
checked against their text; none is modelled.

Only the operative articles and a small sample of the Annexes are modelled: Annex I (all 27
functional classes), Annex II Part A points 5 and 8 with Tables 1 and 2 in full, a sample of
Annex II Part E (category 14.1.4 flavoured drinks and category 01.1 milk), and Annex V.

Checked figures and rules:
* Art. 1: subject matter (Union lists, conditions of use, labelling of additives sold as such).
* Art. 2(2): processing aids, plant protection substances, nutrients, drinking water treatment
  substances and flavourings are outside the scope unless used as food additives.
* Art. 3(1): the definitions of Regulation 178/2002 apply (`GeneralFoodLaw`). Art. 3(2)(a):
  definition of food additive and the eleven exclusions (i) to (xi); (b) processing aid; (c)
  functional class; (d) unprocessed food, with the 19 treatments that are not a substantial
  change; (e) no added sugars; (f) energy-reduced: at least 30 % less energy; (g) table-top
  sweeteners; (h) quantum satis.
* Art. 4(1), (2): only additives in Annex II may be placed on the market as such and used in
  foods; Annex III for additives in additives, enzymes and flavourings. Art. 5: no placing on
  the market of a non-compliant additive or of a food containing it (combined with Art. 14 of
  Regulation 178/2002).
* Art. 6(1): safety, reasonable technological need, not misleading; Art. 6(2): purposes (a) to
  (d) with their provisos; Art. 6(3): an additive reducing nutritional quality only in Annex II
  and only if the food is not a significant component of a normal diet or the additive is
  necessary for special dietary needs.
* Art. 7: sweeteners (energy-reduced, non-cariogenic or no added sugars; shelf life;
  particular nutritional uses). Art. 8: colours (restore appearance, visual appeal, colourless
  food).
* Art. 9(1): allocation to a functional class by principal function, use for several functions
  not precluded. Annex I: 27 functional classes.
* Art. 10(1), (2): eligibility for the lists (Arts. 6, 7 and 8) and the content of an entry.
* Art. 11(1) to (3): lowest level necessary, quantum satis, levels apply to the food as
  marketed or, for dried or concentrated foods, as reconstituted with the minimum dilution
  factor.
* Art. 12: significant change of production method or starting material, or of particle size,
  makes a different additive. Art. 13(1): GM additives need a Regulation 1829/2003
  authorisation.
* Arts. 15 and 16: no additives in unprocessed foods or in foods for infants and young
  children except where Annex II specifically provides. Art. 17: only Annex II colours for
  health marking and eggshells.
* Art. 18(1) to (4): carry-over via an ingredient, via an additive, enzyme or flavouring
  (permitted there, carried over, no technological function in the final food), food solely
  for a compound food; Art. 18(2): not for infant formulae and other foods for infants and
  young children, except where specifically provided for; Art. 18(3): technological function
  in the final food makes it an additive of that food; Art. 18(4): sweeteners in compound
  foods with no added sugars, energy-reduced, low-calorie diet, non-cariogenic or with
  increased shelf life. Annex II Part A point 8 with Table 1 (13 foods, additives in general)
  and Table 2 (32 foods, colours): Art. 18(1)(a) does not apply.
* Arts. 21 and 22: labelling of additives not for sale to the final consumer: particulars (a)
  to (j), ingredient lists of Art. 22(2) and (3), documents only for (e) to (g), (2) and (3)
  with 'not for retail sale' (Art. 22(4)), everything on documents for tankers (Art. 22(5)).
* Art. 23(1) to (3): additives for sale to the final consumer: name and E-number, 'for food',
  '...-based table-top sweetener', warnings for polyols and aspartame. Annex II Part A point 5:
  E 123, E 127, E 160b(i), E 160b(ii), E 161g, E 171, E 173 and E 180 not sold directly to the
  consumer.
* Art. 24(1) and Annex V (as amended by Regulation 238/2010): E 110, E 104, E 122, E 129,
  E 102, E 124 require the statement "may have an adverse effect on activity and attention in
  children", except for health or other marking on meat products, stamping or decorative
  colouring of eggshells, and beverages with more than 1,2 % vol. alcohol.
* Art. 30(1) to (3): review deadline 20 January 2011. Art. 31, third paragraph: foods placed
  on the market or labelled before 20 July 2010 not complying with Art. 24 may be marketed
  until their date of minimum durability or use-by date.
* Art. 32: additives permitted before 20 January 2009 are re-evaluated by EFSA; programme by
  20 January 2010.
* Art. 35: entry into force on the 20th day following publication (31 December 2008, hence
  20 January 2009); application from 20 January 2010; Art. 24 from 20 July 2010; Art. 23(4)
  from 20 January 2011; Art. 31 from 20 January 2009.
* Annex II Part E sample, category 14.1.4: E 950 350 mg/l, E 951 600 mg/l and E 955 300 mg/l,
  only energy-reduced or with no added sugar; E 210-213 150 mg/l excluding dairy-based drinks;
  E 200-202 300 mg/l excluding dairy-based drinks, 250 mg/l if E 210-213 also used; E 104
  10 mg/l, E 110 20 mg/l, E 124 10 mg/l excluding chocolate milk and malt products, with
  footnote (61) (total with Group III not above 100 mg/l). Category 01.1: E 331 4 000 mg/l
  only UHT goat milk; E 338-452 1 000 mg/l (as P2O5) only sterilised and UHT milk.

Case law: the judgments CELLAR links to the act were read. C-745/22 (22 February 2024) rules
on Art. 3(2) of Regulation 853/2004 (approval of a decontaminant); the question whether the
product was a food additive or a processing aid under Art. 3(2)(a), (b) of this Regulation was
not answered. C-822/19 and C-197/20 concern tariff classification. None is modelled.

Assumptions:
* Art. 3(2)(a)(ix): "having no technological function" is read as qualifying the amino acids
  other than glutamic acid, glycine, cysteine and cystine: those four (and their salts) are
  never covered by the exclusion, the others only without a technological function.
* Art. 6(3): the derogation implies that an additive reducing the nutritional quality of a
  food is otherwise not eligible; it is available only for Annex II, as the text says.
* Arts. 7 and 8 apply only to inclusion in Annex II, as the text says.
* Arts. 15 and 16: whether Annex II "specifically provides" for the use is an input.
* Art. 18(2) is read as also excluding the sweetener carry-over of Art. 18(4) for foods for
  infants and young children (Art. 18(4) is "without prejudice to paragraph 1" and Art. 16
  bars additives in those foods unless specifically provided). A literal reading would leave
  Art. 18(4) open for them; see `art18_4_infant_reading`.
* Annex II Part A point 8 excludes only Art. 18(1)(a), as the text says: Tables 1 and 2 do not
  bar carry-over via an added additive, enzyme or flavouring (Art. 18(1)(b)).
* Annex V: a "beverage" is a liquid food (`FoodInformation.Food.liquid`); the marking
  exception is assessed colour by colour.
* Art. 22(1)(g) is required when a component is subject to quantitative limitation;
  Art. 22(1)(c), (e), (j) are required when needed or relevant (inputs).
-/

namespace EuLaw.Food.Additives

open EuLaw.Time

/-! ## Art. 2(2): substances outside the scope unless used as additives -/

/-- Art. 2(2)(a) to (e): substances to which the Regulation does not apply unless they are used
    as food additives. -/
inductive Art2Exclusion where
  /-- (a) processing aids. -/
  | processingAid
  /-- (b) plant protection substances. -/
  | plantProtection
  /-- (c) substances added as nutrients. -/
  | nutrient
  /-- (d) substances for the treatment of drinking water (Directive 98/83/EC). -/
  | drinkingWaterTreatment
  /-- (e) flavourings under Regulation 1334/2008. -/
  | flavouring
  deriving DecidableEq, Repr

/-- Art. 2(1), (2): whether the Regulation applies to a substance of an Art. 2(2) kind (if any)
    that is or is not used as a food additive. -/
def inScope (kind : Option Art2Exclusion) (usedAsAdditive : Bool) : Bool :=
  kind.isNone || usedAsAdditive

/-- Art. 2(2): a nutrient used as a food additive is within the scope. -/
theorem inScope_usedAsAdditive (k : Option Art2Exclusion) : inScope k true = true := by
  cases k <;> rfl

/-! ## Art. 3(2)(a): food additive and its exclusions -/

/-- Art. 3(2)(a)(ix): the amino acids named in the exclusion. -/
inductive AminoAcid where
  | glutamicAcid | glycine | cysteine | cystine
  /-- Any other amino acid. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(2)(a), second subparagraph: substances not considered to be food additives. -/
inductive Art3Exclusion where
  /-- (i) mono-, di- or oligosaccharides and foods containing them used for sweetening. -/
  | sugarsForSweetening
  /-- (ii) foods, dried or concentrated, including flavourings, used for aromatic, sapid or
      nutritive properties with a secondary colouring effect. -/
  | foodSecondaryColouring
  /-- (iii) covering or coating materials not part of the food and not intended to be eaten. -/
  | inedibleCoating
  /-- (iv) liquid pectin. -/
  | liquidPectin
  /-- (v) chewing gum bases. -/
  | chewingGumBase
  /-- (vi) white or yellow dextrin, roasted, dextrinated, acid or alkali treated, bleached,
      physically modified starch and starch treated by amylolitic enzymes. -/
  | dextrinOrStarch
  /-- (vii) ammonium chloride. -/
  | ammoniumChloride
  /-- (viii) blood plasma, edible gelatin, protein hydrolysates and salts, milk protein,
      gluten. -/
  | proteinProduct
  /-- (ix) an amino acid or its salt, with or without a technological function. -/
  | aminoAcid (k : AminoAcid) (technologicalFunction : Bool)
  /-- (x) caseinates and casein. -/
  | casein
  /-- (xi) inulin. -/
  | inulin
  deriving DecidableEq, Repr

/-- Art. 3(2)(a), second subparagraph: whether the exclusion applies (see the assumption on
    point (ix)). -/
def Art3Exclusion.applies : Art3Exclusion → Bool
  | .aminoAcid k t => k == .other && !t
  | _ => true

/-- Art. 3(2)(a): the facts about a substance added to food. -/
structure Substance where
  /-- Normally consumed as a food in itself. -/
  normallyConsumedAsFood : Bool
  /-- Normally used as a characteristic ingredient of food. -/
  characteristicIngredient : Bool
  /-- Intentionally added for a technological purpose in manufacture, processing,
      preparation, treatment, packaging, transport or storage. -/
  technologicalPurpose : Bool
  /-- It or its by-products become, or may reasonably be expected to become, directly or
      indirectly a component of the food. -/
  becomesComponent : Bool
  /-- The second subparagraph exclusion it falls under, if any. -/
  exclusion : Option Art3Exclusion := none
  /-- Nutritive value (irrelevant: "whether or not it has nutritive value"). -/
  nutritive : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(2)(a): whether an exclusion of the second subparagraph applies. -/
def Substance.excluded (s : Substance) : Bool :=
  match s.exclusion with
  | some e => e.applies
  | none => false

/-- Art. 3(2)(a): definition of food additive. -/
def isFoodAdditive (s : Substance) : Bool :=
  !s.normallyConsumedAsFood && !s.characteristicIngredient && s.technologicalPurpose &&
    s.becomesComponent && !s.excluded

/-- Art. 3(2)(a): nutritive value is irrelevant. -/
theorem isFoodAdditive_nutritive_irrelevant (s : Substance) (b : Bool) :
    isFoodAdditive { s with nutritive := b } = isFoodAdditive s := rfl

/-- Art. 3(2)(a)(i) to (xi): an applicable exclusion is never a food additive. -/
theorem excluded_not_additive (s : Substance) (h : s.excluded = true) :
    isFoodAdditive s = false := by
  simp [isFoodAdditive, h]

/-- Art. 3(2)(a): a substance normally consumed as a food is not a food additive. -/
theorem food_not_additive (s : Substance) (h : s.normallyConsumedAsFood = true) :
    isFoodAdditive s = false := by
  simp [isFoodAdditive, h]

/-- Art. 3(2)(a)(ix): glutamic acid used for its technological function (a flavour enhancer)
    is not excluded; an ordinary amino acid without technological function is. -/
theorem aminoAcid_exclusion :
    (Art3Exclusion.aminoAcid .glutamicAcid true).applies = false ∧
    (Art3Exclusion.aminoAcid .glutamicAcid false).applies = false ∧
    (Art3Exclusion.aminoAcid .other false).applies = true ∧
    (Art3Exclusion.aminoAcid .other true).applies = false := by decide

/-! ## Art. 3(2)(b): processing aid -/

/-- Art. 3(2)(b): the facts about a substance used in processing. -/
structure ProcessingUse where
  /-- (i) not consumed as a food by itself. -/
  notConsumedAsFood : Bool
  /-- (ii) intentionally used in processing to fulfil a technological purpose. -/
  usedInProcessing : Bool
  /-- (iii) residues are unintentional but technically unavoidable. -/
  residuesUnavoidable : Bool
  /-- (iii) the residues present a health risk. -/
  residueHealthRisk : Bool
  /-- (iii) the residues have a technological effect on the final product. -/
  technologicalEffectInFinal : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2)(b): definition of processing aid. -/
def isProcessingAid (u : ProcessingUse) : Bool :=
  u.notConsumedAsFood && u.usedInProcessing && u.residuesUnavoidable && !u.residueHealthRisk &&
    !u.technologicalEffectInFinal

/-- Art. 3(2)(b)(iii): a substance whose residues still have a technological effect on the
    final product is not a processing aid (it may be a food additive). -/
theorem effect_not_processingAid (u : ProcessingUse) (h : u.technologicalEffectInFinal = true) :
    isProcessingAid u = false := by
  simp [isProcessingAid, h]

/-! ## Art. 3(2)(d): unprocessed food -/

/-- Art. 3(2)(d): treatments of a food. The listed ones are not regarded as a substantial
    change; `substantial` is any treatment that substantially changes the original state. -/
inductive Treatment where
  | dividing | parting | severing | boning | mincing | skinning | paring | peeling | grinding
  | cutting | cleaning | trimming | deepFreezing | freezing | chilling | milling | husking
  | packing | unpacking
  /-- Any treatment resulting in a substantial change in the original state. -/
  | substantial
  deriving DecidableEq, Repr

/-- Art. 3(2)(d): the 19 treatments listed as not resulting in substantial change. -/
def nonSubstantialTreatments : List Treatment :=
  [.dividing, .parting, .severing, .boning, .mincing, .skinning, .paring, .peeling, .grinding,
   .cutting, .cleaning, .trimming, .deepFreezing, .freezing, .chilling, .milling, .husking,
   .packing, .unpacking]

/-- Art. 3(2)(d): 19 listed treatments. -/
theorem nonSubstantialTreatments_length : nonSubstantialTreatments.length = 19 := rfl

/-- Art. 3(2)(d): a food is unprocessed if none of its treatments is substantial. -/
def isUnprocessed (ts : List Treatment) : Bool := ts.all (· != .substantial)

/-- Art. 3(2)(d): minced, frozen meat is still unprocessed food. -/
theorem minced_frozen_unprocessed : isUnprocessed [.mincing, .freezing, .packing] = true := by
  decide

/-- Art. 3(2)(d): removing treatments keeps a food unprocessed. -/
theorem isUnprocessed_append_left (ts us : List Treatment)
    (h : isUnprocessed (ts ++ us) = true) : isUnprocessed ts = true := by
  simp only [isUnprocessed, List.all_append, Bool.and_eq_true] at h
  exact h.1

/-! ## Art. 3(2)(e), (f): no added sugars and energy-reduced food -/

/-- Art. 3(2)(e): a food with no added sugars: no added mono- or disaccharides and no added
    food containing them used for its sweetening properties. -/
def noAddedSugars (addedMonoDi addedSweeteningFood : Bool) : Bool :=
  !addedMonoDi && !addedSweeteningFood

/-- Art. 3(2)(f): energy-reduced food: energy value reduced by at least 30 % compared with the
    original or a similar product (`reduced * 10 ≤ original * 7`). -/
def energyReduced (original reduced : Nat) : Bool := decide (reduced * 10 ≤ original * 7)

/-- Art. 3(2)(f): the 30 % threshold (400 kcal original: 280 qualifies, 281 does not). -/
theorem energyReduced_threshold : energyReduced 400 280 = true ∧ energyReduced 400 281 = false := by
  decide

/-- Art. 3(2)(f): a product with even less energy also qualifies. -/
theorem energyReduced_mono {o r r' : Nat} (h : r' ≤ r) (hr : energyReduced o r = true) :
    energyReduced o r' = true := by
  simp only [energyReduced, decide_eq_true_eq] at *
  omega

/-! ## Annex I: functional classes (Art. 3(2)(c), Art. 9) -/

/-- Annex I, points 1 to 27: functional classes of food additives. -/
inductive FunctionalClass where
  | sweetener | colour | preservative | antioxidant | carrier | acid | acidityRegulator
  | antiCakingAgent | antiFoamingAgent | bulkingAgent | emulsifier | emulsifyingSalt
  | firmingAgent | flavourEnhancer | foamingAgent | gellingAgent | glazingAgent | humectant
  | modifiedStarch | packagingGas | propellant | raisingAgent | sequestrant | stabiliser
  | thickener | flourTreatmentAgent | contrastEnhancer
  deriving DecidableEq, Repr

/-- Annex I: the functional classes in the order of the Annex. -/
def annexI : List FunctionalClass :=
  [.sweetener, .colour, .preservative, .antioxidant, .carrier, .acid, .acidityRegulator,
   .antiCakingAgent, .antiFoamingAgent, .bulkingAgent, .emulsifier, .emulsifyingSalt,
   .firmingAgent, .flavourEnhancer, .foamingAgent, .gellingAgent, .glazingAgent, .humectant,
   .modifiedStarch, .packagingGas, .propellant, .raisingAgent, .sequestrant, .stabiliser,
   .thickener, .flourTreatmentAgent, .contrastEnhancer]

/-- Annex I: 27 functional classes (point 27, contrast enhancers, added by amendment). -/
theorem annexI_length : annexI.length = 27 := rfl

/-- Annex I: every class is listed. -/
theorem annexI_complete (c : FunctionalClass) : c ∈ annexI := by cases c <;> decide

/-- Art. 9(1): an additive is assigned to one class by its principal function; that does not
    preclude its use for several functions. -/
structure ListedAdditive where
  eNumber : String
  name : String
  /-- The class of its principal technological function. -/
  principal : FunctionalClass
  /-- The functions it may in fact exert. -/
  functions : List FunctionalClass := []
  deriving DecidableEq, Repr

/-- Art. 9(1), second subparagraph: the functions an additive may exert include its principal
    class and any other. -/
def ListedAdditive.mayExert (a : ListedAdditive) (c : FunctionalClass) : Bool :=
  a.principal == c || a.functions.contains c

/-! ## Arts. 6, 7, 8, 10 and 13: conditions for inclusion in the Union lists -/

/-- Art. 4(1), (2): the two Union lists. -/
inductive UnionList where
  /-- Annex II: additives in foods. -/
  | annexII
  /-- Annex III: additives in additives, enzymes, flavourings and nutrients. -/
  | annexIII
  deriving DecidableEq, Repr

/-- Art. 6(2)(a) to (d): purposes giving advantages and benefits to the consumer. -/
inductive Purpose where
  /-- (a) preserving the nutritional quality of the food. -/
  | preservesNutritionalQuality
  /-- (b) providing necessary ingredients for groups with special dietary needs. -/
  | specialDietaryNeeds
  /-- (c) keeping quality, stability or organoleptic properties, provided the nature,
      substance or quality of the food is not changed so as to mislead. -/
  | keepingQuality (misleadingChange : Bool)
  /-- (d) aiding manufacture, processing, ..., storage, provided it does not disguise faulty
      raw materials or undesirable (including unhygienic) practices. -/
  | aidsManufacture (disguisesFaults : Bool)
  deriving DecidableEq, Repr

/-- Art. 6(2)(c), (d): the provisos of the purposes. -/
def Purpose.valid : Purpose → Bool
  | .keepingQuality m => !m
  | .aidsManufacture d => !d
  | _ => true

/-- Art. 7(a) to (c): additional purposes of a sweetener. -/
inductive SweetenerPurpose where
  /-- (a) replacing sugars for energy-reduced, non-cariogenic or no-added-sugar food. -/
  | replaceSugarsReduced
  /-- (b) replacing sugars where this increases shelf life. -/
  | replaceSugarsShelfLife
  /-- (c) food for particular nutritional uses. -/
  | particularNutritionalUses
  deriving DecidableEq, Repr

/-- Art. 8(a) to (c): additional purposes of a colour. -/
inductive ColourPurpose where
  /-- (a) restoring the original appearance affected by processing, storage, packaging or
      distribution. -/
  | restoreAppearance
  /-- (b) making food more visually appealing. -/
  | visualAppeal
  /-- (c) giving colour to food otherwise colourless. -/
  | colourlessFood
  deriving DecidableEq, Repr

/-- The facts on which an application for inclusion is assessed (Arts. 6 to 8, 13). -/
structure Candidate where
  cls : FunctionalClass
  /-- Art. 6(1)(a): poses a safety concern at the proposed level, on the scientific evidence. -/
  safetyConcern : Bool
  /-- Art. 6(1)(b): reasonable technological need not achievable by other economically and
      technologically practicable means. -/
  technologicalNeed : Bool
  /-- Art. 6(1)(c): its use misleads the consumer. -/
  misleads : Bool
  /-- Art. 6(1): other legitimate factors, including environmental factors, are satisfied. -/
  otherFactorsOk : Bool := true
  /-- Art. 6(2): the purposes served. -/
  purposes : List Purpose
  /-- Art. 6(3): the additive reduces the nutritional quality of a food. -/
  reducesNutritionalQuality : Bool := false
  /-- Art. 6(3)(a): the food is not a significant component of a normal diet. -/
  notSignificantComponent : Bool := false
  /-- Art. 6(3)(b): necessary for foods for groups with special dietary needs. -/
  necessaryForSpecialDiet : Bool := false
  /-- Art. 7: sweetener purposes. -/
  sweetenerPurposes : List SweetenerPurpose := []
  /-- Art. 8: colour purposes. -/
  colourPurposes : List ColourPurpose := []
  /-- Art. 13(1): falls within the scope of Regulation 1829/2003 (GM). -/
  geneticallyModified : Bool := false
  /-- Art. 13(1): covered by an authorisation under Regulation 1829/2003. -/
  gmAuthorised : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(1)(a) to (c): general conditions. -/
def art6_1 (c : Candidate) : Bool :=
  !c.safetyConcern && c.technologicalNeed && !c.misleads && c.otherFactorsOk

/-- Art. 6(2): at least one valid purpose. -/
def art6_2 (c : Candidate) : Bool := c.purposes.any Purpose.valid

/-- Art. 6(3): an additive reducing nutritional quality only in Annex II and only under (a) or
    (b). -/
def art6_3 (c : Candidate) (l : UnionList) : Bool :=
  !c.reducesNutritionalQuality ||
    (l == .annexII && (c.notSignificantComponent || c.necessaryForSpecialDiet))

/-- Art. 7: a sweetener in Annex II must also serve an Art. 7 purpose. -/
def art7 (c : Candidate) (l : UnionList) : Bool :=
  !(l == .annexII && c.cls == .sweetener) || !c.sweetenerPurposes.isEmpty

/-- Art. 8: a colour in Annex II must also serve an Art. 8 purpose. -/
def art8 (c : Candidate) (l : UnionList) : Bool :=
  !(l == .annexII && c.cls == .colour) || !c.colourPurposes.isEmpty

/-- Art. 13(1): a GM additive needs an authorisation under Regulation 1829/2003. -/
def art13 (c : Candidate) : Bool := !c.geneticallyModified || c.gmAuthorised

/-- Art. 10(1) with Arts. 6, 7, 8 and 13(1): eligibility for inclusion in a Union list. -/
def eligible (c : Candidate) (l : UnionList) : Bool :=
  art6_1 c && art6_2 c && art6_3 c l && art7 c l && art8 c l && art13 c

/-- Art. 6(1)(a): no listed additive poses a safety concern at the proposed level. -/
theorem eligible_safe (c : Candidate) (l : UnionList) (h : eligible c l = true) :
    c.safetyConcern = false := by
  cases hs : c.safetyConcern
  · rfl
  · simp [eligible, art6_1, hs] at h

/-- Art. 7: a sweetener with no Art. 7 purpose cannot enter Annex II, whatever its other
    merits. -/
theorem sweetener_needs_art7 (c : Candidate) (hc : c.cls = .sweetener)
    (hp : c.sweetenerPurposes = []) : eligible c .annexII = false := by
  simp [eligible, art7, hc, hp]

/-- Art. 8: likewise for a colour. -/
theorem colour_needs_art8 (c : Candidate) (hc : c.cls = .colour)
    (hp : c.colourPurposes = []) : eligible c .annexII = false := by
  simp [eligible, art8, hc, hp]

/-- Art. 6(3): the derogation is not available for Annex III. -/
theorem reducing_not_annexIII (c : Candidate) (h : c.reducesNutritionalQuality = true) :
    eligible c .annexIII = false := by
  simp [eligible, art6_3, h]

/-- Art. 6(2)(d): an additive whose only purpose is to disguise faulty raw materials is not
    eligible. -/
theorem disguising_not_eligible (c : Candidate) (l : UnionList)
    (h : c.purposes = [.aidsManufacture true]) : eligible c l = false := by
  simp [eligible, art6_2, h, Purpose.valid]

/-- Arts. 6 and 7: non-vacuity: an intense sweetener for energy-reduced drinks. -/
def sampleSweetener : Candidate :=
  { cls := .sweetener, safetyConcern := false, technologicalNeed := true, misleads := false,
    purposes := [.keepingQuality false], sweetenerPurposes := [.replaceSugarsReduced] }

/-- Arts. 6, 7 and 10(1): the sample sweetener is eligible for Annex II. -/
theorem sampleSweetener_eligible : eligible sampleSweetener .annexII = true := by decide

/-- Art. 10(2)(a) to (d): the content of an entry in Annex II. -/
structure Entry where
  /-- (a) name and E number. -/
  eNumber : String
  name : String
  /-- (b) the food category (Annex II Part D number). -/
  category : String
  /-- (c) the maximum level (Art. 11). -/
  level : Nat
  /-- (d) restrictions on sale directly to the final consumer. -/
  noDirectSale : Bool := false
  deriving DecidableEq, Repr

/-! ## Art. 11: levels of use -/

/-- Art. 11(1), (2) and Art. 3(2)(h): a maximum level, numerical (mg/kg or mg/l) or quantum
    satis. -/
inductive MaxLevel where
  | quantumSatis
  | numeric (mg : Nat)
  deriving DecidableEq, Repr

/-- Art. 11(2), (3) and Art. 3(2)(h): whether an amount is within the level. `amount` is
    measured in the food as marketed; `dilution` is the minimum dilution factor for dried or
    concentrated foods to be reconstituted (1 otherwise), so that the level applies to the food
    as reconstituted. Quantum satis requires good manufacturing practice (`gmp`): no more than
    necessary and no misleading. -/
def MaxLevel.allows (m : MaxLevel) (amount dilution : Nat) (gmp : Bool) : Bool :=
  match m with
  | .quantumSatis => gmp
  | .numeric mg => decide (amount ≤ mg * dilution)

/-- Art. 11(3): a lower amount is always within a numerical level. -/
theorem allows_mono {mg a b d : Nat} (g : Bool) (h : a ≤ b)
    (hb : (MaxLevel.numeric mg).allows b d g = true) : (MaxLevel.numeric mg).allows a d g = true := by
  simp only [MaxLevel.allows, decide_eq_true_eq] at *
  omega

/-- Art. 11(3): a concentrate diluted five times may contain five times the level. -/
theorem concentrate_example :
    (MaxLevel.numeric 150).allows 750 5 true = true ∧
    (MaxLevel.numeric 150).allows 750 1 true = false := by decide

/-! ## Art. 12: changes in production -/

/-- Art. 12: a significant change in production methods or starting materials, or a change in
    particle size (for example through nanotechnology), makes a different additive needing a
    new entry or new specifications before placing on the market. -/
def needsNewEntry (methodChange materialChange particleSizeChange : Bool) : Bool :=
  methodChange || materialChange || particleSizeChange

/-! ## Arts. 4, 5, 15, 16 and 17: use in foods -/

/-- Arts. 15, 16 and 18: the food in which an additive is used or present. -/
structure TargetFood where
  /-- Art. 3(2)(d): unprocessed food. -/
  unprocessed : Bool := false
  /-- Art. 16 and Art. 18(2): food for infants and young children (Regulation 609/2013),
      including foods for special medical purposes for them. -/
  infant : Bool := false
  /-- Compound food (several ingredients). -/
  compound : Bool := false
  /-- Art. 18(1)(c): to be used solely in the preparation of a compound food. -/
  solelyForCompound : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(1), Arts. 15 and 16: an additive may be used in a food only if Annex II permits it
    for that food (`listed`); in unprocessed foods and in foods for infants and young children
    only if Annex II specifically provides for that use (`specific`). -/
def mayUse (f : TargetFood) (listed specific : Bool) : Bool :=
  listed && (!(f.unprocessed || f.infant) || specific)

/-- Art. 15: an additive listed only generally may not be used in unprocessed food. -/
theorem unprocessed_needs_specific (f : TargetFood) (h : f.unprocessed = true) :
    mayUse f true false = false := by
  simp [mayUse, h]

/-- Art. 16: likewise for foods for infants and young children. -/
theorem infant_needs_specific (f : TargetFood) (h : f.infant = true) :
    mayUse f true false = false := by
  simp [mayUse, h]

/-- Art. 4(1): an unlisted additive is never used. -/
theorem unlisted_never (f : TargetFood) (s : Bool) : mayUse f false s = false := rfl

/-- Art. 17: only Annex II colours for health marking, other meat markings and the decorative
    colouring or stamping of eggshells. -/
def markingColourAllowed (isColourInAnnexII : Bool) : Bool := isColourInAnnexII

/-- Art. 5 with Art. 14 of Regulation 178/2002: a food (or additive) may be placed on the
    market only if it is safe and the use of the additive complies with this Regulation. -/
def mayBePlaced (a : GeneralFoodLaw.SafetyAssessment) (compliant : Bool) : Bool :=
  GeneralFoodLaw.mayBePlacedOnMarket a && compliant

/-- Art. 5: a safe food with a non-compliant additive is still barred. -/
theorem noncompliant_barred (a : GeneralFoodLaw.SafetyAssessment) :
    mayBePlaced a false = false := by
  simp [mayBePlaced]

/-! ## Art. 18 and Annex II Part A point 8: carry-over -/

/-- Annex II, Part A, Table 1: foods in which an additive may not be present by virtue of
    Art. 18(1)(a). -/
inductive Table1Item where
  /-- 1. Unprocessed foods (Art. 3), excluding meat preparations (Regulation 853/2004). -/
  | unprocessed
  /-- 2. Honey (Directive 2001/110/EC). -/
  | honey
  /-- 3. Non-emulsified oils and fats of animal or vegetable origin. -/
  | nonEmulsifiedOils
  /-- 4. Butter. -/
  | butter
  /-- 5. Unflavoured pasteurised and sterilised (including UHT) milk and unflavoured plain
      pasteurised cream (excluding reduced fat cream). -/
  | plainMilkCream
  /-- 6. Unflavoured fermented milk products, not heat-treated after fermentation. -/
  | fermentedMilk
  /-- 7. Unflavoured buttermilk (excluding sterilised buttermilk). -/
  | buttermilk
  /-- 8. Natural mineral water, spring water and all other bottled or packed waters. -/
  | water
  /-- 9. Coffee (excluding flavoured instant coffee) and coffee extracts. -/
  | coffee
  /-- 10. Unflavoured leaf tea. -/
  | leafTea
  /-- 11. Sugars (Directive 2001/111/EC). -/
  | sugars
  /-- 12. Dry pasta, excluding gluten-free pasta and pasta for hypoproteic diets. -/
  | dryPasta
  /-- 13. Foods for infants and young children (Regulation 609/2013), including foods for
      special medical purposes for them. -/
  | infantFoods
  deriving DecidableEq, Repr

/-- Annex II, Part A, Table 1, in order. -/
def table1 : List Table1Item :=
  [.unprocessed, .honey, .nonEmulsifiedOils, .butter, .plainMilkCream, .fermentedMilk,
   .buttermilk, .water, .coffee, .leafTea, .sugars, .dryPasta, .infantFoods]

/-- Annex II, Part A, Table 1: 13 items. -/
theorem table1_length : table1.length = 13 := rfl

/-- Annex II, Part A, Table 2: foods in which a food colour may not be present by virtue of
    Art. 18(1)(a) (items 1 to 32). -/
inductive Table2Item where
  | unprocessed | bottledWaters | plainMilk | chocolateMilk | fermentedMilk | preservedMilks
  | buttermilk | cream | oilsAndFats | cheese | sheepGoatButter | eggs | flourAndStarches
  | bread | pastaGnocchi | sugar | tomatoPaste | tomatoSauces | juicesNectars
  | processedFruitVeg | extraJam | fishMeatPoultry | cocoaProducts | coffeeTeaInfusions
  | saltSpices | wine | spiritDrinks | aromatisedWineDrinks | wineVinegar | infantFoods
  | honey | malt
  deriving DecidableEq, Repr

/-- Annex II, Part A, Table 2, in order. -/
def table2 : List Table2Item :=
  [.unprocessed, .bottledWaters, .plainMilk, .chocolateMilk, .fermentedMilk, .preservedMilks,
   .buttermilk, .cream, .oilsAndFats, .cheese, .sheepGoatButter, .eggs, .flourAndStarches,
   .bread, .pastaGnocchi, .sugar, .tomatoPaste, .tomatoSauces, .juicesNectars,
   .processedFruitVeg, .extraJam, .fishMeatPoultry, .cocoaProducts, .coffeeTeaInfusions,
   .saltSpices, .wine, .spiritDrinks, .aromatisedWineDrinks, .wineVinegar, .infantFoods,
   .honey, .malt]

/-- Annex II, Part A, Table 2: 32 items. -/
theorem table2_length : table2.length = 32 := rfl

/-- Annex II, Part A, Table 1, item 1: an unprocessed food is in Table 1 unless it is a meat
    preparation. -/
def table1OfUnprocessed (meatPreparation : Bool) : Option Table1Item :=
  if meatPreparation then none else some .unprocessed

/-- Art. 18(4): compound foods in which a sweetener may be carried over. -/
inductive SweetCompound where
  | noAddedSugars | energyReduced | lowCalorieDiet | nonCariogenic | increasedShelfLife
  deriving DecidableEq, Repr

/-- Art. 18 and Annex II Part A point 8: the food in which carried-over presence is assessed. -/
structure CarryFood where
  food : TargetFood
  /-- Annex II, Part A, Table 1 item, if any. -/
  table1 : Option Table1Item := none
  /-- Annex II, Part A, Table 2 item, if any. -/
  table2 : Option Table2Item := none
  /-- Art. 18(2): carry-over "specifically provided for" in such a food. -/
  specificallyProvided : Bool := false
  /-- Art. 18(4): the kind of compound food, if any. -/
  sweetCompound : Option SweetCompound := none
  deriving DecidableEq, Repr

/-- Art. 18(1)(a) to (c) and (4): the route by which the additive came to be present. -/
inductive Route where
  /-- (1)(a): permitted in one of the ingredients of the compound food. -/
  | viaIngredient (permittedInIngredient : Bool)
  /-- (1)(b): permitted in the added additive, enzyme or flavouring (i), carried over via it
      (ii), with or without a technological function in the final food (iii). -/
  | viaPreparation (permittedInPreparation carriedOver technologicalFunction : Bool)
  /-- (1)(c): in a food to be used solely in a compound food that complies. -/
  | forCompound (compoundComplies : Bool)
  /-- (4): a sweetener permitted in one of the ingredients of a compound food. -/
  | sweetenerViaIngredient (permittedInIngredient : Bool)
  deriving DecidableEq, Repr

/-- Art. 18(2): paragraph 1 does not apply to foods for infants and young children, except
    where specifically provided for. -/
def CarryFood.para1Applies (f : CarryFood) : Bool := !f.food.infant || f.specificallyProvided

/-- Art. 18 with Annex II Part A point 8: whether carry-over permits the presence of an
    additive of class `cls`. -/
def carryOverPermits (f : CarryFood) (cls : FunctionalClass) : Route → Bool
  | .viaIngredient p =>
      f.para1Applies && f.food.compound && p && f.table1.isNone &&
        !(cls == .colour && f.table2.isSome)
  | .viaPreparation p c t => f.para1Applies && p && c && !t
  | .forCompound ok => f.para1Applies && f.food.solelyForCompound && ok
  | .sweetenerViaIngredient p =>
      f.para1Applies && cls == .sweetener && f.food.compound && f.sweetCompound.isSome && p

/-- Art. 18: presence is permitted if Annex II permits it directly or carry-over does. -/
def presencePermitted (f : CarryFood) (cls : FunctionalClass) (direct : Bool) (r : Route) : Bool :=
  direct || carryOverPermits f cls r

/-- Art. 18(2), (3) and Annex II Part A point 8: the cases in which the text expressly bars
    carry-over. -/
def expresslyBarred (f : CarryFood) (cls : FunctionalClass) : Route → Bool
  | .viaIngredient _ =>
      (f.food.infant && !f.specificallyProvided) || f.table1.isSome ||
        (cls == .colour && f.table2.isSome)
  | .viaPreparation _ _ t => (f.food.infant && !f.specificallyProvided) || t
  | .forCompound _ => f.food.infant && !f.specificallyProvided
  | .sweetenerViaIngredient _ => f.food.infant && !f.specificallyProvided

/-- Art. 18(2), (3) and Annex II Part A point 8: carry-over never permits an additive where the
    text expressly bars it. -/
theorem carryOver_never_where_barred (f : CarryFood) (cls : FunctionalClass) (r : Route)
    (h : expresslyBarred f cls r = true) : carryOverPermits f cls r = false := by
  cases r with
  | viaIngredient p =>
    simp only [expresslyBarred, Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true'] at h
    simp only [carryOverPermits, CarryFood.para1Applies]
    rcases h with (⟨h1, h2⟩ | h3) | h4
    · simp [h1, h2]
    · cases ht : f.table1 <;> simp_all
    · cases ht : f.table2 <;> simp_all
  | viaPreparation p c t =>
    simp only [expresslyBarred, Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true'] at h
    simp only [carryOverPermits, CarryFood.para1Applies]
    rcases h with ⟨h1, h2⟩ | h3
    · simp [h1, h2]
    · simp [h3]
  | forCompound ok =>
    simp only [expresslyBarred, Bool.and_eq_true, Bool.not_eq_true'] at h
    simp [carryOverPermits, CarryFood.para1Applies, h.1, h.2]
  | sweetenerViaIngredient p =>
    simp only [expresslyBarred, Bool.and_eq_true, Bool.not_eq_true'] at h
    simp [carryOverPermits, CarryFood.para1Applies, h.1, h.2]

/-- Art. 18: where carry-over is expressly barred, an additive may be present only if Annex II
    permits it directly in that food. -/
theorem presence_iff_direct_when_barred (f : CarryFood) (cls : FunctionalClass) (d : Bool)
    (r : Route) (h : expresslyBarred f cls r = true) : presencePermitted f cls d r = d := by
  simp [presencePermitted, carryOver_never_where_barred f cls r h]

/-- Art. 18(2) and Art. 16: no carry-over route at all into foods for infants and young
    children unless specifically provided for. -/
theorem carryOver_infant (f : CarryFood) (cls : FunctionalClass) (r : Route)
    (h1 : f.food.infant = true) (h2 : f.specificallyProvided = false) :
    carryOverPermits f cls r = false := by
  apply carryOver_never_where_barred
  cases r <;> simp [expresslyBarred, h1, h2]

/-- Annex II Part A point 8, Table 1: no carry-over via an ingredient into a Table 1 food
    (honey, butter, plain milk, unprocessed food...). -/
theorem carryOver_table1 (f : CarryFood) (cls : FunctionalClass) (p : Bool) (i : Table1Item)
    (h : f.table1 = some i) : carryOverPermits f cls (.viaIngredient p) = false := by
  apply carryOver_never_where_barred
  simp [expresslyBarred, h]

/-- Annex II Part A point 8, Table 2: no colour carried over via an ingredient into a Table 2
    food. -/
theorem carryOver_table2_colour (f : CarryFood) (p : Bool) (i : Table2Item)
    (h : f.table2 = some i) : carryOverPermits f .colour (.viaIngredient p) = false := by
  apply carryOver_never_where_barred
  simp [expresslyBarred, h]

/-- Art. 18(3): an additive with a technological function in the final food is not carried
    over: it must comply with the conditions of use for that food. -/
theorem carryOver_techFunction (f : CarryFood) (cls : FunctionalClass) (p c : Bool) :
    carryOverPermits f cls (.viaPreparation p c true) = false := by
  apply carryOver_never_where_barred
  simp [expresslyBarred]

/-- Annex II, Part A, Tables 1 and 2, item 1: a meat preparation (unprocessed, compound). -/
def meatPreparation : CarryFood :=
  { food := { compound := true, unprocessed := true }, table1 := table1OfUnprocessed true,
    table2 := some .unprocessed }

/-- Art. 18(2), (4): a compound food for young children with no added sugars. -/
def infantNoSugar : CarryFood :=
  { food := { compound := true, infant := true }, sweetCompound := some .noAddedSugars }

/-- Art. 18(4): an energy-reduced compound food. -/
def energyReducedCompound : CarryFood :=
  { food := { compound := true }, sweetCompound := some .energyReduced }

/-- Annex II Part A point 8 is limited to Art. 18(1)(a): Table 2 does not bar a preservative
    carried over via an ingredient into bread (counterexample to "Table 2 bars every
    additive"). -/
theorem table2_only_colours :
    carryOverPermits { food := { compound := true }, table2 := some .bread } .preservative
      (.viaIngredient true) = true := by decide

/-- Annex II Part A, Table 1, item 1: a meat preparation is not in Table 1, so a preservative
    permitted in an ingredient may be carried over; a colour is still barred by Table 2, item 1
    (which has no meat preparation exception). -/
theorem meatPreparation_carryOver :
    carryOverPermits meatPreparation .preservative (.viaIngredient true) = true ∧
    carryOverPermits meatPreparation .colour (.viaIngredient true) = false := by decide

/-- Art. 18(1)(a): non-vacuity: a fruit yoghurt whose fruit preparation may contain a
    preservative. -/
theorem fruitYoghurt_carryOver :
    carryOverPermits { food := { compound := true } } .preservative (.viaIngredient true) = true := by
  decide

/-- Art. 18(4): a sweetener in an energy-reduced compound food via an ingredient; the reading
    adopted for infant foods bars it (see the Assumptions). -/
theorem art18_4_infant_reading :
    carryOverPermits energyReducedCompound .sweetener (.sweetenerViaIngredient true) = true ∧
    carryOverPermits infantNoSugar .sweetener (.sweetenerViaIngredient true) = false := by
  decide

/-! ## Arts. 21 and 22: additives not intended for sale to the final consumer -/

/-- Art. 22(1)(a) to (j), (2) and (3): the labelling items. -/
inductive B2BItem where
  /-- (a) name and/or E-number, or a sales description including them. -/
  | name
  /-- (b) 'for food', 'restricted use in food' or a more specific reference. -/
  | forFood
  /-- (c) special conditions of storage and/or use. -/
  | storage
  /-- (d) batch or lot mark. -/
  | batch
  /-- (e) instructions for use. -/
  | instructions
  /-- (f) name or business name and address of the manufacturer, packager or seller. -/
  | operator
  /-- (g) maximum quantity of each component subject to quantitative limitation. -/
  | maxQuantity
  /-- (h) net quantity. -/
  | netQuantity
  /-- (i) date of minimum durability or use-by date. -/
  | date
  /-- (j) allergen information (Annex II to Regulation 1169/2011). -/
  | allergens
  /-- (2) list of all ingredients in descending order by weight. -/
  | ingredientList
  /-- (3) list of substances added to facilitate storage, sale, standardisation, dilution or
      dissolution, in descending order by weight. -/
  | addedSubstances
  deriving DecidableEq, Repr

/-- Art. 22: all items, in order. -/
def b2bItems : List B2BItem :=
  [.name, .forFood, .storage, .batch, .instructions, .operator, .maxQuantity, .netQuantity,
   .date, .allergens, .ingredientList, .addedSubstances]

/-- Art. 22: a sale of food additives not intended for the final consumer. -/
structure B2BSale where
  /-- (c) special storage or use conditions needed. -/
  storageNeeded : Bool := false
  /-- (e) omission of instructions would preclude appropriate use. -/
  instructionsNeeded : Bool := false
  /-- (g) a component is subject to quantitative limitation in food. -/
  quantitativeLimit : Bool := false
  /-- (j) an allergen is present. -/
  allergenRelevant : Bool := false
  /-- (2) sold mixed with each other and/or with food ingredients. -/
  mixed : Bool := false
  /-- (3) substances added to facilitate storage, sale and so on. -/
  carriers : Bool := false
  /-- (4) 'not for retail sale' easily visible on the packaging. -/
  notForRetailMark : Bool := false
  /-- (5) supplied in tankers. -/
  tanker : Bool := false
  deriving DecidableEq, Repr

/-- Art. 22(1) to (3): whether an item is required. -/
def B2BSale.requires (s : B2BSale) : B2BItem → Bool
  | .storage => s.storageNeeded
  | .instructions => s.instructionsNeeded
  | .maxQuantity => s.quantitativeLimit
  | .allergens => s.allergenRelevant
  | .ingredientList => s.mixed
  | .addedSubstances => s.carriers
  | _ => true

/-- Art. 22(4), (5): whether an item may appear merely on the consignment documents. -/
def B2BSale.documentsSuffice (s : B2BSale) (i : B2BItem) : Bool :=
  s.tanker ||
    (s.notForRetailMark &&
      [B2BItem.instructions, .operator, .maxQuantity, .ingredientList, .addedSubstances].contains i)

/-- Art. 22(1) to (5): where each item is given (packaging or consignment documents). -/
structure B2BLabel where
  onPackaging : List B2BItem
  onDocuments : List B2BItem := []
  deriving DecidableEq, Repr

/-- Arts. 21(1) and 22: the labelling complies. -/
def b2bCompliant (s : B2BSale) (l : B2BLabel) : Bool :=
  b2bItems.all fun i =>
    !s.requires i || l.onPackaging.contains i || (s.documentsSuffice i && l.onDocuments.contains i)

/-- Art. 22(5): for tankers, everything on the accompanying documents suffices. -/
theorem tanker_documents (s : B2BSale) (h : s.tanker = true) :
    b2bCompliant s { onPackaging := [], onDocuments := b2bItems } = true := by
  simp [b2bCompliant, B2BSale.documentsSuffice, h, b2bItems]

/-- Art. 22(1)(d), (4): outside tankers, the batch mark must be on the packaging, even with
    'not for retail sale'. -/
theorem batch_on_packaging (s : B2BSale) (h : s.tanker = false) (l : B2BLabel)
    (hb : l.onPackaging.contains .batch = false) : b2bCompliant s l = false := by
  simp only [b2bCompliant, List.all_eq_false]
  refine ⟨.batch, by decide, ?_⟩
  simp [B2BSale.requires, B2BSale.documentsSuffice, h]
  simpa using hb

/-! ## Art. 23 and Annex II Part A point 5: additives for sale to the final consumer -/

/-- Art. 22(1)(a) and 23(1)(a): how the additive is identified. -/
structure Identification where
  name : Bool
  eNumber : Bool
  deriving DecidableEq, Repr

/-- Art. 22(1)(a): name and/or E-number. -/
def Identification.b2bOk (i : Identification) : Bool := i.name || i.eNumber

/-- Art. 23(1)(a): name and E-number. -/
def Identification.consumerOk (i : Identification) : Bool := i.name && i.eNumber

/-- Arts. 22(1)(a) and 23(1)(a): consumer labelling is stricter. -/
theorem consumer_stricter (i : Identification) (h : i.consumerOk = true) : i.b2bOk = true := by
  cases i with
  | mk n e => cases n <;> cases e <;> simp_all [Identification.consumerOk, Identification.b2bOk]

/-- Arts. 22(1)(a), 23(1)(a): the name alone suffices between businesses, not for consumers. -/
theorem nameOnly : (Identification.mk true false).b2bOk = true ∧
    (Identification.mk true false).consumerOk = false := by decide

/-- Art. 23(3): sweeteners relevant for the warnings. -/
inductive SweetenerKind where
  | polyol | aspartame | aspartameAcesulfameSalt
  /-- Any other sweetener. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 23(3)(a): the polyol warning. -/
def polyolWarning : String := "excessive consumption may induce laxative effects"

/-- Art. 23(3)(b): the aspartame warning. -/
def aspartameWarning : String := "contains a source of phenylalanine"

/-- Art. 23(3): warnings on a table-top sweetener with the given sweeteners. -/
def tableTopWarnings (ks : List SweetenerKind) : List String :=
  (if ks.contains .polyol then [polyolWarning] else []) ++
    (if ks.contains .aspartame || ks.contains .aspartameAcesulfameSalt then [aspartameWarning]
     else [])

/-- Art. 23(2): the sales description of a table-top sweetener (for a single sweetener
    name or a joined list of names). -/
def tableTopDescription (sweetenerNames : String) : String :=
  sweetenerNames ++ "-based table-top sweetener"

/-- Art. 23(3)(b): aspartame always triggers the phenylalanine warning. -/
theorem aspartame_warning (ks : List SweetenerKind) (h : ks.contains .aspartame = true) :
    aspartameWarning ∈ tableTopWarnings ks := by
  have h' : SweetenerKind.aspartame ∈ ks := by simpa using h
  simp [tableTopWarnings, h']

/-- Annex II, Part A, point 5: colours that may not be sold directly to the consumer. -/
def noDirectSaleColours : List String :=
  ["E 123", "E 127", "E 160b(i)", "E 160b(ii)", "E 161g", "E 171", "E 173", "E 180"]

/-- Art. 10(2)(d), Art. 23 and Annex II Part A point 5: whether an additive may be sold
    directly to the final consumer. -/
def directSaleAllowed (eNumber : String) : Bool := !noDirectSaleColours.contains eNumber

/-- Regulation 1169/2011, Annex V, points 11 and 6 (module `FoodInformation`): a food additive
    or table-top sweetener sold to the consumer needs no nutrition declaration. -/
theorem additive_no_nutrition (f : FoodInformation.Food) (k : FoodInformation.AnnexV)
    (h : f.annexV = some k) : f.requires .nutrition = false := by
  simp [FoodInformation.Food.requires, FoodInformation.Food.nutritionRequired, h]

/-! ## Art. 24 and Annex V: colours requiring a warning -/

/-- Annex V: the six colours. -/
inductive AnnexVColour where
  | sunsetYellow | quinolineYellow | carmoisine | alluraRed | tartrazine | ponceau4R
  deriving DecidableEq, Repr

/-- Annex V: E numbers. -/
def AnnexVColour.eNumber : AnnexVColour → String
  | .sunsetYellow => "E 110"
  | .quinolineYellow => "E 104"
  | .carmoisine => "E 122"
  | .alluraRed => "E 129"
  | .tartrazine => "E 102"
  | .ponceau4R => "E 124"

/-- Annex V: the six colours in the order of the Annex. -/
def annexV : List AnnexVColour :=
  [.sunsetYellow, .quinolineYellow, .carmoisine, .alluraRed, .tartrazine, .ponceau4R]

/-- Annex V: six colours. -/
theorem annexV_length : annexV.length = 6 := rfl

/-- Annex V: the information required after the name or E number of the colours. -/
def annexVStatement : String := "may have an adverse effect on activity and attention in children."

/-- Art. 24(1): a colour used in a food, with whether it was used only for health or other
    marking on meat products or for stamping or decorative colouring of eggshells (Annex V,
    exception (a)). -/
structure ColourUse where
  colour : AnnexVColour
  markingOnly : Bool := false
  deriving DecidableEq, Repr

/-- Annex V, exception (b): beverages with more than 1,2 % vol. alcohol (reusing
    `FoodInformation.Food.alcoholic`). -/
def alcoholicBeverage (f : FoodInformation.Food) : Bool := f.liquid && f.alcoholic

/-- Art. 24(1) and Annex V: the colours to be named in the warning. -/
def warningColours (f : FoodInformation.Food) (uses : List ColourUse) : List AnnexVColour :=
  if alcoholicBeverage f then [] else (uses.filter (fun u => !u.markingOnly)).map (·.colour)

/-- Art. 24(1) and Annex V: the additional information, if any. -/
def warning (f : FoodInformation.Food) (uses : List ColourUse) : Option String :=
  match warningColours f uses with
  | [] => none
  | cs => some (String.intercalate ", " (cs.map AnnexVColour.eNumber) ++ ": " ++ annexVStatement)

/-- Annex V (b): no warning on a beverage above 1,2 % vol. -/
theorem no_warning_alcoholic (f : FoodInformation.Food) (uses : List ColourUse)
    (h : alcoholicBeverage f = true) : warning f uses = none := by
  simp [warning, warningColours, h]

/-- Art. 24(1): any non-marking use of an Annex V colour in a non-alcoholic food requires the
    warning. -/
theorem warning_required (f : FoodInformation.Food) (u : ColourUse) (us : List ColourUse)
    (h : alcoholicBeverage f = false) (hm : u.markingOnly = false) :
    (warning f (u :: us)).isSome = true := by
  simp [warning, warningColours, h, hm]

/-! ## Dates: Arts. 30, 31, 32 and 35 -/

/-- Art. 35: publication in OJ L 354 of 31 December 2008. -/
def published : Date := ⟨2008, 12, 31⟩

/-- Art. 35, first paragraph: in force on the 20th day following publication. -/
def inForce : Date := ⟨2009, 1, 20⟩

/-- Art. 35: the 20th day following 31 December 2008 is 20 January 2009. -/
theorem inForce_eq : Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 35, second paragraph: application from 20 January 2010. -/
def application : Date := ⟨2010, 1, 20⟩

/-- Art. 35, third paragraph: Art. 24 applies from 20 July 2010. -/
def art24Application : Date := ⟨2010, 7, 20⟩

/-- Art. 35, third paragraph: Art. 23(4) applies from 20 January 2011. -/
def art23_4Application : Date := ⟨2011, 1, 20⟩

/-- Art. 30(1) to (3): the review of existing additives to be completed by 20 January 2011. -/
def reviewDeadline : Date := ⟨2011, 1, 20⟩

/-- Art. 35: the dates are in order (entry into force, application, Art. 24, Art. 23(4)). -/
theorem dates_ordered : inForce < application ∧ application < art24Application ∧
    art24Application < art23_4Application := by decide

/-- Art. 31, third paragraph: a food not complying with Art. 24 may still be marketed if it
    was placed on the market or labelled before 20 July 2010, until its date of minimum
    durability or use-by date. -/
def art24TransitionOk (labelled durability today : Date) : Bool :=
  decide (labelled < art24Application) && decide (today ≤ durability)

/-- Art. 31: food labelled on or after 20 July 2010 gets no transition. -/
theorem no_transition_after (labelled durability today : Date) (h : art24Application ≤ labelled) :
    art24TransitionOk labelled durability today = false := by
  have h' : art24Application.toDays ≤ labelled.toDays := h
  simp only [art24TransitionOk, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left
  intro hl
  have hl' : labelled.toDays < art24Application.toDays := hl
  omega

/-- Art. 32(1): additives permitted before 20 January 2009 are re-evaluated by EFSA. -/
def reevaluationCutoff : Date := ⟨2009, 1, 20⟩

/-- Art. 32(2): the evaluation programme to be adopted by 20 January 2010. -/
def programmeDeadline : Date := ⟨2010, 1, 20⟩

/-- Art. 32(1): whether an additive first permitted on `d` is subject to re-evaluation. -/
def subjectToReevaluation (firstPermitted : Date) : Bool := decide (firstPermitted < reevaluationCutoff)

/-- Art. 32(1): the cut-off is the date of entry into force. -/
theorem reevaluationCutoff_eq_inForce : reevaluationCutoff = inForce := rfl

/-- Art. 32(1): an additive permitted earlier than one subject to re-evaluation is also
    subject to it. -/
theorem reevaluation_mono {a b : Date} (h : a ≤ b) (hb : subjectToReevaluation b = true) :
    subjectToReevaluation a = true := by
  have h' : a.toDays ≤ b.toDays := h
  simp only [subjectToReevaluation, decide_eq_true_eq] at *
  have hb' : b.toDays < reevaluationCutoff.toDays := hb
  show a.toDays < reevaluationCutoff.toDays
  omega

/-! ## Annex II Part E: a sample (categories 14.1.4 and 01.1) -/

/-- Annex II, Part E: the additives of the sample. -/
inductive SampleAdditive where
  /-- E 950 acesulfame K. -/
  | acesulfameK
  /-- E 951 aspartame. -/
  | aspartame
  /-- E 955 sucralose. -/
  | sucralose
  /-- E 210-213 benzoic acid and benzoates. -/
  | benzoates
  /-- E 200-202 sorbic acid and potassium sorbate. -/
  | sorbates
  /-- E 104 quinoline yellow. -/
  | quinolineYellow
  /-- E 110 sunset yellow FCF. -/
  | sunsetYellow
  /-- E 124 Ponceau 4R. -/
  | ponceau4R
  /-- E 331 sodium citrates. -/
  | sodiumCitrates
  /-- E 338-452 phosphoric acid and phosphates (as P2O5). -/
  | phosphates
  deriving DecidableEq, Repr

/-- Annex II, Part D, category 14.1.4: a flavoured drink. -/
structure FlavouredDrink where
  /-- Energy-reduced or with no added sugar (Art. 3(2)(e), (f)). -/
  energyReducedOrNoAddedSugar : Bool := false
  dairyBased : Bool := false
  chocolateMilkOrMalt : Bool := false
  /-- E 210-213 also used (sorbate 250 mg/l entry). -/
  benzoatesAlsoUsed : Bool := false
  deriving DecidableEq, Repr

/-- Annex II, Part E, category 14.1.4: maximum level in mg/l, `none` if not permitted. -/
def flavouredDrinkMax (d : FlavouredDrink) : SampleAdditive → Option Nat
  | .acesulfameK => if d.energyReducedOrNoAddedSugar then some 350 else none
  | .aspartame => if d.energyReducedOrNoAddedSugar then some 600 else none
  | .sucralose => if d.energyReducedOrNoAddedSugar then some 300 else none
  | .benzoates => if d.dairyBased then none else some 150
  | .sorbates => if d.benzoatesAlsoUsed then some 250 else if d.dairyBased then none else some 300
  | .quinolineYellow => if d.chocolateMilkOrMalt then none else some 10
  | .sunsetYellow => if d.chocolateMilkOrMalt then none else some 20
  | .ponceau4R => if d.chocolateMilkOrMalt then none else some 10
  | _ => none

/-- Annex II, Part E, category 14.1.4, footnote (61): E 104, E 110, E 124 and the Group III
    colours together may not exceed the Group III maximum of 100 mg/l. -/
def colourMixOk (d : FlavouredDrink) (e104 e110 e124 groupIII : Nat) : Bool :=
  !d.chocolateMilkOrMalt && decide (e104 ≤ 10) && decide (e110 ≤ 20) && decide (e124 ≤ 10) &&
    decide (e104 + e110 + e124 + groupIII ≤ 100)

/-- Annex II, Part D, category 01.1: unflavoured pasteurised and sterilised (including UHT)
    milk. -/
structure PlainMilk where
  uht : Bool := false
  sterilised : Bool := false
  goat : Bool := false
  deriving DecidableEq, Repr

/-- Annex II, Part E, category 01.1: maximum level in mg/l (phosphates as P2O5). -/
def plainMilkMax (m : PlainMilk) : SampleAdditive → Option Nat
  | .sodiumCitrates => if m.uht && m.goat then some 4000 else none
  | .phosphates => if m.uht || m.sterilised then some 1000 else none
  | _ => none

/-- Annex II, Part E, category 14.1.4: intense sweeteners only in energy-reduced or no added
    sugar drinks. -/
theorem sweeteners_only_reduced (d : FlavouredDrink) (h : d.energyReducedOrNoAddedSugar = false) :
    flavouredDrinkMax d .aspartame = none ∧ flavouredDrinkMax d .acesulfameK = none ∧
    flavouredDrinkMax d .sucralose = none := by
  simp [flavouredDrinkMax, h]

/-- Annex II, Part E, category 14.1.4: using benzoates lowers the sorbate maximum (never
    raises it). -/
theorem sorbates_lower_with_benzoates (d : FlavouredDrink) (n : Nat)
    (h : flavouredDrinkMax { d with benzoatesAlsoUsed := false } .sorbates = some n) :
    flavouredDrinkMax { d with benzoatesAlsoUsed := true } .sorbates = some 250 ∧ 250 ≤ n := by
  refine ⟨by simp [flavouredDrinkMax], ?_⟩
  cases hd : d.dairyBased <;> simp [flavouredDrinkMax, hd] at h <;> omega

/-- Annex II, Part E, footnote (61): each colour within its own maximum is not enough. -/
theorem colourMix_counterexample : colourMixOk {} 10 20 10 70 = false ∧ colourMixOk {} 10 20 10 60 = true := by
  decide

/-- Annex II, Part E, category 01.1: phosphates are not permitted in pasteurised milk. -/
theorem pasteurised_no_phosphates : plainMilkMax {} .phosphates = none := rfl

end EuLaw.Food.Additives
