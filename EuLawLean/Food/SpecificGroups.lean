import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Food.FoodInformation
import EuLawLean.Food.NutritionHealthClaims
import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Food for specific groups, Regulation (EU) No 609/2013

Regulation (EU) No 609/2013 of the European Parliament and of the Council of 12 June 2013 on
food intended for infants and young children, food for special medical purposes, and total diet
replacement for weight control and repealing Council Directive 92/52/EEC, Commission Directives
96/8/EC, 1999/21/EC, 2006/125/EC and 2006/141/EC, Directive 2009/39/EC of the European
Parliament and of the Council and Commission Regulations (EC) No 41/2009 and (EC) No 953/2009
(OJ L 181, 29.6.2013, p. 35), ELI <http://data.europa.eu/eli/reg/2013/609/oj>.

Version used: consolidated version 02013R0609-20250901, retrieved from CELLAR. CELLAR records
five amending acts, Commission Delegated Regulations (EU) 2017/1091, 2021/571, 2023/439,
2024/2791 and 2025/1735; all amend only the Annex (Union list) and all predate the version
used, so the text read is the text in force. Pending proposals were not checked against their
text; none is modelled.

Delegated act read in this run (Art. 11(1)): Commission Delegated Regulation (EU) 2016/127 on
infant formula and follow-on formula, consolidated version 02016R0127-20260629 (last amended
by Delegated Regulation (EU) 2026/743), Arts. 8, 9, 12, 13 and 14. Art. 14 as amended by
Delegated Regulation (EU) 2021/572: application from 22 February 2020, and from
22 February 2022 for formula manufactured from protein hydrolysates (the original text said
22 February 2021). The other delegated acts (food for special medical purposes, total diet
replacement) were not read; their dates of application are parameters.

Checked figures and rules:
* Art. 1(1), (2): four categories of food, (a) infant formula and follow-on formula, (b)
  processed cereal-based food and baby food, (c) food for special medical purposes, (d) total
  diet replacement for weight control; the Union list of substances.
* Art. 2(1): definitions borrowed from Regulation 178/2002 (food, placing on the market),
  Regulation 1169/2011 (prepacked food, labelling) and Regulation 1924/2006 (nutrition claim,
  health claim; reused here from `NutritionHealthClaims`).
* Art. 2(2)(a) to (h): infant (under 12 months), young child (between one and three years),
  and the six definitions; baby food excludes processed cereal-based food and milk-based
  drinks for young children (Art. 2(2)(f)(i), (ii)); the four kinds of processed cereal-based
  food (Art. 2(2)(e)(ii)).
* Art. 3: interpretation decisions by implementing act (examination procedure, Art. 17(2))
  on scope and category; they prevail over the case-by-case reading.
* Art. 4(1), (2): only food complying with the Regulation may be placed on the market; at
  retail only as prepacked food (`FoodInformation.Food.prepacked`). Art. 4(3): no national
  restriction of compliant food for reasons of composition, manufacture, presentation or
  labelling.
* Art. 5: the precautionary principle of Art. 7 of Regulation 178/2002
  (`GeneralFoodLaw.precautionaryMeasureLawful`).
* Art. 6(1): compliance with Union food law, modelled by the Art. 14 safety requirement of
  Regulation 178/2002 (`GeneralFoodLaw.mayBePlacedOnMarket`); Art. 6(2) precedence.
* Art. 9(1), (2), (5), (6): suitable composition, no endangering quantity of a substance;
  labelling, presentation and advertising give information for appropriate use, do not
  mislead and attribute no property of preventing, treating or curing a disease; information
  exclusively for health professionals is not barred.
* Art. 10(1): labelling, presentation and advertising of infant formula and follow-on formula
  do not discourage breast-feeding. Art. 10(2): no pictures of infants or idealising pictures
  or text in the labelling, presentation and advertising of infant formula and in the labelling
  (only) of follow-on formula; identification and preparation graphics allowed.
* Art. 11(1)(c), (d): delegated acts on claims and notification, to be adopted by
  20 July 2015; instance: Delegated Regulation 2016/127, Art. 8 ("Nutrition and health claims
  shall not be made on infant formula"), Art. 9 (statements "lactose only", "lactose free" up
  to 2,5 mg/100 kJ with the galactosaemia warning unless soya protein isolates, DHA statement
  only for infant formula placed on the market before 22 February 2025), Art. 12 (notification
  of infant formula always; of follow-on formula from protein hydrolysates or with substances
  outside Annex II unless a Member State exempts), Art. 14 (application dates).
* Art. 15(1), (2), (3), (7): the six categories of substances that need listing; elements of
  the list (food category column); substances of other categories need no listing.
* Annex: a sample of rows marked for all four categories, and the complete vitamin B12 group.
* Art. 16(1)(a), (b): adding and removing a substance.
* Art. 18(2): delegation for five years from 19 July 2013, report nine months before the end
  of the first period, tacit extension unless opposed three months before the end of each
  period; Art. 18(3): revocation effective the day after publication or a later date;
  Art. 18(5): objection period of two months, extended by two months.
* Art. 19(1), (2): urgency procedure, in force without delay, applies until an objection.
* Art. 20(1) to (4): repeal of Directive 2009/39/EC, Directive 92/52/EEC and Regulation
  41/2009 from 20 July 2016; Directive 96/8/EC not applicable from that date to meal
  replacements; the other acts repealed from the date of application of the delegated acts.
* Art. 21(1), (2): sale of stocks placed on the market or labelled before 20 July 2016, or
  before the date of application of a delegated act, until exhausted.
* Art. 22: entry into force on the twentieth day after publication (29 June 2013), that is
  19 July 2013; application from 20 July 2016, Arts. 11, 16, 18 and 19 from 19 July 2013,
  Art. 15 and the Annex from the date of application of the Art. 11(1) delegated acts.

