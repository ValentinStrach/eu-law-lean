import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Climate.Compliance

/-!
# Regulation (EU) 2023/1805: FuelEU Maritime

Source: Regulation (EU) 2023/1805 of the European Parliament and of the Council of
13 September 2023 on the use of renewable and low-carbon fuels in maritime transport, and amending
Directive 2009/16/EC, OJ L 234, 22.9.2023, p. 48, ELI <http://data.europa.eu/eli/reg/2023/1805/oj>,
CELEX 32023R1805.

Version used: the original text 32023R1805, retrieved from CELLAR. CELLAR records no amending act
and no corrigendum, so the original text is the text in force. No delegated act amending Annex II
or Annex IV (Art. 4(4), Art. 23(10)) is modelled: the factors are those of the basic act.
Pending proposals were not checked against their text; none is modelled.
No judgment of the Court of Justice is linked to the act by CELLAR.

## Units

GHG intensities in micrograms of CO2 equivalent per MJ (µgCO2e/MJ): the reference value of
91,16 gCO2e/MJ is 91 160 000 µg/MJ, and every limit of Art. 4(2) is then an exact integer.
Energy in MJ, compliance balances in µgCO2e (an `Int`), amounts in euro cents, shares in
percent or basis points, durations in minutes.

## Checked figures and rules

* Art. 1: limit on the GHG intensity of energy used on board, and OPS or zero-emission duty at
  berth.
* Art. 2(1): ships "of above 5 000 gross tonnage" (strictly more) transporting passengers or
  cargo for commercial purposes, regardless of flag: (a) all energy at berth in a port of call
  of a Member State; (b) all energy on voyages between two Member State ports of call; (c) one
  half on voyages to or from a port of call in an outermost region, notwithstanding (b); (d) one
  half on voyages where the previous or next port of call is in a third country.
  Art. 2(2): neighbouring container transhipment ports (more than 65 % transhipment, outside the
  Union, less than 300 nautical miles from a Member State port, no equivalent measures).
  Art. 2(3) to (6): optional exemptions (islands under 200 000 permanent residents, outermost
  regions, no land border, public service before 12 October 2023), none beyond
  31 December 2029. Art. 2(7): excluded ships.
* Art. 3(10): stops that are not port calls. Art. 3(30), (31): cruise passenger ship,
  containership. Art. 3(35) to (37): compliance balance, surplus (positive), deficit (negative).
  Art. 3(41), (42): calendar-year reporting period, verification period the following year.
* Art. 4(2): limit = 91,16 gCO2e/MJ reduced by 2 % from 2025, 6 % from 2030, 14,5 % from 2035,
  31 % from 2040, 62 % from 2045, 80 % from 2050.
* Art. 5(1) and Annex I (RWD): reward factor 2 for RFNBO from 1 January 2025 to
  31 December 2033. Art. 5(3): RFNBO subtarget of 2 % from 1 January 2034 only if the RFNBO share
  for reporting period 2031 is less than 1 %; Art. 5(4): not if the results available before
  1 January 2033 show more than 2 %; Art. 5(5): not on evidence of insufficient supply, uneven
  distribution or too high a price; Art. 5(9): not for a ship meeting the same share with
  equivalent certified fuels; Art. 5(10): OPS energy excluded.
* Art. 6(1): OPS from 1 January 2030 in ports covered by Art. 9 of Regulation 2023/1804;
  Art. 6(2): from 1 January 2035 in other ports where the quay has available OPS; Art. 6(3):
  Member State option 2030 to 2034; Art. 6(4): containerships and passenger ships only;
  Art. 6(5): exceptions (a) to (h), (a) being a stay under two hours; Art. 6(10): from 2035, in
  Art. 9 ports, exceptions (d), (e), (f) for at most 10 % of port calls rounded up, or 10 calls,
  whichever is lower; Art. 6(11): anchorage by Member State decision.
* Art. 8(1): monitoring plan by 31 August 2024; Art. 8(2): two months after the first call;
  Art. 8(3)(e): default power demand at berth, 25 % of the main engines' maximum continuous
  ratings.
* Art. 15(3): FuelEU report by 31 January; Art. 16(5): verification by 31 March.
* Art. 20(1): banking of a surplus (not after the document of compliance is issued).
  Art. 20(2): borrowing an advance surplus, repaid times 1,1 the following period, at most 2 %
  of the limit times the energy, not two consecutive periods. Art. 20(3): recorded by 30 April.
  Art. 20(4): no port call the following period, penalty avoided times 1,1.
* Art. 21(1): a ship in at most one pool per period (two separate pools allowed for GHG intensity
  and RFNBO); Art. 21(4): total positive, deficit ships not worse, surplus ships not in deficit;
  Art. 21(5): Art. 24 compliance; Art. 21(7): no borrowing in a pool; Art. 21(8): 30 April.
* Art. 22(1): document of compliance by 30 June if no deficit, no non-compliant port call and
  Art. 24 complied with; Art. 22(2): by the competent authority once penalties are paid;
  Art. 22(4): valid 18 months after the end of the reporting period, or until replaced.
* Art. 23(1): balances recorded before 1 May; Art. 23(2): deficit on 1 June, payment by 30 June,
  times 1 + (n - 1)/10 for n consecutive penalised periods; Art. 23(5): EUR 1,5 per kW of
  established power demand at berth per hour, total hours rounded up.
* Annex I: wind reward factor 0,99, 0,97, 0,95 for PWind/PProp of 0,05, 0,1, 0,15 or more.
* Annex IV, Part B: EUR 2 400 per tonne of VLSFO equivalent, one tonne being 41 000 MJ.
* Art. 25(3): expulsion order or flag detention after two or more consecutive periods without a
  valid document of compliance. Art. 26(1): review within one month.
* Art. 32: entry into force on the twentieth day after publication (12 October 2023);
  application from 1 January 2025, Arts. 8 and 9 from 31 August 2024.

## Assumptions

