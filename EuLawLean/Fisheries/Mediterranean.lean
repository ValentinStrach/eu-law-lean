import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Fisheries.LandingObligation
import EuLawLean.Fisheries.TechnicalMeasures

/-!
# Regulation (EC) No 1967/2006: management measures for fisheries in the Mediterranean Sea

Council Regulation (EC) No 1967/2006 of 21 December 2006 concerning management measures for the
sustainable exploitation of fishery resources in the Mediterranean Sea, amending Regulation (EEC)
No 2847/93 and repealing Regulation (EC) No 1626/94 (OJ L 409, 30.12.2006, p. 11; corrected by
the corrigenda in OJ L 36, 8.2.2007, p. 6 and OJ L 196, 28.7.2011, p. 42), ELI
<http://data.europa.eu/eli/reg/2006/1967/oj>.

Source: consolidated version 02006R1967-20260110 (10 January 2026), retrieved from CELLAR on
11 December 2026. It includes M1 (Regulation (EU) No 1343/2011, GFCM), M2 (Regulation (EU)
2015/812: "Union", Art. 2(18), Arts. 14a, 15a and 29a), M3 (Regulation (EU) 2019/1154,
swordfish; no change marker in the consolidated text), M4 (Regulation (EU) 2019/1241, technical
measures) and M5 (Regulation (EU) 2023/2842, control). The consolidated text does not number
deleted items; by position, the deletion markers are: M1 after Art. 4(2) (former para. 3), at
the end of Chapter VIII after Art. 23, before Art. 27(2) and after Art. 27(3); M4 at the start
of Chapter II (Art. 3), after Art. 7 (Arts. 8 to 12), after Art. 13 (Art. 14), around Art. 15a
(Arts. 15 and 16), in Chapter IX and for Annexes II to IV; M5 after Art. 17(1), after
Art. 17(4), at the end of Art. 20(1) and after Art. 20(2). CELLAR records no amending act after
the version used.
Pending proposals were not checked against their text; none is modelled. No judgment of the
Court of Justice was read or is relied on (CELLAR links none to the act).

Units: distances from the coast in metres, compared exactly with the limits in decimetres
(1 nautical mile = 18 520 dm, so 0.3 nautical miles = 5 556 dm and 300 m = 3 000 dm); depths in
metres; vessel length in centimetres; engine power in kW; areas in hectares; weights in kg.

## What was deleted (differences from the usual summaries)

* The minimum mesh sizes of former Art. 9 (40 mm square or 50 mm diamond codend for towed nets)
  and the minimum sizes of former Annex III were deleted by Regulation 2019/1241; they now live in
  Annex IX to that Regulation, modelled in `EuLaw.Fisheries.TechnicalMeasures`
  (`medTowedRequired`, `mcrsMediterranean`). This module only bridges to them.
* Art. 17 keeps only paras. 1 and 4; the other paragraphs were deleted by Regulation 2023/2842.

## Checked figures and rules

* Art. 1(1): the Regulation applies (a) to the conservation, management and exploitation of
  living aquatic resources (i) in Member States' maritime waters of the Mediterranean Sea east of
  the line 5 36' W, (ii) by Union fishing vessels elsewhere in the Mediterranean, (iii) by
  Member State nationals elsewhere in the Mediterranean, and (b) to marketing of fishery products
  caught there. Art. 1(2): not to fishing solely for scientific investigation carried out with
  the permission and under the authority of the Member State concerned.
* Art. 2(1): towed gears (excluding troll lines): towed nets (trawl nets, boat seines, shore
  seines) and dredges (boat, mechanised, hydraulic); hand dredges are not towed gears. Art. 2(3):
  bottom-set nets are trammel nets, bottom-set gillnets and combined bottom-set nets. Art. 2(4):
  surrounding nets, including purse seines. Art. 2(6): longlines. Art. 2(8): leisure fisheries.
  Art. 2(11) to (13): seagrass beds, coralligenous habitats and maerl beds. Art. 2(18):
  unintended catches are catches below the minimum conservation reference size that must be
  landed under Art. 15 of Regulation 1380/2013.
* Art. 4(1): trawl nets, dredges, purse seines, boat seines, shore seines and similar nets are
  prohibited above seagrass beds; purse seines, boat seines or similar nets whose lines do not
  touch the seagrass bed may be authorised within an Art. 18 or Art. 19 management plan.
  Art. 4(2): trawl nets, dredges, shore seines and similar nets are prohibited above coralligenous
  habitats and maerl beds (no derogation). Art. 4(4): the prohibitions apply to Natura 2000 sites,
  special protected areas and SPAMIs designated for these habitats. Art. 4(5): bottom towed nets
  traditionally used on Posidonia beds by vessels of at most 12 m and 85 kW may be authorised by
  the Commission under an Art. 19 plan, affecting at most 33 % of the Posidonia beds in the plan
  area and at most 10 % of the seagrass beds in the territorial waters; the special permit of a
  vessel withdrawn with public funds is withdrawn and not reissued; first monitoring report before
  31 July 2009, then every three years.
* Art. 5: information on fishing protected areas before 31 December 2007. Arts. 6(1) and 7(1):
  Union and national fishing protected areas designated within two years from adoption
  (21 December 2006); national technical rules not less stringent than Union law (Art. 7(1));
  notification (Art. 7(3)); consultation where vessels of another Member State are affected
  (Art. 7(4)).
* Art. 13(1): towed gears are prohibited within 3 nautical miles of the coast or within the 50 m
  isobath where that depth is reached at a shorter distance; dredges are authorised within
  3 nautical miles irrespective of depth if species other than shellfish do not exceed 10 % of
  the live weight of the catch. Art. 13(2): trawl nets prohibited within 1.5 nautical miles; boat
  and hydraulic dredges within 0.3 nautical miles. Art. 13(3): purse seines prohibited within
  300 m or within the 50 m isobath (same structure as para. 1), and not deployed at depths less
  than 70 % of their overall drop. Art. 13(4): sponge dredges prohibited within the 50 m isobath
  and within 0.5 nautical miles. Art. 13(5) and (9): Commission derogation from paras. 1 to 3
  (geographical constraints, no significant impact, limited number of vessels, no other gear
  possible, Art. 18 or 19 plan; already authorised activities, track record of more than five
  years, no increase in effort; conditions (a) to (d), including not targeting cephalopods).
  Art. 13(6) to (8): transitional derogations until 31 December 2007 (trawl nets inside
  1.5 nautical miles deeper than 50 m; purse seines not shallower than 30 m and without the 70 %
  rule; boat and hydraulic dredges inside 0.3 nautical miles). Art. 13(10): derogation from
  paras. 1 and 2 for fisheries under Art. 4(5). Art. 13(11): trawl nets between 0.7 and
  1.5 nautical miles at depths of at least 50 m under conditions; notification by 30 September
  2007; first evaluation by 31 July 2009.
* Arts. 14a and 15a: delegated technical measures and minimum conservation reference sizes for
  species under the landing obligation, for the duration of the discard plans of Art. 15(6) of
  Regulation 1380/2013, which may derogate from this Regulation (Annex III for sizes).
* Art. 17(1): towed nets, surrounding nets, purse seines, boat dredges, mechanised dredges,
  gillnets, trammel nets and combined bottom-set nets are prohibited for leisure fisheries, as
  are longlines for highly migratory species. Art. 17(4): separate recording of leisure catches of
  highly migratory species.
* Art. 18: Union management plans (a) effort, (b) technical measures with temporary derogations,
  (c) VMS for vessels between 10 m and 15 m, (d) zone restrictions; special fishing permits,
  which may also be required of vessels under 10 m; Commission reply to suggestions within three
  months of receipt (Art. 18(2)); annual revision for short-life species (Art. 18(3)).
* Art. 19: national management plans for trawl nets, boat seines, shore seines, surrounding nets
  and dredges in territorial waters, adopted by 31 December 2007 (para. 1) and notified by
  30 September 2007 (para. 7); later plans notified six months before their planned entry into
  force (para. 7); measures beyond the Regulation only to increase selectivity, reduce discards or
  limit effort (para. 4); special fishing permits (para. 6); consultation where another Member
  State's vessels are affected (para. 8).
* Art. 20: the percentages of Art. 13(1) are proportions by live weight of all organisms on board
  after sorting or on landing, transhipped quantities included.
