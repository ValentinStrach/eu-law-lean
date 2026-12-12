import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Competition.MergerProcedure
import EuLawLean.GDPR.Breach
import EuLawLean.Fisheries.Quotas
import EuLawLean.Fisheries.Control

/-!
# Regulation (EU) 2023/2053: multiannual management plan for bluefin tuna

Regulation (EU) 2023/2053 of the European Parliament and of the Council of 13 September 2023
establishing a multiannual management plan for bluefin tuna in the eastern Atlantic and the
Mediterranean, amending Regulations (EC) No 1936/2001, (EU) 2017/2107, and (EU) 2019/833 and
repealing Regulation (EU) 2016/1627 (OJ L 238, 27.9.2023, p. 1), ELI
<http://data.europa.eu/eli/reg/2023/2053/oj>.

Source: consolidated version 02023R2053-20260514 (14 May 2026), retrieved from CELLAR on
11 December 2026. It includes M1 (Regulation (EU) 2024/897), M2 (Delegated Regulation 2024/1389),
M3 (Delegated Regulation 2024/2925), M4 (Delegated Regulation 2025/837) and M5 (Delegated
Regulation 2026/497, OJ L 13.5.2026, in force on the following day), which implements ICCAT
Recommendation 25-04 (recital 3 of 2026/497): it replaced Art. 8(2) (carry-over of up to 20 %),
Art. 17(1) (purse seine season from 19 May to 1 July) and Art. 17(4a), and inserted Art. 17(4b).
The text of Art. 17(1) before M5 was not read and is not modelled.

Two later amending acts were read on CELLAR in this run and are modelled with a date switch:
* Delegated Regulation (EU) 2026/2019 (OJ L 20.11.2026, in force on the following day,
  21 November 2026) replaced Art. 16(1): the national plans are due by 16 January instead of
  31 January. It also replaced the forms in Annexes VI and XIV (not modelled).
* Regulation (EU) 2026/2534 (OJ L 27.11.2026, in force on the twentieth day following, 17 December
  2026), Art. 7: Art. 46a(1) (minimum distance of the towing vessel from the farm reduced from
  1 to 0.1 nautical miles), Art. 46a(6) (the absolute limit of 7 September for caging is
  removed), Art. 56b(1) (presence of the competent authority at intra-farm transfers no longer
  required) and new Art. 56b(1a) (5 % margin, release beyond it). Its other changes (Arts. 30(6),
  34(3) to (5a) and (7), 42(3), 43(1), 49(2a), 65 and 66) are not modelled.
Pending proposals were not checked against their text; none is modelled.

Units: weights in grams or kilograms as stated, fork lengths in millimetres, capacities and
quotas in kilograms, percentages as whole numbers, by-catch levels in basis points, times in
minutes from an arbitrary origin (as in `EuLaw.GDPR.Breach`), dates as `EuLaw.Time.Date`.

## Checked figures and rules

* Art. 6(1): individual quotas for catching vessels over 24 m length overall on the list of
  Art. 26. Art. 6(3): chartering is not permitted.
* Art. 7(2)(a): annual carry-over declaration of live fish in farms by 25 May.
* Art. 8(1): no automatic carry-over of unused quota; Art. 8(2) (M5): a Member State may request
  to transfer at most 20 % of its annual quota to the following year.
* Art. 10: overfishing not remedied by exchanges: Arts. 37 and 105 of Regulation 1224/2009 apply
  (reused from `EuLaw.Fisheries.Quotas`).
* Art. 11(4): sectorial quotas of Art. 11(2) and (3) are exempt from the 5 tonnes minimum quota.
* Art. 13(2): purse seine capacity varies by at most 20 % from the 2018 baseline declared to
  ICCAT. Art. 13(3): more purse seiners only by conversion from other national bluefin fleets,
  commensurate with fishing opportunities and without an overall capacity increase on the
  previous year; Art. 13(5): conversion ratio from the 2009 SCRS catch rates.
* Art. 15(4): maximum farm input at the level registered with ICCAT for 2005, 2006, 2007 or 2008.
* Art. 16(1): plans by 31 January (from 21 November 2026, by 16 January, 2026/2019); Art. 16(2):
  the Union annual plan to ICCAT by 15 February.
* Art. 17(1) (M5): purse seine season 19 May to 1 July. Art. 17(2): Cyprus and Greece, on request
  in the fishing plan, Eastern Mediterranean (FAO 37.3.1 and 37.3.2) 15 May to 1 July.
  Art. 17(3): Croatia, on request, farming in the Adriatic (FAO 37.2.1) 26 May to 15 July.
  Art. 17(4): seasons of paragraphs 1 to 3 extended by the days lost to weather, up to 10 days.
  Art. 17(4a) (M5): Cantabrian Sea (ICES 27.8.b and 27.8.c), farming, 26 May to 31 August.
  Art. 17(4b) (M5): Spain, on request in its 2026 plan, Canary Islands pilot project, FAO 34,
  15 March to 30 May. Art. 17(5): large-scale pelagic longliners (over 24 m, Art. 5) 1 January
  to 31 May, except west of 10° W and north of 42° N. Art. 17(6): other fleets, national seasons.
* Art. 19(1): minimum size 30 kg or 115 cm fork length, also for by-catch and recreational
  fisheries. Art. 19(2): 8 kg or 75 cm for (a) eastern Atlantic baitboats and trolling boats,
  (b) Mediterranean small-scale coastal fresh fish fishery by baitboats, longliners and
  handliners, (c) Adriatic, Croatian vessels, farming. Art. 19(5): dead discards below size count
  against the quota.
* Annex I(1): capacity of the Art. 19(2) fleets capped at the 2006 (baitboats, trolling) or 2008
  (Mediterranean artisanal, Adriatic) numbers; small-scale coastal vessels in the Gulf of Lion
  up to 10 % above 2008. Annex I(2): at most 7 % of the quota to baitboats and trolling boats,
  2 % (Gulf of Lion 4 %) to the Mediterranean coastal artisanal fresh fish fishery, 90 % to
  Adriatic farming vessels. Annex I(3) (M4): France, at most 100 t of fish of at least 6.4 kg or
  70 cm by vessels under 17 m in the Bay of Biscay. Annex I(4): Croatia, 6.4 kg or 66 cm for at
  most 7 % by weight of its Adriatic farming catch.
* Art. 20(1) and (2): vessels and traps fishing actively: up to 5 % by number of incidental
  catches between 8 and 30 kg (or 75 and 115 cm), on the total retained after each operation.
  Art. 20(3): deducted from the quota.
* Art. 21(2): by-catch level set in the annual fishing plan, at most 20 % of total catches on
  board at the end of the trip, by weight or number (number only for ICCAT tuna and tuna-like
  species); Art. 21(3) and (4): dead by-catch counts against the flag quota or, without a national
  quota, the Union by-catch quota; Art. 21(5): once the quota is exhausted no catch, release, no
  processing or marketing of dead fish; Art. 21(6): marketing only with the eBCD.
