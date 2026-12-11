import EuLawLean.Regional.ERDF
import EuLawLean.Regional.CPR2014
import EuLawLean.Budget.FinancialRegulation

/-!
# Regulation (EU) 2021/1060: Common Provisions Regulation 2021-2027 (financial rules)

Source: Regulation (EU) 2021/1060 of the European Parliament and of the Council of 24 June 2021
laying down common provisions on the European Regional Development Fund, the European Social
Fund Plus, the Cohesion Fund, the Just Transition Fund and the European Maritime, Fisheries and
Aquaculture Fund and financial rules for those and for the Asylum, Migration and Integration Fund,
the Internal Security Fund and the Instrument for Financial Support for Border Management and
Visa Policy, OJ L 231, 30.6.2021, p. 159, ELI <http://data.europa.eu/eli/reg/2021/1060/oj>.
Version used: consolidated text 02021R1060-20260701 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02021R1060-20260701>).

## Legal status on 11 December 2026

* In force since 1 July 2021 (Art. 119: day following publication on 30 June 2021).
* The consolidated text records six amending acts and one corrigendum (amendment markers of the
  consolidated text, articles and Annexes):
  * M1: Regulation (EU) 2022/2039 (FAST-CARE), OJ L 275, 25.10.2022: additional pre-financing
    (Art. 90(2) third subparagraph, 90(5)), Art. 112(7) (100 % for the integration of third-country
    nationals), Art. 118a (phased operations selected before 29 June 2022), Annex I.
  * M2: Regulation (EU) 2023/435 (REPowerEU), OJ L 63, 28.2.2023: Art. 22(3)(g)(i), Art. 24(8),
    Art. 26a (7,5 %), Annex V.
  * M3: Regulation (EU) 2023/955 (Social Climate Fund), OJ L 130, 16.5.2023: Art. 26b.
  * M4: Regulation (EU) 2024/795 (STEP), OJ L, 29.2.2024: Art. 2(45), Art. 6(1) second
    subparagraph, Art. 13(5), (6), Art. 14, Art. 24(9), (10), Art. 49(7), Annex I.
  * M5: Regulation (EU) 2024/1351 (asylum and migration management), OJ L, 22.5.2024: solidarity
    actions in Art. 36(3a), Art. 63(6) and 63(7).
  * M6: Commission Delegated Regulation (EU) 2025/2190, OJ L, 24.10.2025: Annex I (not modelled).
  * C1: corrigendum, OJ L 241, 19.9.2022, p. 16.
* No amending act dated after the consolidated version is recorded. CELLAR does not record the
  2024 RESTORE Regulation 2024/3236 or the 2025 mid-term review Regulation 2025/1914 as amending
  Regulation 2021/1060: the mid-term changes reused here (eligibility and decommitment extended to
  31 December 2030 under Art. 7a of Regulation 2021/1058) are in the Fund-specific Regulation
  and are taken from `ERDF.lean`.
* Pending proposals were not checked against their text; none is modelled.
* No judgment of the Court of Justice is cited: the CELLAR query for case law linked to the act
  failed during this run, and no judgment was read.

## Corrections to the task brief

* The 95 % interim payment rule is in Art. 93(2), not Art. 91. Art. 91 governs the six payment
  applications a year, the final application of the accounting year and the split of expenditure
  by enabling condition.
* Art. 105(1) sets n+3 for the commitments of every year 2021 to 2026; the consolidated text has
  no n+2 rule. The 2027 commitments are not subject to Art. 105(1): they fall under Art. 105(2)
  (commitments still open on 31 December 2029, decommitted if the assurance package and the final
  performance report are not submitted by 15 February 2031, Art. 43(1)).
* Art. 15(6) is not about non-reimbursement as such: the non-reimbursement rule is Art. 15(5)
  (condition not fulfilled at approval) and Art. 15(6) third subparagraph (condition no longer
  fulfilled).
* Art. 90(2) sets six yearly instalments of 0,5 % (2021 to 2026); M1 adds 0,5 % in 2022 and
  0,5 % in 2023 for ERDF, ESF+ and Cohesion Fund programmes of the Investment for jobs and growth
  goal: 4 % in total for those programmes, 3 % for the others.
* The co-financing rates of Art. 112(3) match the brief (85 %, 70 % or 60 %, 50 % or 40 %,
  outermost regions as less developed regions, Cohesion Fund 85 %).
* The eligibility period of Art. 63(2) runs from the earlier of the submission of the programme
  and 1 January 2021, to 31 December 2029.

## Checked figures and rules

* Art. 2(29): accounting years 1 July to 30 June; the first from the start of eligibility to
  30 June 2022, the final 1 July 2029 to 30 June 2030.
* Art. 14(1): InvestEU contribution up to 2 % in the Partnership Agreement, up to 3 % more after
  1 January 2023.
* Art. 15: four horizontal enabling conditions (Annex III), sixteen thematic ones (Annex IV, 1.1
  to 4.6); State aid condition not applicable to AMIF, ISF and BMVI programmes (15(1)); Annex IV
  not applicable to the JTF (15(7)); fulfilled when all criteria are met (15(2)); assessment
  within 3 months, observations within 1 month (15(4)); no reimbursement until the Commission
  confirms fulfilment, except operations contributing to fulfilment (15(5)), and after a lapse
  (15(6)).
* Art. 18: mid-term assessment by 31 March 2025; Commission decision within 3 months or request
  within 2 months; flexibility amount unavailable until the decision.
* Art. 26: transfers to instruments up to 5 % (together with Art. 14(1) contributions), to other
  Funds up to 5 %, additional 20 % (25 % if unemployment 2017-2019 under 3 %) between ERDF, ESF+
  and Cohesion Fund; Art. 26(9) and Art. 26b(5): decommitment clock from the year of the actual
  commitment. Art. 26a: 7,5 % for REPowerEU objectives.
* Art. 43(1): final performance report by 15 February 2031.
* Art. 63: eligibility from the earlier of submission and 1 January 2021 to 31 December 2029,
  start after an amendment (request date, natural disaster date, 11 June 2024 for solidarity
  actions), new types of intervention, new programmes, completed operations and their exceptions.
* Art. 86: flexibility amount 50 % of the 2026 and 2027 contributions; commitments 2021 to 2027.
* Art. 88: repayment due on the last day of the second month after the recovery order; late
  interest at the ECB main refinancing rate plus 1,5 points.
* Art. 89: three types of payment. Art. 90: pre-financing as above; Arts. 90(3), (4) derogations;
  90(5) annual clearing of the 2021 and 2022 instalments.
* Art. 91: at most six applications per accounting year, one per period ending 28 February,
  31 May, 31 July, 31 October, 30 November and 31 December; the final application is the last
  one submitted by 31 July; State aid advances (40 %, guarantee, coverage within 3 years or by
  31 December 2029).
* Art. 93: interim payments within 60 days, 95 % of the co-financed amount, capped per priority
  and at the amount requested; balance caps (93(5)); 10 % increase for assisted Member States,
  not for Interreg (93(6), (7)).
* Art. 96: interruption at most 6 months, plus 3 with the Member State's agreement.
* Art. 98(1): assurance package by 15 February; Art. 99: Commission examination by 31 May.
* Arts. 105 to 107: n+3 for 2021 to 2026, closure decommitment, exceptions (legal proceedings,
  force majeure), information by 31 January, 2 months to agree, financing plan by 30 June,
  proportional reduction by Fund, decision amended by 31 October.
* Art. 108: categories of region (75 % and 100 % of the EU-27 GDP per capita), Cohesion Fund
  below 90 % of GNI per capita, list valid 2021 to 2027.
