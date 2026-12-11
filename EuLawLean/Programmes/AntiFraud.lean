import EuLawLean.Programmes.CERV

/-!
# Union Anti-Fraud Programme: Regulation (EU) 2021/785

Regulation (EU) 2021/785 of the European Parliament and of the Council of 29 April 2021
establishing the Union Anti-Fraud Programme and repealing Regulation (EU) No 250/2014,
OJ L 172, 17.5.2021, p. 110, ELI <http://data.europa.eu/eli/reg/2021/785/oj>.

Version used: the text `32021R0785` as retrieved from CELLAR (the OJ version). CELLAR records no
amending act and no corrigendum for this Regulation, so the OJ text is the text in force on
11 December 2026. No CJEU judgment is linked to it by CELLAR; none is cited.
Pending proposals were not checked against their text; none is modelled.

The Programme is the successor of the Hercule III programme (Regulation (EU) No 250/2014) and
takes over the financing of the Anti-Fraud Information System (AFIS) previously based on
Art. 42a of Council Regulation (EC) No 515/97, and of the Irregularity Management System (IMS)
(recitals; Annex II, indicator 2).

## Checked figures and rules

* Art. 1: the Programme runs for the MFF 2021-2027 (1 January 2021 to 31 December 2027).
* Art. 2: two general objectives and three specific objectives, points (a) to (c) of Art. 2(2).
* Art. 3(1): financial envelope EUR 181,207 million (EUR 181 207 000) in current prices.
* Art. 3(2): indicative allocation by specific objective: EUR 114,207 million for point (a),
  EUR 7 million for point (b), EUR 60 million for point (c); the three add up exactly to the
  envelope (`allocation_sum`). Point (a) is about 63 % of the envelope (`objectiveA_share`).
* Art. 3(3): up to 2 % of the envelope for technical and administrative assistance, that is at
  most EUR 3 624 140 (`taCap_value`).
* Art. 4: association of third countries, points (a) to (d), with the four conditions of the
  specific agreement of point (d); the wording is the same as Art. 8 of the CERV Regulation
  2021/692, whose model (`CERV.Country`, `CERV.associated`) is reused.
* Art. 5(1): direct management, or indirect management with a body under Art. 62(1), first
  subparagraph, point (c) of the Financial Regulation.
* Art. 5(2) and (3), Annex I: forms of funding; the six indicative cost types for actions under
  Regulation (EC) No 515/97.
* Art. 6: rights and access for the authorising officer, OLAF (including on-the-spot checks
  under Regulation 883/2013) and the Court of Auditors in participating third countries.
* Art. 8: co-financing rate at most 80 % of the eligible costs; up to 90 % in exceptional and
  duly justified cases defined in the work programme (Art. 11).
* Art. 9: eligible actions: only actions implementing the Art. 2 objectives; the indicative list
  of Art. 9(2)(a) to (f).
* Art. 10(2) and (3): eligible entities: public authorities (Member State or overseas country or
  territory, associated third country, listed third country), research and educational
  institutes and non-profit entities established and operating for at least one year (Member
  State, associated third country, listed third country), and legal entities created under Union
  law and international organisations; entities in non-associated third countries only where
  necessary, bearing in principle their own costs.
* Art. 12(1) and Annex II: four indicators, at least one for each specific objective.
* Art. 13(2) and (3): interim evaluation no later than four years after the start of
  implementation (1 January 2025 on the assumption below); final evaluation no later than four
  years after the end of the period (31 December 2031).
* Art. 14(2) and (6): delegation until 31 December 2028; objection period two months, extended
  by two months on request (reusing the CERV model of the same clause).
* Art. 15(1): visibility duty, except where it risks compromising anti-fraud and customs
  operational activities.
* Art. 16: Art. 42a(1) and (2) of Regulation (EC) No 515/97 are deleted.
* Art. 17: Regulation (EU) No 250/2014 is repealed with effect from 1 January 2021.
* Art. 18(1) and (3): actions initiated under the old rules continue under them until closure;
  costs incurred before the application may be eligible from 1 January 2021 where the financing
  decision so specifies.
* Art. 19: entry into force on the day of publication (17 May 2021), application from
  1 January 2021.

## Differences from the figures given in the brief

* The budget and its indicative split are in Art. 3, not Art. 4 (Art. 4 is association of third
  countries). The split is by specific objective (EUR 114,207 million, 7 million, 60 million),
  not a percentage floor: there is no "at least 70 %" rule; point (a) is about 63,03 %.
