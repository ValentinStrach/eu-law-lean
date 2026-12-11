import EuLawLean.Programmes.EuroHPC

/-!
# EuroHPC Joint Undertaking: tests

Worked cases for `EuroHPC.lean` (Regulation (EU) 2021/1173, consolidated version
02021R1173-20260120, including Regulations 2024/1732 and 2026/150). Amounts are in euro cents;
machines, dates and votes are illustrative.
-/

namespace EuLaw.Programmes.EuroHPC.Tests

open EuLaw.Time EuLaw.Programmes.EuroHPC
open EuLaw.Institutions (MemberState ballot2026 againstOnly)

/-! ## Dates (Arts. 1, 40) -/

#guard entryIntoForce == ⟨2021, 8, 8⟩
#guard !established ⟨2021, 8, 7⟩
#guard established ⟨2026, 12, 11⟩
#guard established ⟨2033, 12, 31⟩
#guard !established ⟨2034, 1, 1⟩
-- Art. 1(2): calls by the end of 2027, by the end of 2028 if duly justified.
#guard callInTime false ⟨2027, 12, 31⟩
#guard !callInTime false ⟨2028, 6, 1⟩
#guard callInTime true ⟨2028, 6, 1⟩
#guard !callInTime true ⟨2029, 1, 1⟩

/-! ## Union contribution (Arts. 5, 7) -/

#guard unionCap == 412230000000
#guard programmeCap .horizonEurope + programmeCap .digitalEurope + programmeCap .cef == unionCap
#guard art5Ok 412230000000 412230000000
#guard !art5Ok 412230000001 500000000000
-- Not matched by the Participating States.
#guard !art5Ok 300000000000 299999999999
#guard withinIndicativeSplit (fun | .horizonEurope => 166000000000 | .digitalEurope => 200000000000 | .cef => 30000000000)
#guard !withinIndicativeSplit (fun | .horizonEurope => 170000000000 | .digitalEurope => 200000000000 | .cef => 30000000000)
#guard countsTowardsCap (.main .cef)
#guard !countsTowardsCap (.additionalSameProgrammes .digitalEurope)
#guard !countsTowardsCap .nationalCofinancing
#guard !otherProgrammeFundsMaySupport .administration
#guard otherProgrammeFundsMaySupport .quantum
#guard !art5_4aOk .aiGigafactory 100 99
#guard art5_4aOk .aiFactory 100 0
#guard privateMembersOk 90000000000
#guard !privateMembersOk 89999999999
#guard annualReportDeadline 2025 == ⟨2026, 1, 31⟩

/-! ## Union share of costs and access time (Arts. 11 to 14, 17, 18) -/

-- A high-end machine: EUR 500 million acquisition, EUR 200 million operating costs.
def exascale : Costs := ⟨50000000000, 20000000000⟩
-- A mid-range machine: EUR 100 million and EUR 40 million.
def midMachine : Costs := ⟨10000000000, 4000000000⟩
-- An industrial-grade machine: EUR 100 million and EUR 50 million.
def industrialMachine : Costs := ⟨10000000000, 5000000000⟩

#guard maxUnion .highEnd exascale == ⟨25000000000, 10000000000⟩
#guard fundingOk .highEnd exascale ⟨25000000000, 10000000000⟩
#guard !fundingOk .highEnd exascale ⟨25000000001, 0⟩
#guard unionAccessBp .highEnd exascale (maxUnion .highEnd exascale) == 5000
#guard hostAccessBp .highEnd exascale (maxUnion .highEnd exascale) == 5000
-- A smaller Union contribution gives a proportionally smaller share (2 857 bp, rounded down).
#guard unionAccessBp .highEnd exascale ⟨20000000000, 0⟩ == 2857
#guard maxUnion .midRange midMachine == ⟨3500000000, 1400000000⟩
#guard unionAccessBp .midRange midMachine (maxUnion .midRange midMachine) == 3500
-- The 50 % that is allowed for a high-end machine is too much for a mid-range one.
#guard !fundingOk .midRange midMachine ⟨5000000000, 0⟩
-- Industrial-grade: 35 % of acquisition only; nothing for operating costs.
#guard maxUnion .industrialGrade industrialMachine == ⟨3500000000, 0⟩
#guard !fundingOk .industrialGrade industrialMachine ⟨3500000000, 1⟩
#guard unionAccessBp .industrialGrade industrialMachine (maxUnion .industrialGrade industrialMachine) == 3500
#guard hostAccessBp .industrialGrade industrialMachine (maxUnion .industrialGrade industrialMachine) == 6500
#guard remainder exascale (maxUnion .highEnd exascale) == 35000000000
#guard remainderPayer .industrialGrade == .privateConsortium
#guard remainderPayer .aiOptimised == .hostingParticipatingStates
#guard ownership .midRange == .coOwnedWithParticipatingStates
-- Art. 18(3): commercial time at most 20 % of the Union's time.
#guard commercialOk 5000 1000
#guard !commercialOk 5000 1001