* Art. 22: catches of bottom trawlers, pelagic trawlers, purse seiners, surface longliners, boat
  dredges and hydraulic dredges are landed and first marketed only in designated ports; list
  notified by 30 April 2007.
* Art. 23: logbook threshold in the Mediterranean (in Art. 6(2) of Regulation 2847/93) of more
  than 15 kg live weight, 50 kg for highly migratory and small pelagic species.
* Art. 26: Malta 25-mile zone: vessels under 12 m using gears other than towed gears; total effort
  not above 1 950 vessels, 83 000 kW and 4 035 GT. Trawlers of at most 24 m in the Annex V(a)
  areas, total 4 800 kW, at most 185 kW each at depths below 200 m, special permit and list.
  Reference capacity 3 600 kW, so a surplus of 1 200 kW (Art. 26(3)); allocation priorities of
  Art. 26(5); purse seiners, longliners and dolphinfish vessels with a special permit
  (Art. 26(6)); trawlers without VMS signal entry and exit (Art. 26(7)).
* Art. 27: at most 130 vessels in the dolphinfish fishery; FAD course lines allocated by 30 June
  each year; non-Maltese Union vessels may not operate a FAD course line within the 12-mile zone.
* Arts. 28 to 30: Council procedure (Art. 37 EC), implementing rules for Arts. 26 and 27 and
  amendments to the Annexes by committee procedure under Regulation 2371/2002.
* Art. 29a: delegation for five years from 1 June 2015; revocation effective the day after
  publication or a later date; objection period of 2 months, extendable by 2 months.
* Annex I, Part B (trawl rigging): no balloon cod-end (point 1); trawl body rear circumference
  not below the cod-end front, two to four times it for square mesh cod-ends (point 2);
  strengthening bag mesh at least 120 mm for bottom trawls with a cod-end mesh under 60 mm
  (point 7); one emptying opening (point 8); lacing rope at least 20 % of the cod-end
  circumference (point 9); bag circumference at least 1.3 times the cod-end for bottom trawls
  (point 10); cod-end single twine at most 3.0 mm, no multiple twine (points 11 and 12); no
  netting over 6 mm in a bottom trawl (point 13). Points A1, A2 and B3 to B6 are not modelled;
  Annex V (Malta coordinates) is not modelled.
* Art. 31: Regulation 1626/94 repealed; references read with the Annex VI correlation table
  (sample). Art. 32: entry into force on the 30th day following publication (30 December 2006),
  that is 29 January 2007.

## Assumptions

* Art. 13(1) and (3): "within 3 nautical miles of the coast or within the 50 m isobath where
  that depth is reached at a shorter distance" is read as the zone up to the nearer of the two
  lines: the prohibition applies where the position is within 3 nautical miles and shallower
  than 50 m. Paras. 6 and 11 (trawling inside 1.5 nautical miles where deeper than 50 m) would be
  pointless if para. 1 banned all towed gear within 3 nautical miles. Depth at the vessel's
  position stands for "inside the isobath" (monotone seabed assumed).
* "Within" a distance is strict: a position exactly on the line is outside.
* Art. 13(7): during the transition the 30 m lower bound applies to both alternatives, so purse
  seines remained prohibited within 300 m where shallower than 30 m.
* "Until 31 December 2007" includes that day; "before" a date excludes it, "by" includes it.
* "Similar nets" (Art. 4) are entered as the listed gear they resemble. Hand dredges are not
  dredges for Art. 4 (the definition of Art. 2(1)(b) requires an engine or a motorised winch).
  Hydraulic dredges are boat or mechanised dredges with hydraulic equipment, so they fall under
  Art. 17(1). "Bottom towed nets" (Art. 4(5)) are bottom trawls, boat seines and shore seines.
* Art. 26(5)(c): the remaining capacity is returned as one figure; its division between Member
  States is a discretionary choice not modelled.
* Art. 29a(2): the five-year period runs from 1 June 2015 to 31 May 2020; the text contains no
  extension clause, so the empowerments of Arts. 14a and 15a have lapsed.
* The time-limit rules of Regulation 1182/71 (end of the last day, roll-over to the next working
  day) are applied to the periods of Arts. 6(1), 7(1), 18(2) and 29a(5); with an empty holiday
  list only weekends roll over.
* Art. 2(18): an unintended catch is a specimen below the size of a species subject to the
  landing obligation in the Mediterranean (`LandingObligation.subject`) and not exempt.

## Doubts (dangling references in the consolidated text)

* Arts. 4(5) and 13(9)(a) refer to Arts. 8(1)(h) and 9(3), Art. 20(1) to Arts. 9 and 10,
  Art. 13(3) to Annex II, Arts. 4(5), 13(9)(c) and 15a to Annex III: all deleted by Regulation
  2019/1241. Only the Art. 13(1) percentage remains live for Art. 20.
* Arts. 4(5), 7(4), 13(5), 19(1), 19(8), 29 and 30 refer to Regulation 2371/2002, Arts. 18 and 19
  to Regulation 1627/94, Art. 23 amends Regulation 2847/93; whether and how those references are
  now read (for example under Regulation 1380/2013 or 1224/2009) was not checked.
-/

namespace EuLaw.Fisheries.Mediterranean

open EuLaw.Time

/-! ## Scope, Art. 1 -/

/-- Art. 1(1)(a)(i): the western limit of the Mediterranean Sea, the line 5 36' W, in arc minutes
    east of Greenwich (west is negative). -/
def westernLimitArcMin : Int := -336

/-- Art. 1(1)(a)(i): a longitude (arc minutes east) lies east of the line 5 36' W. -/
def eastOfLimit (lonArcMinE : Int) : Bool := decide (westernLimitArcMin < lonArcMinE)

/-- Art. 1: the facts that decide whether an activity is within the scope. -/
structure Activity where
  /-- Art. 1(1)(a)(i): the position is in the Mediterranean basin. -/
  inBasin : Bool
  /-- Longitude in arc minutes east of Greenwich. -/
  lonArcMinE : Int
  /-- Art. 1(1)(a)(i): waters under the sovereignty or jurisdiction of a Member State. -/
  memberStateWaters : Bool
  /-- Art. 1(1)(a)(ii): a Union fishing vessel. -/
  unionVessel : Bool
  /-- Art. 1(1)(a)(iii): carried out by a national of a Member State. -/
  memberStateNational : Bool
  /-- Art. 1(1)(b): marketing of fishery products caught in the Mediterranean Sea. -/
  marketing : Bool := false
  /-- Art. 1(2): solely scientific investigation with the permission and under the authority of
      the Member State concerned. -/
  scientificWithPermission : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(1)(a)(i): the position is in the Mediterranean Sea as defined. -/
def Activity.inMediterranean (a : Activity) : Bool := a.inBasin && eastOfLimit a.lonArcMinE

/-- Art. 1(1) and (2): the Regulation applies. -/
def Activity.inScope (a : Activity) : Bool :=
  a.marketing ||
    (!a.scientificWithPermission && a.inMediterranean &&
      (a.memberStateWaters || a.unionVessel || a.memberStateNational))

/-- Art. 1(2): scientific fishing with the Member State's permission is always outside the
    fishing limb of the scope. -/
theorem scientific_excluded (a : Activity) (h : a.scientificWithPermission = true)
    (hm : a.marketing = false) : a.inScope = false := by
  simp [Activity.inScope, h, hm]

/-- Art. 1(1)(a)(i): Atlantic waters west of 5 36' W are outside, even for a Union vessel. -/
theorem west_of_limit_outside (a : Activity) (h : a.lonArcMinE ≤ -336)
    (hm : a.marketing = false) : a.inScope = false := by
  have : eastOfLimit a.lonArcMinE = false := by
    unfold eastOfLimit westernLimitArcMin
    exact decide_eq_false (by omega)
  simp [Activity.inScope, Activity.inMediterranean, this, hm]

/-! ## Gears and habitats, Art. 2 -/

