import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Programmes.CERV

/-!
# Single Market Programme: Regulation (EU) 2021/690

Regulation (EU) 2021/690 of the European Parliament and of the Council of 28 April 2021
establishing a programme for the internal market, competitiveness of enterprises, including small
and medium-sized enterprises, the area of plants, animals, food and feed, and European statistics
(Single Market Programme) and repealing Regulations (EU) No 99/2013, (EU) No 1287/2013,
(EU) No 254/2014 and (EU) No 652/2014, OJ L 153, 3.5.2021, p. 1,
ELI <http://data.europa.eu/eli/reg/2021/690/oj>.

Version used: the text `32021R0690` as retrieved from CELLAR (the OJ version). CELLAR records no
amending act and no corrigendum, so the OJ text is the text in force. The Commission may amend
Annex III (Art. 9(6)), Art. 10(1)(e) (Art. 10(2)) and Annex IV (Art. 17(3)) by delegated act;
CELLAR links no such delegated act to the Regulation and none was checked in this run. Whether
later acts reallocate money to or from the Programme without amending its text was not checked.
Pending proposals were not checked against their text; none is modelled. No judgment of the Court
of Justice is linked to the Regulation by CELLAR; none is cited.

## Checked figures and rules

* Art. 1: the Programme runs from 1 January 2021 to 31 December 2027, aligned to the MFF.
* Art. 3(1) and (2): two general objectives and the specific objectives (a)(i), (a)(ii), (b),
  (c)(i), (c)(ii), (d)(i), (d)(ii), (e) and (f); the general objective of each.
* Art. 4(1): envelope EUR 4 208 041 000 in current prices.
* Art. 4(2): indicative amounts EUR 451 569 500 for (a)(i), EUR 105 461 000 for (a)(ii),
  EUR 1 000 000 000 for (b), EUR 220 510 500 for (c), EUR 198 500 000 for (d),
  EUR 1 680 000 000 for (e) and EUR 552 000 000 for (f); they add up exactly (`split_sum`).
* Art. 4(3): technical and administrative support at most 5 % of the envelope (EUR 210 402 050).
* Art. 4(5): the commitment for veterinary and phytosanitary emergency grants comes after the
  assessment of the Member States' payment applications.
* Art. 4(6) and (7): resources transferred from shared management are used for the benefit of the
  Member State concerned; only uncommitted resources may be transferred back, at its request.
* Art. 5: association of EEA-EFTA states, candidate and neighbourhood countries and other third
  countries under a specific agreement with four conditions (same wording as CERV Art. 8, reused);
  the contributions are assigned revenue.
* Art. 6(1) and (2): direct or indirect management; grants, prizes, procurement and financial
  instruments within blending operations.
* Art. 8(1): only actions implementing the Art. 3 objectives are eligible.
* Art. 9(2) to (7): eligible entities by establishment and by specific objective, the exceptional
  participation of non-associated third-country entities in (b) and (d)(i) actions only, their
  funding only where essential and never for profit-making entities, standardisation bodies under
  Arts. 15 and 16 of Regulation 1025/2012 for (c)(i), the European Consumer Centre designated by
  each Member State and EEA state, third countries in (e) actions, statistical entities for (f).
* Art. 10(1): designated beneficiaries awarded grants without a call, by objective, with the
  conditions for BEUC and ANEC (two thirds of the Member States), Finance Watch and Better
  Finance, national reference laboratories and third-country authorities.
* Art. 12: maximum co-financing rates: 100 % for market surveillance authorities and Union testing
  facilities (1); 100 % for financial support to third parties and 90 % for other costs of SME
  financial support actions, 100 % for EEN coordination and networking costs and 60 % for other
  EEN costs, indirect costs at a flat 25 % of direct costs net of exclusions (2); the PIOB cap
  where IFAC funds more than two thirds (3); 95 % for ANEC (4); up to 100 % for (e) actions, and
  for Annex I points 1 and 2: 50 %, 75 % for cross-border activities of two or more Member States
  or for Member States with GNI per inhabitant below 90 % of the Union average, 100 % for serious
  risks in the three listed cases, lower rates by implementing act (5); 95 % for statistical
  collaborative networks (6).
* Art. 13(1): emergency-measure costs eligible from the suspected occurrence, if confirmed; the
  notification precedes the grant application.
* Art. 14(1) and (2): cumulative funding and Seal of Excellence (same wording as CERV Art. 13,
  reused).
* Arts. 16(2) to (4) and 21: implementing acts for the work programmes for (b) (examination),
  (d)(i) (advisory), (e) (examination, Standing Committee on Plants, Animals, Food and Feed); the
  (e) work programme by 30 April of the preceding year if the draft budget is adopted; the
  no-result rule for the written procedure (Art. 21(6), second subparagraph).
* Annex I point 2.1: national programme calendar (31 May, 30 November, 31 January, 31 August);
  Art. 24(5) disapplies it and Art. 16(4) for 2021 and 2022.
* Art. 18(2) to (6): interim evaluation by four years after the start of implementation, final
  evaluation four years after the end of the Art. 1 period at the latest, annual report on IFRS
  Foundation, PIOB and EFRAG, recipients, consultation of the ESS Committee and of the ESAC.
* Art. 20: delegation for seven years from 1 January 2021, tacitly extended for identical periods
  unless opposed three months before the end, report nine months before the end, revocation, and
  the two-month objection period extendable by two months (reused from CERV Art. 18(6)).
* Art. 23: repeal of Regulations 99/2013, 1287/2013, 254/2014 and 652/2014 from 1 January 2021.
* Art. 24(1), (3) to (5): six predecessor acts keep governing actions initiated under them;
  appropriations beyond 2027; retroactive eligibility for operating grants; Art. 24(5).
* Art. 25: entry into force on the day of publication (3 May 2021), application from
  1 January 2021.

## Assumptions

1. Amounts are euro cents and rates basis points; percentages are compared without division.
2. Art. 9(4) and (7) ("the following legal entities shall be eligible") are read as exhaustive
   lists for the (c)(i) and (f) objectives.
3. Art. 9(2)(c) and 9(3) apply together: a legal entity established in a non-associated third
   country is eligible only exceptionally (the Art. 9(2)(c) conditions, taken as one Boolean) and
   only in (b) and (d)(i) actions. The third countries of Art. 9(6) are a separate route.
4. Art. 9(5): the European Consumer Centre designated under Art. 9(5) is the only eligible entity
   for (d)(i) actions related to the European Consumer Centres Network.
5. Art. 12(2): the 25 % flat rate for indirect costs applies to both SME financial support and EEN
   grants under Art. 3(2)(b).
