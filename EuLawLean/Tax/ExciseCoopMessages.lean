import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Excise cooperation and exchange of information documents:
Commission Implementing Regulation (EU) 2016/323

Source: Commission Implementing Regulation (EU) 2016/323 of 24 February 2016 laying down
detailed rules on cooperation and exchange of information between Member States regarding
excise goods pursuant to Council Regulation (EU) No 389/2012, OJ L 66, 11.3.2016, p. 1, ELI
<http://data.europa.eu/eli/reg_impl/2016/323/oj>, consolidated version 02016R0323-20260212
(amendments of 2018/505, 2019/2223 and the recast amendments under Directive (EU) 2020/262),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1 and Art. 2: detailed rules on the structure and content of the mutual administrative
  assistance documents, the feedback communications, the exchange rules and the fall-back
  documents.
* Art. 3: the documents are drawn up in accordance with Annex I, with the codes of Annex II to
  this Regulation, Annex II to Regulation 612/2013 and Annex II to Regulation 2022/1636.
* Art. 4: where the administrative reference code is known, a 'Movement download request'
  document (Table 1) is answered by a 'Movement download answer' (Table 2) plus a 'History of
  a movement' (Table 3); where the requested authority does not know the code, the answer has
  its status set to 'None'.
* Art. 5: where the code is unknown, a 'Common request' (Table 4) is answered by the list of
  e-AD/e-SAD (Table 5), or by a 'Refusal of common request' (Table 6) when no document matches
  or when more than 99 administrative reference codes match.
* Art. 6: requests for information not in the computerised system use the 'Administrative
  cooperation common request' (Table 7); each request may concern one or more economic
  operators of the requesting Member State but no more than one of the requested Member State;
  the results use the document of Table 10.
* Art. 6a: a movement that cannot be closed under Art. 24, 25 or 37 of Directive (EU) 2020/262
  may be asked to close manually with a 'Manual Closure Request' (Table 15).
* Art. 7: a reminder uses the document of Table 9, and a failure to respond within the time
  limits of Art. 11(1) is answered with reasons in the document of Table 8.
* Art. 8: a refusal to cooperate is notified with the document of Table 8 as soon as decided
  and in any event within three months of receipt of the request.
* Art. 9: optional exchanges use the document of Table 10, or the 'Control report' of Table 11
  for control results during a movement.
* Art. 10: a mandatory administrative cooperation results document (Table 10) for controls at
  premises, sent within seven days of the control.
* Art. 11: a mandatory 'Control report' (Table 11) for controls during a movement, within
  seven days of the control.
* Art. 12: a definitive interruption of a movement uses the 'Interruption of movement' document
  (Table 13), sent within one day of becoming aware.
* Art. 13: an alert or rejection of an e-AD/e-SAD (Table 14) is sent within one day.
* Art. 14: event reports (Table 12) are sent within seven days of becoming aware.
* Art. 14a: the decision on manual closure is notified with the 'Manual Closure Response'
  document (Table 16).
* Art. 15: the system may be considered unavailable for hardware or telecommunication failures,
  uncontrolled network problems, force majeure or scheduled maintenance notified at least 48
  hours in advance; the fall-back document identifies the replaced type and on restoration the
  information is re-sent through the system.
* Art. 16: feedback on follow-up action uses the document of Table 10.
* Art. 17: entry into force on the twentieth day following publication (OJ of 11 March 2016,
  so 31 March 2016).

Assumptions:
- The document names and the codes of Annex II are modelled as data; the tables of Annex I
  (the data structures themselves) are not.
- The deadlines "within one day" and "within seven days" are in calendar days, consistent with
  the Regulation 1182/71 interpretation of periods without an indication of hours.
-/

namespace EuLaw.Tax.ExciseCoopMessages

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The sixteen documents of Annex I (Arts. 1, 3 and 9 to 14a) -/

/-- The sixteen mutual administrative assistance documents of Annex I, named by their Annex
    table. The table numbering of the definitions follows Arts. 4 to 14a: Tables 1 to 3
    (Art. 4), 4 to 6 (Art. 5), 7 (Art. 6), 8 (Arts. 7 and 8), 9 (Art. 7), 10 (Arts. 6, 9, 10
    and 16), 11 (Arts. 9 and 11), 12 (Art. 14), 13 (Art. 12), 14 (Art. 13), 15 (Art. 6a) and
    16 (Art. 14a). -/
