import EuLawLean.Budget.FinancialInterests
import EuLawLean.Procurement.Thresholds

/-!
# Regulation (EU, Euratom) 2024/2509: the Financial Regulation (recast)

## Sources

* Regulation (EU, Euratom) 2024/2509 of the European Parliament and of the Council of
  23 September 2024 on the financial rules applicable to the general budget of the Union
  (recast), OJ L, 2024/2509, 26.9.2024, CELEX 32024R2509, ELI
  <http://data.europa.eu/eli/reg/2024/2509/oj>.
* Version used: the original text 32024R2509, retrieved from CELLAR on 11 December 2026.
  CELLAR records no amending act and no corrigendum, so the original text is the text in
  force.
* Art. 4 applies Regulation (EEC, Euratom) No 1182/71 to every deadline of the Regulation:
  the deadlines below use `EuLaw.Time.Reg1182_71.periodEnd`.
* Art. 138(1)(f) refers to the irregularity of Art. 1(2) of Regulation (EC, Euratom)
  No 2988/95 and Art. 141(2) to its limitation period (Art. 3), both modelled in
  `EuLaw.Budget.FinancialInterests` and reused here.
* Art. 178(1) refers to the thresholds of Art. 4(a) and (b) of Directive 2014/24/EU, modelled
  in `EuLaw.Procurement` (`Thresholds`, in euros, which this module converts to cents).

No judgment of the Court of Justice is cited. No pending proposal is modelled.

## Checked figures and rules

* Art. 4: Regulation 1182/71 applies to the deadlines unless otherwise provided.
* Art. 6(1): nine budgetary principles (unity, budgetary accuracy, annuality, equilibrium,
  unit of account, universality, specification, sound financial management, transparency).
* Art. 9: the financial year runs from 1 January to 31 December.
* Art. 11(2): from 15 October, advance commitments against the following year's
  appropriations: routine administrative expenditure up to one quarter, EAGF routine
  management expenditure up to three quarters, of the current year's appropriations.
* Art. 12(2): non-automatic carry-overs to the following year only: (a) commitment until
  31 March of the following year, building projects until 31 December; (b) basic act adopted
  in the final quarter, commitment until 31 December; (c) payment appropriations; (d) EAGF
  actions, capped by the adjustment of direct payments within 2 % of the initial
  appropriations. Art. 12(3): decision by 15 February, information by 15 March. Art. 12(4):
  automatic carry-overs. Art. 12(7): non-differentiated appropriations paid until the end of
  the following year. Art. 12(8): no carry-over of reserves and staff expenditure (except
  under paragraph 4).
* Art. 16: provisional twelfths: commitments per chapter up to one quarter plus one twelfth
  per elapsed month, within the draft budget; payments monthly up to one twelfth of the
  preceding year and of the draft; up to four twelfths by Council decision, in force 30 days
  after adoption unless the Parliament reduces or waives.
* Art. 17(1): revenue and payment appropriations in balance.
* Art. 98(2): debit note within five years from when the institution could claim the debt,
  unless the delay was caused by the debtor.
* Art. 99: default interest: ECB main refinancing rate plus 8 points (supply or service
  contracts) or 3.5 points (other cases and fines, Art. 99(4)), from the day following the
  deadline to the day of repayment in full; a negative overall rate is set at zero (Art. 99(5)).
* Art. 104: additional time for payment (written reasoned request, interest undertaking,
  guarantee or third-party guarantee, or waiver of the guarantee in financial distress).
* Art. 105: limitation period of five years; start; interruption by notified acts; new period
  from the day following the interruption; legal action; additional time; no recovery after
  expiry.
* Art. 116(1): 90, 60 and 30 calendar days; Art. 116(2) and (3): from registration of the
  request; four essential elements; rejection notified within 30 calendar days; Art. 116(4):
  suspension; Art. 116(5): late-payment interest at the Art. 99(2) rates, except for Member
  States, the EIB and the EIF; interest of EUR 200 or less paid only on a request within two
  months of receiving late payment.
* Art. 138(1): nine exclusion situations, points (a) to (i); Art. 138(7): final decision on a
  provisional exclusion no later than 14 days after the panel's recommendation.
* Art. 139(1) and (4)(b): declarations and evidence reused for at most one year.
* Art. 140(1) and (2): financial penalty for points (c) to (i), not on a recipient who
  disclosed the situation, capped at 10 % of the legal commitment (or of the beneficiary's
  grant amount).
* Art. 141(1): maximum duration: the duration set by a final judgment or decision, otherwise
  five years for points (d) and (i), three years for (c) and (e) to (h); points (a) and (b):
  as long as the situation lasts. Art. 141(2): limitation of five years from the conduct (or
  its end) or from the final judgment, interrupted by notified acts; point (f) follows Art. 3
  of Regulation 2988/95.
* Art. 178: thresholds of Art. 4(a) and (b) of Directive 2014/24/EU, EUR 300 000 for supply
  and service contracts of Union delegations; standstill of 10 days (electronic) or 15 days,
  running from the day after dispatch of the notifications (Annex I, point 36.1(a)), with the
  four exceptions of Annex I, point 36.2.
* Annex I, point 14: middle value above EUR 60 000 (delegations EUR 100 000 to 300 000), low
  value above EUR 15 000 (delegations EUR 20 000), very low value up to EUR 15 000
  (delegations EUR 20 000); payment against invoices up to EUR 1 000 (delegations
  EUR 20 000).
* Annex I, point 24: minimum time limits of 37 days (open, tenders), 32 days (requests to
  participate), 30 days (restricted or negotiated, tenders), 10 days (dynamic purchasing
  system, tenders; procedures after a call for expression of interest), plus five days in the
  cases of point 24.1, minus five days for electronic tenders in open and restricted
  procedures (point 24.7).
* Art. 280: entry into force on the third day following publication (29 September 2024);
  application from 30 September 2024; Art. 48(2)(b) until 31 December 2027.

## Assumptions

* Art. 116(1): "calendar days" counts every day, as Art. 3(3) of Regulation 1182/71 does, but
  Art. 4 still applies Art. 3(4) of that Regulation: a time limit ending on a Saturday, Sunday
  or public holiday ends on the next working day.
* Art. 116(4): a suspension is modelled as a number of days added to the time limit (the
  remaining time runs again from receipt of the information).
* Arts. 99(2) and 116(5): the reference ECB rate is an input in basis points; interest is
  simple interest on an actual/365 basis, rounded down to the cent. The Regulation fixes no
  day-count convention. For Art. 116(5), the reference month is read as the month in which
  the payment time limit expires.
