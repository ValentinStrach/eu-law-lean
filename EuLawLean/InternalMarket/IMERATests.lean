import EuLawLean.InternalMarket.IMERA

/-!
# Regulation (EU) 2024/2747 (Internal Market Emergency and Resilience Act): tests

Worked cases run through `EuLaw.InternalMarket.IMERA`: a hypothetical crisis in which the
Council activates the vigilance mode for respirator masks and then the emergency mode with a
list of crisis-relevant goods, the national measures taken in response, information requests,
priority-rated requests and fines, joint procurement, and the link with the emergency
procedures of the Low Voltage Directive, the Lifts Directive and the PPE Regulation. All
dates of the scenario are invented; no mode had been activated when the text was read.
-/

namespace EuLaw.InternalMarket.IMERATests

open EuLaw.Time EuLaw.InternalMarket.IMERA

/-! ## Dates (Arts. 44, 46, 48) -/

-- Art. 48: in force on 28 November 2024, applicable from 29 May 2026.
#guard inForce == ⟨2024, 11, 28⟩
#guard !applies ⟨2026, 5, 28⟩
#guard applies ⟨2026, 5, 29⟩
-- On the day the text was read (24 December 2026) the Regulation applies.
#guard applies ⟨2026, 12, 24⟩
-- Art. 46(1): evaluations on 29 November 2029 and 29 November 2034.
#guard evaluationDue 0 == ⟨2029, 11, 29⟩
#guard evaluationDue 1 == ⟨2034, 11, 29⟩
-- Art. 46(2): an emergency mode deactivated on 15 March 2028 is evaluated by 15 July 2028.
#guard crisisReportDue ⟨2028, 3, 15⟩ == ⟨2028, 7, 15⟩

/-! ## Scope (Art. 2) -/

-- Art. 2(3): Art. 23 (transparency) applies to medicinal products, Art. 27 does not.
#guard articleApplies (some .medicinalProduct) 23
#guard !articleApplies (some .medicinalProduct) 27
#guard articleApplies (some .medicalCountermeasure) 44
-- Art. 2(2)(f): financial services are outside every article, Art. 21 included.
#guard !articleApplies (some .financialService) 21
-- Respirator masks (personal protective equipment) are not excluded.
#guard articleApplies none 29

/-! ## Governance and contingency (Arts. 4, 12, 13) -/

#guard boardMeetingsOk 3
#guard !boardMeetingsOk 2
-- Art. 12(4): tests in June 2026, May 2028, April 2030 are regular; a three-year gap is not.
#guard stressTestsRegular [⟨2026, 6, 10⟩, ⟨2028, 5, 20⟩, ⟨2030, 4, 30⟩]
#guard !stressTestsRegular [⟨2026, 6, 10⟩, ⟨2029, 6, 10⟩]
-- Art. 13(1): an alert by Belgium goes to the Commission and the other Member States.
#guard alertRecipients "BE" ["BE", "NL", "LU"] == ["Commission", "NL", "LU"]
#guard alertFactors.length == 4

/-! ## Vigilance mode (Arts. 14 to 16) -/

/-- Vigilance mode for masks from 1 February 2027 to 31 July 2027, extended to 31 January
    2028. -/
def masksVigilance : VigilanceAct :=
  { criticalGoods := ["respirator masks", "filter media"],
    period := { first := ⟨2027, 2, 1⟩, initialLast := ⟨2027, 7, 31⟩,
                extensions := [⟨2028, 1, 31⟩] } }

-- Art. 3(2): escalation expected within four months.
#guard masksVigilance.lawful true 4
-- Art. 3(2): a threat expected in nine months is too remote.
#guard !masksVigilance.lawful true 9
-- Art. 14(1)(b): no list of goods of critical importance, no lawful act.
#guard !({ masksVigilance with criticalGoods := [] } : VigilanceAct).lawful true 4
-- Art. 14(1): seven months initially is too long.
#guard !durationOk ⟨2027, 2, 1⟩ ⟨2027, 8, 31⟩
-- Art. 15(1): extension by more than six months at a time is unlawful.
#guard !extensionOk ⟨2027, 7, 31⟩ ⟨2028, 2, 15⟩
-- Art. 15(1): a proposal on 25 June 2027 meets the 30-day best efforts target for 31 July.
#guard extensionProposalTimely ⟨2027, 6, 25⟩ ⟨2027, 7, 31⟩ false
#guard !extensionProposalTimely ⟨2027, 7, 10⟩ ⟨2027, 7, 31⟩ false
-- Art. 16(1): monitoring in December 2027, after the extension, not in March 2028.
#guard monitoringDuty masksVigilance ⟨2027, 12, 1⟩
#guard !monitoringDuty masksVigilance ⟨2028, 3, 1⟩
-- Art. 15(2): partial deactivation for filter media.
#guard masksVigilance.coveredGoods ["filter media"] == ["respirator masks"]
-- Art. 16(4): no request where the information is available elsewhere.
#guard !voluntaryRequestAllowed true true true
#guard voluntaryRequestAllowed true false true

