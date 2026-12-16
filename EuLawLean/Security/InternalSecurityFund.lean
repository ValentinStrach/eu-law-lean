import EuLawLean.Time.Calendar

/-!
# Internal Security Fund, police cooperation: Regulation (EU) No 513/2014

Source: Regulation (EU) No 513/2014 of the European Parliament and of the Council of 16 April
2014 establishing, as part of the Internal Security Fund, the instrument for financial support
for police cooperation, preventing and combating crime, and crisis management and repealing
Council Decision 2007/125/JHA, OJ L 150, 20.5.2014, p. 93, ELI
<http://data.europa.eu/eli/reg/2014/513/oj>, original text 32014R0513 (never consolidated),
retrieved from CELLAR.

The Instrument finances police cooperation, crime prevention and crisis management from 2014 to
2020, with national programmes under shared management and Union actions, technical assistance
and emergency assistance under direct and indirect management.

Checked figures and rules:
* Art. 1: the Instrument is part of the Internal Security Fund, with Regulation 515/2014, for
  1 January 2014 to 31 December 2020; no double funding of the same purpose.
* Art. 3: two specific objectives (crime and coordination; risk and crisis management) and
  seven operational objectives (a) to (g).
* Art. 5(1): EUR 1 004 million; Art. 5(5): EUR 662 million for national programmes and
  EUR 342 million for Union actions, emergency and technical assistance.
* Art. 5(6): each Member State allocates at least 20 % to specific objective (a) and at least
  10 % to objective (b), unless the national programme explains why a lower share does not
  jeopardise the objective.
* Art. 12: Regulation 514/2014 applies.
* Art. 13: Decision 2007/125/JHA is repealed from 1 January 2014.
* Art. 14: automatic decommitment by 31 December 2017 and ex-post evaluation by 31 December
  2015.
* Art. 15: review by 30 June 2020.
* Art. 16: entry into force on the day following publication (OJ, 20 May 2014, so 21 May 2014),
  application from 1 January 2014.

Assumptions:
* Amounts are in millions of euros.
* The reasons of a national programme for a lower share are a Boolean input.

* Art. 2: ten definitions; Art. 4: seven eligible actions in Member States, three in third
  countries; Art. 6: allocation key 30/10/15/10/35 % of EUR 662 million, statistics as at
  30 June 2013; Art. 7: single programme with 515/2014, caps of 8 % for IT maintenance and 8 %
  for third-country actions; Art. 8: Union actions, transnational meaning two Member States or
  one Member State and one third country; Art. 9: EUR 800 000 a year for the Commission, 5 % plus
  EUR 200 000 for a Member State; Art. 10: emergency assistance; Art. 11: delegation for seven
  years from 21 May 2014 with a single three-year tacit extension.

Not modelled: the Annex III national amounts (the allocation key is computed from inputs).
-/

namespace EuLaw.Security.InternalSecurityFund

open EuLaw.Time

/-! ## Purpose and period (Art. 1) -/

/-- Art. 1(1): the period runs from 1 January 2014 to 31 December 2020. -/
def programmeStart : Date := ⟨2014, 1, 1⟩

/-- Art. 1(1): the end of the period. -/
def programmeEnd : Date := ⟨2020, 12, 31⟩

/-- Art. 1(1): the period is not empty. -/
theorem programme_ordered : programmeStart < programmeEnd := by decide

/-- Art. 1(5): an action is funded once, not twice. -/
def noDoubleFunding (otherUnionSupport : Bool) : Bool :=
  !otherUnionSupport

/-- Art. 1(5): no funding with another Union instrument for the same purpose. -/
theorem no_double_funding : noDoubleFunding true = false := rfl

/-! ## Objectives (Art. 3) -/

/-- Art. 3(2): the specific objectives. -/
inductive SpecificObjective where
  /-- (a): crime prevention, cross-border and organised crime, coordination. -/
  | crimeAndCoordination
  /-- (b): risk and crisis management, critical infrastructure. -/
  | riskAndCrisis
  deriving DecidableEq, Repr

