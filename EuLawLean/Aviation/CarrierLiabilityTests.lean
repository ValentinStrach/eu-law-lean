import EuLawLean.Aviation.CarrierLiability

/-!
# Regulation (EC) No 2027/97: concrete cases

Passengers, carriers and amounts are hypothetical but realistic. Amounts in hundredths of an
SDR, euro amounts in cents. The date of entry into force of the Montreal Convention for the
Community and the ICAO-revised limits are hypothetical parameters, not figures of the
Regulation.
-/

namespace EuLaw.Aviation.CarrierLiability.Tests

open EuLaw.Time
open EuLaw.Aviation.CarrierLiability

-- Art. 8: entry into force one year after publication on 17 October 1997.
#guard entryIntoForce == ⟨1998, 10, 17⟩

-- Art. 2 of Reg. 889/2002: hypothetical Convention date after publication of 889/2002.
def montreal : Date := ⟨2004, 6, 28⟩
#guard amend889Applies montreal == ⟨2004, 6, 28⟩
#guard amend889Applies ⟨2001, 1, 1⟩ == amend889Published
#guard versionAt montreal ⟨2003, 1, 1⟩ == none
#guard versionAt montreal ⟨2026, 12, 11⟩ == some .amended889
#guard versionAt montreal ⟨2027, 10, 22⟩ == some .amended889
#guard versionAt montreal ⟨2027, 10, 23⟩ == some .amended2202

-- Art. 7: report three years after 889/2002 applies; 23 October 2031 in the 2026 wording.
#guard reportDue montreal .amended889 == ⟨2007, 6, 28⟩
#guard reportDue montreal .amended2202 == ⟨2031, 10, 23⟩

-- Arts. 1, 2(1)(a) and (b), 3(1): scope.
def unionCarrier : Operator := ⟨true, .memberState⟩
def foreignCarrier : Operator := ⟨true, .thirdCountry⟩
def privatePilot : Operator := ⟨false, .none⟩
#guard unionCarrier.isUnionCarrier
#guard foreignCarrier.isAirCarrier && !foreignCarrier.isUnionCarrier
-- Domestic flight by a Union carrier: governed by the Convention through Art. 1 and Art. 3(1).
#guard governedByMontreal ⟨unionCarrier, false, true⟩
-- C-240/14: free sightseeing flight within one Member State by an unlicensed pilot.
#guard !governedByMontreal ⟨privatePilot, false, false⟩
-- International carriage for reward by a third-country carrier: the Convention's own terms.
#guard governedByMontreal ⟨foreignCarrier, true, true⟩
-- Domestic carriage by a third-country carrier: neither limb.
#guard !governedByMontreal ⟨foreignCarrier, false, true⟩

-- Art. 3(2): insurance cover.
#guard insuranceAdequate (sdr 500000000) (sdr 300000000)
#guard !insuranceAdequate (sdr 100000) (sdr 300000)

-- C-532/18: hot coffee spilled on board.
#guard nikiAccident true true true false

-- Annex (2002): the printed limits.
#guard annex889.deathInjury == 10000000
#guard annex889.passengerDelay == 415000
#guard annex889.baggage == 100000
-- Hypothetical ICAO-revised limits (a parameter, not in the Regulation).
def icao : Limits := ⟨sdr 128821, sdr 5346, sdr 1288⟩
#guard noticeLimits .amended889 icao == annex889
#guard noticeLimits .amended2202 icao == icao

-- Art. 6(3): a voluntary higher limit is indicated, a lower one is not.
#guard indicatedLimit (sdr 1000) (some (sdr 2000)) == sdr 2000
#guard indicatedLimit (sdr 1000) (some (sdr 500)) == sdr 1000
#guard indicatedLimit (sdr 1000) none == sdr 1000

-- Art. 5(2): 16 000 SDR; from 2027, 16 % of the limit in force.
#guard advanceMinDeath .amended889 icao == 1600000
#guard advanceMinDeath .amended2202 annex889 == 1600000
#guard advanceMinDeath .amended2202 icao == 2061136
-- Art. 5(2): euro equivalent at 1.20 euro per SDR: 19 200 euro.
#guard toEuroCents 1600000 120 == 1920000

