import EuLawLean.Transport.RegistrationDocuments

/-!
# Directive 1999/37/EC: concrete cases

Vehicles, applicants and dates are invented illustrations; holidays are given explicitly.
-/

namespace EuLaw.Transport.RegistrationDocumentsTests

open EuLaw.Time EuLaw.Institutions EuLaw.Transport.RegistrationDocuments

/-! ## Arts. 7, 8 and 10: dates -/

#guard entryIntoForce == ⟨1999, 6, 1⟩
#guard transpositionDeadline == ⟨2004, 6, 1⟩
#guard delegationPeriodEnd 0 == ⟨2019, 5, 19⟩
#guard delegationPeriodEnd 1 == ⟨2024, 5, 19⟩
-- Art. 7(5): a delegated act notified on Friday 16 October 2026.
#guard objectionPeriodEnd [] ⟨2026, 10, 16⟩ false == ⟨2026, 12, 16⟩
#guard objectionPeriodEnd [] ⟨2026, 10, 16⟩ true == ⟨2027, 2, 16⟩

/-! ## Annexes I and II: codes and format -/

/-- A petrol passenger car (M1) with type-approval number and known power. -/
def car : VehicleContext := {}

/-- A motorcycle. -/
def motorbike : VehicleContext := { motorcycle := true }

/-- A city bus with standing places. -/
def bus : VehicleContext := { standingPlaces := true }

#guard requiredPartI car false .F1 && !requiredPartI car false .Q
#guard !requiredPartI motorbike false .F1 && requiredPartI motorbike false .Q
#guard requiredPartI bus false .S2 && !requiredPartI car false .S2
#guard requiredPartI car false .C4 && !requiredPartI car true .C4
#guard !requiredPartI car false .J && optionalPartI .J
#guard requiredPartII car .K && !requiredPartII { car with typeApprovalNumberAvailable := false } .K
#guard Code.label .V10 == "V.10" && Code.label .D1 == "D.1"
#guard categoryLabel .M1 == "M1"
#guard distinguishingMark .estonia == "EST" && distinguishingMark .slovenia == "SLO"
#guard (allStates.map distinguishingMark).length == 27
#guard paperSecure [.watermark, .graphics]
#guard !paperSecure [.watermark, .watermark]
#guard paperSizeOk 210 297 && paperSizeOk 297 210 && !paperSizeOk 220 300
#guard Parts.issued .two == [.partI, .partII]

/-! ## Art. 4: recognition -/

/-- Part I codes printed by a Member State for a car, with the owner not shown. -/
def carPartI : List Code :=
  [.A, .B, .C1, .C4, .D1, .D2, .D3, .E, .F1, .G, .I, .J, .K, .P1, .P2, .P3, .S1, .V7, .V9, .X]

/-- A two-part German certificate, Part I on paper, Part II on paper. -/
def germanCert : Certificate :=
  { issuer := .germany, parts := .two, partICodes := carPartI,
    partIICodes := [.A, .B, .D1, .D2, .D3, .E, .K, .C2] }

/-- A single-part French certificate, Part I as smart card. -/
def frenchCert : Certificate :=
  { issuer := .france, parts := .single, formatPartI := .smartCard, partICodes := carPartI }

/-- A certificate omitting the VIN (E) and the make (D.1). -/
def defectiveCert : Certificate :=
  { issuer := .lithuania, parts := .single,
    partICodes := [.A, .B, .C1, .C4, .D2, .D3, .F1, .G, .I, .K, .P1, .P2, .P3, .S1] }

/-- A temporary German document. -/
def temporaryCert : Certificate := { germanCert with temporary := true, partIICodes := [] }

/-- The findings in C-326/17: data do not match and the vehicle cannot be identified. -/
def badFindings : Findings := { dataMatchVehicle := false, identifiesVehicle := false }

