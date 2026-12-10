import EuLawLean.Tax.ATAD

/-!
# ATAD and DRM Directive: worked examples

Amounts in euros.
-/

namespace EuLaw.Tax.ATADTests

open EuLaw.Time EuLaw.Tax.ATAD

/-! ## Interest limitation (Art. 4) -/

/- Borrowing costs 12m, interest revenues 2m: exceeding borrowing costs 10m. -/
#guard exceedingBorrowingCosts 12000000 2000000 == 10000000
/- Net interest income: no exceeding borrowing costs. -/
#guard exceedingBorrowingCosts 1000000 3000000 == 0
/- Taxable income 10m after a 10m interest charge, depreciation 5m: EBITDA 25m. -/
#guard ebitda 10000000 10000000 5000000 == 25000000
/- A tax loss larger than the add-backs gives EBITDA 0. -/
#guard ebitda (-20000000) 10000000 5000000 == 0

def corp : Taxpayer := { ebc := 10000000, ebitda := 25000000 }

/- Minimum rule: 30 % of 25m = 7.5m deductible, 2.5m carried forward. -/
#guard deductible {} corp == 7500000
#guard nonDeductible {} corp == 2500000
/- The 3m de minimis does not help when 30 % of EBITDA is higher. -/
#guard deductible { deMinimis := 3000000 } corp == 7500000
/- Loss-making company with 2m costs: fully deductible under the de minimis. -/
#guard deductible { deMinimis := 3000000 } { ebc := 2000000, ebitda := 0 } == 2000000
#guard deductible {} { ebc := 2000000, ebitda := 0 } == 0
/- A de minimis above EUR 3m is not allowed by the Directive. -/
#guard !decide (Options.Valid { deMinimis := 5000000 })
/- Standalone entity: full deduction if the Member State opted. -/
#guard deductible { standalone := true } { corp with standalone := true } == 10000000
/- Excluded financial undertaking. -/
#guard deductible { excludeFinancial := true } { corp with financialUndertaking := true } == 10000000

/- Grandfathered loan: 4m of costs on a 2015 loan stay outside the limit if opted. -/
def legacy : Taxpayer := { ebc := 6000000, grandfatheredEBC := 4000000, ebitda := 20000000 }
#guard deductible { grandfathering := true } legacy == 6000000 + 4000000
#guard deductible {} legacy == 6000000
#guard grandfathered ⟨2015, 3, 1⟩ false
#guard !grandfathered ⟨2016, 6, 17⟩ false
#guard !grandfathered ⟨2015, 3, 1⟩ true

/- Equity escape: taxpayer equity ratio 28 %, group 30 %: within the 2 point tolerance. -/
def grp : GroupData :=
  { taxpayerEquity := 28, taxpayerAssets := 100, groupEquity := 30, groupAssets := 100,
    groupThirdPartyEBC := 40, groupEBITDA := 100 }
#guard equityTest grp
#guard !equityTest { grp with taxpayerEquity := 27 }
#guard deductible { equityEscape := true } { corp with group := some grp } == 10000000
#guard deductible { equityEscape := true } { corp with group := some { grp with taxpayerEquity := 27 } }
  == 7500000

/- Group ratio rule: group ratio 40 %, applied to EBITDA 25m = 10m, above 30 %. -/
#guard groupRatioCap grp 25000000 == 10000000
#guard deductible { groupRatio := true } { corp with group := some grp } == 10000000
/- A group ratio below 30 % never lowers the limit. -/
#guard deductible { groupRatio := true }
  { corp with group := some { grp with groupThirdPartyEBC := 10 } } == 7500000

/-! ### Carry forward (Art. 4(6)) -/

/- Three years: (new EBC, limit). Year 1 excess 4m, year 2 spare capacity 3m, year 3 excess. -/
def years : List (Nat × Nat) := [(10, 6), (2, 9), (10, 7)]

/- Regime (a): carried costs only. Year 2 deducts 2 + 4 = 6; year 3: 10 against 7. -/
#guard (carryRun 0 {} years).1 == [6, 6, 7]
#guard (carryRun 0 {} years).2.carriedEBC == 3
/- Regime (c): the 3 of unused capacity of year 2 is used in year 3: 10 deducted. -/
#guard (carryRun 5 {} years).1 == [6, 6, 10]
#guard (carryRun 5 {} years).2.carriedEBC == 0
/- Unused capacity expires after five years. -/
#guard (carryRun 5 {} [(0, 1), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0)]).2.capacities.sum == 0
#guard (carryRun 5 {} [(0, 1), (0, 0), (0, 0), (0, 0), (0, 0)]).2.capacities.sum == 1
/- Oldest capacity is used first. -/
#guard consumeOldest 3 [5, 2] == [4, 0]

/-! ## Exit taxation (Art. 5) -/

