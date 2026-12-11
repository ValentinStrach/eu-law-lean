import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Fisheries.LandingObligation

/-!
# Regulation (EU) 2019/472: multiannual plan for the Western Waters

Regulation (EU) 2019/472 of the European Parliament and of the Council of 19 March 2019
establishing a multiannual plan for stocks fished in the Western Waters and adjacent waters, and
for fisheries exploiting those stocks, amending Regulations (EU) 2016/1139 and (EU) 2018/973, and
repealing Council Regulations (EC) No 811/2004, (EC) No 2166/2005, (EC) No 388/2006, (EC) No
509/2007 and (EC) No 1300/2008 (OJ L 83, 25.3.2019, p. 1), ELI
<http://data.europa.eu/eli/reg/2019/472/oj>.

Source: consolidated version 02019R0472-20190814 (14 August 2019), retrieved from CELLAR on
11 December 2026. It includes the only amending act recorded by CELLAR, M1 (Regulation (EU)
2019/1241 on technical measures, OJ L 198, 25.7.2019, p. 105), which replaced the introductory
wording of Art. 9(1) and Art. 9(2). CELLAR records no later amending act.
Pending proposals were not checked against their text; none is modelled.

Units: fishing mortality F in thousandths (F = 0.25 is `250`); spawning stock biomass (or, for
Norway lobster, abundance) in tonnes or in the unit of the scientific advice; probabilities in
basis points.

## Checked figures and rules

* Art. 1(1): the plan covers 36 demersal stocks (points (1) to (36)), with Norway lobster by
  functional unit in points (22) to (25). Second subparagraph: delegated acts may adjust the stock
  areas but not beyond Union waters of ICES subareas 4 to 10 and CECAF zones 34.1.1, 34.1.2 and
  34.2.0. Art. 1(3): in adjacent waters only Arts. 4 and 7 and the measures related to fishing
  opportunities under Art. 8 apply. Art. 1(4): the plan also applies to by-catches caught in the
  Western Waters when fishing for the listed stocks, but ranges of FMSY and biomass safeguards
  set by another multiannual plan prevail. Art. 1(5) and (6): landing obligation details and
  technical measures.
* Art. 2(1): Western Waters are the North Western Waters (ICES subareas 5, excluding division 5a
  and only Union waters of division 5b, 6 and 7) and the South Western Waters (ICES subareas 8, 9
  and 10, CECAF zones 34.1.1, 34.1.2 and 34.2.0). Art. 2(2) to (9): range of FMSY, MSY Flower,
  MSY Fupper, FMSY point value, lower range (Flower to the point value), upper range (point value
  to Fupper), Blim, MSY Btrigger (abundance reference point for Norway lobster).
* Art. 4(1): target fishing mortality within the ranges of FMSY by 2020. Art. 4(3): the Council
  fixes fishing opportunities within the lower range of FMSY. Art. 4(4): they may be lower than
  the ranges. Art. 4(5): they may be fixed in the upper range only if the stock is above MSY
  Btrigger and (a) it is necessary for the Art. 3 objectives in mixed fisheries, (b) it is
  necessary to avoid serious harm caused by intra- or inter-species stock dynamics, or (c) to
  limit variations between consecutive years to not more than 20 %. Art. 4(6): without ranges a
  stock is managed under Art. 5. Art. 4(7): in any event less than a 5 % probability of the
  spawning stock biomass falling below Blim.
* Art. 5: by-catch stocks follow the best available scientific advice, and the precautionary
  approach when no adequate scientific information is available; mixed fisheries take account of
  the difficulty of fishing all stocks at MSY at the same time.
* Art. 6: Advisory Council recommendations limiting year-to-year variations may be taken into
  account only if the fishing opportunities comply with Arts. 4 and 8.
* Art. 7: MSY Btrigger and Blim are requested from ICES or a similar body.
* Art. 8(1): below MSY Btrigger all appropriate remedial measures are adopted and, notwithstanding
  Art. 4(3), fishing opportunities are consistent with a fishing mortality reduced below the
  upper range of FMSY, taking into account the decrease in biomass. Art. 8(2): below Blim further
  remedial measures are taken, which may include suspending the targeted fishery and the adequate
  reduction of fishing opportunities. Art. 8(3): they may include emergency measures (Arts. 12
  and 13 CFP) and Art. 9 measures. Art. 8(4): choice according to nature, seriousness, duration
  and repetition (not modelled).
* Art. 9 (para. 1, introductory wording, and para. 2 as replaced by Regulation 2019/1241):
  delegated technical measures (a) to (d), insofar as not covered by Regulation 2019/1241, which
  comply with Art. 15(4) of that Regulation.
* Art. 10(2): exchanges of fishing opportunities after notifying the Commission. Art. 10(3): the
  Norway lobster TAC for a management area may be the sum of the catch limits of its functional
  units and of the statistical rectangles outside them.
* Art. 11: the Council may set non-discriminatory limits for recreational fishermen when
  recreational fishing has a significant impact on fishing mortality.
* Art. 12: sole in the Western Channel (ICES division 7e): maximum days at sea for beam trawls of
  mesh size 80 mm or more and static nets of mesh size 220 mm or less, adjusted in the same
  proportion as fishing mortality.
* Art. 13(1): delegated acts specify the landing obligation details of Art. 15(5)(a) to (e) of
  Regulation 1380/2013. Art. 13(2): the landing obligation does not apply to recreational fishing.
* Art. 14: fishing authorisations per ICES zone (Art. 7 of Regulation 1224/2009), optional
  capacity limits, delegated capacity ceilings, public list of vessels.
* Art. 16: Art. 18(1) to (6) CFP (regionalisation) applies to Arts. 9, 13 and 14(2); first joint
  recommendations not later than 27 March 2020, then 12 months after each evaluation; for a
  given calendar year not later than 1 July of the previous year.
* Art. 17: evaluation by 27 March 2024 and every five years thereafter.
* Art. 18: delegation for five years from 26 March 2019, tacitly extended unless opposed not
  later than three months before the end of each period; report nine months before the end;
  objection period of two months, extendable by two months.
* Art. 19: temporary cessation measures adopted for the plan count as temporary cessation for
  Art. 33(1)(a) and (c) of Regulation 508/2014.
* Art. 22: repeal of Regulations 811/2004, 2166/2005, 388/2006, 509/2007 and 1300/2008;
  references to them are read as references to this Regulation.
