import EuLawLean.Company.Accounting

/-!
# Tests for the Accounting Directive 2013/34/EU module

Realistic cases for the size categories (Art. 3, Delegated Directive 2023/2775), the
two-consecutive-years rule, groups, exemptions, sustainability reporting phase-in (CSRD as
amended by 2025/794 and 2026/470), third-country reporting and public CbCR.
-/

namespace EuLaw.Company.Accounting.Tests

open EuLaw.Time EuLaw.Company.Accounting

/-- Base transposition with the 2023 amounts. -/
def base24 : NationalOptions := NationalOptions.base .delegated2023
/-- Base transposition with the 2013 amounts. -/
def base13 : NationalOptions := NationalOptions.base .original2013
/-- A Member State using the maximum small thresholds (EUR 7.5 m and 15 m), as Germany did in
2024 (sections 267 and 293 HGB). -/
def maxSmall : NationalOptions := ⟨.delegated2023, 7500000, 15000000⟩

#guard decide base24.Valid
#guard decide base13.Valid
#guard decide maxSmall.Valid
-- 8 m balance sheet total is above the permitted ceiling of 7.5 m.
#guard !decide (NationalOptions.Valid ⟨.delegated2023, 8000000, 15000000⟩)
-- National thresholds may not be set below the base amounts.
#guard !decide (NationalOptions.Valid ⟨.delegated2023, 4000000, 10000000⟩)

/-! ### Art. 3(1) to (4) on one balance sheet date -/

/-- A shop: EUR 400 000 assets, 800 000 turnover, 8 employees. -/
def shop : Figures := ⟨400000, 800000, 8⟩
#guard rawSize base24 shop == .micro
-- Under the 2013 amounts (350 000 / 700 000) it exceeded two criteria: small.
#guard rawSize base13 shop == .small

/-- 6 m balance sheet, 12 m turnover, 40 employees. -/
def workshop : Figures := ⟨6000000, 12000000, 40⟩
#guard rawSize base24 workshop == .medium
#guard rawSize maxSmall workshop == .small

-- Exceeding only one criterion (employees) does not change the category.
#guard rawSize base24 ⟨1000000, 2000000, 300⟩ == .small
-- Two of three exceeded at the medium/large boundary: large.
#guard rawSize base24 ⟨30000000, 60000000, 100⟩ == .large
-- Exactly at the limit is not "exceeding".
#guard rawSize base24 ⟨25000000, 50000000, 250⟩ == .medium

-- 2023/2775 timing: FY 2024 always new amounts, FY 2023 only with the national option.
#guard regimeFor false ⟨2024, 1, 1⟩ == .delegated2023
#guard regimeFor false ⟨2023, 7, 1⟩ == .original2013
#guard regimeFor true ⟨2023, 7, 1⟩ == .delegated2023
#guard regimeFor true ⟨2022, 7, 1⟩ == .original2013

/-! ### Art. 3(10): two consecutive years -/

def medium : Figures := ⟨20000000, 40000000, 200⟩
def large : Figures := ⟨30000000, 60000000, 300⟩

-- One year above the limits does not make a medium undertaking large.
#guard sizeWithHistory base24 [medium, medium, large] == .medium
-- Two consecutive years do.
#guard sizeWithHistory base24 [medium, medium, large, large] == .large
-- Alternating years never change the status.
#guard sizeWithHistory base24 [medium, large, medium, large, medium, large] == .medium
-- Once large, one year back below the limits keeps it large; two years make it medium.
#guard sizeWithHistory base24 [large, large, medium] == .large
#guard sizeWithHistory base24 [large, large, medium, medium] == .medium

-- Art. 40: a listed company is large whatever its size.
#guard category true (rawSize base24 shop) == .large

/-! ### Groups and Art. 3(8) -/

/-- A group with 5.9 m consolidated assets, 11.5 m turnover, 45 employees. -/
def smallishGroup : Figures := ⟨5900000, 11500000, 45⟩
#guard groupSize base24 .net smallishGroup == .medium
-- On the gross basis the limits rise by 20 % (6 m and 12 m): small group.
#guard groupSize base24 .gross smallishGroup == .small
#guard adjust .gross (mediumLimits .delegated2023) == ⟨30000000, 60000000, 250⟩

