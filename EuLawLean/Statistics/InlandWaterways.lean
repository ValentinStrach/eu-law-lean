import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Statistics.EuropeanStatistics

/-!
# Regulation (EU) 2018/974 on statistics of goods transport by inland waterways

Art. 1: common rules for European inland waterways statistics. Source: OJ L 179,
16 July 2018, pp. 14-29, <https://eur-lex.europa.eu/eli/reg/2018/974/oj>.
The original codification (CELEX 32018R0974) is in force. No later consolidated
version or amending act was found on 12 December 2026. Annex VII lists amendments
to the repealed predecessor. See also COM(2026) 241 final, section 3, on the
unused delegation, and COM(2026) 107 final on mandatory and voluntary returns.
The latter describes planned voluntary passenger data collection. No passenger
reporting duty is inferred from those plans.

The unit of analysis is a reporting Member State and one year's goods movements
on its territory, for transmission to Eurostat (Art. 2(1)). The table selection
models the specific duties in Art. 2(2) and (3). An empty list means no tables
mandated by those paragraphs. States can supply additional data voluntarily.
Volumes are exact whole tonnes. Do not round individual consignments to use
this model. Zero international and transit volumes mean no such goods transport.
Empty vessel movements belong to the separate, optional traffic statistics.
The annual volume is supplied for the applicable reporting regime. The model
does not infer when the State first learns that the threshold has been crossed.

Annex fields and observation periods are modelled, without a file format, full
code dictionaries or data validation for each cell. The model covers selected
procedural duties and dates, leaving implementing arrangements, financing and
most of the procedure for exercising delegated powers outside its scope.
-/

namespace EuLaw.Statistics.InlandWaterways

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Art. 13: the twentieth day after publication. This is a fixed commencement
date, even when it falls on a non-working day. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2018, 7, 16⟩ (some .twentiethDay)

/-- Art. 2(4)(a)-(f): deadweight in tonnes and actual uses. The public-use flag
requires a port administration or public authority and exclusively non-commercial
use. Mixed use for bunkering and other work does not by itself exclude a vessel. -/
structure Vessel where
  deadweight : Nat
  forGoods : Bool := true
  mainlyPassengers : Bool := false
  ferry : Bool := false
  publicNonCommercialOnly : Bool := false
  bunkeringOrStorageOnly : Bool := false
  deriving Repr

/-- Art. 2(4)(a)-(f): screen the vessel, independently of the load on this trip. -/
def Vessel.inScope (v : Vessel) : Bool :=
  v.deadweight ≥ 50 && !v.mainlyPassengers && !v.ferry &&
    !v.publicNonCommercialOnly && !v.bunkeringOrStorageOnly && v.forGoods

/-- Art. 3(e)-(g), Annex I, Table I1: the disjoint transport codes 1, 2 and 3.
International here means international *except transit*. -/
inductive Transport where
  | national | international | transit
  deriving DecidableEq, BEq, Repr

/-- Art. 3(c), (e)-(g): for a leg on the reporting territory, classify by
whether each port is in that territory. Registration determines nationality,
which does not enter this test. Two foreign ports can be in the same country. -/
def transport (loadedHere unloadedHere : Bool) : Transport :=
  match loadedHere, unloadedHere with
  | true, true => .national
  | false, false => .transit
  | _, _ => .international

/-- Art. 3(e)-(g): split at each local transshipment. The intermediate ports
are in the reporting territory. A transfer ends one leg and begins the next
(Eurostat, Glossary for transport statistics, 6th ed., C.V-38 and C.V-39). -/
def legs (loadedHere unloadedHere : Bool) : Nat → List Transport
  | 0 => [transport loadedHere unloadedHere]
  | n + 1 => transport loadedHere true :: legs true unloadedHere n

