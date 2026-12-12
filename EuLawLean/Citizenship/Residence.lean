import EuLawLean.Time.Reg1182_71

/-!
# Directive 2004/38/EC: right of residence, Arts. 6 to 14

Source: consolidated version 02004L0038-20110616,
https://eur-lex.europa.eu/eli/dir/2004/38/2011-06-16/eng (see `FamilyMembers.lean` for the
legal status; these provisions are unchanged since 2004).

* Art. 6: a right of residence for up to three months, without conditions other than a valid
  identity card or passport (a valid passport for third-country family members).
* Art. 7(1): a right of residence for more than three months if the citizen (a) is a worker or
  self-employed person; (b) has sufficient resources and comprehensive sickness insurance cover;
  (c) is enrolled at an accredited establishment for the principal purpose of following a
  course of study, has comprehensive sickness insurance cover and assures the authority by a
  declaration that he has sufficient resources; (d) is a family member of a citizen in (a), (b)
  or (c). Art. 7(2): this extends to third-country family members.
* Art. 7(3): a person who is no longer a worker or self-employed person retains that status
  if (a) temporarily unable to work as the result of an illness or accident; (b) in duly
  recorded involuntary unemployment after having been employed for more than one year, and
  registered as a job-seeker; (c) in duly recorded involuntary unemployment after a fixed-term
  contract of less than a year or after becoming involuntarily unemployed during the first
  twelve months, and registered as a job-seeker: then the status is retained "for no less than
  six months"; (d) embarking on vocational training, which must be related to the previous
  employment unless the person is involuntarily unemployed.
* Art. 8(2) and Art. 9(2): the deadline for registration, or for applying for a residence
  card, may not be less than three months from the date of arrival. Art. 8(4): no fixed amount
  of sufficient resources, and never more than the social assistance threshold.
* Art. 10(1): the residence card is issued no later than six months from the date of the
  application; a certificate of application is issued immediately.
* Art. 11(1): the residence card is valid for five years from issue, or for the envisaged
  period of residence of the citizen if shorter. Art. 11(2): see `Continuity.lean`.
* Art. 13(2)(a): after divorce, annulment or termination of the registered partnership, a
  third-country family member keeps the right of residence if, before the proceedings were
  initiated, the marriage or partnership had lasted at least three years, including one year in
  the host Member State. (b) to (d): custody, difficult circumstances (domestic violence),
  access rights to a minor child in the host State.
* Art. 14(4)(b) and Art. 45 TFEU: a citizen who entered to seek work has a reasonable period
  starting at registration as a jobseeker. During it the host State may seek evidence of the
  job search; only after expiry may it also demand evidence of a genuine chance of employment.

## Case law

* Saint Prix, C-507/12 (19 June 2014): a woman who gives up work because of the physical
  constraints of the late stages of pregnancy and the aftermath of childbirth retains worker
  status if she returns to work or finds another job within a reasonable period. Modelled as
  the cessation reason `illness` (temporary inability), which is how the Court treats it.
* Gusa, C-442/16 (20 December 2017): Art. 7(3)(b) covers a self-employed person who ceased
  activity because of a lack of work for reasons beyond his control, after more than one year.
* Tarola, C-483/17 (11 April 2019): a person who worked for two weeks and became involuntarily
  unemployed retains worker status for at least six months under Art. 7(3)(c).
* Alimanovic, C-67/14 (15 September 2015): after the six months of Art. 7(3)(c), the person
  may be a job-seeker under Art. 14(4)(b), and may be refused social assistance (see
  `EqualTreatment.lean`).
* Antonissen, C-292/89 (26 February 1991): a job-seeker can be required to leave after a
  reasonable period (six months there) unless he provides evidence of continuing to seek work
  with genuine chances. G.M.A., C-710/19 (17 December 2020), paras. 34 to 38, 42 and 46, and
  the operative part: registration starts the period, which may overlap the Art. 6 period.
  Six months from registration appears in principle sufficient; the Court did not set a
  uniform minimum. Source: https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62019CJ0710.