/-! ### Art. 3(9): national currency rounding -/

-- Rounding 450 000 to the equivalent of 460 000 (+2.2 %) is allowed for micro thresholds.
#guard conversionOK .p1 450000 460000
-- +6 % is too much.
#guard !conversionOK .p1 450000 477000
-- No rounding for the small thresholds of paragraph 2.
#guard !conversionOK .p2 5000000 5100000

/-! ### Exemptions -/

#guard derogationAvailable .micro false false .microRegime
-- Art. 36(7): not for investment undertakings or financial holding undertakings.
#guard !derogationAvailable .micro false true .microRegime
-- Art. 36(6): micro-undertakings also get the small exemptions.
#guard derogationAvailable .micro false false .noManagementReport
#guard derogationAvailable .medium false false .abridgedProfitAndLoss
#guard !derogationAvailable .medium false false .abridgedBalanceSheet
#guard !derogationAvailable .small true false .noStatutoryAudit
#guard auditRequired .medium false
#guard !auditRequired .small false
#guard auditRequired .micro true

-- Art. 30: financial year ending 31 December 2025, publication by 31 December 2026.
#guard publicationDeadline ⟨2025, 12, 31⟩ == ⟨2026, 12, 31⟩
-- A financial year ending 30 June 2026: publication by 30 June 2027.
#guard publicationDeadline ⟨2026, 6, 30⟩ == ⟨2027, 6, 30⟩

/-! ### Art. 23 -/

#guard consolidationExempt false .small false
#guard !consolidationExempt false .small true
#guard !consolidationExempt false .medium false
#guard consolidationExempt true .medium false

-- 95 % held, minority approval: exempt; without approval: not.
#guard intermediateExempt ⟨true, 95, true, false, true⟩
#guard !intermediateExempt ⟨true, 95, false, false, true⟩
#guard intermediateExempt ⟨true, 100, false, false, true⟩
-- A listed intermediate parent is never exempt.
#guard !intermediateExempt ⟨true, 100, false, true, true⟩

/-! ### Sustainability reporting -/

def relief : MSChoices := ⟨true⟩
def noRelief : MSChoices := ⟨false⟩

/-- A listed company with 600 employees and EUR 300 m turnover (old wave 1). -/
def listed600 : Undertaking := ⟨true, true, 300000000, 600, false⟩
#guard individualDuty noRelief ⟨2020, 1, 1⟩ listed600 == .nonFinancialStatement
#guard individualDuty noRelief ⟨2024, 1, 1⟩ listed600 == .sustainabilityReport
#guard individualDuty noRelief ⟨2025, 1, 1⟩ listed600 == .sustainabilityReport
-- Member State relief for FY 2025 and 2026.
#guard individualDuty relief ⟨2025, 1, 1⟩ listed600 == .none
#guard individualDuty relief ⟨2024, 1, 1⟩ listed600 == .sustainabilityReport
-- Out of scope from FY 2027 (below both new thresholds).
#guard individualDuty noRelief ⟨2027, 1, 1⟩ listed600 == .none

/-- A non-listed company with 3 000 employees and EUR 2 bn turnover (old wave 2). -/
def bigPrivate : Undertaking := ⟨false, true, 2000000000, 3000, false⟩
-- Stop-the-clock: nothing for FY 2025 and 2026.
#guard individualDuty noRelief ⟨2025, 1, 1⟩ bigPrivate == .none
#guard individualDuty noRelief ⟨2026, 4, 1⟩ bigPrivate == .none
#guard individualDuty noRelief ⟨2027, 1, 1⟩ bigPrivate == .sustainabilityReport
-- If covered by its parent's consolidated report (Art. 19a(9)), exempt.
#guard individualDuty noRelief ⟨2027, 1, 1⟩ { bigPrivate with coveredByParent := true } == .none

