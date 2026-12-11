import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Chemicals.CLP

/-!
# Directive 2012/18/EU (Seveso III) on the control of major-accident hazards involving dangerous
  substances: scope, lower-tier and upper-tier establishments, duties and time limits

Source: Directive 2012/18/EU of the European Parliament and of the Council of 4 July 2012,
OJ L 197, 24.7.2012, p. 1, ELI <http://data.europa.eu/eli/dir/2012/18/oj>, text 32012L0018
as served by CELLAR on 11 December 2026. CELLAR records no amending act and no corrigendum, so
the text used is the original one; "as amended" in the task therefore adds nothing.

The classification is the core of the module. Annex I gives, for each hazard category of Part 1
and each named substance of Part 2, a qualifying quantity for the lower tier (Column 2) and one
for the upper tier (Column 3). Quantities are kept in kilograms (`Nat`): the smallest figure used
here is 0,3 tonnes (phosgene), so no fractions are needed.

Checked figures and rules:
* Art. 2(1): the Directive applies to establishments as defined in Art. 3(1). Art. 2(2) excludes
  (a) military establishments, (b) hazards from ionising radiation, (c) transport and directly
  related temporary storage outside establishments, (d) pipelines outside establishments,
  (e) exploitation of minerals in mines and quarries, (f) offshore exploration and exploitation,
  (g) offshore underground gas storage, (h) waste land-fill sites. The second subparagraph brings
  back, notwithstanding (e) and (h) only, onshore underground gas storage, chemical and thermal
  processing and related storage, and operational tailings disposal facilities.
* Art. 3(2) and (3): lower-tier at or above Column 2 but below Column 3; upper-tier at or above
  Column 3, in both cases where applicable with the summation rule of Note 4 to Annex I.
* Art. 3(5) to (7): new establishments (operation or construction on or after 1 June 2015, or a
  change of scope or tier on or after that date due to modifications), existing establishments
  (within Directive 96/82/EC on 31 May 2015 with the same tier from 1 June 2015), other
  establishments (a change of scope or tier on or after 1 June 2015 for other reasons).
* Annex I, introduction: a substance covered by Part 1 and listed in Part 2 takes the Part 2
  quantities. Part 1 (tonnes, lower / upper): H1 5 / 20; H2 50 / 200; H3 50 / 200; P1a 10 / 50;
  P1b 50 / 200; P2 10 / 50; P3a 150 / 500 (net); P3b 5 000 / 50 000 (net); P4 50 / 200;
  P5a 10 / 50; P5b 50 / 200; P5c 5 000 / 50 000; P6a 10 / 50; P6b 50 / 200; P7 50 / 200;
  P8 50 / 200; E1 100 / 200; E2 200 / 500; O1 100 / 500; O2 100 / 500; O3 50 / 200.
* Annex I, Part 2, the entries modelled (tonnes, lower / upper): 1 ammonium nitrate (Note 13)
  5 000 / 10 000; 2 ammonium nitrate (Note 14) 1 250 / 5 000; 3 ammonium nitrate (Note 15)
  350 / 2 500; 4 ammonium nitrate (Note 16) 10 / 50; 10 chlorine 10 / 25; 14 formaldehyde
  (≥ 90 %) 5 / 50; 15 hydrogen 5 / 50; 18 liquefied flammable gases (including LPG) and natural
  gas 50 / 200; 20 ethylene oxide 5 / 50; 22 methanol 500 / 5 000; 25 oxygen 200 / 2 000;
  27 phosgene 0,3 / 0,75; 34 petroleum products and alternative fuels 2 500 / 25 000;
  35 anhydrous ammonia 50 / 200; 37 hydrogen sulphide 5 / 20; 41 sodium hypochlorite mixtures
  200 / 500; 42 propylamine (Note 21) 500 / 2 000.
* Note 3 to Annex I: the quantities are the maximum present or likely to be present at any one
  time; a substance at no more than 2 % of the relevant qualifying quantity is ignored for the
  total if its location cannot initiate a major accident elsewhere in the establishment.
* Note 4: where no single substance reaches its qualifying quantity, the establishment is covered
  if the sum of q/Q (Column 3 for upper-tier, Column 2 for lower-tier) is at least 1, computed
  separately for (a) health hazards (H1 to H3 and Part 2 substances in acute toxicity 1, 2 or 3
  inhalation or STOT SE 1), (b) physical hazards (P1 to P8 and the corresponding Part 2
  substances) and (c) environmental hazards (E1, E2 and Part 2 substances in aquatic acute 1,
  chronic 1 or chronic 2). The Directive applies where any of the three sums is at least 1.
* Note 6: a substance with several classifications takes the lowest qualifying quantity; for
  Note 4, the lowest quantity within each group. Note 7: acute toxic category 3 oral falls under
  H2 where neither an inhalation nor a dermal classification can be derived. Note 21: for the
  substances it marks, the lowest quantity applies where the substance falls within P5a or P5b.
* Art. 7(2) and (3): notification a reasonable period before construction, operation or the
  modification for new establishments, otherwise within one year from the date from which the
  Directive applies to the establishment; not required if an unchanged compliant notification
  was sent before 1 June 2015.
* Art. 8(2) to (5): the MAPP on the same time limits as Art. 7(2), reviewed at least every five
  years; implemented through a safety management system under Annex III, which lower-tier
  establishments may replace by other appropriate means.
* Art. 10(1), (3) to (5): safety report for upper-tier establishments: a reasonable period before
  construction or operation for new establishments, by 1 June 2016 for existing upper-tier
  establishments, two years from the date of application for other establishments; reviewed at
  least every five years.
* Art. 11: review on a modification with significant consequences or one that changes the tier.
* Art. 12(1), (2), (6) and (8): internal emergency plan and information for the external plan
  (upper-tier), before the start of operation for new establishments, by 1 June 2016 for existing
  upper-tier establishments (unless compliant and unchanged), two years for others; the external
  plan within two years of receipt of the information, unless the competent authority decides it
  is not needed; plans reviewed and tested at intervals of no longer than three years.
* Art. 14(2): active information to persons likely to be affected by an upper-tier establishment,
  supplied at least every five years.
* Art. 18(2): Member States inform the Commission of a major accident at the latest within one
  year of the date of the accident.
* Art. 19(1): prohibition of use where the measures are seriously deficient (mandatory), or where
  the notification, reports or other information were not submitted in time (optional).
* Art. 20(4), (7) and (8): the period between two site visits does not exceed one year for
  upper-tier and three years for lower-tier establishments, unless the inspection programme is
  based on a systematic appraisal (this exception covers both tiers); conclusions within four
  months after each inspection; an additional inspection within six months after an important
  case of non-compliance.
* Art. 21(2): Member State reports by 30 September 2019 and every four years thereafter.
  Art. 29(1): Commission reports by 30 September 2020 and every four years thereafter.
* Art. 30 and Art. 31(1): Art. 30 (heavy fuel oils added to Directive 96/82/EC) transposed by
  14 February 2014 and applied from 15 February 2014; the rest by 31 May 2015, applied from
  1 June 2015. Art. 32(1): Directive 96/82/EC repealed with effect from 1 June 2015.
* Art. 33: entry into force on the twentieth day following publication (24 July 2012), so
  13 August 2012, the date from which Art. 26(2) counts the delegation of power.

Differences from the figures given with the task: the three-year interval for reviewing and
testing emergency plans is in Art. 12(6), not Art. 13 (which concerns land-use planning); the
systematic-appraisal exception of Art. 20(4) applies to both tiers; CELLAR records no amending
act.

