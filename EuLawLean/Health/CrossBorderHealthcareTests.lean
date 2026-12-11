import EuLawLean.Health.CrossBorderHealthcare

/-!
# Tests: Directive 2011/24/EU on patients' rights in cross-border healthcare

Illustrative cases; amounts in euro cents.
-/

namespace EuLaw.Health.CrossBorderHealthcare.Tests

open EuLaw.Time EuLaw.Health.CrossBorderHealthcare

-- Art. 22 and Art. 21: dates
#guard inForce == ⟨2011, 4, 24⟩
#guard transpositionDeadlineFor false == ⟨2013, 10, 25⟩
#guard transpositionDeadlineFor true == ⟨2016, 6, 30⟩

-- Art. 20(1): reports in 2027, 2032 and 2037
#guard reportDue 0 == ⟨2027, 10, 25⟩
#guard reportDue 1 == ⟨2032, 10, 25⟩
#guard reportDue 2 == ⟨2037, 10, 25⟩

-- Art. 19(1): notified on 15 January 2026, objection until 15 March, or 15 May if extended
#guard objectionDeadline ⟨2026, 1, 15⟩ false == ⟨2026, 3, 15⟩
#guard objectionDeadline ⟨2026, 1, 15⟩ true == ⟨2026, 5, 15⟩

-- Art. 14 and EHDS Art. 103: applies in 2026, still on 25 March 2031, deleted from 26 March 2031
#guard eHealthArticleApplies ⟨2026, 12, 11⟩
#guard eHealthArticleApplies ⟨2031, 3, 25⟩
#guard !eHealthArticleApplies ⟨2031, 3, 26⟩

-- Art. 23: addressed to EU Member States only
#guard addressee .DE && addressee .EL && !addressee .NO && !addressee .CH

-- Art. 1(3): scope
def hipReplacement : Service := ⟨false, false, false⟩
def homeCare : Service := ⟨true, false, false⟩
def kidneyAllocation : Service := ⟨false, true, false⟩
def measlesProgramme : Service := ⟨false, false, true⟩

#guard applies hipReplacement .reimbursement
#guard !applies homeCare .reimbursement
#guard !applies kidneyAllocation .cooperation
#guard !applies measlesProgramme .reimbursement
#guard applies measlesProgramme .cooperation

-- Art. 3(c): competent State under Reg 883/2004, otherwise State of insurance
#guard affiliationState (some .BE) .FR == .BE
#guard affiliationState none .FR == .FR

-- Art. 3(d), (e): a Belgian patient treated in Lille
def lille : Episode := ⟨.BE, .FR, .FR, false, none⟩
-- Art. 3(d): teleconsultation from Belgium with a Dutch provider
def teleNL : Episode := ⟨.BE, .BE, .NL, true, none⟩
-- Art. 3(e): domestic consultation, prescription later issued in Germany
def rxDE : Episode := ⟨.BE, .BE, .BE, false, some .DE⟩
-- purely domestic care
def domestic : Episode := ⟨.BE, .BE, .BE, false, some .BE⟩

#guard lille.crossBorder
#guard teleNL.treatment == .NL
#guard teleNL.crossBorder
#guard rxDE.crossBorder
#guard !domestic.crossBorder

-- Art. 4(4): domestic scale EUR 250 for an MRI
def sameScale : Fee := ⟨25000, some 25000, 0, false⟩
def surcharge : Fee := ⟨30000, some 25000, 0, false⟩
def freeLower : Fee := ⟨24000, some 25000, 0, true⟩
def noComparable : Fee := ⟨18000, none, 18000, false⟩
def noComparableOff : Fee := ⟨20000, none, 18000, false⟩

#guard feeCompliant sameScale
#guard !feeCompliant surcharge
#guard feeCompliant freeLower
#guard feeCompliant noComparable
#guard !feeCompliant noComparableOff

-- Art. 7(4): knee surgery abroad at EUR 8 000; domestic tariff EUR 6 500
def knee : Claim := ⟨800000, 650000, true, false⟩
-- cheaper abroad: EUR 5 000 against a domestic tariff of EUR 6 500
def cheaperAbroad : Claim := ⟨500000, 650000, true, false⟩
-- full cost reimbursed by national choice
def kneeFull : Claim := ⟨800000, 650000, true, true⟩
-- not in the basket of benefits
def cosmetic : Claim := ⟨300000, 0, false, false⟩

#guard reimbursement knee == 650000
#guard reimbursement cheaperAbroad == 500000
#guard reimbursement kneeFull == 800000
#guard reimbursement cosmetic == 0

-- Art. 7(4), third subparagraph: travel of EUR 400, documented, provided for by national law
def travel : RelatedCosts := ⟨40000, true, true⟩
def travelUndocumented : RelatedCosts := ⟨40000, true, false⟩
#guard totalReimbursement knee travel == 690000
#guard totalReimbursement knee travelUndocumented == 650000