* Art. 21a: support vessels may not retain bluefin tuna. Art. 22: no aerial means to search.
* Art. 23(2) and 25(4): dead fish in recreational and catch, tag and release fisheries count
  against the quota. Art. 24(2): at most one bluefin tuna per vessel per day. Art. 24(3): no
  marketing. Art. 24(4): catch data for the preceding year by 30 June.
* Art. 30(1) to (3) and (5): joint fishing operations: quota is the sum of the vessel quotas, no
  joint operation with other CPCs' purse seiners, information at least 10 days before the start.
* Art. 34(2): prior notification at least four hours before arrival. Art. 34(6): landing
  declaration within 48 hours.
* Art. 38(1): national observers on 20 % of active pelagic trawlers, longliners and baitboats over
  15 m, 100 % of towing vessels and of trap harvests; fewer than five such vessels: 20 % of the
  time active.
* Art. 39(2): ICCAT regional observer on all purse seiners, at transfers from purse seiners and
  traps, farm to farm transfers, caging, harvesting and releases from farms. Art. 39(2a): farm
  harvests up to 1 000 kg a day and 50 t per farm a year for the fresh market with a national
  inspector present at 100 %. Art. 39(3): no regional observer, no purse seine fishing.
* Art. 40(4): authorisation number: three-letter code, year, AUT or NEG, sequential number.
  Art. 40(5): decision within 48 hours; no transfer without AUT. Art. 41(1): refusal grounds
  (a) to (e); Art. 41(2): release order. Art. 41(3): failed VMS replaced within 72 hours.
* Art. 45d(4): flag State reply within 3 working days; (5) to (7): no caging authorisation
  without confirmation, complete information, or pending an investigation; (8): release when no
  authorisation within 1 month of the request. Art. 46(1): refusal grounds (a) to (c).
* Art. 46a(1): towing vessel at least 1 nautical mile (0.1 from 17 December 2026) from the farm.
  Art. 46a(6): caging before 22 August, unless valid reasons; in any case not after 7 September
  (that limit removed from 17 December 2026); not for inter-farm transfers.
* Art. 49(5): caging declaration within 1 week.
* Art. 50(1), (5) and (6): difference greater than 10 % of the master's figure: investigation,
  potential non-compliance. Art. 50(4): investigation concluded within 1 month. Art. 51(2):
  difference greater than 10 % of the farm operator's figure in number or weight: investigation.
  Art. 51(8): release of the excess if the investigation is not concluded within 10 working days,
  or if it finds an excess.
* Art. 56a(1): processing vessels notify at least 48 hours before arrival. Art. 56a(7):
  declarations within 48 hours.
* Art. 56b(1a) (from 17 December 2026): intra-farm transfer, margin up to 5 %, release beyond.
* Art. 56e(2): random controls on at least 10 % of the cages of each farm, rounded up, at least
  one per farm. Art. 56e(3): at most 2 calendar days' notice. Art. 56e(6): release of an excess,
  optional 5 % margin, no compensation between cages.

## Assumptions

* Art. 17: both the first and the last day of a season are included. The Art. 17(4) extension
  adds the days lost after the last day and is capped at 10 days; it applies to paragraphs 1 to
  3 only, not to 4a or 4b, as the text says.
* Art. 17(5): the text gives no longline season west of 10° W and north of 42° N; the model
  returns no answer there (`none`) instead of a season.
* Art. 17(2), (3) and (4b): without the request in the annual fishing plan, the general season of
  Art. 17(1) applies.
* Art. 19(1): "30 kg or 115 cm" is read, with Art. 20(1) ("or, alternatively"), as two
  alternative measurement criteria: a fish is undersized when the measure used (weight or fork
  length) is below the threshold for that measure.
* Art. 20(1): "between 8 and 30 kg" includes 8 kg and excludes 30 kg (30 kg meets Art. 19(1)).
* Art. 21(2): the 20 % caps the level set in the annual fishing plan; a trip is tested against
  the level in the plan.
* Art. 13(2): "maximum variation of 20 %" is read in both directions from the 2018 baseline.
* Art. 15(4): the Member State may rely on the highest of the four reference years.
* Art. 10: the stock is subject to a multiannual plan for Art. 105(3)(c) of Regulation 1224/2009.
* Art. 38(1), second subparagraph: the fewer than five vessels are counted across points (a) to
  (c) together.
* Art. 41(1) and 46(1): without any listed ground, the transfer or caging is authorised; other
  reasons for refusal are not modelled.
* Arts. 50, 51 and 56e: "greater than" is strict; Arts. 56b(1a) and 56e(6): the release concerns
  the whole excess over the expected number, and a deficit does not lead to a release.
* Art. 46a(6) and 56b: the version in force on the day of the operation applies.
* Art. 16(1): the 16 January deadline applies from the plans due in 2027.

Not modelled: Arts. 1 to 5 (scope and definitions, except as used), 7(1), (3) and (4), 9, 12, 14,
18, 25(1) to (3), Chapter V Sections 1 to 3 except Art. 34 (lists, authorisations, recording, catch
reports, transhipment, Arts. 26 to 29, 31 to 33, 35 to 37), Arts. 42 to 45c and 47, 52, 56c, 56d,
56f, 57 to 73, and the Annexes except Annex I.
-/

namespace EuLaw.Fisheries.BluefinTuna

open EuLaw.Time

/-! ## Dates of the act and of its amendments -/

/-- Art. 73: publication in the Official Journal (OJ L 238, 27.9.2023). -/
def published : Date := ⟨2023, 9, 27⟩

/-- Art. 73: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 73: the Regulation entered into force on 17 October 2023. -/
theorem inForce_eq : inForce = ⟨2023, 10, 17⟩ := by decide

/-- Art. 17(1) as replaced by Delegated Regulation 2026/497 (Art. 2 of that act: entry into force
    the day following publication on 13 May 2026). -/
def amend497InForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2026, 5, 13⟩ (some .dayFollowing)

/-- Art. 16(1) as replaced by Delegated Regulation 2026/2019 (Art. 2 of that act: entry into
    force the day following publication on 20 November 2026). -/
def amend2019InForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2026, 11, 20⟩ (some .dayFollowing)

/-- Arts. 46a and 56b as amended by Regulation 2026/2534 (Art. 8 of that act: twentieth day
    following publication on 27 November 2026). -/
def amend2534InForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2026, 11, 27⟩ none

/-- Helper for Arts. 16, 17, 46a and 56b: the three amending dates. -/
theorem amendment_dates :
    amend497InForce = ⟨2026, 5, 14⟩ ∧ amend2019InForce = ⟨2026, 11, 21⟩ ∧
    amend2534InForce = ⟨2026, 12, 17⟩ := by decide

/-- Helper for Arts. 16, 46a and 56b: `a` is on or after `b`. -/
def onOrAfter (a b : Date) : Bool := decide (b.toDays ≤ a.toDays)

/-! ## Quotas and plans (Arts. 6, 8, 10, 11, 13, 15 and 16) -/

/-- Art. 6(1): an individual quota is required for a catching vessel over 24 metres length
    overall (`loaCm` in centimetres) on the list of authorised vessels of Art. 26. -/
