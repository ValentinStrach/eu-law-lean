import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2009/16/EC: port State control

Source: Directive 2009/16/EC of the European Parliament and of the Council of 23 April 2009 on
port State control (recast), OJ L 131, 28.5.2009, p. 57, corrected by the corrigendum in
OJ L 32, 1.2.2013, p. 23, ELI <http://data.europa.eu/eli/dir/2009/16/oj>, CELEX 32009L0016.

Version used: the consolidated text 02009L0016-20250105, retrieved from CELLAR. It includes
Directive 2013/38/EU (M1), Regulation (EU) No 1257/2013 (M2), Regulation (EU) 2015/757 (M3),
Directive (EU) 2017/2110 (M4), Regulation (EU) 2023/1805 (M5) and Directive (EU) 2024/3099
(M6, OJ L, 2024/3099, 16.12.2024), which entered into force on the twentieth day after its
publication, 5 January 2025, the date of the consolidated version. CELLAR records no later
amending act. Most of the provisions modelled here (Arts. 5 to 8, 10, 16, Annexes I, II, VIII)
are in the wording given by Directive 2024/3099. The own transitional and transposition provisions
of Directive 2024/3099 were not read in this run; the module models the consolidated text as it
stands. Pending proposals were not checked against their text; none is modelled.

Articles 9 and 32 are absent from the consolidated text (they appear only in the correlation
table of Annex XVI); Art. 2(3), Art. 2(1)(g), Art. 13(2), Art. 14(3) and Art. 15(3) are deleted.

No type of the existing Transport modules fits: `ShipPollution.Ship` models the State-ship
exclusion of Directive 2005/35, whose categories differ from Art. 3(4) here, so this module has
its own vessel type and reuses only the date API (`Date.addMonths`, `Date.addDays`) and the
Official Journal entry-into-force rule.

## Checked figures and rules

* Art. 2(1): thirteen Conventions in force in the list ((g) deleted); Art. 2(5): a ship is a
  seagoing vessel to which a Convention applies, flying a flag other than that of the port State;
  Art. 2(15) to (17): detention, refusal of access order, stoppage of an operation.
* Art. 3(1): ships calling at a port or anchorage to engage in a ship/port interface;
  Art. 3(3): a ship of a non-party flag gets a more detailed inspection, except for CLC 92, the
  Bunkers Convention and the Nairobi Convention when a party certificate is carried and the
  inspector finds it unnecessary; Art. 3(4): fishing vessels under 24 metres, warships, naval
  auxiliaries, wooden ships of a primitive build, government ships used for non-commercial
  purposes and pleasure yachts not engaged in trade are excluded; Art. 3(4a): fishing vessels of
  24 metres and over may be inspected under a parallel regime.
* Art. 5(2)(a): inspect all Priority I ships; Art. 5(2)(b): Priority I and II inspections at least
  equal to the share, the share being proportional to individual ships calling;
  Art. 5(2a): inspections exceeding the commitment by 20 % or more.
* Art. 6(1): missed Priority I inspections up to 10 % of the Priority I ships calling.
  Art. 7(1): Priority I calls above the share: share met and at most 40 % missed.
  Art. 7(2): Priority I and II calls below 150 % of the share: two thirds inspected.
* Art. 8(1): postponement to a later call within 15 days of the actual time of departure.
* Art. 10 and Annex I, Part I, Annex II: weighting points: type 1, age over 12 years 1, low
  performance flag 2, recognised organisation of low or very low performance 1, company of low or
  very low performance 2, more than 6 deficiencies in one inspection 1, 2 or more detentions 1,
  more than 2 environmental deficiencies in one inspection 1 (all within the previous 36 months);
  high risk from 5 points; low risk when all the low-risk criteria are met; standard otherwise.
* Art. 11(a) and Annex I, Part II.1: periodic inspection after 6, 12 and 36 months without
  inspection for high, standard and low risk ships; eligible from the 5th, 10th and 24th month.
  The high-risk interval does not exceed six months.
* Art. 11(b), Annex I, Part II.2A and 2B: eight overriding factors (inspection mandatory) and ten
  unexpected factors (inspection left to professional judgement).
* Art. 12 and Annex I, Part II.3A and 3B: Priority I and Priority II ships and the inspection type
  for each case (expanded, initial or more detailed, more detailed, more detailed or expanded).
* Art. 13: a more detailed inspection where there are clear grounds after the initial inspection.
* Art. 14(1): categories eligible for an expanded inspection; Art. 14(4): as far as possible two
  inspectors; Annex VII: fourteen risk areas. Art. 14a(4): Art. 11(a) and Art. 14 do not apply to
  ro-ro passenger ships and high-speed passenger craft on a regular service inspected under
  Art. 14a. Annex XVII, point 2: one inspection a year, not before 4 and not later than 8 months
  after the previous one; point 3: otherwise Priority I.
* Art. 16(1): refusal of access after more than two detentions in the preceding 36 months (low
  performance list) or 24 months (high or medium performance list), in the Union or the Paris MoU
  region; not in the situations of Art. 21(6). Art. 16(2): first order lifted after 3 months,
  second after 12 months. Art. 16(3): a subsequent detention gives a third order, which may be
  lifted after 24 months only on conditions (a) to (d), otherwise permanent. Art. 16(4): a
  subsequent detention in the Union after a third order, medium or low list flag: permanent.
  Art. 16(4a): high list flag, refused three times or more, detained at the first Union inspection
  since: 24 months with a recognised organisation under Regulation 391/2009, otherwise permanent.
  Art. 16(4b): plus 12 months where an Art. 21(4) measure applies.
* Annex VIII, point 6: the request to lift is due at least one month before the end of the ban.
* Art. 19(2), (2a), (4): detention or stoppage for clearly hazardous deficiencies or serious MLC
  breaches; detention for a missing compulsory voyage data recorder, with rectification within at
  most 30 days; Art. 19(9): congestion is not a consideration.
* Art. 20(1): an appeal does not suspend the detention or refusal of access; Art. 20(4)(b): the
  published information is rectified within 24 hours.
* Art. 21(4): refusal of access lifted only after 12 months.
* Art. 35: review report by 6 July 2032. Art. 36(1): transposition by 31 December 2010,
  application from 1 January 2011. Art. 38: entry into force on the twentieth day after
  publication, 17 June 2009.

## Case law (operative part read on CELLAR in this run)

* C-14/21 and C-15/21 Sea Watch (Grand Chamber, judgment of 1 August 2022), on the text as
  amended by Directive 2017/2110, before Directive 2024/3099: point 1, the Directive applies to
  ships certified as cargo ships but systematically used by a humanitarian organisation for search
  and rescue, and national law may not limit it to ships used for commercial activities
  (`scope_ignores_commercialUse`); point 3, in a more detailed inspection the port State may not
  demand certificates other than those of the flag State; point 4, the lifting of a detention may
  not be made subject to certificates appropriate to the activity, but predetermined corrective
  measures justified by clearly hazardous deficiencies and suitable, necessary and proportionate
  may be imposed (`LiftingCondition.permissible`).

## Units