-- Art. 5(1): identity established on Tuesday 1 December 2026: deadline Wednesday 16 December.
#guard advanceDeadline [] ⟨2026, 12, 1⟩ == ⟨2026, 12, 16⟩
-- Identity established on 10 December 2026: day 15 is Friday 25 December, a holiday, so the
-- period ends on Monday 28 December (Reg. 1182/71, Art. 3(4)).
#guard advanceDeadline [⟨2026, 12, 25⟩] ⟨2026, 12, 10⟩ == ⟨2026, 12, 28⟩
#guard advanceDeadline [] ⟨2026, 12, 10⟩ == ⟨2026, 12, 25⟩

-- Art. 5(1) and (2): death; immediate needs assessed at 5 000 SDR.
def paidInTime : Advance := ⟨⟨2026, 12, 15⟩, 1600000⟩
def paidTooLittle : Advance := ⟨⟨2026, 12, 15⟩, 1000000⟩
def paidLate : Advance := ⟨⟨2026, 12, 17⟩, 1600000⟩
#guard advanceCompliant .amended889 annex889 [] ⟨2026, 12, 1⟩ .death 500000 paidInTime
#guard !advanceCompliant .amended889 annex889 [] ⟨2026, 12, 1⟩ .death 500000 paidTooLittle
#guard !advanceCompliant .amended889 annex889 [] ⟨2026, 12, 1⟩ .death 500000 paidLate
-- Injury: only the needs; 10 000 SDR suffices.
#guard advanceCompliant .amended889 annex889 [] ⟨2026, 12, 1⟩ .injury 500000 paidTooLittle
-- From 2027 with the hypothetical ICAO limit, 16 000 SDR is no longer enough for a death.
#guard !advanceCompliant .amended2202 icao [] ⟨2026, 12, 1⟩ .death 500000 paidInTime

-- Art. 5(3): returnability and offset.
#guard !advanceReturnable false false
#guard advanceReturnable false true
#guard balanceDue 5000000 1600000 == 3400000
#guard balanceDue 1000000 1600000 == 0

-- C-63/09 Walz: lost suitcase, 600 SDR material and 500 SDR non-material: capped at 1 000 SDR.
def walz : Damage := ⟨60000, 50000⟩
#guard compensation annex889.baggage walz true == 100000
-- C-86/19: a 100 SDR loss gets 100 SDR, not the limit.
#guard compensation annex889.baggage ⟨10000, 0⟩ true == 10000
-- Annex (2026): two suitcases of 800 SDR each: one cap per passenger.
def twoBags : Damage := Damage.ofPieces [⟨80000, 0⟩, ⟨80000, 0⟩]
#guard twoBags.total == 160000
#guard compensation annex889.baggage twoBags true == 100000

-- Annex: death or injury: 250 000 SDR proven.
#guard deathInjuryCompensation annex889 (sdr 250000) false == sdr 250000
#guard deathInjuryCompensation annex889 (sdr 250000) true == sdr 100000
#guard deathInjuryCompensation annex889 (sdr 50000) true == sdr 50000
-- Annex: sole third-party fault is a defence only in the 2026 wording.
#guard !secondTierDefence .amended889 ⟨false, true⟩
#guard secondTierDefence .amended2202 ⟨false, true⟩

-- Annex: passenger delay, 6 000 SDR proven: 4 150 SDR; nothing if all measures were taken.
#guard delayCompensation annex889.passengerDelay ⟨600000, 0⟩ false == 415000
#guard delayCompensation annex889.passengerDelay ⟨600000, 0⟩ true == 0

-- Annex: checked and unchecked baggage.
#guard baggageLiable .checked false false
#guard !baggageLiable .checked true false
#guard !baggageLiable .unchecked false false
#guard baggageLiable .unchecked false true
-- C-218/24: a dog in the hold is baggage.
#guard Item.pet.isBaggage

