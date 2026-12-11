import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2008/68/EC: inland transport of dangerous goods

Source: Directive 2008/68/EC of the European Parliament and of the Council of 24 September 2008
on the inland transport of dangerous goods, OJ L 260, 30.9.2008, p. 13,
ELI <http://data.europa.eu/eli/dir/2008/68/oj>, CELEX 32008L0068.

Version used: the consolidated text 02008L0068-20260512, retrieved from CELLAR, which includes
the 27 amending acts up to Commission Implementing Decision (EU) 2026/1041 of 5 May 2026 (M27,
which replaced the lists of national derogations in Sections I.3, II.3 and III.3) and Commission
Delegated Directive (EU) 2025/149 (M26, references to the 2025 editions of the ADR, RID and ADN).
Commission Delegated Directive (EU) 2026/2154 of 25 September 2026, OJ L, 2026/2154, 7.12.2026,
is not consolidated yet; its text was read on CELLAR: it replaces Sections I.1, II.1 and III.1 so
that they refer to the ADR, RID and ADN "as applicable with effect from 1 January 2027"
(Art. 1), sets transposition by 30 June 2027 (Art. 2) and enters into force on the twentieth day
following publication (Art. 3), i.e. on 27 December 2026. It is modelled as the change of the
referenced edition (`referencedEdition`).

Pending proposals were not checked against their text; none is modelled.

Case law: Court of Justice, judgment of 20 May 2021, C-120/19 (read on CELLAR, CELEX
62019CJ0120). Operative part, point 1: Art. 5(1) precludes construction requirements more
stringent than Annexes A and B to the ADR (there: a heat-resistant lining for LPG road tankers,
imposed through a service-station licence). Grounds, paragraphs 51, 54 and 55: Art. 1(5) allows
measures only for reasons with no connection with safety during transport, and Member States
cannot lay down such construction requirements "either under Article 1(5) ... or Article 5(1)".
Both are encoded in `art5_1Permitted` and `art1_5Permitted`.

## Checked figures and rules

* Art. 1(1): road, rail and inland waterway transport within or between Member States, including
  loading, unloading, transfer between modes and stops necessitated by the transport. Excluded:
  (a) vehicles, wagons or vessels belonging to or under the responsibility of the armed forces;
  (b) seagoing vessels on maritime waterways forming part of inland waterways; (c) ferries only
  crossing an inland waterway or harbour; (d) transport wholly performed within the perimeter of
  an enclosed area (any mode).
* Art. 1(2): Annex II, Section II.1 does not apply to a Member State without a railway system.
  Art. 1(3): within one year of entry into force (so by 20 October 2009), a Member State may
  decide not to apply Annex III, Section III.1, for one of three reasons.
* Art. 1(4): specific safety requirements on (a) vehicles, wagons or vessels not covered, (b) where
  justified, prescribed routes and modes, (c) passenger trains. Art. 1(5): regulation or
  prohibition strictly for reasons other than safety during transport.
* Art. 2(1) to (6): ADR (Geneva, 30 September 1957), RID (Appendix C to COTIF, Vilnius,
  3 June 1999), ADN (Geneva, 26 May 2000); vehicle: at least four wheels and a maximum design
  speed above 25 km/h, or any trailer, except rail vehicles and mobile machinery and agricultural
  and forestry tractors not exceeding 40 km/h when carrying dangerous goods; wagon; vessel.
* Art. 3: prohibitions and authorisations of Annexes I.1 (ADR), II.1 (RID), III.1 (ADN), without
  prejudice to Art. 6. Art. 4: transport with third countries authorised if it complies with the
  ADR, RID or ADN, unless otherwise indicated in the Annexes.
* Art. 5(1): more stringent provisions on grounds of transport safety, except construction
  requirements, for national transport by vehicles, wagons and vessels registered or put into
  circulation in the territory. Art. 5(2): urgent measures after an accident or incident,
  notified at the planning stage; the Commission decides on authorisation and its duration.
* Art. 6(1): other languages for operations within the territory. Art. 6(2): derogations for
  (a) small quantities (not substances of medium or high radioactivity; conditions no more
  stringent than the Annexes), (b)(i) local transport over short distances, (b)(ii) local rail
  transport on designated routes, part of a defined industrial process and closely controlled;
  safety must not be compromised; the Commission authorises and lists them in Sections I.3, II.3,
  III.3. Art. 6(3): validity not exceeding six years from the date of authorisation, fixed in the
  decision, six years unless indicated otherwise; existing derogations deemed authorised on
  30 June 2009; applied without discrimination. Art. 6(4): extension: without an amendment of
  Section .1 affecting the subject matter, the Commission shall renew for at most six years;
  with one, it may declare obsolete, limit, or renew. Art. 6(5): individual authorisations,
  exceptionally, safety not compromised, clearly defined and limited in time.
* Art. 7(1): transitional provisions of Sections I.2, II.2, III.2 may be maintained (here: I.2(1)
  and II.2(1), until 31 December 2010; I.2(2) and II.2(3), tanks and vehicles or wagons built
  before 1 January 1997; II.2(2), 1 520/1 524 mm gauge wagons built before 1 July 2005; III.2(2),
  certificates valid until 30 June 2016). Art. 7(2): Annex III.1 may be disapplied until
  30 June 2011 at the latest.
* Art. 8(1): delegated acts adapting the Annexes to the ADR, RID and ADN. Art. 8a(2): delegation
  for five years from 26 July 2019, report nine months before the end, tacit extension unless
  opposed three months before the end; Art. 8a(3): revocation effective the day following
  publication or a later date specified; Art. 8a(6): objection period of two months, extended
  by two months.
* Art. 9(2): Arts. 5 and 7 of Decision 1999/468/EC; the period of its Art. 5(6) is three months.
* Art. 10: transposition by 30 June 2009. Art. 11: Art. 6 of Directive 2006/87/EC deleted.
  Art. 12: Directives 94/55/EC, 96/49/EC, 96/35/EC and 2000/18/EC repealed from 30 June 2009,
  certificates issued under them valid until expiry; Decisions 2005/263/EC and 2005/180/EC
  repealed. Art. 13: entry into force on the 20th day following publication (30 September 2008),
  i.e. 20 October 2008. Art. 14: addressed to the Member States.
* Annexes I.3, II.3, III.3 (as replaced by Implementing Decision 2026/1041): numbering
  `RO|RA|IW-a|bi|bii-MS-nn`; a sample of eight listed derogations with their expiry dates
  (30 June 2027, 31 December 2027, 30 June 2028, 31 December 2028).

