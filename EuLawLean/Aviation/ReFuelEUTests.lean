import EuLawLean.Aviation.ReFuelEU

/-!
# Regulation (EU) 2023/2405 (ReFuelEU Aviation): concrete cases

Airports, operators, suppliers and figures are hypothetical but realistic. Quantities in tonnes,
prices in euro cents per tonne, shares in basis points.
-/

namespace EuLaw.Aviation.ReFuelEU.Tests

open EuLaw.Time
open EuLaw.Aviation.ReFuelEU

-- Art. 3(1): a hub, a regional airport just below, an outermost-region airport, a cargo airport.
def hub : Airport := ⟨30000000, 500000, false, false⟩
def regional : Airport := ⟨800000, 1000, false, false⟩
def outermost : Airport := ⟨6000000, 20000, true, false⟩
def cargoHub : Airport := ⟨300000, 100001, false, false⟩
#guard hub.isUnionAirport
#guard !regional.isUnionAirport
#guard !outermost.isUnionAirport
#guard cargoHub.isUnionAirport
-- Art. 2(2): the regional airport opted in by its Member State.
#guard ({ regional with optedIn := true } : Airport).isUnionAirport

-- Art. 3(3): 500 passenger flights or 52 all-cargo flights.
#guard (Operator.mk 500 0 false).isAircraftOperator
#guard !(Operator.mk 499 51 false).isAircraftOperator
#guard (Operator.mk 0 52 false).isAircraftOperator
#guard (Operator.mk 10 0 true).isAircraftOperator
#guard flightCovered true false
#guard !flightCovered false false

-- Art. 2(2), third subparagraph: notified by 1 July 2026 for reporting period 2027.
#guard optInNotifiedInTime ⟨2026, 7, 1⟩ 2027
#guard !optInNotifiedInTime ⟨2026, 7, 2⟩ 2027
#guard reportingPeriodOf 2026 == 2025

-- Annex I: every boundary year.
#guard safShare 2024 == 0
#guard safShare 2025 == 200
#guard safShare 2029 == 200
#guard safShare 2030 == 600
#guard safShare 2034 == 600
#guard safShare 2035 == 2000
#guard safShare 2039 == 2000
#guard safShare 2040 == 3400
#guard safShare 2045 == 4200
#guard safShare 2049 == 4200
#guard safShare 2050 == 7000
#guard safShare 2070 == 7000
#guard synthMin 2029 == 0
#guard synthMin 2030 == 70
#guard synthMin 2031 == 70
#guard synthMin 2032 == 120
#guard synthMin 2033 == 120
#guard synthMin 2034 == 200
#guard synthMin 2035 == 500
#guard synthMin 2040 == 1000
#guard synthMin 2045 == 1500
#guard synthMin 2050 == 3500
#guard SynthPeriod.p2030_2031.average == 120
#guard SynthPeriod.p2032_2034.average == 200

-- Art. 4(1): a supplier at one airport in 2030: 100 000 t, 6 000 t SAF of which 700 t synthetic.
def s2030 : Supply := ⟨100000, 6000, 700⟩
#guard s2030.compliant 2030
#guard !({ s2030 with synthetic := 699 } : Supply).compliant 2030
#guard !({ s2030 with saf := 5999 } : Supply).compliant 2030

-- Art. 4(1), second sentence: 2030-2031 average met at 1,2 %, missed at 0,7 % each year.
#guard periodAverageMet .p2030_2031 [⟨100000, 6000, 1200⟩, ⟨100000, 6000, 1200⟩]
#guard !periodAverageMet .p2030_2031 [s2030, s2030]
-- Weighted: a low 2030 compensated by a high 2031.
#guard periodAverageMet .p2030_2031 [⟨100000, 6000, 700⟩, ⟨100000, 6000, 1700⟩]
-- 2032-2034: 1,2 %, 1,2 %, 2,0 % yearly minima give only 1,47 %, under 2,0 %.
def y2032 : Supply := ⟨100000, 6000, 1200⟩
def y2034 : Supply := ⟨100000, 6000, 2000⟩
#guard !periodAverageMet .p2032_2034 [y2032, y2032, y2034]

-- Art. 4(4) and (5): batches of a supplier with 100 000 t of fuel in 2025.
def batches : List Batch :=
  [ { kind := .advancedBiofuel, qty := 1000 },
    { kind := .otherBiofuel, qty := 5000 },
    { kind := .annexIXBBiofuel, feedstock := .soapStock, inAnnexIX := true, qty := 400 },
    { kind := .otherBiofuel, feedstock := .palmOrSoyDerived, qty := 2000 },
    { kind := .synthetic, qty := 300 },
    { kind := .lowCarbon, qty := 100 },
    { kind := .conventional, qty := 91200 } ]
