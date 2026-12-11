import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2012/19/EU on waste electrical and electronic equipment (WEEE): scope, categories,
  take-back, collection rates, recovery targets and financing

Source: consolidated version 02012L0019-20240408 (CELLAR,
<http://publications.europa.eu/resource/celex/02012L0019-20240408>), ELI
<http://data.europa.eu/eli/dir/2012/19/oj>, OJ L 197, 24.7.2012, p. 38. CELLAR records two
amending acts, both included in this consolidation: Directive (EU) 2018/849 of 30 May 2018
(marker M1: Art. 16(4) to (9) on reporting, Art. 16a on incentives for the waste hierarchy) and
Directive (EU) 2024/884 of 13 March 2024, OJ L, 2024/884, 19.3.2024 (marker M2: Arts. 12(1),
12(4), 13(1), 14(4), 15(2) and the review clause Art. 24a). The consolidation is dated
8 April 2024; the transposition deadline of Directive 2024/884 is in that Directive and was not
read in this run, so it is not modelled.
Pending proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 2(1): transitional period 13 August 2012 to 14 August 2018 for the ten categories of
  Annex I; open scope from 15 August 2018, all EEE classified within the six categories of
  Annex III.
* Art. 2(3): always excluded: security equipment, equipment specifically designed and installed
  as part of excluded equipment, filament bulbs. Art. 2(4): from 15 August 2018 also space
  equipment, large-scale stationary industrial tools, large-scale fixed installations, means of
  transport (except electric two-wheel vehicles which are not type-approved), professional
  non-road mobile machinery, B2B research equipment, infective medical devices and active
  implantable medical devices.
* Art. 3(1)(a): EEE has a voltage rating not exceeding 1 000 V AC and 1 500 V DC.
* Art. 3(1)(f): the four limbs of "producer"; Art. 3(1)(h): WEEE from private households,
  including dual-use equipment.
* Art. 5(2)(b): one-to-one take-back by distributors when supplying a new product, for equipment
  of equivalent type with the same functions, at least free of charge; Member States may
  derogate. Art. 5(2)(c): zero-to-one take-back of very small WEEE (no external dimension more
  than 25 cm) at retail shops with sales areas relating to EEE of at least 400 m2, unless a
  public assessment shows alternative schemes to be at least as effective. Art. 5(2)(e):
  contaminated WEEE posing a health and safety risk may be refused.
* Art. 6(1): no disposal of separately collected WEEE before Art. 8 treatment. Art. 8(2): proper
  treatment includes removal of all fluids and selective treatment under Annex VII.
* Art. 7(1): until 31 December 2015, 4 kg per inhabitant or the average of the three preceding
  years, whichever is greater; from 2016, 45 % of the average weight of EEE placed on the market
  in the three preceding years; from 2019, 65 % of that average or 85 % of WEEE generated.
  Art. 7(3): ten Member States may set a rate above 40 % and below 45 % from 14 August 2016 and
  postpone the 2019 rate to a date of their choice no later than 14 August 2021.
* Art. 10(2): WEEE exported out of the Union counts towards Art. 11 only if equivalent
  treatment conditions are proved.
* Art. 11(2) and Annex V: targets per category; Part 1 (13 August 2012 to 14 August 2015) and
  Part 2 (15 August 2015 to 14 August 2018) by Annex I category, Part 3 (from 15 August 2018) by
  Annex III category: categories 1 and 4, 85 % recovered and 80 % prepared for re-use and
  recycled; category 2, 80 % and 70 %; categories 5 and 6, 75 % and 55 %; category 3 (lamps),
  80 % recycled.
* Arts. 12 and 13 as amended by Directive 2024/884: producers finance WEEE from Annex I EEE other
  than photovoltaic panels placed on the market after 13 August 2005, from photovoltaic panels
  placed on the market from 13 August 2012, and from open-scope-only EEE placed on the market
  from 15 August 2018. Household historical waste (on or before 13 August 2005) is borne by
  collective systems of the producers on the market when the costs occur (Art. 12(4));
  non-household historical waste by the producers of replacing products, otherwise by the users
  (Art. 13(1), second and third subparagraphs).
* C-181/20 (25 January 2022), operative point 1, read in this run: Art. 13(1) in its original
  wording was invalid in so far as it imposed on producers the financing of waste from
  photovoltaic panels placed on the market between 13 August 2005 and 13 August 2012, and it
  precludes national rules putting on users the financing for panels placed on the market from
  13 August 2012, the date of entry into force. The amended Art. 13(1)(b) matches that ruling.
* C-369/14 (16 July 2015), read in this run: garage-door operating devices on about 220 to
  240 V, incorporated into a building but removable, fell within the transitional scope
  (Annex I, category 6). Only cited, not modelled further.
* Art. 15(2): the "placed on the market after 13 August 2005" mark, for photovoltaic panels only
  from 13 August 2012, for open-scope-only EEE only from 15 August 2018.
* Art. 16(6): data reported within 18 months of the end of the reporting year.
* Art. 17: authorised representatives.
* Arts. 22, 24, 24a, 25 and 26: notification of penalties and transposition by 14 February 2014,
  repeal of Directive 2002/96/EC with effect from 15 February 2014, Commission review by
  31 December 2026, entry into force on the twentieth day after publication (13 August 2012).

Not modelled: Arts. 1, 4, 9, 14, 16(1) to (4), 16a, 18 to 21, 23 and the technical content of
Annexes VI to X; the qualitative duties of Arts. 5(1), 5(3) to (5), 6(2), 8(1), 8(3) to (6),
11(4) and 12(5).

Assumptions:
* Annex III gives categories 1 to 3 priority over 4 to 6 and category 6 priority over 5; where
  equipment meets more than one of categories 1 to 3, the lowest number is taken (the text does
  not rank them).
* External dimensions are in millimetres and screen surfaces in square millimetres:
  "more than 50 cm" is above 500 mm, "more than 25 cm" above 250 mm, "greater than 100 cm2"
  above 10 000 mm2.
* The 7(1) collection rates are compared by cross-multiplication, with no rounding of the
  three-year average. "Whichever is greater" in the third subparagraph means both floors must
  be met.
* Art. 7(3): the lower rate replaces 45 % for 2016 to 2018 and for later years until the
  postponement date; the 2019 rate binds from the calendar year in which the chosen date falls
  (with the latest date, 14 August 2021, from the year 2021).
* Art. 5(2)(e) "may be refused" is modelled as lifting the distributor's take-back duty.
* The Member State derogation from one-to-one take-back (Art. 5(2)(b)) is an input.
* Art. 16(6): 18 months from the end of the reporting year (31 December), computed under
  Regulation 1182/71, so ending on 30 June two years later, or the next working day.
* Qualitative findings (equivalent type, contamination risk, equivalence of treatment abroad,
  public assessment of alternative schemes) are inputs.
-/

namespace EuLaw.Environment.WEEE

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 2, 22, 24, 24a, 25, 26) -/

