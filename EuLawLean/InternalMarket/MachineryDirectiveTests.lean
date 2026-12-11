import EuLawLean.InternalMarket.MachineryDirective

/-!
# Directive 2006/42/EC (machinery): tests

Realistic cases run through `EuLaw.InternalMarket.MachineryDirective`: scope and exclusions,
the definitions of machinery and safety components, the conformity assessment routes for
Annex IV machinery, declarations, the CE marking, the safeguard clause and the switch to
Regulation (EU) 2023/1230.
-/

namespace EuLaw.InternalMarket.MachineryDirectiveTests

open EuLaw.Time EuLaw.InternalMarket.MachineryDirective

/-! ## Dates and repeal -/

-- Art. 28: entry into force on 29 June 2006.
#guard inForce == ⟨2006, 6, 29⟩
-- Art. 26(1): a saw placed on 28 December 2009 fell under Directive 98/37/EC.
#guard regimeAt ⟨2009, 12, 28⟩ == .dir98_37
#guard regimeAt ⟨2009, 12, 29⟩ == .dir2006_42
-- Art. 51(2) of Regulation 2023/1230 as corrected: 19 January 2027 is the last day.
#guard regimeAt ⟨2027, 1, 19⟩ == .dir2006_42
#guard regimeAt ⟨2027, 1, 20⟩ == .reg2023_1230
-- The date as first published (14 January 2027) no longer marks the switch.
#guard regimeAt repealDateAsPublished == .dir2006_42
-- Art. 52(1): a lathe placed in December 2026 under the Directive may still be sold in 2035.
#guard mayBeMadeAvailable ⟨2026, 12, 1⟩ ⟨2035, 6, 1⟩ true false
-- A lathe placed in February 2027 must conform to the Regulation.
#guard !mayBeMadeAvailable ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ true false
-- Art. 52(1), second sentence: a safeguard step of 30 June 2023 followed Art. 11, one of
-- 19 July 2023 Chapter VI of the Regulation.
#guard safeguardProcedure ⟨2023, 6, 30⟩ == .art11
#guard safeguardProcedure ⟨2023, 7, 19⟩ == .regulationChapterVI
-- Art. 27: a nail gun conforming to national rules could be allowed on 29 June 2011, not later.
#guard cartridgeNationalAllowed ⟨2011, 6, 29⟩ true true
#guard !cartridgeNationalAllowed ⟨2011, 6, 30⟩ true true

/-! ## Scope (Art. 1) -/

-- Art. 1(1)(a): an industrial robot is in scope.
#guard inScope {}
-- Art. 1(2)(e): a crane mounted on a lorry is in scope; the lorry itself is not.
#guard inScope { exclusion := some (.transport .motorVehicle true) }
#guard !inScope { exclusion := some (.transport .motorVehicle false) }
-- Art. 1(2)(e): a winch mounted on a rally car is excluded.
#guard !inScope { exclusion := some (.transport .competitionVehicle true) }
-- Art. 1(2)(f): a deck crane on a seagoing ship is excluded.
#guard !inScope { exclusion := some .seagoing }
-- Art. 1(2)(h): a test rig used permanently in a laboratory is in scope.
#guard inScope { exclusion := some (.laboratoryResearch false) }
#guard !inScope { exclusion := some (.laboratoryResearch true) }
-- Art. 1(2)(c): nuclear machinery without a risk of radioactive emission is in scope.
#guard inScope { exclusion := some (.nuclear false) }
-- Art. 1(2)(j): stage machinery moving performers is excluded.
#guard !inScope { exclusion := some .movingPerformers }
-- Art. 1(2)(k): an office shredder covered by the low voltage Directive is excluded.
#guard !inScope { exclusion := some (.lowVoltage .officeMachinery true) }
-- Art. 1(2)(l): a high-voltage transformer is excluded.
#guard !inScope { exclusion := some (.highVoltage .transformers) }
-- Art. 1(2)(a): an identical spare light curtain from the original manufacturer is excluded;
-- the exclusion does not apply to a whole machine.
#guard !inScope { kind := .safetyComponent, exclusion := some (.spareSafetyComponent true true) }
#guard inScope { kind := .machinery, exclusion := some (.spareSafetyComponent true true) }

