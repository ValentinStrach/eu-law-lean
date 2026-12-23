import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology

/-!
# Regulation (EU) 2019/712: safeguarding competition in air transport

Source: Regulation (EU) 2019/712 of the European Parliament and of the Council of 17 April 2019
on safeguarding competition in air transport, and repealing Regulation (EC) No 868/2004,
OJ L 123, 10.5.2019, p. 4, ELI <http://data.europa.eu/eli/reg/2019/712/oj>, CELEX 32019R0712.

Version used: the original text, version 32019R0712, unamended. CELLAR lists a single
consolidated version, 02019R0712-20190510 (the original text), and no amending act, so the
text modelled here is the act in force. Text retrieved from CELLAR.

## Modelled

* Art. 1: subject matter (investigations and redressive measures on practices distorting
  competition between Union and third-country air carriers causing or threatening injury to
  Union air carriers) and the preserved provisions (Art. 12 of Regulation (EEC) No 95/93 and
  Art. 20 of Directive 96/67/EC).
* Art. 2: the eleven definitions: air carrier, air transport service, interested party, Member
  State concerned (points (a) and (b)), third-country entity, practices distorting competition,
  threat of injury, discrimination, subsidy (forms (i) to (iv), benefit, specificity), Union air
  carrier, Union air carrier concerned.
* Art. 3: Union interest: all interests taken as a whole, priority to consumer interests and
  connectivity, social factors, elimination of the practice, evidence-supported economic
  analysis, the right of all interested parties to be heard, access to the facts and
  considerations, transmission of the analysis to the European Parliament and the Council.
* Art. 4: initiation by written complaint (Member State, Union air carriers, association) or on
  own initiative, prima facie evidence of practice, injury or threat and causal link, the
  systemic-issue or significant-impact bar, the 60-day insufficiency notice with 45 days to
  supplement, the five-month initiation decision, the notice of initiation with a period of at
  least 30 days, withdrawal before initiation.
* Art. 5: the investigation: scope, connectivity evidence, verification, incomplete
  information, rejected evidence, Member State support, third-country investigations with
  consent and without objection, hearings, consultation of non-confidential information.
* Art. 6: suspension: discretionary suspension for dispute settlement (12-month elimination
  trigger), mandatory suspension within 15 days (all Art. 2(4)(b) Member States opting in, no
  Art. 2(4)(a) Member State objecting), the five resumption cases of Art. 6(3): 3 months, outcome
  not enforced, request of all Member States concerned, 12 months, and 9 months prolongable by at
  most 3 months in urgency cases.
* Art. 7: cooperation of the Member State concerned: meetings notified with agenda, dispute
  settlement reported, Commission invited.
* Art. 8: confidentiality: good cause, non-confidential summaries, purpose limitation (with the
  own-investigation exception), no revelation without permission, disregard of unjustified
  requests, court disclosure of reasons, Member State measures.
* Art. 9: findings, provisional or final, affirmative or negative, on the facts available in
  case of non-cooperation; false or misleading information disregarded.
* Art. 10: disclosure of the essential facts and considerations no later than one month before
  the Art. 16 committee is convened; additional information considered only within at least
  14 days.
* Art. 11: proceedings concluded within 20 months, investigation within 12 months, 9 months in
  urgency cases, suspensions not counted, prolongation of the investigation added to the
  proceedings, resumption within at most 6 months.
* Art. 12: determination of injury (evidence, carrier and market factors, investigation period
  including the alleged period, other factors disregarded) and of threat of injury (clear
  evidence, foreseeable, very likely, imminent, attributable beyond reasonable doubt, totality of
  factors).
* Art. 13: termination without redressive measures on withdrawal (unless the Commission
  continues on its own initiative) or on any of the grounds (a) to (d), with a statement of
  reasons published in the Official Journal.
* Art. 14: redressive measures: mandatory on injury, discretionary on threat of injury (not in
  force before actual injury), financial duties or operational measures of equivalent or lesser
  value, reciprocal operational measures preferred, proportionality to the injury, traffic rights
  excluded, no violation of agreements, statement of reasons published.
* Art. 15: review: measures remain in force only as long as necessary, review triggers,
  assessment of practice, injury and causal link, regular written reports, repeal, amendment or
  maintenance under the examination procedure.
* Art. 16: committee procedure under Regulation (EU) No 182/2011 (examination procedure), with
  no opinion barring adoption of the draft.
* Art. 17: regular reports to the European Parliament and the Council, with due regard to
  Art. 8 confidentiality; the institutions may invite the Commission to explain.
* Art. 18: repeal of Regulation (EC) No 868/2004; references to it construed as references to
  this Regulation.
* Art. 19: entry into force on the twentieth day following publication (10.5.2019), that is
  30.5.2019; binding in its entirety and directly applicable in all Member States.

## Units

Amounts in euro cents, durations in whole days or months, ownership of licences as a Member
State index. Deadlines are computed with Regulation (EEC, Euratom) No 1182/71
(`Reg1182_71.periodEndDate`): the day of the event does not count and a period ending on a
Saturday, Sunday or listed public holiday ends on the next working day.

## Assumptions

1. Art. 4(6): the 60-day and 45-day periods run from the lodging of the complaint and from the
   insufficiency notice respectively, both computed under Regulation 1182/71.
2. Art. 4(7): "within a maximum period of five months of the lodging of the complaint" is a
   five-month period from the lodging date under Regulation 1182/71.
3. Art. 10(1): "no later than one month before the Committee is convened" is read as: a
   disclosure on day `d` ahead of a meeting on day `comm` is timely when one calendar month from
   `d` does not go past `comm` (`disclosureTimely`), with the end-of-month clamping of
   `Date.addMonths`.
4. Art. 16(3): "the third subparagraph of Article 5(4) of Regulation (EU) No 182/2011 shall
   apply" is the basic act providing that no opinion bars adoption, modelled as
   `Context.noOpinionBars` in `EuLaw.Institutions.Comitology`.
-/

namespace EuLaw.Aviation.AirTransportCompetition

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal EuLaw.Institutions.Comitology

/-! ## Art. 1: subject matter -/

/-- Art. 1(1): the Regulation lays down rules on the conduct of investigations by the
    Commission and on the adoption of redressive measures, relating to practices distorting
    competition between Union air carriers and third-country air carriers and causing, or
    threatening to cause, injury to Union air carriers. -/
structure Scope where
  /-- Investigations by the Commission are covered. -/
  investigations : Bool := true
  /-- Redressive measures are covered. -/
  redressiveMeasures : Bool := true
  /-- Only practices between Union air carriers and third-country air carriers. -/
  unionAndThirdCountryCarriers : Bool := true
  /-- Causing or threatening to cause injury to Union air carriers. -/
  injuryToUnionAirCarriers : Bool := true
  deriving DecidableEq, Repr

/-- Art. 1(1): the full subject matter. -/
def Scope.full (s : Scope) : Bool :=
  s.investigations && s.redressiveMeasures && s.unionAndThirdCountryCarriers &&
  s.injuryToUnionAirCarriers