Dates use `EuLaw.Time.Date`; month periods use `Date.addMonths` (same day of the month, clamped to
the month's last day), day periods `Date.addDays`, hours a common `Nat` clock. Percentages are
compared by cross-multiplication, so no rounding is involved.

## Assumptions

1. Annex I, Part II.1: "not inspected during the last N months" holds from the date on which
   `lastInspection.addMonths N` falls, included; "eligible as from the Nth month" likewise from
   `lastInspection.addMonths N`, consistent with "not inspected in the last 5 months" in Part II.3B.
   A ship never inspected in the Union or the Paris MoU region is overdue (Priority I).
2. Annex II: the table is flattened in the text; "Very Low" is read as sharing the weighting of
   "Low" in the merged cells (recognised organisation 1 point, company 2 points), as Annex I,
   Part I.1(d)(i) and (e)(i) treat "low or very low" together.
3. Annex II, row 6: a ship with exactly 6 deficiencies in its worst inspection earns no high-risk
   point but fails the low-risk criterion; the text is followed (`six_deficiencies_gap`).
4. Annex I, Part II.3A lists no inspection type for a low-risk ship past 36 months, although
   Part II.1 makes that periodic inspection mandatory; `ShipStatus.kind` returns `none` there
   (`low_risk_overdue_no_type`).
5. Annex I, Part II.3: when several cases apply, the refusal-of-access case prevails, then
   overriding factors, then the periodic schedule; for Priority II, an unexpected factor prevails
   over the periodic schedule.
6. Art. 14a(4) and Annex XVII: a ro-ro passenger ship or high-speed passenger craft on a regular
   service is periodic Priority I only when its last Annex XVII inspection is more than 8 months
   old, or when it has none (Annex XVII, point 1.1); the type of that inspection is governed by
   Directive 2017/2110 and is not modelled. Art. 16(1), third subparagraph (the order applies once
   the ship leaves port) and the Annex VIII conditions for lifting are not modelled beyond the
   periods; the number of the refusal order is an input.
7. Arts. 6 and 7: missed inspections are an input net of the inspections that Art. 8(2) to (4)
   say are not counted as missed; the last sentence of Art. 8(1) is not modelled.
8. Art. 16(1): "in the course of the preceding 36 (24) months" is counted back from the date of
   the latest detention: a detention on date `d` counts at `t` when `d ≤ t < d.addMonths N`.
9. Art. 16: the text does not say what triggers the second refusal of access order, nor what
   follows a detention of a high-list ship at a later inspection than the first after three
   orders, nor how a flag on no list is treated under Art. 16(1) and (4); those cases are
   `BanTerm.noRule` or `false`, not filled in.
10. Art. 16(3)(a): "neither on the low nor on the medium performance list" is met by a flag on the
    high list and by a flag on no list.
-/

namespace EuLaw.Transport.PortStateControl

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Art. 2(1): Conventions -/

/-- Art. 2(1): the Conventions in force in the list (point (g) is deleted). -/
inductive Convention where
  /-- Art. 2(1)(a): Load Lines 1966. -/
  | ll66
  /-- Art. 2(1)(b): SOLAS 74. -/
  | solas74
  /-- Art. 2(1)(c): Marpol 73/78. -/
  | marpol
  /-- Art. 2(1)(d): STCW. -/
  | stcw
  /-- Art. 2(1)(e): Colreg 72. -/
  | colreg72
  /-- Art. 2(1)(f): ITC 69. -/
  | itc69
  /-- Art. 2(1)(h): CLC 92. -/
  | clc92
  /-- Art. 2(1)(i): MLC 2006. -/
  | mlc2006
  /-- Art. 2(1)(j): AFS 2001. -/
  | afs2001
  /-- Art. 2(1)(k): Bunkers Convention 2001. -/
  | bunkers2001
  /-- Art. 2(1)(l): BWM Convention. -/
  | bwm
  /-- Art. 2(1)(m): Nairobi Convention. -/
  | nairobi
  /-- Art. 2(1)(n): Hong Kong Convention. -/
  | hongKong
  deriving DecidableEq, Repr

/-- Art. 2(1): the list of Conventions. -/
def conventions : List Convention :=
  [.ll66, .solas74, .marpol, .stcw, .colreg72, .itc69, .clc92, .mlc2006, .afs2001, .bunkers2001,
   .bwm, .nairobi, .hongKong]

/-- Art. 2(1): thirteen Conventions remain after the deletion of point (g). -/
theorem conventions_length : conventions.length = 13 := by decide

/-- Art. 3(3): the liability Conventions for which a party certificate may avoid the automatic
    more detailed inspection. -/
def Convention.liability : Convention → Bool
  | .clc92 | .bunkers2001 | .nairobi => true
  | _ => false

/-- Art. 3(3): a ship whose flag State is not a party to Convention `c` is subject to a more
    detailed inspection, unless `c` is a liability Convention, the ship carries the certificate of a
    party and the inspector decides that it is unnecessary. -/
def art3_3MoreDetailed (c : Convention) (flagIsParty certificateFromParty inspectorWaives : Bool) :
    Bool :=
  !flagIsParty && !(c.liability && certificateFromParty && inspectorWaives)

/-- Art. 3(3): for a non-liability Convention the waiver is unavailable. -/
theorem art3_3_no_waiver_solas (cert waive : Bool) :
    art3_3MoreDetailed .solas74 false cert waive = true := by
  simp [art3_3MoreDetailed, Convention.liability]

/-! ## Art. 2(5) and Art. 3: scope -/

/-- Art. 3(4): kinds of vessel relevant to the exclusions. -/
inductive VesselKind where
  /-- Art. 3(1): any other ship (cargo, passenger, tanker). -/
  | merchant
  /-- Art. 3(4) and (4a): fishing vessel. -/
  | fishing
  /-- Art. 3(4): warship. -/
  | warship
  /-- Art. 3(4): naval auxiliary. -/
  | navalAuxiliary
  /-- Art. 3(4): wooden ship of a primitive build. -/
  | woodenPrimitive
  /-- Art. 3(4): government ship used for non-commercial purposes. -/
  | governmentNonCommercial
  /-- Art. 3(4): pleasure yacht. -/
  | pleasureYacht
  deriving DecidableEq, Repr

/-- Art. 2(5) and Art. 3: the facts about a vessel relevant to the scope. -/
structure Vessel where
  /-- Art. 3(4): kind of vessel. -/
  kind : VesselKind := .merchant
  /-- Art. 3(4): length in metres under the Cape Town Agreement (fishing vessels). -/
  lengthMetres : Nat := 100
  /-- Art. 3(4): a pleasure yacht engaged in trade is not excluded. -/
  engagedInTrade : Bool := true
  /-- Art. 2(5): seagoing vessel. -/
  seagoing : Bool := true
  /-- Art. 2(5): one or more Conventions apply to it. -/
  conventionApplies : Bool := true
  /-- Art. 2(5): it flies the flag of the port State. -/
  flagOfPortState : Bool := false
  /-- Art. 3(1): it calls at a port or anchorage to engage in a ship/port interface, or is
      inspected in waters within the jurisdiction of the Member State. -/
  callsForInterface : Bool := true
  /-- C-14/21 point 1: whether it is used for commercial activities; irrelevant to the scope. -/
  commercialUse : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(5): a ship within the meaning of the Directive. -/
def Vessel.isShip (v : Vessel) : Bool :=
  v.seagoing && v.conventionApplies && !v.flagOfPortState

/-- Art. 3(4): the vessel falls in an excluded category. -/
def Vessel.excluded (v : Vessel) : Bool :=
  match v.kind with
  | .merchant => false
  | .fishing => decide (v.lengthMetres < 24)
  | .warship | .navalAuxiliary | .woodenPrimitive | .governmentNonCommercial => true
  | .pleasureYacht => !v.engagedInTrade

/-- Art. 3: outcome of the scope test. -/
inductive ScopeOutcome where
  /-- Art. 3(1): within the scope. -/
  | covered
  /-- Art. 2(5): not a ship within the meaning of the Directive. -/
  | notAShip
  /-- Art. 3(4): excluded. -/
  | excluded
  /-- Art. 3(4a): fishing vessel of 24 metres or more, parallel optional regime. -/
  | fishingOptional
  /-- Art. 3(1): no call for a ship/port interface. -/
  | noInterface
  deriving DecidableEq, Repr

/-- Art. 3: scope of the Directive for a vessel. -/
def Vessel.scope (v : Vessel) : ScopeOutcome :=
  if !v.isShip then .notAShip
  else if v.excluded then .excluded
  else if v.kind = .fishing then .fishingOptional
  else if !v.callsForInterface then .noInterface
  else .covered

/-- Art. 3 read with C-14/21 point 1: outside the Art. 3(4) categories, the scope does not
    depend on whether the ship is used commercially. -/
theorem scope_ignores_commercialUse (v : Vessel) (b : Bool) (hk : v.kind = .merchant) :
    ({ v with commercialUse := b } : Vessel).scope = v.scope := by
  simp [Vessel.scope, Vessel.isShip, Vessel.excluded, hk]

/-- Art. 3(4): by contrast, trade matters for pleasure yachts. -/
theorem pleasureYacht_trade_matters :
    ({ kind := .pleasureYacht, engagedInTrade := false } : Vessel).scope = .excluded ∧
    ({ kind := .pleasureYacht, engagedInTrade := true } : Vessel).scope = .covered := by decide

/-- Art. 3(4): a fishing vessel under 24 metres is excluded. -/
theorem small_fishing_excluded (v : Vessel) (hs : v.isShip = true) (hk : v.kind = .fishing)
    (hl : v.lengthMetres < 24) : v.scope = .excluded := by
  simp [Vessel.scope, hs, Vessel.excluded, hk, hl]

/-! ## Art. 10, Annex I, Part I and Annex II: the ship risk profile -/

/-- Annex I, Part I.1(a): ship types. -/
inductive ShipType where
  /-- Annex I, Part I.1(a): passenger ship. -/
  | passenger
  /-- Annex I, Part I.1(a): bulk carrier. -/
  | bulkCarrier
  /-- Annex I, Part I.1(a): oil tanker. -/
  | oilTanker
  /-- Annex I, Part I.1(a): gas carrier. -/
  | gasCarrier
  /-- Annex I, Part I.1(a): NLS tanker. -/
  | nlsTanker
  /-- Annex I, Part I.1(a): chemical tanker. -/
  | chemicalTanker
  /-- Annex I, Part I.1(a): any other type (general cargo, container ship, ro-ro cargo). -/
  | other
  deriving DecidableEq, Repr

/-- Annex I, Part I.1(a): types considered as posing a higher risk. -/
def ShipType.higherRisk : ShipType → Bool
  | .other => false
  | _ => true

/-- Art. 10(3), Art. 16(1), Annex II row 3a: the Paris MoU flag performance lists. -/
inductive FlagList where
  /-- Art. 16(1)(b): high performance list. -/
  | high
  /-- Art. 16(1)(b): medium performance list. -/
  | medium
  /-- Art. 16(1)(a): low performance list. -/
  | low
  /-- Assumption 9: on no list (for instance too few inspections). -/
  | unlisted
  deriving DecidableEq, Repr

/-- Annex II rows 4a and 5: performance of a recognised organisation or a company. -/
inductive Performance where
  /-- Annex II: high. -/
  | high
  /-- Annex II: medium. -/
  | medium
  /-- Annex II: low. -/
  | low
  /-- Annex II: very low. -/
  | veryLow
  deriving DecidableEq, Repr

/-- Annex I, Part I.1(d)(i) and (e)(i): low or very low performance (Assumption 2). -/
def Performance.lowOrVeryLow : Performance → Bool
  | .low | .veryLow => true
  | _ => false

/-- Art. 10(2) and Annex II: the parameters of the ship risk profile. Counts refer to the
    previous 36 months. -/
structure RiskData where
  /-- Annex II row 1: type of ship. -/
  type : ShipType := .other
  /-- Annex II row 2: age in years. -/
  ageYears : Nat := 5
  /-- Annex II row 3a: flag performance list. -/
  flag : FlagList := .high
  /-- Annex II row 3b: the flag State ratified all the instruments listed in Art. 2(1). -/
  allInstrumentsRatified : Bool := true
  /-- Annex II row 4a: performance of the recognised organisation. -/
  roPerformance : Performance := .high
  /-- Annex II row 4b: recognised under Regulation (EC) No 391/2009. -/
  euRecognisedRO : Bool := true
  /-- Annex II row 5: company performance. -/
  company : Performance := .high
  /-- Annex II row 6: number of inspections in the previous 36 months. -/
  inspections36 : Nat := 1
  /-- Annex II row 6: highest number of deficiencies in one inspection. -/
  maxDeficiencies36 : Nat := 0
  /-- Annex II row 7: number of detentions. -/
  detentions36 : Nat := 0
  /-- Annex II row 8: highest number of environmental deficiencies in one inspection. -/
  maxEnvDeficiencies36 : Nat := 0
  deriving DecidableEq, Repr

/-- Annex II row 1: one point for a higher-risk type. -/
def RiskData.typePoints (r : RiskData) : Nat := if r.type.higherRisk then 1 else 0
/-- Annex II row 2: one point for a ship of more than 12 years. -/
def RiskData.agePoints (r : RiskData) : Nat := if 12 < r.ageYears then 1 else 0
/-- Annex II row 3a: two points for a low performance flag. -/
def RiskData.flagPoints (r : RiskData) : Nat := if r.flag = .low then 2 else 0
/-- Annex II row 4a: one point for a recognised organisation of low or very low performance. -/
def RiskData.roPoints (r : RiskData) : Nat := if r.roPerformance.lowOrVeryLow then 1 else 0
/-- Annex II row 5: two points for a company of low or very low performance. -/
def RiskData.companyPoints (r : RiskData) : Nat := if r.company.lowOrVeryLow then 2 else 0
/-- Annex II row 6: one point for more than 6 deficiencies in one inspection. -/
def RiskData.deficiencyPoints (r : RiskData) : Nat := if 6 < r.maxDeficiencies36 then 1 else 0
/-- Annex II row 7: one point for 2 or more detentions. -/
def RiskData.detentionPoints (r : RiskData) : Nat := if 2 ≤ r.detentions36 then 1 else 0
/-- Annex II row 8: one point for more than 2 environmental deficiencies in one inspection. -/
def RiskData.envPoints (r : RiskData) : Nat := if 2 < r.maxEnvDeficiencies36 then 1 else 0

/-- Annex II: total weighting points. -/
def RiskData.points (r : RiskData) : Nat :=
  r.typePoints + r.agePoints + r.flagPoints + r.roPoints + r.companyPoints + r.deficiencyPoints +
    r.detentionPoints + r.envPoints

/-- Annex II: a high risk ship meets criteria to a total of 5 or more weighting points. -/
def RiskData.isHRS (r : RiskData) : Bool := decide (5 ≤ r.points)

/-- Annex II: a low risk ship meets all the low-risk criteria (type and age: all; no
    environmental criterion). -/
def RiskData.isLRS (r : RiskData) : Bool :=
  decide (r.flag = .high) && r.allInstrumentsRatified && decide (r.roPerformance = .high) &&
    r.euRecognisedRO && decide (r.company = .high) && decide (1 ≤ r.inspections36) &&
    decide (r.maxDeficiencies36 ≤ 5) && decide (r.detentions36 = 0)

/-- Annex I, Part I.2 and Annex II: the three ship risk profiles. -/
inductive Profile where
  /-- Annex II: high risk ship (HRS). -/
  | high
  /-- Annex II: standard risk ship (SRS). -/
  | standard
  /-- Annex II: low risk ship (LRS). -/
  | low
  deriving DecidableEq, Repr

/-- Annex II: the ship risk profile; SRS are neither HRS nor LRS. -/
def RiskData.profile (r : RiskData) : Profile :=
  if r.isHRS then .high else if r.isLRS then .low else .standard

/-- Helper for Annex II: bound on the points of each row. -/
theorem RiskData.points_le_ten (r : RiskData) : r.points ≤ 10 := by
  have h1 : r.typePoints ≤ 1 := by unfold RiskData.typePoints; split <;> omega
  have h2 : r.agePoints ≤ 1 := by unfold RiskData.agePoints; split <;> omega
  have h3 : r.flagPoints ≤ 2 := by unfold RiskData.flagPoints; split <;> omega
  have h4 : r.roPoints ≤ 1 := by unfold RiskData.roPoints; split <;> omega
  have h5 : r.companyPoints ≤ 2 := by unfold RiskData.companyPoints; split <;> omega
  have h6 : r.deficiencyPoints ≤ 1 := by unfold RiskData.deficiencyPoints; split <;> omega
  have h7 : r.detentionPoints ≤ 1 := by unfold RiskData.detentionPoints; split <;> omega
  have h8 : r.envPoints ≤ 1 := by unfold RiskData.envPoints; split <;> omega
  unfold RiskData.points
  omega

/-- Annex II: a low risk ship has at most 3 points (type, age, environment), so it is never a
    high risk ship; the two profiles are exclusive. -/
theorem RiskData.lrs_not_hrs (r : RiskData) (h : r.isLRS = true) : r.isHRS = false := by
  simp only [RiskData.isLRS, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨hf, -⟩, hro⟩, -⟩, hc⟩, -⟩, hd⟩, hdet⟩ := h
  have h1 : r.typePoints ≤ 1 := by unfold RiskData.typePoints; split <;> omega
  have h2 : r.agePoints ≤ 1 := by unfold RiskData.agePoints; split <;> omega
  have h3 : r.flagPoints = 0 := by simp [RiskData.flagPoints, hf]
  have h4 : r.roPoints = 0 := by simp [RiskData.roPoints, hro, Performance.lowOrVeryLow]
  have h5 : r.companyPoints = 0 := by simp [RiskData.companyPoints, hc, Performance.lowOrVeryLow]
  have h6 : r.deficiencyPoints = 0 := by unfold RiskData.deficiencyPoints; split <;> omega
  have h7 : r.detentionPoints = 0 := by unfold RiskData.detentionPoints; split <;> omega
  have h8 : r.envPoints ≤ 1 := by unfold RiskData.envPoints; split <;> omega
  have hp : r.points ≤ 3 := by unfold RiskData.points; omega
  unfold RiskData.isHRS
  exact decide_eq_false (by omega)

/-- Annex II: the profile is low exactly when the low-risk criteria are all met. -/
theorem RiskData.profile_low_iff (r : RiskData) : r.profile = .low ↔ r.isLRS = true := by
  unfold RiskData.profile
  by_cases h1 : r.isHRS = true
  · have h2 : r.isLRS = false := by
      cases h3 : r.isLRS
      · rfl
      · have := r.lrs_not_hrs h3; simp_all
    simp [h1, h2]
  · by_cases h2 : r.isLRS = true <;> simp [h1, h2]

/-- Annex II, row 7: more detentions never lower the weighting points. -/
theorem RiskData.points_mono_detentions (r : RiskData) {d : Nat} (h : r.detentions36 ≤ d) :
    r.points ≤ ({ r with detentions36 := d } : RiskData).points := by
  have e : ({ r with detentions36 := d } : RiskData).points = r.typePoints + r.agePoints +
      r.flagPoints + r.roPoints + r.companyPoints + r.deficiencyPoints +
      (if 2 ≤ d then 1 else 0) + r.envPoints := rfl
  rw [e]
  unfold RiskData.points RiskData.detentionPoints
  split <;> split <;> omega

/-- Annex II, row 6: a ship with exactly 6 deficiencies in its worst inspection and otherwise
    the best record is not low risk, though row 6 gives it no high-risk point (Assumption 3). -/
theorem six_deficiencies_gap :
    ({ maxDeficiencies36 := 6 } : RiskData).isLRS = false ∧
    ({ maxDeficiencies36 := 6 } : RiskData).deficiencyPoints = 0 ∧
    ({ maxDeficiencies36 := 6 } : RiskData).profile = .standard := by decide

/-- Annex II: non-vacuity, an old tanker under a low performance flag managed by a very low
    performance company is high risk (1 + 1 + 2 + 2 = 6 points). -/
theorem hrs_witness :
    ({ type := .oilTanker, ageYears := 20, flag := .low, company := .veryLow } : RiskData).profile
      = .high := by decide

/-! ## Art. 11(a) and Annex I, Part II.1: inspection windows -/

/-- Annex I, Part II.1: month from which a ship becomes eligible (Priority II): 5, 10, 24. -/
def eligibleMonths : Profile → Nat
  | .high => 5
  | .standard => 10
  | .low => 24

/-- Art. 11(a) and Annex I, Part II.1: months after which a periodic inspection is due
    (Priority I): 6, 12, 36. -/
def dueMonths : Profile → Nat
  | .high => 6
  | .standard => 12
  | .low => 36

/-- Annex I, Part II.1: date from which the ship is eligible for a periodic inspection. -/
def windowOpens (last : Date) (p : Profile) : Date := last.addMonths (eligibleMonths p)

/-- Annex I, Part II.1: date from which the periodic inspection is mandatory. -/
def windowCloses (last : Date) (p : Profile) : Date := last.addMonths (dueMonths p)

/-- Art. 11(a): the interval for high risk ships does not exceed six months. -/
theorem dueMonths_high_le_six : dueMonths .high ≤ 6 := by decide

/-- Art. 11(a): the interval increases as the risk decreases. -/
theorem dueMonths_increase :
    dueMonths .high < dueMonths .standard ∧ dueMonths .standard < dueMonths .low := by decide

/-- Annex I, Part II.1: eligibility always starts before the inspection becomes mandatory. -/
theorem eligible_lt_due (p : Profile) : eligibleMonths p < dueMonths p := by
  cases p <;> decide

/-- Helper for Annex I, Part II.1: adding strictly more months gives a strictly greater key. -/
theorem addMonths_key_lt (d : Date) {n m : Nat} (h : n < m) :
    (d.addMonths n).key < (d.addMonths m).key := by
  have l1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + n) / 12)
    ((d.year * 12 + (d.month - 1) + n) % 12 + 1)
  simp only [Date.addMonths, Date.key]
  have m1 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + n) / 12)
    ((d.year * 12 + (d.month - 1) + n) % 12 + 1))
  omega

