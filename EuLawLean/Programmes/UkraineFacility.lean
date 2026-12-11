import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Economy.Assistance

/-!
# Ukraine Facility: Regulation (EU) 2024/792

Regulation (EU) 2024/792 of the European Parliament and of the Council of 29 February 2024
establishing the Ukraine Facility, OJ L, 2024/792, 29.2.2024,
ELI <http://data.europa.eu/eli/reg/2024/792/oj>.

Version used: the consolidated text `02024R0792-20260227` retrieved from CELLAR. CELLAR records
one amending act, Regulation (EU) 2026/468 of 24 February 2026, which is included in that
consolidated version: it inserted the second subparagraph of Art. 6(4) (amounts made accessible
under Art. 4(1) of Regulation (EU) 2026/467 on the Ukraine Support Loan are additional Chapter III
loans, outside the Art. 6(2) and 6(3) ceilings), the second subparagraph of Art. 22(2) and the
new Art. 23(1). Regulation 2026/467 itself was not read in this run; none of its figures is used.
Pending proposals were not checked against their text; none is modelled. No judgment of the Court
of Justice is linked to the Regulation by CELLAR; none is cited.

Amounts are in euro cents and rates in basis points. Dates are `EuLaw.Time.Date`; periods in
months use `Date.addMonths` (Reg. 1182/71 Art. 3(2)(c)) without the Art. 3(4) extension, as in
`Economy.Assistance`, since they are time limits for the institutions' own acts. The share test
`atLeastPct` and the proportionate reduction `reducedInstalment` are reused from the Recovery and
Resilience Facility model (`Economy.Assistance.RRF`), and the ceiling test `withinCeiling` from
`Economy.Assistance`.

## Checked figures and rules

* Art. 1: the Facility runs for 2024 to 2027 with three pillars: Pillar I (Ukraine Plan,
  Chapter III), Pillar II (Ukraine Investment Framework, Chapter IV), Pillar III (accession
  assistance, borrowing costs subsidies and provisioning, Chapter V).
* Art. 5: the precondition (effective democratic mechanisms including a multi-party
  parliamentary system, the rule of law, human rights including minority rights); suspension of
  the Art. 26 payments by Council implementing decision irrespective of the Art. 16(2)
  conditions; lifting; the Council acts as a rule within one month.
* Art. 6(1): Ukraine Reserve up to EUR 17 000 000 000, indicative split 31 % (non-repayable,
  Chapter III), 41 % (Chapter IV), 26 % (Chapter V), 2 % (administrative, up to 2,5 % in
  exceptional circumstances). Art. 6(2): loans up to EUR 33 000 000 000 for 1 January 2024 to
  31 December 2027. Art. 6(3): the sum of (1) and (2) at most EUR 50 000 000 000. Art. 6(4):
  contributions under Art. 7 and the Regulation 2026/467 amounts come on top.
* Art. 9(2): no funding before the Framework Agreement and the applicable financing and loan
  agreements are in force, except the bridge financing of Art. 25.
* Art. 11(1), (2), (3), (7) and (8): eligible countries, reciprocal access for at least one year,
  origin of supplies, restrictions and exceptional acceptance.
* Art. 12(1): automatic carry-over up to 31 December of the following financial year.
* Art. 13: exceptional financing for individual periods of up to three months, subject to the
  Art. 5(1) precondition, financed within Art. 6(1)(a) and 6(2).
* Art. 14(2): Ukraine strives to submit the Plan by 2 May 2024 (not a validity condition).
* Art. 16(4): at least 20 % of the Art. 6(1)(a) non-repayable support to sub-national
  authorities; Art. 16(5): measures started from 1 January 2023 are eligible.
* Arts. 17(1)(d) and 19(2)(f): final qualitative and quantitative steps by 31 December 2027.
* Art. 18(3): the twelve assessment criteria (a) to (l).
* Art. 19(1): Council implementing decision, as a rule within one month; amendment by qualified
  majority. Art. 20(1) and (3): amendments of the Plan.
* Art. 21(3): Scoreboard operational by 1 January 2025, updated twice a year.
* Art. 22(2) to (4): loans of at most 35 years; no External Action Guarantee; no provisioning;
  the duration of the Regulation 2026/467 amounts follows that Regulation.
* Art. 23: borrowing costs subsidy, excluding early repayment costs and the Regulation 2026/467
  amounts, within the annual appropriations, covered under Chapter V.
* Art. 24: pre-financing of up to 7 % of the loan support, after the Council implementing
  decision and the entry into force of the loan agreement, subject to funding and the
  precondition.
* Art. 25: bridge financing if the Framework Agreement is not signed or the Plan is not adopted by
  2 March 2024, for up to six months from 1 January 2024, at most EUR 1 500 000 000 a month.
* Art. 26: instalments; a payment request every quarter; assessment of the precondition and of
  the steps, which must not have been reversed; Council decision as a rule within three weeks;
  withholding; notification after 12 months, observations within two months, proportionate
  reduction.
* Art. 27(1) and (3): publication of recipients above EUR 100 000 over four years, except where
  disclosure risks rights and freedoms or commercial interests.
* Art. 28(6) and (9): at least 15 % of the guarantees for micro, small and medium-sized
  enterprises; at least 20 % for climate and environment.
* Art. 31(1), (3), (6), (7), (8)(a) and (10): Ukraine Guarantee EUR 7 800 000 000; agreements
  until 31 December 2027; EIB Group indicative minimum 25 % for operations approved by
  31 December 2025; up to 30 % through External Action Guarantee agreements amended within four
  months of entry into force; contracts with intermediaries within three years.
* Art. 32(1) and (3): provisioning rate 70 %; delegated act changing the maximum guarantee by up
  to 30 %, an increase only together with a lower provisioning rate.
* Art. 34(6)(a) and (c): provisioning for external lending mandate liabilities up to
  EUR 1,586 billion for loans disbursed after 15 July 2022; 9 % paid-in provisioning.
* Art. 36(1): Audit Board established before the first payment request.
* Art. 37(1): Ukraine Facility Dialogue at least every four months.
* Art. 40(1): interim evaluation by 31 December 2026, ex post evaluation by 31 December 2031.
* Art. 41(2) and (6): delegation from seven days after entry into force; objection period of two
  months, extendable by two months.
* Art. 42(3): no opinion on an Art. 11(2) implementing act means no adoption.
* Art. 44: entry into force on the day following publication, 1 March 2024.

## Assumptions