/-- Art. 3(g): a foreign-to-foreign crossing counts as transit exactly when
there is no transshipment in the reporting State. -/
theorem transit_iff (a b : Bool) (n : Nat) :
    .transit ∈ legs a b n ↔ a = false ∧ b = false ∧ n = 0 := by
  induction n generalizing a with
  | zero => cases a <;> cases b <;> simp [legs, transport]
  | succ n ih => cases a <;> simp [legs, transport, ih]

/-- Art. 2(1), (4) and Art. 3(a), (b), (d): a goods movement. The waterway
test requires at least part of the movement on a non-sea watercourse suitable
primarily for inland navigation. The craft test takes the design and usual
navigation area in Art. 3(b) as assessed facts. -/
structure Movement where
  vessel : Vessel
  tonnes : Nat
  onTerritory : Bool
  usesNavigableInlandWaterway : Bool
  inlandWaterwayVessel : Bool
  loadedHere : Bool
  unloadedHere : Bool
  localTransshipments : Nat := 0
  deriving Repr

/-- Art. 2(1), (4) and Art. 3(d)-(g): only eligible legs enter this State's
totals. The cargo and all eligibility facts are assumed unchanged across legs.
If they differ, supply the individual legs separately. -/
def Movement.counted (m : Movement) : List Transport :=
  if m.onTerritory && m.usesNavigableInlandWaterway && m.inlandWaterwayVessel &&
      m.vessel.inScope then
    legs m.loadedHere m.unloadedHere m.localTransshipments
  else []

/-- Art. 2(2) and (3): annual goods tonnes by mutually exclusive category. -/
structure Volume where
  national : Nat
  international : Nat
  transit : Nat
  deriving DecidableEq, BEq, Repr

/-- Art. 2(2), Art. 3(e)-(g): count the cargo once per eligible leg. -/
def Volume.add (v : Volume) (tonnes : Nat) : Transport → Volume
  | .national => { v with national := v.national + tonnes }
  | .international => { v with international := v.international + tonnes }
  | .transit => { v with transit := v.transit + tonnes }

/-- Art. 2(1)-(4): accumulate the eligible goods movements for one year. -/
def annualVolume : List Movement → Volume
  | [] => ⟨0, 0, 0⟩
  | m :: ms => m.counted.foldl (fun v t => v.add m.tonnes t) (annualVolume ms)

/-- Art. 2(4): no load on an excluded vessel can change the annual figures. -/
theorem excluded_ignored (m : Movement) (ms : List Movement) (h : m.vessel.inScope = false) :
    annualVolume (m :: ms) = annualVolume ms := by
  simp [annualVolume, Movement.counted, h]

/-- Art. 2(2): the threshold is tested on combined volume, including transit. -/
def Volume.total (v : Volume) : Nat := v.national + v.international + v.transit

/-- Art. 2(2) and (3): the current threshold in tonnes, strictly exceeded in
both paragraphs. Art. 2(5) authorises an increase in paragraph 2 only. -/
def threshold : Nat := 1_000_000

/-- Art. 4(1) and (2), Annexes I-V: table identifiers, including optional II2. -/
inductive Table where
  | i1 | ii1 | ii2 | iii1 | iv1 | iv2 | v1
  deriving DecidableEq, BEq, Repr

/-- Art. 4(1), Annexes I-IV: the mandatory tables. Annex II expressly makes
Table II2 (vessel traffic, including empty movements under Art. 3(h)) optional. -/
def ordinary : List Table := [.i1, .ii1, .iii1, .iv1, .iv2]

/-- Art. 2(2) and (3), Art. 4(1) and (2): minimum table types, before
expanding quarterly observations. The derogation replaces the ordinary set. -/
def Volume.required (v : Volume) : List Table :=
  if v.total > threshold then
    if v.international = 0 ∧ v.transit = 0 then [.v1] else ordinary
  else []

/-- Art. 2(2) and (3): no set is triggered at or below the common threshold. -/
theorem no_tables_iff (v : Volume) : v.required = [] ↔ v.total ≤ threshold := by
  unfold Volume.required
  split
  · split <;> simp [ordinary] <;> omega
  · exact iff_of_true rfl (Nat.le_of_not_gt (by assumption))

