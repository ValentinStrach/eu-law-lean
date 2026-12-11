import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Food.Additives
import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Flavourings Regulation (EC) No 1334/2008

Regulation (EC) No 1334/2008 of the European Parliament and of the Council of 16 December 2008
on flavourings and certain food ingredients with flavouring properties for use in and on foods
and amending Council Regulation (EEC) No 1601/91, Regulations (EC) No 2232/96 and (EC) No
110/2008 and Directive 2000/13/EC (OJ L 354, 31.12.2008, p. 34), ELI
<http://data.europa.eu/eli/reg/2008/1334/oj>.

Version used: consolidated version 02008R1334-20260216 (16 February 2026), retrieved from
CELLAR. It lists 39 amending acts, the last being Commission Regulations (EU) 2026/172 and
2026/175 (with the corrigendum of 12 February 2026), so every amending act recorded by CELLAR
is consolidated. Deletions: Art. 26 (amendment to Regulation 1601/91) by Regulation 251/2014,
Art. 27 (amendment to Regulation 2232/96) by Implementing Regulation 872/2012, Art. 29
(amendments to Directive 2000/13) by Regulation 1169/2011. Implementing Regulation 872/2012
also established the Union list in Annex I; the other Commission Regulations amend only
Annex I. Pending proposals were not checked against their text;
none is modelled.

Checked figures and rules:
* Art. 2(1), (2): the four kinds of item covered and the three exclusions; spices, herbs, tea
  and infusion mixtures are excluded only as long as they are not used as food ingredients.
* Art. 3(2)(a) to (k): flavouring, flavouring substance, natural flavouring substance (physical,
  enzymatic or microbiological process, material of vegetable, animal or microbiological origin,
  raw or processed only by Annex II processes, identified in nature), flavouring preparation
  (points (d)(i) from food and (d)(ii) from other material), thermal process flavouring (a
  nitrogen (amino) ingredient and a reducing sugar, heat treated; (e)(i) food, (e)(ii) other),
  smoke flavouring (by reference to Regulation 2065/2003), flavour precursor ((g)(i), (g)(ii)),
  other flavouring (residual), food ingredient with flavouring properties, source material, and
  the appropriate physical process (no singlet oxygen, ozone, inorganic or metal catalysts,
  organometallic reagents or UV radiation). Art. 3(3): source materials with significant
  evidence of use count as food. Art. 3(4): flavourings may contain permitted food additives.
* Annex II: the 24 traditional food preparation processes; heating up to 240 °C at atmospheric
  pressure and pressure cooking up to 120 °C.
* Art. 4: no safety risk and no misleading use. Art. 5: no placing on the market otherwise.
* Art. 6(1) and Annex III, Part A: the 15 substances not to be added as such. Art. 6(2) and
  Annex III, Part B: the complete table of maximum levels (beta-asarone, estragole, hydrocyanic
  acid, menthofuran, methyleugenol, pulegone, quassin, safrole, teucrin A, thujone, coumarin),
  with footnote (*1) (no added flavourings and only fresh, dried or frozen herbs and spices) and
  the rule on reconstituted foods (minimum dilution factor).
* Art. 7 and Annex IV: tetraploid Acorus calamus banned; quassia only for beverages and bakery
  wares; white agaric mushroom, St John's wort and wall germander only for alcoholic beverages.
* Art. 8(1), (2): flavourings needing no evaluation (preparations from food, thermal process
  flavourings from food meeting Annex V, precursors from food, food ingredients with flavouring
  properties); doubts of the Commission, a Member State or the Authority trigger a risk
  assessment (Arts. 4 to 6 of Regulation 1331/2008 mutatis mutandis).
* Art. 9 and Art. 10: the six classes needing evaluation and approval and the Union list rule.
* Art. 11(1) to (3): inclusion under the common procedure of Regulation 1331/2008 only if
  Art. 4 is met; the entry gives identification and conditions of use.
* Art. 12(1), (2): flavourings within Regulation 1829/2003 need that authorisation; a new
  authorised GM source needs no new authorisation if the specifications are met.
* Art. 13: interpretation decisions on scope, category and food category prevail.
* Arts. 14 and 15: labelling of flavourings not intended for the final consumer, the ten
  particulars of Art. 15(1)(a) to (j), the derogation of Art. 15(2) (points (e) and (g) on the
  documents if "not for retail sale" is marked) and Art. 15(3) (tankers).
* Art. 16(1) to (6): the term "natural"; "natural flavouring substance(s)"; "natural [source]
  flavouring" only if at least 95 % w/w comes from the source; "with other natural flavourings";
  "natural flavouring" from different sources.
* Art. 17: flavourings for the final consumer: the use statement, and Art. 16 for "natural".
* Annex V: at most 180 °C, 15 minutes at 180 °C doubling per 10 °C decrease up to 12 hours,
  pH at most 8,0; 4,8-DiMeIQx and PhIP at most 50 µg/kg each.
* Annex I, Part A (Union list): a sample of four entries (05.018 vanillin, 05.019 ethyl
  vanillin, 05.020 citral, 05.062 2-phenylcrotonaldehyde with part of its restrictions); the list
  is a parameter.
* Art. 19(1): amounts used in a period of 12 months, on request. Art. 20(2): common methodology
  by 20 January 2011. Art. 21(2): the period of Art. 5(6) of Decision 1999/468 is three months.
  Art. 22: Annexes II to V amended under the regulatory procedure with scrutiny, urgency possible.
* Art. 24(1): Directive 88/388, Decision 88/389 and Directive 91/71 repealed from
  20 January 2011. Art. 25(2): the nine-month periods of Arts. 5(1) and 7 of Regulation
  1331/2008 do not apply pending the Union list.
* Art. 30: entry into force on the 20th day following publication (20 January 2009);
  application from 20 January 2011; Art. 10 from 18 months after the date of application of the
  Union list; Art. 22 from 20 January 2009; non-compliant foods placed on the market or labelled
  before 20 January 2011 may be marketed until their date of minimum durability or use-by date.

Not modelled: Art. 1 (subject matter), Art. 18 (other labelling law), Art. 23 (financing),
Art. 28 (amendments to Regulation 110/2008, since repealed), the full Annex I (over 2 500
entries) and Parts B to F of Annex I (empty in the version used).

Case law: CELLAR links C-822/19 Flavourstream and C-197/20 to the Regulation; their operative
parts interpret only the Combined Nomenclature, so neither is modelled.

Assumptions:
* Art. 3(2): the categories overlap at the edges; `classify` takes smoke, thermal process,
  precursor, substance, preparation, other in that order. Art. 13(b) decisions override it.
* Art. 3(2)(c), (d): "raw state or after processing by Annex II processes" is read as: every
  prior processing step is an Annex II process (an empty list is the raw state).
