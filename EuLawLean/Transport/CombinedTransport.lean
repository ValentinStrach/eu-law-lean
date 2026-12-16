import EuLawLean.Time.Calendar
import EuLawLean.Transport.RoadHaulage
import EuLawLean.Transport.RoadCharging

/-!
# Directive 92/106/EEC: combined transport of goods between Member States

Source: Council Directive 92/106/EEC of 7 December 1992 on the establishment of common rules for
certain types of combined transport of goods between Member States, OJ L 368, 17.12.1992, p. 38,
ELI <http://data.europa.eu/eli/dir/1992/106/oj>, CELEX 31992L0106.

Version used: the consolidated text 01992L0106-20130701, retrieved from CELLAR on
11 December 2026. It includes the 1994 and 2003 Acts of Accession, Council Directive 2006/103/EC
(Bulgaria and Romania, Art. 6(3)) and Council Directive 2013/22/EU (Croatia, Art. 6(3)). CELLAR
records no amending act after Directive 2013/22/EU, so this is the text in force.
Pending proposals were not checked against their text; none is modelled.

Case law (operative parts read on CELLAR in this run):
* Judgment of 14 September 2023, C-246/22, *BW v Bundesamt für Güterverkehr*: Art. 1 covers the road transport of empty
  containers between a container terminal and a point where the goods are loaded or unloaded;
  it benefits from the liberalised scheme for road legs of Art. 4 and is exempt from the cabotage
  rules of Regulation (EC) No 1072/2009 (`RoadJourney.emptyContainerPositioning`).
* Judgment of 10 May 2001, C-444/99, *Commission v Italy*: keeping a system of authorisations
  and quotas for combined transport, even after converting special into general authorisations,
  infringes Art. 2; paragraph 10: no transitional period for gradual liberalisation is allowed
  (`art2Breach`, `art2_transition_irrelevant`).

## Checked figures and rules

* Art. 1, first subparagraph: the Directive applies without prejudice to Regulation (EEC)
  No 881/92 (now Regulation (EC) No 1072/2009, C-246/22, paragraph 32).
* Art. 1, second subparagraph: transport of goods between Member States; lorry, trailer,
  semi-trailer (with or without tractor unit), swap body or container of 20 feet or more; road on
  the initial or final leg; rail, inland waterway or maritime services on the other leg, which
  must exceed 100 km as the crow flies; road leg between the point of loading (unloading) and the
  nearest suitable rail loading (unloading) station, or within a radius not exceeding 150 km as
  the crow flies from the inland waterway port or seaport of loading or unloading.
* Art. 2: liberalisation from all quota systems and systems of authorisation by 1 July 1993.
* Art. 3: for hire or reward, a transport document meeting Art. 6 of Regulation No 11, naming
  the rail stations or ports of loading and unloading of the non-road leg, recorded before the
  operation and stamped by the rail or port authorities once that leg is completed.
* Art. 4: every haulier established in a Member State meeting the conditions of access to the
  occupation and to the market for transport of goods between Member States may carry out initial
  and/or final road legs, with or without crossing a frontier.
* Art. 5(1): Commission report every two years, first by 1 July 1995.
* Art. 6(1): reduction or reimbursement of the listed vehicle taxes, by a standard amount or in
  proportion to the rail journeys, granted by the State of registration on the basis of rail
  journeys in that State, optionally also outside it. Art. 6(2): optional exemption of vehicles
  used exclusively for feeder or final delivery road legs, if taxed separately. Art. 6(3): the
  list of taxes (two for Spain, Italy and Portugal, one for each other State listed; the list
  still names the United Kingdom).
* Art. 7: own-account trailer hauled on a final section by a hire-or-reward tractor: no Art. 3
  document, but another document evidencing the non-road journey.
* Art. 8: road legs exempt from compulsory tariff regulations.
* Art. 9: own-account road legs with the other undertaking's trailer or semi-trailer, using a
  tractor owned, bought on deferred terms or hired (Directive 84/647/EEC) and own employees.
* Art. 10(1): transposition by 1 July 1993.

## Units

Distances are whole kilometres as the crow flies (`Nat`), amounts in euro cents.

## Assumptions

1. Art. 1: "where this section exceeds 100 km as the crow flies" is read as applying to the
   non-road leg whatever its mode (`Reading.allModes`, used by `Operation.qualifies`). The
   German transposition quoted in C-246/22 attaches the 100 km to the maritime section only;
   that reading is `Reading.seaOnly`, and `seaOnly_differs` shows that the two differ for a short
   rail leg. The theorem that 100 km or less never qualifies holds only under the first reading.
2. Art. 1: "of 20 feet or more" qualifies the container only; lorries, trailers, semi-trailers
   and swap bodies qualify whatever their length.
