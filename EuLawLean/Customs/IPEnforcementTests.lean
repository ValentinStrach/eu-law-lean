import EuLawLean.Customs.IPEnforcement

/-!
# Tests for Regulation (EU) No 608/2013 (customs enforcement of IP rights)

Dates in March and April 2026; holidays are Good Friday (3 April 2026) and Easter Monday
(6 April 2026), as in many Member States. Day numbers are `Date.toDays`.
-/

namespace EuLaw.Customs.IPEnforcement.Tests

open EuLaw.Time EuLaw.Customs.IPEnforcement
open EuLaw.Institutions.AccessToDocuments (addWorkingDays)

/-- Easter holidays 2026 of the Member State in the examples. -/
def easter : List Date := [⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩]

/-- Helper for the tests: the day number of a date. -/
def d (y m dd : Nat) : Nat := (Date.mk y m dd).toDays

-- Weekdays of the dates used
#guard (Date.mk 2026 3 2).weekday == .monday
#guard (Date.mk 2026 3 6).weekday == .friday
#guard (Date.mk 2026 3 27).weekday == .friday
#guard (Date.mk 2026 4 3).weekday == .friday
#guard (Date.mk 2026 4 6).weekday == .monday

-- Art. 40: entry into force 19 July 2013, application 1 January 2014
#guard entryIntoForce == ⟨2013, 7, 19⟩
#guard (entryIntoForce.toDays < applicationDate.toDays)

-- Art. 1: scope
def fakeWatches : Goods := { underCustomsSupervision := true, suspicion := ⟨true, true, false, false⟩ }
def touristBag : Goods := { fakeWatches with nonCommercialPersonalLuggage := true }
def greyImport : Goods := { fakeWatches with manufacturedWithConsent := true }
def decoder : Goods := { underCustomsSupervision := true, suspicion := ⟨true, false, true, false⟩ }
def noIndication : Goods := { underCustomsSupervision := true, suspicion := ⟨false, true, false, false⟩ }
#guard fakeWatches.inScope
#guard !touristBag.inScope
#guard !greyImport.inScope
#guard decoder.inScope
#guard !noIndication.inScope

-- Art. 2(5), (6): counterfeit and pirated goods
#guard classify .tradeMark true false == .counterfeit
#guard classify .design false true == .pirated
#guard classify .patent true true == .other
#guard classify .geographicalIndication true false == .counterfeit

-- Arts. 3, 4: applicants
def euTradeMark : IPRight := { kind := .tradeMark, unionWide := true }
def nationalPatent : IPRight := { kind := .patent, unionWide := false }
#guard mayApply .rightHolder .union euTradeMark true
#guard !mayApply .rightHolder .union nationalPatent true
#guard mayApply .rightHolder .national nationalPatent true
#guard !mayApply .rightHolder .national nationalPatent false
#guard mayApply (.exclusiveLicensee 3) .union euTradeMark true
#guard !mayApply (.exclusiveLicensee 3) .national euTradeMark true
#guard !mayApply .authorisedUser .union euTradeMark true
#guard mayApply .nationalGIGroup .national nationalPatent true

-- Art. 5(4): one application per type, except exclusive licensees for Union applications
#guard admissibleFurther 0 .national .rightHolder
#guard !admissibleFurther 1 .union .rightHolder
#guard admissibleFurther 1 .union (.exclusiveLicensee 2)

-- Art. 5(3): late application within four working days of the notification (Mon 2 March)
#guard lateApplicationAdmissible easter (d 2026 3 2) (d 2026 3 6) .national
#guard !lateApplicationAdmissible easter (d 2026 3 2) (d 2026 3 9) .national
#guard !lateApplicationAdmissible easter (d 2026 3 2) (d 2026 3 4) .union

-- Art. 9: 30 working days from Mon 2 March is Wed 15 April (Easter skipped); 2 working days
#guard decisionDeadline easter (d 2026 3 2) false == d 2026 4 15
#guard decisionDeadline [] (d 2026 3 2) false == d 2026 4 13
#guard decisionDeadline easter (d 2026 3 2) true == d 2026 3 4

-- Art. 7: missing information within 10 working days (Mon 16 March)
#guard missingInfoDeadline easter (d 2026 3 2) == d 2026 3 16
#guard !rejectedAsIncomplete easter (d 2026 3 2) (some (d 2026 3 16))
#guard rejectedAsIncomplete easter (d 2026 3 2) (some (d 2026 3 17))
#guard rejectedAsIncomplete easter (d 2026 3 2) none

