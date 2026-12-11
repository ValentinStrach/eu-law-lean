import EuLawLean.InternalMarket.LowVoltage

/-!
# Directive 2014/35/EU (Low Voltage Directive): tests

Realistic cases run through `EuLaw.InternalMarket.LowVoltage`: household appliances, battery
chargers, solar inverters and Annex II exclusions; importers and distributors; the cascade of
standards; the technical documentation, declaration and CE marking; the safeguard procedure and
the emergency procedures.
-/

namespace EuLaw.InternalMarket.LowVoltageTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.InternalMarket.LowVoltage

/-! ## Dates (Arts. 25 to 28) -/

-- Art. 28: entry into force on 18 April 2014.
#guard inForce == ⟨2014, 4, 18⟩
-- Arts. 26, 27: a lamp placed on the market on 1 March 2016 fell under Directive 2006/95/EC.
#guard regimeAt ⟨2016, 3, 1⟩ == .dir2006_95
#guard regimeAt ⟨2016, 4, 20⟩ == .dir2014_35
-- Art. 25: that lamp, compliant only with Directive 2006/95/EC, may still be sold in 2026.
#guard mayBeMadeAvailable ⟨2016, 3, 1⟩ false true
#guard !mayBeMadeAvailable ⟨2016, 5, 1⟩ false true

/-! ## Scope (Art. 1, Annex II) -/

-- A 230 V kettle is within the Directive.
def kettle : Equipment := {}
#guard inScope kettle
-- A 12 V DC garden light (with its mains adapter assessed separately) is outside.
def gardenLight : Equipment := { ratings := [volts .dc 12] }
#guard !inScope gardenLight
-- A 48 V AC (safety extra-low voltage) transformer output alone is outside; its 230 V input
-- brings the transformer within scope.
#guard !inScope { ratings := [volts .ac 48] }
#guard inScope { ratings := [volts .ac 48, volts .ac 230] }
-- A solar inverter with 1 100 V DC input and 400 V AC output is within scope.
#guard inScope { ratings := [volts .dc 1100, volts .ac 400] }
-- A 1 500 V DC string combiner box is within, a 1 800 V DC one is not.
#guard inScope { ratings := [volts .dc 1500] }
#guard !inScope { ratings := [volts .dc 1800] }
-- Annex II: an electricity meter, an X-ray machine and an ATEX motor are outside.
#guard !inScope { annexII := [.electricityMeter] }
#guard !inScope { ratings := [volts .ac 400], annexII := [.radiologyOrMedical] }
#guard !inScope { ratings := [volts .ac 400], annexII := [.explosiveAtmosphere] }
-- Annex II: a domestic socket outlet is outside, an industrial socket is inside.
#guard !inScope { annexII := [.plugOrSocket true] }
#guard inScope { ratings := [volts .ac 400], annexII := [.plugOrSocket false] }
-- Annex II: a custom-built evaluation kit for an R&D lab is outside; one sold to hobbyists is
-- inside.
#guard !inScope { annexII := [.evaluationKit true true true] }
#guard inScope { annexII := [.evaluationKit true false true] }
-- Annex II: radio-electrical interference is not a hazard covered by the Directive.
#guard !Phenomenon.radioInterference.covered

/-! ## Free movement and supply bodies (Arts. 4 and 5) -/

-- Art. 4, C-653/21: a national requirement that CE-marked air conditioners be hermetically
-- sealed to be sold for premises open to the public is precluded.
#guard art4Precludes { specificLocalRisk := true }
-- Art. 4: a measure against non-compliant equipment is not.
#guard !art4Precludes { equipmentComplies := false }
-- Art. 5: a grid operator may not demand stricter safety requirements.
#guard !supplyRequirementAllowed true

/-! ## Economic operators (Arts. 6 to 11) -/

