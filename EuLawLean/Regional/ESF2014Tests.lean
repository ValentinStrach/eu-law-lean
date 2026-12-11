import EuLawLean.Regional.ESF2014

/-!
# Tests: ESF Regulation (EU) No 1304/2013

Dates of the text, thematic concentration of an illustrative programme, eligibility of
expenditure, YEI eligibility and target group, matching and co-financing, the Art. 22a additional
pre-financing, the Art. 23 split of reimbursements, the ESF Committee and the Annex I indicators.
Regional figures are illustrative, not Eurostat data.
-/

namespace EuLaw.Regional.ESF2014.Tests

open EuLaw.Time EuLaw.Regional EuLaw.Regional.ESF2014

/-! ## Dates (Arts. 24, 26 to 29) -/

-- Art. 29: entry into force the day after publication.
#guard entryIntoForce == publication.addDays 1
#guard repealOf1081 == entryIntoForce.addDays 11
-- Art. 26.
#guard governingAct true == "32006R1081"
#guard governingAct false == "32013R1304"
-- Art. 24(2): delegation window.
#guard mayAdoptDelegated ⟨2015, 12, 1⟩
#guard !mayAdoptDelegated ⟨2021, 1, 1⟩
#guard !mayAdoptDelegated ⟨2013, 12, 20⟩
-- Art. 24(5): objection period of two months, four if extended.
#guard objectionEnd ⟨2015, 6, 10⟩ false == ⟨2015, 8, 10⟩
#guard objectionEnd ⟨2015, 6, 10⟩ true == ⟨2015, 10, 10⟩
#guard delegatedActMayEnterIntoForce ⟨2015, 6, 10⟩ ⟨2015, 8, 11⟩ false false false
#guard !delegatedActMayEnterIntoForce ⟨2015, 6, 10⟩ ⟨2015, 8, 11⟩ true false false
#guard delegatedActMayEnterIntoForce ⟨2015, 6, 10⟩ ⟨2015, 7, 1⟩ false false true
-- Art. 24(3): revocation.
#guard revocationEffective ⟨2019, 3, 5⟩ none == ⟨2019, 3, 6⟩
#guard revocationEffective ⟨2019, 3, 5⟩ (some ⟨2019, 4, 1⟩) == ⟨2019, 4, 1⟩
#guard revocationEffective ⟨2019, 3, 5⟩ (some ⟨2019, 3, 1⟩) == ⟨2019, 3, 6⟩
-- Still applying in December 2026 (closure and legacy of 2014-2020 programmes).
#guard stillApplies ⟨2026, 12, 12⟩
#guard !stillApplies ⟨2013, 12, 31⟩

/-! ## Investment priorities (Art. 3) -/

#guard IP.a2.to == .t8
#guard IP.b3.to == .t9
#guard IP.c4.to == .t10
#guard IP.d2.to == .t11
#guard (allIPs.filter fun ip => ip.to == .t9).length == 6
#guard IP.available .d1 true false
#guard IP.available .d1 false true

/-! ## Thematic concentration (Art. 4) -/

-- An illustrative programme for a more developed region (EUR).
def opMore : List Item :=
  [⟨.a1, 3000000, false, false⟩, ⟨.a2, 2000000, false, false⟩, ⟨.b1, 2000000, false, false⟩,
   ⟨.c3, 1500000, false, false⟩, ⟨.c4, 1000000, false, false⟩, ⟨.a5, 500000, false, false⟩]

def chosenMore : List IP := [.a1, .a2, .b1, .c3, .c4]

#guard base opMore == 10000000
#guard onIPs chosenMore opMore == 9500000
#guard concentrationMeets .moreDeveloped opMore chosenMore
-- Six priorities named: not allowed.
#guard !concentrationMeets .moreDeveloped opMore (.a5 :: chosenMore)
-- Duplicates are not allowed either.
#guard !concentrationMeets .moreDeveloped opMore [.a1, .a1, .a2]

-- An Art. 11(1) social innovation axis and the YEI allocation are left out of the base.
def opWithExcluded : List Item :=
  opMore ++ [⟨.a3, 4000000, true, false⟩, ⟨.a2, 5000000, false, true⟩]

#guard base opWithExcluded == 10000000
#guard concentrationMeets .moreDeveloped opWithExcluded chosenMore

