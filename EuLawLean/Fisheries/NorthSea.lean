import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Fisheries.LandingObligation
import EuLawLean.Fisheries.WesternWaters

/-!
# Regulation (EU) 2018/973: multiannual plan for demersal stocks in the North Sea

Regulation (EU) 2018/973 of the European Parliament and of the Council of 4 July 2018
establishing a multiannual plan for demersal stocks in the North Sea and the fisheries exploiting
those stocks, specifying details of the implementation of the landing obligation in the North Sea
and repealing Council Regulations (EC) No 676/2007 and (EC) No 1342/2008 (OJ L 179, 16.7.2018,
p. 1), ELI <http://data.europa.eu/eli/reg/2018/973/oj>.

Source: consolidated version 02018R0973-20190814 (14 August 2019), retrieved from CELLAR on
11 December 2026. It includes the two amending acts recorded by CELLAR: M1, Regulation (EU)
2019/472 (Western Waters plan, OJ L 83, 25.3.2019, p. 1), which gives the current text of
Art. 9(3) and Art. 11; and M2, Regulation (EU) 2019/1241 (technical measures, OJ L 198, 25.7.2019,
p. 105), which gives the current introductory wording of Art. 9(1) and Art. 9(2). CELLAR records no later
amending act. No judgment of the Court of Justice is linked to this Regulation by CELLAR, and none
is cited.
Pending proposals were not checked against their text; none is modelled.

Units: fishing mortality F in thousandths (F = 0.25 is `250`); spawning stock biomass (or, for
Norway lobster, abundance) in tonnes or in the unit of the scientific advice; probabilities in
basis points; engine power in kW; mesh sizes and lengths in millimetres.

The rules on ranges of FMSY and safeguards (Arts. 2, 4 and 7) have the same structure as Arts. 2,
4 and 8 of the Western Waters plan (Regulation 2019/472), which was modelled on this plan; the
module reuses `EuLaw.Fisheries.WesternWaters` for them, with the article numbers of this
Regulation in its own wrappers.

## Checked figures and rules

* Art. 1(1): the plan covers 11 points (a) to (k) of demersal stocks in Union waters of the North
  Sea (ICES divisions 2a, 3a and subarea 4) and, where the stocks extend beyond, in adjacent
  waters: cod (4, 7d, 3a.20), haddock (4, 6a, 3a.20), plaice (4, 3a.20), saithe (4, 6, 3a), sole
  (4), sole (3a, subdivisions 22 to 24), whiting (4, 7d), anglerfish (3a, 4, 6), northern prawn
  (4a East, 3a.20), Norway lobster in 3a (functional units 3-4) and Norway lobster in subarea 4 by
  functional units 5, 6, 7, 8, 9, 10, 32, 33 and 34. Second subparagraph: delegated area
  adjustments may not extend the stock areas beyond Union waters of subareas 2 to 7. Art. 1(2):
  the Commission may propose amending the list. Art. 1(3): in adjacent waters only Arts. 4 and 6
  and the measures related to fishing opportunities under Art. 7 apply. Art. 1(4): the plan also
  applies to by-catches caught in the North Sea when fishing for the listed stocks, but ranges of
  FMSY and biomass safeguards set by other multiannual plans apply to them. Art. 1(5): landing
  obligation details for all stocks under Art. 15 of Regulation 1380/2013.
* Art. 2(1) to (8): range of FMSY (no more than 5 % loss of long-term yield; capped so that the
  probability of falling below Blim is no more than 5 %), MSY Flower, MSY Fupper, FMSY point
  value, lower range (Flower to point value), upper range (point value to Fupper), Blim, MSY
  Btrigger (abundance for Norway lobster).
* Art. 3(5): measures follow the best available scientific advice; with insufficient data a
  comparable degree of conservation is pursued.
* Art. 4(1): target fishing mortality within the ranges of FMSY by 2020, maintained thereafter.
  Art. 4(2): the ranges are requested from ICES (the Regulation has no annex of ranges).
  Art. 4(3): the Council fixes fishing opportunities within the lower range. Art. 4(4): they may
  be lower than the ranges. Art. 4(5): they may follow the upper range only if the stock is above
  MSY Btrigger and (a) it is necessary for the Art. 3 objectives in mixed fisheries, (b) it is
  necessary to avoid serious harm from intra- or inter-species stock dynamics, or (c) to limit
  variations between consecutive years to not more than 20 %. Art. 4(6): in any event less than
  a 5 % probability of the spawning stock biomass falling below Blim.
* Art. 5: by-catch stocks of Art. 1(4) follow the best available scientific advice, consistent
  with Art. 3; the precautionary approach applies when no adequate scientific information is
  available; mixed fisheries take account of the difficulty of fishing all stocks at MSY at the
  same time.
* Art. 6: MSY Btrigger and Blim are requested from ICES.
* Art. 7(1): below MSY Btrigger all appropriate remedial measures and, by derogation from
  Art. 4(3) and (5), fishing opportunities consistent with a fishing mortality reduced below the
  upper range of FMSY, taking into account the decrease in biomass. Art. 7(2): below Blim further
  remedial measures, which may include suspending the targeted fishery and the adequate
  reduction of fishing opportunities. Art. 7(3): they may include emergency measures (Arts. 12
  and 13 CFP) and measures under Arts. 8 and 9.
* Art. 8: delegated specific conservation measures (a) to (f) when advice indicates remedial
  action for a by-catch stock of Art. 1(4), or when a listed stock is below MSY Btrigger.
* Art. 9(1) and (2) (as worded by M2): delegated technical measures (a) to (d) insofar as not
  covered by Regulation 2019/1241, complying with its Art. 15(4). Art. 9(3) (as worded by M1):
  minimum conservation reference size of 105 mm for Norway lobster in division 3a, by derogation
  from Annex XII to Regulation 850/98 and until that Annex ceases to apply.
