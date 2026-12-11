import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Population2026
import EuLawLean.Programmes.CERV
import EuLawLean.Banking.EBA

/-!
# Horizon Europe: Regulation (EU) 2021/695

Regulation (EU) 2021/695 of the European Parliament and of the Council of 28 April 2021
establishing Horizon Europe, the Framework Programme for Research and Innovation, laying down its
rules for participation and dissemination, and repealing Regulations (EU) No 1290/2013 and (EU)
No 1291/2013, OJ L 170, 12.5.2021, p. 1, ELI <http://data.europa.eu/eli/reg/2021/695/oj>.

Version used: consolidated text 02021R0695-20251224, retrieved from CELLAR. It includes the three
amending acts recorded by CELLAR, none of which is dated after it:

* M1, Regulation (EU) 2024/795 (STEP), OJ L 29.2.2024: the consolidated text marks as worded by
  it Art. 12(1), Art. 48(1), second subparagraph, points (c) and (d), and the crowding-in
  subparagraph of Art. 48(1);
* M2, Regulation (EU) 2025/2653, OJ L 22.12.2025: it added Art. 46(4a) and Art. 48(1a); the
  consolidated text marks as worded by it the two derogations from Art. 7(1) in Art. 48(1) and
  Art. 48(2) (critical defence technologies, Ukraine and EEA members associated to Horizon
  Europe);
* M3, Regulation (EU) 2025/2005, OJ L 23.12.2025: added Art. 57(3) (InnovFin guarantee for
  InvestEU combinations).

The pre-STEP wording of Art. 12(1) was not read in this run: only the amount in force is modelled.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(17): the 15 widening Member States; Art. 2(20): small mid-cap, not an SME, up to 499
  employees.
* Art. 4(1): four parts and fifteen components for the specific programme and the EIT.
* Art. 7(1): no transfers between the civil envelope (specific programme and EIT) and the defence
  research envelope; Art. 7(10): at least 35 % of expenditure to climate objectives.
* Art. 12(1): EUR 86 123 000 000 (specific programme of Art. 1(2)(a) and EIT) and
  EUR 9 453 000 000 (defence research programme of Art. 1(2)(c)), both in current prices, so
  EUR 95 576 000 000 together.
* Art. 12(2): indicative split; each part is the sum of its components and the four parts sum to
  EUR 86 123 000 000 (theorems `Part.components_sum`, `parts_sum`).
* Art. 12(3) and (4): additional EUR 3 000 000 000 in constant 2018 prices. The components of
  para. 4 sum to EUR 3 000 000 000, but Pillar II is stated as EUR 1 286 000 000 while its four
  components sum to EUR 1 285 000 000, so the four stated parts sum to EUR 3 001 000 000
  (theorems `topUp_components_sum`, `topUp_globalChallenges_mismatch`, `topUp_parts_sum`).
* Art. 12(5): deviation of up to 10 % from the amounts of para. 2, none for the JRC line and for
  the Widening part total; Art. 12(6): administrative expenses of indirect actions at most 5 %;
  Art. 12(7): appropriations beyond 2027; Art. 12(9): costs eligible from 1 January 2021.
* Art. 13(3): NextGenerationEU amounts split 25 % each to Health, Digital, Climate and the EIC.
* Art. 15(2) and (4): Seal of Excellence and cumulative funding (rules reused from CERV).
* Art. 16: association of third countries, criteria of para. 1(d), agreement conditions of
  para. 2 (reused from CERV), partial exclusion of para. 3.
* Art. 22(2) to (4) and (9): consortium of three independent entities in three different
  Member States or associated countries, at least one in a Member State; single entities for
  ERC frontier research, EIC, training and mobility and programme co-fund actions; coordination
  and support actions.
* Art. 23(1) and (2): funding eligibility.
* Art. 27(1) and (2): financial capacity verified only for coordinators requesting at least
  EUR 500 000, unless there are doubts.
* Art. 28(1) and (2): award criteria; ERC frontier research only excellence.
* Art. 30(3): evaluation review requested within 30 days.
* Art. 31: five months to inform, eight months to sign, shorter in the work programme, may be
  exceeded for ERC, missions, ethics or security scrutiny.
* Art. 34: up to 100 %; innovation actions 70 %, non-profit entities 100 %; programme co-fund
  at least 30 % and up to 70 % in justified cases.
* Art. 35(1): indirect costs at 25 % of direct costs minus subcontracting, financial support to
  third parties and unit costs or lump sums including indirect costs.
* Art. 36(5): certificate on the financial statements from EUR 325 000 claimed.
* Art. 37(3): mutual insurance mechanism contribution of 5 %, adjustable up to 8 %, never above
  the initial pre-financing.
* Art. 41(8): access requests for exploitation up to one year after the end of the action.
* Art. 47(2): additional Pathfinder grants of at most EUR 50 000.
* Art. 48(1), (2), (7) and (9): Accelerator support types, grant-only conditions (once, at most
  EUR 2 500 000), defence-technology eligibility, Seal of Excellence, 70 % cap.
* Arts. 56 to 58: repeal of Regulations 1290/2013 and 1291/2013 from 1 January 2021, transition,
  entry into force on 12 May 2021 and application from 1 January 2021.

## Corrections to the brief

* The overall EUR 95 576 000 000 of Art. 12(1) is the civil envelope plus the defence research
  programme of Art. 1(2)(c); it does not include NextGenerationEU. Art. 13 refers to the amounts
  of Art. 2(2)(a)(iv) of Regulation 2020/2094 without stating them, so the NextGenerationEU
  amount is an input here. The Art. 12(3) top-up is in constant 2018 prices and is not added.
* Time-to-grant is Art. 31, not Art. 42 (which concerns specific provisions on results).
* The single-entity exception of Art. 22(3) covers ERC frontier research, EIC, training and
  mobility (MSCA) and programme co-fund actions; coordination and support actions are in
  Art. 22(4).
* Art. 34(2)(b): programme co-fund actions are funded at least 30 % and, in justified cases, up to
  70 %.

## Units

Amounts are natural numbers of euro cents (`mEur m` is EUR m million); rates are basis points.
Divisions round down.

## Assumptions

* Art. 22(2): the two "other" entities must also be in countries different from the first
  entity's, so that three different countries are needed; independence is modelled by a control
  group (entities in the same group are not independent of each other).
