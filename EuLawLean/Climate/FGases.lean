import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2024/573: fluorinated greenhouse gases (F-gas Regulation)

Regulation (EU) 2024/573 of the European Parliament and of the Council of 7 February 2024 on
fluorinated greenhouse gases, amending Directive (EU) 2019/1937 and repealing Regulation (EU)
No 517/2014 (OJ L, 2024/573, 20.2.2024), ELI http://data.europa.eu/eli/reg/2024/573/oj.

Version used: consolidated text 02024R0573-20240220 (the original text). CELLAR records no
amending act and no corrigendum; the consolidated text nevertheless carries a corrigendum marker
(C1) on Annex IV, point 7(d), whose wording is used here as printed.

## Checked figures and rules

* Art. 2(a), Art. 3(1) to (4): the gases of Annexes I to III, alone or in mixtures; GWP is the
  100-year value of the Annexes or, for mixtures, the Annex VI weighted average; a tonne of CO2
  equivalent is the weight in tonnes times the GWP; HFCs are Annex I, Section 1 substances and
  mixtures containing any of them.
* Annex I: Section 1 (19 HFCs, GWP from the Fourth Assessment Report, e.g. HFC-134a 1 430,
  HFC-32 675, HFC-125 3 500, HFC-23 14 800), Section 2 (9 PFCs), Section 3 (SF6 24 300 and
  heptafluoroisobutyronitrile 2 750). Annex II: Section 1 (10 unsaturated HFCs and HCFCs, e.g.
  HFC-1234yf 0,501), Section 2 (4 anaesthetics, desflurane 2 590), Section 3 (NF3 17 400,
  sulfuryl fluoride 4 630). Annex III: 44 ethers, ketones, alcohols and other compounds.
* Annex VI: the GWP of a mixture is the sum of weight fractions times GWP, including
  non-fluorinated substances (19 listed, others 0); worked example 60 % dimethyl ether, 10 %
  HFC-152a, 30 % isobutane: 13,0.
* Art. 4(5): after a repair, a leak check by a certified person at the earliest after 24 hours of
  operating time and not later than 1 month after the repair; immediately for mobile equipment of
  Art. 5(3)(a) to (c).
* Art. 5(1): leak checks for 5 tonnes CO2e or more of Annex I gases or 1 kg or more of Annex II,
  Section 1 gases, not in foams; hermetically sealed and labelled equipment below 10 tonnes or
  2 kg is exempt, in residential buildings below 3 kg; electrical switchgear is exempt if its
  tested leakage rate is below 0,1 % per year and labelled, or it has a pressure or density
  monitoring device, or it contains less than 6 kg of Annex I gases. Art. 5(2), (3): six
  stationary and three mobile equipment types. Art. 5(3), (4): certified persons, or a training
  attestation for mobile equipment of point (c). Art. 5(5): not for mobile equipment of points (b)
  and (c) until 12 March 2027. Art. 5(6): every 12, 6 or 3 months below 50, from 50 and from
  500 tonnes CO2e (10 and 100 kg for Annex II, Section 1); doubled with a leakage detection
  system. Art. 5(7): fire protection and mobile air conditioning inspection regimes.
* Art. 6: leakage detection systems for stationary equipment of Art. 5(2)(a) to (d) from
  500 tonnes or 100 kg, for points (e) and (f) from 500 tonnes if installed from 1 January 2017;
  checks every 12 months, every 6 years for switchgear.
* Art. 7(1), (2): records per piece of equipment, points (a) to (g), kept for at least 5 years
  unless stored in a national database.
* Art. 11(1), (2) and Annex IV: placing on the market prohibitions from the dates in Annex IV
  (21 points, 4 July 2006 to 1 January 2035), with the military exemption and the ecodesign
  life-cycle exception.
* Art. 12(3), (14), (16), Art. 37(2), Art. 38: label contents, the quota exemption indication,
  advertising for GWP of 150 or more; Art. 12 applies from 1 January 2025, Art. 12 of
  Regulation 517/2014 until 31 December 2024.
* Art. 13(3) to (5): servicing bans at GWP 2 500 (refrigeration: 40 tonnes CO2e charge, all
  equipment from 1 January 2025; air conditioning and heat pumps from 1 January 2026) and GWP 750
  (stationary refrigeration other than chillers from 1 January 2032), with the reclaimed and
  recycled windows until 1 January 2030 and 1 January 2032. Art. 13(7): SF6 for switchgear from
  1 January 2035. Art. 13(8): desflurane from 1 January 2026. Art. 13(9) to (15): switchgear put
  into operation from 2026, 2028, 2030 and 2032 by voltage and short-circuit current, with the
  procurement derogations and the order placed before 11 March 2024.
* Art. 14(3) and Annex V: production rights of 60 %, 30 %, 20 % and 15 % of 2011-2013 average
  production.
* Art. 16(1), (2), (4): quota requirement and its exempt uses. Art. 17(5): EUR 3 per tonne CO2e;
  unpaid quota redistributed until 31 December 2027, cancelled from 1 January 2028. Art. 17(7):
  heat pump top-up of up to 4 410 247 (2025-2026) and 1 425 536 (2027-2029) tonnes per year.
* Annex VII: maximum quantities from 42 874 410 tonnes (2025-2026) down to 4 200 133
  (2048-2049) and 0 from 2050; 2015 base value 176 700 479 tonnes; values rounded to the nearest
  tonne. Annex VIII: quota of 89 % of the reference value times the maximum quantity over the
  base value; metered dose inhaler quota at the reference value, times 0,85 from 2027, times the
  maximum quantity over the 2025 maximum from 2030; proportional reduction if the maximum is
  exceeded; the reserve shared equally among declarants.
* Art. 19(6): the pre-charged equipment rules do not apply below 10 tonnes CO2e a year.
* Art. 22(3): export ban from 12 March 2025 for foams, technical aerosols and stationary
  refrigeration, air conditioning and heat pumps of Annex IV with GWP of 1 000 or more, unless
  they may be placed on the Union market.
* Art. 26(1), (4), (8): reporting thresholds (HFCs, or more than 1 tonne or 100 tonnes CO2e of
  other gases; 10 tonnes HFCs or 100 tonnes others in products) by 31 March; independent audit
  from 1 000 tonnes by 30 April.
* Art. 31(1), (4), (5): penalty rules notified before 1 January 2026; maximum administrative
  fine of at least five times the market value, eight times for repetition within five years;
  quota reduced by 200 % of an excess, carried forward until deducted.
* Art. 37(1), (4): Regulation 517/2014 repealed; its quota remain valid; its Art. 15(2), second
  subparagraph, point (f) exemption until 31 December 2024. Art. 38: in force on the twentieth day
  following publication (20 February 2024): 11 March 2024 (matching the dates in Arts. 9 and
  13(14)); Art. 20(2), (3) and 23(5) from 3 March 2025.

Correction to the brief: the placing on the market prohibitions are in Art. 11 with Annex IV;
Art. 13 is the control of use (servicing bans, SF6, desflurane, switchgear). Penalties are in
Art. 31; Art. 33 sets up the Consultation Forum. Leakage detection systems are in Art. 6, record
keeping in Art. 7, the quota in Arts. 16 and 17 with Annexes VII and VIII, labelling in Art. 12
and the repeal in Art. 37. The 5, 50 and 500 tonne thresholds and the phase-out in 2050 match
the text.

## Assumptions

* Units: GWP in thousandths (`gwp` 1 430 000 is 1 430), masses in grams. One tonne of CO2
  equivalent is `10^9` gram-thousandths, so every threshold compares exactly, without rounding.
* HFC-1132 has a GWP of ">1" in Annex II, which is no number: its GWP is `none`, and so is the GWP
  of any mixture containing it. PFC-4-1-14 is given its footnoted 100-year value of 7 370. The
  20-year column, "for information purposes only", is not modelled.
* Annex VI: weights are in basis points; the weighted sum is rounded down to a thousandth of GWP.
  The caller lists only the "emissible components that fulfil broadly the same function"; the
  plus or minus 1 % weight tolerance is not modelled. Unlisted substances count 0.
* Art. 5(1) and (6) for a charge of both Annex I and Annex II, Section 1 gases: the stricter
  reading is used (a check is due if either threshold is met; the hermetic exemption needs both
  quantities below their limits; the frequency band is the higher of the two). The 3 kg residential
  limit counts Annex I and Annex II, Section 1 gases together.
* Art. 5(1), third subparagraph ("by way of derogation from the second subparagraph"): the 3 kg
  residential rule is read as an additional exemption, so labelled hermetic equipment in a home
  is also exempt under the 10 tonne and 2 kg limits (4 kg of R-410A, 8,35 tonnes, is not checked).
  The other reading, that 3 kg replaces those limits in residential buildings, would require
  checks for that unit.
* "Until" a date is exclusive: the rule changes on that date (Art. 5(5), as Art. 8(5) says
  "from 12 March 2027"; Art. 13(3) and (4)).
* Annex IV: domestic and commercial refrigerators are self-contained equipment (point 4);
  multipack systems below 40 kW fall under point 5; one-component foams are foams for point 17(c);
  one input covers "safety requirements" (defined in Art. 3(42) as Union or national law or
  technical standards applied at the location) and the "national safety standards" of the older
  points; rated capacity is in watts.
* Annex VIII: quota are rounded to the nearest tonne (Annex VII, point 3); the proportional
  reduction rounds down so that the maximum quantity is never exceeded; from 2030 the inhaler
  quota uses the Annex VII ratio instead of, not on top of, the factor 0,85.