/-! ## Users (Arts. 16, 17, 12b(15)) -/

def university : User := ⟨true, false, false, false, false, false, false, false, false, false⟩
def heProjectPartner : User := ⟨false, true, true, false, false, false, false, false, false, false⟩
def cefProjectPartner : User := ⟨false, true, false, false, true, false, false, false, false, false⟩
def scaleUp : User := ⟨false, true, false, false, false, false, false, true, true, false⟩
def smeInnovator : User := ⟨false, true, false, false, false, false, true, false, true, false⟩
def commercialUser : User := ⟨false, true, false, false, false, false, false, false, false, true⟩
def bigCompanyResearch : User := ⟨false, true, false, false, false, false, false, false, false, false⟩

#guard charging university == .freeOfCharge
#guard charging heProjectPartner == .freeOfCharge
#guard charging commercialUser == .payPerUse
#guard charging bigCompanyResearch == .boardConditions
-- CEF-funded projects and scale-ups are free only at AI gigafactories (Art. 12b(15)(b)).
#guard !freeArt17 cefProjectPartner && freeGigafactory cefProjectPartner
#guard !freeArt17 scaleUp && freeGigafactory scaleUp
#guard freeArt17 smeInnovator && freeGigafactory smeInnovator
#guard !openScienceRequired smeInnovator
#guard openScienceRequired university
-- Art. 16(3) and (4): a Horizon 2020 associated country only for machines of Reg. 2018/1488.
def h2020Only : Residence := ⟨false, true, false, false⟩
#guard entitledToUnionShare .reg2018 h2020Only false
#guard !entitledToUnionShare .after2020 h2020Only false
#guard entitledToUnionShare .after2020 h2020Only true
#guard entitledToUnionShare .after2020 ⟨false, false, false, true⟩ false
#guard !aiAccessEligible false

/-! ## Hosting (Arts. 9, 10) -/

-- Art. 9(1): five years after a selection on 1 June 2022, the first eligible day is 2 June 2027.
#guard !eligibleForCall .highEnd (some ⟨2022, 6, 1⟩) ⟨2027, 6, 1⟩
#guard eligibleForCall .highEnd (some ⟨2022, 6, 1⟩) ⟨2027, 6, 2⟩
#guard !eligibleForCall .quantum (some ⟨2023, 1, 10⟩) ⟨2025, 1, 10⟩
#guard eligibleForCall .quantum (some ⟨2023, 1, 10⟩) ⟨2025, 1, 11⟩
#guard eligibleForCall .other (some ⟨2026, 1, 10⟩) ⟨2026, 2, 1⟩
#guard eligibleForCall .midRange none ⟨2026, 2, 1⟩
#guard (criteria .aiOptimised).length == 11
#guard Criterion.consortiumCommitment ∈ criteria .industrialGrade
#guard Criterion.stateCommitment ∉ criteria .industrialGrade
#guard becomesAiFactory true true true
#guard !becomesAiFactory true true false
#guard acquisitionMayLaunch (some ⟨2026, 3, 1⟩) ⟨2026, 4, 1⟩
#guard !acquisitionMayLaunch none ⟨2026, 4, 1⟩
#guard !acquisitionMayLaunch (some ⟨2026, 5, 1⟩) ⟨2026, 4, 1⟩

/-! ## Transfer, sale and decommissioning (Arts. 11(6), 12(7), 12a(7), 13(6), 14(6)) -/

