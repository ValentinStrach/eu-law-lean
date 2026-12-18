import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2004/41/EC: repeal of the food hygiene directives

Source: Directive 2004/41/EC of the European Parliament and of the Council of 21 April 2004
repealing certain Directives concerning food hygiene and health conditions for the production
and placing on the market of certain products of animal origin intended for human consumption
and amending Council Directives 89/662/EEC and 92/118/EEC and Council Decision 95/408/EC,
OJ L 157, 30.4.2004, p. 33,
<https://eur-lex.europa.eu/eli/dir/2004/41/oj>, text of CELEX 32004L0041 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32004L0041>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: the "relevant date" is the date of application of the three new hygiene Regulations
  (left as placeholders in the OJ text, so it is an input of the model, not a date this
  Directive states).
* Art. 2: sixteen Directives are repealed with effect from the relevant date, from 64/433/EEC
  (fresh meat) to 94/65/EC (minced meat), including 92/46/EEC (milk) and 91/493/EEC (fishery
  products).
* Art. 3: three amendments to Directive 92/118/EEC: references to "Annexes I and II" become
  "Annex I", the words on Annex II in Art. 4(1) are deleted, and Annex II is repealed.
* Art. 4(1): references to the repealed Directives are construed as made to the three successor
  acts (the hygiene Regulations or Directive 2002/99/EC); Art. 4(2): microbiological criteria and
  temperature requirements continue to apply pending their adoption; Art. 4(3): four categories
  of implementing rules continue to apply mutatis mutandis.
* Art. 5: from 1 January 2005 the animal health rules of Directive 72/462/EEC continue to apply
  only to the import of live animals, and from the relevant date only to live animals.
* Art. 6: Directive 89/662/EEC amended, Annex A replaced by two chapters.
* Art. 7: Art. 9 of Decision 95/408/EC applies until the relevant date.
* Art. 8: transposition by the relevant date at the latest.
* Art. 9: entry into force on the date of publication in the Official Journal.
* Art. 10: addressed to the Member States (recorded).

Assumptions and readings:
* "Until the relevant date" (Art. 7) is read inclusively: the Decision applies on the relevant
  date itself.
* The relevant date is a parameter of the functions that depend on it; the model proves the
  boundary behaviour rather than asserting a date the text leaves open.

Not modelled: the amendments of Art. 6 to Directive 89/662/EEC beyond the two chapters of Annex A.
-/

namespace EuLaw.Agriculture.FoodHygieneRepeal2004

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: the repealed Directives -/

/-- Art. 2: the sixteen repealed Directives, by number. -/
def repealedDirectives : List String :=
  ["64/433", "71/118", "72/461", "77/96", "77/99", "80/215", "89/362", "89/437",
   "91/492", "91/493", "91/494", "91/495", "92/45", "92/46", "92/48", "94/65"]

theorem repealedDirectives_count : repealedDirectives.length = 16 := rfl

theorem repealedDirectives_distinct : repealedDirectives.eraseDups.length = 16 := by decide

/-- Art. 2(1): the fresh meat Directive 64/433/EEC is repealed. -/
theorem fresh_meat_repealed : "64/433" ∈ repealedDirectives := by decide

/-- Art. 2(14): the milk Directive 92/46/EEC is repealed. -/
theorem milk_repealed : "92/46" ∈ repealedDirectives := by decide

/-- The inspection fee Directive 85/73/EEC is not in the repeal list. -/
theorem fees_not_repealed : "85/73" ∉ repealedDirectives := by decide

/-! ## Art. 3: amendments to Directive 92/118/EEC -/

/-- Art. 3: the three amendments. -/
inductive Amendment92118 where
  | annexIReferencesOnly
  | deleteAnnexIIWords
  | repealAnnexII
  deriving DecidableEq, Repr

/-- Art. 3: the three amendments of points 1 to 3. -/
def amendments92118 : List Amendment92118 :=
  [.annexIReferencesOnly, .deleteAnnexIIWords, .repealAnnexII]

theorem amendments92118_count : amendments92118.length = 3 := rfl

theorem amendments92118_distinct : amendments92118.eraseDups.length = 3 := by decide

/-! ## Art. 4: construction of references and continued application -/

/-- Art. 4(1): the three successor acts. -/
inductive SuccessorAct where
  | hygieneRegulation
  | specificHygieneRegulation
  | animalHealthDirective
  deriving DecidableEq, Repr

/-- Art. 4(1)(a) to (c): the successor acts. -/
def successorActs : List SuccessorAct :=
  [.hygieneRegulation, .specificHygieneRegulation, .animalHealthDirective]

theorem successorActs_count : successorActs.length = 3 := rfl

theorem successorActs_distinct : successorActs.eraseDups.length = 3 := by decide

