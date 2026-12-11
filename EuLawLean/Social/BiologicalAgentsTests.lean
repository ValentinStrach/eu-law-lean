import EuLawLean.Social.BiologicalAgents

/-!
# Tests: Directive 2000/54/EC, biological agents at work

Concrete cases checked at build time. The laboratories, employers, dates and national choices
are invented illustrations, not the law of any Member State.
-/

namespace EuLaw.Social.BiologicalAgentsTests

open EuLaw.Time
open EuLaw.Social.BiologicalAgents

/-! ## Art. 2 and Art. 18(3): classification -/

-- A mild pathogen with treatment and little spread: group 2.
#guard classify ⟨.possible, .unlikely, true⟩ == .g2
-- A severe pathogen that may spread but is treatable: group 3.
#guard classify ⟨.severe, .possible, true⟩ == .g3
-- A severe, highly transmissible pathogen without treatment: group 4.
#guard classify ⟨.severe, .high, false⟩ == .g4
-- A non-pathogenic production strain: group 1.
#guard classify ⟨.unlikely, .unlikely, true⟩ == .g1
-- Mixed criteria (mild disease but no treatment): the highest alternative, group 4.
#guard classify ⟨.possible, .unlikely, false⟩ == .g4
-- Art. 18(3): unclear between group 2 and group 3, classified in group 3.
#guard highestAmong .g2 [.g3] == .g3
#guard highestAmong .g3 [.g2, .g2] == .g3
#guard decide (RiskGroup.g3 ≤ .g4)
#guard !decide (RiskGroup.g4 ≤ .g3)

/-! ## Annex III -/

#guard lookup "Severe acute respiratory syndrome coronavirus 2 (SARS-CoV-2)" == some .g3
#guard lookup "Ebolavirus" == some .g4
#guard lookup "Variola (major and minor) virus" == some .g4
#guard lookup "Aspergillus fumigatus" == some .g2
-- Introductory note 3: an agent not in the list has no implicit group.
#guard lookup "Lactobacillus casei" == none
-- Flag D: list of exposed workers kept for more than 10 years.
#guard lookupLongRetention "Hepatitis B virus"
#guard lookupLongRetention "Agent of Creutzfeldt-Jakob disease"
#guard !lookupLongRetention "Mycobacterium tuberculosis"
-- Introductory note 7: an unassessed virus isolated in humans is group 2 at least.
#guard unlistedVirusFloor true false == some .g2
#guard unlistedVirusFloor true true == none

/-! ## Art. 4 -/

-- A brewery using only a group 1 yeast with no identifiable risk.
def brewery : Assessment := ⟨true, true, []⟩
#guard !applies brewery 13
#guard !applies brewery 11
#guard applies brewery 3
-- A sewage plant (Annex I, point 7): no deliberate use; list and notification shown unnecessary.
def sewagePlant : Assessment := ⟨false, false, [11, 13]⟩
#guard !applies sewagePlant 11
#guard !applies sewagePlant 13
#guard applies sewagePlant 8
#guard applies sewagePlant 6
-- A research laboratory working deliberately with agents.
def researchLab : Assessment := ⟨false, true, [11]⟩
#guard applies researchLab 11

/-! ## Arts. 7, 8, 10 and 11 -/

#guard emergencyPlanRequired .g3
#guard !emergencyPlanRequired .g2
#guard group4InstructionsRequired .g4
#guard !group4InstructionsRequired .g3
#guard listRequired .g3 && listRequired .g4
#guard art8CostCompliant 0
#guard !art8CostCompliant 1500

/-! ## Art. 11(2) and 14(4): retention -/

-- Exposure to a group 3 agent ended on 31 March 2026.
def exposureEnd : Date := ⟨2026, 3, 31⟩
#guard retentionEnd exposureEnd 10 == ⟨2036, 3, 31⟩
#guard retentionEnd exposureEnd 40 == ⟨2066, 3, 31⟩
#guard mayDestroy false 10 exposureEnd ⟨2036, 3, 31⟩
#guard !mayDestroy false 10 exposureEnd ⟨2036, 3, 30⟩
-- Five years is never enough.
#guard !mayDestroy false 5 exposureEnd ⟨2031, 4, 1⟩
-- A latent infection (Art. 11(2)(a)) under a national 30-year rule.
#guard special [.persistentOrLatent]
#guard !special []
#guard retentionYearsValid (special [.persistentOrLatent]) 30
#guard !retentionYearsValid (special [.persistentOrLatent]) 10
#guard !mayDestroy true 30 exposureEnd ⟨2046, 3, 31⟩
#guard mayDestroy true 30 exposureEnd ⟨2056, 3, 31⟩
#guard medicalRecordYearsValid true 40
-- Leap day: ten years after 29 February 2028 falls on 28 February 2038.
#guard retentionEnd ⟨2028, 2, 29⟩ 10 == ⟨2038, 2, 28⟩

