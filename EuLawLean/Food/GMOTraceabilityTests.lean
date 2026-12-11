import EuLawLean.Food.GMOTraceability

/-!
# Tests for Regulation (EC) No 1830/2003 (traceability and labelling of GMOs)

Realistic cases for Arts. 2 to 6, 7, 9a, 11, 12 and 13.
-/

namespace EuLaw.Food.GMOTraceabilityTests

open EuLaw.Time EuLaw.Food EuLaw.Food.GMOTraceability

-- Art. 13(1): in force on 7 November 2003; Arts. 11 and 12 deadlines.
#guard entryIntoForce == ⟨2003, 11, 7⟩
#guard penaltiesNotificationDeadline == ⟨2004, 4, 18⟩
#guard reviewReportDeadline == ⟨2005, 10, 18⟩

-- Art. 11: penalties notified on 1 March 2004 comply; on 1 June 2004 too late.
#guard (⟨true, true, true, ⟨2004, 3, 1⟩⟩ : Penalties).compliant
#guard !(⟨true, true, true, ⟨2004, 6, 1⟩⟩ : Penalties).compliant
#guard !(⟨true, false, true, ⟨2004, 3, 1⟩⟩ : Penalties).compliant

-- Product fixtures.
def gmTortillaChips : Product :=
  { kind := .containsGMO, use := .directFood, traceBp := 10000, prePackaged := true }
def looseGmTomatoes : Product :=
  { kind := .containsGMO, use := .directFood, traceBp := 10000, offeredToFinalConsumer := true }
def cornflakesTrace : Product :=
  { kind := .containsGMO, use := .directFood, traceBp := 85, adventitious := true,
    prePackaged := true }
def cornflakesOver : Product := { cornflakesTrace with traceBp := 95 }
def soyaFeedCargo : Product :=
  { kind := .containsGMO, use := .directFeed, traceBp := 10000 }
def rapeseedForCrushing : Product :=
  { kind := .containsGMO, use := .directProcessing, traceBp := 90, adventitious := true }
def gmSeedBag : Product :=
  { kind := .containsGMO, use := .other, traceBp := 10000, prePackaged := true }
def soyaLecithin : Product :=
  { kind := .foodFromGMO, use := .directFood, traceBp := 10000 }
def gluten : Product :=
  { kind := .feedFromGMO, use := .directFeed, traceBp := 60, adventitious := true }
def insulin : Product :=
  { kind := .containsGMO, traceBp := 10000, authorisedMedicinal := true, prePackaged := true }

-- Art. 2: scope.
#guard gmTortillaChips.inScope && soyaLecithin.inScope && gluten.inScope
#guard !insulin.inScope
#guard !({ kind := .otherFromGMO, traceBp := 10000 } : Product).inScope

-- Art. 3: definitions.
#guard producedFromGMOs true false && !producedFromGMOs true true && !producedFromGMOs false false
#guard isOperator (.business 7) && !isOperator .finalConsumer
#guard isFirstStage 0 && !isFirstStage 2
#guard isPrePackaged true true false && !isPrePackaged true true true

-- Art. 4(6)(a): pre-packaged GM food is labelled on a label.
#guard labelPlacement {} gmTortillaChips == some .onLabel
-- Art. 4(6)(b): loose GM tomatoes: on or in connection with the display.
#guard labelPlacement {} looseGmTomatoes == some .onOrWithDisplay
-- Art. 4(6): the words.
#guard labelWords none == "This product contains genetically modified organisms"
#guard labelWords (some "maize") == "This product contains genetically modified maize"

-- Art. 4(8): 0.85 % adventitious GM maize in cornflakes is exempt; 0.95 % is not.
#guard !mustBeLabelled {} cornflakesTrace
#guard mustBeLabelled {} cornflakesOver
-- Art. 4(8) with a lower threshold of 0.5 % set under Regulation 1829/2003.
#guard mustBeLabelled { foodFeedBp := 50 } cornflakesTrace
-- Exactly 0.9 % adventitious is still exempt ("no higher than").
#guard !mustBeLabelled {} { cornflakesTrace with traceBp := 90 }
#guard mustBeLabelled {} { cornflakesTrace with traceBp := 91 }

-- Art. 4(1): a bulk feed cargo needs the written information but no label.
#guard art4Applies {} soyaFeedCargo && !mustBeLabelled {} soyaFeedCargo
-- Art. 4(7) with Art. 21(3) of Directive 2001/18/EC: rapeseed for crushing at 0.9 %, exempt.
#guard !art4Applies {} rapeseedForCrushing
#guard art4Applies {} { rapeseedForCrushing with traceBp := 91 }
-- Art. 4(7): GM seed, no threshold: labelled; with an assumed Art. 21(2) threshold of 0.5 %,
-- adventitious 0.3 % in conventional seed would be exempt.
#guard mustBeLabelled {} gmSeedBag
#guard !mustBeLabelled { otherBp := some 50 } { gmSeedBag with traceBp := 30, adventitious := true }

-- Art. 2(2): medicinal products are not labelled under this Regulation.
#guard !mustBeLabelled {} insulin

-- Art. 5: lecithin produced from GM soya needs Art. 5 information but no Art. 4 label.
#guard art5Applies {} soyaLecithin && !art4Applies {} soyaLecithin && !mustBeLabelled {} soyaLecithin
-- Art. 5(4): adventitious 0.6 % in corn gluten feed is exempt.
#guard !art5Applies {} gluten

