import EuLawLean.Aviation.AirSafetyList

/-!
# Regulation (EC) No 2111/2005: concrete cases

Carriers, States, aircraft and times are hypothetical but realistic.
-/

namespace EuLaw.Aviation.AirSafetyList.Tests

open EuLaw.Time
open EuLaw.AirPassenger EuLaw.AirPassenger.Reg261
open EuLaw.Aviation.AirSafetyList

-- Art. 17: entry into force and application dates.
#guard inForce == ⟨2006, 1, 16⟩
#guard decide (inForce < informationApplies)
#guard penaltiesApplicable ⟨2007, 1, 16⟩
#guard !penaltiesApplicable ⟨2007, 1, 15⟩

-- Art. 3(3) and (4): national bans by 16 February 2006, first list within one month.
#guard firstListDeadline nationalBansDeadline == ⟨2006, 3, 16⟩

-- Art. 2(i): no reservation without a ticket or other proof.
#guard hasReservation true true
#guard !hasReservation false true

-- Arts. 3 and 4: a list with a State-wide total ban and a carrier with conditions.
def skyX : Carrier := ⟨"Sky X", "Xland"⟩
def blueY : Carrier := ⟨"Blue Y", "Yland"⟩
def redY : Carrier := ⟨"Red Y", "Yland"⟩
def stateBan : Entry := ⟨.stateOfCertification "Xland", .total⟩
def partialBan : Entry := ⟨.carrier "Blue Y", .restricted ["A330 YL-ABC", "A330 YL-ABD"]⟩
def list0 : CommunityList := [stateBan, partialBan]

#guard listed list0 skyX
#guard !mayOperate list0 skyX "B737 XL-001"
#guard mayOperate list0 blueY "A330 YL-ABC"
#guard !mayOperate list0 blueY "B777 YL-XYZ"
#guard !listed list0 redY
#guard mayOperate list0 redY "B777 YL-XYZ"

-- Art. 4(1)(c): modifying Blue Y's conditions to a total ban.
def list1 : CommunityList := (Update.modify (.carrier "Blue Y") .total).apply list0
#guard !mayOperate list1 blueY "A330 YL-ABC"

-- Art. 4(1)(b): removing the State-wide entry frees Sky X.
def list2 : CommunityList := (Update.remove (.stateOfCertification "Xland")).apply list0
#guard mayOperate list2 skyX "B737 XL-001"

-- Art. 4(1) and Annex: a third-country ban plus a weak corrective action plan justify imposing.
def findings : Assessment :=
  { current := { thirdCountryBan := true, insufficientCorrectiveAction := true }, remedied := false }
#guard (Update.impose ⟨.carrier "Red Y", .total⟩).lawful findings list0
#guard !(Update.remove (.carrier "Blue Y")).lawful findings list0

-- Art. 4(1)(b) and Annex B: deficiencies remedied, recertification and ramp results, no ground.
def cleared : Assessment :=
  { current := {}, remedied := true,
    removalEvidence := { recertification := true, rampInformation := true } }
#guard (Update.remove (.carrier "Blue Y")).lawful cleared list0
#guard cleared.removalEvidence.count == 2
-- Art. 4(1)(b): a carrier not on the list cannot be removed.
#guard !(Update.remove (.carrier "Red Y")).lawful cleared list0
-- Art. 4(1)(a): no Annex A ground, no ban.
#guard !(Update.impose ⟨.carrier "Red Y", .total⟩).lawful cleared list0

-- Art. 4(2): last verification on 30 November 2026, next by 28 February 2027.
#guard nextVerificationBy ⟨2026, 11, 30⟩ == ⟨2027, 2, 28⟩
#guard verificationOnTime ⟨2026, 11, 30⟩ ⟨2027, 2, 26⟩
#guard !verificationOnTime ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩

-- Art. 5: provisional ban on Thursday 3 December 2026; 10 working days, Christmas holidays.
def hols : List Date := [⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]
#guard provisionalAllowed true true (.impose ⟨.carrier "Red Y", .total⟩)
#guard !provisionalAllowed true false (.impose ⟨.carrier "Red Y", .total⟩)
#guard Date.ofDays (referralDeadline hols ⟨2026, 12, 3⟩) == ⟨2026, 12, 17⟩
#guard referralOnTime hols ⟨2026, 12, 3⟩ ⟨2026, 12, 17⟩
#guard !referralOnTime hols ⟨2026, 12, 3⟩ ⟨2026, 12, 18⟩
-- Art. 5(2): over Christmas, the three holidays push the deadline.
#guard Date.ofDays (referralDeadline hols ⟨2026, 12, 17⟩) == ⟨2027, 1, 5⟩

-- Art. 6: national bans and duties.
#guard nationalBanAllowed (.urgency true)
#guard !nationalBanAllowed (.afterRefusal false)
#guard mustRequestUpdate (.urgency true)
#guard !mustRequestUpdate (.afterRefusal true)

-- Art. 7: in urgency, a hearing after the decision is enough; otherwise not.
#guard hearingRespected true false true
#guard !hearingRespected false false true

-- Art. 15: provisional measures by advisory procedure, updates by examination.
#guard Decision.provisional.procedure == .advisory
#guard Decision.update.procedure == .examination

-- Arts. 8 and 14b: urgency only for detailed rules.
#guard urgencyAvailable .detailedRules
#guard !urgencyAvailable .annexCriteria

-- Art. 14a(2): first period to 26 July 2024, report by 26 October 2023, opposition by
-- 26 April 2024; second period to 26 July 2029.
#guard delegationPeriodEnd 0 == ⟨2024, 7, 26⟩
#guard delegationReportBy 0 == ⟨2023, 10, 26⟩
#guard delegationOppositionBy 0 == ⟨2024, 4, 26⟩
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩
#guard delegationInForce none ⟨2026, 12, 11⟩
#guard !delegationInForce (some 0) ⟨2026, 12, 11⟩

-- Art. 14a(6): notified 15 January 2027; objection until 15 February, or 15 March if extended.
#guard objectionPeriodEnd ⟨2027, 1, 15⟩ false == ⟨2027, 2, 15⟩
#guard objectionPeriodEnd ⟨2027, 1, 15⟩ true == ⟨2027, 3, 15⟩
#guard delegatedActEntry ⟨2027, 1, 15⟩ false false none == some ⟨2027, 2, 16⟩
#guard delegatedActEntry ⟨2027, 1, 15⟩ false false (some ⟨2027, 1, 29⟩) == some ⟨2027, 1, 29⟩
#guard delegatedActEntry ⟨2027, 1, 15⟩ true true none == none

-- Art. 9: publication and display.
#guard publishedImmediately ⟨2026, 12, 3⟩ ⟨2026, 12, 4⟩
#guard art9Compliant .airport true true true
#guard !art9Compliant .airport true true false

-- Art. 10: carriage started in Paris, leg Dubai to Bangkok (point (c)).
def dxbBkk : Carriage :=
  { partOfContract := true, startedInCommunity := true,
    departure := .thirdCountry, arrival := .thirdCountry }
#guard chapterIIIApplies dxbBkk
-- Art. 10(1): the same leg on a ticket started in Dubai is outside.
#guard !chapterIIIApplies { dxbBkk with startedInCommunity := false }
-- Art. 1(3): Gibraltar airport.
#guard !chapterIIIApplies { dxbBkk with departure := .memberState, gibraltar := true }

-- Art. 11: booking on 1 March 2027 at 10:00, flight on 20 April 2027, check-in desk closes at
-- 07:20, boarding at 07:40.
def day : Date := ⟨2027, 4, 20⟩
def trip : Journey :=
  { reservedAt := Instant.ofDate ⟨2027, 3, 1⟩ 10 0,
    identityKnownAt := Instant.ofDate ⟨2027, 3, 1⟩ 10 0,
    checkIn := some (Instant.ofDate day 7 20), boarding := Instant.ofDate day 7 40 }
