import EuLawLean.AirPassenger.Reg2026_2202

/-!
# Regulation (EU) 2026/2202: extraordinary circumstances

"Art. n" means Article n of Regulation (EC) No 261/2004 as amended by Regulation (EU) 2026/2202
(Art. 1 of the amending act; the Annex is added by its Art. 1, point 24, and Annex I).

* Art. 2, point (r): "extraordinary circumstances" means events which by their nature or origin
  are not inherent in the normal exercise of the activity of the air carrier concerned and are
  beyond its actual control.
* Art. 6c(1): extraordinary circumstances *include, but are not limited to*, the events listed in
  the Annex. The list is non-exhaustive: an unlisted event still qualifies if it meets the
  definition of Art. 2, point (r).
* Art. 6c(2): no compensation only if the carrier proves (burden of proof on the carrier) that
  (i) the cancellation, delay or missed connection was caused by extraordinary circumstances,
  (ii) there is a *direct causal link* between the circumstance and the disruption, and
  (iii) the disruption could not have been avoided even if all reasonable measures had been taken.
  The defence concerns cancellation, delay and missed connections, not denied boarding.
* Art. 7(9): a carrier invoking an extraordinary circumstance must say which Annex point it relies
  on, or, for an unlisted event, give reasons why it should count as extraordinary.

Modelling choices:
* Each Annex point is a constructor; the proviso written into the point ("provided that ...",
  "unless ...", "which does not originate from the carrier") is a field of the constructor.
* "Incompatible with the safe operation of the flight" is a property of the concrete situation
  rather than of the event type, so it is a field of `Circumstance`; it is only checked for the
  points whose wording requires it.
* Point (2)(a) (unruly passengers) is satisfied by any of its three alternatives (unsafe, forcing
  an interruption or deviation, or delaying departure); since an unruly passenger incident that
  touches the flight at all delays its departure or interrupts it, only the "unless the carrier
  caused the behaviour" proviso is checked.
* A carrier that proves nothing is `none : Option Defence`.
-/

namespace EuLaw.AirPassenger.Reg2026_2202

