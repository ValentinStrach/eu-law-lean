import EuLawLean.Social.EqualityBodies

/-!
# Tests: Directive (EU) 2024/1500, standards for equality bodies

Concrete cases checked at build time. The bodies, persons and national choices are invented
illustrations, not the law of any Member State.
-/

namespace EuLaw.Social.EqualityBodiesTests

open EuLaw.Time
open EuLaw.Social.EqualityBodies

-- Art. 1: which standards instrument governs each underlying Directive.
#guard standardsAct .dir2006_54 == .dir2024_1500
#guard standardsAct .dir2010_41 == .dir2024_1500
#guard standardsAct .dir2000_43 == .dir2024_1499
#guard standardsAct .dir79_7 == .dir2024_1499
#guard governingSource true == .payTransparency
#guard governingSource false == .thisDirective

/-! ## Arts. 2 to 4: a two-body system -/

def indep : Independence := ⟨true, true, true, true, true, false, false⟩
def ombudsIndep : Independence := ⟨true, true, true, true, true, true, true⟩
def ombudsWeak : Independence := ⟨true, true, true, true, true, true, false⟩
def fullRes : Resources := ⟨true, true, true⟩
def noBudget : Resources := ⟨true, true, false⟩

-- One body for prevention and assistance, a multi-mandate ombudsperson for the rest
-- (recital 48 division).
def promoter : Body :=
  ⟨"Promotion body", [.prevention, .assistance, .adr, .cooperation, .consultation, .data,
    .reporting], indep, fullRes⟩
def decider : Body :=
  ⟨"Ombudsperson", [.inquiry, .assessment, .litigation, .reporting], ombudsIndep, fullRes⟩

def twoBodies : System := ⟨[promoter, decider], false, false⟩
#guard twoBodies.designated
#guard twoBodies.structureCompliant

-- Art. 3(4): the multi-mandate body must guarantee the equality mandate.
def weakOmbuds : System := ⟨[promoter, { decider with independence := ombudsWeak }], false, false⟩
#guard !weakOmbuds.structureCompliant
-- Art. 4: every body needs financial resources.
def underfunded : System := ⟨[{ promoter with resources := noBudget }, decider], false, false⟩
#guard !underfunded.structureCompliant

-- Art. 8(3): inquiries entrusted to a labour inspectorate that reports results on request.
def promoterOnly : Body := { promoter with competences := requiredCompetences.erase .inquiry }
def inspectorate : System := ⟨[promoterOnly], true, true⟩
def silentInspectorate : System := ⟨[promoterOnly], true, false⟩
#guard inspectorate.structureCompliant
#guard !silentInspectorate.structureCompliant
-- Art. 2(1): no designated body.
#guard !(System.mk [] true true).structureCompliant

/-! ## Art. 5: intersectional discrimination -/

#guard intersectional [.sex, .racialOrEthnicOrigin]
#guard intersectional [.age, .sex, .disability]
#guard !intersectional [.age, .disability]
#guard !intersectional [.sex]
#guard !intersectional [.sex, .nationality]

/-! ## Art. 6: assistance to victims -/

def payClaimant : Person := ⟨true, .art4Dir2006_54, "Third country", false, 52⟩
def selfEmployed : Person := ⟨true, .art4Dir2010_41, "Member State", true, 38⟩
def bystander : Person := ⟨false, .art4Dir2006_54, "Member State", true, 30⟩
#guard payClaimant.victim
#guard selfEmployed.victim
#guard !bystander.victim

def allInfo : List InfoItem := [.services, .legalFramework, .remedies, .confidentiality,
  .otherSupport]
#guard initialInformationComplete allInfo
#guard !initialInformationComplete [.legalFramework, .remedies]

-- A complaint of 2 March 2027 answered on 30 April 2027, with a national 60-day yardstick.
def handled : ComplaintHandling := ⟨true, allInfo, ⟨2027, 3, 2⟩, some ⟨2027, 4, 30⟩⟩
#guard handled.compliant 60
#guard !handled.compliant 45
#guard !({ handled with outcomeNotified := none } : ComplaintHandling).compliant 365

/-! ## Art. 7: alternative dispute resolution -/

-- A one-year limitation period from 1 February 2027, with 90 days of mediation.
#guard limitationEnd ⟨2027, 2, 1⟩ 365 90 false == ⟨2028, 2, 1⟩
#guard limitationEnd ⟨2027, 2, 1⟩ 365 90 true == ⟨2028, 5, 1⟩
#guard courtAccessGuaranteed .noResolution true
#guard courtAccessGuaranteed .notAttempted true
#guard !courtAccessGuaranteed .noResolution false

