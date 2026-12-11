import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.LowVoltage

/-!
# Directive 2014/68/EU: pressure equipment (PED recast)

Directive 2014/68/EU of the European Parliament and of the Council of 15 May 2014 on the
harmonisation of the laws of the Member States relating to the making available on the market of
pressure equipment (recast), OJ L 189, 27.6.2014, p. 164, ELI
<http://data.europa.eu/eli/dir/2014/68/oj>, CELEX 32014L0068.

Version used: the consolidated text 02014L0068-20260530, retrieved from CELLAR on 11 December
2026. It includes the corrigendum C1 (OJ L 157, 23.6.2015, p. 112) and Directive (EU) 2024/2749
(M1, OJ L, 2024/2749, 8.11.2024), which added Art. 2(33) and (34) and the emergency procedures of
Arts. 43a to 43e, linked to Regulation (EU) 2024/2747 (Internal Market Emergency and Resilience
Act). CELLAR records no other amending
act. Pending proposals were not checked against their text; none is modelled.

The conformity assessment tables of Annex II are graphs; the consolidated text served by CELLAR
only carries the placeholder "Text of image". The boundaries below were read on the nine graphs
of the consolidated version on EUR-Lex in this run, and checked against the limits stated in
words in Art. 4(1).

## Modelled

* Scope (Art. 1): PS greater than 0.5 bar and the 21 exclusions of Art. 1(2), with the
  conditions of points (f) (at most category I and covered by another listed Directive), (r)
  (drinks vessels, PS·V at most 500 bar·L and PS at most 7 bar) and (u) (gas pressure above the
  liquid at most 0.5 bar).
* Definitions used (Art. 2(1) to (8), (10), (11), (31)).
* Making available, national requirements on use and trade fairs (Art. 3), with C-653/21.
* Technical requirements and the sound engineering practice regime (Art. 4), free movement
  (Art. 5(1)).
* Fluid groups (Art. 13(1)) from the CLP hazard classes, multi-chamber vessels and multi-fluid
  chambers (Art. 13(2)).
* The nine conformity assessment tables of Annex II as zones in the (PS, V) or (PS, DN) plane,
  with the exceptions under Tables 1, 2, 4, 5, 6 and 7 and points 2 and 3 of Annex II (safety and
  pressure accessories).
* Conformity assessment procedures by category and the option of a higher category (Art. 14(1)
  to (3)), unexpected visits (Art. 14(4)), one-off production (Art. 14(5)), assemblies
  (Art. 4(2), Art. 14(6)), the experimental derogation (Art. 14(7)).
* Duties of economic operators that differ between Art. 4(1) and (2) equipment and Art. 4(3)
  equipment (Arts. 6 to 9), Art. 10 (reused from `LowVoltage`), retention and identification for
  10 years (Arts. 6(3), 7(2)(a), 8(8), 11).
* User inspectorates (Art. 16(2), (5)), CE marking (Arts. 18 and 19, reusing
  `Accreditation.CEAffixing`).
* Hydrostatic test pressure (Annex I, point 7.4) and steel ductility (Annex I, point 7.5).
* Emergency procedures (Arts. 43a, 43b(1), 43c(6)(c) and (7)).
* Dates: entry into force and application (Art. 51), transposition (Art. 49), repeal of
  Directive 97/23/EC (Art. 50) and transitional provisions (Art. 48).

Not modelled: the essential safety requirements of Annex I other than points 7.4 and 7.5,
European approvals for materials (Art. 15), the EU declaration of conformity (Art. 17, Annex IV)
beyond its role in the duties, notification of conformity assessment bodies (Arts. 20 to 36),
market surveillance and safeguard procedures (Arts. 37 to 43), the content of the modules of
Annex III, Arts. 43d and 43e, committee and penalties (Arts. 44 to 47).

## Checked figures and rules

* Art. 1(1): PS greater than 0.5 bar. Art. 1(2)(r): PS·V at most 500 bar·L and PS at most
  7 bar. Art. 1(2)(u): at most 0.5 bar above the liquid.
* Art. 4(1)(a)(i): group 1, V > 1 L and PS·V > 25 bar·L, or PS > 200 bar; group 2, V > 1 L and
  PS·V > 50 bar·L, or PS > 1 000 bar, and all portable extinguishers and bottles for breathing
  apparatus. Art. 4(1)(a)(ii): group 1, V > 1 L and PS·V > 200 bar·L, or PS > 500 bar; group 2,
  PS > 10 bar and PS·V > 10 000 bar·L, or PS > 1 000 bar. Vapour pressure threshold: 0.5 bar
  above 1 013 mbar.
* Art. 4(1)(b): steam or superheated water above 110 °C, V > 2 L, and all pressure cookers.
* Art. 4(1)(c)(i): group 1, DN > 25; group 2, DN > 32 and PS·DN > 1 000 bar.
  Art. 4(1)(c)(ii): group 1, DN > 25 and PS·DN > 2 000 bar; group 2, PS > 10 bar, DN > 200 and
  PS·DN > 5 000 bar.
* Art. 4(2) second subparagraph: warm water at most 110 °C, manually fed with solid fuels,
  PS·V > 50 bar·L: points 2.10, 2.11, 3.4, 5(a) and 5(d) of Annex I.
* Art. 4(3): below or equal to the limits, sound engineering practice and no CE marking.
* Annex II, Table 1: I up to PS·V = 50, II up to 200, III up to 1 000, IV above (V > 1 L); for
  V at most 1 L, III above 200 bar and IV above 1 000 bar. Unstable gas in I or II: III.
* Table 2: I up to PS·V = 200, II up to 1 000, III up to 3 000, IV above PS·V = 3 000 if
  PS > 4 bar (V > 1 L); for V at most 1 L, III above 1 000 bar and IV above 3 000 bar.
  Portable extinguishers and breathing bottles: at least III.
* Table 3: I for PS at most 10 bar, II up to 500 bar, III above 500 bar (V > 1 L, PS·V > 200);
  for V at most 1 L, II above 500 bar.
* Table 4: II for V > 10 L, PS > 500 bar and PS·V > 10 000; I otherwise within the limits.
  Warm water assemblies: Module B (design type) or H.
* Table 5: V > 2 L; I up to PS·V = 50, II up to 200, III up to 3 000; IV above PS·V = 3 000,
  above PS = 32 bar or above V = 1 000 L. Pressure cookers: design assessed under at least a
  category III module.
* Table 6: I up to DN 100 and PS·DN = 1 000 bar (DN > 25); II up to DN 350 and
  PS·DN = 3 500 bar; III for DN > 350, or DN > 100 with PS·DN > 3 500 bar. Unstable gases in I
  or II: III.
* Table 7: II for DN > 100 with PS·DN > 3 500 bar, III for DN > 250 with PS·DN > 5 000 bar, I
  otherwise within the limits. Fluids above 350 °C in category II: III.
* Table 8: I up to 10 bar, II up to 500 bar, III above. Table 9: I up to 500 bar, II above.
* Annex II point 1 and Art. 14(2): I = A; II = A2, D1, E1; III = B (design type) + D, B (design
  type) + F, B (production type) + E, B (production type) + C2, H; IV = B (production type) + D,
  B (production type) + F, G, H1.
* Annex II point 2: safety accessories in category IV, or the category of the specific equipment
  they protect. Point 3: pressure accessories by volume or DN, the highest if both.
* Annex II point 4: the demarcation lines are the upper limit of each category.
* Art. 14(4): at least two unexpected visits in the first year of manufacturing.
* Art. 16(5): user inspectorates use modules A2, C2, F and G; Art. 16(2): no CE marking.
* Annex I point 7.4: test pressure at least the greater of 1.25 times the maximum loading and
  1.43 times PS. Point 7.5: elongation after rupture at least 14 %, bending rupture energy at
  least 27 J.
* Arts. 6(3), 7(2)(a), 8(8): 10 years after placing on the market; Art. 11: 10 years after being
  supplied and after supplying.
* Art. 48(1): equipment complying with the national rules in force at the date of application
  of Directive 97/23/EC, placed on the market until 29 May 2002, may be put into service;
  Art. 48(2): equipment complying with Directive 97/23/EC placed on the market before 19 July
  2016 may be made available and put into service. Art. 48(3) (certificates under Directive
  97/23/EC stay valid) is not modelled.
* Art. 49(1): Art. 13 by 28 February 2015, applied from 1 June 2015; Art. 49(2): by 18 July 2016,
  applied from 19 July 2016. Art. 50: Art. 9 of Directive 97/23/EC deleted from 1 June 2015, the
  Directive repealed from 19 July 2016. Art. 51: entry into force on the twentieth day following
  publication.

## Case law

* C-653/21 (23 March 2023), operative part read on CELLAR: Art. 3(2), read with Art. 2(31) and
  Art. 5(1) first subparagraph, precludes national requirements that are not among the essential
  safety requirements, imposed for making available or putting into service, on CE-marked
  equipment. The grounds read in this run add that requirements during installation or use stay
  allowed if they entail no modification of the equipment; whether or not additional
  requirements on making available entail a modification, they are precluded.

