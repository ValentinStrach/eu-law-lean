import EuLawLean.Competition.BlockExemptions

/-!
# Commission Regulation (EU) 2023/1066: research and development agreements

English OJ text checked via CELLAR (32023R1066, 2 June 2023; no later consolidation).
<https://eur-lex.europa.eu/eli/reg/2023/1066/oj>. Commission Horizontal Guidelines,
2023/C 259/01, paras 75-83, 97-106 and 121:
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52023XC0721(01)>.

`Contract.protectionOn` constructs the agreement used by `BlockExemptions.RnD` from the
parties' actual access terms and any joint exploitation arrangements. Under Art. 2(1)-(2)
the result addresses restrictions within Art. 101(1) TFEU. Absence of block protection
does not determine an infringement or preclude an individual Art. 101(3) assessment.

For Art. 6(3)-(5) assess each contract product or technology on its own market where
separate markets have different first EU marketing dates (Guidelines, para 103). The event-triggered seven years
run through the last protected day computed under Regulation 1182/71 Art. 3, including
the next working day when required. An empty holiday list counts weekends only. Between completion and first
marketing the core treats agreed joint exploitation as continuing. Post-period observations
are for consecutive assessment years starting with the year of actual expiry (using Art. 7
data). A 31 December expiry uses that year's share at the end of the period for Art. 6(5)
and the next year's observation when testing 1 January. A working-day extension into January
moves the first observation to the new year. Arts. 12 and 13 set fixed dates. For the
calculation see <https://eur-lex.europa.eu/eli/reg/1971/1182/oj> and
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62003CJ0171>, paras 30-42.

Party identity, market definition, indispensability, protection/know-how and whether
compensation impedes access are factual findings. Market data are for distinct groups
including connected undertakings: any joint holdings under Art. 7(4) are already allocated
equally among their rights holders. Consistent monetary or physical units must be used
within one market-year. The full connected-undertaking graph, categories of ancillary
IP clauses under Art. 2(3), and individual withdrawal decisions under Arts. 10-11 are
outside scope. Results are before any such withdrawal.
-/

namespace EuLaw.Competition.ResearchAgreements

open EuLaw.Time EuLaw.Competition.BlockExemptions

/-- Art. 3(5): research-only use can be agreed by institutes, academic bodies, or
    commercial research providers which do not normally exploit the results. -/
inductive PartyKind where
  | researchInstitute | academicBody | commercialResearchProvider (normallyExploits : Bool) | other
  deriving DecidableEq, Repr

/-- Art. 3(5): whether this party can agree to confine its use to further research. -/
def PartyKind.canAgreeResearchOnly : PartyKind → Bool
  | .researchInstitute | .academicBody | .commercialResearchProvider false => true
  | _ => false

/-- Art. 3(2), (5)-(6): exploitation access granted to one party under the agreement. -/
inductive ExploitationAccess where
  | full
  | researchOnlyByAgreement
  /-- Access is limited only to the extent of a limitation of exploitation rights lawful
      under this Regulation, e.g. specialisation. -/
  | correspondingToLawfulExploitationRights
  | denied
  deriving DecidableEq, Repr

/-- Arts. 3 and 4: a party's access to final results and to the others' background know-how.
    A non-obstructive compensation finding includes the case where no payment is required. -/
structure PartyTerms where
  kind : PartyKind
  furtherResearchAccess : Bool
  exploitationAccess : ExploitationAccess
  resultingIPAndKnowHowIncluded : Bool
  accessAsSoonAsAvailable : Bool
  resultsFeeNonObstructive : Bool
  needsIndispensableBackground : Bool
  backgroundAccessGranted : Bool
  backgroundFeeNonObstructive : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2), (5)-(6): the permitted limitations concern exploitation. Every party must
    still have access for further research. -/
def PartyTerms.accessForBothPurposes (p : PartyTerms) : Bool :=
  p.furtherResearchAccess &&
    match p.exploitationAccess with
    | .full | .correspondingToLawfulExploitationRights => true
    | .researchOnlyByAgreement => p.kind.canAgreeResearchOnly
    | .denied => false