/-! ## Arts. 8, 9 and 11 -/

#guard !mayProceed true true
#guard mayProceed true false
#guard mayProceed false true
#guard mechanism .opinion == .followUp
#guard mechanism .decision == .enforcement
#guard judicialReviewRequired .decision
#guard !judicialReviewRequired .opinion

def opinionFound : Assessment := ⟨.opinion, true, true, true, true, true, true, true⟩
def noMeasures : Assessment := { opinionFound with includesMeasures := false }
def unpublished : Assessment := { opinionFound with summaryPublished := false }
def minor : Assessment := ⟨.decision, true, true, false, false, false, false, false⟩
#guard opinionFound.compliant
#guard !noMeasures.compliant
#guard !unpublished.compliant
#guard minor.compliant

/-! ## Art. 10: litigation -/

def observationsOnly : Litigation := ⟨true, false, false, false, false⟩
def supportOnly : Litigation := ⟨true, false, true, false, false⟩
def actioPopularis : Litigation := ⟨true, false, false, true, true⟩
#guard !observationsOnly.compliant false
#guard supportOnly.compliant false
#guard !supportOnly.compliant true
#guard actioPopularis.compliant true
#guard Proceedings.civil.covered && Proceedings.administrative.covered
#guard !Proceedings.criminal.covered

/-! ## Arts. 12 and 13 -/

def freeAccess : Access := ⟨true, true, 0, true, true⟩
def feeAccess : Access := { freeAccess with feeCents := 2500 }
def capitalOnly : Access := { freeAccess with wholeTerritory := false }
#guard freeAccess.compliant
#guard !feeAccess.compliant
#guard !capitalOnly.compliant

/-! ## Arts. 16 and 21 -/

#guard dataFormPermitted .anonymised true
#guard !dataFormPermitted .pseudonymised true
#guard dataFormPermitted .pseudonymised false
#guard !dataFormPermitted .identifiable false
#guard processingPermitted true true true
#guard !processingPermitted true true false
#guard processingPermitted true false false

/-! ## Art. 17: reports -/

#guard nextStateReportDue ⟨2027, 3, 8⟩ == ⟨2031, 3, 8⟩
#guard stateReportsOnTime [⟨2027, 3, 8⟩, ⟨2031, 3, 8⟩, ⟨2034, 12, 1⟩]
#guard !stateReportsOnTime [⟨2027, 3, 8⟩, ⟨2031, 3, 9⟩]
#guard annualReportsComplete [2026, 2027, 2028] 2026 2028
#guard !annualReportsComplete [2026, 2028] 2026 2028

def reports : Reporting := ⟨true, [2026, 2027, 2028, 2029, 2030], [⟨2027, 3, 8⟩, ⟨2030, 6, 1⟩]⟩
#guard reports.compliant 2026 2030
#guard !({ reports with workProgramme := false } : Reporting).compliant 2026 2030

/-! ## Arts. 18 and 22 to 26: dates -/

#guard inForce == ⟨2024, 6, 18⟩
#guard transposition == ⟨2026, 6, 19⟩
#guard indicatorsDeadline == ⟨2026, 6, 19⟩
#guard indicatorsProcedure == .examination
#guard memberStateInfoDue 0 == ⟨2031, 6, 19⟩
#guard memberStateInfoDue 1 == ⟨2036, 6, 19⟩
#guard memberStateInfoDue 2 == ⟨2041, 6, 19⟩
#guard addressees == [.memberStates]

-- Art. 23: before and after 19 June 2026.
#guard !deleted .art20Dir2006_54 ⟨2026, 6, 18⟩
#guard deleted .art11Dir2010_41 ⟨2026, 6, 19⟩
#guard construe .art20Dir2006_54 ⟨2026, 1, 1⟩ == .formerBody .art20Dir2006_54
#guard construe .art11Dir2010_41 ⟨2027, 1, 1⟩ == .equalityBodies
#guard GenderEquality.equalityBodyRegime ⟨2026, 6, 19⟩ == .dir2024_1500
#guard SelfEmployedEquality.equalityBodyRegime ⟨2026, 6, 18⟩ == .formerArt11

/-! ## Art. 20 and the whole framework -/

#guard NationalLevel.permitted ⟨true, false⟩
#guard !NationalLevel.permitted ⟨true, true⟩

def withDecisions : Framework :=
  { exampleFramework with forms := [.opinion, .decision], litigation := actioPopularis }
#guard exampleFramework.compliant
#guard withDecisions.compliant
#guard !({ exampleFramework with forms := [] } : Framework).compliant

end EuLaw.Social.EqualityBodiesTests
