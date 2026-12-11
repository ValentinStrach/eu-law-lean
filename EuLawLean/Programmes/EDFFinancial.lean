import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Budget.FinancialRegulation

/-!
# Council Regulation (EU) 2018/1877: financial regulation of the 11th European Development Fund

## Sources

* Council Regulation (EU) 2018/1877 of 26 November 2018 on the financial regulation applicable
  to the 11th European Development Fund, and repealing Regulation (EU) 2015/323, OJ L 307,
  3.12.2018, p. 1, CELEX 32018R1877, ELI <http://data.europa.eu/eli/reg/2018/1877/oj>.
* Version used: the original text 32018R1877, retrieved from CELLAR on 11 December 2026.
  CELLAR records no amending act and no corrigendum, so the original text is the text in force
  (59 articles, none deleted).
* The Regulation works mostly by reference to the Financial Regulation 2018/1046. Art. 2(3)
  makes those references dynamic, and Art. 279 of the recast Financial Regulation 2024/2509
  (read in this run) repeals 2018/1046 and reads references to it as references to 2024/2509
  under its correlation table (Annex II, read in this run): Art. 114 stays Art. 114, Art. 116
  stays Art. 116, and the discharge Articles 260 to 263 become Articles 266 to 269. The
  references below are therefore applied through `EuLaw.Budget.FinancialRegulation` (2024/2509).
* Art. 3(3) applies Art. 4 of the Financial Regulation, hence Regulation 1182/71, to the time
  limits: periods use `EuLaw.Time.Reg1182_71.periodEnd`.

No judgment of the Court of Justice is cited (CELLAR links none to this act). Pending proposals
were not checked against their text; none is modelled.

## Legal status on 11 December 2026

In force (Art. 59: entry into force on the third day following publication, 6 December 2018);
it repealed Regulation 2015/323 (Art. 58). The text contains no sunset clause and no reference
to the integration of the EDF into the Union budget or to Regulation 2021/947 (NDICI); the only
end date it sets is 31 December 2030, the date of Art. 1(5) of the Internal Agreement after
which the Investment Facility proceeds meet remaining obligations (Art. 47(2) and (3)). That
relationship is therefore not modelled. Art. 56 keeps the Regulation applicable to operations of
the previous EDFs, without prejudice to existing legal commitments.

## Checked figures and rules

* Art. 4: six principles (unity and budgetary accuracy, unit of account, universality,
  specification, sound financial management and performance, transparency); no annuality
  (recital 5); financial year 1 January to 31 December.
* Art. 7(1) and (3): total revenue covers total estimated payments; no loans.
* Art. 8(2), (4) and (5): five kinds of assigned revenue; donations need Council
  authorisation; resources available on receipt, or on an estimate for contributions under a
  euro agreement with a Member State, with payment only once received.
* Art. 19(1): the instalments of each Member State are proportional to its contribution under
  Art. 1(2) of the Internal Agreement.
* Art. 19(2): Commission proposal by 15 October of year n (ceiling n+2, annual amount n+1,
  first instalment, indicative forecast n+3 and n+4), Council decision by 15 November of year
  n, first instalment paid by 21 January of year n+1.
* Art. 19(3): proposal by 15 June of year n+1 (second instalment, revised annual amount), Council
  decision at the latest 21 calendar days after the proposal, payment at the latest 21 calendar
  days after the decision.
* Art. 19(4): statement of commitments, payments and calls by 15 June of year n+1.
* Art. 19(5): proposal by 10 October of year n+1 (third instalment), then 21 and 21 calendar days.
* Art. 19(6): instalments of a year at most the annual amount, the annual amount at most the
  ceiling, the ceiling raised only under Art. 7(4) of the Internal Agreement.
* Art. 19(7): each amount split between the Commission part and the EIB part.
* Art. 20(1): calls use up the amounts of the previous EDFs first, one after the other.
  Art. 20(2): euros. Art. 20(3) and (8): Commission part to a special account with the national
  central bank, EIB part to the Investment Facility account (Art. 47(1)). Art. 20(5): negative
  interest credited by the payment date of each instalment, for interest applied until the first
  day of the month preceding that payment.
* Art. 21(1): interest at the ECB main refinancing rate in force on the first calendar day of
  the month of expiry, plus two percentage points, plus a quarter point per month of delay, from
  the day following expiry to the day of payment. Art. 21(2): credited to the Art. 1(6)
  Internal Agreement accounts (Commission part) or the Investment Facility (EIB part).
* Art. 24(1): financing decision before commitment. Art. 24(3) to (6) with Art. 114(2), third
  subparagraph, and Art. 114(6) of the Financial Regulation: three years from the conclusion of
  the financing agreement, two years without payment; extensions; decommitment of unused
  balances at the end of the extended periods; suspension under Arts. 96 and 97 of the ACP-EU
  Partnership Agreement.
* Art. 25: Art. 116 of the Financial Regulation (90, 60, 30 calendar days); for indirect
  management with ACP States or OCTs paid by the Commission, the 60-day limit of point (b)
  applies to every payment not under point (a); Art. 25(3) charging.
* Arts. 16 to 18, 26 and 45: the financial actors (Commission authorising officers, the
  Commission accounting officer, the Commission internal auditor, the EIB for the Investment
  Facility); Art. 17(2): temporary substitution of the national authorising officer.
* Art. 38: provisional accounts by 31 March, Court of Auditors observations by 15 June, final
  accounts by 31 July, publication by 15 November of the following year. Art. 39(1): report on
  financial implementation by 15 March. Art. 41(5): records kept five years from the discharge
  decision.