/-- Art. 26: publication in OJ L 197, 24.7.2012. -/
def published : Date := ⟨2012, 7, 24⟩

/-- Art. 26: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 26: the Directive entered into force on 13 August 2012 (as stated in C-181/20). -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2012, 8, 13⟩ := by decide

/-- Art. 2(1)(b): the open scope applies from 15 August 2018. -/
def openScopeStart : Date := ⟨2018, 8, 15⟩

/-- Art. 24(1): transposition by 14 February 2014; Art. 22: penalties notified by the same date. -/
def transpositionDeadline : Date := ⟨2014, 2, 14⟩

/-- Art. 25: Directive 2002/96/EC repealed with effect from 15 February 2014. -/
def repealOf2002_96 : Date := ⟨2014, 2, 15⟩

/-- Art. 24a(1), inserted by Directive 2024/884: the Commission assesses the need for a revision
    no later than 31 December 2026. -/
def reviewDeadline : Date := ⟨2026, 12, 31⟩

/-- Art. 25: the repeal takes effect the day after the transposition deadline of Art. 24(1). -/
theorem repeal_after_transposition : repealOf2002_96.toDays = transpositionDeadline.toDays + 1 := by
  decide

/-- Art. 16(6): Member States report the data of a calendar year within 18 months of its end,
    counted under Regulation 1182/71. -/
def reportingDeadline (hol : List Date) (year : Nat) : Date :=
  periodEndDate hol ⟨year, 12, 31⟩ (.months 18)

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 2(1): the two scope regimes. -/
inductive ScopeRegime where
  /-- Art. 2(1)(a): 13 August 2012 to 14 August 2018, Annex I categories. -/
  | transitional
  /-- Art. 2(1)(b): from 15 August 2018, all EEE (open scope). -/
  | openScope
  deriving DecidableEq, Repr

/-- Art. 2(1): the regime applicable on a date (`none` before entry into force). -/
def scopeRegime (d : Date) : Option ScopeRegime :=
  if d < entryIntoForce then none
  else if d < openScopeStart then some .transitional
  else some .openScope

/-- Annex I: the ten categories of the transitional period (Art. 2(1)(a)). -/
inductive AnnexICategory where
  /-- Annex I, 1. -/
  | largeHousehold
  /-- Annex I, 2. -/
  | smallHousehold
  /-- Annex I, 3. -/
  | itTelecom
  /-- Annex I, 4. -/
  | consumerAndPV
  /-- Annex I, 5. -/
  | lighting
  /-- Annex I, 6 (except large-scale stationary industrial tools). -/
  | tools
  /-- Annex I, 7. -/
  | toysLeisureSports
  /-- Annex I, 8 (except implanted and infected products). -/
  | medical
  /-- Annex I, 9. -/
  | monitoringControl
  /-- Annex I, 10. -/
  | dispensers
  deriving DecidableEq, Repr

/-- Annex III: the six categories of the open scope (Art. 2(1)(b)). -/
inductive AnnexIIICategory where
  /-- Annex III, 1: temperature exchange equipment. -/
  | temperatureExchange
  /-- Annex III, 2: screens, monitors and equipment containing screens above 100 cm2. -/
  | screens
  /-- Annex III, 3: lamps. -/
  | lamps
  /-- Annex III, 4: large equipment (any external dimension more than 50 cm). -/
  | large
  /-- Annex III, 5: small equipment (no external dimension more than 50 cm). -/
  | small
  /-- Annex III, 6: small IT and telecommunication equipment (no external dimension more than
      50 cm). -/
  | smallIT
  deriving DecidableEq, Repr

/-- Annex III: the category number. -/
def AnnexIIICategory.number : AnnexIIICategory → Nat
  | .temperatureExchange => 1
  | .screens => 2
  | .lamps => 3
  | .large => 4
  | .small => 5
  | .smallIT => 6

/-- Annex III: the features that decide the category. -/
structure Features where
  /-- Annex III, 1. -/
  temperatureExchange : Bool := false
  /-- Annex III, 2: surface of the screen in mm2 (0 without a screen). -/
  screenSurfaceMm2 : Nat := 0
  /-- Annex III, 3. -/
  lamp : Bool := false
  /-- Annex III, 6: IT or telecommunication equipment. -/
  itTelecom : Bool := false
  /-- Annex III, 4 to 6: largest external dimension in mm. -/
  maxExternalDimensionMm : Nat
  deriving DecidableEq, Repr

/-- Annex III, 2: "greater than 100 cm2", that is above 10 000 mm2. -/
def screenThresholdMm2 : Nat := 10000

/-- Annex III, 4 to 6: "more than 50 cm", that is above 500 mm. -/
def largeThresholdMm : Nat := 500

/-- Annex III and Art. 2(1)(b): classification of EEE in one of the six categories. Categories 1
    to 3 come first (categories 4 and 5 "do not include" them), category 6 before 5. -/
def classify (f : Features) : AnnexIIICategory :=
  if f.temperatureExchange then .temperatureExchange
  else if f.screenSurfaceMm2 > screenThresholdMm2 then .screens
  else if f.lamp then .lamps
  else if f.maxExternalDimensionMm > largeThresholdMm then .large
  else if f.itTelecom then .smallIT
  else .small

/-- Annex III, 4: equipment outside categories 1 to 3 is large exactly when an external
    dimension exceeds 50 cm. -/
theorem classify_large_iff (f : Features) (h1 : f.temperatureExchange = false)
    (h2 : f.screenSurfaceMm2 ≤ screenThresholdMm2) (h3 : f.lamp = false) :
    classify f = .large ↔ f.maxExternalDimensionMm > largeThresholdMm := by
  unfold classify
  simp only [h1, h3, Bool.false_eq_true, ite_false]
  have : ¬ f.screenSurfaceMm2 > screenThresholdMm2 := by omega
  simp only [this, ite_false]
  by_cases hd : f.maxExternalDimensionMm > largeThresholdMm
  · simp [hd]
  · simp only [hd, ite_false, iff_false]
    cases f.itTelecom <;> simp

