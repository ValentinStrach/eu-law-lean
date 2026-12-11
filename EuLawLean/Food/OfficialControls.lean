import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Agriculture.AnimalTransport
import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Official Controls Regulation (EU) 2017/625

Regulation (EU) 2017/625 of the European Parliament and of the Council of 15 March 2017 on
official controls and other official activities performed to ensure the application of food and
feed law, rules on animal health and welfare, plant health and plant protection products
(Official Controls Regulation) (OJ L 95, 7.4.2017, p. 1), ELI
<http://data.europa.eu/eli/reg/2017/625/oj>.

Version used: consolidated version 02017R0625-20250105, retrieved from CELLAR. It includes M1
Delegated Regulation (EU) 2019/478 (it replaced Art. 47(1)(b), now listing hay and straw and
composite products), M2 Delegated Regulation (EU) 2019/2127 (transitional dates of Arts. 149(1)
and 165(2)), M3 Regulation (EU) 2021/1756 (among others Art. 1(4)(c), Art. 18(7) and
Art. 47(1)(e)) and M4 Regulation (EU) 2024/3115 (Art. 66(5a)), and the corrigendum OJ L 137, 24.5.2017, p. 40. Two later amending acts recorded
by CELLAR were read in this run and are not modelled: Regulation (EU) 2026/1392 (forest
reproductive material), whose Art. 36 inserts an Art. 1(2a) applying a list of articles of this
Regulation to controls under that Regulation and adds "and (2a)" to several references, applies
from 17 July 2031 (its Art. 39); Regulation (EU) 2026/1388 (new genomic techniques), whose
Art. 37 amends only Art. 23, applies from 17 July 2028 (its Art. 38). Neither changes the
provisions modelled here as they apply today. Pending proposals were not checked against their
text; none is modelled.

Units: Annex IV has amounts down to EUR 0,002, so fees are in thousandths of a euro
(all amounts below are `Nat` values in that unit). Weights in Chapter I are in kilograms (EUR 9 per tonne is 9 thousandths of a
euro per kilogram); Chapter II quantities are in whole tonnes.

Checked figures and rules:
* Art. 1(1): the six subject matters. Art. 1(2)(a) to (j): the ten areas (food, GMO release
  for food and feed, feed, animal health, animal by-products, animal welfare, plant health,
  plant protection products and sustainable use of pesticides except application equipment,
  organic production, PDO, PGI and TSG). Art. 1(3): entry into and export from the Union.
  Art. 1(4): exclusion of Regulation 1308/2013 (except Art. 89 checks under Regulation
  1306/2013 identifying possible fraud on marketing standards), Directive 2010/63 and
  Regulation 2019/6 (except its Art. 118(1)). Art. 1(5): the articles that also apply to other
  official activities.
* Art. 2(1), (2): official controls and other official activities. Art. 3(12): food as in
  Art. 2 of Regulation 178/2002 (`GeneralFoodLaw.isFood`).
* Art. 9(1): controls on all operators, regularly, on a risk basis (factors (a) to (e)).
  Art. 9(4): no prior notice unless necessary and duly justified; on operator request the
  authority chooses; prior notice does not preclude unannounced controls. Art. 9(6): same
  manner for Union market, export and entry. Art. 9(7): arrival reporting only to the extent
  strictly necessary.
* Art. 35(1) to (4): second expert opinion at the operator's own expense (documentary review by
  another expert); sufficient quantity on request or information that it cannot be taken; not
  for quarantine pests (area (g)); optional dispute review by another official laboratory;
  no suspensive effect on prompt action.
* Art. 47(1)(a) to (f), (4): categories controlled at the border control post of first
  arrival; non-commercial consignments of categories (a) to (c). Art. 48(a) to (h): categories
  that delegated acts may exempt. Art. 49(1) to (3): documentary, identity and physical checks;
  who performs physical checks; systematic welfare controls of transported animals.
  Art. 54(1) to (3): documentary checks on all consignments; identity and physical checks at a
  risk-based frequency above zero. Art. 55(1) to (3): who takes the decision; the derogation
  for fishery products and live bivalve molluscs, echinoderms, tunicates and marine
  gastropods. Art. 56(1), (3) to (5): the CHED, prior notification before physical arrival,
  finalisation.
* Art. 66(1), (3) to (7): official detention and refusal of entry, the three orders, hearing,
  partial action, notification (and the Art. 66(5a) exemption added by M4), consignments not
  presented, costs. Art. 72(1), (2): conditions of re-dispatch.
* Art. 78(2), Arts. 79 to 85: mandatory fees (Art. 79(1): cost under Art. 82(1) or the
  Annex IV amounts; Art. 79(2): cost recovery; Art. 79(3) reductions for Chapter II of
  Annex IV; Art. 79(4) uneconomical collection; Art. 79(5) not for areas (i) and (j)); other
  fees (Art. 80); eligible costs (Art. 81, with training for the initial qualification
  excluded); calculation and caps (Art. 82); complaints, no refund (Art. 83); payment
  (Art. 84); transparency (Art. 85).
* Annex IV, Chapter I (all eight points) and Chapter II, points I, II, III and V.
* Art. 138(1) to (4): actions on established non-compliance, notice with reasons and appeal
  information, costs on the operator. Art. 139: penalties notified by 14 December 2019; floor
  for fraudulent practices.
* Art. 167: entry into force on the twentieth day after publication (27 April 2017);
  application from 14 December 2019, Art. 163 from 28 April 2017, Arts. 92 to 101 from
  29 April 2018, Art. 34(1) to (3), Art. 37(4)(e) and (5) in area (g) from 29 April 2022.
  Art. 149(1) and Art. 165(2) (as amended by M2): Art. 54(1) and (3) apply to plant health
  consignments only from 14 December 2022; composite products lists of Art. 47(2)(a) from
  21 April 2021; control points of Art. 53(1)(a) for plant health from 14 December 2020.

Difference from the figures given in the request: the request asked to prove that the fee is at
least the Annex IV minimum. Art. 79(1) does not set a minimum: the authority charges either the
cost under Art. 82(1) (point (a)) or "the amounts provided for in Annex IV" (point (b)), and
Art. 79(3) allows reductions for Chapter II activities. The model proves that the Annex IV
method gives exactly the Annex IV amount, that cost-based fees never exceed the cost, and gives
a counterexample where a lawful fee is below the Annex IV amount (`annexIV_not_a_floor`).

Case law (operative parts read on CELLAR in this run):
* C-626/24 PRAGON (21 May 2026): Art. 9(7) precludes national legislation requiring any
  operator receiving food supplements from another Member State to report their arrival in
  advance with information for risk analysis and planning; Art. 9(7) allows reporting only in
  exceptional circumstances where strictly necessary, absent less restrictive measures
  (paragraph 49). Here: `ArrivalReporting`, `pragon_precluded`.
* C-477/18 and C-478/18 Gosschalk (19 December 2019), on the predecessor Regulation 882/2004:
  salaries of administrative and support staff may count as costs of official controls
  (point 1). Art. 81(a) now names support and administrative staff expressly.
* C-586/20, also linked to the Regulation by CELLAR, was not read (its text could not be
  retrieved in this run) and is not relied on.

Assumptions:
* Annex IV, Chapter I, standard scale: "EUR 55 per consignment, up to 6 tonnes, and EUR 9 per
  tonne, over 6 and up to 46 tonnes" is read as EUR 55 plus EUR 9 for each tonne above
  6 tonnes (the other reading, EUR 9 per tonne of the whole weight, would charge less for
  6,001 tonnes than for 6 tonnes). The fee is pro rata per kilogram.
* Annex IV, Chapter I, point VIII(c): "for each additional 1 000 units" (or 10 kg, 100 kg,
  10 m3, 25 000 kg) counts every commenced block.
* Annex IV, Chapter II, point IV (milk: "1 EUR per 30 tonnes and 0,5 EUR/tonne thereafter")
  is not modelled because its first limb is ambiguous.
* Art. 9(1): "regularly ... with appropriate frequency" is modelled as a frequency plan that is
  positive for every operator and non-decreasing in the risk score; the weighting of factors
  (a) to (e) is the authority's and is an input.
