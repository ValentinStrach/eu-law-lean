import EuLawLean.Chemicals.CLP

/-!
# CLP: tests with realistic mixtures

The substances and their harmonised classifications are real (Annex VI to CLP, e.g. sodium
hypochlorite index 017-011-00-1: Skin Corr. 1B, Eye Dam. 1, Aquatic Acute 1 (M = 10), Aquatic
Chronic 1 (M = 1); methanol 603-001-00-X: Acute Tox. 3 by all routes; formaldehyde
605-001-00-5: Carc. 1B, Muta. 2; boric acid 005-007-00-2: Repr. 1B with a specific
concentration limit of 5,5 %). The products and their recipes are invented for illustration,
and the mixtures are classified by the calculation methods only (no test data, no bridging,
specific concentration limits only where stated). Concentrations in pcm (1 % = 1000).
-/

namespace EuLaw.Chemicals.CLP.Tests

open EuLaw.Time EuLaw.Chemicals.CLP

/-! ## Acute toxicity: additivity formula -/

-- Methanol (Acute Tox. 3, converted ATE oral 100 mg/kg, dermal 300 mg/kg).
def methanol (c : Nat) : Component :=
  { name := "methanol", conc := c, oral := .known (convertedAte .oral .cat3),
    dermal := .known (convertedAte .dermal .cat3) }
def water (c : Nat) : Component := { name := "water", conc := c }

-- 3 % methanol: ATE_mix = 100 / (3 / 100) = 3 333 mg/kg, not classified.
#guard classifyAcute .oral (acuteView .oral [methanol 3000, water 97000]) == none
#guard ateMix 0 (knownList (acuteView .oral [methanol 3000, water 97000])) == some 3333333
-- 10 %: 1 000 mg/kg, Acute Tox. 4 (oral); dermal 3 000 mg/kg, not classified.
#guard classifyAcute .oral (acuteView .oral [methanol 10000, water 90000]) == some .cat4
#guard classifyAcute .dermal (acuteView .dermal [methanol 10000, water 90000]) == none
-- 20 %: dermal 1 500 mg/kg, Acute Tox. 4 (dermal).
#guard classifyAcute .dermal (acuteView .dermal [methanol 20000, water 80000]) == some .cat4
-- 40 %: oral 250 mg/kg, Acute Tox. 3: more methanol, more severe.
#guard classifyAcute .oral (acuteView .oral [methanol 40000, water 60000]) == some .cat3
-- Exactly at a boundary: 2 000 mg/kg is still Category 4 (ATE <= 2 000), 5 % methanol.
#guard classifyAcute .oral (acuteView .oral [methanol 5000, water 95000]) == some .cat4
-- Ingredients below 1 % are not relevant (3.1.3.3(a)) unless suspected.
#guard classifyAcute .oral (acuteView .oral [methanol 900]) == none
#guard knownList (acuteView .oral [methanol 900]) == []
#guard knownList (acuteView .oral [{ methanol 900 with suspected := true }]) == [⟨900, 100000⟩]

-- 3.1.3.6.2.3: an ingredient with ATE 200 mg/kg at 50 %: ATE_mix 400 mg/kg, Category 4.
def toxA : AcuteIngredient := ⟨50000, .known 200000, false⟩
#guard classifyAcute .oral [toxA, ⟨50000, .notToxic, false⟩] == some .cat4
-- If 40 % of the mixture is of unknown toxicity, the formula is corrected:
-- (100 - 40) / ATE_mix = 50 / 200, ATE_mix = 240 mg/kg: Category 3.
#guard unknownConc [toxA, ⟨40000, .unknown, false⟩, ⟨10000, .notToxic, false⟩] == 40000
#guard classifyAcute .oral [toxA, ⟨40000, .unknown, false⟩, ⟨10000, .notToxic, false⟩]
  == some .cat3
-- 8 % unknown (<= 10 %): no correction, Category 4, but the label statement is needed.
#guard classifyAcute .oral [toxA, ⟨8000, .unknown, false⟩, ⟨42000, .notToxic, false⟩]
  == some .cat4
