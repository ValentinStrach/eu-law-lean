import EuLawLean.Agriculture.FSDN2009

/-!
# Regulation (EC) No 1217/2009: tests

Worked cases for `FSDN2009.lean`.
-/

namespace EuLaw.Agriculture.FSDN2009Tests

open EuLaw.Time EuLaw.Agriculture.FSDN2009

#guard networkAcronym == "FSDN"
private def compliant : AmendmentChecks where
  article19aCompliant := true
  dulyJustified := true
  significantBurdenMemberStates := false
  significantBurdenReturningHoldings := false
  relevanceAnalysed := true
  feasibilityAnalysed := true
  proportionalityAnalysed := true
  sourceAvailabilityAnalysed := true
  sourceQualityAnalysed := true
  analysisResultsDulyConsidered := true
  allNewTopicsLinkedToCAP := true

private def adoption : Date := ⟨2026, 12, 20⟩
private def application : Date := ⟨2027, 12, 21⟩

-- (d): the corrected moratorium is inclusive and independent of the lead time.
#guard !newTopicDateAllowed ⟨2026, 12, 19⟩
#guard newTopicDateAllowed adoption
#guard newTopicDateAllowed ⟨2026, 12, 21⟩
#guard minimumLeadTimeMet ⟨2026, 12, 19⟩ application
#guard !topicAllowed ⟨2026, 12, 19⟩ application compliant

-- (e): exactly one full calendar year, excluding the application day.
-- Adoption on 20 Dec 2026 leaves the full year 21 Dec 2026 -- 20 Dec 2027.
#guard !minimumLeadTimeMet adoption ⟨2027, 12, 19⟩
#guard !minimumLeadTimeMet adoption ⟨2027, 12, 20⟩
#guard minimumLeadTimeMet adoption application
#guard minimumLeadTimeMet adoption ⟨2027, 12, 22⟩
#guard !topicAllowed adoption ⟨2027, 12, 20⟩ compliant
#guard topicAllowed adoption application compliant
#guard topicAllowed adoption ⟨2027, 12, 22⟩ compliant

-- Calendar year, not 365 days; clamping for a leap-day application anniversary.
#guard !minimumLeadTimeMet ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩
#guard !minimumLeadTimeMet ⟨2027, 2, 28⟩ ⟨2028, 2, 29⟩
#guard minimumLeadTimeMet ⟨2027, 2, 27⟩ ⟨2028, 2, 29⟩
#guard minimumLeadTimeMet ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩
-- Weekend deadline: 20 Dec 2026 is Sunday; no extension to Monday.
#guard !minimumLeadTimeMet ⟨2026, 12, 21⟩ application
-- No false success from invalid dates or saturated calendar arithmetic.
#guard !newTopicDateAllowed ⟨2026, 12, 32⟩
#guard !minimumLeadTimeMet ⟨2026, 12, 32⟩ application
#guard !minimumLeadTimeMet adoption ⟨2027, 2, 30⟩
#guard !minimumLeadTimeMet application adoption
#guard !minimumLeadTimeMet ⟨1, 1, 1⟩ ⟨2, 1, 1⟩

-- All substantive findings and the external Art. 19a check are necessary.
#guard commonConditionsMet compliant
#guard newTopicSubstantiveConditionsMet compliant
#guard !topicAllowed adoption application { compliant with article19aCompliant := false }
#guard !topicAllowed adoption application { compliant with dulyJustified := false }
#guard !topicAllowed adoption application { compliant with significantBurdenMemberStates := true }
#guard !topicAllowed adoption application { compliant with significantBurdenReturningHoldings := true }
#guard !topicAllowed adoption application { compliant with relevanceAnalysed := false }
#guard !topicAllowed adoption application { compliant with feasibilityAnalysed := false }
#guard !topicAllowed adoption application { compliant with proportionalityAnalysed := false }
#guard !topicAllowed adoption application { compliant with sourceAvailabilityAnalysed := false }
#guard !topicAllowed adoption application { compliant with sourceQualityAnalysed := false }
#guard !topicAllowed adoption application { compliant with analysisResultsDulyConsidered := false }
#guard !topicAllowed adoption application { compliant with allNewTopicsLinkedToCAP := false }

-- Modification alone can occur before the cap without a new-topic CAP link or lead time.
#guard annexAmendmentAllowed ⟨2026, 12, 19⟩ .modifiesOnly
  { compliant with allNewTopicsLinkedToCAP := false }
#guard !annexAmendmentAllowed ⟨2026, 12, 19⟩ .modifiesOnly
  { compliant with dulyJustified := false }
#guard !annexAmendmentAllowed ⟨2026, 12, 19⟩ .modifiesOnly
  { compliant with article19aCompliant := false }
#guard !annexAmendmentAllowed ⟨2026, 12, 19⟩ (.addsTopics (some application)) compliant
#guard annexAmendmentAllowed adoption (.addsTopics (some application)) compliant
#guard !annexAmendmentAllowed adoption (.addsTopics (some ⟨2027, 12, 20⟩)) compliant
#guard !annexAmendmentAllowed adoption (.addsTopics none) compliant

#guard retrievalDate < noNewTopicsUntil
#guard definitionNumbers.length == 13
#guard committeeCount 27 == 27
#guard allUnique [101, 102, 103]
#guard !allUnique [101, 102, 102]
#guard reportingYearStart.addMonths 12 == (⟨2024, 1, 1⟩ : Date)

end EuLaw.Agriculture.FSDN2009Tests
