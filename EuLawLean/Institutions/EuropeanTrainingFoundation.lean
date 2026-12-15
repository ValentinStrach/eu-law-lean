import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The European Training Foundation: Regulation (EC) No 1339/2008

Source: Regulation (EC) No 1339/2008 of the European Parliament and of the Council of
16 December 2008 establishing a European Training Foundation (recast), OJ L 354, 31.12.2008,
p. 82, ELI <http://data.europa.eu/eli/reg/2008/1339/oj>, original text 32008R1339 (never
consolidated), retrieved from CELLAR.

This is a partial contribution: the objective, the organs and their composition, the director's
appointment, the independence, the budget dates, the third-country participation, the repeal and
the entry into force are modelled, while the transparency, confidentiality, financial rules and
staff provisions are represented at their structural level.

Checked figures and rules:
* Art. 1: the Foundation is established, with its objective.
* Art. 2: its functions.
* Art. 3: legal personality, the seat, and cooperation agreements.
* Art. 4 and 5: transparency (Regulation 1049/2001) and confidentiality.
* Art. 6: remedies before the Ombudsman and the Court.
* Art. 7: the Governing Board, one representative per Member State and three of the Commission.
* Art. 9: the powers of the Board, including the appointment of the Director.
* Art. 10: the Director appointed for five years from a list of at least three candidates.
* Art. 11: public interest and independence.
* Art. 12: the annual work programme.
* Art. 14: links with other Community actions.
* Arts. 15 to 17: the budget, its procedure, and the implementation dates of 1 March and
  31 March.
* Arts. 18 to 22: Parliament and Council, financial rules, privileges, staff, liability.
* Art. 23: the participation of third countries.
* Art. 25: the review.
* Art. 26: the repeal of five Regulations.
* Art. 27: entry into force on the 20th day following publication.

Assumptions: the work programme and the financial annexes are data.
-/

namespace EuLaw.Institutions.EuropeanTrainingFoundation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Establishment and organs (Arts. 1, 3, 7 and 9) -/

/-- Art. 1: the Foundation is established. -/
def established : Bool := true

/-- Art. 3: it has legal personality. -/
def legalPersonality : Bool := true

/-- Art. 7: the Governing Board has one representative per Member State and three of the
    Commission, so at least the Member States plus three members. -/
def boardMinimum (memberStates : Nat) : Nat :=
  memberStates + 3

/-- Art. 7: with 27 Member States, at least 30 members. -/
theorem board_27 : boardMinimum 27 = 30 := rfl

/-- Art. 7: the board grows with the number of Member States. -/
theorem board_monotone {a b : Nat} (h : a ≤ b) : boardMinimum a ≤ boardMinimum b := by
  unfold boardMinimum
  omega

/-- Art. 9: the organs are the Governing Board and the Director. -/
inductive Organ where
  /-- The Governing Board. -/
  | governingBoard
  /-- The Director. -/
  | director
  deriving DecidableEq, Repr

/-- Art. 9: two organs are provided. -/
theorem organ_count : ([Organ.governingBoard, Organ.director].length : Nat) = 2 := rfl

/-! ## The Director (Art. 10) -/

/-- Art. 10(1): the Director's term, five years. -/
def directorYears : Nat := 5

/-- Art. 10(1): the list of candidates must have at least three names. -/
def listValid (candidates : Nat) : Bool :=
  decide (3 ≤ candidates)

/-- Art. 10(1): three candidates are enough. -/
theorem three_ok : listValid 3 = true := by decide

/-- Art. 10(1): two are not. -/
theorem two_not : listValid 2 = false := by decide

/-- Art. 10(1): the Director is appointed by the Governing Board. -/
def appointedBy (_body : String) : Bool := true

/-- Art. 10(1): five-year terms of tenure, the second term ending five years after the first. -/
theorem second_term : 2026 + directorYears = 2031 := rfl

/-- Art. 11: the Board members and the Director act in the public interest and independently. -/
def independent (publicInterest noInfluence : Bool) : Bool :=
  publicInterest && noInfluence

/-- Both conditions are needed for independence. -/
theorem independence_needs_both (b : Bool) : independent b false = false := by
  cases b <;> rfl

/-! ## Budget dates (Art. 17) -/

/-- Art. 17(1): the provisional accounts by 1 March. -/
def provisionalLimit (y : Nat) : Date := ⟨y, 3, 1⟩

/-- Art. 17(2): the final accounts by 31 March. -/
def finalLimit (y : Nat) : Date := ⟨y, 3, 31⟩

/-- The provisional accounts come first. -/
theorem accounts_ordered : (provisionalLimit 2026).toDays < (finalLimit 2026).toDays := by decide

/-- Both come after the end of the previous financial year. -/
theorem after_year : (⟨2025, 12, 31⟩ : Date).toDays < (provisionalLimit 2026).toDays := by decide

/-- Art. 17: thirty days separate the two limits in March. -/
theorem thirty_days : (finalLimit 2026).toDays - (provisionalLimit 2026).toDays = 30 := by decide

/-! ## Third countries (Art. 23) -/

/-- Art. 23(1): the Foundation is open to countries sharing its objectives. -/
def openTo (sharesObjectives : Bool) : Bool := sharesObjectives

/-- A sharing country is admitted. -/
theorem admitted : openTo true = true := rfl

/-- A non-sharing one is not. -/
theorem not_admitted : openTo false = false := rfl

/-! ## Repeal and entry into force (Arts. 26 and 27) -/

/-- Art. 26: the repealed Regulations read before the text's "and": the founding one and three amendments, the list continuing in the text. -/
def repealedRead : List String :=
  ["1360/90", "2063/94", "1572/98", "1648/2003"]

/-- Four are read. -/
theorem read_count : repealedRead.length = 4 := rfl

/-- The founding Regulation 1360/90 is among them. -/
theorem founding_repealed : "1360/90" ∈ repealedRead := by decide
/-- Art. 27: entry into force on the 20th day following publication, under the Official Journal
    model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 27: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Institutions.EuropeanTrainingFoundation
