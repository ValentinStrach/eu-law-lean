import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.GDPR.Breach

/-!
# Regulation (EC) No 300/2008: common rules in the field of civil aviation security

Source: Regulation (EC) No 300/2008 of the European Parliament and of the Council of 11 March
2008 on common rules in the field of civil aviation security and repealing Regulation (EC)
No 2320/2002, OJ L 97, 9.4.2008, p. 72, ELI <http://data.europa.eu/eli/reg/2008/300/oj>,
CELEX 32008R0300.

Version used: the CELLAR consolidated version 02008R0300-20260802, which incorporates
Commission Regulation (EU) No 18/2010 (M1, replacing Annex I), Regulation (EU) 2024/1689 (M2,
the AI Act, adding the last subparagraph of Art. 4(3)) and Commission Regulation (EU) 2026/247
(M3, adding Annex II, the common specifications for the national quality control programme).
CELLAR records no later amending act. Pending proposals were not checked against their text;
none is modelled.

The detailed measures of Art. 4(3) (Commission Implementing Regulation (EU) 2015/1998 and its
predecessors) are not modelled: this module covers the basic act and its two Annexes only.

Reuse: dates and periods from `EuLaw.Time` and Regulation 1182/71, entry into force from
`EuLaw.Institutions.OfficialJournal.entryIntoForce`, hour periods (with the hour of the event
not counted) from `EuLaw.GDPR.Breach.hourPeriodEnd`. The airport types of
`EuLaw.Aviation.GroundHandling` count "passenger movements" under Directive 96/67, while
Annex II point 1.1(1) here counts "annual traffic volume" (arriving, departing and transit
passengers, transit counted once); and Art. 2(1)(a) applies to parts of airports, so a `Site`
type of its own is defined.

## Checked figures and rules

* Art. 1(2): the two means, common rules and standards, and compliance monitoring.
* Art. 2(1): scope: airports or parts of airports in a Member State not exclusively used for
  military purposes (a); operators providing services there (b); entities applying aviation
  security standards, whether their premises are inside or outside the airport, that provide
  goods or services to or through those airports (c). Art. 2(2): Gibraltar.
* Art. 3: operator (3), entity other than an operator (6), transfer and transit (16), (17),
  potentially disruptive passenger (18), known and account consignors (27), (28), in-flight
  security officer (31).
* Art. 4(1) and Annex I: twelve chapters of common basic standards. Art. 4(4): alternative
  measures justified by the size of the aircraft or the nature, scale or frequency of
  operations or other activities, on a local risk assessment; Member States inform the
  Commission. Art. 4(5): Member States ensure application.
* Art. 5: charges and transfers of security costs designed to recover no more than the costs.
* Art. 6(1): more stringent measures on a risk assessment, in compliance with Union law,
  relevant, objective, non-discriminatory and proportional. Art. 6(2): inform the Commission
  as soon as possible after application; Art. 6(3): not for a given flight on a specific date.
* Art. 7(1): notify measures required by a third country that differ from the common basic
  standards for flights to or over it; Art. 7(3): not if applied under Art. 6 or limited to a
  given flight on a specific date.
* Art. 9: a single appropriate authority where two or more bodies are involved (C-783/23).
* Art. 10: national civil aviation security programme; parts made available in writing on a
  need-to-know basis. Art. 11: national quality control programme (specifications in Annex II).
* Art. 12: airport security programme, always submitted to the appropriate authority.
  Art. 13: air carrier security programme, submitted upon request; Art. 13(3): recognition of a
  Community carrier's programme validated by the licensing State, without prejudice to requests
  on Art. 6 measures and local procedures. Art. 14: entity security programme for entities
  required by the national programme, submitted upon request. Arts. 12 to 14: each includes
  internal quality control provisions.
* Art. 15(1): Member States inform the Commission of all airports serving civil aviation other
  than those covered by Art. 4(4). Art. 15(2): Commission inspections are unannounced; the
  Member State is informed "in good time" before (no figure in hours is in the Regulation).
  Art. 15(3): the report goes to the appropriate authority, then with its answer to the other
  Member States.
* Art. 18: EU classified information: Art. 4(3), 4(4), 6(1) and 7(1) measures if they contain
  sensitive security information; inspection reports and answers under Art. 15(3).
* Art. 19(2): the period of Art. 5(6) of Decision 1999/468/EC is one month.
* Art. 21: effective, proportionate and dissuasive penalties; Annex II points 2.1 and 2.3: the
  graduated approach (advice, formal warning, enforcement notice, sanctions), steps may be
  omitted.
* Art. 22: Commission report on financing no later than 31 December 2008.
* Art. 23: repeal of Regulation (EC) No 2320/2002. Art. 24: entry into force on the 20th day
  after publication (29 April 2008); application from the date in the implementing rules, no
  later than 24 months after entry into force (29 April 2010); Art. 24(3): Arts. 4(2), 4(3),
  4(4), 8, 11(2), 15(1) second subparagraph, 17, 19 and 22 from entry into force.
* Annex I points 1.1(2), 1.2(4), 1.3, 4.1, 4.2(2), 5.1, 5.3(2), 6.1(1), 10(3), 10(4), 11(2).
* Annex II points 6.4 (audit at least every 4 years above 10 million passengers), 7.5 and 7.6
  (inspection of all sets of directly linked measures of Chapters 1 to 6 of Annex I at least
  every 12 months above 2 million, unless audited; otherwise the busiest airport), 12.1,
  Appendix II (six levels), 18.1 (annual report due three months after 31 December), 19.3
  (from 1 January 2028: 24 hours, 72 hours, monthly), 19.13 (statistics due six months after
  31 December).

## Case law (operative part read on CELLAR, 11 December 2026)

* C-783/23, 10 July 2025: Art. 9 does not preclude an authority other than the appropriate
  authority from monitoring whether a private legal person carrying out security tasks at an
  airport, and its employees, comply with national rules on private security activities.

## Assumptions

1. Art. 2(1)(a): the exclusively military test is applied to the airport or part considered;
   a civil part of a mixed airport is in scope.
