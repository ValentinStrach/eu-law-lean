import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Environment.Natura2000

/-!
# Regulation (EU) 2024/1991 on nature restoration (Nature Restoration Regulation)

Source: Regulation (EU) 2024/1991 of the European Parliament and of the Council of 24 June 2024
on nature restoration and amending Regulation (EU) 2022/869, OJ L, 2024/1991, 29.7.2024, ELI
<http://data.europa.eu/eli/reg/2024/1991/oj>, CELEX 32024R1991. Version used: the original text
(32024R1991). CELLAR records no amending act and no corrigendum, so it is the text in force.
CELLAR links no judgment of the Court of Justice to the Regulation; none is cited.
Pending proposals were not checked against their text; none is modelled.

Reuse: `EuLaw.Environment.Natura2000` (Habitats Directive) for whether an area lies in a
Natura 2000 site (`SiteStatus.inNatura2000`) and for the Art. 6(4) authorisation that justifies
deterioration inside a site (`art6_4Permits`); `EuLaw.Institutions.MemberState` for Annex V;
`EuLaw.Time.Reg1182_71` for the six-month periods of Arts. 17 and 19(3) and the two working days
of Art. 27(3); `OfficialJournal.entryIntoForce` for Art. 28.

Shares are in basis points (30 % = 3000), except the peatland shares of Art. 11(4), which are
in percent; every "at least x % of A" test is stated by cross-multiplication (for instance
`x * A ≤ 10000 * done`), so no rounding occurs.

Checked figures and rules:
* Art. 1(2): Union target of restoration measures on at least 20 % of land and 20 % of sea areas
  by 2030, all ecosystems in need of restoration by 2050.
* Art. 2: territory, coastal waters and maritime areas of the Member States; European territory
  only.
* Art. 3(11): very common and widespread habitat type = several biogeographical regions, range
  exceeding 10 000 km2; Art. 3(17) and (18): cities (at least 50 % of the population in urban
  centres), towns and suburbs (less than 50 % in an urban centre, at least 50 % in an urban
  cluster); Art. 3(19): peri-urban areas include at least all areas within 1 km.
* Art. 4(1): restoration measures on at least 30 % of the total area of all Annex I habitat
  types not in good condition by 2030, 60 % by 2040 and 90 % by 2050 of each group; priority to
  Natura 2000 sites until 2030. Art. 4(2) and (3): very common habitat types covering more than
  3 % of the European territory may be excluded; for them at least 80 % (a percentage chosen by
  the Member State) by 2050, one third of it by 2030 and two thirds by 2040. Art. 4(4):
  re-establishment on 30 % of the additional surface by 2030, 60 % by 2040, 100 % by 2050;
  Art. 4(5) and (6): a lower 2050 percentage between 90 % and 100 %, with 30 % and 60 % of it by
  2030 and 2040. Art. 4(9): condition known for 90 % of the area by 2030 and all by 2040.
  Art. 4(11) to (16): non-deterioration duties and the grounds excusing deterioration, four
  outside Natura 2000 sites and three inside; Art. 4(13): biogeographical-level application
  outside Natura 2000 if notified by 19 February 2025. Art. 4(17): increase until 90 % is in
  good condition and the favourable reference area is reached.
* Art. 5: the same scheme for Annex II marine groups 1 to 6; for group 7 (soft sediments) a
  percentage set by the Member State (Art. 14(3)) by 2050 and two thirds of it by 2040, no 2030
  target; Art. 5(7): condition known for 50 % of groups 1 to 6 by 2030 and all by 2040, for 50 %
  of group 7 by 2040 and all by 2050; Art. 5(11) to (13): the same grounds as Art. 4(14) to (16).
* Art. 6: renewable energy plants, grid and storage presumed of overriding public interest;
  exemption from the alternatives test if an SEA or an EIA was carried out; territorial or
  technological restrictions (Art. 6(2)).
* Art. 7: national defence areas may be exempted from restoration measures (Art. 7(1)); optional
  presumption of overriding public interest and exemption from the alternatives test, with
  mitigation (Art. 7(2)).
* Art. 8: no net loss of urban green space and urban tree canopy cover by 31 December 2030
  compared to 2024, with the optional exclusion of urban ecosystem areas where green space
  exceeds 45 % and canopy cover exceeds 10 %; increasing trends from 1 January 2031, measured
  every six years.
* Art. 9: barrier inventory and removal, obsolete barriers first; Union objective of at least
  25 000 km of free-flowing rivers by 2030.
* Art. 10: pollinator decline reversed by 2030 at the latest, then an increasing trend measured
  at least every six years; first delegated act on the monitoring method by 19 August 2025.
* Art. 11(2): increasing trend of at least two of the three agricultural indicators, measured
  from 18 August 2024 to 31 December 2030 and every six years thereafter. Art. 11(3): common
  farmland bird index (1 September 2025 = 100): 110, 120, 130 by 2030, 2040, 2050 for the
  eleven Member States with more depleted populations (Annex V), 105, 110, 115 for the sixteen
  others. Art. 11(4): drained agricultural peatland under restoration measures: 30 % by 2030
  (a quarter rewetted), 40 % by 2040 (a third rewetted), 50 % by 2050 (a third rewetted); peat
  extraction sites count; rewetting under other land uses counts up to 40 %; a justified
  reduction of rewetting (Art. 14(8)).
* Art. 12: increasing trend of the common forest bird index and of at least six of the seven
  forest indicators; non-fulfilment justified by large-scale force majeure or climate-driven
  transformation (Art. 12(4)).
* Art. 13: Union commitment of at least three billion additional trees by 2030; native species
  first.
* Art. 14(2): quantification of the area not in good condition (known areas only for the 2030
  targets; known or to be known for 2040 and 2050); Art. 14(5): satisfactory levels by 2030;
  Art. 14(7): national methodology by 19 August 2025, Commission guidance by 19 September 2024.
* Art. 15: plan covers the period up to 2050 (15(1)); strategic overview allowed from
  1 July 2032 until the 2032 review, and from 1 July 2042 until the 2042 review (15(2)); the
  elements (a) to (x) of 15(3) and when they are required; draft uniform format by
  1 December 2024 (15(7)).
* Art. 16: draft plan by 1 September 2026.
* Art. 17: Commission assessment and observations within six months of receipt; final plan
  within six months of receipt of the observations.
* Art. 18(3): joint recommendations at the latest 18 months before the Art. 5 deadline.
* Art. 19: reviews by 30 June 2032 and 30 June 2042, then at least every ten years; revised plan
  within six months of a Commission request, extendable by six months.
* Art. 20: monitoring items (a) to (j), start dates (20(2) to (5)) and frequencies (20(6));
  guiding framework by 31 December 2028 (20(10)).
* Art. 21: Member State reports by 30 June 2028 and every three years (21(1)), by 30 June 2031
  and every six years (21(2)); EEA overview by 31 December 2028 and every three years (21(4)),
  EEA Union report by 30 June 2032 and every six years (21(5)); Commission report from
  19 August 2029 every six years (21(6)); funding report by 19 August 2025 (21(7)).
* Art. 23: delegation for five years from 18 August 2024, report nine months before the end,
  tacit extension unless opposed three months before; objection period two months, extendable
  by two.
* Art. 26: Commission evaluation by 31 December 2033.
* Art. 27: temporary suspension of provisions of Art. 11 only, by implementing acts, on five
  cumulative conditions; at most 12 months; the Parliament and Council informed within two
  working days.
* Art. 28: entry into force on the twentieth day following publication, 18 August 2024.

Differences from the figures given with the task:
* Re-establishment (Art. 4(4), Art. 5(2)) is 30 %, 60 % and 100 % (not 90 %) by 2030, 2040 and
  2050. 90 % is only the floor of the lower percentage allowed by Art. 4(5) and Art. 5(3).
