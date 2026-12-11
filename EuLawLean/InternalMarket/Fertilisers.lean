import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation
import EuLawLean.InternalMarket.Standardisation

/-!
# Regulation (EU) 2019/1009: EU fertilising products

Regulation (EU) 2019/1009 of the European Parliament and of the Council of 5 June 2019 laying
down rules on the making available on the market of EU fertilising products and amending
Regulations (EC) No 1069/2009 and (EC) No 1107/2009 and repealing Regulation (EC) No 2003/2003,
OJ L 170, 25.6.2019, p. 1, ELI <http://data.europa.eu/eli/reg/2019/1009/oj>, CELEX 32019R1009.

Version used: the consolidated text 02019R1009-20260701, retrieved from CELLAR on 11 December
2026. It includes Commission Delegated Regulations 2021/1768 (M1), 2021/2086 (M2, CMC 12),
2021/2087 (M3, CMC 13), 2021/2088 (M4, CMC 14), 2022/1171 (M5, CMC 15), 2022/1519 (M6,
inhibitors), 2023/409 (M7), 2024/1682 (M8), 2024/2770 (M9), 2024/2786 (M10), 2024/2787 (M11)
and 2025/1421 (M12), and corrigenda C1 to C5.

Amending acts recorded by CELLAR but not in that consolidation, read in this run:

* Regulation (EU) 2024/2516 (digital labelling): inserts Art. 2(10a) and (16a), Arts. 11a to
  11c and 49a, replaces Art. 6(7) and Art. 8(4), adds Art. 42(9) and (10) and amends Annexes III
  and IV; Art. 2: it applies from 1 May 2027. Only its date and the Art. 11a forms of labelling
  are modelled (`digitalLabellingFrom`, `labelFormOk`); Arts. 6(7) and 8(4) are modelled as they
  stand in the consolidated text.
* Delegated Regulations (EU) 2024/2788 and 2024/2790: they replace the polymer exceptions in
  CMC 11 point 1(b) and CMC 1 point 1(f) of Annex II and insert points (ba) and (fa); both apply
  from 17 October 2028 (`polymerRulesFrom`). The polymer exceptions are not modelled.

Pending proposals were not checked against their text; none is modelled.

CELLAR links one judgment to the Regulation, C-754/24 of 18 June 2026; its text could not be
retrieved in this run, so it is neither relied on nor described.

## Modelled

* Scope and the optional harmonisation (Art. 1(1), Art. 2(1), (2), Art. 41(2) second
  subparagraph): a fertilising product is an EU fertilising product only if CE marked; without
  the marking it stays under national rules.
* Free movement (Art. 3(1) to (3)) with the cadmium derogation of Art. 3(2).
* Product requirements (Art. 4(1)) and making available (Art. 5).
* Product function categories: the 21 leaf categories of Annex I Part I and their grouping in
  PFC 1 to PFC 7; a sample of Annex I Part II: the contaminant limits of every PFC, copper and
  zinc limits, phosphonates (general point 6), organic carbon minimums of PFC 1(A), 1(B) and
  3(A), dry matter of PFC 3(A), the ammonium nitrate fertiliser of high nitrogen content (PFC
  1(C)(I)(a)(i-ii)(A), points 1, 6, 7 and 9) and the blend (PFC 7 point 1).
* Component material categories CMC 1 to CMC 15 (Annex II Part I and the first sentence of
  Annex II), with a sample of Part II: CMC 3 (compost) temperature-time profiles, PAH16 and
  macroscopic impurities; CMC 7 (micro-organisms) list and its restriction to PFC 6(A);
  CMC 8 (nutrient polymers) solubility and free formaldehyde.
* Obligations of economic operators (Arts. 6 to 12): affixing the CE marking only after a
  successful conformity assessment, the five-year retention periods, the authorised
  representative's mandate, the importer's and distributor's checks, importers and distributors
  treated as manufacturers, repackaging.
* Presumption of conformity (Arts. 13 and 14), conformity assessment modules (Art. 15, Annex IV
  Part I), CE marking (Arts. 17 and 18, reusing Regulation (EC) No 765/2008 Art. 30 from
  `EuLaw.InternalMarket.Accreditation`), end-of-waste status (Art. 19).
* Labelling (Annex III Part I, points 1(a), (b), 2, 4, 7b(a) and 9), formal non-compliance
  (Art. 41), transitional provision (Art. 52) and dates (Arts. 51 and 53).

Not modelled: the notification of conformity assessment bodies (Arts. 20 to 36), the market
surveillance and safeguard procedures (Arts. 37 to 40, beyond Art. 41), delegated and
implementing powers (Arts. 42 to 45), the amendments to other acts (Arts. 46 and 47), penalties
and reviews (Arts. 48 to 50), the declared nutrient contents of PFC 1, the pathogen tables, the
neutralising value and reactivity of PFC 2, the inhibition rates of PFC 5, the requirements of
CMC 1, 2, 4 to 6 and 9 to 15 other than their designation, Annex III Parts II and III and the
module descriptions of Annex IV Part II.

## Checked figures and rules

* Art. 1(1): excludes animal by-products and derived products subject to Regulation (EC)
  No 1069/2009 when made available, and plant protection products under Regulation (EC)
  No 1107/2009.
* Art. 2(2): an EU fertilising product is a fertilising product CE marked when made available.
* Art. 3(2): national cadmium limits may continue to apply until harmonised limits for cadmium
  in phosphate fertilisers equal to or lower than the national ones apply at Union level.
* Art. 6(3), Art. 7(2)(a), Art. 8(8), Art. 11(b), Art. 12(2): five years.
* Art. 7(1): Art. 6(1) and drawing up the technical documentation cannot be mandated.
* Art. 10: own name or trademark, or a modification that may affect compliance.
* Art. 18(3): the notified body's number follows the CE marking where Annex IV requires it:
  Module A1 point 5.1 and Module D1 point 7.1 do; Module A point 4.1 and Module C point 3.1 do
  not.
* Art. 19: waste ceases to be waste from the moment the EU declaration of conformity is drawn up.
* Art. 52: "EC fertilisers" placed on the market before 16 July 2022.
* Art. 53: entry into force on the twentieth day after publication (15 July 2019); application
  from 16 July 2022; Arts. 4(3), 14, 42 to 47 from 15 July 2019; Arts. 20 to 36 from 16 April
  2020. Art. 51: Regulation (EC) No 2003/2003 repealed from 16 July 2022.
* Annex I Part II point 6: phosphonates not intentionally added; unintentional presence at most
  0,5 % by mass.
* Annex I PFC 1(A): Cd 1,5, Cr VI 2, Hg 1, Ni 50, Pb 120, inorganic As 40 mg/kg dry matter; no
  biuret; Cu 300, Zn 800 mg/kg dry matter. Organic carbon at least 15 % (solid, 1(A)(I)) and 5 %
  (liquid, 1(A)(II)).
