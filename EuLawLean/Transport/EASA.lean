import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2018/1139: EASA Basic Regulation (scope, Annex I, unmanned aircraft, safeguard, flexibility, fines)

Source: Regulation (EU) 2018/1139 of the European Parliament and of the Council of 4 July 2018 on
common rules in the field of civil aviation and establishing a European Union Aviation Safety
Agency, OJ L 212, 22.8.2018, p. 1, ELI <http://data.europa.eu/eli/reg/2018/1139/oj>,
CELEX 32018R1139.

Version used: the consolidated text 02018R1139-20260802, retrieved from CELLAR, which includes
Delegated Regulation (EU) 2021/1087 (M1), Regulation (EU) 2024/1689 (M2, the AI Act: paragraphs
on AI systems that are safety components in Arts. 17, 19, 43, 47, 57 and 58, among them the last
subparagraph of Art. 57 and Art. 58(3)), Regulation (EU) 2024/2803 (M3, Single European Sky
recast: Arts. 2, 3, 41, 42, 62, 92 and Annexes VII and VIII), Delegated Regulation (EU) 2025/870
(M4, Art. 9: environmental standards of Annex 16 to the Chicago Convention as applicable on
1 January 2024) and Regulation (EU) 2026/1744 (M5, published 24 July 2026: AI paragraphs in
Arts. 27, 31, 32, 36, 39, 50 and 53). CELLAR records no amending act after the date of this
consolidated version.

## Checked figures and rules

* Art. 2(1): scope: (a) design and production under the oversight of the Agency or a Member
  State; (b) aircraft (i) registered in a Member State unless responsibilities were transferred
  to a third country and a third-country operator operates it, (ii) registered in a third
  country and operated by a Union operator, (iii) unregistered unmanned aircraft operated in the
  Union by a Union operator; (c) operation by third-country operators into, within or out of the
  Union; (e) aerodromes open to public use, serving commercial air transport, with a paved
  instrument runway of 800 metres or more or serving helicopters only under instrument procedures.
* Art. 2(3): not applicable to (a) military, customs, police, search and rescue, firefighting,
  border control, coastguard or similar State activities; (b) military aerodromes; (d) Annex I
  aircraft, unless a certificate was issued or deemed issued under Regulation (EC) No 216/2008.
* Art. 2(4): Annex I points 1(e) to (i), design, production and maintenance only: the Regulation
  applies if a type certificate was applied for (Art. 11) or a declaration made (Art. 18(1)(a)),
  the type is intended for serial production and its design was not previously approved under
  national law.
* Art. 2(6): a Member State may apply Sections I, II, III or VII of Chapter III to State
  activities. Art. 2(7): aerodrome exemption at no more than 10 000 commercial passengers and
  no more than 850 cargo movements per year; revocation after three consecutive years above
  either figure.
* Art. 2(8): opt-out for (a) aeroplanes (not unmanned) with at most two seats, stall speed at
  most 45 knots CAS, MTOM at most 600 kg (650 kg on water); (b) helicopters (not unmanned), two
  seats, 600 kg (650 kg on water); (c) sailplanes and powered sailplanes (not unmanned), two
  seats, 600 kg. Barred for aircraft with a certificate issued or deemed issued under 216/2008 or
  this Regulation, or a declaration made under this Regulation. Art. 2(9): an organisation
  carrying out design and production may stay under the Regulation.
* Art. 3: definitions (13) aircraft operator, (24) commercial air transport, (28) aircraft,
  (30) unmanned aircraft.
* Annex I point 1 (manned aircraft only): (a) historic: design before 1 January 1955 and
  production stopped before 1 January 1975, or clear historical relevance; (b) research,
  experimental or scientific, very limited numbers; (c) at least 51 % amateur-built for own
  purposes without commercial objective; (d) ex-military, unless of a type with an Agency design
  standard; (e) the table: single-seater 300 kg (aeroplane, helicopter, powered parachute,
  powered sailplane), 250 kg (sailplane), plus 30 kg amphibian or floatplane/helicopter, plus
  15 kg airframe mounted total recovery parachute; two-seater 450 kg, 400 kg, plus 45 kg, plus
  25 kg; aeroplanes also need a stall speed of at most 35 knots CAS; (f) gyroplanes, one or two
  seats, MTOM at most 600 kg; (g) replicas of (a) or (d) with similar structural design;
  (h) balloons and airships, single or double occupancy, at most 1 200 m3 (hot air) or 400 m3
  (other gas); (i) any other manned aircraft with a maximum empty mass, fuel included, of at most
  70 kg. Point 2: (a) tethered, no propulsion, tether at most 50 m, MTOM (payload included) below
  25 kg or, lighter than air, design volume below 40 m3; (b) tethered, MTOM at most 1 kg.
* Art. 55: Annex IX always applies to unmanned aircraft; Annexes II, IV and V where the acts of
  Arts. 57 and 58 so provide (Annex IX point 3 adds Annex III).
* Art. 56: certificate (56(1)) or declaration (56(5)) only where the acts of Arts. 57 and 58
  require it, by nature and risk of the activity; 56(4) limitation, suspension, revocation;
  56(6) Chapters IV and V disapplied by delegated act under Art. 58(1)(c), the rules then being
  Union harmonisation legislation; 56(7) national registration systems; 56(8) national rules for
  reasons outside the scope.
* Art. 57: implementing acts (examination procedure, Art. 127(3)) on operation, points (a) to
  (f); AI safety components: Chapter III, Section 2 of Regulation 2024/1689 taken into account.
  Art. 58: delegated acts (Art. 128) on design, production and maintenance, points 58(1)(a) to
  (e), and amendments to Annexes IX and III (58(2)); 58(3) AI.
* Annex IX point 4: aircraft registration where the design is certified (4.1); operator
  registration above 80 joules of kinetic energy on impact, risks to privacy, personal data,
  security or environment, or certified design (4.2); individual marking where either applies
  (4.3).
* Art. 70: safeguard: serious risk needing immediate action, not addressable under the
  Regulation, proportionate; immediate notification; Agency assessment; Commission implementing
  act; immediate revocation.
* Art. 71: flexibility: exemptions from Chapter III requirements other than essential
  requirements, for urgent unforeseeable circumstances or urgent operational needs, conditions
  (a) to (d), immediate notification. Art. 71(2): more than eight consecutive months, or the
  same exemption granted repetitively with a total above eight months, triggers an Agency
  recommendation within three months of the last notification and a Commission decision within
  3 months of the recommendation. The text sets no maximum duration.
* Art. 84: fines at most 4 % of annual income or turnover; periodic penalty payments at most
  2.5 % of average daily income or turnover; only on Agency certificate holders or declarants, at
  the Agency's request, when other measures are inadequate or disproportionate; unlimited
  jurisdiction of the Court of Justice; not of a criminal law nature.
* Art. 139: Regulations 216/2008 and 552/2004 repealed with effect from 11 September 2018;
  Arts. 4, 5, 6, 6a and 7 and Annexes III and IV of 552/2004 survive until the Art. 47 delegated
  acts apply and not later than 12 September 2023; Regulation 3922/91 repealed when the flight
  time rules of Art. 32(1)(a) for air taxi, emergency medical service and single-pilot commercial
  air transport by aeroplanes apply.
* Art. 140: deemed certificates (1), adaptation by 12 September 2023 (2), Agency opinions within
  two years after 11 September 2018 (3), guidance by 12 September 2021 (4), Regulation 216/2008
  for unmanned aircraft until the Art. 57 and 58 acts enter into force (5), bilateral agreements
  before 12 September 2021 (6).
* Art. 141: entry into force on the twentieth day following publication (22 August 2018), that
  is 11 September 2018.

Not modelled: objectives and principles (Arts. 1 and 4), the substantive Sections I to VI and
VIII of Chapter III, the Agency (Chapter V), oversight and enforcement other than Art. 84,
Art. 2(5), 2(10) and 2(11), Annexes II to VIII. The categories "open", "specific" and
"certified" belong to Implementing Regulation (EU) 2019/947, not to this Regulation, and are not
modelled. No Transport module of this library concerns aviation safety, so none is reused; dates
reuse `EuLaw.Time` and `OfficialJournal.entryIntoForce`.

Case law: the three judgments CELLAR links to this act (C-451/22 on Regulation 376/2014, C-70/20
on the Montreal Convention, C-74/19 on Regulation 261/2004) do not interpret the provisions
modelled here; none is cited. Pending proposals were not checked against their text; none is
modelled.

## Units