1. Art. 6(1)(d): the 2 % share is read as the ceiling for administrative expenditure absent
   exceptional circumstances, 2,5 % as the absolute ceiling, both measured on the Reserve
   resources actually made available.
2. Art. 6(3) counts only the resources of Art. 6(1) and 6(2): Art. 7 contributions and the
   Regulation 2026/467 amounts (Art. 6(4)) are outside the EUR 50 billion ceiling.
3. Art. 13(3): "financed within the resources referred to in Article 6(1), first subparagraph,
   point (a), and (2)" is read literally, so the Regulation 2026/467 amounts are not a source of
   exceptional financing.
4. Arts. 13(1) and 25(1): a period "of up to N months starting from" a day includes that day and
   ends the day before the same date N months later (bridge window: 1 January to 30 June 2024).
5. Art. 18(3): the criteria are to be "taken into account"; the Regulation has no rating scale.
   A positive assessment is modelled as all twelve criteria being met; this is the strict
   reading.
6. Art. 26(2): "every quarter" is read as calendar quarters, with at least one request in each.
   The text does not cap the number of requests.
7. Art. 26(6): the 12-month period runs from the initial negative assessment (Reg. 1182/71); the
   Commission may notify Ukraine from the day after its expiry.
8. Art. 11(8): exceptional acceptance of non-eligible applicants does not override a restriction
   under Art. 11(7).
9. The Council deadlines "as a rule" (Arts. 5(2), 13(2), 19(1), 20(3), 26(4), 26(6)) are
   indicative: they are computed but never invalidate a late decision.
-/

namespace EuLaw.Programmes.UkraineFacility

open EuLaw.Time
open EuLaw.Economy.Assistance (withinCeiling)
open EuLaw.Economy.Assistance.RRF (atLeastPct reducedInstalment)

/-! ## Dates (Arts. 1, 14, 16, 19, 21, 25, 31, 40, 41, 44) -/

/-- Art. 44: publication in the Official Journal (OJ L, 2024/792, 29.2.2024). -/
def published : Date := ⟨2024, 2, 29⟩

/-- Art. 44: entry into force on the day following that of publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 44: the Regulation entered into force on 1 March 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 3, 1⟩ := by decide

/-- Art. 1(1): first day of the period 2024 to 2027. -/
def periodStart : Date := ⟨2024, 1, 1⟩

/-- Art. 1(1) and Art. 6(2): last day of the period 2024 to 2027. -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 1(1): whether a day falls in the period 2024 to 2027. -/
def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-- Art. 14(2): Ukraine shall strive to submit the Plan by 2 May 2024. -/
def planTarget : Date := ⟨2024, 5, 2⟩

/-- Art. 16(5): measures started from 1 January 2023 onwards may be eligible. -/
def earlyMeasuresFrom : Date := ⟨2023, 1, 1⟩

/-- Art. 16(5): a measure is eligible by date if it started on or after 1 January 2023 (it must
    also comply with the Regulation and be justified and documented). -/
def measureStartOk (start : Date) : Bool := decide (earlyMeasuresFrom ≤ start)

/-- Arts. 17(1)(d) and 19(2)(f): the final steps must be completed by 31 December 2027. -/
def stepsDeadline : Date := ⟨2027, 12, 31⟩

/-- Art. 21(3): the Scoreboard is operational by 1 January 2025. -/
def scoreboardBy : Date := ⟨2025, 1, 1⟩

/-- Art. 21(3): the Scoreboard is updated twice a year. -/
def scoreboardUpdatesPerYear : Nat := 2

/-- Art. 25(1): the date by which the Framework Agreement must be signed and the Plan adopted,
    failing which bridge financing is possible. -/
def bridgeTrigger : Date := ⟨2024, 3, 2⟩

/-- Art. 31(3) and Art. 32(1): Ukraine Guarantee agreements and provisioning until
    31 December 2027. -/
def guaranteeAgreementsUntil : Date := ⟨2027, 12, 31⟩

/-- Art. 31(7): the dedicated EIB Group amount serves operations approved by 31 December 2025. -/
def eibApprovalDeadline : Date := ⟨2025, 12, 31⟩

/-- Art. 31(8)(a): External Action Guarantee agreements must be amended within four months of
    the entry into force (Reg. 1182/71 Art. 3(2)(c)). -/
def eagAmendmentDeadline : Date := entryIntoForce.addMonths 4

/-- Art. 40(1): interim evaluation report by 31 December 2026. -/
def interimEvaluation : Date := ⟨2026, 12, 31⟩

/-- Art. 40(1): ex post evaluation report by 31 December 2031. -/
def expostEvaluation : Date := ⟨2031, 12, 31⟩

/-- Art. 41(2): the delegated powers of Arts. 21 and 32 run from seven days after entry into
    force. -/
def delegationFrom : Date := entryIntoForce.addDays 7

/-- Helper for Arts. 13(1) and 25(1): last day of a period of `n` months starting on (and
    including) `start` (Assumption 4). -/
def lastDayOfMonthsFrom (start : Date) (n : Nat) : Date :=
  Date.ofDays ((start.addMonths n).toDays - 1)

/-- Art. 25(1): the bridge financing window runs for six months from 1 January 2024. -/
def bridgeEnd : Date := lastDayOfMonthsFrom periodStart 6

/-- Art. 25(1): the bridge window ends on 30 June 2024. -/
theorem bridgeEnd_eq : bridgeEnd = ⟨2024, 6, 30⟩ := by decide

/-- Art. 31(8)(a): External Action Guarantee agreements had to be amended by 1 July 2024. -/
theorem eagAmendmentDeadline_eq : eagAmendmentDeadline = ⟨2024, 7, 1⟩ := by
  unfold eagAmendmentDeadline
  rw [entryIntoForce_eq]
  decide

/-- Art. 41(2): the delegation runs from 8 March 2024. -/
theorem delegationFrom_eq : delegationFrom = ⟨2024, 3, 8⟩ := by
  unfold delegationFrom
  rw [entryIntoForce_eq]
  decide

/-- Arts. 25(1) and 44: the bridge trigger date is the day after entry into force. -/
theorem bridgeTrigger_after_entry : bridgeTrigger = entryIntoForce.addDays 1 := by decide