/-- Art. 2(3): the reduced return is equivalent to the national volume test
and the absence of both other categories, even when the total test is used. -/
theorem reduced_iff (v : Volume) :
    v.required = [.v1] ↔ v.national > threshold ∧ v.international = 0 ∧ v.transit = 0 := by
  unfold Volume.required Volume.total
  split
  · split <;> simp [ordinary] <;> omega
  · simp
    omega

/-- Art. 2(2) and (3): positive international or transit volume excludes V1
but the combined volume must still pass the threshold. -/
theorem ordinary_iff (v : Volume) :
    v.required = ordinary ↔ v.total > threshold ∧ (0 < v.international ∨ 0 < v.transit) := by
  unfold Volume.required
  split
  · split <;> simp [ordinary] <;> omega
  · simp [ordinary]
    omega

/-- Art. 2(2) and (3): any positive transit volume switches an otherwise
qualifying national-only return to the ordinary tables. -/
theorem adding_transit (v : Volume) (h : v.required = [.v1]) (n : Nat) (hn : 0 < n) :
    ({ v with transit := n } : Volume).required = ordinary := by
  obtain ⟨h₁, _, _⟩ := (reduced_iff v).mp h
  apply (ordinary_iff _).mpr
  exact ⟨by simp only [Volume.total]; omega, Or.inr hn⟩

/-- Art. 4(1) and (2), Annex II: no volume makes vessel traffic compulsory. -/
theorem traffic_optional (v : Volume) : .ii2 ∉ v.required := by
  unfold Volume.required
  split
  · split <;> simp [ordinary]
  · simp

/-- Art. 4(1) and (2): completeness by table type only, allowing extra data.
For individual annual and quarterly returns use `Volume.returns` below. -/
def Volume.complete (v : Volume) (sent : List Table) : Bool :=
  v.required.all (fun t => sent.contains t)

/-! ## Contents and transmission of the returns -/

/-- Art. 4(1)-(3), Annexes I-V: dimensions beyond the common reporting country,
year and transport type. Loading and unloading refer to countries or regions. -/
inductive Dimension where
  | loading | unloading | goodsNST | packaging | vesselType | nationality
  | containerSize | loadingStatus | quarter
  deriving DecidableEq, BEq, Repr

/-- Art. 4(1) and (2): each table's additional breakdowns. Nationality in II1,
IV1 and IV2 is the country of registration under Art. 3(c). -/
def Table.dimensions : Table → List Dimension
  | .i1 => [.loading, .unloading, .goodsNST, .packaging]
  | .ii1 => [.loading, .unloading, .vesselType, .nationality]
  | .ii2 => []
  | .iii1 => [.loading, .unloading, .containerSize, .loadingStatus, .goodsNST]
  | .iv1 => [.quarter, .nationality]
  | .iv2 => [.quarter, .nationality, .loadingStatus]
  | .v1 => [.goodsNST]

/-- Art. 4(1) and (2), Annexes I-V: reported quantities, with separate
movements and distances by load status in the optional traffic table. -/
inductive Measure where
  | tonnes | tonneKm | teu | teuKm
  | loadedMovements | emptyMovements | loadedVesselKm | emptyVesselKm
  deriving DecidableEq, BEq, Repr

/-- Art. 4(1) and (2): container tables add twenty-foot equivalents (TEU)
and TEU-kilometres to tonnes and tonne-kilometres. -/
def Table.measures : Table → List Measure
  | .ii2 => [.loadedMovements, .emptyMovements, .loadedVesselKm, .emptyVesselKm]
  | .iii1 | .iv2 => [.tonnes, .tonneKm, .teu, .teuKm]
  | _ => [.tonnes, .tonneKm]

/-- Art. 4(3), Annex VI: numeric part of an NST 2007 division code (01 to 20). -/
def validNST (n : Nat) : Bool := 1 ≤ n && n ≤ 20

