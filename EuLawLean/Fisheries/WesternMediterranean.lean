import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Fisheries.Quotas
import EuLawLean.Fisheries.TechnicalMeasures

/-!
# Regulation (EU) 2019/1022: multiannual plan for demersal stocks in the western Mediterranean

Regulation (EU) 2019/1022 of the European Parliament and of the Council of 20 June 2019
establishing a multiannual plan for the fisheries exploiting demersal stocks in the western
Mediterranean Sea and amending Regulation (EU) No 508/2014 (OJ L 172, 26.6.2019, p. 1), ELI
<http://data.europa.eu/eli/reg/2019/1022/oj>.

Source: consolidated version 02019R1022-20190814 (14 August 2019), retrieved from CELLAR on
11 December 2026. The only amending act recorded by CELLAR is M1, Regulation (EU) 2019/1241
(technical measures, OJ L 198, 25.7.2019, p. 105), which replaced the introductory wording of
Art. 13(1) (the empowerment now applies "insofar as they are not covered by Regulation (EU)
2019/1241") and Art. 13(2) (the measures comply with Art. 15(4) of that Regulation); points (a)
to (e) of Art. 13(1) are original. It is included in the consolidated version used. No later
amending act is recorded.
Pending proposals were not checked against their text; none is modelled. No judgment of the
Court of Justice was read or is relied on.

Units: fishing effort in fishing days (Art. 2(14), Art. 7(4)); fishing mortality in thousandths;
spawning stock biomass in tonnes; distances in tenths of a nautical mile; depths in metres;
vessel length in centimetres; conversion factors in basis points. Percentages are compared
exactly by cross multiplication.

Reuse: trawls are the trawl gears of `EuLaw.Fisheries.TechnicalMeasures.Gear`; juveniles
(Art. 11(3)) are specimens below the Mediterranean minimum conservation reference size of
Annex IX to Regulation 2019/1241 (`TechnicalMeasures.mcrsMediterranean`); the allocation method
of Art. 9(2) is `Quotas.AllocationMethod` (Art. 17 of Regulation 1380/2013); the 10 working days
of Art. 9(3) use `Institutions.AccessToDocuments.addWorkingDays`; entry into force uses
`Institutions.OfficialJournal.entryIntoForce`.

## Checked figures and rules

* Art. 1(1) to (6): the plan covers the demersal stocks of Art. 1(2): (a) blue and red shrimp in
  GSAs 1, 5, 6 and 7; (b) deep-water rose shrimp in GSAs 1, 5, 6 and 9-10-11; (c) giant red
  shrimp in GSAs 9-10-11; (d) hake in GSAs 1-5-6-7 and 9-10-11; (e) Norway lobster in GSAs 5, 6,
  9 and 11; (f) red mullet in GSAs 1, 5, 6, 7, 9, 10 and 11; by-catch stocks and data-poor
  demersal stocks (para. 3); commercial fisheries in Union waters or by Union vessels outside
  Union waters of the western Mediterranean (para. 4); the landing obligation (para. 5) and the
  technical measures of Art. 13 (para. 6).
* Art. 2(1): the western Mediterranean is GSAs 1, 2, 5, 6, 7, 8, 9, 10 and 11. Art. 2(3): the most
  vulnerable stock is the one whose fishing mortality of the previous year is furthest from its
  FMSY point value. Art. 2(4) to (11): ranges of FMSY (FLOWER to FUPPER, split at the FMSY point
  value), BPA and BLIM. Art. 2(12), (13): fishing effort groups and stock groups of Annex I.
  Art. 2(14): a fishing day is any continuous period of 24 hours, or part thereof, during which a
  vessel is present in the western Mediterranean and absent from port.
* Art. 3: objectives (fishing effort regime, MSY, landing obligation, ecosystem approach, Directive
  2008/56/EC, Birds and Habitats Directives); qualitative.
* Art. 4(1): the target fishing mortality within the ranges of FMSY is to be reached by 2020 where
  possible and by 1 January 2025 at the latest. Art. 4(3): the Council sets maximum allowable
  fishing effort for each fishing effort group within the range of FMSY of the most vulnerable
  stock; para. 4: it may be lower; para. 5: it may be above that range, provided all stocks
  concerned are above BPA, (a) for mixed fisheries or (b) to avoid serious harm from stock
  dynamics, both on the basis of scientific advice or evidence, or (c) to limit variations
  between consecutive years to not more than 20 %. Art. 4(6): a stock without ranges is managed
  under Art. 12.
* Art. 5: BPA and BLIM are requested from STECF or a similar body.
* Art. 6(1): SSB of any stock below BPA: effort set consistent with a fishing mortality reduced
  within the range of FMSY of the most vulnerable stock, taking account of the decrease in biomass.
  Art. 6(2): below BLIM: further measures, which may include suspending the targeted fishery and
  an adequate reduction of effort. Art. 6(3): remedial measures may include measures under
  Arts. 7, 8 and 11 to 14 and emergency measures under Arts. 12 and 13 of Regulation 1380/2013.
  Art. 6(4): choice according to nature, seriousness, duration and repetition.
* Art. 7(1): the effort regime applies to all vessels fishing with trawls in the areas, stock groups
  and length categories of Annex I. Art. 7(2): the Council sets the maximum allowable effort each
  year per fishing effort group and Member State. Art. 7(3)(a): first year, effort reduced by
  10 % compared to the baseline, except for GSAs where effort was already reduced by more than
  20 % during the baseline period; (b) second to fifth year, effort reduced by a maximum of 30 %
  during that period. Art. 7(4): baseline is the average effort in fishing days between 1 January
  2015 and 31 December 2017, active vessels only. Art. 7(5): effort for other gear where catches
  are significant.
* Annex I: effort groups EFF1 (trawls for red mullet, hake, deep-water rose shrimp and Norway
  lobster on the continental shelf and upper slope) and EFF2 (trawls for blue and red shrimp and
  giant red shrimp in deep waters), in GSAs 1-2-5-6-7 (MED1) and 8-9-10-11 (MED2), by overall
  length < 12 m (TR1), 12 to < 18 m (TR2), 18 to < 24 m (TR3), >= 24 m (TR4). Trawl codes TBB,
  OTB, PTB, TBN, TBS, TB, OTM, PTM, TMS, TM, OTT, OT, PT, TX, OTP, TSP.
* Art. 8: Council limits on recreational fishing; qualitative.
* Art. 9(2): allocation method by Art. 17 of Regulation 1380/2013. Art. 9(3): transfers of
  fishing days across effort groups of the same geographical area with a scientifically supported
  conversion factor, made available immediately and not later than 10 working days. Art. 9(4):
  trawling limited to 15 hours per fishing day, five fishing days per week or equivalent;
  derogation up to 18 hours per fishing day for transit. Art. 9(5): a vessel fishing two stock
  groups in one fishing day has half a fishing day deducted for each. Art. 9(7): total capacity in
  GT and kW of the authorisations not increased. Art. 9(8): vessel lists first within three months
  of entry into force, then not later than 30 November each year.
* Art. 10: monthly effort data, Annex II content (Member State, effort group, period, total fishing
  days), transmitted before the 15th of each month.
* Art. 11(1): trawls prohibited within six nautical miles of the coast, except in areas deeper than
  the 100 m isobath, during three months each year (consecutive where appropriate), set by each
  Member State. Art. 11(2): derogation, justified by geographical constraints, for other closure
  areas achieving at least a 20 % reduction of catches of juvenile hake in each GSA. Art. 11(3):
  closure areas for juveniles below the minimum conservation reference size and spawning grounds by
  17 July 2021. Art. 11(5): delegated act where the areas affect vessels of several Member States.
* Art. 12: by-catch and data-poor stocks managed under the precautionary approach.
* Arts. 13, 14, 16: empowerments (technical measures, landing obligation, areas of Art. 1(2) and
  Annex I). Art. 15(2): joint recommendations first not later than 12 months after 16 July 2019,
  by 1 July of the year preceding application.
* Art. 17(2): Commission report by 17 July 2024 and every three years thereafter.
* Art. 18: delegation for five years from 16 July 2019, report nine months before the end, tacit
  extension unless opposed three months before the end of each period; objection period of two
  months, extendable by two months.
* Art. 19: temporary cessation under the plan counts as temporary cessation for Art. 33(1)(a) and
  (c) of Regulation 508/2014. Art. 20: Art. 34(4) of Regulation 508/2014 (permanent cessation
  until 31 December 2017 unless adopted for this plan) and new Art. 34(4a) (eligible from entry
  into force).
* Art. 21: entry into force on the twentieth day after publication (26 June 2019), so 16 July
  2019; Art. 4 and Art. 6(1) apply from 1 January 2025; Art. 7 from 1 January 2020.

## Assumptions

* Art. 1(2): GSAs separated by commas are separate stocks; GSAs joined by hyphens form one stock
  (GFCM usage), giving 22 stocks concerned.
* Art. 2(3): "furthest from the FMSY point value" is measured by the ratio F / FMSY (the indicator
  of Art. 17(1)); the stock with the highest ratio is the most vulnerable. Ties go to the stock
  listed first.
* Art. 2(14): each started period of 24 hours of absence counts as one fishing day.
* Art. 4(3) and (4) and Art. 6(1): a decision on effort is described by the fishing mortality it
  yields for the most vulnerable stock (an input). Below BPA, "reduced within the range of FMSY" is
  read as not above the FMSY point value (the lower range, or lower under Art. 4(4)); how much the
  decrease in biomass is "taken into account" is not quantified.
* Art. 4(5)(c): the ground holds when the effort set differs from the previous year's by at most
  20 % of the previous year's effort, in either direction.
* Art. 7(3)(a): "reduced by 10 %" is an exact 10 % reduction, rounded down to whole fishing days;
  whether a GSA was already reduced by more than 20 % is an input.
* Art. 7(3)(b): the 30 % maximum is measured against the first-year level; each later year's
  effort is at most the first-year level.
* Art. 7(4): the average is rounded down to whole fishing days.
* Art. 9(4): "or equivalent" is read as a weekly total not above five times the daily maximum.
* Art. 10(3): data for a month are due before the 15th of the following month.
* Art. 11(1): "within six nautical miles" includes six miles; "deeper than the 100 m isobath" is
  strictly deeper than 100 m.
* Annex I: the consolidated text prints the code of MED2 vessels of 24 m and over as
  "EFF1/MED1_TR4" and "EFF2/MED1_TR4"; the codes are generated here systematically (MED2_TR4).
  Annex I lists Norway lobster in GSAs 9 and 10 for MED2, while Art. 1(2)(e) lists GSAs 9 and 11;
  both lists are kept as written.
-/

namespace EuLaw.Fisheries.WesternMediterranean

open EuLaw.Time

/-! ## Area and stocks, Arts. 1 and 2 -/

/-- Art. 2(1): the GFCM geographical sub-areas of the western Mediterranean Sea. -/
def westernMedGsas : List Nat := [1, 2, 5, 6, 7, 8, 9, 10, 11]

/-- Art. 2(1): the GSA lies in the western Mediterranean Sea. -/
def inWesternMed (gsa : Nat) : Bool := westernMedGsas.contains gsa

/-- Art. 1(2): the species of the stocks concerned. -/
inductive Species where
  /-- Aristeus antennatus, Art. 1(2)(a). -/
  | blueAndRedShrimp
  /-- Parapenaeus longirostris, Art. 1(2)(b). -/
  | deepWaterRoseShrimp
  /-- Aristaeomorpha foliacea, Art. 1(2)(c). -/
  | giantRedShrimp
  /-- Merluccius merluccius, Art. 1(2)(d). -/
  | hake
  /-- Nephrops norvegicus, Art. 1(2)(e). -/
  | norwayLobster
  /-- Mullus barbatus, Art. 1(2)(f). -/
  | redMullet
  deriving DecidableEq, Repr

/-- Art. 1(2) and Art. 2(2): a stock concerned, a species in a unit of one or more GSAs. -/
structure Stock where
  species : Species
  gsas : List Nat
  deriving DecidableEq, Repr

/-- Art. 1(2)(a) to (f): the stocks concerned (comma-separated GSAs are separate stocks). -/
def stocksConcerned : List Stock :=
  [⟨.blueAndRedShrimp, [1]⟩, ⟨.blueAndRedShrimp, [5]⟩, ⟨.blueAndRedShrimp, [6]⟩,
   ⟨.blueAndRedShrimp, [7]⟩,
   ⟨.deepWaterRoseShrimp, [1]⟩, ⟨.deepWaterRoseShrimp, [5]⟩, ⟨.deepWaterRoseShrimp, [6]⟩,
   ⟨.deepWaterRoseShrimp, [9, 10, 11]⟩,
   ⟨.giantRedShrimp, [9, 10, 11]⟩,
   ⟨.hake, [1, 5, 6, 7]⟩, ⟨.hake, [9, 10, 11]⟩,
   ⟨.norwayLobster, [5]⟩, ⟨.norwayLobster, [6]⟩, ⟨.norwayLobster, [9]⟩,
   ⟨.norwayLobster, [11]⟩,
   ⟨.redMullet, [1]⟩, ⟨.redMullet, [5]⟩, ⟨.redMullet, [6]⟩, ⟨.redMullet, [7]⟩,
   ⟨.redMullet, [9]⟩, ⟨.redMullet, [10]⟩, ⟨.redMullet, [11]⟩]

/-- Art. 1(2): the stock concerned of species `s` that covers GSA `g`, if any. -/
def stockOf (s : Species) (g : Nat) : Option Stock :=
  stocksConcerned.find? (fun st => st.species == s && st.gsas.contains g)

/-- Art. 1(2): there are 22 stocks concerned under the reading of the Assumptions. -/
theorem stocksConcerned_length : stocksConcerned.length = 22 := by decide

/-- Arts. 1(2) and 2(1): every stock concerned lies in the western Mediterranean. -/
theorem stocksConcerned_in_area :
    stocksConcerned.all (fun st => st.gsas.all inWesternMed) = true := by decide

/-- Arts. 1(2) and 1(3): the category of a demersal stock caught in the western Mediterranean. -/
inductive StockCategory where
  /-- Art. 1(2). -/
  | concerned
  /-- Art. 1(3), first sentence: by-catch when fishing for the stocks concerned. -/
  | byCatch
  /-- Art. 1(3), second sentence: other demersal stocks without sufficient data. -/
  | dataPoor
  /-- Outside Art. 1(2) and (3). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(4): a fishery catching demersal stocks. -/
structure Fishery where
  category : StockCategory
  commercial : Bool
  inWesternMed : Bool
  inUnionWaters : Bool
  unionVessel : Bool
  deriving DecidableEq, Repr

/-- Art. 1(4): the plan applies to commercial fisheries for the stocks of Art. 1(2) and (3) in
    Union waters, or by Union vessels outside Union waters, of the western Mediterranean. -/
def Fishery.covered (f : Fishery) : Bool :=
  f.category != .other && f.commercial && f.inWesternMed && (f.inUnionWaters || f.unionVessel)

/-- Art. 1(4): recreational fishing is not within Art. 1(4) (Art. 8 deals with it). -/
theorem recreational_not_covered (f : Fishery) (h : f.commercial = false) :
    f.covered = false := by
  simp [Fishery.covered, h]

/-- Art. 2(14): fishing days counted for an absence from port of `hours` hours in the western
    Mediterranean; each started period of 24 hours counts as one fishing day. -/
def fishingDays (hours : Nat) : Nat := (hours + 23) / 24

/-- Art. 2(14): a longer absence never counts fewer fishing days. -/
theorem fishingDays_mono {a b : Nat} (h : a ≤ b) : fishingDays a ≤ fishingDays b := by
  unfold fishingDays; omega

/-- Art. 2(14): the fishing days counted cover all the hours of absence. -/
theorem hours_le_fishingDays (h : Nat) : h ≤ 24 * fishingDays h := by
  unfold fishingDays; omega

/-- Art. 2(14): any absence, however short ("or part thereof"), counts as a fishing day. -/
theorem fishingDays_pos {h : Nat} (hp : 0 < h) : 0 < fishingDays h := by
  unfold fishingDays; omega

/-! ## Scientific advice and reference points, Arts. 2(3) to 2(11) and 5 -/

/-- Arts. 2(4) to 2(11) and 5: the best available scientific advice for one stock concerned.
    Fishing mortality in thousandths, spawning stock biomass in tonnes. -/
structure Advice where
  /-- Art. 2(3): fishing mortality of the previous year. -/
  fPrev : Nat
  /-- Art. 2(6): MSY FLOWER. -/
  fLower : Nat
  /-- Art. 2(5): FMSY point value. -/
  fmsy : Nat
  /-- Art. 2(7): MSY FUPPER. -/
  fUpper : Nat
  /-- Spawning stock biomass. -/
  ssb : Nat
  /-- Arts. 2(11) and 5(a). -/
  bpa : Nat
  /-- Arts. 2(10) and 5(b). -/
  blim : Nat
  deriving DecidableEq, Repr

/-- Arts. 2(4) to 2(11): the range is ordered, FMSY is positive and BLIM does not exceed BPA
    (BPA keeps the stock above BLIM with 95 % probability). -/
def Advice.wellFormed (a : Advice) : Bool :=
  decide (a.fLower ≤ a.fmsy ∧ a.fmsy ≤ a.fUpper ∧ 0 < a.fmsy ∧ a.blim ≤ a.bpa)

/-- Art. 2(4): `f` lies in the range of FMSY. -/
def Advice.inRange (a : Advice) (f : Nat) : Bool := decide (a.fLower ≤ f ∧ f ≤ a.fUpper)

/-- Art. 2(8): `f` lies in the lower range of FMSY. -/
def Advice.inLowerRange (a : Advice) (f : Nat) : Bool := decide (a.fLower ≤ f ∧ f ≤ a.fmsy)

/-- Art. 2(9): `f` lies in the upper range of FMSY. -/
def Advice.inUpperRange (a : Advice) (f : Nat) : Bool := decide (a.fmsy ≤ f ∧ f ≤ a.fUpper)

/-- Arts. 2(4), 2(8) and 2(9): the range of FMSY is the union of its lower and upper ranges. -/
theorem inRange_iff (a : Advice) (h : a.wellFormed = true) (f : Nat) :
    a.inRange f = (a.inLowerRange f || a.inUpperRange f) := by
  simp only [Advice.wellFormed, decide_eq_true_eq] at h
  simp only [Advice.inRange, Advice.inLowerRange, Advice.inUpperRange]
  by_cases h1 : a.fLower ≤ f <;> by_cases h2 : f ≤ a.fUpper <;> by_cases h3 : f ≤ a.fmsy <;>
    by_cases h4 : a.fmsy ≤ f <;> simp [h1, h2, h3, h4] <;> omega

/-- Arts. 2(11) and 6(1): spawning stock biomass below BPA. -/
def Advice.belowBpa (a : Advice) : Bool := decide (a.ssb < a.bpa)

/-- Arts. 2(10) and 6(2): spawning stock biomass below BLIM. -/
def Advice.belowBlim (a : Advice) : Bool := decide (a.ssb < a.blim)

/-- Arts. 2(10) and 2(11): a stock below BLIM is below BPA. -/
theorem belowBlim_belowBpa (a : Advice) (h : a.wellFormed = true) (hb : a.belowBlim = true) :
    a.belowBpa = true := by
  simp only [Advice.wellFormed, Advice.belowBlim, Advice.belowBpa, decide_eq_true_eq] at *
  omega

/-- Art. 2(3): `a` is at least as far from its FMSY point value as `b`, by the ratio F / FMSY. -/
def Advice.atLeastAsFar (a b : Advice) : Bool := decide (b.fPrev * a.fmsy ≤ a.fPrev * b.fmsy)

/-- Art. 2(3): the most vulnerable stock among the advice for the stocks concerned. -/
def mostVulnerable : List Advice → Option Advice
  | [] => none
  | a :: rest =>
    match mostVulnerable rest with
    | none => some a
    | some b => if a.atLeastAsFar b then some a else some b

/-- Art. 2(3): the most vulnerable stock is one of the stocks concerned. -/
theorem mostVulnerable_mem : ∀ (l : List Advice) (a : Advice), mostVulnerable l = some a → a ∈ l
  | [], _, h => by simp [mostVulnerable] at h
  | x :: rest, a, h => by
    simp only [mostVulnerable] at h
    cases hr : mostVulnerable rest with
    | none => simp only [hr, Option.some.injEq] at h; subst h; simp
    | some b =>
      simp only [hr] at h
      by_cases hc : x.atLeastAsFar b = true
      · simp [hc] at h; subst h; simp
      · simp [hc] at h; subst h; exact List.mem_cons_of_mem _ (mostVulnerable_mem rest _ hr)

/-- Art. 2(3): with at least one stock assessed, a most vulnerable stock exists. -/
theorem mostVulnerable_isSome (a : Advice) (l : List Advice) :
    (mostVulnerable (a :: l)).isSome = true := by
  simp only [mostVulnerable]
  cases mostVulnerable l with
  | none => rfl
  | some b => dsimp only; split <;> rfl

/-! ## Application dates, Art. 21 -/

/-- Art. 21: publication in the Official Journal (OJ L 172, 26.6.2019). -/
def published : Date := ⟨2019, 6, 26⟩

/-- Art. 21, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date := ⟨2019, 7, 16⟩

/-- Art. 21: the twentieth day following publication on 26 June 2019 is 16 July 2019 (the date
    also used in Arts. 15(2)(a) and 18(2)). -/
theorem entryIntoForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForceDate := by
  decide

/-- Art. 21, third paragraph: Art. 7 applies from 1 January 2020. -/
def art7From : Date := ⟨2020, 1, 1⟩

/-- Art. 21, second paragraph: Art. 4 and Art. 6(1) apply from 1 January 2025; Art. 4(1): the
    target fishing mortality is to be reached by 1 January 2025 at the latest. -/
def art4From : Date := ⟨2025, 1, 1⟩

/-- Art. 21: entry into force, then Art. 7, then Arts. 4 and 6(1). -/
theorem application_order : entryIntoForceDate < art7From ∧ art7From < art4From := by decide

/-! ## Targets and safeguards, Arts. 4 and 6 -/

/-- Art. 4(5)(a) to (c): grounds for setting effort above the range of FMSY. -/
inductive AboveRangeGround where
  /-- Art. 4(5)(a): necessary for the Art. 3 objectives in mixed fisheries. -/
  | mixedFisheries
  /-- Art. 4(5)(b): necessary to avoid serious harm from intra- or inter-species dynamics. -/
  | stockDynamics
  /-- Art. 4(5)(c): to limit year-to-year variations to not more than 20 %. -/
  | limitVariation
  deriving DecidableEq, Repr

/-- Art. 4(5)(c): the effort differs from the previous year's by at most 20 %. -/
def variationWithin20 (prev next : Nat) : Bool :=
  decide (100 * next ≤ 120 * prev ∧ 80 * prev ≤ 100 * next)

/-- Arts. 4(3) to 4(5) and 6(1): a Council decision on maximum allowable fishing effort for one
    fishing effort group. -/
structure EffortDecision where
  /-- Fishing mortality of the most vulnerable stock consistent with the effort (thousandths). -/
  fResulting : Nat
  /-- Maximum allowable effort of the previous year, in fishing days. -/
  prevEffort : Nat
  /-- Maximum allowable effort set, in fishing days. -/
  effort : Nat
  /-- Art. 4(5): the ground relied on for an effort above the range, if any. -/
  ground : Option AboveRangeGround
  /-- Art. 4(5)(a) and (b): the best available scientific advice or evidence shows necessity. -/
  groundSupported : Bool
  deriving DecidableEq, Repr

/-- Arts. 4(3) to 4(5) and 6(1): the decision is lawful, given the advice for the most vulnerable
    stock `mv` and the advice for all stocks concerned `all`. Below BPA (Art. 6(1)) the fishing
    mortality may not exceed the FMSY point value; otherwise it is within or below the range
    (Art. 4(3) and (4)), or above it on a ground of Art. 4(5), only if every stock is strictly
    above BPA. -/
def decisionLawful (mv : Advice) (all : List Advice) (d : EffortDecision) : Bool :=
  if all.any Advice.belowBpa then decide (d.fResulting ≤ mv.fmsy)
  else if d.fResulting ≤ mv.fUpper then true
  else
    all.all (fun a => decide (a.bpa < a.ssb)) &&
    match d.ground with
    | none => false
    | some .limitVariation => variationWithin20 d.prevEffort d.effort
    | some _ => d.groundSupported

/-- Art. 4(3): within the range of FMSY of the most vulnerable stock, with all stocks above BPA,
    the decision is lawful. -/
theorem within_range_lawful (mv : Advice) (all : List Advice) (d : EffortDecision)
    (hb : all.any Advice.belowBpa = false) (hr : mv.inRange d.fResulting = true) :
    decisionLawful mv all d = true := by
  simp only [Advice.inRange, decide_eq_true_eq] at hr
  simp [decisionLawful, hb, hr.2]

/-- Arts. 4(4) and 6(1): effort consistent with a fishing mortality not above FLOWER is always
    lawful. -/
theorem below_range_lawful (mv : Advice) (all : List Advice) (d : EffortDecision)
    (hw : mv.wellFormed = true) (hf : d.fResulting ≤ mv.fLower) :
    decisionLawful mv all d = true := by
  simp only [Advice.wellFormed, decide_eq_true_eq] at hw
  unfold decisionLawful
  split
  · simp only [decide_eq_true_eq]; omega
  · simp only [ite_eq_left_iff]; omega

/-- Arts. 4(5) and 6(1): if any stock concerned is below BPA, the effort can never correspond to
    a fishing mortality above the range of FMSY, whatever ground is invoked. -/
theorem belowBpa_no_aboveRange (mv : Advice) (all : List Advice) (d : EffortDecision)
    (hw : mv.wellFormed = true) (hb : all.any Advice.belowBpa = true)
    (h : decisionLawful mv all d = true) : d.fResulting ≤ mv.fUpper := by
  simp only [Advice.wellFormed, decide_eq_true_eq] at hw
  simp only [decisionLawful, hb, ite_true, decide_eq_true_eq] at h
  omega

/-- Art. 4(5)(c): relying on the variation ground, the year-to-year change is at most 20 %. -/
theorem limitVariation_bounded (mv : Advice) (all : List Advice) (d : EffortDecision)
    (hb : all.any Advice.belowBpa = false) (hf : mv.fUpper < d.fResulting)
    (hg : d.ground = some .limitVariation) (h : decisionLawful mv all d = true) :
    100 * d.effort ≤ 120 * d.prevEffort ∧ 80 * d.prevEffort ≤ 100 * d.effort := by
  have hn : ¬ d.fResulting ≤ mv.fUpper := by omega
  simp only [decisionLawful, hb, hn, hg, ite_false, Bool.false_eq_true, variationWithin20,
    Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 4(5): non-vacuity witness, a lawful decision above the range of FMSY exists. -/
theorem aboveRange_witness : ∃ (mv : Advice) (all : List Advice) (d : EffortDecision),
    mv.fUpper < d.fResulting ∧ decisionLawful mv all d = true :=
  ⟨⟨900, 300, 450, 600, 4000, 3000, 2000⟩, [⟨900, 300, 450, 600, 4000, 3000, 2000⟩],
    ⟨700, 1000, 850, some .limitVariation, false⟩, by decide⟩

/-- Art. 4(5)(a): counterexample, the 20 % limit of point (c) does not bind a decision relying
    on point (a) or (b): a lawful decision may cut effort by half. -/
theorem mixedFisheries_no_variation_cap : ∃ (mv : Advice) (all : List Advice) (d : EffortDecision),
    decisionLawful mv all d = true ∧ variationWithin20 d.prevEffort d.effort = false :=
  ⟨⟨900, 300, 450, 600, 4000, 3000, 2000⟩, [⟨900, 300, 450, 600, 4000, 3000, 2000⟩],
    ⟨700, 1000, 500, some .mixedFisheries, true⟩, by decide⟩

/-- Art. 4(5): a stock exactly at BPA is not "above the BPA": no effort above the range. -/
theorem atBpa_no_aboveRange (mv : Advice) (d : EffortDecision) (h : mv.ssb = mv.bpa)
    (hf : mv.fUpper < d.fResulting) : decisionLawful mv [mv] d = false := by
  have hn : ¬ d.fResulting ≤ mv.fUpper := by omega
  have h1 : ¬ mv.ssb < mv.bpa := by omega
  have h2 : ¬ mv.bpa < mv.ssb := by omega
  simp [decisionLawful, Advice.belowBpa, hn, h1, h2]

/-- Art. 4(5): without a ground, effort above the range is never lawful. -/
theorem aboveRange_needs_ground (mv : Advice) (all : List Advice) (d : EffortDecision)
    (hw : mv.wellFormed = true) (hf : mv.fUpper < d.fResulting) (hg : d.ground = none) :
    decisionLawful mv all d = false := by
  simp only [Advice.wellFormed, decide_eq_true_eq] at hw
  have hn : ¬ d.fResulting ≤ mv.fUpper := by omega
  unfold decisionLawful
  split
  · simp only [decide_eq_false_iff_not]; omega
  · simp [hg]

/-- Art. 6: the safeguard level reached by the advice for the stocks concerned. -/
inductive SafeguardLevel where
  | none
  /-- Art. 6(1): spawning stock biomass of a stock below BPA. -/
  | belowBpa
  /-- Art. 6(2): spawning stock biomass of a stock below BLIM. -/
  | belowBlim
  deriving DecidableEq, Repr

/-- Arts. 6(1) and 6(2): the safeguard level, the most serious one reached by any stock. -/
def safeguardLevel (all : List Advice) : SafeguardLevel :=
  if all.any Advice.belowBlim then .belowBlim
  else if all.any Advice.belowBpa then .belowBpa
  else .none

/-- Art. 6(2) and 6(3): remedial measures. -/
inductive RemedialMeasure where
  /-- Arts. 6(1) and 6(2): reduction of maximum allowable fishing effort. -/
  | effortReduction
  /-- Art. 6(2): suspension of the targeted fishery for the stocks concerned. -/
  | suspendTargetedFishery
  /-- Art. 6(3)(a): measures under Arts. 7, 8 and 11 to 14. -/
  | planMeasures
  /-- Art. 6(3)(b): emergency measures under Arts. 12 and 13 of Regulation 1380/2013. -/
  | emergencyMeasures
  deriving DecidableEq, Repr

/-- Arts. 6(1) to 6(3): the measures the text expressly names at each level. Suspension of the
    targeted fishery is named only below BLIM. -/
def measureNamed : SafeguardLevel → RemedialMeasure → Bool
  | .none, _ => false
  | .belowBpa, .suspendTargetedFishery => false
  | .belowBpa, _ => true
  | .belowBlim, _ => true

/-- Art. 6(2): "further" measures: every measure named below BPA is still named below BLIM. -/
theorem measures_escalate (m : RemedialMeasure) (h : measureNamed .belowBpa m = true) :
    measureNamed .belowBlim m = true := by
  cases m <;> simp_all [measureNamed]

/-- Arts. 6(1) and 6(2): one stock below BLIM triggers the BLIM safeguard. -/
theorem safeguard_blim (a : Advice) (l : List Advice) (h : a.belowBlim = true) :
    safeguardLevel (a :: l) = .belowBlim := by
  simp [safeguardLevel, h]

/-- Art. 4(6) and Art. 12: the basis of management of a stock. -/
inductive ManagementBasis where
  /-- Art. 4: ranges of FMSY. -/
  | fmsyRanges
  /-- Art. 12(1): precautionary approach (Art. 4(1)(8) of Regulation 1380/2013). -/
  | precautionary
  deriving DecidableEq, Repr

/-- Arts. 4(6) and 12(1): stocks of Art. 1(2) without ranges of FMSY, and the by-catch and
    data-poor stocks of Art. 1(3), are managed under the precautionary approach. -/
def managementBasis (c : StockCategory) (rangesAvailable : Bool) : ManagementBasis :=
  if c == .concerned && rangesAvailable then .fmsyRanges else .precautionary

/-! ## Fishing effort regime, Art. 7 and Annex I -/

/-- Annex I: trawl gear (TBB, OTB, PTB, TBN, TBS, TB, OTM, PTM, TMS, TM, OTT, OT, PT, TX, OTP,
    TSP), in the gear types of Regulation 2019/1241. -/
def isTrawl : TechnicalMeasures.Gear → Bool
  | .bottomTrawl | .beamTrawl | .pelagicTrawl => true
  | _ => false

/-- Annex I: the two geographical areas. -/
inductive Area where
  /-- GFCM sub-areas 1-2-5-6-7. -/
  | med1
  /-- GFCM sub-areas 8-9-10-11. -/
  | med2
  deriving DecidableEq, Repr

/-- Annex I: the area of a GSA of the western Mediterranean. -/
def areaOf : Nat → Option Area
  | 1 | 2 | 5 | 6 | 7 => some .med1
  | 8 | 9 | 10 | 11 => some .med2
  | _ => none

/-- Arts. 2(1) and 7(1), Annex I: every GSA of the western Mediterranean lies in an Annex I area. -/
theorem areaOf_westernMed : westernMedGsas.all (fun g => (areaOf g).isSome) = true := by decide

/-- Art. 2(13) and Annex I: stock groups. -/
inductive StockGroup where
  /-- Annex I, A): red mullet, hake, deep-water rose shrimp and Norway lobster, continental
      shelf and upper slope. -/
  | eff1
  /-- Annex I, B): blue and red shrimp and giant red shrimp, deep waters. -/
  | eff2
  deriving DecidableEq, Repr

