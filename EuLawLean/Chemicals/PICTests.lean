import EuLawLean.Chemicals.PIC

/-!
# Tests for Regulation (EU) No 649/2012 (PIC Regulation)

Realistic export scenarios for Arts. 2, 8, 14, 15, 19 and 31, with substances listed in the
version of 1 October 2026: atrazine (Annex I, Parts 1 and 2), paraquat (Parts 1 and 2), DDT
(Annex I, Part 3, and Annex V, Part 1).
-/

namespace EuLaw.Chemicals.PIC.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Chemicals.PIC

-- Art. 31: entry into force and application.
#guard entryIntoForceDate == ⟨2012, 8, 16⟩
#guard application == ⟨2014, 3, 1⟩

-- Art. 8(2): latest dates for an export on 10 March 2026.
#guard latestDate ⟨2026, 3, 10⟩ notifyLead == ⟨2026, 2, 3⟩
#guard latestDate ⟨2026, 3, 10⟩ forwardLead == ⟨2026, 2, 13⟩
#guard latestDate ⟨2026, 3, 10⟩ receiptLead == ⟨2026, 2, 23⟩
#guard timely ⟨2026, 2, 3⟩ ⟨2026, 3, 10⟩ notifyLead
#guard !timely ⟨2026, 2, 4⟩ ⟨2026, 3, 10⟩ notifyLead
#guard dnaForwardOk ⟨2026, 2, 13⟩ ⟨2026, 3, 10⟩
#guard !receiptOk ⟨2026, 2, 24⟩ ⟨2026, 3, 10⟩

-- Atrazine: Annex I, Parts 1 and 2 (a plant protection product ban, p(1), listed as "p" in Part 2).
def atrazine : Listing := { part1 := true, part2 := true }
#guard atrazine.WellFormed
#guard !Listing.WellFormed { part1 := true, part2 := true, part3 := true }

-- Art. 23(2): banned in p(1), no other pesticide use: Parts 1 and 2; other pesticide uses
-- still allowed: Part 1 only.
def atrazineAction : UnionAction := { p1 := .banned, p2 := .notUsed }
def partialAction : UnionAction := { p1 := .banned, p2 := .allowed }
#guard qualifiesPart1 atrazineAction && qualifiesPart2 atrazineAction
#guard qualifiesPart1 partialAction && !qualifiesPart2 partialAction
#guard !qualifiesPart1 {}

-- A first export of atrazine in 2026, notified on 1 February, explicit consent of 1 June 2025.
def atrazineExport : ExportCase :=
  { exportDate := ⟨2026, 3, 10⟩, listing := atrazine, notifiedOn := some ⟨2026, 2, 1⟩,
    consent := .explicitConsent ⟨2025, 6, 1⟩ none false }
#guard inScope atrazineExport
#guard notificationRequired atrazineExport
#guard exportDecision atrazineExport == .permitted
#guard requiredRin atrazineExport == some .notification

-- Notified on 10 February: too late (fewer than 35 days).
def lateNotice : ExportCase := { atrazineExport with notifiedOn := some ⟨2026, 2, 10⟩ }
#guard exportDecision lateNotice == .blocked [.notification]

-- Art. 8(2): a second export in the same calendar year needs no new notification.
def secondExport : ExportCase :=
  { atrazineExport with exportDate := ⟨2026, 6, 1⟩, notifiedOn := none, priorExports := [⟨2026, 3, 10⟩] }
#guard !notificationRequired secondExport
#guard exportDecision secondExport == .permitted

-- Art. 8(2): the first export of the next calendar year needs a new notification.
def nextYear : ExportCase :=
  { atrazineExport with exportDate := ⟨2027, 1, 20⟩, notifiedOn := none, priorExports := [⟨2026, 3, 10⟩, ⟨2026, 6, 1⟩] }
#guard exportDecision nextYear == .blocked [.notification]

-- Art. 8(4): a revision is needed even after an earlier export in the same year.
#guard notificationRequired { secondExport with revision := true }

