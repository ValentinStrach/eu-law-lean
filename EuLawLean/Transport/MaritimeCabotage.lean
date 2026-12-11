import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Transport.SeaPassengers

/-!
# Regulation (EEC) No 3577/92: maritime cabotage

Source: Council Regulation (EEC) No 3577/92 of 7 December 1992 applying the principle of freedom
to provide services to maritime transport within Member States (maritime cabotage),
OJ L 364, 12.12.1992, p. 7, ELI <http://data.europa.eu/eli/reg/1992/3577/oj>,
CELEX 31992R3577.

Version used: the consolidated version 01992R3577-20130701, retrieved from CELLAR on
11 December 2026. Its only amendment is the Act of Accession of Croatia (OJ L 112, 24.4.2012,
p. 10), which added Art. 6(4) to (6). CELLAR records no amending act after 1 July 2013.

Case law read on CELLAR in this run:
* Case C-205/99 *Analir*, judgment of 20 February 2001, operative part, points 1 to 3: prior
  administrative authorisation for regular island services, solvency conditions, and the
  concurrent use of public service obligations and public service contracts on one route.
* Case C-251/04 *Commission v Greece*, judgment of 11 January 2007 (application dismissed),
  paras. 28 to 33: the list of Art. 2(1) is not exhaustive, but a service falls within it only
  if it is normally provided for remuneration and serves to carry passengers or goods by sea
  between two places in one Member State; towage on the open sea is not maritime cabotage.

## Checked figures and rules

* Art. 1(1): freedom to provide cabotage services from 1 January 1993 for Community shipowners
  whose ships are registered in and fly the flag of a Member State and comply with all the
  conditions for cabotage in that State; ships in the Euros register only once the Council
  approves it.
* Art. 1(2): the requirement to comply with the flag State's cabotage conditions was suspended
  until 31 December 1996.
* Art. 2(1): mainland cabotage, off-shore supply services, island cabotage (Ceuta and Melilla
  treated as island ports); services normally provided for remuneration.
* Art. 2(2): the three classes of Community shipowner, points (a) to (c).
* Art. 2(3) and (4): public service contract and public service obligations.
* Art. 2(5): the four conditions of a serious disturbance of the internal transport market.
* Art. 3(1): mainland cabotage and cruise liners: flag State, but host State conditions may be
  applied to ships smaller than 650 gt.
* Art. 3(2): island cabotage: host State.
* Art. 3(3): from 1 January 1999, cargo vessels over 650 gt in island cabotage whose voyage
  follows or precedes a voyage to or from another State: flag State.
* Art. 3(4): Commission report before 1 January 1997, definitive system before 1 January 1999.
* Art. 4(1): public service contracts and obligations only for regular services to, from and
  between islands, on a non-discriminatory basis in respect of all Community shipowners.
* Art. 4(2): the closed list of obligations (ports, regularity, continuity, frequency, capacity,
  rates, manning); compensation available to all Community shipowners.
* Art. 4(3): existing contracts may remain in force up to their expiry date.
* Art. 5: request by a Member State, Commission decision within 30 working days, exclusion of at
  most 12 months, the Member State may apply the requested measures if no decision is taken in
  time, emergency provisional measures of at most three months, measures on the Commission's own
  initiative.
* Art. 6(1): Mediterranean and coasts of Spain, Portugal and France: cruises until 1 January
  1995, strategic goods (oil, oil products, drinking water) until 1 January 1997, ships smaller
  than 650 gt until 1 January 1998, regular passenger and ferry services until 1 January 1999.
* Art. 6(2): Mediterranean island cabotage and the Canary Islands, Azores, Madeira, Ceuta and
  Melilla, the French Atlantic islands and the French overseas departments until 1 January 1999.
* Art. 6(3): Greece, regular passenger and ferry services and vessels under 650 gt, until
  1 January 2004.
* Art. 6(4): Croatian public service contracts concluded before accession (1 July 2013) until
  31 December 2016.
* Art. 6(5) and (6): Croatian cruise services between Croatian ports by ships under 650 gross
  tonnes reserved to Croatian ships and companies until 31 December 2014; the Commission
  safeguard within 30 working days, emergency measures of at most three months.
* Art. 7: Art. 62 of the EEC Treaty applies. Art. 8: temporary pursuit of the activity under the
  conditions imposed on nationals. Art. 9: consultation of the Commission before, information
  after, national implementing measures.
* Art. 10: reports before 1 January 1995 and every two years thereafter.
* Art. 11: entry into force on 1 January 1993.

Every derogation of Art. 6 has expired (`art6_spent`).

## Units

Gross tonnage in gt (`Nat`), durations in months, working-day deadlines as day numbers
(`Date.toDays`) computed with Regulation 1182/71 through `SeaPassengers.addWorkingDays`.

## Assumptions

1. Art. 1(1): the Council never approved the Euros register (`eurosApproved = false`); no act
   approving it is recorded on CELLAR as amending this Regulation.
2. Art. 1(1) and (2): "that Member State" is the State of registration and flag.
3. Art. 2(1): mainland-to-mainland carriage with a call at an island is island cabotage, since
   mainland cabotage is defined "without calls at islands". Carriage between two off-shore
   installations is not classified (none of the listed types); C-251/04 allows other services
   only if they share the essential characteristics, which is left to the user.
4. Art. 3(1): cruise liners follow Art. 3(1) whatever the route, including island routes.
   Art. 3 says nothing on off-shore supply services; they are `notAddressed`.
5. Art. 3(1) and (3): "smaller than 650 gt" and "over 650 gt" are strict; a ship of exactly
   650 gt is under flag State rules in mainland cabotage and under host State rules in island
   cabotage, even if it is a cargo vessel with an international voyage (`manning_650_gap`).