/-- Helper for Annex I, Part II.1: adding strictly more months gives a strictly later date. -/
theorem addMonths_lt_addMonths {d : Date} (hd : d.Valid) {n m : Nat} (h : n < m) :
    d.addMonths n < d.addMonths m :=
  Date.toDays_lt_of_key_lt (Date.addMonths_valid hd n) (Date.addMonths_valid hd m)
    (addMonths_key_lt d h)

/-- Helper for Art. 16(1): adding more months gives a later or equal date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    (d.addMonths n).toDays ≤ (d.addMonths m).toDays := by
  rcases Nat.lt_or_eq_of_le h with h | h
  · exact Nat.le_of_lt (addMonths_lt_addMonths hd h)
  · subst h; exact Nat.le_refl _

/-- Art. 11(a), Annex I, Part II.1: for the same last inspection, the window of a high risk ship
    ends before that of a standard risk ship. -/
theorem high_window_ends_before_standard {last : Date} (hd : last.Valid) :
    windowCloses last .high < windowCloses last .standard := by
  unfold windowCloses
  exact addMonths_lt_addMonths hd (by decide)

/-- Annex I, Part II.1: the high-risk window closes (6 months) before the standard-risk window
    opens (10 months). -/
theorem high_closes_before_standard_opens {last : Date} (hd : last.Valid) :
    windowCloses last .high < windowOpens last .standard := by
  unfold windowCloses windowOpens
  exact addMonths_lt_addMonths hd (by decide)