def individualQuotaRequired (loaCm : Nat) (listed : Bool) : Bool :=
  listed && decide (2400 < loaCm)

/-- Art. 8(2): the maximum share of the annual quota a Member State may request to carry over
    (20 %, as replaced by Delegated Regulation 2026/497). -/
def carryOverPct : Nat := 20

/-- Art. 8(1) and (2): a carry-over is lawful only if requested in the plans and at most 20 % of
    the annual quota (no automatic carry-over). -/
def carryOverLawful (annualQuotaKg requestedKg : Nat) (requestedInPlans : Bool) : Bool :=
  requestedInPlans && decide (requestedKg * 100 ≤ carryOverPct * annualQuotaKg)

/-- Art. 8(1): without a request there is no carry-over at all. -/
theorem no_automatic_carryOver (q r : Nat) : carryOverLawful q r false = false := by
  simp [carryOverLawful]

/-- Art. 8(2): a lawful carry-over is at most a fifth of the annual quota. -/
theorem carryOver_le (q r : Nat) (b : Bool) (h : carryOverLawful q r b = true) :
    r * 5 ≤ q := by
  simp only [carryOverLawful, Bool.and_eq_true] at h
  have h2 := of_decide_eq_true h.2
  unfold carryOverPct at h2
  omega

/-- Art. 10, applying Art. 105(3)(c) of Regulation 1224/2009: the bluefin tuna stock is subject
    to a multiannual plan, so the aggravation of point (c) is always present. -/
def aggravation (repeated seriousThreat : Bool) : Quotas.Aggravation :=
  ⟨repeated, seriousThreat, true⟩

/-- Art. 10 with Art. 105(2) and (3) of Regulation 1224/2009: the quota deduction (kg) for
    overfishing `o` relative to permitted landings `p`. -/
def overfishingDeduction (o p : Nat) (repeated seriousThreat : Bool) : Nat :=
  Quotas.deductionKg o p (aggravation repeated seriousThreat)

/-- Art. 10: the deduction is at least the overfished quantity. -/
theorem overfishing_le_deduction (o p : Nat) (r s : Bool) : o ≤ overfishingDeduction o p r s :=
  Quotas.overfishing_le_deductionKg o p _

/-- Art. 11(4): minimum quota (kg) for an allocation of fishing opportunities: 5 tonnes, not
    applicable to the sectorial quotas of Art. 11(2) (small-scale coastal vessels) and Art. 11(3)
    (bait-boats of the Azores, Madeira and the Canary Islands). -/
def minimumQuotaKg (sectorial : Bool) : Nat := if sectorial then 0 else 5000

/-- Art. 13(2): purse seine capacity within 20 % of the 2018 baseline declared to ICCAT. -/
def purseSeineCapacityLawful (baseline2018 capacity : Nat) : Bool :=
  decide (capacity * 100 ≤ 120 * baseline2018 ∧ 80 * baseline2018 ≤ capacity * 100)

/-- Art. 13(3) and (5): a fleet conversion towards purse seiners; capacities in the common unit
    based on the 2009 SCRS catch rates. -/
structure Conversion where
  /-- Purse seine capacity in the previous year. -/
  purseSeinePrev : Nat
  /-- Purse seine capacity after the conversion. -/
  purseSeineNew : Nat
  /-- Capacity of the fleet converted from, previous year. -/
  otherPrev : Nat
  /-- Capacity of that fleet after the conversion. -/
  otherNew : Nat
  /-- The converted fleet is another bluefin tuna fleet of the same Member State. -/
  ownBluefinFleet : Bool
  /-- Capacity remains commensurate with the fishing opportunities. -/
  commensurate : Bool
  /-- Details included in the annual capacity plan (Art. 13(4)). -/
  inPlan : Bool
  deriving DecidableEq, Repr

/-- Art. 13(3) and (4): the derogation for more purse seiners applies. -/
def conversionLawful (c : Conversion) : Bool :=
  c.ownBluefinFleet && c.commensurate && c.inPlan &&
    decide (c.purseSeineNew + c.otherNew ≤ c.purseSeinePrev + c.otherPrev)

/-- Art. 13(3): a lawful conversion never increases the overall capacity. -/
theorem conversion_no_increase (c : Conversion) (h : conversionLawful c = true) :
    c.purseSeineNew + c.otherNew ≤ c.purseSeinePrev + c.otherPrev := by
  simp [conversionLawful] at h
  exact h.2

/-- Art. 13(3): non-vacuity: a lawful conversion may increase the purse seine capacity. -/
theorem conversion_witness :
    ∃ c : Conversion, conversionLawful c = true ∧ c.purseSeinePrev < c.purseSeineNew :=
  ⟨⟨500, 560, 300, 230, true, true, true⟩, by decide, by decide⟩

/-- Art. 15(4): maximum input (kg) of wild bluefin tuna into a Member State's farms, from the
    input quantities registered with ICCAT for 2005, 2006, 2007 or 2008. -/
def maxFarmInput (r2005 r2006 r2007 r2008 : Nat) : Nat := max (max r2005 r2006) (max r2007 r2008)

/-- Art. 15(4): the limit is at least each reference year. -/
theorem maxFarmInput_ge (a b c d : Nat) :
    a ≤ maxFarmInput a b c d ∧ b ≤ maxFarmInput a b c d ∧ c ≤ maxFarmInput a b c d ∧
      d ≤ maxFarmInput a b c d := by
  simp only [maxFarmInput]; omega

/-- Art. 16(1): deadline for the national annual plans of year `y` (31 January; 16 January as
    replaced by Delegated Regulation 2026/2019, in force on 21 November 2026). -/
def plansDeadline (y : Nat) : Date := if 2027 ≤ y then ⟨y, 1, 16⟩ else ⟨y, 1, 31⟩

/-- Art. 16(2): the Commission transmits the Union annual plan to ICCAT by 15 February. -/
def unionPlanDeadline (y : Nat) : Date := ⟨y, 2, 15⟩

/-- Art. 16: the national deadline precedes the Union one. -/
theorem plans_before_union (y : Nat) :
    (plansDeadline y).toDays < (unionPlanDeadline y).toDays := by
  unfold plansDeadline unionPlanDeadline
  split <;> simp [Date.toDays, daysBeforeMonth, daysInMonth] <;> omega

/-- Art. 7(2)(a): the annual carry-over declaration for farms is due by 25 May. -/
def carryOverDeclarationDue (y : Nat) : Date := ⟨y, 5, 25⟩

/-! ## Fishing seasons (Art. 17) -/

/-- Art. 17: a season within a year, first and last day included. -/
structure Season where
  /-- Month of the first day. -/
  startMonth : Nat
  /-- First day. -/
  startDay : Nat
  /-- Month of the last day. -/
  endMonth : Nat
  /-- Last day. -/
  endDay : Nat
  deriving DecidableEq, Repr

/-- Art. 17: first day of the season in year `y`. -/
def Season.start (s : Season) (y : Nat) : Date := ⟨y, s.startMonth, s.startDay⟩