Not modelled: Art. 1, Art. 4 (Commission assessment), Arts. 5 and 6, Art. 9 (domino effects),
the content of the notification, safety report and plans (Arts. 7(1), 10(1)-(2), Annexes II to
IV), Art. 13 (land-use planning), Arts. 15 to 17, the contents of Art. 18(1), Arts. 22 to 28,
Art. 34, Annexes V to VII, the Part 2 entries not listed above, and the technical criteria of
Notes 2, 5 and 8 to 20 (inputs: the Part 1 categories and the Part 2 entry of each substance).

Assumptions:
* The Part 1 categories of each substance are an input: they follow from its classification
  under Regulation (EC) No 1272/2008, which the Directive does not reproduce. `Category.ofCLP`
  derives the health and environmental categories from `EuLaw.Chemicals.CLP.Hazard`; the CLP
  type does not separate flammable gases, aerosols and liquids, so physical categories are given
  directly. Group membership of a Part 2 substance for Note 4 is read from the Part 1 categories
  it falls within (H1 to H3 for (a), P1 to P8 for (b), E1 and E2 for (c)); the H2 entry and
  Note 4(a) coincide except for Note 7, which is applied to both.
* A Part 2 substance uses its Part 2 quantities in every group it belongs to (Annex I,
  introduction), with the Note 21 minimum where it applies. A Part 2 substance outside the three
  groups, and any substance in section O, counts only on its own.
* The Note 3 2 % rule is applied with the qualifying quantity of the tier being tested; whether
  the location can initiate a major accident elsewhere is an input.
* Periods counted from an event (one, two, three and five years; four and six months) follow
  Regulation (EEC, Euratom) No 1182/71 (the day of the event does not count; a period ending on
  a Saturday, Sunday or public holiday ends on the next working day). The six months of
  Art. 20(8) run from the inspection that found the non-compliance.
* The "reasonable period" before construction, operation or modification is not a date; it is a
  separate kind of deadline.
* The status of Art. 3(5) to (7) is computed from the start of operation or construction and an
  input saying whether, and why, the establishment came within scope or changed tier on or after
  1 June 2015; such a change decides the status (Art. 3(5)(b) or 3(7)) even for a site built
  after that date; an establishment with no such change is new if it entered into operation or
  was constructed on or after 1 June 2015, and otherwise is taken to have been within Directive
  96/82/EC on 31 May 2015 with the same tier.

Pending proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.Environment.Seveso

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Scope (Art. 2) -/

/-- Art. 2(2), first subparagraph, points (a) to (h): the exclusions. -/
inductive Exclusion where
  /-- Point (a): military establishments, installations or storage facilities. -/
  | military
  /-- Point (b): hazards created by ionising radiation originating from substances. -/
  | ionisingRadiation
  /-- Point (c): transport and directly related intermediate temporary storage outside
      establishments, including loading and unloading. -/
  | transport
  /-- Point (d): transport in pipelines, including pumping stations, outside establishments. -/
  | pipeline
  /-- Point (e): exploration, extraction and processing of minerals in mines and quarries. -/
  | mining
  /-- Point (f): offshore exploration and exploitation of minerals, including hydrocarbons. -/
  | offshore
  /-- Point (g): storage of gas at underground offshore sites. -/
  | offshoreGasStorage
  /-- Point (h): waste land-fill sites, including underground waste storage. -/
  | landfill
  deriving DecidableEq, Repr

/-- Art. 2(2), second subparagraph: the activities included notwithstanding points (e) and (h). -/
inductive Reinclusion where
  /-- Onshore underground gas storage in natural strata, aquifers, salt cavities and disused
      mines. -/
  | onshoreGasStorage
  /-- Chemical and thermal processing operations and related storage involving dangerous
      substances. -/
  | processing
  /-- Operational tailings disposal facilities, including tailing ponds or dams, containing
      dangerous substances. -/
  | tailings
  deriving DecidableEq, Repr

/-- Art. 2: whether a site falls within the scope, given the exclusion that would apply to it (if
    any) and whether it is one of the activities of the second subparagraph of Art. 2(2), which
    override points (e) and (h) only. -/
def inScope (e : Option Exclusion) (r : Option Reinclusion) : Bool :=
  match e with
  | none => true
  | some .mining | some .landfill => r.isSome
  | some _ => false

/-- Art. 2(2): the reinclusion does not override points (a) to (d), (f) and (g). -/
theorem reinclusion_only_mining_landfill (e : Exclusion) (r : Option Reinclusion)
    (h : inScope (some e) r = true) : e = .mining ∨ e = .landfill := by
  cases e <;> simp_all [inScope]

/-- Art. 2(2), second subparagraph: onshore gas storage in a disused mine is within scope. -/
theorem onshore_storage_in_mine : inScope (some .mining) (some .onshoreGasStorage) = true := rfl

/-! ## Annex I, Part 1: hazard categories -/

/-- Art. 3(2) and (3): the two tiers, by Column 2 (lower-tier) or Column 3 (upper-tier) of
    Annex I. -/
inductive Tier where
  /-- Art. 3(2): lower-tier establishment. -/
  | lower
  /-- Art. 3(3): upper-tier establishment. -/
  | upper
  deriving DecidableEq, Repr

/-- Annex I, Part 1, Column 1: the hazard categories of sections H, P, E and O. -/
inductive Category where
  | H1 | H2 | H3
  | P1a | P1b | P2 | P3a | P3b | P4 | P5a | P5b | P5c | P6a | P6b | P7 | P8
  | E1 | E2
  | O1 | O2 | O3
  deriving DecidableEq, Repr

/-- Annex I, Part 1, Columns 2 and 3: the qualifying quantities in kilograms (lower, upper).
    The Annex gives tonnes; P3a and P3b are net quantities. -/
def Category.quantities : Category → Nat × Nat
  | .H1 => (5000, 20000)
  | .H2 => (50000, 200000)
  | .H3 => (50000, 200000)
  | .P1a => (10000, 50000)
  | .P1b => (50000, 200000)
  | .P2 => (10000, 50000)
  | .P3a => (150000, 500000)
  | .P3b => (5000000, 50000000)
  | .P4 => (50000, 200000)
  | .P5a => (10000, 50000)
  | .P5b => (50000, 200000)
  | .P5c => (5000000, 50000000)
  | .P6a => (10000, 50000)
  | .P6b => (50000, 200000)
  | .P7 => (50000, 200000)
  | .P8 => (50000, 200000)
  | .E1 => (100000, 200000)
  | .E2 => (200000, 500000)
  | .O1 => (100000, 500000)
  | .O2 => (100000, 500000)
  | .O3 => (50000, 200000)

/-- Annex I, Part 1: the qualifying quantity of a category for a tier (Column 2 or 3), in kg. -/
def Category.qq (c : Category) : Tier → Nat
  | .lower => c.quantities.1
  | .upper => c.quantities.2

/-- Annex I, Note 4(a) to (c): the three groups summed separately. -/
inductive Group where
  /-- Note 4(a): health hazards. -/
  | health
  /-- Note 4(b): physical hazards. -/
  | physical
  /-- Note 4(c): environmental hazards. -/
  | environmental
  deriving DecidableEq, Repr

/-- Annex I, Note 4(a) to (c): sections H, P and E join a group; section O ("other hazards")
    joins none. -/
def Category.group : Category → Option Group
  | .H1 | .H2 | .H3 => some .health
  | .P1a | .P1b | .P2 | .P3a | .P3b | .P4 | .P5a | .P5b | .P5c | .P6a | .P6b | .P7 | .P8 =>
    some .physical
  | .E1 | .E2 => some .environmental
  | .O1 | .O2 | .O3 => none

/-- Annex I, Part 1: every category has a positive lower quantity not above its upper one. -/
theorem Category.wf (c : Category) : 0 < c.qq .lower ∧ c.qq .lower ≤ c.qq .upper := by
  cases c <;> decide