/-- Annex I, Part II.1: the standard-risk window closes (12 months) before the low-risk window
    opens (24 months). -/
theorem standard_closes_before_low_opens {last : Date} (hd : last.Valid) :
    windowCloses last .standard < windowOpens last .low := by
  unfold windowCloses windowOpens
  exact addMonths_lt_addMonths hd (by decide)

/-- Annex I, Part II.1: each window opens before it closes. -/
theorem windowOpens_lt_closes {last : Date} (hd : last.Valid) (p : Profile) :
    windowOpens last p < windowCloses last p := by
  unfold windowCloses windowOpens
  exact addMonths_lt_addMonths hd (eligible_lt_due p)

/-! ## Art. 11(b), Art. 12 and Annex I, Part II.2 and 3: selection -/

/-- Art. 12: inspection priority. -/
inductive Priority where
  /-- Art. 12: not selected. -/
  | none
  /-- Art. 12(b): Priority II, eligible, the authority may select. -/
  | II
  /-- Art. 12(a): Priority I, due for a mandatory inspection. -/
  | I
  deriving DecidableEq, Repr

/-- Annex I, Part II.2A: overriding factors. -/
inductive Overriding where
  /-- Suspended or withdrawn from class for safety reasons since the last inspection. -/
  | suspendedFromClass
  /-- Report or notification by another Member State. -/
  | reportedByMemberState
  /-- Cannot be identified in the inspection database. -/
  | notIdentifiable
  /-- Collision, grounding or stranding on the way to the port. -/
  | collisionOrGrounding
  /-- Accused of an alleged violation of the discharge provisions. -/
  | dischargeViolation
  /-- Erratic or unsafe manoeuvring. -/
  | erraticManoeuvre
  /-- Previously banned: first inspection after the refusal of access order has been lifted. -/
  | previouslyBanned
  /-- Severe incident, especially a major fire, engine breakdown or fatal accident. -/
  | severeIncident
  deriving DecidableEq, Repr

