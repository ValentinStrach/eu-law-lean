import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2023/1804: alternative fuels infrastructure (AFIR)

Source: Regulation (EU) 2023/1804 of the European Parliament and of the Council of
13 September 2023 on the deployment of alternative fuels infrastructure, and repealing Directive
2014/94/EU, OJ L 234, 22.9.2023, p. 1, ELI <http://data.europa.eu/eli/reg/2023/1804/oj>,
CELEX 32023R1804.

Version used: the consolidated text 02023R1804-20260108, retrieved from CELLAR, which includes
Commission Delegated Regulations (EU) 2025/656 and (EU) 2025/671 of 2 April 2025 (OJ L, 18.6.2025),
adopted under Arts. 20(6) and 21(3); they amend the technical specifications of Annex II, which
are not modelled. CELLAR records no later amending act. No judgment of the Court of Justice is
linked to the act by CELLAR; none is cited. Pending proposals were not checked against their
text; none is modelled.

## Units

Power in watts (`kW n` is `n * 1000`), so that the fleet-based figures 1,3 kW and 0,80 kW are
whole numbers; distances in kilometres (metres for Art. 2(3)); hydrogen capacity in kilograms per
day; shares in basis points (10 000 is the whole network).

## Checked figures and rules

* Art. 2(3): along the TEN-T road network means on it, or within 3 km driving distance of the
  nearest exit for recharging stations and 10 km for hydrogen refuelling stations. Art. 2(10),
  (43): battery electric and plug-in hybrid vehicles. Art. 2(30), (33): heavy-duty vehicles are
  M2, M3, N2, N3; light-duty vehicles are M1, N1. Art. 2(31), (37): high-power above 22 kW,
  normal power at most 22 kW. Art. 2(48): devices of at most 3,7 kW not primarily for recharging
  are not recharging points.
* Art. 3(1): at the end of each year from 2024, at least 1,3 kW of publicly accessible power per
  registered light-duty battery electric vehicle and 0,80 kW per plug-in hybrid, cumulatively.
  Art. 3(2): a reasoned request for lower requirements once battery electric vehicles reach at
  least 15 % of the light-duty fleet; Art. 3(3): Commission decision within six months.
* Art. 3(4)(a): TEN-T core network, each direction, at most 60 km between pools: by
  31 December 2025 at least 400 kW with one point of at least 150 kW; by 31 December 2027 at least
  600 kW with two such points. Art. 3(4)(b): comprehensive network, at most 60 km: by
  31 December 2027 on at least 50 % of its length 300 kW with one 150 kW point; by
  31 December 2030 the whole network at that level; by 31 December 2035 600 kW with two 150 kW
  points. Art. 3(5): the share counts sections between two compliant pools, excluding sections
  longer than 60 km.
* Art. 3(6): a single pool for both directions (accessible, signposted, requirements met for both
  directions). Art. 3(7): fewer than 8 500 light-duty vehicles a day and no socio-economic
  justification: a pool may serve both directions with the single-direction requirements.
  Art. 3(8): same traffic condition, total power reduced by up to 50 % for a one-direction pool.
  Art. 3(9): fewer than 3 000 light-duty vehicles a day, up to 100 km if signposted. Art. 3(10):
  use of paragraph 7 deems the maximum distance complied with. Art. 3(11): cross-border sections.
* Art. 4(1)(a): by 31 December 2025, 15 % of the length of the TEN-T road network, pools of
  1 400 kW with one 350 kW point. Art. 4(1)(b): by 31 December 2027, 50 % of the length; core
  pools 2 800 kW with two 350 kW points, comprehensive pools 1 400 kW with one. Art. 4(1)(c): by
  31 December 2030, core network, at most 60 km, 3 600 kW with two 350 kW points. Art. 4(1)(d):
  by 31 December 2030, comprehensive network, at most 100 km, 1 500 kW with one 350 kW point.
  Art. 4(1)(e), (f): at least two (end 2027) and four (end 2030) stations of at least 100 kW in
  each safe and secure parking area. Art. 4(1)(g), (h): at least 900 kW (end 2025) and 1 800 kW
  (end 2030) in each urban node, from stations of at least 150 kW each. Art. 4(2): sections
  longer than 120 km are not counted. Art. 4(3) to (5): as Art. 3(6) to (8) with 2 000 heavy-duty
  vehicles a day. Art. 4(6), (7): up to 100 km on the core network below 800 heavy-duty vehicles a
  day. Art. 4(8): Cyprus, decision within six months, authorisation for at most four years.
  Art. 4(9): cross-border maximum distances by 31 December 2030.
* Art. 5(1): ad hoc recharging; points deployed from 13 April 2024 accept a card reader, a
  contactless device or, below 50 kW, an internet-based device such as a QR code; from
  1 January 2027 every point of at least 50 kW along the TEN-T road network or in a safe and
  secure parking area, old or new, has a card reader or a contactless device; free points are
  exempt. Art. 5(2): opt-out from automatic authentication. Art. 5(3), (5): reasonable,
  transparent, non-discriminatory prices; no extra charge for cross-border e-roaming. Art. 5(4):
  from 50 kW (points deployed from 13 April 2024) the ad hoc price is per kWh, plus an optional
  occupancy fee per minute; below 50 kW the components are shown in the order kWh, minute,
  session, other. Art. 5(7): digitally connected by 14 October 2024; Art. 5(8): smart recharging
  if built after 13 April 2024 or renovated after 14 October 2024; Art. 5(10): fixed cable on DC
  points by 14 April 2025.
* Art. 6(1): by 31 December 2030, hydrogen stations of at least 1 tonne a day with a 700 bar
  dispenser at most 200 km apart along the TEN-T core network, and at least one per urban node.
  Art. 6(3): designed for light-duty and heavy-duty vehicles. Art. 6(4): capacity reduced by up to
  50 % below 2 000 heavy-duty vehicles a day. Art. 6(5): outermost regions and small systems.
* Art. 7(1): ad hoc hydrogen refuelling by card reader or contactless device, from deployment for
  points deployed after 13 April 2024 and from 14 October 2024 for earlier points. Art. 7(3):
  price per kg shown.
* Art. 8: liquefied methane for heavy-duty vehicles on the core network until 31 December 2024.
* Art. 9(1): by 31 December 2029, ports with more than 100 (container), 40 (ro-ro passenger and
  high-speed craft) or 25 (other passenger) yearly calls on average over three years by ships
  above 5 000 GT serve at least 90 % of those calls. Art. 9(2): excluded calls. Art. 9(3):
  islands and outermost regions not connected to the mainland grid.
* Art. 10: one shore-side installation in core inland ports by 31 December 2024 and
  comprehensive inland ports by 31 December 2029. Art. 11: liquefied methane in designated core
  maritime ports by 31 December 2024.
* Art. 12(1): electricity to stationary aircraft at contact stands by 31 December 2024 and remote
  stands by 31 December 2029, for stands used for commercial air transport. Art. 12(2): remote
  stand exemption below 10 000 commercial flight movements a year on average over three years.
  Art. 12(3): de-icing, military and light general aviation stands (below 5,7 t) excluded.
  Art. 12(4): non-fossil electricity from 1 January 2030.
* Art. 14(1), (11): draft framework by 31 December 2024, final by 31 December 2025; Art. 14(9):
  recommendations within six months. Art. 15(1): progress reports by 31 December 2027 and every
  two years; Art. 15(3), (4): assessments by 30 June 2024 and every three years. Art. 16:
  guidance by 14 October 2024. Art. 17(1): Commission report by 31 December 2026; Art. 17(3):
  six months; Art. 17(5): one year. Art. 18(1): yearly report by 31 March from 2025 on the
  situation at 31 December of the previous year; Art. 18(2): three months for corrective measures.
