import EuLawLean.Environment.Ecolabel

/-! Tests for Regulation (EC) No 66/2010 on the EU Ecolabel, consolidated 02010R0066-20171114. -/

namespace EuLaw.Environment.Ecolabel

open EuLaw.Time

-- Art. 20: published 30 January 2010, in force 19 February 2010; Arts. 7(4) and 14 count from it.
#guard entryIntoForce == ⟨2010, 2, 19⟩
#guard entryIntoForce.addMonths 12 == workingPlanDeadline
#guard entryIntoForce.addMonths 60 == reportDeadline

-- Art. 2: scope.
def detergent : Product := { kind := .goods }
def campsite : Product := { kind := .service, forPayment := true }
def freeSample : Product := { kind := .goods, forPayment := false }
def bandage : Product := { kind := .goods, excluded := some .medicalDevice }
def vetDrug : Product := { kind := .goods, excluded := some .veterinaryMedicinal }
def exportOnly : Product := { kind := .goods, onUnionMarket := false }
#guard inScope detergent
#guard inScope campsite
#guard inScope freeSample
#guard !inScope bandage
#guard !inScope vetDrug
#guard !inScope exportOnly

-- Art. 6(6): substances, reusing the CLP categories and the REACH Art. 57 points.
def surfactant : Substance := { acuteTox := some .cat4 }
def biocide : Substance := { acuteTox := some .cat3 }
def fragrance : Substance := { aquaticChronic := some .c3 }
def formaldehyde : Substance := { cmr := [(.carc, .c1B)], concPcm := 50 }
def phthalate : Substance :=
  { art57 := EuLaw.Chemicals.REACH.Articles.art57Points { reprotoxic := some .cat1B },
    candidateListed := true, concPcm := 101, derogated := true }
def phthalateTrace : Substance := { phthalate with concPcm := 100 }
#guard surfactant.allowed
#guard !biocide.allowed
#guard !fragrance.allowed
#guard !formaldehyde.allowed
#guard ({ formaldehyde with derogated := true } : Substance).allowed
-- Above 0,1 % w/w a candidate-list substance cannot be derogated; at exactly 0,1 % it can.
#guard !phthalate.allowed
#guard phthalateTrace.allowed
#guard !derogationPermitted phthalate true true
#guard derogationPermitted phthalateTrace true false
#guard derogationPermitted formaldehyde false true
#guard !derogationPermitted formaldehyde false false
#guard hazardCondition .goods [surfactant]
#guard !hazardCondition .goods [surfactant, formaldehyde]
#guard hazardCondition .service [formaldehyde]

-- Arts. 2, 6(6) and 9(5): award.
#guard mayAward detergent [surfactant] true true
#guard !mayAward detergent [surfactant] true false
#guard !mayAward detergent [biocide] true true
#guard !mayAward bandage [] true true
#guard mayAward campsite [] true true

-- Art. 9(1): where to apply.
#guard mayApplyIn (.single "FR") "FR"
#guard !mayApplyIn (.single "FR") "DE"
#guard mayApplyIn (.several ["FR", "DE"]) "DE"
#guard mayApplyIn (.outside ["IT", "ES"]) "ES"
#guard !mayApplyIn (.outside ["IT", "ES"]) "PT"

-- Art. 9(5): two months from receipt; 15 March 2026 is a Sunday, so Monday 16 March.
#guard completenessDeadline [] ⟨2026, 1, 15⟩ == ⟨2026, 3, 16⟩
#guard completenessDeadline [] ⟨2026, 4, 10⟩ == ⟨2026, 6, 10⟩
-- Six months after notification on 15 January 2026 end on Wednesday 15 July 2026.
#guard !mayReject [] ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ false
#guard mayReject [] ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ false
#guard !mayReject [] ⟨2026, 1, 15⟩ ⟨2026, 9, 1⟩ true

-- Art. 9: use of the label.
def goodUse : LabelUse :=
  { awarded := true, compliant := true, feesPaid := true, contractConcluded := true,
    numberShown := true }
#guard goodUse.lawful
#guard !({ goodUse with contractConcluded := false } : LabelUse).lawful
#guard !({ goodUse with feesPaid := false } : LabelUse).lawful
#guard !({ goodUse with numberShown := false } : LabelUse).lawful
#guard !({ goodUse with inTradeMark := true } : LabelUse).lawful

-- Art. 8(2): nine months after consulting the EUEB on 2 March 2026.
#guard criteriaDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 12, 2⟩