* NA, C-115/15 (30 June 2016): for Art. 13(2)(a) the marriage must have lasted until the
  initiation of the divorce proceedings, and the Union citizen must still reside in the host
  State until then (an input here).

## Assumptions

* "Employed for more than one year" (Art. 7(3)(b)): the last day of employment is on or after
  the date one year after its first day. A contract of exactly one year therefore falls under
  point (c); the text leaves that case open and point (c) is the more cautious reading.
* Art. 7(3)(c): the minimum guarantee is modelled: the status is retained until six months
  after the first day of unemployment (excluded). A Member State may grant longer.
* Art. 10(1): "no later than six months" is computed with Regulation 1182/71 (Art. 3(2)(c) and
  3(4), with the host State's public holidays as a parameter). The Directive was adopted under
  the co-decision procedure; applying 1182/71 to it is the practice of the Court and the
  Commission for Union law periods.
-/

namespace EuLaw.Citizenship.Residence

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Arts. 6 and 7: the right of residence -/

/-- The facts about a Union citizen on a given date (Art. 7(1)). -/
structure Situation where
  /-- Art. 7(1)(a): a worker (genuine and effective work, Levin, C-53/81). -/
  worker : Bool := false
  /-- Art. 7(1)(a): a self-employed person. -/
  selfEmployed : Bool := false
  /-- Art. 7(3): the worker or self-employed status is retained on that date. -/
  retainedStatus : Bool := false
  /-- Art. 7(1)(b): sufficient resources (Art. 8(4)). -/
  sufficientResources : Bool := false
  /-- Art. 7(1)(b), (c): comprehensive sickness insurance cover in the host State. -/
  sicknessInsurance : Bool := false
  /-- Art. 7(1)(c): enrolled at an accredited establishment to follow a course of study. -/
  enrolledStudent : Bool := false
  /-- Art. 7(1)(c): declaration of sufficient resources. -/
  resourcesDeclaration : Bool := false
  /-- Art. 7(1)(d), 7(2): family member of a citizen meeting (a), (b) or (c). -/
  familyOfQualifyingCitizen : Bool := false
  /-- Art. 14(4)(b): assessed facts of continuing to seek employment with a genuine chance
      of being engaged. Used when no dated registration history is supplied. -/
  jobseekerWithChance : Bool := false
  /-- Art. 14(1): has become an unreasonable burden on the social assistance system. -/
  unreasonableBurden : Bool := false
  deriving DecidableEq, Repr

/-- The basis of the right of residence on a given date. -/
inductive Basis where
  /-- Art. 6: the first three months. -/
  | initial
  /-- Art. 7(1)(a) and 7(3): worker, self-employed, or retained status. -/
  | economicallyActive
  /-- Art. 7(1)(b). -/
  | selfSufficient
  /-- Art. 7(1)(c). -/
  | student
  /-- Art. 7(1)(d), 7(2). -/
  | familyMember
  /-- Art. 14(4)(b): a job-seeker (protected against expulsion; residence under Art. 45 TFEU). -/
  | jobseeker
  /-- No right of residence under the Directive (e.g. Dano, C-333/13). -/
  | none
  deriving DecidableEq, Repr

/-- Art. 7(1): the conditions for residence of more than three months, and which applies first
    (in the order of the paragraph). -/
def art7Basis (s : Situation) : Option Basis :=
  if s.worker || s.selfEmployed || s.retainedStatus then some .economicallyActive
  else if s.sufficientResources && s.sicknessInsurance then some .selfSufficient
  else if s.enrolledStudent && s.sicknessInsurance && s.resourcesDeclaration then some .student
  else if s.familyOfQualifyingCitizen then some .familyMember
  else none

/-- Art. 6: the first three months end on this date (excluded). -/
def initialEnd (arrival : Date) : Date := arrival.addMonths 3

/-- Art. 14(4)(b), Art. 45 TFEU and C-710/19 G.M.A.: a Union citizen who entered the host
    State to seek employment and registered there as a jobseeker. `reasonableThrough` is the
    last day of the reasonable period reckoned from this registration, determined
    in the host State's circumstances. Both dates concern the same stay and the end is on or
    after registration. The two findings concern the assessment date, including evidence
    if requested. No particular document or uniform duration is prescribed here. -/
structure RegisteredJobSearch where
  registeredOn : Date
  reasonableThrough : Date
  continuingSearch : Bool
  genuineChance : Bool
  deriving DecidableEq, Repr

/-- Art. 14(4)(b), C-710/19 paras. 37, 46 and operative part: differentiate the evidence
    permitted during the reasonable period from that permitted after it. Before registration
    this dated route is not yet established. -/
def RegisteredJobSearch.protectedOn (r : RegisteredJobSearch) (d : Date) : Bool :=
  decide (r.registeredOn ≤ d) && r.continuingSearch &&
    (decide (d ≤ r.reasonableThrough) || r.genuineChance)

/-- Arts. 6, 7 and 14: the basis of residence on date `d` for a citizen who arrived on
    `arrival`. Art. 7 is checked first; in the first three months, Art. 6 applies unless the
    person has become an unreasonable burden (Art. 14(1)). For a registered jobseeker,
    supply the dated search facts; otherwise the existing combined finding applies. This
    classifies the residence basis; restrictions under Chapter VI are assessed separately. -/
def basis (arrival d : Date) (s : Situation) (search : Option RegisteredJobSearch := none) : Basis :=
  match art7Basis s with
  | some b => b
  | none =>
      if d < initialEnd arrival && !s.unreasonableBurden then .initial
      else if (search.map (fun r => r.protectedOn d)).getD s.jobseekerWithChance then .jobseeker
      else .none

/-! ## Art. 7(3): retention of worker status -/

/-- Why the person stopped working. -/
inductive Cessation where
  /-- Art. 7(3)(a): temporary inability to work (illness, accident; pregnancy, Saint Prix). -/
  | illness
  /-- Art. 7(3)(b), (c): involuntary unemployment. -/
  | unemployment
  /-- Art. 7(3)(d): vocational training. -/
  | training
  /-- Voluntary unemployment or other reasons. -/
  | voluntary
  deriving DecidableEq, Repr

/-- An employment (or self-employment, Gusa) that has ended. -/
structure Employment where
  firstDay : Date
  lastDay : Date
  cessation : Cessation
  /-- Unemployment duly recorded and registered as a job-seeker (points (b), (c)). -/
  registered : Bool := true
  /-- For training: involuntarily unemployed (point (d)). -/
  involuntary : Bool := false
  /-- For training: related to the previous employment (point (d)). -/
  relatedTraining : Bool := false
  deriving DecidableEq, Repr

/-- How long the worker status is retained. -/
inductive Retention where
  /-- For as long as the situation lasts (points (a), (b), (d)). -/
  | indefinite
  /-- Point (c): at least until this date (excluded). -/
  | untilDate (d : Date)
  /-- Not retained. -/
  | lost
  deriving DecidableEq, Repr

/-- Art. 7(3)(b): employed for more than one year. -/
def Employment.moreThanOneYear (e : Employment) : Bool :=
  (e.firstDay.addMonths 12).toDays ≤ e.lastDay.toDays

/-- First day of unemployment. -/
def Employment.endDay (e : Employment) : Date := Date.ofDays (e.lastDay.toDays + 1)

/-- Art. 7(3). -/
def retention (e : Employment) : Retention :=
  match e.cessation with
  | .illness => .indefinite
  | .unemployment =>
      if !e.registered then .lost
      else if e.moreThanOneYear then .indefinite
      else .untilDate (e.endDay.addMonths 6)
  | .training => if e.involuntary || e.relatedTraining then .indefinite else .lost
  | .voluntary => .lost

/-- Art. 7(3): the status is retained on date `d` (as far as the Directive guarantees; for the
    indefinite cases, as long as the facts persist, which is the input). -/
def retainedOn (e : Employment) (d : Date) : Bool :=
  match retention e with
  | .indefinite => true
  | .untilDate u => d < u
  | .lost => false

/-! ## Arts. 8 to 11: documents -/

/-- Arts. 8(2) and 9(2): a national deadline for registration or for applying for a residence
    card is lawful only if it is at least three months from arrival. -/
def registrationDeadlineLawful (arrival deadline : Date) : Bool := initialEnd arrival ≤ deadline

/-- Art. 10(1): the last day for issuing the residence card (Reg. 1182/71, `hol` the public
    holidays of the host State). -/
def residenceCardDeadline (hol : List Date) (application : Date) : Date :=
  periodEndDate hol application (.months 6)

/-- Art. 11(1): the residence card expires on this date (end of validity): five years from
    issue, or the end of the citizen's envisaged residence if earlier. -/
def residenceCardExpiry (issue : Date) (envisagedEnd : Option Date) : Date :=
  let five := issue.addMonths 60
  match envisagedEnd with
  | some e => if e < five then e else five
  | none => five

/-! ## Art. 13(2): divorce -/

/-- Art. 13(2): facts for a third-country spouse or registered partner after divorce,
    annulment or termination. -/
structure Divorce where
  /-- Date of the marriage or registration. -/
  marriage : Date
  /-- Date the couple started residing in the host State (Art. 13(2)(a)). -/
  hostResidenceStart : Date
  /-- Initiation of the proceedings (NA, C-115/15). -/
  proceedings : Date
  custody : Bool := false
  difficultCircumstances : Bool := false
  accessRightInHost : Bool := false
  deriving DecidableEq, Repr

/-- Art. 13(2)(a): at least three years of marriage, including one year in the host State,
    before the proceedings. -/
def Divorce.durationTest (v : Divorce) : Bool :=
  v.marriage.addMonths 36 ≤ v.proceedings && v.hostResidenceStart.addMonths 12 ≤ v.proceedings

/-- Art. 13(2): the right of residence is retained (on a personal basis). -/
def Divorce.retains (v : Divorce) : Bool :=
  v.durationTest || v.custody || v.difficultCircumstances || v.accessRightInHost

/-! ## Theorems -/

/-- Art. 7(1)(a): a worker always has a right of residence beyond three months, on the
    economic basis, whatever the other facts. -/
theorem basis_worker (arrival d : Date) (s : Situation) (h : s.worker = true) :
    basis arrival d s = .economicallyActive := by
  simp [basis, art7Basis, h]

/-- Art. 6: in the first three months, every citizen has a right of residence (unless an
    unreasonable burden): the basis is never `none`. -/
theorem basis_initial_ne_none (arrival d : Date) (s : Situation) (hd : d < initialEnd arrival)
    (hb : s.unreasonableBurden = false) : basis arrival d s ≠ .none := by
  unfold basis
  split
  · rename_i b hb'
    unfold art7Basis at hb'
    repeat' split at hb'
    all_goals (cases hb'; try simp)
  · simp [hd, hb]

/-- Dano, C-333/13: after three months, a citizen who is neither active, nor self-sufficient,
    nor a student, nor a family member, has no modelled residence basis when neither a combined
    jobseeker finding nor a dated job search is supplied. -/
theorem basis_none (arrival d : Date) (s : Situation) (h7 : art7Basis s = none)
    (hd : ¬ d < initialEnd arrival) (hj : s.jobseekerWithChance = false) :
    basis arrival d s = .none := by
  simp [basis, h7, hd, hj]

/-- Art. 14(4)(b), C-710/19: during the reasonable period the registered citizen's search
    suffices, whatever the separate finding on prospects of engagement. -/
theorem protection_during_reasonable_period (r : RegisteredJobSearch) (d : Date)
    (registered : r.registeredOn ≤ d) (within : d ≤ r.reasonableThrough) :
    r.protectedOn d = r.continuingSearch := by
  simp [RegisteredJobSearch.protectedOn, registered, within]

/-- Art. 14(4)(b), C-710/19: after that period a registered jobseeker may be required to
    establish both the continuing search and genuine chances of engagement. -/
theorem protection_after_reasonable_period (r : RegisteredJobSearch) (d : Date)
    (registered : r.registeredOn ≤ d) (expired : ¬ d ≤ r.reasonableThrough) :
    r.protectedOn d = (r.continuingSearch && r.genuineChance) := by
  simp [RegisteredJobSearch.protectedOn, registered, expired]

/-- Arts. 6, 7 and 14(4)(b): once the initial residence period ends, a qualifying dated
    search supplies the residence basis for a citizen with no Art. 7 basis. -/
theorem basis_of_registered_search (arrival d : Date) (s : Situation) (r : RegisteredJobSearch)
    (h7 : art7Basis s = none) (afterInitial : ¬ d < initialEnd arrival) (qualified : r.protectedOn d = true) :
    basis arrival d s (some r) = .jobseeker := by
  simp [basis, h7, afterInitial, qualified]

/-- Art. 7(3): employed for more than one year and registered, the status is retained without
    a time limit. -/
theorem retention_long (e : Employment) (hc : e.cessation = .unemployment)
    (hr : e.registered = true) (hl : e.moreThanOneYear = true) :
    retention e = .indefinite := by
  simp [retention, hc, hr, hl]

/-- Art. 7(3)(c) (Tarola): a short employment ended involuntarily keeps the status for at least
    six months: on every date before the six-month mark. -/
theorem retained_six_months (e : Employment) (hc : e.cessation = .unemployment)
    (hr : e.registered = true) (d : Date) (hd : d < e.endDay.addMonths 6) :
    retainedOn e d = true := by
  unfold retainedOn retention
  simp only [hc, hr, Bool.not_true, Bool.false_eq_true, ite_false]
  cases hl : e.moreThanOneYear <;> simp [hd]

/-- Art. 7(3): retention is monotone in the length of the employment: whenever the status is
    retained on a date for a short employment, it is also retained for a long one with the
    same facts otherwise. -/
theorem retainedOn_mono_length (e e' : Employment) (hc : e.cessation = e'.cessation)
    (hr : e.registered = e'.registered) (hi : e.involuntary = e'.involuntary)
    (ht : e.relatedTraining = e'.relatedTraining) (hl : e'.moreThanOneYear = true)
    (d : Date) (h : retainedOn e d = true) : retainedOn e' d = true := by
  revert h
  unfold retainedOn retention
  rw [← hc, ← hr, ← hi, ← ht, hl]
  cases e.cessation <;> cases e.registered <;> simp <;> split <;> simp

/-- Art. 11(1): the card never runs for more than five years. -/
theorem residenceCardExpiry_le (issue : Date) (e : Option Date) :
    residenceCardExpiry issue e ≤ issue.addMonths 60 := by
  unfold residenceCardExpiry
  cases e with
  | none => exact Nat.le_refl _
  | some e =>
    simp only
    split
    · rename_i h; exact Nat.le_of_lt h
    · exact Nat.le_refl _

/-- Art. 10(1): the issuing deadline is never earlier than six months after the application
    (Reg. 1182/71 can only extend it to a working day). -/
theorem residenceCardDeadline_ge (hol : List Date) (app : Date) :
    (app.addMonths 6).toDays ≤ (residenceCardDeadline hol app).toDays := by
  unfold residenceCardDeadline periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact lastDay_le_periodEnd hol app (.months 6)

end EuLaw.Citizenship.Residence