* Art. 9(c): a thermal process flavouring with any non-food ingredient needs approval
  ("partially or totally").
* Smoke flavourings are neither in Art. 8 nor in Art. 9: they are authorised under Regulation
  2065/2003 (Art. 2(1)(a)); here an input.
* Annex I: a restricted substance may be used only in the food categories listed for it (exact
  match of the category number); an unrestricted one under good manufacturing practice.
* Annex III, Part B: levels in µg/kg. Art. 6(2) rule (as marketed, reconstituted with the
  minimum dilution factor) applied through `Additives.MaxLevel.allows`, which encodes the same
  rule of Art. 11(3) of Regulation 1333/2008. A food in no listed row has no maximum level.
* Annex IV, Part B: the condition cells for St John's wort and wall germander are blank in the
  consolidated text; they are read as continuing the white agaric cell (alcoholic beverages).
* Annex V, Part A(b): only completed 10 °C decreases double the time (no interpolation).
* Art. 16(4): the 95 % is computed over the flavouring component only (carriers and additives
  of Art. 3(4) excluded), and the whole component must also meet Art. 16(2), since Art. 16(1)
  applies paragraphs 2 to 6 to every use of "natural".
* Art. 16(6): "different source materials" means at least two distinct sources.
-/

namespace EuLaw.Food.Flavourings

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: scope -/

/-- Art. 2(1)(a) to (d): the four kinds of item the Regulation applies to. -/
inductive Item where
  | flavouring
  | ingredientWithFlavouringProperties
  | foodContaining
  | sourceMaterial
  deriving DecidableEq, Repr

/-- Art. 2(2)(a) to (c): the three exclusions. -/
inductive Art2Exclusion where
  /-- Art. 2(2)(a): substances with exclusively a sweet, sour or salty taste. -/
  | onlySweetSourSalty
  /-- Art. 2(2)(b): raw foods. -/
  | rawFood
  /-- Art. 2(2)(c): non-compound foods and mixtures (spices, herbs, tea, infusions). -/
  | spicesHerbsTea
  deriving DecidableEq, Repr

/-- Art. 2: whether an item is in scope. Exclusion (c) applies only "as long as they have not
    been used as food ingredients". -/
def inScope (item : Option Item) (excl : Option Art2Exclusion) (usedAsIngredient : Bool) : Bool :=
  match item, excl with
  | none, _ => false
  | some _, none => true
  | some _, some .spicesHerbsTea => usedAsIngredient
  | some _, some _ => false

/-! ## Annex II and Art. 3(2)(k): processes -/

/-- Annex II: the traditional food preparation processes. -/
inductive TraditionalProcess where
  | chopping | coating | heating | cooling | cutting | distillation | drying | emulsification
  | evaporation | extraction | fermentation | filtration | grinding | infusion | maceration
  | microbiological | mixing | peeling | percolation | pressing | refrigeration | roasting
  | squeezing | steeping
  deriving DecidableEq, Repr

/-- Annex II: the list. -/
def annexII : List TraditionalProcess :=
  [.chopping, .coating, .heating, .cooling, .cutting, .distillation, .drying, .emulsification,
   .evaporation, .extraction, .fermentation, .filtration, .grinding, .infusion, .maceration,
   .microbiological, .mixing, .peeling, .percolation, .pressing, .refrigeration, .roasting,
   .squeezing, .steeping]

/-- Annex II: 24 processes. -/
theorem annexII_length : annexII.length = 24 := rfl

/-- Annex II, third entry: heating, cooking, baking, frying up to 240 °C at atmospheric
    pressure, pressure cooking up to 120 °C. -/
def heatingWithinAnnexII (tempC : Nat) (pressureCooking : Bool) : Bool :=
  if pressureCooking then decide (tempC ≤ 120) else decide (tempC ≤ 240)

/-- Art. 3(2)(c), (d) and Annex II: a processing step applied to the source material before the
    flavouring is obtained; `none` is a process not in Annex II. -/
structure Step where
  process : Option TraditionalProcess
  tempC : Nat := 0
  pressureCooking : Bool := false
  deriving DecidableEq, Repr

/-- Annex II: whether a step is a traditional food preparation process. -/
def Step.traditional (s : Step) : Bool :=
  match s.process with
  | none => false
  | some .heating => heatingWithinAnnexII s.tempC s.pressureCooking
  | some _ => true

/-- Art. 3(2)(k): the facts of a physical process. -/
structure PhysicalProcess where
  modifiesChemicalNature : Bool := false
  singletOxygen : Bool := false
  ozone : Bool := false
  inorganicCatalysts : Bool := false
  metalCatalysts : Bool := false
  organometallicReagents : Bool := false
  uvRadiation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(2)(k): an appropriate physical process does not intentionally modify the chemical
    nature of the components and uses none of the listed agents. -/
def PhysicalProcess.appropriate (p : PhysicalProcess) : Bool :=
  !(p.modifiesChemicalNature || p.singletOxygen || p.ozone || p.inorganicCatalysts ||
    p.metalCatalysts || p.organometallicReagents || p.uvRadiation)

/-- Art. 3(2)(c), (d): the method by which a flavouring is obtained. -/
inductive Method where
  | physical (p : PhysicalProcess)
  | enzymatic
  | microbiological
  | chemicalSynthesis
  deriving DecidableEq, Repr

/-- Art. 3(2)(c), (d), (k): appropriate physical, enzymatic or microbiological processes. -/
def Method.appropriate : Method → Bool
  | .physical p => p.appropriate
  | .enzymatic => true
  | .microbiological => true
  | .chemicalSynthesis => false

/-- Art. 3(2)(j): the origin of a source material. -/
inductive Origin where
  | vegetable | animal | microbiological | mineral
  deriving DecidableEq, Repr

/-- Art. 3(2)(j) and Art. 3(3): a source material. -/
structure SourceMaterial where
  origin : Origin
  /-- Food within Art. 2 of Regulation 178/2002 (Art. 3(1)). -/
  isFood : Bool
  /-- Art. 3(3): significant evidence of use hitherto for the production of flavourings. -/
  significantUse : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(3): for points (d), (e), (g) and (j), a source material with significant evidence of
    use counts as food. -/
def SourceMaterial.countsAsFood (m : SourceMaterial) : Bool := m.isFood || m.significantUse

/-- Art. 3(2)(c), (d)(ii): material of vegetable, animal or microbiological origin. -/
def SourceMaterial.biological (m : SourceMaterial) : Bool := m.origin != .mineral

/-- Art. 3(2)(c), (d): how a product was obtained. -/
structure Production where
  method : Method
  material : SourceMaterial
  /-- Prior processing of the material; empty for the raw state. -/
  steps : List Step := []
  deriving DecidableEq, Repr

