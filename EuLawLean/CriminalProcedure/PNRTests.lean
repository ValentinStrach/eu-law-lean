import EuLawLean.CriminalProcedure.PNR

/-!
# Directive (EU) 2016/681: tests

Worked cases for `PNR.lean`. The flights, passengers and requests are invented and typical of
the situations the Directive addresses (a transatlantic flight, an intra-EU flight in a Member
State that opted in, a request for masked data in a fraud investigation).
-/

namespace EuLaw.CriminalProcedure.PNRTests

open EuLaw.Time EuLaw.CriminalProcedure.PNR

/-! ## Dates (Arts. 4(5), 7(3), 16, 18, 19, 22) -/

-- Art. 22: published 4 May 2016, in force on 24 May 2016 (the date of Art. 21(1)).
#guard entryIntoForce == ⟨2016, 5, 24⟩
#guard transpositionDeadline == ⟨2018, 5, 25⟩
#guard competentAuthoritiesListDue == ⟨2017, 5, 25⟩
#guard reviewDue == ⟨2020, 5, 25⟩
-- Art. 4(5): a PIU established on 25 May 2018 is notified by 25 June 2018.
#guard piuNotificationDue ⟨2018, 5, 25⟩ == ⟨2018, 6, 25⟩
-- Art. 16(2): protocols adopted on a given day become mandatory one year later.
#guard protocolsMandatoryFrom ⟨2017, 4, 28⟩ == ⟨2018, 4, 28⟩

/-! ## Flights and scope (Arts. 1 to 3) -/

/-- Test fixture for the worked cases above and below. -/
def brusselsNewYork : Flight := { origin := .member "BE", destination := .third }
/-- Test fixture for the worked cases above and below. -/
def parisRome : Flight := { origin := .member "FR", destination := .member "IT" }
/-- Test fixture for the worked cases above and below. -/
def parisNice : Flight := { origin := .member "FR", destination := .member "FR" }
/-- Test fixture for the worked cases above and below. -/
def istanbulFrankfurtMadrid : Flight :=
  { origin := .third, stops := [.member "DE"], destination := .member "ES" }
/-- Test fixture for the worked cases above and below. -/
def copenhagenBangkok : Flight := { origin := .member "DK", destination := .third }
/-- Test fixture for the worked cases above and below. -/
def viennaZurichLisbon : Flight :=
  { origin := .member "AT", stops := [.third], destination := .member "PT" }

-- Art. 3(2) and (3).
#guard brusselsNewYork.extraEU && !brusselsNewYork.intraEU
#guard parisRome.intraEU && !parisRome.extraEU
#guard !parisNice.intraEU && !parisNice.extraEU
#guard istanbulFrankfurtMadrid.extraEU
-- A stop-over in a third country makes a flight between Member States extra-EU.
#guard viennaZurichLisbon.extraEU && !viennaZurichLisbon.intraEU

-- Arts. 1(1) and 2: extra-EU always; intra-EU only after a notification.
#guard covered .none false brusselsNewYork
#guard !covered .none false parisRome
#guard covered .all false parisRome
#guard covered .selected true parisRome
#guard !covered .selected false parisRome
#guard !covered .all true parisNice

-- C-817/19, point 7.
#guard !c817IntraEUCompatible { choice := .all }
#guard c817IntraEUCompatible { choice := .all, genuineThreat := true }
#guard c817IntraEUCompatible { choice := .selected, selectionOnIndications := true, regularlyReviewed := true }
#guard !c817IntraEUCompatible { choice := .selected, selectionOnIndications := true }
#guard !c817IntraEUCompatible { choice := .all, genuineThreat := true, borderControlPurpose := true }
#guard c817IntraEUCompatible { choice := .none }

/-! ## Art. 8: recipients and timing -/

/-- Test fixture for the worked cases above and below. -/
def onlyFrance (c : String) : Bool := c == "FR"

