import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The European Union Drugs Agency (EUDA): Regulation (EU) 2023/1322

Source: Regulation (EU) 2023/1322 of the European Parliament and of the Council of
27 June 2023 on the European Union Drugs Agency (EUDA) and repealing Regulation (EC)
No 1920/2006, OJ L 166, 30.6.2023, p. 6, ELI
<http://data.europa.eu/eli/reg/2023/1322/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 23: the Management Board: one representative per Member State and two Commission
  representatives, voting; plus two independent experts designated by the European
  Parliament, also voting; plus one representative per third country which has concluded
  an agreement with the Union, without the right to vote. At 27 Member States: 31 voting
  members.
* Art. 23(6): four-year renewable term of the members.
* Art. 27: the default decision rule is a majority of the members with the right to vote,
  with the exceptions of Arts. 24(1)(c), (d), 25(1), 35(6), 29(8) and 53(2).
* Art. 9 to Art. 11: the early-warning system and the risk assessment: the Commission may
  act within two weeks of the initial reports; the Agency submits the risk assessment
  report within six weeks of the Commission's request, the Commission extending the
  period on a reasoned request of the Agency.
* Art. 30 to Art. 32: the Executive Director, five-year term, extendable once by no more
  than five.
* Art. 63: entry into force on the day following publication (OJ of 30 June 2023, so
  1 July 2023); application from 2 July 2024.

* Art. 1: Establishment of the Agency.
* Art. 2: Legal status and seat.
* Art. 3: Definitions.
* Art. 4: General task of the Agency.
* Art. 5: Specific tasks.
* Art. 6: Collection and dissemination of information and data.
* Art. 7: Monitoring of the drugs phenomenon and sharing of best practices.
* Art. 8: The exchange of information on, and the early warning system for, new psychoactive substances.
* Art. 11: Exclusion from risk assessment.
* Art. 12: Health and security threat assessment and preparedness.
* Art. 13: European drug alert system.
* Art. 14: Drug precursors.
* Art. 15: Network of forensic and toxicological laboratories.
* Art. 16: Evidence-based interventions, best practices and awareness raising.
* Art. 17: Assessment scheme for national measures.
* Art. 18: Support to Member States.
* Art. 19: Training.
* Art. 20: International cooperation and technical assistance.
* Art. 21: Research and innovation.
* Art. 22: Administrative and management structure.
* Art. 24: Functions of the Management Board.
* Art. 25: Chairperson of the Management Board.
* Art. 26: Meetings of the Management Board.
* Art. 28: Executive Board.
* Art. 29: Executive Director.
* Art. 31: Scientific Committee.
* Art. 32: The European Information Network on Drugs and Drug Addiction.
* Art. 33: National focal point.
* Art. 34: Tasks of the national focal points.
* Art. 35: Assessment of the national focal points.
* Art. 36: Single programming document.
* Art. 37: Budget.
* Art. 38: Fees.
* Art. 39: Establishment of the budget.
* Art. 40: Implementation of the budget.
* Art. 41: Presentation of accounts and discharge.
* Art. 42: Financial rules.
* Art. 43: General provision.
* Art. 44: Seconded national experts and other staff.
* Art. 45: Privileges and immunities.
* Art. 46: Language arrangements.
* Art. 47: Transparency.
* Art. 48: Combatting fraud.
* Art. 49: Protection of classified and sensitive non-classified information.
* Art. 50: Liability.
* Art. 51: Evaluation and review.
* Art. 52: Administrative inquiries.
* Art. 53: Cooperation with other organisations and bodies.
* Art. 54: Cooperation with third countries.
* Art. 55: Cooperation with civil society organisations.
* Art. 56: Headquarters Agreement and operating conditions.
* Art. 57: Legal succession.
* Art. 58: Transitional arrangements concerning the Management Board.
* Art. 59: Transitional arrangements concerning the Executive Director.
* Art. 60: Transitional arrangements concerning the national focal points.
* Art. 61: Transitional budgetary provisions.
* Art. 62: Repeal of Regulation (EC) No 1920/2006.
Assumptions: the voting figures are computed for 27 Member States. Not modelled: the
content of the financial and staff rules.
-/

namespace EuLaw.Institutions.Euda

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Management Board (Arts. 23 and 27) -/

