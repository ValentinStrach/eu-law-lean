import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2009/35/EC: colouring matters in medicinal products

Source: Directive 2009/35/EC of the European Parliament and of the Council of 23 April 2009 on
the colouring matters which may be added to medicinal products (recast), OJ L 109, 30.4.2009,
p. 10, <https://eur-lex.europa.eu/eli/dir/2009/35/oj>, text of CELEX 32009L0035 retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/32009L0035>) on 18 December 2026. The act
was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: only colouring matters covered by Annex I to Directive 94/36/EC may be authorised for
  medicinal products for human (Directive 2001/83/EC) and veterinary (Directive 2001/82/EC) use.
* Art. 2: the colouring matters must satisfy the general specifications for aluminium lakes and
  the specific purity criteria of Directive 95/45/EC.
* Art. 3: the methods of analysis of Directive 81/712/EEC also apply (recorded).
* Art. 4: where a colouring matter is deleted from Annex I but foodstuffs containing it may
  still be marketed for a limited period, that provision also applies to medicinal products;
  the period may be amended by the Commission under the regulatory procedure with scrutiny.
* Art. 5: the committee procedure (recorded).
* Art. 6: Member States communicate their national provisions (recorded).
* Art. 7: Directive 78/25/EEC is repealed, with the five acts listed in Annex I, Part A, and
  references are read according to the correlation table of Annex II (eight entries, three old
  provisions dropped, two new articles without predecessor).
* Art. 8: entry into force on the 20th day following publication.
* Art. 9: addressed to the Member States (recorded).

Assumptions and readings:
* The authorisation gate of Art. 1 is modelled as a single condition on Annex I.
* The Annex II correlation table is modelled entry by entry, not by any arithmetic mapping.
-/

namespace EuLaw.Health.MedicinalColours2009

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the authorisation gate -/

/-- Art. 1: the two medicinal product codes it refers to. -/
def productCodes : List String := ["2001/82", "2001/83"]

theorem productCodes_count : productCodes.length = 2 := rfl

/-- Art. 1: a colouring matter may be authorised only if Annex I to Directive 94/36/EC covers
it. -/
def mayAuthorise (inAnnexI : Bool) : Bool := inAnnexI

theorem not_in_annexI_not_authorised : mayAuthorise false = false := rfl

theorem in_annexI_authorised : mayAuthorise true = true := rfl

/-! ## Art. 2: purity criteria -/

/-- Art. 2: the two sets of criteria, aluminium lakes specifications and specific purity. -/
structure PurityCriteria where
  /-- Art. 2: general specifications for aluminium lakes of colours. -/
  aluminiumLakesSpec : Bool
  /-- Art. 2: specific criteria of purity of Directive 95/45/EC. -/
  specificPurity : Bool
  deriving DecidableEq, Repr

/-- Art. 2: both sets of criteria together. -/
def PurityCriteria.satisfied (c : PurityCriteria) : Bool :=
  c.aluminiumLakesSpec && c.specificPurity

/-- Art. 2: both are required. -/
theorem satisfied_iff (c : PurityCriteria) :
    c.satisfied = true ↔ c.aluminiumLakesSpec = true ∧ c.specificPurity = true := by
  cases c with
  | mk a b => cases a <;> cases b <;> simp [PurityCriteria.satisfied]

/-! ## Art. 4: the limited marketing period -/

/-- Art. 4: the period continues for medicinal products exactly when it continues for
foodstuffs. -/
def medicinalPeriodContinues (foodstuffsPeriodContinues : Bool) : Bool :=
  foodstuffsPeriodContinues

theorem no_medicinal_period_without_food_period :
    medicinalPeriodContinues false = false := rfl

theorem medicinal_period_follows_food : medicinalPeriodContinues true = true := rfl

/-- Art. 4: the Commission may amend the period only through the regulatory procedure with
scrutiny. -/
def mayAmendPeriod (scrutinyCommittee : Bool) : Bool := scrutinyCommittee

theorem no_amendment_without_committee : mayAmendPeriod false = false := rfl

/-! ## Art. 7: repeal and correlation -/

/-- Art. 7: the repealed Directive and the four amending acts of Annex I, Part A. -/
def repealedActs : List String :=
  ["78/25", "1979 Act of Accession", "81/464", "1985 Act of Accession", "807/2003"]

theorem repealedActs_count : repealedActs.length = 5 := rfl

theorem repealedActs_distinct : repealedActs.eraseDups.length = 5 := by decide

/-- Art. 7: the original Directive is repealed. -/
theorem original_repealed : "78/25" ∈ repealedActs := by decide

/-- Annex II: the correlation table, old provision to new provision. -/
def correlationTable : List (String × String) :=
  [ ("Art. 1, first paragraph", "Art. 1")
  , ("Arts. 2 and 3", "Arts. 2 and 3")
  , ("Art. 4, first sentence", "Art. 4, first paragraph")
  , ("Art. 4, second sentence, first part", "Art. 4, second paragraph")
  , ("Art. 4, second sentence, second part", "Art. 4, third paragraph")
  , ("Arts. 5(1) and 6(1) and (2)", "Art. 5")
  , ("Art. 7(4)", "Art. 6")
  , ("Art. 8", "Art. 9") ]

theorem correlationTable_count : correlationTable.length = 8 := rfl

/-- Annex II: the old Art. 7(4) now corresponds to Art. 6. -/
theorem old_seventh_maps_to_sixth : ("Art. 7(4)", "Art. 6") ∈ correlationTable := by decide

/-- Annex II: the old provisions with no corresponding new provision. -/
def droppedProvisions : List String := ["Art. 1, second paragraph", "Art. 6(3)", "Art. 7(1) to (3)"]

theorem droppedProvisions_count : droppedProvisions.length = 3 := rfl

/-- Annex II: the new provisions with no predecessor. -/
def newWithoutPredecessor : List String := ["Art. 7", "Art. 8"]

theorem newWithoutPredecessor_count : newWithoutPredecessor.length = 2 := rfl

/-! ## Art. 8: entry into force -/

/-- Publication date, from the OJ header ("30.4.2009"). -/
def publicationDate : Date := ⟨2009, 4, 30⟩

/-- Art. 8: entry into force on the 20th day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .twentiethDay)

/-- Art. 8: entry into force is 20 days after publication, on 20 May 2009. -/
theorem entry_twentieth_day : entryDate.toDays = publicationDate.toDays + 20 :=
  entryIntoForce_offset publicationDate .twentiethDay 20 rfl

/-- Adoption date, from the title of the text ("23 April 2009"). -/
def adoptionDate : Date := ⟨2009, 4, 23⟩

/-- Art. 8: entry into force comes after adoption. -/
theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by decide

end EuLaw.Health.MedicinalColours2009
