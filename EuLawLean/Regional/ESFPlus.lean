import EuLawLean.Regional.CPR2021

/-!
# Regulation (EU) 2021/1057 establishing the European Social Fund Plus (ESF+)

Source: Regulation (EU) 2021/1057 of the European Parliament and of the Council of 24 June 2021
establishing the European Social Fund Plus (ESF+) and repealing Regulation (EU) No 1296/2013,
OJ L 231, 30.6.2021, p. 21, ELI <https://eur-lex.europa.eu/eli/reg/2021/1057/oj>, consolidated
version 02021R1057-20250920 retrieved from CELLAR on 11 December 2026
(<http://publications.europa.eu/resource/celex/02021R1057-20250920>).

## Legal status on 11 December 2026

* In force since 1 July 2021 (Art. 42: day following publication on 30 June 2021); the EaSI
  strand applies from 1 January 2021 (Art. 42, second paragraph).
* Amended three times; CELLAR lists exactly these amending acts (SPARQL query on
  `resource_legal_amends_resource_legal`, 11 December 2026):
  * M1: Regulation (EU) 2024/795 (STEP), OJ L of 29.2.2024: Art. 12a.
  * M2: Regulation (EU) 2024/3236 (RESTORE, natural disasters), OJ L of 23.12.2024: Art. 12b.
  * M3: Regulation (EU) 2025/1913 (mid-term review), OJ L of 19.9.2025: Art. 5a, Arts. 12a(1)
    and 12a(2) first subparagraph as replaced, Arts. 12c and 12d.
* Pending, not modelled: the Commission proposals of July 2025 for the 2028-2034 multiannual
  financial framework, which would fold the ESF+ into National and Regional Partnership Plans.

## Provisions modelled

* Arts. 2, 4, 13, 15, 18: definitions used below (microenterprise, result indicator periods), the
  13 specific objectives (a) to (m) and the groups the other articles refer to; temporary
  support limited to 18 months (Art. 4(3)).
* Art. 5: the budget, checked against the CPR amounts (Art. 110(2), (5) and 110(1)(e) of
  Regulation 2021/1060, modelled in `CPR2021` and `ERDF`).
* Art. 5a: the mid-term review rules (1,5 % or 9,5 % pre-financing in 2026, the 10 % threshold
  with the reallocations that count and those that do not, 31 December 2030, final accounting
  year, 10 points co-financing uplift), proved equal to Art. 7a of the ERDF Regulation on the
  same programme facts.
* Art. 7: thematic concentration (5 % child poverty, 25 % social inclusion, 3 % most deprived not
  counted for the other two, 12,5 % youth, outermost regions, exclusions of Art. 7(7), 7(8) and
  Art. 12c(2)). Art. 9(2): 0,25 % capacity building. Arts. 10 and 11: dedicated priorities.
* Arts. 12a to 12d: STEP, natural disasters, civil preparedness and defence skills,
  decarbonisation: pre-financing, deadlines, co-financing, the shared 10 % disaster ceiling with
  the ERDF, the disaster derogations from Arts. 4(3) and 19(4), security derogations.
* Co-financing of each kind of priority (Arts. 5a(8), 10, 12a(2), 12b(8), 12c(5), 12d(6), 14(4)
  over Art. 112(3) CPR).
* Arts. 16, 19, 21, 22, 23, 24: material deprivation: ineligible costs, accompanying measures,
  free distribution, the 1 % and 7 % flat rates, the survey dates, audit of end recipients.
* EaSI and final provisions: eligible entities (Art. 27), third countries (Art. 29),
  evaluation dates (Art. 34), delegated acts (Art. 37), the ESF+ Committee (Art. 39),
  transitional provisions and repeal (Arts. 40, 41), dates (Art. 42).

## Arithmetic and assumptions

* Amounts are natural numbers of euros (2018 prices where the text says so). Percentages are
  basis points (1 % = 100 bp). "At least p bp of x" is checked without division as
  `p * x ≤ 10000 * a`. Flat-rate amounts are rounded down to the euro.
* Art. 7(7), 7(8) and Art. 12c(2): the specific additional allocation of outermost and
  Protocol 6 regions, technical assistance and the Art. 12c dedicated priorities are left out of
  the base of the Art. 7 percentages; the amounts given for the numerators must exclude them too.
* Art. 7(5) second subparagraph: the most deprived resources are excluded from the numerators of
  Art. 7(3) and 7(4) (the input amounts for those paragraphs exclude them). No such exclusion is
  written between Art. 7(3), 7(4) and 7(6): child poverty actions under Art. 4(1)(h) to (l) count
  for both Art. 7(3) and 7(4), and youth actions may also count for Art. 7(3).
* Art. 2(1)(12): "annual turnover or balance sheet below EUR 2 000 000" is read as one of the
  two below the threshold (`isMicroenterprise`); the reading requiring both is
  `isMicroenterpriseBoth`, and the two are shown to differ.
* Arts. 5a(8), 12c(5), 12d(6): each "increase by 10 percentage points above the co-financing
  rate applicable" is read as applying to the rate that results from the other derogations
  (`maxRateBp`): a 12c or 12d priority in a bordering programme gets 20 points, and the border
  uplift also raises the rates of Art. 10 (90 %), Art. 12b(8) and Art. 14(4) (95 %), all capped at
  100 %. The other reading (`maxRateBpSingle`) treats Art. 5a(8) as a derogation from Art. 112(3)
  CPR only: the priority gets the higher of its own rate and the CPR rate plus 10 points. The two
  are proved to coincide for general and STEP priorities and to differ by at most 10 points.
* Time limits "within" a period (Arts. 12a(2), 12b(1), 12b(2), 12b(7), 12c(3), 12d(4), 37(6))
  are computed with Art. 3(2) of Regulation 1182/71 without the Art. 3(4) extension to the next
  working day, as in the ERDF model, because public holidays are an input. The variants
  `disasterQualifiesWorking` and `disasterSubmissionDeadlineWorking` take a holiday list and
  apply Art. 3(4); they are proved never to be stricter.
* Art. 4(3): the 18 months include the first day of the authorised period, so the period ends on
  the day before the same date 18 months later. Art. 12b(4) and 12b(5) count from the disaster,
  an event, whose day is not counted (Art. 3(1) of Regulation 1182/71).
* Art. 12b(5): "in any event after 1 January 2024" is read as "on or after", in line with the
  window of Art. 12b(1); a delivery must also not precede the disaster it responds to, which
  makes the 1 January 2024 bound a consequence (`exempt_delivery_from_2024`).
* Art. 14(4): "may be increased to 95 %" is modelled as a ceiling of 95 % for such priorities,
  subject to the 5 % cap on the national resources concerned.
* Art. 12b(2), 12b(4), 12b(5): "the date on which the natural disaster occurred" is taken as the
  date of the first occurrence of damage, as in Art. 12b(1) and in the ERDF model.
* Art. 22(1)(c): where both purchased food and food disposed of under Art. 16 of Regulation
  1308/2013 are distributed, the 7 % flat rate is applied to each basis and the two are added.
* Facts such as whether a Member State is above the Union average, a region borders Russia,
  Belarus or Ukraine, or a disaster was recognised are inputs.

Not modelled: the EaSI operational objectives and actions (Arts. 25, 26) beyond their names, its
work programme, monitoring and audits (Arts. 30 to 33, 35, 36), Annexes I to IV (indicators),
the content of Arts. 1, 3, 6, 8, 12, 17, 20, 28 and 38.
-/

namespace EuLaw.Regional.ESFPlus

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Dates (Arts. 41, 42) -/

/-- Art. 42: publication of Regulation 2021/1057 in the OJ, 30 June 2021, from which entry into
    force is counted. -/
def publication : Date := ⟨2021, 6, 30⟩

/-- Art. 42, first paragraph: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce publication (some .dayFollowing)

/-- Art. 42, second paragraph: the Regulation applies from 1 January 2021 to the EaSI strand. -/
def easiApplies : Date := ⟨2021, 1, 1⟩

/-- Art. 41(1): Regulation (EU) No 1296/2013 (EaSI 2014-2020) is repealed with effect from
    1 January 2021. -/
def reg1296Repealed : Date := ⟨2021, 1, 1⟩

/-- Art. 42: the EaSI strand applies retroactively, before entry into force. -/
theorem easi_retroactive : easiApplies < inForce := by decide

/-- Arts. 41(1) and 42: no gap between the repeal of Regulation 1296/2013 and the EaSI strand. -/
theorem no_gap_easi : reg1296Repealed = easiApplies := rfl

/-- The amending acts, which inserted Art. 5a, Arts. 12a to 12d. -/
inductive Amendment where
  | base
  /-- M1: Regulation (EU) 2024/795 (STEP), Art. 12a. -/
  | step
  /-- M2: Regulation (EU) 2024/3236 (natural disasters), Art. 12b. -/
  | restore
  /-- M3: Regulation (EU) 2025/1913 (mid-term review), Arts. 5a, 12c, 12d. -/
  | midTerm
  deriving DecidableEq, Repr

/-- OJ publication date of each act (Art. 42 for the base act). -/
def Amendment.published : Amendment → Date
  | .base => publication
  | .step => ⟨2024, 2, 29⟩
  | .restore => ⟨2024, 12, 23⟩
  | .midTerm => ⟨2025, 9, 19⟩

/-- Each amending act enters into force on the day following its publication (Art. 42 for the
    base act; the final article of each amending act). -/
def Amendment.inForce (a : Amendment) : Date := entryIntoForce a.published (some .dayFollowing)

/-- The ESF+ amendments were adopted in the same packages as those of the ERDF Regulation and
    enter into force on the same days (Arts. 5a, 12a, 12b, 12c, 12d and ERDF Arts. 3(1a) to
    3(1c), 7a). -/
theorem amendments_aligned_with_erdf :
    Amendment.step.inForce = ERDF.Amendment.step.inForce ∧
    Amendment.restore.inForce = ERDF.Amendment.restore.inForce ∧
    Amendment.midTerm.inForce = ERDF.Amendment.midTerm.inForce ∧
    inForce = ERDF.inForce := by decide

/-! ## Definitions (Art. 2) -/

/-- Art. 2(1)(12): microenterprise, fewer than 10 employees and an annual turnover or balance
    sheet below EUR 2 000 000 (read: one of the two below the threshold, an assumption). -/
def isMicroenterprise (employees turnover balanceSheet : Nat) : Bool :=
  employees < 10 && (turnover < 2000000 || balanceSheet < 2000000)

/-- Art. 2(1)(12), the other reading: both turnover and balance sheet below EUR 2 000 000. -/
def isMicroenterpriseBoth (employees turnover balanceSheet : Nat) : Bool :=
  employees < 10 && turnover < 2000000 && balanceSheet < 2000000

/-- Art. 2(1)(12): the two readings differ for a firm with a large balance sheet. -/
theorem microenterprise_readings_differ :
    isMicroenterprise 8 1500000 3000000 = true ∧
    isMicroenterpriseBoth 8 1500000 3000000 = false := by decide

/-- Art. 2(1)(12): the strict reading implies the lenient one. -/
theorem microenterpriseBoth_imp (e t b : Nat) (h : isMicroenterpriseBoth e t b = true) :
    isMicroenterprise e t b = true := by
  simp only [isMicroenterpriseBoth, isMicroenterprise, Bool.and_eq_true, decide_eq_true_eq,
    Bool.or_eq_true] at *
  exact ⟨h.1.1, Or.inl h.1.2⟩

/-- Art. 2(1)(19): a common immediate result indicator captures effects within four weeks from
    the day the participant left the operation (day number of the last day). -/
def immediateResultEnd (left : Date) : Nat := (Reg1182_71.Period.weeks 4).lastDay left

/-- Art. 2(1)(20): a common longer-term result indicator captures effects six months after the
    participant left the operation. -/
def longerTermResultDate (left : Date) : Date := left.addMonths 6

/-! ## Specific objectives (Arts. 4, 13, 15, 18) -/

/-- Art. 4(1): the 13 specific objectives, points (a) to (m). -/
inductive SO where
  | a | b | c | d | e | f | g | h | i | j | k | l | m
  deriving DecidableEq, Repr

/-- Art. 4(1): all specific objectives. -/
def SO.all : List SO := [.a, .b, .c, .d, .e, .f, .g, .h, .i, .j, .k, .l, .m]

/-- Art. 7(4): the social inclusion policy area, Art. 4(1)(h) to (l). -/
def SO.socialInclusion : SO → Bool
  | .h | .i | .j | .k | .l => true
  | _ => false

/-- Art. 7(3): child poverty actions under Art. 4(1)(f) and (h) to (l). -/
def SO.childPoverty (s : SO) : Bool := s == .f || s.socialInclusion

/-- Art. 7(5): most deprived persons, Art. 4(1)(m), or (l) in duly justified cases. -/
def SO.mostDeprived (s : SO) : Bool := s == .m || s == .l

/-- Art. 13: general support covers points (a) to (l); Art. 18: material deprivation is
    point (m). -/
def SO.general (s : SO) : Bool := s != .m

/-- Arts. 14(3) and 15: innovative actions and transnational cooperation may be programmed under
    any of points (a) to (l). -/
def SO.innovationOrTransnational (s : SO) : Bool := s.general

/-- Arts. 12c(1) and 12d(1): the dedicated priorities may support points (a) to (g). -/
def SO.skillsPriority : SO → Bool
  | .a | .b | .c | .d | .e | .f | .g => true
  | _ => false

/-- Arts. 12b(3) and 12a(1): disaster and STEP priorities may support any specific objective. -/
def SO.anyPriority (_ : SO) : Bool := true

/-- Art. 4(1): thirteen specific objectives, points (a) to (m). -/
theorem SO.all_length : SO.all.length = 13 := rfl

/-- Arts. 7(4), 7(5): the two areas overlap only in point (l), the case where the most deprived
    are supported "in duly justified cases" under point (l). -/
theorem inclusion_deprived_overlap (s : SO) :
    (s.socialInclusion && s.mostDeprived) = true ↔ s = .l := by
  cases s <;> decide

/-- Arts. 12c(1), 12d(1): the skills priorities never support the social inclusion or material
    deprivation objectives. -/
theorem skills_not_inclusion (s : SO) (h : s.skillsPriority = true) :
    s.socialInclusion = false ∧ s.mostDeprived = false := by
  cases s <;> simp_all [SO.skillsPriority, SO.socialInclusion, SO.mostDeprived]

/-- Art. 4(3), (4): temporary support (short-time work without active measures, healthcare for
    persons not in imminent vulnerability) in exceptional or unusual circumstances under Art. 20
    CPR is limited to 18 months: day number of the last day. The first day authorised by the
    implementing decision is part of the period, so it ends on the day before the same date 18
    months later. -/
def temporarySupportEnd (start : Date) : Nat := (start.addMonths 18).toDays - 1

/-! ## Budget (Art. 5) -/

/-- Art. 5(1): financial envelope 2021-2027, EUR in 2018 prices. -/
def envelope : Nat := 87995063417

/-- Art. 5(2): ESF+ strand under shared management (Investment for jobs and growth goal). -/
def sharedManagement : Nat := 87319331844

/-- Art. 5(2): of which transnational cooperation under Art. 25(i). -/
def transnational : Nat := 175000000

/-- Art. 5(2): of which additional funding for outermost and Protocol 6 regions. -/
def outermostAdditional : Nat := 472980447

/-- Art. 5(3): EaSI strand. -/
def easi : Nat := 675731573

/-- Art. 5(1) to (3): the two strands add up exactly to the envelope. -/
theorem strands_sum : sharedManagement + easi = envelope := by decide

/-- Art. 5(2) matches Art. 110(2), (5) and 110(2) second subparagraph CPR as modelled in
    `CPR2021` and `ERDF`. -/
theorem budget_matches_cpr :
    sharedManagement = CPR2021.esfPlusIgj ∧ transnational = CPR2021.esfTransnational ∧
    outermostAdditional = ERDF.outermostEsf := by decide

/-- Art. 5: more than 99 % of the envelope is under shared management. -/
theorem shared_over_99 : 99 * envelope < 100 * sharedManagement := by decide

/-- Art. 5(2): the two earmarked amounts fit in the shared management part. -/
theorem earmarks_fit : transnational + outermostAdditional < sharedManagement := by decide

/-! ## Mid-term review (Art. 5a) -/

/-- The kinds of reallocation of Art. 5a(2) and 5a(3). -/
inductive ReallocationKind where
  /-- Art. 5a(2) first subparagraph: ESF+ to dedicated priorities under Art. 12a, 12c or 12d in
      the mid-term review. -/
  | esfDedicated
  /-- Art. 5a(2)(a): ERDF or Cohesion Fund to the dedicated priorities of the STEP and 2025
      specific objectives of Regulation 2021/1058, in the mid-term review. -/
  | erdfMidTerm
  /-- Art. 5a(2)(b): JTF to STEP or affordable housing priorities, in the mid-term review. -/
  | jtfStepHousing
  /-- Art. 5a(2)(c): STEP reallocations (ERDF, Cohesion Fund, ESF+ Art. 12a, JTF) approved in
      amendments before the mid-term review. -/
  | stepBeforeReview
  /-- Art. 5a(2)(d): ERDF or Cohesion Fund to specific objective (b)(v) of Regulation 2021/1058
      (water), counting only if approved from 1 January 2025. -/
  | erdfWater
  /-- Art. 5a(3)(c): to the disaster priorities of Art. 12b or ERDF Art. 3(1)(b)(x). -/
  | disaster
  /-- Any other reallocation. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5a(2): a reallocation within the programme. -/
structure Reallocation where
  kind : ReallocationKind
  amount : Nat
  /-- Date of approval of the programme amendment. -/
  approved : Date
  deriving Repr

/-- Art. 5a(2), 5a(3)(c): whether a reallocation counts towards the 10 % threshold. -/
def Reallocation.counts (r : Reallocation) : Bool :=
  match r.kind with
  | .esfDedicated | .erdfMidTerm | .jtfStepHousing | .stepBeforeReview => true
  | .erdfWater => decide ((⟨2025, 1, 1⟩ : Date) ≤ r.approved)
  | .disaster | .other => false

/-- Art. 5a(2): the total reallocated amount counting towards the threshold. -/
def countedReallocations (rs : List Reallocation) : Nat :=
  (rs.filter Reallocation.counts).foldr (fun r acc => r.amount + acc) 0

/-- Art. 5a(3)(c): disaster reallocations never count towards the 10 % threshold. -/
theorem disaster_never_counts (amount : Nat) (d : Date) :
    Reallocation.counts ⟨.disaster, amount, d⟩ = false := rfl

/-- Art. 5a(2)(d): a water reallocation approved in 2024 does not count. -/
theorem water_2024_not_counted :
    Reallocation.counts ⟨.erdfWater, 1, ⟨2024, 12, 31⟩⟩ = false := by decide

/-- Programme facts for Art. 5a, the same structure as for Art. 7a of the ERDF Regulation. The
    `resources` exclude those of Art. 5a(3) (EURI, outermost additional funding, disaster
    reallocations); `reallocated` is `countedReallocations` of the approved reallocations. -/
abbrev Programme := ERDF.Programme

/-- Art. 5a(2): the 10 % threshold, with the request submitted by 31 December 2025. -/
def meetsThreshold (p : Programme) : Bool :=
  decide (p.resources ≤ 10 * p.reallocated) && decide (p.submitted ≤ ⟨2025, 12, 31⟩)

/-- Art. 5a(1), 5a(8): the higher percentage applies to programmes covering a NUTS 2 region
    bordering Russia, Belarus or Ukraine and not the whole territory, or to whole-territory
    programmes where the bordering regions are only in such programmes. -/
def borderUplift (p : Programme) : Bool :=
  p.bordersRuByUa && (!p.wholeTerritory || p.borderOnlyInNationalProgrammes)

/-- Art. 5a(1), (2): additional one-off pre-financing in 2026, in basis points of the total ESF+
    support: 9,5 % with the border uplift, 1,5 % otherwise, none without the threshold. -/
def additionalPreFinancingBp (p : Programme) : Nat :=
  if meetsThreshold p then (if borderUplift p then 950 else 150) else 0

/-- Art. 5a(4): the additional pre-financing counts as paid in 2025 for decommitment under
    Art. 105 CPR when the request was submitted by 31 December 2025. -/
def countsAsPaidIn2025 (p : Programme) : Bool :=
  additionalPreFinancingBp p != 0 && decide (p.submitted ≤ ⟨2025, 12, 31⟩)

/-- Art. 5a(5), (6): eligibility and decommitment extended to 31 December 2030 where at least
    10 % (7 % for a single whole-territory programme financed by ERDF, CF, ESF+ and JTF) is
    reallocated; no submission deadline is written in these paragraphs. -/
def extended (p : Programme) : Bool :=
  if p.singleFourFundProgramme then decide (7 * p.resources ≤ 100 * p.reallocated)
  else decide (p.resources ≤ 10 * p.reallocated)

/-- Art. 5a(5) and Art. 63(2) CPR: final date for eligibility of expenditure. -/
def eligibilityEnd (p : Programme) : Date :=
  if extended p then ⟨2030, 12, 31⟩ else ⟨2029, 12, 31⟩

/-- Art. 5a(7) and Art. 2(29) CPR: the final accounting year (start, end). -/
def finalAccountingYear (p : Programme) : Date × Date :=
  if extended p then (⟨2030, 7, 1⟩, ⟨2031, 6, 30⟩) else (⟨2029, 7, 1⟩, ⟨2030, 6, 30⟩)

/-- Art. 5a(8): the 10-point co-financing uplift applies to bordering programmes meeting the
    10 % threshold. -/
def coFinancingUplift (p : Programme) : Bool := borderUplift p && meetsThreshold p

/-- Art. 5a(9): deadline for the complementary mid-term assessment. -/
def complementaryAssessmentDeadline : Date := ⟨2025, 12, 31⟩

/-- Art. 5a(1): the bordering programmes never get less than the general rate, and every
    programme meeting the threshold gets between 1,5 % and 9,5 %. -/
theorem border_rate_ge (p : Programme) (h : meetsThreshold p = true) :
    150 ≤ additionalPreFinancingBp p ∧ additionalPreFinancingBp p ≤ 950 := by
  unfold additionalPreFinancingBp
  simp only [h, ite_true]
  split <;> omega

/-- Art. 5a(1): with the same threshold, a bordering programme gets at least as much. -/
theorem border_monotone (p q : Programme) (hp : meetsThreshold p = meetsThreshold q)
    (hb : borderUplift p = true) : additionalPreFinancingBp q ≤ additionalPreFinancingBp p := by
  unfold additionalPreFinancingBp
  rw [hp, hb]
  cases meetsThreshold q <;> simp <;> split <;> omega

/-- Art. 5a of the ESF+ Regulation and Art. 7a of the ERDF Regulation give the same
    pre-financing, extension, final accounting year and co-financing uplift on the same programme
    facts. -/
theorem same_as_erdf (p : Programme) :
    additionalPreFinancingBp p = p.additionalPreFinancingBp ∧
    extended p = p.extended ∧ eligibilityEnd p = p.eligibilityEnd ∧
    finalAccountingYear p = p.finalAccountingYear ∧
    (∀ base, (if coFinancingUplift p then ERDF.plusTenPoints base else base) =
      p.maxCoFinancingBp base) := by
  refine ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

/-- Art. 5a(5), (6): the single four-fund programme needs only 7 %: 8 % reallocated extends it,
    while an ordinary programme with the same figures is not extended. -/
theorem seven_percent_suffices :
    let p : Programme := ⟨1000, 80, ⟨2025, 11, 1⟩, false, true, false, true⟩
    extended p = true ∧ extended { p with singleFourFundProgramme := false } = false ∧
    additionalPreFinancingBp p = 0 := by decide

/-! ## Thematic concentration (Arts. 7, 9) -/

/-- The ESF+ resources of a Member State under shared management and their allocation, for
    Art. 7. Amounts for the numerators exclude the technical assistance, the specific additional
    allocation and the Art. 12c priorities. -/
structure Concentration where
  /-- All ESF+ resources under shared management of the Member State. -/
  resources : Nat
  /-- Art. 7(8): technical assistance. -/
  technicalAssistance : Nat
  /-- Art. 7(7): specific additional allocation of outermost and Protocol 6 regions. -/
  specificAdditional : Nat
  /-- Art. 12c(2): dedicated priorities for civil preparedness, defence and cyber skills. -/
  civilDefence : Nat
  /-- Art. 7(3): child poverty actions under Art. 4(1)(f), (h) to (l), excluding the Art. 7(5)
      resources. -/
  childPoverty : Nat
  /-- Art. 7(4): Art. 4(1)(h) to (l), excluding the Art. 7(5) resources. -/
  socialInclusion : Nat
  /-- Art. 7(5): most deprived persons under Art. 4(1)(m). -/
  deprivedM : Nat
  /-- Art. 7(5): most deprived persons under Art. 4(1)(l), duly justified cases. -/
  deprivedL : Nat
  /-- Art. 7(6): youth employment actions. -/
  youth : Nat
  /-- Art. 7(3): child at-risk-of-poverty rate 2017-2019 above the Union average. -/
  childAboveAverage : Bool
  /-- Art. 7(6): NEET rate 2017-2019 above the Union average. -/
  neetAboveAverage : Bool
  deriving Repr

/-- Arts. 7(7), 7(8) and 12c(2): the base of the Art. 7 percentages. -/
def Concentration.base (x : Concentration) : Nat :=
  x.resources - x.technicalAssistance - x.specificAdditional - x.civilDefence

/-- Arts. 7(7), 7(8) and 12c(2): the excluded amounts are parts of the resources, so the base is
    not truncated at zero. -/
def Concentration.wellFormed (x : Concentration) : Bool :=
  decide (x.technicalAssistance + x.specificAdditional + x.civilDefence ≤ x.resources)

/-- Arts. 7(3) to (6), 9(2): "at least `bp` basis points of `base`", without division. -/
def atLeast (bp amount base : Nat) : Bool := decide (bp * base ≤ 10000 * amount)

/-- Art. 7(3) second subparagraph: at least 5 % for child poverty if above the average. -/
def Concentration.childOk (x : Concentration) : Bool :=
  !x.childAboveAverage || atLeast 500 x.childPoverty x.base

/-- Art. 7(4): at least 25 % for social inclusion. -/
def Concentration.inclusionOk (x : Concentration) : Bool := atLeast 2500 x.socialInclusion x.base

/-- Art. 7(5): at least 3 % for the most deprived. -/
def Concentration.deprivedOk (x : Concentration) : Bool :=
  atLeast 300 (x.deprivedM + x.deprivedL) x.base

/-- Art. 7(6) second subparagraph: at least 12,5 % for youth if the NEET rate is above average. -/
def Concentration.youthOk (x : Concentration) : Bool :=
  !x.neetAboveAverage || atLeast 1250 x.youth x.base

/-- Art. 7(3) to (6): all minimum allocations, on well-formed figures. -/
def Concentration.complies (x : Concentration) : Bool :=
  x.wellFormed && x.childOk && x.inclusionOk && x.deprivedOk && x.youthOk

/-- Art. 7(4), 7(5) second subparagraph: since the most deprived resources are not counted for
    social inclusion, a compliant Member State spends at least 28 % of the base on Art. 4(1)(h)
    to (m) taken together. -/
theorem inclusion_and_deprived_disjoint (x : Concentration) (h : x.complies = true) :
    28 * x.base ≤ 100 * (x.socialInclusion + x.deprivedM + x.deprivedL) := by
  simp only [Concentration.complies, Concentration.inclusionOk, Concentration.deprivedOk,
    atLeast, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 7(5): moving resources from the social inclusion amount to the most deprived (under
    point (l)) can break Art. 7(4): 25 % in point (l) cannot serve both minima. -/
theorem no_double_counting :
    let x : Concentration := ⟨1000, 0, 0, 0, 0, 220, 0, 30, 0, false, false⟩
    x.deprivedOk = true ∧ x.inclusionOk = false := by decide

/-- Art. 7: the smallest amount at or above `bp` basis points of `b` (rounded up). -/
def ceilBp (bp b : Nat) : Nat := (bp * b + 9999) / 10000

/-- Art. 7: the rounded-up amount always meets the "at least" test. -/
theorem atLeast_ceilBp (bp b : Nat) : atLeast bp (ceilBp bp b) b = true := by
  unfold atLeast ceilBp
  apply decide_eq_true
  generalize bp * b = x
  omega

/-- Art. 7(3) to (6): a minimal allocation meeting every minimum with disjoint amounts. -/
def minimal (b : Nat) (child neet : Bool) : Concentration :=
  ⟨b, 0, 0, 0, ceilBp 500 b, ceilBp 2500 b, ceilBp 300 b, 0, ceilBp 1250 b, child, neet⟩

/-- Art. 7(3) to (6): the minima are jointly satisfiable, whatever the base and the averages. -/
theorem minimal_complies (b : Nat) (child neet : Bool) : (minimal b child neet).complies = true := by
  simp [minimal, Concentration.complies, Concentration.wellFormed, Concentration.childOk,
    Concentration.inclusionOk, Concentration.deprivedOk, Concentration.youthOk,
    Concentration.base, atLeast_ceilBp]

/-- Art. 7(3) to (6): even counted separately, the minima (45,5 % plus rounding) use at most
    half the base, for any base of at least EUR 100. -/
theorem minimal_fits (b : Nat) (h : 100 ≤ b) (child neet : Bool) :
    let x := minimal b child neet
    2 * (x.childPoverty + x.socialInclusion + x.deprivedM + x.youth) ≤ b := by
  simp only [minimal, ceilBp]
  omega

/-- Art. 7(6) third subparagraph: an outermost region meeting the NEET condition allocates at
    least 12,5 % of its ESF+ resources to youth in its programme. -/
def outermostYouthOk (youth resources : Nat) (neetAboveAverage : Bool) : Bool :=
  !neetAboveAverage || atLeast 1250 youth resources

/-- Art. 9(2) second subparagraph: at least 0,25 % for capacity building of social partners and
    civil society where a country-specific recommendation identifies it. -/
def capacityBuildingOk (amount resources : Nat) (identifiedByCsr : Bool) : Bool :=
  !identifiedByCsr || atLeast 25 amount resources

/-- Art. 11: the youth priority includes point (a) and may include only points (f) and (l)
    besides. -/
def youthPriorityOk (objectives : List SO) : Bool :=
  objectives.contains .a && objectives.all (fun s => s == .a || s == .f || s == .l)

/-- Art. 10: the Art. 7(5) resources are programmed under a dedicated priority or programme
    covering points (l) and (m) only. -/
def mostDeprivedPriorityOk (objectives : List SO) : Bool :=
  !objectives.isEmpty && objectives.all SO.mostDeprived

/-! ## Dedicated priorities (Arts. 12a to 12d) -/

/-- Art. 12a(2) first subparagraph: STEP exceptional pre-financing, 30 % if the amendment was
    submitted by 31 March 2025, 20 % if by 31 December 2025, nothing later. -/
def stepPreFinancingBp (submitted : Date) : Nat :=
  if submitted ≤ ⟨2025, 3, 31⟩ then 3000
  else if submitted ≤ ⟨2025, 12, 31⟩ then 2000
  else 0

/-- Arts. 12c(3), 12d(4): 20 % for the civil preparedness and decarbonisation priorities, if the
    amendment was submitted by 31 December 2025. -/
def skillsPreFinancingBp (submitted : Date) : Nat :=
  if submitted ≤ ⟨2025, 12, 31⟩ then 2000 else 0

/-- Art. 12b(7): 25 % of the allocation to the disaster priorities, and 25 % of any increase. -/
def disasterPreFinancingBp : Nat := 2500

/-- Arts. 12a(2), 12b(7), 12c(3), 12d(4): the exceptional pre-financing is paid within 60 days of
    the decision approving the amendment (day number of the last day). -/
def preFinancingPaymentDue (decision : Date) : Nat := (Reg1182_71.Period.days 60).lastDay decision

/-- Arts. 12a(2), 12c(3), 12d(4) and Art. 12b(7): the rates are those of Art. 3(1a) to (1c) of the
    ERDF Regulation, and the payment period is the same. -/
theorem prefinancing_same_as_erdf (d : Date) :
    stepPreFinancingBp d = ERDF.stepPreFinancingBp d ∧
    skillsPreFinancingBp d = ERDF.midTermPreFinancingBp d ∧
    disasterPreFinancingBp = ERDF.disasterPreFinancingBp ∧
    preFinancingPaymentDue d = ERDF.preFinancingPaymentDue d := ⟨rfl, rfl, rfl, rfl⟩

/-- Art. 12a(2): an amendment submitted after 2025 gets no exceptional pre-financing. -/
theorem no_step_prefinancing_2026 (d : Date) (h : (⟨2025, 12, 31⟩ : Date) < d) :
    stepPreFinancingBp d = 0 ∧ skillsPreFinancingBp d = 0 := by
  have h1 : ¬ d ≤ (⟨2025, 3, 31⟩ : Date) := fun h' =>
    absurd (Nat.lt_of_lt_of_le h h') (by decide)
  have h2 : ¬ d ≤ (⟨2025, 12, 31⟩ : Date) := fun h' => absurd (Nat.lt_of_lt_of_le h h') (by decide)
  simp [stepPreFinancingBp, skillsPreFinancingBp, h1, h2]

/-- Art. 12b(1): a natural disaster, as for Art. 3(1b) of the ERDF Regulation. -/
abbrev Disaster := ERDF.Disaster

/-- Art. 12b(1): the disaster occurred between 1 January 2024 and 31 December 2025 and is major
    or regional under Art. 2(2), (3) of Regulation 2012/2002, or was recognised by a competent
    authority (within 12 weeks of the first damage if it occurred after 24 December 2024). -/
def disasterQualifies (x : Disaster) : Bool :=
  x.inWindow &&
  (x.aboveSolidarityFundThreshold ||
    match x.recognised with
    | none => false
    | some r =>
      if (⟨2024, 12, 24⟩ : Date) < x.firstDamage then
        decide (r.toDays ≤ (Reg1182_71.Period.weeks 12).lastDay x.firstDamage)
      else true)

/-- Art. 12b(1) and Art. 3(1b) of the ERDF Regulation define the same disasters. -/
theorem disaster_same_as_erdf (x : Disaster) : disasterQualifies x = x.qualifies := rfl

/-- Art. 12b(1) with Art. 3(4) of Regulation 1182/71: the same test, the 12 weeks ending on the
    next working day when their last day is a Saturday, a Sunday or a public holiday of `hol`. -/
def disasterQualifiesWorking (hol : List Date) (x : Disaster) : Bool :=
  x.inWindow &&
  (x.aboveSolidarityFundThreshold ||
    match x.recognised with
    | none => false
    | some r =>
      if (⟨2024, 12, 24⟩ : Date) < x.firstDamage then
        decide (r.toDays ≤ Reg1182_71.periodEnd hol x.firstDamage (.weeks 12))
      else true)

/-- Art. 12b(1): applying Art. 3(4) of Regulation 1182/71 never disqualifies a disaster. -/
theorem qualifies_imp_working (hol : List Date) (x : Disaster) (h : disasterQualifies x = true) :
    disasterQualifiesWorking hol x = true := by
  have hle := Reg1182_71.lastDay_le_periodEnd hol x.firstDamage (.weeks 12)
  unfold disasterQualifies at h
  unfold disasterQualifiesWorking
  cases hr : x.recognised with
  | none => simpa [hr] using h
  | some r =>
    simp only [hr, Bool.and_eq_true, Bool.or_eq_true] at h ⊢
    refine ⟨h.1, ?_⟩
    rcases h.2 with h2 | h2
    · exact Or.inl h2
    · refine Or.inr ?_
      by_cases hlt : (⟨2024, 12, 24⟩ : Date) < x.firstDamage
      · simp only [hlt, ite_true, decide_eq_true_eq] at h2 ⊢
        exact Nat.le_trans h2 hle
      · simp [hlt]

/-- Art. 12b(2): the amendment is submitted within six months of the disaster, or by
    25 June 2025 for a disaster before 24 December 2024 (day number of the last day). -/
def disasterSubmissionDeadline (x : Disaster) : Nat :=
  if x.firstDamage < ⟨2024, 12, 24⟩ then (⟨2025, 6, 25⟩ : Date).toDays
  else (Reg1182_71.Period.months 6).lastDay x.firstDamage

/-- Art. 12b(2) with Art. 3(4) of Regulation 1182/71: the six months end on the next working
    day; the fixed date of 25 June 2025 is not a period and is not moved. -/
def disasterSubmissionDeadlineWorking (hol : List Date) (x : Disaster) : Nat :=
  if x.firstDamage < ⟨2024, 12, 24⟩ then (⟨2025, 6, 25⟩ : Date).toDays
  else Reg1182_71.periodEnd hol x.firstDamage (.months 6)

/-- Art. 12b(2): applying Art. 3(4) of Regulation 1182/71 never shortens the time to submit. -/
theorem submission_le_working (hol : List Date) (x : Disaster) :
    disasterSubmissionDeadline x ≤ disasterSubmissionDeadlineWorking hol x := by
  unfold disasterSubmissionDeadline disasterSubmissionDeadlineWorking
  split
  · exact Nat.le_refl _
  · exact Reg1182_71.lastDay_le_periodEnd hol x.firstDamage (.months 6)

/-- Art. 12b(2): the ESF+ disaster priorities and the ERDF and Cohesion Fund ones under
    Art. 3(1b) of Regulation 2021/1058 together at most 10 % of the initial ESF+ and ERDF
    allocation. -/
def disasterCeilingOk (esfDisaster erdfDisaster initialEsfErdf : Nat) : Bool :=
  10 * (esfDisaster + erdfDisaster) ≤ initialEsfErdf

/-- Art. 12b(2): the ceiling is shared, and the same function as in the ERDF Regulation. -/
theorem ceiling_shared (e r i : Nat) : disasterCeilingOk e r i = ERDF.disasterCeilingOk r e i := by
  simp [disasterCeilingOk, ERDF.disasterCeilingOk, Nat.add_comm]

/-- Art. 12b(2): an ESF+ disaster priority of 6 % breaks the ceiling once the ERDF already
    uses 5 %. -/
theorem ceiling_counts_both_funds : disasterCeilingOk 6 5 100 = false := by decide

/-- Art. 12b(4): temporary short-time work and healthcare after a disaster, for at most 18
    months from the disaster (day number of the last day). -/
def disasterTemporaryEnd (x : Disaster) : Nat := (Reg1182_71.Period.months 18).lastDay x.firstDamage

/-- Arts. 19(4) and 12b(5): food or basic material assistance must be complemented by
    accompanying measures, except a delivery responding to a qualifying disaster, made on or
    after the day of the disaster and within six months of it. -/
def accompanyingRequired (disaster : Option Disaster) (delivery : Date) : Bool :=
  match disaster with
  | none => true
  | some x =>
    !(disasterQualifies x && decide (x.firstDamage ≤ delivery) &&
      decide (delivery.toDays ≤ (Reg1182_71.Period.months 6).lastDay x.firstDamage))

/-- Art. 19(4): without a disaster accompanying measures are always required. -/
theorem accompanying_default (d : Date) : accompanyingRequired none d = true := rfl

/-- Art. 12b(5): every exempted delivery is "in any event after 1 January 2024" (read as on or
    after), because the disaster itself is in the window of Art. 12b(1). -/
theorem exempt_delivery_from_2024 (x : Disaster) (d : Date)
    (h : accompanyingRequired (some x) d = false) : (⟨2024, 1, 1⟩ : Date) ≤ d := by
  simp only [accompanyingRequired, Bool.not_eq_false', Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨hq, hd⟩, _⟩ := h
  simp only [disasterQualifies, ERDF.Disaster.inWindow, Bool.and_eq_true, decide_eq_true_eq] at hq
  show (⟨2024, 1, 1⟩ : Date).toDays ≤ d.toDays
  exact Nat.le_trans hq.1.1 hd

/-- Art. 12b(6): completed operations may be selected if they respond to a natural disaster
    within the meaning of Art. 12b(1) occurring between 1 January 2024 and 31 December 2025
    (derogation from Art. 63(6) CPR). -/
def completedOperationSelectable (x : Disaster) : Bool := disasterQualifies x

/-- Art. 12b(8) second subparagraph: support from another Union or national instrument or a
    private insurance is deducted from the expenditure declared. -/
def disasterDeclarable (expenditure otherSupport : Nat) : Nat := expenditure - otherSupport

/-- Art. 12c(6) first subparagraph: operation data need not be published when disclosure is not
    permitted for security or public order (Art. 69(5) CPR) and the Commission was informed
    before selection. -/
def operationDataPublished (securityReason commissionInformedBeforeSelection : Bool) : Bool :=
  !(securityReason && commissionInformedBeforeSelection)

/-- Art. 12c(6): the derogation needs both conditions. -/
theorem security_needs_notice : operationDataPublished true false = true := rfl

/-! ## Co-financing -/

/-- Arts. 10, 12a to 12d, 14(4): the kinds of ESF+ priority with their own co-financing rule. -/
inductive Priority where
  /-- Art. 112(3) CPR applies unchanged. -/
  | general
  /-- Art. 10: most deprived persons. -/
  | mostDeprived
  /-- Art. 14(4): social innovation, for at most 5 % of the national resources. -/
  | socialInnovation
  /-- Art. 12a(2): STEP. -/
  | step
  /-- Art. 12b(8): natural disasters. -/
  | disaster
  /-- Art. 12c(5): civil preparedness, defence and cybersecurity skills. -/
  | civilDefence
  /-- Art. 12d(6): adaptation linked to decarbonisation. -/
  | decarbonisation
  deriving DecidableEq, Repr

/-- The rate of a priority before Art. 5a(8), over the CPR rate of the category of region:
    90 % (Art. 10), 95 % (Arts. 14(4), 12b(8)), 100 % (Art. 12a(2)), +10 points capped at 100 %
    (Arts. 12c(5), 12d(6)). -/
def priorityRateBp (k : Priority) (c : ERDF.RateCategory) : Nat :=
  match k with
  | .general => ERDF.baseCoFinancingBp c
  | .mostDeprived => 9000
  | .socialInnovation => 9500
  | .step => 10000
  | .disaster => 9500
  | .civilDefence | .decarbonisation => ERDF.plusTenPoints (ERDF.baseCoFinancingBp c)

/-- Art. 5a(8) applied on top (reading adopted: cumulative with Arts. 12c(5), 12d(6)). -/
def maxRateBp (uplift : Bool) (k : Priority) (c : ERDF.RateCategory) : Nat :=
  if uplift then ERDF.plusTenPoints (priorityRateBp k c) else priorityRateBp k c

/-- Arts. 5a(8), 10, 12b(8), 12c(5), 12d(6), 14(4), the other reading: Art. 5a(8) derogates
    from Art. 112(3) CPR only, so in a bordering programme a priority gets the higher of its own
    rate and the CPR rate plus 10 points, never both uplifts. -/
def maxRateBpSingle (uplift : Bool) (k : Priority) (c : ERDF.RateCategory) : Nat :=
  if uplift then max (priorityRateBp k c) (ERDF.plusTenPoints (ERDF.baseCoFinancingBp c))
  else priorityRateBp k c

/-- Arts. 5a(8), 10, 12a(2), 12b(8), 12c(5), 12d(6), 14(4): no ESF+ rate exceeds 100 %. -/
theorem maxRate_le (u : Bool) (k : Priority) (c : ERDF.RateCategory) : maxRateBp u k c ≤ 10000 := by
  cases u <;> cases k <;> cases c <;> decide

/-- Arts. 10, 12a to 12d, 14(4): the ESF+ derogations never go below the CPR ceiling of the
    category of region (Art. 112(3) CPR). -/
theorem maxRate_ge_cpr (u : Bool) (k : Priority) (c : ERDF.RateCategory) :
    ERDF.baseCoFinancingBp c ≤ maxRateBp u k c := by
  cases u <;> cases k <;> cases c <;> decide

/-- Arts. 12a(2), 12b(8): the STEP and disaster rates are those of the ERDF dedicated
    priorities (specific objectives (a)(vi) and (b)(x) of Regulation 2021/1058). -/
theorem rates_same_as_erdf (c : ERDF.RateCategory) :
    maxRateBp false .step c = ERDF.maxCoFinancingBp .a6 c ∧
    maxRateBp false .disaster c = ERDF.maxCoFinancingBp .b10 c := by
  cases c <;> decide

/-- Art. 5a(8): the two readings agree for general priorities (Art. 112(3) CPR) and STEP
    priorities (Art. 12a(2), already at 100 %). -/
theorem readings_agree (u : Bool) (k : Priority) (hk : k = .general ∨ k = .step)
    (c : ERDF.RateCategory) : maxRateBpSingle u k c = maxRateBp u k c := by
  rcases hk with rfl | rfl <;> cases u <;> cases c <;> decide

/-- Art. 5a(8): without the border uplift there is nothing to read two ways. -/
theorem readings_agree_no_uplift (k : Priority) (c : ERDF.RateCategory) :
    maxRateBpSingle false k c = maxRateBp false k c := by
  simp [maxRateBpSingle, maxRateBp]

/-- Art. 5a(8): the single reading never gives more, and the readings differ by at most 10
    points. -/
theorem readings_gap (u : Bool) (k : Priority) (c : ERDF.RateCategory) :
    maxRateBpSingle u k c ≤ maxRateBp u k c ∧ maxRateBp u k c ≤ maxRateBpSingle u k c + 1000 := by
  cases u <;> cases k <;> cases c <;> decide

/-- Arts. 5a(8), 10, 12c(5): in a more developed bordering region a civil preparedness priority
    gets 60 % under the cumulative reading and 50 % under the single one, and a most deprived
    priority 100 % against the 90 % of Art. 10. -/
theorem readings_differ :
    maxRateBp true .civilDefence .moreDeveloped = 6000 ∧
    maxRateBpSingle true .civilDefence .moreDeveloped = 5000 ∧
    maxRateBp true .mostDeprived .moreDeveloped = 10000 ∧
    maxRateBpSingle true .mostDeprived .moreDeveloped = 9000 := by decide

/-- Art. 14(4): the 95 % rate covers at most 5 % of the national ESF+ resources. -/
def innovationCapOk (at95 nationalResources : Nat) : Bool := 100 * at95 ≤ 5 * nationalResources

/-! ## Material deprivation (Arts. 16, 19, 21, 22, 23, 24) -/

/-- Art. 16(1): costs not eligible for general support, besides those of Art. 64 CPR. -/
inductive GeneralCost where
  | landRealEstateInfrastructure
  /-- Furniture, equipment and vehicles. -/
  | equipment
  | other
  deriving DecidableEq, Repr

/-- Art. 16(1): land, real estate and infrastructure are never eligible; equipment only if
    necessary for the objective, fully depreciated during the operation, or the most economic
    option. -/
def generalCostEligible (c : GeneralCost) (necessaryOrDepreciatedOrCheapest : Bool) : Bool :=
  match c with
  | .landRealEstateInfrastructure => false
  | .equipment => necessaryOrDepreciatedOrCheapest
  | .other => true

/-- Art. 16(2): contributions in kind by a third party are eligible up to the cost it bore. -/
def inKindEligible (contribution thirdPartyCost : Nat) : Nat := min contribution thirdPartyCost

/-- Art. 21(2): food and basic material assistance are distributed free of charge. -/
def distributionOk (chargedToRecipient : Nat) : Bool := chargedToRecipient == 0

/-- Costs of an operation of material deprivation support, Art. 22(1). -/
structure FoodCosts where
  /-- Point (a): cost of purchasing food and basic material assistance. -/
  purchase : Nat
  /-- Art. 22(3): reduction of point (a) because the purchasing body did not comply with the
      applicable law. -/
  reduction : Nat
  /-- Point (b) does not apply: transport to the beneficiaries is covered by point (a). -/
  transportInPurchase : Bool
  /-- Point (b): costs actually incurred, in duly justified cases (otherwise the 1 % flat rate). -/
  transportActual : Option Nat
  /-- Point (c): value of the food disposed of under Art. 16 of Regulation 1308/2013. -/
  interventionFood : Nat
  /-- Point (d): collection, transport, storage and distribution of food donations. -/
  donations : Nat
  /-- Point (e): accompanying measures are undertaken by or on behalf of the beneficiaries and
      declared (not the case for a disaster delivery under Art. 12b(5) without them). -/
  accompanyingMeasures : Bool
  deriving Repr

/-- Art. 22(1)(b): transport and storage of the purchasing body, 1 % of point (a) or actual. -/
def FoodCosts.transport (x : FoodCosts) : Nat :=
  if x.transportInPurchase then 0
  else match x.transportActual with
    | some a => a
    | none => (x.purchase - x.reduction) / 100

/-- Art. 22(1)(c) and 22(3): 7 % of point (a) (before any reduction) plus 7 % of the value of
    intervention food. -/
def FoodCosts.administrative (x : FoodCosts) : Nat := x.purchase * 7 / 100 + x.interventionFood * 7 / 100

/-- Art. 22(1)(e) and 22(3): accompanying measures undertaken, 7 % of point (a) before any
    reduction; nothing where none are undertaken. -/
def FoodCosts.accompanying (x : FoodCosts) : Nat :=
  if x.accompanyingMeasures then x.purchase * 7 / 100 else 0

/-- Art. 22(1): total eligible costs. -/
def FoodCosts.eligible (x : FoodCosts) : Nat :=
  (x.purchase - x.reduction) + x.transport + x.administrative + x.donations + x.accompanying

/-- Art. 22(3): a reduction of point (a) does not reduce points (c) and (e). -/
theorem reduction_spares_flat_rates (x : FoodCosts) (r : Nat) :
    ({ x with reduction := r } : FoodCosts).administrative = x.administrative ∧
    ({ x with reduction := r } : FoodCosts).accompanying = x.accompanying := ⟨rfl, rfl⟩

/-- Art. 22(1)(b), (c), (e): with the flat rates only, the costs on top of a purchase are at most
    15 % of it. -/
theorem flat_rates_le_15 (p : Nat) :
    let x : FoodCosts := ⟨p, 0, false, none, 0, 0, true⟩
    x.transport + x.administrative + x.accompanying ≤ 15 * p / 100 := by
  simp only [FoodCosts.transport, FoodCosts.administrative, FoodCosts.accompanying]
  simp
  omega

/-- Art. 22(4): costs never eligible. -/
inductive ExcludedFoodCost where
  | interestOnDebt | infrastructure | secondHandGoods
  deriving DecidableEq, Repr

/-- Art. 23(3): the two reports on the structured survey of end recipients. -/
def surveyReports : List Date := [⟨2025, 6, 30⟩, ⟨2028, 6, 30⟩]

/-- Art. 24: control of end recipients only where a risk assessment establishes a specific risk
    of irregularity or fraud. -/
def endRecipientControlAllowed (specificRisk : Bool) : Bool := specificRisk

/-! ## EaSI strand and final provisions (Arts. 27, 29, 34, 37, 39, 40, 41) -/

/-- Art. 27(1): where an entity is established. -/
inductive Establishment where
  /-- Art. 27(1)(a)(i): a Member State or an overseas country or territory linked to it. -/
  | memberStateOrOct
  /-- Art. 27(1)(a)(ii): a third country associated under Art. 29. -/
  | associatedThird
  /-- Art. 27(1)(a)(iii): a third country listed in the work programme. -/
  | listedThird
  /-- Any other third country. -/
  | otherThird
  /-- Art. 27(1)(b): a legal entity under Union law or an international organisation. -/
  | unionOrInternational
  deriving DecidableEq, Repr

/-- Art. 27(1), (2): entities from listed non-associated third countries are eligible only where
    necessary for the objectives of the action. -/
def entityEligible (e : Establishment) (necessaryForAction : Bool) : Bool :=
  match e with
  | .memberStateOrOct | .associatedThird | .unionOrInternational => true
  | .listedThird => necessaryForAction
  | .otherThird => false

/-- Art. 27(3): entities of any third country not associated under Art. 29, in principle, bear
    their own costs. -/
def bearsOwnCost (e : Establishment) : Bool := e == .listedThird || e == .otherThird

/-- Art. 27(1) to (3): since other third countries are not eligible, every eligible entity
    bearing its own cost is established in a listed third country. -/
theorem own_cost_only_listed (e : Establishment) (n : Bool) (h : entityEligible e n = true)
    (h' : bearsOwnCost e = true) : e = .listedThird := by
  cases e <;> simp_all [bearsOwnCost, entityEligible]

/-- Art. 29(c): an agreement with another third country must ensure a fair balance, lay down the
    conditions and contributions, confer no decisional power and protect the Union's financial
    interests. -/
def otherAgreementOk (fairBalance conditions noDecisionalPower protection : Bool) : Bool :=
  fairBalance && conditions && noDecisionalPower && protection

/-- Art. 34(2): mid-term evaluation of the EaSI strand, by 31 December 2024. -/
def midTermEvaluation : Date := ⟨2024, 12, 31⟩

/-- Art. 34(3): final evaluation of the EaSI strand, by 31 December 2031. -/
def finalEvaluation : Date := ⟨2031, 12, 31⟩

/-- Art. 37(2): delegation for an indeterminate period from 1 July 2021. -/
def delegationFrom : Date := ⟨2021, 7, 1⟩

/-- Art. 37(6): a delegated act under Art. 17(7) or 23(5) enters into force if no objection is
    raised within two months of notification, extended by two months on request (day number of
    the last day). -/
def objectionEnd (notified : Date) (extended : Bool) : Nat :=
  (Reg1182_71.Period.months (if extended then 4 else 2)).lastDay notified

/-- Art. 37(6): the same period as Art. 16(5) of the ERDF Regulation. -/
theorem objection_same_as_erdf (d : Date) (e : Bool) : objectionEnd d e = ERDF.objectionEnd d e := by
  cases e <;> rfl

/-- Art. 39(2): each Member State appoints a government, a workers' and an employers'
    representative, each with an alternate, for at most seven years. -/
def committeeMembersPerState : Nat := 3

/-- Art. 39(2): the mandate of a member or alternate lasts at most seven years. -/
def maxMandateYears : Nat := 7

/-- Art. 39(6): opinions are adopted by an absolute majority of the votes validly cast. -/
def opinionAdopted (inFavour cast : Nat) : Bool := cast < 2 * inFavour

/-- Art. 39(6): a tie is not an absolute majority. -/
theorem tie_rejected (n : Nat) : opinionAdopted n (2 * n) = false := by
  simp [opinionAdopted]

/-- Programming periods, for Arts. 40 and 41. -/
inductive ProgrammingPeriod where
  | p2014_2020 | p2021_2027
  deriving DecidableEq, Repr

/-- Art. 40: Regulations 1304/2013 and 223/2014 keep governing the 2014-2020 programmes and
    operations under shared management; this Regulation governs 2021-2027 ones. -/
def sharedManagementRules : ProgrammingPeriod → String
  | .p2014_2020 => "Regulation (EU) No 1304/2013 and Regulation (EU) No 223/2014"
  | .p2021_2027 => "Regulation (EU) 2021/1057"

/-- Art. 41(3): appropriations may be entered beyond 2027 for actions not completed by
    31 December 2027. -/
def easiCompletionDate : Date := ⟨2027, 12, 31⟩

/-- Art. 41(5): EaSI costs may be eligible from 1 January 2021 even if incurred before the grant
    application, in duly justified cases specified in the financing decision. -/
def easiCostEligibleFrom (justifiedInFinancingDecision : Bool) (incurred applied : Date) : Bool :=
  decide (easiApplies ≤ incurred) && (decide (applied ≤ incurred) || justifiedInFinancingDecision)

end EuLaw.Regional.ESFPlus
