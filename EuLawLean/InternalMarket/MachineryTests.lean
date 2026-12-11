import EuLawLean.InternalMarket.Machinery

/-!
# Regulation (EU) 2023/1230 (machinery): tests

Realistic cases run through `EuLaw.InternalMarket.Machinery`: scope and exclusions, the
definitions of machinery, partly completed machinery and substantial modification, Annex I and
the conformity assessment procedures, the duties of economic operators, digital instructions,
the CE marking, the emergency procedures, formal non-compliance and the application dates.
-/

namespace EuLaw.InternalMarket.MachineryTests

open EuLaw.Time EuLaw.InternalMarket.Machinery
open EuLaw.InternalMarket.Accreditation (Role)

/-! ## Dates (Arts. 51, 52, 54) -/

-- Art. 54: entry into force on 19 July 2023, application on 20 January 2027.
#guard inForce == ⟨2023, 7, 19⟩
#guard Provision.other.appliesOn ⟨2027, 1, 19⟩ == false
#guard Provision.other.appliesOn ⟨2027, 1, 20⟩ == true
-- Art. 54(a): the notified body chapter applies from 20 January 2024.
#guard Provision.notification.appliesOn ⟨2024, 1, 20⟩ == true
#guard Provision.notification.appliesOn ⟨2024, 1, 19⟩ == false
-- Art. 54(b): the penalty rules apply from 20 October 2026.
#guard Provision.penaltyRules.appliesOn ⟨2026, 12, 11⟩ == true
-- Art. 52: a machine placed on the market on 15 December 2026 under the Directive.
#guard regimeAt ⟨2026, 12, 15⟩ == .directive2006_42
#guard mayBeMadeAvailable ⟨2026, 12, 15⟩ true false == true
-- Art. 52: a machine placed on 1 February 2027 must comply with the Regulation.
#guard regimeAt ⟨2027, 2, 1⟩ == .regulation2023_1230
#guard mayBeMadeAvailable ⟨2027, 2, 1⟩ true false == false
-- Art. 52(2): a 2026 EC type-examination certificate expiring in 2031 is valid in 2028.
#guard ecCertificateValid ⟨2031, 6, 30⟩ ⟨2028, 1, 1⟩ == true
#guard ecCertificateValid ⟨2031, 6, 30⟩ ⟨2031, 7, 1⟩ == false
-- Art. 6(9): Member State data due on 20 July 2025, 2030 and 2035.
#guard dataDeadline 0 == ⟨2025, 7, 20⟩
#guard dataDeadline 2 == ⟨2035, 7, 20⟩

/-! ## Definitions (Art. 3) -/

-- Art. 3(1)(a): a CNC milling machine.
#guard ({} : Assembly).isMachinery == true
-- Art. 3(1)(b): a conveyor delivered without its on-site wiring.
#guard ({ missing := .siteConnection } : Assembly).isMachinery == true
-- Art. 3(1)(f): a collaborative robot delivered without its application software.
#guard ({ missing := .applicationSoftware } : Assembly).isMachinery == true
-- Art. 3(10): a diesel engine sold for incorporation into a generator set.
def engine : Assembly := { missing := .functionalPart, onlyForIncorporation := true }
#guard engine.isMachinery == false
#guard engine.isPartlyCompleted == true
-- Art. 3(1)(e): a manual pallet jack lifting loads is machinery; a manual meat mincer is not.
#guard ({ drive := .humanDirect, liftingLoads := true } : Assembly).isMachinery == true
#guard ({ drive := .humanDirect } : Assembly).isMachinery == false
-- Art. 3(1)(a): a horse-driven mill is not machinery.
#guard ({ drive := .animalDirect } : Assembly).isMachinery == false
-- Art. 3(1): an assembly without moving parts is not machinery.
#guard ({ linkedPartsOneMoves := false } : Assembly).isMachinery == false

/-! ## Scope (Arts. 2, 9) -/

-- Art. 2(1): an excavator is within.
#guard scope {} == .within
-- Art. 2(1)(c): a sling (lifting accessory) is within.
#guard scope { kind := .liftingAccessory } == .within
-- Art. 2(2)(a): an identical spare light curtain from the machine's manufacturer is outside.
def spareCurtain : Product :=
  { kind := .safetyComponent, exclusion := some (.spareSafetyComponent true true) }
