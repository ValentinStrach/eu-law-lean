import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 1870/2006: steel trade with Kazakhstan

Source: Council Regulation (EC) No 1870/2006 of 11 December 2006 on trade in certain steel
products between the Community and the Republic of Kazakhstan, OJ L 360, 19.12.2006, p. 1,
<https://eur-lex.europa.eu/eli/reg/2006/1870/oj>, text of CELEX 32006R1870 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32006R1870>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: application from 1 January 2007 to 31 December 2007 to imports of Annex I steel
  products originating in Kazakhstan, classified by product group on the Combined Nomenclature.
* Art. 2: quantitative limits of Annex V, with a certificate of origin (Annex II) and an import
  licence.
* Art. 3: the limits do not apply to goods in a free zone, free warehouse, customs warehouse,
  temporary importation or inward processing (suspension); once released for free circulation
  they count against the limit.
* Art. 4: first come, first served, in the chronological order of the Member States'
  notifications.
* Art. 5: consultations and precautionary steps where circumvention is indicated.
* Art. 6 and Art. 7: export licence required up to the level of the limits, one product group
  per licence.
* Art. 8: exports set off against the limits.
* Art. 9: documents in English, 210 x 297 mm, paper of at least 25 g/m2, only the original valid.
* Art. 10 and Art. 11: retrospectively issued licences and duplicates.
* Art. 12: import licence within at most five working days of the original export licence, the
  latter presented not later than 31 March of the year following shipment, and a licence
  valid four months.
* Art. 13 to Art. 15: validity tied to the export licence, no discrimination among importers,
  suspension when export licences exceed the limit and refusal of uncovered products.
* Art. 16: import licence forms on paper of 55 to 65 g/m2, 210 x 297 mm, line spacing 4,24 mm.
* Art. 17: Bulgaria and Romania from 1 January 2007.
* Art. 18: entry into force on the day of publication, Art. 17 on the accession date.

Assumptions and readings:
* The application period is read inclusively, both days included.
* Working days are counted with `addWorkingDays`, without holidays.
* The quota volumes of Annex V and the CN codes of Annex I are not modelled.
-/

namespace EuLaw.Trade.SteelKazakhstan2006

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal
  EuLaw.Institutions.AccessToDocuments

/-! ## Art. 1: the period of application -/

/-- Art. 1: first day of application. -/
def applicationStart : Date := ⟨2007, 1, 1⟩

/-- Art. 1: last day of application. -/
def applicationEnd : Date := ⟨2007, 12, 31⟩

/-- Art. 1: the period is not empty. -/
theorem application_period : applicationStart.toDays < applicationEnd.toDays := by decide

/-- Art. 1: 2007 is not a leap year, so the period is 365 days. -/
theorem application_period_days :
    applicationEnd.toDays - applicationStart.toDays + 1 = 365 := by decide

/-! ## Art. 3: goods outside the limits -/

/-- Art. 3(1): the arrangements under which the limits do not apply. -/
inductive Arrangement where
  | freeZone
  | freeWarehouse
  | customsWarehouse
  | temporaryImportation
  | inwardProcessingSuspension
  deriving DecidableEq, Repr

/-- Art. 3(1): the five named arrangements. -/
def arrangementsOutsideLimits : List Arrangement :=
  [.freeZone, .freeWarehouse, .customsWarehouse, .temporaryImportation,
   .inwardProcessingSuspension]

theorem arrangements_count : arrangementsOutsideLimits.length = 5 := rfl

theorem arrangements_distinct : arrangementsOutsideLimits.eraseDups.length = 5 := by decide

/-- Art. 3(2): once released for free circulation, the products count against the limit. -/
def countsAgainstLimit (releasedForFreeCirculation : Bool) : Bool :=
  releasedForFreeCirculation

theorem release_counts : countsAgainstLimit true = true := rfl

theorem warehouse_stay_does_not_count : countsAgainstLimit false = false := rfl

/-! ## Art. 9 and Art. 16: the documents -/

/-- Art. 9(3): the minimum paper weight of the export licence, in g/m2. -/
def exportLicenceMinPaper : Nat := 25

/-- Art. 16(3): the minimum paper weight of the import licence form, in g/m2. -/
def importLicenceMinPaper : Nat := 55

/-- Art. 16(3): the maximum paper weight of the import licence form, in g/m2. -/
def importLicenceMaxPaper : Nat := 65

/-- Art. 16(3): the import form paper range. -/
def importPaperOk (g : Nat) : Bool :=
  decide (importLicenceMinPaper ≤ g ∧ g ≤ importLicenceMaxPaper)

