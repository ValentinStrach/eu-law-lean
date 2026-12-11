import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Fisheries.LandingObligation
import EuLawLean.Fisheries.Quotas
import EuLawLean.Fisheries.Control

/-!
# Regulation (EU) 2019/1241: technical measures for fisheries

Regulation (EU) 2019/1241 of the European Parliament and of the Council of 20 June 2019 on the
conservation of fisheries resources and the protection of marine ecosystems through technical
measures (OJ L 198, 25.7.2019, p. 105), ELI <http://data.europa.eu/eli/reg/2019/1241/oj>.

Source: consolidated version 02019R1241-20260101 (1 January 2026), retrieved from CELLAR on
11 December 2026. It includes amendments M1 (Delegated Regulation 2020/2013) to M27 (Delegated
Regulation 2025/2593) and the corrigendum of 29 August 2025; M15 (Regulation (EU) 2024/2594)
deleted Chapter VI (Art. 28) and Art. 5(h). CELLAR records four later amending acts, of which
only the titles and dates were read: Delegated Regulations 2026/450 (Baltic Proper harbour
porpoise), 2026/2400 (deleting the measures for the Northern Midsea Bank), 2026/1915 (red
seabream in ICES subareas 6 to 8) and 2026/2034 (common dolphin and small cetaceans in the Bay of
Biscay). Their texts were not read. By their titles they concern measures for sensitive species
(Annex XIII; the Northern Midsea Bank measures are in Annex XIII, Part A, point 3, Baltic special
measures) and red seabream in ICES subareas 6 to 8 (North Western and South Western Waters), not
the provisions sampled below.
Pending proposals were not checked against their text; none is modelled.

Only the operative articles and a small sample of Annex entries are modelled; the Annexes are
large and every Annex figure below was read in the consolidated text.

## Checked figures and rules

* Art. 2(2): Arts. 7, 10, 11 and 12 also apply to recreational fishing. Art. 2(3), 25 and 26:
  the technical measures do not apply to scientific investigations and to direct restocking or
  transplantation carried out under the conditions of Arts. 25 and 26.
* Art. 5: the seven fishing zones (North Sea; Baltic Sea; North Western, South Western waters;
  Mediterranean; Black Sea; Union waters in the Indian Ocean and West Atlantic).
* Art. 7(1): prohibited methods: (a) toxic, stupefying or corrosive substances; (b) electric
  current, except the electric pulse trawl only under Part D of Annex V; (c) explosives;
  (d) pneumatic hammers or other percussive instruments; (e) towed devices for harvesting
  corals; (f) St Andrew's cross and similar grabs; (g) any projectile, except those used to kill
  caged or trapped tuna and hand-held spears and spear guns used in recreational fishing without
  an aqualung, from dawn until dusk. Art. 7(2): Art. 7 applies to Union vessels in international
  and third-country waters, except where rules of multilateral fisheries organisations, of
  agreements or of a third country specifically provide otherwise.
* Annex V, Part D: pulse trawl prohibited in all Union waters as of 1 July 2021; until 30 June
  2021 allowed only in ICES divisions 4b and 4c south of the 55 N / 56 N rhumb line, with no
  more than 5 % of the beam trawler fleet per Member State, maximum power in kW of each beam trawl
  no more than beam length in metres times 1.25, effective voltage between electrodes no more
  than 15 V, an automatic computer management system recording at least the last 100 tows that
  non-authorised personnel cannot modify, no tickler chains; no new licences in that period.
* Art. 8(1): the mesh size of towed gear is the minimum mesh size of any codend and extension
  piece on board. Art. 8(2): with dredges on board no transhipment; Baltic: at least 85 % by live
  weight of molluscs and/or Furcellaria lumbricalis; other basins except the Mediterranean: at
  least 95 % bivalve molluscs, gastropods and sponges; unintended catches of species subject to
  the landing obligation are excluded and counted against quotas. Art. 8(3): nets towed
  simultaneously have the same nominal mesh size.
* Art. 9: driftnets of individual or total length over 2.5 km prohibited (1); no driftnets for
  Annex III species (2); no driftnet at all in the Baltic (3); no bottom-set gillnets, entangling
  or trammel nets for albacore, bluefin tuna, Ray's bream, swordfish and the listed sharks (4);
  Mediterranean: up to three incidental specimens of those sharks if not protected (5); none of
  those nets where charted depth exceeds 200 m (6), except the Annex V to VII Part C derogations
  between 200 and 600 m and the whole Mediterranean (7).
* Annex III (sample): albacore, bluefin tuna, swordfish, sharks Hexanchus griseus, Cetorhinus
  maximus and Lamnidae, all cephalopods.
* Art. 10(1) and (2): Annex IV Habitats Directive fish and shellfish (unless an Art. 16
  derogation) may not be caught, retained, transhipped or landed; Union vessels may not fish
  for, retain, tranship, land, store, sell, display or offer for sale Annex I species or species
  whose fishing is prohibited under other Union acts. Art. 10(3): accidental catches are
  released promptly. Annex I (sample of entries with simple scope): sawfish, angel shark and the
  two sturgeons in all Union waters; basking shark and white shark in all waters.
* Art. 11(1) to (3): marine mammals, reptiles and seabirds: same prohibitions; retention only
  for recovery or research, with the authorities informed.
* Art. 12 and Annex II (sample): Belgica and Hovland Mound Provinces (bottom trawls or similar
  towed nets, bottom-set gillnets, entangling and trammel nets, bottom-set longlines); El
  Cachucho (bottom trawls, those nets and bottom-set longlines; point 1.2 derogation for
  authorised longliners south of 44 N, point 1.3 VMS); Madeira and Canary Islands, Azores (those
  nets at depths over 200 m, bottom trawls or similar towed gear).
* Art. 13(1) to (4): minimum conservation reference sizes (Part A of Annexes V to X) protect
  juveniles under Art. 15(11) and (12) of Regulation 1380/2013 and are minimum marketing sizes;
  with several measuring methods a specimen is not undersized if any method reaches the size;
  lobsters with a size in Annexes V to VII are retained and landed whole.
* Annex V, Part A, North Sea column: cod 35 cm, haddock 30, saithe 35, hake 27, sole 24,
  plaice 27, whiting 27, mackerel 30, herring 20, horse mackerel 15, anchovy 12 (the alternative
  "or 90 individuals per kg" is not modelled), sardine 11, bass
  42; Norway lobster total length 85 mm, carapace 25 mm, tails 46 mm; lobster carapace 87 mm.
  Footnote (4): sizes of sardine, anchovy, herring, horse mackerel and mackerel do not apply
  within 10 % by live weight of the catches retained on board of each species.
* Annex VIII, Part A (Baltic): cod 35 cm (SD 22-32), plaice 25 (22-32), salmon 60 (22-30 and 32)
  and 50 (31), flounder 23 (22-25), 21 (26-28), 18 (29-32 south of 59 N), turbot 30, eel 35,
  sea trout 40 (22-25 and 29-32) and 50 (26-28).
* Annex IX, Part A (Mediterranean): bass 25 cm, anchovy 9, hake 20, red mullets 11, red sea
  bream 33, sardine 11, mackerel 18, sole 20, horse mackerel 15; Norway lobster 20 mm CL or
  70 mm TL; lobster 105 mm CL or 300 mm TL (the per-kg conversions of footnotes (1) and (2) are
  not modelled). Footnote (4): the sardine size does not apply to
  fries landed for human consumption caught by boat or shore seines under a national
  management plan, stock within safe biological limits.
* Annex V, Part B, point 1 (North Sea towed gear): baseline 120 mm; 90 mm in the Skagerrak with
  otter trawls and in the Kattegat with otter trawls or seines. Derogations if the conditions are
  met and cod, haddock and saithe by-catch does not exceed 20 % of the catch landed: 100 mm
  plaice and sole south of 57 30 N; 80 mm Norway lobster (70 mm square or 90 mm diamond in the
  Skagerrak and Kattegat); 32 mm Northern prawn (35 mm Skagerrak and Kattegat); 16 mm small
  pelagics; less than 16 mm sandeel. Footnote (1): beam trawls of 32 to 99 mm banned north of the
  55 N / 56 N line, 32 to 119 mm in ICES 2a and subarea 4 north of 56 N. Footnote (7): beam
  length, or aggregate beam length, at most 24 m. Footnotes (8) and (9): otter trawls in the
  Skagerrak and Kattegat and seines in the Kattegat below 120 mm need a top panel (270 mm diamond
  or 140 mm square, or seasonally a 120 mm square panel in the Kattegat).
