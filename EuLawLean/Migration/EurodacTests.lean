import EuLawLean.Migration.Eurodac

/-!
# Regulation (EU) 2024/1358 (Eurodac): tests

Invented but realistic cases checked with `#guard`: who is fingerprinted, the 72-hour and
10-day transmission limits with their extensions, comparisons, storage and advance erasure,
marking, law enforcement access and transfers for return. Council implementing decisions on
temporary protection and dates of facial recognition below are hypothetical inputs, not facts.
-/

namespace EuLaw.Migration.Eurodac.Tests

open EuLaw.Time EuLaw.Migration.Eurodac
open EuLaw.GDPR.Breach (minuteOf)

/-! ## Dates (Arts. 62 and 63) -/

#guard entryIntoForceDate == ⟨2024, 6, 11⟩
#guard reg603Applies ⟨2026, 6, 11⟩ && !reg603Applies ⟨2026, 6, 12⟩
#guard allCategories.length == 10
#guard allCategories.map Category.article == [15, 18, 18, 18, 18, 20, 22, 23, 24, 26]
-- Art. 63(5): no facial recognition date set: no facial image comparison.
#guard !facialRecognitionApplies none ⟨2026, 12, 11⟩
#guard facialRecognitionApplies (some ⟨2027, 6, 1⟩) ⟨2027, 6, 1⟩

/-! ## Who is fingerprinted (Arts. 13, 14, 22 and 63) -/

def adult : Person := { category := .applicant, age := 30 }
def child5 : Person := { category := .applicant, age := 5 }
def child6 : Person := { category := .applicant, age := 6 }
def uncertainChild : Person := { category := .applicant, age := 7, ageUncertain := true }
def tpBeneficiary : Person := { category := .temporaryProtection, age := 40 }
def ukrainian : Person := { category := .temporaryProtection, age := 40, ukraineTP := true }
def turnedBackDetained : Person :=
  { category := .irregularCrossing, age := 22, turnedBack := true, detainedUntilRemoval := true }
def turnedBackFree : Person := { category := .irregularCrossing, age := 22, turnedBack := true }
def crosser : Person := { category := .irregularCrossing, age := 22 }
def negativeAdmission : Person :=
  { category := .admissionRegistered, age := 35, negativeWithoutComparison := true }

#guard mustTakeBiometrics adult ⟨2026, 12, 11⟩
#guard !mustTakeBiometrics adult ⟨2026, 6, 11⟩ && mustTakeBiometrics adult ⟨2026, 6, 12⟩
#guard !mustTakeBiometrics child5 ⟨2026, 12, 11⟩ && mustTakeBiometrics child6 ⟨2026, 12, 11⟩
-- Art. 14(1): uncertain whether under six, no proof: considered under six.
#guard !mustTakeBiometrics uncertainChild ⟨2026, 12, 11⟩
-- Art. 63(2): Art. 26 only from 12 June 2029; Art. 63(3): never for 2022/382 beneficiaries.
#guard !mustTakeBiometrics tpBeneficiary ⟨2026, 12, 11⟩
#guard !mustTakeBiometrics tpBeneficiary ⟨2029, 6, 11⟩ && mustTakeBiometrics tpBeneficiary ⟨2029, 6, 12⟩
#guard !mustTakeBiometrics ukrainian ⟨2029, 6, 12⟩
-- Art. 22(1) and (2).
#guard !mustTakeBiometrics turnedBackDetained ⟨2026, 12, 11⟩
#guard mustTakeBiometrics turnedBackFree ⟨2026, 12, 11⟩ && !mustTransmit turnedBackFree ⟨2026, 12, 11⟩
#guard mustTransmit crosser ⟨2026, 12, 11⟩
-- Art. 18(1): negative conclusion without comparison.
#guard !mustTakeBiometrics negativeAdmission ⟨2026, 12, 11⟩
-- Arts. 13(5) and 14(1).
#guard !adminMeasuresAllowed true true false && adminMeasuresAllowed true true true
#guard !minorCoercionAllowed true false true && minorCoercionAllowed true true true