Masses in grams, speeds in knots CAS, volumes in m3, lengths in metres, amounts in euro cents,
rates in basis points. MTOM, stall speed, design volume and empty mass are `Option`: a figure
that is not recorded never satisfies an Annex I or Art. 2(8) limit.

## Assumptions

1. Annex I point 1(a): "before 1 January 1955" and "before 1 January 1975" are read on years:
   design year at most 1954, production stopped in 1974 at the latest.
2. Annex I point 1(e): the 35 knot stall speed condition applies to aeroplanes only (the text
   attaches it to "aeroplanes"). The amphibian or floatplane/helicopter allowance applies to
   aeroplanes and helicopters only (column heading); the recovery parachute allowance applies to
   every category of the table; the two allowances cumulate. Seats: zero or one counts as
   single-seater. For an aircraft operated both on water and on land, the land configuration
   MTOM, when given, must also be within the limit without the water allowance.
3. Annex I point 1(i): "any other manned aircraft" is read as any manned aircraft; the point
   adds a criterion, it does not exclude categories already listed.
4. Art. 2(4): an aircraft qualifies if it meets at least one of points 1(e) to (i) of Annex I.
5. Art. 2(6): `sectionApplies` only records whether the Regulation (or a Member State decision)
   brings an activity under a Section; the relevance of a Section to the activity is not
   modelled. State activities are treated by Art. 2(6) alone, before Annex I.
6. Art. 2(9): the exemption does not apply to design and production by an organisation that opted
   to stay under the Regulation, nor, for any activity, to the aircraft designed and produced in
   that way ("or to the aircraft designed and produced as a result").
7. Art. 2(1)(a) and (b): an aircraft operator "established, residing or with a principal place of
   business" in the Union is one Boolean.
8. Art. 71(2): a grant runs from `start` to `lastDay` included; it exceeds eight consecutive
   months when `lastDay` is on or after `start.addMonths 8`. For repeated grants, the total of
   their days is compared with the days of the eight months from the start of the first grant.
9. Art. 84(2): the caps are rounded down to the cent; the average daily income or turnover is an
   input, the text giving no method for it.
10. Art. 139(2): the surviving provisions of 552/2004 apply up to and including
    12 September 2023 and stop on the day the Art. 47 delegated acts apply.
11. Art. 56(8): a national rule pursued for aviation safety is not a reason outside the scope of
    the Regulation; only public security and privacy or data protection (the reasons the text
    names) are modelled as allowed.
12. Art. 2(7), sixth subparagraph: in each of the three consecutive years the aerodrome may
    exceed either figure (passengers one year, cargo movements another), and the duty to revoke
    arises once such a run exists in the history examined, even if later years are back within
    the limits.
-/

namespace EuLaw.Transport.EASA

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Arts. 139 to 141: dates -/

/-- Art. 141: publication in the Official Journal (OJ L 212, 22.8.2018). -/
def published : Date := ⟨2018, 8, 22⟩

/-- Art. 141: entry into force, 11 September 2018. -/
def inForce : Date := ⟨2018, 9, 11⟩

/-- Art. 141: the twentieth day following 22 August 2018 is 11 September 2018. -/
theorem art141_inForce : entryIntoForce published none = inForce := by decide

/-- Art. 139(1) and (2): Regulations 216/2008 and 552/2004 are repealed with effect from
    11 September 2018. -/
def repealDate : Date := ⟨2018, 9, 11⟩

/-- Art. 139(1): the repeal of Regulation 216/2008 coincides with entry into force (Art. 141). -/
theorem art139_repeal_on_entryIntoForce : repealDate = inForce := rfl

/-- Art. 139(2): the last day on which Arts. 4, 5, 6, 6a and 7 and Annexes III and IV of
    Regulation 552/2004 may still apply. -/
def reg552Limit : Date := ⟨2023, 9, 12⟩

/-- Art. 139(2): the surviving provisions of 552/2004 apply on day `d`, given the date of
    application of the Art. 47 delegated acts covering their subject matter, if any
    (Assumption 10). -/
def reg552Survives (art47ActsApply : Option Date) (d : Date) : Bool :=
  decide (repealDate ≤ d) && decide (d ≤ reg552Limit) &&
    match art47ActsApply with
    | some a => decide (d < a)
    | none => true

/-- Art. 139(2): nothing of 552/2004 survives after 12 September 2023. -/
theorem reg552_not_after_limit (a : Option Date) (d : Date) (h : reg552Limit < d) :
    reg552Survives a d = false := by
  unfold reg552Survives
  have : ¬ d ≤ reg552Limit := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [this]

/-- Art. 139(3): Regulation 3922/91 is repealed from the date of application of the flight and
    duty time rules adopted under Art. 32(1)(a) for air taxi, emergency medical service and
    single-pilot commercial air transport by aeroplanes. -/
def reg3922Repealed (ftlRulesApply : Option Date) (d : Date) : Bool :=
  match ftlRulesApply with
  | some a => decide (a ≤ d)
  | none => false

/-- Art. 140(2): deadline for adapting the implementing rules of 216/2008 and 552/2004. -/
def adaptationDeadline : Date := ⟨2023, 9, 12⟩

/-- Art. 140(3): Agency opinions on sports and recreational aircraft at the latest two years
    after 11 September 2018. -/
def agencyOpinionDeadline : Date := repealDate.addMonths 24

/-- Art. 140(3): that deadline is 11 September 2020. -/
theorem agencyOpinionDeadline_eq : agencyOpinionDeadline = ⟨2020, 9, 11⟩ := by decide

/-- Art. 140(4): date by which the Agency may issue guidance on Annex I aircraft. -/
def annexIGuidanceDate : Date := ⟨2021, 9, 12⟩

/-- Art. 140(6): bilateral agreements terminated or adjusted before this date. -/
def bilateralDeadline : Date := ⟨2021, 9, 12⟩

/-- Art. 140(2): terms of the old implementing rules and what they refer to until adaptation. -/
inductive OldTerm where
  /-- Art. 140(2)(a): "commercial operation". -/
  | commercialOperation
  /-- Art. 140(2)(b): "complex motor-powered aircraft". -/
  | complexMotorPoweredAircraft
  /-- Art. 140(2)(c): "appliances". -/
  | appliances
  /-- Art. 140(2)(d): "leisure pilot licence". -/
  | leisurePilotLicence
  deriving DecidableEq, Repr

/-- Art. 140(2): the provision each old term is read as referring to. -/
def OldTerm.readAs : OldTerm → String
  | .commercialOperation => "Article 3(i) of Regulation (EC) No 216/2008"
  | .complexMotorPoweredAircraft => "Article 3(j) of Regulation (EC) No 216/2008"
  | .appliances => "Article 3(29) of Regulation (EU) 2018/1139"
  | .leisurePilotLicence => "Article 7(7) of Regulation (EC) No 216/2008"

/-- Art. 140(1): a certificate issued, or declaration made, under Regulation 216/2008 is deemed
    issued or made under this Regulation; `deemedUnder1139` is that effect. -/
def deemedUnder1139 (validUnder216 : Bool) : Bool := validUnder216

/-- Art. 140(5): the law governing unmanned aircraft. -/
inductive UASLaw where
  /-- Regulation (EC) No 216/2008 still applies. -/
  | reg216_2008
  /-- Arts. 55 and 56 of this Regulation apply. -/
  | reg2018_1139
  deriving DecidableEq, Repr

/-- Art. 140(5): Regulation 216/2008 governs unmanned aircraft until the Art. 57 and 58 acts
    enter into force (their date is an input). -/
def uasLaw (actsInForce d : Date) : UASLaw :=
  if d < actsInForce then .reg216_2008 else .reg2018_1139

/-! ## Art. 3 and Annex I: aircraft -/

/-- Art. 3(28) and Annex I: the categories of aircraft used by Art. 2(8) and Annex I. -/
inductive Category where
  | aeroplane | helicopter | poweredParachute | sailplane | poweredSailplane
  | gyroplane | balloon | airship | other
  deriving DecidableEq, Repr

/-- Annex I point 1(h): the lifting gas of a balloon or airship. -/
inductive LiftingGas where
  | hotAir | otherGas
  deriving DecidableEq, Repr

/-- Helper for Annex I and Art. 2(8): kilograms in grams. -/
def kg (n : Nat) : Nat := n * 1000

