import EuLawLean.Climate.FGases

/-!
# Tests for Regulation (EU) 2024/573 (F-gas Regulation)

GWP values, thresholds, dates and quantities are those of the Regulation. The blend
compositions (R-404A, R-410A, R-407C, R-454B) are the usual industry compositions, not taken from
the Regulation; equipment, prices and quota figures are illustrative.
-/

namespace EuLaw.Climate.FGasesTests

open EuLaw.Time
open EuLaw.Climate.FGases

-- Annexes I and II: number of substances per section; Annex III: 44 entries.
#guard (Substance.all.filter (·.section == .i1)).length == 19
#guard (Substance.all.filter (·.section == .i2)).length == 9
#guard (Substance.all.filter (·.section == .i3)).length == 2
#guard (Substance.all.filter (·.section == .ii1)).length == 10
#guard (Substance.all.filter (·.section == .ii2)).length == 4
#guard (Substance.all.filter (·.section == .ii3)).length == 2
#guard annexIIITable.length == 44

-- Annex I: every GWP is known; only HFC-1132 (Annex II, ">1") has none.
#guard (Substance.all.filter (fun s => s.gwp.isNone)) == [.hfc1132]
#guard Substance.hfc134a.gwp == some 1430000
#guard Substance.hfc32.gwp == some 675000
#guard Substance.hfc23.gwp == some 14800000
#guard Substance.sf6.gwp == some 24300000
#guard Substance.hfc1234yf.gwp == some 501
#guard Substance.desflurane.gwp == some 2590000
#guard Component.gwp (.annexIII "HFE-449s1 (HFE-7100)") == some 460000
#guard Component.gwp (.annexIII "not listed") == none
#guard Component.gwp (.nonFluorinated .propane) == some 20

-- Annex VI: the worked example gives 13,0.
#guard mixtureGwp annexVIExample == some 13000
#guard annexVIExample.wellFormed

-- Annex VI: common blends.
def r404A : Mixture := [(.listed .hfc125, 4400), (.listed .hfc143a, 5200), (.listed .hfc134a, 400)]
def r410A : Mixture := [(.listed .hfc32, 5000), (.listed .hfc125, 5000)]
def r407C : Mixture := [(.listed .hfc32, 2300), (.listed .hfc125, 2500), (.listed .hfc134a, 5200)]
def r454B : Mixture := [(.listed .hfc32, 6890), (.listed .hfc1234yf, 3110)]
def r1234yf : Mixture := [(.listed .hfc1234yf, 10000)]
def r290 : Mixture := [(.nonFluorinated .propane, 10000)]

#guard mixtureGwp r404A == some 3921600
#guard mixtureGwp r410A == some 2087500
#guard mixtureGwp r407C == some 1773850
#guard mixtureGwp r454B == some 465230
#guard mixtureGwp [(.listed .hfc1132, 5000), (.listed .hfc32, 5000)] == none
#guard r404A.isHFC && r454B.isHFC && !r1234yf.isHFC && !r290.isHFC
#guard (Gas.ofMixture r290).map (·.fgas) == some false
#guard (Gas.ofMixture r1234yf).map (fun g => g.fgas && !g.annexI) == some true

-- Art. 3(3): 1 kg of R-404A is 3 921 kg CO2e; 5 tonnes are reached at 1 275 g.
#guard co2eKg 1000 3921600 == 3921
#guard atLeastTonnes 1275 3921600 5
#guard !atLeastTonnes 1274 3921600 5
#guard co2eTonnesRounded 20000 3921600 == 78

