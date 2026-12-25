import EuLawLean.Budget.FinancialRegulation

/-!
# Delegated Regulation (EU) 2019/715: the framework financial regulation for Union bodies

## Sources

* Commission Delegated Regulation (EU) 2019/715 of 18 December 2018 on the framework
  financial regulation for the bodies set up under the TFEU and Euratom Treaty and referred
  to in Article 70 of Regulation (EU, Euratom) 2018/1046 of the European Parliament and of the
  Council, C/2018/8599, OJ L 122, 10.5.2019, p. 1, CELEX 32019R0715, ELI
  <http://data.europa.eu/eli/reg_del/2019/715/oj>.
* Art. 5 lists the same nine budgetary principles as Art. 6(1) of the Financial Regulation;
  `Principle` is reused from `EuLaw.Budget.FinancialRegulation` (Regulation 2024/2509), as are
  `yearStart`, `yearEnd`, `balanced`, the Art. 11(2) quarter (`advanceCap`) and the provisional
  twelfths ceilings (`commitmentCap`, `monthlyPaymentCap`, `twelfthsAllowed`), whose wording
  in Art. 15(2) and (4) of this Regulation is the same, the statement of estimates of the
  Union body taking the place of the draft budget.
* Art. 3 applies Regulation (EEC, Euratom) No 1182/71 to the deadlines: the periods below use
  `EuLaw.Time.Reg1182_71.periodEnd`.

No judgment of the Court of Justice is cited. No pending proposal is modelled.

## Version used

The original text 32019R0715, read on EUR-Lex on 25 December 2026. The EUR-Lex page gives the
status "In force" and lists no consolidated version, so the original text is the text in force.

## Checked figures and rules

* Art. 1: Union bodies are set up under the TFEU or the Euratom Treaty, have legal personality
  and receive contributions charged to the Union budget; their own financial rules depart from
  this Regulation only where their specific needs so require and with the Commission's prior
  consent.
* Art. 9: financial year from 1 January to 31 December. Art. 11(1): commitment from 1 January
  once the budget is definitively adopted. Art. 11(2): from 15 October, advance commitments of
  routine administrative expenditure up to one quarter of the current year's line.
  Art. 109(3): advance payments from 1 December, outside the Art. 11(2) limit.
* Art. 12: carry-over by decision to the following year only, commitment up to 31 March
  (building projects 31 December), decision by 15 February; current payment appropriations
  are used before those carried over; automatic carry-over of assigned revenue; no carry-over
  of staff expenditure; non-differentiated appropriations paid until the end of the following
  year. Art. 13: conditions and automatic cancellation.
* Art. 15: provisional twelfths: one quarter plus one twelfth per month (commitments), one
  twelfth per month (payments), within the statement of estimates; up to four twelfths in
  total by the management board, indivisible; exceptionally beyond the preceding chapter
  within the overall total.
* Arts. 16 and 17: equilibrium, commitments within contribution plus revenue, no loans;
  positive budget result repaid to the Commission up to the contribution paid, the excess
  entered as revenue of the following year; negative result entered as payment appropriations;
  estimate of the result of year N - 1 by 31 January of year N. Art. 99(4): the budget result.
* Art. 20: external assigned revenue (points (a) to (g) of paragraph 2) and internal assigned
  revenue (points (a) to (f) of paragraph 3). Art. 22(2): donations of EUR 50 000 or more with
  a charge exceeding 10 % need prior authorisation, decided within two months, otherwise deemed
  accepted.
* Arts. 25(4) and 26: the director transfers between titles up to 10 % of the line (earlier
  transfers counted), between and within chapters without limit; beyond, the board has two
  weeks to oppose. Art. 34: other amendments need an amending budget.
* Art. 31: summary in the OJ within three months, publication on the website within four
  weeks, recipients by 30 June of the following year.
* Arts. 32 and 33: draft single programming document by 31 January of year N, multiannual
  programming for N + 1 to N + 3, Commission opinion by 1 July of year N, adoption by the
  board after the Commission's draft budget, definitive after the Union budget.
* Art. 38: establishment plan as an absolute limit; changes by up to 10 % of posts, not for
  grades AD 13 to AD 16, under three conditions.
* Arts. 39, 41, 42(3), 44, 45(7), (9), (11), 49, 50: the director is authorising officer;
  delegation to staff covered by the Staff Regulations, subdelegation with the director's
  explicit agreement; the competent authority on conflicts of interest; authorising officer
  and accounting officer segregated and mutually exclusive; verifier and ex post controller
  neither the same person nor subordinate; reply within a month; the six duties of the
  accounting officer, appointed by the board; trial balance signed within one month.
* Art. 47: supporting documents kept at least five years from the discharge, or until the end
  of the year following the closure of an operation.
* Art. 48(2): consolidated annual activity report by 1 July.
* Arts. 78 to 80: internal audit by the Commission's internal auditor, who is neither
  authorising officer nor accounting officer of the body or of the Commission; internal audit
  capability; reports public only after validation of the follow-up.
* Arts. 97 to 103: accounts; provisional accounts by 1 March, Court observations by 1 June,
  consolidation information by 15 June, final accounts by 1 July, OJ link by 15 November,
  reply to the Court by 30 September, report on budgetary and financial management by
  31 March.
* Arts. 104 to 106: external audit; discharge by the Parliament, on a recommendation from the
  Council, before 15 May of year N + 2 unless the constituent act provides otherwise.
* Arts. 112 to 114: new financial rules by 1 July 2019 or within six months; repeal of
  Delegated Regulation 1271/2013 from 1 January 2019 (its Arts. 32 and 47 until
  31 December 2019); entry into force on the day following publication (11 May 2019),
  application from 1 January 2019, Arts. 32 and 48 from 1 January 2020.

## Assumptions

* Regulation 2018/1046, to which this Regulation refers, was repealed and recast by Regulation
  (EU, Euratom) 2024/2509; references to it are read as references to the corresponding
  provisions of the recast, and the shared notions are taken from that module.
* Fixed calendar dates ("by 1 March", "before 15 May") are compared as such, without the
  Art. 3(4) extension of Regulation 1182/71, which concerns periods. "By" a date includes that
  date; "before 15 May" (Art. 105(1)) excludes it.
* Periods (two months, two weeks, three months, four weeks, one month, six months) run under
  Art. 3 of Regulation 1182/71 from the day of the triggering event, with a holiday list input.
* Art. 15(5): the overall total of the preceding year's budget "or" of the statement of
  estimates is read as two limits that both apply (the lower one binds).
