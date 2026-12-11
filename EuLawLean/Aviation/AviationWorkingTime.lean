import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.WorkingTime

/-!
# Council Directive 2000/79/EC: working time of mobile staff in civil aviation

Source: Council Directive 2000/79/EC of 27 November 2000 concerning the European Agreement on
the Organisation of Working Time of Mobile Workers in Civil Aviation concluded by the
Association of European Airlines (AEA), the European Transport Workers' Federation (ETF), the
European Cockpit Association (ECA), the European Regions Airline Association (ERA) and the
International Air Carrier Association (IACA), OJ L 302, 1.12.2000, p. 57, ELI
<http://data.europa.eu/eli/dir/2000/79/oj>, CELEX 32000L0079.

Version used: the original text 32000L0079, read on CELLAR on 11 December 2026. CELLAR records
no amending act and no corrigendum, and the Directive has never been consolidated. Pending
proposals were not checked against their text; none is modelled.

The operative content is the Agreement of 22 March 2000 annexed to the Directive (Art. 1). Its
clauses are cited here as "Art. 1 and Annex, Clause N". Clause 3 on annual leave reuses
`EuLaw.Social.WorkingTime` (Directive 2003/88/EC), because the Court held in C-155/10 that
Clause 3 is in essence identical to Art. 7 of Directive 2003/88. Times are in minutes, amounts
in euro cents.

## Checked figures and rules

* Art. 1 and Annex, Clause 1: the Agreement applies to the working time of mobile staff in
  civil aviation; Clause 2(2): crew members on board a civil aircraft employed by an
  undertaking established in a Member State.
* Art. 1 and Annex, Clause 2(3): block flying time runs from the aircraft first moving from its
  parking place for the purpose of taking off until it comes to rest on the designated parking
  position and until all engines are stopped.
* Art. 1 and Annex, Clause 3: paid annual leave of at least four weeks; no allowance in lieu
  except where the employment relationship is terminated.
* Art. 1 and Annex, Clause 4: a free health assessment before assignment and at regular
  intervals, under medical confidentiality, which may be conducted within the national health
  system; transfer, whenever possible, to day work suited to the worker for health problems
  connected with night work.
* Art. 1 and Annex, Clauses 5 to 7: safety and health protection appropriate to the work,
  protection and prevention services available at all times, adapting work to the worker,
  information to the competent authorities on request.
* Art. 1 and Annex, Clause 8(2): maximum annual working time of 2 000 hours, including some
  elements of standby as determined by the applicable law, in which block flying time is limited
  to 900 hours. Clause 8(3): spread as evenly as practicable throughout the year.
* Art. 1 and Annex, Clause 9: days free of all duty and standby, notified in advance, of at
  least 7 local days in each calendar month and at least 96 local days in each calendar year,
  which may include rest periods required by law; without prejudice to Clause 3.
* Art. 1 and Annex, Clause 10: review two years after the end of the implementation period.
* Art. 2(1): Member States may maintain or introduce more favourable provisions. Art. 2(2):
  implementation is no ground for reducing the general level of protection; later different
  arrangements are allowed if the minimum requirements are complied with.
* Art. 3: transposition by 1 December 2003, by law or by agreement of management and labour,
  with the State able to guarantee the results, a reference to the Directive and information
  to the Commission.
* Art. 4: entry into force on the day of publication, 1 December 2000. Art. 5: addressed to
  the Member States.

## Case law (operative parts read on CELLAR, 11 December 2026)

* C-155/10 Williams and Others v British Airways, 15 September 2011: under Art. 7 of Directive
  2003/88 and Clause 3, an airline pilot on annual leave keeps his basic salary, all components
  intrinsically linked to the performance of his tasks for which a monetary amount is included
  in his total remuneration, and all elements relating to his personal and professional status
  as a pilot (operative part); components covering exclusively occasional or ancillary costs,
  such as time away from base, need not be included (para. 25); the assessment is made on an
  average over a representative reference period (para. 26); Clause 3 is in essence identical
  to Art. 7 of Directive 2003/88 (para. 16); Member States may go further (para. 30).
* C-46/05 Commission v Ireland, 23 February 2006: Ireland failed to fulfil its obligations by
  not adopting the measures necessary to comply with the Directive (operative part, point 1).

## Assumptions

* Clause 8(2) says "annual" without saying "calendar": the annual record is per a reference
  year chosen by the applicable law or agreement. Only Clause 9 refers to calendar months and
  years.
* Clause 8(2): block flying time is part of the working time ("in which"); the standby counted
  as working time is an input fixed by the applicable law.
* Clause 8(1): the flight and duty time limitations and rest requirements to which it refers
  were not read and are not modelled; the caps here apply on top of them.
