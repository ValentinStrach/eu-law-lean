import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The European Union Agency for Law Enforcement Training (CEPOL): Regulation (EU)
2015/2219

Source: Regulation (EU) 2015/2219 of the European Parliament and of the Council of
25 November 2015 on the European Union Agency for Law Enforcement Training (CEPOL) and
replacing and repealing Council Decision 2005/681/JHA, OJ L 319, 4.12.2015, p. 1, ELI
<http://data.europa.eu/eli/reg/2015/2219/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 3: CEPOL supports, develops, implements and coordinates training for law
  enforcement officials, with emphasis on human rights protection, serious cross-border
  crime, terrorism, public order and Union mission planning and command.
* Art. 6: a national unit in each Member State, the liaison body with CEPOL.
* Art. 7: the structure: Management Board, Executive Director and, where appropriate, the
  Scientific Committee for Training (Art. 15) and other advisory bodies.
* Art. 8: the Management Board is composed of one representative of each Member State and
  the Commission, each with voting rights: 28 members at 27 States; four-year
  extendable membership.
* Art. 9: functions, with two-thirds majorities for the programming document and the
  budget; the consolidated annual activity report goes to five addressees by 1 July of
  the following year.
* Art. 11: voting by a majority of members; the Executive Director does not vote.
* Art. 14: the Executive Director manages CEPOL and is accountable to the Board.
* Art. 15: the Board decides by two thirds to establish (or revoke) the Scientific
  Committee for Training.
* Art. 23: the Executive Director is appointed by the Board, for a four-year term
  extendable once by no more than four (eight years at most), decisions by two thirds.
* Art. 32: the Commission evaluates by 1 July 2021 and every five years thereafter.
* Art. 1: CEPOL is established and succeeds the agency of Decision 2005/681/JHA.
* Art. 2: the definitions, in particular of law enforcement officials.
* Art. 4: the tasks of CEPOL.
* Art. 5: research relevant for training.
* Art. 10: the multi-annual programming and annual work programme, under the two-thirds
  majority of Art. 9.
* Art. 12: the meetings of the Management Board.
* Art. 13: the voting rules of the Management Board.
* Art. 17: the budget, whose financial year is the calendar year.
* Art. 18: the establishment of the budget.
* Art. 19: the implementation of the budget.
* Art. 20: the presentation of accounts and the discharge.
* Art. 21: the financial rules.
* Art. 22: the staff provisions.
* Art. 24: seconded national experts.
* Art. 25: the legal status.
* Art. 26: the privileges and immunities.
* Art. 27: the language arrangements under Regulation No 1.
* Art. 28: transparency, Regulation 1049/2001 applying to documents.
* Art. 29: the fight against fraud.
* Art. 30: the security rules for classified information.
* Art. 31: the liability.
* Art. 33: the administrative inquiries.
* Art. 34: cooperation with Union bodies, third countries and international organisations.
* Art. 35: the headquarters agreement.
* Art. 36: the legal succession.
* Art. 40: the replacement and repeal of Decision 2005/681/JHA.
* Art. 41: the internal rules maintained in force.
* Art. 42: entry into force on the twentieth day following publication (OJ of
  4 December 2015, so 24 December 2015); application from 1 July 2016, except Arts. 37,
  38 and 39, applying from 24 December 2015.

Assumptions: the voting figures are computed for 27 Member States (Denmark and Ireland
are not bound, under Protocols No 22 and No 21, but the Board arithmetic follows from the
representative per State rule). Not modelled: the content of the financial and staff
rules.
-/

namespace EuLaw.Institutions.Cepol

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Structure and composition (Arts. 7 and 8) -/

/-- Art. 7: the structure items, the two permanent bodies and the optional ones. -/
def structurePermanent : List String := ["Management Board", "Executive Director"]

/-- Art. 7: two permanent items, the Scientific Committee and advisory bodies being
    established only where appropriate. -/
theorem structure_count : structurePermanent.length = 2 := rfl

/-- Art. 8(1): the Management Board members: one per Member State and the
    Commission. -/
def boardMembers (states : Nat) : Nat := states + 1

/-- Art. 8(1): at 27 Member States, 28 members. -/
theorem board_of_27 : boardMembers 27 = 28 := rfl

/-- Art. 8(1): every member has voting rights, so the voting members are all of
    them. -/
theorem all_vote (n : Nat) : boardMembers n = n + 1 := rfl

/-- Art. 8(4): four-year membership. -/
def boardTermYears : Nat := 4

/-- Art. 9: two thirds of the members are needed for the programming document and the
    budget. -/
def twoThirdsNeeded (votes : Nat) : Nat := (2 * votes + 2) / 3

/-- With 28 members, two thirds are 19. -/
theorem two_thirds_28 : twoThirdsNeeded 28 = 19 := by decide

/-- Art. 11: a simple majority of 28 is 15. -/
def majorityNeeded (votes : Nat) : Nat := votes / 2 + 1

/-- Art. 11: at 28 members, 15 votes are a majority. -/
theorem majority_28 : majorityNeeded 28 = 15 := by decide

