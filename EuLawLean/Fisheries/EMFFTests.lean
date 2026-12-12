import EuLawLean.Fisheries.EMFF

/-!
# Tests for Regulation (EU) No 508/2014 (European Maritime and Fisheries Fund)

Realistic cases for `EuLaw.Fisheries.EMFF`. Amounts are in euro cents (`eur n`), rates in basis
points; the vessels, fishermen and allocations are illustrative, not taken from a particular
operational programme.
-/

namespace EuLaw.Fisheries.EMFF.Tests

open EuLaw.Time EuLaw.Fisheries.EMFF

-- Fixtures: vessels (EMFAF vessel record reused)
def trawler14m : EuLaw.Fisheries.EMFAF.Vessel := ⟨1400, true, false, ⟨2005, 3, 1⟩, true, true⟩
def netter9m : EuLaw.Fisheries.EMFAF.Vessel := ⟨900, false, false, ⟨1998, 6, 1⟩, true, true⟩
def seiner20m : EuLaw.Fisheries.EMFAF.Vessel := ⟨2000, true, false, ⟨2001, 1, 1⟩, false, true⟩
def longliner26m : EuLaw.Fisheries.EMFAF.Vessel := ⟨2600, false, false, ⟨2000, 1, 1⟩, true, true⟩
def lakeBoat : EuLaw.Fisheries.EMFAF.Vessel := ⟨700, false, true, ⟨2010, 1, 1⟩, false, false⟩

-- Art. 130: dates
#guard inForce == ⟨2014, 5, 21⟩
#guard decide (appliesFrom < inForce)
#guard eligibilityEnd == ⟨2023, 12, 31⟩

-- Art. 3(2)(14): small-scale coastal fishing
#guard smallScaleCoastal netter9m
#guard !smallScaleCoastal trawler14m

-- Arts. 13 and 14: budget
#guard sharedResources == eur 5749331600
#guard totalResources == eur 6396607000
#guard annexII.length == 7
#guard annexII.sum == sharedResources
#guard outermostCompensationOk .canaryIslands (eur 8700000)
#guard !outermostCompensationOk .azoresMadeira (eur 6500000)
#guard controlDataOk (eur 10000000) (eur 8000000) (eur 12000000) (eur 6000000)
#guard !controlDataOk (eur 10000000) (eur 8000000) (eur 12000000) (eur 6500000)
#guard covidCap (eur 10000000) (eur 8000000) == eur 1800000
#guard annexIIIAmount (eur 47275400) 24 == eur 144000000

-- Art. 10: admissibility
def illegalLanding : Exclusion := ⟨.seriousInfringement, ⟨2018, 3, 1⟩, 12⟩
def pollution : Exclusion := ⟨.environmentalOffence, ⟨2018, 3, 1⟩, 24⟩
#guard illegalLanding.durationOk
#guard !({ illegalLanding with months := 6 } : Exclusion).durationOk
#guard inadmissible [illegalLanding] false ⟨2018, 9, 1⟩
#guard !inadmissible [illegalLanding] false ⟨2019, 3, 1⟩
#guard !inadmissible [pollution] false ⟨2019, 1, 15⟩
#guard inadmissible [pollution] true ⟨2019, 1, 15⟩
#guard complianceBreach ⟨2016, 5, 1⟩ ⟨2018, 6, 30⟩ ⟨2022, 1, 10⟩
#guard !complianceBreach ⟨2016, 5, 1⟩ ⟨2018, 6, 30⟩ ⟨2024, 1, 10⟩

-- Art. 11: ineligible operations
def newSonar : Operation := { fishFinding := true }
def importedTrawler : Operation := { importsVessel := true }
def scrapping : Operation := { cessation := true, cessationProvidedFor := true }
def eelRestocking : Operation := { directRestocking := true, restockingConservation := true }
#guard newSonar.grounds == [.capacity]
#guard !importedTrawler.eligible
#guard scrapping.eligible
#guard eelRestocking.eligible
#guard ({ directRestocking := true } : Operation).grounds == [.restocking]
#guard ({ exploratory := true, transfersBusiness := true } : Operation).grounds ==
  [.exploratory, .ownershipTransfer]