-- Annex I.
#guard partAConsultationOk 2 ⟨2026, 1, 10⟩ ⟨2026, 2, 10⟩
#guard !partAConsultationOk 2 ⟨2026, 1, 10⟩ ⟨2026, 2, 9⟩
#guard !partAConsultationOk 1 ⟨2026, 1, 10⟩ ⟨2026, 3, 10⟩
#guard shortConsultationOk ⟨2026, 1, 10⟩ ⟨2026, 3, 10⟩
#guard !shortConsultationOk ⟨2026, 1, 10⟩ ⟨2026, 3, 9⟩

-- Arts. 10(5) and 11(1).
#guard art10Action true true true == .prohibitUse
#guard art10Action true true false == .informAwardingBody
#guard art10Action true false true == .noAction
#guard feesRepaidOnProhibition 150000 == 0
#guard !nationalExtensionAllowed false false
#guard nationalExtensionAllowed false true

-- Annex III 1: application fee ceilings (cents).
def bigCo : Applicant := {}
def smeCo : Applicant := { size := .sme }
def microCo : Applicant := { size := .micro }
def southCo : Applicant := { developingCountry := true }
def emasCo : Applicant := { emas := true, committed := true }
def isoCo : Applicant := { iso14001 := true, committed := true }
def bothCo : Applicant := { emas := true, iso14001 := true, committed := true }
def uncommitted : Applicant := { emas := true }
#guard maxApplicationFee bigCo == 200000
#guard maxApplicationFee smeCo == 60000
#guard maxApplicationFee southCo == 60000
#guard maxApplicationFee microCo == 35000
#guard maxApplicationFee { microCo with developingCountry := true } == 35000
#guard !applicationFeeLawful bigCo 19999
#guard applicationFeeLawful bigCo 20000
#guard applicationFeeLawful bigCo 200000
#guard !applicationFeeLawful bigCo 200001
#guard applicationFeeLawful smeCo 20000
#guard !applicationFeeLawful smeCo 60001
#guard !applicationFeeLawful microCo 40000
-- Reductions: 30 % EMAS, 15 % ISO 14001, not cumulative, only with the commitment.
#guard applicationFeeDue emasCo 200000 == 140000
#guard applicationFeeDue isoCo 200000 == 170000
#guard applicationFeeDue bothCo 200000 == 140000
#guard applicationFeeDue uncommitted 200000 == 200000
#guard applicationFeeDue { microCo with emas := true, committed := true } 35000 == 24500
#guard applicationFeeDue emasCo 20000 == 14000
#guard modificationFeeLawful 50000 50000
#guard !modificationFeeLawful 50000 50001

-- Annex III 2: annual fee. EUR 1 million of sales gives at most EUR 1 500.
#guard annualCap (.salesShare 100000000) == 150000
#guard annualCap (.salesShare 5000000000000) == 2500000
#guard annualCap .flat == 2500000
#guard annualFeeLawful bigCo .flat 100000 100000
#guard !annualFeeLawful bigCo .flat 2500001 2500001
#guard annualFeeLawful smeCo .flat 100000 75000
#guard !annualFeeLawful smeCo .flat 100000 75001
#guard !annualFeeLawful southCo .flat 100000 100000
#guard !annualFeeLawful bigCo (.salesShare 100000000) 200000 150001

-- Annex IV and Art. 19.
#guard contractEnd ⟨2028, 1, 1⟩ ⟨2027, 6, 30⟩ == ⟨2027, 6, 30⟩
#guard contractEnd ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ == ⟨2027, 1, 1⟩
#guard holderTerminationDate ⟨2026, 9, 15⟩ == ⟨2026, 12, 15⟩
#guard stockDisplayAllowed .holderNotice ⟨2026, 6, 30⟩ ⟨2026, 12, 30⟩ true
#guard !stockDisplayAllowed .holderNotice ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ true
#guard !stockDisplayAllowed .holderNotice ⟨2026, 6, 30⟩ ⟨2026, 8, 1⟩ false
#guard !stockDisplayAllowed .breach ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ true
#guard oldRegimeApplies true false ⟨2011, 6, 30⟩ ⟨2010, 6, 1⟩
#guard !oldRegimeApplies true true ⟨2011, 6, 30⟩ ⟨2010, 6, 1⟩
#guard !oldRegimeApplies true false ⟨2011, 6, 30⟩ ⟨2011, 7, 1⟩

end EuLaw.Environment.Ecolabel