#guard recipients onlyFrance brusselsNewYork == ["BE"]
#guard recipients onlyFrance istanbulFrankfurtMadrid == ["DE", "ES"]
-- Denmark is not bound (recital 40).
#guard recipients onlyFrance copenhagenBangkok == []
-- Intra-EU: only the Member States collecting intra-EU data.
#guard recipients onlyFrance parisRome == ["FR"]
#guard recipients onlyFrance parisNice == []
#guard obligedCarrier "Operating Air" ["Marketing Air"] == "Operating Air"

-- Art. 8(3)(a): 24 to 48 hours before departure, in minutes.
#guard (Push.advance (30 * 60)).timely
#guard (Push.advance (24 * 60)).timely
#guard (Push.advance (48 * 60)).timely
#guard !(Push.advance (48 * 60 + 1)).timely
#guard !(Push.advance (12 * 60)).timely
#guard Push.closure.timely
#guard (Push.onRequest true).timely
#guard art8Compliant [.advance (36 * 60), .closure]
#guard !art8Compliant [.advance (72 * 60), .closure]
#guard !art8Compliant [.closure, .onRequest true]

/-! ## Annexes and offences -/

#guard annexI.length == 19
#guard annexII.length == 26
#guard seriousCrime (some .fraud) 36
#guard !seriousCrime (some .fraud) 35
#guard !seriousCrime none 120
#guard inScope true none 0
#guard !inScope false (some .cybercrime) 24

-- Arts. 6(1) and 13(4): data outside Annex I and sensitive data are deleted on receipt.
#guard deleteOnReceipt { item := none }
#guard deleteOnReceipt { item := some .generalRemarks, revealsSensitive := true }
#guard !deleteOnReceipt { item := some .seat }

-- Art. 12(2): masked elements.
#guard masked .names false
#guard masked .api false
#guard masked .payment true && !masked .payment false
#guard !masked .itinerary true
#guard !masked .history true

/-! ## Art. 6: purposes and assessment -/

#guard Purpose.caseRequest.permitted
#guard !Purpose.other.permitted
#guard assessmentLawful { method := .databases, art63aDatabase := true }
#guard !assessmentLawful { method := .databases }
/-- Test fixture for the worked cases above and below. -/
def goodCriteria : Assessment :=
  { method := .criteria, targetedProportionateSpecific := true, nonDiscriminatory := true, regularlyReviewed := true }
#guard assessmentLawful goodCriteria
#guard !assessmentLawful { goodCriteria with selfLearning := true }
#guard !assessmentLawful { goodCriteria with basedOnSensitive := true }
#guard !mayTransmit {}
#guard mayTransmit { individuallyReviewed := true }
#guard !adverseDecisionPermitted true false

/-! ## Art. 12: retention, masking and deletion -/

/-- Test fixture for the worked cases above and below. -/
def jan15 : Date := ⟨2026, 1, 15⟩

-- Full until 15 July 2026, masked until 15 January 2031, then deleted.
#guard stage jan15 ⟨2026, 7, 15⟩ == .full
#guard stage jan15 ⟨2026, 7, 16⟩ == .masked
#guard stage jan15 ⟨2031, 1, 15⟩ == .masked
#guard stage jan15 ⟨2031, 1, 16⟩ == .deleted
-- Transfer on 31 August 2026: six months end on 28 February 2027.
#guard stage ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ == .full
#guard stage ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ == .masked
-- Transfer on 29 February 2028: five years end on 28 February 2033.
#guard stage ⟨2028, 2, 29⟩ ⟨2033, 2, 28⟩ == .masked
#guard stage ⟨2028, 2, 29⟩ ⟨2033, 3, 1⟩ == .deleted

/-- Test fixture for the worked cases above and below. -/
def judicialOk : Disclosure := ⟨true, .judicial⟩
/-- Test fixture for the worked cases above and below. -/
def piuSelf : Disclosure := ⟨true, .otherAuthority true true true⟩
/-- Test fixture for the worked cases above and below. -/
def prosecutorOk : Disclosure := ⟨true, .otherAuthority false true true⟩