/-- Arts. 1, 14, 21, 25, 31, 40 and 44: the dates follow each other in order. -/
theorem dates_in_order :
    periodStart < entryIntoForce ∧ entryIntoForce < bridgeTrigger ∧ bridgeTrigger < planTarget ∧
    planTarget < bridgeEnd ∧ bridgeEnd < scoreboardBy ∧ scoreboardBy < eibApprovalDeadline ∧
    eibApprovalDeadline < interimEvaluation ∧ interimEvaluation < stepsDeadline ∧
    stepsDeadline ≤ periodEnd ∧ periodEnd < expostEvaluation := by decide

/-- Art. 1(1): the Regulation applies to the whole of 2024 although it entered into force on
    1 March 2024 (the bridge window starts on 1 January 2024). -/
theorem period_starts_before_entry : inPeriod periodStart = true ∧ periodStart < entryIntoForce :=
  by decide

/-- Art. 12(1): unused appropriations of year `y` are carried over up to 31 December of the
    following financial year. -/
def carryOverLimit (y : Nat) : Date := ⟨y + 1, 12, 31⟩

/-! ## Pillars (Art. 1(2)) -/

/-- Art. 1(2): the three pillars of the Facility. -/
inductive Pillar where
  /-- Art. 1(2)(a): Pillar I, support for the Ukraine Plan and macro-financial stability. -/
  | ukrainePlan
  /-- Art. 1(2)(b): Pillar II, the Ukraine Investment Framework. -/
  | investmentFramework
  /-- Art. 1(2)(c): Pillar III, accession assistance and related support measures. -/
  | accessionAssistance
  deriving DecidableEq, Repr

/-- Art. 1(2): the chapter of the Regulation governing each pillar. -/
def Pillar.chapter : Pillar → Nat
  | .ukrainePlan => 3
  | .investmentFramework => 4
  | .accessionAssistance => 5

/-- Art. 6(2): only Pillar I (Chapter III) support may take the form of a loan to Ukraine. -/
def Pillar.loansToUkraine : Pillar → Bool
  | .ukrainePlan => true
  | _ => false

/-- Art. 1(2): the list of pillars. -/
def pillars : List Pillar := [.ukrainePlan, .investmentFramework, .accessionAssistance]

/-- Art. 1(2): there are exactly three pillars. -/
theorem pillars_complete (p : Pillar) : p ∈ pillars := by cases p <;> decide

/-! ## Budget (Arts. 6 and 7) -/

/-- Art. 6(1), second subparagraph: Ukraine Reserve resources, up to EUR 17 000 000 000. -/
def reserveCap : Nat := 1700000000000

/-- Art. 6(2): loans under Chapter III, up to EUR 33 000 000 000 for 2024 to 2027. -/
def loanCap : Nat := 3300000000000

/-- Art. 6(3): the sum of the Art. 6(1) and 6(2) resources, at most EUR 50 000 000 000. -/
def overallCap : Nat := 5000000000000

/-- Art. 6(1) to (3): EUR 17 billion plus EUR 33 billion is exactly EUR 50 billion. -/
theorem caps_sum : reserveCap + loanCap = overallCap := by decide

/-- Art. 6(1), first subparagraph: the four lines of the indicative distribution. -/
inductive Line where
  /-- Art. 6(1)(a): non-repayable financial support under Chapter III. -/
  | nonRepayable
  /-- Art. 6(1)(b): expenditure under Chapter IV. -/
  | investment
  /-- Art. 6(1)(c): expenditure under Chapter V. -/
  | accession
  /-- Art. 6(1)(d): technical and administrative assistance under Art. 6(5). -/
  | administrative
  deriving DecidableEq, Repr

/-- Art. 6(1), first subparagraph: indicative share of each line, in basis points. -/
def Line.shareBp : Line → Nat
  | .nonRepayable => 3100
  | .investment => 4100
  | .accession => 2600
  | .administrative => 200

/-- Art. 6(1): the pillar each operational line finances (none for administrative support). -/
def Line.pillar : Line → Option Pillar
  | .nonRepayable => some .ukrainePlan
  | .investment => some .investmentFramework
  | .accession => some .accessionAssistance
  | .administrative => none

/-- Art. 6(1): the four lines. -/
def lines : List Line := [.nonRepayable, .investment, .accession, .administrative]

/-- Art. 6(1): the indicative shares add up to 100 %. -/
theorem shares_sum : (lines.map Line.shareBp).sum = 10000 := by decide

/-- Art. 6(1): indicative amount of a line on the full EUR 17 billion Reserve (rounded down). -/
def indicative (l : Line) : Nat := reserveCap * l.shareBp / 10000

/-- Art. 6(1): EUR 5,27, 6,97, 4,42 and 0,34 billion; they add up exactly to EUR 17 billion. -/
theorem indicative_values :
    indicative .nonRepayable = 527000000000 ∧ indicative .investment = 697000000000 ∧
    indicative .accession = 442000000000 ∧ indicative .administrative = 34000000000 ∧
    (lines.map indicative).sum = reserveCap := by decide

/-- Art. 6(1)(d): ceiling of the administrative share in basis points: 2 %, raised to at most
    2,5 % in exceptional circumstances (Assumption 1). -/
def adminCapBp (exceptional : Bool) : Nat := if exceptional then 250 else 200

/-- Art. 6(1)(d): whether administrative expenditure `admin` stays within the ceiling on Reserve
    resources `reserve`. -/
def adminShareOk (exceptional : Bool) (admin reserve : Nat) : Bool :=
  10000 * admin ≤ adminCapBp exceptional * reserve

/-- Art. 6(1)(d): the share never exceeds 2,5 %, whatever the circumstances. -/
theorem adminShare_never_above (e : Bool) (a r : Nat) (h : adminShareOk e a r = true) :
    10000 * a ≤ 250 * r := by
  cases e <;> simp [adminShareOk, adminCapBp] at h <;> omega

/-- Art. 6(1)(d): exceptional circumstances only widen what is allowed. -/
theorem adminShare_exceptional_wider (a r : Nat) (h : adminShareOk false a r = true) :
    adminShareOk true a r = true := by
  simp [adminShareOk, adminCapBp] at *; omega

/-- Art. 6(1)(d): on the full Reserve, EUR 340 million normally and EUR 425 million at most. -/
theorem adminShare_limits :
    adminShareOk false 34000000000 reserveCap = true ∧
    adminShareOk false 34000000001 reserveCap = false ∧
    adminShareOk true 42500000000 reserveCap = true ∧
    adminShareOk true 42500000001 reserveCap = false := by decide