-- Art. 5: fixtures (GWP of R-32 675, R-410A 2 087,5, R-404A 3 921,6, SF6 24 300).
def splitR32 : Equipment := { type := .stationary .airConditioning, annexIGrams := 1200, annexIGwp := 675000 }
def shopFridge : Equipment := { type := .stationary .refrigeration, annexIGrams := 20000, annexIGwp := 3921600 }
def shopFridgeLds : Equipment := { shopFridge with leakDetection := true }
def ac2kg : Equipment := { type := .stationary .airConditioning, annexIGrams := 2000, annexIGwp := 2087500 }
def ac3kg : Equipment := { type := .stationary .airConditioning, annexIGrams := 3000, annexIGwp := 2087500 }
def hermetic4kg : Equipment := { ac3kg with annexIGrams := 4000, hermeticLabelled := true }
def hermetic5kg : Equipment := { ac3kg with annexIGrams := 5000, hermeticLabelled := true }
def homeFreezer : Equipment := { type := .stationary .refrigeration, annexIGrams := 2900, annexIGwp := 3921600, hermeticLabelled := true, residential := true }
def officeFreezer : Equipment := { homeFreezer with residential := false }
def sf6Gear : Equipment := { type := .stationary .switchgear, annexIGrams := 10000, annexIGwp := 24300000 }
def sf6GearMonitored : Equipment := { sf6Gear with switchgearMonitoring := true }
def sf6GearLowLeak : Equipment := { sf6Gear with switchgearLowLeakage := true }
def sf6GearSmall : Equipment := { sf6Gear with annexIGrams := 5000 }
def reefer : Equipment := { type := .mobile .lightDutyContainerWagon, annexIGrams := 5000, annexIGwp := 3921600 }
def truck : Equipment := { reefer with type := .mobile .truckTrailer }
def yfAc : Equipment := { type := .stationary .airConditioning, annexIIGrams := 1000 }
def foamBoard : Equipment := { shopFridge with inFoam := true }
def bigSf6 : Equipment := { type := .stationary .switchgear, annexIGrams := 30000, annexIGwp := 24300000, installed := ⟨2018, 5, 1⟩ }
def oldSf6 : Equipment := { bigSf6 with installed := ⟨2016, 5, 1⟩ }

-- Art. 5(1), (6): thresholds and frequencies.
#guard splitR32.leakCheckMonths ⟨2026, 1, 1⟩ == none
#guard shopFridge.leakCheckMonths ⟨2026, 1, 1⟩ == some 6
#guard shopFridgeLds.leakCheckMonths ⟨2026, 1, 1⟩ == some 12
#guard ac2kg.leakCheckMonths ⟨2026, 1, 1⟩ == none
#guard ac3kg.leakCheckMonths ⟨2026, 1, 1⟩ == some 12
#guard bigRefrigeration.leakCheckMonths ⟨2026, 1, 1⟩ == some 3
#guard ({ bigRefrigeration with leakDetection := true } : Equipment).leakCheckMonths ⟨2026, 1, 1⟩ == some 6
#guard yfAc.leakCheckMonths ⟨2026, 1, 1⟩ == some 12
#guard foamBoard.leakCheckMonths ⟨2026, 1, 1⟩ == none

-- Art. 5(1), second and third subparagraphs: hermetic and residential exemptions.
#guard hermetic4kg.leakCheckMonths ⟨2026, 1, 1⟩ == none
#guard hermetic5kg.leakCheckMonths ⟨2026, 1, 1⟩ == some 12
-- Assumption: the 3 kg residential rule adds to the 10 tonne limit; 4 kg of R-410A at home is not checked.
#guard ({ hermetic4kg with residential := true } : Equipment).leakCheckMonths ⟨2026, 1, 1⟩ == none
-- Counterexample: 11,4 tonnes CO2e, hermetic, yet no check in a home (below 3 kg).
#guard homeFreezer.leakCheckMonths ⟨2026, 1, 1⟩ == none
#guard officeFreezer.leakCheckMonths ⟨2026, 1, 1⟩ == some 12

-- Art. 5(1), fourth subparagraph: switchgear exemptions.
#guard sf6Gear.leakCheckMonths ⟨2026, 1, 1⟩ == some 6
#guard sf6GearMonitored.leakCheckMonths ⟨2026, 1, 1⟩ == none
#guard sf6GearLowLeak.leakCheckMonths ⟨2026, 1, 1⟩ == none
#guard sf6GearSmall.leakCheckMonths ⟨2026, 1, 1⟩ == none

-- Art. 5(5): mobile equipment of points (b) and (c) only from 12 March 2027.
#guard reefer.leakCheckMonths ⟨2027, 3, 11⟩ == none
#guard reefer.leakCheckMonths ⟨2027, 3, 12⟩ == some 12
#guard truck.leakCheckMonths ⟨2026, 1, 1⟩ == some 12

-- Art. 5(3), (4), (7).
#guard checkerQualification (.stationary .refrigeration) == .certificate
#guard checkerQualification (.mobile .vehicleAirCon) == .trainingAttestation
#guard deemedFulfilled (.stationary .fireProtection) true true false
#guard !deemedFulfilled (.stationary .fireProtection) true false false

-- Art. 6: leakage detection systems.
#guard bigRefrigeration.ldsRequired && bigRefrigeration.ldsCheckMonths == some 12
#guard !shopFridge.ldsRequired
#guard bigSf6.ldsRequired && bigSf6.ldsCheckMonths == some 72
#guard !oldSf6.ldsRequired