-- Capped biofuels count only up to 3 000 t; palm is out; Annex IX soap stock is in.
#guard cappedBiofuelLimit 100000 == 3000
#guard eligibleSaf 100000 batches == 1000 + 400 + 300 + 100 + 3000
#guard eligibleSynthetic batches == 400
#guard !(Batch.mk .otherBiofuel .palmOrSoyDerived false 2000).counts
#guard (Batch.mk .annexIXBBiofuel .soapStock true 400).counts

-- Art. 15(1): in 2025 two airports, 0 % and 4 %, average 2 %: compliant on average only.
def airportA : Supply := ⟨50000, 0, 0⟩
def airportB : Supply := ⟨50000, 2000, 0⟩
#guard !airportA.compliant 2025
#guard supplierCompliant 2025 [airportA, airportB]
#guard !([airportA, airportB].all (·.compliant 2025))
-- The same pattern in 2035 (no flexibility), with 0 % and 40 % SAF: non-compliant.
#guard !supplierCompliant 2035 [⟨50000, 0, 0⟩, ⟨50000, 20000, 5000⟩]
#guard flexibilityApplies 2034
#guard !flexibilityApplies 2035
#guard !flexibilityApplies 2024

-- Art. 4(7), Art. 12(8): shortfall of the 2026 supplier above, carried into 2027.
#guard shareShortfall (safShare 2025) 0 50000 == 1000
#guard shareShortfall (safShare 2025) 1000 50000 == 0
#guard shareShortfall (safShare 2025) 999 50001 == 2
#guard carriedRequirement 2100 1000 == 3100
#guard makeUpBy .yearly 2026 = ⟨2027, 12, 31⟩
#guard makeUpBy .average2030_2031 2031 = ⟨2034, 12, 31⟩
#guard makeUpBy .average2032_2034 2034 = ⟨2035, 12, 31⟩

-- Art. 5(1), Art. 8(1)(c): 10 000 t required; the 90 % cliff.
def at90 : Uplift := ⟨10000, 9000, 0⟩
def below : Uplift := ⟨10000, 8999, 0⟩
def over : Uplift := ⟨10000, 10500, 0⟩
#guard at90.meets90 && at90.reportedNonTanked == 0
#guard !below.meets90
#guard below.reportedNonTanked == 1001
#guard below.fineable == 1001
#guard over.nonTanked == 0
-- Art. 5(2): 200 t tanked for fuel safety rules restores compliance.
def safety : Uplift := ⟨10000, 8900, 200⟩
#guard safety.compliant && !safety.meets90
#guard safety.fineable == 0
-- Art. 3(26): total over three airports; only the non-compliant one counts.
#guard totalNonTanked [at90, below, over] == 1001
#guard totalNonTanked [⟨10000, 8000, 300⟩, below] == 1700 + 1001

-- Art. 12(2): jet fuel at 750 EUR a tonne: floor 2 x 75 000 cents x 1 001 t.
#guard antiTankeringFineFloor 75000 (totalNonTanked [at90, below, over]) false == 150150000
#guard antiTankeringFineFloor 75000 1001 true == 0
-- Art. 12(4): SAF at 2 200 EUR, conventional at 750 EUR, 1 000 t short.
#guard safFineFloor 220000 75000 1000 == 290000000
#guard priceGap 75000 220000 == priceGap 220000 75000
-- Art. 12(5): e-SAF at 7 000 EUR, 300 t short on the yearly minimum; average short 500 t.
#guard synthFineFloor 700000 75000 300 == 375000000
#guard averageFineFloor 700000 75000 500 300 == 250000000
-- Art. 12(6): 50 t misreported.
#guard misinformationFineFloor 220000 75000 50 == 14500000

-- Art. 5(3): exemption requests.
def shortHop : ExemptionRequest :=
  ⟨600, false, some .operationalDifficulties, ⟨2026, 1, 10⟩, ⟨2026, 4, 10⟩, false⟩
