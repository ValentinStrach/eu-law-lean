import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.InlandNavigationQualifications

/-!
# Chartering and pricing for inland waterway freight

[Council Directive 96/75/EC, OJ L 304, 27 November 1996](https://eur-lex.europa.eu/eli/dir/1996/75/oj/eng).
The [20 November 2003 consolidation](https://eur-lex.europa.eu/eli/dir/1996/75/2003-11-20/eng)
(01996L0075-20031120) incorporates Regulation 1882/2003, which replaced Art. 8. CELLAR lists
no subsequent amendment or corrigendum to the Directive. COM(2001) 789 led to the adopted
2003 procedural amendment. The original reference in Art. 7(1) to capacity Regulation 1101/89 is historical.
[Regulation 718/1999, Arts. 4, 6, 10](https://eur-lex.europa.eu/eli/reg/1999/718/oj/eng)
established the successor capacity policy on 29 April 1999. Its special measures remain
separate from the decision under this Directive. The transition ended on 1 January
2000, but the freedom of contract and pricing and the serious-disturbance procedure continue.

The historical assessment is an EU standard for measures addressed to Member States. Between
entry into force and the transposition deadline the caller identifies any early national
implementation. It does not decide the enforceability of a Directive between private parties.
The assessment concerns compulsory rules. Voluntary commercial arrangements, liability under
national contract law, competition law and the merits of economic forecasts are separate.
-/

namespace EuLaw.Transport.WaterwayChartering

open EuLaw.Time EuLaw.Institutions

/-- Art. 10: entry into force on the third day following official publication. -/
def entryIntoForce : Date := ⟨1996, 11, 30⟩

/-- Art. 9(1): national laws had to be in force *before* this date. -/
def transpositionBoundary : Date := ⟨1997, 1, 1⟩

/-- Art. 3: first day on which the compulsory systems may no longer be maintained. -/
def freeMarketFrom : Date := ⟨2000, 1, 1⟩

/-- Art. 6: end of the two-year implementation period, calculated under Reg. 1182/71 Art. 3.
    The calendar is that applicable to the implementing Member State. -/
def contractChoiceDeadline (holidays : List Date := []) : Date :=
  Reg1182_71.periodEndDate holidays entryIntoForce (.years 2)

/-- Arts. 1(b), 2: owners or operators of at least one inland waterway vessel qualify as
    carriers for this Directive. Two counts may overlap without affecting the result. -/
structure Participant where
  ownedInlandVessels : Nat
  operatedInlandVessels : Nat
  deriving Repr

/-- Art. 1(b): registration as an intermediary does not establish ownership or operation. -/
def Participant.directiveCarrier (p : Participant) : Bool :=
  decide (0 < p.ownedInlandVessels ∨ 0 < p.operatedInlandVessels)

/-- Art. 1(b), Art. 2, [C-92/15 Mathys, paras. 30-36 and operative part](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62015CJ0092).
    An intermediary may conclude the carriage contract as carrier if national law permits
    it. Directive carrier status is neither a prerequisite nor an independent grant of
    contracting capacity under national law. -/
def Participant.nationalCarrierContractPermitted (_p : Participant) (nationalLawPermits : Bool) : Bool :=
  nationalLawPermits

/-- Art. 1(a): input is an exchange at previously fixed prices on published or otherwise known
    terms. The roster follows availability after unloading. Each carrier may choose a load when
    its turn arrives, or decline without losing its place. IDs represent unique carriers. -/
def allocateOnRota (accepts : Nat → Bool) : List Nat → Option Nat × List Nat
  | [] => (none, [])
  | h :: t => if accepts h then (some h, t) else
      let (chosen, remaining) := allocateOnRota accepts t
      (chosen, h :: remaining)

/-- Art. 4(a),(b): express cargo classes include special cargoes such as heavy and
    indivisible loads. The operational suitability of any other load is assessed separately. -/
inductive Freight where
  | ordinary | oilOrGas | liquidCargo | dryBulk | specialCargo | container
  deriving DecidableEq, Repr

/-- Art. 4: a domestic or cross-border inland freight service in the Community. The combined
    transport definition here is specific to Art. 4(b). Its inland leg must predominate
    and its initial or terminal road/rail legs must be as short as possible. -/
structure Shipment where
  freight : Freight := .ordinary
  withinPort : Bool := false
  ownAccount : Bool := false
  alreadyOutsideRota : Bool := false
  requiresHandlingEquipment : Bool := false
  intermodalMainlyWater : Bool := false
  initialOrTerminalRoadRailAsShortAsPossible : Bool := false
  otherwiseCannotBeDealtWithEffectively : Bool := false
  deriving Repr

/-- Art. 4: these exclusions concern rotation. The text does not automatically remove an
    otherwise lawful historic minimum tariff for every cargo excluded from rotation. -/
def Shipment.excludedFromRota (s : Shipment) : Bool :=
  s.freight != .ordinary || s.withinPort || s.ownAccount || s.alreadyOutsideRota ||
    s.requiresHandlingEquipment || (s.intermodalMainlyWater && s.initialOrTerminalRoadRailAsShortAsPossible) ||
    s.otherwiseCannotBeDealtWithEffectively

/-- Arts. 5 and 6: qualifying forms as legally defined. A time charter (including a lease)
    supplies at least one vessel with crew exclusively for the customer's goods, for an
    agreed period at a daily sum. A tonnage contract specifies a quantity, term and
    per-tonne rate for large consignments. The recorded facts incorporate those terms. -/
inductive Contract where
  | timeBasis (vesselAndCrewExclusiveForCustomer fixedTermAtDailySum : Bool)
  | tonnage (quantityAndTermAtPerTonneRate largeConsignments : Bool)
  | singleTrip
  | multipleTrips (successiveWithSameVessel : Bool)
  | other
  deriving DecidableEq, Repr

/-- Art. 6, first two indents: these contracts in the three-way choice are freely concluded. -/
def Contract.directUnderChoice : Contract → Bool
  | .timeBasis exclusive daily => exclusive && daily
  | .tonnage terms large => terms && large
  | _ => false

/-- Art. 5: only an eligible offer of one or more successive trips by the same vessel
    benefits from release after two consecutive unanswered offers on the exchange. -/
def Contract.releaseAfterOffers (c : Contract) (consecutiveUntaken : Nat) : Bool :=
  (match c with | .singleTrip => true | .multipleTrips sameVessel => sameVessel | _ => false) &&
    decide (2 ≤ consecutiveUntaken)

/-- Arts. 1(c), 3, 5 and 6: facts about the State's pre-existing system and its safeguards.
    The free choice is between time, tonnage and single/multiple trip contracts. Equal access
    means free access on equal terms for the carriers of all Member States. The other
    flexibility measures are a case finding because Art. 5 gives non-exhaustive examples. -/
structure NationalSystem where
  maintainsRotation : Bool := false
  maintainsMinimumTariff : Bool := false
  allMemberStateCarriersHaveEqualAccess : Bool := false
  stateAppointedRotaAuthority : Bool := false
  rotationRespectsArticle4 : Bool := false
  multipleTripsOffered : Bool := false
  twoUnansweredOffersReleased : Bool := false
  otherwiseMaximisesFlexibility : Bool := false
  shippersHaveThreeWayChoice : Bool := false
  deriving Repr

/-- Arts. 3-6: permission to retain a historic compulsory system is conditional. Where
    there is no rotation, safeguards directed only at rotation do not bar a tariff.
    The choice must be in place once the implementation period has expired. -/
def NationalSystem.safeguardsMet (s : NationalSystem) (choiceDue : Bool) : Bool :=
  s.allMemberStateCarriersHaveEqualAccess && (!s.maintainsRotation ||
    (s.stateAppointedRotaAuthority && s.rotationRespectsArticle4 && s.multipleTripsOffered &&
     s.twoUnansweredOffersReleased && s.otherwiseMaximisesFlexibility &&
     (!choiceDue || s.shippersHaveThreeWayChoice)))

/-- Arts. 2-6: the compulsory restrictions the Directive would permit for this transaction.
    A false field means that this restriction cannot be imposed on the parties. -/
structure Restrictions where
  compulsoryRotation : Bool := false
  compulsoryMinimumPrice : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2, Art. 3, Art. 4, Art. 5, Art. 6: standard for a national or international goods
    contract within the EU inland waterway market. The scope finding excludes maritime-only
    and passenger contracts. Art. 3 permits only systems already maintained by the State.
    Two consecutive unsuccessful offers free the trip for negotiation. Art. 6 describes
    direct conclusion of eligible time/tonnage contracts and gives no separate general
    exemption from the historic minimum tariff. Before the Art. 6 deadline the same choice
    may already have been introduced nationally. -/
def restrictionsOn (day : Date) (inScope : Bool) (s : NationalSystem) (load : Shipment)
    (contract : Contract) (consecutiveUntaken : Nat) (earlyTransposition : Bool := false)
    (holidays : List Date := []) : Option Restrictions := do
  guard (inScope && decide (day.Valid ∧ entryIntoForce ≤ day) &&
    (earlyTransposition || decide (transpositionBoundary ≤ day)))
  if freeMarketFrom ≤ day then return {}
  let choiceDue := decide (contractChoiceDeadline holidays < day)
  if !s.safeguardsMet choiceDue || (s.maintainsRotation && contract.releaseAfterOffers consecutiveUntaken) then return {}
  return {
    compulsoryRotation := s.maintainsRotation && !load.excludedFromRota &&
      !(s.shippersHaveThreeWayChoice && contract.directUnderChoice)
    compulsoryMinimumPrice := s.maintainsMinimumTariff }

/-- Arts. 1(d), 7(1): sector-specific problems must threaten a serious and potentially
    persistent excess of supply, and thereby the financial stability and survival of many
    carriers. The forecasts are for both the short and medium term. No quantitative
    threshold for these factual findings is imposed by the Directive. -/
structure Market where
  sectorSpecificProblems : Bool
  likelySeriousPotentiallyPersistentOversupply : Bool
  consequentSeriousThreatToFinancesAndSurvivalOfMany : Bool
  forecastsSubstantialLastingImprovement : Bool
  deriving Repr

/-- Art. 1(d): favourable forecasts satisfying both statutory qualities defeat the finding. -/
def Market.seriousDisturbance (m : Market) : Bool :=
  m.sectorSpecificProblems && m.likelySeriousPotentiallyPersistentOversupply &&
    m.consequentSeriousThreatToFinancesAndSurvivalOfMany && !m.forecastsSubstantialLastingImprovement

/-- Art. 7(1),(3): a Member State must accompany its request with the economic evidence
    needed to assess that sector, including each of the three named indicators. -/
structure RequestEvidence where
  averageCostsAndPricesByType : Bool
  holdUtilisation : Bool
  forecastDemand : Bool
  allOtherNecessaryInformation : Bool
  deriving Repr

/-- Art. 7(3): the named indicators are necessary, and may not exhaust the required data. -/
def RequestEvidence.complete (e : RequestEvidence) : Bool :=
  e.averageCostsAndPricesByType && e.holdUtilisation && e.forecastDemand && e.allOtherNecessaryInformation

/-- Art. 7(3): information accompanying a request is restricted to statistical use.
    A statistical purpose still does not authorise disclosure to a third party. -/
def requestDataUsePermitted (statistical taxUse disclosedToThirdParty : Bool) : Bool :=
  statistical && !taxUse && !disclosedToThirdParty

/-- Art. 7(2): a State request calls for a decision within three months of receipt, whether
    or not intervention is ultimately justified. The text provides no restart rule for a
    request lacking data. Use the calendar applicable to the decision at the Commission. -/
def decisionDeadline (received : Date) (byMemberState : Bool) (holidays : List Date := []) : Option Date := do
  guard (byMemberState && decide (received.Valid ∧ entryIntoForce ≤ received))
  return Reg1182_71.periodEndDate holidays received (.months 3)

/-- Art. 7(1),(2),(4): separately check the date of the decision on the request. -/
def decisionInTime (received decision : Date) (byMemberState : Bool) (holidays : List Date := []) : Bool :=
  (decisionDeadline received byMemberState holidays).any fun last =>
    decide (decision.Valid ∧ received ≤ decision ∧ decision ≤ last)

/-- Art. 7(1),(3): suitable measures, including measures to prevent further capacity
    growth, are discretionary. The outcome of the advisory procedure is dealt with below.
    This tests the substantive conditions on a duly documented request, independently of
    the deadline, notification and duration of the resulting decision. -/
def mayTakeMeasure (market : Market) (requestedByMemberState : Bool) (evidence : RequestEvidence)
    (suitable consistentWithStructuralCapacityRules : Bool) : Bool :=
  requestedByMemberState && evidence.complete && market.seriousDisturbance &&
    suitable && consistentWithStructuralCapacityRules

/-- Art. 7(4): compare the decision's specified duration with the actual disturbance.
    These are inclusive last dates; an open-ended decision that expressly ends with the
    disturbance can be assessed with its actual termination date once known. -/
def measureDurationComplies (adopted measureEnds disturbanceEnds : Date) : Bool :=
  decide (adopted.Valid ∧ measureEnds.Valid ∧ disturbanceEnds.Valid ∧
    adopted ≤ measureEnds ∧ measureEnds ≤ disturbanceEnds)

/-- Art. 7(4): once the end of the actual disturbance is known, a measure cannot continue
    after that end, even if a later termination date was initially envisaged. -/
def measureAppliesOn (adopted measureEnds disturbanceEnds day : Date) : Bool :=
  decide (adopted.Valid ∧ measureEnds.Valid ∧ disturbanceEnds.Valid ∧ day.Valid ∧
    adopted ≤ day ∧ day ≤ measureEnds ∧ day ≤ disturbanceEnds)

/-- Art. 7(4): immediate notification of the decision to all Member States. Whether notice
    was immediate is an evidential finding, not a fixed grace period. -/
def decisionNotificationMet (notifiedAllMemberStates immediately : Bool) : Bool :=
  notifiedAllMemberStates && immediately

/-- Art. 8: the original bespoke advisory procedure, its 2003 replacement under Decision
    1999/468 and today's advisory procedure under Regulation 182/2011. -/
inductive Scrutiny where
  | original | decision1999 | regulation2011
  deriving DecidableEq, Repr

/-- Art. 8(2); [Regulation 182/2011, Arts. 13(1)(a),(e), 14, 16](https://eur-lex.europa.eu/eli/reg/2011/182/oj/eng).
    The pending-procedure exception requires that an opinion had already been delivered
    under Decision 1999/468 before 1 March 2011. It is not enough that the file was open. -/
def scrutinyOn (day : Date) (pendingWithPreMarch2011Opinion : Bool := false) : Option Scrutiny :=
  if ¬day.Valid ∨ day < entryIntoForce then none
  else if day < (⟨2003, 11, 20⟩ : Date) then some .original
  else if day < (⟨2011, 3, 1⟩ : Date) ∨ pendingWithPreMarch2011Opinion then some .decision1999
  else some .regulation2011

/-- Art. 8(1),(3); [Directive 2017/2397, Arts. 33(1), 37](https://eur-lex.europa.eu/eli/dir/2017/2397/oj/eng).
    From repeal of 91/672, references to its committee are to the successor inland
    navigation committee. It adopts its own procedural rules. -/
def successorCommitteeApplies (day : Date) : Bool :=
  decide (day.Valid ∧ InlandNavigationQualifications.changeover ≤ day)

/-- Art. 8: lawful use of the advisory procedure requires the relevant committee, its
    applicable rules of procedure and the specific administrative duties of the regime.
    For the original and 1999 regimes the draft is submitted, the opinion and requested
    positions minuted and the account taken of the opinion explained. For the 1999 regime
    the information, transparency and scrutiny requirements referred to in Art. 8(2)
    are included in the applicableProceduralRules finding. Under Regulation 182/2011 the
    Commission takes utmost account of the discussions and of any opinion given. -/
structure CommitteeFile where
  competentCommitteeConsulted : Bool
  applicableProceduralRules : Bool
  utmostAccountTaken : Bool
  minutesAndExplanationMet : Bool
  deriving Repr

/-- Art. 8(2): neither a negative advisory vote nor an absence of an opinion binds the
    Commission. For the current voting rule use the existing Regulation 182/2011 model. -/
def CommitteeFile.procedureMet (f : CommitteeFile) (day : Date) (ballot : Ballot)
    (pendingWithPreMarch2011Opinion : Bool := false) : Bool :=
  (scrutinyOn day pendingWithPreMarch2011Opinion).any fun procedure =>
    f.competentCommitteeConsulted && f.applicableProceduralRules && f.utmostAccountTaken &&
      (match procedure with
       | .original | .decision1999 => f.minutesAndExplanationMet
       | .regulation2011 => Comitology.advisoryOutcome ballot == .mayAdopt)

/-- Art. 9: timely transposition, immediate information and reference in the measures or
    on official publication, using the manner chosen by the State. Adopted national provisions
    within the field also have to be sent promptly to the Commission under Art. 9(2). -/
def transpositionDutiesMet (effective : Date) (immediatelyInformed referenceInMeasure
    referenceWithOfficialPublication nationalReferenceProcedureMet promptlySentNationalText : Bool) : Bool :=
  decide (effective.Valid ∧ effective < transpositionBoundary) && immediatelyInformed &&
    (referenceInMeasure || referenceWithOfficialPublication) && nationalReferenceProcedureMet && promptlySentNationalText

/-- Art. 9(2): the prompt communication duty concerns later provisions too. -/
def subsequentCommunicationMet (nationalProvisionAdopted textSentForthwith : Bool) : Bool :=
  !nationalProvisionAdopted || textSentForthwith

/-- Art. 11: the addressees are the Member States. -/
def addressedToMemberState (isMemberState : Bool) : Bool := isMemberState

/-- Art. 1(a): declining a load preserves a carrier's position relative to the remaining roster. -/
theorem decline_keeps_place (accepts : Nat → Bool) (id : Nat) (rest : List Nat) (h : accepts id = false) :
    (allocateOnRota accepts (id :: rest)).2 = id :: (allocateOnRota accepts rest).2 := by
  simp [allocateOnRota, h]

/-- Arts. 2-3: after expiry no national rotation or minimum tariff can be retained under
    this derogation, whatever the system, contract or history of offers. -/
theorem free_after_transition (day : Date) (hv : day.Valid) (h : freeMarketFrom ≤ day)
    (s : NationalSystem) (l : Shipment) (c : Contract) (n : Nat) :
    restrictionsOn day true s l c n = some {} := by
  have he : entryIntoForce ≤ day := Nat.le_trans (by decide : entryIntoForce ≤ freeMarketFrom) h
  have ht : transpositionBoundary ≤ day := Nat.le_trans (by decide : transpositionBoundary ≤ freeMarketFrom) h
  simp [restrictionsOn, hv, he, ht, h, guard]

/-- Art. 1(d), Art. 7: an improving forecast satisfying the statutory conditions precludes
    measures on this ground even if a Member State has fully documented its request. -/
theorem improving_forecast_precludes_measure (m : Market) (h : m.forecastsSubstantialLastingImprovement = true)
    (r : Bool) (e : RequestEvidence) (s c : Bool) : mayTakeMeasure m r e s c = false := by
  simp [mayTakeMeasure, Market.seriousDisturbance, h, Bool.and_assoc]

/-- Art. 7(4): an initially longer measure never applies past the disturbance. -/
theorem no_measure_after_disturbance (adopted ends disturbance day : Date) (h : disturbance < day) :
    measureAppliesOn adopted ends disturbance day = false := by
  have hn : ¬ day ≤ disturbance := Nat.not_le_of_gt h
  simp [measureAppliesOn, hn]

end EuLaw.Transport.WaterwayChartering