* Art. 17(1): the repayment is capped by the contribution actually paid during the year.
* Art. 99(4): cancelled carry-overs from previous years increase the result, payments in
  excess of carried-over non-differentiated appropriations due to euro rates decrease it,
  exchange gains and losses are a signed input.
* Art. 47(2): for an operation not definitively closed the later of the two dates applies.
* Art. 112: a body in scope on the date of application must meet 1 July 2019; a body that
  comes within scope later has six months from that date.
* Amounts are in euro cents and posts are counted in whole numbers; 10 % limits are checked
  exactly by multiplication, without rounding.

Not modelled: Arts. 2, 4, 7 (contribution and grant agreements), 14, 18, 19, 21, 23, 24, 27
to 29, 30 except the segregation of tasks, 35 to 37, 40, 43, 51 to 77 (imprest accounts,
liability of financial actors, revenue and expenditure operations, mostly references to
Regulation 2018/1046), 81 to 96 (common rules, procurement, grants, prizes, experts), 100,
107, 108, 110, 111; the contents of the single programming document and of the reports beyond
their deadlines.
-/

namespace EuLaw.Budget.FrameworkFinancialRegulation

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 114, Art. 113 and Art. 112: dates -/

/-- Art. 114: publication in the Official Journal, OJ L 122, 10.5.2019. -/
def published : Date := ⟨2019, 5, 10⟩

/-- Art. 114, first paragraph: entry into force on the day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 114, first paragraph: 11 May 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 5, 11⟩ := by decide

/-- Art. 114, first paragraph: application from 1 January 2019. -/
def applicationDate : Date := ⟨2019, 1, 1⟩

/-- Art. 114, first paragraph: Arts. 32 and 48 apply from 1 January 2020. -/
def arts32And48From : Date := ⟨2020, 1, 1⟩

/-- Art. 114: the Regulation applies retroactively, from a date before its entry into force. -/
theorem application_before_entryIntoForce : applicationDate < entryIntoForce := by decide

/-- Art. 113: Delegated Regulation 1271/2013 is repealed with effect from 1 January 2019. -/
def repealOf1271 : Date := ⟨2019, 1, 1⟩

/-- Art. 113: Arts. 32 and 47 of Delegated Regulation 1271/2013 apply until 31 December 2019. -/
def old32And47Until : Date := ⟨2019, 12, 31⟩

/-- Arts. 113 and 114: the old rules on programming and the activity report stop the day
    before the new Arts. 32 and 48 apply, so there is no gap and no overlap. -/
theorem old_rules_hand_over : arts32And48From = old32And47Until.addDays 1 := by decide

/-- Art. 112: the day by which a Union body adopts its new financial rules: 1 July 2019, or
    six months from the day on which it comes within scope after the date of application
    (`joined`), under Art. 3 of Regulation 1182/71 (day number). -/
def newRulesDeadline (hol : List Date) (joined : Option Date) : Nat :=
  match joined with
  | none => (⟨2019, 7, 1⟩ : Date).toDays
  | some d => periodEnd hol d (.months 6)

/-! ## Art. 1: scope -/

/-- Art. 1, first paragraph: the facts that make a body a Union body. -/
structure Body where
  /-- Art. 1: set up by the Union under the TFEU or the Euratom Treaty. -/
  setUpUnderTreaties : Bool
  /-- Art. 1: has legal personality. -/
  legalPersonality : Bool
  /-- Art. 1: receives contributions charged to the Union budget. -/
  receivesUnionContribution : Bool
  deriving DecidableEq, Repr

/-- Art. 1, first paragraph: the body is a Union body within the meaning of the Regulation. -/
def Body.isUnionBody (b : Body) : Bool :=
  b.setUpUnderTreaties && b.legalPersonality && b.receivesUnionContribution

/-- Art. 1, second paragraph: the body's own financial rules may depart from this Regulation
    only where its specific needs so require and with the Commission's prior consent. -/
def departureAllowed (specificNeeds commissionPriorConsent : Bool) : Bool :=
  specificNeeds && commissionPriorConsent

/-- Art. 1: a body without contributions from the Union budget is outside the Regulation. -/
theorem no_contribution_outside (b : Body) (h : b.receivesUnionContribution = false) :
    b.isUnionBody = false := by
  simp [Body.isUnionBody, h]

/-- Art. 1, second paragraph: specific needs without the Commission's consent do not suffice. -/
theorem departure_needs_consent (n : Bool) : departureAllowed n false = false := by
  cases n <;> rfl

/-! ## Art. 5: budgetary principles -/

/-- Art. 5: the nine budgetary principles, in the order of the text (the same as Art. 6(1) of
    the Financial Regulation). -/
def principles : List FinancialRegulation.Principle :=
  [.unity, .budgetaryAccuracy, .annuality, .equilibrium, .unitOfAccount, .universality,
   .specification, .soundFinancialManagement, .transparency]

/-- Art. 5: the bodies follow exactly the principles of the Financial Regulation. -/
theorem principles_eq_financialRegulation : principles = FinancialRegulation.principles := rfl

/-! ## Arts. 6, 8 and 9: unity, budgetary accuracy and the financial year -/

/-- Art. 6(3): the sources of the appropriations authorised for the financial year. -/
inductive AppropriationSource where
  /-- Point (a): the annual contribution granted by the Union. -/
  | unionContribution
  /-- Point (b): own revenue (fees and charges and any other revenue). -/
  | ownRevenue
  /-- Point (c): financial contributions from the host Member State. -/
  | hostMemberState
  /-- Point (d): assigned revenue received during the financial year. -/
  | assignedRevenue
  /-- Point (e): appropriations carried over from preceding financial years. -/
  | carriedOver
  deriving DecidableEq, Repr

/-- Art. 6(4): fees and charges are assigned only in exceptional and duly justified cases
    provided for in the constituent act. -/
def feesMayBeAssigned (providedInConstituentAct exceptionalAndJustified : Bool) : Bool :=
  providedInConstituentAct && exceptionalAndJustified

/-- Art. 8(2): no expenditure committed or authorised beyond the authorised appropriations
    (cents). -/
def withinAppropriations (authorised alreadyUsed amount : Nat) : Bool :=
  alreadyUsed + amount ≤ authorised

/-- Art. 9: the first day of financial year `y` (1 January). -/
def yearStart (y : Nat) : Date := FinancialRegulation.yearStart y

/-- Art. 9: the last day of financial year `y` (31 December). -/
def yearEnd (y : Nat) : Date := FinancialRegulation.yearEnd y

/-- Art. 10(3) and (4): a legal commitment or payment of day `d` is booked to financial year
    `y` when it is made by 31 December of that year and not before 1 January. -/
