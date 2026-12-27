import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Energy.Renewables

/-!
# Union renewable energy financing mechanism, Implementing Regulation (EU) 2020/1294

Commission Implementing Regulation (EU) 2020/1294 of 15 September 2020 on the Union renewable
energy financing mechanism, OJ L 303, 17.9.2020, p. 1, C/2020/6123,
ELI <http://data.europa.eu/eli/reg_impl/2020/1294/oj>, CELEX 32020R1294.

The Regulation implements Article 33 of Regulation (EU) 2018/1999 (Governance, modelled in
`EuLaw.Energy.Governance`) and allocates statistical benefits under Article 7 of Directive (EU)
2018/2001 (modelled in `EuLaw.Energy.Renewables`).

## Version used

Original text 32020R1294 as published. EUR-Lex (read on 25 December 2026) shows the act as
"In force" and lists no consolidated version and no amending act.

## Checked figures and rules

* Art. 2(2), Art. 3(8) to (10): the gap filling function (Art. 33(1) of Regulation 2018/1999,
  fed by voluntary financial payments, Art. 32(3)(d)) and the enabling function (Art. 33(2),
  fed by additional payments, Art. 33(2)(a)); Art. 3(3) to (5): contributing, host and
  participating Member States; Art. 4(1): payments, Union funds, private contributions.
* Art. 4(4): a private entity pays within three months from the final elements of the call.
* Art. 7: yearly call for expressions of interest; the host (points (a) to (g)) and
  contributing (points (a) to (f)) information, including the requested minimum shares of
  statistical benefits; Art. 7(4): confidentiality unless expressly authorised; Art. 7(5): the
  elements of a call; Art. 7(7), (8): envisaged, then final elements.
* Art. 8(1): binding host commitment within three months from the final elements (Art. 7(8));
  Art. 8(2): minimum host information; Art. 8(5): third countries likewise.
* Art. 9: ceiling price and maximum budget per call. Art. 10: binding contributing commitment
  within three months from the communication of the ceiling prices, with the minimum terms
  (a) volume (EUR, or kW or kWh with a maximum budget), (b) timing of payments, (c) Art. 33(1)
  or (2) of Regulation 2018/1999, (d) distribution of statistical benefits.
* Art. 11(1): the Commission may decide not to launch a call (volumes too low or excessive
  transaction costs); Art. 11(2): the call is published after the payments are transferred.
* Art. 3(13), Art. 12(2): bids above the ceiling price are excluded; awards from the lowest to
  the highest price. Art. 3(16), (17): pay-as-bid and pay-as-clear. Art. 22(2), (3): award until
  the target volume is reached or the budget is depleted.
* Art. 13: failed award procedure: recovery or new call (with a new Art. 10 commitment).
* Art. 14(2): statistical benefits on the actual production; deemed additional measures under
  Art. 32(3) of Regulation 2018/1999.
* Art. 15(2): voluntary financial payments only for lowest price as sole award criterion;
  Art. 15(3): additional payments for enabling projects; Art. 16(1): five scopes; Art. 17(1),
  Art. 19, Art. 3(18) to (21): investment support (per kW), fixed and floating premiums (per
  kWh); Art. 23(2), (3): uniform implementation periods.
* Art. 24(1), (2)(b) to (f): combined funding limits.
* Art. 26: Member State funded share to participating Member States, Union and private share
  to the Union target, host share under the enabling function, mixed funding pro rata.
* Art. 27(2): statistical benefits for contributing Member States only during the period set
  in the call, then all to the host; Art. 27(3): 80 % contributing, 20 % host; Art. 27(4):
  deviation within 50 % to 100 % (contributing) and 0 % to 50 % (host), totalling 100 %;
  Art. 27(6): third country hosts, 100 % to the contributing Member States.
* Art. 28(1): production reported by 1 January and by 1 July of the following year;
  Art. 28(2): benefits communicated by 1 October; total benefits equal the actual energy.
* Art. 30: reports by 31 October of every year. Art. 31: entry into force on the twentieth day
  following publication (17 September 2020), so on 7 October 2020.

## Assumptions

* Shares are in basis points (1 % = 100); energy in kWh (any one unit), money in euro (any
  one unit), prices per kWh or kW in the same money unit.
* Art. 26(5), Art. 27(3): the energy of a project year is split in this order: the part
  financed by Member State payments is `energy * msPayments / (msPayments + otherFunds)` rounded
  down; of that part the contributing share is taken at the call's distribution, rounded down,
  and the rest goes to the host. The contributing share is split between several contributing
  Member States in proportion to their payments, by cumulative rounding down (each Member State
  gets the increase of `E * cumulative / total`), so that the parts add up exactly. The text
  does not say how several contributing Member States share; proportionality to payments is
  the model's reading.
* Art. 26(3): the host Member State receives, from the Union or privately funded part of an
  enabling function project, the host percentage of the call; the rest of that part is not
  allocated and counts only towards the Union target (Art. 26(2), (4)). Under the gap filling
  function the Union or private part is not allocated to the host.
* Art. 27(2): after the period set in the call the host keeps all the Member State funded part;
  for a third country host (Art. 27(6)) that part then leaves the Union accounting (it is given
  to the host, which is not a Member State).
* Art. 27(4) refers to "the distribution set out in paragraph 2"; the distribution is in
  paragraph 3, and the model reads it so.
* Art. 7 of Directive 2018/2001: the contributing share is booked as an adjustment of
  Art. 7(5), second subparagraph (in for the contributing Member State, out for the host), as
  for statistical transfers.
* Art. 22(2), (3): the marginal bid is awarded only the remaining volume or the quantity the
  remaining budget pays at its bid price (partial award); budget-defined procedures are costed
  pay-as-bid. Equal prices keep the order of submission (stable sort).
* Art. 3(18): the floating premium is the awarded price minus the average wholesale price, and
  zero when the wholesale price is higher.
* Art. 11(2): "after" is read as "not before" (the transfer is complete on the publication day
  at the latest). Three-month periods are calendar months (`Date.addMonths`).

Not modelled: Arts. 1, 5, 6 (management modes and blending operations), Art. 7(6) (calculation
of the ceiling price from the levelised cost of energy), Arts. 18, 20, 21 (contents of the call),
Art. 29 (evaluation), the Financial Regulation procedures referred to (Arts. 12(1), 14(1), 20),
guarantees of origin requested by private contributors (Art. 4(4)), repayable support.
-/

namespace EuLaw.Energy.RenewableFinancingMechanism

open EuLaw.Time

/-! ## Dates (Art. 31) -/

/-- Art. 31, closing formula: adopted at Brussels on 15 September 2020. -/
def adopted : Date := ⟨2020, 9, 15⟩

/-- Art. 31: published in OJ L 303 of 17 September 2020. -/
def published : Date := ⟨2020, 9, 17⟩

/-- Art. 31: entry into force on the twentieth day following publication. -/
def inForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 31: the Regulation entered into force on 7 October 2020, after its adoption. -/
theorem inForce_eq :
    inForce = ⟨2020, 10, 7⟩ ∧ adopted < published ∧ published < inForce := by
  decide

/-! ## Functions, payments and sources (Arts. 2 to 4) -/

/-- Art. 2(2): the two functions of the mechanism. -/
inductive MechanismFunction where
  /-- Art. 2(2)(a): covering a gap in the indicative Union trajectory (Art. 33(1) of
      Regulation 2018/1999). -/
  | gapFilling
  /-- Art. 2(2)(b): contributing to the enabling framework (Art. 33(2) of Regulation
      2018/1999), irrespective of a gap. -/
  | enabling
  deriving DecidableEq, Repr

