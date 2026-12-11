import EuLawLean.Transport.ElectronicTolling

/-!
# Directive (EU) 2019/520: concrete cases

Providers, domains, dates and amounts are invented illustrations.
-/

namespace EuLaw.Transport.ElectronicTollingTests

open EuLaw.Time EuLaw.Transport.ElectronicTolling
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 26, 30, 32 to 34) -/

#guard inForce == ⟨2019, 4, 18⟩
#guard applies ⟨2021, 10, 19⟩ && !applies ⟨2021, 10, 18⟩
#guard old2004_52InForce ⟨2021, 10, 19⟩ && !old2004_52InForce ⟨2021, 10, 20⟩
-- Art. 26: second and third Member State reports.
#guard memberStateReportDue 1 == ⟨2026, 4, 19⟩
#guard memberStateReportDue 2 == ⟨2029, 4, 19⟩
-- Art. 30(6): delegated act notified on 15 January 2026.
#guard objectionDeadline ⟨2026, 1, 15⟩ false == ⟨2026, 3, 15⟩
#guard objectionDeadline ⟨2026, 1, 15⟩ true == ⟨2026, 5, 15⟩
-- C-479/23: EUR 1 900 000.
#guard c479_23_lumpSumCents == 1900000 * 100

/-! ## Scope (Arts. 1 and 2) -/

-- A motorway system with OBE and ANPR enforcement.
def motorway : TollSystem := { automaticDetectionOnly := true }
-- A bridge with a manual toll booth.
def boothBridge : TollSystem := { automaticDetectionOnly := false }
-- A village access road with a tiny ANPR scheme.
def villageRoad : TollSystem := { automaticDetectionOnly := true, smallLocalDisproportionate := true }
-- A car park with plate recognition.
def carPark : TollSystem := { automaticDetectionOnly := true, parkingFee := true }

#guard interoperabilityRulesApply motorway
#guard !interoperabilityRulesApply boothBridge && directiveApplies boothBridge
#guard !interoperabilityRulesApply villageRoad && directiveApplies villageRoad
#guard !directiveApplies carPark
#guard notificationUseAllowed true true true && !notificationUseAllowed true false true

-- Art. 2(28) and (29): a 3 500 kg van is light-duty, a 3 501 kg one heavy-duty.
#guard lightDuty 3500 && !heavyDuty 3500
#guard heavyDuty 3501 && !lightDuty 3501

/-! ## Technologies (Art. 3) -/

-- A new GNSS system with mobile communications for HGVs.
def newGnss : SystemTech :=
  { isNew := true, requiresOBE := true, technologies := [.satellitePositioning, .mobileCommunications] }
-- A new system using infrared beacons.
def newInfrared : SystemTech := { isNew := true, requiresOBE := true, technologies := [.other] }
-- An existing infrared system, not improved.
def oldInfrared : SystemTech := { isNew := false, requiresOBE := true, technologies := [.other] }
-- The same system after substantial technological improvements.
def upgradedInfrared : SystemTech := { oldInfrared with substantialImprovement := true }
-- A new ANPR-only free-flow system.
def anprOnly : SystemTech := { isNew := true, requiresOBE := false, technologies := [] }

#guard art3_1Compliant newGnss
#guard !art3_1Compliant newInfrared
#guard art3_1Compliant oldInfrared
#guard !art3_1Compliant upgradedInfrared
#guard art3_1Compliant anprOnly

-- Art. 3(3): satellite OBE placed on the market on and after 19 October 2021.
#guard !galileoRequired true ⟨2021, 10, 19⟩
#guard galileoRequired true ⟨2021, 10, 20⟩
#guard !galileoRequired false ⟨2024, 1, 1⟩

-- Art. 3(6): a 1 800 kg car with a microwave-only tag.
#guard microwaveOnlyOBEAllowed 1800 ⟨2027, 12, 31⟩ false
#guard !microwaveOnlyOBEAllowed 1800 ⟨2028, 1, 1⟩ false
#guard !microwaveOnlyOBEAllowed 1800 ⟨2026, 6, 1⟩ true
#guard !microwaveOnlyOBEAllowed 12000 ⟨2026, 6, 1⟩ false

