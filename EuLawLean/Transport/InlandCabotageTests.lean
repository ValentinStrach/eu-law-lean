import EuLawLean.Transport.InlandCabotage

/-! # Regulation 3921/91. Temporary inland navigation in another Member State. -/

namespace EuLaw.Transport.InlandCabotage.Tests

open EuLaw.Time

-- Arts. 1, 5 and 7. The source discrepancy matters during the transition.
#guard baseline .publication == ⟨1992, 1, 20⟩
#guard baseline .catalogue == ⟨1994, 1, 5⟩
#guard !directlyApplicable .publication ⟨1992, 1, 19⟩
#guard directlyApplicable .publication ⟨1992, 1, 20⟩
#guard !accessOpen .publication ⟨1992, 12, 31⟩
#guard accessOpen .publication ⟨1993, 1, 1⟩
#guard !accessOpen .catalogue ⟨1994, 1, 4⟩
#guard accessOpen .catalogue ⟨1994, 1, 5⟩
#guard !accessOpen .publication ⟨1994, 2, 29⟩
#guard !directlyApplicable .catalogue ⟨2026, 11, 31⟩

-- Art. 1. A Belgian undertaking carries goods within France without a French office.
private def carrier : ServiceFacts :=
  { host := .member .france, service := .goods, establishment := some (.member .belgium),
    internationalRights := [.goods] }

#guard carrier.carrierEligible
#guard !{ carrier with establishment := none }.nonResident
#guard !{ carrier with establishedInHost := true }.nonResident
#guard !{ carrier with establishment := some (.member .france) }.nonResident
#guard !{ carrier with forHireOrReward := false }.nonResident
#guard !{ carrier with lawfullyEstablished := false }.carrierEligible
#guard !{ carrier with temporary := false }.carrierEligible
#guard !{ carrier with service := .passengers }.carrierEligible
#guard { carrier with service := .passengers, internationalRights := [.passengers] }.carrierEligible
#guard { carrier with internationalRightRequired := false, internationalRights := [] }.carrierEligible

-- Art. 2(1)-(2). A co-owner has a Dutch domicile and Belgian nationality.
private def person : Owner := .individual (some (.member .netherlands)) (some (.member .belgium))
private def company (units : Nat) : Owner := .entity (some (.member .belgium)) units 100 true
private def exception : Derogation := ⟨true, true⟩

#guard ownershipMet {} [person]
#guard !ownershipMet {} []
#guard !ownershipMet {} [person, company 50]
#guard ownershipMet {} [person, company 51]
#guard ownershipMet exception [person, company 49]
#guard !ownershipMet ⟨true, false⟩ [company 49]
#guard !ownershipMet ⟨false, true⟩ [company 49]
#guard !ownershipMet exception [.entity (some (.member .belgium)) 45 100 false]
#guard !ownershipMet exception [.entity none 100 100 true]
#guard !ownershipMet exception [.individual none (some (.member .belgium))]
#guard !ownershipMet exception [.individual (some (.member .netherlands)) none]
#guard !ownershipMet exception [company 101]
#guard !ownershipMet exception [.entity (some (.member .belgium)) 0 0 true]

-- Art. 2(3). Registration takes precedence over the establishment of the owner.
private def registered : Register := .registered (.member .netherlands)
private def unregistered : Register := .unregistered (some (.member .belgium))
private def belgian : Proof := ⟨.national (.member .belgium), true, true, true⟩
private def dutch : Proof := ⟨.national (.member .netherlands), true, true, true⟩
private def rhine : Proof := ⟨.rhineMembership, true, true, true⟩

#guard evidenceMet registered dutch
#guard !evidenceMet registered belgian
#guard evidenceMet unregistered belgian
#guard !evidenceMet unregistered dutch
#guard !evidenceMet (.unregistered none) belgian
#guard !evidenceMet .foreignRegister belgian
#guard evidenceMet registered rhine
#guard evidenceMet unregistered rhine
#guard !evidenceMet registered { rhine with onBoard := false }
#guard !evidenceMet registered { rhine with produced := false }
#guard !evidenceMet registered { rhine with valid := false }
#guard !evidenceMet registered { rhine with document := .other }