* Art. 8 sets no 10 % tree canopy cover target. 10 % appears only in the optional exclusion of
  Art. 8(1), which requires green space above 45 % and canopy cover above 10 %.
* Art. 11(4): "a quarter rewetted" holds for 2030 only; for 2040 and 2050 it is a third.
* Art. 4(1): the 2030 target of 30 % is over the total of all habitat types; 60 % and 90 % apply
  to each group (`perGroup_implies_total`, `total_not_perGroup`).
* Art. 27 suspends only provisions of Art. 11, for at most 12 months, renewable only by a
  legislative proposal.

Assumptions:
* "By 2030", "by 2040" and "by 2050" in Arts. 4, 5, 10 and 11 are kept as milestones without a
  day; Art. 18(3) is anchored on 31 December of the milestone year, so its deadline is 30 June
  of the year before.
* Art. 3(11): "several biogeographical regions" means at least two.
* Art. 4(5) and Art. 5(3): "between 90 % and 100 %" includes both bounds.
* Art. 4(2): the percentage chosen by the Member State is at least 80 %; the 2030 and 2040
  targets are one third and two thirds of it.
* Art. 11(4): the rewetted fraction is a fraction of the target area (not of the area actually
  under measures); the 40 % cap on other land uses applies to each target separately (area
  target and rewetting target).
* Trend duties ("increasing trend ... until the satisfactory level is reached") are met between
  two successive measurements if the later value is higher or the earlier one had already
  reached the satisfactory level.
* Art. 10(1): "reverse the decline ... at the latest by 2030" is read as the 2030 measurement not
  being lower than the previous one; nothing is required before 2030.
* Art. 8(2) and (3): the six-yearly measurements fall on 1 January 2031, 2037 and so on.
* Art. 11(4), fifth subparagraph: the reduced rewetting figure is compared with rewetting on
  agricultural land and peat extraction sites only, without the other land uses of the third
  subparagraph.
* Art. 11(2) and 12: the six-year periods after 2030 run from 1 January 2031 in consecutive
  blocks of six calendar years.
* Art. 17(6): if the Commission sends no observations, the text sets no deadline for the final
  plan (`finalPlanDeadline` returns `none`).
* Art. 19(1): "at least once every ten years thereafter" means by 30 June 2052, 2062 and so on.
* Art. 19(3): the extended deadline is twelve months from the receipt of the request.
* Art. 6(1): the presumption is not rebutted in the model.
* Arts. 1(2), 9(1) and 13(1): the 20 %, 25 000 km and three billion trees figures are Union-level
  objectives, not national quotas.

Not modelled: Annex I and II habitat type lists (only the groups), Annexes III, IV, VI and VII
in detail, the Annex V species lists, Art. 22 (amendment of the Annexes by delegated acts),
Art. 24 (committee), Art. 25 (amendment of Regulation (EU) 2022/869), the content lists of
Art. 21(1) and (2), and the qualitative duties of Arts. 4(7), (8), (10), 5(5), (6), (8), 9(3),
(4), 10(3) to (5), 11(1), 12(1), 13(2) and 14 (other than the dates and rules listed above),
which appear only as Boolean inputs where needed.
-/

namespace EuLaw.Environment.NatureRestoration

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Art. 28: dates -/

/-- Art. 28: publication in the Official Journal (OJ L, 2024/1991, 29.7.2024). -/
def published : Date := ⟨2024, 7, 29⟩

/-- Art. 28: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := OfficialJournal.entryIntoForce published none

/-- Art. 28: the Regulation entered into force on 18 August 2024 (the date that Arts. 11(2),
    12(2), 20(3) and 23(2) name). -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 8, 18⟩ := by decide

/-! ## Shares and helpers -/

/-- Helper for Arts. 4, 5, 8 and 11: `done` is at least `bp` basis points of `base`. -/
def meetsShare (done base bp : Nat) : Bool := bp * base ≤ 10000 * done

/-- Helper for Arts. 4, 5, 8, 9 and 11: sum of a measure over a list. -/
def sumBy {α : Type} (f : α → Nat) : List α → Nat
  | [] => 0
  | x :: xs => f x + sumBy f xs

/-- The three target years of Arts. 4, 5 and 11(3) and (4): "by 2030", "by 2040", "by 2050". -/
inductive Milestone where
  | y2030
  | y2040
  | y2050
  deriving DecidableEq, Repr

/-- Helper for Arts. 4, 5, 11 and 18(3): the calendar year of a milestone. -/
def Milestone.year : Milestone → Nat
  | .y2030 => 2030
  | .y2040 => 2040
  | .y2050 => 2050

/-! ## Art. 1(2) and Art. 2: Union target and scope -/

/-- Art. 1(2): the Union target, restoration measures on at least 20 % of land areas and 20 % of
    sea areas by 2030 (basis points). -/
def unionTarget2030Bp : Nat := 2000

/-- Art. 1(2): the Union 2030 target is met for given Union-wide shares (basis points) of land
    and sea areas covered by restoration measures. It is a Union target, not a national one. -/
def unionTarget2030Met (landBp seaBp : Nat) : Bool :=
  unionTarget2030Bp ≤ landBp && unionTarget2030Bp ≤ seaBp

/-- Art. 2(a) to (c): the zones where the Regulation applies. -/
inductive Zone where
  /-- Art. 2(a): the territory of a Member State. -/
  | territory
  /-- Art. 2(b): coastal waters (Art. 2(7) of Directive 2000/60/EC), seabed and subsoil. -/
  | coastalWaters
  /-- Art. 2(c): waters, seabed or subsoil seaward of the baseline, up to the outmost reach of
      the Member State's sovereign rights or jurisdiction under UNCLOS. -/
  | maritimeJurisdiction
  deriving DecidableEq, Repr

/-- Art. 2: an ecosystem is in scope if it lies in one of the zones of Art. 2(a) to (c)
    (`none`: outside them) and in the European territory of a Member State to which the
    Treaties apply. -/
def inScope (zone : Option Zone) (europeanTerritory : Bool) : Bool :=
  zone.isSome && europeanTerritory

/-! ## Art. 3: definitions -/

/-- Art. 3(11): a very common and widespread habitat type occurs in several (here: at least two)
    biogeographical regions with a range exceeding 10 000 km2. -/
def veryCommonAndWidespread (regions rangeKm2 : Nat) : Bool :=
  2 ≤ regions && 10000 < rangeKm2

/-- Art. 3(17) and (18): the class of a local administrative unit for Art. 8. -/
inductive LAUClass where
  /-- Art. 3(17): at least 50 % of the population in urban centres. -/
  | city
  /-- Art. 3(18): less than 50 % in an urban centre, at least 50 % in an urban cluster. -/
  | townsAndSuburbs
  /-- Neither: Art. 8 does not apply. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(17) and (18): classification by the shares (basis points) of the population living in
    urban centres and in urban clusters. -/
def classifyLAU (centreBp clusterBp : Nat) : LAUClass :=
  if 5000 ≤ centreBp then .city
  else if 5000 ≤ clusterBp then .townsAndSuburbs
  else .other

/-- Art. 3(19): an area adjacent to an urban centre or cluster and in the same city or town and
    suburb is certainly peri-urban if it lies within 1 km (1000 m) of their outer limits. -/
def certainlyPeriUrban (distanceM : Nat) (sameLAU : Bool) : Bool :=
  distanceM ≤ 1000 && sameLAU

/-! ## Art. 4(1) to (3): improving habitat types not in good condition -/

/-- Annex I: the six groups of terrestrial, coastal and freshwater habitat types (Art. 4(1)). -/
inductive LandGroup where
  | wetlands
  | grasslands
  | riversLakesAlluvialRiparian
  | forests
  | steppeHeathScrub
  | rockyDune
  deriving DecidableEq, Repr

