import EuLawLean.Fisheries.CatchStatistics

/-!
# Tests for Regulation (EC) No 218/2009 (nominal catch statistics, north-east Atlantic)

Realistic cases for `EuLaw.Fisheries.CatchStatistics`. Weights are in kilograms, conversion
factors in basis points; the factors and quantities are illustrative, not taken from a
particular Member State's data.
-/

namespace EuLaw.Fisheries.CatchStatistics.Tests

open EuLaw.Time EuLaw.Fisheries.CatchStatistics

-- Art. 1: scope (registration or flag, FAO area 27)
def frenchTrawler : Vessel := ⟨"FRA", "FRA", 27⟩
def danishInCECAF : Vessel := ⟨"DNK", "DNK", 34⟩
def mixedVessel : Vessel := ⟨"IRL", "ESP", 27⟩
#guard reportsFor "FRA" frenchTrawler
#guard !reportsFor "ESP" frenchTrawler
#guard !reportsFor "DNK" danishInCECAF
#guard reportsFor "IRL" mixedVessel && reportsFor "ESP" mixedVessel

-- Art. 1, second paragraph: what counts in the nominal catch
-- 12 t of gutted cod (factor 1.17), 3 t of cod discarded, 250 t of herring transhipped,
-- 5 t of farmed mussels, 1 t of sprat used as bait, 800 kg of flatfishes n.e.i.
def codLanded : Operation := ⟨.COD, .IVa, .landed, false, 12000, 11700⟩
def codDiscarded : Operation := ⟨.COD, .IVa, .discardedAtSea, false, 3000, 10000⟩
def herringTranshipped : Operation := ⟨.HER, .IVb, .transhippedAtSea, false, 250000, 10000⟩
def farmedMussels : Operation := ⟨.MUS, .VIIIc, .landed, true, 5000, 10000⟩
def spratBait : Operation := ⟨.SPR, .IVb, .usedAsBait, false, 1000, 10000⟩
def flatfish : Operation := ⟨.FLX, .IVa, .landed, false, 800, 10000⟩
def ops : List Operation :=
  [codLanded, codDiscarded, herringTranshipped, farmedMussels, spratBait, flatfish]
#guard codLanded.liveWeightKg == 14040
#guard nominalCatchKg ops .COD .IVa == 14040
#guard nominalCatchKg ops .HER .IVb == 250000
#guard nominalCatchKg ops .MUS .VIIIc == 0
#guard nominalCatchKg ops .SPR .IVb == 0
#guard nominalCatchKg ops .COD .IVb == 0

-- Art. 1 and Annex IV notes (b) to (d): rounding and special codes
#guard nearestTonne 14040 == 14
#guard nearestTonne 499 == 0 && nearestTonne 500 == 1
#guard nearestTonne 1499 == 1 && nearestTonne 1500 == 2
#guard catchField (some 14040) == .tonnes 14
#guard catchField (some 300) == .lessThanHalf
#guard catchField none == .unknown
#guard (catchField (some 300)).value == -1 && (catchField none).value == -2

-- Art. 2(1), (2) and Annex I: completeness and aggregation
def goodSub : Submission := ⟨[(.COD, .IVa), (.HER, .IVb)], [.FLX]⟩
def missingHerring : Submission := ⟨[(.COD, .IVa)], [.FLX]⟩
def codAggregated : Submission := ⟨[(.HER, .IVb)], [.COD, .FLX]⟩
def flatfishLost : Submission := ⟨[(.COD, .IVa), (.HER, .IVb)], []⟩
#guard complete ops goodSub && optionalAccounted ops goodSub && aggregateContentOk goodSub
#guard !complete ops missingHerring
#guard !complete ops codAggregated && !aggregateContentOk codAggregated
#guard complete ops flatfishLost && !optionalAccounted ops flatfishLost
#guard wellFormed ops goodSub [(800, 264840)]
#guard !wellFormed ops goodSub [(800, 264840), (30000, 250000)]
#guard mustReportIndividually .COD 14040 && !mustReportIndividually .FLX 800
#guard !submissionRequired 0
#guard minorAggregateOk 25000 250000 && !minorAggregateOk 25001 250000

-- Annex I and II coding lists
#guard Species.COD.code == "COD" && Species.NEP.mandatory && !Species.TRS.mandatory
#guard Region.IIIbc.code == "IIIb, c" && Region.BAL28_1.code == "BAL 28-1"
#guard Region.VIIj2.kind == .subdivision && Region.IXa.kind == .division
#guard annexII.length == 66
#guard areaUseOk true (.region .VIId) && !areaUseOk true .aggregateOrUnknown
#guard areaUseOk false .aggregateOrUnknown

-- Art. 2(2): six months after the end of the year (Regulation 1182/71)
#guard submissionDeadline [] 2024 == ⟨2025, 6, 30⟩
-- 30 June 2024 is a Sunday: Monday 1 July
#guard submissionDeadline [] 2023 == ⟨2024, 7, 1⟩
#guard submissionDeadline [] 2025 == ⟨2026, 6, 30⟩
#guard submissionDeadline [⟨2026, 6, 30⟩] 2025 == ⟨2026, 7, 1⟩
#guard !late [] 2024 ⟨2025, 6, 30⟩ && late [] 2024 ⟨2025, 7, 1⟩

