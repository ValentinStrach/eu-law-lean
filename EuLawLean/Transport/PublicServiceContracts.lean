import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 1370/2007: public passenger transport services by rail and by road

## Sources

* Regulation (EC) No 1370/2007 of the European Parliament and of the Council of 23 October 2007
  on public passenger transport services by rail and by road and repealing Council Regulations
  (EEC) Nos 1191/69 and 1107/70, OJ L 315, 3.12.2007, p. 1, CELEX 32007R1370,
  ELI <http://data.europa.eu/eli/reg/2007/1370/oj>.
* Amended by Regulation (EU) 2016/2338 of 14 December 2016 (OJ L 354, 23.12.2016, p. 22), the
  "PSO" pillar of the Fourth Railway Package.
* Text used: the consolidated version 02007R1370-20171224, retrieved from CELLAR on 11 December
  2026, <http://publications.europa.eu/resource/celex/02007R1370-20171224>. CELLAR lists no
  later consolidated version. A CELLAR SPARQL query of 11 December 2026 lists Regulation
  2016/2338 as the only amending act (besides four corrigenda, 32007R1370R(01) to (04)). The
  Commission interpretative guidelines are soft law and are not modelled.
* Case law read on CELLAR: Case C-280/00 Altmark Trans, judgment of 24 July 2003, paras. 89
  to 93 (the four conditions for compensation not to be State aid), and Joined Cases C-266/17
  and C-267/17 Rhein-Sieg-Kreis, judgment of 21 March 2019 (Art. 5(2) does not apply to bus
  contracts that are not service concessions).
* Time limits in days, months and years are computed with Regulation (EEC, Euratom) No 1182/71
  (`EuLaw.Time.Reg1182_71`).

Units: durations in months, distances in kilometres, money in euro cents, shares in basis
points (10 000 = 100 %).

## Modelled

* Art. 1: scope by mode (rail and other track-based modes, road; inland waterways and national
  sea waters at the option of the Member State), the exclusion of historic and tourist services
  and of public works concessions.
* Art. 2: the definitions used as inputs (competent local authority, internal operator, direct
  award, rail as opposed to metro and tram under point (aa)).
* Art. 2a: the specification criteria for public service obligations, as booleans.
* Art. 3: exclusive rights and compensation require a public service contract; general rules
  only for maximum tariffs and never for exclusive rights; the Art. 3(3) exclusion for pupils,
  students, apprentices and persons with reduced mobility.
* Art. 4: mandatory content (Art. 4(1) and (2)), the duration caps of Art. 4(3) (10 years for
  bus and coach, 15 years for rail and other track-based modes, 15 years for mixed contracts in
  which those modes exceed 50 % of the value), the 50 % extensions of Art. 4(4) and the longer
  duration for exceptional investment after fair competitive tendering with its one-year
  transmission to the Commission, and subcontracting (Art. 4(7)).
* Art. 5: the award routes: procurement directives for bus and tram service contracts that are
  not concessions (Art. 5(1), C-266/17), in-house award to an internal operator with the
  territorial restriction and the two-year exception (Art. 5(2)), competitive tendering
  (Art. 5(3)), exceptional rail direct award of at most 5 years (Art. 5(3a)), the single
  interested operator procedure with its 60-day period (Art. 5(3b)), direct award below the
  thresholds of EUR 1 000 000 or 300 000 km, EUR 7 500 000 or 500 000 km with rail, EUR 2 000 000
  or 600 000 km for SMEs with at most 23 road vehicles (Art. 5(4)), performance-based rail
  direct award with the 23 million train-km presumption, the one-month notification and the
  5-year assessment (Art. 5(4a)), rail direct award to an integrated infrastructure manager
  (Art. 5(4b)), emergency measures of at most 2 years (Art. 5(5)) and the rail direct award of
  Art. 5(6), unavailable from 25 December 2023.
* Art. 5a(1): the rolling-stock assessment before a competitive tender, as a boolean.
* Art. 6 and the Annex: compliance of compensation with Art. 4 for every award, the net
  financial effect cap for direct awards and for general rules on maximum tariffs (Art. 3(2)),
  reasonable profit; Art. 6(2): the
  three-month time limit.
* Art. 7(1): the content of the annual aggregated report, as booleans; Art. 7(2): prior
  information notice at least one year before the tender or direct award, waived below
  50 000 km and for emergency measures; Art. 7(3): publication within one year of a rail direct
  award, ceasing from 25 December 2023; Art. 7(4): reasons for a direct award on request.
* Art. 8: application of Art. 5 from 3 December 2019, cessation of Arts. 5(6) and 7(3) from
  25 December 2023 and the 10-year cap on Art. 5(6) contracts awarded from 3 December 2019;
  Art. 8(2a) rail contracts of 24 December 2017 to 2 December 2019; Art. 8(3) contracts awarded
  before the Regulation, with their 30-year limit.
* Art. 9(1): compensation paid in accordance with the Regulation is exempt from notification.
* Art. 10: repeal of Regulations 1191/69 and 1107/70, with the 3-year survival of 1191/69 for
  freight. Art. 11: the Commission report after the transitional period. Art. 12: entry into
  force on 3 December 2009.

Not modelled: the social and labour provisions of Art. 4(4a) to (6) and the information duties
of Art. 4(8); Art. 5(6a) (limit on contracts per railway undertaking); Art. 5(7) (review
procedures); Art. 5a(2) and (3) (rolling-stock measures); Art. 8(4) (exclusion of operators in the second half of the
transitional period, now spent); Art. 9(2) (other transport aid under Art. 93 TFEU); Annex
points 3 to 5 and 7 (network effects beyond a single figure, accounting separation, incentive
method).

## Assumptions

* Art. 4(3): for a contract covering several modes in which rail and other track-based modes
  represent 50 % or less of the value, the text gives no figure; the 10-year cap for bus and
  coach is applied. "More than 50 %" is strict: exactly 50 % gives 10 years.
* Art. 4(4): the asset extension (first subparagraph) and the outermost-region extension
  (second subparagraph) are each "by a maximum of 50 %" of the Art. 4(3) duration. They are read
  as not cumulative: the cap is 150 % of the base whichever applies. Under the cumulative reading
  the cap would be 200 % (`maxDurationCumulative`).
* Art. 4(4), third subparagraph: "a fair competitive tendering procedure" is read as an award
  under Art. 5(3), including the Art. 5(3b) procedure ("in application of paragraph 3"); awards
  under the procurement directives (Art. 5(1)) are not covered by the model of that
  subparagraph. The longer duration has no fixed cap (`none`).
* Arts. 5(4a), 5(4b) and 5(6): "shall not exceed 10 years, except where Article 4(4) applies" is
  read as 10 years extended by at most 50 % under the first two subparagraphs of Art. 4(4) (the
  third requires competitive tendering). For Art. 5(6) contracts awarded from 3 December 2019,
  Art. 8(2) sets a flat 10 years with no exception; it prevails.
* Arts. 5(3a) and 5(5): "in any case shall not exceed 5 years" and "shall not exceed 2 years"
  are absolute: no Art. 4(4) extension.
* Art. 5(4): "those thresholds may be increased to" the SME figures is read as raising each
  threshold to the larger of its own figure and the SME figure, so for a contract including rail
  the SME rule raises the kilometre threshold to 600 000 and leaves the value threshold at
  EUR 7 500 000. The thresholds are strict ("less than"). The two points are alternatives ("or").