* Eligible entities are in Art. 10; third-country association in Art. 4 (not Art. 5, which
  covers implementation and forms of funding).
* Evaluation is Art. 13; Art. 14 is the exercise of the delegation.

## Assumptions

1. Art. 13(2): "the start of the implementation of the Programme" is taken to be 1 January 2021,
   the date of application of Art. 19; the deadline is also given as a function of another start
   date. Periods of years and months follow Reg. 1182/71 Art. 3(2)(c), as in the CERV model.
2. Art. 13(3): "at the end of the implementation of the Programme" is read as not before the end
   of the period of Art. 1 (31 December 2027).
3. Art. 10(2)(a)(iii) and (b)(iii) with Art. 10(3): an entity in a third country that is not
   associated is eligible only if the country is listed in the work programme and its
   participation is necessary for the objectives of the action (both conditions).
4. Art. 10(2)(b): "established and ... operating for at least one year" is checked at a reference
   date (for example the deadline for applications), as one year from the date of establishment;
   operation since establishment is an input.
5. Art. 10(2)(c): legal entities created under Union law and international organisations are
   eligible without the "can contribute" and place-of-establishment conditions of points (a)
   and (b), as the text states none.
6. Art. 8: the 80 % and 90 % ceilings are on the grant as a share of the eligible costs, checked
   exactly in basis points; whether a case is exceptional, duly justified and defined in the work
   programme is an input.
7. Art. 14(2): the power to adopt delegated acts runs from entry into force (17 May 2021) to
   31 December 2028 inclusive.
-/

namespace EuLaw.Programmes.AntiFraud

open EuLaw.Time

/-! ## Period and dates (Arts. 1, 17 and 19) -/

/-- Art. 1: first day of the programme period (MFF 2021-2027). -/
def periodStart : Date := ⟨2021, 1, 1⟩

/-- Art. 1: last day of the programme period (MFF 2021-2027). -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 19: publication in the Official Journal, OJ L 172, 17.5.2021, p. 110. -/
def published : Date := ⟨2021, 5, 17⟩

/-- Art. 19, first paragraph: entry into force on the day of publication. -/
def entryIntoForce : Date := published

/-- Art. 19, second paragraph: application from 1 January 2021. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Art. 17: Regulation (EU) No 250/2014 (Hercule III) is repealed with effect from
    1 January 2021. -/
def hercule3RepealDate : Date := ⟨2021, 1, 1⟩

/-- Art. 1: whether a day falls in the programme period. -/
def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-- Art. 19: the Regulation applies retroactively: its application precedes its entry into
    force. -/
theorem applies_before_in_force : applicationDate < entryIntoForce := by decide

/-- Arts. 17 and 19: the repeal of Hercule III takes effect on the first day of application, so
    there is no gap between the two programmes. -/
theorem repeal_meets_application : hercule3RepealDate = applicationDate ∧
    applicationDate = periodStart := ⟨rfl, rfl⟩

/-! ## Objectives (Art. 2) -/

/-- Art. 2(1): the general objectives. -/
inductive GeneralObjective where
  /-- Art. 2(1)(a): protect the financial interests of the Union. -/
  | protectFinancialInterests
  /-- Art. 2(1)(b): support mutual assistance in customs and agricultural matters. -/
  | mutualAssistance
  deriving DecidableEq, Repr

/-- Art. 2(2): the specific objectives. -/
inductive SpecificObjective where
  /-- Art. 2(2)(a): prevent and combat fraud, corruption and other illegal activities affecting
      the financial interests of the Union (the former Hercule strand). -/
  | a
  /-- Art. 2(2)(b): support the reporting of irregularities for shared management and
      pre-accession funds (IMS). -/
  | b
  /-- Art. 2(2)(c): tools for information exchange and operational support in mutual
      administrative assistance in customs and agricultural matters (AFIS). -/
  | c
  deriving DecidableEq, Repr

/-- Art. 2(2): the three specific objectives, for sums. -/
def objectives : List SpecificObjective := [.a, .b, .c]

/-- Art. 2(2): the list of specific objectives is complete. -/
theorem objectives_complete (o : SpecificObjective) : o ∈ objectives := by
  cases o <;> decide

/-! ## Budget (Art. 3) -/

/-- Art. 3(1): the financial envelope for 2021-2027, EUR 181,207 million in current prices,
    in euro cents. -/
def envelope : Nat := 18120700000

