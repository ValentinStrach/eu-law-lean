import EuLawLean.InternalMarket.ATEX

/-!
# Directive 2014/34/EU (ATEX): tests

Realistic cases run through `EuLaw.InternalMarket.ATEX`: scope and exclusions, categories for
the places of use, conformity assessment routes, markings, retention periods, notification of
bodies, the safeguard procedure, formal non-compliance and the emergency procedures.
-/

namespace EuLaw.InternalMarket.ATEXTests

open EuLaw.Time EuLaw.InternalMarket.ATEX

/-! ## Scope (Art. 1) -/

-- Art. 1(1)(a): an electric pump for a solvent store is in scope.
#guard inScope {}
-- Art. 1(1)(a): a flame arrester (protective system) is in scope.
#guard inScope { kind := .protectiveSystem, ownIgnitionSource := false }
-- Art. 2(1): a hand-operated valve with no own ignition source is not equipment.
#guard !inScope { ownIgnitionSource := false }
-- Art. 1(1)(b): a gas detector control unit in the control room is a device in scope.
#guard inScope { kind := .device, forExAtmosphere := false, contributesToSafety := true }
-- Art. 1(1)(b): a control-room printer contributing nothing to safety is not.
#guard !inScope { kind := .device, forExAtmosphere := false }
-- Art. 1(1)(c): a cable gland for incorporation into an enclosure is a component in scope.
#guard inScope { kind := .component }
-- Art. 1(2)(c): a domestic gas cooker is excluded.
#guard !inScope { exclusions := [.domestic true true true] }
-- Art. 1(2)(c): a commercial bakery oven is not excluded under point (c).
#guard inScope { exclusions := [.domestic false true true] }
-- Art. 1(2)(b): a hazard partly from flammable gas is not exclusively from explosives.
#guard inScope { exclusions := [.explosiveSubstances false] }
#guard !inScope { exclusions := [.explosiveSubstances true] }
-- Art. 1(2)(a): a medical device used in a factory is not excluded.
#guard inScope { exclusions := [.medicalDevice false] }
-- Art. 1(2)(f): a tank lorry on public roads is excluded.
def tankLorry : Transport := { carriage := .goods, network := .publicRoad }
#guard !inScope { exclusions := [.transport tankLorry] }
-- Art. 1(2)(f) last sentence: a forklift for a paint shop is not excluded.
def forklift : Transport := { carriage := .goods, network := .offNetwork, forExAtmosphere := true }
#guard inScope { exclusions := [.transport forklift] }
-- Art. 1(2)(f): a goods train on a private industrial siding is not excluded as transport.
#guard !(Exclusion.transport { network := .otherRail }).excludes
-- Art. 1(2)(f): a passenger bus is excluded even on a private road.
#guard (Exclusion.transport { carriage := .passengersOnly, network := .otherRoad }).excludes
-- Art. 1(2)(e): equipment on board an offshore unit is excluded.
#guard !inScope { exclusions := [.seagoingOrOffshore] }

/-! ## Categories (Annex I) -/

-- Annex I point 2: inside a solvent tank (atmosphere present continuously): category 1.
#guard categoryFor .continuousOrFrequent == .c1
-- Around a filling point (occasional): category 2.
#guard categoryFor .occasional == .c2
-- Near flanges (rare, short): category 3.
#guard categoryFor .unlikelyOrShort == .c3
-- Annex I point 1: a methane monitor that must keep working in firedamp: M 1.
#guard miningCategory true == .M1
-- Annex I point 1(b): a coal-face shearer de-energised on firedamp: M 2.
#guard miningCategory false == .M2
#guard Category.M2.deEnergised
#guard Category.c2.supplementaryPoint == "2.2"
#guard Category.M1.group == .I && Category.c3.group == .II

/-! ## Conformity assessment (Art. 13) -/

