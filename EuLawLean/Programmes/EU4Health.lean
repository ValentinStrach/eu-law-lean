import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology
import EuLawLean.Programmes.CERV
import EuLawLean.Budget.MFF

/-!
# EU4Health Programme: Regulation (EU) 2021/522

Regulation (EU) 2021/522 of the European Parliament and of the Council of 24 March 2021
establishing a Programme for the Union's action in the field of health ('EU4Health Programme')
for the period 2021-2027, and repealing Regulation (EU) No 282/2014, OJ L 107, 26.3.2021, p. 1,
ELI <http://data.europa.eu/eli/reg/2021/522/oj>.

Version used: the text `32021R0522` as retrieved from CELLAR (the OJ version). CELLAR records no
amending act and no corrigendum for this Regulation, so the OJ text is the text in force on
11 December 2026. In particular, neither the MFF mid-term revision (Council Regulation (EU,
Euratom) 2024/765) nor the STEP Regulation (EU) 2024/795 amends its text. The MFF revision did
change Annex II to the MFF Regulation 2020/2093, to which Art. 5(2) refers: see Assumption 1.
Pending proposals were not checked against their text; none is modelled.

No judgment of the Court of Justice is cited: CELLAR links none to this Regulation.

## Units

Amounts are in euro cents. Co-financing rates are whole percentages, as in
`EuLaw.Programmes.CERV.grant` (60 %, 80 %, 100 %); the shares of Art. 5(4) are in basis points
(20 % = 2 000, 12,5 % = 1 250, 8 % = 800) and are checked by cross-multiplication, without
rounding.

## Checked figures and rules

* Art. 1: the Programme runs for the MFF period 2021 to 2027.
* Art. 2(7): a "legal entity" includes a natural person (used with Art. 13(4)).
* Art. 3(a) to (d): four general objectives; Art. 4(a) to (j): ten specific objectives.
* Art. 5(1): financial envelope EUR 2 446 000 000 in current prices.
* Art. 5(2): additional allocation of EUR 2 900 000 000 in 2018 prices under Art. 5 of and
  Annex II to the MFF Regulation 2020/2093.
* Art. 5(3): the amounts may cover technical and administrative assistance.
* Art. 5(4): at least 20 % for Art. 4(a) (health promotion and disease prevention); at most
  12,5 % for procurement complementing national stockpiling (Art. 4(d)); at most 12,5 % for global
  commitments (Art. 4(j)); at most 8 % for administrative expenses (Art. 5(3)).
* Art. 5(5): appropriations for the wholesaler procurement of Art. 9(1)(c) are assigned revenue.
* Art. 5(7): costs may be eligible from 1 January 2021 even before the grant application.
* Art. 5(8): appropriations beyond 31 December 2027 only for the expenses of Art. 5(3).
* Art. 6(1)(a) to (d): association of EEA-EFTA states, candidate countries, neighbourhood
  countries and other third countries, the last under four conditions; identical in substance to
  Art. 8 of the CERV Regulation 2021/692, so `CERV.associated` is reused.
* Art. 7(1), (2) and (4): direct or indirect management; forms of funding; emergency support
  through an NGO with a framework partnership agreement under Regulation 1257/96.
* Art. 8(3): grants at most 60 % of eligible costs, up to 80 % in cases of exceptional utility,
  which include (a) at least 30 % of the budget allocated to Member States whose GNI per
  inhabitant is less than 90 % of the Union average, or (b) bodies from at least 14 participating
  Member States of which at least four have such a GNI.
* Art. 8(4): direct grants of Art. 13(6) (ERNs and other transnational networks) and Art. 13(7)
  (WHO) up to 100 %.
* Art. 9(1) to (3): the three forms of emergency procurement, their trigger, who concludes the
  contracts under Art. 9(1)(b), and the application of the Financial Regulation.
* Art. 11: cumulative funding (same rule as Art. 13(1) of the CERV Regulation, reused).
* Art. 12 and Annex I: eligible actions implement an objective of Art. 3 or 4; Annex I points 1
  to 10 correspond to Art. 4(a) to (j).
* Art. 13(1) to (4): eligible legal entities; non-associated third countries only if listed in
  the annual work programme and necessary, at their own cost; natural persons never get grants.
* Art. 13(5) to (8): direct grants without a call; ERNs "shall" receive them; the three criteria
  for NGO operating grants, including activity in at least half of the Member States.
* Art. 14(1) to (3): costs incurred before the application, costs from the notification of a
  suspected occurrence, costs of entities in non-associated countries during a health crisis.
* Art. 15(3)(b) and (4)(c): the Steering Group is consulted at least 6 months before the draft
  work programme is presented to the committee, and meets at least three times a year.
* Art. 16(2): stakeholders are consulted at least once a year, in the six months preceding that
  presentation.
* Art. 17(2)(b): actions costing EUR 20 000 000 or more are approved by implementing act.
* Art. 20(2) and (3): interim evaluation by 31 December 2024; final evaluation no later than four
  years after the end of the period of Art. 1.
* Art. 23(2): examination procedure; where the committee delivers no opinion, the Commission does
  not adopt the draft (reused from `EuLaw.Institutions.Comitology`).
* Art. 25(2) and (6): delegation for seven years from 26 March 2021; objection period of two
  months, extendable by two (reused from `CERV.objectionEnd`).
