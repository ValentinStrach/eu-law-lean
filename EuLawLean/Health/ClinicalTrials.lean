import EuLawLean.Health.Regime
import EuLawLean.Time.Reg1182_71

/-!
# Clinical Trials Regulation (EU) No 536/2014

Regulation (EU) No 536/2014 of the European Parliament and of the Council of 16 April 2014 on
clinical trials on medicinal products for human use, and repealing Directive 2001/20/EC,
OJ L 158, 27.5.2014, p. 1, ELI http://data.europa.eu/eli/reg/2014/536/oj.

Version used: consolidated text 02014R0536-20221205, which includes Regulation (EU) 2022/641
(import of investigational medicinal products into Northern Ireland, Cyprus, Ireland and Malta,
Art. 61, not modelled) and Commission Delegated Regulation (EU) 2022/2239 (Annex VI, labelling,
not modelled). Later amendment checked against its text: Art. 183 of Regulation (EU) 2026/2648
(OJ L, 2026/2648, 3.12.2026) inserts Art. 5a (environmental risk assessment for investigational
medicinal products containing GMOs, CHMP opinion within 45 days of the validation date), a new
point (ca) and a subparagraph in Art. 6(1) (decentralised manufacturing), amends Art. 25(1)(d),
replaces Art. 26 (languages), inserts in Art. 37(4) a six-month time limit for the results
summary of paediatric trials, amends Art. 61(1), (2)(a), (4) and adds Art. 61(3a), amends
Art. 66(1)(c) (GMO labelling), Art. 89 (delegated acts) and Art. 91 (relation with other acts),
and adds point 8a to Annex I, section B.
Under Art. 187 of Regulation 2026/2648 these amendments apply from 24 December 2028
(`EuLaw.Health.packageApplies`). Only the Art. 37(4) change is modelled.

The date of application depends on the notice of Art. 82(3): Commission Decision (EU) 2021/1240
of 13 July 2021 on the compliance of the EU portal and the EU database, read on CELLAR in this
run, was published in OJ L 275 of 31 July 2021 (its recital 6 refers to Art. 99, second
paragraph).

## Checked figures and rules
* Art. 1: the Regulation applies to clinical trials, not to non-interventional studies.
* Art. 2(2)(1), (2), (4): a clinical study has one of three aims; it is a clinical trial if one of
  the conditions (a) to (c) holds; otherwise it is a non-interventional study.
* Art. 2(2)(3): a low-intervention clinical trial: (a) the investigational medicinal products
  other than placebos are authorised; (b) they are used according to the marketing authorisation,
  or the use is evidence-based; (c) the additional procedures pose no more than minimal
  additional risk or burden.
* Art. 2(2)(18), (19) and Art. 2(3): minors and incapacitated subjects; a subject who is both is
  deemed incapacitated.
* Art. 5(1): the reporting Member State notifies its role within six days. Art. 5(2): for an
  evidence-based (off-label) low-intervention trial, the proposed reporting Member State is one
  where the use is evidence-based. Art. 5(3): validation within 10 days (considerations of other
  Member States within seven days). Art. 5(4): silence means validated. Art. 5(5): at most 10
  days for the sponsor to complete, then five days for the reporting Member State; silence means
  validated; no reply means the application lapses. Art. 5(6): the validation date.
* Art. 6(4): final Part I of the assessment report within 45 days of the validation date;
  Art. 6(5): phases of 26, 12 and 7 days; Art. 6(7): 50 more days for advanced therapy or Annex
  point 1 products (expert consultation); Art. 6(8): additional information, extension of at
  most 31 days, sponsor reply within at most 12 days, coordinated review within 12 days and
  consolidation within 7 days; no reply means lapse in all Member States concerned.
* Art. 7(2), (3): Part II within 45 days of the validation date; extension of at most 31 days,
  sponsor reply within at most 12 days, assessment within 19 days of receipt; no reply means lapse
  in that Member State.
* Art. 8(1): one single decision within five days from the reporting date or the last day of the
  Art. 7 assessment, whichever is later. Art. 8(2): Part I conclusions bind, save three grounds of
  disagreement. Art. 8(4): refusal on those grounds, on Part II grounds, or after a negative ethics
  opinion valid for the whole Member State. Art. 8(5): a negative Part I conclusion binds all
  Member States concerned. Art. 8(6): tacit decision: the Part I conclusion. Art. 8(8): the
  notification date. Art. 8(9): the authorisation expires if no subject is included within two
  years.
* Art. 11: after a Part-I-only conclusion, the Part II application within two years, otherwise
  the Part I application lapses in that Member State.
* Art. 14(1), (3), (6), (8), (11): an additional Member State, only after the initial notification
  date; one decision within 52 days, extendable by at most 31 days; tacit decision.
* Art. 28(1)(a) to (h): general conditions; Art. 29(8): national law may require a minor's assent.
* Art. 30(1), (3): simplified consent in cluster trials, single Member State, low-intervention
  trial with products used according to their marketing authorisation.
* Art. 31(1), (2), (3): incapacitated subjects who neither gave nor refused consent before the
  onset of incapacity; conditions (a) to (g); national rules may prohibit (g)(ii) trials.
* Art. 32(1), (3): minors; conditions (a) to (g); express consent on reaching the age of legal
  competence.
* Art. 36(1) to (3), Art. 37(1), (2), (3), (5), (6), Art. 38(1), Art. 53(1): 15 days.
  Art. 37(4): results summary within one year of the end of the trial in all Member States
  concerned (six months for paediatric trials, Reg 2026/2648); clinical study report within 30
  days. Art. 37(7): a halt not resumed within two years. Art. 41(2): 24 hours.
  Art. 42(2): suspected unexpected serious adverse reactions, 7 days (fatal or life-threatening,
  also after reclassification) or 15 days. Art. 52(1), Art. 54(2): seven days.
* Arts. 48, 51, 57, 76(3): proportionate monitoring, traceability, master file, and no additional
  damage compensation for low-intervention trials.
* Art. 96(1): Directive 2001/20/EC repealed from the date of application. Art. 98(1): trials
  requested under the Directive before that date stay under it for three years. Art. 98(2): the
  6-to-18-month window, governed by the Directive until 42 months after the notice (alternative
  dates if the notice was published before 28 November 2015). Art. 99: entry into force on the
  twentieth day after publication; application six months after the notice, not before
  28 May 2016.

## Assumptions
* Days are calendar days counted from the day after the triggering event (Reg 1182/71
  Art. 3(1)). The timeline bound (`outcome_le`) counts plain day offsets; the date-level
  deadlines of Arts. 8(9), 11, 36 to 54 use `Reg1182_71.periodEnd`, which also moves an end on a
  weekend or holiday to the next working day.
* Art. 5(4) and (5): a notification made after the end of the period has no effect: the deemed
  validation on the last day of the period has already occurred.
* Art. 6(8) and Art. 7(3): the extension counts only when additional information was requested;
  the extension actually used is an input, capped at 31 days.
* Art. 8(1): "the last day of the assessment referred to in Article 7" is read as the last day of
  the Art. 7 period, extended if applicable, not the day the assessment was in fact completed.