theorem import_paper_too_light : importPaperOk 54 = false := by decide

theorem import_paper_min : importPaperOk 55 = true := by decide

theorem import_paper_max : importPaperOk 65 = true := by decide

theorem import_paper_too_heavy : importPaperOk 66 = false := by decide

/-- Art. 9(3) and Art. 16(3): the export licence paper may be lighter than the import form.
-/
theorem export_paper_lighter : exportLicenceMinPaper < importLicenceMinPaper := by decide

/-- Art. 9(3) and Art. 16(3): both documents measure 210 x 297 mm. -/
def documentSizeMm : Nat × Nat := (210, 297)

theorem document_size_portrait : documentSizeMm.1 < documentSizeMm.2 := by decide

/-! ## Art. 12: the import licence -/

/-- Art. 12(1): the import licence is issued within at most five working days.
-/
def importLicenceDeadline (presented : Date) : Nat :=
  addWorkingDays [] presented.toDays 5

/-- Art. 12(1): the deadline is never before five days. -/
theorem import_licence_not_before_five_days (presented : Date) :
    presented.toDays + 5 ≤ importLicenceDeadline presented :=
  le_addWorkingDays [] presented.toDays 5

/-- Art. 12(1): the export licence is presented not later than 31 March of the year following
shipment.
-/
def presentationDeadline (shipmentYear : Nat) : Date :=
  ⟨shipmentYear + 1, 3, 31⟩

/-- Art. 12(1): the presentation deadline comes after the shipment year ends.
-/
theorem presentation_after_year :
    (⟨2007, 12, 31⟩ : Date).toDays < (presentationDeadline 2007).toDays := by
  decide

/-- Art. 12(2): the import licence is valid four months. -/
def importLicenceValidityMonths : Nat := 4

/-- Art. 12(2): the validity is less than a year. -/
theorem validity_under_a_year : importLicenceValidityMonths < 12 := by decide

/-- Art. 12(2): the expiry of a licence issued on `d`. -/
def licenceExpiry (d : Date) : Date := d.addMonths importLicenceValidityMonths

/-- Art. 12(2): a licence expires after its issue.
-/
theorem expiry_after_issue :
    (⟨2007, 1, 15⟩ : Date).toDays < (licenceExpiry ⟨2007, 1, 15⟩).toDays := by
  decide

/-! ## Art. 14: no discrimination among importers -/

/-- An importer of steel products. -/
structure Importer where
  /-- The Member State where the importer is established. -/
  establishedIn : String
  /-- Whether the other conditions of the rules are met. -/
  meetsConditions : Bool
  deriving DecidableEq, Repr

/-- Art. 14: eligibility does not depend on the place of establishment. -/
def eligible (i : Importer) : Bool :=
  i.meetsConditions

theorem eligibility_independent_of_establishment (i : Importer) (ms : String) :
    eligible { i with establishedIn := ms } = eligible i := rfl

/-- A rule that reserves licences to importers of one Member State. -/
def hostOnly (host : String) (i : Importer) : Bool :=
  i.meetsConditions && (i.establishedIn == host)

/-- Art. 14: such a rule treats two equally qualified importers differently by establishment.
-/
theorem host_only_discriminates :
    hostOnly "BE" ⟨"BE", true⟩ ≠ hostOnly "BE" ⟨"FR", true⟩ := by
  decide

/-! ## Art. 15: suspension and refusal -/

/-- Art. 15(1): import licences are suspended when the export licences exceed the limit.
-/
def mustSuspend (issued limit : Nat) : Bool :=
  decide (limit < issued)

theorem no_suspension_at_the_limit : mustSuspend 100 100 = false := by decide

theorem suspension_above_the_limit : mustSuspend 101 100 = true := by decide

/-- Art. 15(2): import licences are refused for products without an export licence.
-/
def mustRefuse (coveredByExportLicence : Bool) : Bool :=
  !coveredByExportLicence

theorem refusal_without_export_licence : mustRefuse false = true := rfl

theorem no_refusal_with_export_licence : mustRefuse true = false := rfl

/-! ## Art. 18: entry into force -/

/-- Publication date, from the OJ header ("19.12.2006"). -/
def publicationDate : Date := ⟨2006, 12, 19⟩

/-- Art. 18: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayOfPublication)

theorem entry_is_publication : entryDate = publicationDate := rfl

/-- Art. 18: Art. 17 enters into force on the accession date of Bulgaria and Romania, after
publication.
-/
theorem accession_after_publication :
    publicationDate.toDays < (⟨2007, 1, 1⟩ : Date).toDays := by
  decide

end EuLaw.Trade.SteelKazakhstan2006
