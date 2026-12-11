import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2017/352: port services and financial transparency of ports

Source: Regulation (EU) 2017/352 of the European Parliament and of the Council of 15 February 2017
establishing a framework for the provision of port services and common rules on the financial
transparency of ports, OJ L 57, 3.3.2017, p. 1, ELI <http://data.europa.eu/eli/reg/2017/352/oj>,
CELEX 32017R0352.

Version used: the consolidated text 02017R0352-20200528, retrieved from CELLAR, which includes
Regulation (EU) 2020/697 of 25 May 2020 (OJ L 165, 27.5.2020, p. 7), the only amending act
recorded by CELLAR. That amendment added Art. 21(3) (relief from port infrastructure charges due
from 1 March 2020 to 31 October 2020).

## Checked figures and rules

* Art. 1(2): seven categories of port services: bunkering, cargo-handling, mooring, passenger
  services, collection of ship-generated waste and cargo residues, pilotage, towage. Art. 1(3):
  only Art. 11(2) applies to dredging, which Art. 2(4) says is not a port service offered to the
  user. Art. 1(4): all maritime ports of the trans-European transport network (Annex II to
  Regulation (EU) No 1315/2013). Art. 1(5): opt-out for comprehensive-network ports in outermost
  regions. Art. 1(6): opt-in for other maritime ports.
* Art. 3(1): four possible conditions of market access; Art. 3(2): Member States may disapply
  them per category; Art. 3(3): fair, reasonable and non-discriminatory access to facilities.
* Art. 4(2): minimum requirements may only relate to the eight subjects (a) to (h). Art. 4(4):
  transparent, objective, non-discriminatory, proportionate, relevant. Art. 4(6): published by
  24 March 2019 or, for requirements applying later, at least three months before they apply.
* Art. 5(2): grant or refusal within four months of the request and the necessary documents.
  Art. 5(3) and (4): reasons.
* Art. 6(1): the five grounds (a) to (e) for limiting the number of providers; for ground (e),
  paragraphs 2 and 3 do not apply. Art. 6(2): proposal published at least three months before
  the decision. Art. 6(3): decision published. Art. 6(4): open, non-discriminatory and
  transparent selection; at least 30 days in normal circumstances. Art. 6(5): no selection
  procedure for ground (e), Art. 6(7) and Art. 8. Art. 6(6): a port body providing services itself
  or through a controlled entity, without national conflict-of-interest measures: at least two
  providers unless a ground of Art. 6(1) justifies a single one. Art. 6(7): comprehensive-network
  ports not meeting Art. 20(2)(b) of Regulation 1315/2013.
* Art. 7(1): the six objectives (a) to (f) of public service obligations; Art. 7(2): qualities;
  Art. 7(3): notification; Art. 7(4): emergency direct award for up to two years; lawful
  collective industrial action is not a disruption.
* Art. 8(1): internal operator; Art. 8(2): decisive influence over both strategic objectives and
  significant decisions; Art. 8(3): confinement to the attributed ports for grounds (a) to (d).
* Art. 9: employees' rights (transfer of staff under Directive 2001/23/EC).
* Art. 10(1): Chapter II and Art. 21 do not apply to cargo-handling, passenger services or
  pilotage; Art. 10(2): Member States may apply them to pilotage.
* Art. 11(1) to (3): transparent financial relations and separate accounts for publicly funded
  port services or dredging; Art. 11(4): records kept five years from the end of the fiscal year;
  Art. 11(5): information within three months of the request; Art. 11(6): from the accounting
  year following the first public funds; Art. 11(7): compensation for public service obligations
  shown separately; Art. 11(8): waiver of Art. 11(2) for comprehensive-network ports not
  meeting Art. 20(2)(b) of Regulation 1315/2013.
* Art. 12(1): three classes of port service charges must be transparent, objective,
  non-discriminatory and proportionate to cost; Art. 12(2): identifiable when integrated;
  Art. 12(3): information on complaint.
* Art. 13(1): a port infrastructure charge must be levied; Art. 13(2): identifiable;
  Art. 13(3) and (4): structure and permitted variations; Art. 13(5): changes notified at least
  two months in advance; individually negotiated differentiations need not be disclosed;
  Art. 13(6): information on complaint.
* Art. 14: training. Art. 15(1): consultation of port users on charging policy, including the
  cases of Art. 8; Art. 15(2): consultation of users and other stakeholders on six matters;
  Art. 15(3): information on port service charges; Art. 15(4): confidentiality. The text sets no
  frequency of consultation.
* Art. 16: complaints procedure, notified by 24 March 2019 (Art. 16(7)). Art. 17: relevant
  authorities, notified by 24 March 2019. Art. 18: appeals. Art. 19: penalties, notified by
  24 March 2019. Art. 20: Commission report by 24 March 2023.
* Art. 21(1): contracts concluded before 15 February 2017 and limited in time are outside the
  Regulation; Art. 21(2): those not limited in time must be amended by 1 July 2025; Art. 21(3):
  waiver, suspension, reduction or deferral of infrastructure charges due from 1 March 2020 to
  31 October 2020, without the two-month limit of Art. 13(5).
* Art. 22: entry into force on the twentieth day after publication, 23 March 2017; application
  from 24 March 2019.

## Case law

CELLAR links one judgment to this Regulation, C-523/18 Engie Cartagena (19 December 2019). Its
operative part concerns Art. 3(2) of Directive 2009/72/EC only; at paragraph 44 the Court cites
the definition of public service obligation in Art. 2(14) of this Regulation as an illustration
of the general concept. Nothing in this module rests on it.