-- Art. 7(1): request on day 5 of the period (5 working days run), information on Fri 27 March
#guard suspendedDecisionDeadline easter (d 2026 3 27) 5 == addWorkingDays easter (d 2026 3 27) 25
#guard decisionDeadline easter (d 2026 3 2) false ≤ suspendedDecisionDeadline easter (d 2026 3 27) 5

-- Arts. 10, 11: adopted Thu 15 January 2026, effect 16 January, period up to 15 January 2027
def adopted : Date := ⟨2026, 1, 15⟩
#guard takesEffect adopted == d 2026 1 16
#guard maxActionEnd adopted == d 2027 1 15
#guard validActionPeriod adopted (d 2026 1 16) (d 2027 1 15)
#guard !validActionPeriod adopted (d 2026 1 16) (d 2027 1 16)
#guard !validActionPeriod adopted (d 2026 1 15) (d 2026 12 31)
-- Art. 10(2)(b): a later start elsewhere does not move the cap
#guard takesEffectElsewhere ⟨2026, 1, 20⟩ true == some (d 2026 1 21)
#guard takesEffectElsewhere ⟨2026, 1, 20⟩ false == none
#guard validActionPeriod adopted (d 2026 1 21) (d 2027 1 15)

-- Art. 11(2): information of Art. 6(3)(g) to (i) within 10 working days
#guard !limitedToSuspendedGoods easter (d 2026 3 2) true (some (d 2026 3 16))
#guard limitedToSuspendedGoods easter (d 2026 3 2) true (some (d 2026 3 17))
#guard !limitedToSuspendedGoods easter (d 2026 3 2) false none

-- Art. 12: extension; period expiring Fri 15 January 2027
#guard extensionPossible true false
#guard !extensionPossible false false
#guard !extensionPossible true true
#guard !mayRefuseExtension [] (d 2026 11 30) (d 2027 1 15)
#guard mayRefuseExtension [] (d 2026 12 15) (d 2027 1 15)
#guard extensionStart ⟨2027, 1, 15⟩ == d 2027 1 16
#guard maxExtensionEnd ⟨2027, 1, 15⟩ == d 2028 1 15
#guard applicationFee == 0

-- Art. 17(3): suspension Fri 6 March, declarant notified Mon 9 March at the latest
#guard declarantNotificationDeadline easter (d 2026 3 6) == d 2026 3 9
#guard (Notifications.mk (d 2026 3 6) (d 2026 3 9) (d 2026 3 9)).compliant easter
#guard !(Notifications.mk (d 2026 3 6) (d 2026 3 10) (d 2026 3 10)).compliant easter
#guard !(Notifications.mk (d 2026 3 6) (d 2026 3 9) (d 2026 3 6)).compliant easter
-- Before Easter: suspension Thu 2 April, deadline Tue 7 April
#guard declarantNotificationDeadline easter (d 2026 4 2) == d 2026 4 7

-- Art. 18: ex officio
#guard !exOfficioPermitted true
def exOk : ExOfficio := ⟨d 2026 3 2, some (d 2026 3 3), d 2026 3 3, some (d 2026 3 9), false⟩
def exLate : ExOfficio := ⟨d 2026 3 2, some (d 2026 3 3), d 2026 3 3, some (d 2026 3 10), false⟩
def exNobody : ExOfficio := ⟨d 2026 3 2, none, d 2026 3 3, none, false⟩
#guard !exOk.mustRelease easter
#guard exLate.mustRelease easter
#guard exNobody.mustRelease easter
#guard (ExOfficio.mk (d 2026 3 2) (some (d 2026 3 3)) (d 2026 3 3) (some (d 2026 3 5)) true).mustRelease easter

-- Art. 23: both parties notified Mon 2 March, 10 working days to Mon 16 March
def base : DestructionCase :=
  { perishable := false, holderNotified := d 2026 3 2, declarantNotified := d 2026 3 2,
    confirmsInfringement := some (d 2026 3 12), agreesToDestruction := some (d 2026 3 12),
    declarant := .silent, customsDeem := true }