2. Art. 7: a third-country requirement "applied in accordance with Article 6" is an Art. 6
   measure with the same single-flight character, so Art. 6(2) then applies to it.
3. Art. 24(2): the date specified in the implementing rules is a parameter; the application
   date is the earlier of it and the 24-month longstop. Art. 23 (repeal), not listed in
   Art. 24(3), takes effect on that application date.
4. Annex I points 4.1, 5.1: the exemptions are permissions ("may be exempted"); the model says
   whether screening may be dispensed with, not whether it must be.
5. Annex II point 2.3: "progressive steps" means the steps used are in non-decreasing order;
   any step may be omitted ("especially" where serious or recurring, so not only then).
6. Annex II points 18.1 and 19.13: Regulation 1182/71 applies, with 31 December as the event;
   the 19.13 report is first owed for the reference year 2028.
7. Annex II point 19.3: the 24 and 72 hours run from the minute the occurrence is reported in
   the internal reporting system; the hour of that report does not count (Regulation 1182/71
   Art. 3(1)), via `hourPeriodEnd`.
8. Annex II Appendix II: "Not confirmed" and "Not applicable" record no deficiency; the
   flattened table does not show for which activity "Not applicable" is unavailable, so that
   is not modelled.
-/

namespace EuLaw.Aviation.AviationSecurity

open EuLaw.Time

/-! ## Art. 1: objectives -/

/-- Art. 1(2): the means of achieving the objectives. -/
inductive Means where
  /-- Art. 1(2)(a): common rules and common basic standards. -/
  | commonRulesAndStandards
  /-- Art. 1(2)(b): mechanisms for monitoring compliance. -/
  | complianceMonitoring
  deriving DecidableEq, Repr

/-- Art. 1(2): both means. -/
def means : List Means := [.commonRulesAndStandards, .complianceMonitoring]

/-! ## Art. 2: scope -/

/-- Art. 2(1)(a): an airport or a part of an airport. -/
structure Site where
  /-- Name of the airport or part. -/
  name : String
  /-- Located in the territory of a Member State. -/
  inMemberState : Bool
  /-- Exclusively used for military purposes. -/
  exclusivelyMilitary : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): the site is an airport or part of an airport covered by the Regulation. -/
def Site.inScope (s : Site) : Bool := s.inMemberState && !s.exclusivelyMilitary

/-- Art. 2(1), with Art. 3(3) and (6): who or what the Regulation may apply to. -/
inductive Subject where
  /-- Art. 2(1)(a): an airport or part of an airport. -/
  | site (s : Site)
  /-- Art. 2(1)(b): an operator (Art. 3(3)), including an air carrier, providing services at
      the site. -/
  | operator (servedSite : Site)
  /-- Art. 2(1)(c): an entity (Art. 3(6)), with premises inside or outside the airport,
      providing goods or services to or through the site. -/
  | entity (appliesSecurityStandards premisesInsideAirport : Bool) (suppliedSite : Site)
  deriving DecidableEq, Repr

/-- Art. 2(1)(a) to (c): the Regulation applies. -/
def Subject.inScope : Subject → Bool
  | .site s => s.inScope
  | .operator s => s.inScope
  | .entity applies _ s => applies && s.inScope

/-- Art. 2(1)(c): "inside or outside airport premises": the location of the premises is
    irrelevant. -/
theorem entity_premises_irrelevant (a i j : Bool) (s : Site) :
    (Subject.entity a i s).inScope = (Subject.entity a j s).inScope := rfl

/-- Art. 2(1)(a): an exclusively military site is out of scope, and so are operators and
    entities serving only it. -/
theorem military_out (s : Site) (h : s.exclusivelyMilitary = true) :
    (Subject.site s).inScope = false ∧ (Subject.operator s).inScope = false ∧
      ∀ a i, (Subject.entity a i s).inScope = false := by
  simp [Subject.inScope, Site.inScope, h]

/-- Art. 2(1)(a): a site outside the Member States is out of scope. -/
theorem outside_out (s : Site) (h : s.inMemberState = false) :
    (Subject.site s).inScope = false := by
  simp [Subject.inScope, Site.inScope, h]

/-- Art. 2(1)(c): an entity that applies no aviation security standards is out of scope. -/
theorem entity_without_standards_out (i : Bool) (s : Site) :
    (Subject.entity false i s).inScope = false := by
  simp [Subject.inScope]

/-! ## Art. 3: definitions -/

/-- Art. 3(16), (17): originating, transfer or transit passengers, baggage, cargo or mail. -/
inductive Movement where
  /-- Starting the journey at this airport. -/
  | originating
  /-- Art. 3(16): departing on an aircraft other than that on which they arrived. -/
  | transfer
  /-- Art. 3(17): departing on the same aircraft as that on which they arrived. -/
  | transit
  deriving DecidableEq, Repr

/-- Art. 3(16), (17): classification by arrival. `none`: did not arrive by air at this airport;
    `some same`: arrived, and departs on the same aircraft iff `same`. -/
def Movement.ofArrival : Option Bool → Movement
  | none => .originating
  | some true => .transit
  | some false => .transfer

/-- Art. 3(18): potentially disruptive passengers. -/
inductive DisruptiveGround where
  /-- A deportee. -/
  | deportee
  /-- A person deemed inadmissible for immigration reasons. -/
  | inadmissible
  /-- A person in lawful custody. -/
  | lawfulCustody
  deriving DecidableEq, Repr

/-- Art. 3(18): a passenger is potentially disruptive iff one of the three grounds applies. -/
def potentiallyDisruptive (g : Option DisruptiveGround) : Bool := g.isSome

/-- Art. 3(26) to (28), Annex I point 6.1(1): who may confirm security controls on cargo or
    mail. -/
inductive CargoParty where
  /-- Art. 3(26): regulated agent. -/
  | regulatedAgent
  /-- Art. 3(27): known consignor: carriage on any aircraft. -/
  | knownConsignor
  /-- Art. 3(28): account consignor: carriage on all-cargo or all-mail aircraft only. -/
  | accountConsignor
  deriving DecidableEq, Repr

