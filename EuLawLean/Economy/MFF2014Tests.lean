import EuLawLean.Economy.MFF2014

/-!
# Regulation (EU, Euratom) No 1311/2013 (MFF 2014-2020): tests

Worked cases for `MFF2014.lean`. Amounts in EUR million at 2011 prices unless stated, checked
against the consolidated text 02013R1311-20200417; deflated amounts computed with the 2 %
deflator of Art. 6(2). Shortfalls, GNI and budget figures are hypothetical.
-/

namespace EuLaw.Economy.MFF2014Tests

open EuLaw.Time EuLaw.Economy.MFF2014

/-! ## Annex -/

-- Heading 1b in 2015 (with the 2015/623 Annex) and the payment ceiling of 2017.
#guard ceiling .h1b 2015 == 55726
#guard ceiling .totalPayments 2017 == 126777
#guard ceiling .h2Market 2020 == 37602
#guard ceiling .h6 2014 == 27
-- No ceiling outside the period.
#guard ceiling .totalCommitments 2021 == 0
#guard ceiling .h1 2013 == 0
-- Headings add up to the total commitments of 2016.
#guard headingSum 2016 == 140151
-- Total commitments over the period, in euros and cents.
#guard toEuro (statedTotal .totalCommitments) == 959512000000
#guard toCents (statedTotal .h4) == 5870400000000

-- Annex GNI rows: 2020 payments 0,91 %, margin 0,32 %, own resources ceiling 1,23 %.
#guard (gniRow .payments).getD 6 0 == 91
#guard (gniRow .margin).getD 6 0 + (gniRow .payments).getD 6 0 == ownResourcesCeilingBp

/-! ## Arts. 2 and 3 -/

-- Art. 2: a review presented on 14 September 2016 is in time; one on 10 January 2017 is not.
#guard reviewInTime ⟨2016, 9, 14⟩
#guard !reviewInTime ⟨2017, 1, 10⟩
-- Art. 2: a revision reducing a national envelope is only possible under Art. 7.
#guard !envelopeRevisionOk false 1000 900
#guard envelopeRevisionOk true 1000 900

-- Art. 3: EUR 120 000 million under the ceilings plus EUR 300 million from the Emergency Aid
-- Reserve and a BoP guarantee call of EUR 2 000 million: only 120 000 is charged.
def items : List (Funding × Nat) :=
  [(.underCeilings, 120000), (.instrument .emergencyAidReserve, 300),
   (.guarantee .balanceOfPayments, 2000)]
#guard charged items == 120000
#guard complies items (ceiling .totalCommitments 2015)
#guard !complies items (ceiling .totalCommitments 2014)
#guard !complies [(.underCeilings, 114431)] (ceiling .totalCommitments 2014)
#guard Instrument.article .youthResearch == 15

-- Art. 4: payments of EUR 130 000 million on GNI of EUR 14 000 000 million (0,93 %) respect
-- the 1,23 % ceiling; EUR 180 000 million (1,29 %) do not.
#guard respectsOwnResources 130000 14000000 ownResourcesCeilingBp
#guard !respectsOwnResources 180000 14000000 ownResourcesCeilingBp

/-! ## Art. 5: global margin for payments -/

-- 2014 ceiling 128 030, executed 116 000: shortfall 12 030, spread over 2018 to 2020 by the
-- adjustment made in 2015.
#guard shortfall 128030 116000 == 12030
#guard shortfall 128030 130000 == 0
def u2015 : Uplift := ⟨2015, [(2018, 2000), (2019, 4000), (2020, 6030)]⟩
#guard u2015.valid 12030 (fun _ => 0)
#guard offsetPrev 128030 u2015 == 116000
-- The same allocation on top of an earlier uplift of 6 000 on 2018: 8 000 > 7 000.
#guard !u2015.valid 12030 (fun t => if t == 2018 then 6000 else 0)
-- An allocation that does not match the shortfall is not lawful.
#guard !u2015.valid 12000 (fun _ => 0)
-- An adjustment made in 2021 or targeting 2014 is not lawful.
#guard !(⟨2021, [(2020, 100)]⟩ : Uplift).valid 100 (fun _ => 0)
#guard !(⟨2015, [(2014, 100)]⟩ : Uplift).valid 100 (fun _ => 0)

/-! ## Art. 6: technical adjustments -/

-- Emergency Aid Reserve at 2020 prices: EUR 300 million x 1,02^9 = EUR 358 527 770 (euros).
#guard revalue (toEuro emergencyAidReserve) 2020 == 358527770
-- In EUR million, rounded down: Flexibility Instrument 717, Solidarity Fund 597, EGF 179.
#guard revalue flexibilityMax 2020 == 717
#guard revalue solidarityFundMax 2020 == 597
#guard revalue egfMax 2020 == 179
#guard revalue emergencyAidReserve 2011 == 300
#guard TechnicalAdjustment.all.length == 6
#guard !furtherAdjustmentAllowed false

/-! ## Art. 7: cohesion envelopes -/

-- Cumulated GDP estimated 1 000, observed 1 060 (+6 %): adjustment; 1 050 (+5 %): none;
-- 940 (-6 %): adjustment.
#guard divergenceExceeds 1000 1060
#guard !divergenceExceeds 1000 1050
#guard divergenceExceeds 1000 940
-- GNI per head falling from 91 % to 88 % of the average: newly eligible for the Cohesion Fund.
#guard cohesionFundChange 910 880 == .becomesEligible
#guard cohesionFundChange 880 920 == .losesEligibility
#guard cohesionFundChange 700 720 == .unchanged
-- EUR 1 000 000 003 spread over 2017-2020.
#guard art7Spread 1000000003 == [250000003, 250000000, 250000000, 250000000]
-- Net effect: +5 000 million and -500 million is 4 500 million: too much.
#guard !netEffectOk 5000000000 500000000
#guard netEffectOk 4000000000 0