/-- Art. 2(2): the paragraph of Art. 33 of Regulation 2018/1999 that each function implements. -/
def MechanismFunction.governanceParagraph : MechanismFunction → Nat
  | .gapFilling => 1
  | .enabling => 2

/-- Art. 3(8) to (10): the two kinds of Member State payment. -/
inductive PaymentKind where
  /-- Art. 3(8), Art. 4(2): voluntary financial payment to the gap filling function
      (Art. 33(1) and Art. 32(3)(d) of Regulation 2018/1999). -/
  | voluntary
  /-- Art. 3(9), Art. 4(2): additional payment to the enabling function (Art. 33(2)(a) of
      Regulation 2018/1999). -/
  | additional
  deriving DecidableEq, Repr

/-- Art. 3(8), (9): the function a payment feeds. -/
def PaymentKind.function : PaymentKind → MechanismFunction
  | .voluntary => .gapFilling
  | .additional => .enabling

/-- Art. 10(c): the paragraph of Art. 33 of Regulation 2018/1999 the commitment indicates. -/
def PaymentKind.governanceParagraph (k : PaymentKind) : Nat := k.function.governanceParagraph

/-- Art. 4(2) and Art. 32(3)(d) of Regulation 2018/1999: a voluntary financial payment is the
    gap filling measure of point (d) (`Governance.GapMeasure.financingMechanismPayment`); an
    additional payment is not a gap filling measure. -/
def PaymentKind.gapMeasure : PaymentKind → Option Governance.GapMeasure
  | .voluntary => some .financingMechanismPayment
  | .additional => none

/-- Art. 3(8), (9) and Art. 32(3) of Regulation 2018/1999: a payment counts as a Governance gap
    filling measure exactly when it feeds the gap filling function. -/
theorem gapMeasure_isSome_iff (k : PaymentKind) :
    k.gapMeasure.isSome = true ↔ k.function = .gapFilling := by
  cases k <;> simp [PaymentKind.gapMeasure, PaymentKind.function]

/-- Art. 10(c): the indicated paragraph is 1 or 2, matching the payment kind. -/
theorem governanceParagraph_cases (k : PaymentKind) :
    (k.governanceParagraph = 1 ↔ k = .voluntary) ∧
      (k.governanceParagraph = 2 ↔ k = .additional) := by
  cases k <;> decide

/-- Art. 4(1): the sources of funding of the mechanism. -/
inductive Source where
  /-- Art. 4(2): a payment by a Member State. -/
  | memberState (k : PaymentKind)
  /-- Art. 4(3), Art. 3(7): Union funds, including budget contributions of Union programmes. -/
  | unionFunds
  /-- Art. 4(4): a contribution from a private natural or legal person. -/
  | privateSector
  deriving DecidableEq, Repr

/-- Art. 26(1), (2): only Member State payments give rise to statistical benefits for
    individual Member States. -/
def Source.givesStatisticalBenefits : Source → Bool
  | .memberState _ => true
  | _ => false

/-- Art. 4(4), last sentence: a private entity makes its contribution within three months from
    receiving the final elements of the call for proposals. -/
def privateContributionDeadline (finalElements : Date) : Date := finalElements.addMonths 3

/-! ## Participants (Arts. 3, 7, 8) -/

/-- Art. 3(4), Art. 7(2), Art. 8(5), Art. 27(6): who hosts the installations. -/
inductive Host where
  /-- Art. 3(4): a host Member State. -/
  | memberState (m : Renewables.MemberState)
  /-- Art. 7(2), Art. 8(5): a third country meeting Art. 11 of Directive 2018/2001. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 3(3) to (5): roles of a Member State in a call; a Member State may be both. -/
structure Roles where
  /-- Art. 3(3): it makes a direct payment into the mechanism. -/
  contributing : Bool
  /-- Art. 3(4): it allows financed installations on its territory. -/
  hosting : Bool
  deriving DecidableEq, Repr

/-- Art. 3(5): participating Member States are both contributing and host Member States. -/
def Roles.participating (r : Roles) : Bool := r.contributing || r.hosting

/-- Art. 7(2): minimum information from a Member State (or third country) interested in
    hosting. -/
structure HostInterest where
  /-- Art. 7(2)(a): maximum total capacity or energy available to supported projects. -/
  maxTotal : Nat
  /-- Art. 7(2)(b): preferred technologies or end-use sectors given. -/
  preferences : Bool
  /-- Art. 7(2)(c): maximum capacity or energy per project, where applicable. -/
  maxPerProject : Option Nat
  /-- Art. 7(2)(d): site or geographical restrictions, where applicable. -/
  siteRestrictions : Option String
  /-- Art. 7(2)(e): requested minimum share of statistical benefits for the host (bp). -/
  minHostShareBp : Nat
  /-- Art. 7(2)(e): estimated system integration cost given. -/
  integrationCostEstimate : Bool
  /-- Art. 7(2)(f): national regime on the distribution of grid costs indicated. -/
  gridCostRegime : Bool
  deriving Repr

/-- Art. 7(2): the mandatory points (b), (e) and (f) are given and capacity is offered
    (points (c), (d) and (g) apply only where relevant). -/
def HostInterest.complete (h : HostInterest) : Bool :=
  0 < h.maxTotal && h.preferences && h.integrationCostEstimate && h.gridCostRegime

/-- Art. 7(3): minimum information from a Member State interested in contributing. -/
structure ContributorInterest where
  /-- Art. 7(3)(a): kWh it intends to support and benefit from statistically. -/
  volumeKWh : Nat
  /-- Art. 7(3)(b): indicative maximum budget per kWh or kW. -/
  maxPricePerUnit : Nat
  /-- Art. 7(3)(c): maximum intended financial contribution per award procedure (EUR). -/
  maxContribution : Nat
  /-- Art. 7(3)(e): requested minimum share of statistical benefits for it (bp). -/
  minContributingShareBp : Nat
  deriving Repr

/-- Art. 7(3)(a) to (c): the intended volume at the indicated price fits the intended
    contribution. -/
def ContributorInterest.consistent (c : ContributorInterest) : Bool :=
  decide (c.volumeKWh * c.maxPricePerUnit ≤ c.maxContribution)

/-- Art. 7(4): the Commission may make expression-of-interest information public only where the
    Member State concerned expressly authorises it. -/
def mayPublishInterest (expresslyAuthorised : Bool) : Bool := expresslyAuthorised

/-! ## Distribution of statistical benefits (Art. 27(3), (4)) -/

/-- 100 % in basis points. -/
def full : Nat := 10000

/-- Art. 27(3)(a): by default 80 % to the contributing Member States. -/
def defaultContributingBp : Nat := 8000

/-- Art. 27(3)(b): the host share is the rest of 100 % (20 % by default). -/
def hostBp (contributingBp : Nat) : Nat := full - contributingBp

/-- Art. 27(4): a distribution the Commission may propose: 50 % to 100 % for the contributing
    Member State, so 0 % to 50 % for the host, totalling 100 %. -/
def admissible (contributingBp : Nat) : Bool :=
  decide (5000 ≤ contributingBp ∧ contributingBp ≤ full)

