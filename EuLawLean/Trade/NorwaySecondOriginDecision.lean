import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Application of a second EEC-Norway Joint Committee Decision: Regulation (EEC) No 3618/82

Source: Council Regulation (EEC) No 3618/82 of 21 December 1982 on the application of Decision
No 3/82 of the EEC-Norway Joint Committee amending Protocols 1 and 2 to the Agreement between the
European Economic Community and the said State, OJ L 382, 31.12.1982, p. 13, ELI
<http://data.europa.eu/eli/reg/1982/3618/oj>, original text 31982R3618 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: for the application of the EEC-Norway Agreement, Decision No 3/82 of the Joint
  Committee applies in the Community, its text attached.
* Art. 2: entry into force on the third day following publication; application with effect from
  1 January 1982.

Assumptions: the content of the amended Protocols is that of the attached Decision, not repeated
here. This is the second Norway Decision modelled, after Decision 5/81 applied by Regulation
1532/82.
-/

namespace EuLaw.Trade.NorwaySecondOriginDecision

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Application of the Decision (Art. 1) -/

/-- Art. 1: the Decision is numbered 3/82. -/
def decisionNumber : String := "3/82"

/-- Art. 1: the partner State. -/
def partner : String := "Norway"

/-- Art. 1: the Decision applies only with its attached text. -/
def applies (attached : Bool) : Bool := attached

/-- Art. 1: with the text attached, it applies. -/
theorem applies_with_text : applies true = true := rfl

/-- Art. 1: without it, it does not. -/
theorem not_applies_without_text : applies false = false := rfl

/-- The two Norway Decisions modelled, the one of Regulation 1532/82 and this one. -/
def norwayDecisions : List (String × String) :=
  [("Norway", "5/81"), ("Norway", "3/82")]

/-- Two Norway Decisions are recorded. -/
theorem two_decisions : norwayDecisions.length = 2 := rfl

/-- They have the same partner. -/
theorem same_partner : (norwayDecisions.map (·.1)).Nodup = false := by decide

/-- But different Decision numbers. -/
theorem distinct_numbers : (norwayDecisions.map (·.2)).Nodup := by decide

/-! ## Entry into force and application (Art. 2) -/

/-- Art. 2: entry into force on the third day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 3)

/-- Art. 2: entry into force is at least three days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 3 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 3

/-- Art. 2: the OJ publication of 31 December 1982. -/
def publication : Date := ⟨1982, 12, 31⟩

/-- Art. 2: application from 1 January 1982. -/
def applicationDate : Date := ⟨1982, 1, 1⟩

/-- Art. 2: the application precedes the publication by almost a year, so the Regulation is
    strongly retroactive. -/
theorem retroactive : applicationDate.toDays < publication.toDays := by decide

/-- Art. 2: the gap is 364 days. -/
theorem gap_days : publication.toDays - applicationDate.toDays = 364 := by decide

/-- Art. 2: the gap is more than eleven months, so more than 330 days. -/
theorem over_eleven_months : 330 < publication.toDays - applicationDate.toDays := by decide

/-- Art. 2: a date in the middle of the year (1 July 1982) is covered. -/
theorem july_covered : applicationDate.toDays ≤ (⟨1982, 7, 1⟩ : Date).toDays := by decide

/-- Art. 2: a date of 1981 is not. -/
theorem december_1981_not : ¬ (applicationDate.toDays ≤ (⟨1981, 12, 31⟩ : Date).toDays) := by
  decide

/-- Art. 2: entry into force in January 1983 comes after the application date. -/
theorem entry_after_application (hol : List Date) :
    applicationDate.toDays < entryDate hol publication := by
  have h := entryDate_ge hol publication
  have hr := retroactive
  omega

end EuLaw.Trade.NorwaySecondOriginDecision