/-- Annex III, 5 and 6: small equipment has no external dimension above 50 cm. -/
theorem classify_small_le (f : Features)
    (h : classify f = .small ∨ classify f = .smallIT) :
    f.maxExternalDimensionMm ≤ largeThresholdMm := by
  unfold classify at h
  by_cases h1 : f.temperatureExchange = true <;> simp only [h1, ite_true] at h
  · simp at h
  · by_cases h2 : f.screenSurfaceMm2 > screenThresholdMm2 <;> simp only [h2, ite_true, ite_false] at h
    · simp at h
    · by_cases h3 : f.lamp = true <;> simp only [h3, ite_true] at h
      · simp at h
      · by_cases h4 : f.maxExternalDimensionMm > largeThresholdMm
        · simp only [h4, ite_true] at h; simp at h
        · omega

/-- Annex III, 1: a temperature exchange appliance stays in category 1 whatever its size
    (counterexample to "over 50 cm is large equipment"). -/
theorem fridge_not_large :
    classify { temperatureExchange := true, maxExternalDimensionMm := 2000 } = .temperatureExchange :=
  by decide

/-- Annex IV: a sample of the non-exhaustive list of EEE in each Annex III category. -/
inductive ListedItem where
  /-- Annex IV, 1. -/
  | refrigerator
  /-- Annex IV, 1. -/
  | heatPump
  /-- Annex IV, 2. -/
  | television
  /-- Annex IV, 2. -/
  | laptop
  /-- Annex IV, 3. -/
  | ledLamp
  /-- Annex IV, 3. -/
  | fluorescentLamp
  /-- Annex IV, 4. -/
  | washingMachine
  /-- Annex IV, 4. -/
  | photovoltaicPanel
  /-- Annex IV, 5. -/
  | vacuumCleaner
  /-- Annex IV, 5. -/
  | smokeDetector
  /-- Annex IV, 6. -/
  | mobilePhone
  /-- Annex IV, 6. -/
  | router
  deriving DecidableEq, Repr

/-- Annex IV: the Annex III category under which each listed item appears. -/
def ListedItem.category : ListedItem → AnnexIIICategory
  | .refrigerator | .heatPump => .temperatureExchange
  | .television | .laptop => .screens
  | .ledLamp | .fluorescentLamp => .lamps
  | .washingMachine | .photovoltaicPanel => .large
  | .vacuumCleaner | .smokeDetector => .small
  | .mobilePhone | .router => .smallIT

/-- Art. 3(1)(a): kind of current for the voltage rating. -/
inductive CurrentKind where
  /-- Alternating current. -/
  | alternating
  /-- Direct current. -/
  | direct
  deriving DecidableEq, Repr

/-- Art. 3(1)(a): the maximum voltage rating, 1 000 V AC and 1 500 V DC. -/
def voltageLimit : CurrentKind → Nat
  | .alternating => 1000
  | .direct => 1500

/-- Art. 2(3) and (4): the exclusions from scope, each standing for its conditions being met. -/
inductive Exclusion where
  /-- Art. 2(3)(a): equipment necessary for the essential security interests of Member States. -/
  | security
  /-- Art. 2(3)(b): equipment designed and installed as part of excluded equipment. -/
  | partOfExcluded
  /-- Art. 2(3)(c): filament bulbs. -/
  | filamentBulb
  /-- Art. 2(4)(a): equipment designed to be sent into space. -/
  | space
  /-- Art. 2(4)(b) and 3(1)(b): large-scale stationary industrial tools. -/
  | largeStationaryIndustrialTool
  /-- Art. 2(4)(c) and 3(1)(c): large-scale fixed installations (not equipment not specifically
      designed and installed as part of them). -/
  | largeFixedInstallation
  /-- Art. 2(4)(d): means of transport, see `transportExclusionApplies`. -/
  | meansOfTransport
  /-- Art. 2(4)(e) and 3(1)(d): non-road mobile machinery made available exclusively for
      professional use. -/
  | professionalNonRoadMachinery
  /-- Art. 2(4)(f): equipment designed solely for research and development, B2B only. -/
  | researchB2B
  /-- Art. 2(4)(g): medical devices expected to be infective before end of life, active
      implantable medical devices. -/
  | infectiveOrImplantableMedical
  deriving DecidableEq, Repr

/-- Art. 2(4): exclusions added from 15 August 2018 only. -/
def Exclusion.openScopeOnly : Exclusion → Bool
  | .security | .partOfExcluded | .filamentBulb => false
  | _ => true

/-- Art. 2(3) and (4): whether an exclusion applies under a scope regime. -/
def Exclusion.applies (r : ScopeRegime) (x : Exclusion) : Bool :=
  !x.openScopeOnly || r == .openScope

/-- Art. 2(4)(d): means of transport are excluded, but not electric two-wheel vehicles which are
    not type-approved. -/
def transportExclusionApplies (electricTwoWheel typeApproved : Bool) : Bool :=
  !(electricTwoWheel && !typeApproved)

/-- Arts. 2 and 3(1)(a): the facts about a piece of equipment. -/
structure Equipment where
  /-- Art. 3(1)(a): dependent on electric currents or electromagnetic fields to work properly,
      or for the generation, transfer and measurement of such currents and fields. -/
  electrical : Bool := true
  /-- Art. 3(1)(a). -/
  current : CurrentKind := .alternating
  /-- Art. 3(1)(a): voltage rating in volts. -/
  voltageRatingV : Nat := 230
  /-- Art. 2(1)(a): the Annex I category, if any. -/
  annexI : Option AnnexICategory := none
  /-- Art. 2(3) and (4): exclusions whose conditions are met. -/
  exclusions : List Exclusion := []
  deriving DecidableEq, Repr

/-- Art. 3(1)(a): definition of EEE. -/
def Equipment.isEEE (e : Equipment) : Bool :=
  e.electrical && e.voltageRatingV ≤ voltageLimit e.current

/-- Art. 2(1), (3) and (4): scope under a regime. -/
def inScopeUnder (r : ScopeRegime) (e : Equipment) : Bool :=
  e.isEEE && (r == .openScope || e.annexI.isSome) && !(e.exclusions.any (Exclusion.applies r))

/-- Art. 2: scope on a date. -/
def inScope (d : Date) (e : Equipment) : Bool :=
  match scopeRegime d with
  | none => false
  | some r => inScopeUnder r e

/-- Helper for Art. 2(3): exclusions common to both regimes apply the same way. -/
theorem any_applies_eq (l : List Exclusion) (hx : ∀ x ∈ l, x.openScopeOnly = false) :
    l.any (Exclusion.applies .openScope) = l.any (Exclusion.applies .transitional) := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    simp only [List.any_cons]
    have ha := hx a (by simp)
    rw [ih (fun x hm => hx x (by simp [hm]))]
    simp [Exclusion.applies, ha]