* Arts. 27 and 28(1): repeal of Regulation 282/2014 from 1 January 2021; actions initiated under
  it continue under it until closure.
* Art. 29: entry into force on the day of publication (26 March 2021), application from
  1 January 2021.

## Assumptions

1. Art. 5(2) states EUR 2 900 000 000 in 2018 prices "as specified in Annex II" to the MFF
   Regulation. Annex II as replaced by Regulation 2024/765 (read in `EuLaw.Budget.MFF`, from the
   consolidated MFF text 02020R2093-20260424) gives EU4Health a total of EUR 2 055 million in 2018
   prices. The reference is read as dynamic: the amount the Programme actually receives is the
   Annex II figure in force, so since the mid-term revision EUR 845 million less than the figure
   printed in Art. 5(2) (`annexII_below_stated`). Both figures are kept; neither is added to the
   current-price envelope of Art. 5(1).
2. Art. 5(4), "of the amounts referred to in paragraphs 1 and 2": the base is a single total
   supplied by the caller in one price basis (the text adds amounts in current and 2018 prices
   and does not say how they are converted). The four categories are read as disjoint parts of
   that total.
3. Art. 8(3): the second sentence ("may be up to 80 %") applies to action grants and to operating
   grants for non-governmental bodies alike. The list of cases of exceptional utility is not
   exhaustive ("inter alia"): other cases are an input. "Less than 90 %" is strict.
4. Art. 8(3)(b): the four lower-GNI Member States are counted among the 14 participating ones.
5. Art. 13(1)(a)(iii) and (2): an entity of a non-associated third country is eligible only if
   the country is listed in the annual work programme and its participation is necessary for
   the action; Art. 13(3) (it bears its own costs) gives way to Art. 14(3) in a health crisis
   when the costs are duly justified.
6. Art. 14(1): the costs incurred before the application are eligible only from 1 January 2021
   (Art. 5(7)); the "duly justified exceptional cases" of Art. 14(1)(b) and the direct link are
   one Boolean input.
7. Art. 16(2), "in the six months preceding the presentation": the consultation is before the
   presentation and no more than six calendar months before it (`Date.addMonths`).
8. Art. 25(2), "a period of seven years from 26 March 2021": computed with Reg. 1182/71
   (`Period.years 7`), so the delegation can be exercised up to and including 26 March 2028.
   The text has no tacit extension.
9. Art. 13(8)(c), "at least half of the Member States": with 27 Member States, at least 14.
-/

namespace EuLaw.Programmes.EU4Health

open EuLaw.Time

/-! ## Dates (Arts. 1, 27, 29) -/

/-- Art. 29: the date of publication in the Official Journal (OJ L 107, 26.3.2021). -/
def published : Date := ⟨2021, 3, 26⟩

/-- Art. 29 first paragraph: entry into force on the day of publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 29 second paragraph: application from 1 January 2021. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Art. 1: first day of the period of the multiannual financial framework 2021 to 2027. -/
def periodStart : Date := ⟨2021, 1, 1⟩

/-- Art. 1: last day of the period of the multiannual financial framework 2021 to 2027. -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 1: whether a day falls within the period of the Programme. -/
def inPeriod (d : Date) : Bool :=
  decide (periodStart.toDays ≤ d.toDays) && decide (d.toDays ≤ periodEnd.toDays)

/-- Art. 27: Regulation (EU) No 282/2014 is repealed with effect from 1 January 2021. -/
def repeal282 : Date := ⟨2021, 1, 1⟩

/-- Art. 29: the Regulation entered into force on 26 March 2021. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2021, 3, 26⟩ := rfl

/-- Arts. 27 and 29: the Regulation applies, and the repeal takes effect, before its entry into
    force (retroactive application from the start of the MFF period). -/
theorem retroactive : applicationDate = repeal282 ∧ applicationDate < entryIntoForce := by
  decide

/-! ## Objectives (Arts. 3 and 4) and eligible actions (Art. 12, Annex I) -/

/-- Art. 3: the general objectives. -/
inductive GeneralObjective where
  /-- Art. 3(a): improving and fostering health, reducing the burden of diseases. -/
  | a
  /-- Art. 3(b): protecting people from serious cross-border threats to health. -/
  | b
  /-- Art. 3(c): availability, accessibility and affordability of medicinal products, medical
      devices and crisis-relevant products. -/
  | c
  /-- Art. 3(d): strengthening health systems. -/
  | d
  deriving DecidableEq, Repr

/-- Art. 4: the specific objectives. -/
inductive SpecificObjective where
  /-- Art. 4(a): disease prevention, health promotion, health determinants. -/
  | a
  /-- Art. 4(b): prevention of, preparedness for and response to cross-border threats. -/
  | b
  /-- Art. 4(c): medicinal products, medical devices and crisis-relevant products. -/
  | c
  /-- Art. 4(d): complementing national stockpiling of essential crisis-relevant products. -/
  | d
  /-- Art. 4(e): reserve of medical, healthcare and support staff. -/
  | e
  /-- Art. 4(f): health data and digital transformation. -/
  | f
  /-- Art. 4(g): access to quality, patient-centred healthcare. -/
  | g
  /-- Art. 4(h): Union health legislation and evidence-based decision-making. -/
  | h
  /-- Art. 4(i): integrated work among Member States, HTA, ERNs. -/
  | i
  /-- Art. 4(j): global commitments and health initiatives. -/
  | j
  deriving DecidableEq, Repr