* Clause 8(3) and Clauses 4(1)(b), 5, 6 and 7 are qualitative and are Boolean inputs; no
  numeric evenness test is invented for Clause 8(3).
* Clause 9, "without prejudice to Clause 3": days of annual leave under Clause 3 do not count
  towards the 7 and 96 days. A "local day" is a calendar day reckoned at the crew member's local
  time (the text does not say whose); dates are given as such local days and counted once.
* Clause 9: a calendar year is checked as a whole, all twelve months included.
* Clause 4(1)(a): the "regular intervals" are not fixed by the Agreement; the interval is a
  parameter in months set by national law or practice.
* Art. 2: a national regime is more favourable when each figure (both caps, both free-day
  minimums, the leave) is at least as protective as the Directive's.
* Art. 2(2): the "general level of protection" is read figure by figure: a change lowering any
  one figure is a reduction. Whether a reduction is justified by the implementation of the
  Directive is an input.
* Clause 10: "the Council Decision putting this Agreement into effect" is this Directive, and
  its implementation period ends on the Art. 3 deadline of 1 December 2003.

## Comparison with Directive 2003/88

Purely numeric, using `EuLaw.Social.WorkingTime`: 48 hours a week (its `weeklyMax`, Art. 6(b))
over the 48 weeks left after four weeks of leave give 2 304 hours, above the 2 000 hours of
Clause 8(2). Which articles of Directive 2003/88 apply to mobile staff in civil aviation was not
read and is not modelled.
-/

namespace EuLaw.Aviation.AviationWorkingTime

open EuLaw.Time

/-! ## Dates (Arts. 1, 3 and 4, Clause 10) -/

/-- Art. 1: the Agreement implemented by the Directive was concluded on 22 March 2000. -/
def agreementConcluded : Date := ⟨2000, 3, 22⟩

/-- Art. 5 (signature): the Directive was adopted on 27 November 2000. -/
def adopted : Date := ⟨2000, 11, 27⟩

/-- Art. 4: publication in OJ L 302 of 1 December 2000. -/
def published : Date := ⟨2000, 12, 1⟩

/-- Art. 4: entry into force on the day of publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 4: the Directive entered into force on 1 December 2000. -/
theorem inForce_eq : inForce = ⟨2000, 12, 1⟩ := rfl

/-- Art. 3: the transposition deadline, 1 December 2003. -/
def transpositionDeadline : Date := ⟨2003, 12, 1⟩

/-- Art. 1 and Annex, Clause 10: review two years after the end of the implementation period
    laid down in Art. 3. -/
def reviewDate : Date := transpositionDeadline.addMonths 24

/-- Art. 1 and Annex, Clause 10: the review date is 1 December 2005. -/
theorem reviewDate_eq : reviewDate = ⟨2005, 12, 1⟩ := by decide

/-- Arts. 3 and 4: the deadline falls after entry into force. -/
theorem inForce_before_deadline : inForce < transpositionDeadline := by decide

/-! ## Art. 3: transposition -/

/-- Art. 3: the two means of transposition. -/
inductive TranspositionMeans where
  /-- Laws, regulations and administrative provisions. -/
  | legislation
  /-- Measures introduced by agreement of management and labour. -/
  | socialPartnerAgreement
  deriving DecidableEq, Repr

/-- Art. 3: a Member State's transposition. -/
structure Transposition where
  /-- Means used; `none` if nothing was adopted. -/
  means : Option TranspositionMeans
  /-- Date the measures were in force. -/
  inForceOn : Date
  /-- Art. 3, first para.: the State is at any time able to guarantee the results. -/
  stateGuaranteesResults : Bool
  /-- Art. 3, second para.: the measures refer to the Directive. -/
  referenceToDirective : Bool
  /-- Art. 3, first para.: the Commission was informed forthwith. -/
  commissionInformed : Bool
  deriving Repr

/-- Art. 3: measures adopted by the deadline of 1 December 2003. -/
def Transposition.timely (t : Transposition) : Bool :=
  t.means.isSome && decide (t.inForceOn ≤ transpositionDeadline)

/-- Art. 3: every transposition requirement is met. -/
def Transposition.compliant (t : Transposition) : Bool :=
  t.timely && t.stateGuaranteesResults && t.referenceToDirective && t.commissionInformed

/-- Art. 3 (C-46/05): without any measure the Member State fails to transpose. -/
theorem no_measure_not_compliant (t : Transposition) (h : t.means = none) :
    t.compliant = false := by
  simp [Transposition.compliant, Transposition.timely, h]

/-! ## Art. 5: addressees -/

/-- Art. 5: addressees of the Directive. -/
inductive Addressee where
  /-- The Member States. -/
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 5: the Directive is addressed to the Member States. -/
def addressees : List Addressee := [.memberStates]