/-- Art. 4(2)-(3): indispensable background know-how must actually be accessible to
    this party for exploitation, including the effect of any compensation. -/
def PartyTerms.backgroundOk (p : PartyTerms) : Bool :=
  !p.needsIndispensableBackground || (p.backgroundAccessGranted && p.backgroundFeeNonObstructive)

/-- Art. 3: reduce the parties' access terms to the four conjuncts of the common R&D model. -/
def finalAccess (parties : List PartyTerms) : RnD.Access :=
  { fullAccess := parties.all PartyTerms.accessForBothPurposes
    includesIPRAndKnowHow := parties.all (·.resultingIPAndKnowHowIncluded)
    assoonAsAvailable := parties.all (·.accessAsSoonAsAvailable)
    compensationNotImpeding := parties.all (·.resultsFeeNonObstructive) }

/-- Art. 5(2): distribution routes relevant to a specialised producer's duty to fill orders. -/
inductive Distribution where
  | jointTeamOrJointlyEntrusted | producerAloneByAgreement | other
  deriving DecidableEq, Repr

/-- Arts. 5 and 8(b)-(c): terms governing the jointly exploited results. -/
structure JointTerms where
  allResultsIndispensable : Bool
  allResultsProtectedOrKnowHow : Bool
  specialisedProducer : Bool
  mustFillOtherPartiesOrders : Bool
  distribution : Distribution
  jointProduction : Bool
  jointLicensingByJointTeamOrEntrusted : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2)(a)-(b): the order obligation has two distribution exceptions. Joint licensing
    alone does not remove a specialised producer's duty to supply its fellow parties. -/
def JointTerms.ordersOk (j : JointTerms) : Bool :=
  !j.specialisedProducer || j.mustFillOtherPartiesOrders || j.distribution != .other

/-- Art. 8(b)(i)-(ii), (c): joint distribution and joint licensing can qualify for the
    target/price exceptions; a producer distributing alone does not meet the joint-route test. -/
def JointTerms.mode (j : JointTerms) : RnD.Exploitation :=
  { jointProduction := j.jointProduction
    jointDistributionByJointEntity :=
      j.distribution == .jointTeamOrJointlyEntrusted || j.jointLicensingByJointTeamOrEntrusted }

/-- Arts. 1(1)(1), 6(1), (3)-(4): original research is joint or paid-for. An exploitation-only
    follow-on agreement must concern research carried out under that earlier agreement
    between the same parties, and uses the competitive position at that earlier conclusion. -/
inductive ResearchMode where
  | joint | paidFor
  deriving DecidableEq, Repr

/-- Arts. 6(1), (4) and 7(2): total market and disjoint groups measured in the same units.
    The second group covers the financing party's other research partners for the *same*
    contract product or technology, net of any undertaking already in the first group. -/
structure MarketAmounts where
  partiesIncludingFinancier : Nat
  otherPartnersFinancedForSameSubject : Nat
  totalMarket : Nat
  deriving DecidableEq, Repr

/-- Art. 6(1)(a)-(b), (4)(a)-(b): exact joint or paid-for market share, rejecting an
    absent denominator or contradictory totals. -/
def MarketAmounts.share (a : MarketAmounts) (mode : ResearchMode) : Option Rat :=
  let combined := a.partiesIncludingFinancier +
    (if mode == .paidFor then a.otherPartnersFinancedForSameSubject else 0)
  if a.totalMarket == 0 || combined > a.totalMarket then none
  else some ((combined : Rat) / a.totalMarket)

/-- Art. 7(2): data sources for one market in one calendar year. Estimates are admissible
    here only when based on reliable market information. -/
structure YearData where
  salesValue : Option MarketAmounts
  salesVolume : Option MarketAmounts
  reliableEstimate : Option MarketAmounts
  deriving DecidableEq, Repr