* Arts. 109, 110: EUR 330 234 776 621 (2018 prices) for ERDF, ESF+ and Cohesion Fund, EUR 7,5
  billion JTF, EUR 10 billion NGEU for the JTF, EUR 329 684 776 621 for Investment for jobs and
  growth (97,6 %), EUR 8 050 000 000 for Interreg (2,4 %), ESF+ EUR 87 319 331 844, CEF transfer
  EUR 10 billion, ESF+ transnational EUR 175 million.
* Art. 111: transfers between categories of region (5 %, plus 10 % below 90 % GNI); Interreg
  share at least 35 % before and 25 % after a transfer to Investment for jobs and growth.
* Art. 112: maximum co-financing rates 85, 70, 60, 50, 40 %, outermost regions 85 %, Cohesion
  Fund 85 %, JTF 85, 70, 50 %, Interreg 80 %, +10 points for CLLD, 100 % for Commission
  technical assistance, Art. 112(7) (100 % until 30 June 2024, 5 % cap, 30 % local share).
* Art. 114(6): objection period 2 months, extendable by 2. Art. 116: review by 31 December 2027.
* Arts. 118, 118a: phased operations (EUR 5 million; EUR 1 million and selection and start before
  29 June 2022). Art. 119: entry into force.

## Assumptions

* Amounts are whole euros (`Nat`), as in `ERDF.lean`, whose amounts are reused; rates are basis
  points (85 % = 8500). Percentage results are rounded down.
* Art. 15(6): the exception of Art. 15(5) second subparagraph (operations contributing to the
  fulfilment) is written only for Art. 15(5); when a condition has lapsed, no expenditure of the
  specific objective is reimbursed.
* Art. 15(5): "without prejudice to Article 105" is read as: expenditure included in a payment
  application counts against decommitment even when it is not reimbursed.
* Art. 63(8) is read as a special rule for programmes approved later in the period (start at the
  submission of the request), and Art. 63(2) as the rule for the initial programmes.
* Art. 63(7): the programme "may provide" an earlier start; the model gives the earliest start
  the programme may provide.
* Art. 88: the delay runs from the due date to the date of payment, both included; the rate is the
  ECB rate plus 150 basis points, not below zero; interest is computed with the actual/365
  convention of `FinancialRegulation.interest`.
* Art. 90(2): the 2023 additional instalment of a programme adopted after 2023 is paid in the year
  of adoption, like the other instalments (the text says so only for the 2022 one). The qualifier
  "for programmes supported by the ERDF, ESF+ or the Cohesion Fund under the Investment for jobs
  and growth goal" is read as covering both additional instalments, 2022 and 2023.
* Art. 63(7) second subparagraph names the ERDF, the Cohesion Fund, the JTF, the EMFAF, the AMIF,
  the ISF and the BMVI; the ESF+ is not named, and for it any expenditure made eligible by an
  amendment is taken to be eligible from the request (first subparagraph only).
* Art. 91(1): an application submitted from 1 August to 31 July counts for the accounting year
  ending on the 30 June in that span (second subparagraph: the last application by 31 July is the
  final one for the year just ended). The six periods from 1 August to 31 July are exactly the
  six periods of Art. 91(1), so one application per period implies at most six per accounting
  year; `scheduleOk` checks one per period.
* Art. 91(5)(c): "within 3 years following the year of the payment" ends on 31 December of the
  third year after the year of payment.
* Art. 93(6): "increased by 10 % above the co-financing rate" is read as ten percentage points
  (`ERDF.plusTenPoints`, capped at 100 %); the relative reading (110 % of the rate) is shown to
  differ.
* Art. 105(1): decommitment is computed on cumulative amounts (payments are attributed to the
  earliest open commitment, Art. 93(2)).
* Arts. 105, 63(2): the extension to 31 December 2030 under Art. 7a(5) of Regulation 2021/1058
  (`ERDF.Programme.extended`) is not applied to `decommitDeadline` or `closureDecommitment`,
  which follow the CPR text only.
* Art. 107(3): the proportional reduction by Fund is rounded down for each Fund.
* Art. 111(1)(a): the 5 % (and the additional 10 %) is measured on the initial allocation of the
  category from which the resources are transferred.
* Art. 112(5): the CLLD increase is capped at 100 % (`ERDF.plusTenPoints`); with the rates of
  Art. 112(3) and (4) the cap is never reached.
* Art. 112(7), fourth subparagraph: "reduced proportionately" is read as reimbursement multiplied
  by the actual local share divided by 30 %.

Not modelled: programming (Partnership Agreement, programme content and approval beyond the
deadlines listed), monitoring, evaluation, communication and visibility, management and control
systems, financial instruments (Arts. 58 to 62, 92), simplified cost options (Arts. 53 to 56, 94,
95), suspension of payments (Art. 97), financial corrections (Arts. 101 to 104),
the content of the assurance package, the Annexes other than III and IV (names only), the
methodology of Annex XXVI, macroeconomic conditionality (Art. 19), Art. 107(1) and the default
reduction by priority of Art. 107(3) second subparagraph, the higher co-financing rates that the
ESF+ Regulation (Art. 112(3) fourth subparagraph) and the Interreg Regulation (strand D and
external cross-border programmes, Art. 112(4)) may set.
-/

namespace EuLaw.Regional.CPR2021

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Dates (Art. 119) -/

/-- Publication of Regulation 2021/1060 in the OJ (OJ L 231, 30.6.2021), basis of Art. 119. -/
def publication : Date := ⟨2021, 6, 30⟩

/-- Art. 119: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce publication (some .dayFollowing)

/-- Art. 119: 1 July 2021, the same day as the ERDF and Cohesion Fund Regulation. -/
theorem inForce_eq : inForce = ⟨2021, 7, 1⟩ ∧ inForce = ERDF.inForce := by decide

/-- The amending acts recorded in the consolidated text 02021R1060-20260701, which inserted among
    others Arts. 26a, 26b, 63(7) fourth subparagraph, 90(2) third subparagraph, 112(7) and
    118a. -/
inductive Amendment where
  /-- M1: Regulation (EU) 2022/2039 (Arts. 90, 112(7), 118a). -/
  | fastCare
  /-- M2: Regulation (EU) 2023/435 (Art. 26a). -/
  | repowerEU
  /-- M3: Regulation (EU) 2023/955 (Art. 26b). -/
  | socialClimateFund
  /-- M4: Regulation (EU) 2024/795 (STEP, Arts. 2(45), 6(1), 13, 24, 49). -/
  | step
  /-- M5: Regulation (EU) 2024/1351 (Art. 63(6), (7)). -/
  | asylumMigration
  /-- M6: Delegated Regulation (EU) 2025/2190 (Annex I). -/
  | annexI2025
  deriving DecidableEq, Repr

/-- OJ publication date of each amending act (for the provisions it inserted, e.g. Art. 90(2)
    third subparagraph: "immediately following the entry into force"). -/
def Amendment.published : Amendment → Date
  | .fastCare => ⟨2022, 10, 25⟩
  | .repowerEU => ⟨2023, 2, 28⟩
  | .socialClimateFund => ⟨2023, 5, 16⟩
  | .step => ⟨2024, 2, 29⟩
  | .asylumMigration => ⟨2024, 5, 22⟩
  | .annexI2025 => ⟨2025, 10, 24⟩

/-! ## Funds -/

/-- Art. 1(1): the Funds covered (financial rules only for AMIF, ISF and BMVI). -/
inductive Fund where
  | erdf | esfPlus | cohesionFund | jtf | emfaf | amif | isf | bmvi
  deriving DecidableEq, Repr

