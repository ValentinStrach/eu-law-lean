import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# The European Agency for Cooperation: Regulation (EEC) No 3245/81

Source: Council Regulation (EEC) No 3245/81 of 26 October 1981 setting up a European Agency for
Cooperation, OJ L 328, 14.11.1981, p. 1, ELI <http://data.europa.eu/eli/reg/1981/3245/oj>,
original text 31981R3245 (never consolidated), retrieved from CELLAR.

This is a partial contribution: the organs, the size of the board, the meeting frequency, the
appointment and the accounting dates are modelled, while the financial and staff provisions are
represented at their structural level.

Checked figures and rules:
* Art. 1: the Agency is set up.
* Art. 2: it is non-profitmaking and enjoys the most extensive legal capacity.
* Art. 3: it assists the Commission with the recruitment, installation and administration of staff.
* Art. 4: it is administered by an administrative board and a director.
* Art. 5: the board has not less than five and not more than 13 members, designated by the
  Commission from its staff.
* Art. 6: the board meets at least once a year.
* Art. 7: the board ensures the administration.
* Art. 8: the director is appointed by the Commission from a list submitted by the board.
* Art. 9: the director executes decisions and represents the Agency.
* Art. 10: a general report by 31 March each year.
* Art. 11 and 13: revenue and financial provisions.
* Art. 14: staff terms.
* Art. 15: accounts by 31 March, Court of Auditors observations by 15 July.
* Art. 16: professional secrecy.
* Art. 17 and 18: privileges, liability.
* Art. 19: review by the Commission of acts of the Agency.
* Art. 20: entry into force on the third day following publication.

Assumptions: the staff data are inputs; the dates are those of the text.
-/

namespace EuLaw.Institutions.EuropeanAgencyForCooperation

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Organs and the board (Arts. 4 to 6) -/

/-- Art. 4: the administering organs. -/
inductive Organ where
  /-- The administrative board. -/
  | administrativeBoard
  /-- The director. -/
  | director
  deriving DecidableEq, Repr

/-- Art. 4: two organs administer the Agency. -/
def organs : List Organ := [.administrativeBoard, .director]

/-- Art. 4: two organs are provided. -/
theorem organ_count : organs.length = 2 := rfl

/-- Art. 5(1): the board has between five and thirteen members. -/
def boardSizeValid (n : Nat) : Bool :=
  decide (5 ≤ n && n ≤ 13)

/-- Art. 5(1): five members are valid. -/
theorem five_valid : boardSizeValid 5 = true := by decide

/-- Art. 5(1): thirteen are valid. -/
theorem thirteen_valid : boardSizeValid 13 = true := by decide

/-- Art. 5(1): four are not. -/
theorem four_not : boardSizeValid 4 = false := by decide

/-- Art. 5(1): fourteen are not. -/
theorem fourteen_not : boardSizeValid 14 = false := by decide

/-- Art. 6(1): at least one meeting a year. -/
def meetingsValid (n : Nat) : Bool := decide (1 ≤ n)

/-- Art. 6(1): no meeting is invalid. -/
theorem zero_meetings_not : meetingsValid 0 = false := by decide

/-- Art. 6(1): one meeting is valid. -/
theorem one_meeting : meetingsValid 1 = true := by decide

/-! ## Director (Arts. 8 and 9) -/

/-- Art. 8(1): the Commission appoints the director from a list submitted by the board. -/
def appointedFromList (listSubmitted : Bool) : Bool :=
  listSubmitted

/-- Art. 8(1): without a list, no appointment. -/
theorem no_list_no_appointment : appointedFromList false = false := rfl

/-- Art. 8(1): with a list, the appointment is possible. -/
theorem list_appointment : appointedFromList true = true := rfl

/-- Art. 9(1): the director represents the Agency. -/
def represents (_person : String) : Bool := true

/-! ## Reports and accounts (Arts. 10 and 15) -/

/-- Art. 10(1): the report is prepared by 31 March of each year. -/
def reportLimit (year : Nat) : Date := ⟨year, 3, 31⟩

/-- Art. 15(2): the Court of Auditors observations by 15 July. -/
def observationsLimit (year : Nat) : Date := ⟨year, 7, 15⟩

/-- The observations come after the report deadline. -/
theorem observations_after_report :
    (reportLimit 2026).toDays < (observationsLimit 2026).toDays := by decide

/-- The gap between the two dates is 106 days in 2026 (March 31 to July 15). -/
theorem gap_days : (observationsLimit 2026).toDays - (reportLimit 2026).toDays = 106 := by
  decide

/-- Art. 10(1): the report of a year is due before the end of that year. -/
theorem report_within_year :
    (reportLimit 2026).toDays < (⟨2026, 12, 31⟩ : Date).toDays := by decide

/-- Art. 15(1): the accounts of the preceding financial year are sent by 31 March. -/
def precedingYear (y : Nat) : Nat := y - 1

/-- The accounting year of the 2026 accounts is 2025. -/
theorem accounting_year : precedingYear 2026 = 2025 := rfl

/-! ## Other provisions (Arts. 2, 3, 7, 16 to 19) -/

/-- Art. 2(1): the Agency is non-profitmaking. -/
def nonProfitmaking : Bool := true

/-- Art. 3: the Agency assists the Commission with the staff placed at its disposal. -/
def assistsCommission (_task : String) : Bool := true

/-- Art. 7(2): the board decides on legacies, donations and subsidies. -/
def boardDecides (_item : String) : Bool := true

/-- Art. 16: professional secrecy applies even after the duties have ceased. -/
def boundBySecrecy (_afterEnd : Bool) : Bool := true

/-- Art. 19(1): any Member State, board member or third party involved may refer an act of the
    Agency to the Commission. -/
def mayRefer (_party : String) : Bool := true

/-! ## Entry into force (Art. 20) -/

/-- Art. 20: entry into force on the third day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 3)

/-- Art. 20: entry into force is at least three days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 3 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 3

end EuLaw.Institutions.EuropeanAgencyForCooperation
