import EuLawLean.Social.ElectromagneticFields

/-! Concrete cases for Directive 2013/35/EU. -/

open EuLaw.Social.ElectromagneticFields
open EuLaw.Time

-- Arts. 1 and 2: scope.
#guard inFrequencyRange 300 == true
#guard inFrequencyRange 301 == false
#guard covers false false == true
#guard covers true false == false

-- Art. 3: ELVs and ALs.
#guard deemedCompliant false == true
#guard mustAct true false == true
#guard mayExceedLowElectricAls true true true == true
#guard mayExceedSensoryElv true true true true true == true

-- Art. 4: assessment.
#guard assessmentMethod false == "measurement or calculation"
#guard attentionPoints.length == 11
#guard assessmentNeeded true true true == false

-- Art. 5: prevention.
#guard actionPlanNeeded true false false == true
#guard actionPlanItems.length == 9
#guard signRequired true true true == false

-- Arts. 6 to 9: information, surveillance, penalties.
#guard informationTopics.length == 9
#guard examinationProvided false true == true
#guard costsBorneByWorker == false
#guard penaltyQualities.length == 3

-- Arts. 10 to 12: derogations and delegation.
#guard mriAllowed true true true true true == true
#guard militaryAllowed false == false
#guard alAdjustable true false == false
#guard delegationStart.toDays < delegationEnd.toDays
#guard objectionMonths true == 4

-- Arts. 14 to 18: dates.
#guard guidesDeadline.addMonths 6 == transpositionDeadline
#guard repealDate.toDays < transpositionDeadline.toDays
