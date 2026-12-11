import EuLawLean.Procurement.UtilitiesRemedies

/-!
# Tests: Directive 92/13/EEC (Utilities Remedies Directive)

Invented utilities awards (a water company, a rail operator, a port authority) in December 2026
and early 2027. Monday 7 December 2026; public holidays 25 and 26 December 2026 and 1 January
2027.
-/

namespace EuLaw.Procurement.UtilitiesRemedies.Tests

open EuLaw.Time EuLaw.Procurement EuLaw.Procurement.UtilitiesRemedies

/-- Holidays used in the tests (Art. 2 of Regulation 1182/71 makes them national). -/
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

/-- A Member State counting under Regulation 1182/71 with the 15-day rule (Art. 2a(2)). -/
def ms : Remedies.Transposition := { holidays := hol }

/-- The same with the 10-days-from-receipt rule (Art. 2a(2)). -/
def msReceipt : Remedies.Transposition := { holidays := hol, otherRule := .tenFromReceipt }

/-- The same with plain calendar counting. -/
def msCal : Remedies.Transposition := { holidays := hol, counting := .calendar }

/-- A Member State that did not adopt the Art. 2b(c) derogation. -/
def msNoDps : Remedies.Transposition := { holidays := hol, derogationCallOff := false }

/-- Award decision of Monday 7 December 2026 by e-mail (Art. 2a(2)). -/
def emailDec7 : Remedies.Communication :=
  { sent := ⟨2026, 12, 7⟩, received := ⟨2026, 12, 7⟩, means := .electronic }

/-- The same decision by registered post, received Monday 14 December (Art. 2a(2)). -/
def postDec7 : Remedies.Communication :=
  { sent := ⟨2026, 12, 7⟩, received := ⟨2026, 12, 14⟩, means := .other }

/-- A competitor still concerned (Art. 2a(2)). -/
def rival : Remedies.Tenderer := {}

/-- A water company's works contract after an open procedure, signed on 17 December. -/
def waterEarly : Award :=
  { decision := some emailDec7, concluded := ⟨2026, 12, 17⟩, otherTenderers := [rival],
    deprivedOfRemedies := true, substantiveInfringement := true, affectedChances := true }

/-- The same contract signed on 18 December. -/
def waterOnTime : Award := { waterEarly with concluded := ⟨2026, 12, 18⟩ }

/-- A rail operator's call-off under a framework agreement, signed the day after the decision. -/
def railCallOff : Award :=
  { decision := some emailDec7, concluded := ⟨2026, 12, 8⟩, otherTenderers := [rival],
    frameworkCallOff := true }

/-- A port authority's specific contract under a dynamic purchasing system, infringing
    Art. 52(6) of Directive 2014/25/EU, signed without waiting. -/
def portDps : Award :=
  { decision := some emailDec7, concluded := ⟨2026, 12, 8⟩, otherTenderers := [rival],
    dpsContract := true, dpsInfringement := true, entityConsidersLawful := true }

/-- The same, signed after the standstill (Art. 2d(5)). -/
def portDpsWaited : Award := { portDps with concluded := ⟨2026, 12, 18⟩ }

/-- A VEAT notice of 7 December 2026 (Art. 3a). -/
def veat7 : Remedies.VeatNotice := { published := ⟨2026, 12, 7⟩ }

/-- A direct award by a water company, saved by a VEAT notice (Art. 2d(4)). -/
def directVeat : Award :=
  { noticePublished := false, entityConsidersLawful := true, veat := some veat7,
    concluded := ⟨2026, 12, 18⟩ }

/-- The same, signed on 17 December, too early. -/
def directVeatEarly : Award := { directVeat with concluded := ⟨2026, 12, 17⟩ }

/-- An adequate award notice of Monday 4 January 2027 (Art. 2f(1)(a)). -/
def notice : Remedies.Trigger := { date := ⟨2027, 1, 4⟩, adequate := true }

/-- An award notice without the justification (Art. 2f(1)(a)). -/
def badNotice : Remedies.Trigger := { date := ⟨2027, 1, 4⟩, adequate := false }

/-! ## Scope (Art. 1) -/

-- Covered by Directive 2014/25/EU and not excluded.
#guard inScope .utilities true none
-- Excluded under Art. 18 of Directive 2014/25/EU (contracts for resale or lease).
#guard !inScope .utilities true (some "18")
-- An exclusion under an article not listed in Art. 1(1) does not take the contract out.
#guard inScope .utilities true (some "25")
-- Concessions: Art. 10 of Directive 2014/23/EU is listed, Art. 11 is not.
#guard !inScope .concession true (some "10")
#guard inScope .concession true (some "11")
#guard hasStanding true .risksHarm
#guard !hasStanding true .noHarm

/-! ## Standstill (Art. 2a(2)) -/

