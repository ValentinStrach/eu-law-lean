import EuLawLean.Institutions.OfficialJournal

/-!
# Internal Security Fund, borders and visa: Regulation (EU) No 515/2014

Regulation (EU) No 515/2014 of the European Parliament and of the Council of 16 April 2014
establishing, as part of the Internal Security Fund, the instrument for financial support for
external borders and visa and repealing Decision No 574/2007/EC, OJ L 150, 20.5.2014, p. 143,
ELI <http://data.europa.eu/eli/reg/2014/515/oj>.

Version used: the consolidated text `02014R0515-20200328`, which includes the two amending acts
recorded by CELLAR: Regulation (EU) 2018/1240 (ETIAS), whose Art. 79 inserts Art. 6(3a), and
Commission Delegated Regulation (EU) 2020/446, which adds point 3 to Annex II. No later
amending act is recorded. No judgment of the Court of Justice is linked to the Regulation by
CELLAR; none is cited. Pending proposals were not checked against their text; none is modelled.

## Status

The Regulation set up funding for 2014-2020 (Art. 1(1)). It has not been repealed: the
successor, Regulation (EU) 2021/1148 (Instrument for Financial Support for Border Management
and Visa Policy, BMVI, OJ L 251, 15.7.2021, p. 48), read on CELLAR in this run, contains no
repeal clause. Its Art. 33(1) provides that Regulation 515/2014 continues to apply to the
actions initiated under it until their closure, and its Art. 34 makes the BMVI apply from
1 January 2021. Art. 33(4) of 2021/1148 lets phased projects continue. Both rules are modelled
below because they set the end of this Regulation's operative life.

Under Art. 19, Regulation (EU) No 514/2014 (the horizontal regulation) applies to the
Instrument. The co-financing ceilings and the closure dates come from it, not from this Act.
They were read on CELLAR in this run: its OJ text, plus its two amending acts recorded by
CELLAR. Regulation (EU) 2020/1543 replaces Art. 50(1) (decommitment) and is not modelled.
Regulation (EU) 2022/585 replaces Arts. 17(3), 40(1), 54(1) and 57 (closure dates, modelled)
and does not touch Art. 16 (co-financing). They are cited as "Art. N of Regulation 514/2014"
and are not counted as coverage of this Act.

## Checked figures and rules

* Art. 1(1): the Instrument is part of the Internal Security Fund; the Fund runs from
  1 January 2014 to 31 December 2020.
* Art. 2(c): temporary external borders, points (i) and (ii); Art. 2(f): emergency situation.
* Art. 3(2) and (3): two specific objectives (visa, borders) and seven operational objectives
  (enumerated only).
* Art. 4(1) and (2): eligible actions in the Member States (points (a) to (h)) and in or in
  relation to third countries (points (a) to (e)); Art. 4(3) to (5): border infrastructure at
  temporary external borders, reintroduced internal border control, and actions exclusively
  for the control of goods are ineligible.
* Art. 5(1): global resources EUR 2 760 million in current prices. Art. 5(3): seven means of
  implementation. Art. 5(4): direct, shared or indirect management by means. Art. 5(5): EUR
  1 551 million (national programmes), EUR 791 million (IT systems), EUR 154 million (Special
  Transit Scheme), EUR 264 million (Union actions, emergency and Commission technical
  assistance, at least 30 % for Union actions); the split adds up exactly (`split_sum`).
  Art. 5(5)(b): unspent IT money is reallocated by delegated act to Art. 6(1)(b), (c) and
  Art. 5(5)(d). Art. 5(7): contributions of the Schengen associated countries are added.
* Art. 6(1): EUR 1 276 million (Annex I), EUR 147 million (specific actions, Art. 7),
  EUR 128 million (mid-term review, Art. 8); they add up exactly to EUR 1 551 million.
  Art. 6(2): at least 10 %, 25 % and 5 % of the Annex I basic amount for points (a), (b) and
  (c) to (f) of Art. 9(2), unless explained. Art. 6(3a): EUR 96,5 million additional
  allocation for ETIAS. Art. 6(4): the Art. 6(1)(c) amount may be adjusted by delegated act.
  Art. 6(5): Member States acceding in 2012-2020 that benefit from a temporary instrument get
  no allocation.
* Annex I: minimum amount (EUR 5 000 000; EUR 15 000 000 for Cyprus and Malta;
  EUR 4 285 714 for Croatia), fixed part and percentage for 30 States (26 Member States and
  CH, IS, LI, NO); Ireland and the United Kingdom have no row amounts. The printed minimum
  total EUR 169 285 714 is exact. The fixed parts add up to EUR 1 106 714 285, one euro below
  the printed EUR 1 106 714 286. The row totals add up to EUR 1 275 999 999, one euro below
  the printed EUR 1 276 000 000. The percentages add up to 100,001 %. Every row total equals
  minimum plus fixed part, and every percentage is the fixed part over the printed total,
  rounded to three decimals (`pct_rounded`).
* Art. 7 and Annex II: additional amount for the three specific actions, if earmarked.
* Art. 8(1) to (3): mid-term amount split 45 % maritime, 38 % land, 17 % airports; border
  length times threat coefficient 0,5, 1, 3 or 5; airports 50 % crossings, 50 % refusals.
  Art. 8(1) and (6): deadline 1 June 2017. Art. 8(5)(b): outer limit of maritime borders.
* Art. 9(1), (2) and (4): single national programme with Regulation 513/2014; objectives (a)
  to (h); Frontex consulted.
* Art. 10(1): operating support up to 40 % of the national programme allocation;
  Art. 10(2): three conditions; Art. 10(4) and Annex III: three objectives, their cost items,
  full reimbursement.
* Art. 11(1) to (4): Special Transit Scheme, Lithuania only, ceiling EUR 154 million for
  2014-2020; foregone fees plus three types of additional cost; visa-issuing costs excluded.
* Art. 13(2): Union action objectives (a) to (j). Art. 14(1): emergency assistance only in an
  emergency situation.
* Art. 15: the IT programme runs only once the legislative acts are adopted.
* Art. 16(1): Commission technical assistance up to EUR 1,7 million a year; Art. 16(2):
  Member State technical assistance up to 5 % of its allocation plus EUR 500 000.
* Art. 17(2), (3) and (5): delegation for seven years from 21 May 2014, report nine months
  before the end, tacit extension by three years unless opposed three months before the end;
  revocation; two-month objection period extendable by two months.
* Art. 18: examination procedure (Art. 5 of Regulation 182/2011). Art. 19: Regulation
  514/2014 applies. Art. 20: Decision 574/2007/EC repealed from 1 January 2014.
* Art. 21(1) to (6): transitional rules for Decision 574/2007/EC (automatic decommitment by
  31 December 2017 for 2011-2014 commitments, suspended amounts disregarded, reports by
  30 June 2015 and 31 December 2015).
* Art. 22: review by 30 June 2020. Art. 23: entry into force on the day following
  publication (21 May 2014), application from 1 January 2014.
* Regulation 514/2014, Art. 16(3) to (6) (applied by Art. 19): Union contribution at most
  75 %, 90 % for specific actions or exceptional circumstances, 100 % for Member State
  technical assistance. Art. 17(3), as replaced by Regulation 2022/585: expenditure incurred
  and disbursed between 1 January 2014 and 30 June 2024. Arts. 40(1), 54(1), 57(1)(b) and
  57(2)(b), as replaced: closure documents and final report by 31 December 2024, ex-post
  evaluations by 31 December 2024 (Member States) and 30 June 2025 (Commission).
* Regulation 2021/1148, Art. 33(1) and (4) and Art. 34: continuation until closure; phased
  projects above EUR 2 500 000 under five conditions, reported by 15 February 2024.

## Assumptions

1. Annex I lists CH, IS, LI and NO with amounts although Art. 6(1)(a) speaks of "the Member
   States"; the table is modelled as printed, the associated countries included.
