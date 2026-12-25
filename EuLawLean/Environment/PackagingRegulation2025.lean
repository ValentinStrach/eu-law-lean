import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Environment.PackagingMinimisation
import EuLawLean.Environment.SingleUsePlastics
import EuLawLean.InternalMarket.MarketSurveillance

/-!
# Regulation (EU) 2025/40 on packaging and packaging waste (PPWR)

Regulation (EU) 2025/40 of the European Parliament and of the Council of 19 December 2024 on
packaging and packaging waste, amending Regulation (EU) 2019/1020 and Directive (EU) 2019/904,
and repealing Directive 94/62/EC. OJ L, 2025/40, 22.1.2025. ELI
<http://data.europa.eu/eli/reg/2025/40/oj>. CELEX 32025R0040.

## Version used

The original English text of the Official Journal (32025R0040), read on EUR-Lex on
25 December 2026 (status "In force"). EUR-Lex lists one consolidated version,
02025R0040-20250122, which is not available in English: it is the original text with a
corrigendum of 22 May 2025 that, in the French version read, concerns Art. 24(2). No amending
act is listed. The law is stated as it applies on 25 December 2026 (`modelDate`); rules that
start later are modelled with their start dates and shown not to apply yet.

## Checked figures and rules

* Art. 71: entry into force on the twentieth day after publication (11 February 2025),
  application from 12 August 2026, Art. 67(5) from 12 February 2029.
* Art. 3(1), points (39) and (56) to (59): recycled at scale means at least 30 % (wood) or 55 %
  (other materials); carrier bags below 50 microns are lightweight, below 15 very lightweight,
  50 to 99 thick, above 99 very thick.
* Art. 3(1), point (13): the micro-enterprise brand owner rule (supplier in the same Member
  State is the manufacturer).
* Art. 5(4): lead, cadmium, mercury and hexavalent chromium together at most 100 mg/kg.
* Art. 5(5): from 12 August 2026, food-contact packaging with PFAS at or above 25 ppb (any
  targeted PFAS), 250 ppb (sum of targeted PFAS) or 50 ppm (total PFAS) may not be placed on
  the market; proof of fluorine content on request above 50 mg/kg total fluorine.
* Art. 6(3) and Annex II, Table 3: grades A (at least 95 %), B (at least 80 %), C (at least
  70 %), technically non-recyclable below 70 %; grades A to C required from 1 January 2030 or
  24 months after the Art. 6(4) delegated acts, whichever is the latest; grades A or B from
  1 January 2038; recycled at scale from 1 January 2035 or five years after the Art. 6(5)
  implementing acts; fee modulation 18 months after both (Art. 6(8)); innovative packaging up to
  5 years from the end of the calendar year of placing (Art. 6(10)); exceptions of Art. 6(11).
* Art. 7(1) and (2): minimum recycled content 30 %, 10 %, 30 %, 35 % (2030) and 50 %, 25 %,
  65 %, 65 % (2040), average per manufacturing plant and year; the 2030 start is 1 January 2030
  or three years after the Art. 7(8) implementing act, whichever is the latest; exceptions of
  Art. 7(4) and (5), including plastic parts below 5 % of the weight of the packaging unit.
* Art. 24(1), (3), (5): maximum empty space ratio of 50 % for grouped, transport and
  e-commerce packaging from 1 January 2030 or three years after the Art. 24(2) implementing
  acts; filling material counts as empty space; exemptions.
* Art. 25 and Annex V: the six restricted formats and their exceptions from 1 January 2030;
  fresh fruit and vegetables below 1.5 kg; Art. 25(2) and (4); Art. 70(4).
* Art. 29: re-use targets from 1 January 2030 of 40 % (transport), 10 % (grouped boxes), 10 %
  (beverages), all of it for transport between own or linked sites and to another operator in
  the same Member State; aims for 2040 of 70 %, 25 % and 40 %; exemptions of Art. 29(4), (7),
  (10) (100 m2) and (13) (micro-enterprise with at most 1 000 kg).
* Arts. 28(5), 32 and 33: refill and take-away dates (1 January 2030, 12 February 2027,
  12 February 2028), the 400 m2 and 10 % aims, the micro-enterprise exemption of Art. 33(4).
* Art. 34(1): at most 40 lightweight plastic carrier bags per capita per year from 2025.
* Art. 43(1): packaging waste per capita at least 5 %, 10 %, 15 % below 2018 by 2030, 2035,
  2040.
* Art. 50: 90 % separate collection of single-use plastic beverage bottles and metal beverage
  containers of up to three litres from 1 January 2029 through deposit and return systems;
  exclusions of Art. 50(3) and (4) (0.1 litre); the 80 % exemption of Art. 50(5) with
  notification by 1 January 2028; loss after three consecutive years below 90 % and the new
  system by 1 January of the second following year (Art. 50(7)); Annex X dates (Art. 50(11)).
* Art. 52(1) and (2): recycling targets for 2025 and 2030 and the conditions for postponement
  (15 percentage points, two targets, floors of 30 %, 60 % and 70 %, notice 24 months ahead).
* Art. 66: Regulation 2025/40 in Annex I and Directive 94/62/EC out of Annex II of Regulation
  2019/1020 (reusing `EuLaw.InternalMarket.MarketSurveillance`).
* Art. 68: penalty rules and notification by 12 February 2027, fines for Arts. 24 to 29.
* Art. 70: repeal of Directive 94/62/EC from 12 August 2026 with the four savings and their end
  dates (point (b) agrees with `EuLaw.Environment.PackagingMinimisation.withinSaving`); Decision
  97/129/EC repealed from 12 August 2028.

## Assumptions

* Concentrations are whole mg/kg or ppb, volumes and masses whole units of the case, shares and
  rates basis points (10 000 = 100 %), wall thickness whole microns, capacities millilitres.
* "By [date]" in Arts. 7(1), 7(2), 10(1), 24(1), 32(1), 33(1) and 50(1) is read as the date
  from which the obligation applies.
* A start date "X or N months after a Commission act, whichever is the latest" is not reached
  as long as the act has not entered into force (`latestStart`). The entry into force of each
  act is an input (`CommissionActs`); none is assumed to exist on 25 December 2026.
* Art. 12(1): only the implementing act of Art. 12(6) is taken into account.
* Art. 50(2) sets no date of its own: the deposit and return systems are taken to be required
  by 1 January 2029, the date of the target they serve.
* Art. 70(1)(a): "until 30 months from" the act means up to the day before that date.
  Art. 70(4): "maintain" covers national provisions existing on 12 August 2026.
* Art. 6(10): "up to 5 years from the end of the calendar year" ends on 31 December of the
  fifth following year.
* Art. 5(4) and Decisions 2001/171/EC and 2009/292/EC (kept by Art. 70(3)): packaging meeting
  the conditions of those Decisions is outside the 100 mg/kg limit (Boolean input).
* Qualitative findings (convenience grouping, technical feasibility, medical need, sales area,
  micro-enterprise status, Member State options) are Boolean or numeric inputs.