/-- Annex I: the stock group of each species. -/
def Species.stockGroup : Species → StockGroup
  | .blueAndRedShrimp | .giantRedShrimp => .eff2
  | _ => .eff1

/-- Annex I: the stocks listed for each stock group and area, as written. -/
def StockGroup.lists : StockGroup → Area → Species → Nat → Bool
  | .eff1, .med1, .redMullet, g => [1, 5, 6, 7].contains g
  | .eff1, .med1, .hake, g => [1, 5, 6, 7].contains g
  | .eff1, .med1, .deepWaterRoseShrimp, g => [1, 5, 6].contains g
  | .eff1, .med1, .norwayLobster, g => [5, 6].contains g
  | .eff1, .med2, .redMullet, g => [9, 10, 11].contains g
  | .eff1, .med2, .hake, g => [9, 10, 11].contains g
  | .eff1, .med2, .deepWaterRoseShrimp, g => [9, 10, 11].contains g
  | .eff1, .med2, .norwayLobster, g => [9, 10].contains g
  | .eff2, .med1, .blueAndRedShrimp, g => [1, 5, 6, 7].contains g
  | .eff2, .med2, .giantRedShrimp, g => [9, 10, 11].contains g
  | _, _, _, _ => false

/-- Annex I: length categories by overall length. -/
inductive LengthClass where
  /-- Under 12 m. -/
  | tr1
  /-- 12 m to under 18 m. -/
  | tr2
  /-- 18 m to under 24 m. -/
  | tr3
  /-- 24 m and over. -/
  | tr4
  deriving DecidableEq, Repr

