import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EU) No 1024/2013: the Single Supervisory Mechanism (SSM Regulation)

Source: Council Regulation (EU) No 1024/2013 of 15 October 2013 conferring specific tasks on the
European Central Bank concerning policies relating to the prudential supervision of credit
institutions, OJ L 287, 29.10.2013, p. 63, ELI <http://data.europa.eu/eli/reg/2013/1024/oj>,
retrieved from CELLAR (CELEX 32013R1024) on 11 December 2026.

## Version and amendments

CELLAR records no amending act and no pending amending proposal for this Regulation (query on
`resource_legal_amends_resource_legal` and `resource_legal_proposes_to_amend_resource_legal`
on 11 December 2026; the same query returns Regulations 2019/2176 and 2025/2088 for the ESRB
Regulation 1092/2010, so it works). The only consolidated version, 02013R1024-20131103, is the
original text. CELLAR lists six corrigenda, 32013R1024R(01) to R(06), whose expressions are
in Dutch (R(01), R(05)), Greek (R(02)), German (R(03)), Danish (R(04)) and Finnish (R(06), of
18 June 2026); none has an English expression, so the English text is unaffected.
Regulation 2019/2176 amends the ESRB Regulation 1092/2010, not this one.

## Provisions modelled

* Art. 1: scope; the institutions of Art. 2(5) of Directive 2013/36/EU are excluded.
* Art. 2(1): participating Member State (euro or close cooperation).
* Art. 4(1) and (2): the nine tasks conferred exclusively on the ECB for all credit institutions
  established in participating Member States, and the host tasks for branches of institutions
  from non-participating Member States.
* Art. 5(1), (2) and (4): macroprudential notices (ten working days), objections (five working
  days), the ECB may only apply higher buffers.
* Art. 6(4): significance criteria (EUR 30 billion; 20 % of GDP unless below EUR 5 billion;
  domestic relevance confirmed by the ECB; cross-border activity on the ECB's own initiative;
  direct EFSF or ESM assistance; the three most significant institutions of each participating
  Member State), the "particular circumstances" proviso; Art. 6(5)(b) ECB take-over of a less
  significant institution; Art. 6(6) allocation of tasks to national competent authorities.
* Art. 7: close cooperation (conditions, application 14 days after publication, 48-hour
  instructions, 15-day warning, three-year lock-in and lock-out, three-month termination,
  30-day opinion, five plus five working days on disagreement).
* Art. 14: authorisation (NCA draft decision, deemed adopted unless the ECB objects within ten
  working days, extendable once by the same period; objection only on Union law grounds);
  withdrawal and the national resolution objection of Art. 14(5) and (6).
* Art. 15: qualifying holdings (NCA proposal at least ten working days before the end of the
  assessment period; the ECB decides).
* Art. 16: triggers (including the 12-month horizon) and the list of supervisory powers.
* Art. 18: administrative pecuniary penalties (twice the profits gained or losses avoided where
  determinable, or 10 % of total annual turnover, the ultimate parent's consolidated turnover
  for a subsidiary; NCA proceedings otherwise).
* Art. 24: Administrative Board of Review (five members, majority of three, one-month request,
  two-month opinion, ten working days for the Governing Council, no suspensory effect).
* Art. 25(4) and (5): separate Governing Council meetings; mediation panel by simple majority.
* Art. 26: Supervisory Board composition and simple majority with casting vote; the
  non-objection procedure of Art. 26(8) (ten working days, 48 hours in emergencies); chair term;
  steering committee size.
* Art. 32: review dates. Art. 33: transitional dates. Art. 34: entry into force.

Not modelled: Arts. 3, 8 to 13 (cooperation, international relations, investigatory powers),
Art. 17, Arts. 19 to 23 (independence, accountability, breach reporting), Art. 26(7)
(qualified majority for regulations), Arts. 27 to 31 (secrecy, resources, budget, fees, staff)
and the methodology of the ECB framework Regulation 468/2014.

## Case law

C-450/17 P Landeskreditbank Baden-Württemberg v ECB (8 May 2019), read on CELLAR
(CELEX 62017CJ0450): the operative part dismisses the appeal against the General Court
judgment upholding the ECB decision classifying the bank as significant. The grounds hold
that Art. 4(1) confers on the ECB exclusive competence for the listed tasks in relation to all
credit institutions, the national authorities implementing it in a decentralised way under
Art. 6 for less significant institutions (`Task.allocated`).

## Units

Amounts in euro (whole euros); day numbers as in `EuLaw.Time.Calendar`; working days follow
Regulation 1182/71 (this is a Council act) with the ECB's holidays as the list `hol`, counted by
`EuLaw.Institutions.AccessToDocuments.addWorkingDays`.

## Assumptions

* Significance inputs (total assets, GDP) are taken at the highest level of consolidation
  within the participating Member States (Art. 6(4) first subparagraph); the ECB methodology
  (Reg 468/2014) is not modelled and "particular circumstances" is a Boolean input.
* "Particular circumstances" qualify criteria (i) to (iii) of the second subparagraph and the
  three-most-significant rule, not the cross-border rule nor direct EFSF or ESM assistance
  (the text attaches the proviso only to the former; Art. 70(1) of Reg 468/2014, quoted in
  C-450/17 P, refers to the second and fifth subparagraphs).
* The 20 % GDP test is exact: `5 * totalAssets > gdp`.
* Art. 6(6) lists points (b), (d) to (g) and (i) of Art. 4(1) for national competent
  authorities and omits point (h) (financial conglomerates); the model leaves point (h) with
  the ECB, which holds the task exclusively under Art. 4(1).