/-! ## Emergency mode (Arts. 17 to 19) -/

/-- Facts: border closures obstruct the movement of masks, two sectors are affected, supply
    chains are disrupted and masks cannot be substituted. -/
def crisisFacts : EmergencyFacts :=
  { sectorsAffected := 2, supplyChainDisruption := true, substitutable := false }

/-- Emergency mode from 1 October 2027 to 31 March 2028, with a list of crisis-relevant
    goods. -/
def masksEmergency : EmergencyAct :=
  { crisisRelevant := ["respirator masks", "low voltage ventilators"],
    period := { first := ⟨2027, 10, 1⟩, initialLast := ⟨2028, 3, 31⟩ } }

#guard crisisFacts.criteria
#guard masksEmergency.lawful crisisFacts
-- Art. 17(1), second subparagraph: if the goods could be substituted, no activation.
#guard !({ crisisFacts with substitutable := true } : EmergencyFacts).criteria
-- Art. 17(1): no obstacle to free movement, no activation even with IPCR activated.
#guard !({ crisisFacts with obstacleToFreeMovement := false } : EmergencyFacts).criteria
#guard ({ otherMechanismActivated := true, incidents := 12 } : Indicators).count == 2
-- Art. 18(2): no prior vigilance needed; monitoring continues if the modes coexist.
#guard monitoringContinues .coexists
#guard !monitoringContinues .replacesEntirely
-- Arts. 19(2), 15(2): deactivated on 1 February 2028, the mode is off that day.
/-- The emergency mode deactivated from 1 February 2028 (Art. 19(2)). -/
def deactivated : Activation :=
  { masksEmergency.period with deactivatedFrom := some ⟨2028, 2, 1⟩ }

#guard !deactivated.activeOn ⟨2028, 2, 1⟩
#guard deactivated.activeOn ⟨2028, 1, 31⟩

/-! ## Free movement (Arts. 20, 21, 23) -/

-- Art. 21(b): a national export ban on masks is prohibited during the mode.
#guard art21Breaches { exportOrTransitBan := true } == [.b]
#guard !art21Allowed true { exportOrTransitBan := true }
-- Outside the mode Art. 21 is not the test.
#guard art21Allowed false { exportOrTransitBan := true }
-- Art. 21(h): blocking cross-border commuters while internal travel is free is prohibited.
#guard art21Breaches { restrictsCommuting := true } == [.h]
-- Art. 21(h): a general lockdown applying internally too is not caught by point (h).
#guard art21Breaches { restrictsCommuting := true, noInternalRestriction := false } == []
-- Art. 21(c): an export licence causing shortages; Art. 21(a): open-ended.
/-- An open-ended export licence requirement that causes shortages (Art. 21(a), (c)). -/
def licence : NationalMeasure :=
  { exportOrServiceRestriction := true, causesShortage := true, limitedInTime := false }

#guard art21Breaches licence == [.a, .c]
-- Art. 20(4): information on 2 October for a measure in force on 3 October is in time.
#guard informedInTime ⟨2027, 10, 2⟩ ⟨2027, 10, 3⟩
#guard !informedInTime ⟨2027, 10, 3⟩ ⟨2027, 10, 3⟩
-- Art. 23(1): a quarantine for travellers from another Member State must be communicated.
#guard art23Duty true true false
#guard !art23Duty true true true
#guard (Art23Communication.mk true true false).complete == false

/-! ## Information requests (Arts. 26, 27) -/

#guard twoTier masksEmergency "respirator masks" ⟨2027, 11, 1⟩
-- Art. 26(1): goods not on the list cannot be targeted.
#guard !twoTier masksEmergency "gloves" ⟨2027, 11, 1⟩
#guard voluntaryInvitation true {}
#guard !voluntaryInvitation true { noOtherSource := false }
#guard mandatoryRequest true true false true false
-- Art. 27(13): no request touching national security.
#guard !mandatoryRequest true true false true true
-- Art. 27(7)(e): a decision notified on Monday 1 November 2027 allows at most until
-- Monday 29 November 2027 (20 working days, no holiday assumed).
#guard latestReplyDay [] ⟨2027, 11, 1⟩ == ⟨2027, 11, 29⟩
#guard timeLimitOk [] ⟨2027, 11, 1⟩ ⟨2027, 11, 22⟩
#guard !timeLimitOk [] ⟨2027, 11, 1⟩ ⟨2027, 11, 30⟩
-- Art. 27(7): extension requested on 20 November for a 22 November limit is in time.
#guard extensionRequestTimely ⟨2027, 11, 20⟩ ⟨2027, 11, 22⟩ false true
#guard !extensionRequestTimely ⟨2027, 11, 21⟩ ⟨2027, 11, 22⟩ false true
-- Reply to a request made on Friday 19 November 2027 is due on Monday 22 November.
#guard extensionReplyDue [] ⟨2027, 11, 19⟩ == ⟨2027, 11, 22⟩
#guard mayRefuse true true

