import EuLawLean.Time.Reg1182_71
import EuLawLean.Programmes.CERV
import EuLawLean.Institutions.Comitology

/-!
# LIFE Programme for the Environment and Climate Action: Regulation (EU) 2021/783

Regulation (EU) 2021/783 of the European Parliament and of the Council of 29 April 2021
establishing a Programme for the Environment and Climate Action (LIFE), and repealing Regulation
(EU) No 1293/2013, OJ L 172, 17.5.2021, p. 53, ELI <http://data.europa.eu/eli/reg/2021/783/oj>.

Version used: the text `32021R0783` as retrieved from CELLAR (the OJ version). CELLAR records no
amending act and no corrigendum for this Regulation, so the OJ text is the text in force on
11 December 2026. Whether later budgetary acts (for example the mid-term revision of the
multiannual financial framework) changed LIFE appropriations without amending this text was not
checked against their text in this run. CELLAR links no judgment of the Court of Justice to the
act; none is cited. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: the Programme runs for the multiannual financial framework 2021 to 2027.
* Art. 2(1) to (4): the four project types (strategic nature, strategic integrated, technical
  assistance, standard action projects); Art. 2(6): "legal entity" includes natural persons, but
  Art. 12(3) excludes them.
* Art. 3(2): three specific objectives (only named).
* Art. 4: two fields, each with two subprogrammes.
* Art. 5(1): EUR 5 432 000 000 in current prices for 2021-2027.
* Art. 5(2): indicative split: Environment EUR 3 488 000 000 (Nature and Biodiversity
  EUR 2 143 000 000, Circular Economy and Quality of Life EUR 1 345 000 000), Climate Action
  EUR 1 944 000 000 (Climate Change Mitigation and Adaptation EUR 947 000 000, Clean Energy
  Transition EUR 997 000 000). The split adds up exactly (`fields_sum`, `field_split`).
* Art. 5(4): at least 60 % of the budgetary resources for action grants under the field
  Environment go to Nature and Biodiversity projects. The indicative split of Art. 5(2) already
  gives 61,4 % (`indicative_meets_nature_share`).
* Art. 5(5) and (6): technical and administrative assistance and Commission policy-support
  activities that the envelope may finance.
* Art. 6(1) and (2): association of third countries (the same four conditions as CERV Art. 8(d),
  reused from `CERV.associated`); access rights for the authorising officer, OLAF and the Court
  of Auditors.
* Art. 9(1): direct management, or indirect management with the bodies of Art. 62(1)(c) of the
  Financial Regulation.
* Art. 9(3): at least 85 % of the budget to grants under Art. 11(2) and (6), to projects financed
  by other forms of funding, or to blending; the Art. 11(4) grants are capped at EUR 15 million.
* Art. 9(4): maximum co-financing rates: 60 % for actions under Art. 11(2)(a) to (d), up to 75 %
  for projects under Nature and Biodiversity; 70 % for operating grants (Art. 11(6)); 95 % for
  the capacity-building technical assistance projects of Art. 11(4) during the first multiannual
  work programme, 75 % during the second if that work programme confirms it.
* Art. 11(1), (2), (4), (5): eligible actions; strategic nature projects only under Nature and
  Biodiversity, strategic integrated projects only under the three other subprogrammes;
  capacity building only for Member States with low effective participation; activities outside
  the Union; multilateral conference grants capped at EUR 3,5 million and not counted towards the
  85 % threshold.
* Art. 12: eligible entities; natural persons never eligible; entities of non-associated third
  countries exceptionally, and in principle at their own cost.
* Art. 13 and Annex I: direct award without a call to IMPEL, ENPE and EUFJE.
* Art. 14: award principles (a) to (h), with bonuses under (d), (e) and (g).
* Art. 15: four cumulative conditions for the eligibility of land purchase costs.
* Art. 16(1): cumulative financing; Art. 16(2): Seal of Excellence (three cumulative conditions,
  reused from `CERV.sealOfExcellence`).
* Art. 18(3) and (4): the first multiannual work programme lasts four years, the second three;
  unused funds are reallocated only within the same field.
* Art. 19(5): 61 % of the envelope is expected to contribute to climate objectives; the
  budget-wide biodiversity ambition of 7,5 % (2024) and 10 % (2026 and 2027).
* Art. 20(2) and (3): mid-term evaluation no later than 42 months after the start of
  implementation; final evaluation no later than four years after the end of the period.
* Art. 22(3): with no opinion of the committee, the Commission does not adopt the draft
  implementing act (reusing `Comitology.Outcome`).
* Art. 23(2), (3) and (6): delegation until 31 December 2028; revocation; objection period of two
  months, extendable by two.
* Arts. 24 and 25: repeal of Regulation 1293/2013 from 1 January 2021; actions under Regulations
  614/2007 and 1293/2013 continue under those rules; appropriations after 2027.
* Art. 26: entry into force on the day of publication (17 May 2021), application from
  1 January 2021.

## Differences from the figures given in the brief

* Art. 9(4) does not contain a 67 % rate, nor a separate 75 % rate for strategic integrated
  projects: those follow the 60 % ceiling of Art. 11(2)(a) to (d). The 75 % ceiling is for
  projects funded under Nature and Biodiversity. The 95 % rate is only for the Art. 11(4)
  capacity-building projects in the first work programme (75 % in the second), not for every
  technical assistance project. Operating grants have a 70 % ceiling.
