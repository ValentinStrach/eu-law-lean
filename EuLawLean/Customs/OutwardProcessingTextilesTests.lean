import EuLawLean.Customs.OutwardProcessingTextiles

/-! Concrete cases for Regulation 3036/94. -/

open EuLaw.Customs.OutwardProcessingTextiles

-- Art. 1: scope and processing operation.
#guard inScope 50 == true
#guard inScope 64 == false
#guard processingOperation true true == true
#guard processingOperation true false == false
#guard arrangementApplies false true true == true

-- Art. 2: eligibility and conditions.
#guard eligible false == false
#guard authorised true true true true == true
#guard authorised true true true false == false
#guard derogationWithin 1400 == true
#guard derogationWithin 1401 == false

-- Art. 2(2)(d): extent against Annex II.
#guard operationExtentAllowed 3 5 == true
#guard operationExtentAllowed 6 5 == false