/-- Annex I, Part 1 and Note 7: the health and environmental categories that follow from a
    classification under Regulation (EC) No 1272/2008. H1 is acute toxicity category 1 (any
    route); H2 is category 2 (any route) or category 3 by inhalation, or category 3 oral where
    `note7` (neither an inhalation nor a dermal classification can be derived); H3 is STOT SE
    category 1; E1 is aquatic acute 1 or chronic 1; E2 is chronic 2. -/
def Category.ofCLP (note7 : Bool) : EuLaw.Chemicals.CLP.Hazard → List Category
  | .acuteTox _ .cat1 => [.H1]
  | .acuteTox _ .cat2 => [.H2]
  | .acuteTox .gas .cat3 | .acuteTox .vapour .cat3 | .acuteTox .dustMist .cat3 => [.H2]
  | .acuteTox .oral .cat3 => if note7 then [.H2] else []
  | .stotSE 1 => [.H3]
  | .aquaticAcute1 => [.E1]
  | .aquaticChronic .c1 => [.E1]
  | .aquaticChronic .c2 => [.E2]
  | _ => []

/-- Annex I, Part 1: the categories of a substance from all its CLP classifications. -/
def Category.ofCLPList (note7 : Bool) (hs : List EuLaw.Chemicals.CLP.Hazard) : List Category :=
  hs.flatMap (Category.ofCLP note7)

/-! ## Annex I, Part 2: named substances -/

/-- Annex I, Part 2: the named dangerous substances modelled (entry numbers in `Named.entry`). -/
inductive Named where
  | ammoniumNitrate13 | ammoniumNitrate14 | ammoniumNitrate15 | ammoniumNitrate16
  | chlorine | formaldehyde | hydrogen | liquefiedFlammableGas | ethyleneOxide | methanol
  | oxygen | phosgene | petroleumProducts | anhydrousAmmonia | hydrogenSulphide
  | sodiumHypochlorite | propylamine
  deriving DecidableEq, Repr

/-- Annex I, Part 2, Column 1: the entry number. -/
def Named.entry : Named → Nat
  | .ammoniumNitrate13 => 1
  | .ammoniumNitrate14 => 2
  | .ammoniumNitrate15 => 3
  | .ammoniumNitrate16 => 4
  | .chlorine => 10
  | .formaldehyde => 14
  | .hydrogen => 15
  | .liquefiedFlammableGas => 18
  | .ethyleneOxide => 20
  | .methanol => 22
  | .oxygen => 25
  | .phosgene => 27
  | .petroleumProducts => 34
  | .anhydrousAmmonia => 35
  | .hydrogenSulphide => 37
  | .sodiumHypochlorite => 41
  | .propylamine => 42

/-- Annex I, Part 2, Columns 2 and 3: the qualifying quantities in kilograms (lower, upper). -/
def Named.quantities : Named → Nat × Nat
  | .ammoniumNitrate13 => (5000000, 10000000)
  | .ammoniumNitrate14 => (1250000, 5000000)
  | .ammoniumNitrate15 => (350000, 2500000)
  | .ammoniumNitrate16 => (10000, 50000)
  | .chlorine => (10000, 25000)
  | .formaldehyde => (5000, 50000)
  | .hydrogen => (5000, 50000)
  | .liquefiedFlammableGas => (50000, 200000)
  | .ethyleneOxide => (5000, 50000)
  | .methanol => (500000, 5000000)
  | .oxygen => (200000, 2000000)
  | .phosgene => (300, 750)
  | .petroleumProducts => (2500000, 25000000)
  | .anhydrousAmmonia => (50000, 200000)
  | .hydrogenSulphide => (5000, 20000)
  | .sodiumHypochlorite => (200000, 500000)
  | .propylamine => (500000, 2000000)

/-- Annex I, Part 2: the qualifying quantity of a named substance for a tier, in kg. -/
def Named.qq (n : Named) : Tier → Nat
  | .lower => n.quantities.1
  | .upper => n.quantities.2

/-- Annex I, Note 21: the Part 2 entries it marks (of those modelled, entry 42). -/
def Named.note21 : Named → Bool
  | .propylamine => true
  | _ => false

/-- Annex I, Part 2: every modelled entry has a positive lower quantity not above its upper one. -/
theorem Named.wf (n : Named) : 0 < n.qq .lower ∧ n.qq .lower ≤ n.qq .upper := by
  cases n <;> decide

/-- Annex I, introduction and Note 21: the quantity of a named substance given its Part 1
    categories. Part 2 prevails, save that a Note 21 substance in P5a or P5b takes the lowest
    quantity. -/
def Named.qqFor (n : Named) (cs : List Category) (t : Tier) : Nat :=
  if n.note21 then
    if cs.contains .P5a then min (n.qq t) (Category.P5a.qq t)
    else if cs.contains .P5b then min (n.qq t) (Category.P5b.qq t)
    else n.qq t
  else n.qq t

/-- Helper for Annex I, Note 21: the quantities stay ordered. -/
theorem Named.qqFor_wf (n : Named) (cs : List Category) :
    0 < n.qqFor cs .lower ∧ n.qqFor cs .lower ≤ n.qqFor cs .upper := by
  have hn := Named.wf n
  have ha := Category.wf .P5a
  have hb := Category.wf .P5b
  unfold Named.qqFor
  split
  · split
    · omega
    · split <;> omega
  · omega

/-! ## Items and the individual test -/

/-- Art. 3(10) and Annex I: a dangerous substance is either listed in Part 2 or covered by
    Part 1 only. -/
inductive Substance where
  /-- Listed in Part 2. -/
  | named (n : Named)
  /-- Covered by Part 1 only. -/
  | unnamed
  deriving DecidableEq, Repr

/-- Annex I, Note 3: one dangerous substance present in the establishment, with the Part 1
    categories it falls within, its maximum quantity present or likely to be present at any one
    time (kg), and whether its location is such that it cannot initiate a major accident
    elsewhere in the establishment. -/
structure Item where
  /-- Part 2 entry, or Part 1 only. -/
  substance : Substance
  /-- Part 1 categories the substance falls within. -/
  categories : List Category
  /-- Maximum quantity at any one time, in kg. -/
  qty : Nat
  /-- Note 3: location unable to act as initiator of a major accident elsewhere. -/
  isolated : Bool
  deriving DecidableEq, Repr

/-- Helper for Annex I, Note 6: the lowest quantity over a non-empty list of categories. -/
def minQQ (t : Tier) (c : Category) : List Category → Nat
  | [] => c.qq t
  | d :: r => min (c.qq t) (minQQ t d r)

/-- Helper for Annex I, Note 6: the minimum keeps the quantities ordered. -/
theorem minQQ_wf (c : Category) (r : List Category) :
    0 < minQQ .lower c r ∧ minQQ .lower c r ≤ minQQ .upper c r := by
  induction r generalizing c with
  | nil => exact Category.wf c
  | cons d r ih =>
    have h1 := Category.wf c
    have h2 := ih d
    simp only [minQQ]
    omega

/-- Annex I, introduction and Note 6: the quantity against which a substance is tested on its
    own; `none` for a substance in no category and not listed in Part 2. -/
def individualQQ (s : Substance) (cs : List Category) (t : Tier) : Option Nat :=
  match s, cs with
  | .named n, cs => some (n.qqFor cs t)
  | .unnamed, [] => none
  | .unnamed, c :: r => some (minQQ t c r)

/-- Art. 3(2) and (3): a single substance present at or above its qualifying quantity. -/
def Item.reachesAlone (t : Tier) (i : Item) : Bool :=
  (individualQQ i.substance i.categories t).any (fun q => decide (q ≤ i.qty))