## Assumptions

1. Art. 6(3) and (4): a derogation may be relied on from its date of authorisation up to and
   including its expiry date. The six-year ceiling is computed with `Period.lastDay` of
   Regulation 1182/71 (Art. 3(2)(c), same calendar date six years later) without the working-day
   shift of its Art. 3(4): the Annexes list calendar expiry dates, one of them a Sunday
   (31 December 2028).
2. Art. 6(4): in a renewal, "from the date of authorisation" means the date of the renewal
   decision. Counting from the deemed date of 30 June 2009 could not give the listed expiry
   dates of 2027 and 2028 (`deemed_cannot_reach_2027`).
3. Art. 6(4)(b): limiting the scope keeps the current expiry date; it is recorded as an outcome
   only. Art. 6(4)(a): a derogation declared obsolete cannot be relied on from the date the
   removal takes effect (`removedOn`).
4. A pending request for extension (Art. 6(4), first subparagraph) does not prolong validity.
5. Art. 2(4): the 40 km/h qualifier applies to both mobile machinery and agricultural and
   forestry tractors; above 40 km/h they are vehicles if they meet the motor-vehicle criteria.
6. Art. 1(1) exclusions, the facts of Art. 5(2) ("insufficient", "urgent need"), "safety is not
   compromised" (Art. 6(2), (5)), and compliance with the ADR, RID or ADN (Arts. 3 and 4) are
   Boolean inputs: the content of the international agreements is not modelled.
7. Art. 6(2) and (5) derogations and individual authorisations cover only transport within the
   territory of the Member State concerned (`Geography.national`), by the mode of the derogation.
   Whether an operation falls within the subject matter and conditions of a listed derogation or
   of an individual authorisation is not modelled: `outcome` is given only those that the
   operation meets.
10. Art. 1(1): an excluded operation is outside the Directive even if it is transport with a
   third country; Art. 4 is applied only to non-excluded transport with third countries.
11. Art. 1(5): that a construction requirement can never be based on Art. 1(5) rests on the
   grounds of C-120/19 (paragraphs 54 and 55); its operative part concerns only Art. 5(1).
12. Day boundaries are inclusive: an Art. 1(3) decision taken on 20 October 2009 is timely; the
   Art. 8a(2) report and opposition deadlines and the end of each five-year period are the last
   days on which the act may be done or the delegation runs.
8. Annex I.2(2) and II.2(3): the use of older tanks and vehicles or wagons is read as limited to
   national transport in both subparagraphs.
9. `referencedEdition` is meant for dates from 12 May 2026 (the consolidated version); earlier
   editions are not modelled.

Not modelled: the technical content of the ADR, RID and ADN, the full lists of national
derogations, Art. 8(2) (translation support), the comitology mapping of Art. 9 onto
Regulation 182/2011, and the Channel Tunnel and OSJD provisions of Annex II.2(7) and (8).
-/

namespace EuLaw.Transport.DangerousGoods

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (Period)

/-! ## Art. 2: modes, agreements, vehicles and wagons -/

/-- Art. 1(1): the three inland modes covered by the Directive. -/
inductive Mode where
  | road
  | rail
  | inlandWaterway
  deriving DecidableEq, Repr

/-- Art. 2(1) to (3): the international instruments applied. -/
inductive Agreement where
  | ADR
  | RID
  | ADN
  deriving DecidableEq, Repr

/-- Art. 3 with Annex I.1, Annex II.1 and Annex III.1: the agreement applied to each mode. -/
def Mode.agreement : Mode → Agreement
  | .road => .ADR
  | .rail => .RID
  | .inlandWaterway => .ADN

/-- Art. 3: the Annex governing each mode (Annex I road, Annex II rail, Annex III inland
    waterway). -/
def Mode.annex : Mode → Nat
  | .road => 1
  | .rail => 2
  | .inlandWaterway => 3

/-- Art. 3: each mode has its own agreement (Annexes I.1, II.1, III.1). -/
theorem agreement_injective (a b : Mode) : a.agreement = b.agreement → a = b := by
  cases a <;> cases b <;> decide

/-- Art. 2(4): kinds of road units. -/
inductive UnitKind where
  | motorVehicle
  | trailer
  | railVehicle
  | mobileMachinery
  | agriculturalOrForestryTractor
  deriving DecidableEq, Repr

/-- Art. 2(4): data of a unit, speeds in km/h. -/
structure RoadUnit where
  kind : UnitKind
  wheels : Nat
  designSpeedKmh : Nat
  speedWhenCarryingKmh : Nat
  deriving DecidableEq, Repr

/-- Art. 2(4): the definition of "vehicle" (Assumption 5 for the 40 km/h qualifier). -/
def isVehicle (v : RoadUnit) : Bool :=
  match v.kind with
  | .motorVehicle => v.wheels ≥ 4 && v.designSpeedKmh > 25
  | .trailer => true
  | .railVehicle => false
  | .mobileMachinery | .agriculturalOrForestryTractor =>
      v.speedWhenCarryingKmh > 40 && v.wheels ≥ 4 && v.designSpeedKmh > 25

/-- Art. 2(4): a tractor not exceeding 40 km/h when carrying dangerous goods is no vehicle. -/
theorem slow_tractor_not_vehicle (v : RoadUnit) (hk : v.kind = .agriculturalOrForestryTractor)
    (hs : v.speedWhenCarryingKmh ≤ 40) : isVehicle v = false := by
  unfold isVehicle
  rw [hk]
  have : ¬ (v.speedWhenCarryingKmh > 40) := by omega
  simp [this]

/-- Art. 2(5): a rail unit. -/
structure RailUnit where
  ownPropulsion : Bool
  runsOnOwnWheelsOnTracks : Bool
  carriesGoods : Bool
  deriving DecidableEq, Repr

/-- Art. 2(5): the definition of "wagon". -/
def isWagon (w : RailUnit) : Bool :=
  !w.ownPropulsion && w.runsOnOwnWheelsOnTracks && w.carriesGoods

/-! ## Art. 1: scope -/

/-- Art. 1(1): the activities included in transport. -/
inductive Activity where
  | carriage
  | loading
  | unloading
  | modalTransfer
  | stopNecessitated
  deriving DecidableEq, Repr

/-- Art. 1(1) and Art. 4: national transport, transport between Member States, or transport
    between Member States and third countries. -/
