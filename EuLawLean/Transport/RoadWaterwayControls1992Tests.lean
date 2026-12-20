import EuLawLean.Transport.RoadWaterwayControls1992

/-! Concrete cases for Regulation 3912/92. -/

open EuLaw.Transport.RoadWaterwayControls1992
open EuLaw.Time

-- Art. 1: scope.
#guard inScope true false true == true
#guard inScope false false true == false
#guard mayControlOnEntry false == false

-- Art. 2: what a control is.
#guard isControl true == true
#guard controlOperations.length == 4

-- Art. 3: the location.
#guard controlLocation true == .internalFrontier
#guard controlLocation false == .throughoutTerritory

-- Arts. 4 and 5: cooperation and entry into force.
#guard implemented true true == true
#guard inForceOn == ⟨1993, 1, 1⟩