/-- Art. 3(2)(c), (d): the material is raw or processed only by Annex II processes. -/
def Production.materialStateOk (p : Production) : Bool := p.steps.all Step.traditional

/-! ## Art. 3(2): definitions -/

/-- Art. 3(2)(a): flavourings are not consumed as such and impart or modify odour or taste. -/
def isFlavouring (notConsumedAsSuch impartsOdourOrTaste : Bool) : Bool :=
  notConsumedAsSuch && impartsOdourOrTaste

/-- Art. 3(2)(b), (c): facts of a defined chemical substance. -/
structure SubstanceFacts where
  definedChemical : Bool
  flavouringProperties : Bool
  production : Production
  identifiedInNature : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2)(b): a flavouring substance is a defined chemical substance with flavouring
    properties. -/
def SubstanceFacts.isFlavouringSubstance (s : SubstanceFacts) : Bool :=
  s.definedChemical && s.flavouringProperties

/-- Art. 3(2)(c): a natural flavouring substance is obtained by an appropriate physical,
    enzymatic or microbiological process from vegetable, animal or microbiological material,
    raw or processed by Annex II processes, and is naturally present and identified in nature. -/
def SubstanceFacts.isNatural (s : SubstanceFacts) : Bool :=
  s.isFlavouringSubstance && s.production.method.appropriate && s.production.material.biological
    && s.production.materialStateOk && s.identifiedInNature

/-- Art. 3(2)(c): a natural flavouring substance is a flavouring substance. -/
theorem natural_isFlavouringSubstance (s : SubstanceFacts) (h : s.isNatural = true) :
    s.isFlavouringSubstance = true := by
  simp only [SubstanceFacts.isNatural, Bool.and_eq_true] at h
  exact h.1.1.1.1

/-- Art. 3(2)(c): a chemically synthesised substance is never natural, even if identical to one
    found in nature. -/
theorem synthesis_not_natural (s : SubstanceFacts) (h : s.production.method = .chemicalSynthesis) :
    s.isNatural = false := by
  simp [SubstanceFacts.isNatural, h, Method.appropriate]

/-- Art. 3(2)(d)(i), (ii): the two branches of the flavouring preparation. -/
inductive PrepBranch where
  /-- Art. 3(2)(d)(i): from food. -/
  | fromFood
  /-- Art. 3(2)(d)(ii): from vegetable, animal or microbiological material other than food. -/
  | fromOtherMaterial
  deriving DecidableEq, Repr

/-- Art. 3(2)(d): a flavouring preparation is a product other than a flavouring substance
    obtained by appropriate processes from food (i) or from other biological material (ii), raw
    or prepared by Annex II processes. -/
def preparationBranch (isSubstance : Bool) (p : Production) : Option PrepBranch :=
  if isSubstance || !p.method.appropriate || !p.materialStateOk then none
  else if p.material.countsAsFood then some .fromFood
  else if p.material.biological then some .fromOtherMaterial
  else none

/-- Art. 3(2)(e): facts of a heat-treated product. -/
structure ThermalFacts where
  heatTreated : Bool
  nitrogenAminoIngredient : Bool
  reducingSugar : Bool
  /-- Art. 3(2)(e)(i): every ingredient is food (after Art. 3(3)). -/
  allIngredientsFood : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2)(e): a thermal process flavouring is obtained after heat treatment from a mixture
    of which one ingredient contains nitrogen (amino) and another is a reducing sugar. -/
def ThermalFacts.isThermal (t : ThermalFacts) : Bool :=
  t.heatTreated && t.nitrogenAminoIngredient && t.reducingSugar

/-- Art. 3(2)(b) to (h): the six categories of flavouring. -/
inductive Category where
  | substance | preparation | thermalProcess | smoke | precursor | other
  deriving DecidableEq, Repr

/-- Art. 3(2): the facts used to classify a flavouring. -/
structure ProductFacts where
  /-- Art. 3(2)(f): obtained by fractionation and purification of condensed smoke (Regulation
      2065/2003). -/
  smoke : Bool := false
  thermal : Option ThermalFacts := none
  /-- Art. 3(2)(g): intentionally added for the sole purpose of producing flavour by breaking
      down or reacting during processing. -/
  precursor : Bool := false
  substance : SubstanceFacts
  deriving DecidableEq, Repr

/-- Art. 3(2)(b) to (h): classification, in the order of the Assumptions; a product meeting no
    definition from (b) to (g) is an "other flavouring" (h). -/
def classify (f : ProductFacts) : Category :=
  if f.smoke then .smoke
  else if (f.thermal.map ThermalFacts.isThermal).getD false then .thermalProcess
  else if f.precursor then .precursor
  else if f.substance.isFlavouringSubstance then .substance
  else if (preparationBranch false f.substance.production).isSome then .preparation
  else .other

/-- Art. 13(b): an interpretation decision on the category prevails over the classification. -/
def classifyWith (decision : Option Category) (f : ProductFacts) : Category :=
  decision.getD (classify f)

/-- Art. 13(b): the decision prevails. -/
theorem decision_prevails (c : Category) (f : ProductFacts) : classifyWith (some c) f = c := rfl

/-- Art. 3(2)(i): a food ingredient with flavouring properties is a food ingredient other than a
    flavouring, added mainly for flavour, contributing significantly to the presence of
    naturally occurring undesirable substances. -/
def isIngredientWithFlavouringProperties (foodIngredient isFlavouring mainlyForFlavour
    contributesUndesirable : Bool) : Bool :=
  foodIngredient && !isFlavouring && mainlyForFlavour && contributesUndesirable

/-- Art. 3(4): flavourings may contain food additives permitted by Regulation 1333/2008 and other
    food ingredients for technological purposes. -/
def compositionOk (additivesPermitted otherIngredientsTechnological : Bool) : Bool :=
  additivesPermitted && otherIngredientsTechnological

/-! ## Annex V: thermal process flavourings -/

/-- Annex V, Part A(b): maximum heating time in minutes: 15 at 180 °C, doubled for each 10 °C
    decrease, at most 12 hours (720 minutes). -/
def maxMinutes (tempC : Nat) : Nat :=
  if 180 ≤ tempC then 15 else min 720 (15 * 2 ^ ((180 - tempC) / 10))

/-- Annex V, Part A(b): never more than 12 hours. -/
theorem maxMinutes_le (t : Nat) : maxMinutes t ≤ 720 := by
  unfold maxMinutes
  split <;> omega