/-- Art. 1(2): this Regulation applies without prejudice to Art. 12 of Regulation (EEC) No 95/93
    (slot allocation) and Art. 20 of Directive 96/67/EC (groundhandling). -/
def preservedProvisions : List String := ["31993R0095 Art. 12", "31996L0067 Art. 20"]

theorem subjectMatter_full : Scope.full
    { investigations := true, redressiveMeasures := true, unionAndThirdCountryCarriers := true,
      injuryToUnionAirCarriers := true } = true := by
  simp [Scope.full]

/-! ## Art. 2: definitions -/

/-- Art. 2(2): an air transport service is a flight or a series of flights carrying passengers,
    cargo or mail for remuneration or hire. -/
def airTransportService (passengers cargo mail remunerationOrHire : Bool) : Bool :=
  (passengers || cargo || mail) && remunerationOrHire

theorem airTransportService_needs_carriage_and_remuneration (p c m r : Bool) :
    airTransportService p c m r = true ↔ (p = true ∨ c = true ∨ m = true) ∧ r = true := by
  cases p <;> cases c <;> cases m <;> cases r <;> simp [airTransportService]

/-- Art. 2(3): an interested party is any natural or legal person, or any official body, whether
    or not it has its own legal personality, that is likely to have a significant interest in the
    result of proceedings, including air carriers. -/
def interestedParty (significantInterestInResult : Bool) : Bool := significantInterestInResult

/-- Art. 2(4): a Member State concerned. -/
structure MemberStateConcerned where
  /-- Art. 2(4)(a): the Member State which granted the operating licence to the Union air
      carriers concerned pursuant to Regulation (EC) No 1008/2008. -/
  grantedOperatingLicence : Bool
  /-- Art. 2(4)(b): the Member State under whose air transport agreement, air services agreement
      or any other agreement containing provisions on air transport services with the third
      country concerned the Union air carriers concerned operate. -/
  agreementWithThirdCountry : Bool
  deriving DecidableEq, Repr

/-- Art. 2(4): any Member State satisfying point (a) or point (b) is a Member State concerned. -/
def MemberStateConcerned.concerned (m : MemberStateConcerned) : Bool :=
  m.grantedOperatingLicence || m.agreementWithThirdCountry

/-- Art. 2(5): a third-country entity is any natural or legal person, or official body, under
    the jurisdiction of a third country, directly or indirectly involved in air transport
    services or related services or in providing infrastructure or services used to provide
    them. -/
def thirdCountryEntity (underThirdCountryJurisdiction directlyOrIndirectlyInvolved : Bool) : Bool :=
  underThirdCountryJurisdiction && directlyOrIndirectlyInvolved

/-- Art. 2(6): practices distorting competition are discrimination and subsidies. -/
inductive DistortingPractice where
  /-- Art. 2(8): discrimination. -/
  | discrimination
  /-- Art. 2(9): subsidy. -/
  | subsidy
  deriving DecidableEq, Repr

/-- Art. 2(8): discrimination: differentiation of any kind without objective justification in
    respect of the supply of goods or services, including public services, employed for the
    operation of air transport services, or in respect of their treatment by the relevant
    public authorities. -/
structure Discrimination where
  differentiation : Bool
  objectiveJustification : Bool
  deriving DecidableEq, Repr

/-- Art. 2(8): discrimination is differentiation without objective justification. -/
def Discrimination.isDiscrimination (d : Discrimination) : Bool :=
  d.differentiation && !d.objectiveJustification

theorem justified_differentiation_not_discrimination (d : Discrimination)
    (h : d.objectiveJustification = true) : d.isDiscrimination = false := by
  simp [Discrimination.isDiscrimination, h]

/-- Art. 2(9)(a): the four forms of a financial contribution granted by a government or other
    public organisation of a third country. -/
inductive SubsidyForm where
  /-- Art. 2(9)(a)(i): direct or potential direct transfer of funds or liabilities (grants,
      loans, equity infusion, loan guarantees, setting-off of losses, compensation). -/
  | transferOfFunds
  /-- Art. 2(9)(a)(ii): revenue otherwise due is foregone or not collected (preferential tax
      treatment, fiscal incentives, tax credits). -/
  | revenueForegone
  /-- Art. 2(9)(a)(iii): provision or purchase of goods or services. -/
  | goodsOrServices
  /-- Art. 2(9)(a)(iv): payments to a funding mechanism, or entrusting or directing a private
      body to carry out the functions of points (i) to (iii). -/
  | fundingMechanism
  deriving DecidableEq, Repr

/-- Art. 2(9): a subsidy is a financial contribution by a government or other public
    organisation of a third country that confers a benefit and is specific. -/
structure Subsidy where
  form : SubsidyForm
  byThirdCountryGovernmentOrPublicBody : Bool
  /-- Art. 2(9)(b): conferring a benefit. -/
  confersBenefit : Bool
  /-- Art. 2(9)(c): limited, in law or in fact, to an entity or industry or group of entities or
      industries within the jurisdiction of the granting authority. -/
  specific : Bool
  deriving DecidableEq, Repr

/-- Art. 2(9): all three elements are required for a subsidy. -/
def Subsidy.isSubsidy (s : Subsidy) : Bool :=
  s.byThirdCountryGovernmentOrPublicBody && s.confersBenefit && s.specific

