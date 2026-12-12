import EuLawLean.Programmes.ERIC

/-!
# Tests for Regulation 723/2009, consolidated 26 December 2013

A fictional distributed materials observatory. Norway and Iceland are assumed to
meet Art. 2(c) on the facts of these examples. The numeric keys are registry entries,
not a list of current programme affiliations. No holidays unless explicitly supplied.
-/

namespace EuLaw.Programmes.ERIC.Tests

open EuLaw.Institutions EuLaw.Time

/-! ## Art. 2(b) and (c), Art. 8 and Art. 9 -/

private def france : Member := .eu .france
private def italy : Member := .eu .italy
private def norway : Member := .third 578
private def iceland : Member := .third 352
private def outside : Member := .third 99
private def institute : Member := .igo 1

private def register (id : Nat) : Association :=
  ⟨id == 578 || id == 352 || id == 99, id == 578 || id == 352⟩

private def founders : List Member := [france, norway, iceland]

#guard category register norway == .associated
#guard category register outside == .otherThird
#guard category (fun _ => ⟨false, true⟩) norway == .otherThird
#guard !qualifies register institute

-- One EU country and two associated countries suffice. The former three-EU rule would fail.
example : Composition register founders := by decide
example : Composition register [italy, norway, france] := by decide
example : Composition register [italy, .eu .spain, france] := by decide
example : ¬Composition register [france, norway] := by decide
example : ¬Composition register [france, norway, norway] := by decide
example : ¬Composition register [france, france, iceland, norway] := by decide
example : ¬Composition register [france, norway, outside, institute] := by decide
example : ¬Composition (fun _ => ⟨true, true⟩) [norway, iceland, outside] := by decide

private def pledges : Undertakings := ⟨true, true, true, true⟩

private def observatory : Consortium where
  register := register
  members := founders
  weight := fun _ => 1
  host := france
  name := "Materials Observatory ERIC"
  delegates := fun m => if m == france then [⟨true, false, true⟩, ⟨false, true, true⟩] else []
  undertakings := fun _ => pledges

#guard observatory.foundersOK
#guard ({ observatory with host := norway } : Consortium).seatAndName
#guard !({ observatory with host := italy } : Consortium).seatAndName
#guard !({ observatory with members := outside :: founders, host := outside } : Consortium).seatAndName
#guard !({ observatory with name := "GENERIC" } : Consortium).seatAndName
#guard ({ observatory with name := "Observatory-ERIC" } : Consortium).seatAndName
#guard !representationOK norway [⟨false, false, true⟩]
#guard !representationOK france [⟨true, true, false⟩]
#guard !representationOK institute [⟨true, true, true⟩]

-- Art. 9(5) and (6). The same recognition, without equivalence, works only for the IGO.
private def recognitionOnly : Undertakings := ⟨true, true, false, false⟩
#guard undertakingsMet institute recognitionOnly
#guard !undertakingsMet institute { pledges with acceptsApplicableRules := false }
#guard !undertakingsMet norway recognitionOnly
#guard !undertakingsMet outside { pledges with equivalentProcurement := false }
#guard canJoin observatory italy (.member true true false)
#guard !canJoin observatory italy (.member true false true)
#guard !canJoin observatory norway (.member true true true)
#guard canJoin observatory italy (.observer true 0)
#guard !canJoin observatory italy (.observer true 1)
#guard !canJoin observatory outside (.member true true false)
#guard canJoin observatory outside (.member true false true)
#guard !canJoin observatory institute (.member false true true)
#guard canJoin observatory institute (.member true false true)

-- Art. 9(3). A headcount of three out of four cannot cure an exact tie in rights.
private def allocation (extra : Nat) (m : Member) : Nat :=
  if m == institute then extra else 1

#guard jointMajority register (allocation 2) (institute :: founders)
#guard !jointMajority register (allocation 3) (institute :: founders)
#guard !jointMajority register (allocation 4) (institute :: founders)
#guard !jointMajority register (fun _ => 0) founders
#guard !({ observatory with members := institute :: founders, weight := allocation 3 } :
    Consortium).foundersOK