/-- Annex V, Part A(b): a lower temperature never shortens the allowed time. -/
theorem maxMinutes_antitone {a b : Nat} (hab : a ≤ b) (hb : b ≤ 180) :
    maxMinutes b ≤ maxMinutes a := by
  unfold maxMinutes
  have h1 : (180 - b) / 10 ≤ (180 - a) / 10 := Nat.div_le_div_right (by omega)
  have h2 : 2 ^ ((180 - b) / 10) ≤ 2 ^ ((180 - a) / 10) := Nat.pow_le_pow_right (by decide) h1
  have h3 : 1 ≤ 2 ^ ((180 - b) / 10) := Nat.one_le_two_pow
  generalize 2 ^ ((180 - b) / 10) = x at *
  generalize 2 ^ ((180 - a) / 10) = y at *
  split <;> split <;> omega

/-- Annex V: the production facts of a thermal process flavouring. -/
structure ThermalProduction where
  tempC : Nat
  minutes : Nat
  /-- pH in tenths (8,0 is 80). -/
  pHTenths : Nat
  /-- Annex V, Part B: 4,8-DiMeIQx in µg/kg. -/
  diMeIQx : Nat
  /-- Annex V, Part B: PhIP in µg/kg. -/
  phIP : Nat
  deriving DecidableEq, Repr

/-- Annex V, Part A: at most 180 °C, the time limit, pH at most 8,0. -/
def ThermalProduction.partA (t : ThermalProduction) : Bool :=
  decide (t.tempC ≤ 180) && decide (t.minutes ≤ maxMinutes t.tempC) && decide (t.pHTenths ≤ 80)

/-- Annex V, Part B: 4,8-DiMeIQx and PhIP at most 50 µg/kg each. -/
def ThermalProduction.partB (t : ThermalProduction) : Bool :=
  decide (t.diMeIQx ≤ 50) && decide (t.phIP ≤ 50)

/-- Annex V and Art. 8(1)(b): both parts met. -/
def ThermalProduction.annexV (t : ThermalProduction) : Bool := t.partA && t.partB

/-! ## Arts. 8 to 10: evaluation and approval -/

/-- Arts. 8(1) and 9: what is to be placed on the market. `nonFoodSource` marks points
    (d)(ii), (e)(ii) (partially or totally) and (g)(ii); `annexVMet` concerns thermal process
    flavourings only. -/
inductive Subject where
  | flavouring (c : Category) (nonFoodSource : Bool) (annexVMet : Bool)
  /-- Art. 3(2)(i), Art. 8(1)(d). -/
  | ingredient
  /-- Art. 3(2)(j), Art. 9(f). -/
  | sourceMaterial (isFood : Bool)
  deriving DecidableEq, Repr

/-- Arts. 8 and 9: the three routes to the market. -/
inductive Route where
  /-- Art. 8(1): no evaluation and approval, Art. 4 only. -/
  | noApproval
  /-- Arts. 9 and 10: inclusion in the Union list required. -/
  | unionList
  /-- Art. 2(1)(a): smoke flavourings, governed by Regulation 2065/2003. -/
  | smokeRegulation
  deriving DecidableEq, Repr

/-- Arts. 8(1)(a) to (d) and 9(a) to (f): the route of each subject. -/
def route : Subject → Route
  | .flavouring .substance _ _ => .unionList
  | .flavouring .preparation nf _ => if nf then .unionList else .noApproval
  | .flavouring .thermalProcess nf v => if nf || !v then .unionList else .noApproval
  | .flavouring .smoke _ _ => .smokeRegulation
  | .flavouring .precursor nf _ => if nf then .unionList else .noApproval
  | .flavouring .other _ _ => .unionList
  | .ingredient => .noApproval
  | .sourceMaterial food => if food then .noApproval else .unionList

/-- Art. 9(a): every flavouring substance, natural or not, needs listing. -/
theorem substance_needs_listing (nf v : Bool) :
    route (.flavouring .substance nf v) = .unionList := rfl

/-- Art. 9(c): a thermal process flavouring from food failing Annex V needs listing. -/
theorem thermal_annexV_fail (nf : Bool) :
    route (.flavouring .thermalProcess nf false) = .unionList := by
  cases nf <;> rfl

/-- Art. 8(2): who may express doubts. -/
inductive Doubter where
  | commission | memberState | authority
  deriving DecidableEq, Repr

/-- Art. 8(2): a doubt on a product of Art. 8(1) requires a risk assessment by the Authority. -/
def riskAssessmentRequired (s : Subject) (doubts : List Doubter) : Bool :=
  route s == .noApproval && !doubts.isEmpty

/-- Annex I, Part A to F: the parts of the Union list. -/
inductive AnnexIPart where
  | substances | preparations | thermalProcess | precursors | other | sourceMaterials
  deriving DecidableEq, Repr

/-- Annex I, Column 7: a restriction of use in a food category of Annex II to Regulation
    1333/2008, in µg/kg. -/
structure Restriction where
  foodCategory : String
  maxUgPerKg : Nat
  deriving DecidableEq, Repr

/-- Art. 11(2) and Annex I: an entry identifies the flavouring and, where necessary, the
    conditions of use. -/
structure Entry where
  flNo : String
  name : String
  part : AnnexIPart
  restrictions : List Restriction := []
  deriving DecidableEq, Repr

/-- Art. 10 and Annex I: the Union list, a parameter. -/
abbrev UnionList := List Entry

/-- Annex I, Column 7: an unrestricted substance is used under good manufacturing practice; a
    restricted one only in the listed categories within the level. -/
def Entry.allows (e : Entry) (foodCategory : String) (ugPerKg : Nat) : Bool :=
  if e.restrictions.isEmpty then true
  else e.restrictions.any (fun r => r.foodCategory == foodCategory && decide (ugPerKg ≤ r.maxUgPerKg))

/-- Art. 10: the entry under which an identified flavouring is listed. -/
def UnionList.lookup (l : UnionList) (flNo : String) : Option Entry := l.find? (·.flNo == flNo)

/-- Annex I, Part A: a sample of the Union list (version used). -/
def sampleList : UnionList :=
  [ { flNo := "05.018", name := "Vanillin", part := .substances },
    { flNo := "05.019", name := "Ethyl vanillin", part := .substances },
    { flNo := "05.020", name := "Citral", part := .substances },
    { flNo := "05.062", name := "2-Phenylcrotonaldehyde", part := .substances,
      restrictions := [⟨"1.4", 500⟩, ⟨"1.7", 1400⟩, ⟨"1.8", 1300⟩, ⟨"5.1", 2000⟩] } ]

/-- Art. 4: the general conditions of use. -/
def art4 (safetyRisk misleading : Bool) : Bool := !safetyRisk && !misleading

/-- Arts. 4, 5, 8 and 10: a proposed use of a flavouring or source material. -/
structure Use where
  subject : Subject
  /-- Annex I identification (FL No) when listing is needed. -/
  flNo : String := ""
  foodCategory : String := ""
  ugPerKg : Nat := 0
  safetyRisk : Bool := false
  misleading : Bool := false
  /-- Smoke flavourings: authorised under Regulation 2065/2003. -/
  smokeAuthorised : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 4, 5, 8(1) and 10: whether the use is lawful. -/