#guard scope spareCurtain == .outside
-- Art. 2(2)(b): a roller coaster is outside.
#guard scope { exclusion := some .fairgroundEquipment } == .outside
-- Art. 2(2)(c): nuclear-specific machinery only where conformity may undermine nuclear safety.
#guard scope { exclusion := some (.nuclear true) } == .outside
#guard scope { exclusion := some (.nuclear false) } == .within
-- Art. 2(2)(g): a lorry is outside; the loader crane mounted on it is within.
#guard scope { exclusion := some .motorVehicle } == .outside
#guard scope { exclusion := some .motorVehicle, mountedMachinery := true } == .within
-- Art. 2(2)(i): a tractor is outside; a front loader mounted on it is within.
#guard scope { exclusion := some .tractor, mountedMachinery := true } == .within
-- Art. 2(2)(k): a deck crane on a container ship is outside.
#guard scope { exclusion := some .seagoingVessel, mountedMachinery := true } == .outside
-- Art. 2(2)(f): an aircraft cargo loader part covered by Regulation 2018/1139 only insofar as
-- that Regulation covers the requirements.
#guard scope { exclusion := some (.aeronautical true) } == .outside
#guard scope { exclusion := some (.aeronautical false) } == .within
-- Art. 2(2)(p)(i): a washing machine under the LVD is outside; an electric reclining sofa is
-- within.
#guard scope { exclusion := some (.electrical (.householdAppliance false) true) } == .outside
#guard scope { exclusion := some (.electrical (.householdAppliance true) true) } == .within
-- Art. 2(2)(p)(vi): an electric motor outside the LVD (for example above 1 000 V) is within.
#guard scope { exclusion := some (.electrical .electricMotor false) } == .within
-- Art. 2(2)(q): a high-voltage transformer is outside.
#guard scope { exclusion := some .highVoltage } == .outside
-- Art. 9: specific legislation covering some risks leaves the others to the Regulation.
#guard scope { specific := .partly } == .residualRisksOnly
#guard scope { specific := .wholly } == .outside

/-! ## Substantial modification and new manufacturers (Arts. 3(16), 17, 18) -/

-- Art. 3(16)(b): raising the reach of a crane so that stability measures are needed.
def craneExtension : Modification := { stabilityOrStrengthMeasures := true }
#guard craneExtension.substantial == true
-- Art. 3(16): the same change offered as an option by the manufacturer.
#guard ({ craneExtension with foreseenByManufacturer := true } : Modification).substantial == false
-- Art. 3(16): a change that creates no new hazard and no higher risk.
#guard ({ craneExtension with newHazardOrHigherRisk := false } : Modification).substantial == false
-- Art. 18: the factory that extends the crane becomes its manufacturer.
#guard ({ substantialModification := craneExtension.substantial } : Person).isManufacturer == true
-- Art. 18, third paragraph: a farmer tuning his own lawn tractor for personal use does not.
def hobbyist : Person := { substantialModification := true, nonProfessionalOwnUse := true }
#guard hobbyist.isManufacturer == false
-- Art. 17: a distributor selling under its own brand is a manufacturer.
#guard ({ role := .distributor, ownNameOrMark := true } : Person).isManufacturer == true
#guard ({ role := .distributor } : Person).isManufacturer == false
-- Art. 17: an importer modifying the product so that compliance might be affected.
#guard ({ role := .importer, modifiesAffectingCompliance := true } : Person).isManufacturer == true

/-! ## Annex I and conformity assessment (Arts. 6, 25, Annex VII) -/