/-- Annex I: all six groups (Art. 4(1)). -/
def LandGroup.all : List LandGroup :=
  [.wetlands, .grasslands, .riversLakesAlluvialRiparian, .forests, .steppeHeathScrub, .rockyDune]

/-- Arts. 4(1) and 5(1): for one group of habitat types, the area not in good condition (as
    quantified in the plan, Art. 14(2)) and the area on which restoration measures are in
    place (hectares). -/
structure GroupArea where
  notGood : Nat
  underMeasures : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1)(a) and (b), Art. 5(1)(a) and (b): the share of the area not in good condition on
    which measures must be in place: 30 % by 2030, 60 % by 2040, 90 % by 2050. -/
def improvementBp : Milestone → Nat
  | .y2030 => 3000
  | .y2040 => 6000
  | .y2050 => 9000

/-- Art. 4(1)(a) and (b), Art. 5(1)(a) and (b): the 2030 target applies to the total area of all
    habitat types (groups 1 to 6 for Art. 5); the 2040 and 2050 targets apply to each group. -/
def improvementMet (m : Milestone) (gs : List GroupArea) : Bool :=
  match m with
  | .y2030 => meetsShare (sumBy GroupArea.underMeasures gs) (sumBy GroupArea.notGood gs) 3000
  | m => gs.all (fun g => meetsShare g.underMeasures g.notGood (improvementBp m))

/-- Art. 4(1): meeting a share in every group implies meeting it on the total. -/
theorem perGroup_implies_total (bp : Nat) (gs : List GroupArea)
    (h : gs.all (fun g => meetsShare g.underMeasures g.notGood bp) = true) :
    meetsShare (sumBy GroupArea.underMeasures gs) (sumBy GroupArea.notGood gs) bp = true := by
  induction gs with
  | nil => simp [meetsShare, sumBy]
  | cons g gs ih =>
    simp only [List.all_cons, Bool.and_eq_true] at h
    have h1 := ih h.2
    have h0 := h.1
    simp only [meetsShare, decide_eq_true_eq] at h0 h1 ⊢
    simp only [sumBy, Nat.mul_add]
    omega

/-- Art. 4(1): the converse fails. Two groups of 100 ha each, one fully restored and one with
    20 ha under measures: the total reaches 60 % but the second group does not, so the 2040
    per-group target is missed. -/
theorem total_not_perGroup :
    meetsShare 120 200 6000 = true ∧ improvementMet .y2040 [⟨100, 100⟩, ⟨100, 20⟩] = false := by
  decide

/-- Art. 4(1), second subparagraph: until 2030, priority to restoration measures in Natura 2000
    sites. -/
def natura2000Priority (year : Nat) : Bool := year ≤ 2030

/-- Art. 4(2), first and third subparagraphs: a very common and widespread habitat type
    (Art. 3(11)) covering more than 3 % of the European territory of the Member State may be
    excluded from its group, where duly justified and if the chosen percentage does not prevent
    favourable conservation status at national biogeographical level. -/
def art4_2ExclusionAllowed (regions rangeKm2 coverBp : Nat)
    (justified fcsNotPrevented : Bool) : Bool :=
  veryCommonAndWidespread regions rangeKm2 && 300 < coverBp && justified && fcsNotPrevented

/-- Art. 4(2)(a) to (c): thirds of the chosen percentage: one by 2030, two by 2040, three
    (the whole) by 2050. -/
def art4_2Thirds : Milestone → Nat
  | .y2030 => 1
  | .y2040 => 2
  | .y2050 => 3

/-- Art. 4(2), second subparagraph: for an excluded habitat type, with a chosen percentage `p`
    (basis points, at least 80 %), measures on `p` of the area not in good condition by 2050,
    one third of `p` by 2030 and two thirds by 2040. -/
def art4_2Met (p : Nat) (m : Milestone) (g : GroupArea) : Bool :=
  8000 ≤ p && art4_2Thirds m * p * g.notGood ≤ 30000 * g.underMeasures

/-! ## Art. 4(4) to (6), Art. 5(2) to (4): re-establishment -/

/-- Art. 4(4) and Art. 5(2): the share of the additional surface needed to reach the favourable
    reference area on which measures must be in place: 30 % by 2030, 60 % by 2040, 100 % by
    2050. -/
def reestablishBp : Milestone → Nat
  | .y2030 => 3000
  | .y2040 => 6000
  | .y2050 => 10000

/-- Art. 4(4) and (5), Art. 5(2) and (3): re-establishment target met on an additional surface
    `s` with `placed` hectares under measures. With the derogation (`some L`), the lower 2050
    percentage `L` lies between 90 % and 100 % and the 2030 and 2040 targets are 30 % and 60 %
    of the surface needed to achieve it. -/
def reestablishMet : Option Nat → Milestone → Nat → Nat → Bool
  | none, m, s, placed => reestablishBp m * s ≤ 10000 * placed
  | some L, m, s, placed =>
      9000 ≤ L && L ≤ 10000 && reestablishBp m * L * s ≤ 100000000 * placed

/-- Art. 4(5) and Art. 5(3): the derogation never requires more than the general rule. -/
theorem reestablish_derogation_weaker (L : Nat) (hL1 : 9000 ≤ L) (hL2 : L ≤ 10000)
    (m : Milestone) (s placed : Nat) (h : reestablishMet none m s placed = true) :
    reestablishMet (some L) m s placed = true := by
  simp only [reestablishMet, decide_eq_true_eq, Bool.and_eq_true] at h ⊢
  refine ⟨⟨hL1, hL2⟩, ?_⟩
  have h1 : reestablishBp m * L * s ≤ reestablishBp m * 10000 * s :=
    Nat.mul_le_mul_right s (Nat.mul_le_mul_left _ hL2)
  have h2 : reestablishBp m * 10000 * s = 10000 * (reestablishBp m * s) := by
    rw [Nat.mul_comm (reestablishBp m) 10000, Nat.mul_assoc]
  have h3 : 10000 * (reestablishBp m * s) ≤ 10000 * (10000 * placed) :=
    Nat.mul_le_mul_left _ h
  omega

/-- Art. 4(4): the re-establishment targets rise over time. -/
theorem reestablishBp_mono :
    reestablishBp .y2030 < reestablishBp .y2040 ∧ reestablishBp .y2040 < reestablishBp .y2050 := by
  decide

/-! ## Art. 4(9) and Art. 5(7): knowledge of condition -/

/-- Arts. 4(9) and 5(7): the ecosystems with distinct knowledge targets. -/
inductive KnowledgeScope where
  /-- Art. 4(9): Annex I habitat types. -/
  | annexI
  /-- Art. 5(7)(a) and (b): Annex II groups 1 to 6. -/
  | marine1to6
  /-- Art. 5(7)(c) and (d): Annex II group 7. -/
  | marine7
  deriving DecidableEq, Repr

/-- Art. 4(9) and Art. 5(7): the share of the area whose condition must be known: Annex I 90 %
    by 2030 and all by 2040; marine groups 1 to 6, 50 % by 2030 and all by 2040; group 7, 50 %
    by 2040 and all by 2050. -/
def conditionKnownBp : KnowledgeScope → Milestone → Nat
  | .annexI, .y2030 => 9000
  | .annexI, _ => 10000
  | .marine1to6, .y2030 => 5000
  | .marine1to6, _ => 10000
  | .marine7, .y2030 => 0
  | .marine7, .y2040 => 5000
  | .marine7, .y2050 => 10000

/-- Art. 14(2), second and third subparagraphs: the area not in good condition counted for the
    2030 targets of Arts. 4(1)(a) and 5(1)(a) includes only areas whose condition is known; for
    the later targets, also areas whose condition is to be known under Arts. 4(9) and 5(7). -/