6. Art. 6: "until 1 January X" ends the derogation at the start of that day; "until
   31 December X" (Arts. 1(2), 6(4), 6(5)) includes that day.
7. Art. 6(1): the area is an input (Mediterranean, or along the coasts of Spain, Portugal or
   France). Art. 6(3) extends the scope of Art. 6(2) for Greece only.
8. Art. 4(3): "existing" means concluded before 1 January 1993. For Croatia, Art. 6(4) governs
   contracts concluded before accession, which also end at their own expiry date if earlier.
9. Art. 4(2): the compensation rule applies when obligations are imposed (alone or with
   contracts). Analir (operative part, point 3) is read as requiring a real public service need
   and a justification for the concurrent use of both instruments.
10. Art. 5: the Member State may apply its requested measures from the day after the
    30th working day following receipt, if no decision has been taken. Commission holidays are
    a parameter.
11. Art. 8: "the same conditions" is read as: the host State imposes no condition beyond those it
    imposes on its own nationals.
12. Art. 7 refers to the standstill clause of Art. 62 of the EEC Treaty; its counterpart in the
    current Treaties was not checked. It is modelled as a ban on new restrictions introduced from the entry
    into force.

Not modelled: the content of the Commission reports (Arts. 3(4), 10) and the qualitative
assessment of a serious disturbance (Art. 2(5), modelled as Boolean inputs).
-/

namespace EuLaw.Transport.MaritimeCabotage

open EuLaw.Time

/-! ## Dates -/

/-- Arts. 1(1) and 11: entry into force and start of freedom of cabotage, 1 January 1993. -/
def entryIntoForce : Date := ⟨1993, 1, 1⟩

/-- Art. 1(2): last day of the suspension of the flag-State conditions, 31 December 1996. -/
def art1_2End : Date := ⟨1996, 12, 31⟩

/-- Art. 3(3): flag-State manning for large cargo vessels from 1 January 1999. -/
def art3_3From : Date := ⟨1999, 1, 1⟩

/-- Art. 3(4): the Commission report is due before 1 January 1997. -/
def art3_4ReportBefore : Date := ⟨1997, 1, 1⟩

/-- Art. 3(4): the definitive manning system is to be approved before 1 January 1999. -/
def art3_4DefinitiveBefore : Date := ⟨1999, 1, 1⟩

/-- Art. 6(1), first indent: end of the cruise derogation. -/
def art6_1CruiseEnd : Date := ⟨1995, 1, 1⟩

/-- Art. 6(1), second indent: end of the strategic goods derogation. -/
def art6_1StrategicEnd : Date := ⟨1997, 1, 1⟩

/-- Art. 6(1), third indent: end of the derogation for ships smaller than 650 gt. -/
def art6_1SmallShipEnd : Date := ⟨1998, 1, 1⟩

/-- Art. 6(1), fourth indent: end of the derogation for regular passenger and ferry services. -/
def art6_1RegularEnd : Date := ⟨1999, 1, 1⟩

/-- Art. 6(2): end of the island and archipelago derogation. -/
def art6_2End : Date := ⟨1999, 1, 1⟩

/-- Art. 6(3): end of the extended derogation for Greece. -/
def art6_3End : Date := ⟨2004, 1, 1⟩

/-- Art. 6(4): date of Croatia's accession, 1 July 2013. -/
def croatiaAccession : Date := ⟨2013, 7, 1⟩

/-- Art. 6(4): last day on which pre-accession Croatian contracts may be applied. -/
def art6_4End : Date := ⟨2016, 12, 31⟩

/-- Art. 6(5) and (6): last day of the Croatian cruise reservation. -/
def art6_5End : Date := ⟨2014, 12, 31⟩

/-- Art. 6: from this date every derogation of Art. 6 has expired (day after `art6_4End`). -/
def art6SpentFrom : Date := ⟨2017, 1, 1⟩

/-- Art. 10: the `k`-th report is due before 1 January of 1995 + 2k. -/
def reportDueBefore (k : Nat) : Date := ⟨1995 + 2 * k, 1, 1⟩

/-! ## Member States named in the Regulation -/

/-- Arts. 6(1) to (5): the Member States named in the derogations; `other` stands for the rest. -/
inductive MemberState where
  | greece
  | spain
  | portugal
  | france
  | croatia
  | other
  deriving DecidableEq, Repr

/-! ## Art. 2(1): types of cabotage -/

/-- Art. 2(1): the end points of a carriage within one Member State. -/
inductive Endpoint where
  /-- Art. 2(1)(a): a port on the mainland or main territory. -/
  | mainlandPort
  /-- Art. 2(1)(c): a port on an island. -/
  | islandPort
  /-- Art. 2(1)(c), last sentence: Ceuta and Melilla, treated as island ports. -/
  | ceutaMelilla
  /-- Art. 2(1)(b): an installation or structure on the continental shelf of that Member State. -/
  | offshoreInstallation
  deriving DecidableEq, Repr

/-- Art. 2(1)(c): ports treated as island ports. -/
def Endpoint.islandLike : Endpoint → Bool
  | .islandPort | .ceutaMelilla => true
  | _ => false

/-- Art. 2(1): the types of maritime cabotage. -/
inductive CabotageType where
  /-- Art. 2(1)(a). -/
  | mainland
  /-- Art. 2(1)(b). -/
  | offshoreSupply
  /-- Art. 2(1)(c). -/
  | island
  deriving DecidableEq, Repr