* Art. 35(2)(b): the duty to inform that a sufficient quantity cannot be taken does not depend
  on a request by the operator.
* Art. 47(4): non-commercial consignments are covered only in categories (a) to (c); whether
  acts under points (d) to (f) cover them is for those acts.
* Art. 82(2): non-discrimination by distance is modelled as a travel component that is the
  same whatever the distance of the operator's premises from the authority.
* Art. 139(2): "reflect, in accordance with national law, at least" is read as a floor on the
  financial penalty equal to the economic advantage or to the national percentage of turnover.
* The frequency rates of identity and physical checks (Art. 54(3) implementing acts) were not
  read; they are parameters in basis points.
-/

namespace EuLaw.Food.OfficialControls

open EuLaw.Time

/-! ## Art. 1: subject matter and scope -/

/-- Art. 1(1)(a) to (f): the matters for which the Regulation lays down rules. -/
inductive SubjectMatter where
  /-- (a) official controls and other official activities of Member State authorities. -/
  | officialControls
  /-- (b) financing of official controls. -/
  | financing
  /-- (c) administrative assistance and cooperation. -/
  | assistance
  /-- (d) Commission controls in Member States and third countries. -/
  | commissionControls
  /-- (e) conditions for animals and goods entering the Union. -/
  | entryConditions
  /-- (f) the computerised information system (IMSOC). -/
  | informationSystem
  deriving DecidableEq, Repr

/-- Art. 1(1): the six subject matters. -/
def subjectMatters : List SubjectMatter :=
  [.officialControls, .financing, .assistance, .commissionControls, .entryConditions,
   .informationSystem]

/-- Art. 1(1): the list is complete. -/
theorem subjectMatters_complete (s : SubjectMatter) : s ∈ subjectMatters := by
  cases s <;> decide

/-- Art. 1(2)(a) to (j): the areas whose rules the official controls verify. -/
inductive Area where
  /-- (a) food, food safety, integrity, wholesomeness, fair trade, food contact materials. -/
  | food
  /-- (b) deliberate release of GMOs for food and feed production. -/
  | gmoRelease
  /-- (c) feed and feed safety. -/
  | feed
  /-- (d) animal health requirements. -/
  | animalHealth
  /-- (e) animal by-products and derived products. -/
  | animalByProducts
  /-- (f) animal welfare requirements. -/
  | animalWelfare
  /-- (g) protective measures against pests of plants. -/
  | plantHealth
  /-- (h) plant protection products and sustainable use of pesticides (Regulation 1107/2009,
      modelled in `Chemicals.PlantProtection`). -/
  | plantProtectionProducts
  /-- (i) organic production and labelling. -/
  | organic
  /-- (j) PDO, PGI and TSG. -/
  | qualitySchemes
  deriving DecidableEq, Repr

/-- Art. 1(4)(a) to (c): acts whose verification is outside the Regulation. -/
inductive ExcludedAct where
  /-- (a) Regulation (EU) No 1308/2013 (CMO). -/
  | cmo
  /-- (b) Directive 2010/63/EU (animals used for scientific purposes). -/
  | scientificAnimals
  /-- (c) Regulation (EU) 2019/6 (veterinary medicinal products), inserted by M3. -/
  | veterinaryMedicines
  deriving DecidableEq, Repr

/-- Art. 1(2) and (4): the body of rules a control verifies. -/
inductive RuleSet where
  /-- Rules in one of the areas of Art. 1(2). -/
  | area (a : Area)
  /-- An act excluded by Art. 1(4). -/
  | excluded (e : ExcludedAct)
  /-- Any other rules. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(3) and Art. 9(6): where the animals or goods are. -/
inductive Flow where
  /-- Available on the Union market. -/
  | unionMarket
  /-- Entering the Union. -/
  | entering
  /-- To be exported from the Union. -/
  | export
  deriving DecidableEq, Repr

/-- Art. 1(2) to (4): the facts deciding whether a control falls within the Regulation. -/
structure ControlTarget where
  /-- The rules verified. -/
  rules : RuleSet
  /-- Art. 1(2): rules established at Union level, or by Member States to apply Union law. -/
  appliesUnionLegislation : Bool := true
  /-- Art. 1(2)(h): the control concerns pesticides application equipment. -/
  pesticideApplicationEquipment : Bool := false
  /-- Art. 1(4)(a): an Art. 89 check under Regulation 1306/2013 identifying possible fraud or
      deception on the marketing standards of Arts. 73 to 91 of Regulation 1308/2013. -/
  cmoFraudCheck : Bool := false
  /-- Art. 1(4)(c): the control verifies Art. 118(1) of Regulation 2019/6. -/
  vmpArticle118 : Bool := false
  /-- Art. 1(3): where the animals or goods are. -/
  flow : Flow := .unionMarket
  deriving DecidableEq, Repr

/-- Art. 1(2) to (4): the control falls within the Regulation. -/
def inScope (t : ControlTarget) : Bool :=
  t.appliesUnionLegislation &&
  (match t.rules with
   | .area .plantProtectionProducts => !t.pesticideApplicationEquipment
   | .area _ => true
   | .excluded .cmo => t.cmoFraudCheck
   | .excluded .scientificAnimals => false
   | .excluded .veterinaryMedicines => t.vmpArticle118
   | .other => false)

/-- Art. 1(3) and Art. 9(6): the scope does not depend on whether the goods are on the Union
    market, entering or to be exported. -/
theorem inScope_flow_irrelevant (t : ControlTarget) (f : Flow) :
    inScope { t with flow := f } = inScope t := rfl

/-- Art. 1(2): every area is covered when it applies Union legislation (except pesticides
    application equipment in area (h)). -/
theorem area_inScope (a : Area) (h : a ≠ .plantProtectionProducts) :
    inScope { rules := .area a } = true := by
  cases a <;> first | rfl | exact absurd rfl h

/-- Art. 1(4)(b): controls under Directive 2010/63 are never within the Regulation. -/
theorem scientificAnimals_excluded (t : ControlTarget) (h : t.rules = .excluded .scientificAnimals) :
    inScope t = false := by
  simp [inScope, h]

/-- Art. 1(4)(a): CMO checks are within the Regulation only through the fraud proviso. -/
theorem cmo_only_fraud (t : ControlTarget) (h : t.rules = .excluded .cmo)
    (hs : inScope t = true) : t.cmoFraudCheck = true := by
  simp [inScope, h] at hs
  exact hs.2

/-- Art. 1(5): articles applying also to other official activities (Art. 12 only in its
    paragraphs (2) and (3), Art. 112 only in its point (b)). -/
def otherActivitiesArticles : List Nat :=
  [4, 5, 6, 8, 12, 15] ++ List.range' 18 10 ++ List.range' 31 4 ++ List.range' 37 6 ++ [78] ++
    List.range' 86 23 ++ [112] ++ List.range' 130 12

/-- Art. 1(5): whether Article `n` also applies to other official activities. -/
def appliesToOtherActivities (n : Nat) : Bool := otherActivitiesArticles.contains n

/-- Art. 1(5): Art. 78 (adequate resources) applies to other official activities, but Art. 9
    (risk-based frequency) and Art. 79 (mandatory fees) do not. -/
theorem art1_5_examples :
    appliesToOtherActivities 78 = true ∧ appliesToOtherActivities 9 = false ∧
      appliesToOtherActivities 79 = false ∧ appliesToOtherActivities 141 = true ∧
      appliesToOtherActivities 142 = false := by
  decide

/-! ## Arts. 2 and 3: official controls, other official activities, food -/

/-- Art. 2(1) and (2): activities of the competent authorities. -/
inductive Activity where
  /-- Art. 2(1)(a): verifying compliance by operators. -/
  | verifyOperatorCompliance
  /-- Art. 2(1)(b): verifying that animals or goods meet requirements, including for the
      issuance of an official certificate. -/
  | verifyAnimalsGoods
  /-- Art. 2(2): verifying the presence of animal diseases or pests of plants. -/
  | surveillance
  /-- Art. 2(2): preventing, containing or eradicating diseases or pests. -/
  | diseaseControl
  /-- Art. 2(2): granting authorisations or approvals. -/
  | authorisation
  /-- Art. 2(2): issuing official certificates or official attestations. -/
  | certification
  deriving DecidableEq, Repr

