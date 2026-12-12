import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Food.FoodInformation

/-!
# Spirit drinks, Regulation (EU) 2019/787

Regulation (EU) 2019/787 of the European Parliament and of the Council of 17 April 2019 on the
definition, description, presentation and labelling of spirit drinks, the use of the names of
spirit drinks in the presentation and labelling of other foodstuffs, the protection of
geographical indications for spirit drinks, the use of ethyl alcohol and distillates of
agricultural origin in alcoholic beverages, and repealing Regulation (EC) No 110/2008 (OJ L 130,
17.5.2019, p. 1), ELI <http://data.europa.eu/eli/reg/2019/787/oj>.

Version used: consolidated version 02019R0787-20240513, retrieved from CELLAR. It includes the
six amending acts recorded by CELLAR: Delegated Regulations 2021/1096 (M1, Art. 10(6)(f),
Art. 13(3a)), 2021/1334 (M2, Art. 12(4)), 2021/1335 (M3, Art. 11(2)), 2021/1465 (M4,
Art. 3(3)(c), Art. 12(3a)), 2022/1303 (M5, Art. 4(23)) and Regulation (EU) 2024/1143 (M6), plus
corrigendum C1 (OJ L 316I, 6.12.2019). No amending act postdates that version. Regulation
2024/1143 deleted Art. 3(6) and (7), Art. 16, Art. 21, Arts. 24 to 33, Art. 34(1) to (3),
Arts. 35, 36 and 38 to 40, and inserted categories 9a (potato spirit), 13a (bread spirit) and 13b
(birch and maple sap spirit) in Annex I. The registration and protection of geographical
indications for spirit drinks are now governed by Regulation 2024/1143, which is not modelled
here; only the remaining Arts. 22, 23, 34(4) and 37 of Chapter III are. Pending proposals were
not checked against their text; none is modelled.

Case law read in this run (the only judgment CELLAR links to the act): judgment of 13 November
2025, C-563/24, operative part 1: Art. 10(7) prohibits the name 'non-alcoholic gin' for a
non-alcoholic beverage that does not meet points 20(a) and (b) of Annex I (paras. 105 and 107:
the qualifier 'non-alcoholic' is irrelevant; para. 101: the exceptions of Arts. 11, 12 and
13(2) to (4) apply solely to products containing alcohol); operative part 2: no factor affects
the validity of Art. 10(7) under Art. 16 of the Charter.

## Checked figures and rules
* Art. 1(2), (3): products placed on the Union market (Union or third-country origin) and Union
  products for export; Chapter III also for goods not released for free circulation.
* Art. 2: spirit drink: human consumption, organoleptic qualities, at least 15 % vol. (except
  category 39), permitted production method, not CN 2203 to 2207, water of Directive 98/83 and
  2009/54 quality with the minimum still met after dilution.
* Art. 3(9) to (12): to mix (a spirit drink of a category or GI with spirit drinks of another
  category, distillates or ethyl alcohol of agricultural origin), to blend (spirit drinks of the
  same category with minor differences only).
* Art. 4(23): alcoholic strength by volume, pure alcohol at 20 °C over total volume.
* Art. 5: ethyl alcohol of agricultural origin: at least 96,0 % vol.; residues per hl of
  100 % vol. alcohol: ethyl acetate 1,3 g, acetaldehyde 0,5 g, higher alcohols 0,5 g,
  methanol 30 g, furfural 0,5 g.
* Art. 6: only agricultural alcohol; dilution of colours and flavourings only with ethyl alcohol
  or distillates of agricultural origin or spirit drinks of categories 1 to 14.
* Art. 7(2): categories 1 to 14: no added alcohol, no flavouring, colour only caramel,
  sweetening only to round off, adjuncts only decorative raw material. Art. 7(3): categories 15
  to 44 may do all of this.
* Art. 10(1) to (4): legal name of the category met (one or more), otherwise 'spirit drink'.
  Art. 10(5)(a): GI supplementing or replacing the legal name, with terms permitted by the
  specification. Art. 10(5)(b): compound term with 'liqueur' or 'cream' replacing the legal
  name only for category 33. Art. 10(6)(d) to (f): 'blend', 'mixture', 'dry' (not category 2, not sweetened,
  category 33 derogation; categories 20 to 22 have their own 0,1 g/l rule). Art. 10(7): no legal
  name or GI for a beverage not meeting the category, even with 'like', 'type', 'style', 'made',
  'flavour' or similar; flavourings may refer to legal names with 'flavour', never to GIs.
* Art. 11(1) to (3): compound terms: all alcohol from the named spirit drink, no dilution below
  the minimum by water alone, no 'alcohol', 'spirit', 'drink', 'spirit drink', 'water'; uniform
  characters, not interrupted, font no larger than the name of the beverage, legal name in the
  same visual field for spirit drinks unless replaced under Art. 10(5)(b).
* Art. 12(1) to (4): allusions on foodstuffs, on other alcoholic beverages (proportions shown),
  on spirit drinks of categories 33 to 40 (no 'cream'), on other spirit drinks (sole alcoholic
  base, or cask finish with font no larger than the legal name); not on the name's line, at most
  half the font of the name and of any compound term, legal name in the same visual field.
* Art. 13(1): raw materials named only if the alcohol comes exclusively from them. Art. 13(3),
  (3a), (4): lists of alcoholic ingredients for mixtures and blends (same field, uniform, at most
  half the legal name's font, percentages in descending order, accompanying term). Art. 13(6):
  age only for the youngest component and under revenue supervision. Art. 13(7): legal name and
  age in the electronic administrative document.
* Art. 14: place of provenance where the character-giving stage took place; Art. 14(2): no
  origin of the primary ingredient under Regulation 1169/2011.
* Art. 15: italic terms and GIs not translated, except Union exports with the original visible.
* Art. 17: no lead-based capsules or foil.
* Art. 18: Union reference methods, then (a) to (c), then (d).
* Art. 22(1), (1a), (2), Art. 23: product specification contents; technical files submitted
  before 8 June 2019 deemed specifications. Art. 37: GIs of Annex III to Regulation 110/2008
  automatically protected.
* Art. 45: stricter national rules only for own production; no restriction of compliant
  products from elsewhere.
* Art. 46(2) to (4), (8): delegations of 7 (Arts. 8, 19), 5 (Arts. 33, 41) and 6 (Art. 50)
  years from 24 May 2019; objection period of two months, extendable by two.
* Art. 48: single distilled shochu, pot still, bottled in Japan: 720 ml and 1 800 ml.
* Art. 49(1): Regulation 110/2008 repealed from 25 May 2021, its Chapter III from 8 June 2019.
  Art. 50(1), (2): stocks produced before 25 May 2021 (GI labelling: labelled before 8 June 2019).
  Art. 50(3): delegated power until 25 May 2025.
* Art. 51: entry into force on the seventh day after publication (24 May 2019); application
  from 25 May 2021; listed provisions (Chapter III, Arts. 46, 47...) from 8 June 2019.
* Annex I: the minimum alcoholic strength of all 47 categories (1 to 44, 9a, 13a, 13b), the
  maximum of category 41 (47 %), the sweetening ceilings of categories 1 to 17, 22, 32, 41 and
  43, the sweetening floors of categories 32 to 40, the strict ceilings of categories 26 and 31,
  the methanol limits for vodka (10 g/hl) and London gin (5 g/hl), 'crème de cassis' (more than
  400 g/l).

## Assumptions
* Alcoholic strength in tenths of a percent by volume (as `FoodInformation.Food.alcoholTenths`);
  sweetening in mg per litre expressed as invert sugar; residues in tenths of a gram per hl of
  100 % vol. alcohol; font sizes in any common unit.
* The qualitative requirements of each Annex I category (raw material, method, flavouring,
  colouring) are a Boolean input (`productionRulesMet`); strength and sweetening are computed.
* Korn (excepted from the 35 % of category 3) is a GI whose own minimum is not modelled.
* Categories 34 to 40 are liqueurs; where a category gives no sugar floor of its own (sloe gin),
  the category 33 floor applies.
* Art. 10(6)(f): for categories 20 to 22 'dry' is allowed up to 0,1 g/l, otherwise no
  sweetening at all.
* Art. 3(9): an uncategorised spirit drink combined with another uncategorised one is not
  treated as a mixture.
* Art. 13(6): an age statement 'refers to the youngest component' when it does not exceed that
  component's age.
* Art. 10(7) with C-563/24, para. 101: the exceptions of Arts. 11, 12 and 13(2) to (4) are only
  open to beverages containing alcohol (strength above zero).
-/

namespace EuLaw.Food.SpiritDrinks

open EuLaw.Time

/-! ## Dates -/

/-- Art. 51(1): published in OJ L 130 of 17 May 2019. -/
def published : Date := ⟨2019, 5, 17⟩

/-- Art. 51(1): entry into force on the seventh day following publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 7))