/-- Art. 2(1): a carriage to be classified. -/
structure Carriage where
  /-- Art. 2(1), C-251/04 paras. 29 to 33: carriage of passengers or goods (not towage). -/
  carriesPassengersOrGoods : Bool
  /-- Art. 2(1): normally provided for remuneration. -/
  normallyRemunerated : Bool
  /-- Art. 2(1): both end points in one and the same Member State (or its continental shelf). -/
  sameMemberState : Bool
  /-- Art. 2(1): port of departure. -/
  origin : Endpoint
  /-- Art. 2(1): port of arrival. -/
  destination : Endpoint
  /-- Art. 2(1)(a): the voyage calls at an island. -/
  callsAtIsland : Bool := false
  deriving Repr

/-- Art. 2(1): the type of cabotage, if any (Assumption 3). -/
def classify (c : Carriage) : Option CabotageType :=
  if c.carriesPassengersOrGoods && c.normallyRemunerated && c.sameMemberState then
    match c.origin, c.destination with
    | .offshoreInstallation, .offshoreInstallation => none
    | .offshoreInstallation, _ => some .offshoreSupply
    | _, .offshoreInstallation => some .offshoreSupply
    | a, b => if a.islandLike || b.islandLike || c.callsAtIsland then some .island
              else some .mainland
  else none

/-- Art. 2(1) as read in C-251/04, paras. 31 to 33: a service that does not carry passengers or
    goods (such as towage) is not maritime cabotage. -/
theorem towage_not_cabotage (c : Carriage) (h : c.carriesPassengersOrGoods = false) :
    classify c = none := by
  simp [classify, h]

/-- Art. 2(1)(c): Ceuta and Melilla count as island ports. -/
theorem ceutaMelilla_island (c : Carriage) (h : c.carriesPassengersOrGoods = true)
    (hr : c.normallyRemunerated = true) (hs : c.sameMemberState = true)
    (ho : c.origin = .mainlandPort) (hd : c.destination = .ceutaMelilla) :
    classify c = some .island := by
  simp [classify, h, hr, hs, ho, hd, Endpoint.islandLike]

/-- Art. 2(1)(a): a call at an island turns mainland carriage into island cabotage. -/
theorem island_call (c : Carriage) (h : c.carriesPassengersOrGoods = true)
    (hr : c.normallyRemunerated = true) (hs : c.sameMemberState = true)
    (ho : c.origin = .mainlandPort) (hd : c.destination = .mainlandPort)
    (hc : c.callsAtIsland = true) : classify c = some .island := by
  simp [classify, h, hr, hs, ho, hd, hc]

/-! ## Art. 2(2): Community shipowners -/

/-- Art. 2(2): the facts about a shipowner. -/
structure Shipowner where
  /-- Art. 2(2)(a) and (c): a natural person (otherwise a shipping company). -/
  naturalPerson : Bool
  /-- Art. 2(2)(a) and (c): a national of a Member State. -/
  memberStateNational : Bool := false
  /-- Art. 2(2)(a) and (b): established in a Member State under its legislation (otherwise
      established outside the Community, point (c)). -/
  establishedInMemberState : Bool
  /-- Art. 2(2)(a): pursuing shipping activities. -/
  pursuesShipping : Bool := false
  /-- Art. 2(2)(b): principal place of business in a Member State. -/
  principalPlaceInMemberState : Bool := false
  /-- Art. 2(2)(b): effective control exercised in a Member State. -/
  effectiveControlInMemberState : Bool := false
  /-- Art. 2(2)(c): a company controlled by nationals of a Member State. -/
  controlledByMemberStateNationals : Bool := false
  /-- Art. 6(5): established under Croatian law, with principal place of business and effective
      control in Croatia. -/
  croatianCompany : Bool := false
  deriving Repr

/-- Art. 1(1): the ship used. -/
structure Ship where
  /-- Art. 1(1): the Member State in which the ship is registered and whose flag it flies;
      `none` for a third-country ship. -/
  flag : Option MemberState
  /-- Art. 1(1): registered in the Euros register. -/
  eurosRegister : Bool := false
  /-- Art. 1(1): the ship complies with all conditions for carrying out cabotage in its flag
      Member State. -/
  compliesFlagStateConditions : Bool
  deriving Repr

/-- Art. 1(1): the Council has approved the Euros register (Assumption 1: it never did). -/
def eurosApproved : Bool := false

/-- Art. 2(2): the shipowner is a Community shipowner, points (a), (b) or (c); point (c)
    requires the ship to be registered in and fly the flag of a Member State. -/
def communityShipowner (o : Shipowner) (sh : Ship) : Bool :=
  (o.naturalPerson && o.memberStateNational && o.establishedInMemberState && o.pursuesShipping) ||
  (!o.naturalPerson && o.establishedInMemberState && o.principalPlaceInMemberState &&
    o.effectiveControlInMemberState) ||
  (!o.establishedInMemberState &&
    ((o.naturalPerson && o.memberStateNational) ||
      (!o.naturalPerson && o.controlledByMemberStateNationals)) && sh.flag.isSome)

/-- Art. 2(2)(c): a company established outside the Community and controlled by Member State
    nationals is not a Community shipowner when its ship flies a third-country flag. -/
theorem offshoreCompany_needs_flag (o : Shipowner) (sh : Ship) (hn : o.naturalPerson = false)
    (he : o.establishedInMemberState = false) (hf : sh.flag = none) :
    communityShipowner o sh = false := by
  simp [communityShipowner, hn, he, hf]

/-! ## Art. 1: beneficiaries -/

/-- Art. 1(1) and (2): the shipowner benefits from the freedom to provide cabotage services on
    date `d` with ship `sh` (Assumptions 1 and 2). -/
def beneficiary (o : Shipowner) (sh : Ship) (d : Date) : Bool :=
  decide (entryIntoForce ≤ d) && communityShipowner o sh &&
    ((sh.flag.isSome && (sh.compliesFlagStateConditions || decide (d ≤ art1_2End))) ||
      (sh.eurosRegister && eurosApproved))