/-- Annex I, Part II.2B: unexpected factors. -/
inductive Unexpected where
  /-- Certificates from a formerly recognised organisation whose recognition was withdrawn. -/
  | roRecognitionWithdrawn
  /-- Reported by pilots or port authorities or bodies (Art. 23). -/
  | pilotOrPortReport
  /-- Failed to comply with the notification requirements of Directive (EU) 2019/883. -/
  | wasteNotification
  /-- Report or complaint not manifestly unfounded. -/
  | complaint
  /-- Outstanding ISM deficiency (3 months after issue). -/
  | outstandingISM
  /-- Previously detained more than 3 months ago. -/
  | detainedOverThreeMonthsAgo
  /-- Problems concerning the cargo. -/
  | cargoProblems
  /-- Operated in a manner posing a danger to persons, property or the environment. -/
  | dangerousOperation
  /-- Reliable information that the risk level is higher than recorded. -/
  | riskInformation
  /-- Plan of action under Art. 19(2a) agreed but not yet checked. -/
  | planOfActionUnchecked
  deriving DecidableEq, Repr

/-- Annex I, Part II.1: periodic priority from the profile and the last inspection
    (Assumption 1). -/
def periodicPriority (p : Profile) (last : Option Date) (today : Date) : Priority :=
  match last with
  | none => .I
  | some l =>
    if windowCloses l p ≤ today then .I
    else if windowOpens l p ≤ today then .II
    else .none

/-- Annex XVII, point 2: earliest date of the next inspection of a ro-ro passenger ship or
    high-speed passenger craft on a regular service, 4 months after the previous one. -/
def roroWindowOpens (prev : Date) : Date := prev.addMonths 4

/-- Annex XVII, point 2: latest date of the next inspection, 8 months after the previous one. -/
def roroWindowCloses (prev : Date) : Date := prev.addMonths 8

/-- Art. 11, Art. 12, Art. 14a: the facts about a ship relevant to its selection. -/
structure ShipStatus where
  /-- Art. 10: risk parameters. -/
  risk : RiskData := {}
  /-- Annex I, Part II.1: last inspection in the Union or the Paris MoU region (for a ro-ro ship
      on a regular service, the last Annex XVII inspection). -/
  lastInspection : Option Date := none
  /-- Annex I, Part II.2A: overriding factors present. -/
  overriding : List Overriding := []
  /-- Annex I, Part II.2B: unexpected factors present. -/
  unexpected : List Unexpected := []
  /-- Art. 14a: ro-ro passenger ship or high-speed passenger craft on a regular service. -/
  roroRegularService : Bool := false
  deriving Repr

/-- Art. 10: the ship's risk profile. -/
def ShipStatus.profile (s : ShipStatus) : Profile := s.risk.profile

/-- Annex I, Part II.3A and 3B: passenger ship, bulk carrier, oil, gas, NLS or chemical tanker
    older than 12 years. -/
def RiskData.olderRiskyType (r : RiskData) : Bool := r.type.higherRisk && decide (12 < r.ageYears)

/-- Art. 11(a), Art. 14a(4), Annex XVII point 3: periodic priority (Assumption 6 for ro-ro). -/
def ShipStatus.periodic (s : ShipStatus) (today : Date) : Priority :=
  if s.roroRegularService then
    match s.lastInspection with
    | none => .I
    | some l => if roroWindowCloses l < today then .I else .none
  else periodicPriority s.profile s.lastInspection today

/-- Art. 11(b) and Art. 12: Priority I for an overriding factor or a due periodic inspection,
    Priority II for an eligible ship or an unexpected factor. -/
def ShipStatus.priority (s : ShipStatus) (today : Date) : Priority :=
  if !s.overriding.isEmpty then .I
  else if s.periodic today = .I then .I
  else if s.periodic today = .II || !s.unexpected.isEmpty then .II
  else .none

/-- Annex I, Part II.3 and Art. 2(11) to (13): types of inspection. -/
inductive InspectionKind where
  /-- Annex I, Part II.3A(b) and 3B(b): initial or more detailed, as appropriate. -/
  | initialOrMoreDetailed
  /-- Annex I, Part II.3A(c) and 3B(c): more detailed. -/
  | moreDetailed
  /-- Annex I, Part II.3A(c) and 3B(c): more detailed or expanded, by professional judgement. -/
  | moreDetailedOrExpanded
  /-- Art. 14 and Annex I, Part II.3A(a) and 3B(a): expanded. -/
  | expanded
  deriving DecidableEq, Repr

/-- Annex I, Part II.3A(c) and 3B(c): high risk ship or older ship of a higher-risk type. -/
def ShipStatus.highOrRiskyOld (s : ShipStatus) : Bool :=
  decide (s.profile = .high) || s.risk.olderRiskyType

/-- Annex I, Part II.3A(c) and 3B(c): the type for an overriding or unexpected factor. -/
def ShipStatus.factorKind (s : ShipStatus) : InspectionKind :=
  if s.highOrRiskyOld then .moreDetailedOrExpanded else .moreDetailed

/-- Annex I, Part II.3A and 3B: the type of inspection (Assumptions 4 to 6); `none` where no
    inspection is selected or the text gives no type. -/