/-- Art. 51(1): the Regulation entered into force on 24 May 2019 (also the start of the
    delegations of Art. 46). -/
theorem inForce_eq : inForce = ⟨2019, 5, 24⟩ := by decide

/-- Art. 51(1), second subparagraph: general date of application. -/
def application : Date := ⟨2021, 5, 25⟩

/-- Art. 51(2): date of application of Chapter III and the other listed provisions. -/
def earlyApplication : Date := ⟨2019, 6, 8⟩

/-- Art. 51(1), (2): the provisions applying from 25 May 2021 and those applying from
    8 June 2019. -/
inductive Provision where
  /-- Art. 51(1): the bulk of the Regulation. -/
  | general
  /-- Art. 51(2): Art. 14(2), Arts. 22 and 23, Chapter III, Arts. 46 and 47, Art. 50(1), (4),
      (6), points 39(d) and 40(d) of Annex I. -/
  | early
  deriving DecidableEq, Repr

/-- Art. 51(1), (2): whether a provision applies on a date. -/
def applies (p : Provision) (d : Date) : Bool :=
  match p with
  | .general => decide (application ≤ d)
  | .early => decide (earlyApplication ≤ d)

/-- Art. 51: once a provision applies, it keeps applying. -/
theorem applies_mono (p : Provision) {d e : Date} (h : d ≤ e) (hp : applies p d = true) :
    applies p e = true := by
  cases p <;> simp only [applies, decide_eq_true_eq] at hp ⊢ <;> exact Nat.le_trans hp h

/-- Art. 51: the early provisions apply before the general ones, and after entry into force. -/
theorem dates_in_order : inForce < earlyApplication ∧ earlyApplication < application := by
  decide

/-- Art. 49(1): the regime governing a matter on a date. -/
inductive Regime where
  /-- Regulation (EC) No 110/2008. -/
  | reg110_2008
  /-- This Regulation. -/
  | reg2019_787
  deriving DecidableEq, Repr

/-- Art. 49(1): Regulation 110/2008 is repealed from 25 May 2021, its Chapter III
    (geographical indications) from 8 June 2019. -/
def regime (p : Provision) (d : Date) : Regime :=
  if applies p d then .reg2019_787 else .reg110_2008

/-- Art. 50(1): a product not meeting this Regulation may still be placed on the market until
    stocks are exhausted if it meets Regulation 110/2008 and was produced before 25 May 2021. -/
def mayBePlacedOnMarket (meets2019 meets110 : Bool) (produced : Date) : Bool :=
  meets2019 || (meets110 && decide (produced < application))

/-- Art. 50(2): GI labelling complying with Arts. 16 and 23 of Regulation 110/2008 and applied
    before 8 June 2019 may be used until stocks are exhausted. -/
def giLabellingGrandfathered (compliesWith110 : Bool) (labelled : Date) : Bool :=
  compliesWith110 && decide (labelled < earlyApplication)

/-- Art. 50(1): a product produced on or after 25 May 2021 must meet this Regulation. -/
theorem late_production_must_comply (m110 : Bool) {p : Date} (h : application ≤ p) :
    mayBePlacedOnMarket false m110 p = false := by
  have : ¬ p < application := fun hlt => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)
  simp [mayBePlacedOnMarket, this]

/-- Art. 46(2) to (4): the empowerments to adopt delegated acts. -/
inductive Delegation where
  /-- Arts. 8 and 19: seven years, tacitly extended. -/
  | arts8and19
  /-- Arts. 33 and 41: five years, tacitly extended. -/
  | arts33and41
  /-- Art. 50: six years, not extended. -/
  | art50
  deriving DecidableEq, Repr

/-- Art. 46(2) to (4): length of the first period, in years. -/
def Delegation.years : Delegation → Nat
  | .arts8and19 => 7
  | .arts33and41 => 5
  | .art50 => 6

/-- Art. 46(2), (3): tacit extension for periods of identical duration (not for Art. 50). -/
def Delegation.tacitlyExtended : Delegation → Bool
  | .art50 => false
  | _ => true

/-- Art. 46(2) to (4): the first period ends this many years after 24 May 2019. -/
def Delegation.firstPeriodEnd (g : Delegation) : Date :=
  inForce.addMonths (12 * g.years)

/-- Art. 46(2), (3): the Commission reports nine months before the end of the period. -/
def Delegation.reportDue (g : Delegation) : Date :=
  inForce.addMonths (12 * g.years - 9)

/-- Art. 46(8): end of the objection period after notification of a delegated act (two months,
    extended by two months at the initiative of Parliament or Council). -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 50(3): the power to amend Arts. 3, 10 to 13 runs until 25 May 2025. -/
def art50_3PowerEnd : Date := ⟨2025, 5, 25⟩

/-! ## Art. 1: scope -/

/-- Art. 1(2), (3): the Regulation covers products placed on the Union market (Union or
    third-country production) and Union production for export; for geographical indications,
    Chapter III also covers goods entering the customs territory without release for free
    circulation. -/
def inScope (placedOnUnionMarket producedInUnionForExport enteringWithoutRelease
    giProvision : Bool) : Bool :=
  placedOnUnionMarket || producedInUnionForExport || (giProvision && enteringWithoutRelease)

/-- Art. 1(3): goods in transit are reached only by the GI chapter. -/
theorem transit_only_gi : inScope false false true false = false ∧
    inScope false false true true = true := ⟨rfl, rfl⟩

/-! ## Annex I: categories -/

