import EuLawLean.Statistics.NationalAccounts

/-!
# Tests: national accounts, EDP, FISIM, taxes, HICP and PPP

Realistic transmission dates for 2025 to 2028 and worked examples of the formulas.
-/

namespace EuLaw.Statistics.NationalAccounts.Tests

open EuLaw.Time EuLaw.Statistics.NationalAccounts

/-! ## ESA 2010 transmission programme (Regulation 549/2013, Annex B) -/

section
open ESA2010

/- Quarterly main aggregates for 2026Q3: due 30 November 2026, fallback 30 December 2026. -/
#guard (Deadline.months 2).due [] (.quarter 2026 3) == ⟨2026, 11, 30⟩
#guard Table.t1Q.fallback == some (.months 3)
#guard (Deadline.months 3).due [] (.quarter 2026 3) == ⟨2026, 12, 30⟩
/- Annual main aggregates for 2025: 28 February 2026, then 30 September 2026. -/
#guard (Table.t1A.deadlines.map (·.due [] (.year 2025))) == [⟨2026, 2, 28⟩, ⟨2026, 9, 30⟩]
/- Financial accounts 2025 (table 6): 30 April 2026 and 30 September 2026 (formerly only the
   second). -/
#guard (Table.t6.deadlines.map (·.due [] (.year 2025))) == [⟨2026, 4, 30⟩, ⟨2026, 9, 30⟩]
/- Quarterly sector accounts 2026Q3 (table 801): 85 days, 24 December 2026. -/
#guard (Deadline.days 85).due [] (.quarter 2026 3) == ⟨2026, 12, 24⟩
/- Table 801SA: three working days later; with 25 December as a holiday, 30 December. -/
#guard (Deadline.daysThenWorking 85 3).due [] (.quarter 2026 3) == ⟨2026, 12, 29⟩
#guard (Deadline.daysThenWorking 85 3).due [⟨2026, 12, 25⟩] (.quarter 2026 3) == ⟨2026, 12, 30⟩
/- Table 28A for 2025: 10 April 2026 and 10 October 2026. -/
#guard (Table.t28A.deadlines.map (·.due [] (.year 2025))) == [⟨2026, 4, 10⟩, ⟨2026, 10, 10⟩]
/- Table 28A for 2027 (2028 is a leap year): 9 April 2028. -/
#guard (Deadline.days 100).due [] (.year 2027) == ⟨2028, 4, 9⟩
/- Supply and use tables for 2023: 31 December 2026. -/
#guard (Deadline.months 36).due [] (.year 2023) == ⟨2026, 12, 31⟩

/- Coverage of the series. -/
#guard Table.t1Q.covers (.quarter 1995 1)
#guard !Table.t1Q.covers (.quarter 1994 4)
#guard !Table.t1Q.covers (.year 2025)
#guard Table.t25.covers (.quarter 2002 1)
#guard !Table.t25.covers (.quarter 2001 4)
#guard Table.t17.covers (.year 2025)
#guard !Table.t17.covers (.year 2026)
#guard Table.t29.covers (.year 2027)
#guard !Table.t29.covers (.year 2026)
#guard !Table.t1F.covers (.quarter 2026 3)
#guard t28AYears 2026 == [2022, 2023, 2024, 2025]

/- Old and new programme. -/
#guard deadlinesOn .t11 ⟨2024, 8, 31⟩ == [.months 12]
#guard deadlinesOn .t11 ⟨2024, 9, 1⟩ == [.months 11]
#guard deadlinesOn .t28A ⟨2024, 8, 31⟩ == []
#guard oldT801NonEuro == .months 3
#guard !structuralMetadataOwed .t1A ⟨2025, 8, 31⟩
#guard structuralMetadataOwed .t1A ⟨2025, 9, 1⟩
#guard structuralMetadataOwed .t27 ⟨2024, 9, 1⟩

/- Regional exemptions: a single NUTS 3 unit exempts from table 10; a single NUTS 2 unit
   from table 13. -/
#guard regionalExempt .t10 1 1
#guard regionalExempt .t13 1 6
#guard !regionalExempt .t10 1 6
#guard !regionalExempt .t13 8 30

#guard quarterlyConsistent 100 110 120 130 460
#guard !quarterlyConsistent 100 110 120 130 461

