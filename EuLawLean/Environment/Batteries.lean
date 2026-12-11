import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2023/1542 concerning batteries and waste batteries

Source: consolidated version 02023R1542-20260813 (CELLAR,
<http://publications.europa.eu/resource/celex/02023R1542-20260813>), ELI
<http://data.europa.eu/eli/reg/2023/1542/oj>, OJ L 191, 28.7.2023, p. 1. The consolidation
includes Regulation (EU) 2024/1781 (M1, ecodesign; Art. 77(10) refers to it), Regulation (EU) 2025/1561 (M2,
which moved the start of the due diligence obligations of Art. 48(1) from 18 August 2025, the
original date read on CELLAR in this run, to 18 August 2027, and the guidelines deadline of
Art. 48(5) to 26 July 2026), Regulation (EU) 2026/1738 (M3, end-of-life vehicles), whose Art. 53
replaces Annex I and applies from 13 August 2026 (its Art. 59(2), read on CELLAR in this run), and
corrigenda C1 to C4.

One later act was read on CELLAR in this run: Commission Delegated Regulation (EU) 2026/1770 of
14 July 2026 (OJ L, 2026/1770, 22.10.2026), adopted under Art. 11(4). It replaces Art. 11(2) with
a list of eight derogations (wet appliances including wearables, medical imaging and IVD devices,
small or sealed wearables, electric toys until 31 July 2030, food thermometer probes, products under
Directive 2014/34/EU, on-body delivery systems, roof-mounted telematics devices). It enters into
force on the twentieth day after publication, 11 November 2026. Art. 11 applies only from
18 February 2027 (Art. 96(2)(a)), so the original Art. 11(2) never applied; only the replaced list
is modelled. Regulation 2026/1738 also takes the vehicle battery entries out of Directive
2000/53/EC (see `EuLaw.Environment.EndOfLifeVehicles`).

Pending proposals were not checked against their text; none is modelled. CELLAR links no judgment
of the Court of Justice to this Regulation; none is cited.

Checked figures and rules:
* Art. 1(3) and (5): all five categories are covered; batteries for military equipment and for
  equipment sent into space are excluded.
* Art. 3(1)(9), (11), (12), (13), (14): portable (sealed, at most 5 kg, not designed for
  industrial use, not EV, LMT or SLI), LMT (sealed, at most 25 kg, traction of light wheeled
  vehicles including category L, not EV), SLI, industrial (designed for industrial use, intended
  for it after repurposing, or any other battery over 5 kg that is not EV, LMT or SLI), electric
  vehicle (category L traction over 25 kg, or categories M, N, O traction).
* Art. 3(1)(10): portable batteries of general use and their nine formats.
* Art. 3(1)(32): remanufacturing restores at least 90 % of rated capacity, with cell states of
  health within 3 % of each other.
* Art. 3(1)(60): recycling efficiency is output mass over input mass.
* Art. 6(1) and Annex I (as replaced by Regulation 2026/1738): mercury 0.0005 % by weight for all
  batteries; cadmium 0.002 % for portable batteries; lead 0.01 % for portable batteries from
  18 August 2024 (zinc-air button cells from 18 August 2028); for M1 and N1 vehicles, cadmium
  0.01 % and lead and hexavalent chromium 0.1 % in homogeneous material, with the exemptions of
  points 2(3), 3(4), 3(6) and 3(8).
* Art. 7(1) to (3): the dates from which the carbon footprint declaration, performance class and
  maximum threshold apply, each the latest of a fixed date and 12 or 18 months after the entry
  into force of the Commission acts.
* Art. 8(1) to (4): recycled content documentation from 18 August 2028 (or 24 months after the
  delegated act), LMT from 18 August 2033; minimum shares from 18 August 2031 (cobalt 16 %, lead
  85 %, lithium 6 %, nickel 6 %) and from 18 August 2036 (26 %, 85 %, 12 %, 15 %, LMT included).
* Art. 11: end-user removability and replaceability of portable batteries from 18 February 2027,
  derogations of Art. 11(2) as replaced by Regulation 2026/1770 and of Art. 11(3), LMT batteries
  and their cells by independent professionals (11(5)), spare parts for five years (11(7)), no
  software lock (11(8)).
* Art. 13(1) to (4) and (6): label, separate collection symbol and QR code dates.
* Art. 47: due diligence threshold of EUR 40 million net turnover; second-life exclusion.
* Art. 48(1) to (3): due diligence from 18 August 2027, third-party verification, ten years of
  records; Arts. 49 to 52 as a checklist.
* Art. 3(1)(47) and Art. 56(1) to (3): producers, extended producer responsibility, authorised
  representative of distance sellers; Art. 56(4) the costs covered.
* Art. 59(3) and Art. 60(3), Annex XI: collection targets for portable batteries 45 % (2023),
  63 % (2027), 73 % (2030), for LMT batteries 51 % (2028), 61 % (2031); collection rate
  3 * C / (S1 + S2 + S3).
* Art. 71(1) and (2), Annex XII Parts B and C: every waste battery made available is accepted;
  recycling efficiency (lead-acid 75 % then 80 %, lithium 65 %
  then 70 %, nickel-cadmium 80 %, other 50 %) and recovery of materials (cobalt, copper, lead,
  nickel 90 % then 95 %, lithium 50 % then 80 %).
* Art. 77(1), (7), (8): battery passport from 18 February 2027 for LMT, industrial over 2 kWh and
  EV batteries; transfer of responsibility; end after recycling.
* Art. 96: entry into force 17 August 2023, application from 18 February 2024, Art. 11 from
  18 February 2027, Art. 17 and Chapter VI from 18 August 2024, Chapter VIII from 18 August 2025.

Not modelled: performance, durability, safety and information requirements (Arts. 9, 10, 12,
14), the delegated and implementing acts themselves (the carbon footprint methodology, classes
and thresholds), conformity assessment, notified bodies, obligations of economic operators and market
surveillance (Chapters IV, V, VI and X), the content of Arts. 49 to 53 beyond a checklist, the
register of producers and producer responsibility organisations (Arts. 55, 57, 58), distributors
and other take-back duties (Arts. 61 to 69), treatment and shipments (Arts. 70, 72, 73), green
public procurement (Art. 85), penalties, delegated powers, the Annexes other than I, XI and XII,
and Art. 17(2).

Assumptions:
* Weights are in grams, capacities in Wh, concentrations in mg/kg (ppm: 0.0005 % = 5 ppm),
  shares and rates in basis points.
* Art. 3(1)(13): the clause "neither an electric vehicle battery, an LMT battery, nor an SLI
  battery" qualifies only the third limb (any other battery over 5 kg). A battery designed for
  industrial use can therefore also be an SLI battery; Art. 1(3) then deems it to fall in the
  stricter category, which the text does not rank: categories are returned as a list.
* An unsealed battery of 5 kg or less that is not designed for industrial use, traction or SLI is
  in no category of Art. 3(1) (shown by `unsealed_small_uncategorised`).
* Annex I point 3(1) (lead in portable batteries) covers every portable battery, except, from
  13 August 2026, those incorporated in or spare parts for M1 and N1 vehicles, which fall under
  points 3(3) and 3(4) (otherwise the exemption of point 3(4) would have no effect). Portable
  batteries in light means of transport and other vehicles stay under point 3(1).
* Annex I point 3(6)(b) ("not covered by point (a)") means batteries other than high-voltage ones:
  a high-voltage EV battery keeps the exemption only for vehicles type-approved before
  1 January 2019. Point 2(3): "placed on the market before 31 December 2008" refers to the
  vehicles.
* Before 13 August 2026 only points 1, 2(1), 3(1) and 3(2) of Annex I are applied (the original
  Annex I, read on CELLAR); vehicle batteries were then governed by Directive 2000/53/EC through
  Art. 6(1).
* Arts. 7, 8(1) and 13: a requirement whose start depends on a Commission act does not apply as
  long as that act has not entered into force. Art. 8(1) second subparagraph (LMT, 18 August 2033)
  does not depend on the delegated act.
* Art. 8(2) and (3): a minimum share binds only for a material the battery contains.
* Art. 11(1): the proviso "unless provided free of charge with the product" attaches only to
  specialised tools; proprietary tools, thermal energy and solvents are never allowed. The
  instructions duty also applies under the Art. 11(2) derogations.
* Art. 3(1)(32): "3 %" is a spread of three percentage points of state of health.
* Arts. 59(3), 60(3): a target "by 31 December" of year Y applies to the collection rate of every
  calendar year from Y on ("maintain durably"). The 45 % target for 2023 is returned as written,
  although Chapter VIII applies only from 18 August 2025 (Art. 96(2)(c)).
* Qualitative findings (safety need, sealed design, due diligence steps) are Boolean inputs.
-/

namespace EuLaw.Environment.Batteries

open EuLaw.Time

/-! ## Dates (Art. 96, Regulations 2025/1561, 2026/1738 and 2026/1770) -/

/-- Art. 96(1): publication in the Official Journal, OJ L 191, 28.7.2023. -/
def published : Date := ⟨2023, 7, 28⟩

/-- Art. 96(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 96(1): the Regulation entered into force on 17 August 2023. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2023, 8, 17⟩ := by decide

/-- Helper for Arts. 6 to 96: `d` is on or after `start`. -/
def onOrAfter (start d : Date) : Bool := decide (start.toDays ≤ d.toDays)

/-- Art. 96(2): provisions with their own date of application. -/
inductive Provision where
  /-- Every provision without a specific date. -/
  | general
  /-- Art. 96(2)(a): Article 11. -/
  | art11
  /-- Art. 96(2)(b): Article 17 (except 17(2)). -/
  | art17
  /-- Art. 96(2)(b): Chapter VI (Arts. 38 to 46, obligations of economic operators other than
  due diligence and waste management). -/
  | chapterVI
  /-- Art. 96(2)(c): Chapter VIII (Arts. 54 to 76, end-of-life management). -/
  | chapterVIII
  deriving DecidableEq, Repr

/-- Art. 96(2): date from which a provision applies. -/
def appliesFrom : Provision → Date
  | .general => ⟨2024, 2, 18⟩
  | .art11 => ⟨2027, 2, 18⟩
  | .art17 => ⟨2024, 8, 18⟩
  | .chapterVI => ⟨2024, 8, 18⟩
  | .chapterVIII => ⟨2025, 8, 18⟩

/-- Art. 96(2): no provision applies before the general date of application. -/
theorem general_first (p : Provision) :
    (appliesFrom .general).toDays ≤ (appliesFrom p).toDays := by
  cases p <;> decide

/-- Art. 48(1) as amended by Regulation 2025/1561: due diligence obligations apply from
18 August 2027 (originally 18 August 2025). -/
def dueDiligenceStart : Date := ⟨2027, 8, 18⟩

/-- Art. 48(1) in its original wording: 18 August 2025. -/
def dueDiligenceStartOriginal : Date := ⟨2025, 8, 18⟩

/-- Regulation 2026/1738, Arts. 53 and 59(2): Annex I replaced from 13 August 2026. -/
def annexIReplaced : Date := ⟨2026, 8, 13⟩

/-- Art. 11(4): Delegated Regulation 2026/1770, published in OJ L, 2026/1770, 22.10.2026. -/
def reg2026_1770Published : Date := ⟨2026, 10, 22⟩

/-- Regulation 2026/1770, Art. 2: entry into force on the twentieth day following publication. -/
def reg2026_1770InForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce reg2026_1770Published none

/-- Regulation 2026/1770 entered into force on 11 November 2026, before Art. 11 applies. -/
theorem reg2026_1770InForce_eq : reg2026_1770InForce = ⟨2026, 11, 11⟩ := by decide

/-- Art. 96(2)(a) with Regulation 2026/1770: the replaced Art. 11(2) is in force before Art. 11
applies, so the original Art. 11(2) never applied. -/
theorem art11_2_replaced_before_application :
    reg2026_1770InForce.toDays < (appliesFrom .art11).toDays := by decide

/-! ## Scope and categories (Arts. 1 and 3) -/

/-- Art. 1(3) and Art. 3(1)(9) to (14): the five battery categories. -/
inductive Category where
  /-- Art. 3(1)(9). -/
  | portable
  /-- Art. 3(1)(11). -/
  | lmt
  /-- Art. 3(1)(12). -/
  | sli
  /-- Art. 3(1)(13). -/
  | industrial
  /-- Art. 3(1)(14). -/
  | ev
  deriving DecidableEq, Repr

/-- Art. 3(1)(11) and (14): what the battery is specifically designed to power for traction. -/
inductive Traction where
  /-- No traction use. -/
  | none
  /-- Wheeled vehicles powered by an electric motor alone or with human power, not category L
  (e-bikes, e-scooters). -/
  | lightVehicle
  /-- Hybrid or electric vehicles of category L, Regulation (EU) No 168/2013. -/
  | lCategory
  /-- Hybrid or electric vehicles of categories M, N or O, Regulation (EU) 2018/858. -/
  | mno
  deriving DecidableEq, Repr

/-- Art. 3(1): the facts that decide the category and the capacity thresholds of Arts. 7, 8
and 77. -/
structure Battery where
  /-- Sealed (Art. 3(1)(9) and (11)). -/
  sealed : Bool
  /-- Weight in grams. -/
  weightG : Nat
  /-- Specifically designed for industrial uses (Art. 3(1)(13)). -/
  designedForIndustrial : Bool
  /-- Intended for industrial uses after preparation for repurposing or repurposing. -/
  industrialAfterRepurposing : Bool
  /-- Traction purpose. -/
  traction : Traction
  /-- Specifically designed for starting, lighting or ignition (Art. 3(1)(12)). -/
  designedForSLI : Bool
  /-- Rechargeable (Art. 3(1)(7)). -/
  rechargeable : Bool
  /-- Capacity in Wh. -/
  capacityWh : Nat
  /-- Energy stored exclusively in attached external devices (Art. 3(1)(8)). -/
  externalStorageOnly : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1)(14): electric vehicle battery. -/
def Battery.isEV (b : Battery) : Bool :=
  match b.traction with
  | .lCategory => decide (25000 < b.weightG)
  | .mno => true
  | _ => false

/-- Art. 3(1)(11): LMT battery. -/
def Battery.isLMT (b : Battery) : Bool :=
  b.sealed && decide (b.weightG ≤ 25000) &&
    (b.traction == .lightVehicle || b.traction == .lCategory) && !b.isEV

/-- Art. 3(1)(12): SLI battery. -/
def Battery.isSLI (b : Battery) : Bool := b.designedForSLI

/-- Art. 3(1)(13): industrial battery. -/
def Battery.isIndustrial (b : Battery) : Bool :=
  b.designedForIndustrial || b.industrialAfterRepurposing ||
    (decide (5000 < b.weightG) && !b.isEV && !b.isLMT && !b.isSLI)

/-- Art. 3(1)(9): portable battery. -/
def Battery.isPortable (b : Battery) : Bool :=
  b.sealed && decide (b.weightG ≤ 5000) && !b.designedForIndustrial && !b.isEV && !b.isLMT &&
    !b.isSLI

/-- Art. 1(3): the categories a battery falls under (several when the definitions overlap). -/
def Battery.categories (b : Battery) : List Category :=
  (if b.isPortable then [.portable] else []) ++ (if b.isLMT then [.lmt] else []) ++
    (if b.isSLI then [.sli] else []) ++ (if b.isIndustrial then [.industrial] else []) ++
    (if b.isEV then [.ev] else [])

/-- Art. 3(1)(9): a portable battery is not an EV, LMT or SLI battery. -/
theorem portable_exclusive (b : Battery) (h : b.isPortable = true) :
    b.isEV = false ∧ b.isLMT = false ∧ b.isSLI = false := by
  simp only [Battery.isPortable, Bool.and_eq_true, Bool.not_eq_true'] at h
  exact ⟨h.1.1.2, h.1.2, h.2⟩

/-- Art. 3(1)(11): an EV battery is never an LMT battery. -/
theorem ev_not_lmt (b : Battery) (h : b.isEV = true) : b.isLMT = false := by
  simp [Battery.isLMT, h]

/-- Art. 3(1)(11): an LMT battery weighs at most 25 kg. -/
theorem lmt_weight (b : Battery) (h : b.isLMT = true) : b.weightG ≤ 25000 := by
  simp only [Battery.isLMT, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.2

/-- Art. 3(1)(9): a portable battery weighs at most 5 kg. -/
theorem portable_weight (b : Battery) (h : b.isPortable = true) : b.weightG ≤ 5000 := by
  simp only [Battery.isPortable, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1.1.2

/-- Art. 3(1)(14): every traction battery for categories M, N or O is an EV battery. -/
theorem mno_is_ev (b : Battery) (h : b.traction = .mno) : b.isEV = true := by
  simp [Battery.isEV, h]

/-- Art. 1(3): every sealed battery, and every battery over 5 kg, falls in some category. -/
theorem has_category (b : Battery) (h : b.sealed = true ∨ 5000 < b.weightG) :
    (b.isPortable || b.isLMT || b.isSLI || b.isIndustrial || b.isEV) = true := by
  cases b with
  | mk s w di ir t sli r cap ext =>
    cases t <;> cases s <;> cases di <;> cases ir <;> cases sli <;>
      simp_all [Battery.isPortable, Battery.isLMT, Battery.isSLI, Battery.isIndustrial,
        Battery.isEV] <;> omega

/-- Art. 3(1), counterexample to full coverage: an unsealed 2 kg battery for a torch falls in no
category. -/
theorem unsealed_small_uncategorised :
    (Battery.categories ⟨false, 2000, false, false, .none, false, true, 20, false⟩) = [] := by
  decide

/-- Art. 1(3), second subparagraph: definitions can overlap (an SLI battery designed for
industrial use is also industrial), hence the rule of the strictest requirements. -/
theorem sli_industrial_overlap :
    (Battery.categories ⟨false, 30000, true, false, .none, true, true, 1500, false⟩) =
      [.sli, .industrial] := by
  decide

/-- Art. 3(1)(10): the common formats of portable batteries of general use. -/
inductive GeneralFormat where
  | v4_5_3R12 | buttonCell | D | C | AA | AAA | AAAA | A23 | v9_PP3
  deriving DecidableEq, Repr

/-- Art. 3(1)(10): portable battery of general use. -/
def isGeneralUse (b : Battery) (interoperable : Bool) (fmt : Option GeneralFormat) : Bool :=
  b.isPortable && interoperable && fmt.isSome

/-- Art. 1(5): uses that take a battery out of the Regulation. -/
inductive ExcludedUse where
  /-- Art. 1(5)(a): essential security interests, arms, munitions and war material. -/
  | military
  /-- Art. 1(5)(b): equipment designed to be sent into space. -/
  | space
  deriving DecidableEq, Repr

/-- Art. 1(5): the Regulation applies unless the battery is designed for an excluded use; a
dual-use product not intended for specifically military purposes stays in scope. -/
def inScope (use : Option ExcludedUse) (specificallyMilitary : Bool) : Bool :=
  match use with
  | none => true
  | some .space => false
  | some .military => !specificallyMilitary

/-- Art. 3(1)(32): remanufacturing restores at least 90 % of the original rated capacity, the
states of health of all cells differ by at most 3 %, all cells and modules are evaluated, and the
battery keeps its original purpose. -/
def isRemanufacturing (restoredCapacityBp maxSohBp minSohBp : Nat)
    (allCellsEvaluated samePurpose : Bool) : Bool :=
  decide (9000 ≤ restoredCapacityBp) && decide (maxSohBp - minSohBp ≤ 300) &&
    allCellsEvaluated && samePurpose

/-- Art. 3(1)(60): recycling efficiency, output mass over input mass, in basis points. -/
def recyclingEfficiencyBp (outputG inputG : Nat) : Nat :=
  if inputG = 0 then 0 else outputG * 10000 / inputG

/-! ## Restrictions of substances (Art. 6, Annex I) -/

/-- Annex I: the restriction entries. -/
inductive Restriction where
  /-- Point 1: mercury, all batteries, 0.0005 % by weight. -/
  | mercury
  /-- Point 2(1): cadmium, portable batteries, 0.002 % by weight. -/
  | cadmiumPortable
  /-- Point 2(2): cadmium, EV and SLI batteries in M1 and N1 vehicles, 0.01 % homogeneous. -/
  | cadmiumVehicle
  /-- Point 3(1): lead, portable batteries, 0.01 % by weight. -/
  | leadPortable
  /-- Point 3(3): lead, portable batteries in M1 and N1 vehicles, 0.1 % homogeneous. -/
  | leadPortableVehicle
  /-- Point 3(5): lead, EV batteries in M1 and N1 vehicles, 0.1 % homogeneous. -/
  | leadEV
  /-- Point 3(7): lead, SLI batteries in M1 and N1 vehicles, 0.1 % homogeneous. -/
  | leadSLI
  /-- Point 4: hexavalent chromium, batteries in M1 and N1 vehicles, 0.1 % homogeneous. -/
  | chromiumVI
  deriving DecidableEq, Repr

/-- Annex I: all entries. -/
def allRestrictions : List Restriction :=
  [.mercury, .cadmiumPortable, .cadmiumVehicle, .leadPortable, .leadPortableVehicle, .leadEV,
    .leadSLI, .chromiumVI]

/-- Annex I: maximum concentrations in mg/kg (0.0005 % = 5, 0.002 % = 20, 0.01 % = 100,
0.1 % = 1000). -/
def Restriction.limitPpm : Restriction → Nat
  | .mercury => 5
  | .cadmiumPortable => 20
  | .cadmiumVehicle => 100
  | .leadPortable => 100
  | .leadPortableVehicle => 1000
  | .leadEV => 1000
  | .leadSLI => 1000
  | .chromiumVI => 1000

/-- Annex I: measured concentrations in mg/kg, by weight of the battery or in homogeneous
material. -/
structure Composition where
  /-- Mercury, expressed as metal, by weight (point 1). -/
  mercuryPpm : Nat
  /-- Cadmium, expressed as metal, by weight (point 2(1)). -/
  cadmiumPpm : Nat
  /-- Lead, expressed as metal, by weight (point 3(1)). -/
  leadPpm : Nat
  /-- Cadmium in homogeneous material (point 2(2)). -/
  cadmiumHomPpm : Nat
  /-- Lead in homogeneous material (points 3(3), 3(5), 3(7)). -/
  leadHomPpm : Nat
  /-- Hexavalent chromium in homogeneous material (point 4). -/
  chromiumVIHomPpm : Nat
  deriving DecidableEq, Repr

/-- Annex I: the concentration an entry measures. -/
def Restriction.measure (c : Composition) : Restriction → Nat
  | .mercury => c.mercuryPpm
  | .cadmiumPortable => c.cadmiumPpm
  | .cadmiumVehicle => c.cadmiumHomPpm
  | .leadPortable => c.leadPpm
  | .leadPortableVehicle => c.leadHomPpm
  | .leadEV => c.leadHomPpm
  | .leadSLI => c.leadHomPpm
  | .chromiumVI => c.chromiumVIHomPpm

/-- Annex I point 3(8): applications of SLI batteries in M1 and N1 vehicles. -/
inductive SLIApplication where
  /-- Point 3(8)(a): 12 V applications. -/
  | v12
  /-- Point 3(8)(b): 24 V applications in special purpose vehicles. -/
  | v24SpecialPurpose
  /-- Point 3(8)(c): other applications. -/
  | other
  deriving DecidableEq, Repr

/-- Annex I points 2 to 4: an M1 or N1 vehicle (Regulation 2018/858) in which the battery is
incorporated or for which it is a spare part. -/
structure Vehicle where
  /-- Type approval of the vehicle. -/
  typeApproved : Date
  /-- Placing on the market of the vehicle (point 2(3)). -/
  placedOnMarket : Date
  /-- The battery is used as a spare part. -/
  sparePart : Bool
  /-- High-voltage system, over 75 V DC (point 3(6)(a), footnote 2). -/
  highVoltage : Bool
  /-- Application of an SLI battery (point 3(8)). -/
  sliApplication : SLIApplication
  deriving DecidableEq, Repr

/-- Annex I: the battery as the restrictions see it. -/
structure Context where
  /-- Category under Art. 1(3) and Art. 3. -/
  category : Category
  /-- Portable zinc-air button cell (point 3(2)). -/
  zincAirButton : Bool
  /-- M1 or N1 vehicle, if any. -/
  vehicle : Option Vehicle
  deriving DecidableEq, Repr

/-- Annex I point 3(4), 3(6)(b), 3(8)(c): vehicles type-approved before 1 January 2024. -/
def typeApprovalCut2024 : Date := ⟨2024, 1, 1⟩

/-- Annex I point 3(6)(a): high-voltage EV batteries, vehicles type-approved before
1 January 2019. -/
def typeApprovalCut2019 : Date := ⟨2019, 1, 1⟩

/-- Annex I point 3(1): lead in portable batteries from 18 August 2024. -/
def leadPortableFrom : Date := ⟨2024, 8, 18⟩

/-- Annex I point 3(2): zinc-air button cells from 18 August 2028. -/
def leadZincAirFrom : Date := ⟨2028, 8, 18⟩

/-- Annex I: whether an entry applies on date `d` to the battery `x`. -/
def Restriction.applies (d : Date) (x : Context) : Restriction → Bool
  | .mercury => onOrAfter (appliesFrom .general) d
  | .cadmiumPortable => onOrAfter (appliesFrom .general) d && x.category == .portable
  | .cadmiumVehicle =>
    onOrAfter annexIReplaced d && (x.category == .ev || x.category == .sli) &&
      match x.vehicle with
      | some v => !(x.category == .ev && v.sparePart &&
          decide (v.placedOnMarket.toDays < (⟨2008, 12, 31⟩ : Date).toDays))
      | none => false
  | .leadPortable =>
    onOrAfter leadPortableFrom d && x.category == .portable &&
      !(x.vehicle.isSome && onOrAfter annexIReplaced d) &&
      (!x.zincAirButton || onOrAfter leadZincAirFrom d)
  | .leadPortableVehicle =>
    onOrAfter annexIReplaced d && x.category == .portable &&
      match x.vehicle with
      | some v => onOrAfter typeApprovalCut2024 v.typeApproved
      | none => false
  | .leadEV =>
    onOrAfter annexIReplaced d && x.category == .ev &&
      match x.vehicle with
      | some v =>
        onOrAfter (if v.highVoltage then typeApprovalCut2019 else typeApprovalCut2024)
          v.typeApproved
      | none => false
  | .leadSLI =>
    onOrAfter annexIReplaced d && x.category == .sli &&
      match x.vehicle with
      | some v => v.sliApplication == .other && onOrAfter typeApprovalCut2024 v.typeApproved
      | none => false
  | .chromiumVI => onOrAfter annexIReplaced d && x.vehicle.isSome

/-- Art. 6(1): the battery breaches an applicable Annex I entry. -/
def Restriction.violates (d : Date) (x : Context) (c : Composition) (r : Restriction) : Bool :=
  r.applies d x && decide (r.limitPpm < r.measure c)

/-- Art. 6(1): the Annex I entries the battery breaches. -/
def violations (d : Date) (x : Context) (c : Composition) : List Restriction :=
  allRestrictions.filter (Restriction.violates d x c)

/-- Art. 6(1): the battery complies with Annex I. -/
def compliesAnnexI (d : Date) (x : Context) (c : Composition) : Bool :=
  allRestrictions.all (fun r => !r.violates d x c)

/-- Helper for Art. 6(1): one composition has nowhere more of a substance than another. -/
def Composition.le (a b : Composition) : Prop :=
  a.mercuryPpm ≤ b.mercuryPpm ∧ a.cadmiumPpm ≤ b.cadmiumPpm ∧ a.leadPpm ≤ b.leadPpm ∧
    a.cadmiumHomPpm ≤ b.cadmiumHomPpm ∧ a.leadHomPpm ≤ b.leadHomPpm ∧
    a.chromiumVIHomPpm ≤ b.chromiumVIHomPpm

/-- Annex I: an entry breached by a composition is breached by any richer composition. -/
theorem violates_mono {d : Date} {x : Context} {c c' : Composition} (h : c'.le c)
    (r : Restriction) (hv : r.violates d x c' = true) : r.violates d x c = true := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
  simp only [Restriction.violates, Bool.and_eq_true, decide_eq_true_eq] at hv ⊢
  refine ⟨hv.1, ?_⟩
  have h7 := hv.2
  cases r <;> simp only [Restriction.measure, Restriction.limitPpm] at h7 ⊢ <;> omega

/-- Art. 6(1): lowering concentrations never breaks compliance with Annex I. -/
theorem compliesAnnexI_antitone {d : Date} {x : Context} {c c' : Composition} (h : c'.le c)
    (hc : compliesAnnexI d x c = true) : compliesAnnexI d x c' = true := by
  simp only [compliesAnnexI, List.all_eq_true] at hc ⊢
  intro r hr
  have hr' := hc r hr
  cases hv : r.violates d x c' with
  | false => rfl
  | true =>
    have := violates_mono h r hv
    rw [this] at hr'
    exact absurd hr' (by decide)

/-- Annex I point 1: mercury binds every category once the Regulation applies. -/
theorem mercury_universal (d : Date) (x : Context) (h : onOrAfter (appliesFrom .general) d = true) :
    Restriction.mercury.applies d x = true := by
  simp [Restriction.applies, h]

/-- Annex I point 3(2): the lead limit does not bind zinc-air button cells before
18 August 2028. -/
theorem zincAir_exempt_before_2028 (d : Date) (x : Context) (hz : x.zincAirButton = true)
    (hd : d.toDays < leadZincAirFrom.toDays) : Restriction.leadPortable.applies d x = false := by
  have : onOrAfter leadZincAirFrom d = false := by
    simp only [onOrAfter, decide_eq_false_iff_not]; omega
  simp [Restriction.applies, hz, this]

/-! ## Carbon footprint (Art. 7) -/

/-- Helper for Arts. 7, 8 and 13: the later of two dates. -/
def latestDate (a b : Date) : Date := if a.toDays ≤ b.toDays then b else a

/-- Helper for Arts. 7, 8 and 13: the later of two dates is on or after the second. -/
theorem le_latestDate_right (a b : Date) : b.toDays ≤ (latestDate a b).toDays := by
  unfold latestDate; split <;> omega

/-- Arts. 7, 8(1) and 13: "from [fixed date] or [n] months after the date of entry into force of
[the acts], whichever is the latest"; `none` while one of the acts is not in force. -/
def whicheverLatest (fixed : Date) (months : Nat) : List (Option Date) → Option Date
  | [] => some fixed
  | none :: _ => none
  | some a :: rest => (whicheverLatest fixed months rest).map (latestDate (a.addMonths months))

/-- Arts. 7, 8(1) and 13: the start is never before the fixed date. -/
theorem fixed_le_whicheverLatest (fixed : Date) (months : Nat) (l : List (Option Date))
    (r : Date) (h : whicheverLatest fixed months l = some r) : fixed.toDays ≤ r.toDays := by
  induction l generalizing r with
  | nil => simp [whicheverLatest] at h; subst h; omega
  | cons o rest ih =>
    cases o with
    | none => simp [whicheverLatest] at h
    | some a =>
      cases hr : whicheverLatest fixed months rest with
      | none => simp [whicheverLatest, hr] at h
      | some r' =>
        simp only [whicheverLatest, hr, Option.map_some, Option.some.injEq] at h
        subst h
        have := ih r' hr
        have := le_latestDate_right (a.addMonths months) r'
        omega

/-- Art. 7(1) to (3): the groups with their own dates. -/
inductive CFGroup where
  /-- Points (a): electric vehicle batteries. -/
  | ev
  /-- Points (b): rechargeable industrial batteries over 2 kWh, except external storage only. -/
  | industrial
  /-- Points (c): LMT batteries. -/
  | lmt
  /-- Points (d): rechargeable industrial batteries over 2 kWh with external storage. -/
  | industrialExternal
  deriving DecidableEq, Repr

/-- Art. 7(1), first subparagraph: the batteries that need a carbon footprint declaration. -/
def cfGroup (b : Battery) : Option CFGroup :=
  if b.isEV then some .ev
  else if b.isLMT then some .lmt
  else if b.isIndustrial && b.rechargeable && decide (2000 < b.capacityWh) then
    some (if b.externalStorageOnly then .industrialExternal else .industrial)
  else none

/-- Art. 7: the three requirements. -/
inductive CFRequirement where
  /-- Art. 7(1): carbon footprint declaration. -/
  | declaration
  /-- Art. 7(2): label and performance class. -/
  | performanceClass
  /-- Art. 7(3): maximum life cycle carbon footprint threshold. -/
  | maxThreshold
  deriving DecidableEq, Repr

/-- Art. 7(1) second subparagraph, 7(2) third subparagraph, 7(3) second subparagraph: the fixed
date and the months after the Commission acts. -/
def cfStage : CFRequirement → CFGroup → Date × Nat
  | .declaration, .ev => (⟨2025, 2, 18⟩, 12)
  | .declaration, .industrial => (⟨2026, 2, 18⟩, 18)
  | .declaration, .lmt => (⟨2028, 8, 18⟩, 18)
  | .declaration, .industrialExternal => (⟨2030, 8, 18⟩, 18)
  | .performanceClass, .ev => (⟨2026, 8, 18⟩, 18)
  | .performanceClass, .industrial => (⟨2027, 8, 18⟩, 18)
  | .performanceClass, .lmt => (⟨2030, 2, 18⟩, 18)
  | .performanceClass, .industrialExternal => (⟨2032, 2, 18⟩, 18)
  | .maxThreshold, .ev => (⟨2028, 2, 18⟩, 18)
  | .maxThreshold, .industrial => (⟨2029, 2, 18⟩, 18)
  | .maxThreshold, .lmt => (⟨2031, 8, 18⟩, 18)
  | .maxThreshold, .industrialExternal => (⟨2033, 8, 18⟩, 18)

/-- Art. 7: the start of a requirement given the entry into force of the delegated act and, for
Art. 7(1) and (2), of the implementing act. Art. 7(3) depends on the delegated act only. -/
def cfFrom (req : CFRequirement) (g : CFGroup) (delegated implementing : Option Date) :
    Option Date :=
  let s := cfStage req g
  match req with
  | .maxThreshold => whicheverLatest s.1 s.2 [delegated]
  | _ => whicheverLatest s.1 s.2 [delegated, implementing]

/-- Art. 7: within each group, declaration, class and threshold fixed dates come in that order. -/
theorem cfStage_order (g : CFGroup) :
    (cfStage .declaration g).1.toDays < (cfStage .performanceClass g).1.toDays ∧
      (cfStage .performanceClass g).1.toDays < (cfStage .maxThreshold g).1.toDays := by
  cases g <;> decide

/-- Art. 7(5): a carbon footprint requirement applies on `d` to a battery not already placed on
the market before a second-life operation. -/
def cfApplies (req : CFRequirement) (b : Battery) (secondLife : Bool)
    (delegated implementing : Option Date) (d : Date) : Bool :=
  !secondLife &&
    match cfGroup b with
    | none => false
    | some g =>
      match cfFrom req g delegated implementing with
      | none => false
      | some s => onOrAfter s d

/-! ## Recycled content (Art. 8) -/

/-- Art. 8: the four materials. -/
inductive Material where
  | cobalt | lead | lithium | nickel
  deriving DecidableEq, Repr

/-- Art. 8: all four materials. -/
def allMaterials : List Material := [.cobalt, .lead, .lithium, .nickel]

/-- Art. 8(2): minimum shares from 18 August 2031, in basis points. -/
def minShare2031Bp : Material → Nat
  | .cobalt => 1600
  | .lead => 8500
  | .lithium => 600
  | .nickel => 600

/-- Art. 8(3): minimum shares from 18 August 2036, in basis points. -/
def minShare2036Bp : Material → Nat
  | .cobalt => 2600
  | .lead => 8500
  | .lithium => 1200
  | .nickel => 1500

/-- Art. 8(2): 18 August 2031. -/
def recycledStage1 : Date := ⟨2031, 8, 18⟩

/-- Art. 8(3): 18 August 2036. -/
def recycledStage2 : Date := ⟨2036, 8, 18⟩

/-- Art. 8(1) and (2): industrial batteries over 2 kWh other than external storage only, EV and
SLI batteries. -/
def rcScope2031 (b : Battery) : Bool :=
  (b.isIndustrial && decide (2000 < b.capacityWh) && !b.externalStorageOnly) || b.isEV || b.isSLI

/-- Art. 8(3): the same plus LMT batteries. -/
def rcScope2036 (b : Battery) : Bool := rcScope2031 b || b.isLMT

/-- Art. 8(2) and (3): the minimum recycled share of a material on date `d`, 0 when none. -/
def minRecycledShareBp (d : Date) (b : Battery) (m : Material) : Nat :=
  if recycledStage2.toDays ≤ d.toDays ∧ rcScope2036 b = true then minShare2036Bp m
  else if recycledStage1.toDays ≤ d.toDays ∧ rcScope2031 b = true then minShare2031Bp m
  else 0

/-- Art. 8(2) and (3): the 2036 shares are at least the 2031 shares, lead stays at 85 %. -/
theorem share_2031_le_2036 (m : Material) : minShare2031Bp m ≤ minShare2036Bp m := by
  cases m <;> decide

/-- Art. 8(2) and (3): the minimum share never decreases over time. -/
theorem minRecycledShare_mono (b : Battery) (m : Material) {d₁ d₂ : Date} (h : d₁ ≤ d₂) :
    minRecycledShareBp d₁ b m ≤ minRecycledShareBp d₂ b m := by
  have h' : d₁.toDays ≤ d₂.toDays := h
  have hs : recycledStage1.toDays ≤ recycledStage2.toDays := by decide
  have hm := share_2031_le_2036 m
  unfold minRecycledShareBp
  by_cases a1 : recycledStage2.toDays ≤ d₁.toDays ∧ rcScope2036 b = true
  · have a2 : recycledStage2.toDays ≤ d₂.toDays ∧ rcScope2036 b = true := ⟨by omega, a1.2⟩
    rw [ite_eq_left a1, ite_eq_left a2]; exact Nat.le_refl _
  · rw [ite_eq_right a1]
    by_cases b1 : recycledStage1.toDays ≤ d₁.toDays ∧ rcScope2031 b = true
    · rw [ite_eq_left b1]
      by_cases a2 : recycledStage2.toDays ≤ d₂.toDays ∧ rcScope2036 b = true
      · rw [ite_eq_left a2]; exact hm
      · have b2 : recycledStage1.toDays ≤ d₂.toDays ∧ rcScope2031 b = true := ⟨by omega, b1.2⟩
        rw [ite_eq_right a2, ite_eq_left b2]; exact Nat.le_refl _
    · rw [ite_eq_right b1]; exact Nat.zero_le _

/-- Art. 8(3): an LMT battery that is neither industrial nor SLI has no minimum share before
18 August 2036. -/
theorem lmt_no_share_before_2036 (b : Battery) (m : Material) (d : Date)
    (hl : b.isLMT = true) (hi : b.isIndustrial = false) (hs : b.isSLI = false)
    (hd : d.toDays < recycledStage2.toDays) : minRecycledShareBp d b m = 0 := by
  have hev : b.isEV = false := by
    cases h : b.isEV
    · rfl
    · simp [ev_not_lmt b h] at hl
  have h2 : rcScope2031 b = false := by simp [rcScope2031, hi, hev, hs]
  have h1 : ¬ (recycledStage2.toDays ≤ d.toDays ∧ rcScope2036 b = true) := by omega
  simp [minRecycledShareBp, h1, h2]

/-- Art. 8(2) and (3), counterexample: an LMT battery also intended for industrial use after
repurposing is in the 2031 scope as an industrial battery over 2 kWh. -/
theorem lmt_industrial_share_2031 :
    minRecycledShareBp ⟨2032, 1, 1⟩ ⟨true, 20000, false, true, .lightVehicle, false, true, 3000,
      false⟩ .cobalt = 1600 := by
  decide

/-- Art. 8(1): start of the recycled content documentation, given the delegated act; LMT
batteries from 18 August 2033. -/
def recycledDocumentationFrom (b : Battery) (delegated : Option Date) : Option Date :=
  if rcScope2031 b then whicheverLatest ⟨2028, 8, 18⟩ 24 [delegated]
  else if b.isLMT then some ⟨2033, 8, 18⟩
  else none

/-- Art. 8(2) to (4): the documented shares meet the minimum for every material the battery
contains; batteries placed on the market before a second-life operation are exempt. -/
def recycledContentCompliant (d : Date) (b : Battery) (secondLife : Bool)
    (contains : Material → Bool) (shareBp : Material → Nat) : Bool :=
  secondLife ||
    allMaterials.all (fun m => !contains m || decide (minRecycledShareBp d b m ≤ shareBp m))

/-! ## Removability and replaceability (Art. 11) -/

/-- Art. 11(1), second subparagraph: what removal requires. -/
inductive RemovalMeans where
  /-- Commercially available tools. -/
  | commercialTool
  /-- Specialised tools provided free of charge with the product. -/
  | specialisedToolSuppliedFree
  /-- Specialised tools not supplied. -/
  | specialisedTool
  /-- Proprietary tools. -/
  | proprietaryTool
  /-- Thermal energy. -/
  | thermalEnergy
  /-- Solvents to disassemble the product. -/
  | solvent
  deriving DecidableEq, Repr

/-- Art. 11(1), second subparagraph: readily removable by the end-user. -/
def readilyRemovable (means : List RemovalMeans) : Bool :=
  means.all (fun m => m == .commercialTool || m == .specialisedToolSuppliedFree)

/-- Art. 11(2) as replaced by Regulation 2026/1770: products whose portable battery may be
removable and replaceable only by independent professionals. -/
inductive Derogation where
  /-- Point (a): appliances, including wearables, for wet environments, washable or rinseable. -/
  | wetAppliance
  /-- Point (b): professional medical imaging and radiotherapy devices (Regulation 2017/745). -/
  | medicalImaging
  /-- Point (b): in vitro diagnostic medical devices (Regulation 2017/746). -/
  | ivd
  /-- Point (c)(i): wearables too small for a safe battery replacement by the end-user. -/
  | wearableSmall
  /-- Point (c)(ii): wearables relying on a compact sealed enclosure. -/
  | wearableSealed
  /-- Point (d): electric toys with rechargeable batteries, until 31 July 2030. -/
  | electricToy
  /-- Point (e): wireless thermometer probes for food contact. -/
  | thermometerProbe
  /-- Point (f): products within Article 1 of Directive 2014/34/EU. -/
  | explosiveAtmosphere
  /-- Point (g): on-body delivery systems for subcutaneous medicinal products. -/
  | onBodyDelivery
  /-- Point (h): roof-mounted telematics devices of agricultural and construction machinery. -/
  | roofTelematics
  deriving DecidableEq, Repr

/-- Art. 11(2), last subparagraph: every derogation except point (b) needs the safety
justification. -/
def Derogation.needsSafety : Derogation → Bool
  | .medicalImaging => false
  | .ivd => false
  | _ => true

/-- Art. 11(2)(d): the toy derogation runs until 31 July 2030. -/
def toyDerogationEnd : Date := ⟨2030, 7, 31⟩

/-- Art. 11(2): whether a derogation is available on date `d`. -/
def derogationAvailable (d : Date) (g : Derogation) (safetyRequired : Bool) : Bool :=
  (g != .electricToy || decide (d.toDays ≤ toyDerogationEnd.toDays)) &&
    (!g.needsSafety || safetyRequired)

/-- Art. 11: who must be able to remove and replace the portable battery. -/
inductive PortableDuty where
  /-- Art. 96(2)(a): Art. 11 does not apply yet. -/
  | notYetApplicable
  /-- Art. 11(3): paragraph 1 does not apply. -/
  | exempt
  /-- Art. 11(2): independent professionals. -/
  | professional
  /-- Art. 11(1): the end-user. -/
  | endUser
  deriving DecidableEq, Repr

/-- Art. 11(1) to (3): a product incorporating a portable battery. -/
structure PortableProduct where
  /-- The Art. 11(2) derogation the product falls under, if any. -/
  derogation : Option Derogation
  /-- The derogation is required to ensure the safety of the user and the appliance. -/
  safetyRequired : Bool
  /-- Art. 11(3): continuity of power supply with a permanent connection needed for safety, or a
  data product needing it for data integrity. -/
  continuityExemption : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1) to (3) and Art. 96(2)(a): the removability duty on date `d`. -/
def portableDuty (d : Date) (p : PortableProduct) : PortableDuty :=
  if d.toDays < (appliesFrom .art11).toDays then .notYetApplicable
  else if p.continuityExemption then .exempt
  else match p.derogation with
    | some g => if derogationAvailable d g p.safetyRequired then .professional else .endUser
    | none => .endUser

/-- Art. 11(1), (6) and (8): the design of a product incorporating a portable battery. -/
structure PortableDesign where
  /-- What removal of the entire battery requires. -/
  removalMeans : List RemovalMeans
  /-- Removable and replaceable by an independent professional. -/
  removableByProfessional : Bool
  /-- Art. 11(6): substitutable by a compatible battery without affecting functioning,
  performance or safety. -/
  replaceable : Bool
  /-- Art. 11(1), third subparagraph: instructions and safety information, permanently online. -/
  instructions : Bool
  /-- Art. 11(8): software impedes replacement. -/
  softwareLock : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1), (2), (3), (6) and (8): the product complies on date `d`. -/
def portableCompliant (d : Date) (p : PortableProduct) (x : PortableDesign) : Bool :=
  match portableDuty d p with
  | .notYetApplicable => true
  | .exempt => !x.softwareLock
  | .professional =>
    x.removableByProfessional && x.replaceable && x.instructions && !x.softwareLock
  | .endUser =>
    readilyRemovable x.removalMeans && x.replaceable && x.instructions && !x.softwareLock

/-- Art. 11(2)(d): from 1 August 2030 an electric toy needs end-user removability unless
Art. 11(3) applies. -/
theorem toy_derogation_ends (d : Date) (p : PortableProduct) (hg : p.derogation = some .electricToy)
    (hc : p.continuityExemption = false) (hd : toyDerogationEnd.toDays < d.toDays) :
    portableDuty d p = .endUser := by
  have h1 : ¬ d.toDays < (appliesFrom .art11).toDays := by
    have : (appliesFrom .art11).toDays ≤ toyDerogationEnd.toDays := by decide
    omega
  have h2 : derogationAvailable d .electricToy p.safetyRequired = false := by
    simp only [derogationAvailable, bne_self_eq_false, Bool.false_or, Bool.and_eq_false_iff,
      decide_eq_false_iff_not]
    left; omega
  simp [portableDuty, h1, hc, hg, h2]

/-- Art. 11(2)(b): medical imaging devices keep the derogation without a safety finding. -/
theorem medical_no_safety_needed (d : Date) (s : Bool) :
    derogationAvailable d .medicalImaging s = true := by
  simp [derogationAvailable, Derogation.needsSafety]

/-- Art. 11(1): proprietary tools defeat ready removability. -/
theorem proprietary_not_removable (l : List RemovalMeans) :
    readilyRemovable (.proprietaryTool :: l) = false := by
  simp [readilyRemovable]

/-- Art. 11(5): LMT batteries and their cells removable and replaceable by an independent
professional, with no software lock (Art. 11(8)), from 18 February 2027. -/
def lmtCompliant (d : Date) (batteryRemovable cellsRemovable replaceable softwareLock : Bool) :
    Bool :=
  !onOrAfter (appliesFrom .art11) d ||
    (batteryRemovable && cellsRemovable && replaceable && !softwareLock)

/-- Art. 11(7): spare batteries available for five years after the last unit of the equipment
model is placed on the market. -/
def sparePartsUntil (lastUnitPlaced : Date) : Date := lastUnitPlaced.addMonths 60

/-! ## Labelling (Art. 13) -/

/-- Art. 13(1) to (3): labels from 18 August 2026 or 18 months after the implementing act of
Art. 13(10), whichever is the latest. -/
def labelFrom (implementing : Option Date) : Option Date :=
  whicheverLatest ⟨2026, 8, 18⟩ 18 [implementing]

/-- Art. 13(4): separate collection symbol from 18 August 2025. -/
def separateCollectionSymbolFrom : Date := ⟨2025, 8, 18⟩

/-- Art. 13(6): QR code from 18 February 2027. -/
def qrCodeFrom : Date := ⟨2027, 2, 18⟩

/-! ## Battery passport (Art. 77) -/

/-- Art. 77(1): 18 February 2027. -/
def passportStart : Date := ⟨2027, 2, 18⟩

/-- Art. 77(1): the battery needs a passport when placed on the market or put into service on
`d`: LMT batteries, industrial batteries over 2 kWh and EV batteries. -/
def passportRequired (d : Date) (b : Battery) : Bool :=
  onOrAfter passportStart d &&
    (b.isLMT || b.isEV || (b.isIndustrial && decide (2000 < b.capacityWh)))

/-- Art. 77(1): a portable battery not intended for industrial use after repurposing needs no
passport. -/
theorem portable_no_passport (d : Date) (b : Battery) (h : b.isPortable = true)
    (hr : b.industrialAfterRepurposing = false) : passportRequired d b = false := by
  have h1 := portable_exclusive b h
  have hdi : b.designedForIndustrial = false := by
    simp only [Battery.isPortable, Bool.and_eq_true, Bool.not_eq_true'] at h
    exact h.1.1.1.2
  have hind : b.isIndustrial = false := by
    simp [Battery.isIndustrial, hdi, hr, h1.1, h1.2.1, h1.2.2, portable_weight b h]
  simp [passportRequired, h1.1, h1.2.1, hind]

/-- Art. 77(7) and (8): the life stage of a battery. -/
inductive LifeStage where
  /-- Placed on the market or put into service. -/
  | original
  /-- After preparation for re-use, preparation for repurposing, repurposing or
  remanufacturing. -/
  | secondLife
  /-- Waste battery. -/
  | waste
  /-- Recycled. -/
  | recycled
  deriving DecidableEq, Repr

/-- Art. 77(4) and (7): who keeps the passport accurate, complete and up to date. -/
inductive PassportHolder where
  /-- Art. 77(4): the economic operator placing the battery on the market. -/
  | placingOperator
  /-- Art. 77(7), first subparagraph: the operator placing the second-life battery on the
  market, with a new passport linked to the original. -/
  | secondLifeOperator
  /-- Art. 77(7), second subparagraph: the producer, the producer responsibility organisation or
  the waste management operator selected under Art. 57(8). -/
  | producerOrPRO
  deriving DecidableEq, Repr

/-- Art. 77(4), (7) and (8): the holder of the passport; `none` once it has ceased to exist. -/
def passportHolder : LifeStage → Option PassportHolder
  | .original => some .placingOperator
  | .secondLife => some .secondLifeOperator
  | .waste => some .producerOrPRO
  | .recycled => none

/-! ## Due diligence (Arts. 47 to 52) -/

/-- Art. 47: EUR 40 million, in cents. -/
def ddThresholdCents : Nat := 4000000000

/-- Art. 47: net turnover in the financial year preceding the last, and the consolidated turnover
of its group if it is part of one. -/
structure Operator where
  /-- Own net turnover, in cents. -/
  turnoverCents : Nat
  /-- Consolidated turnover of the group of parent and subsidiaries, in cents. -/
  groupCents : Option Nat
  deriving DecidableEq, Repr

/-- Art. 47, first paragraph: below EUR 40 million and not part of a group exceeding it. -/
def Operator.small (o : Operator) : Bool :=
  decide (o.turnoverCents < ddThresholdCents) &&
    !(o.groupCents.any (fun g => decide (ddThresholdCents < g)))

/-- Arts. 47 and 48(1): due diligence obligations bind the operator on date `d`, unless it is
small or the battery was already placed on the market before a second-life operation. -/
def dueDiligenceApplies (d : Date) (o : Operator) (secondLife : Bool) : Bool :=
  onOrAfter dueDiligenceStart d && !o.small && !secondLife

/-- Art. 47: an operator with exactly EUR 40 million is not "less than" the threshold. -/
theorem exactly_threshold_in_scope (g : Option Nat) :
    (Operator.small ⟨ddThresholdCents, g⟩) = false := by
  simp [Operator.small]

/-- Art. 47: a group of exactly EUR 40 million does not "exceed" the threshold. -/
theorem group_at_threshold_small (t : Nat) (h : t < ddThresholdCents) :
    (Operator.small ⟨t, some ddThresholdCents⟩) = true := by
  unfold Operator.small
  rw [decide_eq_true h]
  show (!(decide (ddThresholdCents < ddThresholdCents))) = true
  rw [decide_eq_false (Nat.lt_irrefl ddThresholdCents)]; rfl

/-- Art. 47: a higher own turnover never takes an operator out of the obligations. -/
theorem small_antitone (o : Operator) (t : Nat) (ht : o.turnoverCents ≤ t)
    (h : Operator.small ⟨t, o.groupCents⟩ = true) : o.small = true := by
  simp only [Operator.small, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨by omega, h.2⟩

/-- Art. 48(3): documentation kept for 10 years after the last battery under the policy is placed
on the market. -/
def ddRecordsUntil (lastPlaced : Date) : Date := lastPlaced.addMonths 120

/-- Arts. 48 to 52: the steps of a battery due diligence policy. -/
structure DueDiligence where
  /-- Art. 48(1), Art. 49: policy and management system. -/
  managementSystem : Bool
  /-- Art. 50: risk management. -/
  riskManagement : Bool
  /-- Art. 48(2), Art. 51: verification by a notified body. -/
  verified : Bool
  /-- Art. 48(2): periodic audits by the notified body. -/
  audited : Bool
  /-- Art. 52(3): annual public report. -/
  annualReport : Bool
  deriving DecidableEq, Repr

/-- Arts. 48 to 52: the operator meets its due diligence obligations on date `d`. -/
def dueDiligenceCompliant (d : Date) (o : Operator) (secondLife : Bool) (x : DueDiligence) :
    Bool :=
  !dueDiligenceApplies d o secondLife ||
    (x.managementSystem && x.riskManagement && x.verified && x.audited && x.annualReport)

/-- Art. 48(1) as amended by Regulation 2025/1561: the obligations moved two years later. -/
theorem dueDiligence_postponed :
    dueDiligenceStart = dueDiligenceStartOriginal.addMonths 24 := by decide

/-! ## Extended producer responsibility (Arts. 3(1)(47) and 56) -/

/-- Art. 3(1)(47): the four ways of being a producer in a Member State. -/
inductive ProducerRoute where
  /-- Point (a): manufactures, or has designed or manufactured, and supplies under its own name. -/
  | ownBrand
  /-- Point (b): resells under its own name batteries of others without their name. -/
  | rebrand
  /-- Point (c): first supplies on a professional basis batteries from another Member State or a
  third country. -/
  | firstSupply
  /-- Point (d): sells by distance contracts directly to end-users. -/
  | distanceSales
  deriving DecidableEq, Repr

/-- Art. 3(1)(47): producer in a Member State; points (a) to (c) need establishment there,
point (d) establishment elsewhere. -/
def isProducer (r : ProducerRoute) (establishedThere : Bool) : Bool :=
  match r with
  | .distanceSales => !establishedThere
  | _ => establishedThere

/-- Art. 56(3): a distance seller must appoint an authorised representative for extended
producer responsibility in each Member State where it sells. -/
def needsEprRepresentative (r : ProducerRoute) (establishedThere : Bool) : Bool :=
  r == .distanceSales && isProducer r establishedThere

/-- Art. 56(4): the costs the producer's financial contributions cover. -/
inductive EprCost where
  /-- Point (a): separate collection, transport and treatment, net of revenues. -/
  | collectionAndTreatment
  /-- Point (b): compositional surveys of mixed municipal waste (Art. 69(5)). -/
  | compositionalSurvey
  /-- Point (c): information on prevention and management (Art. 74). -/
  | information
  /-- Point (d): data gathering and reporting (Art. 75). -/
  | reporting
  deriving DecidableEq, Repr

/-- Art. 56(4): all four costs. -/
def eprCosts : List EprCost := [.collectionAndTreatment, .compositionalSurvey, .information,
  .reporting]

/-- Art. 56(5): the cost sharing for second-life batteries covers points (a), (c) and (d) only. -/
def costSharingCovers (c : EprCost) : Bool := c != .compositionalSurvey

/-! ## Collection targets (Arts. 59(3) and 60(3), Annex XI) -/

/-- Annex XI point 1: collection rate of year 4 = 3 * C4 / (S1 + S2 + S3), in basis points. -/
def collectionRateBp (collected s1 s2 s3 : Nat) : Nat :=
  if s1 + s2 + s3 = 0 then 0 else 3 * collected * 10000 / (s1 + s2 + s3)

/-- Art. 59 and Art. 60: the two streams with a collection rate target. -/
inductive Stream where
  /-- Art. 59: waste portable batteries. -/
  | portable
  /-- Art. 60: waste LMT batteries. -/
  | lmt
  deriving DecidableEq, Repr

/-- Art. 59(3) (45 % by 2023, 63 % by 2027, 73 % by 2030) and Art. 60(3) (51 % by 2028, 61 % by
2031): target for the collection rate of a calendar year, in basis points; 0 when none. -/
def collectionTargetBp : Stream → Nat → Nat
  | .portable, y =>
    if 2030 ≤ y then 7300 else if 2027 ≤ y then 6300 else if 2023 ≤ y then 4500 else 0
  | .lmt, y => if 2031 ≤ y then 6100 else if 2028 ≤ y then 5100 else 0

/-- Arts. 59(3) and 60(3): the target is met for that year. -/
def collectionTargetMet (s : Stream) (year collected s1 s2 s3 : Nat) : Bool :=
  decide (collectionTargetBp s year ≤ collectionRateBp collected s1 s2 s3)

/-- Arts. 59(3) and 60(3): "attain and maintain durably": targets never fall. -/
theorem collectionTarget_mono (s : Stream) {y₁ y₂ : Nat} (h : y₁ ≤ y₂) :
    collectionTargetBp s y₁ ≤ collectionTargetBp s y₂ := by
  cases s <;> simp only [collectionTargetBp] <;> repeat' split
  all_goals omega

/-- Annex XI: collecting more never lowers the rate. -/
theorem collectionRate_mono (c c' s1 s2 s3 : Nat) (h : c ≤ c') :
    collectionRateBp c s1 s2 s3 ≤ collectionRateBp c' s1 s2 s3 := by
  unfold collectionRateBp
  split
  · omega
  · exact Nat.div_le_div_right (by omega)

/-- Art. 59(3), non-vacuity: 46 t collected against 300 t sold over three years is 46 %. -/
theorem collectionRate_example : collectionRateBp 46 100 100 100 = 4600 := by decide

/-! ## Recycling efficiency and recovery of materials (Art. 71, Annex XII) -/

/-- Annex XII Part B: chemistries. -/
inductive Chemistry where
  | leadAcid | lithium | nickelCadmium | other
  deriving DecidableEq, Repr

/-- Annex XII Part B point 1: targets from 31 December 2025, in basis points. -/
def efficiency2025Bp : Chemistry → Nat
  | .leadAcid => 7500
  | .lithium => 6500
  | .nickelCadmium => 8000
  | .other => 5000

/-- Annex XII Part B point 2: targets from 31 December 2030; nickel-cadmium and other batteries
keep the 2025 figures. -/
def efficiency2030Bp : Chemistry → Nat
  | .leadAcid => 8000
  | .lithium => 7000
  | c => efficiency2025Bp c

/-- Annex XII Part B: 31 December 2025. -/
def efficiencyStage1 : Date := ⟨2025, 12, 31⟩

/-- Annex XII Part B: 31 December 2030. -/
def efficiencyStage2 : Date := ⟨2030, 12, 31⟩

/-- Annex XII Part B: recycling efficiency target on date `d`, 0 before the first deadline. -/
def efficiencyTargetBp (d : Date) (c : Chemistry) : Nat :=
  if efficiencyStage2.toDays ≤ d.toDays then efficiency2030Bp c
  else if efficiencyStage1.toDays ≤ d.toDays then efficiency2025Bp c
  else 0

/-- Annex XII Part C: recovered materials. -/
inductive Recovered where
  | cobalt | copper | lead | lithium | nickel
  deriving DecidableEq, Repr

/-- Annex XII Part C point 1: targets from 31 December 2027, in basis points. -/
def recovery2027Bp : Recovered → Nat
  | .lithium => 5000
  | _ => 9000

/-- Annex XII Part C point 2: targets from 31 December 2031, in basis points. -/
def recovery2031Bp : Recovered → Nat
  | .lithium => 8000
  | _ => 9500

/-- Annex XII Part C: 31 December 2027. -/
def recoveryStage1 : Date := ⟨2027, 12, 31⟩

/-- Annex XII Part C: 31 December 2031. -/
def recoveryStage2 : Date := ⟨2031, 12, 31⟩

/-- Annex XII Part C: material recovery target on date `d`, 0 before the first deadline. -/
def recoveryTargetBp (d : Date) (m : Recovered) : Nat :=
  if recoveryStage2.toDays ≤ d.toDays then recovery2031Bp m
  else if recoveryStage1.toDays ≤ d.toDays then recovery2027Bp m
  else 0

/-- Annex XII Part B: the targets never fall over time. -/
theorem efficiencyTarget_mono (c : Chemistry) {d₁ d₂ : Date} (h : d₁ ≤ d₂) :
    efficiencyTargetBp d₁ c ≤ efficiencyTargetBp d₂ c := by
  have h' : d₁.toDays ≤ d₂.toDays := h
  have hs : efficiencyStage1.toDays ≤ efficiencyStage2.toDays := by decide
  have hc : efficiency2025Bp c ≤ efficiency2030Bp c := by cases c <;> decide
  unfold efficiencyTargetBp
  repeat' split
  all_goals omega

/-- Annex XII Part C: the targets never fall over time. -/
theorem recoveryTarget_mono (m : Recovered) {d₁ d₂ : Date} (h : d₁ ≤ d₂) :
    recoveryTargetBp d₁ m ≤ recoveryTargetBp d₂ m := by
  have h' : d₁.toDays ≤ d₂.toDays := h
  have hs : recoveryStage1.toDays ≤ recoveryStage2.toDays := by decide
  have hc : recovery2027Bp m ≤ recovery2031Bp m := by cases m <;> decide
  unfold recoveryTargetBp
  repeat' split
  all_goals omega

/-- Art. 71(1) and (2): the facility accepts every waste battery made available to it for
preparation for re-use, preparation for repurposing or recycling, and recycling meets the Part B
target for a chemistry and the Part C targets for the materials reported, on date `d`. -/
def recyclerCompliant (d : Date) (allAccepted : Bool) (c : Chemistry) (efficiencyBp : Nat)
    (recovery : List (Recovered × Nat)) : Bool :=
  allAccepted && decide (efficiencyTargetBp d c ≤ efficiencyBp) &&
    recovery.all (fun p => decide (recoveryTargetBp d p.1 ≤ p.2))

end EuLaw.Environment.Batteries
