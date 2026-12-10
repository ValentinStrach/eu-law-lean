import EuLawLean.Company.Audit

/-!
# Tests for `EuLaw.Company.Audit`

Realistic scenarios under Directive 2006/43/EC and Regulation (EU) No 537/2014.
-/

namespace EuLaw.Company.AuditTests

open EuLaw.Time EuLaw.Company.Audit

/-! ## Art. 2(13) Directive: PIEs -/

#guard isPIE .listed false
#guard isPIE .insurer false
#guard !isPIE .other false
#guard isPIE .other true

/-! ## Art. 3(4): audit firm approval -/

-- 60 % of votes, 3 of 5 board members qualified, Member State requires a bare majority.
#guard firmApprovable ⟨600, 5, 3⟩ 50
-- A Member State requiring 75 %: 3 of 5 (60 %) is not enough, 4 of 5 (80 %) is.
#guard !firmApprovable ⟨600, 5, 3⟩ 75
#guard firmApprovable ⟨600, 5, 4⟩ 75
-- A national 90 % requirement is capped at 75 %.
#guard boardRequirement 90 = 75
#guard firmApprovable ⟨600, 4, 3⟩ 90
-- Two-member board: one qualified member suffices.
#guard firmApprovable ⟨510, 2, 1⟩ 75
-- Exactly 50 % of votes is not a majority.
#guard !firmApprovable ⟨500, 3, 3⟩ 50

/-! ## Arts. 10 to 12 and 14a: qualification -/

#guard trainingOk ⟨36, 24, 0⟩
#guard !trainingOk ⟨36, 23, 0⟩
#guard !trainingOk ⟨35, 35, 0⟩
#guard sustainabilityTrainingOk ⟨36, 30, 8⟩
#guard !sustainabilityTrainingOk ⟨36, 30, 7⟩
-- 15 years without training; 7 years with training.
#guard longExperienceOk 15 false true
#guard !longExperienceOk 14 false true
#guard longExperienceOk 7 true true
#guard !longExperienceOk 20 true false
-- Instruction of 11 months gives no credit; of 30 months, two years; of 72 months, four.
#guard instructionCredit 11 = 0
#guard instructionCredit 30 = 2
#guard instructionCredit 72 = 4
#guard longExperienceOk (effectiveActivity 11 48) false true
-- Art. 14a: approved in 2023: exempt; in process in 2024, finished 15 December 2025: exempt;
-- finished 2 January 2026: not exempt.
#guard !sustainabilityRequirementsApply true false ⟨2023, 3, 1⟩
#guard !sustainabilityRequirementsApply false true ⟨2025, 12, 15⟩
#guard sustainabilityRequirementsApply false true ⟨2026, 1, 2⟩
#guard sustainabilityRequirementsApply false false ⟨2025, 1, 1⟩

/-! ## Independence time limits -/

#guard mergerTerminationDeadline ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩
#guard !mayJoinAuditedEntity .keyPartner true 1
#guard mayJoinAuditedEntity .keyPartner false 1
#guard mayJoinAuditedEntity .otherApproved true 1
#guard fileClosureDeadline ⟨2026, 3, 15⟩ = ⟨2026, 5, 14⟩

/-! ## Art. 4: fees -/

#guard !feeAllowed .outcomeBased
#guard feeAllowed .setByAuthority

/-- Three previous years with audit fees 1 000 000, 1 100 000, 1 200 000 and some non-audit
    services every year (most recent first). -/
def prevYears : List YearFees :=
  [⟨1200000, 300000, 0⟩, ⟨1100000, 250000, 0⟩, ⟨1000000, 200000, 50000⟩]

-- Cap: 70 % of the average of 3 300 000 / 3 = 1 100 000, so 770 000.
#guard capAmount prevYears = 770000
#guard capApplies ⟨1250000, 770000, 0⟩ prevYears
#guard nasCapCompliant ⟨1250000, 770000, 0⟩ prevYears false
#guard !nasCapCompliant ⟨1250000, 770001, 0⟩ prevYears false
-- Sustainability assurance of EUR 2 000 000 is excluded from the cap.
#guard nasCapCompliant ⟨1250000, 700000, 2000000⟩ prevYears false
-- Competent authority exemption.
#guard nasCapCompliant ⟨1250000, 900000, 0⟩ prevYears true
#guard exemptionPeriodValid 2 && !exemptionPeriodValid 3
-- A gap year without non-audit services restarts the count.
#guard !capApplies ⟨1250000, 900000, 0⟩ [⟨1200000, 300000, 0⟩, ⟨1100000, 0, 0⟩, ⟨1000000, 1, 0⟩]
-- Only two previous years: no cap yet.
#guard nasCapCompliant ⟨1250000, 5000000, 0⟩ (prevYears.take 2) false

-- Fee dependence: 16 % of 10 000 000 is dependent, exactly 15 % is not.
#guard dependentYear 1600000 10000000
#guard !dependentYear 1500000 10000000
#guard dependenceStage [true, true] = .none
#guard dependenceStage [true, true, true] = .disclose
#guard dependenceStage [true, true, true, true, true] = .committeeDecision
#guard dependenceStage [true, true, true, true, true, true] = .mustStop
#guard dependenceStage [false, true, true, true] = .none

