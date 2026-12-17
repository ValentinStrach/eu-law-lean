import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology
import EuLawLean.GDPR.Breach
import EuLawLean.Time.Reg1182_71

/-!
# Humanitarian aid: Council Regulation (EC) No 1257/96

Council Regulation (EC) No 1257/96 of 20 June 1996 concerning humanitarian aid, OJ L 163,
2.7.1996, p. 1, ELI <http://data.europa.eu/eli/reg/1996/1257/oj>.

Version used: the consolidated text `01996R1257-20190726` retrieved from CELLAR, which includes
the three amending acts CELLAR records: Regulation (EC) No 1882/2003 (M1, OJ L 284, 31.10.2003),
Regulation (EC) No 219/2009 (M2, OJ L 87, 31.3.2009, which gave Arts. 13 last paragraph, 15 and
17 their present wording) and Regulation (EU) 2019/1243 (M3, OJ L 198, 25.7.2019, which deleted
Art. 15(1) and the paragraph following Art. 17(3)). No amending act is dated after the
consolidated version. CELLAR links no judgment of the Court of Justice to the Regulation; none is
cited. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: humanitarian aid comprises assistance, relief and protection operations, on a
  non-discriminatory basis, for people in third countries hit by natural disasters, man-made
  crises or comparable exceptional situations; second paragraph: also preparedness and
  prevention operations.
* Art. 2: the seven principal objectives, points (a) to (g); point (c) excludes operations with
  defence implications.
* Arts. 3 and 4: the costs the aid may finance (Art. 3: products, equipment, shelter, staff,
  storage, transport, distribution, access, other directly related expenditure; Art. 4: eight
  indents, from studies to humanitarian mine clearance).
* Art. 5: financing takes the form of grants; the operations are exempt from taxes, charges,
  duties and customs duties.
* Art. 6: operations are implemented at the request of international or non-governmental
  organisations from a Member State or a recipient third country, or on the Commission's
  initiative.
* Art. 7(1): NGO eligibility: non-profit-making, autonomous, under the law of a Member State,
  main headquarters in a Member State or a recipient third country (exceptionally a third donor
  country) and that headquarters the effective decision-making centre. Art. 7(2): the eight
  suitability factors (h only "where appropriate").
* Art. 8: international agencies and organisations; Art. 9: "where necessary", the Commission
  itself or the Member States' specialised agencies.
* Arts. 10 to 12 and 14: coordination, conditions laid down by the Commission (aid not
  implemented unless the recipient complies), on-the-spot and headquarters checks by the
  Commission and the Court of Auditors, Commission decisions under the Financial Regulation.
* Art. 13: the Commission decides on emergency action of not more than ECU 10 million; an
  emergency is a sudden disaster with immediate and unforeseeable needs, financed for not more
  than six months; above ECU 2 million the Commission informs the Member States in writing within
  48 hours and accounts for its decision at the Committee's next meeting; continuation decisions
  follow the management procedure of Art. 17(2).
* Art. 15(2): regulatory procedure of Art. 17(3) for Art. 2(c) protection operations and for
  direct Commission action or action by Member States' specialised agencies. Art. 15(3):
  management procedure of Art. 17(2) for global plans and for projects above ECU 2 million,
  without prejudice to Art. 13. Art. 15(1) is deleted.
* Art. 16: the Committee's annual agenda items.
* Art. 17: the Committee; Art. 17(2) refers to the management procedure (Arts. 4 and 7 of
  Decision 1999/468/EC), Art. 17(3) to the regulatory procedure (Arts. 5 and 7). Decision
  1999/468/EC was repealed by Regulation (EU) No 182/2011, whose Art. 13(1) maps the old
  management procedure onto the examination procedure without the second and third
  subparagraphs of its Art. 5(4), and the old regulatory procedure onto the examination procedure
  with Art. 5(4) second subparagraph point (b) deemed to apply. This module relies on the reading
  of Art. 13 recorded in `EuLaw.Institutions.Comitology` and reuses its vote rules. The one-month
  periods of Art. 17(2) and (3) second subparagraphs refer to Arts. 4(3) and 5(6) of the repealed
  Decision and are not modelled as live deadlines.
* Art. 18: assessment of operations, summary to the Committee, reports to Member States on
  request, joint assessment at the request and with the participation of Member States.
* Art. 19: annual report to the European Parliament and the Council (three content items);
  notification to the Member States of approved operations within one month of the decision
  (four content items).
* Art. 20: overall assessment three years after entry into force (5 July 1999).
* Art. 21: entry into force on the third day following publication (published 2 July 1996, in
  force 5 July 1996).

## Assumptions

1. Amounts are in euro cents. The ECU amounts of Arts. 13 and 15(3) are read as the same amounts
   in euro (1:1, Regulation (EC) No 1103/97, as the note of the consolidated text says).