* Annex VIII, Part B (Baltic): towed 120 mm T90 or 105 mm with a 120 mm Bacoma window; with cod
  by-catch up to 10 %: 90 mm flatfish (no beam trawl) and whiting in SD 22-23, 32 mm herring,
  mackerel, horse mackerel, blue whiting in SD 22-27, 16 mm sprat in SD 22-27 (herring up to 45 %),
  less than 16 mm sandeel. Static nets 110 mm, 157 mm for salmon; table footnote: nets over 9 km
  (vessels under 12 m) or 21 km (over 12 m) prohibited, immersion at most 48 hours except under
  ice cover.
* Annex IX, Parts B and C (Mediterranean): towed 40 mm square mesh codend or, on duly justified
  request, 50 mm diamond, only one type on board; 20 mm for sardine and anchovy; surrounding
  nets 14 mm; bottom-set gillnets 16 mm; bottom-set longlines at most 5 000 hooks (7 000 on trips
  over 3 days); surface longlines 2 500 hooks for swordfish, 5 000 for albacore; spare hooks on
  trips over 2 days; no spear guns with an aqualung or at night.
* Art. 15(1): regional measures in Annexes V (North Sea) to XI.
* Art. 25(1): research: flag State permission, the Commission and coastal Member State informed
  at least two weeks in advance, fishing authorisation, observer if requested, more than six
  commercial vessels: the Commission informed at least three months in advance, pulse trawl only
  under a reviewed protocol. Art. 25(2): research catches may be sold if counted against quotas
  where applicable and either meeting the sizes or sold for purposes other than direct human
  consumption.
* Art. 26: restocking or transplantation with permission; in another Member State's waters, at
  least 20 calendar days' notice.
* Art. 27(1), (2) and (4): catch percentages by live weight landed after each trip; Norway lobster
  tails count three times their weight. The landed quantities are those of
  `EuLaw.Fisheries.Control` (`Trip.totalLanded`, `SpeciesRecord.actual`); catches counted against
  quotas (Arts. 8(2) and 25(2)) feed the overfishing of `EuLaw.Fisheries.Quotas`.
* Art. 32: references to the deleted Annex III to Regulation 1967/2006 (used by
  `LandingObligation.Species.mediterraneanMinSize`) are construed as references to this
  Regulation (Annex IX, Part A). Art. 34 replaced Art. 15(12) of Regulation 1380/2013, which
  `LandingObligation.useLawful` already models.
* Art. 40: entry into force on the twentieth day following publication (25 July 2019), that is
  14 August 2019, the date used in Arts. 15(5) and 29(2).

## Case law

C-259/21, Parliament v Council (24 November 2022): the Court dismissed the action against
Regulation 2021/92. In its reasoning (para. 81) it read the "other Union legal acts" of
Art. 10(2) as including Council regulations fixing fishing opportunities under Art. 43(3) TFEU;
`ProtectedStatus.otherUnionAct` covers them.

## Assumptions

* Art. 7(1)(g): "from dawn until dusk" qualifies only the recreational spear exception.
* Art. 7(2) is modelled as a single input: specific rules providing otherwise outside Union
  waters disapply Art. 7 entirely.
* Annex II: a beam trawl is a bottom trawl (Art. 6(13) and (16)); Danish seines (Art. 6(18)) are
  "similar towed nets"; dredges are also "similar towed gear" in Madeira, Canaries and Azores.
* Annex III and Art. 9(4): white shark (Carcharodon carcharias) is counted under Lamnidae, a
  taxonomic fact not stated in the text. Annex III names "Oceanic sea breams: Brama rayi" while
  Art. 9(4)(c) names Ray's bream (Brama brama); Ray's bream is not treated as an Annex III
  species.
* Art. 9(5): a specimen listed in Annex I is a protected species under Union law.
* Art. 8(2): unintended catches of landing-obligation species are excluded from the base of the
  85 % and 95 % percentages (they "shall not apply" to them).
* Art. 13(3): a specimen with no measurement under any method of its size is undersized.
* Annex V, Part A, footnote (4): the 10 % tolerance is computed against the catch of that species
  retained on board (first sentence); where the tolerance applies the size does not apply, so the
  catch may be marketed. The second block of sizes in Annex V, Part A (cod 30 cm, ...) has no
  column header in the extracted text and is not modelled.
* Annex V, Part B: when the table entry is larger than the baseline the smaller of the two applies.
* Annex VIII, Part B, point 1.3 (ICES SD 22 to 26 when directed cod fishing is prohibited) is not
  modelled: it derogates from point 1.1 and from the first entry of the table (flatfish and
  whiting), so `BalticTowedUse.requiredMesh` returns `none` (outside the model) whenever one of
  those would apply in that case, as it does for codends that are neither T90 nor Bacoma.
* Annex VIII, Part B, point 2.2 footnote: the length limits are read as applying to the table
  derogations; a vessel of exactly 12 m (neither "less than" nor "more than" 12 m) gets 21 km.
* Annex IX, Part C, point 4.3: "an equivalent number of spare hooks" is the permitted number.
* Art. 25(1)(b) and (e): "at least two weeks" is 14 days and "at least three months" is counted
  with `Date.addMonths`; notice date plus the period must not be after the start.
* The by-catch percentages (Annex V and VIII, Part B; Art. 27(2)) are compared exactly by cross
  multiplication on kilograms.
-/

namespace EuLaw.Fisheries.TechnicalMeasures

open EuLaw.Time

/-! ## Fishing zones and scope, Arts. 2 and 5 -/

/-- Art. 5(a) to (g): the Union fishing zones, plus waters outside them (international waters
    and third-country waters, Art. 7(2)). -/
inductive Waters where
  | northSea
  | balticSea
  | northWestern
  | southWestern
  | mediterranean
  | blackSea
  /-- Art. 5(g): Union waters in the Indian Ocean and the West Atlantic. -/
  | outermost
  /-- International waters and waters of third countries. -/
  | outsideUnion
  deriving DecidableEq, Repr

/-- Art. 5: the waters are one of the Union fishing zones. -/
def Waters.isUnionZone : Waters → Bool
  | .outsideUnion => false
  | _ => true

/-- Art. 15(1): the Annex holding the regional technical measures of each zone. -/
def Waters.regionalAnnex : Waters → Option Nat
  | .northSea => some 5
  | .northWestern => some 6
  | .southWestern => some 7
  | .balticSea => some 8
  | .mediterranean => some 9
  | .blackSea => some 10
  | .outermost => some 11
  | .outsideUnion => none

/-- Helper for Art. 13(1)(a): the area of the landing obligation of Art. 15(1) of Regulation
    1380/2013 (the Mediterranean has its own rule for species with a minimum size). -/
def Waters.loArea : Waters → LandingObligation.Area
  | .mediterranean => .mediterranean
  | _ => .other

/-- Art. 2(1) to (3): the purpose of a fishing operation. -/
inductive Purpose where
  | commercial
  /-- Art. 2(2): recreational fishing. -/
  | recreational
  /-- Art. 2(3)(a) and Art. 25: scientific investigations. -/
  | scientific
  /-- Art. 2(3)(b) and Art. 26: direct restocking or transplantation. -/
  | restocking
  deriving DecidableEq, Repr

/-- Art. 2(3), 25(1) and 26(1): the technical measures apply, unless the operation is research
    or restocking carried out under the conditions of Arts. 25 and 26 (`conditionsMet`). -/
def measuresApply (p : Purpose) (conditionsMet : Bool) : Bool :=
  match p with
  | .commercial | .recreational => true
  | .scientific | .restocking => !conditionsMet