* Art. 18(1): the two caps are alternatives, so the higher one binds; "such other pecuniary
  penalties as may be provided for in relevant Union law" are not modelled.
* Art. 26(6) "simple majority of its members" is read as more than half of all members; a draw
  is exactly half, decided by the chair's casting vote.
* Art. 26(8): ten working days is the maximum; the ECB procedure may set a shorter period.
* Art. 33(2): the ECB did not postpone 4 November 2014.
* Art. 16: every power of Art. 16(2) is subject to a circumstance of Art. 16(1) (the "at any
  time" of point (m) is read as timing, not as a waiver of Art. 16(1)); point (m) also needs
  members who do not fulfil the requirements.
-/

namespace EuLaw.Banking.SSM

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays addWorkingDays_add le_addWorkingDays
  addWorkingDays_mono addWorkingDays_mono_start)
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Arts. 1 and 2: scope and participating Member States -/

/-- Art. 2(1): a participating Member State has the euro or has established a close cooperation
    under Art. 7. -/
def participating (euro closeCooperation : Bool) : Bool := euro || closeCooperation

/-- Art. 1 second subparagraph: the institutions referred to in Art. 2(5) of Directive
    2013/36/EU are excluded from the ECB's tasks; Art. 4(1) covers credit institutions
    established in participating Member States and Art. 4(2) branches of credit institutions
    from non-participating Member States. -/
def inScope (establishedInParticipating branchFromNonParticipating crdExcluded : Bool) : Bool :=
  (establishedInParticipating || branchFromNonParticipating) && !crdExcluded

/-! ## Art. 4: tasks -/

/-- Art. 4(1): the tasks conferred exclusively on the ECB, points (a) to (i). -/
inductive Task where
  /-- Art. 4(1)(a): authorisation and withdrawal of authorisation (Art. 14). -/
  | authorisation
  /-- Art. 4(1)(b): home tasks for branches and services in non-participating Member States. -/
  | passportOut
  /-- Art. 4(1)(c): acquisitions and disposals of qualifying holdings (Art. 15). -/
  | qualifyingHoldings
  /-- Art. 4(1)(d): own funds, securitisation, large exposures, liquidity, leverage, reporting. -/
  | prudentialRequirements
  /-- Art. 4(1)(e): governance, fit and proper, risk management, remuneration, ICAAP. -/
  | governance
  /-- Art. 4(1)(f): supervisory review, stress tests, additional requirements. -/
  | supervisoryReview
  /-- Art. 4(1)(g): supervision on a consolidated basis. -/
  | consolidated
  /-- Art. 4(1)(h): supplementary supervision of financial conglomerates. -/
  | conglomerate
  /-- Art. 4(1)(i): recovery plans, early intervention, structural changes. -/
  | recovery
  deriving DecidableEq, Repr

/-- Art. 4(1): the nine tasks. -/
def Task.all : List Task :=
  [.authorisation, .passportOut, .qualifyingHoldings, .prudentialRequirements, .governance,
   .supervisoryReview, .consolidated, .conglomerate, .recovery]

/-- Art. 6(4) first subparagraph: points (a) and (c) of Art. 4(1) are outside the split between
    significant and less significant institutions; the ECB decides them for all institutions
    under the common procedures of Arts. 14 and 15. -/
def Task.commonProcedure : Task → Bool
  | .authorisation | .qualifyingHoldings => true
  | _ => false

/-- Art. 6(6) first subparagraph: points (b), (d) to (g) and (i) of Art. 4(1) are carried out by
    national competent authorities for less significant institutions. -/
def Task.ncaForLessSignificant : Task → Bool
  | .passportOut | .prudentialRequirements | .governance | .supervisoryReview | .consolidated
  | .recovery => true
  | _ => false

/-! ## Art. 6(4): significance -/

/-- Art. 6(4) second subparagraph point (i): EUR 30 billion. -/
def assetThreshold : Nat := 30000000000

/-- Art. 6(4) second subparagraph point (ii): EUR 5 billion floor of the GDP criterion. -/
def gdpCriterionFloor : Nat := 5000000000

/-- Art. 6(4): the facts relevant to significance of a credit institution, financial holding
    company or mixed financial holding company. -/
structure Entity where
  /-- Total assets at the highest level of consolidation, euro (Art. 6(4) first subparagraph). -/
  totalAssets : Nat
  /-- GDP of the participating Member State of establishment, euro (point (ii)). -/
  gdp : Nat
  /-- Point (iii): the NCA notified that it considers the institution of significant relevance
      for the domestic economy. -/
  ncaNotified : Bool
  /-- Point (iii): the ECB confirmed that significance after a comprehensive assessment. -/
  ecbConfirmed : Bool
  /-- Third subparagraph: banking subsidiaries in more than one participating Member State. -/
  subsidiariesInSeveralStates : Bool
  /-- Third subparagraph: cross-border assets or liabilities are a significant part of the total
      (under the methodology). -/
  significantCrossBorderShare : Bool
  /-- Third subparagraph: the ECB decides on its own initiative to consider it significant. -/
  ecbOwnInitiative : Bool
  /-- Fourth subparagraph: public financial assistance requested or received directly from the
      EFSF or the ESM. -/
  directAssistance : Bool
  /-- Fifth subparagraph: rank by significance among the credit institutions of its participating
      Member State (1 = most significant; 0 = not ranked). -/
  rankInState : Nat
  /-- Second and fifth subparagraphs: particular circumstances specified in the methodology. -/
  particularCircumstances : Bool
  deriving DecidableEq, Repr