* Art. 5(4): the 60 % share is confirmed; it is a share of the action grant resources of the
  field Environment, not of the envelope.

## Assumptions

1. Art. 9(4) "up to 75 % in the case of projects funded under the subprogramme 'Nature and
   Biodiversity', in particular those that concern priority habitats or species": "in particular"
   is read as illustrative, so the 75 % ceiling applies to every project under that subprogramme.
   The strict reading (75 % only for priority habitats, species or birds) is `strictCeiling`; the
   readings differ (`ceiling_readings_differ`).
2. Art. 9(4) second subparagraph: for the second work programme, if the 75 % rate is not
   confirmed, the capacity-building projects fall back on the general ceiling of the first
   subparagraph (they are technical assistance projects under Art. 11(2)(c)). The "shall be 75 %"
   is modelled as a ceiling, like the other rates.
3. The first multiannual work programme covers 2021 to 2024 and the second 2025 to 2027 (Art.
   18(3) durations counted from 1 January 2021); the implementing decisions adopting them were
   not read.
4. Art. 9(3): Art. 11(5) conference grants are kept apart from the other grants, because they do
   not count towards the 85 % threshold; Art. 11(4) grants are part of the Art. 11(2) grants.
5. Art. 12(2)(a)(iii) and (4): an entity of a non-associated third country must be both listed in
   the work programme and necessary for the action (the two conditions are cumulative).