/-! ## Scope (Clauses 1 and 2) -/

/-- Art. 1 and Annex, Clause 2(2): facts about a worker. -/
structure Worker where
  /-- A crew member on board an aircraft. -/
  crewMember : Bool
  /-- The aircraft is a civil aircraft. -/
  civilAircraft : Bool
  /-- The employer is an undertaking established in a Member State. -/
  employerInMemberState : Bool
  deriving Repr

/-- Art. 1 and Annex, Clauses 1(1) and 2(2): mobile staff in civil aviation, to whom the
    Agreement applies. -/
def Worker.isMobileStaff (w : Worker) : Bool :=
  w.crewMember && w.civilAircraft && w.employerInMemberState

/-- Art. 1 and Annex, Clause 2(3): one sector, times in minutes from a common origin. -/
structure Sector where
  /-- The aircraft first moved from its parking place for the purpose of taking off. -/
  forTakeOff : Bool
  /-- Minute it first moved from its parking place. -/
  offBlock : Nat
  /-- Minute it came to rest on the designated parking position. -/
  atRest : Nat
  /-- Minute all engines were stopped. -/
  enginesStopped : Nat
  deriving Repr

/-- Art. 1 and Annex, Clause 2(3): block flying time ends once the aircraft is at rest on the
    designated parking position and all engines are stopped, so at the later of the two. -/
def Sector.onBlock (s : Sector) : Nat := max s.atRest s.enginesStopped

/-- Art. 1 and Annex, Clause 2(3): block flying time of a sector, in minutes; a movement not
    for the purpose of taking off (towing, say) is not block flying time. -/
def Sector.blockTime (s : Sector) : Nat :=
  if s.forTakeOff then s.onBlock - s.offBlock else 0

/-- Art. 1 and Annex, Clause 2(3): block flying time of a list of sectors. -/
def blockTotal : List Sector → Nat
  | [] => 0
  | s :: rest => s.blockTime + blockTotal rest

/-- Art. 1 and Annex, Clause 2(3): engines running after the aircraft is at rest still count. -/
theorem blockTime_ge_atRest (s : Sector) (h : s.forTakeOff = true) :
    s.atRest - s.offBlock ≤ s.blockTime := by
  simp only [Sector.blockTime, Sector.onBlock, h, ite_true]
  omega

/-! ## Limits (Clauses 3, 8 and 9; Art. 2) -/

/-- Minutes in `h` hours. Helper for Art. 1 and Annex, Clause 8(2). -/
def hours (h : Nat) : Nat := h * 60

/-- Art. 2(1): the figures of a regime, the Directive's or a more favourable national one. -/
structure Limits where
  /-- Clause 8(2): maximum annual working time, in minutes. -/
  annualWorking : Nat
  /-- Clause 8(2): maximum annual block flying time, in minutes. -/
  annualBlock : Nat
  /-- Clause 9(a): minimum free local days in each calendar month. -/
  freeDaysMonth : Nat
  /-- Clause 9(b): minimum free local days in each calendar year. -/
  freeDaysYear : Nat
  /-- Clause 3(1): minimum weeks of paid annual leave. -/
  leaveWeeks : Nat
  deriving DecidableEq, Repr

/-- Art. 1 and Annex, Clauses 3(1), 8(2) and 9: 2 000 hours, 900 block hours, 7 and 96 free
    days, four weeks of leave. -/
def directive : Limits :=
  { annualWorking := hours 2000, annualBlock := hours 900, freeDaysMonth := 7,
    freeDaysYear := 96, leaveWeeks := 4 }

/-- Art. 2(1): a regime at least as protective as `d` on every figure. -/
def Limits.atLeastAsFavourable (n d : Limits) : Bool :=
  decide (n.annualWorking ≤ d.annualWorking) && decide (n.annualBlock ≤ d.annualBlock) &&
    decide (d.freeDaysMonth ≤ n.freeDaysMonth) && decide (d.freeDaysYear ≤ n.freeDaysYear) &&
    decide (d.leaveWeeks ≤ n.leaveWeeks)

/-- Art. 2(1): a national regime may keep or introduce more favourable figures. -/
def art2Permitted (n : Limits) : Bool := n.atLeastAsFavourable directive

/-- Art. 2(2): a change of national figures. -/
structure NationalChange where
  /-- Figures before the change. -/
  before : Limits
  /-- Figures after the change. -/
  after : Limits
  /-- The change is justified by the implementation of the Directive. -/
  justifiedByImplementation : Bool
  deriving Repr

/-- Art. 2(2): the change lowers protection on some figure. -/
def NationalChange.reduces (c : NationalChange) : Bool := !(c.after.atLeastAsFavourable c.before)

/-- Art. 2(2): a change is allowed if the minimum requirements are met and a reduction is not
    justified by the implementation of the Directive. -/
