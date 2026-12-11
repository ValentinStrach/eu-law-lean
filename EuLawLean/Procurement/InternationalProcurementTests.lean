import EuLawLean.Procurement.InternationalProcurement

/-!
# Tests: Regulation (EU) 2022/1031 (International Procurement Instrument)

Invented measures against an invented third country "XA", invented operators and procedures in
2026 to 2028. No real IPI measure or investigation is encoded.
-/

namespace EuLaw.Procurement.InternationalProcurement.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Procurement EuLaw.Procurement.InternationalProcurement

-- Art. 15, Art. 1(4), Art. 12 to 14: key dates.
#guard regulationApplies ⟨2022, 8, 30⟩ == true
#guard regulationApplies ⟨2022, 8, 29⟩ == false
#guard guidelinesDeadline == ⟨2023, 2, 28⟩
#guard reportDue 1 == ⟨2027, 8, 30⟩
#guard firstReviewDue none == ⟨2027, 8, 30⟩
#guard firstReviewDue (some ⟨2023, 3, 1⟩) == ⟨2027, 3, 1⟩
#guard firstReviewDue (some ⟨2024, 3, 1⟩) == ⟨2027, 8, 30⟩
#guard reviewDue none 1 == ⟨2032, 8, 30⟩

/-! ## Origin (Art. 3) -/

/-- A company constituted in Germany with real operations there, wholly owned from XA. -/
def deSubsidiary : Operator :=
  .legal "DE" true 5 [{ country := "XA", capitalBp := 10000, votesBp := 10000, appoints := 5 }]

/-- A Dutch letterbox company, 60 % of the votes held from XA. -/
def nlLetterbox : Operator := .legal "NL" false 5 [{ country := "XA", votesBp := 6000 }]

/-- A Dutch letterbox company whose XA shareholder appoints 3 of 5 board members. -/
def nlBoard : Operator := .legal "NL" false 5 [{ country := "XA", appoints := 3 }]

/-- A Dutch letterbox company whose XA shareholder appoints 2 of 4 board members only. -/
def nlHalfBoard : Operator := .legal "NL" false 4 [{ country := "XA", appoints := 2 }]

/-- A French engineering firm. -/
def frFirm : Operator := .legal "FR" true 7 []

/-- An XA state-owned builder. -/
def xaBuilder : Operator := .legal "XA" true 9 []

-- Art. 3(1)(b)(i): substantive operations in Germany: German, whoever owns it.
#guard deSubsidiary.originatesIn "XA" == false
#guard deSubsidiary.originatesIn "DE" == true
-- Art. 3(1)(b)(ii) and second subparagraph (b), (c): letterbox companies take the controller's origin.
#guard nlLetterbox.originatesIn "XA" == true
#guard nlLetterbox.originatesIn "NL" == false
#guard nlBoard.originatesIn "XA" == true
#guard nlHalfBoard.originatesIn "XA" == false
-- Art. 3(1)(a): a dual national of France and XA originates in both.
#guard (Operator.natural ["FR", "XA"] []).originatesIn "XA" == true
#guard (Operator.natural ["FR"] ["XA"]).originatesIn "XA" == true
-- Art. 3(3): exclusion for unverifiable origin only without reasonable explanation.
#guard excludedForUnverifiedOrigin true true false true == true
#guard excludedForUnverifiedOrigin true true true true == false
-- Art. 3(4): a service takes the origin of its provider.
#guard serviceOrigins xaBuilder == ["XA"]

/-- Art. 3(2): a consortium in which the XA builder has 10 % of the tender value. -/
def consortium10 : List Member :=
  [{ operator := frFirm, share := 9000 }, { operator := xaBuilder, share := 1000 }]

/-- The same consortium, the XA builder being necessary for the turnover criterion. -/
def consortium10needed : List Member :=
  [{ operator := frFirm, share := 9000 },
   { operator := xaBuilder, share := 1000, necessaryForSelection := true }]

/-- A consortium in which the XA builder has exactly 15 %. -/
def consortium15 : List Member :=
  [{ operator := frFirm, share := 8500 }, { operator := xaBuilder, share := 1500 }]

