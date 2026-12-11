import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Fisheries.LandingObligation
import EuLawLean.Fisheries.Control
import EuLawLean.Fisheries.WesternWaters

/-!
# Regulation (EU) 2016/1139: multiannual plan for cod, herring and sprat in the Baltic Sea

Regulation (EU) 2016/1139 of the European Parliament and of the Council of 6 July 2016
establishing a multiannual plan for the stocks of cod, herring and sprat in the Baltic Sea and the
fisheries exploiting those stocks, amending Council Regulation (EC) No 2187/2005 and repealing
Council Regulation (EC) No 1098/2007 (OJ L 191, 15.7.2016, p. 1), ELI
<http://data.europa.eu/eli/reg/2016/1139/oj>.

Source: consolidated version 02016R1139-20240710 (10 July 2024), retrieved from CELLAR on
11 December 2026. It includes all five amending acts recorded by CELLAR, none of them later than
the consolidated version:
* M1, Regulation (EU) 2018/976: replaced Art. 1(1)(e) (Gulf of Bothnia herring) and deleted
  Art. 1(1)(f);
* M2, Regulation (EU) 2019/472 (Western Waters plan): replaced Arts. 2, 4 and 5, inserted
  Art. 4a and Art. 7(3), and deleted the Annexes;
* M3, Regulation (EU) 2019/1241 (technical measures): replaced Art. 8(1), introductory wording,
  and Art. 8(2);
* M4, Regulation (EU) 2020/1781: inserted Art. 1(3) (Atlantic salmon), the second subparagraph
  of Art. 7(1), Chapter VIa (Art. 8a) and Art. 14a, and replaced Art. 11(1) and Art. 14(a);
* M5, Regulation (EU) 2023/2842: replaced Art. 13 (margin of tolerance).
Pending proposals were not checked against their text; none is modelled.

Since M2 the Regulation contains no figures for the ranges of FMSY or the conservation reference
points: the former Annexes (ranges of FMSY in columns A and B, and the reference points) are
deleted, and Arts. 4(2) and 4a require those values to be requested from ICES or a similar
scientific body. They are therefore inputs here.

Units: fishing mortality F in thousandths (F = 0.25 is `250`); spawning stock biomass in tonnes;
catches on board in kilograms; vessel length in centimetres; probabilities in basis points.

## Checked figures and rules

* Art. 1(1): seven stocks: (a) cod in ICES subdivisions 22-24 (Western Baltic cod); (b) cod in
  25-32 (Eastern Baltic cod); (c) herring in 25, 26, 27, 28.2, 29 and 32 (Central Baltic
  herring); (d) herring in 28.1 (Gulf of Riga herring); (e) herring in 30-31 (Gulf of Bothnia
  herring); point (f) deleted; (g) herring in 22-24 (Western Baltic herring); (h) sprat in 22-32
  (Baltic sprat). Art. 1(2): by-catches of plaice, flounder, turbot and brill in 22-32 caught
  when fishing for those stocks. Art. 1(3): landing obligation details for Atlantic salmon in
  22-32.
* Art. 2: (1) pelagic stocks are those of points (c) to (h) of Art. 1(1) and any combination;
  (2) to (7) range of FMSY, MSY Flower, MSY Fupper, FMSY point value, lower and upper range;
  (8) Blim; (9) MSY Btrigger; (10) Member States concerned: Denmark, Germany, Estonia, Latvia,
  Lithuania, Poland, Finland and Sweden.
* Art. 4(1): target fishing mortality within the ranges of FMSY by 2020, maintained thereafter.
  Art. 4(3): the Council fixes fishing opportunities within the lower range of FMSY. Art. 4(4):
  they may be lower than the ranges. Art. 4(5): they may follow the upper range only if the stock
  is above MSY Btrigger and (a) it is necessary for the Art. 3 objectives in mixed fisheries,
  (b) it is necessary to avoid serious harm from intra- or inter-species stock dynamics, or
  (c) to limit variations between consecutive years to not more than 20 %. Art. 4(6): in any
  event less than a 5 % probability of the spawning stock biomass falling below Blim.
* Art. 4a: MSY Btrigger and Blim are requested from ICES or a similar body.
* Art. 5(1): below MSY Btrigger all appropriate remedial measures and, notwithstanding Art. 4(3),
  a fishing mortality reduced below the upper range of FMSY, taking into account the decrease in
  biomass. Art. 5(2): below Blim further remedial measures, which may include suspending the
  targeted fishery and the adequate reduction of fishing opportunities. Art. 5(3): emergency
  measures (Arts. 12 and 13 of Regulation 1380/2013) and measures under Arts. 7 and 8.
  Art. 5(4): choice by nature, seriousness, duration and repetition (not modelled).