def NationalChange.allowed (c : NationalChange) : Bool :=
  art2Permitted c.after && !(c.reduces && c.justifiedByImplementation)

/-- Art. 2(1): the Directive's own figures are permitted. -/
theorem directive_permitted : art2Permitted directive = true := by decide

/-! ## Clause 8: annual working time and block flying time -/

/-- Art. 1 and Annex, Clause 8: one crew member's working time in an annual reference period,
    in minutes. -/
structure AnnualRecord where
  /-- Working time other than standby, block flying time included. -/
  dutyMinutes : Nat
  /-- Block flying time (Clause 2(3)), a part of `dutyMinutes`. -/
  blockMinutes : Nat
  /-- Clause 8(2): elements of standby counted as working time by the applicable law. -/
  standbyCounted : Nat
  /-- Clause 8(3): spread as evenly as practicable throughout the year. -/
  evenlySpread : Bool
  deriving Repr

/-- Art. 1 and Annex, Clause 8(2): annual working time, counted standby included. -/
def AnnualRecord.workingTime (r : AnnualRecord) : Nat := r.dutyMinutes + r.standbyCounted

/-- Art. 1 and Annex, Clause 8(2) ("in which"): block flying time is part of the duty time. -/
def AnnualRecord.wellFormed (r : AnnualRecord) : Bool := decide (r.blockMinutes ≤ r.dutyMinutes)

/-- Art. 1 and Annex, Clause 8(2): working time other than block flying time. -/
def AnnualRecord.otherWorking (r : AnnualRecord) : Nat := r.workingTime - r.blockMinutes

/-- Art. 1 and Annex, Clause 8(2): the annual working time cap. -/
def withinWorkingCap (L : Limits) (r : AnnualRecord) : Bool :=
  decide (r.workingTime ≤ L.annualWorking)

/-- Art. 1 and Annex, Clause 8(2): the block flying time cap. -/
def withinBlockCap (L : Limits) (r : AnnualRecord) : Bool :=
  decide (r.blockMinutes ≤ L.annualBlock)

/-- Art. 1 and Annex, Clause 8(2) and (3): both caps and an even spread. -/
def clause8Compliant (L : Limits) (r : AnnualRecord) : Bool :=
  withinWorkingCap L r && withinBlockCap L r && r.evenlySpread

/-- Art. 1 and Annex, Clause 8(2): the 900 block hours fit within the 2 000 hours. -/
theorem block_cap_le_working_cap : directive.annualBlock ≤ directive.annualWorking := by decide

/-- Art. 1 and Annex, Clause 8(2): flying the full 900 block hours leaves 1 100 hours of the
    2 000 for other working time. -/
theorem block_cap_plus_other : directive.annualBlock + hours 1100 = directive.annualWorking := by
  decide

/-- Art. 1 and Annex, Clause 8(2): block flying time is never above the working time. -/
theorem block_le_workingTime (r : AnnualRecord) (h : r.wellFormed = true) :
    r.blockMinutes ≤ r.workingTime := by
  simp only [AnnualRecord.wellFormed, decide_eq_true_eq] at h
  simp only [AnnualRecord.workingTime]
  omega

/-- Art. 1 and Annex, Clause 8(2): a crew member at the full 900 block hours has at most
    1 100 hours of other working time. -/
theorem other_le_1100 (r : AnnualRecord) (hw : withinWorkingCap directive r = true)
    (hb : r.blockMinutes = hours 900) : r.otherWorking ≤ hours 1100 := by
  simp only [withinWorkingCap, decide_eq_true_eq] at hw
  have h1 : directive.annualWorking = 120000 := rfl
  have h2 : hours 900 = 54000 := rfl
  have h3 : hours 1100 = 66000 := rfl
  simp only [AnnualRecord.otherWorking]
  omega

/-- Art. 1 and Annex, Clause 8(2): within the working time cap, block flying time of a
    well-formed record stays within 2 000 hours. -/
theorem block_within_working_cap (r : AnnualRecord) (hr : r.wellFormed = true)
    (hw : withinWorkingCap directive r = true) : r.blockMinutes ≤ directive.annualWorking := by
  have := block_le_workingTime r hr
  simp only [withinWorkingCap, decide_eq_true_eq] at hw
  omega

/-- Art. 1 and Annex, Clause 8(2): a record exactly at both caps. -/
def atBothCaps : AnnualRecord :=
  { dutyMinutes := hours 2000, blockMinutes := hours 900, standbyCounted := 0,
    evenlySpread := true }

/-- Art. 1 and Annex, Clause 8(2): non-vacuity, both caps can be reached at once. -/
theorem atBothCaps_compliant :
    atBothCaps.wellFormed = true ∧ clause8Compliant directive atBothCaps = true := by decide

