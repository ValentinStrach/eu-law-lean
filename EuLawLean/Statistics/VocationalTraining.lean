import EuLawLean.Statistics.NACE

/-!
# Regulation (EC) No 1552/2005 on statistics relating to vocational training in enterprises

In force on 12 December 2026. Original (OJ L 255, 30.9.2005, p. 1):
<https://eur-lex.europa.eu/eli/reg/2005/1552/oj>. Consolidation 02005R1552-20090807:
<https://eur-lex.europa.eu/eli/reg/2005/1552/2009-08-07/eng>. This incorporates Regulation
1893/2006, Art. 19 (NACE Rev. 2 and deletion of Art. 2(2)), and Regulation 596/2009, Annex,
point 3.6 (Commission powers). Regulation 2025/447, Arts. 2, 5 and 8(4), already adopted,
changes Arts. 4 and 7 and the implementing annexes for periods starting from 1 January 2030:
<https://eur-lex.europa.eu/eli/reg/2025/447/oj>. The domain-specific switch is also in
Delegated Regulation 2023/137, Art. 2(2)(e), implemented in the NACE module.

The first year comes from Regulation 198/2006, Art. 2. Its Annexes I and II as replaced
by Regulation 1153/2014 supply the questionnaire routes and size strata used below:
<https://eur-lex.europa.eu/eli/reg/2006/198/2014-11-19/eng> and
<https://eur-lex.europa.eu/eli/reg/2014/1153/oj>. We read the two references to 2015 in
the routing instruction for section 7 as the reference year, as in its introductory sentence.
These implementing rules are for the questionnaire from 2015, not a reconstruction of past
questionnaires. The historical scope and timetable include the first survey.

Art. 1 establishes the common statistical framework. Art. 3 concerns Member State collections.
An enterprise in the population need not be sampled (Art. 7(1)), and even a sampled enterprise
need not answer every question (Art. 8). In particular, the Art. 3(2)(b) expenditure field is
not an extra question inferred for section 9 of Annex I.

Assumptions: activity letters are supplied in the revision for the reference year. Additional
activities and extensions are assessed for the candidate in the Member State concerned. We
model size extensions for enterprises in the activity scope. No common lower cut-off is inferred.
Dates supplied as inputs are valid. Time limits use Regulation 1182/71, Art. 3, with the
applicable holidays as a parameter. Deadline checks test the upper limit for an otherwise
possible submission. Qualitative assessments are inputs.

Outside the model: national implementing decisions, the full variable tables, precision formula,
imputation, technical specifications, the general confidentiality regime, follow-up proposals
under Art. 12(2), implementing powers and committee procedures (Arts. 13 and 14), and
financing beyond the first-year trigger.
-/

namespace EuLaw.Statistics.VocationalTraining

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Survey years and the statistical population -/

/-- Art. 10(1)-(3), Regulation 198/2006 Art. 2: calendar years starting in 2005, five years apart. -/
def referenceYear (y : Nat) : Bool :=
  decide (2005 ≤ y ∧ (y - 2005) % 5 = 0)

/-- Art. 10(3): the next collection year is exactly five years later. -/
theorem next_collection {y : Nat} (h : referenceYear y = true) :
    referenceYear (y + 5) = true ∧
    ∀ z, y < z → z < y + 5 → referenceYear z = false := by
  simp only [referenceYear, decide_eq_true_eq, decide_eq_false_iff_not] at *
  constructor
  · omega
  · intro z hz hz'
    omega

/-- Art. 15(1), Art. 10(2) and Regulation 198/2006 Art. 2: the specific Commission contribution
    to collection, processing and transmission costs is required for the first year alone. -/
def firstYearContribution (y : Nat) : Bool := y == 2005

/-- Art. 4, Art. 7(2)(a) and Art. 10(1): use the start of the reference year. The date sent
    cannot trigger the switch under Regulation 2025/447 Art. 8(4). -/
def revision (y : Nat) : Option NACE.Revision :=
  NACE.revisionFor .vocationalTraining ⟨⟨y, 1, 1⟩, ⟨y, 12, 31⟩, none⟩

/-- Art. 4 and Regulation 2025/447 Art. 8(4): even a late transmission keeps its revision. -/
theorem revision_independent_of_dispatch (y : Nat) (sent : Date) :
    NACE.revisionFor .vocationalTraining ⟨⟨y, 1, 1⟩, sent, none⟩ = revision y := by
  rfl