#guard germanCert.underDirective car
#guard frenchCert.underDirective car
#guard !defectiveCert.underDirective car
#guard recognition car germanCert {} .france == .required
#guard recognition car germanCert badFindings .france == .required
#guard recognition car germanCert {} .germany == .notApplicable
#guard recognition car temporaryCert {} .austria == .notCovered
-- C-326/17, point 2: all three findings together.
#guard recognition car defectiveCert badFindings .belgium == .mayRefuse
-- Missing data alone do not allow refusal.
#guard recognition car defectiveCert {} .belgium == .required
#guard allStates.all fun s => s == .germany || recognition car germanCert badFindings s == .required
-- C-150/11, point 1.
#guard !({ systematicCertificateOfConformity := true } : HostPractice).compatibleWithArt4
#guard ({} : HostPractice).compatibleWithArt4

/-! ## Art. 5(2): re-registration -/

/-- A German car re-registered in France with both parts. -/
def appFull : Application :=
  { certificate := germanCert, host := .france, partISubmitted := true, partIISubmitted := true }

/-- Part II lost, no confirmation from Germany. -/
def appNoPartII : Application := { appFull with partIISubmitted := false }

/-- Part II lost, exceptional case confirmed electronically by Germany. -/
def appConfirmed : Application :=
  { appNoPartII with exceptionalCase := true, previousStateConfirmation := true }

/-- A French single-part certificate presented in Italy. -/
def appFrench : Application :=
  { certificate := frenchCert, host := .italy, partISubmitted := true }

#guard decideApplication car {} appFull == .documentsComplete
#guard decideApplication car {} appNoPartII == .partIIMissing
#guard decideApplication car {} appConfirmed == .exceptionalDiscretion
#guard decideApplication car {} appFrench == .documentsComplete
#guard decideApplication car {} { appFull with partISubmitted := false } == .partIMissing
#guard decideApplication car {} { appFull with host := .germany } == .notCrossBorder
#guard withdrawnParts appFull == [.partI, .partII]
#guard withdrawnParts appFrench == [.partI]

-- Withdrawal on Tuesday 30 June 2026: 30 August 2026 is a Sunday, moved to Monday 31 August.
#guard informDeadline [] ⟨2026, 6, 30⟩ == ⟨2026, 8, 31⟩
#guard minimumKeepingEnd ⟨2026, 6, 30⟩ == ⟨2026, 12, 30⟩
#guard returnRequestDeadline [] ⟨2026, 6, 30⟩ == ⟨2026, 12, 30⟩
-- Withdrawal on 31 December 2026: 28 February 2027 is a Sunday.
#guard informDeadline [] ⟨2026, 12, 31⟩ == ⟨2027, 3, 1⟩
-- Withdrawal on 25 October 2026: Christmas Day 2026 is a Friday holiday.
#guard informDeadline [⟨2026, 12, 25⟩] ⟨2026, 10, 25⟩ == ⟨2026, 12, 28⟩
#guard (duties [] appFull ⟨2026, 6, 30⟩).inform == .germany
#guard (duties [] appFull ⟨2026, 6, 30⟩).informBy == ⟨2026, 8, 31⟩

/-! ## Art. 5(1), 5(3), 3a and 9 -/

#guard roadworthinessRecognised true false && !roadworthinessRecognised true true
#guard run .registered [.roadworthinessSuspension] == .suspended
#guard run .registered [.roadworthinessSuspension, .passedTest] == .registered
#guard run .registered [.roadworthinessSuspension, .endOfLife, .passedTest] == .cancelled
#guard mayTravelToTest .suspended true && !mayTravelToTest .registered true
#guard !authorisedInTraffic (run .registered [.roadworthinessSuspension])
#guard stateToConsult .germany .france == some .germany
#guard stateToConsult .france .france == none

/-! ## Art. 3(4): electronic record -/

/-- J, V.7 and V.9 are available for the car. -/
def allAvailable : Code → Bool := fun _ => true

/-- A complete record of the German car with a passed test valid until June 2028. -/
def carRecord : ElectronicRecord :=
  { codes := carPartI, lastTestPassed := some true, testValidUntil := some ⟨2028, 6, 30⟩ }

#guard carRecord.complete car false allAvailable true
#guard !({ carRecord with testValidUntil := none } : ElectronicRecord).complete car false allAvailable true
#guard !({ carRecord with codes := [.A, .B] } : ElectronicRecord).complete car false allAvailable false

end EuLaw.Transport.RegistrationDocumentsTests
