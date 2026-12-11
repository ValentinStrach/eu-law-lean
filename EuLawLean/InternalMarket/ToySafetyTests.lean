import EuLawLean.InternalMarket.ToySafety

/-!
# Directive 2009/48/EC (toy safety): tests

Realistic cases run through `EuLaw.InternalMarket.ToySafety`: the Annex I borderline products,
the duties of importers and distributors, CMR substances, Appendix C, migration limits and
fragrances, warnings, conformity assessment, the safeguard procedure and the switch to
Regulation (EU) 2025/2509.
-/

namespace EuLaw.InternalMarket.ToySafetyTests

open EuLaw.Time EuLaw.InternalMarket.ToySafety

/-! ## Scope (Art. 2, Annex I) -/

-- Art. 2(1): a teddy bear is a toy within the Directive.
#guard scope {} == .covered
-- Annex I point 2: a detailed scale model labelled "for collectors aged 14 and over" is not a
-- toy; without the indication it is.
#guard scope { annexI := some (.collectorsProduct true) } == .notAToy
#guard scope { annexI := some (.collectorsProduct false) } == .covered
-- Annex I point 3: a skateboard for children over 20 kg is sports equipment; one for an 18 kg
-- toddler is a toy.
#guard scope { annexI := some (.skatesOrSkateboard 25) } == .notAToy
#guard scope { annexI := some (.skatesOrSkateboard 18) } == .covered
-- Annex I point 4: saddle height 435 mm is a toy bicycle, 436 mm is not.
#guard scope { annexI := some (.bicycle 435) } == .covered
#guard scope { annexI := some (.bicycle 436) } == .notAToy
-- Annex I point 8: a 1 000-piece jigsaw is not a toy.
#guard scope { annexI := some (.puzzle 1000) } == .notAToy
-- Annex I point 9: an airsoft gun is not a toy, a water pistol is; a 150 cm bow is not.
#guard scope { annexI := some (.compressedGasGun false) } == .notAToy
#guard scope { annexI := some (.compressedGasGun true) } == .covered
#guard scope { annexI := some (.bow 150) } == .notAToy
#guard scope { annexI := some (.bow 100) } == .covered
-- Annex I point 10: percussion caps designed for toy pistols remain toys.
#guard scope { annexI := some (.percussionCaps true) } == .covered
-- Annex I point 12: a 230 V oven sold only for teaching is not a toy; a 12 V one is.
#guard scope { annexI := some (.functionalEducational 230 true) } == .notAToy
#guard scope { annexI := some (.functionalEducational 12 true) } == .covered
-- Annex I point 14: a game console is not a toy, a children's learning laptop is.
#guard scope { annexI := some (.electronicEquipment false) } == .notAToy
#guard scope { annexI := some (.electronicEquipment true) } == .covered
-- Annex I point 16: a baby soother is not a toy.
#guard scope { annexI := some .babySoother } == .notAToy
-- Art. 2(2)(a), (d): a public playground swing and a toy steam engine are excluded toys.
#guard scope { excludedToy := some .publicPlaygroundEquipment } == .excludedToy
#guard scope { excludedToy := some .steamEngine } == .excludedToy
-- Art. 2(1): a stress ball for adults is not a toy.
#guard scope { forPlayUnder14 := false } == .notAToy

/-! ## Economic operators (Arts. 4 to 9) -/