6. Art. 12(5): points (a)(i) and (a)(ii) are alternatives; where both the 75 % and the 100 % case
   apply, the 100 % rate prevails; the lower rate of point (c), set by implementing act, overrides
   (it is taken as the minimum of the two) and concerns only Annex I points 1 and 2. For other
   (e) actions the cap is 100 %.
7. Art. 13(1): "preceded by the notification" is checked by day: notification on or before the
   day of the application.
8. Art. 18(2): the start of implementation is 1 January 2021 (Art. 25), so the interim
   evaluation is due by 1 January 2025 (Reg. 1182/71 Art. 3(2)(c), as in `CERV`).
9. Art. 20(2): the seven-year period from 1 January 2021 ends on 31 December 2027 (calendar years
   aligned with the MFF; a strict Reg. 1182/71 count would end on 1 January 2028); the report is
   due by 31 March 2027 and the opposition by 30 September 2027, and so on for each extension.
10. Art. 24(4), second subparagraph: the period from 1 January 2021 to entry into force includes
    3 May 2021.
11. Annex I point 2.1: the 31 January approval and the 31 August intermediate report fall in the
    implementing year, the 31 May submission and the 30 November communication in the year before.
-/

namespace EuLaw.Programmes.SingleMarket

open EuLaw.Time

/-! ## Period, entry into force and application (Arts. 1 and 25) -/

/-- Art. 1: first day of the Programme period. -/
def periodStart : Date := ⟨2021, 1, 1⟩

/-- Art. 1: last day of the Programme period. -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 25: publication in the Official Journal (OJ L 153, 3.5.2021, p. 1). -/
def publication : Date := ⟨2021, 5, 3⟩

/-- Art. 25, first paragraph: entry into force on the day of publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .dayOfPublication)

/-- Art. 25, second paragraph: application from 1 January 2021. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Art. 1: whether a day falls in the Programme period. -/
def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-- Art. 25: the Regulation enters into force on 3 May 2021. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2021, 5, 3⟩ := by decide

/-- Art. 25: the Regulation applies retroactively, before its entry into force. -/
theorem applies_before_in_force : applicationDate < entryIntoForce := by decide

/-- Arts. 1 and 25: application starts with the Programme period. -/
theorem application_is_period_start : applicationDate = periodStart := rfl

/-! ## Objectives (Art. 3) -/

/-- Art. 3(1): the two general objectives. -/
inductive GeneralObjective where
  /-- Art. 3(1)(a): internal market, consumers, businesses, health and animal welfare. -/
  | internalMarket
  /-- Art. 3(1)(b): European statistics. -/
  | statistics
  deriving DecidableEq, Repr

/-- Art. 3(2): the specific objectives, at the level of detail used by Arts. 4, 9, 10, 12 and
    16. -/
inductive Objective where
  /-- Art. 3(2)(a)(i): obstacles, Union law on goods, services, procurement, company law, etc. -/
  | internalMarket
  /-- Art. 3(2)(a)(ii): market surveillance. -/
  | marketSurveillance
  /-- Art. 3(2)(b): competitiveness and sustainability of SMEs. -/
  | smes
  /-- Art. 3(2)(c)(i): European standardisation. -/
  | europeanStandards
  /-- Art. 3(2)(c)(ii): international financial and non-financial reporting and auditing
      standards. -/
  | reportingStandards
  /-- Art. 3(2)(d)(i): consumers. -/
  | consumers
  /-- Art. 3(2)(d)(ii): consumers and other financial services end-users. -/
  | financialEndUsers
  /-- Art. 3(2)(e): human, animal and plant health in the plant, animal, food and feed areas. -/
  | foodChain
  /-- Art. 3(2)(f): European statistics. -/
  | statistics
  deriving DecidableEq, Repr

/-- Art. 3(2): the nine specific objectives. -/
def objectives : List Objective :=
  [.internalMarket, .marketSurveillance, .smes, .europeanStandards, .reportingStandards,
   .consumers, .financialEndUsers, .foodChain, .statistics]

/-- Art. 3: the general objective that each specific objective serves; only (f) serves the
    statistics objective of Art. 3(1)(b). -/
def Objective.general : Objective → GeneralObjective
  | .statistics => .statistics
  | _ => .internalMarket

/-- Art. 3(2): the list of specific objectives is complete. -/
theorem objectives_complete (o : Objective) : o ∈ objectives := by
  cases o <;> decide

/-- Art. 3: only specific objective (f) serves the general objective of Art. 3(1)(b). -/
theorem general_statistics_iff (o : Objective) : o.general = .statistics ↔ o = .statistics := by
  cases o <;> decide

/-! ## Budget (Art. 4) -/

/-- Art. 4(2): the seven budget lines, points (a) to (g). -/
inductive BudgetLine where
  /-- Art. 4(2)(a): objective Art. 3(2)(a)(i). -/
  | internalMarket
  /-- Art. 4(2)(b): objective Art. 3(2)(a)(ii). -/
  | marketSurveillance
  /-- Art. 4(2)(c): objective Art. 3(2)(b). -/
  | smes
  /-- Art. 4(2)(d): objective Art. 3(2)(c), both points. -/
  | standards
  /-- Art. 4(2)(e): objective Art. 3(2)(d), both points. -/
  | consumers
  /-- Art. 4(2)(f): objective Art. 3(2)(e). -/
  | foodChain
  /-- Art. 4(2)(g): objective Art. 3(2)(f). -/
  | statistics
  deriving DecidableEq, Repr

/-- Art. 4(2): the budget line of each specific objective. -/
def Objective.budgetLine : Objective → BudgetLine
  | .internalMarket => .internalMarket
  | .marketSurveillance => .marketSurveillance
  | .smes => .smes
  | .europeanStandards | .reportingStandards => .standards
  | .consumers | .financialEndUsers => .consumers
  | .foodChain => .foodChain
  | .statistics => .statistics

/-- Art. 4(2): the seven lines in the order of the Article. -/
def budgetLines : List BudgetLine :=
  [.internalMarket, .marketSurveillance, .smes, .standards, .consumers, .foodChain, .statistics]

/-- Art. 4(1): financial envelope EUR 4 208 041 000 in current prices, in cents. -/
def envelope : Nat := 420804100000

/-- Art. 4(2): indicative amounts per line, in cents. -/
def allocation : BudgetLine → Nat
  | .internalMarket => 45156950000
  | .marketSurveillance => 10546100000
  | .smes => 100000000000
  | .standards => 22051050000
  | .consumers => 19850000000
  | .foodChain => 168000000000
  | .statistics => 55200000000