/-- Art. 1(1): no freedom before 1 January 1993. -/
theorem not_beneficiary_before (o : Shipowner) (sh : Ship) (d : Date) (h : d < entryIntoForce) :
    beneficiary o sh d = false := by
  have : ¬ entryIntoForce ≤ d := Nat.not_le.mpr h
  simp [beneficiary, this]

/-- Art. 1(1): a ship registered only in Euros does not benefit, as the register was never
    approved (Assumption 1). -/
theorem euros_only_not_beneficiary (o : Shipowner) (sh : Ship) (d : Date) (h : sh.flag = none) :
    beneficiary o sh d = false := by
  simp [beneficiary, h, eurosApproved]

/-- Art. 1(1) and (2): after 31 December 1996, a ship that does not meet its flag State's
    cabotage conditions does not benefit. -/
theorem noncompliant_after_1996 (o : Shipowner) (sh : Ship) (d : Date)
    (hc : sh.compliesFlagStateConditions = false) (hd : art1_2End < d) :
    beneficiary o sh d = false := by
  have : ¬ d ≤ art1_2End := Nat.not_le.mpr hd
  simp [beneficiary, hc, this, eurosApproved]

/-! ## Art. 3: manning -/

/-- Art. 3: the State responsible for manning matters. -/
inductive ManningState where
  /-- Art. 3(1) and (3): the flag State. -/
  | flagState
  /-- Art. 3(1): the flag State, but host State conditions may be applied (ships < 650 gt). -/
  | flagStateHostMayApply
  /-- Art. 3(2): the host State. -/
  | hostState
  /-- Art. 3 is silent (off-shore supply services; Assumption 4). -/
  | notAddressed
  deriving DecidableEq, Repr

/-- Arts. 3, 4 and 6: a cabotage service as performed. -/
structure Service where
  /-- Art. 2(1): the type of cabotage. -/
  kind : CabotageType
  /-- Arts. 3(1), 6(1) and 6(5): a cruise service by a cruise liner. -/
  cruise : Bool := false
  /-- Art. 3(3): a cargo vessel. -/
  cargoVessel : Bool := false
  /-- Arts. 3 and 6: gross tonnage of the vessel. -/
  grossTonnage : Nat
  /-- Art. 3(3): the voyage follows or precedes a voyage to or from another State. -/
  adjacentInternationalVoyage : Bool := false
  /-- Art. 4(1): a regular service to, from or between islands. -/
  regularIslandService : Bool := false
  /-- Art. 6(1) and (3): a regular passenger or ferry service. -/
  regularPassengerOrFerry : Bool := false
  /-- Art. 6(1): transport of strategic goods (oil, oil products and drinking water). -/
  strategicGoods : Bool := false
  /-- Art. 6: the Member State in which the service is performed (host State). -/
  hostState : MemberState
  /-- Art. 6(1) and (2): the service is carried out in the Mediterranean. -/
  mediterranean : Bool := false
  /-- Art. 6(1): the service is carried out along the coast of Spain, Portugal or France. -/
  alongCoastSpainPortugalFrance : Bool := false
  /-- Art. 6(2): cabotage with regard to the Canary Islands, Azores, Madeira, Ceuta and Melilla,
      the French islands along the Atlantic coast or the French overseas departments. -/
  listedArchipelago : Bool := false
  /-- Art. 6(5): a service between Croatian ports. -/
  betweenCroatianPorts : Bool := false
  deriving Repr

/-- Art. 3(1): flag State, with host State conditions possible for ships smaller than 650 gt. -/
def art3_1Rule (gt : Nat) : ManningState :=
  if gt < 650 then .flagStateHostMayApply else .flagState

/-- Art. 3: the State responsible for manning matters for service `s` on date `d`
    (Assumptions 4 and 5). -/
def manning (s : Service) (d : Date) : ManningState :=
  if s.cruise then art3_1Rule s.grossTonnage
  else
    match s.kind with
    | .mainland => art3_1Rule s.grossTonnage
    | .island =>
      if decide (art3_3From ≤ d) && s.cargoVessel && decide (650 < s.grossTonnage) &&
          s.adjacentInternationalVoyage then .flagState
      else .hostState
    | .offshoreSupply => .notAddressed

/-- Art. 3(1): in mainland cabotage, the flag State alone is responsible iff the ship is of at
    least 650 gt. -/
theorem manning_mainland_flag_iff (s : Service) (d : Date) (hc : s.cruise = false)
    (hk : s.kind = .mainland) : manning s d = .flagState ↔ 650 ≤ s.grossTonnage := by
  by_cases h : s.grossTonnage < 650
  · simp [manning, hc, hk, art3_1Rule, h] <;> omega
  · simp [manning, hc, hk, art3_1Rule, h] <;> omega

/-- Art. 3(2): island cabotage by a ship of at most 650 gt is under host State manning rules,
    whatever the date or the voyage. -/
theorem manning_island_small (s : Service) (d : Date) (hc : s.cruise = false)
    (hk : s.kind = .island) (h : s.grossTonnage ≤ 650) : manning s d = .hostState := by
  have : ¬ 650 < s.grossTonnage := Nat.not_lt.mpr h
  simp [manning, hc, hk, this]

/-- Art. 3(2) and (3): before 1 January 1999, island cabotage was always under host State
    manning rules. -/
theorem manning_island_before_1999 (s : Service) (d : Date) (hc : s.cruise = false)
    (hk : s.kind = .island) (hd : d < art3_3From) : manning s d = .hostState := by
  have : ¬ art3_3From ≤ d := Nat.not_le.mpr hd
  simp [manning, hc, hk, this]

/-- Art. 3(2) and (3): passenger ships in island cabotage are under host State rules. -/
theorem manning_island_passenger (s : Service) (d : Date) (hc : s.cruise = false)
    (hk : s.kind = .island) (hg : s.cargoVessel = false) : manning s d = .hostState := by
  simp [manning, hc, hk, hg]