* Art. 13(11): the procurement outcome is the number of manufacturers offering a compliant
  alternative (at most one in the first two years, none afterwards); Art. 13(12) also requires
  the situation of paragraph 11. Switchgear of 1 kV or less is not "medium voltage" and is outside
  Art. 13(9).
* Art. 31(4): an infringement is repeated "within a five-year period" if it occurs within 60
  months of the previous one.
* Art. 26(1): any quantity of HFCs triggers the report.

Pending proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.Climate.FGases

open EuLaw.Time

/-! ## Units and CO2 equivalent (Art. 3(1), (3)) -/

/-- Helper for Art. 3(3): `t` tonnes of CO2 equivalent in gram-thousandths (grams times GWP in
    thousandths). -/
def tonnes (t : Nat) : Nat := t * 1000000000

/-- Art. 3(3): kilograms of CO2 equivalent of `grams` of a gas with GWP `gwp` (thousandths),
    rounded down. -/
def co2eKg (grams gwp : Nat) : Nat := grams * gwp / 1000000

/-- Art. 3(3): tonnes of CO2 equivalent rounded to the nearest tonne (the rounding of Annex VII,
    point 3). -/
def co2eTonnesRounded (grams gwp : Nat) : Nat := (grams * gwp + 500000000) / 1000000000

/-- Art. 3(3): `grams` of a gas with GWP `gwp` amount to at least `t` tonnes of CO2 equivalent. -/
def atLeastTonnes (grams gwp t : Nat) : Bool := decide (tonnes t ≤ grams * gwp)

/-- Art. 3(3): the exact threshold agrees with the rounded-down kilogram figure. -/
theorem atLeastTonnes_iff (grams gwp t : Nat) :
    atLeastTonnes grams gwp t = true ↔ t * 1000 ≤ co2eKg grams gwp := by
  unfold atLeastTonnes co2eKg tonnes
  rw [decide_eq_true_iff, Nat.le_div_iff_mul_le (by decide)]
  omega

/-- Helper for Arts. 5(5), 13 and 38: `d` is on or after `start`. -/
def onOrAfter (d start : Date) : Bool := decide (start.toDays ≤ d.toDays)

/-! ## Annexes I and II -/

/-- Annexes I to III: the section a listed gas belongs to. -/
inductive AnnexSection where
  /-- Annex I, Section 1: hydrofluorocarbons. -/
  | i1
  /-- Annex I, Section 2: perfluorocarbons. -/
  | i2
  /-- Annex I, Section 3: other (per)fluorinated compounds and fluorinated nitriles. -/
  | i3
  /-- Annex II, Section 1: unsaturated hydro(chloro)fluorocarbons. -/
  | ii1
  /-- Annex II, Section 2: inhalation anaesthetics. -/
  | ii2
  /-- Annex II, Section 3: other fluorinated substances. -/
  | ii3
  /-- Annex III. -/
  | iii
  deriving DecidableEq, Repr

/-- Annexes I and II: the substances listed (Annex III is the list `annexIIITable`). -/
inductive Substance where
  | hfc23 | hfc32 | hfc41 | hfc125 | hfc134 | hfc134a | hfc143 | hfc143a | hfc152 | hfc152a
  | hfc161 | hfc227ea | hfc236cb | hfc236ea | hfc236fa | hfc245ca | hfc245fa | hfc365mfc
  | hfc4310mee
  | pfc14 | pfc116 | pfc218 | pfc3110 | pfc4112 | pfc5114 | pfcC318 | pfc9118 | pfc4114
  | sf6 | heptafluoroisobutyronitrile
  | hcfc1224yd | hfc1132 | hfc1132a | nonafluoroTrifluoromethylPentene | hfc1234yf | hfc1234ze
  | hfc1336mzzE | hfc1336mzzZ | hcfc1233zd | hcfc1233xf
  | sevoflurane | enflurane | isoflurane | desflurane
  | nitrogenTrifluoride | sulfurylFluoride
  deriving DecidableEq, Repr

/-- Annexes I and II: the section of each substance. -/
def Substance.section : Substance → AnnexSection
  | .hfc23 | .hfc32 | .hfc41 | .hfc125 | .hfc134 | .hfc134a | .hfc143 | .hfc143a | .hfc152
  | .hfc152a | .hfc161 | .hfc227ea | .hfc236cb | .hfc236ea | .hfc236fa | .hfc245ca | .hfc245fa
  | .hfc365mfc | .hfc4310mee => .i1
  | .pfc14 | .pfc116 | .pfc218 | .pfc3110 | .pfc4112 | .pfc5114 | .pfcC318 | .pfc9118
  | .pfc4114 => .i2
  | .sf6 | .heptafluoroisobutyronitrile => .i3
  | .hcfc1224yd | .hfc1132 | .hfc1132a | .nonafluoroTrifluoromethylPentene | .hfc1234yf
  | .hfc1234ze | .hfc1336mzzE | .hfc1336mzzZ | .hcfc1233zd | .hcfc1233xf => .ii1
  | .sevoflurane | .enflurane | .isoflurane | .desflurane => .ii2
  | .nitrogenTrifluoride | .sulfurylFluoride => .ii3

/-- Annexes I and II: the 100-year GWP in thousandths; `none` for HFC-1132 (">1"). -/
def Substance.gwp : Substance → Option Nat
  | .hfc23 => some 14800000
  | .hfc32 => some 675000
  | .hfc41 => some 92000
  | .hfc125 => some 3500000
  | .hfc134 => some 1100000
  | .hfc134a => some 1430000
  | .hfc143 => some 353000
  | .hfc143a => some 4470000
  | .hfc152 => some 53000
  | .hfc152a => some 124000
  | .hfc161 => some 12000
  | .hfc227ea => some 3220000
  | .hfc236cb => some 1340000
  | .hfc236ea => some 1370000
  | .hfc236fa => some 9810000
  | .hfc245ca => some 693000
  | .hfc245fa => some 1030000
  | .hfc365mfc => some 794000
  | .hfc4310mee => some 1640000
  | .pfc14 => some 7380000
  | .pfc116 => some 12400000
  | .pfc218 => some 9290000
  | .pfc3110 => some 10000000
  | .pfc4112 => some 9220000
  | .pfc5114 => some 8620000
  | .pfcC318 => some 10200000
  | .pfc9118 => some 7480000
  | .pfc4114 => some 7370000
  | .sf6 => some 24300000
  | .heptafluoroisobutyronitrile => some 2750000
  | .hcfc1224yd => some 60
  | .hfc1132 => none
  | .hfc1132a => some 52
  | .nonafluoroTrifluoromethylPentene => some 1000
  | .hfc1234yf => some 501
  | .hfc1234ze => some 1370
  | .hfc1336mzzE => some 17900
  | .hfc1336mzzZ => some 2080
  | .hcfc1233zd => some 3880
  | .hcfc1233xf => some 1000
  | .sevoflurane => some 195000
  | .enflurane => some 654000
  | .isoflurane => some 539000
  | .desflurane => some 2590000
  | .nitrogenTrifluoride => some 17400000
  | .sulfurylFluoride => some 4630000

/-- Annexes I and II: every listed substance, in the order of the Annexes. -/
def Substance.all : List Substance :=
  [.hfc23, .hfc32, .hfc41, .hfc125, .hfc134, .hfc134a, .hfc143, .hfc143a, .hfc152, .hfc152a,
   .hfc161, .hfc227ea, .hfc236cb, .hfc236ea, .hfc236fa, .hfc245ca, .hfc245fa, .hfc365mfc,
   .hfc4310mee, .pfc14, .pfc116, .pfc218, .pfc3110, .pfc4112, .pfc5114, .pfcC318, .pfc9118,
   .pfc4114, .sf6, .heptafluoroisobutyronitrile, .hcfc1224yd, .hfc1132, .hfc1132a,
   .nonafluoroTrifluoromethylPentene, .hfc1234yf, .hfc1234ze, .hfc1336mzzE, .hfc1336mzzZ,
   .hcfc1233zd, .hcfc1233xf, .sevoflurane, .enflurane, .isoflurane, .desflurane,
   .nitrogenTrifluoride, .sulfurylFluoride]

/-- Annex III: industrial designation or name, and 100-year GWP in thousandths. -/
def annexIIITable : List (String × Nat) :=
  [("HFE-125", 14300000), ("HFE-134 (HG-00)", 6630000), ("HFE-143a", 616000),
   ("HFE-245cb2", 747000), ("HFE-245fa2", 878000), ("HFE-254cb2", 328000),
   ("HFE-347 mcc3 (HFE-7000)", 576000), ("HFE-347pcf2", 980000), ("HFE-356pcc3", 277000),
   ("HFE-449s1 (HFE-7100)", 460000), ("HFE-569sf2 (HFE-7200)", 60700), ("HFE-7300", 405000),
   ("n-HFE-7100", 544000), ("i-HFE-7100", 437000), ("i-HFE-7200", 34300),
   ("HFE-43-10pcccl24 (H-Galden 1040x) HG-11", 3220000), ("HFE-236cal2 (HG-10)", 6060000),
   ("HFE-338pccl3 (HG-01)", 3320000), ("HFE-347mmyl", 392000),
   ("2,2,3,3,3-pentafluoropropan-1-ol", 34300), ("1,1,1,3,3,3-Hexafluoropropan-2-ol", 206000),
   ("HFE-227ea", 7520000), ("HFE-236fa", 1100000), ("HFE-245fal", 934000),
   ("HFE 263mf", 2060), ("HFE-329 mcc2", 3770000), ("HFE-338 mcf2", 1040000),
   ("HFE-338mmzl", 3040000), ("HFE-347 mcf2", 963000), ("HFE-356 mec3", 264000),
   ("HFE-356mmz1", 8130), ("HFE-356pcf2", 831000), ("HFE-356pcf3", 484000),
   ("HFE 365 mcf3", 1600), ("HFE-374pc2", 12500),
   ("2,2,3,3,4,4,5,5-octafluorocyclopentan-1-ol", 13600),
   ("1,1,1,3,4,4,4-Heptafluoro-3-(trifluoromethyl)butan-2-one", 290),
   ("perfluoropolymethylisopropyl-ether (PFPMIE)", 10300000),
   ("Perfluoro(2-methyl-3-pentanone)", 114),
   ("trifluoromethylsulphurpentafluoride", 18500000), ("Perfluorocyclopropane", 9200000),
   ("perfluorotributylamine (PFTBA, FC43)", 8490000), ("perfluoro-N-methylmorpholine", 8800000),
   ("Perfluorotripropylamine", 9030000)]