/-! ## Art. 8 -/

#guard rebudgetAllowed 2016 2019
#guard !rebudgetAllowed 2016 2020
#guard !rebudgetAllowed 2016 2016

/-! ## Arts. 9 to 12: special instruments -/

-- Emergency Aid Reserve: 120 left from last year, 300 this year; drawing 200 empties the old
-- tranche first.
#guard draw [120, 300] 200 == [0, 220]
-- At year end with an n+1 window the older tranche lapses.
#guard lapse reserveWindow [50, 220] == (50, [220])
#guard lapse reserveWindow [220] == (0, [220])
-- Flexibility Instrument with an n+3 window: the 2014 tranche lapses at the end of 2017.
#guard lapse flexibilityWindow [100, 0, 600, 600] == (100, [0, 600, 600])
#guard lapse flexibilityWindow [0, 600, 600] == (0, [0, 600, 600])

-- Solidarity Fund: at most 375 of 500 before 1 October.
#guard usableBeforeOctober solidarityFundMax == 375
#guard octoberQuarterOk 500 125
#guard !octoberQuarterOk 500 100
#guard solidarityAdvanceAllowed true true
#guard !solidarityAdvanceAllowed true false

-- Flexibility Instrument: 2018 with 40 lapsed from the Solidarity Fund and 90 from the EGF.
#guard flexibilityAnnual 2018 40 90 == 730
-- In 2016 the lapsed amounts do not count.
#guard flexibilityAnnual 2016 40 90 == 600
#guard flexibilityAnnual 2021 0 0 == 0

/-! ## Art. 13: Contingency Margin -/

-- GNI of EUR 15 000 000 million: cap EUR 4 500 million.
#guard contingencyCap 15000000 == 4500
def recourse : ContingencyRecourse :=
  { amount := 1500, technicalMax := 4500, offset := 1500, marginsAvailable := 2000,
    inAmendingOrAnnualBudget := true, lastResort := true, withinOwnResources := true }
#guard recourse.lawful 15000000
-- Not fully offset: unlawful.
def recourseNoOffset : ContingencyRecourse := { recourse with offset := 1000 }
#guard !recourseNoOffset.lawful 15000000
-- Above the 0,03 % cap at a lower GNI.
#guard !recourse.lawful 4000000
-- Outside an amending or annual budget.
def recourseNoBudget : ContingencyRecourse := { recourse with inAmendingOrAnnualBudget := false }
#guard !recourseNoBudget.lawful 15000000

/-! ## Art. 14: Global Margin for Commitments -/

-- 2016 commitments used: every heading at its ceiling except heading 4 (500 left) and heading 3
-- (100 left).
def used2016 (l : Line) : Nat :=
  match l with
  | .h4 => ceiling .h4 2016 - 500
  | .h3 => ceiling .h3 2016 - 100
  | l => ceiling l 2016
#guard marginsLeft 2016 used2016 == 600
#guard gmcAvailable 2017 600 == 600
#guard gmcAvailable 2015 600 == 0
#guard gmcMobilisable 2017 600 450
#guard !gmcMobilisable 2017 600 700

/-! ## Arts. 15 and 16 -/

-- Frontloading EUR 2 543 million on heading 1 in 2014 and 2015, offset as required.
def frontload : List Shift :=
  [⟨.h1, 2014, 1500⟩, ⟨.h2, 2014, -1500⟩, ⟨.h1, 2015, 1043⟩, ⟨.h2, 2015, -1043⟩,
   ⟨.h1, 2019, -2543⟩, ⟨.h2, 2019, 2543⟩]
#guard frontloaded frontload == 2543
#guard frontloadingValid frontload
-- One more million is too much.
def frontloadTooMuch : List Shift :=
  [⟨.h1, 2014, 2544⟩, ⟨.h2, 2014, -2544⟩, ⟨.h1, 2019, -2544⟩, ⟨.h2, 2019, 2544⟩]
#guard !frontloadingValid frontloadTooMuch

#guard LargeProject.max .iter == 2707

/-! ## Arts. 17 to 22 -/

#guard RevisionGround.mandatory .enlargement
#guard !RevisionGround.mandatory .unforeseen
#guard !(⟨false, true, true, true, true, true⟩ : RevisionProposal).lawful
-- Art. 18: decision on 28 April 2017 in time for 2017; on 1 May 2017 not.
#guard art18InTime 2017 ⟨2017, 4, 28⟩
#guard !art18InTime 2017 ⟨2017, 5, 1⟩
-- Art. 19: rules adopted on 17 December 2013 do not trigger the revision.
#guard !art19Applies ⟨2013, 12, 17⟩
#guard art19Applies ⟨2014, 3, 11⟩

/-! ## Arts. 25 and 26 -/

#guard proposalInTime ⟨2017, 12, 20⟩
#guard !proposalInTime ⟨2018, 1, 1⟩
-- With Regulation 2020/2093 adopted on 17 December 2020 no extension; no ceiling in 2021.
#guard !extended (some mff2021Adopted) ⟨2021, 6, 1⟩
#guard applicableCeiling .totalCommitments 2021 (some mff2021Adopted) == 0
-- Hypothetically, without a new MFF the 2020 ceilings would apply in 2021.
#guard applicableCeiling .totalCommitments 2021 none == 140242
#guard applicableCeiling .h1b 2016 none == 46045
#guard entryIntoForce == ⟨2013, 12, 23⟩
#guard lastRunOffYear == 2023

end EuLaw.Economy.MFF2014Tests
