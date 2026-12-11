import EuLawLean.InternalMarket.EMC

/-!
# Directive 2014/30/EU (electromagnetic compatibility): tests

Realistic cases run through `EuLaw.InternalMarket.EMC`: the classification of apparatus and
fixed installations, the exclusions of Art. 2(2), displacement by more specific legislation,
free movement, retention periods, the choice between Module A and Modules B and C, fixed
installations, notified bodies, the safeguard procedure and the emergency procedures.
-/

namespace EuLaw.InternalMarket.EMCTests

open EuLaw.Time EuLaw.InternalMarket.EMC
open EuLaw.InternalMarket.Accreditation (Role)

/-! ## Definitions and scope (Arts. 2 and 3) -/

-- Art. 3(1)(2): a microwave oven sold to consumers is apparatus and covered.
#guard classify {} == .apparatus
#guard scope {} == .covered
-- Art. 3(2)(1): a graphics card sold to consumers to fit in their own PC is apparatus.
#guard classify { finished := false, singleFunctionalUnit := false, componentForEndUser := true } == .apparatus
-- Art. 3(1)(2): a resistor sold only to manufacturers, not a finished appliance, is not.
def resistor : Item := { finished := false, forEndUser := false }
#guard classify resistor == .notEquipment
#guard scope { item := resistor } == .notEquipment
-- Art. 3(2)(2): a broadcasting van is a mobile installation, hence apparatus.
#guard classify { finished := false, mobileInstallation := true } == .apparatus
-- Art. 3(1)(3): a data centre or a factory production line is a fixed installation.
def productionLine : Item := { singleFunctionalUnit := false, madeAvailable := false, severalApparatusTypes := true, permanentAtLocation := true }
#guard classify productionLine == .fixedInstallation
#guard scope { item := productionLine } == .covered
-- Art. 2(2)(a): a smartphone is radio equipment, excluded from this Directive.
#guard scope { radioEquipment := true } == .excluded .radioEquipment
-- Art. 2(2)(b)(i): an airliner's flight management computer, airborne only, is excluded.
#guard scope { aviation := some {} } == .excluded .aviation
-- Art. 2(2)(b): aviation ground equipment outside Regulation 2018/1139 is covered.
#guard scope { aviation := some { within2018_1139 := false } } == .covered
-- Art. 2(2)(b)(ii): a certified drone using non-protected frequencies is covered.
#guard scope { aviation := some { kind := .unmanned true false } } == .covered
-- Art. 2(2)(c): a home-built amateur transmitter and a modified commercial rig are excluded.
#guard scope { amateur := some {} } == .excluded .radioAmateur
#guard scope { amateur := some { supply := .modifiedForAmateurs } } == .excluded .radioAmateur
-- Art. 2(2)(c): a transceiver sold in shops to amateurs is covered.
#guard scope { amateur := some { supply := .marketed } } == .covered
-- Art. 2(2)(d): a passive cable that neither emits nor is affected is excluded.
#guard scope { benign := { noHarmfulEmission := true, inherentlyImmune := true } } == .excluded .inherentlyBenign
-- Art. 2(2)(e): a custom built evaluation board for an R&D lab is excluded; one also sold to
-- hobbyists for use at home is not.
#guard scope { kit := some {} } == .excluded .evaluationKit
#guard scope { kit := some { solelyAtRAndD := false } } == .covered
-- Art. 2(2): several exclusions are all listed.
#guard exclusions { radioEquipment := true, kit := some {} } == [.radioEquipment, .evaluationKit]

/-! ## Essential requirements and specific legislation (Art. 2(3), Art. 6, Annex I) -/