/-- Annex I: the categories of spirit drinks, numbered as in the Annex. -/
inductive Category where
  /-- 1. Rum. -/
  | rum
  /-- 2. Whisky or whiskey. -/
  | whisky
  /-- 3. Grain spirit. -/
  | grainSpirit
  /-- 4. Wine spirit. -/
  | wineSpirit
  /-- 5. Brandy or Weinbrand. -/
  | brandy
  /-- 6. Grape marc spirit or grape marc. -/
  | grapeMarc
  /-- 7. Fruit marc spirit. -/
  | fruitMarc
  /-- 8. Raisin spirit or raisin brandy. -/
  | raisinSpirit
  /-- 9. Fruit spirit. -/
  | fruitSpirit
  /-- 9a. Potato spirit (inserted by Regulation 2024/1143). -/
  | potatoSpirit
  /-- 10. Cider spirit, perry spirit, cider and perry spirit. -/
  | ciderSpirit
  /-- 11. Honey spirit. -/
  | honeySpirit
  /-- 12. Hefebrand or lees spirit. -/
  | hefebrand
  /-- 13. Beer spirit. -/
  | beerSpirit
  /-- 13a. Bread spirit (inserted by Regulation 2024/1143). -/
  | breadSpirit
  /-- 13b. Birch sap spirit, maple sap spirit (inserted by Regulation 2024/1143). -/
  | sapSpirit
  /-- 14. Topinambur or Jerusalem artichoke spirit. -/
  | topinambur
  /-- 15. Vodka. -/
  | vodka
  /-- 16. Spirit obtained by maceration and distillation. -/
  | macerationSpirit
  /-- 17. Geist. -/
  | geist
  /-- 18. Gentian. -/
  | gentian
  /-- 19. Juniper-flavoured spirit drink. -/
  | juniper
  /-- 20. Gin. -/
  | gin
  /-- 21. Distilled gin. -/
  | distilledGin
  /-- 22. London gin. -/
  | londonGin
  /-- 23. Caraway-flavoured spirit drink or Kümmel. -/
  | kuemmel
  /-- 24. Akvavit or aquavit. -/
  | akvavit
  /-- 25. Aniseed-flavoured spirit drink. -/
  | aniseed
  /-- 26. Pastis. -/
  | pastis
  /-- 27. Pastis de Marseille. -/
  | pastisDeMarseille
  /-- 28. Anis or janeževec. -/
  | anis
  /-- 29. Distilled anis. -/
  | distilledAnis
  /-- 30. Bitter-tasting spirit drink or bitter. -/
  | bitter
  /-- 31. Flavoured vodka. -/
  | flavouredVodka
  /-- 32. Sloe-aromatised spirit drink or pacharán. -/
  | sloeSpirit
  /-- 33. Liqueur. -/
  | liqueur
  /-- 34. Crème de (fruit or other raw material). -/
  | cremeDe
  /-- 35. Sloe gin. -/
  | sloeGin
  /-- 36. Sambuca. -/
  | sambuca
  /-- 37. Maraschino, marrasquino or maraskino. -/
  | maraschino
  /-- 38. Nocino or orehovec. -/
  | nocino
  /-- 39. Egg liqueur or advocaat or avocat or advokat. -/
  | eggLiqueur
  /-- 40. Liqueur with egg. -/
  | liqueurWithEgg
  /-- 41. Mistrà. -/
  | mistra
  /-- 42. Väkevä glögi or spritglögg. -/
  | glogi
  /-- 43. Berenburg or Beerenburg. -/
  | berenburg
  /-- 44. Honey nectar or mead nectar. -/
  | honeyNectar
  deriving DecidableEq, Repr

/-- Annex I: all categories, in the order of the Annex. -/
def allCategories : List Category :=
  [.rum, .whisky, .grainSpirit, .wineSpirit, .brandy, .grapeMarc, .fruitMarc, .raisinSpirit,
   .fruitSpirit, .potatoSpirit, .ciderSpirit, .honeySpirit, .hefebrand, .beerSpirit,
   .breadSpirit, .sapSpirit, .topinambur, .vodka, .macerationSpirit, .geist, .gentian, .juniper,
   .gin, .distilledGin, .londonGin, .kuemmel, .akvavit, .aniseed, .pastis, .pastisDeMarseille,
   .anis, .distilledAnis, .bitter, .flavouredVodka, .sloeSpirit, .liqueur, .cremeDe, .sloeGin,
   .sambuca, .maraschino, .nocino, .eggLiqueur, .liqueurWithEgg, .mistra, .glogi, .berenburg,
   .honeyNectar]

/-- Annex I: 44 numbered categories plus 9a, 13a and 13b. -/
theorem allCategories_length : allCategories.length = 47 := rfl

/-- Annex I: the list is complete. -/
theorem allCategories_complete (c : Category) : c ∈ allCategories := by
  cases c <;> simp [allCategories]

/-- Annex I: the number of the category (9a, 13a, 13b carry the number they follow, which is
    what the ranges of Arts. 3(3), 6(2), 7(2), (3) and 12(3) need). -/
def Category.num : Category → Nat
  | .rum => 1 | .whisky => 2 | .grainSpirit => 3 | .wineSpirit => 4 | .brandy => 5
  | .grapeMarc => 6 | .fruitMarc => 7 | .raisinSpirit => 8 | .fruitSpirit => 9
  | .potatoSpirit => 9 | .ciderSpirit => 10 | .honeySpirit => 11 | .hefebrand => 12
  | .beerSpirit => 13 | .breadSpirit => 13 | .sapSpirit => 13 | .topinambur => 14
  | .vodka => 15 | .macerationSpirit => 16 | .geist => 17 | .gentian => 18 | .juniper => 19
  | .gin => 20 | .distilledGin => 21 | .londonGin => 22 | .kuemmel => 23 | .akvavit => 24
  | .aniseed => 25 | .pastis => 26 | .pastisDeMarseille => 27 | .anis => 28
  | .distilledAnis => 29 | .bitter => 30 | .flavouredVodka => 31 | .sloeSpirit => 32
  | .liqueur => 33 | .cremeDe => 34 | .sloeGin => 35 | .sambuca => 36 | .maraschino => 37
  | .nocino => 38 | .eggLiqueur => 39 | .liqueurWithEgg => 40 | .mistra => 41 | .glogi => 42
  | .berenburg => 43 | .honeyNectar => 44

/-- Art. 7(2), Art. 6(2): categories 1 to 14 (distilled from the raw material only). -/
def Category.firstGroup (c : Category) : Bool := decide (c.num ≤ 14)

/-- Art. 3(3)(b), Art. 12(3): categories 33 to 40 (liqueurs). -/
def Category.liqueurGroup (c : Category) : Bool := decide (33 ≤ c.num ∧ c.num ≤ 40)

/-- Annex I, point (b) of each category: minimum alcoholic strength by volume, in tenths of a
    percent. -/
def minStrength : Category → Nat
  | .rum => 375 | .whisky => 400 | .grainSpirit => 350 | .wineSpirit => 375 | .brandy => 360
  | .grapeMarc => 375 | .fruitMarc => 375 | .raisinSpirit => 375 | .fruitSpirit => 375
  | .potatoSpirit => 380 | .ciderSpirit => 375 | .honeySpirit => 350 | .hefebrand => 380
  | .beerSpirit => 380 | .breadSpirit => 380 | .sapSpirit => 380 | .topinambur => 380
  | .vodka => 375 | .macerationSpirit => 375 | .geist => 375 | .gentian => 375 | .juniper => 300
  | .gin => 375 | .distilledGin => 375 | .londonGin => 375 | .kuemmel => 300 | .akvavit => 375
  | .aniseed => 150 | .pastis => 400 | .pastisDeMarseille => 450 | .anis => 350
  | .distilledAnis => 350 | .bitter => 150 | .flavouredVodka => 375 | .sloeSpirit => 250
  | .liqueur => 150 | .cremeDe => 150 | .sloeGin => 250 | .sambuca => 380 | .maraschino => 240
  | .nocino => 300 | .eggLiqueur => 140 | .liqueurWithEgg => 150 | .mistra => 400
  | .glogi => 150 | .berenburg => 300 | .honeyNectar => 220

/-- Annex I, category 41(b): the only maximum strength (mistrà, 47 %). -/
def maxStrength : Category → Option Nat
  | .mistra => some 470
  | _ => none

/-- Art. 2(c): every category except 39 respects the general 15 % floor. -/
theorem minStrength_ge_art2 (c : Category) (h : c ≠ .eggLiqueur) : 150 ≤ minStrength c := by
  cases c <;> simp_all [minStrength]

