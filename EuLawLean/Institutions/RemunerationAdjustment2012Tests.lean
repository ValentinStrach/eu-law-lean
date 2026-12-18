import EuLawLean.Institutions.RemunerationAdjustment2012

/-! Concrete cases for Regulation 423/2014. -/

open EuLaw.Institutions.RemunerationAdjustment2012
open EuLaw.Time

-- Art. 1: the replaced date.
#guard replacedDate.toDays < adjustmentDate.toDays
#guard adjustment2011Bp < adjustment2012Bp

-- Arts. 4 and 5: allowances.
#guard parentalLeaveCents < parentalLeaveSingleCents
#guard educationSecondCents < educationCents
#guard expatriationOtherCents < expatriationMinimumCents

-- Art. 6: the kilometre bands.
#guard kmRate 200 == 0
#guard kmRate 201 == 3820
#guard kmRate 1001 == 6367
#guard kmRate 2001 == 3820
#guard kmRate 10001 == 0
#guard trainSupplementCents 724 == 0
#guard trainSupplementCents 725 == 19100
#guard trainSupplementCents 1450 == 19100
#guard trainSupplementCents 1451 == 38196

-- Arts. 11 to 14: limits, shiftwork, coefficient.
#guard orderedLimits 101092 202183 == true
#guard shiftworkCents.foldl max 0 == 86672
#guard 50000 < taxCoefficient && taxCoefficient < 60000

-- Arts. 16 and 18: fixed allowances and entry into force.
#guard fixedLowerGradesCents < fixedHigherGradesCents
#guard inForceOn == ⟨2014, 5, 1⟩
#guard adjustmentDate.toDays < inForceOn.toDays
