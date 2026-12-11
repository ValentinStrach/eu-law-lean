import EuLawLean.Postal.PostalServices

/-!
# Directive 97/67/EC: tests

Worked cases for `PostalServices.lean`. The cases are invented; weights are in grams and
amounts in cents.
-/

namespace EuLaw.Postal.PostalServicesTests

open EuLaw.Time EuLaw.Postal.PostalServices

/-! ## Art. 3(3): frequency -/

-- Five working days, one clearance, one home delivery: compliant.
def weekdays : ServiceSchedule := { workingDaysPerWeek := 5, clearancesPerDay := 1, deliveriesPerDay := 1 }
#guard weekdays.compliant

-- Delivery every other day (three days a week) on the mainland: not compliant.
def everyOtherDay : ServiceSchedule := { weekdays with workingDaysPerWeek := 3 }
#guard !everyOtherDay.compliant

-- Three days a week on a small island (exceptional geography), communicated: compliant.
def island : ServiceSchedule := { everyOtherDay with exception := .exceptionalGeography, communicated := true }
#guard island.compliant

-- The same exception, not communicated to the Commission and the other NRAs: not compliant.
def islandSilent : ServiceSchedule := { island with communicated := false }
#guard !islandSilent.compliant

-- NRA derogation: delivery to a cluster box (appropriate installation), communicated.
def clusterBox : ServiceSchedule := { weekdays with delivery := .appropriateInstallation, communicated := true }
#guard clusterBox.compliant

-- The delivery derogation does not allow fewer than five days.
def clusterBoxThreeDays : ServiceSchedule := { clusterBox with workingDaysPerWeek := 3 }
#guard !clusterBoxThreeDays.compliant

-- No delivery at all: not compliant even with six days.
def noDelivery : ServiceSchedule := { weekdays with workingDaysPerWeek := 6, deliveriesPerDay := 0 }
#guard !noDelivery.compliant

/-! ## Arts. 3(4) and 3(5): weights -/

def letter : PostalItem := { kind := .correspondence, grams := 50 }
def heavyCatalogue : PostalItem := { kind := .catalogue, grams := 2500 }
def parcel12kg : PostalItem := { kind := .parcel, grams := 12000 }
def parcel2kg : PostalItem := { kind := .parcel, grams := 2000, registered := true }
def parcelFromBE18kg : PostalItem := { kind := .parcel, grams := 18000, origin := some .BE }
def parcelFromBE25kg : PostalItem := { kind := .parcel, grams := 25000, origin := some .BE }

#guard withinUniversalService parcelLimitGrams letter
#guard !withinUniversalService parcelLimitGrams heavyCatalogue
-- A 12 kg parcel is outside the 10 kg minimum but inside a 15 kg national limit.
#guard !withinUniversalService parcelLimitGrams parcel12kg
#guard withinUniversalService 15000 parcel12kg
#guard validParcelLimit 15000
#guard validParcelLimit 10000 && validParcelLimit 20000
#guard !validParcelLimit 25000 && !validParcelLimit 5000
-- A registered 2 kg parcel: within the universal service, registered service included.
#guard includesSpecialService parcelLimitGrams parcel2kg
-- An 18 kg parcel from Belgium must be delivered in France even with a 10 kg national limit.
#guard mustDeliverIncoming .FR parcelFromBE18kg
#guard !withinUniversalService parcelLimitGrams parcelFromBE18kg
-- Above 20 kg there is no duty; a domestic parcel is not "received from another Member State".
#guard !mustDeliverIncoming .FR parcelFromBE25kg
#guard !mustDeliverIncoming .BE parcelFromBE18kg
#guard !mustDeliverIncoming .FR parcel12kg
-- Art. 2(7): books are postal items but not correspondence.
#guard !ItemKind.book.isCorrespondence && ItemKind.correspondence.isCorrespondence

/-! ## Art. 4: designation -/