/-- Art. 2(1) to (7): fishing gears. -/
inductive Gear where
  /-- Art. 2(1)(a)(i): bottom trawl net. -/
  | bottomTrawl
  /-- Art. 2(1)(a)(i): pelagic (midwater) trawl net. -/
  | pelagicTrawl
  /-- Art. 2(1)(a)(ii). -/
  | boatSeine
  /-- Art. 2(1)(a)(iii). -/
  | shoreSeine
  /-- Art. 2(1)(b): actively towed by the main engine. -/
  | boatDredge
  /-- Art. 2(1)(b): hauled by a motorised winch from an anchored vessel. -/
  | mechanisedDredge
  /-- Art. 2(1)(b): a dredge with hydraulic equipment. -/
  | hydraulicDredge
  /-- Art. 2(1)(b), last sentence: not a towed gear. -/
  | handDredge
  /-- Art. 2(4)(a). -/
  | purseSeine
  /-- Art. 2(4): a surrounding net other than a purse seine. -/
  | otherSurroundingNet
  /-- Art. 2(3)(a). -/
  | trammelNet
  /-- Art. 2(3)(b). -/
  | bottomSetGillnet
  /-- Art. 2(3)(c). -/
  | combinedBottomSetNet
  /-- A gillnet that is not bottom-set (for example drifting). -/
  | otherGillnet
  /-- Art. 2(5). -/
  | trap
  /-- Art. 2(6): bottom-set longline. -/
  | bottomSetLongline
  /-- Art. 2(6): surface longline. -/
  | surfaceLongline
  /-- Art. 2(1): troll lines are excluded from towed gears. -/
  | trollLine
  /-- Hand lines and other gears. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(a)(i): trawl nets. -/
def Gear.isTrawlNet : Gear → Bool
  | .bottomTrawl | .pelagicTrawl => true
  | _ => false

/-- Art. 2(1)(a): towed nets are trawl nets, boat seines and shore seines. -/
def Gear.isTowedNet (g : Gear) : Bool := g.isTrawlNet || g == .boatSeine || g == .shoreSeine

/-- Art. 2(1)(b): dredges (hand dredges excluded). -/
def Gear.isDredge : Gear → Bool
  | .boatDredge | .mechanisedDredge | .hydraulicDredge => true
  | _ => false

/-- Art. 2(1): towed gears are towed nets and dredges (troll lines and hand dredges excluded). -/
def Gear.isTowed (g : Gear) : Bool := g.isTowedNet || g.isDredge

/-- Art. 2(4): surrounding nets. -/
def Gear.isSurroundingNet : Gear → Bool
  | .purseSeine | .otherSurroundingNet => true
  | _ => false

/-- Art. 2(3): bottom-set nets. -/
def Gear.isBottomSetNet : Gear → Bool
  | .trammelNet | .bottomSetGillnet | .combinedBottomSetNet => true
  | _ => false

/-- Art. 17(1): gillnets (bottom-set or not). -/
def Gear.isGillnet : Gear → Bool
  | .bottomSetGillnet | .otherGillnet => true
  | _ => false

/-- Art. 2(6): longlines. -/
def Gear.isLongline : Gear → Bool
  | .bottomSetLongline | .surfaceLongline => true
  | _ => false

/-- Art. 2(1): troll lines and hand dredges are not towed gears. -/
theorem not_towed_exclusions : Gear.trollLine.isTowed = false ∧ Gear.handDredge.isTowed = false := by
  decide

/-- Art. 2(11) to (13): the seabed below the fishing operation. -/
inductive Habitat where
  /-- Art. 2(11): a seagrass bed; `posidonia` if of Posidonia oceanica. -/
  | seagrass (posidonia : Bool)
  /-- Art. 2(12). -/
  | coralligenous
  /-- Art. 2(13). -/
  | maerl
  /-- Any other seabed. -/
  | otherSeabed
  deriving DecidableEq, Repr

/-! ## Protected habitats, Art. 4 -/

/-- Art. 4(1), first subparagraph: gears prohibited above seagrass beds. -/
def Gear.art4_1 (g : Gear) : Bool :=
  g.isTrawlNet || g.isDredge || g == .purseSeine || g == .boatSeine || g == .shoreSeine

/-- Art. 4(2): gears prohibited above coralligenous habitats and maerl beds. -/
def Gear.art4_2 (g : Gear) : Bool := g.isTrawlNet || g.isDredge || g == .shoreSeine

/-- Art. 4(1), second subparagraph: gears for which a management plan may authorise use above
    seagrass where their lines do not touch the bed. -/
def Gear.art4_1Derogable (g : Gear) : Bool := g == .purseSeine || g == .boatSeine

/-- Art. 4(5): bottom towed nets (see Assumptions). -/
def Gear.bottomTowedNet : Gear → Bool
  | .bottomTrawl | .boatSeine | .shoreSeine => true
  | _ => false

/-- Art. 4(5): the conditions of the Posidonia derogation. -/
structure PosidoniaDerogation where
  /-- Overall length of the vessel, cm (at most 12 m). -/
  loaCm : Nat
  /-- Engine power, kW (at most 85 kW). -/
  powerKw : Nat
  /-- The fishing is traditionally undertaken on Posidonia beds. -/
  traditional : Bool
  /-- Authorised by the Commission. -/
  commissionAuthorised : Bool
  /-- Art. 4(5)(i): regulated by an Art. 19 management plan. -/
  art19Plan : Bool
  /-- Art. 4(5)(ii): Posidonia beds in the plan area, ha. -/
  planPosidoniaHa : Nat
  /-- Art. 4(5)(ii): area of those beds affected, ha. -/
  planAffectedHa : Nat
  /-- Art. 4(5)(iii): seagrass beds in the Member State's territorial waters, ha. -/
  territorialSeagrassHa : Nat
  /-- Art. 4(5)(iii): area of those beds affected, ha. -/
  territorialAffectedHa : Nat
  deriving DecidableEq, Repr

/-- Art. 4(5)(i) to (iii): the derogation may be granted. -/
def PosidoniaDerogation.conditionsMet (p : PosidoniaDerogation) : Bool :=
  decide (p.loaCm ≤ 1200) && decide (p.powerKw ≤ 85) && p.traditional &&
    p.commissionAuthorised && p.art19Plan &&
    TechnicalMeasures.withinPercent p.planAffectedHa p.planPosidoniaHa 33 &&
    TechnicalMeasures.withinPercent p.territorialAffectedHa p.territorialSeagrassHa 10

/-- Art. 4: a fishing operation above a given seabed. -/
structure HabitatUse where
  /-- The seabed. -/
  habitat : Habitat
  /-- The gear (a "similar net" entered as the listed gear). -/
  gear : Gear
  /-- Art. 4(1), second subparagraph: purse-line, lead-line and hauling ropes do not touch the
      seagrass bed. -/
  notTouchingSeagrass : Bool := false
  /-- Art. 4(1), second subparagraph: authorised within an Art. 18 or Art. 19 plan. -/
  planAuthorised : Bool := false
  /-- Art. 4(5): the Posidonia derogation relied on. -/
  posidonia : Option PosidoniaDerogation := none
  deriving DecidableEq, Repr

/-- Art. 4(1), (2) and (5): the operation is prohibited. -/
def HabitatUse.prohibited (u : HabitatUse) : Bool :=
  match u.habitat with
  | .seagrass pos =>
    u.gear.art4_1 &&
      !(u.gear.art4_1Derogable && u.notTouchingSeagrass && u.planAuthorised) &&
      !(pos && u.gear.bottomTowedNet && (u.posidonia.map (·.conditionsMet)).getD false)
  | .coralligenous | .maerl => u.gear.art4_2
  | .otherSeabed => false

/-- Art. 4(2): above coralligenous habitats and maerl beds the listed gears are prohibited
    whatever the derogations claimed. -/
theorem coralligenous_absolute (u : HabitatUse)
    (hh : u.habitat = .coralligenous ∨ u.habitat = .maerl) (hg : u.gear.art4_2 = true) :
    u.prohibited = true := by
  rcases hh with h | h <;> simp [HabitatUse.prohibited, h, hg]

/-- Art. 4(1) and (2): every gear of para. 2 is also prohibited above seagrass. -/
theorem art4_2_sub_art4_1 (g : Gear) (h : g.art4_2 = true) : g.art4_1 = true := by
  cases g <;> simp_all [Gear.art4_2, Gear.art4_1, Gear.isTrawlNet, Gear.isDredge]

/-- Art. 4(5): the Posidonia derogation is limited to small vessels, at most 33 % of the plan's
    Posidonia beds and 10 % of the territorial seagrass beds. -/