Pending proposals were not checked against their text; none is modelled.

## Not modelled

The content of the qualitative duties (Art. 3(3), Art. 4(4) and (5), Art. 5(1), Art. 7(2),
Art. 9, Art. 12(1) proportionality, Art. 13(3) and (4), Art. 14, Art. 16 to Art. 19) is taken as
Boolean inputs; the list of TEN-T ports (Annex II to Regulation 1315/2013) and the criteria of its
Art. 20(2)(b) are inputs.

## Assumptions

1. Art. 1(5) and (6): a port is classified as core, comprehensive or outside the TEN-T; only a
   comprehensive port in an outermost region can be opted out, and only a port outside the TEN-T
   can be opted in.
2. Art. 6(7) and Art. 6(5): a limitation under Art. 6(7) needs no ground of Art. 6(1) and no
   selection procedure; whether Art. 6(2) and (3) (publication of the proposal and decision) bind
   it is unclear; `publicationRequired` reads them as binding, since Art. 6(1)(e) is the only case
   where the text disapplies them.
3. Art. 6(4): "normal circumstances" is an input; outside them no minimum period is checked.
4. Art. 6(6): the national conflict-of-interest measures and whether a ground justifies a single
   provider are inputs; the two-provider floor is the only numeric rule.
5. Art. 7(4) and Art. 11(4): "two years" and "five years" are 24 and 60 months computed with
   `Date.addMonths`; "within three months" (Art. 11(5)) and "four months" (Art. 5(2)) likewise.
   The result is the last permitted day, included: an emergency award starting on 1 April 2026
   may run until 1 April 2028 inclusive. No extension to a working day is applied.
6. Art. 10(1) excludes "Article 21" for cargo-handling, passenger services and pilotage. Art. 21(3)
   concerns port infrastructure charges, which are levied for the use of the port, not for a port
   service; `infrastructureReliefPermitted` is therefore not keyed to a service category. Art. 21(1)
   and (2) are keyed to the category of the contract (`contractRegime`).
7. Art. 12(1) is read as covering pilotage not exposed to effective competition even where
   Chapter II does not apply to pilotage under Art. 10(1), because Art. 12 is in Chapter III.
8. Art. 21(1) "before 15 February 2017" is strict; a contract concluded on that day is covered.
9. Art. 15(1): "in cases where internal operators provide port services under public service
   obligations" is read as qualifying only port service charges; consultation on substantial
   changes to port infrastructure charges is required in every case. The other reading (the
   qualifier also governs infrastructure charges) would make `chargeChangeConsultationRequired
   .infrastructure true false` false.
-/

namespace EuLaw.Transport.PortServices

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Art. 1 and Art. 2: scope and categories -/

/-- Art. 1(2): the seven categories of port services. -/
inductive ServiceCategory where
  /-- Art. 1(2)(a), Art. 2(1). -/
  | bunkering
  /-- Art. 1(2)(b), Art. 2(2). -/
  | cargoHandling
  /-- Art. 1(2)(c), Art. 2(6). -/
  | mooring
  /-- Art. 1(2)(d), Art. 2(7). -/
  | passengerServices
  /-- Art. 1(2)(e), Art. 2(10). -/
  | wasteCollection
  /-- Art. 1(2)(f), Art. 2(8). -/
  | pilotage
  /-- Art. 1(2)(g), Art. 2(17). -/
  | towage
  deriving DecidableEq, Repr

/-- Art. 1(2) and (3): the activities the Regulation reaches; dredging (Art. 2(4)) is reached only
    by Art. 11(2) and is not a port service. -/
inductive Activity where
  /-- Art. 1(2): a port service. -/
  | service (c : ServiceCategory)
  /-- Art. 1(3), Art. 2(4): dredging. -/
  | dredging
  deriving DecidableEq, Repr

/-- Art. 1(2) and (3): whether an activity is a port service. -/
def Activity.isPortService : Activity → Bool
  | .service _ => true
  | .dredging => false

/-- Art. 1(2): every category of port service, in the order of the text. -/
def allCategories : List ServiceCategory :=
  [.bunkering, .cargoHandling, .mooring, .passengerServices, .wasteCollection, .pilotage, .towage]

/-- Art. 1(2): the list is complete. -/
theorem allCategories_complete (c : ServiceCategory) : c ∈ allCategories := by
  cases c <;> decide

/-- Art. 1(2): exactly seven categories. -/
theorem allCategories_length : allCategories.length = 7 := rfl

/-- Art. 1(4): the network to which a maritime port belongs (Annex II to Regulation 1315/2013). -/
inductive Network where
  /-- A core-network maritime port. -/
  | core
  /-- A comprehensive-network maritime port. -/
  | comprehensive
  /-- A maritime port outside the trans-European transport network. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 1(4) to (6): the facts about a maritime port that determine scope. -/
structure Port where
  /-- Art. 1(4): the TEN-T network of the port. -/
  network : Network
  /-- Art. 1(5): located in an outermost region (Art. 349 TFEU). -/
  outermostRegion : Bool := false
  /-- Art. 1(5): the Member State decided not to apply the Regulation (and notified it). -/
  optedOut : Bool := false
  /-- Art. 1(6): the Member State decided to apply the Regulation to this other port. -/
  optedIn : Bool := false
  /-- Art. 6(7), Art. 11(8): the port meets the criteria of Art. 20(2)(b) of Regulation
      1315/2013 (an input; the criteria are not modelled). -/
  meetsArt20_2b : Bool := true
  deriving DecidableEq, Repr