/-- Art. 27(4): the admissible range, as a proposition. -/
theorem admissible_iff (c : Nat) : admissible c = true ↔ 5000 ≤ c ∧ c ≤ 10000 := by
  unfold admissible full; exact decide_eq_true_iff

/-- Art. 27(3), (4): the default 80/20 split lies within the range of Art. 27(4). -/
theorem default_admissible :
    admissible defaultContributingBp = true ∧ hostBp defaultContributingBp = 2000 := by decide

/-- Art. 27(4): in an admissible distribution the host share is at most 50 %, and the two
    shares total exactly 100 %. -/
theorem admissible_shares (c : Nat) (h : admissible c = true) :
    hostBp c ≤ 5000 ∧ c + hostBp c = full := by
  have := (admissible_iff c).1 h
  simp only [hostBp, full]; omega

/-- Art. 7(2)(e), (3)(e), Art. 27(4): requested minimum shares can both be honoured by an
    admissible distribution exactly when the host asks at most 50 %, the contributor at most
    100 % and the two requests fit within 100 %. -/
theorem requests_compatible_iff (minHost minContrib : Nat) :
    (∃ c, admissible c = true ∧ minContrib ≤ c ∧ minHost ≤ hostBp c) ↔
      (minHost ≤ 5000 ∧ minContrib ≤ full ∧ minHost + minContrib ≤ full) := by
  simp only [admissible_iff, hostBp, full]
  constructor
  · rintro ⟨c, ⟨h1, h2⟩, h3, h4⟩; omega
  · rintro ⟨h1, h2, h3⟩
    exact ⟨max minContrib 5000, by omega, by omega, by omega⟩

/-! ## Timeline of a call (Arts. 7 to 11, 25) -/

/-- Art. 8(1): host commitment within three months from the final elements of Art. 7(8). -/
def hostCommitmentDeadline (finalElements : Date) : Date := finalElements.addMonths 3

/-- Art. 10: contributing commitment within three months from the ceiling prices (Art. 9). -/
def contributingCommitmentDeadline (ceilingCommunicated : Date) : Date :=
  ceilingCommunicated.addMonths 3

/-- Art. 8(1), Art. 10: a deadline is never before the day it runs from. -/
theorem commitmentDeadlines_after {d : Date} (hd : d.Valid) :
    d ≤ hostCommitmentDeadline d ∧ d ≤ contributingCommitmentDeadline d :=
  ⟨Date.toDays_le_addMonths hd 3, Date.toDays_le_addMonths hd 3⟩

/-- Art. 8(1), Art. 10: a later triggering communication never brings a deadline forward. -/
theorem commitmentDeadline_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    hostCommitmentDeadline a ≤ hostCommitmentDeadline b :=
  Date.addMonths_mono ha hb h 3

/-- Arts. 7(8) to 11(2) and 25: the dated steps of one call for proposals. -/
structure Timeline where
  /-- Art. 7(8): final elements of the call communicated to the Member States. -/
  finalElements : Date
  /-- Art. 8(1): (last) binding host commitment confirmed. -/
  hostCommitted : Date
  /-- Art. 9: ceiling price and maximum budget communicated. -/
  ceilingCommunicated : Date
  /-- Art. 10: (last) binding contributing commitment confirmed. -/
  contributingCommitted : Date
  /-- Art. 25: debit notes issued on the basis of the commitments. -/
  debitNote : Date
  /-- Art. 25: time limit stated in the debit note. -/
  debitNoteLimit : Date
  /-- Art. 11(2), Art. 25: payments transferred to the Union budget. -/
  paymentsTransferred : Date
  /-- Art. 11(2): call for proposals published. -/
  callPublished : Date
  deriving Repr

/-- Arts. 8(1), 9, 10, 11(2), 25: each step in time and in order. -/
def Timeline.lawful (t : Timeline) : Prop :=
  t.finalElements ≤ t.hostCommitted ∧
  t.hostCommitted ≤ hostCommitmentDeadline t.finalElements ∧
  t.hostCommitted ≤ t.ceilingCommunicated ∧
  t.ceilingCommunicated ≤ t.contributingCommitted ∧
  t.contributingCommitted ≤ contributingCommitmentDeadline t.ceilingCommunicated ∧
  t.contributingCommitted ≤ t.debitNote ∧ t.debitNote ≤ t.paymentsTransferred ∧
  t.paymentsTransferred ≤ t.debitNoteLimit ∧ t.paymentsTransferred ≤ t.callPublished

/-- Arts. 8 to 11, 25: lawfulness of a timeline is decidable. -/
instance (t : Timeline) : Decidable t.lawful := by unfold Timeline.lawful; infer_instance

/-- Arts. 7(8) to 11(2): in a lawful timeline the call is published after every commitment
    and after the final elements. -/
theorem lawful_call_after (t : Timeline) (h : t.lawful) :
    t.finalElements ≤ t.callPublished ∧ t.contributingCommitted ≤ t.callPublished := by
  obtain ⟨h1, -, h3, h4, -, h6, h7, -, h9⟩ := h
  have e1 : t.finalElements.toDays ≤ t.hostCommitted.toDays := h1
  have e3 : t.hostCommitted.toDays ≤ t.ceilingCommunicated.toDays := h3
  have e4 : t.ceilingCommunicated.toDays ≤ t.contributingCommitted.toDays := h4
  have e6 : t.contributingCommitted.toDays ≤ t.debitNote.toDays := h6
  have e7 : t.debitNote.toDays ≤ t.paymentsTransferred.toDays := h7
  have e9 : t.paymentsTransferred.toDays ≤ t.callPublished.toDays := h9
  exact ⟨show t.finalElements.toDays ≤ t.callPublished.toDays by omega,
    show t.contributingCommitted.toDays ≤ t.callPublished.toDays by omega⟩

/-- Art. 11(1): the Commission may decide not to launch a call where the interest results in
    volumes too low or the transaction costs would be excessive. -/
def mayDecideNotToLaunch (volumesTooLow costsExcessive : Bool) : Bool :=
  volumesTooLow || costsExcessive

/-- Art. 7(1): the call for expressions of interest is made every year. -/
def expressionOfInterestDue (lastYear year : Nat) : Bool := decide (year ≤ lastYear + 1)

/-! ## Commitments and their minimum terms (Arts. 8, 10) -/

/-- Art. 8(1), (2): a binding host commitment. -/
structure HostCommitment where
  /-- Art. 3(4), Art. 8(5): the host. -/
  host : Host
  /-- Art. 8(1): day of confirmation. -/
  confirmed : Date
  /-- Art. 8(1): irrevocable and unconditional. -/
  unconditional : Bool
  /-- Art. 8(2)(a): maximum capacity available to supported projects (kW). -/
  maxCapacity : Nat
  /-- Art. 8(2)(b): maximum renewable energy generated, where applicable (kWh). -/
  maxEnergy : Option Nat
  /-- Art. 8(2)(c): national regime on supported grid costs given. -/
  gridCostRegime : Bool
  deriving Repr

/-- Art. 8(1), (2): a valid host commitment, confirmed in time after the final elements. -/
def HostCommitment.valid (h : HostCommitment) (finalElements : Date) : Bool :=
  h.unconditional && decide (finalElements ≤ h.confirmed) &&
    decide (h.confirmed ≤ hostCommitmentDeadline finalElements) &&
    decide (0 < h.maxCapacity) && h.gridCostRegime