inductive ExciseDocument where
  /-- Table 1: 'Movement download request'. -/ | movementDownloadRequest
  /-- Table 2: 'Movement download answer'. -/ | movementDownloadAnswer
  /-- Table 3: 'History of a movement'. -/ | historyOfMovement
  /-- Table 4: 'Common request'. -/ | commonRequest
  /-- Table 5: 'List of e-AD/e-SAD as a result of a general query'. -/ | eadList
  /-- Table 6: 'Refusal of common request'. -/ | refusalCommonRequest
  /-- Table 7: 'Administrative cooperation common request'. -/ | adminCoopCommonRequest
  /-- Table 8: 'Answer message'. -/ | answerMessage
  /-- Table 9: 'Reminder message for administrative cooperation'. -/ | reminderMessage
  /-- Table 10: 'Administrative cooperation results'. -/ | adminCoopResults
  /-- Table 11: 'Control report'. -/ | controlReport
  /-- Table 12: 'Event report'. -/ | eventReport
  /-- Table 13: 'Interruption of movement'. -/ | interruptionOfMovement
  /-- Table 14: 'Alert or rejection of an e-AD/e-SAD'. -/ | alertRejection
  /-- Table 15: 'Manual Closure Request'. -/ | manualClosureRequest
  /-- Table 16: 'Manual Closure Response'. -/ | manualClosureResponse
  deriving DecidableEq, Repr

/-- The Annex table of each document, Tables 1 to 16 in the order of the definitions. -/
def tableNumber : ExciseDocument → Nat
  | .movementDownloadRequest => 1
  | .movementDownloadAnswer => 2
  | .historyOfMovement => 3
  | .commonRequest => 4
  | .eadList => 5
  | .refusalCommonRequest => 6
  | .adminCoopCommonRequest => 7
  | .answerMessage => 8
  | .reminderMessage => 9
  | .adminCoopResults => 10
  | .controlReport => 11
  | .eventReport => 12
  | .interruptionOfMovement => 13
  | .alertRejection => 14
  | .manualClosureRequest => 15
  | .manualClosureResponse => 16

/-- Annex I: sixteen tables, so the table number of a document is between 1 and 16. -/
theorem table_bounds (d : ExciseDocument) : 1 ≤ tableNumber d ∧ tableNumber d ≤ 16 := by
  cases d <;> decide

/-- Annex I: no two documents share a table. -/
theorem table_injective (x y : ExciseDocument) : tableNumber x = tableNumber y → x = y := by
  cases x <;> cases y <;> decide

/-- Art. 4(1) and (2): a known administrative reference code is downloaded, with the download
    answer and the history. -/
def downloadResponseKnowsARC : List ExciseDocument :=
  [.movementDownloadAnswer, .historyOfMovement]

/-- Art. 4(2): the answer carries both the answer and the history. -/
theorem download_reply_count : downloadResponseKnowsARC.length = 2 := rfl

/-- Art. 4(3): where the code is not known to the requested authority, the movement download
    answer has its status set to 'None'. -/
def arcUnknownStatus : String := "None"

/-- Art. 5(3): an unknown-code search is refused when no document matches or when more than
    99 administrative reference codes match. -/
def arcSearchMax : Nat := 99

/-- Art. 5(2) and (3): a general search answer is accepted when at least one and at most 99
    codes match. -/
def searchAccepted (codesMatched : Nat) : Bool := decide (1 ≤ codesMatched && codesMatched ≤ arcSearchMax)

/-- Art. 5(3): a search with no match is refused. -/
theorem no_match_refused : searchAccepted 0 = false := by decide

/-- Art. 5(3): 99 matches are answered, the refusal only above, the text reading "greater
    than 99". -/
theorem at_99_answered : searchAccepted 99 = true := by decide

/-- Art. 5(3): 100 matches are refused. -/
theorem at_100_refused : searchAccepted 100 = false := by decide

/-- Art. 6(2): an information request may concern no more than one economic operator
    registered in the Member State of the requested authority. -/
def requestedOperatorsValid (n : Nat) : Bool := decide (n ≤ 1)

/-- Art. 6(2): one operator is allowed. -/
theorem one_operator_ok : requestedOperatorsValid 1 = true := by decide

/-- Art. 6(2): two are not. -/
theorem two_operators_refused : requestedOperatorsValid 2 = false := by decide