/-- Annex I: the length category of a vessel of overall length `cm` centimetres. -/
def lengthClass (cm : Nat) : LengthClass :=
  if cm < 1200 then .tr1 else if cm < 1800 then .tr2 else if cm < 2400 then .tr3 else .tr4

/-- Art. 2(12) and Annex I: a fishing effort group. -/
structure EffortGroup where
  group : StockGroup
  area : Area
  length : LengthClass
  deriving DecidableEq, Repr

/-- Annex I: the fishing effort group code, e.g. `EFF1/MED1_TR2` (generated systematically). -/
def EffortGroup.code (e : EffortGroup) : String :=
  let g := match e.group with | .eff1 => "EFF1" | .eff2 => "EFF2"
  let a := match e.area with | .med1 => "MED1" | .med2 => "MED2"
  let l := match e.length with | .tr1 => "TR1" | .tr2 => "TR2" | .tr3 => "TR3" | .tr4 => "TR4"
  g ++ "/" ++ a ++ "_" ++ l

/-- Art. 7(1) and Annex I: the fishing effort group of a vessel using gear `g` in GSA `gsa`, of
    overall length `cm`, fishing stock group `sg`; none if outside the effort regime. -/
def effortGroup (g : TechnicalMeasures.Gear) (gsa cm : Nat) (sg : StockGroup) :
    Option EffortGroup :=
  if isTrawl g then (areaOf gsa).map (fun a => ⟨sg, a, lengthClass cm⟩) else none

