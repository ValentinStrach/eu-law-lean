import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 1500/2003: double-checking system for Russian steel

Source: Council Regulation (EC) No 1500/2003 of 18 February 2003 on administering the
double-checking system without quantitative limits in respect of the export of certain steel
products from the Russian Federation to the European Community, OJ L 216, 28.8.2003, p. 1,
<https://eur-lex.europa.eu/eli/reg/2003/1500/oj>, consolidated version 02003R1500-20040501
(as amended by Regulation 885/2004), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02003R1500-20040501>) on 18 December 2026.

Checked figures and rules:
* Art. 1(1) and (2): from entry into force to 31 December 2004, imports of the Annex products
  need a surveillance document (Appendix II) and an export document (Appendix III); the
  original export document is presented not later than 31 March of the year following shipment.
* Art. 1(3): shipment is the date of loading.
* Art. 1(6): goods shipped before entry into force are excluded.
* Art. 2(1): the surveillance document is issued automatically, free of charge, within five
  working days of the application, which is deemed received no later than three working days
  after submission.
* Art. 2(2): valid throughout the Community.
* Art. 2(3): the application contains ten elements (a) to (j).
* Art. 2(4): the surveillance document is valid four months and may be renewed for an equal
  period.
* Art. 3(1): a unit price, value or quantity difference of less than 5 % does not preclude
  release for free circulation.
* Art. 4(1): within the first ten days of each month the Member States communicate to the
  Commission the preceding month's figures.
* Art. 4a: for the ten States acceding on 1 May 2004, no import document is needed for goods
  shipped before that date.
* Art. 5: electronic notices.
* Art. 6: committee procedure, the opinion period set at three months (Art. 6(2)).
* Art. 7: entry into force on the 15th day following publication.

Assumptions and readings:
* Working days are counted with `addWorkingDays`, without holidays.
* The 5 % tolerance is strict ("less than 5 %"), in basis points.
* The Annexes (product list, document specimens, national authorities, CN codes) are not
  modelled.
-/

namespace EuLaw.Trade.RussiaSteelDoubleChecking2003

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal
  EuLaw.Institutions.AccessToDocuments

/-! ## Art. 1: the period and the export document -/

/-- Art. 1(1): the end of the double-checking period. -/
def periodEndDate : Date := ⟨2004, 12, 31⟩

/-- Art. 1(2): the original export document is presented not later than this date.
-/
def presentationDeadline (shipmentYear : Nat) : Date :=
  ⟨shipmentYear + 1, 3, 31⟩

/-- Art. 1(2): the presentation deadline comes after the shipment year ends. -/
theorem presentation_after_year :
    (⟨2003, 12, 31⟩ : Date).toDays < (presentationDeadline 2003).toDays := by
  decide

/-- Art. 1(6): goods shipped before entry into force are not covered. -/
def coveredByDoubleChecking (shippedBeforeEntry : Bool) : Bool :=
  !shippedBeforeEntry

theorem old_shipments_excluded : coveredByDoubleChecking true = false := rfl

theorem new_shipments_covered : coveredByDoubleChecking false = true := rfl

/-! ## Art. 2: the surveillance document -/

/-- Art. 2(1): the five-working-day issue deadline.
-/
def issueDeadline (applied : Date) : Nat :=
  addWorkingDays [] applied.toDays 5

/-- Art. 2(1): the three-working-day deemed receipt.
-/
def deemedReceipt (submitted : Date) : Nat :=
  addWorkingDays [] submitted.toDays 3

/-- Art. 2(1): the issue deadline is never before five days.
-/
theorem issue_not_before_five_days (applied : Date) :
    applied.toDays + 5 ≤ issueDeadline applied :=
  le_addWorkingDays [] applied.toDays 5

/-- Art. 2(1): the deemed receipt comes before the issue deadline.
-/
theorem receipt_before_issue (d : Date) :
    deemedReceipt d ≤ issueDeadline d :=
  addWorkingDays_mono [] d.toDays (by decide)

/-- Art. 2(3): the ten elements of the application. -/
inductive ApplicationElement where
  | applicantIdentity
  | declarantIdentity
  | exporterIdentity
  | goodsDescription
  | netWeight
  | cifValue
  | quality
  | clearancePlaceAndPeriod
  | repeatApplication
  | declaration
  deriving DecidableEq, Repr