3. Art. 1: one operation has one non-road mode; the first indent (nearest suitable rail station)
   governs road legs of a rail operation and the second indent (150 km radius from the port)
   governs road legs of an inland waterway or maritime operation. Whether a station is the
   "nearest suitable" one is a factual input.
4. Art. 1: the 150 km radius is the straight-line distance between the port and the point where
   the goods are loaded or unloaded; the road route itself may be longer. Distances are given
   in whole kilometres and must not be rounded across a threshold.
5. Art. 1: "between Member States" means that the goods are loaded and unloaded in different
   Member States; at least one road leg (initial or final) is present.
6. C-246/22: the empty-container journey is part of the operation only for a container unit and
   when made in immediate connection with the transport of the goods; the ruling does not apply
   the distance limits of Art. 1 to that journey, so none is applied to it.
7. Art. 4 and Regulation (EC) No 1072/2009: a road journey forming part of a qualifying
   operation is not cabotage. Where the host Member State applies Art. 10(7) of that Regulation
   (as modelled in `EuLaw.Transport.RoadHaulage`), the national limits apply only if they are a
   valid Art. 10(7) rule (`Limits.validCombinedTransport`); an invalid rule is not opposable.
   For a dated series, supply the public holidays of each relevant Member State to
   `roadJourneyLawfulForEpisode`. Its default calendar accounts for weekends only.
8. Art. 3: the Directive requires no document for own-account transport outside Art. 7; the stamp
   is required once the non-road leg has been completed. Art. 7: the exemption does not forbid
   carrying a compliant Art. 3 document, which then also evidences the non-road journey.
9. Art. 5(1): later reports are due on 1 July of every second year after 1995.
10. Art. 6(1): the proportional method is a national amount per rail kilometre; the relief never
    exceeds the tax due.
11. Art. 9, second paragraph, refers to "Directive 86/647/EEC"; it is read as Directive
    84/647/EEC, named in the first paragraph.
-/

namespace EuLaw.Transport.CombinedTransport

open EuLaw.Time
open EuLaw.Institutions (MemberState)
open EuLaw.Transport.RoadHaulage (Limits PriorCabotage Episode)

/-! ## Art. 1: definition of combined transport -/

/-- Art. 1, second subparagraph: the road vehicle or intermodal unit carried. -/
inductive LoadUnit where
  /-- A lorry. -/
  | lorry
  /-- A trailer, with or without tractor unit. -/
  | trailer (withTractor : Bool)
  /-- A semi-trailer, with or without tractor unit. -/
  | semiTrailer (withTractor : Bool)
  /-- A swap body. -/
  | swapBody
  /-- A container of the given length in feet. -/
  | container (lengthFeet : Nat)
  deriving DecidableEq, Repr

/-- Art. 1, second subparagraph: containers qualify from 20 feet (Assumption 2). -/
def LoadUnit.eligible : LoadUnit → Bool
  | .container ft => decide (20 ≤ ft)
  | _ => true

/-- Art. 1 and C-246/22: the unit is a container. -/
def LoadUnit.isContainer : LoadUnit → Bool
  | .container _ => true
  | _ => false

/-- Art. 1, second subparagraph: the mode of the non-road leg. -/
inductive Mode where
  /-- Rail. -/
  | rail
  /-- Inland waterway. -/
  | inlandWaterway
  /-- Maritime services. -/
  | sea
  deriving DecidableEq, Repr

/-- Art. 1, second subparagraph: the non-road section must exceed 100 km as the crow flies. -/
def minNonRoadKm : Nat := 100

/-- Art. 1, second indent: radius of 150 km as the crow flies from the port. -/
def maxPortRadiusKm : Nat := 150

/-- Art. 1, second subparagraph: an initial or final road leg. -/
structure RoadLeg where
  /-- Art. 1, first indent: the leg runs between the point of loading (unloading) and the
      nearest suitable rail loading (unloading) station (Assumption 3). -/
  nearestSuitableRailStation : Bool
  /-- Art. 1, second indent: distance in km as the crow flies between the inland waterway port
      or seaport and the point of loading or unloading (Assumption 4). -/
  radiusFromPortKm : Nat
  deriving DecidableEq, Repr

/-- Art. 1, first and second indents: the road leg meets the limit of its mode. -/
def RoadLeg.withinLimit (m : Mode) (r : RoadLeg) : Bool :=
  match m with
  | .rail => r.nearestSuitableRailStation
  | .inlandWaterway => decide (r.radiusFromPortKm ≤ maxPortRadiusKm)
  | .sea => decide (r.radiusFromPortKm ≤ maxPortRadiusKm)