* Art. 6(4): the reporting date is an input (`reported`); when absent it is taken as the last day
  of the Part I period. The bound on the total holds for a Part I report on time (`onTime`); the
  Regulation attaches no tacit effect to a late Part I report.
* Art. 2(2)(3)(b): the alternative (i) or (ii) is applied product by product, and placebos are
  exempt from (b) as from (a). Art. 30(3)(c): placebos are not required to be used "in
  accordance with the terms of the marketing authorisation".
* Art. 31(1): an incapacitated subject who gave informed consent before the onset of incapacity
  falls under Art. 28 only; one who refused cannot be included (the Regulation is silent).
* Art. 82(3), Art. 99: Commission Decision (EU) 2021/1240, published on 31 July 2021, is taken
  as the notice of Art. 82(3); the Regulation does not name it.
* Art. 98(1) and (2), Art. 99: "until" a date excludes that date, and "as from" includes it, so
  the Directive governs transitional trials up to 30 January 2025 and the Regulation governs
  every trial from 31 January 2025 (both periods of Art. 98 end on the same day). The text
  gives no "30 January 2025": that day is derived. The Art. 98(2) window "between" six and 18
  months after the notice is read the same way: it includes 31 January 2022 and ends on
  30 January 2023.
* Reg 2026/2648 Art. 183(6): the six-month time limit is applied to trials whose end in all
  Member States concerned falls on or after 24 December 2028.

Not modelled: the dossier contents (Annexes I and II), substantial modifications (Arts. 15 to 24),
co-sponsorship, labelling, manufacturing, inspections, the EU portal and database, Art. 33
(pregnant or breastfeeding women), Art. 34 (national measures), Art. 35 (emergency situations),
fees and penalties. Pending proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.Health.ClinicalTrials

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Health

/-! ## Periods in days -/

/-- Art. 5(1), sixth subparagraph: the reporting Member State notifies its role within six days
    from the submission of the application dossier. -/
def rmsNoticeDays : Nat := 6
/-- Art. 5(3): validation within 10 days from the submission. -/
def validationDays : Nat := 10
/-- Art. 5(3), second subparagraph: considerations of the other Member States concerned within
    seven days. -/
def validationConsiderationsDays : Nat := 7
/-- Art. 5(5), first subparagraph: at most 10 days for the sponsor to comment or complete. -/
def completionDays : Nat := 10
/-- Art. 5(5), second subparagraph: five days from receipt of the comments. -/
def revalidationDays : Nat := 5
/-- Art. 6(4) and Art. 7(2): 45 days from the validation date. -/
def assessmentDays : Nat := 45
/-- Art. 6(5)(a): initial assessment phase. -/
def initialAssessmentDays : Nat := 26
/-- Art. 6(5)(b) and Art. 6(8), fourth subparagraph: coordinated review phase. -/
def coordinatedReviewDays : Nat := 12
/-- Art. 6(5)(c) and Art. 6(8), fourth subparagraph: consolidation phase. -/
def consolidationDays : Nat := 7
/-- Art. 6(7): a further 50 days to consult experts (advanced therapy investigational medicinal
    products, or products of point 1 of the Annex to Regulation 726/2004). -/
def expertDays : Nat := 50
/-- Art. 6(8), Art. 7(3), Art. 14(6) and (8): the period may be extended by at most 31 days. -/
def infoExtensionDays : Nat := 31
/-- Art. 6(8), third subparagraph, Art. 7(3), second subparagraph: the sponsor's period for
    additional information does not exceed 12 days. -/
def sponsorInfoDays : Nat := 12
/-- Art. 7(3), third subparagraph: Part II assessment completed within 19 days of receipt. -/
def partIIReviewDays : Nat := 19
/-- Art. 8(1): the decision within five days. -/
def decisionDays : Nat := 5
/-- Art. 14(3): decision of an additional Member State concerned within 52 days. -/
def additionalMSDays : Nat := 52

/-- Art. 6(5): the three phases make up the 45 days of Art. 6(4). -/
theorem phases_sum :
    initialAssessmentDays + coordinatedReviewDays + consolidationDays = assessmentDays := rfl

/-- Art. 6(8): the sponsor's 12 days, 12 days of coordinated review and 7 days of consolidation
    make up the 31-day extension. -/
theorem partI_info_sum :
    sponsorInfoDays + coordinatedReviewDays + consolidationDays = infoExtensionDays := rfl

/-- Art. 7(3): the sponsor's 12 days and the 19 days of assessment make up the 31 days. -/
theorem partII_info_sum : sponsorInfoDays + partIIReviewDays = infoExtensionDays := rfl

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 2(2)(1), (2): the features of a study relevant to its classification. -/
structure Study where
  /-- Art. 2(2)(1)(a): to discover or verify clinical, pharmacological or pharmacodynamic
      effects. -/
  effects : Bool := false
  /-- Art. 2(2)(1)(b): to identify adverse reactions. -/
  adverseReactions : Bool := false
  /-- Art. 2(2)(1)(c): absorption, distribution, metabolism and excretion. -/
  pharmacokinetics : Bool := false
  /-- Art. 2(2)(2)(a): assignment decided in advance, outside normal clinical practice. -/
  assignmentOutsidePractice : Bool := false
  /-- Art. 2(2)(2)(b): prescription decided together with inclusion. -/
  prescriptionWithInclusion : Bool := false
  /-- Art. 2(2)(2)(c): additional diagnostic or monitoring procedures. -/
  additionalProcedures : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2)(1): a clinical study. -/
def Study.isClinicalStudy (s : Study) : Bool :=
  s.effects || s.adverseReactions || s.pharmacokinetics

/-- Art. 2(2)(2): a clinical trial is a clinical study meeting any of conditions (a) to (c). -/
def Study.isClinicalTrial (s : Study) : Bool :=
  s.isClinicalStudy &&
    (s.assignmentOutsidePractice || s.prescriptionWithInclusion || s.additionalProcedures)

/-- Art. 2(2)(4): a non-interventional study is a clinical study other than a clinical trial. -/
def Study.isNonInterventional (s : Study) : Bool := s.isClinicalStudy && !s.isClinicalTrial

/-- Art. 1: the Regulation applies to clinical trials and not to non-interventional studies. -/
def Study.inScope (s : Study) : Bool := s.isClinicalTrial

/-- Art. 1, second paragraph: a non-interventional study is out of scope. -/
theorem nonInterventional_out (s : Study) (h : s.isNonInterventional = true) :
    s.inScope = false := by
  simp only [Study.isNonInterventional, Bool.and_eq_true, Bool.not_eq_true'] at h
  exact h.2

/-- An investigational medicinal product as used in a trial (Art. 2(2)(5), (9)). -/
structure IMP where
  /-- Art. 2(2)(5): a placebo. -/
  placebo : Bool := false
  /-- Art. 2(2)(9): authorised under Regulation 726/2004 or in a Member State concerned. -/
  authorised : Bool := true
  /-- Art. 2(2)(3)(b)(i): used in accordance with the terms of the marketing authorisation. -/
  perMarketingAuthorisation : Bool := true
  /-- Art. 2(2)(3)(b)(ii): evidence-based use supported by published scientific evidence in a
      Member State concerned. -/
  evidenceBased : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2)(3)(a): authorised, unless a placebo. -/
def IMP.authorisedOrPlacebo (i : IMP) : Bool := i.placebo || i.authorised