* Art. 19(4): compatibility labelling for fuels reaching 1 % of sales in more than one Member
  State; Art. 19(5): labelling at all points within 24 months of the implementing act.
* Art. 20(1), (2): IDRO and data by 14 April 2025, with the data types of Art. 20(2)(a) to (g);
  Art. 20(4): national access points by 31 December 2024; Art. 20(5): common European access
  point by 31 December 2026.
* Art. 22(2): delegation for five years from 13 April 2024, report nine months and opposition
  three months before the end; Art. 22(6): objection within two months, extended by three.
* Art. 24(1): heavy-duty report by 31 December 2024; Art. 24(2): review by 31 December 2026 and
  every five years. Art. 25(1): Directive 2014/94 repealed from 13 April 2024. Art. 26: entry into
  force on the twentieth day following publication (12 October 2023), application from
  13 April 2024.

## Assumptions

1. Art. 3(6)(c) and Art. 4(3)(c): a single pool serving both directions must meet the
   single-direction requirements "for both directions"; read as twice the total power and twice
   the number of high-power points (`PoolReq.bothDirections`). Art. 3(7) and Art. 4(4) then
   allow the single-direction values.
2. Art. 3(8), Art. 4(5), Art. 6(4): "reduce by up to 50 %": the reduced minimum is the base value
   less half of it, rounded so that the minimum is at least half (`n - n / 2`).
3. Distance-based targets: on each route (one direction of travel), the start and the end of the
   route are counted as ends of sections, so a route longer than the maximum distance needs at
   least one compliant pool. Pools of a neighbouring Member State may be listed on the route
   (Arts. 3(11), 4(9), 6(2)).
4. Share-based targets (Art. 3(4)(b)(i), Art. 4(1)(a), (b)): sections between consecutive
   compliant pools, ignoring the route ends, as Arts. 3(5) and 4(2) say.
5. The power output of a pool (Art. 2(44)) is an input; it may be below the sum of its points.
6. Art. 4(1)(g), (h): only stations of at least 150 kW count towards the aggregated output.
7. Art. 5(4): for points of at least 50 kW deployed from 13 April 2024 the ad hoc price has only a
   per-kWh component and possibly a per-minute occupancy fee.
8. Art. 7(1): a hydrogen point deployed on 13 April 2024 itself (neither "after" nor "before") is
   treated as deployed after it.
9. Art. 9(1): "averaged over the last three years is above N" is read on the exact average, i.e.
   the three-year total is above 3N; Art. 12(2) likewise (total below 30 000). The calls an
   installation is equipped to serve are an input.
10. Art. 3(10) refers to paragraph 7 (both directions), not paragraph 9 (longer distance),
   unlike Art. 4(7), which refers to Art. 4(6); modelled literally.
-/

namespace EuLaw.Transport.AFIR

open EuLaw.Time

/-! ## Dates (Arts. 25 and 26) -/

/-- Art. 26: publication in OJ L 234 of 22 September 2023. -/
def published : Date := ⟨2023, 9, 22⟩

/-- Art. 26, first paragraph: entry into force on 12 October 2023. -/
def entryIntoForce : Date := ⟨2023, 10, 12⟩

/-- Art. 26, first paragraph: the twentieth day following publication is 12 October 2023. -/
theorem entryIntoForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForce := by
  decide

/-- Art. 26, second paragraph: the Regulation applies from 13 April 2024; Art. 25(1): Directive
2014/94/EU and Delegated Regulations 2019/1745 and 2021/1444 are repealed from that date. -/
def applicationDate : Date := ⟨2024, 4, 13⟩

/-- Art. 26: entry into force precedes application. -/
theorem entryIntoForce_lt_application : entryIntoForce < applicationDate := by decide

/-- Helper for Arts. 3 to 12: 31 December of a year, the usual target date ("by 31 December"). -/
def endOf (y : Nat) : Date := ⟨y, 12, 31⟩

/-- Helper for Arts. 3 to 5: kilowatts expressed in watts. -/
def kW (n : Nat) : Nat := n * 1000

/-! ## Definitions (Art. 2) -/

/-- Art. 2(3): the kind of infrastructure, for the distance from the nearest TEN-T exit. -/
inductive Station where
  /-- Art. 2(3)(a): electric recharging station. -/
  | recharging
  /-- Art. 2(3)(b): hydrogen refuelling station. -/
  | hydrogen
  deriving DecidableEq, Repr

/-- Art. 2(3): maximum driving distance, in metres, from the nearest exit of a TEN-T road. -/
def Station.maxExitDistanceM : Station → Nat
  | .recharging => 3000
  | .hydrogen => 10000

/-- Art. 2(3): located along the TEN-T road network. -/
def alongTenT (s : Station) (onNetwork : Bool) (distanceFromExitM : Nat) : Bool :=
  onNetwork || distanceFromExitM ≤ s.maxExitDistanceM

/-- Art. 2(30), (33): vehicle categories of Art. 4(1) of Regulation 2018/858. -/
inductive Category where
  | M1 | N1 | M2 | M3 | N2 | N3
  /-- Any other category (L, O, T ...). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(33): light-duty vehicle (M1 or N1). -/
def Category.isLightDuty : Category → Bool
  | .M1 | .N1 => true
  | _ => false

/-- Art. 2(30): heavy-duty vehicle (M2, M3, N2 or N3). -/
def Category.isHeavyDuty : Category → Bool
  | .M2 | .M3 | .N2 | .N3 => true
  | _ => false

/-- Art. 2(30), (33): no vehicle is both light-duty and heavy-duty. -/
theorem light_heavy_exclusive (c : Category) : !(c.isLightDuty && c.isHeavyDuty) := by
  cases c <;> rfl

/-- Art. 2(31): high-power recharging point, more than 22 kW. -/
def isHighPower (powerW : Nat) : Bool := powerW > kW 22

/-- Art. 2(31), (37): a point is either high-power or normal power (at most 22 kW). -/
theorem highPower_or_normal (powerW : Nat) : isHighPower powerW = !(decide (powerW ≤ kW 22)) := by
  unfold isHighPower
  by_cases h : powerW ≤ kW 22 <;> simp [h] <;> omega

/-- Art. 2(48): an interface is a recharging point unless it is a device of at most 3,7 kW whose
primary purpose is not the recharging of electric vehicles. -/
def isRechargingPoint (powerW : Nat) (primaryPurposeRecharging : Bool) : Bool :=
  primaryPurposeRecharging || powerW > 3700

/-! ## Fleet-based target (Art. 3(1) to (3)) -/

/-- Art. 3(1)(a): 1,3 kW per light-duty battery electric vehicle, in watts. -/
def perBevW : Nat := 1300

/-- Art. 3(1)(b): 0,80 kW per light-duty plug-in hybrid vehicle, in watts. -/
def perPhevW : Nat := 800

/-- Art. 3(1): total publicly accessible power required for the registered fleet, in watts. -/
def fleetTargetW (bev phev : Nat) : Nat := perBevW * bev + perPhevW * phev

/-- Art. 3(1): the targets apply at the end of each year starting from 2024. -/
def fleetTargetApplies (year : Nat) : Bool := 2024 ≤ year

/-- Art. 3(1): the fleet-based target is met at the end of `year`. -/
def fleetTargetMet (year bev phev publicW : Nat) : Bool :=
  !fleetTargetApplies year || fleetTargetW bev phev ≤ publicW

/-- Art. 3(1): more registered vehicles never lower the target. -/
theorem fleetTargetW_mono {b₁ b₂ p₁ p₂ : Nat} (hb : b₁ ≤ b₂) (hp : p₁ ≤ p₂) :
    fleetTargetW b₁ p₁ ≤ fleetTargetW b₂ p₂ := by
  unfold fleetTargetW perBevW perPhevW
  omega

