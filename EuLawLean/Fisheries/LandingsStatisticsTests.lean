import EuLawLean.Fisheries.LandingsStatistics

/-! Tests for Regulation (EC) No 1921/2006 on landings statistics. -/

namespace EuLaw.Fisheries.LandingsStatistics

open EuLaw.Time

-- Arts. 2 and 3: scope.
#guard vesselCovered true false == true
#guard vesselCovered false true == true
#guard vesselCovered false false == false
#guard nationalTotal [10, 20, 12] == 42
#guard samplingPossible true == true

-- Art. 4: unit values.
#guard unitValue 100 10 == 10
#guard unitValue 100 0 == 0

-- Arts. 5 and 6: submission and methodology.
#guard submissions 3 == 3
#guard methodologyLimit == ⟨2008, 1, 19⟩
#guard reportedBy ⟨2008, 1, 19⟩ == true
#guard reportedBy ⟨2008, 1, 20⟩ == false

-- Arts. 7 to 11: transitions, delegation, assessment, committee.
#guard transitionValid 3 == true
#guard transitionValid 4 == false
#guard derogationRequested true == true
#guard delegatedAct "x" == true
#guard assessmentYear 0 == 2010
#guard assessmentYear 1 == 2013
#guard examinationArticle == 5

-- Arts. 12 and 13.
#guard repealedRegulation == "1382/91"

end EuLaw.Fisheries.LandingsStatistics
