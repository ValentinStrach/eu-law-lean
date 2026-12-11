import EuLawLean.Programmes.DigitalEurope

/-!
# Digital Europe Programme: tests

Worked cases for `DigitalEurope.lean` (Regulation (EU) 2021/694, consolidated version
02021R0694-20251223, with the Chips Act, the Cyber Solidarity Act and Regulation 2025/2653).
Amounts are in euro cents; the entities and actions are illustrative.
-/

namespace EuLaw.Programmes.DigitalEurope.Tests

open EuLaw.Time EuLaw.Programmes.DigitalEurope
open EuLaw.Institutions (MemberState)

/-! ## Dates and versions (Arts. 1, 32 to 34) -/

#guard entryIntoForce == ⟨2021, 5, 11⟩
#guard inPeriod ⟨2021, 1, 1⟩
#guard inPeriod ⟨2026, 12, 11⟩
#guard !inPeriod ⟨2028, 1, 1⟩
#guard repealOfDecision2015_2240 == ⟨2021, 1, 1⟩
#guard versionAt ⟨2023, 9, 20⟩ == .original
#guard versionAt ⟨2023, 9, 21⟩ == .chips2023
#guard versionAt ⟨2025, 2, 3⟩ == .chips2023
#guard versionAt ⟨2025, 2, 4⟩ == .csa2025
#guard versionAt ⟨2025, 12, 22⟩ == .csa2025
#guard versionAt ⟨2026, 12, 11⟩ == .defence2025

/-! ## Objectives (Arts. 3 to 8a) -/

#guard objectives .original == [.hpc, .ai, .cyber, .skills, .deployment]
#guard (objectives (versionAt ⟨2026, 12, 11⟩)).length == 6
#guard !dualUseAim .csa2025 && dualUseAim .defence2025
#guard aiGigafactoriesUnderHpc (versionAt ⟨2026, 1, 15⟩)
#guard primaryChannel .defence2025 .hpc false == some .euroHpcJU
#guard primaryChannel .defence2025 .cyber true == some .commissionAndEnisa
#guard primaryChannel .chips2023 .cyber true == some .eccc
#guard primaryChannel .defence2025 .semiconductors false == none
#guard aiFundingMayBeCut .ai false && !aiFundingMayBeCut .ai true
#guard !actionEligible .original .semiconductors true
#guard actionEligible .chips2023 .semiconductors true

/-! ## Budget (Art. 9) -/

#guard envelope .defence2025 == 816800000000
#guard allocation .defence2025 .hpc == 201991400000
#guard allocation .defence2025 .ai == 176080600000
#guard allocation .defence2025 .cyber == 137202000000
#guard allocation .defence2025 .skills == 48264000000
#guard allocation .defence2025 .deployment == 100221700000
#guard allocation .defence2025 .semiconductors == 157500000000
-- The current split adds up to EUR 8 212 597 000, the envelope is EUR 8 168 000 000.
#guard splitTotal .defence2025 == 821259700000
#guard splitTotal .chips2023 == envelope .chips2023
#guard splitTotal .original == 758800000000
-- A commitment plan scaled back to the Chips Act split fits in the envelope.
#guard withinEnvelope .defence2025 (allocation .chips2023)
#guard !withinEnvelope .defence2025 (allocation .defence2025)
#guard transferBackAllowed false && !transferBackAllowed true
#guard transferUseOk .poland .poland && !transferUseOk .poland .czechia
-- Costs from March 2021, application in June 2021: eligible only if justified.
#guard costEligibleInTime ⟨2021, 3, 1⟩ ⟨2021, 6, 1⟩ true
#guard !costEligibleInTime ⟨2021, 3, 1⟩ ⟨2021, 6, 1⟩ false
#guard !costEligibleInTime ⟨2020, 12, 1⟩ ⟨2021, 6, 1⟩ true
#guard autoCarryOver .csa2025 true && !autoCarryOver .chips2023 true
#guard carryOverDeadline 2026 == ⟨2027, 12, 31⟩
#guard appropriationAllowed 2028 true && !appropriationAllowed 2028 false

/-! ## Association and cooperation (Arts. 10 and 11) -/

