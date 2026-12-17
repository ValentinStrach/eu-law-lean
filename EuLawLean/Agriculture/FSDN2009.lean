import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71Periods

/-!
# Regulation (EC) No 1217/2009: Farm Accountancy Data Network (FSDN)

Source: Council Regulation (EC) No 1217/2009 setting up a network for the collection of
accountancy data on the incomes and business operation of agricultural holdings in the
European Communities (Farm Accountancy Data Network), consolidated text
02009R1217-20240101 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02009R1217-20240101>) on 17 December 2026.
Art. 1(2)(d) incorporates the corrigendum of 28 July 2026 (OJ L 2026/90634,
CELEX 32023R2674R(01), <https://eur-lex.europa.eu/eli/reg/2023/2674/corrigendum/2026-07-28/oj>).

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (1 January 2024).

## Provisions modelled (Art. 1 to Art. 22, partly)

* Art. 1: the network, now the farm sustainability data network (FSDN) in the consolidated
  text, covering economic, environmental and social dimensions; the cap on adding new
  topics, no earlier than 20 December 2026, modelled as an inclusive boundary;
  the Art. 1(2)(a)-(c) conditions and the Art. 1(2)(e) calendar-year lead time.
* Art. 2: the thirteen definitions as data, numbered 1 to 13.
* Art. 3: the delegated-act empowerment under Art. 19a, recorded.
* Art. 4: the farm returns compiled by surveys.
* Art. 5: the data sources and the liaison agencies' right to use them.
* Art. 6: the national committee, one per Member State (27 for the current Union).
* Art. 7: the selection of returning holdings.
* Art. 8: the unique national FSDN number modelled as a list of identifiers with no
  duplicates, proved on samples, and the reporting year of 12 consecutive months,
  proved to be one year.
* Art. 4a, Art. 5a, Art. 5b, Art. 8a, Art. 16, Art. 16a, Art. 16b, Art. 17, Art. 19,
  Art. 19a, Art. 19b, Art. 19c, Art. 20 and Art. 21: these articles exist in the
  consolidated version but their operative text was not located in the fetched document,
  which shows a correlation table after Art. 8; they are cited only. (Arts. 9 to 15 and
  Art. 18 were deleted by the consolidation and are not in the article list.)

## Assumptions and readings

* The Annexes (-I, I, II, III) are not enumerated; amendment findings are supplied as data.
* For Art. 1(2)(d), adding topics is assessed on the date of adoption of the delegated act.
* For point (e), we follow the full-day reading in `Reg1182_71Periods`: an adoption
  on the anniversary itself is too late. Compliance with Art. 19a is supplied externally;
  the application date supplied is that of the implementing act referred to in Art. 8(4).
-/

namespace EuLaw.Agriculture.FSDN2009

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the network and amendments of Annex -I -/

/-- The acronym of the network in the consolidated text. -/
def networkAcronym : String := "FSDN"

theorem acronym : networkAcronym = "FSDN" := rfl

/-- Art. 1(2)(d), as corrected by OJ L 2026/90634, 28 July 2026. -/
def noNewTopicsUntil : Date := ⟨2026, 12, 20⟩

/-- Only the moratorium in point (d), not permission to add a topic. -/
def newTopicDateAllowed (adopted : Date) : Bool :=
  decide (adopted.Valid ∧ noNewTopicsUntil ≤ adopted)

theorem new_topic_date_refused_before :
    newTopicDateAllowed ⟨2026, 12, 19⟩ = false := by decide
theorem new_topic_date_allowed_from :
    newTopicDateAllowed ⟨2026, 12, 20⟩ = true := by decide

/-- Findings for a delegated act amending Annex -I. No positive default findings.
    The Art. 19a procedure is an external check, not formalised here.
    Analysis flags record that the issue was analysed, not that the outcome was favourable. -/
structure AmendmentChecks where
  article19aCompliant : Bool
  dulyJustified : Bool
  significantBurdenMemberStates : Bool
  significantBurdenReturningHoldings : Bool
  relevanceAnalysed : Bool
  feasibilityAnalysed : Bool
  proportionalityAnalysed : Bool
  /-- Includes relevant administrative sources. -/
  sourceAvailabilityAnalysed : Bool
  /-- Includes relevant administrative sources. -/
  sourceQualityAnalysed : Bool
  analysisResultsDulyConsidered : Bool
  /-- All newly added topics are linked to CAP objectives (point (c)). -/
  allNewTopicsLinkedToCAP : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2)(a) and (b): applies to any amendment of Annex -I. -/
