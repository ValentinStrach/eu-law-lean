import EuLawLean.Company.CompanyLaw

/-!
# Company law (Directives 2017/1132 and 2009/102): tests

Companies, dates and figures are invented. Holidays are empty unless stated (weekends still
count under Art. 3(4) of Regulation 1182/71 and for working days).
-/

namespace EuLaw.Company.CompanyLawTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Company.CompanyLaw

/-! ## Versions -/

#guard versionOn ⟨2021, 7, 31⟩ == .codified2017
#guard versionOn ⟨2021, 8, 1⟩ == .digital2019
#guard versionOn ⟨2023, 1, 30⟩ == .digital2019
#guard versionOn ⟨2023, 1, 31⟩ == .mobility2023
#guard versionOn ⟨2026, 12, 10⟩ == .mobility2023
#guard versionOn ⟨2027, 1, 30⟩ == .insurance2027
#guard versionOn ⟨2028, 7, 30⟩ == .insurance2027
#guard versionOn ⟨2028, 7, 31⟩ == .digitalTools2028
#guard !digitalToolsApply ⟨2026, 12, 10⟩

/-! ## Online formation (Art. 13g(7)) -/

/-- Christmas holidays in a Member State. -/
def xmas : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩]

-- Formalities complete Thursday 10 December 2026, fee paid Friday 11 December: the later day
-- counts. Natural persons with templates: five working days, Friday 18 December.
#guard formationDeadline xmas ⟨true, true⟩ ⟨2026, 12, 10⟩ ⟨2026, 12, 11⟩
  == (⟨2026, 12, 18⟩ : Date).toDays
-- A founder company (or no template): ten working days, the 25th being a holiday: Monday 28.
#guard formationDeadline xmas ⟨false, true⟩ ⟨2026, 12, 10⟩ ⟨2026, 12, 11⟩
  == (⟨2026, 12, 28⟩ : Date).toDays
#guard formationDeadline xmas ⟨true, false⟩ ⟨2026, 12, 10⟩ ⟨2026, 12, 11⟩
  == (⟨2026, 12, 28⟩ : Date).toDays

/-! ## Branches and registers (Arts. 15, 16e, 28a) -/

-- Branch registered online: 10 working days, until the rule is deleted on 31 July 2028.
#guard branchDeadline [] ⟨2026, 12, 10⟩ == some (⟨2026, 12, 24⟩ : Date).toDays
#guard branchDeadline [] ⟨2028, 8, 1⟩ == none
-- Art. 15(1) today: normally within 21 days (Thursday 31 December 2026).
#guard registerEntryDeadline [] ⟨2026, 12, 10⟩ false == (⟨2026, 12, 31⟩ : Date).toDays
-- From 31 July 2028: 10 working days, exceptionally 15. Completion Tuesday 1 August 2028.
#guard registerEntryDeadline [] ⟨2028, 8, 1⟩ false == (⟨2028, 8, 15⟩ : Date).toDays
#guard registerEntryDeadline [] ⟨2028, 8, 1⟩ true == (⟨2028, 8, 22⟩ : Date).toDays
#guard filingDeadline [] ⟨2028, 8, 1⟩ == (⟨2028, 8, 22⟩ : Date).toDays
#guard contactPointDeadline [] ⟨2028, 9, 1⟩ == (⟨2028, 9, 8⟩ : Date).toDays
#guard certificateChargeOk 0 false false
#guard !certificateChargeOk 0 true true
#guard certificateChargeOk 1 true true

/-! ## Capital -/

#guard nationalMinimumValid 25000 && !nationalMinimumValid 24999
#guard (["DE", "FR", "IT", "ES", "AT"].all fun ms =>
  match nationalMinimum ms with | some m => nationalMinimumValid m | none => false)