def quantifiedNotGood (m : Milestone) (known toBeKnown : Nat) : Nat :=
  match m with
  | .y2030 => known
  | _ => known + toBeKnown

/-! ## Art. 5(1): marine group 7 -/

/-- Annex II: the seven groups of marine habitat types (Art. 5(1)). -/
inductive MarineGroup where
  | seagrassBeds
  | macroalgalForests
  | shellfishBeds
  | maerlBeds
  | spongeCoralCoralligenous
  | ventsAndSeeps
  /-- Group 7: soft sediments not deeper than 1 000 m. -/
  | softSediments
  deriving DecidableEq, Repr

/-- Art. 5(1)(c) and (d): for group 7 the Member State sets the 2050 percentage `p` (Art. 14(3));
    two thirds of `p` by 2040; no 2030 target. -/
def marine7Met (p : Nat) (m : Milestone) (g : GroupArea) : Bool :=
  match m with
  | .y2030 => true
  | .y2040 => 2 * p * g.notGood ≤ 30000 * g.underMeasures
  | .y2050 => p * g.notGood ≤ 10000 * g.underMeasures

/-- Art. 5(1): groups 1 to 6 follow the Art. 4(1) scheme, group 7 the percentage `p`. -/
def art5_1Met (m : Milestone) (groups1to6 : List GroupArea) (p : Nat) (g7 : GroupArea) : Bool :=
  improvementMet m groups1to6 && marine7Met p m g7

/-! ## Arts. 4(11) to (17), 5(9) to (14), 6 and 7: non-deterioration -/

/-- Arts. 4(14) to (16) and 5(11) to (13): grounds that may excuse deterioration. -/
inductive Ground where
  /-- Point (a): force majeure, including natural disasters. -/
  | forceMajeure
  /-- Point (b): unavoidable habitat transformations directly caused by climate change. -/
  | climateTransformation
  /-- Arts. 4(14)(c), 4(15)(c), 5(11)(c), 5(12)(c): a plan or project of overriding public
      interest without less damaging alternatives (outside Natura 2000 only). -/
  | overridingPublicInterest
  /-- Point (d): action or inaction by third countries (outside Natura 2000 only). -/
  | thirdCountry
  /-- Arts. 4(16)(c) and 5(13)(c): a plan or project authorised under Art. 6(4) of Directive
      92/43/EEC (inside Natura 2000). -/
  | habitatsArt6_4
  deriving DecidableEq, Repr

/-- Arts. 6 and 7: the kind of plan or project. -/
inductive PlanKind where
  /-- Art. 6(1): renewable energy plants, their grid connection, the related grid, storage. -/
  | renewable
  /-- Art. 7(2): plans and projects whose sole purpose is national defence. -/
  | defence
  | other
  deriving DecidableEq, Repr

/-- Arts. 4(14)(c), 6 and 7(2): the facts of a plan or project. -/
structure Plan where
  kind : PlanKind
  /-- Overriding public interest established on its own merits. -/
  overridingPublicInterest : Bool
  /-- No less damaging alternative solutions are available. -/
  noLessDamagingAlternative : Bool
  /-- Art. 6(1)(a): a strategic environmental assessment under Directive 2001/42/EC. -/
  sea : Bool
  /-- Art. 6(1)(b): an environmental impact assessment under Directive 2011/92/EU. -/
  eia : Bool
  /-- Art. 6(2): the plan falls within a restriction of Art. 6(1) by the Member State. -/
  restricted : Bool
  deriving DecidableEq, Repr

/-- Arts. 6(1) and 7(2): the options taken by the Member State. -/
structure NationalOptions where
  /-- Art. 6(1): exemption of renewables from the alternatives requirement. -/
  renewablesExempt : Bool
  /-- Art. 7(2), first subparagraph: presumption of overriding public interest for defence. -/
  defencePresumption : Bool
  /-- Art. 7(2), second subparagraph: exemption of defence from the alternatives requirement. -/
  defenceExempt : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1) and Art. 7(2): the plan is of overriding public interest (renewables presumed,
    unless restricted under Art. 6(2); defence presumed if the Member State so provides). -/
def overriding (o : NationalOptions) (p : Plan) : Bool :=
  p.overridingPublicInterest ||
    (p.kind == .renewable && !p.restricted) ||
    (p.kind == .defence && o.defencePresumption)

/-- Arts. 4(14)(c), 6(1) and 7(2): the alternatives requirement is met or exempted (renewables
    with an SEA or an EIA, if the Member State exempts them; defence, if it exempts it). -/
def alternativesOk (o : NationalOptions) (p : Plan) : Bool :=
  p.noLessDamagingAlternative ||
    (p.kind == .renewable && !p.restricted && o.renewablesExempt && (p.sea || p.eia)) ||
    (p.kind == .defence && o.defenceExempt)

/-- Art. 7(2), second subparagraph: where the defence exemption is used, mitigation measures are
    required as far as reasonable and practicable. -/
def defenceMitigationRequired (o : NationalOptions) (p : Plan) : Bool :=
  p.kind == .defence && o.defenceExempt && !p.noLessDamagingAlternative

/-- Arts. 4(13) to (16): whether an area lies inside a Natura 2000 site (reusing the Habitats
    Directive module); `none` is an area outside any site. -/
def insideNatura2000 : Option Natura2000.Site → Bool
  | none => false
  | some s => s.status.inNatura2000

/-- A deterioration event with its asserted ground (Arts. 4(14) to (16), 5(11) to (13)). -/
structure Deterioration where
  ground : Ground
  /-- The plan or project relied on for the overriding public interest ground. -/
  plan : Plan
  /-- The Art. 6(4) derogation relied on inside a Natura 2000 site. -/
  derogation : Natura2000.Derogation

/-- Arts. 4(14) to (16) and 5(11) to (13): the deterioration does not breach the duties of
    Arts. 4(11) and (12) and 5(9) and (10). Outside Natura 2000: grounds (a) to (d); inside:
    force majeure, climate transformation and an Art. 6(4) authorisation of the Habitats
    Directive. The same grounds apply to both duties. -/
def excused (o : NationalOptions) (loc : Option Natura2000.Site) (d : Deterioration) : Bool :=
  match d.ground with
  | .forceMajeure | .climateTransformation => true
  | .overridingPublicInterest =>
      !insideNatura2000 loc && overriding o d.plan && alternativesOk o d.plan
  | .thirdCountry => !insideNatura2000 loc
  | .habitatsArt6_4 =>
      match loc with
      | some s => s.status.inNatura2000 && Natura2000.art6_4Permits s d.derogation
      | none => false

/-- Art. 4(16): inside a Natura 2000 site, overriding public interest alone (even a presumed
    renewable project) never excuses deterioration. -/
theorem inside_opi_not_excused (o : NationalOptions) (s : Natura2000.Site)
    (hs : s.status.inNatura2000 = true) (d : Deterioration)
    (hg : d.ground = .overridingPublicInterest) : excused o (some s) d = false := by
  simp [excused, hg, insideNatura2000, hs]

/-- Art. 4(16): inside a Natura 2000 site, action by third countries is not a ground. -/
theorem inside_thirdCountry_not_excused (o : NationalOptions) (s : Natura2000.Site)
    (hs : s.status.inNatura2000 = true) (d : Deterioration)
    (hg : d.ground = .thirdCountry) : excused o (some s) d = false := by
  simp [excused, hg, insideNatura2000, hs]

/-- Arts. 4(14)(a) and 4(16)(a): force majeure excuses deterioration everywhere. -/
theorem forceMajeure_excused (o : NationalOptions) (loc : Option Natura2000.Site)
    (d : Deterioration) (hg : d.ground = .forceMajeure) : excused o loc d = true := by
  simp [excused, hg]