inductive Geography where
  | national
  | betweenMemberStates
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 1(1): a transport operation. `memberState` is the territory of a national operation;
    `carrierState` is the carrier's State of establishment (used for Art. 6(3)). -/
structure Operation where
  mode : Mode
  activity : Activity := .carriage
  geography : Geography := .national
  memberState : String := ""
  carrierState : String := ""
  armedForces : Bool := false
  seagoingVesselOnMaritimeWaterway : Bool := false
  ferryOnlyCrossing : Bool := false
  whollyWithinEnclosedArea : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(1), second subparagraph, points (a) to (d). -/
inductive Exclusion where
  | armedForces
  | seagoingOnMaritimeWaterway
  | ferryCrossing
  | enclosedArea
  deriving DecidableEq, Repr

/-- Art. 1(1), second subparagraph: the exclusions met by an operation. -/
def exclusions (op : Operation) : List Exclusion :=
  (if op.armedForces then [.armedForces] else []) ++
  (if op.seagoingVesselOnMaritimeWaterway then [.seagoingOnMaritimeWaterway] else []) ++
  (if op.ferryOnlyCrossing then [.ferryCrossing] else []) ++
  (if op.whollyWithinEnclosedArea then [.enclosedArea] else [])

/-- Art. 1(1): the Directive applies to transport within or between Member States not caught by
    an exclusion. Transport with third countries falls under Art. 4. -/
def inScope (op : Operation) : Bool :=
  op.geography != .thirdCountry && (exclusions op).isEmpty

/-- Art. 1(1)(a): transport by the armed forces is outside the Directive. -/
theorem armedForces_outside (op : Operation) (h : op.armedForces = true) :
    inScope op = false := by
  simp [inScope, exclusions, h]

/-- Art. 1(1)(d): transport wholly within an enclosed area is outside the Directive. -/
theorem enclosedArea_outside (op : Operation) (h : op.whollyWithinEnclosedArea = true) :
    inScope op = false := by
  simp [inScope, exclusions, h]

/-- Art. 1(1): the activity (loading, unloading, transfer, stops) does not affect the scope. -/
theorem scope_activity_irrelevant (op : Operation) (a : Activity) :
    inScope { op with activity := a } = inScope op := rfl

/-- Art. 1(2): Annex II, Section II.1, applies only while the Member State has a railway
    system. -/
def annexII1Applies (hasRailwaySystem : Bool) : Bool := hasRailwaySystem

/-- Art. 1(3): the three reasons for not applying Annex III, Section III.1. -/
inductive OptOutReason where
  | noInlandWaterways
  | notLinkedToOtherMemberStates
  | noDangerousGoodsCarried
  deriving DecidableEq, Repr

/-- Art. 13: publication in the Official Journal, OJ L 260, 30.9.2008. -/
def published : Date := ⟨2008, 9, 30⟩

/-- Art. 13: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 13: the Directive entered into force on 20 October 2008. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2008, 10, 20⟩ := by decide

/-- Art. 1(3): the decision must be taken within one year of entry into force. -/
def optOutDeadline : Date := entryIntoForce.addMonths 12

/-- Art. 7(2): last day on which Annex III.1 could be disapplied transitionally. -/
def transitionalIWEnd : Date := ⟨2011, 6, 30⟩

/-- Art. 1(3) and Art. 7(2): whether Annex III, Section III.1, applies in a Member State on `d`.
    `optOut` is a decision under Art. 1(3) with its date; `transitional` is the Art. 7(2)
    choice. -/
def annexIII1Applies (optOut : Option (OptOutReason × Date)) (transitional : Bool)
    (d : Date) : Bool :=
  match optOut with
  | some (_, decided) =>
      if decided ≤ optOutDeadline then false
      else !(transitional && decide (d ≤ transitionalIWEnd))
  | none => !(transitional && decide (d ≤ transitionalIWEnd))

/-- Art. 1(3): the opt-out deadline is 20 October 2009. -/
theorem optOutDeadline_eq : optOutDeadline = ⟨2009, 10, 20⟩ := by
  unfold optOutDeadline
  rw [entryIntoForce_eq]
  decide

/-- Art. 7(2): after 30 June 2011, Annex III.1 applies unless a timely Art. 1(3) decision was
    taken. -/
theorem annexIII1_after_2011 (transitional : Bool) (d : Date) (hd : transitionalIWEnd < d) :
    annexIII1Applies none transitional d = true := by
  have h : ¬ (d.toDays ≤ transitionalIWEnd.toDays) := by
    have : transitionalIWEnd.toDays < d.toDays := hd
    omega
  have hd : decide (d ≤ transitionalIWEnd) = false := decide_eq_false h
  simp only [annexIII1Applies, hd, Bool.and_false, Bool.not_false]

/-- Art. 1(4): the subjects of specific safety requirements. -/
inductive SpecificSafetyTopic where
  | vehiclesNotCovered
  | prescribedRoutes
  | passengerTrains
  deriving DecidableEq, Repr

/-- Art. 1(4): point (b) requires justification; points (a) and (c) do not. The duty to inform
    the Commission is not a condition of validity. -/
def art1_4Permitted (t : SpecificSafetyTopic) (justified : Bool) : Bool :=
  match t with
  | .prescribedRoutes => justified
  | _ => true

/-! ## Arts. 1(5) and 5: national measures -/

/-- Arts. 1(5) and 5(1): a national measure on the transport of dangerous goods. -/
structure NationalMeasure where
  /-- Whether its ground has any connection with safety during transport. -/
  linkedToTransportSafety : Bool
  /-- Whether it lays down construction requirements (C-120/19). -/
  constructionRequirement : Bool
  /-- Whether it concerns national transport only. -/
  nationalTransportOnly : Bool
  /-- Whether it concerns only vehicles, wagons and vessels registered or put into circulation
      in the territory. -/
  domesticFleetOnly : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1), as interpreted in C-120/19 (operative part, point 1): more stringent provisions on
    grounds of transport safety, other than construction requirements, for national transport by
    the domestic fleet. -/
def art5_1Permitted (m : NationalMeasure) : Bool :=
  m.linkedToTransportSafety && !m.constructionRequirement && m.nationalTransportOnly &&
    m.domesticFleetOnly

/-- Art. 1(5), as interpreted in C-120/19 (paragraphs 51, 54 and 55): regulation or prohibition
    strictly for reasons with no connection with safety during transport; construction
    requirements cannot be laid down on that basis. -/
def art1_5Permitted (m : NationalMeasure) : Bool :=
  !m.linkedToTransportSafety && !m.constructionRequirement