/-- Art. 7(2): value precedes volume, then a reliable estimate if both are unavailable. -/
def YearData.share (y : YearData) (mode : ResearchMode) : Option Rat := do
  let source ← y.salesValue.orElse (fun _ => y.salesVolume) |>.orElse (fun _ => y.reliableEstimate)
  source.share mode

/-- Art. 7(3): the preceding calendar year or, when unrepresentative, the three preceding
    calendar years, supplied in recency order. -/
inductive ReferenceYears where
  | representative (previous : YearData)
  | unrepresentative (previous second third : YearData)
  deriving DecidableEq, Repr

/-- Arts. 6-7: average the three yearly shares (not pooled sales), then round *up* only
    for the core model's integer basis points. This preserves the inclusive 25% test
    even for a fractional excess of less than one basis point. -/
def ReferenceYears.thresholdBasisPoints (years : ReferenceYears) (mode : ResearchMode) : Option Nat := do
  let s : Rat ← match years with
    | .representative y => y.share mode
    | .unrepresentative x y z => do
      pure (((← x.share mode) + (← y.share mode) + (← z.share mode)) / 3)
  return (s * 10000).ceil.toNat

/-- Art. 9(1)(a): the rights must be held by the parties in the internal market.
    The two temporal tests differ for background rights relevant to the research and
    for rights which protect its results. Inputs describe the scope of the contractual ban. -/
def noChallengeTerm (partyHeldInInternalMarket relevantToResearch protectsResults
    bansChallengeAfterResearch bansChallengeAfterAgreement : Bool) : RnD.Obligation :=
  if partyHeldInInternalMarket &&
      ((relevantToResearch && bansChallengeAfterResearch) ||
       (protectsResults && bansChallengeAfterAgreement)) then .noChallenge else .other

/-- Art. 9(1)(b): the exception requires both a contractual provision for exploitation
    by a party and actual exploitation in the internal market vis-a-vis third parties. -/
def thirdPartyLicenceBan (agreementProvidesForPartyExploitation actuallyExploitedToThirdPartiesInEU : Bool) :
    RnD.Obligation :=
  .noThirdPartyLicences (agreementProvidesForPartyExploitation && actuallyExploitedToThirdPartiesInEU)

/-- Arts. 1-7, 9 and 12: one agreement, assessed for the product or technology market
    identified by its first marketing and post-period record. `priorAgreementSameParties`
    is absent for the R&D agreement itself, or records the statutory same-parties finding
    for a later agreement solely for joint exploitation of the prior research. -/
structure Contract where
  effectiveFrom : Date
  effectiveUntil : Option Date := none
  /-- One row per distinct party, including any relevant connected undertakings in its group. -/
  parties : List PartyTerms
  mode : ResearchMode
  priorAgreementSameParties : Option Bool := none
  /-- Art. 1(1)(15): at least two actual or realistic potential competitors on the same
      relevant market (potential entry within no more than three years absent the agreement).
      For follow-on exploitation this and the initial markets refer to the prior R&D agreement. -/
  competingAtResearchConclusion : Bool
  initialRelevantMarkets : List ReferenceYears
  jointExploitation : Option JointTerms
  researchEnd : Date
  firstInternalMarketing : Option Date
  /-- Art. 6(4)-(5): complete consecutive assessment-year figures for the product or
      technology market considered. Use `thresholdBasisPoints` for Art. 7 evidence. -/
  postPeriodShares : List Nat
  restrictions : List RnD.Restriction := []
  obligations : List RnD.Obligation := []
  excludedTermsSeverable : Bool := false
  meetsPreviousRegulation : Bool := false
  /-- Art. 6(3), Regulation 1182/71 Arts. 2-3: applicable public holidays for this market's
      first-marketing period, supplied by the assessor. -/
  marketingPeriodHolidays : List Date := []

/-- Arts. 1(1)(1) and 6(1): no initial threshold for non-competitors. For competitors
    require evidence on each relevant product and technology market and use the highest
    share. The list is the complete set of relevant markets determined by the assessor. -/
