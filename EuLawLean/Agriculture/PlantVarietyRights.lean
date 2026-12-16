import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Extension of Community plant variety rights: Regulation (EU) 2021/1873

Source: Regulation (EU) 2021/1873 of the European Parliament and of the Council of 20 October
2021 on the extension of the term of the Community plant variety rights for varieties of the
species Asparagus officinalis L. and of the species groups flower bulbs, woody small fruits
and woody ornamentals, OJ L 378, 26.10.2021, p. 1, CELEX 32021R1873, ELI
<https://eur-lex.europa.eu/eli/reg/2021/1873/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32021R1873).

Checked figures and rules:
* Art. 1(1): the term of the Community plant variety right of Art. 19(1) of Regulation
  2100/94 (25th calendar year after the year of grant, 30th for vine and tree species) is
  extended by five years for Asparagus officinalis L. and the species groups flower bulbs,
  woody small fruits and woody ornamentals.
* Art. 1(2): without prejudice to Art. 116(4), fourth indent, of Regulation 2100/94.
* Art. 2: for varieties with national plant variety rights granted before the Community
  right, but outside that Art. 116(4) case, the extension is reduced by the longest period in
  full calendar years during which the national rights were effective.
* Art. 3: entry into force on the twentieth day following publication (OJ of 26 October 2021,
  so 15 November 2021).

Assumptions:
- The prior national period is counted in full calendar years.
- The species and groups are a list.
- Dates are calendar days.

Not modelled: Regulation 2100/94 itself.
-/

namespace EuLaw.Agriculture.PlantVarietyRights

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the extension -/

/-- Art. 1: the species and species groups concerned. -/
def coveredVarieties : List String :=
  ["asparagus", "flower bulbs", "woody small fruits", "woody ornamentals"]

/-- Art. 1: four of them. -/
theorem covered_count : coveredVarieties.length = 4 := rfl

/-- Art. 1: the ordinary term, in years (Art. 19(1) of Regulation 2100/94). -/
def ordinaryTerm : Nat := 25

/-- Art. 1: the term for vine and tree species. -/
def treeTerm : Nat := 30

/-- Art. 1: the extension. -/
def extension : Nat := 5

/-- Art. 1: the extended term. -/
def extendedTerm (isTree : Bool) : Nat := (if isTree then treeTerm else ordinaryTerm) + extension

/-- Art. 1: 30 years for the ordinary varieties. -/
theorem extended_ordinary : extendedTerm false = 30 := rfl

/-- Art. 1: 35 years for tree and vine species. -/
theorem extended_tree : extendedTerm true = 35 := rfl

/-- The tree term is longer than the ordinary one. -/
theorem tree_longer : ordinaryTerm < treeTerm := by decide

/-! ## Art. 2: the reduction -/

/-- Art. 2: the extension reduced by the prior national period, in full years (truncated at
    zero). -/
def reducedExtension (priorNationalYears : Nat) : Nat := extension - priorNationalYears

/-- Art. 2: without prior rights, the full five years. -/
theorem no_prior_full : reducedExtension 0 = 5 := rfl

/-- Art. 2: three years of prior rights leave two years. -/
theorem three_prior : reducedExtension 3 = 2 := rfl

/-- Art. 2: five years leave nothing. -/
theorem five_prior : reducedExtension 5 = 0 := rfl

/-- Art. 2: more than five years still leave nothing. -/
theorem seven_prior : reducedExtension 7 = 0 := rfl

/-- Art. 2: the effective extension, with no reduction where Art. 116(4), fourth indent,
    applies. -/
def effectiveExtension (priorNationalYears : Nat) (art116Applies : Bool) : Nat :=
  if art116Applies then extension else reducedExtension priorNationalYears

/-- Art. 2: the Art. 116(4) case is not reduced. -/
theorem art116_not_reduced : effectiveExtension 5 true = 5 := rfl

/-- Art. 2: outside it, a five-year prior period cancels the extension. -/
theorem art116_out_reduced : effectiveExtension 5 false = 0 := rfl

/-! ## Art. 3: entry into force -/

/-- Publication in the Official Journal (OJ L 378, 26.10.2021, p. 1). -/
def published : Date := ⟨2021, 10, 26⟩

/-- Art. 3: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 3: twenty days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 3: entry into force on 15 November 2021. -/
theorem inForce_day : inForce.toDays = (⟨2021, 11, 15⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Agriculture.PlantVarietyRights
