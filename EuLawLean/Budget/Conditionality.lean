import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Voting
import EuLawLean.Budget.EPPO

/-!
# Regulation (EU, Euratom) 2020/2092: general regime of conditionality for the protection of the Union budget

## Sources

* Regulation (EU, Euratom) 2020/2092 of the European Parliament and of the Council of
  16 December 2020 on a general regime of conditionality for the protection of the Union
  budget, OJ L 433I, 22.12.2020, p. 1, CELEX 32020R2092, ELI
  <http://data.europa.eu/eli/reg/2020/2092/oj>.
* Version used: consolidated text 02020R2092-20201222 (edition 000.003), retrieved from CELLAR
  on 11 December 2026. CELLAR records no amending act. The edition lists two corrigenda
  (OJ L 373, 21.10.2021, p. 94, and one of 5.12.2023), marked in the text at Art. 5(5) and
  Art. 7(3) respectively; the model follows the corrected text.
* Time limits use Regulation (EEC, Euratom) No 1182/71 (`EuLaw.Time.Reg1182_71`); the
  qualified majority of Art. 6(11) uses Art. 16(4) TEU as modelled in
  `EuLaw.Institutions.Voting`; entry into force uses `EuLaw.Institutions.OfficialJournal`.
* The protection of the financial interests also rests on Regulation 2988/95
  (`EuLaw.Budget.FinancialInterests`), Regulation 883/2013 (`EuLaw.Budget.OLAF`) and the EPPO
  Regulation (`EuLaw.Budget.EPPO`), to which Art. 4(2)(c) and (g) refer. The participation of
  a Member State in the EPPO (`EPPO.MemberState.participates`) is reused for Art. 4(2)(g).

Case law, operative parts and cited paragraphs read on CELLAR on 11 December 2026:

* Judgment of 16 February 2022, Hungary v Parliament and Council, C-156/21:
  the action for annulment of this Regulation is dismissed. Paragraph 147: the
  "sufficiently direct way" condition of Art. 4(1) requires a genuine link between the
  breaches and the effect or serious risk of an effect.
* Judgment of 16 February 2022, Poland v Parliament and Council, C-157/21:
  the action is dismissed; paragraph 165 states the same genuine link requirement.

## Checked figures and rules

* Art. 1: subject matter.
* Art. 2(a): the rule of law and its six listed principles (legality, legal certainty,
  prohibition of arbitrariness of the executive, effective judicial protection by independent
  and impartial courts, separation of powers, non-discrimination and equality before the law).
* Art. 2(b): government entity: a public authority at any level, or a Member State
  organisation within point (42) of Art. 2 of the Financial Regulation.
* Art. 3: three situations that "may be indicative" of breaches.
* Art. 4(1): measures where breaches affect or seriously risk affecting sound financial
  management or the financial interests in a sufficiently direct way; Art. 4(2): the eight
  matters (a) to (h) the breaches must concern.
* Art. 5(1): five measures under direct or indirect management where a government entity is
  the recipient, six under shared management; Art. 5(2): obligations towards final recipients
  persist unless the decision provides otherwise; reports every three months under shared
  management; Art. 5(3): proportionality; Art. 5(4): information from final recipients
  accompanied by proof of a formal complaint.
* Art. 6: written notification on reasonable grounds unless other procedures are more
  effective (6(1)); Member State time limit of at least one and at most three months (6(5));
  indicative one-month assessment (6(6)); one month for observations on the intention
  (6(7)); proposal within one month of the observations or of the deadline of 6(7) (6(9));
  Council decision within one month, extendable by at most two months in exceptional
  circumstances (6(10)); qualified majority (6(11)).
* Art. 7: reassessment on request or on the Commission's initiative, at the latest one year
  after the adoption of measures; three outcomes; one month to answer a notification of the
  Member State, extendable in duly justified circumstances; Art. 7(3): suspended commitments
  of year n not entered beyond year n+2.
* Art. 8: immediate information of the European Parliament.
* Art. 9: report by 12 January 2024.
* Art. 10: entry into force on the twentieth day after publication (11 January 2021);
  application from 1 January 2021.

## Assumptions