Not modelled: the remaining definitions and Annex I (Arts. 1 to 3 beyond the points above),
biobased and compostable packaging (Arts. 8, 9), the content of the minimisation criteria (Art.
10, Annex IV), reusable packaging requirements and re-use systems beyond the dates (Arts. 11,
26 to 28, 30, 31, Annex VI), labelling and claims (Arts. 12 to 14), obligations of economic
operators beyond Art. 15(1) to (3) (Arts. 16 to 23), conformity assessment, standards and
declarations (Arts. 35 to 39, Annexes VII, VIII), competent authorities and planning (Arts. 40
to 42), the register of producers, extended producer responsibility and producer responsibility
organisations (Arts. 44 to 47, Annex IX), collection (Arts. 48, 49), Art. 51, calculation and
reporting rules (Arts. 53 to 57, Annexes XI, XII), market surveillance procedures (Arts. 58 to
62), green public procurement (Art. 63), delegation and committee (Arts. 64, 65), the
amendments to Directive 2019/904 (Art. 67, see `EuLaw.Environment.SingleUsePlastics`),
evaluation (Art. 69), Annexes II (beyond Table 3), III, IV, VI to XIII, and all Commission
reports, guidelines and review clauses.
-/

namespace EuLaw.Environment.PackagingRegulation2025

open EuLaw.Time

/-! ## Dates (Art. 71) -/

/-- Art. 71: publication in the Official Journal, OJ L, 2025/40, 22.1.2025. -/
def published : Date := ⟨2025, 1, 22⟩

/-- Art. 71, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 71, first paragraph: the Regulation entered into force on 11 February 2025, the date
    to which Arts. 3(1)(13)(b), 10(2)(a) and 11(1) refer. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2025, 2, 11⟩ := by decide

/-- Art. 71: the same date as recorded in the Single-Use Plastics module for the amending act. -/
theorem entryIntoForce_eq_sup : entryIntoForce = EuLaw.Environment.SingleUsePlastics.ppwrInForce :=
  rfl

/-- Art. 71, second paragraph: the Regulation applies from 12 August 2026. -/
def applicationDate : Date := ⟨2026, 8, 12⟩

/-- Art. 71, third paragraph: Art. 67(5) (Part B of the Annex to Directive 2019/904) applies
    from 12 February 2029. -/
def art67_5From : Date := ⟨2029, 2, 12⟩

/-- The date on which the law is stated in this module: 25 December 2026. -/
def modelDate : Date := ⟨2026, 12, 25⟩

/-- Art. 71: on the model date the Regulation is in force and applies; Art. 67(5) does not. -/
theorem modelDate_applies :
    entryIntoForce < applicationDate ∧ applicationDate ≤ modelDate ∧
      modelDate < art67_5From := by
  decide

/-- Art. 71: the Art. 67(5) date is the same as in the Single-Use Plastics module. -/
theorem art67_5From_eq_sup :
    art67_5From = EuLaw.Environment.SingleUsePlastics.annexBAmendmentFrom := rfl

/-! ## Start dates that depend on Commission acts -/

/-- Arts. 6(2), 6(3), 6(8), 7(1), 12(1), 24(1) and 70(1)(a): the entry into force of the
    Commission acts on which start dates depend (`none` while not in force). -/
structure CommissionActs where
  /-- Art. 6(4): delegated acts on design for recycling criteria and grades. -/
  art6_4 : Option Date := none
  /-- Art. 6(5): implementing acts on the recycled-at-scale methodology. -/
  art6_5 : Option Date := none
  /-- Art. 7(8): implementing act on the calculation and verification of recycled content. -/
  art7_8 : Option Date := none
  /-- Art. 12(6): implementing acts on the harmonised label. -/
  art12_6 : Option Date := none
  /-- Art. 24(2): implementing acts on the empty space ratio methodology. -/
  art24_2 : Option Date := none
  deriving Repr

/-- Arts. 6, 7, 12 and 24: "from `fixed` or `months` months after the entry into force of the
    act, whichever is the latest"; not reached while the act is not in force (assumption). -/
def latestStart (fixed : Date) (act : Option Date) (months : Nat) : Option Date :=
  act.map (fun e => EuLaw.Environment.SingleUsePlastics.laterOf fixed (e.addMonths months))

/-- Helper for Arts. 5 to 70: a start date, if any, is reached on `d`. -/
def startsBy (start : Option Date) (d : Date) : Bool :=
  match start with
  | none => false
  | some s => decide (s ≤ d)

/-- Helper for Arts. 6, 7, 12 and 24: the later of two dates is not before the first. -/
theorem le_laterOf (a b : Date) : a ≤ EuLaw.Environment.SingleUsePlastics.laterOf a b := by
  unfold EuLaw.Environment.SingleUsePlastics.laterOf
  split
  · assumption
  · exact Nat.le_refl _

/-- Arts. 6, 7, 12 and 24: an obligation with a "whichever is the latest" start never applies
    before its fixed date, whatever the date of the Commission act. -/
theorem latestStart_not_before {fixed d : Date} (act : Option Date) (months : Nat)
    (h : d < fixed) : startsBy (latestStart fixed act months) d = false := by
  cases act with
  | none => rfl
  | some e =>
    simp only [latestStart, startsBy, Option.map]
    apply decide_eq_false
    intro h2
    have h1 := le_laterOf fixed (e.addMonths months)
    have h3 : fixed.toDays ≤ d.toDays := Nat.le_trans h1 h2
    have h4 : d.toDays < fixed.toDays := h
    omega

/-- Art. 7(1) and Art. 67(2): the 2030 recycled content of this Regulation starts on exactly the
    date on which the recycled content targets of Directive 2019/904, Art. 6(5), are deleted. -/
theorem art7_start_eq_sup_deletion (e : Date) :
    latestStart ⟨2030, 1, 1⟩ (some e) 36 =
      some (EuLaw.Environment.SingleUsePlastics.deletionDate e) := rfl

/-! ## Definitions (Art. 3(1)) -/

/-- Art. 3(1), point (56): lightweight plastic carrier bag, wall thickness below 50 microns. -/
def isLightweightBag (microns : Nat) : Bool := microns < 50

/-- Art. 3(1), point (57): very lightweight plastic carrier bag, below 15 microns. -/
def isVeryLightweightBag (microns : Nat) : Bool := microns < 15

/-- Art. 3(1), point (58): thick plastic carrier bag, between 50 and 99 microns. -/
def isThickBag (microns : Nat) : Bool := 50 ≤ microns && microns ≤ 99

/-- Art. 3(1), point (59): very thick plastic carrier bag, above 99 microns. -/
def isVeryThickBag (microns : Nat) : Bool := 99 < microns

/-- Art. 3(1), points (56) and (57): every very lightweight bag is a lightweight bag. -/
theorem veryLightweight_is_lightweight (t : Nat) (h : isVeryLightweightBag t = true) :
    isLightweightBag t = true := by
  simp [isVeryLightweightBag, isLightweightBag] at *
  omega

/-- Art. 3(1), points (56), (58) and (59): in whole microns, each bag is in exactly one of the
    classes lightweight, thick and very thick. -/
theorem bag_classes_partition (t : Nat) :
    (isLightweightBag t || isThickBag t || isVeryThickBag t) = true ∧
    !(isLightweightBag t && isThickBag t) ∧ !(isThickBag t && isVeryThickBag t) ∧
    !(isLightweightBag t && isVeryThickBag t) := by
  simp only [isLightweightBag, isThickBag, isVeryThickBag]
  by_cases h1 : t < 50 <;> by_cases h2 : t ≤ 99 <;> simp_all <;> omega

/-- Art. 3(1), point (39): material groups for the recycled-at-scale threshold. -/
inductive ScaleMaterial where
  /-- Wood. -/
  | wood
  /-- Any other material. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1), point (39): the annual quantity of recycled material at Union level required for
    packaging waste to be recycled at scale, in basis points: 30 % wood, 55 % others. -/
