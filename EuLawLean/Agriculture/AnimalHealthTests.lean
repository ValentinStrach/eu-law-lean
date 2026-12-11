import EuLawLean.Agriculture.AnimalHealth

/-!
# Tests for the Animal Health Law, Regulation (EU) 2016/429

Realistic cases for listing and categories (Arts. 5 and 9), notification (Arts. 18 to 20),
the category (a) response (Arts. 53 to 55, 61), disease-free status (Arts. 36, 37, 41, 42),
registration and approval of establishments (Arts. 84 to 101) and repeals (Arts. 270 to 272,
277, 283). Categories are inputs standing for the Art. 9(2) implementing act.
-/

namespace EuLaw.Agriculture.AnimalHealth.Tests

open EuLaw.Time
open EuLaw.Agriculture.AnimalHealth

/-! ## Arts. 5 and 9 -/

-- A category (a) + (d) + (e) disease (an assignment assumed for the test; the Art. 9(2) act was not read).
def catADE : Categories := ⟨true, false, false, true, true⟩
-- A category (b) + (d) + (e) disease (an assignment assumed for the test; the Art. 9(2) act was not read).
def catBDE : Categories := ⟨false, true, false, true, true⟩
-- A category (c) + (d) + (e) disease (an assignment assumed for the test; the Art. 9(2) act was not read).
def catCDE : Categories := ⟨false, false, true, true, true⟩
-- A category (e) only disease (an assignment assumed for the test; the Art. 9(2) act was not read).
def catEOnly : Categories := ⟨false, false, false, false, true⟩
-- A category (d) + (e) disease (an assignment assumed for the test; the Art. 9(2) act was not read).
def catDE : Categories := ⟨false, false, false, true, true⟩

#guard listedDiseases.length == 63
#guard listedDiseases.contains .africanSwineFever
#guard listedDiseases.contains (.annexII .westNileFever)
-- Art. 5(2): the Art. 5(1)(a) diseases are not amendable by delegated act.
#guard Disease.africanSwineFever.amendableByDelegatedAct == false
#guard (Disease.annexII .qFever).amendableByDelegatedAct == true

-- Art. 5(3): a fully assessed transmissible disease with a significant economic impact.
def goodCriteria : ListingCriteria := ⟨true, true, true, true, true, true, false, false, true, false, false⟩
def noDiagnostics : ListingCriteria := { goodCriteria with diagnosticTools := false }
#guard goodCriteria.met == true
#guard noDiagnostics.met == false
-- Art. 5(4): an Annex II disease without diagnostic tools must be removed.
#guard mustBeRemoved (.annexII .surra) noDiagnostics == true
#guard mustBeRemoved .footAndMouth noDiagnostics == false

-- Art. 9(1)(a): control measures of Arts. 53 to 71 only for category (a).
#guard applies catADE false true .catAControl == true
#guard applies catBDE false true .catAControl == false
-- Art. 9(1)(a): point (b) applies as appropriate.
#guard applies catADE true false .compulsoryEradication == true
#guard applies catADE false false .compulsoryEradication == false
-- Art. 9(1)(b) and (c): compulsory against optional eradication.
#guard applies catBDE false false .compulsoryEradication == true
#guard applies catCDE false false .optionalEradication == true
#guard applies catCDE false false .compulsoryEradication == false
-- Art. 9(1)(d): a category (e) only disease, movements only if they mitigate the risk.
#guard applies catEOnly false false .movements == false
#guard applies catEOnly false true .movements == true

/-! ## Arts. 18 to 20 -/

#guard operatorNotice catADE false false == .immediately
#guard operatorNotice catBDE false false == .asSoonAsPracticable
#guard operatorNotice catEOnly false false == .asSoonAsPracticable
#guard operatorNotice ⟨false, false, false, true, false⟩ false false == .notRequired
-- Art. 18(1)(c) and (2): unexplained mortality on a pig farm.
#guard abnormalMortalityNotice true false == some .veterinarian
#guard abnormalMortalityNotice true true == some .competentAuthority
#guard abnormalMortalityNotice false true == none
-- Arts. 19(1) and 20(1)(a): immediate notification for profile-listed diseases, else reporting.
#guard unionImmediateNotification catADE false false true == true
#guard unionReporting catDE false false false == true
#guard unionImmediateNotification catDE false false false == false
-- Art. 19(2): a notification missing the diagnostic methods is incomplete.
def fullNote : OutbreakNotification := ⟨true, true, true, true, true, true, true, true⟩
def noMethods : OutbreakNotification := { fullNote with diagnosticMethods := false }
#guard fullNote.complete == true
#guard noMethods.complete == false

/-! ## Art. 31 -/

#guard programme catBDE false false == .compulsory
#guard programme catCDE false false == .optional
#guard programme catBDE false true == .none
#guard programme catADE true false == .compulsory

/-! ## Arts. 53 to 55 and 61 -/

-- Suspected African swine fever on a pig farm.
#guard catADuties catADE true .suspicion == [.operatorNotifiesImmediately, .operatorControlMeasures, .investigationWithoutDelay, .preliminaryMeasures, .epidemiologicalEnquiry]
-- Wild boar found dead: only the Art. 18(1)(a) notification in this model.
#guard catADuties catADE false .suspicion == [.operatorNotifiesImmediately]
#guard catADuties catADE true .outbreak == [.operatorNotifiesImmediately, .immediateControlMeasures]
#guard catADuties catBDE true .outbreak == []
-- Art. 61(1): stamping out plus cleaning complies; an empty response does not.
#guard art61Complies [.killingAndDisposal, .cleaningDisinfection] == true
#guard art61Complies [] == false
#guard Art61Measure.killingAndDisposal.killingActivity == some .depopulation
-- Art. 61(3): no repopulation before the period has elapsed.
#guard mayRepopulate true false == false
#guard mayRepopulate true true == true

