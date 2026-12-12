import EuLawLean.Social.WorkersFreeMovement

/-!
# Tests: Directive 2014/54/EU, enforcing the rights of workers moving within the Union

Concrete cases checked at build time. The people, bodies and national choices are invented
illustrations, not the law of any Member State.
-/

namespace EuLaw.Social.WorkersFreeMovementTests

open EuLaw.Time
open EuLaw.Social.WorkersFreeMovement
open EuLaw.Institutions (MemberState)

-- Workers (Art. 1): a Polish national working in Belgium, a Belgian in Belgium, a third-country
-- national in Belgium, and a French frontier worker employed in Luxembourg.
def polishInBelgium : Worker := ⟨.memberState .poland, .belgium⟩
def belgianInBelgium : Worker := ⟨.memberState .belgium, .belgium⟩
def thirdCountryInBelgium : Worker := ⟨.thirdCountry, .belgium⟩
def frenchFrontier : Worker := ⟨.memberState .france, .luxembourg⟩

-- Relatives (Art. 1, recital 1, Art. 2(2) of Directive 2004/38).
def spouse : EuLaw.Citizenship.FamilyMembers.Person := { relation := .spouse }
def stepchild23Supported : EuLaw.Citizenship.FamilyMembers.Person :=
  { relation := .partnerDescendant, age := 23, dependent := true }
def stepchild23NotSupported : EuLaw.Citizenship.FamilyMembers.Person :=
  { relation := .partnerDescendant, age := 23 }
def brother : EuLaw.Citizenship.FamilyMembers.Person := { relation := .otherRelative }

-- Art. 1: beneficiaries.
#guard (Person.unionWorker polishInBelgium).isBeneficiary
#guard !(Person.unionWorker belgianInBelgium).isBeneficiary
#guard !(Person.unionWorker thirdCountryInBelgium).isBeneficiary
#guard (Person.relative polishInBelgium spouse).isBeneficiary
#guard !(Person.relative thirdCountryInBelgium spouse).isBeneficiary
-- Depesme (C-401/15): the supported child of a frontier worker's spouse is covered.
#guard (Person.relative frenchFrontier stepchild23Supported).isBeneficiary
#guard !(Person.relative frenchFrontier stepchild23NotSupported).isBeneficiary
#guard !(Person.relative polishInBelgium brother).isBeneficiary

-- Art. 2: matters and the Regulation 492/2011 articles.
#guard allMatters.length == 8
#guard Matter.employmentOffices.regArticles == [5]
#guard Matter.childrenEducation.regArticles == [10]
#guard Matter.ofDomain .taxAdvantage == .socialAndTaxAdvantages
#guard Matter.ofDomain .dismissal == .conditionsOfEmployment

-- Art. 3(1) and (5): a dismissed Polish worker, complaint about pay, relationship ended.
def payComplaint : Complaint :=
  { person := .unionWorker polishInBelgium, matter := some .conditionsOfEmployment,
    grievance := .unequalTreatment, relationshipEnded := true }
def threeMonths : TimeLimit := { days := 90 }
def dismissal : Date := ⟨2026, 3, 2⟩
def noPrior : PriorRecourse := {}
def conciliationPending : PriorRecourse := { required := true, completed := false }
def conciliationDone : PriorRecourse := { required := true, completed := true }

#guard threeMonths.lastDay dismissal == ⟨2026, 5, 31⟩
#guard judicialProcedureAvailable payComplaint noPrior threeMonths dismissal ⟨2026, 5, 31⟩
#guard !judicialProcedureAvailable payComplaint noPrior threeMonths dismissal ⟨2026, 6, 1⟩
#guard !judicialProcedureAvailable payComplaint conciliationPending threeMonths dismissal ⟨2026, 4, 1⟩
#guard judicialProcedureAvailable payComplaint conciliationDone threeMonths dismissal ⟨2026, 4, 1⟩
-- Outside Art. 2: no procedure under the Directive.
#guard !judicialProcedureAvailable { payComplaint with matter := none } noPrior threeMonths dismissal ⟨2026, 4, 1⟩
-- A Belgian who never moved cannot rely on the Directive.
#guard !judicialProcedureAvailable { payComplaint with person := .unionWorker belgianInBelgium } noPrior threeMonths dismissal ⟨2026, 4, 1⟩

-- Art. 3(2) and (3): a trade union with a legitimate interest.
#guard art3_2Standing true true .onBehalf
#guard !art3_2Standing true false .inSupport
#guard !art3_2Standing false true .onBehalf
#guard entityMayAct true false true .onBehalf

-- Art. 3(6): victimisation of a worker who complained.
#guard victimisationProhibited (.unionWorker polishInBelgium) true true
#guard !victimisationProhibited (.unionWorker polishInBelgium) true false

-- Art. 3(5): a 15-day limit judged excessively difficult.
def remediesShort : Remedies := ⟨true, true, true, ⟨15, true⟩, true⟩
#guard !remediesShort.compliant
#guard exampleMeasures.remedies.compliant

-- Art. 4: one body with all competences, then a split without coordination.
def singleBody : Bodies := exampleMeasures.bodies
def splitBodies : Bodies :=
  { singleBody with bodies := [⟨[.assistance, .contactPoint], false⟩, ⟨[.surveys, .reports, .information], true⟩] }
def missingContact : Bodies :=
  { singleBody with bodies := [⟨[.assistance, .surveys, .reports, .information], false⟩] }
#guard singleBody.compliant
#guard !splitBodies.compliant
#guard ({ splitBodies with coordinated := true }).compliant
#guard !missingContact.compliant
#guard !({ singleBody with contactPointsCommunicated := false }).compliant

-- Art. 7(2): a student moving under Directive 2004/38 (not a worker).
#guard !bodiesMayHandle singleBody false true
#guard bodiesMayHandle { singleBody with extendedToAllCitizens := true } false true

-- Art. 4(2), second subparagraph: fees in cents.
#guard assistanceFee true true 20000 == 0
#guard assistanceFee true false 20000 == 20000
#guard assistanceFee false true 20000 == 20000

-- Art. 6(2): languages.
def infoEnglishOnly : Information := ⟨[.en, .en], true, true, true, true, true, true⟩
def infoTwo : Information := ⟨[.de, .pl], true, true, true, true, true, false⟩
#guard !infoEnglishOnly.compliant
#guard infoTwo.compliant
#guard !({ infoTwo with upToDate := false }).compliant

-- Art. 7(3): non-regression.
#guard !reductionPermitted true true true
#guard reductionPermitted false true true
#guard !reductionPermitted false true false

-- Arts. 8 to 10: dates.
#guard entryIntoForceDate == ⟨2014, 5, 20⟩
def onTime : Transposition := ⟨some ⟨2016, 5, 21⟩, true, true, true⟩
def late : Transposition := ⟨some ⟨2017, 1, 1⟩, true, true, true⟩
def never : Transposition := ⟨none, false, false, false⟩
#guard onTime.timely
#guard onTime.compliant
#guard !late.timely
#guard !late.inBreachOn ⟨2016, 5, 21⟩
#guard late.inBreachOn ⟨2016, 5, 22⟩
#guard !late.inBreachOn ⟨2017, 1, 1⟩
#guard never.inBreachOn ⟨2026, 12, 11⟩
#guard !({ onTime with reference := false }).compliant

end EuLaw.Social.WorkersFreeMovementTests