def mayUse (l : UnionList) (u : Use) : Bool :=
  art4 u.safetyRisk u.misleading &&
    match route u.subject with
    | .noApproval => true
    | .unionList => match l.lookup u.flNo with
      | some e => e.allows u.foodCategory u.ugPerKg
      | none => false
    | .smokeRegulation => u.smokeAuthorised

/-- Art. 10: an unlisted flavouring requiring approval cannot be used, whatever its safety. -/
theorem unlisted_forbidden (l : UnionList) (u : Use) (hr : route u.subject = .unionList)
    (hl : l.lookup u.flNo = none) : mayUse l u = false := by
  simp [mayUse, hr, hl]

/-- Art. 4: a misleading use is never lawful. -/
theorem misleading_forbidden (l : UnionList) (u : Use) (h : u.misleading = true) :
    mayUse l u = false := by
  simp [mayUse, art4, h]

/-- Art. 5 with Art. 14 of Regulation 178/2002: a food may be placed on the market only if it is
    safe and every flavouring use in it complies. -/
def foodMayBePlaced (a : GeneralFoodLaw.SafetyAssessment) (l : UnionList) (uses : List Use) :
    Bool :=
  GeneralFoodLaw.mayBePlacedOnMarket a && uses.all (mayUse l)

/-! ## Arts. 11 and 12: inclusion in the list -/

/-- Art. 11(1), (3) and Art. 12(1): inclusion only under the procedure of Regulation 1331/2008,
    if Art. 4 is met and, within Regulation 1829/2003, if authorised under it. -/
def mayBeIncluded (procedure1331 art4Met withinGMScope gmAuthorised : Bool) : Bool :=
  procedure1331 && art4Met && (!withinGMScope || gmAuthorised)

/-- Art. 12(2): a listed flavouring from a new GM source needs a new authorisation unless the
    source is authorised under Regulation 1829/2003 and the specifications are met. -/
def newSourceNeedsAuthorisation (sourceAuthorised meetsSpecifications : Bool) : Bool :=
  !(sourceAuthorised && meetsSpecifications)

/-! ## Art. 6 and Annex III: presence of certain substances -/

/-- Annex III, Part A: the substances not to be added as such. -/
inductive AnnexIIISubstance where
  | agaricAcid | aloin | capsaicin | coumarin | hypericine | betaAsarone | estragole
  | hydrocyanicAcid | menthofuran | methyleugenol | pulegone | quassin | safrole | teucrinA
  | thujone
  deriving DecidableEq, Repr

/-- Annex III, Part A: the list. -/
def annexIIIA : List AnnexIIISubstance :=
  [.agaricAcid, .aloin, .capsaicin, .coumarin, .hypericine, .betaAsarone, .estragole,
   .hydrocyanicAcid, .menthofuran, .methyleugenol, .pulegone, .quassin, .safrole, .teucrinA,
   .thujone]

/-- Annex III, Part A: 15 substances. -/
theorem annexIIIA_length : annexIIIA.length = 15 := rfl

/-- Art. 6(1): a substance may be added as such only if not in Part A (`none` for any other
    substance). -/
def mayBeAddedAsSuch (s : Option AnnexIIISubstance) : Bool :=
  match s with
  | none => true
  | some x => !annexIIIA.contains x

/-- Art. 6(1): no Annex III substance may be added as such. -/
theorem partA_never_added (x : AnnexIIISubstance) : mayBeAddedAsSuch (some x) = false := by
  cases x <;> rfl

/-- Annex III, Part B: the kinds of compound food named in the table. -/
inductive FoodKind where
  | dairy | processedFruitVegNuts | fishProduct | fishPreparation | meat | soupsSauces
  | readyToEatSavouries | confectionery | chewingGum | nougatMarzipan | cannedStoneFruit
  | bakery | breakfastCereal | dessert | nonAlcoholicBeverage | alcoholicBeverage | otherFood
  deriving DecidableEq, Repr

/-- Annex III, Part B: a compound food with the features the table uses. -/
structure CompoundFood where
  kind : FoodKind
  containsMint : Bool := false
  microBreathFreshening : Bool := false
  /-- Annex II, paragraph 30 of Regulation 110/2008. -/
  bitterSpirit : Bool := false
  /-- Annex II, paragraph 32 of Regulation 110/2008, with a bitter taste. -/
  bitterLiqueur : Bool := false
  fromArtemisia : Bool := false
  /-- Traditional and/or seasonal bakery ware with a reference to cinnamon in the labelling. -/
  traditionalCinnamon : Bool := false
  fineBakery : Bool := false
  deriving DecidableEq, Repr

/-- Annex III, Part B: the maximum level in µg/kg (the table gives mg/kg), if any. -/
def maxLevel (s : AnnexIIISubstance) (f : CompoundFood) : Option Nat :=
  match s, f.kind with
  | .betaAsarone, .alcoholicBeverage => some 1000
  | .estragole, .dairy => some 50000
  | .estragole, .processedFruitVegNuts => some 50000
  | .estragole, .fishProduct => some 50000
  | .estragole, .nonAlcoholicBeverage => some 10000
  | .hydrocyanicAcid, .nougatMarzipan => some 50000
  | .hydrocyanicAcid, .cannedStoneFruit => some 5000
  | .hydrocyanicAcid, .alcoholicBeverage => some 35000
  | .menthofuran, .confectionery =>
      if f.microBreathFreshening then some 3000000
      else if f.containsMint then some 500000 else none
  | .menthofuran, .chewingGum => some 1000000
  | .menthofuran, .alcoholicBeverage => if f.containsMint then some 200000 else none
  | .methyleugenol, .dairy => some 20000
  | .methyleugenol, .meat => some 15000
  | .methyleugenol, .fishPreparation => some 10000
  | .methyleugenol, .fishProduct => some 10000
  | .methyleugenol, .soupsSauces => some 60000
  | .methyleugenol, .readyToEatSavouries => some 20000
  | .methyleugenol, .nonAlcoholicBeverage => some 1000
  | .pulegone, .confectionery =>
      if f.microBreathFreshening then some 2000000
      else if f.containsMint then some 250000 else none
  | .pulegone, .chewingGum => some 350000
  | .pulegone, .nonAlcoholicBeverage => if f.containsMint then some 20000 else none
  | .pulegone, .alcoholicBeverage => if f.containsMint then some 100000 else none
  | .quassin, .nonAlcoholicBeverage => some 500
  | .quassin, .bakery => some 1000
  | .quassin, .alcoholicBeverage => some 1500
  | .safrole, .meat => some 15000
  | .safrole, .fishPreparation => some 15000
  | .safrole, .fishProduct => some 15000
  | .safrole, .soupsSauces => some 25000
  | .safrole, .nonAlcoholicBeverage => some 1000
  | .teucrinA, .alcoholicBeverage =>
      if f.bitterSpirit || f.bitterLiqueur then some 5000 else some 2000
  | .thujone, .alcoholicBeverage => if f.fromArtemisia then some 35000 else some 10000
  | .thujone, .nonAlcoholicBeverage => if f.fromArtemisia then some 500 else none
  | .coumarin, .bakery =>
      if f.traditionalCinnamon then some 50000
      else if f.fineBakery then some 15000 else none
  | .coumarin, .breakfastCereal => some 20000
  | .coumarin, .dessert => some 5000
  | _, _ => none

