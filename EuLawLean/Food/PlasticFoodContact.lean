import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Plastic materials and articles in contact with food: Regulation (EU) No 10/2011

Source: Commission Regulation (EU) No 10/2011 of 14 January 2011 on plastic materials and
articles intended to come into contact with food, OJ L 12, 15.1.2011, p. 1, CELEX
32011R0010, ELI <https://eur-lex.europa.eu/eli/reg/2011/10/oj>, consolidated version
02011R0010-20260714 (amended many times, the latest amendments in force on that date),
retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: a specific measure within Art. 5 of Regulation 1935/2004, with requirements for
  the manufacture and marketing of plastic materials and articles for food contact.
* Art. 2: the scope, by categories of plastic materials and articles (single plastics,
  multi-layer plastics, printed or coated ones, gaskets in caps and closures).
* Art. 3: definitions, including plastic materials and articles with plastic layers.
* Art. 3a: a high degree of purity, with constituents corresponding to the identity and at
  most minor impurities.
* Art. 4: placing on the market only if compliant with Art. 3 of Regulation 1935/2004,
  labelled (Art. 15), traceable (Art. 17), manufactured under good manufacturing practice
  (Regulation 2023/2006), compliant with the compositional and declaration requirements of
  this Regulation, and with Regulation 2022/1616 where it applies.
* Art. 5: only the substances of the Union list (Annex I), which contains monomers or other
  starting substances, additives except colorants, polymer production aids except solvents,
  and macromolecules from microbial fermentation.
* Art. 6: derogations for substances not in the Union list.
* Art. 8: substances of a high degree of purity and not endangering health.
* Art. 9: restrictions and specifications (specific migration limits, other restrictions).
* Art. 10: the restrictions of Annex II.
* Art. 11: specific migration limits in mg of substance per kg of food (Annex I); additives
  also authorised as food additives or flavourings must have no technical effect and respect
  the stricter of the two sets of restrictions; where no migration is permitted, a detection
  limit of 0,01 mg/kg applies unless otherwise set.
* Art. 12: overall migration limit of 10 mg of total constituents per dm2 of contact
  surface; 60 mg/kg of food simulant for food for infants and young children.
* Art. 13: each plastic layer complies, but a non-contact layer behind a functional barrier
  may not comply except for vinyl chloride monomer.
* Art. 14: the same for multi-material multi-layer materials.
* Art. 14a: labelling of articles for repeated use.
* Art. 15: a written declaration of compliance at stages other than retail.
* Art. 16: supporting documentation.
* Art. 17: specific migration expressed in mg/kg with the real surface to volume ratio; a
  ratio of at least 6 dm2 per kg of food may be applied for the listed articles (containers
  below 500 ml or above 10 litres, impractical forms, sheets and films), except for infant
  and young child food; caps and similar sealing articles in mg/kg from the sealed
  container's content or in mg/article where the intended use is unknown.
* Art. 18: the rules for assessing compliance with the migration limits.
* Art. 19: a substance assessed for compliance, including a toxicological assessment ruling
  out genotoxicity.
* Art. 20: the Annex of Directive 85/572/EEC is replaced (by the following text).
* Art. 21: Directives 80/766/EEC, 81/432/EEC and 2002/72/EC repealed from 1 May 2011.
* Art. 22: transitional provisions, with the supporting documents of the old rules until
  31 December 2012.
* Art. 23: entry into force on the twentieth day following publication (OJ of 15 January
  2011, so 4 February 2011), application from 1 May 2011, the caps and closures additives
  and glass fibre sizing from 31 December 2015, and Arts. 18(2), 18(4) and 20 from
  31 December 2012.

Assumptions:
* The amounts are compared in the units of the text (mg/dm2, mg/kg); the Union list's
  individual limits are data, not modelled.
* The functional barrier and composite layers are Boolean conditions.
* Dates are calendar days.

Not modelled: Annexes I (the Union list itself), II to V, and the detailed compliance rules
of Annex V.
-/

namespace EuLaw.Food.PlasticFoodContact

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Arts. 1 to 3a: scope, definitions, purity -/

/-- Art. 2(1): the categories of plastic materials and articles in scope. -/
inductive Category where
  | singlePlastic
  | multiLayerPlastic
  | printedOrCoated
  | capGasket
  deriving DecidableEq, Repr

/-- Art. 2(1): the four categories. -/
def categories : List Category := [.singlePlastic, .multiLayerPlastic, .printedOrCoated, .capGasket]