#guard unknownStatementNeeded [toxA, ⟨8000, .unknown, false⟩]

-- Dust: 5 % of a Category 1 dust (converted 0,005 mg/l): ATE_mix 0,1 mg/l, Category 2.
#guard classifyAcute .dustMist [⟨5000, .known (convertedAte .dustMist .cat1), false⟩]
  == some .cat2
-- Gas: 10 % of a gas with LC50 400 ppmV: ATE_mix 4 000 ppmV, Category 4.
#guard classifyAcute .gas [⟨10000, .known 400000, false⟩] == some .cat4

-- Substances: Table 3.1.1 directly.
#guard categoryOfAte .oral 5000 == some .cat1
#guard categoryOfAte .oral 5001 == some .cat2
#guard categoryOfAte .vapour 25000 == none

/-! ## Skin, eyes: summation -/

-- 4 % of a Skin Corr. 1B acid: below 5 %, so Skin Irrit. 2 (1 % to < 5 %).
#guard classifySkin [⟨4000, .corr1B, false⟩] == some .irrit2
-- 3 % 1A and 3 % 1B: 1A alone < 5 %, 1A + 1B >= 5 %: Skin Corr. 1B (note to Table 3.2.3).
#guard classifySkin [⟨3000, .corr1A, false⟩, ⟨3000, .corr1B, false⟩] == some .corr1B
-- 0,6 % corrosive + 5 % irritant: 10 x 0,6 + 5 = 11 % >= 10 %, Skin Irrit. 2 (only if the
-- corrosive is relevant below 1 %).
#guard classifySkin [⟨600, .corr1, true⟩, ⟨5000, .irrit2, false⟩] == some .irrit2
#guard classifySkin [⟨600, .corr1, false⟩, ⟨5000, .irrit2, false⟩] == none
-- Table 3.2.4 (strong acid, additivity not applicable): 1 % corrosive gives Category 1.
#guard classifySkinNonAdditive [⟨1000, .corr1A, false⟩] == some .corr1

/-! ## Aquatic: summation with M-factors -/

-- M-factors from Table 4.1.3.
#guard mAcute 500000 == 1        -- L(E)C50 0,5 mg/l
#guard mAcute 50000 == 10        -- 0,05 mg/l
#guard mAcute 210 == 1000        -- 0,00021 mg/l (lambda-cyhalothrin, fish)
#guard mChronic false 50000 == 1 -- NOEC 0,05 mg/l, non-rapidly degradable
#guard mChronic true 5000 == 1   -- 0,005 mg/l, rapidly degradable
#guard mChronic false 500 == 100
#guard mChronic true 500 == 10

-- An insecticide formulation with 0,05 % of a pyrethroid (Acute 1 M = 1000, Chronic 1
-- M = 1000): 0,05 x 1000 = 50 % >= 25 %: Acute 1 and Chronic 1.
def pyrethroid (c : Nat) : AquaticComponent :=
  { conc := c, acute1 := true, acuteM := 1000, chronic := some .c1, chronicM := 1000 }
#guard aquaticAcute1 [pyrethroid 50]
#guard classifyChronic [pyrethroid 50] == some .c1
-- 0,01 %: 10 % weighted: not Chronic 1, but 10 x 10 % = 100 % >= 25 %: Chronic 2.
#guard classifyChronic [pyrethroid 10] == some .c2
-- With M = 1 the same 0,01 % is not even relevant (below 0,1/M %).
#guard classifyChronic [{ pyrethroid 10 with chronicM := 1, acuteM := 1 }] == none
-- Chronic 3 and 4 rows.
#guard classifyChronic [⟨30000, false, 1, some .c3, 1⟩] == some .c3
#guard classifyChronic [⟨20000, false, 1, some .c3, 1⟩, ⟨6000, false, 1, some .c4, 1⟩]
  == some .c4
-- Monotone in M (instance of `chronicRank_mono_M`).
example : chronicRankOfSums (aquaticSums [pyrethroid 10]) ≤
    chronicRankOfSums (aquaticSums [{ pyrethroid 10 with chronicM := 10000 }]) := by decide