theorem subsidy_requires_all_elements (s : Subsidy) (h : s.isSubsidy = true) :
    s.byThirdCountryGovernmentOrPublicBody = true ∧ s.confersBenefit = true ∧ s.specific = true := by
  simp only [Subsidy.isSubsidy, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- Art. 2(9) counterexample: a general measure not limited to specific entities is not a
    subsidy. -/
theorem nonspecific_contribution_not_subsidy (s : Subsidy) (h : s.specific = false) :
    s.isSubsidy = false := by
  simp [Subsidy.isSubsidy, h]

/-- Art. 2(7): a threat of injury: development into injury clearly foreseeable, very likely and
    imminent, attributable beyond reasonable doubt to an action or decision by a third country
    or a third-country entity. -/
structure ThreatOfInjury where
  clearlyForeseeable : Bool
  veryLikely : Bool
  imminent : Bool
  attributableBeyondReasonableDoubt : Bool
  deriving DecidableEq, Repr

/-- Art. 2(7): all four elements are required. -/
def ThreatOfInjury.isThreat (t : ThreatOfInjury) : Bool :=
  t.clearlyForeseeable && t.veryLikely && t.imminent && t.attributableBeyondReasonableDoubt

/-- Art. 2(1) and 2(10): an air carrier; a Union air carrier is an air carrier with a valid
    operating licence granted by a Member State in accordance with Regulation (EC) No 1008/2008. -/
structure AirCarrier where
  /-- Index of the Member State that granted the operating licence, if any. -/
  licensingMemberState : Option Nat
  deriving DecidableEq, Repr

/-- Art. 2(10): a Union air carrier holds a valid operating licence granted by a Member State. -/
def AirCarrier.isUnion (c : AirCarrier) : Bool := c.licensingMemberState.isSome

theorem union_iff_licence (c : AirCarrier) : c.isUnion = true ↔ c.licensingMemberState.isSome := by
  simp [AirCarrier.isUnion]

/-- Art. 2(11): the Union air carrier concerned: the air carrier allegedly subject to an injury
    or a threat of injury pursuant to point (b) of Art. 4(1). -/
structure UnionAirCarrierConcerned where
  carrier : AirCarrier
  allegedlyInjured : Bool
  deriving DecidableEq, Repr

/-- Art. 2(11): the concerned carrier must be a Union air carrier and allegedly injured. -/
def UnionAirCarrierConcerned.isConcerned (u : UnionAirCarrierConcerned) : Bool :=
  u.carrier.isUnion && u.allegedlyInjured

/-! ## Art. 3: Union interest -/

/-- Art. 3(1) to (3): the determination of the Union interest for the purpose of point (b) of
    Art. 13(2). -/
structure UnionInterest where
  /-- Art. 3(1): appreciation of all the various relevant interests, taken as a whole. -/
  allInterestsAsWhole : Bool
  /-- Art. 3(1): priority given to the need to protect consumer interests and to maintain a high
      level of connectivity for passengers and for the Union. -/
  priorityConsumersAndConnectivity : Bool
  /-- Art. 3(1): relevant social factors in the whole aviation chain may be taken into account. -/
  socialFactors : Bool
  /-- Art. 3(1): consideration of the need to eliminate the practice distorting competition, to
      restore effective and fair competition and to avoid distortion of the internal market. -/
  eliminatePracticeRestoreCompetition : Bool
  /-- Art. 3(2): the determination is based on an economic analysis using information collected
      from the interested parties, taken into account only where supported by actual evidence. -/
  evidenceSupported : Bool
  /-- Art. 3(3): made only where all interested parties have been given the opportunity to make
      themselves known, present views in writing, submit information or apply to be heard within
      the time limits of point (b) of Art. 4(8). -/
  allPartiesGivenOpportunity : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1) to (3): a valid Union interest determination. -/
def UnionInterest.valid (u : UnionInterest) : Bool :=
  u.allInterestsAsWhole && u.priorityConsumersAndConnectivity &&
  u.eliminatePracticeRestoreCompetition && u.evidenceSupported && u.allPartiesGivenOpportunity

theorem unionInterest_requires_priority (u : UnionInterest) (h : u.valid = true) :
    u.priorityConsumersAndConnectivity = true := by
  cases hp : u.priorityConsumersAndConnectivity
  · simp [UnionInterest.valid, hp] at h
  · rfl

/-- Art. 3(4): interested parties may request that the facts and considerations on which
    decisions are likely to be based are made available to them, to the extent possible in
    accordance with Art. 8. -/
def factsAvailableOnRequest (requested confidentialityRespected : Bool) : Bool :=
  !requested || confidentialityRespected

/-- Art. 3(5): the economic analysis is transmitted, for information, to the European Parliament
    and to the Council. -/
def analysisTransmitted (toParliament toCouncil : Bool) : Bool := toParliament && toCouncil

/-! ## Art. 4: initiation of proceedings -/

/-- Art. 4(1): who may set proceedings in motion. -/
inductive ComplaintSource where
  /-- A Member State. -/
  | memberState
  /-- One or more Union air carriers. -/
  | unionAirCarriers
  /-- An association of Union air carriers. -/
  | associationOfUnionAirCarriers
  /-- The Commission's own initiative. -/
  | ownInitiative
  deriving DecidableEq, Repr

/-- Art. 4(1): a complaint and its prima facie elements. -/
structure Complaint where
  source : ComplaintSource
  /-- A written complaint (not required for own-initiative proceedings). -/
  written : Bool
  /-- Art. 4(1)(a): prima facie practice distorting competition, adopted by a third country or a
      third-country entity. -/
  practiceByThirdCountryOrEntity : Bool
  /-- Art. 4(1)(b): prima facie injury or threat of injury to one or more Union air carriers. -/
  injuryOrThreat : Bool
  /-- Art. 4(1)(c): prima facie causal link between the alleged practice and the alleged injury
      or threat of injury. -/
  causalLink : Bool
  /-- Art. 4(4): the facts put forward raise a systemic issue. -/
  systemicIssue : Bool
  /-- Art. 4(4): the facts have a significant impact on one or more Union air carriers. -/
  significantImpact : Bool
  /-- The date on which the complaint was lodged. -/
  lodged : Date
  /-- Art. 4(9): withdrawn prior to the initiation of the investigation. -/
  withdrawnBeforeInitiation : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1): prima facie evidence of all three circumstances (a), (b) and (c). -/
def Complaint.primaFacie (c : Complaint) : Bool :=
  c.practiceByThirdCountryOrEntity && c.injuryOrThreat && c.causalLink

/-- Art. 4(1): an investigation is initiated following a written complaint by a Member State, one
    or more Union air carriers or an association of Union air carriers, or on the Commission's
    own initiative, if there is prima facie evidence of all three circumstances. -/
def Complaint.admissible (c : Complaint) : Bool :=
  (c.source == .ownInitiative || c.written) && c.primaFacie

/-- Art. 4(4): where the facts put forward neither raise a systemic issue nor have a significant
    impact on one or more Union air carriers, the Commission shall decide not to initiate an
    investigation. -/
def Complaint.shallNotInitiate (c : Complaint) : Bool :=
  c.admissible && !(c.systemicIssue || c.significantImpact)

/-- Art. 4(6): where the evidence presented is insufficient, the Commission informs the
    complainant within 60 days of the date on which the complaint was lodged (Regulation
    1182/71: the day of lodging does not count). -/
def insufficiencyNoticeDeadline (hol : List Date) (c : Complaint) : Date :=
  periodEndDate hol c.lodged (.days 60)

/-- Art. 4(6): the complainant is then given 45 days to provide additional evidence. -/
def additionalEvidenceDeadline (hol : List Date) (notice : Date) : Date :=
  periodEndDate hol notice (.days 45)

/-- Art. 4(7): subject to Art. 4(4) and (6), the Commission decides whether to initiate an
    investigation within a maximum period of five months of the lodging of the complaint. -/
def initiationDecisionDeadline (hol : List Date) (c : Complaint) : Date :=
  periodEndDate hol c.lodged (.months 5)

/-- Art. 4(8)(b): the notice of initiation states a period of at least 30 days within which
    interested parties may make themselves known, present views, submit information or apply to
    be heard. -/
def minNoticePeriodDays : Nat := 30

/-- Art. 4(9): a complaint withdrawn prior to the initiation of the investigation is considered
    not to have been lodged, without prejudice to the Commission's own initiative under
    Art. 4(1). -/
def Complaint.consideredLodged (c : Complaint) : Bool := !c.withdrawnBeforeInitiation

