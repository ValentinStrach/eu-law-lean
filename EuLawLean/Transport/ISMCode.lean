import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 336/2006: implementation of the ISM Code

Source: Regulation (EC) No 336/2006 of the European Parliament and of the Council of
15 February 2006 on the implementation of the International Safety Management Code within the
Community and repealing Council Regulation (EC) No 3051/95, consolidated version of
26 July 2019 (`02006R0336-20190726`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02006R0336-20190726>) on 17 December 2026.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here). It repeals Regulation 3051/95 with
  effect from 24 March 2006 (Art. 13) and applies fully to ships not already covered from
  24 March 2008 (Art. 14).

## Provisions modelled

* Art. 8(1): the five-year validity of the Document of Compliance and of the Safety Management
  Certificate, the boundary proved (last valid day accepted, the next refused).
* Art. 10: the two-year reporting cycle and the six-month consolidated report period, proved
  shorter than the cycle.
* Art. 13: the repeal effective 24 March 2006, and certificates issued before that date valid
  until their expiry or next endorsement, both stops proved.
* Art. 14: entry into force on the twentieth day following publication, proved as an offset for
  any publication date (the OJ date is not stated in the consolidated text and is not assumed),
  and the application date of 24 March 2008 for ships not already covered, proved to be exactly
  two years after the repeal date.

## Assumptions and readings

* Dates are compared as day numbers; certificate validity is computed with `addMonths`.
* The ISM Code itself (Annex I) and the ship-type scope of Art. 3 are documented, not modelled:
  the Code's Parts A and B are an international standard reproduced in the Annex.
* Not modelled: Arts. 1 to 7, 9, 11, 11a and 12 (objective, definitions, scope, requirements,
  certification, derogation, penalties, amendments and committee).
-/

namespace EuLaw.Transport.ISMCode

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 8(1): certificate validity -/

/-- Five years of validity, in months. -/
def validityMonths : Nat := 60

/-- The last day of validity of a certificate issued on a date. -/
def lastValidDay (issued : Date) : Date :=
  issued.addMonths validityMonths

/-- A certificate issued on 1 January 2026 is valid on 1 January 2031. -/
theorem valid_on_last_day :
    decide (⟨2031, 1, 1⟩ ≤ lastValidDay ⟨2026, 1, 1⟩) = true := by decide

/-- It is not valid the day after. -/
theorem invalid_after :
    decide (⟨2031, 1, 2⟩ ≤ lastValidDay ⟨2026, 1, 1⟩) = false := by decide

/-- An earlier check is valid. -/
theorem valid_earlier :
    decide (⟨2029, 6, 30⟩ ≤ lastValidDay ⟨2026, 1, 1⟩) = true := by decide

/-! ## Art. 10: reporting -/

/-- Art. 10(1): Member States report every two years. -/
def reportingCycleMonths : Nat := 24

/-- Art. 10(3): the Commission's consolidated report comes within six months. -/
def consolidatedReportMonths : Nat := 6

/-- The consolidated report period is shorter than the reporting cycle. -/
theorem consolidated_shorter : consolidatedReportMonths < reportingCycleMonths := by decide

/-- Four consolidated reports fit in one cycle exactly, the fifth does not. -/
theorem four_in_one_cycle : 4 * consolidatedReportMonths ≤ reportingCycleMonths := by decide
theorem five_over_one_cycle : reportingCycleMonths < 5 * consolidatedReportMonths := by decide

/-! ## Art. 13: repeal and old certificates -/

/-- Art. 13(1): the repeal is effective on 24 March 2006. -/
def repealDate : Date := ⟨2006, 3, 24⟩

/-- Art. 13(2): an old certificate is valid until it expires or is endorsed. -/
def stillValid (expired endorsed : Bool) : Bool :=
  !expired && !endorsed

/-- An unexpired, unendorsed certificate remains valid. -/
theorem remains_valid : stillValid false false = true := rfl

/-- Expiry ends it. -/
theorem expiry_ends : stillValid true false = false := rfl

/-- An endorsement ends it (the next validity starts from the endorsement). -/
theorem endorsement_ends : stillValid false true = false := rfl

/-! ## Art. 14: entry into force and application -/

/-- Art. 14: entry into force on the twentieth day following publication. -/
def entryOn (publication : Date) : Date := entryIntoForce publication (some .twentiethDay)

/-- The offset lemma, for any publication date. -/
theorem entryOn_offset (publication : Date) : (entryOn publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 14: cargo and passenger ships not already covered apply from 24 March 2008. -/
def applicationDate : Date := ⟨2008, 3, 24⟩

/-- The application date is exactly two years after the repeal date. -/
theorem two_years_after_repeal : applicationDate = repealDate.addMonths 24 := by decide

/-- The repeal precedes the application date. -/
theorem repeal_before_application : repealDate < applicationDate := by decide

end EuLaw.Transport.ISMCode