-- Art. 4(1), 4(3): information fixtures.
def content : GMOContent := { present := ["MON-00810-6"] }
def mixture : GMOContent :=
  { present := ["MON-04032-6"], mixtureForDirectUse := true,
    usedInMixture := ["MON-04032-6", "DAS-44406-6", "MON-87701-2"] }
def firstNote : Art4Info := { written := true, statesGMO := true, identifiers := ["MON-00810-6"] }
def oralOnly : Art4Info := { firstNote with written := false }
def noIds : Art4Info := { firstNote with identifiers := [] }
def mixtureDecl : Art4Info :=
  { written := true, statesGMO := true, declarationOfUse := true,
    identifiers := ["MON-04032-6", "DAS-44406-6", "MON-87701-2"] }
def mixtureNoDecl : Art4Info := { mixtureDecl with declarationOfUse := false, identifiers := ["DAS-44406-6"] }

#guard firstNote.sufficient content
#guard !oralOnly.sufficient content
#guard !noIds.sufficient content
#guard mixtureDecl.sufficient mixture
#guard !mixtureNoDecl.sufficient mixture

-- Art. 4(2): a chain of three operators passing the note on; a trader dropping the identifiers.
#guard chainCompliant content [firstNote, firstNote, { firstNote with identifiers := ["MON-00810-6", "x"] }]
#guard !chainCompliant content [firstNote, noIds, firstNote]
#guard !chainCompliant content [noIds]

-- Art. 5(1)(a): a biscuit with soya lecithin (GM) and wheat flour (not GM).
def biscuit : List Component := [⟨"soya lecithin", true⟩, ⟨"wheat flour", false⟩]
#guard (⟨true, ["soya lecithin"], false⟩ : Art5Info).sufficient (some biscuit)
#guard !(⟨true, ["wheat flour"], false⟩ : Art5Info).sufficient (some biscuit)
-- Art. 5(1)(c): refined oil, no list of ingredients.
#guard (⟨true, [], true⟩ : Art5Info).sufficient none
#guard !(⟨true, ["soya oil"], false⟩ : Art5Info).sufficient none

-- Arts. 4(4), 5(2): five years from a transaction of 15 March 2021.
#guard retentionEnd ⟨2021, 3, 15⟩ == (⟨2026, 3, 15⟩ : Date).toDays
#guard mustStillHold ⟨2021, 3, 15⟩ ⟨2026, 3, 15⟩
#guard !mustStillHold ⟨2021, 3, 15⟩ ⟨2026, 3, 16⟩
-- 29 February 2024 transaction: held until 28 February 2029.
#guard retentionEnd ⟨2024, 2, 29⟩ == (⟨2029, 2, 28⟩ : Date).toDays

-- Art. 6: a retailer selling lot-numbered packs need not hold the information; the packer
-- (re-packaging) and the first seller must.
def retailer : LotFacts := { specificIdSystem := true, markedOnPackage := true, lotInfoHeld := true }
#guard !mustHoldInformation {} gmTortillaChips retailer
#guard mustHoldInformation {} gmTortillaChips { retailer with repackaging := true }
#guard mustHoldInformation {} gmTortillaChips { retailer with firstStage := true }
#guard mustHoldInformation {} gmTortillaChips { retailer with markedOnPackage := false }
#guard !mustHoldInformation {} cornflakesTrace { retailer with markedOnPackage := false }

-- Art. 9(2), 10(3): advisory procedure; Art. 9(3) register.
#guard guidanceProcedure == .advisory
#guard registerComplete [⟨"MON-00810-6", true, true, true⟩] ["MON-00810-6"]
#guard !registerComplete [⟨"MON-00810-6", true, true, true⟩] ["MON-00810-6", "DAS-01507-1"]

-- Art. 9a(2): first period to 26 July 2024; an opposition on 1 May 2024 came too late.
#guard delegationPeriodEnd 0 == ⟨2024, 7, 26⟩
#guard delegationExtended 0 (some ⟨2024, 5, 1⟩)
#guard !delegationExtended 0 (some ⟨2024, 4, 1⟩)
#guard delegationExtended 0 none

-- Art. 9a(3): revocation published 10 March 2025 takes effect 11 March 2025, or later date.
#guard revocationEffect ⟨2025, 3, 10⟩ none == ⟨2025, 3, 11⟩
#guard revocationEffect ⟨2025, 3, 10⟩ (some ⟨2025, 6, 1⟩) == ⟨2025, 6, 1⟩
#guard revocationEffect ⟨2025, 3, 10⟩ (some ⟨2025, 3, 1⟩) == ⟨2025, 3, 11⟩

-- Art. 9a(6): notified 15 January 2025: objection period to 15 March, or 15 May if extended.
#guard objectionEnd ⟨2025, 1, 15⟩ false == (⟨2025, 3, 15⟩ : Date).toDays
#guard objectionEnd ⟨2025, 1, 15⟩ true == (⟨2025, 5, 15⟩ : Date).toDays
#guard delegatedActInForce ⟨2025, 1, 15⟩ ⟨2025, 3, 16⟩ false false false
#guard !delegatedActInForce ⟨2025, 1, 15⟩ ⟨2025, 3, 16⟩ true false false
#guard delegatedActInForce ⟨2025, 1, 15⟩ ⟨2025, 2, 1⟩ false false true
#guard !delegatedActInForce ⟨2025, 1, 15⟩ ⟨2025, 6, 1⟩ false true false

end EuLaw.Food.GMOTraceabilityTests