* Art. 2(a) and Art. 3: whether a breach exists is an input (the list of principles
  breached); the Art. 3 indications are recorded but have no legal effect of their own.
* Art. 4(1): the effect (actual or serious risk) and the sufficiently direct link are Boolean
  or enumerated inputs; the model checks their conjunction, as read in C-156/21 and C-157/21.
* Art. 5(3): proportionality is the conjunction of four Boolean judgements.
* Art. 6(5): the Commission fixes an end date; it is valid when it lies between one and three
  calendar months after the notification (Art. 3(2)(c) of Regulation 1182/71, without the
  working-day shift, which concerns the end of a period and not a date chosen by the
  Commission).
* Art. 6(9) and 6(10): the periods run from the day of receipt of the observations or of the
  proposal, or from the last day of the 6(7) period; they end under Arts. 3(4) and 3(5) of
  Regulation 1182/71. The model checks compliance; it does not state what follows from a
  missed time limit.
* Art. 6(10): the one-month period extended by two months is read as a single period of
  three months from the receipt of the proposal (the result can differ by a few days from
  one month followed by two months when the month lengths differ).
* Art. 6(9): observations count only if received within the Art. 6(7) period; later
  observations are treated as none (`Procedure.inTime` checks this).
* Art. 6(11): all members of the Council vote, the Member State concerned included (the
  Regulation provides no exclusion); the vote is on a Commission proposal, so Art. 16(4) TEU
  applies.
* Art. 7(2): the duly justified extension has no upper bound in the text; the model then
  reports no fixed deadline.
* Art. 5(2): the reports fall every three calendar months from the adoption, counted with
  `Date.addMonths`.

Arts. 1, 5(4), 5(5), 6(2) to (4), 6(8), 7(1), the last subparagraph of 7(2) and 8 are in the
completion section at the end of the file. Still outside the model: the contents of the
notification beyond its existence.
-/

namespace EuLaw.Budget.Conditionality

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 10: dates -/

/-- Art. 10: publication in OJ L 433I of 22 December 2020. -/
def published : Date := ⟨2020, 12, 22⟩

/-- Art. 10, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 10: entry into force on 11 January 2021. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2021, 1, 11⟩ := by decide

/-- Art. 10, second paragraph: application from 1 January 2021. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Art. 10: the date of application precedes the entry into force. -/
theorem application_before_entryIntoForce : applicationDate < entryIntoForce := by decide

/-- Art. 9: the Commission reports by 12 January 2024. -/
def reportDeadline : Date := ⟨2024, 1, 12⟩

/-! ## Art. 2: definitions -/

/-- Art. 2(a): the principles included in the rule of law. -/
inductive Principle where
  /-- Legality: transparent, accountable, democratic and pluralistic law-making. -/
  | legality
  /-- Legal certainty. -/
  | legalCertainty
  /-- Prohibition of arbitrariness of the executive powers. -/
  | nonArbitrariness
  /-- Effective judicial protection by independent and impartial courts. -/
  | judicialProtection
  /-- Separation of powers. -/
  | separationOfPowers
  /-- Non-discrimination and equality before the law. -/
  | equality
  deriving DecidableEq, Repr

/-- Art. 2(a): the six listed principles. -/
def principles : List Principle :=
  [.legality, .legalCertainty, .nonArbitrariness, .judicialProtection, .separationOfPowers,
   .equality]

/-- Art. 2(a): the list is complete. -/
theorem principles_complete (p : Principle) : p ∈ principles := by
  cases p <;> decide

/-- Art. 2(b): level of a public authority. -/
inductive Level where
  /-- National. -/
  | national
  /-- Regional. -/
  | regional
  /-- Local. -/
  | local
  deriving DecidableEq, Repr

/-- Art. 2(b): a government entity. -/
inductive GovernmentEntity where
  /-- A public authority at any level of government. -/
  | publicAuthority (l : Level)
  /-- A Member State organisation, point (42) of Art. 2 of the Financial Regulation. -/
  | memberStateOrganisation
  deriving DecidableEq, Repr

