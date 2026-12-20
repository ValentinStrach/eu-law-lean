import EuLawLean.Statistics.Tourism

/-! Concrete cases for Regulation 692/2011. -/

open EuLaw.Statistics.Tourism
open EuLaw.Time

-- Art. 2: tourism and its aggregates.
#guard isTourism true true false == true
#guard isTourism true true true == false
#guard isNationalTourism true false == true
#guard isInternalTourism false true == true
#guard definedTerms.length == 14

-- Arts. 3 to 5: blocks, scope and pilots.
#guard dataBlocks.length == 4
#guard scopeRequirements.length == 5
#guard pilotProgrammes.length == 2
#guard mandatory == false

-- Art. 6: the quality report deadline, nine months after 31 December 2020.
#guard qualityReportDeadline ⟨2020, 12, 31⟩ == ⟨2021, 9, 30⟩

-- Art. 7: the evaluation reports.
#guard evaluationDate 0 == ⟨2016, 8, 12⟩
#guard evaluationDate 1 == ⟨2021, 8, 12⟩

-- Art. 8: combinations of sources.
#guard mayCombine ["surveys"] == true
#guard mayCombine ["surveys", "rumour"] == false

-- Art. 9: transmission deadlines.
#guard monthlyWeeks 2020 == 8
#guard monthlyWeeks 2021 == 8
#guard monthlyWeeks 2022 == 6

-- Art. 11: delegation and objection.
#guard delegationEnd == ⟨2016, 8, 11⟩
#guard inOppositionWindow ⟨2016, 5, 11⟩ == true
#guard inOppositionWindow ⟨2016, 5, 10⟩ == false
#guard objectionMonths true == 4

-- Arts. 13 and 14: repeal and entry into force.
#guard underOldDirective 2011 == true
#guard underOldDirective 2012 == false
#guard inForceOn == ⟨2011, 8, 11⟩
