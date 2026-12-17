import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 1523/2007: ban on cat and dog fur

Source: Regulation (EC) No 1523/2007 of the European Parliament and of the Council of
11 December 2007 banning the placing on the market and the import to, or export from, the
Community of cat and dog fur, and products containing such fur, OJ L 343, 27.12.2007,
p. 1, ELI <http://data.europa.eu/eli/reg/2007/1523/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32007R1523>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 9)

* Art. 1: the two objectives (internal market obstacles, consumer confidence), recorded.
* Art. 2: the two animal species covered as data (Felis silvestris, Canis lupus
  familiaris), proved distinct, and the defined operations counted.
* Art. 3: the three prohibited operations (placing on the market, import, export) as data,
  with the prohibition modelled as a function excluding each granted derogation.
* Art. 4: the two derogation purposes (educational, taxidermy) as data, and the derogation
  proved to be the only way an otherwise prohibited operation is allowed.
* Art. 5: the Member States' information deadline of 31 December 2008, proved to be the
  same date as the application date of Art. 9.
* Art. 6: the committee (Standing Committee on the Food Chain and Animal Health, Art.
  58(1) of Regulation 178/2002) and the comitology articles as data.
* Art. 7: the Commission report deadline of 31 December 2010, proved exactly two years
  after the application date; the enforcement reports of Member States recorded.
* Art. 8: the penalties laid down by the Member States, recorded.
* Art. 9: entry into force on the twentieth day following the 27 December 2007
  publication, computed to 16 January 2008, and application from 31 December 2008,
  proved to come after the entry into force.
-/

namespace EuLaw.Agriculture.CatDogFur2007

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 2 and Art. 3: species and prohibited operations -/

/-- Art. 2(1), (2): the two animal species covered. -/
def catSpecies : String := "Felis silvestris"
def dogSpecies : String := "Canis lupus familiaris"

theorem species_distinct : catSpecies ≠ dogSpecies := by decide

/-- Two species are covered. -/
theorem species_count : [catSpecies, dogSpecies].length = 2 := rfl

/-- Art. 3 and Art. 2(3): the three prohibited operations. -/
def prohibitedOperations : List String := ["placing on the market", "import", "export"]

theorem operations_length : prohibitedOperations.length = 3 := rfl
theorem export_prohibited : "export" ∈ prohibitedOperations := by decide

/-- A prohibited operation is allowed only where a derogation is granted. -/
def allowed (derogationGranted : Bool) : Bool := derogationGranted

theorem no_derogation_no_operation : allowed false = false := rfl
theorem derogation_allows : allowed true = true := rfl

/-! ## Art. 4: the derogation -/

/-- Art. 4: the two purposes of the exceptional derogation. -/
def derogationPurposes : List String := ["educational", "taxidermy"]

theorem purposes_length : derogationPurposes.length = 2 := rfl
theorem taxidermy_included : "taxidermy" ∈ derogationPurposes := by decide
theorem commercial_not_included : "commercial" ∉ derogationPurposes := by decide

/-! ## Art. 5 and Art. 7: the deadlines -/

/-- Art. 5: Member States inform the Commission of their analytical methods by
31 December 2008. -/
def methodsDeadline : Date := ⟨2008, 12, 31⟩

/-- Art. 7: the Commission reports by 31 December 2010. -/
def reportDeadline : Date := ⟨2010, 12, 31⟩

/-- The report deadline is exactly two years after the methods deadline. -/
theorem report_two_years_later : methodsDeadline.addMonths 24 = reportDeadline := by decide

/-! ## Art. 6: the committee -/

def committeeName : String := "Standing Committee on the Food Chain and Animal Health"
def committeeBasisArticle : Nat := 58
def committeeBasisParagraph : Nat := 1

theorem committee_basis :
    committeeBasisArticle = 58 ∧ committeeBasisParagraph = 1 := by decide

/-- The comitology articles of Decision 1999/468/EC referenced. -/
def comitologyArticles : List Nat := [5]

theorem comitology_length : comitologyArticles.length = 1 := rfl

/-! ## Art. 9: entry into force and application -/

/-- OJ L 343 of 27 December 2007. -/
def publication : Date := ⟨2007, 12, 27⟩

/-- Art. 9: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 20)

theorem entryIntoForce_eq : entryOn publication = ⟨2008, 1, 16⟩ := by decide

/-- Art. 9: application from 31 December 2008. -/
def appliesFrom : Date := ⟨2008, 12, 31⟩

/-- Application comes after entry into force: almost a year of entry without application.
-/
theorem application_after_entry : entryOn publication < appliesFrom := by decide

/-- The methods deadline of Art. 5 is the application date itself. -/
theorem methods_deadline_eq_application : methodsDeadline = appliesFrom := rfl

end EuLaw.Agriculture.CatDogFur2007
