import EuLawLean.Social.MinimumWages

/-!
# Tests: Directive (EU) 2022/2041, adequate minimum wages

Concrete cases checked at build time. The Member States, wage figures and dates are invented
illustrations, not the law or statistics of any Member State. Amounts are cents per month.
-/

namespace EuLaw.Social.MinimumWagesTests

open EuLaw.Time
open EuLaw.Social.MinimumWages

-- Arts. 17(1) and 18: entry into force and transposition.
#guard inForce == ⟨2022, 11, 14⟩
#guard transposedInTime ⟨2024, 11, 15⟩
#guard !transposedInTime ⟨2024, 11, 16⟩
#guard decide (transpositionDeadline < evaluationDeadline)

-- Art. 10(2): reporting years and deadlines.
#guard isReportingYear 2025
#guard !isReportingYear 2026
#guard isReportingYear 2027
#guard !isReportingYear 2023
#guard reportDeadline 2025 == some ⟨2025, 10, 1⟩
#guard reportDeadline 2027 == some ⟨2027, 9, 30⟩
#guard reportDeadline 2028 == none
#guard reportOnTime 2025 ⟨2025, 10, 1⟩
#guard !reportOnTime 2027 ⟨2027, 10, 1⟩
#guard reportOnTime 2027 ⟨2027, 9, 30⟩
#guard firstReportYears == [2021, 2022, 2023]

-- Art. 10(2): content of the report by wage system.
def statutoryItems : List ReportItem := [.coverageRate, .smwLevelAndShare, .variationsAndDeductions]
#guard reportCompliant .statutory 2027 statutoryItems ⟨2027, 9, 15⟩
#guard !reportCompliant .statutory 2027 [.coverageRate] ⟨2027, 9, 15⟩
#guard reportCompliant .collectiveOnly 2025 [.coverageRate, .lowestCollectiveRates, .uncoveredWages] ⟨2025, 9, 1⟩

-- Art. 3(2): statutory minimum wage or not.
#guard WageSource.law.isStatutory
#guard !(WageSource.collectiveAgreement false false).isStatutory
#guard !(WageSource.collectiveAgreement true false).isStatutory
#guard (WageSource.collectiveAgreement true true).isStatutory

-- Art. 1(4)(a), 1(5): scope of Chapter II.
#guard chapterIIApplies .statutory false
#guard !chapterIIApplies .statutory true
#guard !chapterIIApplies .collectiveOnly false

-- Art. 3(5): coverage rates.
def nordic : Coverage := ⟨820, 1000⟩
def baltic : Coverage := ⟨230, 1000⟩
def borderline : Coverage := ⟨7999, 10000⟩
#guard nordic.rateBp == 8200
#guard !nordic.belowThreshold
#guard baltic.rateBp == 2300
#guard baltic.belowThreshold
#guard borderline.belowThreshold
#guard !(Coverage.mk 8000 10000).belowThreshold
#guard !(Coverage.mk 0 0).belowThreshold

-- Art. 4(2): action plans.
def plan2024 : ActionPlan := ⟨.byAgreement, false, true, true, true, true, ⟨2024, 11, 15⟩⟩
def planNoRequest : ActionPlan := ⟨.agreedBetweenSocialPartners, false, true, true, true, true, ⟨2024, 11, 15⟩⟩
def planRequested : ActionPlan := ⟨.agreedBetweenSocialPartners, true, true, true, true, true, ⟨2024, 11, 15⟩⟩
def planSecret : ActionPlan := ⟨.byAgreement, false, true, true, false, true, ⟨2024, 11, 15⟩⟩
#guard plan2024.reviewDeadline == ⟨2029, 11, 15⟩
#guard plan2024.compliant ⟨2029, 11, 15⟩
#guard !plan2024.compliant ⟨2029, 11, 16⟩
#guard !planNoRequest.compliant ⟨2026, 1, 1⟩
#guard planRequested.compliant ⟨2026, 1, 1⟩
#guard !planSecret.compliant ⟨2026, 1, 1⟩

def balticOk : Bargaining := ⟨baltic, some .lawAfterConsultation, some plan2024⟩
def balticNoFramework : Bargaining := ⟨baltic, none, some plan2024⟩
def balticUnconsulted : Bargaining := ⟨baltic, some .lawWithoutConsultation, some plan2024⟩
def balticNoPlan : Bargaining := ⟨baltic, some .agreement, none⟩
def nordicNothing : Bargaining := ⟨nordic, none, none⟩
#guard art4_2Compliant balticOk ⟨2026, 1, 1⟩
#guard !art4_2Compliant balticNoFramework ⟨2026, 1, 1⟩
#guard !art4_2Compliant balticUnconsulted ⟨2026, 1, 1⟩
#guard !art4_2Compliant balticNoPlan ⟨2026, 1, 1⟩
#guard art4_2Compliant nordicNothing ⟨2026, 1, 1⟩
#guard !art4_2Compliant balticOk ⟨2030, 1, 1⟩

-- Art. 5(1) and (2) as adopted and after C-19/23.
def fullCriteria : Criteria :=
  ⟨[.purchasingPower, .wageLevelAndDistribution, .wageGrowth, .productivity], true, true, true⟩