/-- Art. 2(1): equipment in scope during the transitional period stays in scope under the open
    scope unless an Art. 2(4) exclusion is met. -/
theorem open_of_transitional (e : Equipment) (h : inScopeUnder .transitional e = true)
    (hx : ∀ x ∈ e.exclusions, x.openScopeOnly = false) : inScopeUnder .openScope e = true := by
  unfold inScopeUnder at *
  rw [any_applies_eq _ hx]
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h ⊢
  exact ⟨⟨h.1.1, by simp⟩, h.2⟩

/-- Art. 2(4)(a): counterexample to monotonicity of scope: space equipment of an Annex I category
    was in scope during the transitional period and left it on 15 August 2018. -/
theorem space_left_scope :
    inScopeUnder .transitional
        { annexI := some .monitoringControl, exclusions := [.space] } = true ∧
      inScopeUnder .openScope
        { annexI := some .monitoringControl, exclusions := [.space] } = false := by
  decide

/-- Art. 2(3)(c): filament bulbs are never in scope. -/
theorem filamentBulb_excluded (r : ScopeRegime) (e : Equipment)
    (h : Exclusion.filamentBulb ∈ e.exclusions) : inScopeUnder r e = false := by
  have hany : e.exclusions.any (Exclusion.applies r) = true :=
    List.any_eq_true.mpr ⟨_, h, by cases r <;> rfl⟩
  simp [inScopeUnder, hany]

/-- Art. 3(1)(a): equipment rated above 1 500 V DC is not EEE. -/
theorem highVoltage_not_EEE (e : Equipment) (h : e.voltageRatingV > 1500) : e.isEEE = false := by
  have hv : ¬ e.voltageRatingV ≤ voltageLimit e.current := by
    cases e.current <;> simp only [voltageLimit] <;> omega
  simp [Equipment.isEEE, hv]

/-! ## Producers and household WEEE (Art. 3(1)(f) and (h)) -/

/-- Art. 3(1)(f): the facts about an operator in a Member State. -/
structure Operator where
  /-- Established in the Member State concerned. -/
  establishedInMS : Bool
  /-- Art. 3(1)(f)(i): manufactures, or has designed or manufactured, and markets EEE under its
      own name or trademark. -/
  ownBrandManufacturer : Bool := false
  /-- Art. 3(1)(f)(ii): resells equipment of other suppliers under its own name or trademark. -/
  ownBrandReseller : Bool := false
  /-- Art. 3(1)(f)(ii), proviso: the brand of the producer appears on the equipment. -/
  producerBrandAppears : Bool := false
  /-- Art. 3(1)(f)(iii): places EEE from a third country or another Member State on the market
      on a professional basis. -/
  importer : Bool := false
  /-- Art. 3(1)(f)(iv): sells EEE by distance communication directly to users in the Member
      State. -/
  distanceSeller : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1)(f): producer. A mere financier is not a producer unless a limb applies. -/
def Operator.isProducer (o : Operator) : Bool :=
  (o.establishedInMS &&
      (o.ownBrandManufacturer || (o.ownBrandReseller && !o.producerBrandAppears) || o.importer)) ||
    (!o.establishedInMS && o.distanceSeller)

/-- Art. 3(1)(f)(ii): a reseller is not the producer if the brand of the producer appears. -/
theorem reseller_with_brand_not_producer :
    ({ establishedInMS := true, ownBrandReseller := true, producerBrandAppears := true } :
      Operator).isProducer = false := by decide

/-- Art. 3(1)(h): sources of WEEE. -/
inductive Source where
  /-- From private households. -/
  | privateHousehold
  /-- Commercial, industrial, institutional or other, similar in nature and quantity. -/
  | similarToHousehold
  /-- From EEE likely to be used both by households and by other users. -/
  | dualUse
  /-- Other sources. -/
  | professional
  deriving DecidableEq, Repr

/-- Art. 3(1)(h): WEEE from private households. -/
def Source.isHousehold : Source → Bool
  | .professional => false
  | _ => true

/-! ## Take-back (Art. 5(2)) and treatment (Arts. 6(1), 8(2)) -/

/-- Art. 5(2)(c): the retail shop. -/
structure Shop where
  /-- Sales area relating to EEE, in m2. -/
  eeeSalesAreaM2 : Nat
  /-- A public assessment shows alternative existing collection schemes to be at least as
      effective. -/
  alternativeAssessment : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2)(b) and (c): an end-user returning WEEE to a distributor. -/
structure Return where
  /-- Art. 5(2): WEEE from private households (Art. 3(1)(h)). -/
  source : Source := .privateHousehold
  /-- Art. 5(2)(c): largest external dimension in mm. -/
  maxExternalDimensionMm : Nat
  /-- Art. 5(2)(b): the distributor is supplying a new product. -/
  buysNewProduct : Bool := false
  /-- Art. 5(2)(b): the returned equipment is of equivalent type and fulfilled the same
      functions as the supplied equipment. -/
  equivalentType : Bool := false
  /-- Art. 5(2)(e): contamination presenting a health and safety risk to personnel. -/
  contaminationRisk : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2)(c): very small WEEE, no external dimension more than 25 cm. -/
def verySmallMaxMm : Nat := 250

/-- Art. 5(2)(c): minimum sales area relating to EEE, 400 m2. -/
def minSalesAreaM2 : Nat := 400

/-- Art. 5(2)(b): one-to-one take-back, unless the Member State derogates. -/
def oneToOne (msDerogation : Bool) (r : Return) : Bool :=
  r.source.isHousehold && r.buysNewProduct && r.equivalentType && !msDerogation

/-- Art. 5(2)(c): zero-to-one take-back of very small WEEE at large shops. -/
def zeroToOne (s : Shop) (r : Return) : Bool :=
  r.source.isHousehold && r.maxExternalDimensionMm ≤ verySmallMaxMm &&
    s.eeeSalesAreaM2 ≥ minSalesAreaM2 && !s.alternativeAssessment

/-- Art. 5(2)(b), (c) and (e): the distributor must take the WEEE back at least free of charge. -/
def mustTakeBack (msDerogation : Bool) (s : Shop) (r : Return) : Bool :=
  (oneToOne msDerogation r || zeroToOne s r) && !r.contaminationRisk

/-- Art. 5(2)(c): zero-to-one take-back needs no purchase. -/
theorem zeroToOne_no_purchase (s : Shop) (r : Return) :
    zeroToOne s { r with buysNewProduct := false } = zeroToOne s r := rfl