-- A transition region programme with 78 % on five priorities: fails 80 %, meets 70 %.
def opTransition : List Item :=
  [⟨.a1, 2000, false, false⟩, ⟨.a2, 1500, false, false⟩, ⟨.b1, 1500, false, false⟩,
   ⟨.c1, 1200, false, false⟩, ⟨.c3, 1000, false, false⟩, ⟨.a4, 1400, false, false⟩,
   ⟨.b4, 1400, false, false⟩]

#guard concentrationMeets .transition opTransition [.a1, .a2, .b1, .a4, .b4]
#guard !concentrationMeets .moreDeveloped opTransition [.a1, .a2, .b1, .a4, .b4]

-- Art. 4(2): social inclusion share of a Member State.
def msResources (b : Nat) : List Item :=
  [⟨.a1, 600, false, false⟩, ⟨.c1, 400 - b, false, false⟩, ⟨.b1, b, false, false⟩]

#guard socialInclusionMeets (msResources 200)
#guard socialInclusionMeets (msResources 210)
#guard !socialInclusionMeets (msResources 190)
-- The YEI specific allocation programmed under (a)(ii) does not dilute the share.
#guard socialInclusionMeets (msResources 200 ++ [⟨.a2, 5000, false, true⟩])
-- But the matching ESF support does count.
#guard !socialInclusionMeets (msResources 200 ++ [⟨.a2, 5000, false, false⟩])

/-! ## Indicators (Art. 5, Annexes I and II) -/

-- A long-term unemployed person aged 56 with lower secondary education.
def pOld : Participant := { status := .unemployed true, age := 56, isced := 2 }
-- A NEET aged 19 with upper secondary education, from a rural area.
def pYoung : Participant := { status := .inactive false, age := 19, isced := 3, rural := true }
-- An employed graduate with a disability.
def pGrad : Participant := { status := .employed, age := 35, isced := 7, disability := true }

#guard allOutputIndicators.filter (·.counts pOld) == [.unemployed, .longTermUnemployed, .above54, .above54UnemployedOrInactive, .isced1to2]
#guard allOutputIndicators.filter (·.counts pYoung) == [.inactive, .inactiveNotInEducation, .below25, .isced3to4, .rural]
#guard allOutputIndicators.filter (·.counts pGrad) == [.employed, .isced5to8, .disabilities]
#guard tally [pOld, pYoung, pGrad] .unemployed == 1
#guard OutputIndicator.disabilities.dataClass == .special
#guard OutputIndicator.below25.dataClass == .personal
#guard (allOutputIndicators.filter (·.sampled)).length == 2
#guard yeiImmediate.length == 9
#guard annexIIApplies .a2 true
#guard !annexIIApplies .a1 true
#guard outputBaseline == 0

/-! ## Arts. 6, 10, 11 -/

#guard capacityBuildingDuty .transition false
#guard !capacityBuildingDuty .moreDeveloped false
#guard capacityBuildingDuty .moreDeveloped true
#guard transnationalOk ["DE", "AT"]
#guard !transnationalOk ["DE", "DE"]
-- Art. 11(2): more developed 50 % becomes 60 %; less developed in a low-GDP Member State 85 % to 95 %.
#guard axisMaxRate { category := .moreDeveloped } true == 60
#guard axisMaxRate { category := .moreDeveloped } false == 50
#guard axisMaxRate { category := .lessDeveloped, msLowGdp := true } true == 95

/-! ## Eligibility and simplified costs (Arts. 13 and 14) -/

#guard outsideUnionEligible 300000 10000000 .a1 true
#guard !outsideUnionEligible 300001 10000000 .a1 true
#guard !outsideUnionEligible 100000 10000000 .b1 true
#guard outsideUnionEligible 100000 10000000 .c2 true
#guard !outsideUnionEligible 100000 10000000 .c2 false
#guard outsideAreaEligible true true true
#guard !outsideAreaEligible true false true
#guard byRatio 1000 [3, 1] == [750, 250]
#guard !purchaseEligible .realEstate
#guard inKindEligible 1200 1200 true
#guard !inKindEligible 1201 1200 true
-- Art. 14(-1) sends the ESF to CPR Art. 67(2a): a EUR 50 000 grant must use simplified costs.
#guard CPR2014.scoMandatory 50000 false false
#guard (CommissionSco.reimbursement ⟨1500, 2000⟩ 12) == 18000
#guard CommissionSco.valid ⟨1500, 2000⟩
#guard auditable .reimbursementConditions && !auditable .memberStateAccounting