theorem posidonia_bounds (p : PosidoniaDerogation) (h : p.conditionsMet = true) :
    p.loaCm ≤ 1200 ∧ p.powerKw ≤ 85 ∧ p.planAffectedHa * 100 ≤ 33 * p.planPosidoniaHa ∧
      p.territorialAffectedHa * 100 ≤ 10 * p.territorialSeagrassHa := by
  simp [PosidoniaDerogation.conditionsMet, TechnicalMeasures.withinPercent] at h
  omega

/-- Art. 4(5): over a seagrass bed that is not Posidonia, a bottom trawl is prohibited even with
    a Commission authorisation. -/
theorem non_posidonia_no_derogation (p : PosidoniaDerogation) :
    ({ habitat := .seagrass false, gear := .bottomTrawl, posidonia := some p } : HabitatUse).prohibited
      = true := by
  simp [HabitatUse.prohibited, Gear.art4_1, Gear.isTrawlNet, Gear.art4_1Derogable]

/-- Art. 4(5), third subparagraph: the special permit of a vessel withdrawn from the fleet with
    public funds is withdrawn and not reissued. -/
def specialPermitMayBeReissued (withdrawnWithPublicFunds : Bool) : Bool := !withdrawnWithPublicFunds

/-- Arts. 4(5) and 13(9): the first monitoring report is due before 31 July 2009. -/
def firstMonitoringReportBefore : Date := ⟨2009, 7, 31⟩

/-- Arts. 4(5) and 13(9): a first report sent on `d` is in time ("before": the day excluded). -/
def firstReportInTime (d : Date) : Bool := decide (d < firstMonitoringReportBefore)

/-- Art. 13(11), third subparagraph: the first evaluation is due by 31 July 2009 (the day
    included). -/
def firstEvaluationInTime (d : Date) : Bool := decide (d ≤ firstMonitoringReportBefore)

/-- Arts. 4(5) and 13(11): a report sent on 31 July 2009 meets the "by" deadline of
    Art. 13(11) but not the "before" deadline of Art. 4(5). -/
theorem before_vs_by : firstReportInTime ⟨2009, 7, 31⟩ = false ∧
    firstEvaluationInTime ⟨2009, 7, 31⟩ = true := by
  decide

/-! ## Fishing protected areas, Arts. 5 to 7 -/

/-- Art. 6(1) and Art. 7(1): adoption of the Regulation, 21 December 2006. -/
def adoption : Date := ⟨2006, 12, 21⟩

/-- Art. 5: information before 31 December 2007. -/
def art5Deadline : Date := ⟨2007, 12, 31⟩

/-- Art. 5: information provided on `d` is in time. -/
def art5InTime (d : Date) : Bool := decide (d < art5Deadline)

/-- Arts. 6(1) and 7(1): end of the two years from adoption, under Art. 3 of Regulation 1182/71
    (`hol`: public holidays of the institution concerned). -/
def designationDeadline (hol : List Date) : Date :=
  Reg1182_71.periodEndDate hol adoption (.years 2)

/-- Art. 7: a national fishing protected area. -/
structure NationalArea where
  /-- Art. 7(1) or (2): date of designation. -/
  designated : Date
  /-- Art. 7(1): designated under para. 1 (the first designation round). -/
  firstRound : Bool
  /-- Art. 7(1): the technical rules are not less stringent than Union legislation. -/
  notLessStringent : Bool
  /-- Art. 7(3): notified to the Commission with the reasons. -/
  notified : Bool
  /-- Art. 7(4): liable to affect vessels of another Member State. -/
  affectsOtherVessels : Bool
  /-- Art. 7(4): the Commission, Member State and Advisory Council were consulted. -/
  consulted : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1), (3) and (4): the designation complies. -/
def NationalArea.compliant (hol : List Date) (a : NationalArea) : Bool :=
  (!a.firstRound || decide (a.designated ≤ designationDeadline hol)) &&
    a.notLessStringent && a.notified && (!a.affectsOtherVessels || a.consulted)

/-! ## Minimum distances and depths, Art. 13 -/

/-- Art. 13: one nautical mile in decimetres (1 852 m). -/
def nmDm : Nat := 18520

/-- Art. 13(1): 3 nautical miles, dm. -/
def limit3nm : Nat := 3 * nmDm

/-- Art. 13(2): 1.5 nautical miles, dm. -/
def limit1_5nm : Nat := 15 * nmDm / 10

/-- Art. 13(11): 0.7 nautical miles, dm. -/
def limit0_7nm : Nat := 7 * nmDm / 10

/-- Art. 13(4): 0.5 nautical miles, dm. -/
def limit0_5nm : Nat := nmDm / 2

/-- Art. 13(2): 0.3 nautical miles, dm. -/
def limit0_3nm : Nat := 3 * nmDm / 10

/-- Art. 13(3): 300 metres, dm. -/
def limit300m : Nat := 3000

/-- Helper for Art. 13: the limits are exact in decimetres. -/
theorem limits_exact : limit3nm = 55560 ∧ limit1_5nm = 27780 ∧ limit0_7nm = 12964 ∧
    limit0_5nm = 9260 ∧ limit0_3nm = 5556 := by
  decide

/-- Art. 13: a position at sea. -/
structure Position where
  /-- Distance from the coast, m. -/
  distanceM : Nat
  /-- Sea depth, m. -/
  depthM : Nat
  deriving DecidableEq, Repr

/-- Art. 13: the position is within a limit given in decimetres (strictly). -/
def within (limitDm : Nat) (p : Position) : Bool := decide (10 * p.distanceM < limitDm)

/-- Art. 13: the position is inside an isobath (shallower than it). -/
def inside (isobathM : Nat) (p : Position) : Bool := decide (p.depthM < isobathM)

/-- Art. 13(6) to (8): the transitional derogations run until 31 December 2007. -/
def transitionEnd : Date := ⟨2007, 12, 31⟩

/-- Art. 13(6) to (8): the date is in the transitional period. -/
def inTransition (d : Date) : Bool := decide (d ≤ transitionEnd)

/-- Art. 20(1) and (2): the catch by live weight, on board after sorting or on landing, and
    transhipped. -/
structure Catch where
  /-- Shellfish on board, kg. -/
  shellfishKg : Nat
  /-- Other species on board, kg. -/
  otherKg : Nat
  /-- Art. 20(2): shellfish transhipped, kg. -/
  transhippedShellfishKg : Nat := 0
  /-- Art. 20(2): other species transhipped, kg. -/
  transhippedOtherKg : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 20(1) and (2): total live weight, transhipped quantities included. -/
def Catch.totalKg (c : Catch) : Nat :=
  c.shellfishKg + c.otherKg + c.transhippedShellfishKg + c.transhippedOtherKg

/-- Art. 20(1) and (2): live weight of species other than shellfish. -/
def Catch.nonShellfishKg (c : Catch) : Nat := c.otherKg + c.transhippedOtherKg

/-- Art. 13(1), second subparagraph, with Art. 20: other species do not exceed 10 %. -/
def Catch.dredgeConditionMet (c : Catch) : Bool :=
  TechnicalMeasures.withinPercent c.nonShellfishKg c.totalKg 10

/-- Art. 20(2): transhipping shellfish cannot be used to escape the 10 % rule: the shellfish
    transhipped count in the total. -/
theorem transhipment_counted (c : Catch) (k : Nat) (h : c.dredgeConditionMet = true) :
    ({ c with transhippedShellfishKg := c.transhippedShellfishKg + k } : Catch).dredgeConditionMet
      = true := by
  unfold Catch.dredgeConditionMet TechnicalMeasures.withinPercent at *
  have h' := of_decide_eq_true h
  apply decide_eq_true
  simp only [Catch.nonShellfishKg, Catch.totalKg] at h' ⊢
  omega