* Arts. 4 and 5 have the same wording as Arts. 4(3) to (5), 4(7) and 8(1) to (3) of Regulation
  2019/472, which inserted them (M2): the harvest rule of `Fisheries.WesternWaters` is reused.
* Art. 6(1): delegated acts for plaice, flounder, turbot and brill when scientific advice
  indicates that remedial measures are needed: (a) gear characteristics, (b) gear use, (c) area
  closures, (d) time closures, (e) minimum conservation reference sizes, (f) other selectivity.
* Art. 7(1): delegated acts on (a) high-survival exemptions, (b) de minimis exemptions within
  Art. 15(5)(c) of Regulation 1380/2013, (c) catch documentation and (d) minimum conservation
  reference sizes; for Atlantic salmon only point (a). Art. 7(3): the landing obligation does not
  apply to recreational fishing, even where the Council sets limits for recreational fishermen.
* Art. 8(1): delegated technical measures (a) to (d) only insofar as not covered by Regulation
  2019/1241.
* Art. 8a: for Eastern Baltic cod, Western Baltic cod and Western Baltic herring: permanent
  cessation under an action plan under Art. 22(4) of Regulation 1380/2013 (1); support only if
  the action plan sets specific capacity reduction targets (2); the capacity ceiling decreases by
  the capacity withdrawn with public aid (4); the yearly average capacity 2015 to 2019 is
  communicated (6); no re-allocation of capacity before five years following withdrawal or
  before the stock has been above MSY Btrigger for three years, whichever occurs earlier (7).
* Art. 9(2): first joint recommendations not later than 21 July 2017, then 12 months after each
  evaluation under Art. 15; for measures concerning a calendar year, not later than 1 July of the
  previous year.
* Art. 11(1): prior notification (Art. 17(1) of Regulation 1224/2009) for masters of Union
  vessels of 8 metres or more retaining on board at least 250 kg of cod or 2 tonnes of pelagic
  stocks. Art. 11(2): at least one hour before the estimated time of arrival; the coastal Member
  State may permit an earlier entry into port.
* Art. 12: masters of Union vessels of 8 metres or more engaged in targeted fishing for cod keep
  a fishing logbook.
* Art. 13: until 10 January 2028, 20 % per species for unsorted landings, except in listed ports,
  where Art. 14(4)(a) of Regulation 1224/2009 applies (reused from `Fisheries.Control`).
* Art. 14: landing in a designated port (Art. 43 of Regulation 1224/2009) above 250 kg of cod or
  5 tonnes of pelagic stocks.
* Art. 15: evaluation report by 21 July 2019 and every five years thereafter.
* Art. 16(2): delegation for five years from 20 July 2016, tacitly extended for identical
  periods; report nine months before the end; opposition not later than three months before.
  Art. 16(6): objection period two months, extended by two months.
* Art. 17: temporary cessation to achieve the plan counts under Art. 33(1)(a) and (c) of
  Regulation 508/2014.
* Art. 18: inserted Art. 16a in Regulation 2187/2005: no fishing from 1 May to 31 October in
  three areas, except gillnets, entangling and trammel nets of mesh size of 157 mm or more, or
  drifting lines, with no other gear on board. Regulation 2187/2005 was repealed by Regulation
  2019/1241 (footnote to Art. 8(1)), so Art. 18 is spent.
* Art. 19: Regulation 1098/2007 repealed. Art. 20: entry into force on the fifth day following
  publication (15 July 2016), that is 20 July 2016, the start of the delegation of Art. 16(2).

## Assumptions

* Art. 5(1) "reduced below the upper range of FMSY, taking into account the decrease in biomass"
  is read, as in `Fisheries.WesternWaters`, as F at most the FMSY point value times SSB over MSY
  Btrigger; at SSB exactly equal to MSY Btrigger the ceiling is the FMSY point value.
* Art. 5(2) is a duty to adopt at least one further remedial measure; `Remedial.technical` of
  the reused model stands for the measures under Arts. 7 and 8 of this Regulation (Art. 5(3)(b)).
* MSY Btrigger is taken to be at least Blim; the text does not say so.
* Arts. 11(1) and 14: the cod and pelagic thresholds are separate (cod is not added to pelagic
  stocks); pelagic stocks of different points of Art. 1(1) are added ("any combination", Art.
  2(1)). "At least" (Art. 11) is inclusive; "above" (Art. 14) is strict.
* Art. 11(2): the notice is timely if given at least 60 minutes before arrival, or if the coastal
  Member State permitted an earlier entry.
* Art. 12 is modelled as a sufficient condition for the logbook duty; the general rule of
  Art. 14(1) of Regulation 1224/2009 is not modelled here.
* Art. 8a(7): re-allocation is allowed from the earlier of the two events; the three years above
  MSY Btrigger are an input (consecutive years per the scientific advice). Five years following
  withdrawal is the same calendar date five years later.
