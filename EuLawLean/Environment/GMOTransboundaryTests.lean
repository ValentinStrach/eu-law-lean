import EuLawLean.Environment.GMOTransboundary

/-! Tests for Regulation (EC) No 1946/2003 on transboundary movements of genetically modified
organisms, original text 32003R1946 (no amendments recorded). -/

namespace EuLaw.Environment.GMOTransboundary

open EuLaw.Time EuLaw.Time.Reg1182_71

-- Art. 20: published 5 November 2003, in force 25 November 2003.
#guard entryIntoForce == ⟨2003, 11, 25⟩
-- Art. 20(2): if the Protocol entered into force earlier, application from 25 November 2003.
#guard applicationDate ⟨2003, 9, 1⟩ == ⟨2003, 11, 25⟩
-- If the Protocol entered into force later, application from that later date.
#guard applicationDate ⟨2004, 1, 10⟩ == ⟨2004, 1, 10⟩

-- Organisms used below.
def gmSoy : Organism := ⟨true, false, true, false, false⟩
def mutagenesisWheat : Organism := ⟨true, true, true, false, false⟩
def gmVaccineHuman : Organism := ⟨true, false, true, true, true⟩
def gmVaccineVet : Organism := ⟨true, false, true, false, false⟩
def harmlessGM : Organism := ⟨true, false, false, false, false⟩

-- Arts. 2 and 3(2): scope.
#guard gmSoy.inScope
#guard !mutagenesisWheat.inScope
#guard !gmVaccineHuman.inScope
#guard gmVaccineVet.inScope
#guard !harmlessGM.inScope

-- Art. 3(14): territories and movements.
def france : Territory := ⟨1, true, true⟩
def germany : Territory := ⟨2, true, true⟩
def brazil : Territory := ⟨3, true, false⟩
def usa : Territory := ⟨4, false, false⟩
#guard !(Movement.mk france germany true).isTransboundary
#guard (Movement.mk france germany false).isTransboundary
#guard (Movement.mk france brazil true).isTransboundary
#guard (Movement.mk france usa true).isTransboundary
#guard !(Movement.mk france france false).isTransboundary

-- Arts. 4 and 8: when a notification is required.
def seedToBrazil : Export := ⟨gmSoy, .deliberateRelease, true, true, false, false, false, false⟩
#guard seedToBrazil.notificationRequired
-- Art. 8(2): soybeans for crushing need no notification.
#guard !{ seedToBrazil with use := .foodFeedProcessing }.notificationRequired
-- Art. 11(1): contained use.
#guard !{ seedToBrazil with use := .containedUse }.notificationRequired
-- Art. 8(1): COP-MOP clearance.
#guard !{ seedToBrazil with copMopNotLikelyAdverse := true }.notificationRequired
-- Art. 8(3): advance exemption counts only with adequate measures.
#guard seedToBrazil.notificationRequired
def exemptNoMeasures : Export := { seedToBrazil with exemptedInAdvance := true }
#guard exemptNoMeasures.notificationRequired
def exemptWithMeasures : Export := { exemptNoMeasures with adequateMeasures := true }
#guard !exemptWithMeasures.notificationRequired
-- Art. 8(3) speaks of a Party of import: a non-Party exemption does not count.
def nonPartyExempt : Export := { exemptWithMeasures with importerIsParty := false }
#guard nonPartyExempt.notificationRequired
-- Art. 4: second shipment.
#guard !{ seedToBrazil with first := false }.notificationRequired

-- Art. 5: consent.
def pending : AIAStatus := ⟨true, true, true, none, true⟩
def consented : AIAStatus := ⟨true, true, true, some .consent, true⟩
def refused : AIAStatus := ⟨true, true, true, some .refusal, true⟩
def askedMore : AIAStatus := ⟨true, true, true, some .moreInformation, true⟩
#guard !section1Permits seedToBrazil pending
#guard section1Permits seedToBrazil consented
#guard !section1Permits seedToBrazil refused
#guard !section1Permits seedToBrazil askedMore
-- Art. 5(3): procedure of the Party of import not followed.
#guard !section1Permits seedToBrazil { consented with procedureFollowed := false }
-- Art. 4 and Annex I: incomplete notification.
#guard !section1Permits seedToBrazil { consented with notificationComplete := false }
-- Art. 5(4): under a bilateral agreement, no consent needed but still notified.
def underAgreement : Export := { seedToBrazil with simplifiedOrAgreement := true }
#guard section1Permits underAgreement pending
#guard !section1Permits underAgreement { pending with notified := false }

-- Art. 5(2): notification received 2 February 2026; 270 days end on 30 October 2026.
#guard Date.ofDays (decisionPeriodLastDay ⟨2026, 2, 2⟩ 0) == ⟨2026, 10, 30⟩
#guard !reminderDue seedToBrazil ⟨2026, 2, 2⟩ 0 false ⟨2026, 10, 30⟩
#guard reminderDue seedToBrazil ⟨2026, 2, 2⟩ 0 false ⟨2026, 10, 31⟩
-- 20 days waiting for additional information postpone the reminder.
#guard !reminderDue seedToBrazil ⟨2026, 2, 2⟩ 20 false ⟨2026, 11, 19⟩
#guard reminderDue seedToBrazil ⟨2026, 2, 2⟩ 20 false ⟨2026, 11, 20⟩
-- Once decided, or for a non-Party of import, no Art. 5(2) reminder.
#guard !reminderDue seedToBrazil ⟨2026, 2, 2⟩ 0 true ⟨2026, 12, 1⟩
#guard !reminderDue { seedToBrazil with importerIsParty := false } ⟨2026, 2, 2⟩ 0 false ⟨2026, 12, 1⟩
-- Reminder received 2 November 2026: 60 days end on 1 January 2027.
#guard Date.ofDays (reminderResponseLastDay ⟨2026, 11, 2⟩) == ⟨2027, 1, 1⟩
#guard reminderAddressees.length == 4