/-- Two XA members of 8 % each (aggregated: 16 %). -/
def consortium8plus8 : List Member :=
  [{ operator := frFirm, share := 8400 }, { operator := xaBuilder, share := 800 },
   { operator := nlLetterbox, share := 800 }]

#guard groupCaught "XA" consortium10 == false
#guard groupCaught "XA" consortium10needed == true
#guard groupCaught "XA" consortium15 == true
#guard groupCaught "XA" consortium8plus8 == true
#guard (Tenderer.group consortium10).caught "XA" == false
#guard (Tenderer.single deSubsidiary).caught "XA" == false

/-! ## Investigation (Arts. 4, 5) -/

-- Art. 4 and 5(1).
#guard mayInitiate .ownInitiative false false false false == true
#guard mayInitiate .memberState true true false false == true
#guard mayInitiate .unionInterestedParty true false false false == false
#guard mayInitiate .ownInitiative false false true false == false
#guard mayInitiate .ownInitiative false false true true == true

-- Art. 5(3): initiated Wednesday 20 January 2027: nine months end Wednesday 20 October 2027,
-- fourteen months Monday 20 March 2028.
#guard investigationDeadline [] ⟨2027, 1, 20⟩ false == (⟨2027, 10, 20⟩ : Date).toDays
#guard investigationDeadline [] ⟨2027, 1, 20⟩ true == (⟨2028, 3, 20⟩ : Date).toDays
-- Initiated Thursday 15 July 2027: 15 April 2028 is a Saturday, so the period ends Monday 17 April.
#guard investigationDeadline [] ⟨2027, 7, 15⟩ false == (⟨2028, 4, 17⟩ : Date).toDays

-- Art. 5(6)(b): phase-out no later than six months after the commitments.
#guard commitmentInTime ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ == true
#guard commitmentInTime ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ == false
#guard maySuspend false (some (⟨2027, 3, 1⟩, ⟨2027, 9, 1⟩)) == true
#guard maySuspend false none == false
#guard maySuspend true none == true
-- Art. 5(7) and 5(8).
#guard mustResume true false == true
#guard mustResume true true == false
#guard Step.ojNotice .suspension == true
#guard Step.ojNotice .report == false
-- Arts. 5(5), 6(1), 6(2).
#guard outcome .noSeriousRecurrentImpairment true == .terminate
#guard outcome .practiceExists false == .noMeasure
#guard outcome .practiceExists true == .adoptMeasure

/-! ## Measures (Art. 6) -/

/-- A 20 % score adjustment against XA, in force from 1 September 2026, at the floors. -/
def adj20 : Measure :=
  { country := "XA", kind := .scoreAdjustment, thresholdWorksConcessions := 1500000000,
    thresholdGoodsServices := 500000000, adjustmentBp := 2000, inForce := ⟨2026, 9, 1⟩ }

/-- The same measure with a works threshold of EUR 10 000 000 (below the floor). -/
def adjLowThreshold : Measure := { adj20 with thresholdWorksConcessions := 1000000000 }

/-- The same measure with a 60 % adjustment. -/
def adj60 : Measure := { adj20 with adjustmentBp := 6000 }

/-- An exclusion measure against XA from 1 September 2026, suspended on 1 June 2027. -/
def excl : Measure :=
  { country := "XA", kind := .exclusion, thresholdWorksConcessions := 2000000000,
    thresholdGoodsServices := 500000000, inForce := ⟨2026, 9, 1⟩, stoppedOn := some ⟨2027, 6, 1⟩ }

#guard adj20.wellFormed == true
#guard adjLowThreshold.wellFormed == false
#guard adj60.wellFormed == false
#guard excl.wellFormed == true
-- Art. 6(8): doubled where price is the only criterion.
#guard adj20.priceAdjustmentBp == 4000
-- Art. 6(11): expiry 1 September 2031, 1 September 2036 after one extension.
#guard adj20.expiryDay == (⟨2031, 9, 1⟩ : Date).toDays
#guard ({ adj20 with extensions := 1 } : Measure).expiryDay == (⟨2036, 9, 1⟩ : Date).toDays
#guard adj20.reviewNoticeInTime ⟨2030, 12, 1⟩ == true
#guard adj20.reviewNoticeInTime ⟨2030, 12, 2⟩ == false
#guard reviewDeadline [] ⟨2030, 12, 2⟩ == (⟨2031, 6, 2⟩ : Date).toDays