/-- Art. 13(5) and (9): a Commission derogation from paras. 1 to 3. -/
structure Art13Derogation where
  /-- Art. 13(5): requested by a Member State and granted by the Commission. -/
  granted : Bool
  /-- Art. 13(5): particular geographical constraints. -/
  geographicalConstraints : Bool
  /-- Art. 13(5): no significant impact on the marine environment. -/
  noSignificantImpact : Bool
  /-- Art. 13(5): a limited number of vessels. -/
  limitedVessels : Bool
  /-- Art. 13(5): the fishery cannot be undertaken with another gear. -/
  noOtherGear : Bool
  /-- Art. 13(5): subject to an Art. 18 or Art. 19 management plan. -/
  managementPlan : Bool
  /-- Art. 13(9): activity already authorised by the Member State. -/
  alreadyAuthorised : Bool
  /-- Art. 13(9): the vessel's track record in the fishery, in years (more than five). -/
  trackRecordYears : Nat
  /-- Art. 13(9): no increase in fishing effort. -/
  noEffortIncrease : Bool
  /-- Art. 13(9)(a): the requirements of Art. 4 (and of the deleted Arts. 8(1)(h) and 9(3)(2))
      are met. -/
  meetsArt4 : Bool
  /-- Art. 13(9)(b): no interference with vessels using other gears. -/
  noInterference : Bool
  /-- Art. 13(9)(c): catches of the former Annex III species minimal. -/
  annexIIIMinimal : Bool
  /-- Art. 13(9)(d): the fishery targets cephalopods. -/
  targetsCephalopods : Bool
  deriving DecidableEq, Repr

/-- Art. 13(5) and (9): the derogation is validly relied on. -/
def Art13Derogation.valid (x : Art13Derogation) : Bool :=
  x.granted && x.geographicalConstraints && x.noSignificantImpact && x.limitedVessels &&
    x.noOtherGear && x.managementPlan && x.alreadyAuthorised && decide (5 < x.trackRecordYears) &&
    x.noEffortIncrease && x.meetsArt4 && x.noInterference && x.annexIIIMinimal && !x.targetsCephalopods

/-- Art. 13(9)(d): a derogation never covers a fishery targeting cephalopods. -/
theorem cephalopods_excluded (x : Art13Derogation) (h : x.targetsCephalopods = true) :
    x.valid = false := by
  simp [Art13Derogation.valid, h]

/-- Art. 13(11): the conditions (other than position) of the coastal trawl derogation. -/
structure CoastalTrawl where
  /-- Particular geographical constraints. -/
  geographicalConstraints : Bool
  /-- No significant impact on the marine environment. -/
  noSignificantImpact : Bool
  /-- Compliance with Art. 13(9), second subparagraph, points (a) and (b). -/
  art13_9Compliance : Bool
  /-- No increase in fishing effort. -/
  noEffortIncrease : Bool
  /-- Second subparagraph: modalities notified to the Commission. -/
  notified : Bool
  deriving DecidableEq, Repr

/-- Art. 13(11): the conditions are met. -/
def CoastalTrawl.valid (c : CoastalTrawl) : Bool :=
  c.geographicalConstraints && c.noSignificantImpact && c.art13_9Compliance &&
    c.noEffortIncrease && c.notified

/-- Art. 13(11), second subparagraph: notification by 30 September 2007. -/
def coastalTrawlNotificationBy : Date := ⟨2007, 9, 30⟩

/-- Art. 13: the use of a gear at a position on a date. -/
structure GearUse where
  /-- The gear. -/
  gear : Gear
  /-- The position. -/
  pos : Position
  /-- The date. -/
  date : Date
  /-- Art. 13(4): a dredge used for sponge fishing. -/
  spongeFishing : Bool := false
  /-- Art. 13(1), second subparagraph: the catch. -/
  haul : Catch := ⟨0, 0, 0, 0⟩
  /-- Art. 13(3): overall drop of the purse seine, m. -/
  dropM : Nat := 0
  /-- Art. 13(5): a Commission derogation relied on. -/
  derogation : Option Art13Derogation := none
  /-- Art. 13(10): the fishery benefits from an Art. 4(5) derogation. -/
  posidoniaFishery : Bool := false
  /-- Art. 13(11): the coastal trawl derogation relied on. -/
  coastalTrawl : Option CoastalTrawl := none
  deriving DecidableEq, Repr

/-- Art. 13(5): a valid Commission derogation applies. -/
def GearUse.art13_5 (u : GearUse) : Bool := (u.derogation.map (·.valid)).getD false

/-- Art. 13(11): the coastal trawl derogation applies (0.7 to 1.5 nautical miles, at least 50 m
    deep). -/
def GearUse.art13_11 (u : GearUse) : Bool :=
  !within limit0_7nm u.pos && !inside 50 u.pos && (u.coastalTrawl.map (·.valid)).getD false

/-- Art. 13(1): breach of the towed gear limit (3 nautical miles or the 50 m isobath, whichever
    is nearer), with the dredge derogation and the derogations of paras. 5 and 10. -/
def GearUse.breach1 (u : GearUse) : Bool :=
  u.gear.isTowed && within limit3nm u.pos && inside 50 u.pos &&
    !(u.gear.isDredge && u.haul.dredgeConditionMet) && !u.art13_5 && !u.posidoniaFishery

/-- Art. 13(2), first sentence, with paras. 5, 6, 10 and 11: breach of the 1.5 nautical mile
    trawl limit. -/
def GearUse.breach2Trawl (u : GearUse) : Bool :=
  u.gear.isTrawlNet && within limit1_5nm u.pos &&
    !(inTransition u.date && decide (50 < u.pos.depthM)) && !u.art13_11 && !u.art13_5 &&
    !u.posidoniaFishery

/-- Art. 13(2), second sentence, with paras. 5, 8 and 10: breach of the 0.3 nautical mile limit
    for boat and hydraulic dredges. -/
def GearUse.breach2Dredge (u : GearUse) : Bool :=
  (u.gear == .boatDredge || u.gear == .hydraulicDredge) && within limit0_3nm u.pos &&
    !inTransition u.date && !u.art13_5 && !u.posidoniaFishery

/-- Art. 13(3), with paras. 5 and 7: breach of the purse seine limits (300 m or the 50 m
    isobath, 30 m during the transition; depth at least 70 % of the overall drop after it). -/
def GearUse.breach3 (u : GearUse) : Bool :=
  u.gear == .purseSeine && !u.art13_5 &&
    ((within limit300m u.pos && inside (if inTransition u.date then 30 else 50) u.pos) ||
      (!inTransition u.date && decide (10 * u.pos.depthM < 7 * u.dropM)))

/-- Art. 13(4): breach of the sponge dredge limits (50 m isobath and 0.5 nautical miles,
    cumulatively; no derogation). -/
def GearUse.breach4 (u : GearUse) : Bool :=
  u.gear.isDredge && u.spongeFishing && (inside 50 u.pos || within limit0_5nm u.pos)

/-- Art. 13: the use complies with every distance and depth limit. -/
def GearUse.lawful (u : GearUse) : Bool :=
  !(u.breach1 || u.breach2Trawl || u.breach2Dredge || u.breach3 || u.breach4)

/-- Helper for Art. 13: a position within a smaller limit is within a larger one. -/
theorem within_mono {a b : Nat} (h : a ≤ b) (p : Position) (hw : within a p = true) :
    within b p = true := by
  simp [within] at hw ⊢; omega

/-- Art. 13(2): after 2007, without the derogations of paras. 5 and 10, trawl nets are always
    prohibited within 0.7 nautical miles, whatever the depth. -/
theorem trawl_inside_0_7 (u : GearUse) (hg : u.gear.isTrawlNet = true)
    (hw : within limit0_7nm u.pos = true) (hd : inTransition u.date = false)
    (h5 : u.art13_5 = false) (h10 : u.posidoniaFishery = false) : u.lawful = false := by
  have h15 : within limit1_5nm u.pos = true := within_mono (by decide) u.pos hw
  simp [GearUse.lawful, GearUse.breach2Trawl, GearUse.art13_11, hg, h15, hd, h5, h10, hw]

/-- Art. 13(1) and (2): beyond 3 nautical miles trawl nets meet every Art. 13 limit. -/
theorem trawl_beyond_3nm (u : GearUse) (hg : u.gear.isTrawlNet = true)
    (hw : within limit3nm u.pos = false) : u.lawful = true := by
  have h15 : within limit1_5nm u.pos = false := by
    cases h : within limit1_5nm u.pos
    · rfl
    · have := within_mono (by decide : limit1_5nm ≤ limit3nm) u.pos h
      rw [hw] at this; exact absurd this (by decide)
  have hpurse : (u.gear == .purseSeine) = false := by
    cases hgg : u.gear <;> simp_all [Gear.isTrawlNet]
  have hdr : (u.gear == .boatDredge || u.gear == .hydraulicDredge) = false := by
    cases hgg : u.gear <;> simp_all [Gear.isTrawlNet]
  have hdd : u.gear.isDredge = false := by
    cases hgg : u.gear <;> simp_all [Gear.isTrawlNet, Gear.isDredge]
  simp [GearUse.lawful, GearUse.breach1, GearUse.breach2Trawl, GearUse.breach2Dredge,
    GearUse.breach3, GearUse.breach4, hw, h15, hpurse, hdr, hdd]