/-- Art. 3(2): indicative allocation per specific objective, in euro cents. -/
def allocation : SpecificObjective → Nat
  | .a => 11420700000
  | .b => 700000000
  | .c => 6000000000

/-- Art. 3(2): the three indicative amounts add up exactly to the envelope of Art. 3(1). -/
theorem allocation_sum : (objectives.map allocation).sum = envelope := by decide

/-- Art. 3(2) and 3(3), second sentence: point (a), the only Union programme addressing the
    expenditure side, receives the largest allocation. -/
theorem objectiveA_largest (o : SpecificObjective) : allocation o ≤ allocation .a := by
  cases o <;> decide

/-- Art. 3(2)(a): point (a) is between 63 % and 64 % of the envelope; in particular it is not
    70 % of it (there is no percentage floor in the text). -/
theorem objectiveA_share :
    63 * envelope < 100 * allocation .a ∧ 100 * allocation .a < 64 * envelope := by decide

/-- Art. 3(3): the ceiling for technical and administrative assistance, 2 % of the envelope, in
    basis points. -/
def taCapBp : Nat := 200

/-- Art. 3(3): whether an amount of technical and administrative assistance (in cents) stays
    within 2 % of the envelope (exact comparison, no rounding). -/
def taWithinCap (ta : Nat) : Bool := decide (10000 * ta ≤ taCapBp * envelope)

/-- Art. 3(3): the largest admissible amount, EUR 3 624 140 (2 % divides the envelope exactly). -/
def taCap : Nat := envelope * taCapBp / 10000

/-- Art. 3(3): the cap is EUR 3 624 140, in cents. -/
theorem taCap_value : taCap = 362414000 := by decide

/-- Art. 3(3): an amount is within the cap exactly when it does not exceed `taCap`. -/
theorem taWithinCap_iff (ta : Nat) : taWithinCap ta = true ↔ ta ≤ taCap := by
  unfold taWithinCap taCap taCapBp envelope
  rw [decide_eq_true_iff]
  omega

/-! ## Association of third countries (Art. 4) -/

/-- Art. 4(a) to (d): whether a third country is associated to the Programme. The wording is the
    same as Art. 8 of the CERV Regulation, whose model is reused: EEA-EFTA, candidate and
    neighbourhood countries with their arrangements in force, other third countries only under a
    specific agreement meeting conditions (i) to (iv). -/
def associated (c : CERV.Country) : Bool := CERV.associated c

/-- Art. 4(d)(iii): an agreement conferring decision-making power never associates a third
    country. -/
theorem decisionPower_excludes (c : CERV.Country) (a : CERV.Agreement) (hk : c.kind = .other)
    (ha : c.agreement = some a) (hd : a.noDecisionPower = false) : associated c = false :=
  CERV.decisionPower_excludes c a hk ha hd

/-- Art. 4(d) and Art. 6: a third country without an agreement is never associated under
    point (d). -/
theorem other_needs_agreement (c : CERV.Country) (hk : c.kind = .other) (ha : c.agreement = none) :
    associated c = false := by
  simp [associated, CERV.associated, hk, ha]

/-! ## Implementation and forms of funding (Art. 5 and Annex I) -/

/-- Art. 5(1): methods of budget implementation. -/
inductive Management where
  /-- Direct management by the Commission. -/
  | direct
  /-- Indirect management with a body under Art. 62(1), first subparagraph, point (c) of the
      Financial Regulation. -/
  | indirectArt62c
  /-- Indirect management with another kind of body. -/
  | indirectOther
  /-- Shared management with the Member States. -/
  | shared
  deriving DecidableEq, Repr

/-- Art. 5(1): the Programme is implemented only in direct management or in indirect management
    with an Art. 62(1)(c) body; never in shared management. -/
def managementAllowed : Management → Bool
  | .direct | .indirectArt62c => true
  | .indirectOther | .shared => false

/-- Art. 5(2): forms of funding of the Financial Regulation; Art. 5(2) names grants,
    procurement and the reimbursement of travel and subsistence expenses (FR Art. 238). -/
inductive FundingForm where
  | grant
  | procurement
  /-- FR Art. 238: reimbursement of travel and subsistence expenses. -/
  | travelSubsistence
  | prize
  | financialInstrument
  | budgetaryGuarantee
  | blending
  deriving DecidableEq, Repr

/-- Art. 5(2): the forms the provision names "in particular"; every other form of the Financial
    Regulation is also allowed. -/
def FundingForm.namedInArt5 : FundingForm → Bool
  | .grant | .procurement | .travelSubsistence => true
  | _ => false