/-- Art. 6(4) second subparagraph point (i): total assets exceed EUR 30 billion. -/
def sizeCriterion (e : Entity) : Bool := decide (assetThreshold < e.totalAssets)

/-- Art. 6(4) second subparagraph point (ii): total assets over GDP exceed 20 %, unless total
    assets are below EUR 5 billion. -/
def gdpCriterion (e : Entity) : Bool :=
  decide (e.gdp < 5 * e.totalAssets) && !decide (e.totalAssets < gdpCriterionFloor)

/-- Art. 6(4) second subparagraph point (iii): domestic relevance notified and confirmed. -/
def domesticRelevance (e : Entity) : Bool := e.ncaNotified && e.ecbConfirmed

/-- Art. 6(4) second subparagraph: any of points (i) to (iii). -/
def listedCriteria (e : Entity) : Bool := sizeCriterion e || gdpCriterion e || domesticRelevance e

/-- Art. 6(4) third subparagraph: significance on the ECB's own initiative for cross-border
    groups. -/
def crossBorderCriterion (e : Entity) : Bool :=
  e.subsidiariesInSeveralStates && e.significantCrossBorderShare && e.ecbOwnInitiative

/-- Art. 6(4) fifth subparagraph: one of the three most significant credit institutions of its
    participating Member State. -/
def topThree (e : Entity) : Bool := decide (1 ≤ e.rankInState ∧ e.rankInState ≤ 3)

/-- Art. 6(4): not less significant. Direct EFSF or ESM assistance (fourth subparagraph) and the
    cross-border rule (third subparagraph) are not subject to the particular-circumstances
    proviso; points (i) to (iii) and the three-most-significant rule are. -/
def significant (e : Entity) : Bool :=
  e.directAssistance || crossBorderCriterion e ||
    (!e.particularCircumstances && (listedCriteria e || topThree e))

/-- Art. 6(4) first subparagraph: less significant institutions. -/
def lessSignificant (e : Entity) : Bool := !significant e

/-- Art. 6(4) second subparagraph point (i): above EUR 30 billion an institution is significant,
    absent particular circumstances. -/
theorem significant_of_large (e : Entity) (h : assetThreshold < e.totalAssets)
    (hp : e.particularCircumstances = false) : significant e = true := by
  simp [significant, listedCriteria, sizeCriterion, h, hp]

/-- Art. 6(4) second subparagraph point (ii): below EUR 5 billion the GDP criterion never
    applies, whatever the GDP. -/
theorem gdpCriterion_small (e : Entity) (h : e.totalAssets < gdpCriterionFloor) :
    gdpCriterion e = false := by
  simp [gdpCriterion, h]

/-- Art. 6(4) fourth subparagraph: direct EFSF or ESM assistance always makes an institution
    significant, particular circumstances notwithstanding. -/
theorem significant_of_assistance (e : Entity) (h : e.directAssistance = true) :
    significant e = true := by
  simp [significant, h]

/-- Helper for Art. 6(4)(i): the size criterion is monotone in total assets. -/
theorem sizeCriterion_mono {e : Entity} {a : Nat} (h : e.totalAssets ≤ a)
    (hs : sizeCriterion e = true) : sizeCriterion { e with totalAssets := a } = true := by
  simp only [sizeCriterion, decide_eq_true_eq] at hs ⊢
  omega

/-- Helper for Art. 6(4)(ii): the GDP criterion is monotone in total assets. -/
theorem gdpCriterion_mono {e : Entity} {a : Nat} (h : e.totalAssets ≤ a)
    (hs : gdpCriterion e = true) : gdpCriterion { e with totalAssets := a } = true := by
  simp only [gdpCriterion, Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq,
    decide_eq_false_iff_not, Nat.not_lt] at hs ⊢
  omega

/-- Helper for Art. 6(4) second subparagraph: points (i) to (iii) are monotone in total
    assets. -/
theorem listedCriteria_mono {e : Entity} {a : Nat} (h : e.totalAssets ≤ a)
    (hs : listedCriteria e = true) : listedCriteria { e with totalAssets := a } = true := by
  simp only [listedCriteria, Bool.or_eq_true] at hs ⊢
  rcases hs with (h1 | h2) | h3
  · exact Or.inl (Or.inl (sizeCriterion_mono h h1))
  · exact Or.inl (Or.inr (gdpCriterion_mono h h2))
  · exact Or.inr h3

/-- Art. 6(4): growing total assets never turns a significant institution into a less
    significant one, all else equal. -/
theorem significant_mono_assets {e : Entity} {a : Nat} (h : e.totalAssets ≤ a)
    (hs : significant e = true) : significant { e with totalAssets := a } = true := by
  simp only [significant, Bool.or_eq_true, Bool.and_eq_true] at hs ⊢
  rcases hs with hAC | ⟨hp, hL | hT⟩
  · exact Or.inl hAC
  · exact Or.inr ⟨hp, Or.inl (listedCriteria_mono h hL)⟩
  · exact Or.inr ⟨hp, Or.inr hT⟩

/-- Art. 6(4) fifth subparagraph, counterexample to "small means less significant": an
    institution below EUR 5 billion meeting neither the size nor the GDP criterion is significant
    as one of the three most significant in its Member State. -/
