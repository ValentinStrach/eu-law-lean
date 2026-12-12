import EuLawLean.Climate.ActivityReports

/-! # Regulation (EU) 2019/1842, reporting and conditional allocation cases -/

namespace EuLaw.Climate.ActivityReports.Tests

open EuLaw.Time

-- Art. 1, Art. 3(1)-(3), Art. 7.
#guard entryIntoForce == ⟨2019, 11, 24⟩
#guard dataYears 2021 true == [2019, 2020]
#guard dataYears 2026 true == [2024, 2025]
#guard dataYears 2027 true == [2026]
#guard dataYears 2030 false == []
#guard dataYears 2031 true == []
#guard newEntrantYear ⟨2027, 12, 31⟩ == 2028
#guard nominalLimit 2026 none == ⟨2026, 3, 31⟩
#guard nominalLimit 2026 (some ⟨2026, 4, 1⟩) == ⟨2026, 3, 31⟩
#guard nominalLimit 2026 (some ⟨2026, 3, 1⟩) == ⟨2026, 3, 1⟩

private def data : ActivityData := ⟨true, true, true, false, false, true, true⟩
#guard data.complete
#guard !({data with belongsToGroup := true} : ActivityData).complete
#guard !({data with requestedExtrasProvided := false} : ActivityData).complete
#guard suspension .noVerifiedReport false false == .required
#guard suspension .adverseC false false == .required
#guard suspension .satisfactory false false == .permitted
#guard suspension .adverseD true false == .ended
#guard suspension .adverseB false true == .ended
#guard recoverExcess 10000 8100 == 1900
#guard recoverExcess 8100 10000 == 0

-- Art. 3(4) and Art. 6b. Keep duplicate information from distinct assessed reports.
#guard estimate true true false false == .required
#guard estimate false true false false == .unavailable
#guard estimate true false true false == .permitted
#guard estimate true false false true == .permitted
#guard estimate true false false false == .noGround
#guard (forward [1, 2, 3] (· != 2) (fun _ => data)).length == 2

-- Art. 3a. Equivalent measures need both confirmations. No retroactivity.
#guard energyEvidence true false false false
#guard !energyEvidence false true true false
#guard energyEvidence false true true true
#guard !energyRecovery 2028 2027 true true true true
#guard !energyRecovery 2028 2028 true true true false
#guard energyRecovery 2028 2028 true true true true
#guard energyRecovery 2028 2030 true true true true

-- Art. 3b and Art. 3c. Five-year cycle, format and verified achievements.
#guard climatePeriodEnd 2026 true == some 2025
#guard climatePeriodEnd 2026 false == none
#guard climatePeriodEnd 2030 true == none
#guard climatePeriodEnd 2031 true == some 2030

private def report : ClimateReport where
  installationAndOperator := true
  verifierAndAccreditation := true
  planVersionsChangesAndPeriod := true
  periodEndYear := 2025
  allMilestonesReported := true
  applicableTargetsReported := true
  nationalFormatRequired := false
  nationalFormat := false
  commissionFormat := true
  filed := ⟨2026, 3, 31⟩
  verificationAttached := true
  satisfactory := true
  milestonesAndTargetsConfirmed := true

private def limit := nominalLimit 2026 none
#guard planRecovery 2026 true true report limit
#guard planRecovery 2030 true true report limit
#guard !planRecovery 2030 true true report ⟨2026, 3, 30⟩
#guard !planRecovery 2030 true true {report with milestonesAndTargetsConfirmed := false} limit
#guard !planRecovery 2026 true true {report with nationalFormatRequired := true} limit
#guard !planRecovery 2026 false true report limit

#guard !planRecovery 2030 true true {report with periodEndYear := 2030} limit
#guard !planRecovery 2030 true true
  {report with periodEndYear := 2030, filed := ⟨2031, 3, 31⟩} (nominalLimit 2031 none)
#guard restoredFactor true true (energyRecovery 2028 2028 true true true true) false == 800
#guard restoredFactor true true true (planRecovery 2028 true true report limit) == 1000
#guard restoredFactor false true false true == 1000

-- Art. 3d. Evidence, arrears, prospective additions and distinct enforcement routes.
#guard investmentFiling 2026 limit limit true true true false
#guard !investmentFiling 2026 limit limit true true false true
#guard investmentFiling 2027 ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ true true false true
#guard supplementYears 2028 2027 true false == []
#guard supplementYears 2028 2028 true false == [2026, 2027, 2028]
#guard supplementYears 2028 2029 true false == [2029]
#guard supplementYears 2028 2030 true true == []
#guard supplement [2026, 2027, 2028] (fun y => if y = 2026 then 1200 else 1000) == 960
-- For a benchmark amount of 1000, ordinary allocation 300 plus additional 300.
#guard 300 + supplement [2026] (fun _ => 1000) == 600
#guard districtReturn true false false false == .returnNow
#guard districtReturn false true false true == .stopAndNotify
#guard districtReturn false true true true == .none

end EuLaw.Climate.ActivityReports.Tests