2. Art. 13, "the following operations shall be deemed to necessitate emergency action": the two
   indents are cumulative (sudden disaster with immediate and unforeseeable needs, and a
   financing period of not more than six months), as the third paragraph speaks of operations
   that "fulfil these conditions".
3. Precedence between Art. 13 and Art. 15(2): Art. 15(3) is "without prejudice to Article 13",
   Art. 15(2) is not. The default reading applies Art. 15(2) (regulatory procedure) to protection
   operations and to direct or specialised-agency action whatever their urgency and amount
   (`procedure`). The alternative reading lets Art. 13 prevail for every emergency within the
   ECU 10 million ceiling (`Reading.emergencyFirst`); the readings differ (`readings_differ`).
4. An emergency operation above ECU 10 million is not "emergency action" within Art. 13; as a
   project above ECU 2 million it falls under the management procedure of Art. 15(3).
5. Art. 13 last paragraph refers to "the limits set in the second indent of Article 15(2)"; in
   the text as replaced by Regulation 219/2009 that indent (direct Commission action or
   specialised agencies) sets no limit. The default reading applies the management procedure to
   every continuation decision. The alternative (`Reading.continuationThreshold`) reads the
   reference as one to the ECU 2 million limit of Art. 15(3) second indent, so that continuations
   up to that amount are decided by the Commission alone. Which reading is right was not checked
   against the 1996 original or Regulation 219/2009.
6. Art. 7(1): point (a) is read as requiring constitution under the law of a Member State, and
   point (b) as a separate condition on the location of the main headquarters; a headquarters in
   a third donor country requires an exceptional case (a Boolean input).
7. Art. 6: "from a Member State or a recipient third country" qualifies the requesting
   non-governmental organisations; international organisations may request whatever their seat.
8. Art. 13: the 48 hours run from the decision under Art. 3(1) first subparagraph of Regulation
   1182/71 (from the beginning of the next hour), using `GDPR.Breach.hourPeriodEnd` (time in
   minutes). Art. 19: the one-month period runs under Regulation 1182/71 including Art. 3(4).
9. Art. 20: "three years after entry into force" is the date three years (36 months) after
   5 July 1996.
-/

namespace EuLaw.Programmes.HumanitarianAid

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions EuLaw.Institutions.Comitology

/-! ## Dates (Arts. 20 and 21) -/

/-- Art. 21: publication in the Official Journal, OJ L 163, 2.7.1996. -/
def publication : Date := ⟨1996, 7, 2⟩

/-- Art. 21: entry into force, 5 July 1996 (checked by `entryIntoForce_eq`). -/
def entryIntoForce : Date := ⟨1996, 7, 5⟩

set_option maxRecDepth 20000 in
/-- Art. 21: entry into force on the third day following publication. -/
theorem entryIntoForce_eq :
    entryIntoForce = OfficialJournal.entryIntoForce publication (some (.nthDayFollowing 3)) := by
  decide

/-- Art. 20: the overall assessment is due three years after entry into force (Assumption 9). -/
def overallAssessmentDue : Date := entryIntoForce.addMonths 36

/-- Art. 20: the overall assessment was due on 5 July 1999. -/
theorem overallAssessmentDue_eq : overallAssessmentDue = ⟨1999, 7, 5⟩ := by decide

/-- Arts. 20 and 21: publication, entry into force and the overall assessment come in order. -/
theorem dates_in_order :
    publication < entryIntoForce ∧ entryIntoForce < overallAssessmentDue := by
  decide

/-! ## Scope and objectives (Arts. 1 and 2) -/

/-- Art. 1 first paragraph: the situations that call for humanitarian aid. -/
inductive Situation where
  /-- Natural disasters. -/
  | naturalDisaster
  /-- Man-made crises, such as wars and outbreaks of fighting. -/
  | manMadeCrisis
  /-- Exceptional situations or circumstances comparable to natural or man-made disasters. -/
  | comparableExceptional
  deriving DecidableEq, Repr

/-- Art. 1: the kinds of operation humanitarian aid comprises. -/
inductive OperationKind where
  /-- Art. 1 first paragraph: assistance. -/
  | assistance
  /-- Art. 1 first paragraph: relief. -/
  | relief
  /-- Art. 1 first paragraph: protection. -/
  | protection
  /-- Art. 1 second paragraph: preparing for risks or preventing disasters. -/
  | preparedness
  deriving DecidableEq, Repr

/-- Art. 1: the facts relevant to whether an operation is humanitarian aid. -/
structure Operation where
  /-- Art. 1: the people helped are in third countries. -/
  inThirdCountry : Bool
  /-- Art. 1: the operation is carried out on a non-discriminatory basis. -/
  nonDiscriminatory : Bool
  /-- Art. 1: the kind of operation. -/
  kind : OperationKind
  /-- Art. 1 first paragraph: the situation the operation responds to (`none`: no such
  situation). -/
  situation : Option Situation
  deriving DecidableEq, Repr