/-- Art. 5(1) and Art. 1(5), C-120/19 (paragraph 55): a construction requirement is permitted
    under neither provision. -/
theorem construction_requirement_excluded (m : NationalMeasure)
    (h : m.constructionRequirement = true) :
    art5_1Permitted m = false ∧ art1_5Permitted m = false := by
  simp [art5_1Permitted, art1_5Permitted, h]

/-- Arts. 1(5) and 5(1): the two grounds are mutually exclusive. -/
theorem grounds_exclusive (m : NationalMeasure) :
    !(art5_1Permitted m && art1_5Permitted m) = true := by
  cases h : m.linkedToTransportSafety <;> simp [art5_1Permitted, art1_5Permitted, h]

/-- Art. 5(1): no more stringent provision for vehicles registered in another Member State. -/
theorem art5_1_domestic_only (m : NationalMeasure) (h : m.domesticFleetOnly = false) :
    art5_1Permitted m = false := by
  simp [art5_1Permitted, h]

/-! ## Art. 6: derogations and their lifecycle -/

/-- Art. 6(2): grounds for a derogation. -/
inductive Ground where
  /-- Art. 6(2)(a): small quantities. -/
  | smallQuantities
  /-- Art. 6(2)(b)(i): local transport over short distances. -/
  | localShortDistance
  /-- Art. 6(2)(b)(ii): local rail transport on designated routes. -/
  | localRailDesignatedRoute
  deriving DecidableEq, Repr

/-- Annexes I.3, II.3, III.3: the ground code in the numbering ("a", "bi", "bii"). -/
def Ground.code : Ground → String
  | .smallQuantities => "a"
  | .localShortDistance => "bi"
  | .localRailDesignatedRoute => "bii"

/-- Annexes I.3, II.3, III.3: the mode code in the numbering ("RO", "RA", "IW"). -/
def Mode.code : Mode → String
  | .road => "RO"
  | .rail => "RA"
  | .inlandWaterway => "IW"

/-- Annexes I.3, II.3, III.3: the identifier of a national derogation. -/
structure DerogationId where
  mode : Mode
  ground : Ground
  memberState : String
  number : Nat
  deriving DecidableEq, Repr

/-- Annexes I.3, II.3, III.3: the printed code, e.g. "RO-a-BE-2". -/
def DerogationId.code (i : DerogationId) : String :=
  s!"{i.mode.code}-{i.ground.code}-{i.memberState}-{i.number}"

/-- Art. 6(2)(b)(ii): ground (b)(ii) exists for rail only. -/
def DerogationId.wellFormed (i : DerogationId) : Bool :=
  i.ground != .localRailDesignatedRoute || i.mode == .rail

/-- Art. 6(2): a Member State's request for a derogation. -/
structure Request where
  mode : Mode
  ground : Ground
  safetyNotCompromised : Bool
  mediumOrHighRadioactivity : Bool := false
  conditionsNoMoreStringent : Bool := true
  shortDistance : Bool := false
  designatedRoute : Bool := false
  definedIndustrialProcess : Bool := false
  closelyControlled : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(2): the conditions the Commission examines before authorising. -/
def requestEligible (r : Request) : Bool :=
  r.safetyNotCompromised &&
    match r.ground with
    | .smallQuantities => !r.mediumOrHighRadioactivity && r.conditionsNoMoreStringent
    | .localShortDistance => r.shortDistance
    | .localRailDesignatedRoute =>
        r.mode == .rail && r.designatedRoute && r.definedIndustrialProcess && r.closelyControlled

/-- Art. 6(2)(a): no derogation for small quantities of substances of medium or high
    radioactivity. -/
theorem no_radioactive_small_quantities (r : Request) (hg : r.ground = .smallQuantities)
    (hr : r.mediumOrHighRadioactivity = true) : requestEligible r = false := by
  simp [requestEligible, hg, hr]

/-- Art. 6(2): no derogation where safety is compromised. -/
theorem no_derogation_unsafe (r : Request) (h : r.safetyNotCompromised = false) :
    requestEligible r = false := by
  simp [requestEligible, h]

/-- Art. 6(3): an authorisation decision: date and the expiry date it fixes. -/
structure Authorisation where
  authorisedOn : Date
  expiry : Date
  deriving DecidableEq, Repr

/-- Art. 6(3): last day of six years from the date of authorisation, by Art. 3(2)(c) of
    Regulation 1182/71 (Assumption 1). -/
def sixYearBound (auth : Date) : Nat := Period.lastDay auth (.years 6)

/-- Art. 6(3): the six-year bound is the same calendar date six years later. -/
theorem sixYearBound_eq (auth : Date) : sixYearBound auth = (auth.addMonths 72).toDays := rfl

/-- Art. 6(3) and (4): the fixed period does not exceed six years from authorisation. -/
def Authorisation.wellFormed (a : Authorisation) : Bool :=
  decide (a.authorisedOn ≤ a.expiry) && decide (a.expiry.toDays ≤ sixYearBound a.authorisedOn)

/-- Art. 6(3), first subparagraph, last sentence: unless indicated otherwise, six years. -/
def defaultAuthorisation (d : Date) : Authorisation := ⟨d, d.addMonths 72⟩

/-- Art. 6(3): the existing derogations are deemed authorised on 30 June 2009. -/
def deemedAuthorisation : Date := ⟨2009, 6, 30⟩

/-- Art. 6(3): a derogation is valid on `d` from its authorisation to its expiry date included
    (Assumption 1). -/
def Authorisation.validOn (a : Authorisation) (d : Date) : Bool :=
  decide (a.authorisedOn ≤ d) && decide (d ≤ a.expiry)

/-- Art. 6(3): the default authorisation of a valid date is well formed. -/
theorem default_wellFormed (d : Date) (hd : d.Valid) :
    (defaultAuthorisation d).wellFormed = true := by
  have e1 : decide (d ≤ d.addMonths 72) = true :=
    decide_eq_true (show d ≤ d.addMonths 72 from Date.toDays_le_addMonths hd 72)
  have e2 : decide ((d.addMonths 72).toDays ≤ sixYearBound d) = true :=
    decide_eq_true (show (d.addMonths 72).toDays ≤ sixYearBound d from Nat.le_refl _)
  show (decide (d ≤ d.addMonths 72) && decide ((d.addMonths 72).toDays ≤ sixYearBound d)) = true
  rw [e1, e2]
  rfl