/-! ## Transmission time limits (Arts. 15, 18, 20, 22, 23, 24 and 26) -/

-- Registered on Friday 11 December 2026 at 15:20: 72 hours from 16:00, so Monday 16:00.
def reg : Nat := minuteOf ⟨2026, 12, 11⟩ 15 20
def tech : Circumstances := { technicalProblems := true }
def influx : Circumstances := { suddenInflux := true }
def both : Circumstances := { technicalProblems := true, suddenInflux := true }

#guard transmissionDeadline [] .applicant {} reg == some (minuteOf ⟨2026, 12, 14⟩ 16 0)
#guard transmissionDeadline [] .applicant tech reg == some (minuteOf ⟨2026, 12, 16⟩ 16 0)
#guard transmissionDeadline [] .applicant influx reg == some (minuteOf ⟨2026, 12, 14⟩ 16 0)
#guard transmissionDeadline [] .disembarked influx reg == some (minuteOf ⟨2026, 12, 16⟩ 16 0)
-- Not cumulative (assumption): still Wednesday 16:00.
#guard transmissionDeadline [] .disembarked both reg == some (minuteOf ⟨2026, 12, 16⟩ 16 0)
-- Arts. 18(2) and 20(1): no extension.
#guard transmissionDeadline [] .nationalResettlement tech reg == some (minuteOf ⟨2026, 12, 14⟩ 16 0)
#guard transmissionDeadline [] .admissionRefused tech reg == some (minuteOf ⟨2026, 12, 14⟩ 16 0)
#guard transmissionDeadline [] .admissionRegistered {} reg == none
-- Art. 26(2): registered Friday 15 June 2029 at 10:00: 10 days end Monday 25 June.
def tpReg : Nat := minuteOf ⟨2029, 6, 15⟩ 10 0
#guard transmissionDeadline [] .temporaryProtection {} tpReg == some (minuteOf ⟨2029, 6, 26⟩ 0 0)
#guard transmissionDeadline [⟨2029, 6, 25⟩] .temporaryProtection {} tpReg == some (minuteOf ⟨2029, 6, 27⟩ 0 0)
#guard transmissionDeadline [] .temporaryProtection tech tpReg == some (minuteOf ⟨2029, 6, 28⟩ 0 0)
-- Art. 22(4): apprehended Friday 09:00, released 9 days later: before release.
def appr : Nat := minuteOf ⟨2026, 12, 11⟩ 9 0
#guard irregularCrossingDeadline {} appr (some (minuteOf ⟨2026, 12, 20⟩ 12 0)) == minuteOf ⟨2026, 12, 20⟩ 12 0
#guard irregularCrossingDeadline {} appr (some (minuteOf ⟨2026, 12, 12⟩ 9 0)) == minuteOf ⟨2026, 12, 14⟩ 10 0
#guard irregularCrossingDeadline {} appr none == minuteOf ⟨2026, 12, 14⟩ 10 0
-- Retakes and health grounds.
#guard retakeDeadline .applicant reg == some (minuteOf ⟨2026, 12, 13⟩ 16 0)
#guard retakeDeadline .nationalResettlement reg == none && retakeDeadline .admissionGranted reg == none
#guard healthDeadline .nationalResettlement reg == some (minuteOf ⟨2026, 12, 13⟩ 16 0)
#guard healthDeadline .admissionGranted reg == none
-- Art. 24(6): notified sudden influx for at most one month.
#guard influxNotificationValid ⟨2026, 12, 1⟩ ⟨2027, 1, 1⟩ && !influxNotificationValid ⟨2026, 12, 1⟩ ⟨2027, 1, 2⟩
-- Eurodac informs the others within 72 hours (Arts. 30(2), 31(1)).
#guard eurodacInformDeadline reg == minuteOf ⟨2026, 12, 14⟩ 16 0