/-- Art. 3(1): adding power never breaks compliance. -/
theorem fleetTargetMet_mono_power {y b p w₁ w₂ : Nat} (hw : w₁ ≤ w₂)
    (h : fleetTargetMet y b p w₁ = true) : fleetTargetMet y b p w₂ = true := by
  unfold fleetTargetMet at *
  by_cases ha : fleetTargetApplies y = true
  · simp only [ha, Bool.not_true, Bool.false_or, decide_eq_true_eq] at h ⊢
    omega
  · simp [ha]

/-- Art. 3(2): a reasoned request for lower requirements is admissible once light-duty battery
electric vehicles are at least 15 % of the light-duty fleet and adverse effects are shown. -/
def reductionRequestAdmissible (bev totalLightDuty : Nat) (adverseEffects : Bool) : Bool :=
  0 < totalLightDuty && 15 * totalLightDuty ≤ 100 * bev && adverseEffects

/-- Art. 3(3) and Art. 4(8), second subparagraph: Commission decision within six months of
receipt of the reasoned request. -/
def commissionDecisionBy (receipt : Date) : Date := receipt.addMonths 6

/-! ## Pools and their requirements (Arts. 3(4) and 4(1)) -/

/-- Arts. 3(4) and 4(1): requirement for each recharging pool: total power output, number of
points of at least a given individual power output. -/
structure PoolReq where
  /-- Minimum total power output of the pool, in watts. -/
  totalW : Nat
  /-- Minimum number of points with the individual power output below. -/
  highPoints : Nat
  /-- Individual power output of those points, in watts. -/
  highPointW : Nat
  deriving DecidableEq, Repr

/-- Art. 2(51), (44): a recharging pool with its power output and the power output of each
point. -/
structure Pool where
  /-- Art. 2(44): power output of the pool, in watts. -/
  totalW : Nat
  /-- Individual power output of each recharging point, in watts. -/
  pointsW : List Nat
  deriving DecidableEq, Repr

/-- Helper for Arts. 3(4), 4(1) and 19(4): number of values at least `w`. -/
def countAtLeast (w : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if w ≤ x then 1 else 0) + countAtLeast w xs

/-- Helper for Art. 4(1)(g), (h): sum of the values at least `w`. -/
def sumAtLeast (w : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if w ≤ x then x else 0) + sumAtLeast w xs

/-- Arts. 3(4) and 4(1): the pool meets the requirement. -/
def Pool.meets (p : Pool) (r : PoolReq) : Bool :=
  r.totalW ≤ p.totalW && r.highPoints ≤ countAtLeast r.highPointW p.pointsW

/-- Arts. 3(4) and 4(1): `r` is no stricter than `s` on every element. -/
def PoolReq.weaker (r s : PoolReq) : Prop :=
  r.totalW ≤ s.totalW ∧ r.highPoints ≤ s.highPoints ∧ r.highPointW ≤ s.highPointW

/-- Helper for Arts. 3(4) and 4(1): a lower threshold counts at least as many points. -/
theorem countAtLeast_anti {w v : Nat} (h : w ≤ v) (l : List Nat) :
    countAtLeast v l ≤ countAtLeast w l := by
  induction l with
  | nil => simp [countAtLeast]
  | cons x xs ih =>
    simp only [countAtLeast]
    split <;> split <;> omega