/-- Arts. 15(1), 90(4): the home affairs Funds (AMIF, ISF, BMVI). -/
def Fund.homeAffairs (f : Fund) : Bool := f == .amif || f == .isf || f == .bmvi

/-! ## Accounting years (Art. 2(29)) -/

/-- Art. 63(2): start of the programming period for eligibility, 1 January 2021. -/
def periodStart : Date := ⟨2021, 1, 1⟩

/-- Art. 63(2): end of the eligibility period, 31 December 2029. -/
def eligibilityEnd : Date := ⟨2029, 12, 31⟩

/-- Art. 63(2): eligibility starts on the earlier of the submission of the programme and
    1 January 2021. -/
def eligibilityStart (programmeSubmitted : Date) : Date :=
  CPR2014.earlier programmeSubmitted periodStart

/-- Art. 2(29): the accounting year ending on 30 June of year `y` (start, end); the first ends on
    30 June 2022 and starts with eligibility, the final one is 1 July 2029 to 30 June 2030. -/
def accountingYear (eligStart : Date) (y : Nat) : Date × Date :=
  if y ≤ 2022 then (eligStart, ⟨2022, 6, 30⟩) else (⟨y - 1, 7, 1⟩, ⟨y, 6, 30⟩)

/-- Art. 2(29): the final accounting year. -/
def finalAccountingYear : Date × Date := (⟨2029, 7, 1⟩, ⟨2030, 6, 30⟩)

/-- Art. 2(29): the accounting year ending in 2030 is the final one. -/
theorem final_accountingYear (s : Date) : accountingYear s 2030 = finalAccountingYear := by
  simp [accountingYear, finalAccountingYear]

/-- Art. 2(29): the year in which the accounting year containing `d` ends (from 2022). -/
def accountingYearOf (d : Date) : Nat := max 2022 (if 7 ≤ d.month then d.year + 1 else d.year)

/-! ## Enabling conditions (Art. 15, Annexes III and IV) -/

/-- Annex III: the four horizontal enabling conditions (Art. 15(1)). -/
inductive Horizontal where
  | publicProcurement | stateAid | charter | uncrpd
  deriving DecidableEq, Repr

/-- Annex III: list of the horizontal enabling conditions (Art. 15(1)). -/
def Horizontal.all : List Horizontal := [.publicProcurement, .stateAid, .charter, .uncrpd]

/-- Art. 15(1) fourth subparagraph: the State aid condition does not apply to AMIF, ISF and BMVI
    programmes. -/
def Horizontal.applies (f : Fund) : Horizontal → Bool
  | .stateAid => !f.homeAffairs
  | _ => true

/-- Annex IV: the sixteen thematic enabling conditions (Art. 15(1)), numbered 1.1 to 4.6. -/
inductive Thematic where
  | smartSpecialisation | broadband
  | renovation | energyGovernance | renewables | disasterRisk | water | waste | priorityActions
  | transport
  | activeLabourMarket | genderEquality | education | socialInclusion | roma | health
  deriving DecidableEq, Repr

/-- Annex IV: list of the thematic enabling conditions (Art. 15(1)). -/
def Thematic.all : List Thematic :=
  [.smartSpecialisation, .broadband, .renovation, .energyGovernance, .renewables, .disasterRisk,
   .water, .waste, .priorityActions, .transport, .activeLabourMarket, .genderEquality,
   .education, .socialInclusion, .roma, .health]

/-- Annex IV: the policy objective of each thematic condition (Art. 15(1)). -/
def Thematic.po : Thematic → Nat
  | .smartSpecialisation | .broadband => 1
  | .renovation | .energyGovernance | .renewables | .disasterRisk | .water | .waste
  | .priorityActions => 2
  | .transport => 3
  | _ => 4

/-- Annex IV: there are sixteen thematic and four horizontal conditions (Art. 15(1)). -/
theorem condition_counts : Thematic.all.length = 16 ∧ Horizontal.all.length = 4 := by decide

/-- Art. 15(1) third subparagraph and 15(7): Annex IV applies to the ERDF, the ESF+ and the
    Cohesion Fund, not to the JTF (nor to resources transferred to it). -/
def thematicApplies (f : Fund) : Bool := f == .erdf || f == .esfPlus || f == .cohesionFund

/-- Art. 15(2): an enabling condition is fulfilled where all the related criteria are met. -/
def fulfilled (criteria : List Bool) : Bool := criteria.all id

/-- Art. 15(2): one unmet criterion is enough for non-fulfilment. -/
theorem fulfilled_false_of_mem (cs : List Bool) (h : false ∈ cs) : fulfilled cs = false := by
  unfold fulfilled
  rw [Bool.eq_false_iff]
  intro hall
  rw [List.all_eq_true] at hall
  exact Bool.false_ne_true (hall false h)

/-- Art. 15(4) first subparagraph: the Commission assesses within 3 months of receipt of the
    information (day number of the last day). -/
def assessmentEnd (received : Date) : Nat := (Reg1182_71.Period.months 3).lastDay received

/-- Art. 15(4) third subparagraph: the Member State presents observations within 1 month. -/
def observationsEnd (informed : Date) : Nat := (Reg1182_71.Period.months 1).lastDay informed

/-- Art. 15(5), (6): state of an enabling condition linked to a specific objective. -/
inductive ECState where
  /-- Fulfilled at approval, or fulfilment confirmed by the Commission (Art. 15(4)). -/
  | fulfilled
  /-- Not fulfilled at approval and not yet confirmed (Art. 15(5)). -/
  | notFulfilledAtApproval
  /-- The Commission concluded that the non-fulfilment persists (Art. 15(6) third
      subparagraph). -/
  | lapsed
  deriving DecidableEq, Repr

/-- Art. 15(5), (6): whether expenditure is reimbursed, given the state and whether the operation
    contributes to the fulfilment of the condition (Art. 15(5) second subparagraph; see
    Assumptions for Art. 15(6)). Expenditure may always be included in payment applications. -/
def reimbursable : ECState → Bool → Bool
  | .fulfilled, _ => true
  | .notFulfilledAtApproval, contributes => contributes
  | .lapsed, _ => false

/-- A line of a payment application for a specific objective (Art. 91(3)). -/
structure Line where
  /-- Eligible expenditure (Art. 91(3)(a) or (d)). -/
  expenditure : Nat
  /-- The states of the enabling conditions linked to the specific objective (Art. 15). -/
  states : List ECState
  /-- The operation contributes to the fulfilment of the conditions (Art. 15(5)). -/
  contributes : Bool
  deriving Repr

/-- Art. 15(5), (6): a line is reimbursed only if every linked condition allows it. -/
def Line.reimbursable (l : Line) : Bool := l.states.all (fun s => CPR2021.reimbursable s l.contributes)

/-- Art. 91(3): total expenditure included in the payment application. -/
def sumAll : List Line → Nat
  | [] => 0
  | l :: ls => l.expenditure + sumAll ls

/-- Art. 91(3)(a): expenditure linked to fulfilled conditions or contributing operations. -/
def sumReimbursable : List Line → Nat
  | [] => 0
  | l :: ls => (if l.reimbursable then l.expenditure else 0) + sumReimbursable ls

/-- Art. 91(3)(d): expenditure included but not reimbursed (Art. 15(5), (6)). -/
def sumWithheld : List Line → Nat
  | [] => 0
  | l :: ls => (if l.reimbursable then 0 else l.expenditure) + sumWithheld ls