-- Art. 25: general conditions
#guard transferRecovery (eur 100000) ⟨2016, 1, 1⟩ ⟨2016, 1, 1⟩ == eur 100000
#guard transferRecovery (eur 100000) ⟨2016, 1, 1⟩ ⟨2022, 1, 1⟩ == 0
#guard transferRecovery (eur 100000) ⟨2016, 1, 1⟩ ⟨2018, 7, 2⟩ < eur 50100
#guard transferRecovery (eur 100000) ⟨2016, 1, 1⟩ ⟨2018, 7, 2⟩ > eur 49900
#guard fleetCeiling (eur 20000000) == eur 6000000
#guard fleetCeiling (eur 100000000) == eur 15000000
#guard fleetSupportOk (eur 100000000) (eur 14000000)
#guard traineeTotalOk (eur 100000000) (eur 5000000)
#guard !traineeTotalOk (eur 100000000) (eur 5000001)
#guard permanentAfterDeduction (eur 120000) (eur 20000) == eur 100000

-- Arts. 29 and 30
def deckhandTraining : Traineeship := ⟨24, true, 18, netter9m, 57, true⟩
#guard deckhandTraining.ok
#guard !({ deckhandTraining with traineeAge := 30 } : Traineeship).ok
#guard !({ deckhandTraining with vessel := trawler14m } : Traineeship).ok
#guard traineeSupportOk (eur 40000)
#guard !traineeSupportOk (eur 40001)
#guard diversificationCap (eur 100000) == eur 50000
#guard diversificationCap (eur 400000) == eur 75000

-- Art. 31: young fishermen
def maria : EuLaw.Fisheries.EMFAF.Person := ⟨⟨1988, 4, 12⟩, 7, false⟩
def jonas : EuLaw.Fisheries.EMFAF.Person := ⟨⟨1979, 2, 1⟩, 15, false⟩
def lena : EuLaw.Fisheries.EMFAF.Person := ⟨⟨1995, 9, 30⟩, 2, true⟩
#guard youngFisherman maria true ⟨2019, 5, 2⟩
#guard !youngFisherman maria false ⟨2019, 5, 2⟩
#guard !youngFisherman jonas true ⟨2019, 5, 2⟩
#guard youngFisherman lena true ⟨2019, 5, 2⟩
#guard startUpVesselOk netter9m 21
#guard !startUpVesselOk netter9m 31
#guard !startUpVesselOk netter9m 4
#guard !startUpVesselOk longliner26m 19
#guard !startUpVesselOk seiner20m 18
#guard startUpVesselOk lakeBoat 9
#guard startUpCap (eur 200000) == eur 50000
#guard startUpCap (eur 500000) == eur 75000
#guard startUpSupportOk maria true ⟨2019, 5, 2⟩ netter9m 21 (eur 200000) (eur 50000)
#guard !startUpSupportOk maria true ⟨2019, 5, 2⟩ netter9m 21 (eur 200000) (eur 60000)