def ShipStatus.kind (s : ShipStatus) (today : Date) : Option InspectionKind :=
  if s.overriding.contains .previouslyBanned then some .expanded
  else if !s.overriding.isEmpty then some s.factorKind
  else
    match s.periodic today with
    | .I =>
      if s.roroRegularService then none
      else
        match s.profile with
        | .high => some .expanded
        | .standard => some (if s.risk.olderRiskyType then .expanded else .initialOrMoreDetailed)
        | .low => none
    | .II =>
      if !s.unexpected.isEmpty then some s.factorKind
      else
        match s.profile with
        | .high => some .expanded
        | _ => some (if s.risk.olderRiskyType then .expanded else .initialOrMoreDetailed)
    | .none => if !s.unexpected.isEmpty then some s.factorKind else none

/-- Art. 14(1)(a) to (d): categories eligible for an expanded inspection. -/
def ShipStatus.art14Categories (s : ShipStatus) : Bool :=
  s.highOrRiskyOld || s.overriding.contains .previouslyBanned

/-- Art. 14(1) and Art. 14a(4): eligibility for an expanded inspection; Art. 14 does not apply
    to ro-ro ships on a regular service inspected under Art. 14a. -/
def ShipStatus.expandedEligible (s : ShipStatus) : Bool :=
  !s.roroRegularService && s.art14Categories

/-- Art. 14(1) and Annex I, Part II.3: whenever Annex I calls for an expanded inspection (or
    allows one), the ship is in an Art. 14(1) category. -/
theorem kind_expanded_in_art14 (s : ShipStatus) (today : Date)
    (h : s.kind today = some .expanded ∨ s.kind today = some .moreDetailedOrExpanded) :
    s.art14Categories = true := by
  unfold ShipStatus.kind ShipStatus.factorKind at h
  unfold ShipStatus.art14Categories ShipStatus.highOrRiskyOld
  unfold ShipStatus.highOrRiskyOld at h
  repeat' split at h
  all_goals simp_all

/-- Annex I, Part II.3A: a low risk ship overdue for its periodic inspection is Priority I, but
    the text gives no inspection type (Assumption 4). -/
theorem low_risk_overdue_no_type :
    let s : ShipStatus := { lastInspection := some ⟨2023, 1, 10⟩ }
    s.profile = .low ∧ s.priority ⟨2026, 3, 1⟩ = .I ∧ s.kind ⟨2026, 3, 1⟩ = none := by decide

/-- Art. 11(b), first indent: an overriding factor makes the ship Priority I whatever the date
    of its last periodic inspection. -/
theorem overriding_priorityI (s : ShipStatus) (today : Date) (h : s.overriding ≠ []) :
    s.priority today = .I := by
  unfold ShipStatus.priority
  cases hs : s.overriding with
  | nil => exact absurd hs h
  | cons _ _ => simp

/-- Art. 12(b) and Annex I, Part II.3B: an unexpected factor alone never makes a ship
    Priority I. -/
theorem unexpected_not_priorityI (s : ShipStatus) (today : Date) (h1 : s.overriding = [])
    (h2 : s.periodic today ≠ .I) : s.priority today ≠ .I := by
  unfold ShipStatus.priority
  simp only [h1, List.isEmpty_nil, Bool.not_true, Bool.false_eq_true, ↓reduceIte, h2]
  split <;> simp

/-! ## Art. 13 and Art. 14: more detailed and expanded inspections -/

/-- Art. 13(3): after the initial inspection, clear grounds lead to a more detailed inspection. -/
def afterInitial (clearGrounds : Bool) : Option InspectionKind :=
  if clearGrounds then some .moreDetailed else none

/-- Annex VII: risk areas of an expanded inspection. -/
inductive RiskArea where
  /-- Annex VII: documentation. -/
  | documentation
  /-- Annex VII: structural condition. -/
  | structural
  /-- Annex VII: weathertight condition. -/
  | weathertight
  /-- Annex VII: emergency systems. -/
  | emergencySystems
  /-- Annex VII: radio communication. -/
  | radio
  /-- Annex VII: cargo operations. -/
  | cargoOperations
  /-- Annex VII: fire safety. -/
  | fireSafety
  /-- Annex VII: alarms. -/
  | alarms
  /-- Annex VII: living and working conditions. -/
  | livingWorking
  /-- Annex VII: navigation equipment. -/
  | navigation
  /-- Annex VII: life saving appliances. -/
  | lifeSaving
  /-- Annex VII: dangerous goods. -/
  | dangerousGoods
  /-- Annex VII: propulsion and auxiliary machinery. -/
  | propulsion
  /-- Annex VII: pollution prevention. -/
  | pollutionPrevention
  deriving DecidableEq, Repr

/-- Art. 14(4) and Annex VII: the risk areas covered by an expanded inspection. -/
def riskAreas : List RiskArea :=
  [.documentation, .structural, .weathertight, .emergencySystems, .radio, .cargoOperations,
   .fireSafety, .alarms, .livingWorking, .navigation, .lifeSaving, .dangerousGoods, .propulsion,
   .pollutionPrevention]

/-- Annex VII: fourteen risk areas. -/
theorem riskAreas_length : riskAreas.length = 14 := by decide

/-- Art. 14(4): an expanded inspection is carried out by at least two inspectors, or the reasons
    why this was not possible are recorded in the inspection database. -/
def expandedStaffingOk (inspectors : Nat) (reasonsRecorded : Bool) : Bool :=
  decide (2 ≤ inspectors) || reasonsRecorded

/-! ## Arts. 5 to 8: the annual inspection commitment -/

/-- Arts. 5 to 7: a Member State's figures for one year. Ships at anchorage are counted only if
    the Member State so specifies (Art. 5(3)), which is reflected in the inputs. -/
structure Commitment where
  /-- Art. 5(2)(b): total inspections to be carried out annually in the Union and the Paris MoU
      region. -/
  totalRegion : Nat
  /-- Art. 5(2)(b): individual ships calling at the ports of the Member State. -/
  shipsMS : Nat
  /-- Art. 5(2)(b): sum of the individual ships calling at the ports of each State of the
      region. -/
  shipsRegion : Nat
  /-- Art. 5(2)(a): Priority I ships calling at its ports and anchorages. -/
  pICalls : Nat
  /-- Art. 7(2): Priority II ships calling. -/
  pIICalls : Nat
  /-- Priority I ships inspected. -/
  pIInspected : Nat
  /-- Priority II ships inspected. -/
  pIIInspected : Nat
  /-- Art. 8(2) to (4): Priority I inspections not carried out that do not count as missed
      (Assumption 7). -/
  excused : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 6(1): missed Priority I inspections. -/
def Commitment.missed (c : Commitment) : Nat := c.pICalls - c.pIInspected - c.excused

/-- Art. 5(2)(b): Priority I and II inspections carried out. -/
def Commitment.inspections (c : Commitment) : Nat := c.pIInspected + c.pIIInspected

/-- Art. 5(2)(b): `x` reaches the inspection share `totalRegion * shipsMS / shipsRegion`
    (cross-multiplied, no rounding). -/
def Commitment.atLeastShare (c : Commitment) (x : Nat) : Bool :=
  decide (c.totalRegion * c.shipsMS ≤ x * c.shipsRegion)

/-- Art. 5(2)(a): all Priority I ships inspected. -/
def Commitment.art5_2a (c : Commitment) : Bool := decide (c.missed = 0)

/-- Art. 6(1): missed Priority I inspections do not exceed 10 % of the Priority I ships. -/
def Commitment.art6_1 (c : Commitment) : Bool := decide (c.missed * 10 ≤ c.pICalls)

/-- Art. 5(2)(b): at least the inspection share. -/
def Commitment.art5_2b (c : Commitment) : Bool := c.atLeastShare c.inspections

/-- Art. 7(1): Priority I calls exceed the share; the share is met and at most 40 % of the
    Priority I ships are missed. -/