/-- Art. 1(4) to (6): the Regulation applies to the port. -/
def Port.inScope (p : Port) : Bool :=
  match p.network with
  | .core => true
  | .comprehensive => !(p.outermostRegion && p.optedOut)
  | .none => p.optedIn

/-- Art. 1(4): every core-network port is covered, whatever the Member State decides. -/
theorem core_inScope (p : Port) (h : p.network = .core) : p.inScope = true := by
  simp [Port.inScope, h]

/-- Art. 1(5): the opt-out works only for comprehensive ports in an outermost region. -/
theorem comprehensive_out_iff (p : Port) (h : p.network = .comprehensive) :
    p.inScope = false ↔ (p.outermostRegion = true ∧ p.optedOut = true) := by
  simp [Port.inScope, h]

/-- Art. 1(6): a port outside the TEN-T is covered only by opt-in. -/
theorem nonTenT_inScope_iff (p : Port) (h : p.network = .none) :
    p.inScope = true ↔ p.optedIn = true := by
  simp [Port.inScope, h]

/-! ## Art. 10: categories reached by Chapter II -/

/-- Art. 10(1) and (2): Chapter II (Arts. 3 to 9) and Art. 21 apply to a category; pilotage only
    if the Member State so decided (`pilotageOptIn`). -/
def chapterIIApplies (pilotageOptIn : Bool) : ServiceCategory → Bool
  | .cargoHandling => false
  | .passengerServices => false
  | .pilotage => pilotageOptIn
  | _ => true

/-- Art. 10(1): cargo-handling is never under Chapter II. -/
theorem cargoHandling_excluded (b : Bool) : chapterIIApplies b .cargoHandling = false := rfl

/-- Art. 10(1): passenger services are never under Chapter II. -/
theorem passengerServices_excluded (b : Bool) :
    chapterIIApplies b .passengerServices = false := rfl

/-- Art. 10(1) and (2): pilotage is under Chapter II exactly when the Member State opted in. -/
theorem pilotage_iff (b : Bool) : chapterIIApplies b .pilotage = b := rfl

/-- Art. 10(1): the opt-in of Art. 10(2) only widens the scope of Chapter II. -/
theorem chapterIIApplies_mono (c : ServiceCategory) (h : chapterIIApplies false c = true) :
    chapterIIApplies true c = true := by
  cases c <;> simp_all [chapterIIApplies]

/-! ## Art. 3: conditions of market access -/

/-- Art. 3(1): the four conditions to which market access may be subject. -/
inductive AccessCondition where
  /-- Art. 3(1)(a), Art. 4. -/
  | minimumRequirements
  /-- Art. 3(1)(b), Art. 6. -/
  | limitationOfProviders
  /-- Art. 3(1)(c), Art. 7. -/
  | publicServiceObligations
  /-- Art. 3(1)(d), Art. 8. -/
  | internalOperatorRestrictions
  deriving DecidableEq, Repr

/-- Art. 3(1) and (2), Art. 10: a condition may be imposed on a category of port service if
    Chapter II applies to it and the Member State has not excluded conditions for it by national
    law (`excludedByLaw`). -/
def conditionAvailable (pilotageOptIn : Bool) (excludedByLaw : ServiceCategory → Bool)
    (c : ServiceCategory) (_cond : AccessCondition) : Bool :=
  chapterIIApplies pilotageOptIn c && !excludedByLaw c

/-! ## Art. 4: minimum requirements -/

/-- Art. 4(2): the only subjects minimum requirements may relate to, plus `other`. -/
inductive RequirementSubject where
  /-- Art. 4(2)(a). -/
  | professionalQualifications
  /-- Art. 4(2)(b). -/
  | financialCapacity
  /-- Art. 4(2)(c). -/
  | equipment
  /-- Art. 4(2)(d). -/
  | availability
  /-- Art. 4(2)(e). -/
  | safetySecurity
  /-- Art. 4(2)(f). -/
  | environment
  /-- Art. 4(2)(g). -/
  | socialLabourLaw
  /-- Art. 4(2)(h). -/
  | goodRepute
  /-- A subject outside Art. 4(2). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(2) and (4)(a): a minimum requirement as imposed by the port. -/
structure MinRequirement where
  /-- Art. 4(2): its subject. -/
  subject : RequirementSubject
  /-- Art. 4(4)(a): transparent, objective, non-discriminatory, proportionate and relevant
      (an input). -/
  qualities : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(2) and (4)(a): a minimum requirement is lawful. -/
def MinRequirement.lawful (r : MinRequirement) : Bool :=
  r.subject != .other && r.qualities

/-- Art. 4(2): a requirement outside the eight subjects is never lawful. -/
theorem other_unlawful (q : Bool) : (MinRequirement.mk .other q).lawful = false := rfl

/-- Art. 4(6), Art. 22: the date from which the Regulation applies, 24 March 2019. -/
def applicationDate : Date := ⟨2019, 3, 24⟩

/-- Art. 4(6): minimum requirements applying from `applyFrom` were published in time on
    `published`: by 24 March 2019, or at least three months before they apply if they apply
    after that date. -/
def minRequirementsPublishedInTime (published applyFrom : Date) : Bool :=
  if applicationDate < applyFrom then decide (published.addMonths 3 ≤ applyFrom)
  else decide (published ≤ applicationDate)