* Art. 16(2): periods run from 20 July 2016 to the same date five years later.
-/

namespace EuLaw.Fisheries.Baltic

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Stocks and scope, Art. 1 -/

/-- Art. 1: species named in the plan. -/
inductive Species where
  | cod
  | herring
  | sprat
  | plaice
  | flounder
  | turbot
  | brill
  | salmon
  | other
  deriving DecidableEq, Repr

/-- Art. 1: ICES subdivisions 22 to 32 of the Baltic Sea (28 split into 28.1 and 28.2). -/
inductive Subdivision where
  | sd22
  | sd23
  | sd24
  | sd25
  | sd26
  | sd27
  | sd28_1
  | sd28_2
  | sd29
  | sd30
  | sd31
  | sd32
  deriving DecidableEq, Repr

/-- Art. 1(1)(h), 1(2) and 1(3): all subdivisions 22 to 32. -/
def allSubdivisions : List Subdivision :=
  [.sd22, .sd23, .sd24, .sd25, .sd26, .sd27, .sd28_1, .sd28_2, .sd29, .sd30, .sd31, .sd32]

/-- Art. 1(1): the stocks concerned (point (f) was deleted by Regulation 2018/976). -/
inductive Stock where
  /-- Art. 1(1)(a): Western Baltic cod. -/
  | westernCod
  /-- Art. 1(1)(b): Eastern Baltic cod. -/
  | easternCod
  /-- Art. 1(1)(c): Central Baltic herring. -/
  | centralHerring
  /-- Art. 1(1)(d): Gulf of Riga herring. -/
  | rigaHerring
  /-- Art. 1(1)(e): Gulf of Bothnia herring. -/
  | bothniaHerring
  /-- Art. 1(1)(g): Western Baltic herring. -/
  | westernHerring
  /-- Art. 1(1)(h): Baltic sprat. -/
  | sprat
  deriving DecidableEq, Repr

/-- Art. 1(1): the point of the stock. -/
def Stock.point : Stock → Char
  | .westernCod => 'a'
  | .easternCod => 'b'
  | .centralHerring => 'c'
  | .rigaHerring => 'd'
  | .bothniaHerring => 'e'
  | .westernHerring => 'g'
  | .sprat => 'h'

/-- Art. 1(1): the species of the stock. -/
def Stock.species : Stock → Species
  | .westernCod | .easternCod => .cod
  | .centralHerring | .rigaHerring | .bothniaHerring | .westernHerring => .herring
  | .sprat => .sprat

/-- Art. 1(1): the ICES subdivisions of the stock. -/
def Stock.subdivisions : Stock → List Subdivision
  | .westernCod => [.sd22, .sd23, .sd24]
  | .easternCod => [.sd25, .sd26, .sd27, .sd28_1, .sd28_2, .sd29, .sd30, .sd31, .sd32]
  | .centralHerring => [.sd25, .sd26, .sd27, .sd28_2, .sd29, .sd32]
  | .rigaHerring => [.sd28_1]
  | .bothniaHerring => [.sd30, .sd31]
  | .westernHerring => [.sd22, .sd23, .sd24]
  | .sprat => allSubdivisions

/-- Art. 1(1): the seven stocks concerned, in text order. -/
def stocks : List Stock :=
  [.westernCod, .easternCod, .centralHerring, .rigaHerring, .bothniaHerring, .westernHerring,
    .sprat]

/-- Art. 1(1): seven stocks, and no point (f). -/
theorem stocks_count : stocks.length = 7 ∧ (stocks.map Stock.point).contains 'f' = false := by
  decide

/-- Art. 2(1): pelagic stocks are those of points (c) to (h) of Art. 1(1). -/
def Stock.pelagic (s : Stock) : Bool := decide ('c' ≤ s.point)

/-- Art. 2(1): the pelagic stocks are exactly the herring and sprat stocks. -/
theorem pelagic_iff_not_cod (s : Stock) : s.pelagic = true ↔ s.species ≠ .cod := by
  cases s <;> decide

/-- Art. 1(1): the stock concerned of a species in a subdivision, if any. -/
def stockOf (sp : Species) (sd : Subdivision) : Option Stock :=
  stocks.find? (fun s => s.species == sp && s.subdivisions.contains sd)

/-- Art. 1(1): cod, herring and sprat in every subdivision 22 to 32 belong to a stock concerned. -/
theorem stocks_cover :
    allSubdivisions.all (fun sd => (stockOf .cod sd).isSome && (stockOf .herring sd).isSome &&
      (stockOf .sprat sd).isSome) = true := by
  decide

/-- Art. 1(1): the stocks of one species do not overlap: a subdivision belongs to at most one
    stock of each species. -/
theorem stocks_disjoint :
    stocks.all (fun s => stocks.all (fun t => allSubdivisions.all (fun sd =>
      !(s.species == t.species && s.subdivisions.contains sd && t.subdivisions.contains sd) ||
        s == t))) = true := by
  decide