* Art. 23: entry into force on the day following publication (25 March 2019), so 26 March 2019.
* Arts. 3 (objectives), 15 (stocks of common interest), 20 and 21 (amendments to Regulations
  2016/1139 and 2018/973) are not modelled.

## Case law

* C-330/22 (11 January 2024), paragraph 75: the deadline of the second subparagraph of Art. 2(2)
  CFP (MSY exploitation rate by 2020) applies strictly and without exception to the target
  stocks of Art. 1(1); for by-catch stocks the Council has discretion. Paragraph 77: where the
  targeted fishery is suspended under Art. 8(2), the stock may be caught only as by-catch.
  Paragraphs 59 and 90: the TACs at issue concerned stocks caught exclusively as by-catch,
  including cod in the Celtic Sea (a stock of Art. 1(1)(7)) whose targeted fishery was suspended
  because it was below Blim. The ruling found no factor affecting the validity of the 2020 TACs
  at issue.

## Assumptions

* C-330/22 is read as using "target stock" functionally: a stock of Art. 1(1) whose targeted
  fishery is suspended under Art. 8(2) is caught only as by-catch and falls outside the strict
  2020 deadline (`strictMsyDeadline`).
* Art. 8(1) "reduced below the upper range of FMSY, taking into account the decrease in biomass"
  is read as the proportional rule of the ICES MSY advice framework: F at most
  `FMSY point value * SSB / MSY Btrigger`. The text does not fix the formula; this reading gives
  F strictly below the point value (that is, below the upper range) whenever the point value is
  positive, and a ceiling that falls with the biomass. The strict comparison between below Blim
  and above MSY Btrigger (`belowBlim_lt_aboveTrigger`) only needs F strictly below the point
  value under MSY Btrigger, so it survives any reading of "below the upper range" as F below the
  FMSY point value. It compares ceilings, not every lawful F (`not_pointwise`), and Blim enters
  only through MSY Btrigger being at least Blim: Art. 8(2) sets no lower figure of its own.
* At SSB exactly equal to MSY Btrigger neither Art. 4(5) ("above") nor Art. 8(1) ("below")
  applies: the ceiling is the FMSY point value.
* Art. 4(5)(c) is available only when the TAC corresponding to the FMSY point value would be more
  than 20 % below the previous year's TAC: a higher F cannot limit an increase. The model does
  not cap F at the level that exactly limits the variation to 20 %.
* Art. 8(2) is modelled as a duty to adopt at least one further remedial measure in addition to
  the Art. 8(1) ceiling; the choice among them (Art. 8(4)) is not modelled.
* Art. 4(7) is an input: the probability, from the scientific advice, that SSB falls below Blim
  under the chosen F.
* MSY Btrigger is taken to be at least Blim (as in ICES advice); the text does not say so.
* In Art. 1(1), second subparagraph, "Union waters" is read as qualifying the ICES subareas only.
* The five-year delegation periods of Art. 18(2) are counted from 26 March 2019 to the same date
  five years later.
-/

namespace EuLaw.Fisheries.WesternWaters

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Stocks, Art. 1(1) -/

/-- Art. 1(1): species of the stocks covered by the plan. -/
inductive Species where
  | blackScabbardfish
  | roundnoseGrenadier
  | seabass
  | cod
  | megrims
  | anglerfish
  | haddock
  | whiting
  | hake
  | blueLing
  | norwayLobster
  | redSeabream
  | plaice
  | pollack
  | sole
  deriving DecidableEq, Repr

/-- Art. 1(1): a stock listed in the first subparagraph, with its point number and ICES area. -/
structure ListedStock where
  /-- Point of Art. 1(1), first subparagraph. -/
  point : Nat
  /-- Species. -/
  species : Species
  /-- ICES (or CECAF) area as written in the text. -/
  area : String
  deriving Repr

/-- Art. 1(1), first subparagraph, points (1) to (36). -/
def listedStocks : List ListedStock :=
  [ ⟨1, .blackScabbardfish, "ICES 1, 2, 4, 6-8, 10, 14, 3a, 5a, 5b, 9a, 12b"⟩,
    ⟨2, .roundnoseGrenadier, "ICES 6, 7, 5b"⟩,
    ⟨3, .seabass, "ICES 4b, 4c, 7a, 7d-h, 8a, 8b"⟩,
    ⟨4, .seabass, "ICES 6a, 7b, 7j"⟩,
    ⟨5, .seabass, "ICES 8c, 9a"⟩,
    ⟨6, .cod, "ICES 7a"⟩,
    ⟨7, .cod, "ICES 7e-k"⟩,
    ⟨8, .megrims, "ICES 4a, 6a"⟩,
    ⟨9, .megrims, "ICES 6b"⟩,
    ⟨10, .megrims, "ICES 7b-k, 8a, 8b, 8d"⟩,
    ⟨11, .megrims, "ICES 8c, 9a"⟩,
    ⟨12, .anglerfish, "ICES 7b-k, 8a, 8b, 8d"⟩,
    ⟨13, .anglerfish, "ICES 8c, 9a"⟩,
    ⟨14, .haddock, "ICES 6b"⟩,
    ⟨15, .haddock, "ICES 7a"⟩,
    ⟨16, .haddock, "ICES 7b-k"⟩,
    ⟨17, .whiting, "ICES 7b, 7c, 7e-k"⟩,
    ⟨18, .whiting, "ICES 8, 9a"⟩,
    ⟨19, .hake, "ICES 4, 6, 7, 3a, 8a, 8b, 8d"⟩,
    ⟨20, .hake, "ICES 8c, 9a"⟩,
    ⟨21, .blueLing, "ICES 6, 7, 5b"⟩,
    ⟨22, .norwayLobster, "ICES 6, 5b (FU 11, 12, 13, 6a outside FUs)"⟩,
    ⟨23, .norwayLobster, "ICES 7 (FU 14, 15, 16, 17, 19, 20-21, 22, outside FUs)"⟩,
    ⟨24, .norwayLobster, "ICES 8a, 8b, 8d, 8e (FU 23-24)"⟩,
    ⟨25, .norwayLobster, "ICES 9, 10, CECAF 34.1.1 (FU 26-27, 28-29, 30)"⟩,
    ⟨26, .redSeabream, "ICES 9"⟩,
    ⟨27, .plaice, "ICES 7d"⟩,
    ⟨28, .plaice, "ICES 7e"⟩,
    ⟨29, .pollack, "ICES 6, 7"⟩,
    ⟨30, .sole, "ICES 5, 12, 14, 6b"⟩,
    ⟨31, .sole, "ICES 7d"⟩,
    ⟨32, .sole, "ICES 7e"⟩,
    ⟨33, .sole, "ICES 7f, 7g"⟩,
    ⟨34, .sole, "ICES 7h, 7j, 7k"⟩,
    ⟨35, .sole, "ICES 8a, 8b"⟩,
    ⟨36, .sole, "ICES 8c, 9a"⟩ ]