/-- Art. 5(2)(c): shops with less than 400 m2 of EEE sales area have no zero-to-one duty. -/
theorem small_shop_no_zeroToOne (s : Shop) (r : Return) (h : s.eeeSalesAreaM2 < 400) :
    zeroToOne s r = false := by
  unfold zeroToOne minSalesAreaM2
  have : ¬ s.eeeSalesAreaM2 ≥ 400 := by omega
  simp [this]

/-- Art. 5(2)(c): the duty is monotone in the sales area. -/
theorem zeroToOne_mono_area (s : Shop) (r : Return) (a : Nat) (ha : s.eeeSalesAreaM2 ≤ a)
    (h : zeroToOne s r = true) : zeroToOne { s with eeeSalesAreaM2 := a } r = true := by
  unfold zeroToOne at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨⟨⟨h.1.1.1, h.1.1.2⟩, by omega⟩, h.2⟩

/-- Art. 5(2)(b): one-to-one take-back covers equipment of any size. -/
theorem oneToOne_any_size (d : Bool) (r : Return) (n : Nat) :
    oneToOne d { r with maxExternalDimensionMm := n } = oneToOne d r := rfl

/-- Art. 5(2)(e): contaminated WEEE posing a risk may always be refused. -/
theorem contaminated_may_be_refused (d : Bool) (s : Shop) (r : Return)
    (h : r.contaminationRisk = true) : mustTakeBack d s r = false := by
  simp [mustTakeBack, h]

/-- Arts. 6(1) and 8(2): separately collected WEEE may be disposed of only after proper
    treatment, which includes the removal of all fluids and Annex VII selective treatment. -/
def disposalAllowed (fluidsRemoved annexVIITreatment : Bool) : Bool :=
  fluidsRemoved && annexVIITreatment

/-! ## Collection rate (Art. 7) -/

/-- Art. 7(1): the rule applicable to a calendar year. -/
inductive CollectionRule where
  /-- Art. 7(1), third subparagraph: until 31 December 2015, 4 kg per inhabitant. -/
  | perInhabitant
  /-- Art. 7(1), first subparagraph: from 2016, 45 %. -/
  | rate45
  /-- Art. 7(1), second subparagraph: from 2019, 65 % or 85 %. -/
  | rate2019
  deriving DecidableEq, Repr

/-- Art. 7(1): the rule for a year. -/
def collectionRule (year : Nat) : CollectionRule :=
  if year ≤ 2015 then .perInhabitant else if year ≤ 2018 then .rate45 else .rate2019

/-- Art. 7(1): the data for a year, in kilograms. -/
structure CollectionData where
  /-- Total weight of WEEE collected under Arts. 5 and 6 in the year. -/
  collectedKg : Nat
  /-- Weight of EEE placed on the market in each of the three preceding years. -/
  pom1 : Nat
  /-- See `pom1`. -/
  pom2 : Nat
  /-- See `pom1`. -/
  pom3 : Nat
  /-- Weight of WEEE generated on the territory. -/
  generatedKg : Nat
  deriving DecidableEq, Repr

/-- Art. 7(1): total weight placed on the market in the three preceding years. -/
def CollectionData.pomSum (c : CollectionData) : Nat := c.pom1 + c.pom2 + c.pom3

/-- Art. 7(1): the average weight placed on the market in the three preceding years (rounded
    down, for display). -/
def CollectionData.pomAverage (c : CollectionData) : Nat := c.pomSum / 3

/-- Art. 7(1): collection of at least `bp` basis points of the three-year average placed on the
    market, compared without rounding: collected × 3 × 10 000 ≥ bp × sum. -/
def meetsPomRate (bp : Nat) (c : CollectionData) : Bool :=
  c.collectedKg * 3 * 10000 ≥ bp * c.pomSum

/-- Art. 7(1), second subparagraph: collection of at least `bp` basis points of WEEE generated. -/
def meetsGeneratedRate (bp : Nat) (c : CollectionData) : Bool :=
  c.collectedKg * 10000 ≥ bp * c.generatedKg

/-- Art. 7(1), second subparagraph: from 2019, 65 % of the three-year average placed on the
    market or, alternatively, 85 % of WEEE generated. -/
def meets2019 (c : CollectionData) : Bool :=
  meetsPomRate 6500 c || meetsGeneratedRate 8500 c

/-- Art. 7(1): the placed-on-the-market route suffices from 2019. -/
theorem meets2019_of_pom (c : CollectionData) (h : meetsPomRate 6500 c = true) :
    meets2019 c = true := by simp [meets2019, h]

/-- Art. 7(1): the WEEE-generated route suffices from 2019. -/
theorem meets2019_of_generated (c : CollectionData) (h : meetsGeneratedRate 8500 c = true) :
    meets2019 c = true := by simp [meets2019, h]

/-- Art. 7(1): from 2019 the rate is met exactly when one of the two routes is met. -/
theorem meets2019_iff (c : CollectionData) :
    meets2019 c = true ↔ meetsPomRate 6500 c = true ∨ meetsGeneratedRate 8500 c = true := by
  simp [meets2019]

/-- Art. 7(1): a higher rate is harder to meet. -/
theorem meetsPomRate_anti {a b : Nat} (hab : a ≤ b) (c : CollectionData)
    (h : meetsPomRate b c = true) : meetsPomRate a c = true := by
  unfold meetsPomRate at *
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right _ hab) h

/-- Art. 7(1): collecting more never breaks a rate met. -/
theorem meets2019_mono (c c' : CollectionData) (hc : c.collectedKg ≤ c'.collectedKg)
    (hp : c'.pomSum = c.pomSum) (hg : c'.generatedKg = c.generatedKg)
    (h : meets2019 c = true) : meets2019 c' = true := by
  unfold meets2019 meetsPomRate meetsGeneratedRate at *
  simp only [Bool.or_eq_true, decide_eq_true_eq] at *
  rw [hp, hg]
  rcases h with h | h
  · exact Or.inl (Nat.le_trans h (Nat.mul_le_mul_right 10000 (Nat.mul_le_mul_right 3 hc)))
  · exact Or.inr (Nat.le_trans h (Nat.mul_le_mul_right 10000 hc))

/-- Art. 7(1): the 65 % route implies the 45 % rate of 2016. -/
theorem rate45_of_pom2019 (c : CollectionData) (h : meetsPomRate 6500 c = true) :
    meetsPomRate 4500 c = true := meetsPomRate_anti (by decide) c h

/-- Art. 7(1): non-vacuity and independence of the routes: here the 85 % of WEEE generated is
    met although 65 % of the average placed on the market is not. -/
