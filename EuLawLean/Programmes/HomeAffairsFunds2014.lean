import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Competition.MergerProcedure
import EuLawLean.Regional.CPR2014

/-!
# Home affairs funds 2014-2020, general provisions: Regulation (EU) No 514/2014

Regulation (EU) No 514/2014 of the European Parliament and of the Council of 16 April 2014 laying
down general provisions on the Asylum, Migration and Integration Fund and on the instrument for
financial support for police cooperation, preventing and combating crime, and crisis management,
OJ L 150, 20.5.2014, p. 112, ELI <http://data.europa.eu/eli/reg/2014/514/oj>.

Version used: the consolidated text `02014R0514-20220412` retrieved from CELLAR. It includes the
two amending acts recorded by CELLAR, both earlier than that version:

* Regulation (EU) 2020/1543 (OJ L 356, 26.10.2020, p. 3), which replaced Art. 50(1) (one sixth
  of the 2014 commitment added to each 2015-2020 commitment; commitment in 2019 and 2020 of the
  additional allocations of 2018 and 2019);
* Regulation (EU) 2022/585 (OJ L 112, 11.4.2022, p. 1), which replaced Art. 17(3) (eligibility
  until 30 June 2024), Art. 40(1) and (2) (closure documents by 31 December 2024; last accounts
  from 16 October 2023 to 30 June 2024), Art. 50(4), Art. 54(1) (annual reports until 2023, final
  report by 31 December 2024) and Art. 57(1)(b) and (2)(b) (ex-post evaluations by 31 December
  2024 and 30 June 2025).

Only the consolidated wording is modelled; the wording before those amendments was not read in
this run and is not modelled. No judgment of the Court of Justice is linked to the act by CELLAR;
none is cited. Pending proposals were not checked against their text; none is modelled.

The Specific Regulations (Art. 2(a)) are Regulations (EU) No 516/2014 (AMIF) and No 513/2014 (ISF
police), and any other regulation that provides for the application of this Regulation. No module
of this repository models the ISF borders and visa instrument (Regulation (EU) No 515/2014), so
none is reused. The ordering helper `later`, the decommitment arithmetic `decommitted` and the
force majeure count `exceptionRequests` are reused from the 2014-2020 CPR module
(`Regional/CPR2014.lean`); working days come from `Competition/MergerProcedure.lean`.

Amounts are in euro cents; rates are in basis points (`10000` is 100 %).

## Correction to the brief

* Programming: Art. 14 gives three deadlines, not one. The Member State submits within three
  months of the end of the policy dialogue (Art. 14(3)). The Commission makes observations within
  three months of submission (Art. 14(6)) and approves within six months of formal submission
  (Art. 14(7)).
* Pre-financing (Art. 35): 4 % initial; 3 % annual paid before 1 February 2015; 5 % in each year
  from 2016 to 2022. The brief's "4 %" for the later annual instalments does not match.
* Ceiling (Art. 34): initial pre-financing plus annual balances may not exceed 95 % of the Union
  contribution, not 90 %. The 90 % figure is the raised co-financing rate of Art. 16(4) and (5).
* Clearance: the 15 February (or 1 March) and 31 May dates match (Arts. 44(1) and 45(1)).
* Decommitment (Art. 50(1)): the test is applied on 15 February (or 1 March) of the year after
  the second year following the commitment (year N+3). It is not applied at the end of year N+2.
* Eligibility ends on 30 June 2024 (Art. 17(3)), not 31 December 2022. The closure documents and
  the final implementation report are due on 31 December 2024 (Arts. 40(1) and 54(1)), not
  31 December 2023.

## Checked figures and rules

* Art. 2(a): the Specific Regulations.
* Art. 3(1): support through national programmes, Union actions and emergency assistance.
* Art. 7(2) and (4): emergency assistance up to 100 % of eligible expenditure; expenditure from
  1 January 2014, even before the application.
* Art. 8(2): the seven categories of applicants for directly implemented actions in or in relation
  to third countries, with their conditions.
* Art. 10 and Art. 14(2): programming period 1 January 2014 to 31 December 2020; the ten
  elements of a national programme.
* Art. 14(3), (6), (7): three months to submit, three months for observations, six months for
  approval.
* Art. 15(1): mid-term review in 2018.
* Art. 16(3) to (6): Union contribution at most 75 %, 90 % for specific actions or exceptional
  circumstances, 100 % for technical assistance at the initiative of the Member States.
* Art. 17(3) and (4): incurred and paid between 1 January 2014 and 30 June 2024; payments in 2014
  before the designation of the Responsible Authority.
* Art. 18(1), (3), (6) to (8): forms of support; procurement-only projects; indirect costs up to
  25 % of direct costs or 15 % of direct staff costs; hourly rate on 1 720 hours; draft budget for
  Union contributions up to EUR 100 000.
* Art. 19: ineligible costs (interest, undeveloped land, built land above 10 %, recoverable VAT).
* Art. 31(2): at least 12 working days notice of Commission on-the-spot audits, except urgency.
* Art. 32(1) and (4): annual commitments 2014-2020; later instalments before 1 May.
* Art. 33(1): payments posted to the earliest open commitment.
* Art. 34: 95 % ceiling on initial pre-financing plus annual balances.
* Art. 35(1) to (3): 4 %, 3 %, 5 % per year 2016-2022; four months; 60 days for programmes
  approved from 2015.
* Art. 36(3): reimbursement of pre-financing if no payment request within 36 months.
* Art. 38: financial year from 16 October N-1 to 15 October N.
* Art. 39(3): annual balance within six months.
* Art. 40(1), (2), (4): closure documents by 31 December 2024; last accounts from 16 October 2023
  to 30 June 2024; final balance three months after clearance or one month after acceptance of the
  final report, whichever is later; residual decommitment within six months.
* Art. 41(1): interruption of at most six months, plus three with the Member State's agreement.
* Art. 42: grounds and conditions of suspension.
* Art. 44(1): annual accounts by 15 February, extendable to 1 March; for the last accounts,
  31 December 2024 under Art. 40(1)(a).
* Art. 45(1): clearance decision by 31 May.
* Art. 46: corrections by the Member State, reallocation except for irregularities found by the
  Court of Auditors or the Commission (including OLAF), refund after closure.
* Art. 47(2) and (5): conditions for a financial correction by the Commission; 36-month limit.
* Art. 49: due date on the last day of the second month after the recovery order; late interest
  at the ECB main refinancing rate plus 1,5 points.
* Art. 50(1) to (5): N+3 decommitment, the 2014 (or 2015) commitment exempt and spread in sixths
  (or fifths), the 2018 and 2019 additional allocations committed in 2019 and 2020, the last two
  years at closure, automatic decommitment six months after 30 June 2024.
* Art. 51(1) to (3): exceptions (legal proceedings, force majeure), information by 31 January.
* Art. 52(2) to (5): information on 31 January, two months for the Member State, decommitment
  within nine months, reduction of the contribution.