/-- Art. 17: last day of the season in year `y`. -/
def Season.finish (s : Season) (y : Nat) : Date := ⟨y, s.endMonth, s.endDay⟩

/-- Art. 17(1) (M5): purse seiners, 19 May to 1 July. -/
def generalSeason : Season := ⟨5, 19, 7, 1⟩

/-- Art. 17(2): Cyprus and Greece, Eastern Mediterranean, 15 May to 1 July. -/
def eastMedSeason : Season := ⟨5, 15, 7, 1⟩

/-- Art. 17(3): Croatia, Adriatic, farming, 26 May to 15 July. -/
def adriaticSeason : Season := ⟨5, 26, 7, 15⟩

/-- Art. 17(4a) (M5): Cantabrian Sea, farming, 26 May to 31 August. -/
def cantabrianSeason : Season := ⟨5, 26, 8, 31⟩

/-- Art. 17(4b) (M5): Canary Islands pilot project, 15 March to 30 May (2026 only). -/
def canarySeason : Season := ⟨3, 15, 5, 30⟩

/-- Art. 17(5): large-scale pelagic longliners, 1 January to 31 May. -/
def longlineSeason : Season := ⟨1, 1, 5, 31⟩

/-- Art. 17: fishing areas relevant to the purse seine derogations. -/
inductive Area where
  /-- Art. 17(2): Eastern Mediterranean, FAO 37.3.1 and 37.3.2. -/
  | eastMed
  /-- Art. 17(3): Adriatic Sea, FAO 37.2.1. -/
  | adriatic
  /-- Art. 17(4a): Cantabrian Sea, ICES 27.8.b and 27.8.c. -/
  | cantabrian
  /-- Art. 17(4b): FAO zone 34 (Canary Islands). -/
  | fao34
  /-- Art. 17(1): elsewhere in the eastern Atlantic and the Mediterranean. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 17: the flag Member States named in the derogations. -/
inductive Flag where
  | CY | GR | HR | ES | other
  deriving DecidableEq, Repr

/-- Art. 17(1) to (4b): a purse seine fishing operation. -/
structure PurseSeineTrip where
  /-- Flag Member State. -/
  flag : Flag
  /-- Fishing area. -/
  area : Area
  /-- Fishing for farming purposes (Art. 17(3) and (4a)). -/
  forFarming : Bool
  /-- The derogation was requested in the annual fishing plan (Art. 17(2), (3) and (4b)). -/
  requested : Bool
  /-- The vessel takes part in the Canary Islands pilot project (Art. 17(4b)). -/
  canaryPilot : Bool
  deriving DecidableEq, Repr

/-- Art. 17: the paragraph giving the purse seine season. -/
inductive Basis where
  | para1 | para2 | para3 | para4a | para4b
  deriving DecidableEq, Repr

/-- Art. 17(1) to (4b): the applicable paragraph for a trip in year `y`. -/
def basis (t : PurseSeineTrip) (y : Nat) : Basis :=
  if t.area = .cantabrian ∧ t.forFarming = true then .para4a
  else if t.area = .eastMed ∧ (t.flag = .CY ∨ t.flag = .GR) ∧ t.requested = true then .para2
  else if t.area = .adriatic ∧ t.flag = .HR ∧ t.forFarming = true ∧ t.requested = true then .para3
  else if t.area = .fao34 ∧ t.flag = .ES ∧ t.canaryPilot = true ∧ t.requested = true ∧ y = 2026
    then .para4b
  else .para1

/-- Art. 17: the season of each paragraph. -/
def Basis.season : Basis → Season
  | .para1 => generalSeason
  | .para2 => eastMedSeason
  | .para3 => adriaticSeason
  | .para4a => cantabrianSeason
  | .para4b => canarySeason

/-- Art. 17(4): only the seasons of paragraphs 1, 2 and 3 may be extended for bad weather. -/
def Basis.weatherExtensible : Basis → Bool
  | .para1 | .para2 | .para3 => true
  | .para4a | .para4b => false

/-- Art. 17(4): days added to the season for `lost` days lost to weather, at most 10. -/
def extension (b : Basis) (lost : Nat) : Nat := if b.weatherExtensible then min lost 10 else 0

/-- Art. 17(4): the extension never exceeds 10 days. -/
theorem extension_le_ten (b : Basis) (lost : Nat) : extension b lost ≤ 10 := by
  unfold extension; split <;> omega

/-- Art. 17(4): more lost days never shorten the season. -/
theorem extension_mono (b : Basis) {a c : Nat} (h : a ≤ c) : extension b a ≤ extension b c := by
  unfold extension; split <;> omega

/-- Art. 17(4) and (4a): the Cantabrian farming season is never extended for weather. -/
theorem cantabrian_not_extended (n : Nat) : extension .para4a n = 0 := rfl

/-- Art. 17(1) to (4b): purse seine fishing is permitted on day `d`, with `lost` days lost to
    weather in the season. -/
def purseSeineOpen (t : PurseSeineTrip) (d : Date) (lost : Nat) : Bool :=
  decide (((basis t d.year).season.start d.year).toDays ≤ d.toDays ∧
    d.toDays ≤ ((basis t d.year).season.finish d.year).toDays + extension (basis t d.year) lost)

/-- Art. 17(4): an extension for bad weather only adds days. -/
theorem purseSeineOpen_mono (t : PurseSeineTrip) (d : Date) {a c : Nat} (h : a ≤ c)
    (ho : purseSeineOpen t d a = true) : purseSeineOpen t d c = true := by
  have := extension_mono (basis t d.year) h
  simp only [purseSeineOpen, decide_eq_true_iff] at ho ⊢
  omega

/-- Art. 17(4): beyond 10 lost days nothing more is gained. -/
theorem purseSeineOpen_cap (t : PurseSeineTrip) (d : Date) {n : Nat} (h : 10 ≤ n) :
    purseSeineOpen t d n = purseSeineOpen t d 10 := by
  have e : extension (basis t d.year) n = extension (basis t d.year) 10 := by
    unfold extension; split <;> omega
  simp only [purseSeineOpen, e]

/-- Art. 17(4b): the Canary Islands pilot season only exists in 2026. -/
theorem canary_only_2026 (t : PurseSeineTrip) {y : Nat} (h : y ≠ 2026) : basis t y ≠ .para4b := by
  unfold basis
  split
  · simp
  split
  · simp
  split
  · simp
  split
  · rename_i h4; exact absurd h4.2.2.2.2 h
  · simp

/-- Art. 17(4a): the Cantabrian farming season needs no request in the fishing plan. -/
theorem cantabrian_no_request (t : PurseSeineTrip) (y : Nat) (ha : t.area = .cantabrian)
    (hf : t.forFarming = true) : basis t y = .para4a := by
  simp [basis, ha, hf]

/-- Art. 17(2): the Eastern Mediterranean season starts 4 days before the general one and ends
    on the same day. -/
