import EuLawLean.Time.Calendar

/-!
# Regulation (EEC) No 102/76: customs treatment of Norwegian fishery products

Source: Council Regulation (EEC) No 102/76 of 19 January 1976 on customs treatment to be
applied to certain fishery products originating in Norway, OJ L 20, 28.1.1976, p. 23, ELI
<http://data.europa.eu/eli/reg/1976/102/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31976R0102>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX); it repeals
  Regulation 3609/73 (Art. 4).
* Art. 5: entry into force on 1 February 1976, a fixed date after the adoption of
  19 January 1976.

## Provisions modelled

* Art. 1(1) to (3): the three import country groups (Community as originally constituted,
  Denmark and the United Kingdom, Ireland) as data, counted and proved distinct, each with its
  own duty treatment.
* Art. 1(4): the reductions apply only while Norway complies with reference prices, proved in
  both directions.
* Art. 3: canned sprats may be sold as sprats or brisling only, proved for both names, and the
  names Norway sardines, anchovies and herrings proved not permitted.
* Art. 4: the repeal of Regulation 3609/73, proved to remove it.
* Art. 5: entry into force on 1 February 1976, proved after adoption.

## Assumptions and readings

* The duty levels of the annexed Tables are data, not modelled; only the partition of the
  three groups and the condition of Art. 1(4) are.
* Art. 2 (origin and administrative cooperation in the Annex) is documented, not modelled.
-/

namespace EuLaw.Customs.NorwayFisheryDuties

open EuLaw.Time

/-! ## Art. 1: the three import groups -/

/-- The three groups of importing Member States of Art. 1(1) to (3). -/
inductive ImportGroup where
  | communityAsConstituted
  | denmarkAndUnitedKingdom
  | ireland
  deriving DecidableEq, Repr

/-- Art. 1(1) to (3). -/
def importGroups : List ImportGroup :=
  [.communityAsConstituted, .denmarkAndUnitedKingdom, .ireland]

theorem importGroups_length : importGroups.length = 3 := rfl

theorem importGroups_nodup : importGroups.Nodup := by decide

/-- Art. 1(4): the reductions apply only if Norway complies with reference prices. -/
def reductionApplies (norwayComplies : Bool) : Bool :=
  norwayComplies

theorem applies_when_compliant : reductionApplies true = true := rfl

theorem no_reduction_when_not : reductionApplies false = false := rfl

/-! ## Art. 3: canned sprats -/

/-- The names a canned fish product may bear, as Art. 3 regulates them. -/
inductive FishName where
  | sprats
  | brisling
  | norwaySardines
  | anchovies
  | herrings
  deriving DecidableEq, Repr

/-- Art. 3: canned sprats may be called sprats or brisling. -/
def permittedNames : List FishName := [.sprats, .brisling]

theorem permittedNames_length : permittedNames.length = 2 := rfl

/-- The name "canned sprats" is permitted. -/
theorem sprats_permitted : FishName.sprats ∈ permittedNames := by decide

/-- "Brisling" is permitted. -/
theorem brisling_permitted : FishName.brisling ∈ permittedNames := by decide

/-- "Norway sardines" is not. -/
theorem norway_sardines_forbidden : FishName.norwaySardines ∉ permittedNames := by decide

/-- Neither are "anchovies". -/
theorem anchovies_forbidden : FishName.anchovies ∉ permittedNames := by decide

/-- Nor "herrings". -/
theorem herrings_forbidden : FishName.herrings ∉ permittedNames := by decide

/-! ## Art. 4: repeal -/

/-- Art. 4: Regulation 3609/73 is repealed, so it no longer applies. -/
def applies (repealed : Bool) : Bool :=
  !repealed

theorem repealed_not_applying : applies true = false := rfl

theorem not_repealed_applying : applies false = true := rfl

/-! ## Art. 5: entry into force -/

/-- OJ L 20 of 28 January 1976, the Regulation adopted on 19 January 1976. -/
def adoptionDate : Date := ⟨1976, 1, 19⟩

/-- Art. 5: entry into force on 1 February 1976. -/
def entryDate : Date := ⟨1976, 2, 1⟩

/-- Entry after adoption. -/
theorem adoption_before_entry : adoptionDate < entryDate := by decide

/-! ## Art. 2: origin and administrative cooperation -/

/-- Art. 2: the concept of originating products and the administrative cooperation
    arrangements are those laid down in the Annex; a product benefits from the treatment
    only when the Annex origin rules are met and the cooperation evidence is presented. -/
def originTreatment (originatingUnderAnnex evidencePresented : Bool) : Bool :=
  originatingUnderAnnex && evidencePresented

/-- Art. 2: an originating product with evidence benefits. -/
theorem origin_with_evidence : originTreatment true true = true := rfl

/-- Art. 2: a non-originating product does not. -/
theorem non_originating_excluded : originTreatment false true = false := rfl

end EuLaw.Customs.NorwayFisheryDuties