/-- Arts. 6 and 7: the resources used under the Facility. -/
structure Financing where
  /-- Art. 6(1): Reserve resources made available. -/
  reserve : Nat
  /-- Art. 6(2): loans under Chapter III. -/
  loans : Nat
  /-- Art. 6(4), second subparagraph: amounts made accessible under Art. 4(1) of Regulation
      (EU) 2026/467, implemented as Chapter III loans. -/
  supportLoan : Nat
  /-- Arts. 6(4) and 7: additional contributions (external assigned revenue). -/
  contributions : Nat
  deriving DecidableEq, Repr

/-- Art. 6(1) to (3): the Reserve and loan ceilings and the EUR 50 billion overall ceiling
    (Assumption 2: contributions and Regulation 2026/467 amounts are outside). -/
def Financing.withinCaps (f : Financing) : Bool :=
  decide (f.reserve ≤ reserveCap) && decide (f.loans ≤ loanCap) &&
    withinCeiling overallCap f.reserve f.loans

/-- Art. 6(3) adds no constraint to Art. 6(1) and 6(2): the two ceilings already add up to
    EUR 50 billion. -/
theorem withinCaps_iff (f : Financing) :
    f.withinCaps = true ↔ f.reserve ≤ reserveCap ∧ f.loans ≤ loanCap := by
  unfold Financing.withinCaps withinCeiling
  simp only [Bool.and_eq_true]
  constructor
  · intro h; exact ⟨of_decide_eq_true h.1.1, of_decide_eq_true h.1.2⟩
  · intro h
    refine ⟨⟨decide_eq_true h.1, decide_eq_true h.2⟩, decide_eq_true ?_⟩
    have h1 := h.1
    have h2 := h.2
    simp only [reserveCap, loanCap, overallCap] at *
    omega

/-- Art. 6(4), second subparagraph, and Art. 7: neither the Regulation 2026/467 amounts nor
    additional contributions count towards the ceilings. -/
theorem extra_outside_caps (f : Financing) (s c : Nat) :
    ({ f with supportLoan := s, contributions := c } : Financing).withinCaps = f.withinCaps := rfl

/-- Arts. 6(2) and 6(4): total Chapter III loans, including the Regulation 2026/467 amounts. -/
def Financing.totalLoans (f : Financing) : Nat := f.loans + f.supportLoan

/-- Art. 6(4), second subparagraph: total Chapter III loans may exceed EUR 33 billion. -/
theorem totalLoans_can_exceed_cap :
    ∃ f : Financing, f.withinCaps = true ∧ f.totalLoans > loanCap :=
  ⟨⟨0, loanCap, 1, 0⟩, by decide, by decide⟩

/-! ## Precondition and suspension (Art. 5) -/

/-- Art. 5(1): the elements of the precondition for any support under the Facility. -/
structure Precondition where
  /-- Art. 5(1): effective democratic mechanisms are upheld and respected. -/
  democraticMechanisms : Bool
  /-- Art. 5(1): including a multi-party parliamentary system. -/
  multiPartyParliament : Bool
  /-- Art. 5(1): the rule of law. -/
  ruleOfLaw : Bool
  /-- Art. 5(1): respect for human rights is guaranteed. -/
  humanRights : Bool
  /-- Art. 5(1): including the rights of persons belonging to minorities. -/
  minorityRights : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): the precondition is met only if every element is. -/
def Precondition.met (p : Precondition) : Bool :=
  p.democraticMechanisms && p.multiPartyParliament && p.ruleOfLaw && p.humanRights &&
    p.minorityRights

/-- Art. 5(1): a precondition met in every respect (non-vacuity witness). -/
def Precondition.full : Precondition := ⟨true, true, true, true, true⟩

/-- Art. 5(1): the multi-party parliamentary system is indispensable. -/
theorem precondition_needs_multiparty (p : Precondition) (h : p.multiPartyParliament = false) :
    p.met = false := by
  simp [Precondition.met, h]

/-- Art. 5(2): Council implementing decisions suspending or lifting the suspension. -/
inductive SuspensionDecision where
  /-- Art. 5(2), fourth sentence: suspension of the Art. 26 payments. -/
  | suspend
  /-- Art. 5(2), seventh sentence: lifting of the suspension. -/
  | lift
  deriving DecidableEq, Repr

/-- Art. 5(2): payments are suspended if the latest Council decision (in chronological order)
    suspended them. -/
def suspended (ds : List SuspensionDecision) : Bool :=
  ds.foldl (fun _ d => d == .suspend) false

/-- Art. 5(2): a suspension decision always leaves payments suspended. -/
theorem suspended_after_suspend (ds : List SuspensionDecision) :
    suspended (ds ++ [.suspend]) = true := by
  simp [suspended, List.foldl_append]

/-- Art. 5(2): a lifting decision always ends the suspension. -/
theorem not_suspended_after_lift (ds : List SuspensionDecision) :
    suspended (ds ++ [.lift]) = false := by
  simp [suspended, List.foldl_append]

/-- Art. 5(2): the Commission must propose a suspension when the precondition is not or no
    longer met, and payments are not already suspended. -/
def mustProposeSuspension (p : Precondition) (isSuspended : Bool) : Bool :=
  !p.met && !isSuspended

/-- Art. 5(2): the Commission must propose lifting when it considers the precondition met
    again. -/
def mustProposeLifting (p : Precondition) (isSuspended : Bool) : Bool :=
  p.met && isSuspended

/-- Art. 5(2): the two proposals are never due at the same time. -/
theorem proposals_exclusive (p : Precondition) (s : Bool) :
    !(mustProposeSuspension p s && mustProposeLifting p s) = true := by
  cases h : p.met <;> cases s <;> simp [mustProposeSuspension, mustProposeLifting, h]

/-- Arts. 5(2), 13(2), 19(1), 20(3) and 26(6): the Council acts "as a rule" within one month of
    the Commission proposal (indicative, Assumption 9). -/
def councilDeadline (proposal : Date) : Date := proposal.addMonths 1

/-- Art. 26(4): the Council acts "as a rule" within three weeks on a payment proposal. -/
def councilPaymentDeadline (proposal : Date) : Date := proposal.addDays 21

/-! ## Agreements and eligibility (Arts. 9 and 11) -/

/-- Art. 9(2): funding requires the Framework Agreement and the applicable financing and loan
    agreements to be in force, except for the bridge financing of Art. 25. -/
def fundingAllowed (isBridge agreementsInForce : Bool) : Bool := isBridge || agreementsInForce