2. Annex I: the printed totals are kept as the legal amounts (`basicAmount` is EUR
   1 276 million, as in Art. 6(1)(a)); the one-euro gaps are reported, no row is adjusted.
3. Art. 10(1): the 40 % ceiling is computed on the amount the caller gives as the allocation
   to the national programme. Whether that includes the Art. 7, Art. 8 and Art. 6(3a) amounts
   is left to the input. The Special Transit Scheme is "additional" operating support
   (Art. 11(2)) and is kept outside the 40 % ceiling.
4. Art. 5(5)(d): the 30 % floor for Union actions is read on the EUR 264 million envelope,
   not on the amount actually committed.
5. Art. 6(3a): the text does not say which part of the global resources funds the
   EUR 96,5 million (Regulation 2018/1240, Art. 79, does not say either); it is kept out of the
   Art. 5(5) and Art. 6(1) sums.
6. Art. 8(2): the coefficients 0,5, 1, 3 and 5 are doubled (1, 2, 6, 10) to stay in natural
   numbers, which leaves the shares unchanged. The text has no rounding rule; shares are
   rounded down.
7. Art. 17(2): "seven years from 21 May 2014" ends on 21 May 2021 (exclusive), and the
   three-year extension on 21 May 2024. The report and opposition deadlines are counted back
   from 21 May 2021 in whole months.
8. Annex III, Objective 2: "operations staff costs, including for training" is read as the
   two items "operations" and "staff costs, including for training", as in Objective 1.
9. Art. 11(4): the visa fee under the EC-Russia visa facilitation agreement is an input; the
   agreement was not read in this run.
10. Art. 11(2): Special Transit Scheme support, being operating support, is fully reimbursed
    (Art. 10(4)).
11. Regulation 514/2014, Art. 16(4): the "specific actions" of this Regulation are those of
    Annex II (Art. 7) and of Art. 8(6).
-/

namespace EuLaw.Programmes.ISFBorders

open EuLaw.Time

/-! ## Units -/

/-- Helper for Arts. 5, 6, 11 and 16: an amount in euro, expressed in cents. -/
def eur (x : Nat) : Nat := x * 100

/-- Helper for Arts. 5, 6, 8 and 10: the share `bp` (in basis points) of an amount. -/
def bpOf (x bp : Nat) : Nat := x * bp / 10000

/-! ## Dates (Arts. 1, 17, 20 to 23) -/

/-- Art. 23: publication in OJ L 150 of 20 May 2014. -/
def published : Date := ⟨2014, 5, 20⟩

/-- Art. 23, first paragraph: entry into force on the day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 23, second paragraph: application from 1 January 2014. -/
def applicationDate : Date := ⟨2014, 1, 1⟩

/-- Art. 1(1): first day of the funding period. -/
def periodStart : Date := ⟨2014, 1, 1⟩

/-- Art. 1(1): last day of the funding period. -/
def periodEnd : Date := ⟨2020, 12, 31⟩

/-- Art. 1(1): whether a date falls in the 2014-2020 funding period. -/
def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-- Art. 20: Decision No 574/2007/EC is repealed with effect from 1 January 2014. -/
def repeal574Date : Date := ⟨2014, 1, 1⟩

/-- Art. 22: the review of the Regulation is due by 30 June 2020. -/
def reviewDue : Date := ⟨2020, 6, 30⟩

/-- Art. 23: entry into force on 21 May 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 5, 21⟩ := by decide

/-- Art. 23: the Regulation applies retroactively from before its entry into force. -/
theorem applies_before_in_force : applicationDate < entryIntoForce := by decide

/-- Arts. 1(1) and 23: the funding period starts on the application date. -/
theorem period_starts_at_application : periodStart = applicationDate := rfl

/-- Art. 22: the review falls inside the funding period. -/
theorem review_in_period : inPeriod reviewDue = true := by decide

/-! ## Status after 2020 (Regulation 2021/1148, Arts. 33 and 34) -/

/-- Regulation 2021/1148, Art. 34: the BMVI applies from 1 January 2021. -/
def successorApplies : Date := ⟨2021, 1, 1⟩

/-- The two regimes: this Regulation and its successor, Regulation 2021/1148 (Art. 1(1)). -/
inductive Regime where
  /-- Regulation 515/2014. -/
  | isf515
  /-- Regulation 2021/1148 (BMVI). -/
  | bmvi
  deriving DecidableEq, Repr

/-- Art. 1(1) and Regulation 2021/1148, Art. 34: the regime for new programming on a date
    (none before 2014). -/
def regimeForProgramming (d : Date) : Option Regime :=
  if inPeriod d then some .isf515
  else if successorApplies ≤ d then some .bmvi
  else none

/-- Regulation 2021/1148, Art. 33(1): actions initiated under Regulation 515/2014 continue to
    be governed by it until their closure, whatever the date. -/
def regimeForAction (initiatedUnder515 : Bool) : Regime :=
  if initiatedUnder515 then .isf515 else .bmvi

/-- Art. 1(1) and Regulation 2021/1148, Art. 34: the regimes follow each other without a gap
    (31 December 2020 and 1 January 2021). -/
theorem no_gap :
    regimeForProgramming periodEnd = some .isf515 ∧
    regimeForProgramming successorApplies = some .bmvi := by decide

/-- Regulation 2021/1148, Art. 33(4)(e): reporting deadline for phased projects. -/
def phasedReportDue : Date := ⟨2024, 2, 15⟩

/-- Regulation 2021/1148, Art. 33(4): a project selected and started under Regulation
    515/2014 that a Member State wishes to continue after 1 January 2021. -/
structure PhasedProject where
  /-- Art. 33(4)(a): two phases identifiable financially, with separate audit trails. -/
  twoPhasesSeparateTrails : Bool
  /-- Art. 33(4)(b): total cost, in cents. -/
  totalCost : Nat
  /-- Art. 33(4)(c): first-phase payments claimed under Regulation 514/2014, second-phase
      expenditure under Regulation 2021/1060. -/
  paymentsSplit : Bool
  /-- Art. 33(4)(d): the second phase complies with the law and is eligible under the BMVI. -/
  secondPhaseEligible : Bool
  /-- Art. 33(4)(e): commitment to complete, render operational and report by
      15 February 2024. -/
  commitsToComplete : Bool
  /-- Art. 33(4), third subparagraph: selected under shared management (Reg. 514/2014). -/
  sharedManagement : Bool
  deriving Repr

/-- Regulation 2021/1148, Art. 33(4): the cost threshold, EUR 2 500 000 (to be exceeded). -/
def phasedThreshold : Nat := eur 2500000

/-- Regulation 2021/1148, Art. 33(4): the project may continue in two phases. -/
def PhasedProject.mayContinue (p : PhasedProject) : Bool :=
  p.sharedManagement && p.twoPhasesSeparateTrails && decide (phasedThreshold < p.totalCost) &&
    p.paymentsSplit && p.secondPhaseEligible && p.commitsToComplete

/-- Regulation 2021/1148, Art. 33(4)(b): a project of exactly EUR 2 500 000 cannot continue. -/
theorem phased_threshold_strict (p : PhasedProject) (h : p.totalCost ≤ phasedThreshold) :
    p.mayContinue = false := by
  simp only [PhasedProject.mayContinue]
  have : decide (phasedThreshold < p.totalCost) = false := by simp; omega
  rw [this]; simp

/-! ## Closure dates (Regulation 514/2014, as amended by Regulation 2022/585) -/

/-- Regulation 514/2014, Art. 17(3) as replaced by Regulation 2022/585: start of the
    eligibility window. -/
def eligibilityStart : Date := ⟨2014, 1, 1⟩

/-- Regulation 514/2014, Art. 17(3) as replaced by Regulation 2022/585: end of the
    eligibility window (30 June 2024). -/
def eligibilityEnd : Date := ⟨2024, 6, 30⟩

/-- Regulation 514/2014, Art. 17(3) as replaced: expenditure is eligible if both incurred by
    the beneficiary and fully disbursed by the Responsible Authority within the window. -/