/-- Art. 6(1): outside Natura 2000, an unrestricted renewable project with an EIA is excused
    where the Member State uses the exemption, even if less damaging alternatives exist. -/
theorem renewable_outside_excused (o : NationalOptions) (ho : o.renewablesExempt = true)
    (d : Deterioration) (hg : d.ground = .overridingPublicInterest)
    (hk : d.plan.kind = .renewable) (hr : d.plan.restricted = false) (he : d.plan.eia = true) :
    excused o none d = true := by
  simp [excused, hg, insideNatura2000, overriding, alternativesOk, hk, hr, he, ho]

/-- Art. 4(13): the date by which a Member State must notify its intention to apply the
    non-deterioration requirements at biogeographical level. -/
def art4_13NotificationDeadline : Date := ⟨2025, 2, 19⟩

/-- Art. 4(13): outside Natura 2000 sites, the non-deterioration requirements of Art. 4(11) and
    (12) may apply per biogeographical region, if the intention was notified by 19 February 2025
    and the obligations of Arts. 15(3)(g), 20(1)(j), 21(1) and 21(2)(b) are fulfilled. -/
def art4_13Available (inside : Bool) (notified : Option Date) (obligationsMet : Bool) : Bool :=
  !inside && obligationsMet &&
    match notified with
    | some d => d ≤ art4_13NotificationDeadline
    | none => false

/-- Art. 4(17)(a) and Art. 5(14)(a): the duty to increase the area in good condition lasts until
    at least 90 % is in good condition and the favourable reference area is reached. -/
def increaseDutyEnded (goodBp : Nat) (fraReached : Bool) : Bool :=
  9000 ≤ goodBp && fraReached

/-! ## Art. 7(1): national defence areas -/

/-- Art. 7(1): areas used for activities whose sole purpose is national defence may be exempted
    from the measures of Arts. 4(1), (4), (7) and 5(1), (2), (5) if the measures are deemed
    incompatible with continued military use. -/
def defenceAreaExemptible (solePurposeDefence incompatible : Bool) : Bool :=
  solePurposeDefence && incompatible

/-! ## Art. 8: urban ecosystems -/

/-- Art. 8(1): one urban ecosystem area (Art. 14(4)) with its urban green space and urban tree
    canopy cover (hectares) in 2024 and at the end of 2030, and the shares (basis points) of
    green space and canopy cover in its urban centres and urban clusters. -/
structure UrbanArea where
  green2024 : Nat
  green2030 : Nat
  canopy2024 : Nat
  canopy2030 : Nat
  greenShareBp : Nat
  canopyShareBp : Nat
  deriving DecidableEq, Repr

/-- Art. 8(1): the deadline of the no-net-loss obligation. -/
def art8_1Deadline : Date := ⟨2030, 12, 31⟩

/-- Art. 8(1): the reference year. -/
def art8_1ReferenceYear : Nat := 2024

/-- Art. 8(1), second sentence: an area may be excluded if green space exceeds 45 % and canopy
    cover exceeds 10 %. -/
def UrbanArea.excludable (u : UrbanArea) : Bool :=
  4500 < u.greenShareBp && 1000 < u.canopyShareBp

/-- Art. 8(1): the areas counted, depending on whether the Member State uses the exclusion. -/
def counted (exclude : Bool) (us : List UrbanArea) : List UrbanArea :=
  us.filter (fun u => !(exclude && u.excludable))

/-- Art. 8(1): no net loss in the total national area of urban green space and of urban tree
    canopy cover by 31 December 2030 compared to 2024. -/
def noNetLoss (exclude : Bool) (us : List UrbanArea) : Bool :=
  let cs := counted exclude us
  sumBy UrbanArea.green2024 cs ≤ sumBy UrbanArea.green2030 cs &&
    sumBy UrbanArea.canopy2024 cs ≤ sumBy UrbanArea.canopy2030 cs

/-- Art. 8(1): without the exclusion, losses in one area can be offset by gains in another,
    since the test is on the national total. -/
theorem noNetLoss_national_total :
    noNetLoss false [⟨100, 90, 50, 50, 3000, 500⟩, ⟨100, 115, 50, 55, 3000, 500⟩] = true := by
  decide

/-- Art. 8(1): the exclusion matters: excluding a green, well-covered area that gained space
    can turn compliance into non-compliance. -/
theorem exclusion_can_hurt :
    noNetLoss false [⟨100, 90, 50, 50, 3000, 500⟩, ⟨100, 115, 50, 55, 5000, 1500⟩] = true ∧
    noNetLoss true [⟨100, 90, 50, 50, 3000, 500⟩, ⟨100, 115, 50, 55, 5000, 1500⟩] = false := by
  decide

/-- Art. 8(2) and (3): the k-th six-yearly measurement date, from 1 January 2031. -/
def art8MeasurementDate (k : Nat) : Date := ⟨2031 + 6 * k, 1, 1⟩

/-- Arts. 8(2), 8(3), 10(1), 11(2), 12(2) and 12(3): an increasing trend between two successive
    measurements, until the satisfactory level set under Art. 14(5) is reached. -/
def trendOk (satisfactory prev curr : Nat) : Bool :=
  satisfactory ≤ prev || prev < curr

/-- Art. 8(2): once the satisfactory level is reached, the trend duty no longer bites. -/
theorem trendOk_after_satisfactory (s prev curr : Nat) (h : s ≤ prev) :
    trendOk s prev curr = true := by
  simp [trendOk, h]

/-! ## Art. 9: rivers -/

/-- Art. 9(1): the Union objective, at least 25 000 km of rivers restored into free-flowing
    rivers by 2030. -/
def unionFreeFlowingKm : Nat := 25000

/-- Art. 9(1) and Art. 17(2)(c): the Union objective is met by the national contributions (km).
    It is a Union-level objective, not a national quota. -/
def unionRiverObjectiveMet (nationalKm : List Nat) : Bool :=
  unionFreeFlowingKm ≤ sumBy id nationalKm

/-- Art. 9(2): the uses of an artificial barrier. -/
structure Barrier where
  renewableEnergy : Bool
  inlandNavigation : Bool
  waterSupply : Bool
  floodProtection : Bool
  otherUse : Bool
  deriving DecidableEq, Repr

/-- Art. 9(2): an obsolete barrier is no longer needed for any use. -/
def Barrier.obsolete (b : Barrier) : Bool :=
  !(b.renewableEnergy || b.inlandNavigation || b.waterSupply || b.floodProtection || b.otherUse)

/-- Art. 9(2): removal primarily addresses obsolete barriers (rank 0 before rank 1). -/
def Barrier.removalRank (b : Barrier) : Nat := if b.obsolete then 0 else 1

/-! ## Art. 10: pollinators -/

/-- Art. 10(1): the year by which the decline of pollinator populations must be reversed. -/
def pollinatorReversalYear : Nat := 2030

/-- Art. 10(2): the deadline for the first delegated act on the monitoring method. -/
def pollinatorMethodDeadline : Date := ⟨2025, 8, 19⟩

/-- Art. 10(1): no result is required before 2030; in 2030 the decline must be reversed (no
    lower than the previous measurement); after 2030 an increasing trend between measurements. -/
def pollinatorDutyMet (year satisfactory prev curr : Nat) : Bool :=
  if year < pollinatorReversalYear then true
  else if year = pollinatorReversalYear then prev ≤ curr
  else trendOk satisfactory prev curr

/-- Art. 20(4): pollinator monitoring starts one year after the entry into force of the
    delegated act of Art. 10(2). -/
def pollinatorMonitoringStart (delegatedActInForce : Date) : Date :=
  delegatedActInForce.addMonths 12

/-! ## Art. 11: agricultural ecosystems -/

