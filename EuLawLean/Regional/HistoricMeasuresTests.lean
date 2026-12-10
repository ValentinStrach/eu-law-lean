import EuLawLean.Regional.HistoricMeasures

/-!
# Historic ERDF measures (Regs. 1506/76, 215/84, 219/84): tests

Worked cases for `HistoricMeasures.lean`. Rates checked against the OJ texts retrieved from
CELLAR (31976R1506, 31984R0215, 31984R0219, 31985R3636, 31980R2615, 31984R0214); dates against
the calendar.
-/

namespace EuLaw.Regional.HistoricMeasuresTests

open EuLaw.Time EuLaw.Regional.HistoricMeasures

/-! ## Dates and status -/

-- 1506/76: published 28 June 1976, in force on the third day following: 1 July 1976.
#guard friuliApplicationAdmissible ⟨1976, 7, 1⟩
#guard friuliApplicationAdmissible ⟨1976, 12, 31⟩
#guard !friuliApplicationAdmissible ⟨1977, 1, 1⟩
#guard !friuliApplicationAdmissible ⟨1976, 6, 30⟩
#guard !friuliApplicationAdmissible today

-- 215/84 and 219/84: programme from 1 April 1984 (60th day after 1 February 1984, a leap
-- year) to Friday 31 March 1989.
#guard programmeStart entryIntoForce1984 == ⟨1984, 4, 1⟩
#guard !inProgramme entryIntoForce1984 ⟨1984, 3, 31⟩
#guard inProgramme entryIntoForce1984 ⟨1984, 4, 1⟩
#guard inProgramme entryIntoForce1984 ⟨1989, 3, 31⟩
#guard !inProgramme entryIntoForce1984 ⟨1989, 4, 1⟩
#guard (programmeLast (programmeStart entryIntoForce1984)).weekday == .friday

-- German zones (3636/85): 26 February 1986 to Monday 25 February 1991.
#guard inProgramme TextileState.germany.entryIntoForce ⟨1991, 2, 25⟩
#guard !inProgramme TextileState.germany.entryIntoForce ⟨1991, 2, 26⟩
#guard !inProgramme TextileState.germany.entryIntoForce ⟨1986, 2, 25⟩
-- In 1990 only the German programme was still running.
#guard inProgramme TextileState.germany.entryIntoForce ⟨1990, 6, 1⟩
#guard !inProgramme TextileState.france.entryIntoForce ⟨1990, 6, 1⟩

-- Status today: everything spent; in 1988 the 1984 measures were not.
#guard Measure.greekIslands.spent today
#guard !Measure.greekIslands.spent ⟨1988, 12, 31⟩
#guard Measure.friuli.spent ⟨1977, 1, 1⟩
#guard !Measure.textileGerman.spent ⟨1991, 2, 25⟩
#guard Measure.textileGerman.spent ⟨1991, 2, 26⟩

-- Eligibility of expenditure: Greece from 1 February 1983, textile zones from entry into force.
#guard greekEligibleFrom == ⟨1983, 2, 1⟩
#guard textileEligibleFrom true == ⟨1985, 12, 28⟩

/-! ## Reg. 1506/76: Friuli -/

-- A 5 million project: 30 % of public expenditure of 5 million = 1,5 million.
#guard friuliRateAllowed 5000000 30
#guard !friuliRateAllowed 5000000 20
#guard friuliContribution 5000000 30 == 1500000
-- A 20 million project: the Commission may choose any rate from 10 % to 30 %.
#guard friuliRateAllowed 20000000 10
#guard friuliRateAllowed 20000000 25
#guard !friuliRateAllowed 20000000 35
#guard !friuliRateAllowed 20000000 5
-- Interest subsidy of four points on a 2 million loan: 80 000 a year; 9 % becomes 5 %.
#guard friuliYearlySubsidy 2000000 == 80000
#guard friuliSubsidisedRate 900 == 500
-- Expedited decision without consulting the Committee: regular only if it is informed.
#guard friuliDecisionRegular true false true
#guard !friuliDecisionRegular true false false
#guard !friuliDecisionRegular false false true

/-! ## Degressive aids -/