/-! ## Art. 13: notification -/

-- First use of a group 2 agent: notified.
#guard notificationRequired ⟨.g2, true, false, false⟩
-- A second group 2 agent: not notified.
#guard !notificationRequired ⟨.g2, false, false, false⟩
-- A new group 3 agent provisionally classified by the employer: notified.
#guard notificationRequired ⟨.g3, false, true, false⟩
-- A new group 3 agent already in Annex III: not notified.
#guard !notificationRequired ⟨.g3, false, false, false⟩
-- Each new group 4 agent of a research laboratory: notified.
#guard notificationRequired ⟨.g4, false, false, false⟩
-- A diagnostic laboratory handling a further group 4 agent: no new notification.
#guard !notificationRequired ⟨.g4, false, false, true⟩
#guard renotificationRequired true true
#guard !renotificationRequired false true
-- Work starts on 1 March 2027: notification on 30 January 2027 is in time (30 days);
-- 31 January is late.
def start : Date := ⟨2027, 3, 1⟩
#guard notifiedInTime ⟨2027, 1, 30⟩ start
#guard !notifiedInTime ⟨2027, 1, 31⟩ start
#guard latestNotificationDate start == ⟨2027, 1, 30⟩
-- In a leap year, 30 days before 1 March 2028 is 31 January 2028.
#guard latestNotificationDate ⟨2028, 3, 1⟩ == ⟨2028, 1, 31⟩
#guard NotificationContent.complete ⟨true, true, true, true, true⟩
#guard !NotificationContent.complete ⟨true, true, true, false, true⟩

/-! ## Art. 14(3) and Annex VII: vaccination -/

-- A nurse exposed to hepatitis B (flag V), not immune: vaccination is offered.
#guard vaccinationToOffer true true false
#guard !vaccinationToOffer true true true
#guard vaccinationCompliant true true true 0 false
#guard vaccinationCompliant true true true 0 true
#guard !vaccinationCompliant true true true 2500 false
#guard !vaccinationCompliant true false true 0 false

/-! ## Art. 16: containment -/

#guard areaCompliant .g3 3
#guard !areaCompliant .g3 2
#guard areaCompliant .g2 3
#guard !areaCompliant .g4 3
-- A diagnostic laboratory handling samples of uncertain content.
def diagnosticWork : LabWork := ⟨none, false, true⟩
#guard diagnosticWork.minimum == 2
-- A new isolate with no conclusive assessment but a possible serious risk.
def newIsolate : LabWork := ⟨none, true, false⟩
#guard newIsolate.minimum == 3
-- Work with a classified group 4 agent.
def ebolaWork : LabWork := ⟨some .g4, false, true⟩
#guard ebolaWork.minimum == 4
-- SARS-CoV-2: PCR diagnostics at level 2; virus culture at level 3 with negative pressure.
#guard sarsCoV2Compliant false 2 false
#guard sarsCoV2Compliant true 3 true
#guard !sarsCoV2Compliant true 3 false
#guard !sarsCoV2Compliant true 2 true
#guard isolationAnnexVRequired .g3

/-! ## Annexes V and VI -/

#guard annexV .hepa .l3 == .yesQualified
#guard annexV .negativePressure .l3 == .recommended
#guard (annexV .negativePressure .l4).mandatory
#guard !(annexV .safetyCabinet .l2).mandatory
#guard (annexV .safetyCabinet .l3).mandatory
#guard annexVI .exhaustGases .l2 == .yesQualified
#guard annexVI .exhaustGases .l3 == .yes
#guard (annexVI .protectiveClothing .l2).mandatory
#guard !(annexVI .hepa .l3).mandatory

/-! ## Art. 22 -/

#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == ⟨2000, 11, 6⟩

end EuLaw.Social.BiologicalAgentsTests