/-- Art. 3(2): the two specific objectives. -/
def specificObjectives : List SpecificObjective := [.crimeAndCoordination, .riskAndCrisis]

/-- Art. 3(2): two specific objectives. -/
theorem specificObjectives_length : specificObjectives.length = 2 := rfl

/-- Art. 3(3): the operational objectives. -/
inductive OperationalObjective where
  /-- (a): capability against crime, public-private partnerships, information. -/
  | capability
  /-- (b): coordination, cooperation and exchange of information. -/
  | coordination
  /-- (c): training schemes. -/
  | training
  /-- (d): witnesses and victims, in particular children. -/
  | victims
  /-- (e): critical infrastructure. -/
  | criticalInfrastructure
  /-- (f): early warning and crisis coordination. -/
  | crisisCoordination
  /-- (g): threat and risk assessments. -/
  | riskAssessment
  deriving DecidableEq, Repr

/-- Art. 3(3): the seven operational objectives (a) to (g). -/
def operationalObjectives : List OperationalObjective :=
  [.capability, .coordination, .training, .victims, .criticalInfrastructure,
   .crisisCoordination, .riskAssessment]

/-- Art. 3(3): seven operational objectives. -/
theorem operationalObjectives_length : operationalObjectives.length = 7 := rfl

/-- Art. 3(5): actions respect fundamental rights, the Charter, data protection law and the ECHR. -/
def fundamentalRightsRespected (charter dataProtection echr : Bool) : Bool :=
  charter && dataProtection && echr

/-- Art. 3(5): an action contrary to the Charter is not lawful. -/
theorem charter_needed (d e : Bool) : fundamentalRightsRespected false d e = false := rfl

/-- Art. 3(5): vulnerable persons, in particular children, receive special attention where
    possible. -/
def vulnerableAttention (vulnerablePerson possible addressed : Bool) : Bool :=
  !(vulnerablePerson && possible) || addressed

/-- Art. 3(5): a vulnerable person is not ignored when attention is possible. -/
theorem vulnerable_addressed (h : addressed = false) :
    vulnerableAttention true true addressed = false := by
  simp [vulnerableAttention, h]

/-! ## Resources (Art. 5) -/

/-- Art. 5(1): total resources, in millions of euros. -/
def totalResources : Nat := 1004

/-- Art. 5(5)(a): national programmes. -/
def nationalProgrammesAmount : Nat := 662

/-- Art. 5(5)(b): Union actions, emergency and technical assistance. -/
def unionActionsAmount : Nat := 342

/-- Art. 5(5): the two amounts exhaust the total. -/
theorem resources_add_up : nationalProgrammesAmount + unionActionsAmount = totalResources := by
  decide

/-- Art. 5(6)(a): at least 20 % for specific objective (a). -/
def minShareA : Nat := 20

/-- Art. 5(6)(b): at least 10 % for specific objective (b). -/
def minShareB : Nat := 10

/-- Art. 5(6): the shares are respected, or the national programme explains a lower one. -/
def allocationLawful (shareA shareB : Nat) (explained : Bool) : Bool :=
  (decide (minShareA ≤ shareA) && decide (minShareB ≤ shareB)) || explained

/-- Art. 5(6)(a): 19 % for objective (a) needs an explanation. -/
theorem below_20_needs_explanation : allocationLawful 19 10 false = false := by decide

/-- Art. 5(6)(b): 9 % for objective (b) needs an explanation. -/
theorem below_10_needs_explanation : allocationLawful 20 9 false = false := by decide

/-- Art. 5(6): with an explanation, the minimum may be departed from. -/
theorem explanation_allows_departure : allocationLawful 19 9 true = true := by decide

/-- Art. 5(6): the minima themselves are lawful. -/
theorem minima_lawful : allocationLawful 20 10 false = true := by decide

/-! ## Application and dates (Arts. 12 to 16) -/

/-- Art. 12: Regulation 514/2014 applies. -/
def horizontalRegulationApplies (_ : Bool) : Bool := true