def bookedToYear (y : Nat) (d : Date) : Bool :=
  decide (yearStart y ≤ d) && decide (d ≤ yearEnd y)

/-! ## Arts. 11 and 109(3): commitments and advance commitments -/

/-- Art. 11(1): appropriations may be committed on day `d` of year `y` once the budget has been
    definitively adopted, and not before 1 January. -/
def mayCommit (y : Nat) (budgetAdopted : Bool) (d : Date) : Bool :=
  budgetAdopted && decide (yearStart y ≤ d)

/-- Art. 11(2): advance commitments against year `y + 1` are possible as of 15 October of
    year `y`. -/
def advanceCommitmentFrom (y : Nat) : Date := ⟨y, 10, 15⟩

/-- Art. 11(2): the ceiling of advance commitments of routine administrative expenditure: one
    quarter of the appropriations decided by the management board on the line for the current
    year (cents, rounded down), the same quarter as Art. 11(2)(a) of the Financial Regulation. -/
def advanceCap (currentLine : Nat) : Nat :=
  FinancialRegulation.advanceCap .routineAdministrative currentLine

/-- Art. 11(2): an advance commitment on day `d` of year `y` is lawful: routine administrative
    expenditure approved in the last budget duly adopted, from 15 October, within the quarter
    (taking account of advance commitments already made on the line). -/
def advanceCommitmentLawful (y : Nat) (d : Date) (routineAdministrative approvedInLastBudget
    : Bool) (currentLine alreadyAdvanced amount : Nat) : Bool :=
  routineAdministrative && approvedInLastBudget && decide (advanceCommitmentFrom y ≤ d) &&
    decide (d ≤ yearEnd y) && decide (alreadyAdvanced + amount ≤ advanceCap currentLine)

/-- Art. 109(3): expenditure payable in advance under legal or contractual provisions may be
    paid from 1 December of year `y` against the appropriations of year `y + 1`. -/
def advancePaymentFrom (y : Nat) : Date := ⟨y, 12, 1⟩

/-- Art. 109(3): such a payment is lawful from 1 December, and the Art. 11(2) limit does not
    apply to it. -/
def advancePaymentLawful (y : Nat) (d : Date) (payableInAdvance : Bool) : Bool :=
  payableInAdvance && decide (advancePaymentFrom y ≤ d) && decide (d ≤ yearEnd y)

/-- Art. 11(2): the quarter never exceeds the current line. -/
theorem advanceCap_le (c : Nat) : advanceCap c ≤ c := by
  simp only [advanceCap, FinancialRegulation.advanceCap]; omega

/-- Art. 11(2): an advance commitment made on 14 October is too early. -/
theorem advance_14_october_too_early (r a : Bool) (c u x : Nat) :
    advanceCommitmentLawful 2026 ⟨2026, 10, 14⟩ r a c u x = false := by
  have h : ¬ (advanceCommitmentFrom 2026 ≤ (⟨2026, 10, 14⟩ : Date)) := by decide
  simp [advanceCommitmentLawful, h]

/-! ## Arts. 12 and 13: cancellation and carry-over -/

/-- Art. 12(2), first subparagraph: the carry-overs decided under Art. 12(3). -/
inductive CarryOver where
  /-- Point (a): commitment appropriations and non-differentiated appropriations whose
      preparatory stages are mostly completed by 31 December; `building` for
      non-differentiated appropriations related to building projects. -/
  | preparatoryStages (building : Bool)
  /-- Point (b): payment appropriations needed to cover existing or carried-over
      commitments where the following year's payment appropriations are insufficient. -/
  | coverCommitments
  deriving DecidableEq, Repr

/-- Art. 12(2)(a) and Art. 13(2): the last day on which appropriations of year `y` carried
    over may be committed; `none` for point (b), which sets no commitment deadline. -/
def CarryOver.commitUntil (y : Nat) : CarryOver → Option Date
  | .preparatoryStages false => some ⟨y + 1, 3, 31⟩
  | .preparatoryStages true => some ⟨y + 1, 12, 31⟩
  | .coverCommitments => none

/-- Art. 12(3): the management board (or the executive board where the constituent act allows
    it) decides on carry-overs by 15 February of the following year. -/
def decisionDeadline (y : Nat) : Date := ⟨y + 1, 2, 15⟩

/-- Art. 12(3): a carry-over decision on appropriations of year `y` is in time. -/
def decisionInTime (y : Nat) (decided : Date) : Bool := decided ≤ decisionDeadline y

/-- Art. 12(5): staff expenditure (remuneration and allowances of staff subject to the Staff
    Regulations) is never carried over. Art. 13(1): point (a) appropriations are carried over
    only if the commitment could not be made by 31 December for reasons not attributable to
    the authorising officer and the preparatory stages make commitment by the deadline
    reasonably expected. -/
def carryOverAllowed (c : CarryOver) (staffExpenditure notAttributableToAO
    reasonablyExpected : Bool) : Bool :=
  !staffExpenditure &&
    match c with
    | .preparatoryStages _ => notAttributableToAO && reasonablyExpected
    | .coverCommitments => true

/-- Art. 13(2): appropriations carried over under point (a) and not committed by the deadline
    are automatically cancelled; `committed` is the day of commitment, if any. -/
def automaticallyCancelled (y : Nat) (building : Bool) (committed : Option Date) : Bool :=
  match (CarryOver.preparatoryStages building).commitUntil y, committed with
  | some lim, some d => decide (lim < d)
  | some _, none => true
  | none, _ => false

/-- Art. 12(2), second subparagraph: a payment is charged first to the current year's payment
    appropriations; carried-over appropriations are used only once those are exhausted.
    Returns the part charged to the current year and the part charged to the carry-over. -/
def chargePayment (currentLeft amount : Nat) : Nat × Nat :=
  (min currentLeft amount, amount - min currentLeft amount)

/-- Art. 12(4): the automatic carry-overs. -/
inductive AutomaticCarryOver where
  /-- Point (a): internal assigned revenue; `buildings` for revenue from lettings and the sale
      of buildings and land (Art. 20(3)(e)), carried over until fully used. -/
  | internalAssigned (buildings : Bool)
  /-- Point (b): external assigned revenue, used until the programme or action is carried
      out or carried over to the succeeding one. -/
  | externalAssigned
  deriving DecidableEq, Repr

/-- Art. 12(4)(a): the last day on which automatically carried-over appropriations of year `y`
    may be committed; `none` where the text sets no calendar deadline. -/