-- Consultancy, 100 000 a year: 70 %, 50 %, 45 % gives 165 000 = 55 % of 300 000: allowed.
#guard consultancyAid.ok [(100000, 70), (100000, 50), (100000, 45)]
-- 70 %, 50 %, 46 %: 166 000 > 55 %: refused.
#guard !consultancyAid.ok [(100000, 70), (100000, 50), (100000, 46)]
-- Not degressive (rate rises in year three): refused.
#guard !consultancyAid.ok [(100000, 70), (100000, 40), (100000, 50)]
-- First year below 70 %: refused (the text fixes 70 %).
#guard !consultancyAid.ok [(100000, 60), (100000, 50), (100000, 40)]
-- Only two years: refused.
#guard !consultancyAid.ok [(100000, 70), (100000, 40)]
-- Uneven expenditure: a big first year allows more later. 200 000 at 70 % = 140 000, then
-- 50 000 at 50 % and 50 000 at 20 %: 175 000 > 55 % of 300 000 = 165 000: refused; at 50 % and
-- 0 %: 165 000: allowed.
#guard !consultancyAid.ok [(200000, 70), (50000, 50), (50000, 20)]
#guard consultancyAid.ok [(200000, 70), (50000, 50), (50000, 0)]
-- Economic promotion, five years at 60, 55, 50, 45, 40 on equal costs: average 50 %: allowed.
#guard promotionAid.ok [(10, 60), (10, 55), (10, 50), (10, 45), (10, 40)]
#guard !promotionAid.ok [(10, 60), (10, 55), (10, 50), (10, 45), (10, 45)]
-- Transport services: 50 % then degressive, no cap on the period.
#guard transportServicesAid.ok [(100, 50), (100, 50), (100, 50)]
#guard !transportServicesAid.ok [(100, 50), (100, 60), (100, 40)]

/-! ## Reg. 219/84: textile zones -/

#guard TextileOp.reclamation.rate == 50
#guard TextileOp.sectoralAnalysis.rate == 70
#guard TextileOp.promotion.degressive == some promotionAid
#guard TextileOp.investment.noAggregation
#guard !TextileOp.feasibility.noAggregation
#guard TextileOp.feasibility.ownShareApplies true
#guard !TextileOp.feasibility.ownShareApplies false
#guard !TextileOp.reclamation.ownShareApplies true

-- Feasibility study of ECU 100 000: 70 000; of ECU 500 000: capped at 120 000.
#guard feasibilityAid 100000 == 70000
#guard feasibilityAid 500000 == 120000

-- Investment of 1 000 000 with public aid 200 000: the Community bears 100 000, plus a
-- supplement of up to 100 000 (10 %).
#guard supplementOk 100000 1000000
#guard !supplementOk 100001 1000000
#guard investmentContribution 200000 100000 == 200000

-- Own share of 20 %: public aid of 80 % is the limit.
#guard ownShareOk 100000 80000
#guard !ownShareOk 100000 80001

-- Advances on a tranche of 1 000 000: 600 000 at the start, 850 000 once 500 000 is spent.
#guard advances219 1000000 0 == 600000
#guard advances219 1000000 499999 == 600000
#guard advances219 1000000 500000 == 850000
-- Greece (2615/80 wording): 850 000 once half the first advance (300 000) is spent.
#guard advances2615 1000000 300000 == 850000
#guard advances2615 1000000 299999 == 600000

/-! ## Reg. 215/84: Greek islands -/

#guard islandCovered .other true
#guard islandCovered .aiyina false
#guard !islandCovered .aiyina true
#guard !islandCovered .spetses true
#guard !islandCovered .salamina false

#guard GreekOp.desalination.rate == 50
#guard GreekOp.desalination.noAggregation
#guard !GreekOp.transportServices.noAggregation
#guard GreekOp.transportServices.degressive == some transportServicesAid
#guard GreekOp.craft.rate == 70
#guard GreekOp.promotion.degressive == some promotionAid

-- Rural tourism accommodation: investment 1 000 000, public aid 800 000. Linked to farming:
-- 400 000; otherwise capped at 30 % of the investment, 300 000.
#guard tourismAccommodationAid 800000 1000000 true == 400000
#guard tourismAccommodationAid 800000 1000000 false == 300000

end EuLaw.Regional.HistoricMeasuresTests
