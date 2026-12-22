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

Assumptions: whether an activity falls within the annual programme, the budget and the Community
priorities (Art. 4) is an input.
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

/-! ## Establishment, objectives and tasks (Arts. 1 to 5 and 8) -/

/-- Arts. 1 and 5: the Institute is established with legal personality and, in each Member
    State, the most extensive capacity of legal persons. -/
structure Capacity where
  legalPersonality : Bool
  mayOwnProperty : Bool
  mayBePartyToProceedings : Bool
  deriving DecidableEq, Repr

/-- Art. 5: the capacity of the Institute. -/
def instituteCapacity : Capacity := ⟨true, true, true⟩

/-- Art. 2: the overall objectives. -/
inductive Objective where
  | promoteGenderEquality
  | fightSexDiscrimination
  | raiseAwareness
  deriving DecidableEq, Repr

/-- Art. 3(1): the twelve tasks, points (a) to (l). -/
inductive Task where
  | informationAnalysis
  | dataComparability
  | mainstreamingTools
  | surveys
  | europeanNetwork
  | expertMeetings
  | awarenessEvents
  | positiveExamples
  | dialogue
  | documentation
  | mainstreamingInformation
  | accessionCountriesInformation
  deriving DecidableEq, Repr

/-- Art. 3(1): the tasks in the order of the text. -/
def tasks : List Task :=
  [.informationAnalysis, .dataComparability, .mainstreamingTools, .surveys, .europeanNetwork,
    .expertMeetings, .awarenessEvents, .positiveExamples, .dialogue, .documentation,
    .mainstreamingInformation, .accessionCountriesInformation]

/-- Art. 3(1): points (a) to (l), twelve distinct tasks. -/
theorem tasks_twelve : tasks.length = 12 ∧ tasks.Nodup := by decide

/-- Art. 3(1): the list is exhaustive. -/
theorem every_task_listed (t : Task) : t ∈ tasks := by cases t <;> decide

/-- Art. 4(1) and (2): an activity stays within Community competences, the annual programme and
    the budget, and in line with Community priorities. -/
def activityAllowed (withinCompetence inProgramme withinBudget inLineWithPriorities : Bool) :
    Bool :=
  withinCompetence && inProgramme && withinBudget && inLineWithPriorities

/-- Art. 4(1): an activity outside the annual programme is excluded. -/
theorem outside_programme (c b p : Bool) : activityAllowed c false b p = false := by
  cases c <;> rfl

/-- Art. 4(3): work already carried out elsewhere is taken into account, not repeated. -/
def newWorkJustified (alreadyAvailable : Bool) : Bool := !alreadyAvailable

/-- Art. 8(2): the form of cooperation with an international organisation or a third country. -/
inductive CooperationForm where
  | communityAgreement
  | adHoc
  deriving DecidableEq, Repr

/-- Art. 8(2): agreements are entered into by the Community under Article 300 of the Treaty,
    not by the Institute; ad hoc cooperation stays open to it. -/
def concludedByInstitute : CooperationForm → Bool
  | .communityAgreement => false
  | .adHoc => true

/-! ## The Director (Art. 12) and the staff (Art. 13) -/

/-- Art. 12(1): the steps before the appointment of the Director by the Management Board. -/
structure DirectorAppointment where
  callPublishedInOJ : Bool
  openCompetition : Bool
  onCommissionList : Bool
  heardByParliament : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1): every step is needed. -/
def DirectorAppointment.regular (a : DirectorAppointment) : Bool :=
  a.callPublishedInOJ && a.openCompetition && a.onCommissionList && a.heardByParliament

/-- Art. 12(1): a candidate who is not on the Commission's list cannot be appointed. -/
theorem list_needed (p o h : Bool) : (DirectorAppointment.mk p o false h).regular = false := by
  cases p <;> cases o <;> rfl

/-- Art. 12(2): a term of five years, extended once by at most five years on a proposal from
    the Commission and after evaluation. -/
def directorMandateYears (extensionProposed evaluated : Bool) (extension : Nat) : Nat :=
  5 + if extensionProposed && evaluated then min extension 5 else 0

/-- Art. 12(2): a Director never serves more than ten years. -/
theorem director_at_most_ten (p e : Bool) (x : Nat) : directorMandateYears p e x ≤ 10 := by
  unfold directorMandateYears
  split <;> omega

/-- Art. 12(2): without an evaluation there is no extension. -/
theorem no_evaluation_no_extension (p : Bool) (x : Nat) : directorMandateYears p false x = 5 := by
  cases p <;> rfl

/-- Art. 12(4): the Director attends the Management Board without voting. -/
def directorVotes : Bool := false

/-- Art. 13(2) and (3): implementing rules are adopted by the Board in agreement with the
    Commission; the powers of the appointing authority lie with the Institute (exercised by the
    Director, Art. 12(3)(e)). -/
def implementingRulesValid (adoptedByBoard commissionAgrees : Bool) : Bool :=
  adoptedByBoard && commissionAgrees

/-! ## General provisions (Arts. 16 to 19, 21 and 22) -/

/-- Art. 16(2): translation is provided, in principle, by the Translation Centre. -/
def translationProvider (exception : Option String) : String :=
  exception.getD "Translation Centre for the Bodies of the European Union"

/-- Art. 17: the Protocol on Privileges and Immunities applies. -/
def privilegesProtocolApplies : Bool := true

/-- Art. 18: the two kinds of liability. -/
inductive LiabilityKind where
  | contractual
  | nonContractual
  deriving DecidableEq, Repr

/-- Art. 18: the applicable law. -/
def applicableLaw (contractLaw : String) : LiabilityKind → String
  | .contractual => contractLaw
  | .nonContractual => "general principles common to the laws of the Member States"

/-- Art. 18: the Court of Justice hears non-contractual disputes always, contractual ones only
    under an arbitration clause. -/
def courtOfJusticeCompetent (arbitrationClause : Bool) : LiabilityKind → Bool
  | .contractual => arbitrationClause
  | .nonContractual => true

/-- Art. 18(1): no arbitration clause, no contractual jurisdiction of the Court. -/
theorem no_clause : courtOfJusticeCompetent false .contractual = false := rfl

/-- Art. 19(1): participation of a third country with an agreement under which it has adopted
    and applies Community law in the field. -/
def thirdCountryMayParticipate (agreement adopted applied : Bool) : Bool :=
  agreement && adopted && applied

/-- Art. 21: the recommendations of the Board on the evaluation go to the Commission, which
    forwards them with the report to four addressees and makes them public. -/
def evaluationAddressees : List String :=
  ["European Parliament", "Council", "European Economic and Social Committee",
    "Committee of the Regions"]

/-- Art. 21: a proposal follows only after examination, and only if the Commission deems it
    necessary. -/
def proposalMayFollow (reportExamined deemedNecessary : Bool) : Bool :=
  reportExamined && deemedNecessary

/-- Art. 22: the operations are subject to the supervision of the Ombudsman. -/
def supervisedByOmbudsman : Bool := true

end EuLaw.Institutions.GenderEqualityInstitute