/-- Annex VI: the non-fluorinated substances whose GWP is used for mixtures. -/
inductive NonFluorinated where
  | methane | nitrousOxide | dimethylEther | methyleneChloride | methylChloride | chloroform
  | ethane | propane | butane | isobutane | pentane | isopentane | diethylEther | methylFormate
  | hydrogen | ammonia | ethylene | propene | cyclopentane
  deriving DecidableEq, Repr

/-- Annex VI: GWP of the non-fluorinated substances, in thousandths. -/
def NonFluorinated.gwp : NonFluorinated → Nat
  | .methane => 27900
  | .nitrousOxide => 273000
  | .dimethylEther => 1000
  | .methyleneChloride => 11200
  | .methylChloride => 5540
  | .chloroform => 20600
  | .ethane => 437
  | .propane => 20
  | .butane => 6
  | .isobutane => 0
  | .pentane => 0
  | .isopentane => 0
  | .diethylEther => 4000
  | .methylFormate => 11000
  | .hydrogen => 6000
  | .ammonia => 0
  | .ethylene => 4000
  | .propene => 0
  | .cyclopentane => 0

/-! ## Mixtures (Art. 3(2), (4), Annex VI) -/

/-- Annex VI: a component of a mixture. -/
inductive Component where
  /-- A substance of Annex I or II. -/
  | listed (s : Substance)
  /-- A substance of Annex III, by its name in `annexIIITable`. -/
  | annexIII (name : String)
  /-- A non-fluorinated substance listed in Annex VI. -/
  | nonFluorinated (s : NonFluorinated)
  /-- Any other substance: "a default value of 0 applies". -/
  | unlisted
  deriving DecidableEq, Repr

/-- Annexes I to III: the section of a component, if it is a listed fluorinated gas. -/
def Component.section : Component → Option AnnexSection
  | .listed s => some s.section
  | .annexIII n => if annexIIITable.any (·.1 == n) then some .iii else none
  | _ => none

/-- Annexes I, II, III and VI: the GWP of a component in thousandths. -/
def Component.gwp : Component → Option Nat
  | .listed s => s.gwp
  | .annexIII n => (annexIIITable.find? (·.1 == n)).map (·.2)
  | .nonFluorinated s => some s.gwp
  | .unlisted => some 0

/-- Annex VI: a mixture, as components with their weight in basis points. -/
abbrev Mixture := List (Component × Nat)

/-- Helper for Annex VI: the sum of weights (basis points) times GWP (thousandths). -/
def weightedSum : Mixture → Option Nat
  | [] => some 0
  | (c, w) :: rest =>
    match c.gwp, weightedSum rest with
    | some g, some s => some (w * g + s)
    | _, _ => none

/-- Annex VI: the GWP of a mixture in thousandths, rounded down. -/
def mixtureGwp (m : Mixture) : Option Nat := (weightedSum m).map (· / 10000)

/-- Annex VI: the weights add up to 100 %. -/
def Mixture.wellFormed (m : Mixture) : Bool := (m.map (·.2)).sum == 10000

/-- Art. 3(2): a mixture contains a component of the given annex section. -/
def Mixture.has (m : Mixture) (p : AnnexSection → Bool) : Bool :=
  m.any fun x => decide (0 < x.2) && (x.1.section.map p).getD false

/-- Art. 3(4): a mixture containing any Annex I, Section 1 substance is an HFC. -/
def Mixture.isHFC (m : Mixture) : Bool := m.has (· == .i1)

/-- Annex VI: a mixture with an Annex I or II component of unknown GWP has no GWP. -/
theorem mixtureGwp_hfc1132 (w : Nat) (rest : Mixture) :
    mixtureGwp ((.listed .hfc1132, w) :: rest) = none := by
  simp [mixtureGwp, weightedSum, Component.gwp, Substance.gwp]

/-! ## Art. 5: leak checks -/

/-- Art. 5(2): stationary equipment subject to leak checks. -/
inductive Stationary where
  | refrigeration | airConditioning | heatPump | fireProtection | organicRankine | switchgear
  deriving DecidableEq, Repr

/-- Art. 5(3): mobile equipment subject to leak checks. -/
inductive Mobile where
  /-- Point (a): refrigeration units of refrigerated trucks and trailers. -/
  | truckTrailer
  /-- Point (b): refrigeration units of light-duty vehicles, intermodal containers, wagons. -/
  | lightDutyContainerWagon
  /-- Point (c): air conditioning and heat pumps in heavy duty vehicles, vans, machinery,
      trains, metros, trams and aircraft. -/
  | vehicleAirCon
  deriving DecidableEq, Repr

/-- Art. 5(2), (3): the equipment type. -/
inductive EquipmentType where
  | stationary (k : Stationary)
  | mobile (k : Mobile)
  | other
  deriving DecidableEq, Repr

/-- Art. 5 and 6: a piece of equipment and its charge. -/
structure Equipment where
  type : EquipmentType
  /-- Grams of Annex I gases. -/
  annexIGrams : Nat := 0
  /-- GWP of the Annex I charge, in thousandths. -/
  annexIGwp : Nat := 0
  /-- Grams of Annex II, Section 1 gases. -/
  annexIIGrams : Nat := 0
  inFoam : Bool := false
  /-- Hermetically sealed (Art. 3(9)) and labelled as such. -/
  hermeticLabelled : Bool := false
  residential : Bool := false
  /-- Switchgear with a tested leakage rate below 0,1 % per year, labelled. -/
  switchgearLowLeakage : Bool := false
  /-- Switchgear with a pressure or density monitoring device with automatic alert. -/
  switchgearMonitoring : Bool := false
  leakDetection : Bool := false
  installed : Date := ⟨2024, 3, 11⟩
  deriving Repr

/-- Art. 5(1): the Annex I charge in gram-thousandths of CO2 equivalent. -/
def Equipment.co2e (e : Equipment) : Nat := e.annexIGrams * e.annexIGwp

/-- Art. 5(2), (3): the equipment type is listed. -/
def Equipment.listed (e : Equipment) : Bool :=
  match e.type with
  | .other => false
  | _ => true

/-- Art. 5(1), first subparagraph: 5 tonnes CO2e of Annex I gases or 1 kg of Annex II,
    Section 1 gases, not in foams. -/
def Equipment.triggers (e : Equipment) : Bool :=
  !e.inFoam && (decide (tonnes 5 ≤ e.co2e) || decide (1000 ≤ e.annexIIGrams))

/-- Art. 5(1), second subparagraph: hermetically sealed and labelled, below 10 tonnes CO2e and
    below 2 kg of Annex II, Section 1 gases. -/
def Equipment.hermeticExempt (e : Equipment) : Bool :=
  e.hermeticLabelled && decide (e.co2e < tonnes 10) && decide (e.annexIIGrams < 2000)

/-- Art. 5(1), third subparagraph: hermetically sealed and labelled in a residential building,
    below 3 kg. -/
def Equipment.residentialExempt (e : Equipment) : Bool :=
  e.hermeticLabelled && e.residential && decide (e.annexIGrams + e.annexIIGrams < 3000)

/-- Art. 5(1), fourth subparagraph: switchgear exemptions (a) to (c). -/
def Equipment.switchgearExempt (e : Equipment) : Bool :=
  match e.type with
  | .stationary .switchgear =>
    e.switchgearLowLeakage || e.switchgearMonitoring || decide (e.annexIGrams < 6000)
  | _ => false

/-- Art. 5(5): mobile equipment of Art. 5(3)(b) and (c) is not checked before 12 March 2027. -/
def Equipment.deferred (e : Equipment) (d : Date) : Bool :=
  match e.type with
  | .mobile .lightDutyContainerWagon | .mobile .vehicleAirCon => !onOrAfter d ⟨2027, 3, 12⟩
  | _ => false

/-- Art. 5(1), (5): leak checks are required on date `d`. -/
def Equipment.leakCheckRequired (e : Equipment) (d : Date) : Bool :=
  e.listed && e.triggers && !e.hermeticExempt && !e.residentialExempt && !e.switchgearExempt &&
    !e.deferred d

/-- Art. 5(6): frequency band 3 (point (c)), 2 (point (b)) or 1 (point (a)), from grams times
    GWP of Annex I gases and grams of Annex II, Section 1 gases. -/