* Art. 44 with Art. 266(1) of the Financial Regulation (formerly Art. 260(1) of 2018/1046):
  discharge by the European Parliament, on a Council recommendation by qualified majority,
  before 15 May of year n+2, for the Commission-managed resources only; Art. 52: the EIB part
  follows the EIB's third-party mandate procedures.
* Art. 46: EIB estimates before 1 September. Art. 47(2): 31 December 2030. Art. 51(3): EIB drafts
  by 28 February, final versions by 30 June, report on financial management by 31 March.
* Art. 55: reductions by remaining balances, in proportion to the contributions to the 9th and
  10th EDF, unless the Council unanimously decides otherwise. Art. 56: application to previous
  EDFs except their Investment Facility. Art. 57: first application to the contributions of year
  n+2 for an Internal Agreement in force between 1 October of year n and 30 September of n+1.
* Arts. 58 and 59: repeal of 2015/323; entry into force on 6 December 2018.

## Assumptions

* Fixed calendar dates (15 October, 15 November, 21 January, 15 June, 10 October, 1 September,
  15 March, 31 March, 15 June, 31 July, 15 November) are deadlines, not periods: Regulation
  1182/71 does not move them. The "21 calendar days" of Art. 19(3) and (5) are periods: Art. 3(3)
  of 1182/71 counts every day and Art. 3(4) moves an end on a weekend or holiday to the next
  working day (as `EuLaw.Budget.FinancialRegulation` does for Art. 116).
* Art. 21(1)(a): "for each month of delay" is read as each complete month elapsed after expiry;
  the increased rate applies to the whole period. Simple interest, actual/365, rounded down to the
  cent, as in `EuLaw.Budget.FinancialRegulation.interest` (the Regulation fixes no day count). A
  negative total rate is set at zero.
* Art. 24(3) and (4): extensions are given in months and are open-ended (the text sets no cap);
  a suspension under Art. 24(6) is modelled as moving the start of the period by the suspended
  days.
* Art. 25(3): where the allocation is insufficient, only the shortfall is charged to the
  Art. 1(6) Internal Agreement accounts.
* Art. 41(5): the five years run from the date of the discharge decision as a raw period (an
  archive duty, not a deadline for a party).
* Arts. 19(1) and 55: proportional shares are rounded down to the cent.
* The Internal Agreement keys, ceilings and amounts are inputs: they are not in this text.

## Not modelled

Arts. 1 to 3 (subject matter, relation to 2018/1046, definitions), 5, 6, 9 to 15 (principles and
implementation by reference), 22 (calls after the financial protocol), 23 (other revenue
operations), 27 to 37 (common rules, EEAS, funding instruments, procurement, grants, prizes,
financial instruments, trust funds, budget support, experts) except as cited, 40, 42, 43, 48 to
50, 53 and 54, and the content of the articles of Regulation 2018/1046 applied by reference other
than Arts. 114, 116 and 260 (now 266).
-/

namespace EuLaw.Programmes.EDFFinancial

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Budget EuLaw.Institutions

/-! ## Calendar helpers -/

/-- Helper for the fixed deadlines of Arts. 19, 38, 39, 44, 46 and 51: a date with these bounds
    is a valid calendar date. -/
theorem valid_mk {y m d : Nat} (hy : 1 ≤ y) (hm1 : 1 ≤ m) (hm2 : m ≤ 12) (hd1 : 1 ≤ d)
    (hd : d ≤ 28 ∨ (m ≠ 2 ∧ d ≤ 30) ∨
      ((m = 1 ∨ m = 3 ∨ m = 5 ∨ m = 7 ∨ m = 8 ∨ m = 10 ∨ m = 12) ∧ d ≤ 31)) :
    Date.Valid ⟨y, m, d⟩ := by
  unfold Date.Valid
  show 1 ≤ y ∧ 1 ≤ m ∧ m ≤ 12 ∧ 1 ≤ d ∧ d ≤ daysInMonth y m
  refine ⟨hy, hm1, hm2, hd1, ?_⟩
  unfold daysInMonth
  split
  · split <;> omega
  · split
    · omega
    · split <;> omega

/-- Helper for Arts. 19 and 38: of two valid dates, the one with the smaller key is earlier. -/
theorem lt_of_key {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a.key < b.key) : a < b :=
  Date.toDays_lt_of_key_lt ha hb h

/-! ## Entry into force and repeal (Arts. 58 and 59) -/

/-- Art. 59: publication in OJ L 307 of 3 December 2018. -/
def published : Date := ⟨2018, 12, 3⟩

/-- Art. 59: entry into force on the third day following that of publication. -/
def entryIntoForce : Date :=
  OfficialJournal.entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 59: the Regulation entered into force on 6 December 2018. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 12, 6⟩ := by decide

/-- Art. 58: Regulation 2015/323 is repealed from the entry into force of this Regulation. -/
def repealed2015_323 (d : Date) : Bool := decide (entryIntoForce ≤ d)

/-! ## Financial principles (Arts. 4, 7 and 8) -/

/-- Art. 4: the financial principles of the 11th EDF. -/
inductive Principle where
  | unityAndAccuracy
  | unitOfAccount
  | universality
  | specification
  | soundFinancialManagement
  | transparency
  deriving DecidableEq, Repr

/-- Art. 4, points (a) to (f). Annuality is not among them (recital 5). -/
def principles : List Principle :=
  [.unityAndAccuracy, .unitOfAccount, .universality, .specification,
   .soundFinancialManagement, .transparency]

