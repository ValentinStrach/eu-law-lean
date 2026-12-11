import EuLawLean.Finance.MotorInsurance

/-!
# Tests for the Motor Insurance Directive module (Directive 2009/103/EC as amended by 2021/2118)

Realistic cases: cars, e-scooters, e-bikes, a ride-on lawnmower and a wheelchair under the
vehicle definition; a tractor used as a stationary machine; motorsport; derogations; roadside
checks; policies at and below the minimum amounts; the Art. 9(2) review; the compensation body;
exclusion clauses; claims-history statements and the three-month offer deadline.
-/

namespace EuLaw.Finance.MotorInsurance.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Finance.MotorInsurance

/-! ## Art. 1: vehicle -/

private def pedelec : Machine :=
  { mechanicalOnly := false, onLand := true, onRails := false, maxSpeedKmh := 25,
    maxNetWeightKg := 22, wheelchair := false }
private def speedPedelec : Machine := { pedelec with mechanicalOnly := true, maxSpeedKmh := 45 }
private def lawnmower : Machine :=
  { mechanicalOnly := true, onLand := true, onRails := false, maxSpeedKmh := 15,
    maxNetWeightKg := 180, wheelchair := false }
private def powerChair : Machine := { lawnmower with maxSpeedKmh := 15, wheelchair := true }
private def tram : Machine := { car with onRails := true, maxSpeedKmh := 70 }

-- A car and its trailer are vehicles.
#guard isVehicle (.motor car)
#guard isVehicle (.trailer car)
-- A 20 kg e-scooter limited to 25 km/h is not; at 30 kg it is (point (a)(ii)).
#guard !isVehicle (.motor eScooter)
#guard isVehicle (.motor { eScooter with maxNetWeightKg := 30 })
-- At 26 km/h the light e-scooter is caught by point (a)(i).
#guard isVehicle (.motor { eScooter with maxSpeedKmh := 26 })
-- A pedal-assisted bicycle is not propelled exclusively by mechanical power.
#guard !isVehicle (.motor pedelec)
#guard isVehicle (.motor speedPedelec)
-- A 180 kg ride-on lawnmower at 15 km/h is a vehicle; the same at 14 km/h is not.
#guard isVehicle (.motor lawnmower)
#guard !isVehicle (.motor { lawnmower with maxSpeedKmh := 14 })
-- A powered wheelchair and a tram are excluded.
#guard !isVehicle (.motor powerChair)
#guard !isVehicle (.motor tram)

-- Art. 1(1a): a tractor parked in a barn used as a transport means is a use; as a stationary
-- power source for a pump it is not.
private def barnTransport : Use := { transportFunction := true, publicRoad := false, stationary := true }
private def pumpEngine : Use := { transportFunction := false, publicRoad := false, stationary := true }
#guard barnTransport.isUseOfVehicle
#guard !pumpEngine.isUseOfVehicle

-- Art. 1(4): registration plate first, then insurance plate, custody, accident place.
private def deCar : BaseFacts String :=
  { registration := some "DE", insurancePlate := none, noPlateRequired := false,
    custodianResidence := "AT", accidentState := some "FR" }
#guard normallyBased deCar == some "DE"
#guard normallyBased { deCar with registration := none, insurancePlate := some "NL" } == some "NL"
#guard normallyBased { deCar with registration := none, noPlateRequired := true } == some "AT"
#guard normallyBased { deCar with registration := none } == some "FR"

/-! ## Arts. 2 to 5 -/

private def agreement : BureauxAgreement := { commissionDate := ⟨1974, 1, 1⟩, inForce := true }
#guard art2Applies agreement ⟨2026, 12, 11⟩
#guard !art2Applies { agreement with inForce := false } ⟨2026, 12, 11⟩

private def trackDay : Motorsport :=
  { motorsportActivity := true, restrictedDemarcated := true, alternativeCover := true }
#guard insuranceCompulsory (.motor car) drive noMotorsport none
#guard !insuranceCompulsory (.motor car) drive trackDay none
-- Without alternative cover for spectators, the Directive still applies.
#guard insuranceCompulsory (.motor car) drive { trackDay with alternativeCover := false } none
-- Art. 5(3): a deregistered car with a formal procedure; Art. 5(5): an off-road quad.
#guard !insuranceCompulsory (.motor car) drive noMotorsport (some (.withdrawn true))
#guard insuranceCompulsory (.motor car) drive noMotorsport (some (.withdrawn false))
#guard !insuranceCompulsory (.motor car) drive noMotorsport (some .notAdmittedOnRoads)
#guard Derogation.treatedAsUninsured .restrictedArea
#guard !Derogation.treatedAsUninsured .exemptPerson
-- The e-scooter is outside Art. 3.
#guard !insuranceCompulsory (.motor eScooter) drive noMotorsport none

-- Art. 4(1): an ANPR camera network on all cars without stopping, and a roadside stop for
-- insurance only.
private def anpr : Check :=
  { nonDiscriminatory := true, necessary := true, proportionate := true,
    broaderControl := false, generalSystem := true, requiresStop := false }
