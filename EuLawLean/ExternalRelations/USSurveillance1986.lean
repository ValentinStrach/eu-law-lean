import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EEC) No 1909/86: surveillance on imports from the United States

Source: Council Regulation (EEC) No 1909/86 of 16 June 1986 introducing surveillance on imports
of certain products originating in the United States of America, OJ L 165, 21.6.1986, p. 1,
<https://eur-lex.europa.eu/eli/reg/1986/1909/oj>, text of CELEX 31986R1909 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31986R1909>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: the Annex products of United States origin are subject to retrospective Community
  surveillance, based on import declarations or equivalent documents.
* Art. 2(1): the Member States communicate to the Commission, within the first 10 days of each
  month, the quantities and statistical values of the imports actually carried out during the
  month preceding the immediately preceding month, by NIMEXE heading.
* Art. 2(2): the first communication, not later than 10 July 1986, covers the imports of May.
* Art. 3: entry into force on the day of publication.
* Annex: the CCT headings concerned, including fruit juices of heading 20.07, split at a value
  of 30 ECU per 100 kg net weight.

Assumptions and readings:
* The two-month reporting lag is modelled on month numbers: the report in month m covers month
  m - 2.
* The 30 ECU threshold is kept in cents (3000).
-/

namespace EuLaw.ExternalRelations.USSurveillance1986

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the surveillance -/

/-- Art. 1: the surveillance is retrospective, based on import declarations.
-/
def basedOnDeclarations : Bool := true

theorem declarations : basedOnDeclarations = true := rfl

/-- A sample of the Annex CCT headings read from the text.
-/
def productsSample : List String :=
  ["02.01", "04.06", "06.04", "08.12", "12.01", "15.02", "20.07", "21.07", "22.03", "22.05"]

theorem productsSample_count : productsSample.length = 10 := rfl

theorem productsSample_distinct : productsSample.eraseDups.length = 10 := by decide

/-- The Annex: the value threshold of fruit juices of heading 20.07, in cents per 100 kg.
-/
def juiceValueThresholdCents : Nat := 3000

/-- The Annex: the branch "of a value exceeding 30 ECU" is strict.
-/
def exceedsJuiceThreshold (valueCents : Nat) : Bool :=
  decide (juiceValueThresholdCents < valueCents)

theorem at_threshold_not_exceeding : exceedsJuiceThreshold 3000 = false := by decide

theorem above_threshold_exceeding : exceedsJuiceThreshold 3001 = true := by decide

/-! ## Art. 2: the monthly communication -/

/-- Art. 2(1): the communicated month for a report made in month `m`, 1 to 12.
-/
def reportedMonth (reportMonth : Nat) : Nat :=
  reportMonth - 2

/-- Art. 2(2): the report of July covers May.
-/
theorem july_reports_may : reportedMonth 7 = 5 := by decide

/-- Art. 2(1): the lag is exactly two months.
-/
theorem two_month_lag (m : Nat) (h : 2 ≤ m) : reportedMonth m + 2 = m := by
  unfold reportedMonth
  omega

/-- Art. 2(1): the communication is made within the first ten days of the month.
-/
def withinFirstTenDays (dayOfMonth : Nat) : Bool :=
  decide (dayOfMonth ≤ 10)

theorem tenth_day_in_time : withinFirstTenDays 10 = true := by decide

theorem eleventh_day_late : withinFirstTenDays 11 = false := by decide

/-- Art. 2(2): the first communication deadline.
-/
def firstReportDeadline : Date := ⟨1986, 7, 10⟩

/-- Art. 2(2): the first covered month starts 1 May 1986.
-/
def firstCoveredMonthStart : Date := ⟨1986, 5, 1⟩

/-- Art. 2(2): the first report comes after the covered month has started.
-/
theorem first_report_after_month :
    firstCoveredMonthStart.toDays < firstReportDeadline.toDays := by
  decide

/-! ## Art. 3: entry into force -/

/-- Publication date, from the OJ header ("21.6.1986").
-/
def publicationDate : Date := ⟨1986, 6, 21⟩

/-- Art. 3: entry into force on the day of publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .dayOfPublication)

theorem entry_is_publication : entryDate = publicationDate := rfl

/-- Art. 2 and Art. 3: the first report comes after entry into force.
-/
theorem first_report_after_entry : entryDate.toDays < firstReportDeadline.toDays := by
  decide

end EuLaw.ExternalRelations.USSurveillance1986