/-- Art. 2(1): the activity is an official control (otherwise an other official activity). -/
def Activity.isOfficialControl : Activity → Bool
  | .verifyOperatorCompliance | .verifyAnimalsGoods => true
  | _ => false

/-- Art. 2(1)(b) and (2): checking goods for a certificate is an official control; issuing the
    certificate is an other official activity. -/
theorem certificate_check_vs_issue :
    Activity.verifyAnimalsGoods.isOfficialControl = true ∧
      Activity.certification.isOfficialControl = false := ⟨rfl, rfl⟩

/-- Art. 3(12): 'food' has the meaning of Art. 2 of Regulation 178/2002. -/
def isFood (s : GeneralFoodLaw.Substance) : Bool := GeneralFoodLaw.isFood s

/-- Art. 3(12), (13) with Art. 1(2)(c): feed is not food, but controls on feed are within the
    Regulation under area (c). -/
theorem feed_not_food_but_covered (s : GeneralFoodLaw.Substance)
    (h : s.exclusion = some .feed) :
    isFood s = false ∧ inScope { rules := .area .feed } = true :=
  ⟨GeneralFoodLaw.excluded_not_food s .feed h, rfl⟩

/-! ## Art. 9: general rules on official controls -/

/-- Art. 9(1)(a) to (e): risk factors, each scored by the competent authority. -/
structure RiskFactors where
  /-- (a) identified risks (animals and goods, activities, location, use of products). -/
  identifiedRisks : Nat
  /-- (b) likelihood that consumers might be misled. -/
  misleading : Nat
  /-- (c) past record of the operator (higher is worse). -/
  pastRecord : Nat
  /-- (d) unreliability of own controls (higher is less reliable). -/
  ownControls : Nat
  /-- (e) information indicating non-compliance. -/
  nonComplianceInfo : Nat
  deriving DecidableEq, Repr

/-- Art. 9(1): the risk score, the sum of the five factors. -/
def RiskFactors.score (r : RiskFactors) : Nat :=
  r.identifiedRisks + r.misleading + r.pastRecord + r.ownControls + r.nonComplianceInfo

/-- Art. 9(1)(c): a worse compliance record never lowers the score. -/
theorem score_mono_pastRecord (r : RiskFactors) {a b : Nat} (h : a ≤ b) :
    ({ r with pastRecord := a } : RiskFactors).score ≤ ({ r with pastRecord := b } : RiskFactors).score := by
  simp only [RiskFactors.score]
  omega

/-- Art. 9(1): a frequency plan gives the number of official controls per reference period for
    each risk score. -/
abbrev FrequencyPlan := Nat → Nat

/-- Art. 9(1): controls on all operators regularly (positive frequency) and on a risk basis
    (non-decreasing in the score). -/
def Art9Compliant (p : FrequencyPlan) : Prop :=
  (∀ s, 0 < p s) ∧ (∀ a b, a ≤ b → p a ≤ p b)

/-- Art. 9(1): a plan with one control plus one for each ten points of risk complies. -/
theorem stepPlan_compliant : Art9Compliant (fun s => 1 + s / 10) := by
  refine ⟨fun s => by show 0 < 1 + s / 10; omega, fun a b h => ?_⟩
  show 1 + a / 10 ≤ 1 + b / 10
  have := Nat.div_le_div_right (c := 10) h
  omega