/-- Art. 4(2): the indicative amounts add up exactly to the envelope of Art. 4(1). -/
theorem split_sum : (budgetLines.map allocation).sum = envelope := by decide

/-- Art. 4(2): every specific objective has a budget line. -/
theorem budgetLine_mem (o : Objective) : o.budgetLine ∈ budgetLines := by
  cases o <;> decide

/-- Art. 4(2)(f): the food chain line is the largest. -/
theorem foodChain_largest (l : BudgetLine) : allocation l ≤ allocation .foodChain := by
  cases l <;> decide

/-- Art. 4(2)(a) and (b): the two internal market lines together are EUR 557 030 500. -/
theorem internalMarket_total :
    allocation .internalMarket + allocation .marketSurveillance = 55703050000 := by decide

/-- Art. 4(3): the cap on technical and administrative support, EUR 210 402 050 in cents. -/
def adminCap : Nat := 21040205000

/-- Art. 4(3): the cap is exactly 5 % of the envelope. -/
theorem adminCap_exact : 100 * adminCap = 5 * envelope := by decide

/-- Art. 4(3): total costs of administrative and technical support within 5 % of the envelope. -/
def adminSupportOk (cost : Nat) : Bool := decide (100 * cost ≤ 5 * envelope)

/-- Art. 4(3): the 5 % test is the same as staying within `adminCap`. -/
theorem adminSupportOk_iff (cost : Nat) : adminSupportOk cost = true ↔ cost ≤ adminCap := by
  unfold adminSupportOk
  rw [decide_eq_true_iff]
  unfold adminCap envelope
  omega

/-- Art. 4(5): the budgetary commitment for a veterinary or phytosanitary emergency grant may be
    made only after the Member States' payment applications have been assessed (derogation from
    Art. 111(2) of the Financial Regulation). -/
def mayCommitEmergencyGrant (applicationsAssessed : Bool) : Bool := applicationsAssessed

/-- Art. 4(6), third sentence: resources transferred from shared management are used for the
    benefit of the Member State that transferred them (same rule as CERV Art. 7(9)). -/
def transferUseOk (fromState beneficiaryState : String) : Bool :=
  CERV.transferUseOk fromState beneficiaryState

/-- Art. 4(7): an amount may be transferred back, at the Member State's request, only out of the
    resources for which the Commission has entered into no legal commitment. -/
def mayTransferBack (requested : Bool) (transferred committed amount : Nat) : Bool :=
  requested && decide (amount + committed ≤ transferred)

