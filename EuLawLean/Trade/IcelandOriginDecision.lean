import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Application of an EEC-Iceland Joint Committee Decision: Regulation (EEC) No 1531/82

Source: Council Regulation (EEC) No 1531/82 of 25 May 1982 on the application of Decision No 5/81
of the EEC-Iceland Joint Committee amending Protocols 1 and 2 to the Agreement between the
European Economic Community and the said State, OJ L 174, 21.6.1982, p. 9, ELI
<http://data.europa.eu/eli/reg/1982/1531/oj>, original text 31982R1531 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: for the application of the EEC-Iceland Agreement, Decision No 5/81 of the Joint
  Committee applies in the Community, its text attached to the Regulation.
* Art. 2: entry into force on the third day following publication; application with effect from
  1 January 1982.

Assumptions: the content of the amended Protocols is that of the attached Decision, not repeated
here. This is the Iceland member of the family of origin-Decision Regulations (Tunisia 561/79,
Lebanon 2742/80).
-/

namespace EuLaw.Trade.IcelandOriginDecision

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Application of the Decision (Art. 1) -/

/-- Art. 1: the Decision is numbered 5/81. -/
def decisionNumber : String := "5/81"

/-- Art. 1: the Decision applies only with its attached text. -/
def applies (attached : Bool) : Bool := attached

/-- Art. 1: with the text attached, it applies. -/
theorem applies_with_text : applies true = true := rfl

/-- Art. 1: without it, it does not. -/
theorem not_applies_without_text : applies false = false := rfl

/-- Art. 1: the two Protocols amended. -/
def amendedProtocols : List Nat := [1, 2]

/-- Art. 1: two Protocols are amended. -/
theorem protocol_count : amendedProtocols.length = 2 := rfl

/-! ## Entry into force and application (Art. 2) -/

/-- Art. 2: entry into force on the third day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 3)

/-- Art. 2: entry into force is at least three days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 3 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 3

/-- Art. 2: the OJ publication of 21 June 1982. -/
def publication : Date := ⟨1982, 6, 21⟩

/-- Art. 2: application with effect from 1 January 1982. -/
def applicationDate : Date := ⟨1982, 1, 1⟩

/-- Art. 2: the application date precedes the publication, so the Regulation applies
    retroactively. -/
theorem retroactive : applicationDate.toDays < publication.toDays := by decide

/-- Art. 2: the gap between application and publication is over five months, so more than 150
    days. -/
theorem gap_over_150 : 150 < publication.toDays - applicationDate.toDays := by decide

/-- Art. 2: a date between application and publication (1 April 1982) is covered. -/
theorem april_covered : applicationDate.toDays ≤ (⟨1982, 4, 1⟩ : Date).toDays := by decide

/-- Art. 2: a date before application (31 December 1981) is not. -/
theorem december_1981_not : ¬ (applicationDate.toDays ≤ (⟨1981, 12, 31⟩ : Date).toDays) := by
  decide

/-- Art. 2: entry into force in June 1982 comes after the application date, so the Regulation
    applies to a period already begun. -/
theorem entry_after_application (hol : List Date) :
    applicationDate.toDays < entryDate hol publication := by
  have h := entryDate_ge hol publication
  have hr := retroactive
  omega

end EuLaw.Trade.IcelandOriginDecision