/-- A EUR 20 000 000 works contract launched 1 February 2027. -/
def bridge : Proc := { category := .works, valueCents := 2000000000, launched := ⟨2027, 2, 1⟩ }

/-- A EUR 4 900 000 supply of rolling stock. -/
def trains49 : Proc := { category := .goods, valueCents := 490000000, launched := ⟨2027, 2, 1⟩ }

/-- A EUR 5 000 000 supply, exactly at the floor. -/
def trains50 : Proc := { trains49 with valueCents := 500000000 }

#guard adj20.appliesTo bridge == true
#guard adj20.appliesTo trains49 == false
#guard adj20.appliesTo trains50 == true
-- Art. 1(4): launched before the measure, or after its expiry.
#guard adj20.appliesTo { bridge with launched := ⟨2026, 8, 31⟩ } == false
#guard adj20.appliesTo { bridge with launched := ⟨2031, 9, 1⟩ } == true
#guard adj20.appliesTo { bridge with launched := ⟨2031, 9, 2⟩ } == false
-- Art. 6(10): suspended from 1 June 2027; the measure sets its own EUR 20 000 000 works threshold.
#guard excl.appliesTo bridge == true
#guard excl.appliesTo { bridge with launched := ⟨2027, 6, 1⟩ } == false
#guard excl.appliesTo { bridge with valueCents := 1999999999 } == false
-- Art. 2(1)(k), 6(8), 7.
#guard adj20.appliesTo { bridge with coveredByAgreement := true } == false
#guard adj20.appliesTo { bridge with inMeasureScope := false } == false
#guard adj20.appliesTo { bridge with exemptAuthority := true } == false

/-- Art. 6(5): the supplies threshold of Directive 2014/24/EU for central authorities in 2027. -/
def dirThreshold : Nat :=
  (directiveThresholdAt .publicSector { type := .supplies, authority := .central } ⟨2027, 1, 1⟩).getD 0

#guard dirThreshold == 140000
#guard directiveThresholdAt .concessions { type := .works, authority := .central } ⟨2027, 1, 1⟩ == some 5404000
#guard directiveThresholdAt .utilities { type := .supplies, authority := .central } ⟨2027, 1, 1⟩ == some 432000

/-- A specific contract of EUR 200 000 under a dynamic purchasing system subject to the measure. -/
def dpsCall : Proc :=
  { category := .goods, valueCents := 20000000, launched := ⟨2027, 2, 1⟩,
    route := .dpsSpecific true, directiveThreshold := dirThreshold }

#guard adj20.appliesTo dpsCall == true
#guard adj20.appliesTo { dpsCall with valueCents := 10000000 } == false
#guard adj20.appliesTo { dpsCall with route := .dpsSpecific false } == false

/-- A call-off of EUR 6 000 000 under a framework agreement subject to the measure. -/
def callOff : Proc :=
  { category := .goods, valueCents := 600000000, launched := ⟨2027, 2, 1⟩,
    route := .frameworkCallOff true, directiveThreshold := dirThreshold }

-- Art. 6(5) and 8(1): no score adjustment, but the Art. 8 duties apply.
#guard adj20.appliesTo callOff == false
#guard obligationsApply adj20 callOff == true
#guard obligationsApply adj20 { callOff with route := .frameworkCallOff false } == false
#guard adj20.appliesTo { bridge with route := .smallLot } == false

/-! ## Treatment and ranking (Arts. 2(1)(d), 6(6) to 6(8), 9) -/