def northUSP : Designation := { regions := [1, 2], notifiedToCommission := true, transparentNonDiscriminatoryProportionate := true, obligationsPublished := true, periodicReview := true }
def southUSP : Designation := { northUSP with regions := [3] }
#guard designationsLawful [1, 2, 3] [northUSP, southUSP]
-- Region 3 left uncovered.
#guard !designationsLawful [1, 2, 3] [northUSP]
-- Designation not notified to the Commission.
def southUnnotified : Designation := { southUSP with notifiedToCommission := false }
#guard !designationsLawful [1, 2, 3] [northUSP, southUnnotified]

/-! ## Art. 7(1) and Directive 2008/6: reserved areas -/

-- Germany: no postponement possible, reserved area ended with 31 December 2010.
#guard reservedAreaPermitted .DE none ⟨2010, 12, 31⟩
#guard !reservedAreaPermitted .DE none ⟨2011, 1, 1⟩
#guard !reservedAreaPermitted .DE (some ⟨2008, 6, 1⟩) ⟨2011, 6, 1⟩
-- Poland notified in time: reserved area until 31 December 2012.
#guard reservedAreaPermitted .PL (some ⟨2008, 8, 20⟩) ⟨2012, 12, 31⟩
#guard !reservedAreaPermitted .PL (some ⟨2008, 8, 20⟩) ⟨2013, 1, 1⟩
-- A listed Member State that notified late (after 27 August 2008) gets no postponement.
#guard !reservedAreaPermitted .PL (some ⟨2008, 9, 1⟩) ⟨2011, 6, 1⟩
-- No reserved area anywhere in 2026.
#guard !reservedAreaPermitted .LU (some ⟨2008, 8, 1⟩) ⟨2026, 12, 11⟩
-- Reciprocity refusal window, Directive 2008/6 Art. 3(3).
#guard reciprocityRefusalPermitted ⟨2011, 3, 1⟩ true
#guard !reciprocityRefusalPermitted ⟨2013, 3, 1⟩ true
#guard !reciprocityRefusalPermitted ⟨2011, 3, 1⟩ false

/-! ## Art. 7(3) and Annex I: net cost -/

-- EUR 300 million with the obligations, EUR 250 million without, EUR 20 million benefits.
def nc : NetCostInputs := { costWithUSO := 30000000000, costWithoutUSO := 25000000000, benefits := 2000000000 }
#guard nc.netCost == 3000000000
#guard compensationLawful nc true .publicFunds true
#guard compensationLawful nc true (.sharing true true) true
-- Fund administered by a body that is not independent.
#guard !compensationLawful nc true (.sharing true false) true
-- Positive net cost, but no unfair financial burden: no compensation.
#guard !compensationLawful nc false .publicFunds true
-- Benefits exceed the cost difference: net cost zero.
def ncNone : NetCostInputs := { nc with benefits := 6000000000 }
#guard ncNone.netCost == 0
#guard !compensationLawful ncNone true .publicFunds true

/-! ## Art. 9: authorisations -/

def parcelCompetitor : AuthorisationGrant := { form := .general, withinUniversalScope := false, designatedUSP := false, imposesUSO := false, imposesFundContribution := false, limitedInNumber := false, duplicatesGeneralLaw := false, excessiveTechnicalConditions := false, proceduralPrinciples := true }
#guard parcelCompetitor.lawful
-- An individual licence for services outside the universal service.
def licenceOutside : AuthorisationGrant := { parcelCompetitor with form := .individualLicence }
#guard !licenceOutside.lawful
-- Within the universal service, an individual licence with a fund contribution: lawful.
def letterEntrant : AuthorisationGrant := { parcelCompetitor with form := .individualLicence, withinUniversalScope := true, imposesFundContribution := true }
#guard letterEntrant.lawful
-- Universal service obligations imposed on a non-designated provider.
def entrantWithUSO : AuthorisationGrant := { letterEntrant with imposesUSO := true }
#guard !entrantWithUSO.lawful
-- Licences limited in number for a competitor.
def capped : AuthorisationGrant := { letterEntrant with limitedInNumber := true }
#guard !capped.lawful
-- The designated provider may carry universal service obligations.
def incumbent : AuthorisationGrant := { letterEntrant with designatedUSP := true, imposesUSO := true, imposesFundContribution := false }
#guard incumbent.lawful
-- Alternative reading of Art. 9(2): obligations on a competitor are allowed, cumulation is not.
def entrantUSOOnly : AuthorisationGrant := { entrantWithUSO with imposesFundContribution := false }
#guard entrantUSOOnly.lawfulAlt && !entrantUSOOnly.lawful
-- entrantWithUSO also pays into the fund: barred on both readings.
#guard !entrantWithUSO.lawfulAlt