/-- Art. 10(a): the volume of a contributing commitment. -/
inductive Volume where
  /-- Art. 10(a): a financial contribution in EUR per grant award procedure. -/
  | euro (amount : Nat)
  /-- Art. 10(a): an energy (kWh) or capacity (kW) volume, combined with a maximum budget in
      EUR. -/
  | units (quantity maxBudget : Nat)
  deriving DecidableEq, Repr

/-- Art. 10(a): the most the Member State may have to pay: the EUR amount, or the units at the
    final ceiling price, capped by the maximum budget. -/
def Volume.maxPayment (ceilingPrice : Nat) : Volume → Nat
  | .euro a => a
  | .units q b => min (q * ceilingPrice) b

/-- Art. 10(a): a unit volume never costs more than its maximum budget. -/
theorem Volume.maxPayment_le_budget (p q b : Nat) : (Volume.units q b).maxPayment p ≤ b :=
  Nat.min_le_right _ _

/-- Art. 10: a binding contributing commitment and its minimum terms. -/
structure ContributionCommitment where
  /-- Art. 3(3): the contributing Member State. -/
  memberState : Renewables.MemberState
  /-- Art. 10: day of confirmation. -/
  confirmed : Date
  /-- Art. 10: irrevocable and unconditional. -/
  unconditional : Bool
  /-- Art. 10(a): volume. -/
  volume : Volume
  /-- Art. 10(b): timing of the payments. -/
  paymentDate : Option Date
  /-- Art. 10(c): Art. 33(1) or (2) of Regulation 2018/1999, through the payment kind. -/
  kind : Option PaymentKind
  /-- Art. 10(d): contributing share of the statistical benefits (bp). -/
  contributingShareBp : Option Nat
  deriving Repr

/-- Art. 10(a) to (d): every minimum term is present and the volume is positive. -/
def ContributionCommitment.complete (c : ContributionCommitment) : Bool :=
  c.paymentDate.isSome && c.kind.isSome && c.contributingShareBp.isSome &&
    match c.volume with
    | .euro a => decide (0 < a)
    | .units q b => decide (0 < q) && decide (0 < b)

/-- Art. 10, Art. 27(4): a valid commitment, confirmed within three months of the ceiling
    prices, complete, with a distribution the Commission may propose. -/
def ContributionCommitment.valid (c : ContributionCommitment) (ceiling : Date) : Bool :=
  c.unconditional && c.complete && decide (ceiling ≤ c.confirmed) &&
    decide (c.confirmed ≤ contributingCommitmentDeadline ceiling) &&
    match c.contributingShareBp with
    | some s => admissible s
    | none => false

/-- Art. 10(d), Art. 27(4): a valid commitment never gives the host more than 50 %. -/
theorem valid_hostShare (c : ContributionCommitment) (d : Date) (h : c.valid d = true) :
    ∃ s, c.contributingShareBp = some s ∧ hostBp s ≤ 5000 := by
  unfold ContributionCommitment.valid at h
  cases hs : c.contributingShareBp with
  | none => simp [hs] at h
  | some s =>
    simp only [hs, Bool.and_eq_true] at h
    exact ⟨s, rfl, (admissible_shares s h.2).1⟩

/-! ## Failure (Arts. 13, 14) -/

/-- Art. 13: the options offered to a contributing Member State when the procedure fails. -/
inductive FailureOption where
  /-- Art. 13: recover the amount contributed. -/
  | recover
  /-- Art. 13: keep the contribution for a new call. -/
  | keepForNewCall
  deriving DecidableEq, Repr

/-- Art. 13: keeping the contribution requires a new commitment under Art. 10. -/
def FailureOption.needsNewCommitment : FailureOption → Bool
  | .recover => false
  | .keepForNewCall => true

/-- Art. 13: the options are offered only after payment and where the procedure is not
    concluded. -/
def failureOptionsOffered (paid concluded : Bool) : Bool := paid && !concluded

/-- Art. 14(2), second sentence: where a project under-delivers, the participating Member States
    are deemed to have taken additional measures under Art. 32(3) of Regulation 2018/1999 for
    the amount computed by the Commission; with a voluntary payment that is the point (d)
    measure of the Governance module. -/
def deemedMeasure (expected actual : Nat) (k : PaymentKind) : Option Governance.GapMeasure :=
  if actual < expected then k.gapMeasure else none

/-! ## Award procedure design (Arts. 15 to 17, 19, 23) -/

/-- Art. 15(2), Art. 21(1): award criteria of a procedure. -/
inductive AwardCriterion where
  /-- Art. 15(2): lowest price as sole award criterion. -/
  | lowestPriceOnly
  /-- Art. 21(2), (3): other criteria (environmental preferences, innovation). -/
  | otherCriteria
  deriving DecidableEq, Repr

/-- Art. 15(2), (3): may a payment of kind `k` be allocated to a project selected under
    `criterion`, where `enablingProject` says whether the project is of a kind listed in
    Art. 15(3) (contributes to the enabling framework, Art. 3(5) of Directive 2018/2001)? -/
def mayAllocate (k : PaymentKind) (criterion : AwardCriterion) (enablingProject : Bool) : Bool :=
  match k with
  | .voluntary => criterion == .lowestPriceOnly
  | .additional => enablingProject

/-- Art. 15(2) and Art. 32(3)(d) of Regulation 2018/1999: money paid as a Governance gap filling
    measure only ever goes to lowest-price-only procedures. -/
theorem gapMeasure_lowestPrice (k : PaymentKind) (c : AwardCriterion) (e : Bool)
    (hk : k.gapMeasure.isSome = true) (h : mayAllocate k c e = true) :
    c = .lowestPriceOnly := by
  cases k
  · cases c <;> simp_all [mayAllocate]
  · simp [PaymentKind.gapMeasure] at hk

/-- Art. 16(1): scope of a grant award procedure. -/
inductive Scope where
  /-- Art. 16(1)(a): all technologies eligible. -/
  | technologyNeutral
  /-- Art. 16(1)(b): specific technologies compete. -/
  | multiTechnology
  /-- Art. 16(1)(c): one technology. -/
  | technologySpecific
  /-- Art. 16(1)(d): a pre-identified project. -/
  | projectSpecific
  /-- Art. 16(1)(e): one end-use (heating and cooling, transport). -/
  | endUseSpecific
  deriving DecidableEq, Repr

/-- Art. 23(2): implementation periods may be uniform across technologies only in
    technology-neutral or multi-technology procedures (else technology-specific, Art. 23(1)). -/
def Scope.uniformPeriodsAllowed : Scope → Bool
  | .technologyNeutral | .multiTechnology => true
  | _ => false

/-- Art. 23(3): country-specific implementation periods only on a justified exemption. -/
def countrySpecificPeriodsAllowed (justifiedExemption : Bool) : Bool := justifiedExemption

/-- Art. 17(1), Art. 19: forms of grant support. -/
inductive Support where
  /-- Art. 17(1)(a), Art. 3(20): investment support, per kW installed. -/
  | investment
  /-- Art. 19, Art. 3(19): fixed premium per kWh on top of the market price. -/
  | fixedPremium
  /-- Art. 19, Art. 3(18): floating premium per kWh. -/
  | floatingPremium
  deriving DecidableEq, Repr

/-- Art. 3(20), (21): units in which support is granted. -/
inductive SupportUnit where
  /-- Art. 3(20): per kW of capacity. -/
  | kW
  /-- Art. 3(21): per kWh generated. -/
  | kWh
  deriving DecidableEq, Repr

