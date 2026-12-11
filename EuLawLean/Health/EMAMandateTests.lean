import EuLawLean.Health.EMAMandate

/-!
# Tests: Regulation (EU) 2022/123 on a reinforced role for the European Medicines Agency

Illustrative crises, products, devices and requests; quantities in units, dates as given.
-/

namespace EuLaw.Health.EMAMandate.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Health EuLaw.Health.EMAMandate

-- Art. 38: entry into force and application dates
#guard inForce == ⟨2022, 2, 1⟩
#guard articleApplies 6 ⟨2022, 3, 1⟩
#guard !articleApplies 6 ⟨2022, 2, 28⟩
-- Art. 38, third paragraph: Chapter IV from 2 February 2023, except Art. 30
#guard !articleApplies 22 ⟨2023, 2, 1⟩
#guard articleApplies 22 ⟨2023, 2, 2⟩
#guard articleApplies 30 ⟨2022, 3, 1⟩
#guard !articleApplies 39 ⟨2026, 12, 11⟩
-- Art. 184(2) of Regulation 2026/2648: Arts. 33 and 34 deleted from 24 December 2028
#guard articleApplies 34 ⟨2028, 12, 23⟩
#guard !articleApplies 34 ⟨2028, 12, 24⟩
#guard !articleApplies 33 ⟨2029, 1, 1⟩
#guard articleApplies 32 ⟨2029, 1, 1⟩

-- Art. 2(b): contamination of an active substance used across five Member States, shortages
-- possible in three; the same incident with shortages possible in one Member State only
def contamination : EventFacts := ⟨true, 5, false, true, 3, true⟩
def localIncident : EventFacts := ⟨true, 5, false, true, 1, true⟩
-- Art. 2(b): a cross-border chemical threat, no shortage expected
def chemicalThreat : EventFacts := ⟨true, 4, true, false, 0, true⟩
#guard isMajorEvent contamination
#guard !isMajorEvent localIncident
#guard isMajorEvent chemicalThreat
#guard !isMajorEvent { chemicalThreat with urgentCoordination := false }
#guard !isMajorEvent { chemicalThreat with memberStatesAtRisk := 1 }

-- Art. 4(3): raised by a Member State, recognised by the Commission after a positive opinion
#guard majorEventRecognised ⟨.memberState, true, true⟩
#guard !majorEventRecognised ⟨.agency, false, true⟩
#guard !majorEventRecognised ⟨.commission, true, false⟩

-- Art. 4(5): quality issue only; shortages in several Member States; both
#guard applicableArticles ⟨true, 0⟩ == [5]
#guard applicableArticles ⟨false, 3⟩ == [6, 7, 8, 9, 10, 11, 12]
#guard applicableArticles ⟨true, 2⟩ == [5, 6, 7, 8, 9, 10, 11, 12]
#guard applicableArticles ⟨false, 1⟩ == []

-- Art. 4(4): a major event recognised on 2 March 2026, confirmed addressed on 30 June 2026
def event2026 : CrisisPeriod := ⟨.majorEvent, ⟨2026, 3, 2⟩, some ⟨2026, 6, 30⟩⟩
#guard !event2026.active ⟨2026, 3, 1⟩
#guard event2026.active ⟨2026, 3, 2⟩
#guard event2026.active ⟨2026, 6, 29⟩
#guard !event2026.active ⟨2026, 6, 30⟩
-- Art. 6(3): a public health emergency whose recognition has not been terminated
def phe : CrisisPeriod := ⟨.publicHealthEmergency, ⟨2026, 10, 1⟩, none⟩
#guard phe.active ⟨2026, 12, 11⟩

-- Arts. 3, 15 and 21: chairs, size and meetings
#guard chairs .etf == [.agency, .chmpChairOrVice]
#guard steeringGroupMembers 27 == 29
#guard meetingTrigger .mssg false false true
#guard meetingTrigger .mssg false true false
#guard !meetingTrigger .mdssg false true true
#guard meetingTrigger .mdssg true false false
#guard rulesInForce true true
#guard !rulesInForce true false
#guard jointMeetingAllowed true true
#guard !jointMeetingAllowed true false

