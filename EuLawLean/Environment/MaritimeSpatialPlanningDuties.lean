import EuLawLean.Environment.MaritimeSpatialPlanning

/-!
# Directive 2014/89/EU: competences kept, planning duties and cooperation in detail

Directive 2014/89/EU establishing a framework for maritime spatial planning, OJ L 257, 28.8.2014,
p. 135, ELI <http://data.europa.eu/eli/dir/2014/89/oj>, CELEX 32014L0089; text read on CELLAR on
25 December 2026. This module completes `MaritimeSpatialPlanning.lean` with Arts. 1, 2(3) and (4),
3(1) and (2), 4(1) to (5), 5(1) and (3), 6(1), 7, 8, 9, 10, 11, 12, 15(1) and 17.

## Assumptions

* "Take into account", "aim to" and "due regard" are duties of conduct: the model records
  whether the element was considered, not the weight it received, which Arts. 2(3), 4(3) and 5(3)
  leave to the Member State.
* Art. 8(2): an interaction is a pair of uses in the same zone and period; whether two uses are
  compatible is an input.
-/

namespace EuLaw.Environment.MaritimeSpatialPlanning

open EuLaw.Time

/-! ## Subject matter and competences kept (Arts. 1, 2(3), (4), 4(3), 5(3)) -/

/-- Art. 1(1): the aims of the framework. -/
inductive FrameworkAim where
  | growthOfMaritimeEconomies | developmentOfMarineAreas | useOfMarineResources
  deriving DecidableEq, Repr

/-- Arts. 1(2), 2(3), 2(4), 4(3), 5(3): matters touched by maritime planning. -/
inductive PlanningMatter where
  /-- Art. 1(2): establishing and implementing maritime spatial planning. -/
  | establishPlanning
  /-- Art. 2(3): extent and coverage of the plans. -/
  | extentAndCoverage
  /-- Art. 4(3): format and content of the plans, institutional and governance levels. -/
  | formatContentGovernance
  /-- Art. 5(3): reflection and weighting of the objectives. -/
  | weightingOfObjectives
  /-- Art. 2(3): town and country planning. -/
  | townAndCountryPlanning
  /-- Art. 2(4): sovereign rights, delineation and delimitation of maritime boundaries. -/
  | maritimeBoundaries
  deriving DecidableEq, Repr

/-- Arts. 1(2), 2(3), 2(4), 4(3), 5(3): only the existence of planning is imposed; the rest stays
    with the Member States (or with international law for boundaries). -/
def PlanningMatter.imposedByDirective : PlanningMatter → Bool
  | .establishPlanning => true
  | _ => false

/-- Art. 2(4): the Directive changes no maritime boundary: the zone after planning is the zone
    fixed under Unclos. -/
def boundaryAfterPlanning (unclosBoundary _planBoundary : Nat) : Nat := unclosBoundary

/-- Art. 2(4): two different plans leave the same boundary. -/
theorem plan_does_not_move_boundary (b p q : Nat) :
    boundaryAfterPlanning b p = boundaryAfterPlanning b q := rfl

/-- Art. 2(1), (3): the zones of a plan: the Member State chooses them within its marine waters;
    coastal waters left to town and country planning must be named in the plan. -/
def coverageOk (areas : List (Area × Bool)) : Bool :=
  areas.all fun p =>
    (!p.2 || marineWaters p.1.waters) &&
      (!(p.1.waters.coastalWFD && p.1.townAndCountryPlanning && !p.2) || p.1.communicatedInPlan)

/-! ## Definitions (Art. 3(1), (2)) -/

/-- Art. 3(1): the aims of the Integrated Maritime Policy. -/
structure PolicyMeasure where
  /-- Fosters coordinated and coherent decision-making. -/
  coordinated : Bool
  /-- Maximises sustainable development, economic growth and social cohesion. -/
  growthAndCohesion : Bool
  /-- By coherent maritime-related policies and international cooperation. -/
  maritimeRelated : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the measure belongs to the Integrated Maritime Policy. -/
