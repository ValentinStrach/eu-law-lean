import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.GDPR.Breach
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.EASA

/-!
# Regulation (EU) No 996/2010: investigation and prevention of accidents and incidents in civil aviation

Source: Regulation (EU) No 996/2010 of the European Parliament and of the Council of 20 October 2010
on the investigation and prevention of accidents and incidents in civil aviation and repealing
Directive 94/56/EC, OJ L 295, 12.11.2010, p. 35, ELI <http://data.europa.eu/eli/reg/2010/996/oj>,
CELEX 32010R0996.

Version used: the consolidated text 02010R0996-20240519, retrieved from CELLAR. It includes the
three amending acts recorded by CELLAR: Regulation (EU) No 376/2014 (M1, OJ L 122, 24.4.2014,
p. 18), which deleted Art. 19; Regulation (EU) 2018/1139 (M2, OJ L 212, 22.8.2018, p. 1), which
replaced Art. 5; and Regulation (EU) 2024/1230 (M3, OJ L, 2024/1230, 29.4.2024), which deleted
Art. 4(5). No amending act is recorded after Regulation 2024/1230, so the consolidated text is
complete. Pending proposals were not checked against their text; none is modelled.

The scope of Art. 5 is tied to Regulation (EU) 2018/1139, and the unmanned derogation of
Art. 5(5) to the routes of Art. 56(1) and (5) of that Regulation, reused from `Transport.EASA`
(`UASRoute`). Deadlines in days, weeks and months use Regulation 1182/71
(`Reg1182_71.periodEnd`, with a list of public holidays); the two hours of Art. 20(1)(a) use the
hour rule of Art. 3(1) and 3(2)(a) of that Regulation (`GDPR.Breach.hourPeriodEnd`), with times
in minutes on a common time scale.

Case law: CELLAR links one judgment, C-451/22 (18 January 2024), whose operative part (read in
this run) interprets Art. 15 of Regulation 376/2014, not this Regulation; it is not modelled here.

## Checked figures and rules

* Art. 2(1): accident, with the three limbs (a) fatal or serious injury from being in the
  aircraft, direct contact or jet blast, except natural causes, self-inflicted or inflicted by
  others, and stowaways outside the normal areas; (b) damage or structural failure, except the
  listed minor damage; (c) missing or completely inaccessible; time window from boarding to
  disembarkation (manned) or from ready to move to rest with the propulsion shut down (unmanned).
* Art. 2(5): fatal injury, death within 30 days of the date of the accident.
* Art. 2(7) and (16): incident and serious incident (high probability of an accident), Annex: 16
  non-exhaustive examples.
* Art. 2(11): the persons involved. Art. 2(17): serious injury, (a) hospitalisation for more
  than 48 hours commencing within 7 days, (b) to (f), burns over more than 5 % of the body.
* Art. 3(1)(a) to (d): the four scope links; Art. 3(3): military, customs, police or similar
  services excluded unless the Member State so determines.
* Art. 4(1) to (4) and (6)(a) to (e): permanent, functionally independent authority, no
  instructions, unrestricted authority, extensions without regulatory responsibility, at least
  one investigator able to act as investigator-in-charge. Art. 4(5) deleted.
* Art. 5(1), (2): mandatory investigation of accidents and serious incidents to aircraft under
  Regulation 2018/1139, in the Member State of occurrence or, where the location cannot be
  established, of registration; Art. 5(4): discretionary investigations; Art. 5(5): the
  authority may decide not to investigate (i) unmanned aircraft needing neither certificate nor
  declaration under Art. 56(1) and (5) of Regulation 2018/1139 or (ii) manned aircraft with a
  maximum take-off mass less than or equal to 2 250 kg, in both cases only where no person was
  fatally or seriously injured.
* Art. 7(1): the Network chairman is chosen for 3 years.
* Art. 8(1): EASA and national civil aviation authorities invited if there is no conflict of
  interest, as advisers to the investigator-in-charge (investigations under Art. 5(1) and (2))
  or to the accredited representative (third-country investigations); Art. 8(2)(a) to (e): their
  entitlements, except cockpit voice or image recorder read-outs and activities on causes or
  safety recommendations.
* Art. 9(1): any person involved notifies the authority of the State of Occurrence; Art. 9(2):
  notification of the Commission, EASA, ICAO, the Member States and third countries concerned.
* Art. 10(1): State of Registry, of the Operator, of Design and of Manufacture state whether they
  appoint an accredited representative; Art. 10(2): State of Design representative appointed by
  the Member State of the principal place of business of the type certificate holder.
* Art. 12(1): physical evidence examination without judicial agreement once a reasonable time,
  and not later than 2 weeks following the request, has passed.
* Art. 13(2): no modification of the site pending the investigators, except for safety reasons,
  to assist injured persons or with the express permission of the authorities in control.
* Art. 14(1)(a) to (g): records used only for the safety investigation; Art. 14(2)(a) to (d):
  records also usable for aviation safety improvement; flight data recorder recordings also for
  airworthiness or maintenance, or any purpose when de-identified or disclosed under secure
  procedures; Art. 14(3): disclosure decision by the administration of justice.
* Art. 15(3): factual information released to EASA and national authorities, except Art. 14(1)
  information or where it causes a conflict of interest; Art. 15(5): forwarded to the victims
  and relatives before being made public.
* Art. 16(6): final report if possible within 12 months; Art. 16(7): otherwise an interim
  statement at least at each anniversary; Art. 16(8)(c): copy to the Commission and EASA, or only
  a notification where the report is publicly available electronically.
* Art. 18(1): reply to a safety recommendation within 90 days of receipt of the transmittal
  letter; Art. 18(2): assessment within 60 days of receipt of the reply, with a justification
  where the authority disagrees with a decision to take no action.
* Art. 19: deleted by Regulation 376/2014.
* Art. 20(1): Union airlines (flights to or from the Union) and third-country airlines (flights
  departing from the Union); (a) validated passenger list within two hours of the notification
  of the accident; (b) dangerous goods list immediately; Art. 20(2): three recipients;
  Art. 20(3): emergency contact used only in an accident, never for third parties or commercial
  use; Art. 20(4): names public only after the relatives were informed and if they did not object.
* Art. 21(2): assistance plans compulsory for airlines established in a Member State and
  encouraged for third-country airlines operating in the Union; Art. 21(3): the three Member
  States that may appoint the reference person; Art. 21(4), (5): the special interest expert
  and his or her rights.