/-- Annex III: agaric acid, aloin, capsaicin and hypericine are only in Part A. -/
theorem partA_only (f : CompoundFood) :
    maxLevel .agaricAcid f = none ∧ maxLevel .aloin f = none ∧ maxLevel .capsaicin f = none ∧
      maxLevel .hypericine f = none := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [maxLevel]

/-- Annex III, Part B: coumarin in traditional cinnamon bakery ware may reach 50 mg/kg, in other
    fine bakery ware 15 mg/kg. -/
theorem coumarin_cinnamon_higher :
    maxLevel .coumarin { kind := .bakery, traditionalCinnamon := true, fineBakery := true } =
      some 50000 ∧
    maxLevel .coumarin { kind := .bakery, fineBakery := true } = some 15000 := by
  decide

/-- Annex III, Part B, footnote (*1): the substances to which the herbs and spices derogation
    applies. -/
def footnoteStar (s : AnnexIIISubstance) : Bool :=
  s == .estragole || s == .methyleugenol || s == .safrole

/-- Art. 6(2) and Annex III, Part B: a measurement in a compound food as marketed. -/
structure Measurement where
  substance : AnnexIIISubstance
  food : CompoundFood
  /-- Concentration in the food as marketed, µg/kg. -/
  ugPerKg : Nat
  /-- Art. 6(2): minimum dilution factor for dried or concentrated foods (1 otherwise). -/
  dilution : Nat := 1
  /-- Art. 6(2): flavourings or food ingredients with flavouring properties were used. -/
  flavouringsUsed : Bool := true
  /-- Footnote (*1): no added flavourings. -/
  noAddedFlavourings : Bool := false
  /-- Footnote (*1): the only food ingredients with flavouring properties are fresh, dried or
      frozen herbs and spices. -/
  onlyHerbsSpices : Bool := false
  deriving DecidableEq, Repr

/-- Annex III, Part B, footnote (*1). -/
def Measurement.derogation (m : Measurement) : Bool :=
  footnoteStar m.substance && m.noAddedFlavourings && m.onlyHerbsSpices

/-- Art. 6(2) and footnote (*1): the applicable maximum level, if any. -/
def Measurement.limit (m : Measurement) : Option Nat :=
  if !m.flavouringsUsed || m.derogation then none else maxLevel m.substance m.food

/-- Art. 6(2): the level is not exceeded (reconstitution as in `Additives.MaxLevel.allows`). -/
def Measurement.compliant (m : Measurement) : Bool :=
  match m.limit with
  | none => true
  | some lim => (Additives.MaxLevel.numeric lim).allows m.ugPerKg m.dilution true

/-- Art. 6(2): a lower concentration never breaks a level that a higher one meets. -/
theorem compliant_mono (m : Measurement) (k : Nat) (hk : k ≤ m.ugPerKg)
    (h : m.compliant = true) : ({ m with ugPerKg := k } : Measurement).compliant = true := by
  unfold Measurement.compliant at *
  have hl : ({ m with ugPerKg := k } : Measurement).limit = m.limit := rfl
  rw [hl]
  cases hm : m.limit with
  | none => rfl
  | some lim =>
    rw [hm] at h
    exact Additives.allows_mono true hk h

/-! ## Art. 7 and Annex IV: source materials -/

/-- Annex IV: the source materials named. -/
inductive AnnexIVSource where
  /-- Part A: tetraploid form of Acorus calamus L. -/
  | acorusTetraploid
  /-- Part B: Quassia amara L. and Picrasma excelsa (Sw). -/
  | quassia
  /-- Part B: Laricifomes officinales (Fomes officinalis), white agaric mushroom. -/
  | whiteAgaric
  /-- Part B: Hypericum perforatum L., St John's wort. -/
  | stJohnsWort
  /-- Part B: Teucrium chamaedrys L., wall germander. -/
  | wallGermander
  | otherSource
  deriving DecidableEq, Repr

/-- Annex IV, Part B: the end products named in the conditions of use. -/
inductive EndUse where
  | alcoholicBeverage | nonAlcoholicBeverage | bakeryWare | otherFood
  deriving DecidableEq, Repr