/-- Art. 5(2): any form laid down in the Financial Regulation may be used. -/
def FundingForm.allowed (_ : FundingForm) : Bool := true

/-- Annex I, points (a) to (f): indicative cost types for actions under Regulation (EC)
    No 515/97 (Art. 5(3)). -/
inductive Annex1Cost where
  /-- (a) permanent technical infrastructure for joint customs operations. -/
  | infrastructure
  /-- (b) travel, subsistence and allowances of Member State and third-country representatives. -/
  | travel
  /-- (c) computer hardware, software and dedicated network connections. -/
  | computing
  /-- (d) provision of information and access to data and data sources. -/
  | information
  /-- (e) use of the Customs Information System (Decision 2009/917/JHA). -/
  | customsInformationSystem
  /-- (f) Union components of the common communication network. -/
  | commonNetwork
  deriving DecidableEq, Repr

/-- Annex I: the full indicative list. -/
def annex1 : List Annex1Cost :=
  [.infrastructure, .travel, .computing, .information, .customsInformationSystem, .commonNetwork]

/-- Annex I: six cost types. -/
theorem annex1_length : annex1.length = 6 := rfl

/-! ## Protection of the financial interests in third countries (Art. 6) -/

/-- Art. 6: the rights and access a participating third country grants. -/
structure ThirdCountryAccess where
  /-- Rights of the authorising officer responsible. -/
  authorisingOfficer : Bool
  /-- OLAF investigations under Regulation 883/2013. -/
  olafInvestigations : Bool
  /-- OLAF on-the-spot checks and inspections. -/
  olafOnTheSpot : Bool
  /-- Rights of the Court of Auditors. -/
  courtOfAuditors : Bool
  deriving Repr

/-- Art. 6: the third country grants all the rights and access required. -/
def ThirdCountryAccess.complies (a : ThirdCountryAccess) : Bool :=
  a.authorisingOfficer && a.olafInvestigations && a.olafOnTheSpot && a.courtOfAuditors

/-- Art. 6: refusing OLAF on-the-spot checks is never compliant. -/
theorem noOnTheSpot_fails (a : ThirdCountryAccess) (h : a.olafOnTheSpot = false) :
    a.complies = false := by
  simp [ThirdCountryAccess.complies, h]

/-! ## Co-financing (Art. 8) -/

/-- Art. 8: the co-financing ceiling in basis points: 80 %, or 90 % in exceptional and duly
    justified cases. -/
def ceilingBp (exceptional : Bool) : Nat := if exceptional then 9000 else 8000

/-- Art. 8: whether a grant (cents) is within the ceiling for given eligible costs (cents). -/
def withinCeiling (exceptional : Bool) (eligibleCosts grant : Nat) : Bool :=
  decide (10000 * grant ≤ ceilingBp exceptional * eligibleCosts)

/-- Art. 8: a grant request with the facts that decide the ceiling. -/
structure GrantRequest where
  /-- Eligible costs, in cents. -/
  eligibleCosts : Nat
  /-- Requested Union grant, in cents. -/
  grant : Nat
  /-- The case is of a kind defined as exceptional in the work programme (Art. 11). -/
  definedInWorkProgramme : Bool
  /-- The higher rate is duly justified for this action. -/
  dulyJustified : Bool
  deriving Repr

/-- Art. 8, second sentence: the 90 % ceiling applies only to exceptional cases that are both
    defined in the work programme and duly justified. -/
def GrantRequest.exceptional (r : GrantRequest) : Bool :=
  r.definedInWorkProgramme && r.dulyJustified

/-- Art. 8: the request respects the co-financing ceiling. -/
def GrantRequest.complies (r : GrantRequest) : Bool :=
  withinCeiling r.exceptional r.eligibleCosts r.grant

/-- Art. 8: the largest grant for given eligible costs, rounded down to the cent. -/
def maxGrant (exceptional : Bool) (eligibleCosts : Nat) : Nat :=
  ceilingBp exceptional * eligibleCosts / 10000

/-- Art. 8: no grant ever exceeds 90 % of the eligible costs. -/
theorem never_above_90 (e : Bool) (c g : Nat) (h : withinCeiling e c g = true) :
    10 * g ≤ 9 * c := by
  cases e <;> simp [withinCeiling, ceilingBp] at h <;> omega