* Art. 5(2), second subparagraph: its second sentence (only urban agglomerations or rural
  areas) follows the sentence opening "In the case of public passenger transport services by
  rail" and is read as limited to rail, like the first. Under the other reading it would bind
  every in-house award; `inHouseAllowed` would then require `urbanOrRuralOnly` for road too.
* Art. 5(3a): the exceptional circumstances "shall include" the two listed situations; the list
  is not exhaustive, so other circumstances are an input (`otherCircumstance`).
* Art. 6(1) and Annex point 1: Annex point 1 still lists only direct awards under Art. 5(2),
  (4), (5) and (6) and general rules; the amended Art. 6(1) extends the Annex to every contract
  not awarded under Art. 5(1), (3) or (3b), so the Annex also covers Arts. 5(3a), (4a) and (4b).
  Art. 6(1) is followed.
* Art. 7(3) and Art. 8(2)(iii): Art. 7(3) "shall cease to apply from 25 December 2023". The
  model reads this as ending the duty for awards from that date; for an Art. 5(6) award made
  before it, the one-year publication duty is kept even where the year ends after 25 December
  2023. The other reading would end every outstanding duty on that date.
* Art. 4(7) and 5(2)(e): "a major part" is read as more than half of the services, measured in
  basis points.
* Art. 5(2)(c): "as from two years before the end" is read as at most 24 months before the end
  of the directly awarded contract.
* Art. 7(2): "at least one year before" is read as: the publication date plus 12 calendar months
  (`Date.addMonths`, clamped at the end of a short month) is on or before the launch date.
* Art. 8(3)(d): "of limited duration comparable to the durations specified in Article 4" is read
  as not exceeding the Art. 4(3) cap, extended by 50 % where the Art. 4(4) conditions are met.
* Annex point 2: the network effects of point 3 are taken as a single non-negative figure of
  positive effects; negative effects on other services are not modelled.
-/

namespace EuLaw.Transport.PublicServiceContracts

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 8, 10, 11 and 12) -/

/-- Art. 12: the Regulation entered into force on 3 December 2009. -/
def entryIntoForce : Date := ⟨2009, 12, 3⟩

/-- Art. 8(2)(i) and (ii): Art. 5 applies to the award of contracts by road, by other
    track-based modes and by rail from 3 December 2019. -/
def art5From : Date := ⟨2019, 12, 3⟩

/-- Art. 8(2)(iii): Art. 5(6) and Art. 7(3) cease to apply from 25 December 2023. -/
def railDirectEnd : Date := ⟨2023, 12, 25⟩

/-- Art. 8(2a): start of the window for rail contracts directly awarded other than by fair
    competitive procedure (24 December 2017, entry into force of Regulation 2016/2338). -/
def art8_2aStart : Date := ⟨2017, 12, 24⟩

/-- Art. 8(2a): end of that window, 2 December 2019. -/
def art8_2aEnd : Date := ⟨2019, 12, 2⟩

/-- Art. 10(1): Regulation 1191/69 kept applying to freight transport services for three years
    after the entry into force of this Regulation. -/
def freight1191End : Date := entryIntoForce.addMonths 36

/-- Art. 11: the Commission report is due after the end of the transitional period of
    Art. 8(2), which ends when Art. 5 applies (3 December 2019). -/
def reportNotBefore : Date := art5From

/-- Art. 8(2): Art. 5 applies to an award made on date `d`. -/
def art5Applies (d : Date) : Bool := decide (art5From ≤ d)

/-! ## Scope (Art. 1) and definitions (Art. 2) -/

/-- Art. 1(2) and Art. 2(aa): the modes of transport. `rail` is heavy rail; metros and tramways
    are `otherTrackBased` (Art. 2(aa)). -/
inductive Mode where
  | rail
  | otherTrackBased
  | road
  | inlandWaterway
  | nationalSeaWaters
  deriving DecidableEq, Repr

/-- Art. 1(2): a service to be checked for scope. -/
structure Service where
  /-- Art. 1(2): the mode. -/
  mode : Mode
  /-- Art. 1(2): operated mainly for its historical interest or its tourist value. -/
  historicOrTourist : Bool := false
  /-- Art. 1(2): the Member State has chosen to apply the Regulation to inland waterways and
      national sea waters. -/
  memberStateExtends : Bool := false
  /-- Art. 1(3): a public works concession under Directives 2004/17 or 2004/18. -/
  publicWorksConcession : Bool := false
  deriving Repr

/-- Art. 1(2): the modes covered as of right. -/
def Mode.coveredAsOfRight : Mode → Bool
  | .rail | .otherTrackBased | .road => true
  | .inlandWaterway | .nationalSeaWaters => false

/-- Art. 1(2) and (3): the Regulation applies to the service. -/
def inScope (s : Service) : Bool :=
  !s.historicOrTourist && !s.publicWorksConcession &&
    (s.mode.coveredAsOfRight || s.memberStateExtends)

/-- Art. 2(aa): "public passenger transport services by rail" exclude metros and tramways. -/
def Mode.isRail : Mode → Bool
  | .rail => true
  | _ => false

/-- Art. 2(c) and (j): an authority and its relation to an operator, as used for internal
    operators. -/
structure Authority where
  /-- Art. 2(c): its geographical area of competence is not national. -/
  nonNational : Bool
  deriving Repr

/-- Art. 2(c): a competent local authority. -/
def Authority.isCompetentLocal (a : Authority) : Bool := a.nonNational

/-! ## Specification of public service obligations (Art. 2a) -/

/-- Art. 2a: the qualitative requirements of the specifications of public service obligations. -/
structure Specification where
  /-- Art. 2a(1), second subparagraph: proportionality. -/
  proportionate : Bool
  /-- Art. 2a(1), third subparagraph: consistency with the public transport policy documents. -/
  consistentWithPolicy : Bool
  /-- Art. 2a(2)(a): cost-effective achievement of the policy objectives. -/
  costEffective : Bool
  /-- Art. 2a(2)(b): long-term financial sustainability. -/
  sustainable : Bool
  deriving Repr

/-- Art. 2a: the specifications meet every requirement. -/
def Specification.ok (s : Specification) : Bool :=
  s.proportionate && s.consistentWithPolicy && s.costEffective && s.sustainable

/-! ## Public service contracts and general rules (Art. 3) -/

/-- Art. 3: what the competent authority grants in return for public service obligations. -/
structure Measure where
  /-- Art. 2(f): an exclusive right. -/
  exclusiveRight : Bool
  /-- Art. 2(g): public service compensation. -/
  compensation : Bool
  /-- Art. 3(2): the obligations only establish maximum tariffs. -/
  maximumTariffsOnly : Bool
  deriving Repr

/-- Art. 3: the legal instrument used. -/
inductive Instrument where
  /-- Art. 2(i): a public service contract. -/
  | contract
  /-- Art. 2(l): a general rule. -/
  | generalRule
  deriving DecidableEq, Repr

/-- Art. 3(1) and (2): a public service contract is always allowed; a general rule only when it
    grants no exclusive right and any compensation concerns maximum tariffs. -/
def instrumentOk (m : Measure) : Instrument → Bool
  | .contract => true
  | .generalRule => !m.exclusiveRight && (!m.compensation || m.maximumTariffsOnly)

/-- Art. 3(1): an exclusive right is never granted by a general rule. -/
theorem exclusiveRight_needs_contract (m : Measure) (h : m.exclusiveRight = true) :
    instrumentOk m .generalRule = false := by
  simp [instrumentOk, h]