/-- Art. 11(1): origin of a natural or legal person. -/
inductive Origin where
  /-- Art. 11(1)(a): a Member State. -/
  | memberState
  /-- Art. 11(1)(a): Ukraine. -/
  | ukraine
  /-- Art. 11(1)(a): a Western Balkan partner. -/
  | westernBalkans
  /-- Art. 11(1)(a): Georgia. -/
  | georgia
  /-- Art. 11(1)(a): Moldova. -/
  | moldova
  /-- Art. 11(1)(a): a Contracting Party to the EEA Agreement. -/
  | eea
  /-- Art. 11(1)(b): a country with comparable support and reciprocal access established by the
      Commission. -/
  | reciprocal
  /-- Any other country. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 11(1): whether persons from that origin are eligible. -/
def Origin.eligible : Origin → Bool
  | .other => false
  | _ => true

/-- Art. 11(1), (7) and (8): participation in procurement, grant and prize procedures. A
    restriction under Art. 11(7) excludes; Art. 11(8) lets in non-eligible applicants in urgency,
    unavailability or impossibility (Assumption 8). -/
def participantEligible (o : Origin) (restricted art11_8 : Bool) : Bool :=
  !restricted && (o.eligible || art11_8)

/-- Art. 11(7): a restriction excludes even a Member State applicant. -/
theorem restriction_excludes (o : Origin) (e : Bool) : participantEligible o true e = false := by
  simp [participantEligible]

/-- Art. 11(3): supplies originate from an eligible country unless they cannot be sourced there
    under reasonable conditions. -/
def supplyOriginOk (o : Origin) (notSourceableInEligible : Bool) : Bool :=
  o.eligible || notSourceableInEligible

/-- Art. 11(2): reciprocal access is granted for a limited period of at least one year. -/
def reciprocalPeriodOk (start stop : Date) : Bool := decide (start.addMonths 12 ≤ stop)

/-- Art. 42(3): opinion of the committee on a draft implementing act. -/
inductive Opinion where
  /-- Art. 5(2) of Regulation 182/2011: positive opinion. -/
  | positive
  /-- Art. 5(3) of Regulation 182/2011: negative opinion. -/
  | negative
  /-- Art. 5(4) of Regulation 182/2011: no opinion. -/
  | noOpinion
  deriving DecidableEq, Repr

/-- Art. 42(2) and (3): the Commission may adopt the act after a positive opinion; after no
    opinion, it may not adopt an Art. 11(2) act (reciprocal access); for other acts the
    Regulation 182/2011 default (adoption possible) is assumed. -/
def mayAdopt (art11_2 : Bool) : Opinion → Bool
  | .positive => true
  | .negative => false
  | .noOpinion => !art11_2

/-- Art. 42(3): reciprocal access needs a positive opinion. -/
theorem reciprocal_needs_positive (o : Opinion) (h : mayAdopt true o = true) : o = .positive := by
  cases o <;> simp_all [mayAdopt]

/-! ## Exceptional financing (Art. 13) -/

/-- Art. 13(3): the funding source of exceptional financing. -/
inductive Source where
  /-- Art. 6(1)(a): non-repayable support from the Reserve. -/
  | nonRepayable
  /-- Art. 6(2): loans. -/
  | loans
  /-- Art. 6(4), second subparagraph: Regulation 2026/467 amounts. -/
  | supportLoan
  /-- Another Reserve line (Chapters IV and V, administrative). -/
  | otherLine
  deriving DecidableEq, Repr

/-- Art. 13(3): exceptional financing comes from Art. 6(1)(a) or 6(2) only (Assumption 3). -/
def Source.exceptionalOk : Source → Bool
  | .nonRepayable | .loans => true
  | _ => false

/-- Art. 13(1): last day of an individual period of three months starting on `start`. -/
def exceptionalPeriodEnd (start : Date) : Date := lastDayOfMonthsFrom start 3

/-- Art. 13: exceptional financing is possible in duly justified exceptional circumstances
    making the conditions impossible to fulfil, under a Council implementing decision, subject to
    the precondition, from a permitted source, for a period of up to three months. -/
def exceptionalFinancingOk (impossible councilDecision : Bool) (p : Precondition) (s : Source)
    (start stop : Date) : Bool :=
  impossible && councilDecision && p.met && s.exceptionalOk && decide (start ≤ stop) &&
    decide (stop ≤ exceptionalPeriodEnd start)

/-- Art. 13(3): exceptional financing is always subject to the Art. 5(1) precondition. -/
theorem exceptional_needs_precondition (i c : Bool) (p : Precondition) (s : Source) (a b : Date)
    (h : exceptionalFinancingOk i c p s a b = true) : p.met = true := by
  simp only [exceptionalFinancingOk, Bool.and_eq_true] at h
  exact h.1.1.1.2

/-! ## Ukraine Plan (Arts. 16 to 20) -/

/-- Art. 16(4): at least 20 % of the Art. 6(1)(a) non-repayable support goes to the recovery,
    reconstruction and modernisation needs of sub-national authorities. -/
def subnationalOk (subnational nonRepayable : Nat) : Bool := atLeastPct 20 subnational nonRepayable

/-- Art. 16(4): on the indicative EUR 5,27 billion, at least EUR 1,054 billion. -/
theorem subnational_minimum :
    subnationalOk 105400000000 (indicative .nonRepayable) = true ∧
    subnationalOk 105399999999 (indicative .nonRepayable) = false := by decide

/-- Art. 18(3): the twelve assessment criteria. -/
inductive Criterion where
  /-- Art. 18(3)(a): needs-based, coherent, comprehensive and balanced response. -/
  | balancedResponse
  /-- Art. 18(3)(b): accession path challenges. -/
  | accessionPath
  /-- Art. 18(3)(c): consistency with Art. 4 and Art. 16. -/
  | principles
  /-- Art. 18(3)(d): regional and municipal needs and an adequately substantial share. -/
  | subnational
  /-- Art. 18(3)(e): climate, environment and "do no significant harm". -/
  | climate
  /-- Art. 18(3)(f): rule of law. -/
  | ruleOfLaw
  /-- Art. 18(3)(g): social objectives and the best interests of children. -/
  | social
  /-- Art. 18(3)(h): gender equality. -/
  | gender
  /-- Art. 18(3)(i): implementation, monitoring and reporting arrangements. -/
  | monitoring
  /-- Art. 18(3)(j): protection of the financial interests of the Union. -/
  | financialInterests
  /-- Art. 18(3)(k): consultation of the Verkhovna Rada and stakeholders. -/
  | consultation
  /-- Art. 18(3)(l): other donors able to support the objectives. -/
  | donors
  deriving DecidableEq, Repr