theorem small_but_significant : ∃ e : Entity, e.totalAssets < gdpCriterionFloor ∧
    sizeCriterion e = false ∧ gdpCriterion e = false ∧ significant e = true :=
  ⟨{ totalAssets := 2000000000, gdp := 4000000000, ncaNotified := false, ecbConfirmed := false,
     subsidiariesInSeveralStates := false, significantCrossBorderShare := false,
     ecbOwnInitiative := false, directAssistance := false, rankInState := 2,
     particularCircumstances := false }, by decide⟩

/-- Art. 6(4) second subparagraph, counterexample: above EUR 30 billion an institution is less
    significant where particular circumstances justify it. -/
theorem large_but_less_significant : ∃ e : Entity, assetThreshold < e.totalAssets ∧
    significant e = false :=
  ⟨{ totalAssets := 45000000000, gdp := 400000000000, ncaNotified := false,
     ecbConfirmed := false, subsidiariesInSeveralStates := false,
     significantCrossBorderShare := false, ecbOwnInitiative := false, directAssistance := false,
     rankInState := 4, particularCircumstances := true }, by decide⟩

/-- Art. 6(4) second subparagraph point (i): the hypotheses of `significant_of_large` can be met
    (non-vacuity witness). -/
theorem significant_of_large_witness : ∃ e : Entity, assetThreshold < e.totalAssets ∧
    e.particularCircumstances = false ∧ significant e = true :=
  ⟨{ totalAssets := 45000000000, gdp := 400000000000, ncaNotified := false,
     ecbConfirmed := false, subsidiariesInSeveralStates := false,
     significantCrossBorderShare := false, ecbOwnInitiative := false, directAssistance := false,
     rankInState := 4, particularCircumstances := false }, by decide⟩

/-! ## Arts. 6(5) and 6(6): who supervises -/

/-- Art. 6: the two layers of the SSM. -/
inductive Authority where
  /-- The European Central Bank. -/
  | ecb
  /-- The national competent authority. -/
  | nca
  deriving DecidableEq, Repr

/-- Art. 6(4) and 6(5)(b): the ECB supervises significant institutions directly, and less
    significant ones for which it decided to exercise all the relevant powers itself (take-over);
    the take-over does not change significance. -/
def directlySupervisedByECB (e : Entity) (takeover : Bool) : Bool := significant e || takeover

/-- Arts. 4(1), 6(4) and 6(6): the authority that carries out a task and adopts the supervisory
    decisions for an institution (C-450/17 P: the ECB is exclusively competent for all credit
    institutions, the NCAs implement within the SSM for less significant ones). -/
def Task.allocated (t : Task) (e : Entity) (takeover : Bool) : Authority :=
  if t.commonProcedure || directlySupervisedByECB e takeover || !t.ncaForLessSignificant then .ecb
  else .nca

/-- Arts. 6(4) and 14: authorisation is always decided by the ECB, even for a less significant
    institution. -/
theorem authorisation_ecb (e : Entity) (b : Bool) : Task.authorisation.allocated e b = .ecb := by
  simp [Task.allocated, Task.commonProcedure]

/-- Arts. 6(4) and 15: qualifying holdings are always decided by the ECB. -/
theorem qualifyingHoldings_ecb (e : Entity) (b : Bool) :
    Task.qualifyingHoldings.allocated e b = .ecb := by
  simp [Task.allocated, Task.commonProcedure]

/-- Art. 6(4): every task for a significant institution is the ECB's. -/
theorem significant_all_ecb (e : Entity) (h : significant e = true) (t : Task) (b : Bool) :
    t.allocated e b = .ecb := by
  simp [Task.allocated, directlySupervisedByECB, h]

/-- Art. 6(5)(b): after a take-over every task is the ECB's. -/
theorem takeover_all_ecb (e : Entity) (t : Task) : t.allocated e true = .ecb := by
  simp [Task.allocated, directlySupervisedByECB]

/-- Art. 6(6): an NCA carries out a task only for a less significant institution not taken
    over, and never for points (a), (c) and (h) of Art. 4(1). -/
theorem nca_only_less_significant (t : Task) (e : Entity) (b : Bool) (h : t.allocated e b = .nca) :
    lessSignificant e = true ∧ b = false ∧ t.commonProcedure = false ∧ t ≠ .conglomerate := by
  cases t <;> cases hs : significant e <;> cases b <;>
    simp_all [Task.allocated, directlySupervisedByECB, lessSignificant, Task.commonProcedure,
      Task.ncaForLessSignificant]

/-! ## Art. 5: macroprudential tasks -/

/-- Art. 5(1) and 5(4): a decision may be taken at the earliest ten working days after notice to
    the ECB (or by the ECB to the national authorities). -/
def macroDecisionEarliest (hol : List Date) (notice : Nat) : Nat := addWorkingDays hol notice 10

/-- Art. 5(1) and 5(4): an objection states its reasons within five working days. -/
def macroObjectionDeadline (hol : List Date) (notice : Nat) : Nat := addWorkingDays hol notice 5

/-- Art. 5(1) and 5(4): the objection period ends at least five days before the decision may be
    taken. -/
theorem macroObjection_before_decision (hol : List Date) (notice : Nat) :
    macroObjectionDeadline hol notice + 5 ≤ macroDecisionEarliest hol notice := by
  have h := addWorkingDays_add hol notice 5 5
  have h2 := le_addWorkingDays hol (addWorkingDays hol notice 5) 5
  simp only [macroObjectionDeadline, macroDecisionEarliest]
  rw [show (10 : Nat) = 5 + 5 from rfl, h]
  exact h2

/-- Art. 5(2): the ECB may only apply higher buffer requirements (in basis points) than the
    national authorities. -/
