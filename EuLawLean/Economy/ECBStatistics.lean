import EuLawLean.Institutions.OfficialJournal

/-!
# Collection of statistical information by the ECB: Council Regulation (EC) No 2533/98

Council Regulation (EC) No 2533/98 of 23 November 1998 concerning the collection of statistical
information by the European Central Bank, OJ L 318, 27.11.1998, p. 8,
ELI <http://data.europa.eu/eli/reg/1998/2533/oj>.

Version used: consolidated text 01998R2533-20260312, retrieved from CELLAR on 11 December 2026.
It includes the three amending acts recorded by CELLAR: Regulation (EC) No 951/2009 (M1, which
rewrote most of the act and added Arts. 2a, 3a, 8a to 8c), Regulation (EU) 2015/373 (M2) and
Regulation (EU) 2026/415 of 16 December 2025 (M3, OJ L of 20.2.2026), which replaced Art. 7(2)
and (4), added Art. 7a and Art. 8d and rewrote Art. 8. CELLAR records no later amendment.
Pending proposals were not checked against their text; none is modelled.

## Units

Amounts are natural numbers of euro cents: EUR 30 000 is `3000000`.

## Checked figures and rules

* Art. 1(12) and Art. 8(10): information is confidential when it allows a reporting agent or
  another person to be identified, directly or indirectly; information lawfully available to the
  public is not confidential.
* Art. 2(1): areas of collection (monetary and financial, banknote, payments, financial
  stability, balance of payments, international investment position), others only in duly
  justified cases.
* Art. 2(2): the reference reporting population, points (a) to (f); (a) to (d) need residence in
  a Member State, (e) and (f) in a participating Member State; (f) excludes S.12.
* Art. 2(3): entities with rights and obligations but without legal personality, and branches,
  are reporting agents; their legal representatives report; branches in one Member State in the
  same sub-sector count as one.
* Art. 2(4): the ECB may collect from a reporting agent data on its controlled entities and
  branches, which are then not reporting agents in their own right.
* Art. 3: the actual reporting population lies within the reference population; Art. 3(c)
  exemptions of classes; merits and costs assessment before a regulation on new statistics.
* Art. 3a: the seven statistical principles.
* Art. 5: ECB regulations bind the actual reporting population of participating Member States;
  the Commission is consulted when links with its requirements exist.
* Art. 6(1): verification and compulsory collection when a reporting agent residing in a
  participating Member State is suspected of an Art. 7(2) infringement; minimum-reserve data are
  verified under Art. 6 of Regulation 2531/98; the four powers (a) to (d).
* Art. 6(2): written notice with time limit, applicable sanctions and right to review.
* Art. 6(3), Art. 7(5): costs on the reporting agent if a breach is established, in addition to
  the sanction.
* Art. 6(6): assistance of the Member State when the agent opposes or obstructs.
* Art. 7(1): sanctions on reporting agents residing in a participating Member State.
* Art. 7(2), (3): infringements: no data by the deadline; incorrect, incomplete or non-compliant
  data; data below minimum standards; obstruction of verification.
* Art. 7(4) (as replaced by 2026/415): late data, daily penalty payment up to EUR 30 000 with a
  total up to EUR 500 000; the other infringements, fine up to EUR 500 000.
* Art. 7a: non-confidential data shared with the ESS on request under four conditions.
* Art. 8(2) to (4), (6), (8), (14): the channels of use and sharing of confidential statistical
  information and the bar on commercial, tax and legal-proceedings purposes with its two
  exceptions.
* Art. 8(12) and Art. 8a: information first exchanged with the ESS follows Art. 8a: transmission
  if necessary and justified (8a(1)), further transmission only with authorisation (8a(2)),
  exclusively statistical use (8a(3)), staff access limited to statistical staff (8a(6)).
* Art. 8b: annual confidentiality report.
* Art. 8d: free access to administrative data; integrated outputs treated as collected under
  Art. 5 of the Statute.
* Art. 9: entry into force on publication (27 November 1998); Art. 5, Art. 6(4) and Art. 8(9)
  apply from then, the rest from 1 January 1999.

## Differences with the figures in the request

The request recalled fines up to EUR 200 000 and daily penalties up to EUR 10 000 for at most
100 days. The text in force (Art. 7(4) as replaced by Regulation 2026/415) gives a daily penalty
of at most EUR 30 000 with a total of at most EUR 500 000 (no day count) and a fine of at most
EUR 500 000. The pre-2026 figures were not read in this run and are not modelled. Art. 3 has no
specific derogation for small reporting agents: Art. 3(c) lets the ECB exempt classes of
reporting agents fully or partly.

## Assumptions

* Regulation 2026/415 applies from 12 March 2026, the date of the consolidated version and the
  twentieth day after its publication on 20 February 2026; its final article was not read.
* Art. 7(4)(a): the penalty accrues per calendar day after the deadline until the data are
  received, and the total cap is a ceiling on the accrued amount (`cappedPenalty`).
* Art. 8(2): commercial, tax and other legal-proceedings purposes are not ESCB tasks;
  proceedings on failures to meet ECB obligations are.