1. The formulas of Annex I (Equation (1)) and Annex IV (Parts A and B) are images in the OJ and
   are missing from the CELLAR text; only their legends are in the text, so the formulas below
   are reconstructed, not read. GHG intensity = fwind x (sum of energy x (WtT + TtW)) / (sum of
   fuel energy x RWD + OPS electricity); compliance balance = (limit - actual) x (fuel energy +
   OPS electricity). GHG penalty = |CB| / (actual x 41 000) x 2 400: the legend attests |CB|
   (items 3 and 4), 41 000 MJ per tonne of VLSFO and EUR 2 400 per tonne, but not the divisor;
   an intensity is dimensionally required, and the use of the actual rather than the target
   intensity is not attested by the text read. RFNBO balance = RFNBO energy - 2 % of energy
   other than OPS (Art. 5(10), Art. 16(4)(d), (e)), negative in deficit as in Art. 3(37) and
   Art. 23(1); RFNBO penalty = |CB_RFNBO| x Pd / 41 000 when negative. The Annex's own sign
   convention and the condition of Part B(b) ("If ...", an image) were not read.
2. TtW factors per gram of fuel (Equation (2), combusted and slipped) are supplied already
   converted to µgCO2e per MJ for each fuel; Annex II default values are not reproduced.
3. Annex I: "the term in the numerator ... shall be set to zero" is read as the WtT emissions of
   OPS electricity.
4. Annex I wind table: a ratio from 0,05 (inclusive) to 0,1 gives 0,99, from 0,1 to 0,15 gives
   0,97, 0,15 or more gives 0,95, below 0,05 no reward (factor 1).
5. Art. 20(2)(a) "exceeding by more than 2 % the limit ... multiplied by the energy consumption"
   is read as a cap of 2 % x limit x energy; the borrowed amount also may not exceed the deficit
   ("of the corresponding amount").
6. Art. 21(4) is applied literally: a ship with a zero balance before pooling is neither in
   surplus nor in deficit and is not protected (see `zero_ship_not_protected`).
7. Rounding: penalties and the 1,1 repayment are rounded down to the cent or microgram.
9. The one- and two-month periods (Arts. 8(2), 17(4), 26(1)) follow Regulation 1182/71
   (`Reg1182_71.periodEndDate`, with a holiday list); the fixed calendar dates (31 January,
   31 March, 30 April, 1 June, 30 June) are dates, not periods, and are not moved.
10. Art. 6(10): `cappedExceptionLimit` gives the number of calls for which exceptions (d), (e),
   (f) may be used; counting the calls of a year against it is left to the caller, and
   `nonCompliant` takes the exception as already validated.
8. Art. 5(1) "can be used": the reward factor is applied whenever available.
-/

namespace EuLaw.Transport.FuelEUMaritime

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Dates (Art. 32) -/

/-- Art. 32: publication in the OJ, L 234, 22.9.2023. -/
def published : Date := ⟨2023, 9, 22⟩

/-- Art. 32, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date := entryIntoForce published none

/-- Art. 32, second paragraph: general date of application. -/
def applicationDate : Date := ⟨2025, 1, 1⟩

/-- Art. 32, second paragraph, and Art. 8(1): Arts. 8 and 9 apply from 31 August 2024, the date
    by which monitoring plans are submitted. -/
def monitoringPlanDate : Date := ⟨2024, 8, 31⟩

/-- Art. 32 with Art. 28(2): entry into force on 12 October 2023. -/
theorem entryIntoForce_eq : entryIntoForceDate = ⟨2023, 10, 12⟩ := by decide

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 2(7): ships to which the Regulation does not apply. -/
inductive Excluded where
  /-- Warships. -/
  | warship
  /-- Naval auxiliaries. -/
  | navalAuxiliary
  /-- Fish-catching or fish-processing ships. -/
  | fishing
  /-- Wooden ships of a primitive build. -/
  | primitiveWooden
  /-- Ships not propelled by mechanical means. -/
  | notMechanical
  /-- Government ships used only for non-commercial purposes. -/
  | governmentNonCommercial
  deriving DecidableEq, Repr

/-- Arts. 2(7), 3(29) to (31), 6(4): the ship types the Regulation distinguishes. -/
inductive ShipKind where
  /-- Art. 3(31): designed exclusively for containers. -/
  | containership
  /-- Art. 3(29): passenger ship other than a cruise passenger ship. -/
  | passenger
  /-- Art. 3(30): cruise passenger ship. -/
  | cruisePassenger
  /-- Any other cargo ship. -/
  | otherCargo
  /-- Art. 2(7): an excluded ship. -/
  | excluded (e : Excluded)
  deriving DecidableEq, Repr

/-- Art. 2(1): the features of a ship that determine scope. -/
structure Ship where
  /-- Gross tonnage, Art. 3(14). -/
  grossTonnage : Nat
  /-- Ship type. -/
  kind : ShipKind
  /-- Transports passengers or cargo for commercial purposes. -/
  commercial : Bool := true
  deriving Repr

/-- Art. 2(1) and (7): a ship of above 5 000 GT carrying passengers or cargo commercially,
    regardless of flag, and not excluded. -/
def Ship.inScope (s : Ship) : Bool :=
  decide (5000 < s.grossTonnage) && s.commercial &&
    (match s.kind with | .excluded _ => false | _ => true)

/-- Art. 6(4): the OPS duty applies to containerships and passenger ships (cruise ships
    included, Art. 3(30) being a kind of passenger ship). -/
def ShipKind.opsCovered : ShipKind → Bool
  | .containership | .passenger | .cruisePassenger => true
  | _ => false

/-- Art. 3(10): the purpose of a stop. -/
inductive StopPurpose where
  /-- Loading or unloading cargo, embarking or disembarking passengers. -/
  | cargoOrPassengers
  /-- Sole purpose of refuelling, supplies, crew relief, dry-dock or repairs. -/
  | servicing
  /-- Ship in need of assistance or in distress. -/
  | distress
  /-- Ship-to-ship transfer outside ports. -/
  | shipToShip
  /-- Sole purpose of shelter from adverse weather, or search and rescue. -/
  | shelterOrRescue
  /-- Stop of a containership in a listed neighbouring container transhipment port. -/
  | transhipmentHub
  deriving DecidableEq, Repr