/-! ## Definitions (Art. 2) -/

-- Art. 2(a): a powered conveyor is machinery; a robot arm without end effector is partly
-- completed machinery; a gearbox drive system is partly completed machinery.
#guard classifyAssembly {} == some .machinery
#guard classifyAssembly { specificApplication := false } == some .partlyCompleted
#guard classifyAssembly { isDriveSystem := true, specificApplication := true } == some .partlyCompleted
-- Art. 2(a), fifth indent: a manual chain hoist is machinery; a hand-cranked pencil sharpener
-- is not.
#guard classifyAssembly { drive := .manualLifting } == some .machinery
#guard classifyAssembly { drive := .manualOther } == none
-- Art. 2(a): a single rigid part with no moving component is not machinery.
#guard classifyAssembly { linkedPartsOneMoves := false } == none
-- Art. 2(b): a front loader fitted by the farmer to a tractor is interchangeable equipment;
-- a drill bit is a tool.
#guard isInterchangeableEquipment true true false
#guard !isInterchangeableEquipment true true true
-- Art. 2(c): a light curtain sold separately is a safety component.
#guard isSafetyComponent {} (some .presenceSensing)
-- Art. 2(c): a component needed for the machinery to function is not.
#guard !isSafetyComponent { notNecessaryToFunction := false } none
-- Art. 2(d): a sling is a lifting accessory; a hook fixed to the crane is not.
#guard isLiftingAccessory true false false false
#guard !isLiftingAccessory false false true true

/-! ## Annex IV and conformity assessment (Art. 12) -/

-- Annex IV point 9: a press brake with 10 mm travel at 50 mm/s and manual loading is listed.
#guard pressInAnnexIV true 100 500
-- A press with automatic loading is not.
#guard !pressInAnnexIV false 100 500
-- Annex IV point 17: a scissor lift with a 2.5 m platform is not listed, a 4 m one is.
#guard !personLiftInAnnexIV 250
#guard personLiftInAnnexIV 400
-- Art. 12(2): a packaging machine outside Annex IV: internal checks only.
#guard allowedProcedures {} == [.internalChecks]
-- Art. 12(3): a table saw built fully to harmonised standards covering every requirement.
#guard allowedProcedures ⟨some .circularSaw, true, true⟩ ==
  [.internalChecks, .typeExamination, .fullQualityAssurance]
-- Art. 12(4): a vehicle lift with no harmonised standard: type-examination or full QA.
#guard allowedProcedures ⟨some .vehicleServicingLift, false, false⟩ ==
  [.typeExamination, .fullQualityAssurance]
-- Art. 12(4): standards applied fully but not covering all requirements.
#guard route ⟨some .logicUnit, true, false⟩ == .art12_4
-- Art. 5(1): a chainsaw self-certified without full standards may not be placed.
#guard !(({} : MachineryChecklist).mayPlace ⟨some .chainsaw, false, false⟩)
-- With an EC type-examination it may.
#guard ({ procedure := some .typeExamination } : MachineryChecklist).mayPlace ⟨some .chainsaw, false, false⟩
-- Art. 5(1)(e): no declaration, no placing.
#guard !(({ declaration := false } : MachineryChecklist).mayPlace {})

/-! ## Certificates and retention (Annexes II, VII, IX, X) -/

