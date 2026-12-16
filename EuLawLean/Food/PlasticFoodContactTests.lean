import EuLawLean.Food.PlasticFoodContact

/-!
# Tests: Regulation (EU) No 10/2011 on plastic food contact materials

Concrete cases for the market conditions (Art. 4), the Union list (Arts. 5 and 6), the
migration limits (Arts. 11 and 12), layers (Art. 13), declarations (Art. 15), the expression
of results (Art. 17), the toxicological assessment (Art. 19) and the entry into force
(Art. 23).
-/

namespace EuLaw.Food.PlasticFoodContact

open EuLaw.Time

/-! ## Arts. 3a to 6: purity, market conditions, authorised substances -/

#guard highPurity { constituentsMatchIdentity := true, onlyMinorImpurities := true } == true
#guard highPurity { constituentsMatchIdentity := true, onlyMinorImpurities := false } == false
#guard mayBePlaced { generalSafety := true, labelled := true, traceable := false, goodManufacturingPractice := true, compositional := true, recycledScopeApplies := false, recycledCompliant := true } == false
#guard mayBePlaced { generalSafety := true, labelled := true, traceable := true, goodManufacturingPractice := true, compositional := true, recycledScopeApplies := true, recycledCompliant := false } == false
#guard mayUse false true == true
#guard mayUse false false == false

/-! ## Arts. 11 to 13: migration limits and layers -/

#guard withinSML 60 60 == true
#guard withinSML 61 60 == false
#guard noMigrationDetected 9 == true
#guard noMigrationDetected 10 == false
#guard withinSML 10 overallMigrationLimit == true
#guard withinSML 11 overallMigrationLimit == false
#guard withinSML 61 infantOverallLimit == false
#guard layerExempt true true == false
#guard layerExempt true false == true

/-! ## Arts. 14a to 19: labelling, declaration, ratios, assessment -/

#guard repeatedUseLabelled false == false
#guard declarationValid { written := true, identifiesProduct := true, statesCompliance := true } == true
#guard declarationRequired true == false
#guard declarationRequired false == true
#guard documentsAvailable false == false
#guard mayUseDefaultRatio 6 == true
#guard mayUseDefaultRatio 5 == false
#guard capsInMgPerArticle false == true
#guard capsInMgPerArticle true == false
#guard toxicologicallyCompliant false true == false

/-! ## Arts. 20 to 23: entry into force -/

#guard inForce.toDays == (⟨2011, 2, 4⟩ : Date).toDays
#guard inForce.toDays < appliesFrom.toDays

end EuLaw.Food.PlasticFoodContact