6. Art. 20(2): the start of implementation is 1 January 2021 (Art. 26); "42 months after" and
   "four years after" are computed with Reg. 1182/71 Art. 3(2)(c), without the Art. 3(4)
   extension (deadlines for the Commission's own act).
7. Amounts are in euro cents, rates in basis points (1 % = 100 bp); a rate applied to an amount is
   rounded down.

Not modelled: the content of the objectives (Art. 3), the synergies (Arts. 7, 8), the
application of Title VIII of the Financial Regulation (Art. 10), the Natura 2000 priorities
(Art. 11(3)), blending under Regulation 2021/523 (Art. 17), the content of the work programmes
(Art. 18(2)), the indicators of Annex II, monitoring (Art. 19(1) to (4), (6)), the content of the
evaluations (Art. 20(2) second subparagraph, (4)), publicity and the logo (Art. 21, Annex III),
Art. 25(2), (4) and (5).
-/

namespace EuLaw.Programmes.LIFE

open EuLaw.Time

/-! ## Dates (Arts. 1, 24, 26) -/

/-- Art. 26: date of publication in the Official Journal (OJ L 172, 17.5.2021). -/
def published : Date := ⟨2021, 5, 17⟩

/-- Art. 26 first paragraph: entry into force on the day of publication. -/
def entryIntoForce : Date := published

/-- Art. 26 second paragraph: the Regulation applies from 1 January 2021. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Arts. 1 and 5(1): first day of the programme period. -/
def periodStart : Date := ⟨2021, 1, 1⟩

/-- Arts. 1 and 5(1): last day of the programme period. -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 1: whether a day falls in the programme period 2021-2027. -/
def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-- Art. 26: the Regulation applies retroactively: its date of application precedes its entry
    into force. -/
theorem applies_before_in_force : applicationDate < entryIntoForce := by decide

/-! ## Objectives and structure (Arts. 3 and 4) -/

/-- Art. 3(2): the three specific objectives. -/
inductive SpecificObjective where
  /-- Art. 3(2)(a): develop, demonstrate and promote innovative techniques. -/
  | innovate
  /-- Art. 3(2)(b): support development, implementation, monitoring and enforcement. -/
  | implement
  /-- Art. 3(2)(c): catalyse large-scale deployment of successful solutions. -/
  | catalyse
  deriving DecidableEq, Repr

/-- Art. 4: the two fields. -/
inductive Field where
  /-- Art. 4(1): the field 'Environment'. -/
  | environment
  /-- Art. 4(2): the field 'Climate Action'. -/
  | climateAction
  deriving DecidableEq, Repr

/-- Art. 4: the four subprogrammes. -/
inductive Subprogramme where
  /-- Art. 4(1)(a): 'Nature and Biodiversity'. -/
  | natureBiodiversity
  /-- Art. 4(1)(b): 'Circular Economy and Quality of Life'. -/
  | circularEconomy
  /-- Art. 4(2)(a): 'Climate Change Mitigation and Adaptation'. -/
  | mitigationAdaptation
  /-- Art. 4(2)(b): 'Clean Energy Transition'. -/
  | cleanEnergy
  deriving DecidableEq, Repr

/-- Art. 4: the field to which a subprogramme belongs. -/
def Subprogramme.field : Subprogramme → Field
  | .natureBiodiversity | .circularEconomy => .environment
  | .mitigationAdaptation | .cleanEnergy => .climateAction

/-- Art. 4: all subprogrammes. -/
def subprogrammes : List Subprogramme :=
  [.natureBiodiversity, .circularEconomy, .mitigationAdaptation, .cleanEnergy]

/-- Art. 4: each field has exactly two subprogrammes. -/
theorem two_per_field (f : Field) :
    (subprogrammes.filter (fun s => s.field == f)).length = 2 := by
  cases f <;> decide

/-! ## Budget (Art. 5), in euro cents -/

/-- Art. 5(1): the financial envelope, EUR 5 432 000 000 in current prices. -/
def envelope : Nat := 543200000000

/-- Art. 5(2)(a) and (b): the indicative amount for each field. -/
def fieldAmount : Field → Nat
  | .environment => 348800000000
  | .climateAction => 194400000000

/-- Art. 5(2)(a)(i), (ii) and (b)(i), (ii): the indicative amount for each subprogramme. -/
def subAmount : Subprogramme → Nat
  | .natureBiodiversity => 214300000000
  | .circularEconomy => 134500000000
  | .mitigationAdaptation => 94700000000
  | .cleanEnergy => 99700000000

/-- Art. 5(2): the two fields add up to the envelope of Art. 5(1). -/
theorem fields_sum : fieldAmount .environment + fieldAmount .climateAction = envelope := by
  decide

/-- Art. 5(2): the subprogrammes of each field add up to the amount of the field. -/
theorem field_split (f : Field) :
    ((subprogrammes.filter (fun s => s.field == f)).map subAmount).sum = fieldAmount f := by
  cases f <;> decide

/-- Art. 5(2): the four subprogrammes add up to the envelope. -/
theorem sub_sum : (subprogrammes.map subAmount).sum = envelope := by decide

/-- Art. 5(4): at least 60 % of the action grant resources of the field Environment
    (`envActionGrants`) go to grants for Nature and Biodiversity projects (`natureGrants`). -/
def natureShareOk (envActionGrants natureGrants : Nat) : Bool :=
  decide (60 * envActionGrants ≤ 100 * natureGrants)

/-- Art. 5(4) and 5(2): the indicative split already gives Nature and Biodiversity 61,4 % of the
    field Environment, so it meets the 60 % floor. -/
theorem indicative_meets_nature_share :
    natureShareOk (fieldAmount .environment) (subAmount .natureBiodiversity) = true := by decide

/-- Art. 5(4): more money for Nature and Biodiversity never breaks the floor. -/
theorem natureShare_mono {e n n' : Nat} (h : natureShareOk e n = true) (hn : n ≤ n') :
    natureShareOk e n' = true := by
  simp only [natureShareOk, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 5(4): an even (50/50) split of the field Environment does not meet the floor. -/
theorem even_split_fails : natureShareOk 1000 500 = false := by decide

/-- Art. 5(5) and (6): activities implemented by the Commission that the envelope may finance. -/
inductive CommissionActivity where
  /-- Art. 5(5): technical and administrative assistance, including National Contact Point
      networks. -/
  | assistance
  /-- Art. 5(6)(a): information and communication. -/
  | information
  /-- Art. 5(6)(b): studies, surveys, modelling and scenario building. -/
  | studies
  /-- Art. 5(6)(c): preparation, implementation, monitoring and evaluation of legislation,
      policies and programmes, and assessment of projects not funded by LIFE. -/
  | policyWork
  /-- Art. 5(6)(d): workshops, conferences and meetings. -/
  | workshops
  /-- Art. 5(6)(e): networking and best-practice platforms. -/
  | networking
  /-- Art. 5(6)(f): other activities, such as prizes. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(5) and (6): the assistance of Art. 5(5) may be financed as such; the activities of
    Art. 5(6) only if they serve the objectives of Art. 3. -/
def mayFinanceActivity (a : CommissionActivity) (servesObjectives : Bool) : Bool :=
  match a with
  | .assistance => true
  | _ => servesObjectives

/-! ## Association of third countries (Art. 6) -/

/-- Art. 6(1): whether a third country is associated; the categories (a) to (d) and the four
    conditions of the specific agreement of point (d) are word for word those of CERV Art. 8. -/
def associated (c : CERV.Country) : Bool := CERV.associated c

/-- Art. 6(2): an associated third country participates only if it grants the authorising
    officer, OLAF and the Court of Auditors the necessary rights and access. -/
def participates (c : CERV.Country) (grantsAccess : Bool) : Bool := associated c && grantsAccess

/-- Art. 6(1)(d)(iii): an agreement giving decision-making power never associates the country. -/
theorem decisionPower_excludes (c : CERV.Country) (a : CERV.Agreement) (hk : c.kind = .other)
    (ha : c.agreement = some a) (hd : a.noDecisionPower = false) : associated c = false :=
  CERV.decisionPower_excludes c a hk ha hd

/-! ## Implementation and funding (Art. 9) -/

/-- Art. 9(1): management modes. -/
inductive Management where
  /-- Direct management by the Commission. -/
  | direct
  /-- Indirect management with bodies of Art. 62(1)(c) of the Financial Regulation. -/
  | indirectArt62
  /-- Indirect management with other bodies. -/
  | indirectOther
  /-- Shared management with the Member States. -/
  | shared
  deriving DecidableEq, Repr

/-- Art. 9(1): only direct management and indirect management with Art. 62(1)(c) bodies. -/
def managementAllowed : Management → Bool
  | .direct | .indirectArt62 => true
  | .indirectOther | .shared => false

/-- Art. 9(3): how the budget is used, in cents. -/
structure Allocation where
  /-- Art. 9(3)(a): grants under Art. 11(2) and (6), other than the conference grants of
      Art. 11(5) (this includes the Art. 11(4) grants). -/
  grants : Nat
  /-- Art. 11(5): grants for multilateral conferences under international agreements. -/
  conferenceGrants : Nat
  /-- Art. 9(3)(b): projects financed through other forms of funding. -/
  otherFormProjects : Nat
  /-- Art. 9(3)(c): financial instruments within blending operations. -/
  blending : Nat
  /-- Everything else (for example the Commission activities of Art. 5(5) and (6)). -/
  rest : Nat
  deriving Repr

/-- Art. 9(3): the total budget of an allocation. -/
def Allocation.total (a : Allocation) : Nat :=
  a.grants + a.conferenceGrants + a.otherFormProjects + a.blending + a.rest

/-- Art. 9(3) and Art. 11(5): the part that counts towards the 85 % threshold. -/
def Allocation.counted (a : Allocation) : Nat := a.grants + a.otherFormProjects + a.blending

/-- Art. 9(3) first subparagraph: at least 85 % of the budget. -/
def floorOk (a : Allocation) : Bool := decide (85 * a.total ≤ 100 * a.counted)

/-- Art. 9(3) third subparagraph: at most EUR 15 million for the grants of Art. 11(4). -/
def capacityGrantCap : Nat := 1500000000

/-- Art. 11(5): at most EUR 3,5 million for multilateral conference grants over the Programme. -/
def conferenceCap : Nat := 350000000

/-- Art. 9(3) and Art. 11(5): an allocation complies, given the Art. 11(4) grants within
    `grants`. -/
def Allocation.complies (a : Allocation) (capacityGrants : Nat) : Bool :=
  floorOk a && decide (capacityGrants ≤ a.grants) && decide (capacityGrants ≤ capacityGrantCap)
    && decide (a.conferenceGrants ≤ conferenceCap)

/-- Art. 9(3): if the floor is met, conference grants and other spending stay within 15 %. -/
theorem floorOk_bounds_rest (a : Allocation) (h : floorOk a = true) :
    100 * (a.conferenceGrants + a.rest) ≤ 15 * a.total := by
  have h1 : 85 * a.total ≤ 100 * a.counted := of_decide_eq_true h
  simp only [Allocation.total, Allocation.counted] at h1 ⊢
  omega

/-- Art. 11(5) second sentence: turning money into conference grants never helps to meet the
    85 % threshold: if the allocation with more conference grants passes, so does the original. -/
theorem conference_does_not_count (a : Allocation) (x : Nat)
    (h : floorOk { a with conferenceGrants := a.conferenceGrants + x } = true) :
    floorOk a = true := by
  have h1 := of_decide_eq_true h
  simp only [Allocation.total, Allocation.counted] at h1
  apply decide_eq_true
  simp only [Allocation.total, Allocation.counted]
  omega

/-- Art. 9(3): 85 % of the envelope, EUR 4 617 200 000 (exact, see `minimumCounted_exact`). -/
def minimumCounted : Nat := envelope * 85 / 100

/-- Helper for Art. 9(3): 85 % of the envelope is a whole number of cents. -/
theorem minimumCounted_exact : minimumCounted * 100 = envelope * 85 := by decide

/-! ## Eligible actions and co-financing (Arts. 2, 9(4), 11) -/

/-- Arts. 2 and 11(2), (6): the types of action that grants may finance. -/
inductive ActionType where
  /-- Art. 2(1), Art. 11(2)(a): strategic nature projects. -/
  | strategicNature
  /-- Art. 2(2), Art. 11(2)(b): strategic integrated projects. -/
  | strategicIntegrated
  /-- Art. 2(3), Art. 11(2)(c): technical assistance projects. -/
  | technicalAssistance
  /-- Art. 2(4), Art. 11(2)(d): standard action projects. -/
  | standardAction
  /-- Art. 11(2)(e): other actions, such as coordination and support actions. -/
  | otherAction
  /-- Art. 11(6): operating grants to non-profit entities. -/
  | operatingGrant
  deriving DecidableEq, Repr

/-- Art. 11(2)(a) and (b): in which subprogrammes a type of action may be funded. -/
def typeAllowed : ActionType → Subprogramme → Bool
  | .strategicNature, s => s == .natureBiodiversity
  | .strategicIntegrated, s => s != .natureBiodiversity
  | _, _ => true

/-- Art. 11(2)(a) and (b): no subprogramme funds both strategic nature projects and strategic
    integrated projects. -/
theorem strategic_exclusive (s : Subprogramme) :
    (typeAllowed .strategicNature s && typeAllowed .strategicIntegrated s) = false := by
  cases s <;> rfl

/-- Art. 11(2)(a): strategic nature projects only under Nature and Biodiversity. -/
theorem strategicNature_only_nature (s : Subprogramme)
    (h : typeAllowed .strategicNature s = true) : s = .natureBiodiversity := by
  cases s <;> simp_all [typeAllowed]

/-- Art. 9(4) and Art. 11: a project. -/
structure Project where
  /-- The type of action. -/
  type : ActionType
  /-- The subprogramme under which it is funded. -/
  sub : Subprogramme
  /-- Art. 9(4): it concerns priority habitats or species of Directive 92/43/EEC, or priority
      bird species under Directive 2009/147/EC. -/
  priority : Bool
  /-- Art. 11(4): a technical assistance project for capacity building of Member State
      authorities. -/
  capacityBuilding : Bool
  deriving Repr

/-- Art. 11(1) and (2): an action is eligible if it implements the objectives of Art. 3 and its
    type may be funded under its subprogramme. -/
def eligibleAction (implementsObjectives : Bool) (p : Project) : Bool :=
  implementsObjectives && typeAllowed p.type p.sub

/-- Art. 11(4): capacity-building projects support only Member States with low effective
    participation. -/
def capacityBuildingOk (lowEffectiveParticipation : Bool) : Bool := lowEffectiveParticipation

/-- Art. 9(4) first subparagraph: the ceiling for actions under Art. 11(2)(a) to (d), in basis
    points: 75 % under Nature and Biodiversity (Assumption 1), 60 % otherwise. -/
def projectCeiling : Subprogramme → Nat
  | .natureBiodiversity => 7500
  | _ => 6000

/-- Art. 9(4): the multiannual work programmes (Art. 18(3)). -/
inductive WorkProgramme where
  /-- The first work programme, four years. -/
  | first
  /-- The second work programme, three years. -/
  | second
  deriving DecidableEq, Repr

/-- Art. 9(4): maximum co-financing rate in basis points, or `none` if the Regulation sets none
    (Art. 11(2)(e) actions: rate set by the work programme, Art. 18(2)(j)). `confirmed` says
    whether the second work programme confirms the 75 % rate for Art. 11(4) projects. -/
def maxRate (p : Project) (wp : WorkProgramme) (confirmed : Bool) : Option Nat :=
  match p.type with
  | .operatingGrant => some 7000
  | .otherAction => none
  | .technicalAssistance =>
    if p.capacityBuilding then
      match wp with
      | .first => some 9500
      | .second => some (if confirmed then 7500 else projectCeiling p.sub)
    else some (projectCeiling p.sub)
  | _ => some (projectCeiling p.sub)

/-- Art. 9(4), strict reading (Assumption 1): 75 % only for Nature and Biodiversity projects on
    priority habitats, species or birds. -/
def strictCeiling (p : Project) : Nat :=
  match p.sub with
  | .natureBiodiversity => if p.priority then 7500 else 6000
  | _ => 6000

/-- Art. 9(4): the strict reading never gives more than the reading adopted. -/
theorem strict_le_ceiling (p : Project) : strictCeiling p ≤ projectCeiling p.sub := by
  obtain ⟨t, s, pr, cb⟩ := p
  cases s <;> cases pr <;> simp [strictCeiling, projectCeiling]

/-- Art. 9(4): the two readings differ for a non-priority Nature and Biodiversity project. -/
theorem ceiling_readings_differ :
    strictCeiling ⟨.standardAction, .natureBiodiversity, false, false⟩
      < projectCeiling .natureBiodiversity := by decide

/-- Art. 9(4): no co-financing rate in the Regulation exceeds 95 %. -/
theorem maxRate_le (p : Project) (wp : WorkProgramme) (c : Bool) (r : Nat)
    (h : maxRate p wp c = some r) : r ≤ 9500 := by
  obtain ⟨t, s, pr, cb⟩ := p
  cases t <;> cases s <;> cases cb <;> cases wp <;> cases c <;>
    simp [maxRate, projectCeiling] at h <;> omega

/-- Art. 9(4): every action under Art. 11(2)(a) to (d) may get at least 60 %. -/
theorem maxRate_ge_60 (p : Project) (wp : WorkProgramme) (c : Bool)
    (ht : p.type ≠ .otherAction) (ho : p.type ≠ .operatingGrant) :
    ∃ r, maxRate p wp c = some r ∧ 6000 ≤ r := by
  obtain ⟨t, s, pr, cb⟩ := p
  cases t <;> simp at ht ho <;> cases s <;> cases cb <;> cases wp <;> cases c <;>
    simp [maxRate, projectCeiling]

/-- Art. 9(4) second subparagraph: capacity building in the first work programme gets the
    highest rate of the Regulation, 95 %. -/
theorem capacity_first_95 (s : Subprogramme) (pr c : Bool) :
    maxRate ⟨.technicalAssistance, s, pr, true⟩ .first c = some 9500 := rfl

/-- Art. 9(4): strategic integrated projects (never under Nature and Biodiversity) are capped at
    60 %. -/
theorem strategicIntegrated_60 (p : Project) (wp : WorkProgramme) (c : Bool)
    (ht : p.type = .strategicIntegrated) (ha : typeAllowed p.type p.sub = true) :
    maxRate p wp c = some 6000 := by
  obtain ⟨t, s, pr, cb⟩ := p
  subst ht
  cases s <;> simp_all [maxRate, projectCeiling, typeAllowed]

/-- Art. 9(4): the maximum Union grant for eligible costs `costs` at a rate in basis points,
    rounded down. -/
def maxGrant (costs rate : Nat) : Nat := costs * rate / 10000

/-- Art. 9(4): with a rate of at most 100 %, the grant never exceeds the eligible costs. -/
theorem maxGrant_le (c r : Nat) (hr : r ≤ 10000) : maxGrant c r ≤ c := by
  unfold maxGrant
  have : c * r ≤ c * 10000 := Nat.mul_le_mul_left c hr
  have h2 : c * r / 10000 ≤ c * 10000 / 10000 := Nat.div_le_div_right this
  simpa using h2

/-- Art. 9(4): a higher rate never gives a smaller grant. -/
theorem maxGrant_mono_rate (c : Nat) {r s : Nat} (h : r ≤ s) : maxGrant c r ≤ maxGrant c s :=
  Nat.div_le_div_right (Nat.mul_le_mul_left c h)

/-- Art. 11(5): activities outside a Member State or overseas country or territory: the project
    pursues Union environmental and climate objectives and the activities are necessary for the
    effectiveness of interventions in the Union, or support international agreements through
    multilateral conferences. -/
def outsideActivityOk (pursuesUnionObjectives necessaryForEffectiveness multilateralConference :
    Bool) : Bool :=
  pursuesUnionObjectives && (necessaryForEffectiveness || multilateralConference)

/-! ## Eligible entities (Art. 12) -/

/-- Art. 12(2): where an entity is established or what it is. -/
inductive Establishment where
  /-- Art. 12(2)(a)(i): a Member State. -/
  | memberState
  /-- Art. 12(2)(a)(i): an overseas country or territory linked to a Member State. -/
  | oct
  /-- Art. 12(2)(a)(ii): a third country associated to the Programme. -/
  | associatedThirdCountry
  /-- Art. 12(2)(a)(iii): a non-associated third country listed in the work programme. -/
  | listedThirdCountry
  /-- A non-associated third country not listed in the work programme. -/
  | unlistedThirdCountry
  /-- Art. 12(2)(b): a legal entity created under Union law. -/
  | unionLawEntity
  /-- Art. 12(2)(b): an international organisation. -/
  | internationalOrganisation
  deriving DecidableEq, Repr

/-- Art. 12: an applicant. -/
structure Applicant where
  /-- Art. 12(3): whether it is a natural person. -/
  naturalPerson : Bool
  /-- Art. 12(2): place of establishment or kind. -/
  place : Establishment
  /-- Art. 12(4): participation is necessary for the objectives of the action, to ensure the
      effectiveness of interventions in the Union. -/
  necessaryForAction : Bool
  /-- Art. 12(1): the criteria of Art. 197 of the Financial Regulation are met. -/
  meetsFinReg197 : Bool
  deriving Repr

/-- Art. 12(1) to (4): eligibility of an applicant (Assumption 5 for listed third countries). -/
def eligible (a : Applicant) : Bool :=
  a.meetsFinReg197 && !a.naturalPerson &&
    match a.place with
    | .memberState | .oct | .associatedThirdCountry | .unionLawEntity
    | .internationalOrganisation => true
    | .listedThirdCountry => a.necessaryForAction
    | .unlistedThirdCountry => false

/-- Art. 12(5): entities of non-associated third countries in principle bear their own costs. -/
def bearsOwnCosts (e : Establishment) : Bool :=
  match e with
  | .listedThirdCountry | .unlistedThirdCountry => true
  | _ => false

/-- Art. 12(3): natural persons are never eligible, although Art. 2(6) counts them as legal
    entities. -/
theorem naturalPerson_ineligible (a : Applicant) (h : a.naturalPerson = true) :
    eligible a = false := by
  simp [eligible, h]

/-- Art. 12(2)(a)(iii): an entity of an unlisted non-associated third country is never eligible. -/
theorem unlisted_ineligible (a : Applicant) (h : a.place = .unlistedThirdCountry) :
    eligible a = false := by
  simp [eligible, h]

/-- Art. 12(4) and (5): an eligible entity that bears its own costs is from a listed third country
    and necessary for the action. -/
theorem ownCosts_eligible (a : Applicant) (he : eligible a = true)
    (hc : bearsOwnCosts a.place = true) :
    a.place = .listedThirdCountry ∧ a.necessaryForAction = true := by
  obtain ⟨n, pl, nec, f⟩ := a
  cases pl <;> simp_all [eligible, bearsOwnCosts]

/-! ## Direct award (Art. 13, Annex I) -/

/-- Annex I: bodies to which grants may be awarded without a call for proposals. -/
inductive AnnexIBody where
  /-- Annex I point 1: IMPEL. -/
  | impel
  /-- Annex I point 2: the European Network of Prosecutors for the Environment (ENPE). -/
  | enpe
  /-- Annex I point 3: the European Union Forum of Judges for the Environment (EUFJE). -/
  | eufje
  deriving DecidableEq, Repr

/-- Art. 13: a grant recipient. -/
inductive Recipient where
  /-- A body listed in Annex I. -/
  | annexI (b : AnnexIBody)
  /-- Any other body. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 13: grants may be awarded without a call under this Article only to Annex I bodies
    (Art. 188 of the Financial Regulation is unaffected and not modelled). -/
def withoutCallArt13 : Recipient → Bool
  | .annexI _ => true
  | .other => false

/-! ## Award criteria (Art. 14) -/

/-- Art. 14: the elements of a proposal relevant to the award principles. -/
structure AwardProfile where
  /-- Art. 14(a): Union interest by a significant contribution to the objectives of Art. 3. -/
  unionInterest : Bool
  /-- Art. 14(a): the project undermines an objective of Art. 3. -/
  undermines : Bool
  /-- Art. 14(b): cost-effective, technically and financially coherent. -/
  costEffectiveCoherent : Bool
  /-- Art. 14(d): co-benefits and synergies between subprogrammes. -/
  coBenefits : Bool
  /-- Art. 14(e): potential to act as a catalyst. -/
  catalyst : Bool
  /-- Art. 14(g): builds on or upscales results of earlier projects. -/
  buildsOnResults : Bool
  /-- Art. 14(f): for standard action projects, replicability of the results is ensured. -/
  replicable : Bool
  deriving Repr

/-- Art. 14(a), (b) and (f): the threshold principles every financed project must satisfy. -/
def meetsPrinciples (t : ActionType) (p : AwardProfile) : Bool :=
  p.unionInterest && !p.undermines && p.costEffectiveCoherent &&
    (t != .standardAction || p.replicable)

/-- Art. 14(d), (e) and (g): number of evaluation bonuses. -/
def bonusCount (p : AwardProfile) : Nat :=
  (if p.coBenefits then 1 else 0) + (if p.catalyst then 1 else 0) +
    (if p.buildsOnResults then 1 else 0)

/-- Art. 14: at most three bonuses. -/
theorem bonusCount_le (p : AwardProfile) : bonusCount p ≤ 3 := by
  unfold bonusCount
  cases p.coBenefits <;> cases p.catalyst <;> cases p.buildsOnResults <;> simp

/-- Art. 14(a): a project undermining the objectives never meets the principles. -/
theorem undermining_fails (t : ActionType) (p : AwardProfile) (h : p.undermines = true) :
    meetsPrinciples t p = false := by
  simp [meetsPrinciples, h]

/-! ## Land purchase (Art. 15) -/

/-- Art. 15: the conditions for land purchase costs. -/
structure LandPurchase where
  /-- Art. 186 of the Financial Regulation. -/
  finReg186 : Bool
  /-- Art. 15(a): contributes to the integrity of the Natura 2000 network. -/
  natura2000 : Bool
  /-- Art. 15(b): the only or most cost-effective way to the conservation outcome. -/
  mostCostEffective : Bool
  /-- Art. 15(c): reserved on a long-term basis for uses consistent with the objectives. -/
  longTermUse : Bool
  /-- Art. 15(d): the Member State ensures long-term assignment to nature conservation. -/
  memberStateAssignment : Bool
  deriving Repr

/-- Art. 15: land purchase costs are eligible only if all conditions hold. -/
def landEligible (l : LandPurchase) : Bool :=
  l.finReg186 && l.natura2000 && l.mostCostEffective && l.longTermUse && l.memberStateAssignment

/-- Art. 15(d): without the Member State's long-term assignment, land purchase is not
    eligible. -/
theorem land_needs_assignment (l : LandPurchase) (h : l.memberStateAssignment = false) :
    landEligible l = false := by
  simp [landEligible, h]

/-! ## Cumulative and alternative financing (Art. 16) -/

/-- Art. 16(1): cumulative financing from another Union programme is allowed if the action
    pursues the objectives of Art. 3 without undermining any, the contributions do not cover the
    same costs and their total does not exceed the eligible costs. -/
def cumulativeOk (pursues undermines : Bool) (eligibleCosts : Nat)
    (cs : List CERV.Contribution) : Bool :=
  pursues && !undermines && CERV.cumulativeOk eligibleCosts cs

/-- Art. 16(1): under allowed cumulative financing, no single contribution exceeds the eligible
    costs. -/
theorem cumulative_each_le (p u : Bool) (e : Nat) (cs : List CERV.Contribution)
    (h : cumulativeOk p u e cs = true) (c : CERV.Contribution) (hc : c ∈ cs) :
    c.amount ≤ e := by
  simp only [cumulativeOk, Bool.and_eq_true] at h
  exact CERV.cumulative_each_le e cs h.2 c hc

/-- Art. 16(2): Seal of Excellence for ERDF, ESF+ or EAFRD support: assessed in a LIFE call,
    meets its minimum quality requirements, not financed for budgetary reasons. -/
def sealOfExcellence (p : CERV.Proposal) : Bool := CERV.sealOfExcellence p

/-! ## Work programmes (Art. 18) -/

/-- Art. 18(3): duration of each work programme in years. -/
def wpYears : WorkProgramme → Nat
  | .first => 4
  | .second => 3

/-- Art. 18(3) and Art. 1: the two work programmes cover the seven years of the Programme. -/
theorem wpYears_sum : wpYears .first + wpYears .second = 2027 - 2021 + 1 := rfl

/-- Art. 18(3) (Assumption 3): the work programme in force on a day of the period. -/
def wpOf (d : Date) : Option WorkProgramme :=
  if inPeriod d then (if d.year ≤ 2024 then some .first else some .second) else none

/-- Art. 18(4): unused funds of a call are reallocated only between types of action within the
    same field. -/
def reallocationOk (fromSub toSub : Subprogramme) : Bool := fromSub.field == toSub.field

/-! ## Climate and biodiversity mainstreaming (Art. 19(5)) -/

/-- Art. 19(5): 61 % of the envelope is expected to contribute to climate objectives. -/
def climateExpected : Nat := envelope * 61 / 100

/-- Helper for Art. 19(5): 61 % of the envelope (EUR 3 313 520 000) is exact. -/
theorem climateExpected_exact : climateExpected * 100 = envelope * 61 := by decide

/-- Art. 19(5): the budget-wide biodiversity ambition, in basis points of annual MFF spending. -/
def biodiversityAmbitionBp : Nat → Option Nat
  | 2024 => some 750
  | 2026 => some 1000
  | 2027 => some 1000
  | _ => none

/-! ## Evaluation (Art. 20) -/

/-- Art. 20(2): the mid-term evaluation is due no later than 42 months after the start of
    implementation (1 January 2021, Assumption 6): 1 July 2024. -/
def midTermDeadline : Date := Date.ofDays ((Reg1182_71.Period.months 42).lastDay periodStart)

/-- Art. 20(3): the final evaluation is due no later than four years after the end of the period
    of Art. 1: 31 December 2031. -/
def finalDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 4).lastDay periodEnd)