/-- Art. 91(3): points (a) and (d) partition the expenditure. -/
theorem split_expenditure (ls : List Line) :
    sumReimbursable ls + sumWithheld ls = sumAll ls := by
  induction ls with
  | nil => rfl
  | cons l ls ih =>
    simp only [sumReimbursable, sumWithheld, sumAll]
    cases l.reimbursable <;> simp <;> omega

/-- Art. 15(5), (6): changing the state of the conditions does not change what is included in
    the payment application (helper for Art. 105). -/
theorem sumAll_states (ls : List Line) (ss : List ECState) :
    sumAll (ls.map (fun l => { l with states := ss })) = sumAll ls := by
  induction ls with
  | nil => rfl
  | cons l ls ih => simp only [List.map, sumAll, ih]

/-! ## Eligibility (Art. 63) -/

/-- Art. 63(2): expenditure incurred and paid on `paid` is within the eligibility period. -/
def expenditureEligible (programmeSubmitted paid : Date) : Bool :=
  CPR2014.onOrBefore (eligibilityStart programmeSubmitted) paid &&
    CPR2014.onOrBefore paid eligibilityEnd

/-- Art. 63(2): nothing paid after 31 December 2029 is eligible. -/
theorem not_eligible_after_2029 (s p : Date) (h : eligibilityEnd.key < p.key) :
    expenditureEligible s p = false := by
  unfold expenditureEligible CPR2014.onOrBefore
  have : ¬ (p.key ≤ eligibilityEnd.key) := by omega
  simp [this]

/-- Art. 63(2) and Art. 7a(5) of Regulation 2021/1058: the ERDF end date is 31 December 2029
    unless the mid-term extension applies. -/
theorem eligibilityEnd_erdf (p : ERDF.Programme) (h : p.extended = false) :
    p.eligibilityEnd = eligibilityEnd := by
  simp [ERDF.Programme.eligibilityEnd, h, eligibilityEnd]

/-- Art. 63(2): the extension of Regulation 2021/1058 never shortens eligibility. -/
theorem eligibilityEnd_le_erdf (p : ERDF.Programme) : eligibilityEnd ≤ p.eligibilityEnd := by
  unfold ERDF.Programme.eligibilityEnd
  split <;> decide

/-- Art. 63(7): kinds of programme amendment. -/
inductive AmendmentKind where
  /-- Art. 63(7) first subparagraph. -/
  | ordinary
  /-- Art. 63(7) third subparagraph: response to a natural disaster. -/
  | naturalDisaster (occurred : Date)
  /-- Art. 63(7) fourth subparagraph: financial support for solidarity actions. -/
  | solidarityActions
  deriving Repr

/-- Art. 63(7): earliest start of eligibility of expenditure that becomes eligible through an
    amendment (the programme may provide the earlier dates). -/
def amendmentEligibleFrom (requestSubmitted : Date) : AmendmentKind → Date
  | .ordinary => requestSubmitted
  | .naturalDisaster occurred => CPR2014.earlier occurred requestSubmitted
  | .solidarityActions => CPR2014.earlier ⟨2024, 6, 11⟩ requestSubmitted

/-- Art. 63(7) second subparagraph: expenditure becomes eligible through an amendment when a new
    type of intervention is added (Annex I, Table 1 for the ERDF, the Cohesion Fund and the JTF;
    the Fund-specific Regulations for the EMFAF, the AMIF, the ISF and the BMVI). The ESF+ is not
    named (see Assumptions). -/
def becomesEligibleByAmendment (f : Fund) (newInterventionType : Bool) : Bool :=
  if f == .esfPlus then true else newInterventionType

/-- Art. 63(8): a new programme approved during the period: eligible from the submission of the
    request (see Assumptions). -/
def newProgrammeEligibleFrom (requestSubmitted : Date) : Date := requestSubmitted

/-- Art. 63(6): operations exempt from the bar on completed operations. -/
inductive CompletionExemption where
  /-- EMFAF compensation for outermost regions (Art. 24 EMFAF Regulation). -/
  | emfafOutermost
  /-- Additional funding for outermost regions (Art. 110(1)(e)). -/
  | outermostAdditional
  /-- Solidarity actions (AMIF and BMVI, M5). -/
  | solidarityActions
  /-- No exemption. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 63(6): an operation physically completed or fully implemented before the application
    may not be selected, unless exempt. -/
def maySelect (completedBeforeApplication : Bool) (e : CompletionExemption) : Bool :=
  !completedBeforeApplication || e != .none

/-! ## Budgetary commitments (Art. 86) -/

/-- Art. 86(1): the flexibility amount, 50 % of the contribution for 2026 and 2027 (rounded
    down). -/
def flexibilityAmount (c2026 c2027 : Nat) : Nat := (c2026 + c2027) / 2

/-- Art. 86(2): commitments are made in annual instalments from 2021 to 2027. -/
def commitmentYear (y : Nat) : Bool := 2021 ≤ y && y ≤ 2027

/-! ## Mid-term review (Art. 18) -/

/-- Art. 18(2): the mid-term assessment is due by 31 March 2025. -/
def midTermDeadline : Date := ⟨2025, 3, 31⟩

/-- Art. 18(4)(a): the Commission confirms the flexibility amount within 3 months of the
    assessment (day number). -/
def confirmationEnd (assessment : Date) : Nat := (Reg1182_71.Period.months 3).lastDay assessment

/-- Art. 18(4)(b): or asks for an amended programme within 2 months (day number). -/
def amendmentRequestEnd (assessment : Date) : Nat :=
  (Reg1182_71.Period.months 2).lastDay assessment

/-- Art. 18(5): the flexibility amount is not available for selection before the decision. -/
def flexibilityAvailable (decisionAdopted : Bool) : Bool := decisionAdopted

/-! ## Transfers (Arts. 14, 26, 26a, 26b, 111) -/

/-- Art. 14(1): InvestEU contributions: up to 2 % in the Partnership Agreement and up to 3 % more
    by programme amendment after 1 January 2023, of the initial national allocation. -/
def investEUOk (initial inPartnership later : Nat) : Bool :=
  100 * inPartnership ≤ 2 * initial && 100 * later ≤ 3 * initial

/-- Art. 26(1): transfers of one Fund's initial national allocation: up to 5 % to instruments
    (together with the Art. 14(1) first subparagraph contributions at most 5 %), up to 5 % to other
    Funds, and an additional 20 % (25 % if unemployment 2017-2019 was under 3 %) between the
    ERDF, the ESF+ and the Cohesion Fund. -/
def transfersOk (initial toInstruments investEU toFunds additional : Nat)
    (lowUnemployment : Bool) : Bool :=
  100 * toInstruments ≤ 5 * initial && 100 * (toInstruments + investEU) ≤ 5 * initial &&
    100 * toFunds ≤ 5 * initial &&
    100 * additional ≤ (if lowUnemployment then 25 else 20) * initial

/-- Art. 26(6): JTF resources are not transferable and the JTF receives no transfers. -/
def transferAllowed (source target : Fund) : Bool := source != .jtf && target != .jtf

/-- Art. 26(5): a transfer by programme amendment concerns only future calendar years. -/
def transferYearOk (amendmentYear transferYear : Nat) : Bool := amendmentYear < transferYear

/-- Art. 26a(1): up to 7,5 % of the initial allocation for REPowerEU objectives. -/
def repowerEUOk (initial amount : Nat) : Bool := 1000 * amount ≤ 75 * initial

/-- Art. 111(1)(a): downward transfers between categories of region: 5 % of the initial
    allocation of the source category, plus 10 % from less developed regions where GNI per
    capita is under 90 % (see Assumptions). -/