/-- Art. 12: the horizontal rules apply whatever the action. -/
theorem horizontal_always (a b : Bool) : horizontalRegulationApplies a = horizontalRegulationApplies b :=
  rfl

/-- Art. 13: Decision 2007/125/JHA applies only before its repeal. -/
def oldDecisionApplies (repealed : Bool) : Bool :=
  !repealed

/-- Art. 13: after 1 January 2014 the old Decision does not apply. -/
theorem old_decision_repealed : oldDecisionApplies true = false := rfl

/-- Art. 14(3): automatic decommitment by 31 December 2017. -/
def decommitmentDate : Date := ⟨2017, 12, 31⟩

/-- Art. 14(4): ex-post evaluation of the 2007-2013 programme by 31 December 2015. -/
def exPostEvaluationDate : Date := ⟨2015, 12, 31⟩

/-- Art. 15: review by 30 June 2020. -/
def reviewDate : Date := ⟨2020, 6, 30⟩

/-- Art. 14 and 15: the ex-post evaluation comes before the decommitment, and the review before
    the end of the period. -/
theorem dates_ordered : exPostEvaluationDate < decommitmentDate ∧ reviewDate < programmeEnd := by
  decide

/-- OJ publication on 20 May 2014. -/
def published : Date := ⟨2014, 5, 20⟩

/-- Art. 16: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 16: 21 May 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 5, 21⟩ := by decide

/-- Art. 16: the Regulation applies from 1 January 2014, before its entry into force. -/
theorem applies_retroactively : programmeStart < entryIntoForce := by decide

/-! ## Definitions (Art. 2) -/

/-- Art. 2(a) to (j): the defined terms. -/
inductive DefinedTerm where
  | policeCooperation | exchangeOfInformation | crimePrevention | organisedCrime | terrorism
  | riskAndCrisisManagement | preventionAndPreparedness | consequenceManagement
  | criticalInfrastructure | emergencySituation
  deriving DecidableEq, Repr

def definedTerms : List DefinedTerm :=
  [.policeCooperation, .exchangeOfInformation, .crimePrevention, .organisedCrime, .terrorism,
   .riskAndCrisisManagement, .preventionAndPreparedness, .consequenceManagement,
   .criticalInfrastructure, .emergencySituation]

theorem definedTerms_length : definedTerms.length = 10 := rfl

/-- Art. 2(d)-(e): the instruments the crime definitions borrow from. -/
def borrowedDefinitions : List (DefinedTerm × String) :=
  [(.crimePrevention, "Decision 2009/902/JHA, Art. 2(2)"),
   (.organisedCrime, "Framework Decision 2008/841/JHA"),
   (.terrorism, "Framework Decision 2002/475/JHA")]

/-- Art. 2(i): critical infrastructure is essential for vital functions and its disruption would
    have a significant impact. -/
def isCriticalInfrastructure (essential significantImpact : Bool) : Bool := essential && significantImpact

/-- Art. 2(j): an emergency is a security incident or new threat with a (possible) significant
    adverse impact on people's security in one or more Member States. -/
def isEmergency (incidentOrNewThreat significantAdverseImpact : Bool) : Bool :=
  incidentOrNewThreat && significantAdverseImpact

/-! ## Eligible actions (Art. 4) -/

/-- Art. 4(1)(a) to (g): eligible actions in the Member States. -/
inductive NationalAction where
  | policeCooperation | networking | analysis | awareness | itSystems | training | newTechnology
  deriving DecidableEq, Repr

/-- Art. 4(2)(a) to (c): actions in or in relation to third countries (a narrower list). -/
inductive ThirdCountryAction where
  | policeCooperation | networking | training
  deriving DecidableEq, Repr

/-- Art. 4(2): the IT systems action of Art. 4(1)(e) has no third-country counterpart. -/
def thirdCountryCounterpart : NationalAction → Option ThirdCountryAction
  | .policeCooperation => some .policeCooperation
  | .networking => some .networking
  | .training => some .training
  | _ => none

theorem it_systems_not_third_country : thirdCountryCounterpart .itSystems = none := rfl