/-- Art. 2(1): four categories. -/
theorem category_count : categories.length = 4 := rfl

/-- Art. 1(2): the three contact situations covered. -/
inductive ContactSituation where
  | intended
  | alreadyInContact
  | reasonablyExpected
  deriving DecidableEq, Repr

/-- Art. 1(2): three situations. -/
def contactSituations : List ContactSituation :=
  [.intended, .alreadyInContact, .reasonablyExpected]

/-- Art. 1(2): three situations. -/
theorem contact_situation_count : contactSituations.length = 3 := rfl

/-- Art. 3: a functional barrier prevents the migration of a layer's substances into food. -/
def isFunctionalBarrier (preventsMigration : Bool) : Bool := preventsMigration

/-- Art. 3a: a substance has a high degree of purity when its constituents match its identity
    and it has only minor impurities. -/
structure Purity where
  constituentsMatchIdentity : Bool
  onlyMinorImpurities : Bool
  deriving Repr

/-- Art. 3a: both conditions define a high degree of purity. -/
def highPurity (p : Purity) : Bool := p.constituentsMatchIdentity && p.onlyMinorImpurities

/-- Art. 3a: without matching identity there is no high purity. -/
theorem purity_needs_identity :
    highPurity { constituentsMatchIdentity := false, onlyMinorImpurities := true } = false := rfl

/-! ## Art. 4: placing on the market -/

/-- Art. 4: the conditions for placing on the market, (a) to (f). -/
structure MarketState where
  generalSafety : Bool
  labelled : Bool
  traceable : Bool
  goodManufacturingPractice : Bool
  compositional : Bool
  /-- Regulation 2022/1616 applies (recycled plastics). -/
  recycledScopeApplies : Bool
  recycledCompliant : Bool
  deriving Repr

/-- Art. 4: all the conditions are needed, the recycling one only where it applies. -/
def mayBePlaced (m : MarketState) : Bool :=
  m.generalSafety && m.labelled && m.traceable && m.goodManufacturingPractice &&
    m.compositional && (!m.recycledScopeApplies || m.recycledCompliant)

/-- Art. 4: a missing traceability prevents marketing. -/
theorem traceability_required :
    mayBePlaced { generalSafety := true, labelled := true, traceable := false, goodManufacturingPractice := true, compositional := true, recycledScopeApplies := false, recycledCompliant := true } = false := rfl

/-- Art. 4: the recycling condition applies only in its scope. -/
theorem recycling_only_in_scope (c : Bool) :
    mayBePlaced { generalSafety := true, labelled := true, traceable := true, goodManufacturingPractice := true, compositional := true, recycledScopeApplies := false, recycledCompliant := c } = true := rfl

/-! ## Art. 5 and 6: Union list and derogations -/

/-- Art. 5(2): the four kinds of substances of the Union list. -/
inductive SubstanceKind where
  | monomerOrStarting
  | additive
  | polymerProductionAid
  | fermentationMacromolecule
  deriving DecidableEq, Repr

/-- Art. 5(2): four kinds. -/
def substanceKinds : List SubstanceKind :=
  [.monomerOrStarting, .additive, .polymerProductionAid, .fermentationMacromolecule]

/-- Art. 5(2): four kinds. -/
theorem substance_kind_count : substanceKinds.length = 4 := rfl

/-- Art. 5(1): only listed substances may be used, unless a derogation of Art. 6 applies.
    -/
def mayUse (listed derogation : Bool) : Bool := listed || derogation

/-- Art. 5(1): an unlisted substance without derogation may not be used. -/
theorem unlisted_refused : mayUse false false = false := rfl

/-- Art. 8(1): a substance is used only if pure and safe. -/
def substanceUsable (highPurityOfSubstance safetyAssessed : Bool) : Bool :=
  highPurityOfSubstance && safetyAssessed

/-- Art. 8(1): without the safety assessment, not usable. -/
theorem safety_required : substanceUsable true false = false := rfl

/-- Art. 9(1): a listed restricted substance carries its restriction. -/
def restrictionApplies (listedWithRestriction : Bool) : Bool := listedWithRestriction

/-- Art. 10(1): the material meets the Annex II restrictions. -/
def annexIICompliant (compliant : Bool) : Bool := compliant

/-! ## Arts. 11 and 12: migration limits -/

/-- Art. 11(1): a specific migration within its limit (mg/kg). -/
def withinSML (migration sml : Nat) : Bool := decide (migration ≤ sml)