/-! ## Art. 5: decision on the right to provide port services -/

/-- Art. 5(2): the latest date of the decision, four months after receipt of the request and the
    necessary documents. -/
def decisionDeadline (received : Date) : Date := received.addMonths 4

/-- Art. 5(2): the decision was taken in time. -/
def decisionInTime (received decided : Date) : Bool := decide (decided ≤ decisionDeadline received)

/-- Art. 5(2): the deadline does not precede receipt. -/
theorem received_le_decisionDeadline {d : Date} (hd : d.Valid) : d ≤ decisionDeadline d :=
  Date.toDays_le_addMonths hd 4

/-- Art. 5(2): a decision on the day of receipt is in time. -/
theorem decisionInTime_same_day {d : Date} (hd : d.Valid) : decisionInTime d d = true := by
  simp only [decisionInTime, decide_eq_true_eq]
  exact received_le_decisionDeadline hd

/-! ## Art. 6: limitation of the number of providers -/

/-- Art. 6(1): the five grounds for limiting the number of providers. -/
inductive LimitationGround where
  /-- Art. 6(1)(a): scarcity or reserved use of land or waterside space. -/
  | scarcity
  /-- Art. 6(1)(b): absence of limitation obstructs public service obligations. -/
  | psoObstruction
  /-- Art. 6(1)(c): safe, secure or environmentally sustainable operations. -/
  | safetyEnvironment
  /-- Art. 6(1)(d): infrastructure or traffic do not allow multiple providers. -/
  | infrastructure
  /-- Art. 6(1)(e): activity directly exposed to competition (Arts. 34 and 35 of Directive
      2014/25/EU). -/
  | exposedToCompetition
  deriving DecidableEq, Repr

/-- Art. 8(3): grounds (a) to (d) of Art. 6(1). -/
def LimitationGround.aToD : LimitationGround → Bool
  | .exposedToCompetition => false
  | _ => true

/-- Art. 6(1) and (7): a decision to limit the number of providers of a port service. -/
structure Limitation where
  /-- Art. 6(1): the grounds relied on. -/
  grounds : List LimitationGround
  /-- Art. 6(1)(a): the limitation accords with the plans of the port and the competent
      authorities. -/
  inLineWithPlans : Bool := true
  /-- Art. 6(7): the Member State decided that its comprehensive-network ports not meeting
      Art. 20(2)(b) of Regulation 1315/2013 may limit the number of providers. -/
  art6_7Decision : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(1)(a): a ground is validly relied on (scarcity needs consistency with the plans). -/
def Limitation.groundValid (l : Limitation) : LimitationGround → Bool
  | .scarcity => l.inLineWithPlans
  | _ => true

/-- Art. 6(7): the limitation rests on Art. 6(7) for this port. -/
def Limitation.viaArt6_7 (l : Limitation) (p : Port) : Bool :=
  l.art6_7Decision && p.network == .comprehensive && !p.meetsArt20_2b

/-- Art. 6(1) and (7): the limitation is permitted for this port. -/
def Limitation.permitted (l : Limitation) (p : Port) : Bool :=
  l.grounds.any l.groundValid || l.viaArt6_7 p

/-- Art. 6(1)(e) last sentence: publication under Art. 6(2) and (3) is required unless ground (e)
    is relied on (Assumption 2). -/
def Limitation.publicationRequired (l : Limitation) : Bool :=
  !l.grounds.contains .exposedToCompetition

/-- Art. 6(5): a selection procedure under Art. 6(4) is required, unless ground (e), Art. 6(7) or
    Art. 8 (`internalOperator`) applies. -/
def Limitation.selectionRequired (l : Limitation) (p : Port) (internalOperator : Bool) : Bool :=
  !l.grounds.contains .exposedToCompetition && !l.viaArt6_7 p && !internalOperator

/-- Art. 6(1): a limitation with no ground and no Art. 6(7) decision is not permitted. -/
theorem no_ground_not_permitted (p : Port) (l : Limitation) (h1 : l.grounds = [])
    (h2 : l.art6_7Decision = false) : l.permitted p = false := by
  simp [Limitation.permitted, Limitation.viaArt6_7, h1, h2]

/-- Art. 6(1)(e) and Art. 6(5): relying on ground (e) removes both the publication duty and the
    selection procedure. -/
theorem groundE_frees (l : Limitation) (p : Port) (b : Bool)
    (h : l.grounds.contains .exposedToCompetition = true) :
    l.publicationRequired = false ∧ l.selectionRequired p b = false := by
  simp only [Limitation.publicationRequired, Limitation.selectionRequired, h]
  simp

/-- Art. 6(5): an internal operator (Art. 8) needs no selection procedure. -/
theorem internal_no_selection (l : Limitation) (p : Port) : l.selectionRequired p true = false := by
  simp [Limitation.selectionRequired]

/-- Art. 6(2): the proposal was published at least three months before the decision. -/
def proposalInTime (proposal decision : Date) : Bool := decide (proposal.addMonths 3 ≤ decision)

/-- Art. 6(2): publishing the proposal earlier never makes it late. -/
theorem proposalInTime_earlier {a b d : Date} (ha : a.Valid) (hb : b.Valid) (hab : a ≤ b)
    (h : proposalInTime b d = true) : proposalInTime a d = true := by
  simp only [proposalInTime, decide_eq_true_eq] at *
  have := Date.addMonths_mono ha hb hab 3
  show (a.addMonths 3).toDays ≤ d.toDays
  have h' : (b.addMonths 3).toDays ≤ d.toDays := h
  have this' : (a.addMonths 3).toDays ≤ (b.addMonths 3).toDays := this
  omega