-- Art. 6: five-year retention.
#guard recordRetentionEnd ⟨2026, 3, 15⟩ == ⟨2031, 3, 15⟩

-- Art. 7: review.
#guard mayRequestReview true false
#guard !mayRequestReview false false
#guard Date.ofDays (reviewResponseLastDay ⟨2026, 1, 5⟩) == ⟨2026, 4, 5⟩
#guard !reviewReminderDue ⟨2026, 1, 5⟩ false ⟨2026, 4, 5⟩
#guard reviewReminderDue ⟨2026, 1, 5⟩ false ⟨2026, 4, 6⟩
#guard !reviewReminderDue ⟨2026, 1, 5⟩ true ⟨2026, 4, 6⟩

-- Art. 9: a Commission authorisation of a GM maize for food and feed adopted on Friday
-- 4 December 2026; 15 days end on Saturday 19 December, so Monday 21 December.
def maizeAuth : UseDecision := ⟨⟨2026, 12, 4⟩, true, true, true, false, false⟩
#guard maizeAuth.reportable
#guard Date.ofDays (bchLastDay [] maizeAuth) == ⟨2026, 12, 21⟩
-- A field trial under Part B of a GMO not destined for food use abroad.
#guard !{ maizeAuth with partBRelease := true }.reportable
#guard { maizeAuth with partBRelease := true, foodFeedAbroadWithoutFurtherDecision := true }.reportable
#guard !{ maizeAuth with final := false }.reportable

-- Art. 10: food, feed and processing exports.
def soyExport : FoodFeedExport := ⟨true, true, false, false, false, true, false⟩
#guard soyExport.allowed
#guard !{ soyExport with authorisedInCommunity := false }.allowed
#guard { soyExport with authorisedInCommunity := false, expressAgreement := true }.allowed
#guard !{ soyExport with respectsImportDecision := false }.allowed
-- Art. 10(2): a developing country that declared under Art. 11(6) of the Protocol.
def toDeveloping : FoodFeedExport := { soyExport with developingOrTransition := true, declaredPriorDecision := true }
#guard !toDeveloping.allowed
#guard { toDeveloping with art11_6Followed := true }.allowed
#guard { toDeveloping with first := false }.allowed

-- Art. 12: documentation.
def bulkSoy : Consignment := ⟨.foodFeedProcessing, true, true, false⟩
#guard requiredItems bulkSoy == [.containsGMOs, .foodFeedNotForRelease, .contactPoint]
def singleEvent : Consignment := ⟨.foodFeedProcessing, true, false, false⟩
#guard requiredItems singleEvent == [.containsGMOs, .uniqueIdentifier, .foodFeedNotForRelease, .contactPoint]
def labStrain : Consignment := ⟨.containedUse, false, false, false⟩
#guard requiredItems labStrain == [.containsGMOs, .safeHandling, .contactPoint, .consignee]
def seeds : Consignment := ⟨.deliberateRelease, true, false, true⟩
#guard (requiredItems seeds).length == 7
#guard documentationComplete labStrain [.consignee, .contactPoint, .safeHandling, .containsGMOs]
#guard !documentationComplete labStrain [.containsGMOs, .contactPoint]

-- Art. 13: transit.
#guard transitNotificationRequired true true true
#guard !transitNotificationRequired true true false
#guard !transitNotificationRequired false true true

-- Art. 14: unintentional movements.
def pollenDrift : Occurrence := ⟨true, true, true, true⟩
#guard (recipients pollenDrift false).length == 5
#guard (recipients pollenDrift true).contains .internationalOrganisations
#guard recipients { pollenDrift with likelySignificantEffects := false } true == []

-- Annexes.
#guard annexI.length == 15
#guard (annexIRequired false false).length == 13
#guard (annexIRequired true true).length == 15
#guard notificationComplete false false (annexI.filter (· != .d_dates))
#guard !notificationComplete true false (annexI.filter (· != .d_dates))
#guard annexII.length == 11
#guard annexIII.length == 5

-- Art. 15(1)(e).
#guard (MSDecisionKind.containedUse 3 true).listed
#guard !(MSDecisionKind.containedUse 4 false).listed
#guard !(MSDecisionKind.containedUse 1 true).listed
#guard MSDecisionKind.partBRelease.listed
#guard Date.ofDays (art15LastDay [] ⟨2026, 3, 2⟩) == ⟨2026, 3, 17⟩

-- Art. 16(3).
#guard !InfoItem.riskAssessmentSummary.mayBeConfidential
#guard !InfoItem.namesAndAddresses.mayBeConfidential
#guard InfoItem.otherInformation.mayBeConfidential

-- Art. 17(2).
#guard designationValid 1 1 false
#guard !designationValid 1 2 false
#guard designationValid 1 2 true
#guard !designationValid 2 1 true
#guard !designationValid 1 0 true

-- Art. 18.
#guard penaltiesCompliant true true true ⟨2004, 11, 5⟩
#guard !penaltiesCompliant true true true ⟨2004, 11, 6⟩
#guard !penaltiesCompliant true false true ⟨2004, 6, 1⟩

-- Art. 19(1).
#guard nextReportDue ⟨2023, 6, 30⟩ none == ⟨2026, 6, 30⟩
#guard nextReportDue ⟨2023, 6, 30⟩ (some 48) == ⟨2027, 6, 30⟩

end EuLaw.Environment.GMOTransboundary