/-- An aircraft (Art. 3(28)) with the data used by Art. 2 and Annex I. Masses in grams. -/
structure Aircraft where
  /-- Annex I point 1, Art. 2(8): category. -/
  category : Category
  /-- Art. 3(30): unmanned aircraft. -/
  unmanned : Bool := false
  /-- Annex I point 1(e), (f), (h), Art. 2(8): seats (occupancy for balloons and airships). -/
  seats : Nat := 1
  /-- Maximum take-off mass as recorded by the Member State (payload included), grams
      (`none`: not recorded, so no mass limit is met). -/
  mtomGrams : Option Nat := none
  /-- Annex I point 1(e): MTOM in land configuration of an aircraft also used on land. -/
  landConfigMtomGrams : Option Nat := none
  /-- Annex I point 1(e), Art. 2(8)(a): stall speed or minimum steady flight speed in landing
      configuration, knots CAS (`none`: not established, so no speed limit is met). -/
  stallSpeedKnots : Option Nat := none
  /-- Annex I point 1(e): amphibian or floatplane/helicopter; Art. 2(8): intended to be operated
      on water. -/
  onWater : Bool := false
  /-- Annex I point 1(e): airframe mounted total recovery parachute. -/
  recoveryParachute : Bool := false
  /-- Annex I point 1(a)(i): year in which the initial design was established. -/
  designYear : Nat := 2000
  /-- Annex I point 1(a)(i): year in which production stopped (`none`: still produced). -/
  productionStoppedYear : Option Nat := none
  /-- Annex I point 1(a)(ii): clear historical relevance (historical event, major step in
      aviation, major role in the armed forces of a Member State). -/
  historicalRelevance : Bool := false
  /-- Annex I point 1(b): designed or modified for research, experimental or scientific purposes. -/
  researchExperimental : Bool := false
  /-- Annex I point 1(b): likely to be produced in very limited numbers. -/
  veryLimitedNumbers : Bool := false
  /-- Annex I point 1(c): share of fabrication and assembly tasks performed by amateurs, %. -/
  amateurSharePercent : Nat := 0
  /-- Annex I point 1(c): for their own purposes and without any commercial objective. -/
  amateurOwnNonCommercial : Bool := false
  /-- Annex I point 1(d): has been in the service of military forces. -/
  militaryService : Bool := false
  /-- Annex I point 1(d): of a type for which the Agency adopted a design standard. -/
  agencyDesignStandard : Bool := false
  /-- Annex I point 1(g): replica of an aircraft meeting point (a) or (d). -/
  replicaOfAorD : Bool := false
  /-- Annex I point 1(g): structural design similar to the original. -/
  structuralDesignSimilar : Bool := false
  /-- Annex I point 1(h): lifting gas. -/
  gas : LiftingGas := .otherGas
  /-- Annex I points 1(h) and 2(a)(ii): maximum design volume, m3 (`none`: not established, so
      no volume limit is met). -/
  designVolumeM3 : Option Nat := none
  /-- Annex I point 1(i): maximum empty mass, fuel included, grams (`none`: not established, so
      point 1(i) is not met). -/
  emptyMassGrams : Option Nat := none
  /-- Annex I point 2: tethered aircraft. -/
  tethered : Bool := false
  /-- Annex I point 2(a): has a propulsion system. -/
  propulsion : Bool := true
  /-- Annex I point 2(a): maximum length of the tether, metres. -/
  tetherLengthM : Nat := 0
  /-- Annex I point 2(a)(ii): lighter-than-air aircraft. -/
  lighterThanAir : Bool := false
  deriving Repr

/-- Helper for Annex I and Art. 2(8): a recorded figure is at most `b`; a missing figure never
    meets a limit. -/
def atMost : Option Nat → Nat → Bool
  | some v, b => decide (v ≤ b)
  | none, _ => false

/-- Helper for Annex I point 2(a): a recorded figure is below `b`; a missing figure never meets
    a limit. -/
def below : Option Nat → Nat → Bool
  | some v, b => decide (v < b)
  | none, _ => false

/-- Helper for Annex I and Art. 2(8): `atMost` is monotone in the limit. -/
theorem atMost_mono {o : Option Nat} {b c : Nat} (h : atMost o b = true) (hbc : b ≤ c) :
    atMost o c = true := by
  cases o <;> simp [atMost] at h ⊢; omega

/-- Annex I point 1(a): historic aircraft (Assumption 1). -/
def point1a (a : Aircraft) : Bool :=
  (decide (a.designYear < 1955) &&
    match a.productionStoppedYear with
    | some y => decide (y < 1975)
    | none => false) || a.historicalRelevance

/-- Annex I point 1(b): research, experimental or scientific aircraft in very limited numbers. -/
def point1b (a : Aircraft) : Bool := a.researchExperimental && a.veryLimitedNumbers

/-- Annex I point 1(c): at least 51 % amateur-built, own purposes, no commercial objective. -/
def point1c (a : Aircraft) : Bool :=
  decide (51 ≤ a.amateurSharePercent) && a.amateurOwnNonCommercial

/-- Annex I point 1(d): ex-military aircraft, unless of a type with an Agency design standard. -/
def point1d (a : Aircraft) : Bool := a.militaryService && !a.agencyDesignStandard

/-- Annex I point 1(e), table: base MTOM limit in kg by category and seats (Assumption 2). -/
def point1eBaseKg (c : Category) (seats : Nat) : Option Nat :=
  if seats ≤ 1 then
    match c with
    | .aeroplane | .helicopter | .poweredParachute | .poweredSailplane => some 300
    | .sailplane => some 250
    | _ => none
  else if seats = 2 then
    match c with
    | .aeroplane | .helicopter | .poweredParachute | .poweredSailplane => some 450
    | .sailplane => some 400
    | _ => none
  else none

/-- Annex I point 1(e), table: additional mass for an amphibian or floatplane/helicopter
    (Assumption 2). -/
def waterAllowanceKg (c : Category) (seats : Nat) : Nat :=
  match c with
  | .aeroplane | .helicopter => if seats ≤ 1 then 30 else 45
  | _ => 0

/-- Annex I point 1(e), table: additional mass for an airframe mounted total recovery
    parachute. -/
def parachuteAllowanceKg (seats : Nat) : Nat := if seats ≤ 1 then 15 else 25

/-- Annex I point 1(e): the applicable MTOM limit in kg, allowances included. -/
def point1eLimitKg (a : Aircraft) : Option Nat :=
  match point1eBaseKg a.category a.seats with
  | some b => some (b + (if a.onWater then waterAllowanceKg a.category a.seats else 0) +
      (if a.recoveryParachute then parachuteAllowanceKg a.seats else 0))
  | none => none

/-- Annex I point 1(e): the land configuration of an amphibian must also be within the limit
    without the water allowance (Assumption 2). -/
def point1eLandOk (a : Aircraft) (b : Nat) : Bool :=
  match a.landConfigMtomGrams with
  | some m => decide (m ≤ kg (b + (if a.recoveryParachute then parachuteAllowanceKg a.seats else 0)))
  | none => true

/-- Annex I point 1(e): light aeroplanes (stall speed at most 35 knots CAS), helicopters,
    powered parachutes, sailplanes and powered sailplanes within the table. -/
def point1e (a : Aircraft) : Bool :=
  match point1eBaseKg a.category a.seats, point1eLimitKg a with
  | some b, some l =>
    (a.category != .aeroplane || atMost a.stallSpeedKnots 35) &&
      atMost a.mtomGrams (kg l) && point1eLandOk a b
  | _, _ => false

/-- Annex I point 1(f): single and two-seater gyroplanes with MTOM at most 600 kg. -/
def point1f (a : Aircraft) : Bool :=
  a.category == .gyroplane && decide (a.seats ≤ 2) && atMost a.mtomGrams (kg 600)

/-- Annex I point 1(g): replicas of aircraft meeting point (a) or (d), similar structural design. -/
def point1g (a : Aircraft) : Bool := a.replicaOfAorD && a.structuralDesignSimilar

/-- Annex I point 1(h): balloons and airships, single or double occupancy, at most 1 200 m3 of
    hot air or 400 m3 of other lifting gas. -/
def point1h (a : Aircraft) : Bool :=
  (a.category == .balloon || a.category == .airship) && decide (a.seats ≤ 2) &&
    atMost a.designVolumeM3 (match a.gas with | .hotAir => 1200 | .otherGas => 400)

/-- Annex I point 1(i): any other manned aircraft with a maximum empty mass, fuel included, of
    at most 70 kg (Assumption 3). -/
def point1i (a : Aircraft) : Bool :=
  match a.emptyMassGrams with
  | some m => decide (m ≤ kg 70)
  | none => false

/-- Annex I point 2(a): tethered, no propulsion, tether at most 50 m, and MTOM below 25 kg or,
    for a lighter-than-air aircraft, design volume below 40 m3. -/