def recycledAtScaleThresholdBp : ScaleMaterial → Nat
  | .wood => 3000
  | .other => 5500

/-- Art. 3(1), point (39): the packaging category is recycled at scale. -/
def recycledAtScale (m : ScaleMaterial) (recycled placed : Nat) : Bool :=
  decide (recycledAtScaleThresholdBp m * placed ≤ recycled * 10000)

/-- Art. 3(1), point (13): who is the manufacturer of a packaged product. -/
inductive ManufacturerIs where
  /-- The person that manufactures the packaging or packaged product. -/
  | maker
  /-- Point (a): the person under whose name or trademark it is designed or manufactured. -/
  | brandOwner
  /-- Point (b): the supplier of the packaging to a micro-enterprise brand owner. -/
  | supplier
  deriving DecidableEq, Repr

/-- Art. 3(1), point (13): the facts that determine the manufacturer. -/
structure ManufacturerFacts where
  /-- Point (a): designed or manufactured under another person's name or trademark. -/
  ownBrand : Bool
  /-- Point (b): that person is a micro-enterprise (Recommendation 2003/361/EC as applicable
      on 11 February 2025). -/
  brandOwnerMicro : Bool := false
  /-- Point (b): the supplier of the packaging is located in the same Member State. -/
  supplierSameMemberState : Bool := false
  deriving Repr

/-- Art. 3(1), point (13): point (b) takes precedence over point (a) ("subject to point (b)"). -/
def manufacturer (f : ManufacturerFacts) : ManufacturerIs :=
  if !f.ownBrand then .maker
  else if f.brandOwnerMicro && f.supplierSameMemberState then .supplier
  else .brandOwner

/-- Art. 3(1), point (13)(b): a micro-enterprise brand owner supplied from another Member State
    remains the manufacturer. -/
theorem micro_foreign_supplier_brand_owner :
    manufacturer ⟨true, true, false⟩ = .brandOwner := rfl

/-! ## Placing on the market and manufacturers (Arts. 4 and 15) -/

/-- Art. 4(1) and Art. 15(1): packaging may be placed on the market only if it complies. -/
def mayPlace (complies : Bool) : Bool := complies

/-- Art. 15(3): single-use or reusable packaging. -/
inductive Use where
  /-- Art. 3(1), point (28): single-use packaging. -/
  | singleUse
  /-- Art. 11: reusable packaging. -/
  | reusable
  deriving DecidableEq, Repr

/-- Art. 15(3)(a) and (b): technical documentation and EU declaration of conformity are kept
    for 5 years (single-use) or 10 years (reusable) from placing on the market. -/
def retentionUntil (u : Use) (placed : Date) : Date :=
  match u with
  | .singleUse => placed.addMonths 60
  | .reusable => placed.addMonths 120

/-! ## Substances in packaging (Art. 5) -/

/-- Art. 5(4) and (5): the measured facts on substances in a packaging. -/
structure SubstanceFacts where
  /-- Art. 5(4): sum of lead, cadmium, mercury and hexavalent chromium, mg/kg. -/
  heavyMetalsMgKg : Nat
  /-- Art. 70(3): covered by the conditions of Decision 2001/171/EC (glass) or 2009/292/EC
      (plastic crates and pallets), which remain in force. -/
  decisionDerogation : Bool := false
  /-- Art. 5(5): food-contact packaging. -/
  foodContact : Bool := false
  /-- Art. 5(5)(a): highest single PFAS by targeted analysis, ppb. -/
  maxTargetedPfasPpb : Nat := 0
  /-- Art. 5(5)(b): sum of PFAS by targeted analysis, ppb. -/
  sumTargetedPfasPpb : Nat := 0
  /-- Art. 5(5)(c): total PFAS including polymeric PFAS, ppb (50 ppm = 50 000 ppb). -/
  totalPfasPpb : Nat := 0
  /-- Art. 5(5)(c): total fluorine, mg/kg. -/
  totalFluorineMgKg : Nat := 0
  deriving Repr

/-- Art. 5(4): heavy metals limit of 100 mg/kg in total. -/
def heavyMetalsLimitMgKg : Nat := 100

/-- Art. 5(4) and Art. 70(3): the heavy metals sum is within the limit or a Decision applies. -/
def heavyMetalsCompliant (s : SubstanceFacts) : Bool :=
  s.decisionDerogation || decide (s.heavyMetalsMgKg ≤ heavyMetalsLimitMgKg)

/-- Art. 5(5): the PFAS restriction applies from 12 August 2026. -/
def pfasFrom : Date := ⟨2026, 8, 12⟩

/-- Art. 5(5)(a) to (c): one PFAS limit at or above which placing is prohibited. -/
def pfasExceeded (s : SubstanceFacts) : Bool :=
  decide (25 ≤ s.maxTargetedPfasPpb) || decide (250 ≤ s.sumTargetedPfasPpb) ||
    decide (50000 ≤ s.totalPfasPpb)

/-- Art. 5(5): food-contact packaging over a PFAS limit may not be placed on the market from
    12 August 2026. -/
def pfasCompliant (d : Date) (s : SubstanceFacts) : Bool :=
  !(decide (pfasFrom ≤ d) && s.foodContact && pfasExceeded s)

/-- Art. 5(5)(c): above 50 mg/kg total fluorine, proof of the PFAS or non-PFAS share is owed to
    the packaging manufacturer or importer on request. -/
def fluorineProofOnRequest (s : SubstanceFacts) : Bool := decide (50 < s.totalFluorineMgKg)

/-- Arts. 4(1), 5(4) and 5(5): the substance requirements applying on day `d`; Art. 5(4)
    applies with the Regulation from 12 August 2026. -/
def substancesCompliant (d : Date) (s : SubstanceFacts) : Bool :=
  (!decide (applicationDate ≤ d) || heavyMetalsCompliant s) && pfasCompliant d s

/-- Art. 5(5): the PFAS restriction concerns only food-contact packaging. -/
theorem pfas_only_food_contact (d : Date) (s : SubstanceFacts) (h : s.foodContact = false) :
    pfasCompliant d s = true := by
  simp [pfasCompliant, h]

/-- Art. 5(5): the limits are "equal to or above": exactly 25 ppb of one PFAS is prohibited,
    24 ppb is not. -/
theorem pfas_limit_inclusive :
    pfasExceeded { heavyMetalsMgKg := 0, maxTargetedPfasPpb := 25 } = true ∧
    pfasExceeded { heavyMetalsMgKg := 0, maxTargetedPfasPpb := 24 } = false := by
  decide

/-! ## Recyclability (Art. 6, Annex II Table 3) -/

/-- Art. 6(3) and Annex II, Table 3: recyclability performance grades. -/
inductive Grade where
  /-- Grade A: at least 95 %. -/
  | a
  /-- Grade B: at least 80 %. -/
  | b
  /-- Grade C: at least 70 %. -/
  | c
  deriving DecidableEq, Repr

/-- Annex II, Table 3: the grade for a design for recycling assessment in basis points;
    `none` below 70 % ("technically non-recyclable"). -/
def grade (dfrBp : Nat) : Option Grade :=
  if 9500 ≤ dfrBp then some .a
  else if 8000 ≤ dfrBp then some .b
  else if 7000 ≤ dfrBp then some .c
  else none