def AutomaticCarryOver.usableUntil (y : Nat) : AutomaticCarryOver → Option Date
  | .internalAssigned false => some ⟨y + 1, 12, 31⟩
  | .internalAssigned true | .externalAssigned => none

/-- Art. 12(6): non-differentiated appropriations legally committed by the end of year `y` are
    paid until the end of the following year. -/
def nonDifferentiatedPayableUntil (y : Nat) : Date := ⟨y + 1, 12, 31⟩

/-- Art. 12(2), second subparagraph: the carry-over is touched only when the current year's
    appropriations are exhausted. -/
theorem carriedOver_only_when_exhausted (c a : Nat) (h : 0 < (chargePayment c a).2) :
    (chargePayment c a).1 = c := by
  simp only [chargePayment] at *; omega

/-- Art. 12(2), second subparagraph: the whole payment is charged, nothing more. -/
theorem chargePayment_sum (c a : Nat) : (chargePayment c a).1 + (chargePayment c a).2 = a := by
  simp only [chargePayment]; omega

/-- Art. 12(5): staff expenditure is never carried over by decision. -/
theorem no_staff_carryOver (c : CarryOver) (x y : Bool) :
    carryOverAllowed c true x y = false := rfl

/-- Arts. 12(2)(a) and 12(3): the carry-over decision precedes the end of the commitment
    window (compared by calendar key). -/
theorem decision_before_commitUntil (y : Nat) (b : Bool) :
    ∃ lim, (CarryOver.preparatoryStages b).commitUntil y = some lim ∧
      (decisionDeadline y).key < lim.key := by
  cases b
  · exact ⟨_, rfl, by show (y + 1) * 10000 + 2 * 100 + 15 < (y + 1) * 10000 + 3 * 100 + 31
                      omega⟩
  · exact ⟨_, rfl, by show (y + 1) * 10000 + 2 * 100 + 15 < (y + 1) * 10000 + 12 * 100 + 31
                      omega⟩

/-! ## Art. 15: late adoption of the budget -/

/-- Art. 15(2), first and second subparagraphs: the commitment ceiling of a chapter: one
    quarter of the preceding year's chapter (as voted and amended, after transfers, Art. 15(3))
    plus one twelfth per elapsed month, within the chapter of the statement of estimates. -/
def commitmentCap (previous estimate monthsElapsed : Nat) : Nat :=
  FinancialRegulation.commitmentCap previous estimate monthsElapsed

/-- Art. 15(2), third subparagraph: the monthly payment ceiling of a chapter: one twelfth of
    the preceding year's chapter, not above one twelfth of the statement of estimates. -/
def monthlyPaymentCap (previous estimate : Nat) : Nat :=
  FinancialRegulation.monthlyPaymentCap previous estimate

/-- Art. 15(4): the management board, at the director's request and where continuity so
    requires, authorises additional whole twelfths (indivisible, so counted in `Nat`), up to a
    total of four, except in duly justified cases. -/
def additionalTwelfthsLawful (directorRequest continuityNeeds : Bool) (total : Nat)
    (dulyJustified : Bool) : Bool :=
  directorRequest && continuityNeeds && FinancialRegulation.twelfthsAllowed total dulyJustified

/-- Art. 15(5): beyond four twelfths, the management board may exceptionally exceed the
    preceding chapter, but never the overall total of the preceding year's budget or of the
    statement of estimates (both limits read as applying). -/
def beyondChapterLawful (directorRequest : Bool) (totalSpent previousBudgetTotal
    estimateTotal : Nat) : Bool :=
  directorRequest && decide (totalSpent ≤ min previousBudgetTotal estimateTotal)

/-- Art. 15(2): the commitment ceiling never exceeds the statement of estimates. -/
theorem commitmentCap_le_estimate (p e m : Nat) : commitmentCap p e m ≤ e :=
  FinancialRegulation.commitmentCap_le_draft p e m

/-- Art. 15(2): the commitment ceiling grows with the months elapsed. -/
theorem commitmentCap_mono (p e : Nat) {m n : Nat} (h : m ≤ n) :
    commitmentCap p e m ≤ commitmentCap p e n :=
  FinancialRegulation.commitmentCap_mono p e h

/-- Art. 15(4): five twelfths need a duly justified case. -/
theorem five_twelfths_need_justification :
    additionalTwelfthsLawful true true 5 false = false := rfl

/-! ## Arts. 16, 17 and 99(4): equilibrium and the budget result -/

/-- Art. 16(1): revenue and payment appropriations are in balance (cents). -/
def balanced (revenue paymentAppropriations : Nat) : Bool :=
  FinancialRegulation.balanced revenue paymentAppropriations

/-- Art. 16(2): commitment appropriations do not exceed the Union contribution plus own revenue
    and other revenue of Art. 6. Art. 16(4): no loans within the budget. -/
def equilibriumRespected (commitments contribution ownRevenue otherRevenue : Nat)
    (loansRaised : Bool) : Bool :=
  decide (commitments ≤ contribution + ownRevenue + otherRevenue) && !loansRaised

/-- Art. 99(4): the inputs of the budget result of a financial year (cents). -/
structure ResultInputs where
  /-- Art. 99(4)(a): all revenue collected in respect of the year. -/
  revenueCollected : Nat
  /-- Art. 99(4)(b): payments made against the year's appropriations. -/
  payments : Nat
  /-- Art. 99(4)(b): appropriations of the same year carried over. -/
  carriedOver : Nat
  /-- Art. 99(4), second subparagraph: net amount of earlier carry-overs cancelled. -/
  cancelledCarryOvers : Nat
  /-- Art. 99(4), second subparagraph, point (a): payments in excess of carried-over
      non-differentiated appropriations as a result of changes in euro rates. -/
  excessPaymentsFx : Nat
  /-- Art. 99(4), second subparagraph, point (b): exchange gains (positive) or losses. -/
  exchangeBalance : Int
  deriving DecidableEq, Repr

/-- Art. 99(4): the budget result (signed, cents). -/
def ResultInputs.result (r : ResultInputs) : Int :=
  (r.revenueCollected : Int) - (r.payments + r.carriedOver : Nat) + r.cancelledCarryOvers
    - r.excessPaymentsFx + r.exchangeBalance

/-- Art. 17: what happens to the budget result of year `N`. -/
structure ResultAllocation where
  /-- Art. 17(1): repaid to the Commission. -/
  repaid : Nat
  /-- Art. 17(1): entered as revenue in the budget of year `N + 1`. -/
  revenueNextYear : Nat
  /-- Art. 17(3): entered as payment appropriations in the budget of year `N + 1` (or offset
      against later positive results). -/
  paymentAppropriationsNextYear : Nat
  deriving DecidableEq, Repr

