import EuLawLean.Energy.REMIT

/-!
# Tests: REMIT (Regulation (EU) No 1227/2011 as amended by Regulations 2024/1106 and 2024/1789)

Concrete cases checked at build time. Member States are numbered arbitrarily (1 Germany,
2 France, 3 Luxembourg, 4 Netherlands); time limits follow Regulation 1182/71 with no public
holidays unless stated.
-/

namespace EuLaw.Energy.REMITTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Energy.REMIT

/-! ## Key dates -/

#guard entryIntoForce == ⟨2011, 12, 28⟩
#guard remit2InForce == ⟨2024, 5, 7⟩
#guard penaltiesReport 1 == ⟨2030, 5, 8⟩
#guard review 1 == ⟨2032, 6, 1⟩
-- An already registered RRM applying on 28 April 2028 is in time; on 29 April 2028 it is late.
#guard reapplicationInTime ⟨2028, 4, 28⟩
#guard !reapplicationInTime ⟨2028, 4, 29⟩

/-! ## Wholesale energy products -/

/-- A hydrogen supply contract with delivery in the Union. -/
def h2 (d : Date) : Contract :=
  { commodity := .hydrogen, type := .supply, derivative := false, inUnion := true, date := d }

#guard !(h2 ⟨2025, 2, 4⟩).isWEP
#guard (h2 ⟨2025, 2, 5⟩).isWEP

/-- A gas storage contract. -/
def gasStorage (d : Date) : Contract :=
  { commodity := .naturalGas, type := .storage, derivative := false, inUnion := true, date := d }

#guard !(gasStorage ⟨2024, 5, 6⟩).isWEP
#guard (gasStorage ⟨2024, 5, 7⟩).isWEP

-- Swiss electricity delivered in the Union only through market coupling: covered after REMIT II.
#guard ({ commodity := .electricity, type := .supply, derivative := false, inUnion := false,
          viaCoupling := true, date := ⟨2025, 1, 10⟩ } : Contract).isWEP
#guard !({ commodity := .electricity, type := .supply, derivative := false, inUnion := false,
           viaCoupling := true, date := ⟨2023, 1, 10⟩ } : Contract).isWEP

/-- An industrial customer with three plants of 400 GWh each, in different bidding zones and
    without joint influence: consumption capacity 0, so not a wholesale product. -/
def dispersed : List Plant := [⟨400, false⟩, ⟨400, false⟩, ⟨400, false⟩]
#guard consumptionCapacity dispersed == 0
#guard !({ commodity := .naturalGas, type := .supply, derivative := false, inUnion := true,
           finalCustomer := true, plants := dispersed, date := ⟨2026, 1, 1⟩ } : Contract).isWEP

/-- The same plants in one market with joint influence: 1 200 GWh, above 600 GWh. -/
def clustered : List Plant := [⟨400, true⟩, ⟨400, true⟩, ⟨400, true⟩]
#guard consumptionCapacity clustered == 1200
#guard ({ commodity := .naturalGas, type := .supply, derivative := false, inUnion := true,
          finalCustomer := true, plants := clustered, date := ⟨2026, 1, 1⟩ } : Contract).isWEP
-- Exactly 600 GWh is not "greater than" the threshold.
#guard !({ commodity := .electricity, type := .supply, derivative := false, inUnion := true,
           finalCustomer := true, plants := [⟨600, false⟩], date := ⟨2026, 1, 1⟩ } : Contract).isWEP

/-! ## Insider trading and disclosure -/

/-- An unplanned outage of a 1 GW unit, not yet published. -/
def outage : Information :=
  { precise := true, madePublic := false, relatesToWEP := true, priceSignificant := true }

#guard outage.isInside
#guard !({ outage with madePublic := true }).isInside

/-- The plant operator's trader sells forward before the outage is published. -/
def traderSells : InsiderCase :=
  { info := outage, holder := .byEmployment, conduct := .trade, date := ⟨2026, 3, 2⟩ }
#guard traderSells.prohibited
-- Art. 3(4)(b): buying to cover the immediate physical loss is exempt.
#guard !({ traderSells with physicalLossCover := true }).prohibited
-- Art. 3(4)(a): delivering on a contract concluded before the outage is exempt.
#guard !({ traderSells with priorObligation := true }).prohibited
-- Cancelling a sell order placed before the outage: insider trading since 7 May 2024 only.
#guard ({ traderSells with conduct := .cancelOrAmend }).prohibited
#guard !({ traderSells with conduct := .cancelOrAmend, date := ⟨2023, 3, 2⟩ }).prohibited
-- Telling the TSO's control room in the normal course of duties is allowed; tipping a friend is not.
#guard !({ traderSells with conduct := .disclose true }).prohibited
#guard ({ traderSells with conduct := .disclose false }).prohibited
-- A TSO purchasing balancing energy for system security (Art. 3(3)).
#guard !({ traderSells with tsoSystemSecurity := true }).prohibited