* Art. 22(9): an entity deemed established in "a Member State other than" those of the others
  counts as a Member State entity in a country of its own, also with respect to another such
  entity.
* Art. 22(4): each entity of a coordination and support action is in a Member State or associated
  country, or the case is exceptional (one input for the whole action).
* Art. 12(5): the 10 % margin applies to every amount of para. 2, both components and parts,
  compared with the cumulative amounts actually allocated over the period.
* Art. 31: the five- and eight-month periods are computed under Regulation 1182/71 (Art. 3(2)(c)
  and Art. 3(4), with the public holidays as input), from the final date for submission.
* Art. 34: the rate depends on the type of action and on whether the beneficiary is non-profit;
  the Accelerator is governed by Art. 48(5) and (9), not by `maxRateBp` and `awardCriteria`;
  the tension with the "single funding rate per action" of para. 1 is resolved per beneficiary,
  as the non-profit exception requires. Programme co-fund: the rate is at least 30 % and at most
  30 % unless the case is identified and duly justified, where it may reach 70 %.
* Art. 41(8): the one-year period is computed under Regulation 1182/71 from the end of the
  action; a different time limit agreed by the beneficiaries is an input.
* Art. 57(1): an action initiated before 1 January 2021, or provided for in a work plan adopted
  under Regulation 1290/2013, stays under Horizon 2020.

Not modelled: objectives and missions (Arts. 3, 5, 6, 8 to 11), open science and ethics
(Arts. 14, 18 to 20), funding bodies (Art. 17), joint calls and procurement (Arts. 25, 26, 44),
evaluation procedure details (Art. 29), ownership and dissemination (Arts. 38 to 40, 42), prizes
(Art. 43), blending (Arts. 45, 46), experts (Art. 49), monitoring, evaluation, audits and
delegation (Arts. 50 to 55), and the Annexes.
-/

namespace EuLaw.Programmes.HorizonEurope

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (MemberState)

/-! ## Programme period, repeal and transition (Arts. 1, 56 to 58) -/

/-- Art. 58, first paragraph: entry into force on the day of publication, OJ L 170 of
    12 May 2021. -/
def entryIntoForce : Date := ⟨2021, 5, 12⟩

/-- Art. 58, second paragraph: application from 1 January 2021 (also the date of the repeal in
    Art. 56). -/
def applicationStart : Date := ⟨2021, 1, 1⟩

/-- Arts. 1(1) and 12(1): the last day of the Programme period 2021 to 2027. -/
def programmeEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 1(1): whether a date lies in the Programme period. -/
def inProgrammePeriod (d : Date) : Bool :=
  decide (applicationStart ≤ d) && decide (d ≤ programmeEnd)

/-- Art. 58: the Regulation applies from a date before its entry into force. -/
theorem applies_before_in_force : applicationStart < entryIntoForce := by decide

/-- Arts. 56 and 57(1): the rules that govern an action. -/
inductive Regime where
  /-- Regulations 1290/2013 and 1291/2013 (Horizon 2020). -/
  | horizon2020
  /-- This Regulation. -/
  | horizonEurope
  deriving DecidableEq, Repr

/-- Art. 57(1): actions initiated under Regulations 1290/2013 and 1291/2013, and actions provided
    for in work plans adopted under Regulation 1290/2013, stay governed by them until closure;
    other actions fall under this Regulation. -/
def regimeOf (initiated : Date) (inH2020WorkPlan : Bool) : Regime :=
  if inH2020WorkPlan || decide (initiated < applicationStart) then .horizon2020
  else .horizonEurope

/-- Art. 57(1): an action initiated from 1 January 2021 outside a Horizon 2020 work plan is
    governed by this Regulation. -/
theorem regimeOf_new (d : Date) (h : applicationStart ≤ d) :
    regimeOf d false = .horizonEurope := by
  have : ¬ d < applicationStart := fun h' => absurd h (Nat.not_le.mpr h')
  simp [regimeOf, this]

/-- Art. 12(9): costs incurred before the grant application are eligible, from 1 January 2021,
    only in duly justified cases specified in the financing decision (derogation from
    Art. 193(2) of the Financial Regulation). -/
def costEligibleInTime (cost application : Date) (justifiedInFinancingDecision : Bool) : Bool :=
  decide (application ≤ cost) ||
    (justifiedInFinancingDecision && decide (applicationStart ≤ cost))

/-- Art. 12(9): no cost incurred before 1 January 2021 and before the application is eligible. -/
theorem no_cost_before_2021 (cost application : Date) (j : Bool)
    (h1 : cost < applicationStart) (h2 : cost < application) :
    costEligibleInTime cost application j = false := by
  have h3 : ¬ (application ≤ cost) := fun h => absurd h (Nat.not_le.mpr h2)
  have h4 : ¬ (applicationStart ≤ cost) := fun h => absurd h (Nat.not_le.mpr h1)
  simp [costEligibleInTime, h3, h4]

/-- Art. 12(7): appropriations may be entered beyond 2027 only for the expenses of Art. 12(6)
    needed to manage actions not completed by 31 December 2027. -/
def appropriationAllowed (budgetYear : Nat) (para6ForOpenActions : Bool) : Bool :=
  budgetYear ≤ 2027 || para6ForOpenActions

/-! ## Budget (Art. 12(1) and (2)) -/

/-- Helper for Arts. 12 and 13: EUR `m` million in euro cents. -/
def mEur (m : Nat) : Nat := m * 100000000

/-- Art. 12(1), as replaced by Regulation 2024/795: envelope for the specific programme of
    Art. 1(2)(a) and for the EIT, current prices. -/
def envelopeCivil : Nat := mEur 86123

/-- Art. 12(1), as replaced by Regulation 2024/795: envelope for the specific programme on defence
    research of Art. 1(2)(c), current prices. -/
def envelopeDefence : Nat := mEur 9453

/-- Art. 12(1): both envelopes together, current prices (without the NextGenerationEU amounts of
    Art. 13 and the constant-price top-up of Art. 12(3)). -/
def envelopeTotal : Nat := envelopeCivil + envelopeDefence

/-- Art. 12(1): the two envelopes total EUR 95 576 million. -/
theorem envelopeTotal_eq : envelopeTotal = mEur 95576 := by decide