/-- Art. 6(11): packaging to which Art. 6 does not apply. -/
inductive Art6Exception where
  /-- Point (a): immediate packaging of medicinal products. -/
  | immediateMedicinal
  /-- Point (b): contact-sensitive packaging of medical devices. -/
  | medicalDevice
  /-- Point (c): contact-sensitive packaging of in vitro diagnostic medical devices. -/
  | inVitroDiagnostic
  /-- Point (d): outer packaging of medicinal products needed to preserve quality. -/
  | outerMedicinal
  /-- Point (e): contact-sensitive packaging for infant formula, baby food and similar. -/
  | infantFood
  /-- Point (f): packaging for the transport of dangerous goods. -/
  | dangerousGoods
  /-- Point (g): sales packaging of lightweight wood, cork, textile, rubber, ceramic,
      porcelain or wax (Art. 6(8) still applies). -/
  | lightweightWoodEtc
  deriving DecidableEq, Repr

/-- Art. 6(3), second subparagraph: grades A to C from 1 January 2030 or 24 months after the
    Art. 6(4) delegated acts, whichever is the latest. -/
def gradesABCFrom (acts : CommissionActs) : Option Date :=
  latestStart ⟨2030, 1, 1⟩ acts.art6_4 24

/-- Art. 6(3), third subparagraph: grades A or B only, from 1 January 2038. -/
def gradesABFrom : Date := ⟨2038, 1, 1⟩

/-- Art. 6(2), fifth subparagraph: recycled at scale from 1 January 2035 or five years after the
    Art. 6(5) implementing acts, whichever is the latest. -/
def recycledAtScaleFrom (acts : CommissionActs) : Option Date :=
  latestStart ⟨2035, 1, 1⟩ acts.art6_5 60

/-- Art. 6(8): fee modulation by grade 18 months after both the Art. 6(4) and Art. 6(5) acts. -/
def feeModulationFrom (acts : CommissionActs) : Option Date :=
  match acts.art6_4, acts.art6_5 with
  | some a, some b =>
    some (EuLaw.Environment.SingleUsePlastics.laterOf (a.addMonths 18) (b.addMonths 18))
  | _, _ => none

/-- Art. 6(10): innovative packaging placed in `year` may be made available until the end of
    the fifth year after that calendar year (assumption on "up to 5 years"). -/
def innovativeUntil (year : Nat) : Date := ⟨year + 5, 12, 31⟩

/-- Art. 6: the facts on the recyclability of a packaging. -/
structure RecyclabilityFacts where
  /-- Annex II, Table 3: design for recycling assessment, basis points. -/
  dfrBp : Nat
  /-- Art. 6(11): an exception, if any. -/
  exception : Option Art6Exception := none
  /-- Art. 6(10): year of placing of notified innovative packaging, if the derogation is used. -/
  innovativeYear : Option Nat := none
  deriving Repr

/-- Art. 6(10): the derogation for innovative packaging covers the day `d`. It is available
    only from 1 January 2030. -/
def innovativeCovers (d : Date) (f : RecyclabilityFacts) : Bool :=
  match f.innovativeYear with
  | none => false
  | some y => 2030 ≤ y && decide (d ≤ innovativeUntil y)

/-- Art. 6(3) second and third subparagraphs, (10) and (11): the grade requirement is met for
    placing or making available on day `d`. -/
def gradeCompliant (acts : CommissionActs) (d : Date) (f : RecyclabilityFacts) : Bool :=
  if f.exception.isSome || innovativeCovers d f then true
  else if decide (gradesABFrom ≤ d) then
    match grade f.dfrBp with
    | some .a | some .b => true
    | _ => false
  else if startsBy (gradesABCFrom acts) d then (grade f.dfrBp).isSome
  else true

/-- Art. 6(3): on the model date no grade is required, whatever the Commission has adopted. -/
theorem no_grade_required_on_modelDate (acts : CommissionActs) (f : RecyclabilityFacts) :
    gradeCompliant acts modelDate f = true := by
  have h := latestStart_not_before (fixed := ⟨2030, 1, 1⟩) (d := modelDate) acts.art6_4 24
    (by decide)
  have hAB : decide (gradesABFrom ≤ modelDate) = false := by decide
  unfold gradeCompliant gradesABCFrom
  rw [h, hAB]
  split <;> simp

/-- Art. 6(3), third subparagraph: from 2038 a grade C packaging can no longer be placed. -/
theorem grade_c_out_2038 (acts : CommissionActs) :
    gradeCompliant acts ⟨2038, 1, 1⟩ { dfrBp := 7500 } = false := by
  have hAB : decide (gradesABFrom ≤ (⟨2038, 1, 1⟩ : Date)) = true := by decide
  simp [gradeCompliant, innovativeCovers, hAB, grade]

/-! ## Minimum recycled content in plastic packaging (Art. 7) -/

/-- Art. 7(1) and (2): the packaging types with their own minimum percentage. -/
inductive PlasticType where
  /-- Points (a): contact-sensitive packaging with PET as major component, except single-use
      plastic beverage bottles. -/
  | contactPET
  /-- Points (b): contact-sensitive packaging of other plastics, except beverage bottles. -/
  | contactOther
  /-- Points (c): single-use plastic beverage bottles (Part F of the Annex to 2019/904). -/
  | beverageBottle
  /-- Points (d): any other plastic packaging. -/
  | otherPlastic
  deriving DecidableEq, Repr

/-- Art. 7(1): minimum recycled content from the 2030 start, in basis points. -/
def target2030Bp : PlasticType → Nat
  | .contactPET => 3000
  | .contactOther => 1000
  | .beverageBottle => 3000
  | .otherPlastic => 3500

/-- Art. 7(2): minimum recycled content from 1 January 2040, in basis points. -/
def target2040Bp : PlasticType → Nat
  | .contactPET => 5000
  | .contactOther => 2500
  | .beverageBottle => 6500
  | .otherPlastic => 6500

/-- Art. 7(1): the 2030 targets apply from 1 January 2030 or three years after the Art. 7(8)
    implementing act, whichever is the latest. -/
def recycledContent2030From (acts : CommissionActs) : Option Date :=
  latestStart ⟨2030, 1, 1⟩ acts.art7_8 36

/-- Art. 7(2): the 2040 targets apply from 1 January 2040. -/
def recycledContent2040From : Date := ⟨2040, 1, 1⟩

/-- Art. 7(1) and (2): the minimum recycled content applying on day `d`, in basis points. -/
def recycledContentTargetBp (acts : CommissionActs) (d : Date) (t : PlasticType) : Nat :=
  if decide (recycledContent2040From ≤ d) then target2040Bp t
  else if startsBy (recycledContent2030From acts) d then target2030Bp t
  else 0

/-- Art. 7: the facts on a plastic part of packaging for one manufacturing plant and year. -/
structure PlasticPartFacts where
  /-- Art. 7(1) and (2): the packaging type. -/
  type : PlasticType
  /-- Art. 7(1): post-consumer recycled plastic in the part, plant average, mass units. -/
  recycledMass : Nat
  /-- Art. 7(1): plastic mass of the part, same units. -/
  plasticMass : Nat
  /-- Art. 7(5)(b): total weight of the whole packaging unit, same units. -/
  unitMass : Nat
  /-- Art. 7(4) and (5)(a): an exception applies (medicinal, medical devices, compostable,
      dangerous goods, infant food, health threat for food contact). -/
  exception : Bool := false
  deriving Repr

/-- Art. 7(5)(b): a plastic part below 5 % of the total weight of the packaging unit. -/
def smallPart (p : PlasticPartFacts) : Bool := decide (p.plasticMass * 100 < 5 * p.unitMass)