/-- Art. 13(1): the reading adopted. Inside 3 nautical miles but beyond the 50 m isobath, a
    bottom trawl outside 1.5 nautical miles is lawful (counterexample to a 3 nautical mile
    blanket ban). -/
theorem deep_inside_3nm_lawful :
    ({ gear := .bottomTrawl, pos := ⟨4000, 80⟩, date := ⟨2026, 3, 2⟩ } : GearUse).lawful = true := by
  decide

/-- Art. 13(1), second subparagraph: a boat dredge outside 0.3 nautical miles with at most 10 %
    of other species is lawful even in shallow water inside 3 nautical miles. -/
theorem dredge_shallow_lawful :
    ({ gear := .boatDredge, pos := ⟨1000, 8⟩, date := ⟨2026, 3, 2⟩, haul := ⟨950, 50, 0, 0⟩ } :
      GearUse).lawful = true := by
  decide

/-- Art. 13(4): sponge dredges are barred in shallow water even far offshore (cumulative
    limits), unlike other dredges. -/
theorem sponge_dredge_shallow_banned (u : GearUse) (hg : u.gear.isDredge = true)
    (hs : u.spongeFishing = true) (hz : inside 50 u.pos = true) : u.lawful = false := by
  simp [GearUse.lawful, GearUse.breach4, hg, hs, hz]

/-- Art. 13(6) to (8): after 31 December 2007 the transitional derogations are spent. -/
theorem transition_spent (d : Date) (h : transitionEnd < d) : inTransition d = false := by
  simp only [inTransition, decide_eq_false_iff_not]
  intro h2
  exact absurd (Nat.lt_of_lt_of_le h h2) (Nat.lt_irrefl _)

/-! ## Delegated acts, Arts. 14a, 15a and 29a -/

/-- Art. 29a(2): the delegation runs for five years from 1 June 2015. -/
def delegationStart : Date := ⟨2015, 6, 1⟩

/-- Art. 29a(2): the first day after the five-year period (1 June 2020). -/
def delegationEnd : Date := delegationStart.addMonths 60

/-- Art. 29a(2): the delegation is in force on `d`. -/
def delegationActive (d : Date) : Bool := decide (delegationStart ≤ d) && decide (d < delegationEnd)

/-- Arts. 14a and 15a: the empowerment is available on `d`, for the duration of a discard plan
    under Art. 15(6) of Regulation 1380/2013. -/
def empowermentAvailable (d : Date) (discardPlanInForce : Bool) : Bool :=
  delegationActive d && discardPlanInForce

/-- Arts. 14a, 15a and 29a(2): from 1 June 2020 the empowerments have lapsed. -/
theorem empowerment_lapsed (d : Date) (h : delegationEnd ≤ d) (b : Bool) :
    empowermentAvailable d b = false := by
  have : decide (d < delegationEnd) = false := by
    simp only [decide_eq_false_iff_not]
    intro h2
    exact absurd (Nat.lt_of_lt_of_le h2 h) (Nat.lt_irrefl _)
  simp [empowermentAvailable, delegationActive, this]

/-- Art. 15a: the minimum conservation reference sizes from which a delegated act may derogate.
    The deleted Annex III is now Annex IX, Part A, of Regulation 2019/1241 (see
    `TechnicalMeasures`), in mm. -/
def annexIIISize (s : TechnicalMeasures.Species) : TechnicalMeasures.Mcrs :=
  TechnicalMeasures.mcrsMediterranean s

/-- Art. 15a with Annex IX, Part A, of Regulation 2019/1241: hake 20 cm, red mullet 11 cm,
    sardine 11 cm, anchovy 9 cm. -/
theorem annexIII_sample :
    annexIIISize .hake = [(.totalLength, 200)] ∧ annexIIISize .redMullet = [(.totalLength, 110)] ∧
      annexIIISize .sardine = [(.totalLength, 110)] ∧
      annexIIISize .anchovy = [(.totalLength, 90)] := by
  decide

/-- Art. 2(18): an unintended catch is a specimen below the minimum conservation reference
    size (measured in mm by method) that must be landed under Art. 15 of Regulation 1380/2013:
    the species is subject to the landing obligation in the Mediterranean (`lo`) and no
    exemption applies. -/
def unintendedCatch (s : TechnicalMeasures.Species) (lo : LandingObligation.Species)
    (exempt : Bool) (measured : List (TechnicalMeasures.Measure × Nat)) : Bool :=
  LandingObligation.subject .mediterranean lo && !exempt &&
    TechnicalMeasures.belowMcrs (annexIIISize s) measured

/-- Former Art. 9, now Annex IX, Part B, point 1, of Regulation 2019/1241: towed nets 40 mm
    square or 50 mm diamond codend, 20 mm for sardine and anchovy. -/
theorem mesh_now_in_2019_1241 :
    TechnicalMeasures.medTowedRequired true false = 40 ∧
      TechnicalMeasures.medTowedRequired false false = 50 ∧
      TechnicalMeasures.medTowedRequired true true = 20 := by
  decide

/-- Art. 29a(3): a revocation takes effect the day after publication or at a later date it
    specifies. -/
def revocationEffective (published : Date) (later : Option Date) : Date :=
  match later with
  | some d => if published.addDays 1 ≤ d then d else published.addDays 1
  | none => published.addDays 1

/-- Art. 29a(5): end of the objection period, 2 months from notification, extended by 2 months
    on the initiative of the Parliament or the Council (Regulation 1182/71). -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Date :=
  Reg1182_71.periodEndDate hol notified (.months (if extended then 4 else 2))

/-- Art. 29a(5): the delegated act may enter into force on `d`. -/
def delegatedActMayEnter (hol : List Date) (notified d : Date)
    (extended objection bothDeclaredNoObjection : Bool) : Bool :=
  !objection && (bothDeclaredNoObjection || decide (objectionPeriodEnd hol notified extended < d))

/-- Art. 29a(5): an objection always blocks entry into force. -/
theorem objection_blocks (hol : List Date) (n d : Date) (e b : Bool) :
    delegatedActMayEnter hol n d e true b = false := by
  simp [delegatedActMayEnter]

/-! ## Leisure fisheries, Art. 17 -/

/-- Art. 17(1): the gear is prohibited for leisure fisheries (`hms`: the longline targets highly
    migratory species). -/
def leisureProhibited (g : Gear) (hms : Bool) : Bool :=
  g.isTowedNet || g.isSurroundingNet || g == .boatDredge || g == .mechanisedDredge ||
    g == .hydraulicDredge || g.isGillnet || g == .trammelNet || g == .combinedBottomSetNet ||
    (g.isLongline && hms)

/-- Art. 17(1): every towed gear is prohibited for leisure fisheries. -/
theorem leisure_no_towed (g : Gear) (h : g.isTowed = true) (hms : Bool) :
    leisureProhibited g hms = true := by
  cases g <;> simp_all [Gear.isTowed, Gear.isTowedNet, Gear.isTrawlNet, Gear.isDredge,
    leisureProhibited]

/-- Art. 17(1): longlines are prohibited for leisure fisheries only for highly migratory
    species; traps and hand dredges are not listed. -/
theorem leisure_allowed_sample : leisureProhibited .bottomSetLongline false = false ∧
    leisureProhibited .surfaceLongline true = true ∧ leisureProhibited .trap false = false ∧
    leisureProhibited .handDredge false = false := by
  decide

/-- Art. 17(4): leisure catches must be recorded and collected separately for highly migratory
    species listed in Annex I to Regulation 973/2001. -/
def leisureSeparateRecording (hms : Bool) : Bool := hms

/-! ## Management plans, Arts. 18 and 19 -/

/-- Art. 18(1)(a) to (d): measures a Union management plan may include. -/
inductive PlanMeasure where
  /-- (a) fishing effort management. -/
  | effort
  /-- (b) technical measures, including temporary derogations. -/
  | technical (temporaryDerogation : Bool)
  /-- (c) VMS for vessels between 10 m and 15 m. -/
  | vmsExtension (loaCm : Nat)
  /-- (d) zone restrictions. -/
  | zoneRestriction
  deriving DecidableEq, Repr