-- Art. 8(5): emergency exemption: no notification, but a special reference number.
def emergency : ExportCase := { lateNotice with emergencyExemption := true }
#guard exportDecision emergency == .permitted
#guard requiredRin emergency == some .special

-- Art. 14(6): no consent at all.
#guard exportDecision { atrazineExport with consent := .absent } == .blocked [.consent]
-- Both defects at once.
#guard exportDecision { lateNotice with consent := .absent } == .blocked [.notification, .consent]

-- Art. 14(8)(a): consent of 1 June 2025 valid to 31 December 2028; pending a new request,
-- exports may continue until 31 December 2029.
#guard consentEnd ⟨2025, 6, 1⟩ == ⟨2028, 12, 31⟩
#guard explicitValid ⟨2025, 6, 1⟩ none false ⟨2028, 12, 31⟩
#guard !explicitValid ⟨2025, 6, 1⟩ none false ⟨2029, 1, 1⟩
#guard explicitValid ⟨2025, 6, 1⟩ none true ⟨2029, 12, 31⟩
#guard !explicitValid ⟨2025, 6, 1⟩ none true ⟨2030, 1, 1⟩
#guard !explicitValid ⟨2025, 6, 1⟩ none false ⟨2025, 5, 31⟩
-- Terms of the consent setting a shorter validity.
#guard !explicitValid ⟨2025, 6, 1⟩ (some ⟨2026, 5, 31⟩) false ⟨2026, 6, 1⟩

-- Art. 14(6), second subparagraph: OECD waiver for a Part 2 chemical.
def oecdExport : ExportCase :=
  { atrazineExport with importerOecd := true, consent := .oecd true true }
#guard exportDecision oecdExport == .permitted
#guard exportDecision { oecdExport with importerOecd := false } == .blocked [.consent]

-- Art. 14(7): paraquat (Parts 1 and 2), request of 5 January 2026, no response.
def paraquat : Listing := { part1 := true, part2 := true }
def paraquatWaiver : WaiverFacts := { requested := ⟨2026, 1, 5⟩, licensed := true }
-- The 60 days end on 6 March 2026: no decision on that day, possible on 7 March.
#guard !waiverEligible paraquat paraquatWaiver ⟨2026, 3, 6⟩
#guard waiverEligible paraquat paraquatWaiver ⟨2026, 3, 7⟩
#guard !waiverEligible paraquat { paraquatWaiver with evidenceOfBan := true } ⟨2026, 3, 7⟩
#guard !waiverEligible paraquat { paraquatWaiver with responseReceived := true } ⟨2026, 3, 7⟩
-- Art. 14(8)(b): valid at most 12 months, until 7 March 2027.
#guard waiverValid ⟨2026, 3, 7⟩ ⟨2027, 3, 7⟩
#guard !waiverValid ⟨2026, 3, 7⟩ ⟨2027, 3, 8⟩
def paraquatExport : ExportCase :=
  { exportDate := ⟨2026, 4, 20⟩, listing := paraquat, notifiedOn := some ⟨2026, 1, 2⟩,
    consent := .noResponse paraquatWaiver ⟨2026, 3, 7⟩ true false }
#guard exportDecision paraquatExport == .permitted
-- A response received in the meantime ends the waiver.
#guard exportDecision { paraquatExport with consent := .noResponse paraquatWaiver ⟨2026, 3, 7⟩ true true } == .blocked [.consent]

-- Art. 14(7), second subparagraph: a CMR 1B chemical relying on point (b).
def cmrViaB : WaiverFacts :=
  { requested := ⟨2026, 1, 5⟩, useOutsideListedCategory := true, usedInLastFiveYears := true,
    hazards := { carcinogenic := some .cat1B } }