/-- Art. 8: outside exceptional cases, no grant exceeds 80 % of the eligible costs. -/
theorem standard_at_most_80 (c g : Nat) (h : withinCeiling false c g = true) :
    5 * g ≤ 4 * c := by
  simp [withinCeiling, ceilingBp] at h
  omega

/-- Art. 8: what is allowed at 80 % is allowed in an exceptional case. -/
theorem standard_implies_exceptional (c g : Nat) (h : withinCeiling false c g = true) :
    withinCeiling true c g = true := by
  simp [withinCeiling, ceilingBp] at *
  omega

/-- Art. 8: larger eligible costs never make a compliant grant non-compliant. -/
theorem withinCeiling_mono_costs (e : Bool) {c d : Nat} (g : Nat) (hcd : c ≤ d)
    (h : withinCeiling e c g = true) : withinCeiling e d g = true := by
  simp only [withinCeiling, decide_eq_true_eq] at *
  exact Nat.le_trans h (Nat.mul_le_mul_left _ hcd)

/-- Art. 8: a smaller grant stays compliant. -/
theorem withinCeiling_mono_grant (e : Bool) (c : Nat) {g h : Nat} (hgh : g ≤ h)
    (hh : withinCeiling e c h = true) : withinCeiling e c g = true := by
  simp only [withinCeiling, decide_eq_true_eq] at *
  omega

/-- Art. 8: `maxGrant` itself is within the ceiling. -/
theorem maxGrant_within (e : Bool) (c : Nat) : withinCeiling e c (maxGrant e c) = true := by
  unfold withinCeiling maxGrant
  rw [decide_eq_true_iff]
  have := Nat.div_mul_le_self (ceilingBp e * c) 10000
  omega

/-- Art. 8: a justified case that the work programme does not define gets only 80 %: an 85 %
    grant fails (counterexample to "duly justified suffices"). -/
theorem justified_not_defined_fails :
    (GrantRequest.complies ⟨100000, 85000, false, true⟩ = false) ∧
    (GrantRequest.complies ⟨100000, 85000, true, true⟩ = true) := by decide

/-! ## Eligible actions (Art. 9) -/

/-- Art. 9(2)(a) to (f): the indicative list of eligible actions. -/
inductive ActionKind where
  /-- (a) technical knowledge, specialised equipment and IT tools. -/
  | equipment
  /-- (b) staff exchanges, joint investigation teams, cross-border operations. -/
  | staffExchange
  /-- (c) technical and operational support to national investigations. -/
  | operationalSupport
  /-- (d) IT capacity in Member States and third countries, data exchange. -/
  | itCapacity
  /-- (e) training, risk analysis workshops, conferences and studies. -/
  | training
  /-- (f) any other action provided by the work programmes. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 9: an action proposed for funding. -/
structure Action where
  kind : ActionKind
  /-- Art. 9(1): the action implements an objective of Art. 2. -/
  implementsObjective : Bool
  /-- Art. 9(2), opening words and point (f): the action is provided for by a work programme. -/
  providedByWorkProgramme : Bool
  deriving Repr

/-- Art. 9(1) and (2): only actions implementing an Art. 2 objective are eligible; an action of
    point (f) must moreover be provided for by a work programme. -/
def Action.eligible (a : Action) : Bool :=
  a.implementsObjective && (a.kind != .other || a.providedByWorkProgramme)

/-- Art. 9(1): an action not implementing an Art. 2 objective is never eligible, whatever its
    kind. -/
theorem no_objective_ineligible (a : Action) (h : a.implementsObjective = false) :
    a.eligible = false := by
  simp [Action.eligible, h]

/-! ## Eligible entities (Art. 10) -/

/-- Art. 10(2): kinds of entity. -/
inductive EntityKind where
  /-- Art. 10(2)(a). -/
  | publicAuthority
  /-- Art. 10(2)(b). -/
  | researchInstitute
  /-- Art. 10(2)(b). -/
  | educationalInstitute
  /-- Art. 10(2)(b). -/
  | nonProfit
  /-- Art. 10(2)(c): a legal entity created under Union law. -/
  | unionLawEntity
  /-- Art. 10(2)(c). -/
  | internationalOrganisation
  /-- Any other entity, for example a for-profit company. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 10(2): place of establishment. -/
inductive Place where
  | memberState
  /-- An overseas country or territory linked to a Member State (Decision 2013/755/EU). -/
  | oct
  /-- A third country, with whether the work programme lists it (Art. 10(2)(a)(iii), (b)(iii)). -/
  | thirdCountry (c : CERV.Country) (listedInWorkProgramme : Bool)
  deriving Repr

