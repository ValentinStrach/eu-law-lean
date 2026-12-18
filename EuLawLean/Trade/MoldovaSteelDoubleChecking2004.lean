import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Council Regulation (EC) No 1762/2004: double-checking system for Moldovan steel

Source: Council Regulation (EC) No 1762/2004 of 24 September 2004 on administering of the
double-checking system without quantitative limits in respect of the export of certain steel
products from the Republic of Moldova to the European Community, OJ L 315, 14.10.2004, p. 1,
<https://eur-lex.europa.eu/eli/reg/2004/1762/oj>, text of CELEX 32004R1762 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32004R1762>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1(1): for the period 29 October 2004 to 31 December 2006, imports of the Annex I steel
  products need a surveillance document.
* Art. 1(2): an export document is also required, its original presented not later than 31 March
  of the year following shipment.
* Art. 1(5): goods shipped before 29 October 2004 are excluded, shipment being the date of
  loading.
* Art. 2(1): the surveillance document is issued automatically, free of charge, within five
  working days of the application, deemed received no later than three working days after
  submission.
* Art. 2(3): the application has ten elements (a) to (j).
* Art. 2(4): the surveillance document is valid four months and renewable for an equal period.
* Art. 3(1): a difference of less than 5 % in unit price, value or quantity does not preclude
  release for free circulation.
* Art. 4(1): within the first ten days of each month the Member States communicate the
  preceding month's figures.
* Art. 6(2): the committee opinion period is three months.
* Art. 7: entry into force on the 15th day following publication.

Assumptions and readings:
* The OJ of 14 October 2004 being a Thursday, the fifteenth day is Friday 29 October 2004, the
  very first day of the double-checking period; this is proved rather than assumed.
* Working days are counted with `addWorkingDays`, without holidays.
* The 5 % tolerance is strict, in basis points.
* The Annexes (product list, specimens, authorities) are not modelled.
-/

namespace EuLaw.Trade.MoldovaSteelDoubleChecking2004

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments

/-! ## Art. 1: the period -/

/-- Art. 1(1): first day of the period. -/
def applicationStart : Date := ⟨2004, 10, 29⟩

/-- Art. 1(1): last day of the period. -/
def applicationEnd : Date := ⟨2006, 12, 31⟩

/-- Art. 1(1): the period is not empty. -/
theorem application_period : applicationStart.toDays < applicationEnd.toDays := by decide

/-- Art. 1(5): goods shipped on or after the start are covered. -/
def covered (shipped : Date) : Bool :=
  decide (applicationStart.toDays ≤ shipped.toDays)

theorem last_day_before_excluded : covered ⟨2004, 10, 28⟩ = false := by decide

theorem first_day_covered : covered ⟨2004, 10, 29⟩ = true := by decide

/-- Art. 1(2): the presentation deadline. -/
def presentationDeadline (shipmentYear : Nat) : Date :=
  ⟨shipmentYear + 1, 3, 31⟩

/-- Art. 1(2): the presentation deadline comes after the shipment year.
-/
theorem presentation_after_year :
    (⟨2004, 12, 31⟩ : Date).toDays < (presentationDeadline 2004).toDays := by decide

/-! ## Art. 2: the surveillance document -/

/-- Art. 2(1): the five-working-day issue deadline. -/
def issueDeadline (applied : Date) : Nat :=
  addWorkingDays [] applied.toDays 5

/-- Art. 2(1): the three-working-day deemed receipt. -/
def deemedReceipt (submitted : Date) : Nat :=
  addWorkingDays [] submitted.toDays 3

theorem issue_not_before_five_days (applied : Date) :
    applied.toDays + 5 ≤ issueDeadline applied :=
  le_addWorkingDays [] applied.toDays 5

/-- Art. 2(1): the deemed receipt is no later than the issue deadline. -/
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
    (((⟨2004, 11, 1⟩ : Date).addMonths surveillanceValidityMonths).addMonths
        surveillanceValidityMonths).toDays
      = (⟨2005, 7, 1⟩ : Date).toDays := by
  decide

/-! ## Art. 3: the 5 % tolerance -/

/-- Art. 3(1): a difference of less than 5 % does not preclude release, in basis points.
-/
def withinTolerance (differenceBp : Nat) : Bool :=
  decide (differenceBp < 500)

theorem just_below_tolerance : withinTolerance 499 = true := by decide

theorem at_five_percent_refused : withinTolerance 500 = false := by decide

/-! ## Art. 4: monthly communication -/

/-- Art. 4(1): the figures are communicated within the first ten days of the month.
-/
def withinFirstTenDays (dayOfMonth : Nat) : Bool :=
  decide (dayOfMonth ≤ 10)

theorem tenth_day_in_time : withinFirstTenDays 10 = true := by decide

theorem eleventh_day_late : withinFirstTenDays 11 = false := by decide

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

/-- Publication date, from the OJ header ("14.10.2004"). -/
def publicationDate : Date := ⟨2004, 10, 14⟩

/-- Art. 7: the fifteenth-day period. -/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 15)

/-- Art. 7: the period never ends before fifteen days after publication.
-/
theorem entry_not_before_fifteenth_day :
    publicationDate.toDays + 15 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 15

/-- Art. 1 and Art. 7: entry into force falls on the first day of the double-checking period.
-/
theorem entry_is_period_start : entryDay = applicationStart.toDays := by
  decide

end EuLaw.Trade.MoldovaSteelDoubleChecking2004