/-- Art. 3(1): compensation for obligations other than maximum tariffs needs a contract. -/
theorem compensation_needs_contract (m : Measure) (hc : m.compensation = true)
    (ht : m.maximumTariffsOnly = false) : instrumentOk m .generalRule = false := by
  simp [instrumentOk, hc, ht]

/-- Art. 3(3): the categories of passengers for which general rules on maximum tariffs may be
    excluded from the Regulation. -/
inductive TariffCategory where
  | pupils
  | students
  | apprentices
  | reducedMobility
  | other
  deriving DecidableEq, Repr

/-- Art. 3(3): a general rule on maximum tariffs may be excluded from the Regulation (and then
    notified as State aid) only if it concerns those categories alone. -/
def excludable (cats : List TariffCategory) : Bool :=
  cats.all (fun c => c != .other)

/-! ## Award routes (Art. 5) -/

/-- Art. 5: the award routes. -/
inductive Award where
  /-- Art. 5(1): bus or tram service contracts that are not service concessions, awarded under
      the procurement directives. -/
  | procurementDirectives
  /-- Art. 5(2): own provision or award to an internal operator. -/
  | inHouse
  /-- Art. 5(3): competitive tendering. -/
  | competitive
  /-- Art. 5(3a): temporary rail direct award in exceptional circumstances. -/
  | railExceptional
  /-- Art. 5(3b): negotiation with the single interested rail operator. -/
  | railSingleInterest
  /-- Art. 5(4): direct award below the thresholds. -/
  | smallContract
  /-- Art. 5(4a): performance-based rail direct award. -/
  | railPerformance
  /-- Art. 5(4b): rail direct award to an operator managing the infrastructure. -/
  | railInfrastructureManager
  /-- Art. 5(5): emergency measure. -/
  | emergency
  /-- Art. 5(6): rail direct award, unavailable from 25 December 2023 (Art. 8(2)(iii)). -/
  | railDirect
  deriving DecidableEq, Repr

/-- Art. 2(h): the route awards without prior competitive tendering. -/
def Award.isDirect : Award → Bool
  | .inHouse | .railExceptional | .smallContract | .railPerformance
  | .railInfrastructureManager | .emergency | .railDirect => true
  | .procurementDirectives | .competitive | .railSingleInterest => false

/-- Art. 4(4), third subparagraph: awarded in a fair competitive tendering procedure (Art. 5(3),
    including Art. 5(3b); see Assumptions). -/
def Award.fairCompetitive : Award → Bool
  | .competitive | .railSingleInterest => true
  | _ => false

/-- Art. 5(1), as read in C-266/17 Rhein-Sieg-Kreis: contracts for bus or tram services that are
    not service concessions are awarded under the procurement directives. -/
def procurementDirectivesGovern (busOrTram serviceConcession : Bool) : Bool :=
  busOrTram && !serviceConcession

/-- Art. 5(1), last sentence: paragraphs 2 to 6 apply only outside the procurement directives. -/
def paras2to6Apply (busOrTram serviceConcession : Bool) : Bool :=
  !procurementDirectivesGovern busOrTram serviceConcession

/-- C-266/17 Rhein-Sieg-Kreis (operative part): Art. 5(2) does not apply to the direct award of a
    bus contract that is not a service concession. -/
theorem inHouse_unavailable_bus_service_contract : paras2to6Apply true false = false := rfl

/-- Art. 5(1): a bus service concession remains under Art. 5(2) to (6). -/
theorem paras2to6_bus_concession : paras2to6Apply true true = true := rfl

/-! ### In-house award (Art. 5(2)) -/

/-- Art. 5(2): the facts of an in-house award. -/
structure InHouseCase where
  /-- Art. 5(2): national law prohibits in-house awards. -/
  nationalLawProhibits : Bool := false
  /-- Art. 5(2) and 2(c): the awarding authority, or one authority of the group, is a competent
      local authority. -/
  localAuthority : Bool
  /-- Art. 5(2)(d): absent a competent local authority, a national authority for a non-national
      area. -/
  nationalForNonNationalArea : Bool := false
  /-- Art. 2(j) and 5(2)(a): control similar to that over its own departments. -/
  similarControl : Bool
  /-- Art. 5(2)(b): the operator and the entities it influences operate within the territory
      (outgoing lines and ancillary elements allowed). -/
  activityWithinTerritory : Bool
  /-- Art. 5(2)(b): it takes part in competitive tenders organised outside the territory. -/
  tendersOutside : Bool := false
  /-- Art. 5(2)(c): months left on its directly awarded contract when it tenders. -/
  monthsToEnd : Nat := 0
  /-- Art. 5(2)(c): a final decision has been taken to tender the services it runs. -/
  finalDecisionToTender : Bool := false
  /-- Art. 5(2)(c): it holds another directly awarded contract. -/
  otherDirectContract : Bool := false
  /-- Art. 5(2), second subparagraph: the services are rail services. -/
  rail : Bool := false
  /-- Art. 5(2), second subparagraph: the group includes an authority with national competence. -/
  groupIncludesNational : Bool := false
  /-- Art. 5(2), second subparagraph: only urban agglomerations or rural areas are covered. -/
  urbanOrRuralOnly : Bool := true
  /-- Art. 5(2)(e): subcontracting is considered. -/
  subcontracting : Bool := false
  /-- Art. 5(2)(e): the internal operator's own share of the services, in basis points. -/
  ownShareBp : Nat := 10000
  deriving Repr

/-- Art. 5(2)(c): tendering while an internal operator is allowed at most 24 months before the
    end of its contract, after a final decision to tender, without other direct contracts. -/
def tenderParticipationExcused (c : InHouseCase) : Bool :=
  decide (c.monthsToEnd ≤ 24) && c.finalDecisionToTender && !c.otherDirectContract

/-- Art. 5(2): an in-house award is allowed. -/
def inHouseAllowed (c : InHouseCase) : Bool :=
  !c.nationalLawProhibits && (c.localAuthority || c.nationalForNonNationalArea) &&
    c.similarControl && c.activityWithinTerritory &&
    (!c.tendersOutside || tenderParticipationExcused c) &&
    (!c.rail || (!c.groupIncludesNational && c.urbanOrRuralOnly)) &&
    (!c.subcontracting || decide (c.ownShareBp > 5000))

/-- Art. 5(2)(b) and (c): an internal operator tendering outside its territory more than two
    years before the end of its contract loses the in-house award. -/
theorem inHouse_tenders_outside_early (c : InHouseCase) (ht : c.tendersOutside = true)
    (hm : 24 < c.monthsToEnd) : inHouseAllowed c = false := by
  have : decide (c.monthsToEnd ≤ 24) = false := decide_eq_false (by omega)
  simp [inHouseAllowed, tenderParticipationExcused, ht, this]

/-- Art. 5(2)(b): without the local authority or the national fallback, no in-house award. -/
theorem inHouse_needs_authority (c : InHouseCase) (hl : c.localAuthority = false)
    (hn : c.nationalForNonNationalArea = false) : inHouseAllowed c = false := by
  simp [inHouseAllowed, hl, hn]

/-! ### Exceptional rail award (Art. 5(3a)) and single interested operator (Art. 5(3b)) -/