/-- Art. 1: an operation falls within humanitarian aid. Preparedness and prevention operations
(second paragraph) need no current disaster; assistance, relief and protection respond to one of
the situations of the first paragraph. -/
def withinScope (o : Operation) : Bool :=
  o.inThirdCountry && o.nonDiscriminatory &&
    (o.kind == .preparedness || o.situation.isSome)

/-- Art. 1: aid inside the Union is outside the Regulation, whatever the situation. -/
theorem not_within_scope_inside_union (o : Operation) (h : o.inThirdCountry = false) :
    withinScope o = false := by
  simp [withinScope, h]

/-- Art. 1: discriminatory operations are outside the Regulation. -/
theorem discriminatory_outside (o : Operation) (h : o.nonDiscriminatory = false) :
    withinScope o = false := by
  simp [withinScope, h]

/-- Art. 2: the principal objectives, points (a) to (g). -/
inductive Objective where
  /-- Art. 2(a): save and preserve life during emergencies and natural disasters. -/
  | saveLife
  /-- Art. 2(b): assistance and relief in longer-lasting crises. -/
  | longerCrises
  /-- Art. 2(c): transport of aid, access, protection of humanitarian goods and personnel. -/
  | transportAndAccess
  /-- Art. 2(d): short-term rehabilitation and reconstruction. -/
  | rehabilitation
  /-- Art. 2(e): consequences of population movements, repatriation and resettlement. -/
  | populationMovements
  /-- Art. 2(f): preparedness and a rapid early-warning and intervention system. -/
  | preparedness
  /-- Art. 2(g): civil operations to protect the victims of fighting. -/
  | civilProtection
  deriving DecidableEq, Repr

/-- Art. 2: the point of Art. 2 for each objective. -/
def Objective.point : Objective → String
  | .saveLife => "a"
  | .longerCrises => "b"
  | .transportAndAccess => "c"
  | .rehabilitation => "d"
  | .populationMovements => "e"
  | .preparedness => "f"
  | .civilProtection => "g"

/-- Art. 2: all seven objectives. -/
def objectives : List Objective :=
  [.saveLife, .longerCrises, .transportAndAccess, .rehabilitation, .populationMovements,
    .preparedness, .civilProtection]

/-- Art. 2: the list is complete. -/
theorem objectives_complete (o : Objective) : o ∈ objectives := by
  cases o <;> decide

/-- Art. 2(c): transport and access operations with defence implications are excluded; the other
objectives carry no such exclusion. -/
def objectiveAdmissible (o : Objective) (defenceImplications : Bool) : Bool :=
  !(o == .transportAndAccess && defenceImplications)

/-- Art. 2(c): an operation with defence implications is never admissible under point (c). -/
theorem defence_excluded : objectiveAdmissible .transportAndAccess true = false := rfl

/-! ## Financing (Arts. 3 to 5) -/

/-- Arts. 3 and 4: the kinds of expenditure. -/
inductive Cost where
  /-- Art. 3 first paragraph: products and equipment, including housing or shelter. -/
  | productsAndEquipment
  /-- Art. 3 first paragraph: outside staff, expatriate or local. -/
  | outsideStaff
  /-- Art. 3 first paragraph: storage, transport, logistics and distribution of relief. -/
  | logistics
  /-- Art. 3 first paragraph: actions facilitating freedom of access for aid recipients. -/
  | freedomOfAccess
  /-- Art. 3 second paragraph: other expenditure directly related to implementation. -/
  | otherDirect
  /-- Art. 4 first indent: preparatory and feasibility studies, assessment of projects. -/
  | studies
  /-- Art. 4 second indent: monitoring of projects and plans. -/
  | monitoring
  /-- Art. 4 third indent: small-scale training schemes and general studies. -/
  | training
  /-- Art. 4 fourth indent: highlighting the Community nature of the aid. -/
  | visibility
  /-- Art. 4 fifth indent: public awareness and information campaigns. -/
  | publicAwareness
  /-- Art. 4 sixth indent: strengthening coordination with Member States and other donors. -/
  | coordination
  /-- Art. 4 seventh indent: technical assistance. -/
  | technicalAssistance
  /-- Art. 4 eighth indent: humanitarian mine clearance and mine-awareness campaigns. -/
  | mineClearance
  /-- Arts. 3 and 4 (a contrario): expenditure not directly related to humanitarian
  operations. -/
  | unrelated
  deriving DecidableEq, Repr

/-- Arts. 3 and 4: the article that makes each cost eligible (0 for none). -/
def Cost.article : Cost → Nat
  | .productsAndEquipment | .outsideStaff | .logistics | .freedomOfAccess | .otherDirect => 3
  | .studies | .monitoring | .training | .visibility | .publicAwareness | .coordination
  | .technicalAssistance | .mineClearance => 4
  | .unrelated => 0

/-- Arts. 3 and 4: the aid may finance the cost. -/
def eligibleCost (c : Cost) : Bool := c.article != 0