-- Art. 8: an importer selling under its own brand is the manufacturer.
#guard effectiveRole .importer true false == .manufacturer
-- Art. 8: a distributor that repaints a toy, affecting compliance, is the manufacturer.
#guard effectiveRole .distributor false true == .manufacturer
#guard effectiveRole .distributor false false == .distributor
-- Art. 4(3): placed on 15 March 2020, documents kept until 15 March 2030.
#guard retentionEnd ⟨2020, 3, 15⟩ == ⟨2030, 3, 15⟩
#guard mustKeep .manufacturer .technicalDocumentation ⟨2020, 3, 15⟩ ⟨2030, 3, 15⟩
#guard !mustKeep .manufacturer .technicalDocumentation ⟨2020, 3, 15⟩ ⟨2030, 3, 16⟩
-- Placed on 29 February 2020: the period ends on 28 February 2030.
#guard retentionEnd ⟨2020, 2, 29⟩ == ⟨2030, 2, 28⟩
-- Art. 6(8): the importer keeps a copy of the declaration, not the technical file itself.
#guard mustKeep .importer .declarationOfConformity ⟨2024, 1, 10⟩ ⟨2026, 12, 11⟩
#guard !mustKeep .importer .technicalDocumentation ⟨2024, 1, 10⟩ ⟨2026, 12, 11⟩
#guard !mustKeep .distributor .declarationOfConformity ⟨2024, 1, 10⟩ ⟨2026, 12, 11⟩
-- Art. 9: a retailer supplied on 10 May 2022 identifies its supplier until 10 May 2032.
#guard identificationEnd .distributor ⟨2021, 1, 4⟩ ⟨2022, 5, 10⟩ == ⟨2032, 5, 10⟩
#guard identificationEnd .manufacturer ⟨2021, 1, 4⟩ ⟨2022, 5, 10⟩ == ⟨2031, 1, 4⟩
-- Art. 5(2): drawing up the technical documentation cannot be delegated.
#guard !delegable .drawUpTechnicalDocumentation
#guard delegable .keepDocuments
-- Art. 6(2): an importer with complete checks may place the toy; without CE marking it may not.
#guard ImporterChecks.mayPlace {}
#guard !ImporterChecks.mayPlace { ceMarking := false }
#guard !ImporterChecks.mayPlace { reasonToBelieveNonConforming := true }
-- Art. 7(2): the importer's address is missing on an imported toy.
#guard !DistributorChecks.mayMakeAvailable { importerContact := some false }
#guard DistributorChecks.mayMakeAvailable {}
-- Arts. 4(8), 7(4): actions after discovering a risky non-conformity.
#guard requiredActions .distributor true true == [.ensureCorrectiveMeasures, .informAuthorities]
#guard requiredActions .manufacturer true false == [.takeCorrectiveMeasures]
#guard requiredActions .importer false true == []

/-! ## Chemical requirements (Annex II Part III) -/

-- Point 13: lead, 2,0 mg/kg in dry material, 0,5 in liquid, 23 in scraped-off material.
#guard migrationLimit .lead .dry == 2000
#guard migrationLimit .lead .liquid == 500
#guard migrationLimit .lead .scrapedOff == 23000
-- Point 13: chromium (VI) in scraped-off paint, 0,053 mg/kg.
#guard migrationLimit .chromiumVI .scrapedOff == 53
-- Finger paint (liquid) releasing 0,6 mg/kg lead fails; 0,4 mg/kg passes.
#guard !migrationOk .liquid false [(.lead, 600)]
#guard migrationOk .liquid false [(.lead, 400)]
-- Last paragraph of point 13: a large ride-on whose parts cannot be sucked or licked.
#guard migrationOk .liquid true [(.lead, 600)]
-- The same 0,6 mg/kg of lead is fine in a crayon (dry material).
#guard migrationOk .dry false [(.lead, 600), (.zinc, 1000000)]

-- Points 4(a), 5(a): CLP generic limits: carcinogen 1B 0,1 %, toxic for reproduction 1B 0,3 %,
-- category 2 carcinogen 1 %, reprotoxic 2 3 % (µg/kg).
#guard cmrLimitUgKg .carc .c1B none == 1000000
#guard cmrLimitUgKg .repr .c1B none == 3000000
#guard cmrLimitUgKg .carc .c2 none == 10000000
#guard cmrLimitUgKg .repr .c2 none == 30000000
def carc1B (ppmUgKg : Nat) : Constituent := { cmr := some (.carc, .c1B), contentUgKg := ppmUgKg }
-- Point 3, 4(a): 0,05 % of a category 1B carcinogen is allowed, 0,2 % is not.
#guard (carc1B 500000).cmrOk
#guard !(carc1B 2000000).cmrOk
-- Point 4(a) "equal to or smaller": exactly 0,1 % is allowed.
#guard (carc1B 1000000).cmrOk
-- Point 4(b): inaccessible inside a sealed battery compartment.
#guard ({ carc1B 2000000 with inaccessible := true } : Constituent).cmrOk
-- Point 4(a) with a specific concentration limit of 0,01 %.
#guard !({ carc1B 500000 with sclUgKg := some 100000 } : Constituent).cmrOk
-- Points 6 and Appendix A: nickel (CMR 2) in a stainless steel axle.
def nickelAxle : Constituent :=
  { cmr := some (.carc, .c2), contentUgKg := 80000000, nickelInStainlessSteel := true }
#guard nickelAxle.cmrOk

-- Appendix C: entries.
#guard appendixCLimit .tcep .any .contentMgKg == some 5000
#guard appendixCLimit .formaldehyde .textile .contentMgKg == some 30000
#guard appendixCLimit .formaldehyde .waterBased .contentMgKg == some 10000
#guard appendixCLimit .bisphenolA .any .migrationMgL == some 40
#guard appendixCLimit .methylisothiazolinone .aqueous .contentMgKg == some 250
#guard appendixCLimit .aniline .fingerPaint .contentMgKg == some 10000
#guard appendixCLimit .aniline .fingerPaintAfterCleavage .contentMgKg == some 30000
#guard appendixCLimit .tcep .any .migrationMgL == none

