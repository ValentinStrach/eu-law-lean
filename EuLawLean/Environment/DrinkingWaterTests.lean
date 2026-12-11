import EuLawLean.Environment.DrinkingWater

/-! Tests for Directive (EU) 2020/2184 on the quality of water intended for human consumption
(recast), original text 32020L2184. -/

namespace EuLaw.Environment.DrinkingWater

open EuLaw.Time

-- Art. 27: entry into force; Arts. 23, 24, 25 and 26: dates.
#guard entryIntoForce == ⟨2021, 1, 12⟩
#guard transpositionDeadline == ⟨2023, 1, 12⟩
#guard penaltiesNotificationDeadline == transpositionDeadline
#guard repealDate == ⟨2023, 1, 13⟩
#guard transitionalDeadline == ⟨2026, 1, 12⟩
#guard leadChromiumDate == ⟨2036, 1, 12⟩

-- Art. 4(3): leakage; the delegated act adopted on 12 January 2028 gives an action plan by 2030.
#guard leakageActionPlanDeadline ⟨2028, 1, 12⟩ == ⟨2030, 1, 12⟩
#guard leakageAssessmentCovers 10000000 0
#guard leakageAssessmentCovers 0 50000
#guard !leakageAssessmentCovers 9999999 49999

-- Art. 7: first assessments and six-year reviews.
#guard RiskAssessment.catchment.firstDeadline == ⟨2027, 7, 12⟩
#guard RiskAssessment.supplySystem.firstDeadline == ⟨2029, 1, 12⟩
#guard RiskAssessment.domesticDistribution.firstDeadline == ⟨2029, 1, 12⟩
#guard RiskAssessment.catchment.reviewDue ⟨2027, 7, 12⟩ == ⟨2033, 7, 12⟩

-- Arts. 11, 13, 18, 19 and 21: other dates.
#guard positiveListsDeadline == ⟨2025, 1, 12⟩
#guard dataSetDeadline .supplySystem == none
#guard dataSetDeadline .catchment == some ⟨2027, 7, 12⟩
#guard firstWatchListDeadline == ⟨2022, 1, 12⟩
#guard evaluationDeadline == ⟨2035, 1, 12⟩
#guard delegationPeriodEnd 0 == ⟨2026, 1, 12⟩
#guard delegationPeriodEnd 1 == ⟨2031, 1, 12⟩
#guard objectionPeriodMonths true == 4

-- Annex I, Part A: any E. coli or enterococcus fails; bottled water counts per 250 ml.
def tapWater : Conditions := {}
def bottledWater : Conditions := { bottled := true }
#guard complies tapWater ⟨2027, 3, 1⟩ .eColi 0
#guard !complies tapWater ⟨2027, 3, 1⟩ .eColi 1
#guard !complies bottledWater ⟨2027, 3, 1⟩ .intestinalEnterococci 2
#guard sampleVolumeMl bottledWater .eColi == some 250
#guard sampleVolumeMl tapWater .eColi == some 100

-- Annex I, Part B: arsenic 10 µg/l, nitrate 50 mg/l, Bisphenol A 2,5 µg/l, uranium 30 µg/l.
#guard complies tapWater ⟨2027, 3, 1⟩ .arsenic (ug 10)
#guard !complies tapWater ⟨2027, 3, 1⟩ .arsenic (ug 11)
#guard complies tapWater ⟨2027, 3, 1⟩ .nitrate (mg 50)
#guard !complies tapWater ⟨2027, 3, 1⟩ .nitrate (mg 51)
#guard !complies tapWater ⟨2027, 3, 1⟩ .bisphenolA (ng 2600)
#guard maxValue tapWater ⟨2027, 3, 1⟩ .uranium == some (ug 30)
#guard maxValue tapWater ⟨2027, 3, 1⟩ .benzoAPyrene == some (ng 10)
#guard maxValue tapWater ⟨2027, 3, 1⟩ .copper == some (mg 2)
#guard maxValue tapWater ⟨2027, 3, 1⟩ .trihalomethanesTotal == some (ug 100)