/-- Art. 1: the role of a catch under the plan. -/
inductive Role where
  /-- Art. 1(1): a stock concerned. -/
  | stockConcerned (s : Stock)
  /-- Art. 1(2): by-catch of plaice, flounder, turbot or brill (Art. 6). -/
  | flatfishBycatch
  /-- Art. 1(3): Atlantic salmon, landing obligation details only (Art. 7). -/
  | salmonLandingObligation
  /-- Outside the plan. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 1(2): plaice, flounder, turbot and brill. -/
def Species.flatfish : Species → Bool
  | .plaice | .flounder | .turbot | .brill => true
  | _ => false

/-- Art. 1(1) to (3): the role of a catch of species `sp` in subdivision `sd`, given whether the
    vessel was fishing for a stock concerned (Art. 1(2)). -/
def role (sp : Species) (sd : Subdivision) (fishingForStocks : Bool) : Role :=
  match stockOf sp sd with
  | some s => .stockConcerned s
  | none =>
    if sp.flatfish && fishingForStocks then .flatfishBycatch
    else if sp == .salmon then .salmonLandingObligation
    else .outside

/-- Art. 1(2): flatfish caught in a fishery not targeting the stocks concerned are outside the
    plan. -/
theorem flatfish_needs_target (sd : Subdivision) : role .turbot sd false = .outside := by
  cases sd <;> decide

/-- Art. 2(10): the Member States concerned. -/
def memberStatesConcerned : List String :=
  ["Denmark", "Germany", "Estonia", "Latvia", "Lithuania", "Poland", "Finland", "Sweden"]

/-- Art. 2(10): eight Member States concerned. -/
theorem memberStatesConcerned_count : memberStatesConcerned.length = 8 := rfl

/-! ## Targets and safeguards, Arts. 4, 4a and 5 (reusing the Western Waters rule) -/

/-- Art. 4(1): the ranges of FMSY are to be reached by 2020 and maintained thereafter. -/
def targetYear : Nat := 2020

/-- Arts. 4(3) to (6), 5(1) and 5(2): a decision fixing fishing opportunities for a stock of
    Art. 1(1) is lawful. Ranges (Art. 4(2)) and reference points (Art. 4a) are inputs. The
    wording is that of Arts. 4 and 8 of Regulation 2019/472, which inserted these Articles, so
    the Western Waters rule is reused. -/
def lawful (r : WesternWaters.FRanges) (p : WesternWaters.RefPoints) (g : WesternWaters.Grounds)
    (ssb : Nat) (d : WesternWaters.Decision) : Bool :=
  WesternWaters.lawful r p g ssb d

/-- Art. 4(5): an F above the FMSY point value requires the stock to be above MSY Btrigger and one
    of the grounds (a) to (c). -/
theorem upper_requires (r : WesternWaters.FRanges) (p : WesternWaters.RefPoints)
    (g : WesternWaters.Grounds) (ssb : Nat) (d : WesternWaters.Decision)
    (h : lawful r p g ssb d = true) (hf : r.fPoint < d.f) : p.bTrigger < ssb ∧ g.any = true :=
  WesternWaters.upper_requires r p g ssb d h hf

/-- Art. 4(6): a lawful decision keeps the probability of falling below Blim under 5 %. -/
theorem lawful_risk {r : WesternWaters.FRanges} {p : WesternWaters.RefPoints}
    {g : WesternWaters.Grounds} {ssb : Nat} {d : WesternWaters.Decision}
    (h : lawful r p g ssb d = true) : d.riskBelowBlimBp < 500 :=
  WesternWaters.lawful_risk h

/-- Art. 5(1): below MSY Btrigger the F is strictly below the FMSY point value (hence below the
    upper range), when that value is positive. -/
theorem belowTrigger_lt_fPoint (r : WesternWaters.FRanges) (p : WesternWaters.RefPoints)
    (g : WesternWaters.Grounds) (ssb : Nat) (d : WesternWaters.Decision) (hpt : 0 < r.fPoint)
    (hs : ssb < p.bTrigger) (h : lawful r p g ssb d = true) : d.f < r.fPoint :=
  WesternWaters.belowTrigger_lt_fPoint r p g ssb d hpt hs h

/-- Art. 5(2): below Blim a lawful decision includes at least one further remedial measure. -/
theorem belowBlim_further {r : WesternWaters.FRanges} {p : WesternWaters.RefPoints}
    {g : WesternWaters.Grounds} {ssb : Nat} {d : WesternWaters.Decision}
    (h : lawful r p g ssb d = true) (hb : ssb < p.bLim) : d.further ≠ [] :=
  WesternWaters.lawful_belowBlim_further h hb

