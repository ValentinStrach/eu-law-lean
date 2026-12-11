import EuLawLean.Aviation.AviationSecurity

/-!
# Regulation (EC) No 300/2008: concrete cases

Airports, carriers and figures are hypothetical but realistic. Times are minute indices.
-/

namespace EuLaw.Aviation.AviationSecurity.Tests

open EuLaw.Time
open EuLaw.Aviation.AviationSecurity

-- Art. 2(1)(a): a civil airport, the civil terminal of a mixed civil-military airfield, an
-- air base used only by the military, and an airport outside the Union.
def civil : Site := ⟨"Civil airport", true, false⟩
def civilPartOfMixed : Site := ⟨"Civil terminal of a mixed airfield", true, false⟩
def airBase : Site := ⟨"Air base", true, true⟩
def thirdCountryAirport : Site := ⟨"Third-country airport", false, false⟩

#guard (Subject.site civil).inScope
#guard (Subject.site civilPartOfMixed).inScope
#guard !(Subject.site airBase).inScope
#guard !(Subject.site thirdCountryAirport).inScope
-- Art. 2(1)(b): a ground handler serving the civil airport.
#guard (Subject.operator civil).inScope
#guard !(Subject.operator airBase).inScope
-- Art. 2(1)(c): an off-airport caterer applying security standards is in scope.
#guard (Subject.entity true false civil).inScope
#guard (Subject.entity true true civil).inScope
#guard !(Subject.entity false false civil).inScope

-- Art. 3(16), (17): transfer and transit.
#guard Movement.ofArrival none == .originating
#guard Movement.ofArrival (some true) == .transit
#guard Movement.ofArrival (some false) == .transfer
-- Art. 3(18): a deportee is potentially disruptive.
#guard potentiallyDisruptive (some .deportee)
#guard !potentiallyDisruptive none

-- Annex I point 6.1(1) with Art. 3(27), (28).
#guard cargoAcceptable false (some .knownConsignor) .passengerAircraft
#guard cargoAcceptable false (some .accountConsignor) .allCargoOrMail
#guard !cargoAcceptable false (some .accountConsignor) .passengerAircraft
#guard !cargoAcceptable false none .allCargoOrMail
#guard cargoAcceptable true none .passengerAircraft

-- Annex I: twelve chapters; point 7 is air carrier mail and materials.
#guard AnnexIChapter.all.length == 12
#guard AnnexIChapter.airCarrierMailAndMaterials.point == 7

-- Annex I point 1.3.
#guard staffScreening .securityRestricted == .continuousRandom
#guard staffScreening .criticalPart == .all
#guard staffScreening .landside == .none

-- Annex I points 1.2(4), 11(2): no airport card without background check and training.
#guard cardIssuable true true
#guard !cardIssuable true false
#guard !cardIssuable false true

-- Annex I point 4.1: transfer passenger from Frankfurt (unflagged Member State).
#guard passengerExemptionPermitted .transfer (.memberState false) false true
-- Transfer passenger from a Member State flagged by the Commission.
#guard !passengerExemptionPermitted .transfer (.memberState true) false true
-- Transfer passenger from a recognised equivalent third country.
#guard passengerExemptionPermitted .transfer .equivalentThirdCountry false true
-- Transfer passenger from another third country.
#guard !passengerExemptionPermitted .transfer .otherThirdCountry false true
-- Transit passenger from a third country who stays on board.
#guard passengerExemptionPermitted .transit .otherThirdCountry true true
-- Transit passenger from a third country kept apart from other departing passengers.
#guard passengerExemptionPermitted .transit .otherThirdCountry false false
-- Transit passenger from a third country who mixes.
#guard !passengerExemptionPermitted .transit .otherThirdCountry false true
-- Originating passenger.
#guard !passengerExemptionPermitted .originating .equivalentThirdCountry true false

-- Annex I point 5.1: hold baggage.
#guard holdBaggageExemptionPermitted .transfer (.memberState false) false
#guard !holdBaggageExemptionPermitted .transfer .otherThirdCountry false
#guard holdBaggageExemptionPermitted .transit .otherThirdCountry true
#guard !holdBaggageExemptionPermitted .transit (.memberState false) false

-- Annex I point 4.2(2): mixing with arrivals.
#guard mixingAllowed (.memberState false)
#guard !mixingAllowed .otherThirdCountry