-- Art. 32: declarations of interest and conflicts
#guard declarationCurrent ⟨2026, 1, 15⟩ ⟨2027, 1, 15⟩
#guard !declarationCurrent ⟨2026, 1, 15⟩ ⟨2027, 1, 16⟩
#guard !mayTakePart true
#guard mayTakePart false

-- Arts. 6 and 22: lists adopted; no devices list before Chapter IV applies or for a major event
#guard listsAdopted .publicHealthEmergency ⟨2022, 6, 1⟩ == [.pheMedicines]
#guard listsAdopted .publicHealthEmergency ⟨2026, 10, 1⟩ == [.pheMedicines, .pheDevices]
#guard listsAdopted .majorEvent ⟨2026, 3, 2⟩ == [.majorEventMedicines]
#guard adoptedBy .pheDevices == .mdssg
#guard adoptedBy .majorEventMedicines == .mssg
-- Art. 6(1): list of therapeutic groups last updated on 1 September 2025
#guard !therapeuticGroupsOverdue ⟨2025, 9, 1⟩ ⟨2026, 9, 1⟩
#guard therapeuticGroupsOverdue ⟨2025, 9, 1⟩ ⟨2026, 9, 2⟩
#guard therapeuticGroupsListDue == ⟨2022, 8, 2⟩

-- Art. 6(6): a webpage without references to national registries is incomplete
#guard pageRequired true true true
#guard !pageRequired true true false
#guard pageCompliant requiredPageItems
#guard !pageCompliant [.name, .indications, .reason, .dates, .memberStates, .otherInformation]

-- Art. 2(h): 8 000 packs supplied against a demand of 10 000
#guard isShortage ⟨true, 8000, 10000⟩
#guard !isShortage ⟨true, 10000, 10000⟩
#guard !isShortage ⟨false, 0, 10000⟩

-- Art. 9(3): eleven minimum items; one missing
#guard medInfoComplete medInfoMinimum
#guard !medInfoComplete (medInfoMinimum.filter (· != .preventionPlan))

-- Arts. 9(2)(c) and 10(2): requests during a crisis for listed products not in the ESMP
#guard mahRequestAllowed true true false
#guard !mahRequestAllowed true true true
#guard !mahRequestAllowed true false false
#guard !mahRequestAllowed false true false

-- Arts. 10(2), (3): request of 2 March 2026 with a deadline of 9 March 2026
def request : InfoRequest := ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩⟩
#guard responseStatus request ⟨some ⟨2026, 3, 9⟩, false⟩ == .onTime
#guard responseStatus request ⟨some ⟨2026, 3, 10⟩, true⟩ == .lateJustified
#guard responseStatus request ⟨some ⟨2026, 3, 10⟩, false⟩ == .breach
#guard responseStatus request ⟨none, true⟩ == .lateJustified
#guard responseStatus request ⟨none, false⟩ == .breach

-- Art. 10(1): single point of contact by 2 September 2022
#guard spocTimely ⟨2022, 9, 2⟩
#guard !spocTimely ⟨2022, 9, 3⟩

-- Arts. 4(2) and 13(6)(h): channels and the ESMP deadline
#guard ncaChannels false == [.singlePointOfContact]
#guard ncaChannels true == [.singlePointOfContact, .esmp]
#guard !esmpDue ⟨2025, 2, 1⟩
#guard esmpDue ⟨2025, 2, 2⟩
-- Art. 13(3)(a), (4)(a)(i)
#guard mahUsesESMP true true false
#guard mahUsesESMP false false true
#guard !mahUsesESMP false true false

-- Art. 127(5) of Regulation 2026/2648
#guard governingFramework ⟨2027, 7, 1⟩ true true == .reg2022_123
#guard governingFramework ⟨2027, 7, 1⟩ false true == .unionConcernShortage
#guard governingFramework ⟨2027, 6, 23⟩ false true == .nationalOnly
#guard governingFramework ⟨2027, 7, 1⟩ false false == .nationalOnly