/-- Art. 2 and 7(2): a fishing operation. -/
structure Operation where
  purpose : Purpose
  /-- The conditions of Art. 25(1) or 26 are fulfilled (relevant for research and restocking). -/
  exemptionConditions : Bool := false
  waters : Waters
  /-- Art. 7(2): rules of a multilateral fisheries organisation, of an agreement or of the third
      country specifically provide otherwise (relevant outside Union waters). -/
  otherRulesOtherwise : Bool := false
  date : Date
  deriving DecidableEq, Repr

/-! ## Prohibited methods, Art. 7 and Annex V Part D -/

/-- Art. 7(1)(g): a projectile and the circumstances of its use. -/
structure Projectile where
  /-- Used to kill caged or trapped tuna. -/
  killsCagedTuna : Bool
  /-- A hand-held spear or a spear gun. -/
  spearOrSpearGun : Bool
  recreational : Bool
  aqualung : Bool
  /-- Used between dawn and dusk. -/
  daylight : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1)(g): the two exceptions to the projectile ban. -/
def Projectile.excepted (p : Projectile) : Bool :=
  p.killsCagedTuna || (p.spearOrSpearGun && p.recreational && !p.aqualung && p.daylight)

/-- Art. 7(1): fishing methods. -/
inductive Method where
  /-- (a) toxic, stupefying or corrosive substances. -/
  | toxicSubstances
  /-- (b) electric current other than the electric pulse trawl. -/
  | electricCurrent
  /-- (b) the electric pulse trawl (Art. 6(17)). -/
  | electricPulseTrawl
  /-- (c) explosives. -/
  | explosives
  /-- (d) pneumatic hammers or other percussive instruments. -/
  | percussive
  /-- (e) towed devices for harvesting corals or coral-like organisms. -/
  | towedCoralDevice
  /-- (f) St Andrew's cross and similar grabs. -/
  | stAndrewsCross
  /-- (g) any type of projectile. -/
  | projectile (p : Projectile)
  /-- A method not listed in Art. 7(1). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 7(1)(a) and (c) to (f): methods prohibited without any exception (electric current
    other than the pulse trawl included). -/
def Method.absolute : Method → Bool
  | .toxicSubstances | .electricCurrent | .explosives | .percussive
  | .towedCoralDevice | .stAndrewsCross => true
  | _ => false

/-- Annex V, Part D, points 1 and 2: last day of the pulse trawl transitional period. -/
def pulseTrawlEnd : Date := ⟨2021, 6, 30⟩

/-- Annex V, Part D, point 2: a vessel's use of the electric pulse trawl. -/
structure PulseTrawlUse where
  /-- In ICES divisions 4b or 4c south of the rhumb line of point 2. -/
  inArea : Bool
  /-- Share of the Member State's beam trawler fleet using the pulse trawl, basis points. -/
  fleetShareBp : Nat
  /-- Beam length, centimetres. -/
  beamLengthCm : Nat
  /-- Maximum electrical power per beam trawl, watts. -/
  maxPowerW : Nat
  /-- Effective voltage between the electrodes, millivolts. -/
  voltageMv : Nat
  /-- Number of most recent tows recorded by the computer management system. -/
  recordedTows : Nat
  /-- The system cannot be modified by non-authorised personnel. -/
  tamperProof : Bool
  ticklerChains : Bool
  /-- Point 3: the vessel's licence was newly granted during the transitional period. -/
  newLicence : Bool
  deriving DecidableEq, Repr

/-- Annex V, Part D, point 2(a) to (e) and point 3: the conditions are met. Power: kW at most
    beam length in m times 1.25, that is watts times 2 at most centimetres times 25. -/
def PulseTrawlUse.conditionsMet (u : PulseTrawlUse) : Bool :=
  u.inArea && decide (u.fleetShareBp ≤ 500) && decide (2 * u.maxPowerW ≤ 25 * u.beamLengthCm) &&
    decide (u.voltageMv ≤ 15000) && decide (100 ≤ u.recordedTows) && u.tamperProof &&
    !u.ticklerChains && !u.newLicence

/-- Art. 7(1)(b) and Annex V, Part D: the pulse trawl is allowed only in the North Sea (ICES
    4b and 4c) up to 30 June 2021 under the conditions of point 2. -/
def pulseTrawlAllowed (w : Waters) (u : PulseTrawlUse) (d : Date) : Bool :=
  w == .northSea && decide (d.toDays ≤ pulseTrawlEnd.toDays) && u.conditionsMet

/-- Art. 7: the method may lawfully be used in the operation. Arts. 2(2), 2(3), 25 and 26 decide
    whether Art. 7 applies; Art. 7(2) lets specific rules outside Union waters provide
    otherwise. -/
def methodAllowed (o : Operation) (u : PulseTrawlUse) (m : Method) : Bool :=
  if measuresApply o.purpose o.exemptionConditions = false then true
  else if o.waters.isUnionZone = false ∧ o.otherRulesOtherwise = true then true
  else match m with
    | .electricPulseTrawl => pulseTrawlAllowed o.waters u o.date
    | .projectile p => p.excepted
    | .other => true
    | _ => false

/-- Helper for Art. 7 and Art. 2(2): commercial and recreational operations are subject to the
    technical measures. -/
theorem measuresApply_of_purpose {p : Purpose} (c : Bool)
    (hp : p = .commercial ∨ p = .recreational) : measuresApply p c = true := by
  rcases hp with h | h <;> simp [measuresApply, h]

/-- Art. 7(1)(a), (c) to (f) and 7(2): a prohibited method is never allowed in commercial or
    recreational fishing, in any Union fishing zone and at any date, and outside Union waters
    unless specific rules provide otherwise. -/
theorem prohibited_method_never_allowed (o : Operation) (u : PulseTrawlUse) (m : Method)
    (hm : m.absolute = true) (hp : o.purpose = .commercial ∨ o.purpose = .recreational)
    (hw : o.waters.isUnionZone = true ∨ o.otherRulesOtherwise = false) :
    methodAllowed o u m = false := by
  have h1 := measuresApply_of_purpose o.exemptionConditions hp
  have h2 : ¬ (o.waters.isUnionZone = false ∧ o.otherRulesOtherwise = true) := by
    rcases hw with h | h <;> simp [h]
  cases m <;> simp_all [methodAllowed, Method.absolute]

/-- Art. 7(1)(b) and Annex V, Part D, point 1: from 1 July 2021 the pulse trawl is never
    allowed, whatever the zone. -/
theorem pulse_trawl_banned_after (o : Operation) (u : PulseTrawlUse)
    (hp : o.purpose = .commercial ∨ o.purpose = .recreational)
    (hw : o.waters.isUnionZone = true ∨ o.otherRulesOtherwise = false)
    (hd : pulseTrawlEnd.toDays < o.date.toDays) :
    methodAllowed o u .electricPulseTrawl = false := by
  have h1 := measuresApply_of_purpose o.exemptionConditions hp
  have h2 : ¬ (o.waters.isUnionZone = false ∧ o.otherRulesOtherwise = true) := by
    rcases hw with h | h <;> simp [h]
  have h3 : ¬ o.date.toDays ≤ pulseTrawlEnd.toDays := by omega
  simp [methodAllowed, pulseTrawlAllowed, h1, h2, h3]

/-- Art. 7(1)(b) and Annex V, Part D, point 2: outside the North Sea the pulse trawl was never
    allowed, even during the transitional period. -/
theorem pulse_trawl_only_north_sea (o : Operation) (u : PulseTrawlUse)
    (hp : o.purpose = .commercial ∨ o.purpose = .recreational)
    (hw : o.waters.isUnionZone = true ∨ o.otherRulesOtherwise = false)
    (hn : o.waters ≠ .northSea) :
    methodAllowed o u .electricPulseTrawl = false := by
  have h1 := measuresApply_of_purpose o.exemptionConditions hp
  have h2 : ¬ (o.waters.isUnionZone = false ∧ o.otherRulesOtherwise = true) := by
    rcases hw with h | h <;> simp [h]
  simp [methodAllowed, pulseTrawlAllowed, h1, h2, hn]

/-- Art. 7(1)(g): a projectile outside the two exceptions is never allowed in commercial or
    recreational fishing. -/
