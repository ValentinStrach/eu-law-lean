import EuLawLean.Statistics.AgriculturalAccounts

/-! # Regulation 138/2004. Examples and boundary cases -/

namespace EuLaw.Statistics.AgriculturalAccounts.Tests

open EuLaw.Institutions EuLaw.Time

#guard requiresEAA .unionAccounts
#guard requiresEAA .eurostatTransmission
#guard !requiresEAA .domesticOnly

/-- Annex I, point 1.43, tables 1-3. Use the published input totals, with an illustrative
    breakdown of the 100 of output. Producer total 96, product subsidies 7, product taxes 3. -/
private def exampleAccounts : Accounts where
  industry := {
    crops := ⟨50, 5, 2⟩
    animals := ⟨20, 2, 1⟩
    animalProducts := ⟨15, 0, 0⟩
    services := ⟨6, 0, 0⟩
    inseparable := ⟨5, 0, 0⟩ }
  intermediate := 50
  consumptionOfFixedCapital := 10
  compensation := 10
  otherTaxes := 5
  otherSubsidies := 10
  rents := 5
  interestPayable := 5
  companyInterestReceivable := 1

#guard exampleAccounts.industry.total Output.producer == 96
#guard exampleAccounts.industry.total Output.basic == 100
#guard exampleAccounts.grossValueAdded == 50
#guard exampleAccounts.netValueAdded == 40
#guard exampleAccounts.factorIncome == 45
#guard exampleAccounts.surplus == 35
#guard exampleAccounts.entrepreneurial == 26

-- A loss upstream cannot be truncated to zero. A disposal can also make item 35 negative.
private def deficit : Accounts := { exampleAccounts with intermediate := 110 }
#guard deficit.grossValueAdded == -10
#guard deficit.netValueAdded == -20
#guard deficit.factorIncome == -15
#guard deficit.surplus == -25
#guard deficit.entrepreneurial == -34
#guard deficit.netFormation (-5) 12 == -3
#guard { exampleAccounts with interestPayable := 31 }.entrepreneurial == 0
#guard { exampleAccounts with interestPayable := 32 }.entrepreneurial == -1

-- The two regions have identical output but different intermediate consumption.
#guard (exampleAccounts.grossValueAdded + deficit.grossValueAdded) == 200 - (50 + 110)
#guard annualWorkUnits 900 == some (900, 1800)
#guard annualWorkUnits 2000 1600 == some (1600, 1600)
#guard annualWorkUnits 0 0 == none

-- Art. 3(1)-(2). A regular programme month remains a month even over a weekend.
#guard firstNational == .month 2003 11
#guard firstRegionalYear == 2021
#guard firstRegionalDue == ⟨2023, 9, 30⟩
#guard ordinaryMonth .france 2020 .regional "18" == none
#guard ordinaryMonth .france 2021 .regional "18" == some (.month 2023 9)
#guard ordinaryMonth .france 2025 .firstEstimate "18" == some (.month 2025 11)
#guard ordinaryMonth .france 2025 .secondEstimate "31" == some (.month 2026 3)
#guard ordinaryMonth .france 2025 .national "34" == some (.month 2026 9)
#guard ordinaryMonth .france 2025 .regional "34" == some (.month 2027 9)
#guard classification 2027 ⟨2029, 9, 30⟩ == .rev2
#guard classification 2028 ⟨2029, 9, 30⟩ == .rev2_1

-- Annex II. Audit every marked column, including the three labour items in table 5.
#guard Column.national.items.length == 139
#guard Column.national.items.eraseDups.length == 139
#guard Column.firstEstimate.items.length == 78
#guard Column.firstEstimate.items == Column.secondEstimate.items
#guard Column.regional.items.length == 90
#guard Column.regional.items.all fun code =>
  (Column.regional.fields code).all fun field => field.1 == .current
#guard Column.firstEstimate.fields "01.1/2" == []
#guard Column.regional.fields "01.1/2" ==
  [(.current, .basic), (.current, .producer), (.current, .productSubsidies), (.current, .productTaxes)]