-- Annex I point 5.3(2): unaccompanied bag after a missed connection.
#guard unaccompaniedTransportable true false
#guard !unaccompaniedTransportable false false

-- Annex I point 10(3), (4): weapons.
#guard weaponCarriageAllowed .hold false false
#guard !weaponCarriageAllowed .cabin true false
#guard weaponCarriageAllowed .cabin true true
#guard !ifsoWeaponAllowed .cabin false true

-- Art. 4(4): alternative measures for small aircraft on a local risk assessment.
#guard alternativeMeasureAdmissible .aircraftSize true true
#guard !alternativeMeasureAdmissible .other true true
#guard !alternativeMeasureAdmissible .natureScaleFrequency false true

-- Art. 5: security charge of EUR 9.50 against costs of EUR 9.20 per passenger.
#guard !chargeWithinCosts 950 920
#guard chargeWithinCosts 900 920

-- Art. 6: a national 100 % screening of staff, lawful and to be notified.
def staffScreening100 : StringentMeasure := ⟨true, true, true, true, true, true, false⟩
#guard staffScreening100.lawful
#guard staffScreening100.mustInform
-- Art. 6(3): a measure for one VIP flight on a specific date need not be notified.
def vipFlight : StringentMeasure := { staffScreening100 with singleFlight := true }
#guard !vipFlight.mustInform
-- Art. 6(1): a discriminatory measure.
def discriminatory : StringentMeasure := { staffScreening100 with nonDiscriminatory := false }
#guard !discriminatory.lawful

-- Art. 7: a third country requires secondary screening at the gate on all flights to it.
def gateScreening : ThirdCountryRequirement := ⟨true, true, false, false⟩
#guard gateScreening.notifyUnderArt7
-- Art. 7(3)(a): the Member State applies it as an Art. 6 measure.
def gateScreeningArt6 : ThirdCountryRequirement := { gateScreening with appliedUnderArt6 := true }
#guard !gateScreeningArt6.notifyUnderArt7
#guard gateScreeningArt6.informUnderArt6
-- Art. 7(3)(b): only for one flight.
def oneFlight : ThirdCountryRequirement := { gateScreening with singleFlight := true }
#guard !oneFlight.notifyUnderArt7
-- Art. 7(1): same as the common basic standards.
def sameAsCBS : ThirdCountryRequirement := { gateScreening with differs := false }
#guard !sameAsCBS.notifyUnderArt7

-- Art. 9: police, civil aviation authority and customs involved.
#guard mustDesignateAppropriateAuthority 3
#guard !mustDesignateAppropriateAuthority 1
-- C-783/23: monitoring of private security firms under national law.
#guard !assignedByArt9 .nationalPrivateSecurityRules
#guard assignedByArt9 .commonBasicStandards

-- Arts. 10 to 14.
#guard programmesOwed .memberState == [.nationalSecurity, .nationalQualityControl]
#guard programmesOwed (.entity true) == [.entity]
#guard programmesOwed (.entity false) == []
#guard mustSubmit .airport false
#guard !mustSubmit .airCarrier false
#guard mustSubmit .airCarrier true
#guard mustSubmit .entity true
#guard internalQualityControl .entity
-- Art. 10(2): a ground handler with a legitimate interest gets the relevant parts.
#guard nationalProgrammeAvailable true true
#guard !nationalProgrammeAvailable false true

-- Art. 13(3): a Community carrier validated in its licensing State.
#guard (Carrier.mk true true).recognised
#guard !(Carrier.mk true false).recognised
#guard !(Carrier.mk false true).recognised
#guard mayRequest ⟨true, true⟩ .localProcedures

-- Art. 15(1): airports reported to the Commission.
def hub : Airport := ⟨"Hub", 45000000, false⟩
def regional : Airport := ⟨"Regional", 1500000, false⟩
def islandStrip : Airport := ⟨"Island airstrip", 20000, true⟩
def secondCity : Airport := ⟨"Second city", 2000000, false⟩
#guard (airportsToReport [hub, regional, islandStrip]).length == 2
-- Art. 15(2).
#guard (CommissionInspection.mk true true).proper
#guard !(CommissionInspection.mk false true).proper
#guard reportRecipients == [.concernedAuthority, .otherAuthorities]