* Art. 24: review no later than 3 December 2014. Art. 25: Directive 94/56/EC repealed.
  Art. 26: entry into force on the twentieth day following publication, 2 December 2010.

## Assumptions

1. Art. 2(5) and 2(17)(a): days are counted from the date of the accident (day 0); "within 30
   days" and "within 7 days" include day 30 and day 7.
2. Art. 2(1) and (16): whether the occurrence is associated with the operation of the aircraft
   and falls in the time window is one Boolean input; the minor damage exception of Art. 2(1)(b)
   is a classification input.
3. Art. 5(4): accidents or serious incidents to aircraft under Regulation 2018/1139 that occurred
   in a third country are outside Art. 5 (`Duty.notUnderArt5`); Art. 3(1)(b) to (d) and the
   international standards govern them.
4. Art. 12(1): the investigator may proceed from the day after the last day of the 2 weeks
   (counted under Regulation 1182/71), or earlier when the reasonable time (an input) has passed.
5. Art. 14(1)(e) and 14(2)(c) apply only where the authority concerned so requested; unrequested
   records of those kinds are treated as unprotected by Art. 14.
6. Art. 15(5): forwarding on the same day as publication counts as "before".
7. Art. 16(6), (7): the n-th anniversary is read as the end of a period of 12 n months from the
   occurrence under Regulation 1182/71, so it moves to the next working day like the 12 months of
   Art. 16(6) (the first anniversary and the 12 months then coincide); a statement is required
   at the n-th anniversary when the final report was not made public by the end of that day, and
   any statement released after the previous anniversary (or the occurrence) and by that day
   satisfies it.
8. Art. 18: the reply is "within 90 days" when sent by the end of the period of Regulation
   1182/71, extended to the next working day.
9. Art. 20(1)(a): the hour of the notification does not count (Regulation 1182/71 Art. 3(1)).
10. Art. 5(5): the proviso "where no person has been fatally or seriously injured" is read as
    applying to both limbs (unmanned and light manned aircraft).
11. Art. 25: the repeal of Directive 94/56/EC takes effect on the entry into force of this
    Regulation (Art. 26), as Art. 25 states no other date.

Not modelled: Art. 1 (objectives), Art. 3(2) (other than through Arts. 20 and 21), Art. 5(3)
(extent and procedure set by the authority) and 5(6) (no blame, independence from judicial
proceedings), Art. 6 (assistance and delegation), Art. 7(2) to (7), Art. 11
(status of investigators), Art. 12(2), (3), Art. 13(1), (3), Art. 15(1), (2), (4), Art. 16(1)
to (5), Art. 17, Art. 18(3) to (5), Art. 21(1), (6), Art. 22 and Art. 23; "without delay",
"as soon as possible" and "immediately" are Boolean inputs.
-/

namespace EuLaw.Transport.AirAccidentInvestigation

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (periodEnd Period)

/-! ## Arts. 24 to 26: dates -/

/-- Art. 26: publication in OJ L 295 of 12 November 2010. -/
def published : Date := ⟨2010, 11, 12⟩

/-- Art. 26: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 26: the Regulation entered into force on 2 December 2010. -/
theorem inForce_eq : inForce = ⟨2010, 12, 2⟩ := by decide

/-- Art. 24: review no later than 3 December 2014. -/
def reviewDeadline : Date := ⟨2014, 12, 3⟩

/-- Art. 24: the review date follows the entry into force. -/
theorem inForce_lt_review : inForce < reviewDeadline := by decide

/-- Art. 25: Directive 94/56/EC is repealed from the entry into force of this Regulation. -/
def directive94_56Repealed (d : Date) : Bool := decide (inForce ≤ d)

/-! ## Art. 2: injuries, accidents and serious incidents -/

/-- Art. 2(5) and 2(17): the facts about one injury. -/
structure Injury where
  /-- Art. 2(5): days from the date of the accident to death (`none`: the person survived). -/
  deathAfterDays : Option Nat := none
  /-- Art. 2(17)(a): hours of hospitalisation. -/
  hospitalHours : Nat := 0
  /-- Art. 2(17)(a): days from the injury to the start of hospitalisation. -/
  hospitalStartDays : Nat := 0
  /-- Art. 2(17)(b): a fracture other than a simple fracture of fingers, toes or nose. -/
  qualifyingFracture : Bool := false
  /-- Art. 2(17)(c): lacerations causing severe haemorrhage, nerve, muscle or tendon damage. -/
  severeLaceration : Bool := false
  /-- Art. 2(17)(d): injury to an internal organ. -/
  internalOrgan : Bool := false
  /-- Art. 2(17)(e): second or third degree burns. -/
  severeBurns : Bool := false
  /-- Art. 2(17)(e): body surface burnt, in basis points. -/
  burnSurfaceBp : Nat := 0
  /-- Art. 2(17)(f): verified exposure to infectious substances or harmful radiation. -/
  exposure : Bool := false
  deriving Repr

/-- Art. 2(5): fatal injury, death within 30 days of the date of the accident. -/
def Injury.fatal (i : Injury) : Bool :=
  match i.deathAfterDays with
  | some d => d ≤ 30
  | none => false

/-- Art. 2(17)(a) to (f): serious injury. -/
def Injury.serious (i : Injury) : Bool :=
  (i.hospitalHours > 48 && i.hospitalStartDays ≤ 7) || i.qualifyingFracture ||
    i.severeLaceration || i.internalOrgan || i.severeBurns || i.burnSurfaceBp > 500 || i.exposure

/-- Art. 2(1)(a): how the injury was caused. -/
inductive InjuryCause where
  /-- Art. 2(1)(a), first indent: being in the aircraft. -/
  | inAircraft
  /-- Art. 2(1)(a), second indent: direct contact with the aircraft or detached parts. -/
  | directContact
  /-- Art. 2(1)(a), third indent: direct exposure to jet blast. -/
  | jetBlast
  /-- Art. 2(1)(a), exception: natural causes. -/
  | naturalCauses
  /-- Art. 2(1)(a), exception: self-inflicted. -/
  | selfInflicted
  /-- Art. 2(1)(a), exception: inflicted by other persons. -/
  | inflictedByOthers
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): the three causes that make an injury count. -/
def InjuryCause.counts : InjuryCause → Bool
  | .inAircraft | .directContact | .jetBlast => true
  | _ => false