/-- Art. 17(1) and (3): a positive result is repaid to the Commission up to the contribution
    paid during the year, the excess being revenue of the following year; a negative result is
    entered as payment appropriations of the following year. -/
def allocate (result : Int) (contributionPaid : Nat) : ResultAllocation :=
  if result ≥ 0 then
    ⟨min result.toNat contributionPaid, result.toNat - min result.toNat contributionPaid, 0⟩
  else ⟨0, 0, result.natAbs⟩

/-- Art. 17(1), third subparagraph: the difference between the contribution entered in the
    budget and that actually paid is cancelled. -/
def cancelledContribution (entered paid : Nat) : Nat := entered - paid

/-- Art. 17(4), second subparagraph: the estimate of the result of year `N - 1` is provided by
    31 January of year `N`. -/
def resultEstimateDeadline (n : Nat) : Date := ⟨n, 1, 31⟩

/-- Art. 17(1): a positive result is fully allocated, between repayment and next year's
    revenue. -/
theorem allocate_positive (r : Nat) (c : Nat) :
    (allocate r c).repaid + (allocate r c).revenueNextYear = r := by
  simp [allocate]; omega

/-- Art. 17(1): the repayment never exceeds the contribution paid. -/
theorem repaid_le_contribution (r : Int) (c : Nat) : (allocate r c).repaid ≤ c := by
  unfold allocate; split <;> simp <;> omega

/-! ## Arts. 20 and 22: assigned revenue and donations -/

/-- Art. 20(2) and (3): the sources of assigned revenue. -/
inductive AssignedRevenue where
  /-- Art. 20(2)(a): contributions of Member States and third countries under an agreement. -/
  | memberStateOrThirdCountryAgreement
  /-- Art. 20(2)(b): contributions from international organisations. -/
  | internationalOrganisation
  /-- Art. 20(2)(c): earmarked revenue (foundations, subsidies, gifts, bequests). -/
  | earmarked
  /-- Art. 20(2)(d): other contributions from third countries or non-Union bodies. -/
  | otherThirdCountry
  /-- Art. 20(2)(e): revenue from agreements under Art. 7. -/
  | art7Agreement
  /-- Art. 20(2)(f): internal assigned revenue ancillary to points (a) to (c). -/
  | ancillaryInternal
  /-- Art. 20(2)(g): fees and charges of Art. 6(3). -/
  | feesAndCharges
  /-- Art. 20(3)(a): supplies to third parties at their request. -/
  | thirdPartySupplies
  /-- Art. 20(3)(b): repayment of amounts wrongly paid. -/
  | repayments
  /-- Art. 20(3)(c): supplies to Union institutions or other Union bodies. -/
  | unionSupplies
  /-- Art. 20(3)(d): insurance payments received. -/
  | insurance
  /-- Art. 20(3)(e): lettings and sale of buildings and land. -/
  | buildings
  /-- Art. 20(3)(f): subsequent reimbursement of taxes. -/
  | taxReimbursement
  deriving DecidableEq, Repr

/-- Art. 20(2) and (3): external (true) or internal (false) assigned revenue. -/
def AssignedRevenue.external : AssignedRevenue → Bool
  | .memberStateOrThirdCountryAgreement | .internationalOrganisation | .earmarked
  | .otherThirdCountry | .art7Agreement | .ancillaryInternal | .feesAndCharges => true
  | _ => false

/-- Art. 20(4) with Art. 12(4)(a) and (b): the automatic carry-over that applies. -/
def AssignedRevenue.carryOver (a : AssignedRevenue) : AutomaticCarryOver :=
  if a.external then .externalAssigned else .internalAssigned (a == .buildings)

/-- Art. 22(2): a donation of EUR 50 000 or more (cents) with a charge or obligation exceeding
    10 % of its value needs the prior authorisation of the board. -/
def donationNeedsAuthorisation (value charge : Nat) : Bool :=
  decide (5000000 ≤ value) && decide (value < charge * 10)

/-- Art. 22(2): the board decides within two months of the request (day number). -/
def donationDecisionDeadline (hol : List Date) (requested : Date) : Nat :=
  periodEnd hol requested (.months 2)

/-- Art. 22(2): the donation is accepted: no authorisation needed, authorised, or no decision
    by the end of the two months (deemed acceptance). `decision` is the day and content of
    the board's decision, if any. -/
def donationAccepted (hol : List Date) (value charge : Nat) (requested : Date)
    (decision : Option (Date × Bool)) : Bool :=
  if donationNeedsAuthorisation value charge then
    match decision with
    | some (d, ok) => if d.toDays ≤ donationDecisionDeadline hol requested then ok else true
    | none => true
  else true

/-- Art. 22(2): a charge of exactly 10 % of the value does not trigger authorisation
    ("exceeding"), whatever the value. -/
theorem ten_percent_exactly (v : Nat) : donationNeedsAuthorisation (10 * v) v = false := by
  simp [donationNeedsAuthorisation]; omega

/-- Art. 22(2): a donation below EUR 50 000 never needs authorisation. -/
theorem small_donation_free (v c : Nat) (h : v < 5000000) :
    donationNeedsAuthorisation v c = false := by
  simp [donationNeedsAuthorisation]; omega

/-! ## Arts. 25, 26, 34 and 38: transfers, amending budgets and the establishment plan -/

/-- Art. 26(1): the kinds of transfer. -/
inductive TransferKind where
  /-- Point (a): from one title to another. -/
  | betweenTitles
  /-- Point (b): from one chapter to another. -/
  | betweenChapters
  /-- Point (b): within a chapter. -/
  | withinChapter
  deriving DecidableEq, Repr

/-- Arts. 25(3), (4) and 26(1): the director alone may make the transfer; between titles, the
    sum of the transfers from the line (earlier ones included) is at most 10 % of the line's
    appropriations, including amending budgets. -/
def directorMayTransfer (k : TransferKind) (lineAppropriations earlier amount : Nat) : Bool :=
  match k with
  | .betweenTitles => decide ((earlier + amount) * 10 ≤ lineAppropriations)
  | .betweenChapters | .withinChapter => true

/-- Art. 26(2): the board has two weeks from the proposal to oppose (day number). -/
def oppositionDeadline (hol : List Date) (proposed : Date) : Nat :=
  periodEnd hol proposed (.weeks 2)

/-- Art. 26(2): a proposed transfer beyond the limit is adopted unless the board opposes it in
    time. -/
def proposedTransferAdopted (hol : List Date) (proposed : Date) (opposed : Option Date) : Bool :=
  match opposed with
  | some d => decide (oppositionDeadline hol proposed < d.toDays)
  | none => true

