import EuLawLean.GDPR.Breach

/-!
# General Food Law, Regulation (EC) No 178/2002

ELI <https://eur-lex.europa.eu/eli/reg/2002/178/2026-01-01/eng>.
Source: consolidated version 02002R0178-20260101 (1 January 2026), retrieved from CELLAR on
10 December 2026 (<http://publications.europa.eu/resource/celex/02002R0178-20260101>). Amending
acts listed there: 1642/2003, 575/2006, 202/2008, 596/2009, 652/2014, 2017/228, 2017/745
(medical devices added to the exclusions of Art. 2), 2019/1243, 2019/1381 (Transparency
Regulation, applicable since 27 March 2021: risk communication, Arts. 8a to 8c, and EFSA
procedure, Arts. 32a to 32e, 38, 39 to 39e), Commission Delegated Regulation 2024/908 (two new
EFSA panels, Art. 28(4)(j) and (k)) and Regulation 2025/2457 (one substance, one assessment
package: EFSA cooperation with ECHA, EMA and EEA, Arts. 23(m), 27(4)(b), 30). A CELLAR SPARQL
query on `resource_legal_amends_resource_legal` returns no later amending act. None of the
amendments since 2002 touches the articles modelled here, except Art. 2(i).

Pending: the food and feed safety simplification omnibus, COM(2025) 1030 of 16 December 2025
(2025/0410(COD)), amends ten acts (among them 852/2004, 853/2004, 1107/2009, 528/2012 and
2017/625) but not Regulation 178/2002.

Modelled:
* Art. 2: the definition of food and its exclusions; Art. 3(2), (3): food business and food
  business operator.
* Art. 7: the precautionary principle as a decision procedure (with Art. 6 risk analysis).
* Art. 14: food safety requirements: unsafe means injurious to health or unfit for human
  consumption (Art. 14(2)); the batch presumption (Art. 14(6)).
* Art. 18: traceability, one step back (Art. 18(2)) and one step forward (Art. 18(3)), and the
  theorem that these local duties give chain-wide traceability.
* Art. 19: withdrawal, consumer information, recall and notification duties of food business
  operators, including overlapping retail duties and cooperation with the authorities.
* Art. 50: the rapid alert system (RASFF), with the notification types and the 48 hour and
  24 hour limits of Commission Implementing Regulation (EU) 2019/1715 (IMSOC), consolidated
  02019R1715-20211201, Arts. 2 and 17 to 20.

Case law that shapes the rules:
* C-636/11 Berger (11 April 2013): food that is unfit for human consumption but not injurious
  to health is still unsafe under Art. 14(2)(b); Art. 10 then lets authorities inform the
  public, naming the food and the operator.
* C-236/01 Monsanto Agricoltura Italia (9 September 2003) and C-333/08 Commission v France
  (28 January 2010): a precautionary measure needs a risk that, while not proven, is
  "adequately substantiated" by the available scientific data; a purely hypothetical approach
  to risk is not enough. C-282/15 Queisser Pharma (19 January 2017): Art. 7 also binds Member
  States, and needs a prior assessment of the available information.
-/

namespace EuLaw.Food.GeneralFoodLaw

/-! ## Art. 2: food -/

/-- Art. 2, third paragraph: products that are not food even if ingested. -/
inductive Exclusion where
  /-- (a) feed. -/
  | feed
  /-- (b) live animals, unless prepared for placing on the market for human consumption. -/
  | liveAnimalNotPrepared
  /-- (c) plants prior to harvesting. -/
  | plantBeforeHarvest
  /-- (d) medicinal products (now Directive 2001/83/EC). -/
  | medicinalProduct
  /-- (e) cosmetics (now Regulation (EC) No 1223/2009). -/
  | cosmetic
  /-- (f) tobacco and tobacco products. -/
  | tobacco
  /-- (g) narcotic or psychotropic substances under the 1961 and 1971 UN Conventions. -/
  | narcotic
  /-- (h) residues and contaminants. -/
  | residueOrContaminant
  /-- (i) medical devices under Regulation (EU) 2017/745 (added by that Regulation). -/
  | medicalDevice
  deriving DecidableEq, Repr

/-- A substance or product, processed or not (processing is irrelevant under Art. 2). -/
structure Substance where
  /-- Intended to be ingested by humans. -/
  intendedForIngestion : Bool
  /-- Reasonably expected to be ingested by humans (objective test). -/
  reasonablyExpected : Bool
  /-- The Art. 2 exclusion that applies, if any. -/
  exclusion : Option Exclusion := none
  /-- Whether the product is processed, partially processed or unprocessed: no effect. -/
  processed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2: a substance is food if it is intended or reasonably expected to be ingested by
    humans and is not excluded. Drink, chewing gum and water incorporated in food are covered
    by the first condition. -/
def isFood (s : Substance) : Bool :=
  (s.intendedForIngestion || s.reasonablyExpected) && s.exclusion.isNone

/-- Art. 2: the degree of processing does not matter. -/
theorem isFood_processed_irrelevant (s : Substance) (b : Bool) :
    isFood { s with processed := b } = isFood s := rfl

/-- Art. 2(a) to (i): an excluded product is never food, whatever the intention. -/
theorem excluded_not_food (s : Substance) (e : Exclusion) (h : s.exclusion = some e) :
    isFood s = false := by
  simp [isFood, h]

/-- Art. 2: the reasonable-expectation limb makes food of a product that nobody intended to be
    eaten (for example a non-food ingredient sold in a form that people are expected to eat). -/
theorem reasonablyExpected_food (s : Substance) (h : s.reasonablyExpected = true)
    (hx : s.exclusion = none) : isFood s = true := by
  simp [isFood, h, hx]

/-! ## Art. 3(2) and (3): food business and food business operator -/

/-- Art. 3(16): the stages of production, processing and distribution. -/
inductive Stage where
  | primaryProduction | import_ | processing | storage | transport | wholesale | retail
  | catering
  deriving DecidableEq, Repr

/-- An undertaking. -/
structure Undertaking where
  /-- The stages of the food chain at which it carries out activities related to food. -/
  stages : List Stage
  /-- Run for profit (irrelevant under Art. 3(2)). -/
  forProfit : Bool := true
  /-- Public body (irrelevant under Art. 3(2)). -/
  isPublic : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(2): a food business is any undertaking, for profit or not, public or private,
    carrying out any activity related to any stage of production, processing and distribution
    of food. Its operator (Art. 3(3)) is the person responsible for food law compliance in it. -/
def isFoodBusiness (u : Undertaking) : Bool := !u.stages.isEmpty

/-- Art. 3(2): neither the profit motive nor public ownership affects the qualification (a
    charity soup kitchen or a school canteen is a food business). -/
theorem foodBusiness_profit_public_irrelevant (u : Undertaking) (p q : Bool) :
    isFoodBusiness { u with forProfit := p, isPublic := q } = isFoodBusiness u := rfl

/-! ## Art. 14: food safety requirements -/

/-- The assessment of one food under Art. 14(3) to (5). -/
structure SafetyAssessment where
  /-- Art. 14(2)(a), (4): injurious to health, having regard to short and long term effects,
      cumulative toxic effects and the sensitivities of the intended category of consumers,
      and (Art. 14(3)(b)) to the information on the label. -/
  injurious : Bool
  /-- Art. 14(2)(b), (5): unacceptable for human consumption according to its intended use
      through contamination, putrefaction, deterioration or decay. -/
  unfit : Bool
  deriving DecidableEq, Repr

/-- Art. 14(2): food is unsafe if it is injurious to health or unfit for human consumption. -/
def SafetyAssessment.unsafe (a : SafetyAssessment) : Bool := a.injurious || a.unfit

/-- Art. 14(1): unsafe food shall not be placed on the market. -/
def mayBePlacedOnMarket (a : SafetyAssessment) : Bool := !a.unsafe

/-- C-636/11 Berger: unfit food (for example spoiled meat) is unsafe even if it is not
    injurious to health. -/
theorem unfit_unsafe (a : SafetyAssessment) (h : a.unfit = true) : a.unsafe = true := by
  simp [SafetyAssessment.unsafe, h]

/-- Art. 14(2): the two limbs are the only grounds: food that is neither is safe. -/
theorem safe_iff (a : SafetyAssessment) :
    mayBePlacedOnMarket a = true ↔ a.injurious = false ∧ a.unfit = false := by
  cases a with
  | mk i u => cases i <;> cases u <;> decide

/-! ### Art. 14(6): the batch presumption -/

/-- The finding on one item of a batch, lot or consignment. -/
inductive Finding where
  /-- Tested and found unsafe. -/
  | foundUnsafe
  /-- Tested and found safe. -/
  | foundSafe
  /-- Not tested. -/
  | untested
  deriving DecidableEq, Repr

/-- Art. 14(6): the outcome of a detailed assessment of the rest of the batch, if any. -/
inductive BatchAssessment where
  /-- No detailed assessment carried out. -/
  | none
  /-- A detailed assessment found no evidence that the rest of the batch is unsafe. -/
  | noEvidence
  /-- A detailed assessment found evidence that the rest is unsafe. -/
  | evidence
  deriving DecidableEq, Repr

/-- A batch, lot or consignment of food of the same class or description. -/
structure Batch where
  findings : List Finding
  assessment : BatchAssessment
  deriving DecidableEq, Repr

/-- Art. 14(6): where unsafe food is part of a batch, all the food in it is presumed unsafe,
    unless a detailed assessment shows no evidence that the rest is unsafe. -/
def Batch.presumedUnsafe (b : Batch) : Bool :=
  b.findings.contains .foundUnsafe && b.assessment != .noEvidence

/-- Art. 14(1) and (6): whether the item with finding `f` of the batch may be placed on the
    market. An item found unsafe never may; the others may unless the batch is presumed
    unsafe. -/
def Batch.itemMayBePlaced (b : Batch) (f : Finding) : Bool :=
  f != .foundUnsafe && !b.presumedUnsafe

/-- Art. 14(6): a batch with one unsafe item is presumed unsafe unless a detailed assessment
    finds no evidence that the rest of the batch is unsafe. -/
theorem one_unsafe_presumes_batch (b : Batch) (h : Finding.foundUnsafe ∈ b.findings)
    (ha : b.assessment ≠ .noEvidence) : b.presumedUnsafe = true := by
  simp only [Batch.presumedUnsafe, Bool.and_eq_true, bne_iff_ne, ne_eq]
  exact ⟨List.elem_eq_true_of_mem h, ha⟩

/-- Art. 14(6): favourable test results on other items do not rebut the presumption by
    themselves: only a detailed assessment does. However many items test safe, the rest of
    the batch is still presumed unsafe. -/
theorem safe_tests_do_not_rebut (n : Nat) :
    ({ findings := .foundUnsafe :: List.replicate n .foundSafe, assessment := .none } : Batch).presumedUnsafe
      = true := by
  simp [Batch.presumedUnsafe]

/-- Art. 14(6): the presumption only arises from an unsafe item: a batch with no unsafe item is
    not presumed unsafe. -/
theorem no_unsafe_no_presumption (b : Batch) (h : Finding.foundUnsafe ∉ b.findings) :
    b.presumedUnsafe = false := by
  simp only [Batch.presumedUnsafe, Bool.and_eq_false_iff]
  left
  cases hc : b.findings.contains .foundUnsafe
  · rfl
  · exact absurd (List.mem_of_elem_eq_true hc) h

/-- Art. 14(1), (6): the item found unsafe can never be placed on the market, even after a
    favourable detailed assessment of the rest of the batch. -/
theorem unsafe_item_never_placed (b : Batch) : b.itemMayBePlaced .foundUnsafe = false := rfl

/-- Art. 14(6): after a detailed assessment finding no evidence, the rest of the batch (items
    not found unsafe) may be placed on the market. -/
theorem rebutted_rest_placeable (b : Batch) (f : Finding) (hf : f ≠ .foundUnsafe)
    (ha : b.assessment = .noEvidence) : b.itemMayBePlaced f = true := by
  simp [Batch.itemMayBePlaced, Batch.presumedUnsafe, ha]
  cases f <;> simp_all

/-! ## Art. 7: the precautionary principle -/

/-- The scientific situation after an assessment of the available information. -/
structure ScientificSituation where
  /-- An assessment of the available information has been carried out (Art. 7(1);
      C-282/15 Queisser Pharma). -/
  assessed : Bool
  /-- A risk is established by a full risk assessment (Art. 6). -/
  riskEstablished : Bool
  /-- The possibility of harmful effects on health is identified, as an adequately
      substantiated (not purely hypothetical) risk (C-236/01 Monsanto). -/
  possibleHarm : Bool
  /-- Scientific uncertainty persists. -/
  uncertainty : Bool
  deriving DecidableEq, Repr

/-- The legal basis on which a risk management measure can be adopted. -/
inductive MeasureBasis where
  /-- Art. 6: risk analysis based on a risk assessment. -/
  | riskAnalysis
  /-- Art. 7(1): a provisional measure under the precautionary principle. -/
  | precautionary
  /-- No basis: the measure is not allowed under Arts. 6 and 7. -/
  | noBasis
  deriving DecidableEq, Repr

/-- Arts. 6 and 7(1): the available basis for a health protection measure. -/
def measureBasis (s : ScientificSituation) : MeasureBasis :=
  if s.assessed && s.riskEstablished then .riskAnalysis
  else if s.assessed && s.possibleHarm && s.uncertainty then .precautionary
  else .noBasis

/-- Art. 7(2): conditions on the measure itself. -/
structure MeasureDesign where
  /-- Proportionate to the chosen level of protection. -/
  proportionate : Bool
  /-- No more restrictive of trade than required, regard being had to technical and economic
      feasibility. -/
  leastTradeRestrictive : Bool
  /-- Provisional, with a review within a reasonable time pending further information. -/
  reviewScheduled : Bool
  deriving DecidableEq, Repr

/-- Art. 7: a precautionary measure is lawful when the situation allows it (Art. 7(1)) and the
    measure meets Art. 7(2). -/
def precautionaryMeasureLawful (s : ScientificSituation) (m : MeasureDesign) : Bool :=
  measureBasis s == .precautionary && m.proportionate && m.leastTradeRestrictive &&
    m.reviewScheduled

/-- Art. 7(1): without a prior assessment of the available information there is no basis for
    any measure. -/
theorem no_assessment_no_measure (s : ScientificSituation) (h : s.assessed = false) :
    measureBasis s = .noBasis := by
  simp [measureBasis, h]

/-- Art. 7(1): a purely hypothetical risk (no identified possibility of harm) does not support
    a precautionary measure (C-236/01 Monsanto). -/
theorem hypothetical_risk_no_precaution (s : ScientificSituation) (h : s.possibleHarm = false) :
    measureBasis s ≠ .precautionary := by
  simp only [measureBasis, h]
  split <;> simp

/-- Art. 7(1): once uncertainty is resolved, precaution is no longer the basis: the measure
    must rest on risk analysis or fall. -/
theorem no_uncertainty_no_precaution (s : ScientificSituation) (h : s.uncertainty = false) :
    measureBasis s ≠ .precautionary := by
  simp only [measureBasis, h]
  split <;> simp

/-- Art. 7(2): a lawful precautionary measure is always provisional (subject to review). -/
theorem precautionary_provisional (s : ScientificSituation) (m : MeasureDesign)
    (h : precautionaryMeasureLawful s m = true) : m.reviewScheduled = true := by
  simp only [precautionaryMeasureLawful, Bool.and_eq_true] at h
  exact h.2

/-! ## Art. 18: traceability -/

/-- A food business operator, by identifier. -/
abbrev Operator := Nat

/-- Who receives a food. -/
inductive Party where
  | business (o : Operator)
  /-- Art. 3(18): the final consumer, not identified under Art. 18(3) ("other businesses"). -/
  | finalConsumer
  deriving DecidableEq, Repr

/-- A supply of a lot of food (or of a substance to be incorporated into food). -/
structure Transfer where
  lot : Nat
  supplier : Operator
  recipient : Party
  deriving DecidableEq, Repr

/-- The records kept: `(o, t)` means that operator `o` can identify the transfer `t`. -/
abbrev Records := List (Operator × Transfer)

/-- Art. 18(2): one step back: every business recipient can identify its supplier. -/
def oneStepBack (log : List Transfer) (r : Records) : Prop :=
  ∀ t ∈ log, ∀ o, t.recipient = .business o → (o, t) ∈ r

/-- Art. 18(3): one step forward: every supplier can identify the businesses it supplied (not
    the final consumers). -/
def oneStepForward (log : List Transfer) (r : Records) : Prop :=
  ∀ t ∈ log, ∀ o, t.recipient = .business o → (t.supplier, t) ∈ r

/-- Art. 18(2) and (3) together. -/
def traceable (log : List Transfer) (r : Records) : Prop := oneStepBack log r ∧ oneStepForward log r

/-- Lot `l` actually moved from operator `a` to operator `b`, in one or more steps. -/
inductive Reaches (log : List Transfer) (l : Nat) : Operator → Operator → Prop where
  | step {a b} : ⟨l, a, .business b⟩ ∈ log → Reaches log l a b
  | trans {a b c} : Reaches log l a b → Reaches log l b c → Reaches log l a c

/-- Tracing forward from the records alone: each step uses the supplier's own records. -/
inductive TracedForward (r : Records) (l : Nat) : Operator → Operator → Prop where
  | step {a b} : (a, ⟨l, a, .business b⟩) ∈ r → TracedForward r l a b
  | trans {a b c} : TracedForward r l a b → TracedForward r l b c → TracedForward r l a c

/-- Tracing back from the records alone: each step uses the recipient's own records. -/
inductive TracedBack (r : Records) (l : Nat) : Operator → Operator → Prop where
  | step {a b} : (b, ⟨l, a, .business b⟩) ∈ r → TracedBack r l b a
  | trans {a b c} : TracedBack r l c b → TracedBack r l b a → TracedBack r l c a

/-- Art. 18(3): if every operator keeps its one-step-forward records, a lot can be followed
    through the whole chain from any operator to every business it reached, using only the
    operators' own records (the purpose of Art. 18(1)). -/
theorem chain_forward (log : List Transfer) (r : Records) (h : oneStepForward log r)
    {l : Nat} {a b : Operator} (hr : Reaches log l a b) : TracedForward r l a b := by
  induction hr with
  | step hm => exact .step (h _ hm _ rfl)
  | trans _ _ ih1 ih2 => exact .trans ih1 ih2

/-- Art. 18(2): if every operator keeps its one-step-back records, a lot found at any business
    can be traced back to every operator it came through. -/
theorem chain_back (log : List Transfer) (r : Records) (h : oneStepBack log r)
    {l : Nat} {a b : Operator} (hr : Reaches log l a b) : TracedBack r l b a := by
  induction hr with
  | step hm => exact .step (h _ hm _ rfl)
  | trans _ _ ih1 ih2 => exact .trans ih2 ih1

/-- Executable one-step-forward query: the parties to which `o` supplied lot `l`, from `o`'s own
    records. -/
def forwardOf (r : Records) (o : Operator) (l : Nat) : List Party :=
  (r.filter fun p => p.1 == o && p.2.supplier == o && p.2.lot == l).map (·.2.recipient)

/-- Executable one-step-back query: the suppliers of lot `l` to `o`, from `o`'s own records. -/
def backOf (r : Records) (o : Operator) (l : Nat) : List Operator :=
  (r.filter fun p => p.1 == o && p.2.recipient == .business o && p.2.lot == l).map
    (·.2.supplier)

/-! ## Art. 19: withdrawal and recall -/

/-- Under Art. 19(1) the operator imported, produced, processed, manufactured or distributed
    this food. Art. 19(2) adds duties for a subset of operators. -/
inductive Role where
  /-- Art. 19(1) operator outside the special Art. 19(2) category. -/
  | initial
  /-- Art. 19(2): retail or distribution not affecting packaging, labelling, safety or
      integrity of the food. -/
  | passiveDistributor
  deriving DecidableEq, Repr

/-- The facts known to the operator. -/
structure RecallFacts where
  role : Role
  /-- It considers or has reason to believe the food does not comply with the food safety
      requirements (Art. 14). -/
  nonCompliant : Bool
  /-- The food has left this operator's immediate control, e.g. by onward distribution. -/
  leftControl : Bool
  /-- The food may have reached the consumer. -/
  mayHaveReachedConsumer : Bool
  /-- Other measures (withdrawal, information) are sufficient for a high level of health
      protection. -/
  otherMeasuresSufficient : Bool
  /-- Art. 19(3): it considers or has reason to believe that a food it placed on the market
      may be injurious to human health. -/
  mayBeInjurious : Bool
  deriving DecidableEq, Repr

/-- The duties that arise. -/
structure RecallDuties where
  /-- Initiate withdrawal from the market (Art. 19(1); Art. 19(2) within its activities). -/
  withdraw : Bool
  /-- Inform the competent authorities immediately (Art. 19(1), (3)). -/
  informAuthority : Bool
  /-- Inform consumers of the reason for withdrawal (Art. 19(1)). -/
  informConsumers : Bool
  /-- Recall from consumers (Art. 19(1)). -/
  recallFromConsumers : Bool
  /-- Participate in withdrawal and pass on traceability information under Art. 19(2).
      For cooperation with authorities by all operators see also Art. 19(3) and (4) below. -/
  cooperate : Bool
  deriving DecidableEq, Repr

/-- Art. 19(1) to (3). A retailer that sold the food unchanged is also a distributor for
    Art. 19(1). Art. 19(2) adds withdrawal within the limits of its activities, even for
    stock still under its control. Consumer information and recall follow the Art. 19(1)
    trigger alone. Recall concerns products already supplied to consumers.
    See Standing Committee guidance of 26 January 2010, sections IV.3.1(v) and IV.3.2
    (<https://food.ec.europa.eu/document/download/4cea21a6-ec96-49a7-a3a0-e1747c2c595d_en>). -/
def duties (f : RecallFacts) : RecallDuties :=
  let marketWithdrawal := f.nonCompliant && f.leftControl
  let retailParticipation := f.role == .passiveDistributor && f.nonCompliant
  let warn := marketWithdrawal && f.mayHaveReachedConsumer
  { withdraw := marketWithdrawal || retailParticipation
    informAuthority := marketWithdrawal || f.mayBeInjurious
    informConsumers := warn
    recallFromConsumers := warn && !f.otherMeasuresSufficient
    cooperate := retailParticipation }

/-- Art. 19(1) and (2). Once the retailer has distributed the product outside its control,
    its special role cannot suppress recall, notice to consumers or notice to authorities. -/
theorem retail_notices_and_recall (f : RecallFacts) :
    let retail := duties { f with role := .passiveDistributor }
    retail.informConsumers = (duties f).informConsumers ∧
    retail.recallFromConsumers = (duties f).recallFromConsumers ∧
    retail.informAuthority = (duties f).informAuthority := by
  exact ⟨rfl, rfl, rfl⟩

/-- Art. 19(1) and (2). The retailer may need to remove its own stock even though it has
    no Art. 19(1) withdrawal to report and no Art. 19(3) health concern. -/
theorem retail_stock_only (f : RecallFacts) (hr : f.role = .passiveDistributor)
    (hn : f.nonCompliant = true) (hc : f.leftControl = false) (hi : f.mayBeInjurious = false) :
    (duties f).withdraw = true ∧ (duties f).cooperate = true ∧
    (duties f).informAuthority = false ∧ (duties f).informConsumers = false := by
  simp [duties, hr, hn, hc, hi]

/-- Art. 19(1): a recall presupposes a withdrawal. -/
theorem recall_implies_withdraw (f : RecallFacts) (h : (duties f).recallFromConsumers = true) :
    (duties f).withdraw = true := by
  cases hr : f.role <;> simp_all [duties]

/-- Art. 19(1): a recall always comes with information to consumers and to the authority. -/
theorem recall_implies_information (f : RecallFacts) (h : (duties f).recallFromConsumers = true) :
    (duties f).informConsumers = true ∧ (duties f).informAuthority = true := by
  cases hr : f.role <;> simp_all [duties]

/-- Art. 19(1): recall is the last resort: none where other measures suffice. -/
theorem no_recall_if_sufficient (f : RecallFacts) (h : f.otherMeasuresSufficient = true) :
    (duties f).recallFromConsumers = false := by
  cases hr : f.role <;> simp [duties, hr, h]

/-- Art. 19(3): the authority must be informed whenever the food may be injurious, whatever
    the role and whether or not a withdrawal is needed. -/
theorem injurious_inform (f : RecallFacts) (h : f.mayBeInjurious = true) :
    (duties f).informAuthority = true := by
  cases hr : f.role <;> simp [duties, hr, h]

/-- Art. 19(3) and (4) follow-up facts. These concern the same operator and food as the
    recall assessment. The legal and factual conditions for cooperation are inputs. -/
structure AuthorityResponse where
  /-- Art. 19(3). The authority was informed of action taken to prevent consumer risks. -/
  preventiveActionReported : Bool
  /-- Art. 19(3). Cooperation in line with national law and practice could prevent, reduce
      or eliminate a food risk. -/
  cooperationMayAddressRisk : Bool
  /-- Art. 19(3). The operator prevented or discouraged a person from cooperating. -/
  obstructedCooperation : Bool
  /-- Art. 19(4). The operator supplies or has supplied the food. -/
  supplied : Bool
  /-- Art. 19(4). Action is being taken to avoid or reduce risks posed by this food. -/
  riskAction : Bool
  /-- Art. 19(4). The operator collaborated with competent authorities on that action. -/
  collaborated : Bool
  deriving DecidableEq, Repr

/-- Art. 19(3) and (4). Check the additional duties, separately from the initial
    notifications in `duties`. The report on preventive action accompanies the Art. 19(3)
    injury notification. Non-interference and collaboration have their own conditions. -/
def authorityFollowUpCompliant (f : RecallFacts) (r : AuthorityResponse) : Bool :=
  (!f.mayBeInjurious || r.preventiveActionReported) &&
  !(r.cooperationMayAddressRisk && r.obstructedCooperation) &&
  (!(r.supplied && r.riskAction) || r.collaborated)

/-- Art. 19(4). Even an operator with no recall duty must collaborate on risk action for
    food it supplied. This applies to both roles. -/
theorem supplied_requires_collaboration (f : RecallFacts) (r : AuthorityResponse)
    (hs : r.supplied = true) (ha : r.riskAction = true)
    (hc : authorityFollowUpCompliant f r = true) : r.collaborated = true := by
  simp [authorityFollowUpCompliant, hs, ha] at hc
  exact hc.2

/-! ## Art. 50 and Implementing Regulation 2019/1715: the rapid alert system -/

/-- Art. 50(3): Member State measures and events that must be notified. -/
inductive MSAction where
  /-- (a) a measure restricting placing on the market, or forcing withdrawal or recall, to
      protect human health and requiring rapid action. -/
  | restrictiveMeasure (rapidAction : Bool)
  /-- (b) a recommendation or agreement with professional operators, on account of a serious
      risk requiring rapid action. -/
  | agreement (seriousRisk rapidAction : Bool)
  /-- (c) a rejection of a batch, container or cargo at an EU border post related to a direct
      or indirect risk to human health. -/
  | borderRejection (healthRisk : Bool)
  deriving DecidableEq, Repr

/-- Art. 50(3): whether the Member State must immediately notify the Commission. -/
def mustNotify : MSAction → Bool
  | .restrictiveMeasure r => r
  | .agreement s r => s && r
  | .borderRejection h => h

/-- What a network member knows about a case. -/
structure Case where
  /-- The source is informal, the information unverified or the product unidentified. -/
  informal : Bool
  /-- A rejection at an EU border post. -/
  borderRejection : Bool
  /-- A direct or indirect risk to human health within the meaning of Art. 50. -/
  risk : Bool
  /-- The risk is serious. -/
  serious : Bool
  /-- The case requires or might require rapid action by another network member. -/
  rapidActionElsewhere : Bool
  /-- The product is or may be on the market of another member's country. -/
  onOtherMarket : Bool
  deriving DecidableEq, Repr

/-- Implementing Regulation 2019/1715, Art. 2: the notification types. -/
inductive NotificationType where
  | alert
  | informationFollowUp
  | informationAttention
  | news
  | borderRejection
  /-- A non-compliance notification in the alert and cooperation network: no Art. 50 risk. -/
  | nonCompliance
  deriving DecidableEq, Repr

/-- IMSOC Art. 2(15) to (20): classification of a case. -/
def classify (c : Case) : NotificationType :=
  if c.borderRejection && c.risk then .borderRejection
  else if c.informal && c.risk then .news
  else if c.risk && c.serious && c.rapidActionElsewhere then .alert
  else if c.risk && c.onOtherMarket then .informationFollowUp
  else if c.risk then .informationAttention
  else .nonCompliance

/-- IMSOC Art. 17(1): the national contact point submits an alert within 48 hours of the risk
    being reported to it (minutes; Regulation 1182/71 Art. 3(1): the starting hour does not
    count). Other notifications: "without undue delay", no fixed limit (`none`). -/
def submissionDeadline (n : NotificationType) (reportedAt : Nat) : Option Nat :=
  match n with
  | .alert => some (EuLaw.GDPR.Breach.hourPeriodEnd 48 reportedAt)
  | _ => none

/-- IMSOC Art. 17(3): the Commission verifies and transmits an alert within 24 hours of
    receiving it. -/
def transmissionDeadline (receivedAt : Nat) : Nat := EuLaw.GDPR.Breach.hourPeriodEnd 24 receivedAt

/-- Only a serious risk requiring rapid action elsewhere gives an alert notification. -/
theorem alert_needs_serious (c : Case) (h : classify c = .alert) :
    c.risk = true ∧ c.serious = true ∧ c.rapidActionElsewhere = true := by
  simp only [classify] at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · simp_all
      · split at h
        · cases h
        · split at h <;> cases h

/-- Without a risk to health, a case never enters RASFF: it is a non-compliance notification
    (or nothing). -/
theorem no_risk_nonCompliance (c : Case) (h : c.risk = false) : classify c = .nonCompliance := by
  simp [classify, h]

/-- IMSOC Arts. 17(1) and (3): from the report of the risk to the national contact point to
    transmission to the network, an alert takes at most 74 hours if both steps use their full
    time (48 + 24, plus the two starting hours that do not count). -/
theorem alert_end_to_end (reportedAt submittedAt : Nat)
    (h : submittedAt < EuLaw.GDPR.Breach.hourPeriodEnd 48 reportedAt) :
    transmissionDeadline submittedAt ≤ reportedAt + 74 * 60 := by
  simp only [transmissionDeadline, EuLaw.GDPR.Breach.hourPeriodEnd] at *
  omega

/-- Art. 50(3)(c): every border rejection for a health risk must be notified. -/
theorem border_rejection_notified : mustNotify (.borderRejection true) = true := rfl

end EuLaw.Food.GeneralFoodLaw