* Art. 105: the period "begins to run" on a date read as a period of five years from that
  event under Art. 3(1) of Regulation 1182/71 (the day itself not counted). Restarts must be
  supplied in chronological order; a restart counts only if its trigger falls within the
  period then running. A legal action (Art. 105(5)) restarts the period from the judgment or
  settlement.
* Art. 141(1): where a final judgment or decision exists but sets no duration (Art. 138(3),
  second subparagraph), the caps of point (b) are applied. Points (a) and (b) of Art. 138(1)
  have no cap, whatever a final decision says.
* Art. 141(2): where both the conduct and the final judgment can start the period ("any of
  the following"), the later of the two is used. For point (f), the four years of Art. 3(1)
  of Regulation 2988/95 run from `Irregularity.start`, without interruption; the
  interruption and absolute limit rules of that Article are modelled in
  `EuLaw.Budget.FinancialInterests` (`Proceedings`) and not recomputed here.
* Raw day counts, without the Art. 3(4) extension of Regulation 1182/71: the entry into force
  of the Council decision 30 days after adoption (Art. 16(4); an entry into force is not a
  deadline for anyone), the minimum time limits of Annex I, point 24 (a minimum period set by
  the contracting authority, not a deadline it must meet) and the one-year reuse of
  declarations and evidence (Art. 139; an age limit on a document).
* Art. 140(1): the penalty "in addition to" an exclusion needs a systemic and recurrent
  conduct, a Boolean input; the alternative to exclusion presupposes disproportion under
  Art. 138(4), not checked.
* Art. 16(2): the number of months elapsed is an input; amounts are rounded down. Art. 16(4):
  the "total of four provisional twelfths" is read as including the automatic twelfth.
* Art. 178(2): the standstill applies when the value "exceeds" the threshold, strictly, while
  Annex I, point 14.2 classes a contract as middle value when it is "below" the threshold;
  a contract of exactly the threshold is therefore above the middle class but needs no
  standstill under the literal text.
* Annex I, point 14.2: for works contracts of Union delegations between EUR 300 000 and the
  works threshold the text gives no class; the model returns `none`.

## Not modelled

Arts. 1 to 3, 5, 7, 8, 10, 13 to 15, 18 to 97 (other budgetary principles in detail,
budget establishment and structure, implementation modes, financial actors, accounting),
Arts. 100 to 103 and 106 to 115, 117 to 137 (except as cited), 142 to 177, 179 to 279
(procurement procedures, grants, prizes, financial instruments, guarantees, trust funds,
external action, buildings, final provisions), Annex I except points 14, 24 and 36 (the
suspension of signature in point 36.1 and the standstill start of point 36.1(b) are not
modelled).
-/

namespace EuLaw.Budget.FinancialRegulation

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 280: dates -/

/-- Art. 280: publication in the Official Journal, OJ L, 2024/2509, 26.9.2024. -/
def published : Date := ⟨2024, 9, 26⟩

/-- Art. 280, first paragraph: entry into force on the third day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 280, first paragraph: 29 September 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 9, 29⟩ := by decide

/-- Art. 280, second paragraph: application from 30 September 2024. -/
def applicationDate : Date := ⟨2024, 9, 30⟩

/-- Art. 280, third paragraph: Art. 48(2)(b) applies until 31 December 2027. -/
def art48_2bUntil : Date := ⟨2027, 12, 31⟩

/-- Art. 280: the Regulation applies the day after its entry into force. -/
theorem entryIntoForce_lt_application : entryIntoForce < applicationDate := by decide

/-! ## Arts. 6 and 9: budgetary principles and the financial year -/

/-- Art. 6(1): the budgetary principles. -/
inductive Principle where
  | unity
  | budgetaryAccuracy
  | annuality
  | equilibrium
  | unitOfAccount
  | universality
  | specification
  | soundFinancialManagement
  | transparency
  deriving DecidableEq, Repr

/-- Art. 6(1): the nine principles, in the order of the text. -/
def principles : List Principle :=
  [.unity, .budgetaryAccuracy, .annuality, .equilibrium, .unitOfAccount, .universality,
   .specification, .soundFinancialManagement, .transparency]

/-- Art. 6(1): the list is complete and has nine entries. -/
theorem principles_complete (p : Principle) : p ∈ principles ∧ principles.length = 9 := by
  cases p <;> decide

/-- Art. 9: the first day of financial year `y`. -/
def yearStart (y : Nat) : Date := ⟨y, 1, 1⟩

/-- Art. 9: the last day of financial year `y`. -/
def yearEnd (y : Nat) : Date := ⟨y, 12, 31⟩

/-- Art. 9: the financial year to which a day belongs. -/
def financialYear (d : Date) : Nat := d.year

/-- Art. 17(1): revenue and payment appropriations are in balance (amounts in cents). -/
def balanced (revenue paymentAppropriations : Nat) : Bool := revenue == paymentAppropriations

/-! ## Art. 11(2): advance commitments -/

/-- Art. 11(2): the two kinds of expenditure that may be committed in advance. -/
inductive AdvanceKind where
  /-- Point (a): routine administrative expenditure approved in the last budget. -/
  | routineAdministrative
  /-- Point (b): routine EAGF management expenditure based on an existing basic act. -/
  | eagfRoutine
  deriving DecidableEq, Repr

/-- Art. 11(2): advance commitments are possible as of 15 October of year `y`. -/
def advanceCommitmentFrom (y : Nat) : Date := ⟨y, 10, 15⟩

/-- Art. 11(2)(a) and (b): the ceiling, one quarter or three quarters of the corresponding
    appropriations of the current year (in cents, rounded down). -/
def advanceCap : AdvanceKind → Nat → Nat
  | .routineAdministrative, current => current / 4
  | .eagfRoutine, current => current * 3 / 4

/-- Art. 11(2): the EAGF ceiling is never below the administrative one. -/
theorem advanceCap_admin_le_eagf (current : Nat) :
    advanceCap .routineAdministrative current ≤ advanceCap .eagfRoutine current := by
  simp only [advanceCap]; omega

/-! ## Art. 12: cancellation and carry-over -/

/-- Art. 12(2), first subparagraph: the carry-overs decided by the institution. -/
inductive CarryOver where
  /-- Point (a): most preparatory stages of the commitment completed by 31 December;
      `building` for non-differentiated appropriations related to building projects. -/
  | preparatoryStages (building : Bool)
  /-- Point (b): basic act adopted in the final quarter, not committed by 31 December. -/
  | lateBasicAct
  /-- Point (c): payment appropriations needed to cover existing commitments. -/
  | coverCommitments
  /-- Point (d): non-committed appropriations for the EAGF actions of Art. 5(2) of
      Regulation 2021/2116. -/
  | agriculturalActions
  deriving DecidableEq, Repr

/-- Art. 12(2)(a) and (b): the last day on which appropriations carried over from year `y` may
    be committed; `none` where the text sets no commitment deadline. -/
def CarryOver.commitUntil (y : Nat) : CarryOver → Option Date
  | .preparatoryStages false => some ⟨y + 1, 3, 31⟩
  | .preparatoryStages true => some ⟨y + 1, 12, 31⟩
  | .lateBasicAct => some ⟨y + 1, 12, 31⟩
  | .coverCommitments | .agriculturalActions => none

/-- Art. 12(2)(b): the basic act was adopted in the final quarter of year `y` and the
    appropriations could not be committed by 31 December. -/
def lateBasicActQualifies (y : Nat) (adopted : Date) (committedBy31Dec : Bool) : Bool :=
  adopted.year == y && adopted.month ≥ 10 && adopted.month ≤ 12 && !committedBy31Dec

/-- Art. 12(8): appropriations placed in reserve and staff expenditure are not carried over
    (without prejudice to Art. 12(4)). -/
def nonAutomaticCarryOverAllowed (inReserve staffExpenditure : Bool) : Bool :=
  !inReserve && !staffExpenditure

/-- Art. 12(3): the carry-over decision is taken by 15 February of the following year. -/
def decisionDeadline (y : Nat) : Date := ⟨y + 1, 2, 15⟩

/-- Art. 12(3): the Parliament and the Council are informed by 15 March of that year. -/
def informDeadline (y : Nat) : Date := ⟨y + 1, 3, 15⟩

/-- Art. 12(3): a carry-over decision on appropriations of year `y` is in time. -/
def decisionInTime (y : Nat) (decided : Date) : Bool := decided ≤ decisionDeadline y

/-- Art. 12(2), fourth subparagraph: the point (d) carry-over may not exceed the adjustment of
    direct payments of the preceding year, within 2 % of the initial appropriations (cents). -/
def agriculturalCarryOverCap (adjustment initialAppropriations : Nat) : Nat :=
  min adjustment (initialAppropriations * 200 / 10000)

/-- Art. 12(4): the automatic carry-overs. -/
inductive AutomaticCarryOver where
  /-- Point (a): Solidarity and Emergency Aid Reserve and EU Solidarity Fund. -/
  | solidarityReserve
  /-- Point (b): internal assigned revenue; `buildings` for lettings and sale of buildings
      and land, carried over until fully used. -/
  | internalAssigned (buildings : Bool)
  /-- Point (c): external assigned revenue, used until the programme or action is done. -/
  | externalAssigned
  /-- Point (d): EAGF payment appropriations resulting from suspensions. -/
  | eagfSuspension
  deriving DecidableEq, Repr

/-- Art. 12(4)(a) and (b): the last day of use of appropriations of year `y` carried over
    automatically; `none` where the text sets no calendar deadline. -/
def AutomaticCarryOver.usableUntil (y : Nat) : AutomaticCarryOver → Option Date
  | .solidarityReserve => some ⟨y + 1, 12, 31⟩
  | .internalAssigned false => some ⟨y + 1, 12, 31⟩
  | .internalAssigned true | .externalAssigned | .eagfSuspension => none

/-- Art. 12(7): non-differentiated appropriations legally committed at the end of year `y`
    are paid until the end of the following year. -/
def nonDifferentiatedPayableUntil (y : Nat) : Date := ⟨y + 1, 12, 31⟩

/-- Art. 12(2)(a): building projects get nine more months than other point (a)
    appropriations (compared by calendar key). -/
theorem building_later (y : Nat) :
    (Date.key ⟨y + 1, 3, 31⟩) < Date.key ⟨y + 1, 12, 31⟩ := by
  show (y + 1) * 10000 + 3 * 100 + 31 < (y + 1) * 10000 + 12 * 100 + 31
  omega

/-- Art. 12(3): the decision deadline precedes the information deadline. -/
theorem decision_before_inform (y : Nat) :
    (decisionDeadline y).key < (informDeadline y).key := by
  show (y + 1) * 10000 + 2 * 100 + 15 < (y + 1) * 10000 + 3 * 100 + 15
  omega

/-- Art. 12(2), fourth subparagraph: the point (d) carry-over never exceeds 2 % of the initial
    appropriations. -/
theorem agriculturalCarryOverCap_le (adj init : Nat) :
    agriculturalCarryOverCap adj init ≤ init * 200 / 10000 := by
  unfold agriculturalCarryOverCap; omega

/-! ## Art. 16: provisional twelfths -/

/-- Art. 16(2), first and second subparagraphs: the commitment ceiling of a chapter: one
    quarter of the preceding year's chapter plus one twelfth per elapsed month, within the
    chapter of the draft budget (cents, rounded down). -/
def commitmentCap (previous draft monthsElapsed : Nat) : Nat :=
  min (previous / 4 + previous * monthsElapsed / 12) draft

/-- Art. 16(2), third subparagraph: the monthly payment ceiling of a chapter: one twelfth of
    the preceding year's chapter, not exceeding one twelfth of the draft budget's chapter. -/
def monthlyPaymentCap (previous draft : Nat) : Nat :=
  min (previous / 12) (draft / 12)

/-- Art. 16(4), first subparagraph: the total number of provisional twelfths the Council may
    authorise: four, except in duly justified cases. -/
def twelfthsAllowed (total : Nat) (dulyJustified : Bool) : Bool :=
  total ≤ 4 || dulyJustified

/-- Art. 16(4), second subparagraph: the reaction of the European Parliament. -/
inductive ParliamentReaction where
  /-- No action within 30 days. -/
  | none
  /-- Point (a): a decision to reduce the expenditure, on the given day. -/
  | reduces (on : Date)
  /-- Point (b): information that it does not wish to reduce, on the given day. -/
  | noReduction (on : Date)
  deriving DecidableEq, Repr

/-- Art. 16(4), second subparagraph: the day on which the Council decision enters into force,
    or `none` when the Parliament reduced the expenditure in time (the Commission then submits
    a new proposal). -/
def councilDecisionInForce (adopted : Date) : ParliamentReaction → Option Date
  | .none => some (adopted.addDays 30)
  | .reduces d => if d < adopted.addDays 30 then none else some (adopted.addDays 30)
  | .noReduction d => if d < adopted.addDays 30 then some d else some (adopted.addDays 30)

/-- Art. 16(2): the commitment ceiling grows with the months elapsed. -/
theorem commitmentCap_mono (previous draft : Nat) {m n : Nat} (h : m ≤ n) :
    commitmentCap previous draft m ≤ commitmentCap previous draft n := by
  unfold commitmentCap
  have : previous * m / 12 ≤ previous * n / 12 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
  omega

/-- Art. 16(2): the commitment ceiling never exceeds the draft budget's chapter. -/
theorem commitmentCap_le_draft (previous draft m : Nat) :
    commitmentCap previous draft m ≤ draft := by
  unfold commitmentCap; omega

/-- Art. 16(2): the monthly payment ceiling never exceeds one twelfth of the preceding year. -/
theorem monthlyPaymentCap_le (previous draft : Nat) :
    monthlyPaymentCap previous draft ≤ previous / 12 := by
  unfold monthlyPaymentCap; omega

/-! ## Arts. 98, 99 and 104: debit note, default interest, additional time -/

/-- Art. 98(2), second subparagraph: the debit note is sent within five years from the time
    the institution could, in normal circumstances, claim its debt, unless the delay was
    caused by the debtor's conduct. -/
def debitNoteInTime (hol : List Date) (claimable sent : Date) (debtorCausedDelay : Bool) :
    Bool :=
  debtorCausedDelay || decide (sent.toDays ≤ periodEnd hol claimable (.years 5))

/-- Art. 99(2) and (4): the obligating event, which fixes the margin over the ECB rate. -/
inductive ObligatingEvent where
  /-- Art. 99(2)(a): a supply contract or a service contract. -/
  | supplyOrServiceContract
  /-- Art. 99(2)(b): all other cases. -/
  | other
  /-- Art. 99(4): a fine, other penalty or sanction. -/
  | fine
  deriving DecidableEq, Repr

/-- Art. 99(2) and (4): the margin, in basis points: 8 points or 3.5 points. -/
def margin : ObligatingEvent → Nat
  | .supplyOrServiceContract => 800
  | .other | .fine => 350

/-- Art. 99(2), (4) and (5): the default interest rate in basis points, from the ECB main
    refinancing rate (basis points, possibly negative); a negative total is set at zero. -/
def defaultRate (ecbBp : Int) (e : ObligatingEvent) : Nat :=
  (ecbBp + (margin e : Int)).toNat

/-- Art. 99(3): simple interest on `principal` cents at `rateBp` for `days` days
    (actual/365, rounded down; see Assumptions). -/
def interest (principal rateBp days : Nat) : Nat :=
  principal * rateBp * days / (10000 * 365)

/-- Art. 99(3): interest grows with the number of days. -/
theorem interest_mono_days (p r : Nat) {d₁ d₂ : Nat} (h : d₁ ≤ d₂) :
    interest p r d₁ ≤ interest p r d₂ :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Art. 99(2): interest grows with the rate. -/
theorem interest_mono_rate (p d : Nat) {r₁ r₂ : Nat} (h : r₁ ≤ r₂) :
    interest p r₁ d ≤ interest p r₂ d :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ h))