theorem generated_route_alone :
    ∃ c : CollectionData, meetsPomRate 6500 c = false ∧ meetsGeneratedRate 8500 c = true ∧
      meets2019 c = true :=
  ⟨⟨100, 200, 200, 200, 110⟩, by decide⟩

/-- Art. 7(1): and here only the placed-on-the-market route is met. -/
theorem pom_route_alone :
    ∃ c : CollectionData, meetsPomRate 6500 c = true ∧ meetsGeneratedRate 8500 c = false ∧
      meets2019 c = true :=
  ⟨⟨130, 200, 200, 200, 200⟩, by decide⟩

/-- Art. 7(1), third subparagraph: the data for a year until 31 December 2015. -/
structure PerInhabitantData where
  /-- Weight of WEEE from private households separately collected in the year, in kg. -/
  householdCollectedKg : Nat
  /-- Number of inhabitants. -/
  inhabitants : Nat
  /-- Weight collected in each of the three preceding years, in kg. -/
  prev1 : Nat
  /-- See `prev1`. -/
  prev2 : Nat
  /-- See `prev1`. -/
  prev3 : Nat
  deriving DecidableEq, Repr

/-- Art. 7(1), third subparagraph: 4 kg per inhabitant or the three-year average, whichever is
    greater, so both floors. -/
def meetsPerInhabitant (p : PerInhabitantData) : Bool :=
  p.householdCollectedKg ≥ 4 * p.inhabitants &&
    p.householdCollectedKg * 3 ≥ p.prev1 + p.prev2 + p.prev3

/-- Art. 7(1), third subparagraph: meeting the rule is meeting the greater of the two floors. -/
theorem meetsPerInhabitant_iff (p : PerInhabitantData) :
    meetsPerInhabitant p = true ↔
      p.householdCollectedKg * 3 ≥ max (12 * p.inhabitants) (p.prev1 + p.prev2 + p.prev3) := by
  unfold meetsPerInhabitant
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨h1, h2⟩
    rcases Nat.le_total (12 * p.inhabitants) (p.prev1 + p.prev2 + p.prev3) with h | h
    · rw [Nat.max_eq_right h]; exact h2
    · rw [Nat.max_eq_left h]; omega
  · intro h
    have ha := Nat.le_max_left (12 * p.inhabitants) (p.prev1 + p.prev2 + p.prev3)
    have hb := Nat.le_max_right (12 * p.inhabitants) (p.prev1 + p.prev2 + p.prev3)
    constructor <;> omega

/-- The 27 Member States (for Art. 7(3)). -/
inductive MemberState where
  | austria | belgium | bulgaria | croatia | cyprus | czechia | denmark | estonia | finland
  | france | germany | greece | hungary | ireland | italy | latvia | lithuania | luxembourg
  | malta | netherlands | poland | portugal | romania | slovakia | slovenia | spain | sweden
  deriving DecidableEq, Repr

/-- Art. 7(3): the ten Member States that may use the derogation. -/
def derogationEligible : MemberState → Bool
  | .bulgaria | .czechia | .latvia | .lithuania | .hungary | .malta | .poland | .romania
  | .slovenia | .slovakia => true
  | _ => false

/-- Art. 7(3): a derogation decided by a Member State. -/
structure Derogation where
  /-- Art. 7(3)(a): the lower rate, in basis points. -/
  lowerRateBp : Nat
  /-- Art. 7(3)(b): the date until which the 2019 rate is postponed. -/
  postponedUntil : Date
  deriving DecidableEq, Repr

/-- Art. 7(3)(b): the latest postponement date, 14 August 2021. -/
def latestPostponement : Date := ⟨2021, 8, 14⟩

/-- Art. 7(3): a derogation is valid if the rate is above 40 % and below 45 % and the
    postponement ends on a calendar date no later than 14 August 2021. -/
def Derogation.valid (d : Derogation) : Bool :=
  4000 < d.lowerRateBp && d.lowerRateBp < 4500 && decide d.postponedUntil.Valid &&
    decide (d.postponedUntil ≤ latestPostponement)

/-- Art. 7(1) and (3): whether a Member State meets its minimum collection rate for a year. A
    derogation counts only for an eligible Member State and if valid. -/
def meetsCollectionRate (ms : MemberState) (der : Option Derogation) (year : Nat)
    (p : PerInhabitantData) (c : CollectionData) : Bool :=
  let d := match der with
    | some d => if derogationEligible ms && d.valid then some d else none
    | none => none
  match collectionRule year, d with
  | .perInhabitant, _ => meetsPerInhabitant p
  | .rate45, none => meetsPomRate 4500 c
  | .rate45, some d => meetsPomRate d.lowerRateBp c
  | .rate2019, none => meets2019 c
  | .rate2019, some d =>
    if d.postponedUntil.year ≤ year then meets2019 c
    else meetsPomRate d.lowerRateBp c

/-- Art. 7(3): a derogation claimed by a non-eligible Member State changes nothing. -/
theorem derogation_ignored (ms : MemberState) (h : derogationEligible ms = false)
    (der : Option Derogation) (year : Nat) (p : PerInhabitantData) (c : CollectionData) :
    meetsCollectionRate ms der year p c = meetsCollectionRate ms none year p c := by
  cases der <;> simp [meetsCollectionRate, h]

/-- Art. 7(3)(b): with any valid derogation, the 2019 rate binds from the year 2021. -/
theorem derogation_ends_2021 (ms : MemberState) (d : Derogation) (hv : d.valid = true)
    (year : Nat) (hy : 2021 ≤ year) (p : PerInhabitantData) (c : CollectionData) :
    meetsCollectionRate ms (some d) year p c = meets2019 c := by
  have hr : collectionRule year = .rate2019 := by
    unfold collectionRule
    have h1 : ¬ year ≤ 2015 := by omega
    have h2 : ¬ year ≤ 2018 := by omega
    simp [h1, h2]
  have hle : d.postponedUntil.year ≤ year := by
    unfold Derogation.valid at hv
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hv
    have hk := Date.key_le_of_toDays_le hv.1.2 (by decide : latestPostponement.Valid) hv.2
    simp only [Date.key, latestPostponement] at hk
    omega
  cases he : derogationEligible ms <;> simp [meetsCollectionRate, hr, he, hv, hle]

/-! ## Exports and recovery targets (Arts. 10(2), 11 and Annex V) -/

/-- Art. 10(2): a batch of WEEE exported out of the Union for treatment. -/
structure ExportBatch where
  /-- Weight in kg. -/
  weightKg : Nat
  /-- The exporter proves treatment in conditions equivalent to the Directive. -/
  equivalenceProven : Bool
  deriving DecidableEq, Repr