* Art. 10(2): exchanges of fishing opportunities after notifying the Commission. Art. 10(3): the
  Norway lobster TAC in ICES zones 2a and 4 may be the sum of the catch limits of the functional
  units and of the statistical rectangles outside them. Art. 10(4): the Council may limit
  recreational fisheries with a significant impact on fishing mortality.
* Art. 11 (as worded by M1): delegated acts specify the landing obligation details of
  Art. 15(5)(a) to (e) CFP; the landing obligation does not apply to recreational fishing.
* Art. 12(1) and (3): fishing authorisations per ICES zone (Art. 7 of Regulation 1224/2009),
  optional kW limits by gear, published list. Art. 12(2): for cod in 7d, the total kW of
  authorised vessels may not exceed the maximum capacity of the vessels active in 2006 or 2007
  with bottom trawls and seines of mesh 100 mm or more, 70 to 99 mm or 16 to 31 mm, beam trawls of
  mesh 120 mm or more or 80 to 119 mm, gill nets, trammel nets or longlines.
* Art. 14: Art. 18(1) to (6) CFP applies to Arts. 8, 9 and 11; first joint recommendations not
  later than 6 August 2019, then 12 months after each evaluation; for a calendar year not later
  than 1 July of the previous year.
* Art. 15: evaluation by 6 August 2023 and every five years thereafter.
* Art. 16: delegation (Arts. 1(1), 8, 9 and 11) for five years from 5 August 2018, tacitly
  extended; report nine months before, opposition three months before the end of each period;
  objection period of two months, extendable by two.
* Art. 17: temporary cessation adopted for the plan counts for Art. 33(1)(a) and (c) of
  Regulation 508/2014. Art. 18: repeal of Regulations 676/2007 and 1342/2008. Art. 19: entry into
  force on the twentieth day following publication (16 July 2018), so 5 August 2018.

Completed in the December 17 wave: the objectives of Art. 3(1) to (4), the choice of measures
of Art. 7(4), allocation in mixed fisheries (Art. 10(1)) and stocks of common interest
(Art. 13), with qualitative findings as Boolean inputs. Still outside the model: the content of
the delegated acts. The Joint Statement on control
announces that prior notifications, logbooks and designated ports for the North Sea will be dealt
with in the review of the Control Regulation 1224/2009: this Regulation itself sets no prior
notification period and no designated ports.

## Link with the Western Waters plan

Five stocks of Art. 1(1) extend into the Western Waters (ICES subareas 6 and 7): cod and whiting
(7d), haddock (6a), saithe and anglerfish (6). In those adjacent waters only Arts. 4, 6 and the
fishing-opportunity measures of Art. 7 apply (Art. 1(3)). Conversely, a stock listed in the
Western Waters plan (for example hake in subareas 4, 6 and 7, point (19) of Art. 1(1) of
Regulation 2019/472) caught as by-catch in the North Sea keeps the ranges and safeguards of that
plan (Art. 1(4), second sentence).

## Assumptions

* Art. 7(1) "reduced below the upper range of FMSY, taking into account the decrease in biomass"
  is read, as in the Western Waters module, as F at most `FMSY point value * SSB / MSY Btrigger`;
  the text does not fix the formula.
* At SSB exactly equal to MSY Btrigger neither Art. 4(5) ("above") nor Art. 7(1) ("below")
  applies: the ceiling is the FMSY point value.
* Art. 4(5)(c) is available only when the TAC at the FMSY point value would be more than 20 %
  below the previous year's TAC.
* Art. 7(2) is a duty to adopt at least one further remedial measure; MSY Btrigger is taken to be
  at least Blim (the text does not say so).
* Art. 4(6) is an input: the probability, from the scientific advice, that SSB falls below Blim.
* A listed stock for which ICES has not (yet) provided ranges is managed under Art. 3(5)
  (comparable degree of conservation): unlike Art. 4(6) of the Western Waters plan, this
  Regulation has no clause sending such stocks to Art. 5.
* Art. 12(2): the ceiling is compared for the authorised vessels using the listed gears as a
  whole, against the larger of the 2006 and 2007 capacities; a reading per gear category is not
  modelled.
* Art. 9(3): the date on which Annex XII to Regulation 850/98 ceases to apply is an input (it
  was not checked against Regulation 2019/1241); the 105 mm is compared with the size measured as
  that Annex provides.
* The five-year delegation periods of Art. 16(2) are counted from 5 August 2018 to the same date
  five years later.
-/

namespace EuLaw.Fisheries.NorthSea

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Stocks, Art. 1(1) -/

/-- Art. 1(1): species of the stocks covered by the plan. -/
inductive Species where
  | cod
  | haddock
  | plaice
  | saithe
  | sole
  | whiting
  | anglerfish
  | northernPrawn
  | norwayLobster
  deriving DecidableEq, Repr

/-- Art. 1(1): a stock listed in the first subparagraph. -/
structure ListedStock where
  /-- Point of Art. 1(1), first subparagraph. -/
  point : Char
  /-- Species. -/
  species : Species
  /-- ICES area as written in the text. -/
  area : String
  /-- ICES subareas the stock area touches (subarea 3 for division 3a and the Western Baltic). -/
  subareas : List Nat
  deriving Repr

/-- Art. 1(1), first subparagraph, points (a) to (k). -/
def listedStocks : List ListedStock :=
  [ ⟨'a', .cod, "ICES 4, 7d, 3a.20", [4, 7, 3]⟩,
    ⟨'b', .haddock, "ICES 4, 6a, 3a.20", [4, 6, 3]⟩,
    ⟨'c', .plaice, "ICES 4, 3a.20", [4, 3]⟩,
    ⟨'d', .saithe, "ICES 4, 6, 3a", [4, 6, 3]⟩,
    ⟨'e', .sole, "ICES 4", [4]⟩,
    ⟨'f', .sole, "ICES 3a, subdivisions 22-24", [3]⟩,
    ⟨'g', .whiting, "ICES 4, 7d", [4, 7]⟩,
    ⟨'h', .anglerfish, "ICES 3a, 4, 6", [3, 4, 6]⟩,
    ⟨'i', .northernPrawn, "ICES 4a East, 3a.20", [4, 3]⟩,
    ⟨'j', .norwayLobster, "ICES 3a (FU 3-4)", [3]⟩,
    ⟨'k', .norwayLobster, "ICES 4 (FU 5-10, 32-34)", [4]⟩ ]

