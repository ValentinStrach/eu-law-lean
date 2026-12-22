import EuLawLean.Customs.GreenLine

/-! Tests for Regulation (EC) No 866/2004 on the Green Line regime in Cyprus. -/

namespace EuLaw.Customs.GreenLine

open EuLaw.Time

-- Arts. 1 to 3: the line and checks.
#guard lineUses.length == 2
#guard checked "person" == true
#guard surveyed "segment" == true

-- Arts. 4, 4a, 5 and 5a: goods.
#guard goodsAdmitted { whollyObtained := true, crossing := "Ledra Street" }
#guard goodsAdmitted { whollyObtained := false, lastProcessing := true, crossing := "Pergamos" }
#guard !goodsAdmitted { whollyObtained := false, crossing := "Ledra Street" }
#guard !goodsAdmitted { whollyObtained := true, crossing := "Unlisted" }
#guard dutyOwed 1000 12 == 0
#guard temporaryAllowed true == false
#guard temporaryAllowed false == true
#guard declarationNeeded .publicEvent && !declarationNeeded .meansOfTransport
#guard !mayBeSent { exportRestricted := true, agricultural := false }
#guard refundPaid { exportRestricted := false, agricultural := true, exportRefund := 500 } == 0
#guard mayComeBack { sameDocuments := true } false false
#guard !mayComeBack { sameDocuments := false } false false

-- Arts. 6 and 7: allowances and taxation.
#guard valueExempt 260 false && !valueExempt 261 false
#guard countedValue 200 90 true == 200
#guard derogationLawful true true 3 && !derogationLawful true true 4
#guard deemedEstablishment .notEffectiveControl == .effectiveControl

-- Arts. 8 to 10: implementation, Annexes and policy.
#guard compliant "Republic of Cyprus" == true
#guard annexAmended true true false false && !annexAmended true true true false
#guard !policyChangeEffective none false ⟨2026, 7, 2⟩

-- Arts. 11 and 12: review and entry into force.
#guard annualReport 2026 == true
#guard firstReportMaxYears == 1

end EuLaw.Customs.GreenLine