#guard capitalSufficient 50000 50000 && !capitalSufficient 50000 40000
#guard capitalSufficient 0 25000
example : capitalSufficient 0 24999 = false := capital_below_floor 0 24999 (by decide)
-- 25 % paid up and the premium in full.
#guard paidUpOk 100000 25000 20000 20000
#guard !paidUpOk 100000 24999 0 0
#guard !paidUpOk 100000 50000 20000 10000
-- In-kind contribution at incorporation on 15 March 2027: five years, Monday 15 March 2032.
#guard inKindTransferDeadline [] ⟨2027, 3, 15⟩ == (⟨2032, 3, 15⟩ : Date).toDays
-- Art. 49(4): 90 % issued in kind to companies.
#guard (⟨90, 100, true, true, 90, true, true⟩ : Art49_4).exempt
#guard !(⟨89, 100, true, true, 89, true, true⟩ : Art49_4).exempt
#guard !(⟨95, 100, true, true, 80, true, true⟩ : Art49_4).exempt
-- Art. 50(2): fair value of 10 January, contribution on 10 July is fine, 11 July is late.
#guard fairValueRecent ⟨2026, 1, 10⟩ ⟨2026, 7, 10⟩
#guard !fairValueRecent ⟨2026, 1, 10⟩ ⟨2026, 7, 11⟩
#guard canDemandValuation 5 100 && !canDemandValuation 4 100
#guard declarationDeadline [] ⟨2026, 12, 10⟩ == (⟨2027, 1, 11⟩ : Date).toDays
-- Art. 52: a purchase from a founder for one tenth of the capital within the period.
#guard art52PeriodValid 2 && !art52PeriodValid 1
#guard (⟨true, true, 10000, 100000, false⟩ : Acquisition).needsApproval
#guard !(⟨true, true, 9999, 100000, false⟩ : Acquisition).needsApproval
#guard !(⟨true, true, 50000, 100000, true⟩ : Acquisition).needsApproval

/-! ## Distributions -/

/-- Net assets 500 000, capital 300 000 with 20 000 uncalled and not shown, legal reserve
    30 000: floor 310 000. Profit 120 000, brought forward 10 000, to reserve 6 000. -/
def acc : Accounts := ⟨500000, 300000, 20000, 30000, 120000, 10000, 0, 0, 6000⟩

#guard acc.floor == 310000
#guard acc.distributable == 124000
#guard acc.lawful 124000
#guard !acc.lawful 124001
-- Art. 56(1) binds when net assets are tight.
#guard !({ acc with netAssets := 400000 } : Accounts).lawful 100000
#guard ({ acc with netAssets := 400000 } : Accounts).lawful 90000
example : acc.lawful 50000 = true := acc.lawful_of_le (y := 124000) (by decide) (by decide)
-- Art. 56(7)(b): assets 150, liabilities 100: nothing more may go out.
#guard investmentCompanyMayDistribute 160 100 10 && !investmentCompanyMayDistribute 160 100 11
#guard mustReturn false true false && !mustReturn false false false && !mustReturn true true true

/-! ## Serious loss (Art. 58) -/

-- Capital 1 000 000. Loss of 400 000 triggers in Italy (a third), not in Germany (half).
#guard (lossThreshold "IT").map (·.triggered 400000 1000000) == some true
#guard (lossThreshold "DE").map (·.triggered 400000 1000000) == some false
#guard (lossThreshold "FR").map (·.triggered 500000 1000000) == some true
#guard (["DE", "FR", "IT"].all fun ms => match lossThreshold ms with
  | some t => t.valid | none => false)
example : (⟨1, 3⟩ : LossThreshold).triggered 500000 1000000 = true :=
  half_loss_triggers _ (by decide) (by decide)
#guard !art58Applies true false && !art58Applies false true && art58Applies false false

/-! ## Own shares -/