theorem projectile_banned (o : Operation) (u : PulseTrawlUse) (p : Projectile)
    (he : p.excepted = false) (hp : o.purpose = .commercial ∨ o.purpose = .recreational)
    (hw : o.waters.isUnionZone = true ∨ o.otherRulesOtherwise = false) :
    methodAllowed o u (.projectile p) = false := by
  have h1 := measuresApply_of_purpose o.exemptionConditions hp
  have h2 : ¬ (o.waters.isUnionZone = false ∧ o.otherRulesOtherwise = true) := by
    rcases hw with h | h <;> simp [h]
  simp [methodAllowed, h1, h2, he]

/-- Art. 2(3) and 25(1)(f): research operations meeting the Art. 25 conditions are outside
    Art. 7 (counterexample to an unconditional ban). -/
theorem research_outside_art7 (o : Operation) (u : PulseTrawlUse) (m : Method)
    (hp : o.purpose = .scientific) (hc : o.exemptionConditions = true) :
    methodAllowed o u m = true := by
  simp [methodAllowed, measuresApply, hp, hc]

/-- Art. 7(2): outside Union waters, where specific rules provide otherwise, Art. 7 does not
    apply (counterexample to "whatever the waters"). -/
theorem art7_2_otherwise (o : Operation) (u : PulseTrawlUse) (m : Method)
    (hw : o.waters = .outsideUnion) (hr : o.otherRulesOtherwise = true) :
    methodAllowed o u m = true := by
  cases h : measuresApply o.purpose o.exemptionConditions <;>
    simp [methodAllowed, Waters.isUnionZone, hw, hr, h]

/-! ## Towed gear, dredges and nets, Arts. 8 and 9 -/

/-- Art. 8(1): the mesh size of a towed gear is the smallest mesh of any codend or extension
    piece on board (`none` if there is none). -/
def effectiveMesh (meshesMm : List Nat) : Option Nat := meshesMm.min?

/-- Art. 8(3): nets towed simultaneously have the same nominal mesh size. -/
def sameNominalMesh (meshesMm : List Nat) : Bool :=
  match meshesMm with
  | [] => true
  | m :: ms => ms.all (· == m)

/-- Art. 8(2)(b) and (c): retention or landing with dredges on board. `targetKg`: molluscs and
    Furcellaria lumbricalis (Baltic) or bivalve molluscs, gastropods and sponges (elsewhere);
    `unintendedLoKg`: unintended catches of landing-obligation species, which are excluded. In
    the Mediterranean Art. 13 of Regulation 1967/2006 applies instead (not modelled: `true`). -/
def dredgeCatchLawful (w : Waters) (retainedKg targetKg unintendedLoKg : Nat) : Bool :=
  match w with
  | .balticSea => decide (85 * (retainedKg - unintendedLoKg) ≤ 100 * targetKg)
  | .mediterranean => true
  | _ => decide (95 * (retainedKg - unintendedLoKg) ≤ 100 * targetKg)

/-- Art. 8(2): the 85 % Baltic threshold is weaker than the 95 % threshold elsewhere. -/
theorem dredge_baltic_weaker (w : Waters) (r t u : Nat) (h : dredgeCatchLawful w r t u = true)
    (hw : w ≠ .mediterranean) : dredgeCatchLawful .balticSea r t u = true := by
  cases w <;> simp_all [dredgeCatchLawful] <;> omega

/-- Art. 8(2), second subparagraph: unintended dredge catches of a species subject to the landing
    obligation are landed and counted against quotas (Art. 15(1) of Regulation 1380/2013, no
    exemption). -/
theorem dredge_unintended_counted (a : LandingObligation.Area) (s : LandingObligation.Species)
    (hs : LandingObligation.subject a s = true) :
    LandingObligation.countedAgainstQuota a s none = true := by
  simp [LandingObligation.countedAgainstQuota, hs]

/-- Art. 8(2) and 25(2) with Art. 105 of Regulation 1224/2009 (`Quotas.overfishing`): counting
    further catches against a quota never reduces the overfishing. -/
theorem counted_catch_overfishing_mono (permitted landed extra : Nat) :
    Quotas.overfishing permitted landed ≤ Quotas.overfishing permitted (landed + extra) := by
  unfold Quotas.overfishing; omega

/-- Species used in the samples of this module (Art. 6(9), Annexes I, III, V, VIII, IX). -/
inductive Species where
  | cod | haddock | saithe | hake | sole | plaice | whiting
  | norwayLobster | lobster
  | mackerel | herring | horseMackerel | anchovy | sardine
  | seaBass | flounder | salmon | seaTrout | turbot | eel | redMullet | redSeaBream
  | albacore | bluefinTuna | swordfish | raysBream
  /-- Hexanchus griseus (bluntnose sixgill shark), Art. 9(4)(e) and Annex III. -/
  | sixgillShark
  | baskingShark | whiteShark | angelShark | sawfish | commonSturgeon
  /-- A cephalopod (squid). -/
  | squid
  | other
  deriving DecidableEq, Repr

/-- Art. 6(9) and Annex V, Part A, footnote (4): the small pelagic species of the sample. -/
def Species.smallPelagic : Species → Bool
  | .mackerel | .herring | .horseMackerel | .anchovy | .sardine => true
  | _ => false

/-- Annex III (sample): species that may not be fished with driftnets (Art. 9(2)). -/
def Species.annexIII : Species → Bool
  | .albacore | .bluefinTuna | .swordfish | .sixgillShark | .baskingShark | .whiteShark
  | .squid => true
  | _ => false

/-- Art. 9(4) (sample): species that may not be caught with bottom-set gillnets, entangling nets
    or trammel nets. -/
def Species.art9_4 : Species → Bool
  | .albacore | .bluefinTuna | .raysBream | .swordfish | .sixgillShark | .baskingShark
  | .whiteShark => true
  | _ => false

/-- Art. 9(5): the species is one of the sharks of Art. 9(4)(e). -/
def Species.art9Shark : Species → Bool
  | .sixgillShark | .baskingShark | .whiteShark => true
  | _ => false

/-- Annex I (sample): entries in all waters (point (b): basking shark, white shark). -/
def Species.annexIAllWaters : Species → Bool
  | .baskingShark | .whiteShark => true
  | _ => false

/-- Annex I (sample): entries in all Union waters (points (a), (j), (m): sawfish, angel shark,
    sturgeons). -/
def Species.annexIUnionWaters : Species → Bool
  | .sawfish | .angelShark | .commonSturgeon => true
  | _ => false

/-- Annex I (sample): the species is listed for the waters concerned. -/
def Species.annexIIn (w : Waters) (s : Species) : Bool :=
  s.annexIAllWaters || (s.annexIUnionWaters && w.isUnionZone)

/-- Art. 9(1) to (3): driftnets on board or deployed (lengths in metres; empty if none). -/
def driftnetsLawful (w : Waters) (lengthsM : List Nat) (annexIIITarget : Bool) : Bool :=
  lengthsM.isEmpty || (w != .balticSea && decide (lengthsM.sum ≤ 2500) && !annexIIITarget)

/-- Art. 9(3): no driftnet at all in the Baltic. -/
theorem baltic_no_driftnets (ls : List Nat) (t : Bool) (h : ls ≠ []) :
    driftnetsLawful .balticSea ls t = false := by
  cases ls with
  | nil => exact absurd rfl h
  | cons x xs => simp [driftnetsLawful]

/-- Art. 9(1): lawful driftnets are at most 2.5 km in total. -/
theorem driftnet_length_bound (w : Waters) (ls : List Nat) (t : Bool) (h : ls ≠ [])
    (hl : driftnetsLawful w ls t = true) : ls.sum ≤ 2500 := by
  cases ls with
  | nil => exact absurd rfl h
  | cons x xs =>
    simp only [driftnetsLawful, List.isEmpty_cons, Bool.false_or, Bool.and_eq_true,
      decide_eq_true_eq] at hl
    exact hl.1.2

/-- Art. 9(4) and (5): catching the species with bottom-set gillnets, entangling or trammel nets
    is lawful. In the Mediterranean up to three incidental specimens of the listed sharks may be
    retained if they are not protected under Union law (`isProtected`; Annex I species always
    are). -/