/-! ## Registration (Arts. 4 and 21) -/

-- A provider established in Belgium meeting all requirements, audited 18 months ago.
def goodApplicant : Applicant :=
  { establishedHere := true, requested := true, iso9001 := true, conformity := true,
    competence := true, financialStanding := true, riskPlan := true, monthsSinceRiskAudit := 18,
    goodRepute := true }
-- The same provider, last audit 30 months ago.
def staleAudit : Applicant := { goodApplicant with monthsSinceRiskAudit := 30 }
-- The same provider, established in another Member State.
def foreignApplicant : Applicant := { goodApplicant with establishedHere := false }

#guard mustRegister goodApplicant
#guard !mustRegister staleAudit
#guard !mustRegister foreignApplicant
#guard goodApplicant.annualCheck

/-! ## Coverage (Art. 5) -/

-- Domains: two German, one Austrian, one Italian, one French, one Polish (one non-complying).
def domains : List Domain :=
  [⟨1, .germany, true⟩, ⟨2, .germany, true⟩, ⟨3, .austria, true⟩, ⟨4, .italy, true⟩,
   ⟨5, .france, true⟩, ⟨6, .poland, true⟩, ⟨7, .poland, false⟩]

-- Registered on 10 January 2022; covers Germany, Austria, Italy and France by 2024.
def provider : Provider :=
  { registered := ⟨2022, 1, 10⟩,
    contracts := [⟨1, ⟨2022, 6, 1⟩⟩, ⟨2, ⟨2023, 3, 1⟩⟩, ⟨3, ⟨2022, 9, 1⟩⟩, ⟨4, ⟨2023, 1, 15⟩⟩,
      ⟨5, ⟨2024, 11, 30⟩⟩, ⟨6, ⟨2024, 6, 1⟩⟩] }

#guard fourStateDeadline provider == ⟨2025, 1, 10⟩
#guard plansDeadline provider == ⟨2022, 2, 10⟩
#guard (coveredStates domains provider (fourStateDeadline provider)).length == 4
#guard meetsFourStateRule domains provider
-- Poland: first contract 1 June 2024, so all complying Polish domains are due 1 June 2026;
-- domain 7's toll charger does not comply with Art. 6(3) and is excluded.
#guard stateDeadline domains provider .poland == some ⟨2026, 6, 1⟩
#guard meetsStateRule domains provider .poland
#guard meetsArt5_1 domains provider
-- Counterexample: the 24 months for Poland end after the 36 months from registration.
#guard decide (fourStateDeadline provider < ⟨2026, 6, 1⟩)

-- A slower provider: Germany only partly covered after 36 months (domain 2 in 2025).
def slowProvider : Provider :=
  { provider with contracts := [⟨1, ⟨2022, 6, 1⟩⟩, ⟨2, ⟨2025, 3, 1⟩⟩, ⟨3, ⟨2022, 9, 1⟩⟩,
      ⟨4, ⟨2023, 1, 15⟩⟩, ⟨5, ⟨2024, 11, 30⟩⟩] }

#guard !meetsFourStateRule domains slowProvider
-- Germany: first contract 1 June 2022, so domain 2 was due by 1 June 2024.
#guard !meetsStateRule domains slowProvider .germany

-- Art. 5(9): request on Friday 4 December 2026, no holidays: day 2 is a Sunday; Reg 1182/71,
-- Art. 3(4) and (5) (at least two working days), so the period ends on Tuesday 8 December.
#guard taxDataDeadline [] ⟨2026, 12, 4⟩ == ⟨2026, 12, 8⟩
-- A request on Monday 7 December ends on Wednesday 9 December.
#guard taxDataDeadline [] ⟨2026, 12, 7⟩ == ⟨2026, 12, 9⟩

/-! ## Toll chargers (Arts. 6 to 8 and 15) -/

-- New system launched on 1 March 2027: accreditation by 1 February 2027 is in time.
#guard accreditationInTime ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩
#guard !accreditationInTime ⟨2027, 2, 2⟩ ⟨2027, 3, 1⟩

def request : AccessRequest :=
  { providerState := .belgium, registeredEETS := true, compliesWithStatement := true }
