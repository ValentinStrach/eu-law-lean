import EuLawLean.Energy.InterTSOCompensation

/-!
# Tests: Commission Regulation (EU) No 838/2010 (inter-TSO compensation and charging)

Worked cases for the dates (Art. 3 and Annex, point A.1.3), transits (point A.1.6), net flows
(point A.1.7), losses (point A.4), the infrastructure sum and its apportionment (point A.5),
contributions (point A.6), the use fee (point A.7) and the producer charge ranges (Part B).
Energy in MWh, money in euro cents.
-/

namespace EuLaw.Energy.InterTSOCompensationTests

open EuLaw.Time EuLaw.Energy.InterTSOCompensation

/-! ## Art. 3 and point A.1.3: dates -/

#guard entryIntoForce == ⟨2010, 10, 14⟩
#guard decide (entryIntoForce < application)
#guard assessmentTarget == ⟨2013, 3, 3⟩
-- A calendar-year period ending on 31 December 2011 is settled by 30 June 2012.
#guard paymentDeadline ⟨2011, 12, 31⟩ == ⟨2012, 6, 30⟩
#guard paymentInTime ⟨2011, 12, 31⟩ ⟨2012, 6, 30⟩
#guard !paymentInTime ⟨2011, 12, 31⟩ ⟨2012, 7, 1⟩

/-! ## Point A.1.6: transit in one hour -/

/-- A border with 20 % of the capacity allocated incompatibly: 500 MWh imported. -/
def icA : Interconnection := ⟨500, 0, 2000, false⟩
/-- A compatible border: 100 MWh imported, 600 MWh exported. -/
def icB : Interconnection := ⟨100, 600, 0, false⟩
/-- A border with a point 7.1 third country, half allocated incompatibly: 200 MWh imported. -/
def icC : Interconnection := ⟨200, 0, 5000, true⟩

#guard icA.countedImports == 400
#guard icC.countedImports == 200
#guard hourlyTransit [icA, icB, icC] == 600
-- Without the perimeter border, imports (500) fall below exports (600).
#guard hourlyTransit [icA, icB] == 500
-- Hourly summation: 600 in one hour, 0 in an import-only hour, below the period minimum.
#guard periodTransit [[icA, icB, icC], [icA]] == 600
#guard (⟨300, 300, 10000, false⟩ : Interconnection).countedExports == 0

/-! ## Point A.1.7: net flows -/

/-- Exports 1 000 to ITC countries, imports 400 from them, net imports of 200 from a point 7.1
    third country. -/
def fExp : Flows := ⟨1000, 400, 50, 250⟩

#guard fExp.netITC == 600
#guard fExp.netFlow == 400
-- Third-country flow in the same direction: no reduction.
#guard (⟨1000, 400, 250, 50⟩ : Flows).netFlow == 600
-- Net importer from ITC countries, exporting 900 net to the third country: fully offset.
#guard (⟨200, 700, 900, 0⟩ : Flows).netFlow == 0
#guard (⟨200, 700, 0, 0⟩ : Flows).netFlow == 500

/-! ## Points A.1.8 and A.4: load and losses -/

#guard (⟨6000, 1500, 500⟩ : Load).total == 8000
-- 1 200 MWh actual losses, 1 000 without transits, valued at EUR 50/MWh: EUR 10 000.
#guard lossCompensation 1200 1000 (some 5000) 4000 == 1000000
-- No approved basis: the ENTSO for Electricity estimate of EUR 40/MWh applies.
#guard lossCompensation 1200 1000 none 4000 == 800000
-- Transits reducing losses by 100 MWh give a negative amount.
#guard lossCompensation 900 1000 (some 5000) 4000 == -500000

/-! ## Point A.5: infrastructure compensation -/

#guard annualInfraSum false (some 5000000000) == 10000000000
#guard annualInfraSum true none == 10000000000
#guard annualInfraSum true (some 5000000000) == 5000000000
#guard effectiveInfraSum 10000000000 (some 9000000000) false == 10000000000
#guard effectiveInfraSum 10000000000 (some 9000000000) true == 9000000000