/-- Art. 10(2): weight of exported WEEE counting towards Art. 11. -/
def countedExports : List ExportBatch → Nat
  | [] => 0
  | b :: t => (if b.equivalenceProven then b.weightKg else 0) + countedExports t

/-- Helper for Art. 10(2): total exported weight. -/
def totalExports : List ExportBatch → Nat
  | [] => 0
  | b :: t => b.weightKg + totalExports t

/-- Art. 10(2): counted exports never exceed exports. -/
theorem countedExports_le (l : List ExportBatch) : countedExports l ≤ totalExports l := by
  induction l with
  | nil => simp [countedExports, totalExports]
  | cons b t ih =>
    simp only [countedExports, totalExports]
    split <;> omega

/-- Annex V: what the second figure measures. -/
inductive Measure where
  /-- Annex V, Part 1 and the lamp targets: recycled. -/
  | recycled
  /-- Annex V, Parts 2 and 3: prepared for re-use and recycled. -/
  | reuseAndRecycled
  deriving DecidableEq, Repr

/-- Annex V: a minimum target, in basis points. -/
structure Target where
  /-- Minimum share recovered (`none` where Annex V sets none, as for lamps). -/
  recoveredBp : Option Nat
  /-- Minimum share recycled, or prepared for re-use and recycled. -/
  recycledBp : Nat
  /-- What `recycledBp` measures. -/
  measure : Measure
  deriving DecidableEq, Repr

/-- Annex V, Part 1 (13 August 2012 to 14 August 2015), by Annex I category. -/
def part1 : AnnexICategory → Target
  | .largeHousehold | .dispensers => ⟨some 8000, 7500, .recycled⟩
  | .itTelecom | .consumerAndPV => ⟨some 7500, 6500, .recycled⟩
  | _ => ⟨some 7000, 5000, .recycled⟩

/-- Annex V, Part 2 (15 August 2015 to 14 August 2018), by Annex I category. -/
def part2 : AnnexICategory → Target
  | .largeHousehold | .dispensers => ⟨some 8500, 8000, .reuseAndRecycled⟩
  | .itTelecom | .consumerAndPV => ⟨some 8000, 7000, .reuseAndRecycled⟩
  | _ => ⟨some 7500, 5500, .reuseAndRecycled⟩

/-- Annex V, Parts 1(d) and 2(d): gas discharge lamps, 80 % recycled. -/
def gasDischargeLamps : Target := ⟨none, 8000, .recycled⟩

/-- Annex V, Part 3 (from 15 August 2018), by Annex III category. -/
def part3 : AnnexIIICategory → Target
  | .temperatureExchange | .large => ⟨some 8500, 8000, .reuseAndRecycled⟩
  | .screens => ⟨some 8000, 7000, .reuseAndRecycled⟩
  | .small | .smallIT => ⟨some 7500, 5500, .reuseAndRecycled⟩
  | .lamps => ⟨none, 8000, .recycled⟩

/-- Annex V: the waste streams to which a target attaches. -/
inductive Stream where
  /-- Parts 1 and 2: an Annex I category. -/
  | annexI (c : AnnexICategory)
  /-- Parts 1(d) and 2(d): gas discharge lamps. -/
  | gasDischarge
  /-- Part 3: an Annex III category. -/
  | annexIII (c : AnnexIIICategory)
  deriving DecidableEq, Repr

/-- Annex V, Part 2: start, 15 August 2015. -/
def part2Start : Date := ⟨2015, 8, 15⟩

/-- Annex V: the target applicable on a date to a stream (`none` if the stream does not belong
    to the Part then applicable, or before entry into force). -/
def targetOn (d : Date) : Stream → Option Target
  | .annexI c =>
    if d < entryIntoForce then none
    else if d < part2Start then some (part1 c)
    else if d < openScopeStart then some (part2 c) else none
  | .gasDischarge =>
    if d < entryIntoForce then none
    else if d < openScopeStart then some gasDischargeLamps else none
  | .annexIII c => if d < openScopeStart then none else some (part3 c)

/-- Art. 11(2): the share entering the facility, compared without rounding against a target. -/
def shareMet (bp collectedKg enteringKg : Nat) : Bool :=
  enteringKg * 10000 ≥ bp * collectedKg

/-- Art. 11(1) and (2): a category's target is met when the weight entering the recovery
    facility and the weight entering the recycling or preparing for re-use facility, each
    divided by the weight separately collected, reach the targets. Sorting and storage do not
    count (11(2), second subparagraph): only entering weights are inputs. -/
def targetMet (t : Target) (collectedKg recoveredKg recycledKg : Nat) : Bool :=
  (match t.recoveredBp with
    | none => true
    | some bp => shareMet bp collectedKg recoveredKg) &&
  shareMet t.recycledBp collectedKg recycledKg

/-- Annex V, Part 3: the recovery target is never below the recycling target. -/
theorem part3_recovered_ge_recycled (c : AnnexIIICategory) (bp : Nat)
    (h : (part3 c).recoveredBp = some bp) : (part3 c).recycledBp ≤ bp := by
  cases c <;> simp [part3] at h ⊢ <;> omega

/-- Annex V: Part 2 tightens Part 1 by five points in every Annex I category. -/
theorem part2_tightens_part1 (c : AnnexICategory) :
    (part2 c).recycledBp = (part1 c).recycledBp + 500 ∧
      (part2 c).recoveredBp.map (· - 500) = (part1 c).recoveredBp := by
  cases c <;> decide

/-- Annex V, Part 3: temperature exchange equipment keeps the Part 2 figures of Annex I
    category 1 (large household appliances). -/
theorem temperatureExchange_as_largeHousehold :
    (part3 .temperatureExchange).recoveredBp = (part2 .largeHousehold).recoveredBp ∧
      (part3 .temperatureExchange).recycledBp = (part2 .largeHousehold).recycledBp := by decide

/-- Art. 11(2): meeting a target is monotone in the recycled weight. -/
theorem targetMet_mono (t : Target) (col rec rcy k : Nat) (h : targetMet t col rec rcy = true) :
    targetMet t col rec (rcy + k) = true := by
  unfold targetMet shareMet at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  refine ⟨h.1, ?_⟩
  rw [Nat.add_mul]; omega

/-! ## Financing (Arts. 12 and 13, as amended by Directive 2024/884) and marking (Art. 15(2)) -/

/-- Arts. 12(1), 13(1) and 15(2): the kinds of EEE for financing. -/
inductive ProductKind where
  /-- EEE of Art. 2(1)(a) (Annex I) other than photovoltaic panels. -/
  | annexIOther
  /-- Photovoltaic panels. -/
  | photovoltaic
  /-- EEE of Art. 2(1)(b) not within Art. 2(1)(a) (open scope only). -/
  | openScopeOnly
  deriving DecidableEq, Repr