/-- Art. 4(7): committed resources never go back. -/
theorem transferBack_le_uncommitted (r : Bool) (t c a : Nat)
    (h : mayTransferBack r t c a = true) : a ≤ t - c := by
  simp only [mayTransferBack, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-! ## Third countries (Art. 5) -/

/-- Art. 5, first paragraph, points (a) to (d): whether a third country is associated. The wording
    is the same as Art. 8 of the CERV Regulation 2021/692, whose model is reused. -/
def associated (c : CERV.Country) : Bool := CERV.associated c

/-- Art. 5(d)(iii): an agreement giving the third country decision-making power never associates
    it. -/
theorem decisionPower_excludes (c : CERV.Country) (a : CERV.Agreement) (hk : c.kind = .other)
    (ha : c.agreement = some a) (hd : a.noDecisionPower = false) : associated c = false :=
  CERV.decisionPower_excludes c a hk ha hd

/-- Art. 5, second paragraph: the contributions of point (d)(ii) are assigned revenue under
    Art. 21(5) of the Financial Regulation. -/
def contributionIsAssignedRevenue (c : CERV.Country) : Bool := c.kind == .other

/-! ## Implementation and forms of funding (Arts. 6 and 8(1)) -/

/-- Art. 6(1): management modes. -/
inductive Management where
  /-- Direct management. -/
  | direct
  /-- Indirect management with bodies of Art. 62(1)(c) of the Financial Regulation. -/
  | indirectArt62c
  /-- Any other mode, such as shared management. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(1): the Programme is implemented only under direct management or indirect management
    with bodies of Art. 62(1)(c) of the Financial Regulation. -/
def managementOk (m : Management) : Bool := m != .other

/-- Art. 6(2): forms of funding. -/
inductive FundingForm where
  | grant
  | prize
  | procurement
  /-- Only within blending operations (Arts. 6(2) and 15). -/
  | financialInstrument
  /-- Any other form laid down in the Financial Regulation. -/
  | otherFinancialRegulationForm
  deriving DecidableEq, Repr

/-- Art. 6(2): financial instruments only within blending operations; the other forms of the
    Financial Regulation are open. -/
def fundingFormOk (f : FundingForm) (withinBlending : Bool) : Bool :=
  match f with
  | .financialInstrument => withinBlending
  | _ => true

/-- An action proposed for funding (Arts. 8, 9 and 12). -/
structure Action where
  /-- The specific objective it implements. -/
  objective : Objective
  /-- Art. 8(1): the action implements that objective. -/
  implementsObjective : Bool
  /-- Arts. 9(7)(b) and 12(6): the action supports collaborative networks (Art. 15 of
      Regulation 223/2009). -/
  collaborativeNetwork : Bool := false
  /-- Art. 9(5): the action is related to the European Consumer Centres Network. -/
  eccNetwork : Bool := false
  deriving Repr

/-! ## Eligible entities (Art. 9) -/

/-- Art. 9(2): where, or how, a legal entity is established. -/
inductive Establishment where
  /-- Art. 9(2)(a)(i): a Member State. -/
  | memberState
  /-- Art. 9(2)(a)(i): an overseas country or territory linked to a Member State. -/
  | oct
  /-- Art. 9(2)(a)(ii): a third country associated under Art. 5. -/
  | associatedThirdCountry
  /-- Art. 9(2)(b): created under Union law, or an international organisation. -/
  | unionLawOrIntlOrg
  /-- Art. 9(2)(c): a third country not associated to the Programme. -/
  | nonAssociatedThirdCountry
  deriving DecidableEq, Repr

/-- Art. 9(4), (5) and (7): the kinds of entity named by the objective-specific rules. -/
inductive EntityKind where
  /-- Art. 9(4): an entity referred to in Art. 15 or 16 of Regulation 1025/2012. -/
  | standardisationBody
  /-- Art. 9(7)(a): a national statistical institute or other national authority (Art. 5(2) of
      Regulation 223/2009). -/
  | statisticalAuthority
  /-- Art. 9(7)(b): another body operating in the field of statistics. -/
  | otherStatisticsBody
  /-- Art. 9(7)(c): an independent non-profit entity promoting the Code of Practice or new
      production methods. -/
  | codeOfPracticeNonProfit
  /-- Art. 9(5): the entity designated for the European Consumer Centres Network. -/
  | designatedEcc
  /-- Any other legal entity. -/
  | other
  deriving DecidableEq, Repr

/-- A legal entity applying under the Programme (Art. 9). -/
structure Entity where
  establishment : Establishment
  kind : EntityKind
  profitMaking : Bool
  deriving Repr

/-- Art. 9(2) and (3): the establishment rule. Entities established in a non-associated third
    country are eligible only exceptionally (Art. 9(2)(c)) and only in (b) and (d)(i) actions
    (Art. 9(3), Assumption 3). -/
def establishmentOk (e : Establishment) (o : Objective) (exceptional : Bool) : Bool :=
  match e with
  | .nonAssociatedThirdCountry => exceptional && (o == .smes || o == .consumers)
  | _ => true

/-- Art. 9(4), (5) and (7): the objective-specific rule on the kind of entity (Assumptions 2
    and 4). -/
def kindOk (k : EntityKind) (a : Action) : Bool :=
  match a.objective with
  | .europeanStandards => k == .standardisationBody
  | .statistics =>
    k == .statisticalAuthority || k == .codeOfPracticeNonProfit ||
      (a.collaborativeNetwork && k == .otherStatisticsBody)
  | .consumers => if a.eccNetwork then k == .designatedEcc else true
  | _ => true

/-- Arts. 8(1) and 9: whether an entity is eligible for an action. `exceptional` stands for the
    conditions of Art. 9(2)(c) (the participation falls within the objectives and the activities
    outside the Union contribute to the effectiveness of interventions in the Union). -/
def eligible (en : Entity) (a : Action) (exceptional : Bool) : Bool :=
  a.implementsObjective && establishmentOk en.establishment a.objective exceptional &&
    kindOk en.kind a

/-- Art. 9(3): a non-associated third-country entity is never eligible for an action other than
    a (b) or (d)(i) action. -/
theorem nonAssociated_only_smes_consumers (en : Entity) (a : Action) (x : Bool)
    (he : en.establishment = .nonAssociatedThirdCountry) (h : eligible en a x = true) :
    a.objective = .smes ∨ a.objective = .consumers := by
  simp only [eligible, establishmentOk, he, Bool.and_eq_true, Bool.or_eq_true,
    beq_iff_eq] at h
  exact h.1.2.2

/-- Art. 9(4): only standardisation bodies of Arts. 15 and 16 of Regulation 1025/2012 are
    eligible for (c)(i) actions. -/
theorem europeanStandards_only_bodies (en : Entity) (a : Action) (x : Bool)
    (ho : a.objective = .europeanStandards) (h : eligible en a x = true) :
    en.kind = .standardisationBody := by
  simp only [eligible, kindOk, ho, Bool.and_eq_true, beq_iff_eq] at h
  exact h.2

/-- Art. 9(7)(b): another statistics body is eligible for (f) actions only if they support
    collaborative networks. -/
theorem otherStatisticsBody_needs_network (en : Entity) (a : Action) (x : Bool)
    (ho : a.objective = .statistics) (hk : en.kind = .otherStatisticsBody)
    (h : eligible en a x = true) : a.collaborativeNetwork = true := by
  simp only [eligible, kindOk, ho, hk] at h
  cases hc : a.collaborativeNetwork
  · simp [hc] at h
  · rfl

/-- Art. 9(3), second subparagraph: whether an eligible entity may receive a Union financial
    contribution. A non-associated third-country entity only where its participation is
    essential, and never if it is profit-making. -/
def mayReceiveContribution (en : Entity) (essential : Bool) : Bool :=
  match en.establishment with
  | .nonAssociatedThirdCountry => essential && !en.profitMaking
  | _ => true

/-- Art. 9(3), second subparagraph, last sentence: a profit-making non-associated third-country
    entity never receives a contribution. -/
theorem profitMaking_no_contribution (en : Entity) (ess : Bool)
    (he : en.establishment = .nonAssociatedThirdCountry) (hp : en.profitMaking = true) :
    mayReceiveContribution en ess = false := by
  simp [mayReceiveContribution, he, hp]

/-- Art. 9(5): designation of the European Consumer Centre entity by a Member State or an EEA
    third country, by a transparent procedure, from non-profit or public bodies. -/
def eccDesignationOk (country : CERV.CountryKind) (transparentProcedure nonProfit publicBody :
    Bool) : Bool :=
  (country == .memberState || country == .eeaEfta) && transparentProcedure &&
    (nonProfit || publicBody)

/-- Art. 9(5): a candidate country does not designate a European Consumer Centre entity. -/
theorem ecc_not_candidate (t n p : Bool) : eccDesignationOk .candidate t n p = false := by
  simp [eccDesignationOk]

/-- Art. 9(6), first subparagraph: third countries are eligible for (e) actions that are
    (a) protection measures against a direct threat to the Union's health status from an animal
    disease or zoonosis of Annex III or a plant pest listed in the work programme, or
    (b) protection measures or other activities in support of the Union's plant health status. -/
def thirdCountryFoodChainEligible (directThreatListed plantHealthSupport : Bool) : Bool :=
  directThreatListed || plantHealthSupport

/-- Art. 9(6), third subparagraph: in principle, a non-associated third country finances its own
    participation, except for diseases and pests with a substantial impact on the Union. -/
def financesOwnParticipation (associatedCountry substantialImpact : Bool) : Bool :=
  !associatedCountry && !substantialImpact

/-! ## Designated beneficiaries (Art. 10) -/

/-- Art. 10(1): the entities that may be awarded a grant without a call for proposals. -/
inductive Designated where
  /-- Point (a): the body recognised under Art. 14 of Regulation 765/2008 (accreditation). -/
  | accreditationBody
  /-- Point (b): Member State market surveillance authorities. -/
  | marketSurveillanceAuthority
  /-- Point (c): entities of Arts. 15 and 16 of Regulation 1025/2012. -/
  | standardisationBody
  /-- Point (d): EFRAG. -/
  | efrag
  /-- Point (d): the IFRS Foundation. -/
  | ifrsFoundation
  /-- Point (d): the Public Interest Oversight Board. -/
  | piob
  /-- Point (e): BEUC. -/
  | beuc
  /-- Point (e): ANEC. -/
  | anec
  /-- Point (f): Finance Watch. -/
  | financeWatch
  /-- Point (f): Better Finance. -/
  | betterFinance
  /-- Point (g)(i): competent authorities, Union reference laboratories and centres,
      international organisations. -/
  | foodChainAuthority
  /-- Point (g)(i): national plant or animal health reference laboratories. -/
  | nationalReferenceLab
  /-- Point (g)(ii): competent authorities of third countries. -/
  | thirdCountryAuthority
  /-- Point (h): national statistical institutes and other national authorities. -/
  | statisticalAuthority
  deriving DecidableEq, Repr

/-- Art. 10(1): the specific objective for which each designated beneficiary may receive a
    grant without a call. -/
def Designated.objective : Designated → Objective
  | .accreditationBody => .internalMarket
  | .marketSurveillanceAuthority => .marketSurveillance
  | .standardisationBody => .europeanStandards
  | .efrag | .ifrsFoundation | .piob => .reportingStandards
  | .beuc | .anec => .consumers
  | .financeWatch | .betterFinance => .financialEndUsers
  | .foodChainAuthority | .nationalReferenceLab | .thirdCountryAuthority => .foodChain
  | .statisticalAuthority => .statistics

/-- Art. 10(1): the facts on which the conditions for some designated beneficiaries depend. -/
structure DesignationFacts where
  /-- Points (e) and (f)(ii): no conflict of interests. -/
  noConflict : Bool := true
  /-- Point (e): number of Member States in which the members represent Union consumers. -/
  memberStatesRepresented : Nat := 0
  /-- Point (f)(i): non-governmental, non-profit and independent (assessed annually). -/
  independentNonProfit : Bool := false
  /-- Point (f)(ii): represents the interests of consumers and other financial end-users. -/
  representsEndUsers : Bool := false
  /-- Point (g)(i): actions for national reference laboratories show Union added value. -/
  unionAddedValue : Bool := false
  /-- Point (g)(i): sufficient funding is available under the Programme. -/
  fundingAvailable : Bool := false
  /-- Point (g)(ii): the action is one described in Art. 9(6)(a) or (b). -/
  art9_6Action : Bool := false
  deriving Repr

/-- Art. 10(1)(e): number of Member States. -/
def memberStates : Nat := 27

/-- Art. 10(1)(e): representation in at least two thirds of the Member States. -/
def twoThirdsOfMemberStates (n : Nat) : Bool := decide (3 * n ≥ 2 * memberStates)

/-- Art. 10(1)(e): with 27 Member States, two thirds means at least 18. -/
theorem twoThirds_iff (n : Nat) : twoThirdsOfMemberStates n = true ↔ 18 ≤ n := by
  unfold twoThirdsOfMemberStates
  rw [decide_eq_true_iff]
  unfold memberStates
  omega

/-- Art. 10(1): whether a designated beneficiary may be awarded a grant without a call for an
    action implementing objective `o`. -/
def withoutCall (d : Designated) (o : Objective) (f : DesignationFacts) : Bool :=
  d.objective == o &&
    match d with
    | .beuc | .anec => f.noConflict && twoThirdsOfMemberStates f.memberStatesRepresented
    | .financeWatch | .betterFinance =>
      f.independentNonProfit && f.noConflict && f.representsEndUsers
    | .nationalReferenceLab => f.unionAddedValue && f.fundingAvailable
    | .thirdCountryAuthority => f.art9_6Action
    | _ => true

/-- Art. 10(1): a designated beneficiary never gets a grant without a call outside its own
    objective. -/
theorem withoutCall_objective (d : Designated) (o : Objective) (f : DesignationFacts)
    (h : withoutCall d o f = true) : d.objective = o := by
  simp only [withoutCall, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1

/-- Art. 10(1)(e): BEUC or ANEC representing consumers in 17 Member States only is not
    designated. -/
theorem beuc_needs_eighteen (f : DesignationFacts) (h : f.memberStatesRepresented ≤ 17) :
    withoutCall .beuc .consumers f = false := by
  have : twoThirdsOfMemberStates f.memberStatesRepresented = false := by
    cases hc : twoThirdsOfMemberStates f.memberStatesRepresented with
    | false => rfl
    | true => have := (twoThirds_iff _).1 hc; omega
  simp [withoutCall, Designated.objective, this]

/-! ## Co-financing (Art. 12) -/

/-- Art. 12: 100 % in basis points. -/
def full : Nat := 10000

/-- Art. 12(1): up to 100 % for market surveillance authorities of the Member States and
    associated third countries and for Union testing facilities (Art. 21 of Regulation
    2019/1020); otherwise no derogation from Art. 190 of the Financial Regulation is given
    (`none`). -/
def marketSurveillanceRate (authorityOrTestingFacility : Bool) : Option Nat :=
  if authorityOrTestingFacility then some full else none

/-- Art. 12(2): cost categories of grants under Art. 3(2)(b). -/
inductive SmeCost where
  /-- First sentence: financial support to third parties in financial support actions. -/
  | financialSupportToThirdParties
  /-- First sentence: other cost categories of financial support actions. -/
  | otherFinancialSupport
  /-- Second sentence: additional coordination and networking costs of EEN actions. -/
  | eenCoordination
  /-- Second sentence: other cost categories of EEN actions. -/
  | eenOther
  deriving DecidableEq, Repr

/-- Art. 12(2): maximum rate per cost category, in basis points. -/
def smeRate : SmeCost → Nat
  | .financialSupportToThirdParties => 10000
  | .otherFinancialSupport => 9000
  | .eenCoordination => 10000
  | .eenOther => 6000

/-- Art. 12(2), third sentence: indirect costs at a flat rate of 25 % of the direct eligible
    costs net of subcontracting, financial support to third parties and unit costs or lump sums
    including indirect costs (rounded down; Assumption 5). -/
def indirectFlatRate (directCosts excluded : Nat) : Nat := (directCosts - excluded) * 25 / 100

/-- Art. 12(2): the flat rate never exceeds a quarter of the direct costs. -/
theorem indirect_le_quarter (d x : Nat) : 4 * indirectFlatRate d x ≤ d := by
  simp only [indirectFlatRate]
  omega

/-- Art. 12(2): the EEN rate for other costs is lower than the rate for other costs of financial
    support actions. -/
theorem een_other_lower : smeRate .eenOther < smeRate .otherFinancialSupport := by decide

/-- Art. 12: the maximum grant for eligible costs `c` at rate `bp`, rounded down. -/
def maxGrant (c bp : Nat) : Nat := c * bp / 10000

/-- Art. 12: no rate of at most 100 % gives more than the eligible costs. -/
theorem maxGrant_le (c bp : Nat) (h : bp ≤ full) : maxGrant c bp ≤ c := by
  simp only [maxGrant, full] at *
  have : c * bp ≤ c * 10000 := Nat.mul_le_mul_left c h
  have h2 : c * bp / 10000 ≤ c * 10000 / 10000 := Nat.div_le_div_right this
  rw [Nat.mul_div_cancel c (by decide)] at h2
  exact h2

/-- Art. 12(3): IFAC funds more than two thirds of the PIOB's total annual funding. -/
def ifacAboveTwoThirds (ifac total : Nat) : Bool := decide (3 * ifac > 2 * total)

/-- Art. 12(3): the annual contribution to the PIOB, limited to the work-programme maximum in a
    year where IFAC funds more than two thirds. -/
def piobContribution (requested wpMaximum ifac total : Nat) : Nat :=
  if ifacAboveTwoThirds ifac total then min requested wpMaximum else requested

/-- Art. 12(3): in such a year the contribution stays within the work-programme maximum. -/
theorem piob_capped (r m i t : Nat) (h : ifacAboveTwoThirds i t = true) :
    piobContribution r m i t ≤ m := by
  simp only [piobContribution, h, ite_true]
  exact Nat.min_le_right r m

/-- Art. 12(3): exactly two thirds does not trigger the cap. -/
theorem piob_two_thirds_exact : ifacAboveTwoThirds 2 3 = false := by decide

/-- Art. 12(4): up to 95 % for ANEC. -/
def anecRate : Nat := 9500

/-- Art. 12(6): up to 95 % for (f) actions supporting collaborative networks. -/
def statisticsNetworkRate : Nat := 9500

/-- Art. 12(5): a veterinary or phytosanitary action under Art. 3(2)(e). -/
structure FoodChainAction where
  /-- Second subparagraph: the action is in Annex I, point 1 (emergency measures) or point 2
      (national programmes). -/
  annexIPoint1or2 : Bool
  /-- Point (a)(i): number of Member States implementing a cross-border activity together (0 if
      the activity is not cross-border). -/
  crossBorderStates : Nat := 0
  /-- Point (a)(ii): GNI per inhabitant of the Member State (latest Eurostat data). -/
  gniPerInhabitant : Nat := 0
  /-- Point (a)(ii): the Union average GNI per inhabitant. -/
  unionAverageGni : Nat := 0
  /-- Point (b): prevention and control of serious human, plant and animal health risks. -/
  seriousRisk : Bool := false
  /-- Point (b)(i): designed to avoid human casualties or major economic disruptions. -/
  avoidsCasualtiesOrDisruption : Bool := false
  /-- Point (b)(ii): specific task indispensable for the Union laid down in the work programme. -/
  indispensableTask : Bool := false
  /-- Point (b)(iii): implemented in third countries. -/
  inThirdCountry : Bool := false
  /-- Point (c): lower rate set by implementing act, if any. -/
  reducedRate : Option Nat := none
  deriving Repr

/-- Art. 12(5)(a)(ii): GNI per inhabitant below 90 % of the Union average. -/
def lowGni (a : FoodChainAction) : Bool := decide (100 * a.gniPerInhabitant < 90 * a.unionAverageGni)

/-- Art. 12(5)(b): the 100 % case for Annex I points 1 and 2. -/
def fullRateCase (a : FoodChainAction) : Bool :=
  a.seriousRisk && (a.avoidsCasualtiesOrDisruption || a.indispensableTask || a.inThirdCountry)

/-- Art. 12(5)(a): the 75 % case. -/
def raisedRateCase (a : FoodChainAction) : Bool := decide (2 ≤ a.crossBorderStates) || lowGni a

/-- Art. 12(5), second subparagraph, points (a) and (b): the rate for Annex I points 1 and 2
    before any reduction under point (c); for other (e) actions, the cap of the first
    subparagraph (Assumption 6). -/
def foodChainBaseRate (a : FoodChainAction) : Nat :=
  if !a.annexIPoint1or2 then full
  else if fullRateCase a then full
  else if raisedRateCase a then 7500
  else 5000

/-- Art. 12(5): the applicable rate, with the lower rate of point (c) for Annex I points 1 and 2
    (Assumption 6). -/
def foodChainRate (a : FoodChainAction) : Nat :=
  match a.annexIPoint1or2, a.reducedRate with
  | true, some r => min r (foodChainBaseRate a)
  | _, _ => foodChainBaseRate a

/-- Art. 12(5): the rate never exceeds 100 %. -/
theorem foodChainRate_le_full (a : FoodChainAction) : foodChainRate a ≤ full := by
  have hb : foodChainBaseRate a ≤ full := by
    simp only [foodChainBaseRate, full]
    split <;> (try split) <;> (try split) <;> omega
  unfold foodChainRate
  split
  · exact Nat.le_trans (Nat.min_le_right _ _) hb
  · exact hb

/-- Art. 12(5): without a reduction, Annex I points 1 and 2 are co-financed at 50 %, 75 % or
    100 %, and at least 50 %. -/
theorem foodChainRate_values (a : FoodChainAction) (h : a.reducedRate = none) :
    foodChainRate a = 5000 ∨ foodChainRate a = 7500 ∨ foodChainRate a = 10000 := by
  unfold foodChainRate foodChainBaseRate
  rw [h]
  simp only [full]
  split <;> (try split) <;> (try split) <;> (try split) <;> simp_all

/-- Art. 12(5)(a)(ii): absent a reduction, a Member State with low GNI gets at least 75 %. -/
theorem lowGni_at_least_75 (a : FoodChainAction) (h : a.reducedRate = none)
    (hg : lowGni a = true) : 7500 ≤ foodChainRate a := by
  unfold foodChainRate foodChainBaseRate raisedRateCase
  rw [h, hg]
  simp only [full, Bool.or_true]
  split <;> (try split) <;> (try split) <;> simp_all

/-- Art. 12(5)(c): a reduction never raises the rate. -/
theorem reduction_never_raises (a : FoodChainAction) : foodChainRate a ≤ foodChainBaseRate a := by
  unfold foodChainRate
  split
  · exact Nat.min_le_right _ _
  · exact Nat.le_refl _

/-! ## Emergency-measure costs (Art. 13) -/

/-- Art. 13(1)(b): a cost of an emergency measure of Annex I, points 1.4.1 and 1.4.2, is
    eligible from the date of the suspected occurrence of the disease or presence of the pest,
    provided it is subsequently confirmed (even before the application, Art. 13(1)(a)). -/
def emergencyCostEligible (incurred suspected : Date) (confirmed : Bool) : Bool :=
  confirmed && decide (suspected ≤ incurred)

/-- Art. 13(1), second subparagraph: the notification under Regulation 2016/429 or 2016/2031
    precedes the grant application (Assumption 7). -/
def emergencyApplicationOk (notified application : Date) : Bool := decide (notified ≤ application)

/-- Art. 13(1): an unconfirmed suspicion makes no cost eligible. -/
theorem unconfirmed_not_eligible (i s : Date) : emergencyCostEligible i s false = false := rfl

/-- Art. 13(2): costs of national programmes (Annex I, points 2.2.1 and 2.2.2) may qualify if
    they meet the criteria of Art. 186 of the Financial Regulation. -/
def programmeCostEligible (meetsArt186 : Bool) : Bool := meetsArt186

/-! ## Cumulative funding (Art. 14) -/

/-- Art. 14(1): cumulative funding from several Union programmes; same wording as CERV
    Art. 13(1), whose model is reused. -/
def cumulativeOk (eligibleCosts : Nat) (cs : List CERV.Contribution) : Bool :=
  CERV.cumulativeOk eligibleCosts cs

/-- Art. 14(2)(a) to (c): Seal of Excellence; same wording as CERV Art. 13(2). -/
def sealOfExcellence (p : CERV.Proposal) : Bool := CERV.sealOfExcellence p

/-! ## Work programmes and committees (Arts. 16 and 21, Annex I point 2.1) -/

/-- Art. 21(4) to (6): the comitology procedure for the work programmes. -/
inductive Procedure where
  /-- Art. 21(4): advisory procedure, Art. 4 of Regulation 182/2011. -/
  | advisory
  /-- Art. 21(5): examination procedure, Art. 5 of Regulation 182/2011. -/
  | examination
  /-- Art. 21(3) and (6): examination procedure in the Standing Committee on Plants, Animals,
      Food and Feed. -/
  | examinationPaff
  deriving DecidableEq, Repr

/-- Art. 16(2) to (4): work programmes adopted by implementing act, and the procedure; `none`
    for the other objectives (no comitology). -/
def wpProcedure : Objective → Option Procedure
  | .smes => some .examination
  | .consumers => some .advisory
  | .foodChain => some .examinationPaff
  | _ => none

/-- Art. 21(3) and (6): the lower co-financing rates of Art. 12(5)(c) are adopted by the
    examination procedure in the Standing Committee on Plants, Animals, Food and Feed. -/
def reducedRateProcedure : Procedure := .examinationPaff

/-- Art. 21(6), second subparagraph: a written procedure ends without result when the chair so
    decides or a simple majority of the committee members so requests. -/
def writtenProcedureWithoutResult (chairDecides : Bool) (requesting members : Nat) : Bool :=
  chairDecides || decide (2 * requesting > members)

/-- Art. 16(4): the deadline for the (e) work programme for execution year `y`: 30 April of the
    preceding year; none for 2021 and 2022 (Art. 24(5)). -/
def foodChainWpDeadline (y : Nat) : Option Date :=
  if y ≤ 2022 then none else some ⟨y - 1, 4, 30⟩

/-- Art. 16(4): the (e) work programme is timely if adopted by the deadline; the deadline binds
    only if the draft budget is adopted. -/
def foodChainWpTimely (y : Nat) (adopted : Date) (draftBudgetAdopted : Bool) : Bool :=
  match foodChainWpDeadline y with
  | none => true
  | some dl => !draftBudgetAdopted || decide (adopted ≤ dl)

/-- Annex I point 2.1: the national programme calendar for implementation year `y`. -/
structure ProgrammeCalendar where
  /-- Submission of national programmes, 31 May of the preceding year. -/
  submission : Date
  /-- Commission communication of approved programmes and amounts, 30 November. -/
  communication : Date
  /-- Approval by grant agreement, 31 January. -/
  approval : Date
  /-- Intermediate financial reports, 31 August of the implementing year. -/
  interimReport : Date
  deriving Repr, DecidableEq

/-- Annex I point 2.1 with Art. 24(5): the calendar for year `y`, none for 2021 and 2022
    (Assumption 11). -/
def programmeCalendar (y : Nat) : Option ProgrammeCalendar :=
  if y ≤ 2022 then none
  else some ⟨⟨y - 1, 5, 31⟩, ⟨y - 1, 11, 30⟩, ⟨y, 1, 31⟩, ⟨y, 8, 31⟩⟩

/-- Annex I point 2.1: in every year the four dates come in order (compared by calendar key). -/
theorem programmeCalendar_ordered (y : Nat) (c : ProgrammeCalendar)
    (h : programmeCalendar y = some c) :
    c.submission.key < c.communication.key ∧ c.communication.key < c.approval.key ∧
      c.approval.key < c.interimReport.key := by
  unfold programmeCalendar at h
  split at h
  · cases h
  · cases h
    simp only [Date.key]
    omega

/-- Art. 24(5): no calendar and no work-programme deadline for 2021 and 2022. -/
theorem no_deadlines_2021_2022 (y : Nat) (h : y ≤ 2022) :
    programmeCalendar y = none ∧ foodChainWpDeadline y = none := by
  simp [programmeCalendar, foodChainWpDeadline, h]

/-! ## Evaluation (Art. 18) -/

/-- Art. 18(2): start of implementation (Assumption 8). -/
def implementationStart : Date := periodStart

/-- Art. 18(2): the interim evaluation is due by four years after the start of implementation. -/
def interimDeadline : Date :=
  Date.ofDays ((Reg1182_71.Period.years 4).lastDay implementationStart)

/-- Art. 18(4): the final evaluation report is due four years after the end of the Art. 1
    period at the latest. -/
def finalDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 4).lastDay periodEnd)

