import EuLawLean.Programmes.CreativeEurope

/-!
# Creative Europe (Regulation (EU) 2021/818): tests

Figures from the Regulation (OJ L 189, 28.5.2021, p. 34), the Commission list of participating
countries (v9.0, 15 October 2025) and the 2026 work programme (C(2025) 6405).
-/

namespace EuLaw.Programmes.CreativeEurope.Tests

open EuLaw.Time EuLaw.Programmes.CreativeEurope

/-! ## Period and budget -/

#guard inProgrammePeriod ⟨2021, 1, 1⟩
#guard inProgrammePeriod ⟨2026, 12, 10⟩
#guard !inProgrammePeriod ⟨2028, 1, 1⟩
#guard !inProgrammePeriod ⟨2020, 12, 31⟩

-- Art. 8(1) and 8(2): the two amounts, kept in their own price bases.
#guard envelope = 1842000000
#guard additionalAllocation2018Prices = 600000000

-- Art. 8(3): the floors of the envelope.
#guard floorSplit envelope = ⟨607860000, 1068360000, 165780000⟩
example : (floorSplit envelope).Indicative envelope := by decide
-- Art. 8(4): the same for the EUR 600 million (2018 prices).
example : (floorSplit additionalAllocation2018Prices).Indicative additionalAllocation2018Prices := by
  decide
#guard floorSplit additionalAllocation2018Prices = ⟨198000000, 348000000, 54000000⟩

-- A split giving Cross-sectoral 10 % breaches the floors (and the ceiling).
example : ¬ (Split.mk 607860000 1049940000 184200000).Indicative envelope := by decide
-- A split giving Culture 40 %, Media 58 %, Cross-sectoral 2 % is indicative.
example : (Split.mk 736800000 1068360000 36840000).Indicative envelope := by decide

-- Art. 8(8): instalments up to EUR 736.8 million.
#guard instalmentsAllowed 736800000
#guard !instalmentsAllowed 736800001

-- 2026 work programme lines.
#guard wp2026Lines.total = 2476790066
#guard wp2026Lines.get .media = 1428106307

/-! ## Participating countries -/

def today : Date := ⟨2026, 12, 10⟩

#guard access .norway today = some .full
#guard access .ukraine today = some .full
#guard access .ukraine ⟨2025, 9, 21⟩ = some .partialMedia
#guard access .ukraine ⟨2025, 9, 22⟩ = some .full
#guard access .moldova ⟨2025, 12, 31⟩ = none
#guard access .moldova ⟨2026, 1, 1⟩ = some .cultureAndDesks
#guard access .georgia today = some .partialMedia
#guard access .tunisia today = some .cultureAndDesks
#guard montenegroSuspended ⟨2024, 3, 1⟩
#guard !montenegroSuspended ⟨2024, 7, 22⟩

-- Georgia: festivals yes, development and production (other Media actions) no.
#guard (Access.partialMedia).allows .mediaFestivals
#guard !(Access.partialMedia).allows .mediaOther
#guard (Access.partialMedia).allows .crossSectoralOther
-- Armenia: Culture and desks, not the rest of the Cross-sectoral strand.
#guard (Access.cultureAndDesks).allows .desks
#guard !(Access.cultureAndDesks).allows .crossSectoralOther
#guard !(Access.cultureAndDesks).allows .mediaFestivals

/-! ## Art. 9 conditions -/

def serbiaFacts : CountryFacts :=
  { category := .candidate, contributes := true, otherAgreementOk := false, avmsd := false,
    enpDerogation := false, fullIn2014_2020 := true, tangibleSteps := true }

-- Art. 9(4): provisional full participation in 2022; Art. 9(5): evidence needed from 2023.
#guard mediaAndCrossAllowed serbiaFacts ⟨2022, 6, 1⟩
#guard !mediaAndCrossAllowed serbiaFacts ⟨2023, 1, 1⟩
#guard mediaAndCrossAllowed { serbiaFacts with avmsd := true } ⟨2026, 12, 10⟩

def enpFacts : CountryFacts :=
  { category := .neighbourhood, contributes := true, otherAgreementOk := false, avmsd := false,
    enpDerogation := false, fullIn2014_2020 := false, tangibleSteps := false }