/-- Art. 2(2)(3)(b): used according to the marketing authorisation or evidence-based. -/
def IMP.useJustified (i : IMP) : Bool := i.placebo || i.perMarketingAuthorisation || i.evidenceBased

/-- Art. 2(2)(3): the design of a trial, for the low-intervention test. -/
structure TrialDesign where
  /-- Art. 2(2)(3)(a), (b): the investigational medicinal products. -/
  imps : List IMP
  /-- Art. 2(2)(3)(c): additional procedures pose no more than minimal additional risk or
      burden compared to normal clinical practice in a Member State concerned. -/
  minimalAdditionalRisk : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2)(3): a low-intervention clinical trial. -/
def TrialDesign.lowIntervention (t : TrialDesign) : Bool :=
  t.imps.all IMP.authorisedOrPlacebo && t.imps.all IMP.useJustified && t.minimalAdditionalRisk

/-- Art. 5(2): a product is used outside the terms of its marketing authorisation. -/
def TrialDesign.offLabel (t : TrialDesign) : Bool :=
  t.imps.any (fun i => !i.placebo && !i.perMarketingAuthorisation)

/-- Art. 2(2)(3)(a): an unauthorised product (other than a placebo) excludes the
    low-intervention status. -/
theorem lowIntervention_needs_authorised (t : TrialDesign) (i : IMP) (hi : i ∈ t.imps)
    (hp : i.placebo = false) (ha : i.authorised = false) : t.lowIntervention = false := by
  have h : t.imps.all IMP.authorisedOrPlacebo = false := by
    rw [List.all_eq_false]; exact ⟨i, hi, by simp [IMP.authorisedOrPlacebo, hp, ha]⟩
  simp [TrialDesign.lowIntervention, h]

/-- Art. 2(2)(3)(c): more than minimal additional risk excludes the low-intervention status. -/
theorem lowIntervention_needs_minimal_risk (t : TrialDesign) (h : t.minimalAdditionalRisk = false) :
    t.lowIntervention = false := by
  simp [TrialDesign.lowIntervention, h]

/-- Art. 5(2): for a low-intervention trial with off-label but evidence-based use, the proposed
    reporting Member State is one where the use is evidence-based; otherwise any Member State
    concerned may be proposed (Art. 5(1)). -/
def rmsProposalOk {α : Type} [DecidableEq α] (t : TrialDesign) (evidenceBasedIn : List α)
    (proposed : α) : Bool :=
  if t.lowIntervention && t.offLabel then evidenceBasedIn.contains proposed else true

/-- Arts. 5(2), 30(3)(c), 48(a), 51, 57 and 76(3): simplified rules for low-intervention trials. -/
inductive Simplification where
  /-- Art. 5(2): choice of the reporting Member State. -/
  | evidenceBasedReportingState
  /-- Art. 30(3)(c): simplified informed consent in cluster trials (if also used according to
      the marketing authorisation). -/
  | clusterConsent
  /-- Art. 48(a): monitoring proportionate to the low-intervention character. -/
  | proportionateMonitoring
  /-- Art. 51: proportionate traceability, storage, return and destruction. -/
  | proportionateTraceability
  /-- Art. 57: master file taking account of the low-intervention character. -/
  | proportionateMasterFile
  /-- Art. 76(3): no additional damage compensation if the existing system covers the risk. -/
  | noAdditionalCompensation
  deriving DecidableEq, Repr

/-- Arts. 5(2), 30(3)(c), 48(a), 51, 57 and 76(3): the simplifications available to a trial;
    `covered` says whether the compensation system in place covers the possible damage. -/
def simplifications (t : TrialDesign) (covered : Bool) : List Simplification :=
  if t.lowIntervention then
    (if t.offLabel then [.evidenceBasedReportingState] else [.clusterConsent]) ++
      [.proportionateMonitoring, .proportionateTraceability, .proportionateMasterFile] ++
      (if covered then [.noAdditionalCompensation] else [])
  else []

/-- Art. 2(2)(3): a trial that is not low-intervention gets no simplification. -/
theorem simplifications_none (t : TrialDesign) (c : Bool) (h : t.lowIntervention = false) :
    simplifications t c = [] := by
  simp [simplifications, h]

/-! ## Validation (Art. 5) -/

/-- Art. 5(3) to (5): the facts of validation; days are counted from the submission
    (`firstNotice`), from the first notice (`reply`) and from the reply (`secondNotice`). -/
structure ValidationFacts where
  /-- Art. 5(3): the day of the reporting Member State's notification (`none`: silence). -/
  firstNotice : Option Nat := none
  /-- Art. 5(5): the notification finds the dossier incomplete or out of scope. -/
  incomplete : Bool := false
  /-- Art. 5(5): the period set for the sponsor (at most 10 days). -/
  sponsorLimit : Nat := completionDays
  /-- Art. 5(5): the sponsor's reply, in days after the notification (`none`: no reply). -/
  reply : Option Nat := none
  /-- Art. 5(5): the second notification, in days after the reply (`none`: silence). -/
  secondNotice : Option Nat := none
  /-- Art. 5(5): the second notification finds the application compliant. -/
  complies : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5: the outcome of validation. -/
inductive ValidationOutcome where
  /-- Art. 5(6): validated, with the validation date in days after submission. -/
  | validated (day : Nat)
  /-- Art. 5(5), fourth subparagraph: lapsed in all Member States concerned. -/
  | lapsed
  /-- Art. 5(5), second subparagraph: not compliant after the sponsor's reply. -/
  | rejected
  deriving DecidableEq, Repr

/-- Art. 5(3) to (6): validation and the validation date (tacit validation under Art. 5(4) and
    the third subparagraph of Art. 5(5)). -/
def validation (v : ValidationFacts) : ValidationOutcome :=
  match v.firstNotice with
  | none => .validated validationDays
  | some d =>
    if validationDays < d then .validated validationDays
    else if !v.incomplete then .validated d
    else match v.reply with
      | none => .lapsed
      | some r =>
        if min v.sponsorLimit completionDays < r then .lapsed
        else match v.secondNotice with
          | none => .validated (d + r + revalidationDays)
          | some s =>
            if revalidationDays < s then .validated (d + r + revalidationDays)
            else if v.complies then .validated (d + r + s) else .rejected

/-- Art. 5(4), (6): silence validates the application on the tenth day. -/
theorem validation_tacit : validation {} = .validated 10 := rfl

/-- Art. 5(3) to (6): the validation date is at most 25 days after submission
    (10 + 10 + 5). -/
theorem validation_le (v : ValidationFacts) (n : Nat) (h : validation v = .validated n) :
    n ≤ 25 := by
  have e1 : validationDays = 10 := rfl
  have e2 : completionDays = 10 := rfl
  have e3 : revalidationDays = 5 := rfl
  unfold validation at h
  repeat' split at h
  all_goals first
    | (cases h; done)
    | (injection h with h; omega)

/-- Helper for Art. 5(5): the bound 25 is the sum of the three periods. -/
theorem validation_bound_eq : validationDays + completionDays + revalidationDays = 25 := rfl

/-! ## Assessment and decision timeline (Arts. 6 to 8) -/