def Commitment.art7_1 (c : Commitment) : Bool :=
  decide (c.totalRegion * c.shipsMS < c.pICalls * c.shipsRegion) && c.art5_2b &&
    decide (c.missed * 10 ≤ c.pICalls * 4)

/-- Art. 7(2): Priority I and II calls below 150 % of the share; two thirds inspected. -/
def Commitment.art7_2 (c : Commitment) : Bool :=
  decide ((c.pICalls + c.pIICalls) * c.shipsRegion * 2 < c.totalRegion * c.shipsMS * 3) &&
    decide ((c.pICalls + c.pIICalls) * 2 ≤ c.inspections * 3)

/-- Arts. 5 to 7: the Member State complies with its annual inspection commitment. -/
def Commitment.complies (c : Commitment) : Bool :=
  (c.art6_1 && c.art5_2b) || c.art7_1 || c.art7_2

/-- Art. 5(2a): inspections exceeding the commitment by 20 % or more. -/
def Commitment.exceedsBy20 (c : Commitment) : Bool :=
  decide (c.totalRegion * c.shipsMS * 6 ≤ c.inspections * c.shipsRegion * 5)

/-- Art. 6(1): full compliance with Art. 5(2)(a) implies the 10 % tolerance. -/
theorem Commitment.art6_of_art5 (c : Commitment) (h : c.art5_2a = true) : c.art6_1 = true := by
  simp only [Commitment.art5_2a, Commitment.art6_1, decide_eq_true_eq] at *
  omega

/-- Art. 7(1): the 40 % tolerance is wider than the 10 % tolerance of Art. 6(1). -/
theorem Commitment.art6_tolerance_le_art7 (c : Commitment) (h : c.art6_1 = true) :
    decide (c.missed * 10 ≤ c.pICalls * 4) = true := by
  simp only [Commitment.art6_1, decide_eq_true_eq] at *
  omega

/-- Helper for Art. 5(2)(b): reaching the share is monotone in the number of inspections. -/
theorem Commitment.atLeastShare_mono (c : Commitment) {x y : Nat} (hxy : x ≤ y)
    (h : c.atLeastShare x = true) : c.atLeastShare y = true := by
  simp only [Commitment.atLeastShare, decide_eq_true_eq] at *
  exact Nat.le_trans h (Nat.mul_le_mul_right _ hxy)