/-- The events of the Annex ("Non-exhaustive list of circumstances considered as extraordinary
    circumstances"), with the provisos written into each point. -/
inductive AnnexEvent where
  /-- (1)(a) natural disasters. -/
  | naturalDisaster
  /-- (1)(b) environmental disasters that do not originate from the operating carrier. -/
  | environmentalDisaster (originatesFromCarrier : Bool)
  /-- (1)(c) meteorological conditions, or damage to the aircraft caused by meteorological events. -/
  | meteorological
  /-- (1)(d) war or insurrection. -/
  | warOrInsurrection
  /-- (1)(e) serious cross-border threats to health within Art. 2(1) or (4) of Reg. 2022/2371. -/
  | crossBorderHealthThreat
  /-- (2)(a) unruly passenger incidents (Montreal Protocol 2014), unless the carrier caused the
      behaviour. -/
  | unrulyPassenger (causedByCarrier : Bool)
  /-- (2)(b) passenger health risks or medical emergencies discovered at short notice before
      departure, or forcing an interruption or deviation of the flight. -/
  | passengerMedical
  /-- (3)(a) damage caused by sabotage or terrorism. -/
  | sabotageOrTerrorism
  /-- (3)(b) security risks or damage caused by other unlawful acts, provided the situation is
      beyond the carrier's actual control. -/
  | otherUnlawfulAct (beyondControl : Bool)
  /-- (3)(c) hidden manufacturing or design defects revealed by the manufacturer or a competent
      authority. -/
  | hiddenDefect
  /-- (3)(d) air traffic management or airport capacity restrictions, airspace or runway closures
      by the authorities, provided the decision was beyond the carrier's actual control. -/
  | atmRestriction (beyondControl : Bool)
  /-- (3)(e) partial or full unscheduled airport closure, general airport system failure, power
      outage, communications collapse, or activation of the airport contingency plan. -/
  | airportClosure
  /-- (3)(f) generalised breakdown of the refuelling system, provided it is not intrinsically
      linked to the operation of the aircraft and is beyond the carrier's actual control. -/
  | refuellingBreakdown (linkedToAircraft : Bool) (beyondControl : Bool)
  /-- (3)(g) strikes at essential service providers (airport, air navigation, groundhandling not
      effectively chosen by the carrier), provided beyond the actual control of the carrier or
      its group. -/
  | serviceProviderStrike (beyondControl : Bool)
  /-- (3)(h) strikes at the operating carrier, provided they originate from demands that only
      public authorities can satisfy. -/
  | carrierStrike (onlyPublicAuthorityDemands : Bool)
  /-- (3)(i) damage to the aircraft caused by third parties for whom the carrier is not
      responsible, by animals (e.g. bird strikes) or by foreign objects. -/
  | thirdPartyDamage (carrierResponsible : Bool)
  /-- (3)(j) contaminated runway, provided the contamination does not originate from the carrier. -/
  | contaminatedRunway (originatesFromCarrier : Bool)
  /-- (3)(k) after departure, serious health risks or medical emergencies of a crew member
      forcing an interruption or deviation of the flight. -/
  | crewMedicalAfterDeparture
  /-- (3)(l) operational shortcomings of airport essential service providers, provided the
      carrier could not exercise effective control over them. -/
  | serviceProviderShortcoming (carrierHadEffectiveControl : Bool)
  deriving DecidableEq, Repr

namespace AnnexEvent

/-- The points of the Annex that require the event to be "incompatible with the safe operation of
    the flight" (point (3)(e): "with the scheduled and safe operation"). -/
def requiresSafetyImpact : AnnexEvent → Bool
  | naturalDisaster | environmentalDisaster _ | meteorological | warOrInsurrection
  | crossBorderHealthThreat | sabotageOrTerrorism | otherUnlawfulAct _ | hiddenDefect
  | airportClosure | thirdPartyDamage _ | contaminatedRunway _ => true
  | unrulyPassenger _ | passengerMedical | atmRestriction _ | refuellingBreakdown _ _
  | serviceProviderStrike _ | carrierStrike _ | crewMedicalAfterDeparture
  | serviceProviderShortcoming _ => false

/-- The proviso written into the Annex point is met. -/
def provisoMet : AnnexEvent → Bool
  | environmentalDisaster fromCarrier => !fromCarrier
  | unrulyPassenger causedByCarrier => !causedByCarrier
  | otherUnlawfulAct beyondControl => beyondControl
  | atmRestriction beyondControl => beyondControl
  | refuellingBreakdown linked beyondControl => !linked && beyondControl
  | serviceProviderStrike beyondControl => beyondControl
  | carrierStrike publicDemands => publicDemands
  | thirdPartyDamage responsible => !responsible
  | contaminatedRunway fromCarrier => !fromCarrier
  | serviceProviderShortcoming effectiveControl => !effectiveControl
  | naturalDisaster | meteorological | warOrInsurrection | crossBorderHealthThreat
  | passengerMedical | sabotageOrTerrorism | hiddenDefect | airportClosure
  | crewMedicalAfterDeparture => true

end AnnexEvent

/-- The event invoked by the carrier. -/
inductive Event where
  /-- An event on the Annex list (Art. 6c(1)). -/
  | annex (e : AnnexEvent)
  /-- An unlisted event (Art. 6c(1): the list is non-exhaustive), tested against the definition
      of Art. 2, point (r). -/
  | other (notInherentInNormalActivity : Bool) (beyondActualControl : Bool)
  deriving DecidableEq, Repr

/-- The event and the concrete situation in which it occurred. -/
structure Circumstance where
  event : Event
  /-- The event was incompatible with the safe operation of the flight. -/
  unsafeForFlight : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2, point (r), Art. 6c(1) and the Annex: whether the circumstance is extraordinary. -/
def isExtraordinary (c : Circumstance) : Bool :=
  match c.event with
  | .annex e => e.provisoMet && (!e.requiresSafetyImpact || c.unsafeForFlight)
  | .other notInherent beyondControl => notInherent && beyondControl

/-- What the carrier proves under Art. 6c(2). -/
structure Defence where
  circumstance : Circumstance
  /-- A direct causal link between the circumstance and the disruption to the flight. -/
  directCausalLink : Bool
  /-- The disruption could not have been avoided even if all reasonable measures had been taken. -/
  allReasonableMeasures : Bool
  deriving DecidableEq, Repr

/-- Art. 6c(2): the three conditions of the defence. -/
def Defence.holds (d : Defence) : Bool :=
  isExtraordinary d.circumstance && d.directCausalLink && d.allReasonableMeasures

/-- The burden of proof is on the carrier: no proof, no defence. -/
def defenceHolds : Option Defence → Bool
  | none => false
  | some d => d.holds

/-- Art. 7(9): an unlisted event needs reasons why it should be considered extraordinary;
    a listed one only needs the Annex point. -/
def mustGiveReasons : Event → Bool
  | .annex _ => false
  | .other _ _ => true

/-- Compensation under Art. 7, with the Art. 6c(2) defence as actually proved by the carrier.
    (`compensation` in `Reg2026_2202.lean` ignores the defence for denied boarding.) -/
def compensationWithDefence (f : Flight) (dis : Disruption) (d : Option Defence)
    (reduced : Bool := false) : Euros :=
  compensation f dis (defenceHolds d) reduced

/-! ## Theorems -/

/-- Without a direct causal link, there is no defence, however extraordinary the event. -/
theorem no_defence_without_causal_link (d : Defence) (h : d.directCausalLink = false) :
    d.holds = false := by
  simp [Defence.holds, h]

/-- If the carrier did not take all reasonable measures, there is no defence. -/
theorem no_defence_without_reasonable_measures (d : Defence)
    (h : d.allReasonableMeasures = false) : d.holds = false := by
  simp [Defence.holds, h]

/-- Every point of the Annex whose proviso is met is an extraordinary circumstance when it made
    the flight unsafe. -/
theorem annex_listed_is_extraordinary (e : AnnexEvent) (h : e.provisoMet = true) :
    isExtraordinary ⟨.annex e, true⟩ = true := by
  simp [isExtraordinary, h]

/-- Points without a safety condition qualify even if the flight could have been operated safely
    (e.g. an air traffic control restriction decided by the authorities). -/
theorem annex_no_safety_needed (e : AnnexEvent) (h1 : e.provisoMet = true)
    (h2 : e.requiresSafetyImpact = false) : isExtraordinary ⟨.annex e, false⟩ = true := by
  simp [isExtraordinary, h1, h2]

/-- Annex point (3)(h): a strike of the carrier's own staff over demands the carrier itself can
    satisfy (e.g. pay) is never extraordinary. -/
theorem own_staff_strike_not_extraordinary (s : Bool) :
    isExtraordinary ⟨.annex (.carrierStrike false), s⟩ = false := by
  cases s <;> rfl

/-- The list is non-exhaustive (Art. 6c(1)): an unlisted event meeting the definition of
    Art. 2, point (r), is extraordinary. -/
theorem unlisted_can_be_extraordinary (s : Bool) :
    isExtraordinary ⟨.other true true, s⟩ = true := by
  cases s <;> rfl

/-- Art. 6c(2) concerns cancellation, delay and missed connection only: whatever the carrier
    proves, denied boarding compensation is unaffected. -/
theorem defence_irrelevant_for_denied_boarding (f : Flight) (d : Option Defence) (r : Bool) :
    compensationWithDefence f .deniedBoarding d r = compensationWithDefence f .deniedBoarding none r :=
  rfl

/-- A defence that holds removes compensation for delay and cancellation. -/
theorem defence_removes_compensation (f : Flight) (dis : Disruption) (d : Defence) (r : Bool)
    (hdis : dis ≠ .deniedBoarding) (hd : d.holds = true) :
    compensationWithDefence f dis (some d) r = 0 := by
  cases dis with
  | deniedBoarding => exact absurd rfl hdis
  | delay _ => simp [compensationWithDefence, defenceHolds, hd, compensation]
  | cancellation _ _ => simp [compensationWithDefence, defenceHolds, hd, compensation]

/-- A defence that fails changes nothing. -/
theorem failed_defence_same_as_none (f : Flight) (dis : Disruption) (d : Defence) (r : Bool)
    (hd : d.holds = false) :
    compensationWithDefence f dis (some d) r = compensationWithDefence f dis none r := by
  simp [compensationWithDefence, defenceHolds, hd]

end EuLaw.AirPassenger.Reg2026_2202