-- Quality-price award: XA builder scores 90, French firm 80; after 20 % the XA tender has 72.
#guard treatment adj20 bridge false false (.single xaBuilder) == .adjusted 2000
#guard treatment adj20 bridge false false (.single frFirm) == .unaffected
#guard rankingScore 90 (.adjusted 2000) == some 720000
#guard rankingScore 80 .unaffected == some 800000
-- Price-only award: XA offers 100, French firm 130; doubled 40 % makes the XA tender 140.
#guard treatment adj20 bridge true false (.single xaBuilder) == .adjusted 4000
#guard rankingPrice 100 (.adjusted 4000) == some 1400000
#guard rankingPrice 130 .unaffected == some 1300000
-- Art. 6(7): the XA tenderer, if it still wins, is paid its own price.
#guard contractPrice 100 (.adjusted 4000) == 100
-- Exclusion; and Art. 9 disapplication.
#guard treatment excl bridge false false (.single nlLetterbox) == .excluded
#guard treatment excl bridge false true (.single nlLetterbox) == .unaffected
#guard treatment excl bridge false false (.group consortium10) == .unaffected
-- Art. 9(1)(a): only XA tenders meet the requirements.
#guard mayDisapply "XA" [.single xaBuilder, .single nlLetterbox] false == true
#guard mayDisapply "XA" [.single xaBuilder, .single frFirm] false == false
#guard mayDisapply "XA" [] false == false
#guard mayDisapply "XA" [.single frFirm] true == true
-- Art. 9(2): award Thursday 3 December 2026; thirty days end Saturday 2 January 2027, so Monday 4.
#guard disapplicationNoticeDeadline [⟨2027, 1, 1⟩] ⟨2026, 12, 3⟩ == (⟨2027, 1, 4⟩ : Date).toDays
#guard ({ nameAndContact := true, objectDescription := true, originOfOperators := true,
          groundAndJustification := true } : DisapplicationNotice).complete == true
#guard ({ nameAndContact := true, objectDescription := true, originOfOperators := true,
          groundAndJustification := false } : DisapplicationNotice).complete == false

/-! ## Exemption list (Art. 7) -/

/-- A request for three towns, the other authorities holding 85 % of the value. -/
def towns : ExemptionRequest :=
  { populations := [12000, 31000, 49999], nonExemptValue := 85, totalValue := 100 }

#guard towns.grantable == true
#guard ({ towns with populations := [12000, 52000] } : ExemptionRequest).grantable == false
#guard ({ towns with nonExemptValue := 80 } : ExemptionRequest).grantable == false
#guard referencePeriod ⟨2027, 3, 15⟩ == (⟨2024, 1, 1⟩, ⟨2026, 12, 31⟩)
#guard listValidUntil ⟨2027, 6, 1⟩ == (⟨2030, 6, 1⟩ : Date).toDays

/-! ## Obligations of the successful tenderer (Art. 8) -/

/-- A EUR 10 000 000 supply contract: 30 % subcontracted to XA, 40 % XA goods. -/
def supplyOk : Execution :=
  { total := 1000000000, subcontractedToTargeted := 300000000, targetedSupplies := 400000000,
    otherOrigin := 600000000, suppliesContract := true }

/-- The same with 55 % XA goods. -/
def supplyBad : Execution :=
  { supplyOk with targetedSupplies := 550000000, otherOrigin := 450000000 }

#guard supplyOk.compliant == true
#guard supplyOk.safeHarbour == true
#guard supplyBad.compliant == false
-- Art. 8(1)(b) applies to supply contracts only.
#guard ({ supplyBad with suppliesContract := false } : Execution).compliant == true
-- Art. 8(1)(d): between EUR 1 000 000 and EUR 3 000 000 on a EUR 10 000 000 contract.
#guard chargeAllowed 1000000000 100000000 == true
#guard chargeAllowed 1000000000 300000000 == true
#guard chargeAllowed 1000000000 99999999 == false
#guard chargeAllowed 1000000000 300000001 == false
#guard mustRequestEvidence false true == true

/-! ## Committee (Art. 11(3)) -/

#guard (comitologyContext .exclusion).noOpinionBars == true
#guard (comitologyContext .scoreAdjustment).noOpinionBars == false

end EuLaw.Procurement.InternationalProcurement.Tests