/-- Art. 6(8), Art. 7(3): a request for additional information; `limit` is the period set for
    the sponsor and `reply` the day of the reply after the request (`none`: no reply). -/
structure InfoRequest where
  /-- The period set by the Member State (at most 12 days). -/
  limit : Nat := sponsorInfoDays
  /-- The sponsor's reply, in days after the request. -/
  reply : Option Nat := some 0
  deriving DecidableEq, Repr

/-- Art. 6(8), fifth subparagraph, Art. 7(3), fourth subparagraph: the application lapses if the
    sponsor does not reply within the period set, which does not exceed 12 days. -/
def InfoRequest.lapsed (q : InfoRequest) : Bool :=
  match q.reply with
  | none => true
  | some r => decide (min q.limit sponsorInfoDays < r)

/-- Art. 6(4), (7), (8): the Part I period in days after the validation date. -/
def partIPeriod (experts : Bool) (ext : Nat) : Nat :=
  assessmentDays + (if experts then expertDays else 0) + min ext infoExtensionDays

/-- Art. 7(2), (3): the Part II period in days after the validation date. -/
def partIIPeriod (ext : Nat) : Nat := assessmentDays + min ext infoExtensionDays

/-- Art. 6(4), (7), (8): at most 45 + 50 + 31 = 126 days. -/
theorem partIPeriod_le (e : Bool) (x : Nat) : partIPeriod e x ≤ 126 := by
  unfold partIPeriod
  cases e <;> simp [assessmentDays, expertDays, infoExtensionDays] <;> omega

/-- Art. 6(4), (8): without the expert extension, at most 45 + 31 = 76 days. -/
theorem partIPeriod_le_no_experts (x : Nat) : partIPeriod false x ≤ 76 := by
  unfold partIPeriod
  simp [assessmentDays, infoExtensionDays]; omega

/-- Art. 7(2), (3): at most 45 + 31 = 76 days. -/
theorem partIIPeriod_le (x : Nat) : partIIPeriod x ≤ 76 := by
  unfold partIIPeriod
  simp [assessmentDays, infoExtensionDays]; omega

/-- Arts. 5 to 8: an application for authorisation, seen from one Member State concerned. -/
structure Application where
  /-- Art. 5: validation facts. -/
  validationFacts : ValidationFacts := {}
  /-- Art. 6(7): expert consultation extension used. -/
  experts : Bool := false
  /-- Art. 6(8): request for additional information on Part I. -/
  partIRequest : Option InfoRequest := none
  /-- Art. 6(8), second subparagraph: extension used (capped at 31 days). -/
  partIExtension : Nat := 0
  /-- Art. 7(2), (3): request for additional information on Part II. -/
  partIIRequest : Option InfoRequest := none
  /-- Art. 7(3), first subparagraph: extension used (capped at 31 days). -/
  partIIExtension : Nat := 0
  /-- Art. 6(6): the reporting date, in days after the validation date (`none`: the last day
      of the Part I period). -/
  reported : Option Nat := none
  /-- Art. 8(1): the decision, in days after the later of the reporting date and the end of the
      Part II period (`none`: no notification). -/
  decision : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 6(4), (7), (8): the end of the Part I period, in days after the validation date. -/
def Application.partIEnd (a : Application) : Nat :=
  partIPeriod a.experts (if a.partIRequest.isSome then a.partIExtension else 0)

/-- Art. 7(2), (3): the end of the Part II period, in days after the validation date. -/
def Application.partIIEnd (a : Application) : Nat :=
  partIIPeriod (if a.partIIRequest.isSome then a.partIIExtension else 0)

/-- Art. 6(6): the reporting date, in days after the validation date. -/
def Application.reportingDay (a : Application) : Nat := a.reported.getD a.partIEnd

/-- Art. 6(4): the final Part I report is submitted within the period. -/
def Application.onTime (a : Application) : Bool := decide (a.reportingDay ≤ a.partIEnd)

/-- Arts. 5 to 8: the outcome of an application in a Member State concerned. -/
inductive Outcome where
  /-- Art. 5(5): lapsed at validation. -/
  | lapsedAtValidation
  /-- Art. 5(5): not validated. -/
  | notValidated
  /-- Art. 6(8): lapsed in all Member States concerned. -/
  | lapsedPartI
  /-- Art. 7(3): lapsed in this Member State. -/
  | lapsedPartII
  /-- Art. 8(1), (6), (8): decided; the notification date in days after submission, and whether
      the decision is tacit. -/
  | decided (notificationDay : Nat) (tacit : Bool)
  deriving DecidableEq, Repr

/-- Arts. 5 to 8: the outcome and the notification date (Art. 8(8): the last day of the period
    when the sponsor is not notified in time; Art. 8(6): the decision is then tacit). -/
def Application.outcome (a : Application) : Outcome :=
  match validation a.validationFacts with
  | .lapsed => .lapsedAtValidation
  | .rejected => .notValidated
  | .validated v =>
    if (a.partIRequest.map InfoRequest.lapsed).getD false then .lapsedPartI
    else if (a.partIIRequest.map InfoRequest.lapsed).getD false then .lapsedPartII
    else match a.decision with
      | some k => .decided (v + max a.reportingDay a.partIIEnd + min k decisionDays)
          (decide (decisionDays < k))
      | none => .decided (v + max a.reportingDay a.partIIEnd + decisionDays) true

/-- Arts. 5 to 8: with a Part I report on time, the decision is notified (or deemed notified) at
    most 156 days after submission: 25 days of validation, 126 days of Part I (45 + 50 + 31) and
    5 days for the decision. -/
theorem outcome_le (a : Application) (hon : a.onTime = true) (n : Nat) (t : Bool)
    (h : a.outcome = .decided n t) : n ≤ 156 := by
  have h2 : a.partIEnd ≤ 126 := partIPeriod_le _ _
  have h3 : a.partIIEnd ≤ 76 := partIIPeriod_le _
  have h4 : a.reportingDay ≤ a.partIEnd := of_decide_eq_true hon
  have hd : decisionDays = 5 := rfl
  unfold Application.outcome at h
  cases hv : validation a.validationFacts with
  | lapsed => rw [hv] at h; cases h
  | rejected => rw [hv] at h; cases h
  | validated v =>
    have h1 := validation_le _ _ hv
    rw [hv] at h
    simp only at h
    split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · injection h with h; omega
        · injection h with h; omega

/-- Arts. 5 to 8: without the Art. 6(7) expert extension, at most 106 days (25 + 76 + 5). -/
theorem outcome_le_no_experts (a : Application) (he : a.experts = false) (hon : a.onTime = true)
    (n : Nat) (t : Bool) (h : a.outcome = .decided n t) : n ≤ 106 := by
  have h2 : a.partIEnd ≤ 76 := by
    unfold Application.partIEnd; rw [he]; exact partIPeriod_le_no_experts _
  have h3 : a.partIIEnd ≤ 76 := partIIPeriod_le _
  have h4 : a.reportingDay ≤ a.partIEnd := of_decide_eq_true hon
  have hd : decisionDays = 5 := rfl
  unfold Application.outcome at h
  cases hv : validation a.validationFacts with
  | lapsed => rw [hv] at h; cases h
  | rejected => rw [hv] at h; cases h
  | validated v =>
    have h1 := validation_le _ _ hv
    rw [hv] at h
    simp only at h
    split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · injection h with h; omega
        · injection h with h; omega