theorem eastMed_extends_general (y : Nat) :
    (eastMedSeason.start y).toDays + 4 = (generalSeason.start y).toDays ∧
      (eastMedSeason.finish y).toDays = (generalSeason.finish y).toDays := by
  constructor
  · show daysBeforeYear y + daysBeforeMonth y 5 + (15 - 1) + 4 =
      daysBeforeYear y + daysBeforeMonth y 5 + (19 - 1)
    omega
  · rfl

/-- Art. 17(5): longline fishing by large-scale pelagic longliners on day `d`; `none` west of
    10° W and north of 42° N, where Art. 17(5) grants no season. -/
def longlineOpen (excludedArea : Bool) (d : Date) : Option Bool :=
  if excludedArea then none
  else some (decide ((longlineSeason.start d.year).toDays ≤ d.toDays ∧
    d.toDays ≤ (longlineSeason.finish d.year).toDays))

/-- Art. 17(6): other fleets fish within the national season of the annual fishing plan. -/
def nationalOpen (s : Season) (d : Date) : Bool :=
  decide ((s.start d.year).toDays ≤ d.toDays ∧ d.toDays ≤ (s.finish d.year).toDays)

/-! ## Minimum conservation reference size (Arts. 19 and 20, Annex I) -/

/-- Art. 19 and Annex I: the measurement used, weight in grams or fork length in millimetres. -/
inductive Measure where
  | weight (grams : Nat)
  | forkLength (mm : Nat)
  deriving DecidableEq, Repr

/-- Art. 19 and Annex I(3) and (4): the applicable minimum size. -/
inductive SizeRegime where
  /-- Art. 19(1): 30 kg or 115 cm. -/
  | general
  /-- Art. 19(2): 8 kg or 75 cm. -/
  | derogation
  /-- Annex I(3): France, Bay of Biscay, under 17 m: 6.4 kg or 70 cm. -/
  | franceBiscay
  /-- Annex I(4): Croatia, Adriatic farming: 6.4 kg or 66 cm. -/
  | croatiaAdriatic
  deriving DecidableEq, Repr

/-- Art. 19 and Annex I: minimum weight in grams. -/
def SizeRegime.minGrams : SizeRegime → Nat
  | .general => 30000
  | .derogation => 8000
  | .franceBiscay => 6400
  | .croatiaAdriatic => 6400

/-- Art. 19 and Annex I: minimum fork length in millimetres. -/
def SizeRegime.minMm : SizeRegime → Nat
  | .general => 1150
  | .derogation => 750
  | .franceBiscay => 700
  | .croatiaAdriatic => 660

/-- Art. 19(1) and (2): the fish is below the minimum conservation reference size. -/
def undersized (r : SizeRegime) : Measure → Bool
  | .weight g => decide (g < r.minGrams)
  | .forkLength l => decide (l < r.minMm)

/-- Art. 19(2) fisheries benefiting from the 8 kg or 75 cm minimum. -/
inductive Art19Fishery where
  /-- (a) eastern Atlantic, baitboats and trolling boats. -/
  | atlanticBaitTroll
  /-- (b) Mediterranean small-scale coastal fresh fish fishery: baitboats, longliners,
      handliners. -/
  | medSmallScaleFresh
  /-- (c) Adriatic, Croatian vessels, for farming purposes. -/
  | adriaticCroatiaFarming
  deriving DecidableEq, Repr

/-- Art. 19: any derogation lowers the minimum: a fish undersized under a derogation is
    undersized under Art. 19(1). -/
theorem derogations_lower (r : SizeRegime) (m : Measure) (h : undersized r m = true) :
    undersized .general m = true := by
  cases m with
  | weight g =>
    have h' : g < r.minGrams := of_decide_eq_true h
    have hr : r.minGrams ≤ 30000 := by cases r <;> decide
    exact decide_eq_true (show g < 30000 by omega)
  | forkLength l =>
    have h' : l < r.minMm := of_decide_eq_true h
    have hr : r.minMm ≤ 1150 := by cases r <;> decide
    exact decide_eq_true (show l < 1150 by omega)

/-- Art. 19(2): the converse fails: an 8 kg fish is lawful under the derogation but undersized
    under Art. 19(1). -/
theorem eight_kg_counterexample :
    undersized .derogation (.weight 8000) = false ∧ undersized .general (.weight 8000) = true := by
  decide

/-- Art. 20(1): the incidental catch band, 8 to 30 kg or 75 to 115 cm. -/
def incidentalBand : Measure → Bool
  | .weight g => decide (8000 ≤ g ∧ g < 30000)
  | .forkLength l => decide (750 ≤ l ∧ l < 1150)

/-- Art. 20(1) and (2): incidental catches at most 5 % by number of the total retained after the
    fishing operation. -/
def incidentalWithinLimit (incidental total : Nat) : Bool := decide (incidental * 100 ≤ 5 * total)

/-- Arts. 19(1) and 20(1): a fish may be retained by a vessel or trap under the general minimum,
    counting `incidental` incidental fish (this one included) among `total` retained. -/
def mayRetainGeneral (activelyFishing : Bool) (m : Measure) (incidental total : Nat) : Bool :=
  !undersized .general m ||
    (activelyFishing && incidentalBand m && incidentalWithinLimit incidental total)

/-- Arts. 19 and 20: below 8 kg the 5 % tolerance does not help. -/
theorem below_eight_never (a : Bool) (g i t : Nat) (h : g < 8000) :
    mayRetainGeneral a (.weight g) i t = false := by
  have h1 : undersized .general (.weight g) = true := decide_eq_true (show g < 30000 by omega)
  have h2 : incidentalBand (.weight g) = false :=
    decide_eq_false (show ¬(8000 ≤ g ∧ g < 30000) by omega)
  simp [mayRetainGeneral, h1, h2]

/-- Annex I(1): capacity of the Art. 19(2) fleets, in number of vessels against the reference
    year count; the Gulf of Lion small-scale coastal fleet may exceed the 2008 count by 10 %. -/
def annexICapacityLawful (gulfOfLion : Bool) (reference vessels : Nat) : Bool :=
  if gulfOfLion then decide (vessels * 100 ≤ 110 * reference) else decide (vessels ≤ reference)

/-- Annex I(2): sectors whose quota share is capped. -/
inductive Sector where
  /-- (a) baitboats and trolling boats: 7 %. -/
  | baitTroll
  /-- (b) Mediterranean coastal artisanal fishery for fresh fish: 2 % (Gulf of Lion 4 %). -/
  | medArtisanal (gulfOfLion : Bool)
  /-- (c) Adriatic catching vessels for farming purposes: 90 %. -/
  | adriaticFarming
  deriving DecidableEq, Repr

/-- Annex I(2): maximum share of the national quota, in percent. -/
def Sector.maxPct : Sector → Nat
  | .baitTroll => 7
  | .medArtisanal false => 2
  | .medArtisanal true => 4
  | .adriaticFarming => 90

/-- Annex I(2): the allocation to the sector is within its cap. -/
def sectorShareLawful (s : Sector) (quotaKg allocatedKg : Nat) : Bool :=
  decide (allocatedKg * 100 ≤ s.maxPct * quotaKg)