-- Annex IX point 9.3: a certificate issued on 15 March 2022 must be reviewed by 15 March 2027;
-- it is still valid that day (after the repeal) but not the next.
#guard certificateExpiry ⟨2022, 3, 15⟩ == ⟨2027, 3, 15⟩
#guard certificateValid ⟨2022, 3, 15⟩ ⟨2027, 3, 15⟩
#guard !certificateValid ⟨2022, 3, 15⟩ ⟨2027, 3, 16⟩
-- Art. 51(2) of Regulation 2023/1230: no renewal under the Directive in March 2027.
#guard !renewalPossible ⟨2027, 3, 1⟩
#guard renewalPossible ⟨2026, 11, 1⟩
-- Annex IX point 4: copies kept until 15 March 2037.
#guard certificateRetentionEnd ⟨2022, 3, 15⟩ == ⟨2037, 3, 15⟩
-- Annex II point 2: last unit made on 30 June 2026, declaration kept until 30 June 2036.
#guard tenYearRetentionEnd ⟨2026, 6, 30⟩ == ⟨2036, 6, 30⟩
-- Annex X point 3.3: full reassessment three years after 1 October 2024.
#guard qaReassessmentDue ⟨2024, 10, 1⟩ == ⟨2027, 10, 1⟩

/-! ## Declarations (Art. 13, Annex II) -/

/-- Annex II Part 1 Section A: a declaration for a type-examined machine. -/
def fullDoC : List ConformityParticular :=
  [.manufacturer, .technicalFileCompiler, .description, .conformitySentence, .typeExaminationBody,
    .harmonisedStandards, .placeAndDate, .signatory]

-- Annex II Part 1 Section A: a type-examined machine's declaration must name the notified body.
#guard declarationComplete .typeExamination true false fullDoC
#guard !declarationComplete .typeExamination true false (fullDoC.erase .typeExaminationBody)
-- After internal checks, the same declaration without the notified body is complete.
#guard declarationComplete .internalChecks true false (fullDoC.erase .typeExaminationBody)
-- After full QA the approving body must be named.
#guard !declarationComplete .fullQualityAssurance true false fullDoC

/-- Annex II Part 1 Section B: a full declaration of incorporation. -/
def incorporation : List IncorporationParticular :=
  [.manufacturer, .documentationCompiler, .description, .requirementsApplied,
    .transmissionUndertaking, .notIntoServiceStatement, .placeAndDate, .signatory]

-- Annex II Part 1 Section B: complete declaration of incorporation for a robot arm.
#guard incorporationComplete true incorporation
-- Without the undertaking to transmit information it is incomplete.
#guard !incorporationComplete true (incorporation.erase .transmissionUndertaking)
-- Art. 13(1): no assembly instructions, no placing; Art. 6(2) free movement rests on the
-- declaration of incorporation.
#guard !PartlyCompletedChecklist.mayPlace { assemblyInstructions := false }
#guard freeMovementPartlyCompleted { assemblyInstructions := false }
-- Art. 5(1)(f), (2): CE marking for machinery, not for partly completed machinery.
#guard ceRequired .liftingAccessory
#guard !ceRequired .partlyCompleted
-- Art. 13(2): once incorporated, the documents join the final technical file.
#guard incorporationDocsLocation true == .finalTechnicalFile

/-! ## Presumption, trade fairs, Art. 3 -/

-- Art. 7(1): CE marking and declaration give a presumption of conformity.
#guard presumedCompliant true true
#guard !presumedCompliant true false
-- Art. 7(2): a harmonised standard covering 1.1.6, 1.6.1 and 1.6.2 gives a presumption for
-- those sections.
#guard presumedForRequirement true true ["1.1.6", "1.6.1", "1.6.2"] "1.6.1"
-- Art. 6(3): a prototype shown at a fair with a sign, demonstrated with safety measures.
#guard mayShowNonConforming true true true
#guard !mayShowNonConforming false false false
-- Art. 3: a hazard covered more specifically by another Directive implemented on 1 January 2010
-- is no longer governed by this Directive after that date.
#guard !appliesToHazard (some ⟨2010, 1, 1⟩) ⟨2015, 1, 1⟩
#guard appliesToHazard none ⟨2015, 1, 1⟩

/-! ## CE marking (Arts. 16, 17, Annex III) -/