/-- Art. 11(1): exactly at the SML is allowed (shall not exceed). -/
theorem sml_at_limit : withinSML 60 60 = true := rfl

/-- Art. 11(1): above it is not. -/
theorem sml_above : withinSML 61 60 = false := rfl

/-- Art. 11(4): the default detection limit where no migration is permitted, in micrograms
    per kg (0,01 mg/kg). -/
def detectionLimitMicrograms : Nat := 10

/-- Art. 11(4): a migration at the detection limit is not an absence. -/
def noMigrationDetected (measuredMicrograms : Nat) : Bool :=
  decide (measuredMicrograms < detectionLimitMicrograms)

/-- Art. 11(4): 9 micrograms is below the detection limit. -/
theorem below_detection : noMigrationDetected 9 = true := rfl

/-- Art. 11(4): 10 micrograms is not. -/
theorem at_detection : noMigrationDetected 10 = false := rfl

/-- Art. 12(1): the overall migration limit, in mg/dm2. -/
def overallMigrationLimit : Nat := 10

/-- Art. 12(1): at the overall limit is allowed. -/
theorem om_at_limit : withinSML 10 overallMigrationLimit = true := rfl

/-- Art. 12(1): above it is not. -/
theorem om_above : withinSML 11 overallMigrationLimit = false := rfl

/-- Art. 12(2): the limit for infant and young child food, in mg/kg. -/
def infantOverallLimit : Nat := 60

/-- Art. 12(2): at 60 mg/kg allowed, at 61 not. -/
theorem infant_limits : withinSML 60 infantOverallLimit = true ∧
    withinSML 61 infantOverallLimit = false := by decide

/-! ## Arts. 13, 14 and 14a: layers and labelling -/

/-- Art. 13(2): a layer behind a functional barrier may not comply, except for vinyl
    chloride. -/
def layerExempt (functionalBarrier : Bool) (isVinylChloride : Bool) : Bool :=
  functionalBarrier && !isVinylChloride

/-- Art. 13(2): the vinyl chloride exception is never exempted. -/
theorem vinyl_chloride_required : layerExempt true true = false := rfl

/-- Art. 13(2): another substance behind a functional barrier is exempted. -/
theorem other_substance_exempt : layerExempt true false = true := rfl

/-- Art. 13(4): a non-listed substance behind the barrier is neither CMR nor in nanoform.
    -/
def barrierSubstanceAllowed (cmr nanoform : Bool) : Bool := !cmr && !nanoform

/-- Art. 13(4): a CMR substance is not allowed. -/
theorem cmr_not_allowed : barrierSubstanceAllowed true false = false := rfl

/-- Art. 13(4): a nanoform substance is not allowed. -/
theorem nano_not_allowed : barrierSubstanceAllowed false true = false := rfl

/-- Art. 13(5): the final article still complies with the specific and overall limits. -/
def finalArticleComplies (sml oml : Bool) : Bool := sml && oml

/-- Art. 13(5): both limits are needed. -/
theorem final_needs_both : finalArticleComplies true false = false := rfl

/-- Art. 14(2): a non-contact layer behind a functional barrier may use non-listed
    substances. -/
def multiMaterialDerogation (functionalBarrier : Bool) : Bool := functionalBarrier

/-- Art. 14(4): Arts. 11 and 12 apply when the contact layer is in scope. -/
def limitsApply (contactLayerInScope : Bool) : Bool := contactLayerInScope

/-- Art. 14(5): the vinyl chloride restrictions always apply. -/
def vinylChlorideAlways (isVinylChloride : Bool) : Bool := isVinylChloride

/-- Art. 14(5): vinyl chloride is not exempted by the multi-material derogation. -/
theorem vinyl_chloride_always : vinylChlorideAlways true = true := rfl

/-- Art. 14a(1): an article for repeated use carries the labelling. -/
def repeatedUseLabelled (labelled : Bool) : Bool := labelled

/-- Art. 14a(1): an unlabelled repeated-use article fails. -/
theorem repeated_use_needs_label : repeatedUseLabelled false = false := rfl

/-! ## Arts. 15 and 16: declaration and documents -/

/-- Art. 15(1): a written declaration of compliance with its elements. -/
structure Declaration where
  written : Bool
  identifiesProduct : Bool
  statesCompliance : Bool
  deriving Repr