/-- Art. 6(3): the existing derogations, by default, expired on 30 June 2015. -/
theorem deemed_default_expiry : (defaultAuthorisation deemedAuthorisation).expiry = ⟨2015, 6, 30⟩ := by
  decide

/-- Art. 6(4), Assumption 2: counted from the deemed date, no authorisation could run to
    30 June 2027, an expiry date listed in the Annexes; renewals run from their own decision. -/
theorem deemed_cannot_reach_2027 :
    (Authorisation.wellFormed ⟨deemedAuthorisation, ⟨2027, 6, 30⟩⟩) = false := by decide

/-- Art. 6(3): a valid authorisation never covers a day beyond six years from its decision. -/
theorem validOn_le_bound (a : Authorisation) (hw : a.wellFormed = true) (d : Date)
    (hv : a.validOn d = true) : d.toDays ≤ sixYearBound a.authorisedOn := by
  simp only [Authorisation.wellFormed, Authorisation.validOn, Bool.and_eq_true,
    decide_eq_true_eq] at hw hv
  have h1 : d.toDays ≤ a.expiry.toDays := hv.2
  omega

/-- Art. 6(3): after its expiry date an authorisation is not valid. -/
theorem validOn_expired (a : Authorisation) (d : Date) (h : a.expiry < d) :
    a.validOn d = false := by
  have h1 : a.expiry.toDays < d.toDays := h
  have h2 : ¬ (d.toDays ≤ a.expiry.toDays) := by omega
  have hd : decide (d ≤ a.expiry) = false := decide_eq_false h2
  simp only [Authorisation.validOn, hd, Bool.and_false]

/-- Art. 6(2) to (4): a national derogation with its successive authorisations (initial and
    renewals), a pending extension request, and the date on which a removal under
    Art. 6(4)(a) takes effect. -/
structure Derogation where
  id : DerogationId
  authorisations : List Authorisation
  extensionRequested : Bool := false
  removedOn : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 6(3) and (4): the derogation can be relied on on `d` if one of its authorisations is
    valid on `d` and it has not been removed (Assumptions 1, 3, 4). -/
def Derogation.canRelyOn (der : Derogation) (d : Date) : Bool :=
  (match der.removedOn with
    | some r => decide (d < r)
    | none => true) &&
  der.authorisations.any (fun a => a.validOn d)

/-- Art. 6(4), first subparagraph: renewal adds a new authorisation decision and settles the
    request. -/
def Derogation.renew (der : Derogation) (a : Authorisation) : Derogation :=
  { der with authorisations := der.authorisations ++ [a], extensionRequested := false }

/-- Art. 6(4)(a): declaring the derogation obsolete and removing it from the Annex. -/
def Derogation.removeAsObsolete (der : Derogation) (on : Date) : Derogation :=
  { der with removedOn := some on }

/-- Helper for Art. 6(3): no valid authorisation, no reliance. -/
theorem cannot_rely_of_none_valid (der : Derogation) (d : Date)
    (h : ∀ a ∈ der.authorisations, a.validOn d = false) : der.canRelyOn d = false := by
  have hany : der.authorisations.any (fun a => a.validOn d) = false := by
    rw [List.any_eq_false]
    intro a ha hv
    rw [h a ha] at hv
    exact absurd hv (by decide)
  unfold Derogation.canRelyOn
  rw [hany, Bool.and_false]

/-- Art. 6(3): an expired derogation cannot be relied on. -/
theorem expired_cannot_rely (der : Derogation) (d : Date)
    (h : ∀ a ∈ der.authorisations, a.expiry < d) : der.canRelyOn d = false :=
  cannot_rely_of_none_valid der d (fun a ha => validOn_expired a d (h a ha))

/-- Art. 6(4), Assumption 4: requesting an extension does not prolong validity. -/
theorem request_does_not_extend (der : Derogation) (b : Bool) (d : Date) :
    { der with extensionRequested := b }.canRelyOn d = der.canRelyOn d := rfl

/-- Art. 6(4): a renewal never withdraws validity already granted. -/
theorem renew_keeps (der : Derogation) (a : Authorisation) (d : Date)
    (h : der.canRelyOn d = true) : (der.renew a).canRelyOn d = true := by
  simp only [Derogation.canRelyOn, Derogation.renew, List.any_append, Bool.and_eq_true,
    Bool.or_eq_true] at *
  exact ⟨h.1, Or.inl h.2⟩

/-- Art. 6(4)(a): once removal takes effect, the derogation cannot be relied on. -/
theorem removed_cannot_rely (der : Derogation) (on d : Date) (h : on ≤ d) :
    (der.removeAsObsolete on).canRelyOn d = false := by
  have h1 : on.toDays ≤ d.toDays := h
  have h2 : ¬ (d.toDays < on.toDays) := by omega
  have hd : decide (d < on) = false := decide_eq_false h2
  simp only [Derogation.canRelyOn, Derogation.removeAsObsolete, hd, Bool.false_and]

/-- Art. 6(3): with well-formed authorisations, reliance on `d` implies a decision of at most six
    years before `d`. -/
theorem rely_within_six_years (der : Derogation) (d : Date)
    (hw : ∀ a ∈ der.authorisations, a.wellFormed = true) (h : der.canRelyOn d = true) :
    ∃ a ∈ der.authorisations, a.authorisedOn ≤ d ∧ d.toDays ≤ sixYearBound a.authorisedOn := by
  simp only [Derogation.canRelyOn, Bool.and_eq_true, List.any_eq_true] at h
  obtain ⟨a, ha, hv⟩ := h.2
  refine ⟨a, ha, ?_, validOn_le_bound a (hw a ha) d hv⟩
  simp only [Authorisation.validOn, Bool.and_eq_true, decide_eq_true_eq] at hv
  exact hv.1

/-- Art. 6(3): non-vacuity witness, a derogation authorised on 31 August 2021 until
    30 June 2027 can be relied on on its expiry date. -/
def witnessDerogation : Derogation :=
  { id := ⟨.road, .smallQuantities, "BE", 4⟩, authorisations := [⟨⟨2021, 8, 31⟩, ⟨2027, 6, 30⟩⟩] }

/-- Art. 6(3): the witness can be relied on on its expiry date. -/
theorem witness_relied_on : witnessDerogation.canRelyOn ⟨2027, 6, 30⟩ = true := by decide

/-- Art. 6(4): counterexample to a six-year bound counted from the first authorisation: after a
    renewal decided on 15 June 2027, the derogation is relied on beyond six years from
    31 August 2021. -/