/-- Art. 11(2) and Annex IV: the three agricultural indicators. -/
inductive AgriIndicator where
  | grasslandButterflyIndex
  | croplandOrganicCarbon
  | highDiversityLandscapeFeatures
  deriving DecidableEq, Repr

/-- Art. 11(2): all three indicators. -/
def AgriIndicator.all : List AgriIndicator :=
  [.grasslandButterflyIndex, .croplandOrganicCarbon, .highDiversityLandscapeFeatures]

/-- Art. 11(2): an increasing trend for at least two of the three indicators. -/
def art11_2Met (increasing : AgriIndicator → Bool) : Bool :=
  2 ≤ (AgriIndicator.all.filter increasing).length

/-- Arts. 11(2), 12(2) and 12(3): the trend measurement periods: 18 August 2024 to
    31 December 2030, then consecutive six-year periods from 1 January 2031. -/
def trendPeriod : Nat → Date × Date
  | 0 => (⟨2024, 8, 18⟩, ⟨2030, 12, 31⟩)
  | k + 1 => (⟨2031 + 6 * k, 1, 1⟩, ⟨2036 + 6 * k, 12, 31⟩)

/-- Art. 11(2): the first period starts on the date of entry into force (Art. 28). -/
theorem trendPeriod_starts_at_entryIntoForce : (trendPeriod 0).1 = entryIntoForce := by
  decide

/-- Art. 11(3) and Annex V: the two categories of Member States. -/
inductive Depletion where
  /-- Historically more depleted populations of farmland birds. -/
  | more
  /-- Historically less depleted populations of farmland birds. -/
  | less
  deriving DecidableEq, Repr

/-- Annex V (Art. 11(3)): the category of each Member State. -/
def annexV : MemberState → Depletion
  | .czechia | .denmark | .germany | .estonia | .spain | .france | .italy | .luxembourg
  | .hungary | .netherlands | .finland => .more
  | .belgium | .bulgaria | .ireland | .greece | .croatia | .cyprus | .latvia | .lithuania
  | .malta | .austria | .poland | .portugal | .romania | .slovenia | .slovakia | .sweden => .less

/-- Annex V (Art. 11(3)): eleven Member States with more depleted populations, sixteen with
    less depleted ones. -/
theorem annexV_counts :
    (allStates.filter (fun ms => annexV ms == .more)).length = 11 ∧
    (allStates.filter (fun ms => annexV ms == .less)).length = 16 := by
  decide

/-- Art. 11(3): the base date of the common farmland bird index (index 100). -/
def birdIndexBaseDate : Date := ⟨2025, 9, 1⟩

/-- Art. 11(3)(a) and (b): the level of the common farmland bird index to be reached. -/
def birdIndexTarget : Depletion → Milestone → Nat
  | .more, .y2030 => 110
  | .more, .y2040 => 120
  | .more, .y2050 => 130
  | .less, .y2030 => 105
  | .less, .y2040 => 110
  | .less, .y2050 => 115

/-- Art. 11(3): the targets of more depleted Member States are higher at each milestone. -/
theorem birdIndex_more_higher (m : Milestone) :
    birdIndexTarget .less m < birdIndexTarget .more m := by
  cases m <;> decide

/-- Art. 11(3): the index target of a Member State at a milestone. -/
def birdIndexTargetOf (ms : MemberState) (m : Milestone) : Nat :=
  birdIndexTarget (annexV ms) m

/-- Art. 11(4)(a) to (c): the share (percent) of drained agricultural peatland under measures:
    30 % by 2030, 40 % by 2040, 50 % by 2050. -/
def peatAreaPct : Milestone → Nat
  | .y2030 => 30
  | .y2040 => 40
  | .y2050 => 50

/-- Art. 11(4)(a) to (c): the rewetted fraction of the target area is one over this number: a
    quarter by 2030, a third by 2040 and 2050. -/
def rewetDenominator : Milestone → Nat
  | .y2030 => 4
  | .y2040 => 3
  | .y2050 => 3

/-- Art. 11(4): the peatland figures of a Member State (hectares). -/
structure Peatland where
  /-- Organic soils in agricultural use constituting drained peatlands. -/
  drained : Nat
  /-- Agricultural peatland under restoration measures (including rewetted). -/
  agriMeasures : Nat
  /-- Of which rewetted. -/
  agriRewetted : Nat
  /-- Second subparagraph: peat extraction sites under restoration measures. -/
  extractionMeasures : Nat
  /-- Of which rewetted. -/
  extractionRewetted : Nat
  /-- Third subparagraph: rewetted drained peatland under other land uses. -/
  otherRewetted : Nat
  deriving DecidableEq, Repr

/-- Art. 11(4), first to third subparagraphs: the area target is met; rewetting under other land
    uses counts for at most 40 % of the target (`min`, all terms scaled by 1 000). -/
def peatAreaMet (m : Milestone) (p : Peatland) : Bool :=
  10 * peatAreaPct m * p.drained ≤
    1000 * (p.agriMeasures + p.extractionMeasures) +
      min (1000 * p.otherRewetted) (4 * peatAreaPct m * p.drained)

/-- Art. 11(4), first to third subparagraphs: the rewetting target (a quarter or a third of the
    area target) is met, with the same 40 % cap on other land uses. -/
def peatRewetMet (m : Milestone) (p : Peatland) : Bool :=
  10 * peatAreaPct m * p.drained ≤
    1000 * rewetDenominator m * (p.agriRewetted + p.extractionRewetted) +
      min (1000 * rewetDenominator m * p.otherRewetted) (4 * peatAreaPct m * p.drained)

/-- Art. 11(4), fifth subparagraph, and Art. 14(8): a duly justified reduction of rewetting on
    agricultural land, allowed only if rewetting is likely to have significant negative impacts
    on infrastructure, buildings, climate adaptation or other public interests and cannot take
    place on other land. -/
def reductionJustified (significantNegativeImpact noOtherLand : Bool) : Bool :=
  significantNegativeImpact && noOtherLand

/-- Art. 11(4): the peatland targets at a milestone. With a reduction (`some r`) justified under
    the fifth subparagraph (`justified`), the rewetted agricultural and peat extraction area must
    reach the reduced figure `r` (hectares) instead; an unjustified reduction is ignored. -/
def peatMet (m : Milestone) (p : Peatland) (reduction : Option Nat) (justified : Bool) : Bool :=
  peatAreaMet m p &&
    match reduction with
    | some r => if justified then r ≤ p.agriRewetted + p.extractionRewetted else peatRewetMet m p
    | none => peatRewetMet m p

/-- Art. 11(4): meeting the 2040 area target implies meeting the 2030 one. -/
theorem peatArea_2040_to_2030 (p : Peatland) (h : peatAreaMet .y2040 p = true) :
    peatAreaMet .y2030 p = true := by
  simp only [peatAreaMet, peatAreaPct] at h ⊢
  have h' := of_decide_eq_true h
  exact decide_eq_true (by omega)

/-- Art. 11(4): meeting the 2050 area target implies meeting the 2040 one. -/
theorem peatArea_2050_to_2040 (p : Peatland) (h : peatAreaMet .y2050 p = true) :
    peatAreaMet .y2040 p = true := by
  simp only [peatAreaMet, peatAreaPct] at h ⊢
  have h' := of_decide_eq_true h
  exact decide_eq_true (by omega)

/-- Art. 11(4), third subparagraph: other land uses alone cannot meet the area target (cap of
    40 %), as long as there is drained peatland. -/
theorem other_land_alone_insufficient (m : Milestone) (p : Peatland) (hd : 0 < p.drained)
    (ha : p.agriMeasures = 0) (he : p.extractionMeasures = 0) :
    peatAreaMet m p = false := by
  cases m <;> simp only [peatAreaMet, peatAreaPct, ha, he, decide_eq_false_iff_not] <;> omega