/-- Art. 3(20), (21): investment support per kW, operating support per kWh. -/
def Support.unit : Support → SupportUnit
  | .investment => .kW
  | _ => .kWh

/-- Art. 3(18), (19): premium per kWh for operating support, from the price determined by the
    award procedure and the average wholesale price; investment support pays no premium. -/
def premium (s : Support) (awardedPrice wholesale : Nat) : Nat :=
  match s with
  | .investment => 0
  | .fixedPremium => awardedPrice
  | .floatingPremium => awardedPrice - wholesale

/-- Art. 3(18): with a floating premium the installation earns at least the awarded price per
    kWh, market revenue included. -/
theorem floating_guarantees_price (p w : Nat) : p ≤ w + premium .floatingPremium p w := by
  simp only [premium]; omega

/-- Art. 3(18), (19): for the same awarded figure the floating premium never costs the mechanism
    more than the fixed premium. -/
theorem floating_le_fixed (p w : Nat) :
    premium .floatingPremium p w ≤ premium .fixedPremium p w := by
  simp only [premium]; omega

/-! ## Ranking and award (Arts. 3(13), 12, 22) -/

/-- Art. 12, Art. 22: an application with its price per additional unit and its volume. -/
structure Bid where
  /-- Identifier of the application. -/
  id : Nat
  /-- Art. 3(16): price per additional unit (kWh or kW) offered. -/
  price : Nat
  /-- Art. 22(1): volume offered (kWh or kW). -/
  volume : Nat
  deriving DecidableEq, Repr

/-- Art. 3(16), (17): pricing rule. -/
inductive Pricing where
  /-- Art. 3(16): each applicant receives its own price. -/
  | payAsBid
  /-- Art. 3(17): all receive the price at the point of clearing. -/
  | payAsClear
  deriving DecidableEq, Repr

/-- Art. 22(1) to (3): what the award procedure is defined in. -/
inductive Target where
  /-- Art. 22(2): a target volume of capacity (kW) or energy (kWh). -/
  | volume (v : Nat)
  /-- Art. 22(3): a maximum budget (EUR). -/
  | budget (b : Nat)
  deriving DecidableEq, Repr

/-- Arts. 9, 22: one grant award procedure. -/
structure Call where
  /-- Art. 3(13), Art. 9: ceiling price per kWh or kW. -/
  ceiling : Nat
  /-- Art. 22: volume or budget, fixed in advance (Art. 22(4)). -/
  target : Target
  /-- Art. 3(16), (17): pricing rule. -/
  pricing : Pricing
  deriving Repr

/-- Art. 3(13), Art. 12(2): bids at or below the ceiling, from the lowest to the highest price
    (stable for equal prices). -/
def ranked (ceiling : Nat) (bids : List Bid) : List Bid :=
  (bids.filter fun b => decide (b.price ≤ ceiling)).mergeSort
    fun a b => decide (a.price ≤ b.price)

/-- Art. 12(2): the ranking runs from the lowest to the highest price. -/
theorem ranked_sorted (c : Nat) (bids : List Bid) :
    (ranked c bids).Pairwise fun a b => a.price ≤ b.price := by
  have h := List.pairwise_mergeSort (le := fun a b : Bid => decide (a.price ≤ b.price))
    (by intro a b c h1 h2; simp at *; omega) (by intro a b; simp; omega)
    (bids.filter fun b => decide (b.price ≤ c))
  exact h.imp (by intro a b hab; simpa using hab)

/-- Art. 3(13): every ranked bid is at or below the ceiling price, and was submitted. -/
theorem mem_ranked {c : Nat} {bids : List Bid} {b : Bid} (h : b ∈ ranked c bids) :
    b ∈ bids ∧ b.price ≤ c := by
  simp [ranked, List.mem_mergeSort] at h; exact h

/-- Art. 22(2): award in rank order until the remaining volume `rem` is reached; the marginal
    bid gets the remaining volume. -/
def awardByVolume (rem : Nat) : List Bid → List (Bid × Nat)
  | [] => []
  | b :: bs => (b, min b.volume rem) :: awardByVolume (rem - min b.volume rem) bs

/-- Art. 22(3): award in rank order until the remaining budget `rem` is depleted, costed at the
    bid price. -/
def awardByBudget (rem : Nat) : List Bid → List (Bid × Nat)
  | [] => []
  | b :: bs =>
    let q := if b.price = 0 then b.volume else min b.volume (rem / b.price)
    (b, q) :: awardByBudget (rem - q * b.price) bs

/-- Art. 22: the awards of a call: bids ranked under Art. 12(2), then volume or budget. -/
def Call.awards (c : Call) (bids : List Bid) : List (Bid × Nat) :=
  match c.target with
  | .volume v => awardByVolume v (ranked c.ceiling bids)
  | .budget b => awardByBudget b (ranked c.ceiling bids)

/-- Total awarded volume. -/
def awardedVolume (a : List (Bid × Nat)) : Nat := (a.map fun x => x.2).sum

/-- Art. 3(16): total grant at pay-as-bid. -/
def payAsBidCost (a : List (Bid × Nat)) : Nat := (a.map fun x => x.1.price * x.2).sum

/-- Art. 3(17): clearing price, the highest price that receives an award. -/
def clearingPrice (a : List (Bid × Nat)) : Nat :=
  (a.map fun x => if 0 < x.2 then x.1.price else 0).foldl max 0

/-- Art. 3(17): total grant at pay-as-clear. -/
def payAsClearCost (a : List (Bid × Nat)) : Nat := clearingPrice a * awardedVolume a

/-- Art. 3(16), (17): total grant of a call under its pricing rule. -/
def Call.cost (c : Call) (bids : List Bid) : Nat :=
  match c.pricing with
  | .payAsBid => payAsBidCost (c.awards bids)
  | .payAsClear => payAsClearCost (c.awards bids)

/-- Art. 22(2): the awarded volume is the target volume, or all that is offered if less. -/
theorem awardByVolume_total (r : Nat) (bs : List Bid) :
    awardedVolume (awardByVolume r bs) = min r (bs.map fun b => b.volume).sum := by
  induction bs generalizing r with
  | nil => simp [awardByVolume, awardedVolume]
  | cons b bs ih =>
    have := ih (r - min b.volume r)
    simp only [awardedVolume] at this ⊢
    simp only [awardByVolume, List.map_cons, List.sum_cons, this]
    omega

/-- Art. 22(2): the target volume is never exceeded. -/
theorem awardByVolume_le (r : Nat) (bs : List Bid) : awardedVolume (awardByVolume r bs) ≤ r := by
  rw [awardByVolume_total]; exact Nat.min_le_left _ _

/-- Art. 22(3): the budget is never exceeded (pay-as-bid costing). -/
theorem awardByBudget_le (r : Nat) (bs : List Bid) : payAsBidCost (awardByBudget r bs) ≤ r := by
  induction bs generalizing r with
  | nil => simp [awardByBudget, payAsBidCost]
  | cons b bs ih =>
    simp only [payAsBidCost] at ih ⊢
    simp only [awardByBudget, List.map_cons, List.sum_cons]
    have hq : (if b.price = 0 then b.volume else min b.volume (r / b.price)) * b.price ≤ r := by
      split
      · simp [*]
      · calc min b.volume (r / b.price) * b.price ≤ r / b.price * b.price :=
              Nat.mul_le_mul_right _ (Nat.min_le_right _ _)
          _ ≤ r := Nat.div_mul_le_self r b.price
    have := ih (r - (if b.price = 0 then b.volume else min b.volume (r / b.price)) * b.price)
    rw [Nat.mul_comm b.price] ; omega