/-- Art. 1(1)(k): the functional units of Norway lobster in subarea 4. -/
def subarea4FunctionalUnits : List Nat := [5, 6, 7, 8, 9, 10, 32, 33, 34]

/-- Art. 1(1): eleven points, (a) to (k) in order; nine functional units under point (k). -/
theorem listedStocks_count :
    listedStocks.length = 11 ∧
      listedStocks.map (·.point) = ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k'] ∧
      subarea4FunctionalUnits.length = 9 := by
  decide

/-- Art. 1(1): number of listed stocks of a species. -/
def stocksOf (s : Species) : Nat := (listedStocks.filter (·.species == s)).length

/-- Art. 1(1): two sole and two Norway lobster stocks, one of every other species. -/
theorem stocksOf_values :
    stocksOf .sole = 2 ∧ stocksOf .norwayLobster = 2 ∧ stocksOf .cod = 1 ∧
      stocksOf .haddock = 1 ∧ stocksOf .plaice = 1 ∧ stocksOf .saithe = 1 ∧
      stocksOf .whiting = 1 ∧ stocksOf .anglerfish = 1 ∧ stocksOf .northernPrawn = 1 := by
  decide

/-! ## Areas, Art. 1(1) and the Western Waters -/

/-- A fishing zone, with the representation of the Western Waters plan (ICES subarea, optional
    division letter, Union waters only); used for Art. 1(1). -/
abbrev Zone := WesternWaters.Zone

/-- Art. 1(1): Union waters of the North Sea, ICES divisions 2a, 3a and subarea 4. -/
def inNorthSea : Zone → Bool
  | .ices s d u => u && (s == 4 || (s == 2 && d == some 'a') || (s == 3 && d == some 'a'))
  | .cecaf _ => false

/-- Art. 1(1), second subparagraph: a delegated area adjustment may not extend a stock area
    beyond Union waters of ICES subareas 2 to 7. -/
def adjustmentAllowed : Zone → Bool
  | .ices s _ u => u && decide (2 ≤ s) && decide (s ≤ 7)
  | .cecaf _ => false

/-- Art. 1(1): the North Sea and the Western Waters (Art. 2(1) of Regulation 2019/472) do not
    overlap. -/