/-- Annex I(3): France, Bay of Biscay: vessels under 17 m (`loaCm` in centimetres), at most
    100 tonnes of fish of at least 6.4 kg or 70 cm. -/
def franceBiscayLawful (loaCm catchKg : Nat) : Bool := decide (loaCm < 1700 ∧ catchKg ≤ 100000)

/-- Annex I(4): Croatia may apply 6.4 kg or 66 cm to at most 7 % by weight of its Adriatic
    farming catch. -/
def croatiaLowShareLawful (lowKg totalKg : Nat) : Bool := decide (lowKg * 100 ≤ 7 * totalKg)

/-! ## By-catch (Art. 21) -/

/-- Art. 21(2): ceiling of the by-catch level, 20 % (2 000 basis points). -/
def bycatchCeilingBp : Nat := 2000

/-- Art. 21(2): the level set in the annual fishing plan respects the ceiling. -/
def planLevelLawful (levelBp : Nat) : Bool := decide (levelBp ≤ bycatchCeilingBp)

/-- Art. 21(2): unit of the by-catch calculation. -/
inductive BycatchUnit where
  | weight | number
  deriving DecidableEq, Repr

/-- Art. 21(2): the calculation in number of individuals is only for tuna and tuna-like species
    managed by ICCAT. -/
def unitAllowed (u : BycatchUnit) (onlyIccatTunaLike : Bool) : Bool :=
  match u with
  | .weight => true
  | .number => onlyIccatTunaLike

/-- Art. 21(2): bluefin tuna by-catch on board at the end of the trip is within the plan's level,
    in the chosen unit. -/
def withinBycatch (levelBp bluefin total : Nat) : Bool :=
  decide (bluefin * 10000 ≤ levelBp * total)

/-- Art. 21(2): with a lawful plan, by-catch never exceeds 20 % of the total on board. -/
theorem bycatch_le_twenty (l b t : Nat) (hl : planLevelLawful l = true)
    (hb : withinBycatch l b t = true) : b * 10000 ≤ 2000 * t := by
  have hl' : l ≤ 2000 := of_decide_eq_true hl
  have hb' : b * 10000 ≤ l * t := of_decide_eq_true hb
  exact Nat.le_trans hb' (Nat.mul_le_mul_right t hl')

/-- Art. 21(3) and (4): the quota charged with dead by-catch. -/
inductive Charge where
  /-- Quota of the flag Member State. -/
  | flagQuota
  /-- Specific Union by-catch quota (Art. 43(3) TFEU, Art. 16 of Regulation 1380/2013). -/
  | unionBycatchQuota
  deriving DecidableEq, Repr

/-- Art. 21(3) and (4). -/
def chargedTo (flagHasQuota : Bool) : Charge :=
  if flagHasQuota then .flagQuota else .unionBycatchQuota

/-- Art. 21(5) and (6): what happens to a bluefin tuna caught as by-catch. -/
inductive Fate where
  /-- May be retained and, with the eBCD, marketed. -/
  | retain
  /-- Must be released (quota exhausted, fish alive). -/
  | release
  /-- Dead, quota exhausted: recorded, no processing or marketing. -/
  | recordOnly
  deriving DecidableEq, Repr

/-- Art. 21(5): the fate of a by-catch fish, depending on whether the relevant quota (national or
    Union by-catch) is exhausted. -/
def bycatchFate (quotaExhausted alive : Bool) : Fate :=
  if quotaExhausted then (if alive then .release else .recordOnly) else .retain

/-- Art. 21(6): by-catch may be marketed only if retained lawfully, kept separate and accompanied
    by the eBCD. -/
def bycatchMarketable (f : Fate) (separated withEBCD : Bool) : Bool :=
  f == .retain && separated && withEBCD

/-- Art. 21(5): after exhaustion of the quota nothing caught as by-catch is ever marketed. -/
theorem exhausted_never_marketed (a s e : Bool) :
    bycatchMarketable (bycatchFate true a) s e = false := by
  cases a <;> rfl

/-- Arts. 6(3), 21a and 22: practices prohibited outright. -/
inductive Prohibited where
  /-- Art. 6(3): chartering operations. -/
  | chartering
  /-- Art. 21a: retention or transport of bluefin tuna on support vessels. -/
  | supportVesselRetention
  /-- Art. 22: aerial means (aircraft, helicopters, drones) to search for bluefin tuna. -/
  | aerialSearch
  /-- Art. 24(3): marketing of recreational catches. -/
  | recreationalMarketing
  deriving DecidableEq, Repr

/-! ## Recreational fisheries (Arts. 23 to 25) -/

/-- Art. 24(2): at most one bluefin tuna caught, retained, transhipped or landed per vessel per
    day. -/
def recreationalDayLawful (fish : Nat) : Bool := decide (fish ≤ 1)

/-- Art. 24(2): a vessel's log of fish (one date per fish) respects the daily limit. -/
def recreationalLogLawful (log : List Date) : Bool :=
  log.all fun d => recreationalDayLawful (log.count d)

/-- Arts. 23(2) and 25(4): dead fish in recreational and catch, tag and release fisheries are
    reported and counted against the quota of the Member State (flag Member State in Art. 25). -/
def countsAgainstQuota (dead : Bool) : Bool := dead

/-- Art. 24(4): catch data of year `y` are communicated by 30 June of the following year. -/
def recreationalDataDue (y : Nat) : Date := ⟨y + 1, 6, 30⟩

/-! ## Joint fishing operations and landing (Arts. 30 and 34) -/

/-- Art. 30(2): the quota of a joint fishing operation is the sum of the vessels' quotas. -/
def jfoQuota (vesselQuotas : List Nat) : Nat := vesselQuotas.sum

/-- Art. 30(1), (3) and (5): a joint fishing operation is lawful if every vessel is authorised,
    has an individual quota and complies with Art. 32, no purse seiner of another CPC takes part,
    and the information reaches the Commission at least 10 days before the start. -/
def jfoLawful (allAuthorised allHaveQuota withOtherCpc : Bool) (submitted start : Date) : Bool :=
  allAuthorised && allHaveQuota && !withOtherCpc && decide (submitted.toDays + 10 ≤ start.toDays)

/-- Art. 34(2): prior notification at least four hours (240 minutes) before arrival. -/
def priorNotificationTimely (sentAt arrivalAt : Nat) : Bool := decide (sentAt + 240 ≤ arrivalAt)

/-- Art. 34(6): landing declaration within 48 hours of the end of the landing, computed with
    Art. 3 of Regulation 1182/71 as in `EuLaw.GDPR.Breach.hourPeriodEnd`. -/
def landingDeclarationDeadline (landingEnd : Nat) : Nat :=
  EuLaw.GDPR.Breach.hourPeriodEnd 48 landingEnd

/-! ## Observers (Arts. 38 and 39) -/

/-- Art. 38(1): categories of the national observer programme. -/
inductive NationalCategory where
  /-- (a) active pelagic trawlers over 15 m. -/
  | pelagicTrawler
  /-- (b) active longliners over 15 m. -/
  | longliner
  /-- (c) active baitboats over 15 m. -/
  | baitboat
  /-- (d) towing vessels. -/
  | towing
  /-- (e) harvesting operations from traps. -/
  | trapHarvest
  deriving DecidableEq, Repr