/-- Art. 34: an amendment needs an amending budget unless it is a transfer under Art. 26(1) or
    an establishment plan change under Art. 38(1). -/
def needsAmendingBudget (art26_1Transfer art38_1Change : Bool) : Bool :=
  !art26_1Transfer && !art38_1Change

/-- Art. 38(1), first subparagraph: the establishment plan is an absolute limit. -/
def appointmentAllowed (postsAuthorised postsFilled : Nat) : Bool := postsFilled < postsAuthorised

/-- Art. 38(1), second subparagraph: the management board may modify the plan by up to 10 % of
    posts authorised, not for grades AD 16 to AD 13, if (a) the volume of staff appropriations
    for a full year is not affected, (b) the total number of posts is not exceeded and (c) the
    body took part in the benchmarking exercise. -/
def planModificationLawful (authorised modified : Nat) (seniorGrades volumeUnaffected
    totalKept benchmarked : Bool) : Bool :=
  decide (modified * 10 ≤ authorised) && !seniorGrades && volumeUnaffected && totalKept &&
    benchmarked

/-- Art. 26(1)(a): transfers between titles are cumulative: an earlier transfer of 10 % leaves
    no room. -/
theorem titles_cumulative (line : Nat) :
    directorMayTransfer .betweenTitles (10 * line) line 1 = false := by
  simp [directorMayTransfer]; omega

/-- Art. 38(1): changes to posts of grades AD 13 to AD 16 are never left to the board. -/
theorem senior_grades_excluded (a m : Nat) (x y z : Bool) :
    planModificationLawful a m true x y z = false := by
  simp [planModificationLawful]

/-! ## Art. 31: transparency -/

/-- Art. 31(2): the summary of the budget (or amending budget) is published in the OJ within
    three months of adoption (day number). -/
def ojSummaryDeadline (hol : List Date) (adopted : Date) : Nat :=
  periodEnd hol adopted (.months 3)

/-- Art. 31(3): the budget is transmitted and published on the website within four weeks of
    adoption (day number). -/
def websiteDeadline (hol : List Date) (adopted : Date) : Nat :=
  periodEnd hol adopted (.weeks 4)

/-- Art. 31(4): information on recipients of funds committed in year `y` is published by
    30 June of year `y + 1`. -/
def recipientsDeadline (y : Nat) : Date := ⟨y + 1, 6, 30⟩

/-! ## Arts. 32 and 33: the budget procedure of the Union body -/

/-- Art. 32(1): the draft single programming document for year `n + 1` is sent by 31 January
    of year `n`. -/
def draftSPDDeadline (n : Nat) : Date := ⟨n, 1, 31⟩

/-- Art. 32(7): the Commission's opinion is sent by 1 July of year `n`. -/
def commissionOpinionDeadline (n : Nat) : Date := ⟨n, 7, 1⟩

/-- Art. 32(2): the multiannual programming sent in year `n` covers years `n + 1` to `n + 3`. -/
def multiannualYears (n : Nat) : List Nat := [n + 1, n + 2, n + 3]

/-- Arts. 32 and 33: the dated steps of the procedure for the budget of year `n + 1`. -/
structure Procedure where
  /-- Art. 32(1): year `n` in which the draft is sent. -/
  n : Nat
  /-- Art. 32(1): draft single programming document sent, endorsed by the board. -/
  draftSent : Date
  /-- Art. 32(7): Commission opinion received. -/
  opinion : Date
  /-- Art. 33(4): adoption of the Union draft budget by the Commission. -/
  commissionDraftBudget : Date
  /-- Art. 33(4): adoption of the single programming document by the management board. -/
  boardAdoption : Date
  /-- Art. 33(4): final adoption of the Union budget (contribution and establishment plan). -/
  unionBudgetAdopted : Date
  deriving DecidableEq, Repr

/-- Arts. 32(1), (7) and 33(4): the procedure keeps its deadlines and order: draft by
    31 January, opinion by 1 July, board adoption after the Commission's draft budget. -/
def Procedure.lawful (p : Procedure) : Bool :=
  decide (p.draftSent ≤ draftSPDDeadline p.n) &&
    decide (p.opinion ≤ commissionOpinionDeadline p.n)
    && decide (p.commissionDraftBudget ≤ p.boardAdoption)

/-- Art. 33(4): the single programming document becomes definitive on the later of its
    adoption by the board and the final adoption of the Union budget. -/
def Procedure.definitiveOn (p : Procedure) : Date :=
  if p.boardAdoption ≤ p.unionBudgetAdopted then p.unionBudgetAdopted else p.boardAdoption

/-- Arts. 17(4) and 32(1): both the result estimate and the draft are due on 31 January. -/
theorem january_deadlines (n : Nat) : resultEstimateDeadline n = draftSPDDeadline n := rfl

/-- Art. 32: the draft comes before the Commission's opinion (calendar key). -/
theorem draft_before_opinion (n : Nat) :
    (draftSPDDeadline n).key < (commissionOpinionDeadline n).key := by
  show n * 10000 + 1 * 100 + 31 < n * 10000 + 7 * 100 + 1; omega

/-! ## Arts. 39 to 50: financial actors -/

/-- Chapter 3 of Title IV and Art. 78: the financial actors and the internal auditor. -/
inductive Role where
  /-- Arts. 39(1) and 45: authorising officer (the director, or by delegation). -/
  | authorisingOfficer
  /-- Arts. 49 and 50: accounting officer. -/
  | accountingOfficer
  /-- Arts. 52 and 53: imprest administrator. -/
  | imprestAdministrator
  /-- Art. 78: internal auditor. -/
  | internalAuditor
  deriving DecidableEq, Repr

/-- Art. 44, first paragraph, and Art. 78(2): roles that may not be held by the same person:
    authorising officer and accounting officer; internal auditor and either of them. -/
def incompatible : Role → Role → Bool
  | .authorisingOfficer, .accountingOfficer | .accountingOfficer, .authorisingOfficer => true
  | .internalAuditor, .authorisingOfficer | .authorisingOfficer, .internalAuditor => true
  | .internalAuditor, .accountingOfficer | .accountingOfficer, .internalAuditor => true
  | _, _ => false

/-- Arts. 44 and 78(2): the roles held by one person (in the body or the Commission) respect
    the segregation of duties. -/
def segregationRespected (roles : List Role) : Bool :=
  roles.all fun r => roles.all fun s => !incompatible r s