/-- Art. 2(1)(a): a person injured in the occurrence. -/
structure Casualty where
  /-- Art. 2(5), 2(17): the injury. -/
  injury : Injury
  /-- Art. 2(1)(a): its cause. -/
  cause : InjuryCause
  /-- Art. 2(1)(a): a stowaway hiding outside the areas normally available to passengers and
      crew. -/
  stowawayOutside : Bool := false
  deriving Repr

/-- Art. 2(1)(a): the casualty makes the occurrence an accident. -/
def Casualty.counts (c : Casualty) : Bool :=
  (c.injury.fatal || c.injury.serious) && c.cause.counts && !c.stowawayOutside

/-- Art. 2(1)(b): damage to the aircraft. -/
inductive Damage where
  /-- No damage. -/
  | none
  /-- Art. 2(1)(b), exception: engine damage limited to a single engine, propellers, wing tips
      and the other listed minor damage, hail or bird strike. -/
  | excludedMinor
  /-- Art. 2(1)(b): damage or structural failure adversely affecting structural strength,
      performance or flight characteristics and normally requiring major repair. -/
  | substantial
  deriving DecidableEq, Repr

/-- Art. 2(1), (7) and (16): the facts about an occurrence. -/
structure Occurrence where
  /-- Art. 2(1) and (16): associated with the operation of the aircraft and within the time
      window (boarding to disembarkation, or for unmanned aircraft ready to move to rest). -/
  inOperation : Bool := true
  /-- Art. 2(1)(a): the persons injured. -/
  casualties : List Casualty := []
  /-- Art. 2(1)(b): damage. -/
  damage : Damage := .none
  /-- Art. 2(1)(c): the aircraft is missing or completely inaccessible. -/
  missing : Bool := false
  /-- Art. 2(16): circumstances indicating a high probability of an accident. -/
  highProbability : Bool := false
  /-- Art. 2(7): it affects or could affect the safety of operation. -/
  affectsSafety : Bool := false
  deriving Repr

/-- Art. 2(1), (7) and (16): the classes of occurrences. -/
inductive Classification where
  /-- Art. 2(1). -/
  | accident
  /-- Art. 2(16). -/
  | seriousIncident
  /-- Art. 2(7). -/
  | incident
  /-- Neither. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(a) to (c): one of the three limbs of an accident is met. -/
def Occurrence.accidentLimb (o : Occurrence) : Bool :=
  o.casualties.any Casualty.counts || o.damage == .substantial || o.missing

/-- Art. 2(1), (7) and (16): classification. -/
def classify (o : Occurrence) : Classification :=
  if o.inOperation && o.accidentLimb then .accident
  else if o.inOperation && o.highProbability then .seriousIncident
  else if o.affectsSafety || o.highProbability then .incident
  else .other

/-- Art. 3(1) and 5(1): accidents and serious incidents. -/
def Classification.major : Classification → Bool
  | .accident | .seriousIncident => true
  | _ => false

/-- Art. 2(16) and Annex: the examples of serious incidents (guidance, not exhaustive). -/
inductive AnnexExample where
  | nearCollision | cfitMarginallyAvoided | abortedTakeOffClosedRunway | takeOffClosedRunway
  | landingClosedRunway | grossPerformanceFailure | fireOrSmoke | emergencyOxygen
  | structuralFailureOrEngineDisintegration | multipleSystemMalfunctions | crewIncapacitation
  | fuelEmergency | runwayIncursionSeverityA | takeOffOrLandingIncident
  | controlDifficulties | redundantNavigationFailure
  deriving DecidableEq, Repr

/-- Annex: the 16 indents in order. -/
def AnnexExample.all : List AnnexExample :=
  [.nearCollision, .cfitMarginallyAvoided, .abortedTakeOffClosedRunway, .takeOffClosedRunway,
   .landingClosedRunway, .grossPerformanceFailure, .fireOrSmoke, .emergencyOxygen,
   .structuralFailureOrEngineDisintegration, .multipleSystemMalfunctions, .crewIncapacitation,
   .fuelEmergency, .runwayIncursionSeverityA, .takeOffOrLandingIncident, .controlDifficulties,
   .redundantNavigationFailure]

/-- Art. 2(1)(a): a fatal injury inside the aircraft during operation makes an accident. -/
theorem fatal_onboard_accident (o : Occurrence) (c : Casualty) (h1 : o.inOperation = true)
    (h2 : c ∈ o.casualties) (h3 : c.counts = true) : classify o = .accident := by
  have : o.casualties.any Casualty.counts = true := List.any_eq_true.mpr ⟨c, h2, h3⟩
  simp [classify, Occurrence.accidentLimb, h1, this]

/-- Art. 2(1): outside the operation window there is never an accident or serious incident. -/
theorem outside_window_not_major (o : Occurrence) (h : o.inOperation = false) :
    (classify o).major = false := by
  unfold classify
  simp only [h, Bool.false_and, Bool.false_eq_true, ↓reduceIte]
  split <;> rfl

/-- Art. 2(5): a death on day 31 is not a fatal injury. -/
theorem death_day31_not_fatal : (Injury.fatal { deathAfterDays := some 31 }) = false := by decide

/-! ## Art. 3: scope -/

/-- Art. 3(1)(c) and 10(1): the roles of a State in an investigation. -/
inductive StateRole where
  /-- State of Registry. -/
  | registry
  /-- State of the Operator. -/
  | operator
  /-- State of Design. -/
  | design
  /-- State of Manufacture. -/
  | manufacture
  /-- State providing information, facilities or experts at the request of the investigating
      State. -/
  | providingAssistance
  deriving DecidableEq, Repr

/-- Art. 3(1) and (3): the facts linking an investigation to the Union. -/
structure ScopeFacts where
  /-- Art. 3(1)(a): occurred in the territory of a Member State. -/
  inMemberState : Bool := false
  /-- Art. 3(1)(b): aircraft registered in, or operated by an undertaking established in, a
      Member State. -/
  unionAircraft : Bool := false
  /-- Art. 3(1)(b): the investigation is conducted by another State. -/
  investigatedElsewhere : Bool := false
  /-- Art. 3(1)(c): roles giving a Member State a right to an accredited representative. -/
  memberStateRoles : List StateRole := []
  /-- Art. 3(1)(d): a Member State with a special interest is permitted to appoint an expert. -/
  specialInterestExpert : Bool := false
  /-- Art. 3(3): aircraft engaged in military, customs, police or similar services. -/
  stateService : Bool := false
  /-- Art. 3(3) and 5(4): the Member State determines that the Regulation applies. -/
  stateServiceOptIn : Bool := false
  deriving Repr