/-- Art. 4 and Art. 7(2)(a) as amended by Regulation 2025/447 Art. 2, read with Art. 8(4)
    of that Regulation: exactly the survey years from 2030 use the new classification. -/
theorem rev21_iff {y : Nat} (hy : referenceYear y = true) :
    revision y = some .rev2_1 ↔ 2030 ≤ y := by
  have valid : (Date.mk y 1 1).Valid := by
    simp [referenceYear] at hy
    simp [Date.Valid, daysInMonth]
    omega
  have start : (Date.mk 2030 1 1) ≤ (Date.mk y 1 1) ↔ 2030 ≤ y := by
    have d : (Date.mk 2030 1 1).Valid := by decide
    constructor
    · intro h
      have hk := Date.key_le_of_toDays_le d valid h
      simp only [Date.key] at hk
      omega
    · intro h
      apply Date.toDays_le_of_key_le d valid
      simp only [Date.key]
      omega
  simp only [revision, NACE.revisionFor, NACE.Domain.trigger, NACE.Trigger.met,
    decide_eq_true_eq, start, NACE.Domain.rev2From]
  by_cases h : 2030 ≤ y
  · simp [h]
  · simp only [h, ↓reduceIte]
    split <;> simp

/-- Art. 4: C-K and O in the original text, B-N and R-S under Regulation 1893/2006
    Art. 19(3), then B-O and S-T under Regulation 2025/447 Art. 2(1). These are minima. -/
def minimumSections (y : Nat) : List Char :=
  match revision y with
  | some .rev1_1 => "CDEFGHIJKO".toList
  | some .rev2 =>
      match NACE.AmendedAct.reg1552_2005.scope with
      | some s => s.sections.map NACE.Section2.letter
      | none => []
  | some .rev2_1 => "BCDEFGHIJKLMNOST".toList
  | none => []

/-- Art. 2(1), Regulation 696/93 Annex, Section III A: a candidate combination of legal units.
    The activity and employee count are inputs for Arts. 4 and 5(1). -/
structure Candidate where
  producesGoodsOrServicesAsUnit : Bool
  autonomousDecisions : Bool
  smallestSuchCombination : Bool
  naceSection : Char
  employees : Nat

/-- Art. 2(1): operational autonomy includes allocating current resources. A single legal unit
    may suffice, and there is no requirement that the enterprise have just one location. -/
def Candidate.isEnterprise (c : Candidate) : Bool :=
  c.producesGoodsOrServicesAsUnit && c.autonomousDecisions && c.smallestSuchCombination

/-- Arts. 4 and 5(2): each decision must cover this candidate. The national route takes account
    of domestic size distribution and changing policy needs. The Commission route requires a
    decision and a substantial improvement in both representativeness and quality. -/
structure Extension where
  additionalActivity : Bool := false
  nationalSizeDecision : Bool := false
  sizeDistributionConsidered : Bool := false
  policyNeedsConsidered : Bool := false
  commissionSizeDecision : Bool := false
  substantialRepresentativenessGain : Bool := false
  substantialQualityGain : Bool := false

/-- Art. 5(2): no inference from the expected benefits alone to an adopted extension. -/
def Extension.extendsSize (x : Extension) : Bool :=
  (x.nationalSizeDecision && x.sizeDistributionConsidered && x.policyNeedsConsidered) ||
    (x.commissionSizeDecision && x.substantialRepresentativenessGain && x.substantialQualityGain)

/-- Art. 5(1),(2) with Arts. 2 and 4: membership of the survey population for a given year.
    The threshold counts employees, separately from the sampling strata in Art. 7.
    The year selects the NACE revision here. The collection cycle is checked by respondent. -/
def statisticalUnit (y : Nat) (c : Candidate) (x : Extension := {}) : Bool :=
  c.isEnterprise && ((minimumSections y).contains c.naceSection || x.additionalActivity) &&
    (decide (10 ≤ c.employees) || x.extendsSize)

/-- Art. 5(1): in a minimum activity without a size extension, ten is necessary and sufficient. -/
theorem ordinary_threshold (y : Nat) (c : Candidate) (x : Extension)
    (he : c.isEnterprise = true) (ha : c.naceSection ∈ minimumSections y)
    (hx : x.extendsSize = false) :
    statisticalUnit y c x = true ↔ 10 ≤ c.employees := by
  simp [statisticalUnit, he, ha, hx]

