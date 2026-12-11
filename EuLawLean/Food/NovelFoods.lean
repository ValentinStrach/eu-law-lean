import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments

/-!
# Novel foods, Regulation (EU) 2015/2283

Regulation (EU) 2015/2283 of the European Parliament and of the Council of 25 November 2015 on
novel foods, amending Regulation (EU) No 1169/2011 and repealing Regulation (EC) No 258/97 and
Commission Regulation (EC) No 1852/2001 (OJ L 327, 11.12.2015, p. 1),
ELI <http://data.europa.eu/eli/reg/2015/2283/oj>.

Version used: consolidated text 02015R2283-20210327, retrieved from CELLAR. The only amending
act CELLAR records is Regulation (EU) 2019/1381 (transparency of the EU risk assessment in the
food chain), applicable from 27 March 2021 and already included in that version (standard data
formats in Arts. 10(1) and 16, publication by the Authority in Arts. 10(3), 15(2), 16 and 23).
The Regulation has no annexes. Pending proposals were not checked against their text; none is
modelled.

Checked figures and rules:
* Art. 1: subject matter (placing of novel foods on the Union market).
* Art. 2(1), (2): scope; genetically modified foods under Regulation 1829/2003 and foods "when
  and in so far as" used as food enzymes, additives, flavourings or extraction solvents are
  excluded.
* Art. 3(1): the definitions of Regulation 178/2002 apply, so a novel food must first be food
  (`GeneralFoodLaw.isFood`).
* Art. 3(2)(a): not used for human consumption to a significant degree within the Union before
  15 May 1997, irrespective of the dates of accession, and in at least one of the categories
  (i) to (x), each with its own 15 May 1997 test and exceptions.
* Art. 3(2)(b): history of safe food use in a third country: compositional data and continued
  use for at least 25 years in the customary diet of a significant number of people, prior to
  the Art. 14 notification.
* Art. 3(2)(c): traditional food from a third country: novel food other than under points (i),
  (iii), (vii), (viii), (ix) and (x), derived from primary production, with a history of safe
  food use in a third country.
* Art. 3(2)(e): valid application or notification (in scope, with the required information).
* Art. 3(2)(f): engineered nanomaterial (intentionally produced, a dimension of the order of
  100 nm or less, nanoscale functional parts, or larger structures retaining nanoscale
  properties).
* Art. 6(2): only authorised novel foods in the Union list may be placed on the market, in
  accordance with the conditions of use and labelling requirements.
* Art. 7: the three conditions for authorisation.
* Art. 8: Union list established by 1 January 2018.
* Art. 9(3): the entry in the Union list (only the data used here: date, applicant, protection).
* Art. 10(2): the contents (a) to (g) of an application.
* Art. 11(1): forwarding to the Authority not later than one month after the validity check;
  opinion within nine months of receipt of a valid application. Art. 11(4): extension by the
  additional period unless the Commission objects within eight working days; Art. 11(6):
  information submitted on the applicant's own initiative does not extend the period.
* Art. 12(1): Commission draft within seven months of publication of the opinion; Art. 12(2):
  from receipt of the valid application where no opinion was requested.
* Art. 14: the notification and its contents (a) to (f).
* Art. 15(1): forwarding within one month of the validity check; Art. 15(2): duly reasoned
  safety objections within four months of forwarding; Art. 15(4): authorisation without delay
  if none; Art. 15(5): no authorisation if any, and the Art. 16 application is open.
* Art. 16: application after objections.
* Art. 17(1), (4), (6): opinion within six months, with the same extension rules as Art. 11.
* Art. 18(1): Commission draft within three months of publication of the opinion.
* Art. 21(1): extension of the Art. 12 and 18 periods for risk management information (in
  days).
* Art. 22: ad hoc extension of the periods of Arts. 11(1), 12(1), (2), 17(1) and 18(1).
* Art. 26(1), (2), (3): data protection for five years from authorisation, its three
  conditions, the agreement of the initial applicant, none for traditional foods.
* Art. 27(1)(d), (e), (2): exclusivity of the initial applicant during protection, the end date,
  no renewed protection.
* Art. 28(3) to (5): the stay for a parallel health claim; time stops and runs afresh from
  resumption; protection not longer than that under Art. 21 of Regulation 1924/2006.
* Art. 34: Regulation 258/97 repealed from 1 January 2018.
* Art. 35(2): foods outside Regulation 258/97 lawfully on the market by 1 January 2018 may stay
  until the decision, if the application or notification was submitted by 2 January 2020.
* Art. 36: entry into force on the twentieth day after publication (31 December 2015),
  application from 1 January 2018, earlier dates for Arts. 4(4), 8, 13, 20, 23(8), 30, 35(3),
  5, 31 and 32.

Case law (operative parts read on CELLAR):
* C-141/22 TLL The Longevity Labs (25 May 2023): under Art. 3(2)(a)(iv), sprouted buckwheat
  flour with a high spermidine content, not used to a significant degree before 15 May 1997, is
  a novel food, since it is obtained from a plant, its safety is not confirmed by compositional
  data and at least 25 years of continued use in the customary diet of a significant number of
  people in a Member State, and in any event it is not obtained by propagating practices. The
  Court transposes the Art. 3(2)(b) definition to "history of safe food use within the Union"
  (paragraph 118); here `SafeUseHistory` serves both. Here: `c141_22`.
* C-526/19 Entoma (1 October 2020): under Regulation 258/97, whole animals consumed as such,
  including whole insects, were outside its scope; the Court notes (paragraph 121) that
  Regulation 2015/2283 expressly covers whole animals, including whole insects. Here:
  `whole_insects_novel`.

Assumptions:
* "Used for human consumption to a significant degree within the Union" is an input: the date
  from which it was so used anywhere in what is now the Union (`significantUnionUseFrom`).
  Use in a Member State before its accession counts; the flag `useOnlyBeforeAccession` is
  carried to prove that it is irrelevant.
* "Traditional" propagating or breeding practices are read as those used for food production in
  the Union before 15 May 1997; a practice either was or was not so used.
* Point (ix): "as referred to in point (a)(vii)" is read as requiring the significant changes
  of point (vii) as well as a new production process.
* Point (x): use exclusively in food supplements before 15 May 1997 is an input independent of
  significant use (supplement use alone is not significant use as a food).
* Art. 3(2)(c): a food that falls under any of points (i), (iii), (vii), (viii), (ix) or (x) is
  not a traditional food, even if it also falls under another point.
* History of safe food use: the 25 years of continued use are counted with Reg 1182/71
  (Art. 3(2)(c)) and must have run by the reference date (the notification for Art. 3(2)(b),
  the date of assessment for the Union history, after C-141/22).
* Art. 3(2)(f): "of the order of 100 nm or less" is read as at most 100 nm.
* Time limits are counted with Reg 1182/71 (`periodEnd`). An extension of k days (Arts. 11(4),
  17(4), 21, 22) is added to the end of the period and moved to the next working day.
* Art. 11(4): an objection by the Commission on or before the eighth working day after it was
  informed prevents the extension; holidays are the Commission's.