/-- Art. 4: the list is complete and has six principles. -/
theorem principles_complete (p : Principle) : p ∈ principles ∧ principles.length = 6 := by
  cases p <;> decide

/-- Art. 4, last sentence: the financial year runs from 1 January to 31 December. -/
def financialYearEnd (y : Nat) : Date := ⟨y, 12, 31⟩

/-- Art. 7(1): total revenue shall cover total estimated payments. -/
def revenueCoversPayments (revenue estimatedPayments : Nat) : Bool :=
  estimatedPayments ≤ revenue

/-- Art. 7(3): the Union may not raise loans within the framework of the 11th EDF. -/
def mayRaiseLoans : Bool := false

/-- Art. 8(2): the five kinds of assigned revenue. -/
inductive AssignedRevenue where
  /-- Point (a): contributions of Member States, third countries or international
      organisations to external aid projects (Art. 10 of Regulation 2015/322). -/
  | externalContribution
  /-- Point (b): revenue earmarked for a specific purpose (foundations, gifts, bequests). -/
  | earmarked
  /-- Point (c): repayment, following recovery, of amounts wrongly paid. -/
  | recovery
  /-- Point (d): repayments and revenue from financial instruments or budgetary guarantees. -/
  | financialInstrument
  /-- Point (e): subsequent reimbursement of taxes. -/
  | taxReimbursement
  deriving DecidableEq, Repr

/-- Art. 8(4), second sentence: a donation may be accepted only with Council authorisation. -/
def donationAccepted (councilAuthorised : Bool) : Bool := councilAuthorised

/-- Art. 8(5): the 11th EDF resources corresponding to assigned revenue are available once the
    revenue is received, or on an estimate for point (a) revenue where the agreement with the
    Member State is expressed in euros. -/
def resourcesAvailable (k : AssignedRevenue) (received euroAgreementWithMemberState : Bool) :
    Bool :=
  received || (k == .externalContribution && euroAgreementWithMemberState)

/-- Art. 8(5), last clause: payments against such revenue only once it has been received. -/
def paymentAgainstRevenueAllowed (received : Bool) : Bool := received

