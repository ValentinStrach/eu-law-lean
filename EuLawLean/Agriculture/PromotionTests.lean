import EuLawLean.Agriculture.Promotion

/-!
# Tests for agricultural promotion, Regulation (EU) No 1144/2014

Realistic cases for brands and origin (Art. 4), eligible products and schemes (Art. 5), proposing
organisations and kinds of programme (Arts. 6 and 7), admissibility (Arts. 6(2) and 10), the
co-financing rates (Arts. 15 and 19), the Commission measures (Art. 9), the crisis link with the
CMO Regulation, and the dates of Arts. 22, 26, 29 and 30. Rates in basis points, amounts in cents.
-/

namespace EuLaw.Agriculture.Promotion.Tests

open EuLaw.Time
open EuLaw.Institutions
open EuLaw.Agriculture.Promotion

/-! ## Art. 4 -/

-- Three cheese brands of the proposing consortium, equally visible and smaller than the Union
-- message, on tasting material.
def threeBrands : BrandDisplay := ⟨true, 3, true, true, true, true, false⟩
-- A single brand without duly justified circumstances; the same with them.
def oneBrand : BrandDisplay := ⟨true, 1, true, true, true, true, false⟩
def oneBrandJustified : BrandDisplay := ⟨true, 1, true, true, true, true, true⟩
-- A brand larger than the Union message.
def bigBrand : BrandDisplay := ⟨true, 3, true, true, true, false, false⟩
-- A campaign with no brand at all.
def noBrand : BrandDisplay := ⟨true, 0, false, false, false, false, false⟩

#guard threeBrands.lawful
#guard !oneBrand.lawful
#guard oneBrandJustified.lawful
#guard !bigBrand.lawful
#guard noBrand.lawful
#guard !({ noBrand with overallNonBrandOriented := false } : BrandDisplay).lawful

-- "Made in Italy" on the same level as the Union message: lawful in Japan, not in Germany.
#guard originLawful .thirdCountry false false .sameLevel
#guard !originLawful .internal false false .sameLevel
#guard originLawful .internal false false .secondary
-- Parmigiano Reggiano (PDO): the registered origin may be mentioned without restriction.
#guard originLawful .internal false true .dominant
-- A campaign "buy French because it is French" is never lawful.
#guard !originLawful .thirdCountry true true .secondary

/-! ## Art. 5 -/

#guard Product.coverable .annexITFEU
#guard !Product.coverable .tobacco
#guard Product.coverable (.annexI .beer)
#guard Product.coverable (.annexI .cotton)
#guard Product.coverable (.spiritDrink true)
#guard !Product.coverable (.spiritDrink false)
#guard Product.coverable (.wine .pdoPgi)
#guard Product.coverable (.wine .varietyIndication)
#guard !Product.coverable (.wine .other)
#guard !Product.coverable .otherFood

-- A simple programme on PDO wine alone is not admissible; with cheese it is; a multi programme
-- on wine alone is.
#guard !productsOk .simple [.wine .pdoPgi]
#guard productsOk .simple [.wine .pdoPgi, .annexITFEU]
#guard productsOk .multi [.wine .pdoPgi]
-- Wine with PGI spirit drinks (point (c)) does not satisfy Art. 5(3)(a) for a simple programme.
#guard !productsOk .simple [.wine .pdoPgi, .spiritDrink true]
-- Fishery products alone are never admissible; with olive oil they are.
#guard !productsOk .multi [.fishery]
-- Literal reading: PDO wine and fish in a simple programme satisfy Art. 5(3)(a) and (c).
#guard productsOk .simple [.wine .pdoPgi, .fishery]
#guard productsOk .simple [.fishery, .annexITFEU]
-- Table wine without a variety indication spoils the programme.
#guard !productsOk .multi [.wine .other, .annexITFEU]
#guard !productsOk .multi []

-- Beer in the internal market: only scheme information or responsible consumption.
#guard !contentLawful .internal (.annexI .beer) .general
#guard contentLawful .internal (.annexI .beer) .responsibleConsumption
#guard contentLawful .internal (.wine .pdoPgi) .schemeInformation
#guard contentLawful .thirdCountry (.wine .pdoPgi) .general
#guard contentLawful .internal (.annexI .chocolate) .general

#guard Scheme.eligible .organic
#guard Scheme.eligible .outermostLogo
#guard !Scheme.eligible .other
#guard Scheme.registersOrigin .reg1151
#guard !Scheme.registersOrigin .organic

/-! ## Arts. 6 and 7 -/

def call2026 : Date := ⟨2026, 1, 15⟩
-- An Italian interbranch organisation, a French producer organisation, a Spanish public
-- promotion body established on 15 January 2024 and one established on 16 January 2024.
def itTrade : Proposer := ⟨.nationalTradeOrg, some .italy, true, false, false, ⟨1990, 1, 1⟩⟩
def itPO : Proposer := ⟨.producerOrg, some .italy, false, true, false, ⟨2005, 3, 1⟩⟩
def frPO : Proposer := ⟨.producerOrg, some .france, false, true, false, ⟨2010, 6, 1⟩⟩
def esBody : Proposer := ⟨.agriFoodBody, some .spain, false, false, true, ⟨2024, 1, 15⟩⟩
def esBodyLate : Proposer := ⟨.agriFoodBody, some .spain, false, false, true, ⟨2024, 1, 16⟩⟩
def euOrg : Proposer := ⟨.unionTradeOrg, none, true, false, false, ⟨1958, 1, 1⟩⟩
def frPOUnrecognised : Proposer := ⟨.producerOrg, some .france, false, false, false, ⟨2010, 6, 1⟩⟩