def point2a (a : Aircraft) : Bool :=
  a.tethered && !a.propulsion && decide (a.tetherLengthM ≤ 50) &&
    (below a.mtomGrams (kg 25) || (a.lighterThanAir && below a.designVolumeM3 40))

/-- Annex I point 2(b): tethered aircraft with MTOM at most 1 kg. -/
def point2b (a : Aircraft) : Bool := a.tethered && atMost a.mtomGrams (kg 1)

/-- Annex I: its points. -/
inductive AnnexIPoint where
  | p1a | p1b | p1c | p1d | p1e | p1f | p1g | p1h | p1i | p2a | p2b
  deriving DecidableEq, Repr

/-- Annex I: all points, in text order. -/
def AnnexIPoint.all : List AnnexIPoint := [.p1a, .p1b, .p1c, .p1d, .p1e, .p1f, .p1g, .p1h, .p1i, .p2a, .p2b]

/-- Annex I: point 1 covers manned aircraft only; point 2 covers any tethered aircraft. -/
def AnnexIPoint.meets : AnnexIPoint → Aircraft → Bool
  | .p1a, a => !a.unmanned && point1a a
  | .p1b, a => !a.unmanned && point1b a
  | .p1c, a => !a.unmanned && point1c a
  | .p1d, a => !a.unmanned && point1d a
  | .p1e, a => !a.unmanned && point1e a
  | .p1f, a => !a.unmanned && point1f a
  | .p1g, a => !a.unmanned && point1g a
  | .p1h, a => !a.unmanned && point1h a
  | .p1i, a => !a.unmanned && point1i a
  | .p2a, a => point2a a
  | .p2b, a => point2b a

/-- Art. 2(4): the Annex I points open to the derogation, 1(e) to (i). -/
def AnnexIPoint.art2_4Eligible : AnnexIPoint → Bool
  | .p1e | .p1f | .p1g | .p1h | .p1i => true
  | _ => false

/-- Annex I: the points an aircraft meets. -/
def annexIPoints (a : Aircraft) : List AnnexIPoint := AnnexIPoint.all.filter (·.meets a)

/-- Art. 2(3)(d) and Annex I: the aircraft is listed in Annex I. -/
def annexI (a : Aircraft) : Bool := AnnexIPoint.all.any (·.meets a)

/-- Annex I point 1: an unmanned aircraft is listed only through point 2 (tethered aircraft). -/
theorem annexI_unmanned (a : Aircraft) (hu : a.unmanned = true) (h : annexI a = true) :
    a.tethered = true := by
  simp [annexI, AnnexIPoint.all, AnnexIPoint.meets, hu, point2a, point2b] at h
  rcases h with h | h
  · exact h.1.1.1
  · exact h.1

/-- Annex I point 1(e): an aircraft whose MTOM is not recorded is not listed in point 1(e). -/
theorem point1e_missing_mtom (a : Aircraft) (h : a.mtomGrams = none) : point1e a = false := by
  unfold point1e
  split <;> simp [h, atMost]

/-! ## Art. 2(8): the light aircraft opt-out -/

/-- Art. 2(8)(a) to (c): the categories a Member State may exempt. -/
inductive OptOutCategory where
  /-- Art. 2(8)(a): aeroplanes. -/
  | aeroplanes
  /-- Art. 2(8)(b): helicopters. -/
  | helicopters
  /-- Art. 2(8)(c): sailplanes and powered sailplanes. -/
  | sailplanes
  deriving DecidableEq, Repr

/-- Art. 2(8): the opt-out category of an aircraft, if any (no powered parachutes, no
    gyroplanes). -/
def optOutCategory (a : Aircraft) : Option OptOutCategory :=
  match a.category with
  | .aeroplane => some .aeroplanes
  | .helicopter => some .helicopters
  | .sailplane | .poweredSailplane => some .sailplanes
  | _ => none

/-- Art. 2(8)(a) to (c): the physical criteria: not unmanned, at most two seats, stall speed at
    most 45 knots CAS for aeroplanes, MTOM at most 600 kg (650 kg on water for aeroplanes and
    helicopters). -/
def art2_8Eligible (a : Aircraft) : Bool :=
  !a.unmanned && decide (a.seats ≤ 2) &&
    match a.category with
    | .aeroplane => atMost a.stallSpeedKnots 45 &&
        atMost a.mtomGrams (kg (if a.onWater then 650 else 600))
    | .helicopter => atMost a.mtomGrams (kg (if a.onWater then 650 else 600))
    | .sailplane | .poweredSailplane => atMost a.mtomGrams (kg 600)
    | _ => false

/-- Art. 2(8): an aircraft whose MTOM is not recorded is not eligible for the opt-out. -/
theorem art2_8_missing_mtom (a : Aircraft) (h : a.mtomGrams = none) :
    art2_8Eligible a = false := by
  unfold art2_8Eligible
  cases a.category <;> simp [h, atMost]

/-! ## Art. 2: scope -/

/-- Art. 2(1)(a) and (b): the activities concerned. -/
inductive Activity where
  | design | production | maintenance | operation
  deriving DecidableEq, Repr

/-- Art. 2(1)(b): where the aircraft is registered. -/
inductive Registration where
  | memberState | thirdCountry | unregistered
  deriving DecidableEq, Repr

/-- Chapter III: its Sections. -/
inductive ChapterIIISection where
  /-- Section I: airworthiness and environmental protection. -/
  | airworthiness
  /-- Section II: aircrew. -/
  | aircrew
  /-- Section III: air operations. -/
  | airOperations
  /-- Section IV: aerodromes. -/
  | aerodromes
  /-- Section V: ATM/ANS. -/
  | atmAns
  /-- Section VI: air traffic controllers. -/
  | airTrafficControllers
  /-- Section VII: unmanned aircraft. -/
  | unmanned
  /-- Section VIII: aircraft used by a third-country operator. -/
  | thirdCountryOperators
  deriving DecidableEq, Repr

/-- Art. 2(6): the Sections a Member State may apply to State activities (I, II, III, VII). -/
def ChapterIIISection.stateOptInAllowed : ChapterIIISection → Bool
  | .airworthiness | .aircrew | .airOperations | .unmanned => true
  | _ => false

/-- Art. 2(4)(a) to (c): the status of the aircraft type. -/
structure TypeStatus where
  /-- Art. 2(4)(a): type certificate applied for (Art. 11) or declaration made (Art. 18(1)(a)). -/
  appliedOrDeclared : Bool := false
  /-- Art. 2(4)(b): intended for serial production. -/
  serialProduction : Bool := false
  /-- Art. 2(4)(c): design previously approved under national law. -/
  nationallyApproved : Bool := false
  deriving Repr

/-- Art. 2: a case to classify: an activity on an aircraft and the relevant decisions. -/
structure Case where
  /-- The aircraft. -/
  aircraft : Aircraft
  /-- The activity. -/
  activity : Activity
  /-- Art. 2(1)(a): design or production under the oversight of the Agency or a Member State. -/
  underOversight : Bool := false
  /-- Art. 2(1)(b): registration. -/
  registration : Registration := .memberState
  /-- Art. 2(1)(b)(i): responsibilities transferred to a third country (Chicago Convention). -/
  responsibilitiesTransferred : Bool := false
  /-- Art. 2(1)(b)(i) and (c): operated by a third-country aircraft operator (Art. 3(13)). -/
  thirdCountryOperator : Bool := false
  /-- Art. 2(1)(b)(ii), (iii): operator established, residing or with its principal place of
      business in the Union (Assumption 7). -/
  operatorInUnion : Bool := true
  /-- Art. 2(1)(b)(iii) and (c): operated into, within or out of the Union. -/
  operatedInUnion : Bool := true
  /-- Art. 2(3)(a): military, customs, police, search and rescue, firefighting, border control,
      coastguard or similar State activity. -/
  stateActivity : Bool := false
  /-- Art. 2(3)(d), 2(8): certificate issued or deemed issued under Regulation 216/2008. -/
  certificate216 : Bool := false
  /-- Art. 2(8): certificate issued or deemed issued, or declaration made, under this
      Regulation. -/
  certifiedOrDeclared : Bool := false
  /-- Art. 2(4): status of the aircraft type. -/
  typeStatus : TypeStatus := {}
  /-- Art. 2(8): categories exempted by the Member State. -/
  optOut : List OptOutCategory := []
  /-- Art. 2(9): the organisation carrying out the activity decided to stay under this
      Regulation. -/
  organisationOptedIn : Bool := false
  /-- Art. 2(9): the aircraft was designed and produced under such a decision. -/
  aircraftFromOptIn : Bool := false
  /-- Art. 2(6): Sections applied by the Member State to State activities. -/
  stateSections : List ChapterIIISection := []
  deriving Repr