/-- Art. 1(1): 36 stocks, numbered (1) to (36) in order. -/
theorem listedStocks_count :
    listedStocks.length = 36 ∧ listedStocks.map (·.point) = List.range' 1 36 := by
  decide

/-- Art. 1(1): number of listed stocks of a species. -/
def stocksOf (s : Species) : Nat := (listedStocks.filter (·.species == s)).length

/-- Art. 1(1): seven sole stocks, four megrim and four Norway lobster stocks, three seabass and
    three haddock stocks. -/
theorem stocksOf_values :
    stocksOf .sole = 7 ∧ stocksOf .megrims = 4 ∧ stocksOf .norwayLobster = 4 ∧
      stocksOf .seabass = 3 ∧ stocksOf .haddock = 3 ∧ stocksOf .cod = 2 := by
  decide

/-- Art. 1(1) and Art. 10(3): points (22) to (25) are the Norway lobster stocks managed by
    functional unit. -/
theorem nephrops_points :
    (listedStocks.filter (·.species == .norwayLobster)).map (·.point) = [22, 23, 24, 25] := by
  decide

/-! ## Areas, Art. 1 and Art. 2(1) -/

/-- Art. 2(1): the two parts of the Western Waters. -/
inductive Region where
  | northWestern
  | southWestern
  deriving DecidableEq, Repr

/-- Art. 2(1): a fishing zone: an ICES subarea with an optional division letter and whether only
    Union waters are meant, or a CECAF zone. -/
inductive Zone where
  | ices (subarea : Nat) (division : Option Char) (unionWaters : Bool)
  | cecaf (code : String)
  deriving DecidableEq, Repr

/-- Art. 2(1): the part of the Western Waters a zone belongs to: ICES subarea 5 only for Union
    waters of division 5b (division 5a is excluded), subareas 6 and 7 (North Western Waters),
    subareas 8, 9 and 10 and CECAF zones 34.1.1, 34.1.2 and 34.2.0 (South Western Waters). -/
def region : Zone → Option Region
  | .ices s d u =>
    if s = 5 then (if d = some 'b' ∧ u = true then some .northWestern else none)
    else if s = 6 ∨ s = 7 then some .northWestern
    else if s = 8 ∨ s = 9 ∨ s = 10 then some .southWestern
    else none
  | .cecaf c =>
    if c = "34.1.1" ∨ c = "34.1.2" ∨ c = "34.2.0" then some .southWestern else none

/-- Art. 2(1): the zone is in the Western Waters. -/
def inWesternWaters (z : Zone) : Bool := (region z).isSome

/-- Art. 1(1), second subparagraph: a delegated act adjusting stock areas may not extend them
    beyond Union waters of ICES subareas 4 to 10 and CECAF zones 34.1.1, 34.1.2 and 34.2.0. -/
def adjustmentAllowed : Zone → Bool
  | .ices s _ u => u && decide (4 ≤ s) && decide (s ≤ 10)
  | .cecaf c => decide (c = "34.1.1" ∨ c = "34.1.2" ∨ c = "34.2.0")


/-- Art. 1(1) and Art. 2(1): a Union-waters zone of the Western Waters may be used in an area
    adjustment. -/
theorem western_union_adjustable (s : Nat) (d : Option Char)
    (h : inWesternWaters (.ices s d true) = true) : adjustmentAllowed (.ices s d true) = true := by
  simp only [inWesternWaters, region] at h
  simp only [adjustmentAllowed, Bool.true_and, Bool.and_eq_true, decide_eq_true_eq]
  by_cases h5 : s = 5
  · omega
  · by_cases h67 : s = 6 ∨ s = 7
    · omega
    · by_cases h8 : s = 8 ∨ s = 9 ∨ s = 10
      · omega
      · simp [h5, h67, h8] at h

/-- Counterexample for Art. 1(1), second subparagraph: non-Union waters of ICES subarea 6 are in
    the Western Waters (Art. 2(1)) but a stock area may not be extended to them. -/
theorem nonUnion_not_adjustable :
    inWesternWaters (.ices 6 none false) = true ∧
      adjustmentAllowed (.ices 6 none false) = false := by
  decide

/-- Art. 2(1): division 5a is excluded and only Union waters of division 5b count. -/
theorem subarea5 :
    inWesternWaters (.ices 5 (some 'a') true) = false ∧
      inWesternWaters (.ices 5 (some 'b') false) = false ∧
      inWesternWaters (.ices 5 (some 'b') true) = true := by
  decide

/-- Art. 1(3) and the provisions of Chapters III to VIII: the provisions whose application in
    adjacent waters is at issue. -/
inductive Provision where
  /-- Art. 4. -/
  | targets
  /-- Art. 5. -/
  | byCatch
  /-- Art. 6. -/
  | variationLimits
  /-- Art. 7. -/
  | referencePoints
  /-- Art. 8, measures related to fishing opportunities. -/
  | safeguardOpportunities
  /-- Art. 8, other remedial measures. -/
  | safeguardOther
  /-- Art. 9. -/
  | technical
  /-- Art. 10. -/
  | allocation
  /-- Art. 11. -/
  | recreational
  /-- Art. 12. -/
  | soleEffort
  /-- Art. 13. -/
  | landingObligation
  /-- Art. 14(1) and (3). -/
  | authorisations
  /-- Art. 14(2). -/
  | capacityCeilings
  /-- Art. 1(1), second subparagraph. -/
  | areaAdjustment
  deriving DecidableEq, Repr

/-- Art. 1(3): in adjacent waters only Arts. 4 and 7 and the measures related to fishing
    opportunities under Art. 8 apply; in the Western Waters every provision applies. -/
