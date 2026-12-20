import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 1531/2007: steel trade with Kazakhstan for 2008

Source: Council Regulation (EC) No 1531/2007 of 10 December 2007 on trade in certain steel
products between the European Community and the Republic of Kazakhstan, OJ L 337, 21.12.2007,
p. 2, <https://eur-lex.europa.eu/eli/reg/2007/1531/oj>, text of CELEX 32007R1531 retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/32007R1531>) on 18 December 2026. The act
was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: application from 1 January to 31 December 2008 to imports of Annex I steel products
  from Kazakhstan.
* Art. 2: quantitative limits of Annex V, certificate of origin and import licence; licences
  only on confirmation that quantities remain.
* Art. 3: the limits do not apply to free zones, free warehouses, customs warehouses, temporary
  importation or inward processing (suspension); the products count once released into free
  circulation.
* Art. 4: first come, first served, in the chronological order of the Member States'
  notifications.
* Art. 5: consultations where circumvention is indicated.
* Art. 6 and Art. 7: one export licence per consignment, up to the limits, one product group per
  licence.
* Art. 8: exports are set off against the limits.
* Art. 9: export licence paper of at least 25 g/m2, 210 x 297 mm, only the original valid.
* Art. 10 and Art. 11: retrospectively issued licences and duplicates.
* Art. 12: import licence within at most five working days of the export licence, the latter
  presented not later than 31 March of the year following shipment; the licence is valid four
  months, extendable by no more than a further four months.
* Art. 13 to Art. 15: validity tied to the export licence, no discrimination among importers,
  suspension when export licences exceed the limit and refusal of uncovered products.
* Art. 16: import licence forms on paper of 55 to 65 g/m2, 210 x 297 mm, line spacing 4,24 mm.
* Art. 17: entry into force on the day of publication.

Assumptions and readings:
* 2008 is a leap year: the application period has 366 days and includes 29 February 2008.
* Working days are counted with `addWorkingDays`, without holidays.
* The Annexes (CN codes, licence specimens, quota volumes) are not modelled.
-/

namespace EuLaw.Trade.KazakhstanSteel2008

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal
  EuLaw.Institutions.AccessToDocuments

/-! ## Art. 1: the period -/

/-- Art. 1: first day of application. -/
def applicationStart : Date := ⟨2008, 1, 1⟩

/-- Art. 1: last day of application. -/
def applicationEnd : Date := ⟨2008, 12, 31⟩

/-- Art. 1: a day is inside the application period. -/
def inPeriod (d : Date) : Bool :=
  decide (applicationStart.toDays ≤ d.toDays ∧ d.toDays ≤ applicationEnd.toDays)

/-- Art. 1: 2008 being a leap year, the period has 366 days. -/
theorem application_period_days :
    applicationEnd.toDays - applicationStart.toDays + 1 = 366 := by
  decide

/-- Art. 1: the leap day is inside the period. -/
theorem leap_day_inside : inPeriod ⟨2008, 2, 29⟩ = true := by
  decide

/-- Art. 1: the day before is outside. -/
theorem day_before_outside : inPeriod ⟨2007, 12, 31⟩ = false := by
  decide

/-! ## Art. 3: goods outside the limits -/

/-- Art. 3(1): the five arrangements outside the limits. -/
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

/-- Art. 3(2): counting starts on release into free circulation. -/
def countsAgainstLimit (releasedForFreeCirculation : Bool) : Bool :=
  releasedForFreeCirculation

theorem release_counts : countsAgainstLimit true = true := rfl

theorem warehouse_stay_does_not_count : countsAgainstLimit false = false := rfl

/-! ## Art. 4: first come, first served -/

/-- Art. 4(1): a request is met when the remaining quantity covers it. -/
def requestMet (requested available : Nat) : Bool :=
  decide (requested ≤ available)

theorem met_at_the_limit : requestMet 100 100 = true := by decide

theorem not_met_above_the_limit : requestMet 101 100 = false := by decide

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
    (⟨2008, 12, 31⟩ : Date).toDays < (presentationDeadline 2008).toDays := by
  decide

/-- Art. 12(2): the initial validity, in months.
-/
def importLicenceValidityMonths : Nat := 4

/-- Art. 12(2): the maximum extension, in months.
-/
def importLicenceExtensionMonths : Nat := 4

/-- Art. 12(2): the maximum validity.
-/
def importLicenceMaxMonths : Nat :=
  importLicenceValidityMonths + importLicenceExtensionMonths

theorem max_eight_months : importLicenceMaxMonths = 8 := rfl

/-- Art. 12(2): the extension is no longer than the initial validity.
-/
theorem extension_not_longer :
    importLicenceExtensionMonths ≤ importLicenceValidityMonths := by
  decide

/-- Art. 12(2): the maximum validity is under a year.
-/
theorem max_under_a_year : importLicenceMaxMonths < 12 := by decide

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

/-- Art. 14: such a rule treats two equally qualified importers differently by
establishment.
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

/-! ## Art. 17: entry into force -/

/-- Publication date, from the OJ header ("21.12.2007"). -/
def publicationDate : Date := ⟨2007, 12, 21⟩

/-- Art. 17: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayOfPublication)

theorem entry_is_publication : entryDate = publicationDate := rfl

/-- Art. 1 and Art. 17: entry into force precedes the application period.
-/
theorem entry_before_application :
    entryDate.toDays < applicationStart.toDays := by
  decide

end EuLaw.Trade.KazakhstanSteel2008