/-- Art. 10(3): the place is a third country not associated to the Programme under Art. 4. -/
def Place.nonAssociatedThird : Place → Bool
  | .thirdCountry c _ => !associated c
  | _ => false

/-- Art. 10(2)(a) and (b), points (i) to (iii), with Art. 10(3): whether the place qualifies.
    `allowOct` is true for point (a) only. -/
def placeOk (p : Place) (allowOct necessary : Bool) : Bool :=
  match p with
  | .memberState => true
  | .oct => allowOct
  | .thirdCountry c listed => associated c || (listed && necessary)

/-- Art. 10(2)(b): established and operating for at least one year at the reference date. -/
def oneYearOperating (established asOf : Date) : Bool :=
  decide (established.addMonths 12 ≤ asOf)

/-- Art. 10: an applicant entity. -/
structure Entity where
  kind : EntityKind
  place : Place
  /-- Art. 10(2)(a) and (b): it can contribute to an objective of Art. 2. -/
  canContribute : Bool
  /-- Art. 10(2)(b): date of establishment (from which it has operated). -/
  established : Date
  /-- Art. 10(1): it meets the criteria of Art. 197 of the Financial Regulation. -/
  meetsFR197 : Bool
  /-- Art. 10(3): its participation is necessary for the objectives of the action. -/
  necessaryForAction : Bool
  deriving Repr

/-- Art. 10(1) to (3): eligibility of an entity at a reference date. -/
def Entity.eligible (e : Entity) (asOf : Date) : Bool :=
  e.meetsFR197 &&
    match e.kind with
    | .publicAuthority => e.canContribute && placeOk e.place true e.necessaryForAction
    | .researchInstitute | .educationalInstitute | .nonProfit =>
        e.canContribute && oneYearOperating e.established asOf &&
          placeOk e.place false e.necessaryForAction
    | .unionLawEntity | .internationalOrganisation => true
    | .other => false

/-- Art. 10(3), second sentence: an entity in a non-associated third country bears its own
    costs, unless the work programme duly justifies otherwise. -/
def Entity.bearsOwnCosts (e : Entity) (justifiedInWorkProgramme : Bool) : Bool :=
  e.place.nonAssociatedThird && !justifiedInWorkProgramme

/-- Art. 10(2)(c): an international organisation meeting Art. 197 FR is always eligible. -/
theorem io_eligible (e : Entity) (d : Date) (hk : e.kind = .internationalOrganisation)
    (hf : e.meetsFR197 = true) : e.eligible d = true := by
  simp [Entity.eligible, hk, hf]

/-- Art. 10(2): an entity of none of the listed kinds is never eligible. -/
theorem other_ineligible (e : Entity) (d : Date) (hk : e.kind = .other) :
    e.eligible d = false := by
  simp [Entity.eligible, hk]

/-- Art. 10(2)(b)(i): unlike public authorities, research institutes established in an overseas
    country or territory are not eligible (point (b) names only the Member States). -/
theorem oct_research_ineligible (e : Entity) (d : Date) (hk : e.kind = .researchInstitute)
    (hp : e.place = .oct) : e.eligible d = false := by
  simp [Entity.eligible, hk, hp, placeOk]

/-- Art. 10(2)(a)(i): a public authority in an overseas country or territory that can
    contribute is eligible. -/
theorem oct_authority_eligible (e : Entity) (d : Date) (hk : e.kind = .publicAuthority)
    (hp : e.place = .oct) (hc : e.canContribute = true) (hf : e.meetsFR197 = true) :
    e.eligible d = true := by
  simp [Entity.eligible, hk, hp, placeOk, hc, hf]

/-- Art. 10(3): an entity of point (a) or (b) in a non-associated third country whose
    participation is not necessary is not eligible. -/
theorem unnecessary_nonAssociated_ineligible (e : Entity) (d : Date) (c : CERV.Country)
    (l : Bool) (hp : e.place = .thirdCountry c l) (ha : associated c = false)
    (hn : e.necessaryForAction = false)
    (hk : e.kind = .publicAuthority ∨ e.kind = .researchInstitute ∨
      e.kind = .educationalInstitute ∨ e.kind = .nonProfit) :
    e.eligible d = false := by
  rcases hk with hk | hk | hk | hk <;> simp [Entity.eligible, hk, hp, placeOk, ha, hn]

/-- Art. 10(2)(b): the one-year condition is monotone: an entity operating for a year at one
    date still is at any later date. -/