* Art. 54(1), (5) to (7): annual reports by 31 March 2016 to 2023 (the 2016 report covers 2014 and
  2015), final report by 31 December 2024; 15 working days for inadmissibility, two months for
  observations, three months for the reply.
* Art. 57(1) and (2): evaluation deadlines 31 December 2017, 31 December 2024, 30 June 2018 and
  30 June 2025.
* Art. 58(2), (5): delegation of seven years from 21 May 2014, tacit extension of three years,
  report nine months and opposition three months before the end, two months (plus two) to object.
* Art. 59(3): the five implementing powers that survive a no-opinion.
* Art. 60: review by 30 June 2020.
* Art. 61: entry into force on 21 May 2014, the day after publication; application from
  1 January 2014.

## Assumptions

1. Art. 17(3) and (4): payment by a Responsible Authority not yet designated is eligible only
   under the derogation of Art. 17(4), that is in 2014 with essentially the same systems.
2. Art. 19(c): only the part of the price of built land above 10 % of the project's total
   eligible expenditure is ineligible; the total eligible expenditure is an input.
3. Art. 35(3): for programmes approved in 2015 or later, the 60-day limit replaces the four-month
   limit of Art. 35(1) for the initial pre-financing.
4. Art. 50(1): the share of the 2014 (or 2015) commitment is rounded down to the cent; the
   amount covered by pre-financing and payment requests and attributed to a commitment is an
   input (Art. 33(1) posting is given separately as `postPayment`).
5. Art. 50(4): "the last 2 years of the period" are the commitment years 2019 and 2020, the last
   two years of the commitment period of Art. 32(1).
6. Art. 50(5): "within six months after" 30 June 2024 ends on 30 December 2024, by the rule for
   periods in months of Art. 3(2)(c) of Regulation 1182/71 (`Date.addMonths`). This is one day
   before the closure deadline of Art. 40(1). The alternative reading (July to December 2024,
   ending 31 December 2024) is given as `closureDecommitmentAlt`; the readings differ
   (`readings_differ`).
7. Art. 31(2) and Art. 54(5): working days are counted with `addWorkingDays` on a list of public
   holidays given as input.
8. Qualitative conditions (serious deficiency, substantiated risk, force majeure, duly justified
   case) are Boolean inputs.
-/

namespace EuLaw.Programmes.HomeAffairsFunds2014

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Helper on months -/

/-- Helper for Arts. 14, 41 and 52: adding more months gives a later `key`. -/
theorem addMonths_key_lt (d : Date) {m n : Nat} (h : m < n) :
    (d.addMonths m).key < (d.addMonths n).key := by
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
  simp only [Date.addMonths, Date.key]
  omega

/-- Helper for Arts. 14, 41 and 52: adding more months to a valid date gives a later date. -/
theorem addMonths_lt (d : Date) (hd : d.Valid) {m n : Nat} (h : m < n) :
    d.addMonths m < d.addMonths n :=
  Date.toDays_lt_of_key_lt (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
    (addMonths_key_lt d h)

/-! ## Dates of the act (Arts. 58, 60, 61) -/

/-- Art. 61: publication in OJ L 150 of 20 May 2014. -/
def published : Date := ⟨2014, 5, 20⟩

/-- Art. 61, first paragraph: entry into force on the day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 61, second paragraph: application from 1 January 2014. -/
def applicationDate : Date := ⟨2014, 1, 1⟩

/-- Art. 61: the Regulation entered into force on 21 May 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 5, 21⟩ := by decide

/-- Art. 61: the Regulation applies retroactively, before its entry into force. -/
theorem retroactive : applicationDate < entryIntoForce := by decide

/-- Art. 58(2): the delegation runs for seven years from 21 May 2014. -/
def delegationStart : Date := ⟨2014, 5, 21⟩

/-- Art. 58(2) with Art. 61: the delegation starts on the day of entry into force. -/
theorem delegationStart_eq_entryIntoForce : delegationStart = entryIntoForce := by decide

/-- Art. 58(2): end of the seven-year period. -/
def delegationEnd : Date := delegationStart.addMonths 84

/-- Art. 58(2): end of the tacit extension of three years. -/
def delegationExtendedEnd : Date := delegationEnd.addMonths 36

/-- Art. 58(2): the Commission reports not later than nine months before the end of the period. -/
def delegationReportDeadline : Date := ⟨2020, 8, 21⟩

/-- Art. 58(2): Parliament or Council oppose the extension not later than three months before
    the end of the period. -/
def delegationOppositionDeadline : Date := ⟨2021, 2, 21⟩

/-- Art. 58(2): the two "before the end" deadlines are nine and three months before
    21 May 2021. -/
theorem delegation_deadlines :
    delegationEnd = ⟨2021, 5, 21⟩ ∧ delegationExtendedEnd = ⟨2024, 5, 21⟩ ∧
    delegationReportDeadline.addMonths 9 = delegationEnd ∧
    delegationOppositionDeadline.addMonths 3 = delegationEnd := by decide

/-- Art. 58(5): the objection period is two months, extended by two months at the initiative of
    Parliament or Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 60: review by 30 June 2020. -/
def reviewDeadline : Date := ⟨2020, 6, 30⟩

/-! ## Scope and kinds of support (Arts. 2, 3) -/

/-- Art. 2(a): the Specific Regulations. -/
inductive SpecificRegulation where
  /-- Regulation (EU) No 516/2014, Asylum, Migration and Integration Fund. -/
  | amif516
  /-- Regulation (EU) No 513/2014, ISF police cooperation instrument. -/
  | isfPolice513
  /-- Any other regulation which provides for the application of Regulation 514/2014. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1), Art. 9 and Art. 20: the channels of support. -/
inductive SupportChannel where
  /-- Art. 3(1) and Chapter IV: national programmes (shared management). -/
  | nationalProgramme
  /-- Art. 2(d), Art. 6: Union actions. -/
  | unionAction
  /-- Art. 2(f), Art. 7: emergency assistance. -/
  | emergencyAssistance
  /-- Art. 9: technical assistance at the initiative of the Commission. -/
  | technicalAssistanceCommission
  deriving DecidableEq, Repr

/-- Art. 6(4) and Art. 22: national programmes are under shared management with the Member
    States; the other channels are implemented directly or indirectly, never by Member States. -/
def sharedManagement : SupportChannel → Bool
  | .nationalProgramme => true
  | _ => false

/-! ## Emergency assistance and third countries (Arts. 7, 8) -/

/-- Art. 7(4): emergency assistance may support expenditure from 1 January 2014. -/
def emergencyEligibleFrom : Date := ⟨2014, 1, 1⟩

/-- Art. 7(4): expenditure for emergency assistance may predate the application, but not
    1 January 2014. -/
def emergencyExpenditureInTime (incurred : Date) : Bool := decide (emergencyEligibleFrom ≤ incurred)

/-- Art. 8(2): categories of applicants for directly implemented actions in or in relation to
    third countries. -/