Case law (operative parts read on CELLAR in this run):
* C-418/21 Orthomol (27 October 2022): under Art. 2(2)(g), "other medically-determined nutrient
  requirements" means increased or specific nutritional requirements caused by the disease that
  the food is intended to cover; a general benefit because the substances counteract the
  disorder or alleviate its symptoms is not enough. Here: `isSpecialMedical` ignores
  `generalBenefitOnly` (`specialMedical_generalBenefit_irrelevant`).
* C-760/21 Kwizda Pharma (2 March 2023), point 2 (third limb) and point 4: "modification of
  the normal diet alone" covers cases where modification is impossible or dangerous and cases
  where the patient can meet the requirements with ordinary food only with great difficulty;
  use under medical supervision is not a condition for qualification as food for special
  medical purposes (`specialMedical_supervision_irrelevant`). The second limb of point 2 is
  garbled in the English text and is not modelled.

Assumptions:
* Art. 2(2)(b): "aged between one and three years" is read as from the first birthday to the
  day before the third birthday (12 to 35 completed months).
* Art. 2(2)(c) to (h) are modelled as Boolean facts about the intended use; where a product
  meets several definitions, `classify` takes the first in the order of Art. 2(2), unless an
  Art. 3 decision settles it.
* The claims ban is not in Arts. 9 or 10 of the Regulation: it is Art. 8 of Delegated
  Regulation 2016/127, adopted under Art. 11(1)(c). It applies only from that act's date of
  application; earlier stock may be sold under Art. 21(1), second subparagraph.
* The statements of Art. 9 of Delegated Regulation 2016/127 ("lactose only", "lactose free",
  DHA) are kept apart from nutrition and health claims, as that act regulates them separately
  from Art. 8 (recitals 18 and 19).
* For categories other than infant formula, `del127ClaimAllowed` only says that Art. 8 does
  not bar the claim; the conditions of Regulation 1924/2006 are checked in
  `NutritionHealthClaims`.
* The date on which a product was placed on the market or labelled is one field; Art. 9(3) of
  Delegated Regulation 2016/127 ("placed on the market") is read against it.
* Art. 9(6): `professionalsOnly` means useful information or recommendations exclusively
  intended for persons qualified in medicine, nutrition or pharmacy or other healthcare
  professionals for maternal care and childcare.
* Art. 18(2): the periods run from anniversary to anniversary, computed with `Date.addMonths`;
  the later periods assume that no extension was opposed.
* Arts. 20(4), 21(1) and 22 speak of "the delegated acts referred to in Article 11(1)"; their
  date of application is read per category of food (a parameter), and for infant and
  follow-on formula it is that of Delegated Regulation 2016/127 (Art. 14 of that act).
* Before Delegated Regulation 2016/127 applies, formula must comply with Directive
  2006/141/EC (Art. 21(1), second subparagraph); that Directive was not read and its
  requirements, including any on claims, are one Boolean input (`compliesOldActs`).
-/

namespace EuLaw.Food.SpecificGroups

open EuLaw.Time

/-! ## Art. 2(2)(a), (b): infants and young children -/

/-- Art. 2(2)(a): an infant is a child under the age of 12 months (age in completed months). -/
def isInfant (ageMonths : Nat) : Bool := decide (ageMonths < 12)

/-- Art. 2(2)(b): a young child is a child aged between one and three years (12 to 35
    completed months, see the Assumptions). -/
def isYoungChild (ageMonths : Nat) : Bool := decide (12 ≤ ageMonths) && decide (ageMonths < 36)