/-- Art. 18(3): the list of criteria. -/
def criteria : List Criterion :=
  [.balancedResponse, .accessionPath, .principles, .subnational, .climate, .ruleOfLaw, .social,
   .gender, .monitoring, .financialInterests, .consultation, .donors]

/-- Art. 18(3): the list is complete. -/
theorem criteria_complete (c : Criterion) : c ∈ criteria := by cases c <;> decide

/-- Art. 18(3) and 19(1): a positive assessment, read strictly as every criterion met
    (Assumption 5). -/
def positiveAssessment (met : Criterion → Bool) : Bool := criteria.all met

/-- Art. 18(3)(j): a plan failing on the protection of the Union's financial interests is not
    positively assessed. -/
theorem financialInterests_required (met : Criterion → Bool) (h : met .financialInterests = false) :
    positiveAssessment met = false := by
  simp only [positiveAssessment, List.all_eq_false]
  exact ⟨.financialInterests, by decide, by simp [h]⟩

/-- Art. 19(2): the elements of a Commission proposal for a Council implementing decision that
    the model checks. -/
structure CIDProposal where
  /-- Art. 19(2)(b): total non-repayable support. -/
  nonRepayable : Nat
  /-- Art. 19(2)(b): total indicative loan support. -/
  loans : Nat
  /-- Art. 19(2)(e): pre-financing of the loan support. -/
  preFinancing : Nat
  /-- Art. 19(2)(f): time limit for the final steps. -/
  stepsTimeLimit : Date
  deriving DecidableEq, Repr

/-- Art. 24(1): pre-financing of up to 7 % of the loan support, in basis points. -/
def preFinancingCapBp : Nat := 700

/-- Art. 24(1): pre-financing is at most 7 % of the loan support (not of the grants). -/
def preFinancingOk (pre loanSupport : Nat) : Bool := 10000 * pre ≤ preFinancingCapBp * loanSupport

/-- Art. 19(2)(b), (e) and (f): loans within the Art. 6(2) ceiling plus the Regulation 2026/467
    amounts, pre-financing within 7 %, final steps by 31 December 2027. -/
def CIDProposal.wellFormed (p : CIDProposal) (supportLoan : Nat) : Bool :=
  decide (p.loans ≤ loanCap + supportLoan) && preFinancingOk p.preFinancing p.loans &&
    decide (p.stepsTimeLimit ≤ stepsDeadline)

/-- Art. 19(2)(f): a time limit after 2027 makes the proposal unlawful. -/
theorem steps_after_2027_rejected (p : CIDProposal) (s : Nat)
    (h : stepsDeadline < p.stepsTimeLimit) : p.wellFormed s = false := by
  simp only [CIDProposal.wellFormed, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  intro h'
  exact absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)

/-- Art. 20(1): Ukraine may propose amendments where the Plan is no longer achievable, partially
    or totally, because of objective circumstances. -/
def mayProposeAmendment (notAchievable objectiveCircumstances : Bool) : Bool :=
  notAchievable && objectiveCircumstances

/-! ## Loans, borrowing costs subsidy and pre-financing (Arts. 22 to 24) -/

/-- Art. 22(2): maximum loan duration, 35 years. -/
def maxLoanYears : Nat := 35

/-- Art. 22(2): the final repayment falls within 35 years of the disbursement. The Regulation
    2026/467 amounts follow that Regulation (Art. 22(2), second subparagraph). -/
def loanMaturityOk (fromSupportLoan : Bool) (disbursed finalRepayment : Date) : Bool :=
  fromSupportLoan || decide (finalRepayment ≤ disbursed.addMonths (12 * maxLoanYears))

/-- Art. 22(4): no provisioning for the loans; rate in basis points. -/
def loanProvisioningBp : Nat := 0

/-- Art. 23(1): kinds of borrowing cost. -/
inductive Cost where
  /-- Art. 23(1): cost of funding. -/
  | funding
  /-- Art. 23(1): cost of liquidity management. -/
  | liquidity
  /-- Art. 23(1): cost of service for administrative overheads. -/
  | overheads
  /-- Art. 23(1): costs related to early repayment, excluded. -/
  | earlyRepayment
  deriving DecidableEq, Repr

/-- Art. 23(1): costs the borrowing costs subsidy may bear; never early repayment costs nor the
    Regulation 2026/467 amounts. -/
def subsidyEligible (c : Cost) (fromSupportLoan : Bool) : Bool :=
  c != .earlyRepayment && !fromSupportLoan

/-- Art. 23(2): the subsidy awarded for a year stays within the appropriations of the annual
    budget. -/
def subsidyAward (requested appropriations : Nat) : Nat := min requested appropriations

/-- Art. 23(2): the award never exceeds the appropriations. -/
theorem subsidyAward_le (r a : Nat) : subsidyAward r a ≤ a := Nat.min_le_right r a

/-- Art. 24(1): the largest pre-financing on a loan amount (rounded down). -/
def maxPreFinancing (loanSupport : Nat) : Nat := loanSupport * preFinancingCapBp / 10000

/-- Art. 24(1): on EUR 33 billion of loans, at most EUR 2,31 billion. -/
theorem maxPreFinancing_loanCap : maxPreFinancing loanCap = 231000000000 := by decide

/-- Art. 24(1): the maximum is itself allowed. -/
theorem maxPreFinancing_ok (l : Nat) : preFinancingOk (maxPreFinancing l) l = true := by
  unfold preFinancingOk maxPreFinancing preFinancingCapBp
  exact decide_eq_true (by omega)

/-- Art. 24(1): more loan support never forbids a pre-financing allowed on less. -/
theorem preFinancingOk_mono (p : Nat) {l₁ l₂ : Nat} (h : l₁ ≤ l₂)
    (hp : preFinancingOk p l₁ = true) : preFinancingOk p l₂ = true := by
  unfold preFinancingOk preFinancingCapBp at *
  have := of_decide_eq_true hp
  exact decide_eq_true (by omega)

/-- Art. 24(1): without loans there is no pre-financing, whatever the grants. -/
theorem no_preFinancing_without_loans (p : Nat) : preFinancingOk p 0 = true ↔ p = 0 := by
  unfold preFinancingOk preFinancingCapBp
  constructor
  · intro h
    have := of_decide_eq_true h
    omega
  · intro h
    exact decide_eq_true (by omega)

/-- Art. 24(1) and (2): the Commission may pay pre-financing after the Council implementing
    decision, once the loan agreement is in force, subject to funding and the precondition. -/