-- Annex I, Part A, point 3: a vehicle servicing lift needs a notified body.
#guard allowedModules (Listing.partA .vehicleServicingLift).part true == [.bPlusC, .h, .g]
-- Annex I, Part A, point 5: an AI-based safety component.
#guard allowed (Listing.partA .mlSafetyComponent).part true .a == false
-- Annex I, Part B, point 8: a chainsaw built to the harmonised standard may use module A.
#guard allowed (Listing.partB .portableChainsaw).part true .a == true
-- Annex I, Part B: the same chainsaw built otherwise needs B + C, H or G.
#guard allowed (Listing.partB .portableChainsaw).part false .a == false
#guard allowed (Listing.partB .portableChainsaw).part false .bPlusC == true
-- Art. 25(4): a packaging machine (not listed) uses module A only.
#guard allowedModules Listing.notListed.part true == [.a]
-- Annex I, Part B, point 9: a press brake with manual loading, 200 mm stroke, 100 mm/s.
#guard pressListing true 200 100 == .partB .press
-- Annex I, Part B, point 9: a press whose tools close at 10 mm/s is not listed.
#guard pressListing true 200 10 == .notListed
-- Annex I, Part B, point 14: a mobile elevating work platform reaching 12 m.
#guard personLiftListing 12000 == .partB .personLift
-- Annex I, Part B, point 14: a 2.5 m platform lift.
#guard personLiftListing 2500 == .notListed
-- Art. 6(7): lack of harmonised standards sends a category to Part A.
#guard ({ lackOfStandards := true } : RiskAssessment).part == .a
#guard ({ seriousRisk := false, lackOfStandards := true } : RiskAssessment).part == .unlisted
-- Partly completed machinery has no conformity assessment procedure.
#guard needsProcedure .partlyCompleted == false
#guard needsProcedure .transmissionDevice == true
-- Annex VII, point 6.1: a five-year certificate is fine, a six-year one is not.
#guard certificateValidityOk ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ == true
#guard certificateValidityOk ⟨2027, 3, 1⟩ ⟨2033, 3, 1⟩ == false
-- Annex VII, point 7.4: renewal applications 12 and 6 months before expiry are in time.
#guard renewalPossible ⟨2031, 3, 1⟩ ⟨2032, 3, 1⟩ == true
#guard renewalPossible ⟨2031, 9, 1⟩ ⟨2032, 3, 1⟩ == true
#guard renewalPossible ⟨2031, 9, 2⟩ ⟨2032, 3, 1⟩ == false

/-! ## Economic operators (Arts. 10 to 19) -/

-- Art. 10(3): a machine placed on 1 March 2027: documents kept until 1 March 2037.
#guard retentionEnd ⟨2027, 3, 1⟩ == ⟨2037, 3, 1⟩
def placedMarch2027 : Date := ⟨2027, 3, 1⟩
#guard mustKeep .manufacturer .machinery .technicalDocumentation placedMarch2027 ⟨2037, 3, 1⟩
#guard !mustKeep .manufacturer .machinery .technicalDocumentation placedMarch2027 ⟨2037, 3, 2⟩
-- Art. 13(8): the importer keeps the declaration, not the technical documentation.
#guard mustKeep .importer .machinery .declarationOfConformity ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ == true
#guard mustKeep .importer .machinery .technicalDocumentation ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ == false
-- Art. 12(2)(a): the authorised representative keeps the declaration of incorporation of a
-- partly completed machine.
#guard mustKeep .authorisedRepresentative .partlyCompleted .declarationOfIncorporation placedMarch2027 ⟨2030, 1, 1⟩
-- Distributors keep nothing under Arts. 10 to 16.
#guard keeps .distributor .machinery == []
-- Art. 19(2): identification of a supplier ten years after delivery.
#guard identificationEnd ⟨2027, 5, 31⟩ == ⟨2037, 5, 31⟩
-- Art. 10(7)(c): digital instructions online for the longer of 10 years and a 15-year
-- expected lifetime.
#guard instructionsOnlineUntil ⟨2027, 3, 1⟩ ⟨2042, 3, 1⟩ == ⟨2042, 3, 1⟩
#guard instructionsOnlineUntil ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ == ⟨2037, 3, 1⟩
-- Art. 11(7)(c): assembly instructions online for 10 years.
#guard assemblyInstructionsOnlineUntil ⟨2027, 3, 1⟩ == ⟨2037, 3, 1⟩
-- Art. 10(7): digital instructions taken offline after 8 years for a 15-year machine.
def shortOnline : Instructions := { digital := true, onlineUntil := ⟨2035, 3, 1⟩ }
#guard shortOnline.ok ⟨2027, 3, 1⟩ ⟨2042, 3, 1⟩ false == false
def longOnline : Instructions := { shortOnline with onlineUntil := ⟨2042, 3, 1⟩ }
#guard longOnline.ok ⟨2027, 3, 1⟩ ⟨2042, 3, 1⟩ false == true
-- Art. 10(7)(a): digital instructions without a marking on how to reach them.
def unmarked : Instructions := { digital := true, accessMarked := false }
#guard unmarked.ok ⟨2027, 3, 1⟩ ⟨2030, 1, 1⟩ false == false
-- Art. 10(7): paper instructions requested on Monday 1 March 2027 are due by Thursday
-- 1 April 2027.
#guard Date.ofDays (paperDeadline [] ⟨2027, 3, 1⟩) == ⟨2027, 4, 1⟩
#guard paperInTime [] ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ == true
#guard paperInTime [] ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ == false
-- Art. 10(7): a request made on 30 January 2027, one month later lands on Sunday 28 February,
-- so the deadline moves to Monday 1 March (Regulation 1182/71, Art. 3(4)).
#guard Date.ofDays (paperDeadline [] ⟨2027, 1, 30⟩) == ⟨2027, 3, 1⟩
-- Art. 10(7): a request made a year after purchase does not bind the manufacturer.
#guard paperDue false == false
-- Art. 12: a written mandate to keep documents, answer and cooperate, and affix the CE marking.
#guard mandateValid true [.keepDocuments, .provideInformation, .cooperate, .affixCE] == true
-- Art. 12(1): a mandate covering design is invalid.
def designMandate : List ManufacturerTask :=
  [.keepDocuments, .provideInformation, .cooperate, .designConstruction]