#guard holderDeadline easter base == d 2026 3 16
#guard holderConfirms easter base
-- Deemed consent
#guard outcome easter base == .destroy
-- Silence, but customs do not deem: release, or proceedings if notified in time
def noDeem : DestructionCase := { base with customsDeem := false }
#guard outcome easter noDeem == .release
def noDeemProc : DestructionCase := { base with customsDeem := false, proceedingsInformed := some (d 2026 3 16) }
#guard outcome easter noDeemProc == .proceedings
-- Opposition in time
def opposed : DestructionCase := { base with declarant := .opposes (d 2026 3 10) }
#guard outcome easter opposed == .release
def opposedProc : DestructionCase := { opposed with proceedingsInformed := some (d 2026 3 13) }
#guard outcome easter opposedProc == .proceedings
-- Opposition after the period: customs may still deem consent
def lateOpposition : DestructionCase := { base with declarant := .opposes (d 2026 3 20) }
#guard outcome easter lateOpposition == .destroy
-- Express agreement does not need the customs discretion
def agreed : DestructionCase := { noDeem with declarant := .agrees (d 2026 3 5) }
#guard outcome easter agreed == .destroy
-- Holder confirms one day late: release
def holderLate : DestructionCase := { base with confirmsInfringement := some (d 2026 3 17) }
#guard outcome easter holderLate == .release
-- Art. 23(4): extension of 15 requested, capped at 10: proceedings by Mon 30 March
def extended : DestructionCase := { opposed with extensionGranted := 15, proceedingsInformed := some (d 2026 3 30) }
#guard extension extended == 10
#guard proceedingsDeadline easter extended == d 2026 3 30
#guard outcome easter extended == .proceedings
#guard outcome easter { extended with proceedingsInformed := some (d 2026 3 31) } == .release
-- Perishable goods: three working days (Thu 5 March), no extension
def fish : DestructionCase := { base with perishable := true, confirmsInfringement := some (d 2026 3 5), agreesToDestruction := some (d 2026 3 5), extensionGranted := 10 }
#guard holderDeadline easter fish == d 2026 3 5
#guard proceedingsDeadline easter fish == d 2026 3 5
#guard outcome easter fish == .destroy
#guard outcome easter { fish with confirmsInfringement := some (d 2026 3 6) } == .release
-- No deeming before the period ends
#guard !mayDeemOn (d 2026 3 16) (d 2026 3 16) .silent
#guard mayDeemOn (d 2026 3 16) (d 2026 3 17) .silent

-- Art. 24: early release
#guard earlyRelease .patent true true false true
#guard !earlyRelease .patent true true true true
#guard !earlyRelease .copyright true true false true

-- Art. 25
#guard treatmentAllowed true true .freeCirculation
#guard !treatmentAllowed true false .freeCirculation
#guard !treatmentAllowed true true .reExport

-- Art. 2(19): small consignments
#guard (Consignment.mk true 3 5000).isSmall
#guard (Consignment.mk true 10 1999).isSmall
#guard !(Consignment.mk true 4 2000).isSmall
#guard !(Consignment.mk false 1 100).isSmall

-- Art. 26(1)
def parcel : SmallCase := ⟨.counterfeit, false, true, true, ⟨true, 2, 800⟩⟩
#guard parcel.applies
#guard !({ parcel with requestedInApplication := false }).applies
#guard !({ parcel with infringement := .other }).applies
#guard !({ parcel with consignment := ⟨true, 5, 2500⟩ }).applies

-- Art. 26(4) to (9): declarant notified Fri 27 March; 10 working days with Easter: Tue 14 April
def smallSilent : SmallProcedure := ⟨d 2026 3 27, .silent, true, d 2026 4 15, none⟩
#guard smallDeclarantDeadline easter smallSilent == d 2026 4 14
#guard smallOutcome easter smallSilent == .destroy
-- Opposition on Wed 1 April; holder notified Thu 2 April; proceedings by Mon 20 April
def smallOpp : SmallProcedure := ⟨d 2026 3 27, .opposes (d 2026 4 1), true, d 2026 4 2, some (d 2026 4 20)⟩
#guard smallProceedingsDeadline easter smallOpp == d 2026 4 20
#guard smallOutcome easter smallOpp == .proceedings
#guard smallOutcome easter { smallOpp with proceedingsInformed := some (d 2026 4 21) } == .release

-- Arts. 21, 28, 29, 33(7)
#guard Purpose.permitted .compensation
#guard misuseSanctionable .other
#guard holderLiable false false true
#guard !holderLiable false false false
#guard costsDue true 12000 3000 5000 .union == 20000
#guard costsDue false 12000 3000 5000 .national == 0
#guard retentionEnd ⟨2027, 1, 15⟩ == ⟨2027, 7, 15⟩

end EuLaw.Customs.IPEnforcement.Tests