/-- Art. 6(4): the period given to interested parties is long enough; in normal circumstances at
    least 30 days (Assumption 3). -/
def applicationPeriodOk (days : Nat) (normalCircumstances : Bool) : Bool :=
  !normalCircumstances || 30 ≤ days

/-- Art. 6(4): in normal circumstances 29 days is too short, 30 days enough. -/
theorem applicationPeriod_threshold :
    applicationPeriodOk 29 true = false ∧ applicationPeriodOk 30 true = true := by decide

/-- Art. 6(6): the facts about a port body that provides port services itself. -/
structure SelfProvision where
  /-- Art. 6(6): the port body provides the service itself or through an entity it directly or
      indirectly controls. -/
  bodyProvides : Bool
  /-- Art. 6(6): the Member State has taken measures to avoid conflicts of interest. -/
  conflictMeasures : Bool
  /-- Art. 6(6): a ground of Art. 6(1) justifies a single provider. -/
  singleJustified : Bool
  deriving DecidableEq, Repr

/-- Art. 6(6): the minimum number of providers. -/
def SelfProvision.minProviders (s : SelfProvision) : Nat :=
  if s.bodyProvides && !s.conflictMeasures && !s.singleJustified then 2 else 1

/-- Art. 6(6): the number of providers `n` is lawful. -/
def SelfProvision.numberLawful (s : SelfProvision) (n : Nat) : Bool := s.minProviders ≤ n

/-- Art. 6(6): without conflict measures and without justification, one provider is not enough. -/
theorem single_provider_unlawful :
    (SelfProvision.mk true false false).numberLawful 1 = false := by decide

/-- Art. 6(6): conflict-of-interest measures restore the possibility of a single provider. -/
theorem measures_allow_single :
    (SelfProvision.mk true true false).numberLawful 1 = true := by decide

/-- Art. 6(6): the floor never exceeds two. -/
theorem minProviders_le_two (s : SelfProvision) : s.minProviders ≤ 2 := by
  unfold SelfProvision.minProviders; split <;> omega

/-- Art. 6(6): lawfulness is monotone in the number of providers. -/
theorem numberLawful_mono (s : SelfProvision) {m n : Nat} (hmn : m ≤ n)
    (h : s.numberLawful m = true) : s.numberLawful n = true := by
  simp only [SelfProvision.numberLawful, decide_eq_true_eq] at *
  omega

/-! ## Art. 7: public service obligations -/

/-- Art. 7(1): the six objectives a public service obligation may pursue. -/
inductive PSOObjective where
  /-- Art. 7(1)(a): availability at all berths, day and night, throughout the year. -/
  | continuity
  /-- Art. 7(1)(b): availability to all users on equal terms. -/
  | equalTerms
  /-- Art. 7(1)(c): affordability for certain categories of users. -/
  | affordability
  /-- Art. 7(1)(d): safety, security or environmental sustainability. -/
  | safetyEnvironment
  /-- Art. 7(1)(e): adequate transport services to the public. -/
  | publicTransport
  /-- Art. 7(1)(f): territorial cohesion. -/
  | territorialCohesion
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): a public service obligation imposed on providers of port services. -/
structure PSO where
  /-- Art. 7(1): the objectives pursued; at least one is required. -/
  objectives : List PSOObjective
  /-- Art. 7(2): clearly defined, transparent, non-discriminatory, verifiable and guaranteeing
      equal access to Union providers (an input). -/
  qualities : Bool := true
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): the obligation is lawful. -/
def PSO.lawful (o : PSO) : Bool := !o.objectives.isEmpty && o.qualities

/-- Art. 7(1): an obligation with no objective of Art. 7(1) is unlawful. -/
theorem pso_needs_objective (q : Bool) : (PSO.mk [] q).lawful = false := rfl

/-- Art. 7(4): the situation of a service under public service obligations. -/
inductive ServiceSituation where
  /-- The service runs normally. -/
  | normal
  /-- Art. 7(4): a disruption of the service. -/
  | disruption
  /-- Art. 7(4): an immediate risk of disruption. -/
  | immediateRisk
  /-- Art. 7(4) last sentence: collective industrial action in accordance with national law. -/
  | lawfulIndustrialAction
  deriving DecidableEq, Repr

/-- Art. 7(4): an emergency measure may be taken. -/
def emergencyMeasureAllowed : ServiceSituation → Bool
  | .disruption => true
  | .immediateRisk => true
  | _ => false

/-- Art. 7(4): lawful collective industrial action never triggers an emergency measure. -/
theorem industrialAction_not_disruption :
    emergencyMeasureAllowed .lawfulIndustrialAction = false := rfl

/-- Art. 7(4): the last day of an emergency direct award, two years after it starts
    (Assumption 5). -/
def emergencyAwardLimit (periodStart : Date) : Date := periodStart.addMonths 24

/-- Art. 7(4): a direct award from `periodStart` to `periodEnd` respects the two-year limit. -/
def emergencyAwardOk (periodStart periodEnd : Date) : Bool :=
  decide (periodEnd ≤ emergencyAwardLimit periodStart)

/-- Art. 7(4): the limit follows the start. -/
theorem start_le_emergencyAwardLimit {d : Date} (hd : d.Valid) : d ≤ emergencyAwardLimit d :=
  Date.toDays_le_addMonths hd 24