/-- Arts. 4(3) and 4(4): above MSY Btrigger, any F up to the FMSY point value (the lower range,
    or lower than the ranges) is lawful if the Art. 4(6) risk is under 5 %. -/
theorem lowerRange_lawful (r : WesternWaters.FRanges) (p : WesternWaters.RefPoints)
    (g : WesternWaters.Grounds) (ssb : Nat) (d : WesternWaters.Decision)
    (hs : p.bTrigger ≤ ssb) (hb : p.bLim ≤ ssb) (hr : r.fPoint ≤ r.fUpper)
    (hf : d.f ≤ r.fPoint) (hk : d.riskBelowBlimBp < 500) : lawful r p g ssb d = true := by
  have hm : r.fPoint ≤ WesternWaters.maxF r p g ssb := by
    unfold WesternWaters.maxF
    rw [ite_eq_right (show ¬ ssb < p.bTrigger by omega)]
    split <;> omega
  simp only [lawful, WesternWaters.lawful, Bool.and_eq_true, decide_eq_true_eq, Bool.or_eq_true]
  exact ⟨⟨by omega, hk⟩, Or.inl hb⟩

/-- Arts. 4 and 5: the highest F below Blim is lower than the highest F above MSY Btrigger,
    whatever the Art. 4(5) grounds. -/
theorem belowBlim_lt_aboveTrigger (r : WesternWaters.FRanges) (hr : r.fPoint ≤ r.fUpper)
    (hpt : 0 < r.fPoint) (p : WesternWaters.RefPoints) (hp : p.bLim ≤ p.bTrigger)
    (g₁ g₂ : WesternWaters.Grounds) {s₁ s₂ : Nat} (h₁ : s₁ < p.bLim) (h₂ : p.bTrigger < s₂) :
    WesternWaters.maxF r p g₁ s₁ < WesternWaters.maxF r p g₂ s₂ :=
  WesternWaters.belowBlim_lt_aboveTrigger r hr hpt p hp g₁ g₂ h₁ h₂

/-! ## By-catch, landing obligation and technical measures, Arts. 6 to 8 -/

/-- Art. 6(1)(a) to (f): measures for plaice, flounder, turbot and brill. -/
inductive FlatfishMeasure where
  | gearCharacteristics
  | gearUse
  | areaClosure
  | timeClosure
  | minimumSize
  | otherSelectivity
  deriving DecidableEq, Repr

/-- Art. 6(1): the Commission may adopt a delegated act for a flatfish by-catch species when the
    scientific advice indicates that remedial measures are needed. -/
def flatfishDelegationAvailable (sp : Species) (adviceNeedsRemedial : Bool) : Bool :=
  sp.flatfish && adviceNeedsRemedial

/-- Art. 7(1)(a) to (d): delegated measures linked to the landing obligation. -/
inductive LandingMeasure where
  /-- Art. 7(1)(a): high-survival exemption. -/
  | highSurvival
  /-- Art. 7(1)(b): de minimis exemption. -/
  | deMinimis
  /-- Art. 7(1)(c): documentation of catches. -/
  | documentation
  /-- Art. 7(1)(d): minimum conservation reference sizes. -/
  | minimumSize
  deriving DecidableEq, Repr

/-- Art. 7(1): the delegation covers measure `m` for species `sp`; for Atlantic salmon only
    point (a) (second subparagraph). -/
def landingDelegationCovers (sp : Species) (m : LandingMeasure) : Bool :=
  if sp == .salmon then m == .highSurvival else true

/-- Art. 7(1), second subparagraph: no de minimis exemption for salmon by delegated act. -/
theorem salmon_only_highSurvival (m : LandingMeasure) :
    landingDelegationCovers .salmon m = true ↔ m = .highSurvival := by
  cases m <;> decide

/-- Art. 7(1)(b): a de minimis exemption stays within Art. 15(5)(c) of Regulation 1380/2013 (year
    `k` of the landing obligation), reusing `Fisheries.LandingObligation`. -/
def deMinimisWithinCfp (k totalCatches discards : Nat) : Bool :=
  LandingObligation.deMinimisLawful k totalCatches discards

/-- Art. 7(3): commercial or recreational fishing. -/
inductive Purpose where
  | commercial
  | recreational
  deriving DecidableEq, Repr

/-- Art. 7(3) with Art. 15(1) of Regulation 1380/2013: the landing obligation applies to
    commercial catches of species under catch limits, never to recreational fishing. -/
def landingObligationApplies (p : Purpose) (s : LandingObligation.Species) : Bool :=
  match p with
  | .commercial => LandingObligation.subject .other s
  | .recreational => false

/-- Art. 7(3): recreational fishing is exempt, even when the Council sets recreational limits. -/
theorem recreational_exempt (s : LandingObligation.Species) :
    landingObligationApplies .recreational s = false := rfl