/-- Art. 3(27), (28): the aircraft on which cargo or mail is carried. -/
inductive AircraftUse where
  /-- An aircraft carrying passengers (or a mixed load). -/
  | passengerAircraft
  /-- An all-cargo or all-mail aircraft. -/
  | allCargoOrMail
  deriving DecidableEq, Repr

/-- Art. 3(26) to (28): whether the confirmation of the party is sufficient for the aircraft. -/
def CargoParty.sufficientFor : CargoParty → AircraftUse → Bool
  | .regulatedAgent, _ => true
  | .knownConsignor, _ => true
  | .accountConsignor, u => u == .allCargoOrMail

/-- Annex I point 6.1(1): an air carrier may accept cargo or mail only if it applied the
    security controls itself or their application was confirmed and accounted for by a regulated
    agent, known consignor or account consignor (within the limits of Art. 3(28)). -/
def cargoAcceptable (appliedByCarrier : Bool) (confirmedBy : Option CargoParty)
    (u : AircraftUse) : Bool :=
  appliedByCarrier || match confirmedBy with
    | some p => p.sufficientFor u
    | none => false

/-- Art. 3(28): an account consignor's cargo cannot go on a passenger aircraft on its own
    confirmation. -/
theorem account_consignor_not_passenger :
    cargoAcceptable false (some .accountConsignor) .passengerAircraft = false := rfl

/-! ## Art. 4 and Annex I: common basic standards -/

/-- Art. 4(1), Annex I: the twelve chapters of common basic standards. -/
inductive AnnexIChapter where
  /-- Point 1: airport security. -/
  | airportSecurity
  /-- Point 2: demarcated areas of airports. -/
  | demarcatedAreas
  /-- Point 3: aircraft security. -/
  | aircraftSecurity
  /-- Point 4: passengers and cabin baggage. -/
  | passengersAndCabinBaggage
  /-- Point 5: hold baggage. -/
  | holdBaggage
  /-- Point 6: cargo and mail. -/
  | cargoAndMail
  /-- Point 7: air carrier mail and air carrier materials. -/
  | airCarrierMailAndMaterials
  /-- Point 8: in-flight supplies. -/
  | inFlightSupplies
  /-- Point 9: airport supplies. -/
  | airportSupplies
  /-- Point 10: in-flight security measures. -/
  | inFlightSecurity
  /-- Point 11: staff recruitment and training. -/
  | staffRecruitmentAndTraining
  /-- Point 12: security equipment. -/
  | securityEquipment
  deriving DecidableEq, Repr

/-- Annex I: the point number of each chapter. -/
def AnnexIChapter.point : AnnexIChapter → Nat
  | .airportSecurity => 1
  | .demarcatedAreas => 2
  | .aircraftSecurity => 3
  | .passengersAndCabinBaggage => 4
  | .holdBaggage => 5
  | .cargoAndMail => 6
  | .airCarrierMailAndMaterials => 7
  | .inFlightSupplies => 8
  | .airportSupplies => 9
  | .inFlightSecurity => 10
  | .staffRecruitmentAndTraining => 11
  | .securityEquipment => 12

/-- Annex I: all chapters, in order. -/
def AnnexIChapter.all : List AnnexIChapter :=
  [.airportSecurity, .demarcatedAreas, .aircraftSecurity, .passengersAndCabinBaggage,
   .holdBaggage, .cargoAndMail, .airCarrierMailAndMaterials, .inFlightSupplies,
   .airportSupplies, .inFlightSecurity, .staffRecruitmentAndTraining, .securityEquipment]

/-- Annex I: the chapters are numbered 1 to 12 in order. -/
theorem annexI_points : AnnexIChapter.all.map AnnexIChapter.point = List.range' 1 12 := rfl

/-- Annex I point 1.1(2): the areas established at airports. -/
inductive Area where
  /-- (a) landside (Art. 3(12)). -/
  | landside
  /-- (b) airside (Art. 3(11)). -/
  | airside
  /-- (c) security restricted areas (Art. 3(13)). -/
  | securityRestricted
  /-- (d) critical parts of security restricted areas. -/
  | criticalPart
  deriving DecidableEq, Repr

/-- Annex I point 1.3: screening of persons other than passengers. -/
inductive StaffScreening where
  /-- Not required (landside or airside outside security restricted areas). -/
  | none
  /-- Point 1.3(1): on a continuous random basis. -/
  | continuousRandom
  /-- Point 1.3(2): all persons. -/
  | all
  deriving DecidableEq, Repr

/-- Annex I point 1.3: screening of persons other than passengers upon entering an area. -/
def staffScreening : Area → StaffScreening
  | .landside | .airside => .none
  | .securityRestricted => .continuousRandom
  | .criticalPart => .all

/-- Annex I points 1.2(4) and 11(2): a crew or airport identification card authorising
    unescorted access to security restricted areas may be issued only after a successful
    background check (Art. 3(15)) and security training. -/
def cardIssuable (backgroundCheckPassed securityTrainingReceived : Bool) : Bool :=
  backgroundCheckPassed && securityTrainingReceived

/-- Annex I points 4.1, 4.2 and 5.1: where passengers or baggage arrive from. -/
inductive Origin where
  /-- A Member State; `flagged`: the Commission or that Member State has provided information
      that they cannot be considered screened to the common basic standards. -/
  | memberState (flagged : Bool)
  /-- A third country whose standards are recognised as equivalent (Art. 19(2) procedure). -/
  | equivalentThirdCountry
  /-- Any other third country. -/
  | otherThirdCountry
  deriving DecidableEq, Repr

/-- Annex I points 4.1(2), 4.2(2), 5.1(2): arrivals considered screened to the common basic
    standards. -/
def Origin.trusted : Origin → Bool
  | .memberState flagged => !flagged
  | .equivalentThirdCountry => true
  | .otherThirdCountry => false

/-- Annex I point 4.1: passengers and their cabin baggage may be exempted from screening.
    Originating: never (4.1(1)). Transfer: trusted origin (4.1(2)). Transit: remaining on board
    (a), not mixing with screened departing passengers of other aircraft (b), or trusted origin
    (c), (d) (4.1(3)). -/
