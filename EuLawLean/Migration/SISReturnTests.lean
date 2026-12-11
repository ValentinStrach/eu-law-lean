import EuLawLean.Migration.SISReturn

/-!
# Regulation (EU) 2018/1860 (SIS for return): tests

Invented but realistic return cases handled in December 2026, checked with `#guard`: entry of
alerts, data categories, hits, deletion, consultations and their deadlines, transfers, access,
and the review period applied through Art. 19.
-/

namespace EuLaw.Migration.SISReturn.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Migration.SISReturn

/-! ## Arts. 18 and 20 -/

#guard entryIntoForce == ⟨2018, 12, 27⟩
#guard !applies ⟨2023, 3, 6⟩ && applies ⟨2023, 3, 7⟩ && applies ⟨2026, 12, 11⟩
#guard evaluationDue == ⟨2025, 3, 7⟩

/-! ## Art. 3 -/

-- An overstayer given a return decision in Lyon: the alert must be entered without delay.
#guard entryDuty {} == .mustEnter
-- Detained pending removal: the Member State may refrain; released unremoved: must enter.
#guard entryDuty { detainedPendingRemoval := true } == .mayRefrain
#guard entryDuty { detainedPendingRemoval := true, releasedWithoutRemoval := true } == .mustEnter
-- Refused and returned at once at the Frankfurt airport border.
#guard entryDuty { borderImmediate := true } == .mayRefrain
#guard Recording.urgency .departurePeriod == .immediately
#guard Recording.urgency .periodExtension == .withoutDelay

/-! ## Art. 4 -/

def fullAlert : Alert :=
  { items := [.surnames, .forenames, .dateOfBirth, .reason, .decisionReference, .actionOnHit,
      .departureEnd, .entryBan, .facialImages], markers := [.absconded], periodGranted := true }

def noDepartureDate : Alert := { fullAlert with items := fullAlert.items.erase .departureEnd }

def noPeriod : Alert := { noDepartureDate with periodGranted := false }

#guard allItems.length == 26
#guard fullAlert.enterable
-- Point (x) is missing although a period was granted: cannot be entered.
#guard !noDepartureDate.enterable
-- No period granted: point (x) is not needed.
#guard noPeriod.enterable
#guard (minimumSet true).length == 7

-- Art. 4(3): ten flat and ten rolled prints; palm prints only on a ground.
def ctxPlain : DactyContext := ⟨false, false⟩
def ctxBurnt : DactyContext := ⟨true, false⟩
#guard Dactyloscopic.allowed ctxPlain ⟨10, 10, 0⟩
#guard !Dactyloscopic.allowed ctxPlain ⟨11, 10, 0⟩
#guard !Dactyloscopic.allowed ctxPlain ⟨4, 0, 0⟩
#guard !Dactyloscopic.allowed ctxPlain ⟨0, 0, 1⟩
#guard Dactyloscopic.allowed ctxBurnt ⟨0, 0, 2⟩
#guard !Dactyloscopic.allowed ctxBurnt ⟨0, 0, 3⟩

/-! ## Arts. 6 to 8: hits -/

#guard confirmationItems false == [.identified, .locationAndTime, .leftTerritory]
#guard (confirmationItems true).length == 4
#guard confirmationChannel true == .nationalProcedure && confirmationChannel false == .sirene

-- Return decision notified on 2 November 2026 with 30 days, extended by 15 days.
def grant : Return.DepartureGrant := ⟨some 30, 15⟩
#guard expiryNotificationDay ⟨2026, 11, 2⟩ grant == some ((⟨2026, 12, 18⟩ : Date).toDays)
#guard expiryNotificationDay ⟨2026, 11, 2⟩ ⟨none, 0⟩ == none

def exitHit : Hit := ⟨.exitBorder, false, false⟩
def entryBanHit : Hit := ⟨.entryBorder, true, false⟩
def entryPlainHit : Hit := ⟨.entryBorder, false, false⟩
def holderHit : Hit := ⟨.inland, false, true⟩
#guard hitSteps exitHit == [.contactIssuing, .confirmReturn]
#guard hitSteps entryBanHit == [.contactIssuing, .deleteAndRefuse, .entryDecision]
#guard hitSteps entryPlainHit == [.contactIssuing, .delete, .entryDecision]
#guard hitSteps holderHit == [.contactIssuing, .consultArt12]

/-! ## Deletion -/