/-- Art. 12(1)(a), 13(1)(a): 13 August 2005. -/
def date2005 : Date := ⟨2005, 8, 13⟩

/-- Art. 12(1)(b), 13(1)(b): 13 August 2012. -/
def date2012 : Date := ⟨2012, 8, 13⟩

/-- Arts. 12(1) and 13(1): producers finance the waste from their products placed on the
    market after 13 August 2005 (Annex I EEE other than PV), from 13 August 2012 (PV) or from
    15 August 2018 (open scope only). -/
def producerDuty (k : ProductKind) (placed : Date) : Bool :=
  match k with
  | .annexIOther => decide (date2005 < placed)
  | .photovoltaic => decide (date2012 ≤ placed)
  | .openScopeOnly => decide (openScopeStart ≤ placed)

/-- Art. 12(4): historical waste, Annex I EEE other than PV placed on or before 13 August 2005. -/
def historical (k : ProductKind) (placed : Date) : Bool :=
  k == .annexIOther && decide (placed ≤ date2005)

/-- Arts. 12 and 13: who finances the management of the WEEE. -/
inductive Financer where
  /-- Arts. 12(3) and 13(1), first subparagraph: each producer for its own products. -/
  | producer
  /-- Art. 12(4): collective systems of the producers on the market when the costs occur, in
      proportion, for example, to market share. -/
  | existingProducersCollectively
  /-- Art. 13(1), second subparagraph: the producers of new equivalent products supplied (the
      Member State may make users partly or totally responsible instead). -/
  | producersOfNewProducts
  /-- Art. 13(1), third subparagraph: the users other than private households. -/
  | users
  /-- No allocation by the Directive (PV placed before 13 August 2012, open-scope-only EEE
      placed before 15 August 2018). -/
  | notAllocated
  deriving DecidableEq, Repr

/-- Arts. 12 and 13: the financer, for household or other WEEE. -/
def financer (household : Bool) (k : ProductKind) (placed : Date) (replacedByNew : Bool) :
    Financer :=
  if producerDuty k placed then .producer
  else if historical k placed then
    if household then .existingProducersCollectively
    else if replacedByNew then .producersOfNewProducts else .users
  else .notAllocated

/-- Arts. 12(1)(a) and 12(4): for Annex I EEE other than PV, historical waste and the producer
    duty are mutually exclusive and exhaustive. -/
theorem annexI_exclusive (placed : Date) :
    (producerDuty .annexIOther placed = true ↔ historical .annexIOther placed = false) := by
  simp only [producerDuty, historical, LT.lt, LE.le, decide_eq_true_eq]
  constructor
  · intro h; simp; omega
  · intro h; simp at h; omega

/-- Arts. 12(1) and 13(1): once the producer duty applies to a placing date, it applies to every
    later one. -/
theorem producerDuty_mono (k : ProductKind) {a b : Date} (hab : a ≤ b)
    (h : producerDuty k a = true) : producerDuty k b = true := by
  have hab' : a.toDays ≤ b.toDays := hab
  cases k
  · simp only [producerDuty, decide_eq_true_eq] at h ⊢
    show date2005.toDays < b.toDays
    exact Nat.lt_of_lt_of_le (h : date2005.toDays < a.toDays) hab'
  · simp only [producerDuty, decide_eq_true_eq] at h ⊢
    show date2012.toDays ≤ b.toDays
    exact Nat.le_trans (h : date2012.toDays ≤ a.toDays) hab'
  · simp only [producerDuty, decide_eq_true_eq] at h ⊢
    show openScopeStart.toDays ≤ b.toDays
    exact Nat.le_trans (h : openScopeStart.toDays ≤ a.toDays) hab'

/-- C-181/20, operative point 1, and Art. 13(1)(b) as amended: no producer duty for photovoltaic
    panels placed on the market before 13 August 2012, whoever holds the waste. -/
theorem pv_before_2012 (household replaced : Bool) (placed : Date) (h : placed < date2012) :
    financer household .photovoltaic placed replaced = .notAllocated := by
  have h1 : producerDuty .photovoltaic placed = false := by
    simp only [producerDuty, LT.lt, LE.le] at h ⊢
    simp; omega
  simp [financer, h1, historical]

/-- C-181/20, operative point 1, second paragraph: for photovoltaic panels placed on the market
    from 13 August 2012 the producers finance, also for WEEE from users other than private
    households. -/
theorem pv_from_2012 (household replaced : Bool) (placed : Date) (h : date2012 ≤ placed) :
    financer household .photovoltaic placed replaced = .producer := by
  have h1 : producerDuty .photovoltaic placed = true := by
    simp only [producerDuty, decide_eq_true_eq]; exact h
  simp [financer, h1]

/-- Art. 15(2): the mark that EEE was placed on the market after 13 August 2005 is required for
    PV only from 13 August 2012 and for open-scope-only EEE only from 15 August 2018. -/
def markRequired (k : ProductKind) (placed : Date) : Bool :=
  match k with
  | .annexIOther => decide (date2005 < placed)
  | .photovoltaic => decide (date2012 ≤ placed)
  | .openScopeOnly => decide (openScopeStart ≤ placed)

/-- Arts. 12(1), 13(1) and 15(2): the marking obligation and the producer financing duty start
    on the same dates. -/
theorem mark_iff_producerDuty (k : ProductKind) (placed : Date) :
    markRequired k placed = producerDuty k placed := by
  cases k <;> rfl

/-! ## Authorised representatives (Art. 17) -/

/-- Art. 17(1) and (2): whether a producer must, or may, appoint an authorised representative in
    a Member State where it is not established. Distance sellers under Art. 3(1)(f)(iv) must
    (17(2)); producers under 3(1)(f)(i) to (iii) may (17(1)). -/
inductive RepresentativeRule where
  /-- Art. 17(2). -/
  | mustAppoint
  /-- Art. 17(1). -/
  | mayAppoint
  /-- Established in the Member State: no representative. -/
  | notApplicable
  deriving DecidableEq, Repr

/-- Art. 17: the rule for a producer selling into a Member State. -/
def representativeRule (distanceSeller establishedThere : Bool) : RepresentativeRule :=
  if establishedThere then .notApplicable
  else if distanceSeller then .mustAppoint else .mayAppoint

/-- Art. 17(3): the appointment is by written mandate. -/
def appointmentValid (writtenMandate : Bool) : Bool := writtenMandate

end EuLaw.Environment.WEEE