/-- Arts. 5 to 8, non-vacuity of `outcome_le`: the bound of 156 days is reached (dossier completed on the last
    day, expert extension, full 31-day extension, silence at every step). -/
def worstCase : Application :=
  { validationFacts := { firstNotice := some 10, incomplete := true, reply := some 10 },
    experts := true, partIRequest := some { reply := some 12 }, partIExtension := 31 }

/-- Arts. 5(5), 6(7), 6(8) and 8(6), non-vacuity: `worstCase` reaches 156 days, by tacit decision. -/
theorem worstCase_outcome : worstCase.outcome = .decided 156 true := by decide

/-- Art. 8(8): the notification date as a calendar date (`none` if there is no decision). -/
def notificationDate (submitted : Date) (a : Application) : Option Date :=
  match a.outcome with
  | .decided n _ => some (submitted.addDays n)
  | _ => none

/-- Arts. 5 to 8: the notification date is at most 156 days after submission. -/
theorem notificationDate_le (submitted : Date) (a : Application) (hon : a.onTime = true)
    (d : Date) (h : notificationDate submitted a = some d) : d ≤ submitted.addDays 156 := by
  unfold notificationDate at h
  split at h
  · rename_i n t hn
    cases h
    exact Date.addDays_mono _ (outcome_le a hon n t hn)
  · cases h

/-! ## Content of the decision (Art. 8(2) to (6)) -/

/-- Art. 6(3): the conclusion on Part I. -/
inductive Conclusion where
  /-- Art. 6(3)(a). -/
  | acceptable
  /-- Art. 6(3)(b). -/
  | acceptableWithConditions
  /-- Art. 6(3)(c). -/
  | notAcceptable
  deriving DecidableEq, Repr

/-- Art. 8(1): the decision of a Member State concerned. -/
inductive Decision where
  /-- Authorised. -/
  | authorised
  /-- Authorised subject to conditions. -/
  | authorisedWithConditions
  /-- Refused. -/
  | refused
  deriving DecidableEq, Repr

/-- Art. 8(2), second subparagraph: the only grounds on which a Member State concerned may
    disagree with the Part I conclusion. -/
inductive DisagreementGround where
  /-- Art. 8(2)(a): inferior treatment compared to normal clinical practice. -/
  | inferiorTreatment
  /-- Art. 8(2)(b): infringement of national law under Art. 90. -/
  | nationalLaw
  /-- Art. 8(2)(c): subject safety and data reliability considerations under Art. 6(5) or (8). -/
  | safetyOrData
  deriving DecidableEq, Repr

/-- Art. 8(2) to (4): the position of a Member State concerned. -/
structure MemberStateView where
  /-- Art. 8(2): grounds of disagreement invoked. -/
  disagreement : List DisagreementGround := []
  /-- Art. 7(1), Art. 8(4): the Part II aspects are complied with. -/
  partIICompliant : Bool := true
  /-- Art. 8(4): a negative ethics committee opinion valid for the entire Member State. -/
  negativeEthicsOpinion : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(4): the Member State refuses. -/
def MemberStateView.refuses (m : MemberStateView) : Bool :=
  !m.disagreement.isEmpty || !m.partIICompliant || m.negativeEthicsOpinion

/-- Art. 8(2) to (5): the express decision of a Member State concerned. -/
def decisionOf (c : Conclusion) (m : MemberStateView) : Decision :=
  match c with
  | .notAcceptable => .refused
  | .acceptable => if m.refuses then .refused else .authorised
  | .acceptableWithConditions => if m.refuses then .refused else .authorisedWithConditions

/-- Art. 8(6): the tacit decision is the conclusion on Part I. -/
def tacitDecision : Conclusion → Decision
  | .acceptable => .authorised
  | .acceptableWithConditions => .authorisedWithConditions
  | .notAcceptable => .refused

/-- Art. 8(5): a negative Part I conclusion binds every Member State concerned. -/
theorem notAcceptable_binds (m : MemberStateView) : decisionOf .notAcceptable m = .refused := rfl

/-- Art. 8(2), (4): an authorisation requires an acceptable Part I conclusion and no ground of
    refusal. -/
theorem authorised_iff (c : Conclusion) (m : MemberStateView) :
    decisionOf c m = .authorised ↔ c = .acceptable ∧ m.refuses = false := by
  cases c <;> cases hr : m.refuses <;> simp [decisionOf, hr]

/-- Art. 8(2), (3): without a ground of refusal, the express decision follows the Part I
    conclusion, like the tacit one. -/
theorem decisionOf_eq_tacit (c : Conclusion) (m : MemberStateView) (h : m.refuses = false) :
    decisionOf c m = tacitDecision c := by
  cases c <;> simp [decisionOf, tacitDecision, h]

/-- Art. 8(6), counterexample: a tacit decision authorises a trial whose Part II aspects the
    Member State would have found non-compliant. -/
theorem tacit_ignores_partII :
    tacitDecision .acceptable = .authorised ∧
      decisionOf .acceptable { partIICompliant := false } = .refused := ⟨rfl, rfl⟩

/-! ## Part-I-only applications, additional Member States, expiry (Arts. 8(9), 11, 14) -/

/-- Art. 11: the last day to apply for Part II after the notification of the Part I conclusion
    (two years), as a day number. -/
def partIIApplicationDeadline (hol : List Date) (partINotified : Date) : Nat :=
  periodEnd hol partINotified (.years 2)

/-- Art. 11: the Part I application lapses in a Member State where no Part II application was
    made within two years (`applied = none`: none made); `asOf` is the date of assessment. -/
def partILapsed (hol : List Date) (partINotified asOf : Date) (applied : Option Date) : Bool :=
  match applied with
  | some d => decide (partIIApplicationDeadline hol partINotified < d.toDays)
  | none => decide (partIIApplicationDeadline hol partINotified < asOf.toDays)

/-- Art. 8(9): the authorisation expires in a Member State where no subject is included within
    two years from the notification date, unless an extension was approved under Chapter III. -/
def authorisationExpired (hol : List Date) (notified asOf : Date) (firstInclusion : Option Date)
    (extended : Bool) : Bool :=
  !extended &&
    match firstInclusion with
    | some d => decide (periodEnd hol notified (.years 2) < d.toDays)
    | none => decide (periodEnd hol notified (.years 2) < asOf.toDays)

/-- Art. 8(9): no expiry before the second anniversary of the notification date. -/
theorem not_expired_early (hol : List Date) (notified asOf : Date) (f : Option Date) (e : Bool)
    (h : asOf.toDays ≤ (notified.addMonths 24).toDays)
    (hf : ∀ d, f = some d → d.toDays ≤ asOf.toDays) :
    authorisationExpired hol notified asOf f e = false := by
  have hl : (notified.addMonths 24).toDays ≤ periodEnd hol notified (.years 2) :=
    lastDay_le_periodEnd hol notified (.years 2)
  unfold authorisationExpired
  cases e
  · cases f with
    | none => simp; omega
    | some d => have := hf d rfl; simp; omega
  · rfl

/-- Art. 14(3), (6), (8): the decision period of an additional Member State concerned, in days
    from the submission (52 days, plus at most 31). -/