/-- Arts. 3(4) and 4(1): a pool meeting a requirement meets every weaker one. -/
theorem meets_of_weaker {p : Pool} {r s : PoolReq} (hw : r.weaker s) (h : p.meets s = true) :
    p.meets r = true := by
  obtain ⟨h1, h2, h3⟩ := hw
  have h4 := countAtLeast_anti h3 p.pointsW
  simp only [Pool.meets, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨h5, h6⟩ := h
  exact ⟨by omega, by omega⟩

/-- Art. 3(4): requirement for light-duty pools: total power and points of at least 150 kW. -/
def ldvReq (totalKW highPoints : Nat) : PoolReq := ⟨kW totalKW, highPoints, kW 150⟩

/-- Art. 4(1)(a) to (d): requirement for heavy-duty pools: total power and points of at least
350 kW. -/
def hdvReq (totalKW highPoints : Nat) : PoolReq := ⟨kW totalKW, highPoints, kW 350⟩

/-- Art. 3(4)(a): the 2027 core requirement is stricter than the 2025 one. -/
theorem ldv_core_2027_stricter : (ldvReq 400 1).weaker (ldvReq 600 2) := by
  unfold PoolReq.weaker; decide

/-- Art. 3(4)(b): the 2035 comprehensive requirement is stricter than the 2030 one. -/
theorem ldv_comprehensive_2035_stricter : (ldvReq 300 1).weaker (ldvReq 600 2) := by
  unfold PoolReq.weaker; decide

/-- Art. 4(1)(b)(i), (c): the 2030 core requirement is stricter than the 2027 one. -/
theorem hdv_core_2030_stricter : (hdvReq 2800 2).weaker (hdvReq 3600 2) := by
  unfold PoolReq.weaker; decide

/-- Art. 4(1)(b)(ii), (d): the 2030 comprehensive requirement is stricter than the 2027 one. -/
theorem hdv_comprehensive_2030_stricter : (hdvReq 1400 1).weaker (hdvReq 1500 1) := by
  unfold PoolReq.weaker; decide

/-! ## Network targets (Arts. 3(4), (5) and 4(1)(a) to (d), (2)) -/

/-- Arts. 2(67), (68): the TEN-T core and comprehensive networks. -/
inductive Network where
  | core
  | comprehensive
  deriving DecidableEq, Repr

/-- Arts. 3(4) and 4(1)(a) to (d): a network target. -/
structure Target where
  /-- The date by which the target is met. -/
  deadline : Date
  /-- The network concerned; `none` is the whole TEN-T road network (Art. 4(1)(a), (b)). -/
  scope : Option Network
  /-- Share of the length to be covered, in basis points; 10 000 is a distance-based target. -/
  shareBp : Nat
  /-- Maximum distance between pools, or for a share target the longest section counted
  (Arts. 3(5)(b) and 4(2)(b)), in km. -/
  maxGapKm : Nat
  /-- Requirement for each pool, by the network on which it lies. -/
  req : Network → PoolReq

/-- Art. 3(4)(a)(i): core network by 31 December 2025, 400 kW, one point of 150 kW, 60 km. -/
def ldvCore2025 : Target := ⟨endOf 2025, some .core, 10000, 60, fun _ => ldvReq 400 1⟩

/-- Art. 3(4)(a)(ii): core network by 31 December 2027, 600 kW, two points of 150 kW, 60 km. -/
def ldvCore2027 : Target := ⟨endOf 2027, some .core, 10000, 60, fun _ => ldvReq 600 2⟩

/-- Art. 3(4)(b)(i), 3(5): 50 % of the comprehensive network by 31 December 2027, 300 kW, one
point of 150 kW; sections over 60 km not counted. -/
def ldvComp2027 : Target := ⟨endOf 2027, some .comprehensive, 5000, 60, fun _ => ldvReq 300 1⟩

/-- Art. 3(4)(b)(ii): comprehensive network by 31 December 2030, 300 kW, one point of 150 kW. -/
def ldvComp2030 : Target := ⟨endOf 2030, some .comprehensive, 10000, 60, fun _ => ldvReq 300 1⟩

/-- Art. 3(4)(b)(iii): comprehensive network by 31 December 2035, 600 kW, two points of
150 kW. -/
def ldvComp2035 : Target := ⟨endOf 2035, some .comprehensive, 10000, 60, fun _ => ldvReq 600 2⟩

/-- Art. 3(4): targets for light-duty recharging pools. -/
def ldvTargets : List Target := [ldvCore2025, ldvCore2027, ldvComp2027, ldvComp2030, ldvComp2035]

/-- Art. 4(1)(a), 4(2): 15 % of the TEN-T road network by 31 December 2025, 1 400 kW, one point
of 350 kW; sections over 120 km not counted. -/
def hdv2025 : Target := ⟨endOf 2025, none, 1500, 120, fun _ => hdvReq 1400 1⟩

/-- Art. 4(1)(b), 4(2): 50 % of the TEN-T road network by 31 December 2027; core pools 2 800 kW
with two points of 350 kW, comprehensive pools 1 400 kW with one. -/
def hdv2027 : Target := ⟨endOf 2027, none, 5000, 120, fun
  | .core => hdvReq 2800 2
  | .comprehensive => hdvReq 1400 1⟩

/-- Art. 4(1)(c): core network by 31 December 2030, 3 600 kW, two points of 350 kW, 60 km. -/
def hdvCore2030 : Target := ⟨endOf 2030, some .core, 10000, 60, fun _ => hdvReq 3600 2⟩

/-- Art. 4(1)(d): comprehensive network by 31 December 2030, 1 500 kW, one point of 350 kW,
100 km. -/
def hdvComp2030 : Target := ⟨endOf 2030, some .comprehensive, 10000, 100, fun _ => hdvReq 1500 1⟩

/-- Art. 4(1)(a) to (d) and Art. 4(2): targets for heavy-duty recharging pools. -/
def hdvTargets : List Target := [hdv2025, hdv2027, hdvCore2030, hdvComp2030]

/-- Arts. 3(4) and 4(1): the targets whose date has been reached on `d`. -/
def dueTargets (ts : List Target) (d : Date) : List Target := ts.filter (fun t => t.deadline ≤ d)

/-- Arts. 3(4) and 4(1): a recharging pool at a kilometre point of a route, in one direction of
travel, on a given network. -/
structure SitedPool where
  /-- Kilometre point along the route. -/
  km : Nat
  /-- Network on which the pool lies. -/
  network : Network
  /-- The pool. -/
  pool : Pool

/-- Arts. 3(4) and 4(1): a route in one direction of travel, its pools sorted by kilometre
point. -/
structure Route where
  /-- Length of the route, in km. -/
  lengthKm : Nat
  /-- Pools along the route, by increasing kilometre point. -/
  pools : List SitedPool

/-- Arts. 3(4) and 4(1): the pool counts for the target (right network, requirement met). -/
def Target.counts (t : Target) (sp : SitedPool) : Bool :=
  (match t.scope with
   | none => true
   | some n => sp.network == n) && sp.pool.meets (t.req sp.network)

/-- Arts. 3(5)(b) and 4(2)(b): kilometre points of the pools counting for the target. -/
def compliantKms (t : Target) (ps : List SitedPool) : List Nat :=
  (ps.filter t.counts).map SitedPool.km

/-- Arts. 3(4), 4(1) and 6(1): all consecutive distances are at most `m` km. -/
def gapsOk (m : Nat) : List Nat → Bool
  | a :: b :: rest => b - a ≤ m && gapsOk m (b :: rest)
  | _ => true

/-- Arts. 3(5)(b) and 4(2)(b): cumulated length of the sections between consecutive pools,
excluding sections longer than `cap` km. -/
def coveredLength (cap : Nat) : List Nat → Nat
  | a :: b :: rest => (if b - a ≤ cap then b - a else 0) + coveredLength cap (b :: rest)
  | _ => 0

/-- Helper for Arts. 3(5) and 4(2): sum of a list. -/
def sumList : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumList xs

/-- Arts. 3(4) and 4(1)(c), (d): on a route, the distance-based target is met (Assumption 3). -/
def Target.distanceMetOn (t : Target) (r : Route) : Bool :=
  gapsOk t.maxGapKm (0 :: compliantKms t r.pools ++ [r.lengthKm])

/-- Arts. 3(4)(b)(i), 3(5), 4(1)(a), (b) and 4(2): the share of the network length covered,
over all routes, reaches the target share. -/
def Target.shareMetOn (t : Target) (rs : List Route) : Bool :=
  t.shareBp * sumList (rs.map Route.lengthKm)
    ≤ 10000 * sumList (rs.map (fun r => coveredLength t.maxGapKm (compliantKms t r.pools)))

/-- Arts. 3(4) and 4(1): the target is met on the network made of the routes `rs`. -/
def Target.met (t : Target) (rs : List Route) : Bool :=
  if 10000 ≤ t.shareBp then rs.all t.distanceMetOn else t.shareMetOn rs

/-- Arts. 3(4) and 4(1): on date `d`, all due targets of the list are met. -/
def targetsMet (ts : List Target) (d : Date) (rs : List Route) : Bool :=
  (dueTargets ts d).all (fun t => t.met rs)

/-- Arts. 3(4) and 4(1): a distance-based target on a route longer than the maximum distance
needs at least one compliant pool. -/
theorem distance_needs_pool (t : Target) (r : Route) (hl : t.maxGapKm < r.lengthKm)
    (h : t.distanceMetOn r = true) : compliantKms t r.pools ≠ [] := by
  intro he
  unfold Target.distanceMetOn at h
  rw [he] at h
  simp [gapsOk] at h
  omega

/-- Arts. 3(5)(b) and 4(2)(b): a longer cap never shortens the covered length. -/
theorem coveredLength_mono {c₁ c₂ : Nat} (h : c₁ ≤ c₂) :
    ∀ l : List Nat, coveredLength c₁ l ≤ coveredLength c₂ l
  | [] => by simp [coveredLength]
  | [_] => by simp [coveredLength]
  | a :: b :: rest => by
    have ih := coveredLength_mono h (b :: rest)
    simp only [coveredLength]
    split <;> split <;> omega

/-- Arts. 3(9) and 4(6): a longer maximum distance is easier to meet. -/
theorem gapsOk_mono {m₁ m₂ : Nat} (h : m₁ ≤ m₂) :
    ∀ l : List Nat, gapsOk m₁ l = true → gapsOk m₂ l = true
  | [] => by simp [gapsOk]
  | [_] => by simp [gapsOk]
  | a :: b :: rest => by
    intro hl
    have ih := gapsOk_mono h (b :: rest)
    simp only [gapsOk, Bool.and_eq_true, decide_eq_true_eq] at hl ⊢
    exact ⟨by omega, ih hl.2⟩

/-- Art. 3(4): on 1 January 2028 three light-duty targets are due (both core targets and the
50 % comprehensive target). -/
theorem ldv_due_2028 : (dueTargets ldvTargets ⟨2028, 1, 1⟩).length = 3 := by decide

/-- Art. 4(1): on 1 January 2031 all four heavy-duty network targets are due. -/
theorem hdv_due_2031 : (dueTargets hdvTargets ⟨2031, 1, 1⟩).length = 4 := by decide

/-- Art. 3(4)(a): counterexample, a pool meeting the 2025 core requirement (400 kW, one 150 kW
point) need not meet the 2027 one. -/
theorem ldv_2025_pool_not_2027 :
    (⟨kW 400, [kW 150, kW 50, kW 50]⟩ : Pool).meets (ldvReq 400 1) = true ∧
      (⟨kW 400, [kW 150, kW 50, kW 50]⟩ : Pool).meets (ldvReq 600 2) = false := by
  decide

/-- Art. 3(4)(a)(ii): non-vacuity, a 150 km core route with two 600 kW pools at km 50 and 100
meets the 2027 core target. -/
theorem ldvCore2027_witness :
    ldvCore2027.met [⟨150, [⟨50, .core, ⟨kW 600, [kW 300, kW 150]⟩⟩,
      ⟨100, .core, ⟨kW 600, [kW 300, kW 150]⟩⟩]⟩] = true := by
  decide

/-! ## Derogations (Arts. 3(6) to (10) and 4(3) to (8)) -/

/-- Arts. 3 and 4: light-duty or heavy-duty pools. -/
inductive Vehicles where
  | light
  | heavy
  deriving DecidableEq, Repr

/-- Arts. 3(7), (8) and 4(4), (5): traffic threshold (annual average daily traffic of the
vehicles concerned). -/
def Vehicles.lowTrafficThreshold : Vehicles → Nat
  | .light => 8500
  | .heavy => 2000

/-- Arts. 3(6) to (8) and 4(3) to (5): the site of a pool. -/
structure Site where
  /-- Light-duty or heavy-duty pool. -/
  vehicles : Vehicles
  /-- Annual average daily traffic of the vehicles concerned. -/
  aadt : Nat
  /-- The deployment is justified in socio-economic cost-benefit terms. -/
  costBenefitJustified : Bool
  /-- Easily accessible from both directions of travel. -/
  accessibleBothWays : Bool
  /-- Adequately signposted. -/
  signposted : Bool

/-- Arts. 3(7), (8) and 4(4), (5): low traffic and no socio-economic justification. -/
def Site.lowTraffic (s : Site) : Bool :=
  s.aadt < s.vehicles.lowTrafficThreshold && !s.costBenefitJustified

/-- Arts. 3(6) to (8) and 4(3) to (5): how a pool is deployed. -/
inductive PoolMode where
  /-- Arts. 3(4), 4(1): one direction of travel. -/
  | oneDirection
  /-- Arts. 3(6), 4(3): one pool for both directions. -/
  | sharedBothDirections
  /-- Arts. 3(7), 4(4): one pool for both directions on a low-traffic road. -/
  | sharedLowTraffic
  /-- Arts. 3(8), 4(5): one direction, reduced total power. -/
  | reducedPower
  deriving DecidableEq, Repr

/-- Art. 3(6)(c), Art. 4(3)(c): single-direction requirements met for both directions
(Assumption 1). -/
def PoolReq.bothDirections (r : PoolReq) : PoolReq :=
  { r with totalW := 2 * r.totalW, highPoints := 2 * r.highPoints }

/-- Arts. 3(8), 4(5): total power output reduced by up to 50 % (Assumption 2). -/
def PoolReq.halvedPower (r : PoolReq) : PoolReq := { r with totalW := r.totalW - r.totalW / 2 }

/-- Arts. 3(6) to (8) and 4(3) to (5): the mode is allowed at the site. -/
def PoolMode.allowed (s : Site) : PoolMode → Bool
  | .oneDirection => true
  | .sharedBothDirections => s.accessibleBothWays && s.signposted
  | .sharedLowTraffic => s.lowTraffic && s.accessibleBothWays && s.signposted
  | .reducedPower => s.lowTraffic

/-- Arts. 3(6) to (8) and 4(3) to (5): the requirement the pool must meet in that mode. -/
def PoolMode.requirement (r : PoolReq) : PoolMode → PoolReq
  | .oneDirection => r
  | .sharedBothDirections => r.bothDirections
  | .sharedLowTraffic => r
  | .reducedPower => r.halvedPower

/-- Arts. 3(6), (7) and 4(3), (4): the low-traffic derogation is no stricter than the general
shared-pool rule. -/
theorem lowTraffic_weaker (r : PoolReq) :
    (PoolMode.sharedLowTraffic.requirement r).weaker (PoolMode.sharedBothDirections.requirement r) := by
  simp only [PoolMode.requirement, PoolReq.weaker, PoolReq.bothDirections]
  omega

/-- Arts. 3(8) and 4(5): the reduced requirement is weaker than the base one but at least half of
it. -/
theorem halvedPower_bounds (r : PoolReq) :
    (PoolMode.reducedPower.requirement r).weaker r ∧
      r.totalW ≤ 2 * (PoolMode.reducedPower.requirement r).totalW := by
  simp only [PoolMode.requirement, PoolReq.weaker, PoolReq.halvedPower]
  omega

/-- Arts. 3(7) and 4(4): a low-traffic shared pool also qualifies under the general shared-pool
conditions of access and signposting. -/
theorem sharedLowTraffic_allowed_imp (s : Site) (h : PoolMode.sharedLowTraffic.allowed s = true) :
    PoolMode.sharedBothDirections.allowed s = true := by
  simp only [PoolMode.allowed, Bool.and_eq_true] at h ⊢
  exact ⟨h.1.2, h.2⟩

/-- Art. 3(9): maximum distance between light-duty pools: 100 km below 3 000 light-duty vehicles
a day if signposted, otherwise 60 km. -/
def ldvMaxGapKm (aadt : Nat) (signposted : Bool) : Nat :=
  if aadt < 3000 && signposted then 100 else 60

/-- Art. 4(1)(c), 4(6): maximum distance between heavy-duty pools on the core network: 100 km
below 800 heavy-duty vehicles a day if signposted, otherwise 60 km. -/
def hdvCoreMaxGapKm (aadt : Nat) (signposted : Bool) : Nat :=
  if aadt < 800 && signposted then 100 else 60

/-- Art. 3(10), Art. 4(7): once the Member State has notified the use of the derogation (Art. 3(7)
for light-duty pools, Art. 4(6) for heavy-duty pools), the maximum distance is deemed complied
with (Assumption 10). -/
def distanceDeemedMet (derogationNotified distanceMet : Bool) : Bool :=
  derogationNotified || distanceMet

/-- Art. 4(8): authorisation granted to Cyprus is valid for at most four years. -/
def cyprusAuthorisationUntil (granted : Date) : Date := granted.addMonths 48

/-- Art. 4(8): maximum distance Cyprus may request on the core network. -/
def cyprusMaxGapKm : Nat := 100

/-- Art. 4(9): cross-border maximum distances of Art. 4(1)(c), (d) apply by 31 December 2030. -/
def hdvCrossBorderBy : Date := endOf 2030

/-! ## Safe and secure parking areas and urban nodes (Art. 4(1)(e) to (h)) -/

/-- Art. 4(1)(e), (f): number of heavy-duty stations of at least 100 kW required in each safe and
secure parking area on date `d`. -/
def sspaStationsRequired (d : Date) : Nat :=
  if (endOf 2030).toDays ≤ d.toDays then 4
  else if (endOf 2027).toDays ≤ d.toDays then 2
  else 0

/-- Art. 4(1)(e), (f): the parking area complies, given the power of each station. -/
def sspaOk (d : Date) (stationsW : List Nat) : Bool :=
  sspaStationsRequired d ≤ countAtLeast (kW 100) stationsW

/-- Art. 4(1)(g), (h): aggregated heavy-duty power required in each urban node on date `d`. -/
def urbanNodeHdvRequiredW (d : Date) : Nat :=
  if (endOf 2030).toDays ≤ d.toDays then kW 1800
  else if (endOf 2025).toDays ≤ d.toDays then kW 900
  else 0

/-- Art. 4(1)(g), (h): the urban node complies, counting stations of at least 150 kW
(Assumption 6). -/
def urbanNodeHdvOk (d : Date) (stationsW : List Nat) : Bool :=
  urbanNodeHdvRequiredW d ≤ sumAtLeast (kW 150) stationsW

/-- Art. 4(1)(e), (f): the requirement only grows over time. -/
theorem sspaStationsRequired_mono {a b : Date} (h : a ≤ b) :
    sspaStationsRequired a ≤ sspaStationsRequired b := by
  have h' : a.toDays ≤ b.toDays := h
  unfold sspaStationsRequired
  split <;> split <;> (try split) <;> (try split) <;> omega

/-- Art. 4(1)(g), (h): the requirement only grows over time. -/
theorem urbanNodeHdvRequiredW_mono {a b : Date} (h : a ≤ b) :
    urbanNodeHdvRequiredW a ≤ urbanNodeHdvRequiredW b := by
  have h' : a.toDays ≤ b.toDays := h
  unfold urbanNodeHdvRequiredW kW
  split <;> split <;> (try split) <;> (try split) <;> omega

/-! ## Recharging points: payment, prices, technical duties (Art. 5) -/

/-- Art. 5(1), second subparagraph: payment means available at a point. -/
structure Payment where
  /-- Art. 5(1)(a): payment card reader. -/
  cardReader : Bool
  /-- Art. 5(1)(b): contactless device able to read payment cards. -/
  contactless : Bool
  /-- Art. 5(1)(c): internet-based device such as a QR code. -/
  internetQr : Bool
  deriving DecidableEq, Repr

/-- Art. 5: a publicly accessible recharging point. -/
structure RechargingPoint where
  /-- Power output, in watts. -/
  powerW : Nat
  /-- Date of deployment. -/
  deployed : Date
  /-- Art. 2(3)(a): along the TEN-T road network. -/
  alongTenT : Bool
  /-- Art. 2(63): in a safe and secure parking area. -/
  onSafeParking : Bool
  /-- Art. 5(1), fifth subparagraph: the recharging service is paid. -/
  requiresPayment : Bool
  /-- Art. 5(1): the payment means available. -/
  payment : Payment
  /-- Art. 5(10): direct current point. -/
  dc : Bool
  /-- Art. 5(10): fixed recharging cable installed. -/
  fixedCable : Bool
  /-- Art. 2(17), 5(7): digitally connected. -/
  digitallyConnected : Bool
  /-- Art. 2(65), 5(8): capable of smart recharging. -/
  smart : Bool
  /-- Art. 5(8): date of renovation, if any. -/
  renovated : Option Date
  deriving DecidableEq, Repr

/-- Art. 5(1), third subparagraph: from 1 January 2027 the card or contactless rule extends to
existing points of at least 50 kW on the TEN-T road network or in a safe and secure parking
area. -/
def tenTPaymentDate : Date := ⟨2027, 1, 1⟩

/-- Art. 5(1): card reader or contactless device. -/
def Payment.cardOrContactless (p : Payment) : Bool := p.cardReader || p.contactless

/-- Art. 5(1): the ad hoc payment rules are complied with on date `d`. -/
def adHocPaymentOk (d : Date) (p : RechargingPoint) : Bool :=
  !p.requiresPayment ||
    ((!decide (applicationDate ≤ p.deployed) || p.payment.cardOrContactless ||
        (decide (p.powerW < kW 50) && p.payment.internetQr)) &&
      (!(decide (tenTPaymentDate ≤ d) && decide (kW 50 ≤ p.powerW) &&
          (p.alongTenT || p.onSafeParking)) || p.payment.cardOrContactless))

/-- Art. 5(1), fifth subparagraph: free points are outside the payment rules. -/
theorem free_point_ok (d : Date) (p : RechargingPoint) (h : p.requiresPayment = false) :
    adHocPaymentOk d p = true := by
  simp [adHocPaymentOk, h]

/-- Art. 5(1): a card reader or contactless device always satisfies the payment rules. -/
theorem card_always_ok (d : Date) (p : RechargingPoint) (h : p.payment.cardOrContactless = true) :
    adHocPaymentOk d p = true := by
  simp [adHocPaymentOk, h]

/-- Art. 5(4): price components of an ad hoc price, in the order of the third subparagraph. -/
inductive PriceComponent where
  | perKWh
  | perMinute
  | perSession
  | other
  deriving DecidableEq, Repr

/-- Art. 5(4), third subparagraph: rank of each component in the required order. -/
def PriceComponent.rank : PriceComponent → Nat
  | .perKWh => 0
  | .perMinute => 1
  | .perSession => 2
  | .other => 3

/-- Art. 5(4), third subparagraph: the components shown are in the required order. -/
def inOrder : List PriceComponent → Bool
  | a :: b :: rest => a.rank < b.rank && inOrder (b :: rest)
  | _ => true

/-- Art. 5(4), first and last subparagraphs: from 50 kW, for points deployed from 13 April 2024,
the ad hoc price is per kWh with at most a per-minute occupancy fee (Assumption 7). -/
def priceStructureOk (p : RechargingPoint) (cs : List PriceComponent) : Bool :=
  !(decide (kW 50 ≤ p.powerW) && decide (applicationDate ≤ p.deployed)) ||
    (cs.contains .perKWh && cs.all (fun c => c == .perKWh || c == .perMinute))

/-- Art. 5(4), third subparagraph: below 50 kW, the components are shown in order. -/
def priceDisplayOk (p : RechargingPoint) (shown : List PriceComponent) : Bool :=
  !decide (p.powerW < kW 50) || inOrder shown

/-- Art. 5(5): mobility service providers apply no extra charge for cross-border e-roaming. -/
def crossBorderSurchargeOk (surchargeCents : Nat) : Bool := surchargeCents == 0

/-- Art. 5(2): where automatic authentication is offered, the end user may opt out. -/
def autoAuthenticationOk (offersAutomatic optOutOffered : Bool) : Bool :=
  !offersAutomatic || optOutOffered

/-- Art. 5(7): all points digitally connected by 14 October 2024; Art. 5(8): the renovation
date after which smart recharging is required. -/
def digitalDeadline : Date := ⟨2024, 10, 14⟩

/-- Art. 5(10): fixed cable on DC points by 14 April 2025. -/
def fixedCableDeadline : Date := ⟨2025, 4, 14⟩

/-- Art. 5(8): smart recharging is required of points built after 13 April 2024 or renovated
after 14 October 2024. -/
def smartRequired (p : RechargingPoint) : Bool :=
  decide (applicationDate < p.deployed) ||
    (match p.renovated with
     | some r => decide (digitalDeadline < r)
     | none => false)

/-- Art. 5(7), (8), (10): technical duties complied with on date `d`. -/
def technicalOk (d : Date) (p : RechargingPoint) : Bool :=
  (decide (d < digitalDeadline) || p.digitallyConnected) &&
    (!smartRequired p || p.smart) &&
    (decide (d < fixedCableDeadline) || !p.dc || p.fixedCable)

/-! ## Hydrogen (Arts. 6 and 7) -/

/-- Art. 6(1): the hydrogen targets apply by 31 December 2030. -/
def h2Deadline : Date := endOf 2030

/-- Art. 6(1), second subparagraph: maximum distance between stations on the core network. -/
def h2MaxGapKm : Nat := 200

/-- Art. 6(1), second subparagraph: minimum cumulative capacity, 1 tonne per day. -/
def h2CapacityKgPerDay : Nat := 1000

/-- Art. 6(1), second subparagraph: minimum dispenser pressure, 700 bar. -/
def h2DispenserBar : Nat := 700

/-- Art. 6: a publicly accessible hydrogen refuelling station. -/
structure HydrogenStation where
  /-- Designed cumulative capacity, kg per day. -/
  capacityKgPerDay : Nat
  /-- Highest dispenser pressure, bar. -/
  maxDispenserBar : Nat
  /-- Art. 6(3): designed to serve light-duty and heavy-duty vehicles. -/
  lightAndHeavy : Bool
  deriving DecidableEq, Repr

/-- Art. 6(4): capacity reduction allowed on core roads below 2 000 heavy-duty vehicles a day
without socio-economic justification. -/
def h2ReductionAllowed (aadtHeavy : Nat) (costBenefitJustified : Bool) : Bool :=
  aadtHeavy < 2000 && !costBenefitJustified

/-- Art. 6(1), (4): required capacity, reduced by up to 50 % where Art. 6(4) is used
(Assumption 2). -/
def h2RequiredCapacity (reduced : Bool) : Nat :=
  if reduced then h2CapacityKgPerDay - h2CapacityKgPerDay / 2 else h2CapacityKgPerDay

/-- Art. 6(1), (3), (4): the station counts towards the core network target. -/
def HydrogenStation.meetsCore (s : HydrogenStation) (reduced : Bool) : Bool :=
  h2RequiredCapacity reduced ≤ s.capacityKgPerDay && h2DispenserBar ≤ s.maxDispenserBar &&
    s.lightAndHeavy

/-- Art. 6(1), second subparagraph, and 6(2): stations (by kilometre point along a core route,
including those across the border) at most 200 km apart on date `d` (Assumption 3). -/
def h2CoreOk (d : Date) (lengthKm : Nat) (stationKms : List Nat) : Bool :=
  decide (d < h2Deadline) || gapsOk h2MaxGapKm (0 :: stationKms ++ [lengthKm])

/-- Art. 6(1), third subparagraph: at least one station in each urban node by end 2030. -/
def h2UrbanNodeOk (d : Date) (stations : Nat) : Bool := decide (d < h2Deadline) || 1 ≤ stations

/-- Art. 6(5): the targets may be disapplied in outermost regions or small connected or isolated
systems if costs are disproportionate. -/
def h2Disapplicable (outermostOrSmallSystem disproportionate : Bool) : Bool :=
  outermostOrSmallSystem && disproportionate

/-- Art. 6(4): a reduced station is still at least half the full capacity. -/
theorem h2_reduced_half : 2 * h2RequiredCapacity true ≥ h2RequiredCapacity false := by decide

/-- Art. 7(1), third subparagraph: date from which the card or contactless rule applies to a
hydrogen point (Assumption 8). -/
def h2PaymentFrom (deployed : Date) : Date :=
  if applicationDate ≤ deployed then deployed else digitalDeadline

/-- Art. 7(1): ad hoc hydrogen payment by card reader or contactless device. -/
def h2PaymentOk (d : Date) (deployed : Date) (p : Payment) : Bool :=
  decide (d < h2PaymentFrom deployed) || p.cardOrContactless

/-- Art. 7(1): a point deployed before 13 April 2024 must comply from 14 October 2024. -/
theorem h2_old_points (deployed : Date) (h : deployed < applicationDate) :
    h2PaymentFrom deployed = digitalDeadline := by
  unfold h2PaymentFrom
  have : ¬ applicationDate ≤ deployed := by
    intro h'
    have h1 : deployed.toDays < applicationDate.toDays := h
    have h2 : applicationDate.toDays ≤ deployed.toDays := h'
    omega
  simp [this]

/-! ## Liquefied methane (Arts. 8 and 11) -/

/-- Art. 8: liquefied methane points for heavy-duty vehicles on the core network until
31 December 2024. -/
def lngRoadUntil : Date := endOf 2024

/-- Art. 11(1): liquefied methane in designated core maritime ports by 31 December 2024. -/
def lngPortsBy : Date := endOf 2024

/-! ## Shore-side electricity (Arts. 9 and 10) -/

/-- Art. 9(1)(a) to (c): ship categories. -/
inductive ShipCategory where
  /-- Art. 9(1)(a): seagoing container ships. -/
  | container
  /-- Art. 9(1)(b): seagoing ro-ro passenger ships and high-speed passenger craft. -/
  | roroPassengerOrHsc
  /-- Art. 9(1)(c): other seagoing passenger ships. -/
  | otherPassenger
  deriving DecidableEq, Repr

/-- Art. 9(1)(a) to (c): yearly calls, averaged over three years, above which the port is
covered. -/
def ShipCategory.callThreshold : ShipCategory → Nat
  | .container => 100
  | .roroPassengerOrHsc => 40
  | .otherPassenger => 25

/-- Art. 9(1): only ships above 5 000 gross tonnes count. -/
def gtThreshold : Nat := 5000

/-- Art. 9(1): the target applies by 31 December 2029. -/
def sseMaritimeBy : Date := endOf 2029

/-- Art. 9(1): the port is covered for a category, given the calls of the last three years
(Assumption 9). -/
def portCovered (c : ShipCategory) (callsThreeYears : Nat) : Bool :=
  callsThreeYears > 3 * c.callThreshold

/-- Art. 9: a port call by a ship moored at the quayside. -/
structure PortCall where
  /-- The ship category. -/
  category : ShipCategory
  /-- Gross tonnage. -/
  grossTonnage : Nat
  /-- Art. 9(2): a call referred to in Art. 6(5)(a), (b), (c), (e) or (g) of Regulation
  2023/1805. -/
  excluded : Bool
  /-- The port is equipped to supply shore-side electricity for this call. -/
  supplied : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1), (2): the call is counted for the category. -/