/-- Art. 3(1) and (3): the Regulation applies to the safety investigation. -/
def inScope (c : Classification) (f : ScopeFacts) : Bool :=
  c.major &&
    (f.inMemberState || (f.unionAircraft && !f.inMemberState && !f.investigatedElsewhere) ||
      !f.memberStateRoles.isEmpty || f.specialInterestExpert) &&
    (!f.stateService || f.stateServiceOptIn)

/-- Art. 3(3): military, customs or police aircraft are out of scope unless the Member State opts
    in. -/
theorem stateService_excluded (c : Classification) (f : ScopeFacts) (h1 : f.stateService = true)
    (h2 : f.stateServiceOptIn = false) : inScope c f = false := by
  simp [inScope, h1, h2]

/-- Art. 3(1): incidents that are not serious are never in scope. -/
theorem incident_out_of_scope (f : ScopeFacts) : inScope .incident f = false := rfl

/-! ## Art. 4: the safety investigation authority -/

/-- Art. 4(2): the aviation authorities from which the investigation authority is functionally
    independent. -/
inductive AviationFunction where
  | airworthiness | certification | flightOperation | maintenance | licensing
  | airTrafficControl | aerodromeOperation
  deriving DecidableEq, Repr

/-- Art. 4(1) to (4) and (6): the features of a national safety investigation authority. -/
structure Authority where
  /-- Art. 4(1): permanent. -/
  permanent : Bool := true
  /-- Art. 4(1): able to conduct a full investigation, alone or through agreements. -/
  fullCapability : Bool := true
  /-- Art. 4(2): functions of Art. 4(2) on which the authority depends. -/
  dependentOn : List AviationFunction := []
  /-- Art. 4(2): depends on another party whose interests could conflict. -/
  conflictingDependence : Bool := false
  /-- Art. 4(3): seeks or takes instructions. -/
  takesInstructions : Bool := false
  /-- Art. 4(3): unrestricted authority over the conduct of investigations. -/
  unrestrictedAuthority : Bool := true
  /-- Art. 4(4): its extended activities entail regulatory, administrative or standards
      responsibility. -/
  regulatoryResponsibility : Bool := false
  /-- Art. 4(6)(a): head with experience and competence in civil aviation safety. -/
  competentHead : Bool := true
  /-- Art. 4(6)(b): investigators with guarantees of independence. -/
  investigatorStatus : Bool := true
  /-- Art. 4(6)(c): investigators available to act as investigator-in-charge. -/
  investigatorsInCharge : Nat := 1
  /-- Art. 4(6)(d), (e): budget, personnel and facilities. -/
  resources : Bool := true
  deriving Repr

/-- Art. 4(1) to (4) and (6): the authority meets the independence and means requirements. -/
def Authority.compliant (a : Authority) : Bool :=
  a.permanent && a.fullCapability && a.dependentOn.isEmpty && !a.conflictingDependence &&
    !a.takesInstructions && a.unrestrictedAuthority && !a.regulatoryResponsibility &&
    a.competentHead && a.investigatorStatus && a.investigatorsInCharge ≥ 1 && a.resources

/-- Art. 4(2): an authority depending on the licensing authority is not compliant. -/
theorem dependence_not_compliant (a : Authority) (f : AviationFunction) (h : f ∈ a.dependentOn) :
    a.compliant = false := by
  have : a.dependentOn.isEmpty = false := by
    cases hd : a.dependentOn with
    | nil => rw [hd] at h; cases h
    | cons _ _ => rfl
  simp [Authority.compliant, this]

/-- Art. 4(6)(c): an authority without any investigator able to lead is not compliant. -/
theorem no_investigator_not_compliant (a : Authority) (h : a.investigatorsInCharge = 0) :
    a.compliant = false := by
  simp [Authority.compliant, h]

/-! ## Art. 5: obligation to investigate -/

/-- Art. 5(1), (2): where the accident or serious incident occurred. -/
inductive Location where
  /-- Art. 5(1): in the territory of a Member State. -/
  | memberState
  /-- In a third country. -/
  | thirdCountry
  /-- Art. 5(2): the location cannot be definitely established as in the territory of any
      State. -/
  | undetermined
  deriving DecidableEq, Repr

/-- Art. 5: the facts that decide the obligation to investigate. -/
structure Case where
  /-- Art. 5(1): Regulation 2018/1139 applies to the aircraft. -/
  under2018_1139 : Bool := true
  /-- Art. 5(1), (2): location. -/
  location : Location := .memberState
  /-- Art. 5(2): registered in a Member State. -/
  registeredInMemberState : Bool := false
  /-- Art. 5(5): unmanned aircraft. -/
  unmanned : Bool := false
  /-- Art. 5(5): route under Art. 56(1) and (5) of Regulation 2018/1139 (unmanned only). -/
  uasRoute : EASA.UASRoute := .none
  /-- Art. 5(5): maximum take-off mass in kg (manned only). -/
  mtomKg : Nat := 0
  /-- Art. 5(5): a person was fatally or seriously injured. -/
  fatalOrSeriousInjury : Bool := false
  deriving Repr

/-- Art. 5: the outcome. -/
inductive Duty where
  /-- Art. 5(1), (2): a safety investigation must be conducted. -/
  | mandatory
  /-- Art. 5(5): the authority may decide not to initiate an investigation. -/
  | mayDecline
  /-- Art. 5(4): the authority may investigate under national legislation. -/
  | discretionary
  /-- Outside Art. 5 (third-country occurrence). -/
  | notUnderArt5
  deriving DecidableEq, Repr

/-- Art. 5(5): the 2 250 kg threshold for manned aircraft. -/
def lightMtomKg : Nat := 2250

/-- Art. 5(5): the derogation conditions. -/
def Case.derogationEligible (c : Case) : Bool :=
  !c.fatalOrSeriousInjury &&
    ((c.unmanned && c.uasRoute == .none) || (!c.unmanned && c.mtomKg ≤ lightMtomKg))

/-- Art. 5(1), (2): the occurrence falls under the mandatory paragraphs. -/
def Case.art5_1_2 (cl : Classification) (c : Case) : Bool :=
  cl.major && c.under2018_1139 &&
    (c.location == .memberState || (c.location == .undetermined && c.registeredInMemberState))