/-- Art. 7(1): only trawlers are in the effort regime (other gear only under Art. 7(5)). -/
theorem effortGroup_trawl {g : TechnicalMeasures.Gear} {gsa cm : Nat} {sg : StockGroup}
    {e : EffortGroup} (h : effortGroup g gsa cm sg = some e) : isTrawl g = true := by
  unfold effortGroup at h
  by_cases ht : isTrawl g
  · exact ht
  · simp [ht] at h

/-- Annex I: vessels of 24 m and over are always in TR4. -/
theorem lengthClass_tr4 {cm : Nat} (h : 2400 ≤ cm) : lengthClass cm = .tr4 := by
  unfold lengthClass
  have h1 : ¬ cm < 1200 := by omega
  have h2 : ¬ cm < 1800 := by omega
  have h3 : ¬ cm < 2400 := by omega
  simp [h1, h2, h3]

/-- Annex I against Art. 1(2)(e): Norway lobster in GSA 11 is a stock concerned but is not
    listed in the MED2 stock group of Annex I (which lists GSAs 9 and 10). -/
theorem annexI_nephrops_gsa11 :
    (stockOf .norwayLobster 11).isSome = true ∧
      StockGroup.lists .eff1 .med2 .norwayLobster 11 = false := by decide

/-- Art. 7: the effort rule applicable in a calendar year. -/
inductive EffortRule where
  /-- Before 2020: Art. 7 does not yet apply (Art. 21). -/
  | notYet
  /-- Art. 7(3)(a): first year of implementation. -/
  | firstYear
  /-- Art. 7(3)(b): second to fifth year. -/
  | phaseIn
  /-- Arts. 4 and 7(2): from 2025, effort set within the ranges of FMSY. -/
  | fmsyTargets
  deriving DecidableEq, Repr

