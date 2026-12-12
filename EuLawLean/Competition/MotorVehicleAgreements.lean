import EuLawLean.Competition.BlockExemptions

/-!
# Motor vehicle block exemption under Regulation (EU) No 461/2010

Source <https://eur-lex.europa.eu/eli/reg/2010/461/2023-05-07/eng>, consolidated
02010R0461-20230507. [Regulation 2023/822](https://eur-lex.europa.eu/eli/reg/2023/822/oj)
extended the period and changed Art. 7.
Arts. 3 and 4 retain the number 330/2010. The Commission explains the replacement by
Regulation 2022/720 from 1 June 2022 in its
[review](https://competition-policy.ec.europa.eu/sectors/manufacturing-basic-industries/review-motor-vehicle-block-exemption-regulation_en).
For severability see the Vertical Guidelines (2022/C 248/01), para 246.
For the one-year transition see Art. 10 of
<https://eur-lex.europa.eu/eli/reg/2022/720/2024-02-11/eng>.

Assess the whole vertical agreement for the relevant activity. Where a contract includes
both new vehicle sales and aftermarkets, the latter assessment must include every Art. 5
clause of the agreement, even when examining an otherwise unobjectionable supply term.
Failure to qualify does not determine an infringement. Earlier exemption conditions, indirect control and the object of a
restriction, including effects of combinations of terms under the parties' control, are
legal findings. The Art. 6 measure is assumed still effective for the day in question.
-/

namespace EuLaw.Competition.BlockExemptions.MotorVehicle

open EuLaw.Time

/-- Art. 1(1)(a) and (b). Include concerted practices. The level test concerns the
    functions performed for this agreement. -/
structure Arrangement where
  parties : Nat
  agreementOrConcertedPractice : Bool
  differentLevels : Bool
  purchaseSaleOrResaleTerms : Bool
  withinArt101_1 : Bool
  deriving Repr

/-- Art. 1(1)(a), (b) and Art. 4, second paragraph. -/
def Arrangement.verticalRestraint (a : Arrangement) : Bool :=
  decide (2 ≤ a.parties) && a.agreementOrConcertedPractice && a.differentLevels &&
    a.purchaseSaleOrResaleTerms && a.withinArt101_1

/-- Art. 1(2)(a). Direct or indirect rights, including a joint exercise where applicable.
    Voting and board counts refer to the relevant totals, with no percentage rounding. -/
structure Powers where
  votes : Nat
  totalVotes : Nat
  appointments : Nat
  boardSize : Nat
  mayManageAffairs : Bool
  deriving Repr

/-- Art. 1(2)(a)(i) to (iii). A right to manage can suffice without majority ownership. -/
def Powers.controls (p : Powers) : Bool :=
  decide (p.totalVotes < 2 * p.votes) || decide (p.boardSize < 2 * p.appointments) ||
    p.mayManageAffairs

/-- Art. 1(2)(a) to (e). Each alternative records the identified parties to a link.
    Under (d) the holders are the party with one or more connected entities or at least
    two such entities. Under (e) they are the parties or their connected undertakings
    jointly, possibly with third parties. -/
inductive Link where
  | downstream (byParty : Powers)
  | upstream (overParty : Powers)
  | commonParent (overParty overCandidate : Powers)
  | jointGroup (joint : Powers)
  | jointlyHeld (joint : Powers)
  deriving Repr

/-- Art. 1(2). Include an undertaking when any one link establishes the specified powers. -/
def connected (links : List Link) : Bool :=
  links.any fun
    | .downstream p | .upstream p | .jointGroup p | .jointlyHeld p => p.controls
    | .commonParent p q => p.controls && q.controls

/-- Art. 1(1)(g). Purpose, propulsion and number of road wheels are cumulative. -/
structure Vehicle where
  selfPropelled : Bool
  intendedForPublicRoads : Bool
  roadWheels : Nat
  deriving Repr

/-- Art. 1(1)(g). A three-wheeler can qualify. -/
def Vehicle.inScope (v : Vehicle) : Bool :=
  v.selfPropelled && v.intendedForPublicRoads && decide (3 ≤ v.roadWheels)

/-- Art. 1(1)(h). The first two cases describe goods installed in or on the vehicle
    and goods such as necessary lubricants. Fuel is classified separately. -/
inductive Goods where
  | replacement | necessaryConsumable | fuel | repairTool | diagnostic | otherEquipment | unrelated
  deriving DecidableEq, Repr

/-- Art. 1(1)(h). Fuel remains outside the spare parts definition even when necessary. -/
def Goods.sparePart (g : Goods) : Bool :=
  g == .replacement || g == .necessaryConsumable

/-- Art. 1(1)(c) to (f). Membership is specific to the supplier of the vehicles serviced
    or for which the parts are distributed. Use separate lists for each of the two roles. -/
structure Operator where
  repairNetworks : List Nat
  distributionNetworks : List Nat
  deriving Repr

/-- Art. 1(1)(c) to (f) and Art. 5(b). For a professional recipient its activity
    establishes its role. Network membership determines its status in that role. -/
inductive Customer where
  | repairer (operator : Operator)
  | distributor (operator : Operator)
  | endUser
  | other
  deriving Repr

/-- Art. 1(1)(c) to (f). Classification for the particular supplier. -/
inductive Status where
  | authorisedRepairer | independentRepairer | authorisedDistributor | independentDistributor
  | endUser | other
  deriving DecidableEq, Repr

/-- Art. 1(1)(c) to (f). Authorisation for another make is immaterial. -/
def Customer.status (c : Customer) (supplier : Nat) : Status :=
  match c with
  | .repairer op =>
    if op.repairNetworks.contains supplier then .authorisedRepairer else .independentRepairer
  | .distributor op =>
    if op.distributionNetworks.contains supplier then .authorisedDistributor
    else .independentDistributor
  | .endUser => .endUser
  | .other => .other

/-- Art. 1(1)(i). The supplier selects distributors by specified criteria. The
    distributors undertake to refrain from unauthorised resale in the reserved territory. -/
structure Distribution where
  onlySelectedByCriteria : Bool
  noSalesToUnauthorisedInTerritory : Bool
  deriving Repr

/-- Art. 1(1)(i). Both commitments establish a selective distribution system. -/
def Distribution.selective (d : Distribution) : Bool :=
  d.onlySelectedByCriteria && d.noSalesToUnauthorisedInTerritory

/-- Art. 5. Each entry describes an actual object restriction, direct or indirect.
    In (b) and (c) the supplier and the vehicle manufacturer must have agreed it.
    The logo case concerns the ability to mark effectively and visibly. -/
inductive Clause where
  | memberSaleBan (system : Distribution) (sellerIsMember : Bool) (goods : Goods)
      (recipient : Customer) (forRepairOrMaintenance : Bool)
  | supplierSaleBan (agreedWithManufacturer : Bool) (goods : Goods) (recipient : Customer)
  | markBan (agreedWithManufacturer suppliesForInitialAssembly
      coversSuppliedComponentsOrSpares : Bool)
  deriving Repr

/-- Art. 5(a) to (c). Return the applicable ground for losing the exemption, if any.
    A clause outside this list still faces the general vertical rules. -/
def Clause.ground (supplier : Nat) : Clause → Option Restriction
  | .memberSaleBan system member g c used =>
    if system.selective && member && g.sparePart && c.status supplier == .independentRepairer && used
    then some .sparePartsToIndependentRepairers else none
  | .supplierSaleBan agreed g c =>
    let covered := g.sparePart || g == .repairTool || g == .diagnostic || g == .otherEquipment
    if agreed && covered && c.status supplier != .other then some .partsSupplierSales else none
  | .markBan agreed initial target =>
    if agreed && initial && target then some .componentLogo else none

/-- Art. 5(b). Even an authorised repairer is a protected outlet for a diagnostic supplier. -/
theorem diagnostic_outlet (s : Nat) (op : Operator) :
    Clause.ground s (.supplierSaleBan true .diagnostic (.repairer op)) =
      some .partsSupplierSales := by
  simp [Clause.ground, Customer.status, Goods.sparePart]
  split <;> decide

/-- Art. 5(a). A member's ban on supplying a repairer authorised by the same supplier
    does not establish this particular ground. -/
theorem same_network (s : Nat) (op : Operator) (h : s ∈ op.repairNetworks)
    (d : Distribution) (g : Goods) :
    Clause.ground s (.memberSaleBan d true g (.repairer op) true) = none := by
  simp [Clause.ground, Customer.status, h]

/-- Art. 6 and Art. 1a of Regulation 19/65/EEC. Check a Commission regulation for the
    given market and specified restraints. Coverage is in basis points. -/
structure Disapplication where
  parallelCoverage : Nat
  adopted : Date
  appliesFrom : Date
  sameMarketAndSpecifiedRestraints : Bool
  deriving Repr

/-- Art. 6. The Commission must act by regulation. Check both the strict coverage
    threshold and the six-month interval using the enabling act model. -/
def Disapplication.effective (r : Disapplication) (day : Date) : Bool :=
  r.sameMarketAndSpecifiedRestraints && disapplicationLawful r.parallelCoverage r.adopted r.appliesFrom &&
    decide (r.appliesFrom ≤ day)

/-- Arts. 2 to 4. A sale of a used vehicle alone is outside the routes modelled here. -/
inductive Subject where
  | newVehicle | spareParts (goods : Goods) | repairOrMaintenance | other
  deriving Repr

/-- Arts. 1 to 6. The parties' facts and the general vertical conditions supplied in
    `terms` include connected undertakings.
    Eligibility under 1400/2002 is supplied for new vehicles in the Art. 2 period.
    For the Art. 4 reference to the general conditions, this Regulation itself is not
    the disqualifying other BER in Art. 2(7) of Regulation 2022/720. -/
structure Case where
  vertical : Arrangement
  vehicle : Vehicle
  supplier : Nat
  subject : Subject
  terms : Aftermarket
  newVehicleMet1400 : Bool := false
  /-- Arts. 4 and 5. All relevant clauses of the agreement, including those affecting
      other sales or services. Supply an explicit empty list if there are none. -/
  agreementClauses : List Clause
  regulation : Option Disapplication := none
  deriving Repr

/-- Arts. 2, 3, 4 and 8. Separate the routes from their substantive conditions. -/
inductive Route where
  | outside | newVehicle1400 | newVehicleGeneral | aftermarket
  deriving DecidableEq, Repr

/-- Arts. 1 to 4 and 8. This decision covers only the period of Regulation 461/2010.
    A result outside it says nothing about a general block exemption on another basis. -/
def Case.route (c : Case) (day : Date) : Route :=
  if !BER.mvber461_2010.inForce day || !c.vertical.verticalRestraint || !c.vehicle.inScope then
    .outside
  else match c.subject with
    | .newVehicle => if newVehiclesUnderGeneralVBER day then .newVehicleGeneral else .newVehicle1400
    | .spareParts g => if g.sparePart then .aftermarket else .outside
    | .repairOrMaintenance => .aftermarket
    | .other => .outside

/-- Arts. 2 to 6. This result is for the agreement after severance of any separable
    excluded obligations, never an individual excluded obligation. The historical continuation and aftermarket exemption are under this
    Regulation. Art. 3 instead refers new vehicles to the general block exemption, whose
    own measures must be reflected in the general findings. -/
def Case.covered (c : Case) (day : Date) : Bool :=
  let applicable := !(c.regulation.any (·.effective day))
  match c.route day with
  | .outside => false
  | .newVehicle1400 => applicable && c.newVehicleMet1400
  | .newVehicleGeneral => c.terms.generalConditions day
  | .aftermarket => applicable && c.terms.exemptOn day &&
      (c.agreementClauses.filterMap (Clause.ground c.supplier)).isEmpty

/-- Art. 4 and Regulation 2022/720 Art. 5. Which particular obligations retain the
    exemption after the general transition? Earlier regimes require historical evidence
    for the individual clause, outside this query. The empty list means no listed
    obligation is covered under this Regulation. -/
def Case.coveredObligations (c : Case) (day : Date) : Option (List Vertical.Obligation) :=
  if day < (⟨2023, 6, 1⟩ : Date) then none
  else if c.covered day then some c.terms.vber.exemptObligations else some []

/-- Art. 4 and Regulation 2022/720 Art. 5. Even when the remainder is exempt, an
    excluded obligation never appears among the individually protected terms. -/
theorem excluded_not_covered (c : Case) (day : Date) (os : List Vertical.Obligation)
    (h : c.coveredObligations day = some os) (o : Vertical.Obligation) (he : o.excluded = true) :
    o ∉ os := by
  unfold Case.coveredObligations at h
  split at h
  · contradiction
  split at h
  · cases h
    simp [Vertical.Agreement.exemptObligations, he]
  · cases h
    simp

/-- Art. 5. Any one of the classified aftermarket grounds removes the exemption. -/
theorem ground_blocks (c : Case) (day : Date) (hr : c.route day = .aftermarket)
    (cl : Clause) (g : Restriction) (h : cl ∈ c.agreementClauses)
    (hg : Clause.ground c.supplier cl = some g) : c.covered day = false := by
  have hm : g ∈ c.agreementClauses.filterMap (Clause.ground c.supplier) :=
    List.mem_filterMap.mpr ⟨cl, h, hg⟩
  have hn : c.agreementClauses.filterMap (Clause.ground c.supplier) ≠ [] :=
    List.ne_nil_of_mem hm
  simp [Case.covered, hr, hn]

/-- Arts. 4 to 6. Failure of the general exemption test rules out the aftermarket
    exemption independently of the clauses, network measure or old new-vehicle facts. -/
theorem aftermarket_requires_general (c : Case) (day : Date)
    (hr : c.route day = .aftermarket) (h : c.covered day = true) :
    c.terms.generalConditions day = true := by
  simp [Case.covered, hr, Aftermarket.exemptOn] at h
  exact h.1.2.1.2

/-- Art. 8. Outside the validity period no case qualifies under this Regulation. -/
theorem outside_period (c : Case) (day : Date) (h : BER.mvber461_2010.inForce day = false) :
    c.covered day = false := by
  simp [Case.covered, Case.route, h]

/-- Art. 7 as replaced by Regulation 2023/822. Monitoring is a separate duty and the
    evaluation must be completed strictly before 31 May 2028. -/
def reviewCompliant (monitored : Bool) (evaluationCompleted : Option Date) : Bool :=
  monitored && evaluationCompleted.any fun d =>
    decide (BER.mvber461_2010.start ≤ d) && decide (d < BER.mvber461_2010.lastDay)

/-- Arts. 7 and 8. Evaluation on the final day of validity is already late. -/
theorem evaluation_on_expiry_late (monitored : Bool) :
    reviewCompliant monitored (some BER.mvber461_2010.lastDay) = false := by
  cases monitored <;> decide

end EuLaw.Competition.BlockExemptions.MotorVehicle
