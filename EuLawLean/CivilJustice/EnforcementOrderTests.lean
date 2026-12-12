import EuLawLean.CivilJustice.EnforcementOrder

/-!
# European Enforcement Order Regulation 805/2004: tests

Certification and enforcement situations, including simplified examples from C-300/14 Imtech
Marine, C-511/14 Pebros Servizi and C-66/17 Chudaś.
-/

namespace EuLaw.CivilJustice.EnforcementOrder.Tests

open EuLaw.CivilJustice.EnforcementOrder
open EuLaw.CivilJustice.BrusselsIa (Matter Person)
open EuLaw.CivilJustice.BrusselsIa.Country
open EuLaw.Time

-- Fixtures

def svcPostal : Service := { doc := .instituting, method := .postalAcknowledged, addressCertain := true, attested := false }
def svcMailbox : Service := { doc := .instituting, method := .mailbox, addressCertain := true, attested := true }
def svcMailboxUnknown : Service := { doc := .instituting, method := .mailbox, addressCertain := false, attested := true }
def svcMailboxUnattested : Service := { doc := .instituting, method := .mailbox, addressCertain := true, attested := false }
def svcPublicNotice : Service := { doc := .instituting, method := .other, addressCertain := false, attested := true }
def svcOralInstituting : Service := { doc := .instituting, method := .oralAtPreviousHearing, addressCertain := true, attested := true }
def svcOralSummons : Service := { doc := .summons, method := .oralAtPreviousHearing, addressCertain := true, attested := true }
def svcBusinessNatural : Service := { doc := .instituting, method := .businessPremises false, addressCertain := true, attested := true }
def svcPostNoProofAbroad : Service := { doc := .instituting, method := .postalWithoutProof false, addressCertain := true, attested := false }
def svcRepresentative : Service := { svcPostal with onRepresentative := true }

def infoFull : ClaimInfo := ⟨true, true, true, true, false, true⟩
def infoNoInterestRate : ClaimInfo := ⟨true, true, true, false, false, true⟩
def infoStatutoryInterest : ClaimInfo := ⟨true, true, true, false, true, true⟩
def stepsFull : StepsInfo := ⟨true, true⟩
def stepsNoConsequences : StepsInfo := ⟨true, false⟩
def noCure : Cure := ⟨none, false, false, false⟩
def cureByJudgment : Cure := ⟨some { svcPostal with doc := .judgment }, true, true, false⟩
def cureByConduct : Cure := ⟨none, false, false, true⟩

def procGood : Proceedings := ⟨svcPostal, [], infoFull, stepsFull, noCure, true⟩
def procNoReview : Proceedings := { procGood with reviewInExceptionalCases := false }
def procBadInfo : Proceedings := { procGood with claimInfo := infoNoInterestRate }
def procBadInfoCured : Proceedings := { procBadInfo with cure := cureByJudgment }
def procPublicNotice : Proceedings := { procGood with instituting := svcPublicNotice }
def procPublicNoticeConduct : Proceedings := { procPublicNotice with cure := cureByConduct }
def procBadSummons : Proceedings := { procGood with summonses := [svcMailboxUnknown] }

-- A German supplier against a French business debtor, default judgment in Germany
def defaultDE : Case :=
  { origin := DE, matter := .civilCommercial, title := .judgment .noObjection, dated := ⟨2026, 3, 2⟩,
    pecuniaryDue := true, enforceableInOrigin := true, conflictsProtectedJurisdiction := false,
    consumerContract := false, debtorIsConsumer := false, debtor := .legal FR FR FR,
    proceedings := procGood, byJudge := true }

-- A consumer domiciled in Austria, default judgment given in Germany
def consumerDefaultDE : Case := { defaultDE with consumerContract := true, debtorIsConsumer := true, debtor := .natural AT }
def consumerDefaultAT : Case := { consumerDefaultDE with origin := AT }
-- The same consumer admitted the claim in court in Germany
def consumerAdmissionDE : Case := { consumerDefaultDE with title := .judgment .admission }

def settlementIT : Case := { defaultDE with origin := IT, title := .courtSettlement, proceedings := procNoReview, byJudge := false }
def notarialES : Case := { defaultDE with origin := ES, title := .authenticInstrument, proceedings := procNoReview, byJudge := false }

-- Scope (Art. 2), application in time (Arts. 26, 33)
#guard bound DE && bound IE && bound LT
#guard !bound DK && !bound UK && !bound CH
#guard matterInScope .civilCommercial && matterInScope .maintenance
#guard !matterInScope .succession && !matterInScope .insolvency && !matterInScope .arbitration
#guard !matterInScope .socialSecurity && !matterInScope .revenueCustomsAdministrative
#guard !matterInScope .actaIureImperii && !matterInScope .statusOrMatrimonialProperty
#guard inTime ⟨2005, 1, 21⟩ && !inTime ⟨2005, 1, 20⟩
#guard entryIntoForce == ⟨2005, 1, 21⟩ && applicationDate == ⟨2005, 10, 21⟩