def PolicyMeasure.isIMP (m : PolicyMeasure) : Bool :=
  m.coordinated && m.growthAndCohesion && m.maritimeRelated

/-- Art. 3(2): a process of the authorities. -/
structure PlanningProcess where
  /-- Conducted by the relevant Member State's authorities. -/
  byAuthorities : Bool
  /-- Analyses human activities in marine areas. -/
  analyses : Bool
  /-- Organises them. -/
  organises : Bool
  /-- To achieve ecological objectives. -/
  ecological : Bool
  /-- To achieve economic objectives. -/
  economic : Bool
  /-- To achieve social objectives. -/
  social : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2): the process is maritime spatial planning. -/
def PlanningProcess.isMSP (p : PlanningProcess) : Bool :=
  p.byAuthorities && p.analyses && p.organises && p.ecological && p.economic && p.social

/-- Art. 3(2): a mere study, which organises nothing, is not planning. -/
theorem study_is_not_planning (p : PlanningProcess) (h : p.organises = false) :
    p.isMSP = false := by simp [PlanningProcess.isMSP, h]

/-! ## Establishment and objectives (Arts. 4, 5, 6(1)) -/

/-- Arts. 4(2), (5), 5(1), 6(1): what is considered when planning is established. -/
structure Considerations where
  /-- Art. 4(2), (5): land-sea interactions. -/
  landSea : Bool
  /-- Art. 4(5): particularities of the marine regions. -/
  regionalParticularities : Bool
  /-- Arts. 4(5), 6(1): relevant existing and future activities and uses and their environmental
      impacts. -/
  usesAndImpacts : Bool
  /-- Art. 4(5): natural resources. -/
  naturalResources : Bool
  /-- Art. 5(1): economic, social and environmental aspects. -/
  threeAspects : Bool
  /-- Art. 5(1): an ecosystem-based approach. -/
  ecosystemApproach : Bool
  /-- Art. 5(1): the coexistence of relevant activities and uses. -/
  coexistence : Bool
  deriving DecidableEq, Repr

/-- Arts. 4(2), (5) and 5(1): all the elements have been considered. -/
def Considerations.complete (c : Considerations) : Bool :=
  c.landSea && c.regionalParticularities && c.usesAndImpacts && c.naturalResources &&
    c.threeAspects && c.ecosystemApproach && c.coexistence

/-- Arts. 4 to 8: the planning of a Member State. -/
structure Planning where
  /-- Art. 4(1): established and implemented. -/
  implemented : Bool
  considerations : Considerations
  /-- Arts. 4(4), 5(2): objectives pursued. -/
  objectives : List Objective
  /-- Arts. 4(4), 6(1), (2): procedural steps. -/
  process : Process
  /-- Arts. 4(4), 8: the plan. -/
  plan : Plan
  deriving DecidableEq, Repr

/-- Art. 4(1) to (5): the Member State fulfils its duty to plan. -/
def Planning.compliant (p : Planning) : Bool :=
  p.implemented && p.considerations.complete && objectivesOk p.objectives &&
    meetsMinimum p.process && meetsArt8 p.plan

/-- Art. 4(1): a plan which is not implemented is not enough. -/
theorem implementation_needed (p : Planning) (h : p.implemented = false) :
    p.compliant = false := by simp [Planning.compliant, h]

/-- Art. 5(1): an ecosystem-based approach is indispensable. -/
theorem ecosystem_needed (p : Planning) (h : p.considerations.ecosystemApproach = false) :
    p.compliant = false := by simp [Planning.compliant, Considerations.complete, h]

/-- Art. 5(3): the weights of the objectives, chosen by the Member State: every choice of positive
    weight for the four mandatory objectives is acceptable. -/
def weightingOk (w : Objective → Nat) : Bool := mandatoryObjectives.all fun o => decide (0 < w o)