## Assumptions

* Units: pressure in millibar (gauge, Art. 2(7)), volume in millilitres, DN as the bare number.
  PS·V in bar·L is PS (mbar) times V (mL) divided by 10^6; PS·DN in bar is PS (mbar) times DN
  divided by 10^3.
* A zone of a table requires a positive volume or DN (an empty vessel has no category).
* Annex II point 4 is read for every line, horizontal and vertical included: a point on a line
  belongs to the lower category (V = 10 L at PS above 1 000 bar is category I in Table 4).
* Table 2, portable extinguishers and breathing bottles are covered whatever their size
  (Art. 4(1)(a)(i)) as long as PS > 0.5 bar (Art. 1(1)); their category is at least III.
* Pressure cookers of 2 L or less are covered by Art. 4(1)(b) although Table 5 has no zone for
  them: they are placed in category I, and the design must follow a category III module.
* Annex II point 2: the "may" of the exception is the manufacturer's choice. A safety accessory
  for Art. 4(3) equipment is not under Art. 4(1)(d) and itself falls under Art. 4(3).
* Annex II, Table 2: the rule for portable extinguishers and breathing bottles sits in the
  second indent of Art. 4(1)(a)(i) and under Table 2, so it is applied to group 2 gases only.
* Art. 14(5): "in category III" applies to both vessels and Art. 4(1)(b) equipment.
* Art. 16(5): the user inspectorate uses a procedure whose production phase module is A2, C2, F
  or G; module B for the type is not excluded.
* Art. 19(4): every procedure other than module A involves a notified body in the production
  control phase (A2 checks, D, D1, E, E1, C2, F, G, H, H1 surveillance or verification).
* The group 1 hazard classes of Art. 13(1)(a) are entered with the CLP category or type as a
  number (types A to G as 1 to 7, explosive divisions 1.1 to 1.6 as 1 to 6).
-/

namespace EuLaw.InternalMarket.PressureEquipment

open EuLaw.Time
open EuLaw.InternalMarket.Accreditation (Role CEAffixing)

/-! ## Outcomes of the classification (Arts. 1, 4, 13, Annex II) -/

/-- Arts. 1(1), 4 and 13, Annex II: where an item of equipment falls. -/
inductive Outcome where
  /-- Art. 1: outside the Directive (PS at most 0.5 bar, or excluded by Art. 1(2)). -/
  | outside
  /-- Art. 4(3): sound engineering practice, no CE marking. -/
  | soundEngineering
  /-- Art. 13, Annex II: category I. -/
  | cat1
  /-- Art. 13, Annex II: category II. -/
  | cat2
  /-- Art. 13, Annex II: category III. -/
  | cat3
  /-- Art. 13, Annex II: category IV. -/
  | cat4
  deriving DecidableEq, Repr

/-- Art. 13(1): categories in ascending order of hazard; 0 outside, 1 for Art. 4(3). -/
def Outcome.rank : Outcome → Nat
  | .outside => 0
  | .soundEngineering => 1
  | .cat1 => 2
  | .cat2 => 3
  | .cat3 => 4
  | .cat4 => 5

/-- Art. 13(2): the higher of two outcomes. -/
def Outcome.max (a b : Outcome) : Outcome := if a.rank ≤ b.rank then b else a

/-- Art. 4(1): the equipment is classified in a category I to IV. -/
def Outcome.isCategory (o : Outcome) : Bool := 2 ≤ o.rank

/-- Helper for Art. 13(2): the maximum is at least its left argument. -/
theorem Outcome.le_max_left (a b : Outcome) : a.rank ≤ (a.max b).rank := by
  unfold Outcome.max; split <;> omega

/-- Helper for Art. 13(2): the maximum is at least its right argument. -/
theorem Outcome.le_max_right (a b : Outcome) : b.rank ≤ (a.max b).rank := by
  unfold Outcome.max; split <;> omega

/-- Art. 13(2): the highest category of a list (chambers of a vessel, fluids of a chamber). -/
def highest (l : List Outcome) : Outcome := l.foldr Outcome.max .outside

/-- Art. 13(2): a vessel is classified at least in the category of each chamber. -/
theorem le_highest {o : Outcome} : ∀ {l : List Outcome}, o ∈ l → o.rank ≤ (highest l).rank
  | [], h => by cases h
  | a :: l, h => by
    simp only [highest, List.foldr_cons]
    rcases List.mem_cons.mp h with h | h
    · subst h; exact Outcome.le_max_left _ _
    · exact Nat.le_trans (le_highest h) (Outcome.le_max_right _ _)

/-! ## Zones of the conformity assessment tables (Annex II) -/

/-- Annex II, points 1 and 4: a zone of a table, the set of points with size (V in mL or DN)
    above `sizeMin`, PS (mbar) above `psMin` and PS times size above `prodMin`. -/
structure Zone where
  /-- Annex II: lower bound (excluded) on V (mL) or DN. -/
  sizeMin : Nat := 0
  /-- Annex II: lower bound (excluded) on PS (mbar). -/
  psMin : Nat := 0
  /-- Annex II: lower bound (excluded) on PS·V (mbar·mL) or PS·DN (mbar). -/
  prodMin : Nat := 0
  deriving DecidableEq, Repr

/-- Annex II point 4: a point lies in a zone when it is strictly beyond every boundary. -/
def Zone.holds (z : Zone) (ps size : Nat) : Bool :=
  decide (z.sizeMin < size) && decide (z.psMin < ps) && decide (z.prodMin < ps * size)

/-- Annex II: a region is a union of zones. -/
def regionHolds (r : List Zone) (ps size : Nat) : Bool := r.any (fun z => z.holds ps size)