/-- Art. 5 first paragraph: the forms of financing. -/
inductive FinancingForm where
  /-- Art. 5: a grant. -/
  | grant
  /-- A loan (not allowed by Art. 5). -/
  | loan
  /-- A guarantee (not allowed by Art. 5). -/
  | guarantee
  /-- An equity participation (not allowed by Art. 5). -/
  | equity
  deriving DecidableEq, Repr

/-- Art. 5 first paragraph: Community financing takes the form of grants. -/
def formAllowed (f : FinancingForm) : Bool := f == .grant

/-- Art. 5 second paragraph: taxes, charges, duties and customs duties chargeable on an operation
covered by the Regulation, whatever would otherwise be assessed. -/
def chargeableTaxes (_assessed : Nat) : Nat := 0

/-- Art. 5: grants are the only allowed form. -/
theorem formAllowed_iff (f : FinancingForm) : formAllowed f = true ↔ f = .grant := by
  cases f <;> decide

/-! ## Initiative and partners (Arts. 6 to 9) -/

/-- Art. 6: where a requesting non-governmental organisation comes from. -/
inductive Origin where
  /-- A Member State. -/
  | memberState
  /-- A recipient third country. -/
  | recipientThirdCountry
  /-- Any other country. -/
  | elsewhere
  deriving DecidableEq, Repr

/-- Art. 6: how an operation is initiated. -/
inductive Initiative where
  /-- Art. 6: request by an international agency or organisation. -/
  | internationalRequest
  /-- Art. 6: request by a non-governmental organisation from the given place. -/
  | ngoRequest (o : Origin)
  /-- Art. 6: initiative of the Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 6: the initiative is one the Regulation provides for (Assumption 7). -/
def initiativeAdmissible : Initiative → Bool
  | .ngoRequest .elsewhere => false
  | _ => true

/-- Art. 7(1)(b): location of an NGO's main headquarters. -/
inductive HQLocation where
  /-- In a Member State. -/
  | memberState
  /-- In a third country in receipt of Community aid. -/
  | recipientThirdCountry
  /-- Exceptionally, in a third donor country. -/
  | thirdDonorCountry
  /-- In any other third country. -/
  | otherThirdCountry
  deriving DecidableEq, Repr

/-- Art. 7(1): the facts relevant to an NGO's eligibility. -/
structure NGO where
  /-- Art. 7(1)(a): non-profit-making. -/
  nonProfit : Bool
  /-- Art. 7(1)(a): autonomous. -/
  autonomous : Bool
  /-- Art. 7(1)(a): constituted under the laws in force in a Member State (Assumption 6). -/
  memberStateLaw : Bool
  /-- Art. 7(1)(b): location of the main headquarters. -/
  headquarters : HQLocation
  /-- Art. 7(1)(b) second sentence: the headquarters is the effective decision-making centre for
  all operations financed under the Regulation. -/
  effectiveCentre : Bool
  /-- Art. 7(1)(b) third sentence: an exceptional case justifying headquarters in a third donor
  country. -/
  exceptional : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1)(b): the main headquarters is in an accepted place. -/
def hqAccepted (l : HQLocation) (exceptional : Bool) : Bool :=
  match l with
  | .memberState | .recipientThirdCountry => true
  | .thirdDonorCountry => exceptional
  | .otherThirdCountry => false

/-- Art. 7(1): the NGO meets the eligibility criteria. -/
def ngoEligible (n : NGO) : Bool :=
  n.nonProfit && n.autonomous && n.memberStateLaw && hqAccepted n.headquarters n.exceptional &&
    n.effectiveCentre

/-- Art. 7(1)(a): a profit-making organisation is never eligible. -/
theorem profit_ineligible (n : NGO) (h : n.nonProfit = false) : ngoEligible n = false := by
  simp [ngoEligible, h]

/-- Art. 7(1)(b): headquarters in a third donor country only in an exceptional case. -/
theorem donor_hq_needs_exception (n : NGO) (h1 : n.headquarters = .thirdDonorCountry)
    (h2 : n.exceptional = false) : ngoEligible n = false := by
  simp [ngoEligible, hqAccepted, h1, h2]

/-- Art. 7(2): the factors taken into account for an NGO's suitability. -/
inductive SuitabilityFactor where
  /-- Art. 7(2)(a): administrative and financial management capacities. -/
  | management
  /-- Art. 7(2)(b): technical and logistical capacity. -/
  | technicalCapacity
  /-- Art. 7(2)(c): experience in humanitarian aid. -/
  | experience
  /-- Art. 7(2)(d): results of previous operations. -/
  | previousResults
  /-- Art. 7(2)(e): readiness to take part in coordination. -/
  | coordination
  /-- Art. 7(2)(f): ability to work with local agencies and communities. -/
  | localCooperation
  /-- Art. 7(2)(g): impartiality. -/
  | impartiality
  /-- Art. 7(2)(h): where appropriate, previous experience in the third country. -/
  | countryExperience
  deriving DecidableEq, Repr