def preFinancingPayable (cidAdopted loanAgreementInForce fundingAvailable : Bool)
    (p : Precondition) (pre loanSupport : Nat) : Bool :=
  cidAdopted && loanAgreementInForce && fundingAvailable && p.met && preFinancingOk pre loanSupport

/-! ## Bridge financing (Art. 25) -/

/-- Helper for Art. 25(1): whether an event happened by 2 March 2024. -/
def doneByTrigger : Option Date → Bool
  | some d => decide (d ≤ bridgeTrigger)
  | none => false

/-- Art. 25(1): bridge financing becomes possible if the Framework Agreement is not signed or
    the Ukraine Plan not adopted by 2 March 2024. -/
def bridgeTriggered (frameworkSigned planAdopted : Option Date) : Bool :=
  !doneByTrigger frameworkSigned || !doneByTrigger planAdopted

/-- Art. 25(3): at most EUR 1 500 000 000 a month. -/
def bridgeMonthlyCap : Nat := 150000000000

/-- Art. 25(1) and (3): a monthly bridge amount is allowed if triggered, the month lies in the
    window from 1 January to 30 June 2024, the precondition holds, progress on the Plan is
    satisfactory, an MoU is in place and the amount is within the monthly cap. -/
def bridgeOk (frameworkSigned planAdopted : Option Date) (month : Date) (p : Precondition)
    (progress mou : Bool) (amount : Nat) : Bool :=
  bridgeTriggered frameworkSigned planAdopted && decide (periodStart ≤ month) &&
    decide (month ≤ bridgeEnd) && p.met && progress && mou && decide (amount ≤ bridgeMonthlyCap)

/-- Helper for Art. 25(3): a list of amounts each within a cap sums to at most length times
    the cap. -/
theorem sum_le_length_mul (c : Nat) (ms : List Nat) (h : ∀ x ∈ ms, x ≤ c) :
    ms.sum ≤ ms.length * c := by
  induction ms with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ c := h x (by simp)
    have ih' : xs.sum ≤ xs.length * c := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

/-- Art. 25(1) and (3): six months at EUR 1,5 billion give at most EUR 9 billion of bridge
    financing. -/
theorem bridge_total_le (ms : List Nat) (hl : ms.length ≤ 6)
    (h : ∀ x ∈ ms, x ≤ bridgeMonthlyCap) : ms.sum ≤ 900000000000 := by
  have h1 := sum_le_length_mul bridgeMonthlyCap ms h
  have h2 : ms.length * bridgeMonthlyCap ≤ 6 * bridgeMonthlyCap := Nat.mul_le_mul_right _ hl
  simp only [bridgeMonthlyCap] at h1 h2
  omega

/-- Art. 25(1): signing and adopting both by 2 March 2024 rules out bridge financing. -/
theorem no_bridge_if_on_time :
    bridgeTriggered (some ⟨2024, 2, 29⟩) (some ⟨2024, 3, 2⟩) = false := by decide

/-! ## Payments (Art. 26) -/

/-- Art. 26(2): calendar quarter (1 to 4) of a day (Assumption 6). -/
def quarter (d : Date) : Nat := (d.month + 2) / 3

/-- Art. 26(2): Ukraine submits a payment request every quarter of `year`. -/
def everyQuarter (year : Nat) (requests : List Date) : Bool :=
  [1, 2, 3, 4].all fun q => requests.any fun r => r.year == year && quarter r == q

/-- Art. 26(3) and (4), Art. 5(2), Art. 9(2): the facts that decide a disbursement. -/
structure Payment where
  /-- Art. 26(3): the Art. 5(1) precondition. -/
  precondition : Precondition
  /-- Art. 26(3): satisfactory fulfilment of the steps in the Council implementing decision. -/
  stepsFulfilled : Bool
  /-- Art. 26(3): no reversal of measures linked to steps already fulfilled. -/
  reversed : Bool
  /-- Art. 26(4): Council implementing decision establishing the fulfilment. -/
  councilDecision : Bool
  /-- Art. 5(2): payments suspended by the Council. -/
  isSuspended : Bool
  /-- Art. 9(2): the Framework Agreement and the financing and loan agreements are in force. -/
  agreementsInForce : Bool
  /-- Art. 26(1): budget appropriations and funding available. -/
  fundsAvailable : Bool
  deriving DecidableEq, Repr

/-- Art. 26(3): the Commission's assessment is positive. -/
def Payment.positive (p : Payment) : Bool :=
  p.precondition.met && p.stepsFulfilled && !p.reversed

/-- Art. 26(4) with Arts. 5(2), 9(2) and 26(1): the disbursement may be authorised. -/
def Payment.disbursable (p : Payment) : Bool :=
  p.positive && p.councilDecision && !p.isSuspended && p.agreementsInForce && p.fundsAvailable

/-- Art. 5(2): a suspension blocks payment irrespective of the fulfilment of the conditions. -/
theorem suspension_blocks (p : Payment) (h : p.isSuspended = true) : p.disbursable = false := by
  simp [Payment.disbursable, h]

/-- Arts. 5(1) and 26(3): no payment without the precondition. -/
theorem precondition_blocks (p : Payment) (h : p.precondition.met = false) :
    p.disbursable = false := by
  simp [Payment.disbursable, Payment.positive, h]

/-- Art. 26(3): reversal of a measure defeats the fulfilment of its step. -/
theorem reversal_blocks (p : Payment) (h : p.reversed = true) : p.disbursable = false := by
  simp [Payment.disbursable, Payment.positive, h]

/-- Art. 26: a payment meeting every requirement (non-vacuity witness). -/
def Payment.witness : Payment :=
  { precondition := .full, stepsFulfilled := true, reversed := false, councilDecision := true,
    isSuspended := false, agreementsInForce := true, fundsAvailable := true }

/-- Art. 26: the witness payment is disbursable. -/
theorem disbursable_witness : Payment.witness.disbursable = true := by decide

/-- Art. 26(6): the Commission may notify Ukraine once 12 months from the initial negative
    assessment have expired without the necessary measures (Assumption 7). -/
def mayNotifyNonCompliance (negative d : Date) : Bool := decide (negative.addMonths 12 < d)

/-- Art. 26(6): Ukraine may present observations within two months of the notification. -/
def observationsDeadline (notified : Date) : Date := notified.addMonths 2