/-- Art. 7(1): the two envelopes of Art. 12(1). -/
inductive Envelope where
  /-- Specific programme of Art. 1(2)(a) and the EIT. -/
  | civil
  /-- Specific programme on defence research of Art. 1(2)(c). -/
  | defence
  deriving DecidableEq, Repr

/-- Art. 7(1): budgetary transfers between the civil and the defence envelope are not allowed. -/
def transferAllowed (src dst : Envelope) : Bool := src == dst

/-- Art. 7(1): no transfer from the civil to the defence envelope, nor back. -/
theorem no_cross_transfer : transferAllowed .civil .defence = false ∧
    transferAllowed .defence .civil = false := by decide

/-- Art. 4(1): the parts of the Programme (specific programme of Art. 1(2)(a) and the EIT). -/
inductive Part where
  /-- Pillar I 'Excellent Science'. -/
  | excellentScience
  /-- Pillar II 'Global Challenges and European Industrial Competitiveness'. -/
  | globalChallenges
  /-- Pillar III 'Innovative Europe'. -/
  | innovativeEurope
  /-- Part 'Widening Participation and Strengthening the ERA'. -/
  | wideningEra
  deriving DecidableEq, Repr

/-- Art. 4(1): the components of the parts. -/
inductive Component where
  | erc | msca | researchInfrastructures
  | health | culture | civilSecurity | digital | climate | food | jrc
  | eic | ecosystems | eit
  | widening | reformingEra
  deriving DecidableEq, Repr

/-- Art. 4(1): the part to which each component belongs. -/
def Component.part : Component → Part
  | .erc | .msca | .researchInfrastructures => .excellentScience
  | .health | .culture | .civilSecurity | .digital | .climate | .food | .jrc => .globalChallenges
  | .eic | .ecosystems | .eit => .innovativeEurope
  | .widening | .reformingEra => .wideningEra

/-- Art. 4(1): all components, in the order of the Article. -/
def Component.all : List Component :=
  [.erc, .msca, .researchInfrastructures, .health, .culture, .civilSecurity, .digital, .climate,
   .food, .jrc, .eic, .ecosystems, .eit, .widening, .reformingEra]

/-- Art. 4(1): all parts. -/
def Part.all : List Part := [.excellentScience, .globalChallenges, .innovativeEurope, .wideningEra]

/-- Art. 4(1): the components of a part. -/
def Part.components (p : Part) : List Component := Component.all.filter (fun c => c.part == p)

/-- Art. 12(2): the indicative amount of each component, current prices. -/
def Component.amount : Component → Nat
  | .erc => mEur 15027
  | .msca => mEur 6333
  | .researchInfrastructures => mEur 2186
  | .health => mEur 6893
  | .culture => mEur 1386
  | .civilSecurity => mEur 1303
  | .digital => mEur 13462
  | .climate => mEur 13462
  | .food => mEur 8952
  | .jrc => mEur 1970
  | .eic => mEur 8752
  | .ecosystems => mEur 459
  | .eit => mEur 2726
  | .widening => mEur 2842
  | .reformingEra => mEur 370

/-- Art. 12(2): the indicative amount stated for each part, current prices. -/
def Part.amount : Part → Nat
  | .excellentScience => mEur 23546
  | .globalChallenges => mEur 47428
  | .innovativeEurope => mEur 11937
  | .wideningEra => mEur 3212

/-- Art. 12(2): each part is exactly the sum of its components. -/
theorem Part.components_sum (p : Part) :
    (p.components.map Component.amount).sum = p.amount := by
  cases p <;> decide

/-- Art. 12(2): the four parts sum to the civil envelope of Art. 12(1). -/
theorem parts_sum : (Part.all.map Part.amount).sum = envelopeCivil := by decide

/-- Art. 12(2): the fifteen components sum to the civil envelope of Art. 12(1). -/
theorem components_sum : (Component.all.map Component.amount).sum = envelopeCivil := by decide

/-- Art. 12(2): Pillar II is the largest part. -/
theorem globalChallenges_largest (p : Part) : p.amount ≤ Part.amount .globalChallenges := by
  cases p <;> decide

/-! ## Additional allocation in constant 2018 prices (Art. 12(3) and (4)) -/

/-- Art. 12(3): additional allocation under Art. 5 of Regulation 2020/2093, constant 2018
    prices. -/
def topUp2018 : Nat := mEur 3000

/-- Art. 12(4): the indicative distribution of the additional allocation per component, constant
    2018 prices (zero for components not listed). -/
def Component.topUp : Component → Nat
  | .erc => mEur 857
  | .msca => mEur 236
  | .researchInfrastructures => mEur 193
  | .culture => mEur 686
  | .civilSecurity => mEur 257
  | .digital => mEur 171
  | .climate => mEur 171
  | .ecosystems => mEur 60
  | .eit => mEur 210
  | .widening => mEur 99
  | .reformingEra => mEur 60
  | .health | .food | .jrc | .eic => 0

/-- Art. 12(4): the amount stated for each part, constant 2018 prices. -/
def Part.topUp : Part → Nat
  | .excellentScience => mEur 1286
  | .globalChallenges => mEur 1286
  | .innovativeEurope => mEur 270
  | .wideningEra => mEur 159

/-- Art. 12(3) and (4): the component amounts sum to the EUR 3 000 million of para. 3. -/
theorem topUp_components_sum : (Component.all.map Component.topUp).sum = topUp2018 := by decide

/-- Art. 12(4): for Pillars I and III and the Widening part, the stated part amount is the sum of
    its components. -/
theorem topUp_part_ok (p : Part) (h : p ≠ .globalChallenges) :
    (p.components.map Component.topUp).sum = p.topUp := by
  cases p <;> first | exact absurd rfl h | decide

/-- Art. 12(4)(b), counterexample: Pillar II is stated as EUR 1 286 million but its four
    components sum to EUR 1 285 million. -/
theorem topUp_globalChallenges_mismatch :
    (Part.components .globalChallenges |>.map Component.topUp).sum = mEur 1285 ∧
    Part.topUp .globalChallenges = mEur 1286 := by decide

/-- Art. 12(3) and (4), counterexample: the four stated part amounts sum to EUR 3 001 million,
    one million more than para. 3. -/