/-! ## Art. 8: internal operator -/

/-- Art. 8(2): control similar to that over the body's own departments requires decisive
    influence over both the strategic objectives and the significant decisions. -/
def similarControl (strategic significant : Bool) : Bool := strategic && significant

/-- Art. 8(2): influence over strategic objectives alone is not enough. -/
theorem strategic_alone_insufficient : similarControl true false = false := rfl

/-- Art. 8(1): who provides the service. -/
inductive Provider where
  /-- The managing body or competent authority itself. -/
  | body
  /-- A legally distinct entity; `strategic` and `significant` describe the body's influence. -/
  | entity (strategic significant : Bool)
  /-- A provider independent of the body. -/
  | independent
  deriving DecidableEq, Repr

/-- Art. 8(1) and (2): the provider is an internal operator, provided that Art. 4 applies equally
    to all operators (`art4Equal`). -/
def Provider.internalOperator (p : Provider) (art4Equal : Bool) : Bool :=
  art4Equal &&
    match p with
    | .body => true
    | .entity s g => similarControl s g
    | .independent => false

/-- Art. 8(3): the internal operator may operate in port `port` given the ports `assigned` to it
    and the ground of the limitation. -/
def internalMayOperate (ground : Option LimitationGround) (assigned : List Nat) (port : Nat) :
    Bool :=
  match ground with
  | some g => if g.aToD then assigned.contains port else true
  | none => true

/-- Art. 8(3): with a ground (a) to (d), an internal operator cannot serve an unassigned port. -/
theorem internal_confined (g : LimitationGround) (hg : g.aToD = true) (assigned : List Nat)
    (port : Nat) (h : assigned.contains port = false) :
    internalMayOperate (some g) assigned port = false := by
  simp only [internalMayOperate, hg, h, ↓reduceIte]

/-! ## Art. 11: transparency of financial relations -/

/-- Art. 11(3): the forms of public funds. -/
inductive PublicFundForm where
  /-- Share capital and quasi-capital funds. -/
  | capital
  /-- Non-refundable grants. -/
  | grant
  /-- Grants only refundable in certain circumstances. -/
  | conditionalGrant
  /-- Loans including overdrafts and advances on capital injections. -/
  | loan
  /-- Guarantees given by public authorities. -/
  | guarantee
  /-- Any other form of public financial support. -/
  | otherSupport
  deriving DecidableEq, Repr

/-- Art. 11(2) and (8): the facts about a managing body of the port. -/
structure Body where
  /-- Art. 11(2): receives public funds (any form of Art. 11(3)). -/
  publicFunds : List PublicFundForm
  /-- Art. 11(2), Art. 1(3): provides port services or dredging itself or through another
      entity on its behalf. -/
  activities : List Activity
  /-- Art. 11(8): the Member State disapplied Art. 11(2) for this port, with full transparency
      of the funds kept. -/
  art11_8Waiver : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(2) and (8): separate accounts are required. The waiver needs a comprehensive-network
    port that does not meet Art. 20(2)(b) of Regulation 1315/2013. -/
def separateAccountsRequired (b : Body) (p : Port) : Bool :=
  !b.publicFunds.isEmpty && !b.activities.isEmpty &&
    !(b.art11_8Waiver && p.network == .comprehensive && !p.meetsArt20_2b)

/-- Art. 1(3) and Art. 11(2): publicly funded dredging alone triggers separate accounts in a
    core port. -/
theorem dredging_triggers_accounts (p : Port) (h : p.network = .core) :
    separateAccountsRequired ⟨[.grant], [.dredging], false⟩ p = true := by
  simp [separateAccountsRequired, h]

/-- Art. 11(2): without public funds, no separate accounts are required. -/
theorem no_funds_no_accounts (b : Body) (p : Port) (h : b.publicFunds = []) :
    separateAccountsRequired b p = false := by
  simp [separateAccountsRequired, h]

/-- Art. 11(8): the waiver has no effect in a core port. -/
theorem waiver_ineffective_core (b : Body) (p : Port) (h : p.network = .core) :
    separateAccountsRequired { b with art11_8Waiver := true } p =
      separateAccountsRequired { b with art11_8Waiver := false } p := by
  simp [separateAccountsRequired, h]

/-- Art. 11(4): the last day information must be kept, five years after the end of the fiscal
    year to which it refers (Assumption 5). -/
def retentionEnd (fiscalYearEnd : Date) : Date := fiscalYearEnd.addMonths 60

/-- Art. 11(5): the latest date for transmitting information, three months from the request. -/
def informationDeadline (request : Date) : Date := request.addMonths 3

/-- Art. 11(4): the retention period ends after the fiscal year. -/
theorem fiscalYearEnd_le_retentionEnd {d : Date} (hd : d.Valid) : d ≤ retentionEnd d :=
  Date.toDays_le_addMonths hd 60

/-- Art. 11(6): the first accounting year to which Art. 11(1) and (2) apply, for a body that
    first receives public funds in `fundsYear`. -/
def firstAccountingYear (fundsYear : Nat) : Nat := fundsYear + 1

/-- Art. 11(6): never the year of the transfer itself. -/
theorem firstAccountingYear_after (y : Nat) : y < firstAccountingYear y := by
  simp [firstAccountingYear]

/-! ## Art. 12: port service charges -/