theorem oneYear_mono (est : Date) {a b : Date} (hab : a ≤ b)
    (h : oneYearOperating est a = true) : oneYearOperating est b = true := by
  simp only [oneYearOperating, decide_eq_true_eq] at *
  exact Nat.le_trans h hab

/-! ## Monitoring (Art. 12 and Annex II) -/

/-- Annex II: the key indicators. -/
inductive Indicator where
  /-- 1.1: satisfaction rate of activities organised and (co-)financed. -/
  | satisfaction
  /-- 1.2: percentage of Member States receiving support each year. -/
  | memberStatesSupported
  /-- 2: user satisfaction rate for the use of IMS. -/
  | imsSatisfaction
  /-- 3: mutual assistance information made available and supported activities. -/
  | mutualAssistance
  deriving DecidableEq, Repr

/-- Annex II: the specific objective each indicator measures. -/
def Indicator.objective : Indicator → SpecificObjective
  | .satisfaction | .memberStatesSupported => .a
  | .imsSatisfaction => .b
  | .mutualAssistance => .c

/-- Art. 12(1) and Annex II: every specific objective has at least one indicator. -/
theorem every_objective_measured (o : SpecificObjective) :
    ∃ i : Indicator, i.objective = o := by
  cases o
  · exact ⟨.satisfaction, rfl⟩
  · exact ⟨.imsSatisfaction, rfl⟩
  · exact ⟨.mutualAssistance, rfl⟩

/-- Art. 12(3): the Commission reports on performance annually, within its Annual Report on the
    protection of the Union's financial interests; one report per calendar year of the period. -/
def reportYears : List Nat := [2021, 2022, 2023, 2024, 2025, 2026, 2027]

/-! ## Evaluation (Art. 13) -/

/-- Art. 13(2): the interim evaluation is due no later than four years after the start of
    implementation (1 January 2021 by default, see Assumption 1): 1 January 2025. -/
def interimDeadline (start : Date := periodStart) : Date :=
  Date.ofDays ((Reg1182_71.Period.years 4).lastDay start)

/-- Art. 13(3): the final evaluation is due no later than four years after the end of the period
    of Art. 1: 31 December 2031. -/
def finalDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 4).lastDay periodEnd)

/-- Art. 13(2): an interim evaluation completed on a day is timely. -/
def interimTimely (d : Date) : Bool := decide (d ≤ interimDeadline)

/-- Art. 13(3) with Assumption 2: a final evaluation on a day is timely if it comes after the end
    of the period and no later than the deadline. -/
def finalTimely (d : Date) : Bool := decide (periodEnd < d) && decide (d ≤ finalDeadline)

/-- Art. 13(2) and (3): the interim deadline comes before the end of the period and well before
    the final deadline. -/
theorem deadlines_in_order : interimDeadline < periodEnd ∧ periodEnd < finalDeadline := by
  decide

/-- Art. 13(3): no final evaluation within the programme period is timely. -/
theorem final_not_during_period (d : Date) (h : d ≤ periodEnd) : finalTimely d = false := by
  have : ¬ (periodEnd < d) := fun h' => absurd h (Nat.not_le.mpr h')
  simp [finalTimely, this]

/-! ## Delegated acts (Arts. 12(2) and 14) -/

/-- Art. 14(2): the power to adopt delegated acts under Art. 12(2) runs until
    31 December 2028. -/
def delegationEnd : Date := ⟨2028, 12, 31⟩

/-- Art. 14(2) and (3) with Assumption 7: whether the Commission may adopt a delegated act on a
    day, given the effective date of a revocation, if any. -/
def mayAdoptDelegated (d : Date) (revokedFrom : Option Date := none) : Bool :=
  decide (entryIntoForce ≤ d) && decide (d ≤ delegationEnd) &&
    match revokedFrom with
    | some r => decide (d < r)
    | none => true

/-- Art. 14(3): a revocation takes effect the day following its publication or at a later date
    specified in it. -/
def revocationEffect (publishedOn : Date) (later : Option Date) : Date :=
  let next := publishedOn.addDays 1
  match later with
  | some d => if next ≤ d then d else next
  | none => next

/-- Art. 14(3): a revocation never takes effect on or before its publication. -/
theorem revocation_after_publication (p : Date) (l : Option Date) :
    p < revocationEffect p l := by
  have hn : (p.addDays 1).toDays = p.toDays + 1 := (Date.ofDays_spec _).2
  have hlt : p < p.addDays 1 := by
    show p.toDays < (p.addDays 1).toDays
    omega
  unfold revocationEffect
  cases l with
  | none => exact hlt
  | some d =>
    simp only
    split
    · next h => exact Nat.lt_of_lt_of_le hlt h
    · exact hlt