-- Confirmed return of a person with an entry ban: delete and enter a refusal alert.
def returned : DeletionFacts := { confirmationReceived := true, entryBan := true }
#guard mustDelete returned && refusalAlertFollows returned
#guard deletionGrounds returned == [.returnConfirmed]
-- Naturalised in Spain: delete as soon as the issuing Member State is aware.
#guard deletionGrounds { citizenship := true } == [.citizenship]
#guard DeletionGround.urgency .citizenship == .asSoonAsAware
-- Permit intended by Italy, alert with entry ban (Art. 9(1)(f)): no adverb in the text.
#guard deletionGrounds { permitNotified := true, entryBan := true } == [.permitWithBan]
#guard DeletionGround.urgency .permitWithBan == .unqualified
#guard !mustDelete { entryBan := true }

/-! ## Arts. 9 to 13: consultations -/

-- Request received on Friday 4 December 2026: ten calendar days end on Monday 14 December.
def received : Date := ⟨2026, 12, 4⟩
#guard Date.ofDays (nominalEnd received art9ReplyDays) == ⟨2026, 12, 14⟩
#guard consultationEnd [] received art9ReplyDays == nominalEnd received art9ReplyDays
-- Request received on 11 December 2026: 14 days end on Christmas Day, a holiday here.
def xmas : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]
#guard Date.ofDays (nominalEnd ⟨2026, 12, 11⟩ responseDays) == ⟨2026, 12, 25⟩
#guard Date.ofDays (consultationEnd xmas ⟨2026, 12, 11⟩ responseDays) == ⟨2026, 12, 28⟩

-- Art. 9(1): objection on day 9, late objection, silence.
def last9 : Nat := nominalEnd received art9ReplyDays
#guard art9Position last9 (some (received.toDays + 9, true)) == .objects
#guard art9Position last9 (some (received.toDays + 11, true)) == .noObjection
#guard art9Position last9 none == .noObjection

-- Arts. 10(e) and 11(e): 14 days, plus at most 12 on a reasoned request.
#guard totalResponseDays none == 14
#guard totalResponseDays (some ⟨true, 12⟩) == 26
#guard totalResponseDays (some ⟨true, 13⟩) == 14
#guard art10Outcome (some .maintains) == .alertBarred
#guard art11Deletion .withdraw none == some .immediately
#guard art11Deletion .maintain none == none
#guard procedure (.permitConsidered true) == .art9Consult
#guard procedure .hitOnHolder == .art12 && art12Steps.length == 3

-- Art. 13: two of three consultations answered late or not at all.
#guard missedCount [(10, some 9), (10, some 12), (10, none)] == 2

/-! ## Art. 15 -/

def transfer : Transfer :=
  { items := [.surnames, .dateOfBirth, .facialImages, .documentCopy], issuingAgrees := true,
    lawful := true, identificationPurpose := true, informed := true,
    nonRefoulementSuspension := false }
#guard transfer.allowed
#guard !({ transfer with items := [.surnames, .reason] } : Transfer).allowed
#guard !({ transfer with nonRefoulementSuspension := true } : Transfer).allowed
#guard !({ transfer with informed := false } : Transfer).allowed
#guard !transferable.contains .warnings && !transferable.contains .departureEnd

/-! ## Art. 17 -/

#guard mayAccess .identificationAuthority .entryStayReturn
#guard mayAccess .europol .migrantSmuggling && !mayAccess .europol .seriousCrime
#guard mayAccess (.ebcgTeam true) .borderAndReturnOperations
#guard !mayAccess .naturalisationAuthority .visas

/-! ## Art. 19 and Art. 39 of Regulation 2018/1861 -/

-- Alert entered on 11 December 2026: review within three years, five if longer validity.
#guard reviewDue ⟨2026, 12, 11⟩ false none == ⟨2029, 12, 11⟩
#guard reviewDue ⟨2026, 12, 11⟩ true none == ⟨2031, 12, 11⟩
#guard reviewDue ⟨2026, 12, 11⟩ false (some 24) == ⟨2028, 12, 11⟩
#guard deletedAutomatically ⟨2029, 12, 11⟩ ⟨2029, 12, 12⟩ false
#guard !deletedAutomatically ⟨2029, 12, 11⟩ ⟨2029, 12, 12⟩ true
#guard noticeTimely ⟨2029, 8, 11⟩ ⟨2029, 12, 11⟩ && !noticeTimely ⟨2029, 9, 1⟩ ⟨2029, 12, 11⟩
#guard sireneDeletion 15 none && !sireneDeletion 15 (some (10, true))

end EuLaw.Migration.SISReturn.Tests