/-- Art. 2(1)(a): design and production under oversight. -/
def art2_1a (c : Case) : Bool :=
  (c.activity == .design || c.activity == .production) && c.underOversight

/-- Art. 2(1)(b)(i) to (iii): the aircraft limb. -/
def art2_1b (c : Case) : Bool :=
  match c.registration with
  | .memberState => !(c.responsibilitiesTransferred && c.thirdCountryOperator)
  | .thirdCountry => c.operatorInUnion
  | .unregistered => c.aircraft.unmanned && c.operatedInUnion && c.operatorInUnion

/-- Art. 2(1)(c): operation by a third-country operator into, within or out of the Union. -/
def art2_1c (c : Case) : Bool :=
  c.activity == .operation && c.thirdCountryOperator && c.operatedInUnion

/-- Art. 2(1)(a) to (c): within the positive scope. -/
def withinArt2_1 (c : Case) : Bool := art2_1a c || art2_1b c || art2_1c c

/-- Art. 2(3)(d): Annex I aircraft without a certificate under Regulation 216/2008. -/
def annexIExcluded (c : Case) : Bool := annexI c.aircraft && !c.certificate216

/-- Art. 2(4): derogation for Annex I points 1(e) to (i) (design, production, maintenance). -/
def art2_4Applies (c : Case) : Bool :=
  c.activity != .operation && (annexIPoints c.aircraft).any (·.art2_4Eligible) &&
    c.typeStatus.appliedOrDeclared && c.typeStatus.serialProduction &&
    !c.typeStatus.nationallyApproved

/-- Art. 2(8) and (9): the Member State's exemption covers the case (Assumption 6). -/
def art2_8Exempt (c : Case) : Bool :=
  match optOutCategory c.aircraft with
  | some k =>
    c.optOut.contains k && art2_8Eligible c.aircraft && !c.certificate216 &&
      !c.certifiedOrDeclared && !c.aircraftFromOptIn &&
      !(c.organisationOptedIn && (c.activity == .design || c.activity == .production))
  | none => false

/-- Art. 2(1), (3), (4), (8), (9): the Regulation applies to the case. -/
def regulationApplies (c : Case) : Bool :=
  withinArt2_1 c && !c.stateActivity && (!annexIExcluded c || art2_4Applies c) &&
    !art2_8Exempt c

/-- Art. 2(6): Section `s` of Chapter III may govern the case: by the Regulation itself, or,
    for State activities, by a Member State decision limited to Sections I, II, III and VII
    (Assumption 5). -/
def sectionApplies (s : ChapterIIISection) (c : Case) : Bool :=
  if c.stateActivity then s.stateOptInAllowed && c.stateSections.contains s && withinArt2_1 c
  else regulationApplies c

/-- Art. 2(3)(a): State activities are outside the Regulation. -/
theorem stateActivity_excluded (c : Case) (h : c.stateActivity = true) :
    regulationApplies c = false := by
  simp [regulationApplies, h]

/-- Art. 2(3)(d): an aircraft meeting an Annex I criterion, without a certificate under
    216/2008 and outside the Art. 2(4) derogation, is outside the Regulation. -/
theorem annexI_outside (c : Case) (h1 : annexI c.aircraft = true)
    (h2 : c.certificate216 = false) (h3 : art2_4Applies c = false) :
    regulationApplies c = false := by
  simp [regulationApplies, annexIExcluded, h1, h2, h3]

/-- Art. 2(4): the derogation never covers operation. -/
theorem art2_4_not_operation (c : Case) (h : c.activity = .operation) :
    art2_4Applies c = false := by
  simp [art2_4Applies, h]

/-- Art. 2(3)(d) and 2(4): the operation of an Annex I aircraft without a certificate under
    216/2008 is always outside the Regulation. -/
theorem annexI_operation_outside (c : Case) (h1 : annexI c.aircraft = true)
    (h2 : c.certificate216 = false) (h : c.activity = .operation) :
    regulationApplies c = false :=
  annexI_outside c h1 h2 (art2_4_not_operation c h)

/-- Art. 2(3)(d): such an aircraft falls outside Section II of Chapter III (aircrew), as of any
    other Section, unless it is a State activity brought in under Art. 2(6). -/
theorem annexI_outside_sectionII (c : Case) (h1 : annexI c.aircraft = true)
    (h2 : c.certificate216 = false) (h3 : art2_4Applies c = false)
    (hs : c.stateActivity = false) :
    sectionApplies .aircrew c = false := by
  simp [sectionApplies, hs, annexI_outside c h1 h2 h3]

/-- Art. 2(6): a Member State cannot bring State activities under Sections IV, V, VI or VIII. -/
theorem art2_6_only_four_sections (s : ChapterIIISection) (c : Case)
    (h : c.stateActivity = true) (hs : s.stateOptInAllowed = false) :
    sectionApplies s c = false := by
  simp [sectionApplies, h, hs]

/-- Art. 2(8): a certificate issued or deemed issued under 216/2008 bars the exemption. -/
theorem art2_8_barred_by_certificate (c : Case) (h : c.certificate216 = true) :
    art2_8Exempt c = false := by
  unfold art2_8Exempt
  split <;> simp [h]

/-- Art. 2(8) and (9): the exemption never covers unmanned aircraft. -/
theorem art2_8_not_unmanned (c : Case) (h : c.aircraft.unmanned = true) :
    art2_8Exempt c = false := by
  unfold art2_8Exempt
  split <;> simp [art2_8Eligible, h]

/-- Helper for Annex I point 1(e): the base limit is at most 450 kg and needs at most two
    seats. -/
theorem point1eBaseKg_le {c : Category} {s b : Nat} (h : point1eBaseKg c s = some b) :
    b ≤ 450 ∧ s ≤ 2 := by
  unfold point1eBaseKg at h
  split at h
  · cases c <;> simp at h <;> omega
  · split at h
    · cases c <;> simp at h <;> omega
    · simp at h

/-- Helper for Annex I point 1(e): with both allowances, the limit is at most 520 kg
    (450 + 45 + 25). -/
theorem point1eLimitKg_le {a : Aircraft} {l : Nat} (h : point1eLimitKg a = some l) :
    l ≤ 520 ∧ a.seats ≤ 2 := by
  unfold point1eLimitKg at h
  split at h
  · rename_i b hb
    obtain ⟨h1, h2⟩ := point1eBaseKg_le hb
    simp only [Option.some.injEq] at h
    subst h
    refine ⟨?_, h2⟩
    have hw : waterAllowanceKg a.category a.seats ≤ 45 := by
      unfold waterAllowanceKg; split <;> (try split) <;> omega
    have hp : parachuteAllowanceKg a.seats ≤ 25 := by
      unfold parachuteAllowanceKg; split <;> omega
    split <;> split <;> omega
  · simp at h

/-- Art. 2(8) and Annex I point 1(e): every aeroplane, helicopter, sailplane or powered sailplane
    listed in point 1(e) meets the physical criteria of the Art. 2(8) opt-out (520 kg at most is
    below 600 kg, 35 knots below 45 knots). -/
theorem point1e_optOut_eligible (a : Aircraft) (hm : a.unmanned = false) (h : point1e a = true)
    (hc : a.category ≠ .poweredParachute) : art2_8Eligible a = true := by
  unfold point1e at h
  split at h
  · rename_i b l _ hl
    obtain ⟨hl1, hs⟩ := point1eLimitKg_le hl
    simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, ne_eq] at h
    obtain ⟨⟨hstall, hmass⟩, _⟩ := h
    have hm6 : atMost a.mtomGrams (kg 600) = true :=
      atMost_mono hmass (Nat.mul_le_mul_right 1000 (by omega))
    have hm65 : atMost a.mtomGrams (kg 650) = true :=
      atMost_mono hmass (Nat.mul_le_mul_right 1000 (by omega))
    have hw : atMost a.mtomGrams (kg (if a.onWater = true then 650 else 600)) = true := by
      split <;> assumption
    unfold art2_8Eligible
    rw [hm, Bool.not_false, Bool.true_and, decide_eq_true hs, Bool.true_and]
    cases hcat : a.category with
    | aeroplane =>
      have h45 : atMost a.stallSpeedKnots 45 = true := by
        rcases hstall with h' | h'
        · exact absurd hcat h'
        · exact atMost_mono h' (by omega)
      dsimp only
      rw [h45, hw]
      rfl
    | helicopter => exact hw
    | sailplane => exact hm6
    | poweredSailplane => exact hm6
    | poweredParachute => exact absurd hcat hc
    | gyroplane | balloon | airship | other =>
      exfalso
      unfold point1eLimitKg point1eBaseKg at hl
      simp [hcat] at hl
  · simp at h