-- Annex III: a 5 mm marking after internal checks is lawful.
#guard ({} : MachineryCE).lawful .internalChecks
-- Annex III: a 3 mm marking on a full-size press is not; on a small hand tool it is.
#guard !(({ affixing := { heightTenthMm := 30 } } : MachineryCE).lawful .typeExamination)
#guard ({ affixing := { heightTenthMm := 30 }, smallScale := true } : MachineryCE).lawful .typeExamination
-- Annex III: full QA requires the notified body number after the CE marking.
#guard ({ notifiedBodyNumber := true } : MachineryCE).lawful .fullQualityAssurance
-- Art. 30(1) of Regulation 765/2008: an importer may not affix the marking.
#guard !(({ affixing := { affixedBy := .importer } } : MachineryCE).lawful .internalChecks)
-- Annex III: away from the manufacturer's name.
#guard !(({ nearManufacturerName := false } : MachineryCE).lawful .internalChecks)
-- Art. 17(1)(b): a CE-marked mixer without declaration does not conform.
#guard markingNonConforming { declaration := false }
-- Art. 17(1)(c): a "CF" logo likely to be confused with CE.
#guard markingNonConforming { prohibitedMarking := true }
-- Art. 17(1)(b): crisis-authorised machinery without CE marking but with declaration conforms.
#guard !markingNonConforming { crisisAuthorised := true, ceAffixed := false }
-- Art. 17(1): a conforming machine.
#guard !markingNonConforming {}
-- Art. 17(2), (3): first conformity, then restriction under Art. 11.
#guard markingStep true false == .bringIntoConformity
#guard markingStep true true == .restrictUnderArt11
#guard markingStep false true == .none

/-! ## Safeguard clause (Arts. 9 to 11), Art. 14 -/

-- Art. 11(1), C-694/21 P: a Member State must act against dangerous CE-marked machinery even
-- though other Member States found it compliant.
#guard mustTakeMeasures { otherStatesFoundCompliant := true }
-- Art. 11(1): misuse outside reasonably foreseeable conditions does not trigger the clause.
#guard !mustTakeMeasures { intendedOrForeseeableUse := false }
-- Art. 11(4): a shortcoming in the standard, maintained by the Member State, goes to Art. 10.
#guard triggersArt10 .standardShortcoming true
#guard !triggersArt10 .standardShortcoming false
-- Art. 11(5): action against whoever affixed the CE marking.
#guard actionAgainstAffixer true true
-- Art. 10: withdrawing the reference ends the presumption; maintaining with restriction keeps it.
#guard !StandardDecision.keepsPresumption .withdraw
#guard StandardDecision.keepsPresumption .maintainWithRestriction
#guard StandardDecision.all.length == 6
-- Art. 14(6): corrective measures save the certificate.
#guard certificateAction true true == .keep
#guard certificateAction true false == .suspendWithdrawOrRestrict
-- Art. 14(8): a seriously failing body loses its notification.
#guard mustWithdrawNotification false true

/-! ## Delegation and emergency procedures (Arts. 21a, 21b, 21d) -/

-- Art. 21a(2): the second period ends on 26 July 2029, report due 26 October 2028.
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩
#guard delegationReportDue 1 == ⟨2028, 10, 26⟩
-- Art. 21a(6): notified on 10 March 2026, extended objection period ends 10 August 2026.
#guard objectionEnd ⟨2026, 3, 10⟩ true == ⟨2026, 8, 10⟩
#guard objectionEnd ⟨2026, 3, 10⟩ false == ⟨2026, 6, 10⟩
-- Art. 21b: no designation as crisis-relevant goods, no emergency procedure.
#guard !emergencyApplies { designated := false }
-- Art. 21d(4): an Austrian authorisation recognised by Germany, before any Union extension.
#guard authorisationValidIn "DE" "AT" ["DE"] false
#guard !authorisationValidIn "FR" "AT" ["DE"] false
#guard authorisationValidIn "FR" "AT" [] true
-- Art. 21d(6)(c): end date beyond the emergency mode is unlawful.
#guard !authorisationEndLawful ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩
-- Art. 21d(7): a crisis-authorised ventilator assembly line bearing the CE marking.
#guard crisisMarkingBreach { crisisAuthorised := true }

end EuLaw.InternalMarket.MachineryDirectiveTests