/-- Art. 5(2): every small unit in scope has a decision meeting the relevant conditions,
    even when Art. 4 covers additional activities. -/
theorem below_ten_requires_extension {y : Nat} {c : Candidate} {x : Extension}
    (hu : statisticalUnit y c x = true) (hs : c.employees < 10) :
    (x.nationalSizeDecision = true ∧ x.sizeDistributionConsidered = true ∧
       x.policyNeedsConsidered = true) ∨
      (x.commissionSizeDecision = true ∧ x.substantialRepresentativenessGain = true ∧
       x.substantialQualityGain = true) := by
  simpa [Extension.extendsSize, Nat.not_le.mpr hs, and_assoc] using
    (Bool.and_eq_true _ _ |>.mp hu).2

/-- Arts. 4 and 5: extensions preserve the entire mandatory population. -/
theorem extensions_preserve_units {y : Nat} {c : Candidate} (x : Extension)
    (h : statisticalUnit y c {} = true) : statisticalUnit y c x = true := by
  simp [statisticalUnit, Extension.extendsSize] at h
  simp [statisticalUnit, h.1.1, h.1.2, h.2]

/-! ## The Member State collection and the enterprise questionnaire -/

/-- Art. 3(1)(a)-(l) and Art. 3(2)(a),(b): distinct fields, including separate spending items. -/
inductive Field where
  | policyAndStrategy | organisationAndForms | socialPartners | accessVolumeContent
  | ictSkills | smeAccessAndNeeds | publicMeasures | equalAccessBySexAndAge
  | disadvantagedWorkers | contractTypes | continuingFinanceAndIncentives | evaluation
  | initialParticipants | initialTotalExpenditure
  deriving DecidableEq, Repr

/-- Art. 3(1),(2): continuing vocational training (CVT) and initial vocational training (IVT). -/
inductive Training where
  | continuing | initial
  deriving DecidableEq, Repr

/-- Art. 3(1),(2): minimum fields for each branch, in point order. -/
def requiredFields : Training → List Field
  | .continuing => [.policyAndStrategy, .organisationAndForms, .socialPartners, .accessVolumeContent,
      .ictSkills, .smeAccessAndNeeds, .publicMeasures, .equalAccessBySexAndAge,
      .disadvantagedWorkers, .contractTypes, .continuingFinanceAndIncentives, .evaluation]
  | .initial => [.initialParticipants, .initialTotalExpenditure]

/-- Art. 3(1),(2): no field can be counted against both requirements. -/
theorem fields_disjoint (f : Field) :
    f ∈ requiredFields .continuing ↔ f ∉ requiredFields .initial := by
  cases f <;> decide

/-- Art. 3(1),(2): a State must obtain the fields of both branches, from the sources in Art. 6. -/
def collectionComplete (fields : List Field) : Bool :=
  (requiredFields .continuing ++ requiredFields .initial).all fields.contains

/-- Art. 8(1),(2), Regulation 198/2006 Annex I sections 4 and 9: B1a/B1b, any of B2a-B2e,
    and F1 (IVT participants usually employed by the enterprise). -/
structure Provision where
  internalCourses : Bool := false
  externalCourses : Bool := false
  otherCVT : Bool := false
  ivtParticipants : Bool := false

/-- Art. 8(1)(a),(b) and Regulation 198/2006 Annex I sections 5-9: the routed blocks. -/
inductive Block where
  | courseParticipants | courseCosts | qualityAndDifficulties | nonProvisionReasons
  | ivtPresence | ivtReasons
  deriving DecidableEq, Repr

/-- Art. 8(1),(2) and Regulation 198/2006 Annex I: for a sampled respondent, sections 5-6
    require courses; sections 7 and 8 turn on any CVT. Section 9 asks F1 of everyone, F2 if F1. -/
def asked (p : Provision) (block : Block) : Bool :=
  let courses := p.internalCourses || p.externalCourses
  let training := courses || p.otherCVT
  match block with
  | .courseParticipants | .courseCosts => courses
  | .qualityAndDifficulties => training
  | .nonProvisionReasons => !training
  | .ivtPresence => true
  | .ivtReasons => p.ivtParticipants