def bottomNetCatchLawful (w : Waters) (s : Species) (specimens : Nat) (incidental isProtected : Bool) :
    Bool :=
  !s.art9_4 ||
    (w == .mediterranean && s.art9Shark && incidental && !(isProtected || s.annexIIn w) &&
      decide (specimens ≤ 3))

/-- Art. 9(6) and (7): deploying bottom-set gillnets, entangling or trammel nets at a charted
    depth in metres. `annexCDerogation`: the derogations of Part C of Annexes V, VI or VII. -/
def bottomNetDepthLawful (w : Waters) (depthM : Nat) (annexCDerogation : Bool) : Bool :=
  w == .mediterranean || decide (depthM ≤ 200) ||
    (annexCDerogation && (w == .northSea || w == .northWestern || w == .southWestern) &&
      decide (depthM ≤ 600))

/-- Art. 9(6) and (7)(a): outside the Mediterranean these nets are never set deeper than 600 m. -/
theorem deep_nets_banned (w : Waters) (d : Nat) (b : Bool) (hw : w ≠ .mediterranean)
    (hd : 600 < d) : bottomNetDepthLawful w d b = false := by
  have h1 : ¬ d ≤ 200 := by omega
  have h2 : ¬ d ≤ 600 := by omega
  simp [bottomNetDepthLawful, hw, h1, h2]

/-- Art. 9(7)(b): in the Mediterranean the depth limit does not apply. -/
theorem mediterranean_no_depth_limit (d : Nat) (b : Bool) :
    bottomNetDepthLawful .mediterranean d b = true := by
  simp [bottomNetDepthLawful]

/-! ## Protected species and habitats, Arts. 10 to 12 -/

/-- Art. 10(1) and (2): activities covered by the prohibitions. -/
inductive Activity where
  | fish | retain | tranship | land | store | sell | display | offerForSale
  deriving DecidableEq, Repr

/-- Art. 10(1) and 11(1): the activities prohibited for Habitats Directive species, mammals,
    reptiles and seabirds (catching, retention, transhipment, landing). -/
def Activity.catchOrLanding : Activity → Bool
  | .fish | .retain | .tranship | .land => true
  | _ => false

/-- Art. 10(1) and (2): the protection status of a fish or shellfish species. -/
structure ProtectedStatus where
  /-- Listed in Annex IV to Directive 92/43/EEC. -/
  habitatsAnnexIV : Bool := false
  /-- A derogation under Art. 16 of Directive 92/43/EEC. -/
  art16Derogation : Bool := false
  /-- Listed in Annex I to this Regulation. -/
  annexI : Bool := false
  /-- Fishing prohibited under another Union act, including Council regulations fixing
      fishing opportunities (C-259/21, para. 81). -/
  otherUnionAct : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(1) and (2): the activity is prohibited. The Art. 10(2) prohibitions bind Union
    vessels. -/
def activityProhibited (st : ProtectedStatus) (unionVessel : Bool) (a : Activity) : Bool :=
  (st.habitatsAnnexIV && !st.art16Derogation && a.catchOrLanding) ||
    (unionVessel && (st.annexI || st.otherUnionAct))

/-- Art. 10(2) and Annex I: a Union vessel may never sell, nor do any other listed activity
    with, a species listed in Annex I for the waters concerned. -/
theorem annexI_all_activities (w : Waters) (s : Species) (hs : s.annexIIn w = true)
    (a : Activity) : activityProhibited { annexI := s.annexIIn w } true a = true := by
  simp [activityProhibited, hs]

/-- Annex I, points (a), (j) and (m): sawfish, angel shark and sturgeons are listed only in Union
    waters, unlike basking and white sharks (point (b), all waters). -/
theorem annexI_scope : Species.annexIIn .outsideUnion .angelShark = false ∧
    Species.annexIIn .outsideUnion .baskingShark = true := by
  decide

/-- Art. 10(3) with Art. 15(4)(a) of Regulation 1380/2013: a prohibited species is exempt from
    the landing obligation, so returning it to the sea is always lawful. -/
theorem prohibited_species_released (a : LandingObligation.Area) (s : LandingObligation.Species)
    (below : Bool) : LandingObligation.useLawful a s true below .returnedToSea = true := by
  cases below <;> simp [LandingObligation.useLawful]

/-- Art. 10(3) with Art. 15(4)(a) of Regulation 1380/2013: discarding a prohibited species is
    allowed by the landing obligation. -/
theorem prohibited_species_may_discard (a : LandingObligation.Area) (s : LandingObligation.Species) :
    LandingObligation.mayDiscard a s (some .prohibitedSpecies) false = true := by
  simp [LandingObligation.mayDiscard]

/-- Art. 11(1) and (3): retention, transhipment or landing of a marine mammal, reptile or
    seabird is lawful only if accidentally caught, necessary for recovery assistance or research
    on incidentally killed specimens, and the authorities were informed. -/
def art11RetentionLawful (accidental forRecoveryOrResearch authoritiesInformed : Bool) : Bool :=
  accidental && forRecoveryOrResearch && authoritiesInformed

/-- Art. 12 and Annex II: fishing gear. -/
inductive Gear where
  | bottomTrawl | beamTrawl | pelagicTrawl | danishSeine | dredge
  | bottomSetGillnet | entanglingNet | trammelNet | driftnet
  | bottomSetLongline | surfaceLongline | potsAndCreels | purseSeine | handline
  deriving DecidableEq, Repr

/-- Annex II: bottom trawls (a beam trawl operates on the seabed, Art. 6(13) and (16)). -/
def Gear.isBottomTrawl : Gear → Bool
  | .bottomTrawl | .beamTrawl => true
  | _ => false

/-- Annex II, Part A: bottom trawls or similar towed nets (Danish seine, Art. 6(18)). -/
def Gear.towedNetOnBottom (g : Gear) : Bool := g.isBottomTrawl || g == .danishSeine

/-- Annex II, Part B, points 2 and 3: bottom trawls or similar towed gear (dredges included). -/
def Gear.towedOnBottom (g : Gear) : Bool := g.towedNetOnBottom || g == .dredge

/-- Art. 6(23): static nets (bottom-set gillnets, entangling nets, trammel nets). -/
def Gear.staticNet : Gear → Bool
  | .bottomSetGillnet | .entanglingNet | .trammelNet => true
  | _ => false

/-- Annex II (sample): closed areas for sensitive habitats. -/
inductive ClosedArea where
  /-- Part A, North Western Waters. -/
  | belgicaMound
  /-- Part A, North Western Waters. -/
  | hovlandMound
  /-- Part B, point 1, South Western Waters. -/
  | elCachucho
  /-- Part B, point 2. -/
  | madeiraCanaries
  /-- Part B, point 3. -/
  | azores
  deriving DecidableEq, Repr

/-- Annex II: the zone of each sampled closed area (Art. 5(c) and (d)). -/
def ClosedArea.waters : ClosedArea → Waters
  | .belgicaMound | .hovlandMound => .northWestern
  | _ => .southWestern

/-- Art. 12(1) and Annex II: deploying the gear in the area is prohibited. `depthM`: depth of
    deployment; `cachuchoDerogation`: El Cachucho points 1.2 and 1.3 (south of 44 N, historic
    greater forkbeard longliner with an Art. 7 authorisation and VMS). -/
def deploymentProhibited (a : ClosedArea) (g : Gear) (depthM : Nat) (cachuchoDerogation : Bool) :
    Bool :=
  match a with
  | .belgicaMound | .hovlandMound =>
    g.towedNetOnBottom || g.staticNet || g == .bottomSetLongline
  | .elCachucho =>
    g.isBottomTrawl || g.staticNet || (g == .bottomSetLongline && !cachuchoDerogation)
  | .madeiraCanaries | .azores =>
    (g.staticNet && decide (200 < depthM)) || g.towedOnBottom

/-- Art. 12(1) and Annex II: bottom trawling is prohibited in every sampled closed area. -/
theorem bottom_trawl_closed (a : ClosedArea) (d : Nat) (b : Bool) :
    deploymentProhibited a .bottomTrawl d b = true := by
  cases a <;> rfl