/-- Art. 3(10): only cargo and passenger stops are ports of call; a listed transhipment hub is
    excluded for containerships only. -/
def isPortCall (k : ShipKind) : StopPurpose → Bool
  | .cargoOrPassengers => true
  | .transhipmentHub => k != .containership
  | _ => false

/-- Art. 2(2), second and fourth subparagraphs: the data of a candidate transhipment port. -/
structure HubData where
  /-- Share of transhipped containers in TEU over the last 12 months, in basis points. -/
  transhipmentBp : Nat
  /-- Located outside the Union. -/
  outsideUnion : Bool
  /-- Distance to the nearest Member State port, in nautical miles. -/
  distanceNm : Nat
  /-- The third country effectively applies measures equivalent to the Regulation. -/
  equivalentMeasures : Bool
  deriving Repr

/-- Art. 2(2): a port is listed as a neighbouring container transhipment port if transhipment
    exceeds 65 %, it is outside the Union, less than 300 nautical miles from a Member State
    port, and its country does not apply equivalent measures. -/
def HubData.listed (h : HubData) : Bool :=
  decide (6500 < h.transhipmentBp) && h.outsideUnion && decide (h.distanceNm < 300) &&
    !h.equivalentMeasures

/-- Art. 2(1): where a port of call is. -/
inductive PortKind where
  /-- Under the jurisdiction of a Member State, outside the outermost regions. -/
  | memberState
  /-- In an outermost region (Art. 3(12), Art. 349 TFEU). -/
  | outermost
  /-- Under the jurisdiction of a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): share (percent) of energy used at berth in a port of call. -/
def berthShare : PortKind → Nat
  | .thirdCountry => 0
  | _ => 100

/-- Art. 2(1)(b) to (d): share (percent) of energy used on a voyage between two ports of call. -/
def voyageShare : PortKind → PortKind → Nat
  | .thirdCountry, .thirdCountry => 0
  | .memberState, .memberState => 100
  | _, _ => 50

/-- Art. 2(3) to (6): the optional national exemptions. -/
inductive Exemption where
  /-- Art. 2(3): passenger ships (not cruise) to an island of the same Member State with fewer
      than 200 000 permanent residents; covers points (a) and (b). -/
  | smallIsland (residents : Nat) (cruise : Bool)
  /-- Art. 2(4): voyages between two outermost-region ports and stays there; points (a), (c). -/
  | outermostToOutermost
  /-- Art. 2(5): Member State without land border, transnational public service passenger
      ships. -/
  | noLandBorder (landBorder : Bool)
  /-- Art. 2(6): public service passenger ships operating before 12 October 2023 to islands,
      Ceuta and Melilla. -/
  | publicServiceIsland (operatingSince : Date)
  deriving Repr

/-- Art. 2(3) to (6): the last day on which an exemption can apply, 31 December 2029. -/
def exemptionEnd : Date := ⟨2029, 12, 31⟩

/-- Art. 2(3) to (6): whether an exemption granted by a Member State applies on date `d`. -/
def Exemption.applies (e : Exemption) (d : Date) : Bool :=
  decide (d ≤ exemptionEnd) &&
    match e with
    | .smallIsland r cruise => decide (r < 200000) && !cruise
    | .outermostToOutermost => true
    | .noLandBorder b => !b
    | .publicServiceIsland since => decide (since < ⟨2023, 10, 12⟩)

/-- Art. 2(1): a stretch of energy use, at berth or on a voyage, with its energy in MJ and
    whether a national exemption covers it. -/
inductive Leg where
  /-- Stay at berth in a port of call. -/
  | berth (p : PortKind) (energyMJ : Nat) (exempt : Bool)
  /-- Voyage between two ports of call. -/
  | voyage (src dst : PortKind) (energyMJ : Nat) (exempt : Bool)
  deriving Repr

/-- Art. 2(1): energy times share (percent) of one leg, zero if exempted under Art. 2(3)-(6). -/
def Leg.weighted : Leg → Nat
  | .berth p e x => if x then 0 else berthShare p * e
  | .voyage a b e x => if x then 0 else voyageShare a b * e

/-- Art. 2(1): energy in scope in MJ, rounded down. -/
def energyInScope (legs : List Leg) : Nat := (legs.map Leg.weighted).sum / 100

/-! ## GHG intensity limit (Art. 4) -/

/-- Art. 4(2): the reference value, 91,16 gCO2e/MJ, in µgCO2e/MJ. -/
def referenceMicro : Nat := 91160000

/-- Art. 4(2): the reduction (basis points) applicable in reporting period `y`. -/
def reductionBp (y : Nat) : Nat :=
  if y < 2025 then 0
  else if y < 2030 then 200
  else if y < 2035 then 600
  else if y < 2040 then 1450
  else if y < 2045 then 3100
  else if y < 2050 then 6200
  else 8000

/-- Art. 4(2): the GHG intensity limit for reporting period `y`, in µgCO2e/MJ (exact). -/
def limitMicro (y : Nat) : Nat := 9116 * (10000 - reductionBp y)