-- Annex I: a fixed installation also needs good engineering practices.
#guard requirementsFor .fixedInstallation == [.emission, .immunity, .installationPractice]
-- Art. 2(3): specific legislation on emissions implemented on 1 March 2027 displaces the
-- emission requirement from that date only.
def specific : List SpecificLaw := [⟨.emission, ⟨2027, 3, 1⟩⟩]
#guard applicableRequirements .apparatus specific ⟨2027, 2, 28⟩ == [.emission, .immunity]
#guard applicableRequirements .apparatus specific ⟨2027, 3, 1⟩ == [.immunity]

/-! ## Free movement (Art. 5) -/

-- Art. 5(1): a ban on selling compliant LED drivers for EMC reasons is precluded.
#guard ({} : NationalMeasure).precluded == true
-- Art. 5(2)(b): a restriction on using compliant equipment near an air traffic control radar,
-- notified to the Commission, is allowed.
def radarZone : NationalMeasure := { serviceOrUseOnly := true, ground := some .safetyProtection }
#guard radarZone.precluded == false
#guard radarZone.mustNotify == true
-- Art. 5(1): measures against non-compliant equipment are not precluded by Art. 5.
#guard ({ equipmentComplies := false } : NationalMeasure).precluded == false
-- Art. 5(3): a prototype at a trade fair with a sign may be shown; demonstrated only with
-- measures against disturbances.
#guard displayAllowed false true == true
#guard demonstrationAllowed false true false == false
#guard demonstrationAllowed false true true == true

/-! ## Economic operators (Arts. 7 to 12) -/

-- Art. 11: a retailer selling under its own brand is a manufacturer.
#guard effectiveRole .distributor true false == .manufacturer
#guard effectiveRole .importer false false == .importer
-- Art. 7(3): apparatus placed on 2 May 2016: documents kept until 2 May 2026, not after.
#guard mustKeep .manufacturer false .technicalDocumentation ⟨2016, 5, 2⟩ ⟨2026, 5, 2⟩ == true
#guard mustKeep .manufacturer false .technicalDocumentation ⟨2016, 5, 2⟩ ⟨2026, 5, 3⟩ == false
-- Annex III Part A point 9: under Module B the manufacturer also keeps the certificate.
#guard mustKeep .manufacturer true .typeCertificate ⟨2020, 1, 15⟩ ⟨2029, 1, 15⟩ == true
#guard mustKeep .manufacturer false .typeCertificate ⟨2020, 1, 15⟩ ⟨2029, 1, 15⟩ == false
-- Art. 9(7): the importer keeps only a copy of the declaration; a distributor keeps nothing.
#guard mustKeep .importer false .declarationOfConformity ⟨2020, 1, 15⟩ ⟨2025, 1, 15⟩ == true
#guard mustKeep .distributor false .declarationOfConformity ⟨2020, 1, 15⟩ ⟨2025, 1, 15⟩ == false
-- Art. 12: supplied on 31 March 2018, identifiable until 31 March 2028.
#guard identificationEnd ⟨2018, 3, 31⟩ == ⟨2028, 3, 31⟩
-- Art. 8(1): a mandate including drawing up the technical documentation is invalid.
#guard mandateValid true LowVoltage.mandateMinimum == true
#guard mandateValid true [.keepDocuments, .provideInformation, .cooperate, .drawUpTechnicalDocumentation] == false
#guard mandateValid false LowVoltage.mandateMinimum == false
-- Art. 9(2): an importer of power supplies without the CE marking may not place them.
#guard importerMayPlace {} == true
#guard importerMayPlace { ceMarking := false } == false
-- Art. 10(2): a distributor may not sell apparatus with instructions only in a foreign language.
#guard distributorMayMakeAvailable { instructionsInLanguage := false } == false
-- Arts. 9(6), 10(4): after sale, the importer corrects, the distributor makes sure.
#guard actionsAfter .importer true == [.takeCorrectiveMeasures, .informAuthorities]
#guard actionsAfter .distributor false == [.ensureCorrectiveMeasures]
#guard actionsBefore .distributor true == [.holdBack, .informSupplier, .informAuthorities]