def categoryTransferCapBp (fromLessDeveloped gniBelow90 : Bool) : Nat :=
  if fromLessDeveloped && gniBelow90 then 1500 else 500

/-- Art. 111(1): a downward transfer is within the cap; upward transfers (point (b)) have none. -/
def categoryTransferOk (transferred initial : Nat) (downward fromLessDeveloped gniBelow90 : Bool) :
    Bool :=
  !downward || 10000 * transferred ≤ categoryTransferCapBp fromLessDeveloped gniBelow90 * initial

/-- Art. 111(3), (4): a transfer from Interreg to Investment for jobs and growth requires an
    Interreg share of at least 35 % before and at least 25 % after. -/
def interregTransferOk (interreg igj transfer : Nat) : Bool :=
  transfer ≤ interreg && 100 * interreg ≥ 35 * (interreg + igj) &&
    100 * (interreg - transfer) ≥ 25 * (interreg + igj)

/-! ## Repayment (Art. 88) -/

/-- Art. 88(1): the due date is the last day of the second month following the issuing of the
    recovery order. -/
def repaymentDue (issued : Date) : Date :=
  let m := (⟨issued.year, issued.month, 1⟩ : Date).addMonths 2
  ⟨m.year, m.month, daysInMonth m.year m.month⟩

/-- Art. 88(2): the late-payment rate, ECB main refinancing rate plus 1,5 points (basis points,
    not below zero). -/
def lateRateBp (ecbBp : Int) : Nat := (ecbBp + 150).toNat

/-- Art. 88(2): days of delay, from the due date to the payment date, both included. -/
def daysLate (due paid : Date) : Nat :=
  if paid.toDays < due.toDays then 0 else paid.toDays - due.toDays + 1

/-- Art. 88(2): late-payment interest (Financial Regulation interest formula). -/
def lateInterest (principal : Nat) (ecbBp : Int) (due paid : Date) : Nat :=
  EuLaw.Budget.FinancialRegulation.interest principal (lateRateBp ecbBp) (daysLate due paid)

/-! ## Payments (Arts. 89 to 93) -/

/-- Art. 89: the three types of payment. -/
inductive PaymentType where
  | preFinancing | interim | balance
  deriving DecidableEq, Repr

/-- Art. 90(2): the regular yearly instalments, 0,5 % each in 2021 to 2026. -/
def regularYears : List Nat := [2021, 2022, 2023, 2024, 2025, 2026]

/-- Art. 90(2) third subparagraph (M1): additional instalments in 2022 and 2023 for ERDF, ESF+ and
    Cohesion Fund programmes of the Investment for jobs and growth goal. -/
def additionalYears (igjCohesion : Bool) : List Nat := if igjCohesion then [2022, 2023] else []

/-- Art. 90(2): each instalment is 0,5 % (50 basis points) of the total support. -/
def instalmentBp : Nat := 50

/-- Art. 90(2) second and third subparagraphs: an instalment for year `y` is paid in `y`, or in
    the year of adoption if later (see Assumptions). -/
def paidIn (adoption y : Nat) : Nat := max y adoption

/-- Helper for Art. 90(2): number of instalments of `ys` paid in year `t`. -/
def countPaidIn (adoption t : Nat) : List Nat → Nat
  | [] => 0
  | y :: ys => (if paidIn adoption y = t then 1 else 0) + countPaidIn adoption t ys

/-- Art. 90(2): pre-financing paid in year `t`, in basis points of the total support. -/
def bpPaidIn (adoption t : Nat) (igjCohesion : Bool) : Nat :=
  instalmentBp * (countPaidIn adoption t regularYears + countPaidIn adoption t (additionalYears igjCohesion))

/-- Art. 90(2): total pre-financing in basis points. -/
def totalBp (igjCohesion : Bool) : Nat :=
  instalmentBp * (regularYears.length + (additionalYears igjCohesion).length)

/-- Art. 90(2): 4 % for ERDF, ESF+ and Cohesion Fund programmes, 3 % for the others. -/
theorem totalBp_values : totalBp true = 400 ∧ totalBp false = 300 := by decide

/-- Helper for Art. 90(2): sum of `f t` over the years `ts`. -/
def sumOver (f : Nat → Nat) : List Nat → Nat
  | [] => 0
  | t :: ts => f t + sumOver f ts

/-- Art. 90(2): whatever the year of adoption (2021 to 2026), the total paid is the same. -/
theorem total_any_adoption :
    ∀ a ∈ regularYears, sumOver (fun t => bpPaidIn a t true) regularYears = 400 ∧
      sumOver (fun t => bpPaidIn a t false) regularYears = 300 := by decide

/-- Art. 90(1), (2): amount of a pre-financing payment (reuses `ERDF.preFinancing`). -/
def preFinancingAmount (adoption t : Nat) (igjCohesion : Bool) (support : Nat) : Nat :=
  ERDF.preFinancing (bpPaidIn adoption t igjCohesion) support

/-- Arts. 90(3), (4): the yearly instalments of Art. 90(2) do not apply to Interreg and home
    affairs programmes, which follow their own Regulations. -/
def regularPreFinancingApplies (f : Fund) (interreg : Bool) : Bool := !interreg && !f.homeAffairs

/-- Art. 90(5) and Art. 100(1)(c): the 2021 and 2022 instalments (not the additional one) are
    cleared every year; all others with the final accounting year. -/
def clearedAnnually (y : Nat) (additional : Bool) : Bool := (y == 2021 || y == 2022) && !additional

/-- Art. 91(1): the six periods of the year end on these dates (month, day). -/
def cutoffs : List (Nat × Nat) := [(2, 28), (5, 31), (7, 31), (10, 31), (11, 30), (12, 31)]

/-- Art. 91(1): the period (0 to 5) in which a date falls. -/
def window (d : Date) : Nat :=
  (cutoffs.filter (fun c => decide (c.1 * 100 + c.2 < d.month * 100 + d.day))).length

/-- Helper for Art. 91(1): a list without duplicates. -/
def noDup : List Nat → Bool
  | [] => true
  | x :: xs => !xs.contains x && noDup xs

/-- Art. 91(1): one application per period of each year (which also gives at most six per
    accounting year, see Assumptions). -/
def scheduleOk (ds : List Date) : Bool :=
  noDup (ds.map (fun d => d.year * 10 + window d))

/-- Art. 91(1) second subparagraph: the accounting year (by its closing 30 June) for which an
    application counts: from 1 August to 31 July (see Assumptions). -/
def applicationYear (d : Date) : Nat := if 8 ≤ d.month then d.year + 1 else d.year

/-- Art. 91(1) first subparagraph: at most six applications per accounting year. -/
def perYearOk (ds : List Date) : Bool :=
  (ds.map applicationYear).all (fun y => (ds.filter (fun d => applicationYear d == y)).length ≤ 6)

/-- Art. 91(1) second subparagraph: the final application for the accounting year ending on
    30 June `y` is the last one submitted after 31 July `y - 1` and by 31 July `y`. -/
def finalApplication (ds : List Date) (y : Nat) : Option Date :=
  ds.foldl (fun acc d =>
    if (⟨y - 1, 7, 31⟩ : Date).key < d.key && d.key ≤ (⟨y, 7, 31⟩ : Date).key then
      match acc with
      | some a => if a.key ≤ d.key then some d else some a
      | none => some d
    else acc) none

/-- Art. 91(5)(a), (b): State aid advances: guaranteed and at most 40 % of the aid. -/
def advanceOk (advance aid : Nat) (guaranteed : Bool) : Bool :=
  guaranteed && 100 * advance ≤ 40 * aid