#guard shortHop.admissible
#guard !({ shortHop with routeKm := 850 } : ExemptionRequest).admissible
def island1100 : ExemptionRequest := { shortHop with routeKm := 1100, islandNoSurfaceLink := true }
def island1200 : ExemptionRequest := { island1100 with routeKm := 1200 }
#guard island1100.admissible
#guard !island1200.admissible
#guard !({ shortHop with ground := none } : ExemptionRequest).admissible
#guard !({ shortHop with requested := ⟨2026, 1, 11⟩ } : ExemptionRequest).admissible
-- Art. 5(5): decision by 10 March 2026; 20 days of suspension push it to 30 March.
#guard decisionInTime ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 0
#guard !decisionInTime ⟨2026, 3, 11⟩ ⟨2026, 4, 10⟩ 0
#guard decisionInTime ⟨2026, 3, 30⟩ ⟨2026, 4, 10⟩ 20
#guard validityOk ⟨2026, 4, 10⟩ ⟨2027, 4, 10⟩
#guard !validityOk ⟨2026, 4, 10⟩ ⟨2027, 4, 11⟩
-- Art. 5(6): silence.
#guard silenceOutcome shortHop true = .rejected
#guard silenceOutcome { shortHop with renewal := true } true = .authorised
#guard silenceOutcome { shortHop with renewal := true } false = .rejected

-- Art. 5(9): published 1 August 2026, winter 2026 starts 25 October 2026 (more than two months).
#guard repealStart ⟨2026, 8, 1⟩ = .winter 2026
-- Published 1 September 2026: winter 2026 starts within two months, so summer 2027.
#guard repealStart ⟨2026, 9, 1⟩ = .summer 2027
#guard repealStart ⟨2026, 12, 11⟩ = .summer 2027
#guard repealStart ⟨2027, 2, 1⟩ = .winter 2027

-- Arts. 6 to 11: deadlines.
#guard airportMeasuresDue ⟨2026, 5, 4⟩ = ⟨2029, 5, 4⟩
#guard hydrogenReportDue 0 = ⟨2025, 3, 31⟩
#guard hydrogenReportDue 1 = ⟨2027, 3, 31⟩
#guard supplierInfoDue 2026 = ⟨2026, 2, 14⟩
#guard operatorReportDue 2026 = ⟨2026, 3, 31⟩
#guard !reportingDueIn 2024 && reportingDueIn 2025
#guard infoDueEndedPeriod ⟨2026, 1, 15⟩ = ⟨2026, 4, 15⟩
#guard infoDueOngoingPeriod ⟨2026, 12, 31⟩ = ⟨2027, 2, 14⟩
#guard requestTimely ⟨2026, 11, 16⟩ ⟨2026, 12, 31⟩
#guard !requestTimely ⟨2026, 11, 17⟩ ⟨2026, 12, 31⟩
#guard reattributionDecisionDue ⟨2026, 3, 1⟩ = ⟨2026, 9, 1⟩
#guard reattributionAppliesFrom ⟨2026, 9, 1⟩ = ⟨2027, 1, 1⟩
#guard responsibleState (some "FR") "NL" == "FR"
#guard responsibleState none "NL" == "NL"

-- Art. 9(1): one batch under the EU ETS and a national scheme is a double claim.
#guard noDoubleClaim [⟨1, 0⟩, ⟨2, 1⟩]
#guard !noDoubleClaim [⟨1, 0⟩, ⟨1, 1⟩]

-- Arts. 12, 14, 17, 18: dates.
#guard revenueReportDue 0 = ⟨2026, 9, 25⟩
#guard revenueReportDue 1 = ⟨2031, 9, 25⟩
#guard labelAppealDeadline ⟨2026, 12, 28⟩ = ⟨2027, 1, 7⟩
#guard commissionReportDue 0 = ⟨2027, 1, 1⟩
#guard commissionReportDue 1 = ⟨2031, 1, 1⟩
#guard articleAppliesFrom 5 = ⟨2025, 1, 1⟩
#guard articleAppliesFrom 14 = ⟨2024, 1, 1⟩
#guard inForce = ⟨2023, 11, 20⟩
#guard flexibilityReviewDue < exemptionGuidelinesDue
#guard exemptionGuidelinesDue < (⟨2025, 1, 1⟩ : Date)
-- Art. 12(3): request of 4 May 2026, no measures by 2029-05-05.
#guard airportBodyLiable ⟨2026, 5, 4⟩ ⟨2029, 5, 5⟩ false
#guard !airportBodyLiable ⟨2026, 5, 4⟩ ⟨2029, 5, 4⟩ false
#guard !airportBodyLiable ⟨2026, 5, 4⟩ ⟨2029, 5, 5⟩ true

end EuLaw.Aviation.ReFuelEU.Tests