/- ESA version (Arts. 5 and 10). -/
#guard statisticalVersion ⟨2014, 8, 31⟩ == .esa95
#guard statisticalVersion ⟨2014, 9, 1⟩ == .esa2010
#guard ownResourcesVersion ⟨2015, 6, 1⟩ false == .esa95
#guard ownResourcesVersion ⟨2015, 6, 1⟩ true == .esa2010
#guard ownResourcesVersion ⟨2026, 12, 10⟩ false == .esa2010

/- Derogations (Art. 6) and cycles (Arts. 7, 12). -/
#guard derogationLawful ⟨2023, 7, 20⟩ ⟨2027, 8, 31⟩
#guard !derogationLawful ⟨2023, 8, 1⟩ ⟨2025, 8, 31⟩
#guard !derogationLawful ⟨2023, 7, 20⟩ ⟨2027, 12, 31⟩
#guard delegationPeriodStart 3 == ⟨2028, 7, 16⟩
#guard isReviewYear 2028
#guard !isReviewYear 2026

end

/-! ## Excessive deficit procedure (Regulation 479/2009) -/

section
open EDP

#guard Round.april.lastDay 2027 == ⟨2027, 3, 31⟩
#guard actualYears 2027 == [2026, 2025, 2024, 2023]
/- Eurostat publishes by 22 April and 22 October. -/
#guard Date.ofDays (publicationLimit 2027 .april) == ⟨2027, 4, 22⟩
#guard Date.ofDays (publicationLimit 2026 .october) == ⟨2026, 10, 22⟩
#guard budgetYearReports 2027 true == [2026, 2025]
#guard budgetYearReports 2027 false == []

/- Publication on Wednesday 22 April 2026: communication by Friday 17 April 2026 (three working
   days: 21, 20, 17 April). -/
#guard Date.ofDays (latestCommunication [] (Date.toDays ⟨2026, 4, 22⟩)) == ⟨2026, 4, 17⟩
/- Easter Monday 6 April 2026 is skipped for a publication on 8 April 2026. -/
#guard Date.ofDays (latestCommunication [⟨2026, 4, 6⟩, ⟨2026, 4, 3⟩] (Date.toDays ⟨2026, 4, 8⟩))
  == ⟨2026, 4, 1⟩

/- Government debt: bonds 900, loans 300, trade credits 50 (excluded), bonds held by the social
   security fund 100 (consolidated), an inflation-linked bond 200 with 12 accrued uplift. -/
def liabilities : List Liability :=
  [{ instrument := .debtSecurities, faceValue := 900 },
   { instrument := .loans, faceValue := 300 },
   { instrument := .otherPayables, faceValue := 50 },
   { instrument := .debtSecurities, faceValue := 100, heldByGovernment := true },
   { instrument := .debtSecurities, faceValue := 200, indexChange := 12 }]

#guard debt liabilities == 1412
#guard conversion .foreignSwappedToNational == .contract
#guard conversion .foreign == .marketYearEnd

/- Reference values: deficit 3.4 % of GDP exceeds, 3.0 % does not; debt 59 % does not. -/
#guard deficitExceeds 34 1000
#guard !deficitExceeds 30 1000
#guard !debtExceeds 590 1000
/- A revision of the deficit from 2.9 % to 3.1 % must be documented; from 2.5 % to 2.8 % not
   under Art. 6(2). -/
#guard mustDocument ⟨29, 590, 1000⟩ ⟨31, 590, 1000⟩
#guard !mustDocument ⟨25, 590, 1000⟩ ⟨28, 590, 1000⟩
/- A debt revision from 61 % to 59 % also. -/
#guard mustDocument ⟨20, 610, 1000⟩ ⟨20, 590, 1000⟩

/- Methodological visits. -/
def calm : QualityRecord :=
  { unexplainedRevisions := false, missingInformation := false, unilateralChange := false,
    reservations := [true, false, true], unexplainedStockFlow := false }
#guard !calm.significantRisk
#guard ({ calm with reservations := [false, true, true] } : QualityRecord).significantRisk
#guard ({ calm with unexplainedStockFlow := true } : QualityRecord).significantRisk

end

/-! ## FISIM (Regulation 448/98, ESA 2010 chapter 14) -/

section
open FISIM

/- Interbank rate 3 % (interest 3 on stock 100). Households: loans 1 000 at 60 interest,
   deposits 800 at 8 interest. FISIM on loans 30, on deposits 16. -/