def applies (inWestern : Bool) : Provision → Bool
  | .targets | .referencePoints | .safeguardOpportunities => true
  | _ => inWestern

/-- Art. 16(1): Art. 18(1) to (6) of Regulation 1380/2013 (regionalisation) applies to the
    measures under Arts. 9 and 13 and Art. 14(2). -/
def regionalised : Provision → Bool
  | .technical | .landingObligation | .capacityCeilings => true
  | _ => false

/-- Art. 18(2): the delegated powers of Art. 1(1), Arts. 9 and 13 and Art. 14(2). -/
def delegated : Provision → Bool
  | .areaAdjustment | .technical | .landingObligation | .capacityCeilings => true
  | _ => false

/-- Art. 1(3): the landing obligation provisions (Art. 13) do not apply in adjacent waters. -/
theorem adjacent_no_landing : applies false .landingObligation = false := rfl

/-- Arts. 16(1) and 18(2): every regionalised measure is adopted by delegated act. -/
theorem regionalised_delegated (p : Provision) (h : regionalised p = true) :
    delegated p = true := by
  cases p <;> simp_all [regionalised, delegated]

/-! ## Management regime, Art. 1(4), Art. 4(6) and Art. 5 -/

/-- Art. 1(1) and (4): a target stock listed in Art. 1(1) or a by-catch stock. -/
inductive StockKind where
  | listed
  | byCatch
  deriving DecidableEq, Repr

/-- Art. 1(4), Art. 4(6) and Art. 5: what is known about a stock. -/
structure StockInfo where
  /-- Art. 1(1) or Art. 1(4). -/
  kind : StockKind
  /-- Art. 4(2) and (6): ranges of FMSY are available. -/
  rangesAvailable : Bool
  /-- Art. 1(4), second sentence: ranges and biomass safeguards are set by another multiannual
      plan. -/
  otherPlan : Bool
  /-- Art. 5(2): adequate scientific information is available. -/
  adequateInformation : Bool
  deriving DecidableEq, Repr

/-- Art. 1(4), Art. 4 and Art. 5: management regimes. -/
inductive Regime where
  /-- Art. 4 targets and Art. 8 safeguards. -/
  | fmsyRanges
  /-- Art. 1(4), second sentence: ranges and safeguards of another multiannual plan. -/
  | otherPlan
  /-- Art. 5(1): best available scientific advice, consistent with Art. 3. -/
  | bestAdvice
  /-- Art. 5(2): precautionary approach (Art. 4(1)(8) of Regulation 1380/2013). -/
  | precautionary
  deriving DecidableEq, Repr

/-- Art. 1(4), Art. 4(6) and Art. 5: the regime of a stock. A listed stock without ranges of
    FMSY is managed under Art. 5 until ranges are available. -/
def regime (s : StockInfo) : Regime :=
  match s.kind with
  | .listed =>
    if s.rangesAvailable then .fmsyRanges
    else if s.adequateInformation then .bestAdvice else .precautionary
  | .byCatch =>
    if s.otherPlan then .otherPlan
    else if s.adequateInformation then .bestAdvice else .precautionary

/-- C-330/22, paragraphs 59, 75 and 90, reading Arts. 4, 5 and 8(2): the 2020 deadline for the
    MSY exploitation rate (Art. 2(2) CFP, Art. 4(1)) applies strictly to target stocks of
    Art. 1(1); stocks caught only as by-catch, including a listed stock whose targeted fishery is
    suspended under Art. 8(2), are managed with discretion. -/
def strictMsyDeadline (k : StockKind) (targetedSuspended : Bool) : Bool :=
  k == .listed && !targetedSuspended

/-- Art. 4(1): the year by which the target fishing mortality is reached. -/
def targetYear : Nat := 2020

/-- Art. 4(6) and Art. 5(2): a listed stock without ranges and without adequate information is
    managed under the precautionary approach. -/
theorem listed_noRanges_precautionary (s : StockInfo) (hk : s.kind = .listed)
    (hr : s.rangesAvailable = false) (hi : s.adequateInformation = false) :
    regime s = .precautionary := by
  simp [regime, hk, hr, hi]

/-- Art. 1(4): only listed stocks are managed by the ranges of FMSY of this plan. -/
theorem fmsyRanges_listed (s : StockInfo) (h : regime s = .fmsyRanges) : s.kind = .listed := by
  unfold regime at h
  cases hk : s.kind <;> simp only [hk] at h
  · rfl
  · split at h
    · cases h
    · split at h <;> cases h

/-! ## Ranges of FMSY and reference points, Arts. 2 and 7 -/

/-- Art. 2(2) to (5): a range of FMSY (F in thousandths). -/
structure FRanges where
  /-- Art. 2(3): MSY Flower. -/
  fLower : Nat
  /-- Art. 2(5): FMSY point value. -/
  fPoint : Nat
  /-- Art. 2(4): MSY Fupper. -/
  fUpper : Nat
  deriving DecidableEq, Repr

/-- Art. 2(3) to (5): Flower is the lowest and Fupper the highest value of the range. -/
def FRanges.wellFormed (r : FRanges) : Prop := r.fLower ≤ r.fPoint ∧ r.fPoint ≤ r.fUpper

/-- Art. 2(6): the lower range of FMSY, from MSY Flower to the FMSY point value. -/
def FRanges.inLower (r : FRanges) (f : Nat) : Bool := decide (r.fLower ≤ f ∧ f ≤ r.fPoint)

/-- Art. 2(7): the upper range of FMSY, from the FMSY point value to MSY Fupper. -/
def FRanges.inUpper (r : FRanges) (f : Nat) : Bool := decide (r.fPoint ≤ f ∧ f ≤ r.fUpper)

/-- Art. 2(6) and (7): the FMSY point value is the only value in both ranges. -/
theorem lower_upper_overlap (r : FRanges) (f : Nat) (h1 : r.inLower f = true)
    (h2 : r.inUpper f = true) : f = r.fPoint := by
  simp only [FRanges.inLower, FRanges.inUpper, decide_eq_true_eq] at h1 h2
  omega

/-- Art. 7: conservation reference points (biomass, or abundance for Norway lobster). -/
structure RefPoints where
  /-- Art. 2(8): Blim. -/
  bLim : Nat
  /-- Art. 2(9): MSY Btrigger. -/
  bTrigger : Nat
  deriving DecidableEq, Repr

