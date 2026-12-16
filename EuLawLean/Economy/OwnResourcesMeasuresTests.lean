import EuLawLean.Economy.OwnResourcesMeasures

/-!
# Tests: Regulation (EU, Euratom) 2021/768 on the own resources measures

Concrete cases for the estimate (Art. 1), the resources (Art. 2), the inspections (Art. 4),
the fraud threshold (Art. 5) and the dates (Arts. 6 and 9).
-/

namespace EuLaw.Economy.OwnResourcesMeasures

open EuLaw.Time

#guard ownResources.length == 4
#guard agentsValid true false == false
#guard requestedObservationMonths < observationMonths
#guard aboveThreshold 10000 == false
#guard aboveThreshold 10001 == true
#guard mayUseForOtherPurposes false == false
#guard appliesFrom.toDays < published.toDays
#guard (estimateDeadline 2021).toDays < (⟨2021, 12, 31⟩ : Date).toDays

end EuLaw.Economy.OwnResourcesMeasures