/-- Art. 5(3a): the facts of a temporary rail direct award. -/
structure ExceptionalCase where
  /-- Art. 5(3a): national law prohibits it. -/
  nationalLawProhibits : Bool := false
  /-- Art. 5(3a): the contract would otherwise be competitively tendered rail. -/
  railTendered : Bool
  /-- Art. 5(3a), first indent: several tenders run in parallel affect the bids. -/
  parallelTenders : Bool := false
  /-- Art. 5(3a), second indent: changes of scope are needed to optimise services. -/
  scopeChange : Bool := false
  /-- Art. 5(3a): another exceptional circumstance (the list "shall include" is open). -/
  otherCircumstance : Bool := false
  /-- Art. 5(3a), third subparagraph: substantiated decision, Commission informed. -/
  substantiatedDecision : Bool
  /-- Art. 5(3a), last subparagraph: it would succeed a contract awarded under Art. 5(3a) for
      the same public service obligations. -/
  successorOf3a : Bool := false
  deriving Repr

/-- Art. 5(3a): the temporary direct award is allowed. The two listed circumstances are
    examples ("shall include"); other exceptional circumstances are an input. -/
def exceptionalAllowed (c : ExceptionalCase) : Bool :=
  !c.nationalLawProhibits && c.railTendered &&
    (c.parallelTenders || c.scopeChange || c.otherCircumstance) &&
    c.substantiatedDecision && !c.successorOf3a

/-- Art. 5(3b): the facts after an information notice. -/
structure SingleInterestCase where
  /-- Art. 5(3b): the period for expressions of interest, in days after publication. -/
  interestPeriodDays : Nat
  /-- Art. 5(3b)(a): operators that expressed interest. -/
  interestedOperators : Nat
  /-- Art. 5(3b)(b): the operator proved it can provide the service. -/
  provedCapability : Bool
  /-- Art. 5(3b)(c): the absence of competition results from artificial narrowing. -/
  artificialNarrowing : Bool := false
  /-- Art. 5(3b)(d): a reasonable alternative exists. -/
  reasonableAlternative : Bool := false
  deriving Repr

/-- Art. 5(3b): the authority may negotiate with the single interested operator: a period of
    at least 60 days and points (a) to (d). -/
def mayNegotiateSingle (c : SingleInterestCase) : Bool :=
  decide (60 ≤ c.interestPeriodDays) && c.interestedOperators == 1 && c.provedCapability &&
    !c.artificialNarrowing && !c.reasonableAlternative

/-- Art. 5(3b): a period shorter than 60 days never allows the negotiation. -/
theorem single_short_period (c : SingleInterestCase) (h : c.interestPeriodDays < 60) :
    mayNegotiateSingle c = false := by
  have : decide (60 ≤ c.interestPeriodDays) = false := decide_eq_false (by omega)
  simp [mayNegotiateSingle, this]

/-! ### Direct award below the thresholds (Art. 5(4)) -/

/-- Art. 5(4): the figures of a contract considered for a direct award. -/
structure SmallCase where
  /-- Art. 5(4)(a) and 2(k): average annual value, in euro cents. -/
  annualValueCents : Nat
  /-- Art. 5(4)(b): annual provision, in kilometres. -/
  annualKm : Nat
  /-- Art. 5(4)(a) and (b): the contract includes rail services (Art. 2(aa)). -/
  includesRail : Bool := false
  /-- Art. 5(4), second subparagraph: the operator is a small or medium-sized enterprise. -/
  sme : Bool := false
  /-- Art. 5(4), second subparagraph: the road vehicles it operates. -/
  roadVehicles : Nat := 0
  deriving Repr

/-- Art. 5(4), second subparagraph: an SME operating not more than 23 road vehicles. -/
def SmallCase.smeRelief (c : SmallCase) : Bool := c.sme && decide (c.roadVehicles ≤ 23)

/-- Art. 5(4)(a) and second subparagraph: the value threshold in cents (EUR 1 000 000, or
    EUR 7 500 000 with rail; EUR 2 000 000 for an SME, see Assumptions). -/
def valueThreshold (rail sme : Bool) : Nat :=
  let base := if rail then 750_000_000 else 100_000_000
  if sme then max base 200_000_000 else base

/-- Art. 5(4)(b) and second subparagraph: the kilometre threshold (300 000, or 500 000 with
    rail; 600 000 for an SME, see Assumptions). -/
def kmThreshold (rail sme : Bool) : Nat :=
  let base := if rail then 500_000 else 300_000
  if sme then max base 600_000 else base

/-- Art. 5(4): below one of the two thresholds (they are alternatives: "or"). -/
def belowThreshold (c : SmallCase) : Bool :=
  decide (c.annualValueCents < valueThreshold c.includesRail c.smeRelief) ||
    decide (c.annualKm < kmThreshold c.includesRail c.smeRelief)

/-- Art. 5(4): the direct award is allowed unless national law prohibits it. -/
def smallAwardAllowed (nationalLawProhibits : Bool) (c : SmallCase) : Bool :=
  !nationalLawProhibits && belowThreshold c

/-- Art. 5(4): eligibility holds as soon as one figure is below its threshold. -/
theorem belowThreshold_iff (c : SmallCase) : belowThreshold c = true ↔
    c.annualValueCents < valueThreshold c.includesRail c.smeRelief ∨
      c.annualKm < kmThreshold c.includesRail c.smeRelief := by
  simp [belowThreshold]

/-- Art. 5(4): eligibility is monotone: a contract with a lower value and fewer kilometres stays
    eligible. -/
theorem belowThreshold_mono {v v' k k' n : Nat} {r s : Bool}
    (h : belowThreshold ⟨v, k, r, s, n⟩ = true) (hv : v' ≤ v) (hk : k' ≤ k) :
    belowThreshold ⟨v', k', r, s, n⟩ = true := by
  rw [belowThreshold_iff] at h ⊢
  simp only [SmallCase.smeRelief] at h ⊢
  omega

/-- Art. 5(4), second subparagraph: the SME thresholds are never lower. -/
theorem valueThreshold_sme_ge (r : Bool) : valueThreshold r false ≤ valueThreshold r true := by
  cases r <;> decide

/-- Art. 5(4), second subparagraph: the SME kilometre threshold is never lower. -/
theorem kmThreshold_sme_ge (r : Bool) : kmThreshold r false ≤ kmThreshold r true := by
  cases r <;> decide

/-- Art. 5(4), second subparagraph: for road contracts the SME rule doubles both thresholds. -/
theorem sme_doubles_road_thresholds :
    valueThreshold false true = 2 * valueThreshold false false ∧
      kmThreshold false true = 2 * kmThreshold false false := by decide

/-- Art. 5(4), second subparagraph: with rail, only the kilometre threshold rises (to 600 000);
    the value threshold stays EUR 7 500 000 (see Assumptions). -/
theorem sme_rail_thresholds :
    valueThreshold true true = 750_000_000 ∧ kmThreshold true true = 600_000 := by decide

/-- Art. 5(4), second subparagraph: SME relief never removes eligibility. -/
theorem belowThreshold_sme_mono {v k n : Nat} {r : Bool}
    (h : belowThreshold ⟨v, k, r, false, n⟩ = true) : belowThreshold ⟨v, k, r, true, n⟩ = true := by
  have h1 := valueThreshold_sme_ge r
  have h2 := kmThreshold_sme_ge r
  rw [belowThreshold_iff] at h ⊢
  simp only [SmallCase.smeRelief, Bool.false_and, Bool.true_and] at h ⊢
  by_cases hn : n ≤ 23
  · simp only [decide_eq_true hn]
    omega
  · simp only [decide_eq_false hn]
    exact h

/-- Art. 5(4): counterexample to a cumulative reading. A road contract worth EUR 5 000 000 a
    year for 250 000 km is eligible, although its value is above the threshold. -/
theorem threshold_or_not_and :
    belowThreshold ⟨500_000_000, 250_000, false, false, 0⟩ = true ∧
      ¬ (500_000_000 < valueThreshold false false ∧ 250_000 < kmThreshold false false) := by
  decide