/-- Art. 4(1)-(3): exactly the three goods-type tables require an NST division. -/
theorem nst_tables (t : Table) :
    .goodsNST ∈ t.dimensions ↔ t = .i1 ∨ t = .iii1 ∨ t = .v1 := by
  cases t <;> simp [Table.dimensions]

/-- Art. 4(1) and (2), Annexes I-V: observation periods are calendar years
and quarters (codes 41-44 in Annex IV). -/
inductive Observation where
  | year (y : Nat) | q1 (y : Nat) | q2 (y : Nat) | q3 (y : Nat) | q4 (y : Nat)
  deriving DecidableEq, BEq, Repr

/-- Art. 4(1) and (2): only IV1 and IV2 use quarterly periods. Derive the
frequency from the presence of the quarter field. -/
def Table.appliesTo (t : Table) (p : Observation) : Bool :=
  match p with
  | .year _ => !t.dimensions.contains .quarter
  | _ => t.dimensions.contains .quarter

/-- Art. 4(1) and (2): all mandatory (table, observation) pairs in year y,
given the applicable annual volumes. -/
def Volume.returns (v : Volume) (y : Nat) : List (Table × Observation) :=
  v.required.flatMap fun t =>
    let periods : List Observation := [.year y, .q1 y, .q2 y, .q3 y, .q4 y]
    (periods.filter t.appliesTo).map fun p => (t, p)

/-- Art. 4(1): three annual observations and two tables for each of four
quarters, excluding the optional traffic return. -/
theorem ordinary_count (v : Volume) (y : Nat) (h : v.required = ordinary) :
    (v.returns y).length = 11 := by
  unfold Volume.returns
  rw [h]
  rfl

/-- Art. 4(2): the reduced programme has just one annual return. -/
theorem reduced_returns (v : Volume) (y : Nat) (h : v.required = [.v1]) :
    v.returns y = [(.v1, .year y)] := by
  unfold Volume.returns
  rw [h]
  rfl

/-- Art. 6(1): the end of the observation, not the end of the collection
exercise, determines the starting event. -/
def Observation.lastDay : Observation → Date
  | .year y | .q4 y => ⟨y, 12, 31⟩
  | .q1 y => ⟨y, 3, 31⟩
  | .q2 y => ⟨y, 6, 30⟩
  | .q3 y => ⟨y, 9, 30⟩

/-- Art. 6(1): five calendar months after the period ends. Apply Art. 3 of
Regulation 1182/71, with public holidays at the place of performance as input. -/
def Observation.deadline (p : Observation) (hol : List Date) : Date :=
  periodEndDate hol p.lastDay (.months 5)

/-- Art. 6(1): given a valid submission date for a completed period, test
promptness and the outer limit. `Submission.covers` checks date consistency. -/
def Observation.timely (p : Observation) (hol : List Date) (sent : Date)
    (asSoonAsPossible : Bool) : Bool :=
  asSoonAsPossible && sent ≤ p.deadline hol

/-- Art. 6(1): the outer time limit always expires on a working day. -/
theorem deadline_working (p : Observation) (hol : List Date) :
    isWorkingDay hol (p.deadline hol).toDays = true := by
  rw [Observation.deadline, periodEndDate, Date.toDays_ofDays]
  exact periodEnd_isWorking _ _ _

/-- Art. 6(1): even a prompt transmission cannot cure a missed outer limit. -/
theorem late (p : Observation) (hol : List Date) (sent : Date) (prompt : Bool)
    (h : p.deadline hol < sent) : p.timely hol sent prompt = false := by
  have hn : ¬sent ≤ p.deadline hol := Nat.not_le.mpr h
  simp [Observation.timely, hn]

/-- Art. 6(1): the annual and final quarterly results have the same outer
limit despite belonging to distinct tables. -/
theorem annual_q4 (y : Nat) (hol : List Date) :
    (Observation.year y).deadline hol = (Observation.q4 y).deadline hol := rfl