def passengerExemptionPermitted (m : Movement) (o : Origin)
    (remainsOnBoard mixesWithOthers : Bool) : Bool :=
  match m with
  | .originating => false
  | .transfer => o.trusted
  | .transit => remainsOnBoard || !mixesWithOthers || o.trusted

/-- Annex I point 5.1: hold baggage may be exempted from screening. Originating: never
    (5.1(1)). Transfer: trusted origin (5.1(2)). Transit: only if it remains on board
    (5.1(3)). -/
def holdBaggageExemptionPermitted (m : Movement) (o : Origin) (remainsOnBoard : Bool) : Bool :=
  match m with
  | .originating => false
  | .transfer => o.trusted
  | .transit => remainsOnBoard

/-- Annex I points 4.1(1), 5.1(1): originating passengers and hold baggage are always
    screened. -/
theorem originating_always_screened (o : Origin) (r x : Bool) :
    passengerExemptionPermitted .originating o r x = false ∧
      holdBaggageExemptionPermitted .originating o r = false := ⟨rfl, rfl⟩

/-- Annex I points 4.1(3)(c) and 5.1(3): asymmetry. A transit passenger arriving from an
    unflagged Member State who leaves the aircraft may be exempted, but transit hold baggage
    that leaves the aircraft may not. -/
theorem transit_asymmetry :
    passengerExemptionPermitted .transit (.memberState false) false true = true ∧
      holdBaggageExemptionPermitted .transit (.memberState false) false = false := ⟨rfl, rfl⟩

/-- Annex I point 5.1(3): transit hold baggage exemption implies the passenger exemption. -/
theorem transit_hold_implies_passenger (o : Origin) (r x : Bool)
    (h : holdBaggageExemptionPermitted .transit o r = true) :
    passengerExemptionPermitted .transit o r x = true := by
  simp [holdBaggageExemptionPermitted] at h
  simp [passengerExemptionPermitted, h]

/-- Annex I points 4.1(2), 5.1(2): transfer passengers and transfer hold baggage are treated
    alike. -/
theorem transfer_alike (o : Origin) (r x : Bool) :
    passengerExemptionPermitted .transfer o r x = holdBaggageExemptionPermitted .transfer o r :=
  rfl

/-- Annex I point 4.2(2): screened departing passengers may mix with arriving passengers only
    if those arrive from a trusted origin. -/
def mixingAllowed (arrivingFrom : Origin) : Bool := arrivingFrom.trusted

/-- Annex I point 5.3(2): unaccompanied hold baggage may be transported only if separated due
    to factors beyond the passenger's control or subjected to appropriate security controls. -/
def unaccompaniedTransportable (beyondPassengerControl securityControlled : Bool) : Bool :=
  beyondPassengerControl || securityControlled

/-- Annex I point 10(3): where a weapon would be carried. -/
inductive WeaponPlace where
  /-- In the hold. -/
  | hold
  /-- Anywhere else on board (cabin, flight crew compartment). -/
  | cabin
  deriving DecidableEq, Repr

/-- Annex I point 10(3): weapons other than in the hold only if the security conditions of
    national law are fulfilled and the states involved have authorised it. -/
def weaponCarriageAllowed (p : WeaponPlace)
    (nationalConditionsMet authorisedByStates : Bool) : Bool :=
  p == .hold || (nationalConditionsMet && authorisedByStates)

/-- Annex I point 10(4), Art. 3(31): an in-flight security officer carrying a weapon is
    subject to the same rule as point 10(3). -/
def ifsoWeaponAllowed (p : WeaponPlace) (nationalConditionsMet authorisedByStates : Bool) :
    Bool :=
  weaponCarriageAllowed p nationalConditionsMet authorisedByStates

/-- Annex I point 10(4): no special status for in-flight security officers: without the
    authorisation of the states involved, a cabin weapon is not allowed. -/
theorem ifso_needs_authorisation (c : Bool) : ifsoWeaponAllowed .cabin c false = false := by
  simp [ifsoWeaponAllowed, weaponCarriageAllowed]

/-- Art. 4(4): reasons that may justify alternative measures. -/
inductive DerogationReason where
  /-- The size of the aircraft. -/
  | aircraftSize
  /-- The nature, scale or frequency of operations or of other relevant activities. -/
  | natureScaleFrequency
  /-- Any other reason (not admitted). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(4): alternative measures are admissible if they provide an adequate level of
    protection on a local risk assessment and are justified by an admitted reason (within the
    criteria set by the Commission, not modelled). -/
def alternativeMeasureAdmissible (r : DerogationReason)
    (localRiskAssessment adequateProtection : Bool) : Bool :=
  r != .other && localRiskAssessment && adequateProtection

/-! ## Art. 5: security costs -/

/-- Art. 5: "as far as may be practicable", charges or transfers of security costs recover no
    more than the relevant costs (in cents). -/
def chargeWithinCosts (chargeCents costCents : Nat) : Bool := chargeCents ≤ costCents

/-! ## Art. 6: more stringent measures -/

/-- Art. 6: a more stringent measure applied by a Member State. -/
structure StringentMeasure where
  /-- Art. 6(1): adopted on the basis of a risk assessment. -/
  riskAssessment : Bool
  /-- Art. 6(1): in compliance with Union law. -/
  unionLawCompliant : Bool
  /-- Art. 6(1): relevant. -/
  relevant : Bool
  /-- Art. 6(1): objective. -/
  objective : Bool
  /-- Art. 6(1): non-discriminatory. -/
  nonDiscriminatory : Bool
  /-- Art. 6(1): proportional to the risk addressed. -/
  proportional : Bool
  /-- Art. 6(3): limited to a given flight on a specific date. -/
  singleFlight : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): the measure meets the conditions. -/
def StringentMeasure.lawful (m : StringentMeasure) : Bool :=
  m.riskAssessment && m.unionLawCompliant && m.relevant && m.objective &&
    m.nonDiscriminatory && m.proportional