/-- The operator's disclosure duty for its own unit. -/
def outageDisclosure : DisclosureCase := { info := outage, ownBusiness := true }
#guard outageDisclosure.duty == .discloseNow
/-- The same, with the Art. 4(2) conditions for a delay met (e.g. a planned sale of the unit). -/
def deferred : DisclosureCase :=
  { info := outage, ownBusiness := true, legitimateInterest := true, notMisleading := true,
    confidentialityEnsured := true, noTradingOnIt := true }
#guard deferred.duty == .delayNotifyAuthorities
#guard ({ deferred with noTradingOnIt := false }).duty == .discloseNow
#guard ({ outageDisclosure with ownBusiness := false }).duty == .none

/-! ## Market manipulation -/

#guard (Manipulation.artificialPrice true).verdict ⟨2026, 1, 1⟩ == .notManipulation
#guard (Manipulation.artificialPrice false).verdict ⟨2026, 1, 1⟩ == .manipulation
#guard (Manipulation.dissemination true true false false).verdict ⟨2026, 1, 1⟩
  == .pressFreedomAssessment
#guard (Manipulation.dissemination false false false false).verdict ⟨2026, 1, 1⟩
  == .notManipulation
-- False benchmark input: manipulation from 7 May 2024.
#guard (Manipulation.benchmark true).verdict ⟨2024, 5, 7⟩ == .manipulation
#guard (Manipulation.benchmark true).verdict ⟨2024, 5, 6⟩ == .notManipulation
#guard art5Prohibited none (some { intention := true })
#guard !art5Prohibited none (some { intention := true, legitimateAMP := true })

/-! ## Reporting and registration -/

#guard reportingFulfilled .omp false
#guard !reportingFulfilled .participant false
#guard doubleReportingExempt .thirdParty true
#guard !doubleReportingExempt .tradeRepository true

/-- A Swiss trader active in Germany and France, trading since 2020, with a representative in
    Germany. -/
def swiss : Participant :=
  { residence := .thirdCountry, activeIn := [1, 2], representative := some 1,
    firstTransaction := ⟨2020, 6, 1⟩ }

#guard swiss.deadline == ⟨2024, 11, 8⟩
#guard ({ nras := [1], date := ⟨2024, 11, 8⟩ } : Registration).compliant swiss
#guard !({ nras := [1], date := ⟨2024, 11, 9⟩ } : Registration).compliant swiss
-- Registration with two NRAs, or with the NRA of a Member State without the representative.
#guard !({ nras := [1, 2], date := ⟨2024, 10, 1⟩ } : Registration).compliant swiss
#guard !({ nras := [2], date := ⟨2024, 10, 1⟩ } : Registration).compliant swiss
-- A representative in the Netherlands, where it is not active: never compliant.
#guard !({ nras := [4], date := ⟨2024, 10, 1⟩ } : Registration).compliant
  { swiss with representative := some 4 }
-- A French company registers in France before its first transaction.
#guard ({ nras := [2], date := ⟨2026, 3, 1⟩ } : Registration).compliant
  { residence := .memberState 2, activeIn := [2, 1], firstTransaction := ⟨2026, 3, 1⟩ }

/-! ## IIP and RRM authorisation -/

#guard ({ provider := .iip, establishedInUnion := false, meetsRequirements := true } :
  Application).authorised
#guard !({ provider := .rrm, establishedInUnion := false, meetsRequirements := true } :
  Application).authorised
-- Application complete on 15 June 2027, two extra months announced: deemed granted after
-- 15 November 2027.
#guard decisionDeadline ⟨2027, 6, 15⟩ 2 == ⟨2027, 11, 15⟩
#guard decisionDeadline ⟨2027, 6, 15⟩ 4 == ⟨2027, 11, 15⟩
#guard deemedGranted ⟨2027, 6, 15⟩ 2 false ⟨2027, 11, 16⟩
#guard !deemedGranted ⟨2027, 6, 15⟩ 2 false ⟨2027, 11, 15⟩
-- Unused for 12 months: an IIP can lose its authorisation, an RRM not yet.
#guard ({ provider := .iip, unusedFor := some 12 } : ProviderState).mayWithdraw
#guard !({ provider := .rrm, unusedFor := some 12 } : ProviderState).mayWithdraw
#guard ({ provider := .iip, continuedInfringement := true } : ProviderState).mayWithdraw
#guard !({ provider := .rrm, continuedInfringement := true } : ProviderState).mayWithdraw
#guard substitutionPeriodOk 6 false && !substitutionPeriodOk 3 false && substitutionPeriodOk 1 true

/-! ## Suspicious order and transaction reports -/

