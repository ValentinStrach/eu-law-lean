import EuLawLean.Fisheries.CatchStatisticsOther

/-!
# Tests for Regulation (EC) No 216/2009 (catch statistics outside the North Atlantic)

Realistic cases for `EuLaw.Fisheries.CatchStatisticsOther`. Weights are in kilograms; the catches
and conversion factors are illustrative, not taken from a particular national return.
-/

namespace EuLaw.Fisheries.CatchStatisticsOther.Tests

open EuLaw.Time EuLaw.Fisheries.CatchStatisticsOther

-- Annex I: areas and subdivisions
#guard allAreas.map (·.fao) == [34, 37, 41, 47, 51]
#guard MajorArea.ofFao 57 == none
#guard MajorArea.ofFao 87 == none
#guard (MajorArea.ofFao 37).map (·.name) == some "Mediterranean and Black Sea"
#guard listed ⟨.a34, 2, none⟩
#guard !listed ⟨.a34, 2, some 0⟩
#guard !listed ⟨.a51, 8, none⟩
#guard listed ⟨.a51, 8, some 2⟩
#guard subdivisionName ⟨.a37, 2, some 1⟩ == some "Adriatic division"
#guard subdivisionName ⟨.a41, 3, some 2⟩ == some "Southern Patagonian division"
#guard (⟨.a47, 3, none⟩ : Code).toString == "47.3"
#guard (⟨.a34, 3, some 3⟩ : Code).toString == "34.3.3"
#guard divisionField ⟨.a34, 3, some 3⟩ == "3.3"

-- Annex IV: sample membership
#guard knownListed .a41 "HKP"
#guard knownListed .a47 "HKC"
#guard knownListed .a37 "MUR"
#guard knownListed .a51 "SBF"
#guard annexIVCount .a47 == 283

-- Art. 1: reporting State and nominal catch
def spanishVessel : Vessel := ⟨"ESP", "ESP"⟩
def reflaggedVessel : Vessel := ⟨"PRT", "ESP"⟩
#guard reportedBy "ESP" spanishVessel
#guard reportedBy "ESP" reflaggedVessel
#guard reportedBy "PRT" reflaggedVessel
#guard !reportedBy "FRA" reflaggedVessel

def morocco : Code := ⟨.a34, 1, some 1⟩
def landedOctopus : Lot := ⟨morocco, "OCC", 800000, 10000, .landed⟩
def transhippedOctopus : Lot := ⟨morocco, "OCC", 200000, 10000, .transhippedAtSea⟩
def discardedOctopus : Lot := ⟨morocco, "OCC", 50000, 10000, .discardedAtSea⟩
def baitSardine : Lot := ⟨morocco, "PIL", 3000, 10000, .usedAsBait⟩
def guttedHake : Lot := ⟨morocco, "HKE", 1000, 11100, .landed⟩
def trip : List Lot := [landedOctopus, transhippedOctopus, discardedOctopus, baitSardine, guttedHake]

#guard guttedHake.liveKg == 1110
#guard nominalKgFor trip morocco "OCC" == 1000000
#guard nominalKgFor trip morocco "PIL" == 0
#guard nominalKgFor trip morocco "HKE" == 1110
#guard areaTotalKg trip .a34 == 1001110
#guard areaTotalKg trip .a37 == 0

-- Art. 1 and Annexes V and VI: nearest tonne and special codes
#guard toTonnes 1499 == 1
#guard toTonnes 1500 == 2
#guard catchValue 0 == none
#guard catchValue 499 == some .lessThanHalf
#guard catchValue 500 == some (.tonnes 1)
#guard catchValue 1110 == some (.tonnes 1)
#guard CatchValue.unknown.annexV == -2
#guard CatchValue.unknown.annexVI == none
#guard CatchValue.lessThanHalf.annexVI == some (-1)

-- Annex V: fixed record of 26 bytes
#guard recordV "FRA" 2025 ⟨.a34, 3, some 3⟩ "SOL" (.tonnes 12) == "FRA 25343.3    SOL      12"
#guard (recordV "FRA" 2025 ⟨.a34, 3, some 3⟩ "SOL" (.tonnes 12)).length == 26
#guard (recordV "GBRA" 2005 ⟨.a47, 3, none⟩ "SWO" .lessThanHalf).length == 26
#guard recordV "GBRA" 2005 ⟨.a47, 3, none⟩ "SWO" .lessThanHalf == "GBRA05473      SWO      -1"
#guard recordV "ITA" 2024 ⟨.a37, 1, some 2⟩ "HKE" .unknown == "ITA 24371.2    HKE      -2"

-- Annex VI: colon-separated record
#guard recordVI "ESP" 2025 ⟨.a47, 1, some 6⟩ "HKC" (.tonnes 1234) == some "ESP:2025:47:1.6:HKC:1234"
#guard recordVI "PRT" 2025 ⟨.a34, 1, some 2⟩ "BET" .lessThanHalf == some "PRT:2025:34:1.2:BET:-1"
#guard recordVI "PRT" 2025 ⟨.a34, 1, some 2⟩ "BET" .unknown == none
#guard annexVICountries.lookup "HRV" == some "Croatia"
#guard annexVICountries.lookup "NOR" == some "Norway"