/-- Art. 38(1): minimum coverage in percent. -/
def NationalCategory.pct : NationalCategory → Nat
  | .towing | .trapHarvest => 100
  | _ => 20

/-- Art. 38(1): the category is one of points (a) to (c). -/
def NationalCategory.small : NationalCategory → Bool
  | .pelagicTrawler | .longliner | .baitboat => true
  | _ => false

/-- Art. 38(1): national observer coverage of a category, with `fleetAtoC` the number of the
    Member State's catching vessels in points (a) to (c). Below five such vessels, coverage is
    measured on the days active. -/
def nationalCoverageLawful (c : NationalCategory) (fleetAtoC active observed activeDays
    observedDays : Nat) : Bool :=
  if c.small && decide (fleetAtoC < 5) then decide (20 * activeDays ≤ observedDays * 100)
  else decide (c.pct * active ≤ observed * 100)

/-- Art. 38(1)(d): every towing vessel carries a national observer. -/
theorem towing_full (f a o ad od : Nat) (h : nationalCoverageLawful .towing f a o ad od = true) :
    a ≤ o := by
  have h' : 100 * a ≤ o * 100 := of_decide_eq_true h
  omega

/-- Art. 39(2): operations needing an ICCAT regional observer. -/
inductive Operation where
  | purseSeineFishing
  | transferFromPurseSeine
  | transferTrapToTransportCage
  | farmToOtherFarmTransfer
  | caging
  | farmHarvest
  | releaseFromFarm
  /-- Not listed in Art. 39(2) (for example longline fishing). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 39(2a): the small-harvest derogation (fresh market, at most 1 000 kg a day and 50 t per
    farm a year including this harvest, national inspector present at 100 %, authorised by the
    Member State). -/
def smallHarvestDerogation (authorised freshMarket inspectorPresent : Bool)
    (kgToday kgYear : Nat) : Bool :=
  authorised && freshMarket && inspectorPresent && decide (kgToday ≤ 1000 ∧ kgYear ≤ 50000)

/-- Art. 39(2) and (2a): an ICCAT regional observer is required. -/
def regionalObserverRequired (o : Operation) (smallHarvest : Bool) : Bool :=
  match o with
  | .other => false
  | .farmHarvest => !smallHarvest
  | _ => true

/-- Art. 39(3): a purse seiner may fish only with a regional observer on board. -/
theorem purseSeine_needs_observer (s : Bool) :
    regionalObserverRequired .purseSeineFishing s = true := rfl

/-! ## Transfers (Arts. 40 and 41) -/

/-- Art. 41(1): checks on receipt of the prior transfer notification. -/
structure TransferCheck where
  /-- (a) the catching vessel or trap had sufficient quota. -/
  sufficientQuota : Bool
  /-- (b) number and weight duly reported. -/
  dulyReported : Bool
  /-- (b) caging authorised (transfers of farmed fish). -/
  cagingAuthorised : Bool
  /-- (c) valid fishing authorisation (Art. 27 or 28). -/
  validAuthorisation : Bool
  /-- (d) towing vessel on the ICCAT record. -/
  towingRegistered : Bool
  /-- (d) towing vessel with a fully functioning VMS. -/
  towingVms : Bool
  /-- (e) farm of destination active on the ICCAT record. -/
  farmActive : Bool
  deriving DecidableEq, Repr

/-- Art. 41(1): one of the grounds (a) to (e) is present. -/
def transferRefusalGround (c : TransferCheck) : Bool :=
  !c.sufficientQuota || !c.dulyReported || !c.cagingAuthorised || !c.validAuthorisation ||
    !c.towingRegistered || !c.towingVms || !c.farmActive

/-- Art. 40(4): the decision coded in the authorisation number. -/
inductive Decision where
  | aut | neg
  deriving DecidableEq, Repr

/-- Art. 40(5) and 41(1): the decision on the prior transfer notification. -/
def transferDecision (c : TransferCheck) : Decision :=
  if transferRefusalGround c then .neg else .aut

/-- Art. 41(2): a refusal comes with a release order. -/
def releaseOrdered (c : TransferCheck) : Bool := transferDecision c == .neg

/-- Art. 40(5): the transfer may begin only with a positive authorisation number. -/
def mayBeginTransfer (d : Option Decision) : Bool := d == some .aut

/-- Art. 40(4): the authorisation number: three-letter Member State code, four-digit year, AUT or
    NEG, sequential number. -/
def authorisationNumber (code : String) (year : Nat) (d : Decision) (seq : Nat) : String :=
  code ++ toString year ++ (match d with | .aut => "AUT" | .neg => "NEG") ++ toString seq

/-- Art. 40(5): deadline (minute) for the decision, 48 hours after the notification. -/
def transferDecisionDeadline (notifiedAt : Nat) : Nat :=
  EuLaw.GDPR.Breach.hourPeriodEnd 48 notifiedAt

/-- Art. 41(3): deadline (minute) to replace a towing vessel or VMS after a VMS failure: 72 hours,
    unless extended for force majeure or legitimate operational constraints. -/
def vmsRemedyDeadline (failureAt : Nat) : Nat := EuLaw.GDPR.Breach.hourPeriodEnd 72 failureAt

/-- Art. 41(1): a transfer with any ground is refused, and a refusal implies a ground. -/
theorem refusal_iff_ground (c : TransferCheck) :
    transferDecision c = .neg ↔ transferRefusalGround c = true := by
  unfold transferDecision; cases transferRefusalGround c <;> simp

/-! ## Caging (Arts. 45d, 46, 46a and 49) -/

/-- Art. 45d(4): last day (day number) for the catching flag or trap Member State to reply,
    3 working days after the request (Arts. 3(3) and (4) of Regulation 1182/71 as in
    `EuLaw.Competition.MergerProcedure.addWorkingDays`). -/
def cagingReplyDeadline (hol : List Date) (asked : Date) : Nat :=
  EuLaw.Competition.MergerProcedure.addWorkingDays hol asked.toDays 3

/-- Art. 46(1): grounds for the flag or trap Member State to refuse the caging. -/
def cagingRefusalGround (sufficientQuota dulyReported validAuthorisation : Bool) : Bool :=
  !sufficientQuota || !dulyReported || !validAuthorisation

/-- Art. 45d(5) to (7): the farm Member State may authorise the caging. -/
def mayAuthoriseCaging (confirmed completeInformation investigationPending : Bool) : Bool :=
  confirmed && completeInformation && !investigationPending

/-- Art. 45d(8): last day (day number) of the 1 month period for the caging authorisation
    (Regulation 1182/71). -/
def cagingAuthorisationDeadline (hol : List Date) (requested : Date) : Nat :=
  Reg1182_71.periodEnd hol requested (.months 1)

/-- Art. 45d(8): all the fish in the transport cage must be released. -/
def mustReleaseUnauthorised (hol : List Date) (requested today : Date) (issued : Bool) : Bool :=
  !issued && decide (cagingAuthorisationDeadline hol requested < today.toDays)