#guard initialCompliant trip { identityInformedAt := some trip.reservedAt }
#guard !initialCompliant trip { identityInformedAt := some (trip.reservedAt + 60) }

-- Art. 11(3): wet lease decided on 18 April 2027; informed at the desk: in time.
def wetLease : Change :=
  { changedAt := Instant.ofDate ⟨2027, 4, 18⟩ 15 0,
    informedAt := some (Instant.ofDate day 7 15) }
#guard changeCompliant trip wetLease
-- Art. 11(3): told only at the gate, after check-in: too late.
#guard !changeCompliant trip { wetLease with informedAt := some (Instant.ofDate day 7 40) }
-- Art. 11(3): a connecting flight with no check-in: the gate is the deadline.
def connection : Journey := { trip with checkIn := none, connecting := true }
#guard changeCompliant connection { wetLease with informedAt := some (Instant.ofDate day 7 40) }
#guard !changeCompliant connection { wetLease with informedAt := some (Instant.ofDate day 7 41) }
-- Art. 11(3), Assumption 4: change at 07:30, after check-in: boarding is the backstop.
#guard trip.changeDeadline (Instant.ofDate day 7 30) == Instant.ofDate day 7 40

-- Art. 11(2): carrier unknown at booking (charter), likely carriers named, identity given
-- on 2 April 2027 when established.
def charter : Journey := { trip with identityKnownAt := Instant.ofDate ⟨2027, 4, 2⟩ 9 0 }
#guard initialCompliant charter
  { identityInformedAt := some (Instant.ofDate ⟨2027, 4, 2⟩ 11 0),
    likelyInformedAt := some charter.reservedAt }
#guard !initialCompliant charter { identityInformedAt := some (Instant.ofDate ⟨2027, 4, 2⟩ 11 0) }
#guard art11Compliant trip { identityInformedAt := some trip.reservedAt } [wetLease] true
#guard !art11Compliant trip { identityInformedAt := some trip.reservedAt } [wetLease] false

-- Art. 11(4) and (5): uninformed online agency not responsible; informed agency is.
#guard !contractorResponsible .ticketSeller false true
#guard contractorResponsible .ticketSeller true true
#guard upstreamCompliant charter (some (Instant.ofDate ⟨2027, 4, 2⟩ 9 30)) true

-- Art. 12(1): Paris to Bangkok is in 261/2004; its own Art. 8 options apply.
def parisBkk : ListedCase :=
  { flight := ⟨.memberState, .thirdCountry, false, 9450⟩, notifiedListed := true,
    replacementListed := false, banCausesCancellation := true, cancelled := true,
    passengerDeclined := false }
#guard art12Options parisBkk (.cancellation 2 none true) ==
  article8Options parisBkk.flight (.cancellation 2 none true)
-- Art. 12(2): Bangkok to Paris on a non-Union carrier replaced by a listed one; not cancelled
-- (operated outside the Union) but the passenger declined.
def bkkParis : ListedCase :=
  { flight := ⟨.thirdCountry, .memberState, false, 9450⟩, notifiedListed := false,
    replacementListed := true, banCausesCancellation := true, cancelled := false,
    passengerDeclined := true }
#guard art12Options bkkParis (.cancellation 0 none false) ==
  [.reimbursement, .reroutingEarliest, .reroutingLater]
-- Art. 12(2), proviso: had the passenger flown, no right.
#guard art12Options { bkkParis with passengerDeclined := false } (.cancellation 0 none false) == []

-- Art. 13: penalties.
#guard penaltiesAdequate true true true
#guard !penaltiesAdequate true false true

end EuLaw.Aviation.AirSafetyList.Tests