#guard ownSharesCapValid 10 && !ownSharesCapValid 9
#guard (⟨18, true, 400000, 310000, 10000, 100000⟩ : OwnShareAcquisition).lawful (some 10)
#guard !(⟨18, true, 400000, 310000, 10001, 100000⟩ : OwnShareAcquisition).lawful (some 10)
#guard (⟨18, true, 400000, 310000, 10001, 100000⟩ : OwnShareAcquisition).lawful none
#guard !(⟨61, true, 400000, 310000, 0, 100000⟩ : OwnShareAcquisition).lawful none
#guard !(⟨18, false, 400000, 310000, 0, 100000⟩ : OwnShareAcquisition).lawful none
#guard !(⟨18, true, 300000, 310000, 0, 100000⟩ : OwnShareAcquisition).lawful none
#guard !mustDisposeWithinThreeYears 10 100 && mustDisposeWithinThreeYears 11 100
#guard disposalDeadline [] ⟨2026, 12, 10⟩ true == (⟨2027, 12, 10⟩ : Date).toDays
#guard disposalDeadline [] ⟨2026, 12, 10⟩ false == (⟨2029, 12, 10⟩ : Date).toDays
#guard employeeShareDeadline [] ⟨2026, 12, 10⟩ == (⟨2027, 12, 10⟩ : Date).toDays
#guard votingRights true 100 == 0 && votingRights false 100 == 100
#guard financialAssistanceOk 400000 310000 90000 true true
#guard !financialAssistanceOk 400000 310000 90001 true true

/-! ## Increases, pre-emption, reductions -/

#guard authorisedCapitalValid [5, 5, 3] && !authorisedCapitalValid [5, 6]
-- 30 000 new shares; a holder of 333 of 1 000 shares is offered 9 990.
#guard preEmptiveEntitlement 30000 333 1000 == 9990
#guard preEmptiveEntitlement 1000 1 3 == 333
-- Offer published Monday 1 March 2027: closing on 15 March is fine, on 14 March is too short.
#guard preEmptionPeriodOk ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩
#guard !preEmptionPeriodOk ⟨2027, 3, 1⟩ ⟨2027, 3, 14⟩
#guard preEmptionRestrictionValid true false true true false
#guard !preEmptionRestrictionValid false true true true false
#guard !preEmptionRestrictionValid true false false true false
-- Art. 83: 66 of 100 votes fail, 67 pass; simple majority with half the capital represented.
#guard !art83Majority 66 100 100 200 false && art83Majority 67 100 100 200 false
#guard art83Majority 51 100 100 200 true && !art83Majority 51 100 99 200 true
#guard creditorProtected ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ ⟨2027, 1, 1⟩ false
#guard !creditorProtected ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ false
#guard !creditorProtected ⟨2026, 7, 1⟩ ⟨2026, 6, 1⟩ ⟨2027, 1, 1⟩ false
#guard art76Available 10000 100000 && !art76Available 10001 100000
#guard reductionValid 0 25000 false && !reductionValid 0 20000 false && reductionValid 0 0 true

/-! ## Domestic mergers and divisions -/

#guard cashPaymentWithinTenPercent 10000 100000 && !cashPaymentWithinTenPercent 10001 100000
-- Meeting Monday 15 March 2027: publication by 15 February.
#guard domesticDisclosureOk ⟨2027, 2, 15⟩ ⟨2027, 2, 10⟩ ⟨2027, 3, 15⟩
#guard !domesticDisclosureOk ⟨2027, 2, 16⟩ ⟨2027, 2, 10⟩ ⟨2027, 3, 15⟩
-- A meeting on 31 March: 28 February (2027 is not a leap year) is the last possible day.
#guard atLeastMonthsBefore 1 ⟨2027, 2, 28⟩ ⟨2027, 3, 31⟩
#guard !atLeastMonthsBefore 1 ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩
#guard minorityThresholdValid 5 && !minorityThresholdValid 6
#guard acquiringMeetingDispensed true true false && !acquiringMeetingDispensed true true true
-- Year end 31 December 2025, draft terms 15 July 2026: a statement dated 1 April 2026 or later.
#guard accountingStatementNeeded ⟨2025, 12, 31⟩ ⟨2026, 7, 15⟩
#guard !accountingStatementNeeded ⟨2025, 12, 31⟩ ⟨2026, 6, 30⟩
#guard firstDayThirdMonthBefore ⟨2026, 7, 15⟩ == ⟨2026, 4, 1⟩
#guard firstDayThirdMonthBefore ⟨2026, 2, 10⟩ == ⟨2025, 11, 1⟩
#guard accountingStatementDateOk ⟨2026, 4, 1⟩ ⟨2026, 7, 15⟩
#guard !accountingStatementDateOk ⟨2026, 3, 31⟩ ⟨2026, 7, 15⟩
-- Merger effective Wednesday 30 June 2027: nullity proceedings by Thursday 30 December 2027.
#guard nullityDeadline [] ⟨2027, 6, 30⟩ == (⟨2027, 12, 30⟩ : Date).toDays
#guard mergerProcedure 100 100 == .wholly_owned
#guard mergerProcedure 90 100 == .ninetyPercent
#guard mergerProcedure 89 100 == .full