/-- Art. 22: an award only goes to a bid of the ranked list. -/
theorem mem_awardByVolume {r : Nat} {bs : List Bid} {x : Bid × Nat}
    (h : x ∈ awardByVolume r bs) : x.1 ∈ bs := by
  induction bs generalizing r with
  | nil => simp [awardByVolume] at h
  | cons b bs ih =>
    simp only [awardByVolume, List.mem_cons] at h
    rcases h with h | h
    · simp [h]
    · exact List.mem_cons_of_mem _ (ih h)

/-- Art. 3(13), Art. 22(2): in a volume-defined call no application above the ceiling price
    receives an award, and the target volume is respected. -/
theorem volumeCall_sound (c : Call) (v : Nat) (hc : c.target = .volume v) (bids : List Bid) :
    awardedVolume (c.awards bids) ≤ v ∧
      ∀ x ∈ c.awards bids, x.1 ∈ bids ∧ x.1.price ≤ c.ceiling := by
  simp only [Call.awards, hc]
  exact ⟨awardByVolume_le _ _, fun x hx => mem_ranked (mem_awardByVolume hx)⟩

/-- Clearing price as a maximum: no awarded price exceeds it. -/
private theorem foldl_max_ge (l : List Nat) (a : Nat) : a ≤ l.foldl max a ∧
    ∀ x ∈ l, x ≤ l.foldl max a := by
  induction l generalizing a with
  | nil => simp
  | cons y ys ih =>
    obtain ⟨h1, h2⟩ := ih (max a y)
    refine ⟨by simp only [List.foldl_cons]; omega, ?_⟩
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · simp only [List.foldl_cons]; omega
    · exact h2 x hx

/-- Art. 3(16), (17): pay-as-clear never costs less than pay-as-bid for the same awards. -/
theorem payAsBid_le_payAsClear (a : List (Bid × Nat)) : payAsBidCost a ≤ payAsClearCost a := by
  unfold payAsClearCost payAsBidCost awardedVolume
  have hge : ∀ x ∈ a, 0 < x.2 → x.1.price ≤ clearingPrice a := by
    intro x hx hpos
    have := (foldl_max_ge (a.map fun x => if 0 < x.2 then x.1.price else 0) 0).2
      (if 0 < x.2 then x.1.price else 0) (List.mem_map.2 ⟨x, hx, rfl⟩)
    simpa [hpos, clearingPrice] using this
  generalize clearingPrice a = p at hge
  induction a with
  | nil => simp
  | cons y ys ih =>
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    have h1 : y.1.price * y.2 ≤ p * y.2 := by
      rcases Nat.eq_zero_or_pos y.2 with h | h
      · simp [h]
      · exact Nat.mul_le_mul_right _ (hge y (List.mem_cons_self ..) h)
    have h2 := ih (fun x hx hp => hge x (List.mem_cons_of_mem _ hx) hp)
    omega

/-! ## Combined funding (Art. 24) -/

/-- Art. 24: the funding of one project. -/
structure ProjectFunding where
  /-- Art. 24(2)(b), (d): total project cost (EUR). -/
  totalCost : Nat
  /-- Grant from the mechanism. -/
  mechanismGrant : Nat
  /-- Art. 24(2)(b): support from other Union instruments or programmes. -/
  otherUnion : Nat
  /-- Art. 24(2)(d): national support and public or private support from other sources. -/
  otherNational : Nat
  /-- Art. 24(1): national public mechanisms comply with State aid law. -/
  stateAidCompliant : Bool
  /-- Art. 24(1): the same costs are financed twice by the Union budget. -/
  doubleUnionFunding : Bool
  /-- Art. 24(2)(c): a national support scheme finances the same additional units. -/
  nationalSchemeSameUnits : Bool
  /-- Art. 24(2)(e): Union repayable support pre-finances the mechanism grant. -/
  prefinancesGrant : Bool
  /-- Art. 24(2)(f): the mechanism grant reimburses Union repayable support. -/
  grantReimbursesLoan : Bool
  deriving Repr

/-- Art. 24(2)(b): mechanism and other Union support do not exceed the total cost. -/
def ProjectFunding.unionWithinCost (p : ProjectFunding) : Bool :=
  decide (p.mechanismGrant + p.otherUnion ≤ p.totalCost)

/-- Art. 24(2)(d): all repayable and non-repayable support does not exceed the total cost. -/
def ProjectFunding.allWithinCost (p : ProjectFunding) : Bool :=
  decide (p.mechanismGrant + p.otherUnion + p.otherNational ≤ p.totalCost)

/-- Art. 24(1), (2)(b) to (f): the combination is lawful. -/
def ProjectFunding.lawful (p : ProjectFunding) : Bool :=
  p.stateAidCompliant && !p.doubleUnionFunding && p.unionWithinCost && !p.nationalSchemeSameUnits
    && p.allWithinCost && !p.prefinancesGrant && !p.grantReimbursesLoan

/-- Art. 24(2)(b), (d): the overall cap of point (d) implies the Union cap of point (b). -/
theorem allWithinCost_union (p : ProjectFunding) (h : p.allWithinCost = true) :
    p.unionWithinCost = true := by
  simp [ProjectFunding.allWithinCost, ProjectFunding.unionWithinCost] at *; omega

/-! ## Allocation of statistical benefits (Arts. 14(2), 26 to 28) -/

/-- `a * b / c ≤ a` when `b ≤ c`. -/
private theorem mul_div_le_left (a b c : Nat) (h : b ≤ c) : a * b / c ≤ a := by
  rcases Nat.eq_zero_or_pos c with rfl | hc
  · simp
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm c]; exact Nat.mul_le_mul_left _ h)

/-- Art. 26(5) and the model's reading: split `e` between contributors in proportion to their
    payments by cumulative rounding down; `acc` is the cumulative payment before the list. -/
def splitAux (e total acc : Nat) : List Nat → List Nat
  | [] => []
  | c :: cs => (e * (acc + c) / total - e * acc / total) :: splitAux e total (acc + c) cs

/-- Art. 26(5): proportional split of `e` between payments `cs`. -/
def proportionalSplit (e : Nat) (cs : List Nat) : List Nat := splitAux e cs.sum 0 cs

/-- The cumulative split telescopes. -/
theorem splitAux_sum (e t acc : Nat) (cs : List Nat) :
    (splitAux e t acc cs).sum = e * (acc + cs.sum) / t - e * acc / t := by
  induction cs generalizing acc with
  | nil => simp [splitAux]
  | cons c cs ih =>
    simp only [splitAux, List.sum_cons, ih]
    have m1 : e * acc / t ≤ e * (acc + c) / t :=
      Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.le_add_right _ _))
    have m2 : e * (acc + c) / t ≤ e * (acc + c + cs.sum) / t :=
      Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.le_add_right _ _))
    rw [show acc + (c + cs.sum) = acc + c + cs.sum by omega]
    omega

/-- Art. 26(5), Art. 28(2): the proportional split hands out exactly `e` when someone paid,
    and nothing otherwise. -/