def tierOf (co2e annexII : Nat) : Nat :=
  if tonnes 500 ≤ co2e ∨ 100000 ≤ annexII then 3
  else if tonnes 50 ≤ co2e ∨ 10000 ≤ annexII then 2
  else 1

/-- Art. 5(6): months between checks without a leakage detection system. -/
def baseInterval (t : Nat) : Nat := if t = 3 then 3 else if t = 2 then 6 else 12

/-- Art. 5(6): the band of a piece of equipment. -/
def Equipment.tier (e : Equipment) : Nat := tierOf e.co2e e.annexIIGrams

/-- Art. 5(6): months between checks, doubled where a leakage detection system is installed. -/
def Equipment.interval (e : Equipment) : Nat :=
  if e.leakDetection then 2 * baseInterval e.tier else baseInterval e.tier

/-- Art. 5(1), (6): the maximum interval between leak checks in months, if checks are due. -/
def Equipment.leakCheckMonths (e : Equipment) (d : Date) : Option Nat :=
  if e.leakCheckRequired d then some e.interval else none

/-- Art. 5(6): more gas never lengthens the interval. -/
theorem baseInterval_antitone {p q p' q' : Nat} (hp : p ≤ p') (hq : q ≤ q') :
    baseInterval (tierOf p' q') ≤ baseInterval (tierOf p q) := by
  unfold baseInterval tierOf tonnes
  repeat' split
  all_goals omega

/-- Art. 5(6): a leakage detection system doubles the interval. -/
theorem interval_lds (e : Equipment) (h : e.leakDetection = true) :
    e.interval = 2 * baseInterval e.tier := by
  simp [Equipment.interval, h]

/-- Art. 5(6): the interval is 3, 6, 12 or 24 months. -/
theorem interval_cases (e : Equipment) :
    e.interval = 3 ∨ e.interval = 6 ∨ e.interval = 12 ∨ e.interval = 24 := by
  unfold Equipment.interval baseInterval
  repeat' split
  all_goals omega

/-- Art. 5(1): a piece of equipment outside the listed types is never checked. -/
theorem other_not_checked (e : Equipment) (h : e.type = .other) (d : Date) :
    e.leakCheckRequired d = false := by
  simp [Equipment.leakCheckRequired, Equipment.listed, h]

/-- Art. 5(3), (4): qualification of the person carrying out the checks. -/
inductive Qualification where
  /-- Certified in accordance with Art. 10. -/
  | certificate
  /-- At least a training attestation under Art. 10(1), second subparagraph. -/
  | trainingAttestation
  /-- Not specified by Art. 5. -/
  | unspecified
  deriving DecidableEq, Repr

/-- Art. 5(3), second subparagraph, and 5(4): who carries out the checks. -/
def checkerQualification : EquipmentType → Qualification
  | .stationary .switchgear => .unspecified
  | .stationary _ => .certificate
  | .mobile .vehicleAirCon => .trainingAttestation
  | .mobile _ => .certificate
  | .other => .unspecified

/-- Art. 5(7): the leak check obligation is deemed fulfilled for fire protection equipment
    inspected under ISO 14520 or EN 15004 as often as Art. 5(6) requires, and for mobile air
    conditioning and heat pumps under a regular inspection regime with leak checks. -/
def deemedFulfilled (t : EquipmentType) (isoOrEnRegime inspectedOftenEnough regularRegime : Bool) :
    Bool :=
  match t with
  | .stationary .fireProtection => isoOrEnRegime && inspectedOftenEnough
  | .mobile .vehicleAirCon => regularRegime
  | _ => false

/-! ## Art. 4(5): check after a repair -/

/-- Art. 4(5): the latest date of the check after a repair: 1 month after the repair. -/
def recheckLatest (repair : Date) : Date := repair.addMonths 1

/-- Art. 4(5): a check after a repair is valid if made after 24 hours of operating time (or
    directly, for mobile equipment of Art. 5(3)(a) to (c)) and within 1 month. -/
def recheckValid (mobile : Bool) (operatingHours : Nat) (repair check : Date) : Bool :=
  (mobile || decide (24 ≤ operatingHours)) && decide (repair.toDays ≤ check.toDays) &&
    decide (check.toDays ≤ (recheckLatest repair).toDays)

/-! ## Art. 6: leakage detection systems -/

/-- Art. 6(1): the 500 tonne or 100 kg band. -/
def Equipment.band500 (e : Equipment) : Bool :=
  decide (tonnes 500 ≤ e.co2e) || decide (100000 ≤ e.annexIIGrams)

/-- Art. 6(1): stationary equipment of Art. 5(2)(a) to (d). -/
def EquipmentType.isAtoD : EquipmentType → Bool
  | .stationary .refrigeration | .stationary .airConditioning | .stationary .heatPump
  | .stationary .fireProtection => true
  | _ => false

/-- Art. 6(2): stationary equipment of Art. 5(2)(e) and (f). -/
def EquipmentType.isEorF : EquipmentType → Bool
  | .stationary .organicRankine | .stationary .switchgear => true
  | _ => false

/-- Art. 6(1), (2): a leakage detection system is required. -/
def Equipment.ldsRequired (e : Equipment) : Bool :=
  (e.type.isAtoD && e.band500) ||
    (e.type.isEorF && decide (tonnes 500 ≤ e.co2e) && onOrAfter e.installed ⟨2017, 1, 1⟩)

/-- Art. 6(3), (4): months between checks of the leakage detection system. -/
def Equipment.ldsCheckMonths (e : Equipment) : Option Nat :=
  if e.ldsRequired then
    match e.type with
    | .stationary .switchgear => some 72
    | _ => some 12
  else none

/-- Art. 6: equipment that needs a leakage detection system is in the top band. -/
theorem ldsRequired_band500 (e : Equipment) (h : e.ldsRequired = true) : e.band500 = true := by
  unfold Equipment.ldsRequired at h
  unfold Equipment.band500 at h ⊢
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with ⟨_, h⟩ | ⟨⟨_, h⟩, _⟩
  · exact h
  · exact Or.inl h

/-- Arts. 5(6) and 6: equipment that needs a leakage detection system is checked at least every
    3 months, or every 6 months with that system. -/
theorem ldsRequired_tier (e : Equipment) (h : e.ldsRequired = true) : e.tier = 3 := by
  have hb := ldsRequired_band500 e h
  unfold Equipment.band500 at hb
  simp only [Bool.or_eq_true, decide_eq_true_eq] at hb
  simp [Equipment.tier, tierOf, hb]

/-! ## Art. 7: record keeping -/

/-- Art. 7(1): the items to be recorded. -/
inductive RecordItem where
  | quantityAndType | additions | recovered | recycledOrReclaimed | undertaking | checks
  | decommissioning
  deriving DecidableEq, Repr

/-- Art. 7(1): items for equipment subject to leak checks; point (g) only if decommissioned. -/
def recordItems (decommissioned : Bool) : List RecordItem :=
  [.quantityAndType, .additions, .recovered, .recycledOrReclaimed, .undertaking, .checks] ++
    (if decommissioned then [.decommissioning] else [])

/-- Art. 7(1): records are due for equipment checked under Art. 5(1). -/
def recordsRequired (e : Equipment) (d : Date) : Bool := e.leakCheckRequired d

/-- Art. 7(2), (3), (4), (5): records are kept for at least 5 years (60 months), unless, for
    Art. 7(1) records, they are stored in a national database. -/
def retentionMonths (inNationalDatabase : Bool) : Option Nat :=
  if inNationalDatabase then none else some 60

/-- Art. 7(2): the earliest date records made on `d` may be discarded. -/
def retainUntil (d : Date) : Date := d.addMonths 60

/-! ## Art. 11 and Annex IV: placing on the market -/

/-- Annex IV: product and equipment categories. -/
inductive ProductKind where
  | nonRefillableContainer
  | domesticFridge
  | commercialFridge
  /-- Point 4: other self-contained refrigeration equipment (not chillers). -/
  | selfContainedRefrigeration
  /-- Point 5: other refrigeration equipment (not chillers, not points 4 and 6). -/
  | refrigerationOther
  | multipack
  | chiller
  /-- Point 8: self-contained air conditioning and heat pumps (not chillers). -/
  | selfContainedAC
  /-- Point 9: split air conditioning and heat pumps (fixed double duct included). -/
  | split
  | nonConfinedDirectEvaporation
  | fireProtection
  | domesticWindow
  | otherWindow
  | footwear
  | tyre
  | oneComponentFoam
  | xpsFoam
  | otherFoam
  /-- Point 18: novelty aerosols and signal horns. -/
  | noveltyAerosol
  | technicalAerosol
  | personalCare
  | skinCooling
  | other
  deriving DecidableEq, Repr

/-- Annex IV: the gas contained. -/
structure Gas where
  /-- HFCs (Art. 3(4)). -/
  hfc : Bool := false
  /-- PFCs (Annex I, Section 2). -/
  pfc : Bool := false
  hfc23 : Bool := false
  /-- Gases listed in Annex I. -/
  annexI : Bool := false
  /-- Any fluorinated greenhouse gas (Annexes I to III). -/
  fgas : Bool := false
  /-- GWP in thousandths. -/
  gwp : Nat := 0
  deriving DecidableEq, Repr

/-- Annex VI and Art. 3(4): the gas profile of a mixture, if its GWP is known. -/
def Gas.ofMixture (m : Mixture) : Option Gas :=
  (mixtureGwp m).map fun g =>
    { hfc := m.isHFC
      pfc := m.has (· == .i2)
      hfc23 := m.any fun x => decide (0 < x.2) && x.1 == .listed .hfc23
      annexI := m.has fun s => s == .i1 || s == .i2 || s == .i3
      fgas := m.has fun _ => true
      gwp := g }