/-- Art. 2(8) and Annex I: a two-seat aeroplane of 600 kg with a stall speed of 40 knots, used by
    the counterexample below. -/
def lsa600 : Aircraft :=
  { category := .aeroplane, seats := 2, mtomGrams := some 600000, stallSpeedKnots := some 40 }

/-- Art. 2(8) and Annex I point 1(e): counterexample to the converse of
    `point1e_optOut_eligible`: an aircraft may be eligible for the opt-out without being listed
    in Annex I. -/
theorem optOut_not_annexI : art2_8Eligible lsa600 = true ∧ annexI lsa600 = false := by decide

/-- Art. 2(3)(d): a two-seat microlight of 472.5 kg with a recovery parachute, stall speed
    35 knots (Annex I point 1(e)), designed under a type certificate application for serial
    production. -/
def microlightDesign : Case :=
  { aircraft := { category := .aeroplane, seats := 2, mtomGrams := some 472500,
                  stallSpeedKnots := some 35,
                  recoveryParachute := true },
    activity := .design, typeStatus := { appliedOrDeclared := true, serialProduction := true } }

/-- Art. 2(3)(d): non-vacuity of `annexI_outside`: the flight of that microlight meets every
    hypothesis. -/
theorem annexI_outside_witness :
    annexI microlightDesign.aircraft = true ∧ microlightDesign.certificate216 = false ∧
      art2_4Applies { microlightDesign with activity := .operation } = false := by decide

/-- Art. 2(4): the hypothesis on the derogation in `annexI_outside` is needed: the design of
    that Annex I microlight type falls under the Regulation. -/
theorem art2_4_needed :
    annexI microlightDesign.aircraft = true ∧ regulationApplies microlightDesign = true := by
  decide

/-! ## Art. 2(1)(e), 2(3)(b) and 2(7): aerodromes -/

/-- Art. 2(1)(e) and 2(3)(b): an aerodrome. -/
structure Aerodrome where
  /-- Art. 2(1)(e): located in the territory to which the Treaties apply. -/
  inUnion : Bool := true
  /-- Art. 2(1)(e)(i): open to public use. -/
  publicUse : Bool := true
  /-- Art. 2(1)(e)(ii): serves commercial air transport (Art. 3(24)). -/
  servesCAT : Bool := true
  /-- Art. 2(1)(e)(iii): length of the paved instrument runway, metres (0 if none). -/
  pavedInstrumentRunwayM : Nat := 0
  /-- Art. 2(1)(e)(iii): exclusively serves helicopters using instrument procedures. -/
  helicoptersInstrumentOnly : Bool := false
  /-- Art. 2(3)(b): controlled and operated by the military. -/
  military : Bool := false
  deriving Repr

/-- Art. 2(1)(e) and 2(3)(b): the aerodrome is within the scope. -/
def Aerodrome.inScope (a : Aerodrome) : Bool :=
  a.inUnion && a.publicUse && a.servesCAT &&
    (decide (800 ≤ a.pavedInstrumentRunwayM) || a.helicoptersInstrumentOnly) && !a.military

/-- Art. 2(7): the traffic of an aerodrome in one year. -/
structure TrafficYear where
  /-- Commercial air transport passengers. -/
  passengers : Nat
  /-- Movements related to cargo operations. -/
  cargoMovements : Nat
  deriving Repr

/-- Art. 2(7): at most 10 000 commercial passengers and at most 850 cargo movements. -/
def TrafficYear.withinLimits (y : TrafficYear) : Bool :=
  decide (y.passengers ≤ 10000) && decide (y.cargoMovements ≤ 850)

/-- Art. 2(7), first subparagraph: an aerodrome may be exempted if its traffic is within the
    limits and the essential requirements of Art. 33 remain complied with. -/
def aerodromeExemptible (y : TrafficYear) (art33Ensured : Bool) : Bool :=
  y.withinLimits && art33Ensured

/-- Art. 2(7), sixth subparagraph: three consecutive years above either limit (years in
    chronological order). -/
def threeYearsAbove : List TrafficYear → Bool
  | a :: b :: c :: rest =>
    (!a.withinLimits && !b.withinLimits && !c.withinLimits) || threeYearsAbove (b :: c :: rest)
  | _ => false

/-- Art. 2(7): the Member State must revoke the exemption. -/
def mustRevokeAerodromeExemption (history : List TrafficYear) : Bool := threeYearsAbove history

/-- Art. 2(7): revocation needs at least three years of figures. -/
theorem threeYearsAbove_length : ∀ l : List TrafficYear, threeYearsAbove l = true → 3 ≤ l.length
  | [], h => by simp [threeYearsAbove] at h
  | [_], h => by simp [threeYearsAbove] at h
  | [_, _], h => by simp [threeYearsAbove] at h
  | _ :: _ :: _ :: _, _ => by simp

/-! ## Art. 3: definitions -/

/-- Art. 3(24): commercial air transport, carriage of passengers, cargo or mail for remuneration
    or other valuable consideration. -/
def commercialAirTransport (carriesPassengersCargoOrMail forRemuneration : Bool) : Bool :=
  carriesPassengersCargoOrMail && forRemuneration

/-! ## Arts. 55 to 58 and Annex IX: unmanned aircraft -/

/-- Art. 56(1) and (5): the route set for an unmanned aircraft activity by the acts of
    Arts. 57 and 58. -/
inductive UASRoute where
  /-- Neither certificate nor declaration required. -/
  | none
  /-- Art. 56(5): declaration. -/
  | declaration
  /-- Art. 56(1): certificate. -/
  | certificate
  deriving DecidableEq, Repr

/-- Art. 55: the Annexes containing essential requirements. -/
inductive EssentialAnnex where
  | II | III | IV | V | IX
  deriving DecidableEq, Repr

/-- Art. 56(1) and Annex IX point 4: an unmanned aircraft operation. -/
structure UASOperation where
  /-- Annex IX point 4.2(a): kinetic energy transferable to a human on impact, joules. -/
  kineticEnergyJ : Nat
  /-- Annex IX point 4.2(b): risks to privacy, protection of personal data, security or the
      environment. -/
  privacySecurityEnvironmentRisk : Bool := false
  /-- Annex IX points 4.1 and 4.2(c): design subject to certification under Art. 56(1). -/
  designCertified : Bool := false
  deriving Repr

/-- Arts. 56 to 58: the content of the delegated and implementing acts, an input. The
    Regulation itself fixes no category of operation: it lets those acts decide, by the nature
    and risk of the activity (Art. 56(1)). -/
structure UASRules where
  /-- Art. 56(1) and (5): certificate, declaration or neither. -/
  route : UASOperation → UASRoute
  /-- Art. 55: further Annexes made applicable by the acts. -/
  extraAnnexes : UASOperation → List EssentialAnnex
  /-- Art. 56(6) and 58(1)(c): Chapters IV and V disapplied by delegated act. -/
  chaptersIVVDisapplied : Bool := false

/-- Art. 55 and Annex IX point 3: Annex IX and Annex III always apply; Annexes II, IV and V only
    where the acts of Arts. 57 and 58 so provide. -/
def applicableAnnexes (r : UASRules) (o : UASOperation) : List EssentialAnnex :=
  .IX :: .III :: (r.extraAnnexes o).filter (fun x => x == .II || x == .IV || x == .V)

/-- Art. 55: Annex IX applies to every unmanned aircraft, whatever the acts provide. -/
theorem annexIX_always (r : UASRules) (o : UASOperation) : .IX ∈ applicableAnnexes r o := by
  simp [applicableAnnexes]

/-- Art. 55: the acts can only add Annexes II, IV and V. -/
theorem annexes_bounded (r : UASRules) (o : UASOperation) (x : EssentialAnnex)
    (h : x ∈ applicableAnnexes r o) : x = .II ∨ x = .III ∨ x = .IV ∨ x = .V ∨ x = .IX := by
  simp [applicableAnnexes] at h
  rcases h with h | h | ⟨_, h⟩
  · exact Or.inr (Or.inr (Or.inr (Or.inr h)))
  · exact Or.inr (Or.inl h)
  · cases x <;> simp at h ⊢

/-- Art. 56(6): the regime of market surveillance. -/
inductive UASSurveillance where
  /-- Chapters IV and V apply (Agency and national competent authorities). -/
  | chaptersIVandV
  /-- Union harmonisation legislation under Regulation 765/2008 and Decision 768/2008. -/
  | harmonisationLegislation
  deriving DecidableEq, Repr