/-- Art. 5(1), (2), (4) and (5): the obligation to investigate. -/
def duty (cl : Classification) (c : Case) : Duty :=
  if c.art5_1_2 cl then (if c.derogationEligible then .mayDecline else .mandatory)
  else if !cl.major || !c.under2018_1139 then
    (if cl == .other then .notUnderArt5 else .discretionary)
  else .notUnderArt5

/-- Art. 5(2): which Member State investigates (`true`: the State of Occurrence, `false`: the
    State of Registry). -/
def Case.investigatedByStateOfOccurrence (c : Case) : Bool := c.location == .memberState

/-- Art. 5(1), (5): a manned aircraft above 2 250 kg must always be investigated. -/
theorem heavy_mandatory (cl : Classification) (c : Case) (h1 : c.art5_1_2 cl = true)
    (h2 : c.unmanned = false) (h3 : c.mtomKg > 2250) : duty cl c = .mandatory := by
  have : c.derogationEligible = false := by
    unfold Case.derogationEligible lightMtomKg
    simp only [h2]
    cases c.fatalOrSeriousInjury <;> simp <;> omega
  simp [duty, h1, this]

/-- Art. 5(5): a fatal or serious injury removes the derogation, whatever the mass. -/
theorem injury_mandatory (cl : Classification) (c : Case) (h1 : c.art5_1_2 cl = true)
    (h2 : c.fatalOrSeriousInjury = true) : duty cl c = .mandatory := by
  simp [duty, h1, Case.derogationEligible, h2]

/-- Art. 5(5): a light aircraft without injuries may be left uninvestigated (the threshold is a
    derogation, not a limit of the obligation). -/
theorem light_mayDecline (cl : Classification) (c : Case) (h1 : c.art5_1_2 cl = true)
    (h2 : c.unmanned = false) (h3 : c.mtomKg ≤ 2250) (h4 : c.fatalOrSeriousInjury = false) :
    duty cl c = .mayDecline := by
  have : c.derogationEligible = true := by
    unfold Case.derogationEligible lightMtomKg
    simp only [h2, h4]
    simp; omega
  simp [duty, h1, this]

/-- Art. 5(5): a certified or declared unmanned aircraft must be investigated. -/
theorem certified_drone_mandatory (cl : Classification) (c : Case) (h1 : c.art5_1_2 cl = true)
    (h2 : c.unmanned = true) (h3 : c.uasRoute ≠ .none) : duty cl c = .mandatory := by
  have : c.derogationEligible = false := by
    simp [Case.derogationEligible, h2, h3]
  simp [duty, h1, this]

/-- Helper for Art. 5(5): the derogation for a manned aircraft is antitone in the mass. -/
theorem derogation_of_heavier (c : Case) (m : Nat) (hm : c.mtomKg ≤ m) (hu : c.unmanned = false)
    (h : Case.derogationEligible { c with mtomKg := m } = true) : c.derogationEligible = true := by
  revert h
  unfold Case.derogationEligible lightMtomKg
  dsimp only
  simp only [hu]
  cases c.fatalOrSeriousInjury <;> simp <;> omega

/-- Art. 5(5): monotone in the mass; if a manned aircraft must be investigated, so must a
    heavier one in the same circumstances. -/
theorem mandatory_mono_mass (cl : Classification) (c : Case) (m : Nat) (hm : c.mtomKg ≤ m)
    (hu : c.unmanned = false) (h : duty cl c = .mandatory) :
    duty cl { c with mtomKg := m } = .mandatory := by
  have ha : Case.art5_1_2 cl { c with mtomKg := m } = c.art5_1_2 cl := rfl
  unfold duty at h ⊢
  rw [ha]
  cases hA : c.art5_1_2 cl
  · simp only [hA, Bool.false_eq_true, ↓reduceIte] at h ⊢
    exact h
  · simp only [hA, ↓reduceIte] at h ⊢
    cases hD : c.derogationEligible
    · cases hD' : Case.derogationEligible { c with mtomKg := m }
      · rfl
      · have := derogation_of_heavier c m hm hu hD'
        rw [hD] at this; cases this
    · rw [hD] at h; cases h

/-- Art. 5(1): non-vacuity, a mandatory investigation exists (an A320 accident in a Member
    State). -/
theorem mandatory_exists : ∃ cl c, duty cl c = .mandatory :=
  ⟨.accident, { mtomKg := 78000 }, by decide⟩

/-! ## Art. 7: the Network -/

/-- Art. 7(1): end of the 3-year term of the Network chairman. -/
def chairmanTermEnd (start : Date) : Date := start.addMonths 36

/-! ## Art. 8: participation of EASA and national civil aviation authorities -/

/-- Art. 8(1)(a), (b): the capacity in which EASA or a national authority participates. -/
inductive Art8Role where
  /-- Art. 8(1)(a): adviser to the investigator-in-charge. -/
  | adviserToInvestigatorInCharge
  /-- Art. 8(1)(b): adviser to the accredited representative in a third-country
      investigation. -/
  | adviserToAccreditedRepresentative
  deriving DecidableEq, Repr

/-- Art. 8(1): the invitation, `none` where there is a conflict of interest or the investigation
    is neither under Art. 5(1), (2) nor a third-country investigation with an accredited
    representative. -/
def art8Invitation (conflictOfInterest underArt5_1_2 thirdCountryWithRepresentative : Bool) :
    Option Art8Role :=
  if conflictOfInterest then none
  else if underArt5_1_2 then some .adviserToInvestigatorInCharge
  else if thirdCountryWithRepresentative then some .adviserToAccreditedRepresentative
  else none

/-- Art. 8(2): investigative activities. -/
inductive Activity where
  /-- Art. 8(2)(a): visit the scene and examine the wreckage. -/
  | visitScene
  /-- Art. 8(2)(b): suggest areas of questioning and obtain witness information. -/
  | questioning
  /-- Art. 8(2)(c): copies of pertinent documents and factual information. -/
  | documents
  /-- Art. 8(2)(d): read-outs of recorded media other than cockpit voice or image recorders. -/
  | flightDataReadOut
  /-- Art. 8(2)(d), exception: cockpit voice or image recorder read-outs. -/
  | cockpitVoiceOrImageReadOut
  /-- Art. 8(2)(e): off-scene examinations, tests, briefings and progress meetings. -/
  | offScene
  /-- Art. 8(2)(e), exception: determination of causes or formulation of recommendations. -/
  | causesOrRecommendations
  deriving DecidableEq, Repr