/-- Art. 2(2)(a), (b): no child is both an infant and a young child. -/
theorem infant_not_youngChild (m : Nat) (h : isInfant m = true) : isYoungChild m = false := by
  simp only [isInfant, decide_eq_true_eq] at h
  simp only [isYoungChild, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  omega

/-! ## Arts. 1(1) and 2(2)(c) to (h): the kinds and categories of food -/

/-- Art. 2(2)(c) to (h): the six defined kinds of food. -/
inductive Kind where
  /-- Art. 2(2)(c). -/
  | infantFormula
  /-- Art. 2(2)(d). -/
  | followOnFormula
  /-- Art. 2(2)(e). -/
  | processedCerealBasedFood
  /-- Art. 2(2)(f). -/
  | babyFood
  /-- Art. 2(2)(g). -/
  | specialMedical
  /-- Art. 2(2)(h). -/
  | totalDietReplacement
  deriving DecidableEq, Repr

/-- Art. 2(2): all six kinds, in the order of the Article. -/
def allKinds : List Kind :=
  [.infantFormula, .followOnFormula, .processedCerealBasedFood, .babyFood, .specialMedical,
   .totalDietReplacement]

/-- Helper for Art. 2(2): the list of kinds is complete. -/
theorem allKinds_complete (k : Kind) : k ∈ allKinds := by cases k <;> decide

/-- Art. 1(1): the four categories of food, which are also the four columns of the Annex. -/
inductive Category where
  /-- Art. 1(1)(a): infant formula and follow-on formula. -/
  | formula
  /-- Art. 1(1)(b): processed cereal-based food and baby food. -/
  | weaningFood
  /-- Art. 1(1)(c): food for special medical purposes. -/
  | specialMedical
  /-- Art. 1(1)(d): total diet replacement for weight control. -/
  | dietReplacement
  deriving DecidableEq, Repr

/-- Art. 1(1): the category to which each kind belongs. -/
def Kind.category : Kind → Category
  | .infantFormula | .followOnFormula => .formula
  | .processedCerealBasedFood | .babyFood => .weaningFood
  | .specialMedical => .specialMedical
  | .totalDietReplacement => .dietReplacement

/-- Art. 1(1): every category contains at least one defined kind. -/
theorem category_covered (c : Category) : ∃ k : Kind, k.category = c := by
  cases c
  · exact ⟨.infantFormula, rfl⟩
  · exact ⟨.babyFood, rfl⟩
  · exact ⟨.specialMedical, rfl⟩
  · exact ⟨.totalDietReplacement, rfl⟩

/-- Art. 10: infant formula and follow-on formula, the kinds subject to the additional
    requirements. -/
def Kind.isFormula (k : Kind) : Bool := k.category == .formula

/-- Art. 2(2)(e)(ii): the four kinds of processed cereal-based food. -/
inductive CerealType where
  /-- Simple cereals reconstituted with milk or other nutritious liquids. -/
  | simpleCereal
  /-- Cereals with an added high protein food, reconstituted with water or a protein-free
      liquid. -/
  | highProteinCereal
  /-- Pastas used after cooking in boiling water or other liquids. -/
  | pasta
  /-- Rusks and biscuits used directly or after pulverisation. -/
  | rusksBiscuits
  deriving DecidableEq, Repr

/-- Art. 2(2)(c) to (h): the facts about a product's composition and intended use. -/
structure ProductFacts where
  /-- Art. 2(2)(c): intended for infants during the first months of life. -/
  firstMonths : Bool := false
  /-- Art. 2(2)(c): satisfies by itself their nutritional requirements until complementary
      feeding is introduced. -/
  soleNutrition : Bool := false
  /-- Art. 2(2)(d): intended for infants when complementary feeding is introduced. -/
  fromComplementaryFeeding : Bool := false
  /-- Art. 2(2)(d): the principal liquid element in a progressively diversified diet. -/
  principalLiquid : Bool := false
  /-- Art. 2(2)(e)(i), (f): intended for healthy infants being weaned and for healthy young
      children as a supplement to their diet or for their adaptation to ordinary food. -/
  weaning : Bool := false
  /-- Art. 2(2)(e)(ii): the kind of cereal-based food, if any. -/
  cerealType : Option CerealType := none
  /-- Art. 2(2)(f)(ii): a milk-based drink or similar product intended for young children. -/
  milkDrinkYoungChildren : Bool := false
  /-- Art. 2(2)(g): specially processed or formulated and intended for the dietary management
      of patients, including infants. -/
  forPatients : Bool := false
  /-- Art. 2(2)(g): patients with a limited, impaired or disturbed capacity to take, digest,
      absorb, metabolise or excrete ordinary food, certain nutrients or metabolites. -/
  limitedCapacity : Bool := false
  /-- Art. 2(2)(g): other medically-determined nutrient requirements, that is increased or
      specific nutritional requirements caused by the disease (C-418/21). -/
  specificRequirements : Bool := false
  /-- Art. 2(2)(g): dietary management cannot be achieved by modification of the normal diet
      alone (impossible, dangerous or only with great difficulty, C-760/21 point 2). -/
  normalDietInsufficient : Bool := false
  /-- C-418/21: the patient derives only a general benefit from the food. Not relevant. -/
  generalBenefitOnly : Bool := false
  /-- Art. 2(2)(g): to be used under medical supervision. Not a condition (C-760/21
      point 4). -/
  medicalSupervision : Bool := false
  /-- Art. 2(2)(h): specially formulated for energy restricted diets for weight reduction. -/
  weightReduction : Bool := false
  /-- Art. 2(2)(h): replaces the whole daily diet when used as instructed. -/
  replacesWholeDiet : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2)(c): infant formula. -/
def isInfantFormula (f : ProductFacts) : Bool := f.firstMonths && f.soleNutrition

/-- Art. 2(2)(d): follow-on formula. -/
def isFollowOnFormula (f : ProductFacts) : Bool := f.fromComplementaryFeeding && f.principalLiquid

/-- Art. 2(2)(e): processed cereal-based food. -/
def isProcessedCerealBasedFood (f : ProductFacts) : Bool := f.weaning && f.cerealType.isSome

/-- Art. 2(2)(f): baby food, excluding (i) processed cereal-based food and (ii) milk-based
    drinks and similar products for young children. -/
def isBabyFood (f : ProductFacts) : Bool :=
  f.weaning && f.cerealType.isNone && !f.milkDrinkYoungChildren

/-- Art. 2(2)(g) as read in C-418/21 and C-760/21: food for special medical purposes. -/
def isSpecialMedical (f : ProductFacts) : Bool :=
  f.forPatients && (f.limitedCapacity || f.specificRequirements) && f.normalDietInsufficient

/-- Art. 2(2)(h): total diet replacement for weight control. -/
def isTotalDietReplacement (f : ProductFacts) : Bool := f.weightReduction && f.replacesWholeDiet

/-- Art. 2(2)(c) to (h): whether the facts meet the definition of a kind. -/
def Kind.holds : Kind → ProductFacts → Bool
  | .infantFormula => isInfantFormula
  | .followOnFormula => isFollowOnFormula
  | .processedCerealBasedFood => isProcessedCerealBasedFood
  | .babyFood => isBabyFood
  | .specialMedical => isSpecialMedical
  | .totalDietReplacement => isTotalDietReplacement

/-- Art. 2(2): the first defined kind met by the facts, if any (see the Assumptions). -/
def classify (f : ProductFacts) : Option Kind := allKinds.find? (fun k => k.holds f)

/-- Art. 3: an interpretation decision of the Commission, if one has been adopted: `some none`
    decides that the food is outside the scope, `some (some k)` that it belongs to kind `k`. -/
abbrev Decision := Option (Option Kind)

/-- Art. 3(a), (b): the kind of a food, an implementing decision prevailing over the reading of
    the definitions. -/
def classifyWith (d : Decision) (f : ProductFacts) : Option Kind :=
  match d with
  | some k => k
  | none => classify f

/-- Art. 3: an interpretation decision settles the classification. -/
theorem decision_prevails (k : Option Kind) (f : ProductFacts) :
    classifyWith (some k) f = k := rfl

/-- Art. 2(2)(f)(i): baby food is never processed cereal-based food. -/
theorem babyFood_not_cereal (f : ProductFacts) (h : isBabyFood f = true) :
    isProcessedCerealBasedFood f = false := by
  unfold isBabyFood at h
  unfold isProcessedCerealBasedFood
  cases hc : f.cerealType <;> simp_all

/-- Art. 2(2)(f)(ii): a milk-based drink for young children is not baby food. -/
theorem milkDrink_not_babyFood (f : ProductFacts) (h : f.milkDrinkYoungChildren = true) :
    isBabyFood f = false := by
  simp [isBabyFood, h]