/-- Arts. 7(3) and 21: the rule for year `y` (the first year of implementation is 2020). -/
def effortRule (y : Nat) : EffortRule :=
  if y < 2020 then .notYet
  else if y = 2020 then .firstYear
  else if y ≤ 2024 then .phaseIn
  else .fmsyTargets

/-- Arts. 4(1), 7(3) and 21: the five transitional years end when Art. 4 starts to apply. -/
theorem effortRule_2024_2025 :
    effortRule 2024 = .phaseIn ∧ effortRule 2025 = .fmsyTargets ∧
      art4From = ⟨2025, 1, 1⟩ := by decide

/-- Art. 7(4): the baseline, average fishing days of 2015, 2016 and 2017 (rounded down). -/
def baseline (e2015 e2016 e2017 : Nat) : Nat := (e2015 + e2016 + e2017) / 3

/-- Art. 7(3)(a): effort already reduced by more than 20 % during the baseline period. -/
def reducedOver20 (start finish : Nat) : Bool := decide (100 * finish < 80 * start)

/-- Art. 7(3)(a): maximum allowable effort of the first year (2020): the baseline less 10 %,
    unless effort in the GSA was already reduced by more than 20 % in the baseline period. -/
def firstYearEffort (base : Nat) (alreadyReduced : Bool) : Nat :=
  if alreadyReduced then base else base * 90 / 100