-- Art. 3. No extra domestic technical condition can be imposed on the non-resident.
private def technical : HostRule := { field := .technical }
private def restriction : HostRule :=
  { field := .navigationAndPolice, restrictsServices := true, generalInterest := true }

#guard technical.applicable
#guard !{ technical with sameStandardAsInternationalVessels := false }.applicable
#guard !{ technical with displacedByUnionRule := true }.applicable
#guard !{ technical with sameConditionsAsNationals := false }.applicable
#guard restriction.applicable
#guard !{ restriction with generalInterest := false }.applicable
#guard !{ restriction with protectedAtHome := true }.applicable
#guard !{ restriction with lessRestrictiveMeans := true }.applicable
#guard hostField .ratesAndContracts false
#guard hostField .navigationTimeAndRest false
#guard hostField .vat false
#guard !hostField .other false
#guard adaptationDutyMet true true true true
#guard !adaptationDutyMet true false true true
#guard !adaptationDutyMet true true false true
#guard !adaptationDutyMet true true true false

-- Arts. 4 and 5. Historical options on the last day of the transitional period.
private def last : Date := ⟨1994, 12, 31⟩
private def firstTrip : ReturnJourney := ⟨true, true, 0⟩
private def secondTrip : ReturnJourney := ⟨true, true, 1⟩
private def thirdTrip : ReturnJourney := ⟨true, true, 2⟩
private def indirect : ReturnJourney := ⟨true, false, 0⟩

#guard tripAllowed last (.member .france) secondTrip true
#guard !tripAllowed last (.member .france) thirdTrip true
#guard tripAllowed last (.member .germany) firstTrip true
#guard !tripAllowed last (.member .germany) secondTrip true
#guard !tripAllowed last (.member .france) indirect true
#guard tripAllowed last (.member .france) {} true
#guard tripAllowed last (.member .netherlands) indirect true
#guard tripAllowed ordinaryFrom (.member .germany) indirect true
#guard !standstill true true
#guard standstill true false
#guard standstill false true
#guard tripAllowed last (.member .germany) secondTrip (standstill true true)
#guard excludedRoute last (.member .germany) .brandenburg .berlin
#guard excludedRoute last (.member .germany) .saxony .saxonyAnhalt
#guard excludedRoute last (.member .germany) .mecklenburgWesternPomerania .thuringia
#guard !excludedRoute last (.member .germany) .saxony .elsewhere
#guard !excludedRoute ordinaryFrom (.member .germany) .berlin .brandenburg

-- Arts. 1 to 6. The same vessel, including a Rhine-document substitution.
private def result (f : ServiceFacts) (owners : List Owner) (p : Proof) (j : ReturnJourney) :=
  assess .publication last f owners {} registered p .elsewhere .elsewhere j true

#guard result carrier [company 51] dutch secondTrip == .entitled
#guard result carrier [company 51] rhine secondTrip == .entitled
#guard result carrier [company 50] rhine secondTrip == .ownershipCondition
#guard result carrier [person] belgian secondTrip == .evidenceMissing
#guard result carrier [person] rhine thirdTrip == .returnLimit
#guard result { carrier with establishment := none } [person] rhine firstTrip == .outside
#guard result { carrier with temporary := false } [person] rhine firstTrip == .carrierCondition
#guard assess .catalogue last { carrier with host := .member .germany } [person] {}
  registered rhine .brandenburg .berlin firstTrip true == .outside
#guard assess .catalogue ordinaryFrom { carrier with host := .member .germany } [person] {}
  registered rhine .brandenburg .berlin thirdTrip true == .entitled
#guard accessPreserved .outside true
#guard !accessPreserved .outside false
#guard accessPreserved .entitled false

-- Art. 7. Adoption and communication are cumulative.
#guard implementationDutyMet true true
#guard !implementationDutyMet false true
#guard !implementationDutyMet true false

end EuLaw.Transport.InlandCabotage.Tests