/-! ## Art. 12: forest ecosystems -/

/-- Art. 12(3) and Annex VI: the seven forest indicators. -/
inductive ForestIndicator where
  | standingDeadwood
  | lyingDeadwood
  | unevenAgedShare
  | forestConnectivity
  | organicCarbonStock
  | nativeDominatedShare
  | treeSpeciesDiversity
  deriving DecidableEq, Repr

/-- Art. 12(3): all seven indicators. -/
def ForestIndicator.all : List ForestIndicator :=
  [.standingDeadwood, .lyingDeadwood, .unevenAgedShare, .forestConnectivity,
   .organicCarbonStock, .nativeDominatedShare, .treeSpeciesDiversity]

/-- Art. 12(4): grounds justifying non-fulfilment of Art. 12(2) and (3). -/
inductive ForestExcuse where
  /-- Large-scale force majeure, including natural disasters, in particular wildfire. -/
  | largeScaleForceMajeure
  /-- Unavoidable habitat transformations directly caused by climate change. -/
  | climateTransformation
  deriving DecidableEq, Repr

/-- Art. 12(2) to (4): the forest bird index and at least six of the seven indicators show an
    increasing trend, or the non-fulfilment is justified under Art. 12(4). -/
def art12Met (birdIndexIncreasing : Bool) (increasing : ForestIndicator → Bool)
    (excuse : Option ForestExcuse) : Bool :=
  excuse.isSome ||
    (birdIndexIncreasing && 6 ≤ (ForestIndicator.all.filter increasing).length)

/-! ## Art. 13: trees -/

/-- Art. 13(1): the Union commitment, at least three billion additional trees by 2030. -/
def threeBillionTrees : Nat := 3000000000

/-- Art. 13(2): native tree species are prioritised; non-native species only in very specific
    cases where adapted to the local context and fostering resilience to climate change. -/
def treeSpeciesAcceptable (native specificCaseAdapted : Bool) : Bool :=
  native || specificCaseAdapted

/-! ## Arts. 14 to 17: national restoration plans -/

/-- Art. 14(5): satisfactory levels are set by 2030. -/
def satisfactoryLevelsYear : Nat := 2030

/-- Art. 14(7): Commission guidance on complementary methodologies by 19 September 2024. -/
def landscapeGuidanceDeadline : Date := ⟨2024, 9, 19⟩

/-- Art. 14(7): Member States may develop a complementary methodology by 19 August 2025. -/
def landscapeMethodologyDeadline : Date := ⟨2025, 8, 19⟩

/-- Art. 15(7): the Commission submits the draft uniform format to the committee by
    1 December 2024. -/
def uniformFormatDraftDeadline : Date := ⟨2024, 12, 1⟩

/-- Art. 15(1): the plan covers the period up to 2050. -/
def planHorizonYear : Nat := 2050

/-- Art. 15(2): a strategic overview suffices for the period from 1 July 2032 until the 2032
    review, and after that review for the period from 1 July 2042 until the 2042 revision. -/
def strategicOverviewSuffices (revisedIn2032 : Bool) (periodStart : Date) : Bool :=
  if revisedIn2032 then (⟨2042, 7, 1⟩ : Date) ≤ periodStart
  else (⟨2032, 7, 1⟩ : Date) ≤ periodStart

/-- Art. 15(3): the elements (a) to (x) of the national restoration plan. -/
inductive Element where
  | a | b | c | d | e | f | g | h | i | j | k | l | m | n | o | p | q | r | s | t | u | v | w | x
  deriving DecidableEq, Repr

/-- Art. 15(3): all elements. -/
def Element.all : List Element :=
  [.a, .b, .c, .d, .e, .f, .g, .h, .i, .j, .k, .l, .m, .n, .o, .p, .q, .r, .s, .t, .u, .v, .w, .x]

/-- Art. 15(3): the facts that make conditional elements required. -/
structure PlanFacts where
  /-- Point (b): derogation of Art. 4(5) or 5(3) applied. -/
  lowerReestablishment : Bool
  /-- Point (e): derogation of Art. 4(2) applied. -/
  art4_2Applied : Bool
  /-- Point (g): Art. 4(13) applied. -/
  art4_13Applied : Bool
  /-- Point (k): reduced rewetting under Art. 11(4). -/
  reducedRewetting : Bool
  /-- Point (o): the Member State has outermost regions. -/
  outermostRegions : Bool
  /-- Point (x): the final plan after Commission observations (Art. 17(5)). -/
  finalAfterObservations : Bool
  deriving DecidableEq, Repr

/-- Art. 15(3): whether an element must be included. -/
def Element.required (f : PlanFacts) : Element → Bool
  | .b => f.lowerReestablishment
  | .e => f.art4_2Applied
  | .g => f.art4_13Applied
  | .k => f.reducedRewetting
  | .o => f.outermostRegions
  | .x => f.finalAfterObservations
  | _ => true

/-- Art. 15(3): the plan contains every required element. -/
def planComplete (f : PlanFacts) (included : List Element) : Bool :=
  Element.all.all (fun el => !el.required f || included.contains el)

/-- Art. 15(3): there are 24 elements, 18 of them always required. -/
theorem elements_count :
    Element.all.length = 24 ∧
    (Element.all.filter (Element.required ⟨false, false, false, false, false, false⟩)).length
      = 18 := by
  decide

/-- Art. 16: the draft plan is submitted by 1 September 2026. -/
def draftDeadline : Date := ⟨2026, 9, 1⟩

/-- Art. 17(1) and (4): the Commission assesses the draft and may address observations within
    six months of receipt (Reg. 1182/71 for the computation). -/
def assessmentDeadline (hol : List Date) (receipt : Date) : Date :=
  periodEndDate hol receipt (.months 6)

/-- Art. 17(6): the final plan is published and submitted within six months of the receipt of
    the observations; without observations no deadline is set (`none`). -/
def finalPlanDeadline (hol : List Date) (observations : Option Date) : Option Date :=
  observations.map (fun d => periodEndDate hol d (.months 6))

/-- Art. 17(6): the final plan deadline falls on or after the receipt of the observations. -/
theorem finalPlan_after_observations (hol : List Date) (d : Date) (hd : d.Valid) :
    d.toDays ≤ periodEnd hol d (.months 6) :=
  Nat.le_trans (Date.toDays_le_addMonths hd 6) (lastDay_le_periodEnd hol d (.months 6))

/-- Art. 18(3): joint recommendations under the CFP at the latest 18 months before the Art. 5
    deadline, anchored on 31 December of the milestone year. -/
def jointRecommendationDeadline (m : Milestone) : Date := ⟨m.year - 1, 6, 30⟩

/-- Art. 19(1): the k-th review deadline: 30 June 2032, 30 June 2042, then every ten years. -/
def reviewDeadline : Nat → Date
  | 0 => ⟨2032, 6, 30⟩
  | k + 1 => ⟨2042 + 10 * k, 6, 30⟩

/-- Art. 19(3): the revised plan is due within six months of the Commission request, or twelve
    months if the Commission extends the deadline by six months. -/
def revisedPlanDeadline (hol : List Date) (request : Date) (extended : Bool) : Date :=
  periodEndDate hol request (.months (if extended then 12 else 6))

/-- Art. 19(3): the revised plan deadline falls on or after the receipt of the request. -/
theorem revisedPlan_after_request (hol : List Date) (request : Date) (hr : request.Valid)
    (extended : Bool) :
    request.toDays ≤ periodEnd hol request (.months (if extended then 12 else 6)) :=
  Nat.le_trans (Date.toDays_le_addMonths hr (if extended then 12 else 6))
    (lastDay_le_periodEnd hol request (.months (if extended then 12 else 6)))

/-! ## Arts. 20 and 21: monitoring and reporting -/