/-- Art. 99(2): the margin for supply and service contracts exceeds the general one. -/
theorem margin_supply_ge (e : ObligatingEvent) : margin e ≤ margin .supplyOrServiceContract := by
  cases e <;> decide

/-- Art. 99(2) and (5): the rate is the ECB rate plus the margin whenever that sum is not
    negative. -/
theorem defaultRate_eq (ecb : Nat) (e : ObligatingEvent) :
    defaultRate (ecb : Int) e = ecb + margin e := by
  unfold defaultRate; omega

/-- Art. 104: the conditions for additional time for payment. -/
structure AdditionalTimeRequest where
  /-- First paragraph: a written request of the debtor stating the reasons. -/
  writtenReasonedRequest : Bool
  /-- Point (a): undertaking to pay interest at the Art. 99 rate for the whole period. -/
  interestUndertaking : Bool
  /-- Point (b): a financial guarantee accepted by the accounting officer. -/
  guarantee : Bool := false
  /-- Second paragraph: a joint and several guarantee of an approved third party. -/
  thirdPartyGuarantee : Bool := false
  /-- Third paragraph: waiver of the guarantee in exceptional circumstances for a debtor in
      financial distress willing and able to pay. -/
  guaranteeWaived : Bool := false
  deriving DecidableEq, Repr