-- Maintenance: replaced by Reg 4/2009 from 18 June 2011 (Art. 68(2) of 4/2009)
#guard replacedByMaintenanceReg .maintenance DE ⟨2011, 6, 18⟩
#guard !replacedByMaintenanceReg .maintenance DE ⟨2011, 6, 17⟩
#guard !replacedByMaintenanceReg .civilCommercial DE ⟨2020, 1, 1⟩
def maintenanceOld : Case := { defaultDE with matter := .maintenance, dated := ⟨2010, 5, 3⟩ }
def maintenanceNew : Case := { maintenanceOld with dated := ⟨2012, 5, 3⟩ }
#guard maintenanceOld.certifiable
#guard !maintenanceNew.certifiable

-- Uncontested claims (Art. 3(1))
#guard Conduct.admission.ground == some .expressAgreement
#guard Conduct.noObjection.ground == some .neverObjected
#guard (Conduct.absentAfterObjection true).ground == some .defaultAfterObjection
#guard (Conduct.absentAfterObjection false).ground == none
#guard Conduct.contested.ground == none
#guard Title.authenticInstrument.ground == some .authenticInstrument
#guard Ground.neverObjected.minimumStandards && Ground.defaultAfterObjection.minimumStandards
#guard !Ground.expressAgreement.minimumStandards && !Ground.authenticInstrument.minimumStandards

-- Art. 4(2): before the payment date, an Italian court settlement fixing both the amount
-- and the due date qualifies. Assume the settlement is enforceable in Italy, while collection
-- of this payment is still unavailable there (Arts. 11, 24(1) and (3)).
def deferredSettlement : Case :=
  { settlementIT with pecuniaryDue := false, specifiedPaymentDueOn := some ⟨2026, 9, 30⟩ }
#guard deferredSettlement.certifiable
#guard !certificateEffective deferredSettlement.certifiable false
#guard !{ deferredSettlement with enforceableInOrigin := false }.certifiable
-- A date appearing only in the supplier's invoice is insufficient before the claim falls due.
#guard !{ deferredSettlement with specifiedPaymentDueOn := none }.certifiable
-- The same rule covers judgments and authentic instruments.
#guard { defaultDE with pecuniaryDue := false, specifiedPaymentDueOn := some ⟨2026, 9, 30⟩ }.certifiable
#guard { notarialES with pecuniaryDue := false, specifiedPaymentDueOn := some ⟨2026, 9, 30⟩ }.certifiable

-- Service (Arts. 13 to 15)
#guard svcPostal.withProof && svcPostal.compliant
#guard svcRepresentative.compliant
#guard !svcMailbox.withProof && svcMailbox.withoutProof
#guard !svcMailboxUnknown.compliant
#guard !svcMailboxUnattested.compliant
#guard !svcPublicNotice.compliant
#guard !svcOralInstituting.compliant && svcOralSummons.compliant
#guard !svcBusinessNatural.compliant
#guard !svcPostNoProofAbroad.compliant

-- Information (Arts. 16, 17)
#guard infoFull.due && !infoNoInterestRate.due && infoStatutoryInterest.due
#guard stepsFull.due && !stepsNoConsequences.due

-- Minimum standards and cure (Arts. 18, 19)
#guard procGood.minimumStandards
#guard !procNoReview.minimumStandards
#guard !procBadInfo.minimumStandards
#guard procBadInfoCured.minimumStandards
#guard !procPublicNotice.minimumStandards
#guard procPublicNoticeConduct.minimumStandards
#guard !procBadSummons.minimumStandards

-- Certification (Art. 6)
#guard defaultDE.certifiable
#guard !{ defaultDE with enforceableInOrigin := false }.certifiable
#guard !{ defaultDE with conflictsProtectedJurisdiction := true }.certifiable
#guard !{ defaultDE with proceedings := procBadInfo }.certifiable
#guard !{ defaultDE with origin := DK }.certifiable
#guard !{ defaultDE with matter := .succession }.certifiable
#guard !{ defaultDE with title := .judgment .contested }.certifiable
#guard !{ defaultDE with pecuniaryDue := false }.certifiable
#guard !{ defaultDE with dated := ⟨2004, 12, 1⟩ }.certifiable
#guard { defaultDE with title := .judgment (.absentAfterObjection true) }.certifiable
#guard !{ defaultDE with title := .judgment (.absentAfterObjection false) }.certifiable