/-- Art. 91(5)(c): advances must be covered by 31 December of the third year after payment or
    31 December 2029, whichever is earlier. -/
def advanceCoverDeadline (paid : Date) : Date :=
  CPR2014.earlier ⟨paid.year + 3, 12, 31⟩ eligibilityEnd

/-- Art. 93(1): interim payments within 60 days of receipt (day number of the last day). -/
def interimPaymentDue (received : Date) : Nat := (Reg1182_71.Period.days 60).lastDay received

/-- Art. 93(2): the amount resulting from the co-financing rate (rounded down). -/
def atRate (expenditure rateBp : Nat) : Nat := expenditure * rateBp / 10000

/-- Art. 93(2): the Commission reimburses 95 % of that amount as interim payment. -/
def interimPayment (expenditure rateBp : Nat) : Nat := expenditure * rateBp * 95 / 1000000

/-- Art. 93(2): the interim payment never exceeds the co-financed amount. -/
theorem interim_le (e r : Nat) : interimPayment e r ≤ atRate e r := by
  unfold interimPayment atRate
  generalize e * r = x
  omega

/-- Art. 93(2): the retention is about 5 %, settled in the balance (Art. 100). -/
theorem retention_five_percent (e r : Nat) :
    atRate e r ≤ interimPayment e r + atRate e r / 20 + 1 := by
  unfold interimPayment atRate
  generalize e * r = x
  omega

/-- Arts. 15(5), 91(3), 93(2): the interim payment for a payment application, on the reimbursable
    expenditure only. -/
def interimForApplication (ls : List Line) (rateBp : Nat) : Nat :=
  interimPayment (sumReimbursable ls) rateBp

/-- Art. 93(3): the interim payments for a priority are capped by the support for the priority
    in the programme decision (remaining amount). -/
def interimCapped (computed priorityRemaining : Nat) : Nat := min computed priorityRemaining

/-- Art. 93(4): where the Union contribution takes a form listed in Art. 51 (`art51Form`), the
    Commission pays no more than the amount requested. -/
def requestedCap (computed requested : Nat) (art51Form : Bool) : Nat :=
  if art51Form then min computed requested else computed

/-- Art. 93(5): the balance for a priority in the final accounting year is capped by the public
    contribution declared, the support paid to beneficiaries and the amount requested. -/
def balanceCap (publicDeclared paidToBeneficiaries requested : Nat) : Nat :=
  min (min publicDeclared paidToBeneficiaries) requested

/-- Art. 93(6), (7): the interim rate increased by ten points (capped at 100 %) for a Member State
    receiving financial assistance, not for Interreg programmes (see Assumptions). -/
def increasedRateBp (rateBp : Nat) (assisted interreg : Bool) : Nat :=
  if assisted && !interreg then ERDF.plusTenPoints rateBp else rateBp

/-- Art. 93(6): the two readings differ: at 50 %, ten points give 60 %, ten percent 55 %. -/
theorem increase_readings_differ :
    increasedRateBp 5000 true false = 6000 ∧ 5000 * 110 / 100 = 5500 := by decide

/-- Art. 93(6): the increased rate never exceeds 100 %. -/
theorem increasedRate_le (r : Nat) (a i : Bool) (h : r ≤ 10000) : increasedRateBp r a i ≤ 10000 := by
  unfold increasedRateBp ERDF.plusTenPoints
  split <;> omega

/-! ## Interruption, accounts, final report (Arts. 43, 96, 98, 99) -/

/-- Art. 96(1), (2): an interruption lasts at most 6 months, 9 with the Member State's agreement
    (the same rule as Art. 83 of Regulation 1303/2013, reused). -/
def interruptionMaxEnd (start : Date) (msAgrees : Bool) : Date :=
  CPR2014.interruptionMaxEnd start msAgrees

/-- Art. 98(1): the assurance package for the accounting year ending 30 June `y` is due by
    15 February of `y + 1`. -/
def assuranceDeadline (y : Nat) : Date := ⟨y + 1, 2, 15⟩

/-- Art. 99: the Commission examines the accounts by 31 May of the following year. -/
def examinationDeadline (y : Nat) : Date := ⟨y + 1, 5, 31⟩

/-- Art. 43(1): the final performance report is due by 15 February 2031. -/
def finalReportDeadline : Date := ⟨2031, 2, 15⟩

/-- Arts. 98(1), 43(1): the last assurance package and the final report share a deadline. -/
theorem final_documents_same_day : assuranceDeadline 2030 = finalReportDeadline := rfl

/-- Arts. 98(1), 99: the examination deadline follows the assurance package. -/
theorem examination_after_assurance (y : Nat) :
    (assuranceDeadline y).key < (examinationDeadline y).key := by
  simp only [assuranceDeadline, examinationDeadline, Date.key]
  omega

/-! ## Decommitment (Arts. 105 to 107) -/

/-- Art. 105(1): commitments of year `n` (2021 to 2026) must be used by 31 December of `n + 3`;
    other years have no such deadline (2027 falls under Art. 105(2)). -/
def decommitDeadline (n : Nat) : Option Date :=
  if 2021 ≤ n && n ≤ 2026 then some ⟨n + 3, 12, 31⟩ else none

/-- Art. 105(1): the last n+3 deadline (2026 commitments) is the end of eligibility. -/
theorem last_deadline_is_eligibility_end : decommitDeadline 2026 = some eligibilityEnd := by decide

/-- Art. 105(1): no n+3 deadline for 2027 commitments (counterexample to a uniform rule). -/
theorem no_deadline_2027 : decommitDeadline 2027 = none := by decide

/-- Art. 105(1): cumulative commitments (year, amount) whose n+3 deadline has passed by the end
    of year `y`. -/
def dueBy : List (Nat × Nat) → Nat → Nat
  | [], _ => 0
  | (n, a) :: cs, y => (if 2021 ≤ n ∧ n ≤ 2026 ∧ n + 3 ≤ y then a else 0) + dueBy cs y

/-- Art. 105(1): more commitments become due as time passes. -/
theorem dueBy_mono (cs : List (Nat × Nat)) {y z : Nat} (h : y ≤ z) : dueBy cs y ≤ dueBy cs z := by
  induction cs with
  | nil => simp [dueBy]
  | cons c cs ih =>
    obtain ⟨n, a⟩ := c
    simp only [dueBy]
    split <;> split <;> omega

/-- Arts. 105(1), 106(1): the amount decommitted at the end of year `y`, given the cumulative
    pre-financing and payment applications (`covered`) and the excepted amounts (reuses the
    2014-2020 formula). -/
def decommittedAt (cs : List (Nat × Nat)) (y covered excepted : Nat) : Nat :=
  CPR2014.decommitted (dueBy cs y) covered excepted

/-- Art. 106(1): the exceptions, legal proceedings with suspensory effect (point (a)) and force
    majeure (point (b)), reduce the amount concerned. -/
def exceptedAmount (suspendedByProceedings forceMajeure : Nat) : Nat :=
  suspendedByProceedings + forceMajeure

/-- Arts. 105(1), 106(1): more coverage never increases the decommitment. -/
theorem decommittedAt_antitone (cs : List (Nat × Nat)) (y e : Nat) {v w : Nat} (h : v ≤ w) :
    decommittedAt cs y w e ≤ decommittedAt cs y v e :=
  CPR2014.decommitted_antitone _ _ h

/-- Arts. 15(5), 105(1): withholding reimbursement under Art. 15 does not change decommitment,
    which counts all expenditure included in payment applications. -/
