import EuLawLean.AirPassenger.Reg261.Care
import EuLawLean.AirPassenger.Reg261.Rerouting

/-!
# Regulation (EC) No 261/2004, Article 5(3): extraordinary circumstances

Art. 5(3): the carrier need not pay Art. 7 compensation if it proves that the cancellation is
caused by extraordinary circumstances which could not have been avoided even if all reasonable
measures had been taken. Recital 14 lists political instability, meteorological conditions
incompatible with the flight, security risks, unexpected flight safety shortcomings and strikes
that affect the operation of a carrier. Through *Sturgeon* the defence also covers long delay.

The defence has three conditions, all for the carrier to prove:
1. the event is an extraordinary circumstance: by its nature or origin not inherent in the normal
   exercise of the carrier's activity and beyond its actual control (C-549/07
   *Wallentin-Hermann*, ECLI:EU:C:2008:771);
2. it caused the cancellation or delay (for an event on a previous rotation of the same aircraft,
   a direct causal link: C-74/19 *LE v TAP*, ECLI:EU:C:2020:460, point 2);
3. it could not have been avoided even with all reasonable measures (including, once it occurred,
   a reasonable rerouting: *LE v TAP*, point 3).

`Cause` lists situations classified by the Court of Justice; each carries its reference.
Classification is by the operative part of each judgment, verified on EUR-Lex.

The defence only removes compensation. It never touches care (C-12/11 *McDonagh*,
ECLI:EU:C:2013:43) nor Art. 8 reimbursement or rerouting: `assess` below computes them without
looking at the cause, and the theorems state it.
-/

namespace EuLaw.AirPassenger.Reg261

/-- A judgment of the Court of Justice. -/
structure CaseRef where
  number : String
  name : String
  ecli : String
  deriving DecidableEq, Repr

def wallentinHermann : CaseRef :=
  ⟨"C-549/07", "Wallentin-Hermann v Alitalia", "ECLI:EU:C:2008:771"⟩
def mcDonagh : CaseRef := ⟨"C-12/11", "McDonagh v Ryanair", "ECLI:EU:C:2013:43"⟩
def vanDerLans : CaseRef := ⟨"C-257/14", "van der Lans v KLM", "ECLI:EU:C:2015:618"⟩
def peskova : CaseRef := ⟨"C-315/15", "Peskova and Peska v Travel Service", "ECLI:EU:C:2017:342"⟩
def kruesemann : CaseRef :=
  ⟨"C-195/17 and others", "Kruesemann and Others v TUIfly", "ECLI:EU:C:2018:258"⟩
def germanwingsPauels : CaseRef := ⟨"C-501/17", "Germanwings v Pauels", "ECLI:EU:C:2019:288"⟩
def moens : CaseRef := ⟨"C-159/18", "Moens v Ryanair", "ECLI:EU:C:2019:535"⟩
def leTap : CaseRef :=
  ⟨"C-74/19", "LE v Transportes Aereos Portugueses", "ECLI:EU:C:2020:460"⟩
def airhelpSas : CaseRef :=
  ⟨"C-28/20", "Airhelp v Scandinavian Airlines System", "ECLI:EU:C:2021:226"⟩
def kuSata : CaseRef := ⟨"C-308/21", "KU and Others v SATA International", "ECLI:EU:C:2022:533"⟩

/-- Causes of a cancellation or delay, as classified by the Court. -/
inductive Cause where
  /-- Technical problem from the operation or maintenance of the aircraft, including an
      unexpected failure not detected in maintenance: not extraordinary (*Wallentin-Hermann*,
      point 1; *van der Lans*). -/
  | technicalProblem
  /-- Hidden manufacturing defect affecting flight safety, revealed by the manufacturer or a
      competent authority for the fleet: extraordinary (*Wallentin-Hermann*, para. 26;
      *van der Lans*, para. 38). -/
  | hiddenManufacturingDefect
  /-- Damage to the aircraft by sabotage or terrorism: extraordinary (same paragraphs). -/
  | sabotageOrTerrorism
  /-- Collision with a bird: extraordinary (*Peskova*, point 1). -/
  | birdStrike
  /-- "Wildcat strike": spontaneous sick leave of crew after a surprise restructuring
      announcement: not extraordinary (*Kruesemann*). -/
  | wildcatStrike
  /-- Lawful strike of the carrier's own staff called by a trade union: not extraordinary
      (*Airhelp v SAS*). -/
  | ownStaffUnionStrike
  /-- Petrol on a runway, causing its closure: extraordinary unless it comes from an aircraft of
      the carrier itself (*Moens*, point 1; point 2 adds that it could not have been avoided). -/
  | runwayFuelSpill (fromCarrierAircraft : Bool)
  /-- Generalised breakdown of fuel supply: extraordinary where the airport is responsible for
      the refuelling system (*KU v SATA*). -/
  | fuelSupplyFailure (airportResponsible : Bool)
  /-- Unruly passenger justifying a diversion: extraordinary unless the carrier contributed to
      the behaviour or ignored warning signs (*LE v TAP*, point 1). -/
  | unrulyPassenger (carrierContributedOrIgnoredSigns : Bool)
  /-- Tyre damaged by a foreign object (loose debris) on the runway: extraordinary
      (*Germanwings v Pauels*). -/
  | runwayDebrisTyreDamage
  /-- Closure of airspace after a volcanic eruption: extraordinary (*McDonagh*, point 1). -/
  | volcanicAirspaceClosure
  /-- A cause that hit a previous flight of the same aircraft: the carrier may rely on it if
      there is a direct causal link with this flight's delay or cancellation (*LE v TAP*,
      point 2). -/
  | previousRotation (cause : Cause) (directCausalLink : Bool)
  deriving Repr