/-- Art. 8(2): the participant is entitled to take part in the activity. -/
def Activity.art8Entitled : Activity → Bool
  | .cockpitVoiceOrImageReadOut | .causesOrRecommendations => false
  | _ => true

/-- Art. 8(1): a conflict of interest bars any invitation. -/
theorem conflict_no_invitation (u t : Bool) : art8Invitation true u t = none := rfl

/-! ## Arts. 9 and 10: notification and participation of States -/

/-- Art. 2(11): the persons involved, who must notify under Art. 9(1). -/
inductive PersonInvolved where
  | owner | crewMember | operator | maintenanceDesignManufactureOrTraining
  | airTrafficOrAerodromeServices | nationalAuthorityStaff | easaStaff
  deriving DecidableEq, Repr

/-- Art. 9(1): the duty to notify the State of Occurrence (`none`: not a person involved). -/
def mustNotify (p : Option PersonInvolved) (knows : Bool) (c : Classification) : Bool :=
  p.isSome && knows && c.major

/-- Art. 9(2): the bodies notified by the safety investigation authority. -/
inductive Notifiee where
  | commission | easa | icao | memberStatesConcerned | thirdCountriesConcerned
  deriving DecidableEq, Repr

/-- Art. 9(2): all five are notified of every accident and serious incident. -/
def art9_2Notifiees : List Notifiee :=
  [.commission, .easa, .icao, .memberStatesConcerned, .thirdCountriesConcerned]

/-- Art. 10(1): the roles that must say whether they appoint an accredited representative. -/
def StateRole.mustStateIntention : StateRole → Bool
  | .providingAssistance => false
  | _ => true

/-- Art. 10(2): the Member State whose authority appoints the State of Design representative,
    that of the principal place of business of the type certificate holder (aircraft or power
    plant). -/
def stateOfDesignAppointer {MS : Type} (principalPlaceOfTCHolder : MS) : MS :=
  principalPlaceOfTCHolder

/-! ## Arts. 12 and 13: coordination and preservation of evidence -/

/-- Art. 12(1): last day of the 2 weeks for the judicial agreement (Regulation 1182/71). -/
def judicialAgreementLimit (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.weeks 2)

/-- Art. 12(1): the investigator-in-charge may examine evidence that the examination could
    alter without the judicial agreement. -/
def mayExamineWithoutAgreement (hol : List Date) (request today : Date)
    (agreementObtained reasonableTimePassed : Bool) : Bool :=
  !agreementObtained &&
    (reasonableTimePassed || decide (judicialAgreementLimit hol request < today.toDays))

/-- Art. 12(1): the 2 weeks last at least 14 days. -/
theorem judicialLimit_ge (hol : List Date) (request : Date) :
    request.toDays + 14 ≤ judicialAgreementLimit hol request := by
  have := Reg1182_71.lastDay_le_periodEnd hol request (.weeks 2)
  simp only [Period.lastDay] at this
  unfold judicialAgreementLimit
  omega

/-- Art. 12(1): once the 2 weeks are over, the lack of agreement no longer prevents the
    examination. -/
theorem examine_after_limit (hol : List Date) (request today : Date) (r : Bool)
    (h : judicialAgreementLimit hol request < today.toDays) :
    mayExamineWithoutAgreement hol request today false r = true := by
  simp [mayExamineWithoutAgreement, h]

/-- Art. 13(2): a person may modify the site before the investigators arrive. -/
def maySiteBeModified (safetyReasons assistInjured expressPermission : Bool) : Bool :=
  safetyReasons || assistInjured || expressPermission

/-! ## Arts. 14 and 15: protection and communication of information -/

/-- Art. 14(1) and (2): the protected records. -/
inductive Record where
  /-- Art. 14(1)(a): statements taken by the authority. -/
  | statements
  /-- Art. 14(1)(b): identity of persons who gave evidence. -/
  | witnessIdentity
  /-- Art. 14(1)(c): sensitive and personal information, including health. -/
  | sensitivePersonal
  /-- Art. 14(1)(d): notes, drafts, opinions of investigators. -/
  | investigatorMaterial
  /-- Art. 14(1)(e): information from investigators of other States, where so requested. -/
  | foreignInvestigatorInfo
  /-- Art. 14(1)(f): drafts of preliminary or final reports or interim statements. -/
  | draftReports
  /-- Art. 14(1)(g): cockpit voice and image recordings, ATC voice recordings. -/
  | cockpitVoiceAndImage
  /-- Art. 14(2)(a): communications between persons involved in the operation. -/
  | crewCommunications
  /-- Art. 14(2)(b): ATC recordings and transcriptions. -/
  | atcRecordings
  /-- Art. 14(2)(c): covering letters of safety recommendations, where so requested. -/
  | coveringLetters
  /-- Art. 14(2)(d): occurrence reports. -/
  | occurrenceReports
  /-- Art. 14(2), second subparagraph: flight data recorder recordings. -/
  | flightDataRecorder
  deriving DecidableEq, Repr

/-- Art. 14: the paragraph listing the record. -/
def Record.paragraph : Record → Nat
  | .statements | .witnessIdentity | .sensitivePersonal | .investigatorMaterial
  | .foreignInvestigatorInfo | .draftReports | .cockpitVoiceAndImage => 1
  | _ => 2

/-- Art. 14(1)(e) and 14(2)(c): protected only where the authority concerned so requested. -/
def Record.onRequest : Record → Bool
  | .foreignInvestigatorInfo | .coveringLetters => true
  | _ => false

/-- Art. 14: purposes of use. -/
inductive Purpose where
  /-- The safety investigation. -/
  | safetyInvestigation
  /-- Art. 14(2): other purposes aiming at the improvement of aviation safety. -/
  | safetyImprovement
  /-- Art. 14(2), second subparagraph: airworthiness or maintenance. -/
  | airworthinessOrMaintenance
  /-- Any other purpose (judicial, media, commercial). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 14(1) and (2): the use allowed without a disclosure decision. -/
def Record.allows (r : Record) (p : Purpose) (deIdentifiedOrSecure : Bool) : Bool :=
  match r with
  | .flightDataRecorder =>
      deIdentifiedOrSecure || p == .safetyInvestigation || p == .airworthinessOrMaintenance
  | _ =>
      p == .safetyInvestigation || (r.paragraph == 2 && p == .safetyImprovement)