/-- Art. 2(1) and Art. 6(1): a return sent to Eurostat, with promptness
assessed separately for each observation. -/
structure Submission where
  table : Table
  period : Observation
  sent : Date
  prompt : Bool
  deriving Repr

/-- Art. 4(1) and (2), Art. 6(1): match a specific obligation to a timely
return. As a consistency check, a return for a completed observation cannot
predate the final day. This is not a statutory waiting period. -/
def Submission.covers (s : Submission) (hol : List Date) (duty : Table × Observation) : Bool :=
  (s.table, s.period) == duty && s.sent.Valid && s.period.lastDay ≤ s.sent &&
    s.period.timely hol s.sent s.prompt

/-- Art. 2(2) and (3), Art. 4(1) and (2), Art. 6(1): check the entire year's
schedule. An extra submission neither replaces a missing quarter nor spoils
an otherwise complete schedule. Contents and quality are separate checks. -/
def Volume.scheduleMet (v : Volume) (y : Nat) (hol : List Date) (sent : List Submission) : Bool :=
  (v.returns y).all fun duty => sent.any fun s => s.covers hol duty

/-- Art. 2(3), Art. 4(2) and Art. 6(1): under the derogation a timely V1
for this year suffices, irrespective of any other returns. -/
theorem reduced_schedule (v : Volume) (h : v.required = [.v1]) (y : Nat)
    (hol : List Date) (sent : List Submission) :
    v.scheduleMet y hol sent = sent.any (fun s => s.covers hol (.v1, .year y)) := by
  simp [Volume.scheduleMet, reduced_returns v y h]

/-! ## Quality, reports and procedure -/

/-- Art. 5(1)-(3): the historical passenger statistics pilot milestones.
The Commission had to launch the studies. Reporting States participated
voluntarily. There is no passenger table in the goods programme. -/
inductive Pilot where
  | methodology | launch | report
  deriving DecidableEq, Repr

/-- Art. 5(1)-(3): fixed dates for the Commission, including cross-border
services. A possible subsequent proposal has no fixed deadline here. -/
def Pilot.due : Pilot → Date
  | .methodology => ⟨2018, 12, 8⟩
  | .launch => ⟨2019, 12, 8⟩
  | .report => ⟨2020, 12, 8⟩

/-- Art. 7, first paragraph: a matching annual or quarterly frequency is a
sufficient reading of "similar". This gives a benchmark, not a publication
deadline or a necessary condition on all dissemination arrangements. -/
def Table.disseminationsPerYear (t : Table) : Nat :=
  if t.dimensions.contains .quarter then 4 else 1

open EuLaw.Statistics.EuropeanStatistics

/-- Art. 8(2)-(4): measures by the State, assessment by Eurostat and a report
to Eurostat containing the requested information and data. A criterion being
applied is distinct from a particular score on it. -/
structure QualityReview where
  necessaryMeasuresTaken : Bool
  eurostatAssessed : Bool
  reportWithRequestedData : Bool
  applied : List QualityCriterion
  deriving Repr

/-- Art. 8(2)-(4): include every quality criterion of Art. 12(1) of
Regulation 223/2009. In particular accessibility and clarity are both tested. -/
def QualityReview.complete (q : QualityReview) : Bool :=
  q.necessaryMeasuresTaken && q.eurostatAssessed && q.reportWithRequestedData &&
    QualityCriterion.all.all (fun c => q.applied.contains c)

/-- Art. 8(4): omitting any one applicable criterion defeats completeness. -/
theorem all_criteria (q : QualityReview) (h : q.complete = true) (c : QualityCriterion) :
    c ∈ q.applied := by
  simp only [QualityReview.complete, Bool.and_eq_true, List.all_eq_true] at h
  exact List.contains_iff_mem.mp (h.2 c (QualityCriterion.mem_all c))