/-- Condition 1 (and, for `previousRotation`, condition 2) of the defence. -/
def Cause.isExtraordinary : Cause → Bool
  | .technicalProblem => false
  | .hiddenManufacturingDefect => true
  | .sabotageOrTerrorism => true
  | .birdStrike => true
  | .wildcatStrike => false
  | .ownStaffUnionStrike => false
  | .runwayFuelSpill fromCarrier => !fromCarrier
  | .fuelSupplyFailure airport => airport
  | .unrulyPassenger contributed => !contributed
  | .runwayDebrisTyreDamage => true
  | .volcanicAirspaceClosure => true
  | .previousRotation c link => link && c.isExtraordinary

/-- The judgment classifying each cause. -/
def Cause.reference : Cause → CaseRef
  | .technicalProblem => wallentinHermann
  | .hiddenManufacturingDefect => wallentinHermann
  | .sabotageOrTerrorism => wallentinHermann
  | .birdStrike => peskova
  | .wildcatStrike => kruesemann
  | .ownStaffUnionStrike => airhelpSas
  | .runwayFuelSpill _ => moens
  | .fuelSupplyFailure _ => kuSata
  | .unrulyPassenger _ => leTap
  | .runwayDebrisTyreDamage => germanwingsPauels
  | .volcanicAirspaceClosure => mcDonagh
  | .previousRotation _ _ => leTap

/-- Art. 5(3): the defence applies when the cause is extraordinary and the carrier proves it took
    all reasonable measures (condition 3). In *Moens* (point 2) the Court held that condition met
    for petrol on the runway; that is left to the caller (pass `true`). -/
def defenceApplies (cause : Cause) (reasonableMeasuresTaken : Bool) : Bool :=
  cause.isExtraordinary && reasonableMeasuresTaken

/-- Everything a passenger is owed for an event. -/
structure Outcome where
  compensation : Euros
  article8 : List Article8Option
  care : Care
  deriving DecidableEq, Repr

/-- The passenger's rights, given the cause invoked by the carrier (if any) and whether it took
    all reasonable measures. -/
def assess (f : Flight) (ev : Event) (cause : Option Cause) (reasonableMeasuresTaken : Bool) :
    Outcome :=
  let defence := match cause with
    | none => false
    | some c => defenceApplies c reasonableMeasuresTaken
  { compensation := ev.compensation f defence
    article8 := article8Options f ev
    care := care f ev }

/-! ## Theorems -/

/-- *McDonagh*: extraordinary circumstances never remove the right to care. -/
theorem defence_keeps_care (f : Flight) (ev : Event) (c : Option Cause) (r : Bool) :
    (assess f ev c r).care = care f ev := rfl

/-- Extraordinary circumstances never remove reimbursement or rerouting (Art. 5(1)(a) and
    Art. 5(3) only exempt from Art. 7). -/
theorem defence_keeps_article8 (f : Flight) (ev : Event) (c : Option Cause) (r : Bool) :
    (assess f ev c r).article8 = article8Options f ev := rfl

/-- Without reasonable measures the defence fails, whatever the cause. -/
theorem defence_needs_reasonable_measures (c : Cause) : defenceApplies c false = false := by
  simp [defenceApplies]

/-- Without reasonable measures, the passenger gets the full compensation, as if no
    extraordinary circumstance had been invoked. -/
theorem compensation_without_measures (f : Flight) (ev : Event) (c : Option Cause) :
    (assess f ev c false).compensation = (assess f ev none false).compensation := by
  cases c <;> simp [assess, defenceApplies]

/-- A cause that is not extraordinary never exempts the carrier. -/
theorem ordinary_cause_no_defence (c : Cause) (r : Bool) (h : c.isExtraordinary = false) :
    defenceApplies c r = false := by
  simp [defenceApplies, h]

/-- Without a direct causal link, an event on a previous rotation is no defence. -/
theorem previousRotation_needs_link (c : Cause) (r : Bool) :
    defenceApplies (.previousRotation c false) r = false := by
  simp [defenceApplies, Cause.isExtraordinary]

private theorem compensation_defence_le (f : Flight) (dis : Disruption) (e : Bool) :
    Reg261.compensation f dis e ≤ Reg261.compensation f dis false := by
  cases dis <;> cases e <;> simp [Reg261.compensation] <;> split <;> simp

/-- The defence never increases compensation. -/
theorem defence_le (f : Flight) (ev : Event) (c : Option Cause) (r : Bool) :
    (assess f ev c r).compensation ≤ (assess f ev none r).compensation := by
  simp only [assess, Event.compensation]
  split
  · exact Nat.le_refl _
  · exact compensation_defence_le _ _ _

end EuLaw.AirPassenger.Reg261