* Art. 8(8)(b): the necessity condition still applies to the ESM to national parliament route;
  only the authorisation is waived.
* Qualitative conditions (necessity, justification, suspicion, identifiability) are Boolean
  inputs.

## Not modelled

Art. 2a (ESS cooperation) and Art. 4 (duty of Member States to organise themselves) are general
duties; Art. 8c (without prejudice to Regulations 2016/679 and 2018/1725) is a saving clause.
The procedure for sanctions under Regulation 2532/98 (Art. 7(6)) and the content of ECB
regulations under Arts. 5 and 6(4) are outside this act.

## Case law

CELLAR links no judgment to this act; none is cited.
-/

namespace EuLaw.Economy.ECBStatistics

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 9 and Regulation 2026/415: dates -/

/-- Art. 9, first paragraph: publication in the OJ on 27 November 1998 (OJ L 318). -/
def published : Date := ⟨1998, 11, 27⟩

/-- Art. 9, first paragraph: entry into force on the day of publication. -/
def inForce : Date := published

/-- Art. 9, second paragraph: general date of application, 1 January 1999. -/
def generalApplication : Date := ⟨1999, 1, 1⟩

/-- Art. 9, second paragraph: provisions applying from entry into force versus the others. -/
inductive Provision where
  /-- Art. 5 (regulatory power of the ECB). -/
  | art5
  /-- Art. 6(4) (ECB regulations on verification conditions). -/
  | art6_4
  /-- Art. 8(9) (information of reporting agents). -/
  | art8_9
  /-- Every other provision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 9, second paragraph: the date from which a provision applies. -/
def applicationDate : Provision → Date
  | .other => generalApplication
  | _ => inForce

/-- Art. 9, second paragraph: whether a provision applies on a date. -/
def applies (p : Provision) (d : Date) : Bool := decide (applicationDate p ≤ d)

/-- Art. 9: no provision applies before entry into force, and every provision applies from
1 January 1999. -/
theorem applicationDate_bounds (p : Provision) :
    inForce ≤ applicationDate p ∧ applicationDate p ≤ generalApplication := by
  cases p <;> decide

/-- Art. 7(2), (4) as replaced by Regulation 2026/415 (M3): publication of 2026/415 in the OJ on
20 February 2026. -/
def m3Published : Date := ⟨2026, 2, 20⟩

/-- Art. 7(2), (4) as replaced by Regulation 2026/415 (M3): assumed date of application,
12 March 2026 (date of the consolidated version 01998R2533-20260312). -/
def m3Applies : Date := ⟨2026, 3, 12⟩

/-- Regulation 2026/415: 12 March 2026 is the twentieth day following publication, the default
rule of Art. 297 TFEU (assumption: the final article of 2026/415 was not read). -/
theorem m3Applies_twentieth : entryIntoForce m3Published none = m3Applies := by decide

/-! ## Art. 1(12) and Art. 8(10): confidential statistical information -/

/-- Art. 1(12) and Art. 8(10): statistical information is confidential when it allows a person
to be identified, directly or indirectly, unless it is lawfully available to the public. -/
def isConfidential (identifiable lawfullyPublic : Bool) : Bool := identifiable && !lawfullyPublic

/-- Art. 8(10): public information is never confidential. -/
theorem public_not_confidential (i : Bool) : isConfidential i true = false := by
  cases i <;> rfl

/-! ## Art. 2(1): areas of collection -/

/-- Art. 2(1): the areas of collection named in the text, and any other area. -/
inductive Area where
  /-- Monetary and financial statistics. -/
  | monetaryFinancial
  /-- Banknote statistics. -/
  | banknote
  /-- Payments and payment systems statistics. -/
  | payments
  /-- Financial stability statistics. -/
  | financialStability
  /-- Balance of payments statistics. -/
  | balanceOfPayments
  /-- International investment position statistics. -/
  | internationalInvestmentPosition
  /-- Any other area. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1): collection is allowed within the reference reporting population and what is
necessary for the ESCB's tasks; outside the named areas only in duly justified cases. -/
def mayCollectInArea (a : Area) (necessary dulyJustified : Bool) : Bool :=
  necessary && (a != .other || dulyJustified)

/-! ## Art. 2(2): the reference reporting population -/

/-- Art. 1(3), (4): residence of a person, entity or branch. -/
inductive Residence where
  /-- Resident in a participating Member State (one that has adopted the euro). -/
  | participating
  /-- Resident in a Member State that has not adopted the euro. -/
  | nonParticipating
  /-- Resident in a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 2(2): residence in a Member State. -/
def Residence.inMemberState : Residence → Bool
  | .thirdCountry => false
  | _ => true

/-- Art. 1(3): residence in a participating Member State. -/
def Residence.isParticipating : Residence → Bool
  | .participating => true
  | _ => false