/-- Art. 5(4): the thresholds are strict: exactly EUR 1 000 000 and 300 000 km is not eligible. -/
theorem threshold_strict : belowThreshold ⟨100_000_000, 300_000, false, false, 0⟩ = false := by
  decide

/-! ### Performance-based and integrated rail awards (Arts. 5(4a) and 5(4b)) -/

/-- Art. 5(4a): the facts of a performance-based rail direct award. -/
structure PerformanceCase where
  /-- Art. 5(4a): national law prohibits it. -/
  nationalLawProhibits : Bool := false
  /-- Art. 5(4a)(a): justified by the structural and geographical characteristics. -/
  structuralJustification : Bool := false
  /-- Art. 5(4a)(b): improvement in quality or cost-efficiency over the previous contract. -/
  improvement : Bool
  /-- Art. 5(4a), third subparagraph: maximum annual market volume on 24 December 2017, in
      train-km. -/
  marketTrainKm2017 : Nat
  /-- Art. 5(4a), third subparagraph: only one competent authority at national level. -/
  singleNationalAuthority : Bool := false
  /-- Art. 5(4a), third subparagraph: one contract covering the entire network. -/
  singleNetworkContract : Bool := false
  /-- Art. 5(4a), fourth to sixth subparagraphs: measurable performance requirements,
      indicators and penalties in the contract. -/
  performanceRequirements : Bool
  deriving Repr

/-- Art. 5(4a), third subparagraph: Member States below 23 million train-km with one authority
    and one network contract are deemed to fulfil point (a). -/
def PerformanceCase.deemedStructural (c : PerformanceCase) : Bool :=
  decide (c.marketTrainKm2017 < 23_000_000) && c.singleNationalAuthority && c.singleNetworkContract

/-- Art. 5(4a): the performance-based direct award is allowed. -/
def performanceAllowed (c : PerformanceCase) : Bool :=
  !c.nationalLawProhibits && (c.structuralJustification || c.deemedStructural) && c.improvement &&
    c.performanceRequirements

/-- Art. 5(4a): without improvement over the previous contract, no award. -/
theorem performance_needs_improvement (c : PerformanceCase) (h : c.improvement = false) :
    performanceAllowed c = false := by
  simp [performanceAllowed, h]

/-- Art. 5(4a), second subparagraph: the Commission is informed within one month of the
    publication of the substantiated decision (Reg 1182/71). -/
def performanceNotificationDeadline (hol : List Date) (published : Date) : Date :=
  periodEndDate hol published (.months 1)

/-- Art. 5(4a), seventh subparagraph: periodic assessments at least every 5 years. -/
def assessmentIntervalOk (months : Nat) : Bool := decide (months ≤ 60)

/-- Art. 5(4b): rail-only operation by an operator managing all or most of an infrastructure
    excluded under Art. 2(3)(a) or (b) of Directive 2012/34. -/
def infrastructureManagerAllowed (nationalLawProhibits railOnly managesInfrastructure
    infrastructureExcluded : Bool) : Bool :=
  !nationalLawProhibits && railOnly && managesInfrastructure && infrastructureExcluded

/-! ### Emergency measures (Art. 5(5)) and rail direct award (Art. 5(6)) -/

/-- Art. 5(5): the forms of an emergency measure. -/
inductive EmergencyForm where
  | directAward
  | extension
  | imposition
  deriving DecidableEq, Repr

/-- Art. 5(5): an emergency measure requires a disruption or its immediate risk. -/
def emergencyAllowed (disruptionOrRisk : Bool) (_form : EmergencyForm) : Bool :=
  disruptionOrRisk

/-- Art. 5(5): only an imposed obligation gives the operator the right of appeal named there. -/
def EmergencyForm.appealable : EmergencyForm → Bool
  | .imposition => true
  | _ => false

/-- Art. 5(6) and Art. 8(2)(iii): a direct award for heavy rail (not metro or tram) is
    available, unless national law prohibits it, only before 25 December 2023. -/
def railDirectAvailable (mode : Mode) (nationalLawProhibits : Bool) (d : Date) : Bool :=
  mode.isRail && !nationalLawProhibits && decide (d < railDirectEnd)

/-- Art. 8(2)(iii): no Art. 5(6) award from 25 December 2023. -/
theorem railDirect_unavailable_from (m : Mode) (p : Bool) {d : Date} (h : railDirectEnd ≤ d) :
    railDirectAvailable m p d = false := by
  have : decide (d < railDirectEnd) = false := decide_eq_false (Nat.not_lt.mpr h)
  simp [railDirectAvailable, this]

/-- Art. 5(6): never for metros or tramways. -/
theorem railDirect_not_tram (p : Bool) (d : Date) :
    railDirectAvailable .otherTrackBased p d = false := rfl

/-- Art. 5(6): non-vacuity: an award on 24 December 2023 was still possible. -/
theorem railDirect_last_day : railDirectAvailable .rail false ⟨2023, 12, 24⟩ = true := by
  decide

/-! ## Durations (Arts. 4(3), 4(4), 5 and 8(2)) -/

/-- Art. 4(3): base cap in months: 15 years if rail and other track-based modes exceed 50 % of
    the value, 10 years otherwise. -/
def art4_3Months (trackShareBp : Nat) : Nat :=
  if trackShareBp > 5000 then 180 else 120

/-- Art. 4: a public service contract as relevant for its duration. -/
structure Contract where
  /-- Art. 5: the award route. -/
  award : Award
  /-- Art. 8(2): the award date. -/
  awardDate : Date
  /-- Art. 4(3): share of rail and other track-based modes in the value, in basis points. -/
  trackShareBp : Nat
  /-- Art. 4(3): the duration, in months. -/
  durationMonths : Nat
  /-- Art. 4(4), first subparagraph: significant assets linked predominantly to the services. -/
  assetExtension : Bool := false
  /-- Art. 4(4), second subparagraph: outermost region with justified costs. -/
  outermostRegion : Bool := false
  /-- Art. 4(4), third subparagraph: exceptional infrastructure, rolling stock or vehicle
      investment. -/
  exceptionalInvestment : Bool := false
  deriving Repr

/-- Arts. 4(3), 5(3a), 5(4b), 5(5) and 5(6): the cap in months before any Art. 4(4) extension. -/
def baseCapMonths (c : Contract) : Nat :=
  match c.award with
  | .emergency => 24
  | .railExceptional => 60
  | .railPerformance | .railInfrastructureManager | .railDirect => 120
  | _ => art4_3Months c.trackShareBp

/-- Arts. 5(3a), 5(5), 5(6) and 8(2): whether the Art. 4(4) extension can apply. Not for
    emergency measures or exceptional rail awards; not for Art. 5(6) contracts awarded from
    3 December 2019 (Art. 8(2)). -/
def extensionAllowed (c : Contract) : Bool :=
  match c.award with
  | .emergency | .railExceptional => false
  | .railDirect => decide (c.awardDate < art5From)
  | _ => true

/-- Art. 4(4), third subparagraph: exceptional investment after fair competitive tendering
    allows a longer duration without a fixed cap. -/
def uncapped (c : Contract) : Bool := c.exceptionalInvestment && c.award.fairCompetitive

/-- Art. 4(4), first and second subparagraphs: a 50 % extension applies. -/
def extended (c : Contract) : Bool :=
  extensionAllowed c && (c.assetExtension || c.outermostRegion)

