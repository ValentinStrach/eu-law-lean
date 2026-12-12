import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Agriculture.FeedAdditives

/-!
# Reference laboratory for feed additives, Commission Regulation (EC) No 378/2005

Commission Regulation (EC) No 378/2005 of 4 March 2005 on detailed rules for the implementation
of Regulation (EC) No 1831/2003 of the European Parliament and of the Council as regards the
duties and tasks of the Community Reference Laboratory concerning applications for
authorisations of feed additives (OJ L 59, 5.3.2005, p. 8),
ELI <http://data.europa.eu/eli/reg/2005/378/oj>.

Version used: consolidated version 02005R0378-20260205, retrieved from CELLAR, which includes
the four amending acts recorded by CELLAR: Commission Regulation (EC) No 850/2007 (M1),
Commission Regulation (EC) No 885/2009 (M2: reference samples, fees and the laboratories of the
consortium), Commission Implementing Regulation (EU) 2015/1761 (M3) and Commission Implementing
Regulation (EU) 2026/94 (M4, OJ L, 2026/94, 16.1.2026: reference samples, fees, evaluation
reports and the consortium). All four predate the consolidated version, so none was left to check
separately. In the consolidated text M4 deleted Annex II and the rest of Art. 9 after
paragraph 1. The consolidated text still calls the laboratory the "Community Reference
Laboratory" (the CRL), the Joint Research Centre in Geel. CELLAR links no judgment of the
Court of Justice to this act and none is cited.
Pending proposals were not checked against their text; none is modelled.

Reuse: the date API (`EuLaw.Time`), Regulation 1182/71 for every time limit, the Official
Journal module for entry into force, and `EuLaw.Agriculture.FeedAdditives` (Regulation
1831/2003) for the categories of feed additives, the three samples of its Art. 7(3)(f) and the
EFSA opinion deadline of its Art. 8(1), which caps the CRL's time limit (Art. 5(1), fourth
subparagraph).

## Checked figures and rules
* Art. 1: the CRL is the Joint Research Centre of the Commission in Geel, Belgium.
* Art. 2: evaluation (assessment of the protocol, not necessarily experimental), testing
  (application in a laboratory) and validation (intercomparison study under ISO 5725-1 to 6 or
  other harmonised guidelines) of a method of analysis.
* Art. 3(1): three reference samples, in the form in which the additive is to be placed on the
  market; (a) reference standards for zootechnical additives other than micro-organisms,
  coccidiostats and histomonostats, GMO additives and additives with MRLs; (b) access to the
  deposited strain for micro-organisms, if requested by the CRL; flavouring groups: samples
  representative of all compounds. Art. 3(2): written statement that the fee has been paid.
  Art. 3(3): samples kept valid for the whole authorisation, additional samples on request.
  Art. 3(4): no samples for (a) a new use when samples were sent for the other use, (b) a change
  of terms unrelated to the characteristics of the sample, (c) a renewal where the samples held
  are in market form; unless paragraph 3 requires them.