-- Art. 13(1)(b)(i): an electric motor for category 2.
#guard routes .equipment .c2 true == [.typeExamAndSupervisedTesting, .typeExamAndProductQA, .unitVerification]
-- Art. 13(1)(b)(ii): a mechanical gearbox for category 2.
#guard routes .equipment .c2 false == [.internalControlWithDeposit, .unitVerification]
-- Art. 13(1)(c): a category 3 luminaire.
#guard routes .equipment .c3 true == [.internalControl, .unitVerification]
-- Art. 13(1)(a): a category 1 level sensor.
#guard routes .equipment .c1 true == [.typeExamAndProductionQA, .typeExamAndProductVerification, .unitVerification]
-- Art. 13(2): an explosion vent panel, whatever category is supplied.
#guard routes .protectiveSystem .c3 false == [.typeExamAndProductionQA, .typeExamAndProductVerification, .unitVerification]
-- Art. 13(3): a component for category M 1 follows the M 1 routes, with a written attestation.
#guard routes .component .M1 true == routes .equipment .M1 true
#guard attestation .component == .writtenAttestation
#guard attestation .equipment == .declarationAndCE
-- Art. 13(4): Annex VIII also for the point 1.2.7 aspects of a category 2 motor.
#guard (routesForAspect .equipment .c2 true true).contains .internalControl
-- Art. 13(5): no national derogation for a component.
#guard !nationalDerogation .component true true
#guard nationalDerogation .equipment true true
-- Art. 6(2): 500 luminaires delivered to one refinery: one copy may accompany the batch.
#guard copiesRequired 500 true == 1
#guard copiesRequired 500 false == 500
-- Art. 14(3): a motor also under the Machinery and EMC acts needs all three in one declaration.
#guard declarationWellFormed ["2014/34/EU", "2014/30/EU", "2006/42/EC"] ["2014/34/EU", "2014/30/EU", "2006/42/EC"]
#guard !declarationWellFormed ["2014/34/EU"] ["2014/34/EU", "2014/30/EU"]

/-! ## Marking (Art. 16, Annex II point 1.0.5) -/

-- Category 2 gas motor under Annex VII with notified body 0123.
#guard marking .equipment (some .c2) [.gas] (nbNumber .typeExamAndProductQA "0123") == ["CE", "0123", "Ex", "II", "2", "G"]
-- Category 3 lamp for gas and dust: no notified body number.
#guard marking .equipment (some .c3) [.gas, .dust] (nbNumber .internalControl "0123") == ["CE", "Ex", "II", "3", "G", "D"]
-- Category 2 gearbox with deposited documentation: no number either.
#guard nbNumber .internalControlWithDeposit "0123" == none
-- Mining M 2 equipment under Annex VI with body 0081.
#guard marking .equipment (some .M2) [] (nbNumber .typeExamAndSupervisedTesting "0081") == ["CE", "0081", "Ex", "I", "M2"]
-- A component is not CE marked.
#guard marking .component (some .c1) [.gas] none == []
-- Art. 16(1): marking on packaging and documents where the product is too small.
#guard placementOk false false true true
#guard !placementOk true false true true
-- Art. 16(2): affixed on the day of placing on the market.
#guard affixedInTime ⟨2026, 12, 11⟩ ⟨2026, 12, 11⟩
#guard !affixedInTime ⟨2026, 12, 12⟩ ⟨2026, 12, 11⟩

/-! ## Economic operators (Arts. 6 to 11) -/

-- Art. 6(3): placed on 11 December 2026, kept until 11 December 2036.
#guard retentionEnd ⟨2026, 12, 11⟩ == ⟨2036, 12, 11⟩
#guard mustKeep .manufacturer .technicalDocumentation ⟨2026, 12, 11⟩ ⟨2036, 12, 11⟩
#guard !mustKeep .manufacturer .technicalDocumentation ⟨2026, 12, 11⟩ ⟨2036, 12, 12⟩
-- Art. 8(8): the importer keeps the declaration, not the technical documentation.
#guard mustKeep .importer .declarationOrAttestation ⟨2026, 12, 11⟩ ⟨2030, 1, 1⟩
#guard !mustKeep .importer .technicalDocumentation ⟨2026, 12, 11⟩ ⟨2030, 1, 1⟩
-- Art. 11: supplied on 1 March 2027: identify the supplier until 1 March 2037.
#guard mustIdentify ⟨2027, 3, 1⟩ ⟨2037, 3, 1⟩
#guard !mustIdentify ⟨2027, 3, 1⟩ ⟨2037, 3, 2⟩
-- Art. 10: a distributor rebranding pumps becomes the manufacturer.
#guard effectiveRole .distributor true false == .manufacturer
#guard effectiveRole .distributor false false == .distributor
-- Art. 7: a mandate for keeping documents, information and cooperation is valid.
#guard mandateValid true [.keepDocuments, .provideInformation, .cooperate, .lodgeApplication]
#guard !mandateValid false mandateMinimum
#guard !mandateValid true [.keepDocuments, .provideInformation]
-- Art. 8(2): an importer with all checks passed may place the product.
#guard ({} : ImporterChecks).mayPlace
#guard !({ believesNonConforming := true } : ImporterChecks).mayPlace
-- Art. 9(2): a distributor missing instructions in the national language may not sell.
#guard !({ instructions := false } : DistributorChecks).mayMakeAvailable
-- Art. 3(3): a prototype shown at a trade fair with a visible sign.
#guard mayBeShown false true
#guard !mayBeShown false false

/-! ## Notified bodies (Arts. 21 to 31) -/