/-- Art. 41: who may receive delegated powers of budget implementation. -/
structure Delegation where
  /-- Art. 41(1): the delegatee is staff covered by the Staff Regulations. -/
  staffRegulations : Bool
  /-- Art. 41(2): `true` for a subdelegation by a delegatee. -/
  subdelegation : Bool
  /-- Art. 41(2): explicit agreement of the director. -/
  directorAgreement : Bool
  deriving DecidableEq, Repr

/-- Art. 41: the delegation or subdelegation is lawful. -/
def Delegation.lawful (d : Delegation) : Bool :=
  d.staffRegulations && (!d.subdelegation || d.directorAgreement)

/-- Art. 42(3): the person concerned by a risk of conflict of interest. -/
inductive Concerned where
  /-- A member of staff other than the director. -/
  | staff
  /-- The director. -/
  | director
  /-- A member of the management board. -/
  | boardMember
  deriving DecidableEq, Repr

/-- Art. 42(3): the competent authority. -/
inductive Authority where
  /-- The director. -/
  | director
  /-- The management board. -/
  | managementBoard
  /-- The executive board, where the constituent act allows it. -/
  | executiveBoard
  /-- The management board without the member concerned. -/
  | boardWithoutMember
  deriving DecidableEq, Repr

/-- Art. 42(3): the competent authority on a conflict of interest. -/
def competentAuthority (executiveBoardAllowed : Bool) : Concerned → Authority
  | .staff => .director
  | .director => if executiveBoardAllowed then .executiveBoard else .managementBoard
  | .boardMember => .boardWithoutMember

/-- Art. 45(7) and (9): the second person (verifier, or ex post controller) is neither the
    first (initiator, or ex ante controller) nor subordinate to that person. -/
def fourEyes (first second : Nat) (subordinateTo : Nat → Nat → Bool) : Bool :=
  first != second && !subordinateTo second first

/-- Art. 45(11): the director must react within a month of a written report; the member of
    staff may then inform the panel and the management board if there is no action by that
    day (day number) or if the decision is confirmed. -/
def escalationAllowedFrom (hol : List Date) (reported : Date) : Nat :=
  periodEnd hol reported (.months 1)

/-- Art. 49: the duties of the accounting officer. -/
inductive AccountingDuty where
  /-- Point (a): implementing payments, collecting revenue, recovering amounts. -/
  | paymentsAndRecovery
  /-- Point (b): preparing and presenting the accounts. -/
  | preparingAccounts
  /-- Point (c): keeping the accounts. -/
  | keepingAccounts
  /-- Point (d): implementing the accounting rules and chart of accounts. -/
  | accountingRules
  /-- Point (e): laying down and validating the accounting systems. -/
  | validatingSystems
  /-- Point (f): treasury management. -/
  | treasury
  deriving DecidableEq, Repr

/-- Art. 49: the six duties in the order of the text. -/
def accountingDuties : List AccountingDuty :=
  [.paymentsAndRecovery, .preparingAccounts, .keepingAccounts, .accountingRules,
   .validatingSystems, .treasury]

/-- Art. 50(1) and (2): who may act as accounting officer of a Union body. -/
inductive AccountingOfficer where
  /-- Art. 50(1): own staff covered by the Staff Regulations, appointed by the board. -/
  | own (staffRegulations appointedByBoard : Bool)
  /-- Art. 50(2), first subparagraph: shared with other Union bodies, with arrangements
      against conflicts of interest. -/
  | shared (conflictArrangements : Bool)
  /-- Art. 50(2), second subparagraph: the accounting officer of the Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 50(1) and (2): the appointment is lawful. -/
def AccountingOfficer.lawful : AccountingOfficer → Bool
  | .own s a => s && a
  | .shared c => c
  | .commission => true

/-- Art. 50(3): the new accounting officer signs the trial balance within one month of its
    transmission (day number). -/
def trialBalanceDeadline (hol : List Date) (transmitted : Date) : Nat :=
  periodEnd hol transmitted (.months 1)

/-- Art. 44: the director, as authorising officer (Art. 39(1)), may not be accounting officer. -/
theorem director_not_accountant :
    segregationRespected [.authorisingOfficer, .accountingOfficer] = false := rfl

/-- Arts. 44 and 78(2): incompatibility is symmetric. -/
theorem incompatible_symm (r s : Role) : incompatible r s = incompatible s r := by
  cases r <;> cases s <;> rfl

/-- Art. 45(7): nobody verifies an operation they initiated. -/
theorem no_self_verification (p : Nat) (sub : Nat → Nat → Bool) : fourEyes p p sub = false := by
  simp [fourEyes]

/-- Art. 42(3): the director never rules on their own conflict of interest. -/
theorem director_not_own_judge (e : Bool) : competentAuthority e .director ≠ .director := by
  cases e <;> simp [competentAuthority]

/-! ## Art. 47: supporting documents -/

/-- Art. 47(1) and (2): the last day of retention: five years from the day of the discharge
    for the year, and, for an operation not definitively closed by then, until the end of the
    year following its closure, whichever is later (raw day count). -/
def retentionEnd (discharge : Date) (closedInYear : Option Nat) : Date :=
  let five := discharge.addMonths 60
  match closedInYear with
  | some y => if (⟨y + 1, 12, 31⟩ : Date) ≤ five then five else ⟨y + 1, 12, 31⟩
  | none => five

/-! ## Arts. 97 to 103 and 48(2): accounts and reporting timetable -/

/-- Art. 97: the components of the annual accounts. -/
inductive AccountsPart where
  /-- Art. 97(a) and Art. 98(1): the financial statements. -/
  | financialStatements
  /-- Art. 97(b) and Art. 99: the budget implementation reports. -/
  | budgetImplementationReports
  deriving DecidableEq, Repr

/-- Art. 98(1): the financial statements. -/
inductive Statement where
  /-- Point (a): balance sheet at 31 December. -/
  | balanceSheet
  /-- Point (b): statement of financial performance. -/
  | financialPerformance
  /-- Point (c): cash-flow statement. -/
  | cashFlow
  /-- Point (d): statement of changes in net assets. -/
  | changesInNetAssets
  deriving DecidableEq, Repr

/-- The reporting steps for the accounts of financial year `y`. -/
inductive Step where
  /-- Art. 103(2): report on budgetary and financial management. -/
  | managementReport
  /-- Art. 101(1) and (2): provisional accounts and consolidation information. -/
  | provisionalAccounts
  /-- Art. 102(1): observations of the Court of Auditors. -/
  | courtObservations
  /-- Art. 102(2): accounting information for the final consolidated accounts. -/
  | consolidationInformation
  /-- Art. 102(4): final accounts with the board's opinion. -/
  | finalAccounts
  /-- Art. 48(2): consolidated annual activity report with its assessment. -/
  | activityReport
  /-- Art. 102(6): reply of the director to the Court's annual report. -/
  | replyToCourt
  /-- Art. 102(5), third subparagraph: link to the final accounts published in the OJ. -/
  | ojLink
  deriving DecidableEq, Repr