inductive Applicant where
  /-- Art. 8(2)(a). -/
  | memberState
  /-- Art. 8(2)(b). -/
  | thirdCountry
  /-- Art. 8(2)(c). -/
  | jointBody
  /-- Art. 8(2)(d). -/
  | internationalOrganisation
  /-- Art. 8(2)(e): ICRC and IFRC. -/
  | redCross
  /-- Art. 8(2)(f). -/
  | ngo
  /-- Art. 8(2)(g). -/
  | unionAgency
  deriving DecidableEq, Repr

/-- Art. 8(2): facts relevant to the conditions of the categories. -/
structure ApplicantFacts where
  /-- Art. 8(2)(b): a duly justified case where a grant is necessary. -/
  dulyJustified : Bool
  /-- Art. 8(2)(d): the organisation contributes to the objectives of the Specific Regulations. -/
  contributesToObjectives : Bool
  /-- Art. 8(2)(f): established and registered in the Union or a Schengen associated country. -/
  establishedInUnionOrSchengen : Bool
  /-- Art. 8(2)(g): the grant is for emergency assistance. -/
  forEmergencyAssistance : Bool
  deriving DecidableEq, Repr

/-- Art. 8(2): whether the applicant may submit a grant application. -/
def mayApply : Applicant → ApplicantFacts → Bool
  | .memberState, _ => true
  | .thirdCountry, f => f.dulyJustified
  | .jointBody, _ => true
  | .internationalOrganisation, f => f.contributesToObjectives
  | .redCross, _ => true
  | .ngo, f => f.establishedInUnionOrSchengen
  | .unionAgency, f => f.forEmergencyAssistance

/-! ## Programming (Arts. 10, 13, 14, 15) -/

/-- Art. 10 and Art. 14(2): first day of the multiannual programming period 2014-20 covered by a
    national programme. -/
def programmeStart : Date := ⟨2014, 1, 1⟩

/-- Art. 14(2): last day of the period covered by a national programme. -/
def programmeEnd : Date := ⟨2020, 12, 31⟩

/-- Art. 14(2)(a) to (j): the elements of a proposed national programme. -/
inductive ProgrammeElement where
  /-- (a) baseline situation. -/
  | baseline
  /-- (b) analysis of requirements and national objectives. -/
  | requirements
  /-- (c) strategy, targets, indicative time-table, examples of actions. -/
  | strategy
  /-- (d) coverage of the objectives of the Specific Regulations. -/
  | objectivesCoverage
  /-- (e) coordination mechanisms. -/
  | coordination
  /-- (f) monitoring and evaluation framework and indicators. -/
  | monitoring
  /-- (g) implementing provisions and management and control system. -/
  | implementingProvisions
  /-- (h) partnership approach. -/
  | partnership
  /-- (i) draft financing plan by financial year, with technical assistance. -/
  | financingPlan
  /-- (j) publicity. -/
  | publicity
  deriving DecidableEq, Repr

/-- Art. 14(2): the ten required elements. -/
def requiredElements : List ProgrammeElement :=
  [.baseline, .requirements, .strategy, .objectivesCoverage, .coordination, .monitoring,
   .implementingProvisions, .partnership, .financingPlan, .publicity]

/-- Art. 14(2): a proposed programme is complete if it has every element. -/
def programmeComplete (has : List ProgrammeElement) : Bool :=
  requiredElements.all (fun e => has.contains e)

/-- Art. 14(2): there are ten elements. -/
theorem requiredElements_length : requiredElements.length = 10 := rfl

/-- Art. 14(3): submission not later than three months after the end of the policy dialogue
    of Art. 13. -/
def submissionDeadline (dialogueConcluded : Date) : Date := dialogueConcluded.addMonths 3

/-- Art. 14(6): Commission observations within three months of submission. -/
def observationsDeadline (submitted : Date) : Date := submitted.addMonths 3

/-- Art. 14(7): approval not later than six months after formal submission. -/
def approvalDeadline (submitted : Date) : Date := submitted.addMonths 6

/-- Art. 14(6) and (7): observations are due before the approval deadline. -/
theorem observations_before_approval (s : Date) (hs : s.Valid) :
    observationsDeadline s < approvalDeadline s :=
  addMonths_lt s hs (by decide)

/-- Art. 14(7): approval also needs the Commission's observations to have been adequately taken
    into account. -/
def approvalInTime (submitted approved : Date) (observationsTakenIntoAccount : Bool) : Bool :=
  observationsTakenIntoAccount && decide (approved ≤ approvalDeadline submitted)

/-- Art. 15(1): year of the mid-term review. -/
def midTermReviewYear : Nat := 2018

/-! ## Co-financing (Arts. 7(2), 16) -/

/-- Arts. 7(2) and 16(3) to (6): the cases that fix the maximum Union contribution. -/
inductive RateCase where
  /-- Art. 16(3): general rule. -/
  | standard
  /-- Art. 16(4): specific actions or strategic priorities of the Specific Regulations. -/
  | specificAction
  /-- Art. 16(5): exceptional duly justified circumstances. -/
  | exceptional
  /-- Art. 16(6): technical assistance at the initiative of the Member States. -/
  | technicalAssistance
  /-- Art. 7(2): emergency assistance. -/
  | emergency
  deriving DecidableEq, Repr

/-- Arts. 7(2) and 16(3) to (6): maximum Union contribution in basis points. -/
def maxUnionRateBp : RateCase → Nat
  | .standard => 7500
  | .specificAction => 9000
  | .exceptional => 9000
  | .technicalAssistance => 10000
  | .emergency => 10000

/-- Art. 16: whether the Union contribution stays within the maximum share of the total eligible
    expenditure. -/
def withinRate (c : RateCase) (union total : Nat) : Bool :=
  decide (union * 10000 ≤ maxUnionRateBp c * total)

/-- Art. 16: every maximum lies between 75 % and 100 %. -/
theorem maxUnionRateBp_bounds (c : RateCase) :
    7500 ≤ maxUnionRateBp c ∧ maxUnionRateBp c ≤ 10000 := by
  cases c <;> decide

/-- Art. 16(3): the general 75 % rule is the strictest, so any contribution within it is within
    every other maximum. -/
theorem standard_strictest (c : RateCase) (u t : Nat) (h : withinRate .standard u t = true) :
    withinRate c u t = true := by
  have h1 : u * 10000 ≤ 7500 * t := of_decide_eq_true h
  cases c
  all_goals
    apply decide_eq_true
    (try simp only [maxUnionRateBp])
    omega

/-! ## Eligibility (Arts. 17 to 19) -/

/-- Art. 17(3): first day of the eligibility window. -/
def eligibilityStart : Date := ⟨2014, 1, 1⟩

/-- Art. 17(3), as amended by Regulation 2022/585: last day of the eligibility window. -/
def eligibilityEnd : Date := ⟨2024, 6, 30⟩

/-- Art. 17(3): whether a date lies in the eligibility window. -/
def inWindow (d : Date) : Bool := decide (eligibilityStart ≤ d) && decide (d ≤ eligibilityEnd)

