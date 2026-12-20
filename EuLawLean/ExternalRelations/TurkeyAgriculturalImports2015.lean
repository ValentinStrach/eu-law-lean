import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2015/753: import of agricultural products from Turkey

Source: Regulation (EU) 2015/753 of the European Parliament and of the Council of 29 April 2015
on the import into the Union of agricultural products originating in Turkey (codification),
OJ L 123, 19.5.2015, p. 23, <https://eur-lex.europa.eu/eli/reg/2015/753/oj>, text of CELEX
32015R0753 retrieved from CELLAR (<http://publications.europa.eu/resource/celex/32015R0753>) on
18 December 2026. The act was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: the Commission adopts the implementing rules for the import regime of products
  originating in Turkey under Decision No 1/98, by examination.
* Art. 2(1): where an import price must be observed, the preferential tariff applies only if it
  is; Art. 2(2): the same for the reference price of fishery products.
* Art. 3: the Committee for the Common Organisation of the Agricultural Markets; a written
  procedure ends without result if the chair so decides or at least a quarter of the members so
  request.
* Art. 4: Regulation (EC) No 779/98 is repealed, references read per Annex II.
* Art. 5: entry into force on the twentieth day following publication.

Assumptions and readings:
* Prices are compared inclusively: a price equal to the minimum is observed.
* The quarter threshold is modelled as four times the members requesting being at least the
  total number of members.
-/

namespace EuLaw.ExternalRelations.TurkeyAgriculturalImports2015

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: the price conditions -/

/-- Art. 2: the two price conditions. -/
inductive PriceCondition where
  | importPrice
  | referencePrice
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): the two conditions. -/
def priceConditions : List PriceCondition := [.importPrice, .referencePrice]

theorem priceConditions_count : priceConditions.length = 2 := rfl

theorem priceConditions_distinct : priceConditions.eraseDups.length = 2 := by decide

/-- Art. 2: a price is observed when it reaches the minimum, in cents per unit. -/
def priceObserved (price minimum : Nat) : Bool :=
  decide (minimum ≤ price)

theorem at_minimum_observed : priceObserved 100 100 = true := by decide

theorem below_minimum_not_observed : priceObserved 99 100 = false := by decide

/-- Art. 2: the preferential tariff applies only when the price is observed. -/
def preferentialTariffApplies (priceObserved : Bool) : Bool :=
  priceObserved

theorem no_preference_without_price : preferentialTariffApplies false = false := rfl

/-! ## Art. 3: the committee -/

/-- Art. 3(3): the written procedure ends without result on the chair's decision or on a
request of at least a quarter of the members, `total` being the number of members.
-/
def quarterRequests (members total : Nat) : Bool :=
  decide (total ≤ 4 * members)

theorem exactly_a_quarter : quarterRequests 25 100 = true := by decide

theorem less_than_a_quarter : quarterRequests 24 100 = false := by decide

/-- Art. 3(3): the written procedure ends under either condition.
-/
def writtenProcedureEnds (chairDecides quarterRequests : Bool) : Bool :=
  chairDecides || quarterRequests

theorem written_ends_iff (a b : Bool) :
    writtenProcedureEnds a b = true ↔ a = true ∨ b = true := by
  cases a <;> cases b <;> simp [writtenProcedureEnds]

/-! ## Art. 4: repeal and correlation -/

/-- Art. 4: the repealed Regulation and the amending act (Annex I).
-/
def repealedActs : List String := ["779/98", "255/2014 Art. 2"]

theorem repealedActs_count : repealedActs.length = 2 := rfl

theorem repealedActs_distinct : repealedActs.eraseDups.length = 2 := by decide

/-- Annex II: a few correlation entries.
-/
def correlationTable : List (String × String) :=
  [ ("Art. 1", "Art. 1")
  , ("Art. 2, first paragraph", "Art. 2(1)")
  , ("Art. 2, second paragraph", "Art. 2(2)") ]

theorem correlationTable_count : correlationTable.length = 3 := rfl

theorem second_paragraph_maps_to_second :
    ("Art. 2, second paragraph", "Art. 2(2)") ∈ correlationTable := by
  decide

/-! ## Art. 5: entry into force -/

/-- Publication date, from the OJ header ("19.5.2015"). -/
def publicationDate : Date := ⟨2015, 5, 19⟩

/-- Art. 5: entry into force on the twentieth day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .twentiethDay)

theorem entry_twentieth_day : entryDate.toDays = publicationDate.toDays + 20 :=
  entryIntoForce_offset publicationDate .twentiethDay 20 rfl

/-- Art. 5: entry into force on 8 June 2015.
-/
theorem entry_is_june : entryDate.toDays = (⟨2015, 6, 8⟩ : Date).toDays := by
  decide

/-- Adoption date, from the title ("29 April 2015").
-/
def adoptionDate : Date := ⟨2015, 4, 29⟩

theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by decide

end EuLaw.ExternalRelations.TurkeyAgriculturalImports2015