/-- Art. 8(1): a delegated technical measure is possible only insofar as Regulation 2019/1241
    does not cover the matter. -/
def technicalDelegationAvailable (coveredBy2019_1241 : Bool) : Bool := !coveredBy2019_1241

/-! ## Fishing capacity reduction, Art. 8a -/

/-- Art. 8a(1): the three stocks concerned by capacity reduction. -/
def Stock.capacityStock : Stock → Bool
  | .easternCod | .westernCod | .westernHerring => true
  | _ => false

/-- Art. 8a(1) and (2): a Member State's action plan. -/
structure ActionPlan where
  /-- Art. 8a(1): adopted under Art. 22(4) of Regulation 1380/2013. -/
  underArt22_4 : Bool
  /-- Art. 8a(1): for segments with vessels that targeted one of the three stocks. -/
  coversThreeStocks : Bool
  /-- Art. 8a(2): sets specific capacity reduction targets for vessels with opportunities. -/
  reductionTargets : Bool
  deriving DecidableEq, Repr

/-- Art. 8a(1) and (2): support for permanent cessation may be granted. -/
def cessationSupportAllowed (a : ActionPlan) : Bool :=
  a.underArt22_4 && a.coversThreeStocks && a.reductionTargets

/-- Art. 8a(4): the capacity ceiling decreases by the capacity withdrawn with public aid. -/
def reducedCeiling (ceiling withdrawnWithAid : Nat) : Nat := ceiling - withdrawnWithAid

/-- Art. 8a(4): the ceiling never increases. -/
theorem reducedCeiling_le (c w : Nat) : reducedCeiling c w ≤ c := Nat.sub_le c w

/-- Art. 8a(6): yearly average capacity for 2015 to 2019 (five yearly totals, rounded down). -/
def referenceCapacity (y2015 y2016 y2017 y2018 y2019 : Nat) : Nat :=
  (y2015 + y2016 + y2017 + y2018 + y2019) / 5

/-- Art. 8a(7): capacity may be re-allocated to the vessel groups once five years have passed
    since withdrawal or the stock has been above MSY Btrigger for three years, whichever is
    earlier. -/
def reallocationAllowed (withdrawal today : Date) (yearsAboveTrigger : Nat) : Bool :=
  decide (withdrawal.addMonths 60 ≤ today) || decide (3 ≤ yearsAboveTrigger)

/-- Art. 8a(7): after five years re-allocation is allowed whatever the stock status. -/
theorem reallocation_after_five_years (w t : Date) (h : w.addMonths 60 ≤ t) (n : Nat) :
    reallocationAllowed w t n = true := by
  simp [reallocationAllowed, h]

/-- Art. 8a(7): within five years, re-allocation needs three years above MSY Btrigger. -/
theorem reallocation_early (w t : Date) (h : t < w.addMonths 60) (n : Nat) :
    reallocationAllowed w t n = true ↔ 3 ≤ n := by
  have h' : ¬ w.addMonths 60 ≤ t := fun h2 => by
    show False
    have := Nat.lt_of_lt_of_le h h2
    exact Nat.lt_irrefl _ this
  simp [reallocationAllowed, h']

/-- Art. 8a(7): once allowed, re-allocation stays allowed later (for the same years above MSY
    Btrigger). -/
theorem reallocation_mono (w : Date) {t t' : Date} (h : t ≤ t') (n : Nat)
    (ha : reallocationAllowed w t n = true) : reallocationAllowed w t' n = true := by
  simp only [reallocationAllowed, Bool.or_eq_true, decide_eq_true_eq] at ha ⊢
  rcases ha with ha | ha
  · exact Or.inl (Nat.le_trans ha h)
  · exact Or.inr ha

/-! ## Regionalisation, Art. 9 -/

/-- Art. 9(2): first joint recommendations not later than 21 July 2017. -/
def firstJointRecommendations : Date := ⟨2017, 7, 21⟩

/-- Art. 9(2): later joint recommendations 12 months after each evaluation under Art. 15. -/
def jointRecommendationsAfter (evaluationSubmitted : Date) : Date :=
  evaluationSubmitted.addMonths 12

/-- Art. 9(2): joint recommendations for measures concerning a calendar year are due by 1 July
    of the previous year. -/
def jointRecommendationsFor (year : Nat) : Date := ⟨year - 1, 7, 1⟩

/-! ## Control, Arts. 11 to 14 -/

/-- Arts. 11, 12 and 14: a Union fishing vessel returning to port in the Baltic Sea. -/
structure Trip where
  /-- Overall length (cm). -/
  lengthCm : Nat
  /-- Cod retained on board (kg live weight). -/
  codKg : Nat
  /-- Pelagic stocks retained on board, all combined (kg live weight; Art. 2(1)). -/
  pelagicKg : Nat
  /-- Art. 12: engaged in targeted fishing for cod. -/
  targetsCod : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1): prior notification for vessels of 8 m or more with at least 250 kg of cod or
    2 tonnes of pelagic stocks on board. -/