/-- Art. 17(3) and (4): timing facts on an item of expenditure. -/
structure Expenditure where
  /-- Art. 17(3): date incurred by the beneficiary. -/
  incurred : Date
  /-- Art. 17(3): date fully disbursed by the Responsible Authority. -/
  paid : Date
  /-- Art. 17(4): paid before the formal designation of the Responsible Authority. -/
  paidBeforeDesignation : Bool
  /-- Art. 17(4): the systems before designation are essentially the same as after. -/
  systemsEssentiallySame : Bool
  deriving DecidableEq, Repr

/-- Art. 17(3) and (4): whether the expenditure is eligible as to time (Assumption 1). -/
def eligibleInTime (e : Expenditure) : Bool :=
  inWindow e.incurred && inWindow e.paid &&
    (!e.paidBeforeDesignation || (e.paid.year == 2014 && e.systemsEssentiallySame))

/-- Art. 17(3): nothing paid after 30 June 2024 is eligible. -/
theorem not_eligible_after_end (e : Expenditure) (h : eligibilityEnd < e.paid) :
    eligibleInTime e = false := by
  have h1 : eligibilityEnd.toDays < e.paid.toDays := h
  have h2 : ¬ (e.paid ≤ eligibilityEnd) := by
    intro h3
    have h4 : e.paid.toDays ≤ eligibilityEnd.toDays := h3
    omega
  simp [eligibleInTime, inWindow, h2]

/-- Art. 17(3) compared with the 2014-2020 CPR (Regulation 1303/2013, Art. 65(2)): the home
    affairs funds keep eligible expenditure six months longer. -/
theorem eligibility_later_than_cpr2014 :
    EuLaw.Regional.CPR2014.eligibilityEnd < eligibilityEnd := by decide

/-- Art. 18(1): forms of reimbursement. -/
inductive CostForm where
  /-- Art. 18(1)(a): costs actually incurred and paid. -/
  | actualCosts
  /-- Art. 18(1)(b): standard scales of unit costs. -/
  | unitCosts
  /-- Art. 18(1)(c): lump sums. -/
  | lumpSum
  /-- Art. 18(1)(d): flat-rate financing. -/
  | flatRate
  deriving DecidableEq, Repr

/-- Art. 18(3): a project implemented exclusively through public procurement may use only
    actual costs. -/
def allowedForms (procurementOnly : Bool) : List CostForm :=
  if procurementOnly then [.actualCosts] else [.actualCosts, .unitCosts, .lumpSum, .flatRate]

/-- Art. 18(6): methods for a flat rate of indirect costs. -/
inductive IndirectMethod where
  /-- Art. 18(6)(a): up to 25 % of eligible direct costs, with a calculation method. -/
  | upTo25OfDirect
  /-- Art. 18(6)(b): up to 15 % of eligible direct staff costs, no calculation needed. -/
  | upTo15OfStaff
  /-- Art. 18(6)(c): existing rates of Union policies (no fixed cap). -/
  | unionPolicyRate
  deriving DecidableEq, Repr

/-- Art. 18(6): maximum flat-rate indirect costs, `none` where the Regulation fixes no figure. -/
def indirectCap : IndirectMethod → (direct staff : Nat) → Option Nat
  | .upTo25OfDirect, d, _ => some (d * 25 / 100)
  | .upTo15OfStaff, _, s => some (s * 15 / 100)
  | .unionPolicyRate, _, _ => none

/-- Art. 18(7): hourly staff rate, latest annual gross employment costs divided by 1 720. -/
def hourlyRate (annualGross : Nat) : Nat := annualGross / 1720

/-- Art. 18(8): simplified costs on a draft budget only for Union contributions up to
    EUR 100 000. -/
def draftBudgetAllowed (unionContribution : Nat) : Bool := decide (unionContribution ≤ 10000000)

/-- Art. 19: categories of cost relevant to the exclusions. -/
inductive Cost where
  /-- Art. 19(a): interest on debt. -/
  | interest
  /-- Art. 19(b): land not built upon. -/
  | undevelopedLand
  /-- Art. 19(c): land built upon, necessary for the project. -/
  | builtLand
  /-- Art. 19(d): VAT, recoverable or not under national VAT law. -/
  | vat (recoverable : Bool)
  /-- Any other cost, eligible under Arts. 17 and 18. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 19: the eligible part of a cost, given the project's total eligible expenditure
    (Assumption 2). -/
def eligibleAmount (c : Cost) (amount totalEligible : Nat) : Nat :=
  match c with
  | .interest => 0
  | .undevelopedLand => 0
  | .builtLand => min amount (totalEligible / 10)
  | .vat recoverable => if recoverable then 0 else amount
  | .other => amount

/-- Art. 19: the eligible part never exceeds the cost. -/
theorem eligibleAmount_le (c : Cost) (a t : Nat) : eligibleAmount c a t ≤ a := by
  cases c with
  | vat r => cases r <;> simp [eligibleAmount]
  | _ => simp [eligibleAmount] <;> omega

/-! ## Controls (Art. 31) -/

/-- Art. 31(2): on-the-spot audits need at least 12 working days notice, except in urgent
    cases (Assumption 7). -/
def auditNoticeOk (hol : List Date) (notice audit : Date) (urgent : Bool) : Bool :=
  urgent || decide (EuLaw.Competition.MergerProcedure.addWorkingDays hol notice.toDays 12 ≤
    audit.toDays)

/-! ## Commitments and payments (Arts. 32 to 36) -/

/-- Art. 32(1): the years of the annual commitment instalments. -/
def commitmentYears : List Nat := [2014, 2015, 2016, 2017, 2018, 2019, 2020]

/-- Art. 32(4): later instalments are committed before 1 May of each year. -/
def commitmentInTime (year : Nat) (committed : Date) : Bool := decide (committed < ⟨year, 5, 1⟩)

/-- Art. 33(1): a payment is posted to the earliest open commitment; the result is what remains
    open on each commitment. -/
def postPayment : List Nat → Nat → List Nat
  | [], _ => []
  | c :: cs, p => if p ≤ c then (c - p) :: cs else 0 :: postPayment cs (p - c)

/-- Art. 33(1): posting a payment that fits within the open commitments reduces them by exactly
    the payment. -/
theorem postPayment_sum (cs : List Nat) (p : Nat) (h : p ≤ cs.sum) :
    (postPayment cs p).sum = cs.sum - p := by
  induction cs generalizing p with
  | nil => simp [postPayment]
  | cons c cs ih =>
    simp only [postPayment]
    split
    · simp only [List.sum_cons] at h ⊢
      omega
    · simp only [List.sum_cons] at h ⊢
      rw [ih (p - c) (by omega)]
      omega

/-- Art. 34(1): ceiling of initial pre-financing plus annual balances, in basis points. -/
def ceilingBp : Nat := 9500

/-- Art. 34(1): the ceiling in cents for a given Union contribution. -/
def ceiling (contribution : Nat) : Nat := contribution * ceilingBp / 10000

/-- Art. 34: the part of a requested annual balance that can be paid under the ceiling;
    Art. 34(2) lets Member States keep sending requests once it is reached. -/