-- Art. 33: temporary cessation
def closure2017 : Cessation := ⟨.conservation, ⟨2017, 1, 1⟩, ⟨2017, 3, 31⟩⟩
def closure2018 : Cessation := ⟨.plan, ⟨2018, 1, 1⟩, ⟨2018, 3, 31⟩⟩
def lockdown : Cessation := ⟨.covid, ⟨2020, 3, 16⟩, ⟨2020, 6, 15⟩⟩
def lateCovid : Cessation := ⟨.covid, ⟨2020, 12, 1⟩, ⟨2021, 1, 31⟩⟩
def blackSeaHalt : Cessation := ⟨.russiaWar, ⟨2022, 3, 1⟩, ⟨2022, 8, 31⟩⟩
def tooEarlyWar : Cessation := ⟨.russiaWar, ⟨2022, 2, 1⟩, ⟨2022, 3, 31⟩⟩
#guard closure2017.days == 90
#guard closure2018.days == 90
#guard lockdown.windowOk
#guard !lateCovid.windowOk
#guard blackSeaHalt.windowOk
#guard !tooEarlyWar.windowOk
#guard cappedDays [closure2017, closure2018, lockdown, blackSeaHalt] == 180
#guard durationOk [closure2017, closure2018, lockdown, blackSeaHalt]
#guard !durationOk [closure2017, closure2018, ⟨.conservation, ⟨2019, 1, 1⟩, ⟨2019, 1, 10⟩⟩]
def ownerActive : Activity := ⟨.owner, true, 150, false, 730, 730, false⟩
def ownerLow : Activity := ⟨.owner, true, 100, false, 730, 730, false⟩
def newDeckhand : Activity := ⟨.fisherman, false, 70, true, 365, 731, true⟩
def cockler : Activity := ⟨.onFoot, false, 130, false, 731, 731, false⟩
#guard claimantOk .conservation ownerActive
#guard !claimantOk .conservation ownerLow
#guard !claimantOk .conservation newDeckhand
#guard claimantOk .covid newDeckhand
#guard claimantOk .covid cockler
#guard !claimantOk .plan cockler
#guard temporaryCessationOk lockdown [closure2017, closure2018] ownerActive true
#guard !temporaryCessationOk lockdown [closure2017, closure2018] ownerActive false
#guard !temporaryCessationOk ⟨.conservation, ⟨2019, 1, 1⟩, ⟨2019, 1, 10⟩⟩ [closure2017, closure2018]
  ownerActive true
#guard inlandCessationAvailable .russiaWar
#guard !inlandCessationAvailable .sfpaNonRenewal

-- Art. 34: permanent cessation
def medScrapping : PermanentCessation := ⟨.scrapping, true, true, .westernMed, ⟨2020, 3, 1⟩, ⟨2020, 6, 1⟩⟩
def balticRetrofit : PermanentCessation :=
  ⟨.retrofit, true, true, .baltic .easternCod, ⟨2021, 2, 1⟩, ⟨2021, 5, 1⟩⟩
def balticScrap : PermanentCessation := { balticRetrofit with route := .scrapping }
def early2017 : PermanentCessation := ⟨.scrapping, true, true, .general, ⟨2017, 11, 1⟩, ⟨2018, 2, 1⟩⟩
def late2018 : PermanentCessation := { early2017 with granted := ⟨2018, 2, 1⟩ }
#guard medScrapping.ok
#guard !({ medScrapping with expenditure := ⟨2019, 7, 15⟩ } : PermanentCessation).ok
#guard !balticRetrofit.ok
#guard balticScrap.ok
#guard !({ balticScrap with expenditure := ⟨2020, 11, 30⟩ } : PermanentCessation).ok
#guard early2017.ok
#guard !late2018.ok
#guard !({ medScrapping with actionPlanImbalance := false } : PermanentCessation).ok
#guard ({ medScrapping with route := .heritageWooden } : PermanentCessation).ok
#guard referenceYears (.baltic .easternCod) 2021 == [2017, 2018]
#guard referenceYears .westernMed 2020 == [2018, 2019]
#guard permanentClaimantOk (.baltic .easternCod) 2021 true true [(2017, 120), (2018, 95), (2020, 10)]
#guard !permanentClaimantOk .westernMed 2020 true true [(2018, 120), (2019, 80)]
#guard !permanentClaimantOk .westernMed 2020 true false [(2018, 120), (2019, 120)]
#guard permanentClaimantOk .westernMed 2020 false false [(2018, 120), (2019, 120)]
#guard paymentAllowed true true
#guard !paymentAllowed true false
#guard !newVesselAllowed ⟨2020, 6, 1⟩ ⟨2024, 6, 1⟩
#guard newVesselAllowed ⟨2020, 6, 1⟩ ⟨2025, 6, 2⟩
#guard returnRefund (eur 80000) ⟨2020, 1, 1⟩ ⟨2020, 1, 1⟩ == eur 80000
#guard returnRefund (eur 80000) ⟨2020, 1, 1⟩ ⟨2022, 1, 1⟩ == 0
#guard returnRefund (eur 80000) ⟨2020, 1, 1⟩ ⟨2021, 1, 1⟩ > eur 39900
#guard returnRefund (eur 80000) ⟨2020, 1, 1⟩ ⟨2021, 1, 1⟩ < eur 40000