/-- Art. 7(2): the factors to take into account; (h) only where appropriate. -/
def requiredFactors (countryExperienceAppropriate : Bool) : List SuitabilityFactor :=
  [.management, .technicalCapacity, .experience, .previousResults, .coordination,
    .localCooperation, .impartiality] ++
    (if countryExperienceAppropriate then [.countryExperience] else [])

/-- Art. 7(2): a suitability assessment took every required factor into account. -/
def assessmentComplete (appropriate : Bool) (considered : List SuitabilityFactor) : Bool :=
  (requiredFactors appropriate).all (· ∈ considered)

/-- Arts. 7 to 9: who implements an operation. -/
inductive Implementer where
  /-- Art. 7: a non-governmental organisation. -/
  | ngo (n : NGO)
  /-- Art. 8: an international agency or organisation. -/
  | international
  /-- Art. 9: the Commission itself. -/
  | commission
  /-- Art. 9: a Member State's specialised agency. -/
  | specialisedAgency
  deriving DecidableEq, Repr

/-- Arts. 7 to 9: the implementer may be financed; for Art. 9, only "where necessary". -/
def implementerEligible (necessary : Bool) : Implementer → Bool
  | .ngo n => ngoEligible n
  | .international => true
  | .commission | .specialisedAgency => necessary

/-- Art. 15(2) second indent: direct Commission action and action by Member States' specialised
agencies. -/
def Implementer.directOrAgency : Implementer → Bool
  | .commission | .specialisedAgency => true
  | _ => false

/-! ## Coordination, conditions and checks (Arts. 10 to 12) -/

/-- Art. 10: the coordination duties, as Boolean facts. -/
structure Coordination where
  /-- Art. 10(1): the Member States and the Commission operate a system for exchange of
  information. -/
  informationExchange : Bool
  /-- Art. 10(2): operations are coordinated and consistent with those of international
  organisations, in particular the United Nations system. -/
  consistentWithUN : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1) and (2): the coordination duties are met (Art. 10(3) is a duty to endeavour and
is not modelled). -/
def coordinationMet (c : Coordination) : Bool := c.informationExchange && c.consistentWithUN

/-- Art. 11(2): aid is implemented only if the recipient complies with the conditions laid down
by the Commission under Art. 11(1). -/
def mayImplement (recipientComplies : Bool) : Bool := recipientComplies

/-- Art. 12: the clauses a financing contract must contain. -/
structure FinancingContract where
  /-- Art. 12: on-the-spot checks by the Commission. -/
  commissionOnTheSpot : Bool
  /-- Art. 12: on-the-spot checks by the Court of Auditors. -/
  auditorsOnTheSpot : Bool
  /-- Art. 12: checks at the headquarters of the humanitarian partner. -/
  headquartersChecks : Bool
  deriving DecidableEq, Repr

/-- Art. 12: the financing contract provides for all the checks. -/
def contractCompliant (c : FinancingContract) : Bool :=
  c.commissionOnTheSpot && c.auditorsOnTheSpot && c.headquartersChecks

/-! ## Decision procedures (Arts. 13, 14, 15 and 17) -/

/-- Art. 13 first paragraph: ECU 10 million (= EUR 10 million, Assumption 1), in cents. -/
def emergencyCeiling : Nat := 1000000000

/-- Arts. 13 third paragraph and 15(3) second indent: ECU 2 million, in cents. -/
def projectThreshold : Nat := 200000000

/-- Art. 13 second paragraph second indent: emergency funds cover at most six months. -/
def maxEmergencyMonths : Nat := 6

/-- Arts. 13 and 15: the facts that determine the decision procedure. -/
structure Decision where
  /-- Amount of the financing decision, in euro cents. -/
  amount : Nat
  /-- Art. 13 second paragraph first indent: immediate and unforeseeable needs generated by a
  sudden natural or man-made disaster. -/
  suddenDisaster : Bool
  /-- Art. 13 second paragraph second indent: period covered by the financing decision, in
  months. -/
  months : Nat
  /-- Art. 15(2) first indent: a protection operation referred to in Art. 2(c). -/
  protectionOp : Bool := false
  /-- Arts. 7 to 9: who implements the operation. -/
  implementer : Implementer := .international
  /-- Art. 15(3) first indent: approval of a global plan and its budget. -/
  globalPlan : Bool := false
  /-- Art. 13 last paragraph: continuation of an operation adopted by the emergency
  procedure. -/
  continuation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 13 second paragraph: the operation is deemed to necessitate emergency action
(Assumption 2). -/
def isEmergency (d : Decision) : Bool :=
  d.suddenDisaster && decide (d.months ≤ maxEmergencyMonths)