/- Assets worth 10m with a tax value of 3m: exit tax base 7m. -/
#guard exitTaxBase 10000000 3000000 == 7000000
#guard exitTaxBase 3000000 10000000 == 0
/- Tax 1 000 003 in five instalments: 200 000 four times, 200 003 last. -/
#guard (List.range 5).map (instalment 1000003) == [200000, 200000, 200000, 200000, 200003]
#guard deferralRight .memberState
#guard deferralRight (.eea true)
#guard !deferralRight (.eea false)
#guard !deferralRight .thirdCountry
#guard !deferralRight .memberState (estonianPE := true)
#guard discontinues .disposal
#guard !discontinues (.assetsToThirdCountry (.eea true))
#guard discontinues (.residenceToThirdCountry .thirdCountry)
#guard !discontinues (.defaultOnInstalment 6 12)
#guard discontinues (.defaultOnInstalment 13 24)
/- After two instalments paid on a 1m tax, 600 000 becomes immediately recoverable. -/
#guard recoverable 1000000 2 == 600000
#guard temporaryExempt true 12
#guard !temporaryExempt true 13

/-! ## GAAR (Art. 6) -/

#guard ignored ⟨true, true, false⟩
#guard !ignored ⟨true, true, true⟩
#guard !ignored ⟨true, false, false⟩

/-! ## CFC (Arts. 7, 8) -/

/- Domestic rate 25 % on 1m: hypothetical tax 250 000. Foreign tax 100 000 (10 %): low taxed;
    125 000 (12.5 %): exactly half, not low taxed. -/
#guard lowTaxTest 100000 250000
#guard !lowTaxTest 125000 250000

def sub : Entity :=
  { participation := ⟨10000, 10000, 10000⟩, actualTax := 50000, hypotheticalTax := 250000,
    location := .thirdCountry, substance := false,
    passive := { interest := 600000, royalties := 200000 }, totalIncome := 1000000,
    nonGenuineIncome := 300000, accountingProfits := 1000000, nonTradingIncome := 800000,
    operatingCosts := 2000000 }

#guard isCFC sub
/- Model A: 800 000 of passive income included. -/
#guard inclusion (.categorical false false) sub == 800000
/- 60 % participation: 480 000. -/
#guard inclusion (.categorical false false) { sub with participation := ⟨6000, 6000, 6000⟩ } == 480000
/- Substance in a third country: carve-out only if the Member State extends it. -/
#guard inclusion (.categorical false false) { sub with substance := true } == 800000
#guard inclusion (.categorical true false) { sub with substance := true } == 0
/- EU subsidiary with substance: never included (Cadbury Schweppes). -/
#guard inclusion (.categorical false false) { sub with substance := true, location := .euEea } == 0
/- One-third option: passive income 300 000 of 1m total. -/
#guard inclusion (.categorical false true) { sub with passive := { interest := 300000 } } == 0
/- Model B: non-genuine income 300 000; the 10 % margin exclusion does not apply here. -/
#guard inclusion (.nonGenuine true true) sub == 300000
#guard inclusion (.nonGenuine true false) { sub with accountingProfits := 700000, nonTradingIncome := 70000 } == 0
#guard inclusion (.nonGenuine false true) { sub with accountingProfits := 150000 } == 0
/- Loss year: nothing included. -/
#guard inclusion (.categorical false false) { sub with isLoss := true } == 0
/- 50 % participation: no control. -/
#guard !isCFC { sub with participation := ⟨5000, 5000, 5000⟩ }
#guard taxableDistribution 1000000 800000 == 200000

/-! ## Hybrid mismatches (Arts. 2(9), 9, 9a, 9b) -/

#guard associationThreshold .financialInstrument == 2500
#guard associationThreshold .paymentToHybrid == 5000
/- 30 % holding: in scope for a hybrid financial instrument, not for a hybrid entity payment. -/
#guard inScope .financialInstrument { participation := 3000 }
#guard !inScope .paymentToHybrid { participation := 3000 }
#guard inScope .paymentToHybrid { participation := 3000, structuredArrangement := true }
/- Payer year ends 31 December 2025; payee year starting 1 December 2026 is within 12 months. -/
#guard includedInReasonableTime ⟨2025, 12, 31⟩ ⟨2026, 12, 1⟩
#guard !includedInReasonableTime ⟨2025, 12, 31⟩ ⟨2027, 1, 1⟩
/- Double deduction: the investor Member State denies first. -/
#guard response .doubleDeduction true true == .denyInvestor
#guard response .doubleDeduction false true == .denyPayer
/- Deduction without inclusion paid from a third country to a Member State: inclusion. -/
#guard response .financialInstrument false true == .includePayee
/- Unless excluded under Art. 9(4)(a) for a payment to a hybrid entity. -/
#guard response .paymentToHybrid false true (secondaryExcluded := true) == .none
#guard response .financialInstrument false true (secondaryExcluded := true) == .includePayee
#guard deniedDoubleDeduction 1000 400 == 600
#guard !reverseHybrid ⟨2021, 12, 31⟩ 6000 true false
#guard reverseHybrid ⟨2022, 1, 1⟩ 6000 true false
#guard !reverseHybrid ⟨2022, 1, 1⟩ 6000 true true
#guard !reverseHybrid ⟨2022, 1, 1⟩ 4999 true false