/-- Art. 18: the reports. -/
inductive Report where
  /-- Art. 18(2): interim evaluation report. -/
  | interim
  /-- Art. 18(4): final evaluation report. -/
  | final
  /-- Art. 18(3): annual report on the IFRS Foundation, the PIOB and EFRAG. -/
  | ifrsAnnual
  deriving DecidableEq, Repr

/-- Art. 18: the addressees of the reports. -/
inductive Addressee where
  | parliament
  | council
  | eesc
  | committeeOfRegions
  deriving DecidableEq, Repr

/-- Art. 18(3) and (5): the addressees of each report. -/
def addressees : Report → List Addressee
  | .ifrsAnnual => [.parliament, .council]
  | _ => [.parliament, .council, .eesc, .committeeOfRegions]

/-- Art. 18(6), first subparagraph: the European Statistical System Committee is consulted on
    the parts of the interim and final reports pertaining to (f) actions. -/
def essCommitteeConsulted (r : Report) (statisticsPart : Bool) : Bool :=
  statisticsPart && r != .ifrsAnnual

/-- Art. 18(6), second subparagraph: the European Statistical Advisory Committee is consulted on
    the statistics part of the final report only. -/
def esacConsulted (r : Report) (statisticsPart : Bool) : Bool := statisticsPart && r == .final

