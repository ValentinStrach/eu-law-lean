import EuLawLean.Agriculture.ActiveSubstanceAssessment2008

/-! Concrete cases for Regulation 33/2008. -/

open EuLaw.Agriculture.ActiveSubstanceAssessment2008
open EuLaw.Time

-- Arts. 1 and 2: the stages and the deadlines.
#guard stages.length == 4
#guard sourceRegulation .first == "Regulation 3600/92"
#guard firstDeadline.toDays < secondDeadline.toDays
#guard laterDeadline.toDays < metalaxylDeadline.toDays

-- Arts. 4 and 5: the dossier and the check.
#guard summaryElements.length == 6
#guard checkDays == 30
#guard outcomeOf false == .nonInclusionDecision

-- Art. 6: the published items.
#guard publishedItems.length == 4