theorem primaFacie_needs_all_three (c : Complaint) (h : c.primaFacie = true) :
    c.practiceByThirdCountryOrEntity = true ∧ c.injuryOrThreat = true ∧ c.causalLink = true := by
  simp only [Complaint.primaFacie, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- Art. 4(1) counterexample: without a causal link the complaint is not admissible. -/
theorem no_causal_link_not_admissible (c : Complaint) (h : c.causalLink = false) :
    c.admissible = false := by
  simp [Complaint.admissible, Complaint.primaFacie, h]

/-- Art. 4(1): own-initiative proceedings need no written complaint. -/
theorem own_initiative_needs_no_writing (c : Complaint) (h : c.source = .ownInitiative)
    (hp : c.primaFacie = true) : c.admissible = true := by
  simp [Complaint.admissible, h, hp]

/-- Art. 4(1) counterexample: a written complaint source without writing is not admissible. -/
theorem unwritten_complaint_not_admissible (c : Complaint) (h : c.source = .memberState)
    (hw : c.written = false) (hp : c.primaFacie = true) : c.admissible = false := by
  simp [Complaint.admissible, h, hw, hp]

/-- Art. 4(4): neither a systemic issue nor a significant impact means no initiation. -/
theorem no_systemic_no_impact_no_initiation (c : Complaint) (hs : c.systemicIssue = false)
    (hi : c.significantImpact = false) (ha : c.admissible = true) : c.shallNotInitiate = true := by
  simp [Complaint.shallNotInitiate, hs, hi, ha]

/-- Art. 4(6): the insufficiency notice deadline is at least 60 days after the lodging. -/
theorem insufficiency_deadline_ge (hol : List Date) (c : Complaint) :
    c.lodged.toDays + 60 ≤ (insufficiencyNoticeDeadline hol c).toDays := by
  simp only [insufficiencyNoticeDeadline, periodEndDate, Date.toDays_ofDays]
  exact days_le_periodEnd hol c.lodged 60

/-- Art. 4(6): the additional-evidence deadline is at least 45 days after the notice. -/
theorem additional_evidence_deadline_ge (hol : List Date) (notice : Date) :
    notice.toDays + 45 ≤ (additionalEvidenceDeadline hol notice).toDays := by
  simp only [additionalEvidenceDeadline, periodEndDate, Date.toDays_ofDays]
  exact days_le_periodEnd hol notice 45

/-- Art. 4(7): the initiation decision deadline is at least five months after the lodging. -/
theorem initiation_deadline_ge (hol : List Date) (c : Complaint) :
    (c.lodged.addMonths 5).toDays ≤ (initiationDecisionDeadline hol c).toDays := by
  simp only [initiationDecisionDeadline, periodEndDate, Date.toDays_ofDays]
  exact lastDay_le_periodEnd hol c.lodged (.months 5)

/-- Art. 4(8)(b): the period stated in the notice of initiation is at least 30 days. -/
theorem min_notice_period : 30 ≤ minNoticePeriodDays := by
  decide

/-- Art. 4(9): a complaint withdrawn before initiation is not considered lodged. -/
theorem withdrawn_not_lodged (c : Complaint) (h : c.withdrawnBeforeInitiation = true) :
    c.consideredLodged = false := by
  simp [Complaint.consideredLodged, h]

/-! ## Art. 5: the investigation -/

/-- Art. 5(1) to (10): the conduct of the investigation. -/
structure Investigation where
  /-- Art. 5(1): following the initiation of proceedings, the Commission begins an
      investigation. -/
  begun : Bool
  /-- Art. 5(2): the investigation determines whether a practice distorting competition adopted
      by a third country or third-country entity has caused injury or threat of injury to the
      Union air carriers concerned. -/
  determinesCause : Bool
  /-- Art. 5(3): evidence of a possible negative impact on the air connectivity of a region, a
      Member State or a group of Member States is taken into account in the Union interest
      determination of Art. 3. -/
  connectivityInUnionInterest : Bool
  /-- Art. 5(4): all necessary information is sought and its accuracy verified. -/
  informationSoughtAndVerified : Bool
  /-- Art. 5(5): incomplete information is taken into account, provided it is neither false nor
      misleading. -/
  incompleteAcceptedNeitherFalseNorMisleading : Bool
  /-- Art. 5(6): where evidence or information is not accepted, the supplying party is informed
      immediately of the reasons and may provide further explanations within a specified time
      limit. -/
  rejectionExplained : Bool
  /-- Art. 5(7): the Member States concerned support the investigation on request. -/
  memberStateSupport : Bool
  /-- Art. 5(8): an investigation in the territory of a third country requires the consent of
      the third-country entity concerned. -/
  thirdCountryEntityConsent : Bool
  /-- Art. 5(8): the government of the third country must have been officially notified and not
      have raised any objection. -/
  thirdCountryGovernmentNotifiedNoObjection : Bool
  /-- Art. 5(9): parties that made themselves known within the time limits are heard on request
      if they are interested parties. -/
  timelyPartiesHeard : Bool
  /-- Art. 5(10): all information made available to the Commission, except internal documents and
      confidential information within the meaning of Art. 8, may be consulted on written
      request. -/
  nonConfidentialInfoConsultable : Bool
  deriving DecidableEq, Repr

/-- Art. 5(8): an investigation in the territory of a third country is possible only with both
    the consent of the third-country entity concerned and the official notification of the
    government without objection. -/
def Investigation.thirdCountryVisitPossible (i : Investigation) : Bool :=
  i.thirdCountryEntityConsent && i.thirdCountryGovernmentNotifiedNoObjection

theorem thirdCountryVisit_requires_consent_and_notification (i : Investigation)
    (h : i.thirdCountryVisitPossible = true) :
    i.thirdCountryEntityConsent = true ∧ i.thirdCountryGovernmentNotifiedNoObjection = true := by
  simp [Investigation.thirdCountryVisitPossible] at h; exact h

/-- Art. 5(8) counterexample: the consent of the entity alone is not enough. -/
theorem consent_alone_insufficient (i : Investigation) (hc : i.thirdCountryEntityConsent = true)
    (hn : i.thirdCountryGovernmentNotifiedNoObjection = false) :
    i.thirdCountryVisitPossible = false := by
  simp [Investigation.thirdCountryVisitPossible, hc, hn]

/-! ## Art. 6: suspension -/

/-- Art. 6(1): the Commission may suspend the investigation where it appears more appropriate to
    address the practice exclusively under the dispute settlement procedures of an applicable
    agreement; it must notify the Member States of the suspension. -/
def maySuspendForDisputeSettlement (moreAppropriate memberStatesNotified : Bool) : Bool :=
  moreAppropriate && memberStatesNotified

/-- Art. 6(1)(a): the Commission may resume where the dispute settlement procedure has led to a
    final and binding infringement finding but corrective action has not been taken promptly or
    within the period provided for. -/
def resumeAfterBindingFindingWithoutCorrectiveAction
    (findingFinalAndBinding correctiveActionTaken : Bool) : Bool :=
  findingFinalAndBinding && !correctiveActionTaken

/-- Art. 6(1)(b): the Commission may resume where the practice distorting competition has not
    been eliminated within 12 months from the date of suspension of the investigation. -/
def suspensionEliminationMonths : Nat := 12

/-- Art. 6(2): mandatory suspension where, within 15 days from the notification of the
    initiation of the investigation, all Member States concerned under Art. 2(4)(b) have notified
    their intention to address the practice exclusively under dispute settlement and none of the
    Member States concerned under Art. 2(4)(a) has objected. -/
def mandatorySuspensionWindowDays : Nat := 15

/-- Art. 6(2): the two conditions of the mandatory suspension. -/
def mandatorySuspension (withinWindow allAgreementStatesOptIn noLicensingStateObjects : Bool) : Bool :=
  withinWindow && allAgreementStatesOptIn && noLicensingStateObjects

/-- Art. 6(3)(a): the Commission may resume where the Member States concerned under Art. 2(4)(b)
    have not initiated the dispute settlement procedure within three months from their
    notification. -/
def disputeInitiationMonths : Nat := 3

/-- Art. 6(3)(d): the Commission may resume where the practice has not been eliminated within
    12 months of the notification under Art. 6(2)(a). -/
def notificationEliminationMonths : Nat := 12

/-- Art. 6(3)(e): in the urgency cases of Art. 11(3), the Commission may resume where the
    practice has not been eliminated within nine months of the notification. -/
def urgentResumeMonths : Nat := 9

/-- Art. 6(3)(e): at the request of a Member State concerned, the nine-month period may be
    prolonged in duly justified cases by a maximum of three months. -/
def urgentResumeProlongationMonths : Nat := 3

/-- Art. 6(3)(e): the longest possible urgent resumption period: nine months plus three. -/
def urgentResumeMaxMonths : Nat := urgentResumeMonths + urgentResumeProlongationMonths

/-- Art. 6(3): the facts on which the Commission may resume an investigation suspended under
    Art. 6(2). Elapsed times are whole months since the notification of Art. 6(2)(a). -/
structure ResumptionFacts where
  /-- Whole months elapsed since the notification of Art. 6(2)(a). -/
  monthsSinceNotification : Nat
  /-- Art. 6(3)(a): the Art. 2(4)(b) Member States initiated the dispute settlement procedure. -/
  disputeInitiated : Bool
  /-- Art. 6(3)(b): those Member States notify that the outcome of the dispute settlement has not
      been enforced correctly and expeditiously. -/
  outcomeNotEnforced : Bool
  /-- Art. 6(3)(c): all the Member States concerned ask the Commission to resume. -/
  allMemberStatesAsk : Bool
  /-- Art. 6(3)(d) and (e): the practice distorting competition has been eliminated. -/
  practiceEliminated : Bool
  /-- Art. 6(3)(e): a case of urgency under Art. 11(3). -/
  urgent : Bool
  /-- Art. 6(3)(e): months by which the nine-month period was prolonged, at most three. -/
  prolongation : Nat
  deriving DecidableEq, Repr

/-- Art. 6(3)(a) to (e): any one of the five cases allows the Commission to resume. -/
def ResumptionFacts.mayResume (f : ResumptionFacts) : Bool :=
  (!f.disputeInitiated && decide (disputeInitiationMonths ≤ f.monthsSinceNotification)) ||
  f.outcomeNotEnforced || f.allMemberStatesAsk ||
  (!f.practiceEliminated && decide (notificationEliminationMonths ≤ f.monthsSinceNotification)) ||
  (f.urgent && !f.practiceEliminated &&
    decide (urgentResumeMonths + min f.prolongation urgentResumeProlongationMonths ≤
      f.monthsSinceNotification))

/-- Art. 6(3)(b): an outcome that is not enforced correctly allows resumption at any time. -/
theorem outcome_not_enforced_may_resume (f : ResumptionFacts) (h : f.outcomeNotEnforced = true) :
    f.mayResume = true := by
  simp [ResumptionFacts.mayResume, h]

/-- Art. 6(3)(c): a request of all the Member States concerned allows resumption at any time. -/
theorem all_member_states_ask_may_resume (f : ResumptionFacts) (h : f.allMemberStatesAsk = true) :
    f.mayResume = true := by
  simp [ResumptionFacts.mayResume, h]

theorem urgent_resume_max_is_twelve : urgentResumeMaxMonths = 12 := by
  decide

theorem resume_periods_ordered : disputeInitiationMonths < urgentResumeMonths ∧
    urgentResumeMonths < suspensionEliminationMonths ∧
    suspensionEliminationMonths = notificationEliminationMonths := by
  decide

/-- Art. 6(3)(e): any prolongation within the three-month cap keeps the total within the
    twelve-month maximum. -/
theorem urgent_resume_within_cap (prolongation : Nat)
    (h : prolongation ≤ urgentResumeProlongationMonths) :
    urgentResumeMonths + prolongation ≤ urgentResumeMaxMonths := by
  simp only [urgentResumeMonths, urgentResumeProlongationMonths, urgentResumeMaxMonths] at h ⊢
  omega

/-! ## Art. 7: cooperation with the Member States -/

/-- Art. 7(1) and (2): the cooperation duties of the Member State concerned, which apply in the
    mandatory suspension cases of Art. 6(2). -/
structure MemberStateCooperation where
  /-- Art. 7(1): all relevant meetings in the framework of the agreement are notified to the
      Commission, with the agenda and all relevant information. -/
  meetingsNotifiedWithAgenda : Bool
  /-- Art. 7(2): the Commission is kept informed of the conduct of any dispute settlement
      procedure. -/
  disputeSettlementReported : Bool
  /-- Art. 7(2): where appropriate, the Commission is invited to attend those procedures. -/
  commissionInvitedWhereAppropriate : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): the mandatory duties. -/