/-! ## Note 4: the summation rule -/

/-- Annex I, Note 4: one term of a sum, with its lower (Column 2) and upper (Column 3)
    quantities in kg. -/
structure Holding where
  /-- Quantity present, kg. -/
  qty : Nat
  /-- Note 3 location condition. -/
  isolated : Bool
  /-- Column 2 quantity. -/
  ql : Nat
  /-- Column 3 quantity. -/
  qu : Nat
  deriving DecidableEq, Repr

/-- Annex I, Note 4: QL (lower) or QU (upper). -/
def Holding.qq (h : Holding) : Tier → Nat
  | .lower => h.ql
  | .upper => h.qu

/-- Annex I, Note 3: the quantity counted. A substance at no more than 2 % of the relevant
    qualifying quantity (`qty * 50 ≤ Q`) is ignored if its location cannot initiate a major
    accident elsewhere. -/
def Holding.counted (h : Holding) (t : Tier) : Nat :=
  match h.isolated with
  | true => if h.qty * 50 ≤ h.qq t then 0 else h.qty
  | false => h.qty

/-- Helper for Annex I, Note 4: well-formed quantities (positive lower, not above upper). -/
def Holding.WF (h : Holding) : Prop := 0 < h.ql ∧ h.ql ≤ h.qu

/-- Helper for Annex I, Note 4: the common denominator, the product of the quantities. -/
def denom (t : Tier) : List Holding → Nat
  | [] => 1
  | h :: l => h.qq t * denom t l

/-- Helper for Annex I, Note 4: the sum of q/Q multiplied by `D`, exact when every Q divides
    `D`. -/
def scaled (t : Tier) (D : Nat) : List Holding → Nat
  | [] => 0
  | h :: l => h.counted t * (D / h.qq t) + scaled t D l

/-- Annex I, Note 4: q1/Q1 + q2/Q2 + ... ≥ 1, decided as `D ≤ Σ qᵢ·(D/Qᵢ)` with `D` the
    product of the quantities. -/
def sumReaches (t : Tier) (l : List Holding) : Bool :=
  decide (denom t l ≤ scaled t (denom t l) l)

/-- Helper for Annex I, Note 4: every quantity divides the denominator. -/
theorem dvd_denom (t : Tier) {h : Holding} {l : List Holding} (hm : h ∈ l) :
    h.qq t ∣ denom t l := by
  induction l with
  | nil => cases hm
  | cons x l ih =>
    simp only [denom]
    cases hm with
    | head => exact Nat.dvd_mul_right _ _
    | tail _ hm' => exact Nat.dvd_trans (ih hm') (Nat.dvd_mul_left _ _)

/-- Helper for Annex I, Note 4: well-formed quantities are positive. -/
theorem Holding.qq_pos (h : Holding) (hw : h.WF) (t : Tier) : 0 < h.qq t := by
  obtain ⟨h1, h2⟩ := hw
  cases t <;> simp only [Holding.qq] <;> omega

/-- Helper for Annex I, Note 4: the denominator is positive. -/
theorem denom_pos (t : Tier) (l : List Holding) (hw : ∀ h ∈ l, h.WF) : 0 < denom t l := by
  induction l with
  | nil => simp [denom]
  | cons h l ih =>
    simp only [denom]
    exact Nat.mul_pos (h.qq_pos (hw h (by simp)) t) (ih (fun x hx => hw x (by simp [hx])))

/-- Helper for Annex I, Note 4: scaling the denominator scales the sum (the sum of q/Q does
    not depend on the common multiple chosen). -/
theorem scaled_mul (t : Tier) (k D : Nat) (l : List Holding) (hd : ∀ h ∈ l, h.qq t ∣ D) :
    scaled t (k * D) l = k * scaled t D l := by
  induction l with
  | nil => simp [scaled]
  | cons h l ih =>
    simp only [scaled]
    rw [Nat.mul_div_assoc k (hd h (by simp)), ih (fun x hx => hd x (by simp [hx])),
      Nat.mul_add, Nat.mul_left_comm (h.counted t) k (D / h.qq t)]

/-- Helper for Annex I, Note 3: a quantity ignored for the lower tier is ignored for the upper
    tier. -/
theorem Holding.counted_upper_le_lower (h : Holding) (hw : h.WF) :
    h.counted .upper ≤ h.counted .lower := by
  rcases h with ⟨q, iso, ql, qu⟩
  obtain ⟨h1, h2⟩ := hw
  simp only at h1 h2
  cases iso
  · simp [Holding.counted]
  · simp only [Holding.counted, Holding.qq]
    by_cases ha : q * 50 ≤ qu <;> by_cases hb : q * 50 ≤ ql <;> simp [ha, hb] <;> omega

/-- Helper for Annex I, Note 4: each term for Column 3 is at most the term for Column 2. -/
theorem scaled_upper_le_lower (D : Nat) (l : List Holding) (hw : ∀ h ∈ l, h.WF) :
    scaled .upper D l ≤ scaled .lower D l := by
  induction l with
  | nil => simp [scaled]
  | cons h l ih =>
    simp only [scaled, Holding.qq]
    have hh := hw h (by simp)
    have h1 := h.counted_upper_le_lower hh
    have h2 : D / h.qu ≤ D / h.ql := Nat.div_le_div_left hh.2 hh.1
    exact Nat.add_le_add (Nat.mul_le_mul h1 h2) (ih (fun x hx => hw x (by simp [hx])))

/-- Annex I, Note 4: a sum reaching 1 with the Column 3 quantities reaches 1 with the Column 2
    quantities. -/
theorem sumReaches_upper_lower (l : List Holding) (hw : ∀ h ∈ l, h.WF)
    (hu : sumReaches .upper l = true) : sumReaches .lower l = true := by
  simp only [sumReaches, decide_eq_true_eq] at hu ⊢
  have hU := denom_pos .upper l hw
  have e1 := scaled_mul .upper (denom .lower l) (denom .upper l) l
    (fun h hm => dvd_denom .upper hm)
  have e2 := scaled_mul .lower (denom .upper l) (denom .lower l) l
    (fun h hm => dvd_denom .lower hm)
  have m := scaled_upper_le_lower (denom .lower l * denom .upper l) l hw
  have c1 : denom .lower l * denom .upper l ≤
      denom .lower l * scaled .upper (denom .upper l) l := Nat.mul_le_mul_left _ hu
  rw [← e1] at c1
  have c2 := Nat.le_trans c1 m
  rw [Nat.mul_comm (denom .lower l) (denom .upper l), e2] at c2
  exact Nat.le_of_mul_le_mul_left c2 hU

/-- Helper for Annex I, Note 4: pointwise larger quantities with the same thresholds. -/
def LeQty : List Holding → List Holding → Prop
  | [], [] => True
  | a :: s, b :: t =>
    a.isolated = b.isolated ∧ a.ql = b.ql ∧ a.qu = b.qu ∧ a.qty ≤ b.qty ∧ LeQty s t
  | _, _ => False

/-- Helper for Annex I, Note 4: the denominator depends only on the thresholds. -/
theorem denom_eq_of_le (t : Tier) {l l' : List Holding} (h : LeQty l l') :
    denom t l = denom t l' := by
  induction l generalizing l' with
  | nil => cases l' with
    | nil => rfl
    | cons _ _ => exact absurd h id
  | cons a l ih => cases l' with
    | nil => exact absurd h id
    | cons b l' =>
      obtain ⟨_, hl, hu, _, hr⟩ := h
      have hq : a.qq t = b.qq t := by cases t <;> simp [Holding.qq, hl, hu]
      simp only [denom, hq, ih hr]