-- Art. 18.
#guard classified .inspectionReport false
#guard classified .art6_1 true
#guard !classified .art6_1 false
-- Liquids rules for passengers, not sensitive: published.
#guard published .art4_3 false true
#guard !published .art4_3 true true

-- Annex II point 2.3.
#guard progressive [.advice, .formalWarning, .enforcementNotice, .sanctions]
#guard progressive [.formalWarning, .sanctions]
#guard !progressive [.enforcementNotice, .advice]

-- Art. 24: entry into force 29 April 2008, longstop 29 April 2010.
#guard entryIntoForce == ⟨2008, 4, 29⟩
#guard applicationLongstop == ⟨2010, 4, 29⟩
#guard earlyProvision ⟨15, 1, 2⟩
#guard !earlyProvision ⟨15, 1, 1⟩
#guard earlyProvision ⟨4, 2, 0⟩
#guard !earlyProvision ⟨4, 1, 0⟩
#guard earlyProvision ⟨22, 0, 0⟩
#guard applicationDate ⟨19, 0, 0⟩ ⟨2010, 4, 29⟩ == ⟨2008, 4, 29⟩
#guard applicationDate ⟨10, 0, 0⟩ ⟨2010, 4, 29⟩ == ⟨2010, 4, 29⟩
-- A later date in the implementing rules would be capped at the longstop.
#guard applicationDate ⟨10, 0, 0⟩ ⟨2011, 1, 1⟩ == ⟨2010, 4, 29⟩
#guard repealDate ⟨2010, 4, 29⟩ == ⟨2010, 4, 29⟩
#guard Reg1182_71.periodEndDate [] ⟨2026, 3, 2⟩ councilPeriod == ⟨2026, 4, 2⟩

-- Annex II point 6.4: boundaries.
#guard auditRequired hub
#guard !auditRequired ⟨"Exactly 10 million", 10000000, false⟩
#guard auditRequired ⟨"Just above", 10000001, false⟩
-- Annex II point 7.5: exactly 2 million is not above 2 million.
#guard !largeAirport secondCity
#guard largeAirport ⟨"Just above", 2000001, false⟩
-- Annex II point 7.5: a Member State with a hub.
#guard annualInspectionAirports [hub, regional, secondCity] == [hub]
-- Annex II point 7.6: no airport above 2 million: the busiest one.
#guard annualInspectionAirports [regional, secondCity, islandStrip] == [secondCity]
#guard annualInspectionAirports [] == []
-- Annex II point 7.5: inspection deadline.
#guard inspectionDeadline ⟨2026, 3, 15⟩ false == some ⟨2027, 3, 15⟩
#guard inspectionDeadline ⟨2026, 3, 15⟩ true == none

-- Annex II Appendix II and point 12.1.
#guard Compliance.improvementDesirable.toCorrect
#guard !Compliance.improvementDesirable.deficiency
#guard Compliance.seriousDeficiencies.toCorrect
#guard !Compliance.fullyCompliant.toCorrect

-- Annex II point 18.1: report for 2026 due 31 March 2027 (a Wednesday).
#guard annualReportDue [] 2026 == ⟨2027, 3, 31⟩
-- Report for 2027: 31 March 2028 is a Friday.
#guard annualReportDue [] 2027 == ⟨2028, 3, 31⟩
-- Report for 2028: 31 March 2029 is a Saturday, so Monday 2 April 2029.
#guard annualReportDue [] 2028 == ⟨2029, 4, 2⟩

-- Annex II point 19.13: first statistics report for 2028, due 30 June 2029 (a Saturday),
-- so Monday 2 July 2029.
#guard statisticsReportDue [] 2027 == none
#guard statisticsReportDue [] 2028 == some ⟨2029, 7, 2⟩

-- Annex II point 19.3: occurrence reported internally at 14:20 (minute 860) of day 0.
#guard incidentDeadline ⟨2028, 3, 1⟩ .seriousImmediate 860 == some ((14 + 1 + 24) * 60)
#guard incidentDeadline ⟨2028, 3, 1⟩ .serious 860 == some ((14 + 1 + 72) * 60)
#guard incidentDeadline ⟨2028, 3, 1⟩ .other 860 == none
-- Before 1 January 2028.
#guard incidentDeadline ⟨2027, 12, 31⟩ .seriousImmediate 860 == none

end EuLaw.Aviation.AviationSecurity.Tests