def expenditureEligible (incurred disbursed : Date) : Bool :=
  decide (eligibilityStart ≤ incurred) && decide (incurred ≤ eligibilityEnd) &&
    decide (eligibilityStart ≤ disbursed) && decide (disbursed ≤ eligibilityEnd)

/-- Regulation 514/2014, Arts. 40(1), 54(1) and 57(1)(b) as replaced: closure documents,
    final implementation report and Member State ex-post evaluation by 31 December 2024. -/
def closureDocumentsDue : Date := ⟨2024, 12, 31⟩

/-- Regulation 514/2014, Art. 57(2)(b) as replaced: Commission ex-post evaluation by
    30 June 2025. -/
def commissionExPostDue : Date := ⟨2025, 6, 30⟩

/-- Regulation 514/2014, Art. 17(3) as replaced: expenditure incurred during the 2014-2020
    period can still be disbursed up to three and a half years later. -/
theorem eligibility_outlasts_period : periodEnd < eligibilityEnd := by decide

/-- Regulation 514/2014, Arts. 17(3), 40(1) and 57(2)(b) as replaced, and Regulation 2021/1148,
    Art. 33(4)(e): the closure deadlines follow the eligibility window in order. -/
theorem closure_order :
    eligibilityEnd < closureDocumentsDue ∧ closureDocumentsDue < commissionExPostDue ∧
    phasedReportDue < eligibilityEnd := by decide