/-- Art. 4(2), last subparagraph: coordination with the EEAS. -/
def thirdCountryCoordinators : List String := ["Commission", "Member States", "European External Action Service"]

/-! ## Allocation key (Art. 6) -/

/-- Art. 6(1): the five criteria and their weights, in percent of EUR 662 million. -/
inductive Criterion where
  | population | territory | passengers | cargo | inverseGdpPps
  deriving DecidableEq, Repr

def weightPct : Criterion → Nat
  | .population => 30
  | .territory => 10
  | .passengers => 15
  | .cargo => 10
  | .inverseGdpPps => 35

def criteria : List Criterion := [.population, .territory, .passengers, .cargo, .inverseGdpPps]

/-- Art. 6(1): the weights add up to 100 %. -/
theorem weights_total : (criteria.map weightPct).sum = 100 := rfl

/-- Art. 6(1): national envelope in millions of euros. -/
def nationalEnvelope : Nat := 662

/-- Art. 6(1): the amount of EUR 662 million distributed on one criterion, in thousands of euros. -/
def criterionPotThousand (c : Criterion) : Nat := nationalEnvelope * 1000 * weightPct c / 100

theorem population_pot : criterionPotThousand .population = 198600 := rfl
theorem inverse_gdp_pot : criterionPotThousand .inverseGdpPps = 231700 := rfl

/-- Art. 6(1)(a)-(c): the share of a Member State in a proportional criterion's pot (thousands of
    euros), given its value and the Union total. -/
def proportionalShare (c : Criterion) (value total : Nat) : Nat :=
  if total = 0 then 0 else criterionPotThousand c * value / total

/-- Art. 6(1)(d): inverse proportion to GDP per inhabitant in PPS: the weight of a State is
    `1 / gdp`, normalised by the sum of the inverses (exact rational). -/
def inverseShare (gdp : Rat) (allGdp : List Rat) : Rat :=
  let inv := fun (g : Rat) => if g = 0 then 0 else 1 / g
  let tot := (allGdp.map inv).sum
  if tot = 0 then 0 else (criterionPotThousand .inverseGdpPps : Rat) * inv gdp / tot

/-- Art. 6(1)(a): a State with a tenth of the Union population gets a tenth of the pot. -/
theorem population_tenth : proportionalShare .population 45 450 = 19860 := rfl

/-- Art. 6(2): reference date of the statistics, and the source. -/
def statisticsReferenceDate : Date := ⟨2013, 6, 30⟩
def statisticsSource : String := "Commission (Eurostat)"

/-! ## National programmes (Art. 7) -/

/-- Art. 7(1): one single national programme for the Fund with Regulation 515/2014. -/
def singleProgrammeWith : String := "Regulation (EU) No 515/2014"

/-- Art. 7(2): at most 8 % of the national allocation for maintenance of IT systems and at most
    8 % for third-country actions (amounts in thousands of euros). -/
def capPct : Nat := 8

def art7CapsOk (allocation itMaintenance thirdCountry : Nat) : Bool :=
  decide (itMaintenance * 100 ≤ capPct * allocation) && decide (thirdCountry * 100 ≤ capPct * allocation)

theorem it_cap_example : art7CapsOk 10000 800 800 = true := by decide
theorem it_cap_exceeded : art7CapsOk 10000 801 0 = false := by decide

/-- Art. 7(3): Annex I priorities may be amended, added or deleted by delegated act. -/
inductive PriorityChange where
  | amend | add | delete
  deriving DecidableEq, Repr

/-! ## Union actions (Art. 8) -/

/-- Art. 8(2)(b): a transnational project involves two Member States, or one Member State and
    one third country. -/
def transnational (memberStates thirdCountries : Nat) : Bool :=
  decide (2 ≤ memberStates) || (decide (1 ≤ memberStates) && decide (1 ≤ thirdCountries))

theorem one_state_alone_not_transnational : transnational 1 0 = false := rfl
theorem state_and_third_country : transnational 1 1 = true := rfl

