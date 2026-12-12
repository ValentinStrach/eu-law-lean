import EuLawLean.Social.PostingOfWorkers

/-!
# Directive (EU) 2020/1057, posting of road transport drivers

Source as of 12 December 2026: [OJ L 249, 31.7.2020, p. 49](https://eur-lex.europa.eu/eli/dir/2020/1057/oj/eng),
CELEX 32020L1057. CELLAR lists no subsequent amendment. The corrigendum concerns Hungarian.
See [Joined Cases C-541/20 to C-555/20](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62020CJ0541),
paras. 1317 to 1329 and 1336, for bilateral transport, cross trade and the link to a host State.
The Court's partial annulment concerning the return of vehicles does not remove these rules.

Assess one driver's services in each host separately. A bilateral contract, an additional
activity and a cabotage operation are distinct services. A non-exempt additional service
does not by itself convert the bilateral service into a posting. The model uses the
[Commission guidance on goods, questions 3 to 5](https://transport.ec.europa.eu/system/files/2022-03/guidance-on-posting-of-drivers-transport-of-goods_en.pdf)
for the ordering of additional operations. This is guidance, not a binding source.

Operator establishment, transport contracts, the legal classification of domestic services
as cabotage, the actual route, covered international passenger carriage, the existence of
a local excursion and any sufficient link outside the cases modelled are factual or legal
inputs. The model is for EU host States. EEA extensions, empty journeys, vehicle access to
the market, equipment offences and national pay rates are outside scope. Use DriverControls
for administrative requirements and the enforcement provisions.
-/

namespace EuLaw.Social.PostingDrivers

open EuLaw.Time
open EuLaw.Social.PostingOfWorkers (MemberState Situation DriverOperation)

/-- Art. 10. The day after publication on 31 July 2020. -/
def entryIntoForce : Date := (Date.mk 2020 7 31).addDays 1

/-- Art. 9(1). Same date as the application of the revised posting rules to road transport. -/
def application : Date := PostingOfWorkers.roadTransportApplication

/-- Art. 1(3), fifth subparagraph, and Art. 1(4), fourth subparagraph. Date for first
registrations under Regulation 165/2014 Art. 8(1), fourth subparagraph, read with
[Implementing Regulation 2021/1228, Art. 2](https://eur-lex.europa.eu/eli/reg_impl/2021/1228/oj/eng).
This date is used for the additional-activity exemptions irrespective of vehicle age. -/
def smartFrom : Date := ⟨2023, 8, 21⟩

/-- Art. 1(2). The shared type also contains four States outside the EU. -/
def eu : MemberState → Bool
  | .IS | .LI | .NO | .CH => false
  | _ => true

/-- Art. 1(2), Art. 9(1). Only an employed driver under a cross-border service contract
in point (a) of Directive 96/71/EC Art. 1(3) uses this special regime. An intra-group or
agency posting can still be subject to the general law. -/
def driverScope (s : Situation) (establishment : MemberState) (onDay : Date) : Bool :=
  eu establishment && eu s.host && establishment != s.host && s.establishedInMemberState &&
    s.employmentRelationship && !s.merchantNavySeagoing && s.measure == .serviceContract &&
    decide (application ≤ onDay)

/-- Art. 1(3) and (4). A country on the route. Use distinct codes for different third
countries and the shared MemberState type for EU countries. -/
inductive Country where
  | state (s : MemberState)
  | third (code : String)
  deriving DecidableEq, Repr

/-- Art. 1(3) to (7). The origin and destination of a consignment or passenger group,
not merely the start and end of the vehicle's tour. -/
structure Leg where
  origin : Country
  destination : Country
  deriving DecidableEq, Repr

/-- Art. 1(3) and (4)(a)-(b). The undertaking's State of establishment is one endpoint,
and the other endpoint may be a third country. -/
def Leg.bilateral (l : Leg) (home : MemberState) : Bool :=
  l.origin != l.destination && (l.origin == .state home || l.destination == .state home)

/-- Art. 1(5) and (7), recital 13. Evaluate in a State actually visited. If neither
endpoint is there, the leg alone involves no loading or unloading there. The domestic
case requires a legal finding of cabotage under Regulation 1072/2009 or 1073/2009.
Unknown domestic cases must not be silently treated as exempt. -/
def Leg.ordinary (l : Leg) (host : MemberState) (cabotage : Bool) : Option DriverOperation :=
  if l.origin != .state host && l.destination != .state host then some .transit
  else if l.origin != l.destination then some .crossTrade
  else if cabotage then some .cabotage else none

/-- Art. 1(3), (5) to (7). Input is a contractual movement of goods. For the initial
or final road leg of a qualifying combined operation, test the road leg itself.
A non-bilateral road leg gets no automatic combined-transport exemption. -/
def goods (home host : MemberState) (l : Leg) (combined cabotage : Bool) :
    Option DriverOperation :=
  if l.origin != .state host && l.destination != .state host then some .transit
  else if l.bilateral home then some (if combined then .combinedRoadLeg else .bilateralGoods)
  else l.ordinary host cabotage

/-- Art. 1(3) and (4). A smart tachograph meeting Regulation 165/2014 Arts. 8 to 10
is required for additional activities from the first-registration cutover. The basic
bilateral service itself is not conditional on this extra test. -/
def additionalAvailable (onDay : Date) (qualifyingSmart : Bool) : Bool :=
  decide (application ≤ onDay) && (decide (onDay < smartFrom) || qualifyingSmart)

/-- Art. 1(3), third and fourth subparagraphs. A paired outward bilateral movement
and the additional loading/unloading activities performed during it, in order.
An activity counts even if it did not itself qualify for exemption. -/
structure Outward where
  leg : Leg
  extras : List Leg
  deriving Repr

/-- Art. 1(3). One additional operation on a bilateral leg, or a maximum of two on
the return after a bilateral outward movement with no additional activity. The caller
pairs the return with its actual preceding outward movement. -/
def allowance (home : MemberState) (main : Leg) (previous : Option Outward) : Nat :=
  if !main.bilateral home then 0
  else if main.destination == .state home && previous.any (fun out =>
      out.leg.bilateral home && out.leg.origin == .state home && out.extras.isEmpty)
    then 2 else 1

/-- Art. 1(3). No unused capacity permits three activities on one leg. -/
theorem allowanceAtMostTwo (home : MemberState) (main : Leg) (previous : Option Outward) :
    allowance home main previous ≤ 2 := by
  unfold allowance
  split
  · decide
  · split <;> decide

/-- Art. 1(3), third to fifth subparagraphs. One list item per additional operation
of loading and/or unloading, in performance order. The list records only activities while
the main bilateral movement is ongoing. The route lists the countries crossed by that
movement. A paired pickup and delivery for one contract counts once. -/
structure FreightRun where
  home : MemberState
  main : Leg
  previous : Option Outward
  route : List Country
  extras : List Leg
  onDay : Date
  qualifyingSmart : Bool
  deriving Repr

/-- Art. 1(3), (5) and (7). Assess the additional operation at a zero-based index
for one host. No skipping earlier operations. Domestic cabotage cannot consume an
exemption. Transit through an intermediate State remains distinct. If a separate
contract itself has the establishment as endpoint, use goods on that contract instead. -/
def FreightRun.classify (r : FreightRun) (host : MemberState) (index : Nat)
    (cabotage : Bool) : Option DriverOperation := do
  let extra ← r.extras[index]?
  guard (!extra.bilateral r.home && r.route.contains extra.origin &&
    r.route.contains extra.destination)
  let op ← extra.ordinary host cabotage
  if op == .crossTrade && index < allowance r.home r.main r.previous &&
      additionalAvailable r.onDay r.qualifyingSmart then
    return .bilateralGoods
  return op

/-- Art. 1(3), (5) and (7). Cabotage is not eligible even on an otherwise exempt leg. -/
theorem domesticIsNeverAdditional (r : FreightRun) (host : MemberState) (i : Nat)
    (h : r.extras[i]? = some ⟨.state host, .state host⟩) :
    r.classify host i true ≠ some .bilateralGoods := by
  simp [FreightRun.classify, h, Leg.bilateral, Leg.ordinary, guard]
  split <;> intro bad <;> cases bad

/-- Art. 1(4)(a) to (c). International occasional or regular services. The excursion
alternative requires compliance with Regulation 1073/2009 and a pickup and final
drop-off in the State of establishment. -/
def passengerBilateral (home : MemberState) (main : Leg) (qualifyingExcursion : Bool) : Bool :=
  main.bilateral home || (qualifyingExcursion && main.origin == .state home &&
    main.destination == .state home)

/-- Art. 1(4), third and fourth subparagraphs. Supply counts for one direction and
start again on the return. The domestic-service finding covers an offer between two
locations within a crossed Member State, even where nobody took up the offer. -/
def passengerExtras (onDay : Date) (qualifyingSmart bilateral allInCrossedCountries
    offersDomestic : Bool) (pickups dropoffs : Nat) : Bool :=
  bilateral && allInCrossedCountries && !offersDomestic && additionalAvailable onDay qualifyingSmart &&
    decide (0 < pickups + dropoffs ∧ pickups ≤ 1 ∧ dropoffs ≤ 1)

/-- Art. 1(4). The two-activity return allowance for goods does not apply to passenger
pickups, even if none was made on the outward journey. -/
theorem noSecondPickup (d : Date) (smart bilateral crossed domestic : Bool) (p q : Nat)
    (h : 1 < p) : passengerExtras d smart bilateral crossed domestic p q = false := by
  simp [passengerExtras, Nat.not_le.mpr h]

/-- Art. 1(5), recital 11. Ordinary breaks, fuel and rest stops alone do not turn
transit into a posting. A negative result still requires classifying the service. -/
def transit (passingThrough loads unloads pickups dropoffs : Bool) : Bool :=
  passingThrough && !(loads || unloads || pickups || dropoffs)

/-- Art. 1(2) to (7). Connect a host-specific operation to the existing model of
Directive 96/71/EC. Art. 1(7) expressly deems cabotage a posting. No result outside
this specific regime. Supply the actual start for
the situation and a day of the operation, and assess each host separately. -/
def posted (s : Situation) (home : MemberState) (onDay : Date) (op : DriverOperation) :
    Option Bool :=
  if !driverScope s home onDay then none
  else if op == .cabotage then some true
  else some ({s with driver := some op}.inScope onDay)

/-- Art. 1(8). On leaving the host in international carriage, end the posting for
the long-term posting test. Under the existing model, cabotage alone is not such an
exit. Input is a posting to which the specific rules apply from its start. -/
def endAtExit (s : Situation) (exitDay : Date) : Option Situation :=
  if s.inScope s.start && s.noCumulation && decide (s.start ≤ exitDay ∧ exitDay ≤ s.lastDay) then
    some {s with lastDay := exitDay}
  else none

/-- Art. 1(8). The special non-cumulation is limited to Art. 3(1a) of Directive
96/71/EC. Preserve the underlying days for Art. 3(6) and other independent tests. -/
theorem exitPreservesHistory (s t : Situation) (d : Date) (h : endAtExit s d = some t) :
    t.countedPrior = 0 ∧ t.priorDays = s.priorDays ∧ t.lastDay = d := by
  unfold endAtExit at h
  split at h
  · rename_i ok
    cases h
    simp only [Bool.and_eq_true] at ok
    have hc := ok.1.2
    refine ⟨?_, rfl, rfl⟩
    change (if s.noCumulation then 0 else s.priorDays) = 0
    simp [hc]
  · contradiction

end EuLaw.Social.PostingDrivers
