import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2009/42/EC on statistical returns in respect of carriage of goods and passengers by sea

Recast, OJ L 141, 6.6.2009, p. 29 (CELEX 32009L0042).
<https://eur-lex.europa.eu/eli/dir/2009/42/oj>
Consolidation 02009L0042-20120101, checked on 12 December 2026:
<https://eur-lex.europa.eu/eli/dir/2009/42/2012-01-01/eng>.
This includes Decision 2010/216/EU, Regulation (EU) No 1090/2010 and Delegated Decision
2012/186/EU. For the transmission frequencies use the headings of the replacement Annex VIII
in OJ L 101, 11.4.2012, pp. 11-14, <https://eur-lex.europa.eu/eli/dec_del/2012/186/oj/eng/pdf>.
The current schedule is modelled from reference year 2012. The historical first transmission
(Art. 7(3), first quarter of 1997) predates this schedule.

Assumptions and scope:
* One Member State and one reporting port at a time. List membership under Art. 4(1) is an
  input, after grouping any component ports under their statistical port (Delegated Decision
  (EU) 2018/1007, <https://eur-lex.europa.eu/eli/dec_del/2018/1007/oj>). The caller supplies
  annual movements for selection, independently of the breakdown of passenger data in D1.
* Apply the strict annual tests in Art. 4(2) directly. Informal concessions for very small
  ports and guidance on smoothing traffic over several years are outside the statutory model.
  See Eurostat, Reference Manual on Maritime Transport Statistics, July 2026, Part I §§3.1 and 4.16,
  Part II §1,
  <https://ec.europa.eu/eurostat/documents/d/transport/reference-manual-maritime-july-2026>.
* The model checks the schedule and selected data fields. It takes the remaining Annex I-VIII
  coding and accuracy checks as inputs. It does not implement the port directory, individual
  code lists, the safeguards of Regulation (EC) No 223/2009, technical transmission protocols,
  dissemination, committee procedure, or the full procedure for delegated acts.
-/

namespace EuLaw.Statistics.MaritimeTransport

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Collection and measurement -/

/-- Art. 1 and Art. 2(c). Facilities for merchant ships, in the reporting State. -/
structure Port where
  inTerritory : Bool
  mooring : Bool
  loadingOrUnloading : Bool
  embarkingOrDisembarking : Bool

/-- Art. 1 and Art. 2(c). Either kind of handling facility suffices alongside mooring. -/
def Port.inScope (p : Port) : Bool :=
  p.inTerritory && p.mooring && (p.loadingOrUnloading || p.embarkingOrDisembarking)

/-- Art. 2(b), second subparagraph. Use `other` only if no listed exclusion applies. -/
inductive VesselKind where
  | fishCatching | fishProcessing | drillingOrExploration | tug | pusher
  | researchOrSurvey | dredger | naval | other
  deriving DecidableEq, Repr

/-- Art. 2(b), Art. 3(1), Annex I.2(g). Restricted waters comprise inland waters and waters
within or closely adjacent to sheltered waters or areas subject to port regulations. GT
measures the vessel's size. Solely non-commercial use is an independent exclusion. -/
structure Vessel where
  kind : VesselKind
  onlyRestrictedWaters : Bool
  solelyNonCommercial : Bool
  grossTonnage : Nat

/-- Art. 2(b) and Art. 3(1). The State can choose to omit vessels below 100 GT. -/
def Vessel.included (v : Vessel) (omitSmall : Bool) : Bool :=
  v.kind == .other && !v.onlyRestrictedWaters && !v.solelyNonCommercial &&
    (!omitSmall || decide (100 ≤ v.grossTonnage))

/-- Art. 3(1). The option cannot change the treatment of a vessel at or above 100 GT. -/
theorem smallOption_irrelevant (v : Vessel) (h : 100 ≤ v.grossTonnage) :
    v.included true = v.included false := by
  simp [Vessel.included, h]

/-- Art. 2(a). The last two classes are supplies to a vessel, even on a sea voyage. -/
inductive Goods where
  | ordinary | toOffshoreInstallation | reclaimedFromSeabedAndLandedInPort
  | bunkers | shipsStores
  deriving DecidableEq, Repr

/-- Art. 2(a) and Annex I.2(e). Record separate non-overlapping weights in kilograms
so that fractions of a tonne are retained until after the selection test. -/
structure Consignment where
  goods : Goods
  contentsKg : Nat
  packagingKg : Nat
  containerOrRoRoTareKg : Nat

/-- Art. 2(a)(i), (ii) and Annex I.2(e). Apply the two express inclusions, and exclude all
container and Ro-Ro tare. Bunkers and stores do not disqualify other cargo on the same call. -/
def Consignment.countedKg (c : Consignment) (atSea : Bool) : Nat :=
  match c.goods with
  | .bunkers | .shipsStores => 0
  | .ordinary => if atSea then c.contentsKg + c.packagingKg else 0
  | .toOffshoreInstallation | .reclaimedFromSeabedAndLandedInPort =>
    c.contentsKg + c.packagingKg

/-- Art. 1, Art. 2(a) and Art. 3(1). A call at the port under consideration. The voyage may
be only partly at sea. Count movements, so that one person's arrival and departure can both
contribute. Passenger classification for the annual threshold is an input. -/
structure Call where
  vessel : Vessel
  atLeastPartlyAtSea : Bool
  consignments : List Consignment
  passengerMovements : Nat

/-- Art. 4(1)-(3). Annual totals at a reporting port. `listed` denotes membership of the
Commission list for this State. Unlisted places have no separate Annex VIII schedule here. -/
structure PortYear where
  listed : Bool
  grossKg : Nat
  movements : Nat
  deriving DecidableEq, Repr

/-- Arts. 1 to 4, Annex I.2(e). Aggregate one year's calls at a port. Art. 1 collection
scope is independent of whether the port is separately listed under Art. 4(1). -/
def portYear (p : Port) (listed omitSmall : Bool) (calls : List Call) : PortYear :=
  let eligible := calls.filter fun c => p.inScope && c.vessel.included omitSmall
  let kg := eligible.map fun c =>
    (c.consignments.map fun lot => lot.countedKg c.atLeastPartlyAtSea).sum
  let movements := eligible.map fun c => if c.atLeastPartlyAtSea then c.passengerMovements else 0
  ⟨p.inScope && listed, kg.sum, movements.sum⟩

/-- Art. 1 and Art. 2(b). An excluded vessel contributes neither freight nor passengers. -/
theorem excluded_call (p : Port) (listed omitSmall : Bool) (c : Call) (cs : List Call)
    (h : c.vessel.included omitSmall = false) :
    portYear p listed omitSmall (c :: cs) = portYear p listed omitSmall cs := by
  simp [portYear, h]

/-! ## Separate domain tests and the Annex VIII schedule -/

/-- Art. 4(2). More than one million tonnes, measured exactly in kg. -/
def PortYear.goods (p : PortYear) : Bool := p.listed && decide (1_000_000 * 1000 < p.grossKg)

/-- Art. 4(2). More than 200 000 passenger movements in the year. -/
def PortYear.passengers (p : PortYear) : Bool := p.listed && decide (200_000 < p.movements)

/-- Art. 4(2). A port can be selected in either domain or both. -/
def PortYear.selected (p : PortYear) : Bool := p.goods || p.passengers

/-- Art. 4(2)-(3). A listed port remains summary-only precisely up to both bounds. -/
theorem summaryOnly_iff (p : PortYear) (h : p.listed = true) :
    p.selected = false ↔ p.grossKg ≤ 1_000_000_000 ∧ p.movements ≤ 200_000 := by
  simp [PortYear.selected, PortYear.goods, PortYear.passengers, h]

/-- Art. 3(2), Art. 7(2), Annex VIII. The ten data sets in the current structure. -/
inductive DataSet where
  | A1 | A2 | A3 | B1 | C1 | C2 | D1 | E1 | F1 | F2
  deriving DecidableEq, Repr

/-- Art. 7(2), Annex VIII, in table order. -/
def DataSet.all : List DataSet := [.A1, .A2, .A3, .B1, .C1, .C2, .D1, .E1, .F1, .F2]

/-- Art. 7(2). Filtering this list cannot miss a data set. -/
theorem DataSet.mem_all (d : DataSet) : d ∈ DataSet.all := by
  cases d <;> decide

/-- Art. 4(2)-(3), Annex VIII. Outside the schedule imposes no duty and does not
prohibit a State from supplying further data on its own initiative. -/
inductive Duty where
  | mandatory | voluntary | outsideSchedule
  deriving DecidableEq, Repr

/-- Art. 4(2)-(3), Art. 7(2), Annex VIII, summary and detailed statistics and legal status.
A3 covers both domains even for selected ports. F1 and F2 follow selection in either domain. -/
def duty (p : PortYear) : DataSet → Duty
  | .A3 => if p.listed then .mandatory else .outsideSchedule
  | .A1 | .A2 | .B1 | .C1 | .E1 => if p.goods then .mandatory else .outsideSchedule
  | .C2 => if p.goods then .voluntary else .outsideSchedule
  | .D1 => if p.passengers then .mandatory else .outsideSchedule
  | .F1 => if p.selected then .voluntary else .outsideSchedule
  | .F2 => if p.selected then .mandatory else .outsideSchedule

/-- Art. 4(2)-(3). Selection never displaces the annual summary. -/
theorem summary_iff (p : PortYear) : duty p .A3 = .mandatory ↔ p.listed = true := by
  simp [duty]

/-- Art. 4(2), Annex VIII. The compulsory vessel return is triggered exactly by a
compulsory detailed goods return or a compulsory detailed passenger return. -/
theorem vesselReturn_iff (p : PortYear) :
    duty p .F2 = .mandatory ↔ duty p .A1 = .mandatory ∨ duty p .D1 = .mandatory := by
  cases hg : p.goods <;> simp [duty, PortYear.selected, hg]

/-- Art. 4(2), Annex VIII. A1 and D1 are both compulsory precisely when both strict
thresholds are exceeded at a listed port. -/
theorem bothDetails_iff (p : PortYear) :
    duty p .A1 = .mandatory ∧ duty p .D1 = .mandatory ↔
      p.listed = true ∧ 1_000_000_000 < p.grossKg ∧ 200_000 < p.movements := by
  simp [duty, PortYear.goods, PortYear.passengers, and_assoc, and_left_comm, and_comm]

/-- Art. 4(2)-(3), Annex VIII. For a fixed listing, increasing either or both traffic
figures preserves every mandatory data set. -/
theorem mandatory_mono {p q : PortYear} (listed : p.listed = q.listed)
    (kg : p.grossKg ≤ q.grossKg) (pax : p.movements ≤ q.movements) (d : DataSet)
    (h : duty p d = .mandatory) : duty q d = .mandatory := by
  cases d <;> simp [duty, PortYear.selected, PortYear.goods, PortYear.passengers, listed] at h ⊢
  all_goals grind

/-! ## Contents and transmission periods -/

/-- Art. 3(2), Art. 7(2), Annex VIII. The F tables count vessel arrivals only. -/
def DataSet.inwardsOnly : DataSet → Bool
  | .F1 | .F2 => true
  | _ => false

/-- Art. 3(2), Annex I.1(a) and Annex VIII, A3 and D1. A cruise excursion is a
visit to a port attraction while retaining a cabin (Annex I.2(h)-(j)). -/
inductive PassengerCount where
  | nonCruise | cruiseStartOrEnd | cruiseExcursion
  deriving DecidableEq, Repr

/-- Art. 7(2), Annex VIII. Status of each passenger field within an applicable return.
The excursion count is optional and appears only on the inward side of A3. -/
def passengerField (d : DataSet) (inward : Bool) (field : PassengerCount) : Duty :=
  match d, field with
  | .A3, .nonCruise | .A3, .cruiseStartOrEnd | .D1, .nonCruise => .mandatory
  | .A3, .cruiseExcursion => if inward then .voluntary else .outsideSchedule
  | _, _ => .outsideSchedule

/-- Art. 3(2), Art. 7(2)-(3), Annex VIII. D1, F1 and F2 carry reference quarters 1 to 4
within an annual transmission. A3, B1, C2 and E1 use quarter code 0. -/
def DataSet.quarterlyBreakdown : DataSet → Bool
  | .A1 | .A2 | .C1 | .D1 | .F1 | .F2 => true
  | _ => false

/-- Art. 7(2)-(3), Annex VIII as replaced by Decision 2012/186/EU. Use the transmission
periodicity printed above each table, independently of its reference-quarter field. -/
def DataSet.sentQuarterly : DataSet → Bool
  | .A1 | .A2 | .C1 => true
  | _ => false

/-- Art. 7(3), Annex VIII. Exactly three annual returns have a quarterly breakdown. -/
theorem annualWithQuarters_iff (d : DataSet) :
    d.sentQuarterly = false ∧ d.quarterlyBreakdown = true ↔ d = .D1 ∨ d = .F1 ∨ d = .F2 := by
  cases d <;> decide

/-- Art. 7(3). Calendar reporting periods. The whole year and Q4 end on the same day. -/
inductive PeriodEnd where
  | q1 | q2 | q3 | q4 | year
  deriving DecidableEq, Repr

/-- Art. 7(3). End of the observation period for a given reference year. -/
def PeriodEnd.date (y : Nat) : PeriodEnd → Date
  | .q1 => ⟨y, 3, 31⟩
  | .q2 => ⟨y, 6, 30⟩
  | .q3 => ⟨y, 9, 30⟩
  | .q4 | .year => ⟨y, 12, 31⟩

/-- Art. 7(3). Five months after a quarter or eight after a year. -/
def PeriodEnd.months (r : PeriodEnd) : Nat := if r == .year then 8 else 5

/-- Art. 7(3). Inclusive last day for transmission, applying Regulation 1182/71 Art. 3
to the end of the observation period, with holidays for the place of performance. -/
def deadline (hol : List Date) (y : Nat) (r : PeriodEnd) : Nat :=
  periodEnd hol (r.date y) (.months r.months)

/-- Art. 7(3), Regulation 1182/71 Art. 3(4). The adjusted deadline is a working day. -/
theorem deadline_working (hol : List Date) (y : Nat) (r : PeriodEnd) :
    isWorkingDay hol (deadline hol y r) = true :=
  periodEnd_isWorking hol _ _

/-- Art. 4(2)-(3), Art. 7(2)-(3) and Annex VIII. Minimum returns for one period. -/
def required (p : PortYear) (r : PeriodEnd) : List DataSet :=
  DataSet.all.filter fun d => duty p d == .mandatory && d.sentQuarterly == (r != .year)

/-- Art. 4(2), Art. 7(2)-(3). Quarterly transmissions depend solely on the goods test,
even if the port has very high passenger traffic. -/
theorem quarterly_iff_goods (p : PortYear) (r : PeriodEnd) (h : r ≠ .year) :
    required p r = if p.goods then [.A1, .A2, .C1] else [] := by
  cases hg : p.goods <;>
    simp [required, DataSet.all, duty, DataSet.sentQuarterly, h, hg]

/-- Art. 4(2)-(3), Art. 7(2)-(3). The F2 vessel return and A3 summary are both required
annually for every selected port, regardless of which domain qualified it. -/
theorem selected_annual (p : PortYear) (h : p.selected = true) :
    .A3 ∈ required p .year ∧ .F2 ∈ required p .year := by
  have listed : p.listed = true := by
    cases hl : p.listed <;> simp_all [PortYear.selected, PortYear.goods, PortYear.passengers]
  simp [required, DataSet.mem_all, duty, DataSet.sentQuarterly, listed, h]

/-- Art. 7(1)-(3). A result transmitted to Eurostat for a fixed port and observation
period. `withheldConfidential` indicates omission on grounds of national confidentiality. -/
structure Transmission where
  dataSet : DataSet
  sent : Date
  annexStructure : Bool
  withheldConfidential : Bool

/-- Art. 7(1)-(3). Every mandatory result must reach Eurostat in the specified structure,
including any confidential data. At day precision allow a completed return on the last
observation day. Ignore premature filings and voluntary extras when checking the minimum. -/
def minimumMet (p : PortYear) (hol : List Date) (y : Nat) (r : PeriodEnd)
    (sent : List Transmission) : Bool :=
  (required p r).all fun d =>
    sent.any fun t => t.dataSet == d && t.annexStructure && !t.withheldConfidential &&
      decide (t.sent.Valid ∧ r.date y ≤ t.sent) && decide (t.sent.toDays ≤ deadline hol y r)

/-- Art. 7(1)-(3). Sending only late returns or returns with confidential data withheld
cannot fulfil even a listed port's minimum annual obligation. -/
theorem annual_needs_timely_summary (p : PortYear) (h : p.listed = true)
    (hol : List Date) (y : Nat) (sent : List Transmission)
    (ok : minimumMet p hol y .year sent = true) :
    ∃ t ∈ sent, t.dataSet = .A3 ∧ t.withheldConfidential = false ∧
      PeriodEnd.year.date y ≤ t.sent ∧ t.sent.toDays ≤ deadline hol y .year := by
  have ha : DataSet.A3 ∈ required p .year := by
    simp [required, DataSet.mem_all, duty, DataSet.sentQuarterly, h]
  obtain ⟨t, ht, good⟩ := List.any_eq_true.mp (List.all_eq_true.mp ok .A3 ha)
  simp only [Bool.and_eq_true, beq_iff_eq, Bool.not_eq_true', decide_eq_true_eq] at good
  exact ⟨t, ht, good.1.1.1.1, good.1.1.2, good.1.2.2, good.2⟩

/-! ## Methods, reporting and institutional deadlines -/

/-- Art. 3(3), Art. 5 first paragraph and Art. 6. The prescribed accuracy standard is an
input. Use existing sources where possible and limit the burden on respondents. The State
must process the collected data to produce comparable results at the required precision. -/
structure Processing where
  canUseSources : Bool
  usedSources : Bool
  burdenLimited : Bool
  collectionPrecise : Bool
  processed : Bool
  comparable : Bool
  resultsPrecise : Bool

/-- Art. 3(3), Art. 5 first paragraph and Art. 6. The feasibility qualification applies
to the use of available sources. It does not lower the accuracy standard. -/
def Processing.complies (s : Processing) : Bool :=
  (!s.canUseSources || s.usedSources) && s.burdenLimited && s.collectionPrecise &&
    s.processed && s.comparable && s.resultsPrecise

/-- Art. 8. Eurostat must receive the relevant compilation methods in every case and the
details of any substantial changes in collection methods. Art. 7(3) fixes no deadline for
this separate report. -/
def methodsReportOK (methodsProvided substantialChange changeDetailsProvided : Bool) : Bool :=
  methodsProvided && (!substantialChange || changeDetailsProvided)

/-- Art. 8. Without change details, the report suffices exactly when the methods were
provided and there was no substantial change. -/
theorem report_without_details (methods change : Bool) :
    methodsReportOK methods change false = true ↔ methods = true ∧ change = false := by
  simp [methodsReportOK]

/-- Art. 3(4). Either a substantial cost increase for Member States or a substantial
increase in respondent burden precludes using this adaptation power. -/
def adaptationWithinLimits (substantialCost substantialBurden : Bool) : Bool :=
  !substantialCost && !substantialBurden

/-- Art. 10a(1). Start of the zero-based five-year term, assuming no revocation.
Use calendar anniversaries of the grant on 29 December 2010. -/
def termStart (n : Nat) : Date := ⟨2010 + 5 * n, 12, 29⟩

/-- Art. 10a(1). Latest reporting milestone taken six months before the next anniversary
of renewal (54 months from term start). A backward limit gets no forward working-day
extension under Regulation 1182/71 Art. 3(4), second subparagraph. -/
def delegationReportBy (n : Nat) : Date := (termStart n).addMonths 54

/-- Art. 10b(1), (3). For a specific power, use the effective dates of any revocations by
Parliament or Council. Existing acts in force are outside this test for new exercises. -/
def delegationActive (onDate : Date) (revocations : List Date) : Bool :=
  decide (termStart 0 ≤ onDate) && !revocations.any (fun d => decide (d ≤ onDate))

/-- Art. 10c(1). Either institution can extend the objection period once, by two months.
Time runs from simultaneous notification under Art. 10a(2). -/
def objectionEnd (hol : List Date) (notification : Date) (epExtends councilExtends : Bool) : Nat :=
  periodEnd hol notification (.months (if epExtends || councilExtends then 4 else 2))

/-- Art. 10c(2)-(3). Check the objection condition for publication and entry into force.
Use the position of each institution within the applicable objection period. Before expiry
both must expressly waive objection. Publication and the act's own commencement date remain
separate requirements. -/
inductive Position where
  | silent | waived | objected
  deriving DecidableEq, Repr

/-- Art. 10c(2)-(3). A timely objection by either institution blocks entry into force. -/
def clearsObjections (onDate : Date) (lastDay : Nat) (ep council : Position) : Bool :=
  ep != .objected && council != .objected &&
    (decide (lastDay < onDate.toDays) || (ep == .waived && council == .waived))

/-- Art. 13. Publication on 6 June 2009, with entry into force on the twentieth day thereafter. -/
def entryDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2009, 6, 6⟩ (some .twentiethDay)

end EuLaw.Statistics.MaritimeTransport