/-! ## Conformity assessment (Art. 14, Annexes II to IV) -/

-- Art. 14(a): a coffee machine maker using Module A for everything.
#guard ({} : Assessment).valid == true
-- Art. 14(b): a novel inverter, Module B for immunity only, Module A for emissions, Module C.
def inverter : Assessment := { typeExamined := [.immunity], internal := [.emission], conformityToType := true }
#guard inverter.valid == true
#guard inverter.needsNotifiedBody == true
-- Art. 14: nothing covers emission, invalid.
#guard ({ typeExamined := [.immunity], internal := [], conformityToType := true } : Assessment).valid == false
-- Annex II point 2: three representative configurations, all assessed.
#guard ({ representative := [1, 2, 3], assessed := [3, 2, 1, 4] } : EmcAssessment).ok == true
#guard moduleAMayDeclare {} {} true true == true
#guard moduleAMayDeclare {} {} true false == false
-- Annex III Part A points 3 and 6: a complete application for a compliant type gets a
-- certificate; an application also lodged elsewhere is refused.
#guard examine {} true == .certificate
#guard examine { singleBodyDeclaration := false } true == .refusalWithReasons
#guard examine {} false == .refusalWithReasons
-- Annex III Part A point 7: a new firmware changing emissions needs additional approval.
#guard additionalApprovalNeeded true false == true
#guard additionalApprovalNeeded false false == false
-- Annex III Part A point 8: the notified body keeps the file until the certificate expires.
#guard notifiedBodyKeeps ⟨2030, 6, 30⟩ ⟨2030, 6, 30⟩ == true
#guard notifiedBodyKeeps ⟨2030, 6, 30⟩ ⟨2030, 7, 1⟩ == false
-- Annex IV point 7, Art. 15(3): the inverter's declaration names the notified body and both
-- Directives.
def inverterDoc : LowVoltage.Declaration := { unionActs := ["2014/30/EU", "2014/35/EU"] }
#guard declarationOk inverterDoc ["2014/30/EU", "2014/35/EU"] ["en"] inverter true == true
#guard declarationOk inverterDoc ["2014/30/EU", "2014/35/EU"] ["en"] inverter false == false
#guard declarationOk inverterDoc ["2014/30/EU", "2014/35/EU"] ["en"] {} false == true
#guard declarationOk { unionActs := ["2014/30/EU"] } ["2014/30/EU", "2014/35/EU"] ["en"] {} false == false
-- Art. 17(1): a CE marking on the data plate is fine; only on the packaging is not.
#guard ceMarkingOk {} == true
#guard ceMarkingOk { places := [.packaging] } == false
-- Art. 18(2): an industrial drive not for residential use carries the restriction.
#guard ({ residentialCompliant := false, restrictionIndicated := true } : UseInformation).ok == true

/-! ## Fixed installations (Art. 19) -/

-- Art. 19(1): a custom switchgear cabinet built for one plant and sold nowhere else.
#guard dedicated true false == true
#guard compulsory (dedicated true false) 17 == false
#guard compulsory (dedicated true false) 18 == false
#guard compulsory (dedicated true true) 17 == true
#guard ({} : DedicatedDocs).ok == true
#guard ({ emcCharacteristics := false } : DedicatedDocs).ok == false
-- Art. 19(1) fourth subparagraph: the documents are held while the plant runs, not after
-- decommissioning.
#guard practiceDocsHeld ⟨2017, 1, 1⟩ (some ⟨2040, 12, 31⟩) ⟨2040, 12, 31⟩ == true
#guard practiceDocsHeld ⟨2017, 1, 1⟩ (some ⟨2040, 12, 31⟩) ⟨2041, 1, 1⟩ == false
-- Art. 19(2): radio interference complaints from neighbours of a wind farm.
#guard installationResponse false true false == .mayRequestEvidence
#guard installationResponse false true true == .imposeMeasures
#guard installationResponse false false false == .none