/-- Art. 26(6): proportionate reduction of the withheld amount (reused from the RRF model). -/
def reduced (amount unmetSteps totalSteps : Nat) : Nat :=
  reducedInstalment amount unmetSteps totalSteps

/-- Art. 26(6): the reduction never increases the amount. -/
theorem reduced_le (a u t : Nat) : reduced a u t ≤ a := by
  simp [reduced, reducedInstalment]

/-- Art. 26(6): the observation period ends after the earliest notification date. -/
theorem observations_after_notification (n : Date) (hn : n.Valid) :
    n ≤ observationsDeadline n := Date.toDays_le_addMonths hn 2

/-! ## Transparency (Art. 27) -/

/-- Art. 27(1): EUR 100 000 cumulatively over four years. -/
def publicationThreshold : Nat := 10000000

/-- Art. 27(1) and (3): the recipient is published if its funding exceeds the threshold and
    disclosure does not risk rights and freedoms or serious commercial harm. -/
def publish (cumulativeFourYears : Nat) (risk : Bool) : Bool :=
  decide (cumulativeFourYears > publicationThreshold) && !risk

/-- Art. 27(1): exactly EUR 100 000 is not "exceeding" the threshold. -/
theorem threshold_exclusive : publish publicationThreshold false = false := by decide

/-! ## Ukraine Investment Framework and Guarantee (Arts. 28, 31, 32) -/

/-- Art. 28(6): at least 15 % of the guarantees support micro, small and medium-sized
    enterprises. -/
def smeShareOk (sme guarantees : Nat) : Bool := atLeastPct 15 sme guarantees

/-- Art. 28(9): at least 20 % of the Investment Framework support and Plan investments
    contributes to climate, environment and the green transition. -/
def climateShareOk (climate total : Nat) : Bool := atLeastPct 20 climate total

/-- Art. 31(1): Ukraine Guarantee of EUR 7 800 000 000 in current prices. -/
def guarantee : Nat := 780000000000

/-- Art. 31(6): indicative dedicated minimum for the EIB Group, 25 % of the Guarantee. -/
def eibDedicated : Nat := guarantee * 2500 / 10000

/-- Art. 31(8): at most 30 % of the Guarantee through External Action Guarantee agreements. -/
def eagMax : Nat := guarantee * 3000 / 10000

/-- Art. 31(6) and (8): EUR 1,95 billion and EUR 2,34 billion; together within the Guarantee. -/
theorem guarantee_split :
    eibDedicated = 195000000000 ∧ eagMax = 234000000000 ∧ eibDedicated + eagMax ≤ guarantee := by
  decide

/-- Art. 31(7): after 31 December 2025 the remaining dedicated amount is open to all eligible
    counterparts. -/
def dedicatedOnlyForEib (approval : Date) : Bool := decide (approval ≤ eibApprovalDeadline)

/-- Art. 31(3): Guarantee agreements may be concluded until 31 December 2027. -/
def agreementTimely (d : Date) : Bool := decide (d ≤ guaranteeAgreementsUntil)

/-- Art. 31(10): counterparts sign with intermediaries or final recipients within three years
    of the Guarantee agreement (extensions when the guarantee is increased are not modelled). -/
def contractDeadline (agreement : Date) : Date := agreement.addMonths 36

/-- Art. 32(1): initial provisioning rate, 70 %, in basis points. -/
def provisioningBp : Nat := 7000

/-- Art. 32(1): provisioning on the full Guarantee, EUR 5,46 billion. -/
theorem provisioning_full : guarantee * provisioningBp / 10000 = 546000000000 := by decide

/-- Art. 32(3): a delegated act may set a new maximum Guarantee within 30 % of the Art. 31(1)
    amount, and an increase only together with a lower provisioning rate. -/
def guaranteeChangeOk (newMax oldRateBp newRateBp : Nat) : Bool :=
  decide (10000 * newMax ≤ 13000 * guarantee) && decide (7000 * guarantee ≤ 10000 * newMax) &&
    (decide (newMax ≤ guarantee) || decide (newRateBp < oldRateBp))

/-- Art. 32(3): an increase without lowering the provisioning rate is not allowed. -/
theorem no_increase_without_lower_rate (m r : Nat) (h : guarantee < m) :
    guaranteeChangeOk m r r = false := by
  simp only [guaranteeChangeOk, Bool.and_eq_false_iff, Bool.or_eq_false_iff,
    decide_eq_false_iff_not]
  right
  exact ⟨Nat.not_le_of_lt h, Nat.lt_irrefl r⟩

/-- Art. 32(3): the range of the maximum Guarantee, EUR 5,46 to 10,14 billion. -/
theorem guarantee_range :
    guaranteeChangeOk 546000000000 7000 7000 = true ∧
    guaranteeChangeOk 545999999999 7000 7000 = false ∧
    guaranteeChangeOk 1014000000000 7000 6000 = true ∧
    guaranteeChangeOk 1014000000001 7000 6000 = false := by decide

/-! ## Pillar III and governance (Arts. 34, 36, 37, 41) -/

/-- Art. 34(6)(a): provisioning for external lending mandate liabilities, up to
    EUR 1,586 billion. -/
def elmProvisioningCap : Nat := 158600000000

/-- Art. 34(6)(a): only loan amounts disbursed after 15 July 2022 count. -/
def elmLoanCounts (disbursed : Date) : Bool := decide ((⟨2022, 7, 15⟩ : Date) < disbursed)

/-- Art. 34(6)(c): paid-in provisioning of 9 % for uncommitted assistance under Decision
    2022/1628, in basis points. -/
def mfaProvisioningBp : Nat := 900

/-- Art. 36(1): the Audit Board must exist before the first payment request. -/
def auditBoardTimely (established firstRequest : Date) : Bool := decide (established < firstRequest)

/-- Art. 37(1): dialogues with Parliament at least every four months: each dialogue within four
    months of the previous one. -/
def dialoguesOk : List Date → Bool
  | a :: b :: rest => decide (b ≤ a.addMonths 4) && dialoguesOk (b :: rest)
  | _ => true

/-- Art. 41(6): end of the objection period for a delegated act: two months from notification,
    four if extended. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 41(6): a delegated act notified on 31 December 2025 can be objected to until
    28 February 2026, or until 30 April 2026 with the extension. -/
theorem objection_example :
    objectionEnd ⟨2025, 12, 31⟩ false = ⟨2026, 2, 28⟩ ∧
    objectionEnd ⟨2025, 12, 31⟩ true = ⟨2026, 4, 30⟩ := by decide

end EuLaw.Programmes.UkraineFacility