-- Awareness on Monday 2 March 2026: four weeks end on Monday 30 March 2026.
#guard Date.ofDays (storDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 3, 30⟩
#guard storInTime [] ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩
#guard !storInTime [] ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩
-- Awareness on Friday 6 March 2026, Easter Monday 6 April 2026 a holiday: four weeks end on
-- Friday 3 April 2026, a working day, so the holiday does not matter.
#guard Date.ofDays (storDeadline [⟨2026, 4, 6⟩] ⟨2026, 3, 6⟩) == ⟨2026, 4, 3⟩
-- Awareness on Saturday 7 March 2026: the limit (Saturday 4 April) moves past Easter Monday to
-- Tuesday 7 April 2026.
#guard Date.ofDays (storDeadline [⟨2026, 4, 6⟩] ⟨2026, 3, 7⟩) == ⟨2026, 4, 7⟩
#guard Professional.arranging.bound ⟨2024, 1, 1⟩
#guard !Professional.executingUnderMAR.bound ⟨2024, 11, 7⟩
#guard Professional.executingUnderMAR.bound ⟨2024, 11, 8⟩

/-! ## ACER competence -/

/-- Wash trades on German day-ahead power: the DE-LU bidding zone counts as one Member State. -/
def deLu : Investigation := { breach := .abuse, delivery := [.multiStateZone 10] }
#guard !deLu.acerCompetent
-- Also delivered in France: two Member States.
#guard ({ deLu with delivery := [.multiStateZone 10, .memberState 2] }).acerCompetent
-- The same zone twice is still one.
#guard !({ deLu with delivery := [.multiStateZone 10, .multiStateZone 10] }).acerCompetent
-- The German NRA asks ACER to act.
#guard ({ deLu with nraRequest := true }).acerCompetent
#guard ({ breach := .disclosure, priceEffect := [.memberState 2, .memberState 4] } :
  Investigation).acerCompetent

-- NRA informed on 1 February 2027; objection on 3 May 2027 (1 May is a Saturday, so three months
-- end on Monday 3 May): effective while investigating.
#guard !mayExerciseIn [] ⟨2027, 2, 1⟩ .investigating (some ⟨2027, 5, 3⟩)
#guard mayExerciseIn [] ⟨2027, 2, 1⟩ .investigating (some ⟨2027, 5, 4⟩)
-- An objection without grounds is ineffective.
#guard mayExerciseIn [] ⟨2027, 2, 1⟩ .none (some ⟨2027, 2, 10⟩)
#guard !mayExerciseIn [] ⟨2027, 2, 1⟩ .concluded none
#guard sealLawful 72 false && !sealLawful 96 false && sealLawful 96 true

/-! ## Periodic penalty payments -/

-- A legal person with EUR 365 million turnover: 3 % of EUR 1 million a day = EUR 30 000 a day.
#guard dailyPenalty (.legal 365000000) 365 == 30000
-- A natural person earning EUR 182 500: 2 % of EUR 500 = EUR 10 a day.
#guard dailyPenalty (.natural 182500) 365 == 10
-- Notified 1 March 2027, payable from 8 March 2027, compliance on 18 March 2027: 10 days.
#guard penaltyDays ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ ⟨2027, 3, 18⟩ == 10
#guard totalPenalty (.legal 365000000) 365 ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ ⟨2027, 3, 18⟩ == 300000
-- Never complies: payable up to and including 1 September 2027 (six months), 178 days.
#guard penaltyDays ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ ⟨2030, 1, 1⟩ == 178

/-! ## Administrative fines -/

/-- A Member State transposing exactly the Union minima. -/
def minimal : NationalLaw :=
  { naturalMax := Tier.naturalFloor, legalMaxBp := Tier.legalFloorBp }
#guard minimal.compliant
/-- A Member State with a 10 % maximum for manipulation by legal persons: non-compliant. -/
def tooLow : NationalLaw :=
  { minimal with legalMaxBp := fun t => if t == .abuse then 1000 else t.legalFloorBp }
#guard !tooLow.compliant

#guard tierOf 5 == some .abuse
#guard tierOf 15 == some .transparency
#guard tierOf 9 == some .reporting
#guard tierOf 7 == none

-- Utility with EUR 2 billion turnover manipulating prices: maximum EUR 300 million (15 %).
#guard maxFine minimal .abuse (.legal 2000000000) == 300000000
-- A Member State allowing 25 %: still capped at 20 %, EUR 400 million.
#guard maxFine { minimal with legalMaxBp := fun _ => 2500 } .abuse (.legal 2000000000) == 400000000
-- Late reporting by the same utility: 1 %, EUR 20 million.
#guard maxFine minimal .reporting (.legal 2000000000) == 20000000
-- A trader earning EUR 400 000: 20 % cap, EUR 80 000, below the EUR 5 million figure.
#guard maxFine minimal .abuse (.natural 400000) == 80000
-- Benefit of EUR 50 000: fine between EUR 50 000 and 80 000.
#guard fineLawful minimal .abuse (.natural 400000) 50000 60000
#guard !fineLawful minimal .abuse (.natural 400000) 50000 40000
-- Benefit of EUR 100 000 exceeds the cap: no lawful fine.
#guard !fineLawful minimal .abuse (.natural 400000) 100000 80000
#guard !fineLawful minimal .abuse (.natural 400000) 100000 100000

end EuLaw.Energy.REMITTests