/-- Art. 1: an optional road leg meets the limit if present. -/
def legOk (m : Mode) : Option RoadLeg → Bool
  | none => true
  | some r => r.withinLimit m

/-- Art. 1, second subparagraph: the two readings of the 100 km condition (Assumption 1). -/
inductive Reading where
  /-- The 100 km applies to rail, inland waterway and maritime legs (adopted). -/
  | allModes
  /-- The 100 km applies to the maritime section only. -/
  | seaOnly
  deriving DecidableEq, Repr

/-- Art. 1, second subparagraph: whether the 100 km condition applies to the mode. -/
def Reading.needsMinimum : Reading → Mode → Bool
  | .allModes, _ => true
  | .seaOnly, m => m == .sea

/-- Art. 1, second subparagraph: the non-road section is long enough. -/
def nonRoadLongEnough (r : Reading) (m : Mode) (km : Nat) : Bool :=
  !(r.needsMinimum m) || decide (minNonRoadKm < km)

/-- Art. 1, second subparagraph: a transport operation of goods. -/
structure Operation where
  /-- The vehicle or unit carried. -/
  unit : LoadUnit
  /-- Member State where the goods are loaded. -/
  loadingState : MemberState
  /-- Member State where the goods are unloaded. -/
  unloadingState : MemberState
  /-- Mode of the non-road leg. -/
  mode : Mode
  /-- Length in km as the crow flies of the non-road leg. -/
  nonRoadKm : Nat
  /-- The initial road leg, if any. -/
  initialRoad : Option RoadLeg
  /-- The final road leg, if any. -/
  finalRoad : Option RoadLeg
  deriving DecidableEq, Repr

/-- Art. 1, second subparagraph: every condition except the length of the non-road leg
    (Assumptions 2, 3 and 5). -/
def Operation.baseConditions (op : Operation) : Bool :=
  op.unit.eligible && decide (op.loadingState ≠ op.unloadingState) &&
    (op.initialRoad.isSome || op.finalRoad.isSome) &&
    legOk op.mode op.initialRoad && legOk op.mode op.finalRoad

/-- Art. 1, second subparagraph: combined transport under a reading of the 100 km condition. -/
def Operation.qualifiesUnder (r : Reading) (op : Operation) : Bool :=
  op.baseConditions && nonRoadLongEnough r op.mode op.nonRoadKm

/-- Art. 1, second subparagraph: combined transport (Assumption 1). -/
def Operation.qualifies (op : Operation) : Bool := op.qualifiesUnder .allModes