#guard mustAccept request
#guard !mustAccept { request with compliesWithStatement := false }

-- Art. 6(5): EUR 18.40 charged against a national toll of EUR 18.40, then EUR 19.00.
#guard eetsTollLawful 1840 1840 && !eetsTollLawful 1900 1840
#guard mustAcceptOBE true true true false && !mustAcceptOBE true true true true
#guard !suspectedOfNonPayment true true && suspectedOfNonPayment false true

#guard remunerationLawful 500 500 []
#guard remunerationLawful 450 500 [.fixedChargesDeduction]
#guard !remunerationLawful 450 500 [.other]
#guard !remunerationLawful 450 500 []

#guard applicableClass 2 3 false == 3 && applicableClass 2 3 true == 2
-- Art. 8(3): list sent on 10 May 2026.
#guard providerLiableForToll (some ⟨2026, 5, 10⟩) ⟨2026, 5, 10⟩
#guard !providerLiableForToll (some ⟨2026, 5, 10⟩) ⟨2026, 5, 11⟩
#guard providerLiableForToll none ⟨2026, 5, 11⟩

/-! ## Conciliation, contact office, committee, pilots (Arts. 11, 12, 18, 19, 22) -/

#guard conciliationBodyRequired 1 && !singleContactOfficeRequired 1
#guard singleContactOfficeRequired 2
#guard completenessDeadline ⟨2026, 1, 31⟩ == ⟨2026, 2, 28⟩
#guard opinionDeadline ⟨2026, 1, 31⟩ == ⟨2026, 7, 31⟩
#guard committeeOpinionDeadline ⟨2026, 11, 30⟩ == ⟨2027, 2, 28⟩
#guard pilotDecisionDeadline ⟨2026, 3, 2⟩ == ⟨2026, 9, 2⟩
#guard pilotInitialPeriodOk 36 && !pilotInitialPeriodOk 37

/-! ## Cross-border exchange (Arts. 23 to 27, Annexes I and II) -/

-- A Dutch car fails to pay in Austria; the Austrian contact point searches the Dutch register.
def search : SearchRequest :=
  { viaNationalContactPoint := true, requester := .austria, registrationState := .netherlands,
    nonPaymentState := .austria, fullRegistrationNumber := true, hasReferenceDateTime := true,
    viaEucaris := true }
#guard searchLawful search
#guard !searchLawful { search with fullRegistrationNumber := false }
#guard !searchLawful { search with viaNationalContactPoint := false }
#guard !searchLawful { search with requester := .netherlands }

#guard ownerDataReturned .normal && !ownerDataReturned .stolenVehicleOrPlates

def letter : InfoLetter :=
  { nature := true, placeDateTime := true, lawInfringed := true, rightsStated := true,
    sanction := true, deviceUsed := true, deviceData := true }
#guard letter.complete
#guard !({ letter with deviceData := false }).complete
#guard ({ letter with deviceUsed := false, deviceData := false }).complete

-- Art. 24(3): Belgian registration document in Dutch.
#guard letterLanguageOk (some .nl) [.nl, .fr, .de] .nl
#guard !letterLanguageOk (some .nl) [.nl, .fr, .de] .fr
#guard letterLanguageOk none [.nl, .fr, .de] .fr
#guard !letterLanguageOk none [.nl, .fr, .de] .en

-- Annex II: letter dated Monday 2 November 2026; day 60 is Friday 1 January 2027, a holiday.
#guard replyFormDeadline [⟨2027, 1, 1⟩] ⟨2026, 11, 2⟩ == ⟨2027, 1, 4⟩

#guard mayTransferToLevyingEntity true true true true
#guard !mayTransferToLevyingEntity true true true false
#guard deletionDue (some ⟨2026, 8, 3⟩) ⟨2026, 7, 1⟩ 180 == ⟨2026, 8, 3⟩
#guard deletionDue none ⟨2026, 7, 1⟩ 180 == ⟨2026, 12, 28⟩
#guard Purpose.allowed .taxCompliance && !Purpose.allowed .other

end EuLaw.Transport.ElectronicTollingTests