/-- Art. 104: additional time may be allowed. -/
def AdditionalTimeRequest.allowed (r : AdditionalTimeRequest) : Bool :=
  r.writtenReasonedRequest && r.interestUndertaking &&
    (r.guarantee || r.thirdPartyGuarantee || r.guaranteeWaived)

/-! ## Art. 105: limitation of entitlements -/

/-- Art. 105(3) to (6): an event restarting a limitation period: it counts if `trigger` falls
    within the period then running, and the new period runs from `restart`. -/
structure Restart where
  trigger : Date
  restart : Date
  deriving DecidableEq, Repr

/-- Art. 105(3) and (4), Art. 141(2): an interruption by a notified act; the new period
    begins on the following day. -/
def Restart.interruption (d : Date) : Restart := ⟨d, d⟩

/-- Art. 105(5): a legal action brought on `filed`; the new period does not begin until the
    judgment with force of res judicata or the settlement on `resolved`. -/
def Restart.legalAction (filed resolved : Date) : Restart := ⟨filed, resolved⟩

/-- Art. 105(6): additional time granted on `granted` (Art. 104); the new period begins the
    day following the expiry of the extended time on `expiry`. -/
def Restart.additionalTime (granted expiry : Date) : Restart := ⟨granted, expiry⟩

/-- Arts. 105 and 141(2): the event from which the last period runs, for a period of
    `years` years starting at `a` and the restarts `rs` in chronological order. -/
def chainAnchor (hol : List Date) (years : Nat) : Date → List Restart → Date
  | a, [] => a
  | a, r :: rs =>
    if r.trigger.toDays ≤ periodEnd hol a (.years years) ∧ a.toDays ≤ r.restart.toDays then
      chainAnchor hol years r.restart rs
    else chainAnchor hol years a rs

/-- Arts. 105 and 141(2): day number of the last day of the limitation period. -/
def limitationEnd (hol : List Date) (years : Nat) (start : Date) (rs : List Restart) : Nat :=
  periodEnd hol (chainAnchor hol years start rs) (.years years)

/-- Art. 105(1): the limitation period, five years. -/
def limitationYears : Nat := 5

/-- Art. 105: an entitlement of or against the Union. -/
structure Entitlement where
  /-- Art. 105(2): for the Union, the expiry of the debit-note deadline of Art. 98(4)(b); for
      a third party, the day payment is due under the legal commitment. -/
  start : Date
  /-- Art. 105(3) to (6): interruptions, legal actions and additional time. -/
  restarts : List Restart := []
  deriving Repr

