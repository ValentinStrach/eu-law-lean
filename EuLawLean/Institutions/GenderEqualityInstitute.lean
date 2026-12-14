import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The European Institute for Gender Equality: Regulation (EC) No 1922/2006

Source: Regulation (EC) No 1922/2006 of the European Parliament and of the Council of
20 December 2006 on establishing a European Institute for Gender Equality, OJ L 403,
30.12.2006, p. 9, ELI <http://data.europa.eu/eli/reg/2006/1922/oj>, consolidated text
02006R1922-20070119, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Institute is established.
* Art. 2: its objectives, contributing to and strengthening gender equality and mainstreaming.
* Art. 3: its tasks, information, research, tools and dialogue.
* Art. 4: areas of activity and working methods.
* Art. 5: legal personality and the most extensive capacity.
* Art. 6: independence in the public interest.
* Art. 7: access to documents under Regulation 1049/2001, with implementation arrangements by the Management Board.
* Art. 8: agreements with international organisations and third countries.
* Art. 9: the Institute comprises a Management Board, an Experts' Forum, and a Director with staff.
* Art. 10: the Management Board, with eighteen representatives appointed by the Council, one Commission representative and others.
* Art. 11: the Experts' Forum, one representative designated by each Member State.
* Art. 12: the Director appointed after an open competition.
* Art. 13: staff under the Staff Regulations.
* Art. 14: the budget, each financial year being the calendar year.
* Art. 15: implementation of the budget, provisional accounts by 1 March and final by 31 March.
* Art. 16: languages, under Regulation No 1 of 15 April 1958.
* Art. 17: privileges and immunities.
* Art. 18: liability.
* Art. 19: participation of third countries.
* Art. 20: independent external evaluation by 18 January 2010.
* Art. 21: review clause.
* Art. 22: administrative control, including the Ombudsman.
* Art. 23: the Institute operational not later than 19 January 2008.
* Art. 24: entry into force on the 20th day following publication.

This is a partial contribution: the bodies and their composition, independence and
documents, the budget dates and the evaluation, operational and entry-into-force dates are
modelled, while the tasks and areas of activity are only described.

Assumptions: the tasks and areas of activity are described, not enumerated as data.
-/

namespace EuLaw.Institutions.GenderEqualityInstitute

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Bodies and composition (Arts. 9 to 11) -/

/-- Art. 9: the three components of the Institute. -/
inductive Component where
  /-- The Management Board. -/
  | managementBoard
  /-- The Experts' Forum. -/
  | expertsForum
  /-- The Director and staff. -/
  | directorAndStaff
  deriving DecidableEq, Repr

/-- Art. 9: the three components. -/
def components : List Component := [.managementBoard, .expertsForum, .directorAndStaff]

/-- Art. 9: three components are provided. -/
theorem component_count : components.length = 3 := rfl

/-- Art. 10(1): the Council representatives on the Management Board. -/
def councilRepresentatives : Nat := 18

/-- Art. 10(1): eighteen representatives, a positive even number. -/
theorem eighteen : councilRepresentatives = 2 * 9 := rfl

/-- Art. 10(1): the Commission is represented on the Management Board. -/
def commissionRepresented : Bool := true

/-- Art. 11(1): the Experts' Forum has one representative designated by each Member State. -/
def forumMembers (memberStates : Nat) : Nat := memberStates

/-- Art. 11(1): with 27 Member States the Forum has 27 members. -/
theorem forum_27 : forumMembers 27 = 27 := rfl

/-- Art. 11(1): more Member States give more members. -/
theorem forum_mono {a b : Nat} (h : a ≤ b) : forumMembers a ≤ forumMembers b := h

/-! ## Independence and documents (Arts. 6 and 7) -/

/-- Art. 6: the Institute acts independently in the public interest. -/
def independent (independentOfInterests : Bool) : Bool := independentOfInterests

/-- Art. 7(1): access to documents follows Regulation 1049/2001. -/
def accessUnder (_regulation : String) : Bool := true

/-- Art. 7(2): the Management Board adopts implementation arrangements. -/
def arrangementsAdopted (_board : String) : Bool := true

/-! ## Budget (Arts. 14 and 15) -/

/-- Art. 14(1): the financial year is the calendar year, so it starts on 1 January and ends on
    31 December. -/
def financialYearStart (y : Nat) : Date := ⟨y, 1, 1⟩

/-- The end of the financial year. -/
def financialYearEnd (y : Nat) : Date := ⟨y, 12, 31⟩

/-- The financial year is ordered, for the year 2026. -/
theorem financial_year_ordered :
    (financialYearStart 2026).toDays < (financialYearEnd 2026).toDays := by decide

/-- Art. 15(2): provisional accounts by 1 March of the following year. -/
def provisionalAccountsLimit (y : Nat) : Date := ⟨y, 3, 1⟩

/-- Art. 15(3): final accounts by 31 March. -/
def finalAccountsLimit (y : Nat) : Date := ⟨y, 3, 31⟩

/-- Art. 15: the provisional accounts come before the final ones. -/
theorem accounts_ordered : (provisionalAccountsLimit 2026).toDays < (finalAccountsLimit 2026).toDays :=
  by decide

/-- Art. 15: both come after the end of the financial year. -/
theorem accounts_after_year :
    (financialYearEnd 2025).toDays < (provisionalAccountsLimit 2026).toDays := by decide

/-! ## Evaluation, operation and entry into force (Arts. 20, 23 and 24) -/

/-- Art. 20(1): the independent external evaluation by 18 January 2010. -/
def evaluationLimit : Date := ⟨2010, 1, 18⟩

/-- Art. 23: the Institute is operational not later than 19 January 2008. -/
def operationalLimit : Date := ⟨2008, 1, 19⟩

/-- Arts. 20 and 23: the evaluation comes after the operational date, by about two years. -/
theorem evaluation_after_start : operationalLimit.toDays < evaluationLimit.toDays := by decide

/-- Art. 23: the Institute is operational within about two years of the Regulation's
    publication of 30 December 2006 (the operational limit is more than a year later). -/
theorem operational_after_publication :
    (⟨2006, 12, 30⟩ : Date).toDays < operationalLimit.toDays := by decide

/-- Art. 24: entry into force on the 20th day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 24: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Institutions.GenderEqualityInstitute