/-- Art. 18(1)(b) and (c): the measure is admissible (`necessary` and `sustainable`: the
    conditions for temporary derogations). -/
def PlanMeasure.admissible (necessary sustainable : Bool) : PlanMeasure → Bool
  | .effort | .zoneRestriction => true
  | .technical d => !d || (necessary && sustainable)
  | .vmsExtension l => decide (1000 ≤ l) && decide (l ≤ 1500)

/-- Arts. 18(1) and 19(6): a special fishing permit is required; vessels under 10 m only if the
    plan so provides. -/
def specialPermitRequired (loaCm : Nat) (planCoversSmall : Bool) : Bool :=
  decide (1000 ≤ loaCm) || planCoversSmall

/-- Art. 18(2): the Commission replies to suggestions within three months of receipt
    (Regulation 1182/71). -/
def replyDeadline (hol : List Date) (received : Date) : Date :=
  Reg1182_71.periodEndDate hol received (.months 3)

/-- Arts. 18(3) and 19(3): measures for short-life species are revised each year. -/
def annualRevisionMet (revisionYears : List Nat) (year : Nat) : Bool := revisionYears.contains year

/-- Art. 19(1): gears whose fisheries in territorial waters need a national management plan. -/
def Gear.art19 (g : Gear) : Bool :=
  g.isTrawlNet || g == .boatSeine || g == .shoreSeine || g.isSurroundingNet || g.isDredge

/-- Art. 19(1): plans adopted by 31 December 2007. -/
def art19AdoptionBy : Date := ⟨2007, 12, 31⟩

/-- Art. 19(7): first plans notified by 30 September 2007. -/
def art19NotificationBy : Date := ⟨2007, 9, 30⟩

/-- Art. 19(4): the purposes for which a plan may go beyond the Regulation. -/
inductive StricterPurpose where
  /-- (a) increasing selectivity. -/
  | selectivity
  /-- (b) reducing discards. -/
  | discards
  /-- (c) limiting fishing effort. -/
  | effort
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 19: a national management plan. -/
structure NationalPlan where
  /-- Art. 19(1) (first plans) or 19(2) (later plans). -/
  firstRound : Bool
  /-- Date of adoption. -/
  adopted : Date
  /-- Date of notification to the Commission. -/
  notified : Date
  /-- Foreseen date of entry into force. -/
  entersIntoForce : Date
  /-- Art. 19(4): purposes of the measures going beyond the Regulation. -/
  stricterPurposes : List StricterPurpose := []
  /-- Art. 19(8): likely to affect vessels of another Member State. -/
  affectsOtherVessels : Bool := false
  /-- Art. 19(8): consultation held. -/
  consulted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 19(1), (4), (7) and (8): the plan complies. -/
def NationalPlan.compliant (p : NationalPlan) : Bool :=
  (if p.firstRound then decide (p.adopted ≤ art19AdoptionBy) && decide (p.notified ≤ art19NotificationBy)
   else decide (p.notified.addMonths 6 ≤ p.entersIntoForce)) &&
    p.stricterPurposes.all (· != .other) && (!p.affectsOtherVessels || p.consulted)

/-- Art. 19(4): a plan with stricter measures for another purpose does not comply. -/
theorem other_purpose_fails (p : NationalPlan) (h : StricterPurpose.other ∈ p.stricterPurposes) :
    p.compliant = false := by
  have : p.stricterPurposes.all (· != .other) = false := by
    rw [List.all_eq_false]; exact ⟨_, h, by decide⟩
  simp [NationalPlan.compliant, this]

/-! ## Control, Arts. 20, 22 and 23 -/

/-- Art. 22(1): catches of these gears are landed and first marketed only in designated ports. -/
def Gear.designatedPortOnly : Gear → Bool
  | .bottomTrawl | .pelagicTrawl | .purseSeine | .surfaceLongline | .boatDredge
  | .hydraulicDredge => true
  | _ => false

/-- Art. 22(1): the landing or first sale is lawful. -/
def landingLawful (g : Gear) (designatedPort : Bool) : Bool := !g.designatedPortOnly || designatedPort

/-- Art. 22(2): list of designated ports notified by 30 April 2007. -/
def designatedPortsBy : Date := ⟨2007, 4, 30⟩

/-- Art. 23: logbook threshold, kg live weight: 50 for highly migratory and small pelagic
    species, otherwise 15. -/
def logbookThresholdKg (hmsOrSmallPelagic : Bool) : Nat := if hmsOrSmallPelagic then 50 else 15

/-- Art. 23: the quantity retained on board must be recorded (more than the threshold). -/
def mustRecord (hmsOrSmallPelagic : Bool) (kg : Nat) : Bool :=
  decide (logbookThresholdKg hmsOrSmallPelagic < kg)

/-- Art. 23: the recording duty is monotone in the quantity. -/
theorem mustRecord_mono (b : Bool) {a c : Nat} (h : a ≤ c) (ha : mustRecord b a = true) :
    mustRecord b c = true := by
  simp [mustRecord] at ha ⊢; omega

/-! ## Waters around Malta, Arts. 26 and 27 -/

/-- Art. 26(1): the management zone extends 25 nautical miles from the baselines. -/
def maltaZoneNm : Nat := 25

/-- Art. 26: a vessel seeking to fish in the management zone. -/
structure MaltaVessel where
  /-- Overall length, cm. -/
  loaCm : Nat
  /-- Gear used. -/
  gear : Gear
  /-- Art. 26(6) and Art. 27: fishing for dolphinfish. -/
  dolphinfish : Bool := false
  /-- Arts. 26(2)(c) and 26(6): special fishing permit and list entry. -/
  permitAndListed : Bool := false
  /-- Art. 26(2): fishing in an Annex V(a) trawlable area. -/
  annexVArea : Bool := false
  /-- Art. 26(2)(b): depth of operation, m. -/
  depthM : Nat := 0
  /-- Art. 26(2)(b): engine power, kW. -/
  powerKw : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 26(1)(a), (2) and (6): the vessel may fish in the zone. -/
def MaltaVessel.access (v : MaltaVessel) : Bool :=
  (decide (v.loaCm < 1200) && !v.gear.isTowed) ||
    (v.gear.isTrawlNet && decide (v.loaCm ≤ 2400) && v.annexVArea && v.permitAndListed &&
      (decide (200 ≤ v.depthM) || decide (v.powerKw ≤ 185))) ||
    ((v.gear == .purseSeine || v.gear.isLongline || v.dolphinfish) && v.permitAndListed)

/-- Art. 26(1) and (2): a trawler longer than 24 m never has access. -/
theorem long_trawler_excluded (v : MaltaVessel) (hg : v.gear.isTrawlNet = true)
    (hl : 2400 < v.loaCm) (hd : v.dolphinfish = false) : v.access = false := by
  have h1 : v.gear.isTowed = true := by
    simp [Gear.isTowed, Gear.isTowedNet, hg]
  have h2 : (v.gear == .purseSeine) = false := by
    cases hgg : v.gear <;> simp_all [Gear.isTrawlNet]
  have h3 : v.gear.isLongline = false := by
    cases hgg : v.gear <;> simp_all [Gear.isTrawlNet, Gear.isLongline]
  have h4 : ¬ v.loaCm ≤ 2400 := by omega
  have h5 : ¬ v.loaCm < 1200 := by omega
  simp [MaltaVessel.access, h1, h2, h3, h4, h5, hd]

/-- Art. 26(1)(b): the effort ceiling (1 950 vessels, 83 000 kW, 4 035 GT). -/
def effortCeilingMet (vessels kw gt : Nat) : Bool :=
  decide (vessels ≤ 1950) && decide (kw ≤ 83000) && decide (gt ≤ 4035)

/-- Art. 26(2)(a): the trawler capacity ceiling, kW. -/
def trawlerCeilingKw : Nat := 4800

/-- Art. 26(3): the reference fishing capacity of 2000-2001, kW. -/
def referenceCapacityKw : Nat := 3600

/-- Art. 26(3): the surplus of available capacity allocated by the Commission. -/
def surplusKw (ceiling : Nat) : Nat := ceiling - referenceCapacityKw

/-- Art. 26(3): with the initial ceiling the surplus is 1 200 kW. -/
theorem surplus_initial : surplusKw trawlerCeilingKw = 1200 := by decide