/-- Art. 6(2), (3): the Commission must be informed (as soon as possible after application)
    unless the measure is limited to a given flight on a specific date. -/
def StringentMeasure.mustInform (m : StringentMeasure) : Bool := !m.singleFlight

/-- Art. 6(1): failing any condition makes the measure unlawful; for instance one without a
    risk assessment. -/
theorem no_risk_assessment_unlawful (m : StringentMeasure) (h : m.riskAssessment = false) :
    m.lawful = false := by
  simp [StringentMeasure.lawful, h]

/-! ## Art. 7: measures required by third countries -/

/-- Art. 7: a security measure required by a third country. -/
structure ThirdCountryRequirement where
  /-- Art. 7(1): it differs from the common basic standards. -/
  differs : Bool
  /-- Art. 7(1): it concerns flights from a Member State airport to, or over, that country. -/
  concernsFlightsToOrOver : Bool
  /-- Art. 7(3)(a): the Member State applies it in accordance with Art. 6. -/
  appliedUnderArt6 : Bool
  /-- Art. 7(3)(b): limited to a given flight on a specific date. -/
  singleFlight : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1), (3): the Member State must notify the Commission under Art. 7. -/
def ThirdCountryRequirement.notifyUnderArt7 (r : ThirdCountryRequirement) : Bool :=
  r.differs && r.concernsFlightsToOrOver && !r.appliedUnderArt6 && !r.singleFlight

/-- Art. 7(3)(a) with Art. 6(2) (Assumption 2): the requirement applied under Art. 6 is
    reported as an Art. 6 measure. -/
def ThirdCountryRequirement.informUnderArt6 (r : ThirdCountryRequirement) : Bool :=
  r.appliedUnderArt6 && !r.singleFlight

/-- Arts. 6(2) and 7(1): no gap. A differing third-country requirement for flights to or over
    that country, not limited to one flight, always reaches the Commission. -/
theorem third_country_reaches_commission (r : ThirdCountryRequirement)
    (h1 : r.differs = true) (h2 : r.concernsFlightsToOrOver = true)
    (h3 : r.singleFlight = false) :
    r.notifyUnderArt7 = true ∨ r.informUnderArt6 = true := by
  cases h : r.appliedUnderArt6
  · left; simp [ThirdCountryRequirement.notifyUnderArt7, h1, h2, h3, h]
  · right; simp [ThirdCountryRequirement.informUnderArt6, h3, h]

/-- Arts. 6(3) and 7(3)(b): counterexample: a single-flight requirement reaches the
    Commission by neither route. -/
theorem single_flight_unreported (d c a : Bool) :
    (ThirdCountryRequirement.mk d c a true).notifyUnderArt7 = false ∧
      (ThirdCountryRequirement.mk d c a true).informUnderArt6 = false := by
  simp [ThirdCountryRequirement.notifyUnderArt7, ThirdCountryRequirement.informUnderArt6]

/-- Art. 7(3)(a): Art. 7 and Art. 6 routes are exclusive. -/
theorem art7_art6_exclusive (r : ThirdCountryRequirement) :
    !(r.notifyUnderArt7 && r.informUnderArt6) = true := by
  cases r with
  | mk d c a s => cases d <;> cases c <;> cases a <;> cases s <;> rfl

/-! ## Art. 9: appropriate authority -/

/-- Art. 9: a single appropriate authority must be designated where two or more bodies are
    involved in civil aviation security in the Member State. -/
def mustDesignateAppropriateAuthority (bodiesInvolved : Nat) : Bool := bodiesInvolved ≥ 2

/-- Art. 9 and C-783/23: monitoring tasks. -/
inductive MonitoringTask where
  /-- Coordination and monitoring of the implementation of the common basic standards. -/
  | commonBasicStandards
  /-- Monitoring compliance of private security firms and their staff at an airport with
      national rules on private security activities. -/
  | nationalPrivateSecurityRules
  deriving DecidableEq, Repr

/-- Art. 9 as read in C-783/23 (operative part): only the first task is assigned by Art. 9 to
    the appropriate authority; Art. 9 does not preclude another authority from the second. -/
def assignedByArt9 : MonitoringTask → Bool
  | .commonBasicStandards => true
  | .nationalPrivateSecurityRules => false

/-! ## Arts. 10 to 14: security programmes -/

/-- Arts. 10 to 14: the programmes. -/
inductive Programme where
  /-- Art. 10: national civil aviation security programme. -/
  | nationalSecurity
  /-- Art. 11: national quality control programme. -/
  | nationalQualityControl
  /-- Art. 12: airport security programme. -/
  | airport
  /-- Art. 13: air carrier security programme. -/
  | airCarrier
  /-- Art. 14: entity security programme. -/
  | entity
  deriving DecidableEq, Repr

/-- Arts. 10 to 14: who must draw up, apply and maintain a programme. -/
inductive Holder where
  /-- Arts. 10(1), 11(1): every Member State. -/
  | memberState
  /-- Art. 12(1): every airport operator. -/
  | airportOperator
  /-- Art. 13(1): every air carrier. -/
  | airCarrier
  /-- Art. 14(1): an entity; `required`: required under the national programme to apply
      aviation security standards. -/
  | entity (required : Bool)
  deriving DecidableEq, Repr

/-- Arts. 10(1), 11(1), 12(1), 13(1), 14(1): programmes owed by each holder. -/
def programmesOwed : Holder → List Programme
  | .memberState => [.nationalSecurity, .nationalQualityControl]
  | .airportOperator => [.airport]
  | .airCarrier => [.airCarrier]
  | .entity true => [.entity]
  | .entity false => []

/-- Art. 12(2), Art. 13(2), Art. 14(2): submission of the programme to the appropriate
    authority. -/
inductive Submission where
  /-- Art. 12(2): "shall be submitted". -/
  | always
  /-- Art. 13(2), Art. 14(2): "upon request". -/
  | onRequest
  /-- National programmes: held by the Member State itself. -/
  | notApplicable
  deriving DecidableEq, Repr