def MemberStateCooperation.compliant (m : MemberStateCooperation) : Bool :=
  m.meetingsNotifiedWithAgenda && m.disputeSettlementReported

/-! ## Art. 8: confidentiality -/

/-- Art. 8(1) to (5): the confidentiality regime. -/
structure Confidentiality where
  /-- Art. 8(1): information which is by nature confidential is treated as confidential if good
      cause is shown. -/
  goodCauseShown : Bool
  /-- Art. 8(2): a sufficiently detailed non-confidential summary is provided, or exceptionally
      a statement of the reasons why a summary is not possible. -/
  nonConfidentialSummary : Bool
  /-- Art. 8(3): information received is used only for the purpose for which it was requested;
      it may still be used to initiate another investigation under this Regulation. -/
  usedOnlyForRequestedPurpose : Bool
  /-- Art. 8(4): confidential information is not revealed without the specific permission of the
      submitting party. -/
  notRevealedWithoutPermission : Bool
  /-- Art. 8(5): where a confidentiality request is not justified and the supplier is unwilling
      to make the information public, the information may be disregarded. -/
  unjustifiedRequestDisregarded : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1) to (4): the core confidentiality duties. -/
def Confidentiality.coreDuties (c : Confidentiality) : Bool :=
  c.goodCauseShown && c.nonConfidentialSummary && c.usedOnlyForRequestedPurpose &&
  c.notRevealedWithoutPermission