def payableBalance (contribution initialPf paidBalances requested : Nat) : Nat :=
  min requested (ceiling contribution - (initialPf + paidBalances))

/-- Art. 34(1): paying the payable balance never breaks the ceiling. -/
theorem payableBalance_within (c i p r : Nat) (h : i + p ≤ ceiling c) :
    i + p + payableBalance c i p r ≤ ceiling c := by
  simp only [payableBalance]
  omega

/-- Art. 35(1): initial pre-financing, 4 % of the Union contribution. -/
def initialPrefinancingBp : Nat := 400

/-- Art. 35(2): annual pre-financing rate: 3 % in 2015, 5 % in each year from 2016 to 2022. -/
def annualPrefinancingBp (year : Nat) : Nat :=
  if year = 2015 then 300 else if 2016 ≤ year ∧ year ≤ 2022 then 500 else 0

/-- Art. 35(1): initial pre-financing amount. -/
def initialPrefinancing (contribution : Nat) : Nat := contribution * initialPrefinancingBp / 10000

/-- Art. 35(2): annual pre-financing amount for a year. -/
def annualPrefinancing (contribution year : Nat) : Nat :=
  contribution * annualPrefinancingBp year / 10000

/-- Art. 35(2): the years with annual pre-financing. -/
def prefinancingYears : List Nat := [2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022]

/-- Art. 35(1) and (2): pre-financing paid over the period adds up to 42 % of the contribution
    (annual pre-financing is cleared each year under Art. 36(2), so this is not a stock). -/
theorem total_prefinancing_rate :
    initialPrefinancingBp + (prefinancingYears.map annualPrefinancingBp).sum = 4200 := by decide

/-- Art. 35(2): no annual pre-financing outside 2015-2022. -/
theorem annualPrefinancing_zero_outside (y : Nat) (h : y < 2015 ∨ 2022 < y) :
    annualPrefinancingBp y = 0 := by
  unfold annualPrefinancingBp
  split
  · omega
  · split
    · omega
    · rfl

/-- Art. 35(2): the 2015 annual pre-financing is paid before 1 February 2015. -/
def annualPrefinancing2015Before : Date := ⟨2015, 2, 1⟩

/-- Art. 35(1) and (3): latest payment of the initial pre-financing: four months after approval,
    60 days for programmes approved in 2015 or later (Assumption 3). -/
def initialPrefinancingDue (approval : Date) : Date :=
  if 2015 ≤ approval.year then approval.addDays 60 else approval.addMonths 4

/-- Art. 36(3): the whole pre-financing is reimbursed if no payment request under Art. 44 is sent
    within 36 months of the first instalment of the initial pre-financing. `none` means that no
    request was ever sent; the result is meant to be read after the 36 months have run. -/
def prefinancingReimbursable (firstInstalment : Date) (firstRequest : Option Date) : Bool :=
  match firstRequest with
  | none => true
  | some r => decide (firstInstalment.addMonths 36 < r)

/-! ## Financial year, accounts and clearance (Arts. 38, 39, 44, 45) -/

/-- Art. 38: the financial year `N` to which a date belongs (16 October N-1 to 15 October N). -/
def financialYearOf (d : Date) : Nat :=
  if d.month > 10 ∨ (d.month = 10 ∧ d.day ≥ 16) then d.year + 1 else d.year

/-- Art. 38: first day of financial year `N`. -/
def fyStart (n : Nat) : Date := ⟨n - 1, 10, 16⟩

/-- Art. 38: last day of financial year `N`. -/
def fyEnd (n : Nat) : Date := ⟨n, 10, 15⟩

/-- Art. 38: the first day of financial year `N` belongs to `N`. -/
theorem financialYearOf_start (n : Nat) (h : 1 ≤ n) : financialYearOf (fyStart n) = n := by
  show (if (10 : Nat) > 10 ∨ ((10 : Nat) = 10 ∧ (16 : Nat) ≥ 16) then n - 1 + 1 else n - 1) = n
  split
  · omega
  · rename_i hc
    exact (hc (by decide)).elim

/-- Art. 38: the last day of financial year `N` belongs to `N`. -/
theorem financialYearOf_end (n : Nat) : financialYearOf (fyEnd n) = n := by
  show (if (10 : Nat) > 10 ∨ ((10 : Nat) = 10 ∧ (15 : Nat) ≥ 16) then n + 1 else n) = n
  split
  · rename_i hc
    exact absurd hc (by decide)
  · rfl

/-- Art. 40(1), as amended by Regulation 2022/585: closure documents, including the information
    for the last annual accounts, by 31 December 2024. -/
def closureDocsDeadline : Date := ⟨2024, 12, 31⟩

/-- Art. 44(1): annual accounts by 15 February of the next year, exceptionally 1 March; for the
    last financial year (2024), Art. 40(1)(a) sets 31 December 2024 instead, with no extension. -/
def accountsDeadline (n : Nat) (extended : Bool) : Date :=
  if n = 2024 then closureDocsDeadline
  else if extended then ⟨n + 1, 3, 1⟩ else ⟨n + 1, 2, 15⟩

/-- Art. 45(1): clearance decision by 31 May of the next year. -/
def clearanceDeadline (n : Nat) : Date := ⟨n + 1, 5, 31⟩

/-- Art. 38 and Art. 40(2): the financial years of the programme, 2014 to 2024. -/
def financialYears : List Nat := [2014, 2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022, 2023, 2024]

/-- Art. 38: the financial years with ordinary annual accounts under Art. 44(1), 2014 to 2023. -/
def ordinaryFinancialYears : List Nat := financialYears.take 10

/-- Arts. 44(1) and 45(1): even the extended accounts deadline comes before clearance, in every
    ordinary financial year. -/
theorem accounts_before_clearance :
    ∀ n ∈ ordinaryFinancialYears, fyEnd n < accountsDeadline n true ∧
      accountsDeadline n false < accountsDeadline n true ∧
      accountsDeadline n true < clearanceDeadline n := by decide

/-- Art. 39(3): latest payment of the annual balance, six months after the documents are
    admissible and the accounts cleared. -/
def annualBalanceDue (admissibleAndCleared : Date) : Date := admissibleAndCleared.addMonths 6

/-! ## Closure (Art. 40) -/

/-- Art. 40(2): first day covered by the last annual accounts. -/
def lastAccountsStart : Date := ⟨2023, 10, 16⟩

/-- Art. 40(2): last day covered by the last annual accounts. -/
def lastAccountsEnd : Date := ⟨2024, 6, 30⟩

/-- Art. 40(2) with Arts. 17(3) and 38: the last accounts start with financial year 2024 and stop
    on the last day of eligibility. -/
theorem lastAccounts_window :
    lastAccountsStart = fyStart 2024 ∧ lastAccountsEnd = eligibilityEnd ∧
    lastAccountsEnd < fyEnd 2024 := by decide