/-- Art. 2(2)(g) and C-418/21: a merely general benefit neither makes nor unmakes food for
    special medical purposes. -/
theorem specialMedical_generalBenefit_irrelevant (f : ProductFacts) (b : Bool) :
    isSpecialMedical { f with generalBenefitOnly := b } = isSpecialMedical f := rfl

/-- Art. 2(2)(g) and C-760/21, point 4: medical supervision is not a condition for the
    qualification. -/
theorem specialMedical_supervision_irrelevant (f : ProductFacts) (b : Bool) :
    isSpecialMedical { f with medicalSupervision := b } = isSpecialMedical f := rfl

/-- Art. 2(2)(g) and C-418/21: without limited capacity or specific requirements caused by the
    disease, the food is not food for special medical purposes. -/
theorem specialMedical_needs_requirement (f : ProductFacts) (h1 : f.limitedCapacity = false)
    (h2 : f.specificRequirements = false) : isSpecialMedical f = false := by
  simp [isSpecialMedical, h1, h2]

/-- Art. 1(1): food within the scope of the Regulation. -/
def inScope (d : Decision) (f : ProductFacts) : Bool := (classifyWith d f).isSome

/-! ## Art. 4(3), Art. 5: Member States and the precautionary principle -/

/-- Art. 4(3): the grounds of a national restriction. -/
inductive RestrictionGround where
  | composition | manufacture | presentation | labelling | other
  deriving DecidableEq, Repr

/-- Art. 4(3): a Member State may not restrict or forbid compliant food for reasons related to
    its composition, manufacture, presentation or labelling. -/
def nationalRestrictionAllowed (compliant : Bool) (g : RestrictionGround) : Bool :=
  !compliant || g == .other

/-- Art. 4(3): compliant food cannot be restricted for its labelling. -/
theorem no_restriction_compliant_labelling :
    nationalRestrictionAllowed true .labelling = false := rfl

/-- Art. 5: measures protecting the persons for whom the food is intended follow the
    precautionary principle of Art. 7 of Regulation 178/2002. -/
def art5MeasureLawful (s : GeneralFoodLaw.ScientificSituation)
    (m : GeneralFoodLaw.MeasureDesign) : Bool :=
  GeneralFoodLaw.precautionaryMeasureLawful s m

/-! ## Arts. 9 and 10 and Art. 11(1)(c): labelling, presentation, advertising and claims -/

/-- Art. 2(1)(c): nutrition and health claims within the meaning of Regulation 1924/2006. -/
inductive Claim where
  /-- Art. 2(2)(4) of Regulation 1924/2006. -/
  | nutrition (n : NutritionHealthClaims.NutritionClaim)
  /-- Art. 2(2)(5) of Regulation 1924/2006. -/
  | health (h : NutritionHealthClaims.HealthClaimKind)
  deriving DecidableEq, Repr

/-- Art. 9 of Delegated Regulation 2016/127 (adopted under Art. 11(1)(c)): the regulated
    statements on lactose and DHA. -/
inductive Statement where
  /-- "lactose only". -/
  | lactoseOnly
  /-- "lactose free". -/
  | lactoseFree
  /-- "contains DHA (as required by the legislation for all infant formula)". -/
  | containsDHA
  deriving DecidableEq, Repr

/-- Arts. 9(5) and 10: the means of communication. -/
inductive Medium where
  | labelling | presentation | advertising
  deriving DecidableEq, Repr

/-- Arts. 9(5), (6) and 10: one label, presentation or advertisement. -/
structure Communication where
  medium : Medium
  /-- Art. 9(6): useful information exclusively intended for health professionals. -/
  professionalsOnly : Bool := false
  /-- Art. 9(5): provides information for the appropriate use of the food. -/
  useInformation : Bool := true
  /-- Art. 9(5): misleading. -/
  misleading : Bool := false
  /-- Art. 9(5): attributes or implies a property of preventing, treating or curing a human
      disease. -/
  diseaseProperty : Bool := false
  /-- Art. 10(1): designed so as to discourage breast-feeding. -/
  discouragesBreastfeeding : Bool := false
  /-- Art. 10(2), first subparagraph: pictures of infants, or other pictures or text which may
      idealise the use of the formula. -/
  idealising : Bool := false
  /-- Art. 10(2), second subparagraph: graphics for identification or for the method of
      preparation (always allowed). -/
  identificationGraphics : Bool := false
  /-- Art. 2(1)(c): nutrition and health claims made. -/
  claims : List Claim := []
  /-- Art. 9 of Delegated Regulation 2016/127: statements made. -/
  statements : List Statement := []
  deriving DecidableEq, Repr

/-- Art. 9(5), (6): information for appropriate use, not misleading, no disease properties,
    unless the information is exclusively for health professionals. -/
def art9_5Ok (c : Communication) : Bool :=
  c.professionalsOnly || (c.useInformation && !c.misleading && !c.diseaseProperty)

/-- Art. 10(1), (2): breast-feeding and idealisation. For follow-on formula the picture ban
    covers only the labelling. -/
def art10Ok (k : Kind) (c : Communication) : Bool :=
  match k with
  | .infantFormula => !c.discouragesBreastfeeding && !c.idealising
  | .followOnFormula =>
    !c.discouragesBreastfeeding && (c.medium != .labelling || !c.idealising)
  | _ => true

/-- Art. 10(2): idealising pictures are allowed in advertising of follow-on formula under the
    Regulation itself (the delegated act may add rules; not modelled). -/
theorem art10_followOn_advertising :
    art10Ok .followOnFormula { medium := .advertising, idealising := true } = true := rfl

/-- Art. 10(2): but not in the advertising of infant formula. -/
theorem art10_infant_advertising :
    art10Ok .infantFormula { medium := .advertising, idealising := true } = false := rfl

/-- Art. 10(2), second subparagraph: identification graphics never breach Art. 10. -/
theorem art10_graphics_allowed (k : Kind) (m : Medium) :
    art10Ok k { medium := m, identificationGraphics := true } = true := by
  cases k <;> cases m <;> rfl

