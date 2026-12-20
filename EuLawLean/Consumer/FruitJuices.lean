import EuLawLean.Time.Calendar

/-!
# Fruit juices and similar products: Council Directive 2001/112/EC

Source: Council Directive 2001/112/EC of 20 December 2001 relating to fruit juices and
certain similar products intended for human consumption, OJ L 10, 12.1.2002, p. 58, ELI
<http://data.europa.eu/eli/dir/2001/112/oj>, consolidated version of 14 June 2026
(`02001L0112-20260614`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the products defined in Annex I, subject to general food law unless provided
  otherwise.
* Art. 3: reserved names, the fruit name for a single fruit, the descending order of the
  fruits by volume for several, "several fruits" or the number allowed from three fruits,
  the "from concentrate" wording, the minimum fruit content for nectars.
* Art. 4: the labelling of concentrated juice not intended for the final consumer.
* Art. 5: no national provisions not provided for.
* Art. 6: only the treatments and substances of Annex I Part II and the raw materials of
  Annex II, nectars complying with Annex IV.
* Art. 7: delegated acts to amend the Annexes, except Part I of Annex I and Annex II.
* Art. 7a: delegation for five years from 28 October 2013, report nine months before the end,
  tacit extension, objection within three months before the end.

Assumptions: none. Not modelled: the Annexes' composition tables, which keep the act
partial.
-/

namespace EuLaw.Consumer.FruitJuices

open EuLaw.Time

/-! ## Naming of the fruits (Art. 3) -/

/-- The fruits used, in descending order of volume, for two fruits. -/
def ordered (a b : Nat) : List Nat :=
  [max a b, min a b]

/-- The larger volume comes first. -/
theorem ordered_head (a b : Nat) : (ordered a b).head? = some (max a b) := rfl

/-- The second is the smaller. -/
theorem ordered_second (a b : Nat) : (ordered a b)[1]? = some (min a b) := rfl

/-- With equal volumes, both are equal. -/
theorem equal_volumes (a : Nat) : ordered a a = [a, a] := by
  unfold ordered
  rw [Nat.max_self, Nat.min_self]

/-- For three fruits or more, the names may be replaced by "several fruits" or the number
    (Art. 3(3)). -/
def mayReplaceNames (fruitCount : Nat) : Bool :=
  fruitCount ≥ 3

/-- Two fruits: no. -/
theorem two_no : mayReplaceNames 2 = false := by decide

/-- Three fruits: yes. -/
theorem three_yes : mayReplaceNames 3 = true := by decide

/-! ## Concentrate wording (Art. 3(6)) -/

/-- The nature of a juice as to concentration. -/
inductive ConcentrateStatus where
  | pure
  | fromConcentrate
  | partiallyFromConcentrate
  deriving DecidableEq, Repr

/-- The mandatory wording near the product name. -/
def concentrateWording : ConcentrateStatus → Option String
  | .pure => none
  | .fromConcentrate => some "from concentrate(s)"
  | .partiallyFromConcentrate => some "partially from concentrate(s)"

/-- A pure juice needs none. -/
theorem pure_none : concentrateWording .pure = none := rfl

/-- A concentrated one needs the wording. -/
theorem from_some :
    concentrateWording .fromConcentrate = some "from concentrate(s)" := rfl

/-- A partly concentrated one needs the other. -/
theorem partially_some :
    concentrateWording .partiallyFromConcentrate = some "partially from concentrate(s)" :=
  rfl

/-! ## Restoration and pulp (Art. 3(5)) -/

/-- A restoration to the original state does not require an ingredient list. -/
def ingredientListRequired (restoration : Bool) : Bool :=
  !restoration

/-- Restored, no list. -/
theorem restored_no_list : ingredientListRequired true = false := by decide

/-- Otherwise the general rule applies. -/
theorem not_restored_list : ingredientListRequired false = true := by decide

/-- The addition of extra pulp must be indicated. -/
def extraPulpIndicated (extraPulpAdded : Bool) : Bool :=
  extraPulpAdded

/-- With extra pulp, yes. -/
theorem pulp_yes : extraPulpIndicated true = true := rfl

/-- Without, no indication. -/
theorem pulp_no : extraPulpIndicated false = false := rfl

/-! ## Nectar (Art. 3(7)) -/

/-- The minimum fruit content is declared for nectars. -/
def fruitContentDeclared (isNectar : Bool) : Bool :=
  isNectar

/-- For a nectar, yes. -/
theorem nectar_declared : fruitContentDeclared true = true := rfl

/-- For a juice, not required. -/
theorem juice_not : fruitContentDeclared false = false := rfl

/-! ## Manufacturing (Art. 6) -/

/-- A product may be manufactured only from the authorised treatments and raw materials. -/
def mayManufacture (authorisedTreatment authorisedRawMaterial : Bool) : Bool :=
  authorisedTreatment && authorisedRawMaterial

/-- With both. -/
theorem may_manufacture : mayManufacture true true = true := rfl

/-- Without the raw material, no. -/
theorem no_raw (a : Bool) : mayManufacture a false = false := by
  cases a <;> rfl

/-! ## Delegation (Art. 7a) -/

/-- The delegation starts on 28 October 2013. -/
def delegationStart : Date := ⟨2013, 10, 28⟩

/-- For five years, ending on 28 October 2018. -/
def delegationEnd : Date := delegationStart.addMonths 60

/-- The end date. -/
theorem delegationEnd_eq : delegationEnd = ⟨2018, 10, 28⟩ := by decide

/-- The report is due nine months before the end, 28 January 2018. -/
def reportDue : Date := ⟨2018, 1, 28⟩

/-- Before the end. -/
theorem report_before_end : reportDue.toDays < delegationEnd.toDays := by decide

/-- The opposition is due three months before the end, 28 July 2018. -/
def oppositionDue : Date := ⟨2018, 7, 28⟩

/-- After the report and before the end. -/
theorem opposition_window : reportDue.toDays < oppositionDue.toDays ∧
    oppositionDue.toDays < delegationEnd.toDays := by decide

end EuLaw.Consumer.FruitJuices