/-- Art. 9, first paragraph: implementation and outlook report to Parliament
and Council after consulting the European Statistical System Committee.
Index zero denotes the first report. The due dates are fixed calendar dates. -/
def reportDue (index : Nat) : Date := ⟨2020 + 5 * index, 12, 31⟩

/-- Art. 9: Commission report on implementation and future developments.
The information to be considered concerns potential improvements and user needs.
Benefits are those for the Union, States, data providers and users. -/
structure ImplementationReport where
  committeeConsultedFirst : Bool
  relevantStateInputConsidered : Bool
  benefitsAgainstCosts : Bool
  dataQualityAndMethods : Bool
  toParliament : Date
  toCouncil : Date

/-- Art. 9, both paragraphs: check consultation, content and both submissions. -/
def ImplementationReport.compliant (r : ImplementationReport) (index : Nat) : Bool :=
  r.committeeConsultedFirst && r.relevantStateInputConsidered &&
    r.benefitsAgainstCosts && r.dataQualityAndMethods &&
    r.toParliament.Valid && r.toCouncil.Valid &&
    r.toParliament ≤ reportDue index && r.toCouncil ≤ reportDue index

/-- Art. 2(5), Art. 3, second paragraph, and Art. 4(4): three possible
subjects for delegated amendments. Each justification concerns its own subject. -/
inductive Change where
  | thresholdIncrease (newTonnes : Nat) (economicAndTechnicalTrends : Bool)
  | definitions (internationalDefinitions : Bool)
  | annexes (internationalOrUnionCodingChange : Bool)
  deriving Repr

/-- Art. 2(5), Art. 3 and Art. 4(4): test the scope of delegation, not actual
adoption. A threshold amendment targets Art. 2(2) alone. The justification
input includes a cost-effectiveness analysis where appropriate, considering
respondents' burden and production costs. -/
def Change.withinPower (change : Change) (justified significantAdditionalBurden : Bool) : Bool :=
  justified && !significantAdditionalBurden &&
    match change with
    | .thresholdIncrease n trends => n > threshold && trends
    | .definitions international => international
    | .annexes coding => coding

/-- Art. 2(5): even a justified measure without significant additional burden
cannot use this delegated power to lower the threshold or keep it unchanged. -/
theorem only_increase (n : Nat) (trends justified burden : Bool)
    (h : (Change.thresholdIncrease n trends).withinPower justified burden = true) :
    threshold < n := by
  simp [Change.withinPower] at h
  exact h.2.1

/-- Art. 10(6): objection window following simultaneous notification. Either
institution can extend the two months once, by two more months. Early clearance
by both institutions is separate from this outer limit. -/
def objectionDeadline (hol : List Date) (notified : Date)
    (parliamentExtends councilExtends : Bool) : Date :=
  periodEndDate hol notified (.months (if parliamentExtends || councilExtends then 4 else 2))

open EuLaw.Institutions

/-- Art. 6(2), Art. 7, second paragraph, Art. 8(1) and (5): the Commission's
implementing acts cover interchange standards, dissemination, methodology
and quality criteria, and arrangements for comparable quality reports. -/
inductive ImplementingMeasure where
  | transmission | dissemination | qualityRequirements | qualityReports
  deriving DecidableEq, Repr

/-- Art. 11(1) and (2): for each such draft the European Statistical System
Committee uses the examination procedure of Art. 5 of Regulation 182/2011.
Assume all Member States participate. There is no special no-opinion bar. -/
def ImplementingMeasure.outcome (_draft : ImplementingMeasure) (votes : Ballot) :
    Comitology.Outcome :=
  Comitology.examinationOutcome { subject := .other } votes

/-- Art. 12 and Art. 13: the codification replaces Regulation 1365/2006
from entry into force. References then follow Annex VIII. -/
def replaces1365 (onDate : Date) : Bool := inForce ≤ onDate

end EuLaw.Statistics.InlandWaterways