def priorNotificationRequired (t : Trip) : Bool :=
  decide (800 ≤ t.lengthCm) && (decide (250 ≤ t.codKg) || decide (2000 ≤ t.pelagicKg))

/-- Art. 11(2): the notification is at least one hour before the estimated time of arrival,
    unless the coastal Member State permits an earlier entry into port. -/
def notificationTimely (minutesBeforeArrival : Nat) (earlierEntryPermitted : Bool) : Bool :=
  decide (60 ≤ minutesBeforeArrival) || earlierEntryPermitted

/-- Art. 12: vessels of 8 m or more engaged in targeted fishing for cod keep a logbook. -/
def logbookRequired (t : Trip) : Bool := decide (800 ≤ t.lengthCm) && t.targetsCod

/-- Art. 14: landing in a designated port above 250 kg of cod or 5 tonnes of pelagic stocks. -/
def designatedPortRequired (t : Trip) : Bool :=
  decide (250 < t.codKg) || decide (5000 < t.pelagicKg)

/-- Arts. 11(1) and 14: a vessel of 8 m or more that must land in a designated port must also
    notify in advance. -/
theorem designated_implies_notification (t : Trip) (hl : 800 ≤ t.lengthCm)
    (h : designatedPortRequired t = true) : priorNotificationRequired t = true := by
  simp only [designatedPortRequired, priorNotificationRequired, Bool.or_eq_true,
    Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with h | h
  · exact ⟨hl, Or.inl (by omega)⟩
  · exact ⟨hl, Or.inr (by omega)⟩

/-- Art. 11(1): more catch on board never removes the duty to notify. -/
theorem notification_mono (t : Trip) (c p : Nat) (hc : t.codKg ≤ c) (hp : t.pelagicKg ≤ p)
    (h : priorNotificationRequired t = true) :
    priorNotificationRequired { t with codKg := c, pelagicKg := p } = true := by
  simp only [priorNotificationRequired, Bool.or_eq_true, Bool.and_eq_true,
    decide_eq_true_eq] at h ⊢
  rcases h with ⟨hl, h | h⟩
  · exact ⟨hl, Or.inl (by omega)⟩
  · exact ⟨hl, Or.inr (by omega)⟩

/-- Counterexample for Arts. 11(1) and 14: the converse fails; exactly 250 kg of cod triggers
    prior notification ("at least") but not a designated port ("above"), and so do 3 tonnes of
    pelagic stocks. -/
theorem notification_not_designated :
    priorNotificationRequired ⟨1200, 250, 0, true⟩ = true ∧
      designatedPortRequired ⟨1200, 250, 0, true⟩ = false ∧
      priorNotificationRequired ⟨1200, 0, 3000, false⟩ = true ∧
      designatedPortRequired ⟨1200, 0, 3000, false⟩ = false := by
  decide

/-- Art. 14: unlike Art. 11(1), the designated port rule has no length condition. -/
theorem designated_small_vessel :
    designatedPortRequired ⟨700, 300, 0, true⟩ = true ∧
      priorNotificationRequired ⟨700, 300, 0, true⟩ = false := by
  decide

/-- Art. 13: the tolerance regime for an unsorted Baltic landing (reusing `Fisheries.Control`):
    20 % per species until 10 January 2028, except in listed ports. -/
def toleranceRegime (listedPort : Bool) (d : Date) : Control.Regime :=
  Control.regime false true listedPort d

/-- Art. 13(1): before 10 January 2028, outside listed ports, the Baltic 20 % rule applies. -/
theorem tolerance_2027 : toleranceRegime false ⟨2027, 12, 31⟩ = .balticUnsorted := by decide

/-- Art. 13(2): in a listed port, Art. 14(4)(a) of Regulation 1224/2009 applies. -/
theorem tolerance_listedPort (d : Date) :
    toleranceRegime true d = .unsortedListedPort := by
  simp [toleranceRegime, Control.regime]

/-- Art. 13(1): from 10 January 2028 the derogation has lapsed. -/
theorem tolerance_2028 : toleranceRegime false ⟨2028, 1, 10⟩ = .unsortedOther := by decide

/-! ## Evaluation and delegation, Arts. 15 and 16 -/

/-- Art. 15: the `n`th evaluation report (from 0) is due by 21 July 2019 plus `5 n` years. -/
def evaluationDue (n : Nat) : Date := ⟨2019 + 5 * n, 7, 21⟩

/-- Art. 15 and 9(2): the second evaluation is due by 21 July 2024; if submitted that day, the
    next joint recommendations are due by 21 July 2025. -/
theorem evaluation_then_recommendations :
    evaluationDue 1 = ⟨2024, 7, 21⟩ ∧ jointRecommendationsAfter (evaluationDue 1) = ⟨2025, 7, 21⟩ := by
  decide

/-- Art. 16(2): start of the delegation of power. -/
def delegationStart : Date := ⟨2016, 7, 20⟩

/-- Art. 16(2): end of the `k`th five-year period (from 0). -/
def delegationEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 16(2): the Commission's report is due nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * k + 51)

/-- Art. 16(2): opposition to the extension not later than three months before the end. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * k + 57)