-- Art. 4(5): check after a repair.
#guard recheckLatest ⟨2026, 1, 31⟩ == ⟨2026, 2, 28⟩
#guard recheckValid false 30 ⟨2026, 1, 15⟩ ⟨2026, 2, 10⟩
#guard !recheckValid false 12 ⟨2026, 1, 15⟩ ⟨2026, 1, 16⟩
#guard recheckValid true 0 ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩
#guard !recheckValid false 100 ⟨2026, 1, 15⟩ ⟨2026, 2, 16⟩

-- Art. 7: records.
#guard (recordItems false).length == 6 && (recordItems true).length == 7
#guard recordsRequired shopFridge ⟨2026, 1, 1⟩ && !recordsRequired splitR32 ⟨2026, 1, 1⟩
#guard retentionMonths false == some 60 && retentionMonths true == none
#guard retainUntil ⟨2026, 3, 1⟩ == ⟨2031, 3, 1⟩

-- Art. 11 and Annex IV: fixtures.
def gasOf (m : Mixture) : Gas := (Gas.ofMixture m).getD {}
def fridge134a : Product := { kind := .domesticFridge, gas := gasOf [(.listed .hfc134a, 10000)] }
def fridgeR600a : Product := { kind := .domesticFridge, gas := gasOf [(.nonFluorinated .isobutane, 10000)] }
def monoblock410A : Product := { kind := .selfContainedAC, gas := gasOf r410A, capacityW := 8000 }
def monoblockR290 : Product := { monoblock410A with gas := gasOf r290 }
def monoblockR32 : Product := { monoblock410A with gas := gasOf [(.listed .hfc32, 10000)] }
def monoblockR32Safety : Product := { monoblockR32 with safety := true }
def splitR32Small : Product := { kind := .split, gas := gasOf [(.listed .hfc32, 10000)], capacityW := 7000, chargeGrams := 1000, singleSplit := true, airToAir := true }
def split410A : Product := { splitR32Small with gas := gasOf r410A }
def splitR32Big : Product := { kind := .split, gas := gasOf [(.listed .hfc32, 10000)], capacityW := 20000 }
def chiller134a : Product := { kind := .chiller, gas := gasOf [(.listed .hfc134a, 10000)], capacityW := 50000 }
def chiller1234ze : Product := { chiller134a with gas := gasOf [(.listed .hfc1234ze, 10000)] }
def multipack404A : Product := { kind := .multipack, gas := gasOf r404A, capacityW := 60000 }
def multipackCascade : Product := { kind := .multipack, gas := gasOf [(.listed .hfc134a, 10000)], capacityW := 60000, cascadePrimary := true }
def aerosol152a : Product := { kind := .technicalAerosol, gas := gasOf [(.listed .hfc152a, 10000)] }
def inhalerAerosol : Product := { aerosol152a with medical := true }
def fireFm200 : Product := { kind := .fireProtection, gas := gasOf [(.listed .hfc227ea, 10000)] }
def fireFm200Safety : Product := { fireFm200 with safety := true }
def commercialR404A : Product := { kind := .commercialFridge, gas := gasOf r404A }

#guard !placingProhibited fridge134a ⟨2014, 12, 31⟩
#guard placingProhibited fridge134a ⟨2015, 1, 1⟩
#guard !placingProhibited fridgeR600a ⟨2026, 6, 1⟩
#guard !placingProhibited monoblock410A ⟨2026, 12, 31⟩
#guard placingProhibited monoblock410A ⟨2027, 1, 1⟩
#guard prohibitingPoints monoblock410A ⟨2027, 1, 1⟩ == ["8(b)"]
#guard !placingProhibited monoblockR290 ⟨2035, 1, 1⟩
#guard placingProhibited monoblockR32 ⟨2027, 1, 1⟩
-- Point 8: safety requirements raise the limit to 750, also for point 8(c).
#guard !placingProhibited monoblockR32Safety ⟨2032, 6, 1⟩
#guard !placingProhibited splitR32Small ⟨2028, 12, 31⟩
#guard placingProhibited splitR32Small ⟨2029, 1, 1⟩
#guard placingProhibited split410A ⟨2025, 1, 1⟩
#guard prohibitingPoints split410A ⟨2025, 1, 1⟩ == ["9(a)"]
#guard !placingProhibited splitR32Big ⟨2032, 12, 31⟩
#guard placingProhibited splitR32Big ⟨2033, 1, 1⟩
#guard placingProhibited chiller134a ⟨2027, 1, 1⟩
#guard !placingProhibited chiller1234ze ⟨2035, 1, 1⟩
#guard placingProhibited multipack404A ⟨2022, 1, 1⟩
#guard !placingProhibited multipackCascade ⟨2026, 1, 1⟩
#guard !placingProhibited aerosol152a ⟨2029, 12, 31⟩
#guard placingProhibited aerosol152a ⟨2030, 1, 1⟩
#guard !placingProhibited inhalerAerosol ⟨2030, 1, 1⟩
#guard placingProhibited fireFm200 ⟨2025, 1, 1⟩
#guard !placingProhibited fireFm200Safety ⟨2025, 1, 1⟩
#guard !placingProhibited ({ commercialR404A with military := true } : Product) ⟨2026, 1, 1⟩
#guard prohibitingPoints commercialR404A ⟨2026, 1, 1⟩ == ["3(a)", "3(b)", "3(c)", "4"]
#guard annexIV.length == 43