/-! ## Comparisons (Arts. 27, 28 and 38) -/

#guard compares .applicant .irregularCrossing false false
#guard !compares .applicant .irregularCrossing false true
#guard compares .illegalStay .temporaryProtection false false
#guard !compares .illegalStay .admissionRegistered false false
#guard !compares .nationalResettlement .applicant true false
#guard compares .admissionRegistered .applicant true false && !compares .admissionRegistered .applicant false false
#guard compares .admissionRegistered .nationalResettlement false false
#guard !compares .admissionRegistered .irregularCrossing false false
#guard facialComparison false (some ⟨2027, 6, 1⟩) ⟨2027, 7, 1⟩ && !facialComparison true (some ⟨2027, 6, 1⟩) ⟨2027, 7, 1⟩
#guard !facialComparison false none ⟨2027, 7, 1⟩
def hits : List Hit := [⟨.illegalStay, false⟩, ⟨.applicant, true⟩]
#guard prioritise hits == [⟨.applicant, true⟩, ⟨.illegalStay, false⟩]
-- Art. 38(2): request at 10:30: urgent by 12:00, otherwise by 11:00 the next day.
#guard comparisonDeadline true (minuteOf ⟨2026, 12, 11⟩ 10 30) == minuteOf ⟨2026, 12, 11⟩ 12 0
#guard comparisonDeadline false (minuteOf ⟨2026, 12, 11⟩ 10 30) == minuteOf ⟨2026, 12, 12⟩ 11 0
-- Art. 38(6): wrong result received Wednesday 23 December 2026.
def hol2026 : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]
#guard wrongResultReportDay hol2026 ⟨2026, 12, 23⟩ == (⟨2026, 12, 29⟩ : Date).toDays
#guard wrongResultReportDay [] ⟨2026, 12, 11⟩ == (⟨2026, 12, 16⟩ : Date).toDays

/-! ## Storage and erasure (Arts. 29 and 30) -/

def appRec : Record := { category := .applicant, transmitted := ⟨2026, 7, 1⟩ }
#guard !appRec.storedOn ⟨2026, 6, 30⟩ && appRec.storedOn ⟨2026, 7, 1⟩
#guard appRec.storedOn ⟨2036, 7, 1⟩ && !appRec.storedOn ⟨2036, 7, 2⟩
def refusedRec : Record := { category := .admissionRefused, transmitted := ⟨2026, 7, 1⟩ }
#guard refusedRec.storedOn ⟨2029, 7, 1⟩ && !refusedRec.storedOn ⟨2029, 7, 2⟩
def sarRec : Record := { category := .disembarked, transmitted := ⟨2026, 7, 1⟩ }
#guard sarRec.storedOn ⟨2031, 7, 1⟩ && !sarRec.storedOn ⟨2031, 7, 2⟩
-- Leap day: five years from 29 February 2028 end on 28 February 2033.
def leapRec : Record := { category := .irregularCrossing, transmitted := ⟨2028, 2, 29⟩ }
#guard leapRec.storedOn ⟨2033, 2, 28⟩ && !leapRec.storedOn ⟨2033, 3, 1⟩
def regRec : Record := { category := .admissionRegistered, transmitted := ⟨2026, 7, 1⟩ }
#guard !regRec.storedOn ⟨2026, 7, 1⟩
-- Art. 29(9): hypothetical decision in force 1 September 2029, protection ending 4 March 2031.
def tpRec : Record :=
  { category := .temporaryProtection, transmitted := ⟨2029, 10, 1⟩,
    tpDecisionInForce := ⟨2029, 9, 1⟩, tpEnd := ⟨2031, 3, 4⟩ }