def norway : CERV.Country := ⟨.eeaEfta, true, none⟩
def otherWithPower : CERV.Country := ⟨.other, false, some ⟨true, true, false, true⟩⟩
def otherFine : CERV.Country := ⟨.other, false, some ⟨true, true, true, true⟩⟩

#guard associated norway
#guard !associated otherWithPower
#guard associated otherFine
#guard cooperationSubjectToSecurity .chips2023 .semiconductors
#guard !cooperationSubjectToSecurity .original .semiconductors
#guard !cooperationSubjectToSecurity .defence2025 .skills

/-! ## Security (Art. 12) -/

def strictWp : WorkProgramme := ⟨true, true, true, true, true⟩
def unjustifiedWp : WorkProgramme := ⟨true, true, false, true, true⟩
def disproportionateWp : WorkProgramme := ⟨true, false, true, false, true⟩

def cyberAction : Action := ⟨.cyber, false, false, false, false, false⟩
def dualUseHpc : Action := ⟨.hpc, true, false, false, false, false⟩
def plainHpc : Action := ⟨.hpc, false, false, false, false, false⟩
def alertAction : Action := ⟨.cyber, false, true, false, true, true⟩
def alertNoRisk : Action := ⟨.cyber, false, true, false, false, true⟩
def chipsAction : Action := ⟨.semiconductors, false, false, false, false, false⟩
def skillsAction : Action := ⟨.skills, false, false, false, false, false⟩

-- A cyber action restricted by a justified work programme excludes associated-country and
-- third-country-controlled entities, never Union-controlled ones.
#guard access .defence2025 strictWp cyberAction .associatedCountry == .excluded
#guard access .defence2025 strictWp cyberAction .unionThirdControlled == .excluded
#guard access .defence2025 strictWp cyberAction .unionControlled == .eligible
#guard access .defence2025 unjustifiedWp cyberAction .associatedCountry == .eligible
-- Dual-use HPC action: restrictable only since 23 December 2025; before, only Art. 12(6).
#guard access .defence2025 strictWp dualUseHpc .associatedCountry == .excluded
#guard access .csa2025 strictWp dualUseHpc .associatedCountry == .conditional
#guard access .defence2025 strictWp plainHpc .associatedCountry == .conditional
-- Since Regulation 2025/2653 the restriction must also be proportionate.
#guard access .defence2025 disproportionateWp cyberAction .associatedCountry == .eligible
#guard access .csa2025 disproportionateWp cyberAction .associatedCountry == .excluded
-- Alert System exception (Art. 12(5a)): third-country-controlled Union entity becomes
-- conditional; the associated-country entity stays excluded; no exception without the risk.
#guard access .csa2025 strictWp alertAction .unionThirdControlled == .conditional
#guard access .csa2025 strictWp alertAction .associatedCountry == .excluded
#guard access .csa2025 strictWp alertNoRisk .unionThirdControlled == .excluded
#guard access .chips2023 strictWp alertAction .unionThirdControlled == .excluded
-- Art. 12(6) for Specific Objective 6 only since the Chips Act; never for Specific Objective 4.
#guard access .chips2023 strictWp chipsAction .associatedCountry == .conditional
#guard access .original strictWp chipsAction .associatedCountry == .eligible
#guard access .defence2025 strictWp skillsAction .associatedCountry == .eligible

/-! ## Forms of funding (Arts. 14 and 19) -/

#guard primaryForm == .procurement
#guard formAllowed .financialInstrument true && !formAllowed .financialInstrument false
#guard innovativeProcurementGrantOk true && !innovativeProcurementGrantOk false
#guard singleRequestSuffices .csa2025 true && !singleRequestSuffices .chips2023 true
#guard grantRateOk 10000 && !grantRateOk 10001
-- EUR 2 000 000 of eligible costs at 100 % and at 50 %.
#guard grantAmount 200000000 10000 == 200000000
#guard grantAmount 200000000 5000 == 100000000
#guard withoutCallAllowed .csa2025 true .hostingConsortium
#guard !withoutCallAllowed .csa2025 false .hostingConsortium
#guard !withoutCallAllowed .chips2023 true .alertSystemMemberState
#guard !withoutCallAllowed .defence2025 true .other
#guard mutualAssistanceCostEligible .csa2025 ⟨2025, 3, 1⟩ ⟨2025, 4, 1⟩ true
#guard !mutualAssistanceCostEligible .csa2025 ⟨2025, 3, 1⟩ ⟨2025, 4, 1⟩ false