/-- Art. 20(1): the monitoring items, with point (c) and (f) split by indicator frequency. -/
inductive MonitoringItem where
  /-- (a) condition of habitat types and quality of habitats of species under measures. -/
  | a
  /-- (b) urban green space and urban tree canopy cover. -/
  | b
  /-- (c) grassland butterfly index. -/
  | cButterfly
  /-- (c) cropland organic carbon and high-diversity landscape features. -/
  | cOther
  /-- (d) common farmland bird species. -/
  | d
  /-- (e) common forest bird index. -/
  | e
  /-- (f) the forest indicators of Art. 12(3). -/
  | f
  /-- (g) pollinator species. -/
  | g
  /-- (h) area and condition of Annex I and II habitat types. -/
  | h
  /-- (i) area and quality of habitats of species. -/
  | i
  /-- (j) significant deterioration and compensatory measures under Art. 4(13). -/
  | j
  deriving DecidableEq, Repr

/-- Art. 20(6): the maximum interval (years) between two rounds of monitoring: every year for
    the butterfly, farmland bird, forest bird and pollinator indices, every three years for
    (j), at least every six years otherwise. -/
def monitoringIntervalYears : MonitoringItem → Nat
  | .cButterfly | .d | .e | .g => 1
  | .j => 3
  | .a | .b | .cOther | .f | .h | .i => 6

/-- Art. 20(3): monitoring of points (b) to (f) starts on 18 August 2024; the other items start
    on events (Art. 20(2), (4), (5)) or follow the Habitats Directive cycle (`none`). -/
def monitoringFixedStart : MonitoringItem → Option Date
  | .b | .cButterfly | .cOther | .d | .e | .f => some ⟨2024, 8, 18⟩
  | _ => none

/-- Art. 20(10): the guiding framework for satisfactory levels by 31 December 2028. -/
def guidingFrameworkDeadline : Date := ⟨2028, 12, 31⟩

/-- Art. 21(1): the k-th three-yearly Member State report: 30 June 2028, then at least every
    three years. -/
def report21_1 (k : Nat) : Date := ⟨2028 + 3 * k, 6, 30⟩

/-- Art. 21(2): the k-th six-yearly Member State report: 30 June 2031, then at least every six
    years. -/
def report21_2 (k : Nat) : Date := ⟨2031 + 6 * k, 6, 30⟩

/-- Art. 21(4): the k-th EEA technical overview: 31 December 2028, then every three years. -/
def eeaOverview (k : Nat) : Date := ⟨2028 + 3 * k, 12, 31⟩

/-- Art. 21(5): the k-th EEA Union-wide report: 30 June 2032, then every six years. -/
def eeaUnionReport (k : Nat) : Date := ⟨2032 + 6 * k, 6, 30⟩

/-- Art. 21(6): the k-th Commission report to Parliament and Council: from 19 August 2029,
    every six years. -/
def commissionReport (k : Nat) : Date := ⟨2029 + 6 * k, 8, 19⟩

/-- Art. 21(7): the Commission funding report by 19 August 2025. -/
def fundingReportDeadline : Date := ⟨2025, 8, 19⟩

/-- Art. 21(5): the EEA Union-wide report follows the first six-yearly Member State report
    (Art. 21(2)) by one year. -/
theorem eea_after_member_states (k : Nat) :
    (eeaUnionReport k).year = (report21_2 k).year + 1 := by
  simp [eeaUnionReport, report21_2]; omega

/-! ## Art. 23: delegation -/

/-- Art. 23(2): the delegation runs for five years from 18 August 2024. -/
def delegationEnd : Date := ⟨2029, 8, 18⟩

/-- Art. 23(2): the end of the first five-year period is sixty months after entry into force. -/
theorem delegationEnd_eq : entryIntoForce.addMonths 60 = delegationEnd := by
  rw [entryIntoForce_eq]; decide

/-- Art. 23(2): the Commission report is due nine months before the end of the period. -/
def delegationReportDeadline : Date := ⟨2028, 11, 18⟩

/-- Art. 23(2): opposition to tacit extension at the latest three months before the end. -/
def extensionOppositionDeadline : Date := ⟨2029, 5, 18⟩

/-- Art. 23(6): the objection period in months, two, extended by two at the initiative of the
    Parliament or the Council. -/
def objectionPeriodMonths (extended : Bool) : Nat := if extended then 4 else 2

/-! ## Art. 26: evaluation -/

/-- Art. 26(1): the Commission evaluates the application of the Regulation by
    31 December 2033. -/
def evaluationDeadline : Date := ⟨2033, 12, 31⟩

/-! ## Art. 27: temporary suspension (emergency brake) -/

/-- Art. 27(1): the conditions on the triggering event. -/
structure Emergency where
  unforeseeable : Bool
  exceptional : Bool
  unprovoked : Bool
  outsideUnionControl : Bool
  /-- Severe Union-wide consequences for the availability of land required to secure
      sufficient agricultural production for Union food consumption. -/
  severeLandConsequences : Bool
  deriving DecidableEq, Repr

/-- Art. 27(1): all five conditions are cumulative. -/
def Emergency.triggers (e : Emergency) : Bool :=
  e.unforeseeable && e.exceptional && e.unprovoked && e.outsideUnionControl &&
    e.severeLandConsequences

/-- Art. 27(1): only provisions of Art. 11 may be suspended. -/
def suspendableArticle (article : Nat) : Bool := article == 11

/-- Art. 27(2): an implementing act remains in force for at most 12 months. -/
def maxSuspensionMonths : Nat := 12

/-- Art. 27(1) and (2): a suspension by implementing act is lawful if the event triggers it, it
    concerns Art. 11 and it lasts at most 12 months. -/
def suspensionLawful (e : Emergency) (article months : Nat) : Bool :=
  e.triggers && suspendableArticle article && months ≤ maxSuspensionMonths

/-- Art. 27(1): no suspension of the habitat targets of Art. 4, whatever the emergency. -/
theorem art4_never_suspended (e : Emergency) (months : Nat) :
    suspensionLawful e 4 months = false := by
  simp [suspensionLawful, suspendableArticle]

/-- Art. 27(3): the Commission informs Parliament and Council within two working days of
    adoption (Reg. 1182/71, Art. 3(4)); the day number by which this must happen. -/
def informDeadline (hol : List Date) (adoption : Date) : Nat :=
  secondWorkingDay hol adoption

/-- Art. 27(3): the information deadline is at least two days after adoption. -/
theorem informDeadline_after (hol : List Date) (adoption : Date) :
    adoption.toDays + 2 ≤ informDeadline hol adoption := by
  unfold informDeadline secondWorkingDay
  have h1 := le_nextWorkingDay hol (adoption.toDays + 1)
  have h2 := le_nextWorkingDay hol (nextWorkingDay hol (adoption.toDays + 1) + 1)
  omega

/-! ## Deadlines in order -/

/-- Arts. 4(13), 10(2), 15(7), 16, 19(1), 21(1) and 26(1): the main deadlines are in
    chronological order. -/
theorem deadlines_in_order :
    landscapeGuidanceDeadline < uniformFormatDraftDeadline ∧
    uniformFormatDraftDeadline < art4_13NotificationDeadline ∧
    art4_13NotificationDeadline < pollinatorMethodDeadline ∧
    pollinatorMethodDeadline < draftDeadline ∧
    draftDeadline < report21_1 0 ∧
    report21_1 0 < guidingFrameworkDeadline ∧
    guidingFrameworkDeadline < art8_1Deadline ∧
    art8_1Deadline < reviewDeadline 0 ∧
    reviewDeadline 0 < evaluationDeadline ∧
    evaluationDeadline < reviewDeadline 1 := by
  decide

end EuLaw.Environment.NatureRestoration