/-- Art. 1 and Annex, Clause 8(2): 1 500 working hours with 1 000 block hours. -/
def overBlockOnly : AnnualRecord :=
  { dutyMinutes := hours 1500, blockMinutes := hours 1000, standbyCounted := 0,
    evenlySpread := true }

/-- Art. 1 and Annex, Clause 8(2): the working time cap does not imply the block cap. -/
theorem working_cap_not_block_cap :
    overBlockOnly.wellFormed = true ∧ withinWorkingCap directive overBlockOnly = true ∧
      withinBlockCap directive overBlockOnly = false := by decide

/-- Art. 1 and Annex, Clause 8(2): 1 900 duty hours, 800 block hours and 200 hours of counted
    standby. -/
def overWorkingOnly : AnnualRecord :=
  { dutyMinutes := hours 1900, blockMinutes := hours 800, standbyCounted := hours 200,
    evenlySpread := true }

/-- Art. 1 and Annex, Clause 8(2): the block cap does not imply the working time cap; counted
    standby can tip the balance. -/
theorem block_cap_not_working_cap :
    overWorkingOnly.wellFormed = true ∧ withinBlockCap directive overWorkingOnly = true ∧
      withinWorkingCap directive overWorkingOnly = false := by decide

/-- Art. 1 and Annex, Clause 8: fewer minutes never break compliance. -/
theorem clause8_mono (L : Limits) (r r' : AnnualRecord) (hd : r'.dutyMinutes ≤ r.dutyMinutes)
    (hb : r'.blockMinutes ≤ r.blockMinutes) (hs : r'.standbyCounted ≤ r.standbyCounted)
    (he : r'.evenlySpread = r.evenlySpread) (h : clause8Compliant L r = true) :
    clause8Compliant L r' = true := by
  simp only [clause8Compliant, withinWorkingCap, withinBlockCap, Bool.and_eq_true] at h ⊢
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  have w1 := of_decide_eq_true h1
  have w2 := of_decide_eq_true h2
  simp only [AnnualRecord.workingTime] at w1
  refine ⟨⟨decide_eq_true ?_, decide_eq_true ?_⟩, by rw [he]; exact h3⟩
  · simp only [AnnualRecord.workingTime]
    omega
  · omega

/-- Art. 2(1) with Clause 8: compliance with a permitted national regime implies compliance
    with the Directive. -/
theorem clause8_of_permitted (n : Limits) (hn : art2Permitted n = true) (r : AnnualRecord)
    (h : clause8Compliant n r = true) : clause8Compliant directive r = true := by
  simp only [art2Permitted, Limits.atLeastAsFavourable, clause8Compliant, withinWorkingCap,
    withinBlockCap, Bool.and_eq_true, decide_eq_true_eq] at hn h ⊢
  obtain ⟨⟨⟨⟨n1, n2⟩, _⟩, _⟩, _⟩ := hn
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  exact ⟨⟨by omega, by omega⟩, h3⟩

/-- Comparison with Directive 2003/88, Art. 6(b) as modelled in `EuLaw.Social.WorkingTime`:
    48 hours over 48 weeks exceed the 2 000 hours of Art. 1 and Annex, Clause 8(2). -/
theorem cap_below_2003_88 :
    directive.annualWorking < EuLaw.Social.WorkingTime.weeklyMax * 48 := by decide

/-! ## Clause 9: days free of all duty and standby -/

/-- Art. 1 and Annex, Clause 9: a local day off on the roster. -/
structure FreeDay where
  /-- The local day. -/
  date : Date
  /-- Free of all duty. -/
  freeOfDuty : Bool
  /-- Free of all standby. -/
  freeOfStandby : Bool
  /-- Notified in advance. -/
  notifiedInAdvance : Bool
  /-- A day of annual leave under Clause 3 (Assumption: not counted). -/
  annualLeave : Bool
  deriving DecidableEq, Repr

/-- Art. 1 and Annex, Clause 9: the day counts towards the 7 and 96 days. -/
def FreeDay.counts (f : FreeDay) : Bool :=
  decide f.date.Valid && f.freeOfDuty && f.freeOfStandby && f.notifiedInAdvance && !f.annualLeave

/-- Art. 1 and Annex, Clause 9: the counted local days, each once. -/
def countedDates (fs : List FreeDay) : List Date :=
  ((fs.filter FreeDay.counts).map (·.date)).eraseDups

/-- Art. 1 and Annex, Clause 9(a): counted free days in calendar month `m` of year `y`. -/
def freeInMonth (fs : List FreeDay) (y m : Nat) : Nat :=
  ((countedDates fs).filter (fun d => d.year == y && d.month == m)).length

/-- Art. 1 and Annex, Clause 9(a): counted free days in each of the twelve months of `y`. -/
def monthlyCounts (fs : List FreeDay) (y : Nat) : List Nat :=
  (List.range 12).map (fun i => freeInMonth fs y (i + 1))

/-- Art. 1 and Annex, Clause 9(b): counted free days in calendar year `y`. -/
def freeInYear (fs : List FreeDay) (y : Nat) : Nat := (monthlyCounts fs y).sum

/-- Art. 1 and Annex, Clause 9(a): every month reaches the monthly minimum. -/
def limbA (L : Limits) (counts : List Nat) : Bool := counts.all (fun n => decide (L.freeDaysMonth ≤ n))

/-- Art. 1 and Annex, Clause 9(b): the year reaches the annual minimum. -/
def limbB (L : Limits) (annual : Nat) : Bool := decide (L.freeDaysYear ≤ annual)

/-- Art. 1 and Annex, Clause 9: both limbs for calendar year `y`. -/
def clause9Compliant (L : Limits) (fs : List FreeDay) (y : Nat) : Bool :=
  limbA L (monthlyCounts fs y) && limbB L (freeInYear fs y)

/-- Art. 1 and Annex, Clause 9(b): at most this many local days of the year can carry duty or
    standby. -/
def maxDutyDays (y : Nat) : Nat := daysInYear y - directive.freeDaysYear

/-- Helper for Art. 1 and Annex, Clause 9: a list bounded by `k` sums to at most
    `k * length`. -/
theorem sum_le_mul_length (k : Nat) :
    ∀ l : List Nat, (∀ n ∈ l, n ≤ k) → l.sum ≤ k * l.length
  | [], _ => by simp
  | a :: l, h => by
      have ha := h a (by simp)
      have ih := sum_le_mul_length k l (fun n hn => h n (by simp [hn]))
      simp only [List.sum_cons, List.length_cons, Nat.mul_succ]
      omega

/-- Art. 1 and Annex, Clause 9: the monthly counts cover twelve months. -/
theorem monthlyCounts_length (fs : List FreeDay) (y : Nat) : (monthlyCounts fs y).length = 12 := by
  simp [monthlyCounts]

/-- Art. 1 and Annex, Clause 9(a) does not imply (b): seven days in every month give 84, fewer
    than 96. -/
theorem limbA_not_limbB :
    limbA directive (List.replicate 12 7) = true ∧
      limbB directive (List.replicate 12 7).sum = false := by decide

/-- Art. 1 and Annex, Clause 9(b) does not imply (a): 99 days, none in January. -/
theorem limbB_not_limbA :
    limbB directive [0, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9].sum = true ∧
      limbA directive [0, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9] = false := by decide

/-- Art. 1 and Annex, Clause 9: eight days in every month satisfy both limbs. -/
theorem eight_each_month :
    limbA directive (List.replicate 12 8) = true ∧
      limbB directive (List.replicate 12 8).sum = true := by decide

/-- Art. 1 and Annex, Clause 9(b): twelve monthly counts reaching 96 include a month with at
    least eight days. -/
theorem exists_month_eight (c : List Nat) (hl : c.length = 12) (hb : 96 ≤ c.sum) :
    ∃ n ∈ c, 8 ≤ n := by
  by_cases h : ∃ n ∈ c, 8 ≤ n
  · exact h
  · exfalso
    have hall : ∀ n ∈ c, n ≤ 7 := fun n hn => by
      have : ¬ 8 ≤ n := fun h8 => h ⟨n, hn, h8⟩
      omega
    have hs := sum_le_mul_length 7 c hall
    rw [hl] at hs
    omega

/-- Art. 1 and Annex, Clause 9: a compliant roster always has some month with at least eight
    free days, since seven in every month is not enough. -/
theorem clause9_some_month_eight (fs : List FreeDay) (y : Nat)
    (h : clause9Compliant directive fs y = true) : ∃ n ∈ monthlyCounts fs y, 8 ≤ n := by
  simp only [clause9Compliant, limbB, freeInYear, Bool.and_eq_true] at h
  have hb := of_decide_eq_true h.2
  have h96 : directive.freeDaysYear = 96 := rfl
  exact exists_month_eight _ (monthlyCounts_length fs y) (by omega)

/-- Art. 2(1) with Clause 9: compliance with a permitted national regime implies compliance
    with the Directive. -/
theorem clause9_of_permitted (n : Limits) (hn : art2Permitted n = true) (fs : List FreeDay)
    (y : Nat) (h : clause9Compliant n fs y = true) : clause9Compliant directive fs y = true := by
  simp only [art2Permitted, Limits.atLeastAsFavourable, clause9Compliant, limbA, limbB,
    List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq] at hn h ⊢
  obtain ⟨⟨⟨⟨_, _⟩, n3⟩, n4⟩, _⟩ := hn
  obtain ⟨h1, h2⟩ := h
  exact ⟨fun x hx => Nat.le_trans n3 (h1 x hx), by omega⟩

/-! ## Clause 3: paid annual leave -/

/-- Art. 1 and Annex, Clause 3(1): minimum paid annual leave in days for a worker working
    `daysPerWeek` days a week. -/
def minimumLeaveDays (L : Limits) (daysPerWeek : Nat) : Nat := L.leaveWeeks * daysPerWeek

/-- Art. 1 and Annex, Clause 3(1) (C-155/10, para. 16): the Directive's minimum equals Art. 7(1)
    of Directive 2003/88 as modelled in `EuLaw.Social.WorkingTime`. -/
theorem minimumLeaveDays_eq_2003_88 (d : Nat) :
    minimumLeaveDays directive d = EuLaw.Social.WorkingTime.minimumLeaveDays d := rfl

/-- Art. 1 and Annex, Clause 3(2): no allowance in lieu except on termination; the same rule as
    Art. 7(2) of Directive 2003/88. -/
def allowanceInLieuAllowed (terminated : Bool) : Bool :=
  EuLaw.Social.WorkingTime.allowanceInLieuAllowed terminated

/-- Art. 1 and Annex, Clause 3(1): leave granted reaches the minimum. -/
def leaveCompliant (L : Limits) (daysPerWeek granted : Nat) : Bool :=
  decide (minimumLeaveDays L daysPerWeek ≤ granted)

/-- Art. 2(1) with Clause 3: leave compliant under a permitted national regime is compliant
    under the Directive. -/
theorem leave_of_permitted (n : Limits) (hn : art2Permitted n = true) (d g : Nat)
    (h : leaveCompliant n d g = true) : leaveCompliant directive d g = true := by
  simp only [art2Permitted, Limits.atLeastAsFavourable, Bool.and_eq_true] at hn
  have n5 := of_decide_eq_true hn.2
  have hg := of_decide_eq_true h
  apply decide_eq_true
  simp only [minimumLeaveDays] at hg ⊢
  exact Nat.le_trans (Nat.mul_le_mul_right d n5) hg

/-- C-155/10 (Art. 1 and Annex, Clause 3): components of an airline crew member's pay. -/
inductive PayComponent where
  /-- Basic salary. -/
  | basicSalary
  /-- Components intrinsically linked to the performance of the tasks, for which a monetary
      amount is included in total remuneration (e.g. pay for time spent flying). -/
  | intrinsicallyLinked
  /-- Elements relating to personal and professional status (seniority, qualifications). -/
  | professionalStatus
  /-- Components intended exclusively to cover occasional or ancillary costs (e.g. time away
      from base), C-155/10, para. 25. -/
  | ancillaryCosts
  deriving DecidableEq, Repr

/-- C-155/10, operative part and para. 25 (Art. 1 and Annex, Clause 3): the component must be
    maintained during annual leave. -/
def PayComponent.maintainedDuringLeave : PayComponent → Bool
  | .ancillaryCosts => false
  | _ => true

/-- C-155/10, paras. 26 and 31 (Art. 1 and Annex, Clause 3): minimum pay for a leave period,
    in cents, from amounts averaged over a representative reference period. -/
def minimumHolidayPay : List (PayComponent × Nat) → Nat
  | [] => 0
  | (c, a) :: rest => (if c.maintainedDuringLeave then a else 0) + minimumHolidayPay rest

/-- C-155/10, para. 30 (Art. 1 and Annex, Clause 3; Art. 2(1)): total pay, which a Member State
    or the social partners may choose to maintain in full. -/
def totalPay : List (PayComponent × Nat) → Nat
  | [] => 0
  | (_, a) :: rest => a + totalPay rest

/-- C-155/10 (Art. 1 and Annex, Clause 3): the minimum holiday pay never exceeds total pay. -/
theorem minimumHolidayPay_le_total : ∀ items, minimumHolidayPay items ≤ totalPay items
  | [] => by simp [minimumHolidayPay, totalPay]
  | (c, a) :: rest => by
      have ih := minimumHolidayPay_le_total rest
      simp only [minimumHolidayPay, totalPay]
      split <;> omega

/-- C-155/10 (Art. 1 and Annex, Clause 3): without ancillary cost components, all pay is
    maintained. -/
theorem minimumHolidayPay_eq_total_of_no_ancillary :
    ∀ items : List (PayComponent × Nat), (∀ x ∈ items, x.1 ≠ .ancillaryCosts) →
      minimumHolidayPay items = totalPay items
  | [], _ => rfl
  | (c, a) :: rest, h => by
      have hc : c ≠ .ancillaryCosts := h (c, a) (by simp)
      have ih := minimumHolidayPay_eq_total_of_no_ancillary rest
        (fun x hx => h x (by simp [hx]))
      have hm : c.maintainedDuringLeave = true := by cases c <;> simp_all [PayComponent.maintainedDuringLeave]
      simp only [minimumHolidayPay, totalPay, hm, ite_true]
      omega

/-! ## Clauses 4 to 7: health, safety, adaptation, information -/

/-- Art. 1 and Annex, Clause 4(1)(a): one health assessment. -/
structure HealthAssessment where
  /-- Date of the assessment. -/
  date : Date
  /-- Free of charge to the worker. -/
  free : Bool
  /-- Clause 4(2): medical confidentiality respected. -/
  confidential : Bool
  /-- Clause 4(3): conducted within the national health system (allowed, not required). -/
  nationalHealthSystem : Bool
  deriving Repr

/-- Art. 1 and Annex, Clause 4(1)(a) and (2): the assessment qualifies. -/
def HealthAssessment.qualifies (h : HealthAssessment) : Bool := h.free && h.confidential

/-- Art. 1 and Annex, Clause 4(1)(a): a qualifying assessment no later than the assignment. -/
def initialAssessmentOk (assignment : Date) (hs : List HealthAssessment) : Bool :=
  hs.any (fun h => h.qualifies && decide (h.date ≤ assignment))

/-- Art. 1 and Annex, Clause 4(1)(a): on `asOf`, a qualifying assessment within the interval
    (in months) set by national law or practice (Assumption). -/
def periodicAssessmentOk (intervalMonths : Nat) (asOf : Date) (hs : List HealthAssessment) :
    Bool :=
  hs.any (fun h => h.qualifies && decide (h.date ≤ asOf) &&
    decide (asOf ≤ h.date.addMonths intervalMonths))

/-- Art. 1 and Annex, Clause 4(1)(b): transfer to mobile or non-mobile day work is due when a
    health problem is recognised as connected with night work and a suited transfer is
    possible. -/
def mustTransferToDayWork (worksAtNight problemLinkedToNight suitedDayWorkPossible : Bool) :
    Bool :=
  worksAtNight && problemLinkedToNight && suitedDayWorkPossible

/-- Art. 1 and Annex, Clauses 5 and 6: qualitative employer duties. -/
structure EmployerDuties where
  /-- Clause 5(1): safety and health protection appropriate to the nature of the work. -/
  appropriateProtection : Bool
  /-- Clause 5(2): adequate protection and prevention services available at all times. -/
  servicesAtAllTimes : Bool
  /-- Clause 6: work patterns take account of adapting work to the worker. -/
  adaptsWorkToWorker : Bool
  deriving Repr

/-- Art. 1 and Annex, Clauses 5 and 6: every duty is met. -/
def EmployerDuties.compliant (e : EmployerDuties) : Bool :=
  e.appropriateProtection && e.servicesAtAllTimes && e.adaptsWorkToWorker

/-- Art. 1 and Annex, Clause 7: information on specific working patterns is due to the
    competent authorities if they so request. -/
def informationDue (authorityRequested : Bool) : Bool := authorityRequested

/-! ## A crew member's year -/

/-- Art. 1 and Annex, Clauses 3, 8 and 9: one crew member's calendar year. -/
structure CrewYear where
  /-- The calendar year (Clause 9), also used as the Clause 8 reference year. -/
  year : Nat
  /-- Clause 8: working and block flying time. -/
  record : AnnualRecord
  /-- Clause 9: the roster's days off. -/
  freeDays : List FreeDay
  /-- Clause 3: working days per week. -/
  daysPerWeek : Nat
  /-- Clause 3: days of paid annual leave granted. -/
  leaveGranted : Nat
  deriving Repr

/-- Art. 1 and Annex, Clauses 3, 8 and 9: the year complies under the figures `L`. -/
def CrewYear.compliant (L : Limits) (c : CrewYear) : Bool :=
  clause8Compliant L c.record && clause9Compliant L c.freeDays c.year &&
    leaveCompliant L c.daysPerWeek c.leaveGranted

/-- Art. 2(1): a year compliant under a permitted national regime complies with the Directive. -/
theorem crewYear_of_permitted (n : Limits) (hn : art2Permitted n = true) (c : CrewYear)
    (h : c.compliant n = true) : c.compliant directive = true := by
  simp only [CrewYear.compliant, Bool.and_eq_true] at h ⊢
  obtain ⟨⟨h8, h9⟩, h3⟩ := h
  exact ⟨⟨clause8_of_permitted n hn _ h8, clause9_of_permitted n hn _ _ h9⟩,
    leave_of_permitted n hn _ _ h3⟩

end EuLaw.Aviation.AviationWorkingTime
