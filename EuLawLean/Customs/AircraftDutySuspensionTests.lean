import EuLawLean.Customs.AircraftDutySuspension

/-! Tests for Regulation (EU) 2018/581 on the aircraft goods duty suspension. -/

namespace EuLaw.Customs.AircraftDutySuspension

open EuLaw.Time

-- Art. 1: the scope.
#guard interventions.length == 6
#guard suspended .rebuilding
#guard suspended .conversion
#guard lostAirworthinessOk true
#guard !(lostAirworthinessOk false)

-- Art. 2: the certificate.
#guard easaForm == "EASA Form 1"
#guard declarationCompleteness true false true
#guard declarationCompleteness false true true
#guard !(declarationCompleteness false false true)
#guard !(declarationCompleteness true false false)

-- Art. 3: the expert opinion.
#guard opinionRequested true
#guard !(opinionRequested false)
#guard opinionCostBearer == "importer"

-- Arts. 4 and 5: the procedure and the repeal.
#guard listProcedure == .examination
#guard construed "1147/2002" == "2018/581"
#guard construed "952/2013" == "952/2013"

-- Art. 6: dates.
#guard entryDate == ⟨2018, 4, 19⟩
#guard applicationDate == entryDate
#guard operativeLatest == ⟨2018, 12, 31⟩
#guard entryDate.toDays < operativeLatest.toDays

end EuLaw.Customs.AircraftDutySuspension
