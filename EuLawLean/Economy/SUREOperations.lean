import EuLawLean.Economy.SURE

/-!
# SURE, Council Regulation (EU) 2020/672: borrowing, loan agreement, guarantees and reports

Council Regulation (EU) 2020/672 of 19 May 2020, OJ L 159, 20.5.2020, p. 1,
ELI <http://data.europa.eu/eli/reg/2020/672/oj>, CELEX 32020R0672; text read on CELLAR on
25 December 2026. This module completes `SURE.lean` with Arts. 1, 2, 3(1), 4, 6(2) and (4), 8(2)
and (4), 10, 11, 12(2), 13(1) and 14.

## Assumptions

* Art. 8(2) and 13(1) refer to Art. 220(5) of Regulation (EU, Euratom) 2018/1046: the provisions
  required there (checks and audits, prevention of fraud, information duties of the beneficiary,
  recovery) are Boolean inputs, one per subject. That Regulation was recast by Regulation (EU,
  Euratom) 2024/2509; the reference is kept as in the text.
* Art. 11(4): the reimbursement of the other Member States is computed pro rata to their
  additional contributions, a reading of "from the amounts recovered", rounded down.
* The GNI figures of the 2020 budget (Art. 12(1)) remain parameters.
-/

namespace EuLaw.Economy.SURE

open EuLaw.Time
open EuLaw.Institutions (MemberState allStates)

/-! ## Subject matter, complementarity, request (Arts. 1 to 4) -/

/-- Art. 1(2): the disturbance of a Member State. -/
structure Disturbance where
  /-- Severe economic disturbance experienced. -/
  experienced : Bool
  /-- Or seriously threatened. -/
  seriouslyThreatened : Bool
  /-- Caused by the COVID-19 outbreak. -/
  byCovid : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1), (2): the Member State is within the scope of the Instrument. -/
def Disturbance.inScope (d : Disturbance) : Bool :=
  (d.experienced || d.seriouslyThreatened) && d.byCovid

/-- Art. 1(2): a serious threat is enough. -/
theorem threat_suffices : (Disturbance.mk false true true).inScope = true := rfl

/-- Arts. 2 and 3(1): the increase in public expenditure which the assistance helps with: actual
    and possibly planned, in cents. -/
structure Expenditure where
  actual : Nat
  planned : Nat
  deriving DecidableEq, Repr

/-- Art. 2: the Instrument complements national measures: the assistance does not exceed the
    increase in expenditure it helps to cover, and nothing is paid without national measures. -/
def complementary (e : Expenditure) (nationalMeasures : Bool) (assistance : Nat) : Bool :=
  nationalMeasures && decide (assistance ≤ e.actual + e.planned)

/-- Art. 2: without national measures there is nothing to complement. -/
theorem nothing_to_complement (e : Expenditure) (a : Nat) : complementary e false a = false := rfl

/-- Arts. 3(1) and 13(2): a request resting on planned expenditure carries the six-monthly
    information duty. -/
def requestNeedsFollowUp (e : Expenditure) : Bool := plannedExpenditureInfoDue (decide (0 < e.planned))

/-- Art. 4: the forms of assistance. -/
inductive AssistanceForm where
  | loan | grant | guarantee
  deriving DecidableEq, Repr

/-- Art. 4: only a loan of the Union. -/
def AssistanceForm.allowed (f : AssistanceForm) : Bool := f == .loan

/-- Art. 4: where the Commission borrows on behalf of the Union. -/
inductive BorrowingSource where
  | capitalMarkets | financialInstitutions
  deriving DecidableEq, Repr

/-- Art. 4: the Commission may borrow `amount` in accordance with a Council implementing decision
    granting `granted`, of which `borrowed` has already been raised. -/
def mayBorrow (councilDecision : Bool) (granted borrowed amount : Nat) : Bool :=
  councilDecision && decide (borrowed + amount ≤ granted)

/-- Art. 4: no borrowing without a Council implementing decision. -/
theorem no_borrowing_without_decision (g b a : Nat) : mayBorrow false g b a = false := rfl

/-! ## Procedure (Art. 6(2), (4)) -/

/-- Art. 6(2): the checks of the Commission before its proposal, prudential rules (Art. 9)
    included. -/