theorem northSea_not_western (z : Zone) (h : inNorthSea z = true) :
    WesternWaters.inWesternWaters z = false := by
  cases z with
  | ices s d u =>
    simp only [inNorthSea, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
    simp only [WesternWaters.inWesternWaters, WesternWaters.region]
    rcases h with ⟨_, (h | ⟨h, _⟩) | ⟨h, _⟩⟩ <;> subst h <;> simp
  | cecaf c => simp [inNorthSea] at h

/-- Art. 1(1), second subparagraph: every zone of the North Sea may be used in an adjustment. -/
theorem northSea_adjustable (z : Zone) (h : inNorthSea z = true) :
    adjustmentAllowed z = true := by
  cases z with
  | ices s d u =>
    simp only [inNorthSea, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
    simp only [adjustmentAllowed, Bool.and_eq_true, decide_eq_true_eq]
    rcases h with ⟨hu, (h | ⟨h, _⟩) | ⟨h, _⟩⟩ <;> subst h <;> exact ⟨⟨hu, by omega⟩, by omega⟩
  | cecaf c => simp [inNorthSea] at h

/-- Counterexample for Art. 1(1), second subparagraph: ICES subarea 8 is in the Western Waters
    but a North Sea stock area may not be extended to it; Union waters of subarea 7 may. -/
theorem subarea8_not_adjustable :
    WesternWaters.inWesternWaters (.ices 8 none true) = true ∧
      adjustmentAllowed (.ices 8 none true) = false ∧
      adjustmentAllowed (.ices 7 (some 'd') true) = true := by
  decide

/-- Art. 1(1) and (3): the stock extends into adjacent waters that are part of the Western Waters
    (Art. 2(1) of Regulation 2019/472). -/
def extendsIntoWestern (s : ListedStock) : Bool :=
  s.subareas.any (fun a => WesternWaters.inWesternWaters (.ices a none true))

/-- Art. 1(1) and (3): exactly five stocks extend into the Western Waters: cod, haddock, saithe,
    whiting and anglerfish. -/
theorem western_stocks :
    (listedStocks.filter extendsIntoWestern).map (·.point) = ['a', 'b', 'd', 'g', 'h'] := by
  decide

/-! ## Provisions in adjacent waters, Art. 1(3) -/

/-- Art. 1(3) and Chapters III to VIII: the provisions whose application in adjacent waters is at
    issue. -/
inductive Provision where
  /-- Art. 4. -/
  | targets
  /-- Art. 5. -/
  | byCatch
  /-- Art. 6. -/
  | referencePoints
  /-- Art. 7, measures related to fishing opportunities. -/
  | safeguardOpportunities
  /-- Art. 7, other remedial measures. -/
  | safeguardOther
  /-- Art. 8. -/
  | conservationMeasures
  /-- Art. 9. -/
  | technical
  /-- Art. 10. -/
  | opportunities
  /-- Art. 11. -/
  | landingObligation
  /-- Art. 12. -/
  | authorisations
  /-- Art. 1(1), second subparagraph. -/
  | areaAdjustment
  deriving DecidableEq, Repr

/-- Art. 1(3): in adjacent waters only Arts. 4 and 6 and the measures related to fishing
    opportunities under Art. 7 apply; in the North Sea every provision applies. -/
def applies (inNorthSeaWaters : Bool) : Provision → Bool
  | .targets | .referencePoints | .safeguardOpportunities => true
  | _ => inNorthSeaWaters

/-- Art. 14(1): Art. 18(1) to (6) of Regulation 1380/2013 (regionalisation) applies to the
    measures under Arts. 8, 9 and 11. -/
def regionalised : Provision → Bool
  | .conservationMeasures | .technical | .landingObligation => true
  | _ => false

/-- Art. 16(2): the delegated powers of Art. 1(1) and Arts. 8, 9 and 11. -/
def delegated : Provision → Bool
  | .areaAdjustment | .conservationMeasures | .technical | .landingObligation => true
  | _ => false

/-- Art. 1(3): the landing obligation provisions (Art. 11) and the technical measures (Art. 9)
    do not apply in adjacent waters, while the Art. 4 targets do. -/
theorem adjacent_scope :
    applies false .landingObligation = false ∧ applies false .technical = false ∧
      applies false .targets = true ∧ applies false .safeguardOther = false := by
  decide

/-- Arts. 14(1) and 16(2): every regionalised measure is adopted by delegated act; the area
    adjustment of Art. 1(1) is delegated but not regionalised. -/
theorem regionalised_delegated (p : Provision) (h : regionalised p = true) :
    delegated p = true ∧ (delegated .areaAdjustment = true ∧
      regionalised .areaAdjustment = false) := by
  cases p <;> simp_all [regionalised, delegated]

/-! ## Management regime, Arts. 1(4), 3(5), 4 and 5 -/

/-- Art. 1(1) and (4): a target stock listed in Art. 1(1) or a by-catch stock. -/
inductive StockKind where
  | listed
  | byCatch
  deriving DecidableEq, Repr

/-- Arts. 1(4), 3(5), 4(2) and 5: what is known about a stock caught in the North Sea. -/
structure StockInfo where
  /-- Art. 1(1) or Art. 1(4). -/
  kind : StockKind
  /-- Art. 4(2): ICES has provided ranges of FMSY. -/
  rangesAvailable : Bool
  /-- Art. 1(4), second sentence: ranges and biomass safeguards are set by another multiannual
      plan (for example the Western Waters plan). -/
  otherPlan : Bool
  /-- Art. 5(2): adequate scientific information is available. -/
  adequateInformation : Bool
  deriving DecidableEq, Repr

/-- Arts. 1(4), 3(5), 4 and 5: management regimes. -/
inductive Regime where
  /-- Art. 4 targets, Art. 6 reference points and Art. 7 safeguards. -/
  | fmsyRanges
  /-- Art. 1(4), second sentence: ranges and safeguards of another multiannual plan. -/
  | otherPlan
  /-- Art. 5(1): best available scientific advice, consistent with Art. 3. -/
  | bestAdvice
  /-- Art. 5(2): precautionary approach (Art. 4(1)(8) of Regulation 1380/2013). -/
  | precautionary
  /-- Art. 3(5): insufficient data, comparable degree of conservation. -/
  | comparableConservation
  deriving DecidableEq, Repr

/-- Arts. 1(4), 3(5), 4 and 5: the regime of a stock (see the assumption on listed stocks
    without ranges). -/
def regime (s : StockInfo) : Regime :=
  match s.kind with
  | .listed => if s.rangesAvailable then .fmsyRanges else .comparableConservation
  | .byCatch =>
    if s.otherPlan then .otherPlan
    else if s.adequateInformation then .bestAdvice else .precautionary

/-- Art. 1(4): only listed stocks are managed by the ranges of FMSY of this plan. -/
theorem fmsyRanges_listed (s : StockInfo) (h : regime s = .fmsyRanges) : s.kind = .listed := by
  unfold regime at h
  cases hk : s.kind <;> simp only [hk] at h
  · rfl
  · split at h
    · cases h
    · split at h <;> cases h

/-- Art. 1(4), second sentence: a by-catch stock with ranges in another plan is never managed
    under Art. 5 of this plan. -/
theorem otherPlan_prevails (s : StockInfo) (hk : s.kind = .byCatch) (ho : s.otherPlan = true) :
    regime s = .otherPlan := by
  simp [regime, hk, ho]

/-- Art. 1(4) of this Regulation and Art. 1(4) of Regulation 2019/472: the plan whose ranges of
    FMSY govern a stock, from whether it is listed in this plan or in the Western Waters plan;
    being listed takes precedence over being caught as a by-catch. -/
inductive RangesFrom where
  | northSea
  | westernWaters
  | none
  deriving DecidableEq, Repr

/-- Art. 1(4), second sentence, of both plans: a stock listed in one plan keeps that plan's
    ranges when caught as a by-catch under the other. -/
def rangesFrom (listedNorthSea listedWestern : Bool) : RangesFrom :=
  if listedNorthSea then .northSea else if listedWestern then .westernWaters else .none

/-- Art. 1(4): a stock of Art. 1(1) of either plan gets exactly the ranges of a plan in which it
    is listed. -/
theorem rangesFrom_listed (n w : Bool) (h : n = true ∨ w = true) :
    (rangesFrom n w = .northSea ∧ n = true) ∨ (rangesFrom n w = .westernWaters ∧ w = true) := by
  cases n <;> cases w <;> simp_all [rangesFrom]

/-- Art. 4(1): the year by which the target fishing mortality is reached. -/
def targetYear : Nat := 2020

/-! ## Ranges of FMSY and reference points, Arts. 2, 4 and 6 -/

/-- Art. 2(1) to (6): a range of FMSY (MSY Flower, FMSY point value, MSY Fupper). -/
abbrev FRanges := WesternWaters.FRanges

/-- Art. 2(5) and (6): the lower and upper ranges share only the FMSY point value. -/
theorem lower_upper_overlap (r : FRanges) (f : Nat) (h1 : r.inLower f = true)
    (h2 : r.inUpper f = true) : f = r.fPoint :=
  WesternWaters.lower_upper_overlap r f h1 h2

/-- Art. 6: conservation reference points (Art. 2(7) Blim and Art. 2(8) MSY Btrigger). -/
abbrev RefPoints := WesternWaters.RefPoints

/-- Arts. 4(5) and 7: status of a stock with spawning stock biomass (or, for Norway lobster,
    abundance) `ssb`: above, at or below MSY Btrigger, or below Blim. -/
def status (p : RefPoints) (ssb : Nat) : WesternWaters.Status := WesternWaters.status p ssb

/-- Art. 4(5)(a) to (c): the grounds for using the upper range. -/
abbrev Grounds := WesternWaters.Grounds

/-- Art. 7(2) and (3): remedial measures (`technical` stands for measures under Arts. 8 and 9,
    Art. 7(3)(b)). -/
abbrev Remedial := WesternWaters.Remedial

/-- Arts. 4 and 7: a Council decision fixing fishing opportunities for a listed stock. -/
abbrev Decision := WesternWaters.Decision

/-- Arts. 4(3), 4(5) and 7(1): the highest fishing mortality on which fishing opportunities may
    be based (FMSY point value; MSY Fupper above MSY Btrigger with a ground of Art. 4(5); the
    point value scaled by biomass below MSY Btrigger). -/
def maxF (r : FRanges) (p : RefPoints) (g : Grounds) (ssb : Nat) : Nat :=
  WesternWaters.maxF r p g ssb

/-- Arts. 4(3) to (6), 7(1) and 7(2): the decision is lawful (no lower bound, Art. 4(4); risk of
    falling below Blim under 5 %, Art. 4(6); a further remedial measure below Blim, Art. 7(2)). -/
def lawful (r : FRanges) (p : RefPoints) (g : Grounds) (ssb : Nat) (d : Decision) : Bool :=
  WesternWaters.lawful r p g ssb d

/-- Art. 4(6): a lawful decision keeps the probability of falling below Blim under 5 %. -/
theorem lawful_risk {r : FRanges} {p : RefPoints} {g : Grounds} {ssb : Nat} {d : Decision}
    (h : lawful r p g ssb d = true) : d.riskBelowBlimBp < 500 :=
  WesternWaters.lawful_risk h

/-- Art. 7(2): below Blim a lawful decision includes at least one further remedial measure. -/
theorem lawful_belowBlim_further {r : FRanges} {p : RefPoints} {g : Grounds} {ssb : Nat}
    {d : Decision} (h : lawful r p g ssb d = true) (hb : ssb < p.bLim) : d.further ≠ [] :=
  WesternWaters.lawful_belowBlim_further h hb

/-- Arts. 4(1) and 4(5): the ceiling never exceeds MSY Fupper. -/
theorem maxF_le_fUpper (r : FRanges) (hr : r.wellFormed) (p : RefPoints) (g : Grounds)
    (ssb : Nat) : maxF r p g ssb ≤ r.fUpper :=
  WesternWaters.maxF_le_fUpper r hr p g ssb

/-- Art. 4(3) and (5): without a ground of Art. 4(5) fishing opportunities stay within the lower
    range. -/
theorem maxF_noGround (r : FRanges) (p : RefPoints) (g : Grounds) (hg : g.any = false)
    (ssb : Nat) : maxF r p g ssb ≤ r.fPoint :=
  WesternWaters.maxF_noGround r p g hg ssb

/-- Art. 4(5): a fishing mortality above the FMSY point value requires the stock to be above MSY
    Btrigger and one of the grounds (a) to (c). -/
theorem upper_requires (r : FRanges) (p : RefPoints) (g : Grounds) (ssb : Nat) (d : Decision)
    (h : lawful r p g ssb d = true) (hf : r.fPoint < d.f) :
    p.bTrigger < ssb ∧ g.any = true :=
  WesternWaters.upper_requires r p g ssb d h hf

/-- Art. 7(1): below MSY Btrigger the fishing mortality is reduced below the upper range
    (strictly below a positive FMSY point value). -/
theorem belowTrigger_lt_fPoint (r : FRanges) (p : RefPoints) (g : Grounds) (ssb : Nat)
    (d : Decision) (hpt : 0 < r.fPoint) (hs : ssb < p.bTrigger)
    (h : lawful r p g ssb d = true) : d.f < r.fPoint :=
  WesternWaters.belowTrigger_lt_fPoint r p g ssb d hpt hs h

/-- Art. 7(1): the ceiling takes into account the decrease in biomass (monotone in biomass). -/
theorem maxF_mono (r : FRanges) (hr : r.fPoint ≤ r.fUpper) (p : RefPoints) (g : Grounds)
    {a b : Nat} (h : a ≤ b) : maxF r p g a ≤ maxF r p g b :=
  WesternWaters.maxF_mono r hr p g h

/-- Arts. 4 and 7: below Blim the highest permitted fishing mortality is strictly lower than
    above MSY Btrigger, whatever the Art. 4(5) grounds on either side. -/
theorem belowBlim_lt_aboveTrigger (r : FRanges) (hr : r.fPoint ≤ r.fUpper) (hpt : 0 < r.fPoint)
    (p : RefPoints) (hp : p.bLim ≤ p.bTrigger) (g₁ g₂ : Grounds) {s₁ s₂ : Nat}
    (h₁ : s₁ < p.bLim) (h₂ : p.bTrigger < s₂) : maxF r p g₁ s₁ < maxF r p g₂ s₂ :=
  WesternWaters.belowBlim_lt_aboveTrigger r hr hpt p hp g₁ g₂ h₁ h₂

/-- Art. 4(5)(c): a cut of exactly 20 % is not a ground; a cut of 20.1 % is. -/
theorem variation_twenty :
    (⟨false, false, 1000, 800⟩ : Grounds).variation = false ∧
      (⟨false, false, 1000, 799⟩ : Grounds).variation = true :=
  WesternWaters.variation_twenty

/-- Non-vacuity for Arts. 4(5) and 4(6): a stock above MSY Btrigger with a mixed-fisheries ground
    may be fished at MSY Fupper (F 0.40 with ranges 0.20, 0.30, 0.40), but not with a 5 % risk of
    falling below Blim. -/
theorem upper_witness :
    lawful ⟨200, 300, 400⟩ ⟨1000, 2000⟩ ⟨true, false, 0, 0⟩ 3000 ⟨400, 300, []⟩ = true ∧
      lawful ⟨200, 300, 400⟩ ⟨1000, 2000⟩ ⟨true, false, 0, 0⟩ 3000 ⟨400, 500, []⟩ = false := by
  decide

/-- Counterexample for Art. 4(5): at MSY Btrigger exactly ("above" is required) the upper range is
    not available even with a ground. -/
theorem atTrigger_no_upper :
    lawful ⟨200, 300, 400⟩ ⟨1000, 2000⟩ ⟨true, false, 0, 0⟩ 2000 ⟨400, 300, []⟩ = false := by
  decide

/-! ## Specific conservation and technical measures, Arts. 8 and 9 -/

/-- Art. 8(a) to (f): subjects of delegated specific conservation measures. -/
inductive ConservationMeasure where
  /-- (a) characteristics of fishing gear. -/
  | gearCharacteristics
  /-- (b) use of the fishing gear. -/
  | gearUse
  /-- (c) area closures or limitations. -/
  | areaLimits
  /-- (d) time closures or limitations. -/
  | timeLimits
  /-- (e) minimum conservation reference sizes. -/
  | minimumSizes
  /-- (f) other characteristics linked to selectivity. -/
  | otherSelectivity
  deriving DecidableEq, Repr

/-- Art. 8: the Commission may adopt specific conservation measures when advice indicates that
    remedial action is required for a by-catch stock of Art. 1(4), or when a listed stock is
    below MSY Btrigger. -/
def conservationMeasuresAvailable (byCatchRemedialAdvice : Bool) (p : RefPoints) (ssb : Nat) :
    Bool :=
  byCatchRemedialAdvice || decide (ssb < p.bTrigger)

/-- Arts. 7(1) and 8: whenever the Art. 7(1) safeguard applies, the Art. 8 measures are
    available. -/
theorem safeguard_conservation (b : Bool) (p : RefPoints) (ssb : Nat) (h : ssb < p.bTrigger) :
    conservationMeasuresAvailable b p ssb = true := by
  simp [conservationMeasuresAvailable, h]

/-- Art. 9(1)(a) to (d): subjects of delegated technical measures (insofar as not covered by
    Regulation 2019/1241). -/
inductive TechnicalMeasure where
  /-- (a) characteristics and use of fishing gears. -/
  | gearSpecifications
  /-- (b) modifications or additional devices. -/
  | gearModifications
  /-- (c) limitations or prohibitions in areas or periods. -/
  | areaPeriodLimits
  /-- (d) minimum conservation reference sizes. -/
  | minimumSizes
  deriving DecidableEq, Repr

/-- Art. 9(1): a delegated technical measure is possible only insofar as Regulation 2019/1241
    does not cover the matter, and (Art. 9(2)) it complies with Art. 15(4) of that Regulation. -/
def technicalMeasureAllowed (coveredBy2019_1241 compliesArt15_4 : Bool) : Bool :=
  !coveredBy2019_1241 && compliesArt15_4

/-- Art. 9(3): minimum conservation reference size of Norway lobster in ICES division 3a (mm). -/
def nephrops3aMcrs : Nat := 105

/-- Art. 9(3): a Norway lobster from division 3a is below the minimum conservation reference
    size, while Annex XII to Regulation 850/98 still applies. -/
def nephrops3aUndersize (annexXIIApplies : Bool) (sizeMm : Nat) : Bool :=
  annexXIIApplies && decide (sizeMm < nephrops3aMcrs)

/-- Art. 9(3): 104 mm is undersize, 105 mm is not; once Annex XII ceases to apply the paragraph
    no longer applies. -/
theorem nephrops3a_boundary :
    nephrops3aUndersize true 104 = true ∧ nephrops3aUndersize true 105 = false ∧
      nephrops3aUndersize false 50 = false := by
  decide

/-! ## Fishing opportunities, Art. 10 -/

/-- Art. 10(2): Member States may exchange fishing opportunities after notifying the
    Commission (Art. 16(8) of Regulation 1380/2013). -/
def exchangeLawful (notifiedCommission : Bool) : Bool := notifiedCommission

/-- Art. 10(3): the Norway lobster TAC in ICES zones 2a and 4 may be the sum of the catch limits
    of the functional units and of the statistical rectangles outside them. -/
def nephropsTac (fuLimits : List Nat) (outsideFu : Nat) : Nat :=
  WesternWaters.nephropsAreaTac fuLimits outsideFu

/-- Art. 10(3): the TAC is at least the limit of the rectangles outside the functional units. -/
theorem nephropsTac_ge (fu : List Nat) (o : Nat) : o ≤ nephropsTac fu o :=
  WesternWaters.nephropsAreaTac_ge fu o

/-- Art. 10(4): the Council may limit recreational fisheries when scientific advice indicates a
    significant impact on the fishing mortality of a stock. -/
def mayLimitRecreational (significantImpact : Bool) : Bool := significantImpact

/-! ## Landing obligation, Art. 11 -/

/-- Art. 1(5) and Art. 11: the landing obligation of Art. 15(1) of Regulation 1380/2013 applies
    in the North Sea to species subject to catch limits, but not to recreational fishing
    (Art. 11(2)), even where the Council limits it under Art. 10(4). -/
def landingObligationApplies (p : WesternWaters.Purpose) (s : LandingObligation.Species) : Bool :=
  match p with
  | .commercial => LandingObligation.subject .other s
  | .recreational => false

/-- Art. 11(2): recreational fishing is never subject to the landing obligation. -/
theorem recreational_exempt (s : LandingObligation.Species) :
    landingObligationApplies .recreational s = false := rfl

/-- Art. 11 with Art. 15(1) CFP: a commercial catch of a species under catch limits, with no
    exemption, may not be returned to the sea. -/
theorem commercial_no_discard (s : LandingObligation.Species) (h : s.catchLimits = true)
    (b : Bool) : LandingObligation.useLawful .other s false b .returnedToSea = false :=
  LandingObligation.no_discard .other s (by simp [LandingObligation.subject, h]) b

/-- Art. 11(1) with Art. 15(5)(c) CFP: a de minimis exemption specified by delegated act stays
    within the de minimis limits of the CFP (year `k` of the landing obligation). -/
def deMinimisWithinCfp (k totalCatches discards : Nat) : Bool :=
  LandingObligation.deMinimisLawful k totalCatches discards

/-! ## Fishing authorisations and capacity ceilings, Art. 12 -/

/-- Art. 12(1) and (3): a vessel's fishing authorisation. -/
structure Authorisation where
  /-- Zones of Art. 1(1) covered by the authorisation. -/
  zones : List Zone
  /-- Art. 12(1): optional kW limit set by the Member State for a gear. -/
  kwLimit : Option Nat
  /-- Art. 12(3): the vessel is on the published list. -/
  listed : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1): a vessel may fish in a zone of Art. 1(1) only with an authorisation for it. -/
def mayFishIn (a : Authorisation) (z : Zone) : Bool := a.zones.contains z

/-- Art. 12(2): gear types relevant to the capacity ceiling for cod in division 7d. -/
inductive GearType where
  /-- Bottom trawls and seines (OTB, OTT, PTB, SDN, SSC, SPR). -/
  | bottomTrawlSeine
  /-- Beam trawls (TBB). -/
  | beamTrawl
  /-- Gill nets, entangling nets (GN). -/
  | gillNet
  /-- Trammel nets (GT). -/
  | trammelNet
  /-- Longlines (LL). -/
  | longline
  /-- Any other gear. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 12(2)(a) to (e): the gear categories of the cod 7d ceiling. -/
inductive GearCategory where
  | aI | aII | aIII | bI | bII | c | d | e
  deriving DecidableEq, Repr

/-- Art. 12(2): the category of a gear with a given mesh size, if it is one of the listed gears. -/
def gearCategory : GearType → Nat → Option GearCategory
  | .bottomTrawlSeine, m =>
    if 100 ≤ m then some .aI
    else if 70 ≤ m then some .aII
    else if 16 ≤ m ∧ m < 32 then some .aIII
    else none
  | .beamTrawl, m =>
    if 120 ≤ m then some .bI
    else if 80 ≤ m then some .bII
    else none
  | .gillNet, _ => some .c
  | .trammelNet, _ => some .d
  | .longline, _ => some .e
  | .other, _ => none

/-- Art. 12(2): the gear is one of the listed gears. -/
def listedGear (g : GearType) (mesh : Nat) : Bool := (gearCategory g mesh).isSome

/-- Counterexample for Art. 12(2): coverage is not monotone in mesh size; bottom trawls of 16 mm
    and 70 mm are listed, 40 mm is not, and beam trawls under 80 mm are not listed. -/
theorem mesh_gaps :
    listedGear .bottomTrawlSeine 16 = true ∧ listedGear .bottomTrawlSeine 40 = false ∧
      listedGear .bottomTrawlSeine 70 = true ∧ listedGear .bottomTrawlSeine 15 = false ∧
      listedGear .beamTrawl 79 = false ∧ listedGear .beamTrawl 80 = true := by
  decide

/-- Art. 12(2): the ceiling for cod in 7d, the larger of the capacities (kW) of the vessels
    active in 2006 and in 2007 with the listed gears. -/
def cod7dCeiling (kw2006 kw2007 : Nat) : Nat := max kw2006 kw2007

/-- Art. 12(2): the total kW of authorised vessels does not exceed the ceiling. -/
def cod7dCapacityLawful (authorisedKw kw2006 kw2007 : Nat) : Bool :=
  decide (authorisedKw ≤ cod7dCeiling kw2006 kw2007)

/-- Art. 12(2): a capacity equal to that of the busier of 2006 and 2007 is lawful, one kW more is
    not. -/
theorem cod7dCapacity_bound (a b : Nat) :
    cod7dCapacityLawful (max a b) a b = true ∧ cod7dCapacityLawful (max a b + 1) a b = false := by
  unfold cod7dCapacityLawful cod7dCeiling
  exact ⟨decide_eq_true (Nat.le_refl _), decide_eq_false (Nat.not_succ_le_self _)⟩

/-! ## Regionalisation, evaluation and delegation, Arts. 14 to 16 -/

/-- Art. 14(2): the first joint recommendations are due not later than 6 August 2019. -/
def firstJointRecommendations : Date := ⟨2019, 8, 6⟩

/-- Art. 14(2): later joint recommendations, 12 months after each evaluation under Art. 15. -/
def jointRecommendationsAfter (evaluationSubmitted : Date) : Date :=
  evaluationSubmitted.addMonths 12

/-- Art. 14(2): joint recommendations for a calendar year are due by 1 July of the previous
    year. -/
def jointRecommendationsFor (year : Nat) : Date := ⟨year - 1, 7, 1⟩

/-- Art. 15: the `n`th evaluation report (from 0) is due by 6 August 2023 plus `5 n` years. -/
def evaluationDue (n : Nat) : Date := ⟨2023 + 5 * n, 8, 6⟩

/-- Art. 15: the evaluation reports come in order. -/
theorem evaluationDue_mono {m n : Nat} (h : m < n) : evaluationDue m < evaluationDue n := by
  have hv : ∀ k, (evaluationDue k).Valid := by
    intro k; simp [evaluationDue, Date.Valid, daysInMonth]; omega
  apply Date.toDays_lt_of_key_lt (hv m) (hv n)
  simp only [evaluationDue, Date.key]
  omega

/-- Art. 16(2): start of the delegation of power. -/
def delegationStart : Date := ⟨2018, 8, 5⟩

/-- Art. 16(2): end of the `k`th five-year delegation period (from 0). -/
def delegationEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 16(2): the Commission's report is due nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * k + 51)

/-- Art. 16(2): Parliament or Council may oppose the extension not later than three months
    before the end of the period. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * k + 57)

