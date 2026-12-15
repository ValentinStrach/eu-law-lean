import EuLawLean.Sanctions.BlockingStatuteCriteria

/-! Tests for Implementing Regulation (EU) 2018/1101 on the blocking statute criteria. -/

namespace EuLaw.Sanctions.BlockingStatuteCriteria

open EuLaw.Time

-- Art. 2: definitions.
#guard definitions.length == 4
#guard subsequent true == true

-- Art. 3: applications.
#guard validApplication true true == true
#guard validApplication true false == false
#guard inWriting true == true
#guard electronicSubmission == true

-- Art. 4: non-cumulative criteria.
#guard anyMet [false, true, false] == true
#guard anyMet [false, false, false] == false
#guard allMet [false, true, false] == false
#guard protectedInterestAtRisk "context" == true
#guard investigationOngoing true == true

-- Art. 5: outcome.
#guard draftDecision true == true
#guard draftDecision false == false
#guard measuresFor 2 == 2

-- Art. 6: data protection.
#guard gdprCompliant true == true
#guard controller == "Service for Foreign Policy Instruments"

end EuLaw.Sanctions.BlockingStatuteCriteria