/-! ## Application dates (Art. 11) -/

#guard applies .interestLimitation ⟨2019, 1, 1⟩
#guard !applies .interestLimitation ⟨2023, 6, 1⟩ (art11_6 := true)
#guard !applies .exitTax ⟨2019, 12, 31⟩
#guard applies .hybrid ⟨2020, 1, 1⟩
#guard !applies .reverseHybrid ⟨2021, 6, 1⟩

end EuLaw.Tax.ATADTests

namespace EuLaw.Tax.DRMTests

open EuLaw.Time EuLaw.Tax.DRM

/-! ## Complaint (Arts. 3, 5) -/

/- Assessment notified 15 March 2024: complaint until 15 March 2027. -/
#guard complaintDeadline ⟨2024, 3, 15⟩ == ⟨2027, 3, 15⟩
/- Notified 29 February 2024: three years later is 28 February 2027. -/
#guard complaintDeadline ⟨2024, 2, 29⟩ == ⟨2027, 2, 28⟩
#guard acknowledgementDeadline ⟨2026, 1, 10⟩ == ⟨2026, 3, 10⟩
/- Information received after the complaint: 6 months run from the information. -/
#guard acceptanceDeadline ⟨2026, 1, 10⟩ (some ⟨2026, 4, 20⟩) == ⟨2026, 10, 20⟩
#guard acceptanceDeadline ⟨2026, 1, 10⟩ none == ⟨2026, 7, 10⟩
/- Domestic appeal ended 1 September 2026: periods restart from then (Art. 16(3)). -/
#guard effectiveStart ⟨2026, 1, 10⟩ (some ⟨2026, 9, 1⟩) == ⟨2026, 9, 1⟩

def late : Complaint := ⟨⟨2022, 1, 10⟩, ⟨2025, 2, 1⟩, true, true⟩
#guard rejectable late
#guard !rejectable { late with submitted := ⟨2025, 1, 10⟩ }
/- Silence is acceptance; an unfounded rejection does not stand. -/
#guard effectiveDecision late .silent
#guard !effectiveDecision late .rejected
#guard effectiveDecision { late with submitted := ⟨2024, 1, 1⟩ } .rejected

/-! ## MAP and Advisory Commission (Arts. 4, 6, 7, 14, 15) -/

#guard mapDeadline ⟨2026, 7, 10⟩ == ⟨2028, 7, 10⟩
#guard mapDeadline ⟨2026, 7, 10⟩ 12 == ⟨2029, 7, 10⟩
/- An extension beyond one year is capped. -/
#guard mapDeadline ⟨2026, 7, 10⟩ 18 == ⟨2029, 7, 10⟩
#guard route [true, true] == .map
#guard route [false, false] == .appealOnly
#guard advisoryAvailable .map true false false
#guard !advisoryAvailable .map false false false
#guard !advisoryAvailable .appealOnly true false false
#guard !advisoryAvailable .advisoryOnAcceptance false true false
#guard advisoryRequestDeadline ⟨2028, 7, 10⟩ == ⟨2028, 8, 29⟩
#guard setUpDeadline ⟨2028, 8, 29⟩ == ⟨2028, 12, 27⟩
#guard courtReferralWindow ⟨2028, 8, 29⟩ == (⟨2028, 12, 28⟩, ⟨2029, 1, 26⟩)
#guard opinionDeadline ⟨2028, 12, 27⟩ false == ⟨2029, 6, 27⟩
#guard opinionDeadline ⟨2028, 12, 27⟩ true == ⟨2029, 9, 27⟩
#guard finalDecisionDeadline ⟨2029, 9, 27⟩ == ⟨2030, 3, 27⟩
#guard compositionValid 2 1 1
#guard !compositionValid 2 3 1
/- 5 members, 2 for, 2 against, 1 abstention: the chair decides. -/
#guard opinionAdopted 5 2 2 true
#guard !opinionAdopted 5 2 2 false
#guard opinionAdopted 5 3 2 false
#guard finalDecision "opinion" (some "agreed") == "agreed"
#guard maxFees 2 5 == 10000
#guard costShare 10001 2 false == 5000
#guard costShare 10000 2 true == 0

/-! ## Scope and time line -/

#guard singleAuthorityFiling true true true
#guard singleAuthorityFiling false false false
#guard !singleAuthorityFiling false false true
#guard inTemporalScope ⟨2019, 7, 1⟩ ⟨2018, 1, 1⟩ false
#guard !inTemporalScope ⟨2019, 6, 30⟩ ⟨2018, 1, 1⟩ false
#guard !inTemporalScope ⟨2020, 1, 1⟩ ⟨2017, 1, 1⟩ false
#guard inTemporalScope ⟨2020, 1, 1⟩ ⟨2017, 1, 1⟩ true

/- Complaint received 10 January 2026: in the worst case the final decision is due by
    27 March 2031, about five years and two and a half months later. -/
#guard worstCaseFinalDecision ⟨2026, 1, 10⟩ == ⟨2031, 3, 27⟩

end EuLaw.Tax.DRMTests
