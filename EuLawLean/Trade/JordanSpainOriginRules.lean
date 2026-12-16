import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Application of the EEC-Jordan Decision No 4/91 on the origin protocol:
Council Regulation (EEC) No 3580/91

Source: Council Regulation (EEC) No 3580/91 of 25 November 1991 on the application of
Decision No 4/91 of the EEC-Jordan Cooperation Council amending, on account of the
accession of Spain and Portugal, the Protocol concerning the definition of the concept of
`originating products`, ELI <http://data.europa.eu/eli/reg/1991/3580/oj>, original text
(never consolidated), retrieved from CELLAR. Sibling of Regulation 3579/91 (Decision
No 3/91).

Checked figures and rules:
* Art. 1: Decision No 4/91 applies in the Community, its text attached.
* Art. 2: entry into force on the day of publication (not the day after, unlike the
  sibling Regulation 3579/91); application from 1 January 1992.

Assumptions: none. The attached Decision is not reproduced in the CELEX text, so its
amended provisions are not modelled.
-/

namespace EuLaw.Trade.JordanSpainOriginRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Application (Art. 1) -/

/-- Art. 1: the Decision applies in the Community. -/
def decisionApplies (inCommunity : Bool) : Bool := inCommunity

/-- Art. 1: it does. -/
theorem applies : decisionApplies true = true := rfl

/-- Art. 1: the Decision's text is attached. -/
def attachedText : Bool := true

/-! ## Dates (Art. 2) -/

/-- Art. 2: the application date, 1 January 1992. -/
def appliesFrom : Date := ⟨1992, 1, 1⟩

/-- Art. 2: whether a date is covered. -/
def appliesOn (d : Date) : Bool := decide (appliesFrom.toDays ≤ d.toDays)

/-- Art. 2: on 1 January 1992, applies. -/
theorem on_date : appliesOn ⟨1992, 1, 1⟩ = true := by decide

/-- Art. 2: on 31 December 1991, not yet. -/
theorem not_before : appliesOn ⟨1991, 12, 31⟩ = false := by decide

/-- Art. 2: entry on the day of publication, so for any publication date d, the entry
    is d itself (the dayOfPublication rule). -/
def entryRule (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- Art. 2: the entry is the publication date. -/
theorem entry_is_publication (d : Date) : entryRule d = d := rfl

/-- Art. 2: the entry does not wait one day, unlike the sibling Regulation 3579/91,
    whose Art. 2 uses the day following. -/
theorem no_day_delay : entryRule ⟨1991, 11, 25⟩ = ⟨1991, 11, 25⟩ := rfl

end EuLaw.Trade.JordanSpainOriginRules