#guard mandateValid true designMandate == false
-- Art. 12(2): an oral mandate is invalid.
#guard mandateValid false mandateMinimum == false
-- Art. 13(2): an importer may not place a machine whose conformity assessment was not done.
#guard importerMayPlace .machinery { conformityAssessment := false } == false
-- Art. 14(2): an importer of partly completed machinery does not check a CE marking.
def pcmChecks : SupplyChecks := { ceMarking := false, conformityAssessment := false }
#guard importerMayPlace .partlyCompleted pcmChecks == true
-- Art. 15(2)(c): instructions only in a language not understood locally.
#guard distributorMayMakeAvailable .machinery { instructionsInLanguage := false } == false
-- Art. 15(3): a distributor with reason to doubt conformity must hold the product back.
#guard distributorMayMakeAvailable .machinery { reasonToDoubt := true } == false
-- Arts. 10(9), 15(5): the corrective actions with a risk.
#guard actionsAfter .manufacturer true == [.takeCorrective, .informAuthorities]
#guard actionsAfter .distributor false == [.ensureCorrective]

/-! ## Declarations and CE marking (Arts. 4, 21 to 24) -/

-- Art. 22: partly completed machinery gets a declaration of incorporation.
#guard declarationFor .partlyCompleted == .declarationOfIncorporation
#guard declarationFor .liftingAccessory == .declarationOfConformity
-- Art. 21(3): a machine subject to three acts has one declaration.
#guard declarationsNeeded 3 == 1
-- Art. 24(3): a vehicle servicing lift certified under module H shows the body's number.
#guard ({ notifiedBodyNumber := true } : Marking).lawful .machinery .h == true
#guard ({} : Marking).lawful .machinery .h == false
-- Art. 24(3): no number under module A.
#guard ({ notifiedBodyNumber := true } : Marking).lawful .machinery .a == false
-- Art. 24(1): a small safety component carries the marking on packaging and documents.
def packagingMark : Marking :=
  { onProduct := false, productAllows := false, onPackagingAndDocuments := true }
#guard packagingMark.lawful .safetyComponent .a == true
-- Art. 24(2): a marking affixed after placing on the market.
#guard ({ beforePlacing := false } : Marking).lawful .machinery .a == false
-- Art. 23 with Art. 30 of Regulation 765/2008: an importer may not affix it.
#guard ({ affixing := { affixedBy := .importer } } : Marking).lawful .machinery .a == false
-- Art. 4(2): a prototype shown at a trade fair with a sign "not for sale until conforming".
#guard mayDisplay false true == true
#guard mayDisplay false false == false

/-! ## Emergency procedures (Arts. 25a to 25d) -/