/-- Annex I: no category is below 14 % (category 39). -/
theorem minStrength_ge_140 (c : Category) : 140 ≤ minStrength c := by
  cases c <;> simp [minStrength]

/-- Annex I, category 33(a)(i): the kind of liqueur determining its sugar floor. -/
inductive LiqueurKind where
  /-- Cherry or sour cherry liqueur whose alcohol is exclusively cherry spirit: 70 g/l. -/
  | cherry
  /-- Flavoured exclusively with gentian or a similar plant or wormwood: 80 g/l. -/
  | gentianOrWormwood
  /-- All other cases: 100 g/l. -/
  | other
  deriving DecidableEq, Repr

/-- Annex I, category 33(a)(i): minimum sweetening of a liqueur, mg per litre as invert
    sugar. -/
def liqueurFloor : LiqueurKind → Nat
  | .cherry => 70000
  | .gentianOrWormwood => 80000
  | .other => 100000

/-- Annex I: inclusive sweetening ceilings, mg per litre as invert sugar (categories 1 to 17,
    22(a)(v), 32(c), 41(a)(iii) not sweetened, 43(a)(v)). -/
def sweeteningCap : Category → Option Nat
  | .rum => some 20000 | .whisky => some 0 | .grainSpirit => some 10000
  | .wineSpirit => some 20000 | .brandy => some 35000 | .grapeMarc => some 20000
  | .fruitMarc => some 20000 | .raisinSpirit => some 20000 | .fruitSpirit => some 18000
  | .potatoSpirit => some 10000 | .ciderSpirit => some 15000 | .honeySpirit => some 20000
  | .hefebrand => some 20000 | .beerSpirit => some 20000 | .breadSpirit => some 20000
  | .sapSpirit => some 20000 | .topinambur => some 20000 | .vodka => some 8000
  | .macerationSpirit => some 18000 | .geist => some 10000 | .londonGin => some 100
  | .sloeSpirit => some 250000 | .mistra => some 0 | .berenburg => some 20000
  | _ => none

/-- Annex I: sweetening floors, mg per litre as invert sugar (categories 32 to 40; sloe gin is a
    liqueur and takes the category 33 floor). -/
def sweeteningFloor (k : LiqueurKind) : Category → Nat
  | .sloeSpirit => 80000
  | .liqueur => liqueurFloor k
  | .sloeGin => liqueurFloor k
  | .cremeDe => 250000
  | .sambuca => 350000
  | .maraschino => 250000
  | .nocino => 100000
  | .eggLiqueur => 150000
  | .liqueurWithEgg => 150000
  | _ => 0

/-- Annex I, categories 26 and 31(c): strict ceiling of 'less than 100 grams'. -/
def strictlyBelow100g : Category → Bool
  | .pastis => true
  | .flavouredVodka => true
  | _ => false

/-- Annex I: whether a sweetening content (mg per litre) is allowed for a category. -/
def sweeteningOk (c : Category) (k : LiqueurKind) (s : Nat) : Bool :=
  decide (sweeteningFloor k c ≤ s) &&
  (match sweeteningCap c with
   | some m => decide (s ≤ m)
   | none => true) &&
  (!strictlyBelow100g c || decide (s < 100000))

/-- Art. 7(2)(e): every category 1 to 14 has a sweetening ceiling. -/
theorem firstGroup_capped (c : Category) (h : c.firstGroup = true) :
    (sweeteningCap c).isSome = true := by
  cases c <;> simp_all [Category.firstGroup, Category.num, sweeteningCap]

/-- Annex I, category 2(d): whisky may not be sweetened at all. -/
theorem whisky_unsweetened (k : LiqueurKind) (s : Nat) (h : sweeteningOk .whisky k s = true) :
    s = 0 := by
  simp [sweeteningOk, sweeteningCap, sweeteningFloor, strictlyBelow100g] at h
  exact h

/-- Annex I, category 34(g): 'crème de cassis' only for blackcurrant liqueurs with more than
    400 g/l of sweetening products. -/
def cremeDeCassisOk (blackcurrants : Bool) (s : Nat) : Bool :=
  blackcurrants && decide (400000 < s)

/-! ## Art. 2: definition of spirit drink -/

/-- Art. 2(e): CN headings excluded (beer, wine, other fermented beverages, undenatured ethyl
    alcohol of 80 % vol. or more). -/
def excludedCN (heading : Nat) : Bool := [2203, 2204, 2205, 2206, 2207].contains heading

/-- Arts. 2 and 4(23): an alcoholic beverage as produced. -/
structure Beverage where
  /-- Art. 2(a). -/
  humanConsumption : Bool := true
  /-- Art. 2(b). -/
  organoleptic : Bool := true
  /-- Art. 4(23): alcoholic strength by volume, in tenths of a percent. -/
  strength : Nat
  /-- Art. 2(d): produced by one of the permitted methods. -/
  permittedMethod : Bool := true
  /-- Art. 2(e): four-digit CN heading. -/
  cnHeading : Nat := 2208
  /-- Art. 2(f): water added in production, and whether it meets Directives 98/83 and
      2009/54. -/
  waterAdded : Bool := false
  waterQualityOk : Bool := true
  /-- Annex I: categories whose qualitative production rules are met. -/
  productionRulesMet : List Category := []
  /-- Sweetening products, mg per litre as invert sugar. -/
  sweetening : Nat := 0
  /-- Annex I, category 33(a)(i). -/
  liqueurKind : LiqueurKind := .other
  deriving DecidableEq, Repr

/-- Annex I: the beverage meets the requirements of a category (production rules, minimum and
    maximum strength, sweetening). -/
def meetsCategory (b : Beverage) (c : Category) : Bool :=
  b.productionRulesMet.contains c && decide (minStrength c ≤ b.strength) &&
  (match maxStrength c with
   | some m => decide (b.strength ≤ m)
   | none => true) &&
  sweeteningOk c b.liqueurKind b.sweetening

/-- Art. 2: the beverage is a spirit drink. -/
def isSpiritDrink (b : Beverage) : Bool :=
  b.humanConsumption && b.organoleptic &&
  (decide (150 ≤ b.strength) || meetsCategory b .eggLiqueur) &&
  b.permittedMethod && !excludedCN b.cnHeading && (!b.waterAdded || b.waterQualityOk)