* Art. 4(1) and Annex IV: component 1 EUR 2 000 (administration and samples), component 2
  EUR 4 000 (rapporteur's evaluation); EUR 6 000 for a new additive and for Art. 10(2) of
  Regulation 1831/2003; EUR 0 or EUR 4 000 for a new use, a change of terms and a renewal
  depending on Arts. 3(4) and 5(4); EUR 2 000 x n + EUR 4 000 x m for groups with multi-analyte
  methods. Art. 4(2): fees support the tasks of Annex II to Regulation 1831/2003, in particular
  points 2.1 to 2.3. Art. 4(3): adaptation once a year. Art. 4(4): disagreement with an
  additional fee within 15 days of receipt of the communication.
* Art. 5(1): full evaluation report to EFSA within three months of receipt of a valid
  application and payment of the fee; one more month for very complex applications; further
  extension with EFSA's agreement when supplementary information cannot be provided or evaluated
  in time; never beyond EFSA's own time limit of Art. 8(1) of Regulation 1831/2003. Art. 5(2):
  contents (a), (aa), (b), (c). Art. 5(3): amendment at the request of the Commission or EFSA.
  Art. 5(4): no report for a new use, a change of terms or a renewal within the scope of a method
  already evaluated, unless a new evaluation is considered necessary, in which case Art. 4(4)
  applies.
* Art. 6(1): the consortium assists with points 2.2, 2.4 and 3 of Annex II to Regulation
  1831/2003. Art. 6(2) and Annex I: designation by Member States of laboratories meeting the eight
  requirements, list published by the CRL. Art. 6(3): first list with effect from 5 February 2026.
  Art. 6(4): arrangements, possibly with a share of the fees.
* Art. 7(1): one rapporteur laboratory per application, or the CRL itself. Art. 7(3) and
  Art. 9(1): comments within 20 days of receipt of the initial evaluation report.
* Art. 8: the four duties of the rapporteur laboratory.
* Art. 10(1): applicant's agreement to the testing or validation document within 15 days;
  Art. 10(2): addendum within 30 days of the results being available.
* Art. 11: annual report to the Commission. Art. 12: guidance topics.
* Art. 13 and Annex III: the text inserted in 2005 as points 2 and 3 of Annex II to Regulation
  1831/2003 (the CRL's tasks 2.1 to 7). The current text of that Annex was not re-read here.
* Art. 14: entry into force on the twentieth day following publication, 25 March 2005.

## Assumptions
* Art. 5(1): the three months run from the later of receipt of a valid application and payment
  of the fee. The extra month for a very complex application is read as a four-month period from
  the same event. The further extension agreed with EFSA is an agreed end day. The cap is EFSA's
  opinion deadline under Art. 8(1) of Regulation 1831/2003, a date computed from receipt of the
  valid application, extended by the days during which EFSA sought supplementary information.
* Annex IV is silent for a new use where Art. 3(4)(a) does not apply, and for every type where
  only Art. 5(4) applies; `annexRate` returns `none` there. `componentFee` (component 1 when
  samples are handled, component 2 when an evaluation is made) is offered as a reading and agrees
  with every row of the Annex (`annexRate_eq_component`).
* Annex IV: the two group formulas are printed under point 3 (Art. 10(2) of Regulation
  1831/2003); `groupFee` is a formula only and does not decide which application types it covers.
* Art. 3(1)(a): an additive is modelled with one category.
* Art. 4(3): "once a year" is read as at most once per calendar year.
* Qualitative requirements (Annex I, Art. 7(2), Art. 8(c) "in sufficient time") are Boolean
  inputs or a comparison of day numbers.
-/

namespace EuLaw.Food.FeedAdditivesLab

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-- Helper for Art. 3(1)(a): the categories of Art. 6(1) of Regulation 1831/2003. -/
abbrev Category := EuLaw.Agriculture.FeedAdditives.Category

/-! ## Dates (Arts. 6(3) and 14) -/

/-- Art. 14: publication in OJ L 59 of 5 March 2005. -/
def published : Date := ⟨2005, 3, 5⟩

/-- Art. 14: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 14: the Regulation entered into force on 25 March 2005. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2005, 3, 25⟩ := by decide

/-- Art. 6(3): the first list of national reference laboratories takes effect on 5 February
    2026. -/
def firstListEffective : Date := ⟨2026, 2, 5⟩

/-! ## The laboratory and definitions (Arts. 1 and 2) -/

/-- Art. 1: the CRL is the Joint Research Centre of the Commission located in Geel, Belgium. -/
def crlSeat : String := "Joint Research Centre of the Commission, Geel, Belgium"

/-- Art. 2(c) to (e): the three kinds of work on a method of analysis. -/
inductive MethodWork where
  /-- Art. 2(c): evaluation, assessment of the protocol. -/
  | evaluation
  /-- Art. 2(d): testing, application in a laboratory and comparison of results. -/
  | testing
  /-- Art. 2(e): validation by an intercomparison study. -/
  | validation
  deriving DecidableEq, Repr

/-- Art. 2(c) to (e): whether laboratory work is inherent in the kind of work (an evaluation
    involves "not necessarily any experimental work"). -/
def MethodWork.laboratoryWork : MethodWork → Bool
  | .evaluation => false
  | .testing | .validation => true

/-- Art. 2(e): only validation requires an intercomparison study. -/
def MethodWork.intercomparison : MethodWork → Bool
  | .validation => true
  | _ => false

/-! ## Applications and reference samples (Art. 3) -/

/-- Art. 3(1), 3(4) and Annex IV: the types of application under Regulation 1831/2003. -/
inductive AppType where
  /-- Art. 4(1) of Regulation 1831/2003: a new feed additive (Annex IV, point 1). -/
  | newAdditive
  /-- Art. 4(1) of Regulation 1831/2003: a new use (Art. 3(4)(a), Annex IV, point 2). -/
  | newUse
  /-- Art. 10(2) of Regulation 1831/2003: an already authorised product (Annex IV, point 3). -/
  | existingProduct
  /-- Art. 13(3) of Regulation 1831/2003: a change of terms (Art. 3(4)(b), Annex IV, point 4). -/
  | modification
  /-- Art. 14 of Regulation 1831/2003: a renewal (Art. 3(4)(c), Annex IV, point 5). -/
  | renewal
  deriving DecidableEq, Repr

/-- Arts. 3(4) and 5(4): only a new use, a change of terms and a renewal can benefit from the
    exemptions from samples and from an evaluation report. -/
def AppType.hasExemptions : AppType → Bool
  | .newUse | .modification | .renewal => true
  | .newAdditive | .existingProduct => false

/-- Arts. 3 to 5: the facts about an application that the Regulation uses. -/
structure Application where
  /-- Annex IV: the type of application. -/
  type : AppType
  /-- Art. 3(1)(a): the category of the additive. -/
  category : Category
  /-- Art. 3(1)(a), (b): the additive consists of or contains micro-organisms. -/
  microorganisms : Bool
  /-- Art. 3(1)(a), third indent: the additive falls within the GMO legislation. -/
  gmo : Bool
  /-- Art. 3(1)(a), fourth indent: maximum residue limits have been established. -/
  mrlEstablished : Bool
  /-- Art. 3(1)(b): the CRL requests access to the deposited strain. -/
  strainRequested : Bool
  /-- Art. 3(4)(a), (b) or (c), the condition for the type: samples sent for the other use; a
      change unrelated to the characteristics of the sample; samples held in market form. -/
  sampleCondition : Bool
  /-- Art. 3(3): the applicant must supply samples under paragraph 3 (replacement of expired
      samples, or a request of the CRL). -/
  paragraph3Request : Bool
  /-- Art. 5(4)(a), (b) or (c): the new conditions fall within the scope of a method already
      submitted and evaluated by the CRL. -/
  methodAlreadyEvaluated : Bool
  /-- Art. 5(4), last subparagraph: the Commission, the CRL or EFSA consider a new evaluation
      necessary. -/
  newEvaluationNeeded : Bool
  deriving DecidableEq, Repr

/-- Art. 3(4): no reference samples are required, unless paragraph 3 requires them. -/
def samplesExempt (a : Application) : Bool :=
  a.type.hasExemptions && a.sampleCondition && !a.paragraph3Request

/-- Art. 3(1) and 3(4): number of reference samples to send (three, as in Art. 7(3)(f) of
    Regulation 1831/2003), or none under Art. 3(4). -/
def samplesDue (a : Application) : Nat :=
  if samplesExempt a then 0 else EuLaw.Agriculture.FeedAdditives.samplesRequired

/-- Art. 3(1)(a): reference standards of the pure active agents are required. -/
def referenceStandardsRequired (a : Application) : Bool :=
  (a.category == .zootechnical && !a.microorganisms) || a.category == .coccidiostats ||
    a.gmo || a.mrlEstablished

/-- Art. 3(1)(b): access to the deposited microbial strain is to be authorised. -/
def strainAccessRequired (a : Application) : Bool := a.microorganisms && a.strainRequested

/-- Art. 3(2): the consignment is complete when at least the due samples are sent and, if any
    are due, they come with the statement that the fee has been paid. -/
def consignmentComplete (a : Application) (samplesSent : Nat) (feeStatement : Bool) : Bool :=
  if samplesDue a = 0 then true else decide (samplesDue a ≤ samplesSent) && feeStatement

/-- Art. 3(1), last subparagraph: in a group of applications for flavouring compounds (sensory
    additives, Art. 10(2) of Regulation 1831/2003), the samples must be representative of all the
    compounds of the group. -/
def flavouringGroupSamplesOk (inFlavouringGroup representativeOfAll : Bool) : Bool :=
  !inFlavouringGroup || representativeOfAll

/-- Art. 3(1): an application for a new additive always requires three samples. -/
theorem newAdditive_three_samples (a : Application) (h : a.type = .newAdditive) :
    samplesDue a = 3 := by
  simp [samplesDue, samplesExempt, h, AppType.hasExemptions,
    EuLaw.Agriculture.FeedAdditives.samplesRequired]

/-- Art. 3(4), opening words: a paragraph 3 requirement overrides the exemption. -/
theorem paragraph3_overrides (a : Application) (h : a.paragraph3Request = true) :
    samplesDue a = 3 := by
  simp [samplesDue, samplesExempt, h, EuLaw.Agriculture.FeedAdditives.samplesRequired]

/-- Art. 3(1) and 3(4): the number of samples is either none or three. -/
theorem samplesDue_cases (a : Application) : samplesDue a = 0 ∨ samplesDue a = 3 := by
  unfold samplesDue
  split
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- Art. 3(1)(a), second indent: coccidiostats always need reference standards, even when they
    contain micro-organisms. -/
theorem coccidiostat_standards (a : Application) (h : a.category = .coccidiostats) :
    referenceStandardsRequired a = true := by
  simp [referenceStandardsRequired, h]

/-- Art. 3(1)(a), first indent: a zootechnical additive made of micro-organisms, not GMO and
    without MRLs, needs no reference standards (counterexample to "zootechnical implies
    standards"). -/
theorem probiotic_no_standards (a : Application) (hc : a.category = .zootechnical)
    (hm : a.microorganisms = true) (hg : a.gmo = false) (hr : a.mrlEstablished = false) :
    referenceStandardsRequired a = false := by
  simp [referenceStandardsRequired, hc, hm, hg, hr]

/-! ## Evaluation report required (Art. 5(4)) -/

/-- Art. 5(4): no evaluation report is required, unless a new evaluation is considered
    necessary under its last subparagraph. -/
def evaluationExempt (a : Application) : Bool :=
  a.type.hasExemptions && a.methodAlreadyEvaluated && !a.newEvaluationNeeded

/-- Art. 5(1) and 5(4): the CRL must submit an evaluation report. -/
def reportRequired (a : Application) : Bool := !evaluationExempt a

/-- Art. 5(4), last subparagraph: where a new evaluation is necessary, the applicant is informed
    and the additional fee procedure of Art. 4(4) applies. -/
def additionalFeeProcedure (a : Application) : Bool :=
  a.type.hasExemptions && a.methodAlreadyEvaluated && a.newEvaluationNeeded

/-- Art. 5(4), last subparagraph: a new evaluation always requires a report. -/
theorem newEvaluation_requires_report (a : Application) (h : a.newEvaluationNeeded = true) :
    reportRequired a = true := by
  simp [reportRequired, evaluationExempt, h]

/-- Art. 5(1) and 5(4): a new additive always requires a report. -/
theorem newAdditive_report (a : Application) (h : a.type = .newAdditive) :
    reportRequired a = true := by
  simp [reportRequired, evaluationExempt, h, AppType.hasExemptions]

/-! ## Fees (Art. 4 and Annex IV) -/

/-- Annex IV, component 1: EUR 2 000, in cents (administration and handling of samples). -/
def componentOne : Nat := 200000

/-- Annex IV, component 2: EUR 4 000, in cents (rapporteur's evaluation). -/
def componentTwo : Nat := 400000

/-- Annex IV, points 1 to 5: the rate listed for an application type, given whether Art. 3(4)
    (`s`) and Art. 5(4) (`e`) apply; `none` where the Annex lists no rate. -/
def annexRate (t : AppType) (s e : Bool) : Option Nat :=
  match t with
  | .newAdditive | .existingProduct => some (componentOne + componentTwo)
  | .newUse =>
      if s && e then some 0 else if s then some componentTwo else none
  | .modification | .renewal =>
      if s && e then some 0
      else if s then some componentTwo
      else if !e then some (componentOne + componentTwo)
      else none

/-- Art. 4(1) and Annex IV: the fee of a single application, in cents, where listed. -/
def annexFee (a : Application) : Option Nat :=
  annexRate a.type (samplesExempt a) (evaluationExempt a)

/-- Reading of Annex IV: component 1 when samples are handled, component 2 when an evaluation
    is made. -/
def componentFee (s e : Bool) : Nat :=
  (if s then 0 else componentOne) + (if e then 0 else componentTwo)

/-- Helper for Annex IV: every listed rate is the component reading. -/
theorem annexRate_eq_component (t : AppType) (s e : Bool) (x : Nat)
    (ht : t.hasExemptions = false → s = false ∧ e = false) (h : annexRate t s e = some x) :
    x = componentFee s e := by
  cases t <;> cases s <;> cases e <;>
    simp_all [annexRate, componentFee, AppType.hasExemptions]

/-- Annex IV: every fee listed for a single application follows the two components. -/
theorem annexFee_eq_component (a : Application) (x : Nat) (h : annexFee a = some x) :
    x = componentFee (samplesExempt a) (evaluationExempt a) := by
  refine annexRate_eq_component a.type _ _ x ?_ h
  intro ht
  simp [samplesExempt, evaluationExempt, ht]

/-- Annex IV: no single application costs more than EUR 6 000. -/
theorem annexFee_le (a : Application) (x : Nat) (h : annexFee a = some x) : x ≤ 600000 := by
  have := annexFee_eq_component a x h
  subst this
  unfold componentFee componentOne componentTwo
  split <;> split <;> omega

/-- Annex IV, point 1: a new feed additive costs EUR 6 000. -/
theorem newAdditive_fee (a : Application) (h : a.type = .newAdditive) :
    annexFee a = some 600000 := by
  simp [annexFee, annexRate, h, componentOne, componentTwo]

/-- Annex IV, point 2: gap; a new use without the Art. 3(4)(a) exemption has no listed rate. -/
theorem newUse_gap (e : Bool) : annexRate .newUse false e = none := by
  cases e <;> rfl

/-- Annex IV, points 4 and 5: gap; no rate is listed where only Art. 5(4) applies. -/
theorem onlyEvaluationExempt_gap (t : AppType) (ht : t = .modification ∨ t = .renewal) :
    annexRate t false true = none := by
  rcases ht with h | h <;> subst h <;> rfl

/-- Annex IV: kinds of groups of applications with multi-analyte methods. -/
inductive GroupKind where
  /-- Same category, functional group and sub-classification, other than chemically defined
      flavourings, zootechnical additives, coccidiostats and histomonostats. -/
  | sameGroup
  /-- More than one chemically defined flavouring. -/
  | chemicallyDefinedFlavourings
  deriving DecidableEq, Repr

/-- Annex IV, point 3: a group of applications submitted together. -/
structure Group where
  /-- Annex IV: the kind of group. -/
  kind : GroupKind
  /-- Annex IV: category of the additives. -/
  category : Category
  /-- Annex IV: number of feed additives in the group. -/
  additives : Nat
  /-- Annex IV and Art. 3(1): number of reference samples submitted (flavouring groups). -/
  referenceSamples : Nat
  /-- Annex IV: number (m) of methods of analysis to be evaluated by the CRL. -/
  methods : Nat
  /-- Annex IV: the applications are submitted simultaneously. -/
  simultaneous : Bool
  /-- Annex IV: the methods are multi-analyte methods (Art. 2(h)). -/
  multiAnalyte : Bool
  /-- Annex IV: same functional group and sub-classification, if applicable. -/
  sameFunctionalGroup : Bool
  deriving DecidableEq, Repr

/-- Annex IV, point 3: the group formula is available. -/
def Group.eligible (g : Group) : Bool :=
  g.simultaneous && g.multiAnalyte && decide (2 ≤ g.additives) &&
    match g.kind with
    | .sameGroup => g.sameFunctionalGroup && g.category != .zootechnical &&
        g.category != .coccidiostats
    | .chemicallyDefinedFlavourings => true

/-- Annex IV: the group fee `EUR 2 000 x n + EUR 4 000 x m`, in cents. -/
def groupRate (n m : Nat) : Nat := componentOne * n + componentTwo * m

/-- Annex IV, point 3: the fee of a group; `n` counts the additives, or for chemically defined
    flavourings the reference samples. -/
def groupFee (g : Group) : Nat :=
  match g.kind with
  | .sameGroup => groupRate g.additives g.methods
  | .chemicallyDefinedFlavourings => groupRate g.referenceSamples g.methods

/-- Annex IV: with one additive and one method the group formula gives the EUR 6 000 of a
    single application. -/
theorem groupRate_one_one : groupRate 1 1 = 600000 := rfl

/-- Annex IV: the group fee grows with the number of additives and of methods. -/
theorem groupRate_mono {n n' m m' : Nat} (hn : n ≤ n') (hm : m ≤ m') :
    groupRate n m ≤ groupRate n' m' := by
  simp only [groupRate, componentOne, componentTwo]
  omega

/-- Annex IV: a group is not always cheaper than separate applications: two additives with three
    methods cost EUR 16 000, against EUR 12 000 for two single applications. -/
theorem group_not_always_cheaper : groupRate 2 3 > 2 * (componentOne + componentTwo) := by
  decide

/-- Annex IV: a group sharing one method is cheaper than separate applications. -/
theorem group_one_method_cheaper (n : Nat) (h : 2 ≤ n) :
    groupRate n 1 < n * (componentOne + componentTwo) := by
  simp only [groupRate, componentOne, componentTwo]
  omega

/-- Annex IV: zootechnical additives never use the same-group formula. -/
theorem zootechnical_no_group (g : Group) (hk : g.kind = .sameGroup)
    (hc : g.category = .zootechnical) : g.eligible = false := by
  simp [Group.eligible, hk, hc]

/-- Art. 4(2): the tasks the fees support, in particular points 2.1, 2.2 and 2.3 of Annex II to
    Regulation 1831/2003 (see `CrlTask`). -/
def feePriorityPoints : List String := ["2.1", "2.2", "2.3"]

/-- Art. 4(3): the fee may be adapted once a year (read as once per calendar year). -/
def adaptationAllowed (previousYears : List Nat) (year : Nat) : Bool :=
  !previousYears.contains year

/-- Art. 4(4): day number by which the applicant notifies disagreement with an additional fee,
    15 days from receipt of the communication. -/
def disagreementDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 15)

/-- Art. 4(4): the disagreement is notified in time. -/
def disagreementTimely (hol : List Date) (receipt notified : Date) : Bool :=
  decide (notified.toDays ≤ disagreementDeadline hol receipt)

/-- Art. 4(4): the applicant has at least the full 15 days. -/
theorem disagreementDeadline_ge (hol : List Date) (r : Date) :
    r.toDays + 15 ≤ disagreementDeadline hol r :=
  days_le_periodEnd hol r 15

/-! ## Evaluation reports (Art. 5) -/

/-- Art. 5(1): the facts that fix the time limit of the full evaluation report. -/
structure ReportTiming where
  /-- Art. 5(1): receipt of a valid application (Art. 8(1) of Regulation 1831/2003). -/
  validReceipt : Date
  /-- Art. 5(1): payment of the fee. -/
  feePaid : Date
  /-- Art. 5(1), second subparagraph: the CRL considers the application very complex. -/
  veryComplex : Bool
  /-- Art. 5(1), third subparagraph: supplementary information cannot be provided or evaluated
      within the time limits. -/
  supplementaryOutOfTime : Bool
  /-- Art. 5(1), third subparagraph: EFSA agrees to a further extension. -/
  efsaAgrees : Bool
  /-- Art. 5(1), third subparagraph: the agreed end day (day number). -/
  agreedEnd : Nat
  /-- Art. 8(1) and (2) of Regulation 1831/2003: days during which EFSA sought supplementary
      information. -/
  efsaSuspendedDays : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1): the period runs from the later of receipt of a valid application and payment of
    the fee. -/
def ReportTiming.start (r : ReportTiming) : Date :=
  if r.validReceipt.toDays ≤ r.feePaid.toDays then r.feePaid else r.validReceipt

/-- Art. 5(1): three months, or four for a very complex application. -/
def periodMonths (veryComplex : Bool) : Nat := if veryComplex then 4 else 3

/-- Art. 5(1), first and second subparagraphs: day number ending the period. -/
def baseDeadline (hol : List Date) (start : Date) (veryComplex : Bool) : Nat :=
  periodEnd hol start (.months (periodMonths veryComplex))

/-- Art. 5(1), fourth subparagraph: EFSA's own opinion deadline under Art. 8(1) of Regulation
    1831/2003. -/
def efsaCap (hol : List Date) (r : ReportTiming) : Nat :=
  EuLaw.Agriculture.FeedAdditives.opinionDeadline hol r.validReceipt r.efsaSuspendedDays

/-- Art. 5(1): day number by which the CRL submits its full evaluation report to EFSA. -/
def reportDeadline (hol : List Date) (r : ReportTiming) : Nat :=
  let base := baseDeadline hol r.start r.veryComplex
  let extended := if r.supplementaryOutOfTime && r.efsaAgrees then max base r.agreedEnd else base
  min extended (efsaCap hol r)

/-- Art. 5(1), fourth subparagraph: the CRL's deadline never exceeds EFSA's. -/
theorem reportDeadline_le_cap (hol : List Date) (r : ReportTiming) :
    reportDeadline hol r ≤ efsaCap hol r :=
  Nat.min_le_right _ _

/-- Art. 5(1), third subparagraph: without EFSA's agreement, no further extension. -/
theorem no_agreement_no_extension (hol : List Date) (r : ReportTiming) (h : r.efsaAgrees = false) :
    reportDeadline hol r = min (baseDeadline hol r.start r.veryComplex) (efsaCap hol r) := by
  simp [reportDeadline, h]

/-- Helper for Art. 5(1): the start is valid when both dates are. -/
theorem start_valid (r : ReportTiming) (hv : r.validReceipt.Valid) (hp : r.feePaid.Valid) :
    r.start.Valid := by
  unfold ReportTiming.start
  split
  · exact hp
  · exact hv

/-- Helper for Art. 5(1): the period never starts before payment. -/
theorem payment_le_start (r : ReportTiming) : r.feePaid ≤ r.start := by
  show r.feePaid.toDays ≤ r.start.toDays
  unfold ReportTiming.start
  split <;> omega

/-- Helper for Art. 5(1): the period never starts before receipt of a valid application. -/
theorem receipt_le_start (r : ReportTiming) : r.validReceipt ≤ r.start := by
  show r.validReceipt.toDays ≤ r.start.toDays
  unfold ReportTiming.start
  split <;> omega

/-- Helper for Art. 5(1): a period of more months ends no earlier. -/
theorem periodEnd_months_mono (hol : List Date) {d : Date} (hd : d.Valid) {a b : Nat}
    (ha : 1 ≤ a) (h : a ≤ b) :
    periodEnd hol d (.months a) ≤ periodEnd hol d (.months b) := by
  have hl : (d.addMonths a).toDays ≤ (d.addMonths b).toDays :=
    EuLaw.Agriculture.FeedAdditives.addMonths_le_of_le hd h
  have hn := nextWorkingDay_mono hol hl
  have ea : (Period.months a).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true (by omega)
  have eb : (Period.months b).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true (by omega)
  unfold periodEnd
  simp only [ea, eb, ite_true]
  simp only [Period.lastDay]
  omega

/-- Art. 5(1), second subparagraph: a very complex application never has an earlier deadline. -/
theorem complex_ge_ordinary (hol : List Date) {d : Date} (hd : d.Valid) :
    baseDeadline hol d false ≤ baseDeadline hol d true :=
  periodEnd_months_mono hol hd (by decide) (by decide)

/-- Art. 5(1): before the cap, the report is never due earlier than three months after payment
    of the fee. -/
theorem baseDeadline_after_payment (hol : List Date) (r : ReportTiming)
    (hv : r.validReceipt.Valid) (hp : r.feePaid.Valid) :
    (r.feePaid.addMonths 3).toDays ≤ baseDeadline hol r.start r.veryComplex := by
  have hs := start_valid r hv hp
  have h1 : (r.feePaid.addMonths 3).toDays ≤ (r.start.addMonths 3).toDays :=
    Date.addMonths_mono hp hs (payment_le_start r) 3
  have h2 := lastDay_le_periodEnd hol r.start (.months 3)
  have h3 : periodEnd hol r.start (.months 3) ≤
      periodEnd hol r.start (.months (periodMonths r.veryComplex)) :=
    periodEnd_months_mono hol hs (by decide) (by cases r.veryComplex <;> decide)
  simp only [Period.lastDay] at h2
  unfold baseDeadline
  omega

/-- Art. 5(2): the elements of the full evaluation report. -/
inductive ReportElement where
  /-- Art. 5(2)(a): suitability of the methods for official controls. -/
  | suitability
  /-- Art. 5(2)(aa): tasks not carried out after a disagreement on additional fees. -/
  | tasksNotCarriedOut
  /-- Art. 5(2)(b): whether testing is necessary. -/
  | testingIndication
  /-- Art. 5(2)(c): whether validation by an intercomparison study is necessary. -/
  | validationIndication
  deriving DecidableEq, Repr

/-- Art. 5(2): the report elements; point (aa) only after a disagreement under Art. 4(4). -/
def reportElements (feeDisagreement : Bool) : List ReportElement :=
  [.suitability] ++ (if feeDisagreement then [.tasksNotCarriedOut] else []) ++
    [.testingIndication, .validationIndication]

/-- Art. 5(2)(aa): the element appears exactly when the applicant disagreed. -/
theorem tasksNotCarriedOut_iff (b : Bool) :
    ReportElement.tasksNotCarriedOut ∈ reportElements b ↔ b = true := by
  cases b <;> simp [reportElements]

/-- Art. 5(3): who may ask for an amendment of the report. -/
inductive Requester where
  /-- Art. 5(3): the Commission. -/
  | commission
  /-- Art. 5(3): the Authority (EFSA). -/
  | authority
  /-- Not listed in Art. 5(3): the applicant. -/
  | applicant
  /-- Not listed in Art. 5(3): a Member State. -/
  | memberState
  deriving DecidableEq, Repr

/-- Art. 5(3): the report may be amended at the request of the Commission or EFSA where (a) the
    conditions of the EFSA opinion differ from those proposed or (b) supplementary information on
    the method was given to EFSA. -/
def amendable (req : Requester) (conditionsDiffer supplementaryToAuthority : Bool) : Bool :=
  (req == .commission || req == .authority) && (conditionsDiffer || supplementaryToAuthority)

/-- Art. 5(3): the applicant cannot itself trigger an amendment. -/
theorem applicant_cannot_amend (c s : Bool) : amendable .applicant c s = false := rfl

/-! ## The consortium and the CRL's tasks (Arts. 6, 13, Annexes I and III) -/

/-- Art. 13 and Annex III: the CRL's tasks in points 2 to 7 of Annex II to Regulation 1831/2003,
    as inserted in 2005. -/
inductive CrlTask where
  /-- Point 2.1: reception, storage and maintenance of samples. -/
  | p2_1
  /-- Point 2.2: evaluation of the method of analysis. -/
  | p2_2
  /-- Point 2.3: full evaluation report to EFSA. -/
  | p2_3
  /-- Point 2.4: testing of the method, where necessary. -/
  | p2_4
  /-- Point 3: coordination of the validation under Art. 10. -/
  | p3
  /-- Point 4: scientific and technical assistance to the Commission. -/
  | p4
  /-- Point 5: special studies on request of the Commission. -/
  | p5
  /-- Point 6: overall coordination of the consortium. -/
  | p6
  /-- Point 7: database of methods of analysis. -/
  | p7
  deriving DecidableEq, Repr

/-- Art. 13 and Annex III: all tasks. -/
def CrlTask.all : List CrlTask := [.p2_1, .p2_2, .p2_3, .p2_4, .p3, .p4, .p5, .p6, .p7]

/-- Art. 13 and Annex III: the list is complete. -/
theorem CrlTask.mem_all (t : CrlTask) : t ∈ CrlTask.all := by cases t <;> decide

/-- Art. 6(1): the consortium assists the CRL with points 2.2, 2.4 and 3. -/
def consortiumAssists : CrlTask → Bool
  | .p2_2 | .p2_4 | .p3 => true
  | _ => false

/-- Art. 4(2): the fees support in particular points 2.1, 2.2 and 2.3. -/
def feePriority : CrlTask → Bool
  | .p2_1 | .p2_2 | .p2_3 => true
  | _ => false

/-- Arts. 4(2) and 6(1): the evaluation (point 2.2) is the only task both fee-priority and
    assisted by the consortium. -/
theorem shared_task (t : CrlTask) : (feePriority t && consortiumAssists t) = true ↔ t = .p2_2 := by
  cases t <;> decide

/-- Annex I: requirements for laboratories of the consortium. -/
structure LabProfile where
  /-- Annex I(a): designated by a Member State for the consortium. -/
  designated : Bool
  /-- Annex I(b): suitably qualified and trained staff. -/
  qualifiedStaff : Bool
  /-- Annex I(c): equipment for the analysis of feed additives. -/
  equipment : Bool
  /-- Annex I(d): adequate administrative infrastructure. -/
  administration : Bool
  /-- Annex I(e): data-processing capacity. -/
  dataProcessing : Bool
  /-- Annex I(f): confidentiality, in particular under Art. 18 of Regulation 1831/2003. -/
  confidentiality : Bool
  /-- Annex I(g): knowledge of international standards and practices. -/
  standardsKnowledge : Bool
  /-- Annex I(h): accredited, for example to ISO 17025. -/
  accredited : Bool
  /-- Annex I(h): in the process of accreditation. -/
  accreditationInProgress : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2) and Annex I: the laboratory may participate in the consortium. -/
def LabProfile.meetsAnnexI (l : LabProfile) : Bool :=
  l.designated && l.qualifiedStaff && l.equipment && l.administration && l.dataProcessing &&
    l.confidentiality && l.standardsKnowledge && (l.accredited || l.accreditationInProgress)

/-- Art. 6(2) and Annex I(a): without designation by a Member State, no participation. -/
theorem undesignated_excluded (l : LabProfile) (h : l.designated = false) :
    l.meetsAnnexI = false := by
  simp [LabProfile.meetsAnnexI, h]

/-- Art. 6(2): the list published by the CRL after the designations and withdrawals
    communicated by the Member States (identifiers of laboratories). -/
def listAfter (current : List Nat) : List (Bool × Nat) → List Nat
  | [] => current
  | (true, l) :: rest => listAfter (if current.contains l then current else current ++ [l]) rest
  | (false, l) :: rest => listAfter (current.filter (· != l)) rest

/-- Art. 6(3): the list has effect only from 5 February 2026. -/
def listInEffect (d : Date) : Bool := decide (firstListEffective ≤ d)

/-! ## Rapporteur and comments (Arts. 7 to 9) -/

/-- Art. 7(1): the rapporteur is a laboratory of the consortium or the CRL itself. -/
inductive Rapporteur where
  /-- Art. 7(1), first subparagraph: a laboratory, by identifier. -/
  | lab (id : Nat)
  /-- Art. 7(1), second subparagraph: the CRL. -/
  | crl
  deriving DecidableEq, Repr

/-- Art. 7(3): day number by which the laboratories comment, 20 days from receipt of the
    initial report. -/
def commentsDeadline7 (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 20)

/-- Art. 9(1): day number by which the consortium laboratories comment, 20 days from receipt. -/
def commentsDeadline9 (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 20)

/-- Arts. 7(3) and 9(1): the two provisions set the same time limit. -/
theorem comments_same (hol : List Date) (r : Date) :
    commentsDeadline7 hol r = commentsDeadline9 hol r := rfl

/-- Art. 8: the duties of the rapporteur laboratory, in order. -/
inductive RapporteurDuty where
  /-- Art. 8(a): initial evaluation report, sent for comments. -/
  | initialReport
  /-- Art. 8(b): compilation of comments and revised report. -/
  | revisedReport
  /-- Art. 8(c): revised report to the CRL in time for Art. 5(1). -/
  | submitToCrl
  /-- Art. 8(d): amendment on supplementary data, if requested by the CRL. -/
  | amendment
  deriving DecidableEq, Repr

/-- Art. 8: the duties owed; point (d) only on request of the CRL. -/
def rapporteurDuties (crlRequestsAmendment : Bool) : List RapporteurDuty :=
  [.initialReport, .revisedReport, .submitToCrl] ++
    (if crlRequestsAmendment then [.amendment] else [])

/-- Art. 8(c): the revised report reaches the CRL before the Art. 5(1) deadline (read as
    a lower bound of "in sufficient time"). -/
def revisedInTime (hol : List Date) (r : ReportTiming) (submitted : Date) : Bool :=
  decide (submitted.toDays < reportDeadline hol r)

/-! ## Testing and validation (Art. 10), reporting and guidance (Arts. 11 and 12) -/

/-- Art. 10(1): day number by which the applicant agrees to the testing or validation document,
    15 days from receipt. -/
def agreementDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 15)