/-- Art. 8(1) and Regulation 198/2006 Annex I sections 7-8: a respondent gets exactly one
    of these blocks, independently of IVT. -/
theorem complementary_blocks (p : Provision) :
    asked p .nonProvisionReasons = !asked p .qualityAndDifficulties := rfl

/-! ## Sources, sampling and replies -/

/-- Art. 6(1),(4): administrative or other sources supplement the enterprise survey. -/
structure Supplement where
  relevant : Bool
  timely : Bool

/-- Art. 6(1),(2),(4) and Art. 7(1),(2): survey and minimum breakdown requirements. -/
structure Survey where
  enterpriseSample : Bool
  reducesBurden : Bool
  administrativeSimplification : Bool
  replyModalitiesSet : Bool
  reflectsPopulation : Bool
  byActivity : Option NACE.Revision
  bySize : Bool
  supplements : List Supplement := []

/-- Art. 6(1),(2),(4), Art. 7(1),(2)(a),(b) and Art. 10: a sample survey, alone or with
    suitable supplements, permitting EU breakdowns using the applicable NACE and enterprise size.
    The State sets reply arrangements and applies both simplification principles. -/
def Survey.acceptable (s : Survey) (y : Nat) : Bool :=
  referenceYear y && s.enterpriseSample && s.reducesBurden && s.administrativeSimplification &&
    s.replyModalitiesSet && s.reflectsPopulation &&
    s.byActivity == revision y && s.bySize && s.supplements.all fun a => a.relevant && a.timely

/-- Art. 6(1) and Art. 7(1): no combination of administrative sources replaces the sample. -/
theorem no_sources_alone (s : Survey) (y : Nat) :
    Survey.acceptable { s with enterpriseSample := false } y = false := by
  simp [Survey.acceptable]

/-- Art. 7(2)(b),(3), Regulation 198/2006 Annex II point 2 as replaced by 1153/2014:
    lower bounds of the minimum size strata. The two size indents remain unchanged by
    Regulation 2025/447 Annex IV point 2. Population is in inhabitants. -/
def sizeBounds (population : Nat) : List Nat :=
  if population < 50000000 then [10, 50, 250] else [10, 20, 50, 250, 500, 1000]

/-- Art. 7(2)(b),(3), Regulation 198/2006 Annex II point 2: identify a stratum by its lower
    bound in persons employed. The minimum scheme supplies no class below ten. -/
def sizeStratum (population personsEmployed : Nat) : Option Nat :=
  (sizeBounds population).reverse.find? (· ≤ personsEmployed)

/-- Art. 7(3), Regulation 198/2006 Annex II points 2-3: twenty activity categories crossed
    with three or six size bands give sixty or one hundred and twenty cells. -/
theorem minimum_cells (population : Nat) :
    20 * (sizeBounds population).length = if population < 50000000 then 60 else 120 := by
  unfold sizeBounds
  split <;> rfl

/-- Art. 6(2),(3): the national survey specifies the reply deadline. Check the requested
    properties of a reply, separately from the Member State's deadline to Eurostat. -/
def replyMeetsRequest (prescribed received : Date) (correct complete : Bool) : Bool :=
  correct && complete && decide (received ≤ prescribed)

/-- Art. 7(1) with Arts. 5 and 10: a respondent is a statistical unit selected into the
    sample for a collection year. Providing training is not a condition of selection. -/
def respondent (y : Nat) (c : Candidate) (x : Extension) (selected : Bool) : Bool :=
  referenceYear y && statisticalUnit y c x && selected

/-! ## Data and quality reports to Eurostat -/

/-- Art. 11(4) and Art. 9(2): distinct deliverables to Eurostat. -/
inductive ReturnKind where
  | data | quality
  deriving DecidableEq, Repr

/-- Art. 11(4) and Art. 9(2): both clocks start at the end of the same reference year. -/
def months : ReturnKind → Nat
  | .data => 18
  | .quality => 21

/-- Art. 10(1), Art. 11(4) and Art. 9(2): inclusive last day as a day number, with the
    working-day adjustment of Regulation 1182/71 Art. 3(4),(5). -/
def deadline (hol : List Date) (y : Nat) (k : ReturnKind) : Nat :=
  periodEnd hol ⟨y, 12, 31⟩ (.months (months k))