/-- Art. 14(1) to (3): the record may be made available or used for the purpose;
    `disclosureDecision` is the decision of Art. 14(3) by the administration of justice or the
    competent authority. -/
def mayUse (r : Record) (p : Purpose) (requested deIdentifiedOrSecure disclosureDecision : Bool) :
    Bool :=
  (r.onRequest && !requested) || disclosureDecision || r.allows p deIdentifiedOrSecure

/-- Art. 14(1): records of paragraph 1 cannot be used to improve aviation safety in general
    without a disclosure decision (for Art. 14(1)(e), once the request was made). -/
theorem para1_not_for_improvement (r : Record) (h1 : r.paragraph = 1) (d : Bool) :
    mayUse r .safetyImprovement true d false = false := by
  cases r <;> simp_all [mayUse, Record.allows, Record.paragraph, Record.onRequest]

/-- Art. 14(2): records of paragraph 2 (other than flight data) may be used to improve aviation
    safety. -/
theorem para2_for_improvement (r : Record) (h1 : r.paragraph = 2) (hf : r ≠ .flightDataRecorder)
    (q d : Bool) : mayUse r .safetyImprovement q d false = true := by
  cases r <;> simp_all [mayUse, Record.allows, Record.paragraph]

/-- Art. 14(3): a disclosure decision allows any use. -/
theorem decision_allows (r : Record) (p : Purpose) (q d : Bool) : mayUse r p q d true = true := by
  simp [mayUse]

/-- Art. 14: every record may be used for the safety investigation. -/
theorem investigation_always (r : Record) (q d e : Bool) :
    mayUse r .safetyInvestigation q d e = true := by
  cases r <;> simp [mayUse, Record.allows]

/-- Art. 15(3): factual information may be released to EASA and national civil aviation
    authorities. -/
def releasableToAuthorities (r : Option Record) (conflictOfInterest : Bool) : Bool :=
  !conflictOfInterest &&
    match r with
    | some rec => rec.paragraph != 1
    | none => true

/-- Art. 15(5): the information was forwarded to the victims and relatives before it was made
    public. -/
def forwardedFirst (forwarded : Option Date) (madePublic : Date) : Bool :=
  match forwarded with
  | some f => decide (f ≤ madePublic)
  | none => false

/-! ## Art. 16: investigation report -/

/-- Art. 16(6): the 12 months for the final report (a target, "if possible"), with Regulation
    1182/71. -/
def finalReportTarget (hol : List Date) (occurrence : Date) : Nat :=
  periodEnd hol occurrence (.months 12)

/-- Art. 16(7): the n-th anniversary of the accident or serious incident, as a calendar date. -/
def anniversary (occurrence : Date) (n : Nat) : Date := occurrence.addMonths (12 * n)

/-- Art. 16(7): last day for the statement of the n-th anniversary, the end of a period of 12 n
    months under Regulation 1182/71 (Assumption 7). -/
def statementDeadline (hol : List Date) (occurrence : Date) (n : Nat) : Nat :=
  periodEnd hol occurrence (.months (12 * n))

/-- Art. 16(7): an interim statement is required at the n-th anniversary (n ≥ 1), the final
    report not having been made public by then. -/
def interimRequired (hol : List Date) (occurrence : Date) (finalPublished : Option Date)
    (n : Nat) : Bool :=
  decide (1 ≤ n) &&
    match finalPublished with
    | none => true
    | some p => decide (statementDeadline hol occurrence n < p.toDays)

/-- Art. 16(7): the start of the window for the n-th statement (exclusive): the previous
    anniversary, or the occurrence for the first. -/
def statementWindowStart (hol : List Date) (occurrence : Date) (n : Nat) : Nat :=
  if n ≤ 1 then occurrence.toDays else statementDeadline hol occurrence (n - 1)

/-- Art. 16(7): the statements released meet the requirement of the n-th anniversary. -/
def interimMet (hol : List Date) (occurrence : Date) (finalPublished : Option Date)
    (statements : List Date) (n : Nat) : Bool :=
  !interimRequired hol occurrence finalPublished n ||
    statements.any (fun s => decide (statementWindowStart hol occurrence n < s.toDays) &&
      decide (s.toDays ≤ statementDeadline hol occurrence n))

/-- Art. 16(7): the statements meet the requirement at every anniversary up to `upTo`. -/
def interimCompliant (hol : List Date) (occurrence : Date) (finalPublished : Option Date)
    (statements : List Date) (upTo : Nat) : Bool :=
  (List.range upTo).all (fun k => interimMet hol occurrence finalPublished statements (k + 1))

/-- Art. 16(6), (7): the first anniversary ends with the 12 months of Art. 16(6). -/
theorem first_statement_eq_target (hol : List Date) (occ : Date) :
    statementDeadline hol occ 1 = finalReportTarget hol occ := rfl

/-- Art. 16(7): the statement deadline is never before the calendar anniversary. -/
theorem anniversary_le_statementDeadline (hol : List Date) (occ : Date) (n : Nat) :
    (anniversary occ n).toDays ≤ statementDeadline hol occ n :=
  Reg1182_71.lastDay_le_periodEnd hol occ (.months (12 * n))