/-- Art. 15(1): the declaration is valid with all its elements. -/
def declarationValid (d : Declaration) : Bool :=
  d.written && d.identifiesProduct && d.statesCompliance

/-- Art. 15(1): an unwritten declaration is invalid. -/
theorem declaration_needs_writing :
    declarationValid { written := false, identifiesProduct := true, statesCompliance := true } = false := rfl

/-- Art. 15(1): at the retail stage the written declaration is not required (Art. 15(1) says
    "at the marketing stages other than the retail stage"). -/
def declarationRequired (retailStage : Bool) : Bool := !retailStage

/-- Art. 15(1): no declaration at retail, one elsewhere. -/
theorem declaration_stages : declarationRequired true = false ∧ declarationRequired false = true :=
  by decide

/-- Art. 16(1): the supporting documents are available to the competent authorities. -/
def documentsAvailable (available : Bool) : Bool := available

/-- Art. 16(1): without the documents, non-compliance. -/
theorem documents_required : documentsAvailable false = false := rfl

/-! ## Arts. 17 to 19: expression and assessment of migration -/

/-- Art. 17(2): the surface to volume ratio threshold, in dm2 per kg. -/
def ratioThreshold : Nat := 6

/-- Art. 17(2): the default ratio may be used at or above 6 dm2/kg. -/
def mayUseDefaultRatio (ratio : Nat) : Bool := decide (ratioThreshold ≤ ratio)

/-- Art. 17(2): at 6 dm2/kg allowed. -/
theorem ratio_at_threshold : mayUseDefaultRatio 6 = true := rfl

/-- Art. 17(2): below 6 not. -/
theorem ratio_below : mayUseDefaultRatio 5 = false := rfl

/-- Art. 17(3): for sealing articles with unknown intended use, the value is expressed in
    mg/article. -/
def capsInMgPerArticle (intendedUseKnown : Bool) : Bool := !intendedUseKnown

/-- Art. 17(3): unknown use means mg/article. -/
theorem caps_unknown_use : capsInMgPerArticle false = true := rfl

/-- Art. 18: compliance is assessed against the most severe conditions. -/
def compliant (mostSevereTested : Bool) : Bool := mostSevereTested

/-- Art. 18: without the most severe test, compliance is not established. -/
theorem compliance_needs_worst_case : compliant false = false := rfl

/-- Art. 19: a substance is considered compliant after a toxicological assessment ruling out
    genotoxicity. -/
def toxicologicallyCompliant (genotoxicityRuledOut assessed : Bool) : Bool :=
  genotoxicityRuledOut && assessed

/-- Art. 19: genotoxicity ruled out is necessary. -/
theorem genotoxicity_necessary : toxicologicallyCompliant false true = false := rfl

/-! ## Arts. 20 to 23: amendment, repeal, transition, entry into force -/

/-- Art. 20: this Regulation replaces the Annex of Directive 85/572/EEC (modelled in
    `EuLawLean/Food/MigrationSimulants.lean`). -/
def replacesSimulantsAnnex : Bool := true

/-- Art. 20: the Annex of Directive 85/572/EEC is replaced. -/
theorem simulants_annex_replaced : replacesSimulantsAnnex = true := rfl

/-- Art. 21: the repealed acts are no longer in force. -/
def inForceAfterRepeal (oldAct : Bool) : Bool := !oldAct

/-- Art. 21: an old act is repealed. -/
theorem old_act_repealed : inForceAfterRepeal true = false := rfl

/-- Art. 22: the end of the transitional period, 31 December 2012. -/
def transitionalEnd : Date := ⟨2012, 12, 31⟩

/-- Publication in the Official Journal (OJ L 12, 15.1.2011, p. 1). -/
def published : Date := ⟨2011, 1, 15⟩

/-- Art. 23: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 23: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 23: entry into force on 4 February 2011. -/
theorem inForce_day : inForce.toDays = (⟨2011, 2, 4⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 23: the date of application. -/
def appliesFrom : Date := ⟨2011, 5, 1⟩

/-- Art. 23: the later dates (caps and glass fibre sizing, Articles 18(2), 18(4) and 20). -/
def laterFrom : Date := ⟨2015, 12, 31⟩

/-- Art. 23: entry, application, transition and later application are ordered. -/
theorem dates_ordered :
    inForce.toDays < appliesFrom.toDays ∧ appliesFrom.toDays < transitionalEnd.toDays ∧
      transitionalEnd.toDays < laterFrom.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Food.PlasticFoodContact