/-- Art. 11(4), Art. 9(2): the unadjusted limits are 30 June and 30 September of year y+2.
    Both target months lack a 31st (Regulation 1182/71 Art. 3(2)(c)). -/
theorem nominal_dates (y : Nat) :
    (Date.mk y 12 31).addMonths (months .data) = ⟨y + 2, 6, 30⟩ ∧
    (Date.mk y 12 31).addMonths (months .quality) = ⟨y + 2, 9, 30⟩ := by
  have a : (y * 12 + 11 + 18) / 12 = y + 2 := by omega
  have b : (y * 12 + 11 + 18) % 12 = 5 := by omega
  have c : (y * 12 + 11 + 21) / 12 = y + 2 := by omega
  have d : (y * 12 + 11 + 21) % 12 = 8 := by omega
  simp only [months, Date.addMonths, show 12 - 1 = (11 : Nat) by decide, a, b, c, d]
  exact ⟨rfl, rfl⟩

/-- Art. 11(4), Art. 9(2): in a common holiday calendar, the data deadline never falls
    after the report deadline. Even a very long closure preserves this weak ordering. -/
theorem data_before_report (hol : List Date) (y : Nat) :
    deadline hol y .data ≤ deadline hol y .quality := by
  have h : (Date.mk y 12 31).addMonths (months .data) ≤
      (Date.mk y 12 31).addMonths (months .quality) := by
    rw [(nominal_dates y).1, (nominal_dates y).2]
    change (Date.mk (y + 2) 6 30).toDays ≤ (Date.mk (y + 2) 9 30).toDays
    simp only [Date.toDays, daysBeforeMonth]
    omega
  have mono {a b : Nat} (c : Nat) (hab : a ≤ b) : max a c ≤ max b c := by omega
  exact mono (secondWorkingDay hol ⟨y, 12, 31⟩) (nextWorkingDay_mono hol h)

/-- Art. 11(2)-(4): enterprise microdata sent to Eurostat. The horizontal confidentiality
    assessment is an input. Use the identifiers of Regulation 223/2009 Art. 3(9),(10). -/
structure Microdata where
  identifiers : EuropeanStatistics.Identifiers
  confidentialityRespected : Bool
  electronic : Bool
  technicalFormat : Bool
  interchangeStandard : Bool
  complete : Bool
  correct : Bool

/-- Art. 11(2)-(4) and Art. 10: reject directly identifying data even if all other
    confidentiality requirements were satisfied. -/
def Microdata.acceptable (m : Microdata) (hol : List Date) (y : Nat) (sent : Date) : Bool :=
  referenceYear y && m.identifiers.classify != .direct && m.confidentialityRespected &&
    m.electronic && m.technicalFormat && m.interchangeStandard && m.complete && m.correct &&
    decide (sent.toDays ≤ deadline hol y .data)

/-- Art. 11(2): including a public identification number defeats an otherwise valid return. -/
theorem no_public_identifier (m : Microdata) (hol : List Date) (y : Nat) (sent : Date)
    (h : m.identifiers.publicIdNumber = true) : m.acceptable hol y sent = false := by
  simp [Microdata.acceptable, EuropeanStatistics.Identifiers.classify, h]

/-- Art. 9(2) and Art. 10: send all requested quality information and disclose every possible
    methodological breach. The existence of a breach alone does not disqualify the report. -/
def qualityReport (hol : List Date) (y : Nat) (sent : Date)
    (allInformation possibleBreaches allBreachesDisclosed : Bool) : Bool :=
  referenceYear y && allInformation && (!possibleBreaches || allBreachesDisclosed) &&
    decide (sent.toDays ≤ deadline hol y .quality)

/-- Art. 12(1): one-off Commission report to Parliament and Council after consultation,
    assessing benefits against burden and addressing improvements and necessary amendments. -/
def implementationReport (sent : Date) (consulted benefitsAgainstBurden improvements : Bool) :
    Bool :=
  consulted && benefitsAgainstBurden && improvements && decide (sent ≤ Date.mk 2010 10 20)

/-- Art. 16: twentieth day after publication in OJ L 255 of 30 September 2005. -/
def inForceFrom : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2005, 9, 30⟩ (some .twentiethDay)

end EuLaw.Statistics.VocationalTraining