-- Art. 22(3): export ban.
#guard exportBanned commercialR404A ⟨2025, 4, 1⟩ false
#guard !exportBanned commercialR404A ⟨2025, 3, 11⟩ false
#guard !exportBanned commercialR404A ⟨2025, 4, 1⟩ true
#guard !exportBanned monoblock410A ⟨2026, 6, 1⟩ false
#guard exportBanned monoblock410A ⟨2027, 6, 1⟩ false

-- Art. 12 and Art. 37(2).
#guard labelItems false false == [.containsFGas, .designation, .quantityCO2eAndGwp]
#guard (labelItems true true).length == 5
#guard labellingRegime ⟨2024, 12, 31⟩ == .reg517
#guard labellingRegime ⟨2025, 1, 1⟩ == .reg2024
#guard inAdvertising true 675000 && !inAdvertising true 146000

-- Art. 13(3) to (5): servicing.
def service404A : Servicing := { refrigeration := true, gwp := 3921600, chargeCO2e := 10000 * 3921600 }
def service404ABig : Servicing := { service404A with chargeCO2e := 50000 * 3921600 }
def service404AReclaimed : Servicing := { service404A with reclaimedLabelled := true }
def serviceAc422D : Servicing := { acOrHeatPump := true, gwp := 2729000 }
def serviceAcRecycled : Servicing := { serviceAc422D with recycledOwn := true }
def service134a : Servicing := { refrigeration := true, gwp := 1430000 }

#guard !service404A.banned ⟨2024, 6, 1⟩
#guard service404ABig.banned ⟨2024, 6, 1⟩
#guard service404A.banned ⟨2025, 1, 1⟩
#guard !service404AReclaimed.banned ⟨2029, 12, 31⟩
#guard service404AReclaimed.banned ⟨2030, 1, 1⟩
#guard !({ service404A with belowMinus50 := true } : Servicing).banned ⟨2026, 1, 1⟩
#guard !serviceAc422D.banned ⟨2025, 12, 31⟩
#guard serviceAc422D.banned ⟨2026, 1, 1⟩
#guard !serviceAcRecycled.banned ⟨2031, 12, 31⟩
#guard serviceAcRecycled.banned ⟨2032, 1, 1⟩
#guard !service134a.banned ⟨2031, 12, 31⟩
#guard service134a.banned ⟨2032, 1, 1⟩
#guard !({ service134a with reclaimedLabelled := true } : Servicing).banned ⟨2032, 1, 1⟩
#guard !({ service134a with chiller := true } : Servicing).banned ⟨2032, 1, 1⟩
#guard !({ service134a with nuclear := true } : Servicing).banned ⟨2032, 1, 1⟩

-- Art. 13(7), (8).
#guard sf6ServicingBanned ⟨2035, 1, 1⟩ false false false false
#guard !sf6ServicingBanned ⟨2035, 1, 1⟩ true false false false
#guard !sf6ServicingBanned ⟨2034, 12, 31⟩ false false false false
#guard desfluraneBanned ⟨2026, 1, 1⟩ false && !desfluraneBanned ⟨2026, 1, 1⟩ true
#guard !desfluraneBanned ⟨2025, 12, 31⟩ false

-- Art. 13(9) to (15): switchgear.
def mv12 : Switchgear := { kV := 12, gwp := 24300000 }
def mv12Procured : Switchgear := { kV := 12, gwp := 690000, procured := true, alternativeManufacturers := 1 }
def hv110 : Switchgear := { kV := 110, kA := 40, gwp := 24300000 }
def hv110High : Switchgear := { hv110 with kA := 63 }
def hv400 : Switchgear := { kV := 400, gwp := 24300000 }
def hv400Clean : Switchgear := { hv400 with gwp := 500 }