/-- Art. 18(6): the ESAC is never consulted on the interim report. -/
theorem esac_not_interim (s : Bool) : esacConsulted .interim s = false := by
  cases s <;> decide

/-! ## Delegated acts (Art. 20) -/

/-- Art. 20(2): the delegated powers, of Arts. 9(6), 10(2) and 17(3). -/
inductive DelegatedPower where
  /-- Art. 9(6), second subparagraph: amend Annex III (animal diseases and zoonoses). -/
  | annexIII
  /-- Art. 10(2): amend Art. 10(1)(e) (designated consumer organisations). -/
  | art10_1e
  /-- Art. 17(3): amend Annex IV (indicators) and supplement the monitoring framework. -/
  | annexIV
  deriving DecidableEq, Repr

/-- Art. 20(2): last day of the `k`-th period of the delegation (k = 0 is the first period,
    2021 to 2027; Assumption 9). -/
def delegationPeriodEnd (k : Nat) : Date := ⟨2027 + 7 * k, 12, 31⟩

/-- Art. 20(2): the report on the delegation, nine months before the end of the period. -/
def delegationReportDeadline (k : Nat) : Date := ⟨2027 + 7 * k, 3, 31⟩

/-- Art. 20(2): the last day on which the Parliament or the Council may oppose the extension of
    period `k`, three months before its end. -/