/-- Art. 5(1)(a): the recipient of Union funds under direct or indirect management. -/
inductive Recipient where
  /-- A government entity within Art. 2(b). -/
  | government (e : GovernmentEntity)
  /-- Any other recipient (a private undertaking, an NGO, an individual). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(1)(a): whether the recipient is a government entity. -/
def Recipient.isGovernment : Recipient → Bool
  | .government _ => true
  | .other => false

/-! ## Art. 3: indications -/

/-- Art. 3: situations that may be indicative of breaches. -/
inductive Indication where
  /-- Art. 3(a): endangering the independence of the judiciary. -/
  | judicialIndependence
  /-- Art. 3(b): failing to prevent, correct or sanction arbitrary or unlawful decisions,
  withholding resources, failing to ensure the absence of conflicts of interest. -/
  | arbitraryDecisions
  /-- Art. 3(c): limiting legal remedies or the investigation, prosecution or sanctioning of
  breaches of law. -/
  | limitedRemedies
  deriving DecidableEq, Repr

/-! ## Art. 4: conditions -/

/-- Art. 4(2): the matters the breaches must concern. -/
inductive Concern where
  /-- Art. 4(2)(a): authorities implementing the budget (procurement, grants). -/
  | implementingAuthorities
  /-- Art. 4(2)(b): financial control, monitoring and audit. -/
  | financialControl
  /-- Art. 4(2)(c): investigation and public prosecution services. -/
  | prosecution
  /-- Art. 4(2)(d): effective judicial review by independent courts. -/
  | judicialReview
  /-- Art. 4(2)(e): prevention and sanctioning of fraud, corruption, other breaches. -/
  | fraudPrevention
  /-- Art. 4(2)(f): recovery of funds unduly paid. -/
  | recovery
  /-- Art. 4(2)(g): cooperation with OLAF and, where it participates, the EPPO. -/
  | cooperationOLAFEPPO
  /-- Art. 4(2)(h): other situations or conduct relevant to the budget. -/
  | otherRelevant
  deriving DecidableEq, Repr

/-- Art. 4(1): the effect on sound financial management or the financial interests. -/
inductive Effect where
  /-- No effect and no serious risk. -/
  | none
  /-- A serious risk of an effect. -/
  | seriousRisk
  /-- An actual effect. -/
  | actual
  deriving DecidableEq, Repr

/-- Art. 4(2)(g): cooperation with the EPPO is relevant only if the Member State concerned
participates in it on the given day (reusing Arts. 2(1) and 120 of Regulation 2017/1939). -/
def eppoCooperationRelevant (ms : EPPO.MemberState) (d : Date) : Bool := ms.participates d

/-- Arts. 2 to 4: the situation in a Member State as established by the Commission. -/
structure Situation where
  /-- Art. 3: indications observed (no legal effect of their own). -/
  indications : List Indication := []
  /-- Art. 2(a): principles of the rule of law breached. -/
  breached : List Principle := []
  /-- Art. 4(2): matters the breaches concern. -/
  concerns : List Concern := []
  /-- Art. 4(1): effect on the budget or the financial interests. -/
  effect : Effect := .none
  /-- Art. 4(1): the effect is sufficiently direct (genuine link, C-156/21 para. 147). -/
  sufficientlyDirect : Bool := false
  deriving Repr

/-- Art. 4(1): there is a breach of the principles of the rule of law. -/
def Situation.breach (s : Situation) : Bool := !s.breached.isEmpty

/-- Art. 4(1): the effect or serious risk exists. -/
def Situation.affects (s : Situation) : Bool := s.effect != .none

/-- Art. 4(1) and (2): the conditions for the adoption of measures. -/
def Situation.conditionsMet (s : Situation) : Bool :=
  s.breach && !s.concerns.isEmpty && s.affects && s.sufficientlyDirect

/-- Art. 4(1): measures require both a breach and a sufficiently direct effect. -/
theorem conditions_require_breach_and_link (s : Situation) (h : s.conditionsMet = true) :
    s.breach = true ∧ s.affects = true ∧ s.sufficientlyDirect = true := by
  simp only [Situation.conditionsMet, Bool.and_eq_true] at h
  exact ⟨h.1.1.1, h.1.2, h.2⟩