def mayPropose (p : Procedure) (prudentialRulesOk : Bool) : Bool :=
  p.consulted && p.evidence && p.increaseVerified && prudentialRulesOk

/-- Art. 6(4): the principles applied by the Council. -/
inductive CouncilPrinciple where
  | equalTreatment | solidarity | proportionality | transparency
  deriving DecidableEq, Repr

/-- Art. 6(4): what the Council considers: the needs of the requesting State and the requests
    submitted or planned by others: the assistance left once the other requests are counted. -/
def roomAfterOtherRequests (granted otherRequests : Nat) : Nat := maxAmount - (granted + otherRequests)

/-- Arts. 5 and 6(4): the room never exceeds the maximum amount. -/
theorem room_le_max (g o : Nat) : roomAfterOtherRequests g o ≤ maxAmount := Nat.sub_le _ _

/-! ## Loan agreement (Arts. 8(2), (4), 10, 13(1)) -/

/-- Arts. 8(2) and 13(1): the loan agreement. -/
structure LoanAgreement where
  /-- Art. 8(2): between the beneficiary Member State and the Commission. -/
  betweenStateAndCommission : Bool
  /-- Art. 8(2): the characteristics of the loan. -/
  characteristics : Bool
  /-- Arts. 8(2), 13(1): controls and audits. -/
  controlsAndAudits : Bool
  /-- Art. 8(2): measures against irregularities and fraud. -/
  fraudPrevention : Bool
  /-- Art. 8(2): early repayment or recovery where fraud is established. -/
  recovery : Bool
  deriving DecidableEq, Repr

/-- Arts. 8(2) and 13(1): the agreement has the required content. -/
def LoanAgreement.complete (a : LoanAgreement) : Bool :=
  a.betweenStateAndCommission && a.characteristics && a.controlsAndAudits && a.fraudPrevention &&
    a.recovery

/-- Art. 13(1): an agreement without controls and audits is incomplete. -/
theorem audits_required (a : LoanAgreement) (h : a.controlsAndAudits = false) :
    a.complete = false := by simp [LoanAgreement.complete, h]

/-- Art. 8(3), (4): a refinancing or restructuring is carried out properly: allowed, and the
    Economic and Financial Committee kept informed. -/
def refinancingProper (requested : Bool) (oldRate newRate : Nat) (committeeInformed : Bool) : Bool :=
  mayRefinance requested oldRate newRate && committeeInformed

/-- Art. 10(1), (2): the administration of the loan. -/
structure Administration where
  /-- Art. 10(1): arrangements of the Commission with the European Central Bank. -/
  ecbArrangements : Bool
  /-- Art. 10(2): special account of the beneficiary with its national central bank. -/
  specialAccount : Bool
  /-- Art. 10(2): day number of the transfer of principal and interest. -/
  transferred : Nat
  deriving DecidableEq, Repr

/-- Art. 10: properly administered: the transfer reaches the account 20 TARGET2 business days
    before the due date at the latest. -/
def Administration.ok (a : Administration) (hol : List Date) (due : Date) : Bool :=
  a.ecbArrangements && a.specialAccount && decide (a.transferred ≤ transferDayNumber hol due)

/-! ## Guarantees (Art. 11) -/

/-- Art. 11(1), (3): a contribution: voluntary, by an agreement with the Commission which sets out
    the payment conditions. -/
structure Contribution where
  guarantee : Guarantee
  agreementConcluded : Bool
  paymentConditions : Bool

/-- Art. 11(1) to (3): the contribution counts. -/
def Contribution.effective (c : Contribution) : Bool :=
  c.guarantee.valid && c.agreementConcluded && c.paymentConditions

/-- Art. 11(4): what a defaulting Member State still owes after paying `paid` of `called`: the
    additional calls on the others do not reduce it. -/
def remainsLiable (called paid _additionalCallsOnOthers : Nat) : Nat := called - paid

/-- Art. 11(4): the calls on the others leave the liability untouched. -/
theorem liability_unchanged (c p x y : Nat) : remainsLiable c p x = remainsLiable c p y := rfl

/-- Art. 11(4): reimbursement of a Member State which paid `additional` of the `totalAdditional`
    contributions, from the amount `recovered` from the defaulter. -/
def reimbursement (recovered additional totalAdditional : Nat) : Nat :=
  min recovered totalAdditional * additional / totalAdditional