/-- Art. 4: every specific objective. -/
def SpecificObjective.all : List SpecificObjective := [.a, .b, .c, .d, .e, .f, .g, .h, .i, .j]

/-- Annex I: the point of Annex I listing the possible actions for each specific objective of
    Art. 4 (point 1 for Art. 4(a) to point 10 for Art. 4(j)). -/
def SpecificObjective.annexIPoint : SpecificObjective → Nat
  | .a => 1 | .b => 2 | .c => 3 | .d => 4 | .e => 5
  | .f => 6 | .g => 7 | .h => 8 | .i => 9 | .j => 10

/-- Annex I: ten objectives, ten points, numbered 1 to 10. -/
theorem annexI_points : SpecificObjective.all.map SpecificObjective.annexIPoint =
    [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] := rfl

/-- Annex I: no two specific objectives share a point of Annex I. -/
theorem annexIPoint_injective (o p : SpecificObjective)
    (h : o.annexIPoint = p.annexIPoint) : o = p := by
  cases o <;> cases p <;> simp_all [SpecificObjective.annexIPoint]

/-- Art. 12: an action and the objectives of Arts. 3 and 4 it implements. -/
structure Action where
  /-- General objectives of Art. 3 implemented. -/
  general : List GeneralObjective
  /-- Specific objectives of Art. 4 implemented. -/
  specific : List SpecificObjective
  deriving Repr

/-- Art. 12: only actions implementing the objectives of Arts. 3 and 4 are eligible. -/
def Action.eligible (x : Action) : Bool := !x.general.isEmpty || !x.specific.isEmpty

/-- Art. 12: an action implementing no objective is never eligible. -/
theorem noObjective_ineligible : Action.eligible ⟨[], []⟩ = false := rfl

/-! ## Budget (Art. 5) -/

/-- Art. 5(1): financial envelope 2021-2027, EUR 2 446 000 000 in current prices, in cents. -/
def envelope : Nat := 244600000000

/-- Art. 5(2): additional allocation as printed in the Regulation, EUR 2 900 000 000 in 2018
    prices, in cents. -/
def additionalStated : Nat := 290000000000

/-- Art. 5(2) with Annex II to the MFF Regulation 2020/2093 as replaced by Regulation 2024/765:
    EUR 2 055 million in 2018 prices, in cents (from `EuLaw.Budget.MFF`). -/
def additionalAnnexII : Nat :=
  EuLaw.Budget.MFF.toCents EuLaw.Budget.MFF.Programme.eu4Health.total

/-- Art. 5(2) and MFF Annex II: the amount in Annex II, as amended in 2024, is EUR 845 million
    (2018 prices) below the figure printed in Art. 5(2). -/
theorem annexII_below_stated :
    additionalAnnexII = 205500000000 ∧
      additionalStated = additionalAnnexII + EuLaw.Budget.MFF.toCents 845 := by
  decide

/-- Art. 5(4): a planned distribution of the amounts of Art. 5(1) and (2), all in one price
    basis (Assumption 2). -/
structure Distribution where
  /-- The amounts of Art. 5(1) and (2). -/
  total : Nat
  /-- Art. 5(4)(a): health promotion and disease prevention (Art. 4(a)). -/
  prevention : Nat
  /-- Art. 5(4)(b): procurement complementing national stockpiling (Art. 4(d)). -/
  stockpiling : Nat
  /-- Art. 5(4)(c): global commitments and health initiatives (Art. 4(j)). -/
  global : Nat
  /-- Art. 5(4)(d): administrative expenses (Art. 5(3)). -/
  admin : Nat
  deriving Repr

/-- Art. 5(4): the floor of (a) and the caps of (b), (c) and (d), in basis points; the four
    categories fit within the total. -/
def Distribution.complies (x : Distribution) : Bool :=
  decide (2000 * x.total ≤ 10000 * x.prevention) &&
  decide (10000 * x.stockpiling ≤ 1250 * x.total) &&
  decide (10000 * x.global ≤ 1250 * x.total) &&
  decide (10000 * x.admin ≤ 800 * x.total) &&
  decide (x.prevention + x.stockpiling + x.global + x.admin ≤ x.total)