def ownCriteria : Criteria := ⟨[.purchasingPower], true, true, true⟩
def vagueCriteria : Criteria := ⟨[], true, false, true⟩
#guard fullCriteria.compliant .asAdopted
#guard fullCriteria.compliant .afterC19_23
#guard !ownCriteria.compliant .asAdopted
#guard ownCriteria.compliant .afterC19_23
#guard !vagueCriteria.compliant .afterC19_23

-- Art. 5(3): indexation that lowers the minimum wage.
#guard !indexationPermitted .asAdopted 120000 118000
#guard indexationPermitted .asAdopted 120000 123000
#guard indexationPermitted .afterC19_23 120000 118000

-- Art. 5(4): indicative reference values.
def wagesA : WageData := ⟨180000, 300000, 360000⟩
def wagesB : WageData := ⟨170000, 300000, 360000⟩
#guard median60.met wagesA
#guard average50.met wagesA
#guard !median60.met wagesB
#guard !average50.met wagesB
#guard (ReferenceValue.mk .grossMedian 5500).met wagesB

-- Art. 5(5): updates every two years, or four with indexation.
#guard maxUpdateMonths false == 24
#guard maxUpdateMonths true == 48
#guard updatesTimely false [⟨2023, 1, 1⟩, ⟨2025, 1, 1⟩] ⟨2027, 1, 1⟩
#guard !updatesTimely false [⟨2023, 1, 1⟩, ⟨2025, 1, 1⟩] ⟨2027, 1, 2⟩
#guard updatesTimely true [⟨2023, 1, 1⟩, ⟨2025, 1, 1⟩] ⟨2028, 12, 31⟩
#guard !updatesTimely false [⟨2020, 1, 1⟩, ⟨2022, 6, 1⟩] ⟨2023, 1, 1⟩
#guard updatesTimely true [⟨2020, 1, 1⟩, ⟨2022, 6, 1⟩] ⟨2023, 1, 1⟩
#guard !updatesTimely false [] ⟨2023, 1, 1⟩
-- 29 February: the deadline falls on 28 February two years later.
#guard updatesTimely false [⟨2024, 2, 29⟩] ⟨2026, 2, 28⟩
#guard !updatesTimely false [⟨2024, 2, 29⟩] ⟨2026, 3, 1⟩

-- Art. 5 as a whole, and Chapter II.
def regimeA : StatutoryRegime := ⟨ownCriteria, false, true, [⟨2024, 1, 1⟩, ⟨2025, 1, 1⟩], true⟩
def regimeNoBody : StatutoryRegime := { regimeA with consultativeBody := false }
def regimeNoValues : StatutoryRegime := { regimeA with usesReferenceValues := false }
def regimeIndexed : StatutoryRegime := ⟨ownCriteria, true, true, [⟨2022, 1, 1⟩], true⟩
#guard chapterIICompliant .statutory (some regimeA) ⟨2026, 6, 1⟩
#guard !regimeA.compliant .asAdopted ⟨2026, 6, 1⟩
#guard !chapterIICompliant .statutory (some regimeNoBody) ⟨2026, 6, 1⟩
#guard !chapterIICompliant .statutory (some regimeNoValues) ⟨2026, 6, 1⟩
#guard !chapterIICompliant .statutory none ⟨2026, 6, 1⟩
#guard chapterIICompliant .statutory (some regimeIndexed) ⟨2025, 12, 31⟩
#guard !chapterIICompliant .statutory (some regimeIndexed) ⟨2026, 1, 2⟩
#guard chapterIICompliant .collectiveOnly none ⟨2026, 6, 1⟩

-- Art. 6: variations and deductions.
def youthRate : Variation := ⟨true, true, true⟩
def genderRate : Variation := ⟨false, true, true⟩
def uniformDeduction : Variation := ⟨true, false, true⟩
#guard art6Compliant [youthRate]
#guard !art6Compliant [youthRate, genderRate]
#guard !art6Compliant [uniformDeduction]
#guard art6Compliant []

-- Art. 7: involvement of the social partners.
def allButData : Matter → Bool
  | .dataAndStudies => false
  | _ => true
#guard art7Compliant (fun _ => true)
#guard !art7Compliant allButData

-- Art. 13: penalties.
#guard (Penalties.mk true true false).compliant .statutory
#guard !(Penalties.mk true true true).compliant .statutory
#guard (Penalties.mk true true true).compliant .collectiveOnly
#guard !(Penalties.mk true false false).compliant .collectiveOnly

-- Arts. 8, 9, 11, 12, 14: horizontal measures.
def allMeasures : HorizontalMeasures := ⟨true, true, true, true, true, true, true⟩
def noInspections : HorizontalMeasures := { allMeasures with controlsAndInspections := false }
#guard allMeasures.compliant .statutory
#guard !noInspections.compliant .statutory
#guard noInspections.compliant .collectiveOnly
#guard !({ allMeasures with redress := false } : HorizontalMeasures).compliant .collectiveOnly

-- Art. 17(3).
#guard mayEntrustSocialPartners true
#guard !mayEntrustSocialPartners false

end EuLaw.Social.MinimumWagesTests