/-- Art. 3(1): cruise liners are under flag State rules on any route once they reach 650 gt
    (Assumption 4). -/
theorem manning_cruise_large (s : Service) (d : Date) (hc : s.cruise = true)
    (h : 650 ≤ s.grossTonnage) : manning s d = .flagState := by
  have : ¬ s.grossTonnage < 650 := Nat.not_lt.mpr h
  simp [manning, hc, art3_1Rule, this]

/-- Art. 3: the host State never has sole responsibility in mainland cabotage. -/
theorem manning_mainland_not_host (s : Service) (d : Date) (hk : s.kind = .mainland) :
    manning s d ≠ .hostState := by
  unfold manning art3_1Rule
  by_cases hc : s.cruise <;> by_cases h : s.grossTonnage < 650 <;> simp [hc, hk, h]

/-- Art. 3(3), example: a 650 gt cargo vessel in mainland cabotage. -/
def mainland650 : Service := { kind := .mainland, grossTonnage := 650, cargoVessel := true, hostState := .other }

/-- Art. 3(3), example: a 650 gt cargo vessel in island cabotage after an international voyage. -/
def island650 : Service :=
  { kind := .island, grossTonnage := 650, cargoVessel := true, adjacentInternationalVoyage := true,
    hostState := .other }

/-- Art. 3(3), example: the same vessel at 651 gt. -/
def island651 : Service := { island650 with grossTonnage := 651 }

/-- Arts. 3(1) and (3), counterexample to a single tonnage threshold (Assumption 5): a 650 gt
    cargo vessel is under flag State rules in mainland cabotage but under host State rules in
    island cabotage, even with an international voyage after 1 January 1999; at 651 gt it
    switches to the flag State. -/
theorem manning_650_gap :
    manning mainland650 ⟨2026, 12, 11⟩ = .flagState ∧ manning island650 ⟨2026, 12, 11⟩ = .hostState ∧
      manning island651 ⟨2026, 12, 11⟩ = .flagState := by
  decide

/-! ## Art. 4: public service contracts and obligations -/