def oppositionDeadline (k : Nat) : Date := ⟨2027 + 7 * k, 9, 30⟩

/-- Art. 20(2) and (3): whether the Commission holds the delegated power on day `d`.
    `opposedAfter` is the period at whose end an extension was opposed; `revokedFrom` is the day
    on which a revocation takes effect. -/
def delegationActive (opposedAfter : Option Nat) (revokedFrom : Option Date) (d : Date) : Bool :=
  decide (periodStart ≤ d) &&
    (match opposedAfter with
     | none => true
     | some k => decide (d ≤ delegationPeriodEnd k)) &&
    (match revokedFrom with
     | none => true
     | some r => decide (d < r))

/-- Art. 20(2): without opposition or revocation, the power continues by tacit extension. -/
theorem tacit_extension (d : Date) (h : periodStart ≤ d) : delegationActive none none d = true := by
  simp [delegationActive, h]

/-- Art. 20(2): in every period the report precedes the opposition deadline, which precedes the
    end of the period (compared by calendar key). -/
theorem delegation_dates_ordered (k : Nat) :
    (delegationReportDeadline k).key < (oppositionDeadline k).key ∧
      (oppositionDeadline k).key < (delegationPeriodEnd k).key := by
  simp only [delegationReportDeadline, oppositionDeadline, delegationPeriodEnd, Date.key]
  omega