-- Art. 16(2): complete submission on Friday 4 December 2026; with 24 and 25 December as public
-- holidays the 20 days end on Monday 28 December 2026
def hol : List Date := [⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩]
#guard Date.ofDays (adviceDeadline [] ⟨2026, 12, 4⟩) == ⟨2026, 12, 24⟩
#guard Date.ofDays (adviceDeadline hol ⟨2026, 12, 4⟩) == ⟨2026, 12, 28⟩
#guard adviceFee == 0
#guard acceleratedAdviceAvailable .publicHealthEmergency true
#guard !acceleratedAdviceAvailable .majorEvent true
#guard !acceleratedAdviceAvailable .publicHealthEmergency false

-- Art. 17(1)(b): trial ended on 15 January 2026; Art. 37(4) gives 15 January 2027; the
-- Agency's deadline of 15 July 2026 is shorter, 15 January 2027 is not
#guard summaryTimelineValid [] ⟨2026, 1, 15⟩ false (Date.toDays ⟨2026, 7, 15⟩)
#guard !summaryTimelineValid [] ⟨2026, 1, 15⟩ false (Date.toDays ⟨2027, 1, 15⟩)

-- Art. 17(2)(b), (c): marketing authorisation on Monday 2 March 2026
#guard Date.ofDays (eparTarget [] ⟨2026, 3, 2⟩) == ⟨2026, 3, 9⟩
-- 2 May 2026 is a Saturday: the period ends on Monday 4 May 2026
#guard Date.ofDays (clinicalDataTarget [] ⟨2026, 3, 2⟩) == ⟨2026, 5, 4⟩

-- Art. 18(3), (7)
#guard validRequest (.memberStates 1)
#guard !validRequest (.memberStates 0)
#guard validRequest .commission
#guard art18Procedure ⟨2028, 12, 23⟩ true == .recommendation
#guard art18Procedure ⟨2028, 12, 24⟩ true == .temporaryEmergencyMA
#guard art18Procedure ⟨2029, 3, 1⟩ false == .recommendation

-- Art. 25(3): a self-certified class I device; a class III device under assessment
def classI : DeviceFacts := ⟨false, false⟩
def classIII : DeviceFacts := ⟨true, true⟩
#guard (devInfoRequired classI).length == 9
#guard (devInfoRequired classIII).length == 13
#guard (devInfoRequired ⟨true, false⟩).length == 12
#guard (devInfoRequired ⟨false, true⟩).length == 9
#guard devInfoComplete classI (devInfoRequired classIII)
#guard !devInfoComplete classIII (devInfoRequired classI)

-- Art. 26(1): device requests only during a public health emergency, once Chapter IV applies
#guard deviceRequestAllowed .publicHealthEmergency true true ⟨2026, 10, 2⟩
#guard !deviceRequestAllowed .publicHealthEmergency true true ⟨2022, 6, 1⟩
#guard !deviceRequestAllowed .majorEvent true true ⟨2026, 10, 2⟩
#guard !deviceRequestAllowed .publicHealthEmergency true false ⟨2026, 10, 2⟩

-- Art. 26(6): who provides the information
#guard deviceInfoProvider true false == .manufacturer
#guard deviceInfoProvider false true == .authorisedRepresentative
#guard deviceInfoProvider false false == .importer

-- Art. 25(3), second subparagraph: a queue with a listed ventilator behind an unlisted device
def queue : List Assessment := [⟨1, false⟩, ⟨2, true⟩, ⟨3, false⟩, ⟨4, true⟩]
#guard !prioritised queue
#guard prioritise queue == [⟨2, true⟩, ⟨4, true⟩, ⟨1, false⟩, ⟨3, false⟩]
#guard prioritised (prioritise queue)

-- Art. 36(1): reports by 31 December 2026, 2030, 2034
#guard reportDue 0 == ⟨2026, 12, 31⟩
#guard reportDue 1 == ⟨2030, 12, 31⟩
#guard reportYear 2034
#guard !reportYear 2028
#guard !reportYear 2022

end EuLaw.Health.EMAMandate.Tests
