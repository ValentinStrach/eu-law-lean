import EuLawLean.Digital.CyberSolidarity

/-!
# Tests for Regulation (EU) 2025/38 (Cyber Solidarity Act)

Dates are checked against the consolidated text 02025R0038-20250115 (entry into force
4 February 2025). Holiday lists are empty (weekends only) unless stated.
-/

namespace EuLaw.Digital.CyberSolidarityTests

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Digital.CyberSolidarity

/-! ## Timeline (Arts. 6(4), 23, 25, 26) -/

#guard published = ⟨2025, 1, 15⟩
#guard inForce = ⟨2025, 2, 4⟩
-- Art. 26: 15 January 2025 plus twenty days is 4 February 2025.
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none = ⟨2025, 2, 4⟩
-- Art. 23(2): the delegation of power starts the day after entry into force.
#guard delegationStart = inForce.addDays 1
#guard delegationStart = ⟨2025, 2, 5⟩
#guard delegationEnd = ⟨2030, 2, 5⟩
#guard delegationReportBy = ⟨2029, 5, 5⟩
#guard oppositionDeadline = ⟨2029, 11, 5⟩
#guard objectionMonths false = 2
#guard objectionMonths true = 4
-- Art. 25(1): first evaluation by 5 February 2027, the next one four years later.
#guard firstEvaluationBy = ⟨2027, 2, 5⟩
#guard nextEvaluationDue firstEvaluationBy = ⟨2031, 2, 5⟩
-- Art. 6(4): interoperability guidelines by 5 February 2026.
#guard interoperabilityGuidelinesBy = ⟨2026, 2, 5⟩
example : inForce < delegationStart ∧ delegationStart < interoperabilityGuidelinesBy ∧
    interoperabilityGuidelinesBy < firstEvaluationBy := by decide

/-! ## Alert System (Arts. 2, 5, 9) -/

#guard hostingConsortiumValid 2 = false
#guard hostingConsortiumValid 3 = true
#guard hostingConsortiumValid 27 = true
#guard crossBorderHubValid 2 = false
#guard crossBorderHubValid 3 = true
#guard nchAcquisitionRateBp = 5000 ∧ nchOperationalRateBp = 5000
#guard consortiumAcquisitionRateBp = 7500 ∧ consortiumOperationalRateBp = 5000
#guard chapterIIEligible 0 false = true
#guard chapterIIEligible 23 false = true
#guard chapterIIEligible 24 false = false
#guard chapterIIEligible 24 true = true
#guard nextMappingDue ⟨2025, 2, 4⟩ = ⟨2027, 2, 4⟩

/-! ## Emergency Mechanism (Arts. 11, 14 to 18) -/

#guard ActionType.all.length = 3
#guard DeploymentArea.all.length = 3
#guard Mechanism.all.length = 3
#guard SpecificObjective.all.length = 3
#guard AlertSystemFunction.all.length = 5
#guard RequestElement.all.length = 4
#guard AssessmentCriterion.all.length = 5
#guard TMSSPCriterion.all.length = 11
#guard requestEligible .largeScale false = false
#guard requestEligible .significant true = true
#guard requestEligible .largeScaleEquivalent true = true
#guard routeOf .memberState = .singlePointOfContact
#guard routeOf .certEu = .direct
#guard routeOf .depThirdCountry = .thirdCountryContact
-- Art. 16(1): the 48-hour response clock.
#guard responseInTime 100 147 = true
#guard responseInTime 100 148 = false
#guard responseDeadlineHour 0 = 48
-- Art. 16(8): beneficiary limits per user.
#guard beneficiaryAllowed .memberState .criticalSectorEntity = true
#guard beneficiaryAllowed .memberState .unionInstitution = false
#guard beneficiaryAllowed .certEu .unionInstitution = true
#guard beneficiaryAllowed .certEu .criticalSectorEntity = false
#guard beneficiaryAllowed .depThirdCountry .criticalSectorEntity = true
#guard beneficiaryAllowed .depThirdCountry .unionInstitution = false
-- Art. 16(4): tie-break between concurrent requests.
#guard preferredOnTie .memberState .certEu = .memberState
#guard preferredOnTie .memberState .depThirdCountry = .memberState
#guard preferredOnTie .certEu .depThirdCountry = .certEu
-- Art. 17(2)(j): certification within 2 years of the scheme's application.
#guard certifiedInTime ⟨2027, 6, 1⟩ ⟨2029, 6, 1⟩ = true
#guard certifiedInTime ⟨2027, 6, 1⟩ ⟨2029, 6, 2⟩ = false
-- Art. 18(1): mutual assistance covers significant and large-scale incidents only.
#guard mutualAssistanceCovers .significant = true
#guard mutualAssistanceCovers .largeScale = true
#guard mutualAssistanceCovers .largeScaleEquivalent = false

/-! ## Third countries and final provisions (Arts. 19, 21 to 26) -/

-- Art. 19(4): a Council implementing act of 1 June 2025 lapses on 1 June 2026.
#guard councilActInForce ⟨2025, 6, 1⟩ ⟨2026, 5, 31⟩ = true
#guard councilActInForce ⟨2025, 6, 1⟩ ⟨2026, 6, 1⟩ = false
#guard supportDayLimitLawful 75 = true
#guard supportDayLimitLawful 74 = false
#guard thirdCountryMayRequest false = false
#guard thirdCountryMayRequest true = true
#guard thirdCountrySupportAllowed false = false
-- Art. 19(2): 3 months from 15 January 2025 end on 15 April 2025 (a Tuesday).
example : resilienceInfoDeadline [] ⟨2025, 1, 15⟩ = Date.toDays ⟨2025, 4, 15⟩ := by decide
-- Art. 19(4): eight weeks from Wednesday 5 February 2025 end on Wednesday 2 April 2025.
example : councilDecisionDeadline [] ⟨2025, 2, 5⟩ = Date.toDays ⟨2025, 4, 2⟩ := by decide
-- Art. 16(9): 2 months from 15 January 2025 end on Saturday 15 March 2025, moved to Monday
-- 17 March 2025 (Regulation 1182/71 Art. 3(4)).
example : summaryReportDeadline [] ⟨2025, 1, 15⟩ = Date.toDays ⟨2025, 3, 17⟩ := by decide
-- Art. 21(1): incident review triggers.
#guard reviewTriggered (some .commission) .significant = true
#guard reviewTriggered (some .euCyclone) .largeScale = true
#guard reviewTriggered (some .commission) .largeScaleEquivalent = false
#guard reviewTriggered none .significant = false
-- Art. 22(2)(a): the amended DEP allocations, in cents.
#guard amendedSo2Cents = 176080600000 ∧ amendedSo3Cents = 137202000000 ∧
  amendedSo4Cents = 48264000000
example : amendedSo2Cents + amendedSo3Cents + amendedSo4Cents = 361546600000 := by decide
-- Art. 22(2)(b): carry-over up to 31 December of the following financial year.
#guard carryOverPaymentDeadline 2025 = ⟨2026, 12, 31⟩
#guard nextPrioritiesReview ⟨2025, 2, 4⟩ = ⟨2027, 2, 4⟩

end EuLaw.Digital.CyberSolidarityTests