/-- Art. 7(1), (2), (4) and (5): the plastic part meets the minimum recycled content. -/
def recycledContentCompliant (acts : CommissionActs) (d : Date) (p : PlasticPartFacts) : Bool :=
  p.exception || smallPart p ||
    decide (recycledContentTargetBp acts d p.type * p.plasticMass ≤ p.recycledMass * 10000)

/-- Art. 7(1) and (2): every 2040 target is higher than the 2030 one. -/
theorem targets_increase (t : PlasticType) : target2030Bp t < target2040Bp t := by
  cases t <;> decide

/-- Art. 7(1): no minimum recycled content applies on the model date. -/
theorem no_recycled_content_on_modelDate (acts : CommissionActs) (t : PlasticType) :
    recycledContentTargetBp acts modelDate t = 0 := by
  have h := latestStart_not_before (fixed := ⟨2030, 1, 1⟩) (d := modelDate) acts.art7_8 36
    (by decide)
  have h2 : decide (recycledContent2040From ≤ modelDate) = false := by decide
  simp only [recycledContentTargetBp, recycledContent2030From, h, h2]
  rfl

/-! ## Excessive packaging (Art. 24) -/

/-- Art. 24(1): grouped, transport or e-commerce packaging, or sales packaging. -/
inductive Format where
  /-- Art. 3(1), point (5): sales packaging. -/
  | sales
  /-- Art. 3(1), point (6): grouped packaging. -/
  | grouped
  /-- Art. 3(1), point (7): transport packaging. -/
  | transport
  /-- Art. 3(1), point (8): e-commerce packaging. -/
  | eCommerce
  deriving DecidableEq, Repr

/-- Art. 24(1): the 50 % ratio applies from 1 January 2030 or three years after the Art. 24(2)
    implementing acts, whichever is the latest. -/
def emptySpaceFrom (acts : CommissionActs) : Option Date :=
  latestStart ⟨2030, 1, 1⟩ acts.art24_2 36

/-- Art. 24(1), (3) and (5): the facts on a filled outer packaging. -/
structure EmptySpaceFacts where
  /-- Art. 24(1): the format. -/
  format : Format
  /-- Art. 24(3)(a): total volume of the outer packaging. -/
  totalVolume : Nat
  /-- Art. 24(3)(a): volume of the sales packaging contained; filling material is empty space. -/
  salesVolume : Nat
  /-- Art. 24(5): sales packaging used as e-commerce packaging, or reusable packaging within a
      re-use system. -/
  exempt : Bool := false
  deriving Repr

/-- Art. 24(3): the empty space ratio does not exceed 50 %: twice the empty space is at most the
    total volume. -/
def ratioWithinLimit (f : EmptySpaceFacts) : Bool :=
  decide (2 * (f.totalVolume - f.salesVolume) ≤ f.totalVolume)

/-- Art. 24(1) and (5): the empty space obligation is met on day `d`. -/
def emptySpaceCompliant (acts : CommissionActs) (d : Date) (f : EmptySpaceFacts) : Bool :=
  f.format == .sales || f.exempt || !startsBy (emptySpaceFrom acts) d || ratioWithinLimit f

/-- Art. 24(4): the sales packaging empty space duty applies from 12 February 2028. -/
def salesEmptySpaceFrom : Date := ⟨2028, 2, 12⟩

/-! ## Restricted packaging formats (Art. 25, Annex V) -/

/-- Annex V: the facts of a packaging use, by row of the Annex. -/
inductive AnnexVCase where
  /-- Point 1: grouped packaging at the point of sale of bottles, cans, tins, pots, tubs or
      packets. -/
  | groupedAtSale (singleUsePlastic convenience necessaryForHandling : Bool)
  /-- Point 2: pre-packed unprocessed fresh fruit and vegetables of `grams`. -/
  | freshProduce (singleUsePlastic : Bool) (grams : Nat) (memberStateExemption : Bool)
  /-- Point 3: food and beverages filled and consumed within HORECA premises. -/
  | horecaOnPremises (singleUsePlastic noDrinkingWater : Bool)
  /-- Point 4: individual portions of condiments, preserves, sauces, creamer, sugar, seasoning. -/
  | horecaPortions (singleUsePlastic withTakeAwayFood medicalCare : Bool)
  /-- Point 5: cosmetics, hygiene and toiletry products in the accommodation sector. -/
  | accommodation (singleUse individualBooking : Bool)
  /-- Point 6: plastic carrier bag of `microns` wall thickness. -/
  | carrierBag (microns : Nat) (hygieneOrLooseFood : Bool)
  /-- Any packaging use not listed. -/
  | other
  deriving DecidableEq, Repr

/-- Annex V: the restricted point, if any. Exceptions in the Annex are applied. -/
def annexVPoint : AnnexVCase → Option Nat
  | .groupedAtSale p conv handling => if p && conv && !handling then some 1 else none
  | .freshProduce p g ex => if p && g < 1500 && !ex then some 2 else none
  | .horecaOnPremises p noWater => if p && !noWater then some 3 else none
  | .horecaPortions p takeAway medical => if p && !takeAway && !medical then some 4 else none
  | .accommodation su booking => if su && booking then some 5 else none
  | .carrierBag t ex => if isVeryLightweightBag t && !ex then some 6 else none
  | .other => none

/-- Art. 25(1): the restrictions apply from 1 January 2030. -/
def annexVFrom : Date := ⟨2030, 1, 1⟩

/-- Art. 25(1) and (4): placing on the market is prohibited on day `d`; `microDerogation` is a
    Member State permission for a micro-enterprise under point 3. -/
def art25Prohibits (d : Date) (c : AnnexVCase) (microDerogation : Bool := false) : Bool :=
  decide (annexVFrom ≤ d) &&
    match annexVPoint c with
    | none => false
    | some 3 => !microDerogation
    | some _ => true

/-- Art. 70(4): a Member State may maintain national restrictions on the formats of points 2
    and 3 of Annex V until 1 January 2030, and Art. 4(3) does not apply to them until then. -/
def nationalRestrictionMaintainable (d : Date) (point : Nat) : Bool :=
  (point == 2 || point == 3) && decide (d < annexVFrom)

/-- Art. 25(2): national restrictions adopted before 1 January 2025 on Annex V formats and uses
    made from materials not listed in Annex V may be maintained. -/
def otherMaterialRestrictionMaintainable (adopted : Date) : Bool :=
  decide (adopted < ⟨2025, 1, 1⟩)

/-- Art. 25(1): nothing in Annex V is prohibited by this Regulation on the model date. -/
theorem annexV_not_yet (c : AnnexVCase) (m : Bool) : art25Prohibits modelDate c m = false := by
  have h : decide (annexVFrom ≤ modelDate) = false := by decide
  simp [art25Prohibits, h]

/-- Art. 70(4): on the model date a national ban on plastic packaging for fresh produce can be
    maintained; a national ban on condiment portions (point 4) is not covered. -/
theorem art70_4_on_modelDate :
    nationalRestrictionMaintainable modelDate 2 = true ∧
    nationalRestrictionMaintainable modelDate 4 = false := by
  decide

/-- Annex V, point 5: the accommodation restriction covers single-use packaging of any material,
    not only plastic. -/
theorem accommodation_any_material :
    annexVPoint (.accommodation true true) = some 5 := rfl

/-! ## Re-use and refill (Arts. 28, 29, 32, 33) -/