/-- Art. 5(4)(b) to (d): the three capped categories together take at most 33 % of the amounts. -/
theorem capped_le_33 (x : Distribution) (h : x.complies = true) :
    10000 * (x.stockpiling + x.global + x.admin) ≤ 3300 * x.total := by
  simp only [Distribution.complies, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 5(4)(a): a compliant distribution leaves at most 80 % of the amounts outside health
    promotion and disease prevention. -/
theorem others_le_80 (x : Distribution) (h : x.complies = true) :
    10000 * (x.total - x.prevention) ≤ 8000 * x.total := by
  simp only [Distribution.complies, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 5(4): non-vacuity witness: the floor and the three caps exactly. -/
def boundaryDistribution : Distribution := ⟨10000, 2000, 1250, 1250, 800⟩

/-- Art. 5(4): the witness complies. -/
theorem boundary_complies : boundaryDistribution.complies = true := by decide

/-- Art. 5(4): compliance is not monotone in the total: adding unallocated money to the total
    can push the reserved share of Art. 5(4)(a) below 20 %. -/
theorem not_monotone_in_total :
    Distribution.complies ⟨10000, 2000, 0, 0, 0⟩ = true ∧
    Distribution.complies ⟨10001, 2000, 0, 0, 0⟩ = false := by decide

/-- Art. 5(8): appropriations may be entered beyond 31 December 2027 only for the expenses of
    Art. 5(3), to manage actions not completed by that date. -/
def appropriationAfter2027Ok (art5_3Expense actionCompletedBy2027 : Bool) : Bool :=
  art5_3Expense && !actionCompletedBy2027

/-! ## Third countries (Art. 6) -/

/-- Art. 6(1): whether a third country is associated to the Programme. Points (a) to (d) and the
    four conditions of point (d) are identical in substance to Art. 8 of the CERV Regulation,
    so its model is reused. -/
def associated (c : CERV.Country) : Bool := CERV.associated c

/-- Art. 6(1)(d)(iii): an agreement giving a third country decision-making power never
    associates it. -/
theorem decisionPower_excludes (c : CERV.Country) (a : CERV.Agreement) (hk : c.kind = .other)
    (ha : c.agreement = some a) (hd : a.noDecisionPower = false) : associated c = false :=
  CERV.decisionPower_excludes c a hk ha hd

/-! ## Implementation (Art. 7) -/

/-- Art. 7(1): the methods of implementation. -/
inductive Management where
  /-- Direct management under the Financial Regulation. -/
  | direct
  /-- Indirect management with the bodies of Art. 62(1)(c) of the Financial Regulation. -/
  | indirect
  /-- Shared management (not provided for by Art. 7(1)). -/
  | shared
  deriving DecidableEq, Repr

/-- Art. 7(1): the Programme is implemented in direct or indirect management only. -/
def Management.allowed : Management → Bool
  | .direct | .indirect => true
  | .shared => false

/-- Art. 7(4): for emergency support operations through a non-governmental organisation, the
    financial and operational capacity criteria are deemed satisfied if a framework partnership
    agreement under Regulation 1257/96 is in force (otherwise they must be assessed). -/
def capacityDeemedSatisfied (emergencySupport throughNgo fpaInForce : Bool) : Bool :=
  emergencySupport && throughNgo && fpaInForce

/-! ## Grants and co-financing (Art. 8) -/

/-- Art. 8(3)(a) and (b): a Member State whose GNI per inhabitant is less than 90 % of the Union
    average (strict inequality). -/
def lowerGni (gniPerInhabitant unionAverage : Nat) : Bool :=
  decide (10 * gniPerInhabitant < 9 * unionAverage)

/-- Art. 8(3): the facts relevant to exceptional utility. -/
structure UtilityFacts where
  /-- Budget of the proposed action. -/
  budget : Nat
  /-- Part of it allocated to lower-GNI Member States. -/
  budgetToLowerGni : Nat
  /-- Number of participating Member States whose bodies take part. -/
  participatingStates : Nat
  /-- Of those, the number of lower-GNI Member States. -/
  lowerGniStates : Nat
  /-- Another case of clear Union added value ("inter alia", Assumption 3). -/
  otherCase : Bool
  deriving Repr

/-- Art. 8(3)(a): at least 30 % of the budget goes to lower-GNI Member States. -/
def UtilityFacts.pointA (u : UtilityFacts) : Bool :=
  decide (30 * u.budget ≤ 100 * u.budgetToLowerGni)

/-- Art. 8(3)(b): bodies from at least 14 participating Member States, of which at least four
    lower-GNI Member States. -/
def UtilityFacts.pointB (u : UtilityFacts) : Bool :=
  decide (14 ≤ u.participatingStates) && decide (4 ≤ u.lowerGniStates)

/-- Art. 8(3): an action of exceptional utility. -/
def UtilityFacts.exceptional (u : UtilityFacts) : Bool := u.pointA || u.pointB || u.otherCase

/-- Arts. 8(3) and 8(4): the kinds of grant. -/
inductive GrantKind where
  /-- Art. 8(3): a grant for an action relating to an objective of the Programme. -/
  | action
  /-- Art. 8(3): a grant for the functioning of a non-governmental body (Art. 13(8)). -/
  | operatingNgo
  /-- Art. 8(4) with Art. 13(6): a direct grant to an ERN or another transnational network. -/
  | networkDirect
  /-- Art. 8(4) with Art. 13(7): a direct grant for actions of the WHO. -/
  | whoDirect
  deriving DecidableEq, Repr

/-- Arts. 8(3) and 8(4): the maximum co-financing rate, in percent of the eligible costs. -/
def maxRate (k : GrantKind) (exceptional : Bool) : Nat :=
  match k with
  | .networkDirect | .whoDirect => 100
  | .action | .operatingNgo => if exceptional then 80 else 60

/-- Arts. 8(3) and 8(4): the maximum Union grant, in cents, rounded down
    (`CERV.grant`). -/
def maxGrant (k : GrantKind) (exceptional : Bool) (eligibleCosts : Nat) : Nat :=
  CERV.grant eligibleCosts (maxRate k exceptional)

/-- Art. 8(3): whether a requested grant respects the ceiling. -/
def grantOk (k : GrantKind) (exceptional : Bool) (eligibleCosts requested : Nat) : Bool :=
  decide (requested ≤ maxGrant k exceptional eligibleCosts)

/-- Arts. 8(3) and 8(4): every rate is at most 100 %. -/
theorem maxRate_le_100 (k : GrantKind) (e : Bool) : maxRate k e ≤ 100 := by
  cases k <;> cases e <;> decide

/-- Arts. 8(3) and 8(4): the Union grant never exceeds the eligible costs. -/
theorem maxGrant_le_costs (k : GrantKind) (e : Bool) (c : Nat) : maxGrant k e c ≤ c :=
  CERV.grant_le_costs c _ (maxRate_le_100 k e)

/-- Art. 8(3): exceptional utility never lowers the ceiling. -/
theorem exceptional_mono (k : GrantKind) (c : Nat) : maxGrant k false c ≤ maxGrant k true c := by
  apply CERV.grant_mono_rate
  cases k <;> decide

/-- Art. 8(3): outside exceptional utility the beneficiary bears at least 40 % of the eligible
    costs of an action. -/
theorem own_share_40 (c : Nat) : 40 * c ≤ 100 * (c - maxGrant .action false c) := by
  show 40 * c ≤ 100 * (c - c * 60 / 100)
  omega

/-- Art. 8(3)(b): 13 participating Member States are never enough under point (b), whatever the
    number of lower-GNI Member States. -/
theorem pointB_needs_14 (u : UtilityFacts) (h : u.participatingStates = 13) :
    u.pointB = false := by
  simp [UtilityFacts.pointB, h]

/-- Art. 8(3)(a): exactly 30 % of the budget to lower-GNI Member States suffices. -/
theorem pointA_boundary : UtilityFacts.pointA ⟨1000, 300, 1, 0, false⟩ = true := by decide

/-- Art. 8(3): a GNI per inhabitant of exactly 90 % of the Union average is not lower. -/
theorem lowerGni_strict : lowerGni 90 100 = false ∧ lowerGni 89 100 = true := by decide

/-! ## Emergency procurement (Arts. 5(5) and 9) -/

/-- Art. 9(1): the trigger: notification of a serious cross-border threat under Art. 9 of
    Decision 1082/2013/EU, or recognition of a public health emergency under its Art. 12. -/
structure EmergencyTrigger where
  /-- Notification under Art. 9 of Decision 1082/2013/EU. -/
  threatNotified : Bool
  /-- Recognition under Art. 12 of Decision 1082/2013/EU. -/
  emergencyRecognised : Bool
  deriving Repr

/-- Art. 9(1)(a) to (c): the forms of emergency procurement. -/
inductive ProcurementForm where
  /-- Art. 9(1)(a): joint procurement with the Member States (Art. 165(2) of the Financial
      Regulation). -/
  | joint
  /-- Art. 9(1)(b): procurement by the Commission on behalf of the Member States. -/
  | onBehalf
  /-- Art. 9(1)(c): the Commission as wholesaler. -/
  | wholesaler
  deriving DecidableEq, Repr

/-- Art. 9(1): the three forms are available only once the trigger has occurred. -/
def formAvailable (t : EmergencyTrigger) (_f : ProcurementForm) : Bool :=
  t.threatNotified || t.emergencyRecognised

/-- Art. 9(2): who concludes the contracts under Art. 9(1)(b). -/
inductive Contractor where
  /-- Art. 9(2)(a): the Commission. -/
  | commission
  /-- Art. 9(2)(b): the participating Member States. -/
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 9(2): the Commission concludes the contracts where the goods or services go to Member
    States or partner organisations; the Member States do where they acquire, rent or lease the
    capacities directly. -/
def contractor (directAcquisition : Bool) : Contractor :=
  if directAcquisition then .memberStates else .commission

/-- Art. 9(3): the Commission follows the Financial Regulation for its own procurement in the
    forms of Art. 9(1)(b) and (c). -/
def commissionOwnProcurement : ProcurementForm → Bool
  | .onBehalf | .wholesaler => true
  | .joint => false

/-- Art. 5(5): appropriations for the wholesaler procurement of Art. 9(1)(c) are assigned
    revenue. -/
def assignedRevenue (f : ProcurementForm) : Bool := f == .wholesaler

/-- Art. 9(1): without a notification or a recognition no emergency form is available. -/
theorem no_trigger_no_form (f : ProcurementForm) :
    formAvailable ⟨false, false⟩ f = false := rfl

/-! ## Cumulative funding (Art. 11) -/

/-- Art. 11(1) and (3): cumulative funding is allowed if the contributions do not cover the same
    costs and do not exceed the total eligible costs (same rule as CERV Art. 13(1)). -/
def cumulativeOk (eligibleCosts : Nat) (cs : List CERV.Contribution) : Bool :=
  CERV.cumulativeOk eligibleCosts cs

/-- Art. 11(3): under allowed cumulative funding, no contribution exceeds the eligible costs. -/
theorem cumulative_each_le (e : Nat) (cs : List CERV.Contribution)
    (h : cumulativeOk e cs = true) (c : CERV.Contribution) (hc : c ∈ cs) : c.amount ≤ e :=
  CERV.cumulative_each_le e cs h c hc

/-! ## Eligible legal entities (Art. 13) -/

/-- Art. 13(1): where, or how, a legal entity is established. -/
inductive Establishment where
  /-- Art. 13(1)(a)(i): a Member State. -/
  | memberState
  /-- Art. 13(1)(a)(i): an overseas country or territory linked to a Member State. -/
  | oct
  /-- Art. 13(1)(a)(ii): a third country associated to the Programme. -/
  | associatedThirdCountry
  /-- Art. 13(1)(a)(iii): a non-associated third country listed in the annual work programme. -/
  | listedThirdCountry
  /-- A non-associated third country not listed. -/
  | otherThirdCountry
  /-- Art. 13(1)(b): a legal entity created under Union law. -/
  | unionLaw
  /-- Art. 13(1)(b): an international organisation. -/
  | internationalOrganisation
  deriving DecidableEq, Repr

/-- Art. 13(1) to (3): eligibility for funding (in addition to Art. 197 of the Financial
    Regulation, not modelled); `necessary`: participation is necessary for the objectives of
    the action (Art. 13(2)). -/
def eligibleForFunding (e : Establishment) (necessary : Bool) : Bool :=
  match e with
  | .memberState | .oct | .associatedThirdCountry | .unionLaw | .internationalOrganisation => true
  | .listedThirdCountry => necessary
  | .otherThirdCountry => false

/-- Art. 13(4): grants: a natural person, although a legal entity under Art. 2(7), is never
    eligible. -/
def eligibleForGrant (e : Establishment) (naturalPerson necessary : Bool) : Bool :=
  !naturalPerson && eligibleForFunding e necessary

/-- Art. 13(3): entities of non-associated third countries bear the cost of their
    participation. -/
def bearsOwnCosts : Establishment → Bool
  | .listedThirdCountry | .otherThirdCountry => true
  | _ => false

/-- Arts. 13(3) and 14(3): whether the Programme may cover an entity's costs; for entities of
    non-associated countries only in a health crisis caused by a serious cross-border threat and
    when duly justified for the protection of the health of people in the Union. -/
def costsCoverable (e : Establishment) (healthCrisis justified : Bool) : Bool :=
  !bearsOwnCosts e || (healthCrisis && justified)

/-- Art. 13(4): natural persons never receive grants, wherever they are. -/
theorem naturalPerson_noGrant (e : Establishment) (n : Bool) :
    eligibleForGrant e true n = false := rfl

/-- Art. 13(2): an entity of a non-associated third country is eligible only if its country is
    listed and its participation is necessary. -/
theorem nonAssociated_eligible_iff (e : Establishment) (n : Bool)
    (he : e = .listedThirdCountry ∨ e = .otherThirdCountry) :
    eligibleForFunding e n = true ↔ e = .listedThirdCountry ∧ n = true := by
  rcases he with rfl | rfl <;> simp [eligibleForFunding]

/-- Arts. 13(3) and 14(3): outside a health crisis the Programme never covers the costs of a
    non-associated third-country entity. -/
theorem noCrisis_ownCosts (e : Establishment) (j : Bool) (h : bearsOwnCosts e = true) :
    costsCoverable e false j = false := by
  simp [costsCoverable, h]

/-! ## Direct grants without a call (Art. 13(5) to (8)) -/

/-- Art. 13(5) to (8): recipients of direct grants awarded without a call for proposals. -/
inductive DirectRecipient where
  /-- Art. 13(5): actions co-financed by competent health authorities, international health
      organisations or bodies mandated by them. -/
  | coFinancedAction
  /-- Art. 13(6) first sentence: a European Reference Network. -/
  | ern
  /-- Art. 13(6) second sentence: another transnational network set out under Union law. -/
  | otherNetwork
  /-- Art. 13(7): actions of the WHO. -/
  | who
  /-- Art. 13(8): the functioning of a non-governmental body. -/
  | ngo
  deriving DecidableEq, Repr

/-- Art. 13(6) to (8): the kind of grant for the co-financing rate of Art. 8; grants under
    Art. 13(5) are action grants. -/
def DirectRecipient.grantKind : DirectRecipient → GrantKind
  | .coFinancedAction => .action
  | .ern | .otherNetwork => .networkDirect
  | .who => .whoDirect
  | .ngo => .operatingNgo

/-- Art. 13(8)(a) to (c): the criteria for operating grants to non-governmental bodies. -/
structure NgoCriteria where
  /-- (a) non-profit-making and independent of industry and conflicting interests. -/
  nonProfitIndependent : Bool
  /-- (b) works in public health, pursues a specific objective, effective role at Union level. -/
  publicHealthRole : Bool
  /-- (c) active at Union level. -/
  activeAtUnionLevel : Bool
  /-- (c) number of Member States in which it is active. -/
  statesActive : Nat
  /-- (c) balanced geographical coverage of the Union. -/
  balancedCoverage : Bool
  deriving Repr

/-- Art. 13(8)(a) to (c): all criteria are met (`memberStates`: the number of Member States). -/
def NgoCriteria.met (c : NgoCriteria) (memberStates : Nat := 27) : Bool :=
  c.nonProfitIndependent && c.publicHealthRole && c.activeAtUnionLevel &&
    decide (memberStates ≤ 2 * c.statesActive) && c.balancedCoverage

/-- Art. 13(5) to (8): the status of an award without a call. -/
inductive Award where
  /-- "shall be awarded" (Art. 13(6), ERNs). -/
  | mandatory
  /-- "may be awarded". -/
  | permitted
  /-- The conditions are not met: a call for proposals is needed. -/
  | callNeeded
  deriving DecidableEq, Repr

/-- Art. 13(5) to (8): award without a call; `conditions`: the conditions of the paragraph
    concerned (justification and Union added value in the work programme for (5), (7) and (8),
    co-financing for (5), a network set out under Union law for (6)); for NGOs the criteria of
    Art. 13(8) must also be met. -/
def withoutCall (r : DirectRecipient) (conditions : Bool) (ngo : Option NgoCriteria := none) :
    Award :=
  match r with
  | .ern => .mandatory
  | .ngo =>
    if conditions && (ngo.map (fun c => c.met)).getD false then .permitted else .callNeeded
  | _ => if conditions then .permitted else .callNeeded

/-- Art. 13(6): ERNs receive direct grants whatever the other conditions. -/
theorem ern_mandatory (c : Bool) (n : Option NgoCriteria) : withoutCall .ern c n = .mandatory :=
  rfl

/-- Art. 13(8)(c): with 27 Member States, activity in 13 is not enough, in 14 it is. -/
theorem ngo_half_of_27 :
    NgoCriteria.met ⟨true, true, true, 13, true⟩ = false ∧
    NgoCriteria.met ⟨true, true, true, 14, true⟩ = true := by decide

/-- Arts. 8(4) and 13(6), (7): ERNs, other networks and the WHO may be funded at 100 %; operating
    grants to NGOs and co-financed actions under Art. 13(5) may not. -/
theorem fullFunding_iff (r : DirectRecipient) :
    maxRate r.grantKind true = 100 ↔ r = .ern ∨ r = .otherNetwork ∨ r = .who := by
  cases r <;> decide

/-! ## Eligible costs in time (Arts. 5(7) and 14) -/

/-- Arts. 5(7) and 14(1): costs incurred before the grant application are eligible from
    1 January 2021 for actions under the general objective of Art. 3(b), and for other actions
    in duly justified exceptional cases directly linked to the action (Assumption 6); costs
    incurred after the application are eligible as usual. -/
def costEligibleInTime (incurred application : Date) (art3b exceptionalLinked : Bool) : Bool :=
  decide (application.toDays ≤ incurred.toDays) ||
    (decide (periodStart.toDays ≤ incurred.toDays) && (art3b || exceptionalLinked))

/-- Art. 14(2): costs of measures addressing a suspected occurrence of a disease are eligible from
    the notification to the Commission, provided the occurrence is later confirmed. -/
def suspectedOccurrenceCostEligible (incurred notified : Date) (confirmed : Bool) : Bool :=
  confirmed && decide (notified.toDays ≤ incurred.toDays)

/-- Arts. 5(7) and 14(1): no cost incurred before 1 January 2021 and before the application is
    ever eligible. -/
theorem no_cost_before_2021 (incurred application : Date) (a e : Bool)
    (h1 : incurred.toDays < periodStart.toDays) (h2 : incurred.toDays < application.toDays) :
    costEligibleInTime incurred application a e = false := by
  have h3 : ¬ application.toDays ≤ incurred.toDays := by omega
  have h4 : ¬ periodStart.toDays ≤ incurred.toDays := by omega
  simp [costEligibleInTime, h3, h4]

/-- Art. 14(1)(a): for actions under Art. 3(b), costs from 1 January 2021 are eligible even
    before the application. -/
theorem art3b_preApplication (incurred application : Date)
    (h : periodStart.toDays ≤ incurred.toDays) :
    costEligibleInTime incurred application true false = true := by
  simp [costEligibleInTime, h]

/-- Art. 14(2): costs before the notification are never eligible under that paragraph. -/
theorem suspected_before_notification (incurred notified : Date) (c : Bool)
    (h : incurred.toDays < notified.toDays) :
    suspectedOccurrenceCostEligible incurred notified c = false := by
  have h' : ¬ notified.toDays ≤ incurred.toDays := by omega
  simp [suspectedOccurrenceCostEligible, h']

/-! ## Governance (Arts. 15 to 17 and 23) -/

/-- Art. 15(3)(b): the Steering Group is consulted at least 6 months before the draft annual work
    programme is presented to the committee of Art. 23(1). -/
def steeringConsultationTimely (consulted presentation : Date) : Bool :=
  decide ((consulted.addMonths 6).toDays ≤ presentation.toDays)

/-- Art. 16(2): stakeholders are consulted in the six months preceding the presentation of the
    draft work programme (Assumption 7). -/
def stakeholderConsultationTimely (consulted presentation : Date) : Bool :=
  decide (consulted.toDays < presentation.toDays) &&
    decide (presentation.toDays ≤ (consulted.addMonths 6).toDays)

/-- Art. 15(4)(c): the Steering Group meets at least three times a year. -/
def meetingsOk (meetingsInYear : Nat) : Bool := decide (3 ≤ meetingsInYear)

/-- Arts. 15(3)(b) and 16(2): a single consultation can satisfy both timing rules only if it is
    held exactly six months before the presentation. -/
theorem both_timely_only_at_six_months (c p : Date)
    (h1 : steeringConsultationTimely c p = true) (h2 : stakeholderConsultationTimely c p = true) :
    (c.addMonths 6).toDays = p.toDays := by
  simp only [steeringConsultationTimely, stakeholderConsultationTimely, Bool.and_eq_true,
    decide_eq_true_eq] at h1 h2
  omega

/-- Art. 17(2)(b): EUR 20 000 000 in cents. -/
def approvalThreshold : Nat := 2000000000

/-- Art. 17(2)(b): actions with a cost of EUR 20 000 000 or more are approved by implementing
    act. -/
def needsImplementingAct (cost : Nat) : Bool := decide (approvalThreshold ≤ cost)

/-- Art. 17(2)(b): the duty is monotone in the cost of the action. -/
theorem needsImplementingAct_mono {a b : Nat} (h : a ≤ b) (ha : needsImplementingAct a = true) :
    needsImplementingAct b = true := by
  simp only [needsImplementingAct, decide_eq_true_eq] at ha ⊢
  omega

/-- Art. 23(2): the examination procedure, with the clause that the Commission does not adopt the
    draft where the committee delivers no opinion (Art. 5(4)(b) of Regulation 182/2011). -/
def committeeContext : EuLaw.Institutions.Comitology.Context := { noOpinionBars := true }

/-- Art. 23(2) second subparagraph: without an opinion of the EU4Health Programme Committee the
    draft cannot be adopted at that stage. -/
theorem noOpinion_no_adoption (b : EuLaw.Institutions.Ballot)
    (h : EuLaw.Institutions.Comitology.examinationOpinion committeeContext.allParticipate b =
      .noOpinion) :
    (EuLaw.Institutions.Comitology.examinationOutcome committeeContext b).rank = 0 :=
  EuLaw.Institutions.Comitology.noOpinion_blocks_of_basicAct committeeContext b rfl h

/-! ## Evaluation and delegated acts (Arts. 20 and 25) -/

/-- Art. 20(2): the interim evaluation is presented no later than 31 December 2024. -/
def interimDeadline : Date := ⟨2024, 12, 31⟩

/-- Art. 20(3): the final evaluation is presented no later than four years after the end of the
    period of Art. 1 (Reg. 1182/71): 31 December 2031. -/
def finalDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 4).lastDay periodEnd)

/-- Art. 20(2): the interim evaluation is due within the period of the Programme. -/
theorem interim_inPeriod : inPeriod interimDeadline = true := by decide

/-- Art. 25(2): the delegation runs from 26 March 2021. -/
def delegationStart : Date := ⟨2021, 3, 26⟩

/-- Art. 25(2): last day of the seven-year delegation (Assumption 8). -/
def delegationEnd : Date := Date.ofDays ((Reg1182_71.Period.years 7).lastDay delegationStart)

/-- Art. 25(2): whether the Commission may adopt a delegated act amending Annex II on a day. -/
def mayAdoptDelegated (d : Date) : Bool :=
  decide (delegationStart.toDays ≤ d.toDays) && decide (d.toDays ≤ delegationEnd.toDays)

/-- Art. 25(6): last day of the objection period: two months after notification, four if the
    European Parliament or the Council extends it (reused from the CERV Regulation, whose
    Art. 18(6) has the same periods). -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  CERV.objectionEnd hol notified extended

/-- Art. 25(6): a delegated act enters into force if no objection was expressed and either the
    period has expired or both institutions said they will not object. -/
def delegatedInForce (hol : List Date) (notified : Date)
    (extended objection bothNoObjection : Bool) (d : Date) : Bool :=
  CERV.delegatedInForce hol notified extended objection bothNoObjection d

/-- Art. 25(6): an objection always prevents entry into force. -/
theorem objection_blocks (hol : List Date) (n : Date) (e b : Bool) (d : Date) :
    delegatedInForce hol n e true b d = false :=
  CERV.objection_blocks hol n e b d

/-! ## Repeal and transition (Arts. 27 and 28) -/

/-- Arts. 27 and 28(1): the Regulation under which an action was initiated. -/
inductive Basis where
  /-- Regulation (EU) No 282/2014 (third health programme 2014-2020). -/
  | reg282_2014
  /-- This Regulation. -/
  | eu4Health
  deriving DecidableEq, Repr

/-- Art. 28(1): Regulation 282/2014 continues to govern the actions initiated under it until
    their closure; other actions follow this Regulation. -/
def governingRules (b : Basis) : Basis := b

/-- Art. 27: from 1 January 2021 no action may be initiated under Regulation 282/2014; actions
    under the Programme are initiated within its period. -/
def mayInitiate (b : Basis) (d : Date) : Bool :=
  match b with
  | .eu4Health => inPeriod d
  | .reg282_2014 => decide (d.toDays < repeal282.toDays)

/-- Arts. 27 and 1: on no day may an action be initiated under both Regulations. -/
theorem initiate_exclusive (d : Date) :
    !(mayInitiate .reg282_2014 d && mayInitiate .eu4Health d) = true := by
  by_cases h : d.toDays < repeal282.toDays
  · have h' : ¬ periodStart.toDays ≤ d.toDays := by
      simp only [repeal282, periodStart] at h ⊢; omega
    simp [mayInitiate, inPeriod, h']
  · simp [mayInitiate, h]

/-- Arts. 1, 20(2) and 29: application, entry into force, interim evaluation and end of the
    period follow one another in that order. -/
theorem dates_ordered :
    applicationDate.toDays < entryIntoForce.toDays ∧
    entryIntoForce.toDays < interimDeadline.toDays ∧
    interimDeadline.toDays < periodEnd.toDays := by decide

end EuLaw.Programmes.EU4Health