/-- Art. 2(2): the facts relevant to membership of the reference reporting population. -/
structure Agent where
  /-- Residence (Art. 1(4)). -/
  residence : Residence
  /-- Within the sector "financial corporations (S.12)" of ESA 2010 (point (a)). -/
  s12 : Bool := false
  /-- A post office giro institution (point (b)). -/
  postOfficeGiro : Bool := false
  /-- Holds cross-border positions or carried out cross-border transactions (point (c)). -/
  crossBorder : Bool := false
  /-- Has issued securities or electronic money (point (d)). -/
  issuer : Bool := false
  /-- Holds positions vis-a-vis, or transacted with, residents of other participating Member
  States (point (e)). -/
  intraEuroArea : Bool := false
  /-- A financial institution or undertaking of Art. 4(1), points (1) to (7), of Regulation
  575/2013 (point (f)). -/
  crrInstitution : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2): the six grounds of membership. -/
inductive Ground where
  /-- Point (a): financial corporation (S.12) resident in a Member State. -/
  | financialCorporation
  /-- Point (b): post office giro institution resident in a Member State. -/
  | postOfficeGiro
  /-- Point (c): cross-border positions or transactions. -/
  | crossBorder
  /-- Point (d): issuer of securities or electronic money. -/
  | issuer
  /-- Point (e): intra-euro-area positions or transactions, resident in a participating
  Member State. -/
  | intraEuroArea
  /-- Point (f): CRR institution outside S.12, resident in a participating Member State. -/
  | crrInstitution
  deriving DecidableEq, Repr

/-- Helper for Art. 2(2): a singleton list if the condition holds. -/
def opt (b : Bool) (g : Ground) : List Ground := if b then [g] else []

/-- Art. 2(2): the grounds on which an agent belongs to the reference reporting population. -/
def grounds (a : Agent) : List Ground :=
  if a.residence.inMemberState then
    opt a.s12 .financialCorporation ++ opt a.postOfficeGiro .postOfficeGiro ++
      opt a.crossBorder .crossBorder ++ opt a.issuer .issuer ++
      opt (a.residence.isParticipating && a.intraEuroArea) .intraEuroArea ++
      opt (a.residence.isParticipating && a.crrInstitution && !a.s12) .crrInstitution
  else []

/-- Art. 2(2): membership of the reference reporting population. -/
def inReference (a : Agent) : Bool := !(grounds a).isEmpty

/-- Art. 2(2): a third-country resident is never in the reference reporting population. -/
theorem thirdCountry_out (a : Agent) (h : a.residence = .thirdCountry) :
    inReference a = false := by
  simp [inReference, grounds, h, Residence.inMemberState]

/-- Art. 2(2)(f): a CRR institution in S.12 falls under point (a), not point (f). -/
theorem crr_s12_not_f (a : Agent) (h : a.s12 = true) : Ground.crrInstitution ∉ grounds a := by
  unfold grounds
  split <;> simp [opt, h]

/-- Art. 2(2)(e): an agent outside the euro area cannot rely on point (e). -/
theorem intraEuroArea_needs_participating (a : Agent) (h : a.residence ≠ .participating) :
    Ground.intraEuroArea ∉ grounds a := by
  have hp : a.residence.isParticipating = false := by
    cases hr : a.residence <;> simp_all [Residence.isParticipating]
  unfold grounds
  split <;> simp [opt, hp]

/-! ## Art. 2(3), (4): entities, branches, controlled entities -/

/-- Art. 2(3): the legal form of a reporting agent. -/
inductive Form where
  /-- A legal person. -/
  | legalPerson
  /-- A natural person or a collection of natural persons. -/
  | naturalPersons
  /-- An entity that is neither, but can be the subject of rights and obligations. -/
  | entityWithRights
  /-- A branch resident in another country than its head office. -/
  | branch
  deriving DecidableEq, Repr

/-- Art. 2(3): who fulfils the reporting obligation. -/
inductive Reporter where
  /-- The reporting agent itself. -/
  | itself
  /-- The persons legally representing it. -/
  | legalRepresentatives
  deriving DecidableEq, Repr

/-- Art. 2(3), first and second subparagraphs: entities without legal personality and branches
report through their legal representatives. -/
def reporter : Form → Reporter
  | .entityWithRights => .legalRepresentatives
  | .branch => .legalRepresentatives
  | _ => .itself

/-- Art. 2(3), second subparagraph: a branch is a reporting agent in its own right if it
satisfies Art. 2(2), legal personality aside, wherever its head office is. -/
def branchIsAgent (branchFacts : Agent) : Bool := inReference branchFacts

/-- Helper for Art. 2(3): removes duplicates from a list of (Member State, sub-sector) codes. -/
def dedup : List (Nat × Nat) → List (Nat × Nat)
  | [] => []
  | x :: xs => if x ∈ dedup xs then dedup xs else x :: dedup xs

/-- Art. 2(3), second subparagraph: branches in the same Member State belonging to the same
sub-sector count as one; the result is the number of branch reporting agents. Each branch is
given by a pair (Member State code, sub-sector code). -/
def branchUnits (bs : List (Nat × Nat)) : Nat := (dedup bs).length

/-- Art. 2(3): grouping never increases the number of reporting branches. -/
theorem branchUnits_le : ∀ bs : List (Nat × Nat), branchUnits bs ≤ bs.length
  | [] => by simp [branchUnits, dedup]
  | x :: xs => by
      have ih := branchUnits_le xs
      simp only [branchUnits] at ih ⊢
      simp only [dedup]
      split <;> simp only [List.length_cons] <;> omega