/-- Art. 9 against Art. 11: the two-thirds threshold of the Board is higher. -/
theorem two_thirds_higher : majorityNeeded 28 < twoThirdsNeeded 28 := by decide

/-- Art. 9(1)(c): the five addressees of the consolidated annual activity report. -/
def reportAddressees : List String :=
  ["European Parliament", "national parliaments", "Council", "Commission", "Court of Auditors"]

/-- Art. 9(1)(c): five addressees. -/
theorem addressees_count : reportAddressees.length = 5 := rfl

/-- Art. 9(1)(c): the report is sent by 1 July of the year after the activities. -/
def reportDeadline (activityYear : Nat) : Date := ⟨activityYear + 1, 7, 1⟩

/-- Art. 9(1)(c): for 2026 activities, by 1 July 2027. -/
theorem report_2026 : reportDeadline 2026 = ⟨2027, 7, 1⟩ := rfl

/-! ## Scientific Committee (Arts. 15 and 16) -/

/-- Art. 16(2): the Scientific Committee members are independent and take instructions
    from nobody. -/
def takesInstructions (fromAnybody : Bool) : Bool := fromAnybody

/-- Art. 16(2): they take no instructions. -/
theorem independent : takesInstructions false = false := rfl

/-- Art. 16(2): Board members cannot sit on the Scientific Committee. -/
def mayBeMember (onBoard : Bool) : Bool := !onBoard

/-- Art. 16(2): a Board member may not. -/
theorem board_member_excluded : mayBeMember true = false := rfl

/-! ## Executive Director (Arts. 14 and 23) -/

/-- Art. 23(3): the initial four-year term. -/
def directorTermYears : Nat := 4

/-- Art. 23(4): the extension of no more than four years. -/
def extensionMaxYears : Nat := 4

/-- Art. 23(3) and (4): at most eight years overall. -/
def maxTermYears : Nat := directorTermYears + extensionMaxYears

/-- Art. 23(4): the longest term is eight years. -/
theorem max_term : maxTermYears = 8 := rfl

/-- Art. 23(4): an extension of four years is within the limit. -/
def extensionOk (years : Nat) : Bool := decide (years ≤ extensionMaxYears)

/-- Art. 23(4): four is the limit. -/
theorem four_ok : extensionOk 4 = true := by decide

/-- Art. 23(4): five is beyond it. -/
theorem five_not_ok : extensionOk 5 = false := by decide

/-- Art. 23(6): the appointment, extension and removal need two thirds of the
    members. -/
theorem director_decisions_two_thirds : twoThirdsNeeded 28 = 19 := by decide

/-! ## Budget year and repeal (Arts. 17 and 40) -/

/-- Art. 17(1): the financial year is the calendar year. -/
def financialYear (y : Nat) : Date × Date := (⟨y, 1, 1⟩, ⟨y, 12, 31⟩)

/-- Art. 17(1): the financial year 2026 runs 365 days. -/
theorem calendar_year_2026 : (financialYear 2026).1.toDays + 364 = (financialYear 2026).2.toDays :=
  by decide

/-- Art. 28: the access to documents regulation. -/
def accessRegulation : String := "1049/2001"

/-- Art. 40: the replaced and repealed act. -/
def repealedAct : String := "2005/681/JHA"

/-- Art. 40 and Art. 28: the repealed act is not the access regulation it refers to. -/
theorem repealed_ne_access : repealedAct ≠ accessRegulation := by decide

/-! ## Evaluation and entry into force (Arts. 32 and 42) -/

/-- Art. 32(1): the evaluation cycle, five years. -/
def evaluationCycleYears : Nat := 5

/-- Art. 32(1): the first evaluation by 1 July 2021, then every five years. -/
def evaluationDates : List Date := [⟨2021, 7, 1⟩, ⟨2026, 7, 1⟩, ⟨2031, 7, 1⟩]

/-- Art. 32(1): the first three evaluation dates are five years apart. -/
theorem evaluations_spaced :
    ((⟨2021, 7, 1⟩ : Date).addMonths 60) = ⟨2026, 7, 1⟩ ∧
    ((⟨2026, 7, 1⟩ : Date).addMonths 60) = ⟨2031, 7, 1⟩ := by decide

/-- Art. 42(1): publication in the Official Journal on 4 December 2015. -/
def published : Date := ⟨2015, 12, 4⟩

/-- Art. 42(1): entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 42(1): entry into force is twenty days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 42: the Regulation entered into force on 24 December 2015. -/
theorem entry_eq : entryDate = ⟨2015, 12, 24⟩ := by decide

/-- Art. 42(2): general application from 1 July 2016. -/
def appliesFrom : Date := ⟨2016, 7, 1⟩

/-- Art. 42(2): application follows entry into force. -/
theorem application_after_entry : entryDate.toDays < appliesFrom.toDays := by decide

/-- Art. 42(2): Arts. 37, 38 and 39 apply from 24 December 2015, the entry date
    itself. -/
theorem transitional_from_entry : (⟨2015, 12, 24⟩ : Date) = entryDate := by decide

end EuLaw.Institutions.Cepol