/-- Art. 8(5): availability on an estimate does not allow payment (counterexample to "available
    means payable"). -/
theorem available_not_payable :
    resourcesAvailable .externalContribution false true = true ∧
      paymentAgainstRevenueAllowed false = false := by decide

/-! ## Financial actors (Arts. 16 to 18, 26 and 45) -/

/-- Arts. 16 to 18, 26 and 45: the roles in the implementation of the 11th EDF. -/
inductive Role where
  | authorisingOfficer
  | accountingOfficer
  | internalAuditor
  | investmentFacilityManager
  deriving DecidableEq, Repr

/-- Arts. 16 to 18, 26 and 45: who holds each role. -/
inductive Holder where
  /-- Art. 16(1) and 17: the authorising officers of the Commission (Arts. 72 to 76 FR). -/
  | commissionAuthorisingOfficer
  /-- Art. 18(1): the accounting officer of the Commission. -/
  | commissionAccountingOfficer
  /-- Art. 26: the internal auditor of the Commission. -/
  | commissionInternalAuditor
  /-- Art. 45(1): the European Investment Bank. -/
  | eib
  deriving DecidableEq, Repr

/-- Arts. 17, 18(1), 26 and 45(1): the holder of each role. -/
def Role.holder : Role → Holder
  | .authorisingOfficer => .commissionAuthorisingOfficer
  | .accountingOfficer => .commissionAccountingOfficer
  | .internalAuditor => .commissionInternalAuditor
  | .investmentFacilityManager => .eib

/-- Art. 17(2): the responsible authorising officer of the Commission may temporarily act in
    the place of the national, regional, intra-ACP or territorial authorising officer, in
    indirect management, where the latter does not or cannot perform his or her duties. -/
def commissionMaySubstitute (indirectManagement nationalOfficerFails : Bool) : Bool :=
  indirectManagement && nationalOfficerFails

/-- Art. 45(3): Part Two (Investment Facility) gives rise to no obligation or liability of the
    Commission. -/
def commissionLiableForInvestmentFacility : Bool := false

/-! ## Contributions (Arts. 19 to 21) -/

/-- Art. 19(1) to (5): the three instalments of the contribution for year n+1. -/
inductive Instalment where
  | first
  | second
  | third
  deriving DecidableEq, Repr

/-- Art. 19(2), (3) and (5): the deadline for the Commission proposal, for the contribution of
    year n+1 (the first proposal is due in year n). -/
def proposalDeadline (n : Nat) : Instalment → Date
  | .first => ⟨n, 10, 15⟩
  | .second => ⟨n + 1, 6, 15⟩
  | .third => ⟨n + 1, 10, 10⟩

/-- Art. 19(2), second subparagraph: the Council decides by 15 November of year n. -/
def firstCouncilDeadline (n : Nat) : Date := ⟨n, 11, 15⟩

/-- Art. 19(2), third subparagraph: the first instalment is paid by 21 January of year n+1. -/
def firstPaymentDeadline (n : Nat) : Date := ⟨n + 1, 1, 21⟩

/-- Art. 19(4): the statement of commitments, payments and calls is due by 15 June of n+1. -/
def statementDeadline (n : Nat) : Date := ⟨n + 1, 6, 15⟩

/-- Art. 19(2), (3) and (5), second subparagraphs: day number of the last day for the Council
    decision; for the second and third instalments, 21 calendar days following the proposal
    (Regulation 1182/71 via Art. 3(3)). -/
def councilDeadline (hol : List Date) (n : Nat) (i : Instalment) (proposed : Date) : Nat :=
  match i with
  | .first => (firstCouncilDeadline n).toDays
  | _ => periodEnd hol proposed (.days 21)

/-- Art. 19(2), (3) and (5), third subparagraphs: day number of the last day for payment; for
    the second and third instalments, 21 calendar days following the Council decision. -/
def paymentDeadline (hol : List Date) (n : Nat) (i : Instalment) (decided : Date) : Nat :=
  match i with
  | .first => (firstPaymentDeadline n).toDays
  | _ => periodEnd hol decided (.days 21)

/-- Art. 19(2), (3) and (5): the Commission proposal is in time. -/
def proposalInTime (n : Nat) (i : Instalment) (proposed : Date) : Bool :=
  decide (proposed ≤ proposalDeadline n i)

/-- Art. 19(3) and (5): the Council has at least 21 full days after the proposal. -/
theorem councilDeadline_ge (hol : List Date) (n : Nat) (i : Instalment) (p : Date)
    (hi : i ≠ .first) : p.toDays + 21 ≤ councilDeadline hol n i p := by
  cases i with
  | first => exact absurd rfl hi
  | second => exact days_le_periodEnd hol p 21
  | third => exact days_le_periodEnd hol p 21

/-- Art. 19(3) and (5): the Member States have at least 21 full days after the decision. -/
theorem paymentDeadline_ge (hol : List Date) (n : Nat) (i : Instalment) (d : Date)
    (hi : i ≠ .first) : d.toDays + 21 ≤ paymentDeadline hol n i d := by
  cases i with
  | first => exact absurd rfl hi
  | second => exact days_le_periodEnd hol d 21
  | third => exact days_le_periodEnd hol d 21

/-- Art. 19(3) and (5): a later Council decision never brings the payment deadline forward. -/
theorem paymentDeadline_mono (hol : List Date) (n : Nat) (i : Instalment) {a b : Date}
    (h : a ≤ b) : paymentDeadline hol n i a ≤ paymentDeadline hol n i b := by
  cases i with
  | first => exact Nat.le_refl _
  | second => exact periodEnd_days_mono h hol 21
  | third => exact periodEnd_days_mono h hol 21

/-- Art. 19(2) to (5): for every year, the fixed dates come in order: first proposal, Council
    decision, first payment, second proposal (and statement), third proposal, and the next
    cycle's first proposal. -/
theorem fixed_timetable_ordered (n : Nat) (hn : 1 ≤ n) :
    proposalDeadline n .first < firstCouncilDeadline n ∧
      firstCouncilDeadline n < firstPaymentDeadline n ∧
      firstPaymentDeadline n < proposalDeadline n .second ∧
      statementDeadline n = proposalDeadline n .second ∧
      proposalDeadline n .second < proposalDeadline n .third ∧
      proposalDeadline n .third < proposalDeadline (n + 1) .first := by
  refine ⟨?_, ?_, ?_, rfl, ?_, ?_⟩
  · exact lt_of_key (valid_mk hn (by omega) (by omega) (by omega) (by omega))
      (valid_mk hn (by omega) (by omega) (by omega) (by omega))
      (by simp only [proposalDeadline, firstCouncilDeadline, Date.key]; omega)
  · exact lt_of_key (valid_mk hn (by omega) (by omega) (by omega) (by omega))
      (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (by simp only [firstCouncilDeadline, firstPaymentDeadline, Date.key]; omega)
  · exact lt_of_key (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (by simp only [firstPaymentDeadline, proposalDeadline, Date.key]; omega)
  · exact lt_of_key (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (by simp only [proposalDeadline, Date.key]; omega)
  · exact lt_of_key (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (by simp only [proposalDeadline, Date.key]; omega)

/-- Art. 19(2)(a), (b), (3)(b), (5)(b) and (6): the amounts decided for a contribution year, in
    cents. -/
structure YearPlan where
  /-- Art. 19(2)(a): the ceiling of the annual amount (decided in year n-1 for year n+1). -/
  ceiling : Nat
  /-- Art. 19(2)(b), possibly revised under Art. 19(3)(b) or (5)(b): the annual amount. -/
  annual : Nat
  /-- Art. 19(2)(c): the first instalment. -/
  first : Nat
  /-- Art. 19(3)(a): the second instalment. -/
  second : Nat
  /-- Art. 19(5)(a): the third instalment. -/
  third : Nat
  deriving Repr

/-- Art. 19(6): the instalments do not exceed the annual amount, which does not exceed the
    ceiling. -/
def YearPlan.lawful (p : YearPlan) : Bool :=
  p.first + p.second + p.third ≤ p.annual && p.annual ≤ p.ceiling

/-- Art. 19(6): under a lawful plan, the instalments together stay within the ceiling. -/
theorem YearPlan.instalments_le_ceiling (p : YearPlan) (h : p.lawful = true) :
    p.first + p.second + p.third ≤ p.ceiling := by
  simp only [YearPlan.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 19(6), third and fourth sentences: the ceiling may be raised only under Art. 7(4) of
    the Internal Agreement. -/
def ceilingChangeLawful (old new : Nat) (underArt7_4IA : Bool) : Bool :=
  decide (new ≤ old) || underArt7_4IA

/-- Art. 19(3)(b) and (5)(b): a revised annual amount is proposed only where the annual amount
    deviates from actual needs (Art. 7(3) of the Internal Agreement). -/
def revisionAllowed (annual actualNeeds : Nat) : Bool := annual != actualNeeds

/-- Art. 19(1), second subparagraph, and Art. 55, second paragraph: the share of an amount in
    proportion to a key, rounded down. -/
def share (amount key keyTotal : Nat) : Nat := amount * key / keyTotal

/-- Art. 19(1): no Member State's share exceeds the amount. -/
theorem share_le (amount key keyTotal : Nat) (h : key ≤ keyTotal) :
    share amount key keyTotal ≤ amount := by
  unfold share
  by_cases h0 : keyTotal = 0
  · subst h0; simp
  · exact Nat.div_le_of_le_mul (by
      have := Nat.mul_le_mul_left amount h
      rw [Nat.mul_comm keyTotal amount]; exact this)

/-- Art. 19(1): a larger amount never gives a smaller share. -/
theorem share_mono (key keyTotal : Nat) {a b : Nat} (h : a ≤ b) :
    share a key keyTotal ≤ share b key keyTotal :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 19(1): rounding down can leave the shares short of the amount (counterexample to exact
    additivity). -/
theorem shares_may_fall_short : 3 * share 100 1 3 < 100 := by decide

/-- Art. 19(7): each amount is split between the part managed by the Commission and the part
    managed by the EIB. -/
structure Split where
  /-- Art. 19(7)(a). -/
  commission : Nat
  /-- Art. 19(7)(b), including the interest rate subsidies. -/
  eib : Nat
  deriving Repr

/-- Art. 19(7): the total of a split amount. -/
def Split.total (s : Split) : Nat := s.commission + s.eib

/-- Arts. 20(3), 20(8), 21(2) and 47(1): where a contribution part or its interest goes. -/
inductive Destination where
  /-- Art. 20(3): special account "European Commission, European Development Fund" with the
      national central bank (or designated institution). -/
  | commissionSpecialAccount
  /-- Art. 21(2), first subparagraph: one of the accounts of Art. 1(6) of the Internal
      Agreement. -/
  | internalAgreementAccounts
  /-- Arts. 20(8), 21(2) second subparagraph and 47(1): the Investment Facility via the EIB
      special account. -/
  | investmentFacility
  deriving DecidableEq, Repr

/-- Art. 19(7): the two parts of a contribution. -/
inductive Part where
  | commission
  | eib
  deriving DecidableEq, Repr

/-- Art. 20(3) and (8): where each part of a contribution is credited. -/
def contributionDestination : Part → Destination
  | .commission => .commissionSpecialAccount
  | .eib => .investmentFacility

/-- Art. 21(2): where late-payment interest on each part is credited. -/
def interestDestination : Part → Destination
  | .commission => .internalAgreementAccounts
  | .eib => .investmentFacility

/-- Art. 20(1): a call for contributions first uses up the amounts laid down for the previous
    EDFs, one after the other (the list is in that order, the 11th EDF last). -/
def allocate : List Nat → Nat → List Nat
  | [], _ => []
  | a :: as, c => min a c :: allocate as (c - min a c)

/-- Art. 20(1): the call is allocated in full up to the amounts still available. -/
theorem allocate_sum (l : List Nat) (c : Nat) : (allocate l c).sum = min c l.sum := by
  induction l generalizing c with
  | nil => simp [allocate]
  | cons a as ih =>
    simp only [allocate, List.sum_cons, ih]
    omega

/-- Art. 20(1): a later EDF is drawn on only once the earlier one is used up. -/
theorem allocate_priority (a : Nat) (as : List Nat) (c : Nat)
    (h : 0 < (allocate as (c - min a c)).sum) : min a c = a := by
  rw [allocate_sum] at h
  omega

/-- Art. 20(2): contributions are expressed and paid in euros. -/
def contributionCurrencyEuro : Bool := true

/-- Art. 20(5): negative interest is compensated for the period until the first day of the
    month preceding the payment of the instalment. -/
def negativeInterestCutoff (payment : Date) : Date :=
  if payment.month ≤ 1 then ⟨payment.year - 1, 12, 1⟩ else ⟨payment.year, payment.month - 1, 1⟩

/-- Art. 20(5): the compensation is credited at the latest on the date of payment of the
    instalment. -/
def negativeInterestCreditDeadline (payment : Date) : Date := payment

/-- Art. 21(1)(a): the ECB main refinancing rate is the one in force on the first calendar day
    of the month in which the time limit expires. -/
def rateReferenceDay (expiry : Date) : Date := ⟨expiry.year, expiry.month, 1⟩

/-- Art. 21(1)(a): complete months of delay after expiry (see Assumptions). -/
def monthsOfDelay (expiry paid : Date) : Nat :=
  ((List.range (12 * (paid.year + 1 - expiry.year))).filter
    (fun k => decide (expiry.addMonths (k + 1) ≤ paid))).length

/-- Art. 21(1)(a): the interest rate in basis points: the ECB rate plus 200, plus 25 per month
    of delay; a negative total is set at zero. -/
def contributionRate (ecbBp : Int) (months : Nat) : Nat :=
  (ecbBp + 200 + 25 * (months : Int)).toNat

/-- Art. 21(1)(a): the rate grows with the delay. -/
theorem contributionRate_mono (ecb : Int) {m₁ m₂ : Nat} (h : m₁ ≤ m₂) :
    contributionRate ecb m₁ ≤ contributionRate ecb m₂ := by
  unfold contributionRate; omega

/-- Art. 21(1)(a): with a non-negative ECB rate, the rate is at least two points above it. -/
theorem contributionRate_ge (ecb m : Nat) : ecb + 200 ≤ contributionRate (ecb : Int) m := by
  unfold contributionRate; omega

/-- Art. 21(1): interest in cents on `amount` paid on `paid` after the time limit expiring on
    `expiry`, from the day following expiry up to the day of payment; `ecb` gives the ECB main
    refinancing rate (basis points) in force on a day. -/
def contributionInterest (ecb : Date → Int) (expiry paid : Date) (amount : Nat) : Nat :=
  FinancialRegulation.interest amount
    (contributionRate (ecb (rateReferenceDay expiry)) (monthsOfDelay expiry paid))
    (paid.toDays - expiry.toDays)

/-- Art. 21(1)(b): no interest when the contribution is paid by the time limit. -/
theorem contributionInterest_on_time (ecb : Date → Int) (expiry paid : Date) (amount : Nat)
    (h : paid ≤ expiry) : contributionInterest ecb expiry paid amount = 0 := by
  have h' : paid.toDays ≤ expiry.toDays := h
  simp [contributionInterest, FinancialRegulation.interest, Nat.sub_eq_zero_of_le h']

/-! ## Commitments and decommitment (Art. 24, with Art. 114 of the Financial Regulation) -/

/-- Art. 24(1): the commitment of expenditure is preceded by a financing decision. -/
def commitmentAllowed (financingDecisionAdopted : Bool) : Bool := financingDecisionAdopted

/-- Art. 24(3) and (4): the two periods of Art. 114 of the Financial Regulation. -/
inductive CommitmentPeriod where
  /-- Art. 114(2), third subparagraph, FR: legal commitments implementing a financing agreement
      within three years following its conclusion. -/
  | threeYear
  /-- Art. 114(6) FR: decommitment where no payment is made within two years of the legal
      commitment. -/
  | twoYear
  deriving DecidableEq, Repr

/-- Art. 114(2) and (6) FR: the length of each period in years. -/
def CommitmentPeriod.years : CommitmentPeriod → Nat
  | .threeYear => 3
  | .twoYear => 2

/-- Art. 24(3) and (4): whether the period may be extended. The three-year period may be
    extended for financing agreements with ACP States and OCTs (paragraph 3), and both periods by
    the responsible authorising officer, on accepting a justification, in indirect management
    with ACP States or OCTs (paragraph 4). -/
def extensionAllowed (p : CommitmentPeriod) (acpOctFinancingAgreement indirectWithAcpOct
    justificationAccepted : Bool) : Bool :=
  match p with
  | .threeYear => acpOctFinancingAgreement || (indirectWithAcpOct && justificationAccepted)
  | .twoYear => indirectWithAcpOct && justificationAccepted

/-- Art. 24(4): the two-year period is extended only in indirect management with ACP States or
    OCTs. -/
theorem twoYear_extension_needs_indirect (fa ind j : Bool)
    (h : extensionAllowed .twoYear fa ind j = true) : ind = true := by
  cases ind <;> simp_all [extensionAllowed]

/-- Art. 24(3) to (6): a commitment period. -/
structure Window where
  /-- The start: conclusion of the financing agreement (three years) or the legal commitment
      (two years). -/
  start : Date
  period : CommitmentPeriod
  /-- Art. 24(3) and (4): extension requested, in months. -/
  extensionMonths : Nat := 0
  /-- Art. 24(6): days during which the running of the period was suspended. -/
  suspendedDays : Nat := 0
  deriving Repr

/-- Art. 24(3) to (6) with Art. 3(3) FR: day number of the last day of the (extended,
    suspended) period; the extension counts only where allowed. -/
def Window.endDay (hol : List Date) (w : Window) (allowed : Bool) : Nat :=
  periodEnd hol (w.start.addDays w.suspendedDays)
    (.months (12 * w.period.years + if allowed then w.extensionMonths else 0))

/-- Art. 24(3) and (4): without an allowed extension or suspension, the period is the plain
    period of Art. 114 FR. -/
theorem endDay_plain (hol : List Date) (s : Date) (p : CommitmentPeriod) (e : Nat) :
    Window.endDay hol { start := s, period := p, extensionMonths := e } false =
      periodEnd hol (s.addDays 0) (.months (12 * p.years)) := by
  simp [Window.endDay]

/-- Art. 24(3): the period never ends before the plain number of months has run. -/
theorem endDay_ge (hol : List Date) (w : Window) (allowed : Bool) :
    ((w.start.addDays w.suspendedDays).addMonths
      (12 * w.period.years + if allowed then w.extensionMonths else 0)).toDays ≤
      w.endDay hol allowed :=
  lastDay_le_periodEnd hol (w.start.addDays w.suspendedDays)
    (.months (12 * w.period.years + if allowed then w.extensionMonths else 0))

/-- Art. 24(5): at the end of the extended period, the unused balance is decommitted; before
    it, nothing is. -/
def decommitted (hol : List Date) (w : Window) (allowed : Bool) (asOf : Date)
    (committed contracted : Nat) : Nat :=
  if w.endDay hol allowed < asOf.toDays then committed - contracted else 0

/-- Art. 24(5): the decommitment never exceeds the commitment. -/
theorem decommitted_le (hol : List Date) (w : Window) (allowed : Bool) (asOf : Date)
    (committed contracted : Nat) : decommitted hol w allowed asOf committed contracted ≤
      committed := by
  unfold decommitted; split <;> omega

/-- Art. 114(6) FR, applied by Art. 24(2) and (4): the two-year decommitment does not apply
    to cases under litigation, financing agreements with a third country, or special
    sector-specific rules. -/
def twoYearRuleApplies (litigation financingAgreementThirdCountry sectorRule : Bool) : Bool :=
  !(litigation || financingAgreementThirdCountry || sectorRule)

/-! ## Payments (Art. 25, with Art. 116 of the Financial Regulation) -/

/-- Art. 25(1) and (2): the payment category of Art. 116(1) FR; in indirect management with ACP
    States or OCTs where the Commission pays on their behalf, every payment not under point (a)
    gets the time limit of point (b). -/
def edfCategory (indirectPaidByCommission : Bool) (c : FinancialRegulation.PaymentCategory) :
    FinancialRegulation.PaymentCategory :=
  if indirectPaidByCommission then
    match c with
    | .complexReport => .complexReport
    | _ => .report
  else c

/-- Art. 25(2): the time limit is never shorter than under Art. 116(1) FR. -/
theorem edfCategory_days_ge (b : Bool) (c : FinancialRegulation.PaymentCategory) :
    FinancialRegulation.paymentDays c ≤ FinancialRegulation.paymentDays (edfCategory b c) := by
  cases b <;> cases c <;> decide

/-- Art. 25(2): under that management mode the time limit is at least 60 days. -/
theorem edfCategory_days_ge_60 (c : FinancialRegulation.PaymentCategory) :
    60 ≤ FinancialRegulation.paymentDays (edfCategory true c) := by
  cases c <;> decide

/-- Art. 25(1) and (2): day number of the last day for payment of a request registered on
    `received` (Art. 116(1), (2) and (4) FR, with Regulation 1182/71). -/
def paymentTimeLimit (hol : List Date) (indirectPaidByCommission : Bool)
    (c : FinancialRegulation.PaymentCategory) (received : Date) (suspendedDays : Nat := 0) :
    Nat :=
  periodEnd hol received
    (.days (FinancialRegulation.paymentDays (edfCategory indirectPaidByCommission c) +
      suspendedDays))

/-- Art. 25(3): the amount charged to the allocation of the contract and the shortfall charged
    to the accounts of Art. 1(6) of the Internal Agreement (see Assumptions). -/
def chargeSplit (remaining cost : Nat) : Nat × Nat := (min remaining cost, cost - min remaining cost)

/-- Art. 25(3): the two parts add up to the cost. -/
theorem chargeSplit_sum (remaining cost : Nat) :
    (chargeSplit remaining cost).1 + (chargeSplit remaining cost).2 = cost := by
  simp only [chargeSplit]; omega

/-! ## Accounts, reporting and discharge (Arts. 38, 39, 41, 44, 46, 51 and 52) -/

/-- Art. 39(1): the report on financial implementation for year `y` goes to the accounting
    officer by 15 March of year y+1. -/
def financialImplementationReportDeadline (y : Nat) : Date := ⟨y + 1, 3, 15⟩

/-- Art. 51(3): the EIB's draft documents by 28 February of year y+1. -/
def eibDraftDeadline (y : Nat) : Date := ⟨y + 1, 2, 28⟩

/-- Art. 51(3), second sentence: the EIB's report on financial management by 31 March. -/
def eibFinancialManagementReportDeadline (y : Nat) : Date := ⟨y + 1, 3, 31⟩

/-- Art. 38(2): provisional accounts to the Court of Auditors by 31 March of year y+1. -/
def provisionalAccountsDeadline (y : Nat) : Date := ⟨y + 1, 3, 31⟩

/-- Art. 38(2), second subparagraph: Court of Auditors observations by 15 June of year y+1. -/
def courtObservationsDeadline (y : Nat) : Date := ⟨y + 1, 6, 15⟩

/-- Art. 51(3): the EIB's final documents by 30 June of year y+1. -/
def eibFinalDeadline (y : Nat) : Date := ⟨y + 1, 6, 30⟩

/-- Art. 38(3): final accounts and the representation letter by 31 July of year y+1. -/
def finalAccountsDeadline (y : Nat) : Date := ⟨y + 1, 7, 31⟩

/-- Art. 38(3), fourth subparagraph: publication of the final accounts with the statement of
    assurance by 15 November of year y+1. -/
def publicationDeadline (y : Nat) : Date := ⟨y + 1, 11, 15⟩

/-- Art. 44(1) with Art. 266(1) FR (formerly Art. 260(1) of 2018/1046): the discharge is given
    before 15 May of year y+2; this is the first day too late. -/
def dischargeLimit (y : Nat) : Date := ⟨y + 2, 5, 15⟩

/-- Art. 44(1) with Art. 266(1) FR: the European Parliament gives discharge on a recommendation
    of the Council acting by qualified majority. -/
structure Discharge where
  /-- The financial year concerned. -/
  year : Nat
  /-- The date of the Council recommendation, if any. -/
  councilRecommendation : Option Date
  /-- Whether the recommendation was adopted by qualified majority. -/
  qualifiedMajority : Bool
  /-- The date of the European Parliament's decision. -/
  parliamentDecision : Date
  deriving Repr

/-- Art. 44(1) with Art. 266(1) FR: the discharge follows a qualified-majority Council
    recommendation. -/
def Discharge.procedural (d : Discharge) : Bool :=
  match d.councilRecommendation with
  | some r => d.qualifiedMajority && decide (r ≤ d.parliamentDecision)
  | none => false

/-- Art. 44(1) with Art. 266(1) FR: the discharge is given before 15 May of year n+2. -/
def Discharge.inTime (d : Discharge) : Bool := decide (d.parliamentDecision < dischargeLimit d.year)

/-- Art. 44(1) with Art. 266(2) FR: if the deadline is missed, the Parliament or the Council
    informs the Commission of the reasons. -/
def Discharge.reasonsDue (d : Discharge) : Bool := !d.inTime

/-- Art. 44(1) with Art. 266(1) FR: no discharge without a Council recommendation. -/
theorem no_discharge_without_recommendation (d : Discharge) (h : d.councilRecommendation = none) :
    d.procedural = false := by
  simp [Discharge.procedural, h]

/-- Arts. 44(2), 49(1) and 52: the two parts of the 11th EDF resources. -/
inductive Manager where
  /-- Art. 14(2): resources managed by the Commission. -/
  | commission
  /-- Part Two: Investment Facility resources managed by the EIB. -/
  | eib
  deriving DecidableEq, Repr

/-- Arts. 44(2) and 52: the discharge route of each part. -/
inductive DischargeRoute where
  /-- Art. 44: discharge by the European Parliament. -/
  | parliament
  /-- Art. 52: the EIB's audit and discharge procedures for third-party mandates. -/
  | eibThirdPartyMandate
  deriving DecidableEq, Repr

/-- Arts. 44(2) and 52: the discharge decision covers the Commission part only. -/
def Manager.dischargeRoute : Manager → DischargeRoute
  | .commission => .parliament
  | .eib => .eibThirdPartyMandate

/-- Art. 41(5): accounting records on the fulfilment of a commitment are kept five years from
    the discharge decision for the year in which the commitment was closed. -/
def recordsKeptUntil (dischargeDecision : Date) : Date := dischargeDecision.addMonths 60

/-- Art. 46: the EIB sends its estimates of commitments and payments before 1 September of
    each year. -/
def eibEstimatesInTime (y : Nat) (sent : Date) : Bool := decide (sent < (⟨y, 9, 1⟩ : Date))

/-- Art. 47(2): the date of Art. 1(5) of the Internal Agreement is 31 December 2030. -/
def investmentFacilityDate : Date := ⟨2030, 12, 31⟩

/-- Art. 47(3): Investment Facility proceeds meet financial obligations after 31 December
    2030. -/
def proceedsForObligations (d : Date) : Bool := decide (investmentFacilityDate < d)

/-- Arts. 38, 39, 44 and 51: for every financial year, the reporting deadlines come in order
    and the discharge limit falls after the publication of the final accounts. -/
theorem accounts_timetable_ordered (y : Nat) :
    eibDraftDeadline y < financialImplementationReportDeadline y ∧
      financialImplementationReportDeadline y < provisionalAccountsDeadline y ∧
      provisionalAccountsDeadline y < courtObservationsDeadline y ∧
      courtObservationsDeadline y < eibFinalDeadline y ∧
      eibFinalDeadline y < finalAccountsDeadline y ∧
      finalAccountsDeadline y < publicationDeadline y ∧
      publicationDeadline y < dischargeLimit y := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact lt_of_key (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (by simp only [eibDraftDeadline, financialImplementationReportDeadline, Date.key]; omega)
  · exact lt_of_key (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (by simp only [financialImplementationReportDeadline, provisionalAccountsDeadline,
        Date.key]; omega)
  · exact lt_of_key (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (by simp only [provisionalAccountsDeadline, courtObservationsDeadline, Date.key]; omega)
  · exact lt_of_key (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (by simp only [courtObservationsDeadline, eibFinalDeadline, Date.key]; omega)
  · exact lt_of_key (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (by simp only [eibFinalDeadline, finalAccountsDeadline, Date.key]; omega)
  · exact lt_of_key (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (by simp only [finalAccountsDeadline, publicationDeadline, Date.key]; omega)
  · exact lt_of_key (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (valid_mk (by omega) (by omega) (by omega) (by omega) (by omega))
      (by simp only [publicationDeadline, dischargeLimit, Date.key]; omega)

/-! ## Transitional provisions (Arts. 55 to 57) -/

/-- Art. 55, first paragraph: remaining balances of previous EDFs reduce the Member States'
    contributions under Art. 1(2)(a) of the Internal Agreement unless the Council unanimously
    decides otherwise. -/
def balancesReduceContributions (councilUnanimouslyOtherwise : Bool) : Bool :=
  !councilUnanimouslyOtherwise

/-- Art. 55, second paragraph: the reduction for one Member State, in proportion to its
    contributions to the 9th and 10th EDF. -/
def reductionFor (balances contribution9And10 total9And10 : Nat) : Nat :=
  share balances contribution9And10 total9And10

/-- Art. 56: the European Development Funds. -/
inductive EDF where
  | eighth
  | ninth
  | tenth
  | eleventh
  deriving DecidableEq, Repr

/-- Art. 56: the Regulation applies to operations of previous EDFs, but not to their
    Investment Facility. -/
def regulationApplies (f : EDF) (investmentFacility : Bool) : Bool :=
  f == .eleventh || !investmentFacility

/-- Art. 57: the contribution procedure of Arts. 19 to 22 applies first to the contributions of
    year n+2 where the Internal Agreement enters into force between 1 October of year n and
    30 September of year n+1. -/
def firstContributionYear (internalAgreementInForce : Date) : Nat :=
  if 10 ≤ internalAgreementInForce.month then internalAgreementInForce.year + 2
  else internalAgreementInForce.year + 1

/-- Art. 57: the first contribution year is one or two years after the entry into force of the
    Internal Agreement. -/
theorem firstContributionYear_bounds (d : Date) :
    d.year + 1 ≤ firstContributionYear d ∧ firstContributionYear d ≤ d.year + 2 := by
  unfold firstContributionYear; split <;> omega

end EuLaw.Programmes.EDFFinancial