def PortCall.counts (c : ShipCategory) (p : PortCall) : Bool :=
  p.category == c && p.grossTonnage > gtThreshold && !p.excluded

/-- Art. 9(1): shore-side electricity for at least 90 % of the counted calls. -/
def sseCoverageOk (c : ShipCategory) (calls : List PortCall) : Bool :=
  let counted := calls.filter (PortCall.counts c)
  90 * counted.length ≤ 100 * (counted.filter PortCall.supplied).length

/-- Art. 9(1), (3): the maritime port complies for the category on date `d`. -/
def sseMaritimeOk (d : Date) (c : ShipCategory) (callsThreeYears : Nat)
    (islandNotConnected : Bool) (calls : List PortCall) : Bool :=
  decide (d < sseMaritimeBy) || !portCovered c callsThreeYears || islandNotConnected ||
    sseCoverageOk c calls

/-- Art. 10(a), (b): date by which each inland port has a shore-side installation. -/
def inlandSseBy : Network → Date
  | .core => endOf 2024
  | .comprehensive => endOf 2029

/-- Art. 10: the inland port complies on date `d`. -/
def inlandSseOk (d : Date) (n : Network) (installations : Nat) : Bool :=
  decide (d < inlandSseBy n) || 1 ≤ installations

/-! ## Stationary aircraft (Art. 12) -/