/-! ### Delegated Regulation 2016/127 (Art. 11(1)) -/

/-- Art. 11(1), last subparagraph: the delegated acts were to be adopted by 20 July 2015. -/
def delegatedActsDeadline : Date := ⟨2015, 7, 20⟩

/-- Art. 11(1): Delegated Regulation 2016/127 covers infant formula and follow-on formula. -/
def del127Covers (k : Kind) : Bool := k.isFormula

/-- Art. 14 of Delegated Regulation 2016/127, as amended by Delegated Regulation 2021/572: it
    applies from 22 February 2020, and from 22 February 2022 for formula manufactured from
    protein hydrolysates. -/
def del127Application (hydrolysate : Bool) : Date :=
  if hydrolysate then ⟨2022, 2, 22⟩ else ⟨2020, 2, 22⟩

/-- Art. 11(1)(c) and Art. 8 of Delegated Regulation 2016/127: "Nutrition and health claims
    shall not be made on infant formula". For other kinds Art. 8 bars nothing (Regulation
    1924/2006 applies, see the Assumptions). -/
def del127ClaimAllowed (k : Kind) (_c : Claim) : Bool := k != .infantFormula

/-- Art. 9 of Delegated Regulation 2016/127: the facts the statements depend on. -/
structure FormulaFacts where
  /-- Art. 9(1): lactose is the only carbohydrate present. -/
  lactoseOnlyCarbohydrate : Bool := false
  /-- Art. 9(2): lactose content, in hundredths of a mg per 100 kJ. -/
  lactose : Nat := 0
  /-- Art. 9(2): manufactured from soya protein isolates. -/
  soyaIsolate : Bool := false
  /-- Art. 9(2): "not suitable for infants with galactosaemia" shown with the same font size
      and prominence, in close proximity. -/
  galactosaemiaWarning : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(2) of Delegated Regulation 2016/127: 2,5 mg/100 kJ, in hundredths of a mg. -/
def lactoseFreeMax : Nat := 250

/-- Art. 9(3) of Delegated Regulation 2016/127: the DHA statement only for infant formula
    placed on the market before 22 February 2025. -/
def dhaStatementEnd : Date := ⟨2025, 2, 22⟩

/-- Art. 9(1) to (3) of Delegated Regulation 2016/127: whether a statement may be used. -/
def statementOk (k : Kind) (f : FormulaFacts) (placed : Date) : Statement → Bool
  | .lactoseOnly => k.isFormula && f.lactoseOnlyCarbohydrate
  | .lactoseFree =>
    k.isFormula && decide (f.lactose ≤ lactoseFreeMax) && (f.soyaIsolate || f.galactosaemiaWarning)
  | .containsDHA => k == .infantFormula && decide (placed < dhaStatementEnd)

/-- Art. 12 of Delegated Regulation 2016/127 (Art. 11(1)(d)): notification of the label to the
    competent authority of each Member State where the product is marketed: always for infant
    formula; for follow-on formula from protein hydrolysates or containing substances other
    than those of its Annex II, unless the Member State exempts the operator. -/
def del127NotificationRequired (k : Kind) (hydrolysate otherSubstances msExempts : Bool) : Bool :=
  match k with
  | .infantFormula => true
  | .followOnFormula => (hydrolysate || otherSubstances) && !msExempts
  | _ => false

/-- Art. 12(1) of Delegated Regulation 2016/127: no exemption for infant formula. -/
theorem infantFormula_always_notified (h o e : Bool) :
    del127NotificationRequired .infantFormula h o e = true := rfl

/-! ### The product -/

/-- A food referred to in Art. 1(1) as placed on the market. -/
structure Product where
  kind : Kind
  /-- Art. 6(1): the Art. 14 safety assessment of Regulation 178/2002. -/
  safety : GeneralFoodLaw.SafetyAssessment := ⟨false, false⟩
  /-- Art. 4(2): the food information facts, including `prepacked`. -/
  label : FoodInformation.Food
  /-- Art. 4(2): offered on the retail market. -/
  retail : Bool := true
  /-- Art. 9(1): composition appropriate for and suitable to the intended persons. -/
  suitableComposition : Bool := true
  /-- Art. 9(2): a substance in a quantity endangering their health. -/
  endangeringQuantity : Bool := false
  /-- Arts. 9(5) and 10: labelling, presentation and advertising. -/
  communications : List Communication := []
  /-- Art. 14 of Delegated Regulation 2016/127: manufactured from protein hydrolysates. -/
  hydrolysate : Bool := false
  /-- Art. 9 of Delegated Regulation 2016/127: facts for the statements. -/
  formula : FormulaFacts := {}
  /-- Art. 21(1): the date the product was placed on the market or labelled. -/
  placedOrLabelled : Date
  /-- Art. 21(1), second subparagraph: complies with Directive 2006/141/EC (input, not read),
      relevant while the delegated act does not yet apply. -/
  compliesOldActs : Bool := true
  deriving Repr

/-- Art. 21(1), second subparagraph, with Art. 14 of Delegated Regulation 2016/127: the
    delegated act governs the product if it covers the kind and the product was placed on the
    market or labelled on or after its date of application. -/
def delegated127Applies (p : Product) : Bool :=
  del127Covers p.kind && decide (del127Application p.hydrolysate ≤ p.placedOrLabelled)

/-- Arts. 8 and 9 of Delegated Regulation 2016/127: claims and statements. -/
def compliesDel127 (p : Product) : Bool :=
  p.communications.all fun c =>
    c.claims.all (del127ClaimAllowed p.kind) &&
      c.statements.all (statementOk p.kind p.formula p.placedOrLabelled)

/-- Art. 11(1): compliance with the delegated act where it applies. -/
def delegatedOk (p : Product) : Bool := !delegated127Applies p || compliesDel127 p

/-- Art. 21(1), second subparagraph: formula placed on the market or labelled before the date
    of application of the delegated act must comply with the old specific act. -/