/-- Art. 4(2): the breaches must concern at least one of the listed matters. -/
theorem conditions_require_concern (s : Situation) (h : s.conditionsMet = true) :
    s.concerns ≠ [] := by
  simp only [Situation.conditionsMet, Bool.and_eq_true, Bool.not_eq_true',
    List.isEmpty_eq_false_iff] at h
  exact h.1.1.2

/-- Art. 3: indications do not by themselves satisfy Art. 4; the conditions do not depend on
them. -/
theorem indications_irrelevant (s : Situation) (is : List Indication) :
    ({ s with indications := is }).conditionsMet = s.conditionsMet := rfl

/-- Art. 4(1), counterexample: a breach with an actual effect on the budget but no
sufficiently direct link does not allow measures. -/
theorem breach_without_link :
    ∃ s : Situation, s.breach = true ∧ s.effect = .actual ∧ s.conditionsMet = false :=
  ⟨{ breached := [.judicialProtection], concerns := [.judicialReview], effect := .actual },
   rfl, rfl, rfl⟩

/-- Art. 4(1), counterexample: a sufficiently direct risk with no breach of the rule of law
(for instance mere mismanagement) does not allow measures. -/
theorem link_without_breach :
    ∃ s : Situation, s.sufficientlyDirect = true ∧ s.affects = true ∧ s.conditionsMet = false :=
  ⟨{ concerns := [.recovery], effect := .seriousRisk, sufficientlyDirect := true },
   rfl, rfl, rfl⟩

/-- Art. 4(1), non-vacuity: the conditions can be met, and a serious risk suffices. -/
theorem conditions_satisfiable :
    ∃ s : Situation, s.effect = .seriousRisk ∧ s.conditionsMet = true :=
  ⟨{ breached := [.nonArbitrariness], concerns := [.implementingAuthorities],
     effect := .seriousRisk, sufficientlyDirect := true }, rfl, rfl⟩

/-! ## Art. 5: measures -/

/-- Art. 5(1): the mode of implementation of the budget (Art. 62(1) Financial Regulation). -/
inductive Management where
  /-- Direct or indirect management, Art. 62(1)(a) and (c). -/
  | directOrIndirect
  /-- Shared management, Art. 62(1)(b). -/
  | shared
  deriving DecidableEq, Repr

/-- Art. 5(1): the measures. -/
inductive Measure where
  /-- Art. 5(1)(a)(i): suspension of payments or of a legal commitment, or its termination. -/
  | suspendPayments
  /-- Art. 5(1)(a)(ii): prohibition on new legal commitments. -/
  | noNewCommitments
  /-- Art. 5(1)(a)(iii): suspension of instalments or early repayment of guaranteed loans. -/
  | suspendInstalments
  /-- Art. 5(1)(a)(iv): suspension or reduction of the economic advantage of a guarantee. -/
  | reduceAdvantage
  /-- Art. 5(1)(a)(v): prohibition on new guaranteed loan agreements. -/
  | noNewLoans
  /-- Art. 5(1)(b)(i): suspension of the approval of programmes or amendments. -/
  | suspendProgrammeApproval
  /-- Art. 5(1)(b)(ii): suspension of commitments. -/
  | suspendCommitments
  /-- Art. 5(1)(b)(iii): reduction of commitments. -/
  | reduceCommitments
  /-- Art. 5(1)(b)(iv): reduction of pre-financing. -/
  | reducePrefinancing
  /-- Art. 5(1)(b)(v): interruption of payment deadlines. -/
  | interruptDeadlines
  /-- Art. 5(1)(b)(vi): suspension of payments under shared management. -/
  | suspendSharedPayments
  deriving DecidableEq, Repr

/-- Art. 5(1): the management mode to which each measure belongs. -/
def Measure.mode : Measure → Management
  | .suspendPayments | .noNewCommitments | .suspendInstalments | .reduceAdvantage
  | .noNewLoans => .directOrIndirect
  | _ => .shared

/-- Art. 5(1): whether a measure is available for a given implementation and recipient. -/
def Measure.available (m : Measure) (mg : Management) (r : Recipient) : Bool :=
  m.mode == mg && (mg == .shared || r.isGovernment)