/-- Art. 2(4): the targets of collection through a reporting agent. -/
inductive Art24Target where
  /-- Point (a): an entity controlled by the reporting agent. -/
  | controlledEntity
  /-- Point (b): a branch of the reporting agent, wherever located. -/
  | branch
  deriving DecidableEq, Repr

/-- Art. 2(4), first subparagraph: the ECB may collect data on controlled entities and branches
from a reporting agent within the reference reporting population. -/
def mayCollectOn (reportingAgent : Agent) (_t : Art24Target) : Bool := inReference reportingAgent

/-- Art. 2(4), third subparagraph: controlled entities and branches reported on under Art. 2(4)
are not reporting agents in their own right for that purpose. -/
def ownRightUnder24 (_t : Art24Target) : Bool := false

/-! ## Arts. 3 and 5: the actual reporting population -/

/-- Art. 3: an ECB statistical reporting requirement, with its target population and the
classes it exempts under Art. 3(c). -/
structure Requirement where
  /-- The population the ECB specifies. -/
  targets : Agent → Bool
  /-- The classes fully exempted under Art. 3(c). -/
  exempt : Agent → Bool

/-- Arts. 3 and 5(1): the agent is in the actual reporting population of a requirement imposed
by ECB regulation: within the reference population, resident in a participating Member State,
targeted and not exempted. -/
def actual (r : Requirement) (a : Agent) : Bool :=
  inReference a && a.residence.isParticipating && r.targets a && !r.exempt a

/-- Art. 3: the actual reporting population lies within the reference reporting population. -/
theorem actual_sub_reference (r : Requirement) (a : Agent) (h : actual r a = true) :
    inReference a = true := by
  simp only [actual, Bool.and_eq_true] at h
  exact h.1.1.1

/-- Art. 5(1): ECB regulations bind only residents of participating Member States. -/
theorem actual_participating (r : Requirement) (a : Agent) (h : actual r a = true) :
    a.residence = .participating := by
  simp only [actual, Bool.and_eq_true] at h
  have := h.1.1.2
  cases hr : a.residence <;> simp_all [Residence.isParticipating]