/-- Art. 4(3) and (4): the maximum duration in months; `none` when the third subparagraph of
    Art. 4(4) allows a longer duration without a fixed cap. -/
def maxDurationMonths (c : Contract) : Option Nat :=
  if uncapped c then none
  else if extended c then some (baseCapMonths c * 3 / 2)
  else some (baseCapMonths c)

/-- Art. 4(4), alternative reading (see Assumptions): the two 50 % extensions cumulate. -/
def maxDurationCumulative (c : Contract) : Option Nat :=
  if uncapped c then none
  else if extensionAllowed c then
    some (baseCapMonths c + (if c.assetExtension then baseCapMonths c / 2 else 0) +
      (if c.outermostRegion then baseCapMonths c / 2 else 0))
  else some (baseCapMonths c)

/-- Art. 4(3) and (4): the duration respects its cap. -/
def durationOk (c : Contract) : Bool :=
  match maxDurationMonths c with
  | none => true
  | some m => decide (c.durationMonths ≤ m)

/-- Helper for Art. 4(3): every base cap is at most 15 years. -/
theorem baseCapMonths_le (c : Contract) : baseCapMonths c ≤ 180 := by
  unfold baseCapMonths art4_3Months
  split <;> (try split) <;> omega

/-- Helper for Art. 4(3): with track-based modes at 50 % or less, every base cap is at most
    10 years. -/
theorem baseCapMonths_le_road (c : Contract) (h : c.trackShareBp ≤ 5000) :
    baseCapMonths c ≤ 120 := by
  unfold baseCapMonths art4_3Months
  split <;> (try split) <;> omega

/-- Art. 4(4), third subparagraph: there is no fixed cap exactly for exceptional investment
    after fair competitive tendering. -/
theorem maxDuration_none_iff (c : Contract) : maxDurationMonths c = none ↔ uncapped c = true := by
  unfold maxDurationMonths
  cases hu : uncapped c <;> cases he : extended c <;> simp

/-- Art. 4(4): any fixed cap is at most 150 % of the base cap. -/
theorem maxDuration_le_three_halves (c : Contract) {m : Nat} (h : maxDurationMonths c = some m) :
    2 * m ≤ 3 * baseCapMonths c := by
  unfold maxDurationMonths at h
  generalize baseCapMonths c = b at h ⊢
  cases hu : uncapped c <;> cases he : extended c <;> simp [hu, he] at h <;> omega

/-- Art. 4(3) and (4): any fixed cap is at most 270 months (22.5 years). -/
theorem maxDuration_le_270 (c : Contract) {m : Nat} (h : maxDurationMonths c = some m) :
    m ≤ 270 := by
  have h1 := maxDuration_le_three_halves c h
  have h2 := baseCapMonths_le c
  omega

/-- Art. 4(3) and (4): a compliant contract without the exceptional-investment route never runs
    longer than 22.5 years, extensions included. -/
theorem durationOk_le_270 (c : Contract) (hx : c.exceptionalInvestment = false)
    (h : durationOk c = true) : c.durationMonths ≤ 270 := by
  have hnone : maxDurationMonths c ≠ none := by
    rw [Ne, maxDuration_none_iff]; simp [uncapped, hx]
  unfold durationOk at h
  cases hm : maxDurationMonths c with
  | none => exact absurd hm hnone
  | some m =>
    rw [hm] at h
    have := maxDuration_le_270 c hm
    simp at h
    omega

/-- Art. 4(3) and (4): a compliant bus and coach contract (track-based modes at 50 % or less)
    never runs longer than 15 years, extensions included. -/
theorem durationOk_road_le_180 (c : Contract) (hx : c.exceptionalInvestment = false)
    (hs : c.trackShareBp ≤ 5000) (h : durationOk c = true) : c.durationMonths ≤ 180 := by
  have hb := baseCapMonths_le_road c hs
  unfold durationOk at h
  cases hm : maxDurationMonths c with
  | none =>
    rw [maxDuration_none_iff] at hm; simp [uncapped, hx] at hm
  | some m =>
    rw [hm] at h
    have := maxDuration_le_three_halves c hm
    simp at h
    omega

/-- Art. 5(5): an emergency measure never exceeds 2 years. -/
theorem emergency_le_24 (c : Contract) (ha : c.award = .emergency) (h : durationOk c = true) :
    c.durationMonths ≤ 24 := by
  simp [durationOk, maxDurationMonths, uncapped, extended, extensionAllowed, baseCapMonths, Award.fairCompetitive,
    ha] at h
  exact h

/-- Art. 5(3a): an exceptional rail direct award never exceeds 5 years. -/
theorem railExceptional_le_60 (c : Contract) (ha : c.award = .railExceptional)
    (h : durationOk c = true) : c.durationMonths ≤ 60 := by
  simp [durationOk, maxDurationMonths, uncapped, extended, extensionAllowed, baseCapMonths, Award.fairCompetitive,
    ha] at h
  exact h

/-- Art. 8(2): an Art. 5(6) contract awarded from 3 December 2019 never exceeds 10 years, even
    where the Art. 4(4) conditions are met. -/
theorem railDirect_from_2019_le_120 (c : Contract) (ha : c.award = .railDirect)
    (hd : art5From ≤ c.awardDate) (h : durationOk c = true) : c.durationMonths ≤ 120 := by
  have : decide (c.awardDate < art5From) = false := decide_eq_false (Nat.not_lt.mpr hd)
  simp [durationOk, maxDurationMonths, uncapped, extended, extensionAllowed, baseCapMonths, Award.fairCompetitive,
    ha, this] at h
  exact h

