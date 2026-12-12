import EuLawLean.Climate.CarbonGovernance

/-! # Regulation 2024/3012. Oversight, renewal and objection dates -/

namespace EuLaw.Climate.CarbonRemovals.GovernanceTests

open EuLaw.Time

-- Art. 4(9), Art. 9(3). A new baseline is prospective, re-audits can be earlier.
#guard baselineReviewBy ⟨2028, 2, 29⟩ == ⟨2033, 2, 28⟩
#guard !updatedBaselineApplies ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩
#guard updatedBaselineApplies ⟨2027, 6, 1⟩ ⟨2027, 6, 2⟩
#guard recertificationBy ⟨2027, 6, 1⟩ none == ⟨2032, 6, 1⟩
#guard recertificationBy ⟨2027, 6, 1⟩ (some ⟨2030, 5, 1⟩) == ⟨2030, 5, 1⟩
#guard recertificationBy ⟨2027, 6, 1⟩ (some ⟨2033, 5, 1⟩) == ⟨2032, 6, 1⟩
#guard auditPublication true == .summary
#guard annualPublication true == .aggregated
#guard auditPublication false == .full

-- Art. 10(4) and Art. 11(2), (4). A finding does not depend on a request.
#guard supervisionDuties false true == ⟨false, true, true⟩
#guard supervisionDuties true false == ⟨true, false, false⟩
private def listed : Disclosures := ⟨true, true, true, true, true, true, ⟨2027, 4, 30⟩⟩
#guard listed.current ⟨2028, 4, 30⟩
#guard !listed.current ⟨2028, 5, 1⟩
#guard !({listed with supervisorListed := false} : Disclosures).current ⟨2027, 7, 1⟩

-- Art. 12(2), Art. 13. Fees, parties, recognition and repeal.
#guard !feeWindow 2030 ⟨2029, 9, 30⟩
#guard feeWindow 2030 ⟨2029, 10, 1⟩
#guard feeWindow 2030 ⟨2029, 12, 31⟩
#guard !feeWindow 2030 ⟨2030, 1, 1⟩
#guard notifier true == .memberState
#guard notifier false == .legalRepresentative
#guard recognitionResponse true true false == (true, false)
#guard recognitionResponse true true true == (true, true)
private def recognised : Recognition := ⟨⟨2027, 3, 1⟩, ⟨2032, 3, 1⟩, some ⟨2030, 2, 1⟩⟩
#guard recognised.valid ⟨2030, 1, 31⟩
#guard !recognised.valid ⟨2030, 2, 1⟩
#guard !({recognised with last := ⟨2032, 3, 2⟩} : Recognition).valid ⟨2027, 7, 1⟩

-- Art. 14(1). The operations report concerns the preceding calendar year.
#guard annualReport recognised ⟨2027, 4, 30⟩ 2028 == some (⟨2028, 4, 30⟩, 2027)
#guard annualReport recognised ⟨2027, 5, 1⟩ 2028 == none
#guard annualReport recognised ⟨2027, 5, 1⟩ 2029 == some (⟨2029, 4, 30⟩, 2028)
#guard annualReport recognised ⟨2027, 5, 1⟩ 2030 == none

-- Arts. 15-17. Annex powers, revocation, extension and both early clearances.
#guard amendmentAllowed .methodology true false false
#guard !amendmentAllowed .certificate true true false
#guard amendmentAllowed .certificate false false true
#guard !amendmentAllowed .registry true true true
#guard delegationActive ⟨2024, 12, 26⟩ none
#guard !delegationActive ⟨2024, 12, 25⟩ none
#guard revocationEffective ⟨2028, 12, 31⟩ none == ⟨2029, 1, 1⟩
#guard revocationEffective ⟨2028, 12, 31⟩ (some ⟨2029, 2, 1⟩) == ⟨2029, 2, 1⟩
#guard !delegationActive ⟨2029, 2, 1⟩ (some ⟨2029, 2, 1⟩)
private def ordinary : Scrutiny :=
  ⟨⟨2026, 1, 15⟩, true, true, false, false, false, false, false, false⟩
-- 15 March 2026 is Sunday. Absent holidays the period ends Monday evening.
#guard Date.ofDays (ordinary.lastDay []) == ⟨2026, 3, 16⟩
#guard !ordinary.cleared [] ⟨2026, 3, 16⟩
#guard ordinary.cleared [] ⟨2026, 3, 17⟩
#guard !ordinary.cleared [⟨2026, 3, 16⟩] ⟨2026, 3, 17⟩
private def extended := {ordinary with councilExtends := true}
#guard Date.ofDays (extended.lastDay []) == ⟨2026, 5, 15⟩
#guard ({extended with parliamentExtends := true} : Scrutiny).lastDay [] == extended.lastDay []
#guard !({extended with parliamentClearedEarly := true} : Scrutiny).cleared [] ⟨2026, 2, 1⟩
#guard ({extended with parliamentClearedEarly := true, councilClearedEarly := true} :
  Scrutiny).cleared [] ⟨2026, 2, 1⟩
#guard !({ordinary with councilObjects := true} : Scrutiny).cleared [] ⟨2026, 4, 1⟩
#guard committeeOutcome .other (List.replicate 27 (10, .inFavour)) == .mustAdopt
#guard committeeOutcome .other (List.replicate 27 (10, .against)) == .cannotAdopt

-- Art. 18. Fixed dates and a separate event-based period.
#guard initialReportBy == ⟨2027, 12, 27⟩
#guard assessmentsBy == ⟨2026, 7, 31⟩
#guard stocktakeReportBy [] ⟨2028, 12, 12⟩ == ⟨2029, 6, 12⟩

end EuLaw.Climate.CarbonRemovals.GovernanceTests