def r3 : Rate := ⟨3, 100⟩
#guard onLoans r3 60 1000 == 30 * 100
#guard onDeposits r3 800 8 == 16 * 100
#guard sector r3 60 1000 800 8 == 46 * 100
/- With loans equal to deposits the reference rate does not matter. -/
#guard sector r3 60 1000 1000 8 == sector ⟨5, 100⟩ 60 1000 1000 8
#guard !Producer.centralBank.producesFISIM
#guard HouseholdUse.finalConsumption.isFinal
#guard !HouseholdUse.ownersOfDwellings.isFinal

end

/-! ## Taxes (Regulation 2516/2000) -/

section
open Taxes

/- Assessed taxes 10 000, 2.5 % never collected. -/
#guard neverCollected 10000 25 == 250
#guard recorded .netOfCoefficient 10000 25 == 9750
#guard netLendingImpact .grossWithCapitalTransfer 10000 25 == 9750
#guard timeAdjust 30 [(100, 5), (130, 7)] == [(70, 5), (100, 7)]
#guard entryIntoForce == ⟨2000, 12, 7⟩
#guard transitionalLimit == ⟨2002, 12, 7⟩
#guard methodsDescriptionDue 1999 == none

end

/-! ## HICP (Regulation 2016/792) -/

section
open HICP

#guard monthlyDue 2026 11 == ⟨2026, 12, 15⟩
#guard monthlyDue 2027 1 == ⟨2027, 2, 20⟩
#guard quarterlyDue 2026 3 == ⟨2026, 12, 24⟩
#guard flashDue 2026 12 == ⟨2026, 12, 30⟩
#guard flashDue 2028 2 == ⟨2028, 2, 28⟩
#guard weightsDue 2027 .hicp == ⟨2027, 2, 13⟩
#guard weightsDue 2027 .hpi == ⟨2027, 6, 15⟩

#guard significant .allItems 11
#guard !significant .allItems 10
#guard !significant .subclass 55
#guard notifyBy ⟨2027, 1, 1⟩ == ⟨2026, 10, 1⟩
#guard notifyBy ⟨2027, 5, 31⟩ == ⟨2027, 2, 28⟩
#guard comparable .hicp 10
#guard !comparable .hicp 11
#guard comparable .hpi 90
#guard notRequired .hicp 9 10000
#guard !notRequired .hicp 10 10000
#guard notRequired .ooh 99 10000

/- Index reference years: 2015 for 2016 to 2025, 2025 from January 2026, 2035 from 2036. -/
#guard indexReferenceYear 2025 == 2015
#guard indexReferenceYear 2026 == 2025
#guard indexReferenceYear 2035 == 2025
#guard indexReferenceYear 2036 == 2035
#guard priceReference .hicp 2027 == .month 2026 12
#guard priceReference .hpi 2027 == .quarter 2026 4

/- Laspeyres-type: weights 600 and 400, relatives 102.0 and 105.0 (in tenths): 103.2. -/
#guard laspeyresNum [(600, 1020), (400, 1050)] == 1032 * laspeyresDen [(600, 1020), (400, 1050)]

#guard divisions.length == 13
#guard covered true true
#guard !covered true false
#guard !governedBy2016Regulation 2016
#guard isPilotReportYear 2025
#guard delegationPeriodStart 2 == ⟨2026, 6, 13⟩

end

/-! ## PPP (Regulation 1445/2007) -/

section
open PPP

#guard finalPublicationLimit 2024 == ⟨2027, 12, 31⟩
#guard dataCutoffMonth 2027 12 == 2027 * 12 + 8
#guard spatialFactorsUsable 2020 2026
#guard !spatialFactorsUsable 2019 2026
#guard workProgrammeDue 2027 == ⟨2026, 11, 30⟩
#guard correctionPublished 50 2
#guard !correctionPublished 49 2
#guard !correctionPublished 80 4
#guard !revisionRequiresCorrection 34
#guard generalRevision 101
#guard maxContribution 1000000 == 700000
#guard basicHeadings == 269

/- Three countries with log Laspeyres parities; EKS of Fisher parities is transitive. -/
def L : Nat → Nat → Int
  | 0, 1 => 10 | 1, 0 => -12 | 0, 2 => 30 | 2, 0 => -26 | 1, 2 => 15 | 2, 1 => -21 | _, _ => 0

#guard eks (fisher L) 3 0 2 == eks (fisher L) 3 0 1 + eks (fisher L) 3 1 2
/- The bilateral Fisher parities themselves are not transitive here. -/
#guard fisher L 0 2 != fisher L 0 1 + fisher L 1 2

end

end EuLaw.Statistics.NationalAccounts.Tests