#guard itTrade.eligible call2026
#guard esBody.eligible call2026
#guard !esBodyLate.eligible call2026
#guard euOrg.eligible call2026
#guard !frPOUnrecognised.eligible call2026

-- Two Italian organisations: simple only. Italy and France: multi only. A Union organisation:
-- multi only. Italy with a Union organisation: neither.
#guard admissibleKind .simple [itTrade, itPO] call2026
#guard !admissibleKind .multi [itTrade, itPO] call2026
#guard admissibleKind .multi [itTrade, frPO] call2026
#guard !admissibleKind .simple [itTrade, frPO] call2026
#guard admissibleKind .multi [euOrg] call2026
#guard !admissibleKind .simple [euOrg] call2026
#guard !admissibleKind .multi [itTrade, euOrg] call2026
#guard !admissibleKind .multi [itTrade] call2026
#guard !admissibleKind .simple [] call2026

/-! ## Admissibility (Arts. 6(2) and 10) -/

def itCheeseUS : Programme :=
  ⟨.simple, .thirdCountry, [itTrade], [.annexITFEU], [.reg1151], 36, false⟩
def multiWine : Programme :=
  ⟨.multi, .internal, [itTrade, frPO], [.wine .pdoPgi], [.wineArt93], 24, false⟩

#guard itCheeseUS.admissible call2026
#guard multiWine.admissible call2026
#guard !({ itCheeseUS with durationMonths := 48 } : Programme).admissible call2026
#guard !({ itCheeseUS with durationMonths := 6 } : Programme).admissible call2026
#guard !({ itCheeseUS with otherUnionFunding := true } : Programme).admissible call2026
#guard !({ itCheeseUS with schemes := [.other] } : Programme).admissible call2026
#guard durationLawful 12 && durationLawful 18 && !durationLawful 37

/-! ## Arts. 15 and 19 -/

#guard rate .simple .internal false false == 7000
#guard rate .simple .thirdCountry false false == 8000
#guard rate .multi .internal false false == 8000
#guard rate .multi .thirdCountry false false == 8000
#guard rate .simple .internal true false == 8500
#guard rate .multi .thirdCountry true false == 8500
#guard rate .simple .internal false true == 7500
#guard rate .simple .thirdCountry false true == 8500
#guard rate .multi .internal false true == 8500
#guard rate .simple .internal true true == 9000
#guard rate .multi .internal true true == 9000

-- Greece: assistance received after 1 January 2014, ended 20 August 2018 (illustrative input).
def greece : Assistance := ⟨true, some ⟨2018, 8, 20⟩⟩
def none2014 : Assistance := ⟨false, none⟩
#guard greece.applies ⟨2017, 11, 30⟩
#guard !greece.applies ⟨2018, 8, 20⟩
#guard programmeRate .simple .internal none greece ⟨2017, 11, 30⟩ == 7500
#guard programmeRate .simple .internal none greece ⟨2019, 11, 30⟩ == 7000
#guard programmeRate .multi .thirdCountry (some .lossOfConsumerConfidence) none2014 ⟨2020, 1, 1⟩ == 8500

-- EUR 1 000 000 of eligible expenditure at 70 %: EUR 700 000 from the Union, EUR 300 000 own.
#guard unionContribution 100000000 7000 == 70000000
#guard proposerShare 100000000 7000 == 30000000
#guard unionContribution 100000000 expertFeeRate == 100000000
#guard studyRate .thirdCountry false false == 8000

/-! ## Arts. 9 and 2(2)(e), with the CMO Regulation -/

def priceCollapse : CMO.ExceptionalMeasures.DisturbanceCase := ⟨true, true, true, false, false⟩
#guard crisisOfCMO priceCollapse false false false == some .seriousMarketDisturbance
#guard crisisOfCMO { priceCollapse with otherMeasuresInsufficient := false } true false false == some .lossOfConsumerConfidence
#guard crisisOfCMO { priceCollapse with otherMeasuresInsufficient := false } false true false == some .otherSpecificProblem
#guard crisisOfCMO { priceCollapse with otherMeasuresInsufficient := false } false false false == none
#guard commissionMayCarryOut .technicalSupport none
#guard commissionMayCarryOut .highLevelMission none
#guard !commissionMayCarryOut .campaign none
#guard commissionMayCarryOut .campaign (some .seriousMarketDisturbance)

/-! ## Arts. 13, 14, 16 and 27 -/

#guard Implementation.lawful ⟨true, false, false⟩
#guard !Implementation.lawful ⟨true, true, false⟩
#guard !Implementation.lawful ⟨false, false, false⟩
#guard Action.management (.programme .simple) == .shared
#guard Action.management (.programme .multi) == .direct
#guard Action.financingForm .commissionInitiative == .contract
#guard !stateAidRulesApply (.payment true)
#guard !stateAidRulesApply (.parafiscal true)
#guard stateAidRulesApply (.parafiscal false)

/-! ## Dates (Arts. 22, 26, 29, 30) -/

#guard entryIntoForce == ⟨2014, 11, 24⟩
#guard regimeFor ⟨2015, 11, 30⟩ == .reg3_2008
#guard regimeFor ⟨2015, 12, 1⟩ == .reg1144_2014
#guard delegationPeriodEnd 2 == ⟨2024, 11, 24⟩
#guard oppositionDeadline 2 == ⟨2024, 8, 24⟩
-- A delegated act notified on Friday 2 October 2026: the objection period ends on Wednesday
-- 2 December 2026, or on Tuesday 2 February 2027 if extended.
#guard objectionPeriodEnd [] ⟨2026, 10, 2⟩ false == ⟨2026, 12, 2⟩
#guard objectionPeriodEnd [] ⟨2026, 10, 2⟩ true == ⟨2027, 2, 2⟩

end EuLaw.Agriculture.Promotion.Tests