#guard !mv12.banned ⟨2025, 12, 31⟩
#guard mv12.banned ⟨2026, 6, 1⟩
#guard !({ mv12 with orderedBefore := true } : Switchgear).banned ⟨2026, 6, 1⟩
#guard !({ mv12 with relocated := true } : Switchgear).banned ⟨2026, 6, 1⟩
#guard !mv12Procured.banned ⟨2027, 6, 1⟩
#guard mv12Procured.banned ⟨2028, 6, 1⟩
#guard ({ kV := 36, gwp := 24300000 } : Switchgear).banStart == some ⟨2030, 1, 1⟩
#guard hv110.banStart == some ⟨2028, 1, 1⟩
#guard hv110High.banStart == some ⟨2032, 1, 1⟩
#guard hv400.banStart == some ⟨2032, 1, 1⟩
#guard !hv110.banned ⟨2027, 12, 31⟩ && hv110.banned ⟨2028, 1, 1⟩
#guard !hv400Clean.banned ⟨2040, 1, 1⟩
#guard ({ kV := 1, gwp := 24300000 } : Switchgear).banStart == none

-- Annex V: production rights.
#guard productionRights 1000000 2025 == 600000
#guard productionRights 1000000 2029 == 300000
#guard productionRights 1000000 2034 == 200000
#guard productionRights 1000000 2036 == 150000

-- Annex VII: maximum quantities.
#guard maxQuantity 2025 == 42874410 && maxQuantity 2026 == 42874410
#guard maxQuantity 2027 == 21665691 && maxQuantity 2030 == 9132097
#guard maxQuantity 2049 == 4200133 && maxQuantity 2050 == 0

-- Annex VIII: quota for a reference value of 1 000 000 tonnes CO2e.
#guard quotaA 1000000 2025 == 215949
#guard quotaA 1000000 2027 == 109125
#guard quotaA 1000000 2030 == 45996
#guard quotaA 1000000 2049 == 21155
#guard quotaA 1000000 2050 == 0
#guard quotaB 100000 2026 == 100000 && quotaB 100000 2027 == 85000
#guard quotaB 100000 2030 == 21300
#guard scaleDown [30000000, 20000000] 42874410 == [25724646, 17149764]
#guard scaleDown [100, 200] 42874410 == [100, 200]
#guard reserve 42874410 [25724646, 17000000] == 149764
#guard reserveShare 42874410 [25724646, 17000000] 4 == 37441

-- Art. 16(2), (4), Art. 12(14).
#guard quotaRequired none false false
#guard !quotaRequired (some .feedstock) true false
#guard quotaRequired (some .feedstock) false false
#guard !quotaRequired none false true

-- Art. 17(5), (7).
#guard quotaFeeCents 1000 == 300000
#guard paidQuota 1000 150000 == 500
#guard unpaidQuota ⟨2027, 11, 30⟩ == .redistributed
#guard unpaidQuota ⟨2028, 11, 30⟩ == .cancelled
#guard heatPumpTopUp 2026 == 4410247 && heatPumpTopUp 2029 == 1425536 && heatPumpTopUp 2030 == 0

-- Arts. 19(6) and 26.
#guard !art19Applies 9 && art19Applies 10
#guard art26_1Reports true 0 0 && !art26_1Reports false 1000 100 && art26_1Reports false 1001 0
#guard art26_4Reports 10 0 && !art26_4Reports 9 99
#guard auditRequired 1000 && !auditRequired 999
#guard reportDeadline 2025 == ⟨2026, 3, 31⟩ && auditDeadline 2025 == ⟨2026, 4, 30⟩

-- Art. 31(4), (5).
#guard maxFineFloor 1000000 false == 5000000
#guard maxFineFloor 1000000 (repeatedWithin (some ⟨2023, 5, 1⟩) ⟨2028, 5, 1⟩) == 8000000
#guard maxFineFloor 1000000 (repeatedWithin (some ⟨2023, 5, 1⟩) ⟨2028, 5, 2⟩) == 5000000
#guard reducedAllocations 100 [150, 80, 500] == [0, 30, 500]
#guard reducedAllocations 1000 [150, 80, 500] == [0, 0, 0]

-- Arts. 37 and 38.
#guard inForce == ⟨2024, 3, 11⟩
#guard !quotaFeeApplies ⟨2024, 12, 31⟩ && quotaFeeApplies ⟨2025, 1, 1⟩
#guard !reg517Repealed ⟨2024, 3, 10⟩ && reg517Repealed ⟨2024, 3, 11⟩
#guard reg517Art15ExemptionApplies ⟨2024, 12, 31⟩ && !reg517Art15ExemptionApplies ⟨2025, 1, 1⟩

end EuLaw.Climate.FGasesTests