/-- Art. 46a(1): minimum distance of the towing vessel from the farm, in tenths of a nautical
    mile: 1 nautical mile, 0.1 nautical mile from 17 December 2026 (Regulation 2026/2534). -/
def minDistanceTenthsNm (d : Date) : Nat := if onOrAfter d amend2534InForce then 1 else 10

/-- Art. 46a(6): the caging date is lawful. Before 22 August; later only with valid reasons and,
    before 17 December 2026, never after 7 September; inter-farm transfers are exempt. -/
def cagingDateLawful (d : Date) (validReasons interFarm : Bool) : Bool :=
  if interFarm then true
  else if d.toDays < (⟨d.year, 8, 22⟩ : Date).toDays then true
  else if !validReasons then false
  else if onOrAfter d amend2534InForce then true
  else decide (d.toDays ≤ (⟨d.year, 9, 7⟩ : Date).toDays)

/-- Art. 46a(6): caging before 22 August is always lawful. -/
theorem caging_before_22_august (d : Date) (v i : Bool)
    (h : d.toDays < (⟨d.year, 8, 22⟩ : Date).toDays) : cagingDateLawful d v i = true := by
  unfold cagingDateLawful; cases i <;> simp [h]

/-- Art. 46a(6): from 22 August, without valid reasons, caging is unlawful (except inter-farm
    transfers). -/
theorem caging_late_needs_reasons (d : Date)
    (h : (⟨d.year, 8, 22⟩ : Date).toDays ≤ d.toDays) : cagingDateLawful d false false = false := by
  have hn : ¬ d.toDays < (⟨d.year, 8, 22⟩ : Date).toDays := by omega
  simp [cagingDateLawful, hn]

/-- Art. 49(5): last day (day number) for the ICCAT caging declaration, 1 week after caging. -/
def cagingDeclarationDeadline (hol : List Date) (caged : Date) : Nat :=
  Reg1182_71.periodEnd hol caged (.weeks 1)

/-! ## Investigations, releases and controls (Arts. 50, 51, 56a, 56b and 56e) -/

/-- Arts. 50(1), (5), (6) and 51(2): the difference between `observed` and the `reported` figure
    is greater than `pct` % of the reported figure (absolute difference from
    `EuLaw.Fisheries.Control.diff`). -/
def exceedsMargin (pct reported observed : Nat) : Bool :=
  decide (pct * reported < Control.diff reported observed * 100)

/-- Art. 50(1): the catching flag or trap Member State investigates when the number caged differs
    by more than 10 % from the number reported caught or transferred. -/
def flagInvestigation (reportedByMaster caged : Nat) : Bool := exceedsMargin 10 reportedByMaster caged

/-- Art. 51(2): the farm Member State investigates when its number or weight differs by more than
    10 % from the caging declaration. -/
def farmInvestigation (declaredNumber number declaredKg kg : Nat) : Bool :=
  exceedsMargin 10 declaredNumber number || exceedsMargin 10 declaredKg kg

/-- Art. 50(4): last day (day number) to conclude the investigation, 1 month after the caging
    results are communicated. -/
def investigationDeadline (hol : List Date) (communicated : Date) : Nat :=
  Reg1182_71.periodEnd hol communicated (.months 1)

/-- Art. 51(8)(a): last day (day number) after which the excess must be released if the
    investigation is not concluded: 10 working days from the stereoscopic results. This is
    usually shorter than the 1 month of Art. 50(4), so the release can be due while the flag
    State is still within its period to conclude the investigation. -/
def releaseTrigger (hol : List Date) (communicated : Date) : Nat :=
  EuLaw.Competition.MergerProcedure.addWorkingDays hol communicated.toDays 10

/-- Art. 51(8): a release order for the excess is required, on `today`, with the investigation
    concluded on `concluded` (if at all) and `excessFound` as its outcome. -/
def excessReleaseRequired (hol : List Date) (communicated today : Date) (concluded : Option Date)
    (excessFound : Bool) : Bool :=
  excessFound ||
    match concluded with
    | none => decide (releaseTrigger hol communicated < today.toDays)
    | some c => decide (releaseTrigger hol communicated < c.toDays)

/-- Arts. 51(8) and 52(2): the quantity in excess of the quantity declared caught and
    transferred. -/
def excess (caged declared : Nat) : Nat := caged - declared

/-- Art. 56a(1): the processing vessel notifies at least 48 hours (2 880 minutes) before
    arrival. -/
def processingNoticeTimely (sentAt arrivalAt : Nat) : Bool := decide (sentAt + 2880 ≤ arrivalAt)

/-- Art. 56a(7): processing or harvesting declaration within 48 hours. -/
def harvestDeclarationDeadline (harvestAt : Nat) : Nat := EuLaw.GDPR.Breach.hourPeriodEnd 48 harvestAt

/-- Art. 56b(1): before 17 December 2026 the competent authority must be present at intra-farm
    transfers; the version of Regulation 2026/2534 requires only its authorisation. -/
def intraFarmPresenceRequired (d : Date) : Bool := !onOrAfter d amend2534InForce

/-- Art. 56b(1a) (from 17 December 2026): fish to release after an intra-farm transfer, when the
    count exceeds the expected number by more than 5 %. -/
def intraFarmRelease (d : Date) (expected counted : Nat) : Nat :=
  if onOrAfter d amend2534InForce && exceedsMargin 5 expected counted then counted - expected
  else 0

/-- Art. 56e(2): minimum number of random controls on a farm with `cages` cages: 10 %, rounded
    up, and at least one. -/
def minRandomControls (cages : Nat) : Nat := max 1 ((cages + 9) / 10)

/-- Art. 56e(2): at least one control per farm. -/
theorem minRandomControls_pos (n : Nat) : 1 ≤ minRandomControls n := Nat.le_max_left _ _

/-- Art. 56e(2): the controls cover at least 10 % of the cages. -/
theorem minRandomControls_covers (n : Nat) : n ≤ 10 * minRandomControls n := by
  unfold minRandomControls; omega

/-- Art. 56e(2): rounding up never requires more controls than cages. -/
theorem minRandomControls_le (n : Nat) (h : 1 ≤ n) : minRandomControls n ≤ n := by
  unfold minRandomControls; omega

/-- Art. 56e(3): prior notice of a random control is at most 2 calendar days. -/
def randomControlNoticeLawful (days : Nat) : Bool := decide (days ≤ 2)

/-- Art. 56e(6): fish to release after a random control of one cage (no compensation between
    cages), with the optional 5 % margin. -/
def randomControlRelease (marginAllowed : Bool) (expected counted : Nat) : Nat :=
  if marginAllowed && !exceedsMargin 5 expected counted then 0 else counted - expected

/-- Art. 56e(6): the margin can only reduce the release. -/
theorem margin_reduces_release (e c : Nat) :
    randomControlRelease true e c ≤ randomControlRelease false e c := by
  unfold randomControlRelease
  cases exceedsMargin 5 e c <;> simp

end EuLaw.Fisheries.BluefinTuna