#guard tpStorageYears ⟨2029, 9, 1⟩ ⟨2031, 3, 4⟩ == 2
#guard tpRec.storedOn ⟨2031, 9, 1⟩ && !tpRec.storedOn ⟨2031, 9, 2⟩
-- Art. 30(1): citizenship of the Member State of origin on 10 May 2030.
def natOrigin : Naturalisation := ⟨⟨2030, 5, 10⟩, true, ⟨2030, 5, 10⟩⟩
def natOther : Naturalisation := ⟨⟨2030, 5, 10⟩, false, ⟨2030, 8, 1⟩⟩
def appNat : Record := { appRec with naturalisation := some natOrigin }
def appNatOther : Record := { appRec with naturalisation := some natOther }
#guard appNat.storedOn ⟨2030, 5, 9⟩ && !appNat.storedOn ⟨2030, 5, 10⟩
#guard appNatOther.storedOn ⟨2030, 7, 31⟩ && !appNatOther.storedOn ⟨2030, 8, 1⟩
-- Art. 30(1) does not cover Art. 29(4).
def refusedNat : Record := { refusedRec with naturalisation := some natOrigin }
#guard refusedNat.storedOn ⟨2029, 7, 1⟩
#guard allCategories.map retentionYears == [some 10, none, some 5, some 3, some 3, some 5, some 5, some 5, some 5, some 1]

/-! ## Marking (Art. 31) -/

#guard markable .protectionGranted .applicant && !markable .residenceDocument .applicant
#guard markable .residenceDocument .disembarked && !markable .protectionGranted .illegalStay
-- Art. 31(3): withdrawal of status unmarks protection marks only.
#guard !stillMarked .protectionGranted true && stillMarked .protectionGranted false
#guard stillMarked .residenceDocument true
-- Art. 32(2): available while stored, marked or not.
#guard availableForLawEnforcement appRec ⟨2030, 1, 1⟩ && availableForLawEnforcement sarRec ⟨2030, 1, 1⟩
#guard !availableForLawEnforcement sarRec ⟨2031, 7, 2⟩ && !availableForLawEnforcement regRec ⟨2026, 7, 1⟩

/-! ## Law enforcement (Arts. 2, 14(3), 32, 33 and 34) -/

def fullRequest : DesignatedRequest :=
  { nationalCheck := true, prumCheck := true, necessary := true, specificCase := true,
    substantialContribution := true }
def groundsRequest : DesignatedRequest :=
  { fullRequest with prumCheck := false, prumGroundsStated := true }
def noNational : DesignatedRequest := { fullRequest with nationalCheck := false }
def cirOnly : DesignatedRequest := { noNational with prumCheck := false, cirHit := true }
def fishing : DesignatedRequest := { fullRequest with specificCase := false }
#guard fullRequest.allowed && groundsRequest.allowed && cirOnly.allowed
#guard !noNational.allowed && !fishing.allowed

def europolReq : EuropolRequest :=
  { withinMandate := true, ownSystemsFailed := true, necessary := true, specificCase := true,
    substantialContribution := true }
def europolCir : EuropolRequest := { europolReq with ownSystemsFailed := false, cirHit := true }
#guard europolReq.allowed && !europolCir.allowed
#guard !europolMayProcess false

#guard verify false true == .forwarded && verify false false == .refused
#guard verify true true == .urgentConfirmed && verify true false == .urgentErase
#guard seriousCriminalOffence true 36 && !seriousCriminalOffence false 120 && !seriousCriminalOffence true 35
#guard !childDataUsable 12 true false && childDataUsable 12 true true
#guard childDataUsable 15 true false && childDataUsable 12 false false

/-! ## Transfers for return (Art. 50) -/

def returnCase : ReturnTransfer :=
  { category := .illegalStay, followingHit := true, originAgrees := true, solelyForReturn := true,
    informed := true }
#guard returnCase.allowed
#guard !({ returnCase with informed := false } : ReturnTransfer).allowed
#guard !({ returnCase with category := .admissionDiscontinued } : ReturnTransfer).allowed
#guard !({ returnCase with originAgrees := false } : ReturnTransfer).allowed

end EuLaw.Migration.Eurodac.Tests