/-- Art. 11(4): no Member State is reimbursed more than it paid in addition. -/
theorem reimbursement_le (r a t : Nat) : reimbursement r a t ≤ a := by
  unfold reimbursement
  apply Nat.div_le_of_le_mul
  exact Nat.mul_le_mul_right a (Nat.min_le_right r t)

/-- Art. 11(4): once the whole amount is recovered, each is reimbursed in full. -/
theorem full_recovery (r a t : Nat) (ht : 0 < t) (h : t ≤ r) : reimbursement r a t = a := by
  unfold reimbursement
  rw [Nat.min_eq_right h, Nat.mul_comm, Nat.mul_div_cancel _ ht]

/-- Art. 11(5): the examination of the own-resources margin before a call, in cents. -/
structure MarginExamination where
  /-- Margin available under the own-resources ceiling for payment appropriations. -/
  margin : Nat
  /-- Part the Commission deems sustainable, given contingent liabilities (the balance of payments
      facility of Regulation 332/2002 included) and the general budget. -/
  sustainable : Nat
  deriving DecidableEq, Repr

/-- Art. 11(5): the amount drawn on the margin for a need of `need`. -/
def MarginExamination.drawn (m : MarginExamination) (need : Nat) : Nat :=
  min need (min m.margin m.sustainable)

/-- Art. 11(5): the amount then called on the guarantees. -/
def MarginExamination.toCall (m : MarginExamination) (need : Nat) : Nat := need - m.drawn need

/-- Art. 11(5): margin and calls together cover the need. -/
theorem margin_and_call (m : MarginExamination) (n : Nat) : m.drawn n + m.toCall n = n := by
  have : m.drawn n ≤ n := Nat.min_le_left _ _
  unfold MarginExamination.toCall
  omega

/-- Art. 11(5), last sentence: the call tells the Member States how far the margin was drawn. -/
def callProper (g : Guarantee) (marginExamined informsOfMargin : Bool) : Bool :=
  mayCall g marginExamined && informsOfMargin

/-- Art. 11(6): amounts called are external assigned revenue for the Instrument (Art. 21(5) of
    Regulation (EU, Euratom) 2018/1046): they may be used for the Instrument only. -/
def mayUseCalledAmounts (forInstrument : Bool) : Bool := forInstrument

/-! ## Availability and reports (Arts. 12(2), 14) -/

/-- Art. 12(1), (2): when the Instrument becomes available the Commission informs the Council. -/
def informCouncil (gni c : MemberState → Nat) (tol : Nat) : Bool := available gni c tol

/-- Art. 14(1): the addressees of the report. -/
inductive ReportAddressee where
  | europeanParliament | council | economicAndFinancialCommittee | employmentCommittee
  deriving DecidableEq, Repr

/-- Art. 14(1): the content of the report. -/
inductive ReportContent where
  | useOfAssistance | outstandingAmounts | repaymentSchedule | continuationOfOccurrences
  deriving DecidableEq, Repr

/-- Art. 14(1): the `k`th report is in order: in time, sent to all four, with all the content. -/
def reportOk (availableOn sent : Date) (k : Nat) (to : List ReportAddressee)
    (content : List ReportContent) : Bool :=
  decide (sent ≤ reportDeadline availableOn k) &&
    [ReportAddressee.europeanParliament, .council, .economicAndFinancialCommittee,
      .employmentCommittee].all to.contains &&
    [ReportContent.useOfAssistance, .outstandingAmounts, .repaymentSchedule,
      .continuationOfOccurrences].all content.contains

/-! ## Concrete cases -/

#guard AssistanceForm.allowed .loan
#guard !AssistanceForm.allowed .grant
#guard mayBorrow true 1000 600 400
#guard !mayBorrow true 1000 600 401
#guard requestNeedsFollowUp ⟨100, 1⟩
#guard !requestNeedsFollowUp ⟨100, 0⟩
#guard reimbursement 50 30 100 == 15
#guard remainsLiable 100 40 60 == 60
#guard (MarginExamination.mk 80 30).toCall 100 == 70
#guard !refinancingProper true 50 40 false
#guard !reportOk ⟨2020, 9, 22⟩ ⟨2021, 3, 23⟩ 0 [] []

end EuLaw.Economy.SURE
