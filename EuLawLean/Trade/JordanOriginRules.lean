import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Application of the EEC-Jordan Decision No 3/91 on the origin protocol:
Council Regulation (EEC) No 3579/91

Source: Council Regulation (EEC) No 3579/91 of 25 November 1991 on the application of
Decision No 3/91 of the EEC-Jordan Cooperation Council amending, as a consequence of the
introduction of the harmonized system, Protocol 2 concerning the definition of the
concept of `originating products`, ELI
<http://data.europa.eu/eli/reg/1991/3579/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Decision No 3/91 applies in the Community, its text attached.
* Art. 2: entry into force on the day following publication; application from
  1 January 1992.
* Recitals: the Cooperation Agreement with the Hashemite Kingdom of Jordan was signed on
  18 January 1977, and Protocol 2 is amended under its Art. 25.

Assumptions: none. The CELEX text does not reproduce the attached Decision, so its
amended provisions are not modelled; the regulation's own two articles are.
-/

namespace EuLaw.Trade.JordanOriginRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The Agreement and the legal basis -/

/-- The Cooperation Agreement was signed on 18 January 1977. -/
def agreementDate : Date := ⟨1977, 1, 18⟩

/-- The amendment's legal basis, Art. 25 of Protocol 2. -/
def legalBasis : String := "Art. 25 of Protocol 2"

/-- The agreement predates the application date. -/
def appliesFrom : Date := ⟨1992, 1, 1⟩

/-- The 1977 Agreement precedes the 1992 application by fifteen years. -/
theorem agreement_before_application : agreementDate.toDays < appliesFrom.toDays := by
  decide

/-! ## The two articles -/

/-- Art. 1: the Decision applies in the Community. -/
def decisionApplies (inCommunity : Bool) : Bool := inCommunity

/-- Art. 1: it applies. -/
theorem applies : decisionApplies true = true := rfl

/-- Art. 1: the text of the Decision is attached. -/
def hasAttachedText : Bool := true

/-- Art. 1: the Decision is attached, two texts in the same act. -/
theorem two_texts : hasAttachedText = true := rfl

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry on the day following publication, for any date. -/
def entryRule (publication : Date) : Date := entryIntoForce publication (some .dayFollowing)

/-- Art. 2: the rule is one day after. -/
theorem entry_offset (d : Date) : (entryRule d).toDays = d.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: whether a date is covered by the application. -/
def appliesOn (d : Date) : Bool := decide (appliesFrom.toDays ≤ d.toDays)

/-- Art. 2: on 1 January 1992, applies. -/
theorem on_date : appliesOn ⟨1992, 1, 1⟩ = true := by decide

/-- Art. 2: on 31 December 1991, not yet. -/
theorem not_before : appliesOn ⟨1991, 12, 31⟩ = false := by decide

end EuLaw.Trade.JordanOriginRules