/-! ## YEI (Arts. 16 to 21) -/

-- Illustrative regions: 31 %, 22 % in a Member State with a 35 % increase, 22 % with 10 %.
#guard eligibleRegion ⟨3100, 500⟩
#guard eligibleRegion ⟨2200, 3500⟩
#guard !eligibleRegion ⟨2200, 1000⟩
#guard referenceYear false 2015 == 2012
#guard referenceYear true 2015 == 2015

def neet27 : YoungPerson :=
  { age := 27, neet := true, unemployedOrInactive := true, registered := false,
    residence := .eligibleRegion }

#guard !inTargetGroup neet27 false false
#guard inTargetGroup neet27 true false
#guard !inTargetGroup { neet27 with residence := .subRegion } true false
#guard inTargetGroup { neet27 with residence := .subRegion } true true
#guard !inTargetGroup { neet27 with neet := false } true true
#guard subRegionShareOk 10 100 true
#guard !subRegionShareOk 11 100 true
#guard !subRegionShareOk 5 100 false
#guard arrangementValid [.dedicatedAxis]
#guard !arrangementValid []
-- Art. 19(6).
#guard evaluationsOk [⟨2015, 11, 30⟩, ⟨2018, 10, 1⟩]
#guard !evaluationsOk [⟨2016, 2, 1⟩, ⟨2018, 10, 1⟩]
#guard !evaluationsOk [⟨2015, 11, 30⟩]
#guard evaluationsOk [⟨2015, 6, 1⟩, ⟨2015, 11, 30⟩]
-- Art. 21: EUR 900 million of Funds plus EUR 50 million of YEI: 6 % capped at EUR 50 million.
#guard taLimit 900000000 50000000 false == 50000000
#guard bestTaLimit 1000000000 1 == 50000000

/-! ## Financial support (Arts. 22, 22a, 23) -/

#guard allMatched [⟨1000000, 1000000⟩, ⟨500000, 650000⟩]
#guard !allMatched [⟨1000000, 999999⟩]
-- An axis covering a less developed and a transition region: the higher rate (80 %) applies.
#guard yeiAxisRate [{ category := .lessDeveloped }, { category := .transition }] == 80
-- YEI 1 000, ESF 1 000 at 50 %: national 1 000, overall 66,66 %.
#guard nationalCofinancing 1000 50 == 1000
#guard overallRateBp 1000 1000 50 == 6666
-- At 80 %: national 250, overall 2 000 / 2 250 = 88,88 %.
#guard overallRateBp 1000 1000 80 == 8888

-- Art. 22a: YEI allocation EUR 100 million; illustrative 1 % taken as the amount paid under CPR Art. 134(1)(b).
def paidB : Nat := CPR2014.atMilli 100000000 (CPR2014.initialPct 2015 false false)

#guard paidB == 1000000
#guard additionalPrefinancing 100000000 paidB == 29000000
#guard mustReimburse 29000000 [(⟨2016, 3, 1⟩, 10000000), (⟨2016, 5, 20⟩, 4000000)]
#guard reimbursement22a 29000000 [(⟨2016, 3, 1⟩, 10000000), (⟨2016, 5, 20⟩, 4000000)] == 29000000
#guard reimbursement22a 29000000 [(⟨2016, 3, 1⟩, 10000000), (⟨2016, 5, 23⟩, 4500000)] == 0
-- Filed one day late: not counted.
#guard reimbursement22a 29000000 [(⟨2016, 3, 1⟩, 10000000), (⟨2016, 5, 24⟩, 4500000)] == 29000000

-- Art. 23: three reimbursements, YEI allocation 100 remaining.
#guard splitAll 100 [60, 60, 100] == [(30, 30), (30, 30), (60, 40)]
#guard split 7 10 == (4, 3)
#guard esfByCategory 900 [2, 1] == [600, 300]

/-! ## ESF Committee (Art. 25) -/

-- 28 Member States and, illustratively, one Union-level organisation on each side.
#guard committeeMembers 28 2 == 86
#guard committeeMembers 27 0 == 81
#guard termOk 7 && !termOk 8
#guard opinionAdopted 15 29
#guard !opinionAdopted 14 28
#guard CommitteeTask.transnationalThemes.endorsement

end EuLaw.Regional.ESF2014.Tests