/-- Regulation 514/2014, Art. 17(3) as replaced: expenditure incurred late in 2023 but
    disbursed after 30 June 2024 is not eligible (counterexample to "incurred in time is
    enough"). -/
theorem late_disbursement_ineligible :
    expenditureEligible ⟨2023, 11, 1⟩ ⟨2024, 7, 1⟩ = false := by decide

/-! ## Definitions (Art. 2) -/

/-- Art. 2(c): the Schengen position of a Member State for the temporary external border
    definition. -/
inductive SchengenStatus where
  /-- Fully implementing the Schengen acquis. -/
  | full
  /-- Bound to apply it in full under its Act of Accession, Council decision not yet in force. -/
  | boundPending
  /-- Any other position (not bound by the acquis in full). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(c)(i) and (ii): the common border between two Member States is a temporary
    external border. -/
def temporaryExternalBorder : SchengenStatus → SchengenStatus → Bool
  | .full, .boundPending => true
  | .boundPending, .full => true
  | .boundPending, .boundPending => true
  | _, _ => false

/-- Art. 2(c): the definition does not depend on the order of the two Member States. -/
theorem temporaryExternalBorder_symm (a b : SchengenStatus) :
    temporaryExternalBorder a b = temporaryExternalBorder b a := by
  cases a <;> cases b <;> rfl

/-- Art. 2(c): a border between two fully implementing Member States is not temporary. -/
theorem full_full_not_temporary : temporaryExternalBorder .full .full = false := rfl

/-- Art. 2(f): the facts relevant to an emergency situation. -/
structure Situation where
  /-- Urgent and exceptional pressure. -/
  urgentExceptionalPressure : Bool
  /-- A large or disproportionate number of third-country nationals crossing or expected to
      cross the external border of one or more Member States. -/
  largeNumbersCrossing : Bool
  /-- Any other duly substantiated emergency requiring urgent action at the external borders. -/
  otherSubstantiatedEmergency : Bool
  deriving Repr

/-- Art. 2(f): emergency situation. -/
def Situation.isEmergency (s : Situation) : Bool :=
  (s.urgentExceptionalPressure && s.largeNumbersCrossing) || s.otherSubstantiatedEmergency

/-- Art. 14(1): emergency assistance is available only in an emergency situation (Art. 2(f)). -/
def emergencyAssistanceAvailable (s : Situation) : Bool := s.isEmergency

/-- Art. 2(f): pressure without large numbers is not by itself an emergency. -/
theorem pressure_alone_not_emergency :
    (Situation.isEmergency ⟨true, false, false⟩) = false := rfl

/-! ## Objectives (Art. 3) -/

/-- Art. 3(2): specific objectives. -/
inductive SpecificObjective where
  /-- Art. 3(2)(a): common visa policy. -/
  | visa
  /-- Art. 3(2)(b): integrated border management. -/
  | borders
  deriving DecidableEq, Repr

/-- Art. 3(3): operational objectives (a) to (g). -/
inductive OperationalObjective where
  | a | b | c | d | e | f | g
  deriving DecidableEq, Repr

/-- Art. 3(3): the seven operational objectives. -/
def operationalObjectives : List OperationalObjective := [.a, .b, .c, .d, .e, .f, .g]

/-! ## Eligible actions (Art. 4) -/

/-- Art. 4(1) and (2): eligible actions. -/
inductive Action where
  /-- Art. 4(1)(a): infrastructures, buildings and systems at and between border crossing
      points. -/
  | borderInfrastructure
  /-- Art. 4(1)(b): operating equipment, means of transport, communication systems. -/
  | operatingEquipment
  /-- Art. 4(1)(c): IT and communication systems for migration flows. -/
  | itSystems
  /-- Art. 4(1)(d): visa processing and consular cooperation. -/
  | visaProcessing
  /-- Art. 4(1)(e): training. -/
  | training
  /-- Art. 4(1)(f): liaison officers, document advisers, exchange of border guards. -/
  | secondment
  /-- Art. 4(1)(g): integrated border management studies, pilots and interagency actions. -/
  | integratedManagement
  /-- Art. 4(1)(h): implementing recommendations from operational cooperation with Union
      agencies. -/
  | agencyRecommendations
  /-- Art. 4(2)(a): information sharing with third countries. -/
  | thirdCountryInformation
  /-- Art. 4(2)(b): operational cooperation with third countries, joint operations. -/
  | thirdCountryOperations
  /-- Art. 4(2)(c): third-country surveillance projects for Eurosur cooperation. -/
  | thirdCountryEurosur
  /-- Art. 4(2)(d): expertise for third countries. -/
  | thirdCountryExpertise
  /-- Art. 4(2)(e): implementing agency recommendations in third countries. -/
  | thirdCountryRecommendations
  deriving DecidableEq, Repr

/-- Art. 4(2): whether the action is one in or in relation to third countries. -/
def Action.thirdCountry : Action → Bool
  | .thirdCountryInformation | .thirdCountryOperations | .thirdCountryEurosur
  | .thirdCountryExpertise | .thirdCountryRecommendations => true
  | _ => false

/-- Art. 4: a proposed action and the facts relevant to the exclusions of Art. 4(3) to (5). -/
structure Proposal where
  /-- The action type (Art. 4(1) or (2)). -/
  action : Action
  /-- Art. 4(3): located at a temporary external border (Art. 2(c)). -/
  atTemporaryExternalBorder : Bool
  /-- Art. 4(4): relates to the temporary reintroduction of internal border control. -/
  internalBorderControl : Bool
  /-- Art. 4(5): its exclusive aim or effect is the control of goods. -/
  goodsOnly : Bool
  deriving Repr

/-- Art. 4(3) to (5): eligibility of a proposed action. -/
def Proposal.eligible (p : Proposal) : Bool :=
  !(p.action == .borderInfrastructure && p.atTemporaryExternalBorder) &&
    !p.internalBorderControl && !p.goodsOnly

/-- Art. 4(3): only Art. 4(1)(a) actions are excluded at temporary external borders;
    equipment there remains eligible (counterexample to a blanket exclusion). -/
theorem equipment_at_temporary_border_eligible :
    Proposal.eligible ⟨.operatingEquipment, true, false, false⟩ = true := rfl

/-- Art. 4(5): an action whose exclusive aim is the control of goods is never eligible. -/
theorem goods_only_ineligible (p : Proposal) (h : p.goodsOnly = true) :
    p.eligible = false := by
  simp [Proposal.eligible, h]

/-! ## Global resources (Art. 5) -/

/-- Art. 5(1): global resources EUR 2 760 million in current prices. -/
def globalResources : Nat := eur 2760000000

/-- Art. 5(3): the means through which the global resources are implemented. -/
inductive Means where
  /-- Art. 5(3)(a): national programmes (Arts. 9 and 12). -/
  | nationalProgrammes
  /-- Art. 5(3)(b): operating support (Art. 10). -/
  | operatingSupport
  /-- Art. 5(3)(c): Special Transit Scheme (Art. 11). -/
  | specialTransitScheme
  /-- Art. 5(3)(d): Union actions (Art. 13). -/
  | unionActions
  /-- Art. 5(3)(e): emergency assistance (Art. 14). -/
  | emergencyAssistance
  /-- Art. 5(3)(f): IT systems programme (Art. 15). -/
  | itSystems
  /-- Art. 5(3)(g) and Art. 16(1): technical assistance at the Commission's initiative. -/
  | commissionTechnicalAssistance
  /-- Art. 5(3)(g) and Art. 16(2): technical assistance at a Member State's initiative. -/
  | memberStateTechnicalAssistance
  deriving DecidableEq, Repr

/-- Art. 5(4): budget implementation methods under Regulation 966/2012, Art. 58(1). -/
inductive Management where
  /-- Point (a): direct management. -/
  | direct
  /-- Point (b): shared management. -/
  | shared
  /-- Point (c): indirect management. -/
  | indirect
  deriving DecidableEq, Repr

/-- Art. 5(4), first to fourth subparagraphs: the management methods allowed for each means;
    for the IT systems programme the method is set by the IT legislative acts (empty list). -/
def Means.management : Means → List Management
  | .unionActions | .emergencyAssistance | .commissionTechnicalAssistance => [.direct, .indirect]
  | .nationalProgrammes | .operatingSupport | .specialTransitScheme => [.shared]
  | .memberStateTechnicalAssistance => [.shared]
  | .itSystems => []

/-- Art. 5(4), third subparagraph: the budget allocated to the Schengen associated countries is
    implemented under indirect management (Art. 58(1)(c)(i) of Regulation 966/2012). -/
def associatedCountryManagement : Management := .indirect

/-- Art. 5(5): the four envelopes of the global resources. -/
inductive Envelope where
  /-- Art. 5(5)(a): national programmes. -/
  | nationalProgrammes
  /-- Art. 5(5)(b): IT systems. -/
  | itSystems
  /-- Art. 5(5)(c): Special Transit Scheme. -/
  | specialTransit
  /-- Art. 5(5)(d): Union actions, emergency assistance, Commission technical assistance. -/
  | commissionInitiative
  deriving DecidableEq, Repr

/-- Art. 5(5): the amount of each envelope, in cents. -/
def Envelope.amount : Envelope → Nat
  | .nationalProgrammes => eur 1551000000
  | .itSystems => eur 791000000
  | .specialTransit => eur 154000000
  | .commissionInitiative => eur 264000000

/-- Art. 5(5): the envelopes in the order of the text. -/
def envelopes : List Envelope := [.nationalProgrammes, .itSystems, .specialTransit,
  .commissionInitiative]

/-- Art. 5(1) and (5): the envelopes add up exactly to the global resources. -/
theorem split_sum : (envelopes.map Envelope.amount).sum = globalResources := by decide

/-- Art. 5(5)(d): at least 30 % of the EUR 264 million go to Union actions. -/
def unionActionsFloorBp : Nat := 3000

/-- Art. 5(5)(d): a use of the Commission envelope. -/
structure CommissionUse where
  /-- Union actions (Art. 13), in cents. -/
  unionActions : Nat
  /-- Emergency assistance (Art. 14), in cents. -/
  emergency : Nat
  /-- Technical assistance at the Commission's initiative (Art. 16(1)), in cents. -/
  technical : Nat
  deriving Repr

/-- Art. 5(5)(d): the use stays within EUR 264 million and gives Union actions at least 30 %
    of it (Assumption 4). -/
def CommissionUse.complies (u : CommissionUse) : Bool :=
  decide (u.unionActions + u.emergency + u.technical ≤ Envelope.commissionInitiative.amount) &&
    decide (Envelope.commissionInitiative.amount * unionActionsFloorBp ≤ u.unionActions * 10000)

/-- Art. 5(5)(d): the floor for Union actions is EUR 79,2 million. -/
theorem unionActions_floor :
    bpOf Envelope.commissionInitiative.amount unionActionsFloorBp = eur 79200000 := by decide

/-- Art. 5(5)(d): a compliant use leaves at most 70 % for emergency and technical
    assistance. -/
theorem commission_use_rest (u : CommissionUse) (h : u.complies = true) :
    (u.emergency + u.technical) * 10000 ≤ Envelope.commissionInitiative.amount * 7000 := by
  simp only [CommissionUse.complies, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [Envelope.amount, eur, unionActionsFloorBp] at *
  omega

/-- Art. 5(5)(b), second subparagraph: where the IT amount is not allocated or spent, the
    Commission reallocates it by delegated act to these destinations. -/
inductive ReallocationTarget where
  /-- Art. 6(1)(b): specific actions. -/
  | specificActions
  /-- Art. 6(1)(c): mid-term review allocation. -/
  | midTermReview
  /-- Art. 5(5)(d): Union actions, emergency and technical assistance. -/
  | commissionInitiative
  deriving DecidableEq, Repr

/-- Art. 5(5)(b): the permitted reallocation destinations. -/
def reallocationTargets : List ReallocationTarget :=
  [.specificActions, .midTermReview, .commissionInitiative]

/-- Art. 5(7), third subparagraph: contributions of the Schengen associated countries are added
    to the global resources. -/
def totalResources (associatedContributions : Nat) : Nat :=
  globalResources + associatedContributions

/-! ## Allocations to the Member States (Art. 6) -/

/-- Art. 6(1): the three indicative parts of the national-programme envelope. -/
inductive NationalPart where
  /-- Art. 6(1)(a): basic amounts, Annex I. -/
  | basic
  /-- Art. 6(1)(b): specific actions, Art. 7. -/
  | specificActions
  /-- Art. 6(1)(c): mid-term review from budget year 2018, Art. 8. -/
  | midTerm
  deriving DecidableEq, Repr

/-- Art. 6(1): the amount of each part, in cents. -/
def NationalPart.amount : NationalPart → Nat
  | .basic => eur 1276000000
  | .specificActions => eur 147000000
  | .midTerm => eur 128000000

/-- Art. 6(1): the parts in the order of the text. -/
def nationalParts : List NationalPart := [.basic, .specificActions, .midTerm]

/-- Art. 6(1) and Art. 5(5)(a): the three parts add up exactly to EUR 1 551 million. -/
theorem national_split_sum :
    (nationalParts.map NationalPart.amount).sum = Envelope.nationalProgrammes.amount := by
  decide

/-- Art. 6(1)(c) and (4): the mid-term amount, as adjusted by delegated act if any. -/
def midTermAmount (adjusted : Option Nat) : Nat := adjusted.getD NationalPart.midTerm.amount

/-- Art. 6(3a), inserted by Regulation 2018/1240: additional allocation for ETIAS during its
    development phase, devoted entirely to ETIAS (Assumption 5). -/
def etiasAdditional : Nat := eur 96500000

/-- Art. 6(2): how a Member State uses its Annex I basic amount. -/
structure BasicUse where
  /-- The Annex I basic amount, in cents. -/
  basic : Nat
  /-- Actions under Art. 9(2)(a) (Eurosur). -/
  eurosur : Nat
  /-- Actions under Art. 9(2)(b) (national capacity). -/
  capacity : Nat
  /-- Actions under Art. 9(2)(c) to (f), together. -/
  cooperation : Nat
  /-- Art. 6(2), second subparagraph: an explanation in the national programme, accepted by
      the Commission. -/
  explanationAccepted : Bool
  deriving Repr

/-- Art. 6(2)(a) to (c): the minimum percentages 10 %, 25 % and 5 % are met. -/
def BasicUse.meetsFloors (u : BasicUse) : Bool :=
  decide (u.basic * 1000 ≤ u.eurosur * 10000) && decide (u.basic * 2500 ≤ u.capacity * 10000) &&
    decide (u.basic * 500 ≤ u.cooperation * 10000)

/-- Art. 6(2): the floors are met or the departure is explained. -/
def BasicUse.complies (u : BasicUse) : Bool := u.meetsFloors || u.explanationAccepted

/-- Art. 6(2): the floors together take at most 40 % of the basic amount, so they can always
    be met by a programme that spends its basic amount. -/
theorem floors_total_bp : 1000 + 2500 + 500 = 4000 := rfl

/-- Art. 6(2), second subparagraph: a programme below the floors complies if explained
    (non-vacuity of the derogation). -/
theorem explained_departure :
    BasicUse.complies ⟨eur 10000000, 0, eur 10000000, 0, true⟩ = true ∧
    BasicUse.complies ⟨eur 10000000, 0, eur 10000000, 0, false⟩ = false := by decide

/-- Art. 6(5): whether a Member State gets a national-programme allocation; a State acceding in
    2012-2020 gets none while it benefits from the temporary Schengen instrument. -/
def receivesAllocation (accessionYear : Option Nat) (temporaryInstrument : Bool) : Bool :=
  match accessionYear with
  | some y => !(2012 ≤ y && y ≤ 2020 && temporaryInstrument)
  | none => true

/-! ## Annex I: basic amounts -/

/-- Annex I: the Member States and associated states listed. -/
inductive State where
  | AT | BE | BG | CH | CY | CZ | DE | DK | EE | ES | FI | FR | GR | HR | HU | IE | IS | IT
  | LI | LT | LU | LV | MT | NL | NO | PL | PT | RO | SE | SI | SK | UK
  deriving DecidableEq, Repr

/-- Annex I: the rows in the order of the table. -/
def states : List State := [.AT, .BE, .BG, .CH, .CY, .CZ, .DE, .DK, .EE, .ES, .FI, .FR, .GR,
  .HR, .HU, .IE, .IS, .IT, .LI, .LT, .LU, .LV, .MT, .NL, .NO, .PL, .PT, .RO, .SE, .SI, .SK, .UK]

/-- Annex I: every listed State is in `states`. -/
theorem states_complete (s : State) : s ∈ states := by cases s <;> decide

/-- Annex I: a row of the table, in euro (not cents), as printed. -/
structure Row where
  /-- Column "Minimum amount". -/
  minimum : Nat
  /-- Column "Fixed part distributed on basis of 2010-2012 average". -/
  fixed : Nat
  /-- Column "% 2010-2012 with Croatia", in thousandths of a percent. -/
  pctMilli : Nat
  /-- Column "TOTAL". -/
  total : Nat
  deriving Repr

/-- Annex I: the table; Ireland and the United Kingdom have no amounts. -/
def annexI : State → Option Row
  | .AT => some ⟨5000000, 9162727, 828, 14162727⟩
  | .BE => some ⟨5000000, 12519321, 1131, 17519321⟩
  | .BG => some ⟨5000000, 35366130, 3196, 40366130⟩
  | .CH => some ⟨5000000, 13920284, 1258, 18920284⟩
  | .CY => some ⟨15000000, 19507030, 1763, 34507030⟩
  | .CZ => some ⟨5000000, 9381484, 848, 14381484⟩
  | .DE => some ⟨5000000, 46753437, 4225, 51753437⟩
  | .DK => some ⟨5000000, 5322133, 481, 10322133⟩
  | .EE => some ⟨5000000, 16781752, 1516, 21781752⟩
  | .ES => some ⟨5000000, 190366875, 17201, 195366875⟩
  | .FI => some ⟨5000000, 31934528, 2886, 36934528⟩
  | .FR => some ⟨5000000, 79999342, 7229, 84999342⟩
  | .GR => some ⟨5000000, 161814388, 14621, 166814388⟩
  | .HR => some ⟨4285714, 31324057, 2830, 35609771⟩
  | .HU => some ⟨5000000, 35829197, 3237, 40829197⟩
  | .IE => none
  | .IS => some ⟨5000000, 326980, 30, 5326980⟩
  | .IT => some ⟨5000000, 151306897, 13672, 156306897⟩
  | .LI => some ⟨5000000, 0, 0, 5000000⟩
  | .LT => some ⟨5000000, 19704873, 1780, 24704873⟩
  | .LU => some ⟨5000000, 400129, 36, 5400129⟩
  | .LV => some ⟨5000000, 10521704, 951, 15521704⟩
  | .MT => some ⟨15000000, 38098597, 3442, 53098597⟩
  | .NL => some ⟨5000000, 25609543, 2314, 30609543⟩
  | .NO => some ⟨5000000, 9317819, 842, 14317819⟩
  | .PL => some ⟨5000000, 44113133, 3986, 49113133⟩
  | .PT => some ⟨5000000, 13900023, 1256, 18900023⟩
  | .RO => some ⟨5000000, 56151568, 5074, 61151568⟩
  | .SE => some ⟨5000000, 6518706, 589, 11518706⟩
  | .SI => some ⟨5000000, 25669103, 2319, 30669103⟩
  | .SK => some ⟨5000000, 5092525, 460, 10092525⟩
  | .UK => none

/-- Annex I: the printed column totals (euro; percentages in thousandths). -/
def printedMinimumTotal : Nat := 169285714
/-- Annex I: printed total of the fixed parts. -/
def printedFixedTotal : Nat := 1106714286
/-- Annex I: printed grand total, equal to Art. 6(1)(a). -/
def printedTotal : Nat := 1276000000

/-- Annex I: a column summed over the rows. -/
def columnSum (f : Row → Nat) : Nat :=
  (states.map fun s => (annexI s).elim 0 f).sum

/-- Annex I: the basic amount of a State for its national programme, in cents (zero for
    Ireland and the United Kingdom). -/
def basicAmount (s : State) : Nat := eur ((annexI s).elim 0 Row.total)

/-- Annex I: every printed row total is minimum plus fixed part. -/
theorem row_totals (s : State) :
    ((annexI s).elim true fun r => r.minimum + r.fixed == r.total) = true := by
  cases s <;> decide

/-- Annex I: the minimum column adds up to the printed EUR 169 285 714. -/
theorem minimum_sum : columnSum Row.minimum = printedMinimumTotal := by decide

/-- Annex I: the fixed parts add up to EUR 1 106 714 285, one euro below the printed total. -/
theorem fixed_sum : columnSum Row.fixed = printedFixedTotal - 1 := by decide

/-- Annex I: the rows add up to EUR 1 275 999 999, one euro below the printed total and the
    Art. 6(1)(a) amount. -/
theorem total_sum : columnSum Row.total = printedTotal - 1 ∧
    eur printedTotal = NationalPart.basic.amount := by decide

/-- Annex I: the percentages add up to 100,001 %. -/
theorem pct_sum : columnSum Row.pctMilli = 100001 := by decide

/-- Annex I: each percentage is the fixed part over the printed fixed total, rounded to the
    nearest thousandth of a percent. -/
theorem pct_rounded (s : State) :
    ((annexI s).elim true fun r =>
      decide ((2 * r.pctMilli) * printedFixedTotal ≤ 200000 * r.fixed + printedFixedTotal) &&
      decide (200000 * r.fixed < (2 * r.pctMilli + 1) * printedFixedTotal)) = true := by
  cases s <;> decide

/-- Annex I: Cyprus and Malta get the higher minimum of EUR 15 000 000, Croatia a reduced
    minimum of EUR 4 285 714. -/
theorem special_minimums :
    (annexI .CY).map Row.minimum = some 15000000 ∧ (annexI .MT).map Row.minimum = some 15000000 ∧
    (annexI .HR).map Row.minimum = some 4285714 := by decide

/-- Annex I: Spain has the largest basic amount. -/
theorem spain_largest (s : State) : basicAmount s ≤ basicAmount .ES := by
  cases s <;> decide

/-! ## Specific actions (Art. 7 and Annex II) -/

/-- Annex II: the specific actions (point 3 added by Delegated Regulation 2020/446). -/
inductive SpecificAction where
  /-- Annex II, point 1: consular cooperation between at least two Member States. -/
  | consularCooperation
  /-- Annex II, point 2: transport and equipment put at the disposal of Frontex. -/
  | frontexEquipment
  /-- Annex II, point 3: border control in areas under high migratory pressure, hotspots. -/
  | highPressureBorderControl
  deriving DecidableEq, Repr

/-- Art. 7(1): an additional amount for a specific action is available only if earmarked in the
    national programme. -/
def specificAmountAvailable (earmarked : Bool) (_ : SpecificAction) : Bool := earmarked

/-! ## Mid-term review (Art. 8) -/

/-- Art. 8(1): deadline for the Commission's assessment and its invitation (Art. 8(6)). -/
def midTermDeadline : Date := ⟨2017, 6, 1⟩

/-- Art. 8(1): the border categories. -/
inductive BorderCategory where
  /-- Art. 8(1)(a). -/
  | maritime
  /-- Art. 8(1)(b). -/
  | land
  /-- Art. 8(1)(c). -/
  | airports
  deriving DecidableEq, Repr

/-- Art. 8(1): the weight of each category, in basis points. -/
def BorderCategory.weightBp : BorderCategory → Nat
  | .maritime => 4500
  | .land => 3800
  | .airports => 1700

/-- Art. 8(1): the weights add up to 100 %. -/
theorem weights_sum :
    BorderCategory.maritime.weightBp + BorderCategory.land.weightBp +
      BorderCategory.airports.weightBp = 10000 := rfl

/-- Art. 8(2): threat levels. -/
inductive ThreatLevel where
  | minimum | normal | medium | high
  deriving DecidableEq, Repr

/-- Art. 8(2)(a) to (d): coefficients 0,5, 1, 3 and 5, doubled (Assumption 6). -/
def ThreatLevel.coeff2 : ThreatLevel → Nat
  | .minimum => 1
  | .normal => 2
  | .medium => 6
  | .high => 10

/-- Art. 8(2): the order of the threat levels. -/
def ThreatLevel.rank : ThreatLevel → Nat
  | .minimum => 0
  | .normal => 1
  | .medium => 2
  | .high => 3

/-- Art. 8(2): a higher threat level has a strictly higher coefficient. -/
theorem coeff_strict_mono (a b : ThreatLevel) (h : a.rank < b.rank) : a.coeff2 < b.coeff2 := by
  cases a <;> cases b <;> simp_all [ThreatLevel.rank, ThreatLevel.coeff2]

/-- Art. 8(2): a section of the external maritime or land border. -/
structure Section where
  /-- The Member State. -/
  state : State
  /-- `true` for maritime, `false` for land. -/
  maritime : Bool
  /-- Length in km. -/
  lengthKm : Nat
  /-- Threat level determined by the Commission (Art. 8(4)). -/
  threat : ThreatLevel
  deriving Repr

/-- Art. 8(2): weight of a section, length times (doubled) coefficient. -/
def Section.weight (s : Section) : Nat := s.lengthKm * s.threat.coeff2

/-- Helper for Art. 8: the share `w / W` of `pot`, rounded down (zero if `W = 0`). -/
def share (pot w W : Nat) : Nat := if W = 0 then 0 else pot * w / W

/-- Helper for Art. 8: a share never exceeds the pot. -/
theorem share_le (pot : Nat) {w W : Nat} (h : w ≤ W) : share pot w W ≤ pot := by
  unfold share
  split
  · omega
  · apply Nat.div_le_of_le_mul
    have := Nat.mul_le_mul (Nat.le_refl pot) h
    rw [Nat.mul_comm W pot]; exact this

/-- Helper for Art. 8: a share is monotone in the weight. -/
theorem share_mono (pot W : Nat) {w w' : Nat} (h : w ≤ w') : share pot w W ≤ share pot w' W := by
  unfold share
  split
  · omega
  · exact Nat.div_le_div_right (Nat.mul_le_mul (Nat.le_refl pot) h)

/-- Art. 8(2): total weight of the sections of a category, for one State or all. -/
def categoryWeight (secs : List Section) (maritime : Bool) (st : Option State) : Nat :=
  ((secs.filter fun s => s.maritime == maritime &&
      (match st with | some x => s.state == x | none => true)).map Section.weight).sum

/-- Art. 8(1) and (2): a State's share of the maritime or land part of the mid-term amount. -/
def borderShare (pot : Nat) (secs : List Section) (maritime : Bool) (st : State) : Nat :=
  share (bpOf pot (if maritime then BorderCategory.maritime.weightBp
    else BorderCategory.land.weightBp)) (categoryWeight secs maritime (some st))
    (categoryWeight secs maritime none)

/-- Art. 8(3): airport figures of a State and of all States. -/
structure AirportData where
  /-- Art. 8(3)(a): persons crossing the external borders at the State's airports. -/
  crossings : Nat
  /-- Art. 8(3)(a): total for all States. -/
  totalCrossings : Nat
  /-- Art. 8(3)(b): third-country nationals refused entry. -/
  refusals : Nat
  /-- Art. 8(3)(b): total for all States. -/
  totalRefusals : Nat
  deriving Repr

/-- Art. 8(1)(c) and (3): a State's share of the airport part, 50 % on crossings and 50 % on
    refusals. -/
def airportShare (pot : Nat) (d : AirportData) : Nat :=
  share (bpOf (bpOf pot BorderCategory.airports.weightBp) 5000) d.crossings d.totalCrossings +
    share (bpOf (bpOf pot BorderCategory.airports.weightBp) 5000) d.refusals d.totalRefusals

/-- Art. 8(3): the airport share never exceeds the airport part of the pot. -/
theorem airportShare_le (pot : Nat) (d : AirportData) (h1 : d.crossings ≤ d.totalCrossings)
    (h2 : d.refusals ≤ d.totalRefusals) :
    airportShare pot d ≤ 2 * bpOf (bpOf pot BorderCategory.airports.weightBp) 5000 := by
  unfold airportShare
  have := share_le (bpOf (bpOf pot BorderCategory.airports.weightBp) 5000) h1
  have := share_le (bpOf (bpOf pot BorderCategory.airports.weightBp) 5000) h2
  omega

/-- Art. 8(5)(b): the line used as the external maritime border. -/
inductive MaritimeLimit where
  /-- Outer limit of the territorial sea (UNCLOS Arts. 4 to 16). -/
  | territorialSea
  /-- Outer limit of high threat areas, where long range operations are regular. -/
  | highThreatAreas
  deriving DecidableEq, Repr

/-- Art. 8(5)(b): the maritime limit depends on regular long range operations. -/
def maritimeLimit (regularLongRangeOperations : Bool) : MaritimeLimit :=
  if regularLongRangeOperations then .highThreatAreas else .territorialSea

/-- Art. 8(5)(a): the Green Line in Cyprus counts as a land border for the distribution. -/
def greenLineCounts (protocol10Applies : Bool) : Bool := protocol10Applies

/-! ## National programmes (Art. 9) -/

/-- Art. 9(2)(a) to (h): national programme objectives. -/
inductive ProgrammeObjective where
  | a | b | c | d | e | f | g | h
  deriving DecidableEq, Repr

/-- Art. 6(2): the floor group to which an Art. 9(2) objective belongs (none for (g) and (h)). -/
def ProgrammeObjective.floorBp : ProgrammeObjective → Option Nat
  | .a => some 1000
  | .b => some 2500
  | .c | .d | .e | .f => some 500
  | .g | .h => none

/-- Art. 9(1): the programmes under this Regulation and Regulation 513/2014 are proposed as one
    single programme for the Fund. -/
def singleProgramme : Bool := true

/-- Art. 9(4): the Commission consults Frontex on the draft national programmes. -/
def frontexConsulted : Bool := true

/-! ## Operating support (Art. 10 and Annex III) -/

/-- Art. 10(1): operating support at most 40 % of the national programme allocation. -/
def operatingSupportCapBp : Nat := 4000

/-- Art. 10(1): the amount of operating support is within the 40 % ceiling (Assumption 3). -/
def withinOperatingCap (allocation os : Nat) : Bool :=
  decide (os * 10000 ≤ allocation * operatingSupportCapBp)

/-- Art. 10(2): the three conditions for operating support. -/
structure OperatingConditions where
  /-- Art. 10(2)(a): compliance with the Union acquis on borders and visas. -/
  acquis : Bool
  /-- Art. 10(2)(b): compliance with the objectives of the national programme. -/
  programmeObjectives : Bool
  /-- Art. 10(2)(c): compliance with common Union standards. -/
  commonStandards : Bool
  deriving Repr

/-- Art. 10(1) and (2): operating support may be provided. -/
def operatingSupportAllowed (c : OperatingConditions) (allocation os : Nat) : Bool :=
  c.acquis && c.programmeObjectives && c.commonStandards && withinOperatingCap allocation os

/-- Art. 10(1): operating support never exceeds the allocation. -/
theorem operating_le_allocation (a os : Nat) (h : withinOperatingCap a os = true) : os ≤ a := by
  unfold withinOperatingCap operatingSupportCapBp at h
  have h' := of_decide_eq_true h
  omega

/-- Art. 10(1): the ceiling grows with the allocation. -/
theorem operating_cap_mono {a b os : Nat} (hab : a ≤ b) (h : withinOperatingCap a os = true) :
    withinOperatingCap b os = true := by
  unfold withinOperatingCap at *
  exact decide_eq_true (Nat.le_trans (of_decide_eq_true h)
    (Nat.mul_le_mul_right operatingSupportCapBp hab))

/-- Art. 10(1): 40 % is allowed, 40 % plus one cent is not. -/
theorem operating_cap_tight :
    withinOperatingCap (eur 100) (eur 40) = true ∧
    withinOperatingCap (eur 100) (eur 40 + 1) = false := by decide

/-- Annex III: the three objectives of operating support. -/
inductive OperatingObjective where
  /-- Objective 1: border checks and surveillance. -/
  | borders
  /-- Objective 2: common visa policy and consular cooperation. -/
  | visas
  /-- Objective 3: secure IT systems. -/
  | itSystems
  deriving DecidableEq, Repr

/-- Annex III: cost items. -/
inductive CostItem where
  | operations
  | staff
  | services
  | equipment
  | realEstate
  | itOperationalManagement
  | communicationSecurity
  | securePremises
  deriving DecidableEq, Repr

/-- Annex III: the cost items under each objective (Assumption 8). -/
def OperatingObjective.items : OperatingObjective → List CostItem
  | .borders => [.operations, .staff, .services, .equipment, .realEstate]
  | .visas => [.operations, .staff, .services, .equipment, .realEstate]
  | .itSystems => [.itOperationalManagement, .staff, .services, .communicationSecurity,
      .equipment, .securePremises]

/-- Art. 10(4) and Annex III: an item of expenditure qualifies for operating support. -/
def operatingItemEligible (o : OperatingObjective) (i : CostItem) : Bool := o.items.contains i

/-- Annex III: real estate depreciation is not an item for the IT objective (rental of secure
    premises is). -/
theorem it_no_real_estate : operatingItemEligible .itSystems .realEstate = false := by decide

/-! ## Special Transit Scheme (Art. 11) -/

/-- Art. 11(2) and Art. 5(5)(c): ceiling of EUR 154 million for 2014-2020. -/
def stsCap : Nat := Envelope.specialTransit.amount

/-- Art. 11(3): types of additional cost. -/
inductive StsCost where
  /-- Art. 11(3)(a): investment in infrastructures. -/
  | infrastructure
  /-- Art. 11(3)(b): training of staff. -/
  | training
  /-- Art. 11(3)(c): additional operational costs, including salaries. -/
  | operational
  /-- Art. 11(3), first subparagraph: costs generated by issuing visas (not additional). -/
  | visaIssuing
  deriving DecidableEq, Repr

/-- Art. 11(3): only the three listed types of additional cost are eligible. -/
def StsCost.eligible : StsCost → Bool
  | .visaIssuing => false
  | _ => true

/-- Art. 11(4): foregone fees, the number of facilitated transit documents times the visa fee
    under the EC-Russia agreement (an input, Assumption 9). -/
def foregoneFees (documents feePerVisa : Nat) : Nat := documents * feePerVisa

/-- Art. 11(1) and (2): the Special Transit Scheme support for a claim, given what has already
    been paid in the period; only Lithuania benefits. -/
def stsSupport (st : State) (claimed alreadyPaid : Nat) : Nat :=
  if st = .LT then min claimed (stsCap - alreadyPaid) else 0

/-- Art. 11(2): other Member States get nothing under the Scheme. -/
theorem sts_only_lithuania (st : State) (h : st ≠ .LT) (c p : Nat) : stsSupport st c p = 0 := by
  simp [stsSupport, h]

/-- Art. 11(2): cumulative support never exceeds EUR 154 million. -/
theorem sts_cumulative_le (st : State) (c p : Nat) (hp : p ≤ stsCap) :
    p + stsSupport st c p ≤ stsCap := by
  unfold stsSupport
  split
  · rw [Nat.min_def]; split <;> omega
  · omega

/-- Art. 11(2): support grows with the claim. -/
theorem sts_mono (st : State) {c c' : Nat} (p : Nat) (h : c ≤ c') :
    stsSupport st c p ≤ stsSupport st c' p := by
  unfold stsSupport
  split
  · rw [Nat.min_def, Nat.min_def]; split <;> split <;> omega
  · omega

/-! ## Union actions, emergency assistance, IT systems (Arts. 13 to 15) -/

/-- Art. 13(2)(a) to (j): objectives of Union actions. -/
inductive UnionActionObjective where
  | a | b | c | d | e | f | g | h | i | j
  deriving DecidableEq, Repr

/-- Art. 13(2): the ten objectives. -/
def unionActionObjectives : List UnionActionObjective := [.a, .b, .c, .d, .e, .f, .g, .h, .i, .j]

/-- Art. 15, first subparagraph: the IT systems programme runs only once the Union legislative
    acts defining the systems are adopted. -/
def itProgrammeMayRun (legislativeActsAdopted : Bool) : Bool := legislativeActsAdopted

/-! ## Technical assistance (Art. 16) -/

/-- Art. 16(1): Commission technical assistance, up to EUR 1,7 million a year. -/
def commissionTaAnnualCap : Nat := eur 1700000

/-- Art. 16(1): Commission technical assistance over the seven years 2014-2020 stays within
    EUR 11,9 million, well inside the Art. 5(5)(d) envelope. -/
theorem commission_ta_period :
    7 * commissionTaAnnualCap = eur 11900000 ∧
    7 * commissionTaAnnualCap ≤ Envelope.commissionInitiative.amount := by decide

/-- Art. 16(2): Member State technical assistance at most 5 % of its total allocation plus
    EUR 500 000 for 2014-2020. -/
def memberStateTaCap (allocation : Nat) : Nat := bpOf allocation 500 + eur 500000

/-- Art. 16(2): the ceiling grows with the allocation. -/
theorem memberStateTaCap_mono {a b : Nat} (h : a ≤ b) : memberStateTaCap a ≤ memberStateTaCap b := by
  unfold memberStateTaCap bpOf
  have := Nat.div_le_div_right (c := 10000) (Nat.mul_le_mul_right 500 h)
  omega

/-! ## Co-financing (Regulation 514/2014, Art. 16, applied by Art. 19) -/

/-- Regulation 514/2014, Art. 16, and Arts. 10(4) and 11(2) of this Regulation: kinds of
    support for the co-financing ceiling. -/
inductive Support where
  /-- Regulation 514/2014, Art. 16(3): ordinary project. -/
  | standard
  /-- Regulation 514/2014, Art. 16(4): specific actions (Annex II, Art. 8(6); Assumption 11). -/
  | specificAction
  /-- Regulation 514/2014, Art. 16(5): exceptional duly justified circumstances. -/
  | exceptional
  /-- Regulation 514/2014, Art. 16(6): technical assistance at a Member State's initiative. -/
  | memberStateTechnicalAssistance
  /-- Art. 10(4): operating support, full reimbursement. -/
  | operatingSupport
  /-- Art. 11(2): Special Transit Scheme, additional operating support (Assumption 10). -/
  | specialTransit
  deriving DecidableEq, Repr

/-- Regulation 514/2014, Art. 16(3) to (6), and Art. 10(4): maximum Union contribution in
    basis points of total eligible expenditure. -/
def Support.maxRateBp : Support → Nat
  | .standard => 7500
  | .specificAction => 9000
  | .exceptional => 9000
  | .memberStateTechnicalAssistance => 10000
  | .operatingSupport => 10000
  | .specialTransit => 10000

/-- Regulation 514/2014, Art. 16: the maximum Union contribution to a project. -/
def maxContribution (k : Support) (eligible : Nat) : Nat := bpOf eligible k.maxRateBp

/-- Regulation 514/2014, Art. 16: no ceiling exceeds 100 %, and the ordinary rate is the
    lowest. -/
theorem rates_bounded (k : Support) :
    k.maxRateBp ≤ 10000 ∧ Support.standard.maxRateBp ≤ k.maxRateBp := by
  cases k <;> decide

/-- Regulation 514/2014, Art. 16: the Union contribution never exceeds the eligible cost. -/
theorem contribution_le (k : Support) (x : Nat) : maxContribution k x ≤ x := by
  unfold maxContribution bpOf
  have := (rates_bounded k).1
  apply Nat.div_le_of_le_mul
  have := Nat.mul_le_mul (Nat.le_refl x) this
  omega

/-! ## Delegated acts (Art. 17) -/

/-- Art. 17(2): start of the delegation, 21 May 2014. -/
def delegationStart : Date := ⟨2014, 5, 21⟩

/-- Art. 17(2): the delegation starts on the day of entry into force (Art. 23). -/
theorem delegationStart_eq : delegationStart = entryIntoForce := entryIntoForce_eq.symm

/-- Art. 17(2): end of the seven-year period (Assumption 7). -/
def delegationEnd : Date := delegationStart.addMonths 84

/-- Art. 17(2): the Commission's report, nine months before the end. -/
def delegationReportDue : Date := delegationStart.addMonths 75

/-- Art. 17(2): last day for opposing the tacit extension, three months before the end. -/
def oppositionDeadline : Date := delegationStart.addMonths 81

/-- Art. 17(2): end of the tacit three-year extension. -/
def extendedEnd : Date := delegationStart.addMonths 120

/-- Art. 17(2) and (3): the delegation is in force on a date, unless revoked. -/
def delegationInForce (d : Date) (extensionOpposed revoked : Bool) : Bool :=
  !revoked && decide (delegationStart ≤ d) &&
    (decide (d < delegationEnd) || (!extensionOpposed && decide (d < extendedEnd)))

/-- Art. 17(2): the dates of the delegation in order. -/
theorem delegation_dates :
    delegationEnd = ⟨2021, 5, 21⟩ ∧ delegationReportDue = ⟨2020, 8, 21⟩ ∧
    oppositionDeadline = ⟨2021, 2, 21⟩ ∧ extendedEnd = ⟨2024, 5, 21⟩ := by decide

/-- Art. 17(2): report, opposition deadline, end and extended end follow each other. -/
theorem delegation_order :
    delegationReportDue < oppositionDeadline ∧ oppositionDeadline < delegationEnd ∧
    delegationEnd < extendedEnd := by decide

/-- Art. 17(2): an opposed extension leaves the delegation only within the seven years. -/
theorem opposed_within_seven (d : Date) (h : delegationInForce d true false = true) :
    d < delegationEnd := by
  simp only [delegationInForce, Bool.not_false, Bool.true_and, Bool.not_true, Bool.false_and,
    Bool.or_false, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 17(3): a revocation takes effect the day after publication or on a later date it
    specifies. -/
def revocationEffective (publishedOn : Date) (laterDate : Option Date) : Date :=
  match laterDate with
  | some l => if publishedOn.addDays 1 ≤ l then l else publishedOn.addDays 1
  | none => publishedOn.addDays 1

/-- Art. 17(5): end of the objection period, two months after notification, extended by two
    months on request. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 17(5): a delegated act may enter into force on a date if no objection was expressed
    and either the period has expired or both institutions said they will not object. -/
def delegatedActMayEnterIntoForce (notified d : Date) (extended objected bothWaived : Bool) :
    Bool :=
  !objected && (bothWaived || decide (objectionEnd notified extended < d))

/-- Art. 17(5): the ordinary objection period ends no earlier than the notification date. -/
theorem objection_after_notification (n : Date) (hn : n.Valid) (e : Bool) :
    n ≤ objectionEnd n e :=
  Date.toDays_le_addMonths hn _

/-- Art. 17(5): illustration, a delegated act notified on 15 October 2019: the period ends on
    15 December 2019, or on 15 February 2020 if extended. -/
theorem objection_example :
    objectionEnd ⟨2019, 10, 15⟩ false = ⟨2019, 12, 15⟩ ∧
    objectionEnd ⟨2019, 10, 15⟩ true = ⟨2020, 2, 15⟩ := by decide

/-! ## Committee, repeal and transitional provisions (Arts. 18 to 21) -/

/-- Art. 18(2): the examination procedure, Art. 5 of Regulation 182/2011. -/
def committeeProcedureArticle : Nat := 5

/-- Art. 21(3): window of commitments subject to automatic decommitment. -/
def decommitWindowStart : Date := ⟨2011, 1, 1⟩
/-- Art. 21(3): end of the window. -/
def decommitWindowEnd : Date := ⟨2014, 12, 31⟩
/-- Art. 21(3): automatic decommitment by 31 December 2017. -/
def decommitDeadline : Date := ⟨2017, 12, 31⟩
/-- Art. 21(2): measures under Decision 574/2007/EC adopted before 20 May 2014. -/
def measuresCutoff : Date := ⟨2014, 5, 20⟩
/-- Art. 21(5): Member State evaluation report for 2011-2013 by 30 June 2015. -/
def memberStateReportDue : Date := ⟨2015, 6, 30⟩
/-- Art. 21(6): Commission ex-post evaluation report for 2011-2013 by 31 December 2015. -/
def commissionReportDue : Date := ⟨2015, 12, 31⟩

/-- Art. 21(3) and (4): the amount automatically decommitted for a co-financing commitment
    approved on `approved`, with the closure documents sent in time or not; amounts suspended
    by legal proceedings are disregarded. -/
def autoDecommitted (approved : Date) (documentsInTime : Bool) (committed suspended : Nat) :
    Nat :=
  if decide (decommitWindowStart ≤ approved) && decide (approved ≤ decommitWindowEnd) &&
      !documentsInTime then committed - suspended else 0

/-- Art. 21(3): never more than the committed amount is decommitted. -/
theorem autoDecommitted_le (a : Date) (b : Bool) (c s : Nat) : autoDecommitted a b c s ≤ c := by
  unfold autoDecommitted
  split <;> omega

/-- Art. 21: the transitional deadlines in order. -/
theorem transitional_order :
    memberStateReportDue < commissionReportDue ∧ commissionReportDue < decommitDeadline ∧
    measuresCutoff < entryIntoForce := by decide

end EuLaw.Programmes.ISFBorders