/-- Helper for Annex I, Note 3: the counted quantity grows with the quantity present. -/
theorem Holding.counted_mono (t : Tier) (a b : Holding) (hi : a.isolated = b.isolated)
    (hl : a.ql = b.ql) (hu : a.qu = b.qu) (hq : a.qty ≤ b.qty) : a.counted t ≤ b.counted t := by
  rcases a with ⟨qa, ia, la, ua⟩
  rcases b with ⟨qb, ib, lb, ub⟩
  simp only at hi hl hu hq
  subst hi hl hu
  cases ia
  · cases t <;> simp only [Holding.counted] <;> omega
  · cases t
    · simp only [Holding.counted, Holding.qq]
      by_cases ha : qa * 50 ≤ la <;> by_cases hb : qb * 50 ≤ la <;> simp [ha, hb] <;> omega
    · simp only [Holding.counted, Holding.qq]
      by_cases ha : qa * 50 ≤ ua <;> by_cases hb : qb * 50 ≤ ua <;> simp [ha, hb] <;> omega

/-- Helper for Annex I, Note 4: the scaled sum grows with the quantities. -/
theorem scaled_mono (t : Tier) (D : Nat) {l l' : List Holding} (h : LeQty l l') :
    scaled t D l ≤ scaled t D l' := by
  induction l generalizing l' with
  | nil => cases l' with
    | nil => exact Nat.le_refl _
    | cons _ _ => exact absurd h id
  | cons a l ih => cases l' with
    | nil => exact absurd h id
    | cons b l' =>
      obtain ⟨hi, hl, hu, hq, hr⟩ := h
      have hqq : a.qq t = b.qq t := by cases t <;> simp [Holding.qq, hl, hu]
      simp only [scaled, hqq]
      exact Nat.add_le_add (Nat.mul_le_mul (Holding.counted_mono t a b hi hl hu hq)
        (Nat.le_refl _)) (ih hr)

/-- Annex I, Note 4: the summation rule is monotone in the quantities present. -/
theorem sumReaches_mono (t : Tier) {l l' : List Holding} (h : LeQty l l')
    (hs : sumReaches t l = true) : sumReaches t l' = true := by
  simp only [sumReaches, decide_eq_true_eq] at hs ⊢
  rw [← denom_eq_of_le t h]
  exact Nat.le_trans hs (scaled_mono t _ h)

/-- Annex I, Note 4: adding a substance to a group never makes the sum fall below 1. -/
theorem sumReaches_cons (t : Tier) (h : Holding) (l : List Holding)
    (hs : sumReaches t l = true) : sumReaches t (h :: l) = true := by
  simp only [sumReaches, decide_eq_true_eq] at hs ⊢
  simp only [denom, scaled]
  rw [scaled_mul t (h.qq t) (denom t l) l (fun x hx => dvd_denom t hx)]
  exact Nat.le_trans (Nat.mul_le_mul_left _ hs) (Nat.le_add_left _ _)

/-- Helper for Annex I, Note 4: a single term is at most the sum. -/
theorem term_le_scaled (t : Tier) (D : Nat) {h : Holding} {l : List Holding} (hm : h ∈ l) :
    h.counted t * (D / h.qq t) ≤ scaled t D l := by
  induction l with
  | nil => cases hm
  | cons x l ih =>
    simp only [scaled]
    cases hm with
    | head => exact Nat.le_add_right _ _
    | tail _ hm' => exact Nat.le_trans (ih hm') (Nat.le_add_left _ _)

/-- Annex I, Note 4: a substance at or above its own qualifying quantity already makes the sum
    of its group reach 1, so the individual test and the summation agree on it. -/
theorem sumReaches_of_mem (t : Tier) {h : Holding} {l : List Holding} (hm : h ∈ l)
    (hpos : 0 < h.qq t) (hq : h.qq t ≤ h.qty) : sumReaches t l = true := by
  simp only [sumReaches, decide_eq_true_eq]
  have hc : h.counted t = h.qty := by
    rcases h with ⟨q, iso, ql, qu⟩
    cases iso
    · rfl
    · simp only [Holding.counted] at hq hpos ⊢
      split <;> omega
  have hd := dvd_denom t hm
  have ht := term_le_scaled t (denom t l) hm
  rw [hc] at ht
  have e : h.qq t * (denom t l / h.qq t) = denom t l := Nat.mul_div_cancel' hd
  calc denom t l = h.qq t * (denom t l / h.qq t) := e.symm
    _ ≤ h.qty * (denom t l / h.qq t) := Nat.mul_le_mul_right _ hq
    _ ≤ scaled t (denom t l) l := ht

/-! ## Classification of an establishment -/

/-- Annex I, Note 4: the Part 1 categories of a list that belong to a group. -/
def inGroup (g : Group) (cs : List Category) : List Category :=
  cs.filter (fun c => c.group == some g)

/-- Annex I, Notes 4 and 6: the (lower, upper) quantities with which a substance enters the sum
    of a group, or `none` if it is not in the group. A Part 2 substance keeps its Part 2
    quantities; a Part 1 substance takes the lowest quantity of its categories within the
    group. -/
def thresholds (g : Group) (s : Substance) (cs : List Category) : Option (Nat × Nat) :=
  match s, inGroup g cs with
  | _, [] => none
  | .named n, _ => some (n.qqFor cs .lower, n.qqFor cs .upper)
  | .unnamed, c :: r => some (minQQ .lower c r, minQQ .upper c r)

/-- Annex I, Note 4: the term an item contributes to the sum of a group. -/
def Item.holding (g : Group) (i : Item) : Option Holding :=
  (thresholds g i.substance i.categories).map (fun p => ⟨i.qty, i.isolated, p.1, p.2⟩)

/-- Annex I, Note 4: the terms of a group. -/
def groupHoldings (g : Group) (items : List Item) : List Holding :=
  items.filterMap (Item.holding g)

/-- Annex I, Note 4(a) to (c): the three groups. -/
def allGroups : List Group := [.health, .physical, .environmental]

/-- Art. 3(2) and (3) with Annex I, Note 4: the establishment reaches the quantities of a tier,
    either by one substance alone or by one of the three sums. -/
def reaches (t : Tier) (items : List Item) : Bool :=
  items.any (Item.reachesAlone t) || allGroups.any (fun g => sumReaches t (groupHoldings g items))

/-- Art. 3(1) to (3): the tier of an establishment, `none` if below the Column 2 quantities.
    Lower-tier means at or above Column 2 but below Column 3. -/
def classify (items : List Item) : Option Tier :=
  if reaches .upper items then some .upper
  else if reaches .lower items then some .lower
  else none

/-- Helper for Annex I, Note 4: every term built from an item is well formed. -/
theorem holding_wf (g : Group) (i : Item) (h : Holding) (hh : i.holding g = some h) : h.WF := by
  unfold Item.holding thresholds at hh
  split at hh
  · simp at hh
  · simp only [Option.map_some, Option.some.injEq] at hh
    subst hh
    exact Named.qqFor_wf _ _
  · simp only [Option.map_some, Option.some.injEq] at hh
    subst hh
    exact minQQ_wf _ _

/-- Helper for Annex I, Note 4: the terms of a group are well formed. -/
theorem groupHoldings_wf (g : Group) (items : List Item) : ∀ h ∈ groupHoldings g items, h.WF := by
  intro h hm
  simp only [groupHoldings, List.mem_filterMap] at hm
  obtain ⟨i, _, hi⟩ := hm
  exact holding_wf g i h hi