-- Art. 41: engines
#guard lengthBand 1200 == .upTo12
#guard lengthBand 1400 == .to18
#guard lengthBand 1800 == .to18
#guard lengthBand 2000 == .to24
#guard lengthBand 2600 == .over24
#guard engineOk 900 150 150
#guard !engineOk 900 150 151
#guard engineOk 1400 300 240
#guard !engineOk 1400 300 241
#guard engineOk 2000 500 350
#guard !engineOk 2000 500 360
#guard !engineOk 2600 500 100
#guard groupEngineOk .to18 [(300, 280), (300, 200)]
#guard !groupEngineOk .to18 [(300, 290), (300, 200)]
#guard engineSupportOk trawler14m 300 240 true true true
#guard !engineSupportOk seiner20m 500 350 true true true
#guard !engineSupportOk trawler14m 300 240 true false true
#guard engineCeiling (eur 20000000) == eur 1500000
#guard engineCeiling (eur 100000000) == eur 3000000
#guard smallScalePriorityAmount (eur 1500000) == eur 900000
#guard qualityInvestmentOk true 60
#guard !qualityInvestmentOk false 200

-- Art. 66 and C-386/18
#guard pmpCap (eur 2500000) == eur 300000
#guard advanceOk (eur 300000) (eur 150000)
#guard !advanceOk (eur 300000) (eur 100000)
#guard !refusalPermitted .noNationalProcedure
#guard pmpSelectable ⟨2015, 1, 1⟩

-- Art. 67: storage aid
def poMackerel : StorageClaim :=
  ⟨.covid, eur 180000, eur 200000, 400, 2000, eur 1000000, ⟨2020, 5, 10⟩, true⟩
#guard poMackerel.ok
#guard !({ poMackerel with stored := 600 } : StorageClaim).ok
#guard !({ poMackerel with aid := eur 210000, costs := eur 250000 } : StorageClaim).ok
#guard !({ poMackerel with expenditure := ⟨2021, 2, 1⟩ } : StorageClaim).ok
#guard ({ poMackerel with cause := .russiaWar, expenditure := ⟨2022, 5, 1⟩ } : StorageClaim).ok
#guard !({ poMackerel with released := false } : StorageClaim).ok

-- Art. 94: co-financing
#guard maxRateBp (.general .fisheries) false == 7500
#guard maxRateBp (.general .cohesion) true == 8500
#guard rateOk (.general .aquaculture) false 5000
#guard !rateOk (.general .aquaculture) false 1500
#guard rateOk .fleetAdjustment false 5000
#guard !rateOk .fleetAdjustment false 4000
#guard rateOk .controlOther false 9000
#guard rateOk .dataCollection false 8000
#guard rateOk .storageAid false 10000
#guard contribution (eur 1000000) 7500 == eur 750000
#guard CessationCase.plan.support == .fleetAdjustment
#guard CessationCase.russiaWar.support == .general .fisheries

-- Art. 95 and Annex I: aid intensity
#guard maxIntensityBp none false [.outermost] == 8500
#guard maxIntensityBp none false [.producerOrg, .nonSme] == 5500
#guard maxIntensityBp none false [.controlSmallScale] == 9000
#guard maxIntensityBp none false [.engine, .nonSme] == 1000
#guard maxIntensityBp none true [] == 10000
#guard maxIntensityBp (some .dataCollection) false [] == 10000

end EuLaw.Fisheries.EMFF.Tests