/-! ## European Digital Innovation Hubs (Art. 16) -/

-- Malta has no candidate: no hub needed there; every other State has one.
def hubsA : MemberState → Nat
  | .malta => 0
  | .germany => 12
  | _ => 1
def candidatesA : MemberState → Bool
  | .malta => false
  | _ => true

#guard initialNetworkOk hubsA candidatesA
#guard !initialNetworkOk hubsA (fun _ => true)
#guard initialNetworkDeadline == ⟨2021, 12, 31⟩
#guard Candidate.designable ⟨true, true, true, true⟩
#guard !Candidate.designable ⟨true, true, true, false⟩
-- A hub specialised in AI services only.
#guard HubActivities.ok ⟨true, true, true, 1, true⟩
#guard !HubActivities.ok ⟨true, true, true, 0, true⟩
#guard hubFundingOk .grant && !hubFundingOk .procurement

/-! ## Eligible entities (Arts. 2 and 18) -/

#guard europeanInterest 30 20 false
#guard !europeanInterest 40 20 false
#guard europeanInterest 40 5 true
#guard isExascale 1000000000000000000
#guard !isExascale 999999999999999999

def frenchSme : Participant := ⟨.memberState, false⟩
def usLab : Participant := ⟨.nonAssociatedCountry, false⟩
def trainee : Participant := ⟨.memberState, true⟩

#guard eligible frenchSme .ai false false
#guard !eligible usLab .ai false false
#guard eligible usLab .ai false true
#guard eligible trainee .skills true false
#guard !eligible trainee .skills false false
#guard !eligible trainee .ai true false
#guard bearsOwnCosts .nonAssociatedCountry false && !bearsOwnCosts .nonAssociatedCountry true
#guard !bearsOwnCosts .memberState false
#guard limitationAllowed false true && !limitationAllowed false false

/-! ## Award and evaluation (Arts. 20, 21, 23) -/

#guard criteriaOk .csa2025 true [.maturity, .soundness, .financialObstacles]
#guard !criteriaOk .defence2025 true [.maturity, .soundness, .financialObstacles]
#guard criteriaOk .defence2025 true [.maturity, .soundness, .financialObstacles, .transEuropeanDualUse]
#guard criteriaOk .defence2025 false [.maturity, .soundness, .financialObstacles, .impact]
#guard committeeOk 5 5 && !committeeOk 0 0
#guard cumulativeOk 1000 [⟨"Digital Europe", 600, [1, 2]⟩, ⟨"ERDF", 400, [3]⟩]
#guard !cumulativeOk 1000 [⟨"Digital Europe", 600, [1, 2]⟩, ⟨"ERDF", 400, [2]⟩]
#guard sealOfExcellence ⟨true, true, true⟩
#guard !sealOfExcellence ⟨true, true, false⟩

/-! ## Work programmes, evaluation, delegated acts (Arts. 24, 26, 30, 33) -/

#guard wpByImplementingAct .ai false
#guard !wpByImplementingAct .hpc false && wpByImplementingAct .hpc true
#guard !wpByImplementingAct .semiconductors true
#guard interimDeadline == ⟨2025, 1, 1⟩
#guard finalDeadline == ⟨2031, 12, 31⟩
#guard mayAdoptDelegated ⟨2028, 12, 31⟩ && !mayAdoptDelegated ⟨2029, 1, 1⟩
-- Notified on Monday 15 March 2027: two months end on Monday 17 May 2027 (15 May is a
-- Saturday), four months on Thursday 15 July 2027.
#guard Date.ofDays (objectionEnd [] ⟨2027, 3, 15⟩ false) == ⟨2027, 5, 17⟩
#guard Date.ofDays (objectionEnd [] ⟨2027, 3, 15⟩ true) == ⟨2027, 7, 15⟩
#guard governedByOldRules true

end EuLaw.Programmes.DigitalEurope.Tests