* Art. 26(1): protection runs until the end of the fifth anniversary of the authorisation
  (Reg 1182/71 Art. 3(2)(c), without the working-day extension, since it is not a time limit
  for an act).
* Art. 35(2): the date in the implementing rules is taken to be the outer limit, 2 January 2020,
  inclusive.

Not modelled: Art. 4 (consultation on status), Art. 5 (implementing acts on status), Art. 9(1),
(2), Art. 10(1), (3) to (7), Art. 11(2), Arts. 13 and 20 (implementing acts), Art. 17(2),
Art. 18(2), (3), Art. 19, Art. 21(2), Art. 23 (confidentiality), Arts. 24, 25 (post-market
monitoring and information), Art. 28(1), (2), (6), Art. 29 (penalties), Arts. 30 to 32
(committee, delegated acts), Art. 33 (amendments to Regulation 1169/2011), Art. 35(1), (3). The
safety, labelling and nutritional findings of Arts. 7, 11(2) and 17(2) are Boolean inputs.
-/

namespace EuLaw.Food.NovelFoods

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 3(2)(a): the cut-off date -/

/-- Art. 3(2)(a): the cut-off date, 15 May 1997. -/
def cutoff : Date := ⟨1997, 5, 15⟩

/-- Art. 3(2)(a): "before 15 May 1997": a first use dated strictly before the cut-off. `none`
    means never used. -/
def usedBeforeCutoff : Option Date → Bool
  | some d => decide (d < cutoff)
  | none => false

/-- Art. 3(2)(a): a use on 14 May 1997 is before the cut-off. -/
theorem cutoff_day_before : usedBeforeCutoff (some ⟨1997, 5, 14⟩) = true := by decide

/-- Art. 3(2)(a): a use starting on 15 May 1997 itself is not "before 15 May 1997". -/
theorem cutoff_day_itself : usedBeforeCutoff (some cutoff) = false := by decide

/-- Art. 3(2)(a): an earlier first use is also before the cut-off. -/
theorem usedBeforeCutoff_antitone {d e : Date} (h : d ≤ e)
    (he : usedBeforeCutoff (some e) = true) : usedBeforeCutoff (some d) = true := by
  simp only [usedBeforeCutoff, decide_eq_true_eq] at he ⊢
  have h' : d.toDays ≤ e.toDays := h
  have he' : e.toDays < cutoff.toDays := he
  show d.toDays < cutoff.toDays
  omega

/-! ## Art. 3(2)(b): history of safe food use -/

/-- Art. 3(2)(b) (and Art. 3(2)(a)(iv), (v) read with C-141/22): the facts of a history of
    safe food use, in a third country or within the Union. -/
structure SafeUseHistory where
  /-- Art. 3(2)(b): safety confirmed with compositional data. -/
  compositionalData : Bool := false
  /-- Art. 3(2)(b): in the customary diet of a significant number of people. -/
  significantNumberOfPeople : Bool := false
  /-- Art. 3(2)(b): start of continued use (`none` if no continued use). -/
  continuedUseSince : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 3(2)(b): continued use for at least 25 years by the reference date, counted with
    Reg 1182/71 Art. 3(2)(c). -/
def usedFor25YearsBy : Option Date → Date → Bool
  | some s, asOf => decide ((Period.years 25).lastDay s ≤ asOf.toDays)
  | none, _ => false

/-- Art. 3(2)(b): the history of safe food use holds at the reference date. -/
def SafeUseHistory.holds (h : SafeUseHistory) (asOf : Date) : Bool :=
  h.compositionalData && h.significantNumberOfPeople && usedFor25YearsBy h.continuedUseSince asOf

/-- Helper for Art. 3(2)(b): a history that holds at a date holds at every later date. -/
theorem SafeUseHistory.holds_mono (h : SafeUseHistory) {a b : Date} (hab : a ≤ b)
    (ha : h.holds a = true) : h.holds b = true := by
  have hab' : a.toDays ≤ b.toDays := hab
  cases hs : h.continuedUseSince with
  | none => simp [SafeUseHistory.holds, hs, usedFor25YearsBy] at ha
  | some s =>
    simp only [SafeUseHistory.holds, hs, usedFor25YearsBy, Bool.and_eq_true,
      decide_eq_true_eq] at ha ⊢
    exact ⟨ha.1, Nat.le_trans ha.2 hab'⟩

/-- Art. 3(2)(b): 24 years of use are not enough, 25 are. -/
theorem history_25_years :
    usedFor25YearsBy (some ⟨1990, 6, 1⟩) ⟨2015, 5, 31⟩ = false ∧
    usedFor25YearsBy (some ⟨1990, 6, 1⟩) ⟨2015, 6, 1⟩ = true := by decide

/-! ## Art. 3(2)(f): engineered nanomaterial -/

/-- Art. 3(2)(f): the facts of a material. -/
structure Nanomaterial where
  /-- Intentionally produced. -/
  intentionallyProduced : Bool
  /-- Smallest dimension, in nanometres. -/
  minDimensionNm : Nat
  /-- Composed of discrete functional parts, internally or at the surface, many of which have
      a dimension of the order of 100 nm or less. -/
  nanoFunctionalParts : Bool := false
  /-- A structure, agglomerate or aggregate above the order of 100 nm that retains properties
      characteristic of the nanoscale (large specific surface area or specific physico-chemical
      properties). -/
  retainsNanoscaleProperties : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(2)(f): engineered nanomaterial. -/
def Nanomaterial.engineered (n : Nanomaterial) : Bool :=
  n.intentionallyProduced &&
    (decide (n.minDimensionNm ≤ 100) || n.nanoFunctionalParts || n.retainsNanoscaleProperties)

/-- Art. 3(2)(f): a natural (not intentionally produced) nanomaterial is never engineered. -/
theorem natural_not_engineered (n : Nanomaterial) (h : n.intentionallyProduced = false) :
    n.engineered = false := by
  simp [Nanomaterial.engineered, h]

/-! ## Art. 3(2)(a): the facts and the ten categories -/

/-- Art. 3(2)(a)(iv): how the plant or variety was obtained. -/
structure Propagation where
  /-- A propagating practice (reproduction of new plants). After C-141/22, a production process
      such as cultivating seedlings in a spermidine solution is not one. -/
  isPropagatingPractice : Bool := true
  /-- First use of the practice for food production within the Union. -/
  firstUnionFoodUse : Option Date := none
  /-- Significant changes in composition or structure affecting nutritional value,
      metabolism or level of undesirable substances. -/
  significantChanges : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(2)(a)(vii): a production process applied to the food. -/
structure ProductionProcess where
  /-- First use of the process for food production within the Union. -/
  firstUnionFoodUse : Option Date
  /-- Significant changes in composition or structure affecting nutritional value,
      metabolism or level of undesirable substances. -/
  significantChanges : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2)(a): the facts of a food relevant to the definition of novel food. -/