* PFC 1(B): Cd 3 mg/kg dry matter below 5 % P2O5, 60 mg/kg P2O5 at 5 % P2O5 or more ("phosphate
  fertiliser"); Cr VI 2, Hg 1, Ni 50, Pb 120, inorganic As 40 mg/kg, biuret 12 g/kg dry matter;
  Cu 600, Zn 1 500 mg/kg unless intentionally added and declared. Organic carbon at least 7,5 %
  (solid) and 3 % (liquid).
* PFC 1(C)(I): Cd as PFC 1(B); Cr VI 2, Hg 1, Ni 100, Pb 120, As 40 mg/kg, biuret 12 g/kg,
  perchlorate 50 mg/kg dry matter; Cu 600, Zn 1 500 mg/kg with the same exception.
* PFC 1(C)(I)(a)(i-ii)(A): at least 28 % N from ammonium nitrate; combustible material at most
  0,2 % (N at least 31,5 %) or 0,4 % (N from 28 % to below 31,5 %); pH at least 4,5; Cu at most
  10 mg/kg.
* PFC 1(C)(II): As 1 000, Cd 200, Pb 600, Hg 100, Ni 2 000 mg/kg of total micronutrient content.
* PFC 2: Cd 2, Cr VI 2, Hg 1, Ni 90, Pb 120, As 40 mg/kg dry matter; Cu 300, Zn 800.
* PFC 3(A): Cd 2, Cr VI 2, Hg 1, Ni 50, Pb 120, inorganic As 40; Cu 300, Zn 800; dry matter at
  least 20 %; organic carbon at least 7,5 %. PFC 3(B): Cd 1,5, Cr VI 2, Hg 1, Ni 100, Pb 120,
  inorganic As 40; Cu 300, Zn 800.
* PFC 4: Cd 1,5, Cr VI 2, Hg 1, Ni 50 (bioavailable content for growing media totally composed
  of mineral constituents for professional use, point 2a), Pb 120, inorganic As 40; Cu 200,
  Zn 500.
* PFC 5: no contaminant limits. PFC 6: Cd 1,5, Cr VI 2, Pb 120, Hg 1, Ni 50, inorganic As 40;
  Cu 600, Zn 1 500 (no exception). PFC 7: two or more EU fertilising products of PFC 1 to 6.
* Annex II: an EU fertilising product consists solely of component materials complying with one
  or more CMCs; CMC 1 to CMC 15 as designated in Part I.
* CMC 3: 70 °C for 3 days, 65 °C for 5, 60 °C for 7 or 55 °C for 14; PAH16 at most 6 mg/kg;
  macroscopic impurities above 2 mm at most 3 g/kg for each of glass, metal and plastics and
  5 g/kg in total; plastics at most 2,5 g/kg from 16 July 2026.
* CMC 7: Azotobacter spp., mycorrhizal fungi, Rhizobium spp., Azospirillum spp., only in a
  product of PFC 6(A). CMC 8: at least 60 % soluble, at most 600 ppm free formaldehyde.
* Annex III Part I: point 1(a), (b) designations; point 2 only assessed PFCs may be claimed;
  point 4 the 21-day grazing instruction for derived products other than manure; point 7b(a)
  selenium above 10 mg/kg for CMC 15; point 9 "poor in chloride" only below 30 g/kg.
* Annex IV Part I: Module A for products composed solely of CMC 1 (except inhibiting compounds),
  4, 6, 8, 11 and for blends, never for the ammonium nitrate fertiliser of high nitrogen content
  (and blends with 28 % or more N from it), inhibitors or plant biostimulants; Module A1 for that
  fertiliser and those blends; Modules B and C for products composed solely of the Module A CMCs
  and CMC 1 inhibiting compounds, 2, 7, 9, 10, and for blends, never for the ammonium nitrate
  fertiliser; Module D1 for any product but that fertiliser.

## Assumptions

* Concentrations are in micrograms per kilogram on the basis the limit names (dry matter, kg of
  P2O5, kg of total micronutrient content, bioavailable content); percentages by mass in basis
  points (1 % = 100); the measured value on each basis is an input.
* "Must not exceed" is inclusive: a value equal to the limit complies. A product with exactly
  5 % P2O5 is a phosphate fertiliser (Annex I, "5 % ... or more").
* The requirements of a PFC apply to all its subcategories (Annex I Part II point 2): each leaf
  category takes the limits of the group it belongs to.
* The Cu and Zn exception of PFC 1(B) point 4 and PFC 1(C)(I) point 3 is read element by
  element: only the limit of the element intentionally added and declared is lifted.
* "EU fertilising product" in Art. 2(2) is a fact (CE marked); compliance is a separate
  question. The theorem that an unlisted component material is never an EU fertilising product
  is proved in the sense that such a product never conforms, so the CE marking may not be
  affixed (Art. 6(2)) and it may not be made available (Art. 5); `literal_reading_fails` shows
  that a wrongly CE-marked product is still an "EU fertilising product" in the defined sense.
* Annex I Part II point 2 and PFC 7: a blend has no contaminant limits of its own; the limits are
  met through its component EU fertilising products, whose conformity is an input.
* Module A1 is available only for the ammonium nitrate fertiliser of high nitrogen content and
  the blends named in Annex IV Part I point 2.
* CMC 7 micro-organisms are allowed in a PFC 6(A) product and in a blend (PFC 7) that contains
  one.
* Art. 18(3): showing a notified body's number where Annex IV does not require it is not treated
  as unlawful; only its absence where required is.
* The qualitative requirements not modelled (nutrient contents, pathogens, Art. 4(2) risk) are
  one Boolean input.
-/

namespace EuLaw.InternalMarket.Fertilisers

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Dates (Arts. 51, 52, 53) -/

/-- Art. 53: publication in OJ L 170 of 25 June 2019. -/
def published : Date := ⟨2019, 6, 25⟩

/-- Art. 53, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 53, second paragraph: general date of application. -/
def appliesFrom : Date := ⟨2022, 7, 16⟩

/-- Art. 53(b): Arts. 20 to 36 (notified bodies) apply from 16 April 2020. -/
def notifiedBodiesFrom : Date := ⟨2020, 4, 16⟩

/-- Art. 53(a): Arts. 4(3), 14, 42 to 47 apply from 15 July 2019. -/
def earlyArticlesFrom : Date := ⟨2019, 7, 15⟩

/-- Art. 51: Regulation (EC) No 2003/2003 is repealed with effect from 16 July 2022. -/
def repeal2003_2003 : Date := ⟨2022, 7, 16⟩

/-- Annex II, CMC 3 point 4: the stricter limit for plastics applies from 16 July 2026. -/
def compostPlasticsFrom : Date := ⟨2026, 7, 16⟩

/-- Regulation (EU) 2024/2516, Art. 2: the digital labelling amendments (Arts. 11a to 11c)
    apply from 1 May 2027. -/
def digitalLabellingFrom : Date := ⟨2027, 5, 1⟩

/-- Delegated Regulations (EU) 2024/2788 and 2024/2790, Art. 2: the new polymer rules of CMC 1
    and CMC 11 apply from 17 October 2028. -/
def polymerRulesFrom : Date := ⟨2028, 10, 17⟩

/-- Art. 53: the twentieth day after 25 June 2019 is 15 July 2019. -/
theorem inForce_eq : inForce = ⟨2019, 7, 15⟩ := by decide

/-- Art. 53(a): the early articles apply from entry into force. -/
theorem early_eq_inForce : earlyArticlesFrom = inForce := by decide

/-- Art. 53: entry into force, then the notified bodies chapter, then general application. -/
theorem dates_in_order : inForce < notifiedBodiesFrom ∧ notifiedBodiesFrom < appliesFrom := by
  decide

/-- Art. 51 and Art. 53: the old Regulation goes when the new one applies. -/
theorem repeal_at_application : repeal2003_2003 = appliesFrom := rfl

/-- Art. 53: the date from which an article applies. -/
def articleAppliesFrom (n : Nat) : Date :=
  if n ∈ [14, 42, 43, 44, 45, 46, 47] then earlyArticlesFrom
  else if 20 ≤ n ∧ n ≤ 36 then notifiedBodiesFrom
  else appliesFrom

/-- Art. 53: no article applies before entry into force or after the general date. -/
theorem articleAppliesFrom_bounds (n : Nat) :
    inForce ≤ articleAppliesFrom n ∧ articleAppliesFrom n ≤ appliesFrom := by
  unfold articleAppliesFrom
  split
  · decide
  · split <;> decide

/-! ## Scope and optional harmonisation (Arts. 1, 2, 41(2)) -/

/-- Art. 1(1), Art. 2(1), (2): the facts that decide which regime a product falls under. -/
structure Material where
  /-- Art. 2(1): applied on plants, mushrooms or their rhizosphere or mycosphere to provide
      nutrients or improve nutrition efficiency. -/
  fertilisingFunction : Bool := true
  /-- Art. 2(2): CE marked when made available on the market. -/
  ceMarked : Bool := true
  /-- Art. 1(1)(a): an animal by-product or derived product subject to Regulation (EC)
      No 1069/2009 when made available. -/
  subjectTo1069 : Bool := false
  /-- Art. 1(1)(b): a plant protection product within Regulation (EC) No 1107/2009. -/
  plantProtection : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1, Art. 2(2), Art. 41(2): the regime that governs a product. -/
inductive Regime where
  /-- Art. 1(1): an EU fertilising product governed by this Regulation. -/
  | euFertilisingProduct
  /-- Art. 41(2), second subparagraph: a fertilising product that is not an EU fertilising
      product, left to national rules. -/
  | nationalRules
  /-- Art. 1(1)(a), (b), Art. 2(1): outside this Regulation. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 1(1), Art. 2(1), (2): the regime of a material. -/
def regime (m : Material) : Regime :=
  if !m.fertilisingFunction || m.subjectTo1069 || m.plantProtection then .outside
  else if m.ceMarked then .euFertilisingProduct
  else .nationalRules

/-- Art. 2(2): the defined term "EU fertilising product" (CE marked fertilising product). -/
def isEUFertilisingProduct (m : Material) : Bool := regime m == .euFertilisingProduct

/-- Art. 2(2), Art. 41(2): the CE marking is optional. A fertilising product in scope is an EU
    fertilising product with the marking and stays under national rules without it. -/
theorem optional_harmonisation (m : Material) (hf : m.fertilisingFunction = true)
    (ha : m.subjectTo1069 = false) (hp : m.plantProtection = false) :
    regime { m with ceMarked := true } = .euFertilisingProduct ∧
    regime { m with ceMarked := false } = .nationalRules := by
  simp [regime, hf, ha, hp]

/-- Art. 1(1)(b): a plant protection product is never governed by this Regulation, CE marked or
    not. -/
theorem plantProtection_outside (m : Material) (h : m.plantProtection = true) :
    regime m = .outside := by
  simp [regime, h]

/-! ## Free movement (Art. 3) -/

/-- Art. 3(1): the grounds on which Member States may not impede compliant products. -/
inductive NationalGround where
  /-- Art. 3(1): composition. -/
  | composition
  /-- Art. 3(1): labelling. -/
  | labelling
  /-- Art. 3(1): other aspects covered by the Regulation. -/
  | otherCovered
  deriving DecidableEq, Repr

/-- Art. 3(2): the cadmium derogation. -/
structure CadmiumDerogation where
  /-- Art. 3(2): on 14 July 2019 the Member State benefited from a derogation from Art. 5 of
      Regulation (EC) No 2003/2003 under Art. 114(4) TFEU. -/
  heldOn14July2019 : Bool
  /-- Art. 3(2): its national cadmium limit applicable on 14 July 2019 (µg/kg P2O5). -/
  nationalLimit : Nat
  deriving DecidableEq, Repr

/-- Annex I, PFC 1(B) point 3(a)(ii) and PFC 1(C)(I) point 2(a)(ii): the harmonised cadmium
    limit for phosphate fertilisers, 60 mg/kg P2O5, in µg/kg P2O5. -/
def harmonisedCdPhosphate : Nat := 60000

/-- Art. 3(2): the derogation continues until harmonised limits equal to or lower than the
    national limit apply. -/
def CadmiumDerogation.applies (d : CadmiumDerogation) : Bool :=
  d.heldOn14July2019 && decide (d.nationalLimit < harmonisedCdPhosphate)

/-- Art. 3(1), (2): a Member State may impede, on a covered ground, the making available of an
    EU fertilising product only if it does not comply, or (cadmium only) under the Art. 3(2)
    derogation where the product exceeds the national limit. -/
def mayImpede (compliant : Bool) (_g : NationalGround) (der : Option CadmiumDerogation)
    (cdPerKgP2O5 : Nat) : Bool :=
  !compliant ||
    match der with
    | some d => d.applies && decide (d.nationalLimit < cdPerKgP2O5)
    | none => false

/-- Art. 3(1): without a derogation, a compliant product may not be impeded. -/
theorem compliant_free (g : NationalGround) (cd : Nat) : mayImpede true g none cd = false := rfl

/-- Art. 3(2): a national limit of 60 mg/kg P2O5 or more no longer applies, since the
    harmonised limit is already equal or lower. -/
theorem derogation_ends (d : CadmiumDerogation) (h : harmonisedCdPhosphate ≤ d.nationalLimit) :
    d.applies = false := by
  simp only [CadmiumDerogation.applies, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

/-- Art. 3(3): national rules on use are allowed if compatible with the Treaties, they require
    no modification of compliant products and do not influence their making available. -/
def useRuleAllowed (treatyCompliant requiresModification influencesMarketing : Bool) : Bool :=
  treatyCompliant && !requiresModification && !influencesMarketing

/-! ## Product function categories (Annex I Part I) -/

/-- Annex I Part I: the PFCs at their lowest level. -/
inductive PFC where
  /-- PFC 1(A)(I). -/
  | solidOrganicFertiliser
  /-- PFC 1(A)(II). -/
  | liquidOrganicFertiliser
  /-- PFC 1(B)(I). -/
  | solidOrganoMineral
  /-- PFC 1(B)(II). -/
  | liquidOrganoMineral
  /-- PFC 1(C)(I)(a)(i). -/
  | straightSolidMacro
  /-- PFC 1(C)(I)(a)(i)(A): straight ammonium nitrate fertiliser of high nitrogen content. -/
  | straightAmmoniumNitrateHighN
  /-- PFC 1(C)(I)(a)(ii). -/
  | compoundSolidMacro
  /-- PFC 1(C)(I)(a)(ii)(A): compound ammonium nitrate fertiliser of high nitrogen content. -/
  | compoundAmmoniumNitrateHighN
  /-- PFC 1(C)(I)(b)(i). -/
  | straightLiquidMacro
  /-- PFC 1(C)(I)(b)(ii). -/
  | compoundLiquidMacro
  /-- PFC 1(C)(II)(a). -/
  | straightMicro
  /-- PFC 1(C)(II)(b). -/
  | compoundMicro
  /-- PFC 2. -/
  | limingMaterial
  /-- PFC 3(A). -/
  | organicSoilImprover
  /-- PFC 3(B). -/
  | inorganicSoilImprover
  /-- PFC 4. -/
  | growingMedium
  /-- PFC 5(A). -/
  | nitrificationInhibitor
  /-- PFC 5(B). -/
  | denitrificationInhibitor
  /-- PFC 5(C). -/
  | ureaseInhibitor
  /-- PFC 6(A). -/
  | microbialBiostimulant
  /-- PFC 6(B). -/
  | nonMicrobialBiostimulant
  /-- PFC 7. -/
  | blend
  deriving DecidableEq, Repr

/-- Annex I Part I: every leaf PFC. -/
def PFC.all : List PFC :=
  [.solidOrganicFertiliser, .liquidOrganicFertiliser, .solidOrganoMineral, .liquidOrganoMineral,
   .straightSolidMacro, .straightAmmoniumNitrateHighN, .compoundSolidMacro,
   .compoundAmmoniumNitrateHighN, .straightLiquidMacro, .compoundLiquidMacro, .straightMicro,
   .compoundMicro, .limingMaterial, .organicSoilImprover, .inorganicSoilImprover, .growingMedium,
   .nitrificationInhibitor, .denitrificationInhibitor, .ureaseInhibitor, .microbialBiostimulant,
   .nonMicrobialBiostimulant, .blend]

/-- Annex I Part I: the list is complete. -/
theorem PFC.mem_all (p : PFC) : p ∈ PFC.all := by cases p <;> decide

/-- Annex I Part I: 22 leaf categories (21 below PFC 1 to PFC 6 plus PFC 7). -/
theorem PFC.all_length : PFC.all.length = 22 := rfl

/-- Annex I Part I: the top-level number (PFC 1 to PFC 7). -/
def PFC.number : PFC → Nat
  | .solidOrganicFertiliser | .liquidOrganicFertiliser | .solidOrganoMineral
  | .liquidOrganoMineral | .straightSolidMacro | .straightAmmoniumNitrateHighN
  | .compoundSolidMacro | .compoundAmmoniumNitrateHighN | .straightLiquidMacro
  | .compoundLiquidMacro | .straightMicro | .compoundMicro => 1
  | .limingMaterial => 2
  | .organicSoilImprover | .inorganicSoilImprover => 3
  | .growingMedium => 4
  | .nitrificationInhibitor | .denitrificationInhibitor | .ureaseInhibitor => 5
  | .microbialBiostimulant | .nonMicrobialBiostimulant => 6
  | .blend => 7

/-- Annex I Part I: every PFC is numbered 1 to 7. -/
theorem PFC.number_range (p : PFC) : 1 ≤ p.number ∧ p.number ≤ 7 := by cases p <;> decide

/-- Annex I Part II: the groups whose requirements apply to all their subcategories (point 2). -/
inductive Group where
  /-- PFC 1(A). -/
  | organicFertiliser
  /-- PFC 1(B). -/
  | organoMineral
  /-- PFC 1(C)(I). -/
  | inorganicMacro
  /-- PFC 1(C)(II). -/
  | inorganicMicro
  /-- PFC 2. -/
  | liming
  /-- PFC 3(A). -/
  | organicSoilImprover
  /-- PFC 3(B). -/
  | inorganicSoilImprover
  /-- PFC 4. -/
  | growingMedium
  /-- PFC 5. -/
  | inhibitor
  /-- PFC 6. -/
  | biostimulant
  /-- PFC 7. -/
  | blend
  deriving DecidableEq, Repr

/-- Annex I Part II point 2: the group whose limits a leaf category inherits. -/
def PFC.group : PFC → Group
  | .solidOrganicFertiliser | .liquidOrganicFertiliser => .organicFertiliser
  | .solidOrganoMineral | .liquidOrganoMineral => .organoMineral
  | .straightSolidMacro | .straightAmmoniumNitrateHighN | .compoundSolidMacro
  | .compoundAmmoniumNitrateHighN | .straightLiquidMacro | .compoundLiquidMacro => .inorganicMacro
  | .straightMicro | .compoundMicro => .inorganicMicro
  | .limingMaterial => .liming
  | .organicSoilImprover => .organicSoilImprover
  | .inorganicSoilImprover => .inorganicSoilImprover
  | .growingMedium => .growingMedium
  | .nitrificationInhibitor | .denitrificationInhibitor | .ureaseInhibitor => .inhibitor
  | .microbialBiostimulant | .nonMicrobialBiostimulant => .biostimulant
  | .blend => .blend

/-- Annex I, PFC 1(C)(I)(a)(i-ii)(A): the ammonium nitrate fertilisers of high nitrogen
    content. -/
def PFC.isAmmoniumNitrateHighN : PFC → Bool
  | .straightAmmoniumNitrateHighN | .compoundAmmoniumNitrateHighN => true
  | _ => false

/-! ## Component material categories (Annex II Part I) -/

/-- Annex II Part I: the fifteen component material categories. -/
inductive CMC where
  /-- CMC 1: virgin material substances and mixtures. -/
  | c1
  /-- CMC 2: plants, plant parts or plant extracts. -/
  | c2
  /-- CMC 3: compost. -/
  | c3
  /-- CMC 4: fresh crop digestate. -/
  | c4
  /-- CMC 5: digestate other than fresh crop digestate. -/
  | c5
  /-- CMC 6: food industry by-products. -/
  | c6
  /-- CMC 7: micro-organisms. -/
  | c7
  /-- CMC 8: nutrient polymers. -/
  | c8
  /-- CMC 9: polymers other than nutrient polymers. -/
  | c9
  /-- CMC 10: derived products within the meaning of Regulation (EC) No 1069/2009. -/
  | c10
  /-- CMC 11: by-products within the meaning of Directive 2008/98/EC. -/
  | c11
  /-- CMC 12: precipitated phosphate salts and derivates. -/
  | c12
  /-- CMC 13: thermal oxidation materials and derivates. -/
  | c13
  /-- CMC 14: pyrolysis and gasification materials. -/
  | c14
  /-- CMC 15: recovered high purity materials. -/
  | c15
  deriving DecidableEq, Repr

/-- Annex II Part I: the number of a CMC. -/
def CMC.number : CMC → Nat
  | .c1 => 1 | .c2 => 2 | .c3 => 3 | .c4 => 4 | .c5 => 5 | .c6 => 6 | .c7 => 7 | .c8 => 8
  | .c9 => 9 | .c10 => 10 | .c11 => 11 | .c12 => 12 | .c13 => 13 | .c14 => 14 | .c15 => 15

/-- Annex II Part I: the category with a given number, if it is listed. -/
def CMC.ofNumber? : Nat → Option CMC
  | 1 => some .c1 | 2 => some .c2 | 3 => some .c3 | 4 => some .c4 | 5 => some .c5
  | 6 => some .c6 | 7 => some .c7 | 8 => some .c8 | 9 => some .c9 | 10 => some .c10
  | 11 => some .c11 | 12 => some .c12 | 13 => some .c13 | 14 => some .c14 | 15 => some .c15
  | _ => none

/-- Annex II Part I: numbering round-trips. -/
theorem CMC.ofNumber_number (c : CMC) : CMC.ofNumber? c.number = some c := by cases c <;> rfl

/-- Annex II Part I: no category beyond CMC 15 is listed. -/
theorem CMC.ofNumber_gt (n : Nat) (h : 15 < n) : CMC.ofNumber? n = none := by
  unfold CMC.ofNumber?
  split <;> first | rfl | omega

/-- Annex II: a component material, with the category it is claimed to belong to (`none` when
    it falls in none of the listed CMCs). -/
structure Component where
  /-- A description of the material. -/
  name : String := ""
  /-- Annex II Part I: its CMC, or `none` if it is in none of them. -/
  cmc : Option CMC
  /-- Annex II Part II: it meets the requirements of that CMC (input). -/
  meetsRequirements : Bool := true
  /-- Annex II, CMC 1 point 4: a nitrification, denitrification or urease inhibiting compound. -/
  inhibitingCompound : Bool := false
  /-- Annex III Part I point 4: for CMC 10, the derived product is manure. -/
  manure : Bool := false
  /-- Art. 19: the material was waste within Directive 2008/98/EC. -/
  wasDerivedFromWaste : Bool := false
  deriving DecidableEq, Repr

/-! ## Contaminant limits (Annex I Part II) -/

/-- Annex I Part II: the contaminants with limit values. -/
inductive Contaminant where
  /-- Cadmium (Cd). -/
  | cd
  /-- Hexavalent chromium (Cr VI). -/
  | crVI
  /-- Mercury (Hg). -/
  | hg
  /-- Nickel (Ni). -/
  | ni
  /-- Lead (Pb). -/
  | pb
  /-- Inorganic arsenic (As), PFC 1(A), 1(B), 3, 4 and 6. -/
  | asInorganic
  /-- Arsenic (As), PFC 1(C) and 2. -/
  | asTotal
  /-- Biuret (C2H5N3O2). -/
  | biuret
  /-- Perchlorate (ClO4-), PFC 1(C)(I). -/
  | perchlorate
  deriving DecidableEq, Repr

/-- Annex I Part II: every contaminant. -/
def allContaminants : List Contaminant :=
  [.cd, .crVI, .hg, .ni, .pb, .asInorganic, .asTotal, .biuret, .perchlorate]

/-- Helper for Annex I Part II: the list is complete. -/
theorem mem_allContaminants (c : Contaminant) : c ∈ allContaminants := by cases c <;> decide

/-- Annex I Part II: the basis on which a limit is expressed. -/
inductive Basis where
  /-- mg/kg dry matter. -/
  | dryMatter
  /-- mg/kg phosphorus pentoxide (PFC 1(B) and 1(C)(I) phosphate fertilisers). -/
  | perKgP2O5
  /-- mg/kg of total micronutrient content (PFC 1(C)(II)). -/
  | perKgMicronutrients
  /-- PFC 4 point 2a: bioavailable content. -/
  | bioavailable
  deriving DecidableEq, Repr

/-- Annex I Part II: a limit value, in µg per kg on its basis. -/
structure Limit where
  /-- The basis. -/
  basis : Basis
  /-- The maximum, in µg/kg. -/
  max : Nat
  deriving DecidableEq, Repr

/-- Helper for Annex I Part II: a limit in µg/kg dry matter. -/
def dm (x : Nat) : Option Limit := some ⟨.dryMatter, x⟩

/-- Annex I, PFC 1(B) point 3(a) and PFC 1(C)(I) point 2(a): the cadmium limit, 3 mg/kg dry
    matter, or 60 mg/kg P2O5 for a phosphate fertiliser. -/
def cdLimit (phosphate : Bool) : Option Limit :=
  if phosphate then some ⟨.perKgP2O5, harmonisedCdPhosphate⟩ else dm 3000

/-- Annex I Part II: the contaminant limit for a group, given whether the product is a
    phosphate fertiliser (at least 5 % P2O5) and whether it is a mineral growing medium for
    professional use (PFC 4 point 2a). -/
def limit (g : Group) (phosphate mineralPro : Bool) : Contaminant → Option Limit
  | c => match g, c with
    -- PFC 1(A) point 2
    | .organicFertiliser, .cd => dm 1500
    | .organicFertiliser, .crVI => dm 2000
    | .organicFertiliser, .hg => dm 1000
    | .organicFertiliser, .ni => dm 50000
    | .organicFertiliser, .pb => dm 120000
    | .organicFertiliser, .asInorganic => dm 40000
    | .organicFertiliser, .biuret => dm 0
    -- PFC 1(B) point 3
    | .organoMineral, .cd => cdLimit phosphate
    | .organoMineral, .crVI => dm 2000
    | .organoMineral, .hg => dm 1000
    | .organoMineral, .ni => dm 50000
    | .organoMineral, .pb => dm 120000
    | .organoMineral, .asInorganic => dm 40000
    | .organoMineral, .biuret => dm 12000000
    -- PFC 1(C)(I) point 2
    | .inorganicMacro, .cd => cdLimit phosphate
    | .inorganicMacro, .crVI => dm 2000
    | .inorganicMacro, .hg => dm 1000
    | .inorganicMacro, .ni => dm 100000
    | .inorganicMacro, .pb => dm 120000
    | .inorganicMacro, .asTotal => dm 40000
    | .inorganicMacro, .biuret => dm 12000000
    | .inorganicMacro, .perchlorate => dm 50000
    -- PFC 1(C)(II) point 3
    | .inorganicMicro, .asTotal => some ⟨.perKgMicronutrients, 1000000⟩
    | .inorganicMicro, .cd => some ⟨.perKgMicronutrients, 200000⟩
    | .inorganicMicro, .pb => some ⟨.perKgMicronutrients, 600000⟩
    | .inorganicMicro, .hg => some ⟨.perKgMicronutrients, 100000⟩
    | .inorganicMicro, .ni => some ⟨.perKgMicronutrients, 2000000⟩
    -- PFC 2 point 2
    | .liming, .cd => dm 2000
    | .liming, .crVI => dm 2000
    | .liming, .hg => dm 1000
    | .liming, .ni => dm 90000
    | .liming, .pb => dm 120000
    | .liming, .asTotal => dm 40000
    -- PFC 3(A) point 2
    | .organicSoilImprover, .cd => dm 2000
    | .organicSoilImprover, .crVI => dm 2000
    | .organicSoilImprover, .hg => dm 1000
    | .organicSoilImprover, .ni => dm 50000
    | .organicSoilImprover, .pb => dm 120000
    | .organicSoilImprover, .asInorganic => dm 40000
    -- PFC 3(B) point 2
    | .inorganicSoilImprover, .cd => dm 1500
    | .inorganicSoilImprover, .crVI => dm 2000
    | .inorganicSoilImprover, .hg => dm 1000
    | .inorganicSoilImprover, .ni => dm 100000
    | .inorganicSoilImprover, .pb => dm 120000
    | .inorganicSoilImprover, .asInorganic => dm 40000
    -- PFC 4 points 2 and 2a
    | .growingMedium, .cd => dm 1500
    | .growingMedium, .crVI => dm 2000
    | .growingMedium, .hg => dm 1000
    | .growingMedium, .ni => if mineralPro then some ⟨.bioavailable, 50000⟩ else dm 50000
    | .growingMedium, .pb => dm 120000
    | .growingMedium, .asInorganic => dm 40000
    -- PFC 6 point 2
    | .biostimulant, .cd => dm 1500
    | .biostimulant, .crVI => dm 2000
    | .biostimulant, .pb => dm 120000
    | .biostimulant, .hg => dm 1000
    | .biostimulant, .ni => dm 50000
    | .biostimulant, .asInorganic => dm 40000
    -- PFC 5 and PFC 7: no limits of their own; any other pair: no limit
    | _, _ => none

/-- Annex I: measured contaminant contents in µg per kg on each basis, plus the facts the
    limits depend on. -/
structure Analysis where
  /-- Content per kg dry matter (µg/kg). -/
  perKgDryMatter : Contaminant → Nat := fun _ => 0
  /-- Content per kg P2O5 (µg/kg). -/
  perKgP2O5 : Contaminant → Nat := fun _ => 0
  /-- Content per kg of total micronutrient content (µg/kg). -/
  perKgMicronutrients : Contaminant → Nat := fun _ => 0
  /-- Bioavailable content (µg/kg). -/
  bioavailable : Contaminant → Nat := fun _ => 0
  /-- Total phosphorus as P2O5, % by mass in basis points. -/
  p2o5Bp : Nat := 0
  /-- Copper, µg/kg dry matter. -/
  copper : Nat := 0
  /-- Zinc, µg/kg dry matter. -/
  zinc : Nat := 0
  /-- PFC 1(B) point 4, PFC 1(C)(I) point 3: copper intentionally added to correct a soil
      micronutrient deficiency and declared under Annex III. -/
  copperAddedDeclared : Bool := false
  /-- PFC 1(B) point 4, PFC 1(C)(I) point 3: the same for zinc. -/
  zincAddedDeclared : Bool := false
  /-- Annex III Part I point 9: chloride, µg/kg dry matter. -/
  chloride : Nat := 0
  /-- Annex III Part I point 7b(a): selenium, µg/kg dry matter. -/
  selenium : Nat := 0

/-- Annex I: the measured value on a basis. -/
def Analysis.value (a : Analysis) : Basis → Contaminant → Nat
  | .dryMatter => a.perKgDryMatter
  | .perKgP2O5 => a.perKgP2O5
  | .perKgMicronutrients => a.perKgMicronutrients
  | .bioavailable => a.bioavailable

/-- Annex I, PFC 1(B) point 3(a)(ii), PFC 1(C)(I) point 2(a)(ii): a phosphate fertiliser has a
    total P content of 5 % P2O5-equivalent or more. -/
def Analysis.isPhosphate (a : Analysis) : Bool := decide (500 ≤ a.p2o5Bp)

/-- Annex I Part II: every contaminant is within the limit of the group. -/
def withinContaminantLimits (g : Group) (phosphate mineralPro : Bool) (a : Analysis) : Bool :=
  allContaminants.all fun c =>
    match limit g phosphate mineralPro c with
    | none => true
    | some l => decide (a.value l.basis c ≤ l.max)

/-- Annex I Part II: a product that exceeds any contaminant limit of its group is not within
    the limits. -/
theorem exceed_not_within (g : Group) (ph mp : Bool) (a : Analysis) (c : Contaminant) (l : Limit)
    (h : limit g ph mp c = some l) (hx : l.max < a.value l.basis c) :
    withinContaminantLimits g ph mp a = false := by
  cases hw : withinContaminantLimits g ph mp a
  · rfl
  · exfalso
    unfold withinContaminantLimits at hw
    have hc := (List.all_eq_true.mp hw) c (mem_allContaminants c)
    rw [h] at hc
    simp only [decide_eq_true_eq] at hc
    omega

/-- Annex I Part II: lowering every measured value keeps a product within the limits. -/
theorem within_mono (g : Group) (ph mp : Bool) (a b : Analysis)
    (hle : ∀ bs c, b.value bs c ≤ a.value bs c)
    (h : withinContaminantLimits g ph mp a = true) : withinContaminantLimits g ph mp b = true := by
  unfold withinContaminantLimits at *
  rw [List.all_eq_true] at *
  intro c hc
  have hac := h c hc
  revert hac
  cases limit g ph mp c with
  | none => intro _; rfl
  | some l =>
    simp only [decide_eq_true_eq]
    intro hac
    have := hle l.basis c
    omega

/-- Annex I, PFC 1(B) and 1(C)(I): a phosphate fertiliser's cadmium is measured per kg of P2O5,
    with the 60 mg/kg limit. -/
theorem cd_phosphate_60 (g : Group) (hg : g = .organoMineral ∨ g = .inorganicMacro) (mp : Bool) :
    limit g true mp .cd = some ⟨.perKgP2O5, 60000⟩ := by
  rcases hg with rfl | rfl <;> rfl

/-- Annex I, PFC 5: an inhibitor has no contaminant limits (a natural property that fails:
    Annex I does not cap them; only Art. 4(2) and the CMCs do). -/
theorem inhibitor_no_limits (ph mp : Bool) (a : Analysis) :
    withinContaminantLimits .inhibitor ph mp a = true := by
  unfold withinContaminantLimits
  rw [List.all_eq_true]
  intro c _
  cases c <;> rfl

/-- Annex I, PFC 1(A) point 2: biuret must not be present in an organic fertiliser. -/
theorem organic_no_biuret (ph mp : Bool) : limit .organicFertiliser ph mp .biuret = dm 0 := rfl

/-- Annex I, PFC 1(B) point 4, PFC 1(C)(I) point 3, and the copper and zinc points of PFC 1(A),
    2, 3, 4 and 6: the copper and zinc limits (µg/kg dry matter), and whether the
    intentional-addition exception exists. -/
def cuZnLimit : Group → Option (Nat × Nat × Bool)
  | .organicFertiliser => some (300000, 800000, false)
  | .organoMineral => some (600000, 1500000, true)
  | .inorganicMacro => some (600000, 1500000, true)
  | .liming => some (300000, 800000, false)
  | .organicSoilImprover => some (300000, 800000, false)
  | .inorganicSoilImprover => some (300000, 800000, false)
  | .growingMedium => some (200000, 500000, false)
  | .biostimulant => some (600000, 1500000, false)
  | .inorganicMicro | .inhibitor | .blend => none

/-- Annex I: copper and zinc are within their limits, the exception lifting the limit of the
    element added and declared. -/
def cuZnOk (g : Group) (a : Analysis) : Bool :=
  match cuZnLimit g with
  | none => true
  | some (cu, zn, exc) =>
    (decide (a.copper ≤ cu) || (exc && a.copperAddedDeclared)) &&
    (decide (a.zinc ≤ zn) || (exc && a.zincAddedDeclared))

/-- Annex I, PFC 6 point 3: no exception for a plant biostimulant, even if declared. -/
theorem biostimulant_copper_no_exception (a : Analysis) (h : 600000 < a.copper) :
    cuZnOk .biostimulant a = false := by
  simp only [cuZnOk, cuZnLimit, Bool.and_eq_false_iff, Bool.or_eq_false_iff,
    decide_eq_false_iff_not, Bool.false_and, and_true]
  left
  omega

/-! ## PFC-specific samples (Annex I Part II) -/

/-- Annex I: the composition figures used by the sampled PFC requirements (% by mass in basis
    points unless stated). -/
structure Composition where
  /-- Organic carbon (Corg). -/
  organicCarbonBp : Nat := 0
  /-- Dry matter. -/
  dryMatterBp : Nat := 10000
  /-- Total nitrogen (N). -/
  totalNBp : Nat := 0
  /-- Nitrogen as a result of ammonium nitrate. -/
  nFromAmmoniumNitrateBp : Nat := 0
  /-- Combustible material measured as carbon. -/
  combustibleCarbonBp : Nat := 0
  /-- pH of a 10 g in 100 ml solution, in tenths. -/
  pHTenths : Nat := 70
  /-- Copper, µg/kg (PFC 1(C)(I)(a)(i-ii)(A) point 9). -/
  copperAN : Nat := 0
  /-- Annex I Part II point 6: phosphonates intentionally added. -/
  phosphonatesAdded : Bool := false
  /-- Annex I Part II point 6: phosphonates present. -/
  phosphonatesBp : Nat := 0
  deriving DecidableEq, Repr

/-- Annex I Part II point 6: no intentional phosphonates; unintentional ones at most 0,5 %. -/
def phosphonatesOk (c : Composition) : Bool := !c.phosphonatesAdded && decide (c.phosphonatesBp ≤ 50)

/-- Annex I, PFC 1(C)(I)(a)(i-ii)(A) point 6: maximum combustible material, 0,2 % at 31,5 % N or
    more, 0,4 % from 28 % to below 31,5 %. -/
def maxCombustibleBp (totalNBp : Nat) : Nat := if 3150 ≤ totalNBp then 20 else 40

/-- Annex I, PFC 1(C)(I)(a)(i-ii)(A) points 1, 6, 7, 9 (sample): at least 28 % N from ammonium
    nitrate, combustible material, pH at least 4,5, copper at most 10 mg/kg. -/
def ammoniumNitrateOk (c : Composition) : Bool :=
  decide (2800 ≤ c.nFromAmmoniumNitrateBp) && decide (c.combustibleCarbonBp ≤ maxCombustibleBp c.totalNBp)
    && decide (45 ≤ c.pHTenths) && decide (c.copperAN ≤ 10000)

/-- Annex I: the sampled PFC-specific figures. PFC 1(A)(I) point 3, 1(A)(II) point 3, 1(B)(I)
    point 3, 1(B)(II) point 3, 3(A) points 5 and 6, 1(C)(I)(a)(i-ii)(A). -/
def pfcSpecificOk (p : PFC) (c : Composition) : Bool :=
  match p with
  | .solidOrganicFertiliser => decide (1500 ≤ c.organicCarbonBp)
  | .liquidOrganicFertiliser => decide (500 ≤ c.organicCarbonBp)
  | .solidOrganoMineral => decide (750 ≤ c.organicCarbonBp)
  | .liquidOrganoMineral => decide (300 ≤ c.organicCarbonBp)
  | .organicSoilImprover => decide (2000 ≤ c.dryMatterBp) && decide (750 ≤ c.organicCarbonBp)
  | .straightAmmoniumNitrateHighN | .compoundAmmoniumNitrateHighN => ammoniumNitrateOk c
  | _ => true

/-- Annex I, PFC 1(C)(I)(a)(i-ii)(A) point 6: the stricter limit at higher nitrogen content. -/
theorem maxCombustible_antitone {a b : Nat} (h : a ≤ b) : maxCombustibleBp b ≤ maxCombustibleBp a := by
  unfold maxCombustibleBp
  split <;> split <;> omega

/-! ## Annex II samples -/

/-- Annex II, CMC 3 point 3: one of the four temperature-time profiles (°C, days). -/
def compostProfileOk (tempC days : Nat) : Bool :=
  (decide (70 ≤ tempC) && decide (3 ≤ days)) || (decide (65 ≤ tempC) && decide (5 ≤ days)) ||
    (decide (60 ≤ tempC) && decide (7 ≤ days)) || (decide (55 ≤ tempC) && decide (14 ≤ days))

/-- Annex II, CMC 3 point 3: hotter or longer composting never breaks a profile. -/
theorem compostProfile_mono {t t' d d' : Nat} (ht : t ≤ t') (hd : d ≤ d')
    (h : compostProfileOk t d = true) : compostProfileOk t' d' = true := by
  simp only [compostProfileOk, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Annex II, CMC 3 point 4: macroscopic impurities above 2 mm and PAH16 (mg/kg dry matter for
    impurities, µg/kg for PAH16). -/
structure CompostQuality where
  /-- PAH16, µg/kg dry matter. -/
  pah16 : Nat := 0
  /-- Glass above 2 mm, mg/kg dry matter. -/
  glass : Nat := 0
  /-- Metal above 2 mm, mg/kg dry matter. -/
  metal : Nat := 0
  /-- Plastics above 2 mm, mg/kg dry matter. -/
  plastics : Nat := 0
  deriving DecidableEq, Repr

/-- Annex II, CMC 3 point 4: the plastics limit on a date, 3 g/kg, then 2,5 g/kg from 16 July
    2026. -/
def plasticsLimit (d : Date) : Nat := if compostPlasticsFrom ≤ d then 2500 else 3000

/-- Annex II, CMC 3 point 4: PAH16 at most 6 mg/kg; each impurity at most 3 g/kg (plastics as
    `plasticsLimit`); their sum at most 5 g/kg. -/
def CompostQuality.ok (q : CompostQuality) (d : Date) : Bool :=
  decide (q.pah16 ≤ 6000) && decide (q.glass ≤ 3000) && decide (q.metal ≤ 3000)
    && decide (q.plastics ≤ plasticsLimit d) && decide (q.glass + q.metal + q.plastics ≤ 5000)

/-- Annex II, CMC 3 point 4: the plastics limit only tightens over time. -/
theorem plasticsLimit_antitone {a b : Date} (h : a ≤ b) : plasticsLimit b ≤ plasticsLimit a := by
  unfold plasticsLimit
  by_cases ha : compostPlasticsFrom ≤ a
  · have hb : compostPlasticsFrom ≤ b := by
      show compostPlasticsFrom.toDays ≤ b.toDays
      have h1 : compostPlasticsFrom.toDays ≤ a.toDays := ha
      have h2 : a.toDays ≤ b.toDays := h
      omega
    simp [ha, hb]
  · by_cases hb : compostPlasticsFrom ≤ b <;> simp [ha, hb]

/-- Annex II, CMC 7: the listed micro-organisms. -/
inductive MicroOrganism where
  /-- Azotobacter spp. -/
  | azotobacter
  /-- Mycorrhizal fungi. -/
  | mycorrhizalFungi
  /-- Rhizobium spp. -/
  | rhizobium
  /-- Azospirillum spp. -/
  | azospirillum
  /-- Any other micro-organism (not listed). -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- Annex II, CMC 7: the micro-organism is in the table. -/
def MicroOrganism.listed : MicroOrganism → Bool
  | .other _ => false
  | _ => true

/-- Annex II, CMC 7: listed, and no processing other than drying or freeze-drying. -/
def cmc7Ok (m : MicroOrganism) (onlyDriedOrFreezeDried : Bool) : Bool :=
  m.listed && onlyDriedOrFreezeDried

/-- Annex II, CMC 8 points 2 and 4: at least 60 % soluble at pH 7,5 and 100 °C; at most
    600 ppm free formaldehyde. -/
def cmc8Ok (solubleBp formaldehydePpm : Nat) : Bool :=
  decide (6000 ≤ solubleBp) && decide (formaldehydePpm ≤ 600)

/-! ## Labelling (Annex III Part I) -/

/-- Annex III Part I: the facts of a label. -/
structure Label where
  /-- Point 1(a), (b): the PFC designations claimed. -/
  designations : List PFC := []
  /-- Point 1(c) to (h): quantity, instructions, storage, risk measures, ingredients. -/
  generalInformation : Bool := true
  /-- Point 4: the 21-day grazing instruction is given. -/
  grazingInstruction : Bool := false
  /-- Point 7b(a): the selenium content is indicated. -/
  seleniumIndicated : Bool := false
  /-- Point 9: the phrase "poor in chloride" or similar is used. -/
  poorInChlorideClaim : Bool := false
  /-- Point 8: other information is misleading, unverifiable or claims plant protection. -/
  improperClaims : Bool := false
  deriving DecidableEq, Repr

/-! ## Products (Arts. 4 and 5) -/

/-- Art. 4(1): an EU fertilising product as assessed. -/
structure Product where
  /-- Annex I: the PFC of its claimed function. -/
  pfc : PFC
  /-- Annex III Part I point 2: further PFCs for which conformity assessment succeeded. -/
  otherAssessedPFCs : List PFC := []
  /-- Annex II: its component materials. -/
  components : List Component
  /-- Annex I: contaminant analysis. -/
  analysis : Analysis := {}
  /-- Annex I: composition figures. -/
  composition : Composition := {}
  /-- PFC 4 point 2a: a growing medium totally composed of mineral constituents offered for
      professional use in horticulture, green roofs or green walls. -/
  mineralProfessional : Bool := false
  /-- PFC 7 point 1: the PFCs of the component EU fertilising products of a blend. -/
  blendComponents : List PFC := []
  /-- PFC 7 point 1: compliance of each component EU fertilising product has been demonstrated. -/
  blendComponentsDemonstrated : Bool := true
  /-- Annex IV Part I point 1.3(a): for a blend, nitrogen from a PFC 1(C)(I)(a)(i-ii)(A)
      product, in basis points. -/
  blendNFromAmmoniumNitrateBp : Nat := 0
  /-- Annex I and Art. 4(2): the requirements not modelled here are met (input). -/
  otherRequirementsMet : Bool := true
  /-- Annex III: the label. -/
  label : Label := {}

/-- Annex I Part II: the contaminant limits of the product's PFC are met. -/
def Product.contaminantsOk (p : Product) : Bool :=
  withinContaminantLimits p.pfc.group p.analysis.isPhosphate p.mineralProfessional p.analysis

/-- Annex I, PFC 7 point 1: two or more EU fertilising products of PFC 1 to PFC 6 whose
    compliance has been demonstrated. -/
def Product.blendOk (p : Product) : Bool :=
  if p.pfc = .blend then
    decide (2 ≤ p.blendComponents.length) && p.blendComponents.all (· != .blend)
      && p.blendComponentsDemonstrated
  else true

/-- Art. 4(1)(a), Annex I: the requirements of the relevant PFC. -/
def Product.annexIOk (p : Product) : Bool :=
  p.contaminantsOk && cuZnOk p.pfc.group p.analysis && phosphonatesOk p.composition
    && pfcSpecificOk p.pfc p.composition && p.blendOk && p.otherRequirementsMet

/-- Annex II, CMC 7: micro-organisms only in a PFC 6(A) product (or a blend containing one). -/
def cmc7Allowed (p : PFC) (x : Component) : Bool :=
  x.cmc != some .c7 || p == .microbialBiostimulant || p == .blend

/-- Art. 4(1)(b), Annex II first sentence: solely component materials complying with one or more
    listed CMCs. -/
def Product.annexIIOk (p : Product) : Bool :=
  !p.components.isEmpty &&
    p.components.all fun x => x.cmc.isSome && x.meetsRequirements && cmc7Allowed p.pfc x

/-- Annex III Part I point 1(a), (b), 2: the designations claimed. -/
def Product.designationsOk (p : Product) : Bool :=
  if p.pfc = .blend then p.label.designations == p.blendComponents
  else p.label.designations.contains p.pfc &&
    p.label.designations.all fun d => d == p.pfc || p.otherAssessedPFCs.contains d

/-- Annex III Part I point 4: a CMC 10 derived product other than manure. -/
def Product.needsGrazingInstruction (p : Product) : Bool :=
  p.components.any fun x => x.cmc == some .c10 && !x.manure

/-- Annex III Part I point 7b(a): CMC 15 material and selenium above 10 mg/kg dry matter. -/
def Product.needsSelenium (p : Product) : Bool :=
  p.components.any (fun x => x.cmc == some .c15) && decide (10000 < p.analysis.selenium)

/-- Art. 4(1)(c), Annex III Part I points 1, 2, 4, 7b(a), 8, 9. -/
def Product.labelOk (p : Product) : Bool :=
  p.designationsOk && p.label.generalInformation
    && (!p.needsGrazingInstruction || p.label.grazingInstruction)
    && (!p.needsSelenium || p.label.seleniumIndicated)
    && (!p.label.poorInChlorideClaim || decide (p.analysis.chloride < 30000000))
    && !p.label.improperClaims

/-- Art. 4(1), Art. 5: the product complies with the Regulation. -/
def Product.conforms (p : Product) : Bool := p.annexIOk && p.annexIIOk && p.labelOk

/-- Art. 4(1)(a), Annex I: a product exceeding a contaminant limit of its PFC never conforms. -/
theorem exceeding_limit_never_conforms (p : Product) (c : Contaminant) (l : Limit)
    (h : limit p.pfc.group p.analysis.isPhosphate p.mineralProfessional c = some l)
    (hx : l.max < p.analysis.value l.basis c) : p.conforms = false := by
  have hw := exceed_not_within _ _ _ _ c l h hx
  simp [Product.conforms, Product.annexIOk, Product.contaminantsOk, hw]

/-- Art. 4(1)(b), Annex II: a product containing a component material that is in no listed CMC
    never conforms. -/
theorem unlisted_cmc_never_conforms (p : Product) (x : Component) (hx : x ∈ p.components)
    (hn : x.cmc = none) : p.conforms = false := by
  have h2 : p.annexIIOk = false := by
    cases h : p.annexIIOk
    · rfl
    · exfalso
      simp only [Product.annexIIOk, Bool.and_eq_true, List.all_eq_true] at h
      have := h.2 x hx
      simp [hn] at this
  simp [Product.conforms, h2]

/-- Art. 5: an EU fertilising product may be made available only if it complies. -/
def mayMakeAvailable (p : Product) : Bool := p.conforms

/-- Art. 5, Annex II: a product with an unlisted component material may never be made
    available as an EU fertilising product. -/
theorem unlisted_never_available (p : Product) (x : Component) (hx : x ∈ p.components)
    (hn : x.cmc = none) : mayMakeAvailable p = false :=
  unlisted_cmc_never_conforms p x hx hn

/-- Art. 13(1), Art. 14(2): presumption of conformity from a harmonised standard whose reference
    is published in the Official Journal (kind from `EuLaw.InternalMarket.Standardisation`), or
    from a common specification. -/
def presumedConforming (kind : Standardisation.Kind) (referencePublished commonSpecification : Bool) :
    Bool :=
  (kind == .harmonisedStandard && referencePublished) || commonSpecification

/-- Art. 13(1): a European standard that is not harmonised gives no presumption. -/
theorem european_standard_no_presumption (r : Bool) :
    presumedConforming .europeanStandard r false = false := rfl

/-! ## Conformity assessment (Art. 15, Annex IV Part I) -/

/-- Annex IV Part II: the conformity assessment modules. -/
inductive Module where
  /-- Module A: internal production control. -/
  | A
  /-- Module A1: internal production control plus supervised product testing. -/
  | A1
  /-- Module B (EU-type examination) followed by Module C (conformity to type). -/
  | BC
  /-- Module D1: quality assurance of the production process. -/
  | D1
  deriving DecidableEq, Repr

/-- Annex IV Part I points 1.3(a), 2, 3.3, 4.2: the ammonium nitrate fertiliser of high
    nitrogen content, or a blend with 28 % or more N from one. -/
def Product.highNitrogenAN (p : Product) : Bool :=
  p.pfc.isAmmoniumNitrateHighN || (p.pfc == .blend && decide (2800 ≤ p.blendNFromAmmoniumNitrateBp))

/-- Annex IV Part I point 1.1: the component materials for Module A. -/
def moduleAMaterial (x : Component) : Bool :=
  match x.cmc with
  | some .c1 => !x.inhibitingCompound
  | some .c4 | some .c6 | some .c8 | some .c11 => true
  | _ => false

/-- Annex IV Part I point 3.1: the component materials for Modules B and C. -/
def moduleBCMaterial (x : Component) : Bool :=
  match x.cmc with
  | some .c1 | some .c2 | some .c4 | some .c6 | some .c7 | some .c8 | some .c9 | some .c10
  | some .c11 => true
  | _ => false

/-- Annex IV Part I: whether a module may be used for a product. -/
def moduleAllowed (p : Product) : Module → Bool
  | .A => !p.highNitrogenAN && p.pfc.group != .inhibitor && p.pfc.group != .biostimulant
      && (p.pfc == .blend || p.components.all moduleAMaterial)
  | .A1 => p.highNitrogenAN
  | .BC => !p.highNitrogenAN && (p.pfc == .blend || p.components.all moduleBCMaterial)
  | .D1 => !p.highNitrogenAN

/-- Annex IV Part I points 2 and 4.1: some module is always available. -/
theorem module_exists (p : Product) : ∃ m, moduleAllowed p m = true := by
  cases h : p.highNitrogenAN
  · exact ⟨.D1, by simp [moduleAllowed, h]⟩
  · exact ⟨.A1, by simp [moduleAllowed, h]⟩

/-- Annex IV Part I points 1.3(a), 2, 3.3, 4.2: the ammonium nitrate fertiliser of high
    nitrogen content can only use Module A1. -/
theorem highN_only_A1 (p : Product) (h : p.highNitrogenAN = true) (m : Module)
    (hm : moduleAllowed p m = true) : m = .A1 := by
  cases m <;> simp_all [moduleAllowed]

/-- Annex IV Part I points 1.1 and 3.1(e): wherever Module A may be used, Modules B and C may
    too. -/
theorem A_implies_BC (p : Product) (h : moduleAllowed p .A = true) : moduleAllowed p .BC = true := by
  simp only [moduleAllowed, Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
    Bool.or_eq_true, beq_iff_eq, List.all_eq_true] at h ⊢
  refine ⟨h.1.1.1, ?_⟩
  rcases h.2 with hb | hall
  · exact Or.inl hb
  · right
    intro x hx
    have := hall x hx
    revert this
    unfold moduleAMaterial moduleBCMaterial
    cases x.cmc with
    | none => simp
    | some c => cases c <;> simp

/-- Annex IV Part I: a non-blend product with compost, digestate other than fresh crop
    digestate or a CMC 12 to 15 material can only use Module D1 (or A1 if it is the ammonium
    nitrate fertiliser). -/
theorem onlyD1 (p : Product) (hb : p.pfc ≠ .blend) (hn : p.highNitrogenAN = false)
    (x : Component) (hx : x ∈ p.components)
    (hc : x.cmc = some .c3 ∨ x.cmc = some .c5 ∨ x.cmc = some .c12 ∨ x.cmc = some .c13 ∨
      x.cmc = some .c14 ∨ x.cmc = some .c15)
    (m : Module) (hm : moduleAllowed p m = true) : m = .D1 := by
  have hA : moduleAMaterial x = false := by
    unfold moduleAMaterial; rcases hc with h | h | h | h | h | h <;> simp [h]
  have hB : moduleBCMaterial x = false := by
    unfold moduleBCMaterial; rcases hc with h | h | h | h | h | h <;> simp [h]
  have hpb : (p.pfc == PFC.blend) = false := by simp [hb]
  cases m with
  | A =>
    exfalso
    simp only [moduleAllowed, hpb, Bool.false_or, Bool.and_eq_true, List.all_eq_true] at hm
    have := hm.2 x hx
    rw [hA] at this
    exact Bool.false_ne_true this
  | A1 => simp [moduleAllowed, hn] at hm
  | BC =>
    exfalso
    simp only [moduleAllowed, hpb, Bool.false_or, Bool.and_eq_true, List.all_eq_true] at hm
    have := hm.2 x hx
    rw [hB] at this
    exact Bool.false_ne_true this
  | D1 => rfl

/-- Annex IV Part I point 1.3(b), (c): Module A is never available for inhibitors and plant
    biostimulants. -/
theorem no_A_for_inhibitor_or_biostimulant (p : Product)
    (h : p.pfc.group = .inhibitor ∨ p.pfc.group = .biostimulant) : moduleAllowed p .A = false := by
  rcases h with h | h <;> simp [moduleAllowed, h]

/-- Art. 18(3), Annex IV Part II: the notified body's identification number follows the CE
    marking (Module A1 point 5.1, Module D1 point 7.1; not Module A point 4.1 nor Module C
    point 3.1). -/
def Module.notifiedBodyNumber : Module → Bool
  | .A1 | .D1 => true
  | .A | .BC => false

/-! ## CE marking and economic operators (Arts. 6 to 12, 16 to 18) -/

/-- Arts. 17 and 18: an affixing of the CE marking on an EU fertilising product. -/
structure Marking where
  /-- Art. 17: the general principles of Art. 30 of Regulation (EC) No 765/2008. -/
  affixing : Accreditation.CEAffixing := {}
  /-- Art. 18(1): on the packaging or, without packaging, on an accompanying document. -/
  onPackagingOrDocument : Bool := true
  /-- Art. 18(2): affixed before the product is placed on the market. -/
  beforePlacing : Bool := true
  /-- Art. 18(3): the notified body's identification number follows it. -/
  notifiedBodyNumberShown : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 17 and 18: the marking is lawful for the module used. -/
def Marking.lawful (mk : Marking) (m : Module) : Bool :=
  mk.affixing.lawful && mk.onPackagingOrDocument && mk.beforePlacing
    && (!m.notifiedBodyNumber || mk.notifiedBodyNumberShown)

/-- Art. 6(2), Art. 15: the manufacturer may draw up the EU declaration of conformity and affix
    the CE marking only after an applicable module has demonstrated compliance. -/
def mayAffixCE (p : Product) (m : Module) (assessmentCompleted : Bool) : Bool :=
  moduleAllowed p m && assessmentCompleted && p.conforms

/-- Art. 6(2), Annex II: the CE marking may never be affixed to a product with an unlisted
    component material. -/
theorem unlisted_no_CE (p : Product) (x : Component) (hx : x ∈ p.components) (hn : x.cmc = none)
    (m : Module) (d : Bool) : mayAffixCE p m d = false := by
  simp [mayAffixCE, unlisted_cmc_never_conforms p x hx hn]

/-- Art. 6(2), Annex I: the CE marking may never be affixed to a product exceeding a contaminant
    limit. -/
theorem exceeding_no_CE (p : Product) (c : Contaminant) (l : Limit)
    (h : limit p.pfc.group p.analysis.isPhosphate p.mineralProfessional c = some l)
    (hx : l.max < p.analysis.value l.basis c) (m : Module) (d : Bool) : mayAffixCE p m d = false := by
  simp [mayAffixCE, exceeding_limit_never_conforms p c l h hx]

/-- Art. 2(2) read literally: CE marked is enough to be an "EU fertilising product", even when
    the product does not conform. The requested statement holds for conformity, not for the
    defined term. -/
theorem literal_reading_fails :
    ∃ (m : Material) (p : Product), isEUFertilisingProduct m = true ∧ p.conforms = false :=
  ⟨{}, { pfc := .growingMedium, components := [{ cmc := none }] }, by decide,
    unlisted_cmc_never_conforms _ { cmc := none } (List.mem_singleton.mpr rfl) rfl⟩

/-- Art. 6(3), Art. 7(2)(a), Art. 8(8), Art. 11(b), Art. 12(2): the five-year retention period
    from the relevant date. -/
def retentionEnd (d : Date) : Date := d.addMonths 60

/-- Art. 6(3): the retention period ends after it starts. -/
theorem retentionEnd_after {d : Date} (h : d.Valid) : d ≤ retentionEnd d :=
  Date.toDays_le_addMonths h 60

/-- Art. 7(1), (2): tasks of a manufacturer. -/
inductive Task where
  /-- Art. 6(1): design and manufacture in accordance with Annexes I and II. -/
  | designAndManufacture
  /-- Art. 6(2): draw up the technical documentation. -/
  | drawUpTechnicalDocumentation
  /-- Art. 7(2)(a): keep the declaration and documentation for authorities. -/
  | keepDocumentation
  /-- Art. 7(2)(b): provide information on reasoned request. -/
  | provideInformation
  /-- Art. 7(2)(c): cooperate on action to eliminate risks. -/
  | cooperate
  deriving DecidableEq, Repr

/-- Art. 7(1): the tasks that may be in an authorised representative's mandate. -/
def Task.mandateable : Task → Bool
  | .designAndManufacture | .drawUpTechnicalDocumentation => false
  | _ => true

/-- Art. 7(2): the tasks a mandate must at least allow. -/
def minimumMandate : List Task := [.keepDocumentation, .provideInformation, .cooperate]

/-- Art. 7(1), (2): the minimum mandate contains only mandateable tasks. -/
theorem minimumMandate_ok : minimumMandate.all Task.mandateable = true := rfl

/-- Art. 10: an importer or distributor who markets under its own name or trademark, or modifies
    a product so that compliance may be affected, is a manufacturer. -/
def effectiveRole (r : Accreditation.Role) (ownName modifies : Bool) : Accreditation.Role :=
  if (r == .importer || r == .distributor) && (ownName || modifies) then .manufacturer else r

/-- Art. 10: a distributor relabelling under its own brand bears the manufacturer's duties. -/
theorem distributor_own_brand : effectiveRole .distributor true false = .manufacturer := rfl

/-- Art. 11(a): an importer or distributor who packages or repackages and is not a manufacturer
    under Art. 10 must indicate "packaged by" or "repackaged by". -/
def mustIndicatePackager (r : Accreditation.Role) (ownName modifies packages : Bool) : Bool :=
  packages && (r == .importer || r == .distributor) && effectiveRole r ownName modifies != .manufacturer

/-- Art. 8(2): the importer's checks before placing a product on the market. -/
structure ImporterCheck where
  /-- Art. 8(2): the conformity assessment was carried out by the manufacturer. -/
  assessmentCarriedOut : Bool := true
  /-- Art. 8(2): the manufacturer drew up the technical documentation. -/
  technicalDocumentation : Bool := true
  /-- Art. 8(2): the required documents accompany the product. -/
  documentsAccompany : Bool := true
  /-- Art. 8(2): Art. 6(5) and (6) (identification and contact details) were complied with. -/
  art6_5_6 : Bool := true
  /-- Art. 8(2), second subparagraph: the importer considers or has reason to believe the
      product does not conform. -/
  believesNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(1), (2): the importer may place the product on the market. -/
def ImporterCheck.mayPlace (c : ImporterCheck) : Bool :=
  c.assessmentCarriedOut && c.technicalDocumentation && c.documentsAccompany && c.art6_5_6
    && !c.believesNonConforming

/-- Art. 9(2): the distributor's checks before making a product available. -/
structure DistributorCheck where
  /-- Art. 9(2): accompanied by the required documents and the Art. 6(7) or 8(4) information in
      a language easily understood by end-users there. -/
  documentsInLanguage : Bool := true
  /-- Art. 9(2): Art. 6(5), (6) and Art. 8(3) were complied with. -/
  identificationComplied : Bool := true
  /-- Art. 9(2), second subparagraph: reason to believe the product does not conform. -/
  believesNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(2): the distributor may make the product available. -/
def DistributorCheck.mayMakeAvailable (c : DistributorCheck) : Bool :=
  c.documentsInLanguage && c.identificationComplied && !c.believesNonConforming

/-- Art. 8(2), Art. 9(2): doubt about conformity blocks both importer and distributor. -/
theorem doubt_blocks (i : ImporterCheck) (d : DistributorCheck) (hi : i.believesNonConforming = true)
    (hd : d.believesNonConforming = true) : i.mayPlace = false ∧ d.mayMakeAvailable = false := by
  simp [ImporterCheck.mayPlace, DistributorCheck.mayMakeAvailable, hi, hd]

/-! ## End-of-waste status (Art. 19) -/

/-- Art. 19: the date from which waste in the product ceases to be waste: the drawing up of the
    EU declaration of conformity, if the product complies; otherwise it does not cease. -/
def endOfWaste (p : Product) (declarationDrawnUp : Option Date) : Option Date :=
  if p.components.any (·.wasDerivedFromWaste) && p.conforms then declarationDrawnUp else none

/-- Art. 19: waste in a non-compliant product never ceases to be waste under this Regulation. -/
theorem endOfWaste_needs_conformity (p : Product) (h : p.conforms = false) (d : Option Date) :
    endOfWaste p d = none := by
  simp [endOfWaste, h]

/-! ## Formal non-compliance (Art. 41) -/

/-- Art. 41(1): the findings of formal non-compliance. -/
inductive FormalFinding where
  /-- Art. 41(1)(a): CE marking in violation of Art. 30 of Regulation (EC) No 765/2008 or
      Art. 18. -/
  | ceMarking
  /-- Art. 41(1)(b): notified body number wrongly affixed or missing. -/
  | notifiedBodyNumber
  /-- Art. 41(1)(c): no or incorrect EU declaration of conformity. -/
  | declaration
  /-- Art. 41(1)(d): technical documentation unavailable or incomplete. -/
  | technicalDocumentation
  /-- Art. 41(1)(e): Art. 6(6) or 8(3) information absent, false or incomplete. -/
  | contactInformation
  /-- Art. 41(1)(f): another administrative requirement of Art. 6 or 8. -/
  | otherAdministrative
  deriving DecidableEq, Repr

/-- Art. 41(1): the CE-marking findings for a marking under a module. -/
def markingFindings (mk : Marking) (m : Module) : List FormalFinding :=
  (if mk.affixing.lawful && mk.onPackagingOrDocument && mk.beforePlacing then [] else [.ceMarking])
    ++ (if !m.notifiedBodyNumber || mk.notifiedBodyNumberShown then [] else [.notifiedBodyNumber])

/-- Art. 41(1): a lawful marking gives no finding. -/
theorem lawful_no_findings (mk : Marking) (m : Module) (h : mk.lawful m = true) :
    markingFindings mk m = [] := by
  simp only [Marking.lawful, Bool.and_eq_true] at h
  simp [markingFindings, h]

/-- Art. 41(1), (2): the Member State's response: none, a requirement to end the
    non-compliance, or restriction where it persists. -/
inductive Response where
  /-- No finding. -/
  | none
  /-- Art. 41(1): require the economic operator to end it. -/
  | requireEnd
  /-- Art. 41(2): restrict, prohibit, recall or withdraw. -/
  | restrict
  deriving DecidableEq, Repr

/-- Art. 41(1), (2): the response to findings. -/
def response (findings : List FormalFinding) (persists : Bool) : Response :=
  if findings.isEmpty then .none else if persists then .restrict else .requireEnd

/-! ## Transitional provisions (Art. 52) and digital labelling (Reg. 2024/2516) -/

/-- Art. 52: an "EC fertiliser" placed on the market before 16 July 2022 under Regulation (EC)
    No 2003/2003 may not be impeded. -/
def ecFertiliserProtected (placedOn : Date) : Bool := decide (placedOn < appliesFrom)

/-- Art. 52: protection is for products placed before, not on, 16 July 2022. -/
theorem ecFertiliser_boundary :
    ecFertiliserProtected ⟨2022, 7, 15⟩ = true ∧ ecFertiliserProtected ⟨2022, 7, 16⟩ = false := by
  decide

/-- Art. 6(7) and, from 1 May 2027, Art. 11a (inserted by Reg. 2024/2516): the form in which the
    Annex III labelling elements are provided. -/
inductive LabelForm where
  /-- A label attached to the packaging (with a leaflet if the package is too small). -/
  | physical
  /-- Art. 11a: a digital label only. -/
  | digitalOnly
  /-- Art. 11a(3)(b): a digital label duplicated on a physical label. -/
  | digitalAndPhysical
  /-- A leaflet accompanying a product without packaging. -/
  | leaflet
  deriving DecidableEq, Repr

/-- Art. 6(7) (consolidated text) and Art. 11a (from 1 May 2027): whether a form is acceptable,
    given whether the product is packaged and whether it goes to end-users. -/
def labelFormOk (d : Date) (packaged toEndUsers : Bool) (f : LabelForm) : Bool :=
  if d < digitalLabellingFrom then
    -- Art. 6(7): label on the package; leaflet without packaging
    if packaged then f == .physical else f == .leaflet
  else
    match packaged, toEndUsers, f with
    | true, false, .physical | true, false, .digitalOnly => true
    | true, true, .physical | true, true, .digitalAndPhysical => true
    | false, _, .digitalOnly | false, _, .leaflet => true
    | _, _, _ => false

/-- Art. 11a(3): a packaged product sold to end-users can never carry a digital label only. -/
theorem endUser_packaged_needs_physical (d : Date) :
    labelFormOk d true true .digitalOnly = false := by
  unfold labelFormOk
  split <;> rfl

end EuLaw.InternalMarket.Fertilisers