/-- Art. 2(5), (6): aircraft contact and remote stands. -/
inductive StandKind where
  | contact
  | remote
  deriving DecidableEq, Repr

/-- Art. 12(1): deadline by stand kind. -/
def StandKind.deadline : StandKind → Date
  | .contact => endOf 2024
  | .remote => endOf 2029

/-- Art. 12: an aircraft stand. -/
structure Stand where
  /-- Contact or remote stand. -/
  kind : StandKind
  /-- Art. 12(1): used for commercial air transport operations. -/
  commercialAirTransport : Bool
  /-- Art. 12(3): specially dedicated de-icing stand. -/
  deIcing : Bool
  /-- Art. 12(3): inside a designated military area. -/
  military : Bool
  /-- Art. 12(3): maximum take-off weight, in kg, of the general aviation aircraft to which the
  stand is specially dedicated, if any. -/
  generalAviationMtowKg : Option Nat
  deriving DecidableEq, Repr

/-- Art. 12(3): stands dedicated to general aviation aircraft below 5,7 tonnes are excluded. -/
def Stand.lightGeneralAviation (s : Stand) : Bool :=
  match s.generalAviationMtowKg with
  | some m => m < 5700
  | none => false

/-- Art. 12(2): remote stands may be exempted below 10 000 commercial flight movements a year,
averaged over three years (Assumption 9). -/
def remoteExemptionAvailable (movementsThreeYears : Nat) : Bool := movementsThreeYears < 30000