/-- Art. 20(2) and (3): the mid-term evaluation falls inside the period and before the final
    evaluation. -/
theorem evaluations_in_order :
    periodStart < midTermDeadline ∧ midTermDeadline < periodEnd ∧
      periodEnd < finalDeadline := by
  decide

/-! ## Committee (Art. 22) -/

/-- Art. 22(2) and (3), with Art. 5 of Regulation 182/2011: what the Commission may do with a
    draft implementing act (for example a work programme, Art. 18(1)) after the committee vote. -/
def committeeOutcome :
    EuLaw.Institutions.Comitology.Opinion → EuLaw.Institutions.Comitology.Outcome
  | .positive => .mustAdopt
  | .negative => .cannotAdopt
  | .noOpinion => .cannotAdopt

/-- Art. 22(3): without an opinion, the Commission does not adopt the draft. -/
theorem noOpinion_blocks : committeeOutcome .noOpinion = .cannotAdopt := rfl

/-! ## Delegated acts (Art. 23) -/

/-- Art. 23(2): the delegation of Art. 19(2) and (3) runs until 31 December 2028. -/
def delegationEnd : Date := ⟨2028, 12, 31⟩

/-- Art. 23(3): a revocation takes effect the day after publication of the decision, or a later
    date specified in it. -/
