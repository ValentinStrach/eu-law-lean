import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Implementation of the EEC-Iceland Decision No 1/89 on the origin rules:
Council Regulation (EEC) No 2840/89

Source: Council Regulation (EEC) No 2840/89 of 18 September 1989 on the implementation of
Decision No 1/89 of the EEC-Iceland Joint Committee amending Protocol 3 concerning the
definition of the concept of originating products and methods of administrative
cooperation, OJ L 278, 27.9.1989, p. 9, ELI
<http://data.europa.eu/eli/reg/1989/2840/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Decision No 1/89 applies in the Community; it applies from 1 January 1988, the
  date of the introduction of the harmonized system into the origin rules, so
  retroactively.
* Art. 2: two tasks are adopted under the committee procedure of Art. 14 of Regulation
  802/68: (a) the Community's common position for the Joint Committee decisions on the
  review of the HS changes, (b) the implementation in the Community of those decisions.
* Art. 3: entry into force on the third day following publication (OJ of
  27 September 1989, so 30 September 1989).
* Decision No 1/88, implemented by Regulation 1957/88, provided the Joint Declaration
  under which the HS review takes place.

Assumptions: none. Not modelled: the text of the attached Decision, which is not
reproduced in the retrieved CELEX text.
-/

namespace EuLaw.Trade.IcelandOriginRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Retroactive application (Arts. 1 and 3) -/

/-- The application date of Art. 1: 1 January 1988, the HS introduction. -/
def appliesFrom : Date := ⟨1988, 1, 1⟩

/-- Publication in the Official Journal on 27 September 1989. -/
def published : Date := ⟨1989, 9, 27⟩

/-- Entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Entered into force on 30 September 1989. -/
theorem entry_eq : entryDate = ⟨1989, 9, 30⟩ := by decide

/-- Art. 1 and Art. 3: the application precedes the entry into force by 638 days. -/
theorem retroactive_span : entryDate.toDays - appliesFrom.toDays = 638 := by decide

/-- The application is retroactive. -/
theorem retroactive : appliesFrom.toDays < entryDate.toDays := by decide

/-- Whether a date is covered by the retroactive application. -/
def covered (d : Date) : Bool := decide (appliesFrom.toDays ≤ d.toDays)

/-- The HS introduction date itself is covered. -/
theorem hs_date_covered : covered ⟨1988, 1, 1⟩ = true := by decide

/-- The day before is not. -/
theorem before_not_covered : covered ⟨1987, 12, 31⟩ = false := by decide

/-! ## Committee tasks (Art. 2) -/

/-- The two tasks under the committee procedure: the common position and the
    implementation. -/
inductive CommitteeTask where
  /-- The Community's common position for the Joint Committee decisions. -/
  | commonPosition
  /-- The implementation of those decisions. -/
  | implementation
  deriving DecidableEq, Repr

/-- Two tasks. -/
def committeeTasks : List CommitteeTask := [.commonPosition, .implementation]

/-- Two. -/
theorem task_count : committeeTasks.length = 2 := rfl

/-- The two tasks are distinct. -/
theorem tasks_distinct : committeeTasks.eraseDups.length = 2 := by decide

/-- Both go through the Art. 14 committee of Regulation 802/68. -/
def committeeRoute (_ : CommitteeTask) : String := "Art. 14 of Regulation (EEC) No 802/68"

/-- The two tasks share the same committee. -/
theorem same_committee (a b : CommitteeTask) : committeeRoute a = committeeRoute b := rfl

end EuLaw.Trade.IcelandOriginRules