/-- Annex IV: a product or piece of equipment. -/
structure Product where
  kind : ProductKind
  gas : Gas
  /-- Rated capacity in watts. -/
  capacityW : Nat := 0
  /-- Charge in grams (point 9(a)). -/
  chargeGrams : Nat := 0
  /-- Point 8(a): plug-in room air conditioning moveable between rooms. -/
  movablePlugIn : Bool := false
  singleSplit : Bool := false
  airToWater : Bool := false
  airToAir : Bool := false
  /-- Required to meet safety requirements at the site of operation or national safety
      standards (for point 8 and 9: no lower-GWP gas is allowed). -/
  safety : Bool := false
  /-- Designed to cool products below -50 °C. -/
  belowMinus50 : Bool := false
  medical : Bool := false
  /-- Point 6: the gas is in the primary refrigerant circuit of a cascade system. -/
  cascadePrimary : Bool := false
  military : Bool := false
  /-- Art. 11(2): lower life-cycle CO2e emissions established under ecodesign requirements. -/
  ecodesignLower : Bool := false
  deriving Repr

/-- Annex IV: HFCs with GWP of `t` or more. -/
def Product.hfcGe (p : Product) (t : Nat) : Bool := p.gas.hfc && decide (t * 1000 ≤ p.gas.gwp)

/-- Annex IV: fluorinated greenhouse gases with GWP of `t` or more. -/
def Product.fgasGe (p : Product) (t : Nat) : Bool := p.gas.fgas && decide (t * 1000 ≤ p.gas.gwp)

/-- Annex IV: Annex I gases with GWP of `t` or more. -/
def Product.annexIGe (p : Product) (t : Nat) : Bool :=
  p.gas.annexI && decide (t * 1000 ≤ p.gas.gwp)

/-- Annex IV, point 8: the GWP limit is 150, or 750 where safety requirements do not allow less
    than 150. -/
def Product.limit150or750 (p : Product) : Nat := if p.safety then 750 else 150

/-- Annex IV, point 8(c): any gas, or GWP 750 or more where safety requirements do not allow
    alternatives. -/
def Product.limit0or750 (p : Product) : Nat := if p.safety then 750 else 0

/-- Annex IV, point 4: self-contained refrigeration (domestic and commercial included). -/
def Product.selfContainedFridge (p : Product) : Bool :=
  p.kind == .domesticFridge || p.kind == .commercialFridge || p.kind == .selfContainedRefrigeration

/-- Annex IV, point 5: other refrigeration equipment (multipack below 40 kW included). -/
def Product.point5 (p : Product) : Bool :=
  p.kind == .refrigerationOther || (p.kind == .multipack && decide (p.capacityW < 40000))

/-- Annex IV: an entry (point, date of prohibition, products caught). -/
structure Entry where
  point : String
  date : Date
  applies : Product → Bool

/-- Annex IV: the placing on the market prohibitions. -/
def annexIV : List Entry :=
  [ ⟨"1", ⟨2007, 7, 4⟩, fun p => p.kind == .nonRefillableContainer && p.gas.annexI⟩,
    ⟨"2(a)", ⟨2015, 1, 1⟩, fun p => p.kind == .domesticFridge && p.hfcGe 150⟩,
    ⟨"2(b)", ⟨2026, 1, 1⟩, fun p => p.kind == .domesticFridge && p.gas.fgas && !p.safety⟩,
    ⟨"3(a)", ⟨2020, 1, 1⟩, fun p => p.kind == .commercialFridge && p.hfcGe 2500⟩,
    ⟨"3(b)", ⟨2022, 1, 1⟩, fun p => p.kind == .commercialFridge && p.hfcGe 150⟩,
    ⟨"3(c)", ⟨2025, 1, 1⟩, fun p => p.kind == .commercialFridge && p.fgasGe 150⟩,
    ⟨"4", ⟨2025, 1, 1⟩, fun p => p.selfContainedFridge && p.fgasGe 150 && !p.safety⟩,
    ⟨"5(a)", ⟨2020, 1, 1⟩, fun p => p.point5 && p.hfcGe 2500 && !p.belowMinus50⟩,
    ⟨"5(b)", ⟨2025, 1, 1⟩, fun p => p.point5 && p.fgasGe 2500 && !p.belowMinus50⟩,
    ⟨"5(c)", ⟨2030, 1, 1⟩, fun p => p.point5 && p.fgasGe 150 && !p.safety⟩,
    ⟨"6", ⟨2022, 1, 1⟩, fun p => p.kind == .multipack && decide (40000 ≤ p.capacityW) &&
      p.annexIGe 150 && !(p.cascadePrimary && decide (p.gas.gwp < 1500000))⟩,
    ⟨"7(a)", ⟨2020, 1, 1⟩, fun p => p.kind == .chiller && p.hfcGe 2500 && !p.belowMinus50⟩,
    ⟨"7(b)", ⟨2027, 1, 1⟩, fun p => p.kind == .chiller && decide (p.capacityW ≤ 12000) &&
      p.fgasGe 150 && !p.safety⟩,
    ⟨"7(c)", ⟨2032, 1, 1⟩, fun p => p.kind == .chiller && decide (p.capacityW ≤ 12000) &&
      p.gas.fgas && !p.safety⟩,
    ⟨"7(d)", ⟨2027, 1, 1⟩, fun p => p.kind == .chiller && decide (12000 < p.capacityW) &&
      p.fgasGe 750 && !p.safety⟩,
    ⟨"8(a)", ⟨2020, 1, 1⟩, fun p => p.kind == .selfContainedAC && p.movablePlugIn && p.hfcGe 150⟩,
    ⟨"8(b)", ⟨2027, 1, 1⟩, fun p => p.kind == .selfContainedAC && decide (p.capacityW ≤ 12000) &&
      p.fgasGe p.limit150or750⟩,
    ⟨"8(c)", ⟨2032, 1, 1⟩, fun p => p.kind == .selfContainedAC && decide (p.capacityW ≤ 12000) &&
      p.fgasGe p.limit0or750⟩,
    ⟨"8(d)", ⟨2027, 1, 1⟩, fun p => p.kind == .selfContainedAC && decide (12000 < p.capacityW) &&
      decide (p.capacityW ≤ 50000) && p.fgasGe p.limit150or750⟩,
    ⟨"8(e)", ⟨2030, 1, 1⟩, fun p => p.kind == .selfContainedAC && decide (50000 < p.capacityW) &&
      p.fgasGe p.limit150or750⟩,
    ⟨"9(a)", ⟨2025, 1, 1⟩, fun p => p.kind == .split && p.singleSplit &&
      decide (p.chargeGrams < 3000) && p.annexIGe 750⟩,
    ⟨"9(b)", ⟨2027, 1, 1⟩, fun p => p.kind == .split && p.airToWater &&
      decide (p.capacityW ≤ 12000) && p.fgasGe 150 && !p.safety⟩,
    ⟨"9(c)", ⟨2029, 1, 1⟩, fun p => p.kind == .split && p.airToAir &&
      decide (p.capacityW ≤ 12000) && p.fgasGe 150 && !p.safety⟩,
    ⟨"9(d)", ⟨2035, 1, 1⟩, fun p => p.kind == .split && decide (p.capacityW ≤ 12000) &&
      p.gas.fgas && !p.safety⟩,
    ⟨"9(e)", ⟨2029, 1, 1⟩, fun p => p.kind == .split && decide (12000 < p.capacityW) &&
      p.fgasGe 750 && !p.safety⟩,
    ⟨"9(f)", ⟨2033, 1, 1⟩, fun p => p.kind == .split && decide (12000 < p.capacityW) &&
      p.fgasGe 150 && !p.safety⟩,
    ⟨"10", ⟨2007, 7, 4⟩, fun p => p.kind == .nonConfinedDirectEvaporation &&
      (p.gas.hfc || p.gas.pfc)⟩,
    ⟨"11(a)", ⟨2007, 7, 4⟩, fun p => p.kind == .fireProtection && p.gas.pfc⟩,
    ⟨"11(b)", ⟨2016, 1, 1⟩, fun p => p.kind == .fireProtection && p.gas.hfc23⟩,
    ⟨"11(c)", ⟨2025, 1, 1⟩, fun p => p.kind == .fireProtection && p.gas.annexI && !p.safety⟩,
    ⟨"12", ⟨2007, 7, 4⟩, fun p => p.kind == .domesticWindow && p.gas.annexI⟩,
    ⟨"13", ⟨2008, 7, 4⟩, fun p => p.kind == .otherWindow && p.gas.annexI⟩,
    ⟨"14", ⟨2006, 7, 4⟩, fun p => p.kind == .footwear && p.gas.annexI⟩,
    ⟨"15", ⟨2007, 7, 4⟩, fun p => p.kind == .tyre && p.gas.annexI⟩,
    ⟨"16", ⟨2008, 7, 4⟩, fun p => p.kind == .oneComponentFoam && p.annexIGe 150 && !p.safety⟩,
    ⟨"17(a)", ⟨2020, 1, 1⟩, fun p => p.kind == .xpsFoam && p.hfcGe 150 && !p.safety⟩,
    ⟨"17(b)", ⟨2023, 1, 1⟩, fun p => p.kind == .otherFoam && p.hfcGe 150 && !p.safety⟩,
    ⟨"17(c)", ⟨2033, 1, 1⟩, fun p => (p.kind == .xpsFoam || p.kind == .otherFoam ||
      p.kind == .oneComponentFoam) && p.gas.fgas && !p.safety⟩,
    ⟨"18", ⟨2009, 7, 4⟩, fun p => p.kind == .noveltyAerosol && p.hfcGe 150⟩,
    ⟨"19(a)", ⟨2018, 1, 1⟩, fun p => p.kind == .technicalAerosol && p.hfcGe 150 && !p.safety &&
      !p.medical⟩,
    ⟨"19(b)", ⟨2030, 1, 1⟩, fun p => p.kind == .technicalAerosol && p.gas.fgas && !p.safety &&
      !p.medical⟩,
    ⟨"20", ⟨2025, 1, 1⟩, fun p => p.kind == .personalCare && p.gas.fgas⟩,
    ⟨"21", ⟨2025, 1, 1⟩, fun p => p.kind == .skinCooling && p.fgasGe 150 && !p.medical⟩ ]

