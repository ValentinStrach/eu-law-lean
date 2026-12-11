import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2017/852 on mercury (Mercury Regulation)

ELI: <http://data.europa.eu/eli/reg/2017/852/oj>. Source: consolidated version
02017R0852-20260320 (20 March 2026, the latest on 11 December 2026), retrieved from CELLAR. It
includes M1 Commission Delegated Regulation (EU) 2022/2526 (Art. 13(1), end of temporary liquid
storage), M2 Commission Delegated Regulation (EU) 2023/2049 (Annex II entries 3a, 6a, 10, 11),
M3 Regulation (EU) 2024/1849 (Art. 10(2a), 10(7), 18(1)(f), (g), 18(1a), 19(2a), Annex II
entries 3b, 4a to 4d, 5a) and M4 Commission Delegated Regulation (EU) 2026/55 (Annex II entry
2a, published on 17 March 2026). CELLAR records no amending act after 2026/55, so the
consolidated text is the text in force. CELLAR links no judgment of the Court of Justice to the
Regulation; none is cited. Pending proposals were not checked against their text; none is
modelled.

The Regulation implements the Minamata Convention on Mercury (the "Convention") in Union law.

## Checked figures and rules

* Art. 2: definitions of mercury, mercury compound, mixture, mercury-added product
  (intentionally added), export, import (external Union transit excluded), placing on the market
  (import is placing on the market).
* Art. 3(1): the export of mercury is prohibited. Art. 3(2) and Annex I: export of mercury (I)
  chloride, mercury (II) oxide, cinnabar ore and mercury sulfide prohibited from 1 January 2018,
  of mercury (II) sulphate and mercury (II) nitrate from 1 January 2020, of mixtures with at
  least 95 % mercury by weight from 1 January 2018. Art. 3(3): laboratory-scale research or
  analysis derogation for the Annex I compounds. Art. 3(4): export for reclaiming mercury of
  compounds and mixtures not caught by Art. 3(2) is prohibited.
* Art. 4(1): import of mercury and of Annex I mixtures prohibited except (i) for disposal as
  waste where the exporting country has no access to available conversion capacity, or (ii) for
  a use allowed in a Member State with its written consent, where (a) the exporting country is a
  Party and the mercury is not from primary mining prohibited under Art. 3(3) and (4) of the
  Convention, or (b) a non-Party certifies that it is not from primary mining. Art. 4(2): other
  mixtures and mercury compounds may not be imported for reclaiming mercury. Art. 4(3): no
  import of mercury for artisanal and small-scale gold mining.
* Art. 5 and Annex II: export, import and manufacturing of the listed mercury-added products
  prohibited from the dates in Annex II Part A (31.12.2018, 31.12.2020, 31.12.2025,
  31.12.2026); Art. 5(2) civil protection and military, research, calibration and reference
  standards; Annex II Part B replacement components without a feasible mercury-free
  alternative.
* Art. 7(1) and Annex III Part I: catalyst processes from 1 January 2018, vinyl chloride monomer
  from 1 January 2022, electrode processes from 1 January 2022, chlor-alkali with a mercury
  electrode from 11 December 2017 (Art. 24 third paragraph), sodium or potassium methylate or
  ethylate from 1 January 2028, polyurethane from 1 January 2018. Art. 7(2) and Annex III
  Part II: conditions for methylate or ethylate production until then.
* Art. 8: new mercury-added products (not manufactured before 1 January 2018) and new
  manufacturing processes need an authorising implementing decision (Art. 8(6)) or, for
  products, Directive 2011/65/EU; exceptions for security equipment, space equipment and
  redesigns using less mercury. Art. 8(7): inventory by 30 June 2018.
* Art. 9 and Annex IV: artisanal and small-scale gold mining with mercury amalgamation is
  prohibited; national plan with the eleven elements of Annex IV where there are more than
  isolated cases of non-compliance.
* Art. 10 (as amended by Regulation (EU) 2024/1849): (1) pre-dosed encapsulated form only from
  1 January 2019; (2) not for deciduous teeth, children under 15 and pregnant or breastfeeding
  women from 1 July 2018 unless strictly necessary; (2a) not for dental treatment in the Union
  from 1 January 2025 unless strictly necessary, with a derogation until 30 June 2026 in Member
  States where amalgam is the only material publicly reimbursed at a rate of at least 90 % and
  low-income persons are disproportionately affected (reasoned explanations notified by
  31 August 2024); (4) amalgam separators from 1 January 2019, 95 % retention for separators put
  into service from 1 January 2018 and for all separators from 1 January 2021; (7) export of
  dental amalgam prohibited from 1 January 2025, import and manufacturing from 1 July 2026
  except for specific medical needs. Art. 18(1a): importers and manufacturers report by 31 May
  for the preceding calendar year.
* Art. 11: mercury from the chlor-alkali industry, natural gas cleaning, non-ferrous mining and
  smelting and cinnabar extraction in the Union is waste; no reclamation.
* Art. 12: reporting by 31 May each year by operators of the sectors in Art. 11(a) to (c);
  Art. 12(3) the duty ends for chlor-alkali operators one year after all mercury cells are
  decommissioned and all mercury handed over.
* Art. 13(1): temporary storage of mercury waste in liquid form, in dedicated above-ground
  facilities, ceases to be allowed as from 1 January 2026 (date as replaced by M1). Art. 13(3):
  conversion before permanent disposal, plus solidification for above-ground facilities;
  permanent storage only in salt mines, deep underground hard rock formations of equivalent
  safety, or dedicated above-ground facilities of equivalent safety; separate sealed chambers.
* Art. 14(4): registers transmitted each year by 31 January for the previous calendar year.
* Art. 16: penalties effective, proportionate and dissuasive.
* Art. 18(1): Member State report by 1 January 2020; sites with more than 50 metric tonnes of
  mercury or of mercury waste; sources supplying more than 10 metric tonnes per year.
* Art. 19: Commission reports by 30 June 2020 and 31 December 2029.
* Art. 21(2) and (6): delegation for five years from 13 June 2017, tacitly extended; report nine
  months before the end of each period; objection period of two months, extendable by two.
* Art. 23: Regulation (EC) No 1102/2008 repealed with effect from 1 January 2018.
* Art. 24: published in OJ L 137 of 24 May 2017, in force on the twentieth day following
  (13 June 2017), applies from 1 January 2018.

## Units

Concentrations by weight are in basis points (95 % = 9 500) or, for batteries, in mg/kg
(0,0005 % = 5 mg/kg). Mercury contents of lamps, switches and relays are in micrograms
(2,5 mg = 2 500). Lamp power in watts, lamp length in millimetres. Quantities in Art. 18 are in
kilograms (50 metric tonnes = 50 000 kg).

## Assumptions

* The model is meant for dates on or after 1 January 2018 (Art. 24); the earlier regime of
  Regulation (EC) No 1102/2008 is not modelled.