/-- Art. 10(2): day number by which the CRL supplements its report with an addendum, 30 days from
    the availability of the results. -/
def addendumDeadline (hol : List Date) (resultsAvailable : Date) : Nat :=
  periodEnd hol resultsAvailable (.days 30)

/-- Art. 10(1): the document and the special fee are needed exactly when testing or validation
    is necessary. -/
def specialFeeDocument (testingNeeded validationNeeded : Bool) : Bool :=
  testingNeeded || validationNeeded

/-- Arts. 4(4) and 10(1): both 15-day periods end on the same day for the same receipt. -/
theorem fifteen_day_limits_agree (hol : List Date) (r : Date) :
    disagreementDeadline hol r = agreementDeadline hol r := rfl

/-- Art. 10(2): later results never bring the addendum forward. -/
theorem addendumDeadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    addendumDeadline hol a ≤ addendumDeadline hol b :=
  periodEnd_days_mono h hol 30

/-- Art. 11: the bodies involved in the annual report. -/
inductive Body where
  /-- Art. 11: the CRL prepares the report. -/
  | crl
  /-- Art. 11: the consortium contributes. -/
  | consortium
  /-- Art. 11: the Commission receives it. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 11: the annual report goes to the Commission. -/
def annualReportRecipient : Body := .commission

/-- Art. 12: topics of the CRL's guidance. -/
inductive GuidanceTopic where
  /-- Art. 12(1)(a): reference samples. -/
  | referenceSamples
  /-- Art. 12(1)(b): testing of methods. -/
  | testing
  /-- Art. 12(1)(c): validation of methods. -/
  | validation
  /-- Art. 12(1)(d): methods submitted under Annex II, point 2.6, to Regulation 429/2008. -/
  | methodRequirements
  /-- Art. 12(2): guidance for national reference laboratories, including criteria for
      appointing rapporteurs. -/
  | nationalLaboratories
  deriving DecidableEq, Repr

/-- Art. 12: whether the guidance is addressed to applicants (paragraph 1) or to national
    reference laboratories (paragraph 2). -/
def GuidanceTopic.forApplicants : GuidanceTopic → Bool
  | .nationalLaboratories => false
  | _ => true

end EuLaw.Food.FeedAdditivesLab