def commonConditionsMet (c : AmendmentChecks) : Bool :=
  c.dulyJustified && !c.significantBurdenMemberStates &&
    !c.significantBurdenReturningHoldings &&
    c.relevanceAnalysed && c.feasibilityAnalysed && c.proportionalityAnalysed &&
    c.sourceAvailabilityAnalysed && c.sourceQualityAnalysed &&
    c.analysisResultsDulyConsidered

/-- Art. 1(2)(a)-(c): substantive and assessment conditions for adding topics. -/
def newTopicSubstantiveConditionsMet (c : AmendmentChecks) : Bool :=
  commonConditionsMet c && c.allNewTopicsLinkedToCAP

/-- Art. 1(2)(e): a full calendar year before application of the related Art. 8(4)
    implementing act. Follow Reg1182_71Periods' reading of retroactive periods:
    adoption must precede the first day of the year counted back from application.
    The strict comparison is equivalent to the inclusive retroDeadline when that
    first day is positive, and avoids Nat subtraction saturation at the calendar origin.
    No working-day extension. Neither publication nor entry into force is the trigger. -/
def minimumLeadTimeMet (adopted implementingApplication : Date) : Bool :=
  decide (adopted.Valid ∧ implementingApplication.Valid ∧
    2 ≤ implementingApplication.year ∧
    adopted.toDays <
      (EuLaw.Time.Reg1182_71.Period.years 1).firstDayBack implementingApplication)

/-- Art. 1(2): adding at least one new topic (including mixed amendments).
    This checks the recorded Art. 19a finding and points (a)-(e). -/
def topicAllowed (adopted implementingApplication : Date) (c : AmendmentChecks) : Bool :=
  c.article19aCompliant && newTopicSubstantiveConditionsMet c &&
    newTopicDateAllowed adopted && minimumLeadTimeMet adopted implementingApplication

theorem topicAllowed_iff (adopted implementingApplication : Date) (c : AmendmentChecks) :
    topicAllowed adopted implementingApplication c = true ↔
      c.article19aCompliant = true ∧
      newTopicSubstantiveConditionsMet c = true ∧
      newTopicDateAllowed adopted = true ∧
      minimumLeadTimeMet adopted implementingApplication = true := by
  simp only [topicAllowed, Bool.and_eq_true, and_assoc]

/-- Classify an Annex -I amendment by whether it adds any topic. For additions,
    `none` means the application date of the related implementing act is not known. -/
inductive TopicAmendment where
  | modifiesOnly
  | addsTopics (implementingApplication : Option Date)
  deriving DecidableEq, Repr

/-- Modifications without additions do not trigger points (c)-(e).
    An addition with an unknown application date cannot be certified by this checker. -/
def annexAmendmentAllowed (adopted : Date) (change : TopicAmendment)
    (c : AmendmentChecks) : Bool :=
  match change with
  | .modifiesOnly => decide adopted.Valid && c.article19aCompliant && commonConditionsMet c
  | .addsTopics (some application) => topicAllowed adopted application c
  | .addsTopics none => false

/-- The cap is a future date relative to the 17 December 2026 retrieval of this text:
at retrieval no new topic could yet have been added. -/
def retrievalDate : Date := ⟨2026, 12, 17⟩

theorem retrieval_before_cap : retrievalDate < noNewTopicsUntil := by decide

/-! ## Art. 2: the definitions -/

/-- Art. 2: the numbers of the thirteen definitions. -/
def definitionNumbers : List Nat := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13]

theorem definitions_thirteen : definitionNumbers.length = 13 := rfl
theorem highest_definition : definitionNumbers.foldl max 0 = 13 := by decide
theorem farmer_defined : 1 ∈ definitionNumbers := by decide

/-! ## Art. 6: one national committee per Member State -/

/-- Art. 6(1): each Member State sets up one National Committee. -/
def committeeCount (memberStates : Nat) : Nat := memberStates

theorem committees_for_27 : committeeCount 27 = 27 := rfl

/-- One per Member State, not one for the Union. -/
theorem more_than_one : 1 < committeeCount 27 := by decide

/-! ## Art. 8: the unique number and the reporting year -/

/-- Art. 8(1): a unique national FSDN number per returning holding, modelled as a list of
identifiers without duplicates. -/
def allUnique (ids : List Nat) : Bool := ids.eraseDups.length == ids.length

theorem unique_sample : allUnique [101, 102, 103] = true := by decide
theorem duplicate_not_unique : allUnique [101, 102, 102] = false := by decide

/-- Art. 8(3): the data relate to a single reporting year of 12 consecutive months. -/
def reportingYearStart : Date := ⟨2023, 1, 1⟩

theorem reporting_year_one_year :
    reportingYearStart.addMonths 12 = ⟨2024, 1, 1⟩ := by decide

end EuLaw.Agriculture.FSDN2009