-- Art. 10: a retailer selling a Chinese-made heater under its own brand is a manufacturer.
#guard effectiveRole .distributor true false == .manufacturer
#guard effectiveRole .importer false true == .manufacturer
-- Art. 6(3): documents of equipment placed on 15 May 2020 must be kept until 15 May 2030.
#guard retentionEnd ⟨2020, 5, 15⟩ == ⟨2030, 5, 15⟩
#guard mustKeep .manufacturer .technicalDocumentation ⟨2020, 5, 15⟩ ⟨2030, 5, 15⟩
#guard !mustKeep .manufacturer .technicalDocumentation ⟨2020, 5, 15⟩ ⟨2030, 5, 16⟩
-- Art. 8(8): the importer keeps the declaration, not the technical documentation.
#guard mustKeep .importer .declarationOfConformity ⟨2020, 5, 15⟩ ⟨2025, 1, 1⟩
#guard !mustKeep .importer .technicalDocumentation ⟨2020, 5, 15⟩ ⟨2025, 1, 1⟩
-- Art. 6(3): placed on 29 February 2024, kept until 28 February 2034.
#guard retentionEnd ⟨2024, 2, 29⟩ == ⟨2034, 2, 28⟩
-- Art. 11: a distributor supplied on 1 June 2021 must identify its supplier until 1 June 2031.
#guard mustIdentify ⟨2021, 6, 1⟩ ⟨2031, 6, 1⟩
#guard !mustIdentify ⟨2021, 6, 1⟩ ⟨2031, 6, 2⟩
-- Art. 7: a mandate covering documents, information, cooperation and CE marking is valid.
#guard mandateValid true [.keepDocuments, .provideInformation, .cooperate, .declarationAndCE]
-- Art. 7(1): an oral mandate, or one omitting cooperation, is not.
#guard !mandateValid false mandateMinimum
#guard !mandateValid true [.keepDocuments, .provideInformation]
-- Art. 8(2): an importer with a complete file may place the equipment.
#guard ({} : ImporterChecks).mayPlace
#guard !({ manufacturerContact := false } : ImporterChecks).mayPlace
-- Art. 9(2): a distributor of a hair dryer without instructions in the local language may not
-- sell it.
#guard !({ instructionsInLanguage := false } : DistributorChecks).mayMakeAvailable
-- Arts. 8(2), 9(2): before placing, an importer who suspects a risk holds back and informs.
#guard actionsBefore .importer true == [.holdBack, .informSupplier, .informAuthorities]
-- Arts. 6(8), 9(4): after placing.
#guard actionsAfter .manufacturer true == [.takeCorrectiveMeasures, .informAuthorities]
#guard actionsAfter .distributor false == [.ensureCorrectiveMeasures]

/-! ## Presumption of conformity (Arts. 12 to 14) -/

-- Art. 12: a toaster built to a harmonised standard whose reference is published.
#guard presumptionBasis {} == some .harmonised
-- Art. 13: no harmonised standard, an IEC standard published under Art. 13.
def iecOnly : StandardsSituation :=
  { harmonisedPublished := false, internationalPublished := true, compliesInternational := true }
#guard presumptionBasis iecOnly == some .international
-- Art. 14: neither, national standards of the Member State of manufacture, equivalent safety.
def nationalOnly : StandardsSituation :=
  { harmonisedPublished := false, compliesNational := true, equivalentSafety := true }
#guard presumptionBasis nationalOnly == some .national
-- Art. 14: not available once an IEC standard is published.
#guard presumptionBasis { nationalOnly with internationalPublished := true } == none
-- Art. 12: a standard covering only insulation and overload gives a partial presumption.
#guard presumedObjectives [.insulation, .overload] == [.insulation, .overload]
#guard !fullyPresumed [.insulation, .overload]
#guard fullyPresumed allObjectives
-- Art. 13(3): IEC provisions notified on 10 January 2025: objections until 10 April 2025.
#guard art13ObjectionEnd [] ⟨2025, 1, 10⟩ == (⟨2025, 4, 10⟩ : Date).toDays
-- Art. 13(3) with Reg. 1182/71: notified 30 November 2024, period would end on 28 February
-- 2025 (a Friday).
#guard art13ObjectionEnd [] ⟨2024, 11, 30⟩ == (⟨2025, 2, 28⟩ : Date).toDays

/-! ## Conformity assessment, declaration and CE marking (Arts. 6(2), 15 to 17) -/