/-! ## Arts. 36 to 42 -/

-- A Member State with historical and surveillance data for a category (b) disease.
def historical : Art36Application := ⟨false, false, false, false, false, true, true⟩
-- A vector-borne disease without vectors present.
def vectorFree : Art36Application := ⟨false, false, true, true, false, false, true⟩
-- The same absence of vectors for a disease not only vector-borne.
def notVectorOnly : Art36Application := { vectorFree with vectorOnly := false }
#guard eligible36_1 catBDE historical == true
#guard eligible36_1 catCDE vectorFree == true
#guard eligible36_1 catCDE notVectorOnly == false
-- Art. 36(1): no evidence, no approval.
#guard eligible36_1 catBDE { historical with evidence := false } == false
-- Art. 36(3): non-vaccination status for a category (a) disease needs the cost test.
#guard eligible36_3 catADE historical true == true
#guard eligible36_3 catADE historical false == false
#guard eligible36_1 catADE historical == false
-- Art. 37: a poultry compartment for a category (a) disease.
def poultryCompartment : CompartmentApplication := ⟨true, true, true, false, true⟩
def noBiosecurity : CompartmentApplication := { poultryCompartment with singleBiosecurity := false }
#guard compartmentEligible catADE poultryCompartment historical == true
#guard compartmentEligible catADE noBiosecurity historical == false
#guard compartmentEligible catEOnly poultryCompartment historical == false
-- Art. 41: surveillance stopped.
def maintained : Maintenance := ⟨true, true, true, true⟩
def noSurveillance : Maintenance := { maintained with surveillance := false }
#guard maintained.ok == true
#guard mustInformCommission41 noSurveillance == true
-- Art. 42.
#guard statusOutcome .noBreach == .measuresLifted
#guard statusOutcome .significantLikelihood == .withdrawalByCommission
#guard statusOutcome .insignificantNoAssurances == .measuresRemain

/-! ## Arts. 84 to 101 -/

#guard requiresRegistration .other false == true
#guard requiresRegistration .other true == false
#guard requiresRegistration .hatcheryIntraUnion false == false
-- Art. 95: a confined establishment registers; approval governs its movements.
#guard requiresRegistration .confined false == true
#guard confinedMovementsAllowed .refused == false
#guard confinedMovementsAllowed .full == true
#guard transporterRegistration true true false == true
#guard transporterRegistration true false false == false
#guard assemblyOperatorRegistration true false == true
-- Art. 97(1): a hatchery meeting every condition; one lacking trained personnel.
def allMet : Art97 := ⟨true, true, true, true, true, true, true⟩
def untrained : Art97 := { allMet with trainedPersonnel := false }
#guard art99Decision allMet true false == .full
#guard art99Decision untrained true true == .conditional
#guard art99Decision untrained true false == .refused
#guard art99Decision allMet false true == .refused
#guard mayCommence .hatcheryIntraUnion false false .conditional == true
#guard mayCommence .hatcheryIntraUnion true false .refused == false
#guard mayCommence .other true false .refused == true
-- Art. 99(5): conditional approval granted on 15 January 2025.
def granted : Date := ⟨2025, 1, 15⟩
#guard checkWindow granted false == ⟨2025, 4, 15⟩
#guard conditionalCap granted == ⟨2025, 7, 15⟩
#guard art99_5 granted ⟨2025, 4, 10⟩ false true false == .full
#guard art99_5 granted ⟨2025, 4, 10⟩ false false true == .prolonged
#guard art99_5 granted ⟨2025, 4, 10⟩ false false false == .lapse
-- A check after three months without prolongation does not count.
#guard art99_5 granted ⟨2025, 5, 2⟩ false true false == .lapse
-- After prolongation, full approval within six months; not after.
#guard art99_5 granted ⟨2025, 7, 1⟩ true true false == .full
#guard art99_5 granted ⟨2025, 7, 16⟩ true true false == .lapse
-- Art. 100(2).
#guard art100 false false == .maintain
#guard art100 true true == .suspensionPossible
#guard art100 true false == .withdrawalProcedure
#guard publicRegister true true == true
#guard publicRegister false true == false

/-! ## Arts. 270 to 272, 277 and 283 -/

#guard Provision.art274.appliesFrom == ⟨2016, 4, 20⟩
#guard Provision.other.appliesFrom == ⟨2021, 4, 21⟩
#guard RepealedAct.dir98_99.repealDate == ⟨2016, 4, 20⟩
#guard RepealedAct.dir64_432.repealDate == ⟨2021, 4, 21⟩
#guard stillApplies .dir64_432 none ⟨2021, 4, 20⟩ == true
#guard stillApplies .dir64_432 none ⟨2021, 4, 21⟩ == false
-- Art. 272: Directive 2003/85/EC (foot and mouth) with a hypothetical earlier delegated date of 21 April 2021.
#guard stillApplies .dir2003_85 (some ⟨2021, 4, 21⟩) ⟨2021, 5, 1⟩ == false
#guard stillApplies .dir2003_85 none ⟨2024, 4, 20⟩ == true
#guard stillApplies .dir2003_85 none ⟨2024, 4, 21⟩ == false
-- A later delegated date cannot extend the three years.
#guard stillApplies .dir2003_85 (some ⟨2025, 1, 1⟩) ⟨2024, 6, 1⟩ == false
-- Art. 277: pet passports under Regulation 576/2013 until 21 April 2026.
#guard stillApplies .reg576_2013 none ⟨2025, 12, 1⟩ == true
#guard stillApplies .reg576_2013 none ⟨2026, 4, 21⟩ == false

end EuLaw.Agriculture.AnimalHealth.Tests