-- The second majority counts only EU member countries, even if a single State holds most rights.
private def franceOnly (s : MemberState) : Bool := s == .france
#guard amendmentConsent france founders franceOnly
#guard !amendmentConsent france founders (fun _ => false)
#guard !amendmentConsent france (italy :: founders) franceOnly
#guard amendmentConsent france (italy :: founders) (fun _ => true)
#guard amendmentConsent norway (italy :: founders) (fun _ => false)

/-! ## Art. 3 to Art. 6 and Art. 12 -/

private def microscopy : Service := ⟨true, true, some 9000, 10000, 500, 9000⟩
private def operatingPlan : Task := ⟨true, true, true, false, [microscopy]⟩
private def proposal : Infrastructure :=
  ⟨true, true, true, true, true, false, true, true, true, true⟩
private def governance : Governance := ⟨true, true, true, .board true⟩

#guard operatingPlan.complies
#guard !({ operatingPlan with jeopardisesTask := true } : Task).complies
#guard !({ operatingPlan with limitedInAggregate := false } : Task).complies
#guard !({ operatingPlan with services := [{ microscopy with market := none }] } : Task).complies
#guard ({ operatingPlan with
  services := [{ microscopy with market := none, charged := 10500 }] } : Task).complies
#guard !({ operatingPlan with
  services := [{ microscopy with separateCostsAndRevenues := false }] } : Task).complies
#guard proposal.meets
#guard !({ proposal with mobilityResearchers := false } : Infrastructure).meets
#guard !({ proposal with accessAssociated := false } : Infrastructure).meets
#guard !({ governance with executive := .board false } : Governance).valid
#guard ({ governance with executive := .director } : Governance).valid
#guard proposedStatutes (fun t => t != .decommissioning) false governance
#guard !proposedStatutes (fun t => t != .decommissioning) true governance
#guard !proposedStatutes (fun t => t != .dataPolicy) false governance

private def file : Application where
  consortium := observatory
  task := operatingPlan
  infrastructure := proposal
  written := true
  officialLanguage := true
  request := true
  statutes := some (fun _ => true)
  governance := governance
  decommissioningRelevant := false
  description := true
  declaration := some ⟨france, true, true, true⟩
  exemptionAgreement := true
  otherRequirements := true

private def reviewed : Assessment := ⟨true, true, true, true, true, true⟩

#guard draft file reviewed == some .setUp
#guard draft file { reviewed with independentViewsObtained := false } == none
#guard draft file { reviewed with resultCommunicated := false } == none
#guard draft file { reviewed with invitedToCompleteOrAmend := false } == none
#guard draft { file with declaration := none } reviewed == some .reject
#guard draft { file with declaration := some ⟨france, true, false, true⟩ } reviewed == some .reject
#guard draft { file with exemptionAgreement := false } reviewed == some .reject
#guard draft { file with statutes := none } reviewed == some .reject
#guard draft { file with officialLanguage := false } reviewed == some .reject
#guard draft { file with infrastructure := { proposal with optimisation := false } } reviewed ==
  some .reject
#guard draft { file with consortium := { observatory with members := [france, norway, norway] } }
  reviewed == some .reject

-- Art. 5(1)(d), Art. 8(1), Art. 9(6). The French declaration does not follow a change of seat.
private def hostedAbroad : Application :=
  { file with consortium := { observatory with host := norway } }
#guard draft hostedAbroad reviewed == some .reject
#guard draft { hostedAbroad with declaration := some ⟨norway, true, true, true⟩ } reviewed ==
  some .setUp
#guard draft { hostedAbroad with
  declaration := some ⟨norway, true, true, true⟩
  consortium := { hostedAbroad.consortium with undertakings := fun _ => recognitionOnly } }
  reviewed == some .reject

/-! ## Art. 6, Art. 7(1), Art. 16(3) and Art. 20 -/

-- Fourteen of 27 oppose the draft. That is a simple majority, below the qualified one.
private def divided (s : MemberState) : Vote :=
  if (allStates.take 14).contains s then .against else .abstain