def transferEarly : DisposalCase := ⟨.highEnd, .transferToHost, ⟨2022, 6, 13⟩, ⟨2027, 6, 13⟩, true, false, false⟩
def transferOnTime : DisposalCase := ⟨.highEnd, .transferToHost, ⟨2022, 6, 13⟩, ⟨2027, 6, 14⟩, true, false, false⟩
def noBoard : DisposalCase := ⟨.highEnd, .sale, ⟨2022, 6, 13⟩, ⟨2028, 1, 1⟩, false, false, false⟩
def quantumSale : DisposalCase := ⟨.quantum, .sale, ⟨2023, 6, 1⟩, ⟨2027, 6, 2⟩, true, false, false⟩
def aiEarly : DisposalCase := ⟨.aiOptimised, .decommissioning, ⟨2025, 3, 1⟩, ⟨2029, 3, 2⟩, true, false, false⟩
def industrialToHost : DisposalCase := ⟨.industrialGrade, .transferToHost, ⟨2022, 1, 1⟩, ⟨2027, 1, 1⟩, true, false, false⟩
def industrialToConsortium : DisposalCase := ⟨.industrialGrade, .transferToPrivateConsortium, ⟨2022, 1, 1⟩, ⟨2026, 1, 2⟩, true, false, false⟩
def midDepreciated : DisposalCase := ⟨.midRange, .transferToHost, ⟨2021, 6, 1⟩, ⟨2026, 6, 1⟩, false, true, false⟩
def midSale : DisposalCase := ⟨.midRange, .sale, ⟨2021, 6, 1⟩, ⟨2026, 6, 1⟩, true, true, false⟩
def midSaleWindingUp : DisposalCase := ⟨.midRange, .sale, ⟨2021, 6, 1⟩, ⟨2034, 1, 15⟩, true, false, true⟩
def earlyWindingUp : DisposalCase := ⟨.highEnd, .decommissioning, ⟨2032, 6, 1⟩, ⟨2034, 1, 15⟩, true, false, true⟩

#guard !disposalAllowed transferEarly
#guard disposalAllowed transferOnTime
#guard !disposalAllowed noBoard
#guard disposalAllowed quantumSale
#guard !disposalAllowed aiEarly
#guard !disposalAllowed industrialToHost
#guard disposalAllowed industrialToConsortium
#guard disposalAllowed midDepreciated
#guard !disposalAllowed midSale
#guard disposalAllowed midSaleWindingUp
#guard disposalAllowed earlyWindingUp
#guard mustTransfer .midRange true
#guard !mustTransfer .highEnd true
#guard decommissioningJuShare .highEnd 1001 == some 500
#guard decommissioningJuShare .industrialGrade 1000 == some 0
#guard decommissioningJuShare .midRange 1000 == none
#guard reimbursement .transferToHost 7000 == 7000
#guard reimbursement .sale 7000 == 0

/-! ## Upgrades (Art. 15) -/

#guard upgradeOperatingCapBp .highEnd false == 5000
#guard upgradeOperatingCapBp .highEnd true == 3500
#guard upgradedUnionTime 5000 2000 35 100 == 5700

/-! ## AI gigafactories (Art. 12b) -/

-- EUR 10 billion of CAPEX: the Union may put in EUR 1,7 billion, matched by the Member State.
def giga : GigaFunding := ⟨1000000000000, 170000000000, 0, 170000000000⟩
def gigaTooMuch : GigaFunding := ⟨1000000000000, 170000000001, 0, 200000000000⟩
def gigaUnmatched : GigaFunding := ⟨1000000000000, 170000000000, 0, 100000000000⟩
-- An AI factory that already received EUR 200 million scales up.
def gigaScaleUp : GigaFunding := ⟨1000000000000, 150000000000, 20000000000, 170000000000⟩
def gigaScaleUpTooMuch : GigaFunding := ⟨1000000000000, 151000000000, 20000000000, 171000000000⟩

#guard gigaFundingOk giga
#guard gigaUnionAccessBp giga == 1700
#guard consortiumInvestment giga == 660000000000
#guard !gigaFundingOk gigaTooMuch
#guard !gigaFundingOk gigaUnmatched
#guard gigaFundingOk gigaScaleUp
#guard !gigaFundingOk gigaScaleUpTooMuch

def bavaria : Site := ⟨.germany, true, true⟩
def saxony : Site := ⟨.germany, false, false⟩
def lyon : Site := ⟨.france, true, true⟩
def madridNoHost : Site := ⟨.spain, false, false⟩
def madridHost : Site := ⟨.spain, false, true⟩