/-- Art. 40(1)(a) with Art. 44(1): the last annual accounts are due six weeks before the ordinary
    15 February date, and the 1 March extension does not apply to them. -/
theorem last_accounts_earlier (e : Bool) :
    accountsDeadline 2024 e = closureDocsDeadline ∧ closureDocsDeadline < ⟨2025, 2, 15⟩ ∧
    lastAccountsEnd < closureDocsDeadline := by
  cases e <;> decide

/-- Art. 40(1): the documents for closure. -/
inductive ClosureDocument where
  /-- Art. 40(1)(a): information for the last annual accounts. -/
  | lastAccounts
  /-- Art. 40(1)(b): request for payment of the final balance. -/
  | finalBalanceRequest
  /-- Art. 40(1)(c): final implementation report. -/
  | finalReport
  deriving DecidableEq, Repr

/-- Art. 40(4): latest payment of the final balance: three months after clearance of the final
    year or one month after acceptance of the final report, whichever is later. -/
def finalBalanceDue (finalClearance reportAccepted : Date) : Date :=
  EuLaw.Regional.CPR2014.later (finalClearance.addMonths 3) (reportAccepted.addMonths 1)

/-- Art. 40(4): the final balance is not due before either limb. -/
theorem finalBalanceDue_ge (c r : Date) :
    (c.addMonths 3).key ≤ (finalBalanceDue c r).key ∧
    (r.addMonths 1).key ≤ (finalBalanceDue c r).key :=
  ⟨EuLaw.Regional.CPR2014.later_ge_left _ _, EuLaw.Regional.CPR2014.later_ge_right _ _⟩

/-- Art. 40(4): amounts still committed after the final balance are decommitted within six
    months. -/
def residualDecommitDeadline (balancePaid : Date) : Date := balancePaid.addMonths 6

/-! ## Interruption and suspension (Arts. 41, 42) -/

/-- Art. 41(1): grounds for interrupting the payment deadline. -/
inductive InterruptionGround where
  /-- Art. 41(1)(a): clear evidence of a significant deficiency. -/
  | significantDeficiency
  /-- Art. 41(1)(b): verification of an irregularity with serious financial consequences. -/
  | seriousIrregularity
  /-- Art. 41(1)(c): a document required by Art. 44(1) is missing. -/
  | missingDocuments
  deriving DecidableEq, Repr

/-- Art. 41(1): latest end of an interruption, six months, nine if the Member State agrees to
    the extension of three months. -/
def interruptionMaxEnd (start : Date) (msAgrees : Bool) : Date :=
  start.addMonths (if msAgrees then 9 else 6)

/-- Art. 41(1): the agreed extension always ends later. -/
theorem interruption_extension_later (s : Date) (hs : s.Valid) :
    interruptionMaxEnd s false < interruptionMaxEnd s true :=
  addMonths_lt s hs (by decide)

/-- Art. 42: facts for a suspension of the annual balance. -/
structure SuspensionFacts where
  /-- Art. 42(1)(a): serious deficiency putting the contribution at risk, not corrected. -/
  seriousDeficiency : Bool
  /-- Art. 42(1)(b): irregularity with serious financial consequences, not corrected. -/
  seriousIrregularity : Bool
  /-- Art. 42(1)(c): failure to remedy the situation that gave rise to an interruption. -/
  interruptionNotRemedied : Bool
  /-- Art. 42(2): the Member State had the opportunity to present observations. -/
  heard : Bool
  /-- Art. 42(3): the Member State has taken the measures needed to lift the suspension. -/
  measuresTaken : Bool
  deriving DecidableEq, Repr

/-- Art. 42: whether all or part of the annual balance may be (or remain) suspended. -/
def maySuspend (f : SuspensionFacts) : Bool :=
  (f.seriousDeficiency || f.seriousIrregularity || f.interruptionNotRemedied) && f.heard &&
    !f.measuresTaken

/-- Art. 42(2): no suspension without hearing the Member State. -/
theorem no_suspension_unheard (f : SuspensionFacts) (h : f.heard = false) :
    maySuspend f = false := by
  simp [maySuspend, h]

/-! ## Financial corrections and repayment (Arts. 46, 47, 49) -/

/-- Art. 46: who identified the irregularity. -/
inductive Detector where
  /-- National authorities. -/
  | national
  /-- The Court of Auditors. -/
  | courtOfAuditors
  /-- The Commission services, including OLAF. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 46: amounts cancelled or recovered by the Member State are reallocated to the programme,
    except those from irregularities identified by the Court of Auditors or the Commission; after
    closure the Member State refunds them to the Union budget. -/
def reallocatedToProgramme (d : Detector) (programmeClosed : Bool) : Bool :=
  !programmeClosed && d == .national

/-- Art. 47(2): facts about a breach of applicable law. -/
structure Breach where
  /-- Art. 47(2): the expenditure has been declared to the Commission. -/
  declared : Bool
  /-- Art. 47(2)(a): the breach affected the selection of a project. -/
  affectedSelection : Bool
  /-- Art. 47(2)(a): impact on selection cannot be established, but there is a substantiated
      risk. -/
  riskSelection : Bool
  /-- Art. 47(2)(b): the breach affected the amount declared. -/
  affectedAmount : Bool
  /-- Art. 47(2)(b): impact on the amount cannot be quantified, but there is a substantiated
      risk. -/
  riskAmount : Bool
  deriving DecidableEq, Repr

/-- Art. 47(2): a breach leads to a financial correction only on declared expenditure and under
    one of the two conditions. -/
def correctionPossible (b : Breach) : Bool :=
  b.declared && ((b.affectedSelection || b.riskSelection) || (b.affectedAmount || b.riskAmount))

/-- Art. 47(2): undeclared expenditure is never corrected by the Commission. -/
theorem no_correction_undeclared (b : Breach) (h : b.declared = false) :
    correctionPossible b = false := by
  simp [correctionPossible, h]

/-- Art. 47(5): financing may not be refused where the relevant date (expenditure incurred,
    final obligation or final payment, by case) is more than 36 months before the written
    notification of the findings. -/
def refusalBarred (relevant notification : Date) : Bool :=
  decide (relevant.addMonths 36 < notification)

/-- Art. 47(5): once barred, refusal stays barred for any later notification. -/
theorem refusalBarred_mono (r : Date) {n₁ n₂ : Date} (h : n₁ ≤ n₂)
    (hb : refusalBarred r n₁ = true) : refusalBarred r n₂ = true := by
  simp only [refusalBarred, decide_eq_true_eq] at *
  have h1 : (r.addMonths 36).toDays < n₁.toDays := hb
  have h2 : n₁.toDays ≤ n₂.toDays := h
  show (r.addMonths 36).toDays < n₂.toDays
  omega

/-- Art. 49(1): the due date of a repayment, the last day of the second month following the
    issue of the recovery order. -/
def recoveryDueDate (order : Date) : Date :=
  let d := (⟨order.year, order.month, 1⟩ : Date).addMonths 2
  ⟨d.year, d.month, daysInMonth d.year d.month⟩