-- Annex I, Part B notes: the alternative values.
#guard maxValue { highBoron := true } ⟨2027, 3, 1⟩ .boron == some (ug 2400)
#guard maxValue tapWater ⟨2027, 3, 1⟩ .boron == some (ug 1500)
#guard maxValue { chlorateDisinfection := true } ⟨2027, 3, 1⟩ .chlorate == some (ug 700)
#guard maxValue tapWater ⟨2027, 3, 1⟩ .chlorite == some (ug 250)
#guard maxValue { highSelenium := true } ⟨2027, 3, 1⟩ .selenium == some (ug 30)
#guard maxValue tapWater ⟨2027, 3, 1⟩ .pesticideAldrinGroup == some (ng 30)
#guard maxValue tapWater ⟨2027, 3, 1⟩ .pesticide == some (ng 100)

-- Annex I, Part B: lead 10 then 5 µg/l, chromium 50 then 25 µg/l, from 12 January 2036.
#guard complies tapWater ⟨2035, 12, 31⟩ .lead (ug 8)
#guard !complies tapWater ⟨2036, 1, 12⟩ .lead (ug 8)
#guard complies tapWater ⟨2036, 1, 12⟩ .lead (ug 5)
#guard complies tapWater ⟨2030, 6, 1⟩ .chromium (ug 40)
#guard !complies tapWater ⟨2036, 6, 1⟩ .chromium (ug 40)
#guard !complies tapWater ⟨2030, 6, 1⟩ .chromium (ug 51)
-- Part D lead stays at 10 µg/l after 2036.
#guard complies tapWater ⟨2037, 1, 1⟩ .leadDomestic (ug 8)
-- After 2036 lead in network water is also checked at the point of supply.
#guard compliancePoints .network ⟨2036, 1, 12⟩ .lead == [.tap, .pointOfSupplyToDomesticSystem]
#guard compliancePoints .network ⟨2030, 1, 12⟩ .lead == [.tap]
#guard compliancePoints .tanker ⟨2037, 1, 1⟩ .lead == [.tankerOutlet]

-- Art. 25: the eight parameters bind from 12 January 2026; no monitoring duty before.
#guard complies tapWater ⟨2025, 6, 1⟩ .bisphenolA (ug 5)
#guard !complies tapWater ⟨2026, 1, 12⟩ .bisphenolA (ug 5)
#guard !measurementRequired { potentialBlooms := true } ⟨2025, 6, 1⟩ .microcystinLR
#guard measurementRequired { potentialBlooms := true } ⟨2026, 6, 1⟩ .microcystinLR
#guard !measurementRequired tapWater ⟨2026, 6, 1⟩ .microcystinLR
#guard measurementRequired tapWater ⟨2025, 6, 1⟩ .arsenic

-- Annex I, Part B: PFAS. Sum of PFAS 0,10 µg/l; PFAS Total 0,50 µg/l only after the guidelines.
#guard !complies tapWater ⟨2026, 6, 1⟩ .sumOfPfas (ng 150)
#guard complies tapWater ⟨2026, 6, 1⟩ .pfasTotal (ng 900)
def pfasBoth : Conditions := { pfasGuidelines := true, pfasChoice := .both }
def pfasTotalOnly : Conditions := { pfasGuidelines := true, pfasChoice := .totalOnly }
#guard !complies pfasBoth ⟨2026, 6, 1⟩ .pfasTotal (ng 900)
#guard complies pfasTotalOnly ⟨2026, 6, 1⟩ .sumOfPfas (ng 150)
#guard !complies pfasTotalOnly ⟨2026, 6, 1⟩ .pfasTotal (ng 600)

-- Annex I, Part B: nitrate and nitrite condition and nitrite ex works.
#guard nitrateNitriteConditionMet (mg 40) (ug 500)
#guard !nitrateNitriteConditionMet (mg 45) (ug 500)
#guard nitriteExWorksMet (ug 100)
#guard !nitriteExWorksMet (ug 110)