/-- Helper for Art. 4(2): the reduction never decreases. -/
theorem reductionBp_mono {a b : Nat} (h : a ≤ b) : reductionBp a ≤ reductionBp b := by
  unfold reductionBp
  (repeat' split) <;> omega

/-- Helper for Art. 4(2): the reduction is at most 80 %. -/
theorem reductionBp_le (y : Nat) : reductionBp y ≤ 8000 := by
  unfold reductionBp
  (repeat' split) <;> omega

/-- Art. 4(2): the limit never rises over time. -/
theorem limit_antitone {a b : Nat} (h : a ≤ b) : limitMicro b ≤ limitMicro a := by
  have := reductionBp_mono h
  have := reductionBp_le b
  unfold limitMicro
  exact Nat.mul_le_mul_left _ (by omega)

/-- Art. 4(2): the limit never exceeds the reference value. -/
theorem limit_le_reference (y : Nat) : limitMicro y ≤ referenceMicro := by
  unfold limitMicro referenceMicro
  have : 10000 - reductionBp y ≤ 10000 := Nat.sub_le _ _
  have := Nat.mul_le_mul_left 9116 this
  omega

/-- Art. 4(2): the six limits, 89,3368 / 85,6904 / 77,9418 / 62,9004 / 34,6408 / 18,232 g. -/
theorem limit_values :
    limitMicro 2025 = 89336800 ∧ limitMicro 2030 = 85690400 ∧ limitMicro 2035 = 77941800 ∧
    limitMicro 2040 = 62900400 ∧ limitMicro 2045 = 34640800 ∧ limitMicro 2050 = 18232000 := by
  decide

/-! ## GHG intensity (Annex I, Assumptions 1 to 4) -/

/-- Annex I, Equation (1): one fuel used on board, with its energy (M x LCV) in MJ, its WtT and
    TtW factors in µgCO2e/MJ, and whether it is an RFNBO. -/
structure Fuel where
  /-- Energy content of the fuel used, in MJ. -/
  energyMJ : Nat
  /-- Well-to-tank factor (Annex II default or certified, Art. 10). -/
  wttMicro : Nat
  /-- Tank-to-wake factor, combusted and slipped (Equation (2), Assumption 2). -/
  ttwMicro : Nat
  /-- Renewable fuel of non-biological origin (Art. 3(5)). -/
  rfnbo : Bool := false
  deriving Repr

/-- Art. 5(1) and Annex I: RWD, the reward factor for RFNBO (2 in 2025 to 2033, else 1). -/
def rewardFactor (y : Nat) (f : Fuel) : Nat :=
  if f.rfnbo && decide (2025 ≤ y) && decide (y ≤ 2033) then 2 else 1

/-- Annex I: wind reward factor in basis points from PWind/PProp in basis points
    (Assumption 4). -/
def windFactorBp (ratioBp : Nat) : Nat :=
  if ratioBp < 500 then 10000
  else if ratioBp < 1000 then 9900
  else if ratioBp < 1500 then 9700
  else 9500

/-- Annex I: emissions numerator of Equation (1), OPS electricity counting zero
    (Assumption 3). -/
def emissions (fuels : List Fuel) : Nat :=
  (fuels.map (fun f => f.energyMJ * (f.wttMicro + f.ttwMicro))).sum

/-- Annex I: energy denominator of Equation (1), fuel energy weighted by RWD plus OPS
    electricity in MJ. -/
def rewardedEnergy (y : Nat) (fuels : List Fuel) (opsMJ : Nat) : Nat :=
  (fuels.map (fun f => f.energyMJ * rewardFactor y f)).sum + opsMJ

/-- Annex IV, Part A: energy used on board (fuel plus OPS), without reward factor. -/
def totalEnergy (fuels : List Fuel) (opsMJ : Nat) : Nat :=
  (fuels.map Fuel.energyMJ).sum + opsMJ

/-- Annex I, Equation (1): yearly average GHG intensity in µgCO2e/MJ, times the wind factor,
    rounded down. -/
def intensityMicro (y : Nat) (fuels : List Fuel) (opsMJ windRatioBp : Nat) : Nat :=
  emissions fuels * windFactorBp windRatioBp / (rewardedEnergy y fuels opsMJ * 10000)

/-- Annex I: the wind factor never exceeds 1. -/
theorem windFactor_le (r : Nat) : windFactorBp r ≤ 10000 := by
  unfold windFactorBp; (repeat' split) <;> omega

/-- Annex I: more wind power never lowers the reward. -/
theorem windFactor_antitone {a b : Nat} (h : a ≤ b) : windFactorBp b ≤ windFactorBp a := by
  unfold windFactorBp
  (repeat' split) <;> omega

/-- Art. 5(1): no RFNBO reward from 2034. -/
theorem reward_ends (y : Nat) (h : 2034 ≤ y) (f : Fuel) : rewardFactor y f = 1 := by
  unfold rewardFactor
  have : decide (y ≤ 2033) = false := by simp; omega
  simp [this]

/-- Art. 5(1): the reward factor is 1 or 2. -/
theorem reward_le_two (y : Nat) (f : Fuel) : rewardFactor y f ≤ 2 := by
  unfold rewardFactor; split <;> omega

/-! ## RFNBO subtarget (Art. 5) -/

/-- Art. 5(2) to (5): the Commission's monitoring and assessment results. -/
structure RfnboMonitoring where
  /-- Art. 5(3): RFNBO share for reporting period 2031, in basis points. -/
  share2031Bp : Nat
  /-- Art. 5(4): the highest share shown by results available before 1 January 2033. -/
  earlyShareBp : Nat
  /-- Art. 5(5): evidence of insufficient capacity, uneven distribution or too high a price. -/
  supplyProblem : Bool
  deriving Repr

/-- Art. 5(3) to (5): whether the 2 % RFNBO subtarget applies in reporting period `y`. -/
def subtargetApplies (m : RfnboMonitoring) (y : Nat) : Bool :=
  decide (2034 ≤ y) && decide (m.share2031Bp < 100) && !decide (200 < m.earlyShareBp) &&
    !m.supplyProblem

/-- Art. 5(3): the subtarget, 2 %, in basis points. -/
def subtargetBp : Nat := 200

/-- Art. 5(3), (10) and Annex IV, Part A(b): RFNBO compliance balance in MJ, energy from OPS
    excluded (Assumption 1). `rfnboMJ` includes equivalent fuels of Art. 5(9). -/
def rfnboBalance (rfnboMJ nonOpsMJ : Nat) : Int :=
  (rfnboMJ : Int) - ((nonOpsMJ * subtargetBp / 10000 : Nat) : Int)

/-- Art. 5(3): never before 2034, whatever the monitoring. -/
theorem subtarget_not_before_2034 (m : RfnboMonitoring) (y : Nat) (h : y < 2034) :
    subtargetApplies m y = false := by
  unfold subtargetApplies
  have : decide (2034 ≤ y) = false := by simp; omega
  simp [this]

/-- Art. 5(3): no subtarget if the 2031 share reaches 1 %. -/
theorem subtarget_off_if_share (m : RfnboMonitoring) (y : Nat) (h : 100 ≤ m.share2031Bp) :
    subtargetApplies m y = false := by
  unfold subtargetApplies
  have : decide (m.share2031Bp < 100) = false := by simp; omega
  simp [this]

/-- Art. 5(5): evidence of supply problems switches the subtarget off. -/
theorem subtarget_off_if_supply (m : RfnboMonitoring) (y : Nat) (h : m.supplyProblem = true) :
    subtargetApplies m y = false := by
  simp [subtargetApplies, h]

/-! ## Compliance balance and penalties (Annex IV, Art. 23) -/

/-- Annex IV, Part A(a) and Art. 3(35): compliance balance in µgCO2e. -/
def balance (limit actual energyMJ : Nat) : Int :=
  ((limit : Int) - (actual : Int)) * (energyMJ : Int)

/-- Art. 3(36): a compliance surplus is a positive balance. -/
def isSurplus (cb : Int) : Bool := decide (0 < cb)

/-- Art. 3(37): a compliance deficit is a negative balance. -/
def isDeficit (cb : Int) : Bool := decide (cb < 0)

/-- Annex IV, Part B(a): EUR 2 400 per tonne of VLSFO equivalent, in cents. -/
def penaltyPerTonneCents : Nat := 240000

/-- Annex IV, Part B(a): one tonne of VLSFO is 41 000 MJ. -/
def vlsfoMJ : Nat := 41000

/-- Annex IV, Part B(a): penalty in cents for a deficit `deficit` (µgCO2e) at actual intensity
    `actual` (µgCO2e/MJ): |CB| / (actual x 41 000) x 2 400, rounded down. The divisor is
    reconstructed, not read (Assumption 1). -/
def ghgPenaltyCents (deficit actual : Nat) : Nat :=
  deficit * penaltyPerTonneCents / (actual * vlsfoMJ)

/-- Art. 23(2) and Annex IV, Part B(a): penalty for a balance; zero unless in deficit. -/
def penaltyOfBalance (cb : Int) (actual : Nat) : Nat :=
  if cb < 0 then ghgPenaltyCents cb.natAbs actual else 0

/-- Art. 23(2): multiplied by 1 + (n - 1)/10 for the n-th consecutive penalised period. -/
def repeatPenalty (n base : Nat) : Nat :=
  if n ≤ 1 then base else base * (9 + n) / 10

/-- Annex IV, Part B(b): RFNBO penalty in cents, |CB_RFNBO| x Pd / 41 000, Pd being the price
    difference in cents per tonne of VLSFO equivalent (Art. 5(6), Assumption 1). -/
def rfnboPenaltyCents (cb : Int) (pdCents : Nat) : Nat :=
  if cb < 0 then cb.natAbs * pdCents / vlsfoMJ else 0

/-- Art. 3(36): a ship below the limit has a surplus. -/
theorem surplus_of_below {limit actual e : Nat} (h : actual < limit) (he : 0 < e) :
    isSurplus (balance limit actual e) = true := by
  unfold isSurplus balance
  have h1 : (0 : Int) < (limit : Int) - (actual : Int) := by omega
  have h2 : (0 : Int) < (e : Int) := by omega
  simpa using Int.mul_pos h1 h2

/-- Art. 3(37): a ship above the limit has a deficit. -/
theorem deficit_of_above {limit actual e : Nat} (h : limit < actual) (he : 0 < e) :
    isDeficit (balance limit actual e) = true := by
  unfold isDeficit balance
  have h1 : (0 : Int) < (actual : Int) - (limit : Int) := by omega
  have h2 : (0 : Int) < (e : Int) := by omega
  have h3 := Int.mul_pos h1 h2
  have : ((limit : Int) - (actual : Int)) * (e : Int) =
      -(((actual : Int) - (limit : Int)) * (e : Int)) := by
    rw [← Int.neg_mul]; congr 1; omega
  rw [this]
  simp only [decide_eq_true_eq]
  omega

/-- Art. 23(2): no penalty without a deficit. -/
theorem penalty_zero_of_nonneg {cb : Int} (h : 0 ≤ cb) (actual : Nat) :
    penaltyOfBalance cb actual = 0 := by
  unfold penaltyOfBalance
  split <;> omega

/-- Annex IV, Part B(a): the penalty grows with the deficit. -/
theorem ghgPenalty_mono {d₁ d₂ : Nat} (h : d₁ ≤ d₂) (actual : Nat) :
    ghgPenaltyCents d₁ actual ≤ ghgPenaltyCents d₂ actual := by
  unfold ghgPenaltyCents
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 23(2): the first penalised period carries no increase. -/
theorem repeat_first (base : Nat) : repeatPenalty 1 base = base := by
  simp [repeatPenalty]

/-- Art. 23(2): the multiplier never lowers the penalty. -/
theorem repeat_ge (n base : Nat) : base ≤ repeatPenalty n base := by
  unfold repeatPenalty
  split
  · exact Nat.le_refl _
  · rw [Nat.le_div_iff_mul_le (by omega)]
    exact Nat.mul_le_mul_left _ (by omega)

/-- Art. 23(2): the increase grows with the number of consecutive periods. -/
theorem repeat_mono {m n : Nat} (h : m ≤ n) (base : Nat) :
    repeatPenalty m base ≤ repeatPenalty n base := by
  unfold repeatPenalty
  by_cases hm : m ≤ 1
  · by_cases hn : n ≤ 1
    · simp [hm, hn]
    · simp only [hm, hn, ite_true, ite_false]
      rw [Nat.le_div_iff_mul_le (by omega)]
      exact Nat.mul_le_mul_left _ (by omega)
  · have hn : ¬ n ≤ 1 := by omega
    simp only [hm, hn, ite_false]
    exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))

/-! ## Banking and borrowing (Art. 20) -/

/-- Art. 20(1): a surplus may be banked to the next period until the document of compliance is
    issued. -/
def canBank (cb : Int) (docIssued : Bool) : Bool := decide (0 < cb) && !docIssued

/-- Art. 20(2)(a): the borrowing cap, 2 % of the limit times the energy, in µgCO2e
    (Assumption 5). -/
def borrowCap (limit energyMJ : Nat) : Nat := limit * energyMJ * 2 / 100

/-- Art. 20(2) and 21(7): whether `amount` may be borrowed: a deficit at least as large, within
    the 2 % cap, no borrowing in the previous period, not in a pool. -/
def canBorrow (cb : Int) (amount limit energyMJ : Nat) (borrowedPrevious inPool : Bool) : Bool :=
  decide (cb < 0) && decide (amount ≤ cb.natAbs) && decide (amount ≤ borrowCap limit energyMJ) &&
    !borrowedPrevious && !inPool

/-- Art. 20(2): the amount subtracted the following period, the advance times 1,1. -/
def repayment (amount : Nat) : Nat := amount + amount / 10

/-- Art. 20(4) and Art. 23(3): a ship that borrowed and then has no port call in the Union the
    following period pays the penalty it initially avoided, times 1,1 (cents, rounded down). -/
def noCallPenalty (avoidedCents : Nat) : Nat := avoidedCents * 11 / 10

/-- Art. 20(2)(b): never two consecutive borrowings. -/
theorem no_consecutive_borrowing (cb : Int) (a l e : Nat) (p : Bool) :
    canBorrow cb a l e true p = false := by
  simp [canBorrow]

/-- Art. 21(7): no borrowing in a pool. -/
theorem no_borrowing_in_pool (cb : Int) (a l e : Nat) (b : Bool) :
    canBorrow cb a l e b true = false := by
  simp [canBorrow]

/-- Art. 20(2): borrowing costs at least what it brings. -/
theorem repayment_ge (a : Nat) : a ≤ repayment a := by
  unfold repayment; omega

/-- Art. 20(2)(a): a borrowed amount never exceeds the cap. -/
theorem borrow_within_cap {cb : Int} {a l e : Nat} {b p : Bool}
    (h : canBorrow cb a l e b p = true) : a ≤ borrowCap l e := by
  simp only [canBorrow, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.2

/-! ## Pooling (Art. 21) -/

/-- Art. 21(2): one ship in a pool, its balance before and after allocation, and its Art. 24
    status. -/
structure Member where
  /-- Ship identifier (IMO number). -/
  imo : Nat
  /-- Balance calculated under Art. 16(4). -/
  before : Int
  /-- Balance allocated from the total pool balance. -/
  after : Int
  /-- Complies with Art. 24 (holds a valid document of compliance). -/
  art24 : Bool := true
  deriving Repr

/-- Art. 3(38): total pool compliance balance. -/
def poolTotal (ms : List Member) : Int := (ms.map Member.before).sum

/-- Art. 21(4): the conditions on one member: a ship in deficit is not worse off; a ship in
    surplus does not end in deficit (Assumption 6). -/
def Member.ok (m : Member) : Bool :=
  (if m.before < 0 then decide (m.before ≤ m.after) else true) &&
    (if 0 < m.before then decide (0 ≤ m.after) else true)

/-- Art. 21(1), (2), (4), (5): a valid pool: at least two ships, total positive, the allocation
    exhausts the total, every member satisfies Art. 21(4) and Art. 24. -/
def validPool (ms : List Member) : Bool :=
  decide (2 ≤ ms.length) && decide (0 < poolTotal ms) &&
    decide ((ms.map Member.after).sum = poolTotal ms) && ms.all Member.ok &&
    ms.all Member.art24

/-- Art. 21(1): a ship is in at most one pool for the same target in a period. -/
def noDoublePooling (pools : List (List Member)) : Bool :=
  decide ((pools.flatMap (fun p => p.map Member.imo)).Nodup)

/-- Art. 21(4): in a valid pool the allocated balances add up to a surplus. -/
theorem valid_after_positive {ms : List Member} (h : validPool ms = true) :
    0 < (ms.map Member.after).sum := by
  simp only [validPool, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 21(4): a pool of ships that are all in deficit is never valid. -/
theorem all_deficit_invalid (a b : Member) (ha : a.before < 0) (hb : b.before < 0) :
    validPool [a, b] = false := by
  have : ¬ (0 < poolTotal [a, b]) := by simp [poolTotal]; omega
  simp [validPool, this]

/-- Art. 21(4), Assumption 6: counterexample, a ship with a zero balance may be allocated a
    deficit in a valid pool. -/
theorem zero_ship_not_protected :
    validPool [⟨1, 10, 11, true⟩, ⟨2, 0, -1, true⟩] = true := by decide

/-- Art. 21(5): a ship without a valid document of compliance cannot be pooled. -/
theorem art24_required (a b : Member) (h : b.art24 = false) : validPool [a, b] = false := by
  simp [validPool, h]

/-! ## Zero emission at berth (Art. 6) and its penalty (Art. 23(5)) -/

/-- Art. 6(1) to (3), (11): where and how a ship is at berth. -/
structure BerthStay where
  /-- Ship type (Art. 6(4)). -/
  kind : ShipKind
  /-- Port covered by Art. 9 of Regulation 2023/1804. -/
  afirPort : Bool
  /-- The quay is equipped with available OPS (Art. 6(2)). -/
  quayHasOPS : Bool
  /-- Member State decision under Art. 6(3). -/
  nationalDecision : Bool := false
  /-- Moored at the quayside; otherwise at anchorage. -/
  atQuay : Bool := true
  /-- Member State decision covering anchorage (Art. 6(11)). -/
  anchorageDecision : Bool := false
  /-- Minutes moored, from recorded arrival and departure (Art. 15). -/
  minutes : Nat
  deriving Repr

/-- Art. 6(5)(b) to (h): the exceptions other than the short stay of point (a). -/
inductive OpsException where
  /-- (b) zero-emission technology for all power demand. -/
  | zeroEmissionTech
  /-- (c) unscheduled call for safety or saving life. -/
  | unscheduledSafety
  /-- (d) no OPS connection point available. -/
  | noConnectionPoint
  /-- (e) grid stability at risk. -/
  | gridRisk
  /-- (f) incompatible shore installation, ship side certified. -/
  | incompatible
  /-- (g) emergency or force majeure, limited period. -/
  | emergency
  /-- (h) maintenance or functional tests while connected. -/
  | tests
  deriving DecidableEq, Repr

/-- Art. 6(10): the exceptions that count towards the cap from 2035. -/
def OpsException.capped : OpsException → Bool
  | .noConnectionPoint | .gridRisk | .incompatible => true
  | _ => false

/-- Art. 6(1) to (4), (11): whether OPS is required at this stay in year `y`. -/
def opsRequired (y : Nat) (b : BerthStay) : Bool :=
  b.kind.opsCovered && (b.atQuay || b.anchorageDecision) &&
    ((decide (2030 ≤ y) && b.afirPort) ||
     (decide (2035 ≤ y) && !b.afirPort && b.quayHasOPS) ||
     (decide (2030 ≤ y) && decide (y ≤ 2034) && !b.afirPort && b.nationalDecision))

/-- Art. 6(5)(a): stays of less than two hours are exempt. -/
def shortStay (b : BerthStay) : Bool := decide (b.minutes < 120)

/-- Art. 3(32), Art. 6(1) and (5): a non-compliant port call: OPS required, not used, and no
    exception applies. -/
def nonCompliant (y : Nat) (b : BerthStay) (connected : Bool) (exc : Option OpsException) :
    Bool :=
  opsRequired y b && !connected && !shortStay b && exc.isNone

/-- Art. 6(10): from 2035 the exceptions (d), (e), (f) apply to at most 10 % of the period's
    port calls rounded up, or 10 calls, whichever is lower. -/
def cappedExceptionLimit (portCalls : Nat) : Nat := min ((portCalls + 9) / 10) 10

/-- Art. 8(3)(e): default established power demand at berth, 25 % of the main engines' total
    maximum continuous rating (kW). -/
def defaultPowerKW (mcrKW : Nat) : Nat := mcrKW * 25 / 100

/-- Art. 23(5): EUR 1,5 per kW of established power demand per hour of non-compliance, the total
    hours rounded up, in cents. -/
def opsPenaltyCents (powerKW nonCompliantMinutes : Nat) : Nat :=
  150 * powerKW * ((nonCompliantMinutes + 59) / 60)

/-- Art. 6(1), (2): nothing is required before 2030. -/
theorem no_ops_before_2030 (y : Nat) (h : y < 2030) (b : BerthStay) :
    opsRequired y b = false := by
  unfold opsRequired
  have h1 : decide (2030 ≤ y) = false := by simp; omega
  have h2 : decide (2035 ≤ y) = false := by simp; omega
  simp [h1, h2]

/-- Art. 6(4): other cargo ships (bulk carriers, tankers) are never required to use OPS. -/
theorem no_ops_other_cargo (y : Nat) (b : BerthStay) (h : b.kind = .otherCargo) :
    opsRequired y b = false := by
  simp [opsRequired, h, ShipKind.opsCovered]

/-- Art. 6(5)(a): a stay under two hours is never a non-compliant port call. -/
theorem short_stay_compliant (y : Nat) (b : BerthStay) (c : Bool) (e : Option OpsException)
    (h : b.minutes < 120) : nonCompliant y b c e = false := by
  simp [nonCompliant, shortStay, h]

/-- Art. 6(10): the cap never exceeds 10 calls. -/
theorem capped_le_ten (n : Nat) : cappedExceptionLimit n ≤ 10 := Nat.min_le_right _ _

/-- Art. 6(10): the cap is at least 10 % of the calls, rounded down, up to 10. -/
theorem capped_ge_tenth (n : Nat) (h : n ≤ 100) : n / 10 ≤ cappedExceptionLimit n := by
  unfold cappedExceptionLimit; omega

/-- Art. 23(5): the penalty grows with the time in non-compliance. -/
theorem opsPenalty_mono (p : Nat) {a b : Nat} (h : a ≤ b) :
    opsPenaltyCents p a ≤ opsPenaltyCents p b := by
  unfold opsPenaltyCents
  exact Nat.mul_le_mul_left _ (Nat.div_le_div_right (by omega))

/-- Art. 23(5): one minute of non-compliance already costs a full hour. -/
theorem opsPenalty_one_minute (p : Nat) : opsPenaltyCents p 1 = 150 * p := by
  simp [opsPenaltyCents]

/-! ## Verification period deadlines (Arts. 15, 16, 20 to 23) -/

/-- Art. 15(3): FuelEU report to the verifier by 31 January of the verification period. -/
def reportDeadline (y : Nat) : Date := ⟨y + 1, 1, 31⟩

/-- Art. 16(5): verification results notified and recorded by 31 March. -/
def verificationDeadline (y : Nat) : Date := ⟨y + 1, 3, 31⟩

/-- Art. 20(3), Art. 21(8): borrowing and pool composition recorded by 30 April. -/
def flexibilityDeadline (y : Nat) : Date := ⟨y + 1, 4, 30⟩

/-- Art. 23(1), (4): verified balances recorded before 1 May (last day 30 April). -/
def recordingDeadline (y : Nat) : Date := ⟨y + 1, 4, 30⟩

/-- Art. 20(4), Art. 23(2): the deficit is taken on 1 June of the verification period. -/
def deficitDate (y : Nat) : Date := ⟨y + 1, 6, 1⟩

/-- Art. 22(1), (2), Art. 23(2), (3), (5), Art. 24(1): penalties paid and document of compliance
    issued and held by 30 June. -/
def complianceDeadline (y : Nat) : Date := ⟨y + 1, 6, 30⟩

/-- Art. 22(4): the document of compliance is valid 18 months after the end of the reporting
    period (unless replaced earlier). -/
def docValidUntil (y : Nat) : Date := (⟨y, 12, 31⟩ : Date).addMonths 18

/-- Art. 26(1): review applications within one month of notification, counted under
    Regulation 1182/71 with the holidays `hol` (Assumption 9). -/
def reviewDeadline (hol : List Date) (notified : Date) : Date :=
  Reg1182_71.periodEndDate hol notified (.months 1)

/-- Art. 17(4): payment of a penalty after additional checks, within one month (Assumption 9). -/
def additionalCheckPayment (hol : List Date) (notified : Date) : Date :=
  Reg1182_71.periodEndDate hol notified (.months 1)

/-- Art. 8(1), (2): the monitoring plan, by 31 August 2024, or for a ship first in scope later,
    no later than two months after its first call (Assumption 9). -/
def lateMonitoringPlan (hol : List Date) (firstCall : Date) : Date :=
  if firstCall ≤ monitoringPlanDate then monitoringPlanDate
  else Reg1182_71.periodEndDate hol firstCall (.months 2)

/-- Arts. 15, 16, 20, 23: the deadlines come in order within the verification period. -/
theorem deadlines_ordered (y : Nat) :
    (reportDeadline y).key < (verificationDeadline y).key ∧
    (verificationDeadline y).key < (flexibilityDeadline y).key ∧
    (flexibilityDeadline y).key < (deficitDate y).key ∧
    (deficitDate y).key < (complianceDeadline y).key := by
  simp only [reportDeadline, verificationDeadline, flexibilityDeadline, deficitDate,
    complianceDeadline, Date.key]
  omega

/-- Art. 22(4): the document of compliance runs until 30 June of the second following year. -/
theorem docValidUntil_eq (y : Nat) : docValidUntil y = ⟨y + 2, 6, 30⟩ := by
  have h1 : (y * 12 + (12 - 1) + 18) / 12 = y + 2 := by omega
  have h2 : (y * 12 + (12 - 1) + 18) % 12 = 5 := by omega
  simp only [docValidUntil, Date.addMonths, h1, h2]
  simp [daysInMonth]

/-! ## Document of compliance and enforcement (Arts. 22, 24, 25) -/

/-- Art. 22(1): the verifier issues the document if, after Arts. 20 and 21, there is no
    deficit, no non-compliant port call, and Art. 24 is complied with. -/
def verifierIssues (cbAfterFlex : Int) (nonCompliantCalls : Nat) (art24 : Bool) : Bool :=
  decide (0 ≤ cbAfterFlex) && decide (nonCompliantCalls = 0) && art24

/-- Art. 22(2): where penalties are due, the competent authority issues the document once an
    amount equal to the penalties has been paid. -/
def authorityIssues (penaltiesDue paid : Nat) : Bool := decide (0 < penaltiesDue) &&
  decide (penaltiesDue ≤ paid)

/-- Art. 25(3): enforcement after two or more consecutive periods without a valid document. -/
inductive Enforcement where
  /-- No measure under Art. 25(3). -/
  | none
  /-- Expulsion order by a port State other than the flag State. -/
  | expulsion
  /-- Flag detention by the flag State. -/
  | flagDetention
  deriving DecidableEq, Repr

/-- Art. 25(3): an expulsion order (other measures having failed) or, in the flag State's port,
    a flag detention. -/
def enforcement (consecutiveFailures : Nat) (otherMeasuresFailed portIsFlagState : Bool) :
    Enforcement :=
  if consecutiveFailures < 2 then .none
  else if portIsFlagState then .flagDetention
  else if otherMeasuresFailed then .expulsion
  else .none

/-- Art. 22(1): a verifier never issues a document to a ship in deficit. -/
theorem no_doc_in_deficit {cb : Int} (h : cb < 0) (n : Nat) (a : Bool) :
    verifierIssues cb n a = false := by
  have : decide (0 ≤ cb) = false := by simp; omega
  simp [verifierIssues, this]

/-- Art. 25(3): a single failure never leads to expulsion or detention. -/
theorem one_failure_no_measure (o f : Bool) : enforcement 1 o f = .none := by
  simp [enforcement]

/-! ## Comparison with the ETS maritime scope (reuse of `Climate.Compliance`) -/

/-- Art. 2(1)(a), (b), (d): the shares of energy match the ETS shares of emissions of
    Art. 3ga of Directive 2003/87 (`Climate.Compliance.Ship.scope`) for at-berth,
    intra-Union and third-country voyages, for a ship with no qualifying outermost
    voyages or related port activities. -/
theorem scope_matches_ets (a b c y : Nat) (ice : Bool) :
    EuLaw.Climate.Compliance.Ship.scope { intraEU := a, extraEU := b, atBerth := c, iceClass := ice } y =
      voyageShare .memberState .memberState * a + voyageShare .memberState .thirdCountry * b +
        berthShare .memberState * c := by
  simp [EuLaw.Climate.Compliance.Ship.scope, voyageShare, berthShare]

/-- Art. 2(1): voyage shares are symmetric in the direction of travel. -/
theorem voyageShare_symm (a b : PortKind) : voyageShare a b = voyageShare b a := by
  cases a <;> cases b <;> rfl

/-- Art. 2(1): a voyage share is at most 100 %. -/
theorem voyageShare_le (a b : PortKind) : voyageShare a b ≤ 100 := by
  cases a <;> cases b <;> decide

/-- Art. 2(1)(c): "notwithstanding point (b)", a voyage to an outermost region counts half. -/
theorem outermost_half : voyageShare .memberState .outermost = 50 := rfl

/-- Art. 2(3) to (6): no exemption applies after 31 December 2029. -/
theorem no_exemption_after_2029 (e : Exemption) (d : Date) (h : exemptionEnd < d) :
    e.applies d = false := by
  have : decide (d ≤ exemptionEnd) = false := by
    simp only [decide_eq_false_iff_not]
    intro h2
    exact absurd (Nat.lt_of_lt_of_le h h2) (Nat.lt_irrefl _)
  simp [Exemption.applies, this]

/-- Art. 2(1): the 5 000 GT threshold is strict. -/
theorem threshold_strict : (Ship.mk 5000 .otherCargo true).inScope = false := by decide

end EuLaw.Transport.FuelEUMaritime
