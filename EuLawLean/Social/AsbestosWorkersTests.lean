import EuLawLean.Social.AsbestosWorkers

/-!
# Tests: Directive 2009/148/EC on the protection of workers from asbestos

Concrete cases for the limit values (Art. 8), the national margin (Art. 1), the derogations
(Art. 3), the prohibitions (Art. 5), countable fibres (Art. 7), the exceeding of the limit
(Art. 10), identification, protection and the plan of work (Arts. 11 to 13), training and
permits (Arts. 14 and 15), information, health surveillance, records and penalties (Arts. 17
to 20) and entry into force (Art. 25).
-/

namespace EuLaw.Social.AsbestosWorkers

open EuLaw.Time

/-! ## Art. 8: limit values -/

#guard withinLimit 10 limitUntil2029 == true
#guard withinLimit 11 limitUntil2029 == false
#guard withinLimit 2 limitGeneral == true
#guard withinLimit 3 limitGeneral == false
#guard ensuresOneLimit false true == true

/-! ## Art. 1: national margin -/

#guard atLeastAsProtective 5 == true
#guard atLeastAsProtective 11 == false

/-! ## Arts. 3 and 5: derogations and prohibitions -/

#guard mayDerogate true true false == false
#guard mayDerogate true false true == false
#guard densityLow 999 == true
#guard densityLow 1000 == false
#guard manufacturingAllowed false == false

/-! ## Arts. 6, 7 and 10: methods, fibres and the limit value -/

#guard isCountable 8000 500 == true
#guard isCountable 6000 2500 == false
#guard belowLimit 10 10 == false
#guard belowLimit 9 10 == true
#guard mayContinue true false == false
#guard mayContinue true true == true

/-! ## Arts. 11 to 13: identification, protection and plan of work -/

#guard workMayStart false false == false
#guard protectiveMeasures true true true false == false
#guard planRequired false true == true
#guard planComplete true true false == false

/-! ## Arts. 14 to 17: training, permits, information -/

#guard trainingDue false 5 == false
#guard trainingDue true 0 == false
#guard trainingDue true 1 == true
#guard permitGranted true false == false
#guard informedAndConsulted true false false == false
#guard informedAndConsulted true true true == true

/-! ## Arts. 18 to 20: health surveillance, records, penalties -/

#guard mayExpose false == false
#guard reassessmentDue 2 == false
#guard reassessmentDue 3 == true
#guard keptLongEnough 39 == false
#guard keptLongEnough 40 == true
#guard penaltyPrinciples true true false == false

/-! ## Art. 25: entry into force -/

#guard inForce.toDays == (⟨2010, 1, 5⟩ : Date).toDays
#guard inForce.toDays == published.toDays + 20

end EuLaw.Social.AsbestosWorkers