-- E-mail on 7 December: tenth day Thursday 17 December; signing allowed from 18 December.
#guard Date.ofDays (Remedies.standstillEnd ms emailDec7) == ⟨2026, 12, 17⟩
-- Post, 15 days from sending: Tuesday 22 December.
#guard Date.ofDays (Remedies.standstillEnd ms postDec7) == ⟨2026, 12, 22⟩
-- Post, 10 days from receipt on 14 December: Thursday 24 December.
#guard Date.ofDays (Remedies.standstillEnd msReceipt postDec7) == ⟨2026, 12, 24⟩
#guard standstillBreach ms waterEarly
#guard !standstillBreach ms waterOnTime
#guard groundB ms waterEarly
#guard outcome ms waterEarly == .ineffective
#guard outcome ms waterOnTime == .effective
-- Overriding non-economic reasons: alternative penalties instead (Art. 2d(3)).
#guard outcome ms { waterEarly with reason := .nonEconomic } == .alternativePenalties
-- Directly linked economic interests never count (Art. 2d(3) third subparagraph).
#guard outcome ms { waterEarly with reason := .economicDirect } == .ineffective
-- Breach without deprivation of remedies: Art. 2e(1).
#guard outcome ms { waterEarly with deprivedOfRemedies := false } == .ineffectiveOrPenalties

/-! ## Derogations (Art. 2b) -/

-- A framework call-off has no derogation under 92/13: signing the next day breaches.
#guard !derogation ms railCallOff
#guard standstillBreach ms railCallOff
-- A dynamic purchasing system contract does (Art. 2b(c)) ...
#guard derogation ms portDps
#guard !standstillBreach ms portDps
-- ... but infringing Art. 52(6) without waiting makes it ineffective (Art. 2d(1)(c)).
#guard groundC ms portDps
#guard outcome ms portDps == .ineffective
-- Waiting for the standstill saves it (Art. 2d(5)).
#guard !groundC ms portDpsWaited
-- Without the derogation, the early signing is a standstill breach instead.
#guard standstillBreach msNoDps portDps
-- Only tenderer concerned is the awardee (Art. 2b(b)).
#guard derogation ms { railCallOff with otherTenderers := [] }

/-! ## Review with the entity and first-instance review (Arts. 1(5), 2(3)) -/

#guard breach15 ms { waterOnTime with entityReply := some postDec7 }
#guard !breach15 ms { waterOnTime with entityReply := some emailDec7, concluded := ⟨2026, 12, 23⟩ }
#guard breach23 ms { waterOnTime with reviewDecision := some ⟨2026, 12, 21⟩ }
#guard !breach23 ms { waterOnTime with reviewDecision := some ⟨2026, 12, 15⟩ }
#guard automaticSuspension true false
#guard !automaticSuspension false false

/-! ## VEAT (Arts. 2d(4), 3a) -/

#guard veatSaves ms directVeat
#guard !groundA ms directVeat
#guard !veatSaves ms directVeatEarly
#guard outcome ms directVeatEarly == .ineffective
#guard !veatSaves ms { directVeat with veat := some { veat7 with justification := false } }

/-! ## Time limits (Arts. 2c, 2f) -/

#guard Date.ofDays (reviewLimitEnd ms emailDec7) == ⟨2026, 12, 17⟩
#guard Date.ofDays (publishedDecisionLimitEnd ms ⟨2026, 12, 7⟩) == ⟨2026, 12, 17⟩
-- 30 days from 4 January 2027: Wednesday 3 February 2027.
#guard Date.ofDays (ineffectivenessLimitEnd ms (some notice) ⟨2026, 12, 18⟩) == ⟨2027, 2, 3⟩
-- Without adequate notice: six months from 18 December 2026, Friday 18 June 2027.
#guard Date.ofDays (ineffectivenessLimitEnd ms (some badNotice) ⟨2026, 12, 18⟩) == ⟨2027, 6, 18⟩
#guard Date.ofDays (ineffectivenessLimitEnd ms none ⟨2026, 12, 18⟩) == ⟨2027, 6, 18⟩
#guard ineffectivenessInTime ms (some notice) ⟨2026, 12, 18⟩ ⟨2027, 2, 3⟩
#guard !ineffectivenessInTime ms (some notice) ⟨2026, 12, 18⟩ ⟨2027, 2, 4⟩
#guard ineffectivenessInTime ms none ⟨2026, 12, 18⟩ ⟨2027, 5, 31⟩

/-! ## Powers (Art. 2) -/

#guard requiredPowers .annulment == [.interimMeasures, .setAside, .damages]
#guard (requiredPowers .payment).contains .paymentOrder
#guard availablePowers .annulment true true == [.damages]
#guard availablePowers .annulment false true == requiredPowers .annulment
#guard sumDissuasive 500000 250000
#guard !sumPayable true false
#guard bidCostClaim true true true
#guard !bidCostClaim true true false
#guard !damagesAvailable true false
#guard mayRefuseInterim true 900 100
#guard !nonJudicialBodyCompliant false true false
#guard powersFor (fun k => if k == 0 then .annulment else .payment) 1 == requiredPowers .payment

/-! ## Corrective mechanism and final provisions (Arts. 8, 12a, 13) -/

#guard commissionMayInvoke false true false true
#guard !commissionMayInvoke true true true false
-- Notification received Monday 7 December 2026: reply by Monday 28 December.
#guard Date.ofDays (replyDeadline ms ⟨2026, 12, 7⟩) == ⟨2026, 12, 28⟩
#guard followUpDue .suspended false
#guard !followUpDue .corrected true
#guard transpositionDeadline .spain == ⟨1995, 6, 30⟩
#guard transpositionDeadline .portugal == ⟨1997, 6, 30⟩
#guard reviewReportDue == ⟨2012, 12, 20⟩

end EuLaw.Procurement.UtilitiesRemedies.Tests