/-- Art. 4(2): criteria continue to apply while the new ones are not adopted. -/
def criteriaContinue (adopted : Bool) : Bool :=
  !adopted

theorem criteria_continue_pending : criteriaContinue false = true := rfl

theorem criteria_stop_once_adopted : criteriaContinue true = false := rfl

/-- Art. 4(3): the four categories of acts continuing to apply mutatis mutandis. -/
inductive ContinuingAct where
  | rulesUnderRepealedDirectives
  | rulesUnderAnnexII
  | rulesUnder72462
  | provisionalThirdCountryLists
  deriving DecidableEq, Repr

/-- Art. 4(3)(a) to (d): the four categories. -/
def continuingActs : List ContinuingAct :=
  [.rulesUnderRepealedDirectives, .rulesUnderAnnexII, .rulesUnder72462,
   .provisionalThirdCountryLists]

theorem continuingActs_count : continuingActs.length = 4 := rfl

theorem continuingActs_distinct : continuingActs.eraseDups.length = 4 := by decide

/-! ## Art. 5: animal health rules of Directive 72/462/EEC -/

/-- Art. 5: the date from which those rules apply only to the import of live animals. -/
def liveAnimalsOnlyDate : Date := ⟨2005, 1, 1⟩

/-- Adoption date, from the title of the text ("21 April 2004"). -/
def adoptionDate : Date := ⟨2004, 4, 21⟩

/-- Art. 5: the date comes after the adoption. -/
theorem live_animals_date_after_adoption :
    adoptionDate.toDays < liveAnimalsOnlyDate.toDays := by
  decide

/-- Art. 5: the categories of import. -/
inductive ImportCategory where
  | liveAnimals
  | meat
  deriving DecidableEq, Repr

/-- Art. 5: from 2005 the animal health rules remain only for live animals. -/
def keepsAnimalHealthRules : ImportCategory → Bool
  | .liveAnimals => true
  | .meat => false

theorem live_animals_kept : keepsAnimalHealthRules .liveAnimals = true := rfl

theorem meat_not_kept : keepsAnimalHealthRules .meat = false := rfl

/-! ## Art. 6: Annex A of Directive 89/662/EEC -/

/-- Art. 6(2): the two chapters of the new Annex A. -/
inductive AnnexAChapter where
  | chapterI
  | chapterII
  deriving DecidableEq, Repr

/-- Art. 6(2): the two chapters. -/
def annexAChapters : List AnnexAChapter := [.chapterI, .chapterII]

theorem annexAChapters_count : annexAChapters.length = 2 := rfl

theorem annexAChapters_distinct : annexAChapters.eraseDups.length = 2 := by decide

/-! ## Art. 7: Decision 95/408/EC until the relevant date -/

/-- Art. 7: the Decision applies until the relevant date, both days included. -/
def decisionApplies (today relevantDate : Date) : Bool :=
  decide (today.toDays ≤ relevantDate.toDays)

/-- Art. 7: the Decision applies exactly up to the relevant date. -/
theorem decision_applies_iff (today relevantDate : Date) :
    decisionApplies today relevantDate = true ↔ today.toDays ≤ relevantDate.toDays := by
  unfold decisionApplies
  exact decide_eq_true_iff

theorem decision_not_applied_after :
    decisionApplies ⟨2006, 1, 2⟩ ⟨2006, 1, 1⟩ = false := by
  decide

/-! ## Art. 8: transposition -/

/-- Art. 8: transposition by the relevant date at the latest. -/
def transposesBy (transposed relevantDate : Date) : Bool :=
  decide (transposed.toDays ≤ relevantDate.toDays)

/-- Art. 8: a transposition is in time exactly up to the relevant date. -/
theorem transposes_iff (transposed relevantDate : Date) :
    transposesBy transposed relevantDate = true ↔ transposed.toDays ≤ relevantDate.toDays := by
  unfold transposesBy
  exact decide_eq_true_iff

theorem late_transposition_refused :
    transposesBy ⟨2006, 1, 2⟩ ⟨2006, 1, 1⟩ = false := by
  decide

/-! ## Art. 9: entry into force -/

/-- Publication date, from the OJ header ("L 157/33", 30 April 2004). -/
def publicationDate : Date := ⟨2004, 4, 30⟩

/-- Art. 9: entry into force on the date of publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayOfPublication)

theorem entry_is_publication : entryDate = publicationDate := rfl

/-- Art. 9 and Art. 5: entry into force precedes the 2005 date. -/
theorem entry_before_live_animals_date :
    entryDate.toDays < liveAnimalsOnlyDate.toDays := by
  decide

end EuLaw.Agriculture.FoodHygieneRepeal2004