/-- Annex IV: some entry in force on day `n` catches the product. -/
def caughtBy (l : List Entry) (p : Product) (n : Nat) : Bool :=
  l.any fun e => decide (e.date.toDays ≤ n) && e.applies p

/-- Annex IV: the points that catch the product on date `d`. -/
def prohibitingPoints (p : Product) (d : Date) : List String :=
  (annexIV.filter fun e => decide (e.date.toDays ≤ d.toDays) && e.applies p).map (·.point)

/-- Art. 11(1), (2): placing on the market is prohibited on date `d`. -/
def placingProhibited (p : Product) (d : Date) : Bool :=
  !p.military && !p.ecodesignLower && caughtBy annexIV p d.toDays

/-- Helper for Art. 11(1): an entry in force stays in force. -/
theorem caughtBy_mono (l : List Entry) (p : Product) {a b : Nat} (h : a ≤ b)
    (hp : caughtBy l p a = true) : caughtBy l p b = true := by
  induction l with
  | nil => simp [caughtBy] at hp
  | cons e es ih =>
    simp only [caughtBy, List.any_cons, Bool.or_eq_true, Bool.and_eq_true,
      decide_eq_true_eq] at hp ih ⊢
    rcases hp with ⟨h1, h2⟩ | h3
    · exact Or.inl ⟨Nat.le_trans h1 h, h2⟩
    · exact Or.inr (ih h3)

/-- Art. 11(1): once prohibited, a product stays prohibited. -/
theorem placingProhibited_mono (p : Product) {d d' : Date} (h : d.toDays ≤ d'.toDays)
    (hp : placingProhibited p d = true) : placingProhibited p d' = true := by
  unfold placingProhibited at hp ⊢
  simp only [Bool.and_eq_true] at hp ⊢
  exact ⟨hp.1, caughtBy_mono _ _ h hp.2⟩

/-- Art. 11(1): military equipment is exempt. -/
theorem military_exempt (p : Product) (h : p.military = true) (d : Date) :
    placingProhibited p d = false := by
  simp [placingProhibited, h]

/-! ## Art. 12: labelling -/

/-- Art. 12(3): the items on the label. -/
inductive LabelItem where
  | containsFGas | designation | quantityCO2eAndGwp | hermeticallySealed | lowLeakageSwitchgear
  deriving DecidableEq, Repr

/-- Art. 12(3): label contents; the hermetic and switchgear references where applicable. -/
def labelItems (hermetic lowLeakage : Bool) : List LabelItem :=
  [.containsFGas, .designation, .quantityCO2eAndGwp] ++
    (if hermetic then [.hermeticallySealed] else []) ++
    (if lowLeakage then [.lowLeakageSwitchgear] else [])

/-- Art. 12(16), second subparagraph: the label information is also in advertising for gases
    of Annexes I and II with GWP of 150 or more. -/
def inAdvertising (annexIorII : Bool) (gwp : Nat) : Bool := annexIorII && decide (150000 ≤ gwp)

/-- Art. 12(14): the indication on containers of HFCs exempted from quota. -/
def quotaExemptIndication : String :=
  "exempted from quota under Regulation (EU) 2024/573 of the European Parliament and of the Council"

/-- Art. 37(2), Art. 38: which labelling article applies. -/
inductive LabellingRegime where
  /-- Art. 12 of Regulation (EU) No 517/2014. -/
  | reg517
  /-- Art. 12 of Regulation (EU) 2024/573. -/
  | reg2024
  deriving DecidableEq, Repr

/-- Art. 37(2), Art. 38, second paragraph: Art. 12 applies from 1 January 2025. -/
def labellingRegime (d : Date) : LabellingRegime :=
  if onOrAfter d ⟨2025, 1, 1⟩ then .reg2024 else .reg517

/-! ## Art. 13: control of use -/

/-- Art. 13(3) to (5): servicing of equipment with a fluorinated greenhouse gas. -/
structure Servicing where
  refrigeration : Bool := false
  acOrHeatPump : Bool := false
  stationary : Bool := true
  chiller : Bool := false
  /-- The gas used is listed in Annex I. -/
  annexI : Bool := true
  /-- GWP of the gas used, thousandths. -/
  gwp : Nat
  /-- Charge of the equipment in gram-thousandths of CO2e (grams times GWP). -/
  chargeCO2e : Nat := 0
  /-- Reclaimed gas in containers labelled under Art. 12(7). -/
  reclaimedLabelled : Bool := false
  /-- Recycled gas recovered from such equipment, used by the recovering undertaking. -/
  recycledOwn : Bool := false
  military : Bool := false
  belowMinus50 : Bool := false
  nuclear : Bool := false
  /-- Exemption under Art. 11(5). -/
  exemption11 : Bool := false
  /-- Exemption under Art. 13(6) for a verified shortage. -/
  shortage : Bool := false
  deriving Repr

/-- Art. 13(3): GWP 2 500 or more for refrigeration (40 tonnes CO2e charge; all from
    1 January 2025), reclaimed and recycled gas until 1 January 2030. -/
def Servicing.ban3 (s : Servicing) (d : Date) : Bool :=
  s.refrigeration && decide (2500000 ≤ s.gwp) &&
    (onOrAfter d ⟨2025, 1, 1⟩ || decide (tonnes 40 ≤ s.chargeCO2e)) &&
    !s.military && !s.belowMinus50 && !s.exemption11 &&
    !(s.annexI && (s.reclaimedLabelled || s.recycledOwn) && !onOrAfter d ⟨2030, 1, 1⟩)

/-- Art. 13(4): Annex I gases with GWP 2 500 or more for air conditioning and heat pumps from
    1 January 2026, reclaimed and recycled gas until 1 January 2032. -/
def Servicing.ban4 (s : Servicing) (d : Date) : Bool :=
  s.acOrHeatPump && s.annexI && decide (2500000 ≤ s.gwp) && onOrAfter d ⟨2026, 1, 1⟩ &&
    !((s.reclaimedLabelled || s.recycledOwn) && !onOrAfter d ⟨2032, 1, 1⟩) && !s.shortage

/-- Art. 13(5): Annex I gases with GWP 750 or more for stationary refrigeration other than
    chillers from 1 January 2032, except reclaimed and recycled gas. -/
def Servicing.ban5 (s : Servicing) (d : Date) : Bool :=
  s.refrigeration && s.stationary && !s.chiller && s.annexI && decide (750000 ≤ s.gwp) &&
    onOrAfter d ⟨2032, 1, 1⟩ && !s.military && !s.belowMinus50 && !s.nuclear &&
    !(s.reclaimedLabelled || s.recycledOwn) && !s.shortage

/-- Art. 13(3) to (5): the servicing is prohibited on date `d`. -/
def Servicing.banned (s : Servicing) (d : Date) : Bool := s.ban3 d || s.ban4 d || s.ban5 d

/-- Art. 13(3) to (5): a gas with GWP below 750 may always be used for servicing. -/
theorem servicing_low_gwp (s : Servicing) (d : Date) (h : s.gwp < 750000) :
    s.banned d = false := by
  have h1 : decide (2500000 ≤ s.gwp) = false := by
    simp only [decide_eq_false_iff_not]; omega
  have h2 : decide (750000 ≤ s.gwp) = false := by
    simp only [decide_eq_false_iff_not]; omega
  simp [Servicing.banned, Servicing.ban3, Servicing.ban4, Servicing.ban5, h1, h2]

/-- Art. 13(3), (5): military equipment is never caught by the refrigeration bans. -/
theorem servicing_military_refrigeration (s : Servicing) (d : Date) (h : s.military = true)
    (hac : s.acOrHeatPump = false) : s.banned d = false := by
  simp [Servicing.banned, Servicing.ban3, Servicing.ban4, Servicing.ban5, h, hac]

/-- Art. 13(7): SF6 for servicing switchgear from 1 January 2035, unless reclaimed or recycled,
    technically impossible, or unavailable in an emergency; not for military equipment. -/
def sf6ServicingBanned (d : Date) (reclaimedOrRecycled technical emergency military : Bool) :
    Bool :=
  onOrAfter d ⟨2035, 1, 1⟩ && !reclaimedOrRecycled && !technical && !emergency && !military

/-- Art. 13(8): desflurane from 1 January 2026, unless strictly required on medical grounds. -/
def desfluraneBanned (d : Date) (medicallyRequired : Bool) : Bool :=
  onOrAfter d ⟨2026, 1, 1⟩ && !medicallyRequired