/-- Art. 12(1) to (3): electricity supply to stationary aircraft is required at the stand on
date `d`. -/
def standRequiresSupply (d : Date) (movementsThreeYears : Nat) (exemptionUsed : Bool)
    (s : Stand) : Bool :=
  s.commercialAirTransport && !s.deIcing && !s.military && !s.lightGeneralAviation &&
    decide (s.kind.deadline ≤ d) &&
    !(s.kind == .remote && exemptionUsed && remoteExemptionAvailable movementsThreeYears)

/-- Art. 12(4): the electricity is from the grid or generated on site without fossil fuels from
1 January 2030 at the latest. -/
def fossilFreeFrom : Date := ⟨2030, 1, 1⟩

/-- Art. 12(3): an excluded stand never requires supply. -/
theorem deIcing_never (d : Date) (m : Nat) (e : Bool) (s : Stand) (h : s.deIcing = true) :
    standRequiresSupply d m e s = false := by
  simp [standRequiresSupply, h]

/-- Art. 12(1)(b): remote stands are not required before 31 December 2029. -/
theorem remote_not_before (d : Date) (m : Nat) (e : Bool) (s : Stand) (hk : s.kind = .remote)
    (hd : d < endOf 2029) : standRequiresSupply d m e s = false := by
  have h1 : ¬ (s.kind.deadline ≤ d) := by
    rw [hk]
    intro h2
    have h3 : (endOf 2029).toDays ≤ d.toDays := h2
    have h4 : d.toDays < (endOf 2029).toDays := hd
    omega
  simp [standRequiresSupply, h1]