/-- Arts. 4(5) and 8: status of a stock with respect to its reference points. -/
inductive Status where
  /-- Above MSY Btrigger: Art. 4(5) available. -/
  | aboveTrigger
  /-- Exactly at MSY Btrigger: neither Art. 4(5) nor Art. 8(1). -/
  | atTrigger
  /-- Below MSY Btrigger, not below Blim: Art. 8(1). -/
  | belowTrigger
  /-- Below Blim: Art. 8(1) and (2). -/
  | belowBlim
  deriving DecidableEq, Repr

/-- Arts. 4(5) and 8: status of a stock with spawning stock biomass (or abundance) `ssb`. -/
def status (p : RefPoints) (ssb : Nat) : Status :=
  if ssb < p.bLim then .belowBlim
  else if ssb < p.bTrigger then .belowTrigger
  else if ssb = p.bTrigger then .atTrigger
  else .aboveTrigger

/-- Art. 8(1) and (2): with MSY Btrigger at least Blim, a stock below Blim is also below MSY
    Btrigger, so both paragraphs apply. -/
theorem belowBlim_belowTrigger (p : RefPoints) (hp : p.bLim ≤ p.bTrigger) (ssb : Nat)
    (h : status p ssb = .belowBlim) : ssb < p.bTrigger := by
  unfold status at h
  by_cases h1 : ssb < p.bLim
  · omega
  · rw [ite_eq_right h1] at h; split at h
    · cases h
    · split at h <;> cases h

/-! ## Grounds for the upper range, Art. 4(5) -/

/-- Art. 4(5): the facts relevant to the three grounds for using the upper range. -/
structure Grounds where
  /-- Art. 4(5)(a): necessary for the Art. 3 objectives in mixed fisheries (advice or evidence). -/
  mixedFisheries : Bool
  /-- Art. 4(5)(b): necessary to avoid serious harm from intra- or inter-species dynamics. -/
  seriousHarm : Bool
  /-- Art. 4(5)(c): the TAC of the previous year. -/
  previousTac : Nat
  /-- Art. 4(5)(c): the TAC corresponding to the FMSY point value. -/
  tacAtFPoint : Nat
  deriving DecidableEq, Repr

/-- Art. 4(5)(c): the lower range would cut the fishing opportunities by more than 20 %. -/
def Grounds.variation (g : Grounds) : Bool := decide (g.tacAtFPoint * 100 < g.previousTac * 80)

/-- Art. 4(5)(a) to (c): at least one ground is met. -/
def Grounds.any (g : Grounds) : Bool := g.mixedFisheries || g.seriousHarm || g.variation

/-- Art. 4(5)(c): a cut of exactly 20 % is not a ground; a cut of 20.1 % is. -/
theorem variation_twenty :
    (Grounds.mk false false 1000 800).variation = false ∧
      (Grounds.mk false false 1000 799).variation = true := by
  decide

/-! ## Fishing opportunities as a function of stock status, Arts. 4 and 8 -/

/-- Helper for Art. 8(1): the proportional ceiling `f * s / t` is at most `f` when `s ≤ t`. -/
theorem scaled_le (f s t : Nat) (h : s ≤ t) : f * s / t ≤ f :=
  Nat.div_le_of_le_mul (by rw [Nat.mul_comm t f]; exact Nat.mul_le_mul_left f h)

/-- Helper for Art. 8(1): the proportional ceiling is strictly below `f` when `s < t`. -/
theorem scaled_lt (f s t : Nat) (hf : 0 < f) (h : s < t) : f * s / t < f :=
  Nat.div_lt_of_lt_mul (by rw [Nat.mul_comm t f]; exact Nat.mul_lt_mul_of_pos_left h hf)

/-- Arts. 4(3), 4(5) and 8(1): the highest fishing mortality on which fishing opportunities may
    be based. Below MSY Btrigger: the FMSY point value reduced in proportion to the biomass
    (assumption, Art. 8(1)); above MSY Btrigger with an Art. 4(5) ground: MSY Fupper; otherwise
    the FMSY point value (the top of the lower range, Art. 4(3)). -/
def maxF (r : FRanges) (p : RefPoints) (g : Grounds) (ssb : Nat) : Nat :=
  if ssb < p.bTrigger then r.fPoint * ssb / p.bTrigger
  else if p.bTrigger < ssb ∧ g.any = true then r.fUpper
  else r.fPoint

/-- Art. 8(2): remedial measures. -/
inductive Remedial where
  /-- Art. 8(3)(a): emergency measures, Arts. 12 and 13 of Regulation 1380/2013. -/
  | emergency
  /-- Art. 8(3)(b): technical measures under Art. 9. -/
  | technical
  /-- Art. 8(2): suspension of the targeted fishery. -/
  | suspendTargetedFishery
  /-- Art. 8(2): adequate reduction of fishing opportunities. -/
  | reduceOpportunities
  deriving DecidableEq, Repr

/-- Arts. 4 and 8: a Council decision fixing fishing opportunities for a listed stock. -/
structure Decision where
  /-- Fishing mortality on which the opportunities are based (thousandths). -/
  f : Nat
  /-- Art. 4(7): probability, per the advice, that SSB falls below Blim (basis points). -/
  riskBelowBlimBp : Nat
  /-- Art. 8(2): further remedial measures adopted. -/
  further : List Remedial
  deriving DecidableEq, Repr

/-- Arts. 4(3) to (5), 4(7), 8(1) and 8(2): the decision is lawful. Art. 4(4) allows any F
    below the ranges, so there is no lower bound. -/
def lawful (r : FRanges) (p : RefPoints) (g : Grounds) (ssb : Nat) (d : Decision) : Bool :=
  decide (d.f ≤ maxF r p g ssb) && decide (d.riskBelowBlimBp < 500) &&
    (decide (p.bLim ≤ ssb) || !d.further.isEmpty)

/-- Art. 8(2) and C-330/22, paragraph 77: once the targeted fishery is suspended the stock may be
    caught only as by-catch. -/
def targetedFishingAllowed (d : Decision) : Bool := !d.further.contains .suspendTargetedFishery