def additionalPeriod (ext : Nat) : Nat := additionalMSDays + min ext infoExtensionDays

/-- Art. 14(3), (6), (8): at most 83 days. -/
theorem additionalPeriod_le (x : Nat) : additionalPeriod x ≤ 83 := by
  unfold additionalPeriod; simp [additionalMSDays, infoExtensionDays]; omega

/-- Art. 14(1), second subparagraph, and Art. 14(12): the application to an additional Member
    State may be submitted only after the notification date of the initial authorisation and not
    while a Chapter III procedure is pending. -/
def additionalSubmissionOk (initialNotification submitted : Date) (modificationPending : Bool) :
    Bool :=
  decide (initialNotification < submitted) && !modificationPending

/-! ## Informed consent (Arts. 2(3), 28, 29, 30, 31, 32) -/

/-- Art. 2(2)(18), (19): a subject, with the age of legal competence under the law of the
    Member State concerned. -/
structure Subject where
  /-- Age in years. -/
  age : Nat
  /-- Art. 2(2)(18): the age of legal competence to give informed consent. -/
  ageOfCompetence : Nat := 18
  /-- Art. 2(2)(19): incapable of giving informed consent for reasons other than age. -/
  incapable : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2)(18), (19), Art. 2(3): the category of a subject. -/
inductive Category where
  /-- Able to give informed consent. -/
  | capable
  /-- Art. 2(2)(18). -/
  | minor
  /-- Art. 2(2)(19), and Art. 2(3) for subjects who are both. -/
  | incapacitated
  deriving DecidableEq, Repr

/-- Art. 2(2)(18), (19), Art. 2(3): a subject who is both a minor and incapacitated is deemed
    incapacitated. -/
def Subject.category (s : Subject) : Category :=
  if s.incapable then .incapacitated
  else if s.age < s.ageOfCompetence then .minor else .capable

/-- Art. 2(3): an incapable minor is an incapacitated subject. -/
theorem minor_and_incapacitated (s : Subject) (h : s.incapable = true) :
    s.category = .incapacitated := by
  simp [Subject.category, h]

/-- Art. 28(1)(a) to (h): the general conditions. -/
structure GeneralConditions where
  /-- (a): benefits justify risks, constantly monitored. -/
  benefitsJustifyRisks : Bool := true
  /-- (b): informed under Art. 29(2) to (6). -/
  informed : Bool := true
  /-- (c): informed consent under Art. 29(1), (7), (8), by the subject or, if unable, the legally
      designated representative. -/
  consent : Bool := true
  /-- (d): integrity, privacy and data protection safeguarded. -/
  integrity : Bool := true
  /-- (e): minimal pain, discomfort and fear; risk threshold in the protocol. -/
  minimalBurden : Bool := true
  /-- (f): medical care by a qualified doctor or dental practitioner. -/
  qualifiedDoctor : Bool := true
  /-- (g): contact details provided. -/
  contactDetails : Bool := true
  /-- (h): no undue influence. -/
  noUndueInfluence : Bool := true
  deriving DecidableEq, Repr

/-- Art. 28(1): all general conditions are met. -/
def GeneralConditions.met (g : GeneralConditions) : Bool :=
  g.benefitsJustifyRisks && g.informed && g.consent && g.integrity && g.minimalBurden &&
    g.qualifiedDoctor && g.contactDetails && g.noUndueInfluence

/-- Art. 31(1)(g) and Art. 32(1)(g): the expected benefit. -/
inductive Benefit where
  /-- Point (g)(i): direct benefit outweighing risks and burdens. -/
  | direct
  /-- Point (g)(ii): benefit for the represented population, with minimal risk and burden. -/
  | populationMinimalRisk
  /-- Neither. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 31(1) and Art. 32(1): the specific conditions for incapacitated subjects and minors. -/
structure SpecificConditions where
  /-- Point (a): informed consent of the legally designated representative. -/
  representativeConsent : Bool := true
  /-- Point (b): information adapted to capacity, or to age and maturity by trained staff. -/
  adaptedInformation : Bool := true
  /-- Point (c): an explicit wish to refuse or withdraw is respected. -/
  refusalRespected : Bool := true
  /-- Point (d): no incentives beyond compensation for expenses and loss of earnings. -/
  noIncentives : Bool := true
  /-- Point (e): essential for this population (Art. 32(1)(e): or a condition only occurring in
      minors). -/
  essential : Bool := true
  /-- Point (f): relates directly to the subject's condition (Art. 32(1)(f): or can only be
      carried out on minors). -/
  relatesToCondition : Bool := true
  /-- Point (g): the expected benefit. -/
  benefit : Benefit := .direct
  /-- Art. 31(1)(g)(ii): the condition is life-threatening or debilitating. -/
  lifeThreatening : Bool := false
  deriving DecidableEq, Repr

/-- Art. 31(1) and Art. 32(1), points (a) to (f). -/
def SpecificConditions.basic (c : SpecificConditions) : Bool :=
  c.representativeConsent && c.adaptedInformation && c.refusalRespected && c.noIncentives &&
    c.essential && c.relatesToCondition

/-- Art. 31(1)(g) and (2): the benefit test for incapacitated subjects; `nationalBan` is a
    stricter national rule prohibiting point (g)(ii) trials. -/
def SpecificConditions.incapacitatedBenefit (c : SpecificConditions) (nationalBan : Bool) : Bool :=
  match c.benefit with
  | .direct => true
  | .populationMinimalRisk => c.lifeThreatening && !nationalBan
  | .none => false

/-- Art. 32(1)(g): the benefit test for minors. -/
def SpecificConditions.minorBenefit (c : SpecificConditions) : Bool :=
  c.benefit != .none

/-- Art. 31(1), chapeau: a decision taken before the onset of incapacity. -/
inductive PriorDecision where
  /-- No decision before the onset of incapacity. -/
  | none
  /-- Informed consent given before the onset of incapacity. -/
  | consented
  /-- Refused before the onset of incapacity. -/
  | refused
  deriving DecidableEq, Repr

/-- Arts. 28, 29(8), 31 and 32: the subject may be included. `assentRequired` is a national rule
    under Art. 29(8) requiring the assent of a minor capable of forming an opinion; `assent` is
    that assent; `nationalBan` is a rule under Art. 31(2). -/
def mayInclude (s : Subject) (g : GeneralConditions) (c : SpecificConditions)
    (prior : PriorDecision := .none) (nationalBan : Bool := false)
    (assentRequired : Bool := false) (assent : Bool := true) : Bool :=
  g.met &&
    match s.category with
    | .capable => true
    | .incapacitated =>
      match prior with
      | .consented => true
      | .refused => false
      | .none => c.basic && c.incapacitatedBenefit nationalBan
    | .minor => c.basic && c.minorBenefit && (!assentRequired || assent)

/-- Art. 28(1): no subject is included when a general condition fails. -/
theorem general_needed (s : Subject) (g : GeneralConditions) (c : SpecificConditions)
    (p : PriorDecision) (b r a : Bool) (h : g.met = false) :
    mayInclude s g c p b r a = false := by
  simp [mayInclude, h]

/-- Art. 31(1)(a) and Art. 32(1)(a): a minor or an incapacitated subject who made no prior
    decision is not included without the consent of the legally designated representative. -/