/-- Art. 105: the last day of the limitation period. -/
def Entitlement.expiry (hol : List Date) (e : Entitlement) : Nat :=
  limitationEnd hol limitationYears e.start e.restarts

/-- Art. 105(7): the entitlement can still be recovered on `asOf`. -/
def Entitlement.recoverable (hol : List Date) (e : Entitlement) (asOf : Date) : Bool :=
  decide (asOf.toDays ≤ e.expiry hol)

/-- Helper for Arts. 105 and 141(2): restarts never move the anchor back. -/
theorem le_chainAnchor (hol : List Date) (n : Nat) :
    ∀ (rs : List Restart) (a : Date), a.toDays ≤ (chainAnchor hol n a rs).toDays
  | [], _ => Nat.le_refl _
  | r :: rs, a => by
    unfold chainAnchor
    split
    · rename_i h
      have h2 := le_chainAnchor hol n rs r.restart
      have h3 := h.2
      omega
    · exact le_chainAnchor hol n rs a

/-- Arts. 105(4) to (6): an interruption never shortens the limitation period. -/
theorem limitationEnd_ge (hol : List Date) (n : Nat) (a : Date) (rs : List Restart)
    (ha : a.Valid) (hv : (chainAnchor hol n a rs).Valid) :
    periodEnd hol a (.years n) ≤ limitationEnd hol n a rs :=
  periodEnd_mono ha hv (le_chainAnchor hol n rs a) hol _

/-- Art. 105(1) and (2): without restarts the period is five years from the start. -/
theorem expiry_no_restart (hol : List Date) (s : Date) :
    ({ start := s } : Entitlement).expiry hol = periodEnd hol s (.years 5) := rfl

/-! ## Art. 116: time limits for payments -/

/-- Art. 116(1): the three categories of payment. -/
inductive PaymentCategory where
  /-- Point (a): technical services or particularly complex actions, payment on approval of a
      report or certificate. -/
  | complexReport
  /-- Point (b): other agreements where payment depends on approval of a report or
      certificate. -/
  | report
  /-- Point (c): all other agreements. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 116(1): the time limit in calendar days. -/
def paymentDays : PaymentCategory → Nat
  | .complexReport => 90
  | .report => 60
  | .other => 30

/-- Art. 116(5): creditors; Member States, the EIB and the EIF get no late-payment interest. -/
inductive Creditor where
  | memberState
  | eib
  | eif
  | other
  deriving DecidableEq, Repr

/-- Art. 116(5), first subparagraph: the creditor is entitled to interest. -/
def Creditor.entitledToInterest : Creditor → Bool
  | .other => true
  | _ => false

/-- Art. 116(3), third subparagraph: the essential elements of a payment request. -/
structure PaymentRequest where
  creditorIdentification : Bool
  amount : Bool
  currency : Bool
  date : Bool
  deriving DecidableEq, Repr

/-- Art. 116(3), fifth subparagraph: a request missing an essential element is rejected. -/
def PaymentRequest.rejected (r : PaymentRequest) : Bool :=
  !(r.creditorIdentification && r.amount && r.currency && r.date)

/-- Art. 116(3), sixth subparagraph: the rejection is notified within 30 calendar days of
    receipt (day number). -/
def rejectionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 30)

/-- Art. 116(4): the grounds for suspending the time limit. -/
structure SuspensionGrounds where
  /-- Point (a): the amount is not due. -/
  notDue : Bool := false
  /-- Point (b): supporting documents not produced. -/
  documentsMissing : Bool := false
  /-- Second subparagraph: information putting in doubt the eligibility of expenditure. -/
  eligibilityDoubt : Bool := false
  deriving DecidableEq, Repr

/-- Art. 116(4): the time limit may be suspended. -/
def SuspensionGrounds.any (s : SuspensionGrounds) : Bool :=
  s.notDue || s.documentsMissing || s.eligibilityDoubt

/-- Art. 116: a payment case. -/
structure PaymentCase where
  /-- Art. 116(2) and (3): the day the request was registered (deemed receipt). -/
  received : Date
  category : PaymentCategory
  /-- Art. 116(4): days of suspension. -/
  suspendedDays : Nat := 0
  creditor : Creditor := .other
  /-- Art. 99(2): the obligating event (supply or service contract, or other). -/
  event : ObligatingEvent := .other
  /-- Art. 99(2): the ECB main refinancing rate, basis points. -/
  ecbBp : Int
  /-- The amount paid late, in cents. -/
  amount : Nat
  deriving Repr

/-- Art. 116(1), (2) and (4), with Art. 4: day number of the last day of the time limit. -/
def PaymentCase.deadline (hol : List Date) (c : PaymentCase) : Nat :=
  periodEnd hol c.received (.days (paymentDays c.category + c.suspendedDays))

/-- Art. 116(5)(b): days from the day following expiry up to the day of payment. -/
def PaymentCase.daysLate (hol : List Date) (c : PaymentCase) (paid : Date) : Nat :=
  paid.toDays - c.deadline hol

/-- Art. 116(5), first subparagraph: late-payment interest in cents. -/
def PaymentCase.lateInterest (hol : List Date) (c : PaymentCase) (paid : Date) : Nat :=
  if c.creditor.entitledToInterest then
    interest c.amount (defaultRate c.ecbBp c.event) (c.daysLate hol paid)
  else 0

/-- Art. 116(5), second subparagraph: interest of EUR 200 or less is paid only on a request
    submitted within two months of receiving the late payment. -/
def PaymentCase.interestPaid (hol : List Date) (c : PaymentCase) (paid : Date)
    (request : Option Date) : Nat :=
  let i := c.lateInterest hol paid
  if i ≤ 20000 then
    match request with
    | some r => if r.toDays ≤ periodEnd hol paid (.months 2) then i else 0
    | none => 0
  else i

/-- Helper for Art. 116(1): a longer period of two days or more never ends earlier. -/
theorem periodEnd_days_le (hol : List Date) (e : Date) {m n : Nat} (hm : 2 ≤ m) (h : m ≤ n) :
    periodEnd hol e (.days m) ≤ periodEnd hol e (.days n) := by
  have h1 := nextWorkingDay_mono hol (show e.toDays + m ≤ e.toDays + n by omega)
  have hm' : (decide (m ≥ 2)) = true := decide_eq_true hm
  have hn' : (decide (n ≥ 2)) = true := decide_eq_true (by omega)
  unfold periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay, hm', hn', ↓reduceIte]
  omega

/-- Art. 116(1): 30 ≤ 60 ≤ 90 calendar days. -/
theorem paymentDays_ordered :
    paymentDays .other ≤ paymentDays .report ∧
      paymentDays .report ≤ paymentDays .complexReport := by decide