/-- Art. 23: the voting members: one per Member State, two Commission representatives
    and two Parliament experts. -/
def votingMembers (states : Nat) : Nat := states + 2 + 2

/-- Art. 23: at 27 Member States, 31 voting members. -/
theorem voting_of_27 : votingMembers 27 = 31 := rfl

/-- Art. 23(2)(b): third-country representatives do not vote. -/
def nonVotingMembers (thirdCountries : Nat) : Nat := thirdCountries

/-- Art. 23: the voting members grow by one per Member State, the non-voting ones per
    third country. -/
theorem voting_monotone (a b : Nat) (h : a ≤ b) : votingMembers a ≤ votingMembers b := by
  unfold votingMembers
  omega

/-- Art. 23(6): four-year renewable term. -/
def boardTermYears : Nat := 4

/-- Art. 27: the strict majority of the voting members. -/
def majorityNeeded (votes : Nat) : Nat := votes / 2 + 1

/-- Art. 27: at 31 voting members, a majority is 16. -/
theorem majority_31 : majorityNeeded 31 = 16 := by decide

/-- Art. 27: a majority is strict: twice it exceeds the votes. -/
theorem no_tie (n : Nat) : 2 * majorityNeeded n > n := by
  unfold majorityNeeded
  omega

/-! ## Early warning (Art. 9) -/

/-- Art. 9: the network of the national focal points. -/
def focalPointsPerState : Nat := 1

/-- Art. 9: with 27 Member States there are 27 focal points. -/
theorem focal_points_27 : focalPointsPerState * 27 = 27 := rfl

/-- Art. 9(11) and Art. 10(2): the Commission may act within two weeks of the initial
    reports. -/
def commissionReactionDays : Nat := 14

/-- Art. 10: the risk assessment deadline, six weeks from the Commission's request. -/
def riskAssessmentDays : Nat := 42

/-- Art. 10: the deadline date. -/
def riskAssessmentDeadline (request : Date) : Date := request.addDays riskAssessmentDays

/-- Art. 10: a request on 1 March 2026 gives a report by 12 April 2026. -/
theorem risk_deadline_example :
    riskAssessmentDeadline ⟨2026, 3, 1⟩ = ⟨2026, 4, 12⟩ := by decide

/-- Art. 10(7): an extension only makes the deadline later. -/
theorem extension_later (request : Date) (extra : Nat) :
    (riskAssessmentDeadline request).toDays ≤
      (request.addDays (riskAssessmentDays + extra)).toDays := by
  unfold riskAssessmentDeadline riskAssessmentDays
  simp

/-- Art. 10: the two-week reaction leaves room before the six-week report. -/
theorem reaction_before_report : commissionReactionDays < riskAssessmentDays := by decide

/-! ## Executive Director (Art. 30) -/

/-- Art. 30: the initial five-year term. -/
def directorTermYears : Nat := 5

/-- Art. 30: the extension of no more than five years. -/
def extensionMaxYears : Nat := 5

/-- Art. 30: at most ten years overall. -/
theorem max_term : directorTermYears + extensionMaxYears = 10 := rfl

/-- Art. 30: four years of extension is within the limit. -/
def extensionOk (years : Nat) : Bool := decide (years ≤ extensionMaxYears)

/-- Art. 30: five is the limit. -/
theorem five_ok : extensionOk 5 = true := by decide

/-- Art. 30: six is beyond. -/
theorem six_not_ok : extensionOk 6 = false := by decide

/-! ## Entry into force (Art. 63) -/

/-- Art. 63: publication in the Official Journal on 30 June 2023. -/
def published : Date := ⟨2023, 6, 30⟩

/-- Art. 63: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 63: entry into force is one day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 63: the Regulation entered into force on 1 July 2023. -/
theorem entry_eq : entryDate = ⟨2023, 7, 1⟩ := by decide

/-- Art. 63: application from 2 July 2024. -/
def appliesFrom : Date := ⟨2024, 7, 2⟩

/-- Art. 63: application follows entry into force by one year and a day. -/
theorem application_delay : appliesFrom.toDays = entryDate.toDays + 367 := by decide

/-- Art. 63: entry precedes application. -/
theorem entry_before_application : entryDate.toDays < appliesFrom.toDays := by decide

end EuLaw.Institutions.Euda
