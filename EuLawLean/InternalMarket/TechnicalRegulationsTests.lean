import EuLawLean.InternalMarket.TechnicalRegulations

/-!
# Directive (EU) 2015/1535 (TRIS): tests

Realistic cases run through `EuLaw.InternalMarket.TechnicalRegulations`: the facts of CIA
Security (C-194/94) and Unilever (C-443/98), typical Information Society service rules and the
standstill periods of Art. 6 counted with Regulation 1182/71.
-/

namespace EuLaw.InternalMarket.TechnicalRegulationsTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.InternalMarket.TechnicalRegulations

/-! ## Definitions (Art. 1) -/

-- Art. 1(1)(b): video on demand is an Information Society service.
#guard ServiceFeatures.isInformationSocietyService {}
-- Art. 1(1)(b)(iii), Annex I point 3: a broadcast is not provided on individual request.
#guard !ServiceFeatures.isInformationSocietyService { individualRequest := false }
-- Art. 1(1)(b)(i), Annex I point 1: a medical examination at the doctor's office is not at a
-- distance.
#guard !ServiceFeatures.isInformationSocietyService { atDistance := false }
-- Art. 1(1)(a): handicraft that is not industrially manufactured is not a product.
#guard !ProductKind.isProduct .notAProduct
#guard ProductKind.isProduct .fish

-- CIA Security, operative part point 1: the Royal Decree on the approval procedure for alarm
-- systems is a technical regulation.
def ciaRoyalDecree : Measure := { category := .technicalSpecification }
#guard ciaRoyalDecree.isTechnicalRegulation
#guard ciaRoyalDecree.mustNotify
-- CIA Security, operative part point 1: Art. 4 of the Law on security firms (authorisation of
-- the firm itself) is not a technical regulation.
def ciaSecurityFirmLicence : Measure := { category := .other }
#guard !ciaSecurityFirmLicence.isTechnicalRegulation
#guard !ciaSecurityFirmLicence.mustNotify

-- Art. 1(1)(e)(i): a rule requiring online platforms to verify the age of users is a rule on
-- services.
def ageVerification : Measure := { category := .ruleOnServices }
#guard ageVerification.isTechnicalRegulation
-- Art. 1(1)(e)(ii): a general rule on consumer contracts affecting online shops only
-- incidentally is not.
def generalContractRule : Measure := { category := .ruleOnServices, specificallyAimed := false }
#guard !generalContractRule.isTechnicalRegulation
-- Art. 1(1)(f): a ban on online gambling services is a technical regulation.
def onlineGamblingBan : Measure := { category := .serviceProhibition }
#guard onlineGamblingBan.isTechnicalRegulation

-- Art. 1(1)(f)(i): a decree giving a presumption of conformity to a national code of practice.
def codeOfPractice : Measure := { category := .technicalSpecification, compulsion := .presumptionOfConformity }
#guard codeOfPractice.mustNotify
-- Art. 1(1)(f)(ii): a public procurement tender specification is not a de facto regulation.
def tenderSpec : Measure := { category := .technicalSpecification, compulsion := .voluntaryAgreement, procurementSpecification := true }
#guard !tenderSpec.isTechnicalRegulation
-- Art. 1(1)(f)(iii): a reimbursement rule linked to social security is not.
def reimbursement : Measure := { category := .technicalSpecification, compulsion := .fiscalIncentive, socialSecurityLinked := true }
#guard !reimbursement.isTechnicalRegulation
-- Art. 1(1)(f): a purely voluntary national standard is not.
def voluntaryStandard : Measure := { category := .technicalSpecification, compulsion := .notCompulsory }
#guard !voluntaryStandard.isTechnicalRegulation

/-! ## Exclusions (Arts. 1(2) to (6) and 7) -/

-- Art. 1(2): rules on television broadcasting.
def tvRule : Measure := { category := .ruleOnServices, broadcasting := true }
#guard !tvRule.mustNotify
-- Art. 1(4): a rule on investment services covered by Union financial services law.
def investmentRule : Measure := { category := .ruleOnServices, financialServicesMatter := true }
#guard !investmentRule.mustNotify
-- Art. 1(5): a rule of a regulated market: no draft notification, but Art. 5(3) applies.
def marketRule : Measure := { category := .ruleOnServices, regulatedMarketRule := true }
#guard !marketRule.mustNotify
#guard marketRule.mustCommunicateDefinitive
-- Art. 7(1)(a): transposing a harmonised Union requirement.
def transposition : Measure := { category := .technicalSpecification, art7Ground := some .bindingUnionAct }
#guard !transposition.mustNotify
#guard !transposition.mustCommunicateDefinitive

/-! ## Standstill (Art. 6) -/

def receipt2026 : Procedure := { receipt := ⟨2026, 1, 15⟩ }

-- Art. 6(1): three months from 15 January 2026 end on 15 April 2026.
#guard standstillMonths ciaRoyalDecree receipt2026 == 3
#guard standstillLastDay ciaRoyalDecree receipt2026 == some (Date.toDays ⟨2026, 4, 15⟩)
#guard !mayAdoptOn ciaRoyalDecree receipt2026 ⟨2026, 4, 15⟩
#guard mayAdoptOn ciaRoyalDecree receipt2026 ⟨2026, 4, 16⟩
-- Reg 1182/71 Art. 3(2)(c): three months from 30 November 2026 end on 28 February 2027.
def receiptNov : Procedure := { receipt := ⟨2026, 11, 30⟩ }
#guard standstillLastDay ciaRoyalDecree receiptNov == some (Date.toDays ⟨2027, 2, 28⟩)