/-- Helper for Arts. 4 and 8: a lawful decision respects the ceiling. -/
theorem lawful_le_maxF {r : FRanges} {p : RefPoints} {g : Grounds} {ssb : Nat} {d : Decision}
    (h : lawful r p g ssb d = true) : d.f ≤ maxF r p g ssb := by
  simp only [lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1

/-- Art. 4(7): a lawful decision keeps the probability of falling below Blim under 5 %. -/
theorem lawful_risk {r : FRanges} {p : RefPoints} {g : Grounds} {ssb : Nat} {d : Decision}
    (h : lawful r p g ssb d = true) : d.riskBelowBlimBp < 500 := by
  simp only [lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 8(2): below Blim a lawful decision includes at least one further remedial measure. -/
theorem lawful_belowBlim_further {r : FRanges} {p : RefPoints} {g : Grounds} {ssb : Nat}
    {d : Decision} (h : lawful r p g ssb d = true) (hb : ssb < p.bLim) : d.further ≠ [] := by
  simp only [lawful, Bool.and_eq_true, decide_eq_true_eq, Bool.or_eq_true, Bool.not_eq_true',
    List.isEmpty_eq_false_iff] at h
  rcases h.2 with h2 | h2
  · omega
  · exact h2

/-- Arts. 4(1) and 4(5): the ceiling never exceeds MSY Fupper. -/
theorem maxF_le_fUpper (r : FRanges) (hr : r.wellFormed) (p : RefPoints) (g : Grounds)
    (ssb : Nat) : maxF r p g ssb ≤ r.fUpper := by
  unfold maxF
  have hw := hr.2
  by_cases h1 : ssb < p.bTrigger
  · rw [ite_eq_left h1]; have := scaled_le r.fPoint ssb p.bTrigger (Nat.le_of_lt h1); omega
  · rw [ite_eq_right h1]; split <;> omega

/-- Art. 4(3) and (5): without a ground of Art. 4(5), fishing opportunities stay within the
    lower range (at most the FMSY point value). -/
theorem maxF_noGround (r : FRanges) (p : RefPoints) (g : Grounds) (hg : g.any = false)
    (ssb : Nat) : maxF r p g ssb ≤ r.fPoint := by
  unfold maxF
  by_cases h1 : ssb < p.bTrigger
  · rw [ite_eq_left h1]; exact scaled_le r.fPoint ssb p.bTrigger (Nat.le_of_lt h1)
  · rw [ite_eq_right h1, ite_eq_right (by simp [hg])]; exact Nat.le_refl _

/-- Art. 4(5): a fishing mortality in the upper range above the point value requires the stock
    to be above MSY Btrigger and one of the grounds (a) to (c). -/
theorem upper_requires (r : FRanges) (p : RefPoints) (g : Grounds) (ssb : Nat) (d : Decision)
    (h : lawful r p g ssb d = true) (hf : r.fPoint < d.f) :
    p.bTrigger < ssb ∧ g.any = true := by
  have hle := lawful_le_maxF h
  unfold maxF at hle
  by_cases h1 : ssb < p.bTrigger
  · rw [ite_eq_left h1] at hle; have := scaled_le r.fPoint ssb p.bTrigger (Nat.le_of_lt h1); omega
  · rw [ite_eq_right h1] at hle
    by_cases h2 : p.bTrigger < ssb ∧ g.any = true
    · exact h2
    · rw [ite_eq_right h2] at hle; omega

/-- Art. 8(1): below MSY Btrigger the fishing mortality is reduced below the upper range (strictly
    below the FMSY point value, when that value is positive). -/
theorem belowTrigger_lt_fPoint (r : FRanges) (p : RefPoints) (g : Grounds) (ssb : Nat)
    (d : Decision) (hpt : 0 < r.fPoint) (hs : ssb < p.bTrigger)
    (h : lawful r p g ssb d = true) : d.f < r.fPoint := by
  have hle := lawful_le_maxF h
  unfold maxF at hle
  rw [ite_eq_left hs] at hle
  have := scaled_lt r.fPoint ssb p.bTrigger hpt hs
  omega

/-- Art. 8(1): the ceiling takes into account the decrease in biomass: it is monotone in the
    biomass. -/
theorem maxF_mono (r : FRanges) (hr : r.fPoint ≤ r.fUpper) (p : RefPoints) (g : Grounds)
    {a b : Nat} (h : a ≤ b) : maxF r p g a ≤ maxF r p g b := by
  unfold maxF
  by_cases ha : a < p.bTrigger
  · rw [ite_eq_left ha]
    by_cases hb : b < p.bTrigger
    · rw [ite_eq_left hb]; exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
    · rw [ite_eq_right hb]
      have := scaled_le r.fPoint a p.bTrigger (Nat.le_of_lt ha)
      split <;> omega
  · have hb : ¬ b < p.bTrigger := by omega
    rw [ite_eq_right ha, ite_eq_right hb]
    by_cases hga : p.bTrigger < a ∧ g.any = true
    · have hgb : p.bTrigger < b ∧ g.any = true := ⟨by omega, hga.2⟩
      rw [ite_eq_left hga, ite_eq_left hgb]; exact Nat.le_refl _
    · rw [ite_eq_right hga]; split <;> omega

/-- Art. 8(2): below Blim the ceiling is at most the FMSY point value scaled by Blim over MSY
    Btrigger. -/
theorem maxF_belowBlim (r : FRanges) (p : RefPoints) (g : Grounds) (hp : p.bLim ≤ p.bTrigger)
    (ssb : Nat) (hs : ssb < p.bLim) : maxF r p g ssb ≤ r.fPoint * p.bLim / p.bTrigger := by
  unfold maxF
  rw [ite_eq_left (by omega)]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.le_of_lt hs))

/-- Arts. 4 and 8: below Blim the highest permitted fishing mortality is strictly lower than
    above MSY Btrigger, whatever the Art. 4(5) grounds on either side. -/
theorem belowBlim_lt_aboveTrigger (r : FRanges) (hr : r.fPoint ≤ r.fUpper) (hpt : 0 < r.fPoint)
    (p : RefPoints) (hp : p.bLim ≤ p.bTrigger) (g₁ g₂ : Grounds) {s₁ s₂ : Nat}
    (h₁ : s₁ < p.bLim) (h₂ : p.bTrigger < s₂) : maxF r p g₁ s₁ < maxF r p g₂ s₂ := by
  have ha : maxF r p g₁ s₁ < r.fPoint := by
    unfold maxF; rw [ite_eq_left (by omega)]; exact scaled_lt r.fPoint s₁ p.bTrigger hpt (by omega)
  have hb : r.fPoint ≤ maxF r p g₂ s₂ := by
    unfold maxF; rw [ite_eq_right (by omega)]; split <;> omega
  omega

