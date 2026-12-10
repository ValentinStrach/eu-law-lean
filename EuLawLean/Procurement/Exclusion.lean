import EuLawLean.Time.Calendar

/-!
# Directive 2014/24/EU: exclusion grounds and self-cleaning (Art. 57)

Source: consolidated text 02014L0024-20260101 (CELLAR, 10 December 2026); Art. 57 has never
been amended.

* Art. 57(1): mandatory exclusion for a conviction by final judgment for (a) participation in a
  criminal organisation, (b) corruption, (c) fraud against the Union's financial interests,
  (d) terrorist offences, (e) money laundering or terrorist financing, (f) child labour and
  trafficking in human beings; also where the convicted person is a member of the
  administrative, management or supervisory body or has powers of representation, decision or
  control.
* Art. 57(2) first subparagraph: mandatory exclusion for breach of obligations to pay taxes or
  social security contributions established by a final and binding judicial or administrative
  decision; second subparagraph: optional exclusion ("may exclude or may be required by Member
  States to exclude") where the authority can otherwise demonstrate such a breach; third
  subparagraph: paragraph 2 no longer applies once the operator has paid or entered into a
  binding arrangement to pay.
* Art. 57(3): Member States may derogate from mandatory exclusion for overriding reasons of
  public interest, and from paragraph 2 where exclusion would be clearly disproportionate.
* Art. 57(4): optional grounds (a) to (i): breach of environmental, social or labour law
  (Art. 18(2)), insolvency, grave professional misconduct, agreements distorting competition,
  conflict of interest, prior involvement, significant or persistent deficiencies in a prior
  contract, misrepresentation, undue influence. Second subparagraph: for (b) (insolvency), Member
  States may provide that the authority does not exclude an operator able to perform the
  contract.
* Art. 57(5): exclusion at any time during the procedure.
* Art. 57(6): self-cleaning, for the situations of paragraphs 1 and 4 (not paragraph 2): proof of
  compensation, comprehensive clarification with the investigating authorities, and technical,
  organisational and personnel measures; not available during an exclusion period imposed by
  final judgment, in the Member States where the judgment is effective.
* Art. 57(7): where no period is set by final judgment, the exclusion period may not exceed five
  years from the date of the conviction (paragraph 1) and three years from the date of the
  relevant event (paragraph 4).

CJEU case law shaping the rule:
* *Vossloh Laeis*, C-124/17 (EU:C:2018:855): for Art. 57(4)(d) the three-year period runs from
  the date of the decision of the competent authority establishing the conduct, not the date of
  the conduct itself; the operator must cooperate with the contracting authority too for
  self-cleaning. The date of the "relevant event" is therefore an input.
* *Meca*, C-41/18 (EU:C:2019:507): a pending challenge to an early termination does not prevent
  the authority from assessing Art. 57(4)(c) or (g) itself.
* *Delta Antrepriză*, C-267/18 (EU:C:2019:826): Art. 57(4)(g) requires an individual assessment
  of the operator's conduct.
* *Tim*, C-395/18 (EU:C:2020:58): Art. 57(4)(a) may be applied for a subcontractor's breach of
  Art. 18(2), subject to proportionality.
* *Infraestruturas de Portugal*, C-66/22 (EU:C:2023:1016): a national rule may not reduce
  ground (d) to prior decisions of the competition authority only; the contracting authority
  assesses it itself.
Each of those is a fact found by the authority; here they are inputs.

Assumptions:
* Member State choices (making optional grounds mandatory, derogations under Art. 57(3), the
  insolvency continuity rule, the national maximum period) are inputs.
* "Shall not exceed five years from the date of the conviction" is read as: exclusion is
  possible up to and including the day five years later (same date, Regulation 1182/71
  Art. 3(2)(c) style, without the working-day extension, which cannot lengthen a maximum).
* Art. 57(2) has no time limit in Art. 57(7): it lasts until payment.
-/

namespace EuLaw.Procurement.Exclusion

open EuLaw.Time

/-- The grounds of Art. 57. -/
inductive Ground where
  | criminalOrganisation | corruption | fraud | terrorism | moneyLaundering
  | childLabourTrafficking
  /-- Art. 57(2) first subparagraph: established by a final and binding decision. -/
  | taxEstablished
  /-- Art. 57(2) second subparagraph: demonstrated by the authority by other means. -/
  | taxDemonstrated
  /-- Art. 57(4)(a) to (i). -/
  | environmentalSocialLabour | insolvency | graveMisconduct | distortingAgreements
  | conflictOfInterest | priorInvolvement | priorDeficiencies | misrepresentation
  | undueInfluence
  deriving DecidableEq, Repr

/-- The paragraph of Art. 57 a ground belongs to. -/
inductive Paragraph where
  | p1 | p2 | p4
  deriving DecidableEq, Repr

def Ground.paragraph : Ground → Paragraph
  | .criminalOrganisation | .corruption | .fraud | .terrorism | .moneyLaundering
  | .childLabourTrafficking => .p1
  | .taxEstablished | .taxDemonstrated => .p2
  | _ => .p4

/-- Mandatory grounds: Art. 57(1) and Art. 57(2) first subparagraph. -/
def Ground.mandatory : Ground → Bool
  | g => g.paragraph == .p1 || g == .taxEstablished

/-- The facts of a case. -/
structure Case where
  ground : Ground
  /-- Date of the conviction (paragraph 1) or of the relevant event (paragraph 4, read with
      *Vossloh Laeis*). Ignored for paragraph 2. -/
  eventDate : Date
  /-- Date of the assessment (the procedure, Art. 57(5)). -/
  today : Date
  /-- End of an exclusion period set by final judgment, if any. -/
  judgmentPeriodEnd : Option Date := none
  /-- Maximum period set by the Member State (Art. 57(7)), in years; capped at 5 or 3. -/
  nationalMaxYears : Option Nat := none
  /-- Art. 57(2) third subparagraph: taxes paid or binding arrangement. -/
  taxRegularised : Bool := false
  /-- Art. 57(3): a national derogation applies (public interest, or disproportion for
      paragraph 2). -/
  derogation : Bool := false
  /-- Art. 57(6): self-cleaning measures considered sufficient by the authority. -/
  selfCleaning : Bool := false
  /-- The Member State requires exclusion on this optional ground. -/
  nationalMandatory : Bool := false
  /-- Art. 57(4) second subparagraph: insolvent operator able to perform, under national law. -/
  insolvencyContinuity : Bool := false
  deriving Repr

/-- The result for the contracting authority. -/
inductive Outcome where
  /-- Must exclude. -/
  | mustExclude
  /-- May exclude (discretion). -/
  | mayExclude
  /-- May not exclude on that ground. -/
  | noExclusion
  deriving DecidableEq, Repr

/-- Art. 57(7): the cap in years. -/
def capYears : Paragraph → Option Nat
  | .p1 => some 5
  | .p4 => some 3
  | .p2 => none

/-- The applicable maximum period in years: the national period, never above the cap. -/
def maxYears (c : Case) : Option Nat :=
  match capYears c.ground.paragraph with
  | none => none
  | some cap => some (match c.nationalMaxYears with | some n => min n cap | none => cap)

/-- Art. 57(7): the last day on which exclusion is possible, when no period was set by
    judgment. -/
def lastDay (c : Case) : Option Date :=
  match c.judgmentPeriodEnd with
  | some d => some d
  | none => (maxYears c).map (fun y => c.eventDate.addMonths (12 * y))

/-- The exclusion period has expired. -/
def expired (c : Case) : Bool :=
  match lastDay c with
  | some d => decide (d.toDays < c.today.toDays)
  | none => false

/-- Art. 57(6): self-cleaning is available (paragraphs 1 and 4 only), and not during a period
    of exclusion imposed by final judgment. -/
def selfCleaningEffective (c : Case) : Bool :=
  c.selfCleaning && c.ground.paragraph != .p2 &&
  (match c.judgmentPeriodEnd with
   | some d => decide (d.toDays < c.today.toDays)
   | none => true)

/-- Art. 57: what the authority must or may do. -/
def outcome (c : Case) : Outcome :=
  if expired c then .noExclusion
  else if c.ground.paragraph == .p2 && c.taxRegularised then .noExclusion
  else if c.derogation && (c.ground.mandatory || c.ground.paragraph == .p2) then .noExclusion
  else if selfCleaningEffective c then .noExclusion
  else if c.ground.mandatory then .mustExclude
  else if c.ground == .insolvency && c.insolvencyContinuity then .noExclusion
  else if c.nationalMandatory then .mustExclude
  else .mayExclude

/-! ## Theorems -/

/-- Art. 57(7): the maximum period never exceeds five years (paragraph 1) or three years
    (paragraph 4). -/
theorem maxYears_le_cap (c : Case) (y : Nat) (h : maxYears c = some y) :
    (c.ground.paragraph = .p1 → y ≤ 5) ∧ (c.ground.paragraph = .p4 → y ≤ 3) := by
  unfold maxYears at h
  constructor <;> intro hp <;> rw [hp] at h <;> simp [capYears] at h <;>
    cases hn : c.nationalMaxYears <;> simp [hn] at h <;> omega

/-- A mandatory ground within its period, without derogation, payment or self-cleaning, always
    leads to exclusion. -/
theorem mandatory_excludes (c : Case) (hm : c.ground.mandatory = true)
    (he : expired c = false) (hd : c.derogation = false) (hs : c.selfCleaning = false)
    (ht : c.taxRegularised = false) : outcome c = .mustExclude := by
  simp [outcome, he, hd, hs, ht, hm, selfCleaningEffective]

/-- Effective self-cleaning always avoids exclusion (Art. 57(6) "shall not be excluded"). -/
theorem selfCleaning_prevents (c : Case) (h : selfCleaningEffective c = true) :
    outcome c = .noExclusion := by
  simp [outcome, h]

/-- Self-cleaning never works for unpaid taxes (Art. 57(6) refers to paragraphs 1 and 4 only);
    only payment does. -/
theorem selfCleaning_not_tax (c : Case) (h : c.ground.paragraph = .p2) :
    selfCleaningEffective c = false := by
  simp [selfCleaningEffective, h]

/-- Paying the taxes or contributions (or a binding arrangement) always ends Art. 57(2). -/
theorem tax_paid (c : Case) (h : c.ground.paragraph = .p2) (hp : c.taxRegularised = true) :
    outcome c = .noExclusion := by
  unfold outcome
  split <;> simp_all

/-- Self-cleaning is not available during a period of exclusion set by final judgment. -/
theorem selfCleaning_blocked (c : Case) (d : Date) (hj : c.judgmentPeriodEnd = some d)
    (h : c.today.toDays ≤ d.toDays) : selfCleaningEffective c = false := by
  simp [selfCleaningEffective, hj]
  intros; omega

/-- An optional ground never obliges exclusion unless the Member State made it mandatory. -/
theorem optional_not_must (c : Case) (hm : c.ground.mandatory = false)
    (hn : c.nationalMandatory = false) : outcome c ≠ .mustExclude := by
  unfold outcome
  repeat (first | split | simp_all)

/-- Once the period has expired the operator can no longer be excluded on that ground. -/
theorem expired_noExclusion (c : Case) (h : expired c = true) : outcome c = .noExclusion := by
  simp [outcome, h]

/-! ## Tests -/

-- Conviction for corruption of a director on 15 March 2023: mandatory exclusion in a
-- procedure of 10 December 2026 (within five years).
def corruptionCase : Case :=
  { ground := .corruption, eventDate := ⟨2023, 3, 15⟩, today := ⟨2026, 12, 10⟩ }
#guard outcome corruptionCase == .mustExclude
-- Same conviction, procedure on 16 March 2028: the five years have run.
#guard outcome { corruptionCase with today := ⟨2028, 3, 16⟩ } == .noExclusion
#guard outcome { corruptionCase with today := ⟨2028, 3, 15⟩ } == .mustExclude
-- With a national maximum of 3 years (e.g. a Member State choosing a shorter period).
#guard outcome { corruptionCase with nationalMaxYears := some 3 } == .noExclusion
-- Self-cleaning accepted: no exclusion, unless a judgment bars the operator until 2027.
#guard outcome { corruptionCase with selfCleaning := true } == .noExclusion
def barredCase : Case :=
  { corruptionCase with selfCleaning := true, judgmentPeriodEnd := some ⟨2027, 6, 30⟩ }
#guard outcome barredCase == .mustExclude
#guard outcome { barredCase with today := ⟨2027, 7, 1⟩ } == .noExclusion
-- Cartel fined by a competition authority by decision of 1 September 2024 (Vossloh Laeis: the
-- 3 years run from the decision): discretion until 1 September 2027.
def cartelCase : Case :=
  { ground := .distortingAgreements, eventDate := ⟨2024, 9, 1⟩, today := ⟨2026, 12, 10⟩ }
#guard outcome cartelCase == .mayExclude
#guard outcome { cartelCase with today := ⟨2027, 9, 2⟩ } == .noExclusion
#guard outcome { cartelCase with nationalMandatory := true } == .mustExclude
-- Unpaid social contributions established by a final decision: excluded until paid, however
-- old; self-cleaning does not help.
def taxCase : Case :=
  { ground := .taxEstablished, eventDate := ⟨2015, 1, 1⟩, today := ⟨2026, 12, 10⟩,
    selfCleaning := true }
#guard outcome taxCase == .mustExclude
#guard outcome { taxCase with taxRegularised := true } == .noExclusion
-- Insolvent operator under a national continuity rule.
def insolvencyCase : Case :=
  { ground := .insolvency, eventDate := ⟨2026, 6, 1⟩, today := ⟨2026, 12, 10⟩,
    insolvencyContinuity := true }
#guard outcome insolvencyCase == .noExclusion

end EuLaw.Procurement.Exclusion