/-- Arts. 5 to 7: more Priority II inspections never break compliance. -/
theorem Commitment.complies_mono_pII (c : Commitment) (k : Nat) (h : c.complies = true) :
    ({ c with pIIInspected := c.pIIInspected + k } : Commitment).complies = true := by
  have e : ({ c with pIIInspected := c.pIIInspected + k } : Commitment).inspections =
      c.inspections + k := by
    simp only [Commitment.inspections]; omega
  have hs := c.atLeastShare_mono (y := c.inspections + k) (Nat.le_add_right _ _)
  have hs' : ({ c with pIIInspected := c.pIIInspected + k } : Commitment).atLeastShare
      (c.inspections + k) = c.atLeastShare (c.inspections + k) := rfl
  have em : ({ c with pIIInspected := c.pIIInspected + k } : Commitment).missed = c.missed := rfl
  simp only [Commitment.complies, Commitment.art6_1, Commitment.art5_2b, Commitment.art7_1,
    Commitment.art7_2, e, hs', em, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with (⟨h1, h2⟩ | ⟨⟨h1, h2⟩, h3⟩) | ⟨h1, h2⟩
  · exact Or.inl (Or.inl ⟨h1, hs h2⟩)
  · exact Or.inl (Or.inr ⟨⟨h1, hs h2⟩, h3⟩)
  · exact Or.inr ⟨h1, by omega⟩

/-- Art. 8(1): a postponed inspection must be possible within 15 days of the actual time of
    departure (counted in days). -/
def postponementAllowed (departure inspection : Date) : Bool :=
  decide (inspection ≤ departure.addDays 15)

/-! ## Art. 19 and Art. 20: detention -/

/-- Art. 19: findings of an inspection relevant to detention. -/
structure Findings where
  /-- Art. 19(2): deficiencies clearly hazardous to safety, health or the environment. -/
  clearlyHazardous : Bool := false
  /-- Art. 19(2a): living and working conditions clearly hazardous, or a serious or repeated
      breach of MLC 2006. -/
  mlcSerious : Bool := false
  /-- Art. 19(4): a voyage data recorder is compulsory under Directive 2002/59/EC. -/
  vdrCompulsory : Bool := false
  /-- Art. 19(4): a functioning voyage data recorder is on board. -/
  vdrFunctioning : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(15), (17) and Art. 19: the measure the competent authority must take. -/
inductive Measure where
  /-- Art. 19(1): rectification only. -/
  | rectification
  /-- Art. 19(2), (2a): detention or stoppage of the operation. -/
  | detentionOrStoppage
  /-- Art. 19(4): detention. -/
  | detention
  deriving DecidableEq, Repr

/-- Art. 19(2), (2a), (4) and (9): the measure; the risk of port congestion is not a
    consideration, so the argument `portCongested` is ignored. -/
def measure (f : Findings) (_portCongested : Bool) : Measure :=
  if f.vdrCompulsory && !f.vdrFunctioning then .detention
  else if f.clearlyHazardous || f.mlcSerious then .detentionOrStoppage
  else .rectification

/-- Art. 19(9): port congestion does not change the decision. -/
theorem measure_ignores_congestion (f : Findings) : measure f true = measure f false := rfl

/-- Art. 19(4): latest date for rectifying a missing voyage data recorder, 30 days. -/
def vdrRectificationDeadline (detained : Date) : Date := detained.addDays 30

/-- Art. 19 read with C-14/21 point 4: conditions for not detaining or lifting a detention. -/
inductive LiftingCondition where
  /-- Art. 19(2): the hazard is removed. -/
  | hazardRemoved
  /-- Art. 19(2a): a plan of action is accepted. -/
  | planOfActionAccepted
  /-- C-14/21 point 4: predetermined corrective measures, with whether they are justified by
      clearly hazardous deficiencies and suitable, necessary and proportionate. -/
  | correctiveMeasures (justifiedAndProportionate : Bool)
  /-- C-14/21 point 4: holding certificates appropriate to the actual activity. -/
  | certificatesForActualActivity
  deriving DecidableEq, Repr

/-- Art. 19 and C-14/21 point 4: whether the port State may impose the condition. -/
def LiftingCondition.permissible : LiftingCondition → Bool
  | .hazardRemoved => true
  | .planOfActionAccepted => true
  | .correctiveMeasures j => j
  | .certificatesForActualActivity => false

/-- Art. 20(1): an appeal does not suspend the detention or refusal of access. -/
def measureInForceDuringAppeal (_appealPending : Bool) : Bool := true

/-- Art. 20(4)(b): hour by which the published information must be rectified after a decision
    revoking or amending a detention or refusal of access order. -/
def publicationRectifiedBy (decisionHour : Nat) : Nat := decisionHour + 24

/-! ## Art. 16, Art. 21(4) and Annex VIII: refusal of access -/

/-- Art. 16: a detention in the inspection database. -/
structure Detention where
  /-- Date of the detention. -/
  date : Date
  /-- Art. 16(4), (4a): in a port or anchorage of the Union (otherwise of another Paris MoU
      signatory). -/
  inUnion : Bool := true
  deriving DecidableEq, Repr

/-- Art. 16(1): detention on date `d` falls in the `n` months preceding `t` (Assumption 8). -/
def withinMonths (n : Nat) (t d : Date) : Bool :=
  decide (d.toDays ≤ t.toDays) && decide (t.toDays < (d.addMonths n).toDays)

/-- Art. 16(1): number of detentions (Union and Paris MoU) in the `n` months preceding `t`. -/
def countWithin (n : Nat) (t : Date) (ds : List Detention) : Nat :=
  ds.countP (fun d => withinMonths n t d.date)

/-- Art. 16(1): the conditions for a refusal of access order; the first subparagraph does not
    apply in the situations of Art. 21(6). A flag on no list is not caught (Assumption 9). -/
def art16_1 (flag : FlagList) (ds : List Detention) (t : Date) (art21_6 : Bool := false) :
    Bool :=
  !art21_6 &&
    match flag with
    | .low => decide (2 < countWithin 36 t ds)
    | .high | .medium => decide (2 < countWithin 24 t ds)
    | .unlisted => false

/-- Helper for Art. 16(1): the 24-month window is contained in the 36-month window. -/
theorem countWithin_24_le_36 (t : Date) (ds : List Detention) (hv : ∀ d ∈ ds, d.date.Valid) :
    countWithin 24 t ds ≤ countWithin 36 t ds := by
  unfold countWithin
  apply List.countP_mono_left
  intro d hd h
  have hle := addMonths_le_addMonths (hv d hd) (show 24 ≤ 36 by decide)
  simp only [withinMonths, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Art. 16(1): with the same detention history, a ship under a low performance flag is refused
    access whenever one under a high or medium performance flag is. -/
theorem art16_1_low_of_high (flag : FlagList) (hf : flag = .high ∨ flag = .medium)
    (ds : List Detention) (t : Date) (b : Bool) (hv : ∀ d ∈ ds, d.date.Valid)
    (h : art16_1 flag ds t b = true) : art16_1 .low ds t b = true := by
  have hc := countWithin_24_le_36 t ds hv
  rcases hf with rfl | rfl <;>
  · simp only [art16_1, Bool.and_eq_true, decide_eq_true_eq] at *
    exact ⟨h.1, by omega⟩

/-- Art. 16(1): a flag on none of the lists is never caught (Assumption 9). -/
theorem art16_1_unlisted (ds : List Detention) (t : Date) (b : Bool) :
    art16_1 .unlisted ds t b = false := by
  simp [art16_1]

/-- Art. 16(1), second subparagraph: no refusal in the situations of Art. 21(6). -/
theorem art16_1_force_majeure (f : FlagList) (ds : List Detention) (t : Date) :
    art16_1 f ds t true = false := by
  simp [art16_1]

/-- Art. 16(2) and (3): minimum duration in months of the first, second and third refusal of
    access orders: 3, 12 and 24. -/
def banMonths : Nat → Option Nat
  | 1 => some 3
  | 2 => some 12
  | 3 => some 24
  | _ => none

/-- Art. 16(4b): refusal periods are extended by 12 months where an Art. 21(4) measure applies. -/
def extendedMonths (art21_4 : Bool) (n : Nat) : Nat := if art21_4 then n + 12 else n

/-- Art. 16(2) and (3): the minimum durations increase with each order. -/
theorem banMonths_increase : banMonths 1 = some 3 ∧ banMonths 2 = some 12 ∧ banMonths 3 = some 24 ∧
    3 < 12 ∧ 12 < 24 := by decide

/-- Art. 16(3)(a) to (d): conditions for lifting a third refusal of access order after 24 months
    (Assumption 10 for point (a)). -/
def thirdBanLiftable (flag : FlagList) (euRO : Bool) (company : Performance)
    (annexVIIIConditions : Bool) : Bool :=
  decide (flag ≠ .low) && decide (flag ≠ .medium) && euRO && decide (company = .high) &&
    annexVIIIConditions

/-- Art. 16: duration of a refusal of access. -/
inductive BanTerm where
  /-- A refusal for at least this number of months. -/
  | months (n : Nat)
  /-- Art. 16(3), (4), (4a)(b): permanent refusal of access. -/
  | permanent
  /-- Assumption 9: the text gives no rule. -/
  | noRule
  deriving DecidableEq, Repr

/-- Art. 16(3), second subparagraph: outcome at the end of the 24 months of a third order. -/
def thirdBanOutcome (liftable : Bool) : BanTerm :=
  if liftable then .months 24 else .permanent

/-- Art. 16(4) and (4a): a detention after a third refusal of access order. -/
def afterThirdBan (flag : FlagList) (detentionInUnion euRO atFirstInspection : Bool) : BanTerm :=
  if !detentionInUnion then .noRule
  else
    match flag with
    | .medium | .low => .permanent
    | .high => if atFirstInspection then (if euRO then .months 24 else .permanent) else .noRule
    | .unlisted => .noRule

/-- Art. 16(4): a medium or low list ship detained in the Union after a third order is
    permanently refused access. -/
theorem afterThird_permanent (flag : FlagList) (hf : flag = .medium ∨ flag = .low)
    (euRO first : Bool) : afterThirdBan flag true euRO first = .permanent := by
  rcases hf with rfl | rfl <;> rfl

/-- Art. 16(4a): a high list ship gets 24 months only with an EU recognised organisation. -/
theorem afterThird_high (euRO : Bool) :
    afterThirdBan .high true euRO true = if euRO then .months 24 else .permanent := rfl

/-- Art. 16(4a): no rule for a high list ship detained at a later inspection (Assumption 9). -/
theorem afterThird_high_later_gap (euRO : Bool) :
    afterThirdBan .high true euRO false = .noRule := rfl

/-- Art. 16(2), (3) and Art. 21(4): earliest date on which an order of `n` months may be lifted. -/
def earliestLifting (issued : Date) (n : Nat) : Date := issued.addMonths n

/-- Annex VIII, point 6: the request to lift is submitted at least one month before the end of
    the ban period. -/
def liftingRequestTimely (request banEnd : Date) : Bool := decide (request.addMonths 1 ≤ banEnd)

/-- Art. 21(4): a refusal of access under that paragraph lasts at least 12 months. -/
def art21_4Months : Nat := 12

/-- Art. 16(2) and Art. 21(4): the first order under Art. 16 ends before an Art. 21(4) order
    issued on the same date. -/
theorem first_ban_before_art21 {issued : Date} (hd : issued.Valid) :
    earliestLifting issued 3 < earliestLifting issued art21_4Months := by
  unfold earliestLifting art21_4Months
  exact addMonths_lt_addMonths hd (by decide)

/-! ## Arts. 35, 36 and 38: dates -/

/-- Art. 38 and the OJ reference: publication on 28 May 2009. -/
def publication : Date := ⟨2009, 5, 28⟩

/-- Art. 38: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date := entryIntoForce publication none

/-- Art. 38: 17 June 2009. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2009, 6, 17⟩ := by decide

/-- Art. 36(1): transposition by 31 December 2010. -/
def transpositionDeadline : Date := ⟨2010, 12, 31⟩

/-- Art. 36(1): application from 1 January 2011. -/
def applicationDate : Date := ⟨2011, 1, 1⟩

/-- Arts. 5 to 8 and Art. 16 in the wording of Directive 2024/3099 (M6): its publication on
    16 December 2024. -/
def amend2024Published : Date := ⟨2024, 12, 16⟩

/-- Art. 16 in the wording of Directive 2024/3099 (M6): that Directive entered into force on
    5 January 2025, the date of the consolidated version used. -/
theorem amend2024_inForce : entryIntoForce amend2024Published none = ⟨2025, 1, 5⟩ := by decide

/-- Art. 35: first implementation review by 6 July 2032. -/
def reviewDeadline : Date := ⟨2032, 7, 6⟩

/-- Arts. 36 and 38: entry into force, transposition and application are in order. -/
theorem dates_in_order :
    entryIntoForceDate < transpositionDeadline ∧ transpositionDeadline < applicationDate := by
  decide

end EuLaw.Transport.PortStateControl