/-- Art. 12(1): the facts about a port service charge. -/
structure ServiceCharge where
  /-- The category of the service. -/
  category : ServiceCategory
  /-- Art. 12(1): charged by an internal operator under a public service obligation. -/
  internalUnderPSO : Bool := false
  /-- Art. 12(1): pilotage not exposed to effective competition. -/
  pilotageNoCompetition : Bool := false
  /-- Art. 12(1): charged by a provider under a limitation on ground Art. 6(1)(b). -/
  underGroundB : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(1): the charge must be transparent, objective, non-discriminatory and proportionate to
    cost. -/
def ServiceCharge.regulated (c : ServiceCharge) : Bool :=
  c.internalUnderPSO || (c.category == .pilotage && c.pilotageNoCompetition) || c.underGroundB

/-- Art. 12(1) (Assumption 7): pilotage not exposed to competition is regulated even without an
    opt-in under Art. 10(2). -/
theorem pilotage_regulated_without_optin :
    chapterIIApplies false .pilotage = false ∧
      (ServiceCharge.mk .pilotage false true false).regulated = true := by decide

/-- Art. 12(1): a provider freely selected on a competitive market is outside Art. 12(1). -/
theorem free_market_unregulated (c : ServiceCategory) :
    (ServiceCharge.mk c false false false).regulated = false := by
  cases c <;> decide

/-- Art. 12(1): a regulated charge is lawful if it has the four qualities (an input). -/
def ServiceCharge.lawful (c : ServiceCharge) (qualities : Bool) : Bool :=
  !c.regulated || qualities

/-- Art. 12(2) and Art. 13(2): an integrated payment must keep each charge identifiable. -/
def integratedPaymentOk (integrated identifiable : Bool) : Bool := !integrated || identifiable

/-! ## Art. 13: port infrastructure charges -/

/-- Art. 13(4): the permitted reasons for varying infrastructure charges (non-exhaustive,
    "inter alia"). -/
inductive VariationReason where
  /-- Certain categories of users. -/
  | userCategory
  /-- More efficient use of the port infrastructure. -/
  | efficientUse
  /-- Short sea shipping (Art. 2(15)). -/
  | shortSeaShipping
  /-- High environmental performance, energy efficiency or carbon efficiency. -/
  | environmentalPerformance
  /-- External costs. -/
  | externalCosts
  /-- Commercial practices. -/
  | commercialPractices
  /-- Another reason consistent with the port's economic strategy and spatial planning. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 13(5): users were informed of a change in time, at least two months before it takes
    effect. -/
def changeNoticeOk (informed effective : Date) : Bool := decide (informed.addMonths 2 ≤ effective)

/-- Art. 13(5): one month's notice is not enough. -/
theorem one_month_notice_insufficient :
    changeNoticeOk ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ = false ∧
      changeNoticeOk ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = true := by decide

/-- Art. 13(5): notice given earlier is still in time. -/
theorem changeNotice_earlier {a b e : Date} (ha : a.Valid) (hb : b.Valid) (hab : a ≤ b)
    (h : changeNoticeOk b e = true) : changeNoticeOk a e = true := by
  simp only [changeNoticeOk, decide_eq_true_eq] at *
  have this' : (a.addMonths 2).toDays ≤ (b.addMonths 2).toDays := Date.addMonths_mono ha hb hab 2
  have h' : (b.addMonths 2).toDays ≤ e.toDays := h
  show (a.addMonths 2).toDays ≤ e.toDays
  omega

/-- Art. 13(5): differentiations resulting from individual negotiations need not be disclosed. -/
def mustDisclose (individuallyNegotiated : Bool) : Bool := !individuallyNegotiated

/-! ## Art. 21(3): relief from infrastructure charges, 2020 -/

/-- Art. 21(3): first day of the relief window, 1 March 2020. -/
def reliefStart : Date := ⟨2020, 3, 1⟩

/-- Art. 21(3): last day of the relief window, 31 October 2020. -/
def reliefEnd : Date := ⟨2020, 10, 31⟩

/-- Art. 21(3): the forms of relief. -/
inductive Relief where
  /-- Waiver. -/
  | waive
  /-- Suspension. -/
  | suspend
  /-- Reduction. -/
  | reduce
  /-- Deferral of payment. -/
  | defer
  deriving DecidableEq, Repr

/-- Art. 21(3): relief may be granted for an infrastructure charge due on `due`, if granted in a
    transparent, objective and non-discriminatory way (`qualities`, an input). -/
def infrastructureReliefPermitted (due : Date) (_r : Relief) (qualities : Bool) : Bool :=
  decide (reliefStart ≤ due) && decide (due ≤ reliefEnd) && qualities

/-- Art. 21(3): the two-month notice of Art. 13(5) applies to a change, unless it is relief under
    Art. 21(3). -/
def twoMonthNoticeApplies (isArt21_3Relief : Bool) : Bool := !isArt21_3Relief

/-- Art. 21(3): charges due on 1 November 2020 cannot be relieved. -/
theorem relief_window_closed (r : Relief) :
    infrastructureReliefPermitted ⟨2020, 11, 1⟩ r true = false ∧
      infrastructureReliefPermitted ⟨2020, 10, 31⟩ r true = true := by
  cases r <;> decide

/-! ## Art. 15: consultation -/