theorem topUp_parts_sum : (Part.all.map Part.topUp).sum = topUp2018 + mEur 1 := by decide

/-- Art. 12(4): Health, Food, the JRC and the EIC receive nothing from the additional
    allocation. -/
theorem topUp_zero : Component.topUp .health = 0 ∧ Component.topUp .food = 0 ∧
    Component.topUp .jrc = 0 ∧ Component.topUp .eic = 0 := by decide

/-! ## Deviation and administrative expenses (Art. 12(5) and (6)) -/

/-- Art. 12(5): `actual` deviates from `planned` by at most 10 %. -/
def within10 (planned actual : Nat) : Bool :=
  10 * actual ≤ 11 * planned && 9 * planned ≤ 10 * actual

/-- Art. 12(5): an allocation per component respects the 10 % margin on every amount of
    para. 2 (components and parts), keeps the JRC line unchanged and keeps the total of the
    Widening part unchanged. -/
def deviationOk (alloc : Component → Nat) : Bool :=
  Component.all.all (fun c => within10 c.amount (alloc c)) &&
  Part.all.all (fun p => within10 p.amount ((p.components.map alloc).sum)) &&
  alloc .jrc == Component.amount .jrc &&
  alloc .widening + alloc .reformingEra == Part.amount .wideningEra

/-- Art. 12(5): the indicative distribution itself complies (non-vacuity). -/
theorem deviationOk_indicative : deviationOk Component.amount = true := by decide