/-- Art. 7(3)(a): the first-year effort never exceeds the baseline. -/
theorem firstYearEffort_le (base : Nat) (r : Bool) : firstYearEffort base r ≤ base := by
  unfold firstYearEffort; split <;> omega

/-- Art. 7(3)(b): efforts of the second to fifth years are lawful: at most four years, each
    at most the first-year level and reduced by at most 30 % of it. -/
def phaseInLawful (year1 : Nat) (later : List Nat) : Bool :=
  decide (later.length ≤ 4) && later.all (fun e => decide (e ≤ year1 ∧ 70 * year1 ≤ 100 * e))

/-- Art. 7(3): over the five years, effort is never below 63 % of the baseline (90 % times 70 %),
    up to rounding, when the 10 % first-year reduction applied. -/
theorem phaseIn_floor (base e : Nat) (later : List Nat) (he : e ∈ later)
    (h : phaseInLawful (firstYearEffort base false) later = true) :
    6300 * base ≤ 10000 * e + 7000 := by
  simp only [phaseInLawful, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  have := (h.2 e he).2
  simp only [firstYearEffort, Bool.false_eq_true, ite_false] at this
  omega

/-- Art. 7(3): the effort of every transitional year is at most the baseline. -/
theorem phaseIn_le_baseline (base e : Nat) (r : Bool) (later : List Nat) (he : e ∈ later)
    (h : phaseInLawful (firstYearEffort base r) later = true) : e ≤ base := by
  simp only [phaseInLawful, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  have := (h.2 e he).1
  have := firstYearEffort_le base r
  omega

/-! ## Obligations of the Member States, Art. 9 -/

/-- Art. 9(2): the allocation method follows the criteria of Art. 17 of Regulation 1380/2013
    (`Quotas.AllocationMethod`, transparent and objective, with environmental, social and economic
    criteria, the Commission informed). -/
def allocationLawful (m : Quotas.AllocationMethod) : Bool := m.lawful

/-- Art. 9(3): a transfer of fishing days between fishing effort groups of a Member State. -/
structure Transfer where
  source : EffortGroup
  target : EffortGroup
  /-- Fishing days given up by the source group. -/
  days : Nat
  /-- Conversion factor, in basis points. -/
  factorBp : Nat
  /-- The factor is supported by the best available scientific advice. -/
  factorSupported : Bool
  deriving DecidableEq, Repr

/-- Art. 9(3): the transfer is between different groups of the same area, with a supported
    conversion factor. -/
def Transfer.lawful (t : Transfer) : Bool :=
  t.source.area == t.target.area && t.source != t.target && t.factorSupported

/-- Art. 9(3): the fishing days received by the target group (rounded down). -/
def Transfer.received (t : Transfer) : Nat := t.days * t.factorBp / 10000

/-- Art. 9(3): with a factor not above 1, the target never receives more days than given up. -/
theorem received_le (t : Transfer) (h : t.factorBp ≤ 10000) : t.received ≤ t.days := by
  unfold Transfer.received
  have : t.days * t.factorBp ≤ t.days * 10000 := Nat.mul_le_mul_left _ h
  exact Nat.div_le_of_le_mul (by omega)

/-- Art. 9(3): transfers between MED1 and MED2 are never lawful. -/
theorem transfer_other_area (t : Transfer) (h : t.source.area ≠ t.target.area) :
    t.lawful = false := by
  simp [Transfer.lawful, h]

/-- Art. 9(3): the exchanged days and factor are made available not later than 10 working days
    after the transfer (day number). -/
def transferNoticeDeadline (hol : List Date) (transfer : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol transfer.toDays 10

/-- Art. 9(3): the notice deadline is at least 10 calendar days after the transfer. -/
theorem transferNoticeDeadline_ge (hol : List Date) (d : Date) :
    d.toDays + 10 ≤ transferNoticeDeadline hol d :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol _ 10

/-- Art. 9(4): maximum hours of trawling per fishing day, 15, or up to 18 with the transit
    derogation of the second subparagraph. -/
def maxHoursPerDay (transitDerogation : Bool) : Nat := if transitDerogation then 18 else 15

/-- Art. 9(4): a week of trawling (hours per fishing day) is lawful: no day above the daily
    maximum and five fishing days at most, or an equivalent weekly total. -/
def trawlWeekLawful (transitDerogation : Bool) (hours : List Nat) : Bool :=
  hours.all (fun h => decide (h ≤ maxHoursPerDay transitDerogation)) &&
    (decide (hours.length ≤ 5) || decide (hours.sum ≤ 5 * maxHoursPerDay transitDerogation))

/-- Art. 9(4): a fishing day of more than 18 hours is never lawful. -/
theorem trawl_day_cap (d : Bool) (hours : List Nat) (h : trawlWeekLawful d hours = true)
    (x : Nat) (hx : x ∈ hours) : x ≤ 18 := by
  simp only [trawlWeekLawful, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  have := h.1 x hx
  unfold maxHoursPerDay at this
  split at this <;> omega

/-- Art. 9(5): half fishing days deducted from each stock group's allocation for one fishing day,
    according to whether the vessel fished two stock groups that day. -/
def halfDaysDeducted (twoGroups : Bool) : Nat := if twoGroups then 1 else 2

/-- Art. 9(5): whatever the number of stock groups, one fishing day in total is deducted. -/
theorem deduction_one_day (twoGroups : Bool) :
    (if twoGroups then 2 * halfDaysDeducted true else halfDaysDeducted false) = 2 := by
  cases twoGroups <;> rfl

/-- Art. 9(7): capacity of the fishing authorisations, in GT and kW. -/
structure Capacity where
  gt : Nat
  kw : Nat
  deriving DecidableEq, Repr

/-- Art. 9(7): total capacity is not increased during the plan. -/
def capacityLawful (initial current : Capacity) : Bool :=
  decide (current.gt ≤ initial.gt ∧ current.kw ≤ initial.kw)

/-- Art. 9(8): first vessel lists within three months after entry into force. -/
def firstVesselListDeadline : Date := entryIntoForceDate.addMonths 3

/-- Art. 9(8): first lists by 16 October 2019. -/
theorem firstVesselListDeadline_eq : firstVesselListDeadline = ⟨2019, 10, 16⟩ := by decide

/-- Art. 9(8): subsequent lists not later than 30 November each year. -/
def annualVesselListDeadline (y : Nat) : Date := ⟨y, 11, 30⟩

/-! ## Effort data, Art. 10 and Annex II -/

/-- Annex II: content of the monthly fishing effort declaration. -/
structure EffortDeclaration where
  /-- Annex II (1): alpha-3 ISO code of the flag Member State. -/
  memberState : String
  /-- Annex II (2): fishing effort group code of Annex I. -/
  group : EffortGroup
  /-- Annex II (3): start of the month reported. -/
  periodStart : Date
  /-- Annex II (3): end of the month reported. -/
  periodEnd : Date
  /-- Annex II (4): total number of fishing days. -/
  fishingDays : Nat
  deriving DecidableEq, Repr

/-- Art. 10(2) and Annex II: the declaration covers one calendar month and is well formed. -/
def EffortDeclaration.wellFormed (d : EffortDeclaration) : Bool :=
  d.memberState.length == 3 && d.periodStart.day == 1 &&
    d.periodEnd.year == d.periodStart.year && d.periodEnd.month == d.periodStart.month &&
    d.periodEnd.day == daysInMonth d.periodStart.year d.periodStart.month

/-- Art. 10(3): data for month `m` of year `y` are due before the 15th of the following month,
    so by the 14th. -/
def effortDataDeadline (y m : Nat) : Date :=
  let n := (⟨y, m, 1⟩ : Date).addMonths 1
  ⟨n.year, n.month, 14⟩

/-- Art. 10(3): December data are due by 14 January of the next year. -/
theorem effortDataDeadline_december : effortDataDeadline 2025 12 = ⟨2026, 1, 14⟩ := by decide

/-! ## Closure areas, Art. 11 -/

/-- Art. 11(1): the use of trawls is prohibited at a position `distTenthsNm` tenths of a nautical
    mile from the coast with depth `depthM` metres, during the three closure months. -/
def trawlProhibited (distTenthsNm depthM : Nat) (inClosureMonths : Bool) : Bool :=
  inClosureMonths && decide (distTenthsNm ≤ 60) && decide (depthM ≤ 100)

/-- Art. 11(1): areas deeper than the 100 m isobath are never closed under Art. 11(1). -/
theorem deep_never_closed (dist depth : Nat) (c : Bool) (h : 100 < depth) :
    trawlProhibited dist depth c = false := by
  have : ¬ depth ≤ 100 := by omega
  simp [trawlProhibited, this]

/-- Art. 11(1): beyond six nautical miles there is no closure under Art. 11(1). -/
theorem offshore_never_closed (dist depth : Nat) (c : Bool) (h : 60 < dist) :
    trawlProhibited dist depth c = false := by
  have : ¬ dist ≤ 60 := by omega
  simp [trawlProhibited, this]

/-- Art. 11(1): outside the closure months there is no closure under Art. 11(1). -/
theorem open_months (dist depth : Nat) : trawlProhibited dist depth false = false := rfl

/-- Art. 11(1): closer to the coast and shallower waters are closed too. -/
theorem closure_mono {d1 d2 z1 z2 : Nat} {c : Bool} (hd : d1 ≤ d2) (hz : z1 ≤ z2)
    (h : trawlProhibited d2 z2 c = true) : trawlProhibited d1 z1 c = true := by
  simp only [trawlProhibited, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨⟨h.1.1, by omega⟩, by omega⟩

/-- Art. 11(1): the closure months set by a Member State: three distinct calendar months. -/
def closureMonthsValid (months : List Nat) : Bool :=
  months.length == 3 && decide months.Nodup && months.all (fun m => decide (1 ≤ m ∧ m ≤ 12))

/-- Art. 11(1): three consecutive months starting in month `m` ("consecutively"). -/
def consecutiveMonths (m : Nat) : List Nat := [m, m % 12 + 1, (m + 1) % 12 + 1]

/-- Art. 11(2): the derogation is lawful if justified by geographical constraints and, in each
    GSA, catches of juvenile hake (before, after) fall by at least 20 %. -/
def art11_2Lawful (geographicalConstraint : Bool) (perGsa : List (Nat × Nat)) : Bool :=
  geographicalConstraint && perGsa.all (fun p => decide (100 * p.2 ≤ 80 * p.1))

/-- Art. 11(2): without geographical constraints the derogation is never lawful. -/
theorem art11_2_needs_constraint (l : List (Nat × Nat)) : art11_2Lawful false l = false := rfl

/-- Art. 11(3): a specimen of total length `mm` is juvenile, below the Mediterranean minimum
    conservation reference size of Annex IX to Regulation 2019/1241. -/
def juvenile (s : TechnicalMeasures.Species) (mm : Nat) : Bool :=
  TechnicalMeasures.belowMcrs (TechnicalMeasures.mcrsMediterranean s) [(.totalLength, mm)]

/-- Art. 11(3): the Member States establish the other closure areas by 17 July 2021. -/
def otherClosureAreasDeadline : Date := ⟨2021, 7, 17⟩

/-- Art. 11(5): the Commission adopts delegated acts where the areas affect vessels of several
    Member States. -/
def commissionEmpowered (memberStatesAffected : Nat) : Bool := decide (2 ≤ memberStatesAffected)

/-! ## Regionalisation, review and delegation, Arts. 15 to 18 -/

/-- Art. 15(2)(a): first joint recommendations not later than 12 months after 16 July 2019. -/
def firstJointRecommendationDeadline : Date := entryIntoForceDate.addMonths 12

/-- Art. 15(2)(a): that is 16 July 2020. -/
theorem firstJointRecommendationDeadline_eq :
    firstJointRecommendationDeadline = ⟨2020, 7, 16⟩ := by decide

/-- Art. 15(2)(b): joint recommendations for measures applying in year `y` by 1 July of `y - 1`. -/
def jointRecommendationDeadline (y : Nat) : Date := ⟨y - 1, 7, 1⟩

/-- Art. 17(2): the `k`-th Commission report (k = 0 for the first) is due by 17 July of
    2024 + 3k. -/
def reportDeadline (k : Nat) : Date := ⟨2024 + 3 * k, 7, 17⟩

/-- Art. 17(2): reports come every three years, in order. -/
theorem reportDeadline_lt (k : Nat) : reportDeadline k < reportDeadline (k + 1) := by
  have hv : ∀ y : Nat, 1 ≤ y → (⟨y, 7, 17⟩ : Date).Valid := fun y hy => by
    refine ⟨hy, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth]
  apply Date.toDays_lt_of_key_lt (hv _ (by omega)) (hv _ (by omega))
  simp only [Date.key]; omega

/-- Art. 18(2): the delegation runs for five years from 16 July 2019; `periodEnd k` is the end
    of the `k`-th period (k = 0 first), each tacitly extended for an identical duration. -/
def periodEnd (k : Nat) : Date := entryIntoForceDate.addMonths (60 * (k + 1))

/-- Art. 18(2): the first period ends on 16 July 2024. -/
theorem periodEnd_zero : periodEnd 0 = ⟨2024, 7, 16⟩ := by decide

/-- Art. 18(2): the Commission's report on the delegation is due nine months before the end of
    the first period. -/
def delegationReportDeadline : Date := entryIntoForceDate.addMonths 51

/-- Art. 18(2): the report was due by 16 October 2023. -/
theorem delegationReportDeadline_eq : delegationReportDeadline = ⟨2023, 10, 16⟩ := by decide

/-- Art. 18(2): Parliament or Council may oppose the extension until three months before the end
    of the `k`-th period. -/
def oppositionDeadline (k : Nat) : Date := entryIntoForceDate.addMonths (60 * (k + 1) - 3)

/-- Art. 18(6): end of the objection period for a delegated act notified on `notified`: two
    months, extended by two months at the initiative of Parliament or Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-! ## European Maritime and Fisheries Fund, Arts. 19 and 20 -/

/-- Art. 19: temporary cessation measures adopted to achieve the plan's objectives count as
    temporary cessation under Art. 33(1)(a) and (c) of Regulation 508/2014. -/
def temporaryCessationEligible (adoptedForPlan : Bool) : Bool := adoptedForPlan

/-- Art. 20: Art. 34(4) and (4a) of Regulation 508/2014: permanent cessation support until
    31 December 2017, or, for measures adopted for this plan, for expenditure from entry into
    force of Regulation 2019/1022. -/
def permanentCessationEligible (expenditure : Date) (adoptedForPlan : Bool) : Bool :=
  decide (expenditure ≤ ⟨2017, 12, 31⟩) || (adoptedForPlan && decide (entryIntoForceDate ≤ expenditure))

/-- Art. 20: in 2020 only cessation adopted for the plan is eligible. -/
theorem permanentCessation_2020 :
    permanentCessationEligible ⟨2020, 6, 1⟩ true = true ∧
      permanentCessationEligible ⟨2020, 6, 1⟩ false = false := by decide

end EuLaw.Fisheries.WesternMediterranean