/-- Art. 56(6): which regime applies, given the delegated act under Art. 58(1)(c). -/
def surveillance (r : UASRules) : UASSurveillance :=
  if r.chaptersIVVDisapplied then .harmonisationLegislation else .chaptersIVandV

/-- Art. 56(4): a certificate may be limited, suspended or revoked when the holder no longer
    complies with the conditions, rules and procedures for it. -/
def mayLimitSuspendRevoke (holderComplies : Bool) : Bool := !holderComplies

/-- Art. 56(8): reasons for national conditions on unmanned aircraft operations. -/
inductive NationalReason where
  | publicSecurity | privacyAndData | aviationSafety
  deriving DecidableEq, Repr

/-- Art. 56(8): national rules are allowed for reasons outside the scope of the Regulation
    (Assumption 11). -/
def nationalRuleAllowed : NationalReason → Bool
  | .aviationSafety => false
  | _ => true

/-- Annex IX point 4.2: the operator must be registered. -/
def operatorRegistrationRequired (o : UASOperation) : Bool :=
  decide (80 < o.kineticEnergyJ) || o.privacySecurityEnvironmentRisk || o.designCertified

/-- Annex IX point 4.1: the unmanned aircraft must be registered. -/
def aircraftRegistrationRequired (o : UASOperation) : Bool := o.designCertified

/-- Annex IX point 4.3: individual marking and identification. -/
def markingRequired (o : UASOperation) : Bool :=
  aircraftRegistrationRequired o || operatorRegistrationRequired o

/-- Annex IX points 4.1 to 4.3: marking is required exactly when the operator must register. -/
theorem markingRequired_iff (o : UASOperation) :
    markingRequired o = operatorRegistrationRequired o := by
  unfold markingRequired aircraftRegistrationRequired operatorRegistrationRequired
  cases o.designCertified <;> simp

/-- Annex IX point 4.2(a): a heavier impact never removes the registration duty. -/
theorem operatorRegistration_mono (o : UASOperation) (e : Nat) (he : o.kineticEnergyJ ≤ e)
    (h : operatorRegistrationRequired o = true) :
    operatorRegistrationRequired { o with kineticEnergyJ := e } = true := by
  unfold operatorRegistrationRequired at *
  simp only [Bool.or_eq_true, decide_eq_true_eq] at *
  rcases h with (h | h) | h
  · exact Or.inl (Or.inl (by omega))
  · exact Or.inl (Or.inr h)
  · exact Or.inr h

/-- Arts. 57, 58 and 84(4): the instrument conferred on the Commission. -/
inductive Instrument where
  /-- Implementing act, examination procedure of Art. 127(3). -/
  | implementingAct
  /-- Delegated act under Art. 128. -/
  | delegatedAct
  deriving DecidableEq, Repr

/-- Arts. 57 and 58: subjects of the acts on unmanned aircraft. -/
inductive UASSubject where
  /-- Art. 57(a): rules and procedures for operation. -/
  | art57a
  /-- Art. 57(b): certificates and declarations for operation. -/
  | art57b
  /-- Art. 57(c): privileges and responsibilities. -/
  | art57c
  /-- Art. 57(d): registration and marking of unmanned aircraft and operators. -/
  | art57d
  /-- Art. 57(e): national registration systems (Art. 56(7)). -/
  | art57e
  /-- Art. 57(f): conversion of national certificates. -/
  | art57f
  /-- Art. 58(1)(a): conditions for design, production and maintenance, features such as
      geographical zones and maximum distance. -/
  | art58_1a
  /-- Art. 58(1)(b): certificates and declarations for design, production and maintenance. -/
  | art58_1b
  /-- Art. 58(1)(c): conditions for disapplying Chapters IV and V (Art. 56(6)). -/
  | art58_1c
  /-- Art. 58(1)(d): privileges and responsibilities. -/
  | art58_1d
  /-- Art. 58(1)(e): conversion of national certificates. -/
  | art58_1e
  /-- Art. 58(2): amendment of Annex IX and, if applicable, Annex III. -/
  | art58_2
  deriving DecidableEq, Repr

/-- Arts. 57 and 58: operation is governed by implementing acts, design, production and
    maintenance by delegated acts. -/
def UASSubject.instrument : UASSubject → Instrument
  | .art57a | .art57b | .art57c | .art57d | .art57e | .art57f => .implementingAct
  | _ => .delegatedAct

/-- Arts. 57 and 58(1): the activities each subject concerns. -/
def UASSubject.activities : UASSubject → List Activity
  | .art57a | .art57b | .art57c | .art57d | .art57e | .art57f => [.operation]
  | _ => [.design, .production, .maintenance]

/-- Arts. 57 and 58: every rule on the operation of unmanned aircraft is an implementing act. -/
theorem operation_by_implementing_acts (s : UASSubject) (h : Activity.operation ∈ s.activities) :
    s.instrument = .implementingAct := by
  cases s <;> simp [UASSubject.activities, UASSubject.instrument] at h ⊢

/-- Art. 57, last subparagraph, and Art. 58(3) (added by Regulation 2024/1689): for AI systems
    that are safety components, Chapter III, Section 2 of that Regulation is taken into account. -/
def aiActRequirementsConsidered (aiSafetyComponent : Bool) : Bool := aiSafetyComponent

/-! ## Art. 70: safeguard provisions -/

/-- Art. 70(1)(a) to (c): a national safeguard measure. -/
structure SafeguardMeasure where
  /-- Art. 70(1)(a): serious risk to aviation safety, immediate action required. -/
  seriousRisk : Bool
  /-- Art. 70(1)(b): not possible to address in compliance with the Regulation. -/
  notAddressable : Bool
  /-- Art. 70(1)(c): proportionate to the severity of the problem. -/
  proportionate : Bool
  deriving Repr

/-- Art. 70(1): all three conditions are met. -/
def SafeguardMeasure.conditionsMet (m : SafeguardMeasure) : Bool :=
  m.seriousRisk && m.notAddressable && m.proportionate

/-- Art. 70(2): what the Agency does after the notification. -/
inductive AgencyResponse where
  /-- Second subparagraph: decision under Art. 76(4) addressing the problem. -/
  | agencyDecision
  /-- Second subparagraph: recommendation to amend the delegated or implementing acts. -/
  | recommendAmendment
  /-- Third subparagraph: recommendation on the conditions not being met. -/
  | recommendNotMet
  deriving DecidableEq, Repr

/-- Art. 70(2): the Agency's response, given its assessment and whether it can address the
    problem itself. -/
def agencyResponse (m : SafeguardMeasure) (agencyCanAddress : Bool) : AgencyResponse :=
  if m.conditionsMet then (if agencyCanAddress then .agencyDecision else .recommendAmendment)
  else .recommendNotMet

/-- Art. 70(4): the Commission adopts an implementing act where it considers the conditions
    not met or departs from the Agency's assessment. -/
def commissionActRequired (agencyFindsMet commissionFindsMet : Bool) : Bool :=
  !commissionFindsMet || agencyFindsMet != commissionFindsMet

/-! ## Art. 71: flexibility provisions -/

/-- Art. 71(1): the kind of requirement from which an exemption is sought. -/
inductive RequirementKind where
  /-- An essential requirement: no exemption. -/
  | essential
  /-- Another requirement of Chapter III. -/
  | chapterIII
  /-- A delegated or implementing act adopted on the basis of Chapter III. -/
  | chapterIIIActs
  /-- A requirement outside Chapter III. -/
  | outsideChapterIII
  deriving DecidableEq, Repr

/-- Art. 71(1): a request for an exemption. -/
structure Exemption where
  /-- The requirement concerned. -/
  requirement : RequirementKind
  /-- Urgent unforeseeable circumstances affecting the person. -/
  urgentUnforeseeable : Bool := false
  /-- Urgent operational needs of the person. -/
  urgentOperationalNeeds : Bool := false
  /-- Art. 71(1)(a): not possible to address in compliance with the requirements. -/
  notAddressable : Bool
  /-- Art. 71(1)(b): safety, environmental protection and essential requirements ensured. -/
  safetyEnsured : Bool
  /-- Art. 71(1)(c): distortion of market conditions mitigated as far as possible. -/
  distortionMitigated : Bool
  /-- Art. 71(1)(d): strictly necessary scope and duration, non-discriminatory. -/
  limitedNonDiscriminatory : Bool
  deriving Repr

/-- Art. 71(1): the Member State may grant the exemption. -/
def Exemption.permitted (e : Exemption) : Bool :=
  (e.requirement == .chapterIII || e.requirement == .chapterIIIActs) &&
    (e.urgentUnforeseeable || e.urgentOperationalNeeds) &&
    e.notAddressable && e.safetyEnsured && e.distortionMitigated && e.limitedNonDiscriminatory