/-- Art. 14(6): the delegated act enters into force on a day if no objection was expressed and
    either the (possibly extended) objection period has expired or both institutions said they
    would not object. The clause is the same as Art. 18(6) of the CERV Regulation. -/
def delegatedInForce (hol : List Date) (notified : Date) (extended objection bothNoObjection :
    Bool) (d : Date) : Bool :=
  CERV.delegatedInForce hol notified extended objection bothNoObjection d

/-- Art. 14(6): an objection always prevents entry into force. -/
theorem objection_blocks (hol : List Date) (n : Date) (e b : Bool) (d : Date) :
    delegatedInForce hol n e true b d = false :=
  CERV.objection_blocks hol n e b d

/-! ## Visibility (Art. 15) -/

/-- Art. 15(1): recipients must acknowledge the Union origin of the funds, except where this
    risks compromising anti-fraud and customs operational activities. -/
def visibilityRequired (riskToOperations : Bool) : Bool := !riskToOperations

/-! ## Amendment, repeal and transition (Arts. 16 to 18) -/

/-- Art. 16: the paragraphs of Art. 42a of Regulation (EC) No 515/97 that are deleted. -/
def deletedParagraphs42a : List Nat := [1, 2]

/-- Art. 18(1): the legal basis under which an action was initiated. -/
inductive Basis where
  /-- Regulation (EU) No 250/2014 (Hercule III). -/
  | hercule3
  /-- Art. 42a of Regulation (EC) No 515/97 (AFIS financing before 2021). -/
  | art42a515
  /-- This Regulation. -/
  | antiFraud
  deriving DecidableEq, Repr

/-- Art. 18(1): the rules governing an action: the old rules continue to apply to actions
    initiated under them until closure. -/
def governingRules (b : Basis) : Basis := b

/-- Art. 17 and Art. 19: from 1 January 2021 no new action may be initiated under the old rules;
    the Programme takes new actions during its period. -/
def mayInitiate (b : Basis) (d : Date) : Bool :=
  match b with
  | .antiFraud => inPeriod d
  | .hercule3 | .art42a515 => decide (d < periodStart)

/-- Art. 17: on no day may an action be initiated both under the old rules and under the
    Programme. -/
theorem initiate_exclusive (d : Date) (b : Basis) (hb : b ≠ .antiFraud)
    (h : mayInitiate b d = true) : mayInitiate .antiFraud d = false := by
  have hlt : d < periodStart := by
    cases b with
    | antiFraud => exact absurd rfl hb
    | hercule3 | art42a515 => exact of_decide_eq_true h
  have : ¬ (periodStart ≤ d) := fun h' => absurd h' (Nat.not_le.mpr hlt)
  simp [mayInitiate, inPeriod, this]

/-- Art. 18(3) and FR Art. 193(2), second subparagraph, point (a): cost eligibility in time.
    Costs incurred on or after the application are eligible; costs incurred before it are
    eligible only if the financing decision so specifies, and never before 1 January 2021. -/
def costEligibleInTime (incurred application : Date) (specifiedInFinancingDecision : Bool) :
    Bool :=
  decide (application ≤ incurred) ||
    (specifiedInFinancingDecision && decide (periodStart ≤ incurred))

/-- Art. 18(3): no cost incurred before 1 January 2021 and before the application is eligible. -/
theorem no_cost_before_2021 (incurred application : Date) (s : Bool)
    (h1 : incurred < periodStart) (h2 : incurred < application) :
    costEligibleInTime incurred application s = false := by
  have h3 : ¬ (application ≤ incurred) := fun h => absurd h (Nat.not_le.mpr h2)
  have h4 : ¬ (periodStart ≤ incurred) := fun h => absurd h (Nat.not_le.mpr h1)
  simp [costEligibleInTime, h3, h4]

/-- Art. 18(3): without a specification in the financing decision, costs before the application
    are not eligible. -/
theorem unspecified_preapplication_ineligible (incurred application : Date)
    (h : incurred < application) : costEligibleInTime incurred application false = false := by
  have h3 : ¬ (application ≤ incurred) := fun h' => absurd h' (Nat.not_le.mpr h)
  simp [costEligibleInTime, h3]

end EuLaw.Programmes.AntiFraud