/-- Art. 16(6): the objection period ends two months after notification, four if extended. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Arts. 14(2), 15 and 16(2): the first joint recommendations (6 August 2019) precede the
    report on the delegation (5 November 2022), the opposition deadline (5 May 2023), the end of
    the first period (5 August 2023) and the first evaluation (6 August 2023). -/
theorem deadlines_order :
    delegationReportDue 0 = ⟨2022, 11, 5⟩ ∧ oppositionDeadline 0 = ⟨2023, 5, 5⟩ ∧
      delegationEnd 0 = ⟨2023, 8, 5⟩ ∧
      firstJointRecommendations < delegationReportDue 0 ∧
      delegationReportDue 0 < oppositionDeadline 0 ∧ oppositionDeadline 0 < delegationEnd 0 ∧
      delegationEnd 0 < evaluationDue 0 := by
  decide

/-- Arts. 14(2) and 15: joint recommendations after the first evaluation, if submitted on the
    deadline, are due by 6 August 2024. -/
theorem jointAfterFirstEvaluation : jointRecommendationsAfter (evaluationDue 0) = ⟨2024, 8, 6⟩ := by
  decide

/-! ## EMFF, repeals and entry into force, Arts. 17 to 19 -/

/-- Art. 17: temporary cessation adopted to achieve the plan's objectives counts as temporary
    cessation under Art. 33(1)(a) and (c) of Regulation 508/2014 (EMFF). -/