/-- Art. 5(1): a measure may be adopted only if the Art. 4 conditions are met and it fits the
implementation mode. -/
def mayAdopt (s : Situation) (m : Measure) (mg : Management) (r : Recipient) : Bool :=
  s.conditionsMet && m.available mg r

/-- Art. 5(1): no measure without the Art. 4 conditions. -/
theorem mayAdopt_requires_conditions (s : Situation) (m : Measure) (mg : Management)
    (r : Recipient) (h : mayAdopt s m mg r = true) : s.conditionsMet = true := by
  simp only [mayAdopt, Bool.and_eq_true] at h; exact h.1

/-- Art. 5(1)(a): under direct or indirect management, only funds received by a government
entity can be targeted. -/
theorem direct_requires_government (m : Measure) (r : Recipient)
    (h : m.available .directOrIndirect r = true) : r.isGovernment = true := by
  revert h; cases m <;> cases r <;> simp [Measure.available, Measure.mode, Recipient.isGovernment]

/-- Art. 5(1): each measure belongs to one management mode only. -/
theorem available_exclusive (m : Measure) (r : Recipient) :
    ¬ (m.available .directOrIndirect r = true ∧ m.available .shared r = true) := by
  cases m <;> cases r <;> simp [Measure.available, Measure.mode]

/-- Art. 5(2): the obligations of government entities and Member States towards final
recipients persist unless the decision adopting the measures provides otherwise. -/
def obligationsPersist (decisionProvidesOtherwise : Bool) : Bool := !decisionProvidesOtherwise

/-- Art. 5(2): by default, beneficiaries keep their claims against the government entity. -/
theorem obligations_persist_by_default : obligationsPersist false = true := rfl

/-- Art. 5(2): the `k`-th quarterly compliance report under shared management (k ≥ 1). -/
def reportDate (adoption : Date) (k : Nat) : Date := adoption.addMonths (3 * k)

/-- Art. 5(3): the proportionality assessment. -/
structure Proportionality where
  /-- Determined in light of the actual or potential impact on the budget. -/
  impactConsidered : Bool
  /-- Nature, duration, gravity and scope of the breaches duly taken into account. -/
  gravityConsidered : Bool
  /-- Targets the Union actions affected, insofar as possible. -/
  targeted : Bool
  /-- Not excessive in relation to that impact. -/
  notExcessive : Bool
  deriving Repr

/-- Art. 5(3): the measures are proportionate. -/
def Proportionality.ok (p : Proportionality) : Bool :=
  p.impactConsidered && p.gravityConsidered && p.targeted && p.notExcessive

/-- Art. 5(4): information from a final recipient is accompanied by proof of a formal
complaint lodged with the relevant national authority. -/
def informationAdmissible (formalComplaintProved : Bool) : Bool := formalComplaintProved

/-! ## Art. 6: procedure -/

/-- Art. 6(1): the Commission sends a written notification when it has reasonable grounds,
unless other procedures would protect the budget more effectively. -/
def notifies (reasonableGrounds otherProcedureMoreEffective : Bool) : Bool :=
  reasonableGrounds && !otherProcedureMoreEffective

/-- Art. 6(5): the time limit set by the Commission lies between one and three months from the
notification. -/
def limitValid (notification limit : Date) : Bool :=
  decide ((Period.months 1).lastDay notification ≤ limit.toDays) &&
  decide (limit.toDays ≤ (Period.months 3).lastDay notification)

/-- Art. 6(6): end of the indicative one-month assessment, running from the receipt of the
information or, failing that, from the expiry of the Art. 6(5) limit. -/
def assessmentEnd (hol : List Date) (limit : Date) (received : Option Date) : Nat :=
  periodEnd hol (received.getD limit) (.months 1)

/-- Art. 6(7): the Member State's observations on the intended proposal within one month. -/
def observationsEnd (hol : List Date) (intention : Date) : Nat :=
  periodEnd hol intention (.months 1)