def revocationEffective (publication : Date) (later : Option Date) : Date :=
  match later with
  | some l => if publication.addDays 1 ≤ l then l else publication.addDays 1
  | none => publication.addDays 1

/-- Art. 23(2) and (3): whether the Commission may adopt a delegated act on a day, given the date
    on which a revocation takes effect, if any. -/
def mayAdoptDelegated (d : Date) (revocation : Option Date) : Bool :=
  decide (d ≤ delegationEnd) &&
    match revocation with
    | some r => decide (d < r)
    | none => true

/-- Art. 23(3): a revocation never takes effect on the day of publication. -/
theorem revocation_after_publication (p : Date) (l : Option Date) :
    p < revocationEffective p l := by
  have hp : p < p.addDays 1 := by
    show p.toDays < (p.addDays 1).toDays
    simp only [Date.addDays, (Date.ofDays_spec _).2]
    omega
  cases l with
  | none => exact hp
  | some l =>
    simp only [revocationEffective]
    split
    · rename_i h
      exact Nat.lt_of_lt_of_le hp h
    · exact hp

/-- Art. 23(6): last day of the objection period, two months after notification, four if the
    Parliament or the Council extends it (same rule as CERV Art. 18(6)). -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  CERV.objectionEnd hol notified extended

/-- Art. 23(6): a delegated act enters into force on a day if no objection was expressed and
    either the objection period has expired or both institutions said they would not object. -/