theorem withholding_no_effect (cs : List (Nat × Nat)) (y e pre : Nat) (ls : List Line)
    (ss : List ECState) :
    decommittedAt cs y (pre + sumAll (ls.map (fun l => { l with states := ss }))) e =
      decommittedAt cs y (pre + sumAll ls) e := by
  rw [sumAll_states]

/-- Art. 105(2): documents are on time if submitted by the Art. 43(1) date. -/
def submittedInTime : Option Date → Bool
  | some d => decide (d ≤ finalReportDeadline)
  | none => false

/-- Art. 105(2): commitments still open on 31 December 2029 are decommitted if the assurance
    package or the final performance report is late (reuses the 2014-2020 formula). -/
def closureDecommitment (openOn2029 : Nat) (assurance report : Option Date) : Nat :=
  CPR2014.closureDecommitment openOn2029 (submittedInTime assurance && submittedInTime report)

/-- Art. 106(2): information on the exceptions is due by 31 January of `y + 1`. -/
def exceptionInfoDeadline (y : Nat) : Date := ⟨y + 1, 1, 31⟩

/-- Art. 107(2): the Member State has 2 months to agree or submit observations (day number). -/
def agreementEnd (informed : Date) : Nat := (Reg1182_71.Period.months 2).lastDay informed

/-- Art. 107(3): the amended financing plan is due by 30 June of `y + 1`. -/
def financingPlanDeadline (y : Nat) : Date := ⟨y + 1, 6, 30⟩

/-- Art. 107(4): the Commission amends the decision by 31 October of `y + 1`. -/
def decisionDeadline (y : Nat) : Date := ⟨y + 1, 10, 31⟩

/-- Arts. 106(2), 107(3), (4): the steps of the procedure are in order. -/
theorem procedure_in_order (y : Nat) :
    (exceptionInfoDeadline y).key < (financingPlanDeadline y).key ∧
      (financingPlanDeadline y).key < (decisionDeadline y).key := by
  simp only [exceptionInfoDeadline, financingPlanDeadline, decisionDeadline, Date.key]
  omega

/-- Helper for Art. 107(3): sum of a list. -/
def total : List Nat → Nat
  | [] => 0
  | x :: xs => x + total xs

/-- Art. 107(3): the reduction is split by Fund proportionately to each Fund's unused amounts
    (rounded down). -/
def reduceByFund (reduction : Nat) (unused : List Nat) : List Nat :=
  unused.map (fun u => reduction * u / total unused)

/-! ## Geographical coverage and resources (Arts. 108 to 111) -/

/-- Art. 108(2): category of a NUTS 2 region from its GDP per capita ratio (basis points of the
    EU-27 average, 2015-2017; reuses `ERDF.categoryOfRatio`). -/
def categoryOf (gdpBp : Nat) : ERDF.Category := ERDF.categoryOfRatio gdpBp

/-- Art. 108(3): Cohesion Fund eligibility, GNI per capita under 90 % (reuses `ERDF`). -/
def cohesionFundEligible (gniBp : Nat) : Bool := ERDF.cfEligibleRatio gniBp

/-- Art. 108(4): the list of regions and Member States is valid from 2021 to 2027. -/
def listValid (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ ⟨2027, 12, 31⟩)

/-- Art. 109(1): resources for ERDF, ESF+ and Cohesion Fund, EUR in 2018 prices. -/
def cohesionResources : Nat := 330234776621

/-- Art. 109(1): resources for the JTF, EUR in 2018 prices. -/
def jtfResources : Nat := 7500000000

/-- Art. 109(1) second subparagraph: the NGEU amount for the JTF, EUR in 2018 prices. -/
def jtfNgeu : Nat := 10000000000

/-- Art. 110(1): resources for the Investment for jobs and growth goal. -/
def igjTotal : Nat := 329684776621

/-- Art. 110(7): resources for the European territorial cooperation goal (Interreg). -/
def interregTotal : Nat := 8050000000

/-- Art. 110(2): ESF+ resources under the Investment for jobs and growth goal. -/
def esfPlusIgj : Nat := 87319331844

/-- Art. 110(3): Cohesion Fund support transferred to the CEF. -/
def cefTransfer : Nat := 10000000000

/-- Art. 110(5): ESF+ transnational cooperation. -/
def esfTransnational : Nat := 175000000

/-- Art. 110(1): the seven amounts (`ERDF.igjAmounts`) sum to the total. -/
theorem igj_sum : ERDF.igjAmounts.foldr (· + ·) 0 = igjTotal := ERDF.igj_sum

/-- Arts. 109(1), 110(1), (7): the two goals together equal the ERDF, ESF+ and Cohesion Fund
    resources plus the JTF. -/
theorem goals_sum : igjTotal + interregTotal = cohesionResources + jtfResources := by decide

/-- Art. 110(1), (7): 97,6 % and 2,4 % of the global resources, to the nearest per mille. -/
theorem goal_shares :
    (igjTotal * 1000 + (igjTotal + interregTotal) / 2) / (igjTotal + interregTotal) = 976 ∧
      (interregTotal * 1000 + (igjTotal + interregTotal) / 2) / (igjTotal + interregTotal) = 24 := by
  decide

/-! ## Co-financing rates (Art. 112) -/

/-- Art. 112(2): the base to which the co-financing rate applies. -/
inductive Basis where
  /-- Art. 112(2)(a): total contribution, public and private. -/
  | total
  /-- Art. 112(2)(b): public contribution. -/
  | publicContribution
  deriving DecidableEq, Repr

/-- Art. 112(2): the expenditure to which the rate applies. -/
def basisAmount (b : Basis) (totalExp publicExp : Nat) : Nat :=
  match b with
  | .total => totalExp
  | .publicContribution => publicExp

/-- Art. 112(3) first and second subparagraphs: the rate category of a region from its Art. 108(2)
    category, its 2014-2020 status and whether it is outermost. -/
def rateCategory (c : ERDF.Category) (outermost formerLessDeveloped formerTransitionOrBelow100 : Bool) :
    ERDF.RateCategory :=
  if outermost then .outermost else
    match c with
    | .lessDeveloped => .lessDeveloped
    | .transition => if formerLessDeveloped then .transitionFormerLess else .transition
    | .moreDeveloped =>
      if formerTransitionOrBelow100 then .moreDevelopedFormerTransition else .moreDeveloped

/-- Art. 112(3) second subparagraph: outermost regions have the less developed rate, 85 %. -/
theorem outermost_85 (c : ERDF.Category) (a b : Bool) :
    ERDF.baseCoFinancingBp (rateCategory c true a b) = 8500 := by
  simp [rateCategory, ERDF.baseCoFinancingBp]

/-- Art. 112(3) fifth subparagraph: JTF categories. -/
inductive JtfCategory where
  | lessDeveloped | transition | moreDeveloped
  deriving DecidableEq, Repr

/-- Art. 112(3) fifth subparagraph: JTF maximum rates 85 %, 70 %, 50 %. -/
def jtfMaxBp : JtfCategory → Nat
  | .lessDeveloped => 8500
  | .transition => 7000
  | .moreDeveloped => 5000

/-- Art. 112(3) to (6): the kinds of priority. -/
inductive Area where
  /-- Art. 112(3) first to third subparagraphs (regions and Cohesion Fund). -/
  | igj (c : ERDF.RateCategory)
  /-- Art. 112(3) fifth subparagraph. -/
  | jtf (c : JtfCategory)
  /-- Art. 112(4): Interreg, 80 % (the higher rates the Interreg Regulation sets for strand D
      and external cross-border programmes are not modelled). -/
  | interreg
  /-- Art. 112(6): technical assistance at the initiative of the Commission. -/
  | commissionTA
  deriving Repr