-- Art. 25a: all three conditions are needed.
def fullEmergency : Emergency := { implementingAct := true, crisisRelevant := true, emergencyMode := true }
#guard fullEmergency.applies == true
#guard ({ implementingAct := true, crisisRelevant := true } : Emergency).applies == false
-- Art. 25c(6)(c): an authorisation running beyond the emergency mode.
#guard authorisationEndValid ⟨2028, 6, 30⟩ ⟨2028, 3, 31⟩ == false
-- Art. 25c(7): an emergency-authorised machine bears no CE marking.
#guard ({} : Marking).lawful .machinery .a true == false
-- Art. 25d(6): a machine placed during the mode keeps its presumption after the mode ends.
#guard emergencyPresumption ⟨2028, 1, 10⟩ ⟨2028, 3, 31⟩ ⟨2029, 1, 1⟩ false == true
#guard emergencyPresumption ⟨2028, 1, 10⟩ ⟨2028, 3, 31⟩ ⟨2029, 1, 1⟩ true == false
-- Art. 25d(5): a machine placed after the mode cannot rely on it.
#guard emergencyPresumption ⟨2028, 5, 1⟩ ⟨2028, 3, 31⟩ ⟨2028, 5, 1⟩ false == false

/-! ## Formal non-compliance (Art. 46) -/

-- Art. 46(1)(c): wrong notified body number on a lift, corrected promptly.
#guard formalMeasure .machinery [.notifiedBodyNumber] false == .requireEnd
-- Art. 46(2)(a): missing declaration of incorporation that persists.
#guard formalMeasure .partlyCompleted [.declarationOfIncorporation] true == .restrict
-- Art. 46(1): a declaration of incorporation is not a finding for complete machinery.
#guard formalMeasure .machinery [.declarationOfIncorporation] true == .noMeasure

/-! ## Repeals, safeguard rules and reuse of the Low Voltage Directive (Arts. 2(2)(p), 19, 51, 52) -/

-- Art. 52(1): a 2020 machine under the Directive found dangerous in 2026 is handled under
-- Chapter VI of the Regulation; in 2022, under Art. 11 of the Directive.
#guard safeguardRules ⟨2026, 5, 4⟩ == .regulationChapterVI
#guard safeguardRules ⟨2022, 5, 4⟩ == .directiveArt11
-- Art. 51: a national reference to Directive 2006/42/EC read in February 2027.
#guard referenceToRegulation .dir2006_42 ⟨2027, 2, 1⟩ == true
#guard referenceToRegulation .dir73_361 ⟨2026, 12, 1⟩ == false
#guard RepealedAct.dir2006_42.readWithCorrelationTable == true
-- Art. 2(2)(p)(i): a 230 V dishwasher under the Low Voltage Directive is outside this Regulation.
def dishwasher : LowVoltage.Equipment := { ratings := [LowVoltage.volts .ac 230] }
#guard scope { exclusion := some (electricalExclusion (.householdAppliance false) dishwasher false) } == .outside
-- Art. 2(2)(p)(i): a 24 V DC household appliance is outside the LVD; within this Regulation
-- unless the Radio Equipment Directive covers it.
def lowVoltAppliance : LowVoltage.Equipment := { ratings := [LowVoltage.volts .dc 24] }
#guard scope { exclusion := some (electricalExclusion (.householdAppliance false) lowVoltAppliance false) } == .within
#guard scope { exclusion := some (electricalExclusion (.householdAppliance false) lowVoltAppliance true) } == .outside
-- Art. 19: a request in 2035 about a 2027 delivery must be answered; one in 2038 need not.
#guard mustIdentify ⟨2027, 6, 1⟩ ⟨2035, 1, 1⟩ == true
#guard mustIdentify ⟨2027, 6, 1⟩ ⟨2038, 1, 1⟩ == false
-- Arts. 10(8), 11(8): digital declarations online.
#guard declarationOnlineUntil ⟨2027, 3, 1⟩ ⟨2045, 3, 1⟩ == ⟨2045, 3, 1⟩
#guard incorporationOnlineUntil ⟨2027, 3, 1⟩ == ⟨2037, 3, 1⟩

end EuLaw.InternalMarket.MachineryTests