/-! ## Art. 5: non-audit services -/

def noConds : DerogationConditions := ⟨false, false, false⟩
def allConds : DerogationConditions := ⟨true, true, true⟩

-- Tax advice during the audit period: banned, unless the Member State uses Art. 5(3) and the
-- conditions hold (and the audit committee approves).
#guard !mayProvide .taxAdvice .auditPeriod false allConds false true
#guard mayProvide .taxAdvice .auditPeriod true allConds false true
#guard !mayProvide .taxAdvice .auditPeriod true noConds false true
-- Customs duties ((a)(iii)) are not derogable.
#guard !mayProvide .customs .auditPeriod true allConds false true
-- Designing internal controls the year before the audited period: banned; payroll then: allowed.
#guard !mayProvide .internalControlDesign .precedingYear false noConds false false
#guard mayProvide .payroll .precedingYear false noConds false false
-- Other services need audit committee approval; Member State additions under Art. 5(2) ban.
#guard !mayProvide .other .auditPeriod false noConds false false
#guard mayProvide .other .auditPeriod false noConds false true
#guard !mayProvide .other .auditPeriod false noConds true true
-- Art. 5(5): bookkeeping for a third-country subsidiary cannot be mitigated; valuation can.
#guard !mayContinueAfterThirdCountry .bookkeeping true true
#guard mayContinueAfterThirdCountry .valuation true true
-- Directive Art. 25c: payroll and tax are not prohibited to a sustainability assurer.
#guard !Service.payroll.prohibitedForSustainabilityAssurer
#guard Service.legal.prohibitedForSustainabilityAssurer

/-! ## Art. 16: selection -/

#guard prospectusSme 200 50000000 40000000
#guard !prospectusSme 300 50000000 40000000
#guard reducedMarketCap 90000000 100000000 105000000
#guard !reducedMarketCap 100000000 100000000 100000000
#guard appointmentOk ⟨false, false, false, 2, true, false⟩
#guard !appointmentOk ⟨false, false, false, 1, true, false⟩
#guard !appointmentOk ⟨false, false, false, 2, true, true⟩
#guard appointmentOk ⟨false, true, false, 2, false, false⟩
#guard appointmentOk ⟨true, false, false, 1, false, false⟩
#guard protectedSmallFirm 14 100 && !protectedSmallFirm 15 100

/-! ## Art. 17: duration -/

def plain : DurationRules := ⟨10, false, .none, 0⟩
def dutch : DurationRules := ⟨8, false, .none, 0⟩
def tendered : DurationRules := ⟨10, true, .tender, 2⟩
def joint : DurationRules := ⟨10, true, .jointAudit, 2⟩

#guard mayAuditYear plain 10 && !mayAuditYear plain 11
#guard !mayAuditYear dutch 9
#guard tendered.maxTenure = 22
#guard joint.maxTenure = 26
-- The extension route is useless where the Member State has not opted in.
#guard (DurationRules.mk 10 false .tender 2).maxTenure = 12
#guard !mayReturn 3 && mayReturn 4
#guard partnerMayParticipate 7 6 0 false
#guard !partnerMayParticipate 5 5 0 false
#guard !partnerMayParticipate 7 0 2 true && partnerMayParticipate 7 0 3 true
#guard transitionalCutoff 25 = some ⟨2020, 6, 17⟩
#guard transitionalCutoff 11 = some ⟨2023, 6, 17⟩
#guard transitionalCutoff 10 = none
#guard regulationInForce = ⟨2014, 6, 16⟩

/-! ## Reporting and oversight -/

#guard transparencyDeadline ⟨2026, 12, 31⟩ = ⟨2027, 4, 30⟩
#guard transparencyDeadline ⟨2026, 6, 30⟩ = ⟨2026, 10, 30⟩
#guard retentionUntil ⟨2026, 2, 28⟩ = ⟨2031, 2, 28⟩
#guard inspectionDue true 3 && !inspectionDue false 5
#guard recommendationPeriodValid 12 && !recommendationPeriodValid 13
#guard banDurationValid 3 && !banDurationValid 4
#guard ceaobChairElected 18 27 && !ceaobChairElected 17 27
#guard !ceaobChairEligible true 3 && ceaobChairEligible true 4

/-! ## Arts. 37 to 39 -/

#guard mayRequestThirdPartyReport 501 0
#guard mayClaimDismissal 0 500
#guard !DismissalGround.divergenceOfOpinion.permits
#guard committeeOk ⟨3, 2, 1, true, false⟩ false
#guard !committeeOk ⟨3, 2, 0, true, false⟩ false
#guard !committeeOk ⟨3, 2, 1, false, false⟩ false
-- Art. 39(5): all members on the supervisory board, Member State exemption.
#guard committeeOk ⟨3, 0, 1, false, true⟩ true
#guard creditInstitutionExempt false true 99999999 false
#guard !creditInstitutionExempt false true 100000000 false

/-! ## Dates -/

#guard limitedAssuranceStandardsDeadline = ⟨2027, 7, 1⟩
#guard thirdCountryTransitional ⟨2026, 1, 1⟩
#guard !thirdCountryTransitional ⟨2031, 1, 1⟩
#guard objectionPeriod true true = 6 && objectionPeriod false false = 2

end EuLaw.Company.AuditTests