theorem representative_needed (s : Subject) (g : GeneralConditions) (c : SpecificConditions)
    (b r a : Bool) (hs : s.category ≠ .capable) (hc : c.representativeConsent = false) :
    mayInclude s g c .none b r a = false := by
  unfold mayInclude
  cases hcat : s.category with
  | capable => exact absurd hcat hs
  | incapacitated => simp [SpecificConditions.basic, hc]
  | minor => simp [SpecificConditions.basic, hc]

/-- Art. 31(1)(g)(ii) and (2): a national ban excludes incapacitated subjects from trials with
    only a population benefit. -/
theorem nationalBan_effect (s : Subject) (g : GeneralConditions) (c : SpecificConditions)
    (hs : s.incapable = true) (hb : c.benefit = .populationMinimalRisk) :
    mayInclude s g c .none true = false := by
  simp [mayInclude, Subject.category, hs, SpecificConditions.incapacitatedBenefit, hb]

/-- Art. 32(1)(g)(ii) and Art. 31(1)(g)(ii), counterexample: the same population-benefit trial
    is open to a minor but closed to an incapacitated adult when the condition is not
    life-threatening or debilitating. -/
theorem minor_vs_incapacitated :
    mayInclude { age := 10 } {} { benefit := .populationMinimalRisk } = true ∧
      mayInclude { age := 40, incapable := true } {} { benefit := .populationMinimalRisk } =
        false := ⟨rfl, rfl⟩

/-- Art. 32(3): a minor who reaches the age of legal competence during the trial continues only
    after giving express informed consent. -/
def mayContinue (now : Subject) (ownConsent : Bool) : Bool :=
  match now.category with
  | .capable => ownConsent
  | _ => true

/-- Art. 32(3): continuation after majority requires the subject's own consent. -/
theorem continue_needs_consent (s : Subject) (h1 : s.incapable = false)
    (h2 : s.ageOfCompetence ≤ s.age) : mayContinue s false = false := by
  have : ¬ s.age < s.ageOfCompetence := by omega
  simp [mayContinue, Subject.category, h1, this]

/-- Art. 30(1), (3): a cluster trial eligible for simplified informed consent. -/
structure ClusterTrial where
  /-- Art. 30(1): conducted exclusively in one Member State, which allows the simplified means. -/
  singleMemberState : Bool
  /-- Art. 30(3)(a): the simplified means do not contradict national law. -/
  nationalLawAllows : Bool
  /-- Art. 30(3)(b): groups of subjects, rather than individuals, are allocated. -/
  groupAllocation : Bool
  /-- Art. 30(3)(c): the trial design. -/
  design : TrialDesign
  /-- Art. 30(3)(d): no interventions other than standard treatment. -/
  onlyStandardTreatment : Bool
  /-- Art. 30(3)(e): the protocol justifies the simplified means. -/
  protocolJustifies : Bool
  deriving DecidableEq, Repr

/-- Art. 30(1), (3): simplified informed consent is available. -/
def ClusterTrial.simplifiedConsent (c : ClusterTrial) : Bool :=
  c.singleMemberState && c.nationalLawAllows && c.groupAllocation && c.design.lowIntervention &&
    c.design.imps.all (fun i => i.placebo || i.perMarketingAuthorisation) &&
    c.onlyStandardTreatment && c.protocolJustifies

/-- Art. 30(3)(c): simplified consent requires a low-intervention trial. -/
theorem cluster_needs_lowIntervention (c : ClusterTrial) (h : c.simplifiedConsent = true) :
    c.design.lowIntervention = true := by
  simp only [ClusterTrial.simplifiedConsent, Bool.and_eq_true] at h
  exact h.1.1.1.2

/-! ## Notifications and reports (Arts. 36 to 54) -/

/-- Arts. 36(1) to (3), 37(1), (2), (3), (5), (6), 38(1), 53(1): 15 days. -/
def noticeDays : Nat := 15
/-- Arts. 42(2)(a), (c), 52(1), 54(2): seven days. -/
def urgentDays : Nat := 7
/-- Art. 41(2): serious adverse events reported by the investigator within 24 hours. -/
def saeHours : Nat := 24
/-- Art. 37(4), fourth subparagraph: clinical study report within 30 days. -/
def studyReportDays : Nat := 30

/-- Art. 42(2): the kinds of suspected unexpected serious adverse reactions. -/
inductive SusarKind where
  /-- Art. 42(2)(a): fatal or life-threatening. -/
  | fatalOrLifeThreatening
  /-- Art. 42(2)(b): other. -/
  | other
  /-- Art. 42(2)(c): initially non-fatal, later fatal or life-threatening (the period runs from
      awareness of that fact). -/
  | reclassified
  deriving DecidableEq, Repr

/-- Art. 42(2): the reporting period in days. -/
def susarDays : SusarKind → Nat
  | .fatalOrLifeThreatening => urgentDays
  | .other => noticeDays
  | .reclassified => urgentDays

/-- Art. 42(2): the last day to report to the database of Art. 40(1). -/
def susarDeadline (hol : List Date) (aware : Date) (k : SusarKind) : Date :=
  periodEndDate hol aware (.days (susarDays k))

/-- Art. 42(2): fatal or life-threatening reactions are never due later than the others. -/
theorem susar_fatal_first (hol : List Date) (aware : Date) :
    susarDeadline hol aware .fatalOrLifeThreatening ≤ susarDeadline hol aware .other := by
  show (periodEndDate hol aware (.days 7)).toDays ≤ (periodEndDate hol aware (.days 15)).toDays
  unfold periodEndDate
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  have hm : nextWorkingDay hol ((Period.days 7).lastDay aware) ≤
      nextWorkingDay hol ((Period.days 15).lastDay aware) :=
    nextWorkingDay_mono hol (show aware.toDays + 7 ≤ aware.toDays + 15 by omega)
  have e1 : (Period.days 7).twoDaysOrMore = true := rfl
  have e2 : (Period.days 15).twoDaysOrMore = true := rfl
  unfold periodEnd
  simp only [e1, e2, ↓reduceIte]
  omega

/-- Arts. 36, 37(1) to (3), (5), (6), 38(1), 53(1): the last day of a 15-day notification. -/
def noticeDeadline (hol : List Date) (event : Date) : Date :=
  periodEndDate hol event (.days noticeDays)

/-- Arts. 52(1) and 54(2): the last day of a seven-day notification. -/
def urgentDeadline (hol : List Date) (event : Date) : Date :=
  periodEndDate hol event (.days urgentDays)

/-- Art. 37(4) as amended by Reg 2026/2648 Art. 183(6), applicable from 24 December 2028:
    six months for trials using a medicinal product in the paediatric population. -/
def paediatricSixMonths (endAll : Date) (paediatric : Bool) : Bool :=
  paediatric && decide (packageApplies ≤ endAll)

/-- Art. 37(4): the last day for the summary of results after the end of the trial in all
    Member States concerned (one year, or six months under the amendment). -/
def resultsDeadline (hol : List Date) (endAll : Date) (paediatric : Bool) : Nat :=
  periodEnd hol endAll (if paediatricSixMonths endAll paediatric then .months 6 else .years 1)