def emffTemporaryCessation (adoptedForPlan : Bool) : Bool := adoptedForPlan

/-- Art. 18(1): repealed Regulations; Art. 18(2): references to them are read as references to
    this Regulation. -/
def repealed : List String := ["676/2007", "1342/2008"]

/-- Art. 19: publication in OJ L 179 of 16 July 2018. -/
def published : Date := ⟨2018, 7, 16⟩

/-- Art. 19: entry into force on the twentieth day following publication, 5 August 2018, which is
    also the start of the delegation of Art. 16(2). -/
theorem inForce : entryIntoForce published none = ⟨2018, 8, 5⟩ ∧
    entryIntoForce published none = delegationStart := by
  decide

/-! ## Completion: objectives, choice of safeguard measures, allocation and stocks of common
interest (Arts. 3(1) to (4), 7(4), 10(1), 13) -/

/-- Art. 3(1) to (4): the objectives of the plan. -/
inductive PlanObjective where
  /-- Art. 3(1): CFP objectives (Art. 2 of Regulation 1380/2013), precautionary approach,
  populations above levels producing MSY. -/
  | cfpAndMsy
  /-- Art. 3(2): elimination of discards and landing obligation. -/
  | discards
  /-- Art. 3(3): ecosystem-based approach, good environmental status by 2020 (Directive
  2008/56/EC, Art. 1(1)). -/
  | ecosystem
  /-- Art. 3(4)(a): descriptor 3 of Annex I to Directive 2008/56/EC fulfilled. -/
  | descriptor3
  /-- Art. 3(4)(b): other descriptors in proportion to the role of fisheries. -/
  | otherDescriptors
  deriving DecidableEq, Repr