/-- Art. 16(6), (7): a report made public within the 12 months needs no first statement. -/
theorem report_in_time_no_statement (hol : List Date) (occ p : Date)
    (h : p.toDays ≤ finalReportTarget hol occ) : interimRequired hol occ (some p) 1 = false := by
  have h' : ¬ statementDeadline hol occ 1 < p.toDays := by
    rw [first_statement_eq_target]; omega
  simp [interimRequired, h']

/-- Art. 16(7): while no final report is public, a statement is due at every anniversary. -/
theorem no_report_interim (hol : List Date) (occ : Date) (n : Nat) (h : 1 ≤ n) :
    interimRequired hol occ none n = true := by
  simp [interimRequired, h]

/-- Art. 16(7): no statement is due on the day of the occurrence itself. -/
theorem no_interim_at_zero (hol : List Date) (occ : Date) (p : Option Date) :
    interimRequired hol occ p 0 = false := by
  simp [interimRequired]

/-- Art. 16(8)(c): how the Commission and EASA receive the final report. -/
inductive Transmission where
  /-- A copy of the report and recommendations. -/
  | copy
  /-- Only a notification, the report being publicly available electronically. -/
  | notification
  deriving DecidableEq, Repr

/-- Art. 16(8)(c): the transmission to the Commission and EASA. -/
def commissionTransmission (publicElectronically : Bool) : Transmission :=
  if publicElectronically then .notification else .copy

/-! ## Art. 18: follow-up to safety recommendations -/

/-- Art. 18(1): last day for the addressee's reply, 90 days from receipt of the letter. -/
def replyDeadline (hol : List Date) (letterReceived : Date) : Nat :=
  periodEnd hol letterReceived (.days 90)

/-- Art. 18(2): last day for the authority's assessment, 60 days from receipt of the reply. -/
def assessmentDeadline (hol : List Date) (replyReceived : Date) : Nat :=
  periodEnd hol replyReceived (.days 60)

/-- Art. 18(1): the reply was sent in time. -/
def replyOnTime (hol : List Date) (letterReceived sent : Date) : Bool :=
  decide (sent.toDays ≤ replyDeadline hol letterReceived)

/-- Art. 18(2): the authority must justify its position. -/
def justificationRequired (replyAdequate noActionTaken : Bool) : Bool :=
  !replyAdequate && noActionTaken

/-- Art. 18(1): the addressee has at least 90 days. -/
theorem reply_ge_90 (hol : List Date) (r : Date) : r.toDays + 90 ≤ replyDeadline hol r :=
  Reg1182_71.days_le_periodEnd hol r 90

/-- Art. 18(2): the authority has at least 60 days. -/
theorem assessment_ge_60 (hol : List Date) (r : Date) :
    r.toDays + 60 ≤ assessmentDeadline hol r :=
  Reg1182_71.days_le_periodEnd hol r 60

/-- Art. 18(1): a later receipt never shortens the reply period. -/
theorem replyDeadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    replyDeadline hol a ≤ replyDeadline hol b :=
  Reg1182_71.periodEnd_days_mono h hol 90

/-- Art. 18(1): a reply within 90 calendar days is always on time. -/
theorem reply_within_90 (hol : List Date) (r s : Date) (h : s.toDays ≤ r.toDays + 90) :
    replyOnTime hol r s = true := by
  have := reply_ge_90 hol r
  unfold replyOnTime
  exact decide_eq_true (by omega)

/-! ## Art. 20: persons and dangerous goods on board -/

/-- Art. 20(1): the airline. -/
inductive Airline where
  /-- A Union airline. -/
  | union
  /-- A third-country airline. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 20(1): the airline must have the list procedures for the flight. -/
def art20Applies (a : Airline) (departsFromUnion arrivesInUnion : Bool) : Bool :=
  match a with
  | .union => departsFromUnion || arrivesInUnion
  | .thirdCountry => departsFromUnion

/-- Art. 20(1)(a): first minute after the two hours from the notification of the accident. -/
def passengerListDeadline (notifiedAt : Nat) : Nat := GDPR.Breach.hourPeriodEnd 2 notifiedAt

/-- Art. 20(1)(a): the validated list was produced in time (times in minutes). -/
def passengerListOnTime (notifiedAt producedAt : Nat) : Bool :=
  decide (producedAt < passengerListDeadline notifiedAt)

/-- Art. 20(1)(a): a list produced within 120 minutes of clock time is on time. -/
theorem within_two_hours (t p : Nat) (h : p ≤ t + 120) : passengerListOnTime t p = true := by
  unfold passengerListOnTime passengerListDeadline GDPR.Breach.hourPeriodEnd
  exact decide_eq_true (by omega)

/-- Art. 20(1)(a): the deadline never exceeds three hours of clock time (the hour of the
    notification does not count). -/
theorem passengerListDeadline_le (t : Nat) : passengerListDeadline t ≤ t + 180 := by
  unfold passengerListDeadline GDPR.Breach.hourPeriodEnd; omega

/-- Art. 20(1): a third-country airline's flight arriving in the Union is not covered. -/
theorem thirdCountry_arrival_not_covered : art20Applies .thirdCountry false true = false := rfl

/-- Art. 20(2): recipients of the lists. -/
inductive ListRecipient where
  | investigationAuthority | relativesLiaisonAuthority | medicalUnits
  deriving DecidableEq, Repr

/-- Art. 20(2): the recipients (medical units only where necessary). -/
def listRecipients (medicalNeed : Bool) : List ListRecipient :=
  [.investigationAuthority, .relativesLiaisonAuthority] ++ (if medicalNeed then [.medicalUnits] else [])

/-- Art. 20(3): use of the emergency contact given by a traveller. -/
def contactUseAllowed (accident toThirdParty commercial : Bool) : Bool :=
  accident && !toThirdParty && !commercial

/-- Art. 20(4): the name of a person on board may be made public. -/
def namePublishable (relativesInformed relativesObjected : Bool) : Bool :=
  relativesInformed && !relativesObjected

/-! ## Art. 21: assistance to victims and relatives -/

/-- Art. 21(2): the assistance plan of an airline. -/
inductive PlanDuty where
  /-- Compulsory (established in a Member State, audited by it). -/
  | compulsory
  /-- Encouraged (third-country airline operating in the Union). -/
  | encouraged
  /-- No rule. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 21(2): the assistance plan duty. -/
def planDuty (establishedInMemberState operatesInUnion : Bool) : PlanDuty :=
  if establishedInMemberState then .compulsory
  else if operatesInUnion then .encouraged
  else .none

/-- Art. 21(3): a Member State may provide for the reference person. -/
def mayAppointReferencePerson (investigating airlineEstablished manyNationalsOnBoard : Bool) :
    Bool :=
  investigating || airlineEstablished || manyNationalsOnBoard

/-- Art. 21(4), (5): the rights of the special interest expert. -/
inductive ExpertRight where
  | visitScene | factualInformation | finalReportCopy | identificationAssistance
  | survivorMeetings
  deriving DecidableEq, Repr

/-- Art. 21(4): a State (Member State or third country) may appoint an expert. -/
def mayAppointExpert (citizensKilledOrSeriouslyInjured accidentInMemberState : Bool) : Bool :=
  citizensKilledOrSeriouslyInjured && accidentInMemberState

/-- Art. 21(4), (5): the rights of an appointed expert. -/
def expertRights (appointed : Bool) : List ExpertRight :=
  if appointed then
    [.visitScene, .factualInformation, .finalReportCopy, .identificationAssistance,
      .survivorMeetings]
  else []

end EuLaw.Transport.AirAccidentInvestigation