theorem renewal_exceeds_first_six_years :
    sixYearBound ⟨2021, 8, 31⟩ < (⟨2032, 1, 1⟩ : Date).toDays ∧
      (witnessDerogation.renew ⟨⟨2027, 6, 15⟩, ⟨2033, 6, 15⟩⟩).canRelyOn ⟨2032, 1, 1⟩ = true := by
  decide

/-- Art. 6(4): outcomes of the Commission's review of an extension request. -/
inductive ReviewOutcome where
  | declareObsolete
  | limitScope
  | renew
  deriving DecidableEq, Repr

/-- Art. 6(4), second and third subparagraphs: without an amendment of Section .1 affecting the
    subject matter the Commission shall renew; with one it may choose (a), (b) or (c). -/
def permittedOutcomes (annexAmended : Bool) : List ReviewOutcome :=
  if annexAmended then [.declareObsolete, .limitScope, .renew] else [.renew]

/-- Art. 6(4), second subparagraph: without an amendment, neither removal nor limitation. -/
theorem no_removal_without_amendment :
    ReviewOutcome.declareObsolete ∉ permittedOutcomes false ∧
      ReviewOutcome.limitScope ∉ permittedOutcomes false := by decide

/-- Art. 6(4): renewal is available in both cases. -/
theorem renew_always_permitted (b : Bool) : ReviewOutcome.renew ∈ permittedOutcomes b := by
  cases b <;> decide

/-- Art. 6(5): an individual authorisation by a Member State. -/
structure IndividualAuthorisation where
  safetyNotCompromised : Bool
  clearlyDefined : Bool
  validFrom : Date
  validUntil : Option Date
  deriving DecidableEq, Repr

/-- Art. 6(5): it covers `d` only if safe, clearly defined and limited in time. -/
def IndividualAuthorisation.coversOn (ia : IndividualAuthorisation) (d : Date) : Bool :=
  ia.safetyNotCompromised && ia.clearlyDefined &&
    (match ia.validUntil with
      | none => false
      | some u => decide (ia.validFrom ≤ d) && decide (d ≤ u))

/-- Art. 6(5): an authorisation not limited in time covers nothing. -/
theorem unlimited_individual_invalid (ia : IndividualAuthorisation) (d : Date)
    (h : ia.validUntil = none) : ia.coversOn d = false := by
  simp [IndividualAuthorisation.coversOn, h]

/-- Art. 6(1): languages other than those of the Annexes, for operations within the territory of
    a Member State that authorises them. -/
def languageAccepted (annexLanguage msAuthorisesOther : Bool) (op : Operation) : Bool :=
  annexLanguage || (msAuthorisesOther && op.geography == .national)

/-! ## Art. 3: legality of an operation -/

/-- Art. 3 and Art. 6: the basis on which an operation is lawful. -/
inductive Basis where
  | annexCompliance
  | nationalDerogation
  | individualAuthorisation
  deriving DecidableEq, Repr

/-- Art. 1(1), Art. 3, Art. 4 and Art. 6: the result for an operation. -/
inductive Outcome where
  | outsideScope
  | thirdCountryRegime
  | authorised (b : Basis)
  | prohibited
  deriving DecidableEq, Repr

/-- Art. 6(2) (Assumption 7): a derogation applies to national transport of its mode in its
    Member State; the carrier's establishment is irrelevant (Art. 6(3), second subparagraph). -/
def Derogation.appliesTo (der : Derogation) (op : Operation) : Bool :=
  der.id.mode == op.mode && op.geography == .national && op.memberState == der.id.memberState

/-- Art. 3(1) and (2), with Art. 6: an in-scope operation is authorised if it complies with the
    applicable Section .1, or relies on a valid national derogation, or on an individual
    authorisation; otherwise it is prohibited. `compliesWithAnnex` is an input (Assumption 6);
    `ders` and `indiv` are those whose subject matter and conditions the operation meets
    (Assumption 7). -/
def outcome (op : Operation) (d : Date) (compliesWithAnnex : Bool) (ders : List Derogation)
    (indiv : Option IndividualAuthorisation) : Outcome :=
  if !inScope op then
    (if op.geography == .thirdCountry && (exclusions op).isEmpty then .thirdCountryRegime
     else .outsideScope)
  else if compliesWithAnnex then .authorised .annexCompliance
  else if ders.any (fun der => der.appliesTo op && der.canRelyOn d) then
    .authorised .nationalDerogation
  else if op.geography == .national && (indiv.map (·.coversOn d)).getD false then
    .authorised .individualAuthorisation
  else .prohibited

/-- Art. 3(1) with Art. 6(3): an in-scope operation that does not comply with the Annex, whose
    only cover is expired derogations and which has no individual authorisation, is
    prohibited: an expired derogation cannot be relied on. -/
theorem expired_derogation_prohibited (op : Operation) (d : Date) (ders : List Derogation)
    (hg : op.geography = .national) (hs : inScope op = true)
    (hexp : ∀ der ∈ ders, ∀ a ∈ der.authorisations, a.expiry < d) :
    outcome op d false ders none = .prohibited := by
  have hany : ders.any (fun der => der.appliesTo op && der.canRelyOn d) = false := by
    rw [List.any_eq_false]
    intro der hd hv
    rw [expired_cannot_rely der d (hexp der hd), Bool.and_false] at hv
    exact absurd hv (by decide)
  simp [outcome, hg, hs, hany]

/-- Art. 3(2): compliance with the Annex suffices for an in-scope operation. -/
theorem compliant_authorised (op : Operation) (d : Date) (ders : List Derogation)
    (indiv : Option IndividualAuthorisation) (hs : inScope op = true) :
    outcome op d true ders indiv = .authorised .annexCompliance := by
  simp [outcome, hs]

/-- Art. 6(3), second subparagraph: the outcome does not depend on the carrier's State of
    establishment. -/
theorem outcome_nondiscriminatory (op : Operation) (s : String) (d : Date) (c : Bool)
    (ders : List Derogation) (indiv : Option IndividualAuthorisation) :
    outcome { op with carrierState := s } d c ders indiv = outcome op d c ders indiv := rfl

/-- Art. 4: transport with third countries is authorised if it complies with the ADR, RID or ADN,
    unless the Annexes indicate otherwise (`annexOverride`). -/
def art4Authorised (compliesWithAgreement : Bool) (annexOverride : Option Bool) : Bool :=
  match annexOverride with
  | some b => b
  | none => compliesWithAgreement