#guard ({} : BodyFacts).meetsArt21
#guard !({ insured := false } : BodyFacts).meetsArt21
#guard subcontractingAllowed true true true
#guard !subcontractingAllowed true true false
-- Art. 25(5): notified on Monday 2 March 2026 with accreditation: two weeks end on Monday
-- 16 March; the body may act from 17 March.
#guard objectionEnd [] ⟨2026, 3, 2⟩ true == (⟨2026, 3, 16⟩ : Date).toDays
#guard !mayActAsNotified [] ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ true true false
#guard mayActAsNotified [] ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ true true false
-- Without accreditation: two months end on Saturday 2 May 2026, extended to Monday 4 May.
#guard objectionEnd [] ⟨2026, 3, 2⟩ false == (⟨2026, 5, 4⟩ : Date).toDays
#guard mayActAsNotified [] ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ true false false
-- An objection blocks the body.
#guard !mayActAsNotified [] ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ true true true
-- Art. 29(4), (5): corrective measures not taken: restrict, suspend or withdraw.
#guard monitoringSteps false false == [.requireCorrection, .restrictSuspendOrWithdraw]
#guard monitoringSteps true false == [.noAction]
#guard mustReport (.activities false) == false
#guard mustReport .surveillanceRequest

/-! ## Safeguard (Arts. 35 to 39) -/

-- Art. 35: a non-compliant pump sold in several Member States, not corrected in time.
#guard nationalSteps { beyondTerritory := true } == [.evaluate, .requireCorrection, .informNotifiedBody, .informResults, .provisionalMeasures, .informMeasures]
-- Art. 37: a compliant product presenting a risk.
#guard nationalSteps { nonCompliant := false, compliantButRisk := true } == [.evaluate, .requireRiskMeasures, .informImmediately]
-- Art. 35(7): information received on Monday 2 March 2026; three months end on Tuesday
-- 2 June 2026; deemed justified from 3 June.
#guard !deemedJustified [] ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ false
#guard deemedJustified [] ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ false
#guard !deemedJustified [] ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ true
-- Art. 36: justified measure due to a shortcoming of a harmonised standard.
#guard art36Outcome true .standardShortcoming == .allWithdrawAndStandardProcedure
#guard art36Outcome false .failsRequirements == .measureWithdrawn
#guard procedureFor .notifiedBodyCorrection false == .advisory
#guard procedureFor .compliantRisk true == .immediatelyApplicable
#guard procedureFor .emergencyStandards true == .examination
-- Art. 38: the Ex marking is missing and the declaration does not accompany the product.
def badMarking : FormalFacts := { exMarking := false, declarationAccompanies := false }
#guard findings badMarking == [.exMarking, .declarationMissing]
#guard mustRestrict badMarking true
#guard !mustRestrict {} true
#guard findings { ceAffixed := false, ceLawful := false } == [.ceMissing]

/-! ## Emergency procedures (Arts. 38a to 38e) -/

#guard emergencyApplies true true true
#guard !emergencyApplies true true false
#guard prioritised true .typeExamAndProductQA
#guard !prioritised true .internalControlWithDeposit
#guard derogationAvailable true true true .typeExamAndProductionQA
#guard !derogationAvailable true true true .internalControl
-- Art. 38c: an authorisation by Germany recognised by Austria, ending on 31 March 2027.
def auth : Authorisation := { grantedBy := "DE", recognisedBy := ["AT"], endDate := ⟨2027, 3, 31⟩ }
#guard auth.validIn "DE" && auth.validIn "AT"
#guard !auth.validIn "FR"
#guard ({ auth with unionExtension := true }).validIn "FR"
-- Art. 38c(6)(c): the emergency mode ends on 30 June 2027 (fine) or on 1 March 2027 (not).
#guard auth.endOk ⟨2027, 6, 30⟩
#guard !auth.endOk ⟨2027, 3, 1⟩
#guard !ceRequired .equipment true
#guard ceRequired .equipment false
#guard !freeMovement true true
-- Art. 38d(5), (6): the emergency mode ends on 30 June 2027.
#guard emergencyPresumption ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩
#guard !emergencyPresumption ⟨2027, 7, 1⟩ ⟨2027, 6, 30⟩
#guard deemedConformingAfter ⟨2027, 5, 1⟩ ⟨2027, 6, 30⟩ true false
#guard !deemedConformingAfter ⟨2027, 5, 1⟩ ⟨2027, 6, 30⟩ true true
#guard emergencyStandardsPossible true false true

/-! ## Dates (Arts. 41 to 44) -/

#guard inForce == ⟨2014, 4, 18⟩
#guard mayBeMadeAvailable ⟨2015, 6, 1⟩ false true
#guard !mayBeMadeAvailable ⟨2016, 5, 1⟩ false true
#guard certificateValid .dir94_9

end EuLaw.InternalMarket.ATEXTests