/-- Arts. 48(2), 101, 102 and 103(2): the last day for each step concerning year `y`. -/
def Step.deadline (y : Nat) : Step → Date
  | .managementReport => ⟨y + 1, 3, 31⟩
  | .provisionalAccounts => ⟨y + 1, 3, 1⟩
  | .courtObservations => ⟨y + 1, 6, 1⟩
  | .consolidationInformation => ⟨y + 1, 6, 15⟩
  | .finalAccounts => ⟨y + 1, 7, 1⟩
  | .activityReport => ⟨y + 1, 7, 1⟩
  | .replyToCourt => ⟨y + 1, 9, 30⟩
  | .ojLink => ⟨y + 1, 11, 15⟩

/-- Arts. 48(2), 101 to 103: the step was taken in time. -/
def Step.inTime (s : Step) (y : Nat) (done : Date) : Bool := done ≤ s.deadline y

/-- Arts. 101 and 102: the accounts steps in the chronological order of their deadlines. -/
def accountsTimeline : List Step :=
  [.provisionalAccounts, .managementReport, .courtObservations, .consolidationInformation,
   .finalAccounts, .replyToCourt, .ojLink]

/-- Arts. 101 and 102: provisional accounts, Court observations, final accounts and the OJ
    link come in that order (calendar key). -/
theorem accounts_ordered (y : Nat) :
    (Step.deadline y .provisionalAccounts).key < (Step.deadline y .courtObservations).key ∧
    (Step.deadline y .courtObservations).key < (Step.deadline y .finalAccounts).key ∧
    (Step.deadline y .finalAccounts).key < (Step.deadline y .ojLink).key := by
  refine ⟨?_, ?_, ?_⟩
  · show (y + 1) * 10000 + 3 * 100 + 1 < (y + 1) * 10000 + 6 * 100 + 1; omega
  · show (y + 1) * 10000 + 6 * 100 + 1 < (y + 1) * 10000 + 7 * 100 + 1; omega
  · show (y + 1) * 10000 + 7 * 100 + 1 < (y + 1) * 10000 + 11 * 100 + 15; omega

/-- Arts. 48(2) and 102(4): the activity report and the final accounts are due the same day. -/
theorem activityReport_with_finalAccounts (y : Nat) :
    Step.deadline y .activityReport = Step.deadline y .finalAccounts := rfl

/-! ## Arts. 104 to 106: external audit and discharge -/

/-- Art. 104(1), second subparagraph: the Court of Auditors prepares a specific annual report
    on the body unless the constituent act provides otherwise. -/
def courtSpecificReport (constituentActOtherwise : Bool) : Bool := !constituentActOtherwise

/-- Art. 105(1): the discharge for year `n` is given before 15 May of year `n + 2`, unless the
    constituent act provides another date (`special`). -/
def dischargeLimit (n : Nat) (special : Option Date) : Date :=
  special.getD ⟨n + 2, 5, 15⟩

/-- Art. 105(1) and (2): the discharge decision falls before the limit; otherwise the
    Parliament or the Council must inform the director of the reasons for the postponement. -/
def dischargeInTime (n : Nat) (special : Option Date) (decided : Date) : Bool :=
  decided < dischargeLimit n special

/-- Art. 105(1) and Art. 106(2): the discharge is given by the Parliament, on a Council
    recommendation, the Parliament examining the accounts after the Council. -/
structure Discharge where
  /-- Art. 105(1): financial year `N` concerned. -/
  year : Nat
  /-- Art. 105(1): day of the Council recommendation. -/
  councilRecommendation : Date
  /-- Art. 105(1): day of the Parliament's decision. -/
  parliamentDecision : Date
  /-- Art. 105(1): another date set by the constituent act, if any. -/
  special : Option Date
  deriving DecidableEq, Repr

/-- Arts. 105(1) and 106(2): the discharge procedure follows its order and timetable. -/
def Discharge.regular (d : Discharge) : Bool :=
  decide (d.councilRecommendation ≤ d.parliamentDecision) &&
    dischargeInTime d.year d.special d.parliamentDecision

/-- Art. 105(1): a discharge given on 15 May of year `N + 2` is late ("before"). -/
theorem discharge_on_15_may_late (n : Nat) : dischargeInTime n none ⟨n + 2, 5, 15⟩ = false :=
  decide_eq_false (Nat.lt_irrefl _)

/-- Arts. 102(4) and 105(1): the final accounts are due well before the discharge limit
    (calendar key). -/
theorem finalAccounts_before_discharge (n : Nat) :
    (Step.deadline n .finalAccounts).key < (dischargeLimit n none).key := by
  show (n + 1) * 10000 + 7 * 100 + 1 < (n + 2) * 10000 + 5 * 100 + 15; omega

/-! ## Arts. 78 to 80: internal audit -/

/-- Art. 78(2): the internal audit function is performed by the Commission's internal auditor,
    who holds no incompatible role in the body or in the Commission. -/
def internalAuditorLawful (commissionAuditor : Bool) (rolesInBodyOrCommission : List Role) :
    Bool :=
  commissionAuditor && !rolesInBodyOrCommission.contains .authorisingOfficer &&
    !rolesInBodyOrCommission.contains .accountingOfficer

/-- Art. 78(7), first subparagraph: the internal auditor also reports where critical risks
    and recommendations are not addressed or recommendations of previous years are
    significantly delayed. -/
def additionalReport (criticalUnaddressed significantDelays : Bool) : Bool :=
  criticalUnaddressed || significantDelays

/-- Art. 78(9): reports and findings are public only after validation of the follow-up. -/
def auditReportPublic (followUpValidated : Bool) : Bool := followUpValidated

/-- Art. 80(2): an internal audit capability may be shared with bodies of the same policy area
    where the body's own capability is not cost-effective or cannot meet international
    standards. -/
def sharedCapabilityAllowed (notCostEffective cannotMeetStandards samePolicyArea : Bool) :
    Bool :=
  (notCostEffective || cannotMeetStandards) && samePolicyArea

/-- Art. 78(2): an auditor who is also accounting officer is not lawful. -/
theorem auditor_not_accountant (c : Bool) :
    internalAuditorLawful c [.accountingOfficer] = false := by
  cases c <;> rfl

end EuLaw.Budget.FrameworkFinancialRegulation