/-- Art. 8(3): information received in one investigation may be used to initiate another
    investigation under this Regulation. -/
def mayInitiateAnotherInvestigation : Bool := true

/-- Art. 8(6): disclosure of the reasons on which decisions are based, and of the evidence relied
    on, is allowed in court proceedings where necessary to explain those reasons, taking into
    account the legitimate interest that business or government secrets not be divulged. -/
def courtDisclosureOfReasons (necessary legitimateInterestRespected : Bool) : Bool :=
  necessary && legitimateInterestRespected

/-! ## Art. 9: basis of findings in case of non-cooperation -/

/-- Art. 9: provisional or final findings. -/
inductive FindingStage where
  | provisional
  | final
  deriving DecidableEq, Repr

/-- Art. 9: affirmative or negative findings. -/
inductive FindingSign where
  | affirmative
  | negative
  deriving DecidableEq, Repr

/-- Art. 9: where access to the necessary information is refused or not provided within the time
    limits, or the investigation is significantly impeded, provisional or final findings,
    affirmative or negative, may be made on the basis of the facts and evidence available. -/
def findingsOnAvailableFacts (accessRefused notProvidedInTime significantlyImpeded : Bool) : Bool :=
  accessRefused || notProvidedInTime || significantlyImpeded

/-- Art. 9: where the Commission finds that false or misleading information has been submitted,
    such information is disregarded. -/
def disregardedIfFalseOrMisleading (isFalse isMisleading : Bool) : Bool :=
  isFalse || isMisleading

/-! ## Art. 10: disclosure -/

/-- Art. 10(1): the essential facts and considerations on the basis of which the Commission
    intends to adopt redressive measures, or to terminate the proceedings without redressive
    measures, are disclosed no later than one month before the Art. 16 committee is convened
    (Assumption 3): a disclosure on day `d` ahead of a meeting on day `comm` is timely when one
    calendar month from `d` does not go past `comm`. -/
def disclosureTimely (d comm : Date) : Bool := decide (d.addMonths 1 ≤ comm)

/-- Art. 10(1): a disclosure exactly one month before the committee meeting is timely. -/
theorem disclosure_exactly_one_month_before_timely (d : Date) :
    disclosureTimely d (d.addMonths 1) = true := by
  simp only [disclosureTimely, decide_eq_true_eq]
  exact Nat.le_refl _

/-- Art. 10(3): additional information provided after disclosure is taken into consideration only
    if received within a period set by the Commission, which is at least 14 days (a shorter
    period may be set for an additional final disclosure, with due consideration of urgency). -/
def minAdditionalInfoDays : Nat := 14

theorem min_additional_info : 14 ≤ minAdditionalInfoDays := by
  decide

/-! ## Art. 11: duration of proceedings and suspension -/

/-- Art. 11(1): the proceedings shall be concluded within 20 months (prolongable in duly
    justified cases). -/
def proceedingsMonths : Nat := 20

/-- Art. 11(2): the investigation shall be concluded within 12 months (prolongable in duly
    justified cases). -/
def investigationMonths : Nat := 12

/-- Art. 11(3): in cases of urgency, where the injury to Union air carriers might be
    irreversible, the proceedings may be shortened to nine months. -/
def urgentProceedingsMonths : Nat := 9

/-- Art. 11(5): the Commission resumes suspended proceedings if the practice, injury or threat
    has not been eliminated following a reasonable period of at most six months. -/
def resumeDeadlineMonths : Nat := 6

theorem durations_ordered : urgentProceedingsMonths < investigationMonths ∧
    investigationMonths < proceedingsMonths ∧ resumeDeadlineMonths < investigationMonths := by
  decide

/-- Art. 11(2): where the 12-month investigation period is prolonged by `p` months, the
    prolongation is added to the 20-month duration of the proceedings. -/
def totalProceedingsMonths (prolongation : Nat) : Nat := proceedingsMonths + prolongation

theorem prolongation_added_to_proceedings :
    proceedingsMonths + 5 = totalProceedingsMonths 5 := by
  rfl

theorem total_proceedings_ge_20 (p : Nat) : proceedingsMonths ≤ totalProceedingsMonths p := by
  simp [totalProceedingsMonths]

/-- Art. 11(1) and (2): a suspension of the proceedings under Art. 11(4), or of the investigation
    under Art. 6, is not counted as part of the duration: the counted duration is the total minus
    the suspension. -/
def countedDuration (total suspension : Nat) : Nat := total - suspension

theorem counted_le_total (total suspension : Nat) :
    countedDuration total suspension ≤ total := by
  simp [countedDuration]

/-! ## Art. 12: determination of injury or threat of injury -/

/-- Art. 12(1), (4) and (5): the determination of injury. -/
structure InjuryDetermination where
  /-- Art. 12(1): the finding is based on evidence. -/
  basedOnEvidence : Bool
  /-- Art. 12(1)(a): takes account of the situation of the Union air carriers concerned
      (frequency of services, utilisation of capacity, network effect, sales, market share,
      profits, return on capital, investment, employment). -/
  carrierSituation : Bool
  /-- Art. 12(1)(b): takes account of the general situation on the affected air transport
      services markets (level of fares or rates, capacity, frequency, use of the network). -/
  marketSituation : Bool
  /-- Art. 12(4): the selected investigation period includes, but is not limited to, the period
      during which the injury has allegedly taken place. -/
  investigationPeriodIncludesAlleged : Bool
  /-- Art. 12(5): injury caused by factors other than the practice distorting competition is not
      attributed to the practice and is disregarded. -/
  otherFactorsDisregarded : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1), (4) and (5): a valid injury determination. -/
def InjuryDetermination.valid (d : InjuryDetermination) : Bool :=
  d.basedOnEvidence && d.carrierSituation && d.marketSituation &&
  d.investigationPeriodIncludesAlleged && d.otherFactorsDisregarded

/-- Art. 12(2) and (3): the determination of a threat of injury. -/
structure ThreatDetermination where
  /-- Art. 12(2): based on clear evidence, not merely on allegation, conjecture or remote
      possibility. -/
  clearEvidence : Bool
  /-- Art. 12(2): the development into injury is clearly foreseeable. -/
  clearlyForeseeable : Bool
  /-- Art. 12(2): the development into injury is very likely. -/
  veryLikely : Bool
  /-- Art. 12(2): the development into injury is imminent. -/
  imminent : Bool
  /-- Art. 12(2): capable of being attributed beyond any reasonable doubt to an action or
      decision by a third country or a third-country entity. -/
  attributableBeyondReasonableDoubt : Bool
  /-- Art. 12(3): the totality of the factors leads to the conclusion that a further practice is
      imminent and that, unless action is taken, injury will occur; no single factor is by itself
      necessarily decisive. -/
  totalityConclusive : Bool
  deriving DecidableEq, Repr