def delegatedInForce (hol : List Date) (notified : Date) (extended objection bothNoObjection :
    Bool) (d : Date) : Bool :=
  CERV.delegatedInForce hol notified extended objection bothNoObjection d

/-- Art. 23(6): an objection always prevents entry into force. -/
theorem objection_blocks (hol : List Date) (n : Date) (e b : Bool) (d : Date) :
    delegatedInForce hol n e true b d = false :=
  CERV.objection_blocks hol n e b d

/-! ## Repeal and transition (Arts. 24 and 25) -/

/-- Art. 24: Regulation (EU) No 1293/2013 is repealed with effect from 1 January 2021. -/
def repealDate : Date := ⟨2021, 1, 1⟩

/-- Art. 25(1): the legal basis under which an action was initiated. -/
inductive Basis where
  /-- Regulation (EC) No 614/2007 (LIFE+). -/
  | life2007
  /-- Regulation (EU) No 1293/2013 (LIFE 2014-2020). -/
  | life2013
  /-- This Regulation. -/
  | life2021
  deriving DecidableEq, Repr

/-- Art. 25(1): the earlier Regulations continue to apply to the actions initiated under them
    until their closure, so the governing rules are those of the basis of initiation. -/
def governingRules (b : Basis) : Basis := b

/-- Arts. 1, 24 and 25(1): on which days an action may be initiated under each basis
    (Regulation 614/2007 was repealed by Regulation 1293/2013, Art. 1 of which ran from
    1 January 2014; only the 2021 boundary is modelled). -/
def mayInitiate (b : Basis) (d : Date) : Bool :=
  match b with
  | .life2021 => inPeriod d
  | .life2007 | .life2013 => decide (d < repealDate)

/-- Art. 24: on no day may an action be initiated both under an earlier Regulation and under this
    one. -/
theorem initiate_exclusive (d : Date) (b : Basis) (hb : b ≠ .life2021)
    (h : mayInitiate b d = true) : mayInitiate .life2021 d = false := by
  have hlt : d < repealDate := by
    cases b with
    | life2021 => exact absurd rfl hb
    | life2007 | life2013 => exact of_decide_eq_true h
  have : ¬ (periodStart ≤ d) := fun h' => absurd h' (Nat.not_le.mpr hlt)
  simp [mayInitiate, inPeriod, this]

/-- Art. 25(3): appropriations beyond 2027 may cover the expenses of Art. 5(5) only to manage
    projects not completed by 31 December 2027. -/
def post2027AppropriationOk (art5_5Expense projectCompletedBy2027 : Bool) : Bool :=
  art5_5Expense && !projectCompletedBy2027

end EuLaw.Programmes.LIFE