/-- Art. 3(2) and (3): a substance reaching Column 3 on its own reaches Column 2. -/
theorem reachesAlone_upper_lower (i : Item) (h : i.reachesAlone .upper = true) :
    i.reachesAlone .lower = true := by
  rcases i with ⟨s, cs, q, iso⟩
  cases s with
  | named n =>
    have := Named.qqFor_wf n cs
    simp only [Item.reachesAlone, individualQQ, Option.any_some, decide_eq_true_eq] at h ⊢
    omega
  | unnamed =>
    cases cs with
    | nil => simp [Item.reachesAlone, individualQQ] at h
    | cons c r =>
      have := minQQ_wf c r
      simp only [Item.reachesAlone, individualQQ, Option.any_some, decide_eq_true_eq] at h ⊢
      omega

/-- Art. 3(2) and (3): reaching the upper-tier quantities implies reaching the lower-tier
    quantities, for single substances and for each sum of Note 4. -/
theorem reaches_upper_lower (items : List Item) (h : reaches .upper items = true) :
    reaches .lower items = true := by
  simp only [reaches, Bool.or_eq_true, List.any_eq_true] at h ⊢
  rcases h with ⟨i, hi, hr⟩ | ⟨g, hg, hs⟩
  · exact Or.inl ⟨i, hi, reachesAlone_upper_lower i hr⟩
  · exact Or.inr ⟨g, hg, sumReaches_upper_lower _ (groupHoldings_wf g items) hs⟩

/-- Art. 3(3): an establishment is upper-tier exactly when it reaches Column 3. -/
theorem classify_upper_iff (items : List Item) :
    classify items = some .upper ↔ reaches .upper items = true := by
  unfold classify
  constructor
  · intro h
    split at h
    · assumption
    · split at h <;> simp at h
  · intro h
    simp [h]

/-- Art. 3(2): an establishment is lower-tier exactly when it reaches Column 2 but not
    Column 3. -/
theorem classify_lower_iff (items : List Item) :
    classify items = some .lower ↔
      (reaches .lower items = true ∧ reaches .upper items = false) := by
  unfold classify
  cases hu : reaches .upper items <;> cases hl : reaches .lower items <;> simp

/-- Arts. 2(1) and 3(1) to (3): an establishment outside both tiers reaches neither column. -/
theorem classify_none_iff (items : List Item) :
    classify items = none ↔ reaches .lower items = false := by
  unfold classify
  cases hu : reaches .upper items <;> cases hl : reaches .lower items <;> simp
  have := reaches_upper_lower items hu
  simp_all

/-- Art. 3(2) and (3): the tiers are exclusive. -/
theorem tiers_exclusive (items : List Item) :
    ¬ (classify items = some .upper ∧ classify items = some .lower) := by
  intro ⟨h1, h2⟩
  rw [h1] at h2
  cases h2

/-- Helper for Art. 3: a rank for the order none < lower-tier < upper-tier. -/
def rank : Option Tier → Nat
  | none => 0
  | some .lower => 1
  | some .upper => 2

/-- Helper for Annex I, Note 4: pointwise larger quantities of the same substances. -/
def ItemsLe : List Item → List Item → Prop
  | [], [] => True
  | a :: s, b :: t =>
    a.substance = b.substance ∧ a.categories = b.categories ∧ a.isolated = b.isolated ∧
      a.qty ≤ b.qty ∧ ItemsLe s t
  | _, _ => False

/-- Helper for Art. 3: a larger quantity of the same substance still reaches alone. -/
theorem reachesAlone_mono (t : Tier) (a b : Item) (hs : a.substance = b.substance)
    (hc : a.categories = b.categories) (hq : a.qty ≤ b.qty) (h : a.reachesAlone t = true) :
    b.reachesAlone t = true := by
  simp only [Item.reachesAlone] at h ⊢
  rw [← hs, ← hc]
  cases hx : individualQQ a.substance a.categories t with
  | none => simp [hx] at h
  | some q =>
    simp only [hx, Option.any_some, decide_eq_true_eq] at h ⊢
    omega