/-- Art. 6(9): the deadline for the Commission's proposal: one month from receipt of the
observations, or one month from the deadline of Art. 6(7) if none are made. -/
def proposalEnd (hol : List Date) (intention : Date) (observations : Option Date) : Nat :=
  match observations with
  | some o => periodEnd hol o (.months 1)
  | none => periodEnd hol (Date.ofDays (observationsEnd hol intention)) (.months 1)

/-- Art. 6(10): the Council decides within one month of receiving the proposal, or three
months when extended by two months in exceptional circumstances. -/
def councilEnd (hol : List Date) (proposal : Date) (exceptional : Bool) : Nat :=
  periodEnd hol proposal (.months (if exceptional then 3 else 1))

/-- Art. 6(9) and 6(10): the procedure after the notification, as dates. -/
structure Procedure where
  /-- Art. 6(1): the written notification. -/
  notification : Date
  /-- Art. 6(5): the end of the limit set by the Commission. -/
  limit : Date
  /-- Art. 6(7): the letter giving the Member State the opportunity to comment. -/
  intention : Date
  /-- Art. 6(7): the date the observations were received, if any. -/
  observations : Option Date
  /-- Art. 6(9): the proposal to the Council. -/
  proposal : Date
  /-- Art. 6(10): exceptional circumstances extending the Council's period. -/
  exceptional : Bool
  /-- Art. 6(10): the date of the implementing decision. -/
  decision : Date
  deriving Repr

/-- Arts. 6(5), 6(9) and 6(10): the procedure respects its time limits. -/
def Procedure.inTime (hol : List Date) (p : Procedure) : Bool :=
  limitValid p.notification p.limit &&
  (match p.observations with
   | some o => decide (o.toDays ≤ observationsEnd hol p.intention)
   | none => true) &&
  decide (p.proposal.toDays ≤ proposalEnd hol p.intention p.observations) &&
  decide (p.decision.toDays ≤ councilEnd hol p.proposal p.exceptional)

/-- Art. 6(11): the Council decides by qualified majority (Art. 16(4) TEU, on a proposal from
the Commission, all members voting). -/
def councilAdopts (b : Institutions.Ballot) : Prop := Institutions.Adopted .qmv true b

instance (b : Institutions.Ballot) : Decidable (councilAdopts b) :=
  inferInstanceAs (Decidable (Institutions.Adopted _ _ _))

/-! ### Deadlines in order -/

/-- Helper for Arts. 6 and 7: adding more months gives a later or equal calendar key. -/
theorem addMonths_key_le_of_le (d : Date) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).key ≤ (d.addMonths n).key := by
  simp only [Date.addMonths, Date.key]
  by_cases hmn : m = n
  · subst hmn; exact Nat.le_refl _
  · have hi : d.year * 12 + (d.month - 1) + m < d.year * 12 + (d.month - 1) + n := by omega
    generalize d.year * 12 + (d.month - 1) + m = ia at *
    generalize d.year * 12 + (d.month - 1) + n = ib at *
    have h1 := Nat.min_le_right d.day (daysInMonth (ia / 12) (ia % 12 + 1))
    have h2 := daysInMonth_le (ia / 12) (ia % 12 + 1)
    have h3 := Nat.min_le_right d.day (daysInMonth (ib / 12) (ib % 12 + 1))
    omega