def Contract.initialShare (c : Contract) : Option Nat :=
  if !c.competingAtResearchConclusion then some 0
  else do
    let shares ← c.initialRelevantMarkets.mapM (·.thresholdBasisPoints c.mode)
    shares.max?

/-- Arts. 1-9: supply the existing R&D decision with final results, indispensable background,
    production and distribution terms. Only evidence of the original competitive position is
    needed here; the share is ignored during the research of non-competitors. -/
def Contract.toAgreement (c : Contract) (initialShare : Nat) : RnD.Agreement :=
  { effectiveFrom := c.effectiveFrom, effectiveUntil := c.effectiveUntil
    competitors := c.competingAtResearchConclusion, shareAtConclusion := initialShare
    access := finalAccess c.parties, preExistingKnowHow := c.parties.all PartyTerms.backgroundOk
    jointExploitation := c.jointExploitation.isSome
    resultsIndispensableAndProtected := c.jointExploitation.all
      (fun j => j.allResultsIndispensable && j.allResultsProtectedOrKnowHow)
    supplyOrdersOk := c.jointExploitation.all JointTerms.ordersOk
    exploitation := (c.jointExploitation.map JointTerms.mode).getD {}
    rndEnd := c.researchEnd, firstMarketing := c.firstInternalMarketing
    postPeriodShares := c.postPeriodShares, restrictions := c.restrictions, obligations := c.obligations
    excludedTermsSeverable := c.excludedTermsSeverable, meetsPreviousRegulation := c.meetsPreviousRegulation
    marketingPeriodHolidays := c.marketingPeriodHolidays }

/-- Arts. 1(1)(1), 2 and 12: qualification and current/old protection. Missing present-day
    market evidence cannot establish the new safe harbour; independent evidence of
    transitional eligibility can still guarantee protection. In that case `.transition` is the
    fallback under Art. 12 if the unproven new conditions are not met. -/
def Contract.protectionOn (c : Contract) (day : Date) : RnD.Protection :=
  if c.parties.length < 2 || !c.priorAgreementSameParties.all
      (fun same => same && c.jointExploitation.isSome) then .notEstablished
  else match c.initialShare with
    | some share => (c.toAgreement share).protectionOn day
    | none =>
      if RnD.transitionalForTerm c.meetsPreviousRegulation c.effectiveFrom c.effectiveUntil day
      then .transition else .notEstablished

/-- Art. 3(2), (5)-(6): limiting exploitation can never excuse withholding research access. -/
theorem research_access_indispensable (p : PartyTerms) (h : p.furtherResearchAccess = false) :
    p.accessForBothPurposes = false := by simp [PartyTerms.accessForBothPurposes, h]

/-- Art. 5(2): specialised production with neither distribution exception requires supply
    orders from the other parties to be fulfilled. -/
theorem specialised_producer_must_supply (j : JointTerms) (hs : j.specialisedProducer = true)
    (hd : j.distribution = .other) : j.ordersOk = j.mustFillOtherPartiesOrders := by
  simp [JointTerms.ordersOk, hs, hd]

/-- Arts. 6(4)-(5), 7(3): absence of an observation for the assessment year cannot establish
    the post-marketing share condition. The grace period is not a presumption about missing data. -/
theorem missing_post_period_share (shares : List Nat) (yearIndex : Nat)
    (h : shares[yearIndex]? = none) : RnD.postPeriodWithinThreshold shares yearIndex = false := by
  simp [RnD.postPeriodWithinThreshold, h]

/-- Art. 9(3): severability of excluded terms is necessary to protect only the remainder. -/
theorem remaining_part_requires_severability (a : RnD.Agreement) (day : Date)
    (h : a.protectionOn day = .severableRemainder) : a.excludedTermsSeverable = true := by
  unfold RnD.Agreement.protectionOn at h
  split at h <;> simp_all
  repeat' split at h <;> simp_all

end EuLaw.Competition.ResearchAgreements