/-- Art. 12(2), Art. 13(2), Art. 14(2): submission regime by programme. -/
def submission : Programme → Submission
  | .airport => .always
  | .airCarrier => .onRequest
  | .entity => .onRequest
  | .nationalSecurity | .nationalQualityControl => .notApplicable

/-- Art. 12(2), Art. 13(2), Art. 14(2): the programme must be submitted, given whether the
    appropriate authority requested it. -/
def mustSubmit (p : Programme) (requested : Bool) : Bool :=
  match submission p with
  | .always => true
  | .onRequest => requested
  | .notApplicable => false

/-- Art. 12(1), Art. 13(1), Art. 14(1), third subparagraphs: the programme includes internal
    quality control provisions. -/
def internalQualityControl : Programme → Bool
  | .airport | .airCarrier | .entity => true
  | .nationalSecurity | .nationalQualityControl => false

/-- Art. 14(1): an entity not required by the national programme to apply standards owes no
    programme. -/
theorem entity_not_required_no_programme : programmesOwed (.entity false) = [] := rfl

/-- Art. 12(2) against Art. 13(2): an airport programme is submitted even unrequested, an air
    carrier programme is not. -/
theorem airport_vs_carrier_submission :
    mustSubmit .airport false = true ∧ mustSubmit .airCarrier false = false := ⟨rfl, rfl⟩

/-- Arts. 12 to 14: every programme owed by an operator or entity carries internal quality
    control provisions. -/
theorem operator_programmes_iqc (h : Holder) (hh : h ≠ .memberState) (p : Programme)
    (hp : p ∈ programmesOwed h) : internalQualityControl p = true := by
  cases h with
  | memberState => exact absurd rfl hh
  | airportOperator => simp [programmesOwed] at hp; subst hp; rfl
  | airCarrier => simp [programmesOwed] at hp; subst hp; rfl
  | entity r =>
    cases r <;> simp [programmesOwed] at hp
    subst hp; rfl

/-- Art. 10(2): parts of the national programme are made available in writing, on a need to
    know basis, to operators and entities the appropriate authority deems to have a legitimate
    interest. -/
def nationalProgrammeAvailable (legitimateInterest needToKnow : Bool) : Bool :=
  legitimateInterest && needToKnow

/-- Art. 13(3): an air carrier and its programme. -/
structure Carrier where
  /-- Art. 3(5): Community air carrier. -/
  community : Bool
  /-- Art. 13(3): programme validated by the appropriate authority of the licensing State. -/
  validatedByLicensingState : Bool
  deriving DecidableEq, Repr

/-- Art. 13(3): other Member States recognise the carrier as having fulfilled Art. 13(1). -/
def Carrier.recognised (c : Carrier) : Bool := c.community && c.validatedByLicensingState

/-- Art. 13(3)(a), (b): what a Member State may still ask of any air carrier. -/
inductive ResidualRequest where
  /-- (a) implementation of its Art. 6 measures. -/
  | art6Measures
  /-- (b) local procedures at the airports served. -/
  | localProcedures
  deriving DecidableEq, Repr

/-- Art. 13(3) second sentence: the requests remain available for any air carrier, recognised
    or not. -/
def mayRequest (_c : Carrier) (_r : ResidualRequest) : Bool := true

/-- Art. 13(3): a non-Community carrier is never recognised, whatever its validation. -/
theorem non_community_not_recognised (v : Bool) :
    (Carrier.mk false v).recognised = false := rfl

/-! ## Art. 15: Commission inspections -/

/-- Art. 15(1), (2): an airport as reported to the Commission. -/
structure Airport where
  /-- Name. -/
  name : String
  /-- Annex II point 1.1(1): annual traffic volume (passengers arriving, departing and in
      transit, counted once). -/
  traffic : Nat
  /-- Art. 15(1): covered by Art. 4(4) (alternative measures). -/
  alternativeMeasures : Bool
  deriving DecidableEq, Repr

/-- Art. 15(1): the appropriate authority informs the Commission of all airports serving civil
    aviation other than those covered by Art. 4(4). -/
def airportsToReport (as : List Airport) : List Airport :=
  as.filter (fun a => !a.alternativeMeasures)

/-- Art. 15(2): a Commission inspection. -/
structure CommissionInspection where
  /-- Unannounced to the airport, operator or entity inspected. -/
  unannounced : Bool
  /-- The Member State was informed in good time before the inspection. -/
  memberStateInformedInGoodTime : Bool
  deriving DecidableEq, Repr

/-- Art. 15(2): the inspection is conducted as required. -/
def CommissionInspection.proper (i : CommissionInspection) : Bool :=
  i.unannounced && i.memberStateInformedInGoodTime

/-- Art. 15(3): recipients of an inspection report. -/
inductive Recipient where
  /-- First the appropriate authority of the Member State concerned, which answers. -/
  | concernedAuthority
  /-- Then, with the answer, the appropriate authorities of the other Member States. -/
  | otherAuthorities
  deriving DecidableEq, Repr

/-- Art. 15(3): the order of communication. -/
def reportRecipients : List Recipient := [.concernedAuthority, .otherAuthorities]

/-! ## Art. 18: dissemination of information -/

/-- Art. 18: documents. -/
inductive Document where
  /-- Measures and procedures under Art. 4(3). -/
  | art4_3
  /-- Measures under Art. 4(4). -/
  | art4_4
  /-- Measures under Art. 6(1). -/
  | art6_1
  /-- Measures under Art. 7(1). -/
  | art7_1
  /-- Commission inspection reports (Art. 15(3)). -/
  | inspectionReport
  /-- Answers of the appropriate authorities (Art. 15(3)). -/
  | authorityAnswer
  /-- Any other measure. -/
  | otherMeasure
  deriving DecidableEq, Repr

/-- Art. 18(a), (b): EU classified information. -/
def classified (d : Document) (sensitiveSecurityInfo : Bool) : Bool :=
  match d with
  | .art4_3 | .art4_4 | .art6_1 | .art7_1 => sensitiveSecurityInfo
  | .inspectionReport | .authorityAnswer => true
  | .otherMeasure => false

/-- Art. 18 first sentence: as a general rule the Commission publishes measures with a direct
    impact on passengers, unless they are classified. -/