/-- Art. 116(1): the deadlines are ordered in the same way, whatever the day of receipt and the
    suspension. -/
theorem deadline_ordered (hol : List Date) (r : Date) (s : Nat) :
    periodEnd hol r (.days (paymentDays .other + s)) ≤
        periodEnd hol r (.days (paymentDays .report + s)) ∧
      periodEnd hol r (.days (paymentDays .report + s)) ≤
        periodEnd hol r (.days (paymentDays .complexReport + s)) := by
  simp only [paymentDays]
  exact ⟨periodEnd_days_le hol r (by omega) (by omega),
    periodEnd_days_le hol r (by omega) (by omega)⟩

/-- Art. 116(1) with Art. 4: the time limit is never shorter than the calendar days. -/
theorem deadline_ge (hol : List Date) (c : PaymentCase) :
    c.received.toDays + paymentDays c.category ≤ c.deadline hol := by
  have := days_le_periodEnd hol c.received (paymentDays c.category + c.suspendedDays)
  unfold PaymentCase.deadline; omega

/-- Art. 116(5): late-payment interest grows with the day of payment. -/
theorem lateInterest_mono (hol : List Date) (c : PaymentCase) {p q : Date} (h : p ≤ q) :
    c.lateInterest hol p ≤ c.lateInterest hol q := by
  unfold PaymentCase.lateInterest
  split
  · apply interest_mono_days
    unfold PaymentCase.daysLate
    have : p.toDays ≤ q.toDays := h
    omega
  · exact Nat.le_refl _

/-- Art. 116(5): no interest when payment is made within the time limit. -/
theorem lateInterest_zero_on_time (hol : List Date) (c : PaymentCase) (paid : Date)
    (h : paid.toDays ≤ c.deadline hol) : c.lateInterest hol paid = 0 := by
  have hz : c.daysLate hol paid = 0 := by unfold PaymentCase.daysLate; omega
  unfold PaymentCase.lateInterest
  rw [hz]
  simp [interest]

/-- Art. 116(5): Member States, the EIB and the EIF get no late-payment interest. -/
theorem no_interest_excluded (hol : List Date) (c : PaymentCase) (paid : Date)
    (h : c.creditor ≠ .other) : c.lateInterest hol paid = 0 := by
  unfold PaymentCase.lateInterest
  cases hc : c.creditor <;> simp_all [Creditor.entitledToInterest]

/-- Art. 116(5), second subparagraph: interest above EUR 200 is paid without request. -/
theorem interestPaid_large (hol : List Date) (c : PaymentCase) (paid : Date)
    (r : Option Date) (h : 20000 < c.lateInterest hol paid) :
    c.interestPaid hol paid r = c.lateInterest hol paid := by
  unfold PaymentCase.interestPaid
  simp only
  split
  · omega
  · rfl

/-! ## Arts. 138 to 141: exclusion (EDES) -/

/-- Art. 138(1): the exclusion situations, points (a) to (i). -/
inductive Ground where
  /-- (a) bankruptcy, insolvency, winding-up or analogous situation. -/
  | bankruptcy
  /-- (b) breach of obligations on taxes or social security contributions. -/
  | taxOrSocialSecurity
  /-- (c) grave professional misconduct. -/
  | graveMisconduct
  /-- (d) fraud, corruption, criminal organisation, money laundering or terrorist financing,
      terrorist offences, child labour or trafficking, by final judgment. -/
  | criminalOffence
  /-- (e) significant deficiencies in complying with main obligations. -/
  | significantDeficiencies
  /-- (f) an irregularity within Art. 1(2) of Regulation 2988/95. -/
  | irregularity
  /-- (g) creation of an entity in another jurisdiction to circumvent obligations. -/
  | circumventionCreator
  /-- (h) an entity created with that intent. -/
  | circumventionEntity
  /-- (i) intentional, unjustified resistance to an investigation, check or audit. -/
  | resistingInvestigation
  deriving DecidableEq, Repr

/-- Art. 138(1)(f): an irregularity established by a final judgment or final administrative
    decision, with the definition of Art. 1(2) of Regulation 2988/95. -/
def irregularityGround (c : FinancialInterests.Conduct) (finalDecision : Bool) : Bool :=
  finalDecision && c.isIrregularity

/-- Art. 141(1): the cap on the duration of an exclusion. -/
inductive Cap where
  /-- A maximum number of years. -/
  | years (n : Nat)
  /-- Art. 141(1), second subparagraph: as long as the situation of point (a) or (b) lasts. -/
  | whileInSituation
  deriving DecidableEq, Repr

/-- Art. 141(1)(b): the cap in the absence of a final judgment or decision setting one:
    five years for points (d) and (i), three years for (c) and (e) to (h). -/
def defaultCapYears : Ground → Nat
  | .criminalOffence | .resistingInvestigation => 5
  | _ => 3

/-- Art. 141(1): the cap on the duration of an exclusion, given the duration, if any, set by
    a final judgment or final administrative decision of a Member State. -/
def maxDuration (g : Ground) (setByFinal : Option Nat) : Cap :=
  match g with
  | .bankruptcy | .taxOrSocialSecurity => .whileInSituation
  | _ =>
    match setByFinal with
    | some n => .years n
    | none => .years (defaultCapYears g)

/-- Art. 141(1): the cap in months, `none` when the exclusion lasts as long as the
    situation. -/
def Cap.maxMonths : Cap → Option Nat
  | .years n => some (12 * n)
  | .whileInSituation => none

/-- Art. 141(1): the duration imposed, clipped to the cap (months). -/
def imposedMonths (c : Cap) (requested : Nat) : Nat :=
  match c.maxMonths with
  | some m => min requested m
  | none => requested

/-- Art. 141(1): a requested duration is lawful. -/
def lawfulDuration (c : Cap) (months : Nat) : Bool :=
  match c.maxMonths with
  | some m => months ≤ m
  | none => true

/-- Art. 141(1): the last day of an exclusion starting on `start` for `months` months. -/
def exclusionEnds (start : Date) (months : Nat) : Date := start.addMonths months

/-- Art. 141(1): an exclusion never exceeds its maximum duration. -/
theorem imposedMonths_le (c : Cap) (r m : Nat) (h : c.maxMonths = some m) :
    imposedMonths c r ≤ m := by
  unfold imposedMonths; rw [h]; exact Nat.min_le_right _ _

/-- Art. 141(1): a lawful duration is within the cap. -/
theorem lawfulDuration_le (c : Cap) (r m : Nat) (hc : c.maxMonths = some m)
    (h : lawfulDuration c r = true) : r ≤ m := by
  unfold lawfulDuration at h; rw [hc] at h; simpa using h