/-- Helper for Arts. 6 and 7: a period of more months ends no earlier (Regulation 1182/71). -/
theorem periodEnd_months_mono (hol : List Date) {d : Date} (hd : d.Valid) {m n : Nat}
    (hm : 1 ≤ m) (h : m ≤ n) :
    periodEnd hol d (.months m) ≤ periodEnd hol d (.months n) := by
  have hl : (Period.months m).lastDay d ≤ (Period.months n).lastDay d :=
    Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
      (addMonths_key_le_of_le d h)
  have e1 : (Period.months m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true hm
  have e2 : (Period.months n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true (Nat.le_trans hm h)
  have := nextWorkingDay_mono hol hl
  unfold periodEnd
  rw [e1, e2]
  simp only [ite_true]
  omega

/-- Art. 6(10): the Council's deadline is at most three months after the proposal. -/
theorem councilEnd_le_three_months (hol : List Date) {p : Date} (hp : p.Valid) (e : Bool) :
    councilEnd hol p e ≤ periodEnd hol p (.months 3) := by
  unfold councilEnd
  cases e
  · exact periodEnd_months_mono hol hp (by decide) (by decide)
  · exact Nat.le_refl _

/-- Art. 6(10): the extension never shortens the Council's period. -/
theorem councilEnd_extension_mono (hol : List Date) {p : Date} (hp : p.Valid) :
    councilEnd hol p false ≤ councilEnd hol p true :=
  councilEnd_le_three_months hol hp false

/-- Art. 6(10): the Council's deadline does not precede the proposal. -/
theorem proposal_le_councilEnd (hol : List Date) {p : Date} (hp : p.Valid) (e : Bool) :
    p.toDays ≤ councilEnd hol p e := by
  unfold councilEnd
  have h3 := lastDay_le_periodEnd hol p (.months (if e then 3 else 1))
  have h4 := Date.toDays_le_addMonths hp (if e then 3 else 1)
  simp only [Period.lastDay] at h3
  omega

/-- Arts. 6(7) and 6(9): without observations, the proposal deadline does not precede the end
of the observation period. -/
theorem observationsEnd_le_proposalEnd (hol : List Date) (i : Date) :
    observationsEnd hol i ≤ proposalEnd hol i none := by
  show observationsEnd hol i ≤ periodEnd hol (Date.ofDays (observationsEnd hol i)) (.months 1)
  have h1 := (Date.ofDays_spec (observationsEnd hol i)).2
  have h3 := lastDay_le_periodEnd hol (Date.ofDays (observationsEnd hol i)) (.months 1)
  have h4 := Date.toDays_le_addMonths (Date.ofDays_valid (observationsEnd hol i)) 1
  simp only [Period.lastDay] at h3
  omega

/-- Arts. 6(7) and 6(9): observations received in time never give the Commission a later
deadline than no observations at all. -/
theorem proposalEnd_some_le_none (hol : List Date) (i : Date) {o : Date} (ho : o.Valid)
    (h : o.toDays ≤ observationsEnd hol i) :
    proposalEnd hol i (some o) ≤ proposalEnd hol i none := by
  have hv := Date.ofDays_valid (observationsEnd hol i)
  have he := (Date.ofDays_spec (observationsEnd hol i)).2
  have hle : o ≤ Date.ofDays (observationsEnd hol i) := by
    show o.toDays ≤ (Date.ofDays (observationsEnd hol i)).toDays
    omega
  exact periodEnd_mono ho hv hle hol (.months 1)

/-- Art. 6(7): the observation period ends no earlier than the intention letter. -/
theorem intention_le_observationsEnd (hol : List Date) {i : Date} (hi : i.Valid) :
    i.toDays ≤ observationsEnd hol i := by
  have h3 := lastDay_le_periodEnd hol i (.months 1)
  have h4 := Date.toDays_le_addMonths hi 1
  simp only [Period.lastDay] at h3
  unfold observationsEnd
  omega

/-! ## Art. 7: lifting of measures -/

/-- Art. 7(2): the reassessment at the Commission's initiative takes place at the latest one
year after the adoption of the measures. -/
def reassessmentEnd (hol : List Date) (adoption : Date) : Nat :=
  periodEnd hol adoption (.years 1)

/-- Art. 7(2), fifth subparagraph: after a notification of the Member State, the Commission
acts within one month; a duly justified extension has no fixed limit (`none`). -/
def replyEnd (hol : List Date) (notification : Date) (extended : Bool) : Option Nat :=
  if extended then none else some (periodEnd hol notification (.months 1))

/-- Art. 7(2): the Commission's finding on reassessment. -/
inductive Finding where
  /-- The conditions of Art. 4 are no longer fulfilled. -/
  | conditionsGone
  /-- The situation has been remedied in part. -/
  | remediedInPart
  /-- The situation has not been remedied. -/
  | notRemedied
  deriving DecidableEq, Repr

/-- Art. 7(2): the Commission's action following the reassessment. -/
inductive Outcome where
  /-- A proposal for an implementing decision lifting the measures. -/
  | proposeLifting
  /-- A proposal for an implementing decision adapting the measures. -/
  | proposeAdapting
  /-- A reasoned decision addressed to the Member State, the Council being informed. -/
  | reasonedDecision
  deriving DecidableEq, Repr

/-- Art. 7(2), second to fourth subparagraphs. -/
def outcome : Finding → Outcome
  | .conditionsGone => .proposeLifting
  | .remediedInPart => .proposeAdapting
  | .notRemedied => .reasonedDecision

/-- Art. 7(2): a proposal to lift the measures is made only when the Commission finds that the
Art. 4 conditions are no longer fulfilled. -/
theorem lifting_needs_council (f : Finding) (h : outcome f = .proposeLifting) :
    f = .conditionsGone := by
  cases f <;> simp_all [outcome]

/-- Art. 7(3): suspended commitments of year `n` may be entered in the budget of year `y`
only up to year n+2. -/
def mayReenter (n y : Nat) : Bool := n ≤ y && y ≤ n + 2

/-- Art. 7(3): the re-entry window lasts at most three budget years. -/
theorem mayReenter_bound (n y : Nat) (h : mayReenter n y = true) : y - n ≤ 2 := by
  simp only [mayReenter, Bool.and_eq_true, decide_eq_true_eq] at h; omega

/-- Art. 7(3) applies to the measures of Art. 5(1)(b)(i) and (ii). -/
def reentryApplies : Measure → Bool
  | .suspendProgrammeApproval | .suspendCommitments => true
  | _ => false

/-! ## Completion: Arts. 1, 5(4)-(5), 6(2)-(4), 6(8), 7(1), 7(2) last subparagraph and 8 -/

/-- Art. 1: the Regulation protects the Union budget against breaches of the principles of the
    rule of law in the Member States. -/
def subjectMatter : String :=
  "protection of the Union budget in the case of breaches of the principles of the rule of law"

/-- Art. 5(4): the Commission's website or portal gives guidance to final recipients and tools
    to report breaches, with whistleblower protection (Directive 2019/1937); a report is
    receivable only with proof of a formal national complaint. -/
structure Portal where
  guidance : Bool
  reportingTools : Bool
  reporterProtection : Bool
  deriving DecidableEq, Repr

def Portal.compliant (p : Portal) : Bool := p.guidance && p.reportingTools && p.reporterProtection

def recipientReportReceivable (formalNationalComplaintProved : Bool) : Bool :=
  formalNationalComplaintProved

/-- Art. 5(5): on receivable reports, the Commission does its utmost to ensure payment of the
    amounts due to final recipients (an obligation of means, entered as an input). -/
def utmostEffortsMade (effortsMade : Bool) : Bool := effortsMade

/-- Art. 6(2): after the notification, the European Parliament may (not must) invite the
    Commission to a structured dialogue. -/
def structuredDialogueRequired : Bool := false

/-- Art. 6(3), (4) and (8): sources of the assessment and of the proportionality review. -/
inductive AssessmentSource where
  | unionInstitutions
  | internationalOrganisations
  | recognisedInstitutions
  | additionalInformationRequested
  | recipientGuidance
  deriving DecidableEq, Repr

/-- Art. 6(4): additional information may be requested before or after the notification. -/
def mayRequestInformation (_afterNotification : Bool) : Bool := true

/-- Art. 7(1): the Member State may notify new remedial measures at any time. -/
def mayNotifyRemedies (_measuresInForce : Bool) : Bool := true

/-- Art. 7(2), last subparagraph: Art. 6(3), (4), (5), (6), (9), (10) and (11) apply by analogy
    to lifting. -/
def art6ParagraphsByAnalogy : List Nat := [3, 4, 5, 6, 9, 10, 11]

/-- Art. 8: the Commission immediately informs the European Parliament of measures proposed,
    adopted or lifted under Arts. 5, 6 and 7. -/
inductive MeasureEvent where
  | proposed
  | adopted
  | lifted
  deriving DecidableEq, Repr

def parliamentInformed : MeasureEvent → Bool := fun _ => true

end EuLaw.Budget.Conditionality