def published (d : Document) (sensitive directImpactOnPassengers : Bool) : Bool :=
  directImpactOnPassengers && !classified d sensitive

/-- Art. 18(b): inspection reports are always classified. -/
theorem inspection_report_classified (s : Bool) : classified .inspectionReport s = true := rfl

/-! ## Art. 19: committee procedure -/

/-- Art. 19(2) second subparagraph: the period of Art. 5(6) of Decision 1999/468/EC. -/
def councilPeriod : Reg1182_71.Period := .months 1

/-! ## Art. 21 and Annex II point 2.3: penalties and enforcement -/

/-- Annex II point 2.3: the graduated steps. -/
inductive EnforcementStep where
  /-- (a) advice and recommendations in writing. -/
  | advice
  /-- (b) formal warning in writing. -/
  | formalWarning
  /-- (c) official enforcement notice. -/
  | enforcementNotice
  /-- (d) administrative sanctions and legal proceedings (penalties under Art. 21). -/
  | sanctions
  deriving DecidableEq, Repr

/-- Annex II point 2.3: rank of a step. -/
def EnforcementStep.rank : EnforcementStep → Nat
  | .advice => 0
  | .formalWarning => 1
  | .enforcementNotice => 2
  | .sanctions => 3

/-- Annex II point 2.3 (Assumption 5): the steps used are progressive (non-decreasing); any
    may be omitted. -/
def progressive : List EnforcementStep → Bool
  | [] => true
  | [_] => true
  | a :: b :: rest => a.rank ≤ b.rank && progressive (b :: rest)

/-- Annex II point 2.3 last sentence: going straight to sanctions is allowed. -/
theorem straight_to_sanctions : progressive [.sanctions] = true := rfl

/-! ## Art. 22, Art. 23 and Art. 24: dates -/

/-- Art. 22: the Commission report on financing no later than 31 December 2008. -/
def financingReportDeadline : Date := ⟨2008, 12, 31⟩

/-- Art. 24(1): publication in OJ L 97, 9.4.2008, the starting point of the period. -/
def publication : Date := ⟨2008, 4, 9⟩

/-- Art. 24(1): entry into force on the 20th day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 24(1): the date agrees with the general rule of
    `Institutions.OfficialJournal.entryIntoForce`. -/
theorem entryIntoForce_eq_rule :
    entryIntoForce = Institutions.OfficialJournal.entryIntoForce publication none := rfl

/-- Helper for Art. 24: the entry into force date is a valid date. -/
theorem entryIntoForce_valid : entryIntoForce.Valid := Date.addDays_valid publication 20

/-- Art. 24(2): the latest application date, 24 months after entry into force. -/
def applicationLongstop : Date := entryIntoForce.addMonths 24

/-- Helper for Art. 24(2): entry into force precedes the longstop. -/
theorem entry_le_longstop : entryIntoForce ≤ applicationLongstop :=
  Date.toDays_le_addMonths entryIntoForce_valid 24

/-- Art. 24: a provision, by article, paragraph and subparagraph (0 = whole). -/
structure Provision where
  /-- Article. -/
  article : Nat
  /-- Paragraph, 0 for the whole article. -/
  paragraph : Nat := 0
  /-- Subparagraph, 0 for the whole paragraph. -/
  subparagraph : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 24(3): provisions applying from entry into force: Arts. 4(2), 4(3), 4(4), 8, 11(2),
    15(1) second subparagraph, 17, 19 and 22. -/
def earlyProvision (p : Provision) : Bool :=
  (p.article == 4 && (p.paragraph == 2 || p.paragraph == 3 || p.paragraph == 4)) ||
  (p.article == 11 && p.paragraph == 2) ||
  (p.article == 15 && p.paragraph == 1 && p.subparagraph == 2) ||
  p.article == 8 || p.article == 17 || p.article == 19 || p.article == 22

/-- Art. 24(2), (3) (Assumption 3): application date of a provision, given the date specified
    in the implementing rules. -/
def applicationDate (p : Provision) (specified : Date) : Date :=
  if earlyProvision p then entryIntoForce
  else if specified ≤ applicationLongstop then specified else applicationLongstop

/-- Art. 24(2): no provision applies later than the longstop. -/
theorem applicationDate_le_longstop (p : Provision) (s : Date) :
    applicationDate p s ≤ applicationLongstop := by
  unfold applicationDate
  split
  · exact entry_le_longstop
  · split
    · assumption
    · exact Nat.le_refl _

/-- Art. 24(3): early provisions apply no later than the others, if the implementing rules
    specify a date after entry into force. -/
theorem early_first (p q : Provision) (s : Date) (hp : earlyProvision p = true)
    (hs : entryIntoForce ≤ s) : applicationDate p s ≤ applicationDate q s := by
  unfold applicationDate
  simp only [hp, ↓reduceIte]
  split
  · exact Nat.le_refl _
  · split
    · exact hs
    · exact entry_le_longstop

/-- Art. 23 (Assumption 3): Regulation (EC) No 2320/2002 is repealed from the application date
    of Art. 23. -/
def repealDate (specified : Date) : Date := applicationDate ⟨23, 0, 0⟩ specified

/-! ## Annex II: national quality control programme -/

/-- Annex II point 6.4: airports above 10 million passengers must be audited on all standards. -/
def auditRequired (a : Airport) : Bool := a.traffic > 10000000

/-- Annex II point 6.4: at least every 4 years. -/
def auditIntervalYears : Nat := 4

/-- Annex II point 7.5: airports above 2 million passengers. -/
def largeAirport (a : Airport) : Bool := a.traffic > 2000000

/-- Annex II point 7.6: the airport with the greatest annual traffic volume (the first one in
    a tie). -/
def busiest : List Airport → Option Airport
  | [] => none
  | a :: rest =>
    match busiest rest with
    | none => some a
    | some b => if b.traffic > a.traffic then some b else some a

/-- Annex II points 7.5, 7.6: airports subject to inspection of all sets of directly linked
    measures of Chapters 1 to 6 of Annex I at least every 12 months. -/