def ecbBufferAllowed (nationalBp proposedBp : Nat) : Bool := decide (nationalBp < proposedBp)

/-- Art. 5(2): the ECB can never lower a national buffer. -/
theorem ecbBuffer_never_lower (n p : Nat) (h : ecbBufferAllowed n p = true) : n < p := by
  simpa [ecbBufferAllowed] using h

/-! ## Art. 7: close cooperation -/

/-- Art. 7(2): the request of a Member State whose currency is not the euro. -/
structure CloseCooperationRequest where
  /-- Art. 7(2)(a): notification to the other Member States, the Commission, the ECB and EBA. -/
  notified : Bool
  /-- Art. 7(2)(b) first indent: undertaking to abide by ECB guidelines and requests. -/
  undertakesToAbide : Bool
  /-- Art. 7(2)(b) second indent: undertaking to provide information. -/
  undertakesToInform : Bool
  /-- Art. 7(2)(c): national legislation obliging the NCA to adopt measures requested. -/
  nationalLegislation : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2): the conditions for establishing close cooperation. -/
def CloseCooperationRequest.conditionsMet (r : CloseCooperationRequest) : Bool :=
  r.notified && r.undertakesToAbide && r.undertakesToInform && r.nationalLegislation

/-- Art. 7(3): the decision applies 14 days after its publication. -/
def closeCooperationApplies (publication : Date) : Date := publication.addDays 14

/-- Art. 7(4): the timeframe of an instruction is at least 48 hours unless earlier adoption is
    indispensable to prevent irreparable damage. -/
def instructionTimeframeValid (hours : Nat) (irreparableDamage : Bool) : Bool :=
  irreparableDamage || decide (48 ≤ hours)

/-- Art. 7(5): the ECB may suspend or terminate after the 15 days following notification of a
    warning without decisive corrective action (Reg 1182/71). -/
def mayTerminateAfterWarning (hol : List Date) (warning : Date) (day : Nat) : Bool :=
  decide (periodEnd hol warning (.days 15) < day)

/-- Art. 7(6) and 7(9): a three-year period from the publication of an ECB decision must have
    lapsed (termination request, or new close cooperation after termination). -/
def threeYearsLapsed (hol : List Date) (publication : Date) (day : Nat) : Bool :=
  decide (periodEnd hol publication (.years 3) < day)

/-- Art. 7(6): the termination decision applies within a maximum of three months of the
    request. -/
def terminationDateValid (hol : List Date) (request : Date) (applies : Nat) : Bool :=
  decide (request.toDays ≤ applies ∧ applies ≤ periodEnd hol request (.months 3))

/-- Art. 7(7): the Governing Council gives its opinion within 30 days. -/
def gcOpinionDeadline (hol : List Date) (disagreement : Date) : Nat :=
  periodEnd hol disagreement (.days 30)

/-- Art. 7(8): reasoned disagreement within five working days of receiving the draft decision. -/
def disagreementDeadline (hol : List Date) (received : Nat) : Nat := addWorkingDays hol received 5

/-- Art. 7(8): the Governing Council decides within five working days of the disagreement. -/
def gcDecisionDeadline (hol : List Date) (disagreement : Nat) : Nat :=
  addWorkingDays hol disagreement 5

/-- Art. 7(8): a timely disagreement is decided at the latest ten working days after receipt of
    the draft decision. -/
theorem art7_8_within_ten (hol : List Date) (received d : Nat)
    (h : d ≤ disagreementDeadline hol received) :
    gcDecisionDeadline hol d ≤ addWorkingDays hol received 10 := by
  have := addWorkingDays_mono_start hol h 5
  simp only [gcDecisionDeadline, disagreementDeadline] at *
  rw [show (10 : Nat) = 5 + 5 from rfl, addWorkingDays_add]
  exact this

/-! ## Art. 14: authorisation -/

/-- Art. 14(3): ten working days, extendable once for the same period. -/
def objectionPeriod (extended : Bool) : Nat := if extended then 20 else 10

/-- Art. 14: an application for authorisation. -/
structure AuthorisationCase where
  /-- Art. 14(2): the conditions of the relevant national law are met. -/
  nationalConditionsMet : Bool
  /-- Art. 14(3): the conditions of relevant Union law are met. -/
  unionConditionsMet : Bool
  /-- Art. 14(2): day the draft decision is notified to the ECB. -/
  draftNotified : Nat
  /-- Art. 14(3): the period is extended in a duly justified case. -/
  extended : Bool
  /-- Art. 14(3): day of the ECB's objection, if any. -/
  objection : Option Nat
  deriving DecidableEq, Repr

/-- Art. 14(3): the last day for the ECB's objection. -/
def AuthorisationCase.deadline (hol : List Date) (c : AuthorisationCase) : Nat :=
  addWorkingDays hol c.draftNotified (objectionPeriod c.extended)

/-- Art. 14: outcome of an application. -/
inductive AuthorisationOutcome where
  /-- Art. 14(2) last sentence: the NCA rejects. -/
  | rejectedByNca
  /-- Art. 14(3): the ECB objects in time. -/
  | objectedByEcb
  /-- Art. 14(3): the draft is deemed adopted by the ECB. -/
  | granted
  deriving DecidableEq, Repr

/-- Arts. 14(2) and 14(3): outcome of an application. -/
def AuthorisationCase.outcome (hol : List Date) (c : AuthorisationCase) : AuthorisationOutcome :=
  if !c.nationalConditionsMet then .rejectedByNca
  else match c.objection with
    | some d => if d ≤ c.deadline hol then .objectedByEcb else .granted
    | none => .granted