/-- Art. 141(1)(b): absent a final judgment or decision, no exclusion exceeds five years. -/
theorem default_cap_le_five_years (g : Ground) :
    ((maxDuration g none).maxMonths.getD 0) ≤ 60 := by
  cases g <;> decide

/-- Art. 141(1): only points (a) and (b) have no cap. -/
theorem uncapped_iff (g : Ground) (f : Option Nat) :
    maxDuration g f = .whileInSituation ↔ (g = .bankruptcy ∨ g = .taxOrSocialSecurity) := by
  cases g <;> cases f <;> simp [maxDuration]

/-- Art. 141(1)(a), counterexample: "never more than five years" fails when a final national
    judgment for fraud sets seven years. -/
theorem final_judgment_can_exceed_five_years :
    lawfulDuration (maxDuration .criminalOffence (some 7)) 84 = true ∧
      lawfulDuration (maxDuration .criminalOffence none) 84 = false := by decide

/-- Art. 140(1): the grounds for which a financial penalty may be imposed, points (c)
    to (i). -/
def penaltyGround : Ground → Bool
  | .bankruptcy | .taxOrSocialSecurity => false
  | _ => true

/-- Art. 140(2): the cap, 10 % of the total value of the legal commitment or of the grant
    amount of the beneficiary concerned (cents). -/
def penaltyCap (value : Nat) : Nat := value * 1000 / 10000

/-- Art. 140(1), third subparagraph: the grounds for which a penalty may be imposed in
    addition to an exclusion, points (c), (d) and (e). -/
def additionalPenaltyGround : Ground → Bool
  | .graveMisconduct | .criminalOffence | .significantDeficiencies => true
  | _ => false

/-- Art. 140(1) and (2): a financial penalty of `amount` is permitted, as an alternative to
    exclusion or, where `alongsideExclusion`, in addition to it; `systemic` is the judgement of
    the third subparagraph (systemic and recurrent conduct intended to obtain Union funds
    unduly). -/
def penaltyAllowed (g : Ground) (disclosed alongsideExclusion systemic : Bool)
    (amount value : Nat) : Bool :=
  penaltyGround g && (!alongsideExclusion || (additionalPenaltyGround g && systemic)) &&
    !disclosed && decide (amount ≤ penaltyCap value)

/-- Art. 140(1), fourth subparagraph: no penalty on a recipient who disclosed the situation. -/
theorem no_penalty_if_disclosed (g : Ground) (x y : Bool) (a v : Nat) :
    penaltyAllowed g true x y a v = false := by
  simp [penaltyAllowed]