def annualInspectionAirports (as : List Airport) : List Airport :=
  let large := as.filter largeAirport
  if large.isEmpty then (busiest as).toList else large

/-- Helper for Annex II point 7.6: a non-empty list has a busiest airport. -/
theorem busiest_cons_isSome (a : Airport) (rest : List Airport) :
    (busiest (a :: rest)).isSome = true := by
  simp only [busiest]
  split
  · rfl
  · split <;> rfl

/-- Annex II points 7.5, 7.6: a Member State with at least one airport always has an airport
    under the 12-month inspection rule. -/
theorem annualInspection_nonempty (as : List Airport) (h : as ≠ []) :
    annualInspectionAirports as ≠ [] := by
  unfold annualInspectionAirports
  simp only
  split
  · cases as with
    | nil => exact absurd rfl h
    | cons a rest =>
      have := busiest_cons_isSome a rest
      cases hb : busiest (a :: rest) with
      | none => simp [hb] at this
      | some b => simp
  · rename_i hne
    intro he
    simp [he] at hne

/-- Annex II point 6.4: every airport requiring an audit is also a large airport. -/
theorem audit_implies_large (a : Airport) (h : auditRequired a = true) :
    largeAirport a = true := by
  simp [auditRequired, largeAirport] at *
  omega

/-- Annex II point 7.5: the inspection deadline after the last inspection, unless an audit was
    carried out at the airport in the meantime. -/
def inspectionDeadline (lastInspection : Date) (auditedSince : Bool) : Option Date :=
  if auditedSince then none else some (lastInspection.addMonths 12)

/-- Annex II, Appendix II: harmonised classification of compliance. -/
inductive Compliance where
  /-- Fully compliant. -/
  | fullyCompliant
  /-- Compliant, but improvement desirable. -/
  | improvementDesirable
  /-- Not compliant. -/
  | notCompliant
  /-- Not compliant, with serious deficiencies. -/
  | seriousDeficiencies
  /-- Not applicable. -/
  | notApplicable
  /-- Not confirmed. -/
  | notConfirmed
  deriving DecidableEq, Repr

/-- Annex II point 1.1(6): a deficiency is a failure to comply. -/
def Compliance.deficiency : Compliance → Bool
  | .notCompliant | .seriousDeficiencies => true
  | _ => false

/-- Annex II point 12.1: shortcomings to be corrected: deficiencies, and also those behind
    "Compliant, but improvement desirable" (Assumption 8 for the other levels). -/
def Compliance.toCorrect (c : Compliance) : Bool :=
  c.deficiency || c == .improvementDesirable

/-- Annex II point 12.1: every deficiency must be corrected. -/
theorem deficiency_toCorrect (c : Compliance) (h : c.deficiency = true) : c.toCorrect = true := by
  simp [Compliance.toCorrect, h]

/-- Annex II point 18.1: annual report for reference year `y`, due three months after
    31 December (Regulation 1182/71, Assumption 6). -/
def annualReportDue (hol : List Date) (y : Nat) : Date :=
  Reg1182_71.periodEndDate hol ⟨y, 12, 31⟩ (.months 3)

/-- Annex II points 19.2 to 19.15: the reporting chapter applies from 1 January 2028. -/
def incidentReportingStart : Date := ⟨2028, 1, 1⟩

/-- Annex II point 19.13 (Assumption 6): statistics are owed for reference years from 2028. -/
def statisticsReportOwed (y : Nat) : Bool := y ≥ 2028

/-- Annex II point 19.13: statistics report for reference year `y`, due six months after
    31 December. -/
def statisticsReportDue (hol : List Date) (y : Nat) : Option Date :=
  if statisticsReportOwed y then some (Reg1182_71.periodEndDate hol ⟨y, 12, 31⟩ (.months 6))
  else none

/-- Annex II point 19.3: classes of security incident for mandatory reporting. -/
inductive IncidentImpact where
  /-- (a) serious and immediate impact: as soon as possible, within 24 hours. -/
  | seriousImmediate
  /-- (b) serious impact: within 72 hours. -/
  | serious
  /-- (c) all other incidents: monthly. -/
  | other
  deriving DecidableEq, Repr

/-- Annex II point 19.3: reporting deadline (minute index) for an incident whose occurrence was
    reported internally at minute `t` on date `d`; `none` if no hour deadline applies (before
    1 January 2028, or monthly reporting). -/
def incidentDeadline (d : Date) (i : IncidentImpact) (t : Nat) : Option Nat :=
  if incidentReportingStart ≤ d then
    match i with
    | .seriousImmediate => some (GDPR.Breach.hourPeriodEnd 24 t)
    | .serious => some (GDPR.Breach.hourPeriodEnd 72 t)
    | .other => none
  else none

/-- Annex II point 19.3: before 1 January 2028 no point 19.3 deadline binds. -/
theorem no_deadline_before_2028 (d : Date) (h : d < incidentReportingStart)
    (i : IncidentImpact) (t : Nat) : incidentDeadline d i t = none := by
  unfold incidentDeadline
  have : ¬ incidentReportingStart ≤ d := by
    show ¬ incidentReportingStart.toDays ≤ d.toDays
    have h' : d.toDays < incidentReportingStart.toDays := h
    omega
  simp [this]

/-- Annex II point 19.3(a), (b): the 24-hour deadline ends before the 72-hour deadline. -/
theorem deadlines_ordered (t : Nat) :
    GDPR.Breach.hourPeriodEnd 24 t < GDPR.Breach.hourPeriodEnd 72 t := by
  unfold GDPR.Breach.hourPeriodEnd; omega

/-- Annex II point 19.3(a): the 24-hour deadline leaves at least 24 full hours after the
    internal report. -/
theorem deadline24_bounds (t : Nat) :
    t + 24 * 60 < GDPR.Breach.hourPeriodEnd 24 t ∧
      GDPR.Breach.hourPeriodEnd 24 t ≤ t + 25 * 60 := by
  unfold GDPR.Breach.hourPeriodEnd; omega

end EuLaw.Aviation.AviationSecurity