/-! ## National policy frameworks, reporting, review (Arts. 14 to 18 and 24) -/

/-- Art. 14(1): draft national policy framework by 31 December 2024. -/
def draftFrameworkBy : Date := endOf 2024

/-- Art. 14(11): final national policy framework by 31 December 2025. -/
def finalFrameworkBy : Date := endOf 2025

/-- Art. 14(9): Commission recommendations within six months of the draft's submission. -/
def recommendationsBy (submitted : Date) : Date := submitted.addMonths 6

/-- Art. 15(1): the `n`-th national progress report (from 0), by 31 December 2027 and every two
years thereafter. -/
def progressReportBy (n : Nat) : Date := endOf (2027 + 2 * n)

/-- Art. 15(3), (4): the `n`-th assessment of flexibility and bidirectional recharging, by
30 June 2024 and every three years thereafter. -/
def flexibilityAssessmentBy (n : Nat) : Date := ⟨2024 + 3 * n, 6, 30⟩

/-- Art. 16: Commission guidance and templates by 14 October 2024. -/
def guidanceBy : Date := ⟨2024, 10, 14⟩

/-- Art. 17(1): Commission report on the final frameworks by 31 December 2026. -/
def frameworkAssessmentBy : Date := endOf 2026

/-- Art. 17(3): notification on recommendations within six months of receipt. -/
def responseBy (receipt : Date) : Date := receipt.addMonths 6

/-- Art. 17(5): Commission report one year after submission of the progress reports. -/
def progressAssessmentBy (submitted : Date) : Date := submitted.addMonths 12

/-- Art. 18(1): yearly report by 31 March, from 2025. -/
def yearlyReportBy (year : Nat) : Option Date :=
  if 2025 ≤ year then some ⟨year, 3, 31⟩ else none

/-- Art. 18(1): the yearly report gives the situation at 31 December of the previous year. -/
def yearlyReportReferenceDate (year : Nat) : Date := endOf (year - 1)

/-- Art. 18(2): corrective measures notified within three months of the Commission's finding. -/
def correctiveMeasuresBy (receipt : Date) : Date := receipt.addMonths 3

/-- Art. 24(1): Commission report on heavy-duty vehicles by 31 December 2024. -/
def heavyDutyReportBy : Date := endOf 2024

/-- Art. 24(2): the `n`-th review (from 0), by 31 December 2026 and every five years. -/
def reviewBy (n : Nat) : Date := endOf (2026 + 5 * n)

/-- Art. 14(1), (11): the draft precedes the final framework. -/
theorem draft_before_final : draftFrameworkBy < finalFrameworkBy := by decide

/-- Helper for Arts. 15(1) and 24(2): 31 December is the day before 1 January of the next
year. -/
theorem endOf_toDays (y : Nat) (hy : 1 ≤ y) : (endOf y).toDays + 1 = daysBeforeYear (y + 1) := by
  have h1 := daysBeforeYear_succ y hy
  have h2 := daysBeforeMonth_twelve y
  simp only [endOf, Date.toDays, daysInMonth] at *
  simp at h2
  omega

/-- Helper for Arts. 15(1) and 24(2): later years end later. -/
theorem endOf_mono {a b : Nat} (ha : 1 ≤ a) (h : a ≤ b) : endOf a ≤ endOf b := by
  show (endOf a).toDays ≤ (endOf b).toDays
  have h1 := endOf_toDays a ha
  have h2 := endOf_toDays b (by omega)
  have h3 := daysBeforeYear_mono (show a + 1 ≤ b + 1 by omega)
  omega

/-- Art. 15(1): progress reports are in chronological order. -/
theorem progressReportBy_mono {m n : Nat} (h : m ≤ n) :
    progressReportBy m ≤ progressReportBy n :=
  endOf_mono (by omega) (by omega)

/-- Art. 24(2): reviews are in chronological order. -/
theorem reviewBy_mono {m n : Nat} (h : m ≤ n) : reviewBy m ≤ reviewBy n :=
  endOf_mono (by omega) (by omega)

/-! ## User information and data (Arts. 19 and 20) -/

/-- Art. 19(4): the Commission adopts labelling implementing acts for fuels reaching 1 % of sales
(100 basis points) in more than one Member State. -/
def labellingActRequired (salesSharesBp : List Nat) : Bool := 2 ≤ countAtLeast 100 salesSharesBp

/-- Art. 19(5): updated labelling applies at all points within 24 months of the implementing
act. -/
def labellingAtPointsBy (adopted : Date) : Date := adopted.addMonths 24

/-- Art. 20(1), (2): IDRO codes and data availability by 14 April 2025. -/
def dataBy : Date := ⟨2025, 4, 14⟩

/-- Art. 20(4): data accessible through national access points by 31 December 2024. -/
def nationalAccessPointBy : Date := endOf 2024

/-- Art. 20(5): common European access point by 31 December 2026. -/
def europeanAccessPointBy : Date := endOf 2026

/-- Art. 20(2): the kind of publicly accessible infrastructure, for the data types. -/
inductive DataInfra where
  | recharging
  | hydrogen
  | liquefiedMethane
  /-- Refuelling infrastructure for other alternative fuels. -/
  | otherRefuelling
  deriving DecidableEq, Repr

/-- Art. 20(2)(a) to (e): number of static data types: 24 common items, plus 10 for recharging
(b), 4 for hydrogen (c), 1 for liquefied methane (d) and 1 dispenser type for refuelling (e). -/
def DataInfra.staticItems : DataInfra → Nat
  | .recharging => 24 + 10
  | .hydrogen => 24 + 4 + 1
  | .liquefiedMethane => 24 + 1 + 1
  | .otherRefuelling => 24 + 1

/-- Art. 20(2)(f), (g): number of dynamic data types: 3 common items, plus 1 for hydrogen. -/
def DataInfra.dynamicItems : DataInfra → Nat
  | .hydrogen => 3 + 1
  | _ => 3

/-! ## Delegated acts (Art. 22) -/

/-- Art. 22(2): end of the `n`-th five-year period of delegation from 13 April 2024 (from 0). -/
def delegationPeriodEnd (n : Nat) : Date := applicationDate.addMonths (60 * (n + 1))

/-- Art. 22(2): report on the first period, nine months before 13 April 2029. -/
def delegationReportBy : Date := ⟨2028, 7, 13⟩

/-- Art. 22(2): opposition to the first extension, three months before 13 April 2029. -/
def delegationOppositionBy : Date := ⟨2029, 1, 13⟩

/-- Art. 22(2): the first period ends on 13 April 2029, nine months after the report date and
three months after the opposition date. -/
theorem delegation_first_period :
    delegationPeriodEnd 0 = ⟨2029, 4, 13⟩ ∧ delegationReportBy.addMonths 9 = ⟨2029, 4, 13⟩ ∧
      delegationOppositionBy.addMonths 3 = ⟨2029, 4, 13⟩ := by
  decide

/-- Art. 22(6): end of the objection period, two months from notification, extended by three. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 5 else 2)

end EuLaw.Transport.AFIR