/-- Art. 9(1): a plan leaving low-risk operators without any control does not comply ("all
    operators"). -/
theorem lowRiskZero_not_compliant : ¬ Art9Compliant (fun s => s / 10) := by
  intro h
  have := h.1 0
  simp at this

/-- Art. 9(4): prior notice or none. -/
inductive Notice where
  | unannounced
  | prior
  deriving DecidableEq, Repr

/-- Art. 9(4): facts on prior notice. -/
structure NoticeCase where
  /-- The control is performed at the request of the operator. -/
  operatorRequest : Bool := false
  /-- Notice is necessary and duly justified for the control to be carried out. -/
  necessaryAndJustified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(4): whether the control may be performed with the given notice. -/
def noticeLawful (c : NoticeCase) : Notice → Bool
  | .unannounced => true
  | .prior => c.operatorRequest || c.necessaryAndJustified

/-- Art. 9(4), first and third sentences: an unannounced control is always possible, even
    where controls with notice are also planned. -/
theorem unannounced_always (c : NoticeCase) : noticeLawful c .unannounced = true := rfl

/-- Art. 9(4), first sentence: prior notice needs justification or an operator request. -/
theorem prior_needs_ground (c : NoticeCase) (h : noticeLawful c .prior = true) :
    c.operatorRequest = true ∨ c.necessaryAndJustified = true := by
  simpa [noticeLawful] using h

/-- Art. 9(7): a national obligation on operators to report the arrival of animals or goods
    delivered from another Member State. -/
structure ArrivalReporting where
  /-- The goods come from another Member State. -/
  fromOtherMemberState : Bool := true
  /-- Strictly necessary for the organisation of official controls, absent less restrictive
      measures (C-626/24, paragraph 49). -/
  strictlyNecessary : Bool
  /-- Exceptional circumstances (C-626/24, paragraph 49). -/
  exceptionalCircumstances : Bool
  deriving DecidableEq, Repr

/-- Art. 9(7) as interpreted in C-626/24: the obligation is allowed only within those limits. -/
def arrivalReportingLawful (r : ArrivalReporting) : Bool :=
  r.fromOtherMemberState && r.strictlyNecessary && r.exceptionalCircumstances

/-- C-626/24 PRAGON: the Czech obligation on any operator receiving food supplements from
    another Member State to report their arrival in advance was not shown to be strictly
    necessary, nor to meet exceptional circumstances (paragraph 62). -/
def pragon : ArrivalReporting :=
  { strictlyNecessary := false, exceptionalCircumstances := false }

/-- C-626/24 operative part: Art. 9(7) precludes that legislation. -/
theorem pragon_precluded : arrivalReportingLawful pragon = false := rfl

/-- Art. 9(7): non-vacuity, a strictly necessary obligation in exceptional circumstances. -/
theorem arrivalReporting_possible :
    arrivalReportingLawful { strictlyNecessary := true, exceptionalCircumstances := true } = true :=
  rfl

/-! ## Art. 35: second expert opinion -/

/-- Art. 35: facts about the sampling. -/
structure SamplingCase where
  /-- Art. 35(1): animals or goods subject to sampling, analysis, test or diagnosis in official
      controls. -/
  sampled : Bool := true
  /-- Art. 35(2): relevant, appropriate and technically feasible (prevalence of the hazard,
      perishability, available substrate). -/
  feasible : Bool := true
  /-- Art. 35(2)(a): the operator requested a sufficient quantity. -/
  operatorRequest : Bool := false
  /-- Art. 35(2)(a), (b): a sufficient quantity can be taken. -/
  sufficientPossible : Bool := true
  /-- Art. 35(2), last subparagraph: presence of quarantine pests (area (g)). -/
  quarantinePest : Bool := false
  deriving DecidableEq, Repr

/-- Art. 35(1): the operator has the right to a second expert opinion. -/
def secondOpinionRight (c : SamplingCase) : Bool := c.sampled

/-- Art. 35(1) and (3): who pays. -/
inductive Payer where
  | operator
  | authority
  deriving DecidableEq, Repr

/-- Art. 35(1) and (3): the second opinion and the dispute review are at the operator's own
    expense. -/
def secondOpinionPayer : Payer := .operator

/-- Art. 35(2): the authority's duty when sampling. -/
inductive SampleDuty where
  /-- (a) take a quantity sufficient for a second opinion and a review. -/
  | takeSufficient
  /-- (b) inform the operator that a sufficient quantity cannot be taken. -/
  | informOperator
  /-- No duty under Art. 35(2). -/
  | noDuty
  deriving DecidableEq, Repr

/-- Art. 35(2): the duty that applies. -/
def sampleDuty (c : SamplingCase) : SampleDuty :=
  if c.sampled && c.feasible && !c.quarantinePest then
    if !c.sufficientPossible then .informOperator
    else if c.operatorRequest then .takeSufficient
    else .noDuty
  else .noDuty

/-- Art. 35(2), last subparagraph: no Art. 35(2) duty for quarantine pests, while the right of
    Art. 35(1) remains. -/
theorem quarantine_no_duty (c : SamplingCase) (h : c.quarantinePest = true) :
    sampleDuty c = .noDuty ∧ secondOpinionRight c = c.sampled := by
  simp [sampleDuty, secondOpinionRight, h]

/-- Art. 35(3): a Member State may provide for a documentary review of the initial analysis
    and, where appropriate, another analysis by another official laboratory, on a dispute. -/
def disputeReviewAvailable (memberStateOption dispute : Bool) : Bool := memberStateOption && dispute

/-- Art. 35(4): prompt action against a risk is required whatever the second opinion. -/
def promptActionRequired (riskIdentified _secondOpinionRequested : Bool) : Bool := riskIdentified

/-- Art. 35(4): requesting a second opinion has no suspensive effect. -/
theorem secondOpinion_not_suspensive (r : Bool) :
    promptActionRequired r true = promptActionRequired r false := rfl

/-! ## Arts. 47 to 56: border control posts -/

/-- Art. 47(1)(a) to (f): categories of animals and goods controlled at the border control
    post of first arrival. -/
inductive Category where
  /-- (a) animals. -/
  | animals
  /-- (b) products of animal origin, germinal products, animal by-products, hay and straw,
      composite products (as amended by M1). -/
  | animalProducts
  /-- (c) plants, plant products and other objects listed under Arts. 72(1) and 74(1) of
      Regulation 2016/2031. -/
  | plants
  /-- (d) goods under a temporary increase of official controls. -/
  | increasedControls
  /-- (e) animals and goods under an emergency measure (as amended by M3). -/
  | emergencyMeasure
  /-- (f) animals and goods under entry conditions or measures to be checked on entry. -/
  | entryConditions
  deriving DecidableEq, Repr

/-- Art. 47(1)(a) to (c): the core categories. -/
def Category.isCore : Category → Bool
  | .animals | .animalProducts | .plants => true
  | _ => false

/-- Art. 48(a) to (h): categories that delegated acts may exempt from Art. 47. -/
inductive ExemptionGround where
  | tradeSamples | scientific | onBoardConsumption | personalLuggage | smallConsignments
  | petAnimals | treatedGoods | lowRisk
  deriving DecidableEq, Repr

/-- Art. 47 and 48: a consignment entering the Union. -/
structure Consignment where
  /-- Art. 47(1): its category. -/
  category : Category
  /-- Art. 47(4): of a non-commercial nature. -/
  nonCommercial : Bool := false
  /-- Art. 47(4): an act under Art. 47(1)(d) to (f) provides otherwise for non-commercial
      consignments. -/
  nonCommercialCarveOut : Bool := false
  /-- Art. 48: exempted by a delegated act on one of the grounds of Art. 48. -/
  exemption : Option ExemptionGround := none
  deriving DecidableEq, Repr

/-- Art. 47(1), (4) and Art. 48: the consignment is subject to official controls at the border
    control post. -/
def subjectToBCP (c : Consignment) : Bool :=
  c.exemption.isNone && (!c.nonCommercial || (c.category.isCore && !c.nonCommercialCarveOut))

/-- Art. 47(1): every commercial, non-exempted consignment of the six categories is controlled. -/
theorem commercial_subject (k : Category) : subjectToBCP { category := k } = true := rfl

/-- Art. 47(4): a non-commercial consignment of plants is controlled unless an act provides
    otherwise. -/
theorem nonCommercial_plants :
    subjectToBCP { category := .plants, nonCommercial := true } = true ∧
      subjectToBCP { category := .plants, nonCommercial := true, nonCommercialCarveOut := true } = false :=
  ⟨rfl, rfl⟩

/-- Art. 54(1), (2) and Art. 49(1): the checks performed on a consignment. -/
structure Checks where
  documentary : Bool
  identity : Bool
  physical : Bool
  deriving DecidableEq, Repr

/-- Art. 54(1), (2): documentary checks always; identity and physical checks when selected under
    the risk-based frequency. -/
def checksFor (identitySelected physicalSelected : Bool) : Checks :=
  ⟨true, identitySelected, physicalSelected⟩

/-- Art. 54(1): all consignments get documentary checks. -/
theorem documentary_always (i p : Bool) : (checksFor i p).documentary = true := rfl

/-- Art. 54(3): a frequency rate in basis points is lawful only above zero (and at most
    100 %). -/
def frequencyRateLawful (bp : Nat) : Bool := decide (0 < bp) && decide (bp ≤ 10000)

/-- Art. 54(3): a zero frequency is excluded. -/
theorem zero_rate_unlawful : frequencyRateLawful 0 = false := rfl

/-- Art. 54(1) and (3) apply from 14 December 2019 (Art. 149(1)), but for plant health
    consignments only from 14 December 2022 (Art. 165(2), third subparagraph, as amended
    by M2). -/
def art54ApplicationDate (plantHealth : Bool) : Date :=
  if plantHealth then ⟨2022, 12, 14⟩ else ⟨2019, 12, 14⟩

/-- Art. 49(2) and Art. 55: goods at the border control post. -/
inductive Goods where
  /-- Animals other than aquatic animals. -/
  | terrestrialAnimals
  /-- Aquatic animals. -/
  | aquaticAnimals
  /-- Meat and edible meat offal. -/
  | meat
  /-- Fishery products and live bivalve molluscs, echinoderms, tunicates and marine
      gastropods intended for human consumption (Art. 55(3)). -/
  | fisheryProducts
  /-- Other products of animal origin. -/
  | otherAnimalProducts
  /-- Germinal products. -/
  | germinalProducts
  /-- Animal by-products. -/
  | animalByProducts
  /-- Plants, plant products and other objects. -/
  | plants
  deriving DecidableEq, Repr

/-- Art. 49(2) and Art. 55(2), (3): officers. -/
inductive Officer where
  | officialVeterinarian
  /-- Staff trained under Art. 49(5) and designated by the competent authorities. -/
  | trainedStaff
  | plantHealthOfficer
  deriving DecidableEq, Repr

/-- Art. 49(2)(a) to (c): who may perform the physical checks (trained staff may only assist
    the official veterinarian for terrestrial animals and meat). -/
def mayPerformPhysical : Goods → Officer → Bool
  | .terrestrialAnimals, o | .meat, o => o == .officialVeterinarian
  | .plants, o => o == .plantHealthOfficer
  | _, o => o == .officialVeterinarian || o == .trainedStaff

/-- Art. 55(2), (3): who may take the decision on the consignment; `derogation` is the Member
    State's choice under Art. 55(3). -/
def mayDecide (derogation : Bool) : Goods → Officer → Bool
  | .plants, o => o == .plantHealthOfficer
  | .fisheryProducts, o => o == .officialVeterinarian || (derogation && o == .trainedStaff)
  | _, o => o == .officialVeterinarian

/-- Art. 49(2)(b) and Art. 55(2)(a): trained staff may check aquatic animals physically, but
    the decision stays with the official veterinarian. -/
theorem aquatic_check_vs_decision (d : Bool) :
    mayPerformPhysical .aquaticAnimals .trainedStaff = true ∧
      mayDecide d .aquaticAnimals .trainedStaff = false := ⟨rfl, rfl⟩

/-- Art. 49(3): animals being transported are systematically controlled for welfare. -/
def welfareControlSystematic (g : Goods) : Bool :=
  g == .terrestrialAnimals || g == .aquaticAnimals

/-- Art. 56: the state of a CHED. -/
structure CHED where
  /-- Art. 56(1), (4): the operator submitted its part into IMSOC (time of submission). -/
  submittedAt : Option Nat
  /-- Art. 56(4): time of physical arrival in the Union. -/
  arrival : Nat
  documentaryDone : Bool := false
  identityRequired : Bool := false
  identityDone : Bool := false
  physicalRequired : Bool := false
  physicalDone : Bool := false
  /-- Art. 56(5)(b): results of physical checks available. -/
  physicalResults : Bool := false
  /-- Art. 56(5)(c): decision under Art. 55 taken and recorded on the CHED. -/
  decisionRecorded : Bool := false
  deriving DecidableEq, Repr

/-- Art. 56(3)(a), (4): prior notification before the physical arrival. -/
def CHED.preNotified (c : CHED) : Bool :=
  match c.submittedAt with
  | some t => decide (t < c.arrival)
  | none => false

/-- Art. 56(5)(a) to (c): the authority may finalise the CHED. -/
def CHED.mayFinalise (c : CHED) : Bool :=
  c.documentaryDone && (!c.identityRequired || c.identityDone) &&
    (!c.physicalRequired || (c.physicalDone && c.physicalResults)) && c.decisionRecorded

/-- Art. 56(5)(c): no finalisation without a recorded decision. -/
theorem finalise_needs_decision (c : CHED) (h : c.mayFinalise = true) :
    c.decisionRecorded = true := by
  simp only [CHED.mayFinalise, Bool.and_eq_true] at h
  exact h.2

/-- Art. 56(5)(b): no finalisation of a CHED requiring physical checks before their results. -/
theorem finalise_needs_results (c : CHED) (hp : c.physicalRequired = true)
    (h : c.mayFinalise = true) : c.physicalResults = true := by
  simp [CHED.mayFinalise, hp] at h
  exact h.1.2.2

/-! ## Arts. 66 and 72: non-compliant consignments -/

/-- Art. 66(1), (6): the consignment must be placed under official detention (and, if
    non-compliant, refused entry). -/
def mustDetain (presented presentedProperly compliant : Bool) : Bool :=
  !presented || !presentedProperly || !compliant

/-- Art. 66(6): a consignment without prior notification by CHED is retained. -/
theorem no_ched_detained (c : CHED) (h : c.preNotified = false) (comp : Bool) :
    mustDetain true c.preNotified comp = true := by
  simp [mustDetain, h]

/-- Art. 66(3)(a) to (c): the orders to the operator. -/
inductive Order where
  | destroy
  | redispatch
  | specialTreatment
  deriving DecidableEq, Repr

/-- Art. 66(3), fourth subparagraph: the operator is heard unless immediate action is needed
    against a risk. -/
def hearingRequired (immediateActionNeeded : Bool) : Bool := !immediateActionNeeded

/-- Art. 66(4)(a) to (c): action on part of a consignment only. -/
def partialActionAllowed (ensuresCompliance noRisk noDisruption : Bool) : Bool :=
  ensuresCompliance && noRisk && noDisruption

/-- Art. 66(5)(a) to (e): addressees of the notification via IMSOC. -/
inductive Addressee where
  | commission | otherMemberStates | customs | thirdCountryOfOrigin | operator
  deriving DecidableEq, Repr

/-- Art. 66(5) and (5a) (inserted by M4): plants in passengers' luggage or postal parcels for
    personal use whose only defect is the missing phytosanitary certificate are recorded and
    reported annually instead of notified. -/
def notificationAddressees (personalPlantsNoCertificateOnly : Bool) : List Addressee :=
  if personalPlantsNoCertificateOnly then []
  else [.commission, .otherMemberStates, .customs, .thirdCountryOfOrigin, .operator]

/-- Art. 66(7) and Art. 138(4): measures are at the operator's expense. -/
def measuresPayer : Payer := .operator

/-- Art. 72(1) and (2): the facts of a re-dispatch. -/
structure Redispatch where
  /-- (a) the destination is agreed with the operator. -/
  destinationAgreed : Bool
  /-- (b) the operator informed in writing that the third country was told the reasons. -/
  thirdCountryInformed : Bool
  /-- (c) the destination is the third country of origin. -/
  destinationIsOrigin : Bool
  /-- (c) the third country of destination agreed and notified readiness to accept. -/
  destinationAccepts : Bool
  /-- (d) a consignment of animals. -/
  animals : Bool := false
  /-- (d) compliance with animal welfare requirements. -/
  welfareCompliant : Bool := true
  /-- Art. 72(2): goods of Art. 47(1)(c). -/
  plantGoods : Bool := false
  deriving DecidableEq, Repr

/-- Art. 72(1), (2): the re-dispatch is allowed. -/
def redispatchAllowed (r : Redispatch) : Bool :=
  r.destinationAgreed &&
    (r.plantGoods || (r.thirdCountryInformed && (r.destinationIsOrigin || r.destinationAccepts))) &&
    (!r.animals || r.welfareCompliant)

/-- Art. 72(2): for plant goods conditions (b) and (c) do not apply. -/
theorem plant_redispatch (r : Redispatch) (hp : r.plantGoods = true) (ha : r.animals = false)
    (hd : r.destinationAgreed = true) : redispatchAllowed r = true := by
  simp [redispatchAllowed, hp, ha, hd]

/-! ## Annex IV: amounts of fees or charges -/

/-- Annex IV, Chapter I, points I(a), II, III(a), IV, V(a), VI(a): EUR 55 up to 6 tonnes, plus
    EUR 9 per tonne over 6 and up to 46 tonnes, or EUR 420 over 46 tonnes (weight in kg). -/
def standardScale (kg : Nat) : Nat :=
  if kg ≤ 6000 then 55000 else if kg ≤ 46000 then 55000 + 9 * (kg - 6000) else 420000

/-- Annex IV, Chapter I: the standard scale never decreases with the weight. -/
theorem standardScale_mono {a b : Nat} (h : a ≤ b) : standardScale a ≤ standardScale b := by
  unfold standardScale
  repeat' split
  all_goals omega

/-- Annex IV, Chapter I: the standard scale is between EUR 55 and EUR 420. -/
theorem standardScale_bounds (kg : Nat) : 55000 ≤ standardScale kg ∧ standardScale kg ≤ 420000 := by
  unfold standardScale
  repeat' split
  all_goals omega

/-- Annex IV, Chapter I, point I(b): animals of other species, EUR 55 up to 46 tonnes, EUR 420
    above. -/
def otherSpeciesScale (kg : Nat) : Nat := if kg ≤ 46000 then 55000 else 420000

/-- Annex IV, Chapter I, points III(b), V(b), VI(b): break bulk, per vessel (cargo in kg). -/
def breakBulkScale (kg : Nat) : Nat :=
  if kg ≤ 500000 then 600000 else if kg ≤ 1000000 then 1200000
  else if kg ≤ 2000000 then 2400000 else 3600000

/-- Annex IV, Chapter I, break bulk: the vessel fee never decreases with the cargo. -/
theorem breakBulkScale_mono {a b : Nat} (h : a ≤ b) : breakBulkScale a ≤ breakBulkScale b := by
  unfold breakBulkScale
  repeat' split
  all_goals omega

/-- Annex IV, Chapter I, point VII: transit or transhipment, EUR 30 plus EUR 20 per quarter of
    an hour for each member of staff (input: staff quarter-hours). -/
def transitFee (staffQuarterHours : Nat) : Nat := 30000 + 20000 * staffQuarterHours

/-- Annex IV, Chapter I, points I to VI: classes of consignments. -/
inductive EntryClass where
  /-- I(a): bovine animals, equidae, pigs, sheep, goats, poultry, rabbits, small game birds or
      ground game, wild boar and wild ruminants. -/
  | listedAnimals
  /-- I(b): animals of other species. -/
  | otherAnimals
  /-- II: meat. -/
  | meat
  /-- III: fishery products. -/
  | fishery (breakBulk : Bool)
  /-- IV: meat products, poultry meat, wild game meat, rabbit meat, farmed game meat. -/
  | meatProducts
  /-- V: other products of animal origin for human consumption. -/
  | otherAnimalProducts (breakBulk : Bool)
  /-- VI: animal by-products and feed of animal origin. -/
  | byProductsFeed (breakBulk : Bool)
  deriving DecidableEq, Repr

/-- Annex IV, Chapter I, points I to VI: the amount for a consignment (or vessel) of `kg`. -/
def entryFee : EntryClass → Nat → Nat
  | .otherAnimals, kg => otherSpeciesScale kg
  | .fishery true, kg | .otherAnimalProducts true, kg | .byProductsFeed true, kg =>
      breakBulkScale kg
  | _, kg => standardScale kg

/-- Annex IV, Chapter I, point I(a) with Regulation 1/2005 (`AnimalTransport.Species`): the
    class of live animals, where the species alone decides it. -/
def liveAnimalClass : Agriculture.AnimalTransport.Species → Option EntryClass
  | .equine | .bovine | .ovine | .caprine | .porcine | .poultry => some .listedAnimals
  | .dog | .cat => some .otherAnimals
  | _ => none

/-- Annex IV, Chapter I, point I(a): livestock in the sense of Regulation 1/2005 is in the
    listed class. -/
theorem livestock_listed (s : Agriculture.AnimalTransport.Species) (h : s.isLivestock = true) :
    liveAnimalClass s = some .listedAnimals := by
  cases s <;> revert h <;> decide

/-- Annex IV, Chapter I, point VIII(c): a plant health scale (base amount up to a base
    quantity, an increment per commenced block above it, an optional maximum). -/
structure PlantScale where
  base : Nat
  baseQty : Nat
  increment : Nat
  block : Nat
  cap : Option Nat
  deriving DecidableEq, Repr

/-- Annex IV, Chapter I, point VIII(c): the amount before the maximum. -/
def PlantScale.raw (s : PlantScale) (q : Nat) : Nat :=
  if q ≤ s.baseQty then s.base
  else s.base + s.increment * ((q - s.baseQty + s.block - 1) / s.block)

/-- Annex IV, Chapter I, point VIII(c): the amount, capped where a maximum fee is set. -/
def PlantScale.fee (s : PlantScale) (q : Nat) : Nat :=
  match s.cap with
  | some c => min (s.raw q) c
  | none => s.raw q

/-- Helper for Annex IV, Chapter I, point VIII(c): the raw amount never decreases. -/
theorem PlantScale.raw_mono (s : PlantScale) {a b : Nat} (h : a ≤ b) : s.raw a ≤ s.raw b := by
  unfold PlantScale.raw
  split
  · split
    · exact Nat.le_refl _
    · exact Nat.le_add_right _ _
  · split
    · omega
    · have hd : (a - s.baseQty + s.block - 1) / s.block ≤ (b - s.baseQty + s.block - 1) / s.block :=
        Nat.div_le_div_right (by omega)
      exact Nat.add_le_add_left (Nat.mul_le_mul_left _ hd) _

/-- Annex IV, Chapter I, point VIII(c): the plant health fee never decreases. -/
theorem PlantScale.fee_mono (s : PlantScale) {a b : Nat} (h : a ≤ b) : s.fee a ≤ s.fee b := by
  have hr := s.raw_mono h
  cases hc : s.cap <;> simp only [PlantScale.fee, hc] <;> omega

/-- Annex IV, Chapter I, point VIII(c): where a maximum is set, the fee never exceeds it. -/
theorem PlantScale.fee_le_cap (s : PlantScale) (c : Nat) (hc : s.cap = some c)
    (q : Nat) : s.fee q ≤ c := by
  simp only [PlantScale.fee, hc]
  omega

/-- Annex IV, Chapter I, point VIII(c)(i) to (xv): categories of plant goods. -/
inductive PlantCategory where
  /-- (i) cuttings, seedlings, young plants of strawberries or vegetables (number). -/
  | cuttings
  /-- (ii) shrubs, trees, other woody nursery plants (number). -/
  | woody
  /-- (iii) bulbs, corms, rhizomes, tubers for planting (kg). -/
  | bulbs
  /-- (iv) seeds, tissue cultures (kg). -/
  | seeds
  /-- (v) other plants intended for planting (number). -/
  | otherPlanting
  /-- (vi) cut flowers (number). -/
  | cutFlowers
  /-- (vii) branches with foliage, parts of conifers (kg). -/
  | branches
  /-- (viii) cut Christmas trees (number). -/
  | christmasTrees
  /-- (ix) leaves of plants, herbs, spices, leafy vegetables (kg). -/
  | leaves
  /-- (x) fruits, vegetables other than leafy (kg). -/
  | fruitVegetables
  /-- (xi) tubers of potatoes (kg, per lot). -/
  | potatoes
  /-- (xii) wood other than bark (m3). -/
  | wood
  /-- (xiii) soil and growing medium, bark (kg). -/
  | soilBark
  /-- (xiv) grain (kg). -/
  | grain
  /-- (xv) other plants or plant products. -/
  | other
  deriving DecidableEq, Repr

/-- Annex IV, Chapter I, point VIII(c)(i) to (xv): the scale of each category. -/
def PlantCategory.scale : PlantCategory → PlantScale
  | .cuttings => ⟨17500, 10000, 700, 1000, some 140000⟩
  | .woody => ⟨17500, 10000, 440, 1000, some 140000⟩
  | .bulbs => ⟨17500, 200, 160, 10, some 140000⟩
  | .seeds => ⟨7500, 100, 175, 10, some 140000⟩
  | .otherPlanting => ⟨17500, 5000, 180, 100, some 140000⟩
  | .cutFlowers => ⟨17500, 20000, 140, 1000, some 140000⟩
  | .branches => ⟨17500, 100, 1750, 100, some 140000⟩
  | .christmasTrees => ⟨17500, 1000, 1750, 100, some 140000⟩
  | .leaves => ⟨17500, 100, 1750, 10, some 140000⟩
  | .fruitVegetables => ⟨17500, 25000, 700, 1000, none⟩
  | .potatoes => ⟨52500, 25000, 52500, 25000, none⟩
  | .wood => ⟨17500, 1000, 175, 10, none⟩
  | .soilBark => ⟨17500, 25000, 700, 1000, some 140000⟩
  | .grain => ⟨17500, 25000, 700, 1000, some 700000⟩
  | .other => ⟨17500, 0, 0, 1, none⟩

/-- Annex IV, Chapter I, point VIII(a): documentary checks, EUR 7 per consignment. -/
def plantDocumentaryFee : Nat := 7000

/-- Annex IV, Chapter I, point VIII(b): identity checks, EUR 7 up to a truck, wagon or
    comparable container load, EUR 14 above. -/
def plantIdentityFee (aboveOneLoad : Bool) : Nat := if aboveOneLoad then 14000 else 7000

/-- Annex IV, Chapter I, point VIII(c): grain is capped at EUR 700, the other capped categories
    at EUR 140. -/
theorem grain_cap (q : Nat) : PlantCategory.grain.scale.fee q ≤ 700000 :=
  PlantScale.fee_le_cap _ _ rfl q

/-- Annex IV, Chapter I, point VIII(c)(x): fruit and vegetables have no maximum fee; for
    1 000 tonnes the fee is EUR 17,5 plus 975 times EUR 0,7. -/
theorem fruit_uncapped : PlantCategory.fruitVegetables.scale.fee 1000000 = 700000 := by decide

/-- Annex IV, Chapter II, point I: slaughterhouse classes. -/
inductive SlaughterClass where
  | adultBovine | youngBovine | equidae
  | pigUnder25 | pig25AndOver
  | smallRuminantUnder12 | smallRuminant12AndOver
  | gallusGuineaFowl | duckGoose | turkey | farmedRabbit | quailPartridge
  deriving DecidableEq, Repr

/-- Annex IV, Chapter II, point I(a) to (e): amount per animal. -/
def SlaughterClass.perAnimal : SlaughterClass → Nat
  | .adultBovine => 5000
  | .youngBovine => 2000
  | .equidae => 3000
  | .pigUnder25 => 500
  | .pig25AndOver => 1000
  | .smallRuminantUnder12 => 150
  | .smallRuminant12AndOver => 250
  | .gallusGuineaFowl => 5
  | .duckGoose => 10
  | .turkey => 25
  | .farmedRabbit => 5
  | .quailPartridge => 2

/-- Annex IV, Chapter II, point I(c): pig class by carcass weight (25 kg threshold). -/
def pigClass (carcassKg : Nat) : SlaughterClass :=
  if carcassKg < 25 then .pigUnder25 else .pig25AndOver

/-- Annex IV, Chapter II, point I(d): sheep and goat class by carcass weight (12 kg). -/
def smallRuminantClass (carcassKg : Nat) : SlaughterClass :=
  if carcassKg < 12 then .smallRuminantUnder12 else .smallRuminant12AndOver

/-- Annex IV, Chapter II, point I: the slaughterhouse amount for `n` animals. -/
def slaughterFee (c : SlaughterClass) (n : Nat) : Nat := c.perAnimal * n

/-- Annex IV, Chapter II, point II: cutting plant classes. -/
inductive CuttingClass where
  /-- (a) beef, veal, pig, solipeds/equidae, sheep and goat meat. -/
  | redMeat
  /-- (b) poultry and farmed rabbit meat. -/
  | poultryRabbit
  /-- (c) small game birds and ground game. -/
  | smallGame
  /-- (c) ratites. -/
  | ratites
  /-- (c) boar and ruminants. -/
  | boarRuminants
  deriving DecidableEq, Repr

/-- Annex IV, Chapter II, point II: amount per tonne of meat. -/
def CuttingClass.perTonne : CuttingClass → Nat
  | .redMeat => 2000
  | .poultryRabbit => 1500
  | .smallGame => 1500
  | .ratites => 3000
  | .boarRuminants => 2000

/-- Annex IV, Chapter II, point III: game-processing classes. -/
inductive GameClass where
  | smallGameBirds | smallGroundGame | ratites | boar | ruminants
  deriving DecidableEq, Repr

/-- Annex IV, Chapter II, point III(a) to (d): amount per animal. -/
def GameClass.perAnimal : GameClass → Nat
  | .smallGameBirds => 5
  | .smallGroundGame => 10
  | .ratites => 500
  | .boar => 1500
  | .ruminants => 500

/-- Annex IV, Chapter II, point V: fishery and aquaculture activities. -/
inductive FisheryActivity where
  /-- (a) first placing on the market. -/
  | firstPlacing
  /-- (b) first sale in fish market. -/
  | fishMarket
  /-- (c) first sale with lacking or insufficient gradation for freshness or size. -/
  | insufficientGradation
  deriving DecidableEq, Repr

/-- Annex IV, Chapter II, point V: the monthly amount for `tonnes`, a first rate for the first
    50 tonnes in the month and a second rate thereafter. -/
def fisheryMonthlyFee : FisheryActivity → Nat → Nat
  | .firstPlacing, t => 1000 * min t 50 + 500 * (t - 50)
  | .fishMarket, t => 500 * min t 50 + 250 * (t - 50)
  | .insufficientGradation, t => 1000 * min t 50 + 500 * (t - 50)

/-- Annex IV, Chapter II, point V: the monthly amount never decreases with the tonnage. -/
theorem fisheryMonthlyFee_mono (a : FisheryActivity) {s t : Nat} (h : s ≤ t) :
    fisheryMonthlyFee a s ≤ fisheryMonthlyFee a t := by
  cases a <;> simp only [fisheryMonthlyFee] <;> omega

/-! ## Arts. 78 to 85: financing of official controls -/

/-- Arts. 79 and 80: the activity for which a fee may be charged. -/
inductive FeeActivity where
  /-- Art. 79(1): activities of Chapter II of Annex IV (slaughterhouses, cutting plants,
      game-processing plants, milk production, fishery and aquaculture products). -/
  | annexIVChapterII
  /-- Art. 79(1): animals and goods of Art. 47(1)(a) to (c) at border control posts or control
      points of Art. 53(1)(a). -/
  | borderCore
  /-- Art. 79(2)(a): animals and goods of Art. 47(1)(d) to (f). -/
  | borderOther
  /-- Art. 79(2)(b): controls requested to obtain approval under Art. 10 of Regulation
      183/2005. -/
  | feedApproval
  /-- Art. 79(2)(c): unplanned controls after non-compliance by the same operator, to assess it
      or verify the remedy. -/
  | followUp
  /-- Any other official control or official activity. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 79 and 80: the fee regime. -/
inductive FeeRegime where
  /-- Art. 79(1): mandatory, at cost or at the Annex IV amounts. -/
  | mandatoryCostOrAnnex
  /-- Art. 79(2): mandatory cost recovery. -/
  | mandatoryCost
  /-- Art. 80: optional, unless prohibited by sectoral rules. -/
  | optional
  deriving DecidableEq, Repr

/-- Arts. 79 and 80, with Art. 79(5): no mandatory fee for controls under the rules of
    Art. 1(2)(i) and (j). -/
def feeRegime (area : Area) (a : FeeActivity) : FeeRegime :=
  if area == .organic || area == .qualitySchemes then .optional
  else match a with
    | .annexIVChapterII | .borderCore => .mandatoryCostOrAnnex
    | .borderOther | .feedApproval | .followUp => .mandatoryCost
    | .other => .optional

/-- Art. 79(5): organic production controls never carry a mandatory fee. -/
theorem organic_optional (a : FeeActivity) : feeRegime .organic a = .optional := rfl

/-- Art. 79(1): the two methods. -/
inductive Method where
  /-- (a) at the level of the cost calculated under Art. 82(1). -/
  | cost
  /-- (b) at the amounts provided for in Annex IV. -/
  | annexIV
  deriving DecidableEq, Repr

/-- Art. 79(1): the amount before any Art. 79(3) reduction. -/
def art79Amount (m : Method) (cost annex : Nat) : Nat :=
  match m with
  | .cost => cost
  | .annexIV => annex

/-- Art. 79(3): only fees for Chapter II activities of Annex IV may be reduced (for low
    throughput, traditional methods, geographical constraints, compliance record). -/
def reductionAllowed (a : FeeActivity) : Bool := a == .annexIVChapterII

/-- Art. 79(1) and (3): the fee charged, after a reduction where allowed. -/
def chargedFee (a : FeeActivity) (m : Method) (cost annex reduction : Nat) : Nat :=
  if reductionAllowed a then art79Amount m cost annex - reduction else art79Amount m cost annex

/-- Art. 79(1)(b): at a border control post, the Annex IV method gives exactly the Annex IV
    amount (so at least that amount). -/
theorem border_annex_exact (cost annex r : Nat) :
    chargedFee .borderCore .annexIV cost annex r = annex := rfl

/-- Art. 79(1) and (3): the Annex IV amounts are not a floor. A cost-based border fee of EUR 40
    for a 3-tonne meat consignment is below the Annex IV amount of EUR 55, and a reduced
    slaughterhouse fee is below the Annex IV amount. -/
theorem annexIV_not_a_floor :
    chargedFee .borderCore .cost 40000 (entryFee .meat 3000) 0 < entryFee .meat 3000 ∧
      chargedFee .annexIVChapterII .annexIV 0 (slaughterFee .adultBovine 100) 100000 <
        slaughterFee .adultBovine 100 := by
  decide

/-- Art. 79(3): fees for border controls cannot be reduced. -/
theorem border_no_reduction (m : Method) (c a r : Nat) :
    chargedFee .borderCore m c a r = art79Amount m c a := rfl

/-- Art. 79(4): fees calculated under Art. 82(1)(b) need not be collected below the threshold
    at which collection is uneconomical. -/
def collectible (fee threshold : Nat) : Nat := if fee < threshold then 0 else fee

/-- Art. 81(a) to (g): cost items; training for the qualification needed to be employed is
    excluded (point (e)). -/
inductive CostItem where
  /-- (a) salaries, including support and administrative staff, social security, pension and
      insurance. -/
  | salaries
  /-- (b) facilities and equipment. -/
  | facilities
  /-- (c) consumables and tools. -/
  | consumables
  /-- (d) services charged by delegated bodies. -/
  | delegatedBodies
  /-- (e) training of staff; `forQualification` is training needed to be employed. -/
  | training (forQualification : Bool)
  /-- (f) travel and subsistence. -/
  | travel
  /-- (g) sampling and laboratory analysis by official laboratories. -/
  | laboratory
  deriving DecidableEq, Repr

/-- Art. 81: whether a cost item may be counted. -/
def CostItem.eligible : CostItem → Bool
  | .training q => !q
  | _ => true

/-- Art. 81: the costs on which Art. 79(1)(a) and Art. 79(2) fees are based. -/
def eligibleCosts : List (CostItem × Nat) → Nat
  | [] => 0
  | (i, x) :: rest => (if i.eligible then x else 0) + eligibleCosts rest

/-- Helper for Art. 81: the total of all cost items. -/
def totalCosts : List (CostItem × Nat) → Nat
  | [] => 0
  | (_, x) :: rest => x + totalCosts rest

/-- Art. 81: the eligible costs never exceed the total costs. -/
theorem eligible_le_total (l : List (CostItem × Nat)) : eligibleCosts l ≤ totalCosts l := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons p rest ih =>
    obtain ⟨i, x⟩ := p
    simp only [eligibleCosts, totalCosts]
    split <;> omega

/-- Art. 82(1)(a), (b): calculation methods. -/
inductive CalcMethod where
  /-- (a) flat rate on the overall costs over a period. -/
  | flatRate
  /-- (b) actual cost of each individual control. -/
  | actualCost
  deriving DecidableEq, Repr

/-- Art. 82(3), (4): fees collected under the flat rate do not exceed the overall costs of the
    period; fees under the actual cost method do not exceed the actual cost. -/
def withinCostCap (_m : CalcMethod) (collected costs : Nat) : Bool := decide (collected ≤ costs)

/-- Art. 82(4): a cost-based fee at the level of the actual cost respects the cap. -/
theorem cost_method_within_cap (c a : Nat) :
    withinCostCap .actualCost (chargedFee .borderCore .cost c a 0) c = true := by
  simp [withinCostCap, chargedFee, reductionAllowed, art79Amount]

/-- Art. 82(2): travel costs are charged without discrimination by distance (the travel
    component is the same whatever the distance of the premises). -/
def TravelNonDiscriminatory (travelCharge : Nat → Nat) : Prop :=
  ∀ d₁ d₂, travelCharge d₁ = travelCharge d₂

/-- Art. 82(2): a per-kilometre travel charge discriminates by distance. -/
theorem perKm_discriminates : ¬ TravelNonDiscriminatory (fun km => 300 * km) := by
  intro h
  have := h 0 1
  simp at this

/-- Art. 83(1): a control performed on the basis of a complaint is charged only if it confirms
    non-compliance. -/
def chargeable (complaintBased nonComplianceConfirmed : Bool) : Bool :=
  !complaintBased || nonComplianceConfirmed

/-- Art. 83(2): fees are not refunded unless unduly collected. -/
def refundAllowed (undulyCollected : Bool) : Bool := undulyCollected

/-- Art. 84(2): the payer of Art. 79(1) fees. -/
inductive FeeDebtor where
  /-- The operator responsible for the consignment or its representative. -/
  | operatorOrRepresentative
  deriving DecidableEq, Repr

/-- Art. 84(1): proof of payment on request, where the operator has no other access to it. -/
def proofOfPaymentDue (requested otherAccess : Bool) : Bool := requested && !otherAccess

/-- Art. 85(1)(a), (b): the items to be made transparent. -/
inductive TransparencyItem where
  | methodAndData | amounts | costBreakdown | collectingAuthorities
  deriving DecidableEq, Repr

/-- Art. 85(1): the four items. -/
def transparencyItems : List TransparencyItem :=
  [.methodAndData, .amounts, .costBreakdown, .collectingAuthorities]

/-- Art. 78(2): the financing chapter also applies where tasks are delegated under Arts. 28
    and 31. -/
def financingAppliesToDelegation : Bool := true

/-! ## Arts. 138 and 139: enforcement -/

/-- Art. 138(2)(a) to (k): measures on established non-compliance (the list is open). -/
inductive Measure where
  | treatAnimals | animalLogistics | treatGoodsOrRelabel | restrictMarketing | moreOwnControls
  | increasedOfficialControls | recallWithdrawDestroy | closure | cessation | suspendApproval
  | slaughterOrKilling
  deriving DecidableEq, Repr

/-- Art. 138(3)(a), (b): the notice to the operator. -/
structure MeasureNotice where
  written : Bool
  reasons : Bool
  appealInformation : Bool
  deriving DecidableEq, Repr

/-- Art. 138(3): the notice is complete. -/
def MeasureNotice.complete (n : MeasureNotice) : Bool :=
  n.written && n.reasons && n.appealInformation

/-- Art. 139(1): the date by which Member States notify their rules on penalties. -/
def penaltiesNotificationDeadline : Date := ⟨2019, 12, 14⟩

/-- Art. 139(2): the benchmark for financial penalties for fraudulent or deceptive practices. -/
inductive PenaltyBenchmark where
  /-- The economic advantage for the operator. -/
  | economicAdvantage (amount : Nat)
  /-- A percentage (in basis points, set by national law) of the operator's turnover. -/
  | turnoverShare (turnover bp : Nat)
  deriving DecidableEq, Repr

/-- Art. 139(2): the floor given by the benchmark. -/
def PenaltyBenchmark.floor : PenaltyBenchmark → Nat
  | .economicAdvantage a => a
  | .turnoverShare t bp => t * bp / 10000

/-- Art. 139(2): the penalty reflects at least the benchmark (only for fraudulent practices). -/
def penaltyFloorMet (fraudulent : Bool) (penalty : Nat) (b : PenaltyBenchmark) : Bool :=
  !fraudulent || decide (b.floor ≤ penalty)

/-! ## Art. 167: entry into force and application -/

/-- Art. 167(1): publication in OJ L 95 of 7 April 2017. -/
def published : Date := ⟨2017, 4, 7⟩

/-- Art. 167(1): entry into force on 27 April 2017. -/
def entryIntoForceDate : Date := ⟨2017, 4, 27⟩

/-- Art. 167(1): the twentieth day following publication. -/
theorem entry_into_force :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForceDate := by
  decide

/-- Art. 167(1) to (4): groups of provisions with their own date of application. -/
inductive Provision where
  /-- Art. 167(1): the general rule. -/
  | general
  /-- Art. 167(2): Art. 34(1) to (3), Art. 37(4)(e) and (5) in area (g). -/
  | plantHealthLaboratories
  /-- Art. 167(3): Arts. 92 to 101 (EU reference laboratories and centres). -/
  | referenceLaboratories
  /-- Art. 167(4): Art. 163. -/
  | art163
  deriving DecidableEq, Repr

/-- Art. 167(1) to (4): the date of application. -/
def applicationDate : Provision → Date
  | .general => ⟨2019, 12, 14⟩
  | .plantHealthLaboratories => ⟨2022, 4, 29⟩
  | .referenceLaboratories => ⟨2018, 4, 29⟩
  | .art163 => ⟨2017, 4, 28⟩

/-- Art. 167: entry into force, then Art. 163, Arts. 92 to 101, the general date and the plant
    health laboratory rules, in that order. -/
theorem dates_ordered :
    entryIntoForceDate < applicationDate .art163 ∧
      applicationDate .art163 < applicationDate .referenceLaboratories ∧
      applicationDate .referenceLaboratories < applicationDate .general ∧
      applicationDate .general < applicationDate .plantHealthLaboratories := by
  decide

/-- Art. 149(1), second subparagraph: lists of composite products under Art. 47(2)(a) apply
    from 21 April 2021 (Directive 97/78 until 20 April 2021). -/
def compositeProductsListsDate : Date := ⟨2021, 4, 21⟩

/-- Art. 165(2), second subparagraph: control points of Art. 53(1)(a) for plant health from
    14 December 2020 (Directive 2000/29 until 13 December 2020). -/
def plantControlPointsDate : Date := ⟨2020, 12, 14⟩

/-- Art. 149(1) and Art. 165(2): the transitional dates fall after the general date, and the
    Art. 54 date for plant health is the latest. -/
theorem transitional_after_general :
    applicationDate .general < compositeProductsListsDate ∧
      compositeProductsListsDate < art54ApplicationDate true ∧
      art54ApplicationDate false = applicationDate .general ∧
      applicationDate .general < plantControlPointsDate := by
  decide

/-- Art. 139(1): the penalties deadline coincides with the general date of application. -/
theorem penalties_deadline_general : penaltiesNotificationDeadline = applicationDate .general := rfl

end EuLaw.Food.OfficialControls