/-- Art. 29(1), (5) and (6): the three re-use targets. -/
inductive ReuseTarget where
  /-- Art. 29(1): transport packaging and sales packaging used for transport. -/
  | transport
  /-- Art. 29(5): grouped packaging in the form of boxes, excluding cardboard. -/
  | groupedBoxes
  /-- Art. 29(6): alcoholic and non-alcoholic beverages in sales packaging to consumers. -/
  | beverages
  deriving DecidableEq, Repr

/-- Art. 29(1), (2) and (3): the flow in which transport packaging is used. -/
inductive Flow where
  /-- Art. 29(1): any other use within the Union. -/
  | general
  /-- Art. 29(2): between the operator's own sites or linked or partner enterprises. -/
  | ownOrLinkedSites
  /-- Art. 29(3): delivery to another economic operator in the same Member State. -/
  | sameMemberState
  deriving DecidableEq, Repr

/-- Art. 29(1), (5) and (6) first subparagraphs: binding shares in basis points from 2030. -/
def reuseTarget2030Bp : ReuseTarget → Nat
  | .transport => 4000
  | .groupedBoxes => 1000
  | .beverages => 1000

/-- Art. 29(1), (5) and (6) second subparagraphs: the 2040 shares ("shall endeavour"), not
    binding targets. -/
def reuseAim2040Bp : ReuseTarget → Nat
  | .transport => 7000
  | .groupedBoxes => 2500
  | .beverages => 4000

/-- Art. 29(1) to (3), (5), (6) and (17): the binding share for calendar year `year`. -/
def requiredReuseBp (year : Nat) (t : ReuseTarget) (f : Flow := .general) : Nat :=
  if year < 2030 then 0
  else match t, f with
    | .transport, .general => 4000
    | .transport, _ => 10000
    | t, _ => reuseTarget2030Bp t

/-- Art. 29: the facts on an operator for a calendar year. -/
structure ReuseFacts where
  /-- Art. 29: the target concerned. -/
  target : ReuseTarget
  /-- Art. 29(1) to (3): the flow (transport packaging only). -/
  flow : Flow := .general
  /-- Art. 29(4): dangerous goods, custom-designed packaging for large machinery, flexible
      food-contact transport packaging or cardboard boxes (transport only). -/
  art29_4Exclusion : Bool := false
  /-- Art. 29(7): beverages excluded (perishable, milk, wine, aromatised wine, fermented
      beverages of CN 2206 00, spirits of CN 2208). -/
  excludedBeverage : Bool := false
  /-- Art. 29(10): sales area of the final distributor in the year, m2. -/
  salesAreaM2 : Nat := 1000
  /-- Art. 29(13)(a): packaging made available on the territory of a Member State, kg. -/
  packagingKg : Nat := 100000
  /-- Art. 29(13)(b): micro-enterprise. -/
  micro : Bool := false
  /-- Art. 29(11) and (14): a Member State exemption granted. -/
  memberStateExemption : Bool := false
  /-- Art. 29: reusable units within a re-use system. -/
  reusable : Nat
  /-- Art. 29: all units concerned. -/
  total : Nat
  deriving Repr

/-- Art. 29(4), (7), (10), (11), (13) and (14): the operator is exempt for the year. -/
def reuseExempt (f : ReuseFacts) : Bool :=
  (f.micro && decide (f.packagingKg ≤ 1000)) || f.memberStateExemption ||
    match f.target with
    | .transport => f.art29_4Exclusion
    | .groupedBoxes => false
    | .beverages => f.excludedBeverage || decide (f.salesAreaM2 ≤ 100)

/-- Art. 29(17): the target is met for calendar year `year`. -/
def reuseCompliant (year : Nat) (f : ReuseFacts) : Bool :=
  reuseExempt f || decide (requiredReuseBp year f.target f.flow * f.total ≤ f.reusable * 10000)

/-- Art. 29: the binding re-use targets do not apply before 2030. -/
theorem no_reuse_target_before_2030 (year : Nat) (h : year < 2030) (t : ReuseTarget) (f : Flow) :
    requiredReuseBp year t f = 0 := by
  simp [requiredReuseBp, h]

/-- Art. 29(1) and (5): the 2040 aims exceed the 2030 binding shares. -/
theorem aims_exceed_targets (t : ReuseTarget) : reuseTarget2030Bp t < reuseAim2040Bp t := by
  cases t <;> decide

/-- Art. 28(5): the refill aim for final distributors above 400 m2 from 1 January 2030. -/
def refillAimApplies (d : Date) (salesAreaM2 : Nat) : Bool :=
  decide (⟨2030, 1, 1⟩ ≤ d) && decide (400 < salesAreaM2)

/-- Art. 32(1): HORECA final distributors provide a bring-your-own container system from
    12 February 2027. -/
def byoContainerFrom : Date := ⟨2027, 2, 12⟩

/-- Art. 33(1): HORECA final distributors offer take-away in reusable packaging from
    12 February 2028. -/
def reuseOfferFrom : Date := ⟨2028, 2, 12⟩

/-- Art. 33(1) and (4): the re-use offer obligation applies on `d`; micro-enterprises are
    exempt. -/
def reuseOfferApplies (d : Date) (micro : Bool) : Bool := decide (reuseOfferFrom ≤ d) && !micro

/-- Art. 32(1): the bring-your-own container obligation applies on `d` (no micro exemption). -/
def byoContainerApplies (d : Date) : Bool := decide (byoContainerFrom ≤ d)

/-! ## Plastic carrier bags (Art. 34) -/

/-- Art. 34(1): the annual consumption of lightweight bags does not exceed 40 per capita, by
    31 December 2025 and each year thereafter (bags excluded under Art. 34(4) not counted). -/
def bagTargetMet (year bags population : Nat) : Bool :=
  year < 2025 || decide (bags ≤ 40 * population)

/-! ## Prevention of packaging waste (Art. 43) -/

/-- Art. 43(1): reduction of packaging waste per capita compared with 2018, basis points. -/
def preventionReductionBp (year : Nat) : Nat :=
  if 2040 ≤ year then 1500 else if 2035 ≤ year then 1000 else if 2030 ≤ year then 500 else 0

/-- Art. 43(1): the per capita amount in `year` is at most the reduced 2018 (or Art. 43(8))
    baseline. -/
def preventionTargetMet (year baseline current : Nat) : Bool :=
  decide (current * 10000 ≤ baseline * (10000 - preventionReductionBp year))

/-- Art. 43(1): the reduction never decreases over time. -/
theorem preventionReduction_mono {a b : Nat} (h : a ≤ b) :
    preventionReductionBp a ≤ preventionReductionBp b := by
  unfold preventionReductionBp
  by_cases h1 : 2040 ≤ a <;> by_cases h2 : 2035 ≤ a <;> by_cases h3 : 2030 ≤ a <;>
    by_cases h4 : 2040 ≤ b <;> by_cases h5 : 2035 ≤ b <;> by_cases h6 : 2030 ≤ b <;>
    simp [h1, h2, h3, h4, h5, h6] <;> omega

/-! ## Deposit and return systems (Art. 50) -/

/-- Art. 50(1): the material of a single-use beverage container. -/
inductive ContainerMaterial where
  /-- Art. 50(1)(a): single-use plastic beverage bottle. -/
  | plasticBottle
  /-- Art. 50(1)(b): single-use metal beverage container. -/
  | metal
  /-- Any other material, such as glass or beverage cartons (Art. 50(8): endeavour only). -/
  | otherMaterial
  deriving DecidableEq, Repr