-- Annex I, Part C: indicator parameters and pH.
#guard complies tapWater ⟨2027, 3, 1⟩ .hydrogenIon 70
#guard !complies tapWater ⟨2027, 3, 1⟩ .hydrogenIon 60
#guard !complies tapWater ⟨2027, 3, 1⟩ .hydrogenIon 96
#guard complies { bottled := true, bottledStillReducedPh := true } ⟨2027, 3, 1⟩ .hydrogenIon 50
#guard !complies tapWater ⟨2027, 3, 1⟩ .iron (ug 250)
#guard maxValue tapWater ⟨2027, 3, 1⟩ .conductivity == some 2500
#guard maxValue tapWater ⟨2027, 3, 1⟩ .turbidity == none
#guard !measurementRequired { tocAnalysed := true } ⟨2027, 3, 1⟩ .oxidisability
#guard !measurementRequired { litresPerDay := 5000000 } ⟨2027, 3, 1⟩ .totalOrganicCarbon

-- Annex I, Part D: Legionella below 1 000 CFU/l.
#guard complies tapWater ⟨2027, 3, 1⟩ .legionella 999
#guard !complies tapWater ⟨2027, 3, 1⟩ .legionella 1000

-- Art. 4(1): wholesome and clean; Part C does not count, nitrate and nitrite do.
def goodSample : List (Parameter × Nat) := [(.eColi, 0), (.arsenic, ug 3), (.nitrate, mg 20)]
def ironSample : List (Parameter × Nat) := [(.eColi, 0), (.iron, ug 400)]
def nitrogenSample : List (Parameter × Nat) := [(.nitrate, mg 45), (.nitrite, ug 500)]
def legionellaSample : List (Parameter × Nat) := [(.legionella, 5000)]
#guard wholesomeAndClean tapWater ⟨2027, 3, 1⟩ goodSample true true
#guard wholesomeAndClean tapWater ⟨2027, 3, 1⟩ ironSample true true
#guard !wholesomeAndClean tapWater ⟨2027, 3, 1⟩ nitrogenSample true true
#guard !wholesomeAndClean tapWater ⟨2027, 3, 1⟩ legionellaSample true true
#guard !wholesomeAndClean tapWater ⟨2027, 3, 1⟩ goodSample false true

-- Art. 5(2): national values may be stricter, not laxer.
#guard nationalValueAllowed (ug 5) (ug 10)
#guard !nationalValueAllowed (ug 15) (ug 10)

-- Art. 2(1).
#guard WaterUse.cooking.humanConsumption
#guard WaterUse.foodBusiness.humanConsumption
#guard !WaterUse.otherUse.humanConsumption

-- Art. 3: scope.
def mineralWater : Supply := { kind := .naturalMineral, litresPerDay := 50000, persons := 0 }
def farmWell : Supply := { litresPerDay := 2000, persons := 6, individualSupply := true }
def campsite : Supply := { litresPerDay := 8000, persons := 120, commercialOrPublic := true }
def ferry : Supply := { litresPerDay := 200000, persons := 1500, desalinatingPassengerVessel := true }
def townSupply : Supply := { litresPerDay := 5000000, persons := 30000 }
#guard !articleApplies mineralWater false false 4
#guard farmWell.smallIndividualExemptible
#guard !articleApplies farmWell false true 4
#guard articleApplies farmWell false false 4
#guard exemptionInformationDuty farmWell true
#guard !campsite.smallIndividualExemptible
#guard campsite.smallCommercial
#guard articleApplies campsite true true 15
#guard !articleApplies campsite true true 9
#guard articleApplies ferry false false 9
#guard !articleApplies ferry false false 15
#guard articleApplies townSupply true true 16
#guard !articleApplies townSupply true true 29
#guard bottledPartApplies true .B
#guard !bottledPartApplies true .A
#guard bottledPartApplies false .A