/-- Art. 49(2): late-payment interest rate, the ECB main refinancing rate plus 1,5 points. -/
def lateInterestBp (ecbMainRefinancingBp : Nat) : Nat := ecbMainRefinancingBp + 150

/-- Art. 49(2): late interest runs from the due date to the date of actual payment; the number
    of days counted. -/
def lateDays (due paid : Date) : Nat := paid.toDays - due.toDays

/-! ## Decommitment (Arts. 50 to 52) -/

/-- Art. 50(2) and (3): the year of the first annual commitment. -/
inductive FirstCommitment where
  /-- Art. 50(1) and (2): first commitment in 2014. -/
  | y2014
  /-- Art. 50(3): first commitment in 2015. -/
  | y2015
  deriving DecidableEq, Repr

/-- Art. 50(1) to (4): whether the N+3 deadline applies to the commitment of year `c`. The first
    commitment is exempt (Art. 50(2) and (3)); the last two years, 2019 and 2020, follow the
    closure rules (Art. 50(4), Assumption 5). -/
def subjectToN3 (first : FirstCommitment) (c : Nat) : Bool :=
  match first with
  | .y2014 => decide (2015 ≤ c ∧ c ≤ 2018)
  | .y2015 => decide (2016 ≤ c ∧ c ≤ 2018)

/-- Art. 50(1): the decommitment date for the commitment of year `c`: 15 February, or 1 March if
    the Art. 44(1) deadline is extended, of year `c + 3`. -/
def decommitDeadline (first : FirstCommitment) (c : Nat) (extended : Bool) : Option Date :=
  if subjectToN3 first c then some (if extended then ⟨c + 3, 3, 1⟩ else ⟨c + 3, 2, 15⟩) else none

/-- Art. 50(2) and (3): the first commitment never has an N+3 deadline. -/
theorem first_commitment_exempt (e : Bool) :
    decommitDeadline .y2014 2014 e = none ∧ decommitDeadline .y2015 2015 e = none := by
  cases e <;> decide

/-- Art. 50(4): the 2019 and 2020 commitments have no N+3 deadline. -/
theorem last_two_years_at_closure (f : FirstCommitment) (e : Bool) :
    decommitDeadline f 2019 e = none ∧ decommitDeadline f 2020 e = none := by
  cases f <;> cases e <;> decide

/-- Art. 50(1) second subparagraph: the year in which the additional allocations of 2018 and
    2019 are committed. -/
def additionalAllocationCommitYear : Nat → Option Nat
  | 2018 => some 2019
  | 2019 => some 2020
  | _ => none

/-- Art. 50(1) second subparagraph with Art. 50(4): the additional allocations of 2018 and 2019
    are committed in years decommitted only at closure. -/
theorem additional_allocations_at_closure (f : FirstCommitment) :
    ∀ y ∈ [2018, 2019], ∀ c, additionalAllocationCommitYear y = some c → subjectToN3 f c = false := by
  intro y hy c hc
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hy
  rcases hy with rfl | rfl <;> simp only [additionalAllocationCommitYear, Option.some.injEq] at hc <;>
    subst hc <;> cases f <;> decide

/-- Art. 50(1) and (3): whether the commitment of year `c` receives a share of the first
    commitment. -/
def receivesShare (first : FirstCommitment) (c : Nat) : Bool :=
  match first with
  | .y2014 => decide (2015 ≤ c ∧ c ≤ 2020)
  | .y2015 => decide (2016 ≤ c ∧ c ≤ 2020)

/-- Art. 50(1) and (3): one sixth of the 2014 commitment, or one fifth of the 2015 commitment,
    rounded down to the cent (Assumption 4). -/
def spreadShare (first : FirstCommitment) (commit : Nat → Nat) : Nat :=
  match first with
  | .y2014 => commit 2014 / 6
  | .y2015 => commit 2015 / 5

/-- Art. 50(1) and (3): the amount of the commitment of year `c` for the decommitment
    calculation. -/
def decommitBase (first : FirstCommitment) (commit : Nat → Nat) (c : Nat) : Nat :=
  if receivesShare first c then commit c + spreadShare first commit else commit c

/-- Art. 50(1) and Art. 51: the amount decommitted at the N+3 deadline for the commitment of year
    `c`, given the amount covered by pre-financing and payment requests and the exceptions of
    Art. 51 (reusing the CPR 2014 arithmetic). -/
def decommitAmount (first : FirstCommitment) (commit : Nat → Nat) (c covered excepted : Nat) :
    Nat :=
  if subjectToN3 first c then
    EuLaw.Regional.CPR2014.decommitted (decommitBase first commit c) covered excepted
  else 0

/-- Art. 50(1): the shares spread over the later commitments never exceed the first commitment. -/
theorem spread_total_le (first : FirstCommitment) (commit : Nat → Nat) :
    (match first with | .y2014 => 6 | .y2015 => 5) * spreadShare first commit ≤
      (match first with | .y2014 => commit 2014 | .y2015 => commit 2015) := by
  cases first <;> simp only [spreadShare] <;> omega

/-- Art. 50(1): more coverage never increases the amount decommitted. -/
theorem decommitAmount_antitone (f : FirstCommitment) (commit : Nat → Nat) (c e : Nat)
    {v w : Nat} (h : v ≤ w) : decommitAmount f commit c w e ≤ decommitAmount f commit c v e := by
  unfold decommitAmount
  split
  · exact EuLaw.Regional.CPR2014.decommitted_antitone _ e h
  · exact Nat.le_refl 0

/-- Art. 50(1): nothing is decommitted once the base is covered. -/
theorem decommitAmount_zero_of_covered (f : FirstCommitment) (commit : Nat → Nat) (c v e : Nat)
    (h : decommitBase f commit c ≤ v + e) : decommitAmount f commit c v e = 0 := by
  unfold decommitAmount
  split
  · exact (EuLaw.Regional.CPR2014.decommitted_zero_iff _ _ _).2 h
  · rfl

/-- Art. 50(5): commitments still open on the last day of eligibility are decommitted unless a
    payment request is made within six months after that date (Assumption 6). -/
def art50_5Deadline : Date := eligibilityEnd.addMonths 6

/-- Art. 50(5): the amount automatically decommitted at closure. -/
def closureDecommitment (openAmount : Nat) (request : Option Date) : Nat :=
  match request with
  | some r => if r ≤ art50_5Deadline then 0 else openAmount
  | none => openAmount

/-- Art. 50(5), alternative reading: the six months are July to December 2024, ending on
    31 December 2024, the closure deadline of Art. 40(1). -/
def art50_5DeadlineAlt : Date := ⟨2024, 12, 31⟩

/-- Art. 50(5): the amount automatically decommitted at closure under the alternative reading. -/
def closureDecommitmentAlt (openAmount : Nat) (request : Option Date) : Nat :=
  match request with
  | some r => if r ≤ art50_5DeadlineAlt then 0 else openAmount
  | none => openAmount