/-- Art. 3(c): widening the exempted classes narrows the actual reporting population. -/
theorem exemption_narrows (t e e' : Agent → Bool) (he : ∀ a, e a = true → e' a = true)
    (a : Agent) (h : actual ⟨t, e'⟩ a = true) : actual ⟨t, e⟩ a = true := by
  simp only [actual, Bool.and_eq_true, Bool.not_eq_true'] at h ⊢
  refine ⟨h.1, ?_⟩
  cases hx : e a
  · rfl
  · have := he a hx
    simp_all

/-- Art. 3, second paragraph: a regulation on new statistics may be adopted only after the
merits and costs of the collection have been assessed. -/
def mayAdoptNewStatistics (meritsAndCostsAssessed : Bool) : Bool := meritsAndCostsAssessed

/-- Art. 5(2): the Commission is consulted on draft ECB regulations whenever links with its
statistical requirements exist. -/
def mustConsultCommission (linksWithCommissionRequirements : Bool) : Bool :=
  linksWithCommissionRequirements

/-! ## Art. 3a: statistical principles -/

/-- Art. 3a: the statistical principles governing European statistics produced by the ESCB. -/
inductive Principle where
  /-- Impartiality. -/
  | impartiality
  /-- Objectivity. -/
  | objectivity
  /-- Professional independence. -/
  | professionalIndependence
  /-- Cost-effectiveness. -/
  | costEffectiveness
  /-- Statistical confidentiality. -/
  | statisticalConfidentiality
  /-- Minimisation of the reporting burden. -/
  | minimalReportingBurden
  /-- High output quality, including reliability. -/
  | highOutputQuality
  deriving DecidableEq, Repr

/-- Art. 3a: the list of principles. -/
def principles : List Principle :=
  [.impartiality, .objectivity, .professionalIndependence, .costEffectiveness,
    .statisticalConfidentiality, .minimalReportingBurden, .highOutputQuality]

/-- Art. 3a: seven principles, each listed once. -/
theorem principles_complete (p : Principle) : p ∈ principles ∧ principles.length = 7 := by
  cases p <;> decide

/-! ## Art. 6: verification and compulsory collection -/

/-- Art. 6(1), points (a) to (d): the powers of verification and compulsory collection. -/
inductive Power where
  /-- (a) Require submission of documents. -/
  | requireDocuments
  /-- (b) Examine the books and records. -/
  | examineBooks
  /-- (c) Take copies or extracts. -/
  | takeCopies
  /-- (d) Obtain written or oral explanations. -/
  | obtainExplanations
  deriving DecidableEq, Repr

/-- Art. 6(1): the four powers. -/
def powers : List Power := [.requireDocuments, .examineBooks, .takeCopies, .obtainExplanations]

/-- Art. 6(1): the procedure under which verification is carried out. -/
inductive Route where
  /-- Art. 6 of this Regulation, under national procedures (Art. 6(3)). -/
  | thisRegulation
  /-- Art. 6 of Regulation 2531/98 on minimum reserves. -/
  | minimumReserves
  deriving DecidableEq, Repr

/-- Art. 6(1): the ECB and the national central bank may verify and compulsorily collect when
an agent residing in a participating Member State is suspected of an Art. 7(2) infringement. -/
def verificationRight (res : Residence) (suspected : Bool) : Bool :=
  res.isParticipating && suspected

/-- Art. 6(1): data needed to show compliance with minimum reserves are verified under Art. 6
of Regulation 2531/98. -/
def verificationRoute (minimumReserveData : Bool) : Route :=
  if minimumReserveData then .minimumReserves else .thisRegulation

/-- Art. 6(2): the written notice of a decision to verify or to collect compulsorily. -/
structure Notice where
  /-- Given in writing. -/
  inWriting : Bool
  /-- States the time limit for compliance. -/
  timeLimit : Option Date
  /-- States the sanctions applicable for non-compliance. -/
  sanctionsStated : Bool
  /-- States the right to review. -/
  reviewRightStated : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2): a notice is valid when written and stating the time limit, the sanctions and the
right to review. -/
def Notice.valid (n : Notice) : Bool :=
  n.inWriting && n.timeLimit.isSome && n.sanctionsStated && n.reviewRightStated

/-- Art. 6(3): the costs of the procedure borne by the reporting agent. -/
def costsOnAgent (costs : Nat) (breachEstablished : Bool) : Nat :=
  if breachEstablished then costs else 0

/-- Art. 6(6): the Member State where the premises are located must assist, including access to
the premises, when the agent opposes or obstructs. -/
def stateAssistanceDue (opposesOrObstructs : Bool) : Bool := opposesOrObstructs

/-! ## Art. 7: infringements and sanctions -/

/-- Art. 7(2) and (3): the infringements. -/
inductive Infringement where
  /-- Art. 7(2)(a): no data received by the established deadline. -/
  | noDataByDeadline
  /-- Art. 7(2)(b): data incorrect, incomplete or in a non-compliant form. -/
  | incorrect
  /-- Art. 7(2)(c): data below the minimum standards set by the ECB. -/
  | belowMinimumStandards
  /-- Art. 7(3): obstruction of verification or compulsory collection. -/
  | obstruction
  deriving DecidableEq, Repr

/-- Art. 7(4): a sanction, a daily penalty payment (rate per day and number of days) or a
fine. -/
inductive Sanction where
  /-- Art. 7(4)(a): daily penalty payment, rate in cents per day, number of days. -/
  | dailyPenalty (perDay days : Nat)
  /-- Art. 7(4)(b): fine in cents. -/
  | fine (amount : Nat)
  deriving DecidableEq, Repr

/-- Art. 7(4)(a): maximum daily penalty payment, EUR 30 000. -/
def maxDailyPenalty : Nat := 3000000

/-- Art. 7(4)(a): maximum total of daily penalty payments, EUR 500 000. -/
def maxPenaltyTotal : Nat := 50000000

/-- Art. 7(4)(b): maximum fine, EUR 500 000. -/
def maxFine : Nat := 50000000

/-- Art. 7(4): the total amount of a sanction. -/
def Sanction.total : Sanction → Nat
  | .dailyPenalty r n => r * n
  | .fine a => a

/-- Art. 7(1): the ECB may sanction reporting agents subject to reporting requirements and
residing in a participating Member State. -/
def sanctionable (subjectToRequirements : Bool) (res : Residence) : Bool :=
  subjectToRequirements && res.isParticipating

/-- Art. 7(4): a sanction is lawful for an infringement when it has the right type and stays
within the caps: late data, daily penalty; other infringements, fine. -/
def lawful (i : Infringement) : Sanction → Bool
  | .dailyPenalty r n =>
      i == .noDataByDeadline && decide (r ≤ maxDailyPenalty) && decide (r * n ≤ maxPenaltyTotal)
  | .fine a => i != .noDataByDeadline && decide (a ≤ maxFine)

/-- Art. 7(4): every lawful sanction stays at or below EUR 500 000. -/
theorem lawful_total_le (i : Infringement) (s : Sanction) (h : lawful i s = true) :
    s.total ≤ 50000000 := by
  cases s with
  | dailyPenalty r n =>
      simp only [lawful, Bool.and_eq_true, decide_eq_true_eq] at h
      exact h.2
  | fine a =>
      simp only [lawful, Bool.and_eq_true, decide_eq_true_eq] at h
      exact h.2

/-- Art. 7(4): the type of sanction is fixed by the infringement (exclusivity). -/
theorem lawful_type (i : Infringement) (s : Sanction) (h : lawful i s = true) :
    (i = .noDataByDeadline ↔ ∃ r n, s = .dailyPenalty r n) := by
  cases i <;> cases s <;> simp_all [lawful]

/-- Art. 7(4): lowering a lawful fine keeps it lawful. -/
theorem fine_mono (i : Infringement) {a b : Nat} (hab : a ≤ b) (h : lawful i (.fine b) = true) :
    lawful i (.fine a) = true := by
  simp only [lawful, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_trans hab h.2⟩

/-- Art. 7(4)(a): at the maximum daily rate, the total cap is reached after 16 full days. -/
theorem fullRateDays : maxPenaltyTotal / maxDailyPenalty = 16 := by decide

/-- Art. 7(4)(a): the accrued daily penalty, capped at EUR 500 000 (assumption: the cap limits
the accrued amount). -/
def cappedPenalty (perDay days : Nat) : Nat := min (perDay * days) maxPenaltyTotal

/-- Art. 7(4)(a): the accrued penalty never exceeds the total cap. -/
theorem cappedPenalty_le (r n : Nat) : cappedPenalty r n ≤ maxPenaltyTotal := by
  unfold cappedPenalty
  exact Nat.min_le_right _ _

/-- Art. 7(4)(a): the accrued penalty grows with the delay. -/
theorem cappedPenalty_mono (r : Nat) {m n : Nat} (h : m ≤ n) :
    cappedPenalty r m ≤ cappedPenalty r n := by
  unfold cappedPenalty
  have := Nat.mul_le_mul_left r h
  omega

/-- Art. 7(2)(a): days of delay between the established deadline and receipt of the data. -/
def daysLate (deadline received : Date) : Nat := received.toDays - deadline.toDays

/-- Art. 7(4)(a): the daily penalty accrued for data received late. -/
def latePenalty (perDay : Nat) (deadline received : Date) : Nat :=
  cappedPenalty perDay (daysLate deadline received)

/-- Art. 7(2)(a): data received by the deadline attract no penalty. -/
theorem onTime_no_penalty (r : Nat) (deadline received : Date) (h : received ≤ deadline) :
    latePenalty r deadline received = 0 := by
  have h' : received.toDays ≤ deadline.toDays := h
  have : daysLate deadline received = 0 := by unfold daysLate; omega
  simp [latePenalty, cappedPenalty, this]

/-- Art. 7(4)(a): the later the data, the higher the penalty (up to the cap). -/
theorem latePenalty_mono (r : Nat) (deadline : Date) {a b : Date} (h : a ≤ b) :
    latePenalty r deadline a ≤ latePenalty r deadline b := by
  have h' : a.toDays ≤ b.toDays := h
  apply cappedPenalty_mono
  unfold daysLate
  omega

/-- Art. 7(4)(a): counterexample: the uncapped product is not always lawful; 17 days at the
maximum rate exceed the total cap. -/
theorem uncapped_17_days_unlawful :
    lawful .noDataByDeadline (.dailyPenalty maxDailyPenalty 17) = false := by decide

/-- Art. 7(4)(a): non-vacuity: 16 days at the maximum rate are lawful. -/
theorem full_16_days_lawful :
    lawful .noDataByDeadline (.dailyPenalty maxDailyPenalty 16) = true := by decide

/-- Art. 7(5) with Art. 6(3): the total burden on the agent, the sanction plus the costs of the
procedure when a breach is established. -/
def totalBurden (s : Sanction) (costs : Nat) (breachEstablished : Bool) : Nat :=
  s.total + costsOnAgent costs breachEstablished

/-- Art. 7(5): the costs are additional to the sanction, never offset against it. -/
theorem burden_ge_sanction (s : Sanction) (c : Nat) (b : Bool) : s.total ≤ totalBurden s c b := by
  unfold totalBurden
  omega

/-! ## Art. 7a: non-confidential data for the ESS -/

/-- Art. 7a: an ESCB member shares non-confidential data with the ESS on request when the data
are necessary and available in aggregate form, in an area of shared responsibility or common
interest, and needed for the tasks of the requesting ESS authority. -/
def mustShareWithESS (requested necessary aggregateAvailable sharedArea neededForTasks : Bool) :
    Bool :=
  requested && necessary && aggregateAvailable && sharedArea && neededForTasks

/-! ## Art. 8: use and sharing of confidential statistical information -/

/-- Art. 8(2), (3), (6), (14): the channels of use or sharing. -/
inductive Channel where
  /-- Art. 8(2): within the ESCB for its tasks. -/
  | escbTasks
  /-- Art. 8(3)(a): prudential supervision tasks of the ESCB member. -/
  | prudentialSupervision
  /-- Art. 8(3)(b): other legitimate parties (ESRB, SSM, ESAs, SRB and national authorities). -/
  | otherLegitimateParty
  /-- Art. 8(3)(c)(i): the ESM and supervisory or financial stability authorities. -/
  | esmOrSupervisor
  /-- Art. 8(3)(c)(ii): authorities entitled to collect the same information. -/
  | collectionEntitled
  /-- Art. 8(3)(d): ESS authorities, under Art. 8a(1), (2). -/
  | essAuthority
  /-- Art. 8(3)(e): researchers of scientific research bodies. -/
  | researcher
  /-- Art. 8(3)(f): national central banks' functions other than those of the Statute. -/
  | ncbOtherFunctions
  /-- Art. 8(3)(g): any purpose with the explicit consent of the identifiable person. -/
  | consent
  /-- Art. 8(6)(a): core reference data shared with a reporting agent. -/
  | agentCoreReference
  /-- Art. 8(6)(b): data from sources available to the reporting agent. -/
  | agentAvailableSource
  /-- Art. 8(14): service providers supporting the tasks. -/
  | serviceProvider
  deriving DecidableEq, Repr

/-- Art. 8(4): the purpose of a use or sharing. -/
inductive Purpose where
  /-- The task or statistical purpose of the channel. -/
  | task
  /-- Commercial purposes. -/
  | commercial
  /-- Tax purposes. -/
  | tax
  /-- Legal proceedings other than those of Art. 8(4)(a). -/
  | legalProceedings
  /-- Art. 8(4)(a): proceedings on a failure to fulfil an obligation under ECB regulations or
  decisions. -/
  | ecbObligationProceedings
  deriving DecidableEq, Repr

/-- Art. 8(4): purposes barred in principle. -/
def Purpose.restricted : Purpose → Bool
  | .commercial | .tax | .legalProceedings => true
  | _ => false

/-- Art. 8(4): the channels of Art. 8(3), points (a) to (f), to which the bar applies. -/
def Channel.underPara3AtoF : Channel → Bool
  | .prudentialSupervision | .otherLegitimateParty | .esmOrSupervisor | .collectionEntitled
  | .essAuthority | .researcher | .ncbOtherFunctions => true
  | _ => false

/-- Art. 8: the facts of a proposed use or sharing. -/
structure Request where
  /-- The channel relied on. -/
  channel : Channel
  /-- The purpose. -/
  purpose : Purpose := .task
  /-- The ESCB member is a national central bank (Art. 8(3)(f)). -/
  holderIsNCB : Bool := false
  /-- Necessity, to the extent and level of detail required by the channel (Art. 8(3)(c),
  8(6), 8(14), 8a(1)). -/
  necessary : Bool := false
  /-- For tasks relating to supervision or the stability and effectiveness of the financial
  system (Art. 8(3)(b)). -/
  supervisionOrStability : Bool := false
  /-- The need has been justified (Art. 8a(1)). -/
  justified : Bool := false
  /-- The data allow direct identification (Art. 8(3)(e)). -/
  directlyIdentifiable : Bool := true
  /-- Explicit consent of the identifiable person (Art. 8(3)(g)). -/
  explicitConsent : Bool := false
  /-- Exclusively core reference data used to identify and classify the agent, its affiliates
  or counterparties (Art. 8(6)(a)). -/
  coreReferenceOnly : Bool := false
  /-- Taken from sources available to the reporting agent (Art. 8(6)(b)). -/
  availableToAgent : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8: the deontic status of a use or sharing. -/
inductive Status where
  /-- Mandatory ("shall"). -/
  | obliged
  /-- Allowed ("may"). -/
  | permitted
  /-- Not allowed. -/
  | prohibited
  deriving DecidableEq, Repr

/-- Art. 8(4): the bar on commercial, tax and legal-proceedings purposes for Art. 8(3)(a) to
(f); the exception of Art. 8(4)(b) lifts it for national central banks' non-Statute functions,
the exception of Art. 8(4)(a) is built into `Purpose.restricted`. -/
def barred (r : Request) : Bool :=
  r.channel.underPara3AtoF && r.purpose.restricted && r.channel != .ncbOtherFunctions

/-- Helper for Art. 8(4): `s` unless the bar applies. -/
def unlessBarred (r : Request) (s : Status) : Status := if barred r then .prohibited else s

/-- Art. 8(2) to (6), (14) and Art. 8a(1), (3): the status of a use or sharing. -/
def status (r : Request) : Status :=
  match r.channel with
  | .escbTasks =>
      if r.purpose == .task || r.purpose == .ecbObligationProceedings then .obliged
      else .prohibited
  | .prudentialSupervision => unlessBarred r .permitted
  | .otherLegitimateParty =>
      if r.supervisionOrStability then unlessBarred r .obliged else .prohibited
  | .esmOrSupervisor => if r.necessary then unlessBarred r .permitted else .prohibited
  | .collectionEntitled => if r.necessary then unlessBarred r .permitted else .prohibited
  | .essAuthority =>
      if r.purpose == .task && r.necessary && r.justified then .obliged else .prohibited
  | .researcher => if r.directlyIdentifiable then .prohibited else unlessBarred r .permitted
  | .ncbOtherFunctions => if r.holderIsNCB then .permitted else .prohibited
  | .consent => if r.explicitConsent then .permitted else .prohibited
  | .agentCoreReference =>
      if r.coreReferenceOnly && r.necessary then .permitted else .prohibited
  | .agentAvailableSource =>
      if r.availableToAgent && r.necessary then .permitted else .prohibited
  | .serviceProvider => if r.necessary then .permitted else .prohibited

/-- Art. 8(4): for the channels of Art. 8(3)(a) to (e), a commercial purpose is prohibited. -/
theorem commercial_prohibited (r : Request) (hp : r.purpose = .commercial)
    (hc : r.channel.underPara3AtoF = true) (hn : r.channel ≠ .ncbOtherFunctions) :
    status r = .prohibited := by
  rcases r with ⟨c, p, _, _, _, _, _, _, _, _⟩
  cases c <;> simp_all [status, unlessBarred, barred, Purpose.restricted,
    Channel.underPara3AtoF] <;> split <;> simp

/-- Art. 8(4)(a) against Art. 8a(3): proceedings on ECB obligations may use data held for
prudential supervision, but never data exchanged with the ESS. -/
theorem ess_stricter_than_8_4 :
    status ⟨.prudentialSupervision, .ecbObligationProceedings, false, false, false, false, true,
        false, false, false⟩ = .permitted ∧
      status ⟨.essAuthority, .ecbObligationProceedings, false, true, false, true, true, false,
        false, false⟩ = .prohibited := by decide

/-- Art. 8(3)(g): consent lifts the purpose bar, which covers only points (a) to (f). -/
theorem consent_any_purpose (p : Purpose) :
    status { channel := .consent, purpose := p, explicitConsent := true } = .permitted := by
  cases p <;> decide

/-- Art. 8(3)(e): directly identifying data are never given to researchers. -/
theorem researcher_not_identifying (r : Request) (hc : r.channel = .researcher)
    (h : r.directlyIdentifiable = true) : status r = .prohibited := by
  simp [status, hc, h]

/-- Art. 8(3)(f) with Art. 8(4)(b): a national central bank may use the data for its non-Statute
functions even for tax purposes; the ECB may not. -/
theorem ncb_tax_exception :
    status { channel := .ncbOtherFunctions, purpose := .tax, holderIsNCB := true } =
        .permitted ∧
      status { channel := .ncbOtherFunctions, purpose := .tax, holderIsNCB := false } =
        .prohibited := by decide

/-- Art. 8(5) and Art. 8d: confidential information from other sources, once integrated with
statistical information, follows the rules for confidential statistical information. -/
def integratedIsStatistical (integrated : Bool) : Bool := integrated

/-- Art. 8(8)(b): onward transmission by a recipient. -/
structure Onward where
  /-- Necessary for the recipient's statutory tasks. -/
  necessary : Bool
  /-- Explicitly authorised by the ESCB member that shared the information. -/
  authorised : Bool
  /-- Transmission from an ESM member to a national parliament required under national law. -/
  esmToParliamentRequired : Bool := false
  /-- The ESM member consulted the ESCB member beforehand. -/
  esmConsulted : Bool := false
  /-- The parliament's Member State has taken the protection measures of Art. 8(8)(a). -/
  protectionMeasures : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(8)(b): onward transmission needs necessity and explicit authorisation; the
authorisation is waived for ESM members transmitting to national parliaments as required by
national law, after consultation and with protection measures in place. -/
def Onward.allowed (o : Onward) : Bool :=
  o.necessary &&
    (o.authorised || (o.esmToParliamentRequired && o.esmConsulted && o.protectionMeasures))

/-- Art. 8(8)(b): without authorisation or the ESM route, onward transmission is barred. -/
theorem onward_needs_authorisation (o : Onward) (ha : o.authorised = false)
    (he : o.esmToParliamentRequired = false) : o.allowed = false := by
  simp [Onward.allowed, ha, he]

/-! ## Art. 8(12) and Art. 8a: exchange with the ESS -/

/-- Art. 8(12): the article governing confidential statistical information. -/
inductive Regime where
  /-- Art. 8. -/
  | art8
  /-- Art. 8a, for information initially transmitted between an ESS authority and an ESCB
  member. -/
  | art8a
  deriving DecidableEq, Repr

/-- Art. 8(12): information first exchanged with the ESS falls under Art. 8a, not Art. 8. -/
def regime (initiallyFromESSExchange : Bool) : Regime :=
  if initiallyFromESSExchange then .art8a else .art8

/-- Art. 8a(1): transmission from an ESCB member to an ESS authority. -/
def essTransmissionAllowed (necessaryForEuropeanStatistics justified : Bool) : Bool :=
  necessaryForEuropeanStatistics && justified

/-- Art. 8a(2): further transmission needs the explicit authorisation of the collecting
authority. -/
def essFurtherTransmission (authorisedByCollector : Bool) : Bool := authorisedByCollector

/-- Art. 8a(3): data exchanged between the ESS and the ESCB are used for exclusively statistical
purposes, never for administrative, tax, legal-proceedings or Art. 6 and 7 purposes. -/
def essUseAllowed (exclusivelyStatistical : Bool) : Bool := exclusivelyStatistical

/-- Art. 8a(4): data from the ESS obtained from public sources are not confidential for
dissemination. -/
def essConfidentialForDissemination (fromPublicData : Bool) : Bool := !fromPublicData

/-- Art. 8a(6): only staff in statistical activities in their specific domain have access, for
statistical purposes only, even after the cessation of their functions. -/
def essStaffAccess (statisticalStaffInDomain : Bool) : Bool := statisticalStaffInDomain

/-! ## Arts. 8b and 8d -/

/-- Art. 8b: the ECB publishes a confidentiality report every year: the reports due for the
years `fromYear` to `toYear` inclusive. -/
def confidentialityReports (fromYear toYear : Nat) : Nat := toYear + 1 - fromYear

/-- Art. 8d, first paragraph: access to administrative data is free of charge. -/
def adminDataFee : Nat := 0

end EuLaw.Economy.ECBStatistics