/-- Art. 112(3), (4), (6): the maximum rate before the CLLD increase. -/
def baseMaxBp : Area → Nat
  | .igj c => ERDF.baseCoFinancingBp c
  | .jtf c => jtfMaxBp c
  | .interreg => 8000
  | .commissionTA => 10000

/-- Art. 112(5): ten points more for priorities entirely delivered through CLLD. -/
def maxRateBp (a : Area) (clld : Bool) : Nat :=
  if clld then ERDF.plusTenPoints (baseMaxBp a) else baseMaxBp a

/-- Art. 112: no maximum rate exceeds 100 %. -/
theorem maxRate_le (a : Area) (clld : Bool) : maxRateBp a clld ≤ 10000 := by
  cases a with
  | igj c => cases c <;> cases clld <;> decide
  | jtf c => cases c <;> cases clld <;> decide
  | interreg => cases clld <;> decide
  | commissionTA => cases clld <;> decide

/-- Art. 112(5): the CLLD increase is exactly ten points for the rates of Art. 112(3), (4). -/
theorem clld_ten_points (a : Area) (h : baseMaxBp a ≤ 9000) :
    maxRateBp a true = baseMaxBp a + 1000 := by
  simp only [maxRateBp, ERDF.plusTenPoints, ite_true]
  omega

/-- Art. 112(3): within each pair, the former status gives the higher rate, and less developed
    regions have the highest rate. -/
theorem rate_order :
    ERDF.baseCoFinancingBp .transition < ERDF.baseCoFinancingBp .transitionFormerLess ∧
    ERDF.baseCoFinancingBp .moreDeveloped < ERDF.baseCoFinancingBp .moreDevelopedFormerTransition ∧
    ERDF.baseCoFinancingBp .transitionFormerLess < ERDF.baseCoFinancingBp .lessDeveloped ∧
    ERDF.baseCoFinancingBp .moreDevelopedFormerTransition < ERDF.baseCoFinancingBp .transition := by
  decide

/-- Art. 112(3): a poorer region never has a lower maximum rate (category rank). -/
theorem category_monotone (a b : Bool) :
    ERDF.baseCoFinancingBp (rateCategory .moreDeveloped false false b) ≤
      ERDF.baseCoFinancingBp (rateCategory .transition false a false) ∧
    ERDF.baseCoFinancingBp (rateCategory .transition false a false) ≤
      ERDF.baseCoFinancingBp (rateCategory .lessDeveloped false false false) := by
  cases a <;> cases b <;> decide

/-- Art. 112(7) first subparagraph: rate of a priority for the integration of third-country
    nationals: up to 100 % until the accounting year ending 30 June 2024, then the programme
    rate. -/
def tcnRateBp (accountingYearEnd programmeRateBp : Nat) : Nat :=
  if accountingYearEnd ≤ 2024 then 10000 else programmeRateBp

/-- Art. 112(7) second subparagraph: such priorities total at most 5 % of the initial ERDF and
    ESF+ allocation. -/
def tcnCapOk (programmed initialErdfEsf : Nat) : Bool := 100 * programmed ≤ 5 * initialErdfEsf

/-- Art. 112(7) fourth subparagraph: at least 30 % to operations of local authorities or civil
    society organisations. -/
def tcnLocalShareOk (localAmount allocation : Nat) : Bool := 10 * localAmount ≥ 3 * allocation

/-- Art. 112(7) fourth subparagraph: reimbursement reduced proportionately when the 30 % is
    missed (see Assumptions). -/
def tcnReimbursement (reimbursement localAmount allocation : Nat) : Nat :=
  if tcnLocalShareOk localAmount allocation then reimbursement
  else reimbursement * (10 * localAmount) / (3 * allocation)

/-- Art. 112(7): the reduction never increases the reimbursement. -/
theorem tcnReimbursement_le (r l a : Nat) : tcnReimbursement r l a ≤ r := by
  unfold tcnReimbursement tcnLocalShareOk
  split
  · exact Nat.le_refl _
  · rename_i h
    have h' : 10 * l < 3 * a := by simp at h; omega
    exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm (3 * a) r]; exact Nat.mul_le_mul_left _ (Nat.le_of_lt h'))

/-! ## Delegation, review, phased operations (Arts. 114, 116, 118, 118a) -/

/-- Art. 114(6): objection period of 2 months, extended by 2 (reuses `ERDF.objectionEnd`). -/
def delegatedObjectionEnd (notified : Date) (extended : Bool) : Nat :=
  ERDF.objectionEnd notified extended

/-- Art. 116: review by the Parliament and the Council by 31 December 2027. -/
def reviewDeadline : Date := ⟨2027, 12, 31⟩

/-- Art. 118(1): an operation selected under Regulation 1303/2013 whose second phase is to be
    selected. -/
structure PhasedOperation where
  /-- Art. 118(1)(a): two phases with separate audit trails. -/
  twoPhases : Bool
  /-- Art. 118(1)(b): total cost (EUR). -/
  totalCost : Nat
  /-- Art. 118(1)(c): no double declaration. -/
  noDoubleDeclaration : Bool
  /-- Art. 118(1)(d): second phase compliant and eligible. -/
  secondPhaseEligible : Bool
  /-- Art. 118(1)(e): commitment to complete in the programming period. -/
  commitToComplete : Bool
  deriving Repr

/-- Art. 118(1): the second phase may be selected if all conditions are met (cost over EUR 5
    million). -/
def PhasedOperation.selectable (o : PhasedOperation) : Bool :=
  o.twoPhases && decide (5000000 < o.totalCost) && o.noDoubleDeclaration &&
    o.secondPhaseEligible && o.commitToComplete

/-- Art. 118a(1): an operation selected and started under Regulation 1303/2013. -/
structure EarlyOperation where
  /-- Total cost (EUR). -/
  totalCost : Nat
  /-- Date of selection and start (the later of the two). -/
  started : Date
  /-- Art. 118a(1)(a): two phases with separate audit trails. -/
  twoPhases : Bool
  /-- Art. 118a(1)(b): within a programmed specific objective and Annex I intervention type. -/
  programmed : Bool
  /-- Art. 118a(1)(c): no double declaration. -/
  noDoubleDeclaration : Bool
  /-- Art. 118a(1)(d): commitment to complete in the programming period. -/
  commitToComplete : Bool
  /-- Art. 118a(2): migration operation under Art. 98(4) of Regulation 1303/2013. -/
  migration98_4 : Bool
  deriving Repr

/-- Art. 118a(1) first subparagraph and (2): deemed eligible if over EUR 1 million and selected
    and started before 29 June 2022. -/
def EarlyOperation.deemedEligible (o : EarlyOperation) : Bool :=
  decide (1000000 < o.totalCost) && decide (o.started < ⟨2022, 6, 29⟩) && !o.migration98_4

/-- Art. 118a(1) second subparagraph: direct support without a new selection. -/
def EarlyOperation.directSupport (o : EarlyOperation) : Bool :=
  o.deemedEligible && o.twoPhases && o.programmed && o.noDoubleDeclaration && o.commitToComplete

/-- Arts. 118, 118a: a EUR 3 million operation started in 2021 qualifies under Art. 118a but its
    cost is too low for Art. 118 (non-vacuity witness). -/
theorem early_operation_witness :
    (EarlyOperation.mk 3000000 ⟨2021, 9, 1⟩ true true true true false).directSupport = true ∧
      (PhasedOperation.mk true 3000000 true true true).selectable = false := by decide

end EuLaw.Regional.CPR2021