def planObjectives : List PlanObjective :=
  [.cfpAndMsy, .discards, .ecosystem, .descriptor3, .otherDescriptors]

theorem planObjectives_length : planObjectives.length = 5 := rfl

/-- Art. 3(3): the year of good environmental status. -/
def goodEnvironmentalStatusYear : Nat := 2020

/-- Art. 7(4): the factors that determine the choice of safeguard measures. -/
inductive SafeguardFactor where
  | nature
  | seriousness
  | duration
  | repetition
  deriving DecidableEq, Repr

def safeguardFactors : List SafeguardFactor := [.nature, .seriousness, .duration, .repetition]

theorem safeguardFactors_length : safeguardFactors.length = 4 := rfl

/-- Art. 7(4): a choice of measures is properly reasoned when every factor was taken into
account (the factors considered are an input). -/
def choiceReasoned (considered : List SafeguardFactor) : Bool :=
  safeguardFactors.all considered.contains

theorem choice_without_duration_not_reasoned :
    choiceReasoned [.nature, .seriousness, .repetition] = false := by decide

/-- Art. 10(1): when allocating fishing opportunities under Art. 17 CFP, a Member State takes
account of the likely catch composition of vessels in mixed fisheries (input). -/
def allocationLawful (catchCompositionConsidered : Bool) : Bool := catchCompositionConsidered

/-- Art. 13(1): for stocks of common interest also exploited by third countries, the Union
seeks a formal agreement and, failing one, common arrangements. -/
inductive CommonStockArrangement where
  | formalAgreement
  | commonArrangements
  | none
  deriving DecidableEq, Repr

/-- Art. 13(1): the next step the Union must pursue. -/
def nextStep (sharedWithThirdCountry formalAgreementReached : Bool) : CommonStockArrangement :=
  if !sharedWithThirdCountry then .none
  else if formalAgreementReached then .formalAgreement
  else .commonArrangements

theorem no_agreement_common_arrangements : nextStep true false = .commonArrangements := rfl

/-- Art. 13(2): in joint management, the Union may exchange fishing opportunities with third
countries under Art. 33(2) of Regulation 1380/2013. -/
def mayExchangeWithThirdCountry (jointManagement : Bool) : Bool := jointManagement

end EuLaw.Fisheries.NorthSea