* Annex II dates are read as the first day on which the prohibition applies ("Date from which
  ... prohibited"); Annex III and Art. 10 dates likewise. "Until 30 June 2026" (Art. 10(2a)) is
  inclusive.
* Annex II lamp entries are for general lighting purposes where the entry says so; entries 4c
  and 4d (non-linear lamps) carry no such qualifier and are applied to all non-linear tri-band
  and halophosphate lamps. Entry 4a ("tri-band phosphor lamps for general lighting purposes not
  included in entry 4, point (a)") is applied to linear tri-band lamps outside entry 4(a);
  non-linear tri-band lamps fall under 4c with the same date.
* Annex II entry 2 excludes precision bridges and radio-frequency switches and relays with at
  most 20 mg of mercury; those fall under entry 2a, except when used for research and
  development. A precision bridge or switch with more than 20 mg stays under entry 2.
* Annex II Part B is applied to switches and relays, display lamps (CCFLs and EEFLs) and
  measuring devices (entries 9 and 10) used to replace a component of larger equipment with no
  feasible mercury-free alternative.
* Annex III Part II(b) ("50 % by 2020 as compared to 2010") is read as applying from the year
  2020 onwards; per-unit releases are natural numbers in any fixed unit.
* Art. 10(2a) derogation: the substantive conditions (only publicly reimbursed material at a
  rate of at least 90 %, low-income persons disproportionately affected) are inputs; the duty
  to notify reasoned explanations by 31 August 2024 is modelled separately, not as a condition
  of the derogation. The derogation departs only from Art. 10(2a) first subparagraph, so it
  does not lift Art. 10(2) for deciduous teeth, children and pregnant or breastfeeding women.
* "Strictly necessary" (Art. 10(2), (2a)), "specific medical needs" (Art. 10(7)), the Art. 8(6)
  criteria, the landfill requirements of Art. 13 and the equivalence of safety levels are
  Boolean inputs.
* Art. 12(3) and Art. 21(6) periods are computed with Regulation No 1182/71
  (`EuLaw.Time.Reg1182_71`).

Not modelled: forms (Art. 6), technical requirements for interim storage (Art. 7(3) second
subparagraph), the contents of the traceability registers and certificates (Art. 14(1) to (3)),
contaminated sites (Art. 15), competent authorities (Art. 17), committee procedure (Art. 22),
dental amalgam national plans and waste handling (Art. 10(3), (5), (6)), Regulation (EC)
No 1013/2006 on shipments of waste (Art. 4(4)).
-/

namespace EuLaw.Chemicals.Mercury

open EuLaw.Time

/-! ## Dates (Arts. 23 and 24) -/

/-- Art. 24: publication in OJ L 137 of 24 May 2017. -/
def published : Date := ⟨2017, 5, 24⟩

/-- Art. 24 first paragraph: entry into force on 13 June 2017 (twentieth day following
    publication; also the date of Art. 21(2) and Annex III Part II(d)). -/
def inForce : Date := ⟨2017, 6, 13⟩

/-- Art. 24 first paragraph: the twentieth day following publication is 13 June 2017. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 24 second paragraph: the Regulation applies from 1 January 2018; Art. 23: Regulation
    (EC) No 1102/2008 is repealed with effect from the same date. -/
def applicationDate : Date := ⟨2018, 1, 1⟩

/-- Art. 24 third paragraph: point (d) of Part I of Annex III (chlor-alkali with mercury
    electrodes) applies from 11 December 2017. -/
def chlorAlkaliApplication : Date := ⟨2017, 12, 11⟩

/-- Art. 24: chlor-alkali production was caught before the general date of application. -/
theorem chlorAlkali_before_application : chlorAlkaliApplication < applicationDate := by
  decide

/-! ## Definitions (Art. 2) -/

/-- Art. 2(4): a product or product component is mercury-added if it contains mercury or a
    mercury compound that was intentionally added. -/
def isMercuryAdded (containsMercury intentionallyAdded : Bool) : Bool :=
  containsMercury && intentionallyAdded

/-- Art. 2(7): import is the physical introduction into the customs territory under a customs
    procedure other than external Union transit. -/
def isImport (externalUnionTransit : Bool) : Bool := !externalUnionTransit

/-- Art. 2(11): placing on the market is supplying or making available to a third party, with
    or without payment; import is deemed to be placing on the market. -/
def isPlacingOnMarket (suppliedToThirdParty imported : Bool) : Bool :=
  suppliedToThirdParty || imported

/-! ## Export restrictions (Art. 3 and Annex I) -/

/-- Annex I: the mercury compounds subject to Art. 3(2) and (3). -/
inductive AnnexICompound where
  /-- Mercury (I) chloride (Hg2Cl2, CAS RN 10112-91-1). -/
  | mercuryIChloride
  /-- Mercury (II) oxide (HgO, CAS RN 21908-53-2). -/
  | mercuryIIOxide
  /-- Cinnabar ore. -/
  | cinnabarOre
  /-- Mercury sulfide (HgS, CAS RN 1344-48-5). -/
  | mercurySulfide
  /-- Mercury (II) sulphate (HgSO4, CAS RN 7783-35-9). -/
  | mercuryIISulphate
  /-- Mercury (II) nitrate (Hg(NO3)2, CAS RN 10045-94-0). -/
  | mercuryIINitrate
  deriving DecidableEq, Repr

/-- Annex I: date from which the export of each listed compound is prohibited (1 January 2018,
    or 1 January 2020 for the sulphate and the nitrate). -/
def AnnexICompound.exportBanFrom : AnnexICompound → Date
  | .mercuryIISulphate | .mercuryIINitrate => ⟨2020, 1, 1⟩
  | _ => ⟨2018, 1, 1⟩

/-- Annex I: mixtures of mercury, including alloys, with a mercury concentration of at least
    95 % by weight (concentration in basis points). -/
def annexIMixture (hgBp : Nat) : Bool := hgBp ≥ 9500

/-- Annex I: Annex I mixtures are prohibited for export and import from 1 January 2018. -/
def annexIMixtureFrom : Date := ⟨2018, 1, 1⟩

/-- Arts. 3 and 4: the goods subject to the trade restrictions. -/
inductive Item where
  /-- Art. 2(1): metallic mercury. -/
  | mercury
  /-- A mercury compound listed in Annex I. -/
  | annexICompound (c : AnnexICompound)
  /-- Any other mercury compound (Art. 2(2)). -/
  | otherCompound
  /-- A mixture of mercury (Art. 2(3)), with its mercury concentration in basis points. -/
  | mixture (hgBp : Nat)
  deriving DecidableEq, Repr

/-- Art. 3: purposes of an export relevant to Art. 3(3) and (4). -/
inductive ExportPurpose where
  /-- Art. 3(3): laboratory-scale research or laboratory analysis. -/
  | laboratory
  /-- Art. 3(4): reclaiming mercury. -/
  | reclaiming
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1) to (4): whether an export on date `d` is prohibited. Mercury is always caught
    (Art. 3(1)); Annex I compounds from their date, except for laboratory purposes (Art. 3(2),
    (3)); Annex I mixtures from 1 January 2018 (Art. 3(2)); anything else only when exported
    for reclaiming mercury (Art. 3(4)). -/
def exportProhibited (d : Date) : Item → ExportPurpose → Bool
  | .mercury, _ => true
  | .annexICompound c, p =>
      if c.exportBanFrom ≤ d then p != .laboratory else p == .reclaiming
  | .otherCompound, p => p == .reclaiming
  | .mixture bp, p =>
      if annexIMixture bp = true ∧ annexIMixtureFrom ≤ d then true else p == .reclaiming

/-- Art. 3(1): the export of mercury is prohibited whatever the purpose, with no laboratory
    derogation. -/
theorem export_mercury (d : Date) (p : ExportPurpose) :
    exportProhibited d .mercury p = true := rfl

/-- Art. 3(3): exports of Annex I compounds for laboratory purposes are never prohibited. -/
theorem export_laboratory_compound (d : Date) (c : AnnexICompound) :
    exportProhibited d (.annexICompound c) .laboratory = false := by
  simp only [exportProhibited]
  split <;> decide

/-- Art. 3(2) and (4): every export for reclaiming mercury is prohibited. -/
theorem export_reclaiming (d : Date) (i : Item) :
    exportProhibited d i .reclaiming = true := by
  cases i with
  | mercury => rfl
  | annexICompound c => simp only [exportProhibited]; split <;> decide
  | otherCompound => rfl
  | mixture bp => simp only [exportProhibited]; split <;> decide

/-- Art. 3: export prohibitions only grow over time. -/
theorem exportProhibited_mono {d d' : Date} (h : d ≤ d') (i : Item) (p : ExportPurpose)
    (hp : exportProhibited d i p = true) : exportProhibited d' i p = true := by
  cases i with
  | mercury => rfl
  | otherCompound => exact hp
  | annexICompound c =>
    simp only [exportProhibited] at hp ⊢
    by_cases h1 : c.exportBanFrom ≤ d
    · have h2 : c.exportBanFrom ≤ d' := Nat.le_trans h1 h
      simp only [h1, h2, ↓reduceIte] at hp ⊢
      exact hp
    · simp only [h1, ↓reduceIte] at hp
      by_cases h2 : c.exportBanFrom ≤ d'
      · simp only [h2, ↓reduceIte]
        revert hp
        cases p <;> decide
      · simp only [h2, ↓reduceIte]
        exact hp
  | mixture bp =>
    simp only [exportProhibited] at hp ⊢
    by_cases h1 : annexIMixture bp = true ∧ annexIMixtureFrom ≤ d
    · have h2 : annexIMixture bp = true ∧ annexIMixtureFrom ≤ d' :=
        ⟨h1.1, Nat.le_trans h1.2 h⟩
      simp only [h2, and_self, ↓reduceIte]
    · simp only [h1, ↓reduceIte] at hp
      split
      · rfl
      · exact hp

/-- Annex I: mercury (II) sulphate could still be exported in 2019 for purposes other than
    reclaiming mercury, but not from 1 January 2020. -/
theorem sulphate_2019_vs_2020 :
    exportProhibited ⟨2019, 12, 31⟩ (.annexICompound .mercuryIISulphate) .other = false ∧
    exportProhibited ⟨2020, 1, 1⟩ (.annexICompound .mercuryIISulphate) .other = true := by
  decide

/-! ## Import restrictions (Art. 4) -/

/-- Art. 4: purposes of an import. -/
inductive ImportPurpose where
  /-- Art. 4(1) first subparagraph: disposal as waste. -/
  | disposal
  /-- Art. 4(1) second subparagraph: a use allowed in a Member State (including a use allowed
      under Union legislation, third subparagraph). -/
  | allowedUse
  /-- Art. 4(3): use in artisanal and small-scale gold mining and processing. -/
  | goldMining
  /-- Art. 4(2): reclaiming mercury. -/
  | reclaiming
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4: the facts of an import. -/
structure ImportCase where
  /-- The goods imported. -/
  item : Item
  /-- The purpose of the import. -/
  purpose : ImportPurpose
  /-- Art. 4(1) first subparagraph: the exporting country has access to available conversion
      capacity within its own territory. -/
  exporterHasConversionCapacity : Bool := false
  /-- Art. 4(1) second subparagraph: the importing Member State has granted written consent. -/
  writtenConsent : Bool := false
  /-- Art. 4(1)(a), (b): the exporting country is a Party to the Convention. -/
  exporterIsParty : Bool := true
  /-- Art. 4(1)(a): the mercury is from primary mercury mining prohibited under Art. 3(3) and
      (4) of the Convention. -/
  fromProhibitedPrimaryMining : Bool := false
  /-- Art. 4(1)(b): the non-Party has certified that the mercury is not from primary mining. -/
  certifiedNotPrimaryMining : Bool := false
  deriving Repr

/-- Art. 4(1): mercury and the Annex I mixtures are subject to Art. 4(1). -/
def underArt4_1 : Item → Bool
  | .mercury => true
  | .mixture bp => annexIMixture bp
  | _ => false

/-- Art. 4(1)(a) and (b): origin conditions of the derogation for an allowed use. -/
def originConditionMet (c : ImportCase) : Bool :=
  if c.exporterIsParty then !c.fromProhibitedPrimaryMining else c.certifiedNotPrimaryMining

/-- Art. 4(1) to (3): whether an import is prohibited. -/
def importProhibited (c : ImportCase) : Bool :=
  if underArt4_1 c.item then
    match c.purpose with
    | .disposal => c.exporterHasConversionCapacity
    | .allowedUse => !(c.writtenConsent && originConditionMet c)
    | _ => true
  else c.purpose == .reclaiming

/-- Art. 4(3): mercury may never be imported for artisanal and small-scale gold mining. -/
theorem import_goldMining (c : ImportCase) (hi : c.item = .mercury)
    (hp : c.purpose = .goldMining) : importProhibited c = true := by
  simp [importProhibited, hi, hp, underArt4_1]

/-- Art. 4(1) second subparagraph: an import of mercury for an allowed use needs the written
    consent of the importing Member State. -/
theorem import_allowedUse_needs_consent (c : ImportCase) (hi : c.item = .mercury)
    (hp : c.purpose = .allowedUse) (hc : c.writtenConsent = false) :
    importProhibited c = true := by
  simp [importProhibited, hi, hp, hc, underArt4_1]

/-- Art. 4(1) first subparagraph: mercury for disposal as waste may be imported exactly when
    the exporting country has no access to conversion capacity. -/
theorem import_disposal_iff (c : ImportCase) (hi : c.item = .mercury)
    (hp : c.purpose = .disposal) :
    importProhibited c = c.exporterHasConversionCapacity := by
  simp [importProhibited, hi, hp, underArt4_1]

/-- Art. 4(2): a mercury compound not imported for reclaiming mercury is not caught. -/
theorem import_compound_other (c : AnnexICompound) :
    importProhibited { item := .annexICompound c, purpose := .other } = false := by
  cases c <;> decide

/-- Non-vacuity of Art. 4(1)(a): mercury from a Party, not from prohibited primary mining,
    imported for an allowed use with written consent. -/
theorem import_allowed_witness :
    importProhibited { item := .mercury, purpose := .allowedUse, writtenConsent := true } =
      false := by
  decide

/-! ## Mercury-added products (Art. 5 and Annex II) -/

/-- Annex II entries 4, 4a to 4d: phosphor types of fluorescent lamps. -/
inductive Phosphor where
  /-- Tri-band phosphor. -/
  | triband
  /-- Halophosphate phosphor. -/
  | halophosphate
  deriving DecidableEq, Repr

/-- Annex II entry 11: other mercury-added products. -/
inductive OtherProduct where
  /-- Entry 11(a): mercury vacuum pumps. -/
  | vacuumPump
  /-- Entry 11(b): tyre balancers and wheel weights. -/
  | tyreBalancerOrWheelWeight
  /-- Entry 11(c): photographic film and paper. -/
  | photographicFilmOrPaper
  /-- Entry 11(d): propellant for satellites and spacecraft. -/
  | satellitePropellant
  deriving DecidableEq, Repr

/-- Annex II Part A: mercury-added products, with the parameters the entries depend on. -/
inductive Product where
  /-- Entry 1: battery or accumulator, mercury content in mg/kg. -/
  | battery (hgMgPerKg : Nat)
  /-- Entries 2 and 2a: switch or relay; `precision` marks a very high accuracy capacitance and
      loss measurement bridge or a high frequency radio frequency switch or relay in monitoring
      and control instruments. -/
  | switchOrRelay (precision : Bool) (hgMicrograms : Nat) (researchAndDevelopment : Bool)
  /-- Entries 3, 3a, 3b: compact fluorescent lamp for general lighting, with or without an
      integrated ballast; mercury per lamp burner. -/
  | cfl (integratedBallast : Bool) (watts : Nat) (hgMicrograms : Nat)
  /-- Entries 4, 4a, 4b: linear fluorescent lamp for general lighting. -/
  | linearFluorescent (phosphor : Phosphor) (watts : Nat) (hgMicrograms : Nat)
  /-- Entries 4c, 4d: non-linear fluorescent lamp. -/
  | nonLinearFluorescent (phosphor : Phosphor)
  /-- Entry 5: high pressure mercury vapour lamp for general lighting. -/
  | hpmv
  /-- Entry 5a: high pressure sodium (vapour) lamp for general lighting. -/
  | hps (watts : Nat) (hgMicrograms : Nat)
  /-- Entries 6, 6a: CCFL or EEFL for electronic displays; length in mm. -/
  | displayLamp (lengthMm : Nat) (hgMicrograms : Nat)
  /-- Entry 7: cosmetics; `specialCase` marks entries 16 and 17 of Annex V to Regulation (EC)
      No 1223/2009. -/
  | cosmetic (specialCase : Bool)
  /-- Entry 8: pesticides, biocides and topical antiseptics. -/
  | pesticideBiocideAntiseptic
  /-- Entry 9: non-electronic measuring device; `excluded` marks the devices the entry does not
      cover (large-scale equipment or high precision without alternative, more than 50 years
      old on 3 October 2007, public exhibitions). -/
  | nonElectronicMeasuring (excluded : Bool)
  /-- Entry 10: melt pressure transducer, transmitter or sensor; `excluded` marks large-scale
      equipment or high precision measurement without a mercury-free alternative. -/
  | meltPressureDevice (excluded : Bool)
  /-- Entry 11: other listed products. -/
  | other (k : OtherProduct)
  /-- A product not listed in Annex II. -/
  | unlisted
  deriving DecidableEq, Repr

/-- Annex II: 31 December 2018. -/
def dec2018 : Date := ⟨2018, 12, 31⟩
/-- Annex II: 31 December 2020. -/
def dec2020 : Date := ⟨2020, 12, 31⟩
/-- Annex II: 31 December 2025 (entries added by 2023/2049, 2024/1849 and 2026/55). -/
def dec2025 : Date := ⟨2025, 12, 31⟩
/-- Annex II: 31 December 2026 (entries 4a and 4c, added by 2024/1849). -/
def dec2026 : Date := ⟨2026, 12, 31⟩

/-- Annex II entry 3: mercury limit per lamp burner of CFLs of 30 W or less: 2,5 mg with an
    integrated ballast (CFL.i), 3,5 mg without (CFL.ni). -/
def cflLimit (integratedBallast : Bool) : Nat := if integratedBallast then 2500 else 3500

/-- Annex II Part A: date from which export, import and manufacturing are prohibited, or
    `none` if the product is not listed. -/
def annexIIDate : Product → Option Date
  | .battery hg => if hg > 5 then some dec2020 else none
  | .switchOrRelay precision hg rd =>
      if precision && hg ≤ 20000 then (if rd then none else some dec2025) else some dec2020
  | .cfl integrated w hg =>
      if w ≤ 30 && hg > cflLimit integrated then some dec2018 else some dec2025
  | .linearFluorescent .triband w hg => if w < 60 && hg > 5000 then some dec2018 else some dec2026
  | .linearFluorescent .halophosphate w hg =>
      if w ≤ 40 && hg > 10000 then some dec2018 else some dec2025
  | .nonLinearFluorescent .triband => some dec2026
  | .nonLinearFluorescent .halophosphate => some dec2025
  | .hpmv => some dec2018
  | .hps w hg =>
      if (w ≤ 105 && hg > 16000) || (105 < w && w ≤ 155 && hg > 20000) || (155 < w && hg > 25000)
      then some dec2025 else none
  | .displayLamp len hg =>
      if (len ≤ 500 && hg > 3500) || (500 < len && len ≤ 1500 && hg > 5000) ||
          (1500 < len && hg > 13000)
      then some dec2018 else some dec2025
  | .cosmetic sc => if sc then none else some dec2020
  | .pesticideBiocideAntiseptic => some dec2020
  | .nonElectronicMeasuring ex => if ex then none else some dec2020
  | .meltPressureDevice ex => if ex then none else some dec2025
  | .other _ => some dec2025
  | .unlisted => none

/-- Annex II Part B: products that may be excluded when used to replace a component of larger
    equipment (switches and relays, CCFLs and EEFLs for displays, measuring devices). -/
def partBProduct : Product → Bool
  | .switchOrRelay .. | .displayLamp .. | .nonElectronicMeasuring _ | .meltPressureDevice _ => true
  | _ => false

/-- Art. 5: the facts of an export, import or manufacture of a mercury-added product. -/
structure ProductCase where
  /-- The product. -/
  product : Product
  /-- Art. 5(2)(a): essential for civil protection and military uses. -/
  civilProtectionOrMilitary : Bool := false
  /-- Art. 5(2)(b): for research, calibration of instrumentation or use as a reference
      standard. -/
  researchOrCalibration : Bool := false
  /-- Annex II Part B: used to replace a component of larger equipment, no feasible mercury-free
      alternative for that component (Directives 2000/53/EC and 2011/65/EU). -/
  replacementNoAlternative : Bool := false
  deriving Repr

/-- Art. 5(2) and Annex II Part B: the case falls outside the prohibition. -/
def productExempt (c : ProductCase) : Bool :=
  c.civilProtectionOrMilitary || c.researchOrCalibration ||
    (partBProduct c.product && c.replacementNoAlternative)

/-- Art. 5(1): whether the export, import and manufacturing in the Union of the product are
    prohibited on date `d`. -/
def productBanned (d : Date) (c : ProductCase) : Bool :=
  match annexIIDate c.product with
  | none => false
  | some t => decide (t ≤ d) && !productExempt c

/-- Art. 5(1): product prohibitions only grow over time. -/
theorem productBanned_mono {d d' : Date} (h : d ≤ d') (c : ProductCase)
    (hb : productBanned d c = true) : productBanned d' c = true := by
  unfold productBanned at hb ⊢
  revert hb
  cases annexIIDate c.product with
  | none => intro hb; simp at hb
  | some t =>
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    intro hb
    exact ⟨Nat.le_trans hb.1 h, hb.2⟩

/-- Helper for Annex II: a product dated at the latest 31 December 2025 and not exempt is
    banned from that date. -/
theorem banned_of_date_le {d t : Date} (c : ProductCase) (hc : annexIIDate c.product = some t)
    (ht : t ≤ d) (he : productExempt c = false) : productBanned d c = true := by
  unfold productBanned
  rw [hc]
  simp only [he, Bool.not_false, Bool.and_true, decide_eq_true_eq]
  exact ht

/-- Annex II entries 3, 3a and 3b: every compact fluorescent lamp for general lighting is
    banned from 31 December 2025, absent an Art. 5(2) exemption. -/
theorem all_cfl_banned (d : Date) (h : dec2025 ≤ d) (i : Bool) (w hg : Nat) :
    productBanned d { product := .cfl i w hg } = true := by
  have key : ∃ t, annexIIDate (.cfl i w hg) = some t ∧ t ≤ dec2025 := by
    have e : annexIIDate (.cfl i w hg) =
        (if (w ≤ 30 && hg > cflLimit i) = true then some dec2018 else some dec2025) := rfl
    rw [e]
    split
    · exact ⟨dec2018, rfl, by decide⟩
    · exact ⟨dec2025, rfl, by decide⟩
  obtain ⟨t, ht, hle⟩ := key
  exact banned_of_date_le _ ht (Nat.le_trans hle h) rfl

/-- Annex II entry 5a: a high pressure sodium lamp at or below the mercury limits is not
    listed, so never banned under Art. 5 (counterexample to "all mercury lamps are banned"). -/
theorem hps_below_limits (d : Date) :
    productBanned d { product := .hps 100 16000 } = false := by
  simp [productBanned, annexIIDate]

/-- Annex II entry 1: "more than 0,0005 %" is strict; a battery with exactly 5 mg/kg is not
    listed. -/
theorem battery_threshold_strict (d : Date) :
    productBanned d { product := .battery 5 } = false := by
  simp [productBanned, annexIIDate]

/-! ## Manufacturing processes (Art. 7 and Annex III) -/

/-- Annex III Part I(c) to (e): electrode processes. -/
inductive ElectrodeProcess where
  /-- Point (d): chlor-alkali production. -/
  | chlorAlkali
  /-- Point (e): production of sodium or potassium methylate or ethylate. -/
  | methylateEthylate
  /-- Point (c): any other process using mercury as an electrode. -/
  | other
  deriving DecidableEq, Repr

/-- Annex III Part I: manufacturing processes using mercury or mercury compounds. -/
inductive Process where
  /-- Points (a) and (b): mercury or mercury compounds used as a catalyst; `vinylChloride`
      marks vinyl chloride monomer production. -/
  | catalyst (vinylChloride : Bool)
  /-- Points (c) to (e): mercury used as an electrode. -/
  | electrode (kind : ElectrodeProcess)
  /-- Point (f): production of polyurethane. -/
  | polyurethane
  /-- A process not listed in Part I. -/
  | other
  deriving DecidableEq, Repr

/-- Annex III Part I: date from which the use of mercury in the process is prohibited. -/
def processBanFrom : Process → Option Date
  | .catalyst false => some ⟨2018, 1, 1⟩
  | .catalyst true => some ⟨2022, 1, 1⟩
  | .electrode .chlorAlkali => some chlorAlkaliApplication
  | .electrode .methylateEthylate => some ⟨2028, 1, 1⟩
  | .electrode .other => some ⟨2022, 1, 1⟩
  | .polyurethane => some ⟨2018, 1, 1⟩
  | .other => none

/-- Art. 7(1): whether the use of mercury in the process is prohibited on date `d`. -/
def processProhibited (d : Date) (p : Process) : Bool :=
  match processBanFrom p with
  | none => false
  | some t => decide (t ≤ d)

/-- Art. 7(1): process prohibitions only grow over time. -/
theorem processProhibited_mono {d d' : Date} (h : d ≤ d') (p : Process)
    (hp : processProhibited d p = true) : processProhibited d' p = true := by
  unfold processProhibited at hp ⊢
  revert hp
  cases processBanFrom p with
  | none => intro hp; simp at hp
  | some t =>
    simp only [decide_eq_true_eq]
    intro hp
    exact Nat.le_trans hp h

/-- Annex III Part I: on 1 January 2028 every listed process is prohibited. -/
theorem all_processes_by_2028 (p : Process) (hp : p ≠ .other) :
    processProhibited ⟨2028, 1, 1⟩ p = true := by
  cases p with
  | catalyst v => cases v <;> decide
  | electrode k => cases k <;> decide
  | polyurethane => decide
  | other => exact absurd rfl hp

/-- Annex III Part II: the facts of a methylate or ethylate production. -/
structure MethylateOperation where
  /-- Point (a): mercury from primary mercury mining is used. -/
  primaryMiningMercury : Bool
  /-- Point (b): direct and indirect releases per unit of production in 2010. -/
  release2010 : Nat
  /-- Point (b): releases per unit of production in the year considered. -/
  releaseNow : Nat
  /-- Point (c): research and development of mercury-free processes is supported. -/
  supportsResearch : Bool
  /-- Point (d): capacity increased after 13 June 2017, or a new installation. -/
  capacityIncreasedOrNew : Bool
  deriving Repr

/-- Art. 7(2) and Annex III Part II: methylate or ethylate production is allowed on date `d`
    only before the Part I(e) date and under conditions (a) to (d). -/
def methylateAllowed (d : Date) (o : MethylateOperation) : Bool :=
  !processProhibited d (.electrode .methylateEthylate) && !o.primaryMiningMercury &&
    (d.year < 2020 || 2 * o.releaseNow ≤ o.release2010) && o.supportsResearch &&
    !o.capacityIncreasedOrNew

/-- Annex III Part I(e): from 1 January 2028 no methylate production is allowed. -/
theorem methylate_ends_2028 (o : MethylateOperation) :
    methylateAllowed ⟨2028, 1, 1⟩ o = false := by
  have hp : processProhibited ⟨2028, 1, 1⟩ (.electrode .methylateEthylate) = true := by decide
  simp [methylateAllowed, hp]

/-! ## New products and processes (Art. 8) -/

/-- Art. 8(1): the facts of a mercury-added product to be manufactured or placed on the
    market. -/
structure NewProductCase where
  /-- Art. 8(1): the product was being manufactured prior to 1 January 2018. -/
  manufacturedBefore2018 : Bool
  /-- Art. 8(6): an implementing decision authorises the product. -/
  authorised : Bool := false
  /-- Art. 8(1): the product is allowed under Directive 2011/65/EU (RoHS). -/
  allowedUnderRoHS : Bool := false
  /-- Art. 8(1)(a): equipment necessary for the essential interests of security. -/
  securityEquipment : Bool := false
  /-- Art. 8(1)(b): equipment designed to be sent into space. -/
  spaceEquipment : Bool := false
  /-- Art. 8(1)(c): redesign of a product manufactured before 2018, with the mercury content
      of the old and of the new design. -/
  redesign : Option (Nat × Nat) := none
  deriving Repr

/-- Art. 8(1)(c): a redesign qualifies only if it leads to less mercury. -/
def lessMercuryRedesign : Option (Nat × Nat) → Bool
  | some (old, new) => new < old
  | none => false

/-- Art. 8(1): manufacturing or placing on the market is prohibited. -/
def newProductProhibited (c : NewProductCase) : Bool :=
  !c.manufacturedBefore2018 && !c.authorised && !c.allowedUnderRoHS && !c.securityEquipment &&
    !c.spaceEquipment && !lessMercuryRedesign c.redesign

/-- Art. 8(1): products manufactured before 1 January 2018 are never caught. -/
theorem existing_product_free (c : NewProductCase) (h : c.manufacturedBefore2018 = true) :
    newProductProhibited c = false := by
  simp [newProductProhibited, h]

/-- Art. 8(1)(c): a redesign adding mercury does not escape the prohibition. -/
theorem redesign_more_mercury :
    newProductProhibited { manufacturedBefore2018 := false, redesign := some (10, 12) } = true := by
  decide

/-- Art. 8(2): use of a new manufacturing process is prohibited unless authorised, except for
    processes manufacturing or using only mercury-added products not caught by Art. 8(1). -/
def newProcessProhibited (usedBefore2018 authorised onlyExistingProducts : Bool) : Bool :=
  !usedBefore2018 && !authorised && !onlyExistingProducts

/-- Art. 8(3) and (6): the three criteria for authorising a new product or process. -/
def authorisationCriteria (significantBenefits noSignificantRisks noAlternative : Bool) : Bool :=
  significantBenefits && noSignificantRisks && noAlternative

/-- Art. 8(7): the Commission inventory was due by 30 June 2018. -/
def inventoryDeadline : Date := ⟨2018, 6, 30⟩

/-! ## Artisanal and small-scale gold mining (Art. 9 and Annex IV) -/

/-- Art. 9(1): gold mining and processing using mercury amalgamation is prohibited. -/
def goldMiningProhibited (artisanalOrSmallScale usesAmalgamation : Bool) : Bool :=
  artisanalOrSmallScale && usesAmalgamation

/-- Art. 9(2): a national plan is required where there are more than isolated cases of
    non-compliance. -/
def nationalPlanRequired (moreThanIsolatedCases : Bool) : Bool := moreThanIsolatedCases

/-- Annex IV: the eleven elements of the national plan, points (a) to (k). -/
inductive PlanElement where
  | objectives | eliminationActions | formalisation | baseline | emissionStrategies
  | tradeStrategies | stakeholders | publicHealth | vulnerablePopulations | information
  | schedule
  deriving DecidableEq, Repr

/-- Annex IV: the list of required elements. -/
def requiredElements : List PlanElement :=
  [.objectives, .eliminationActions, .formalisation, .baseline, .emissionStrategies,
   .tradeStrategies, .stakeholders, .publicHealth, .vulnerablePopulations, .information,
   .schedule]

/-- Annex IV: a plan is complete if it contains every element. -/
def planComplete (plan : List PlanElement) : Bool :=
  requiredElements.all (fun e => plan.contains e)

/-- Annex IV: the plan has eleven elements, points (a) to (k). -/
theorem requiredElements_length : requiredElements.length = 11 := rfl

/-- Annex IV: a plan without a schedule (point (k)) is incomplete. -/
theorem plan_needs_schedule : planComplete (requiredElements.dropLast) = false := by decide

/-! ## Dental amalgam (Art. 10 as amended by Regulation (EU) 2024/1849) -/

/-- Art. 10(1): pre-dosed encapsulated form only, from 1 January 2019. -/
def encapsulatedOnlyFrom : Date := ⟨2019, 1, 1⟩
/-- Art. 10(2): protection of vulnerable patients from 1 July 2018. -/
def vulnerableFrom : Date := ⟨2018, 7, 1⟩
/-- Art. 10(2a) first subparagraph: general phase-out from 1 January 2025. -/
def phaseOutFrom : Date := ⟨2025, 1, 1⟩
/-- Art. 10(2a) second subparagraph: the derogation runs until 30 June 2026. -/
def derogationUntil : Date := ⟨2026, 6, 30⟩
/-- Art. 10(2a) second subparagraph: reasoned explanations notified by 31 August 2024. -/
def derogationNotificationDeadline : Date := ⟨2024, 8, 31⟩
/-- Art. 10(7) first subparagraph: export ban from 1 January 2025. -/
def amalgamExportBanFrom : Date := ⟨2025, 1, 1⟩
/-- Art. 10(7) second subparagraph: import and manufacturing ban from 1 July 2026. -/
def amalgamImportBanFrom : Date := ⟨2026, 7, 1⟩

/-- Art. 10(2): the patient's relevant characteristics. -/
structure Patient where
  /-- Treatment of deciduous teeth. -/
  deciduousTooth : Bool := false
  /-- Age in completed years. -/
  ageYears : Nat
  /-- Pregnant or breastfeeding. -/
  pregnantOrBreastfeeding : Bool := false
  deriving Repr

/-- Art. 10(2): deciduous teeth, children under 15, pregnant or breastfeeding women. -/
def Patient.vulnerable (p : Patient) : Bool :=
  p.deciduousTooth || p.ageYears < 15 || p.pregnantOrBreastfeeding

/-- Art. 10(2a) second subparagraph: the national situation of the Member State. -/
structure NationalSituation where
  /-- Dental amalgam is the only publicly reimbursed material for patients not eligible for
      other reimbursed filling materials. -/
  onlyReimbursedMaterial : Bool := false
  /-- The reimbursement rate under national law, in basis points. -/
  reimbursementBp : Nat := 0
  /-- Persons with low income are socioeconomically disproportionately affected. -/
  lowIncomeAffected : Bool := false
  deriving Repr

/-- Art. 10(2a) second subparagraph: the conditions of the derogation (90 % = 9 000 bp). -/
def derogationConditions (n : NationalSituation) : Bool :=
  n.onlyReimbursedMaterial && n.reimbursementBp ≥ 9000 && n.lowIncomeAffected

/-- Art. 10(2a) second subparagraph: reasoned explanations notified in time. -/
def notifiedInTime (notified : Date) : Bool := decide (notified ≤ derogationNotificationDeadline)

/-- Art. 10: the facts of a dental treatment with amalgam. -/
structure DentalTreatment where
  /-- Date of the treatment. -/
  date : Date
  /-- The patient. -/
  patient : Patient
  /-- Deemed strictly necessary by the dental practitioner based on the specific medical needs
      of the patient (Art. 10(2), (2a)). -/
  strictlyNecessary : Bool := false
  /-- Art. 10(1): pre-dosed encapsulated form (rather than bulk mercury). -/
  encapsulated : Bool := true
  /-- Art. 10(2a): the Member State where the treatment takes place. -/
  national : NationalSituation := {}
  deriving Repr

/-- Art. 10(1), (2) and (2a): whether the use of dental amalgam is allowed. -/
def amalgamUseAllowed (t : DentalTreatment) : Bool :=
  let encapsulationOk := decide (t.date < encapsulatedOnlyFrom) || t.encapsulated
  let vulnerableOk :=
    decide (t.date < vulnerableFrom) || !t.patient.vulnerable || t.strictlyNecessary
  let generalOk := decide (t.date < phaseOutFrom) || t.strictlyNecessary ||
    (derogationConditions t.national && decide (t.date ≤ derogationUntil))
  encapsulationOk && vulnerableOk && generalOk

/-- Art. 10(2a): from 1 July 2026 dental amalgam may only be used where strictly necessary. -/
theorem after_derogation_strictly_necessary (t : DentalTreatment)
    (hd : amalgamExportBanFrom ≤ t.date ∧ amalgamImportBanFrom ≤ t.date)
    (ha : amalgamUseAllowed t = true) : t.strictlyNecessary = true := by
  have h1 : ¬ t.date < phaseOutFrom := by
    intro h
    have : amalgamExportBanFrom.toDays < phaseOutFrom.toDays := Nat.lt_of_le_of_lt hd.1 h
    exact absurd this (by decide)
  have h2 : ¬ t.date ≤ derogationUntil := by
    intro h
    have : amalgamImportBanFrom.toDays ≤ derogationUntil.toDays := Nat.le_trans hd.2 h
    exact absurd this (by decide)
  simp only [amalgamUseAllowed, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at ha
  rcases ha with ⟨_, hg⟩
  rcases hg with (h | h) | ⟨_, h⟩
  · exact absurd h h1
  · exact h
  · exact absurd h h2

/-- Art. 10(1): from 1 January 2019 bulk mercury is never allowed. -/
theorem bulk_prohibited (t : DentalTreatment) (hd : encapsulatedOnlyFrom ≤ t.date)
    (hb : t.encapsulated = false) : amalgamUseAllowed t = false := by
  have h1 : ¬ t.date < encapsulatedOnlyFrom := fun h => absurd (Nat.lt_of_lt_of_le h hd)
    (Nat.lt_irrefl _)
  simp [amalgamUseAllowed, hb, h1]

/-- Art. 10(2) and (2a): an encapsulated filling deemed strictly necessary is always allowed. -/
theorem strictly_necessary_allowed (t : DentalTreatment) (hs : t.strictlyNecessary = true)
    (he : t.encapsulated = true) : amalgamUseAllowed t = true := by
  simp [amalgamUseAllowed, hs, he]

/-- Art. 10(2a) second subparagraph: a Member State meeting the derogation conditions (100 %
    reimbursement of amalgam only, low-income persons affected). -/
def derogationState : NationalSituation :=
  { onlyReimbursedMaterial := true, reimbursementBp := 10000, lowIncomeAffected := true }

/-- Art. 10(2): a ten-year-old treated on 1 June 2025 in a derogation State, filling not deemed
    strictly necessary. -/
def childIn2025 : DentalTreatment :=
  { date := ⟨2025, 6, 1⟩, patient := { ageYears := 10 }, national := derogationState }

/-- Art. 10(2a) second subparagraph: the national derogation does not lift Art. 10(2) for a
    child under 15. -/
theorem derogation_not_for_children :
    amalgamUseAllowed childIn2025 = false := by
  decide

/-- Art. 10(7): activities in dental amalgam. -/
inductive AmalgamActivity where
  | export | import | manufacture
  deriving DecidableEq, Repr

/-- Art. 10(7): whether an export, import or manufacture of dental amalgam is prohibited; the
    specific medical needs derogation (third subparagraph) covers import and manufacturing
    only. -/
def amalgamTradeProhibited (d : Date) (a : AmalgamActivity) (specificMedicalNeeds : Bool) :
    Bool :=
  match a with
  | .export => decide (amalgamExportBanFrom ≤ d)
  | _ => decide (amalgamImportBanFrom ≤ d) && !specificMedicalNeeds

/-- Art. 10(7): the export ban has no medical-needs derogation. -/
theorem export_no_medical_derogation (d : Date) (h : amalgamExportBanFrom ≤ d) (m : Bool) :
    amalgamTradeProhibited d .export m = true := by
  simp [amalgamTradeProhibited, h]

/-- Art. 10(7): the export ban precedes the import and manufacturing ban. -/
theorem export_ban_first : amalgamExportBanFrom < amalgamImportBanFrom := by decide

/-- Art. 10(7) and (2a): the import ban starts the day after the national derogation ends. -/
theorem import_ban_after_derogation :
    amalgamImportBanFrom.toDays = derogationUntil.toDays + 1 := by decide

/-- Art. 10(4): an amalgam separator. -/
structure Separator where
  /-- Date the separator was put into service. -/
  inService : Date
  /-- Retention level of amalgam particles, in basis points. -/
  retentionBp : Nat
  deriving Repr

/-- Art. 10(4): whether a dental facility using amalgam complies on date `d`: a separator from
    1 January 2019; 95 % retention for separators put into service from 1 January 2018, and for
    all separators from 1 January 2021. -/
def separatorCompliant (d : Date) (s : Option Separator) : Bool :=
  if d < ⟨2019, 1, 1⟩ then true
  else match s with
    | none => false
    | some sep =>
      if decide ((⟨2018, 1, 1⟩ : Date) ≤ sep.inService) || decide ((⟨2021, 1, 1⟩ : Date) ≤ d)
      then sep.retentionBp ≥ 9500 else true

/-- Art. 18(1a): importers and manufacturers report the dental amalgam of year `y` by 31 May of
    the following year. -/
def amalgamReportDeadline (y : Nat) : Date := ⟨y + 1, 5, 31⟩

/-! ## Mercury waste (Arts. 11 to 14) -/

/-- Art. 11: sources of mercury. -/
inductive Source where
  /-- Art. 11(a): the chlor-alkali industry. -/
  | chlorAlkali
  /-- Art. 11(b): the cleaning of natural gas. -/
  | naturalGas
  /-- Art. 11(c): non-ferrous mining and smelting operations. -/
  | nonFerrous
  /-- Art. 11(d): extraction from cinnabar ore in the Union. -/
  | cinnabar
  /-- Any other source. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 11: mercury from the large sources is waste, to be disposed of without reclamation. -/
def Source.isLarge : Source → Bool
  | .other => false
  | _ => true

/-- Art. 11 last sentence: reclamation of mercury from a large source is not allowed. -/
def reclamationAllowed (s : Source) : Bool := !s.isLarge

/-- Art. 12(1): the reporting duty covers the sectors of Art. 11(a) to (c), not cinnabar
    extraction. -/
def Source.reports : Source → Bool
  | .chlorAlkali | .naturalGas | .nonFerrous => true
  | _ => false

/-- Art. 12(1): every reporting sector is a large source. -/
theorem reports_isLarge (s : Source) (h : s.reports = true) : s.isLarge = true := by
  cases s <;> simp_all [Source.reports, Source.isLarge]

/-- Art. 12(1): the report for year `y` is due by 31 May of year `y`. -/
def largeSourceReportDeadline (y : Nat) : Date := ⟨y, 5, 31⟩

/-- Helper for Art. 12(3): the later of two dates. -/
def later (a b : Date) : Date := if a ≤ b then b else a

/-- Art. 12(3): day number from which the reporting duty of a chlor-alkali operator ends: one
    year after all mercury cells are decommissioned and all mercury handed over (period
    computed under Regulation No 1182/71). -/
def chlorAlkaliReportingEnds (decommissioned handedOver : Date) : Nat :=
  Reg1182_71.Period.lastDay (later decommissioned handedOver) (.years 1)

/-- Art. 13(1) second subparagraph (as replaced by Delegated Regulation 2022/2526): temporary
    storage in liquid form ceases to be allowed as from 1 January 2026. -/
def liquidStorageEnds : Date := ⟨2026, 1, 1⟩

/-- Art. 13(1): temporary storage of mercury waste in liquid form is allowed on date `d` only
    before 1 January 2026, in dedicated above-ground facilities meeting the requirements of
    Annexes I to III to Directive 1999/31/EC. -/
def liquidTemporaryStorageAllowed (d : Date) (landfillRequirements dedicatedAboveGround : Bool) :
    Bool :=
  decide (d < liquidStorageEnds) && landfillRequirements && dedicatedAboveGround

/-- Art. 13(1): no temporary liquid storage from 1 January 2026. -/
theorem no_liquid_storage_2026 (d : Date) (h : liquidStorageEnds ≤ d) (a b : Bool) :
    liquidTemporaryStorageAllowed d a b = false := by
  have : ¬ d < liquidStorageEnds := fun h' => absurd (Nat.lt_of_lt_of_le h' h) (Nat.lt_irrefl _)
  simp [liquidTemporaryStorageAllowed, this]

/-- Art. 13(3) second subparagraph: permanent storage facilities. -/
inductive Facility where
  /-- Point (a): salt mine adapted for permanent storage of converted mercury waste. -/
  | saltMine
  /-- Point (a): deep underground hard rock formation. -/
  | hardRock
  /-- Point (b): dedicated above-ground facility. -/
  | aboveGround
  /-- Any other facility. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 13(3): the facts of a permanent disposal. -/
structure PermanentDisposal where
  /-- First subparagraph: the waste underwent conversion. -/
  converted : Bool
  /-- First subparagraph: the waste underwent solidification. -/
  solidified : Bool
  /-- Second subparagraph: the facility. -/
  facility : Facility
  /-- Points (a), (b): a level of safety and confinement equivalent to or higher than that of
      salt mines. -/
  equivalentSafety : Bool
  /-- Second subparagraph: licensed for disposal of hazardous waste. -/
  licensedHazardous : Bool
  /-- Third subparagraph: stored separately in a sealed chamber, Directive 1999/31/EC
      requirements complied with. -/
  separateSealed : Bool
  deriving Repr

/-- Art. 13(3): whether a permanent disposal complies. -/
def permanentDisposalCompliant (p : PermanentDisposal) : Bool :=
  p.converted && p.licensedHazardous && p.separateSealed &&
    match p.facility with
    | .saltMine => true
    | .hardRock => p.equivalentSafety
    | .aboveGround => p.solidified && p.equivalentSafety
    | .other => false

/-- Art. 13(3): mercury waste must be converted before permanent disposal. -/
theorem disposal_needs_conversion (p : PermanentDisposal) (h : p.converted = false) :
    permanentDisposalCompliant p = false := by
  simp [permanentDisposalCompliant, h]

/-- Art. 13(3): above-ground permanent storage requires solidification. -/
theorem aboveGround_needs_solidification (p : PermanentDisposal)
    (hf : p.facility = .aboveGround) (hs : p.solidified = false) :
    permanentDisposalCompliant p = false := by
  simp [permanentDisposalCompliant, hf, hs]

/-- Art. 14(4): registers for year `y` are transmitted by 31 January of year `y + 1`. -/
def registerDeadline (y : Nat) : Date := ⟨y + 1, 1, 31⟩

/-! ## Penalties, reports, review, delegation (Arts. 16, 18, 19, 21) -/

/-- Art. 16: penalties must be effective, proportionate and dissuasive. -/
def penaltiesAdequate (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-- Art. 18(1): first Member State report by 1 January 2020. -/
def firstReportDeadline : Date := ⟨2020, 1, 1⟩

/-- Art. 18(1)(d): a site is listed if more than 50 metric tonnes (kg) are located there. -/
def siteListed (kg : Nat) : Bool := kg > 50000

/-- Art. 18(1)(e): a source is listed if it supplies more than 10 metric tonnes per year. -/
def sourceListed (kgPerYear : Nat) : Bool := kgPerYear > 10000

/-- Art. 19(1): first Commission report by 30 June 2020. -/
def firstReviewDeadline : Date := ⟨2020, 6, 30⟩

/-- Art. 19(2) and (2a): implementation and dental amalgam review reports by
    31 December 2029. -/
def reviewDeadline2029 : Date := ⟨2029, 12, 31⟩

/-- Art. 19: the reports are in order. -/
theorem review_order : firstReviewDeadline < reviewDeadline2029 := by decide

/-- Art. 21(2): end of the `k`-th five-year delegation period (k = 0 for the first, ending on
    13 June 2022), from 13 June 2017 with tacit extensions. -/
def delegationPeriodEnd (k : Nat) : Date := ⟨2017 + 5 * (k + 1), 6, 13⟩

/-- Art. 21(2): the Commission reports nine months before the end of each period
    (13 September of the preceding year). -/
def delegationReportDeadline (k : Nat) : Date := ⟨2017 + 5 * (k + 1) - 1, 9, 13⟩

/-- Art. 21(2): the first report was due on 13 September 2021, nine months before
    13 June 2022. -/
theorem first_delegation_report :
    delegationReportDeadline 0 = ⟨2021, 9, 13⟩ ∧ (delegationReportDeadline 0).addMonths 9 =
      delegationPeriodEnd 0 := by
  decide

/-- Art. 21(6): day number on which the objection period ends: two months from notification,
    or four if extended (Regulation No 1182/71, Art. 3(4) applied). -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  Reg1182_71.periodEnd hol notified (.months (if extended then 4 else 2))

end EuLaw.Chemicals.Mercury