/-- Art. 14(3) second sentence: the ECB objects only where Union law conditions are not met. -/
def AuthorisationCase.objectionLawful (c : AuthorisationCase) : Bool :=
  c.objection.isNone || !c.unionConditionsMet

/-- Art. 14(3): the extended period is ten more working days after the ordinary one. -/
theorem extended_deadline (hol : List Date) (n : Nat) :
    addWorkingDays hol n (objectionPeriod true) =
      addWorkingDays hol (addWorkingDays hol n (objectionPeriod false)) 10 :=
  addWorkingDays_add hol n 10 10

/-- Art. 14(3): extension never shortens the period. -/
theorem deadline_le_extended (hol : List Date) (n : Nat) :
    addWorkingDays hol n (objectionPeriod false) ≤ addWorkingDays hol n (objectionPeriod true) :=
  addWorkingDays_mono hol n (by decide)

/-- Art. 14(3): an application meeting national and Union law conditions, with the ECB acting
    lawfully, is granted. -/
theorem granted_of_conditions (hol : List Date) (c : AuthorisationCase)
    (hn : c.nationalConditionsMet = true) (hu : c.unionConditionsMet = true)
    (hl : c.objectionLawful = true) : c.outcome hol = .granted := by
  cases ho : c.objection with
  | none => simp [AuthorisationCase.outcome, hn, ho]
  | some d => simp [AuthorisationCase.objectionLawful, ho, hu] at hl

/-- Art. 14(3): a late objection does not prevent the deemed adoption. -/
theorem late_objection_granted (hol : List Date) (c : AuthorisationCase) (d : Nat)
    (hn : c.nationalConditionsMet = true) (ho : c.objection = some d) (hlate : c.deadline hol < d) :
    c.outcome hol = .granted := by
  simp [AuthorisationCase.outcome, hn, ho, Nat.not_le.mpr hlate]

/-- Art. 14(5) and (6): a proposed withdrawal of authorisation. -/
structure Withdrawal where
  /-- Art. 14(5): a case set out in relevant Union law. -/
  unionLawGround : Bool
  /-- Art. 14(6): national resolution authorities notified a reasoned objection. -/
  nationalObjection : Bool
  /-- Art. 14(6): the mutually agreed (or extended) period has ended. -/
  agreedPeriodEnded : Bool
  /-- Art. 14(6): reasoned ECB decision that actions to maintain financial stability have not been
      implemented. -/
  actionsNotImplemented : Bool
  deriving DecidableEq, Repr

/-- Art. 14(5) and (6): the ECB may proceed with the withdrawal. -/
def Withdrawal.mayProceed (w : Withdrawal) : Bool :=
  w.unionLawGround && (!w.nationalObjection || w.agreedPeriodEnded || w.actionsNotImplemented)

/-! ## Art. 15: qualifying holdings -/

/-- Art. 15(2): the NCA forwards its proposal at least ten working days before the end of the
    assessment period set by relevant Union law. -/
def qhForwardedInTime (hol : List Date) (forwarded assessmentEnd : Nat) : Bool :=
  decide (addWorkingDays hol forwarded 10 ≤ assessmentEnd)

/-- Art. 15(2): forwarding earlier remains timely. -/
theorem qhForwarded_earlier (hol : List Date) {a b e : Nat} (hab : a ≤ b)
    (h : qhForwardedInTime hol b e = true) : qhForwardedInTime hol a e = true := by
  simp only [qhForwardedInTime, decide_eq_true_eq] at h ⊢
  exact Nat.le_trans (addWorkingDays_mono_start hol hab 10) h

/-! ## Art. 16: supervisory powers -/

/-- Art. 16(1): the circumstances in which the ECB may require early measures. -/
structure Circumstances where
  /-- Art. 16(1)(a): the institution does not meet the requirements. -/
  breach : Bool
  /-- Art. 16(1)(b): months within which the ECB has evidence of a likely breach. -/
  likelyBreachWithin : Option Nat
  /-- Art. 16(1)(c): the supervisory review found that risks are not soundly covered. -/
  reviewDeficiency : Bool
  deriving DecidableEq, Repr

/-- Art. 16(1): a circumstance triggering the powers of Art. 16(2). -/
def Circumstances.triggered (c : Circumstances) : Bool :=
  c.breach || (match c.likelyBreachWithin with | some m => decide (m ≤ 12) | none => false) ||
    c.reviewDeficiency

/-- Art. 16(2): the supervisory powers, points (a) to (m). -/
inductive Power where
  /-- Art. 16(2)(a). -/ | additionalOwnFunds
  /-- Art. 16(2)(b). -/ | reinforceArrangements
  /-- Art. 16(2)(c). -/ | restorationPlan
  /-- Art. 16(2)(d). -/ | provisioningPolicy
  /-- Art. 16(2)(e). -/ | restrictBusiness
  /-- Art. 16(2)(f). -/ | reduceRisk
  /-- Art. 16(2)(g). -/ | limitVariableRemuneration
  /-- Art. 16(2)(h). -/ | retainProfits
  /-- Art. 16(2)(i). -/ | restrictDistributions
  /-- Art. 16(2)(j). -/ | additionalReporting
  /-- Art. 16(2)(k). -/ | liquidityRequirements
  /-- Art. 16(2)(l). -/ | additionalDisclosures
  /-- Art. 16(2)(m). -/ | removeManagement
  deriving DecidableEq, Repr