theorem proportionalSplit_sum (e : Nat) (cs : List Nat) :
    (proportionalSplit e cs).sum = if cs.sum = 0 then 0 else e := by
  unfold proportionalSplit
  rw [splitAux_sum]
  split
  · simp [*]
  · simp only [Nat.zero_add, Nat.mul_zero, Nat.zero_div, Nat.sub_zero]
    exact Nat.mul_div_cancel e (by omega)

/-- Arts. 26, 27: the facts of one installation (or call) for one production year. -/
structure ProjectYear where
  /-- Art. 14(2), Art. 28(2): energy actually generated in the year (kWh). -/
  energy : Nat
  /-- Art. 26(1), (5): payments of each contributing Member State financing the grants (EUR). -/
  contributions : List Nat
  /-- Art. 26(2), (4): Union funds and private contributions financing the grants (EUR). -/
  otherFunds : Nat
  /-- Art. 2(2): the function the grants were made under. -/
  function : MechanismFunction
  /-- Art. 27(6): whether the host is a Member State or a third country. -/
  host : Host
  /-- Art. 27(2): whether the year is within the period set in the call. -/
  inPeriod : Bool
  /-- Art. 27(3), (4): contributing share set in the call (bp, capped at 100 %). -/
  contributingBp : Nat
  deriving Repr

/-- The resulting statistical allocation of one production year. -/
structure Allocation where
  /-- Art. 26(1), (5), Art. 27(3): energy for each contributing Member State, in the order of
      `contributions`. -/
  contributors : List Nat
  /-- Art. 26(3), Art. 27(2), (3)(b): energy for the host. -/
  host : Nat
  /-- Art. 26(2), (4): energy counted only towards the Union target, accounted separately. -/
  unionOnly : Nat
  deriving DecidableEq, Repr

namespace ProjectYear

/-- Art. 26(1), (5): total Member State payments. -/
def msPayments (p : ProjectYear) : Nat := p.contributions.sum

/-- Art. 26(5): energy financed by Member State payments, pro rata, rounded down. -/
def msEnergy (p : ProjectYear) : Nat := p.energy * p.msPayments / (p.msPayments + p.otherFunds)

/-- Art. 26(2), (4): energy financed by Union funds or private contributions. -/
def otherEnergy (p : ProjectYear) : Nat := p.energy - p.msEnergy

/-- Art. 27(2), (3), (4), (6): contributing share that applies this year (bp). -/
def effectiveContributingBp (p : ProjectYear) : Nat :=
  if !p.inPeriod then 0
  else match p.host with
    | .thirdCountry => full
    | .memberState _ => min p.contributingBp full

/-- Art. 27(3)(a): energy for the contributing Member States together. -/
def contributingEnergy (p : ProjectYear) : Nat := p.msEnergy * p.effectiveContributingBp / full

/-- Art. 26(3): host share of the Union or privately funded energy (enabling function, host
    Member State only). -/
def hostFromOther (p : ProjectYear) : Nat :=
  match p.function, p.host with
  | .enabling, .memberState _ => p.otherEnergy * hostBp (min p.contributingBp full) / full
  | _, _ => 0

/-- Arts. 26 and 27: the allocation of the year. -/
def allocate (p : ProjectYear) : Allocation where
  contributors := proportionalSplit p.contributingEnergy p.contributions
  host := (p.msEnergy - p.contributingEnergy) + p.hostFromOther
  unionOnly := p.otherEnergy - p.hostFromOther

/-- Art. 26(5): the Member State funded part never exceeds the energy generated. -/
theorem msEnergy_le (p : ProjectYear) : p.msEnergy ≤ p.energy :=
  mul_div_le_left _ _ _ (Nat.le_add_right _ _)

/-- Art. 27(4), (6): the contributing share never exceeds 100 %. -/
theorem effectiveContributingBp_le (p : ProjectYear) : p.effectiveContributingBp ≤ full := by
  unfold effectiveContributingBp
  split
  · simp [full]
  · split
    · exact Nat.le_refl _
    · exact Nat.min_le_right _ _

/-- Art. 27(3): the contributing part is a part of the Member State funded energy. -/
theorem contributingEnergy_le (p : ProjectYear) : p.contributingEnergy ≤ p.msEnergy :=
  mul_div_le_left _ _ _ p.effectiveContributingBp_le

/-- Art. 26(3): the host share of the Union or privately funded energy is a part of it. -/
theorem hostFromOther_le (p : ProjectYear) : p.hostFromOther ≤ p.otherEnergy := by
  unfold hostFromOther
  split
  · exact mul_div_le_left _ _ _ (by simp [hostBp, full])
  · exact Nat.zero_le _

/-- Art. 26(1): without Member State payments, nothing goes to contributing Member States. -/
theorem contributingEnergy_zero (p : ProjectYear) (h : p.msPayments = 0) :
    p.contributingEnergy = 0 := by
  simp [contributingEnergy, msEnergy, h]

/-- Art. 28(2), second sentence, Art. 14(2): the statistical benefits attributed (to
    contributing Member States, to the host and to the Union target alone) add up exactly to
    the energy actually generated. -/
theorem allocate_total (p : ProjectYear) :
    p.allocate.contributors.sum + p.allocate.host + p.allocate.unionOnly = p.energy := by
  simp only [allocate]
  rw [proportionalSplit_sum]
  have h1 := p.msEnergy_le
  have h2 := p.contributingEnergy_le
  have h3 := p.hostFromOther_le
  have h4 : p.contributions.sum = 0 → p.contributingEnergy = 0 := p.contributingEnergy_zero
  unfold otherEnergy at h3 ⊢
  split <;> simp_all <;> omega

/-- Art. 26(1): with grants financed exclusively by Member State payments the whole energy is
    Member State funded and nothing is left for the Union target alone. -/
theorem exclusivelyMS_noUnionOnly (p : ProjectYear) (h : p.otherFunds = 0)
    (hpos : 0 < p.msPayments) : p.msEnergy = p.energy ∧ p.allocate.unionOnly = 0 := by
  have hm : p.msEnergy = p.energy := by
    unfold msEnergy
    rw [h, Nat.add_zero]
    exact Nat.mul_div_cancel _ hpos
  refine ⟨hm, ?_⟩
  simp [allocate, otherEnergy, hm]

/-- Art. 26(2): with grants financed exclusively by Union funds or private contributions no
    energy goes to contributing Member States, and under the gap filling function all of it
    counts only towards the Union target. -/
theorem exclusivelyOther (p : ProjectYear) (h : p.msPayments = 0) :
    p.allocate.contributors.sum = 0 ∧
      (p.function = .gapFilling → p.allocate.unionOnly = p.energy) := by
  have hm : p.msEnergy = 0 := by simp [msEnergy, h]
  refine ⟨?_, fun hf => ?_⟩
  · simp only [allocate]; rw [proportionalSplit_sum]
    simp [contributingEnergy, hm]
  · simp [allocate, otherEnergy, hostFromOther, hm, hf]

/-- Art. 27(2), second sentence: after the period set in the call the contributing Member
    States receive nothing and the host keeps all the Member State funded energy. -/
theorem afterPeriod (p : ProjectYear) (h : p.inPeriod = false) :
    p.allocate.contributors.sum = 0 ∧ p.allocate.host = p.msEnergy + p.hostFromOther := by
  have hc : p.contributingEnergy = 0 := by
    simp [contributingEnergy, effectiveContributingBp, h]
  simp only [allocate]; rw [proportionalSplit_sum]
  simp [hc]