def oldActsOk (p : Product) : Bool :=
  !del127Covers p.kind || delegated127Applies p || p.compliesOldActs

/-- Arts. 6(1), 9 and 10: the general requirements. -/
def generalOk (p : Product) : Bool :=
  GeneralFoodLaw.mayBePlacedOnMarket p.safety && p.suitableComposition &&
    !p.endangeringQuantity && p.communications.all art9_5Ok &&
    p.communications.all (art10Ok p.kind)

/-- Art. 4(1), (2): food referred to in Art. 1(1) may be placed on the market only if it
    complies with the Regulation and, at retail, only prepacked. -/
def mayBePlaced (p : Product) : Bool :=
  delegatedOk p && (generalOk p && (!p.retail || p.label.prepacked) && oldActsOk p)

/-- Art. 4(2): food sold loose at retail may not be placed on the market. -/
theorem retail_needs_prepacked (p : Product) (h1 : p.retail = true)
    (h2 : p.label.prepacked = false) : mayBePlaced p = false := by
  simp [mayBePlaced, h1, h2]

/-- Art. 6(1) with Art. 14 of Regulation 178/2002: unsafe food may never be placed. -/
theorem unsafe_not_placed (p : Product) (h : p.safety.unsafe = true) :
    mayBePlaced p = false := by
  simp [mayBePlaced, generalOk, GeneralFoodLaw.mayBePlacedOnMarket, h]