/-- Helper for Annex I: meeting a category implies its minimum strength. -/
theorem meetsCategory_strength {b : Beverage} {c : Category} (h : meetsCategory b c = true) :
    minStrength c ≤ b.strength := by
  simp only [meetsCategory, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.2

/-- Art. 2(c) with category 39: a spirit drink has at least 14 % vol. -/
theorem spirit_ge_14 {b : Beverage} (h : isSpiritDrink b = true) : 140 ≤ b.strength := by
  simp only [isSpiritDrink, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h
  rcases h.1.1.1.2 with h15 | hegg
  · omega
  · have := meetsCategory_strength hegg
    simpa [minStrength] using this

/-- Art. 2(c): below 14 % vol. nothing is a spirit drink. -/
theorem below_14_not_spirit (b : Beverage) (h : b.strength < 140) : isSpiritDrink b = false := by
  cases hs : isSpiritDrink b
  · rfl
  · have := spirit_ge_14 hs; omega

/-- Art. 2 with Art. 16(4) of Regulation 1169/2011: a spirit drink is an alcoholic beverage in
    the sense of `FoodInformation` (more than 1,2 % vol.). -/
theorem spirit_alcoholic {b : Beverage} (h : isSpiritDrink b = true) : 12 < b.strength := by
  have := spirit_ge_14 h; omega

/-- Art. 2 and Annex I: a beverage meeting a category other than 39, with the other Art. 2
    conditions, is a spirit drink. -/
theorem category_spirit (b : Beverage) (c : Category) (hc : c ≠ .eggLiqueur)
    (hm : meetsCategory b c = true) (h1 : b.humanConsumption = true)
    (h2 : b.organoleptic = true) (h3 : b.permittedMethod = true)
    (h4 : excludedCN b.cnHeading = false) (h5 : b.waterAdded = false) :
    isSpiritDrink b = true := by
  have := minStrength_ge_art2 c hc
  have := meetsCategory_strength hm
  have h15 : 150 ≤ b.strength := by omega
  simp [isSpiritDrink, h1, h2, h3, h4, h5, h15]

/-! ## Art. 5: ethyl alcohol of agricultural origin -/

/-- Art. 5: a batch of ethyl alcohol; residues in tenths of a gram per hl of 100 % vol.
    alcohol. -/
structure EthylAlcohol where
  /-- Art. 5(a): fermentation and distillation of Annex I TFEU products only. -/
  agriculturalOrigin : Bool
  /-- Art. 5(b). -/
  noForeignTaste : Bool
  /-- Art. 5(c): tenths of a percent by volume. -/
  strength : Nat
  ethylAcetate : Nat
  acetaldehyde : Nat
  higherAlcohols : Nat
  methanol : Nat
  furfural : Nat
  deriving DecidableEq, Repr

/-- Art. 5: the batch is ethyl alcohol of agricultural origin. -/
def EthylAlcohol.ok (e : EthylAlcohol) : Bool :=
  e.agriculturalOrigin && e.noForeignTaste && decide (960 ≤ e.strength) &&
  decide (e.ethylAcetate ≤ 13) && decide (e.acetaldehyde ≤ 5) &&
  decide (e.higherAlcohols ≤ 5) && decide (e.methanol ≤ 300) && decide (e.furfural ≤ 5)

/-- Annex I, category 15(a): the ethyl alcohol for vodka has at most 10 g/hl of methanol. -/
def EthylAlcohol.vodkaOk (e : EthylAlcohol) : Bool := e.ok && decide (e.methanol ≤ 100)

/-- Annex I, category 22(a)(i), (iii): London gin, at most 5 g/hl of methanol. -/
def EthylAlcohol.londonGinOk (e : EthylAlcohol) : Bool := e.ok && decide (e.methanol ≤ 50)

/-- Annex I: alcohol fit for London gin is fit for vodka. -/
theorem londonGin_vodka (e : EthylAlcohol) (h : e.londonGinOk = true) : e.vodkaOk = true := by
  simp only [EthylAlcohol.londonGinOk, EthylAlcohol.vodkaOk, Bool.and_eq_true,
    decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-! ## Arts. 6 and 7: alcohol used and production rules -/

/-- Art. 6: sources of alcohol. -/
inductive AlcoholSource where
  | ethylAgricultural
  | distillateAgricultural
  | spiritOfCategory (c : Category)
  | synthetic
  | otherNonAgricultural
  deriving DecidableEq, Repr

/-- Art. 6(1), (3): only alcohol of agricultural origin. -/
def AlcoholSource.agricultural : AlcoholSource → Bool
  | .synthetic | .otherNonAgricultural => false
  | _ => true

/-- Art. 6(2): alcohol allowed to dilute or dissolve colours, flavourings or other authorised
    ingredients. -/
def AlcoholSource.dilutionOk : AlcoholSource → Bool
  | .ethylAgricultural | .distillateAgricultural => true
  | .spiritOfCategory c => c.firstGroup
  | _ => false

/-- Art. 6: alcohol fit for dilution is of agricultural origin. -/
theorem dilution_agricultural (a : AlcoholSource) (h : a.dilutionOk = true) :
    a.agricultural = true := by
  cases a <;> simp_all [AlcoholSource.dilutionOk, AlcoholSource.agricultural]

/-- Art. 7(2): production facts of a spirit drink. -/
structure Production where
  addedAlcohol : Bool := false
  flavoured : Bool := false
  colouredOtherThanCaramel : Bool := false
  sweetenedBeyondRoundingOff : Bool := false
  nonDecorativeAdjuncts : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(2), (3): the general rules for the category's group (categories 15 to 44 may add
    alcohol, flavour, colour and sweeten). -/
def generalRulesOk (c : Category) (p : Production) : Bool :=
  !c.firstGroup ||
  (!p.addedAlcohol && !p.flavoured && !p.colouredOtherThanCaramel &&
   !p.sweetenedBeyondRoundingOff && !p.nonDecorativeAdjuncts)

/-- Art. 7(2)(b): rum with added alcohol breaks the general rules; vodka (Art. 7(3)(b)) does
    not. -/
theorem addedAlcohol_firstGroup :
    generalRulesOk .rum { addedAlcohol := true } = false ∧
    generalRulesOk .vodka { addedAlcohol := true } = true := by decide

/-! ## Art. 3(9) to (12): mixtures and blends -/

/-- Art. 3(9): a component of a combination. -/
inductive Component where
  /-- A spirit drink, with its Annex I category, if any, and whether it carries a GI. -/
  | spirit (cat : Option Category) (gi : Bool)
  /-- A distillate of agricultural origin. -/
  | distillate
  /-- Ethyl alcohol of agricultural origin. -/
  | ethylAlcohol
  deriving DecidableEq, Repr

/-- Art. 3(9): category of a component. -/
def Component.category : Component → Option Category
  | .spirit c _ => c
  | _ => none

/-- Art. 3(9): the component belongs to a category or to a GI. -/
def Component.anchored : Component → Bool
  | .spirit c g => c.isSome || g
  | _ => false

/-- Art. 3(9)(a) to (c): `y` is something that can be mixed with `x`. -/
def Component.differsFrom (x y : Component) : Bool :=
  match y with
  | .spirit d _ => d != x.category
  | _ => true

/-- Art. 3(9), (10): the combination is a mixture. -/
def isMixture (cs : List Component) : Bool :=
  cs.any fun x => x.anchored && cs.any fun y => x.differsFrom y

/-- Art. 3(11), (12): the combination is a blend (two or more spirit drinks of the same category
    differing only by minor differences in method, stills, ageing or area). -/
def isBlend (cs : List Component) (minorDifferencesOnly : Bool) : Bool :=
  match cs with
  | [] => false
  | x :: rest =>
    minorDifferencesOnly && !rest.isEmpty && x.category.isSome &&
    (x :: rest).all fun y => y matches .spirit _ _ && y.category == x.category

/-- Helper for Art. 3(9): a spirit drink of the same category cannot be mixed with `a`. -/
theorem differsFrom_same (a y : Component) (h : y.category = a.category)
    (hy : ∃ c g, y = .spirit c g) : a.differsFrom y = false := by
  obtain ⟨c, g, rfl⟩ := hy
  have hc : c = a.category := h
  show (c != a.category) = false
  simp [hc]

/-- Art. 3(9), (11): a blend is never a mixture. -/
theorem blend_not_mixture (cs : List Component) (m : Bool) (h : isBlend cs m = true) :
    isMixture cs = false := by
  cases cs with
  | nil => simp [isBlend] at h
  | cons x rest =>
    simp only [isBlend, Bool.and_eq_true, List.all_eq_true] at h
    obtain ⟨_, hall⟩ := h
    have hcat : ∀ y ∈ x :: rest, y.category = x.category ∧ ∃ c g, y = .spirit c g := by
      intro y hy
      have := hall y hy
      simp only [beq_iff_eq] at this
      refine ⟨this.2, ?_⟩
      cases y with
      | spirit c g => exact ⟨c, g, rfl⟩
      | distillate => simp at this
      | ethylAlcohol => simp at this
    have hdiff : ∀ a ∈ x :: rest, ∀ b ∈ x :: rest, a.differsFrom b = false := by
      intro a ha b hb
      obtain ⟨hb1, hb2⟩ := hcat b hb
      exact differsFrom_same a b (hb1.trans (hcat a ha).1.symm) hb2
    simp only [isMixture, List.any_eq_false]
    intro a ha hx
    simp only [Bool.and_eq_true, List.any_eq_true] at hx
    obtain ⟨_, b, hb, hd⟩ := hx
    rw [hdiff a ha b hb] at hd
    simp at hd

/-! ## Art. 10: legal names -/

/-- Art. 10(2), (3): a legal name. -/
inductive LegalName where
  | category (c : Category)
  | spiritDrink
  deriving DecidableEq, Repr

/-- Art. 10(2) to (4): the legal name may be used (any category met; 'spirit drink' only if no
    category is met). -/
def legalNameAllowed (b : Beverage) : LegalName → Bool
  | .category c => meetsCategory b c
  | .spiritDrink => allCategories.all fun c => !meetsCategory b c

/-- Art. 10(1) to (4): every beverage has an allowed legal name (non-vacuity). -/
theorem legalName_exists (b : Beverage) : ∃ n, legalNameAllowed b n = true := by
  cases hany : allCategories.any (fun c => meetsCategory b c) with
  | true =>
    obtain ⟨c, _, hc⟩ := List.any_eq_true.mp hany
    exact ⟨.category c, hc⟩
  | false =>
    refine ⟨.spiritDrink, ?_⟩
    simp only [legalNameAllowed, List.all_eq_true]
    intro c hc
    have := List.any_eq_false.mp hany c hc
    simpa using this

/-- Art. 10(2), (3): 'spirit drink' and a category name exclude each other. -/
theorem spiritDrink_excludes (b : Beverage) (c : Category)
    (h : legalNameAllowed b .spiritDrink = true) : legalNameAllowed b (.category c) = false := by
  simp only [legalNameAllowed, List.all_eq_true] at h
  have := h c (allCategories_complete c)
  simpa [legalNameAllowed] using this

/-- Art. 10(5)(b): the legal name may be replaced by a compound term with 'liqueur' or 'cream'
    only for category 33. -/
def compoundReplacementOk (b : Beverage) (hasLiqueurOrCream : Bool) : Bool :=
  hasLiqueurOrCream && meetsCategory b .liqueur

/-- Art. 10(5)(a): the legal name may be supplemented or replaced by a GI, itself supplemented
    only by terms permitted by the product specification that do not mislead. -/
def giNameOk (extraTermsPermittedBySpec misleading : Bool) : Bool :=
  extraTermsPermittedBySpec && !misleading

/-- Art. 10(6): optional supplements to the legal name. -/
inductive Supplement where
  /-- (a) a national name or geographical reference. -/
  | nationalName
  /-- (b) a customary name. -/
  | customaryName
  /-- (c) a compound term or allusion (Arts. 11, 12). -/
  | compoundOrAllusion
  /-- (d) 'blend', 'blending', 'blended'. -/
  | blendTerm
  /-- (e) 'mixture', 'mixed', 'mixed spirit drink'. -/
  | mixtureTerm
  /-- (f) 'dry'. -/
  | dry
  deriving DecidableEq, Repr

/-- Art. 10(6): facts relevant to the supplements. -/
structure SupplementFacts where
  misleading : Bool := false
  blended : Bool := false
  mixed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(6): the supplement may be used (for (c), subject to Arts. 11 and 12). -/
def supplementAllowed (b : Beverage) (f : SupplementFacts) : Supplement → Bool
  | .nationalName | .customaryName => !f.misleading
  | .compoundOrAllusion => true
  | .blendTerm => f.blended
  | .mixtureTerm => f.mixed
  | .dry =>
    meetsCategory b .liqueur ||
    (!meetsCategory b .whisky &&
     (b.sweetening == 0 ||
      ((meetsCategory b .gin || meetsCategory b .distilledGin || meetsCategory b .londonGin) &&
       decide (b.sweetening ≤ 100))))

/-- Art. 10(7), Arts. 11, 12 and 13(2) to (4): the way a legal name is used. -/
inductive Route where
  /-- In the name, description or presentation, with or without 'like', 'type', 'style',
      'made', 'flavour', 'non-alcoholic' or similar terms. -/
  | ordinary
  /-- In a compound term (Art. 11). -/
  | compoundTerm
  /-- In an allusion (Art. 12). -/
  | allusion
  /-- In a list of ingredients or of alcoholic ingredients (Art. 13(2) to (4)). -/
  | ingredientList
  deriving DecidableEq, Repr

/-- Art. 10(7), first subparagraph, as interpreted in C-563/24: using the legal name of a
    category for a beverage not meeting it is prohibited; the exceptions of Arts. 11, 12 and
    13(2) to (4) (which have their own conditions) are open only to beverages containing
    alcohol. Qualifiers such as 'non-alcoholic' do not matter. -/
def nameUseProhibited (b : Beverage) (c : Category) (r : Route) : Bool :=
  !meetsCategory b c && (r == .ordinary || b.strength == 0)

/-- Art. 10(7): a beverage meeting the category may always use its name. -/
theorem meets_not_prohibited (b : Beverage) (c : Category) (r : Route)
    (h : meetsCategory b c = true) : nameUseProhibited b c r = false := by
  simp [nameUseProhibited, h]

/-- C-563/24, operative part 1: a non-alcoholic beverage can never use the name of a category,
    by any route. -/
theorem nonAlcoholic_never (b : Beverage) (c : Category) (r : Route) (h : b.strength = 0) :
    nameUseProhibited b c r = true := by
  have : meetsCategory b c = false := by
    cases hm : meetsCategory b c
    · rfl
    · have := meetsCategory_strength hm
      have := minStrength_ge_140 c
      omega
  simp [nameUseProhibited, this, h]

/-- Art. 10(7), second subparagraph: a flavouring imitating a spirit drink may refer to a legal
    name supplemented by 'flavour' or similar, never to a GI. -/
def flavouringReferenceOk (refersToGI supplementedByFlavour : Bool) : Bool :=
  !refersToGI && supplementedByFlavour

/-! ## Art. 11: compound terms -/

/-- Art. 11(2): words that may not form part of a compound term. -/
def bannedWords : List String := ["alcohol", "spirit", "drink", "spirit drink", "water"]

/-- Art. 11: use of a compound term on an alcoholic beverage. -/
structure CompoundTerm where
  /-- The words of the term other than the legal name or GI. -/
  words : List String
  /-- Art. 11(1)(a): all alcohol from the named spirit drink (apart from alcohol in
      flavourings, colours, other authorised ingredients). -/
  alcoholOnlyFromNamedSpirit : Bool
  /-- Art. 11(1)(b): diluted by water alone below the category minimum. -/
  dilutedBelowMinimum : Bool := false
  /-- Art. 11(3)(a), (b). -/
  uniformCharacters : Bool := true
  interrupted : Bool := false
  /-- Art. 11(3)(c). -/
  fontSize : Nat
  nameFontSize : Nat
  /-- Art. 11(3)(d). -/
  beverageIsSpiritDrink : Bool
  legalNameInSameField : Bool
  replacesLegalName : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(1) to (3): the compound term may be used. -/
def CompoundTerm.ok (t : CompoundTerm) : Bool :=
  t.alcoholOnlyFromNamedSpirit && !t.dilutedBelowMinimum &&
  !(t.words.any fun w => bannedWords.contains w) &&
  t.uniformCharacters && !t.interrupted && decide (t.fontSize ≤ t.nameFontSize) &&
  (!t.beverageIsSpiritDrink || t.legalNameInSameField || t.replacesLegalName)

/-- Art. 11(3)(c): a compound term larger than the name is never allowed. -/
theorem compound_font_bound (t : CompoundTerm) (h : t.ok = true) :
    t.fontSize ≤ t.nameFontSize := by
  simp only [CompoundTerm.ok, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-! ## Art. 12: allusions -/

/-- Art. 12: where the allusion appears. -/
inductive AllusionContext where
  /-- Art. 12(1): a foodstuff other than an alcoholic beverage. -/
  | foodstuff
  /-- Art. 12(2): an alcoholic beverage other than a spirit drink. -/
  | otherAlcoholicBeverage
  /-- Art. 12(3): a spirit drink of categories 33 to 40. -/
  | liqueurGroupSpirit
  /-- Art. 12(3a): any other spirit drink. -/
  | otherSpirit
  deriving DecidableEq, Repr

/-- Art. 12: an allusion to a legal name or GI. -/
structure Allusion where
  context : AllusionContext
  /-- Art. 12(1), (2)(a), (3)(a): the (added) alcohol comes exclusively from the spirit drinks
      alluded to. -/
  alcoholOnlyFromReferredSpirits : Bool
  /-- Art. 12(2)(b), (3)(b): proportions shown in the same field, in descending order. -/
  proportionsShown : Bool := false
  /-- Art. 12(3)(c): 'cream' in either legal name. -/
  creamInLegalName : Bool := false
  /-- Art. 12(3a)(a)(i) to (iii). -/
  soleAlcoholicBase : Bool := false
  finalMeetsCategory : Bool := false
  noOtherFoodstuffs : Bool := false
  notDilutedBelowMinimum : Bool := false
  /-- Art. 12(3a)(b)(i) to (iii): cask finish. -/
  caskFinish : Bool := false
  caskEmptiedWhereRequired : Bool := false
  inCaskDescription : Bool := false
  lessProminent : Bool := false
  /-- Art. 12(4)(a). -/
  sameLineAsName : Bool := false
  /-- Art. 12(4)(b), (3a)(b)(iv): font sizes. -/
  fontSize : Nat
  nameFontSize : Nat
  compoundFontSize : Option Nat := none
  legalNameFontSize : Nat
  /-- Art. 12(4)(c). -/
  legalNameInSameField : Bool := true
  deriving DecidableEq, Repr

/-- Art. 12(4)(b): at most half the name and half any compound term. -/
def Allusion.halfSize (a : Allusion) : Bool :=
  decide (2 * a.fontSize ≤ a.nameFontSize) &&
  (match a.compoundFontSize with
   | some f => decide (2 * a.fontSize ≤ f)
   | none => true)

/-- Art. 12(3a)(b)(iv): no larger than the legal name or any compound term. -/
def Allusion.caskSize (a : Allusion) : Bool :=
  decide (a.fontSize ≤ a.legalNameFontSize) &&
  (match a.compoundFontSize with
   | some f => decide (a.fontSize ≤ f)
   | none => true)

/-- Art. 12(3a)(a): the alluded spirit drink is the sole alcoholic base. -/
def Allusion.soleBaseRoute (a : Allusion) : Bool :=
  a.soleAlcoholicBase && a.finalMeetsCategory && a.noOtherFoodstuffs && a.notDilutedBelowMinimum

/-- Art. 12(3a)(b): the cask-finish route. -/
def Allusion.caskRoute (a : Allusion) : Bool :=
  a.caskFinish && a.caskEmptiedWhereRequired && a.inCaskDescription && a.lessProminent &&
  a.caskSize

/-- Art. 12(1) to (4): the allusion is authorised. -/
def Allusion.ok (a : Allusion) : Bool :=
  match a.context with
  | .foodstuff => a.alcoholOnlyFromReferredSpirits
  | .otherAlcoholicBeverage =>
    a.alcoholOnlyFromReferredSpirits && a.proportionsShown && !a.sameLineAsName && a.halfSize
  | .liqueurGroupSpirit =>
    a.alcoholOnlyFromReferredSpirits && a.proportionsShown && !a.creamInLegalName &&
    !a.sameLineAsName && a.halfSize && a.legalNameInSameField
  | .otherSpirit =>
    ((a.soleBaseRoute && a.halfSize) || a.caskRoute) && !a.sameLineAsName &&
    a.legalNameInSameField

/-- Art. 12(4)(a): outside foodstuffs, an allusion is never on the line of the name. -/
theorem allusion_not_same_line (a : Allusion) (h : a.ok = true)
    (hc : a.context ≠ .foodstuff) : a.sameLineAsName = false := by
  cases hctx : a.context <;> simp_all [Allusion.ok]

/-! ## Art. 13: additional labelling rules -/

/-- Art. 13(1): raw materials may be named only if the alcohol comes exclusively from them, each
    listed in descending order. -/
def rawMaterialReferenceOk (exclusively descendingOrder : Bool) : Bool :=
  exclusively && descendingOrder

/-- Art. 13(3), (3a), (4): a list of alcoholic ingredients on a mixture or blend. -/
structure AlcoholicList where
  /-- Category names or GIs of the components are shown at all. -/
  namesShown : Bool
  onlyInList : Bool := true
  sameFieldAsLegalName : Bool := true
  uniformFontAndColour : Bool := true
  fontSize : Nat
  legalNameFontSize : Nat
  percentagesDescending : Bool := true
  /-- Art. 10(6)(d) or (e) term accompanying the list. -/
  accompanyingTerm : Bool := true
  deriving DecidableEq, Repr

/-- Art. 13(3), (3a)(a), (c), (4): the common conditions of the list. -/
def AlcoholicList.ok (l : AlcoholicList) : Bool :=
  !l.namesShown ||
  (l.onlyInList && l.sameFieldAsLegalName && l.uniformFontAndColour &&
   decide (2 * l.fontSize ≤ l.legalNameFontSize) && l.percentagesDescending)

/-- Art. 13(3), (4): labelling of a mixture (the accompanying 'mixture' term is needed only if
    the mixture meets no category). -/
def mixtureLabelOk (meetsSomeCategory : Bool) (l : AlcoholicList) : Bool :=
  l.ok && (meetsSomeCategory || !l.namesShown || l.accompanyingTerm)

/-- Art. 13(3a): labelling of a blend (conditions only for blends across GIs, or of GI and
    non-GI spirit drinks). -/
def blendLabelOk (acrossGIs : Bool) (l : AlcoholicList) : Bool :=
  !acrossGIs || (l.ok && (!l.namesShown || l.accompanyingTerm))

/-- Art. 13(4): a mixture meeting a category is treated no more strictly than one that does
    not. -/
theorem mixture_category_relaxes (l : AlcoholicList) (h : mixtureLabelOk false l = true) :
    mixtureLabelOk true l = true := by
  simp only [mixtureLabelOk, Bool.true_or, Bool.and_true]
  simp only [mixtureLabelOk, Bool.and_eq_true] at h
  exact h.1

/-- Art. 13(6): the youngest age among the alcoholic components (none for no components). -/
def youngest : List Nat → Option Nat
  | [] => none
  | x :: xs => some ((youngest xs).elim x (fun y => min x y))

/-- Helper for Art. 13(6): the youngest age is at most every component's age. -/
theorem youngest_le : ∀ (l : List Nat) (y : Nat), youngest l = some y → ∀ x ∈ l, y ≤ x
  | [], _, h, _, _ => by simp [youngest] at h
  | a :: t, y, h, x, hx => by
    simp only [youngest, Option.some.injEq] at h
    cases ht : youngest t with
    | none =>
      rw [ht] at h
      simp only [Option.elim] at h
      cases t with
      | nil =>
        simp only [List.mem_singleton] at hx
        omega
      | cons b u => simp [youngest] at ht
    | some m =>
      rw [ht] at h
      simp only [Option.elim] at h
      rcases List.mem_cons.mp hx with hxa | hx'
      · omega
      · have := youngest_le t m ht x hx'
        omega

/-- Art. 13(6), (7): an age statement (months of maturation). -/
structure AgeClaim where
  statedMonths : Nat
  /-- Maturation of each alcoholic component, months. -/
  componentMonths : List Nat
  /-- All ageing operations under revenue supervision or equivalent. -/
  revenueSupervised : Bool
  deriving DecidableEq, Repr

/-- Art. 13(6): the age statement is allowed. -/
def AgeClaim.ok (a : AgeClaim) : Bool :=
  a.revenueSupervised &&
  (match youngest a.componentMonths with
   | some y => decide (a.statedMonths ≤ y)
   | none => false)

/-- Art. 13(6): an allowed age statement does not exceed any component's age. -/
theorem age_le_every_component (a : AgeClaim) (h : a.ok = true) :
    ∀ x ∈ a.componentMonths, a.statedMonths ≤ x := by
  intro x hx
  simp only [AgeClaim.ok, Bool.and_eq_true] at h
  cases hy : youngest a.componentMonths with
  | none => simp [hy] at h
  | some y =>
    rw [hy] at h
    simp only [decide_eq_true_eq] at h
    have := youngest_le _ y hy x hx
    omega

/-- Art. 13(7): legal name, and any age, in the electronic administrative document. -/
def eadOk (legalNameInEAD ageStated ageInEAD : Bool) : Bool :=
  legalNameInEAD && (!ageStated || ageInEAD)

/-! ## Arts. 9 and 14: labelling under Regulation 1169/2011 -/

/-- Art. 9 and Art. 14(2): the particulars required by Regulation 1169/2011, except the origin
    of the primary ingredient. `originOnlyPrimaryIngredient` says the origin indication would be
    required only under Art. 26(3) of Regulation 1169/2011. -/
def particularRequired (f : FoodInformation.Food) (originOnlyPrimaryIngredient : Bool)
    (p : FoodInformation.Particular) : Bool :=
  f.requires p && (p != .origin || !originOnlyPrimaryIngredient)

/-- Art. 9 with Art. 16(4) of Regulation 1169/2011: a spirit drink needs neither a list of
    ingredients nor a nutrition declaration. -/
theorem spirit_no_list_no_nutrition (f : FoodInformation.Food) (o : Bool)
    (h : 140 ≤ f.alcoholTenths) :
    particularRequired f o .ingredients = false ∧ particularRequired f o .nutrition = false := by
  have := FoodInformation.alcoholic_omissions f (by omega)
  simp [particularRequired, this.1, this.2]

/-- Art. 14(2): the origin of the primary ingredient is never required. -/
theorem no_primary_ingredient_origin (f : FoodInformation.Food) :
    particularRequired f true .origin = false := by
  simp [particularRequired]

/-- Art. 14(1): an indicated place of provenance must be where the character-giving stage took
    place. -/
def provenanceOk (indicated : Option String) (characterStage : String) : Bool :=
  indicated.all (· == characterStage)

/-- Art. 15: a translation of an italic term or GI is allowed only on Union exports with the
    original visible. -/
def translationAllowed (producedInUnion forExport originalVisible : Bool) : Bool :=
  producedInUnion && forExport && originalVisible

/-- Art. 17: no lead-based capsules or foil. -/
def closureOk (leadBased : Bool) : Bool := !leadBased

/-! ## Art. 18: methods of analysis -/

/-- Art. 18: methods of analysis. -/
inductive Method where
  /-- Art. 18(1), first subparagraph. -/
  | unionReference
  /-- Art. 18(1), second subparagraph: equivalent method under the laboratory director. -/
  | equivalent
  /-- Art. 18(2)(a) to (c). -/
  | validatedInternational
  | iso
  | oiv
  /-- Art. 18(2)(d). -/
  | memberStateApproved
  | otherSuitable
  deriving DecidableEq, Repr

/-- Art. 18: the method may be used, given whether a Union method exists and whether a method
    under Art. 18(2)(a) to (c) is available. -/
def methodAllowed (unionMethod abcAvailable : Bool) : Method → Bool
  | .unionReference | .equivalent => unionMethod
  | .validatedInternational | .iso | .oiv => !unionMethod
  | .memberStateApproved | .otherSuitable => !unionMethod && !abcAvailable

/-! ## Chapter III: remaining GI provisions -/

/-- Art. 22(1): the content of a product specification. -/
structure ProductSpecification where
  /-- (a) to (h). -/
  name : Bool
  category : Bool
  description : Bool
  area : Bool
  method : Bool
  link : Bool
  authorities : Bool
  labellingRules : Bool
  /-- Second subparagraph: packaging requirement, and its justification. -/
  packagingRequirement : Bool := false
  packagingJustified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 22(1): the specification contains at least points (a) to (h), and any packaging
    requirement is justified. -/
def ProductSpecification.ok (s : ProductSpecification) : Bool :=
  s.name && s.category && s.description && s.area && s.method && s.link && s.authorities &&
  s.labellingRules && (!s.packagingRequirement || s.packagingJustified)

/-- Art. 22(2): a technical file submitted under Regulation 110/2008 before 8 June 2019 is a
    product specification. -/
def deemedSpecification (submitted : Date) : Bool := decide (submitted < earlyApplication)

/-- Art. 23: the single document contains the main points of the specification and the link. -/
def singleDocumentOk (mainPoints linkDescription : Bool) : Bool := mainPoints && linkDescription

/-- Art. 37: a GI registered in Annex III to Regulation 110/2008 is protected without new
    registration. -/
def protectedUnderArt37 (inAnnexIII110 : Bool) : Bool := inAnnexIII110

/-- Art. 34(4): GI protection is without prejudice to wine PDOs and PGIs under Regulation
    1308/2013 (both may coexist). -/
def wineIndicationUnaffected (_spiritGIProtected : Bool) : Bool := true

/-! ## Arts. 45 and 48 -/

/-- Art. 45: a Member State may apply stricter rules to a spirit drink only if it was produced
    in its territory; compliant products from elsewhere may not be restricted. -/
def stricterRuleApplicable (producedInTerritory compliesWithRegulation : Bool) : Bool :=
  producedInTerritory || !compliesWithRegulation

/-- Art. 45(2): a compliant product from another Member State or a third country may not be
    restricted. -/
theorem import_protected : stricterRuleApplicable false true = false := rfl

/-- Art. 48: a shochu pack. -/
structure ShochuPack where
  singleDistilled : Bool
  potStill : Bool
  bottledInJapan : Bool
  nominalMl : Nat
  deriving DecidableEq, Repr

/-- Art. 48: the nominal quantity is allowed (either under Directive 2007/45, given as input,
    or under the derogation for 720 ml and 1 800 ml). -/
def ShochuPack.quantityOk (p : ShochuPack) (directiveRange : Bool) : Bool :=
  directiveRange ||
  (p.singleDistilled && p.potStill && p.bottledInJapan &&
   (p.nominalMl == 720 || p.nominalMl == 1800))

end EuLaw.Food.SpiritDrinks