-- TCEP at 8 mg/kg in the foam of a soft toy, classified (as an input) toxic for reproduction 1B.
def tcepFoam : Constituent :=
  { cmr := some (.repr, .c1B), contentUgKg := 8000, appendixCLimit := some 5000,
    appendixCMeasured := 8000 }
-- Fine in a toy for children aged 6 (8 mg/kg is far below 0,3 %) ...
#guard constituentOk false tcepFoam
-- ... but not in a cuddly toy for babies: Appendix C caps TCEP at 5 mg/kg.
#guard !constituentOk true tcepFoam
-- At 4 mg/kg it is acceptable in both (point 7 disapplies points 3 to 5).
#guard constituentOk true { tcepFoam with contentUgKg := 4000, appendixCMeasured := 4000 }

-- A baby rattle and the same design marketed for children aged 4.
def rattle : Toy :=
  { under36 := true, constituents := [tcepFoam], material := .dry,
    migration := [(.lead, 1000)] }
#guard !rattle.complies
#guard ({ rattle with under36 := false } : Toy).complies
-- Point 8: a rubber teether releasing 0,06 mg/kg nitrosamines.
def teether : Toy := { forMouth := true, nitrosaminesUgKg := 60 }
#guard !teether.complies
#guard ({ teether with forMouth := false } : Toy).complies
#guard ({ teether with nitrosaminesUgKg := 40 } : Toy).complies
-- Annex II Part I, point 4(d): detachable small eyes on a baby's plush toy.
#guard !({ under36 := true, swallowableParts := true } : Toy).complies
#guard ({ swallowableParts := true } : Toy).complies
-- Annex II Part V, point 2: a baby's textile toy that cannot be washed.
#guard !({ under36 := true, cleanable := false } : Toy).complies
-- Annex II Part IV, point 1: 24 V is the maximum.
#guard ({ voltage := 24 } : Toy).complies
#guard !({ voltage := 36 } : Toy).complies

-- Point 11: chenopodium oil (first list, entry 5) as an unavoidable trace of 50 mg/kg.
def chenopodium (ugKg : Nat) (unavoidable : Bool) : FragrancePresence :=
  { fragrance := .prohibited 5, contentUgKg := ugKg, technicallyUnavoidable := unavoidable }
#guard fragranceOk false none (chenopodium 50000 true)
#guard !fragranceOk false none (chenopodium 150000 true)
#guard !fragranceOk false none (chenopodium 50000 false)
-- Point 11 third paragraph: linalool (entry 9) at 200 mg/kg must be named.
def linalool (named : Bool) : FragrancePresence :=
  { fragrance := .toBeLabelled 9, contentUgKg := 200000, named := named }
#guard fragranceOk false none (linalool true)
#guard !fragranceOk false none (linalool false)
-- Entry 10 of the second list was deleted by Directive 2020/2089.
def deletedEntry : FragrancePresence :=
  { fragrance := .toBeLabelled 10, contentUgKg := 0, named := true }
#guard !fragranceOk false none deletedEntry
-- Point 12: benzyl alcohol (entry 43) in a perfume-making kit for children aged 8.
def kit : Point12Game := {}
#guard fragranceOk false (some kit) { fragrance := .prohibited 43, contentUgKg := 1000000 }
#guard !fragranceOk true (some kit) { fragrance := .prohibited 43, contentUgKg := 1000000 }
-- Atranol (entry 56) is outside point 12.
#guard !fragranceOk false (some kit) { fragrance := .prohibited 56, contentUgKg := 1000000 }

/-! ## Warnings (Art. 11, Annex V) -/

def aquaticText : String :=
  "Only to be used in water in which the child is within its depth and under adult supervision"
#guard WarningCategory.text .aquaticToy == aquaticText
def chemistrySetText : String :=
  "Not suitable for children under 10 years. For use under adult supervision"
#guard WarningCategory.text (.chemicalToy 10) == chemistrySetText
#guard !WarningCategory.asWorded .notForUnder36
#guard WarningCategory.asWorded .toyInFood
-- Annex V Part B, point 1: a chemistry set is manifestly unsuitable for babies.
#guard !under36WarningRequired true true
#guard under36WarningRequired true false
-- Art. 11(1) third subparagraph: a baby rattle may not say "not suitable under 36 months".
#guard !warningAllowed true .notForUnder36
#guard warningAllowed false .notForUnder36
#guard warningHeading 2 == "Warnings"
#guard UserLimitations.valid { minAge := some 3 }
#guard !UserLimitations.valid {}

/-! ## CE marking and conformity assessment (Arts. 16 to 21) -/