/-- Arts. 13, 14 and 15: the procedure by which the Commission decides. -/
inductive Procedure where
  /-- Arts. 13 and 14: the Commission decides alone, without informing the Committee in
  advance. -/
  | commissionAlone
  /-- Art. 13 third paragraph: the Commission decides, informs the Member States in writing
  within 48 hours and accounts for its decision at the Committee's next meeting. -/
  | emergencyWithInformation
  /-- Art. 17(2): management procedure (now the examination procedure under Art. 13(1)(b) of
  Regulation 182/2011). -/
  | management
  /-- Art. 17(3): regulatory procedure (now the examination procedure with "no opinion"
  barring adoption, Art. 13(1)(c) of Regulation 182/2011). -/
  | regulatory
  deriving DecidableEq, Repr

/-- Arts. 13 and 15: how far the Member States are involved, from none to the regulatory
procedure. -/
def Procedure.rank : Procedure → Nat
  | .commissionAlone => 0
  | .emergencyWithInformation => 1
  | .management => 2
  | .regulatory => 3

/-- Arts. 13 and 15(3) second indent: the procedure depending on the amount alone, for an
operation that is (`emergency = true`) or is not an emergency. -/
def amountTier (emergency : Bool) (amount : Nat) : Procedure :=
  if emergency = true ∧ amount ≤ emergencyCeiling then
    (if amount > projectThreshold then .emergencyWithInformation else .commissionAlone)
  else if amount > projectThreshold then .management
  else .commissionAlone

/-- Arts. 13 and 15: the reading chosen for the two ambiguities (Assumptions 3 and 5). -/
structure Reading where
  /-- Assumption 3: Art. 13 prevails over Art. 15(2) for emergencies within the ceiling. -/
  emergencyFirst : Bool := false
  /-- Assumption 5: continuations up to ECU 2 million are decided by the Commission alone. -/
  continuationThreshold : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 13 and 15: the decision procedure under a reading. -/
def procedureUnder (r : Reading) (d : Decision) : Procedure :=
  if r.emergencyFirst = true ∧ isEmergency d = true ∧ d.amount ≤ emergencyCeiling ∧
      d.continuation = false then amountTier true d.amount
  else if d.protectionOp = true ∨ d.implementer.directOrAgency = true then .regulatory
  else if d.globalPlan = true then .management
  else if d.continuation = true then
    (if r.continuationThreshold = true then amountTier false d.amount else .management)
  else amountTier (isEmergency d) d.amount

/-- Arts. 13 and 15: the decision procedure under the default reading. -/
def procedure (d : Decision) : Procedure := procedureUnder {} d

/-- Helper for Arts. 13 and 15(3): the amount tier is monotone in the amount. -/
theorem amountTier_mono (e : Bool) {a b : Nat} (h : a ≤ b) :
    (amountTier e a).rank ≤ (amountTier e b).rank := by
  unfold amountTier emergencyCeiling projectThreshold
  cases e <;>
  by_cases h1 : a ≤ 1000000000 <;> by_cases h2 : b ≤ 1000000000 <;>
  by_cases h3 : a > 200000000 <;> by_cases h4 : b > 200000000 <;>
  simp [h1, h2, h3, h4, Procedure.rank] <;> omega

/-- Arts. 13 and 15: under the default reading, raising the amount never lowers the Member
States' involvement. -/
theorem procedure_mono (d : Decision) {a b : Nat} (h : a ≤ b) :
    (procedure { d with amount := a }).rank ≤ (procedure { d with amount := b }).rank := by
  unfold procedure procedureUnder
  by_cases hp : d.protectionOp = true ∨ d.implementer.directOrAgency = true
  · simp [hp]
  · by_cases hg : d.globalPlan = true
    · simp [hp, hg]
    · by_cases hc : d.continuation = true
      · simp [hp, hg, hc]
      · simp only [hp, hg, hc, Bool.false_eq_true, false_and, ite_false]
        exact amountTier_mono (isEmergency d) h

/-- Art. 15(2) first indent: under the default reading a protection operation always follows the
regulatory procedure. -/
theorem protection_regulatory (d : Decision) (h : d.protectionOp = true) :
    procedure d = .regulatory := by
  simp [procedure, procedureUnder, h]

/-- Art. 13: an ordinary emergency within the ceiling never goes to the Committee before the
decision. -/
theorem emergency_without_committee (d : Decision) (he : isEmergency d = true)
    (ha : d.amount ≤ emergencyCeiling) (hp : d.protectionOp = false)
    (hi : d.implementer.directOrAgency = false) (hg : d.globalPlan = false)
    (hc : d.continuation = false) :
    (procedure d).rank ≤ 1 := by
  simp only [procedure, procedureUnder, hp, hi, hg, hc, he, amountTier]
  simp only [Bool.false_eq_true, false_and, false_or, ite_false, ha, and_self, ite_true]
  split <;> simp [Procedure.rank]