/-- Art. 13(9) to (15): electrical switchgear to be put into operation. -/
structure Switchgear where
  /-- Rated voltage in kV. -/
  kV : Nat
  /-- Short-circuit current in kA. -/
  kA : Nat := 25
  /-- Uses fluorinated greenhouse gases in the insulating or breaking medium. -/
  fgas : Bool := true
  /-- GWP of the medium, thousandths. -/
  gwp : Nat
  /-- Art. 13(10): relocated within the Union. -/
  relocated : Bool := false
  /-- Art. 13(13): lower life-cycle emissions under ecodesign requirements. -/
  ecodesign : Bool := false
  /-- Art. 13(14): ordered before 11 March 2024. -/
  orderedBefore : Bool := false
  /-- Art. 13(15): lower-GWP extension devices are incompatible. -/
  extensionIncompatible : Bool := false
  /-- Art. 13(11), (12): a procurement procedure took place. -/
  procured : Bool := false
  /-- Art. 13(11): manufacturers offering a compliant alternative. -/
  alternativeManufacturers : Nat := 0
  /-- Art. 13(12): bids for a medium with GWP below 1 000. -/
  bidsBelow1000 : Nat := 0
  deriving Repr

/-- Art. 13(9): the date from which putting into operation is prohibited, by voltage and
    short-circuit current; `none` for switchgear of 1 kV or less. -/
def Switchgear.banStart (s : Switchgear) : Option Date :=
  if s.kV ≤ 1 then none
  else if s.kV ≤ 24 then some ⟨2026, 1, 1⟩
  else if s.kV ≤ 52 then some ⟨2030, 1, 1⟩
  else if s.kV ≤ 145 ∧ s.kA ≤ 50 then some ⟨2028, 1, 1⟩
  else some ⟨2032, 1, 1⟩

/-- Art. 13(9): medium voltage switchgear with any fluorinated gas; high voltage with a GWP of
    1 or more. -/
def Switchgear.caught (s : Switchgear) : Bool :=
  s.fgas && (decide (s.kV ≤ 52) || decide (1000 ≤ s.gwp))

/-- Art. 13(11): the procurement condition: at most one alternative manufacturer during the
    first 2 years after the date of paragraph 9, none afterwards. -/
def Switchgear.procurementCondition (s : Switchgear) (start d : Date) : Bool :=
  s.procured &&
    (if d.toDays < (start.addMonths 24).toDays then decide (s.alternativeManufacturers ≤ 1)
     else s.alternativeManufacturers == 0)

/-- Art. 13(9) to (15): putting into operation is prohibited on date `d`. -/
def Switchgear.banned (s : Switchgear) (d : Date) : Bool :=
  match s.banStart with
  | none => false
  | some start =>
    s.caught && onOrAfter d start && !s.relocated && !s.ecodesign && !s.orderedBefore &&
      !s.extensionIncompatible &&
      !(s.procurementCondition start d && decide (s.gwp < 1000000)) &&
      !(s.procurementCondition start d && decide (1000000 ≤ s.gwp) && s.bidsBelow1000 == 0)

/-- Art. 13(9)(c), (d): high voltage switchgear with a GWP below 1 is never caught. -/
theorem highVoltage_lowGwp (s : Switchgear) (d : Date) (hv : 52 < s.kV) (hg : s.gwp < 1000) :
    s.banned d = false := by
  have hc : s.caught = false := by
    simp only [Switchgear.caught, Bool.and_eq_false_iff, Bool.or_eq_false_iff,
      decide_eq_false_iff_not]
    right; omega
  unfold Switchgear.banned
  split <;> simp [hc]

/-- Art. 13(9): before its date the ban does not apply. -/
theorem switchgear_before (s : Switchgear) (start d : Date) (hs : s.banStart = some start)
    (hd : d.toDays < start.toDays) : s.banned d = false := by
  have ho : onOrAfter d start = false := by
    simp only [onOrAfter, decide_eq_false_iff_not]; omega
  simp [Switchgear.banned, hs, ho]

/-! ## Art. 14 and Annex V: production rights -/

/-- Annex V: production rights as a percentage of 2011-2013 average production. -/
def productionRightsPct (y : Nat) : Nat :=
  if y ≤ 2028 then 60 else if y ≤ 2033 then 30 else if y ≤ 2035 then 20 else 15

/-- Annex V: production rights in tonnes CO2e for a year from 2025. -/
def productionRights (average2011to2013 y : Nat) : Nat :=
  average2011to2013 * productionRightsPct y / 100

/-- Annex V: production rights never increase. -/
theorem productionRightsPct_antitone {a b : Nat} (h : a ≤ b) :
    productionRightsPct b ≤ productionRightsPct a := by
  unfold productionRightsPct
  repeat' split
  all_goals omega

/-! ## Arts. 16 and 17, Annexes VII and VIII: HFC quota -/

/-- Art. 16(2): uses exempt from the quota requirement. -/
inductive ExemptUse where
  | importForDestruction | feedstock | directExport | military | semiconductor
  deriving DecidableEq, Repr

/-- Art. 16(1), (2), (4) and Art. 12(14): HFCs need quota unless for an exempt use in labelled
    containers, or covered by an Art. 16(4) exemption. -/
def quotaRequired (use : Option ExemptUse) (labelled exemption16_4 : Bool) : Bool :=
  match use with
  | none => !exemption16_4
  | some _ => !labelled && !exemption16_4

/-- Art. 12(14): an exempt use without the label still needs quota. -/
theorem unlabelled_needs_quota (u : ExemptUse) : quotaRequired (some u) false false = true := rfl

/-- Annex VII, point 1: maximum quantity of HFCs in tonnes CO2e, for years from 2025. -/
def maxQuantity (y : Nat) : Nat :=
  if y ≤ 2026 then 42874410
  else if y ≤ 2029 then 21665691
  else if y ≤ 2032 then 9132097
  else if y ≤ 2035 then 8445713
  else if y ≤ 2038 then 6782265
  else if y ≤ 2041 then 6136732
  else if y ≤ 2044 then 5491199
  else if y ≤ 2047 then 4845666
  else if y ≤ 2049 then 4200133
  else 0

/-- Annex VII, point 2: the 2015 base value in tonnes CO2e. -/
def base2015 : Nat := 176700479

set_option maxHeartbeats 2000000 in
/-- Annex VII: the maximum quantity never increases. -/
theorem maxQuantity_antitone {a b : Nat} (h : a ≤ b) : maxQuantity b ≤ maxQuantity a := by
  unfold maxQuantity
  repeat' split
  all_goals omega

/-- Annex VII: phase-out from 2050. -/
theorem maxQuantity_zero {y : Nat} (h : 2050 ≤ y) : maxQuantity y = 0 := by
  unfold maxQuantity
  repeat' split
  all_goals omega

/-- Annex VII: before 2050 some HFCs may still be placed on the market. -/
theorem maxQuantity_pos {y : Nat} (h : y < 2050) : 0 < maxQuantity y := by
  unfold maxQuantity
  repeat' split
  all_goals omega

/-- Annex VII: the maximum quantity is below the 2015 base value. -/
theorem maxQuantity_le_base (y : Nat) : maxQuantity y ≤ base2015 := by
  unfold maxQuantity base2015
  repeat' split
  all_goals omega

/-- Annex VII, point 3: division rounded to the nearest whole tonne (halves up). -/
def divRound (a b : Nat) : Nat := (2 * a + b) / (2 * b)

/-- Annex VIII, point 1(a): 89 % of the reference value times the maximum quantity over the
    2015 base value. -/
def quotaA (ref y : Nat) : Nat := divRound (89 * ref * maxQuantity y) (100 * base2015)

/-- Annex VIII, point 1(b): the metered dose inhaler quota: the reference value; times 0,85 from
    2027; times the maximum quantity over the 2025 maximum from 2030. -/
def quotaB (ref y : Nat) : Nat :=
  if y ≤ 2026 then ref
  else if y ≤ 2029 then divRound (85 * ref) 100
  else divRound (ref * maxQuantity y) (maxQuantity 2025)

/-- Annex VIII, point 1(a): no quota from 2050. -/
theorem quotaA_zero {y : Nat} (h : 2050 ≤ y) (ref : Nat) : quotaA ref y = 0 := by
  simp [quotaA, divRound, maxQuantity_zero h, base2015]

/-- Annex VIII, point 1(b): no inhaler quota from 2050. -/
theorem quotaB_zero {y : Nat} (h : 2050 ≤ y) (ref : Nat) : quotaB ref y = 0 := by
  have h1 : ¬ y ≤ 2026 := by omega
  have h2 : ¬ y ≤ 2029 := by omega
  have h3 : maxQuantity 2025 = 42874410 := by decide
  simp [quotaB, h1, h2, divRound, maxQuantity_zero h, h3]

/-- Annex VIII, point 1, last subparagraph: proportional reduction if the quota exceed the
    maximum quantity (rounded down). -/
def scaleDown (qs : List Nat) (m : Nat) : List Nat :=
  if qs.sum ≤ m then qs else qs.map fun q => q * m / qs.sum

/-- Helper for Annex VIII, point 1: the rounded-down shares do not exceed the whole. -/
theorem sum_map_div_mul_le (l : List Nat) (m s : Nat) :
    (l.map fun q => q * m / s).sum * s ≤ l.sum * m := by
  induction l with
  | nil => simp
  | cons q l ih =>
    simp only [List.map_cons, List.sum_cons, Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self (q * m) s) ih