/-- Art. 7(1), (2) and Annex IV: whether a flavouring from the source may be used for the end
    product (see Assumptions for St John's wort and wall germander). -/
def art7Allowed (src : AnnexIVSource) (use : EndUse) : Bool :=
  match src with
  | .acorusTetraploid => false
  | .quassia => use == .alcoholicBeverage || use == .nonAlcoholicBeverage || use == .bakeryWare
  | .whiteAgaric | .stJohnsWort | .wallGermander => use == .alcoholicBeverage
  | .otherSource => true

/-! ## Arts. 14 to 17: labelling -/

/-- Art. 15(1)(a) to (j): the particulars. -/
inductive Particular where
  | salesDescription | intendedUse | storageConditions | lotMark | composition | operator
  | quantitativeLimits | netQuantity | durabilityDate | allergens
  deriving DecidableEq, Repr

/-- Art. 15(1): all particulars. -/
def allParticulars : List Particular :=
  [.salesDescription, .intendedUse, .storageConditions, .lotMark, .composition, .operator,
   .quantitativeLimits, .netQuantity, .durabilityDate, .allergens]

/-- Arts. 14 and 15: a flavouring not intended for sale to the final consumer. -/
structure TradePackage where
  /-- Art. 15(1)(c): special storage or use conditions are necessary. -/
  specialConditions : Bool := false
  /-- Art. 15(1)(j): allergen information is relevant. -/
  allergenRelevant : Bool := false
  /-- Art. 15(2): "not for retail sale" on an easily visible part of the packaging. -/
  notForRetailMarked : Bool := false
  /-- Art. 15(3): supplied in tankers. -/
  tanker : Bool := false
  deriving DecidableEq, Repr

/-- Art. 15(1): the particulars required ((c) "if necessary", (j) "where relevant"). -/
def TradePackage.requires (p : TradePackage) (x : Particular) : Bool :=
  match x with
  | .storageConditions => p.specialConditions
  | .allergens => p.allergenRelevant
  | _ => true

/-- Art. 15(2), (3): whether a required particular must be on the packaging or container, or may
    appear on the consignment documents only. -/
def TradePackage.onPackaging (p : TradePackage) (x : Particular) : Bool :=
  p.requires x && !p.tanker &&
    !(p.notForRetailMarked && (x == .composition || x == .quantitativeLimits))

/-- Art. 15(3): with tankers nothing has to be on the packaging. -/
theorem tanker_documents_only (p : TradePackage) (h : p.tanker = true) (x : Particular) :
    p.onPackaging x = false := by
  simp [TradePackage.onPackaging, h]

/-- Art. 15(2): only points (e) and (g) may move to the documents. -/
theorem notForRetail_only_e_g (p : TradePackage) (ht : p.tanker = false) (x : Particular)
    (hx : x ≠ .composition ∧ x ≠ .quantitativeLimits) (hr : p.requires x = true) :
    p.onPackaging x = true := by
  cases x <;> simp_all [TradePackage.onPackaging]

/-- Art. 14(1): labelling easily visible, clearly legible and indelible, the Art. 15 information
    in a language easily understandable to purchasers (Art. 14(2): a Member State may require
    its official languages). -/
def art14Ok (visibleLegibleIndelible understandableLanguage memberStateLanguageOk : Bool) :
    Bool :=
  visibleLegibleIndelible && understandableLanguage && memberStateLanguageOk

/-- Art. 15(1)(b) and Art. 17(1): the use statement. -/
inductive UseStatement where
  | forFood
  | restrictedUseInFood
  | specificReference (text : String)
  deriving DecidableEq, Repr

/-- Art. 16: the kinds of component of the flavouring component. -/
inductive ComponentKind where
  | preparation | naturalSubstance | otherSubstance | thermalProcess | smoke | precursor
  | otherFlavouring
  deriving DecidableEq, Repr

/-- Art. 16(2): flavouring preparations and natural flavouring substances. -/
def ComponentKind.natural : ComponentKind → Bool
  | .preparation => true
  | .naturalSubstance => true
  | _ => false

/-- Art. 16(4): one component of the flavouring component, with its source material and weight
    (any unit, w/w). -/
structure Component where
  kind : ComponentKind
  source : String
  weight : Nat
  deriving DecidableEq, Repr

/-- Helper for Art. 16(4): total weight of the flavouring component. -/
def totalWeight : List Component → Nat
  | [] => 0
  | x :: xs => x.weight + totalWeight xs

/-- Helper for Art. 16(4), (5): weight obtained from a given source. -/
def weightFrom (src : String) : List Component → Nat
  | [] => 0
  | x :: xs => (if x.source == src then x.weight else 0) + weightFrom src xs

/-- Helper for Art. 16(4): the part from a source never exceeds the whole. -/
theorem weightFrom_le (src : String) (c : List Component) : weightFrom src c ≤ totalWeight c := by
  induction c with
  | nil => simp [weightFrom, totalWeight]
  | cons x xs ih =>
    simp only [weightFrom, totalWeight]
    by_cases hs : (x.source == src) = true
    · simp only [hs, ite_true]; omega
    · simp only [hs, Bool.false_eq_true, ite_false]; omega

/-- Art. 16(2): the flavouring component comprises only flavouring preparations and/or natural
    flavouring substances (and is not empty). -/
def art16_2 (c : List Component) : Bool := !c.isEmpty && c.all (·.kind.natural)

/-- Art. 16(3): exclusively natural flavouring substances. -/
def art16_3 (c : List Component) : Bool := !c.isEmpty && c.all (·.kind == .naturalSubstance)

/-- Art. 16(4): exclusively or at least 95 % w/w from the source. -/
def share95 (src : String) (c : List Component) : Bool :=
  decide (0 < totalWeight c) && decide (totalWeight c * 95 ≤ weightFrom src c * 100)

/-- Helper for Art. 16(6): number of distinct source materials. -/
def distinctSources (c : List Component) : Nat := (c.map (·.source)).eraseDups.length

/-- Arts. 15(1)(a) and 16: the sales description. -/
inductive Description where
  /-- No use of "natural". -/
  | flavouring
  /-- Art. 16(3): "natural flavouring substance(s)". -/
  | naturalSubstances
  /-- Art. 16(4): "natural [source] flavouring". -/
  | naturalSource (src : String)
  /-- Art. 16(5): "natural [source] flavouring with other natural flavourings". -/
  | naturalSourceWithOthers (src : String)
  /-- Art. 16(6): "natural flavouring". -/
  | naturalFlavouring
  deriving DecidableEq, Repr

/-- Art. 16(1): whether the description uses the term "natural". -/
def Description.usesNatural : Description → Bool
  | .flavouring => false
  | _ => true

/-- Art. 16: the facts of the flavouring. -/
structure NaturalFacts where
  components : List Component
  /-- Art. 16(5): the flavour of the source material can easily be recognised. -/
  sourceRecognisable : Bool := false
  /-- Art. 16(6): a reference to the sources would not reflect their flavour or taste. -/
  referenceWouldNotReflect : Bool := false
  deriving DecidableEq, Repr

/-- Art. 16(1) to (6): whether the description may be used. -/
def mayDescribe (d : Description) (f : NaturalFacts) : Bool :=
  match d with
  | .flavouring => true
  | .naturalSubstances => art16_2 f.components && art16_3 f.components
  | .naturalSource s => art16_2 f.components && share95 s f.components
  | .naturalSourceWithOthers s =>
      art16_2 f.components && decide (0 < weightFrom s f.components) && f.sourceRecognisable
  | .naturalFlavouring =>
      art16_2 f.components && decide (2 ≤ distinctSources f.components) &&
        f.referenceWouldNotReflect

/-- Art. 16(1), (2): every description using "natural" requires the Art. 16(2) condition. -/
theorem natural_requires_16_2 (d : Description) (f : NaturalFacts) (h1 : d.usesNatural = true)
    (h2 : mayDescribe d f = true) : art16_2 f.components = true := by
  cases d <;> simp_all [Description.usesNatural, mayDescribe]

/-- Art. 16(4): the 95 % rule implies the condition for "natural" of Art. 16(2). -/
theorem naturalSource_implies_natural (s : String) (f : NaturalFacts)
    (h : mayDescribe (.naturalSource s) f = true) : art16_2 f.components = true :=
  natural_requires_16_2 _ f rfl h

/-- Art. 16(3) implies Art. 16(2): natural flavouring substances are natural. -/
theorem art16_3_implies_16_2 (c : List Component) (h : art16_3 c = true) : art16_2 c = true := by
  simp only [art16_3, art16_2, Bool.and_eq_true, List.all_eq_true] at *
  refine ⟨h.1, fun x hx => ?_⟩
  have := h.2 x hx
  simp only [beq_iff_eq] at this
  simp [this, ComponentKind.natural]

/-- Art. 16(4), (5): when "natural [source] flavouring" is allowed, the flavouring component is
    in part derived from the source, so Art. 16(5) is available if the flavour is recognisable. -/
theorem naturalSource_withOthers (s : String) (f : NaturalFacts) (hr : f.sourceRecognisable = true)
    (h : mayDescribe (.naturalSource s) f = true) :
    mayDescribe (.naturalSourceWithOthers s) f = true := by
  simp only [mayDescribe, share95, Bool.and_eq_true, decide_eq_true_eq] at *
  refine ⟨⟨h.1, by omega⟩, hr⟩

/-- Art. 16(4): adding more material from the source keeps the 95 % threshold. -/
theorem share95_cons_same (s : String) (k : ComponentKind) (w : Nat) (c : List Component)
    (h : share95 s c = true) : share95 s (⟨k, s, w⟩ :: c) = true := by
  have ht : totalWeight (⟨k, s, w⟩ :: c) = w + totalWeight c := rfl
  have hw : weightFrom s (⟨k, s, w⟩ :: c) = w + weightFrom s c := by simp [weightFrom]
  simp only [share95, ht, hw, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Art. 16(4): a component obtained exclusively from the source meets the 95 % rule. -/
theorem exclusively_share95 (s : String) (c : List Component) (hpos : 0 < totalWeight c)
    (h : weightFrom s c = totalWeight c) : share95 s c = true := by
  simp only [share95, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Art. 16(4), counterexample: 95 % vanilla extract plus 5 % synthetic vanillin meets the 95 %
    test but not Art. 16(2), so "natural vanilla flavouring" is not allowed. -/
theorem synthetic_five_percent :
    share95 "vanilla" [⟨.preparation, "vanilla", 95⟩, ⟨.otherSubstance, "vanilla", 5⟩] = true ∧
    mayDescribe (.naturalSource "vanilla")
      ⟨[⟨.preparation, "vanilla", 95⟩, ⟨.otherSubstance, "vanilla", 5⟩], false, false⟩ = false := by
  decide

/-- Art. 16(4), non-vacuity: 96 % vanilla extract and 4 % natural lemon substances may be called
    "natural vanilla flavouring". -/
theorem natural_vanilla_witness :
    mayDescribe (.naturalSource "vanilla")
      ⟨[⟨.preparation, "vanilla", 96⟩, ⟨.naturalSubstance, "lemon", 4⟩], false, false⟩ = true := by
  decide

/-- Art. 17(1), (2): a flavouring for the final consumer bears a use statement that is easily
    visible, clearly legible and indelible, and Art. 16 applies to "natural". -/
def art17Ok (statement : Option UseStatement) (visible : Bool) (d : Description) (f : NaturalFacts) :
    Bool :=
  statement.isSome && visible && mayDescribe d f

/-! ## Arts. 19 to 25 and 30: procedure and dates -/

/-- Art. 19(1): the reference period for the amounts reported on request, in months. -/
def reportingPeriodMonths : Nat := 12

/-- Art. 19(2): new data are due before marketing a listed flavouring made by significantly
    different methods or starting materials. -/
def newDataBeforeMarketing (significantlyDifferent : Bool) : Bool := significantlyDifferent

/-- Art. 21(2) to (4): the committee procedures used by the Regulation. -/
inductive Procedure where
  /-- Art. 21(2): regulatory procedure (Arts. 5 and 7 of Decision 1999/468). -/
  | regulatory
  /-- Art. 21(3): regulatory procedure with scrutiny. -/
  | withScrutiny
  /-- Art. 21(4): urgency procedure. -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 21(2): the period of Art. 5(6) of Decision 1999/468, in months. -/
def art5_6PeriodMonths : Nat := 3

/-- Arts. 13, 19(4), 20(2) and 22: the procedure for each kind of measure. -/
inductive Measure where
  /-- Art. 13: interpretation decision. -/
  | interpretation
  /-- Art. 19(4): reporting rules. -/
  | reportingRules
  /-- Art. 20(2): monitoring methodology. -/
  | monitoringMethodology
  /-- Art. 22: amendment of Annexes II to V. -/
  | annexAmendment (urgent : Bool)
  deriving DecidableEq, Repr

/-- Arts. 13, 19(4), 20(2) and 22: the procedure. -/
def procedureFor : Measure → Procedure
  | .interpretation => .regulatory
  | .reportingRules => .regulatory
  | .monitoringMethodology => .regulatory
  | .annexAmendment urgent => if urgent then .urgency else .withScrutiny

/-- Art. 30: the publication date (OJ L 354, 31.12.2008). -/
def published : Date := ⟨2008, 12, 31⟩

/-- Art. 30, first paragraph: entry into force on the 20th day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 30, first paragraph: 20 January 2009. -/
theorem inForce_eq : inForce = ⟨2009, 1, 20⟩ := by decide

/-- Art. 30, second paragraph: application from 20 January 2011; Art. 24(1): repeal of
    Directive 88/388, Decision 88/389 and Directive 91/71 from the same day. -/
def application : Date := ⟨2011, 1, 20⟩

/-- Art. 30, fifth paragraph: Art. 22 applies from 20 January 2009. -/
def art22From : Date := ⟨2009, 1, 20⟩

/-- Art. 20(2): deadline for the common monitoring methodology. -/
def methodologyDeadline : Date := ⟨2011, 1, 20⟩

/-- Art. 30, third paragraph: Art. 10 applies from 18 months after the date of application of
    the Union list (a parameter). -/
def art10From (listApplication : Date) : Date := listApplication.addMonths 18

/-- Art. 30, third paragraph: the later the list applies, the later Art. 10 applies. -/
theorem art10From_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    art10From a ≤ art10From b :=
  Date.addMonths_mono ha hb h 18

/-- Art. 30, fifth paragraph: a non-compliant food placed on the market or labelled before
    20 January 2011 may be marketed until its date of minimum durability or use-by date. -/
def mayStillBeMarketed (compliant : Bool) (placedOrLabelled durability today : Date) : Bool :=
  compliant || (decide (placedOrLabelled < application) && decide (today ≤ durability))

/-- Art. 25(2): pending the Union list, the nine-month periods of Arts. 5(1) and 7 of Regulation
    1331/2008 do not apply to substances outside the programme of Regulation 2232/96. -/
def nineMonthPeriodApplies (listEstablished : Bool) : Bool := listEstablished

/-- Art. 30, first and second paragraphs: entry into force precedes application. -/
theorem inForce_before_application : inForce < application := by decide

end EuLaw.Food.Flavourings
