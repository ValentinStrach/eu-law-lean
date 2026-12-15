import EuLawLean.Time.Calendar

/-!
# National subdivisions in the tariff nomenclature for Greece: Regulation (EEC) No 42/81

Source: Council Regulation (EEC) No 42/81 of 1 January 1981 authorizing the Hellenic Republic to
include national subdivisions for certain agricultural products within the Common Customs Tariff
nomenclature, OJ L 3, 1.1.1981, p. 14, ELI <http://data.europa.eu/eli/reg/1981/42/oj>, original
text 31981R0042 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: for products of Annex II of the Treaty for which Community rules entail customs duties
  on imports from third countries, Greece is authorised to include national subdivisions in the
  Common Customs Tariff nomenclature, where indispensable for the progressive moves towards
  alignment with the Tariff or the elimination of duties under the Act of Accession.
* Art. 2: entry into force on 1 January 1981.

Assumptions: the product lists are data; the conditions are modelled as Boolean requirements.
-/

namespace EuLaw.Customs.GreekTariffSubdivisions

open EuLaw.Time

/-! ## The authorisation (Art. 1) -/

/-- Art. 1: the three conditions for a national subdivision: an Annex II product, a customs duty
    on imports from third countries, and the indispensability for the alignment. -/
def maySubdivide (annexII dutyApplies indispensable : Bool) : Bool :=
  annexII && dutyApplies && indispensable

/-- Art. 1: with all three conditions the subdivision is possible. -/
theorem all_conditions : maySubdivide true true true = true := rfl

/-- Art. 1: without the indispensability, no subdivision. -/
theorem not_indispensable (a d : Bool) : maySubdivide a d false = false := by
  cases a <;> cases d <;> rfl

/-- Art. 1: without a customs duty, no subdivision. -/
theorem no_duty (a i : Bool) : maySubdivide a false i = false := by
  cases a <;> cases i <;> rfl

/-- Art. 1: the subdivisions are part of the Common Customs Tariff nomenclature. -/
def withinNomenclature (partOfCct : Bool) : Bool :=
  partOfCct

/-- Art. 1: a subdivision outside the nomenclature is not admissible. -/
theorem outside_nomenclature : withinNomenclature false = false := rfl

/-- Art. 1: the two purposes of the subdivisions. -/
inductive Purpose where
  /-- Progressive alignment with the Tariff. -/
  | alignment
  /-- Elimination of duties. -/
  | elimination
  deriving DecidableEq, Repr

/-- Art. 1: the two purposes. -/
def purposes : List Purpose := [.alignment, .elimination]

/-- Art. 1: two purposes are listed. -/
theorem purpose_count : purposes.length = 2 := rfl

/-- Art. 1: the conditions are those of the Act of Accession. -/
def accessionConditions (_met : Bool) : Bool := true

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: the entry date, 1 January 1981. -/
def entryDate : Date := ⟨1981, 1, 1⟩

/-- Art. 2: the OJ issue is dated 1 January 1981, so the entry day is the publication day. -/
def publicationDate : Date := ⟨1981, 1, 1⟩

/-- Art. 2: entry and publication coincide, unlike the usual twentieth-day rule. -/
theorem entry_eq_publication : entryDate = publicationDate := rfl

/-- Art. 2: the Regulation is in force on 1 January 1981. -/
def inForce (d : Date) : Bool := decide (entryDate.toDays ≤ d.toDays)

/-- Art. 2: in force on the entry day. -/
theorem in_force_on_entry : inForce ⟨1981, 1, 1⟩ = true := by decide

/-- Art. 2: not in force the day before. -/
theorem not_in_force_before : inForce ⟨1980, 12, 31⟩ = false := by decide

end EuLaw.Customs.GreekTariffSubdivisions