/-- Art. 37(4), fourth subparagraph: the clinical study report within 30 days after the
    marketing authorisation is granted, the procedure completed or the application withdrawn. -/
def studyReportDeadline (hol : List Date) (event : Date) : Date :=
  periodEndDate hol event (.days studyReportDays)

/-- Art. 37(7): the deemed end of a temporarily halted trial not resumed within two years: the
    expiry of the two years or the sponsor's decision not to resume, whichever is earlier. -/
def deemedEnd (halt : Date) (decisionNotToResume : Option Date) : Date :=
  match decisionNotToResume with
  | some d => Date.earlier (halt.addMonths 24) d
  | none => halt.addMonths 24

/-- Art. 37(7): the deemed end is never later than two years after the halt. -/
theorem deemedEnd_le (halt : Date) (d : Option Date) : deemedEnd halt d ≤ halt.addMonths 24 := by
  unfold deemedEnd
  cases d with
  | none => exact Nat.le_refl _
  | some d => exact Date.earlier_le_left _ _

/-! ## Entry into force, repeal and transition (Arts. 96, 98, 99) -/

/-- Art. 99: publication in OJ L 158 of 27 May 2014. -/
def published : Date := ⟨2014, 5, 27⟩

/-- Art. 99, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2014, 6, 16⟩

/-- Art. 99, first paragraph: 16 June 2014. -/
theorem inForce_eq : published.addDays 20 = inForce := by decide

/-- Art. 82(3), Art. 99: the notice (Commission Decision 2021/1240, OJ L 275, 31.7.2021). -/
def noticePublished : Date := ⟨2021, 7, 31⟩

/-- Art. 99, second paragraph: no earlier than 28 May 2016. -/
def earliestApplication : Date := ⟨2016, 5, 28⟩

/-- Art. 99, second paragraph: the date of application for a notice published on `notice`. -/
def applicationFrom (notice : Date) : Date :=
  if notice.addMonths 6 ≤ earliestApplication then earliestApplication else notice.addMonths 6

/-- Art. 99, second paragraph: the Regulation applies from 31 January 2022. -/
theorem applicationFrom_eq : applicationFrom noticePublished = ⟨2022, 1, 31⟩ := by decide

/-- Art. 96(1): Directive 2001/20/EC is repealed from the date of application. -/
def directiveRepealed : Date := applicationFrom noticePublished

/-- Art. 98(2): the alternative dates apply to a notice published before 28 November 2015. -/
def earlyNoticeLimit : Date := ⟨2015, 11, 28⟩

/-- Art. 98(2): the start (included) of the window for requests under Directive 2001/20/EC. -/
def windowStart (notice : Date) : Date :=
  if notice < earlyNoticeLimit then ⟨2016, 5, 28⟩ else notice.addMonths 6

/-- Art. 98(2): the end of the window (excluded). -/
def windowEnd (notice : Date) : Date :=
  if notice < earlyNoticeLimit then ⟨2017, 5, 28⟩ else notice.addMonths 18

/-- Art. 98(2): the first day on which trials started under the window are no longer governed by
    the Directive (42 months after the notice, or 28 May 2019). -/
def windowTrialsEnd (notice : Date) : Date :=
  if notice < earlyNoticeLimit then ⟨2019, 5, 28⟩ else notice.addMonths 42

/-- Art. 98(1): the first day on which trials requested before the date of application are no
    longer governed by the Directive (three years from that date). -/
def legacyTrialsEnd (notice : Date) : Date := (applicationFrom notice).addMonths 36

/-- Art. 98: a request for authorisation of a clinical trial. -/
structure TrialRequest where
  /-- The date of the request. -/
  submitted : Date
  /-- The request was made under Directive 2001/20/EC (Art. 98(1)), or under it in the window
      of Art. 98(2). -/
  underDirective : Bool
  deriving DecidableEq, Repr

/-- Art. 98: the first day from which the Regulation governs a trial still under the Directive
    (`none`: governed by the Regulation from the start). -/
def directiveUntil (notice : Date) (r : TrialRequest) : Option Date :=
  if r.underDirective then
    if r.submitted < applicationFrom notice then some (legacyTrialsEnd notice)
    else if windowStart notice ≤ r.submitted ∧ r.submitted < windowEnd notice then
      some (windowTrialsEnd notice)
    else none
  else none

/-- Arts. 96(1) and 98: the law governing a trial. -/
inductive Law where
  /-- Directive 2001/20/EC. -/
  | directive
  /-- Regulation 536/2014. -/
  | regulation
  deriving DecidableEq, Repr

/-- Arts. 96, 98 and 99: the law governing the trial of request `r` on day `on`. -/
def governingLaw (notice : Date) (r : TrialRequest) (on : Date) : Law :=
  match directiveUntil notice r with
  | some e => if on < e then .directive else .regulation
  | none => .regulation

/-- Art. 98(1) and (2): for the actual notice, both transitional periods end on 31 January 2025. -/
theorem transition_ends_together :
    legacyTrialsEnd noticePublished = ⟨2025, 1, 31⟩ ∧
      windowTrialsEnd noticePublished = ⟨2025, 1, 31⟩ := by decide

/-- Art. 98(2): the window ran from 31 January 2022 up to 31 January 2023 (excluded). -/
theorem window_eq :
    windowStart noticePublished = ⟨2022, 1, 31⟩ ∧ windowEnd noticePublished = ⟨2023, 1, 31⟩ := by
  decide

/-- Helper for Art. 98: every transitional period ends on 31 January 2025. -/
theorem directiveUntil_eq (r : TrialRequest) (e : Date)
    (h : directiveUntil noticePublished r = some e) : e = ⟨2025, 1, 31⟩ := by
  unfold directiveUntil at h
  split at h
  · split at h
    · cases h; exact transition_ends_together.1
    · split at h
      · cases h; exact transition_ends_together.2
      · cases h
  · cases h

/-- Art. 98: from 31 January 2025 every clinical trial is governed by the Regulation. -/
theorem all_under_regulation (r : TrialRequest) (on : Date)
    (h : (⟨2025, 1, 31⟩ : Date) ≤ on) : governingLaw noticePublished r on = .regulation := by
  unfold governingLaw
  cases hd : directiveUntil noticePublished r with
  | none => rfl
  | some e =>
    have he := directiveUntil_eq r e hd
    subst he
    have hn : ¬ on < (⟨2025, 1, 31⟩ : Date) := by
      intro h2
      have a1 : on.toDays < (⟨2025, 1, 31⟩ : Date).toDays := h2
      have a2 : (⟨2025, 1, 31⟩ : Date).toDays ≤ on.toDays := h
      omega
    simp [hn]

/-- Art. 98(1): a trial requested under the Directive in 2021 stays under it on
    30 January 2025. -/
theorem legacy_example :
    governingLaw noticePublished ⟨⟨2021, 6, 1⟩, true⟩ ⟨2025, 1, 30⟩ = .directive := by decide

/-- Art. 98(2), counterexample: a Directive request after the window is not covered by the
    transitional rule. -/
theorem after_window :
    governingLaw noticePublished ⟨⟨2023, 3, 1⟩, true⟩ ⟨2023, 3, 2⟩ = .regulation := by decide

end EuLaw.Health.ClinicalTrials