/-- Arts. 4 and 8: every lawful decision below Blim rests on a lower fishing mortality than the
    highest fishing mortality permitted above MSY Btrigger, and that highest value is itself
    available to a lawful decision (with a risk below 5 %). -/
theorem lawful_belowBlim_lt (r : FRanges) (hr : r.fPoint ≤ r.fUpper) (hpt : 0 < r.fPoint)
    (p : RefPoints) (hp : p.bLim ≤ p.bTrigger) (g₁ g₂ : Grounds) {s₁ s₂ : Nat}
    (h₁ : s₁ < p.bLim) (h₂ : p.bTrigger < s₂) (d : Decision) (hd : lawful r p g₁ s₁ d = true) :
    d.f < maxF r p g₂ s₂ ∧ lawful r p g₂ s₂ ⟨maxF r p g₂ s₂, 0, []⟩ = true := by
  refine ⟨Nat.lt_of_le_of_lt (lawful_le_maxF hd) (belowBlim_lt_aboveTrigger r hr hpt p hp g₁ g₂
    h₁ h₂), ?_⟩
  simp only [lawful, Nat.le_refl, decide_true, Bool.true_and, Bool.and_eq_true,
    decide_eq_true_eq, Bool.or_eq_true]
  exact ⟨by omega, Or.inl (by omega)⟩

/-- Fishing opportunities from fishing mortality: with a forecast `catchAt` that is monotone in
    F, the highest TAC below Blim is at most the highest TAC above MSY Btrigger (Arts. 4 and 8). -/
theorem tac_belowBlim_le (r : FRanges) (hr : r.fPoint ≤ r.fUpper) (hpt : 0 < r.fPoint)
    (p : RefPoints) (hp : p.bLim ≤ p.bTrigger) (g₁ g₂ : Grounds) {s₁ s₂ : Nat}
    (h₁ : s₁ < p.bLim) (h₂ : p.bTrigger < s₂) (catchAt : Nat → Nat)
    (hc : ∀ a b, a ≤ b → catchAt a ≤ catchAt b) :
    catchAt (maxF r p g₁ s₁) ≤ catchAt (maxF r p g₂ s₂) :=
  hc _ _ (Nat.le_of_lt (belowBlim_lt_aboveTrigger r hr hpt p hp g₁ g₂ h₁ h₂))

/-- Helper for Arts. 4 and 8: example ranges (F 0.20, 0.30, 0.40) for the counterexample and
    witness below. -/
def exRanges : FRanges := ⟨200, 300, 400⟩

/-- Helper for Arts. 7 and 8: example reference points (Blim 1 000 t, MSY Btrigger 2 000 t). -/
def exRefs : RefPoints := ⟨1000, 2000⟩

/-- Helper for Art. 4(5): example without grounds. -/
def noGrounds : Grounds := ⟨false, false, 0, 0⟩

/-- Counterexample for Arts. 4(4) and 8: the comparison holds for the ceilings, not pointwise.
    A lawful F of 0.10 below Blim (with a further measure) exceeds a lawful F of 0.05 above MSY
    Btrigger, since Art. 4(4) allows fishing below the ranges. -/
theorem not_pointwise :
    lawful exRanges exRefs noGrounds 900 ⟨100, 300, [.technical]⟩ = true ∧
      lawful exRanges exRefs noGrounds 3000 ⟨50, 100, []⟩ = true ∧ ¬ (100 < 50) := by
  decide

/-- Non-vacuity for Art. 8(2): at 900 t (below Blim) the ceiling is 0.135 and a decision with
    a positive F and a suspension of the targeted fishery is lawful. -/
theorem belowBlim_witness :
    maxF exRanges exRefs noGrounds 900 = 135 ∧
      lawful exRanges exRefs noGrounds 900 ⟨135, 200, [.suspendTargetedFishery]⟩ = true ∧
      targetedFishingAllowed ⟨135, 200, [.suspendTargetedFishery]⟩ = false := by
  decide

/-- Art. 8(2): below Blim a decision without further measures is unlawful even at F = 0. -/
theorem belowBlim_needs_measure :
    lawful exRanges exRefs noGrounds 900 ⟨0, 0, []⟩ = false := by decide

/-! ## Art. 6: limiting year-to-year variations -/

/-- Art. 6: an Advisory Council recommendation may be followed only if the resulting decision
    complies with Arts. 4 and 8. -/
def recommendationUsable (r : FRanges) (p : RefPoints) (g : Grounds) (ssb : Nat)
    (recommended : Decision) : Bool :=
  lawful r p g ssb recommended

/-! ## Fishing opportunities, Art. 10 -/

/-- Art. 10(2): Member States may exchange fishing opportunities after notifying the
    Commission (Art. 16(8) of Regulation 1380/2013). -/
def exchangeLawful (notifiedCommission : Bool) : Bool := notifiedCommission

/-- Art. 10(3): the Norway lobster TAC of a management area (points (22) to (25) of Art. 1(1))
    may be the sum of the catch limits of its functional units and of the statistical rectangles
    outside them. -/
def nephropsAreaTac (fuLimits : List Nat) (outsideFu : Nat) : Nat := fuLimits.sum + outsideFu

/-- Art. 10(3): the area TAC is at least the limit set for the rectangles outside the units. -/
theorem nephropsAreaTac_ge (fu : List Nat) (o : Nat) : o ≤ nephropsAreaTac fu o := by
  unfold nephropsAreaTac; omega

/-! ## Recreational fisheries, Art. 11 -/

/-- Art. 11(1): the Council may set non-discriminatory limits for recreational fishermen when
    scientific advice indicates a significant impact on the fishing mortality of a listed stock. -/
def mayLimitRecreational (significantImpact : Bool) : Bool := significantImpact

/-! ## Effort for sole in the Western Channel, Art. 12 -/

/-- Art. 12(2): gear in the Western Channel. -/
inductive Gear where
  | beamTrawl
  | staticNet
  | other
  deriving DecidableEq, Repr

/-- Art. 12(2): vessels subject to the days-at-sea limit: beam trawls of mesh size 80 mm or more
    and static nets of mesh size 220 mm or less. -/