/-- Art. 12(5): no deviation for the non-nuclear direct actions of the JRC. -/
theorem deviation_jrc_fixed (alloc : Component → Nat) (h : deviationOk alloc = true) :
    alloc .jrc = Component.amount .jrc := by
  simp only [deviationOk, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.2

/-- Art. 12(5): no deviation for the total of the Widening part. -/
theorem deviation_widening_fixed (alloc : Component → Nat) (h : deviationOk alloc = true) :
    alloc .widening + alloc .reformingEra = mEur 3212 := by
  simp only [deviationOk, Bool.and_eq_true, beq_iff_eq] at h
  exact h.2

/-- Art. 12(6): administrative expenses related to indirect actions do not exceed 5 % of the
    total amount of indirect actions. -/
def adminCapOk (admin indirectActions : Nat) : Bool := 100 * admin ≤ 5 * indirectActions

/-- Art. 7(10): at least 35 % of the expenditure contributes to climate objectives. -/
def climateTargetMet (climate total : Nat) : Bool := 35 * total ≤ 100 * climate

/-! ## NextGenerationEU resources (Art. 13) -/

/-- Art. 13(3): the four lines receiving the NextGenerationEU amounts. -/
inductive NgeuLine where
  | health | digital | climate | eic
  deriving DecidableEq, Repr

/-- Art. 13(3): the component of Art. 12(2) to which each line corresponds. -/
def NgeuLine.component : NgeuLine → Component
  | .health => .health
  | .digital => .digital
  | .climate => .climate
  | .eic => .eic

/-- Art. 13(3): all lines. -/
def NgeuLine.all : List NgeuLine := [.health, .digital, .climate, .eic]

/-- Art. 13(3): the indicative share of each line, in basis points (25 % each). -/
def NgeuLine.shareBp : NgeuLine → Nat
  | _ => 2500

/-- Art. 13(3): the shares sum to 100 %. -/
theorem ngeu_shares_total : (NgeuLine.all.map NgeuLine.shareBp).sum = 10000 := by decide

/-- Art. 13(3): the amount for a line, for a NextGenerationEU amount `total` (an input: the
    Regulation refers to Art. 2(2)(a)(iv) of Regulation 2020/2094 without stating it); rounded
    down. -/
def ngeuShare (total : Nat) (l : NgeuLine) : Nat := total * l.shareBp / 10000

/-- Art. 13(3): the four amounts never exceed the total. -/
theorem ngeu_shares_le (total : Nat) :
    ngeuShare total .health + ngeuShare total .digital + ngeuShare total .climate +
      ngeuShare total .eic ≤ total := by
  simp only [ngeuShare, NgeuLine.shareBp]
  omega

/-- Art. 13(3): when the total is a multiple of four cents, the four amounts use it all. -/
theorem ngeu_shares_exact (total : Nat) (h : total % 4 = 0) :
    ngeuShare total .health + ngeuShare total .digital + ngeuShare total .climate +
      ngeuShare total .eic = total := by
  simp only [ngeuShare, NgeuLine.shareBp]
  omega

/-- Art. 13(2): NextGenerationEU amounts go exclusively to R&I actions addressing the
    consequences of the COVID-19 crisis. -/
def ngeuUseOk (addressesCovidConsequences : Bool) : Bool := addressesCovidConsequences

/-! ## Widening countries and small mid-caps (Art. 2) -/

/-- Art. 2(17): the Member States that are widening countries for the whole Programme. -/
def wideningMemberStates : List MemberState :=
  [.bulgaria, .croatia, .cyprus, .czechia, .estonia, .greece, .hungary, .latvia, .lithuania,
   .malta, .poland, .portugal, .romania, .slovakia, .slovenia]

/-- Art. 2(17): fifteen distinct Member States. -/
theorem widening_count : wideningMemberStates.length = 15 ∧ wideningMemberStates.Nodup := by
  decide

/-- Art. 2(20): a small mid-cap is not an SME and has up to 499 employees. -/
def isSmallMidCap (isSme : Bool) (headcount : Nat) : Bool := !isSme && headcount ≤ 499

/-! ## Association of third countries (Art. 16) -/

open EuLaw.Programmes.CERV (CountryKind Agreement)

/-- Art. 16(1)(d)(i) to (iii): the criteria for other third countries. -/
structure Criteria where
  /-- (i) a good capacity in science, technology and innovation. -/
  stiCapacity : Bool
  /-- (ii) commitment to a rules-based open market economy, IPR, human rights, democracy. -/
  rulesBasedEconomy : Bool
  /-- (iii) active promotion of policies for economic and social well-being. -/
  wellBeingPolicies : Bool
  deriving Repr

/-- Art. 16(1)(d): all three criteria are fulfilled. -/
def Criteria.met (c : Criteria) : Bool := c.stiCapacity && c.rulesBasedEconomy && c.wellBeingPolicies

/-- Art. 16(1): a third country and its arrangements. -/
structure ThirdCountry where
  kind : CountryKind
  /-- For (a): the EEA Agreement conditions; for (b) and (c): the agreements or Association
      Council decisions with the specific conditions. -/
  arrangementInForce : Bool
  /-- For (d): the criteria of Art. 16(1)(d). -/
  criteria : Criteria
  /-- For (d): the agreement of Art. 16(2), if any. -/
  agreement : Option Agreement
  deriving Repr

/-- Art. 16(1) and (2): whether a third country is associated to the Programme. The four
    agreement conditions of Art. 16(2)(a) to (d) are those of CERV Art. 8(d), reused. -/
def associated (c : ThirdCountry) : Bool :=
  match c.kind with
  | .memberState => false
  | .eeaEfta | .candidate | .neighbourhood => c.arrangementInForce
  | .other => c.criteria.met && match c.agreement with
    | some a => a.valid
    | none => false

/-- Art. 16(1)(d): a country without good capacity in science, technology and innovation is not
    associated under point (d), whatever its agreement. -/
theorem other_needs_capacity (c : ThirdCountry) (hk : c.kind = .other)
    (h : c.criteria.stiCapacity = false) : associated c = false := by
  simp [associated, hk, Criteria.met, h]

/-- Art. 16(3): parts of the Programme may be excluded from an association agreement, except for
    EEA members, acceding countries, candidate countries and potential candidates. -/
def partialExclusionAllowed : CountryKind → Bool
  | .neighbourhood | .other => true
  | _ => false

/-- Art. 16(3): EEA and candidate countries are associated to the whole Programme. -/
theorem no_partial_exclusion_eea_candidate :
    partialExclusionAllowed .eeaEfta = false ∧ partialExclusionAllowed .candidate = false := by
  decide

/-! ## Eligibility for participation (Art. 22) -/

/-- Arts. 22 and 23: the country where a legal entity is established. Third countries are
    identified by a code; whether they are associated is an input (Art. 16). -/
inductive Place where
  | memberState (s : MemberState)
  | associated (code : String)
  | nonAssociated (code : String)
  deriving DecidableEq, Repr

/-- Art. 22: a legal entity applying in an action. -/
structure Entity where
  name : String
  place : Place
  /-- Entities with the same control group are not independent of each other. -/
  controlGroup : Nat
  /-- Art. 22(9): the JRC, international European research organisations and entities created
      under Union law. -/
  deemedSeparateMemberState : Bool := false
  deriving Repr

/-- Art. 22(2)(a) and (9): established, or deemed established, in a Member State. -/
def Entity.inMemberState (e : Entity) : Bool :=
  e.deemedSeparateMemberState || match e.place with
    | .memberState _ => true
    | _ => false

/-- Art. 22(2)(b) and (3): established in a Member State or an associated country. -/
def Entity.inMsOrAc (e : Entity) : Bool :=
  e.inMemberState || match e.place with
    | .associated _ => true
    | _ => false

/-- Art. 22(2)(b) and (9): two entities are established in different countries. -/
def differentCountries (a b : Entity) : Bool :=
  a.deemedSeparateMemberState || b.deemedSeparateMemberState || a.place != b.place

/-- Art. 22(2): two entities are independent of each other. -/
def independent (a b : Entity) : Bool := a.controlGroup != b.controlGroup

/-- Art. 22(2): `a` in a Member State, `b` and `c` in Member States or associated countries, all
    three independent of each other and in three different countries. -/
def tripleOk (a b c : Entity) : Bool :=
  a.inMemberState && b.inMsOrAc && c.inMsOrAc &&
  independent a b && independent a c && independent b c &&
  differentCountries a b && differentCountries a c && differentCountries b c

/-- Art. 22(2): the consortium includes at least one independent entity in a Member State and two
    other independent entities in different Member States or associated countries. -/
def consortiumOk (l : List Entity) : Bool :=
  l.any fun a => l.any fun b => l.any fun c => tripleOk a b c

/-- Art. 22(2): an eligible consortium has an entity in a Member State. -/
theorem consortium_has_memberState (l : List Entity) (h : consortiumOk l = true) :
    ∃ e ∈ l, e.inMemberState = true := by
  simp only [consortiumOk, List.any_eq_true] at h
  obtain ⟨a, ha, b, _, c, _, h⟩ := h
  simp only [tripleOk, Bool.and_eq_true] at h
  exact ⟨a, ha, h.1.1.1.1.1.1.1.1⟩

/-- Art. 22(1) and (2): adding participants, wherever established, never makes an eligible
    consortium ineligible. -/
theorem consortium_append (l m : List Entity) (h : consortiumOk l = true) :
    consortiumOk (l ++ m) = true := by
  simp only [consortiumOk, List.any_eq_true, List.mem_append] at h ⊢
  obtain ⟨a, ha, b, hb, c, hc, h⟩ := h
  exact ⟨a, Or.inl ha, b, Or.inl hb, c, Or.inl hc, h⟩

/-- Arts. 2(32) to (39) and 22: the types of action. EIC actions are those of Arts. 47 and 48;
    Accelerator support has its own rules (Art. 48(1), (5) and (9)), modelled separately below. -/
inductive ActionType where
  | researchInnovation | innovation | coordinationSupport | ercFrontier | eic
  | trainingMobility | cofund | preCommercialProcurement | innovativeSolutionsProcurement
  deriving DecidableEq, Repr

/-- Art. 22(3) and (4): actions that one legal entity may implement alone. -/
def singleEntityAllowed : ActionType → Bool
  | .ercFrontier | .eic | .trainingMobility | .cofund | .coordinationSupport => true
  | _ => false

/-- Art. 22(2) to (4): eligibility of the applicants for participation. `wpDerogation`: a duly
    justified case where the work programme departs from para. 2; `exceptionalThird`: the
    exceptional case of para. 4 for entities in other third countries. -/
def participationOk (t : ActionType) (wpDerogation exceptionalThird : Bool) (l : List Entity) :
    Bool :=
  match t with
  | .ercFrontier | .eic | .trainingMobility | .cofund => l.any (·.inMsOrAc)
  | .coordinationSupport => !l.isEmpty && (exceptionalThird || l.all (·.inMsOrAc))
  | _ => wpDerogation || consortiumOk l

/-- Art. 22(3): a single entity in a Member State or associated country may implement an ERC
    frontier research action. -/
theorem erc_single (e : Entity) (h : e.inMsOrAc = true) (w x : Bool) :
    participationOk .ercFrontier w x [e] = true := by
  simp [participationOk, h]

/-- Art. 23(1) and (2): eligibility for funding. An entity in a non-associated third country
    bears its own costs, unless the country is low to middle income (or, exceptionally, another
    one) and either identified in the work programme or the participation is essential. -/
def fundingEligible (p : Place) (lowMiddleIncomeOrExceptional identifiedInWp essential : Bool) :
    Bool :=
  match p with
  | .memberState _ | .associated _ => true
  | .nonAssociated _ => lowMiddleIncomeOrExceptional && (identifiedInWp || essential)

/-- Art. 23(2): a non-associated entity that is neither identified nor essential is not
    funded. -/
theorem nonAssociated_unfunded (c : String) (x : Bool) :
    fundingEligible (.nonAssociated c) x false false = false := by
  simp [fundingEligible]

/-! ## Financial capacity, award criteria, review (Arts. 15, 27, 28, 30) -/

/-- Art. 27(1): EUR 500 000 threshold for verifying the coordinator's financial capacity. -/
def financialCapacityThreshold : Nat := 50000000

/-- Art. 27(1) and (2): whether financial capacity is verified (the exceptions of Art. 198(5) of
    the Financial Regulation are not modelled). -/
def financialCapacityVerified (isCoordinator : Bool) (requested : Nat) (doubtsOrHigherRisk : Bool) :
    Bool :=
  doubtsOrHigherRisk || (isCoordinator && decide (financialCapacityThreshold ≤ requested))

/-- Art. 27(1): without doubts, a non-coordinator's financial capacity is never verified. -/
theorem capacity_partner_not_verified (r : Nat) :
    financialCapacityVerified false r false = false := by
  simp [financialCapacityVerified]

/-- Art. 28(1): the award criteria. -/
inductive Criterion where
  | excellence | impact | implementation
  deriving DecidableEq, Repr

/-- Art. 28(1) and (2): the criteria for each type of action (only excellence for ERC frontier
    research actions). Accelerator proposals follow Art. 48(5) instead, not modelled here. -/
def awardCriteria : ActionType → List Criterion
  | .ercFrontier => [.excellence]
  | _ => [.excellence, .impact, .implementation]

/-- Art. 28: excellence is always a criterion. -/
theorem excellence_always (t : ActionType) : Criterion.excellence ∈ awardCriteria t := by
  cases t <;> simp [awardCriteria]

/-- Art. 30(3): the last day (day number) to request an evaluation review, 30 days after the
    communication of the evaluation results (Regulation 1182/71). -/
def reviewDeadline (hol : List Date) (communicated : Date) : Nat :=
  periodEnd hol communicated (.days 30)

/-- Art. 30(3): whether a request for an evaluation review is in time. -/
def reviewRequestInTime (hol : List Date) (communicated request : Date) : Bool :=
  decide (request.toDays ≤ reviewDeadline hol communicated)

/-- Art. 15(2)(b): an action with a Seal of Excellence may be supported by ERDF, ESF+ or EAFRD if
    assessed in a call, meeting its minimum quality and unfunded only for budget reasons; same
    three conditions as CERV Art. 13(2), reused. -/
def sealSupportable (p : CERV.Proposal) : Bool := CERV.sealOfExcellence p

/-- Art. 15(4): cumulative funding from several Union programmes: no cost covered twice and the
    total within the eligible costs; same rule as CERV Art. 13(1), reused. -/
def cumulativeOk (eligibleCosts : Nat) (cs : List CERV.Contribution) : Bool :=
  CERV.cumulativeOk eligibleCosts cs

/-! ## Time-to-grant (Art. 31) -/

/-- Art. 31(1)(a): months to inform applicants of the outcome of the evaluation. -/
def informMonths : Nat := 5

/-- Art. 31(1)(b): months to sign the grant agreement. -/
def signMonths : Nat := 8

/-- Art. 31(2): the work programme may set a shorter period, never a longer one. -/
def effectiveMonths (statutory : Nat) (wp : Option Nat) : Nat :=
  match wp with
  | some w => min w statutory
  | none => statutory

/-- Art. 31(2): the effective period is never longer than the statutory one. -/
theorem effectiveMonths_le (n : Nat) (wp : Option Nat) : effectiveMonths n wp ≤ n := by
  cases wp with
  | none => exact Nat.le_refl _
  | some w => exact Nat.min_le_right w n

/-- Art. 31(1)(a): the last day (day number) to inform applicants, counted from the final date for
    submission of complete proposals. -/
def informDeadline (hol : List Date) (submission : Date) (wp : Option Nat := none) : Nat :=
  periodEnd hol submission (.months (effectiveMonths informMonths wp))

/-- Art. 31(1)(b): the last day (day number) to sign the grant agreement. -/
def signDeadline (hol : List Date) (submission : Date) (wp : Option Nat := none) : Nat :=
  periodEnd hol submission (.months (effectiveMonths signMonths wp))

/-- Art. 31(3): the periods may be exceeded for ERC actions, missions and actions submitted to an
    ethics assessment or security scrutiny (besides the exceptions of Art. 194(2) of the
    Financial Regulation, not modelled). -/
def mayExceed (erc mission ethicsOrSecurity : Bool) : Bool := erc || mission || ethicsOrSecurity

/-- Art. 31: whether a step done on `done` respects the deadline. -/
def inTime (deadline : Nat) (done : Date) (exceedAllowed : Bool) : Bool :=
  exceedAllowed || decide (done.toDays ≤ deadline)

/-- Art. 31(1): the information deadline never falls after the signature deadline. -/
theorem inform_le_sign (hol : List Date) {s : Date} (hs : s.Valid) :
    informDeadline hol s ≤ signDeadline hol s :=
  EuLaw.Banking.EBA.periodEnd_months_mono hol hs (by decide) (by decide)

/-- Art. 31(2): a shorter period in the work programme never ends after the statutory one. -/
theorem wp_inform_no_later (hol : List Date) {s : Date} (hs : s.Valid) (wp : Option Nat)
    (h : 1 ≤ effectiveMonths informMonths wp) :
    informDeadline hol s wp ≤ informDeadline hol s :=
  EuLaw.Banking.EBA.periodEnd_months_mono hol hs h (effectiveMonths_le _ _)

/-- Art. 31(1) and Reg 1182/71 Art. 3(4): the signature deadline is a working day. -/
theorem signDeadline_working (hol : List Date) (s : Date) (wp : Option Nat) :
    isWorkingDay hol (signDeadline hol s wp) = true :=
  periodEnd_isWorking hol s _

/-! ## Funding rates and indirect costs (Arts. 34 and 35) -/

/-- Art. 34(2): the maximum funding rate, in basis points, by type of action and kind of
    beneficiary; `cofundJustified` is an identified and duly justified co-fund case. The grant
    component of Accelerator support is capped at 70 % by Art. 48(9) (`acceleratorGrantOk`). -/
def maxRateBp (t : ActionType) (nonProfit cofundJustified : Bool) : Nat :=
  match t with
  | .innovation => if nonProfit then 10000 else 7000
  | .cofund => if cofundJustified then 7000 else 3000
  | _ => 10000

/-- Art. 34(2)(b): the minimum funding rate, in basis points (30 % for programme co-fund). -/
def minRateBp : ActionType → Nat
  | .cofund => 3000
  | _ => 0

/-- Art. 34(1) and (2): a rate is allowed if within the Regulation's range and the maximum fixed
    in the work programme. -/
def rateOk (t : ActionType) (nonProfit cofundJustified : Bool) (wpMaxBp rateBp : Nat) : Bool :=
  minRateBp t ≤ rateBp && rateBp ≤ min wpMaxBp (maxRateBp t nonProfit cofundJustified)

/-- Art. 34(2): no rate above 100 %. -/
theorem maxRate_le (t : ActionType) (n j : Bool) : maxRateBp t n j ≤ 10000 := by
  cases t <;> cases n <;> cases j <;> decide

/-- Art. 34(2)(a): non-profit entities in innovation actions get up to 100 %, others 70 %. -/
theorem innovation_nonProfit (j : Bool) :
    maxRateBp .innovation true j = 10000 ∧ maxRateBp .innovation false j = 7000 := by
  cases j <;> decide

/-- Art. 35(1): direct eligible costs of a beneficiary, in cents. -/
structure Costs where
  /-- Total direct eligible costs. -/
  direct : Nat
  /-- Direct eligible costs for subcontracting. -/
  subcontracting : Nat := 0
  /-- Financial support to third parties. -/
  thirdPartySupport : Nat := 0
  /-- Unit costs or lump sums which include indirect costs. -/
  unitIncludingIndirect : Nat := 0
  deriving Repr

/-- Art. 35(1): the base of the flat rate. -/
def Costs.indirectBase (c : Costs) : Nat :=
  c.direct - c.subcontracting - c.thirdPartySupport - c.unitIncludingIndirect

/-- Art. 35(1): indirect eligible costs, 25 % of the base, rounded down. -/
def Costs.indirect (c : Costs) : Nat := c.indirectBase * 2500 / 10000

/-- Arts. 34 and 35: total eligible costs, direct plus indirect. -/
def Costs.totalEligible (c : Costs) : Nat := c.direct + c.indirect

/-- Art. 34(2): the Union contribution at a rate in basis points, rounded down. -/
def contribution (c : Costs) (rateBp : Nat) : Nat := c.totalEligible * rateBp / 10000

/-- Art. 35(1): indirect costs never exceed a quarter of the direct costs. -/
theorem indirect_le_quarter (c : Costs) : 4 * c.indirect ≤ c.direct := by
  simp only [Costs.indirect, Costs.indirectBase]
  omega

/-- Art. 35(1): subcontracting does not attract indirect costs: adding subcontracting cost leaves
    indirect costs unchanged. -/
theorem subcontracting_no_indirect (c : Costs) (x : Nat) :
    ({ c with direct := c.direct + x, subcontracting := c.subcontracting + x } : Costs).indirect =
      c.indirect := by
  simp only [Costs.indirect, Costs.indirectBase]
  congr 2
  omega

/-- Art. 34(2): the contribution never exceeds the total eligible costs. -/
theorem contribution_le (c : Costs) (r : Nat) (h : r ≤ 10000) :
    contribution c r ≤ c.totalEligible := by
  unfold contribution
  have : c.totalEligible * r ≤ c.totalEligible * 10000 := Nat.mul_le_mul_left _ h
  have := Nat.div_le_div_right (c := 10000) this
  simp only [Nat.mul_div_cancel _ (by decide : 0 < 10000)] at this
  exact this

/-- Art. 34: the contribution grows with the rate. -/
theorem contribution_mono (c : Costs) {r s : Nat} (h : r ≤ s) :
    contribution c r ≤ contribution c s :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Art. 34(2)(a): in an innovation action a non-profit entity gets at least as much as a
    for-profit one at the maximum rate. -/
theorem nonProfit_ge (c : Costs) (j : Bool) :
    contribution c (maxRateBp .innovation false j) ≤
      contribution c (maxRateBp .innovation true j) :=
  contribution_mono c (by cases j <;> decide)

/-- Art. 36(5): EUR 325 000 threshold for the certificate on the financial statements. -/
def cfsThreshold : Nat := 32500000

/-- Art. 36(5): a certificate on the financial statements is mandatory at payment of the balance
    if the amount claimed as actual costs and unit costs under usual practices reaches
    EUR 325 000. -/
def cfsRequired (claimed : Nat) : Bool := decide (cfsThreshold ≤ claimed)

/-! ## Mutual insurance mechanism (Art. 37) -/

/-- Art. 37(3): the default contribution rate, 5 %, in basis points. -/
def mechanismDefaultBp : Nat := 500

/-- Art. 37(3): the Commission may raise the rate up to 8 % or reduce it below 5 %. -/
def mechanismRateOk (rateBp : Nat) : Bool := rateBp ≤ 800

/-- Art. 37(3): the contribution, a share of the Union funding, never above the initial
    pre-financing (rounded down). -/
def mechanismContribution (funding initialPrefinancing rateBp : Nat) : Nat :=
  min (funding * rateBp / 10000) initialPrefinancing

/-- Art. 37(3): the contribution never exceeds the initial pre-financing. -/
theorem mechanism_le_prefinancing (f p r : Nat) : mechanismContribution f p r ≤ p :=
  Nat.min_le_right _ _

/-- Art. 37(3): at an allowed rate the contribution is at most 8 % of the Union funding. -/
theorem mechanism_le_8pct (f p r : Nat) (h : mechanismRateOk r = true) :
    100 * mechanismContribution f p r ≤ 8 * f := by
  simp only [mechanismRateOk, decide_eq_true_eq] at h
  have h1 : mechanismContribution f p r ≤ f * r / 10000 := Nat.min_le_left _ _
  have h2 : f * r ≤ f * 800 := Nat.mul_le_mul_left _ h
  have h3 : f * r / 10000 * 10000 ≤ f * r := Nat.div_mul_le_self _ _
  omega

/-! ## Access rights (Art. 41(8)) -/

/-- Art. 41(8): a request for access for exploitation purposes may be made up to one year after
    the end of the action, or within the time limit the beneficiaries agreed. -/
def accessRequestInTime (hol : List Date) (actionEnd request : Date) (agreedLimit : Option Date) :
    Bool :=
  match agreedLimit with
  | some d => decide (request ≤ d)
  | none => decide (request.toDays ≤ periodEnd hol actionEnd (.years 1))

/-! ## The EIC Pathfinder and Accelerator (Arts. 47 and 48) -/

/-- Art. 47(2): the cap of an additional Pathfinder grant, EUR 50 000. -/
def pathfinderTopUpCap : Nat := 5000000

/-- Art. 47(2): an additional grant for a fixed amount is allowed up to the cap. -/
def pathfinderTopUpOk (amount : Nat) : Bool := amount ≤ pathfinderTopUpCap

/-- Art. 48(1), second subparagraph: the types of Accelerator support. -/
inductive AcceleratorSupport where
  /-- (a) blended finance. -/
  | blended
  /-- (b) grant-only support. -/
  | grantOnly
  /-- (c) equity-only support. -/
  | equityOnly
  /-- (d) equity-only support for scale-up in critical technologies. -/
  | scaleUpEquity
  deriving DecidableEq, Repr

/-- Arts. 2(19), 2(20) and 48: the size of an applicant. -/
inductive Size where
  | startupOrSme | smallMidCap | other
  deriving DecidableEq, Repr

/-- Art. 48(1) and (2), first subparagraph: who may receive each type of support. Small
    mid-caps: blended finance only in exceptional cases; scale-up equity also for non-bankable
    small mid-caps. -/
def acceleratorSizeOk (s : AcceleratorSupport) (size : Size) (exceptional : Bool) : Bool :=
  match s, size with
  | _, .startupOrSme => true
  | .blended, .smallMidCap => exceptional
  | .scaleUpEquity, .smallMidCap => true
  | _, _ => false

/-- Art. 48(1): a large company never receives Accelerator support. -/
theorem accelerator_no_large (s : AcceleratorSupport) (x : Bool) :
    acceleratorSizeOk s .other x = false := by
  cases s <;> rfl

/-- Art. 48(1), third subparagraph (c): the cap of grant-only support, EUR 2 500 000. -/
def grantOnlyCap : Nat := 250000000

/-- Art. 48(1), third subparagraph: the cumulative conditions of grant-only support. -/
def grantOnlyOk (size : Size) (scaleUpInfo alreadyReceivedGrantOnly : Bool) (amount : Nat) :
    Bool :=
  size == .startupOrSme && scaleUpInfo && !alreadyReceivedGrantOnly && decide (amount ≤ grantOnlyCap)

/-- Art. 48(1)(c): grant-only support is given only once to a beneficiary. -/
theorem grantOnly_once (s : Size) (i : Bool) (a : Nat) : grantOnlyOk s i true a = false := by
  simp [grantOnlyOk]

/-- Art. 48(9): the grant or reimbursable advance component is at most 70 % of the total
    eligible costs of the innovation action. -/
def acceleratorGrantOk (grant eligibleCosts : Nat) : Bool := 10 * grant ≤ 7 * eligibleCosts

/-- Art. 48(1), fourth and fifth subparagraphs: derogation from Art. 7(1) for dual-use
    applications (all types) and for critical defence technologies (type (d) only). -/
def mayIncludeDefence : AcceleratorSupport → Bool
  | .scaleUpEquity => true
  | _ => false

/-- Art. 48(2): where an entity applying for support of type (d) in critical defence technologies
    is established. -/
inductive DefencePlace where
  | union | ukraine | eeaAssociated | otherAssociated | nonAssociated
  deriving DecidableEq, Repr

/-- Art. 48(2), second to fourth subparagraphs: eligibility for support in critical defence
    technologies. `controlledByOther`: controlled by a third country other than Ukraine or an
    associated EEA member, or by its entities; `guarantees`: guarantees approved under national
    procedures (only for entities in the Union or an associated EEA member). -/
def defenceEligible (p : DefencePlace) (controlledByOther guarantees : Bool) : Bool :=
  match p with
  | .union | .eeaAssociated => !controlledByOther || guarantees
  | .ukraine => !controlledByOther
  | .otherAssociated | .nonAssociated => false

/-- Art. 48(2): a Ukrainian entity controlled from another third country is excluded even with
    guarantees, since the derogation covers only the Union and associated EEA members. -/
theorem defence_ukraine_controlled : defenceEligible .ukraine true true = false := rfl

/-- Art. 48(2): an entity in another associated country is never eligible for defence-technology
    support. -/
theorem defence_otherAssociated (c g : Bool) : defenceEligible .otherAssociated c g = false := rfl

/-- Art. 48(7): a Seal of Excellence under the Accelerator: start-up, SME or small mid-cap, the
    proposal passed the thresholds for excellence and impact, and the activity would be eligible
    under an innovation action. -/
def acceleratorSeal (size : Size) (passedExcellenceImpact eligibleAsInnovation : Bool) : Bool :=
  size != .other && passedExcellenceImpact && eligibleAsInnovation

end EuLaw.Programmes.HorizonEurope