/-! ## Time limits and deadlines (Arts. 7, 8 and 10 to 14) -/

/-- Art. 8: a refusal is notified within three months of receipt of the request. -/
def refusalDeadlineMonths : Nat := 3

/-- Arts. 10, 11 and 14: the control and event reports are sent within seven days. -/
def reportDeadlineDays : Nat := 7

/-- Arts. 12 and 13: the interruption of movement and the alert or rejection are sent within
    one day. -/
def alertDeadlineDays : Nat := 1

/-- Arts. 12 and 13: the urgent exchanges have the tightest deadline of the mandatory ones. -/
theorem alert_before_report : alertDeadlineDays < reportDeadlineDays := by decide

/-- The mandatory documents and their deadlines in calendar days, from Arts. 10 to 14:
    administrative cooperation results and control and event reports in 7 days, interruption
    and alert in 1 day. -/
def mandatoryDeadline : ExciseDocument → Option Nat
  | .adminCoopResults => some reportDeadlineDays
  | .controlReport => some reportDeadlineDays
  | .eventReport => some reportDeadlineDays
  | .interruptionOfMovement => some alertDeadlineDays
  | .alertRejection => some alertDeadlineDays
  | _ => none

/-- Arts. 10 and 11: both reports carry the seven-day deadline. -/
theorem reports_seven :
    mandatoryDeadline .adminCoopResults = some 7 ∧ mandatoryDeadline .controlReport = some 7 := by
  decide

/-- Arts. 12 and 13: both urgent documents carry the one-day deadline. -/
theorem urgent_one :
    mandatoryDeadline .interruptionOfMovement = some 1 ∧ mandatoryDeadline .alertRejection = some 1 := by
  decide

/-- A document not in the mandatory list of Arts. 10 to 14 has no deadline here. -/
theorem optional_no_deadline : mandatoryDeadline .commonRequest = none := rfl

/-! ## Unavailability of the computerised system (Art. 15) -/

/-- Art. 15(1): the four circumstances in which the system may be considered unavailable. -/
inductive UnavailabilityCause where
  /-- (a): hardware or telecommunication failures. -/ | hardwareFailures
  /-- (b): network problems not under the direct control of the Commission or the Member
      State. -/ | networkProblems
  /-- (c): force majeure. -/ | forceMajeure
  /-- (d): scheduled maintenance notified at least 48 hours in advance. -/ | scheduledMaintenance
  deriving DecidableEq, Repr

/-- Art. 15(1): the four unavailability causes. -/
def unavailabilityCauses : List UnavailabilityCause :=
  [.hardwareFailures, .networkProblems, .forceMajeure, .scheduledMaintenance]

/-- Art. 15(1): four causes. -/
theorem unavailability_count : unavailabilityCauses.length = 4 := rfl

/-- Art. 15(1)(d): scheduled maintenance is notified at least 48 hours before its start. -/
def maintenanceNoticeHours : Nat := 48

/-- Art. 15(1)(d): the notice is sufficient at 48 hours and insufficient below. -/
def maintenanceNoticeOk (hours : Nat) : Bool := decide (maintenanceNoticeHours ≤ hours)

/-- Art. 15(1)(d): exactly 48 hours passes, the text saying "at least". -/
theorem at_48_ok : maintenanceNoticeOk 48 = true := by decide

/-- Art. 15(1)(d): 47 hours does not. -/
theorem at_47_not : maintenanceNoticeOk 47 = false := by decide

/-- Art. 15(2) and (3): during the unavailability the fall-back document identifies the type
    it replaces and is exchanged by any agreed means; on restoration the information is
    re-sent through the computerised system. -/
def resendOnRestoration (restored : Bool) : Bool := restored

/-- Art. 15(3): once the system is restored the information goes through it. -/
theorem resend_yes : resendOnRestoration true = true := rfl

/-- Art. 15(3): without restoration the computerised resend does not occur. -/
theorem resend_no : resendOnRestoration false = false := rfl

/-! ## Entry into force (Art. 17) -/

/-- Art. 17: publication in the OJ on 11 March 2016. -/
def published : Date := ⟨2016, 3, 11⟩

/-- Art. 17: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 17: entry into force is exactly 20 days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 17: entry into force on 31 March 2016. -/
theorem entry_eq : entryDate = ⟨2016, 3, 31⟩ := by decide

end EuLaw.Tax.ExciseCoopMessages