/-- Three systems: transits 100, 300 and 0 MWh, loads 900, 700 and 500 MWh. -/
def tsos : List TsoData := [⟨100, 900⟩, ⟨300, 700⟩, ⟨0, 500⟩]

-- Transit factors 1/4 and 3/4, load factors 10/100 and 90/100:
-- 0.75 * 0.25 + 0.25 * 0.1 = 21.25 % and 0.75 * 0.75 + 0.25 * 0.9 = 78.75 % of EUR 100 million.
#guard infraCompensation 10000000000 tsos == [2125000000, 7875000000, 0]
#guard (infraCompensation 10000000000 tsos).sum == 10000000000
#guard (tsos.map (infraWeight tsos)).sum == 4 * totalTransit tsos * totalLf tsos

/-! ## Point A.6: contributions -/

-- Net flows 400, 600 and 1 000 MWh share EUR 100 million as 20 %, 30 % and 50 %.
#guard contributions 10000000000 [fExp, ⟨1000, 400, 250, 50⟩, ⟨0, 1000, 0, 0⟩] ==
  [2000000000, 3000000000, 5000000000]
-- Rounding: EUR 1 shared in three equal parts leaves one cent unpaid.
#guard contributions 100 [⟨1, 0, 0, 0⟩, ⟨1, 0, 0, 0⟩, ⟨1, 0, 0, 0⟩] == [33, 33, 33]
-- Losses of EUR 50 000 and minus EUR 1 000, the default sum, EUR 3 million of use fees.
#guard amountToRaise [5000000, -100000] 10000000000 300000000 == 9704900000

/-! ## Point A.7: transmission system use fee -/

-- About EUR 97 million over 50 TWh of projected net flows: EUR 1,94 per MWh.
#guard useFee 9704900000 50000000 == 194
#guard useFeeCharge 194 1000 == 194000
#guard useFeeCharge (useFee 9704900000 50000000) 1000 ≤ portion 9704900000 1000 50000000
#guard (ThirdCountryTso.mk false false false).useFee
#guard !(ThirdCountryTso.mk false true true).useFee
#guard (ThirdCountryTso.mk false true false).multiPartyEligible
#guard !(ThirdCountryTso.mk true false false).useFee
#guard (ThirdCountryTso.mk true false false).useFeeLiteral
#guard accessChargesLawful 0 && !accessChargesLawful 1

/-! ## Part B: producer charges -/

/-- 500 TWh injected, EUR 0,40/MWh of tariff charges, plus excluded connection, ancillary and
    loss charges. -/
def german : ProducerCharges := ⟨20000000000, 3000000000, 500000000, 100000000, 500000000⟩

#guard withinRange (.ms .DE) german
#guard german.average == 40
-- EUR 1,00/MWh: outside the general range, inside the Nordic one.
#guard !withinRange (.ms .DE) { german with tariff := 50000000000 }
#guard withinRange (.ms .SE) { german with tariff := 50000000000 }
-- EUR 2,10/MWh: outside the Romanian range, inside the Irish and Northern Irish ones.
#guard !withinRange (.ms .RO) { german with tariff := 105000000000 }
#guard withinRange (.ms .IE) { german with tariff := 105000000000 }
#guard withinRange .northernIreland { german with tariff := 105000000000 }
-- Negative charges (payments to producers) are outside every range.
#guard !withinRange .greatBritain { german with tariff := -1 }
-- Exactly 0,50 EUR/MWh is still within the range.
#guard withinRange (.ms .FR) { german with tariff := 25000000000 }
#guard !withinRange (.ms .FR) { german with tariff := 25000000001 }
#guard cap (.ms .FI) == 120 && cap (.ms .DE) == 50

end EuLaw.Energy.InterTSOCompensationTests