/-! ## Cross-border operations -/

#guard (⟨false, false, false, false⟩ : Situation).inScope true
#guard !(⟨false, false, true, false⟩ : Situation).inScope false
#guard !(⟨true, false, false, false⟩ : Situation).inScope false
#guard (⟨false, false, false, true⟩ : Situation).inScope false
#guard !(⟨false, false, false, true⟩ : Situation).inScope true

/-- A cross-border conversion from Luxembourg to Ireland with a meeting on Monday 15 March
    2027. -/
def conv : Timeline := ⟨⟨2027, 2, 15⟩, ⟨2027, 2, 1⟩, ⟨2027, 2, 12⟩, ⟨2027, 3, 15⟩⟩

#guard conv.ok false false
-- Management report one day late (2 February, less than six weeks before).
#guard !({ conv with managementReport := ⟨2027, 2, 2⟩ } : Timeline).ok false false
-- ... unless no report is required (members waived, no employees).
#guard ({ conv with managementReport := ⟨2027, 2, 2⟩ } : Timeline).ok false true
-- Expert report on 16 February is late, unless all members waived it.
#guard !({ conv with expertReport := ⟨2027, 2, 16⟩ } : Timeline).ok false false
#guard ({ conv with expertReport := ⟨2027, 2, 16⟩ } : Timeline).ok true false
-- Comments: Monday 8 March is the last day, Tuesday 9 March is late.
#guard commentInTime [] ⟨2027, 3, 8⟩ ⟨2027, 3, 15⟩
#guard !commentInTime [] ⟨2027, 3, 9⟩ ⟨2027, 3, 15⟩

/-- National cross-border merger threshold of three quarters. -/
def mergerT : Threshold := ⟨3, 4⟩

#guard (⟨2, 3⟩ : Threshold).valid .conversion mergerT
#guard (⟨3, 4⟩ : Threshold).valid .division mergerT
#guard !(⟨1, 2⟩ : Threshold).valid .conversion mergerT
#guard !(⟨9, 10⟩ : Threshold).valid .conversion mergerT
#guard (⟨9, 10⟩ : Threshold).valid .conversion ⟨9, 10⟩
#guard !(⟨19, 20⟩ : Threshold).valid .conversion ⟨19, 20⟩
#guard (⟨3, 4⟩ : Threshold).valid .merger mergerT
#guard (⟨3, 4⟩ : Threshold).approves 75 100 && !(⟨3, 4⟩ : Threshold).approves 74 100
example : (⟨2, 3⟩ : Threshold).approves 90 100 = true :=
  ninety_percent_always_approves _ mergerT .conversion (by decide) (by decide) (by decide)
example : (⟨3, 4⟩ : Threshold).approves 66 100 = false :=
  below_two_thirds_always_rejects _ mergerT .division (by decide) (by decide) (by decide)