-- Art. 6(2): Module A for every item.
#guard procedure kettle == .moduleA
-- Annex III point 2: a full file.
#guard ({} : TechnicalDocumentation).complete
-- Annex III point 2: without the risk assessment, incomplete.
#guard !({ riskAssessment := false } : TechnicalDocumentation).complete
-- Annex III point 2(d): no standard applied, other solutions described.
#guard ({ standardsInFull := false, otherSolutionsDescribed := true } : TechnicalDocumentation).complete
#guard mayDeclareAndMark {} true true
#guard !mayDeclareAndMark {} false true
-- Art. 15(2): the declaration must be in German for the German market.
#guard !({} : Declaration).wellFormed ["2014/35/EU"] ["de"]
#guard ({ languages := ["en", "de"] } : Declaration).wellFormed ["2014/35/EU"] ["de"]
-- Art. 17(1): marking on the data plate of a washing machine.
#guard ceMarkingOk {}
-- Art. 17(2): marking affixed after placing on the market.
#guard !ceMarkingOk { beforePlacing := false }
-- Art. 16 with Art. 30 of Regulation 765/2008: affixed by a distributor.
#guard !ceMarkingOk { affixing := { affixedBy := .distributor } }

/-! ## Safeguard procedure (Arts. 19 to 22) -/

-- Art. 19: an extension lead without earth continuity, not corrected in time, sold across the
-- Union.
def lead : Evaluation := { beyondTerritory := true }
#guard nationalSteps lead ==
  [.evaluate, .requireCorrection, .informResults, .provisionalMeasures, .informMeasures]
-- Art. 19(4): corrected in time, no provisional measures.
#guard nationalSteps { correctedInTime := true } == [.evaluate, .requireCorrection]
-- Art. 21: compliant equipment presenting a risk.
#guard nationalSteps { nonCompliant := false, compliantButRisk := true } ==
  [.evaluate, .requireRiskMeasures, .informImmediately]
-- Art. 19(7): information received on 3 March 2025, no objection: deemed justified from
-- 4 June 2025 (3 June 2025 is a Tuesday).
#guard art19ObjectionEnd [] ⟨2025, 3, 3⟩ == (⟨2025, 6, 3⟩ : Date).toDays
#guard !deemedJustified [] ⟨2025, 3, 3⟩ ⟨2025, 6, 3⟩ false
#guard deemedJustified [] ⟨2025, 3, 3⟩ ⟨2025, 6, 4⟩ false
#guard !deemedJustified [] ⟨2025, 3, 3⟩ ⟨2025, 9, 1⟩ true
-- Art. 20: the Union procedure on an objection; outcomes.
#guard unionProcedure true false
#guard art20Outcome true .failsObjectives == .allWithdraw
#guard art20Outcome true (.standardShortcoming .harmonised) == .allWithdrawAndStandardObjection
#guard art20Outcome false .failsObjectives == .measureWithdrawn
-- Art. 21(4): urgency.
#guard art21Procedure true == .immediatelyApplicable
-- Art. 22: no CE marking and no declaration.
def unmarked : FormalFacts := { ceAffixed := false, declarationDrawnUp := false }
#guard findings unmarked == [.ceMissing, .noDeclaration]
#guard art22Response unmarked false == .requireEnd
#guard art22Response unmarked true == .restrict
#guard art22Response {} true == .none

/-! ## Emergency procedures (Arts. 22a and 22b) -/

-- Art. 22a: without activation of the emergency mode, Arts. 22b and 22c do not apply.
#guard emergencyApplies {}
#guard !emergencyApplies { modeActive := false }
-- Art. 22b(1)(b): severe disruption restricting the use of published standards.
#guard art22bAvailable true false true
#guard !art22bAvailable false true true
-- Art. 22b(2): common specifications only without a relevant standard.
#guard art22bAlternative false == .commonSpecifications
-- Art. 22b(5): mode ends 30 June 2027: presumption on that day, not the day after.
#guard emergencyPresumption true ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩
#guard !emergencyPresumption true ⟨2027, 6, 30⟩ ⟨2027, 7, 1⟩
-- Art. 22b(6): a generator placed on 1 June 2027 stays deemed conforming.
#guard deemedConformingAfter true ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ false
#guard !deemedConformingAfter true ⟨2027, 7, 2⟩ ⟨2027, 6, 30⟩ false

end EuLaw.InternalMarket.LowVoltageTests