/-- Helper for Annex II: zones are upward closed in PS and in size. -/
theorem Zone.holds_mono {z : Zone} {ps ps' s s' : Nat} (hp : ps ≤ ps') (hs : s ≤ s')
    (h : z.holds ps s = true) : z.holds ps' s' = true := by
  simp only [Zone.holds, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  have hm : ps * s ≤ ps' * s' := Nat.mul_le_mul hp hs
  exact ⟨⟨by omega, by omega⟩, Nat.lt_of_lt_of_le h.2 hm⟩

/-- Helper for Annex II: regions are upward closed in PS and in size. -/
theorem regionHolds_mono {r : List Zone} {ps ps' s s' : Nat} (hp : ps ≤ ps') (hs : s ≤ s')
    (h : regionHolds r ps s = true) : regionHolds r ps' s' = true := by
  simp only [regionHolds, List.any_eq_true] at h ⊢
  obtain ⟨z, hz, hh⟩ := h
  exact ⟨z, hz, Zone.holds_mono hp hs hh⟩

/-- Helper for Annex II: zone `a` lies inside zone `b` when its bounds are all higher. -/
def Zone.inside (a b : Zone) : Bool :=
  decide (b.sizeMin ≤ a.sizeMin) && decide (b.psMin ≤ a.psMin) && decide (b.prodMin ≤ a.prodMin)

/-- Helper for Annex II: every zone of `r` lies inside a zone of `q`. -/
def regionInside (r q : List Zone) : Bool := r.all (fun a => q.any (fun b => a.inside b))

/-- Helper for Annex II: a zone inside another one is contained in it. -/
theorem Zone.holds_of_inside {a b : Zone} {ps s : Nat} (hi : a.inside b = true)
    (h : a.holds ps s = true) : b.holds ps s = true := by
  simp only [Zone.inside, Zone.holds, Bool.and_eq_true, decide_eq_true_eq] at hi h ⊢
  exact ⟨⟨by omega, by omega⟩, by omega⟩

/-- Helper for Annex II: a region inside another one is contained in it. -/
theorem regionHolds_of_inside {r q : List Zone} {ps s : Nat} (hi : regionInside r q = true)
    (h : regionHolds r ps s = true) : regionHolds q ps s = true := by
  simp only [regionInside, List.all_eq_true, List.any_eq_true] at hi
  simp only [regionHolds, List.any_eq_true] at h ⊢
  obtain ⟨a, ha, hh⟩ := h
  obtain ⟨b, hb, hab⟩ := hi a ha
  exact ⟨b, hb, Zone.holds_of_inside hab hh⟩

/-- Annex II: a conformity assessment table, as the regions where at least category I, II, III
    and IV applies. Below `cat1` and above PS = 0.5 bar is Art. 4(3). -/
structure Table where
  /-- Annex II: region of category I or higher (the Art. 4(1) limits). -/
  cat1 : List Zone
  /-- Annex II: region of category II or higher. -/
  cat2 : List Zone
  /-- Annex II: region of category III or higher. -/
  cat3 : List Zone
  /-- Annex II: region of category IV. -/
  cat4 : List Zone

/-- Art. 1(1), Art. 4(3), Annex II: the highest step reached, after the PS > 0.5 bar gate. -/
def ladder (b0 b1 b2 b3 b4 : Bool) : Outcome :=
  if !b0 then .outside
  else if b4 then .cat4 else if b3 then .cat3 else if b2 then .cat2 else if b1 then .cat1
  else .soundEngineering

/-- Helper for Art. 13(1): the ladder is monotone in each step. -/
theorem ladder_mono : ∀ b0 b1 b2 b3 b4 c0 c1 c2 c3 c4 : Bool,
    (b0 = true → c0 = true) → (b1 = true → c1 = true) → (b2 = true → c2 = true) →
    (b3 = true → c3 = true) → (b4 = true → c4 = true) →
    (ladder b0 b1 b2 b3 b4).rank ≤ (ladder c0 c1 c2 c3 c4).rank := by decide

/-- Art. 1(1): PS greater than 0.5 bar (500 mbar). -/
def inScopePressure (ps : Nat) : Bool := decide (500 < ps)

/-- Art. 4, Art. 13(1), Annex II: classification of a point with a table. -/
def Table.classify (t : Table) (ps size : Nat) : Outcome :=
  ladder (inScopePressure ps) (regionHolds t.cat1 ps size) (regionHolds t.cat2 ps size)
    (regionHolds t.cat3 ps size) (regionHolds t.cat4 ps size)

/-- Art. 13(1): every table is monotone: a higher PS or a larger V or DN never lowers the
    category. -/
theorem Table.classify_mono (t : Table) {ps ps' s s' : Nat} (hp : ps ≤ ps') (hs : s ≤ s') :
    (t.classify ps s).rank ≤ (t.classify ps' s').rank :=
  ladder_mono _ _ _ _ _ _ _ _ _ _
    (fun h => by simp only [inScopePressure, decide_eq_true_eq] at h ⊢; omega)
    (regionHolds_mono hp hs) (regionHolds_mono hp hs) (regionHolds_mono hp hs)
    (regionHolds_mono hp hs)

/-- Art. 13(1): monotonicity in PS alone. -/
theorem Table.classify_mono_ps (t : Table) (s : Nat) {ps ps' : Nat} (hp : ps ≤ ps') :
    (t.classify ps s).rank ≤ (t.classify ps' s).rank :=
  t.classify_mono hp (Nat.le_refl s)

/-- Art. 13(1): monotonicity in V or DN alone. -/
theorem Table.classify_mono_size (t : Table) (ps : Nat) {s s' : Nat} (hs : s ≤ s') :
    (t.classify ps s).rank ≤ (t.classify ps s').rank :=
  t.classify_mono (Nat.le_refl ps) hs

/-- Annex II: table `t` is at least as strict as table `u`: each region of `u` lies inside the
    corresponding region of `t`. -/
def Table.stricter (t u : Table) : Bool :=
  regionInside u.cat1 t.cat1 && regionInside u.cat2 t.cat2 && regionInside u.cat3 t.cat3 &&
    regionInside u.cat4 t.cat4

/-- Annex II: a stricter table never gives a lower category for the same PS and V or DN. -/
theorem Table.classify_stricter {t u : Table} (h : t.stricter u = true) (ps s : Nat) :
    (u.classify ps s).rank ≤ (t.classify ps s).rank := by
  simp only [Table.stricter, Bool.and_eq_true] at h
  exact ladder_mono _ _ _ _ _ _ _ _ _ _ id (regionHolds_of_inside h.1.1.1)
    (regionHolds_of_inside h.1.1.2) (regionHolds_of_inside h.1.2) (regionHolds_of_inside h.2)

/-! ### The nine tables (PS in mbar, V in mL, PS·V in mbar·mL, PS·DN in mbar) -/

/-- Annex II, Table 1: vessels for gases of group 1 (Art. 4(1)(a)(i), first indent). Lines
    PS·V = 25, 50, 200 and 1 000 bar·L for V > 1 L; PS = 200 and 1 000 bar for V at most 1 L. -/
def table1 : Table where
  cat1 := [⟨1000, 0, 25000000⟩, ⟨0, 200000, 0⟩]
  cat2 := [⟨1000, 0, 50000000⟩, ⟨0, 200000, 0⟩]
  cat3 := [⟨1000, 0, 200000000⟩, ⟨0, 200000, 0⟩]
  cat4 := [⟨1000, 0, 1000000000⟩, ⟨0, 1000000, 0⟩]

/-- Annex II, Table 2: vessels for gases of group 2 (Art. 4(1)(a)(i), second indent). Lines
    PS·V = 50, 200, 1 000 and 3 000 bar·L for V > 1 L, PS = 4 bar under category IV; PS = 1 000
    and 3 000 bar for V at most 1 L. -/
def table2 : Table where
  cat1 := [⟨1000, 0, 50000000⟩, ⟨0, 1000000, 0⟩]
  cat2 := [⟨1000, 0, 200000000⟩, ⟨0, 1000000, 0⟩]
  cat3 := [⟨1000, 0, 1000000000⟩, ⟨0, 1000000, 0⟩]
  cat4 := [⟨1000, 4000, 3000000000⟩, ⟨0, 3000000, 0⟩]

/-- Annex II, Table 3: vessels for liquids of group 1 (Art. 4(1)(a)(ii), first indent). Line
    PS·V = 200 bar·L for V > 1 L; PS = 10 and 500 bar; V = 1 L. -/
def table3 : Table where
  cat1 := [⟨1000, 0, 200000000⟩, ⟨0, 500000, 0⟩]
  cat2 := [⟨1000, 10000, 200000000⟩, ⟨0, 500000, 0⟩]
  cat3 := [⟨1000, 500000, 0⟩]
  cat4 := []

/-- Annex II, Table 4: vessels for liquids of group 2 (Art. 4(1)(a)(ii), second indent). Lines
    PS = 10 bar with PS·V = 10 000 bar·L, PS = 1 000 bar, V = 10 L and PS = 500 bar. -/
def table4 : Table where
  cat1 := [⟨0, 10000, 10000000000⟩, ⟨0, 1000000, 0⟩]
  cat2 := [⟨10000, 500000, 10000000000⟩]
  cat3 := []
  cat4 := []

/-- Annex II, Table 5: fired or otherwise heated equipment (Art. 4(1)(b)). Lines V = 2 L,
    PS·V = 50, 200 and 3 000 bar·L, PS = 32 bar and V = 1 000 L. -/
def table5 : Table where
  cat1 := [⟨2000, 0, 0⟩]
  cat2 := [⟨2000, 0, 50000000⟩]
  cat3 := [⟨2000, 0, 200000000⟩]
  cat4 := [⟨2000, 0, 3000000000⟩, ⟨2000, 32000, 0⟩, ⟨1000000, 0, 0⟩]

/-- Annex II, Table 6: piping for gases of group 1 (Art. 4(1)(c)(i), first indent). Lines
    DN = 25, PS·DN = 1 000 bar, DN = 100, PS·DN = 3 500 bar and DN = 350. -/
def table6 : Table where
  cat1 := [⟨25, 0, 0⟩]
  cat2 := [⟨25, 0, 1000000⟩, ⟨100, 0, 0⟩]
  cat3 := [⟨100, 0, 3500000⟩, ⟨350, 0, 0⟩]
  cat4 := []

/-- Annex II, Table 7: piping for gases of group 2 (Art. 4(1)(c)(i), second indent). Lines
    DN = 32 with PS·DN = 1 000 bar, DN = 100 with PS·DN = 3 500 bar, DN = 250 with
    PS·DN = 5 000 bar. -/
def table7 : Table where
  cat1 := [⟨32, 0, 1000000⟩]
  cat2 := [⟨100, 0, 3500000⟩]
  cat3 := [⟨250, 0, 5000000⟩]
  cat4 := []

/-- Annex II, Table 8: piping for liquids of group 1 (Art. 4(1)(c)(ii), first indent). Lines
    DN = 25 with PS·DN = 2 000 bar, PS = 10 and 500 bar. -/
def table8 : Table where
  cat1 := [⟨25, 0, 2000000⟩]
  cat2 := [⟨25, 10000, 2000000⟩]
  cat3 := [⟨25, 500000, 2000000⟩]
  cat4 := []

/-- Annex II, Table 9: piping for liquids of group 2 (Art. 4(1)(c)(ii), second indent). Lines
    DN = 200, PS·DN = 5 000 bar, PS = 10 and 500 bar. -/
def table9 : Table where
  cat1 := [⟨200, 10000, 5000000⟩]
  cat2 := [⟨200, 500000, 5000000⟩]
  cat3 := []
  cat4 := []

/-- Annex II, Tables 1 and 2: for gas vessels, group 1 is never classified lower than group 2
    for the same PS and V (exceptions aside, see `extinguisher_counterexample`). -/
theorem table1_stricter_table2 : table1.stricter table2 = true := by decide

/-- Annex II, Tables 6 and 7: the same holds for gas piping. -/
theorem table6_stricter_table7 : table6.stricter table7 = true := by decide

/-- Annex II, Tables 8 and 9: the same holds for liquid piping. -/
theorem table8_stricter_table9 : table8.stricter table9 = true := by decide

/-- Annex II, Tables 3 and 4: the zone test is too coarse to compare the liquid vessel tables
    (group 2 has a zone without a volume bound); see `group1_ge_group2_liquid_vessels`. -/
theorem table3_table4_not_by_zones : table3.stricter table4 = false := by decide

/-- Annex II, Tables 3 and 4: Art. 4(1)(a)(ii) limits: a group 2 liquid vessel beyond its limit
    is beyond the group 1 limit (if V is at most 1 L, PS·V > 10 000 bar·L forces PS > 500 bar). -/
theorem table4_cat1_in_table3 (ps v : Nat) (h : regionHolds table4.cat1 ps v = true) :
    regionHolds table3.cat1 ps v = true := by
  simp only [regionHolds, table4, table3, List.any_cons, List.any_nil, Zone.holds,
    Bool.or_false, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  by_cases hv : 1000 < v
  · omega
  · have hm : ps * v ≤ ps * 1000 := Nat.mul_le_mul_left ps (by omega)
    omega

/-- Annex II, Tables 3 and 4: group 1 liquid vessels never fall lower than group 2 ones. -/
theorem group1_ge_group2_liquid_vessels (ps v : Nat) :
    (table4.classify ps v).rank ≤ (table3.classify ps v).rank := by
  have h2 : regionInside table4.cat2 table3.cat2 = true := by decide
  have h3 : regionInside table4.cat3 table3.cat3 = true := by decide
  have h4 : regionInside table4.cat4 table3.cat4 = true := by decide
  exact ladder_mono _ _ _ _ _ _ _ _ _ _ id (table4_cat1_in_table3 ps v)
    (regionHolds_of_inside h2) (regionHolds_of_inside h3) (regionHolds_of_inside h4)

/-- Annex II, Tables 1 and 2: group 1 gas vessels never fall lower than group 2 ones. -/
theorem group1_ge_group2_gas_vessels (ps v : Nat) :
    (table2.classify ps v).rank ≤ (table1.classify ps v).rank :=
  Table.classify_stricter table1_stricter_table2 ps v

/-- Annex II, Tables 6 and 7: group 1 gas piping never falls lower than group 2 piping. -/
theorem group1_ge_group2_gas_piping (ps dn : Nat) :
    (table7.classify ps dn).rank ≤ (table6.classify ps dn).rank :=
  Table.classify_stricter table6_stricter_table7 ps dn

/-- Art. 4(1)(a)(i), Annex II, Table 1: the Art. 4(3) limit is the union of V > 1 L with
    PS·V > 25 bar·L and PS > 200 bar. -/
theorem table1_limit (ps v : Nat) :
    regionHolds table1.cat1 ps v =
      ((decide (1000 < v) && decide (0 < ps) && decide (25000000 < ps * v)) ||
        (decide (0 < v) && decide (200000 < ps) && decide (0 < ps * v))) := by
  simp [regionHolds, table1, Zone.holds]

/-- Annex II point 4: a 1 L vessel at 25 bar of a group 1 gas, on the line PS·V = 25, is under
    Art. 4(3); a 1.001 L one is in category I. -/
theorem table1_on_line :
    table1.classify 25000 1000 = .soundEngineering ∧ table1.classify 25000 1001 = .cat1 := by
  decide

/-! ## Fluid groups (Art. 13(1)) -/

/-- Art. 13(1): the fluid groups. -/
inductive FluidGroup where
  /-- Art. 13(1)(a): dangerous fluids. -/
  | group1
  /-- Art. 13(1)(b): all other fluids. -/
  | group2
  deriving DecidableEq, Repr

/-- Art. 13(1)(a): a hazard class of Annex I to Regulation (EC) No 1272/2008 with its category
    or type as a number. -/
inductive Hazard where
  /-- Art. 13(1)(a)(i): explosives, `unstable` or the division (1.1 to 1.6 as 1 to 6). -/
  | explosive (unstable : Bool) (division : Nat)
  /-- Art. 13(1)(a)(ii): flammable gases. -/
  | flammableGas (cat : Nat)
  /-- Art. 13(1)(a)(iii): oxidising gases. -/
  | oxidisingGas (cat : Nat)
  /-- Art. 13(1)(a)(iv), (v): flammable liquids. -/
  | flammableLiquid (cat : Nat)
  /-- Art. 13(1)(a)(vi): flammable solids. -/
  | flammableSolid (cat : Nat)
  /-- Art. 13(1)(a)(vii): self-reactive substances and mixtures (types A to G as 1 to 7). -/
  | selfReactive (type : Nat)
  /-- Art. 13(1)(a)(viii): pyrophoric liquids. -/
  | pyrophoricLiquid (cat : Nat)
  /-- Art. 13(1)(a)(ix): pyrophoric solids. -/
  | pyrophoricSolid (cat : Nat)
  /-- Art. 13(1)(a)(x): substances emitting flammable gases in contact with water. -/
  | waterReactive (cat : Nat)
  /-- Art. 13(1)(a)(xi): oxidising liquids. -/
  | oxidisingLiquid (cat : Nat)
  /-- Art. 13(1)(a)(xii): oxidising solids. -/
  | oxidisingSolid (cat : Nat)
  /-- Art. 13(1)(a)(xiii): organic peroxides (types A to G as 1 to 7). -/
  | organicPeroxide (type : Nat)
  /-- Art. 13(1)(a)(xiv): acute oral toxicity. -/
  | acuteOral (cat : Nat)
  /-- Art. 13(1)(a)(xv): acute dermal toxicity. -/
  | acuteDermal (cat : Nat)
  /-- Art. 13(1)(a)(xvi): acute inhalation toxicity. -/
  | acuteInhalation (cat : Nat)
  /-- Art. 13(1)(a)(xvii): specific target organ toxicity, single exposure. -/
  | stotSingle (cat : Nat)
  /-- Any other hazard class (for example corrosive, gas under pressure). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 13(1)(a)(i) to (xvii): the hazard class makes the fluid a group 1 fluid. -/
def Hazard.isGroup1 (tsAboveFlashpoint : Bool) : Hazard → Bool
  | .explosive u d => u || (decide (1 ≤ d) && decide (d ≤ 5))
  | .flammableGas c => c == 1 || c == 2
  | .oxidisingGas c => c == 1
  | .flammableLiquid c => c == 1 || c == 2 || (c == 3 && tsAboveFlashpoint)
  | .flammableSolid c => c == 1 || c == 2
  | .selfReactive t => decide (1 ≤ t) && decide (t ≤ 6)
  | .pyrophoricLiquid c => c == 1
  | .pyrophoricSolid c => c == 1
  | .waterReactive c => decide (1 ≤ c) && decide (c ≤ 3)
  | .oxidisingLiquid c => decide (1 ≤ c) && decide (c ≤ 3)
  | .oxidisingSolid c => decide (1 ≤ c) && decide (c ≤ 3)
  | .organicPeroxide t => decide (1 ≤ t) && decide (t ≤ 6)
  | .acuteOral c => c == 1 || c == 2
  | .acuteDermal c => c == 1 || c == 2
  | .acuteInhalation c => decide (1 ≤ c) && decide (c ≤ 3)
  | .stotSingle c => c == 1
  | .other => false

/-- Art. 13(1): group 1 if one hazard class qualifies, or if TS exceeds the flashpoint (last
    sentence of point (a)); group 2 otherwise (point (b)). -/
def fluidGroup (hazards : List Hazard) (tsAboveFlashpoint : Bool) : FluidGroup :=
  if tsAboveFlashpoint || hazards.any (Hazard.isGroup1 tsAboveFlashpoint) then .group1
  else .group2

/-- Art. 13(1)(b): a fluid without any listed hazard and with TS below its flashpoint is a
    group 2 fluid (for example steam, air, nitrogen). -/
theorem fluidGroup_nil : fluidGroup [] false = .group2 := rfl

/-- Art. 13(1)(a), last sentence: TS above the flashpoint alone makes it group 1. -/
theorem fluidGroup_flashpoint (l : List Hazard) : fluidGroup l true = .group1 := by
  simp [fluidGroup]

/-- Art. 4(1)(a)(i) and (c)(i): gases, liquefied gases, gases dissolved under pressure, vapours,
    and liquids whose vapour pressure at TS exceeds normal atmospheric pressure (1 013 mbar) by
    more than 0.5 bar, are treated as gases. -/
def gasLike (gasOrVapour : Bool) (vapourPressureAbsMbar : Nat) : Bool :=
  gasOrVapour || decide (1513 < vapourPressureAbsMbar)

/-! ## Equipment (Arts. 2, 4, Annex II) -/

/-- Art. 2(1) to (5), Art. 4(1): kinds of pressure equipment. -/
inductive Kind where
  /-- Art. 2(2), Art. 4(1)(a): a vessel. -/
  | vessel
  /-- Art. 4(1)(b): fired or otherwise heated equipment with the risk of overheating, for steam
      or superheated water above 110 °C. -/
  | steamGenerator
  /-- Art. 4(1)(b): a pressure cooker. -/
  | pressureCooker
  /-- Art. 2(3), Art. 4(1)(c): piping. -/
  | piping
  /-- Art. 2(4), Art. 4(1)(d), Annex II point 2: a safety accessory for equipment classified as
      `protects`; `specific` if manufactured for that equipment and the manufacturer uses the
      exception. -/
  | safetyAccessory (protects : Outcome) (specific : Bool)
  /-- Art. 2(5), Art. 4(1)(d), Annex II point 3: a pressure accessory classified by its volume,
      its DN, or both. -/
  | pressureAccessory (byVolume byDN : Bool)
  deriving DecidableEq, Repr

/-- Arts. 2(7), 2(8), 2(10), 2(11), 4(1), Annex II: the data needed to classify equipment. -/
structure Equipment where
  /-- Art. 4(1): the kind of equipment. -/
  kind : Kind := .vessel
  /-- Art. 13(1): the fluid group (of the fluid requiring the highest category, Art. 13(2)). -/
  group : FluidGroup := .group2
  /-- Art. 4(1)(a)(i), (c)(i): gas-like fluid (see `gasLike`); `false` for Art. 4(1)(a)(ii),
      (c)(ii) liquids. -/
  gas : Bool := true
  /-- Art. 2(8): maximum allowable pressure PS, in mbar (gauge). -/
  psMbar : Nat
  /-- Art. 2(10): volume V, in mL. -/
  volumeMl : Nat := 0
  /-- Art. 2(11): nominal size DN. -/
  dn : Nat := 0
  /-- Annex II, Tables 1 and 6: intended for an unstable gas. -/
  unstableGas : Bool := false
  /-- Art. 4(1)(a)(i), Annex II, Table 2: portable extinguisher or bottle for breathing
      apparatus. -/
  extinguisherOrBreathing : Bool := false
  /-- Annex II, Table 7: piping containing fluids above 350 °C. -/
  above350C : Bool := false
  deriving DecidableEq, Repr

/-- Annex II, Tables 1 to 4: the vessel table for a fluid. -/
def vesselTable : FluidGroup → Bool → Table
  | .group1, true => table1
  | .group2, true => table2
  | .group1, false => table3
  | .group2, false => table4

/-- Annex II, Tables 6 to 9: the piping table for a fluid. -/
def pipingTable : FluidGroup → Bool → Table
  | .group1, true => table6
  | .group2, true => table7
  | .group1, false => table8
  | .group2, false => table9

/-- Annex II, Tables 1 and 2: vessel category with the exceptions (unstable gas in I or II goes
    to III; portable extinguishers and breathing bottles at least III and always covered). -/
def vesselCategory (e : Equipment) : Outcome :=
  let base := (vesselTable e.group e.gas).classify e.psMbar e.volumeMl
  if e.gas && e.group == .group1 && e.unstableGas && (base == .cat1 || base == .cat2) then .cat3
  else if e.gas && e.group == .group2 && e.extinguisherOrBreathing && inScopePressure e.psMbar
  then base.max .cat3
  else base

/-- Annex II, Tables 6 and 7: piping category with the exceptions (unstable gas in I or II goes
    to III; above 350 °C in category II under Table 7 goes to III). -/
def pipingCategory (e : Equipment) : Outcome :=
  let base := (pipingTable e.group e.gas).classify e.psMbar e.dn
  if e.gas && e.group == .group1 && e.unstableGas && (base == .cat1 || base == .cat2) then .cat3
  else if e.gas && e.group == .group2 && e.above350C && base == .cat2 then .cat3
  else base

/-- Arts. 4(1), 13, Annex II: the category (or Art. 4(3), or outside) of an item of equipment,
    before the exclusions of Art. 1(2). -/
def classify (e : Equipment) : Outcome :=
  match e.kind with
  | .vessel => vesselCategory e
  | .steamGenerator => table5.classify e.psMbar e.volumeMl
  | .pressureCooker =>
    if inScopePressure e.psMbar then (table5.classify e.psMbar e.volumeMl).max .cat1
    else .outside
  | .piping => pipingCategory e
  | .safetyAccessory p specific =>
    if !inScopePressure e.psMbar then .outside
    else if !p.isCategory then .soundEngineering
    else if specific then p else .cat4
  | .pressureAccessory byV byDN =>
    let a := if byV then vesselCategory e else .outside
    let b := if byDN then pipingCategory e else .outside
    let m := a.max b
    if inScopePressure e.psMbar && m == .outside then .soundEngineering else m

/-- Annex II, Table 2: a group 2 portable extinguisher is at least in category III. -/
theorem extinguisher_at_least_III (e : Equipment) (hk : e.kind = .vessel) (hg : e.group = .group2)
    (hgas : e.gas = true) (hx : e.extinguisherOrBreathing = true) (hp : 500 < e.psMbar) :
    4 ≤ (classify e).rank := by
  have h := Outcome.le_max_right (table2.classify e.psMbar e.volumeMl) .cat3
  simp only [classify, hk, vesselCategory, hg, hgas, hx, inScopePressure, vesselTable]
  simp [hp]
  exact h

/-- Annex II, Tables 1 and 2: the group 1 rule fails with the exceptions (read as applying to
    group 2 gases only, see Assumptions): a 1 L extinguisher
    at 10 bar is category III with a group 2 fluid but under Art. 4(3) with a group 1 fluid. -/
theorem extinguisher_counterexample :
    let x : Equipment := { psMbar := 10000, volumeMl := 1000, extinguisherOrBreathing := true }
    classify x = .cat3 ∧ classify { x with group := .group1 } = .soundEngineering := by decide

/-- Annex II, Table 1: the unstable gas exception only raises the category. -/
theorem vesselCategory_ge_base (e : Equipment) :
    ((vesselTable e.group e.gas).classify e.psMbar e.volumeMl).rank ≤ (vesselCategory e).rank := by
  unfold vesselCategory
  simp only
  split
  · rename_i h
    simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
    rcases h.2 with h2 | h2 <;> rw [h2] <;> decide
  · split
    · exact Outcome.le_max_left _ _
    · exact Nat.le_refl _

/-- Annex II, Tables 1 and 2: for a gas vessel that is not an extinguisher, group 1 is never
    classified lower than group 2 for the same PS and V. -/
theorem group1_ge_group2_vessel (e : Equipment) (hk : e.kind = .vessel) (hgas : e.gas = true)
    (hx : e.extinguisherOrBreathing = false) :
    (classify { e with group := .group2 }).rank ≤ (classify { e with group := .group1 }).rank := by
  obtain ⟨k, g, gas, ps, v, dn, u, x, t⟩ := e
  simp only at hk hgas hx
  subst hk hgas hx
  have h1 := vesselCategory_ge_base
    { kind := .vessel, group := .group1, gas := true, psMbar := ps, volumeMl := v, dn := dn,
      unstableGas := u, extinguisherOrBreathing := false, above350C := t }
  have h2 : vesselCategory
      { kind := .vessel, group := .group2, gas := true, psMbar := ps, volumeMl := v, dn := dn,
        unstableGas := u, extinguisherOrBreathing := false, above350C := t } =
      table2.classify ps v := by
    simp [vesselCategory, vesselTable]
  simp only [classify]
  rw [h2]
  exact Nat.le_trans (group1_ge_group2_gas_vessels ps v) h1

/-! ## Scope (Art. 1) -/

/-- Art. 1(2)(a) to (u): the exclusions from the scope. -/
inductive Exclusion where
  /-- Art. 1(2)(a): pipelines from the last isolation device of an installation. -/
  | pipeline
  /-- Art. 1(2)(b): water supply, distribution and discharge networks; headraces. -/
  | waterNetwork
  /-- Art. 1(2)(c): simple pressure vessels under Directive 2014/29/EU. -/
  | simplePressureVessel
  /-- Art. 1(2)(d): aerosol dispensers under Directive 75/324/EEC. -/
  | aerosol
  /-- Art. 1(2)(e): equipment for the functioning of vehicles. -/
  | vehicle
  /-- Art. 1(2)(f): equipment covered by one of the Directives listed there. -/
  | otherDirective
  /-- Art. 1(2)(g): equipment under Art. 346(1)(b) TFEU. -/
  | military
  /-- Art. 1(2)(h): items designed for nuclear use. -/
  | nuclear
  /-- Art. 1(2)(i): well-control equipment. -/
  | wellControl
  /-- Art. 1(2)(j): casings or machinery where pressure is not a significant design factor. -/
  | machinery
  /-- Art. 1(2)(k): blast furnaces and related equipment. -/
  | blastFurnace
  /-- Art. 1(2)(l): enclosures for high-voltage electrical equipment. -/
  | highVoltageEnclosure
  /-- Art. 1(2)(m): pressurised pipes containing transmission systems. -/
  | cablePipe
  /-- Art. 1(2)(n): ships, rockets, aircraft, mobile offshore units and their equipment. -/
  | shipAircraft
  /-- Art. 1(2)(o): equipment with a flexible casing (tyres, balls, inflatable craft). -/
  | flexibleCasing
  /-- Art. 1(2)(p): exhaust and inlet silencers. -/
  | silencer
  /-- Art. 1(2)(q): bottles or cans for carbonated drinks for final consumption. -/
  | carbonatedDrinks
  /-- Art. 1(2)(r): vessels for the transport and distribution of drinks. -/
  | drinksVessel
  /-- Art. 1(2)(s): transport of dangerous goods (Directives 2008/68/EC, 2010/35/EU, IMDG,
      Chicago Convention). -/
  | dangerousGoods
  /-- Art. 1(2)(t): radiators and pipes in warm water heating systems. -/
  | heatingRadiator
  /-- Art. 1(2)(u): vessels for liquids with a gas pressure above the liquid (in mbar). -/
  | lowPressureLiquidVessel (gasAboveLiquidMbar : Nat)
  deriving DecidableEq, Repr

/-- Art. 1(2): whether the exclusion applies, given the equipment and its category. Point (f)
    requires at most category I; point (r) requires PS·V at most 500 bar·L and PS at most
    7 bar; point (u) requires at most 0.5 bar above the liquid. -/
def Exclusion.applies (e : Equipment) (c : Outcome) : Exclusion → Bool
  | .otherDirective => decide (c.rank ≤ 2)
  | .drinksVessel => decide (e.psMbar * e.volumeMl ≤ 500000000) && decide (e.psMbar ≤ 7000)
  | .lowPressureLiquidVessel g => decide (g ≤ 500)
  | _ => true

/-- Art. 1: the outcome after the exclusions of Art. 1(2). The category is computed first
    because Art. 1(2)(f) depends on it. -/
def outcome (e : Equipment) (exclusions : List Exclusion) : Outcome :=
  let c := classify e
  if exclusions.any (Exclusion.applies e c) then .outside else c

/-- Art. 1(1): equipment with PS at most 0.5 bar is outside the Directive. -/
theorem outside_low_pressure (e : Equipment) (x : List Exclusion) (h : e.psMbar ≤ 500) :
    outcome e x = .outside := by
  have hc : classify e = .outside := by
    have hp : inScopePressure e.psMbar = false := by simp [inScopePressure]; omega
    unfold classify
    split
    · simp [vesselCategory, Table.classify, ladder, hp]
    · simp [Table.classify, ladder, hp]
    · simp [hp]
    · simp [pipingCategory, Table.classify, ladder, hp]
    · simp [hp]
    · simp [vesselCategory, pipingCategory, Table.classify, ladder, hp, Outcome.max,
        Outcome.rank]
  simp [outcome, hc]

/-- Art. 1(2)(f): a category II item covered by the Machinery Directive stays within this
    Directive. -/
theorem otherDirective_cat2 (e : Equipment) :
    Exclusion.applies e .cat2 .otherDirective = false := rfl

/-! ## Conformity assessment procedures (Art. 14, Annex II point 1, Annex III) -/

/-- Art. 14(2), Annex II point 1, Annex III: the conformity assessment procedures. -/
inductive Procedure where
  /-- Annex III, Module A: internal production control. -/
  | A
  /-- Annex III, Module A2: internal production control plus supervised checks at random
      intervals. -/
  | A2
  /-- Annex III, Module D1: quality assurance of the production process. -/
  | D1
  /-- Annex III, Module E1: quality assurance of final inspection and testing. -/
  | E1
  /-- Annex III, Modules B (design type) + D. -/
  | BdesignD
  /-- Annex III, Modules B (design type) + F. -/
  | BdesignF
  /-- Annex III, Modules B (production type) + E. -/
  | BprodE
  /-- Annex III, Modules B (production type) + C2. -/
  | BprodC2
  /-- Annex III, Module H: full quality assurance. -/
  | H
  /-- Annex III, Modules B (production type) + D. -/
  | BprodD
  /-- Annex III, Modules B (production type) + F. -/
  | BprodF
  /-- Annex III, Module G: unit verification. -/
  | G
  /-- Annex III, Module H1: full quality assurance plus design examination. -/
  | H1
  deriving DecidableEq, Repr

/-- Art. 14(2): the rank of the category for which a procedure is listed (each procedure is
    listed for exactly one category). -/
def Procedure.level : Procedure → Nat
  | .A => 2
  | .A2 | .D1 | .E1 => 3
  | .BdesignD | .BdesignF | .BprodE | .BprodC2 | .H => 4
  | .BprodD | .BprodF | .G | .H1 => 5

/-- Art. 14(2), Annex II point 1: the procedures listed for a category. -/
def procedures : Outcome → List Procedure
  | .cat1 => [.A]
  | .cat2 => [.A2, .D1, .E1]
  | .cat3 => [.BdesignD, .BdesignF, .BprodE, .BprodC2, .H]
  | .cat4 => [.BprodD, .BprodF, .G, .H1]
  | _ => []

/-- Art. 14(2): `level` is consistent with the lists of Art. 14(2). -/
theorem procedures_level (c : Outcome) (p : Procedure) (h : p ∈ procedures c) :
    p.level = c.rank := by
  cases c <;> cases p <;> simp_all [procedures, Procedure.level, Outcome.rank]

/-- Art. 14(3): the manufacturer may choose a procedure of the category or of a higher one. -/
def permitted (c : Outcome) (p : Procedure) : Bool := c.isCategory && decide (c.rank ≤ p.level)

/-- Art. 14(3): a procedure permitted for a higher category is permitted for a lower one. -/
theorem permitted_mono {c c' : Outcome} (hc : c.isCategory = true) (h : c.rank ≤ c'.rank)
    {p : Procedure} (hp : permitted c' p = true) : permitted c p = true := by
  simp only [permitted, Bool.and_eq_true, decide_eq_true_eq] at hp ⊢
  exact ⟨hc, by omega⟩

/-- Art. 14(3): no conformity assessment procedure for Art. 4(3) equipment. -/
theorem not_permitted_sound (p : Procedure) : permitted .soundEngineering p = false := rfl

/-- Art. 19(4), Annex III: a notified body takes part in every procedure except Module A. -/
def Procedure.notifiedBody (p : Procedure) : Bool := p != .A

/-- Art. 14(2), Annex III: from category II upwards every permitted procedure involves a
    notified body. -/
theorem notifiedBody_from_cat2 {c : Outcome} {p : Procedure} (hc : 3 ≤ c.rank)
    (hp : permitted c p = true) : p.notifiedBody = true := by
  simp only [permitted, Bool.and_eq_true, decide_eq_true_eq] at hp
  cases p <;> simp_all [Procedure.notifiedBody, Procedure.level] <;> omega

/-- Art. 14(4): minimum unexpected visits by the notified body in the first year of
    manufacturing, for categories III and IV under a quality assurance procedure, for vessels
    of Art. 4(1)(a)(i), group 1 liquid vessels of Art. 4(1)(a)(ii) first indent and Art. 4(1)(b)
    equipment. -/
def minVisitsFirstYear (e : Equipment) (c : Outcome) (qualityAssurance : Bool) : Nat :=
  let concerned := match e.kind with
    | .vessel => e.gas || e.group == .group1
    | .steamGenerator | .pressureCooker => true
    | _ => false
  if concerned && qualityAssurance && decide (4 ≤ c.rank) then 2 else 0

/-- Art. 14(5): under Module H, one-off production of category III vessels and Art. 4(1)(b)
    equipment needs a final assessment by the notified body for each unit. -/
def finalAssessmentEachUnit (e : Equipment) (c : Outcome) (p : Procedure) (oneOff : Bool) : Bool :=
  oneOff && p == .H && c == .cat3 &&
    match e.kind with
    | .vessel | .steamGenerator | .pressureCooker => true
    | _ => false

/-- Annex II, Table 5: the design of a pressure cooker must be assessed under a procedure of at
    least category III. -/
def pressureCookerDesignOk (p : Procedure) : Bool := decide (4 ≤ p.level)

/-- Art. 4(2) second subparagraph and Annex II, Table 4: how warm water assemblies (at most
    110 °C, manually fed with solid fuels, PS·V > 50 bar·L) are assessed. -/
inductive WarmWaterAssessment where
  /-- Annex II, Table 4: EU-type examination (Module B, design type) against the listed points. -/
  | moduleBDesignType
  /-- Annex II, Table 4: full quality assurance (Module H). -/
  | moduleH
  deriving DecidableEq, Repr

/-- Annex II, Table 4: the two assessments open to warm water assemblies. -/
def warmWaterAssessments : List WarmWaterAssessment := [.moduleBDesignType, .moduleH]

/-- Art. 4(2) second subparagraph: the points of Annex I that apply to such assemblies. -/
def warmWaterRequirements : List String := ["2.10", "2.11", "3.4", "5(a)", "5(d)"]

/-- Art. 4(2) second subparagraph: the derogation applies above PS·V = 50 bar·L (mbar·mL). -/
def warmWaterDerogation (ps v : Nat) (atMost110C manualSolidFuel : Bool) : Bool :=
  atMost110C && manualSolidFuel && decide (50000000 < ps * v)

/-- Art. 14(7): the experimental derogation: national authorisation without the procedures. -/
def experimentalAllowed (authorised interestOfExperimentation : Bool) : Bool :=
  authorised && interestOfExperimentation

/-! ## Assemblies (Art. 4(2), Art. 14(6)) -/

/-- Art. 4(2), Art. 14(6): an item of an assembly. -/
structure Item where
  /-- Art. 14(6)(a): category of the item. -/
  category : Outcome
  /-- Art. 14(6)(b): the item is a safety accessory. -/
  safetyAccessory : Bool := false
  /-- Art. 14(6)(a): already assessed and CE marked separately. -/
  alreadyCE : Bool := false
  /-- Art. 4(2)(a): fired or otherwise heated with a risk of overheating. -/
  firedOverheating : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(2): an assembly. -/
structure Assembly where
  /-- Art. 2(6): its items of pressure equipment. -/
  items : List Item
  /-- Art. 4(2)(a): generates steam or superheated water above 110 °C. -/
  steamAbove110C : Bool := false
  /-- Art. 4(2)(b): the manufacturer intends to place it on the market as an assembly. -/
  intendedAsAssembly : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(2) first subparagraph: the assembly satisfies Annex I if it includes at least one
    Art. 4(1) item and is either a steam assembly with a fired item (point (a)) or intended as an
    assembly (point (b)). -/
def Assembly.covered (a : Assembly) : Bool :=
  a.items.any (fun i => i.category.isCategory) &&
    ((a.steamAbove110C && a.items.any (·.firedOverheating)) || a.intendedAsAssembly)

/-- Art. 14(6)(a): the items that must be assessed individually. -/
def Assembly.toAssess (a : Assembly) : List Item :=
  a.items.filter (fun i => i.category.isCategory && !i.alreadyCE)

/-- Art. 14(6)(b): the integration is assessed at the highest category of the items other than
    safety accessories. -/
def Assembly.integrationCategory (a : Assembly) : Outcome :=
  highest ((a.items.filter (fun i => !i.safetyAccessory)).map (·.category))

/-- Art. 14(6)(c): protection is assessed at the highest category of the protected items. -/
def protectionCategory (protected_ : List Outcome) : Outcome := highest protected_

/-- Art. 14(6)(b): a safety accessory in category IV does not raise the integration category. -/
theorem integration_ignores_safety (a : Assembly) (c : Outcome) :
    ({ a with items := a.items ++ [({ category := c, safetyAccessory := true } : Item)] }).integrationCategory =
      a.integrationCategory := by
  simp [Assembly.integrationCategory, List.filter_append]

/-! ## CE marking (Arts. 4(3), 16(2), 18, 19, 43c(7)) -/

/-- Arts. 4(3), 6(2), 19(1): this Directive provides for the CE marking only on Art. 4(1) and
    (2) equipment. -/
def providesCE (o : Outcome) : Bool := o.isCategory

/-- Arts. 6(2), 16(2), 19(1), 43c(7): the CE marking must be affixed, unless a user inspectorate
    assessed the equipment or it was authorised under the emergency derogation. -/
def ceRequired (o : Outcome) (userInspectorate crisisAuthorisation : Bool) : Bool :=
  providesCE o && !userInspectorate && !crisisAuthorisation

/-- Art. 4(3): below or equal to the limits, no CE marking under this Directive. -/
theorem no_ce_below_threshold (u x : Bool) : ceRequired .soundEngineering u x = false := rfl

/-- Art. 4(3): equipment classified under Art. 4(3) never requires the CE marking. -/
theorem no_ce_art4_3 (e : Equipment) (u x : Bool) (h : classify e = .soundEngineering) :
    ceRequired (classify e) u x = false := by rw [h]; rfl

/-- Arts. 4(3) and 18, Art. 30(2) of Regulation (EC) No 765/2008 (reused from
    `Accreditation.CEAffixing`): if no other Union act provides for the CE marking, it is
    lawfully affixed only on equipment of categories I to IV. -/
theorem ce_affixing_needs_category (o : Outcome) (a : CEAffixing)
    (hp : a.legislationProvidesCE = providesCE o) (hl : a.lawful = true) : o.isCategory = true := by
  have := Accreditation.ce_only_where_provided a hl
  rw [hp] at this
  exact this

/-- Art. 16(2): equipment assessed by a user inspectorate does not bear the CE marking. -/
theorem no_ce_user_inspectorate (o : Outcome) (x : Bool) : ceRequired o true x = false := by
  simp [ceRequired]

/-- Art. 19(4): the CE marking is followed by the notified body's number when that body is
    involved in the production control phase. -/
def nbNumberRequired (p : Procedure) : Bool := p.notifiedBody

/-- Art. 19(3): the CE marking is affixed before placing on the market. -/
def ceTimely (affixed placed : Date) : Bool := decide (affixed ≤ placed)

/-- Art. 16(5): the modules of the production phase open to user inspectorates are A2, C2, F
    and G. -/
def userInspectorateOk : Procedure → Bool
  | .A2 | .BprodC2 | .BdesignF | .BprodF | .G => true
  | _ => false

/-! ## Economic operators (Arts. 3, 5 to 11) -/

/-- Arts. 6 to 9: duties that depend on the regime of the equipment. -/
inductive Duty where
  /-- Art. 6(1) first subparagraph: design and manufacture per Annex I. -/
  | essentialRequirements
  /-- Art. 6(1) second subparagraph, Art. 4(3): sound engineering practice of a Member State. -/
  | soundEngineeringPractice
  /-- Art. 6(2): technical documentation (Annex III). -/
  | technicalDocumentation
  /-- Art. 6(2): conformity assessment procedure of Art. 14. -/
  | conformityAssessment
  /-- Art. 6(2) second subparagraph: EU declaration of conformity and CE marking. -/
  | declarationAndCE
  /-- Art. 6(5): type, batch or serial number. -/
  | identificationNumber
  /-- Art. 6(6): name and postal address. -/
  | contactDetails
  /-- Art. 6(7) first subparagraph: instructions per Annex I points 3.3 and 3.4. -/
  | instructionsAnnexI
  /-- Art. 6(7) second subparagraph, Art. 4(3): adequate instructions for use. -/
  | adequateInstructions
  deriving DecidableEq, Repr

/-- Art. 6: the manufacturer's duties for Art. 4(1) and (2) equipment and for Art. 4(3)
    equipment. -/
def manufacturerDuties (o : Outcome) : List Duty :=
  if o.isCategory then
    [.essentialRequirements, .technicalDocumentation, .conformityAssessment, .declarationAndCE,
      .identificationNumber, .contactDetails, .instructionsAnnexI]
  else if o == .soundEngineering then
    [.soundEngineeringPractice, .identificationNumber, .contactDetails, .adequateInstructions]
  else []

/-- Art. 8(2): what the importer checks before placing on the market. For Art. 4(3) equipment
    the second subparagraph also mentions the technical documentation. -/
def importerChecks (o : Outcome) : List Duty :=
  if o.isCategory then
    [.conformityAssessment, .technicalDocumentation, .declarationAndCE, .instructionsAnnexI,
      .identificationNumber, .contactDetails]
  else if o == .soundEngineering then
    [.technicalDocumentation, .adequateInstructions, .identificationNumber, .contactDetails]
  else []

/-- Art. 9(2): what the distributor checks before making available. -/
def distributorChecks (o : Outcome) : List Duty :=
  if o.isCategory then [.declarationAndCE, .instructionsAnnexI, .identificationNumber,
    .contactDetails]
  else if o == .soundEngineering then [.adequateInstructions, .identificationNumber,
    .contactDetails]
  else []

/-- Arts. 4(3), 6(2): no conformity assessment duty for Art. 4(3) equipment. -/
theorem sound_no_assessment : Duty.conformityAssessment ∉ manufacturerDuties .soundEngineering := by
  decide

/-- Art. 7(1): the obligations of Art. 6(1) and the drawing up of technical documentation are not
    part of the authorised representative's mandate. -/
def mandateExcluded : List Duty :=
  [.essentialRequirements, .soundEngineeringPractice, .technicalDocumentation]

/-- Art. 10 (same wording as Art. 10 of Directive 2014/35/EU, reused from `LowVoltage`): an
    importer or distributor that brands or modifies the equipment is a manufacturer. -/
def effectiveRole (r : Role) (ownNameOrMark modifiesAffectingCompliance : Bool) : Role :=
  LowVoltage.effectiveRole r ownNameOrMark modifiesAffectingCompliance

/-- Art. 10: a distributor selling under its own name is a manufacturer. -/
theorem own_brand_distributor : effectiveRole .distributor true false = .manufacturer := rfl

/-- Arts. 6(3), 7(2)(a), 8(8): end of the 10-year retention period after placing on the market. -/
def retentionEnd (placed : Date) : Date := placed.addMonths 120

/-- Arts. 6(3), 7(2)(a), 8(8): the same 10 years as `LowVoltage.retentionEnd`. -/
theorem retentionEnd_eq_lvd (placed : Date) :
    retentionEnd placed = LowVoltage.retentionEnd placed := rfl

/-- Art. 11: suppliers and customers must be identifiable for 10 years after the supply. -/
def mustIdentify (supplied today : Date) : Bool := decide (today ≤ supplied.addMonths 120)

/-- Art. 5(1): Member States may not restrict, on grounds of pressure risks, equipment complying
    with the Directive or with Art. 4(3). -/
def mayRestrictOnPressureGrounds (compliesDirective compliesArt4_3 : Bool) : Bool :=
  !compliesDirective && !compliesArt4_3

/-- Art. 3(3): non-compliant equipment may be shown at trade fairs with a visible sign. -/
def tradeFairShowingAllowed (complies visibleSign : Bool) : Bool := complies || visibleSign

/-- Art. 3(2): the stage at which a national requirement applies. -/
inductive Stage where
  /-- Arts. 3(1), 5(1): making available on the market or putting into service. -/
  | marketingOrPuttingIntoService
  /-- Art. 3(2): installation or use. -/
  | installationOrUse
  deriving DecidableEq, Repr

/-- Art. 3(2), C-653/21: a national requirement on pressure equipment. -/
structure NationalRequirement where
  /-- Art. 2(31): the equipment bears the CE marking. -/
  ceMarked : Bool := true
  /-- Art. 3(2): stage at which it applies. -/
  stage : Stage
  /-- C-653/21: the requirement is not among the essential safety requirements of Annex I. -/
  beyondEssentialRequirements : Bool := true
  /-- Art. 3(2): it entails modifications of the equipment in a way not specified. -/
  entailsModification : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(2) with Art. 2(31) and Art. 5(1), C-653/21 (operative part): additional requirements
    for making available or putting into service of CE-marked equipment are precluded, whether
    or not they entail a modification; requirements on use are allowed unless they entail a
    modification. -/
def NationalRequirement.precluded (r : NationalRequirement) : Bool :=
  r.ceMarked &&
    match r.stage with
    | .marketingOrPuttingIntoService => r.beyondEssentialRequirements
    | .installationOrUse => r.entailsModification

/-- C-653/21: fire-safety requirements on CE-marked equipment with flammable refrigerants,
    imposed for making available or putting into service, are precluded. -/
theorem c653_21 : ({ stage := .marketingOrPuttingIntoService } : NationalRequirement).precluded =
    true := rfl

/-- Art. 3(2): a user-protection rule during use with no modification is allowed. -/
theorem use_rule_allowed : ({ stage := .installationOrUse } : NationalRequirement).precluded =
    false := rfl

/-! ## Annex I, points 7.4 and 7.5 -/

/-- Annex I, point 7.4: minimum hydrostatic test pressure of a vessel (mbar, rounded up): the
    greater of 1.25 times the maximum loading in service and 1.43 times PS. -/
def testPressure (maxLoadingMbar ps : Nat) : Nat :=
  max ((maxLoadingMbar * 125 + 99) / 100) ((ps * 143 + 99) / 100)

/-- Annex I, point 7.4: the test pressure is at least 1.43 times PS. -/
theorem testPressure_ge (l ps : Nat) : ps * 143 ≤ testPressure l ps * 100 := by
  unfold testPressure
  have h := Nat.le_max_right ((l * 125 + 99) / 100) ((ps * 143 + 99) / 100)
  omega

/-- Annex I, point 7.4: the test pressure exceeds PS whenever PS is positive. -/
theorem ps_lt_testPressure (l ps : Nat) (h : 0 < ps) : ps < testPressure l ps := by
  have := testPressure_ge l ps
  omega

/-- Annex I, point 7.5: a steel is sufficiently ductile with an elongation after rupture of at
    least 14 % and a bending rupture energy of at least 27 J. -/
def ductileSteel (elongationPct ruptureEnergyJ : Nat) : Bool :=
  decide (14 ≤ elongationPct) && decide (27 ≤ ruptureEnergyJ)

/-! ## Emergency procedures (Arts. 43a to 43c) -/

/-- Art. 43a(1) to (3): the emergency procedures apply only with an implementing act under
    Art. 28 of Regulation (EU) 2024/2747, to crisis-relevant goods, during the emergency mode. -/
def emergencyApplies (implementingAct crisisRelevant emergencyActive : Bool) : Bool :=
  implementingAct && crisisRelevant && emergencyActive

/-- Art. 43b(1): prioritisation concerns procedures with mandatory notified body involvement. -/
def prioritised (p : Procedure) : Bool := p.notifiedBody

/-- Art. 43c(6)(c): an authorisation cannot run beyond the last day of the emergency mode. -/
def authorisationEndOk (endDate emergencyLastDay : Date) : Bool :=
  decide (endDate ≤ emergencyLastDay)

/-- Art. 43c(7): authorised equipment does not bear the CE marking. -/
theorem no_ce_crisis (o : Outcome) (u : Bool) : ceRequired o u true = false := by
  simp [ceRequired]

/-! ## Dates (Arts. 48 to 51) -/

/-- Art. 51: publication in OJ L 189 of 27 June 2014. -/
def published : Date := ⟨2014, 6, 27⟩

/-- Art. 51 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 51: the Directive entered into force on 17 July 2014. -/
theorem inForce_eq : inForce = ⟨2014, 7, 17⟩ := by decide

/-- Art. 49(1): transposition of Art. 13 by 28 February 2015. -/
def art13Transposition : Date := ⟨2015, 2, 28⟩

/-- Art. 49(1), Art. 50 first paragraph: Art. 13 applies, and Art. 9 of Directive 97/23/EC is
    deleted, from 1 June 2015. -/
def art13Application : Date := ⟨2015, 6, 1⟩

/-- Art. 49(2): transposition of the rest by 18 July 2016. -/
def transposition : Date := ⟨2016, 7, 18⟩

/-- Art. 49(2), Art. 51 second paragraph, Art. 50 second paragraph: application from, and repeal
    of Directive 97/23/EC with effect from, 19 July 2016. -/
def application : Date := ⟨2016, 7, 19⟩

/-- Arts. 49 to 51: the dates are in order. -/
theorem dates_ordered :
    published < inForce ∧ inForce < art13Transposition ∧ art13Transposition < art13Application ∧
      art13Application < transposition ∧ transposition < application := by decide

/-- Art. 48(1): last day of placing on the market for equipment complying with the national
    rules in force at the date of application of Directive 97/23/EC. -/
def oldNationalCutoff : Date := ⟨2002, 5, 29⟩

/-- Art. 48(2): the equipment may be made available on the market (this Directive, or Directive
    97/23/EC if placed on the market before 19 July 2016). -/
def mayBeMadeAvailable (placed : Date) (complies2014 complies97 : Bool) : Bool :=
  complies2014 || (complies97 && decide (placed < application))

/-- Art. 48(1) and (2): the equipment may be put into service; Art. 48(1) adds equipment
    complying with the national rules in force when Directive 97/23/EC began to apply, placed on
    the market until 29 May 2002. -/
def mayBePutIntoService (placed : Date) (complies2014 complies97 compliesOldNational : Bool) :
    Bool :=
  mayBeMadeAvailable placed complies2014 complies97 ||
    (compliesOldNational && decide (placed ≤ oldNationalCutoff))

/-- Art. 48(2): equipment complying with Directive 97/23/EC placed on 19 July 2016 needs the new
    Directive; placed on 18 July 2016 it does not. -/
theorem art48_cutoff :
    mayBeMadeAvailable ⟨2016, 7, 19⟩ false true = false ∧
      mayBeMadeAvailable ⟨2016, 7, 18⟩ false true = true := by decide

/-- Art. 48(1) only protects putting into service, not making available. -/
theorem art48_1_service_only :
    mayBePutIntoService ⟨2001, 3, 1⟩ false false true = true ∧
      mayBeMadeAvailable ⟨2001, 3, 1⟩ false false = false := by decide

end EuLaw.InternalMarket.PressureEquipment
