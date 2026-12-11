import EuLawLean.Fisheries.DeepSea

/-!
# Tests for Regulation (EC) No 2347/2002 (deep-sea access regime)

Realistic cases for `EuLaw.Fisheries.DeepSea`. Catches and fleet figures are illustrative, not
taken from a particular Member State's records. Deadlines are computed without public holidays.
-/

namespace EuLaw.Fisheries.DeepSea.Tests

open EuLaw.Time EuLaw.Fisheries.DeepSea

-- Fixtures: venues (Art. 1 and Art. 20(3) of Regulation 2016/2336)
def neafcTrawler : Venue := ⟨true, .ices 12, true⟩
def irishWaters : Venue := ⟨true, .ices 7, false⟩
def thirdCountryVessel : Venue := ⟨false, .ices 6, false⟩
def canaryLongliner : Venue := ⟨true, .cecaf .a3412 true, false⟩
def cecafHighSeas : Venue := ⟨true, .cecaf .a3412 false, false⟩

-- Art. 1: scope
#guard irishWaters.art1
#guard canaryLongliner.art1
#guard !cecafHighSeas.art1
#guard !thirdCountryVessel.art1
#guard inScopeArea (.ices 14)
#guard !inScopeArea (.ices 15)
#guard !inScopeArea (.cecaf .other true)

-- Art. 12: dates
#guard inForce == ⟨2003, 1, 4⟩
#guard repealInForce == ⟨2017, 1, 12⟩
#guard permitValidityEnd == ⟨2018, 1, 12⟩

-- Art. 12 and Art. 20 of Regulation 2016/2336: which articles apply
#guard !applies 3 ⟨2002, 12, 31⟩ irishWaters
#guard applies 8 ⟨2010, 6, 1⟩ irishWaters
#guard applies 4 ⟨2017, 1, 11⟩ irishWaters
#guard !applies 3 ⟨2017, 1, 12⟩ irishWaters
#guard !applies 8 ⟨2010, 6, 1⟩ thirdCountryVessel
#guard applies 3 ⟨2026, 12, 11⟩ neafcTrawler
#guard applies 7 ⟨2026, 12, 11⟩ neafcTrawler
#guard applies 9 ⟨2026, 12, 11⟩ neafcTrawler
#guard !applies 4 ⟨2026, 12, 11⟩ neafcTrawler
#guard !applies 5 ⟨2026, 12, 11⟩ neafcTrawler
#guard !applies 8 ⟨2026, 12, 11⟩ neafcTrawler

-- Annexes I and II
#guard AnnexI.all.length == 24
#guard AnnexII.all.length == 22
#guard AnnexI.scientificName .coryphaenoidesRupestris == "Coryphaenoides rupestris"
#guard AnnexII.scientificName .pagellusBogaraveo == "Pagellus bogaraveo"
#guard (Species.annexI .hoplostethusAtlanticus).isDeepSea
#guard !(Species.annexII .polyprionAmericanus).isDeepSea
#guard (Species.annexII .polyprionAmericanus).reportable
#guard !Species.other.reportable

-- Art. 2(e): kilowatt-fishing days (a 1 200 kW trawler fishing 15 days)
#guard kwFishingDays 1200 15 == 18000

-- Art. 3(1): the annual threshold is strict
#guard !permitRequired 10000
#guard permitRequired 10001

-- Fixtures: catches on a trip (black scabbardfish targeted, roundnose grenadier as an unintended
-- catch under the landing obligation, blackspot seabream of Annex II, gulper shark under an
-- exemption)
def scabbard : Catch := ⟨.annexI .aphanopusCarbo, 80, false, ⟨true, false⟩, none⟩
def grenadierBycatch : Catch := ⟨.annexI .coryphaenoidesRupestris, 150, true, ⟨true, false⟩, none⟩
def seabream : Catch := ⟨.annexII .pagellusBogaraveo, 500, false, ⟨true, false⟩, none⟩
def gulperExempt : Catch :=
  ⟨.annexI .centrophorusGranulosus, 60, true, ⟨true, false⟩, some .prohibitedSpecies⟩
def tripA : List Catch := [scabbard, grenadierBycatch, seabream]
def tripB : List Catch := [scabbard, gulperExempt]

-- Art. 3(1), second and third subparagraphs
#guard grenadierBycatch.unintendedUnderLO
#guard !gulperExempt.unintendedUnderLO
#guard limitedKg tripA == 80
#guard obligedKg tripA == 150
#guard deepSeaKg tripA == 230
#guard tripLawful false tripA
#guard retainableWithoutPermit tripA == 230
#guard excessKg tripA == 0
#guard limitedKg tripB == 140
#guard !tripLawful false tripB
#guard tripLawful true tripB
#guard excessKg tripB == 40
#guard retainableWithoutPermit tripB == 100
-- An Annex II species alone triggers neither the trip limit nor the landing rule
#guard limitedKg [seabream] == 0
#guard landingAllowed ⟨2026, 5, 1⟩ (deepSeaKg [seabream]) false
-- After the repeal the trip limit binds only in the NEAFC Regulatory Area
#guard tripLawfulOn ⟨2026, 5, 1⟩ irishWaters false tripB
#guard !tripLawfulOn ⟨2026, 5, 1⟩ neafcTrawler false tripB