-- Art. 2(3): delegated acts amending the Annexes
#guard AnnexAmendment.permitted ⟨true, false, false, true⟩
#guard !AnnexAmendment.permitted ⟨true, false, true, true⟩
#guard !AnnexAmendment.permitted ⟨true, true, false, true⟩

-- Art. 3 and Art. 6: sampling and methodological reports
#guard samplingPermitted false true
#guard !samplingPermitted true true && !samplingPermitted false false
#guard MethodReport.complete true ⟨true, true, true, true, true⟩
#guard !MethodReport.complete true ⟨true, true, true, true, false⟩
#guard MethodReport.complete false ⟨true, true, true, false, false⟩
#guard firstReportDue == ⟨1993, 1, 1⟩
#guard modificationDeadline [] ⟨2026, 3, 15⟩ == ⟨2026, 6, 15⟩
-- 30 November + 3 months is 28 February 2027, a Sunday: Monday 1 March
#guard modificationDeadline [] ⟨2026, 11, 30⟩ == ⟨2027, 3, 1⟩

-- Art. 4 and Annexes IV and V: formats
#guard formatAllowed .annexIV false && formatAllowed .annexV false
#guard !formatAllowed .other false && formatAllowed .other true
def codRecord : Record := ⟨"FRA", 2025, .IVa, .COD, .tonnes 14⟩
def smallRecord : Record := ⟨"BEL", 2005, .IVc, .SOL, .lessThanHalf⟩
def balticRecord : Record := ⟨"POL", 2025, .BAL28_1, .HER, .tonnes 900⟩
def unknownRecord : Record := ⟨"PRT", 2025, .IXa, .PIL, .unknown⟩
#guard codRecord.annexIV == some "FRA 2527IVa    COD      14"
#guard (codRecord.annexIV.map String.length) == some 26
#guard smallRecord.annexIV == some "BEL  527IVc    SOL      -1"
#guard balticRecord.annexIV.isNone
#guard unknownRecord.annexIV == some "PRT 2527IXa    PIL      -2"
#guard codRecord.annexV == some "FRA:2025:27:IVa:COD:14"
#guard balticRecord.annexV == some "POL:2025:27:BAL 28-1:HER:900"
#guard unknownRecord.annexV.isNone
#guard annexVCountries.contains "HRV" && annexVCountries.contains "NOR"
#guard !annexVCountries.contains "CHE"

-- Art. 5: delegation (M2)
#guard periodStart 0 == ⟨2014, 1, 10⟩ && periodStart 2 == ⟨2024, 1, 10⟩
#guard reportDue 2 == ⟨2028, 4, 10⟩ && oppositionDeadline 2 == ⟨2028, 10, 10⟩
#guard delegationInPeriod none false 3
#guard delegationInPeriod (some 0) false 0 && !delegationInPeriod (some 0) false 1
#guard !delegationInPeriod none true 0
#guard revocationEffect ⟨2020, 5, 4⟩ none == ⟨2020, 5, 5⟩
#guard revocationEffect ⟨2020, 5, 4⟩ (some ⟨2020, 6, 1⟩) == ⟨2020, 6, 1⟩
#guard revocationEffect ⟨2020, 5, 4⟩ (some ⟨2020, 5, 1⟩) == ⟨2020, 5, 5⟩
def act : DelegatedAct := ⟨⟨2026, 3, 2⟩, false, false, false, false⟩
def actExtended : DelegatedAct := ⟨⟨2026, 3, 2⟩, true, false, false, false⟩
def actWaived : DelegatedAct := ⟨⟨2026, 3, 2⟩, false, false, false, true⟩
def actObjected : DelegatedAct := ⟨⟨2026, 3, 2⟩, false, false, true, false⟩
-- 2 May 2026 is a Saturday: Monday 4 May
#guard objectionPeriodEnd [] act == ⟨2026, 5, 4⟩
#guard objectionPeriodEnd [] actExtended == ⟨2026, 7, 2⟩
#guard !mayEnterIntoForce [] act ⟨2026, 5, 4⟩ && mayEnterIntoForce [] act ⟨2026, 5, 5⟩
#guard !mayEnterIntoForce [] actExtended ⟨2026, 5, 5⟩
#guard mayEnterIntoForce [] actWaived ⟨2026, 3, 10⟩
#guard !mayEnterIntoForce [] actObjected ⟨2026, 9, 1⟩

-- Art. 7(2) and Annex VII: correlation table
#guard readAs "Article 7" == some "Article 8"
#guard readAs "Article 6(4)" == some "Article 6(3)"
#guard readAs "Article 5(3)" == none
#guard readAs "Annex IV" == some "Annex IV"

-- Art. 8: entry into force
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == ⟨2009, 4, 20⟩

end EuLaw.Fisheries.CatchStatistics.Tests