/-- Arts. 13 and 15(3) (Assumption 4): an emergency above the ceiling follows the management
procedure. -/
theorem above_ceiling_management (d : Decision) (ha : d.amount > emergencyCeiling)
    (hp : d.protectionOp = false) (hi : d.implementer.directOrAgency = false)
    (hc : d.continuation = false) :
    procedure d = .management := by
  have h1 : ¬ d.amount ≤ emergencyCeiling := by omega
  have h2 : d.amount > projectThreshold := by
    unfold emergencyCeiling at ha; unfold projectThreshold; omega
  simp [procedure, procedureUnder, hp, hi, hc, amountTier, h1, h2]

/-- Art. 13 last paragraph: under the default reading a continuation decision follows the
management procedure unless Art. 15(2) applies. -/
theorem continuation_management (d : Decision) (hp : d.protectionOp = false)
    (hi : d.implementer.directOrAgency = false) (hc : d.continuation = true) :
    procedure d = .management := by
  simp [procedure, procedureUnder, hp, hi, hc]

/-- Assumption 3: the two readings of the precedence between Art. 13 and Art. 15(2) differ
(an emergency protection operation of EUR 3 million). -/
theorem readings_differ :
    procedure { amount := 300000000, suddenDisaster := true, months := 6, protectionOp := true }
      = .regulatory ∧
    procedureUnder { emergencyFirst := true }
      { amount := 300000000, suddenDisaster := true, months := 6, protectionOp := true }
      = .emergencyWithInformation := by
  decide

/-- Art. 13 last paragraph (Assumption 5): the two readings of the continuation rule differ (a
continuation of EUR 1 million). -/
theorem continuation_readings_differ :
    procedure { amount := 100000000, suddenDisaster := true, months := 3, continuation := true }
      = .management ∧
    procedureUnder { continuationThreshold := true }
      { amount := 100000000, suddenDisaster := true, months := 3, continuation := true }
      = .commissionAlone := by
  decide

/-- Art. 13 second paragraph: a seven-month financing period is not emergency action, so a
EUR 5 million decision goes to the Committee (counterexample to "every sudden disaster is an
emergency"). -/
theorem seven_months_not_emergency :
    procedure { amount := 500000000, suddenDisaster := true, months := 7 } = .management := by
  decide

/-! ## The Committee vote (Art. 17 read with Regulation 182/2011) -/

/-- Art. 17(3) read with Art. 13(1)(c) of Regulation 182/2011: the examination procedure in which
"no opinion" bars adoption. -/
def regulatoryContext : Context := { noOpinionBars := true }

/-- Art. 17: what the Commission may do after the Committee's vote (`none`: no vote before the
decision, Arts. 13 and 14). For Art. 17(2), Art. 13(1)(b) of Regulation 182/2011 removes the
second and third subparagraphs of its Art. 5(4), so "no opinion" never bars adoption. -/
def committeeOutcome (p : Procedure) (b : Ballot) : Option Outcome :=
  match p with
  | .commissionAlone | .emergencyWithInformation => none
  | .management =>
    some (match examinationOpinion true b with
      | .positive => .mustAdopt
      | .negative => .cannotAdopt
      | .noOpinion => .mayAdopt)
  | .regulatory => some (examinationOutcome regulatoryContext b)

/-- Art. 17(2): under the management procedure "no opinion" lets the Commission adopt. -/
theorem management_noOpinion (b : Ballot) (h : examinationOpinion true b = .noOpinion) :
    committeeOutcome .management b = some .mayAdopt := by
  simp [committeeOutcome, h]

/-- Art. 17(3): under the regulatory procedure "no opinion" bars adoption. -/
theorem regulatory_noOpinion (b : Ballot) (h : examinationOpinion true b = .noOpinion) :
    (committeeOutcome .regulatory b).map Outcome.rank = some 0 := by
  have := noOpinion_blocks_of_basicAct regulatoryContext b rfl h
  simp [committeeOutcome, this]

/-- Art. 17(2) and (3): a negative opinion blocks adoption under both procedures. -/
theorem negative_blocks_both (b : Ballot) (h : examinationOpinion true b = .negative) :
    committeeOutcome .management b = some .cannotAdopt ∧
      committeeOutcome .regulatory b = some .cannotAdopt := by
  refine ⟨by simp [committeeOutcome, h], ?_⟩
  simp [committeeOutcome, examinationOutcome, regulatoryContext, h]

/-! ## Information deadlines (Arts. 13 and 19) -/

/-- Art. 13 third paragraph second indent: end of the 48 hours for informing the Member States
in writing, time in minutes (Assumption 8). -/
def informDeadline (decidedAt : Nat) : Nat := GDPR.Breach.hourPeriodEnd 48 decidedAt

/-- Art. 13: the 48 hours are never shorter than 48 hours nor longer than 49. -/
theorem informDeadline_bounds (t : Nat) :
    t + 48 * 60 < informDeadline t ∧ informDeadline t ≤ t + 49 * 60 := by
  unfold informDeadline GDPR.Breach.hourPeriodEnd
  omega

/-- Art. 19 fourth paragraph: last day (day number) for notifying the Member States of an
approved operation, one month after the decision (Assumption 8). -/
def notificationDeadline (hol : List Date) (decision : Date) : Nat :=
  periodEnd hol decision (.months 1)