/-- Art. 16(6): the objection period ends two months after notification, four if extended. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 16(2): first period: report 20 October 2020, opposition 20 April 2021, end 20 July
    2021, in that order; the second period ends on 20 July 2026. -/
theorem delegation_order :
    delegationReportDue 0 = ⟨2020, 10, 20⟩ ∧ oppositionDeadline 0 = ⟨2021, 4, 20⟩ ∧
      delegationEnd 0 = ⟨2021, 7, 20⟩ ∧ delegationEnd 1 = ⟨2026, 7, 20⟩ ∧
      delegationReportDue 0 < oppositionDeadline 0 ∧ oppositionDeadline 0 < delegationEnd 0 := by
  decide

/-! ## Final provisions, Arts. 17 to 20 -/

/-- Art. 17: temporary cessation adopted to achieve the plan counts under Art. 33(1)(a) and (c)
    of Regulation 508/2014. -/
def emffTemporaryCessation (adoptedForPlan : Bool) : Bool := adoptedForPlan

/-- Art. 18(2) (Art. 16a of Regulation 2187/2005, now repealed): gear. -/
inductive Gear where
  | gillnet
  | entanglingNet
  | trammelNet
  | driftingLines
  | other
  deriving DecidableEq, Repr

/-- Art. 18(2) (Art. 16a(1) of Regulation 2187/2005): the closed season, 1 May to 31 October. -/
def closedSeason (d : Date) : Bool := decide (5 ≤ d.month ∧ d.month ≤ 10)

/-- Art. 18(2) (Art. 16a of Regulation 2187/2005): fishing in one of the three areas is lawful
    outside the closed season, or with gillnets, entangling or trammel nets of 157 mm or more or
    drifting lines and no other gear on board. Spent since Regulation 2019/1241 repealed
    Regulation 2187/2005. -/
def art16aLawful (d : Date) (inArea : Bool) (g : Gear) (meshMm : Nat)
    (otherGearOnBoard : Bool) : Bool :=
  if inArea && closedSeason d then
    (match g with
      | .gillnet | .entanglingNet | .trammelNet => decide (157 ≤ meshMm)
      | .driftingLines => true
      | .other => false) && !otherGearOnBoard
  else true

/-- Art. 19: the repealed Regulation; references to it are read as references to this one. -/
def repealed : String := "1098/2007"

/-- Art. 20: publication in OJ L 191 of 15 July 2016. -/
def published : Date := ⟨2016, 7, 15⟩

/-- Art. 20: entry into force on the fifth day following publication, 20 July 2016, which is the
    start of the delegation of Art. 16(2). -/
theorem inForce : entryIntoForce published (some (.nthDayFollowing 5)) = ⟨2016, 7, 20⟩ ∧
    entryIntoForce published (some (.nthDayFollowing 5)) = delegationStart := by
  decide

/-! ## Witnesses -/

/-- Helper for Arts. 4 and 5: example ranges (F 0.20, 0.30, 0.40). -/
def exRanges : WesternWaters.FRanges := ⟨200, 300, 400⟩

/-- Helper for Arts. 4a and 5: example reference points (Blim 1 000 t, MSY Btrigger 2 000 t). -/
def exRefs : WesternWaters.RefPoints := ⟨1000, 2000⟩

/-- Helper for Art. 4(5): example without grounds. -/
def noGrounds : WesternWaters.Grounds := ⟨false, false, 0, 0⟩

/-- Non-vacuity for Art. 5(2): at 900 t (below Blim) F 0.135 with suspension of the targeted
    fishery is lawful, and F 0 without a further measure is not. -/
theorem belowBlim_witness :
    lawful exRanges exRefs noGrounds 900 ⟨135, 200, [.suspendTargetedFishery]⟩ = true ∧
      lawful exRanges exRefs noGrounds 900 ⟨0, 0, []⟩ = false := by
  decide

/-- Art. 4(5)(c): above MSY Btrigger the upper range (F 0.40) is available only with a ground;
    a cut of more than 20 % (TAC 1 000 t to 790 t) is one. -/
theorem upper_witness :
    lawful exRanges exRefs noGrounds 3000 ⟨400, 100, []⟩ = false ∧
      lawful exRanges exRefs ⟨false, false, 1000, 790⟩ 3000 ⟨400, 100, []⟩ = true := by
  decide

end EuLaw.Fisheries.Baltic