structure FoodFacts where
  /-- Art. 3(2)(a): date from which the food was used for human consumption to a significant
      degree within the Union (`none`: never). -/
  significantUnionUseFrom : Option Date := none
  /-- Art. 3(2)(a): that use was only in a Member State before its accession (irrelevant). -/
  useOnlyBeforeAccession : Bool := false
  /-- Point (i): new or intentionally modified molecular structure. -/
  modifiedStructure : Bool := false
  /-- Point (i): first use of that structure as, or in, a food within the Union. -/
  structureFirstUnionFoodUse : Option Date := none
  /-- Point (ii): consisting of, isolated from or produced from microorganisms, fungi or algae. -/
  fromMicroFungiAlgae : Bool := false
  /-- Point (iii): from material of mineral origin. -/
  fromMineral : Bool := false
  /-- Point (iv): from plants or their parts. -/
  fromPlant : Bool := false
  /-- Point (iv): history of safe food use within the Union. -/
  unionHistory : SafeUseHistory := {}
  /-- Point (iv): how the plant or variety was obtained. -/
  propagation : Propagation := {}
  /-- Point (v): from animals or their parts (whole animals included). -/
  fromAnimal : Bool := false
  /-- Point (v): first use of the breeding practice for food production within the Union. -/
  breedingFirstUnionFoodUse : Option Date := none
  /-- Point (vi): from cell or tissue culture. -/
  fromCellCulture : Bool := false
  /-- Point (vii): a production process other than those in conventional use, if any. -/
  process : Option ProductionProcess := none
  /-- Points (viii), (ix): a nanomaterial in the food, if any. -/
  nano : Option Nanomaterial := none
  /-- Point (viii): the food consists of that material (not merely contains it). -/
  consistsOfNano : Bool := false
  /-- Point (ix): a vitamin, mineral or other substance used under Directive 2002/46/EC,
      Regulation 1925/2006 or Regulation 609/2013. -/
  vitaminMineralUse : Bool := false
  /-- Point (x): used exclusively in food supplements within the Union before 15 May 1997. -/
  onlySupplementsBeforeCutoff : Bool := false
  /-- Point (x): intended for foods other than food supplements. -/
  intendedForOtherFoods : Bool := false
  /-- Art. 3(2)(c): derived from primary production (Art. 3(17) of Regulation 178/2002). -/
  primaryProduction : Bool := false
  /-- Art. 3(2)(b): history of safe food use in a third country. -/
  thirdCountryHistory : SafeUseHistory := {}
  deriving DecidableEq, Repr

/-- Art. 3(2)(a)(i) to (x): the ten categories. -/
inductive Category where
  /-- (i) new or intentionally modified molecular structure. -/
  | newStructure
  /-- (ii) microorganisms, fungi or algae. -/
  | microFungiAlgae
  /-- (iii) material of mineral origin. -/
  | mineral
  /-- (iv) plants or their parts. -/
  | plant
  /-- (v) animals or their parts. -/
  | animal
  /-- (vi) cell or tissue culture. -/
  | cellCulture
  /-- (vii) new production process with significant changes. -/
  | newProcess
  /-- (viii) engineered nanomaterials. -/
  | nanomaterial
  /-- (ix) vitamins, minerals and other substances. -/
  | vitaminsMinerals
  /-- (x) food used exclusively in food supplements before 15 May 1997. -/
  | supplementsOnly
  deriving DecidableEq, Repr

/-- Art. 3(2)(a): the list of all ten categories. -/
def allCategories : List Category :=
  [.newStructure, .microFungiAlgae, .mineral, .plant, .animal, .cellCulture, .newProcess,
   .nanomaterial, .vitaminsMinerals, .supplementsOnly]

/-- Art. 3(2)(a): the list is complete. -/
theorem mem_allCategories (c : Category) : c ∈ allCategories := by
  cases c <;> decide

/-- Art. 3(2)(a)(iv): the exception for plant food: history of safe food use within the Union,
    and a plant obtained by a propagating practice used before 15 May 1997, or by a later one
    without significant changes. -/
def plantException (f : FoodFacts) (asOf : Date) : Bool :=
  f.unionHistory.holds asOf && f.propagation.isPropagatingPractice &&
    (usedBeforeCutoff f.propagation.firstUnionFoodUse || !f.propagation.significantChanges)

/-- Art. 3(2)(a)(v): the exception for animal food: traditional breeding used before
    15 May 1997 and a history of safe food use within the Union. -/
def animalException (f : FoodFacts) (asOf : Date) : Bool :=
  usedBeforeCutoff f.breedingFirstUnionFoodUse && f.unionHistory.holds asOf

/-- Art. 3(2)(a)(vii): a production process not used before 15 May 1997 that gives rise to
    significant changes. -/
def newProcessApplied (f : FoodFacts) : Bool :=
  match f.process with
  | some p => !usedBeforeCutoff p.firstUnionFoodUse && p.significantChanges
  | none => false

/-- Art. 3(2)(a)(viii), (ix): the food contains an engineered nanomaterial. -/
def containsEngineeredNano (f : FoodFacts) : Bool :=
  match f.nano with
  | some n => n.engineered
  | none => false

/-- Art. 3(2)(a)(i) to (x): whether the food falls under a category, at the date of assessment
    (which matters only for the Union history in points (iv) and (v)). -/
def inCategory (f : FoodFacts) (asOf : Date) : Category → Bool
  | .newStructure => f.modifiedStructure && !usedBeforeCutoff f.structureFirstUnionFoodUse
  | .microFungiAlgae => f.fromMicroFungiAlgae
  | .mineral => f.fromMineral
  | .plant => f.fromPlant && !plantException f asOf
  | .animal => f.fromAnimal && !animalException f asOf
  | .cellCulture => f.fromCellCulture
  | .newProcess => newProcessApplied f
  | .nanomaterial => f.consistsOfNano && containsEngineeredNano f
  | .vitaminsMinerals => f.vitaminMineralUse && (newProcessApplied f || containsEngineeredNano f)
  | .supplementsOnly => f.onlySupplementsBeforeCutoff && f.intendedForOtherFoods

/-- Art. 3(2)(a): novel food: not used to a significant degree within the Union before
    15 May 1997 and in at least one category. -/
def isNovel (f : FoodFacts) (asOf : Date) : Bool :=
  !usedBeforeCutoff f.significantUnionUseFrom && allCategories.any (inCategory f asOf)