-- Art. 6(2) second indent: a detailed opinion on a product rule gives six months.
def withOpinion : Procedure := { receipt := ⟨2026, 1, 15⟩, detailedOpinion := true }
#guard standstillMonths ciaRoyalDecree withOpinion == 6
#guard standstillLastDay ciaRoyalDecree withOpinion == some (Date.toDays ⟨2026, 7, 15⟩)
-- Art. 6(2) third indent: on a rule on services, four months.
#guard standstillMonths ageVerification withOpinion == 4
-- Art. 6(2) first indent: on a voluntary agreement, four months.
def packagingPact : Measure := { category := .otherRequirement, compulsion := .voluntaryAgreement }
#guard standstillMonths packagingPact withOpinion == 4

-- Art. 6(3): an announced Union act gives 12 months for products, not for rules on services.
def announced : Procedure := { receipt := ⟨2026, 1, 15⟩, unionActAnnounced := true }
#guard standstillMonths ciaRoyalDecree announced == 12
#guard standstillMonths ageVerification announced == 3
-- Art. 6(4): a pending proposal gives 12 months also for rules on services.
def pending : Procedure := { receipt := ⟨2026, 1, 15⟩, pendingProposal := true }
#guard standstillMonths ageVerification pending == 12
-- Art. 6(5): a Council position at first reading extends to 18 months.
def council : Procedure := { receipt := ⟨2026, 1, 15⟩, pendingProposal := true, councilPosition := true }
#guard standstillMonths ageVerification council == 18
#guard standstillLastDay ageVerification council == some (Date.toDays ⟨2027, 7, 15⟩)
-- Art. 6(6): once the Commission withdraws its proposal, the national periods remain.
def lapsedProc : Procedure := { receipt := ⟨2026, 1, 15⟩, detailedOpinion := true, pendingProposal := true, lapsed := true }
#guard standstillMonths ciaRoyalDecree lapsedProc == 6
-- Art. 7(3): Art. 6(3) to (6) do not apply to voluntary agreements.
#guard standstillMonths packagingPact council == 3

-- Art. 6(7)(a): a ban on a dangerous toy for urgent safety reasons: no standstill.
def urgentSafety : Procedure := { receipt := ⟨2026, 1, 15⟩, urgency := some .healthOrSafety }
#guard standstillMonths ciaRoyalDecree urgentSafety == 0
#guard mayAdoptOn ciaRoyalDecree urgentSafety ⟨2026, 1, 15⟩
-- Art. 6(7)(a): public policy (protection of minors) is a ground only for rules on services.
def urgentMinors : Procedure := { receipt := ⟨2026, 1, 15⟩, urgency := some .publicPolicy }
#guard standstillMonths ageVerification urgentMinors == 0
#guard standstillMonths ciaRoyalDecree urgentMinors == 3
-- Art. 7(2): a ban on manufacture not impeding free movement: notified, no standstill.
def manufactureBan : Measure := { category := .productProhibition, manufactureBanOnly := true }
#guard manufactureBan.mustNotify
#guard standstillMonths manufactureBan receipt2026 == 0

/-! ## Consequences (CIA Security, Unilever) -/

-- CIA Security, operative part point 2: the unnotified Royal Decree cannot be relied on.
#guard !applicableAgainstIndividuals ciaRoyalDecree receipt2026 false ⟨1991, 5, 14⟩
-- Unilever: the Italian olive oil labelling law, notified 4 May 1998 (para. 10); the Commission
-- announced a Union act on 23 July 1998 (para. 11) and detailed opinions arrived on 4 August
-- 1998 (para. 14); the law was signed on 3 August 1998 (para. 12).
def oliveOilLaw : Measure := { category := .technicalSpecification, product := .agricultural }
def unileverProc : Procedure := { receipt := ⟨1998, 5, 4⟩, detailedOpinion := true, unionActAnnounced := true }
#guard standstillMonths oliveOilLaw unileverProc == 12
#guard standstillLastDay oliveOilLaw unileverProc == some (Date.toDays ⟨1999, 5, 4⟩)
#guard !applicableAgainstIndividuals oliveOilLaw unileverProc true ⟨1998, 8, 3⟩
-- Counterfactual: had the procedure still been open (the Union act of 22 December 1998,
-- para. 17, would in fact have ended it under Art. 6(6)(c)), adoption after the 12 months
-- would have been lawful.
#guard applicableAgainstIndividuals oliveOilLaw unileverProc true ⟨1999, 5, 5⟩
-- Art. 7(1): a transposing measure is applicable even if never notified.
#guard applicableAgainstIndividuals transposition receipt2026 false ⟨2026, 1, 16⟩

/-! ## Arts. 9 and 11 -/

-- Art. 9: an adopted technical regulation must refer to the Directive.
#guard !referenceCompliant ciaRoyalDecree false
#guard referenceCompliant ciaRoyalDecree true
#guard referenceCompliant ciaSecurityFirmLicence false
-- Art. 7(1) disapplies only Arts. 5 and 6: a transposing measure still needs the reference.
#guard !referenceCompliant transposition false
-- Art. 1(5): rules of regulated markets are subject only to Art. 5(3).
#guard referenceCompliant marketRule false
-- Art. 11: entry into force on 7 October 2015.
#guard entryIntoForce == ⟨2015, 10, 7⟩

end EuLaw.InternalMarket.TechnicalRegulationsTests