-- An ENP country without AVMSD and without derogation: Culture and desks only.
#guard cultureAllowed enpFacts && desksAllowed enpFacts
#guard !mediaAndCrossAllowed enpFacts today
-- Art. 9(3): with a derogation in its agreement (Georgia's case), Media is open.
#guard mediaAndCrossAllowed { enpFacts with enpDerogation := true } today

-- Art. 9(1)(d): another third country needs the four agreement conditions.
#guard !associable { enpFacts with category := .other }
#guard associable { enpFacts with category := .other, otherAgreementOk := true }

/-! ## Eligible entities -/

def theatre : Applicant :=
  { seat := .memberState, activeInCCS := true, listedInWorkProgramme := false,
    necessary := false, sanctioned := false }

#guard eligible theatre today .mediaOther
#guard !eligible { theatre with activeInCCS := false } today .culture
#guard !eligible { theatre with sanctioned := true } today .culture
#guard eligible { theatre with seat := .oct } today .culture

-- An Armenian producer: eligible for Culture, not for development support (Media), unless
-- listed and necessary as a non-associated third-country entity.
def yerevanProducer : Applicant := { theatre with seat := .associated .armenia }
#guard eligible yerevanProducer today .culture
#guard !eligible yerevanProducer today .mediaOther
#guard eligible { yerevanProducer with listedInWorkProgramme := true, necessary := true } today .mediaOther
#guard bearsOwnCosts yerevanProducer today .mediaOther
#guard !bearsOwnCosts yerevanProducer today .culture

-- A Canadian partner: only if listed and necessary, at its own cost.
def canadianPartner : Applicant := { theatre with seat := .thirdCountry }
#guard !eligible canadianPartner today .culture
#guard eligible { canadianPartner with listedInWorkProgramme := true, necessary := true } today .culture
#guard bearsOwnCosts canadianPartner today .culture

/-! ## Art. 13(5), Art. 16(3), Art. 19 -/

-- A municipal orchestra with 70 % and 55 % public funding: presumed capacity.
#guard capacityPresumed ⟨700000, 1000000⟩ ⟨550000, 1000000⟩
-- 50 % exactly in one year: no presumption.
#guard !capacityPresumed ⟨500000, 1000000⟩ ⟨900000, 1000000⟩

-- Operating grant for a financial year starting 1 April 2021: sign by 1 October 2021.
#guard operatingGrant2021SignBy ⟨2021, 4, 1⟩ = ⟨2021, 10, 1⟩
-- Costs of March 2021 before a May 2021 application: eligible only if justified.
#guard earlyCostEligible ⟨2021, 3, 15⟩ ⟨2021, 5, 20⟩ true
#guard !earlyCostEligible ⟨2021, 3, 15⟩ ⟨2021, 5, 20⟩ false
#guard !earlyCostEligible ⟨2020, 12, 15⟩ ⟨2021, 5, 20⟩ true

-- Creative Europe 160 000 plus ERDF 40 000 on 200 000 eligible costs: allowed; one euro more: not.
#guard cumulativeOk [160000, 40000] 200000
#guard !cumulativeOk [160000, 40001] 200000

#guard sealOfExcellence ⟨true, true, true⟩
#guard !sealOfExcellence ⟨true, false, true⟩

/-! ## European Cooperation Projects 2026 -/

def smallCoop : CoopProposal :=
  { scale := .small, entities := 3, countries := 3, coordinatorCreated := ⟨2020, 3, 1⟩,
    eligibleCosts := 220000 }

#guard smallCoop.admissible
#guard smallCoop.grant = 176000
#guard { smallCoop with eligibleCosts := 400000 }.grant = 200000
-- Coordinator created on 6 May 2024: less than two years at the 5 May 2026 deadline.
#guard !{ smallCoop with coordinatorCreated := ⟨2024, 5, 6⟩ }.admissible
#guard { smallCoop with coordinatorCreated := ⟨2024, 5, 5⟩ }.admissible
-- Three entities from two countries: not enough.
#guard !{ smallCoop with countries := 2 }.admissible

def mediumCoop : CoopProposal :=
  { scale := .medium, entities := 6, countries := 5, coordinatorCreated := ⟨2010, 1, 1⟩,
    eligibleCosts := 1200000 }

#guard mediumCoop.admissible
#guard mediumCoop.grant = 840000
#guard { mediumCoop with eligibleCosts := 2000000 }.grant = 1000000
#guard !{ mediumCoop with entities := 4, countries := 4 }.admissible

#guard applicationLimitsOk 1 2
#guard !applicationLimitsOk 2 0
#guard !applicationLimitsOk 0 4

/-! ## European Capitals of Culture -/

#guard capitals 2026 = ["Oulu", "Trenčín"]
#guard capitals 2021 = []
#guard prizePaymentDeadline 2027 = ⟨2027, 3, 31⟩
#guard prizePayable true = 1500000
#guard prizePayable false = 0
-- Prizes for the 2022-2027 title holders (15 cities): EUR 22.5 million.
#guard ([2022, 2023, 2024, 2025, 2026, 2027].map (fun y => (capitals y).length)).foldr (· + ·) 0
  * mercouriPrize = 22500000

/-! ## Evaluation and delegation -/

-- Interim evaluation on 31 December 2024: report by 30 June 2025.
#guard reportDeadline interimEvaluationBy = ⟨2025, 6, 30⟩
#guard finalEvaluationOnTime ⟨2029, 12, 31⟩
#guard !finalEvaluationOnTime ⟨2030, 1, 1⟩
#guard !finalEvaluationOnTime ⟨2027, 12, 31⟩
#guard delegationActive today
#guard !delegationActive ⟨2028, 1, 1⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ false = ⟨2026, 5, 10⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ true = ⟨2026, 7, 10⟩

#guard governing false = .reg2021_818

end EuLaw.Programmes.CreativeEurope.Tests