/-! ## Concentration limits: CMR and new classes -/

-- Formaldehyde (Carc. 1B, Muta. 2) in a resin.
def formaldehyde (c : Nat) : List GclComponent :=
  [⟨c, .cmr .carc .c1B, none⟩, ⟨c, .cmr .muta .c2, none⟩]
#guard cmrMixture .carc (formaldehyde 90) == none
#guard cmrMixture .carc (formaldehyde 100) == some .c1B
#guard cmrMixture .muta (formaldehyde 100) == none
#guard cmrMixture .muta (formaldehyde 1000) == some .c2
-- Boric acid (Repr. 1B, specific concentration limit 5,5 %) at 3 %: not classified; with the
-- generic 0,3 % limit it would be.
#guard cmrMixture .repr [⟨3000, .cmr .repr .c1B, some 5500⟩] == none
#guard cmrMixture .repr [⟨3000, .cmr .repr .c1B, none⟩] == some .c1B
#guard cmrMixture .repr [⟨6000, .cmr .repr .c1B, some 5500⟩] == some .c1B
-- Endocrine disruptor HH 2 at 0,5 %: below 1 %, not classified; at 1 %: classified.
#guard !triggers (.edHH false) [⟨500, .edHH false, none⟩]
#guard triggers (.edHH false) [⟨1000, .edHH false, none⟩]

-- 2023/707 dates (today 10 December 2026).
def today : Date := ⟨2026, 12, 10⟩
-- A mixture first placed in March 2026: stock may stay unlabelled for the new classes until
-- 1 May 2028.
#guard !newClassesRequired true ⟨2026, 3, 1⟩ today
#guard newClassesRequired true ⟨2026, 3, 1⟩ ⟨2028, 5, 1⟩
-- A mixture first placed in June 2026: required.
#guard newClassesRequired true ⟨2026, 6, 1⟩ today
-- A substance placed in 2024: the substance stock period ended on 1 November 2026.
#guard newClassesRequired false ⟨2024, 1, 1⟩ today

/-! ## Label elements -/

-- Art. 26(1)(b): Acute Tox. 3 + Skin Irrit. 2 + STOT SE 3: GHS06 only.
#guard mandatoryPictograms [.acuteTox .oral .cat3, .skinIrrit, .stotSE 3] == [.ghs06]
-- Art. 26(1)(c): Skin Corr. 1 + Skin Irrit. (eyes) + Acute Tox. 4: GHS05, and GHS07 stays
-- for acute toxicity.
#guard mandatoryPictograms [.skinCorr, .eyeIrrit, .acuteTox .oral .cat4] == [.ghs05, .ghs07]
#guard mandatoryPictograms [.eyeDamage, .skinIrrit] == [.ghs05]
-- Art. 26(1)(d): Resp. Sens. + Skin Sens. + Eye Irrit.: GHS08 only.
#guard mandatoryPictograms [.respSens, .skinSens, .eyeIrrit] == [.ghs08]
-- Art. 26(1)(a): explosive and flammable: GHS02 optional.
#guard mandatoryPictograms [.explosive, .flammable 1] == [.ghs01]
#guard optionalPictograms [.explosive, .flammable 1] == [.ghs02]
-- Self-reactive Type B: GHS01 and GHS02 both compulsory.
#guard mandatoryPictograms [.selfReactiveB] == [.ghs01, .ghs02]
-- Art. 26(1)(e): flammable gas under pressure: GHS04 optional.
#guard mandatoryPictograms [.flammable 1, .gasUnderPressure] == [.ghs02]
#guard optionalPictograms [.flammable 1, .gasUnderPressure] == [.ghs04]
-- Aquatic Chronic 2 alone: GHS09, no signal word.
#guard mandatoryPictograms [.aquaticChronic .c2] == [.ghs09]
#guard signalWords [.aquaticChronic .c2] == []
-- Art. 20(3): Danger over Warning.
#guard signalWords [.skinIrrit, .eyeIrrit, .flammable 3] == [.warning]
#guard signalWords [.skinIrrit, .flammable 2] == [.danger]
-- New classes: PBT has no pictogram but "Danger", which displaces "Warning".
#guard mandatoryPictograms [.pbt] == []
#guard signalWords [.pbt, .skinIrrit] == [.danger]