def effortCovered : Gear → Nat → Bool
  | .beamTrawl, mesh => decide (80 ≤ mesh)
  | .staticNet, mesh => decide (mesh ≤ 220)
  | .other, _ => false

/-- Art. 12(3): days at sea adjusted in the same proportion as fishing mortality (rounded down). -/
def adjustedDays (days fOld fNew : Nat) : Nat := days * fNew / fOld

/-- Art. 12(3): a reduction of fishing mortality never increases the days at sea. -/
theorem adjustedDays_le (days fOld fNew : Nat) (h : fNew ≤ fOld) :
    adjustedDays days fOld fNew ≤ days := by
  unfold adjustedDays
  exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm fOld days]; exact Nat.mul_le_mul_left days h)

/-! ## Landing obligation, Art. 13 -/

/-- Art. 13(2): commercial or recreational fishing. -/
inductive Purpose where
  | commercial
  | recreational
  deriving DecidableEq, Repr

/-- Art. 1(5) and Art. 13: the landing obligation of Art. 15(1) of Regulation 1380/2013 applies
    in the Western Waters (outside the Mediterranean) to species subject to catch limits, but not
    to recreational fishing (Art. 13(2)). -/
def landingObligationApplies (p : Purpose) (s : LandingObligation.Species) : Bool :=
  match p with
  | .commercial => LandingObligation.subject .other s
  | .recreational => false

/-- Art. 13(2): recreational fishing is never subject to the landing obligation, even where the
    Council sets limits under Art. 11. -/
theorem recreational_exempt (s : LandingObligation.Species) :
    landingObligationApplies .recreational s = false := rfl

/-- Art. 13 with Art. 15(1) CFP: a commercial catch of a species under catch limits, with no
    exemption, may not be returned to the sea. -/
theorem commercial_no_discard (s : LandingObligation.Species) (h : s.catchLimits = true)
    (b : Bool) : LandingObligation.useLawful .other s false b .returnedToSea = false :=
  LandingObligation.no_discard .other s (by simp [LandingObligation.subject, h]) b

/-- Art. 13(1) with Art. 15(5)(c) CFP: a de minimis exemption specified by delegated act stays
    within the de minimis limits of the CFP (year `k` of the landing obligation). -/
def deMinimisWithinCfp (k totalCatches discards : Nat) : Bool :=
  LandingObligation.deMinimisLawful k totalCatches discards

/-! ## Access to waters, Art. 14 -/

/-- Art. 14(1) and (3): a vessel holds a fishing authorisation for the zones listed in it. -/
structure Authorisation where
  /-- Zones of Art. 1(1) covered by the authorisation. -/
  zones : List Zone
  /-- Art. 14(3): the vessel is on the published list. -/
  listed : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1): a vessel may fish in a zone of Art. 1(1) only with an authorisation for it. -/
def mayFishIn (a : Authorisation) (z : Zone) : Bool := a.zones.contains z

/-! ## Regionalisation, evaluation and delegation, Arts. 16 to 18 -/

/-- Art. 16(2): the first joint recommendations are due not later than 27 March 2020. -/
def firstJointRecommendations : Date := ⟨2020, 3, 27⟩

/-- Art. 16(2): later joint recommendations, 12 months after each evaluation under Art. 17. -/
def jointRecommendationsAfter (evaluationSubmitted : Date) : Date :=
  evaluationSubmitted.addMonths 12

/-- Art. 16(2): joint recommendations for a calendar year are due by 1 July of the previous
    year. -/
def jointRecommendationsFor (year : Nat) : Date := ⟨year - 1, 7, 1⟩

/-- Art. 17: the `n`th evaluation report (from 0) is due by 27 March 2024 plus `5 n` years. -/
def evaluationDue (n : Nat) : Date := ⟨2024 + 5 * n, 3, 27⟩

/-- Art. 18(2): start of the delegation of power. -/
def delegationStart : Date := ⟨2019, 3, 26⟩

/-- Art. 18(2): end of the `k`th five-year delegation period (from 0). -/
def delegationEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 18(2): the Commission's report is due nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * k + 51)

/-- Art. 18(2): Parliament or Council may oppose the extension not later than three months
    before the end of the period. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * k + 57)

/-- Art. 18(6): the objection period ends two months after notification, four if extended. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 18(2): in the first period the report (26 June 2023) comes before the opposition
    deadline (26 December 2023), which comes before the end (26 March 2024). -/
theorem delegation_order :
    delegationReportDue 0 = ⟨2023, 6, 26⟩ ∧ oppositionDeadline 0 = ⟨2023, 12, 26⟩ ∧
      delegationEnd 0 = ⟨2024, 3, 26⟩ ∧
      delegationReportDue 0 < oppositionDeadline 0 ∧ oppositionDeadline 0 < delegationEnd 0 := by
  decide

/-- Art. 18(6): an act notified on 15 January 2026 can enter into force after 15 March 2026,
    or after 15 May 2026 if the period is extended. -/
theorem objectionEnd_example :
    objectionEnd ⟨2026, 1, 15⟩ false = ⟨2026, 3, 15⟩ ∧
      objectionEnd ⟨2026, 1, 15⟩ true = ⟨2026, 5, 15⟩ := by
  decide

/-! ## Repeals and entry into force, Arts. 19, 22 and 23 -/

/-- Art. 19: temporary cessation adopted to achieve the plan's objectives counts as temporary
    cessation under Art. 33(1)(a) and (c) of Regulation 508/2014 (EMFF). -/
def emffTemporaryCessation (adoptedForPlan : Bool) : Bool := adoptedForPlan

/-- Art. 22(1): repealed Regulations; Art. 22(2): references to them are read as references to
    this Regulation. -/
def repealed : List String := ["811/2004", "2166/2005", "388/2006", "509/2007", "1300/2008"]

/-- Art. 22(1): five Regulations repealed. -/
theorem repealed_count : repealed.length = 5 := rfl

/-- Art. 23: publication in OJ L 83 of 25 March 2019. -/
def published : Date := ⟨2019, 3, 25⟩

/-- Art. 23: entry into force on the day following publication, 26 March 2019, which is also the
    start of the delegation of Art. 18(2). -/
theorem inForce : entryIntoForce published (some .dayFollowing) = ⟨2019, 3, 26⟩ ∧
    entryIntoForce published (some .dayFollowing) = delegationStart := by
  decide

end EuLaw.Fisheries.WesternWaters
