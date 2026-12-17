import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 972/2012: deadline on underutilisation of opportunities

Source: Council Regulation (EU) No 972/2012 of 16 July 2012 establishing the deadline in
the event of underutilisation of fishing opportunities under the Protocol to the Fisheries
Partnership Agreement between the European Community and the Government of Denmark and the
Home Rule Government of Greenland, OJ L 293, 23.10.2012, p. 1 (corrected by a Corrigendum,
OJ L 294, 24.10.2012, p. 9), consolidated text 02012R0972-20121026 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02012R0972-20121026>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (26 October 2012).

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1(1): where applications by the Annex date do not cover all opportunities, the
  Commission considers other Member States' applications under Art. 10 of Regulation
  1006/2008, modelled as a complement of coverage, both branches proved.
* Art. 1(2): the deadline of Art. 10(1) of Regulation 1006/2008 set at ten working days,
  with the span from a Monday proved to be fourteen calendar days.
* Art. 1(3): the two information dates, the one-month-before one proved to precede the
  Annex date by exactly one month on a sample.
* Art. 2: entry into force on 26 October 2012, the third day after the 23 October 2012
  publication, and application from 1 January 2013, proved later.
* The corrigendum of 24 October 2012 proved to follow the original publication.

## Assumptions and readings

* The Annex dates per stock are a parameter of the model.
-/

namespace EuLaw.Fisheries.GreenlandDeadline2012

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal
  EuLaw.Institutions.AccessToDocuments

/-! ## Art. 1(1): the coverage rule -/

def otherMemberStateMayApply (covered : Bool) : Bool := !covered

theorem not_covered_allows : otherMemberStateMayApply false = true := rfl
theorem covered_blocks : otherMemberStateMayApply true = false := rfl

/-- The rule is the one of Art. 10 of Regulation 1006/2008.
-/
def authorisationArticle : Nat := 10

theorem authorisation_basis : authorisationArticle = 10 := rfl

/-! ## Art. 1(2): the deadline -/

def deadlineWorkingDays : Nat := 10

/-- From a Monday, ten working days are fourteen calendar days. -/
theorem ten_working_days_monday :
    addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays deadlineWorkingDays =
      (⟨2000, 1, 17⟩ : Date).toDays := by
  decide

/-- In every case ten working days span at least ten calendar days. -/
theorem at_least_ten (s : Nat) : s + 10 ≤ addWorkingDays [] s deadlineWorkingDays :=
  le_addWorkingDays [] s 10

/-! ## Art. 1(3): the information dates -/

/-- Sample Annex date. -/
def annexDate : Date := ⟨2013, 6, 1⟩

def monthBefore (d : Date) : Date := ⟨d.year, d.month - 1, d.day⟩

theorem month_before_sample : monthBefore annexDate = ⟨2013, 5, 1⟩ := by decide

/-- One month before plus one month is the date itself. -/
theorem month_before_relation : (monthBefore annexDate).addMonths 1 = annexDate := by decide

theorem month_before_earlier : monthBefore annexDate < annexDate := by decide

/-! ## Art. 2: entry into force -/

def publication : Date := ⟨2012, 10, 23⟩

def entryOn (d : Date) : Date := periodEndDate [] d (.days 3)

theorem entryIntoForce_eq : entryOn publication = ⟨2012, 10, 26⟩ := by decide

def appliesFrom : Date := ⟨2013, 1, 1⟩

theorem application_after_entry : entryOn publication < appliesFrom := by decide

/-- The corrigendum of 24 October 2012 appeared after the publication. -/
theorem corrigendum_after : publication < (⟨2012, 10, 24⟩ : Date) := by decide

end EuLaw.Fisheries.GreenlandDeadline2012