/-! ## Whole mixtures -/

-- A household bleach: 4,5 % sodium hypochlorite, 0,5 % sodium hydroxide (Skin Corr. 1A,
-- not relevant below 1 % here), water.
def bleach : List Component :=
  [{ name := "sodium hypochlorite", conc := 4500, skin := some .corr1B, eyeDamage := true,
     acute1 := true, acuteM := 10, chronic := some .c1, chronicM := 1 },
   { name := "sodium hydroxide", conc := 500, skin := some .corr1A, eyeDamage := true },
   water 95000]
-- Skin: 4,5 % < 5 %: Skin Irrit. 2; eyes: 4,5 % >= 3 %: Eye Dam. 1; Acute 1 (45 %) and
-- Chronic 2 (10 x 4,5 % = 45 %).
#guard mixtureHazards bleach == [.skinIrrit, .eyeDamage, .aquaticAcute1, .aquaticChronic .c2]
-- GHS07 (skin irritation) gives way to GHS05 (Art. 26(1)(c)); "Danger" (Eye Dam. 1) displaces
-- "Warning" (Skin Irrit. 2, Aquatic Acute 1).
#guard mandatoryPictograms (mixtureHazards bleach) == [.ghs05, .ghs09]
#guard signalWords (mixtureHazards bleach) == [.danger]

-- A windscreen de-icer: 10 % methanol, 0,15 % of an endocrine disruptor (HH Cat. 1), water.
def deicer : List Component :=
  [methanol 10000, { name := "ED substance", conc := 150, gclClasses := [.edHH true] },
   water 89850]
#guard mixtureHazards deicer == [.acuteTox .oral .cat4, .edHH true]
#guard mandatoryPictograms (mixtureHazards deicer) == [.ghs07]
#guard signalWords (mixtureHazards deicer) == [.danger]

-- A wood resin with 0,1 % formaldehyde and 12 % of a skin irritant.
def resin : List Component :=
  [{ name := "formaldehyde", conc := 100, gclClasses := [.cmr .carc .c1B, .cmr .muta .c2] },
   { name := "irritant", conc := 12000, skin := some .irrit2 }, water 87900]
#guard mixtureHazards resin == [.skinIrrit, .cmr .carc .c1B]
#guard mandatoryPictograms (mixtureHazards resin) == [.ghs07, .ghs08]
#guard signalWords (mixtureHazards resin) == [.danger]

/-! ## Label format -/