/-- Art. 16(2): the thirteen powers. -/
def Power.all : List Power :=
  [.additionalOwnFunds, .reinforceArrangements, .restorationPlan, .provisioningPolicy,
   .restrictBusiness, .reduceRisk, .limitVariableRemuneration, .retainProfits,
   .restrictDistributions, .additionalReporting, .liquidityRequirements, .additionalDisclosures,
   .removeManagement]

/-- Art. 16(1) and (2): the ECB may use a power only when a circumstance of Art. 16(1) is
    present; point (m) also requires that the members removed do not fulfil the requirements
    (`unfitMembers`). -/
def Power.mayUse (p : Power) (c : Circumstances) (unfitMembers : Bool) : Bool :=
  c.triggered && (p != .removeManagement || unfitMembers)

/-! ## Art. 18: administrative penalties -/

/-- Art. 18(1) and (2): a breach for which the ECB may impose a pecuniary penalty. -/
structure Breach where
  /-- Art. 18(1): the breach is intentional or negligent. -/
  intentionalOrNegligent : Bool
  /-- Art. 18(1): of a requirement under directly applicable Union law for which pecuniary
      penalties must be available. -/
  directlyApplicable : Bool
  /-- Art. 18(1): profits gained or losses avoided because of the breach, where determinable
      (euro). -/
  profits : Option Nat
  /-- Art. 18(1): total annual turnover of the legal person in the preceding business year
      (euro). -/
  ownTurnover : Nat
  /-- Art. 18(2): consolidated turnover of the ultimate parent, for a subsidiary (euro). -/
  parentTurnover : Option Nat
  deriving DecidableEq, Repr

/-- Art. 18(2): the relevant turnover. -/
def Breach.turnover (b : Breach) : Nat := b.parentTurnover.getD b.ownTurnover

/-- Art. 18(1) and (5): the ECB fines directly; otherwise it may require the NCA to open
    proceedings. -/
def Breach.ecbMayFine (b : Breach) : Bool := b.intentionalOrNegligent && b.directlyApplicable

/-- Art. 18(1): a penalty within either cap: twice the profits gained or losses avoided where
    determinable (an undeterminable amount counts as 0), or 10 % of turnover. -/
def Breach.withinCaps (b : Breach) (fine : Nat) : Bool :=
  decide (fine ≤ 2 * b.profits.getD 0) || decide (10 * fine ≤ b.turnover)

/-- Art. 18(1): the higher of the two caps. -/
def Breach.maxFine (b : Breach) : Nat := max (2 * b.profits.getD 0) (b.turnover / 10)

/-- Art. 18(1): an ECB fine never exceeds the higher cap. -/
theorem withinCaps_le_maxFine (b : Breach) (fine : Nat) (h : b.withinCaps fine = true) :
    fine ≤ b.maxFine := by
  simp only [Breach.maxFine, Breach.withinCaps, Bool.or_eq_true, decide_eq_true_eq] at *
  omega

/-- Art. 18(1): the higher cap itself is a lawful amount (non-vacuity). -/
theorem maxFine_withinCaps (b : Breach) : b.withinCaps b.maxFine = true := by
  simp only [Breach.withinCaps, Bool.or_eq_true, decide_eq_true_eq]
  simp only [Breach.maxFine]
  omega

/-- Art. 18(2): for a subsidiary the cap follows the parent's consolidated turnover, so a larger
    group allows a larger fine. -/
theorem maxFine_mono_turnover (b : Breach) (t : Nat) (h : b.turnover ≤ t) :
    b.maxFine ≤ { b with parentTurnover := some t }.maxFine := by
  simp only [Breach.maxFine, Breach.turnover, Option.getD_some] at *
  have : b.parentTurnover.getD b.ownTurnover / 10 ≤ t / 10 := Nat.div_le_div_right h
  omega

/-! ## Art. 24: Administrative Board of Review -/

/-- Art. 24(2): five members. -/
def aborMembers : Nat := 5

/-- Art. 24(3): decisions by a majority of at least three of the five members. -/
def aborDecides (votes : Nat) : Bool := decide (3 ≤ votes)

/-- Art. 24(3): two opposite opinions cannot both obtain the majority. -/
theorem abor_no_two_majorities (yes no : Nat) (h : yes + no ≤ aborMembers) :
    ¬(aborDecides yes = true ∧ aborDecides no = true) := by
  simp only [aborDecides, aborMembers, decide_eq_true_eq] at *
  omega

/-- Art. 24(2): a term of five years, extendable once. -/
def aborMaxTenureYears : Nat := 5 + 5

/-- Art. 24(6): the request is lodged within one month of notification of the decision (or of
    the day it came to the person's knowledge). -/
def reviewRequestDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months 1)

/-- Art. 24(7): the opinion is given no later than two months from receipt of the request. -/
def aborOpinionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 2)

/-- Art. 24(7): the new draft decision is deemed adopted unless the Governing Council objects
    within ten working days. -/
def newDraftObjectionDeadline (hol : List Date) (submitted : Nat) : Nat :=
  addWorkingDays hol submitted 10

/-- Art. 24(5) and (6): a request for review. -/
structure ReviewRequest where
  /-- Art. 24(5): the decision is addressed to the requester. -/
  addressee : Bool
  /-- Art. 24(5): or is of direct and individual concern to the requester. -/
  directAndIndividualConcern : Bool
  /-- Art. 24(5): the request is against a Governing Council decision under Art. 24(7). -/
  againstReviewDecision : Bool
  /-- Art. 24(6): in writing, with a statement of grounds. -/
  writtenWithGrounds : Bool
  /-- Art. 24(6): notification (or knowledge) of the decision. -/
  notified : Date
  /-- Art. 24(6): day the request is lodged at the ECB. -/
  lodged : Nat
  deriving DecidableEq, Repr