/-- Art. 4(2): the requirements a Member State may impose as public service obligations. -/
inductive PSORequirement where
  | portsToBeServed
  | regularity
  | continuity
  | frequency
  | capacity
  | rates
  | manning
  /-- Any other requirement (outside the closed list of Art. 4(2)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(2): the requirement is on the closed list. -/
def PSORequirement.permitted : PSORequirement → Bool
  | .other => false
  | _ => true

/-- Art. 4(1) and C-205/99 *Analir*, operative part, point 3: the instruments used on a route. -/
inductive Instrument where
  /-- Art. 2(3): public service contracts. -/
  | contracts
  /-- Art. 2(4): public service obligations. -/
  | obligations
  /-- Both instruments concurrently on the same route (*Analir*, point 3). -/
  | both
  deriving DecidableEq, Repr

/-- Art. 4(1): the instrument imposes public service obligations. -/
def Instrument.imposesObligations : Instrument → Bool
  | .contracts => false
  | _ => true

/-- Art. 4: a public service measure of a Member State. -/
structure PublicServiceMeasure where
  /-- Art. 4(1): the instrument. -/
  instrument : Instrument
  /-- Art. 4(1): the measure concerns regular services to, from or between islands. -/
  regularIslandService : Bool
  /-- Art. 4(2): the obligations imposed. -/
  requirements : List PSORequirement := []
  /-- Art. 4(1): participation reserved to shipowners of one nationality (`none` if open to all
      Community shipowners). -/
  reservedTo : Option MemberState := none
  /-- Art. 4(2): compensation is paid for the obligations. -/
  compensation : Bool := false
  /-- Art. 4(2): compensation reserved to shipowners of one nationality. -/
  compensationReservedTo : Option MemberState := none
  /-- C-205/99 *Analir*, point 1: the services are subject to prior administrative
      authorisation. -/
  priorAuthorisation : Bool := false
  /-- *Analir*, points 1 and 3: a real public service need arising from the inadequacy of
      regular services under free competition is demonstrated. -/
  realPublicServiceNeed : Bool := false
  /-- *Analir*, point 1: the authorisation scheme is necessary and proportionate. -/
  necessaryAndProportionate : Bool := false
  /-- *Analir*, point 1: the scheme rests on objective, non-discriminatory criteria known in
      advance. -/
  objectiveCriteriaKnownInAdvance : Bool := false
  /-- *Analir*, point 3: the concurrent use of both instruments is justified by the public
      interest objective. -/
  concurrentUseJustified : Bool := false
  deriving Repr

/-- Art. 4(1) and (2): the measure does not discriminate between Community shipowners. -/
def nonDiscriminatory (m : PublicServiceMeasure) : Bool :=
  m.reservedTo.isNone && m.compensationReservedTo.isNone

/-- Art. 4 with C-205/99 *Analir*, points 1 and 3: the measure is lawful (Assumption 9). -/
def lawful (m : PublicServiceMeasure) : Bool :=
  m.regularIslandService && m.reservedTo.isNone &&
  (!m.instrument.imposesObligations ||
    (m.requirements.all PSORequirement.permitted &&
      (!m.compensation || m.compensationReservedTo.isNone))) &&
  (!m.priorAuthorisation ||
    (m.realPublicServiceNeed && m.necessaryAndProportionate && m.objectiveCriteriaKnownInAdvance)) &&
  (m.instrument != .both || (m.realPublicServiceNeed && m.concurrentUseJustified))

/-- Art. 4(1): public service measures are limited to regular island services. -/
theorem lawful_only_islands (m : PublicServiceMeasure) (h : lawful m = true) :
    m.regularIslandService = true := by
  simp only [lawful, Bool.and_eq_true] at h
  exact h.1.1.1.1

/-- Art. 4(1): a lawful measure is open to all Community shipowners. -/
theorem lawful_open (m : PublicServiceMeasure) (h : lawful m = true) : m.reservedTo = none := by
  simp only [lawful, Bool.and_eq_true, Option.isNone_iff_eq_none] at h
  exact h.1.1.1.2

/-- Art. 4(2): an obligation outside the closed list makes the measure unlawful. -/
theorem other_requirement_unlawful (m : PublicServiceMeasure)
    (hi : m.instrument.imposesObligations = true) (hr : PSORequirement.other ∈ m.requirements) :
    lawful m = false := by
  have : m.requirements.all PSORequirement.permitted = false := by
    rw [List.all_eq_false]
    exact ⟨.other, hr, by decide⟩
  simp [lawful, hi, this]

/-- Art. 4: an applicant for a public service contract or authorisation. -/
structure Applicant where
  /-- Art. 4(1): the applicant's nationality. -/
  nationality : MemberState
  /-- Art. 2(2): the applicant is a Community shipowner. -/
  communityShipowner : Bool
  /-- Art. 4 and *Analir*, point 2: the applicant meets the objective conditions (for example
      solvency, applied without discrimination). -/
  meetsObjectiveConditions : Bool
  deriving Repr

/-- Art. 4(1): the applicant is admitted under the measure. -/
def admitted (m : PublicServiceMeasure) (a : Applicant) : Bool :=
  a.communityShipowner && a.meetsObjectiveConditions &&
    match m.reservedTo with
    | none => true
    | some st => a.nationality == st

/-- Art. 4(1), second subparagraph: under a lawful measure, nationality never affects
    admission. -/
theorem admitted_nationality_irrelevant (m : PublicServiceMeasure) (h : lawful m = true)
    (a : Applicant) (n : MemberState) :
    admitted m { a with nationality := n } = admitted m a := by
  simp [admitted, lawful_open m h]

/-! ## Arts. 4(3) and 6(4): existing contracts -/

/-- Arts. 4(3) and 6(4): a public service contract concluded before the relevant date. -/
structure ExistingContract where
  /-- Arts. 4(3) and 6(4): date of conclusion. -/
  concluded : Date
  /-- Art. 4(3): expiry date of the contract. -/
  expiry : Date
  /-- Art. 4(1): the contract complies with Art. 4 anyway. -/
  compliant : Bool
  /-- Art. 6(4): a Croatian contract. -/
  croatian : Bool := false
  deriving Repr

/-- Arts. 4(3) and 6(4): the contract may still be applied on date `d` (Assumption 8). -/
def mayContinue (c : ExistingContract) (d : Date) : Bool :=
  c.compliant ||
    (if c.croatian then
      decide (c.concluded < croatiaAccession) && decide (d ≤ art6_4End) && decide (d ≤ c.expiry)
    else decide (c.concluded < entryIntoForce) && decide (d ≤ c.expiry))

/-- Art. 6(4): a non-compliant Croatian contract cannot be applied after 31 December 2016. -/
theorem croatian_contract_ends (c : ExistingContract) (d : Date) (hc : c.compliant = false)
    (hk : c.croatian = true) (hd : art6_4End < d) : mayContinue c d = false := by
  have : ¬ d ≤ art6_4End := Nat.not_le.mpr hd
  simp [mayContinue, hc, hk, this]

/-- Art. 4(3): a non-compliant contract never outlives its expiry date. -/
theorem existing_contract_expires (c : ExistingContract) (d : Date) (hc : c.compliant = false)
    (hd : c.expiry < d) : mayContinue c d = false := by
  have : ¬ d ≤ c.expiry := Nat.not_le.mpr hd
  simp [mayContinue, hc, this]

/-! ## Art. 5: safeguard measures -/

/-- Art. 2(5): the facts of the market concerned. -/
structure MarketFacts where
  /-- Art. 2(5), first indent: a serious and potentially lasting excess of supply is likely. -/
  excessSupplyLikely : Bool
  /-- Art. 2(5), second indent: due to, or aggravated by, cabotage operations. -/
  dueToCabotage : Bool
  /-- Art. 2(5), third indent: a serious threat to a significant number of Community
      shipowners. -/
  threatToShipowners : Bool
  /-- Art. 2(5), proviso: forecasts indicate a substantial and lasting improvement. -/
  forecastImprovement : Bool
  deriving Repr

/-- Art. 2(5): a serious disturbance of the internal transport market. -/
def seriousDisturbance (f : MarketFacts) : Bool :=
  f.excessSupplyLikely && f.dueToCabotage && f.threatToShipowners && !f.forecastImprovement

/-- Art. 5(1), first subparagraph: a Member State may request safeguard measures only in the
    event of a serious disturbance. -/
def mayRequest (f : MarketFacts) : Bool := seriousDisturbance f

/-- Art. 5(1), second subparagraph, and Art. 6(6): the Commission decides within 30 working days
    of receipt (day number; Regulation 1182/71, Commission holidays `hol`). -/
def decisionDeadline (hol : List Date) (receipt : Date) : Nat :=
  SeaPassengers.addWorkingDays hol receipt.toDays 30

/-- Art. 5(1), fourth subparagraph, and Art. 6(6): the Member State may apply the measures
    requested if the Commission has not decided within the period (Assumption 10). -/
def memberStateMayApply (hol : List Date) (receipt today : Date) (decided : Bool) : Bool :=
  !decided && decide (decisionDeadline hol receipt < today.toDays)

/-- Helper for Art. 5(1): `n` working days after `s` are at least `n` calendar days after it. -/
theorem le_addWorkingDays (hol : List Date) (s n : Nat) :
    s + n ≤ SeaPassengers.addWorkingDays hol s n := by
  induction n with
  | zero => simp [SeaPassengers.addWorkingDays]
  | succ n ih =>
    have := Reg1182_71.le_nextWorkingDay hol (SeaPassengers.addWorkingDays hol s n + 1)
    simp only [SeaPassengers.addWorkingDays]
    omega

/-- Art. 5(1): the decision period is at least 30 calendar days. -/
theorem decisionDeadline_ge (hol : List Date) (receipt : Date) :
    receipt.toDays + 30 ≤ decisionDeadline hol receipt :=
  le_addWorkingDays hol receipt.toDays 30

/-- Art. 5(1), fourth subparagraph: no unilateral application within 30 days of receipt. -/
theorem no_unilateral_within_30_days (hol : List Date) (receipt today : Date) (decided : Bool)
    (h : today.toDays ≤ receipt.toDays + 30) :
    memberStateMayApply hol receipt today decided = false := by
  have := decisionDeadline_ge hol receipt
  have : ¬ decisionDeadline hol receipt < today.toDays := by omega
  simp [memberStateMayApply, this]

/-- Art. 5(1): once the Commission has decided, the Member State's right to apply its requested
    measures ends. -/
theorem no_unilateral_after_decision (hol : List Date) (receipt today : Date) :
    memberStateMayApply hol receipt today true = false := rfl

/-- Art. 5(1): the kinds of safeguard measure with a time limit. -/
inductive SafeguardKind where
  /-- Art. 5(1), second subparagraph: temporary exclusion decided by the Commission. -/
  | commissionExclusion
  /-- Art. 5(1), fifth subparagraph, and Art. 6(6): emergency provisional measures. -/
  | emergencyProvisional
  deriving DecidableEq, Repr

/-- Art. 5(1): maximum duration in months: 12 for the exclusion, three for emergency measures. -/
def SafeguardKind.maxMonths : SafeguardKind → Nat
  | .commissionExclusion => 12
  | .emergencyProvisional => 3

/-- Art. 5(1): a measure of `months` months respects the time limit. -/
def durationOk (k : SafeguardKind) (months : Nat) : Bool := decide (months ≤ k.maxMonths)

/-- Art. 5(1): latest end date of a measure starting on `start`. -/
def latestEnd (k : SafeguardKind) (start : Date) : Date := start.addMonths k.maxMonths

/-- Art. 5(1): no safeguard measure lasts more than 12 months. -/
theorem durationOk_le_twelve (k : SafeguardKind) (m : Nat) (h : durationOk k m = true) :
    m ≤ 12 := by
  have h' : m ≤ k.maxMonths := of_decide_eq_true h
  cases k <;> simp only [SafeguardKind.maxMonths] at h' <;> omega

/-- Art. 5(1): an emergency measure valid in duration is also valid as an exclusion. -/
theorem emergency_within_exclusion (m : Nat) (h : durationOk .emergencyProvisional m = true) :
    durationOk .commissionExclusion m = true := by
  have h' : m ≤ 3 := of_decide_eq_true h
  exact decide_eq_true (show m ≤ SafeguardKind.maxMonths .commissionExclusion by
    simp only [SafeguardKind.maxMonths]; omega)

/-- Art. 5(1): counterexample: a 13-month exclusion is too long, and a four-month emergency
    measure too, although four months would be a valid exclusion. -/
theorem durationOk_counterexample :
    durationOk .commissionExclusion 13 = false ∧ durationOk .emergencyProvisional 4 = false ∧
      durationOk .commissionExclusion 4 = true := by decide

/-! ## Art. 6: derogations (all expired) -/

/-- Art. 6(1): the service is in the area of Art. 6(1) (Assumption 7). -/
def art6_1Area (s : Service) : Bool := s.mediterranean || s.alongCoastSpainPortugalFrance

/-- Art. 6(1): the service is temporarily exempted on date `d` (Assumption 6). -/
def art6_1Exempt (s : Service) (d : Date) : Bool :=
  art6_1Area s &&
    ((s.cruise && decide (d < art6_1CruiseEnd)) ||
      (s.strategicGoods && decide (d < art6_1StrategicEnd)) ||
      (decide (s.grossTonnage < 650) && decide (d < art6_1SmallShipEnd)) ||
      (s.regularPassengerOrFerry && decide (d < art6_1RegularEnd)))

/-- Art. 6(2): Mediterranean island cabotage or cabotage with regard to the listed
    archipelagos and territories. -/
def art6_2Scope (s : Service) : Bool :=
  (s.kind == .island && s.mediterranean) || s.listedArchipelago

/-- Art. 6(2): the service is temporarily exempted on date `d`. -/
def art6_2Exempt (s : Service) (d : Date) : Bool := art6_2Scope s && decide (d < art6_2End)

/-- Art. 6(3): the extension for Greece (regular passenger and ferry services, vessels under
    650 gt). -/
def art6_3Exempt (s : Service) (d : Date) : Bool :=
  s.hostState == .greece && art6_2Scope s &&
    (s.regularPassengerOrFerry || decide (s.grossTonnage < 650)) && decide (d < art6_3End)

/-- Art. 6(1) to (3): the service is exempted from the Regulation on date `d`. -/
def exempted (s : Service) (d : Date) : Bool :=
  art6_1Exempt s d || art6_2Exempt s d || art6_3Exempt s d

/-- Art. 6(5): the service is reserved to Croatian ships and companies on date `d`. -/
def art6_5Reserved (s : Service) (d : Date) : Bool :=
  s.cruise && s.betweenCroatianPorts && decide (s.grossTonnage < 650) && decide (d ≤ art6_5End)

/-- Art. 6(5): ship registered in and flying the flag of Croatia, operated by a Croatian
    company. -/
def croatianOperator (o : Shipowner) (sh : Ship) : Bool :=
  sh.flag == some .croatia && o.croatianCompany

/-- Art. 6(6): the Commission may decide on the Croatian cruise safeguard on date `d`. -/
def art6_6Available (d : Date) : Bool := decide (d ≤ art6_5End)

/-- Arts. 1, 5 and 6: the shipowner may provide service `s` with ship `sh` on date `d`;
    `excluded` says whether a safeguard measure of Art. 5 excludes the area. -/
def mayProvide (o : Shipowner) (sh : Ship) (s : Service) (d : Date) (excluded : Bool := false) :
    Bool :=
  beneficiary o sh d && !exempted s d && (!art6_5Reserved s d || croatianOperator o sh) &&
    !excluded

/-- Art. 6: every derogation has expired from 1 January 2017: the freedom then depends only on
    Art. 1 and on safeguard measures. -/
theorem art6_spent (o : Shipowner) (sh : Ship) (s : Service) (d : Date)
    (hd : art6SpentFrom.toDays ≤ d.toDays) :
    mayProvide o sh s d = beneficiary o sh d ∧ mayContinue
      { concluded := ⟨2013, 1, 1⟩, expiry := ⟨2030, 1, 1⟩, compliant := false, croatian := true }
      d = false ∧ art6_6Available d = false := by
  have c1 : art6_1CruiseEnd.toDays ≤ art6SpentFrom.toDays := by decide
  have c2 : art6_1StrategicEnd.toDays ≤ art6SpentFrom.toDays := by decide
  have c3 : art6_1SmallShipEnd.toDays ≤ art6SpentFrom.toDays := by decide
  have c4 : art6_1RegularEnd.toDays ≤ art6SpentFrom.toDays := by decide
  have c5 : art6_2End.toDays ≤ art6SpentFrom.toDays := by decide
  have c6 : art6_3End.toDays ≤ art6SpentFrom.toDays := by decide
  have c7 : art6_5End.toDays < art6SpentFrom.toDays := by decide
  have c8 : art6_4End.toDays < art6SpentFrom.toDays := by decide
  have n1 : ¬ d < art6_1CruiseEnd := by show ¬ d.toDays < _; omega
  have n2 : ¬ d < art6_1StrategicEnd := by show ¬ d.toDays < _; omega
  have n3 : ¬ d < art6_1SmallShipEnd := by show ¬ d.toDays < _; omega
  have n4 : ¬ d < art6_1RegularEnd := by show ¬ d.toDays < _; omega
  have n5 : ¬ d < art6_2End := by show ¬ d.toDays < _; omega
  have n6 : ¬ d < art6_3End := by show ¬ d.toDays < _; omega
  have n7 : ¬ d ≤ art6_5End := by show ¬ d.toDays ≤ _; omega
  have n8 : ¬ d ≤ art6_4End := by show ¬ d.toDays ≤ _; omega
  refine ⟨?_, ?_, ?_⟩
  · simp [mayProvide, exempted, art6_1Exempt, art6_2Exempt, art6_3Exempt, art6_5Reserved,
      n1, n2, n3, n4, n5, n6, n7]
  · simp [mayContinue, n8]
  · simp [art6_6Available, n7]

/-! ## Arts. 7 to 9: Treaty standstill, temporary pursuit, consultation -/

/-- Art. 7 with Art. 62 of the EEC Treaty: a new restriction on cabotage services introduced on
    or after the entry into force breaches the standstill (Assumption 12). -/
def standstillBreached (newRestriction : Bool) (introduced : Date) : Bool :=
  newRestriction && decide (entryIntoForce ≤ introduced)

/-- Art. 8: the host State imposes on the provider only conditions it imposes on its own
    nationals (conditions as codes; Assumption 11). -/
def art8Compliant (onProvider onNationals : List Nat) : Bool :=
  onProvider.all (· ∈ onNationals)

/-- Art. 8: imposing exactly the conditions applied to nationals is always compliant. -/
theorem art8_same_conditions (cs : List Nat) : art8Compliant cs cs = true := by
  simp [art8Compliant]

/-- Art. 9: a national implementing measure was adopted after consulting the Commission and
    notified to it. -/
def art9Compliant (consultedBefore informedAfter : Bool) : Bool := consultedBefore && informedAfter

/-! ## Art. 10: reports -/

/-- Art. 10: successive reports are two years apart. -/
theorem reports_two_years (k : Nat) : (reportDueBefore (k + 1)).year = (reportDueBefore k).year + 2 := by
  simp [reportDueBefore]; omega

/-! ## Non-vacuity -/

/-- Art. 2(2)(b), example: a Greek shipping company. -/
def greekCompany : Shipowner :=
  { naturalPerson := false, establishedInMemberState := true, principalPlaceInMemberState := true,
    effectiveControlInMemberState := true }

/-- Art. 1(1), example: a Greek-flag ferry meeting the Greek cabotage conditions. -/
def greekFerry : Ship := { flag := some .greece, compliesFlagStateConditions := true }

/-- Arts. 2(1)(c) and 6(3), example: a regular ferry service to a Greek island. -/
def greekIslandRoute : Service :=
  { kind := .island, grossTonnage := 5000, regularPassengerOrFerry := true, hostState := .greece,
    mediterranean := true }

/-- Arts. 1, 2(2) and 6, non-vacuity: the Greek company may serve the Greek island route on
    11 December 2026, and could not have done so in 2003 under Art. 6(3). -/
theorem witness :
    mayProvide greekCompany greekFerry greekIslandRoute ⟨2026, 12, 11⟩ = true ∧
      mayProvide greekCompany greekFerry greekIslandRoute ⟨2003, 6, 1⟩ = false := by
  decide

end EuLaw.Transport.MaritimeCabotage