-- Art. 3a, Art. 6a(3): special declaration of 5 000 SDR, actual interest 3 000 SDR.
#guard baggageCap annex889 none 0 false == 100000
#guard baggageCap annex889 (some 500000) 300000 false == 500000
#guard baggageCap annex889 (some 500000) 300000 true == 300000
-- Wheelchair worth 6 000 SDR destroyed, declared at 6 000 SDR.
#guard compensation (baggageCap icao (some 600000) 600000 false) ⟨600000, 0⟩ true == 600000

-- Annex (2026): 25 % contributory negligence; full exoneration.
#guard exonerate 1000000 2500 == 750000
#guard exonerate 1000000 10000 == 0
#guard exonerate 1000000 12000 == 0

-- Annex: contracting and actual carrier.
#guard claimTargets "XA" "YB" == ["XA", "YB"]
#guard claimTargets "XA" "XA" == ["XA"]

-- Art. 3a and Art. 6a(1): fees.
#guard feeCap .amended889 true .ordinary 2500 == some 2500
#guard feeCap .amended2202 true .assistanceDog 2500 == some 0
#guard feeCap .amended2202 true .pet 2500 == some 2500
#guard feeCap .amended2202 false .mobilityEquipment 2500 == none

-- Annex: complaint periods from 1 December 2026.
#guard complaintDeadline ⟨2026, 12, 1⟩ .damage == some ⟨2026, 12, 8⟩
#guard complaintDeadline ⟨2026, 12, 1⟩ .delay == some ⟨2026, 12, 22⟩
#guard complaintDeadline ⟨2026, 12, 1⟩ .loss == none
-- C-258/16: a record in the carrier's system the passenger could check, on 5 December.
def recorded : Complaint := ⟨⟨2026, 12, 5⟩, false, true, true⟩
def uncheckable : Complaint := ⟨⟨2026, 12, 5⟩, false, true, false⟩
def lateForm : Complaint := ⟨⟨2026, 12, 9⟩, true, false, false⟩
#guard complaintTimely ⟨2026, 12, 1⟩ .damage recorded
#guard !complaintTimely ⟨2026, 12, 1⟩ .damage uncheckable
#guard !complaintTimely ⟨2026, 12, 1⟩ .damage lateForm
#guard complaintTimely ⟨2026, 12, 1⟩ .delay lateForm

-- Annex: two years from arrival, or from the scheduled arrival if the aircraft never arrived.
#guard actionDeadline (some ⟨2026, 12, 11⟩) ⟨2026, 12, 10⟩ == ⟨2028, 12, 11⟩
#guard actionDeadline none ⟨2026, 12, 10⟩ == ⟨2028, 12, 10⟩
#guard actionDeadline (some ⟨2024, 2, 29⟩) ⟨2024, 2, 29⟩ == ⟨2026, 2, 28⟩

-- Art. 6(1) to (3): sales.
def domesticUnion : Sale := ⟨unionCarrier, .memberState, .memberState, true, true⟩
def foreignInbound : Sale := ⟨foreignCarrier, .thirdCountry, .memberState, true, false⟩
def foreignOutside : Sale := ⟨foreignCarrier, .thirdCountry, .thirdCountry, true, false⟩
#guard summaryDuty domesticUnion && annexNoticeRequired domesticUnion
#guard summaryDuty foreignInbound && !annexNoticeRequired foreignInbound
#guard !summaryDuty foreignOutside && !writtenIndicationDuty foreignOutside
#guard writtenIndicationDuty foreignInbound

-- Art. 6(2): indications; a Union carrier has no death or injury limit.
#guard requiredIndications .amended889 false true == [.baggageLimitAndWarning, .delayLimit]
def prmIndications : List Indication := [.baggageLimitAndWarning, .delayLimit, .mobilityDeclaration]
#guard requiredIndications .amended2202 false true == prmIndications
#guard (requiredIndications .amended2202 true false).length == 3

-- Art. 6c(1): only from 23 October 2027.
#guard instrumentInCabin .amended2202 true true true
#guard !instrumentInCabin .amended889 true true true

end EuLaw.Aviation.CarrierLiability.Tests