/-- Art. 5(2), (3): the environment may weigh less than energy, but it must weigh something. -/
theorem weighting_examples :
    weightingOk (fun o => if o = .environment then 1 else 100) = true ∧
      weightingOk (fun o => if o = .environment then 0 else 100) = false := by decide

/-! ## Land-sea interactions, interactions of uses (Arts. 7, 8(2)) -/

/-- Art. 7(1), (2): the relation of the plan with other processes: land-sea interactions, and the
    aim of coherence with other relevant processes. -/
def art7Ok (inPlanningProcess viaOtherProcess reflectedInPlan coherenceAim : Bool) : Bool :=
  landSeaOk inPlanningProcess viaOtherProcess reflectedInPlan && coherenceAim

/-- Art. 8(1), (2): a use placed by the plan in a zone, from one year to another. -/
structure Placement where
  use : Use
  zone : Nat
  fromYear : Nat
  toYear : Nat
  deriving DecidableEq, Repr

/-- Art. 8(1): two placements overlap in space and time. -/
def Placement.overlaps (a b : Placement) : Bool :=
  a.zone == b.zone && decide (a.fromYear ≤ b.toYear) && decide (b.fromYear ≤ a.toYear)

/-- Art. 8(1): overlapping is symmetric. -/
theorem overlaps_symm (a b : Placement) : a.overlaps b = b.overlaps a := by
  simp only [Placement.overlaps]
  rw [Bool.and_assoc, Bool.and_assoc, Bool.and_comm (decide (a.fromYear ≤ b.toYear)),
    Bool.beq_comm]

/-- Art. 8(2), first sentence: the interactions to be taken into consideration: the pairs of
    overlapping placements. -/
def interactions : List Placement → List (Placement × Placement)
  | [] => []
  | a :: rest => (rest.filter a.overlaps).map (fun b => (a, b)) ++ interactions rest

/-- Art. 8(2): every relevant interaction was considered. -/
def interactionsConsidered (ps : List Placement) (considered : List (Placement × Placement)) : Bool :=
  (interactions ps).all considered.contains

/-- Art. 8(2): a single use has no interaction. -/
theorem single_use (p : Placement) : interactions [p] = [] := rfl

/-! ## Data, participation, cooperation (Arts. 9 to 12) -/

/-- Art. 9(1), (2): who must be informed, consulted and given access. -/
inductive Interested where
  /-- Art. 9(1): all interested parties are informed. -/
  | interestedParty
  /-- Art. 9(1): stakeholders, authorities and the public concerned are consulted. -/
  | stakeholderOrAuthority
  | publicConcerned
  deriving DecidableEq, Repr

/-- Art. 9(1): consultation, and not only information, is due. -/
def Interested.mustBeConsulted : Interested → Bool
  | .interestedParty => false
  | _ => true

/-- Art. 10(1), (3): instruments used to share data. -/
inductive DataInstrument where
  /-- Tools available under the Integrated Maritime Policy. -/
  | integratedMaritimePolicy
  /-- Tools of Directive 2007/2/EC (Inspire). -/
  | inspire
  /-- Tools of other relevant Union policies. -/
  | otherUnionPolicy
  deriving DecidableEq, Repr

/-- Art. 10(1) to (3): the use and sharing of data: best available data, sharing organised, and
    relevant existing instruments used. -/
def art10Ok (bestAvailable sharingOrganised : Bool) (kinds : List DataKind)
    (relevant used : List DataInstrument) : Bool :=
  dataOk bestAvailable sharingOrganised kinds && relevant.all used.contains

/-- Art. 11(1): the cooperation between Member States bordering marine waters, in the planning and
    management process. -/
structure Cooperation where
  channels : List Channel
  /-- Aim: coherent and coordinated plans across the marine region concerned. -/
  coherenceAcrossRegion : Bool
  /-- Transnational issues taken into account. -/
  transnationalIssues : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1), (2): the duty to cooperate is met. -/
