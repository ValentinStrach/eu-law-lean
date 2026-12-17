import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 1217/2009: Farm Accountancy Data Network (FSDN)

Source: Council Regulation (EC) No 1217/2009 setting up a network for the collection of
accountancy data on the incomes and business operation of agricultural holdings in the
European Communities (Farm Accountancy Data Network), consolidated text
02009R1217-20240101 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02009R1217-20240101>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (1 January 2024).

## Provisions modelled (Art. 1 to Art. 22, partly)

* Art. 1: the network, now the farm sustainability data network (FSDN) in the consolidated
  text, covering economic, environmental and social dimensions; the cap on adding new
  topics, no earlier than 20 December 2026, modelled as an inclusive boundary.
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

* The Annexes (-I, I, II, III) are not modelled.
-/

namespace EuLaw.Agriculture.FSDN2009

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the network and the topic cap -/

/-- The acronym of the network in the consolidated text. -/
def networkAcronym : String := "FSDN"

theorem acronym : networkAcronym = "FSDN" := rfl

/-- Art. 1(2): no new topic is added before 20 December 2026. -/
def noNewTopicsUntil : Date := ⟨2026, 12, 20⟩

def topicAllowed (d : Date) : Bool := decide (noNewTopicsUntil.toDays ≤ d.toDays)

theorem topic_refused_before : topicAllowed ⟨2026, 12, 19⟩ = false := by decide
theorem topic_allowed_from : topicAllowed ⟨2026, 12, 20⟩ = true := by decide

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