/-- Annex II, Part B, points 2 and 3: static nets above 200 m remain allowed off Madeira, the
    Canaries and the Azores (counterexample to a total ban). -/
theorem azores_shallow_nets : deploymentProhibited .azores .trammelNet 150 false = false := by
  decide

/-! ## Minimum conservation reference sizes, Art. 13 and Part A of Annexes V, VIII, IX -/

/-- Annex IV: measuring methods. -/
inductive Measure where
  /-- Annex IV, point 1 (fish) and points 2 and 4 (Norway lobster, lobster). -/
  | totalLength
  /-- Annex IV, points 2 to 5. -/
  | carapaceLength
  /-- Annex IV, point 2: detached Norway lobster tails. -/
  | tailLength
  deriving DecidableEq, Repr

/-- Art. 13(1) and (3): a minimum conservation reference size, as alternative (method, size in
    mm) pairs. An empty list: no size in the sample. -/
abbrev Mcrs := List (Measure × Nat)

/-- Annex V, Part A (North Sea column), in mm. -/
def mcrsNorthSea : Species → Mcrs
  | .cod => [(.totalLength, 350)]
  | .haddock => [(.totalLength, 300)]
  | .saithe => [(.totalLength, 350)]
  | .hake => [(.totalLength, 270)]
  | .sole => [(.totalLength, 240)]
  | .plaice => [(.totalLength, 270)]
  | .whiting => [(.totalLength, 270)]
  | .norwayLobster => [(.totalLength, 85), (.carapaceLength, 25), (.tailLength, 46)]
  | .lobster => [(.carapaceLength, 87)]
  | .mackerel => [(.totalLength, 300)]
  | .herring => [(.totalLength, 200)]
  | .horseMackerel => [(.totalLength, 150)]
  | .anchovy => [(.totalLength, 120)]
  | .sardine => [(.totalLength, 110)]
  | .seaBass => [(.totalLength, 420)]
  | _ => []

/-- Helper for Annex VIII: the ICES subdivision lies in `[a, b]`. -/
def inSd (a b sd : Nat) : Bool := decide (a ≤ sd ∧ sd ≤ b)

/-- Annex VIII, Part A (Baltic Sea), in mm, by ICES subdivision; flounder in SD 29-32 only south
    of 59 N. -/
def mcrsBaltic (sd : Nat) (southOf59 : Bool) : Species → Mcrs
  | .cod => if inSd 22 32 sd then [(.totalLength, 350)] else []
  | .plaice => if inSd 22 32 sd then [(.totalLength, 250)] else []
  | .salmon =>
    if inSd 22 30 sd || sd == 32 then [(.totalLength, 600)]
    else if sd == 31 then [(.totalLength, 500)] else []
  | .flounder =>
    if inSd 22 25 sd then [(.totalLength, 230)]
    else if inSd 26 28 sd then [(.totalLength, 210)]
    else if inSd 29 32 sd && southOf59 then [(.totalLength, 180)] else []
  | .turbot => if inSd 22 32 sd then [(.totalLength, 300)] else []
  | .eel => if inSd 22 32 sd then [(.totalLength, 350)] else []
  | .seaTrout =>
    if inSd 22 25 sd || inSd 29 32 sd then [(.totalLength, 400)]
    else if inSd 26 28 sd then [(.totalLength, 500)] else []
  | _ => []

/-- Annex IX, Part A (Mediterranean, whole area), in mm. -/
def mcrsMediterranean : Species → Mcrs
  | .seaBass => [(.totalLength, 250)]
  | .anchovy => [(.totalLength, 90)]
  | .hake => [(.totalLength, 200)]
  | .redMullet => [(.totalLength, 110)]
  | .redSeaBream => [(.totalLength, 330)]
  | .sardine => [(.totalLength, 110)]
  | .mackerel => [(.totalLength, 180)]
  | .sole => [(.totalLength, 200)]
  | .horseMackerel => [(.totalLength, 150)]
  | .norwayLobster => [(.carapaceLength, 20), (.totalLength, 70)]
  | .lobster => [(.carapaceLength, 105), (.totalLength, 300)]
  | _ => []

/-- Art. 13 and Art. 5: where a catch is taken. -/
structure Location where
  waters : Waters
  /-- ICES subdivision (Baltic Sea only). -/
  balticSd : Nat := 0
  /-- Annex VIII: south of 59 N (Baltic flounder in SD 29-32). -/
  southOf59 : Bool := true
  deriving DecidableEq, Repr

/-- Art. 13(1) and Part A of Annexes V, VIII and IX: the sampled size. Other zones are not
    sampled (empty list, which does not mean that no size exists). -/
def mcrs (loc : Location) (s : Species) : Mcrs :=
  match loc.waters with
  | .northSea => mcrsNorthSea s
  | .balticSea => mcrsBaltic loc.balticSd loc.southOf59 s
  | .mediterranean => mcrsMediterranean s
  | _ => []

/-- Art. 13(2) and (3): the specimen (measurements in mm by method) is below the size: no
    method of the size reaches it. -/
def belowMcrs (m : Mcrs) (measured : List (Measure × Nat)) : Bool :=
  !m.isEmpty && !(m.any fun p => measured.any fun q => p.1 == q.1 && decide (p.2 ≤ q.2))

/-- Art. 13(3): if the size measured by any one method reaches the size, the specimen is not
    below it. -/
theorem not_below_of_one_method {m : Mcrs} {ms : List (Measure × Nat)} {k : Measure}
    {size v : Nat} (h1 : (k, size) ∈ m) (h2 : (k, v) ∈ ms) (h3 : size ≤ v) :
    belowMcrs m ms = false := by
  have : (m.any fun p => ms.any fun q => p.1 == q.1 && decide (p.2 ≤ q.2)) = true :=
    List.any_eq_true.mpr ⟨(k, size), h1, List.any_eq_true.mpr ⟨(k, v), h2, by simp [h3]⟩⟩
  simp [belowMcrs, this]

/-- Art. 13(2) for a size with a single method: below if and only if the measured size is
    smaller. -/
theorem below_single_iff (k : Measure) (size v : Nat) :
    belowMcrs [(k, size)] [(k, v)] = true ↔ v < size := by
  simp [belowMcrs]

/-- Art. 13 and Annexes V and IX, Part A: a catch, with the facts that decide whether its size
    applies. -/
structure Catch where
  loc : Location
  species : Species
  /-- Measurements in mm, by method (Annex IV). -/
  measured : List (Measure × Nat)
  /-- Annex V, Part A, footnote (4): kg below the size and kg retained on board of this small
      pelagic species (`none` if not assessed). -/
  pelagicShare : Option (Nat × Nat) := none
  /-- Annex IX, Part A, footnote (4): sardine fries caught by boat or shore seines under a
      national management plan, stock within safe biological limits. -/
  sardineFryDerogation : Bool := false
  deriving DecidableEq, Repr

/-- Annex V, Part A, footnote (4): the 10 % tolerance for small pelagics in the North Sea. -/
def Catch.toleranceApplies (c : Catch) : Bool :=
  match c.pelagicShare with
  | none => false
  | some (under, retained) =>
    c.loc.waters == .northSea && c.species.smallPelagic && decide (under * 100 ≤ 10 * retained)

/-- Art. 13(1) with Annexes V and IX, Part A, footnote (4): the size applies to the catch. -/
def Catch.mcrsApplies (c : Catch) : Bool :=
  !c.toleranceApplies &&
    !(c.sardineFryDerogation && c.loc.waters == .mediterranean && c.species == .sardine)

/-- Art. 13(1) to (3): the catch is below a size that applies to it. -/
def Catch.undersized (c : Catch) : Bool :=
  belowMcrs (mcrs c.loc c.species) c.measured && c.mcrsApplies

/-- Art. 13(1)(a) and (c): use for direct human consumption is lawful, through Art. 15(11) and
    (12) of Regulation 1380/2013 (as replaced by Art. 34). `lo` is the landing-obligation status
    of the species and `exempt` an Art. 15(4) exemption. -/
def humanConsumptionLawful (c : Catch) (lo : LandingObligation.Species) (exempt : Bool) : Bool :=
  LandingObligation.useLawful c.loc.waters.loArea lo exempt c.undersized .directHumanConsumption