-- Art. 6(1): points of compliance.
#guard pointOfCompliance .tanker == .tankerOutlet
#guard pointOfCompliance .bottled == .bottlingPoint
#guard pointOfCompliance .foodBusiness == .pointOfUse
#guard art6_2Deemed .network .lead true
#guard !art6_2Deemed .tanker .lead true
#guard !art6_2Deemed .network .legionella true

-- Art. 9(6): risk assessment exemption between 10 and 100 m3 or 50 and 500 people.
#guard supplyRiskAssessmentExemptible 50000 400 true
#guard !supplyRiskAssessmentExemptible 500000 2000 true
#guard !supplyRiskAssessmentExemptible 50000 400 false

-- Art. 14: remedial action.
def leadFromPipes : Failure := { parameter := .lead, dueToDomesticSystem := true }
def ironExceedance : Failure := { parameter := .iron }
def ironHealthRisk : Failure := { parameter := .iron, healthRisk := true }
def legionellaFailure : Failure := { parameter := .legionella }
def trivialCopper : Failure := { parameter := .copper, trivial := true }
#guard !remedialUnder14_2 leadFromPipes
#guard restrictionRequired leadFromPipes
#guard !actionRequired ironExceedance
#guard actionRequired ironHealthRisk
#guard includesArt10_3Measures legionellaFailure
#guard !potentialDanger trivialCopper
#guard remedialUnder14_2 trivialCopper

-- Art. 15: derogations.
def firstArsenic : DerogationRequest :=
  { parameter := some .arsenic, ground := .newCatchment, durationMonths := 36 }
def tooLong : DerogationRequest :=
  { parameter := some .arsenic, ground := .newCatchment, durationMonths := 48 }
def eColiDerogation : DerogationRequest :=
  { parameter := some .eColi, ground := .newPollution, durationMonths := 12 }
def secondUnforeseen : DerogationRequest :=
  { parameter := some .nitrate, ground := .unforeseenSituation, durationMonths := 12,
    previousDerogations := 1, exceptional := true, communicatedToCommission := true }
def secondNotCommunicated : DerogationRequest :=
  { parameter := some .nitrate, ground := .newPollution, durationMonths := 12,
    previousDerogations := 1, exceptional := true }
def nationalParameter : DerogationRequest :=
  { parameter := none, ground := .newPollution, durationMonths := 24 }
#guard derogationAllowed firstArsenic
#guard !derogationAllowed tooLong
#guard !derogationAllowed eColiDerogation
#guard !derogationAllowed secondUnforeseen
#guard !derogationAllowed secondNotCommunicated
#guard derogationAllowed secondArsenicDerogation
#guard derogationAllowed nationalParameter
-- A Part C parameter (iron) cannot be derogated from.
def ironDerogation : DerogationRequest :=
  { parameter := some .iron, ground := .newPollution, durationMonths := 24 }
#guard !derogationAllowed ironDerogation
#guard derogationEnd ⟨2027, 3, 1⟩ 36 == ⟨2030, 3, 1⟩
#guard trivialRouteAvailable true 20 10
#guard !trivialRouteAvailable true 20 31
#guard !trivialRouteAvailable true 45 0
#guard !populationInformed true false
#guard populationInformed false false

-- Arts. 13(8), 17(2) and 18(1)(d).
#guard watchListMeasuresConsidered 120 100
#guard !watchListMeasuresConsidered 80 100
#guard AnnualInformation.complete ⟨true, true, false, false, true⟩ false
#guard !AnnualInformation.complete ⟨true, true, false, false, true⟩ true
#guard incidentInDataSet true 11 1000
#guard !incidentInDataSet true 10 5000
#guard !incidentInDataSet true 20 999

-- Art. 26(2): derogations under Directive 98/83/EC.
#guard oldDerogationContinues ⟨2024, 6, 30⟩
#guard !oldDerogationContinues ⟨2022, 12, 31⟩
#guard !oldDerogationRenewable true
#guard oldDerogationRenewable false

end EuLaw.Environment.DrinkingWater