/-- Art. 27(6): with a third country host, during the period the contributing Member States
    receive all the Member State funded energy and the host nothing. -/
theorem thirdCountry_all_to_contributors (p : ProjectYear) (h : p.host = .thirdCountry)
    (hp : p.inPeriod = true) : p.contributingEnergy = p.msEnergy ∧ p.allocate.host = 0 := by
  have hc : p.contributingEnergy = p.msEnergy := by
    simp [contributingEnergy, effectiveContributingBp, h, hp, full]
  refine ⟨hc, ?_⟩
  simp [allocate, hc, hostFromOther, h]

/-- Art. 27(3): with a host Member State, within the period and under the default split, the
    contributing Member States together receive 80 % (rounded down) of the Member State funded
    energy, and the host the rest. -/
theorem default_split (p : ProjectYear) (m : Renewables.MemberState) (h : p.host = .memberState m)
    (hp : p.inPeriod = true) (hd : p.contributingBp = defaultContributingBp)
    (hpos : 0 < p.msPayments) :
    p.allocate.contributors.sum = p.msEnergy * 8000 / 10000 ∧
      p.msEnergy - p.contributingEnergy = p.msEnergy - p.msEnergy * 8000 / 10000 := by
  have hc : p.contributingEnergy = p.msEnergy * 8000 / 10000 := by
    simp [contributingEnergy, effectiveContributingBp, h, hp, hd, defaultContributingBp, full]
  simp only [allocate]; rw [proportionalSplit_sum]
  have : p.contributions.sum ≠ 0 := by unfold msPayments at hpos; omega
  simp [this, hc]

/-- Art. 27(4): a higher contributing share never gives the contributing Member States less. -/
theorem contributingEnergy_mono (p : ProjectYear) (b : Nat) (hb : p.contributingBp ≤ b) :
    p.contributingEnergy ≤ ({ p with contributingBp := b } : ProjectYear).contributingEnergy := by
  unfold contributingEnergy effectiveContributingBp msEnergy msPayments
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  split
  · exact Nat.le_refl _
  · split <;> simp_all <;> omega

/-- Art. 14(2), first sentence: statistical benefits follow the actual production: an
    installation that produces less never yields more Member State funded energy. -/
theorem msEnergy_mono_energy (p : ProjectYear) (e : Nat) (he : e ≤ p.energy) :
    ({ p with energy := e } : ProjectYear).msEnergy ≤ p.msEnergy := by
  unfold msEnergy msPayments
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ he)

end ProjectYear

/-! ## Link with Directive 2018/2001, Art. 7 -/

/-- Art. 26(1), Art. 27 and Art. 7(5), second subparagraph, of Directive 2018/2001: the
    contributing share is booked as received by the contributing Member State. -/
def creditContributor (s : Renewables.ShareInputs) (x : Nat) : Renewables.ShareInputs :=
  { s with transfersIn := s.transfersIn + x }

/-- Art. 27 and Art. 7(5), second subparagraph, of Directive 2018/2001: the same amount is
    booked as transferred out by the host Member State. -/
def debitHost (s : Renewables.ShareInputs) (x : Nat) : Renewables.ShareInputs :=
  { s with transfersOut := s.transfersOut + x }

/-- Art. 26(1), Art. 27 and Art. 7 of Directive 2018/2001: statistical sharing is zero-sum: as
    long as the host's renewable energy covers what it gives away, the sum of the two Member
    States' renewable energy (Art. 7(1)) is unchanged. -/
theorem sharing_zero_sum (h c : Renewables.ShareInputs) (x : Nat)
    (hh : h.transfersOut + x ≤ Renewables.renewableElectricity h + h.heatingCooling + h.transport
      + h.transfersIn)
    (hc : c.transfersOut ≤ Renewables.renewableElectricity c + c.heatingCooling + c.transport
      + c.transfersIn) :
    Renewables.renewableTotal (debitHost h x) + Renewables.renewableTotal (creditContributor c x)
      = Renewables.renewableTotal h + Renewables.renewableTotal c := by
  simp only [Renewables.renewableTotal, Renewables.renewableElectricity, debitHost,
    creditContributor] at *
  omega

/-- Art. 27 and Art. 7(5) of Directive 2018/2001: the contributing Member State's renewable
    energy rises by exactly the amount allocated to it. -/
theorem credit_adds (c : Renewables.ShareInputs) (x : Nat)
    (hc : c.transfersOut ≤ Renewables.renewableElectricity c + c.heatingCooling + c.transport
      + c.transfersIn) :
    Renewables.renewableTotal (creditContributor c x) = Renewables.renewableTotal c + x := by
  simp only [Renewables.renewableTotal, Renewables.renewableElectricity, creditContributor] at *
  omega

/-! ## Reporting dates (Arts. 28, 30) -/

/-- Art. 28(1): first report of production in year `y`, by 1 January of the following year. -/
def firstProductionReport (y : Nat) : Date := ⟨y + 1, 1, 1⟩

/-- Art. 28(1): second report of production in year `y`, by 1 July of the following year. -/
def secondProductionReport (y : Nat) : Date := ⟨y + 1, 7, 1⟩

/-- Art. 28(2): statistical benefits of year `y` communicated by 1 October of the following
    year. -/
def benefitsCommunication (y : Nat) : Date := ⟨y + 1, 10, 1⟩

/-- Art. 30(1), (2): yearly reports to the Energy Union Committee by 31 October of year `y`. -/
def annualReport (y : Nat) : Date := ⟨y, 10, 31⟩

/-- Art. 28 and Art. 30: for every production year the two production reports, the
    communication of the benefits and the Commission's annual report come in that order. -/
theorem reporting_order (y : Nat) :
    firstProductionReport y < secondProductionReport y ∧
      secondProductionReport y < benefitsCommunication y ∧
      benefitsCommunication y < annualReport (y + 1) := by
  unfold firstProductionReport secondProductionReport benefitsCommunication annualReport
  have hv : ∀ m d, 1 ≤ m → m ≤ 12 → 1 ≤ d → d ≤ 28 →
      (⟨y + 1, m, d⟩ : Date).Valid := by
    intro m d h1 h2 h3 h4
    show 1 ≤ y + 1 ∧ 1 ≤ m ∧ m ≤ 12 ∧ 1 ≤ d ∧ d ≤ daysInMonth (y + 1) m
    have : 28 ≤ daysInMonth (y + 1) m := by
      unfold daysInMonth
      repeat' split
      all_goals omega
    omega
  have hv31 : (⟨y + 1, 10, 31⟩ : Date).Valid := by
    show 1 ≤ y + 1 ∧ 1 ≤ 10 ∧ 10 ≤ 12 ∧ 1 ≤ 31 ∧ 31 ≤ daysInMonth (y + 1) 10
    simp [daysInMonth]
  have k : ∀ a b : Date, a.Valid → b.Valid → a.key < b.key → a < b :=
    fun a b ha hb h => Date.toDays_lt_of_key_lt ha hb h
  have v1 := hv 1 1 (by omega) (by omega) (by omega) (by omega)
  have v7 := hv 7 1 (by omega) (by omega) (by omega) (by omega)
  have v10 := hv 10 1 (by omega) (by omega) (by omega) (by omega)
  refine ⟨k _ _ v1 v7 ?_, k _ _ v7 v10 ?_, k _ _ v10 hv31 ?_⟩ <;> simp [Date.key] <;> omega

end EuLaw.Energy.RenewableFinancingMechanism