-- Art. 4: reference fleet (one vessel above 10 t in 1999, one only in 2001, one never)
def v1999 : FleetVessel := ⟨1200, 400, [(1999, 15000), (2001, 2000)]⟩
def v2001 : FleetVessel := ⟨800, 300, [(2001, 20000)]⟩
def vSmall : FleetVessel := ⟨500, 200, [(1999, 9000), (2000, 10000)]⟩
def fleet : List FleetVessel := [v1999, v2001, vSmall]
#guard v1999.qualifies false
#guard !v2001.qualifies false
#guard v2001.qualifies true
#guard !vSmall.qualifies false
#guard ceiling false fleet == ⟨1200, 400⟩
#guard ceiling true fleet == ⟨800, 300⟩
#guard mayIssuePermits .both (ceiling false fleet) ⟨1100, 380⟩
#guard !mayIssuePermits .both (ceiling false fleet) ⟨1100, 420⟩
#guard mayIssuePermits .either (ceiling false fleet) ⟨1100, 420⟩
#guard !mayIssuePermits .either (ceiling false fleet) ⟨1300, 420⟩
-- Art. 4(1): catch records within thirty days of a request of Monday 2 March 2026
#guard catchRecordsDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 4, 1⟩

-- Art. 5 and Annex III
#guard logbookCompliant true .longLine [.averageHooks, .timeInSeaPer24h, .shotsPer24h, .fishingDepth]
#guard !logbookCompliant true .longLine [.averageHooks, .timeInSeaPer24h, .shotsPer24h]
#guard !logbookCompliant true .fixedNet [.meshSize, .timeInSeaPer24h, .haulsPer24h, .fishingDepth]
#guard logbookCompliant true .towed [.meshSize, .timeInSeaPer24h, .haulsPer24h, .fishingDepth]
#guard logbookCompliant false .fixedNet []

-- Art. 6: VMS failure
#guard vmsReportsCompliant [120, 115, 120]
#guard !vmsReportsCompliant [120, 121]
#guard !mayLeavePort true false
#guard mayLeavePort true true
#guard !seriousInfringement 1
#guard seriousInfringement 2

-- Art. 7: designated ports
#guard landingAllowed ⟨2003, 2, 28⟩ 5000 false
#guard !landingAllowed ⟨2003, 3, 1⟩ 5000 false
#guard landingAllowed ⟨2026, 5, 1⟩ 5000 true
#guard landingAllowed ⟨2026, 5, 1⟩ 100 false
#guard !landingAllowed ⟨2026, 5, 1⟩ 101 false
#guard portListDeadline [] == ⟨2003, 3, 5⟩
#guard proceduresDeadline [] ⟨2003, 3, 5⟩ == ⟨2003, 4, 4⟩

-- Art. 8: observers
#guard samplingPlanDeadline [] == ⟨2003, 7, 4⟩
#guard observerReportDeadline [] ⟨2026, 11, 20⟩ == ⟨2026, 12, 10⟩
#guard copyToCommissionDeadline [] ⟨2026, 11, 20⟩ == ⟨2026, 12, 21⟩
def skipperCousin : ObserverLinks := ⟨true, false, false, false, false⟩
def agentEmployee : ObserverLinks := ⟨false, false, true, false, false⟩
def independent : ObserverLinks := ⟨false, false, false, false, false⟩
#guard !skipperCousin.eligible
#guard !agentEmployee.eligible
#guard independent.eligible

-- Art. 9: half-yearly information (30 September 2023 is a Saturday)
#guard infoDeadline [] 2025 1 == ⟨2025, 9, 30⟩
#guard infoDeadline [] 2025 2 == ⟨2026, 3, 31⟩
#guard infoDeadline [] 2023 1 == ⟨2023, 10, 2⟩
def lineA : InfoLine := ⟨2, .towed, .annexI .coryphaenoidesRupestris, "46E6", 12000, 36000⟩
def lineB : InfoLine := ⟨3, .longLine, .annexII .polyprionAmericanus, "34.1.2", 800, 9000⟩
def lineBad : InfoLine := ⟨5, .towed, .other, "46E6", 100, 100⟩
#guard lineA.wellFormed
#guard lineB.wellFormed
#guard !lineBad.wellFormed
#guard totalEffort [lineA, lineB] == 45000

-- Arts. 10 and 11
#guard followUpReportTimely ⟨2005, 6, 29⟩
#guard !followUpReportTimely ⟨2005, 6, 30⟩
#guard committeePeriodMonths == 3

-- Art. 20(4) of Regulation 2016/2336: permits issued before the repeal
#guard permitValid .lapseEverywhere ⟨2015, 3, 1⟩ ⟨2017, 6, 1⟩ irishWaters
#guard !permitValid .lapseEverywhere ⟨2015, 3, 1⟩ ⟨2018, 2, 1⟩ irishWaters
#guard !permitValid .lapseOutsideNEAFC ⟨2015, 3, 1⟩ ⟨2018, 2, 1⟩ irishWaters
#guard !permitValid .lapseEverywhere ⟨2015, 3, 1⟩ ⟨2018, 2, 1⟩ neafcTrawler
#guard permitValid .lapseOutsideNEAFC ⟨2015, 3, 1⟩ ⟨2018, 2, 1⟩ neafcTrawler
#guard permitValid .lapseEverywhere ⟨2019, 1, 1⟩ ⟨2026, 5, 1⟩ neafcTrawler
#guard !permitValid .lapseEverywhere ⟨2019, 1, 1⟩ ⟨2026, 5, 1⟩ irishWaters

end EuLaw.Fisheries.DeepSea.Tests