/-- Art. 71(1): no exemption from an essential requirement. -/
theorem no_exemption_from_essential (e : Exemption) (h : e.requirement = .essential) :
    e.permitted = false := by
  simp [Exemption.permitted, h]

/-- Art. 71(2): a grant of an exemption, from `start` to `lastDay` included (Assumption 8). -/
structure Grant where
  /-- First day of the exemption. -/
  start : Date
  /-- Last day of the exemption. -/
  lastDay : Date
  deriving Repr

/-- Art. 71(2): days covered by a grant. -/
def Grant.days (g : Grant) : Nat := g.lastDay.toDays + 1 - g.start.toDays

/-- Art. 71(2): the grant exceeds eight consecutive months. -/
def Grant.exceedsEightMonths (g : Grant) : Bool := decide (g.start.addMonths 8 ≤ g.lastDay)

/-- Art. 71(2): days in the eight months from `start`. -/
def eightMonthDays (start : Date) : Nat := (start.addMonths 8).toDays - start.toDays

/-- Art. 71(2): total days of repeated grants of the same exemption. -/
def totalDays (gs : List Grant) : Nat := gs.foldr (fun g acc => g.days + acc) 0

/-- Art. 71(2): the Agency must assess the exemption (grants of the same exemption, first one
    first). -/
def agencyAssessmentRequired : List Grant → Bool
  | [] => false
  | g :: gs => (g :: gs).any Grant.exceedsEightMonths ||
      decide (eightMonthDays g.start < totalDays (g :: gs))

/-- Art. 71(2): a single grant beyond eight months triggers the assessment. -/
theorem assessment_of_long_grant (g : Grant) (gs : List Grant) (hg : g ∈ gs)
    (h : g.exceedsEightMonths = true) : agencyAssessmentRequired gs = true := by
  cases gs with
  | nil => simp at hg
  | cons x xs =>
    simp only [agencyAssessmentRequired, Bool.or_eq_true, List.any_eq_true]
    exact Or.inl ⟨g, hg, h⟩

/-- Art. 71(2): the Agency's recommendation is due within three months of the last
    notification. -/
def agencyRecommendationDeadline (lastNotification : Date) : Date := lastNotification.addMonths 3

/-- Art. 71(2): the Commission's implementing act is due within 3 months of receiving the
    recommendation. -/
def commissionDecisionDeadline (recommendationReceived : Date) : Date :=
  recommendationReceived.addMonths 3

/-- Art. 71(2): the Agency deadline does not precede the notification. -/
theorem notification_le_agencyDeadline {n : Date} (hn : n.Valid) :
    n ≤ agencyRecommendationDeadline n :=
  Date.toDays_le_addMonths hn 3

/-- Art. 71(2): deadlines in order: a recommendation received after the notification gives a
    Commission deadline after the notification. -/
theorem notification_le_commissionDeadline {n r : Date} (hr : r.Valid) (h : n ≤ r) :
    n ≤ commissionDecisionDeadline r :=
  Nat.le_trans h (Date.toDays_le_addMonths hr 3)

/-- Art. 71(2): a later recommendation never brings the Commission deadline forward. -/
theorem commissionDeadline_mono {r₁ r₂ : Date} (h1 : r₁.Valid) (h2 : r₂.Valid) (h : r₁ ≤ r₂) :
    commissionDecisionDeadline r₁ ≤ commissionDecisionDeadline r₂ :=
  Date.addMonths_mono h1 h2 h 3

/-- Art. 71(2), third subparagraph, and Art. 70(4): the Member State must revoke on notification
    of an implementing act finding the conditions not met. -/
def mustRevoke (implementingActFindsNotMet : Bool) : Bool := implementingActFindsNotMet

/-- Art. 71(3): a Member State may request an amendment allowing other means of compliance. -/
def alternativeMeansRequestAdmissible (demonstratesCompliance significantAdvantages : Bool) :
    Bool :=
  demonstratesCompliance && significantAdvantages

/-! ## Art. 84: fines and periodic penalty payments -/

/-- Art. 84(2): the fine cap, 4 % (400 basis points). -/
def fineCapBp : Nat := 400

/-- Art. 84(2): the periodic penalty cap, 2.5 % (250 basis points) of average daily income. -/
def periodicCapBp : Nat := 250

/-- Art. 84(2): maximum fine in cents, rounded down (Assumption 9). -/
def fineCapCents (annualIncomeCents : Nat) : Nat := annualIncomeCents * fineCapBp / 10000

/-- Art. 84(2): maximum periodic penalty payment per day in cents. -/
def periodicCapCents (avgDailyIncomeCents : Nat) : Nat :=
  avgDailyIncomeCents * periodicCapBp / 10000

/-- Art. 84(1) and (3): a person and the circumstances of an infringement. -/
structure PenaltyCase where
  /-- Art. 84(1): holds a certificate issued by the Agency or made a declaration to it. -/
  agencyCertificateOrDeclaration : Bool
  /-- Art. 84(1): the Agency requested the penalty. -/
  agencyRequest : Bool
  /-- Art. 84(1)(a): intentional or negligent infringement. -/
  intentionalOrNegligent : Bool := false
  /-- Art. 84(1)(b): continuing infringement. -/
  continuing : Bool := false
  /-- Art. 84(3): other measures are inadequate or disproportionate. -/
  otherMeasuresInadequate : Bool
  /-- Art. 84(2): annual income or turnover, cents. -/
  annualIncomeCents : Nat
  /-- Art. 84(2): average daily income or turnover, cents. -/
  avgDailyIncomeCents : Nat
  deriving Repr

/-- Art. 84(1) and (3): the common conditions. -/
def PenaltyCase.base (p : PenaltyCase) : Bool :=
  p.agencyCertificateOrDeclaration && p.agencyRequest && p.otherMeasuresInadequate

/-- Art. 84(1)(a), (2), (3): a fine of `amount` cents may be imposed. -/
def fineLawful (p : PenaltyCase) (amount : Nat) : Bool :=
  p.base && p.intentionalOrNegligent && decide (amount ≤ fineCapCents p.annualIncomeCents)

/-- Art. 84(1)(b), (2), (3): a periodic penalty payment of `perDay` cents may be imposed. -/
def periodicLawful (p : PenaltyCase) (perDay : Nat) : Bool :=
  p.base && p.continuing && decide (perDay ≤ periodicCapCents p.avgDailyIncomeCents)

/-- Art. 84(2): the fine cap never exceeds a twenty-fifth of annual income. -/
theorem fineCap_le (x : Nat) : fineCapCents x * 25 ≤ x := by
  unfold fineCapCents fineCapBp; omega

/-- Art. 84(2): the fine cap grows with income. -/
theorem fineCap_mono {x y : Nat} (h : x ≤ y) : fineCapCents x ≤ fineCapCents y := by
  unfold fineCapCents fineCapBp
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 84(2): the periodic cap never exceeds a fortieth of average daily income. -/
theorem periodicCap_le (x : Nat) : periodicCapCents x * 40 ≤ x := by
  unfold periodicCapCents periodicCapBp; omega

/-- Art. 84(3): no fine where other measures are adequate. -/
theorem no_fine_if_other_measures (p : PenaltyCase) (h : p.otherMeasuresInadequate = false)
    (amount : Nat) : fineLawful p amount = false := by
  simp [fineLawful, PenaltyCase.base, h]

/-- Art. 84(4)(a) to (c): subjects of the delegated acts on fines. -/
inductive PenaltyDelegation where
  /-- Art. 84(4)(a): criteria and methodology for the amounts. -/
  | methodology
  /-- Art. 84(4)(b): enquiries, rights of defence, access to file, decision-making. -/
  | procedure
  /-- Art. 84(4)(c): collection. -/
  | collection
  deriving DecidableEq, Repr

/-- Art. 84(4): those rules are delegated acts under Art. 128. -/
def PenaltyDelegation.instrument (_ : PenaltyDelegation) : Instrument := .delegatedAct

/-- Art. 84(5): what the Court of Justice may do with unlimited jurisdiction. -/
inductive CourtOutcome where
  | cancel | reduce | increase | confirm
  deriving DecidableEq, Repr

/-- Art. 84(5): every outcome is open to the Court of Justice. -/
def courtMay (_ : CourtOutcome) : Bool := true

/-- Art. 84(6): the Commission's decisions are not of a criminal law nature. -/
def criminalLawNature : Bool := false

end EuLaw.Transport.EASA
