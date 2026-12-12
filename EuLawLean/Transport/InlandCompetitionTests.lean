import EuLawLean.Transport.InlandCompetition

/-! # Cases for Council Regulation (EC) No 169/2009, CELEX 32009R0169 -/

namespace EuLaw.Transport.InlandCompetition.Tests

open EuLaw.Competition.Antitrust (Agreement Conduct Exemption)
open EuLaw.Time (Date)

/-! ## Art. 1. Scope extends beyond the two specific exceptions. -/

private def sharedMarket : Features := ⟨[.other], [.shareMarkets]⟩
private def supplyLimit : Features := ⟨[.limitOrControlSupply], []⟩
private def abuse : Conduct := { dominant := true, abuse := true, affectsTrade := true }

#guard inScope .rail (.agreement sharedMarket)
#guard inScope .road (.ancillaryOperation supplyLimit)
#guard inScope .inlandWaterway (.agreement ⟨[.fixRatesOrConditions], []⟩)
#guard !inScope .other (.agreement sharedMarket)
#guard !inScope .rail (.ancillaryOperation ⟨[.other], []⟩)
#guard inScope .road (.unilateral abuse)
#guard !inScope .road (.unilateral { abuse with abuse := false })

-- Two undertakings jointly acquire vehicles. Direct connection alone is insufficient.
private def purchase (needed : Bool) : Features :=
  ⟨[.jointEquipment [800_000, 900_000] true needed], []⟩

#guard inScope .road (.agreement (purchase true))
#guard !inScope .rail (.agreement (purchase true))
#guard !inScope .road (.agreement (purchase false))
#guard inScope .road (.agreement { purchase false with effects := [.shareMarkets] })

/-! ## Art. 2(1). The scope disjunction becomes a conjunction for the exception. -/

private def technical : Features :=
  ⟨[.technicalImprovementOrCooperation], [.technicalImprovementOrCooperation]⟩
private def mixed : Features := { technical with effects := [.limitOrControlSupply] }
private def timetable : List Technique := [.coordinateTimetables true]

#guard inScope .rail (.agreement mixed)
#guard !technicalException .rail mixed timetable
#guard !technicalException .rail { technical with objects := [] } timetable
#guard !technicalException .rail { technical with effects := [] } timetable
#guard !technicalException .other technical timetable
#guard !technicalException .rail technical []
#guard !technicalException .rail technical [.standardisation, .other]

-- Art. 2(1)(a),(b). Common specifications and pooled staff for operating services.
#guard technicalException .rail technical [.standardisation, .exchangeOrPooling true]
#guard !technicalException .rail technical [.exchangeOrPooling false]

-- Art. 2(1)(c). Through rates for a combined service versus an independent pricing pact.
private def throughPrice : Pricing := .throughRate true true true
#guard technicalException .road technical [.organiseAndRun .combined throughPrice]
#guard technicalException .rail technical [.organiseAndRun .successive .noRateAgreement]
#guard technicalException .road technical [.organiseAndRun .complementary .noRateAgreement]
#guard technicalException .road technical [.organiseAndRun .substitute throughPrice]
#guard !technicalException .road technical [.organiseAndRun .other throughPrice]
#guard !technicalException .rail technical [.organiseAndRun .combined (.throughRate false true true)]
#guard !technicalException .rail technical [.organiseAndRun .combined (.throughRate true false true)]
#guard !technicalException .rail technical [.organiseAndRun .combined (.throughRate true true false)]
#guard !technicalException .rail technical [.organiseAndRun .combined .independentPriceFixing]
#guard !technicalException .rail
  { technical with objects := [.technicalImprovementOrCooperation, .fixRatesOrConditions] }
  [.organiseAndRun .successive throughPrice]

-- Art. 2(1)(d)-(g). The single-mode proviso concerns routing, not combined operations.
#guard technicalException .inlandWaterway technical [.routing true true]
#guard !technicalException .road technical [.routing false true]
#guard !technicalException .road technical [.routing true false]
#guard technicalException .rail technical timetable
#guard !technicalException .rail technical [.coordinateTimetables false]
#guard technicalException .road technical [.groupSingleConsignments]
#guard technicalException .rail technical [.uniformTariffRules false]
#guard !technicalException .rail technical [.uniformTariffRules true, .standardisation]

-- Art. 2(2). Review of the list.
#guard !proposalDutyMet true none
#guard proposalDutyMet true (some .extension)
#guard proposalDutyMet true (some .reduction)
#guard proposalDutyMet false none

/-! ## Art. 3. Carrying capacity in kg. Each row represents one undertaking. -/

private def individualRelief : Exemption := ⟨true, true, true, true⟩
private def noFairShare : Exemption := { individualRelief with fairShare := false }
private def restrictive : Agreement :=
  { restriction := true, affectsTrade := true, exemption := noFairShare }

-- Ten hauliers with 1 000 tonnes each reach both ceilings exactly.
private def road : Grouping := ⟨.road, List.replicate 10 1_000_000, .runTransportGroup⟩
-- Move one kg from one member to another, keeping 10 000 tonnes overall.
private def largeHaulier : Grouping :=
  { road with membersKg := 1_000_001 :: 999_999 :: List.replicate 8 1_000_000 }