-- A 250 ml consumer bottle, label 40 x 60 mm, pictogram 12 mm, x-height 1,0 mm, line spacing
-- 1,2 mm.
def bottle : PhysicalLabel := ⟨250, 40, 60, 12, 10, 12, true⟩
-- Today: only the 1/15 rule fails (144 mm2 x 15 < 2 400 mm2).
#guard formatDefects .pre2028 bottle == [.pictogramUnderFifteenth]
-- From 2028 (2024/2865): the font must be 1,2 mm.
#guard formatDefects .reg2024_2865 bottle == [.pictogramUnderFifteenth, .fontTooSmall]
-- Omnibus VI: general public, > 125 ml: 1,2 mm too.
#guard formatDefects .omnibusVI bottle == [.pictogramUnderFifteenth, .fontTooSmall]
-- A 100 ml bottle with 1,0 mm: compliant with Omnibus VI (0,9 mm), not with 2024/2865.
def small : PhysicalLabel := ⟨100, 52, 74, 17, 10, 12, true⟩
#guard formatDefects .omnibusVI small == []
#guard formatDefects .reg2024_2865 small == [.fontTooSmall]
#guard meetsIfPossible small
-- A 20 l professional drum, 74 x 105 label, 23 mm pictograms, 1,6 mm x-height.
def drum : PhysicalLabel := ⟨20000, 105, 74, 23, 16, 20, false⟩
#guard formatDefects .pre2028 drum == []
#guard formatDefects .reg2024_2865 drum == [.fontTooSmall]
#guard formatDefects .omnibusVI drum == []
-- A 200 l drum with a 100 x 150 label: too small (105 x 148).
#guard formatDefects .pre2028 ⟨200000, 100, 150, 32, 20, 24, false⟩ == [.labelTooSmall]
-- Line spacing below 120 % of the font size (2024/2865 only).
#guard formatDefects .reg2024_2865 ⟨1000, 52, 74, 17, 14, 15, true⟩ == [.lineSpacingTooSmall]
-- A drafting quirk: the "if possible" 16 x 16 mm pictogram (256 mm2) is just under 1/15 of
-- the "if possible" 52 x 74 mm label (3 848 / 15 = 256,5 mm2), so a label built exactly to
-- both "if possible" dimensions fails section 1.2.1.3 (under the reading of the 1/15 rule
-- taken here).
#guard formatDefects .pre2028 ⟨1000, 52, 74, 16, 14, 17, true⟩ == [.pictogramUnderFifteenth]

-- Which regime applies.
#guard regimeAt none today == .pre2028
#guard allowedRegimes none today == [.pre2028, .reg2024_2865]
#guard regimeAt none ⟨2028, 1, 1⟩ == .reg2024_2865
-- Hypothetical: Omnibus VI in force on 20 January 2027; formatting from 20 July 2028.
#guard regimeAt (some ⟨2027, 1, 20⟩) ⟨2028, 3, 1⟩ == .pre2028
#guard regimeAt (some ⟨2027, 1, 20⟩) ⟨2028, 7, 20⟩ == .omnibusVI
#guard allowedRegimes (some ⟨2027, 1, 20⟩) ⟨2027, 6, 1⟩ == [.pre2028, .omnibusVI]
-- Art. 61(8): old-format stock placed in 2026 may be sold until 31 December 2028.
#guard oldFormatStockAllowed ⟨2026, 6, 1⟩ ⟨2028, 12, 31⟩
#guard !oldFormatStockAllowed ⟨2026, 6, 1⟩ ⟨2029, 1, 1⟩

-- Art. 30 relabelling after a more severe classification obtained on 15 March 2028.
#guard relabelDeadline .reg2024_2865 true ⟨2028, 3, 15⟩ == some ⟨2028, 9, 15⟩
#guard relabelDeadline .omnibusVI true ⟨2028, 3, 15⟩ == some ⟨2029, 6, 15⟩
#guard relabelDeadline .pre2028 true ⟨2026, 3, 15⟩ == none
#guard relabelDeadline .pre2028 false ⟨2026, 3, 15⟩ == some ⟨2027, 9, 15⟩

/-! ## Fold-out and digital labels -/

def front : FoldOutFront :=
  { supplierContact := true, nominalQuantity := true, identifierLanguages := ["FR", "DE", "NL"],
    pictograms := true, signalWordLanguages := ["FR", "DE"], ufi := true,
    referenceToInside := true, languageAbbreviations := ["FR", "DE", "NL"] }
-- The signal word is missing in Dutch.
#guard !foldOutFrontOk ["FR", "DE", "NL"] true true true front
#guard foldOutFrontOk ["FR", "DE", "NL"] true true true
  { front with signalWordLanguages := ["FR", "DE", "NL"] }

def dl : DigitalLabel := ⟨true, 10, true, true, 2, true, true, false, true⟩
#guard digitalLabelOk [.supplementalArt25_3] dl
#guard !digitalLabelOk [.supplementalArt25_3] { dl with clicks := 3 }
#guard !digitalLabelOk [.supplementalArt25_3] { dl with tracksUsers := true }
#guard !digitalLabelOk [.precautionaryStatements] dl
#guard digitalLabellingApplies today

end EuLaw.Chemicals.CLP.Tests