/-- Art. 140(2): a permitted penalty never exceeds 10 % of the value. -/
theorem penalty_le_cap (g : Ground) (d x y : Bool) (a v : Nat)
    (h : penaltyAllowed g d x y a v = true) : a ≤ penaltyCap v := by
  simp only [penaltyAllowed, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 138(7): the final decision on a provisional exclusion, at the latest 14 days after
    receiving the panel's recommendation (day number). -/
def provisionalDecisionDeadline (hol : List Date) (recommendation : Date) : Nat :=
  periodEnd hol recommendation (.days 14)

/-- Art. 139(1), fifth subparagraph, and Art. 139(4)(b): a declaration or document is reused
    only if the situation is unchanged and at most one year has elapsed since its issue. -/
def reusable (issued asOf : Date) (unchanged : Bool) : Bool :=
  unchanged && decide (asOf.toDays ≤ (issued.addMonths 12).toDays)

/-- Art. 141(2): the limitation period for excluding or imposing a penalty, in years; point
    (f) uses Art. 3 of Regulation 2988/95; point (a) has none. -/
def exclusionLimitationYears : Ground → Option Nat
  | .bankruptcy => none
  | .irregularity => some FinancialInterests.generalYears
  | _ => some 5

/-- Art. 141(2)(a): the grounds whose period runs from the conduct or its end. -/
def conductAnchor : Ground → Bool
  | .bankruptcy | .irregularity => false
  | _ => true

/-- Art. 141(2)(b): the grounds whose period runs from the final judgment or decision. -/
def judgmentAnchor : Ground → Bool
  | .taxOrSocialSecurity | .graveMisconduct | .criminalOffence | .circumventionCreator
  | .circumventionEntity | .resistingInvestigation => true
  | _ => false

/-- Art. 141(2): the start of the limitation period; the conduct is an irregularity record of
    `FinancialInterests`, whose `start` is the day of the conduct or, for continued or
    repeated acts, the day it ceases. -/
def exclusionLimitationStart (g : Ground) (conduct : FinancialInterests.Irregularity)
    (judgment : Option Date) : Option Date :=
  if g = .irregularity then some conduct.start
  else
    let c := if conductAnchor g then some conduct.start else none
    let j := if judgmentAnchor g then judgment else none
    match c, j with
    | some x, some y => some (FinancialInterests.later x y)
    | some x, none => some x
    | none, some y => some y
    | none, none => none

/-- Art. 141(2): the exclusion or penalty is time-barred on `asOf`. -/
def exclusionTimeBarred (hol : List Date) (g : Ground) (conduct : FinancialInterests.Irregularity)
    (judgment : Option Date) (interruptions : List Date) (asOf : Date) : Bool :=
  match exclusionLimitationYears g, exclusionLimitationStart g conduct judgment with
  | some n, some s =>
    let rs := if g = .irregularity then [] else interruptions.map Restart.interruption
    decide (limitationEnd hol n s rs < asOf.toDays)
  | _, _ => false

/-- Art. 141(2): a bankruptcy situation is never time-barred. -/
theorem bankruptcy_never_barred (hol : List Date) (c : FinancialInterests.Irregularity)
    (j : Option Date) (is : List Date) (d : Date) :
    exclusionTimeBarred hol .bankruptcy c j is d = false := rfl

/-! ## Art. 178 and Annex I: procurement on the institutions' own account -/

/-- Art. 178(1): a contract awarded by a Union institution on its own account. -/
structure OwnContract where
  type : Procurement.ContractType
  /-- Awarded by, or exclusively in the interest of, a Union delegation in a third country
      (or a European Parliament office in a third country). -/
  delegation : Bool := false
  /-- Estimated value, in cents. -/
  value : Nat
  deriving DecidableEq, Repr

/-- Art. 178(1): the threshold in cents: Art. 4(a) of Directive 2014/24/EU for works,
    Art. 4(b) for supplies and services, EUR 300 000 for supplies and services of
    delegations. -/
def art178Threshold (t : Procurement.Thresholds) (c : OwnContract) : Nat :=
  match c.type with
  | .works => t.works * 100
  | _ => if c.delegation then 30000000 else t.central * 100

/-- Annex I, point 14: the value classes. -/
inductive ValueClass where
  /-- At or above the Art. 178(1) threshold. -/
  | aboveThreshold
  /-- Point 14.2. -/
  | middle
  /-- Point 14.3. -/
  | low
  /-- Point 14.4. -/
  | veryLow
  deriving DecidableEq, Repr

/-- Annex I, points 14.2 to 14.4: the class of a contract; `none` in the gap noted in the
    Assumptions. -/
def valueClass (t : Procurement.Thresholds) (c : OwnContract) : Option ValueClass :=
  if art178Threshold t c ≤ c.value then some .aboveThreshold
  else if c.delegation then
    if 10000000 < c.value then (if c.value < 30000000 then some .middle else none)
    else if 2000000 < c.value then some .low
    else some .veryLow
  else if 6000000 < c.value then some .middle
  else if 1500000 < c.value then some .low
  else some .veryLow

/-- Annex I, point 14.5: payment against invoices without prior acceptance of a tender, up to
    EUR 1 000, or EUR 20 000 for delegations (cents). -/
def paymentAgainstInvoice (delegation : Bool) (amount : Nat) : Bool :=
  amount ≤ (if delegation then 2000000 else 100000)

/-- Annex I, point 36.2: the cases without a standstill period. -/
inductive StandstillException where
  /-- Point (a): only one tender submitted. -/
  | singleTender
  /-- Point (b): specific contracts based on a framework contract. -/
  | specificContract
  /-- Point (c): dynamic purchasing systems. -/
  | dynamicPurchasing
  /-- Point (d): negotiated procedure without prior publication (point 11), except point
      11.1, second subparagraph, point (b). -/
  | negotiatedWithoutPublication
  deriving DecidableEq, Repr

/-- Art. 178(2) and Annex I, point 36.2: a standstill period is required when the value
    exceeds the threshold and no exception applies. -/
def standstillRequired (t : Procurement.Thresholds) (c : OwnContract)
    (exception : Option StandstillException := none) : Bool :=
  exception.isNone && decide (art178Threshold t c < c.value)

/-- Art. 178(3): the standstill period: 10 days with electronic means, otherwise 15. -/
def standstillDays (electronic : Bool) : Nat := if electronic then 10 else 15

/-- Art. 178(2) and (3), Annex I, point 36.1(a): the contract may be signed on `signed` when
    the standstill period, running from the day after the electronic dispatch of the
    notifications on `notified`, has elapsed. -/
def mayBeSigned (hol : List Date) (notified signed : Date) (electronic : Bool) : Bool :=
  decide (periodEnd hol notified (.days (standstillDays electronic)) < signed.toDays)

/-- Annex I, points 24.2 to 24.6: the time limits. -/
inductive TimeLimit where
  /-- Point 24.2: tenders in open procedures, 37 days. -/
  | openTenders
  /-- Point 24.3: requests to participate, 32 days. -/
  | requestsToParticipate
  /-- Point 24.4: tenders in restricted procedures, 30 days. -/
  | restrictedTenders
  /-- Point 24.4: tenders in competitive procedures with negotiation, 30 days. -/
  | negotiatedTenders
  /-- Point 24.5: tenders in a dynamic purchasing system, 10 days. -/
  | dpsTenders
  /-- Point 24.6: procedures after a call for expression of interest, 10 days. -/
  | afterCallForInterest
  deriving DecidableEq, Repr

/-- Annex I, points 24.2 to 24.6: the minimum in days. -/
def TimeLimit.baseDays : TimeLimit → Nat
  | .openTenders => 37
  | .requestsToParticipate => 32
  | .restrictedTenders | .negotiatedTenders => 30
  | .dpsTenders | .afterCallForInterest => 10

/-- Annex I, point 24.7: the reduction for electronic tenders applies only to tenders in open
    and restricted procedures. -/
def TimeLimit.electronicReducible : TimeLimit → Bool
  | .openTenders | .restrictedTenders => true
  | _ => false

/-- Annex I, points 24.1 and 24.7: the minimum time limit, prolonged by five days in the cases
    of point 24.1 (no free electronic access, publication under point 4.2(b)) and reduced by
    five days where electronic tenders are accepted. -/
def TimeLimit.minDays (l : TimeLimit) (prolonged electronicTenders : Bool) : Nat :=
  l.baseDays + (if prolonged then 5 else 0) -
    (if electronicTenders && l.electronicReducible then 5 else 0)

/-- Annex I, point 24: the closing date set is lawful, counting from the day following the
    dispatch of the notice or invitation. -/
def closingDateLawful (l : TimeLimit) (dispatch closing : Date)
    (prolonged electronicTenders : Bool) : Bool :=
  decide (dispatch.toDays + l.minDays prolonged electronicTenders ≤ closing.toDays)

/-- Annex I, point 24.7: an open procedure never has less than 32 days. -/
theorem open_min (p e : Bool) : 32 ≤ TimeLimit.openTenders.minDays p e := by
  cases p <;> cases e <;> decide

/-- Annex I, point 14.4: a headquarters contract of at most EUR 15 000 is of very low value,
    whatever the threshold above it. -/
theorem veryLow_of_le (t : Procurement.Thresholds) (c : OwnContract) (hd : c.delegation = false)
    (ht : 1500000 < art178Threshold t c) (h : c.value ≤ 1500000) :
    valueClass t c = some .veryLow := by
  have h1 : ¬ art178Threshold t c ≤ c.value := by omega
  have h2 : ¬ 6000000 < c.value := by omega
  have h3 : ¬ 1500000 < c.value := by omega
  unfold valueClass
  simp [h1, h2, h3, hd]

/-! ## Witnesses -/

/-- Non-vacuity witness for Art. 116(5): a service contract paid 30 days late, at an ECB rate
    of 2.15 %, gives positive interest. -/
def witnessCase : PaymentCase :=
  { received := ⟨2026, 3, 2⟩, category := .other, event := .supplyOrServiceContract,
    ecbBp := 215, amount := 10000000 }

/-- Art. 116(5): the witness creditor is owed interest. -/
theorem witness_positive : 0 < witnessCase.lateInterest [] ⟨2026, 5, 1⟩ := by decide

/-- Art. 116(1) with Art. 4, counterexample: a 30-day time limit received on Friday
    2 January 2026 does not end on day 30 (Sunday 1 February) but on Monday 2 February. -/
theorem thirty_days_not_always_thirty :
    periodEnd [] ⟨2026, 1, 2⟩ (.days 30) ≠ (⟨2026, 1, 2⟩ : Date).toDays + 30 := by decide

end EuLaw.Budget.FinancialRegulation