-- Consumer debtor (Art. 6(1)(d)): domicile needed for grounds (b) and (c) only
#guard consumerDefaultDE.consumerCase
#guard !consumerDefaultDE.certifiable
#guard consumerDefaultAT.certifiable
#guard !consumerAdmissionDE.consumerCase && consumerAdmissionDE.certifiable

-- C-300/14 Imtech Marine: no full review in exceptional cases, or certification not by a judge
#guard !{ defaultDE with origin := BE, proceedings := procNoReview }.certifiable
#guard !{ defaultDE with byJudge := false }.certifiable

-- C-511/14 Pebros Servizi: default judgment, Art. 3(1)(b) assessed autonomously
#guard { defaultDE with origin := IT, debtor := .legal ES ES ES }.certifiable

-- Court settlements and authentic instruments (Arts. 24, 25): no Chapter III, no Art. 6(1)
#guard settlementIT.certifiable && notarialES.certifiable
#guard !{ notarialES with enforceableInOrigin := false }.certifiable

-- Costs and partial certificate (Arts. 7, 8)
#guard defaultDE.costsCertified true false
#guard !defaultDE.costsCertified true true
#guard !defaultDE.costsCertified true false (costsEnforceable := false)
-- C-66/17 Chudaś: the Polish default judgment of 18 May 2016 declared ownership of a vehicle.
-- Its PLN 3,900 costs award was enforceable. The declaratory claim could not support a costs
-- certificate. An otherwise equivalent judgment ordering payment of a sum already due can.
def vehicleDeclaration : Case :=
  { defaultDE with
    origin := PL, dated := ⟨2016, 5, 18⟩, debtor := .legal DE DE DE, pecuniaryDue := false }
#guard !vehicleDeclaration.costsCertified true false (costsEnforceable := true)
#guard { vehicleDeclaration with pecuniaryDue := true }.costsCertified true false (costsEnforceable := true)
#guard (partialCertificate [defaultDE, consumerDefaultDE, settlementIT]).length == 2

-- Rectification, withdrawal, effect (Arts. 10, 11)
#guard art10 consumerDefaultDE false true == .withdraw
#guard art10 consumerDefaultDE false false == .keep
#guard art10 defaultDE true true == .rectify
#guard art10 defaultDE false true == .keep
#guard !appealAgainstIssue
#guard certificateEffective true true && !certificateEffective true false

-- Enforcement routes (Arts. 5, 27)
#guard routes defaultDE FR == [.eeo, .brusselsIa]
#guard routes defaultDE DK == [.brusselsIa]
#guard routes consumerDefaultDE FR == [.brusselsIa]
#guard routes maintenanceOld FR == [.eeo]

-- Art. 20
#guard EnforcementFile.complete ⟨true, true, false, false⟩
#guard !EnforcementFile.complete ⟨true, true, true, false⟩
#guard !securityRequirable true && securityRequirable false

-- Refusal (Art. 21)
def earlierFR : EarlierJudgment := ⟨true, true, true, false, false⟩
#guard refusal defaultDE true earlierFR
#guard !refusal defaultDE false earlierFR
#guard !refusal defaultDE true { earlierFR with couldHaveBeenRaised := true }
#guard !refusal defaultDE true { earlierFR with sameCauseAndParties := false }
#guard refusal defaultDE true { earlierFR with givenInEnforcementState := false, recognisable := true }
#guard !refusal defaultDE true { earlierFR with givenInEnforcementState := false }
#guard !refusal settlementIT true earlierFR

-- Stay or limitation (Art. 23)
#guard relief true false true false == [.protectiveOnly, .security]
#guard relief false true true true == [.protectiveOnly, .security, .stay]
#guard relief false false true true == []
#guard relief true false false true == []

-- Delegated acts (Art. 31a)
#guard delegationEnd == ⟨2027, 10, 26⟩
#guard delegationReportDue == ⟨2027, 1, 26⟩
#guard extensionOppositionDue == ⟨2027, 7, 26⟩
#guard objectionMonths false == 2 && objectionMonths true == 4

-- Counterexample: an uncontested claim is not always certifiable (Art. 6(1)(d))
example : consumerDefaultDE.ground.isSome = true ∧ consumerDefaultDE.certifiable = false := by decide

-- Non-vacuity witness: a certifiable default judgment against a consumer exists
example : ∃ c : Case, c.consumerCase = true ∧ c.certifiable = true := ⟨consumerDefaultAT, by decide, by decide⟩

end EuLaw.CivilJustice.EnforcementOrder.Tests