private def insuranceStop : Check := { anpr with generalSystem := false, requiresStop := true }
private def trafficControl : Check := { insuranceStop with broaderControl := true }
#guard anpr.permitted
#guard !insuranceStop.permitted
#guard trafficControl.permitted
#guard maxRetentionDays true 10 == 0
#guard maxRetentionDays false 10 == 10

/-! ## Art. 9: minimum amounts -/

#guard injuryPerAccident == 645000000
#guard injuryPerVictim == 130000000
#guard propertyPerAccident == 130000000
#guard minimumPolicy.compliant
private def frenchPolicy : Policy := { injury := .unlimited, property := .perAccident (eur 100000000) }
#guard frenchPolicy.compliant
-- The pre-2021 amounts (EUR 6 070 000 and EUR 1 220 000) no longer comply.
private def oldPolicy : Policy := { injury := .perAccident (eur 6070000), property := .perAccident (eur 1220000) }
#guard !oldPolicy.compliant
private def perVictimPolicy : Policy := { injury := .perVictim (eur 1300000), property := .perAccident (eur 1300000) }
#guard perVictimPolicy.compliant
#guard !({ perVictimPolicy with property := .perAccident (eur 1299999) } : Policy).compliant

-- Art. 9(2): review on 22 December 2026, delegated act by 22 June 2027.
#guard reviewPeriodEnd 1 == ⟨2026, 12, 22⟩
#guard reviewPeriodEnd 2 == ⟨2031, 12, 22⟩
#guard delegatedActDeadline 1 == ⟨2027, 6, 22⟩
#guard !adaptationPossible ⟨2026, 12, 11⟩
#guard adaptationPossible ⟨2027, 1, 1⟩

/-! ## Arts. 10 and 10a -/

-- Hit-and-run: EUR 3 000 of property damage, a driver hospitalised.
#guard propertyCompensation .unidentified .excluded true (eur 3000) == eur 3000
#guard propertyCompensation .unidentified .excluded false (eur 3000) == 0
#guard propertyCompensation .unidentified (.excess (eur 500)) true (eur 3000) == eur 2500
-- An excess of EUR 800 is unlawful and capped at EUR 500 where significant injuries were paid.
#guard !PropertyOption.lawful (.excess (eur 800))
#guard propertyCompensation .unidentified (.excess (eur 800)) true (eur 3000) == eur 2500
#guard propertyCompensation .uninsured .excluded false (eur 3000) == eur 3000
#guard mayRefuseVoluntaryPassenger .uninsured true
#guard !mayRefuseVoluntaryPassenger .uninsured false

#guard !art10aApplies ⟨2023, 6, 1⟩ ⟨2023, 12, 22⟩
#guard art10aApplies ⟨2023, 6, 1⟩ ⟨2023, 12, 23⟩
#guard insolvencyTrigger false true
-- Claim on Friday 2 October 2026: reply due Monday 4 January 2027 (2 January is a Saturday),
-- with 1 January 2027 as a holiday.
private def hol : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]
#guard art10aReplyDeadline hol ⟨2026, 10, 2⟩ == ⟨2027, 1, 4⟩
#guard art10aReimbursementDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 9, 2⟩

/-! ## Arts. 12 and 13 -/

#guard passengerCovered false
#guard !passengerCovered true
#guard !exclusionInvocable .intoxicatedDriverKnown false
#guard !exclusionInvocable .unlicensedDriver true
#guard exclusionInvocable .unauthorisedDriver true
#guard maxStolenExcess == 25000

/-! ## Arts. 15, 16, 18 and 22 -/

#guard dispatchWindowEnd ⟨2026, 12, 11⟩ == ⟨2027, 1, 10⟩
-- Request on Monday 7 December 2026: statement due Tuesday 22 December 2026.
#guard statementDeadline hol ⟨2026, 12, 7⟩ == ⟨2026, 12, 22⟩
#guard statementYears == 5
#guard !art16TemplateApplies ⟨2023, 7, 23⟩ ⟨2024, 4, 22⟩
#guard art16TemplateApplies ⟨2023, 7, 23⟩ ⟨2024, 4, 23⟩
#guard directRightOfAction true

-- Claim lodged on Thursday 10 September 2026: offer due Thursday 10 December 2026.
#guard offerDeadline hol ⟨2026, 9, 10⟩ == ⟨2026, 12, 10⟩
#guard !interestDue hol ⟨2026, 9, 10⟩ (some ⟨2026, 12, 10⟩)
#guard interestDue hol ⟨2026, 9, 10⟩ (some ⟨2026, 12, 11⟩)
#guard interestDue hol ⟨2026, 9, 10⟩ none
#guard requiredResponse false true == .reasonedOffer
#guard requiredResponse true true == .reasonedReply
#guard requiredResponse false false == .reasonedReply

end EuLaw.Finance.MotorInsurance.Tests