/-- Art. 15(1) and (2): the subjects of consultation. -/
inductive ConsultationTopic where
  /-- Art. 15(1): charging policy, including the cases of Art. 8. -/
  | chargingPolicy
  /-- Art. 15(2)(a): coordination of port services. -/
  | coordination
  /-- Art. 15(2)(b): hinterland connections. -/
  | hinterland
  /-- Art. 15(2)(c): administrative procedures. -/
  | administrativeProcedures
  /-- Art. 15(2)(d): environmental matters. -/
  | environment
  /-- Art. 15(2)(e): spatial planning. -/
  | spatialPlanning
  /-- Art. 15(2)(f): safety, including health and safety of port workers. -/
  | safety
  deriving DecidableEq, Repr

/-- Art. 15(1) and (2): who must be consulted. -/
inductive Consultees where
  /-- Art. 15(1): port users. -/
  | portUsers
  /-- Art. 15(2): port users and other relevant stakeholders. -/
  | usersAndStakeholders
  deriving DecidableEq, Repr

/-- Art. 15(1) and (2): the consultees for each topic. -/
def consultees : ConsultationTopic → Consultees
  | .chargingPolicy => .portUsers
  | _ => .usersAndStakeholders

/-- Art. 15(1): the kind of charge whose change is consulted on. -/
inductive ChargeKind where
  /-- Art. 2(9): a port infrastructure charge. -/
  | infrastructure
  /-- Art. 2(11): a port service charge. -/
  | service
  deriving DecidableEq, Repr

/-- Art. 15(1) (Assumption 9): the consultation on charging policy includes substantial changes to
    the port infrastructure charges, and to the port service charges where internal operators
    provide port services under public service obligations. -/
def chargeChangeConsultationRequired (k : ChargeKind) (substantial internalUnderPSO : Bool) :
    Bool :=
  match k with
  | .infrastructure => substantial
  | .service => substantial && internalUnderPSO

/-! ## Art. 21(1) and (2): existing contracts -/

/-- Art. 21(1): the cut-off date, 15 February 2017 (strictly before). -/
def contractCutoff : Date := ⟨2017, 2, 15⟩

/-- Art. 21(2): the deadline for amending contracts not limited in time, 1 July 2025. -/
def amendmentDeadline : Date := ⟨2025, 7, 1⟩

/-- Art. 21(1) and (2): how the Regulation treats a port service contract. -/
inductive ContractRegime where
  /-- The Regulation applies normally. -/
  | applies
  /-- Art. 21(1): outside the Regulation. -/
  | excluded
  /-- Art. 21(2): must be amended by the date given. -/
  | amendBy (d : Date)
  deriving DecidableEq, Repr

/-- Art. 21(1) and (2), Art. 10 (Assumption 6): the regime of a contract concluded on `concluded`
    for a category of service. Where Art. 21 does not apply to the category, the Regulation
    applies without transition. -/
def contractRegime (pilotageOptIn : Bool) (c : ServiceCategory) (concluded : Date)
    (limitedInTime : Bool) : ContractRegime :=
  if chapterIIApplies pilotageOptIn c && decide (concluded < contractCutoff) then
    if limitedInTime then .excluded else .amendBy amendmentDeadline
  else .applies

/-- Art. 21(1): contracts concluded on or after 15 February 2017 get no transition. -/
theorem later_contracts_apply (b : Bool) (c : ServiceCategory) (d : Date) (l : Bool)
    (h : contractCutoff ≤ d) : contractRegime b c d l = .applies := by
  have : ¬ d < contractCutoff := fun h' => by
    have h1 : contractCutoff.toDays ≤ d.toDays := h
    have h2 : d.toDays < contractCutoff.toDays := h'
    omega
  simp [contractRegime, this]

/-- Art. 21(1) and (2): an old contract is excluded exactly when limited in time. -/
theorem old_contract_regime (d : Date) (h : d < contractCutoff) :
    contractRegime false .towage d true = .excluded ∧
      contractRegime false .towage d false = .amendBy amendmentDeadline := by
  simp [contractRegime, chapterIIApplies, h]

/-! ## Art. 16, 17, 19, 20, 22: dates -/

/-- Art. 22: publication in the Official Journal, 3 March 2017. -/
def publication : Date := ⟨2017, 3, 3⟩

/-- Art. 22: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date := entryIntoForce publication none

/-- Art. 22: 23 March 2017. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2017, 3, 23⟩ := by decide

/-- Art. 16(7), Art. 17 and Art. 19: notifications to the Commission by 24 March 2019. -/
def notificationDeadline : Date := ⟨2019, 3, 24⟩

/-- Art. 20: the Commission report by 24 March 2023. -/
def reportDeadline : Date := ⟨2023, 3, 24⟩

/-- Art. 21, Art. 22: the dates of the Regulation are in order. -/
theorem dates_in_order :
    contractCutoff < publication ∧ publication < entryIntoForceDate ∧
      entryIntoForceDate < applicationDate ∧ applicationDate ≤ notificationDeadline ∧
      notificationDeadline < reliefStart ∧ reliefStart < reliefEnd ∧ reliefEnd < reportDeadline ∧
      reportDeadline < amendmentDeadline := by
  decide

/-- Art. 4(6): requirements published on 24 March 2019 for that date are in time; for
    requirements applying from 1 June 2026, publication on 1 April 2026 is late. -/
theorem minRequirements_examples :
    minRequirementsPublishedInTime ⟨2019, 3, 24⟩ ⟨2019, 3, 24⟩ = true ∧
      minRequirementsPublishedInTime ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = false ∧
      minRequirementsPublishedInTime ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = true := by decide

end EuLaw.Transport.PortServices