-- Art. 17(1): a set of marbles may carry the marking on a leaflet.
#guard ceMarkingOk { smallToy := true } [.labelOrLeaflet] true
#guard !ceMarkingOk {} [.labelOrLeaflet] true
-- Art. 17(1) second subparagraph: hidden by packaging, so also on the packaging.
#guard !ceMarkingOk { hiddenByPackaging := true } [.toy] true
#guard ceMarkingOk { hiddenByPackaging := true } [.toy, .packaging] true
-- Art. 17(2): affixed after placing on the market.
#guard !ceMarkingOk {} [.toy] false
-- Art. 16(4): a prototype at the Nuremberg toy fair with a sign.
#guard mayBeShownAtFair false true
-- Art. 19: standards applied in full: Module A; no standard for a new magnetic toy: B + C.
#guard procedure {} == .moduleA
#guard procedure { standardsExist := false } == .moduleBC
#guard procedure { restricted := true } == .moduleBC
#guard procedure { thirdPartyWanted := true } == .moduleBC
#guard (techDocItems .moduleA false).contains .testReportsModuleA
#guard !(techDocItems .moduleA false).contains .typeCertificateModuleBC
-- Art. 21(3): request on 1 December 2026, 30 days, ends on 31 December 2026 (Thursday).
#guard docRequestDeadline [] ⟨2026, 12, 1⟩ false 0 == ⟨2026, 12, 31⟩
-- Serious and immediate risk: five days, ends on Sunday 6 December, moved to Monday 7.
#guard docRequestDeadline [] ⟨2026, 12, 1⟩ true 5 == ⟨2026, 12, 7⟩
-- Art. 20(4): certificate issued on 1 March 2022 must be reviewed by 1 March 2027.
#guard nextReviewDue ⟨2022, 3, 1⟩ == ⟨2027, 3, 1⟩
#guard reviewRequired ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ false
#guard !reviewRequired ⟨2022, 3, 1⟩ ⟨2027, 2, 28⟩ false
#guard reviewRequired ⟨2022, 3, 1⟩ ⟨2023, 6, 1⟩ true
-- Regulation 2025/2509 Art. 57(3): valid on 31 January 2031, not on 1 February 2031.
def cert : Certificate := { issued := ⟨2028, 9, 1⟩ }
#guard cert.validOn ⟨2031, 1, 31⟩
#guard !cert.validOn ⟨2031, 2, 1⟩
#guard !({ cert with expiry := some ⟨2029, 6, 30⟩ } : Certificate).validOn ⟨2029, 7, 1⟩
#guard !({ cert with withdrawn := true } : Certificate).validOn ⟨2029, 7, 1⟩
#guard !mayGrantCertificate true

/-! ## Safeguard procedure (Arts. 42 to 45) -/

-- Art. 42(7): information received on 10 March 2026, objections until 10 June 2026.
#guard objectionDeadline [] ⟨2026, 3, 10⟩ == ⟨2026, 6, 10⟩
#guard outcome [] ⟨2026, 3, 10⟩ (some ⟨2026, 6, 10⟩) false none == .pending
#guard outcome [] ⟨2026, 3, 10⟩ (some ⟨2026, 6, 11⟩) false none == .deemedJustified
#guard outcome [] ⟨2026, 3, 10⟩ none true (some false) == .unjustified
-- Received on 13 March 2026: three months end on Saturday 13 June, moved to Monday 15 June.
#guard objectionDeadline [] ⟨2026, 3, 13⟩ == ⟨2026, 6, 15⟩
#guard consequences .justified true == [.allMemberStatesRestrict, .standardsCommittee]
#guard consequences .unjustified false == [.measureWithdrawn]
-- Art. 44: a Safety Gate notification with the Directive flag and the evidence suffices.
#guard !separateNotificationNeeded true true true
#guard separateNotificationNeeded true false true
-- Art. 45: missing CE marking: first a request, then restrictions.
#guard formalStep .ceMissing false == .requireEnd
#guard formalStep .ceMissing true == .restrictOrProhibit

/-! ## Dates and Regulation 2025/2509 -/

#guard acceptedRegimes ⟨2010, 5, 1⟩ == [.dir88_378]
#guard acceptedRegimes ⟨2012, 1, 1⟩ == [.dir2009_48, .dir2009_48OldChemistry]
#guard acceptedRegimes ⟨2026, 12, 11⟩ == [.dir2009_48]
#guard acceptedRegimes ⟨2030, 7, 31⟩ == [.dir2009_48]
#guard acceptedRegimes ⟨2030, 8, 1⟩ == [.reg2025_2509]
#guard safeguardRules ⟨2030, 7, 31⟩ == .directive
#guard safeguardRules ⟨2030, 8, 1⟩ == .regulationChapterVIII

end EuLaw.InternalMarket.ToySafetyTests