/-- Art. 19: the notification deadline is never before the decision. -/
theorem decision_le_notification (hol : List Date) {d : Date} (hd : d.Valid) :
    d.toDays ≤ notificationDeadline hol d := by
  have h1 := lastDay_le_periodEnd hol d (.months 1)
  have h2 := Date.toDays_le_addMonths hd 1
  simp only [Period.lastDay] at h1
  unfold notificationDeadline
  omega

/-- Art. 19 fourth paragraph: the content of the notification. -/
structure Notification where
  /-- The amount granted. -/
  amount : Bool
  /-- The nature of the operation. -/
  nature : Bool
  /-- The people who have received aid. -/
  recipients : Bool
  /-- The partners involved. -/
  partners : Bool
  deriving DecidableEq, Repr

/-- Art. 19 fourth paragraph: the notification is complete. -/
def notificationComplete (n : Notification) : Bool :=
  n.amount && n.nature && n.recipients && n.partners

/-! ## Committee information, assessment and reporting (Arts. 16, 18 and 19) -/

/-- Art. 16: items the Committee deals with outside individual decisions. -/
inductive CommitteeItem where
  /-- Art. 16(1): annual general guidelines for the year ahead. -/
  | annualGuidelines
  /-- Art. 16(1): coordination of Community and national humanitarian aid. -/
  | coordination
  /-- Art. 16(2): changes in the instruments, including the framework partnership agreement. -/
  | instrumentChanges
  /-- Art. 16(3): the Commission's assessment intentions and timetable. -/
  | assessmentIntentions
  /-- Art. 18(1): the summary of assessment exercises. -/
  | assessmentSummary
  deriving DecidableEq, Repr

/-- Arts. 16(1) and 18(1): the Committee items due once a year (the annual guidelines and the
coordination review; the other items are due as changes and assessments occur). -/
def annualItems : List CommitteeItem := [.annualGuidelines, .coordination]

/-- Art. 18(2): the Commission may carry out a joint assessment only at the Member States'
request and with their participation. -/
def jointAssessmentPossible (memberStateRequest participation : Bool) : Bool :=
  memberStateRequest && participation

/-- Art. 18(1) third sentence: the assessment reports are made available to a Member State that
requests them. -/
def reportsAvailable (request : Bool) : Bool := request

/-- Art. 19 first to third paragraphs: the content of the annual report to the European
Parliament and the Council. -/
structure AnnualReport where
  /-- Art. 19 first paragraph: summary of the operations financed in the year. -/
  operationsSummary : Bool
  /-- Art. 19 second paragraph: the agencies with which operations were implemented. -/
  agencies : Bool
  /-- Art. 19 third paragraph: review of outside assessment exercises. -/
  outsideAssessments : Bool
  deriving DecidableEq, Repr

/-- Art. 19: the annual report is complete. -/
def annualReportComplete (r : AnnualReport) : Bool :=
  r.operationsSummary && r.agencies && r.outsideAssessments

/-! ## Non-vacuity -/

/-- Art. 7(1): an NGO meeting every criterion (non-vacuity witness). -/
def sampleNGO : NGO :=
  { nonProfit := true, autonomous := true, memberStateLaw := true,
    headquarters := .memberState, effectiveCentre := true }

/-- Art. 7(1): the criteria can be met. -/
theorem sampleNGO_eligible : ngoEligible sampleNGO = true := rfl

/-- Art. 13: the emergency procedure with information is reachable (EUR 3 million, six
months). -/
theorem emergency_reachable :
    procedure { amount := 300000000, suddenDisaster := true, months := 6 }
      = .emergencyWithInformation := by
  decide

/-! ## Completion: Arts. 1, 2, 7, 10 to 12, 14, 16, 18 and 19

These articles were already modelled with qualitative findings as Boolean inputs; the remaining
elements are added here. -/

/-- Art. 1 first paragraph: aid lasts for the time needed to meet the humanitarian requirements. -/
def aidContinues (requirementsStillUnmet : Bool) : Bool := requirementsStillUnmet

/-- Art. 7(2): suitability weighs the listed factors; a factor is a consideration, not a
condition (an NGO lacking one is not excluded by Art. 7(2) alone). -/
def suitabilityFactorIsCondition : Bool := false

/-- Art. 10(3): the Commission endeavours to cooperate with third-country donors (best efforts). -/
def thirdDonorCooperation : String := "endeavour"

/-- Art. 14: the Commission appraises, decides, administers, monitors and assesses operations
under the Financial Regulation and the budgetary procedures in force. -/
inductive Art14Task where
  | appraise
  | decide
  | administer
  | monitor
  | assess
  deriving DecidableEq, Repr

def art14Tasks : List Art14Task := [.appraise, .decide, .administer, .monitor, .assess]

theorem five_tasks : art14Tasks.length = 5 := rfl

end EuLaw.Programmes.HumanitarianAid
