import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# EU sustainable finance: SFDR, Taxonomy Regulation and ESG Ratings Regulation

Three directly applicable Regulations, checked against CELLAR on 10 December 2026.

## Regulation (EU) 2019/2088 (Sustainable Finance Disclosure Regulation, SFDR)

OJ L 317, 9.12.2019, p. 1. Latest consolidated version 02019R2088-20260702, which incorporates:
* M1 Regulation (EU) 2020/852 (Taxonomy Regulation), Art. 25: Arts. 2a, 8(2a), 8(4), 9(4a), 9(6),
  11(1)(c) and (d), 11(5), 20(3);
* M2 Regulation (EU) 2023/2869 (ESAP omnibus): Art. 18a, submission to the European single access
  point from 10 January 2028;
* M3 Regulation (EU) 2024/3005 (ESG Ratings Regulation), Art. 49: new Art. 13(3) on ESG ratings
  disclosed in marketing communications, applicable from 2 July 2026.

Status on 10 December 2026: in force (CELLAR `resource_legal_in-force` = true), no repeal. The
review ("SFDR 2.0", Commission proposal COM(2025) 841 of 20 November 2025, procedure
2025/0361(COD)) replaces the Art. 8 and 9 logic with three product categories (sustainable,
transition, ESG basics) and removes the entity-level principal adverse impact (PAI) statement.
Council mandate 24 June 2026, Parliament mandate October 2026, provisional agreement
19 November 2026; not yet formally adopted or published, applicable two years after publication
according to the agreement. Described here, not modelled.

## Regulation (EU) 2020/852 (Taxonomy Regulation)

OJ L 198, 22.6.2020, p. 13. Only consolidated version 02020R0852-20200622 (the original text): the
Regulation itself has not been amended (CELLAR lists only corrigenda). In force. Recent changes
are outside the Regulation:
* Omnibus I, Directive (EU) 2026/470 (OJ 26.2.2026, in force 18 March 2026, transposition by
  19 March 2027), amends Directive 2013/34/EU Art. 19a and 29a. Art. 8 of the Taxonomy
  Regulation applies to undertakings "subject to an obligation to publish non-financial
  information pursuant to Article 19a or Article 29a of Directive 2013/34/EU", so Omnibus I
  narrows the Art. 8 population indirectly: EU undertakings with more than 1 000 employees on
  average and a net turnover above EUR 450 million. The answer to "Taxonomy as amended by Omnibus
  I" is therefore: not amended, but its Art. 8 scope moves with the Accounting Directive.
* "Stop-the-clock" Directive (EU) 2025/794 postponed the second and third CSRD waves by two
  years.
* Commission Delegated Regulation (EU) 2026/73 (OJ 8.1.2026) simplifies the Art. 8 disclosures
  delegated act (EU) 2021/2178 (materiality relief, reduced templates), applicable from
  1 January 2026 with an option to keep the old rules for financial year 2025. Not modelled
  beyond the Art. 8 KPIs.

## Regulation (EU) 2024/3005 (ESG Ratings Regulation)

OJ L, 2024/3005, 12.12.2024. Consolidated version 02024R3005-20241212 is the original text. In
force from 1 January 2025 (twentieth day after publication), applicable from 2 July 2026
(Art. 53). Supplemented by Commission Delegated Regulation (EU) 2026/910 on fees (adopted
24 April 2026, OJ 30.7.2026, in force 31 July 2026) and Delegated Regulation (EU) 2026/904 on
fines procedure (in force 19 August 2026).

## Modelled provisions

* SFDR: dates (Art. 20, Art. 4(3), 7(1), 13(3), 18a); Art. 17 exemption (fewer than three
  persons); Art. 2(17) sustainable investment; Art. 4 entity-level PAI regime (500 employees,
  individual or group); product classification under Arts. 6, 8 and 9 and the list of
  disclosures each class owes (Arts. 6 to 11, with Taxonomy Arts. 5 to 7).
* Taxonomy: the six objectives (Art. 9), application by objective (Art. 27(2)), alignment
  (Art. 3: substantial contribution, DNSH under Art. 17, minimum safeguards under Art. 18,
  technical screening criteria), transitional (Art. 10(2)) and enabling (Art. 16) activities,
  Art. 8 KPIs in basis points, Art. 5 proportions of enabling and transitional activities, the
  Art. 8 scope before and after Omnibus I.
* ESG Ratings: dates and transitional regime (Arts. 51, 53), scope (Art. 2), the four routes
  to operate (Art. 4), the small provider regime (Art. 5), the authorisation timeline in working
  days (Arts. 7 and 8), withdrawal grounds (Art. 9), recognition turnover test (Art. 12),
  separation of activities (Art. 16), governance exemption (Art. 22), fines and periodic penalty
  payments (Arts. 36 and 37), supervisory fees (Art. 42 and Delegated Regulation (EU) 2026/910).

Amounts are natural numbers of euros. Percentages are computed with exact natural number
arithmetic, rounding down; proportions are given in basis points (10 000 = 100 %).

Assumptions:
* "Exceeding ... the criterion of the average number of 500 employees" (SFDR Art. 4(3)) is read as
  strictly more than 500.
* Whether a product "promotes" characteristics, whether an activity "contributes substantially"
  or "significantly harms" an objective, and whether investee companies follow good governance
  practices are questions of fact taken as given (Booleans).
* Art. 36(4) of the ESG Ratings Regulation ("at least equal to that benefit") is read as
  overriding only Art. 36(3), so the 10 % cap of Art. 36(1) still binds; `fineRange_empty` shows
  the resulting conflict when the benefit exceeds the cap.
* The Omnibus I scope is modelled as the rule once transposed; the exact first financial year
  depends on national transposition.
* Delegated Regulation (EU) 2026/910 Art. 4(5) computes the first-year fee as "registration fee *
  coefficient"; the base amount is a parameter here.

Not modelled: the RTS content (Delegated Regulation (EU) 2022/1288 templates), the technical
screening criteria (Delegated Regulations (EU) 2021/2139 and 2023/2486), the Platform on
Sustainable Finance (Art. 20 Taxonomy), ESMA's investigative powers (Arts. 32 to 35 ESG Ratings),
the methodology disclosures of Annex III.
-/

namespace EuLaw.Finance.SustainableFinance

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Shared arithmetic -/

/-- A proportion in basis points, rounded down; 0 for an empty total. -/
def bp (part total : Nat) : Nat := if total = 0 then 0 else part * 10000 / total

/-- A proportion of a part of the total never exceeds 100 %. -/
theorem bp_le (part total : Nat) (h : part ≤ total) : bp part total ≤ 10000 := by
  unfold bp
  split
  · exact Nat.zero_le _
  · rename_i h0
    apply (Nat.div_le_iff_le_mul_add_pred (Nat.pos_of_ne_zero h0)).2
    have := Nat.mul_le_mul_right 10000 h
    rw [Nat.mul_comm total 10000] at this
    omega

/-- More aligned activity, higher proportion. -/
theorem bp_mono {a b : Nat} (total : Nat) (h : a ≤ b) : bp a total ≤ bp b total := by
  unfold bp
  split
  · exact Nat.le_refl _
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right 10000 h)

/-- Rounding down is subadditive: the proportions of two disjoint parts never add up to more
    than the proportion of their union. -/