/-- Art. 24(5) and (6): admissibility. -/
def ReviewRequest.admissible (hol : List Date) (r : ReviewRequest) : Bool :=
  (r.addressee || r.directAndIndividualConcern) && !r.againstReviewDecision &&
    r.writtenWithGrounds && decide (r.lodged ≤ reviewRequestDeadline hol r.notified)

/-- Art. 24(8): a request has no suspensory effect; only the Governing Council, on a proposal of
    the Administrative Board of Review, may suspend the contested decision. -/
def contestedDecisionSuspended (aborProposes gcSuspends : Bool) : Bool := aborProposes && gcSuspends

/-! ## Art. 25: separation from monetary policy -/

/-- Art. 25(4): a Governing Council meeting and its agenda. -/
structure GCMeeting where
  /-- Monetary policy items. -/
  monetaryItems : Nat
  /-- Supervisory items. -/
  supervisoryItems : Nat
  deriving DecidableEq, Repr

/-- Art. 25(4): strictly separated meetings and agendas. -/
def GCMeeting.separated (m : GCMeeting) : Bool := m.monetaryItems == 0 || m.supervisoryItems == 0

/-- Art. 25(5): the mediation panel (one member per participating Member State) decides by simple
    majority. -/
def mediationPanelDecides (participatingStates yes : Nat) : Bool :=
  decide (participatingStates < 2 * yes)

/-! ## Art. 26: Supervisory Board -/

/-- Art. 26(1): Chair, Vice-Chair, four ECB representatives and one member per participating
    Member State (the authorities of one Member State count as one member). -/
def boardSize (participatingStates : Nat) : Nat := 2 + 4 + participatingStates

/-- Art. 26(6): simple majority of the members, one vote each, the Chair's casting vote in a
    draw. -/
def boardDecides (members yes : Nat) (chairYes : Bool) : Bool :=
  decide (members < 2 * yes) || (decide (2 * yes = members) && chairYes)

/-- Art. 26(6): a majority of the members decides whatever the Chair votes. -/
theorem boardDecides_majority (m y : Nat) (h : m < 2 * y) (c : Bool) :
    boardDecides m y c = true := by
  simp [boardDecides, h]

/-- Art. 26(3): the Chair's term is five years and not renewable. -/
def chairTermYears : Nat := 5

/-- Art. 26(10): the steering committee has no more than ten members, including the Chair, the
    Vice-Chair and one additional ECB representative. -/
def steeringCommitteeValid (size : Nat) : Bool := decide (3 ≤ size ∧ size ≤ 10)

/-- Art. 26(8): a draft decision of the Supervisory Board is deemed adopted unless the Governing
    Council objects within ten working days of its transmission. -/
def deemedAdopted (hol : List Date) (transmitted : Nat) (objection : Option Nat) : Bool :=
  match objection with
  | some d => decide (addWorkingDays hol transmitted 10 < d)
  | none => true

/-- Art. 26(8): in emergency situations the period does not exceed 48 hours (times in hours). -/
def deemedAdoptedEmergency (transmittedHour : Nat) (objectionHour : Option Nat) : Bool :=
  match objectionHour with
  | some h => decide (transmittedHour + 48 < h)
  | none => true

/-- Art. 26(8): without objection a draft decision is always adopted. -/
theorem deemedAdopted_none (hol : List Date) (t : Nat) : deemedAdopted hol t none = true := rfl

/-! ## Arts. 32 to 34: review, transition, entry into force -/

/-- Art. 34: publication in OJ L 287 of 29 October 2013. -/
def publication : Date := ⟨2013, 10, 29⟩

/-- Art. 34: entry into force on the fifth day following publication. -/
def inForce : Date := entryIntoForce publication (some (.nthDayFollowing 5))

/-- Art. 34: the Regulation entered into force on 3 November 2013. -/
theorem inForce_eq : inForce = ⟨2013, 11, 3⟩ := by decide

/-- Art. 33(1): the framework of Art. 6(7) is published by 4 May 2014. -/
def frameworkDeadline : Date := ⟨2014, 5, 4⟩

/-- Art. 33(2): the ECB assumes its tasks on 4 November 2014. -/
def tasksAssumed : Date := ⟨2014, 11, 4⟩

/-- Art. 33(2) and (3): the ECB may adopt supervisory decisions from 4 November 2014, or
    earlier from entry into force where the ESM unanimously requested direct supervision as a
    precondition for direct recapitalisation. -/
def ecbMayAdoptDecisions (d : Date) (esmRequest : Bool) : Bool :=
  decide (tasksAssumed ≤ d) || (esmRequest && decide (inForce ≤ d))

/-- Art. 33(5): institutions authorised on 3 November 2013 are deemed authorised under
    Art. 14. -/
def deemedAuthorised (authorisedOn : Date) : Bool := decide (authorisedOn ≤ inForce)

/-- Art. 33(6): until 31 December 2015 qualified and simple majority voting apply together for
    regulations under Art. 4(3). -/
def dualVoting (d : Date) : Bool := decide (d ≤ (⟨2015, 12, 31⟩ : Date))

/-- Art. 32: the Commission reports by 31 December 2015 and every three years thereafter. -/
def reviewYear (y : Nat) : Bool := decide (2015 ≤ y) && (y - 2015) % 3 == 0

end EuLaw.Banking.SSM