/-! ## Art. 12: tariffs and C-340/13 bpost -/

def stamp : Tariff := { affordable := true, costOriented := true, transparent := true, nonDiscriminatory := true, uniform := true, publicInterest := true }
#guard stamp.compliant
def uniformNoReason : Tariff := { stamp with publicInterest := false }
#guard !uniformNoReason.compliant
-- bpost: quantity discount per sender, not aggregated for consolidators, is compatible.
def perSenderDiscount : SpecialTariff := { basis := .perSender, equalBetweenThirdPartiesAndUSP := true, availableToSimilarUsers := true, transparentConditions := true }
#guard perSenderDiscount.compliant
def notOfferedToSMEs : SpecialTariff := { perSenderDiscount with availableToSimilarUsers := false }
#guard !notOfferedToSMEs.compliant

/-! ## Arts. 16 to 18 and Annex II: quality -/

def goodFlow : FlowResult := { withinD3 := 9100, withinD5 := 9850, total := 10000 }
def slowFlow : FlowResult := { withinD3 := 8000, withinD5 := 9600, total := 10000 }
#guard goodFlow.meetsAnnexII
#guard !slowFlow.meetsAnnexII
-- 85.0 % and 97.0 % exactly.
def exactFlow : FlowResult := { withinD3 := 1700, withinD5 := 1940, total := 2000 }
#guard exactFlow.meetsAnnexII
-- 84.95 %: one item short.
def justShort : FlowResult := { withinD3 := 1699, withinD5 := 1940, total := 2000 }
#guard !justShort.meetsAnnexII
-- Aggregate good, Malta to Finland slow: not met unless the NRA exempted that flow.
#guard !standardsMet goodFlow [((.DE, .FR), goodFlow), ((.MT, .FI), slowFlow)] []
#guard standardsMet goodFlow [((.DE, .FR), goodFlow), ((.MT, .FI), slowFlow)] [(.MT, .FI)]
-- An exemption does not save a failing aggregate.
#guard !standardsMet slowFlow [((.MT, .FI), slowFlow)] [(.MT, .FI)]
-- Art. 16: yearly monitoring by an independent body with a published report.
def yearly : Monitoring := { externalIndependentBody := true, intervalMonths := 12, reportPublished := true }
#guard yearly.compliant
def biennial : Monitoring := { yearly with intervalMonths := 24 }
#guard !biennial.compliant
def inHouse : Monitoring := { yearly with externalIndependentBody := false }
#guard !inHouse.compliant
#guard nationalStandardsCompliant true true && !nationalStandardsCompliant true false

/-! ## Art. 19: complaints -/

def lostParcel : Complaint := { procedureAvailable := true, providerInUniversalScope := true, satisfactorilyResolved := false }
#guard lostParcel.mayReferToAuthority
def resolved : Complaint := { lostParcel with satisfactorilyResolved := true }
#guard !resolved.mayReferToAuthority
def courier : Complaint := { lostParcel with providerInUniversalScope := false }
#guard !courier.mayReferToAuthority
#guard courier.providerCompliant

/-! ## Art. 22: NRA -/

def ministryRegulator : NRA := { legallySeparate := true, operationallyIndependent := true, stateOwnsOperator := true, structuralSeparation := false, independentAppealBody := true }
#guard !ministryRegulator.compliant
def separateRegulator : NRA := { ministryRegulator with structuralSeparation := true }
#guard separateRegulator.compliant
#guard decisionInEffectPendingAppeal false
#guard !decisionInEffectPendingAppeal true

end EuLaw.Postal.PostalServicesTests