-- Within six months, names are visible without approval.
#guard visible approvedText jan15 ⟨2026, 3, 1⟩ .names false none
-- After six months, only with an Art. 12(3) approval.
#guard !visible approvedText jan15 ⟨2026, 9, 1⟩ .names false none
#guard visible approvedText jan15 ⟨2026, 9, 1⟩ .names false (some judicialOk)
#guard !visible approvedText jan15 ⟨2026, 9, 1⟩ .names false (some ⟨false, .judicial⟩)
#guard visible approvedText jan15 ⟨2026, 9, 1⟩ .itinerary false none
-- C-817/19, point 4: the PIU cannot approve its own disclosure.
#guard visible approvedText jan15 ⟨2026, 9, 1⟩ .names false (some piuSelf)
#guard !visible approvedC817 jan15 ⟨2026, 9, 1⟩ .names false (some piuSelf)
#guard visible approvedC817 jan15 ⟨2026, 9, 1⟩ .names false (some prosecutorOk)
#guard !approvedText ⟨true, .otherAuthority false false true⟩
-- After five years, nothing.
#guard !visible approvedText jan15 ⟨2031, 2, 1⟩ .itinerary false (some judicialOk)

-- C-817/19, point 5: without objective material, deletion after six months.
#guard stageC817 jan15 ⟨2026, 9, 1⟩ false == .deleted
#guard stageC817 jan15 ⟨2026, 9, 1⟩ true == .masked
#guard stageC817 jan15 ⟨2026, 7, 1⟩ false == .full
#guard stageC817 jan15 ⟨2031, 2, 1⟩ true == .deleted

-- Art. 12(5): negative results until the underlying data are deleted.
#guard resultMayBeKept true false jan15 ⟨2027, 1, 1⟩
#guard !resultMayBeKept true false jan15 ⟨2032, 1, 1⟩
#guard !resultMayBeKept false false jan15 ⟨2026, 2, 1⟩
-- Art. 13(6): records five years.
#guard recordsKeptUntil jan15 == (Date.mk 2031 1 15).toDays

/-! ## Arts. 9 to 11: exchanges -/

#guard mustProvide { reasoned := true }
#guard !mustProvide { reasoned := false }
#guard !mustProvide { reasoned := true, dataMasked := true }
#guard mustProvide { reasoned := true, dataMasked := true, disclosure := some judicialOk }
#guard !mustProvide { reasoned := true, directFromCompetentAuthority := true, emergency := true }
#guard mustProvide { reasoned := true, directFromCompetentAuthority := true, emergency := true, copyToOwnPiu := true }
#guard europolRequestValid ⟨true, true, true, true⟩
#guard !europolRequestValid ⟨true, false, true, true⟩

/-- Test fixture for the worked cases above and below. -/
def baseTransfer : ThirdCountryTransfer :=
  { caseByCase := true, fdConditions := true, necessary := true, onwardUndertaking := true, art92Conditions := true }
#guard thirdCountryPermitted baseTransfer
#guard !thirdCountryPermitted { baseTransfer with fromOtherMemberState := true }
#guard thirdCountryPermitted { baseTransfer with fromOtherMemberState := true, priorConsent := true }
#guard thirdCountryPermitted { baseTransfer with fromOtherMemberState := true, essential := true, consentNotInTime := true }
#guard !thirdCountryPermitted { baseTransfer with onwardUndertaking := false }

/-! ## Data protection regime and breaches (Art. 13, C-817/19 point 1) -/

#guard dataProtectionRegime .piu false == .led
#guard dataProtectionRegime .competentAuthority false == .led
#guard dataProtectionRegime .piu true == .gdpr
#guard dataProtectionRegime .airCarrier false == .gdpr
#guard breachCommunicated .highRisk false
#guard breachCommunicated .risk true
#guard !breachCommunicated .risk false

end EuLaw.CriminalProcedure.PNRTests