/-- Art. 2(3)(a) to (j): the ten elements. -/
def applicationElements : List ApplicationElement :=
  [.applicantIdentity, .declarantIdentity, .exporterIdentity, .goodsDescription, .netWeight,
   .cifValue, .quality, .clearancePlaceAndPeriod, .repeatApplication, .declaration]

theorem applicationElements_count : applicationElements.length = 10 := rfl

theorem applicationElements_distinct : applicationElements.eraseDups.length = 10 := by decide

/-- Art. 2(4): the validity of the surveillance document, in months. -/
def surveillanceValidityMonths : Nat := 4

/-- Art. 2(4): a renewed document covers an equal period, so two periods are eight months.
-/
theorem renewal_doubles_validity :
    (((⟨2003, 9, 1⟩ : Date).addMonths surveillanceValidityMonths).addMonths
        surveillanceValidityMonths).toDays
      = (⟨2004, 5, 1⟩ : Date).toDays := by
  decide

/-! ## Art. 3: the 5 % tolerance -/

/-- Art. 3(1): a difference of less than 5 % does not preclude release, in basis points.
-/
def withinTolerance (differenceBp : Nat) : Bool :=
  decide (differenceBp < 500)

theorem just_below_tolerance : withinTolerance 499 = true := by decide

theorem at_five_percent_refused : withinTolerance 500 = false := by decide

theorem no_difference : withinTolerance 0 = true := by decide

/-! ## Art. 4 and Art. 4a: monthly figures and the 2004 accession -/

/-- Art. 4(1): the figures are communicated within the first ten days of the month.
-/
def withinFirstTenDays (dayOfMonth : Nat) : Bool :=
  decide (dayOfMonth ≤ 10)

theorem tenth_day_in_time : withinFirstTenDays 10 = true := by decide

theorem eleventh_day_late : withinFirstTenDays 11 = false := by decide

/-- Art. 4a: the ten States acceding on 1 May 2004. -/
def accedingStates2004 : List String :=
  ["Czech Republic", "Estonia", "Cyprus", "Latvia", "Lithuania", "Hungary", "Malta", "Poland",
   "Slovenia", "Slovakia"]

theorem accedingStates2004_count : accedingStates2004.length = 10 := rfl

theorem accedingStates2004_distinct : accedingStates2004.eraseDups.length = 10 := by decide

/-- Art. 4a: the accession date. -/
def accessionDate : Date := ⟨2004, 5, 1⟩

/-- Art. 4a: no import document for goods shipped before the accession date.
-/
def needsImportDocument (shippedBeforeAccession : Bool) : Bool :=
  !shippedBeforeAccession

theorem no_document_for_earlier_shipment : needsImportDocument true = false := rfl

theorem document_for_later_shipment : needsImportDocument false = true := rfl

/-! ## Art. 6: the committee -/

/-- Art. 6(2): the opinion period, three months, as a Reg 1182/71 period. -/
def committeeOpinionDeadline (consulted : Date) : Nat :=
  periodEnd [] consulted (.months 3)

/-- Art. 6(2): the period never ends before three months. -/
theorem committee_not_before_three_months (d : Date) :
    (d.addMonths 3).toDays ≤ committeeOpinionDeadline d := by
  have h := lastDay_le_periodEnd [] d (.months 3)
  simpa [Period.lastDay, committeeOpinionDeadline] using h

/-! ## Art. 7: entry into force -/

/-- Publication date, from the OJ reference ("L 216, 28.8.2003"). -/
def publicationDate : Date := ⟨2003, 8, 28⟩

/-- Art. 7: entry into force on the 15th day following publication.
-/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 15)

/-- Art. 7: the period never ends before fifteen days after publication.
-/
theorem entry_not_before_fifteenth_day :
    publicationDate.toDays + 15 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 15

/-- The double-checking period ends after entry into force.
-/
theorem entry_before_period_end :
    entryDay < periodEndDate.toDays := by
  decide

end EuLaw.Trade.RussiaSteelDoubleChecking2003