/-- Art. 50(5): the two readings differ only for a request made on 31 December 2024. -/
theorem readings_differ :
    closureDecommitment 100 (some ⟨2024, 12, 31⟩) ≠
      closureDecommitmentAlt 100 (some ⟨2024, 12, 31⟩) ∧
    closureDecommitment 100 (some ⟨2024, 12, 30⟩) =
      closureDecommitmentAlt 100 (some ⟨2024, 12, 30⟩) := by decide

/-- Art. 50(5) with Art. 40(1), under Assumption 6: the six months end on 30 December 2024, one
    day before the closure deadline; a request on 31 December 2024 meets Art. 40(1) but not
    Art. 50(5). -/
theorem art50_5_one_day_before_closure :
    art50_5Deadline = ⟨2024, 12, 30⟩ ∧ art50_5Deadline.addDays 1 = closureDocsDeadline ∧
    closureDecommitment 100 (some closureDocsDeadline) = 100 := by decide

/-- Art. 51(1) third subparagraph: number of reduction requests for a suspension or force
    majeure lasting `years` (reused from the CPR 2014). -/
def exceptionRequests (years : Nat) : Nat := EuLaw.Regional.CPR2014.exceptionRequests years

/-- Art. 51(2): information on the exceptions by 31 January of year `y`. -/
def exceptionInfoDeadline (y : Nat) : Date := ⟨y, 1, 31⟩

/-- Art. 52(2): the Commission informs on the basis of the information held on 31 January. -/
def decommitInfoDate (y : Nat) : Date := ⟨y, 1, 31⟩

/-- Art. 52(3): the Member State has two months to agree or submit observations. -/
def decommitObservationsDeadline (informed : Date) : Date := informed.addMonths 2

/-- Art. 52(4): automatic decommitment no later than nine months after the last time limit of
    Art. 52(1) to (3). -/
def decommitLatest (lastTimeLimit : Date) : Date := lastTimeLimit.addMonths 9

/-- Art. 52(3) and (4): the Member State's two months end before the Commission's nine. -/
theorem decommit_procedure_order (d : Date) (hd : d.Valid) :
    decommitObservationsDeadline d < decommitLatest d :=
  addMonths_lt d hd (by decide)

/-- Art. 52(5): the contribution is reduced by the amount automatically decommitted. -/
def reducedContribution (contribution decommitted : Nat) : Nat := contribution - decommitted

/-! ## Reporting and evaluation (Arts. 54, 57) -/

/-- Art. 54(1): the annual implementation report due in year `y`, by 31 March 2016 to 2023. -/
def annualReportDeadline (y : Nat) : Option Date :=
  if 2016 ≤ y ∧ y ≤ 2023 then some ⟨y, 3, 31⟩ else none

/-- Art. 54(1): financial years covered by the report submitted in year `y`; the 2016 report
    covers 2014 and 2015. -/
def annualReportCovers (y : Nat) : List Nat :=
  if y = 2016 then [2014, 2015] else if 2017 ≤ y ∧ y ≤ 2023 then [y - 1] else []

/-- Art. 54(1): every financial year from 2014 to 2022 is covered by exactly one annual report;
    financial years 2023 and 2024 have no annual report (the text does not say which report
    covers them). -/
theorem annual_reports_cover :
    ([2016, 2017, 2018, 2019, 2020, 2021, 2022, 2023].map annualReportCovers).flatten =
      [2014, 2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022] := by decide

/-- Art. 54(1), as amended by Regulation 2022/585: final implementation report by
    31 December 2024. -/
def finalReportDeadline : Date := ⟨2024, 12, 31⟩

/-- Art. 54(1) and Art. 40(1)(c): the final report deadline is the closure deadline. -/
theorem finalReport_eq_closure : finalReportDeadline = closureDocsDeadline := rfl

/-- Art. 54(5): the Commission must signal inadmissibility within 15 working days of receipt;
    the day number of the last day (Assumption 7). -/
def inadmissibilityNoticeLimit (hol : List Date) (received : Date) : Nat :=
  EuLaw.Competition.MergerProcedure.addWorkingDays hol received.toDays 15

/-- Art. 54(5): the report is deemed admissible unless the Commission gives notice within the
    limit. -/
def deemedAdmissible (hol : List Date) (received : Date) (notice : Option Date) : Bool :=
  match notice with
  | none => true
  | some n => decide (inadmissibilityNoticeLimit hol received < n.toDays)

/-- Art. 54(6): observations within two months of receipt, failing which the report is deemed
    accepted. -/
def deemedAccepted (received : Date) (observations : Option Date) : Bool :=
  match observations with
  | none => true
  | some o => decide (received.addMonths 2 < o)

/-- Art. 54(7): the Responsible Authority replies within three months of the observations. -/
def replyDeadline (observationsMade : Date) : Date := observationsMade.addMonths 3

/-- Art. 57(1)(a): Member State interim evaluation by 31 December 2017. -/
def msInterimEvaluation : Date := ⟨2017, 12, 31⟩

/-- Art. 57(1)(b), as amended by Regulation 2022/585: Member State ex-post evaluation by
    31 December 2024. -/
def msExPostEvaluation : Date := ⟨2024, 12, 31⟩

/-- Art. 57(2)(a): Commission interim evaluation by 30 June 2018. -/
def commissionInterimEvaluation : Date := ⟨2018, 6, 30⟩

/-- Art. 57(2)(b), as amended by Regulation 2022/585: Commission ex-post evaluation by
    30 June 2025. -/
def commissionExPostEvaluation : Date := ⟨2025, 6, 30⟩

/-- Art. 57: each Commission report follows the Member State reports it builds on. -/
theorem evaluations_in_order :
    msInterimEvaluation < commissionInterimEvaluation ∧
    msExPostEvaluation < commissionExPostEvaluation ∧
    msExPostEvaluation = closureDocsDeadline := by decide

/-! ## Committee (Art. 59) -/

/-- Art. 59(3) second subparagraph: the implementing powers that the Commission may exercise
    although the committee delivers no opinion, as (article, paragraph). -/
def noOpinionExceptions : List (Nat × Nat) := [(14, 4), (24, 5), (45, 2), (47, 6), (53, 5)]

/-- Art. 59(3): whether the Commission may adopt the draft implementing act under the
    examination procedure when the committee delivers no opinion. -/
def mayAdoptWithoutOpinion (article paragraph : Nat) : Bool :=
  noOpinionExceptions.contains (article, paragraph)

/-! ## Non-vacuity -/

/-- Non-vacuity witness for Arts. 35 and 50: a programme of EUR 70 million first committed in
    2014, whose 2015 commitment of EUR 10 million receives one sixth of the 2014 one and is
    partly decommitted on 15 February 2018. -/
theorem witness :
    initialPrefinancing 7000000000 = 280000000 ∧
    decommitDeadline .y2014 2015 false = some ⟨2018, 2, 15⟩ ∧
    decommitAmount .y2014 (fun y => if y = 2014 then 600000000 else 1000000000) 2015
      900000000 50000000 = 150000000 := by decide

end EuLaw.Programmes.HomeAffairsFunds2014