/-- Art. 12(2) and (3): a valid threat-of-injury determination. -/
def ThreatDetermination.valid (t : ThreatDetermination) : Bool :=
  t.clearEvidence && t.clearlyForeseeable && t.veryLikely && t.imminent &&
  t.attributableBeyondReasonableDoubt && t.totalityConclusive

/-- Art. 12(4): the investigation period [s, e] includes the alleged injury period [as, ae]. -/
def investigationPeriodIncludes (s e as_ ae : Date) : Bool :=
  decide (s ≤ as_) && decide (ae ≤ e)

theorem investigationPeriodIncludes_same (s e : Date) :
    investigationPeriodIncludes s e s e = true := by
  simp only [investigationPeriodIncludes, Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨Nat.le_refl _, Nat.le_refl _⟩

/-- Art. 12(5): injury caused by other factors is not attributed to the practice under
    scrutiny. -/
def attributedToPractice (causedByOtherFactors : Bool) : Bool := !causedByOtherFactors

theorem other_factors_not_attributed : attributedToPractice true = false := by
  simp [attributedToPractice]

/-! ## Art. 13: termination without redressive measures -/

/-- Art. 13(2)(a) to (d): the grounds for terminating the investigation without redressive
    measures. -/
structure TerminationGrounds where
  /-- Art. 13(2)(a)(i): the existence of a practice distorting competition adopted by a third
      country or third-country entity is not established. -/
  practiceNotEstablished : Bool
  /-- Art. 13(2)(a)(ii): the existence of injury or threat of injury is not established. -/
  injuryNotEstablished : Bool
  /-- Art. 13(2)(a)(iii): the causal link between the injury or threat and the practice is not
      established. -/
  causalLinkNotEstablished : Bool
  /-- Art. 13(2)(b): adopting redressive measures under Art. 14 would be against the Union
      interest. -/
  againstUnionInterest : Bool
  /-- Art. 13(2)(c): the third country or third-country entity has eliminated the practice. -/
  practiceEliminated : Bool
  /-- Art. 13(2)(d): the third country or third-country entity has eliminated the injury or
      threat of injury. -/
  injuryEliminated : Bool
  deriving DecidableEq, Repr

/-- Art. 13(2)(a) to (d): any single ground suffices. -/
def TerminationGrounds.anyGround (t : TerminationGrounds) : Bool :=
  t.practiceNotEstablished || t.injuryNotEstablished || t.causalLinkNotEstablished ||
  t.againstUnionInterest || t.practiceEliminated || t.injuryEliminated

/-- Art. 13(1) and (2): the Commission terminates the investigation without redressive measures
    where the complaint is withdrawn (unless it continues on its own initiative) or where any of
    the Art. 13(2) grounds holds. -/
def shallTerminateWithoutMeasures (withdrawn continuesOwnInitiative : Bool)
    (t : TerminationGrounds) : Bool :=
  (withdrawn && !continuesOwnInitiative) || t.anyGround

theorem ground_forces_termination (t : TerminationGrounds) (h : t.anyGround = true) :
    shallTerminateWithoutMeasures false false t = true := by
  simp [shallTerminateWithoutMeasures, h]

/-- Art. 13(1) counterexample: a withdrawn complaint does not force termination where the
    Commission continues the investigation on its own initiative. -/
theorem withdrawn_but_continued_no_termination (t : TerminationGrounds) (h : t.anyGround = false) :
    shallTerminateWithoutMeasures true true t = false := by
  simp [shallTerminateWithoutMeasures, h]

/-- Art. 13(1) and (2) counterexample: no withdrawal and no ground means no termination without
    measures. -/
theorem no_ground_no_termination (t : TerminationGrounds) (h : t.anyGround = false) :
    shallTerminateWithoutMeasures false false t = false := by
  simp [shallTerminateWithoutMeasures, h]

/-- Art. 13(3): the termination decision is accompanied by a statement of the reasons and
    published in the Official Journal of the European Union. -/
def terminationDecisionPublished (reasonsStated publishedInOJ : Bool) : Bool :=
  reasonsStated && publishedInOJ

/-! ## Art. 14: redressive measures -/

/-- Art. 14(3): the admissible forms of redressive measures, plus the two traffic-rights actions
    that Art. 14(5) excludes. -/
inductive Measure where
  /-- Art. 14(3)(a): a financial duty. -/
  | financialDuty (amountCents : Nat)
  /-- Art. 14(3)(b): an operational measure of equivalent or lesser value, such as the
      suspension of concessions, of services owed or of other rights of the third-country air
      carrier. -/
  | operational (valueCents : Nat)
  /-- Excluded by Art. 14(5): suspension of traffic rights granted by a Member State to a third
      country. -/
  | suspendTrafficRights
  /-- Excluded by Art. 14(5): limitation of traffic rights granted by a Member State to a third
      country. -/
  | limitTrafficRights
  deriving DecidableEq, Repr

/-- Art. 14(3) and (5): a redressive measure is a financial duty or an operational measure; the
    suspension or limitation of traffic rights granted by a Member State under an agreement with
    the third country is never a redressive measure. -/
def Measure.isRedressive (m : Measure) : Bool :=
  match m with
  | .financialDuty _ | .operational _ => true
  | .suspendTrafficRights | .limitTrafficRights => false

theorem traffic_rights_never_redressive :
    Measure.isRedressive .suspendTrafficRights = false ∧
    Measure.isRedressive .limitTrafficRights = false := by
  simp [Measure.isRedressive]

/-- Art. 14(4): the redressive measures shall not exceed what is necessary to offset the injury
    to the Union air carriers concerned. -/
def Measure.offsetsInjury (m : Measure) (injuryCents : Nat) : Bool :=
  match m with
  | .financialDuty a => a ≤ injuryCents
  | .operational v => v ≤ injuryCents
  | .suspendTrafficRights | .limitTrafficRights => false

/-- Art. 14(4) counterexample: a financial duty above the injury exceeds what is necessary. -/
theorem financial_duty_above_injury_fails (injuryCents : Nat) :
    Measure.offsetsInjury (.financialDuty (injuryCents + 1)) injuryCents = false := by
  simp [Measure.offsetsInjury]

/-- Art. 14(4): a financial duty equal to the injury exactly offsets it. -/
theorem financial_duty_at_injury_ok (injuryCents : Nat) :
    Measure.offsetsInjury (.financialDuty injuryCents) injuryCents = true := by
  simp [Measure.offsetsInjury]

/-- Art. 14(3)(b): priority is given to reciprocal operational measures, provided they are not
    contrary to the Union interest and not incompatible with Union law or international
    obligations. -/
def reciprocalOperationalPreferred (reciprocal notAgainstUnionInterest compatible : Bool) : Bool :=
  reciprocal && notAgainstUnionInterest && compatible

/-- Art. 14(1): where the investigation determines that a practice distorting competition has
    caused injury, the Commission shall adopt redressive measures, without prejudice to
    Art. 13. -/
def shallAdoptRedressive (injuryCaused byPractice terminationGround : Bool) : Bool :=
  injuryCaused && byPractice && !terminationGround

/-- Art. 14(2): redressive measures adopted on a threat of injury (Art. 12(2) and (3)) do not
    enter into force before the threat of injury has developed into actual injury. -/
def threatMeasureInForce (threatDevelopedIntoActualInjury : Bool) : Bool :=
  threatDevelopedIntoActualInjury

theorem threat_measure_waits_for_actual_injury :
    threatMeasureInForce false = false := by
  simp [threatMeasureInForce]

/-- Art. 14(6): the redressive measures shall not lead the Union or the Member States concerned
    to violate air transport or air services agreements, or provisions on air transport services
    in any other agreement, concluded with the third country concerned. -/
def avoidsAgreementViolation (noViolation : Bool) : Bool := noViolation

/-- Art. 14(7): the decision concluding the investigation with redressive measures is
    accompanied by a statement of the reasons and published in the Official Journal. -/
def adoptionDecisionPublished (reasonsStated publishedInOJ : Bool) : Bool :=
  reasonsStated && publishedInOJ

/-! ## Art. 15: review of redressive measures -/

/-- Art. 15(2): a review may be opened on the initiative of the Commission or of the
    complainant, or upon a reasoned request by the Member States concerned, the third country or
    the third-country entity concerned. -/
def reviewTriggered (commissionInitiative complainantInitiative reasonedRequest : Bool) : Bool :=
  commissionInitiative || complainantInitiative || reasonedRequest

/-- Art. 15(1) and (3): the measures remain in force only as long as, and to the extent that,
    necessary in view of the persistence of the practice, of the injury and of the causal link,
    which the review assesses. -/
def remainsInForce (practicePersists injuryPersists causalLinkPersists : Bool) : Bool :=
  practicePersists && injuryPersists && causalLinkPersists

theorem measures_lapse_when_practice_ends :
    remainsInForce false true true = false := by
  simp [remainsInForce]

/-- Art. 15(1): the Commission regularly provides a written report to the European Parliament and
    to the Council on the effectiveness and impact of the redressive measures. -/
def regularWrittenReport (regular written toParliament toCouncil : Bool) : Bool :=
  regular && written && toParliament && toCouncil

/-- Art. 15(4): the Commission adopts implementing acts repealing, amending or maintaining the
    redressive measures of Art. 14, under the examination procedure of Art. 16(2). -/
def reviewOutcome (repeal amend maintain : Bool) : Bool := repeal || amend || maintain

/-! ## Art. 16: committee procedure -/

/-- Art. 16(1) and (2): the Commission is assisted by a committee within the meaning of
    Regulation (EU) No 182/2011, and Article 5 of that Regulation (the examination procedure)
    applies. -/
def committeeProcedure : String := "examination"

/-- Art. 16(3): where the committee delivers no opinion, the Commission shall not adopt the
    draft implementing act and the third subparagraph of Art. 5(4) of Regulation (EU) No 182/2011
    applies; in `EuLaw.Institutions.Comitology` this is the `noOpinionBars` flag of the basic
    act (Assumption 4). -/
def committeeContext : Context :=
  { subject := .other, noOpinionBars := true, allParticipate := true }

/-- Art. 16(3): with this Regulation as basic act, a committee that delivers no opinion bars
    adoption of the draft implementing act. -/
theorem art16_noOpinion_cannotAdopt (b : EuLaw.Institutions.Ballot)
    (h : examinationOpinion true b = .noOpinion) :
    examinationOutcome committeeContext b = .cannotAdopt := by
  have hc : committeeContext.allParticipate = true := rfl
  unfold examinationOutcome
  rw [hc, h]
  simp [NoOpinionBarred, committeeContext]

/-! ## Art. 17: report and information -/

/-- Art. 17(1): the regular report of the Commission to the European Parliament and to the
    Council on the application and implementation of this Regulation. -/
structure ImplementationReport where
  /-- On a regular basis. -/
  regular : Bool
  /-- Addressed to the European Parliament and to the Council. -/
  toParliamentAndCouncil : Bool
  /-- Information about the application of the redressive measures. -/
  applicationOfRedressiveMeasures : Bool
  /-- Information about the termination of investigations without redressive measures. -/
  terminationWithoutMeasures : Bool
  /-- Information about reviews of redressive measures. -/
  reviewsOfMeasures : Bool
  /-- Information about cooperation with Member States, interested parties and third countries. -/
  cooperation : Bool
  /-- With due regard to the protection of confidential information within the meaning of
      Art. 8. -/
  respectsArt8Confidentiality : Bool
  deriving DecidableEq, Repr

/-- Art. 17(1): a compliant implementation report. -/
def ImplementationReport.compliant (r : ImplementationReport) : Bool :=
  r.regular && r.toParliamentAndCouncil && r.applicationOfRedressiveMeasures &&
  r.terminationWithoutMeasures && r.reviewsOfMeasures && r.cooperation &&
  r.respectsArt8Confidentiality

/-- Art. 17(2): the European Parliament and the Council may invite the Commission to present and
    explain any issues related to the application of this Regulation. -/
def mayInviteCommissionToExplain : Bool := true

/-! ## Art. 18: repeal -/

/-- Art. 18: Regulation (EC) No 868/2004 is repealed. -/
def repealedActs : List String := ["32004R0868"]

/-- Art. 18: references to the repealed Regulation are construed as references to this
    Regulation (CELEX 32019R0712). -/
def construeReference (celex : String) : String :=
  if celex == "32004R0868" then "32019R0712" else celex

theorem repealed_reference_construed : construeReference "32004R0868" = "32019R0712" := by
  simp [construeReference]

theorem other_reference_unchanged (c : String) (h : c ≠ "32004R0868") :
    construeReference c = c := by
  simp [construeReference, h]

/-! ## Art. 19: entry into force -/

/-- Adoption: done at Strasbourg, 17 April 2019. -/
def adopted : Date := ⟨2019, 4, 17⟩

/-- Art. 19: publication in the Official Journal of the European Union, OJ L 123, 10.5.2019,
    p. 4. -/
def published : Date := ⟨2019, 5, 10⟩

/-- Art. 19: entry into force on the twentieth day following that of publication in the Official
    Journal (the Treaty default of Art. 297(1) TFEU, here expressly provided): 30 May 2019. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

theorem inForce_eq : inForce = ⟨2019, 5, 30⟩ := by
  decide

theorem inForce_twentieth_day : inForce.toDays = published.toDays + 20 :=
  entryIntoForce_offset published .twentiethDay 20 rfl

theorem adopted_before_publication_before_inForce :
    adopted < published ∧ published < inForce := by
  decide

/-- Art. 19: this Regulation is binding in its entirety and directly applicable in all Member
    States. -/
def bindingInEntiretyAndDirectlyApplicable : Bool := true

end EuLaw.Aviation.AirTransportCompetition