/-- Helper for Annex I, Note 4: larger quantities give pointwise larger terms. -/
theorem groupHoldings_le (g : Group) {s s' : List Item} (h : ItemsLe s s') :
    LeQty (groupHoldings g s) (groupHoldings g s') := by
  induction s generalizing s' with
  | nil => cases s' with
    | nil => trivial
    | cons _ _ => exact absurd h id
  | cons a s ih => cases s' with
    | nil => exact absurd h id
    | cons b s' =>
      obtain ⟨hs, hc, hi, hq, hr⟩ := h
      have ih' := ih hr
      simp only [groupHoldings] at ih' ⊢
      simp only [List.filterMap_cons, Item.holding]
      rw [← hs, ← hc, ← hi]
      cases hth : thresholds g a.substance a.categories with
      | none => simpa using ih'
      | some p => exact ⟨rfl, rfl, rfl, hq, ih'⟩

/-- Art. 3 with Annex I, Note 4: reaching a tier is monotone in the quantities present. -/
theorem reaches_mono (t : Tier) {s s' : List Item} (h : ItemsLe s s')
    (hr : reaches t s = true) : reaches t s' = true := by
  have alone : ∀ {s s' : List Item}, ItemsLe s s' → s.any (Item.reachesAlone t) = true →
      s'.any (Item.reachesAlone t) = true := by
    intro s s' h hr
    induction s generalizing s' with
    | nil => simp at hr
    | cons a s ih => cases s' with
      | nil => exact absurd h id
      | cons b s' =>
        obtain ⟨hs, hc, _, hq, hrest⟩ := h
        simp only [List.any_cons, Bool.or_eq_true] at hr ⊢
        rcases hr with ha | ht
        · exact Or.inl (reachesAlone_mono t a b hs hc hq ha)
        · exact Or.inr (ih hrest ht)
  simp only [reaches, Bool.or_eq_true] at hr ⊢
  rcases hr with ha | hg
  · exact Or.inl (alone h ha)
  · right
    simp only [List.any_eq_true] at hg ⊢
    obtain ⟨g, hgm, hs⟩ := hg
    exact ⟨g, hgm, sumReaches_mono t (groupHoldings_le g h) hs⟩

/-- Art. 3 with Annex I, Note 4: adding a dangerous substance never lowers the result. -/
theorem reaches_cons (t : Tier) (i : Item) (items : List Item) (hr : reaches t items = true) :
    reaches t (i :: items) = true := by
  simp only [reaches, Bool.or_eq_true, List.any_eq_true] at hr ⊢
  rcases hr with ⟨j, hj, ha⟩ | ⟨g, hg, hs⟩
  · exact Or.inl ⟨j, List.mem_cons_of_mem _ hj, ha⟩
  · refine Or.inr ⟨g, hg, ?_⟩
    simp only [groupHoldings] at hs ⊢
    rw [List.filterMap_cons]
    split
    · exact hs
    · exact sumReaches_cons t _ _ hs

/-- Art. 3: the tier never goes down when quantities increase. -/
theorem classify_mono {s s' : List Item} (h : ItemsLe s s') :
    rank (classify s) ≤ rank (classify s') := by
  have hu := fun hr => reaches_mono .upper h hr
  have hl := fun hr => reaches_mono .lower h hr
  unfold classify
  cases h1 : reaches .upper s <;> cases h2 : reaches .lower s <;>
    cases h3 : reaches .upper s' <;> cases h4 : reaches .lower s' <;> simp_all [rank]

/-- Annex I, Note 4: section O substances never enter a sum. -/
theorem otherHazards_not_summed (g : Group) (cs : List Category)
    (h : ∀ c ∈ cs, c.group = none) : inGroup g cs = [] := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    have hc := h c (by simp)
    have ih' := ih (fun x hx => h x (by simp [hx]))
    simp only [inGroup] at ih' ⊢
    simp [hc, ih']

/-! ### Witnesses and counterexamples -/

/-- Annex I, Note 4 (witness): 3 t of an H1 substance (3/5) and 25 t of an H2 substance (25/50)
    reach the lower tier by the health sum, though neither reaches alone. -/
def sumOnly : List Item :=
  [⟨.unnamed, [.H1], 3000, false⟩, ⟨.unnamed, [.H2], 25000, false⟩]

/-- Annex I, Note 4: the summation rule is not vacuous. -/
theorem sumOnly_lower :
    sumOnly.any (Item.reachesAlone .lower) = false ∧ classify sumOnly = some .lower := by
  decide

/-- Annex I, Note 4 (counterexample): 3 t of an H1 substance (0,6 of the health quantity) and
    6 t of a flammable gas P2 (0,6 of the physical quantity) are not added across groups. -/
def acrossGroups : List Item :=
  [⟨.unnamed, [.H1], 3000, false⟩, ⟨.unnamed, [.P2], 6000, false⟩]

/-- Annex I, Note 4: sums are not added across the three groups. -/
theorem acrossGroups_none : classify acrossGroups = none := by decide

/-- Art. 3(2) (counterexample): lower-tier status itself is not monotone, since more of the same
    substance can make the establishment upper-tier (15 t and 30 t of chlorine). -/
theorem lower_not_monotone :
    ∃ s s' : List Item, ItemsLe s s' ∧ classify s = some .lower ∧ classify s' = some .upper := by
  refine ⟨[⟨.named .chlorine, [], 15000, false⟩], [⟨.named .chlorine, [], 30000, false⟩],
    ⟨rfl, rfl, rfl, by decide, trivial⟩, by decide, by decide⟩

/-- Annex I, Note 3 (counterexample to counting every quantity): 4,9 t and an isolated 0,1 t
    (2 % of 5 t) of H1 substances do not reach the lower tier, although 5 t in total is present. -/
theorem isolated_ignored :
    classify [⟨.unnamed, [.H1], 4900, false⟩, ⟨.unnamed, [.H1], 100, true⟩] = none := by decide

/-! ## Scope and duties -/

/-- Arts. 2 and 3: the tier of an establishment, `none` if outside the Directive. -/
def subjectTier (e : Option Exclusion) (r : Option Reinclusion) (items : List Item) :
    Option Tier :=
  if inScope e r then classify items else none

/-- Arts. 7, 8, 10, 12 and 14(2): duties of the operator that depend on the tier. -/
inductive Duty where
  /-- Art. 7: notification. -/
  | notification
  /-- Art. 8(1) to (4): major-accident prevention policy (MAPP). -/
  | mapp
  /-- Art. 8(5), first sentence, and Annex III: safety management system (lower-tier
      establishments may use other appropriate means). -/
  | safetyManagementSystem
  /-- Art. 10: safety report. -/
  | safetyReport
  /-- Art. 12(1)(a): internal emergency plan. -/
  | internalEmergencyPlan
  /-- Art. 12(1)(b): information for the external emergency plan. -/
  | externalPlanInformation
  /-- Art. 14(2): active information of persons likely to be affected. -/
  | publicInformation
  deriving DecidableEq, Repr

/-- Arts. 7, 8, 10, 12 and 14(2): the duties of each tier. -/
def duties : Tier → List Duty
  | .lower => [.notification, .mapp]
  | .upper => [.notification, .mapp, .safetyManagementSystem, .safetyReport,
      .internalEmergencyPlan, .externalPlanInformation, .publicInformation]

/-- Arts. 7 to 14: every lower-tier duty is also an upper-tier duty. -/
theorem duties_lower_sub_upper : ∀ d ∈ duties .lower, d ∈ duties .upper := by decide

/-- Art. 10(1): only upper-tier establishments need a safety report. -/
theorem safetyReport_upper_only (t : Tier) : Duty.safetyReport ∈ duties t ↔ t = .upper := by
  cases t <;> decide

/-! ## Dates and time limits -/

/-- Art. 33: date of publication in the Official Journal (OJ L 197, 24.7.2012). -/
def published : Date := ⟨2012, 7, 24⟩

/-- Art. 33: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 33 and Art. 26(2): 13 August 2012, the date from which Art. 26(2) counts. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2012, 8, 13⟩ := by decide

/-- Art. 31(1): transposition deadline, 31 May 2015. -/
def transposition : Date := ⟨2015, 5, 31⟩

/-- Arts. 3(5), 31(1) and 32(1): application from 1 June 2015, when Directive 96/82/EC is
    repealed. -/
def application : Date := ⟨2015, 6, 1⟩

/-- Art. 31(1), second subparagraph: Art. 30 transposed by 14 February 2014. -/
def art30Transposition : Date := ⟨2014, 2, 14⟩

/-- Art. 31(1), second subparagraph: Art. 30 applied from 15 February 2014. -/
def art30Application : Date := ⟨2014, 2, 15⟩

/-- Art. 3(5) to (7): new, existing and other establishments. -/
inductive Status where
  /-- Art. 3(5). -/
  | new
  /-- Art. 3(6). -/
  | existing
  /-- Art. 3(7). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(5) to (7): the status from the date the establishment entered into operation or was
    constructed and the change, if any, on or after 1 June 2015 by which it came within scope or
    changed tier (`some true` if due to modifications changing its inventory of dangerous
    substances, `some false` for other reasons). -/
def status (start : Date) (change : Option Bool) : Status :=
  match change with
  | some true => .new
  | some false => .other
  | none => if application ≤ start then .new else .existing

/-- Arts. 7(2), 8(2), 10(3) and 12(2): a deadline is a date or a reasonable period before an
    event. -/
inductive Deadline where
  /-- A reasonable period before the start of construction or operation, or before the
      modifications changing the inventory (Arts. 7(2)(a), 8(2)(a), 10(3)(a)). -/
  | beforeConstructionOrOperation
  /-- A reasonable period before the start of operation, or before the modifications
      (Art. 12(2)(a)). -/
  | beforeOperation
  /-- A date. -/
  | onDate (d : Date)
  deriving DecidableEq, Repr

/-- Arts. 7(2) and (3) and 8(2) and (3): the notification and the MAPP. `appliesFrom` is the date
    from which the Directive applies to the establishment; `done` means an unchanged compliant
    notification (or MAPP) was sent before 1 June 2015. -/
def notificationDeadline (hol : List Date) (s : Status) (appliesFrom : Date) (done : Bool) :
    Option Deadline :=
  if done then none
  else match s with
    | .new => some .beforeConstructionOrOperation
    | _ => some (.onDate (periodEndDate hol appliesFrom (.years 1)))

/-- Art. 10(3) and (4): the safety report (upper-tier only); `done` means an unchanged compliant
    report was sent before 1 June 2015. -/
def safetyReportDeadline (hol : List Date) (t : Tier) (s : Status) (appliesFrom : Date)
    (done : Bool) : Option Deadline :=
  if t = .lower ∨ done = true then none
  else match s with
    | .new => some .beforeConstructionOrOperation
    | .existing => some (.onDate ⟨2016, 6, 1⟩)
    | .other => some (.onDate (periodEndDate hol appliesFrom (.years 2)))

/-- Art. 12(2): the internal emergency plan and the information for the external plan
    (upper-tier only); `done` means an existing upper-tier establishment whose earlier plan and
    information comply and are unchanged (Art. 12(2)(b)). -/
def emergencyPlanDeadline (hol : List Date) (t : Tier) (s : Status) (appliesFrom : Date)
    (done : Bool) : Option Deadline :=
  if t = .lower then none
  else match s with
    | .new => some .beforeOperation
    | .existing => if done then none else some (.onDate ⟨2016, 6, 1⟩)
    | .other => some (.onDate (periodEndDate hol appliesFrom (.years 2)))

/-- Art. 12(1)(c) and (8): the external emergency plan, two years after receipt of the
    information, unless the competent authority decides it is not needed. -/
def externalPlanDeadline (hol : List Date) (received : Date) (waived : Bool) : Option Date :=
  if waived then none else some (periodEndDate hol received (.years 2))

/-- Art. 12(6): emergency plans reviewed and tested at intervals of no longer than three
    years. -/
def planTestDeadline (hol : List Date) (last : Date) : Date :=
  periodEndDate hol last (.years 3)

/-- Arts. 8(4), 10(5) and 14(2): MAPP and safety report reviewed, and information to the public
    supplied, at least every five years. -/
def fiveYearReview (hol : List Date) (last : Date) : Date :=
  periodEndDate hol last (.years 5)

/-- Art. 20(4): the longest period between two site visits, in years. -/
def visitYears : Tier → Nat
  | .upper => 1
  | .lower => 3

/-- Art. 20(4): latest date of the next site visit after `last`. -/
def siteVisitDeadline (hol : List Date) (t : Tier) (last : Date) : Date :=
  periodEndDate hol last (.years (visitYears t))

/-- Art. 20(4): no fixed interval where the programme rests on a systematic appraisal under
    Art. 20(5) (either tier). -/
def nextSiteVisit (hol : List Date) (t : Tier) (systematic : Bool) (last : Date) : Option Date :=
  if systematic then none else some (siteVisitDeadline hol t last)

/-- Art. 20(7): conclusions of an inspection communicated within four months. -/
def conclusionsDeadline (hol : List Date) (inspection : Date) : Date :=
  periodEndDate hol inspection (.months 4)

/-- Art. 20(8): additional inspection within six months after an inspection finding an
    important case of non-compliance. -/
def additionalInspectionDeadline (hol : List Date) (inspection : Date) : Date :=
  periodEndDate hol inspection (.months 6)

/-- Art. 18(2): Member State information to the Commission within one year of the accident. -/
def accidentReportDeadline (hol : List Date) (accident : Date) : Date :=
  periodEndDate hol accident (.years 1)

/-- Art. 21(2): the `k`-th Member State implementation report (k = 0 is 30 September 2019). -/
def memberStateReport (k : Nat) : Date := ⟨2019 + 4 * k, 9, 30⟩

/-- Art. 29(1): the `k`-th Commission report (k = 0 is 30 September 2020). -/
def commissionReport (k : Nat) : Date := ⟨2020 + 4 * k, 9, 30⟩

/-- Art. 11: the notification, MAPP, safety management system and safety report must be
    reviewed before a modification that could have significant consequences for major-accident
    hazards or that turns a lower-tier establishment into an upper-tier one or vice versa
    (entry into scope is a matter for Arts. 3(5)(b) and 7(2)(a)). -/
def reviewOnModification (significant : Bool) (before after : List Item) : Bool :=
  significant ||
    match classify before, classify after with
    | some a, some b => a != b
    | _, _ => false

/-- Art. 19(1): prohibition of use is mandatory where the measures are seriously deficient and
    optional where required information was not submitted in time. -/
def prohibition (seriouslyDeficient lateInformation : Bool) : Option Bool :=
  if seriouslyDeficient then some true
  else if lateInformation then some false
  else none

/-- Helper for Arts. 12(6) and 20(4): adding more months never gives an earlier date. -/
theorem addMonths_le_of_le {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).toDays ≤ (d.addMonths n).toDays := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  obtain ⟨_, _, _, _, h5⟩ := hd
  have h6 := daysInMonth_le d.year d.month
  rcases Nat.lt_or_eq_of_le h with h | h
  · simp only [Date.addMonths, Date.key]
    omega
  · subst h
    exact Nat.le_refl _

/-- Helper for Arts. 12(6) and 20(4): a period of more years ends no earlier (Reg. 1182/71). -/
theorem periodEnd_years_mono (hol : List Date) {d : Date} (hd : d.Valid) {m n : Nat}
    (hm : 1 ≤ m) (hmn : m ≤ n) :
    periodEnd hol d (.years m) ≤ periodEnd hol d (.years n) := by
  have h1 : (Period.years m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true hm
  have h2 : (Period.years n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true (by omega)
  have h3 : (Period.years m).lastDay d ≤ (Period.years n).lastDay d := by
    simp only [Period.lastDay]; exact addMonths_le_of_le hd (by omega)
  have h4 := nextWorkingDay_mono hol h3
  unfold periodEnd
  simp only [h1, h2, reduceIte]
  omega

/-- Helper for Art. 20(4): a period ends on or after the event (Reg. 1182/71). -/
theorem le_periodEnd_years (hol : List Date) {d : Date} (hd : d.Valid) (n : Nat) :
    d.toDays ≤ periodEnd hol d (.years n) :=
  Nat.le_trans (Date.toDays_le_addMonths hd (12 * n)) (lastDay_le_periodEnd hol d (.years n))

/-- Helper for Art. 20(4): the day count of a period end date. -/
theorem periodEndDate_toDays (hol : List Date) (d : Date) (p : Period) :
    (periodEndDate hol d p).toDays = periodEnd hol d p :=
  (Date.ofDays_spec _).2

/-- Art. 20(4): the next site visit of an upper-tier establishment is due no later than that of
    a lower-tier establishment visited on the same day. -/
theorem upper_visits_more_often (hol : List Date) {d : Date} (hd : d.Valid) :
    siteVisitDeadline hol .upper d ≤ siteVisitDeadline hol .lower d := by
  show (periodEndDate hol d _).toDays ≤ (periodEndDate hol d _).toDays
  rw [periodEndDate_toDays, periodEndDate_toDays]
  exact periodEnd_years_mono hol hd (by decide) (by decide)

/-- Art. 20(4): the site visit deadline is on or after the last visit. -/
theorem last_le_siteVisitDeadline (hol : List Date) (t : Tier) {d : Date} (hd : d.Valid) :
    d ≤ siteVisitDeadline hol t d := by
  show d.toDays ≤ (periodEndDate hol d _).toDays
  rw [periodEndDate_toDays]
  exact le_periodEnd_years hol hd _

/-- Art. 20(4): a later visit gives a later deadline. -/
theorem siteVisitDeadline_mono (hol : List Date) (t : Tier) {a b : Date} (ha : a.Valid)
    (hb : b.Valid) (h : a ≤ b) : siteVisitDeadline hol t a ≤ siteVisitDeadline hol t b := by
  show (periodEndDate hol a _).toDays ≤ (periodEndDate hol b _).toDays
  rw [periodEndDate_toDays, periodEndDate_toDays]
  exact periodEnd_mono ha hb h hol _

/-- Arts. 12(6) and 8(4): plans are tested at least as often as the MAPP is reviewed. -/
theorem planTest_before_review (hol : List Date) {d : Date} (hd : d.Valid) :
    planTestDeadline hol d ≤ fiveYearReview hol d := by
  show (periodEndDate hol d _).toDays ≤ (periodEndDate hol d _).toDays
  rw [periodEndDate_toDays, periodEndDate_toDays]
  exact periodEnd_years_mono hol hd (by decide) (by decide)

/-- Arts. 3(6) and 10(3)(b): an existing upper-tier establishment sends its safety report by
    1 June 2016 unless an unchanged compliant report was already sent. -/
theorem existing_safetyReport (hol : List Date) (a : Date) :
    safetyReportDeadline hol .upper .existing a false = some (.onDate ⟨2016, 6, 1⟩) := rfl

end EuLaw.Environment.Seveso