-- Part 3: excluded; Part 2: the restriction does not apply (counterexample).
#guard !waiverEligible { part3 := true } cmrViaB ⟨2026, 3, 7⟩
#guard waiverEligible { part1 := true, part2 := true } cmrViaB ⟨2026, 3, 7⟩
-- Part 3 with point (a) evidence: allowed.
#guard waiverEligible { part3 := true } { cmrViaB with licensed := true } ⟨2026, 3, 7⟩
-- A category 2 carcinogen is not caught.
#guard waiverEligible { part3 := true } { cmrViaB with hazards := { carcinogenic := some .cat2 } } ⟨2026, 3, 7⟩

-- Art. 14(6)(b): Part 3 chemical with a circular showing consent.
def part3Export : ExportCase :=
  { exportDate := ⟨2026, 9, 1⟩, listing := { part3 := true }, consent := .circular true }
#guard !notificationRequired part3Export
#guard exportDecision part3Export == .permitted
#guard exportDecision { part3Export with consent := .circular false } == .blocked [.consent]
-- The OECD waiver is for Part 2 only.
#guard exportDecision { part3Export with importerOecd := true, consent := .oecd true true } == .blocked [.consent]

-- Art. 8(6): cessation for a Part 1 and 3 chemical once the Party responded.
def respondedParty : CessationFacts :=
  { importerIsParty := true, importResponseGiven := true, responseForwarded := true }
#guard ceased { part1 := true, part3 := true } respondedParty
#guard !ceased { part1 := true, part3 := true } { respondedParty with continuedNotificationRequired := true }
#guard !ceased { part1 := true, part2 := true } respondedParty
#guard ceased { part1 := true } { waiverByImporter := true, waiverForwarded := true }
-- Ceased: no notification, special reference number (Art. 19(2)).
def ceasedExport : ExportCase :=
  { part3Export with listing := { part1 := true, part3 := true }, cessation := respondedParty }
#guard exportDecision ceasedExport == .permitted
#guard requiredRin ceasedExport == some .special

-- Art. 15(2): DDT (Annex I, Part 3, and Annex V, Part 1) is banned, even with consent.
#guard inAnnexV "DDT"
#guard !inAnnexV "Atrazine"
def ddtExport : ExportCase :=
  { exportDate := ⟨2026, 9, 1⟩, listing := { part3 := true }, annexV := true,
    consent := .explicitConsent ⟨2026, 1, 15⟩ none false }
#guard exportDecision ddtExport == .banned
#guard exportDecision { ddtExport with consent := .circular true } == .banned

-- Art. 2(3): 5 kg of DDT for analysis are outside the Regulation, with a special number;
-- 12 kg are not.
def ddtResearch : ExportCase := { ddtExport with research := true, gramsThisYear := 5000 }
#guard exportDecision ddtResearch == .outOfScope
#guard requiredRin ddtResearch == some .special
#guard exportDecision { ddtResearch with gramsThisYear := 12000 } == .banned
#guard exportDecision { ddtResearch with gramsThisYear := 10000 } == .outOfScope
-- Articles never benefit from Art. 2(3).
#guard exportDecision { ddtResearch with form := .article true } == .banned

-- Art. 2(2)(c): wastes are excluded; Art. 31: exports before 1 March 2014 are outside.
#guard exportDecision { ddtExport with excluded := some .waste } == .outOfScope
#guard requiredRin { ddtExport with excluded := some .waste } == none
#guard exportDecision { atrazineExport with exportDate := ⟨2014, 2, 28⟩ } == .outOfScope

-- Art. 15(1): an article containing a Part 2 substance: notification, no consent.
def articleExport : ExportCase :=
  { exportDate := ⟨2026, 5, 4⟩, listing := atrazine, form := .article true }
#guard notificationRequired articleExport
#guard exportDecision articleExport == .blocked [.notification]
#guard exportDecision { articleExport with notifiedOn := some ⟨2026, 3, 30⟩ } == .permitted
-- An article without a listed substance in unreacted form is outside Art. 15(1).
#guard exportDecision { articleExport with form := .article false } == .permitted