/-- Art. 50: the facts on a single-use beverage container. -/
structure ContainerFacts where
  /-- Art. 50(1): material. -/
  material : ContainerMaterial
  /-- Art. 50(1): capacity in millilitres. -/
  capacityMl : Nat
  /-- Art. 50(4)(a) to (d): wine, aromatised wine, similar fermented beverages, spirits of CN
      2208, milk and milk products. -/
  excludedProduct : Bool := false
  deriving Repr

/-- Art. 50(1): the container is within the 90 % collection target. -/
def inCollectionTarget (c : ContainerFacts) : Bool :=
  c.material != .otherMaterial && decide (c.capacityMl ≤ 3000)

/-- Art. 50(2), (4): the container must be in a deposit and return system; the Member State may
    exempt containers below 0.1 litre where participation is not feasible. -/
def depositRequired (c : ContainerFacts) (smallExempted : Bool := false) : Bool :=
  inCollectionTarget c && !c.excludedProduct && !(smallExempted && decide (c.capacityMl < 100))

/-- Art. 50(1): the target applies from 1 January 2029 (assumed also for Art. 50(2)). -/
def drsFrom : Date := ⟨2029, 1, 1⟩

/-- Art. 50(1): separate collection of at least 90 % by weight in calendar year `year`. -/
def collectionTargetMet (year collected placed : Nat) : Bool :=
  year < 2029 || decide (9000 * placed ≤ collected * 10000)

/-- Art. 50(3): a HORECA operator may be exempted from charging a deposit when the packaging is
    opened, consumed and returned on the premises. -/
def horecaDepositExempt (openedOnPremises consumedOnPremises returnedOnPremises : Bool) : Bool :=
  openedOnPremises && consumedOnPremises && returnedOnPremises

/-- Art. 50(5): a Member State qualifies for exemption from Art. 50(2) with a 2026 separate
    collection rate of at least 80 % and a request with plan notified by 1 January 2028. -/
def memberStateDrsExemption (rate2026Bp : Nat) (notified : Option Date) : Bool :=
  decide (8000 ≤ rate2026Bp) &&
    match notified with
    | none => false
    | some n => decide (n ≤ ⟨2028, 1, 1⟩)

/-- Art. 50(7): three consecutive calendar years below 90 % in a list of annual rates. -/
def threeConsecutiveBelow : List Nat → Bool
  | a :: b :: c :: rest =>
    (decide (a < 9000) && decide (b < 9000) && decide (c < 9000)) ||
      threeConsecutiveBelow (b :: c :: rest)
  | _ => false

/-- Art. 50(7): after notification of the loss of exemption in `year`, a system must be in place
    by 1 January of the second calendar year following. -/
def drsDueAfterLoss (notificationYear : Nat) : Date := ⟨notificationYear + 2, 1, 1⟩

/-- Art. 50(11): the Annex X minimum requirements apply to a system from 1 January 2029 if it
    was set up after entry into force, or if an older system misses 90 % by then (at the latest
    from 1 January 2035); an older system reaching 90 % is exempt. -/
def annexXFrom (setUp : Date) (reached90By2029 : Bool) : Option Date :=
  if entryIntoForce < setUp then some drsFrom
  else if reached90By2029 then none
  else some ⟨2035, 1, 1⟩

/-- Art. 50(1) and (4): a 1.5 litre plastic water bottle is in the deposit system, a 0.75 litre
    plastic wine bottle and a 5 litre plastic canister are not. -/
theorem drs_examples :
    depositRequired ⟨.plasticBottle, 1500, false⟩ = true ∧
    depositRequired ⟨.plasticBottle, 750, true⟩ = false ∧
    depositRequired ⟨.plasticBottle, 5000, false⟩ = false := by
  decide

/-! ## Recycling targets (Art. 52) -/

/-- Art. 52(1)(b) and (d): the materials with their own target. -/
inductive Material where
  /-- Point (i): plastic. -/
  | plastic
  /-- Point (ii): wood. -/
  | wood
  /-- Point (iii): ferrous metals. -/
  | ferrous
  /-- Point (iv): aluminium. -/
  | aluminium
  /-- Point (v): glass. -/
  | glass
  /-- Point (vi): paper and cardboard. -/
  | paper
  deriving DecidableEq, Repr

/-- Art. 52(1)(a) and (c): recycling target for all packaging waste, basis points, for the
    deadline 31 December 2025 (`late = false`) or 31 December 2030 (`late = true`). -/
def overallTargetBp (late : Bool) : Nat := if late then 7000 else 6500

/-- Art. 52(1)(b) and (d): the material targets, basis points. -/
def materialTargetBp (late : Bool) : Material → Nat
  | .plastic => if late then 5500 else 5000
  | .wood => if late then 3000 else 2500
  | .ferrous => if late then 8000 else 7000
  | .aluminium => if late then 6000 else 5000
  | .glass => if late then 7500 else 7000
  | .paper => if late then 8500 else 7500

/-- Art. 52(1): every 2030 material target is higher than the 2025 one. -/
theorem material_targets_increase (m : Material) :
    materialTargetBp false m < materialTargetBp true m := by
  cases m <;> decide

/-- Art. 52(2): a requested postponement, the derogation being percentage points in basis
    points per material. -/
structure Postponement where
  /-- Art. 52(2): for the 2030 deadline (`true`) or the 2025 deadline (`false`). -/
  late : Bool
  /-- Art. 52(2)(a): the derogations from the targets, per material. -/
  derogations : List (Material × Nat)
  /-- Art. 52(2)(d): date of notification with the Annex XI plan. -/
  notified : Date
  deriving Repr

/-- Art. 52(2)(b) and (c): the floor below which a postponed target may not be reduced. -/
def postponementFloorBp (late : Bool) : Material → Nat
  | .glass | .paper => if late then 7000 else 6000
  | _ => 3000

/-- Art. 52(2)(a) to (d): the postponement satisfies the conditions: at most 15 percentage
    points on at most two targets, floors respected, notification at least 24 months before. -/
def postponementValid (p : Postponement) : Bool :=
  decide (p.derogations.length ≤ 2) &&
    decide ((p.derogations.map Prod.snd).foldl (· + ·) 0 ≤ 1500) &&
    p.derogations.all (fun (m, x) =>
      decide (postponementFloorBp p.late m + x ≤ materialTargetBp p.late m)) &&
    decide (p.notified ≤ (if p.late then ⟨2028, 12, 31⟩ else ⟨2023, 12, 31⟩))

/-- Art. 52(2)(c): for 2030, the glass target of 75 % can be lowered by at most 5 points. -/
theorem glass_postponement_limit :
    postponementValid ⟨true, [(.glass, 500)], ⟨2028, 6, 1⟩⟩ = true ∧
    postponementValid ⟨true, [(.glass, 600)], ⟨2028, 6, 1⟩⟩ = false := by
  decide

/-! ## Amendment of Regulation 2019/1020 (Art. 66) -/

/-- Art. 66(1) and (2) with Art. 71: on the model date this Regulation is Union harmonisation
    legislation in Annex I of Regulation 2019/1020 and Directive 94/62/EC is no longer in
    Annex II. -/
theorem market_surveillance_on_modelDate :
    (EuLaw.InternalMarket.MarketSurveillance.annexIActs modelDate).contains (.reg 2025 40) ∧
    !(EuLaw.InternalMarket.MarketSurveillance.annexIIActs modelDate).contains (.dir 1994 62) := by
  decide