/-- Art. 8(1)-(2): Union actions are at the Commission's initiative and consistent with Union
    priorities. -/
def unionActionEligible (commissionInitiative consistentWithPriorities : Bool) : Bool :=
  commissionInitiative && consistentWithPriorities

/-- Art. 8(2): nine kinds of supported Union actions, (a) to (i); Art. 8(3): seven kinds in
    third countries, (a) to (g). -/
def art8_2Kinds : Nat := 9
def art8_3Kinds : Nat := 7

/-- Art. 8(4): implemented under Art. 6 of Regulation 514/2014. -/
def art8Implementation : String := "Regulation (EU) No 514/2014, Art. 6"

/-! ## Technical and emergency assistance (Arts. 9, 10) -/

/-- Art. 9(1): Commission technical assistance up to EUR 800 000 a year. -/
def commissionTaCapEur : Nat := 800000

/-- Art. 9(2): Member State technical assistance for 2014-2020 at most 5 % of its allocation
    plus EUR 200 000 (euros). -/
def memberStateTaCapEur (allocationEur : Nat) : Nat := allocationEur * 5 / 100 + 200000

theorem ta_cap_example : memberStateTaCapEur 20000000 = 1200000 := rfl

def memberStateTaOk (allocationEur ta : Nat) : Bool := decide (ta ≤ memberStateTaCapEur allocationEur)

/-- Art. 10(1): emergency assistance answers an emergency situation in the sense of Art. 2(j). -/
def emergencyAssistanceAvailable (incidentOrNewThreat significantAdverseImpact urgentNeeds : Bool) : Bool :=
  isEmergency incidentOrNewThreat significantAdverseImpact && urgentNeeds

/-- Art. 10(2): implemented under Arts. 6 and 7 of Regulation 514/2014. -/
def art10Implementation : List Nat := [6, 7]

/-! ## Delegation (Art. 11) -/

/-- Art. 11(2): seven years from 21 May 2014. -/
def delegationStart : Date := ⟨2014, 5, 21⟩
def delegationEnd : Date := delegationStart.addMonths 84

theorem delegationEnd_eq : delegationEnd = ⟨2021, 5, 21⟩ := by decide

/-- Art. 11(2): report nine months before the end, opposition three months before the end. -/
def delegationReportDue : Date := delegationStart.addMonths (84 - 9)
def extensionOppositionDeadline : Date := delegationStart.addMonths (84 - 3)

theorem delegation_offsets :
    delegationReportDue = ⟨2020, 8, 21⟩ ∧ extensionOppositionDeadline = ⟨2021, 2, 21⟩ := by decide

/-- Art. 11(2): a single tacit extension of three years (not periods of identical duration). -/
def extendedEnd (opposed : Bool) : Date :=
  if opposed then delegationEnd else delegationEnd.addMonths 36

theorem extension_three_years : extendedEnd false = ⟨2024, 5, 21⟩ := by decide

/-- Art. 11(3): revocation takes effect the day after publication or a later date. -/
def revocationEffect (publishedOn : Date) (later : Option Date) : Date :=
  match later with
  | some d => if publishedOn.addDays 1 ≤ d then d else publishedOn.addDays 1
  | none => publishedOn.addDays 1

/-- Art. 11(5): objection period of two months, extended by two at the initiative of either
    institution. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 11(5): entry into force needs no objection; an earlier date applies if both institutions
    declare they will not object. -/
def delegatedActEntry (notified : Date) (extended objected : Bool) (bothNoObjection : Option Date) :
    Option Date :=
  if objected then none
  else match bothNoObjection with
    | some d => if d ≤ objectionEnd notified extended then some d else some (objectionEnd notified extended)
    | none => some (objectionEnd notified extended)

theorem objection_blocks_entry (n : Date) (e : Bool) (b : Option Date) :
    delegatedActEntry n e true b = none := rfl

/-- Art. 11(4): simultaneous notification to the Parliament and the Council. -/
def notifiedToBoth (parliament council : Bool) : Bool := parliament && council

end EuLaw.Security.InternalSecurityFund