theorem div_add_div_le (a b c : Nat) : a / c + b / c ≤ (a + b) / c := by
  rcases Nat.eq_zero_or_pos c with h | h
  · simp [h]
  · apply (Nat.le_div_iff_mul_le h).2
    rw [Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self a c) (Nat.div_mul_le_self b c)

theorem bp_add_le (a b total : Nat) : bp a total + bp b total ≤ bp (a + b) total := by
  unfold bp
  split
  · exact Nat.le_refl _
  · rw [Nat.add_mul]; exact div_add_div_le _ _ _

/-- The `k`-th working day after day number `start` (Reg 1182/71 Art. 2 working days, with the
    holidays `hol` of the authority concerned). -/
def addWorkingDays (hol : List Date) (start : Nat) : Nat → Nat
  | 0 => start
  | k + 1 => nextWorkingDay hol (addWorkingDays hol start k + 1)

/-- Each further working day comes strictly later. -/
theorem addWorkingDays_lt_succ (hol : List Date) (s k : Nat) :
    addWorkingDays hol s k < addWorkingDays hol s (k + 1) :=
  Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (le_nextWorkingDay hol _)

/-- Counting more working days ends later. -/
theorem addWorkingDays_mono (hol : List Date) (s : Nat) {a b : Nat} (h : a ≤ b) :
    addWorkingDays hol s a ≤ addWorkingDays hol s b := by
  induction b with
  | zero => have := Nat.le_zero.mp h; subst this; exact Nat.le_refl _
  | succ b ih =>
    rcases Nat.lt_or_eq_of_le h with h' | h'
    · exact Nat.le_trans (ih (Nat.le_of_lt_succ h'))
        (Nat.le_of_lt (addWorkingDays_lt_succ hol s b))
    · rw [h']; exact Nat.le_refl _

/-! ## Regulation (EU) 2019/2088 (SFDR) -/

namespace SFDR

/-- Art. 20(1): entry into force on the twentieth day after publication (OJ L 317, 9.12.2019). -/
def entryIntoForce : Date := ⟨2019, 12, 29⟩
/-- Art. 20(2): general application from 10 March 2021. -/
def application : Date := ⟨2021, 3, 10⟩
/-- Art. 4(3) and (4): mandatory PAI statement for large participants from 30 June 2021. -/
def paiMandatoryFrom : Date := ⟨2021, 6, 30⟩
/-- Art. 20(3)(d): periodic reporting under Art. 11(1) to (3) from 1 January 2022. -/
def periodicFrom : Date := ⟨2022, 1, 1⟩
/-- Art. 7(1): product-level PAI explanation by 30 December 2022. -/
def productPaiFrom : Date := ⟨2022, 12, 30⟩
/-- Art. 13(3) (inserted by Regulation (EU) 2024/3005 Art. 49): ESG ratings in marketing
    communications, from the application of that Regulation on 2 July 2026. -/
def esgRatingMarketingFrom : Date := ⟨2026, 7, 2⟩
/-- Art. 18a(1) (inserted by Regulation (EU) 2023/2869): submission to ESAP from
    10 January 2028. -/
def esapFrom : Date := ⟨2028, 1, 10⟩

/-- The SFDR applies on day `d` (no repeal adopted as of 10 December 2026). -/
def applies (d : Date) : Bool := decide (application ≤ d)

/-- On 10 December 2026, the SFDR applies. -/
theorem applies_10_december_2026 : applies ⟨2026, 12, 10⟩ = true := by decide

/-- Kinds of entity subject to the SFDR (Art. 2(1) and (11)). -/
inductive Entity where
  /-- A financial market participant (Art. 2(1)): insurer making IBIPs, investment firm or
      credit institution providing portfolio management, IORP, pension product manufacturer,
      AIFM, PEPP provider, EuVECA or EuSEF manager, UCITS management company. -/
  | marketParticipant
  /-- A financial adviser that is an insurance intermediary advising on IBIPs. -/
  | insuranceIntermediaryAdviser
  /-- A financial adviser that is an investment firm providing investment advice. -/
  | investmentFirmAdviser
  /-- Another financial adviser (credit institution, AIFM or UCITS management company giving
      advice). -/
  | otherAdviser
  deriving DecidableEq, Repr

/-- Art. 17(1) and (2): the SFDR does not apply to insurance intermediaries advising on IBIPs and
    investment firms giving advice that employ fewer than three persons, unless the Member State
    opted to apply it. -/
def subject (e : Entity) (persons : Nat) (memberStateOptIn : Bool) : Bool :=
  match e with
  | .insuranceIntermediaryAdviser | .investmentFirmAdviser => persons ≥ 3 || memberStateOptIn
  | _ => true

/-- Art. 17 never exempts a financial market participant, whatever its size. -/
theorem marketParticipant_always_subject (n : Nat) (o : Bool) :
    subject .marketParticipant n o = true := rfl

/-- Art. 17(1): an adviser with two persons is out, unless the Member State opted in. -/
theorem small_adviser_exempt :
    subject .investmentFirmAdviser 2 false = false ∧ subject .investmentFirmAdviser 3 false = true ∧
    subject .investmentFirmAdviser 2 true = true := by decide

/-- Art. 2(17): the elements of a sustainable investment. -/
structure Investment where
  /-- Contributes to an environmental objective. -/
  environmental : Bool
  /-- Contributes to a social objective. -/
  social : Bool
  /-- Significantly harms any environmental or social objective. -/
  significantHarm : Bool
  /-- The investee companies follow good governance practices. -/
  goodGovernance : Bool
  deriving DecidableEq, Repr

/-- Art. 2(17): an investment is sustainable when it contributes to an environmental or social
    objective, does not significantly harm any of them and the investee follows good governance. -/
def Investment.sustainable (i : Investment) : Bool :=
  (i.environmental || i.social) && !i.significantHarm && i.goodGovernance

/-- Significant harm to any objective excludes a sustainable investment, whatever its
    contribution. -/
theorem not_sustainable_of_harm (i : Investment) (h : i.significantHarm = true) :
    i.sustainable = false := by
  simp [Investment.sustainable, h]

/-- Good governance is necessary. -/
theorem not_sustainable_of_governance (i : Investment) (h : i.goodGovernance = false) :
    i.sustainable = false := by
  simp [Investment.sustainable, h]

/-! ### Art. 4: principal adverse impacts at entity level -/

/-- What a financial market participant must publish under Art. 4. -/
inductive PaiRegime where
  /-- Art. 4(3) or (4): a due diligence statement is mandatory. -/
  | mandatoryStatement
  /-- Art. 4(1)(a): the participant chose to consider PAIs and publishes the statement. -/
  | voluntaryStatement
  /-- Art. 4(1)(b): the participant explains why it does not consider PAIs. -/
  | explain
  deriving DecidableEq, Repr

/-- A financial market participant for Art. 4. -/
structure Participant where
  /-- Average number of employees during the financial year, on its balance sheet date. -/
  employees : Nat
  /-- Parent undertaking of a large group (Directive 2013/34/EU Art. 3(7)). -/
  parentOfLargeGroup : Bool
  /-- Average number of employees of the group, on a consolidated basis. -/
  groupEmployees : Nat
  /-- Considers principal adverse impacts voluntarily. -/
  considersPai : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3) and (4): the 500-employee criterion, individually or as parent of a large group. -/
def Participant.large (p : Participant) : Bool :=
  p.employees > 500 || (p.parentOfLargeGroup && p.groupEmployees > 500)

/-- Art. 4: the regime on day `d`. Before 30 June 2021 everyone could comply or explain. -/
def paiRegime (p : Participant) (d : Date) : PaiRegime :=
  if p.large && decide (paiMandatoryFrom ≤ d) then .mandatoryStatement
  else if p.considersPai then .voluntaryStatement else .explain

/-- Art. 4(3): above 500 employees, explaining is no longer an option. -/
theorem large_cannot_explain (p : Participant) (d : Date) (h : p.large = true)
    (hd : paiMandatoryFrom ≤ d) : paiRegime p d = .mandatoryStatement := by
  simp [paiRegime, h, hd]

/-- Exactly 500 employees does not "exceed" the criterion. -/
theorem five_hundred_not_large :
    ({ employees := 500, parentOfLargeGroup := false, groupEmployees := 0,
       considersPai := false } : Participant).large = false := by decide

/-- Art. 4(4): a small parent of a group exceeding 500 employees is caught. -/
theorem group_counts :
    ({ employees := 20, parentOfLargeGroup := true, groupEmployees := 800,
       considersPai := false } : Participant).large = true := by decide

/-- The group criterion requires a parent of a large group: 800 employees in a group that is not
    a large group do not count. -/
theorem group_requires_parent :
    ({ employees := 20, parentOfLargeGroup := false, groupEmployees := 800,
       considersPai := false } : Participant).large = false := by decide

/-! ### Product classification and disclosures (Arts. 6 to 11) -/

/-- What a financial product does, as relevant for the SFDR. -/
structure Product where
  /-- Has sustainable investment as its objective (Art. 9(1) and (2)). -/
  sustainableObjective : Bool
  /-- Has a reduction in carbon emissions as its objective (Art. 9(3)). -/
  carbonReductionObjective : Bool
  /-- Promotes environmental or social characteristics (Art. 8(1)). -/
  promotesCharacteristics : Bool
  /-- Promotes environmental (not only social) characteristics (Taxonomy Art. 6). -/
  environmentalCharacteristics : Bool
  /-- Investee companies follow good governance practices (Art. 8(1)). -/
  goodGovernance : Bool
  /-- An index is designated as a reference benchmark. -/
  benchmark : Bool
  /-- Invests in activities contributing to an environmental objective (Taxonomy Art. 5). -/
  environmentalObjective : Bool
  deriving DecidableEq, Repr

/-- The SFDR class of a product. -/
inductive Class where
  | art6
  | art8
  | art9
  deriving DecidableEq, Repr

/-- Classification: an Art. 9 objective takes precedence; an Art. 8 product needs both the
    promotion of characteristics and the good governance proviso; everything else discloses under
    Art. 6 only. -/
def classify (p : Product) : Class :=
  if p.sustainableObjective || p.carbonReductionObjective then .art9
  else if p.promotesCharacteristics && p.goodGovernance then .art8
  else .art6

/-- Art. 8(1) proviso: without good governance of investee companies a product that promotes
    characteristics cannot use Art. 8. -/
theorem no_art8_without_governance (p : Product) (h : p.goodGovernance = false) :
    classify p ≠ .art8 := by
  unfold classify
  split
  · simp
  · simp [h]

/-- Disclosure items. -/
inductive Disclosure where
  /-- Art. 6(1): integration of sustainability risks (pre-contractual). -/
  | sustainabilityRisks
  /-- Art. 7(1): product-level consideration of principal adverse impacts. -/
  | productPai
  /-- Art. 7(2): statement that the participant does not consider adverse impacts. -/
  | noPaiStatement
  /-- Art. 8(1)(a): how the characteristics are met. -/
  | characteristicsMet
  /-- Art. 8(1)(b) and 8(2), or Art. 9(1) and 9(4): the designated index and its methodology. -/
  | indexInformation
  /-- Art. 9(2): how the objective is attained without an index. -/
  | objectiveAttainment
  /-- Art. 9(3): the low carbon emission exposure objective. -/
  | carbonObjective
  /-- Art. 8(2a) with Taxonomy Art. 6: Taxonomy information and the DNSH statement. -/
  | taxonomyArt6
  /-- Art. 9(4a) with Taxonomy Art. 5: environmental objective and taxonomy-aligned share. -/
  | taxonomyArt5
  /-- Taxonomy Art. 7: the "do not take into account" statement. -/
  | taxonomyArt7
  /-- Art. 10: website disclosure. -/
  | website
  /-- Art. 11: periodic reporting. -/
  | periodic
  deriving DecidableEq, Repr

/-- Art. 20(3)(c) and Taxonomy Art. 27(2): Art. 8(2a), 9(4a) and Taxonomy Arts. 5 to 7 apply from
    1 January 2022 (for climate objectives, extended to the others on 1 January 2023). -/
def taxonomyDisclosuresFrom : Date := ⟨2022, 1, 1⟩

/-- The pre-contractual, website and periodic disclosures that a product owes on day `d`,
    given whether its manufacturer considers principal adverse impacts (Art. 4(1)(a), (3), (4)). -/
def requiredDisclosures (p : Product) (considersPai : Bool) (d : Date) : List Disclosure :=
  let tax := decide (taxonomyDisclosuresFrom ≤ d)
  let periodic := decide (periodicFrom ≤ d)
  let pai : List Disclosure :=
    if considersPai then (if decide (productPaiFrom ≤ d) then [.productPai] else [])
    else [.noPaiStatement]
  [.sustainabilityRisks] ++ pai ++
  match classify p with
  | .art6 => if tax then [.taxonomyArt7] else []
  | .art8 =>
      [.characteristicsMet] ++ (if p.benchmark then [.indexInformation] else []) ++
      (if tax && p.environmentalCharacteristics then [.taxonomyArt6] else []) ++
      [.website] ++ (if periodic then [.periodic] else [])
  | .art9 =>
      (if p.benchmark then [.indexInformation] else [.objectiveAttainment]) ++
      (if p.carbonReductionObjective then [.carbonObjective] else []) ++
      (if tax && p.environmentalObjective then [.taxonomyArt5] else []) ++
      [.website] ++ (if periodic then [.periodic] else [])

/-- Art. 6(1) applies to every product: sustainability risks are always disclosed. -/
theorem risks_always (p : Product) (c : Bool) (d : Date) :
    Disclosure.sustainabilityRisks ∈ requiredDisclosures p c d := by
  simp [requiredDisclosures]

/-- Art. 10: website disclosures only for Art. 8 and Art. 9 products. -/
theorem website_iff (p : Product) (c : Bool) (d : Date) :
    Disclosure.website ∈ requiredDisclosures p c d ↔ classify p ≠ .art6 := by
  unfold requiredDisclosures
  cases h : classify p <;> cases c <;> simp <;> split <;> simp <;> split <;> simp

/-- Taxonomy Art. 7: the "do not take into account" statement is owed only by Art. 6
    products. -/
theorem art7_only_art6 (p : Product) (c : Bool) (d : Date)
    (h : Disclosure.taxonomyArt7 ∈ requiredDisclosures p c d) : classify p = .art6 := by
  unfold requiredDisclosures at h
  cases hc : classify p <;> rw [hc] at h <;> cases c <;> simp at h <;>
    (repeat' split at h) <;> simp_all

end SFDR

/-! ## Regulation (EU) 2020/852 (Taxonomy Regulation) -/

namespace Taxonomy

/-- Art. 27(1): entry into force on 12 July 2020 (twentieth day after publication on
    22.6.2020). -/
def entryIntoForce : Date := ⟨2020, 7, 12⟩
/-- Art. 26(1): first Commission report by 13 July 2022, then every three years. -/
def firstReview : Date := ⟨2022, 7, 13⟩

/-- Art. 9: the six environmental objectives. -/
inductive Objective where
  | climateMitigation
  | climateAdaptation
  | water
  | circularEconomy
  | pollution
  | biodiversity
  deriving DecidableEq, Repr

/-- All six objectives. -/
def allObjectives : List Objective :=
  [.climateMitigation, .climateAdaptation, .water, .circularEconomy, .pollution, .biodiversity]

theorem mem_allObjectives (o : Objective) : o ∈ allObjectives := by
  cases o <;> simp [allObjectives]

/-- Art. 27(2): Arts. 4 to 7 and 8(1) to (3) apply for the climate objectives (Art. 9(a) and (b))
    from 1 January 2022 and for the other four from 1 January 2023. -/
def objectiveFrom : Objective → Date
  | .climateMitigation | .climateAdaptation => ⟨2022, 1, 1⟩
  | _ => ⟨2023, 1, 1⟩

/-- Whether the disclosure provisions apply for objective `o` on day `d`. -/
def objectiveApplies (o : Objective) (d : Date) : Bool := decide (objectiveFrom o ≤ d)

/-- In 2022 only the two climate objectives counted. -/
theorem only_climate_in_2022 :
    allObjectives.filter (objectiveApplies · ⟨2022, 6, 30⟩) =
      [.climateMitigation, .climateAdaptation] := by decide

/-- From 2023 all six objectives apply. -/
theorem all_from_2023 (o : Objective) : objectiveApplies o ⟨2023, 1, 1⟩ = true := by
  cases o <;> decide

/-- An economic activity, as assessed under Art. 3. -/
structure Activity where
  /-- Contributes substantially to the objective under Arts. 10 to 16. -/
  contributes : Objective → Bool
  /-- Significantly harms the objective under Art. 17. -/
  harms : Objective → Bool
  /-- Carried out in compliance with the minimum safeguards (Art. 18). -/
  minimumSafeguards : Bool
  /-- Complies with the technical screening criteria (Arts. 10(3) to 15(2)). -/
  screeningCriteria : Bool

/-- Art. 3: an activity is environmentally sustainable (taxonomy-aligned) when (a) it contributes
    substantially to at least one objective, (b) it does not significantly harm any objective,
    (c) it complies with the minimum safeguards and (d) with the technical screening criteria. -/
def Activity.aligned (a : Activity) : Bool :=
  allObjectives.any a.contributes && allObjectives.all (fun o => !a.harms o) &&
  a.minimumSafeguards && a.screeningCriteria

/-- Art. 3(b) (DNSH): significant harm to any one objective defeats alignment, even if the
    activity contributes substantially to all the others. -/
theorem not_aligned_of_harm (a : Activity) (o : Objective) (h : a.harms o = true) :
    a.aligned = false := by
  have : allObjectives.all (fun o => !a.harms o) = false := by
    rw [List.all_eq_false]; exact ⟨o, mem_allObjectives o, by simp [h]⟩
  simp [Activity.aligned, this]

/-- Art. 3(c): minimum safeguards are necessary. -/
theorem not_aligned_without_safeguards (a : Activity) (h : a.minimumSafeguards = false) :
    a.aligned = false := by
  simp [Activity.aligned, h]

/-- Art. 3(a): an activity contributing to no objective is not aligned. -/
theorem not_aligned_without_contribution (a : Activity) (h : ∀ o, a.contributes o = false) :
    a.aligned = false := by
  have : allObjectives.any a.contributes = false := by
    rw [List.any_eq_false]; intro o _; simp [h o]
  simp [Activity.aligned, this]

/-- Alignment characterised objective by objective. -/
theorem aligned_iff (a : Activity) :
    a.aligned = true ↔ (∃ o, a.contributes o = true) ∧ (∀ o, a.harms o = false) ∧
      a.minimumSafeguards = true ∧ a.screeningCriteria = true := by
  simp only [Activity.aligned, Bool.and_eq_true, List.any_eq_true, List.all_eq_true,
    Bool.not_eq_true']
  constructor
  · rintro ⟨⟨⟨⟨o, _, ho⟩, hh⟩, hm⟩, hs⟩
    exact ⟨⟨o, ho⟩, fun o => hh o (mem_allObjectives o), hm, hs⟩
  · rintro ⟨⟨o, ho⟩, hh, hm, hs⟩
    exact ⟨⟨⟨⟨o, mem_allObjectives o, ho⟩, fun o _ => hh o⟩, hm⟩, hs⟩

/-- Art. 10(2): a transitional activity (climate change mitigation only), for which no
    technologically and economically feasible low-carbon alternative exists. -/
structure Transitional where
  noLowCarbonAlternative : Bool
  /-- (a) GHG emission levels corresponding to the best performance in the sector. -/
  bestPerformance : Bool
  /-- (b) does not hamper the development and deployment of low-carbon alternatives. -/
  noHampering : Bool
  /-- (c) does not lead to a lock-in of carbon-intensive assets. -/
  noLockIn : Bool
  deriving DecidableEq, Repr

/-- Art. 10(2): the transitional activity counts as a substantial contribution to climate change
    mitigation when all conditions are met. -/
def Transitional.qualifies (t : Transitional) : Bool :=
  t.noLowCarbonAlternative && t.bestPerformance && t.noHampering && t.noLockIn

/-- Art. 16: an enabling activity directly enables others to contribute substantially. -/
structure Enabling where
  /-- (a) does not lead to a lock-in of assets undermining long-term environmental goals. -/
  noLockIn : Bool
  /-- (b) substantial positive environmental impact on a life-cycle basis. -/
  positiveImpact : Bool
  deriving DecidableEq, Repr

def Enabling.qualifies (e : Enabling) : Bool := e.noLockIn && e.positiveImpact

/-- Lock-in disqualifies both transitional (Art. 10(2)(c)) and enabling (Art. 16(a))
    activities. -/
theorem lockIn_disqualifies (t : Transitional) (e : Enabling) (ht : t.noLockIn = false)
    (he : e.noLockIn = false) : t.qualifies = false ∧ e.qualifies = false := by
  simp [Transitional.qualifies, Enabling.qualifies, ht, he]

/-! ### Art. 8: key performance indicators of non-financial undertakings -/

/-- Amounts of a non-financial undertaking (Art. 8(2)): aligned and total turnover, capital
    expenditure and operating expenditure. -/
structure Accounts where
  alignedTurnover : Nat
  turnover : Nat
  alignedCapex : Nat
  capex : Nat
  alignedOpex : Nat
  opex : Nat
  deriving DecidableEq, Repr

/-- Art. 8(2)(a): the proportion of turnover, in basis points. -/
def Accounts.turnoverKpi (a : Accounts) : Nat := bp a.alignedTurnover a.turnover
/-- Art. 8(2)(b): the proportion of capital expenditure. -/
def Accounts.capexKpi (a : Accounts) : Nat := bp a.alignedCapex a.capex
/-- Art. 8(2)(b): the proportion of operating expenditure. -/
def Accounts.opexKpi (a : Accounts) : Nat := bp a.alignedOpex a.opex

/-- Consistent accounts: aligned amounts are parts of the totals. -/
def Accounts.consistent (a : Accounts) : Prop :=
  a.alignedTurnover ≤ a.turnover ∧ a.alignedCapex ≤ a.capex ∧ a.alignedOpex ≤ a.opex

/-- The three KPIs are proportions: at most 100 %. -/
theorem kpis_le (a : Accounts) (h : a.consistent) :
    a.turnoverKpi ≤ 10000 ∧ a.capexKpi ≤ 10000 ∧ a.opexKpi ≤ 10000 :=
  ⟨bp_le _ _ h.1, bp_le _ _ h.2.1, bp_le _ _ h.2.2⟩

/-- Art. 8(1): the undertakings in scope (non-financial statement under Directive 2013/34/EU
    Art. 19a or 29a). -/
structure Undertaking where
  employees : Nat
  netTurnover : Nat
  balanceSheet : Nat
  deriving DecidableEq, Repr

/-- Directive 2013/34/EU Art. 3(4) as adjusted by Delegated Directive (EU) 2023/2775: a large
    undertaking exceeds at least two of EUR 25 000 000 balance sheet total, EUR 50 000 000 net
    turnover and 250 employees. This is the CSRD Art. 19a population before Omnibus I. -/
def Undertaking.large (u : Undertaking) : Bool :=
  let c := [decide (u.balanceSheet > 25000000), decide (u.netTurnover > 50000000),
            decide (u.employees > 250)]
  (c.filter id).length ≥ 2

/-- Art. 19a as amended by Omnibus I, Directive (EU) 2026/470: more than 1 000 employees on
    average and a net turnover above EUR 450 000 000, both required. -/
def Undertaking.omnibusScope (u : Undertaking) : Bool :=
  decide (u.employees > 1000) && decide (u.netTurnover > 450000000)

/-- Omnibus I only narrows the Art. 8 population: every undertaking in the new scope was a large
    undertaking under the earlier CSRD rule. -/
theorem omnibus_subset_large (u : Undertaking) (h : u.omnibusScope = true) :
    u.large = true := by
  simp [Undertaking.omnibusScope] at h
  have h1 : decide (u.netTurnover > 50000000) = true := by simp; omega
  have h2 : decide (u.employees > 250) = true := by simp; omega
  simp only [Undertaking.large, h1, h2]
  cases decide (u.balanceSheet > 25000000) <;> decide

/-- And strictly: a 600-employee undertaking with EUR 100 million turnover drops out. -/
theorem omnibus_strict :
    let u : Undertaking := ⟨600, 100000000, 30000000⟩
    u.large = true ∧ u.omnibusScope = false := by decide

/-! ### Art. 5: proportions in a financial product -/

/-- How an investment of a financial product is classified for Taxonomy Art. 5. -/
inductive Holding where
  | enabling (amount : Nat)
  | transitional (amount : Nat)
  | otherAligned (amount : Nat)
  | notAligned (amount : Nat)
  deriving DecidableEq, Repr

def Holding.amount : Holding → Nat
  | .enabling a | .transitional a | .otherAligned a | .notAligned a => a

def Holding.enablingAmount : Holding → Nat
  | .enabling a => a
  | _ => 0

def Holding.transitionalAmount : Holding → Nat
  | .transitional a => a
  | _ => 0

def Holding.alignedAmount : Holding → Nat
  | .notAligned _ => 0
  | h => h.amount

def sumBy (f : Holding → Nat) : List Holding → Nat
  | [] => 0
  | h :: t => f h + sumBy f t

/-- Art. 5, second subparagraph: the proportions (in basis points of all investments) of
    taxonomy-aligned, enabling and transitional investments. -/
def proportions (l : List Holding) : Nat × Nat × Nat :=
  let total := sumBy Holding.amount l
  (bp (sumBy Holding.alignedAmount l) total, bp (sumBy Holding.enablingAmount l) total,
   bp (sumBy Holding.transitionalAmount l) total)

theorem enabling_add_transitional_le (l : List Holding) :
    sumBy Holding.enablingAmount l + sumBy Holding.transitionalAmount l ≤
      sumBy Holding.alignedAmount l := by
  induction l with
  | nil => simp [sumBy]
  | cons h t ih =>
    cases h <;> simp [sumBy, Holding.enablingAmount, Holding.transitionalAmount,
      Holding.alignedAmount, Holding.amount] <;> omega

/-- The disclosed enabling and transitional proportions together never exceed the disclosed
    aligned proportion, rounding included. -/
theorem proportions_consistent (l : List Holding) :
    (proportions l).2.1 + (proportions l).2.2 ≤ (proportions l).1 := by
  simp only [proportions]
  exact Nat.le_trans (bp_add_le _ _ _) (bp_mono _ (enabling_add_transitional_le l))

/-- Taxonomy Art. 6: the statement accompanying Art. 8 SFDR products promoting environmental
    characteristics. -/
def art6Statement : String :=
  "The \"do no significant harm\" principle applies only to those investments underlying the " ++
  "financial product that take into account the EU criteria for environmentally sustainable " ++
  "economic activities. The investments underlying the remaining portion of this financial " ++
  "product do not take into account the EU criteria for environmentally sustainable economic " ++
  "activities."

/-- Taxonomy Art. 7: the statement accompanying other financial products. -/
def art7Statement : String :=
  "The investments underlying this financial product do not take into account the EU criteria " ++
  "for environmentally sustainable economic activities."

end Taxonomy

/-! ## Regulation (EU) 2024/3005 (ESG Ratings Regulation) -/

namespace ESGRatings

/-- Art. 53: entry into force on the twentieth day after publication (OJ 12.12.2024). -/
def entryIntoForce : Date := ⟨2025, 1, 1⟩
/-- Art. 53: application from 2 July 2026. -/
def application : Date := ⟨2026, 7, 2⟩
/-- Art. 51(1): existing providers notify ESMA by 2 August 2026. -/
def notifyBy : Date := ⟨2026, 8, 2⟩
/-- Art. 51(1): application for authorisation or recognition within four months of
    2 July 2026. -/
def applyBy : Date := application.addMonths 4
/-- Art. 51(3): existing small providers notify under Art. 5 by 2 November 2026. -/
def smallNotifyBy : Date := ⟨2026, 11, 2⟩
/-- Art. 52(1): evaluation by 2 January 2029. -/
def reviewBy : Date := ⟨2029, 1, 2⟩

/-- The four-month deadline ends on 2 November 2026, the same day as the small provider
    notification deadline. -/
theorem applyBy_eq : applyBy = ⟨2026, 11, 2⟩ ∧ applyBy = smallNotifyBy := by decide

/-- The Regulation applies on day `d`. -/
def applies (d : Date) : Bool := decide (application ≤ d)

theorem applies_10_december_2026 : applies ⟨2026, 12, 10⟩ = true := by decide

/-! ### Art. 2: scope -/

/-- Art. 2(2): exclusions from scope. -/
inductive Exclusion where
  /-- (a) private ratings not intended for disclosure or distribution. -/
  | privateRating
  /-- (b) ratings of regulated financial undertakings for internal or intragroup use. -/
  | internalUse
  /-- (c) ratings of regulated financial undertakings incorporated in a regulated product and
      disclosed to a third party (with the marketing disclosure duty). -/
  | regulatedProduct
  /-- (d) third-country ratings at the user's own exclusive initiative, with no substitute. -/
  | reverseSolicitation
  /-- (e) raw ESG data. -/
  | data
  /-- (f) credit ratings and ESG scores in credit rating methodologies. -/
  | creditRating
  /-- (g) products or services incorporating an element of an ESG rating (investment
      research). -/
  | incorporatingElement
  /-- (h) external reviews of European Green Bonds. -/
  | greenBondReview
  /-- (i) second-party opinions without ESG ratings. -/
  | secondPartyOpinion
  /-- (j) public authority ratings not for commercial purposes. -/
  | publicAuthority
  /-- (k) ratings of authorised providers published by third parties. -/
  | thirdPartyRepublication
  /-- (l) ESCB ratings not for commercial purposes. -/
  | centralBank
  /-- (m) SFDR disclosures. -/
  | sfdrDisclosure
  /-- (n) Taxonomy disclosures. -/
  | taxonomyDisclosure
  /-- (o) accreditation or certification ratings. -/
  | certification
  /-- (p) labels not disclosing an ESG rating. -/
  | label
  /-- (q) non-profit ratings for non-commercial purposes. -/
  | nonProfit
  deriving DecidableEq, Repr

/-- A rating activity for Art. 2. -/
structure RatingActivity where
  establishedInUnion : Bool
  /-- Issues and publishes ratings on its website or otherwise (Art. 2(1)(a)(i)). -/
  publishes : Bool
  /-- Distributes ratings by subscription or contract to EU regulated financial undertakings,
      undertakings under Directive 2013/34/EU or 2004/109/EC, or EU or national public bodies
      (Art. 2(1)(a)(ii) and (b)). -/
  distributesToEuClients : Bool
  /-- The applicable exclusion, if any. -/
  exclusion : Option Exclusion
  /-- For a non-profit: charges rated items or users (Art. 2(2), second subparagraph). -/
  nonProfitCharges : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): operating in the Union. A third-country provider operates in the Union only by
    distributing to EU clients; publication alone does not suffice. -/
def RatingActivity.operatesInUnion (r : RatingActivity) : Bool :=
  if r.establishedInUnion then r.publishes || r.distributesToEuClients
  else r.distributesToEuClients

/-- Art. 2: the Regulation applies when the provider operates in the Union and no exclusion
    applies; a charging non-profit loses exclusion (q). -/
def RatingActivity.inScope (r : RatingActivity) : Bool :=
  r.operatesInUnion &&
  match r.exclusion with
  | none => true
  | some .nonProfit => r.nonProfitCharges
  | some _ => false

/-- A third-country provider that only publishes on its website is outside Art. 2(1)(b). -/
theorem thirdCountry_publication_only :
    ({ establishedInUnion := false, publishes := true, distributesToEuClients := false,
       exclusion := none, nonProfitCharges := false } : RatingActivity).inScope = false := by
  decide

/-- Art. 2(2), second subparagraph: a non-profit charging for ratings is caught. -/
theorem charging_nonProfit_inScope :
    ({ establishedInUnion := true, publishes := true, distributesToEuClients := false,
       exclusion := some .nonProfit, nonProfitCharges := true } : RatingActivity).inScope =
      true := by decide

/-! ### Arts. 4 and 5: routes to operate in the Union -/

/-- Art. 4 and Art. 5: the legal basis on which a provider operates. -/
inductive Route where
  | authorisation
  | equivalence
  | endorsement
  | recognition
  | smallRegistration
  deriving DecidableEq, Repr

/-- Directive 2013/34/EU Art. 3(2), first subparagraph, as adjusted by Delegated Directive (EU)
    2023/2775: a small undertaking does not exceed at least two of EUR 5 000 000 balance sheet
    total, EUR 10 000 000 net turnover and 50 employees (also used, on a consolidated basis, for
    small groups, Art. 3(5)). -/
def small (balanceSheet netTurnover employees : Nat) : Bool :=
  let c := [decide (balanceSheet > 5000000), decide (netTurnover > 10000000),
            decide (employees > 50)]
  (c.filter id).length ≤ 1

/-- Which routes are open to a provider. Art. 5 is open only to small providers established in
    the Union; Arts. 10 to 12 only to third-country providers; Art. 6 to Union providers. -/
def routeAvailable (established : Bool) (isSmall : Bool) : Route → Bool
  | .authorisation => established
  | .smallRegistration => established && isSmall
  | .equivalence | .endorsement | .recognition => !established

/-- A third-country provider can never use the small provider regime. -/
theorem no_small_regime_abroad (s : Bool) : routeAvailable false s .smallRegistration = false := by
  cases s <;> rfl

/-- Art. 5(2): ESMA decides on registration within 90 working days of the notification and
    informs the notifier within five working days of the decision. -/
def smallRegistrationDecisionBy (hol : List Date) (notification : Date) : Nat :=
  addWorkingDays hol notification.toDays 90

def smallRegistrationInformBy (hol : List Date) (notification : Date) : Nat :=
  addWorkingDays hol (smallRegistrationDecisionBy hol notification) 5

/-- Art. 5(3): end of the temporary regime: the day the provider ceases to be small, or three
    years after registration, whichever occurs first; then it applies for authorisation within
    six months. -/
def temporaryRegimeEnd (registration : Date) (ceasesSmall : Option Date) : Date :=
  let three := registration.addMonths 36
  match ceasesSmall with
  | none => three
  | some c => if c < three then c else three

def authorisationApplicationBy (registration : Date) (ceasesSmall : Option Date) : Date :=
  (temporaryRegimeEnd registration ceasesSmall).addMonths 6

/-- The temporary regime never lasts beyond three years. -/
theorem temporaryRegimeEnd_le (r : Date) (c : Option Date) :
    temporaryRegimeEnd r c ≤ r.addMonths 36 := by
  unfold temporaryRegimeEnd
  cases c with
  | none => exact Nat.le_refl _
  | some c =>
    simp only
    split
    · rename_i h; exact Nat.le_of_lt h
    · exact Nat.le_refl _

/-! ### Arts. 7 and 8: authorisation timeline -/

/-- Art. 7(4): reasons for which ESMA may extend the decision period to 120 working days. -/
structure Extension where
  endorsement : Bool
  outsourcing : Bool
  governanceExemption : Bool
  deriving DecidableEq, Repr

def Extension.any (e : Extension) : Bool := e.endorsement || e.outsourcing || e.governanceExemption

/-- Art. 7(1): completeness assessment within 25 working days of receipt. -/
def completenessBy (hol : List Date) (receipt : Date) : Nat := addWorkingDays hol receipt.toDays 25

/-- Art. 7(3) and (4): the decision within 90 working days of the completeness notification,
    or 120 where ESMA extends for one of the Art. 7(4) reasons. -/
def decisionBy (hol : List Date) (complete : Date) (e : Extension) (extended : Bool) : Nat :=
  addWorkingDays hol complete.toDays (if extended && e.any then 120 else 90)

/-- Art. 7(5): the decision takes effect on the fifth working day following its adoption;
    Art. 8(2): the applicant is informed within five working days. -/
def takesEffect (hol : List Date) (adoption : Date) : Nat := addWorkingDays hol adoption.toDays 5

/-- Art. 7(4): an extension without one of the listed reasons does not move the deadline. -/
theorem no_extension_without_reason (hol : List Date) (c : Date) (b : Bool) :
    decisionBy hol c ⟨false, false, false⟩ b = addWorkingDays hol c.toDays 90 := by
  cases b <;> rfl

/-- The extended period is never shorter. -/
theorem extension_later (hol : List Date) (c : Date) (e : Extension) (b : Bool) :
    addWorkingDays hol c.toDays 90 ≤ decisionBy hol c e b := by
  unfold decisionBy
  split
  · exact addWorkingDays_mono hol _ (by decide)
  · exact Nat.le_refl _

/-- Outcome of an application (Art. 7(6), Art. 8(1)). -/
inductive Outcome where
  | pending
  | granted
  | refused
  | rejectedIncomplete
  | deemedRejected
  deriving DecidableEq, Repr

/-- Art. 7(6): an application not completed by the deadline is rejected; an application without
    a decision within the period is deemed rejected. `decision` is the day of an ESMA decision
    and whether it grants. -/
def outcome (hol : List Date) (complete : Option Date) (completionDeadlinePassed : Bool)
    (e : Extension) (extended : Bool) (decision : Option (Date × Bool)) (today : Date) :
    Outcome :=
  match complete with
  | none => if completionDeadlinePassed then .rejectedIncomplete else .pending
  | some c =>
    match decision with
    | some (d, g) =>
      if d.toDays ≤ decisionBy hol c e extended then (if g then .granted else .refused)
      else .deemedRejected
    | none => if decisionBy hol c e extended < today.toDays then .deemedRejected else .pending

/-- Silence is refusal: once the period has run without a decision, the application is deemed
    rejected, never granted. -/
theorem silence_rejects (hol : List Date) (c : Date) (e : Extension) (x : Bool) (t : Date)
    (h : decisionBy hol c e x < t.toDays) (p : Bool) :
    outcome hol (some c) p e x none t = .deemedRejected := by
  simp [outcome, h]

/-! ### Art. 9: suspension or withdrawal -/

/-- Art. 9(1) grounds. -/
structure WithdrawalFacts where
  renounced : Bool
  /-- Months since the last ESG rating was provided. -/
  monthsWithoutRatings : Nat
  falseStatements : Bool
  conditionsNoLongerMet : Bool
  seriousOrRepeatedInfringement : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1): ESMA shall suspend or withdraw where a ground applies; no rating for the preceding
    12 months is a ground. -/
def withdrawalRequired (w : WithdrawalFacts) : Bool :=
  w.renounced || w.monthsWithoutRatings ≥ 12 || w.falseStatements || w.conditionsNoLongerMet ||
  w.seriousOrRepeatedInfringement

theorem dormant_twelve_months :
    withdrawalRequired ⟨false, 12, false, false, false⟩ = true ∧
    withdrawalRequired ⟨false, 11, false, false, false⟩ = false := by decide

/-! ### Art. 12: recognition of small third-country providers -/

/-- Art. 12(1): the turnover ceiling, by reference to Directive 2013/34/EU Art. 3(2), second
    subparagraph (individual) or Art. 3(5), second subparagraph (group), as adjusted by
    Delegated Directive (EU) 2023/2775: EUR 15 000 000. -/
def recognitionCeiling : Nat := 15000000

/-- Art. 12(1): recognition is available until an equivalence decision exists, when the annual
    net turnover (of the provider, or of its group if it belongs to one) was below the ceiling
    for each of the last three consecutive years. -/
def recognitionEligible (equivalenceDecision : Bool) (lastThreeYears : List Nat) : Bool :=
  !equivalenceDecision && lastThreeYears.length == 3 &&
  lastThreeYears.all (· < recognitionCeiling)

/-- One year at or above the ceiling is enough to lose eligibility. -/
theorem one_bad_year :
    recognitionEligible false [9000000, 15000000, 12000000] = false ∧
    recognitionEligible false [9000000, 14999999, 12000000] = true := by decide

/-- Once an equivalence decision exists, recognition is closed (Art. 12(1) "until such time"). -/
theorem no_recognition_with_equivalence (l : List Nat) :
    recognitionEligible true l = false := by simp [recognitionEligible]

/-! ### Art. 16: separation of business and activities -/

/-- Art. 16(1): activities an ESG rating provider may not provide. -/
inductive Activity where
  /-- (a) consulting to investors or undertakings. -/
  | consulting
  /-- (b) credit ratings. -/
  | creditRatings
  /-- (c) benchmarks. -/
  | benchmarks
  /-- (d) investment services and activities. -/
  | investmentServices
  /-- (e) statutory audit and sustainability assurance. -/
  | audit
  /-- (f) credit institution, insurance or reinsurance activities. -/
  | bankingInsurance
  deriving DecidableEq, Repr

/-- Art. 16(2) and (3): the safeguards in place. -/
structure Safeguards where
  /-- Art. 16(2)(a) to (c) measures (autonomy, conflicts, staff separation). -/
  separationMeasures : Bool
  /-- Art. 16(3): ESMA found the measures appropriate and sufficient for benchmarks. -/
  esmaBenchmarkApproval : Bool
  deriving DecidableEq, Repr

/-- Art. 16: whether the activity may be combined with ESG rating activities. Activities (a),
    (b) and (e) are never allowed; (d) and (f) with the Art. 16(2) measures; (c) only with
    ESMA's approval of the measures under Art. 16(3). -/
def mayProvide (a : Activity) (s : Safeguards) : Bool :=
  match a with
  | .consulting | .creditRatings | .audit => false
  | .investmentServices | .bankingInsurance => s.separationMeasures
  | .benchmarks => s.separationMeasures && s.esmaBenchmarkApproval

/-- Consulting, credit ratings and audit are absolutely incompatible, whatever the safeguards. -/
theorem absolute_prohibitions (s : Safeguards) :
    mayProvide .consulting s = false ∧ mayProvide .creditRatings s = false ∧
    mayProvide .audit s = false := ⟨rfl, rfl, rfl⟩

/-- Art. 16(3): ESMA decides on benchmark measures within 30 working days of complete
    information (unless part of an authorisation). -/
def benchmarkDecisionBy (hol : List Date) (complete : Date) : Nat :=
  addWorkingDays hol complete.toDays 30

/-! ### Art. 22: exemption from governance requirements -/

/-- Art. 22(2): ESMA may exempt from Art. 15(6), (8) and (10) only a small provider meeting the
    other three conditions. -/
def governanceExemptionPossible (isSmall independenceMeasures noCircumvention
    disproportionate : Bool) : Bool :=
  isSmall && independenceMeasures && noCircumvention && disproportionate

theorem governance_exemption_needs_small (a b c : Bool) :
    governanceExemptionPossible false a b c = false := rfl

/-! ### Arts. 36 and 37: fines and periodic penalty payments -/

/-- Art. 36(1): the maximum fine is 10 % of total annual net turnover (of the group where
    consolidated accounts are required, Art. 36(2)). -/
def maxFine (turnover : Nat) : Nat := turnover / 10

/-- Art. 36(4): the fine is at least the financial benefit; with Art. 36(1), the admissible
    range is [benefit, 10 % of turnover]. -/
def fineAdmissible (turnover benefit fine : Nat) : Bool :=
  decide (benefit ≤ fine) && decide (fine ≤ maxFine turnover)

/-- The cap holds for every admissible fine. -/
theorem fine_le_cap (t b f : Nat) (h : fineAdmissible t b f = true) : f ≤ t / 10 := by
  simp only [fineAdmissible, maxFine, Bool.and_eq_true, decide_eq_true_eq] at h
  exact of_decide_eq_true h.2

/-- Counterexample: when the benefit exceeds 10 % of turnover, no fine satisfies both
    Art. 36(1) and Art. 36(4). -/
theorem fineRange_empty (t b f : Nat) (h : t / 10 < b) : fineAdmissible t b f = false := by
  unfold fineAdmissible maxFine
  by_cases hf : b ≤ f
  · have : ¬ f ≤ t / 10 := by omega
    simp [hf, this]
  · simp [hf]

/-- Art. 36(5): one act constituting several infringements: only the higher fine applies. -/
def concurrentFine : List Nat → Nat
  | [] => 0
  | f :: t => max f (concurrentFine t)

theorem concurrentFine_le_cap (t : Nat) (l : List Nat) (h : ∀ f ∈ l, f ≤ t / 10) :
    concurrentFine l ≤ t / 10 := by
  induction l with
  | nil => exact Nat.zero_le _
  | cons f l ih =>
    simp only [concurrentFine]
    exact Nat.max_le.2 ⟨h f (by simp), ih (fun g hg => h g (by simp [hg]))⟩

/-- Art. 37(3): the daily periodic penalty payment: 3 % of average daily turnover in the
    preceding business year, or 2 % of average daily income for natural persons. -/
def dailyPenalty (naturalPerson : Bool) (averageDaily : Nat) : Nat :=
  if naturalPerson then averageDaily * 2 / 100 else averageDaily * 3 / 100

/-- Art. 37(4): imposed for at most six months following notification of the decision. -/
def penaltyEnd (notification : Date) : Date := notification.addMonths 6

/-- Total periodic penalty payments for `days` days of non-compliance from `start`, cut at the
    six-month limit. -/
def totalPenalty (naturalPerson : Bool) (averageDaily : Nat) (notification start : Date)
    (days : Nat) : Nat :=
  dailyPenalty naturalPerson averageDaily *
    min days ((penaltyEnd notification).toDays - start.toDays)

theorem totalPenalty_le_cap (np : Bool) (a : Nat) (n s : Date) (k : Nat) :
    totalPenalty np a n s k ≤
      dailyPenalty np a * ((penaltyEnd n).toDays - s.toDays) :=
  Nat.mul_le_mul_left _ (Nat.min_le_right _ _)

/-! ### Art. 42 and Delegated Regulation (EU) 2026/910: fees -/

/-- DR 2026/910 Art. 5(2): authorisation fee EUR 40 000, or EUR 20 000 for small providers
    opting in or leaving the temporary regime; Art. 5(3): EUR 5 000 more per endorsement or
    outsourcing request. -/
def authorisationFee (smallProvider : Bool) (requests : Nat) : Nat :=
  (if smallProvider then 20000 else 40000) + 5000 * requests

/-- DR 2026/910 Art. 7(1): recognition fee EUR 40 000. -/
def recognitionFee : Nat := 40000
/-- DR 2026/910 Art. 6(1): equivalence registration fee EUR 10 000. -/
def equivalenceRegistrationFee : Nat := 10000
/-- DR 2026/910 Art. 4(2): fixed annual fee under equivalence EUR 6 000. -/
def equivalenceAnnualFee : Nat := 6000
/-- DR 2026/910 Art. 8(1): registration fee for small providers EUR 2 000. -/
def smallRegistrationFee : Nat := 2000

/-- DR 2026/910 Art. 8(2): annual fee of a small registered provider: proportionate to its
    applicable turnover, at most 2 %; micro providers pay nothing. `proposed` is ESMA's
    proportionate amount, capped here. -/
def smallAnnualFee (micro : Bool) (applicableTurnover proposed : Nat) : Nat :=
  if micro then 0 else min proposed (applicableTurnover * 2 / 100)

/-- DR 2026/910 Art. 4(3)(c): the annual supervisory fee of a provider is the share of the
    relevant amount (ESMA's supervision budget less the fixed equivalence fees) corresponding to
    its share of applicable turnover, rounded down. -/
def annualFee (relevant turnover totalTurnover : Nat) : Nat :=
  if totalTurnover = 0 then 0 else relevant * turnover / totalTurnover

def sumList : List Nat → Nat
  | [] => 0
  | x :: t => x + sumList t

theorem sum_shares_le (r T : Nat) (l : List Nat) :
    sumList (l.map fun t => r * t / T) ≤ r * sumList l / T := by
  induction l with
  | nil => simp [sumList]
  | cons x l ih =>
    simp only [List.map, sumList]
    rw [Nat.mul_add]
    exact Nat.le_trans (Nat.add_le_add_left ih _) (div_add_div_le _ _ _)

/-- ESMA never collects more than the relevant amount: the annual fees of all providers sum to at
    most the budgeted amount (full cost recovery, Art. 42(1), without over-recovery). -/
theorem annualFees_le_relevant (r : Nat) (l : List Nat) :
    sumList (l.map fun t => annualFee r t (sumList l)) ≤ r := by
  unfold annualFee
  by_cases h : sumList l = 0
  · have hz : ∀ l : List Nat, sumList (l.map fun _ => 0) = 0 := by
      intro l; induction l with
      | nil => rfl
      | cons x l ih => simp [List.map, sumList, ih]
    simp only [h, ite_true, hz]; exact Nat.zero_le r
  · simp only [h, ite_false]
    refine Nat.le_trans (sum_shares_le r _ l) ?_
    exact Nat.div_le_of_le_mul (Nat.le_of_eq (Nat.mul_comm _ _))

/-- DR 2026/910 Art. 4(5): first-year fee, pro rata the calendar days from authorisation,
    registration or recognition to 31 December; nothing if that happens in December. -/
def firstYearFee (base : Nat) (granted : Date) : Nat :=
  if granted.month = 12 then 0
  else
    let endOfYear : Date := ⟨granted.year, 12, 31⟩
    base * (endOfYear.toDays - granted.toDays) / daysInYear granted.year

/-- A December authorisation is free for the first year. -/
theorem december_free (b y d : Nat) : firstYearFee b ⟨y, 12, d⟩ = 0 := by
  simp [firstYearFee]

/-! ### Art. 51: transitional regime for providers already operating -/

/-- Whether an existing (non-small) provider may continue to operate on day `d` under Art. 51(1)
    and (2): it must have notified by 2 August 2026 and applied by 2 November 2026; while its
    application is pending it stays on the register. `decided` gives the day and outcome. -/
def existingMayOperate (notified : Option Date) (applied : Option Date)
    (decided : Option (Date × Bool)) (d : Date) : Bool :=
  if d < application then true
  else
    match notified with
    | none => false
    | some n =>
      decide (n ≤ notifyBy) &&
      match applied with
      | none => decide (d ≤ applyBy)
      | some a =>
        decide (a ≤ applyBy) &&
        match decided with
        | none => true
        | some (dd, granted) => decide (d < dd) || granted

/-- A provider that never notified must stop when the Regulation starts to apply. -/
theorem no_notification_stop (a : Option Date) (x : Option (Date × Bool)) :
    existingMayOperate none a x application = false := by
  unfold existingMayOperate
  rw [ite_eq_right (show ¬ application < application from Nat.lt_irrefl _)]

/-- A provider that notified on time but did not apply must stop after 2 November 2026. -/
theorem notified_not_applied :
    existingMayOperate (some ⟨2026, 7, 20⟩) none none ⟨2026, 11, 2⟩ = true ∧
    existingMayOperate (some ⟨2026, 7, 20⟩) none none ⟨2026, 11, 3⟩ = false := by decide

end ESGRatings

end EuLaw.Finance.SustainableFinance