def Cooperation.ok (c : Cooperation) (bordersMarineWaters : Bool) : Bool :=
  !bordersMarineWaters ||
    (cooperationOk true c.channels && c.coherenceAcrossRegion && c.transnationalIssues)

/-- Art. 11(1): a Member State without marine waters owes nothing here. -/
theorem no_marine_waters (c : Cooperation) : c.ok false = true := rfl

/-- Art. 12: the efforts towards third countries in the marine region. -/
structure ThirdCountryEffort where
  /-- Cooperation is possible. -/
  possible : Bool
  /-- The Member State endeavoured to cooperate. -/
  endeavoured : Bool
  /-- In accordance with international law and conventions. -/
  lawful : Bool
  /-- Existing forums or regional cooperation used (an example, not a requirement). -/
  existingForum : Bool
  /-- The third country accepted. -/
  accepted : Bool
  deriving DecidableEq, Repr

/-- Art. 12: the duty of best efforts is met; success is not required. -/
def ThirdCountryEffort.ok (t : ThirdCountryEffort) : Bool :=
  !thirdCountryDuty t.possible || (t.endeavoured && t.lawful)

/-- Art. 12: the refusal of the third country is not a breach. -/
theorem refusal_is_no_breach (t : ThirdCountryEffort) :
    ({ t with accepted := false } : ThirdCountryEffort).ok = t.ok := rfl

/-! ## Transposition and addressees (Arts. 15, 17) -/

/-- Art. 15(1): the formalities of transposition. -/
structure Formalities where
  inForceOn : Date
  /-- Commission informed immediately. -/
  commissionInformed : Bool
  /-- Reference to the Directive in the measures or on their official publication. -/
  containsReference : Bool
  deriving DecidableEq, Repr

/-- Art. 15(1), (4): the formalities are fulfilled, or not due from a landlocked State. -/
def Formalities.ok (f : Formalities) (landlocked : Bool) : Bool :=
  !mustTransposeAndImplement landlocked ||
    (decide (f.inForceOn ≤ transpositionDeadline) && f.commissionInformed && f.containsReference)

/-- Art. 17: the addressees. -/
inductive Person where
  | memberState (landlocked : Bool)
  | individual
  deriving DecidableEq, Repr

/-- Art. 17: the Directive is addressed to the Member States, landlocked ones included. -/
def Person.addressee : Person → Bool
  | .memberState _ => true
  | .individual => false

/-- Arts. 15(4) and 17: a landlocked State is an addressee without a duty to transpose. -/
theorem landlocked_addressee :
    (Person.memberState true).addressee = true ∧ mustTransposeAndImplement true = false := by decide

/-! ## Concrete cases -/

/-- A planning which fulfils Arts. 4 to 8. -/
def fullPlanning : Planning :=
  { implemented := true, considerations := ⟨true, true, true, true, true, true, true⟩,
    objectives := mandatoryObjectives, process := fullProcess, plan := ⟨true, true, allUses⟩ }

#guard fullPlanning.compliant
#guard !{ fullPlanning with objectives := [.energyAtSea] }.compliant
/-- A wind farm and a fishing area in the same zone, and a cable elsewhere. -/
def placements : List Placement :=
  [⟨.energyAndExtractionInstallations, 1, 2026, 2050⟩, ⟨.fishing, 1, 2020, 2030⟩,
   ⟨.cablesAndPipelines, 2, 2026, 2050⟩]

#guard (interactions placements).length == 1
#guard !interactionsConsidered placements []
#guard art7Ok false true true true
#guard !art7Ok true false false false
#guard Cooperation.ok ⟨[.regionalStructure], true, true⟩ true
#guard !Cooperation.ok ⟨[], true, true⟩ true
#guard !Formalities.ok ⟨⟨2016, 9, 19⟩, true, true⟩ false
#guard Formalities.ok ⟨⟨2030, 1, 1⟩, false, false⟩ true

end EuLaw.Environment.MaritimeSpatialPlanning