/-- Art. 13(1)(a) and (c): a catch below an applicable minimum conservation reference size can
    never be used or sold for direct human consumption, whether or not the species is subject
    to the landing obligation and whatever the zone. -/
theorem undersized_never_for_human_consumption (c : Catch) (lo : LandingObligation.Species)
    (ex : Bool) (h : c.undersized = true) : humanConsumptionLawful c lo ex = false := by
  unfold humanConsumptionLawful
  rw [h]
  exact LandingObligation.undersize_not_for_consumption _ _ _

/-- Art. 13(1)(c): the size is exactly the marketing threshold: direct human consumption is
    lawful if and only if the catch is not undersized. -/
theorem humanConsumption_iff (c : Catch) (lo : LandingObligation.Species) (ex : Bool) :
    humanConsumptionLawful c lo ex = !c.undersized := by
  cases hu : c.undersized
  · simp only [humanConsumptionLawful, hu, LandingObligation.useLawful]
    split <;> simp
  · simpa using undersized_never_for_human_consumption c lo ex hu

/-- Art. 13(4): lobsters with a size in Annexes V to VII are retained on board and landed whole
    (the sample has lobsters only; crawfish, bivalves and gastropods are not modelled). -/
def mustLandWhole (w : Waters) (s : Species) : Bool :=
  s == .lobster && (w == .northSea || w == .northWestern || w == .southWestern)

/-! ## Mesh sizes, Part B of Annexes V, VIII and IX, and Art. 27 -/

/-- Art. 27(1) and (2): a species stays within a catch percentage (live weight landed after the
    trip), compared exactly. -/
def withinPercent (speciesKg totalKg pct : Nat) : Bool := decide (speciesKg * 100 ≤ pct * totalKg)

/-- Art. 27(2): the catch percentage of a species on a trip, with the landed quantities of the
    Control Regulation (`Control.SpeciesRecord.actual` against `Control.Trip.totalLanded`). -/
def tripPercentWithin (t : Control.Trip) (s : Control.SpeciesRecord) (pct : Nat) : Bool :=
  withinPercent s.actual t.totalLanded pct

/-- Art. 27(4): the equivalent whole weight of Norway lobster (tails count three times). -/
def norwayLobsterEquivalentKg (wholeKg tailsKg : Nat) : Nat := wholeKg + 3 * tailsKg

/-- Annex V, Part B: parts of the North Sea zone. -/
inductive NSSubArea where
  | main | skagerrak | kattegat
  deriving DecidableEq, Repr

/-- Annex V, Part B, point 1: towed gear types. -/
inductive TowedGear where
  | otterTrawl | beamTrawl | seine
  deriving DecidableEq, Repr

/-- Annex V, Part B, point 1.1: baseline mesh size, mm. -/
def nsTowedBaseline : NSSubArea → TowedGear → Nat
  | .skagerrak, .otterTrawl => 90
  | .kattegat, .otterTrawl => 90
  | .kattegat, .seine => 90
  | _, _ => 120

/-- Annex V, Part B, point 1.2 (sample of the table): directed fisheries. -/
inductive NSTowedFishery where
  | plaiceAndSole | norwayLobster | northernPrawn | smallPelagic | sandeel
  deriving DecidableEq, Repr

/-- Annex V, Part B, point 1: a North Sea towed gear use. -/
structure NSTowedUse where
  subArea : NSSubArea
  gear : TowedGear
  fishery : Option NSTowedFishery := none
  /-- South of 57 30 N (plaice and sole entry). -/
  southOf5730 : Bool := false
  /-- Square mesh codend (Skagerrak and Kattegat Norway lobster entry). -/
  squareMesh : Bool := false
  /-- The panels, grids or devices required by the table entry are fitted. -/
  devicesFitted : Bool := true
  /-- Footnotes (8) and (9): the top panel required below 120 mm in the Skagerrak and Kattegat
      is fitted. -/
  topPanelFitted : Bool := true
  /-- Cod, haddock and saithe by-catch landed after the trip, kg. -/
  chsKg : Nat
  /-- All marine biological resources landed after the trip, kg. -/
  totalKg : Nat
  /-- Meshes of every codend and extension piece on board, mm (Art. 8(1)). -/
  meshesMm : List Nat
  deriving DecidableEq, Repr

/-- Annex V, Part B, point 1.2 table (sample): the derogation mesh, mm. -/
def NSTowedUse.derogationMesh (u : NSTowedUse) : Option Nat :=
  match u.fishery with
  | none => none
  | some .plaiceAndSole => if u.subArea == .main && u.southOf5730 then some 100 else none
  | some .norwayLobster =>
    if u.subArea == .main then some 80 else if u.squareMesh then some 70 else some 90
  | some .northernPrawn => if u.subArea == .main then some 32 else some 35
  | some .smallPelagic => some 16
  | some .sandeel => some 0

/-- Annex V, Part B, point 1.1 with footnotes (8) and (9): the baseline for this use, mm (below
    120 mm only with the top panel fitted). -/
def NSTowedUse.baseline (u : NSTowedUse) : Nat :=
  if u.topPanelFitted then nsTowedBaseline u.subArea u.gear else 120

/-- Annex V, Part B, point 1, footnote (7): beam length, or aggregate beam length, at most 24 m
    (centimetres). -/
def nsBeamLengthLawful (aggregateBeamCm : Nat) : Bool := decide (aggregateBeamCm ≤ 2400)

/-- Annex V, Part B, point 1.2(i): conditions fitted and cod, haddock and saithe at most 20 %. -/
def NSTowedUse.derogationApplies (u : NSTowedUse) : Bool :=
  u.devicesFitted && withinPercent u.chsKg u.totalKg 20

/-- Annex V, Part B, points 1.1 and 1.2: the mesh size required, mm. -/
def NSTowedUse.requiredMesh (u : NSTowedUse) : Nat :=
  match u.derogationMesh with
  | some m =>
    if u.derogationApplies then min m (u.baseline)
    else u.baseline
  | none => u.baseline

/-- Art. 8(1) and Annex V, Part B, point 1: every codend and extension piece on board meets the
    required mesh size. -/
def NSTowedUse.compliant (u : NSTowedUse) : Bool :=
  u.meshesMm.all fun m => decide (u.requiredMesh ≤ m)

/-- Annex V, Part B, point 1.2: the derogations only lower the baseline. -/
theorem ns_required_le_baseline (u : NSTowedUse) :
    u.requiredMesh ≤ u.baseline := by
  unfold NSTowedUse.requiredMesh
  split
  · split
    · exact Nat.min_le_right _ _
    · exact Nat.le_refl _
  · exact Nat.le_refl _

/-- Annex V, Part B, point 1.2(i): with more than 20 % cod, haddock and saithe the baseline
    applies. -/
theorem ns_excess_bycatch_baseline (u : NSTowedUse) (h : 20 * u.totalKg < u.chsKg * 100) :
    u.requiredMesh = u.baseline := by
  have hd : u.derogationApplies = false := by
    simp only [NSTowedUse.derogationApplies, withinPercent, Bool.and_eq_false_iff,
      decide_eq_false_iff_not]
    right; omega
  unfold NSTowedUse.requiredMesh
  split <;> simp [hd]

/-- Annex V, Part B, point 1, footnote (1): beam trawls of 32 to 99 mm north of the 55 N / 56 N
    line, and of 32 to 119 mm in ICES 2a and subarea 4 north of 56 N, are prohibited. -/
def nsBeamTrawlBanned (northOfLine northOf56 : Bool) (meshMm : Nat) : Bool :=
  (northOfLine && decide (32 ≤ meshMm ∧ meshMm ≤ 99)) ||
    (northOf56 && decide (32 ≤ meshMm ∧ meshMm ≤ 119))

/-- Annex VIII, Part B, point 1.1: Baltic codend constructions. -/
inductive BalticCodend where
  | t90 | bacoma | other
  deriving DecidableEq, Repr

/-- Annex VIII, Part B, point 1.1: baseline mesh, mm (`none`: not a baseline construction). -/
def balticTowedBaseline : BalticCodend → Option Nat
  | .t90 => some 120
  | .bacoma => some 105
  | .other => none