/-- Annex VIII, point 1: after the reduction the maximum quantity is respected. -/
theorem scaleDown_sum_le (qs : List Nat) (m : Nat) : (scaleDown qs m).sum ≤ m := by
  unfold scaleDown
  split
  · assumption
  · rename_i h
    have hs : 0 < qs.sum := by omega
    have := sum_map_div_mul_le qs m qs.sum
    rw [Nat.mul_comm qs.sum m] at this
    exact Nat.le_of_mul_le_mul_right this hs

/-- Annex VIII, point 2: the reserve for undertakings that made an Art. 17(3) declaration. -/
def reserve (m : Nat) (allocated : List Nat) : Nat := m - allocated.sum

/-- Annex VIII, point 2: equal pro-rata share of the reserve for `n` declarants (rounded down). -/
def reserveShare (m : Nat) (allocated : List Nat) (n : Nat) : Nat := reserve m allocated / n

/-- Annex VIII, point 2: the shares do not exceed the reserve. -/
theorem reserveShare_le (m : Nat) (allocated : List Nat) (n : Nat) :
    n * reserveShare m allocated n ≤ reserve m allocated :=
  Nat.mul_div_le _ _

/-- Art. 17(5): the amount due, in euro cents: EUR 3 per tonne CO2e. -/
def quotaFeeCents (tonnesCO2e : Nat) : Nat := 300 * tonnesCO2e

/-- Art. 17(5), second subparagraph: partial payment gives the quota paid for. -/
def paidQuota (offered paidCents : Nat) : Nat := min offered (paidCents / 300)

/-- Art. 17(5), second subparagraph: paying the full amount gives the full quota. -/
theorem paidQuota_full (offered : Nat) : paidQuota offered (quotaFeeCents offered) = offered := by
  simp [paidQuota, quotaFeeCents]

/-- Art. 17(5), third subparagraph: what happens to unpaid quota. -/
inductive UnpaidQuota where
  | redistributed | cancelled
  deriving DecidableEq, Repr

/-- Art. 17(5), third subparagraph: redistributed until 31 December 2027, cancelled from
    1 January 2028 (by the payment deadline). -/
def unpaidQuota (deadline : Date) : UnpaidQuota :=
  if onOrAfter deadline ⟨2028, 1, 1⟩ then .cancelled else .redistributed

/-- Art. 17(7): additional heat pump quantity the Commission may allow per year. -/
def heatPumpTopUp (y : Nat) : Nat :=
  if 2025 ≤ y ∧ y ≤ 2026 then 4410247 else if 2027 ≤ y ∧ y ≤ 2029 then 1425536 else 0

/-! ## Arts. 19, 22 and 26 -/

/-- Art. 19(6): Art. 19 applies from 10 tonnes CO2e of HFCs a year in pre-charged equipment. -/
def art19Applies (tonnesCO2e : Nat) : Bool := decide (10 ≤ tonnesCO2e)

/-- Art. 22(3): product categories covered by the export ban. -/
def ProductKind.exportBanKind : ProductKind → Bool
  | .domesticFridge | .commercialFridge | .selfContainedRefrigeration | .refrigerationOther
  | .multipack | .chiller | .selfContainedAC | .split | .oneComponentFoam | .xpsFoam
  | .otherFoam | .technicalAerosol => true
  | _ => false

/-- Art. 22(3), (4): export prohibited from 12 March 2025 for GWP 1 000 or more, unless the
    product may be placed on the Union market or an exemption is granted. -/
def exportBanned (p : Product) (d : Date) (authorised : Bool) : Bool :=
  onOrAfter d ⟨2025, 3, 12⟩ && p.kind.exportBanKind && p.fgasGe 1000 && !p.military &&
    placingProhibited p d && !authorised

/-- Art. 22(3): only products that cannot be placed on the Union market are caught. -/
theorem exportBanned_prohibited (p : Product) (d : Date) (a : Bool)
    (h : exportBanned p d a = true) : placingProhibited p d = true := by
  simp only [exportBanned, Bool.and_eq_true] at h
  exact h.1.2

/-- Art. 26(1): producers, importers and exporters report HFCs, or more than 1 tonne or
    100 tonnes CO2e of other gases. -/
def art26_1Reports (hfc : Bool) (otherKg otherTonnesCO2e : Nat) : Bool :=
  hfc || decide (1000 < otherKg) || decide (100 < otherTonnesCO2e)

/-- Art. 26(4): reports on gases in products: 10 tonnes CO2e of HFCs or 100 of others. -/
def art26_4Reports (hfcTonnesCO2e otherTonnesCO2e : Nat) : Bool :=
  decide (10 ≤ hfcTonnesCO2e) || decide (100 ≤ otherTonnesCO2e)

/-- Art. 26(8): independent audit from 1 000 tonnes CO2e of HFCs placed on the market. -/
def auditRequired (hfcTonnesCO2e : Nat) : Bool := decide (1000 ≤ hfcTonnesCO2e)

/-- Art. 26(1): report on calendar year `y` due by 31 March of the following year. -/
def reportDeadline (y : Nat) : Date := ⟨y + 1, 3, 31⟩

/-- Art. 26(8): verified report due by 30 April of the following year. -/
def auditDeadline (y : Nat) : Date := ⟨y + 1, 4, 30⟩

/-! ## Art. 31: penalties -/

/-- Art. 31(1): Member States notify their penalty rules before 1 January 2026. -/
def penaltyNotificationDeadline : Date := ⟨2026, 1, 1⟩

/-- Art. 31(4): repetition within five years (60 months) of the previous infringement. -/
def repeatedWithin (previous : Option Date) (now : Date) : Bool :=
  match previous with
  | some p => decide (now.toDays ≤ (p.addMonths 60).toDays)
  | none => false

/-- Art. 31(4), second subparagraph: the floor for the maximum administrative fine for unlawful
    production, import, export, placing on the market or use: 5 times the market value, 8 times
    on repetition within five years. -/
def maxFineFloor (marketValueCents : Nat) (repeated : Bool) : Nat :=
  if repeated then 8 * marketValueCents else 5 * marketValueCents

/-- Art. 31(4): repetition raises the floor. -/
theorem maxFineFloor_repeated (v : Nat) : maxFineFloor v false ≤ maxFineFloor v true := by
  simp [maxFineFloor]; omega

/-- Art. 31(5): deduct `r` from successive allocations until fully deducted. -/
def deduct : Nat → List Nat → List Nat
  | _, [] => []
  | r, a :: as => (a - r) :: deduct (r - a) as

/-- Art. 31(5): the quota reduced by 200 % of an excess over future allocation periods. -/
def reducedAllocations (excess : Nat) (allocations : List Nat) : List Nat :=
  deduct (2 * excess) allocations

/-- Art. 31(5): exactly the reduction is deducted, or everything if allocations run out. -/
theorem deduct_sum (r : Nat) (l : List Nat) : (deduct r l).sum + min r l.sum = l.sum := by
  induction l generalizing r with
  | nil => simp [deduct]
  | cons a as ih =>
    have := ih (r - a)
    simp only [deduct, List.sum_cons]
    rw [Nat.min_def] at this ⊢
    split at this <;> split <;> omega

/-! ## Arts. 37 and 38 -/

/-- Art. 38: publication in the Official Journal, 20 February 2024. -/
def published : Date := ⟨2024, 2, 20⟩

/-- Art. 38: entry into force, 11 March 2024. -/
def inForce : Date := ⟨2024, 3, 11⟩

/-- Art. 38, first paragraph: in force on the twentieth day following publication. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 38, second paragraph: Art. 17(5) (the quota fee) applies from 1 January 2025, like
    Art. 12 (`labellingRegime`). -/
def quotaFeeApplies (d : Date) : Bool := onOrAfter d ⟨2025, 1, 1⟩

/-- Art. 38, third paragraph: Arts. 20(2), 20(3) and 23(5) apply from 3 March 2025. -/
def tradeRulesApply : Date := ⟨2025, 3, 3⟩

/-- Art. 37(1): Regulation (EU) No 517/2014 is repealed on entry into force. -/
def reg517Repealed (d : Date) : Bool := onOrAfter d inForce

/-- Art. 37(4): the exemption of Art. 15(2), second subparagraph, point (f), of Regulation
    517/2014 applies until 31 December 2024. -/
def reg517Art15ExemptionApplies (d : Date) : Bool := !onOrAfter d ⟨2025, 1, 1⟩

/-! ## Non-vacuity -/

/-- Annex VI: the worked example (60 % dimethyl ether, 10 % HFC-152a, 30 % isobutane). -/
def annexVIExample : Mixture :=
  [(.nonFluorinated .dimethylEther, 6000), (.listed .hfc152a, 1000),
   (.nonFluorinated .isobutane, 3000)]

/-- Annex VI: the worked example gives 13,0. -/
theorem annexVIExample_gwp : mixtureGwp annexVIExample = some 13000 := by decide

/-- Art. 5(6): a 150 kg R-404A-like charge (GWP 3 922, 588 tonnes CO2e) is checked every
    3 months. -/
def bigRefrigeration : Equipment :=
  { type := .stationary .refrigeration, annexIGrams := 150000, annexIGwp := 3922000 }

/-- Art. 5(6), Art. 6(1): the 150 kg witness needs checks every 3 months and a leakage detection
    system. -/
theorem bigRefrigeration_witness :
    bigRefrigeration.leakCheckMonths ⟨2026, 1, 1⟩ = some 3 ∧
      bigRefrigeration.ldsRequired = true := by
  decide

end EuLaw.Climate.FGases