-- Eleven compliant members with a total of 10 000 tonnes and one kg.
private def largeFleet : Grouping :=
  { road with membersKg := 500_000 :: 500_001 :: List.replicate 9 1_000_000 }

#guard road.exempt restrictive
#guard largeHaulier.membersKg.sum == road.membersKg.sum
#guard !largeHaulier.exempt restrictive
#guard largeFleet.membersKg.all (· ≤ 1_000_000)
#guard !largeFleet.exempt restrictive
#guard !({ road with membersKg := [] } : Grouping).qualifies
#guard !({ road with mode := .rail } : Grouping).exempt restrictive
#guard !({ road with purpose := .other } : Grouping).qualifies
#guard !road.exempt { restrictive with affectsTrade := false }
#guard !road.exempt { restrictive with restriction := false }

-- The same three cases for barge operators at 50 000 and 500 000 tonnes.
private def barges : Grouping :=
  ⟨.inlandWaterway, List.replicate 10 50_000_000, .jointEquipment true true⟩
private def largeOperator : Grouping :=
  { barges with membersKg := 50_000_001 :: 49_999_999 :: List.replicate 8 50_000_000 }
private def largeFlotilla : Grouping :=
  { barges with membersKg := 25_000_000 :: 25_000_001 :: List.replicate 9 50_000_000 }

#guard barges.exempt restrictive
#guard largeOperator.membersKg.sum == barges.membersKg.sum
#guard !largeOperator.exempt restrictive
#guard largeFlotilla.membersKg.all (· ≤ 50_000_000)
#guard !largeFlotilla.exempt restrictive
#guard !({ barges with mode := .road } : Grouping).exempt restrictive
#guard !({ barges with purpose := .jointEquipment false true } : Grouping).qualifies
#guard !({ barges with purpose := .jointEquipment true false } : Grouping).qualifies
#guard ({ largeFleet with mode := .inlandWaterway } : Grouping).exempt restrictive

-- Art. 3(1), recital 8. Exceeding a ceiling leaves individual relief available.
#guard restrictive.prohibited
#guard !(road.applyExemption restrictive).prohibited
#guard (largeFleet.applyExemption restrictive).prohibited
#guard !(largeFleet.applyExemption { restrictive with exemption := individualRelief }).prohibited
#guard !(largeHaulier.applyExemption { restrictive with blockExempted := true }).prohibited

-- Art. 3(2). Neither exemption alone nor an adverse finding alone triggers the power.
#guard !road.mayRequireCessation restrictive none
#guard !road.mayRequireCessation restrictive (some individualRelief)
#guard road.mayRequireCessation restrictive (some noFairShare)
#guard !largeHaulier.mayRequireCessation restrictive (some noFairShare)

/-! ## Arts. 4 and 5. Repeal, commencement and historical agreements. -/

private def oldDecision (day : Date) : LegacyStatus :=
  legacyStatus day true ⟨2004, 4, 30⟩ ⟨2010, 6, 30⟩

#guard entryIntoForce == (⟨2009, 3, 25⟩ : Date)
#guard oldDecision ⟨2009, 3, 24⟩ == .beforeRepeal
#guard oldDecision entryIntoForce == .onlyArticle13_3
#guard oldDecision ⟨2010, 6, 30⟩ == .onlyArticle13_3
#guard oldDecision ⟨2010, 7, 1⟩ == .repealed
#guard legacyStatus entryIntoForce false ⟨2004, 4, 30⟩ ⟨2010, 6, 30⟩ == .repealed
#guard legacyStatus entryIntoForce true ⟨2004, 5, 1⟩ ⟨2010, 6, 30⟩ == .repealed
#guard successor "3" == some "2"
#guard successor "4(1).1.2.2" == some "3(1)(ii)"
#guard successor "30(3).2" == some "5(2)"
#guard successor "31" == none

-- Art. 5(2). The first cohort's six-month anniversary fell on Saturday, 1 July 1995.
private def existing : ExistingAgreement :=
  { existedAtAccession := true, caughtBecauseOfAccession := true, alreadyUnderEEA53_1 := false,
    amendedOn := ⟨1995, 7, 3⟩, asAmended := road }

#guard accessionException .finland [] existing
#guard !accessionException .sweden [] { existing with amendedOn := ⟨1995, 7, 4⟩ }
#guard !accessionException .austria [] { existing with amendedOn := ⟨1994, 12, 31⟩ }
#guard !accessionException .austria [] { existing with alreadyUnderEEA53_1 := true }
#guard !accessionException .austria [] { existing with existedAtAccession := false }
#guard !accessionException .finland [] { existing with caughtBecauseOfAccession := false }
#guard !accessionException .finland [] { existing with asAmended := largeHaulier }
#guard !accessionException .finland [] { existing with asAmended := largeFleet }

-- Second cohort. A holiday on the last day extends the period to the next working day.
private def amended2004 : ExistingAgreement := { existing with amendedOn := ⟨2004, 11, 1⟩ }

#guard accessionException .estonia [] amended2004
#guard !accessionException .estonia [] { amended2004 with amendedOn := ⟨2004, 11, 2⟩ }
#guard accessionException .poland [⟨2004, 11, 1⟩] { amended2004 with amendedOn := ⟨2004, 11, 2⟩ }
#guard !accessionException .croatia [] { existing with amendedOn := ⟨2013, 8, 1⟩ }

end EuLaw.Transport.InlandCompetition.Tests