/-! ## Art. 5(2): urgent measures -/

/-- Art. 5(2): urgent national measures after an accident or incident. The Commission's decision
    on authorisation and duration is an `Authorisation`. -/
structure UrgentMeasure where
  accidentOrIncidentInTerritory : Bool
  provisionsInsufficient : Bool
  urgentNeed : Bool
  notifiedAtPlanningStage : Bool
  commissionDecision : Option Authorisation
  deriving DecidableEq, Repr

/-- Art. 5(2): the measure may be implemented on `d` only within the authorised duration. -/
def UrgentMeasure.mayImplement (m : UrgentMeasure) (d : Date) : Bool :=
  m.accidentOrIncidentInTerritory && m.provisionsInsufficient && m.urgentNeed &&
    m.notifiedAtPlanningStage && (m.commissionDecision.map (·.validOn d)).getD false

/-- Art. 5(2): no implementation without the Commission's authorisation. -/
theorem urgent_needs_authorisation (m : UrgentMeasure) (d : Date)
    (h : m.commissionDecision = none) : m.mayImplement d = false := by
  simp [UrgentMeasure.mayImplement, h]

/-! ## Art. 7 and Sections I.2, II.2, III.2: transitional provisions -/

/-- Art. 7(1) with Annex I.2(1) and II.2(1): derogations under Art. 4 of Directives 94/55/EC
    and 96/49/EC could be maintained until 31 December 2010 at the latest. -/
def oldDerogationsEnd : Date := ⟨2010, 12, 31⟩

/-- Art. 7(1) with Annex I.2(1) and II.2(1): maintainable on `d` unless the Annex was amended
    earlier to reflect the UN Recommendations. -/
def oldDerogationMaintainable (d : Date) (annexAmendedForUN : Bool) : Bool :=
  !annexAmendedForUN && decide (d ≤ oldDerogationsEnd)

/-- Annex I.2(2) and II.2(3): cut-off date of 1 January 1997. -/
def legacyCutoff : Date := ⟨1997, 1, 1⟩

/-- Annex I.2(2) and II.2(3): an old tank, vehicle or wagon. -/
structure LegacyEquipment where
  constructedOn : Date
  compliesNational1996 : Bool
  compliesPriorDirectiveAtConstruction : Bool
  maintainedToSafetyLevels : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1) with Annex I.2(2) (road, Directive 94/55/EC) and II.2(3) (rail, Directive
    96/49/EC): use of non-compliant older equipment in national transport (Assumption 8). -/
def legacyUsable (e : LegacyEquipment) (msAuthorises nationalTransport : Bool) : Bool :=
  nationalTransport &&
    if e.constructedOn < legacyCutoff then
      msAuthorises && e.compliesNational1996 && e.maintainedToSafetyLevels
    else e.compliesPriorDirectiveAtConstruction

/-- Annex II.2(2): cut-off date of 1 July 2005 for 1 520/1 524 mm gauge wagons. -/
def broadGaugeCutoff : Date := ⟨2005, 7, 1⟩

/-- Art. 7(1) with Annex II.2(2): 1 520/1 524 mm gauge wagons and tank wagons built before
    1 July 2005 under Annex II to the SMGS or national provisions in force on 30 June 2005. -/
def broadGaugeUsable (gaugeMm : Nat) (constructedOn : Date) (smgsOrNational maintained
    msAuthorises : Bool) : Bool :=
  (gaugeMm == 1520 || gaugeMm == 1524) && decide (constructedOn < broadGaugeCutoff) &&
    smgsOrNational && maintained && msAuthorises

/-- Art. 7(2) with Annex III.2(2): certificates issued before or during the transitional period
    are valid until 30 June 2016 unless a shorter period is indicated. -/
def iwCertificateValid (d : Date) (statedExpiry : Option Date) : Bool :=
  decide (d ≤ ⟨2016, 6, 30⟩) &&
    (match statedExpiry with
      | some e => decide (d ≤ e)
      | none => true)

/-! ## Arts. 8 and 8a: adaptation of the Annexes -/

/-- Art. 8(1): publication of Delegated Directive 2026/2154 (OJ L, 2026/2154, 7.12.2026). -/
def delDir2026_2154Published : Date := ⟨2026, 12, 7⟩

/-- Art. 8(1): Delegated Directive 2026/2154 enters into force on the twentieth day following
    that of its publication (its Art. 3). -/
def delDir2026_2154InForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce delDir2026_2154Published none

/-- Art. 8(1): transposition date of Delegated Directive 2026/2154 (its Art. 2(1)). -/
def delDir2026_2154Transposition : Date := ⟨2027, 6, 30⟩

/-- Art. 8(1) with Annexes I.1, II.1, III.1: edition year of the ADR, RID and ADN referred to by
    the Directive on `d` (Assumption 9: dates from 12 May 2026). -/
def referencedEdition (d : Date) : Nat :=
  if delDir2026_2154InForce ≤ d then 2027 else 2025

/-- Art. 8(1): Delegated Directive 2026/2154 enters into force on 27 December 2026, before its
    transposition date. -/
theorem delDir2026_2154_dates :
    delDir2026_2154InForce = ⟨2026, 12, 27⟩ ∧ delDir2026_2154InForce < delDir2026_2154Transposition := by
  decide

/-- Art. 8(1): the referenced edition never goes back. -/
theorem referencedEdition_mono (a b : Date) (h : a ≤ b) :
    referencedEdition a ≤ referencedEdition b := by
  have h1 : a.toDays ≤ b.toDays := h
  unfold referencedEdition
  by_cases ha : delDir2026_2154InForce ≤ a
  · have ha' : delDir2026_2154InForce.toDays ≤ a.toDays := ha
    have hb : delDir2026_2154InForce ≤ b := show delDir2026_2154InForce.toDays ≤ b.toDays by omega
    simp [ha, hb]
  · by_cases hb : delDir2026_2154InForce ≤ b <;> simp [ha, hb]

/-- Art. 8a(2): start of the delegation. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 8a(2): end of the `n`-th five-year period (`n = 0` for the first). -/
def delegationPeriodEnd (n : Nat) : Date := delegationStart.addMonths (60 * (n + 1))

/-- Art. 8a(2): report not later than nine months before the end of the period. -/
def reportDeadline (n : Nat) : Date := delegationStart.addMonths (60 * (n + 1) - 9)

/-- Art. 8a(2): opposition to extension not later than three months before the end. -/
def oppositionDeadline (n : Nat) : Date := delegationStart.addMonths (60 * (n + 1) - 3)