-- Both criteria are needed: 2 000 employees but EUR 400 m turnover is out of scope.
#guard individualDuty noRelief ⟨2027, 1, 1⟩ ⟨false, true, 400000000, 2000, false⟩ == .none
-- A listed SME is never in scope.
#guard individualDuty noRelief ⟨2028, 1, 1⟩ ⟨true, false, 30000000, 200, false⟩ == .none

-- Group level (Art. 29a): consolidated figures of 1 500 employees and EUR 600 m.
#guard consolidatedDuty noRelief ⟨2027, 1, 1⟩ ⟨false, true, 600000000, 1500⟩ ==
  .sustainabilityReport

-- Value chain: a supplier with 800 employees may refuse requests beyond the voluntary standard.
#guard protectedUndertaking 800
#guard !requestBinding (protectedUndertaking 800) true
#guard requestBinding (protectedUndertaking 1200) true

/-! ### Art. 40a third-country undertakings -/

def usGroup : ThirdCountryGroup := ⟨500000000, 600000000, false⟩
#guard subsidiaryReports ⟨2028, 1, 1⟩ usGroup 250000000
#guard !subsidiaryReports ⟨2027, 1, 1⟩ usGroup 250000000
#guard !subsidiaryReports ⟨2028, 1, 1⟩ usGroup 150000000
-- Union turnover above 450 m in only one of the two years: no report.
#guard !subsidiaryReports ⟨2028, 1, 1⟩ ⟨400000000, 600000000, false⟩ 250000000
#guard branchReports ⟨2028, 1, 1⟩ usGroup false 210000000
#guard !branchReports ⟨2028, 1, 1⟩ usGroup true 210000000
#guard !art40aMandatory ⟨500000000, 600000000, true⟩

/-! ### Payments to governments -/

#guard paymentsReportRequired .large false true false
#guard !paymentsReportRequired .medium false true false
#guard paymentsReportRequired .medium true true false
#guard !paymentsReportRequired .large false true true
#guard !paymentMustBeReported 99999
#guard paymentMustBeReported 100000

/-! ### Public country-by-country reporting -/

#guard !cbcrApplies ⟨2024, 1, 1⟩
#guard cbcrApplies ⟨2024, 7, 1⟩
#guard cbcrApplies ⟨2025, 1, 1⟩

-- Two years above EUR 750 m: in scope; one year only: not.
#guard twoYearStatus cbcrThreshold [800000000, 760000000]
#guard !twoYearStatus cbcrThreshold [700000000, 800000000]
-- Once in scope, a single year below does not end it; two years do.
#guard twoYearStatus cbcrThreshold [760000000, 800000000, 700000000]
#guard !twoYearStatus cbcrThreshold [760000000, 800000000, 700000000, 740000000]
-- Exactly 750 m is neither above nor below: the status is kept.
#guard twoYearStatus cbcrThreshold [760000000, 800000000, 750000000, 750000000]

def euGroup : EUTopUndertaking := ⟨[900000000, 950000000], false, false⟩
#guard euTopReports ⟨2025, 1, 1⟩ euGroup
#guard !euTopReports ⟨2025, 1, 1⟩ { euGroup with singleMemberState := true }
#guard !euTopReports ⟨2025, 1, 1⟩ { euGroup with crdReport := true }

def nonEU : NonEUGroup := ⟨[900000000, 950000000], false⟩
#guard subsidiaryCbCR ⟨2025, 1, 1⟩ nonEU .medium
#guard !subsidiaryCbCR ⟨2025, 1, 1⟩ nonEU .small
-- Branch with turnover of EUR 12 m and 11 m, base threshold 10 m: reports.
#guard branchCbCR ⟨2025, 1, 1⟩ base24 nonEU false [12000000, 11000000]
-- With the national maximum of 15 m it does not.
#guard !branchCbCR ⟨2025, 1, 1⟩ maxSmall nonEU false [12000000, 11000000]
#guard !branchCbCR ⟨2025, 1, 1⟩ base24 nonEU true [12000000, 11000000]

#guard !omissionAllowed true
#guard omissionDisclosureDeadline ⟨2026, 12, 31⟩ == ⟨2031, 12, 31⟩

end EuLaw.Company.Accounting.Tests