/-- Annex VIII, Part B, point 1.2: directed fisheries of the table. -/
inductive BalticTowedFishery where
  | flatfish | whiting | pelagic | sprat | sandeel
  deriving DecidableEq, Repr

/-- Annex VIII, Part B, point 1: a Baltic towed gear use. -/
structure BalticTowedUse where
  codend : BalticCodend
  /-- ICES subdivision. -/
  sd : Nat
  beamTrawl : Bool := false
  fishery : Option BalticTowedFishery := none
  /-- Point 1.3: directed cod fishery prohibited (point 1.3 is not modelled). -/
  codDirectedProhibited : Bool := false
  codKg : Nat
  /-- Herring in the catch (sprat entry), kg. -/
  herringKg : Nat := 0
  totalKg : Nat
  meshesMm : List Nat
  deriving DecidableEq, Repr

/-- Annex VIII, Part B, point 1.2 table: the derogation mesh, mm. -/
def BalticTowedUse.derogationMesh (u : BalticTowedUse) : Option Nat :=
  match u.fishery with
  | none => none
  | some .flatfish => if inSd 22 23 u.sd && !u.beamTrawl then some 90 else none
  | some .whiting => if inSd 22 23 u.sd then some 90 else none
  | some .pelagic => if inSd 22 27 u.sd then some 32 else none
  | some .sprat =>
    if inSd 22 27 u.sd && withinPercent u.herringKg u.totalKg 45 then some 16 else none
  | some .sandeel => some 0

/-- Annex VIII, Part B, points 1.1 and 1.2: the mesh required, mm; `none` if the codend is not
    allowed or the case falls under the unmodelled point 1.3. -/
def BalticTowedUse.requiredMesh (u : BalticTowedUse) : Option Nat :=
  let point13 := u.codDirectedProhibited && inSd 22 26 u.sd
  match u.derogationMesh with
  | some m =>
    if withinPercent u.codKg u.totalKg 10 then
      -- point 1.3.1 also derogates from the first entry of the table (flatfish, whiting)
      if point13 && (u.fishery == some .flatfish || u.fishery == some .whiting) then none
      else some m
    else if point13 then none
    else balticTowedBaseline u.codend
  | none => if point13 then none else balticTowedBaseline u.codend

/-- Art. 8(1) and Annex VIII, Part B, point 1: compliance of the meshes on board. -/
def BalticTowedUse.compliant (u : BalticTowedUse) : Bool :=
  match u.requiredMesh with
  | none => false
  | some r => u.meshesMm.all fun m => decide (r ≤ m)

/-- Annex VIII, Part B, point 2.1: Baltic static nets baseline, mm. -/
def balticStaticBaseline (salmon : Bool) : Nat := if salmon then 157 else 110

/-- Annex VIII, Part B, point 2.2, footnote (1): maximum length of gillnets, entangling or
    trammel nets, metres, by vessel overall length (cm). -/
def balticNetLengthLimitM (loaCm : Nat) : Nat := if loaCm < 1200 then 9000 else 21000

/-- Annex VIII, Part B, point 2.2, footnote (1): length and immersion time (at most 48 hours,
    except under ice cover). -/
def balticNetUseLawful (loaCm lengthM immersionH : Nat) (underIce : Bool) : Bool :=
  decide (lengthM ≤ balticNetLengthLimitM loaCm) && (underIce || decide (immersionH ≤ 48))

/-- Annex IX, Part B, point 1: Mediterranean towed gear mesh, mm: 40 mm square mesh codend, or
    50 mm diamond on duly justified request; 20 mm for sardine and anchovy. -/
def medTowedRequired (squareMesh sardineAnchovy : Bool) : Nat :=
  if sardineAnchovy then 20 else if squareMesh then 40 else 50

/-- Annex IX, Part B, points 2 and 3: surrounding nets 14 mm, bottom-set gillnets 16 mm. -/
def medOtherRequired (surroundingNet : Bool) : Nat := if surroundingNet then 14 else 16

/-- Annex IX, Part C, point 4.1: bottom-set longline hooks deployed (7 000 on trips of more than
    3 days, else 5 000). -/
def medBottomHookLimit (tripDays : Nat) : Nat := if 3 < tripDays then 7000 else 5000

/-- Annex IX, Part C, points 4.1 and 4.3: hooks on board and deployed; on trips longer than 2
    days an equivalent number of spare hooks may be on board. -/
def medBottomLonglineLawful (tripDays deployed onBoard : Nat) : Bool :=
  decide (deployed ≤ medBottomHookLimit tripDays) &&
    decide (onBoard ≤ medBottomHookLimit tripDays * (if 2 < tripDays then 2 else 1))

/-- Annex IX, Part C, point 7: spear guns are not used with an aqualung or at night. -/
def medSpearGunLawful (aqualung night : Bool) : Bool := !aqualung && !night

/-- Art. 7(1)(g) and Annex IX, Part C, point 7: a recreational spear gun use allowed by Art. 7
    (no aqualung, dawn to dusk) also meets the Mediterranean rule. -/
theorem spear_exception_consistent (p : Projectile) (hs : p.spearOrSpearGun = true)
    (hr : p.recreational = true) (hx : p.excepted = true) (ht : p.killsCagedTuna = false) :
    medSpearGunLawful p.aqualung (!p.daylight) = true := by
  simp_all [Projectile.excepted, medSpearGunLawful]

/-! ## Research and restocking, Arts. 25 and 26 -/

/-- Art. 25(1): a research fishing operation. -/
structure ResearchPlan where
  /-- (a) permission and authority of the flag Member State. -/
  flagPermission : Bool
  /-- (b) date the Commission and the coastal Member State were informed. -/
  notice : Date
  start : Date
  /-- (c) valid fishing authorisation (Art. 7 of Regulation 1224/2009). -/
  authorisation : Bool
  /-- (d) observer taken on board where requested. -/
  observerOk : Bool
  /-- (e) number of commercial vessels involved. -/
  commercialVessels : Nat
  /-- (e) date the Commission was informed by the flag Member State. -/
  largeScaleNotice : Date
  /-- (f) pulse trawl used, and with a reviewed scientific protocol and monitoring system. -/
  pulseTrawl : Bool
  protocol : Bool
  deriving DecidableEq, Repr

/-- Art. 25(1)(a) to (f): the conditions are met. -/
def ResearchPlan.conditionsMet (p : ResearchPlan) : Bool :=
  p.flagPermission && decide (p.notice.toDays + 14 ≤ p.start.toDays) && p.authorisation &&
    p.observerOk &&
    (decide (p.commercialVessels ≤ 6) ||
      decide ((p.largeScaleNotice.addMonths 3).toDays ≤ p.start.toDays)) &&
    (!p.pulseTrawl || p.protocol)

/-- Art. 25(2): research catches may be sold if counted against quotas where applicable and
    either not undersized or sold for purposes other than direct human consumption. -/
def researchSaleLawful (countedAgainstQuota undersized : Bool) (u : LandingObligation.Use) : Bool :=
  countedAgainstQuota && (!undersized || u != .directHumanConsumption)

/-- Art. 25(2): even research catches below the size cannot be sold for direct human
    consumption. -/
theorem research_undersized_not_for_consumption (q : Bool) :
    researchSaleLawful q true .directHumanConsumption = false := by
  simp [researchSaleLawful]

/-- Art. 26(1) and (2): restocking or transplantation with permission; in another Member
    State's waters, notice at least 20 calendar days in advance. -/
def restockingLawful (permission otherMsWaters : Bool) (notice start : Date) : Bool :=
  permission && (!otherMsWaters || decide (notice.toDays + 20 ≤ start.toDays))

/-! ## Entry into force, Art. 40 -/

/-- Art. 40: publication in the Official Journal (OJ L 198, 25.7.2019). -/
def published : Date := ⟨2019, 7, 25⟩

/-- Art. 40: entry into force; Arts. 15(5) and 29(2) use the same date. -/
def inForce : Date := ⟨2019, 8, 14⟩

/-- Art. 40: twentieth day following publication. -/
theorem entry_into_force :
    Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

end EuLaw.Fisheries.TechnicalMeasures