-- Arts. 8(1) and 14(6): mixtures, with the CLP generic concentration limit (0,1 % for a
-- category 1B carcinogen, here in pcm).
#guard Form.mixtureOfGcl { conc := 2000, cls := .cmr .carc .c1B } == .mixture true
#guard Form.mixtureOfGcl { conc := 50, cls := .cmr .carc .c1B } == .mixture false
#guard exportDecision { atrazineExport with form := .mixture false, notifiedOn := none, consent := .absent } == .permitted

-- Art. 14(10): expiry date at least six months after the export.
#guard exportDecision { atrazineExport with expiry := some ⟨2026, 9, 10⟩ } == .permitted
#guard exportDecision { atrazineExport with expiry := some ⟨2026, 9, 9⟩ } == .blocked [.expiry]
#guard exportDecision { atrazineExport with expiry := some ⟨2026, 9, 9⟩, expiryImpracticable := true } == .permitted

-- Art. 14(4): import response communicated on 31 January 2026 binds from 31 July 2026.
#guard !importResponseBinding ⟨2026, 1, 31⟩ ⟨2026, 7, 30⟩
#guard importResponseBinding ⟨2026, 1, 31⟩ ⟨2026, 7, 31⟩

-- Art. 14(6), third subparagraph: reminder after 30 days without response.
#guard !reminderDue ⟨2026, 1, 5⟩ ⟨2026, 2, 4⟩ false
#guard reminderDue ⟨2026, 1, 5⟩ ⟨2026, 2, 5⟩ false
#guard !reminderDue ⟨2026, 1, 5⟩ ⟨2026, 2, 5⟩ true

-- Art. 8(3): first notification dispatched on 3 February 2026; the 30 days end on 5 March.
#guard !secondNotificationDue ⟨2026, 2, 3⟩ none ⟨2026, 3, 5⟩
#guard secondNotificationDue ⟨2026, 2, 3⟩ none ⟨2026, 3, 6⟩
#guard !secondNotificationDue ⟨2026, 2, 3⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 3, 6⟩
#guard secondNotificationDue ⟨2026, 2, 3⟩ (some ⟨2026, 3, 9⟩) ⟨2026, 3, 10⟩

-- Art. 8(5): consultation deemed after 10 days without dissent.
#guard !emergencyConsultationDeemed ⟨2026, 4, 1⟩ false ⟨2026, 4, 11⟩
#guard emergencyConsultationDeemed ⟨2026, 4, 1⟩ false ⟨2026, 4, 12⟩
#guard !emergencyConsultationDeemed ⟨2026, 4, 1⟩ true ⟨2026, 4, 12⟩

-- Arts. 9, 10, 11 and 13: other time limits.
#guard art9Deadlines ⟨2026, 1, 10⟩ == (⟨2026, 1, 25⟩, ⟨2026, 1, 20⟩)
#guard art10Window 2026 == (⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩)
#guard picNotificationDeadline ⟨2026, 1, 1⟩ == ⟨2026, 4, 1⟩
#guard amendedActionDeadline ⟨2026, 1, 1⟩ == ⟨2026, 3, 2⟩
#guard informationDeadline ⟨2026, 1, 1⟩ == ⟨2026, 3, 2⟩
#guard importDecisionDeadline ⟨2026, 2, 15⟩ == ⟨2026, 11, 15⟩

-- Art. 16(2) and (4): transit information.
#guard transitInfoTimely ⟨2026, 1, 1⟩ ⟨2026, 1, 31⟩ true
#guard !transitInfoTimely ⟨2026, 1, 2⟩ ⟨2026, 1, 31⟩ true
#guard transitInfoTimely ⟨2026, 1, 23⟩ ⟨2026, 1, 31⟩ false
#guard transitForwardTimely ⟨2026, 1, 16⟩ ⟨2026, 1, 31⟩

-- Art. 17: label conflicting with the importing country's requirements.
#guard accompanyingInfoOk false true true true
#guard !accompanyingInfoOk true false false true

end EuLaw.Chemicals.PIC.Tests
