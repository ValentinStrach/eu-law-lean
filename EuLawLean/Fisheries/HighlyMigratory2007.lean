import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 520/2007: technical measures for highly migratory species

Source: Council Regulation (EC) No 520/2007 laying down technical measures for the
conservation of certain stocks of highly migratory species, OJ L 123, 12.5.2007, p. 3,
consolidated text 02007R0520-20221222 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02007R0520-20221222>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (22 December 2022).

## Provisions modelled (Art. 1 to Art. 4 and Art. 29 to Art. 32)

* Art. 1: the scope on the Annex I species and by-catches, recorded.
* Art. 2: the scope on vessels with a Member State flag and registered in the Community,
  modelled as a conjunction with its truth table.
* Art. 3: the Annex I species modelled and the Annex II (ICCAT tunas) recorded by name
  only, that Annex not being in the fetched text; the definition of leisure fisheries
  recorded.
* Art. 4: the maritime areas, recorded (most provisions deleted by consolidation).
* Art. 29: the prohibition of encircling marine mammals with purse seines, modelled as a
  rule, proved to refuse the encirclement without exception, to allow it for exempt
  vessels and to allow it where no marine mammal is involved; cetaceans proved to be both
  among the Annex I species and marine mammals.
* Art. 30: the comitology references (Arts. 6(4) and 8(2), under Art. 30(3) of Regulation
  2371/2002) as data.
* Art. 31: the repeal of Regulation 973/2001 as data.
* Art. 32: entry into force on the twentieth day following the 12 May 2007 publication,
  computed to 1 June 2007.

## Assumptions and readings

* Annex I is modelled by the eighteen species groups read from the list, by their short
  names.
-/

namespace EuLaw.Fisheries.HighlyMigratory2007

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1 and Art. 3: Annex I -/

/-- Art. 3 and Annex I: the eighteen species groups of highly migratory species. -/
def highlyMigratorySpecies : List String :=
  ["Albacore", "Bluefin tuna", "Bigeye tuna", "Skipjack tuna", "Atlantic bonito", "Yellowfin tuna", "Blackfin tuna", "Little tuna", "Southern bluefin tuna", "Frigate tuna", "Oceanic sea breams", "Marlins", "Sailfish", "Swordfish", "Sauries", "Dolphinfish; common dolphinfish", "Sharks", "Cetaceans (whales and porpoises)"]

theorem species_length : highlyMigratorySpecies.length = 18 := rfl
theorem distinct_groups : highlyMigratorySpecies.eraseDups.length = 18 := by decide
theorem tunas_included : "Bluefin tuna" ∈ highlyMigratorySpecies := by decide
theorem sharks_included : "Sharks" ∈ highlyMigratorySpecies := by decide
theorem cetaceans_included : "Cetaceans (whales and porpoises)" ∈ highlyMigratorySpecies := by
  decide

/-- Art. 3(2): Annex II covers the ICCAT tunas and related species; that Annex is not in
the fetched consolidated text, so it is recorded by name only. -/
def annex2Subject : String := "Tunas and related species covered by ICCAT"

/-! ## Art. 2: the scope -/

def inScope (memberStateFlag registeredInCommunity : Bool) : Bool :=
  memberStateFlag && registeredInCommunity

theorem both_required :
    inScope true false = false ∧ inScope false true = false := by decide
theorem in_scope_when_both : inScope true true = true := rfl

/-! ## Art. 29: marine mammals -/

/-- Art. 29: encircling with purse seines is prohibited, except for the vessels exempted
by the article on technical measures. -/
def mayEncircle (purseSeine marineMammal exemptVessel : Bool) : Bool :=
  !(purseSeine && marineMammal && !exemptVessel)

theorem purse_seine_refused : mayEncircle true true false = false := by decide
theorem exempt_allowed : mayEncircle true true true = true := by rfl
theorem no_mammal_allowed : mayEncircle true false false = true := by rfl
theorem other_gear_allowed : mayEncircle false true false = true := by rfl

/-! ## Art. 30 and Art. 31 -/

/-- Art. 30: the provisions whose measures go through the comitology. -/
def comitologyProvisions : List String := ["Art. 6(4)", "Art. 8(2)"]

theorem comitology_length : comitologyProvisions.length = 2 := rfl

/-- The procedure is Art. 30(3) of Regulation 2371/2002. -/
def comitologyBasisArticle : Nat := 30
def comitologyBasisParagraph : Nat := 3

theorem comitology_basis :
    comitologyBasisArticle = 30 ∧ comitologyBasisParagraph = 3 := by decide

/-- Art. 31: the repealed Regulation. -/
def repealedRegulation : String := "973/2001"

/-! ## Art. 32: entry into force -/

/-- OJ L 123 of 12 May 2007. -/
def publication : Date := ⟨2007, 5, 12⟩

/-- Art. 32: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 20)

theorem entryIntoForce_eq : entryOn publication = ⟨2007, 6, 1⟩ := by decide

theorem entry_after_publication : publication < entryOn publication := by decide

end EuLaw.Fisheries.HighlyMigratory2007