/-- Art. 8a(2): the first period ends on 26 July 2024; report by 26 October 2023; opposition by
    26 April 2024; in that order. -/
theorem first_period_dates :
    delegationPeriodEnd 0 = ⟨2024, 7, 26⟩ ∧ reportDeadline 0 = ⟨2023, 10, 26⟩ ∧
      oppositionDeadline 0 = ⟨2024, 4, 26⟩ ∧ reportDeadline 0 < oppositionDeadline 0 ∧
      oppositionDeadline 0 < delegationPeriodEnd 0 := by decide

/-- Art. 8a(2) and (3): whether the delegation covers `d`. `opposed` is a timely opposition to
    the extension after period `n`; `revocationEffective` the date a revocation takes effect. -/
def delegationCovers (opposed : Option (Nat × Date)) (revocationEffective : Option Date)
    (d : Date) : Bool :=
  decide (delegationStart ≤ d) &&
    (match opposed with
      | some (n, on) => !(decide (on ≤ oppositionDeadline n)) || decide (d ≤ delegationPeriodEnd n)
      | none => true) &&
    (match revocationEffective with
      | some r => decide (d < r)
      | none => true)

/-- Art. 8a(3): a revocation takes effect the day following publication or a later date
    specified in it. -/
def revocationEffect (published : Date) (later : Option Date) : Date :=
  match later with
  | some l => if published.addDays 1 ≤ l then l else published.addDays 1
  | none => published.addDays 1

/-- Art. 8a(6): end of the objection period, two months from notification, extended by two
    months on request. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 8a(6): a delegated act may enter into force on `d` if no objection was expressed and
    either the period expired before `d` or both institutions declared they would not object. -/
def delegatedActMayEnter (notified : Date) (extended objection bothWaived : Bool)
    (d : Date) : Bool :=
  !objection && (bothWaived || decide (objectionPeriodEnd notified extended < d))

/-- Art. 8a(6): an objection blocks entry into force. -/
theorem objection_blocks (n : Date) (e w : Bool) (d : Date) :
    delegatedActMayEnter n e true w d = false := by
  simp [delegatedActMayEnter]

/-! ## Art. 9: committee -/

/-- Art. 9(2): the period of Art. 5(6) of Decision 1999/468/EC, in months, as printed in the
    Directive. Decision 1999/468/EC was repealed by Regulation 182/2011, whose Art. 13(1)(c)
    converts references to its regulatory procedure (see `Institutions/Comitology.lean`); the
    conversion is not modelled here. -/
def councilPeriodMonths : Nat := 3

/-- Art. 9(2): end of the Council's period from referral. -/
def councilPeriodEnd (referral : Date) : Date := referral.addMonths councilPeriodMonths

/-! ## Arts. 10 to 14: final provisions -/

/-- Art. 10(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2009, 6, 30⟩

/-- Art. 12(1): date from which the four directives are repealed. -/
def repealDate : Date := ⟨2009, 6, 30⟩

/-- Art. 12(1): the repealed directives. -/
def repealedDirectives : List String := ["94/55/EC", "96/49/EC", "96/35/EC", "2000/18/EC"]

/-- Art. 12(2): the repealed decisions. -/
def repealedDecisions : List String := ["2005/263/EC", "2005/180/EC"]

/-- Art. 11: the provision deleted in another act. -/
def deletedProvision : String := "Article 6 of Directive 2006/87/EC"

/-- Art. 12(1), second subparagraph: certificates issued under the repealed directives remain
    valid until their expiry dates. -/
def oldCertificateValid (expiry d : Date) : Bool := decide (d ≤ expiry)

/-- Art. 14: the addressees. -/
inductive Addressee where
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 14: the Directive is addressed to the Member States. -/
def addressees : List Addressee := [.memberStates]

/-- Arts. 10, 12 and 13: entry into force precedes transposition and repeal, which coincide. -/
theorem final_dates_ordered :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline = repealDate := by decide

/-! ## Annexes I.3, II.3, III.3: listed derogations (sample) -/

/-- Annexes I.3, II.3, III.3: a listed derogation and its expiry date. -/
structure ListedDerogation where
  id : DerogationId
  expiry : Date
  deriving DecidableEq, Repr

/-- Annexes I.3, II.3, III.3: eight derogations as listed in the consolidated text (expiry dates
    read there; RO-bi-DE-5 says "End of the period of validity"). -/
def sampleListed : List ListedDerogation :=
  [ ⟨⟨.road, .smallQuantities, "BE", 2⟩, ⟨2028, 12, 31⟩⟩,
    ⟨⟨.road, .smallQuantities, "BE", 4⟩, ⟨2027, 6, 30⟩⟩,
    ⟨⟨.road, .smallQuantities, "AT", 1⟩, ⟨2028, 6, 30⟩⟩,
    ⟨⟨.road, .localShortDistance, "DE", 5⟩, ⟨2028, 6, 30⟩⟩,
    ⟨⟨.road, .localShortDistance, "DE", 7⟩, ⟨2027, 12, 31⟩⟩,
    ⟨⟨.rail, .smallQuantities, "DE", 2⟩, ⟨2027, 6, 30⟩⟩,
    ⟨⟨.rail, .localRailDesignatedRoute, "DE", 2⟩, ⟨2027, 6, 30⟩⟩,
    ⟨⟨.inlandWaterway, .localShortDistance, "DE", 1⟩, ⟨2027, 6, 30⟩⟩ ]

/-- Art. 6(3) with the Annexes: a listed derogation can be relied on until its expiry date. -/
def ListedDerogation.validOn (e : ListedDerogation) (d : Date) : Bool := decide (d ≤ e.expiry)

/-- Art. 6(2)(b)(ii): the sample identifiers are well formed. -/
theorem sample_wellFormed : sampleListed.all (fun e => e.id.wellFormed) = true := by decide

/-- Art. 6(3): none of the sample derogations can be relied on from 1 January 2029. -/
theorem sample_expired_2029 :
    sampleListed.all (fun e => !(e.validOn ⟨2029, 1, 1⟩)) = true := by decide

/-- Art. 6(3), Assumption 1: the listed expiry date of 31 December 2028 is a Sunday, so the
    Annexes use calendar dates without a working-day shift. -/
theorem expiry_2028_sunday : (⟨2028, 12, 31⟩ : Date).weekday = .sunday := by decide

end EuLaw.Transport.DangerousGoods