#guard committeeOutcome population2026 (fun _ => .inFavour) == .mustAdopt
#guard committeeOutcome population2026 (fun _ => .against) == .cannotAdopt
#guard committeeOutcome population2026 divided == .mayAdopt
#guard decideDraft (draft file reviewed) (committeeOutcome population2026 divided) false == none
#guard decideDraft (draft file reviewed) (committeeOutcome population2026 divided) true == some .setUp
#guard decideDraft (draft file reviewed) .cannotAdopt true == none
#guard formalities .reject true true false []
#guard !formalities .reject true false true essentials
#guard !formalities .setUp false true true essentials
#guard !formalities .setUp true true false essentials
#guard !formalities .setUp true false true (essentials.erase .procurement)
#guard formalities .setUp true false true essentials

private def effective : Date := ⟨2026, 6, 3⟩
private def endNotice : Date := ⟨2035, 1, 15⟩
#guard !hasPersonality .reject effective none effective
#guard !hasPersonality .setUp effective none ⟨2026, 6, 2⟩
#guard hasPersonality .setUp effective none effective
#guard hasPersonality .setUp effective (some endNotice) ⟨2035, 1, 14⟩
#guard !hasPersonality .setUp effective (some endNotice) endNotice

/-! ## Art. 9(3), Art. 10 and Art. 11 -/

private def sent : Date := ⟨2026, 6, 15⟩
private def lastDay : Date := ⟨2026, 8, 14⟩
private def change : Amendment where
  changed := [.dataPolicy]
  adopted := effective
  submitted := sent
  effect := ⟨2026, 8, 15⟩
  textWithDate := true
  consolidatedStatutes := true
  internalProcedure := true
  agrees := franceOnly
  response := .silence

-- The tenth day is Saturday 13 June. Monday is timely. A local holiday can move it again.
#guard tenDayLimit [] effective == sent.toDays
#guard tenDayLimit [sent] effective == (Date.mk 2026 6 16).toDays
#guard objectionLimit [] sent == lastDay.toDays
#guard change.complies observatory []
#guard !change.complies observatory [lastDay]
#guard !({ change with effect := lastDay } : Amendment).complies observatory []
#guard !({ change with submitted := ⟨2026, 6, 16⟩, effect := ⟨2026, 9, 1⟩ } :
    Amendment).complies observatory []
#guard !({ change with consolidatedStatutes := false } : Amendment).complies observatory []
#guard !({ change with agrees := fun _ => false } : Amendment).complies observatory []
#guard ({ change with agrees := fun _ => false } : Amendment).complies
  { observatory with host := norway } []
#guard ({ change with response := .waiver sent, effect := sent } : Amendment).complies observatory []
#guard !({ change with response := .objection lastDay true none } : Amendment).complies observatory []
#guard ({ change with response := .objection lastDay true (some change.effect) } :
    Amendment).complies observatory []

private def mixed : Amendment := { change with changed := [.dataPolicy, .employment] }
#guard !mixed.complies observatory []
#guard !({ mixed with response := .waiver sent } : Amendment).complies observatory []
#guard !({ mixed with response := .approval ⟨2026, 8, 16⟩ } : Amendment).complies observatory []
#guard ({ mixed with response := .approval change.effect } : Amendment).complies observatory []

/-! ## Art. 13(1), Art. 14(2) and (3), Art. 16(2) and (3), Art. 17(1) and Art. 21 -/

#guard balanced [500000, 250000] [735000, 15000]
#guard !balanced [500000, 250000] [735000, 15001]
#guard ceiling 500000 .contributions == some 500000
#guard ceiling 500000 (.fixedExtra 25000) == some 525000
#guard ceiling 500000 .unlimited == none
#guard !liabilityComplies (.fixedExtra 0) true
#guard !liabilityComplies (.fixedExtra 25000) false
#guard liabilityComplies .unlimited false
#guard !windingNotice [] effective sent false
#guard windingNotice [] effective sent true
#guard !windingNotice [] effective ⟨2026, 6, 16⟩ true

private def yearEnd : Date := ⟨2025, 12, 31⟩
#guard reportingLimit [] yearEnd == (Date.mk 2026 6 30).toDays
#guard reportComplies [] yearEnd effective sent ⟨2026, 6, 30⟩ true true
#guard !reportComplies [] yearEnd effective sent ⟨2026, 7, 1⟩ true true
#guard inForce == ⟨2009, 8, 28⟩
#guard reformInForce == ⟨2013, 12, 26⟩

end EuLaw.Programmes.ERIC.Tests