-- Art. 8(2): categories
def planned2Nights : Care := ⟨true, 2, false, false, false, false⟩
def petScan : Care := ⟨true, 0, true, false, false, false⟩
def consultation : Care := ⟨true, 0, false, false, false, false⟩
def experimental : Care := ⟨false, 0, false, true, false, false⟩
def doubtfulClinic : Care := ⟨false, 0, false, false, true, false⟩
def doubtfulButUnionStandards : Care := ⟨false, 0, false, false, true, true⟩
def unplannedStay : Care := ⟨false, 1, false, false, false, false⟩

#guard requiresAuthorisation true planned2Nights
#guard requiresAuthorisation true petScan
#guard !requiresAuthorisation true consultation
#guard requiresAuthorisation true experimental
#guard requiresAuthorisation true doubtfulClinic
#guard !requiresAuthorisation true doubtfulButUnionStandards
#guard !requiresAuthorisation true unplannedStay
#guard !requiresAuthorisation false planned2Nights

-- Art. 8(3): Reg 883/2004 conditions met, patient does not object
def viaReg883 : Request :=
  ⟨planned2Nights, true, true, false, false, false, false, false, false, false⟩
-- same, patient prefers the Directive (e.g. private provider)
def optOut : Request :=
  ⟨planned2Nights, true, true, true, false, false, false, false, false, false⟩
-- Art. 8(5): waiting list beyond the medically justifiable time
def waitingList : Request :=
  ⟨planned2Nights, true, false, false, false, false, false, false, false, false⟩
-- Art. 8(6)(d): available at home in time
def availableAtHome : Request :=
  ⟨planned2Nights, true, false, false, true, false, false, false, false, false⟩
-- Art. 8(6)(c): provider raising serious concerns, despite the waiting list
def badProvider : Request :=
  ⟨planned2Nights, true, false, false, false, false, false, true, false, false⟩
-- C-243/19: domestic method contrary to religious beliefs, no capacity justification
def religious : Request :=
  ⟨planned2Nights, true, false, false, true, false, false, false, true, false⟩
-- C-243/19: same, with a capacity justification
def religiousJustified : Request :=
  ⟨planned2Nights, true, false, false, true, false, false, false, true, true⟩
-- Art. 7(1): not entitled
def notEntitled : Request :=
  ⟨planned2Nights, false, false, false, false, false, false, false, false, false⟩
-- consultation: no authorisation may be required
def consultReq : Request :=
  ⟨consultation, true, false, false, true, false, false, false, false, false⟩

#guard assess true viaReg883 == .grantReg883
#guard assess true optOut == .mustGrant
#guard assess true waitingList == .mustGrant
#guard assess true availableAtHome == .mayRefuse
#guard refusalGrounds availableAtHome == [.timely]
#guard assess true badProvider == .mayRefuse
#guard refusalGrounds badProvider == [.provider]
#guard assess true religious == .mustGrant
#guard assess true religiousJustified == .mayRefuse
#guard assess true notEntitled == .mayRefuse
#guard assess true consultReq == .notRequired

-- Art. 7(8), (10) and C-777/18: amount due on the knee claim
#guard amountDue true true false knee == 650000
#guard amountDue true false false knee == 0
#guard amountDue true false true knee == 650000
#guard amountDue false false false knee == 650000

-- Art. 9(3) and C-777/18 point 3: 31 days to grant, 23 days to refuse
def hungarian : Procedure := ⟨31, 23, true, true, true, true⟩
#guard procedureCompliant hungarian
#guard !procedureCompliant { hungarian with considersUrgency := false }
#guard decisionDeadline hungarian ⟨2026, 3, 2⟩ true == ⟨2026, 4, 2⟩
#guard decisionDeadline hungarian ⟨2026, 3, 2⟩ false == ⟨2026, 3, 25⟩

-- Art. 11: an Italian prescription for an authorised product presented in Austria
def italianRx : Prescription := ⟨true, true, false, false, false, false, false⟩
def narcoticRx : Prescription := ⟨true, true, true, false, false, false, false⟩
def illegibleRx : Prescription := ⟨true, true, false, false, false, true, false⟩
def unauthorisedRx : Prescription := ⟨false, true, false, false, false, false, false⟩

#guard mustDispense italianRx
#guard !mustDispense narcoticRx
#guard !mustDispense illegibleRx
#guard !mustDispense unauthorisedRx

-- Art. 12(2): at least three distinct objectives
#guard ernObjectivesMet [.rareExpertise, .research, .mobility]
#guard !ernObjectivesMet [.rareExpertise, .research]
#guard !ernObjectivesMet [.research, .research, .rareExpertise]

end EuLaw.Health.CrossBorderHealthcare.Tests