-- Art. 2(2): six months from the end of the year, under Regulation 1182/71
#guard submissionDeadlineDate [] 2025 == ⟨2026, 6, 30⟩
-- 30 June 2024 is a Sunday: the deadline moves to Monday 1 July 2024
#guard submissionDeadlineDate [] 2023 == ⟨2024, 7, 1⟩
#guard submissionDeadlineDate [⟨2026, 6, 30⟩] 2025 == ⟨2026, 7, 1⟩
#guard submittedInTime [] 2025 ⟨2026, 6, 30⟩
#guard !submittedInTime [] 2025 ⟨2026, 7, 1⟩
#guard submittedInTime [] 2023 ⟨2024, 7, 1⟩

-- Art. 2(3): returns for one major area
#guard match requiredReturn false [] with | .noFishing => true | _ => false
def combos : List (Code × String × Nat) := [(morocco, "OCC", 1000000), (morocco, "PIL", 0), (morocco, "HKE", 1110), (⟨.a34, 3, some 1⟩, "BFT", 300)]
#guard match requiredReturn true combos with | .data rows => rows.length == 3 | _ => false
#guard match requiredReturn true combos with | .data rows => rows.map (·.2.2) == [.tonnes 1000, .tonnes 1, .lessThanHalf] | _ => false

-- Art. 2(4): aggregation of minor species
#guard minorAggregationAllowed 100000 2000000
#guard !minorAggregationAllowed 100001 2000000
#guard minorAggregationAllowed 0 0

-- Art. 2(5): delegated amendments
#guard (⟨.iv, true, true, true⟩ : DelegatedAmendment).allowed
#guard !(⟨.i, true, false, true⟩ : DelegatedAmendment).allowed
#guard !(⟨.v, true, true, true⟩ : DelegatedAmendment).allowed

-- Art. 5(2): delegation periods
#guard reportDue 0 == ⟨2018, 4, 10⟩
#guard oppositionDeadline 0 == ⟨2018, 10, 10⟩
#guard delegationPeriodEnd 0 == ⟨2019, 1, 10⟩
#guard reportDue 1 == ⟨2023, 4, 10⟩
#guard delegationPeriodEnd 1 == ⟨2024, 1, 10⟩
#guard delegationPeriodEnd 2 == ⟨2029, 1, 10⟩
#guard oppositionInTime 0 ⟨2018, 10, 10⟩
#guard !oppositionInTime 0 ⟨2018, 10, 11⟩
#guard powerHeld ⟨2026, 12, 11⟩ none none
#guard !powerHeld ⟨2013, 12, 1⟩ none none
#guard powerHeld ⟨2019, 1, 9⟩ (some 0) none
#guard !powerHeld ⟨2019, 1, 10⟩ (some 0) none

-- Art. 5(3): revocation
#guard revocationEffective ⟨2026, 5, 4⟩ none == ⟨2026, 5, 5⟩
#guard revocationEffective ⟨2026, 5, 4⟩ (some ⟨2026, 9, 1⟩) == ⟨2026, 9, 1⟩
#guard revocationEffective ⟨2026, 5, 4⟩ (some ⟨2026, 5, 4⟩) == ⟨2026, 5, 5⟩
#guard !powerHeld ⟨2026, 9, 1⟩ none (some (revocationEffective ⟨2026, 5, 4⟩ (some ⟨2026, 9, 1⟩)))
#guard powerHeld ⟨2026, 8, 31⟩ none (some (revocationEffective ⟨2026, 5, 4⟩ (some ⟨2026, 9, 1⟩)))

-- Art. 5(5): objection period
#guard objectionPeriodEnd ⟨2026, 3, 15⟩ false == ⟨2026, 5, 15⟩
#guard objectionPeriodEnd ⟨2026, 3, 15⟩ true == ⟨2026, 7, 15⟩
#guard !mayEnterIntoForce ⟨2026, 3, 15⟩ false false false ⟨2026, 5, 15⟩
#guard mayEnterIntoForce ⟨2026, 3, 15⟩ false false false ⟨2026, 5, 16⟩
#guard mayEnterIntoForce ⟨2026, 3, 15⟩ true false true ⟨2026, 4, 1⟩
#guard !mayEnterIntoForce ⟨2026, 3, 15⟩ false true false ⟨2026, 12, 1⟩

-- Art. 3 and Art. 6(1): sampling and the methodological report
#guard samplingPermitted false true
#guard !samplingPermitted true true
#guard !samplingPermitted false false
#guard (⟨true, some 3500⟩ : MethodReport).complete true
#guard !(⟨true, none⟩ : MethodReport).complete true
#guard (⟨false, none⟩ : MethodReport).complete false

-- Art. 4: format
#guard formatAllowed .annexV false
#guard formatAllowed .annexVI false
#guard !formatAllowed .other false
#guard formatAllowed .other true

-- Art. 6(2): changes notified within three months
#guard Date.ofDays (changeNoticeDeadline [] ⟨2026, 3, 31⟩) == ⟨2026, 6, 30⟩
#guard Date.ofDays (changeNoticeDeadline [] ⟨2026, 5, 31⟩) == ⟨2026, 8, 31⟩

-- Art. 7(2): correlation table
#guard readReference "Article 6(4)" == some "Article 6(3)"
#guard readReference "Article 4, second paragraph" == some "Article 4, third paragraph"
#guard readReference "Article 5(3)" == none
#guard readReference "Annex 5" == some "Annex V"

-- Art. 8: entry into force
#guard inForce == ⟨2009, 4, 20⟩

end EuLaw.Fisheries.CatchStatisticsOther.Tests