/-- Art. 3(2)(a): the decision procedure is equivalent to the text. -/
theorem isNovel_iff (f : FoodFacts) (asOf : Date) :
    isNovel f asOf = true ↔
      usedBeforeCutoff f.significantUnionUseFrom = false ∧ ∃ c, inCategory f asOf c = true := by
  simp only [isNovel, Bool.and_eq_true, Bool.not_eq_true', List.any_eq_true]
  constructor
  · rintro ⟨h1, c, _, hc⟩
    exact ⟨h1, c, hc⟩
  · rintro ⟨h1, c, hc⟩
    exact ⟨h1, c, mem_allCategories c, hc⟩

/-- Art. 3(2)(a): a food used to a significant degree before 15 May 1997 is never novel. -/
theorem used_before_not_novel (f : FoodFacts) (asOf : Date)
    (h : usedBeforeCutoff f.significantUnionUseFrom = true) : isNovel f asOf = false := by
  simp [isNovel, h]

/-- Art. 3(2)(a): a food in no category is not novel, however recent its use. -/
theorem no_category_not_novel (f : FoodFacts) (asOf : Date)
    (h : ∀ c, inCategory f asOf c = false) : isNovel f asOf = false := by
  cases hn : isNovel f asOf with
  | false => rfl
  | true =>
    obtain ⟨_, c, hc⟩ := (isNovel_iff f asOf).1 hn
    rw [h c] at hc
    exact absurd hc (by decide)

/-- Art. 3(2)(a): "irrespective of the dates of accession of Member States". -/
theorem accession_irrelevant (f : FoodFacts) (asOf : Date) (b : Bool) :
    isNovel { f with useOnlyBeforeAccession := b } asOf = isNovel f asOf := rfl

/-- Helper for Art. 3(2)(a)(iv): the plant exception, once met, stays met. -/
theorem plantException_mono (f : FoodFacts) {a b : Date} (hab : a ≤ b)
    (h : plantException f a = true) : plantException f b = true := by
  simp only [plantException, Bool.and_eq_true] at h ⊢
  exact ⟨⟨f.unionHistory.holds_mono hab h.1.1, h.1.2⟩, h.2⟩

/-- Helper for Art. 3(2)(a)(v): the animal exception, once met, stays met. -/
theorem animalException_mono (f : FoodFacts) {a b : Date} (hab : a ≤ b)
    (h : animalException f a = true) : animalException f b = true := by
  simp only [animalException, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, f.unionHistory.holds_mono hab h.2⟩

/-- Helper for Art. 3(2)(a): a category met at a later date was met at every earlier date. -/
theorem inCategory_antitone (f : FoodFacts) {a b : Date} (hab : a ≤ b) (c : Category)
    (h : inCategory f b c = true) : inCategory f a c = true := by
  cases c with
  | plant =>
    simp only [inCategory, Bool.and_eq_true, Bool.not_eq_true'] at h ⊢
    refine ⟨h.1, ?_⟩
    cases hp : plantException f a with
    | false => rfl
    | true => rw [plantException_mono f hab hp] at h; exact absurd h.2 (by decide)
  | animal =>
    simp only [inCategory, Bool.and_eq_true, Bool.not_eq_true'] at h ⊢
    refine ⟨h.1, ?_⟩
    cases hp : animalException f a with
    | false => rfl
    | true => rw [animalException_mono f hab hp] at h; exact absurd h.2 (by decide)
  | _ => exact h

/-- Art. 3(2)(a): novelty never appears with time; a food novel at a date was novel at every
    earlier date (only the Union history of points (iv) and (v) depends on time). -/
theorem isNovel_antitone (f : FoodFacts) {a b : Date} (hab : a ≤ b)
    (h : isNovel f b = true) : isNovel f a = true := by
  obtain ⟨h1, c, hc⟩ := (isNovel_iff f b).1 h
  exact (isNovel_iff f a).2 ⟨h1, c, inCategory_antitone f hab c hc⟩

/-- Art. 3(1) read with Art. 2 of Regulation 178/2002: a novel food must first be food. -/
def isNovelFood (s : GeneralFoodLaw.Substance) (f : FoodFacts) (asOf : Date) : Bool :=
  GeneralFoodLaw.isFood s && isNovel f asOf

/-- Art. 3(1): a plant before harvesting is not food, hence not a novel food. -/
theorem plant_before_harvest_not_novel (s : GeneralFoodLaw.Substance) (f : FoodFacts)
    (asOf : Date) (h : s.exclusion = some .plantBeforeHarvest) :
    isNovelFood s f asOf = false := by
  simp [isNovelFood, GeneralFoodLaw.isFood, h]

/-- Art. 3(2)(a)(iv), C-141/22: a plant food not used to a significant degree before
    15 May 1997 is novel if it lacks a Union history of safe food use or is not obtained by a
    propagating practice (a production process such as enrichment does not count). -/
theorem c141_22 (f : FoodFacts) (asOf : Date) (hp : f.fromPlant = true)
    (hu : usedBeforeCutoff f.significantUnionUseFrom = false)
    (h : f.unionHistory.holds asOf = false ∨ f.propagation.isPropagatingPractice = false) :
    isNovel f asOf = true := by
  refine (isNovel_iff f asOf).2 ⟨hu, .plant, ?_⟩
  rcases h with h | h <;> simp [inCategory, plantException, hp, h]

/-- Art. 3(2)(a)(v), C-526/19 paragraph 121: food consisting of whole animals, such as whole
    insects, falls under point (v) unless the breeding exception applies. -/
theorem whole_insects_novel (f : FoodFacts) (asOf : Date) (ha : f.fromAnimal = true)
    (hu : usedBeforeCutoff f.significantUnionUseFrom = false)
    (hb : usedBeforeCutoff f.breedingFirstUnionFoodUse = false) :
    isNovel f asOf = true :=
  (isNovel_iff f asOf).2 ⟨hu, .animal, by simp [inCategory, animalException, ha, hb]⟩

/-- Art. 3(2)(a)(iv): counterexample: being from a plant is not enough; with a Union history and
    a traditional propagating practice, the plant food is not novel. -/
theorem plant_with_history_not_novel :
    isNovel { fromPlant := true,
              unionHistory := { compositionalData := true, significantNumberOfPeople := true,
                                continuedUseSince := some ⟨1990, 1, 1⟩ },
              propagation := { firstUnionFoodUse := some ⟨1950, 1, 1⟩ } } ⟨2026, 1, 1⟩
      = false := by decide

/-! ## Art. 3(2)(c): traditional food from a third country -/

/-- Art. 3(2)(c): the food falls under none of points (i), (iii), (vii), (viii), (ix), (x). -/
def notExcludedFromTraditional (f : FoodFacts) (asOf : Date) : Bool :=
  !inCategory f asOf .newStructure && !inCategory f asOf .mineral &&
    !inCategory f asOf .newProcess && !inCategory f asOf .nanomaterial &&
    !inCategory f asOf .vitaminsMinerals && !inCategory f asOf .supplementsOnly

/-- Art. 3(2)(b), (c): traditional food from a third country, judged at the notification date. -/
def isTraditional (f : FoodFacts) (notification : Date) : Bool :=
  isNovel f notification && notExcludedFromTraditional f notification && f.primaryProduction &&
    f.thirdCountryHistory.holds notification

/-- Art. 3(2)(c): a traditional food is a novel food. -/
theorem traditional_isNovel (f : FoodFacts) (d : Date) (h : isTraditional f d = true) :
    isNovel f d = true := by
  simp only [isTraditional, Bool.and_eq_true] at h
  exact h.1.1.1

/-- Art. 3(2)(c): a traditional food is novel under point (ii), (iv), (v) or (vi). -/
theorem traditional_categories (f : FoodFacts) (d : Date) (h : isTraditional f d = true) :
    inCategory f d .microFungiAlgae = true ∨ inCategory f d .plant = true ∨
      inCategory f d .animal = true ∨ inCategory f d .cellCulture = true := by
  have hn := traditional_isNovel f d h
  obtain ⟨_, c, hc⟩ := (isNovel_iff f d).1 hn
  simp only [isTraditional, notExcludedFromTraditional, Bool.and_eq_true,
    Bool.not_eq_true'] at h
  cases c with
  | microFungiAlgae => exact Or.inl hc
  | plant => exact Or.inr (Or.inl hc)
  | animal => exact Or.inr (Or.inr (Or.inl hc))
  | cellCulture => exact Or.inr (Or.inr (Or.inr hc))
  | newStructure => rw [h.1.1.2.1.1.1.1.1] at hc; exact absurd hc (by decide)
  | mineral => rw [h.1.1.2.1.1.1.1.2] at hc; exact absurd hc (by decide)
  | newProcess => rw [h.1.1.2.1.1.1.2] at hc; exact absurd hc (by decide)
  | nanomaterial => rw [h.1.1.2.1.1.2] at hc; exact absurd hc (by decide)
  | vitaminsMinerals => rw [h.1.1.2.1.2] at hc; exact absurd hc (by decide)
  | supplementsOnly => rw [h.1.1.2.2] at hc; exact absurd hc (by decide)

/-- Art. 3(2)(b), (c): without 25 years of use before the notification, no traditional food. -/
theorem traditional_needs_history (f : FoodFacts) (d : Date)
    (h : f.thirdCountryHistory.holds d = false) : isTraditional f d = false := by
  simp [isTraditional, h]

/-! ## Art. 2: scope -/

/-- Art. 2(2)(b): the use made of the food. -/
inductive Use where
  /-- Used as a food (in scope). -/
  | asFood
  /-- (i) food enzyme under Regulation 1332/2008. -/
  | foodEnzyme
  /-- (ii) food additive under Regulation 1333/2008. -/
  | foodAdditive
  /-- (iii) food flavouring under Regulation 1334/2008. -/
  | flavouring
  /-- (iv) extraction solvent under Directive 2009/32/EC. -/
  | extractionSolvent
  deriving DecidableEq, Repr

/-- Art. 2: the facts relevant to scope. -/
structure ScopeFacts where
  /-- Art. 2(2)(a): genetically modified food under Regulation 1829/2003. -/
  gmFood : Bool := false
  /-- Art. 2(2)(b): the use in question. -/
  use : Use := .asFood
  deriving DecidableEq, Repr

/-- Arts. 1 and 2: the Regulation applies to the placing of novel foods on the market, except GM
    foods and foods "when and in so far as" used as enzymes, additives, flavourings or
    extraction solvents. -/
def inScope (s : ScopeFacts) : Bool := !s.gmFood && s.use == .asFood

/-- Art. 2(2)(b): "in so far as": the same food is out of scope as an additive and in scope as
    a food. -/
theorem in_so_far_as : inScope { use := .foodAdditive } = false ∧ inScope {} = true := by
  decide

/-! ## Arts. 6, 7, 26 to 28, 35: the Union list and placing on the market -/

/-- Art. 7: the facts of the assessment. -/
structure Assessment where
  /-- (a) no safety risk to human health on the available scientific evidence. -/
  noSafetyRisk : Bool
  /-- (b) intended use not misleading. -/
  notMisleading : Bool
  /-- (c) intended to replace another food. -/
  replacesOtherFood : Bool := false
  /-- (c) normal consumption nutritionally disadvantageous compared with the replaced food. -/
  nutritionallyDisadvantageous : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7: the conditions for inclusion in the Union list. -/
def meetsArt7 (a : Assessment) : Bool :=
  a.noSafetyRisk && a.notMisleading && (!a.replacesOtherFood || !a.nutritionallyDisadvantageous)

/-- Art. 7(a): a food with a safety risk is never authorised. -/
theorem safety_risk_no_authorisation (a : Assessment) (h : a.noSafetyRisk = false) :
    meetsArt7 a = false := by
  simp [meetsArt7, h]

/-- Art. 26(1), (2), (3), Art. 27(2): a request for data protection. -/
structure DataClaim where
  /-- Art. 26(1): requested by the applicant. -/
  requested : Bool
  /-- Art. 26(1): supported by appropriate and verifiable information in the application. -/
  verifiable : Bool
  /-- Art. 26(2)(a): designated as proprietary when the first application was made. -/
  designatedProprietary : Bool
  /-- Art. 26(2)(b): exclusive right of reference at that time. -/
  exclusiveRight : Bool
  /-- Art. 26(2)(c): the food could not have been assessed and authorised without the data. -/
  necessary : Bool
  /-- Art. 26(3): the application concerns a traditional food from a third country. -/
  traditional : Bool := false
  /-- Art. 27(2): the data are or were already protected. -/
  previouslyProtected : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 26 and 27(2): whether the Commission grants data protection. -/
def grantsProtection (c : DataClaim) : Bool :=
  c.requested && c.verifiable && c.designatedProprietary && c.exclusiveRight && c.necessary &&
    !c.traditional && !c.previouslyProtected

/-- Art. 26(3): no data protection for traditional foods from third countries. -/
theorem traditional_no_protection (c : DataClaim) (h : c.traditional = true) :
    grantsProtection c = false := by
  simp [grantsProtection, h]

/-- Art. 27(2): no renewed protection. -/
theorem no_renewed_protection (c : DataClaim) (h : c.previouslyProtected = true) :
    grantsProtection c = false := by
  simp [grantsProtection, h]

/-- Art. 9(3), Art. 27(1): an entry in the Union list. -/
structure Entry where
  /-- Art. 27(1)(a): the date of inclusion (authorisation). -/
  includedOn : Date
  /-- Art. 27(1)(c): the initial applicant (an operator identifier). -/
  applicant : Nat
  /-- Art. 27(1)(b): inclusion based on data protected under Art. 26. -/
  dataProtected : Bool := false
  /-- Art. 28(5): end of the data protection granted under Art. 21 of Regulation 1924/2006
      for a parallel health claim, if any. -/
  healthClaimProtectionEnd : Option Date := none
  /-- Art. 27(1)(d): operators authorised without reference to the protected data or with the
      agreement of the initial applicant. -/
  otherAuthorised : List Nat := []
  deriving DecidableEq, Repr

/-- Arts. 26(1), 27(1)(e), 28(5): the last day of data protection: five years from
    authorisation, but not beyond the health claim protection. -/
def Entry.protectionLastDay (e : Entry) : Nat :=
  let base := (Period.years 5).lastDay e.includedOn
  match e.healthClaimProtectionEnd with
  | some h => min base h.toDays
  | none => base

/-- Art. 26(1): the data are protected on the given day. -/
def Entry.underProtection (e : Entry) (d : Date) : Bool :=
  e.dataProtected && decide (d.toDays ≤ e.protectionLastDay)

/-- Art. 26(1): protection never exceeds five years from authorisation. -/
theorem protection_at_most_five_years (e : Entry) (d : Date) (h : e.underProtection d = true) :
    d.toDays ≤ (e.includedOn.addMonths 60).toDays := by
  simp only [Entry.underProtection, Bool.and_eq_true, decide_eq_true_eq] at h
  have hb : e.protectionLastDay ≤ (e.includedOn.addMonths 60).toDays := by
    unfold Entry.protectionLastDay
    cases e.healthClaimProtectionEnd with
    | none => exact Nat.le_refl _
    | some x => exact Nat.min_le_left _ _
  exact Nat.le_trans h.2 hb

/-- Arts. 6(2), 27(1)(d): an operator may place the listed food on the market at a date, in
    accordance with the conditions of use and labelling. -/
def Entry.mayPlace (e : Entry) (op : Nat) (d : Date) (conditionsMet : Bool) : Bool :=
  conditionsMet && (!e.underProtection d || op == e.applicant || e.otherAuthorised.contains op)

/-- Art. 27(1)(d): the initial applicant may always place the food, if the conditions are met. -/
theorem applicant_may_place (e : Entry) (d : Date) :
    e.mayPlace e.applicant d true = true := by
  simp [Entry.mayPlace]

/-- Art. 26(1): once protection has expired, anyone may place the food. -/
theorem after_protection_anyone (e : Entry) (op : Nat) (d : Date)
    (h : e.protectionLastDay < d.toDays) : e.mayPlace op d true = true := by
  have : decide (d.toDays ≤ e.protectionLastDay) = false := by
    simp only [decide_eq_false_iff_not]; omega
  simp [Entry.mayPlace, Entry.underProtection, this]

/-- Art. 34: Regulation 258/97 is repealed from 1 January 2018. -/
def repealDate : Date := ⟨2018, 1, 1⟩

/-- Art. 35(2): latest date for the application or notification, 2 January 2020. -/
def transitionalDeadline : Date := ⟨2020, 1, 2⟩

/-- Art. 35(2): the transitional facts. -/
structure Transitional where
  /-- Not within the scope of Regulation 258/97 and lawfully on the market by 1 January 2018. -/
  eligible : Bool
  /-- Date of the application (Arts. 10 to 12) or notification (Arts. 14 to 19). -/
  submittedOn : Option Date
  /-- Date of the decision, if taken. -/
  decidedOn : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 35(2): the food may continue to be placed on the market at the date. -/
def Transitional.covers (t : Transitional) (d : Date) : Bool :=
  t.eligible &&
    (match t.submittedOn with
     | some s => decide (s ≤ transitionalDeadline)
     | none => false) &&
    (match t.decidedOn with
     | some dec => decide (d < dec)
     | none => true)

/-- Art. 35(2): an application submitted after 2 January 2020 gives no transitional cover. -/
theorem late_application_no_cover (t : Transitional) (s d : Date)
    (hs : t.submittedOn = some s) (hl : transitionalDeadline < s) : t.covers d = false := by
  have : decide (s ≤ transitionalDeadline) = false := by
    simp only [decide_eq_false_iff_not]
    have hl' : transitionalDeadline.toDays < s.toDays := hl
    intro h'
    have h'' : s.toDays ≤ transitionalDeadline.toDays := h'
    omega
  simp [Transitional.covers, hs, this]

/-- Art. 6(2) with Arts. 2, 3 and 35(2): the market facts. -/
structure MarketFacts where
  /-- Art. 2: scope. -/
  scope : ScopeFacts := {}
  /-- Art. 3(2)(a): the food is novel. -/
  novel : Bool
  /-- Art. 6(1): the Union list entry, if any. -/
  entry : Option Entry := none
  /-- Art. 6(2): the conditions of use and labelling requirements are met. -/
  conditionsMet : Bool := true
  /-- Art. 35(2): transitional facts, if any. -/
  transitional : Option Transitional := none
  deriving DecidableEq, Repr

/-- Art. 6(2): whether operator `op` may place the food on the market at date `d`. -/
def mayBePlaced (m : MarketFacts) (op : Nat) (d : Date) : Bool :=
  !inScope m.scope || !m.novel ||
    (match m.entry with
     | some e => e.mayPlace op d m.conditionsMet
     | none => false) ||
    (match m.transitional with
     | some t => t.covers d
     | none => false)

/-- Art. 6(2): an unlisted novel food in scope without transitional cover may not be placed. -/
theorem unlisted_novel_banned (m : MarketFacts) (op : Nat) (d : Date)
    (hs : inScope m.scope = true) (hn : m.novel = true) (he : m.entry = none)
    (ht : m.transitional = none) : mayBePlaced m op d = false := by
  simp [mayBePlaced, hs, hn, he, ht]

/-! ## Arts. 10 to 12, 14 to 18, 21, 22, 28: time limits -/

/-- Helper for Arts. 11, 12, 17, 18: a later month count gives a later date. -/
theorem addMonths_key_le_of_le (d : Date) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).key ≤ (d.addMonths b).key := by
  rcases Nat.eq_or_lt_of_le h with rfl | hlt
  · exact Nat.le_refl _
  · have ha := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
    have hm : min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
        ((d.year * 12 + (d.month - 1) + a) % 12 + 1)) ≤ 31 :=
      Nat.le_trans (Nat.min_le_right _ _) ha
    simp only [Date.addMonths, Date.key]
    omega

/-- Helper for Arts. 11, 12, 17, 18: a longer period in months ends no earlier. -/
theorem periodEnd_months_mono (hol : List Date) {d : Date} (hd : d.Valid) {a b : Nat}
    (hab : a ≤ b) : periodEnd hol d (.months a) ≤ periodEnd hol d (.months b) := by
  have h1 : (Period.months a).lastDay d ≤ (Period.months b).lastDay d :=
    Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
      (addMonths_key_le_of_le d hab)
  have h2 := nextWorkingDay_mono hol h1
  unfold periodEnd
  by_cases ha : a ≥ 1
  · have hb : b ≥ 1 := Nat.le_trans ha hab
    simp only [Period.twoDaysOrMore, ha, hb, decide_true, ↓reduceIte]
    exact Nat.max_le.mpr ⟨Nat.le_trans h2 (Nat.le_max_left _ _), Nat.le_max_right _ _⟩
  · have ha' : decide (a ≥ 1) = false := by simp only [decide_eq_false_iff_not]; exact ha
    by_cases hb : b ≥ 1
    · simp only [Period.twoDaysOrMore, ha', hb, decide_true, Bool.false_eq_true, ↓reduceIte]
      exact Nat.le_trans h2 (Nat.le_max_left _ _)
    · have hb' : decide (b ≥ 1) = false := by simp only [decide_eq_false_iff_not]; exact hb
      simp only [Period.twoDaysOrMore, ha', hb', Bool.false_eq_true, ↓reduceIte]
      exact h2

/-- Arts. 11(4), 17(4), 21(1), 22: a period extended by `k` days, the new end moved to the next
    working day. -/
def extendBy (hol : List Date) (base k : Nat) : Nat :=
  if k = 0 then base else nextWorkingDay hol (base + k)

/-- Arts. 11(4), 17(4), 21(1), 22: an extension never shortens a period. -/
theorem le_extendBy (hol : List Date) (base k : Nat) : base ≤ extendBy hol base k := by
  unfold extendBy
  split
  · exact Nat.le_refl _
  · have := le_nextWorkingDay hol (base + k)
    omega

/-- Arts. 11(4), 17(4): an extension requested by the Authority. -/
structure Extension where
  /-- The additional period specified by the Authority, in days. -/
  days : Nat
  /-- The day the Commission was informed. -/
  informedOn : Date
  /-- The day the Commission objected, if it did. -/
  objectedOn : Option Date := none
  deriving DecidableEq, Repr

/-- Arts. 11(4), 17(4): the extension takes effect unless the Commission objects within eight
    working days of being informed. -/
def Extension.effective (hol : List Date) (x : Extension) : Bool :=
  match x.objectedOn with
  | some o =>
    decide (Institutions.AccessToDocuments.addWorkingDays hol x.informedOn.toDays 8 < o.toDays)
  | none => true

/-- Arts. 11(4), 17(4): the days by which the period is extended. -/
def Extension.extraDays (hol : List Date) : Option Extension → Nat
  | some x => if x.effective hol then x.days else 0
  | none => 0

/-- Arts. 11(1), 17(1): the opinion period runs from receipt of the valid application, `months`
    long, extended under Arts. 11(4), 17(4) and 22. Additional information sent on the
    applicant's own initiative (Arts. 11(6), 17(6)) does not extend it. -/
def opinionDeadline (hol : List Date) (months : Nat) (receipt : Date) (ext : Option Extension)
    (adHocDays : Nat := 0) : Nat :=
  extendBy hol (periodEnd hol receipt (.months months)) (Extension.extraDays hol ext + adHocDays)

/-- Art. 11(1): the Authority's opinion within nine months. -/
def efsaDeadline (hol : List Date) (receipt : Date) (ext : Option Extension := none)
    (adHocDays : Nat := 0) : Nat :=
  opinionDeadline hol 9 receipt ext adHocDays

/-- Art. 17(1): the Authority's opinion on a traditional food within six months. -/
def traditionalEfsaDeadline (hol : List Date) (receipt : Date) (ext : Option Extension := none)
    (adHocDays : Nat := 0) : Nat :=
  opinionDeadline hol 6 receipt ext adHocDays

/-- Arts. 11(1), 15(1): forwarding not later than one month after the validity check. -/
def forwardDeadline (hol : List Date) (verified : Date) : Nat :=
  periodEnd hol verified (.months 1)

/-- Art. 12: what starts the Commission's seven-month period. -/
inductive DraftStart where
  /-- Art. 12(1): publication of the Authority's opinion. -/
  | opinionPublished (d : Date)
  /-- Art. 12(2): receipt of the valid application, where no opinion was requested. -/
  | validApplicationReceived (d : Date)
  deriving DecidableEq, Repr

/-- Art. 12: the date that starts the period. -/
def DraftStart.date : DraftStart → Date
  | .opinionPublished d => d
  | .validApplicationReceived d => d

/-- Art. 28(4): the date that starts the period: the resumption after a stay, if any, since time
    runs afresh from the beginning. -/
def effectiveStart (start : Date) (resumedOn : Option Date) : Date :=
  match resumedOn with
  | some r => r
  | none => start

/-- Art. 12(1), (2), Art. 21(1), Art. 22, Art. 28(3), (4): the deadline for the Commission's
    draft implementing act. -/
def draftDeadline (hol : List Date) (s : DraftStart) (resumedOn : Option Date := none)
    (riskMgmtDays adHocDays : Nat := 0) : Nat :=
  extendBy hol (periodEnd hol (effectiveStart s.date resumedOn) (.months 7))
    (riskMgmtDays + adHocDays)

/-- Art. 18(1), Art. 21(1), Art. 22: the Commission's draft for a traditional food within three
    months of publication of the opinion. -/
def traditionalDraftDeadline (hol : List Date) (published : Date) (riskMgmtDays adHocDays : Nat := 0) :
    Nat :=
  extendBy hol (periodEnd hol published (.months 3)) (riskMgmtDays + adHocDays)

/-- Art. 11(1): the opinion deadline is at least nine months after receipt. -/
theorem nine_months_after_receipt (hol : List Date) (r : Date) (ext : Option Extension)
    (k : Nat) : (r.addMonths 9).toDays ≤ efsaDeadline hol r ext k :=
  Nat.le_trans (lastDay_le_periodEnd hol r (.months 9)) (le_extendBy hol _ _)

/-- Arts. 11(1), 17(1): without extension the opinion deadline is the plain period end. -/
theorem opinionDeadline_plain (hol : List Date) (months : Nat) (r : Date) :
    opinionDeadline hol months r none = periodEnd hol r (.months months) := by
  simp [opinionDeadline, Extension.extraDays, extendBy]

/-- Art. 12(1), 28: without stay or extension the draft deadline is the plain period end. -/
theorem draftDeadline_plain (hol : List Date) (s : DraftStart) (res : Option Date) :
    draftDeadline hol s res = periodEnd hol (effectiveStart s.date res) (.months 7) := by
  simp [draftDeadline, extendBy]

/-- Art. 11(4): an effective extension never brings the deadline forward. -/
theorem extension_not_earlier (hol : List Date) (r : Date) (x : Extension) :
    efsaDeadline hol r none ≤ efsaDeadline hol r (some x) := by
  show opinionDeadline hol 9 r none ≤ opinionDeadline hol 9 r (some x) 0
  rw [opinionDeadline_plain]
  exact le_extendBy hol _ _

/-- Art. 11(4): a Commission objection on the eighth working day blocks the extension. -/
theorem objection_blocks (hol : List Date) (x : Extension) (o : Date)
    (ho : x.objectedOn = some o)
    (h : o.toDays ≤ Institutions.AccessToDocuments.addWorkingDays hol x.informedOn.toDays 8) :
    x.effective hol = false := by
  simp only [Extension.effective, ho, decide_eq_false_iff_not]
  omega

/-- Arts. 11(1), 17(1): the traditional route gives the Authority less time (six against nine
    months). -/
theorem traditional_opinion_faster (hol : List Date) {r : Date} (hr : r.Valid) :
    traditionalEfsaDeadline hol r ≤ efsaDeadline hol r := by
  show opinionDeadline hol 6 r none ≤ opinionDeadline hol 9 r none
  rw [opinionDeadline_plain, opinionDeadline_plain]
  exact periodEnd_months_mono hol hr (by decide)

/-- Arts. 12(1), 18(1): the Commission has three months for a traditional food against seven. -/
theorem traditional_draft_faster (hol : List Date) {p : Date} (hp : p.Valid) :
    traditionalDraftDeadline hol p ≤ draftDeadline hol (.opinionPublished p) := by
  rw [draftDeadline_plain]
  simp only [traditionalDraftDeadline, DraftStart.date, effectiveStart, Nat.add_zero, extendBy,
    ↓reduceIte]
  exact periodEnd_months_mono hol hp (by decide)

/-- Art. 28(4): after a stay, the seven months run afresh, so the deadline is never earlier. -/
theorem stay_not_earlier (hol : List Date) {s r : Date} (hs : s.Valid) (hr : r.Valid)
    (h : s ≤ r) :
    draftDeadline hol (.opinionPublished s) ≤ draftDeadline hol (.opinionPublished s) (some r) := by
  rw [draftDeadline_plain, draftDeadline_plain]
  simp only [DraftStart.date, effectiveStart]
  exact periodEnd_mono hs hr h hol _

/-! ## Arts. 10(2), 14: contents; Arts. 15, 16: notification of a traditional food -/

/-- Art. 10(2)(a) to (g) and Art. 14(a) to (f): the items of an application or notification. -/
inductive Item where
  /-- Art. 10(2)(a), 14(a): name and address of the applicant. -/
  | applicant
  /-- Art. 10(2)(b), 14(b): name and description of the food. -/
  | description
  /-- Art. 10(2)(c): description of the production process. -/
  | productionProcess
  /-- Art. 10(2)(d), 14(c): detailed composition. -/
  | composition
  /-- Art. 10(2)(e): scientific evidence that there is no safety risk. -/
  | safetyEvidence
  /-- Art. 10(2)(f): analysis methods, where appropriate. -/
  | analysisMethods
  /-- Art. 10(2)(g), 14(f): conditions of use and labelling, or a justification. -/
  | conditionsAndLabelling
  /-- Art. 14(d): country or countries of origin. -/
  | countryOfOrigin
  /-- Art. 14(e): documented data on the history of safe food use in a third country. -/
  | historyData
  deriving DecidableEq, Repr

/-- Art. 10(2): the items required in an application (analysis methods only where
    appropriate). -/
def applicationItems (methodsAppropriate : Bool) : List Item :=
  [.applicant, .description, .productionProcess, .composition, .safetyEvidence] ++
    (if methodsAppropriate then [.analysisMethods] else []) ++ [.conditionsAndLabelling]

/-- Art. 14: the items required in a notification. -/
def notificationItems : List Item :=
  [.applicant, .description, .composition, .countryOfOrigin, .historyData,
   .conditionsAndLabelling]

/-- Art. 3(2)(e): valid: within scope and containing the required information. -/
def valid (inScope : Bool) (req items : List Item) : Bool :=
  inScope && req.all (fun i => items.contains i)

/-- Art. 3(2)(e), Art. 14(e): a notification without history data is not valid. -/
theorem notification_needs_history (given : List Item) (h : Item.historyData ∉ given) :
    valid true notificationItems given = false := by
  simp [valid, notificationItems, h]

/-- Art. 15(2): who may object. -/
inductive Objector where
  /-- A Member State. -/
  | memberState
  /-- The Authority. -/
  | authority
  deriving DecidableEq, Repr

/-- Art. 15(2): an objection to a notified traditional food. -/
structure Objection where
  /-- Art. 15(2): the objector. -/
  objector : Objector
  /-- Art. 15(2): the day the objection was submitted to the Commission. -/
  submittedOn : Date
  /-- Art. 15(2): a duly reasoned safety objection. -/
  dulyReasonedSafety : Bool := true
  deriving DecidableEq, Repr

/-- Art. 15(2): the objection period ends four months after forwarding. -/
def objectionDeadline (hol : List Date) (forwarded : Date) : Nat :=
  periodEnd hol forwarded (.months 4)

/-- Art. 15(2): a duly reasoned safety objection submitted within the four months. -/
def Objection.counts (hol : List Date) (forwarded : Date) (o : Objection) : Bool :=
  o.dulyReasonedSafety && decide (o.submittedOn.toDays ≤ objectionDeadline hol forwarded)

/-- Art. 15(4), (5): the notified traditional food is authorised if no objection counts. -/
def notificationAuthorised (hol : List Date) (forwarded : Date) (objs : List Objection) : Bool :=
  !objs.any (Objection.counts hol forwarded)

/-- Art. 15(5), Art. 16: the applicant may then submit an application. -/
def mayApplyUnderArt16 (hol : List Date) (forwarded : Date) (objs : List Objection) : Bool :=
  !notificationAuthorised hol forwarded objs

/-- Art. 15(2): the Authority publishes the notification when it objects. -/
def authorityMustPublish (hol : List Date) (forwarded : Date) (objs : List Objection) : Bool :=
  objs.any (fun o => o.objector == .authority && o.counts hol forwarded)

/-- Art. 15(4): without objections the traditional food is authorised. -/
theorem no_objection_authorised (hol : List Date) (fw : Date) :
    notificationAuthorised hol fw [] = true := rfl

/-- Art. 15(2): an objection after the four months does not count. -/
theorem late_objection_ignored (hol : List Date) (fw : Date) (o : Objection)
    (h : objectionDeadline hol fw < o.submittedOn.toDays) :
    notificationAuthorised hol fw [o] = true := by
  have : decide (o.submittedOn.toDays ≤ objectionDeadline hol fw) = false := by
    simp only [decide_eq_false_iff_not]; omega
  simp [notificationAuthorised, Objection.counts, this]

/-- Art. 15(5), Art. 16: one timely objection by any Member State blocks the authorisation and
    opens the application route. -/
theorem one_objection_blocks (hol : List Date) (fw : Date) (o : Objection) (objs : List Objection)
    (h : o.counts hol fw = true) :
    notificationAuthorised hol fw (o :: objs) = false ∧
      mayApplyUnderArt16 hol fw (o :: objs) = true := by
  simp [notificationAuthorised, mayApplyUnderArt16, List.any_cons, h]

/-- Art. 15(2): the objection period ends at least four months after forwarding. -/
theorem four_months_at_least (hol : List Date) (fw : Date) :
    (fw.addMonths 4).toDays ≤ objectionDeadline hol fw :=
  lastDay_le_periodEnd hol fw (.months 4)

/-! ## Art. 36 and the early dates -/

/-- Art. 36: publication in the Official Journal, 11 December 2015. -/
def published : Date := ⟨2015, 12, 11⟩

/-- Art. 36: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 36: entry into force on 31 December 2015. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2015, 12, 31⟩ := by decide

/-- Art. 36: general date of application, 1 January 2018 (also the Art. 8 deadline for the
    Union list and the Art. 34 repeal date). -/
def applicationDate : Date := ⟨2018, 1, 1⟩

/-- Art. 36(a), (c), (d): provisions applying from 31 December 2015: Art. 4(4), Arts. 5, 8, 13,
    20, Art. 23(8), Arts. 30, 31, 32, Art. 35(3). -/
def earlyProvisions : List String :=
  ["4(4)", "5", "8", "13", "20", "23(8)", "30", "31", "32", "35(3)"]

/-- Art. 36: the date from which a provision applies (implementing and delegated acts under
    Arts. 5, 31 and 32 apply only from 1 January 2018). -/
def appliesFrom (provision : String) : Date :=
  if earlyProvisions.contains provision then entryIntoForce else applicationDate

/-- Arts. 34, 36: the Regulation applies from the day Regulation 258/97 is repealed, and the
    early provisions from entry into force. -/
theorem application_dates :
    appliesFrom "3" = repealDate ∧ appliesFrom "8" = ⟨2015, 12, 31⟩ ∧
      entryIntoForce < applicationDate := by decide

end EuLaw.Food.NovelFoods