/-- Art. 20(6): a delegated act enters into force when no objection was expressed within two
    months of notification (four if extended) or both institutions said they will not object;
    same wording as CERV Art. 18(6), whose model is reused. -/
def delegatedInForce (hol : List Date) (notified : Date) (extended objection bothNoObjection :
    Bool) (d : Date) : Bool :=
  CERV.delegatedInForce hol notified extended objection bothNoObjection d

/-! ## Repeal and transition (Arts. 23 and 24) -/

/-- Art. 24(1): the predecessor acts. -/
inductive Predecessor where
  /-- Regulation (EU) No 99/2013, European statistical programme 2013-2017. -/
  | reg99_2013
  /-- Regulation (EU) No 1287/2013, COSME. -/
  | reg1287_2013
  /-- Regulation (EU) No 254/2014, consumer programme 2014-2020. -/
  | reg254_2014
  /-- Regulation (EU) No 258/2014, financial reporting and auditing 2014-2020. -/
  | reg258_2014
  /-- Regulation (EU) No 652/2014, food chain expenditure. -/
  | reg652_2014
  /-- Regulation (EU) 2017/826, financial services end-users 2017-2020. -/
  | reg2017_826
  deriving DecidableEq, Repr

/-- Art. 24(1): the six predecessor acts. -/
def predecessors : List Predecessor :=
  [.reg99_2013, .reg1287_2013, .reg254_2014, .reg258_2014, .reg652_2014, .reg2017_826]

/-- Art. 23: the date from which a predecessor is repealed by this Regulation, if it is. -/
def repealDate : Predecessor → Option Date
  | .reg99_2013 | .reg1287_2013 | .reg254_2014 | .reg652_2014 => some ⟨2021, 1, 1⟩
  | _ => none

/-- Art. 24(1): the act governing an action, until its closure: the predecessor under which it
    was initiated, or this Regulation (`none`). -/
def governingAct (initiatedUnder : Option Predecessor) : Option Predecessor := initiatedUnder

/-- Arts. 23 and 24(1): every predecessor, repealed or not, keeps governing the actions initiated
    under it. -/
theorem predecessors_continue (p : Predecessor) :
    p ∈ predecessors ∧ governingAct (some p) = some p := by
  cases p <;> decide

/-- Arts. 23 and 24(1): Regulations 258/2014 and 2017/826 are not repealed by this Regulation,
    yet continue to govern actions initiated under them. -/
theorem not_repealed_but_continue :
    repealDate .reg258_2014 = none ∧ repealDate .reg2017_826 = none := by decide

/-- Art. 24(3): appropriations may be entered beyond 2027 for the expenses of Art. 4(3), to
    manage actions not completed by 31 December 2027. -/
def appropriationBeyond2027Ok (art4_3Expense completedBy2027 : Bool) : Bool :=
  art4_3Expense && !completedBy2027

/-- Art. 24(4), second subparagraph: for operating grants, costs incurred before the application
    are eligible during the period from 1 January 2021 to entry into force, where necessary for
    continuity (Assumption 10). -/
def operatingGrantCostEligible (incurred application : Date) (continuityNeeded : Bool) : Bool :=
  decide (application ≤ incurred) ||
    (continuityNeeded && decide (periodStart ≤ incurred) && decide (incurred ≤ entryIntoForce))

/-- Art. 24(4): a pre-application cost incurred after entry into force is not covered by the
    derogation. -/
theorem operating_after_entry (i a : Date) (c : Bool) (h1 : i < a) (h2 : entryIntoForce < i) :
    operatingGrantCostEligible i a c = false := by
  have h3 : ¬ (a ≤ i) := fun h => absurd h (Nat.not_le.mpr h1)
  have h4 : ¬ (i ≤ entryIntoForce) := fun h => absurd h (Nat.not_le.mpr h2)
  simp [operatingGrantCostEligible, h3, h4]

end EuLaw.Programmes.SingleMarket