/-- Art. 26(5): allocation of a lowered ceiling: capacity of vessels that fished in 2000-2001
    first, then of vessels that fished at another time, then the remainder. -/
def priorityAllocation (ceiling first second : Nat) : Nat × Nat × Nat :=
  let a := min first ceiling
  let b := min second (ceiling - a)
  (a, b, ceiling - a - b)

/-- Art. 26(5): the allocation exhausts exactly the ceiling. -/
theorem allocation_total (c f s : Nat) :
    (priorityAllocation c f s).1 + (priorityAllocation c f s).2.1 + (priorityAllocation c f s).2.2
      = c := by
  simp only [priorityAllocation]; omega

/-- Art. 26(5)(a): vessels of 2000-2001 are served in full whenever they fit in the ceiling. -/
theorem first_rank_served (c f s : Nat) (h : f ≤ c) : (priorityAllocation c f s).1 = f := by
  simp only [priorityAllocation]; omega

/-- Art. 26(7): a trawler without VMS signals each entry and exit. -/
def mustSignalEntryExit (hasVms : Bool) : Bool := !hasVms

/-- Art. 27(2): at most 130 vessels in the dolphinfish fishery. -/
def dolphinfishVesselsLawful (n : Nat) : Bool := decide (n ≤ 130)

/-- Art. 27(3): FAD course lines are allocated by 30 June each year. -/
def fadAllocationBy (year : Nat) : Date := ⟨year, 6, 30⟩

/-- Art. 27(3): only Maltese vessels may operate a FAD course line within the 12-mile zone. -/
def fadLineAllowed (maltese within12nm : Bool) : Bool := maltese || !within12nm

/-! ## Trawl rigging, Annex I, Part B -/

/-- Annex I: the measurable features of a trawl net. Circumferences follow Annex I, definitions
    (j) and (k) (meshes times stretched mesh size or mesh side length), in mm; twine thickness in
    tenths of mm. -/
structure TrawlRigging where
  /-- A bottom trawl net (points 7, 10 and 13). -/
  bottomTrawl : Bool
  /-- Point 1: a balloon cod-end. -/
  balloonCodend : Bool := false
  /-- Point 2: a square mesh cod-end. -/
  squareMeshCodend : Bool := false
  /-- Point 2: circumference of the rearmost part of the trawl body or extension piece. -/
  bodyRearCircumference : Nat
  /-- Point 2: circumference of the front end of the cod-end. -/
  codendFrontCircumference : Nat
  /-- Point 7: cod-end mesh size, mm. -/
  codendMeshMm : Nat
  /-- Points 7 and 10: the strengthening bag (mesh size and circumference, mm), if any. -/
  strengtheningBag : Option (Nat × Nat) := none
  /-- Point 10: circumference of the cod-end. -/
  codendCircumference : Nat
  /-- Point 8: number of openings to empty a pocket type cod-end. -/
  emptyingOpenings : Nat := 1
  /-- Point 9: length of the transversal lacing rope, mm (pocket type cod-ends). -/
  lacingRope : Option Nat := none
  /-- Points 11 and 12: the cod-end uses multiple twine netting. -/
  codendMultipleTwine : Bool := false
  /-- Point 11: single twine thickness in the cod-end, tenths of mm. -/
  codendTwine : Nat
  /-- Point 13: thickest twine anywhere in the net, tenths of mm. -/
  maxTwine : Nat
  deriving DecidableEq, Repr

/-- Annex I, Part B, points 1, 2 and 7 to 13: the rigging complies. Point 7 is read as
    requiring a strengthening bag mesh of at least 120 mm where a bag is used. -/
def TrawlRigging.compliant (r : TrawlRigging) : Bool :=
  !r.balloonCodend &&
    decide (r.codendFrontCircumference ≤ r.bodyRearCircumference) &&
    (!r.squareMeshCodend ||
      (decide (2 * r.codendFrontCircumference ≤ r.bodyRearCircumference) &&
        decide (r.bodyRearCircumference ≤ 4 * r.codendFrontCircumference))) &&
    (match r.strengtheningBag with
     | none => true
     | some (mesh, circ) =>
       (!r.bottomTrawl || decide (60 ≤ r.codendMeshMm) || decide (120 ≤ mesh)) &&
         (!r.bottomTrawl || decide (13 * r.codendCircumference ≤ 10 * circ))) &&
    decide (r.emptyingOpenings ≤ 1) &&
    (match r.lacingRope with
     | none => true
     | some l => decide (20 * r.codendCircumference ≤ 100 * l)) &&
    !r.codendMultipleTwine && decide (r.codendTwine ≤ 30) &&
    (!r.bottomTrawl || decide (r.maxTwine ≤ 60))

/-- Annex I, Part B, point 1: a balloon cod-end is never compliant. -/
theorem balloon_banned (r : TrawlRigging) (h : r.balloonCodend = true) : r.compliant = false := by
  simp [TrawlRigging.compliant, h]

/-- Annex I, Part B, point 11: a cod-end twine thicker than 3 mm is never compliant. -/
theorem thick_twine_banned (r : TrawlRigging) (h : 30 < r.codendTwine) : r.compliant = false := by
  have : decide (r.codendTwine ≤ 30) = false := decide_eq_false (by omega)
  simp [TrawlRigging.compliant, this]

/-! ## Procedures and final provisions, Arts. 28 to 32 -/

/-- Arts. 14a, 15a and 28 to 30: matters calling for a decision. -/
inductive Matter where
  /-- Art. 28: any other matter. -/
  | general
  /-- Art. 29: implementing rules for Arts. 26 and 27. -/
  | maltaRules
  /-- Art. 30: amendments to the Annexes. -/
  | annexAmendment
  /-- Arts. 14a and 15a: discard plan measures. -/
  | discardPlan
  deriving DecidableEq, Repr

/-- Arts. 28 to 30 and 29a: the procedure. -/
inductive Procedure where
  /-- Art. 28: Council under Art. 37 EC. -/
  | councilArt37
  /-- Art. 29: committee procedure of Art. 30(2) of Regulation 2371/2002. -/
  | committee30_2
  /-- Art. 30: committee procedure of Art. 30(3) of Regulation 2371/2002. -/
  | committee30_3
  /-- Art. 29a: delegated act. -/
  | delegatedAct
  deriving DecidableEq, Repr

/-- Arts. 28 to 30 and 29a: the procedure for each matter. -/
def procedureFor : Matter → Procedure
  | .general => .councilArt37
  | .maltaRules => .committee30_2
  | .annexAmendment => .committee30_3
  | .discardPlan => .delegatedAct

/-- Art. 31 and Annex VI (sample): provisions of the repealed Regulation 1626/94. -/
inductive Old1626 where
  /-- Art. 1(1). -/
  | art1_1
  /-- Art. 3(1), first subparagraph. -/
  | art3_1First
  /-- Art. 3(4). -/
  | art3_4
  /-- Art. 7. -/
  | art7
  /-- Art. 8a. -/
  | art8a
  /-- Art. 8b. -/
  | art8b
  deriving DecidableEq, Repr

/-- Art. 31 and Annex VI (sample): the corresponding provisions of this Regulation. -/
def correlation : Old1626 → List String
  | .art1_1 => ["Art. 1(1)"]
  | .art3_1First => ["Art. 13(1) first subparagraph", "Art. 13(5)"]
  | .art3_4 => ["Art. 13(3)", "Art. 13(7)", "Art. 19"]
  | .art7 => ["Art. 22"]
  | .art8a => ["Art. 26"]
  | .art8b => ["Art. 27"]

/-- Art. 32: publication in the Official Journal (OJ L 409, 30.12.2006). -/
def published : Date := ⟨2006, 12, 30⟩

/-- Art. 32: entry into force on the 30th day following publication. -/
def entryIntoForceDate : Date := ⟨2007, 1, 29⟩

/-- Art. 32: the 30th day following publication on 30 December 2006 is 29 January 2007. -/
theorem entryIntoForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 30)) =
      entryIntoForceDate := by
  decide

/-- Arts. 13(6) to (8), 19 and 32: entry into force precedes the end of the transition. -/
theorem dates_in_order : entryIntoForceDate < art19NotificationBy ∧
    art19NotificationBy < transitionEnd := by
  decide

end EuLaw.Fisheries.Mediterranean