/-! ## Penalties (Art. 68) -/

/-- Art. 68(1) and (3): penalty rules laid down and notified by 12 February 2027. -/
def penaltiesDeadline : Date := ⟨2027, 2, 12⟩

/-- Art. 68(2): the penalties for Arts. 24 to 29 include administrative fines. -/
def finesRequired (article : Nat) : Bool := 24 ≤ article && article ≤ 29

/-! ## Repeal of Directive 94/62/EC and transition (Art. 70) -/

/-- Art. 70(1): Directive 94/62/EC is repealed from 12 August 2026. -/
def repealDate : Date := ⟨2026, 8, 12⟩

/-- Art. 70(1): provisions of Directive 94/62/EC, as grouped by the savings. -/
inductive OldProvision where
  /-- Point (a): Art. 8(2) (marking). -/
  | art8_2
  /-- Point (b): Art. 9(1) and (2) for the requirement of Annex II, point 1, first indent. -/
  | art9Minimisation
  /-- Point (c): Art. 5(2) and (3), Art. 6(1)(d) and (e), and Art. 6a. -/
  | recyclingRules
  /-- Point (d): Art. 12(3a) to (3c) and (4), except transmission of data. -/
  | reporting
  /-- Point (d): Art. 12(3a) to (3c) and (4), transmission of data to the Commission. -/
  | dataTransmission
  /-- Every other provision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 70(1): the provision of the Directive still applies on day `d`. -/
def oldApplies (acts : CommissionActs) (d : Date) : OldProvision → Bool
  | .art8_2 =>
    decide (d < repealDate) ||
      match acts.art12_6 with
      | none => true
      | some e => decide (d < e.addMonths 30)
  | .art9Minimisation => decide (d ≤ ⟨2029, 12, 31⟩)
  | .recyclingRules => decide (d ≤ ⟨2028, 12, 31⟩)
  | .reporting => decide (d ≤ ⟨2028, 12, 31⟩)
  | .dataTransmission => decide (d ≤ ⟨2029, 12, 31⟩)
  | .other => decide (d < repealDate)

/-- Art. 70(1)(b): after the repeal the saving of Art. 9 coincides with the saving window of
    `EuLaw.Environment.PackagingMinimisation`. -/
theorem art9_saving_matches (acts : CommissionActs) {d : Date} (h : repealDate ≤ d) :
    oldApplies acts d .art9Minimisation =
      EuLaw.Environment.PackagingMinimisation.withinSaving d := by
  have h' : (⟨2026, 8, 12⟩ : Date) ≤ d := h
  simp [oldApplies, EuLaw.Environment.PackagingMinimisation.withinSaving, h']

/-- Art. 70(1): on the model date all saved provisions still apply and the rest of the
    Directive does not, provided that 30 months from any Art. 12(6) act have not run out (which
    holds for any act entering into force after 25 June 2024). -/
theorem old_on_modelDate (acts : CommissionActs)
    (h : ∀ e, acts.art12_6 = some e → modelDate < e.addMonths 30) (p : OldProvision) :
    oldApplies acts modelDate p = (p != .other) := by
  cases p
  case art8_2 =>
    simp only [oldApplies]
    cases hx : acts.art12_6 with
    | none => rfl
    | some e => simp [decide_eq_true (h e hx)]
  all_goals simp only [oldApplies]; decide

/-- Art. 70(2): Decision 97/129/EC is repealed from 12 August 2028. -/
def decision97_129RepealDate : Date := ⟨2028, 8, 12⟩

/-! ## What applies on 25 December 2026 -/

/-- Arts. 5 to 50: the main operative obligations modelled, with their start. -/
inductive Obligation where
  /-- Art. 5(4): heavy metals limit. -/
  | heavyMetals
  /-- Art. 5(5): PFAS in food-contact packaging. -/
  | pfas
  /-- Art. 6(3), second subparagraph: grades A to C. -/
  | gradesABC
  /-- Art. 6(3), third subparagraph: grades A or B. -/
  | gradesAB
  /-- Art. 6(2)(b): recycled at scale. -/
  | recycledAtScale
  /-- Art. 7(1): 2030 recycled content. -/
  | recycled2030
  /-- Art. 7(2): 2040 recycled content. -/
  | recycled2040
  /-- Art. 10(1): minimisation. -/
  | minimisation
  /-- Art. 12(1): harmonised material composition label. -/
  | materialLabel
  /-- Art. 24(1): 50 % empty space ratio. -/
  | emptySpace
  /-- Art. 24(4): empty space of sales packaging. -/
  | salesEmptySpace
  /-- Art. 25(1) and Annex V: restricted formats. -/
  | annexV
  /-- Art. 29: re-use targets. -/
  | reuseTargets
  /-- Art. 32: bring-your-own container. -/
  | byoContainer
  /-- Art. 33: re-use offer for take-away. -/
  | reuseOffer
  /-- Art. 34: lightweight plastic carrier bags. -/
  | carrierBags
  /-- Art. 50: deposit and return systems. -/
  | depositReturn
  deriving DecidableEq, Repr

/-- Arts. 5 to 50: the start of each obligation (`none` while a Commission act is missing). -/
def Obligation.start (acts : CommissionActs) : Obligation → Option Date
  | .heavyMetals => some applicationDate
  | .pfas => some pfasFrom
  | .gradesABC => gradesABCFrom acts
  | .gradesAB => some gradesABFrom
  | .recycledAtScale => recycledAtScaleFrom acts
  | .recycled2030 => recycledContent2030From acts
  | .recycled2040 => some recycledContent2040From
  | .minimisation => some ⟨2030, 1, 1⟩
  | .materialLabel => latestStart ⟨2028, 8, 12⟩ acts.art12_6 24
  | .emptySpace => emptySpaceFrom acts
  | .salesEmptySpace => some salesEmptySpaceFrom
  | .annexV => some annexVFrom
  | .reuseTargets => some ⟨2030, 1, 1⟩
  | .byoContainer => some byoContainerFrom
  | .reuseOffer => some reuseOfferFrom
  | .carrierBags => some applicationDate
  | .depositReturn => some drsFrom

/-- Arts. 5 to 50: the obligation applies on day `d`. -/
def Obligation.appliesOn (acts : CommissionActs) (d : Date) (o : Obligation) : Bool :=
  startsBy (o.start acts) d

/-- Arts. 5, 34 and 71: on 25 December 2026 only the substance limits and the carrier bag
    target of this list apply, whatever Commission acts have entered into force; everything
    else starts later. -/
theorem applying_on_modelDate (acts : CommissionActs) (o : Obligation) :
    o.appliesOn acts modelDate = (o == .heavyMetals || o == .pfas || o == .carrierBags) := by
  cases o <;> simp only [Obligation.appliesOn, Obligation.start, gradesABCFrom,
    recycledAtScaleFrom, recycledContent2030From, emptySpaceFrom] <;>
  first
  | decide
  | (show _ = false; exact latestStart_not_before _ _ (by decide))

/-- Art. 32(1): the first obligation to start after the model date is the bring-your-own
    container obligation of 12 February 2027. -/
theorem next_obligation :
    modelDate < byoContainerFrom ∧ byoContainerFrom < salesEmptySpaceFrom ∧
    salesEmptySpaceFrom = reuseOfferFrom ∧ reuseOfferFrom < drsFrom ∧ drsFrom < annexVFrom := by
  decide

end EuLaw.Environment.PackagingRegulation2025