/-- Art. 4(4): the non-cumulative reading never allows more than the cumulative one. -/
theorem maxDuration_le_cumulative (c : Contract) {m m' : Nat} (h : maxDurationMonths c = some m)
    (h' : maxDurationCumulative c = some m') : m ≤ m' := by
  unfold maxDurationMonths extended at h
  unfold maxDurationCumulative at h'
  generalize baseCapMonths c = b at h h'
  cases hu : uncapped c <;> cases he : extensionAllowed c <;> cases ha : c.assetExtension <;>
    cases ho : c.outermostRegion <;> simp [hu, he, ha, ho] at h h' <;> omega

/-- Art. 4(4), third subparagraph: non-vacuity: a tendered contract with exceptional investment
    has no fixed cap, so 30 years can be compliant. -/
theorem exceptional_uncapped : durationOk
    { award := .competitive, awardDate := ⟨2026, 1, 1⟩, trackShareBp := 10000,
      durationMonths := 360, exceptionalInvestment := true } = true := by decide

/-- Art. 4(3): the 50 % boundary: exactly 50 % rail gives 10 years, just above gives 15. -/
theorem art4_3_boundary : art4_3Months 5000 = 120 ∧ art4_3Months 5001 = 180 := by decide

/-- Art. 4(4), third subparagraph: the authority transmits the contract to the Commission within
    one year of its conclusion (Reg 1182/71). -/
def exceptionalTransmissionDeadline (hol : List Date) (concluded : Date) : Date :=
  periodEndDate hol concluded (.years 1)

/-! ## Mandatory content and subcontracting (Art. 4) -/

/-- Art. 4(1) and (2): the clauses every contract and general rule must contain. -/
structure Content where
  /-- Art. 4(1)(a): the obligations and the geographical areas. -/
  obligationsAndAreas : Bool
  /-- Art. 4(1)(b)(i): the compensation parameters, established in advance. -/
  compensationParameters : Bool
  /-- Art. 4(1)(b)(ii): nature and extent of exclusive rights. -/
  exclusiveRightsDefined : Bool
  /-- Art. 4(1)(c): cost allocation arrangements. -/
  costAllocation : Bool
  /-- Art. 4(2): revenue allocation arrangements. -/
  revenueAllocation : Bool
  deriving Repr

/-- Art. 4(1) and (2): the mandatory content is present. -/
def Content.ok (c : Content) : Bool :=
  c.obligationsAndAreas && c.compensationParameters && c.exclusiveRightsDefined &&
    c.costAllocation && c.revenueAllocation

/-- Art. 4(7): subcontracting is allowed if the operator performs a major part itself, or fully
    for the operation in a design, build and operate contract. -/
def subcontractingOk (ownShareBp : Nat) (designBuildOperate : Bool) : Bool :=
  designBuildOperate || decide (ownShareBp > 5000)

/-- Art. 4(7): performing exactly half itself is not a major part. -/
theorem subcontracting_half : subcontractingOk 5000 false = false := by decide

/-! ## Compensation (Arts. 4(1)(b), 6 and the Annex) -/

/-- Annex point 2: the inputs of the net financial effect, in cents. -/
structure NetEffect where
  /-- Annex point 2: costs incurred for the obligations. -/
  costs : Nat
  /-- Annex points 2 and 3: positive financial effects within the network. -/
  positiveNetworkEffects : Nat
  /-- Annex point 2: tariff receipts and other revenue. -/
  revenue : Nat
  /-- Annex points 2 and 6: reasonable profit. -/
  reasonableProfit : Nat
  deriving Repr

/-- Annex point 2: costs, minus positive effects, minus revenue, plus a reasonable profit. -/
def NetEffect.value (x : NetEffect) : Int :=
  (x.costs : Int) - x.positiveNetworkEffects - x.revenue + x.reasonableProfit

/-- Annex point 6: reasonable profit as a rate of return (basis points) on capital, rounded
    down. -/
def reasonableProfit (capitalCents rateBp : Nat) : Nat := capitalCents * rateBp / 10000

/-- Art. 6(1) and Art. 4(1)(b): the Annex applies to every award except Art. 5(1), (3) and (3b),
    and to general rules. Annex point 1 still lists only Art. 5(2), (4), (5) and (6); the
    amended Art. 6(1) governs. -/
def annexApplies : Award → Bool
  | .procurementDirectives | .competitive | .railSingleInterest => false
  | _ => true

/-- Annex point 2: the compensation does not exceed the net financial effect. -/
def withinNetEffect (comp : Nat) (x : NetEffect) : Bool := decide ((comp : Int) ≤ x.value)

/-- Arts. 4(1)(b) and 6(1): the parameters are set in advance, and where the Annex applies the
    compensation stays within the net financial effect. This mirrors the second and third
    conditions of C-280/00 Altmark (paras. 90 and 92). -/
def compensationOk (a : Award) (parametersInAdvance : Bool) (comp : Nat) (x : NetEffect) : Bool :=
  parametersInAdvance && (!annexApplies a || withinNetEffect comp x)

/-- Arts. 3(2), 4(1)(b) and 6(1): compensation under a general rule on maximum tariffs has
    parameters set in advance and stays within the net financial effect of the Annex. -/
def generalRuleCompensationOk (parametersInAdvance : Bool) (comp : Nat) (x : NetEffect) : Bool :=
  parametersInAdvance && withinNetEffect comp x

/-- Art. 3(2) and Annex point 2: a general rule never compensates beyond the net financial
    effect. -/
theorem generalRule_le (p : Bool) (comp : Nat) (x : NetEffect)
    (h : generalRuleCompensationOk p comp x = true) : (comp : Int) ≤ x.value := by
  simp [generalRuleCompensationOk, withinNetEffect] at h
  exact h.2

/-- Art. 6(1): every direct award is subject to the Annex. -/
theorem annexApplies_of_isDirect (a : Award) (h : a.isDirect = true) : annexApplies a = true := by
  cases a <;> simp_all [Award.isDirect, annexApplies]

/-- Art. 6(1) and Annex point 2: a compliant compensation under the Annex never exceeds the net
    financial effect. -/
theorem compensationOk_le (a : Award) (p : Bool) (comp : Nat) (x : NetEffect)
    (ha : annexApplies a = true) (h : compensationOk a p comp x = true) :
    (comp : Int) ≤ x.value := by
  simp [compensationOk, ha, withinNetEffect] at h
  exact h.2

/-- Annex point 2: a lower compensation remains within the net financial effect. -/
theorem withinNetEffect_anti {c c' : Nat} (x : NetEffect) (hc : c' ≤ c)
    (h : withinNetEffect c x = true) : withinNetEffect c' x = true := by
  simp [withinNetEffect] at *
  omega

/-- Annex point 2: higher revenue never raises the admissible compensation. -/
theorem withinNetEffect_revenue {c r r' : Nat} (x : NetEffect) (hr : r ≤ r')
    (h : withinNetEffect c { x with revenue := r' } = true) :
    withinNetEffect c { x with revenue := r } = true := by
  unfold withinNetEffect NetEffect.value at *
  simp only [decide_eq_true_eq] at h ⊢
  omega

/-- Arts. 4(1)(b) and 6(1): no compensation is compliant without parameters set in advance. -/
theorem compensation_needs_parameters (a : Award) (comp : Nat) (x : NetEffect) :
    compensationOk a false comp x = false := rfl

/-- Art. 6(1): counterexample: the Annex cap does not bind tendered contracts; a compensation
    above the net financial effect can be compliant after competitive tendering. -/
theorem competitive_not_annex_capped :
    compensationOk .competitive true 200 ⟨100, 0, 0, 0⟩ = true ∧
      compensationOk .smallContract true 200 ⟨100, 0, 0, 0⟩ = false := by decide

/-- Art. 6(2): Member States answer a Commission request within three months, or a longer period
    fixed in it (Reg 1182/71). -/
def art6_2Deadline (hol : List Date) (request : Date) (longerMonths : Nat) : Date :=
  periodEndDate hol request (.months (max 3 longerMonths))

/-- Art. 9(1): compensation paid in accordance with the Regulation is compatible with the
    internal market and exempt from prior notification under Art. 88(3) EC (now Art. 108(3)
    TFEU). -/
def exemptFromNotification (a : Award) (parametersInAdvance : Bool) (comp : Nat)
    (x : NetEffect) : Bool :=
  compensationOk a parametersInAdvance comp x

/-! ## Rolling stock (Art. 5a) and publication (Art. 7) -/

/-- Art. 5a(1): before a competitive rail tender, the rolling-stock assessment has been made and
    published. -/
def rollingStockReady (railTender assessmentPublished : Bool) : Bool :=
  !railTender || assessmentPublished

/-- Art. 7(2): a prior information notice is required, except below 50 000 km a year and for
    emergency measures under Art. 5(5). -/
def priorNoticeRequired (a : Award) (annualKm : Nat) : Bool :=
  a != .emergency && decide (50_000 ≤ annualKm)

/-- Art. 7(2): the notice is published at least one year before the launch of the tender or the
    direct award. -/
def priorNoticeTimely (published launch : Date) : Bool :=
  decide (published.addMonths 12 ≤ launch)

/-- Art. 7(2): the prior information obligation is met. -/
def priorNoticeOk (a : Award) (annualKm : Nat) (published : Option Date) (launch : Date) : Bool :=
  !priorNoticeRequired a annualKm ||
    match published with
    | some p => priorNoticeTimely p launch
    | none => false

/-- Art. 7(2): publishing earlier is never late. -/
theorem priorNotice_earlier {p p' launch : Date} (hp : p.Valid) (hp' : p'.Valid) (hle : p' ≤ p)
    (h : priorNoticeTimely p launch = true) : priorNoticeTimely p' launch = true := by
  simp only [priorNoticeTimely, decide_eq_true_eq] at *
  have := Date.addMonths_mono hp' hp hle 12
  show (p'.addMonths 12).toDays ≤ launch.toDays
  exact Nat.le_trans this h

/-- Art. 7(2), third subparagraph: below 50 000 km no notice is needed. -/
theorem priorNotice_small (a : Award) (km : Nat) (h : km < 50_000) (launch : Date) :
    priorNoticeOk a km none launch = true := by
  have : decide (50_000 ≤ km) = false := decide_eq_false (by omega)
  simp [priorNoticeOk, priorNoticeRequired, this]

/-- Art. 7(2), last subparagraph: never needed for emergency measures. -/
theorem priorNotice_emergency (km : Nat) (launch : Date) :
    priorNoticeOk .emergency km none launch = true := by
  simp [priorNoticeOk, priorNoticeRequired]

/-- Art. 7(1): the content of the annual aggregated report on public service obligations. -/
structure AnnualReport where
  /-- Art. 7(1): starting dates and durations of the contracts. -/
  startDatesAndDurations : Bool
  /-- Art. 7(1): the selected operators. -/
  operators : Bool
  /-- Art. 7(1): compensation payments and exclusive rights granted. -/
  compensationAndRights : Bool
  /-- Art. 7(1): bus and rail transport distinguished. -/
  busAndRailDistinguished : Bool
  /-- Art. 7(1): performance, quality and financing can be monitored. -/
  monitoring : Bool
  deriving Repr

/-- Art. 7(1): the annual report has the mandatory content. -/
def AnnualReport.ok (r : AnnualReport) : Bool :=
  r.startDatesAndDurations && r.operators && r.compensationAndRights &&
    r.busAndRailDistinguished && r.monitoring

/-- Art. 7(1): the report is made public once a year: every calendar year from `first` to
    `last` has a report. -/
def annualReportsOk (published : List Nat) (first last : Nat) : Bool :=
  (List.range (last + 1 - first)).all (fun k => published.contains (first + k))

/-- Art. 7(4): the authority forwards the reasons for a direct award to an interested party
    that asks for them. -/
def reasonsDue (a : Award) (requested : Bool) : Bool := a.isDirect && requested

/-- Art. 7(3): after an Art. 5(6) award, publication within one year of the award
    (Reg 1182/71); the duty ceases from 25 December 2023 (Art. 8(2)(iii)). -/
def art7_3Deadline (hol : List Date) (granted : Date) : Option Date :=
  if granted < railDirectEnd then some (periodEndDate hol granted (.years 1)) else none

/-! ## Transition (Art. 8) -/

/-- Art. 8(2a): a rail contract directly awarded other than by fair competitive procedure between
    24 December 2017 and 2 December 2019 may run until expiry within 10 years, or 15 years where
    Art. 4(4) applies. -/
def art8_2aMaxMonths (art4_4 : Bool) : Nat := if art4_4 then 180 else 120

/-- Art. 8(2a): the award date falls in the window. -/
def inArt8_2aWindow (d : Date) : Bool := decide (art8_2aStart ≤ d) && decide (d ≤ art8_2aEnd)

/-- Art. 8(3): the classes of contracts awarded before the Regulation applied. -/
inductive LegacyClass where
  /-- Art. 8(3)(a): before 26 July 2000, fair competitive tendering. -/
  | a
  /-- Art. 8(3)(b): before 26 July 2000, other procedure. -/
  | b
  /-- Art. 8(3)(c): 26 July 2000 to 2 December 2009, fair competitive tendering. -/
  | c
  /-- Art. 8(3)(d): 26 July 2000 to 23 December 2017, other procedure. -/
  | d
  deriving DecidableEq, Repr

/-- Art. 8(3): the class of a contract by award date and procedure, if any. -/
def legacyClass (awarded : Date) (fairCompetitive : Bool) : Option LegacyClass :=
  if awarded < (⟨2000, 7, 26⟩ : Date) then some (if fairCompetitive then .a else .b)
  else if fairCompetitive then
    (if awarded < (⟨2009, 12, 3⟩ : Date) then some .c else none)
  else if awarded < (⟨2017, 12, 24⟩ : Date) then some .d else none

/-- Art. 8(3), second subparagraph: the longest a legacy contract may run, in months: until
    expiry for (a), at most 30 years for (b) and (c), a duration comparable to Art. 4 for (d)
    (see Assumptions). -/
def legacyMaxMonths (cl : LegacyClass) (trackShareBp : Nat) (art4_4 : Bool) : Option Nat :=
  match cl with
  | .a => none
  | .b | .c => some 360
  | .d => some (if art4_4 then art4_3Months trackShareBp * 3 / 2 else art4_3Months trackShareBp)

/-- Art. 8(3): classes (b) and (c) never run longer than 30 years. -/
theorem legacy_bc_le_30y (cl : LegacyClass) (s : Nat) (e : Bool) {m : Nat}
    (hcl : cl = .b ∨ cl = .c) (h : legacyMaxMonths cl s e = some m) : m ≤ 360 := by
  rcases hcl with rfl | rfl <;> (simp [legacyMaxMonths] at h; omega)

/-- Art. 8(3): an award on 26 July 2000 by fair tendering is in class (c), one day earlier in
    class (a). -/
theorem legacy_boundary :
    legacyClass ⟨2000, 7, 26⟩ true = some .c ∧ legacyClass ⟨2000, 7, 25⟩ true = some .a := by
  decide

/-- Art. 10(1): Regulation 1191/69 applied to freight until 3 December 2012. -/
theorem freight1191End_eq : freight1191End = ⟨2012, 12, 3⟩ := by decide

/-! ## Rolling-stock measures (Art. 5a(2), (3)) and other transport aid (Art. 9(2)) -/

/-- Art. 5a(2)(a) to (d): the measures a competent authority may take, under national law and
    State aid rules, to ensure access to suitable rolling stock. -/
inductive RollingStockMeasure where
  | acquisition | financingGuarantee | takeOverCommitment | pooling
  deriving DecidableEq, Repr

/-- Art. 5a(2)(a) to (c): acquisition, guarantee and take-over are at market price or part of
    the contract under Arts. 4(1)(b) and 6; pooling (d) is cooperation between authorities. -/
def RollingStockMeasure.atMarketPriceOrInContract : RollingStockMeasure → Bool
  | .pooling => false
  | _ => true

/-- Art. 5a(3): rolling stock made available to a new operator: the tender documents include
    the available information on maintenance costs and physical condition. -/
def tenderDocumentsOk (newOperator maintenanceCostInfo conditionInfo : Bool) : Bool :=
  !newOperator || (maintenanceCostInfo && conditionInfo)

/-- Art. 9(2): without prejudice to Arts. 93, 106, 107 and 108 TFEU, Member States may continue
    to grant aid under Art. 93 TFEU meeting transport coordination needs or reimbursing public
    service obligations, outside this Regulation, notably for freight. -/
inductive OtherAidGround where
  | coordinationNeeds | publicServiceReimbursement
  deriving DecidableEq, Repr

/-- Art. 9(2): such aid is assessed under the Treaty, not exempted by Art. 9(1). -/
def otherAidExemptFromNotification (_ : OtherAidGround) : Bool := false

end EuLaw.Transport.PublicServiceContracts