/-! ## Emergency procedures in product legislation (Art. 28) -/

#guard art28Available masksEmergency "low voltage ventilators" ⟨2027, 12, 1⟩ true
-- Art. 28(2): not after the last day of the mode.
#guard !art28Available masksEmergency "low voltage ventilators" ⟨2028, 4, 1⟩ true
-- The Low Voltage Directive emergency rules then apply to the ventilators.
#guard LowVoltage.emergencyApplies
  (toProductConditions { art28Act := true, listed := true, modeActive := true })
#guard !LowVoltage.emergencyApplies
  (toProductConditions { art28Act := true, listed := true, modeActive := false })
-- Art. 19(3): Art. 29 measures stop on deactivation; Art. 21 is not in Arts. 27 to 35.
#guard !responseMeasureApplies 29 masksEmergency ⟨2028, 4, 1⟩
#guard responseMeasureApplies 21 masksEmergency ⟨2028, 4, 1⟩

/-! ## Priority-rated requests and fines (Arts. 29 to 33) -/

#guard PriorityConditions.ok true {}
#guard !PriorityConditions.ok true { otherMeasuresInsufficient := false }
#guard !PriorityConditions.ok true { nationalSecurity := true }
#guard !bindingActPossible true false
#guard liabilityWaived true true true false
#guard !liabilityWaived true true true true
-- Art. 29(10): EUR 80 000 on a large manufacturer, not on an SME.
#guard fineLawful true true true true false 80000
#guard !fineLawful true true true true true 80000
#guard fineLawful true true true true true 25000
-- Art. 31: aware on 10 January 2028, no interruption: deadline 10 January 2030.
#guard impositionDeadline ⟨2028, 1, 10⟩ none 0 == ⟨2030, 1, 10⟩
-- Interrupted on 1 June 2029: restarts to 1 June 2031, capped at 10 January 2032.
#guard impositionDeadline ⟨2028, 1, 10⟩ (some ⟨2029, 6, 1⟩) 0 == ⟨2031, 6, 1⟩
#guard impositionDeadline ⟨2028, 1, 10⟩ (some ⟨2031, 6, 1⟩) 0 == ⟨2032, 1, 10⟩
-- Art. 31(2): continuous non-compliance ending on 30 April 2028 starts the clock then.
#guard impositionStart ⟨2028, 1, 10⟩ (some ⟨2028, 4, 30⟩) == ⟨2028, 4, 30⟩
-- Art. 32: decision final on 1 March 2029: enforceable until 1 March 2034.
#guard enforcementDeadline ⟨2029, 3, 1⟩ none 0 == ⟨2034, 3, 1⟩
-- Art. 33(2): findings on 1 February 2029, observations until at least 22 February.
#guard observationLimitOk ⟨2029, 2, 1⟩ ⟨2029, 2, 22⟩
#guard !observationLimitOk ⟨2029, 2, 1⟩ ⟨2029, 2, 15⟩

/-! ## Public procurement (Arts. 36 to 41) -/

#guard procurementRequestAdmissible 2 true true
#guard !procurementRequestAdmissible 1 true true
-- Art. 38(2)(a): raising the value by 80 % in an emergency, without substantial alteration.
#guard modification 80 true true false == .allowed
#guard modification 80 true true true == .refused
#guard modification 30 false false false == .financialRegulation
#guard modification 120 true true false == .refused
-- Art. 38(2)(b): 6 of 11 participating Member States is a simple majority; 5 of 10 is not.
#guard joiningAllowed 6 11 true true false
#guard !joiningAllowed 5 10 true true false
-- Art. 39(2): Norway (EFTA) and Monaco may join, the United States may not.
#guard Participant.efta.eligible
#guard Participant.microstate.eligible
#guard !Participant.otherThirdCountry.eligible
-- Art. 40: launching a national tender without consulting is a breach during the mode.
#guard !art40Complied true true false true
#guard art40Complied false false false false
-- Art. 41: additional quantities with the Commission's agreement after consultation.
#guard ownProcurementAllowed true true true false
#guard !ownProcurementAllowed true true false false
#guard clauseBinds masksEmergency ⟨2027, 12, 15⟩ true
#guard !clauseBinds masksEmergency ⟨2028, 5, 1⟩ true

end EuLaw.InternalMarket.IMERATests