#guard (Column.national.fields "18").length == 8
#guard Column.firstEstimate.fields "19.06/1" == [(.current, .amount), (.previousYear, .amount)]
#guard Column.regional.fields "19.02/1" == []
#guard Column.national.fields "21.4" == [(.current, .amount), (.previousYear, .amount)]
#guard Column.secondEstimate.fields "23" == [(.current, .amount)]
#guard Column.firstEstimate.fields "32" == []
#guard Column.national.fields "33.2" == [(.current, .amount), (.previousYear, .amount)]
#guard Column.national.fields "35" == [(.current, .amount)]
#guard Column.regional.fields "38" == []
#guard Column.secondEstimate.fields "38.2" == [(.labour, .thousandAWU)]
#guard Column.national.fields "39" == []

-- Art. 4b and Decision 2023/570. Request deadline, two-year limit and absolute backstop.
#guard grantWithinLimits true true ⟨2022, 8, 21⟩ 24 ⟨2025, 9, 30⟩
#guard !grantWithinLimits true true ⟨2022, 8, 22⟩ 24 ⟨2025, 9, 30⟩
#guard !grantWithinLimits true true ⟨2022, 8, 21⟩ 25 ⟨2025, 9, 30⟩
#guard !grantWithinLimits true true ⟨2022, 8, 21⟩ 24 ⟨2025, 10, 1⟩
#guard !derogationApplies .poland 2021 "01" ⟨2023, 9, 29⟩
#guard derogationApplies .poland 2021 "01" ⟨2023, 9, 30⟩
#guard derogationApplies .slovenia 2022 "37" ⟨2025, 9, 29⟩
#guard !derogationApplies .slovenia 2022 "37" ⟨2025, 9, 30⟩
#guard ordinaryMonth .poland 2021 .national "01" == some (.month 2022 9)
#guard ordinaryMonth .italy 2022 .regional "20" == some (.month 2024 9)
#guard ordinaryMonth .italy 2022 .regional "21" == none
#guard ordinaryMonth .italy 2022 .regional "37" == none
#guard ordinaryMonth .spain 2022 .regional "36" == none
#guard ordinaryMonth .spain 2022 .regional "37" == some (.month 2024 9)
#guard coveredByGrant .spain "37.2"
#guard !derogationApplies .spain 2022 "37.2" ⟨2024, 9, 30⟩
#guard ordinaryMonth .poland 2023 .regional "21" == some (.month 2025 9)

-- Arts. 3a and 3b. A combined national and regional report is due every five years.
#guard disseminationTermsMet true 0
#guard !disseminationTermsMet true 1
#guard !disseminationTermsMet false 0
#guard missingCriteria [.relevance, .accuracy, .timeliness, .punctuality, .accessibility,
  .comparability, .coherence] == [.clarity]
#guard reportInOrder 0 2023 1 true true ⟨2025, 12, 31⟩
#guard !reportInOrder 0 2023 1 true true ⟨2026, 1, 1⟩
#guard !reportInOrder 1 2028 2 true true ⟨2030, 12, 31⟩
#guard reportInOrder 1 2028 1 true true ⟨2030, 12, 31⟩
#guard qualityCycle 2 == (2033, ⟨2035, 12, 31⟩)
#guard informationDuties true false false == (true, false)

-- Arts. 2(2), 3(3), 4, 4a and 5.
private def amendment : Amendment := ⟨true, false, false, true, true, false, false, false⟩
#guard amendment.methodAllowed
#guard !{ amendment with extraESSResources := true }.methodAllowed
#guard { amendment with extraESSResources := true }.variablesAllowed
#guard delegationTerm 0 == (⟨2014, 1, 10⟩, ⟨2018, 4, 10⟩, ⟨2018, 10, 10⟩)
#guard objectionEnd [] ⟨2026, 1, 12⟩ false false == ⟨2026, 3, 12⟩
#guard objectionEnd [] ⟨2026, 1, 12⟩ false true == ⟨2026, 5, 12⟩
#guard scrutinyCleared false true true false false
#guard !scrutinyCleared false true false false false
#guard !scrutinyCleared true false false true false
#guard essCommitteeOutcome (List.replicate 27 (1, .inFavour)) == .mustAdopt
#guard entryIntoForce == ⟨2004, 2, 25⟩

end EuLaw.Statistics.AgriculturalAccounts.Tests