-- Exit: meeting 15 March 2027, the national period may end at the latest on 15 April.
#guard exitDeclarationPeriodValid [] ⟨2027, 3, 15⟩ (⟨2027, 4, 15⟩ : Date).toDays
#guard !exitDeclarationPeriodValid [] ⟨2027, 3, 15⟩ (⟨2027, 4, 16⟩ : Date).toDays
-- Conversion effective Thursday 1 July 2027: compensation by Wednesday 1 September 2027.
#guard compensationDeadline [] ⟨2027, 7, 1⟩ == (⟨2027, 9, 1⟩ : Date).toDays
-- Creditors: disclosure 15 February 2027, three months end Saturday 15 May, so Monday 17 May.
#guard creditorApplicationDeadline [] ⟨2027, 2, 15⟩ == (⟨2027, 5, 17⟩ : Date).toDays
#guard protectedCreditor ⟨2026, 11, 1⟩ ⟨2028, 1, 1⟩ ⟨2027, 2, 15⟩
#guard !protectedCreditor ⟨2027, 2, 20⟩ ⟨2028, 1, 1⟩ ⟨2027, 2, 15⟩
#guard !protectedCreditor ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 15⟩
#guard solvencyDeclarationDateOk ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩
#guard !solvencyDeclarationDateOk ⟨2027, 1, 14⟩ ⟨2027, 2, 15⟩
#guard departureForumDeadline [] ⟨2027, 7, 1⟩ == (⟨2029, 7, 2⟩ : Date).toDays
-- Certificate: documents received Monday 22 March 2027; 22 June, or 22 September if extended.
#guard certificateDeadline [] ⟨2027, 3, 22⟩ false == (⟨2027, 6, 22⟩ : Date).toDays
#guard certificateDeadline [] ⟨2027, 3, 22⟩ true == (⟨2027, 9, 22⟩ : Date).toDays

/-! ### Employee participation -/

-- German one-third participation starts above 500 employees: four fifths is 400.
#guard negotiationsRequired 400 500 true true
#guard !negotiationsRequired 399 500 true true
#guard negotiationsRequired 10 500 false true
#guard negotiationsRequired 10 500 true false
-- Special negotiating body of 12 members for 3 000 employees.
#guard snbOptOut .conversion 8 12 2000 3000 1
#guard !snbOptOut .merger 8 12 2000 3000 1
#guard snbOptOut .merger 8 12 2000 3000 2
#guard !snbOptOut .division 7 12 2000 3000 3
#guard !snbOptOut .division 8 12 1999 3000 3
-- Half the board before: a limitation to a third (4 of 12) is lawful, to a quarter is not.
#guard boardLimitationValid 6 12 4 12 && !boardLimitationValid 6 12 3 12
#guard boardLimitationValid 2 12 1 12
#guard mergerStandardRulesThreshold 34 100 && !mergerStandardRulesThreshold 33 100
#guard participationProtectionEnd [] ⟨2027, 7, 1⟩ == (⟨2031, 7, 1⟩ : Date).toDays
#guard jointLiability 1000000 300000 == 300000 && jointLiability 50000 300000 == 50000
#guard mayBeDeclaredNull .merger false && !mayBeDeclaredNull .conversion true

/-! ## Directive 2009/102 -/

#guard memberStates.length == 27
#guard (⟨"DE", "Gesellschaft mit beschränkter Haftung", 1⟩ : SMC).singleMember
#guard !(⟨"DE", "Aktiengesellschaft", 1⟩ : SMC).covered
#guard (⟨"AT", "Aktiengesellschaft", 1⟩ : SMC).singleMember
#guard !(⟨"FR", "société à responsabilité limitée", 2⟩ : SMC).singleMember
#guard !mustAllowSingleMember true true && mustAllowSingleMember true false
#guard (⟨true, false, false⟩ : SoleMemberDisclosure).ok ⟨2026, 12, 10⟩
#guard !(⟨true, false, false⟩ : SoleMemberDisclosure).ok ⟨2028, 8, 1⟩
#guard (⟨true, false, true⟩ : SoleMemberDisclosure).ok ⟨2028, 8, 1⟩
#guard soleMemberDecisionValid true true && !soleMemberDecisionValid true false
#guard soleMemberContractFormOk false true true && !soleMemberContractFormOk false true false

end EuLaw.Company.CompanyLawTests