/-- Art. 9(5): a disease-curing claim to the public bars the product. -/
theorem diseaseClaim_not_placed (p : Product) (c : Communication) (hc : c ∈ p.communications)
    (h1 : c.professionalsOnly = false) (h2 : c.diseaseProperty = true) :
    mayBePlaced p = false := by
  have hc' : art9_5Ok c = false := by simp [art9_5Ok, h1, h2]
  have : p.communications.all art9_5Ok = false := by
    rw [List.all_eq_false]
    exact ⟨c, hc, by simp [hc']⟩
  simp [mayBePlaced, generalOk, this]

/-- Art. 11(1)(c) and Art. 8 of Delegated Regulation 2016/127: infant formula placed on the
    market or labelled from the date of application of that act never carries a nutrition or
    health claim. -/
theorem infantFormula_no_claims (p : Product) (hk : p.kind = .infantFormula)
    (hd : del127Application p.hydrolysate ≤ p.placedOrLabelled) (hp : mayBePlaced p = true) :
    ∀ c ∈ p.communications, c.claims = [] := by
  intro c hc
  have ha : delegated127Applies p = true := by
    simp only [delegated127Applies, hk, del127Covers, Kind.isFormula, Kind.category]
    exact decide_eq_true hd
  simp only [mayBePlaced, Bool.and_eq_true] at hp
  have h1 : compliesDel127 p = true := by
    have := hp.1
    simp only [delegatedOk, ha, Bool.not_true, Bool.false_or] at this
    exact this
  simp only [compliesDel127, List.all_eq_true] at h1
  have h2 := h1 c hc
  simp only [Bool.and_eq_true, List.all_eq_true] at h2
  cases hcl : c.claims with
  | nil => rfl
  | cons a t =>
    have := h2.1 a (by simp [hcl])
    simp [del127ClaimAllowed, hk] at this

/-- Helper for Art. 8 of Delegated Regulation 2016/127: both dates of application are on or
    before 22 February 2022. -/
theorem del127Application_le (b : Bool) : del127Application b ≤ ⟨2022, 2, 22⟩ := by
  cases b <;> decide

/-- Art. 11(1)(c) and Art. 8 of Delegated Regulation 2016/127: infant formula placed on the
    market or labelled from 22 February 2022 never carries a nutrition or health claim. -/
theorem infantFormula_no_claims_from_2022 (p : Product) (hk : p.kind = .infantFormula)
    (hd : (⟨2022, 2, 22⟩ : Date) ≤ p.placedOrLabelled) (hp : mayBePlaced p = true) :
    ∀ c ∈ p.communications, c.claims = [] := by
  have h := del127Application_le p.hydrolysate
  exact infantFormula_no_claims p hk (Nat.le_trans h hd) hp

/-! ## Art. 15 and the Annex: the Union list -/

/-- Art. 15(1)(a) to (f): the categories of substances that need listing. -/
inductive SubstanceCategory where
  | vitamin | mineral | aminoAcid | carnitineTaurine | nucleotide | cholineInositol
  deriving DecidableEq, Repr

/-- Art. 15(1), (7): a substance belongs to a listed category or to another category. -/
inductive SubstanceClass where
  | listed (c : SubstanceCategory)
  | other
  deriving DecidableEq, Repr

/-- Art. 15(3): an entry of the Union list: name and form (b), category of substance, and the
    categories of food (a) to which it may be added (the columns of the Annex). Conditions of
    use (c) and purity criteria (d) are folded into `conditionsMet` of `mayAdd`. -/
structure UnionEntry where
  name : String
  category : SubstanceCategory
  columns : List Category
  deriving DecidableEq, Repr

/-- The Annex: all four columns. -/
def allColumns : List Category := [.formula, .weaningFood, .specialMedical, .dietReplacement]

/-- Helper for the Annex: an entry marked for all four categories of food. -/
def allFour (n : String) (c : SubstanceCategory) : UnionEntry := ⟨n, c, allColumns⟩

/-- The Annex (version 02013R0609-20250901): a sample of the rows marked for all four
    categories of food. Rows marked for fewer categories are not transcribed. -/
def unionListSample : List UnionEntry :=
  [allFour "retinol" .vitamin, allFour "cholecalciferol" .vitamin,
   allFour "D-alpha tocopherol" .vitamin, allFour "phylloquinone (phytomenadione)" .vitamin,
   allFour "sodium-L-ascorbate" .vitamin, allFour "thiamin hydrochloride" .vitamin,
   allFour "riboflavin" .vitamin, allFour "nicotinamide" .vitamin,
   allFour "pyridoxine hydrochloride" .vitamin,
   allFour "folic acid (pteroylmonoglutamic acid)" .vitamin,
   allFour "cyanocobalamin" .vitamin, allFour "hydroxocobalamin" .vitamin,
   allFour "D-biotin" .vitamin, allFour "D-pantothenate, calcium" .vitamin,
   allFour "potassium chloride" .mineral, allFour "calcium carbonate" .mineral,
   allFour "magnesium oxide" .mineral, allFour "ferrous sulphate" .mineral,
   allFour "zinc sulphate" .mineral, allFour "cupric sulphate" .mineral,
   allFour "manganese sulphate" .mineral, allFour "potassium iodide" .mineral,
   allFour "L-methionine" .aminoAcid, allFour "L-tryptophan" .aminoAcid,
   allFour "L-carnitine" .carnitineTaurine, allFour "choline chloride" .cholineInositol,
   allFour "inositol" .cholineInositol]

/-- The Annex, Vitamin B12: the complete list of forms (cyanocobalamin and
    hydroxocobalamin). -/
def vitaminB12Forms : List String := ["cyanocobalamin", "hydroxocobalamin"]

/-- Art. 15(1), (2), (7): a substance may be added to a category of food: a substance of a
    listed category only if it is in the Union list for that category of food; in all cases
    only if the general requirements of Arts. 6 and 9, the Art. 11 specific requirements and
    the elements of the list (conditions of use, purity) are met (`conditionsMet`). -/
def mayAdd (l : List UnionEntry) (name : String) (cls : SubstanceClass) (cat : Category)
    (conditionsMet : Bool) : Bool :=
  conditionsMet &&
    match cls with
    | .listed sc => l.any fun e => e.name == name && e.category == sc && e.columns.contains cat
    | .other => true

/-- Art. 15(1): a substance of a listed category absent from the list may not be added. -/
theorem unlisted_not_added (l : List UnionEntry) (n : String) (sc : SubstanceCategory)
    (cat : Category) (b : Bool) (h : ∀ e ∈ l, e.name ≠ n) :
    mayAdd l n (.listed sc) cat b = false := by
  cases b with
  | false => rfl
  | true =>
    simp only [mayAdd, Bool.true_and, List.any_eq_false, Bool.and_eq_true, beq_iff_eq, not_and]
    intro e he hn
    exact absurd hn.1 (h e he)

/-- Art. 15(7): a substance of another category needs no listing (counterexample to "only
    listed substances may be added"). -/
theorem other_needs_no_listing (n : String) (cat : Category) :
    mayAdd [] n .other cat true = true := rfl

/-- The Annex: methylcobalamin is not a listed form of vitamin B12, so it may not be added. -/
theorem methylcobalamin_not_listed :
    mayAdd (vitaminB12Forms.map (allFour · .vitamin)) "methylcobalamin" (.listed .vitamin)
      .formula true = false := by decide

/-- Art. 16(1)(a): adding a substance to the Union list. -/
def addSubstance (l : List UnionEntry) (e : UnionEntry) : List UnionEntry := e :: l

/-- Art. 16(1)(b): removing a substance from the Union list. -/
def removeSubstance (l : List UnionEntry) (n : String) : List UnionEntry :=
  l.filter fun e => e.name != n

/-- Art. 16(1)(b) with Art. 15(1): once removed, a listed-category substance may no longer be
    added. -/
theorem removed_not_added (l : List UnionEntry) (n : String) (sc : SubstanceCategory)
    (cat : Category) (b : Bool) : mayAdd (removeSubstance l n) n (.listed sc) cat b = false := by
  apply unlisted_not_added
  intro e he
  simp only [removeSubstance, List.mem_filter, bne_iff_ne, ne_eq] at he
  exact he.2

/-- Art. 16(1)(a): once added for a category of food, a substance may be added to it. -/
theorem added_may_be_added (l : List UnionEntry) (n : String) (sc : SubstanceCategory)
    (cat : Category) : mayAdd (addSubstance l ⟨n, sc, [cat]⟩) n (.listed sc) cat true = true := by
  simp [mayAdd, addSubstance]

/-! ## Arts. 18 and 19: delegated acts -/

/-- Art. 18(2): the delegation runs from 19 July 2013. -/
def delegationStart : Date := ⟨2013, 7, 19⟩

/-- Art. 18(2): end of the k-th five-year period (k = 0 for the first), with tacit
    extension. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 18(2): the report on the delegation, nine months before the end of the first
    period. -/
def delegationReportDeadline : Date := delegationStart.addMonths 51

/-- Art. 18(2): Parliament or Council may oppose the extension until three months before the
    end of each period. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 18(2): the first period ended on 19 July 2018, the report was due by 19 October 2017
    and opposition by 19 April 2018. -/
theorem art18_first_period :
    delegationPeriodEnd 0 = ⟨2018, 7, 19⟩ ∧ delegationReportDeadline = ⟨2017, 10, 19⟩ ∧
      oppositionDeadline 0 = ⟨2018, 4, 19⟩ := by decide

/-- Art. 18(2): the period current in December 2026 (the third) ends on 19 July 2028, if no
    extension was opposed. -/
theorem art18_third_period : delegationPeriodEnd 2 = ⟨2028, 7, 19⟩ := by decide

/-- Art. 18(3): a revocation takes effect the day following its publication or at a later date
    specified in it. -/
def revocationEffective (published : Date) (later : Option Date) : Date :=
  match later with
  | some d => d
  | none => published.addDays 1

/-- Art. 18(5): end of the objection period: two months from notification, extended by two
    months at the initiative of Parliament or Council. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  if extended then (notified.addMonths 2).addMonths 2 else notified.addMonths 2

/-- Art. 18(5): the extension never shortens the objection period. -/
theorem objectionEnd_extended_later {d : Date} (hd : d.Valid) :
    objectionEnd d false ≤ objectionEnd d true := by
  simp only [objectionEnd]
  exact Date.toDays_le_addMonths (Date.addMonths_valid hd 2) 2

/-- Art. 18(5): a delegated act enters into force only without objection, either after the
    period expires or when both institutions have said they will not object. -/
def delegatedActEntersIntoForce (notified today : Date) (extended objected bothNoObjection : Bool) :
    Bool :=
  !objected && (bothNoObjection || decide (objectionEnd notified extended < today))

/-- Art. 18(5): an objection blocks entry into force. -/
theorem objection_blocks (n t : Date) (e b : Bool) :
    delegatedActEntersIntoForce n t e true b = false := rfl

/-- Art. 19(1), (2): an act under the urgency procedure applies without delay and as long as
    no objection is expressed; after an objection the Commission repeals it. -/
def urgentActApplies (objected : Bool) : Bool := !objected

/-! ## Arts. 20 to 22: repeal, transition, entry into force and application -/

/-- Art. 22: publication in OJ L 181 of 29 June 2013. -/
def publication : Date := ⟨2013, 6, 29⟩

/-- Art. 22, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 22: the Regulation entered into force on 19 July 2013, the start date of the
    delegation in Art. 18(2). -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2013, 7, 19⟩ ∧ entryIntoForce = delegationStart := by
  decide

/-- Art. 22, second paragraph: general date of application, 20 July 2016 (also the date in
    Arts. 20(1) to (3) and 21). -/
def generalApplication : Date := ⟨2016, 7, 20⟩

/-- Art. 22, second paragraph: the date from which an Article applies; `delegatedApp` is the
    date of application of the Art. 11(1) delegated act for the category concerned. -/
def articleAppliesFrom (art : Nat) (delegatedApp : Date) : Date :=
  if art = 11 ∨ art = 16 ∨ art = 18 ∨ art = 19 then entryIntoForce
  else if art = 15 then delegatedApp
  else generalApplication

/-- Art. 22: for infant formula, Art. 15 and the Annex apply from 22 February 2020 (Art. 14 of
    Delegated Regulation 2016/127). -/
theorem art15_infantFormula : articleAppliesFrom 15 (del127Application false) = ⟨2020, 2, 22⟩ :=
  rfl

/-- Art. 20: the acts repealed or displaced. -/
inductive OldAct where
  | dir2009_39 | dir92_52 | reg41_2009 | reg953_2009 | dir96_8 | dir1999_21 | dir2006_125
  | dir2006_141
  deriving DecidableEq, Repr

/-- Art. 20(1), (2), (4): the date of repeal; `delegatedApp` gives, for the acts of
    Art. 20(4), the date of application of the delegated act concerned. -/
def repealDate (delegatedApp : OldAct → Date) : OldAct → Date
  | .dir2009_39 | .dir92_52 | .reg41_2009 => generalApplication
  | a => delegatedApp a

/-- Art. 20(4) with Art. 13 of Delegated Regulation 2016/127: Directive 2006/141/EC repealed
    from 22 February 2020, continuing to apply to protein hydrolysate formula until
    21 February 2022. -/
def dir2006_141AppliesUntil (hydrolysate : Bool) : Date :=
  if hydrolysate then ⟨2022, 2, 21⟩ else ⟨2020, 2, 21⟩

/-- Art. 20(3): Directive 96/8/EC no longer applies from 20 July 2016 to foods presented as a
    replacement for one or more meals (not the whole diet). -/
def dir96_8Applies (mealReplacement : Bool) (d delegatedApp : Date) : Bool :=
  if mealReplacement then decide (d < generalApplication) else decide (d < delegatedApp)

/-- Art. 21: facts about stock of food. -/
structure Stock where
  /-- Art. 21(1): food referred to in Art. 1(1); Art. 21(2): other food. -/
  inArt1_1 : Bool
  /-- Complies with this Regulation. -/
  compliesNew : Bool
  /-- Complies with Directive 2009/39/EC and, as applicable, the old specific acts (for
      Art. 21(2), with Regulation 953/2009 and, as applicable, 96/8/EC and 41/2009). -/
  compliesOld : Bool
  /-- Complies with the Art. 11(1) delegated act. -/
  compliesDelegated : Bool
  /-- Placed on the market or labelled on this date. -/
  placedOrLabelled : Date
  /-- Stocks are not yet exhausted. -/
  stockLeft : Bool := true
  deriving DecidableEq, Repr

/-- Art. 21(1), (2): stock may continue to be marketed after the cut-off date until exhausted;
    `delegatedApp` is the date of application of the Art. 11(1) delegated act. -/
def transitionalMarketing (delegatedApp : Date) (s : Stock) : Bool :=
  s.stockLeft &&
    ((s.inArt1_1 && !s.compliesNew && s.compliesOld &&
        decide (s.placedOrLabelled < generalApplication)) ||
      (s.inArt1_1 && decide (generalApplication < delegatedApp) && s.compliesNew &&
        s.compliesOld && !s.compliesDelegated && decide (s.placedOrLabelled < delegatedApp)) ||
      (!s.inArt1_1 && s.compliesOld && decide (s.placedOrLabelled < generalApplication)))

/-- Art. 21: no transitional sale once stocks are exhausted. -/
theorem transitional_needs_stock (d : Date) (s : Stock) (h : s.stockLeft = false) :
    transitionalMarketing d s = false := by
  simp [transitionalMarketing, h]

/-- Art. 21(1), second subparagraph: the stock route ends with food placed or labelled from
    the date of application of the delegated act. -/
theorem transitional_cutoff (d : Date) (s : Stock) (h1 : s.inArt1_1 = true)
    (h2 : d ≤ s.placedOrLabelled) (h3 : generalApplication ≤ s.placedOrLabelled) :
    transitionalMarketing d s = false := by
  have a : decide (s.placedOrLabelled < d) = false := by
    simp only [decide_eq_false_iff_not]
    exact Nat.not_lt.mpr h2
  have b : decide (s.placedOrLabelled < generalApplication) = false := by
    simp only [decide_eq_false_iff_not]
    exact Nat.not_lt.mpr h3
  simp [transitionalMarketing, h1, a, b]

end EuLaw.Food.SpecificGroups
