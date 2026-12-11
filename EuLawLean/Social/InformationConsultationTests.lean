import EuLawLean.Social.InformationConsultation

/-!
# Tests: Directive 2002/14/EC, informing and consulting employees

Concrete cases checked at build time. The undertakings, workforces and national choices are
invented illustrations, not the law of any Member State.
-/

namespace EuLaw.Social.InformationConsultationTests

open EuLaw.Time
open EuLaw.Social.InformationConsultation

-- Art. 2(a): a non-profit public body with an economic activity is an undertaking.
def publicHospital : Entity := ⟨true, true, false, true⟩
def holdingOutsideEU : Entity := ⟨false, true, true, false⟩
#guard publicHospital.isUndertaking
#guard !holdingOutsideEU.isUndertaking

-- Art. 2(b): a staffed warehouse is an establishment; an empty letterbox office is not.
#guard (⟨true, true, true⟩ : BusinessUnit).isEstablishment
#guard !(⟨true, true, false⟩ : BusinessUnit).isEstablishment

-- Art. 3(1): thresholds 50 (undertakings) and 20 (establishments).
#guard inScope .undertakings 50
#guard !inScope .undertakings 49
#guard inScope .establishments 20
#guard !inScope .establishments 19

-- Art. 3(1) with C-385/05: a method leaving out assisted contracts undercounts.
def workforce : List WorkerCategory :=
  List.replicate 40 .standard ++ List.replicate 8 .assistedContract ++ List.replicate 4 .partTime
def excludeAssisted : CountingMethod := ⟨fun c => c == .assistedContract⟩
#guard headcount countAll workforce == 52
#guard headcount excludeAssisted workforce == 44
#guard inScope .undertakings (headcount countAll workforce)
#guard !inScope .undertakings (headcount excludeAssisted workforce)

-- Art. 3(2): a religious charity's regime is allowed only if it existed in 2002.
#guard particularProvisionsAllowed (some .religious) true true
#guard !particularProvisionsAllowed (some .religious) true false
#guard !particularProvisionsAllowed none true true

-- Art. 3(3) as deleted by Directive 2015/1794: seafarer exclusions end on 10 October 2017.
#guard seafarerExclusionLawful ⟨2016, 5, 1⟩
#guard !seafarerExclusionLawful ⟨2017, 10, 10⟩

-- Art. 10: an eligible Member State choosing undertakings and using the option.
def eligibleU : MemberState := ⟨.undertakings, false, false, true⟩
def eligibleE : MemberState := ⟨.establishments, false, false, true⟩
def withSystem : MemberState := ⟨.undertakings, true, false, true⟩
#guard eligibleU.threshold ⟨2005, 3, 23⟩ == 150
#guard eligibleU.threshold ⟨2007, 3, 23⟩ == 150
#guard eligibleU.threshold ⟨2007, 3, 24⟩ == 100
#guard eligibleU.threshold ⟨2008, 3, 23⟩ == 100
#guard eligibleU.threshold ⟨2008, 3, 24⟩ == 50
#guard eligibleE.threshold ⟨2006, 1, 1⟩ == 100
#guard eligibleE.threshold ⟨2007, 12, 1⟩ == 50
#guard eligibleE.threshold ⟨2009, 1, 1⟩ == 20
#guard withSystem.threshold ⟨2006, 1, 1⟩ == 50
#guard !eligibleU.applies ⟨2006, 1, 1⟩ 120
#guard eligibleU.applies ⟨2007, 9, 1⟩ 120
#guard withSystem.applies ⟨2006, 1, 1⟩ 120

-- Art. 11(1): transposition deadline 23 March 2005.
#guard transposedInTime ⟨2005, 3, 23⟩
#guard !transposedInTime ⟨2005, 3, 24⟩

-- Art. 4(2) with Art. 9(1): classification of matters.
#guard Matter.collectiveRedundancy.subject == .substantialChange
#guard Matter.transferOfUndertaking.alsoGoverned == some .transfers
#guard Matter.threatToEmployment.subject == .employment
#guard Matter.economicSituation.subject == .development

-- Art. 4(4)(e): a plant reorganisation consulted without any aim of agreement fails.
def noAim : Process := ⟨true, true, true, true, true, true, true, false⟩
def fullProcess : Process := ⟨true, true, true, true, true, true, true, true⟩
def lateInfo : Process := ⟨true, false, true, true, true, true, true, true⟩
#guard !complies (defaultObligation .substantialChange true) noAim
#guard complies (defaultObligation .substantialChange false) noAim
#guard complies (defaultObligation .substantialChange true) fullProcess
#guard !complies (defaultObligation .employment true) lateInfo
#guard complies (defaultObligation .development true) ⟨true, true, false, false, false, false, false, false⟩

-- Arts. 5 and 6(2): the regime.
#guard obligation ⟨true, false⟩ .employment true == none
#guard obligation ⟨false, true⟩ .substantialChange true == some ⟨false, false, false⟩
#guard obligation ⟨false, false⟩ .employment true == some ⟨true, true, false⟩
def sectorAgreement : Agreement := ⟨true, true, true, ⟨2004, 1, 15⟩⟩
#guard sectorAgreement.mayDerogate
#guard !({ sectorAgreement with withinNationalLimits := false } : Agreement).mayDerogate

-- Art. 6(1): confidential takeover plans.
def takeoverPlan : Information := ⟨true, true⟩
def publicFigures : Information := ⟨false, true⟩
#guard !mayDisclose true takeoverPlan .employee false true
#guard mayDisclose true takeoverPlan .thirdParty true false
#guard !mayDisclose false takeoverPlan .thirdParty true false
#guard mayDisclose false publicFigures .thirdParty false true
#guard reviewRequired true false

-- Arts. 1(2), 7, 8: national law.
#guard (⟨true, true, true, true, true⟩ : NationalLaw).compliant
#guard !(⟨true, false, true, true, true⟩ : NationalLaw).compliant

-- Arts. 4(1), 9(3), 9(4): more favourable national thresholds, no regression.
#guard nationalThresholdValid .undertakings 35
#guard !nationalThresholdValid .establishments 25
#guard !noRegression 30 50

-- C-176/12: no disapplication between private parties.
#guard !disapplicationAvailable false

end EuLaw.Social.InformationConsultationTests