#guard multiSiteOk [bavaria, saxony]
#guard !multiSiteOk [lyon, madridNoHost]
#guard multiSiteOk [lyon, madridHost]
#guard !multiSiteOk [saxony, madridHost]

#guard consortiumEligible .cooperationAgreement false false
#guard !consortiumEligible .otherThirdCountry true false
#guard consortiumEligible .specifiedAssociated true true
#guard rrfDeadlineMet true (some ⟨2026, 8, 31⟩)
#guard !rrfDeadlineMet true (some ⟨2026, 9, 1⟩)
#guard !rrfDeadlineMet false (some ⟨2026, 8, 1⟩)
#guard sealAwarded true 10 [5, 20]
#guard !sealStrict true 10 [5, 20]
#guard !sealAwarded false 30 [5, 20]
#guard !countsAsContribution .administrativeArrangement
#guard gigaOwnershipEarliestEnd ⟨2027, 3, 1⟩ false == some ⟨2032, 3, 2⟩
#guard gigaOwnershipEarliestEnd ⟨2027, 3, 1⟩ true == none
#guard needsPriorApproval .relocationOutsideUnion
#guard !needsPriorApproval .ordinaryManagement

/-! ## Governing Board (Statutes Arts. 6 and 7) -/

#guard ruleFor .general == .general
#guard ruleFor (.acquisition .h) == .weighted
#guard ruleFor (.acquisition .i) == .qmv
#guard ruleFor (.gigafactory .f) == .weighted
#guard ruleFor (.gigafactory .e) == .qmv
#guard ruleFor .programme == .twoStage
#guard ruleFor (quantumTask true .g) == .weighted
#guard ruleFor (quantumTask false .g) == .twoStage

-- 31 Participating States; the three largest Member States against, or only Germany against.
def bigThreeAgainst := ballot2026 (againstOnly [.germany, .france, .italy])
def germanyAgainst := ballot2026 (againstOnly [.germany])
def vGeneral16 : BoardVote := ⟨true, 31, 16, germanyAgainst, 0, 0⟩
def vGeneral15 : BoardVote := ⟨true, 31, 15, germanyAgainst, 0, 0⟩
def vQmvFails : BoardVote := ⟨true, 31, 24, bigThreeAgainst, 0, 0⟩
def vNoUnion : BoardVote := ⟨false, 31, 31, germanyAgainst, 100, 100⟩
def vWeighted50 : BoardVote := ⟨true, 31, 10, germanyAgainst, 100, 50⟩
def vWeighted49 : BoardVote := ⟨true, 31, 10, germanyAgainst, 100, 49⟩
def vTwoStage17 : BoardVote := ⟨true, 31, 17, germanyAgainst, 0, 0⟩
def vTwoStage18 : BoardVote := ⟨true, 31, 18, germanyAgainst, 0, 0⟩

#guard boardAdopts .general vGeneral16
#guard !boardAdopts .general vGeneral15
#guard boardAdopts (.acquisition .a) vGeneral16
#guard !boardAdopts (.acquisition .a) vQmvFails
#guard !boardAdopts .general vNoUnion
#guard !boardAdopts (.acquisition .g) vNoUnion
#guard boardAdopts (.acquisition .g) vWeighted50
#guard !boardAdopts (.acquisition .g) vWeighted49
#guard !boardAdopts .programme vTwoStage17
#guard boardAdopts .programme vTwoStage18
#guard boardAdopts .general vTwoStage17

/-! ## Evaluation, winding-up, rates (Art. 24, Statutes Art. 23, Art. 34) -/

#guard windingUpTriggered ⟨2034, 1, 1⟩ false false
#guard !windingUpTriggered ⟨2030, 1, 1⟩ false false
#guard windingUpTriggered ⟨2030, 1, 1⟩ true false
#guard finalEvaluationDeadline ⟨2034, 1, 1⟩ ⟨2035, 6, 30⟩ == ⟨2035, 12, 30⟩
#guard finalEvaluationDeadline ⟨2034, 1, 1⟩ ⟨2035, 9, 15⟩ == ⟨2036, 1, 1⟩
#guard quantumRateBp 4 == some 10000
#guard quantumRateBp 6 == none

end EuLaw.Programmes.EuroHPC.Tests