/-! ## Notified bodies (Arts. 24 to 32) -/

#guard ({} : Body).meetsArt24 == true
#guard ({ remunerationIndependent := false } : Body).meetsArt24 == false
#guard presumedArt24 true false == false
#guard subcontractingLawful false true true == false
-- Art. 28(5): accredited body notified on Monday 2 March 2026: objections until Monday
-- 16 March; may act from 17 March.
def mar2 : Date := ⟨2026, 3, 2⟩
#guard mayActAsNotifiedBody [] mar2 ⟨2026, 3, 16⟩ true false == false
#guard mayActAsNotifiedBody [] mar2 ⟨2026, 3, 17⟩ true false == true
-- Art. 28(5): without accreditation, two months: until Monday 4 May 2026 (2 May is a
-- Saturday, so the period ends on the next working day under Reg. 1182/71).
#guard mayActAsNotifiedBody [] mar2 ⟨2026, 5, 4⟩ false false == false
#guard mayActAsNotifiedBody [] mar2 ⟨2026, 5, 5⟩ false false == true
#guard mayActAsNotifiedBody [] mar2 ⟨2026, 5, 5⟩ false true == false
-- Art. 32(4), (5): a certificate holder whose product drifts and is not corrected.
#guard certificateDecision true false false == .restrictSuspendOrWithdraw
#guard certificateDecision true false true == .keep

/-! ## Safeguard procedure (Arts. 38 to 40) -/

-- Art. 38(1), (4): a non-compliant charger, no correction in time, risk across borders.
def charger : LowVoltage.Evaluation := { beyondTerritory := true }
#guard nationalSteps charger == [.evaluate, .requireCorrection, .informResults, .provisionalMeasures, .informMeasures]
#guard nationalSteps { charger with correctedInTime := true } == [.evaluate, .requireCorrection, .informResults]
-- Art. 38: a compliant product presenting a risk gives only the evaluation here.
#guard nationalSteps { nonCompliant := false, compliantButRisk := true } == [.evaluate]
-- Art. 38(1) third subparagraph: the notified body is informed only under Module B.
#guard informNotifiedBody charger inverter == true
#guard informNotifiedBody charger {} == false
-- Art. 38(7): information received on 15 January 2026, no objection: justified from
-- 16 April 2026.
#guard deemedJustified [] ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ false == false
#guard deemedJustified [] ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ false == true
#guard unionProcedure true false == true
#guard art39Outcome true true == .allWithdrawAndStandardObjection
-- Art. 40: a missing declaration, then persisting.
#guard formalResponse { declarationDrawnUp := false } false == .requireEnd
#guard formalResponse { declarationDrawnUp := false } true == .restrict
#guard formalResponse {} true == .none

/-! ## Emergency procedures and committee (Arts. 40a to 41) -/

#guard emergencyApplies {} == true
#guard emergencyApplies { modeActive := false } == false
#guard prioritised { crisisRelevant := false } == false
-- Art. 40b(5), (6): mode ends on 30 September 2027.
#guard emergencyPresumption true ⟨2027, 9, 30⟩ ⟨2027, 9, 30⟩ == true
#guard emergencyPresumption true ⟨2027, 9, 30⟩ ⟨2027, 10, 1⟩ == false
#guard deemedConformingAfter true ⟨2027, 9, 1⟩ ⟨2027, 9, 30⟩ false == true
#guard committeeProcedure .art31 == some .advisory
#guard committeeProcedure .art39 == none

/-! ## Dates (Arts. 43 to 46) -/

#guard inForce == ⟨2014, 4, 18⟩
#guard mayBeMadeAvailable ⟨2016, 4, 1⟩ false true == true
#guard mayBeMadeAvailable ⟨2016, 5, 1⟩ false true == false
#guard mayBeMadeAvailable ⟨2016, 5, 1⟩ true false == true

end EuLaw.InternalMarket.EMCTests