/-- Helper for Art. 1: the length condition is monotone in the length of the non-road leg. -/
theorem nonRoadLongEnough_mono (r : Reading) (m : Mode) {a b : Nat} (hab : a ≤ b)
    (h : nonRoadLongEnough r m a = true) : nonRoadLongEnough r m b = true := by
  simp only [nonRoadLongEnough, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with h | h
  · exact Or.inl h
  · exact Or.inr (by omega)

/-- Art. 1: a longer non-road leg never loses eligibility, under either reading. -/
theorem qualifiesUnder_mono_nonRoad (r : Reading) (op : Operation) {k : Nat}
    (hk : op.nonRoadKm ≤ k) (h : op.qualifiesUnder r = true) :
    ({ op with nonRoadKm := k } : Operation).qualifiesUnder r = true := by
  simp only [Operation.qualifiesUnder, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, nonRoadLongEnough_mono r op.mode hk h.2⟩

/-- Art. 1: a longer non-road leg never loses eligibility. -/
theorem qualifies_mono_nonRoad (op : Operation) {k : Nat} (hk : op.nonRoadKm ≤ k)
    (h : op.qualifies = true) : ({ op with nonRoadKm := k } : Operation).qualifies = true :=
  qualifiesUnder_mono_nonRoad .allModes op hk h

/-- Art. 1: a non-road leg of 100 km or less never qualifies (Assumption 1). -/
theorem not_qualifies_of_le_100 (op : Operation) (h : op.nonRoadKm ≤ 100) :
    op.qualifies = false := by
  have h' : ¬ (100 < op.nonRoadKm) := by omega
  simp [Operation.qualifies, Operation.qualifiesUnder, nonRoadLongEnough, Reading.needsMinimum,
    minNonRoadKm, h']

/-- Art. 1: a qualifying operation has a non-road leg of more than 100 km. -/
theorem nonRoad_gt_100_of_qualifies (op : Operation) (h : op.qualifies = true) :
    100 < op.nonRoadKm := by
  apply Classical.byContradiction
  intro hn
  have := not_qualifies_of_le_100 op (by omega)
  rw [this] at h
  exact Bool.false_ne_true h

/-- Art. 1, second indent: a road leg of an inland waterway or maritime operation is within the
    limit exactly when the radius is at most 150 km. -/
theorem withinLimit_port_iff (m : Mode) (hm : m ≠ .rail) (r : RoadLeg) :
    r.withinLimit m = true ↔ r.radiusFromPortKm ≤ 150 := by
  cases m with
  | rail => exact absurd rfl hm
  | inlandWaterway => exact ⟨of_decide_eq_true, decide_eq_true⟩
  | sea => exact ⟨of_decide_eq_true, decide_eq_true⟩

/-- Art. 1, second indent: a shorter radius from the port never loses eligibility of the leg. -/
theorem withinLimit_port_antitone (m : Mode) {r s : RoadLeg}
    (hs : s.nearestSuitableRailStation = r.nearestSuitableRailStation)
    (hrs : s.radiusFromPortKm ≤ r.radiusFromPortKm) (h : r.withinLimit m = true) :
    s.withinLimit m = true := by
  cases m with
  | rail => simp only [RoadLeg.withinLimit] at h ⊢; rw [hs]; exact h
  | inlandWaterway =>
    simp only [RoadLeg.withinLimit, decide_eq_true_eq] at h ⊢; omega
  | sea =>
    simp only [RoadLeg.withinLimit, decide_eq_true_eq] at h ⊢; omega

/-- Art. 1, first indent: for a rail operation the distance from any port is irrelevant; only
    the nearest suitable station counts. -/
theorem withinLimit_rail (r : RoadLeg) : r.withinLimit .rail = r.nearestSuitableRailStation :=
  rfl

/-- Art. 1: domestic transport (loading and unloading in the same Member State) never
    qualifies. -/
theorem not_qualifies_domestic (r : Reading) (op : Operation)
    (h : op.loadingState = op.unloadingState) : op.qualifiesUnder r = false := by
  simp [Operation.qualifiesUnder, Operation.baseConditions, h]

/-- Art. 1: a container shorter than 20 feet never qualifies. -/
theorem not_qualifies_short_container (r : Reading) (op : Operation) (ft : Nat)
    (hu : op.unit = .container ft) (hft : ft < 20) : op.qualifiesUnder r = false := by
  have : ¬ (20 ≤ ft) := by omega
  simp [Operation.qualifiesUnder, Operation.baseConditions, LoadUnit.eligible, hu, this]

/-- Art. 1: a hypothetical rail shuttle of 80 km from France to Germany. -/
def shortRail : Operation :=
  { unit := .semiTrailer false, loadingState := .france, unloadingState := .germany,
    mode := .rail, nonRoadKm := 80,
    initialRoad := some ⟨true, 0⟩, finalRoad := some ⟨true, 0⟩ }

/-- Art. 1 (Assumption 1): the readings differ: a rail leg of 80 km qualifies only if the 100 km
    is read as limited to maritime sections. -/
theorem seaOnly_differs :
    shortRail.qualifiesUnder .seaOnly = true ∧ shortRail.qualifies = false := by decide

/-- Art. 1: a rail operation with a long initial road leg to the nearest suitable station. -/
def longFeederRail : Operation :=
  { unit := .container 40, loadingState := .poland, unloadingState := .italy,
    mode := .rail, nonRoadKm := 900,
    initialRoad := some ⟨true, 300⟩, finalRoad := none }

/-- Art. 1, first indent (non-vacuity): no kilometre cap applies to a road leg ending at the
    nearest suitable rail station. -/
theorem longFeederRail_qualifies : longFeederRail.qualifies = true := by decide

/-- Art. 1, second indent (counterexample): the same road leg would fail for a sea operation,
    since 300 km exceeds the 150 km radius. -/
theorem longFeeder_sea_fails :
    ({ longFeederRail with mode := .sea } : Operation).qualifies = false := by decide

/-! ## C-246/22: road journeys forming part of the operation -/

/-- Art. 1 and C-246/22: a road journey of a haulier in connection with an operation. -/
inductive RoadJourney where
  /-- The laden initial or final road leg. -/
  | ladenLeg
  /-- C-246/22: transport of the empty container between a container terminal and the point
      of loading or unloading; `immediate` if made in immediate connection with the transport of
      the goods. -/
  | emptyContainerPositioning (immediate : Bool)
  /-- Any other road journey. -/
  | unrelated
  deriving DecidableEq, Repr

/-- Art. 1 and C-246/22: the road journey forms part of the combined transport operation
    (Assumption 6). -/
def partOfCombinedTransport (op : Operation) : RoadJourney → Bool
  | .ladenLeg => op.qualifies
  | .emptyContainerPositioning i => op.qualifies && op.unit.isContainer && i
  | .unrelated => false

/-- C-246/22: an empty-container journey in immediate connection with a qualifying container
    operation is part of the combined transport. -/
theorem emptyContainer_part (op : Operation) (hq : op.qualifies = true)
    (hc : op.unit.isContainer = true) :
    partOfCombinedTransport op (.emptyContainerPositioning true) = true := by
  simp [partOfCombinedTransport, hq, hc]

/-- Art. 1: no road journey is part of an operation that does not qualify. -/
theorem part_implies_qualifies (op : Operation) (j : RoadJourney)
    (h : partOfCombinedTransport op j = true) : op.qualifies = true := by
  cases j with
  | ladenLeg => exact h
  | emptyContainerPositioning i =>
    simp only [partOfCombinedTransport, Bool.and_eq_true] at h; exact h.1.1
  | unrelated => simp [partOfCombinedTransport] at h

/-! ## Art. 2: liberalisation -/

/-- Art. 2 and Art. 10(1): date of liberalisation and of transposition, 1 July 1993. -/
def liberalisationDate : Date := ⟨1993, 7, 1⟩

/-- Art. 2: a national system applied to an operation. -/
structure NationalSystem where
  /-- A quota system. -/
  quota : Bool
  /-- A system of authorisation, special or general (C-444/99). -/
  authorisation : Bool
  /-- End of a national transitional period for gradual liberalisation, if any. -/
  transitionalPeriodEnd : Option Date
  deriving DecidableEq, Repr

/-- Art. 2 and C-444/99: applying a quota or authorisation system to a qualifying operation
    on or after 1 July 1993 breaches Art. 2. -/
def art2Breach (op : Operation) (d : Date) (s : NationalSystem) : Bool :=
  op.qualifies && decide (liberalisationDate ≤ d) && (s.quota || s.authorisation)

/-- C-444/99, paragraph 10: a national transitional period does not prevent the breach. -/
theorem art2_transition_irrelevant (op : Operation) (d : Date) (s : NationalSystem)
    (t : Option Date) :
    art2Breach op d { s with transitionalPeriodEnd := t } = art2Breach op d s := rfl

/-- Art. 2: no breach for operations that are not combined transport within Art. 1. -/
theorem art2_needs_qualifies (op : Operation) (d : Date) (s : NationalSystem)
    (h : op.qualifies = false) : art2Breach op d s = false := by
  simp [art2Breach, h]

/-! ## Arts. 3 and 7: documentary evidence -/

/-- Art. 3: whether the operation is carried out for hire or reward or for own account. -/
inductive Account where
  /-- For hire or reward. -/
  | hireOrReward
  /-- For own account. -/
  | ownAccount
  deriving DecidableEq, Repr

/-- Art. 3: the transport document. -/
structure TransportDocument where
  /-- Fulfils at least the requirements of Art. 6 of Council Regulation No 11. -/
  meetsReg11Art6 : Bool
  /-- Specifies the rail stations, or inland waterway or sea ports, of loading and unloading of
      the non-road leg. -/
  namesTerminals : Bool
  /-- These details were recorded before the transport operation. -/
  recordedBefore : Bool
  /-- Confirmed by the stamp of the rail or port authorities. -/
  stamped : Bool
  deriving DecidableEq, Repr

/-- Art. 3: the document complies, given whether the non-road leg has been completed
    (Assumption 8). -/
def TransportDocument.compliant (doc : TransportDocument) (nonRoadCompleted : Bool) : Bool :=
  doc.meetsReg11Art6 && doc.namesTerminals && doc.recordedBefore &&
    (!nonRoadCompleted || doc.stamped)

/-- Arts. 3 and 7: the documentary situation of a road leg. -/
structure DocumentCase where
  /-- Art. 3: hire or reward, or own account. -/
  account : Account
  /-- Art. 7: an own-account undertaking's trailer or semi-trailer hauled on a final section by
      a tractor of a hire-or-reward undertaking. -/
  art7Situation : Bool
  /-- Art. 3: the non-road leg has been completed. -/
  nonRoadCompleted : Bool
  deriving DecidableEq, Repr

/-- Arts. 3 and 7: the documentary evidence carried is sufficient (Assumption 8);
    `otherEvidence` is the Art. 7 document evidencing the rail, inland waterway or sea journey;
    in the Art. 7 situation a compliant Art. 3 document also serves as that evidence. -/
def documentsOk (c : DocumentCase) (doc : Option TransportDocument) (otherEvidence : Bool) :
    Bool :=
  if c.art7Situation then
    otherEvidence || (match doc with | some d => d.compliant c.nonRoadCompleted | none => false)
  else
    match c.account, doc with
    | .hireOrReward, some d => d.compliant c.nonRoadCompleted
    | .hireOrReward, none => false
    | .ownAccount, _ => true

/-- Art. 7: in the Art. 7 situation the Art. 3 document is not required. -/
theorem art7_no_art3_document (c : DocumentCase) (h : c.art7Situation = true) :
    documentsOk c none true = true := by
  simp [documentsOk, h]

/-- Art. 7: but some document evidencing the non-road journey is required. -/
theorem art7_needs_evidence (c : DocumentCase) (h : c.art7Situation = true) :
    documentsOk c none false = false := by
  simp [documentsOk, h]

/-- Art. 3: before the non-road leg is completed the stamp is not yet required. -/
theorem stamp_not_yet_required (doc : TransportDocument) :
    doc.compliant false = (doc.meetsReg11Art6 && doc.namesTerminals && doc.recordedBefore) := by
  simp [TransportDocument.compliant]

/-! ## Art. 4: road legs, and the relation with cabotage -/

/-- Art. 4: a haulier. -/
structure Haulier where
  /-- Member State of establishment. -/
  establishedIn : MemberState
  /-- Meets the conditions of access to the occupation and to the market for transport of goods
      between Member States. -/
  meetsAccessConditions : Bool
  deriving DecidableEq, Repr

/-- Art. 4 and C-246/22: the haulier has the right to carry out the road journey, with or
    without crossing a frontier. -/
def art4Right (h : Haulier) (op : Operation) (j : RoadJourney) : Bool :=
  h.meetsAccessConditions && partOfCombinedTransport op j

/-- Art. 4, Art. 1 first subparagraph, C-246/22 and Art. 10(7) of Regulation (EC) No 1072/2009
    (Assumption 7): a road journey within a host Member State by a non-resident haulier is
    lawful. `nationalRule` is the host State's Art. 10(7) rule, if any, and `cabotageLawful l`
    states that the cabotage rules are met under limits `l` (for instance
    `RoadHaulage.lawful l prior e holidays`). -/
def roadJourneyLawful (h : Haulier) (op : Operation) (j : RoadJourney)
    (nationalRule : Option Limits) (cabotageLawful : Limits → Bool) : Bool :=
  if art4Right h op j then
    match nationalRule with
    | none => true
    | some l => !l.validCombinedTransport || cabotageLawful l
  else cabotageLawful RoadHaulage.standard

/-- Art. 4 and Regulation 1072/2009, Arts. 8 and 10(7): apply the competent State's
    public holidays when testing the underlying series of operations. The same calendar
    applies whether this journey is subject to the standard or national limits. -/
def roadJourneyLawfulForEpisode (h : Haulier) (op : Operation) (j : RoadJourney)
    (nationalRule : Option Limits) (prior : List PriorCabotage) (e : Episode)
    (holidays : RoadHaulage.Holidays := fun _ => []) : Bool :=
  roadJourneyLawful h op j nationalRule (fun l => RoadHaulage.lawful l prior e holidays)

/-- Art. 4 and C-246/22: without a national Art. 10(7) rule, a road journey forming part of a
    combined transport operation is outside the cabotage limits. -/
theorem art4_outside_cabotage (h : Haulier) (op : Operation) (j : RoadJourney)
    (hr : art4Right h op j = true) (c : Limits → Bool) :
    roadJourneyLawful h op j none c = true := by
  simp [roadJourneyLawful, hr]

/-- Art. 4 with `RoadHaulage.lawful_combinedTransport`: a series lawful under the standard
    cabotage limits stays lawful whatever valid national Art. 10(7) rule applies. -/
theorem lawful_of_standard (h : Haulier) (op : Operation) (j : RoadJourney)
    (rule : Option Limits) (prior : List PriorCabotage) (e : Episode)
    {holidays : RoadHaulage.Holidays}
    (hs : RoadHaulage.lawful RoadHaulage.standard prior e holidays = true) :
    roadJourneyLawfulForEpisode h op j rule prior e holidays = true := by
  unfold roadJourneyLawfulForEpisode roadJourneyLawful
  split
  · cases rule with
    | none => rfl
    | some l =>
      by_cases hv : l.validCombinedTransport = true
      · simp [RoadHaulage.lawful_combinedTransport hv prior e hs]
      · simp [hv]
  · exact hs

/-- Art. 4: a road journey outside combined transport is subject to the cabotage rules. -/
theorem outside_needs_cabotage (h : Haulier) (op : Operation) (j : RoadJourney)
    (hr : art4Right h op j = false) (rule : Option Limits) (c : Limits → Bool) :
    roadJourneyLawful h op j rule c = c RoadHaulage.standard := by
  simp [roadJourneyLawful, hr]

/-! ## Art. 5 and Art. 10: dates -/

/-- Art. 5(1): the n-th report (from 0) is due on 1 July 1995 + 2n (Assumption 9). -/
def reportDue (n : Nat) : Date := ⟨1995 + 2 * n, 7, 1⟩

/-- Art. 10(1): transposition deadline, 1 July 1993. -/
def transpositionDeadline : Date := ⟨1993, 7, 1⟩

/-- Arts. 2 and 10(1): liberalisation and transposition fall on the same day. -/
theorem transposition_eq_liberalisation : transpositionDeadline = liberalisationDate := rfl

/-! ## Art. 6: tax relief -/

/-- Art. 6(1): the method of reduction or reimbursement fixed by the Member State. -/
inductive ReliefMethod where
  /-- A standard amount, in cents. -/
  | standardAmount (cents : Nat)
  /-- In proportion to the rail journeys: cents per rail kilometre (Assumption 10). -/
  | perRailKm (centsPerKm : Nat)
  deriving DecidableEq, Repr

/-- Art. 6(1), second and third subparagraphs: rail kilometres taken into account by the State
    of registration; journeys outside it count only if that State so decides. -/
def railKmCounted (inRegistrationState outside : Nat) (countsOutside : Bool) : Nat :=
  inRegistrationState + if countsOutside then outside else 0

/-- Art. 6(1): the reduction or reimbursement of the listed taxes, capped at the tax due
    (Assumption 10). -/
def relief (taxDueCents : Nat) (m : ReliefMethod) (railKm : Nat) : Nat :=
  min taxDueCents
    (match m with
     | .standardAmount c => c
     | .perRailKm c => c * railKm)

/-- Art. 6(1): the relief never exceeds the tax due. -/
theorem relief_le_tax (t : Nat) (m : ReliefMethod) (k : Nat) : relief t m k ≤ t := by
  unfold relief; exact Nat.min_le_left _ _

/-- Art. 6(1): more rail kilometres never reduce the relief. -/
theorem relief_mono (t : Nat) (m : ReliefMethod) {a b : Nat} (hab : a ≤ b) :
    relief t m a ≤ relief t m b := by
  cases m with
  | standardAmount c => simp [relief]
  | perRailKm c =>
    simp only [relief]
    have : c * a ≤ c * b := Nat.mul_le_mul_left c hab
    omega

/-- Art. 6(1), second subparagraph: rail journeys in the State of registration always count. -/
theorem railKmCounted_ge (a b : Nat) (f : Bool) : a ≤ railKmCounted a b f := by
  unfold railKmCounted; omega

/-- Art. 6(1), third subparagraph: journeys outside the State of registration count only if
    that State so decides. -/
theorem railKmCounted_home_only (a b : Nat) : railKmCounted a b false = a := by
  simp [railKmCounted]

/-- Art. 6(2): a vehicle used exclusively for feeder or final delivery road legs of combined
    transport may be exempted from the listed taxes if it is taxed separately. -/
def feederExemptionAllowed (exclusivelyRoadLegs taxedSeparately : Bool) : Bool :=
  exclusivelyRoadLegs && taxedSeparately

/-- Art. 6(3): number of taxes listed for each Member State (two for Spain, Italy and Portugal;
    the list also still names the United Kingdom, which is not a `MemberState`). -/
def listedTaxCount : MemberState → Nat
  | .spain | .italy | .portugal => 2
  | _ => 1

/-- Art. 6(3): every Member State has at least one listed tax. -/
theorem listedTaxCount_pos (s : MemberState) : 1 ≤ listedTaxCount s := by
  cases s <;> decide

/-- Art. 6 with Art. 6(4) of Directive 1999/62/EC (modelled in `RoadCharging`): the Art. 6 relief
    is a ground for going below the Eurovignette minimum vehicle taxes. -/
theorem eurovignette_allows : RoadCharging.Art6Ground.allows .combinedTransport = true := rfl

/-! ## Art. 8: tariffs -/

/-- Art. 8: compulsory tariff regulations may apply to the road journey only if it is not part
    of a combined transport operation. -/
def compulsoryTariffsMayApply (op : Operation) (j : RoadJourney) : Bool :=
  !(partOfCombinedTransport op j)

/-- Art. 8: an initial or final road leg of a qualifying operation is exempt. -/
theorem art8_exempt (op : Operation) (h : op.qualifies = true) :
    compulsoryTariffsMayApply op .ladenLeg = false := by
  simp [compulsoryTariffsMayApply, partOfCombinedTransport, h]

/-! ## Art. 9: own-account road legs -/

/-- Art. 9: traction used by an undertaking on its road leg. -/
structure Traction where
  /-- The tractor is owned, bought on deferred terms or hired under Directive 84/647/EEC
      (Assumption 11). -/
  tractorOwnedBoughtOrHired : Bool
  /-- The tractor is driven by the undertaking's employees. -/
  drivenByOwnEmployees : Bool
  deriving DecidableEq, Repr

/-- Art. 9: the traction conditions are met. -/
def Traction.ok (t : Traction) : Bool := t.tractorOwnedBoughtOrHired && t.drivenByOwnEmployees

/-- Art. 9, first paragraph: where the dispatcher carries out the initial road leg for its own
    account, the recipient may carry out the final leg for its own account with its traction,
    even though the trailer or semi-trailer is registered or hired by the dispatcher. -/
def finalLegOwnAccount (dispatcherInitialOwnAccount : Bool) (recipient : Traction) : Bool :=
  dispatcherInitialOwnAccount && recipient.ok

/-- Art. 9, second paragraph: the dispatcher's initial leg with its traction and the recipient's
    trailer or semi-trailer is own-account carriage if the recipient carries out the final leg
    for its own account. -/
def initialLegOwnAccount (dispatcher : Traction) (recipientFinalOwnAccount : Bool) : Bool :=
  dispatcher.ok && recipientFinalOwnAccount

/-- Art. 9: both legs are own-account when both undertakings use their own traction and each
    leg's condition is met by the other. -/
theorem art9_symmetric (d r : Traction) (hd : d.ok = true) (hr : r.ok = true) :
    initialLegOwnAccount d (finalLegOwnAccount true r) = true ∧
      finalLegOwnAccount (initialLegOwnAccount d true) r = true := by
  simp [initialLegOwnAccount, finalLegOwnAccount, hd, hr]

/-- Art. 9: a hired driver defeats the own-account treatment of the final leg. -/
theorem art9_needs_employees (b : Bool) (t : Traction) (h : t.drivenByOwnEmployees = false) :
    finalLegOwnAccount b t = false := by
  simp [finalLegOwnAccount, Traction.ok, h]

/-! ## Report content, transposition details, repeal and addressees (Arts. 5(1) and (2), 10,
11 and 12), completing Arts. 1, 3 and 6 -/

/-- Art. 5(1): the three subjects of the biennial report to the Council. -/
def reportSubjects : List String :=
  ["economic development of combined transport", "application of Community law",
    "further promotion measures where necessary"]

/-- Art. 5(2): the statistics analysed: links used, vehicles, swap bodies and containers carried
    (a road train counting as one vehicle), tonnages and tonne-kilometres. -/
structure ReportStatistics where
  links : Nat
  vehicles : Nat
  swapBodies : Nat
  containers : Nat
  tonnes : Nat
  tonneKm : Nat
  deriving DecidableEq, Repr

/-- Art. 5(2): a road train (motor vehicle with trailer) counts as a single vehicle. -/
def vehicleCount (roadTrains singleVehicles : Nat) : Nat := roadTrains + singleVehicles

/-- Art. 5(2): three road trains and two lorries are five vehicles, not eight units. -/
theorem road_train_single : vehicleCount 3 2 = 5 := rfl

/-- Art. 5(1): the third report (n = 2) was due on 1 July 1999. -/
theorem third_report : reportDue 2 = ⟨1999, 7, 1⟩ := rfl

/-- Art. 3: the stations or ports are recorded before the operation; the stamp is affixed after
    the non-road part is completed: recording must not follow the start. -/
def recordingTimely (recorded operationStart : Date) : Bool := decide (recorded ≤ operationStart)

/-- Art. 3: recording after the start of the operation is late. -/
theorem late_recording : recordingTimely ⟨2026, 5, 2⟩ ⟨2026, 5, 1⟩ = false := by decide

/-- Art. 10(1): national measures refer to the Directive (in the text or on publication);
    Art. 10(2): the main national provisions are communicated to the Commission. -/
def transpositionFormOk (referenceMade mainProvisionsCommunicated : Bool) : Bool :=
  referenceMade && mainProvisionsCommunicated

/-- Art. 11(1) and (2): Directive 75/130/EEC is repealed, references to it read as references
    to this Directive (correlation table, Annex Part B), without prejudice to its deadlines. -/
def referenceTarget (cited : String) : String :=
  if cited == "Directive 75/130/EEC" then "Directive 92/106/EEC" else cited

/-- Art. 11(2): a reference to the repealed Directive now points here. -/
theorem old_reference_redirected :
    referenceTarget "Directive 75/130/EEC" = "Directive 92/106/EEC" := rfl

/-- Art. 12: the Directive is addressed to the Member States. -/
def addressees : String := "the Member States"

end EuLaw.Transport.CombinedTransport
