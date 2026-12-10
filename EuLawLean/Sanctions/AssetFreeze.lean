import EuLawLean.Sanctions.Ownership
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Regulation (EU) No 269/2014: the Ukraine territorial-integrity asset freeze

Council Regulation (EU) No 269/2014 of 17 March 2014 concerning restrictive measures in respect
of actions undermining or threatening the territorial integrity, sovereignty and independence
of Ukraine (OJ L 78, 17.3.2014, p. 6), with Council Decision 2014/145/CFSP (OJ L 78, 17.3.2014,
p. 16), its CFSP basis.

## Status on 10 December 2026

* Latest consolidated version: 02014R0269-20261116 (16 November 2026, after Council
  Implementing Regulation (EU) 2026/2574, M130 of the consolidated text), retrieved from
  CELLAR; Decision 2014/145/CFSP consolidated as 02014D0145-20261116 (after Decision (CFSP)
  2026/2575).
* Packages: 22 packages of sanctions against Russia had been adopted since February 2022; the
  last four, which amended this Regulation, are the 19th (23 October 2025, Council
  Regulation (EU) 2025/2037, which inserted the definitions of owning and controlling in
  Art. 1(i) and (j), replaced Art. 2 and added criterion (n) on Ukrainian children), the 20th
  (23 April 2026, Council Regulation (EU) 2026/511 and Implementing Regulation 2026/509), the
  21st (23 July 2026, Council Regulation (EU) 2026/1844 and Implementing Regulation
  2026/1843, which replaced Art. 11a(1) and added Art. 11c) and the 22nd (12 October 2026,
  Implementing Regulations (EU) 2026/2281 and 2026/2292, listings only, about 1 600 new
  entries). Council Regulation (EU) 2026/1336 (15 June 2026), outside a numbered package,
  added Art. 6b(5l), a temporary wind-down derogation for one listed entity (until
  31 December 2026, critical components until 16 March 2027), not modelled.
* Duration: the listings used to be renewed every six months, until 15 March and 15 September
  (last six-month renewal: Decision (CFSP) 2026/696 of 14 March 2026, until 15 September 2026).
  Correction to the six-month rhythm: Council Decision (CFSP) 2026/2161 of 22 September 2026
  replaced the second paragraph of Art. 6 of Decision 2014/145/CFSP by "This Decision shall
  apply until 22 September 2029" (recital 4: renewed "for a further 36 months"), and deleted
  seven entries (three deceased persons and four others), in parallel with Council
  Implementing Regulation (EU) 2026/2160. The next expiry is therefore 22 September 2029.
  Art. 14(4) of the Regulation still requires a review of Annex I "at regular intervals and at
  least every 12 months", so the next review is due by 22 September 2027 at the latest.
* Pending: none affecting the articles modelled here was found.

## Articles modelled

* Art. 3(1)(a) to (n): listing criteria; Art. 3(1a) deceased persons may be retained;
  Art. 3(1b) leading businesspersons claiming a transfer of their business after
  24 February 2022 stay listed unless "sufficient, recent and reliable information"
  shows they no longer meet criterion (g).
* Art. 2a: (1) exemption from Art. 2(2) for pillar-assessed humanitarian partners;
  (2) authorisations for exclusively humanitarian purposes in Ukraine; (3) deemed granted
  without a negative decision, request for information or notice of additional time within
  5 working days of receipt.
* Art. 4(1)(a) to (g): authorisations for basic needs, legal fees, holding fees,
  extraordinary expenses (notified to the other Member States and the Commission at least two
  weeks before the authorisation), diplomatic missions, cultural policy, historical
  responsibility programmes.
* Art. 5: release for a decision: an arbitral decision rendered before the listing date, or a
  judicial or administrative decision rendered in the Union, or a judicial decision
  enforceable in the Member State, before or after that date; used only for the claims secured;
  not for the benefit of a listed person; not contrary to public policy.
* Art. 5a (deprivation in the public interest, compensation frozen), Art. 5b (compulsory
  transfers, criterion (j)), Art. 5c (arbitration costs awarded after listing in proceedings
  initiated by the listed person, to a party neither listed nor Russian; costs only).
* Art. 6: payments due under a contract concluded, or an obligation that arose, before the
  listing date, if the payment is not in breach of Art. 2(2).
* Exemptions without authorisation: Art. 2a(1), Art. 6c (electronic communications),
  Art. 6f (pilot services), Art. 7 (crediting of frozen accounts, additions frozen).
* Art. 8(1): reporting by operators within two weeks of acquiring the information.
* Art. 9: (1) circumvention, including participation "being aware that the participation may
  have that object or effect and accepting that possibility" (codifying Case C-72/11
  Afrasiabi, EU:C:2011:874, paras. 66 to 68); (2) listed persons report their assets before
  1 September 2022 or within 6 weeks of listing, whichever is latest; (3) failure to report is
  participation in circumvention.
* Art. 10: (1) no liability for a freeze in good faith, unless negligence is proved; (2) no
  liability without knowledge or reasonable cause to suspect.
* Art. 14(4): review at least every 12 months; Decision 2014/145/CFSP Art. 6: duration.
* Art. 17: scope.

Periods use Regulation 1182/71 (`EuLaw.Time.Reg1182_71.periodEnd`) and, for working days,
`EuLaw.Institutions.AccessToDocuments.addWorkingDays`; the holidays of the Member State are a
parameter.

Case law shaping the rules: C-117/06 Möllendorf (EU:C:2007:596): making available covers the
final transfer of ownership, even under a contract concluded before listing; C-340/08 M and
Others (EU:C:2010:232): Art. 2(2) is read broadly but requires a transfer that the listed
person can use; C-72/11 Afrasiabi: circumvention and dolus eventualis.

Assumptions: whether a criterion is met, the purposes of Art. 4 (`purposeShown`), and
good faith and negligence (Art. 10) are inputs. Art. 4(1)(a) to (g) are distinct grounds of
one article; Art. 5a to 6b conditions other than those stated are `purposeShown`.

Not modelled: Art. 2a(4), Arts. 6a, 6b, 6d, 6e, 6g, 6h (named entities), Art. 8(1a) to (5),
Art. 11 (no claims), Arts. 11a to 11c, penalties (Art. 15, national law and Directive (EU)
2024/1226).
-/

namespace EuLaw.Sanctions.Reg269

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments

/-! ## Listing criteria (Art. 3) -/

/-- Natural or legal persons (legal persons include entities and bodies). -/
inductive PersonKind where
  | natural
  | legal
  deriving DecidableEq, Repr

/-- Art. 3(1), points (a) to (n). -/
inductive Criterion where
  /-- (a) natural persons responsible for, supporting or implementing actions undermining
      Ukraine's territorial integrity, or stability or security in Ukraine. -/
  | responsible
  /-- (b) legal persons supporting such actions materially or financially. -/
  | legalSupport
  /-- (c) legal persons in Crimea or Sevastopol whose ownership was transferred contrary to
      Ukrainian law, or that benefited from such a transfer. -/
  | crimeaTransfer
  /-- (d) supporting or benefiting from Russian decision-makers responsible for the
      annexation of Crimea or the destabilisation of Ukraine. -/
  | decisionMakers
  /-- (e) transactions with separatist groups in the Donbas. -/
  | donbas
  /-- (f) supporting or benefiting from the Government of the Russian Federation. -/
  | government
  /-- (g) leading businesspersons operating in Russia and their immediate family members, or
      persons in sectors providing a substantial source of revenue to the Government. -/
  | businesspersons
  /-- (h) facilitating infringements of the anti-circumvention prohibitions, or otherwise
      significantly frustrating the measures. -/
  | frustrating
  /-- (i) legal persons in the Russian IT sector with FSB or weapons licences. -/
  | itSector
  /-- (j) entities whose ownership was compulsorily transferred from Union owners, persons
      benefiting, and persons appointed to their boards without consent. -/
  | compulsoryTransfer
  /-- (k) owners, controllers, managers or operators of shadow-fleet vessels, and supporters. -/
  | shadowFleet
  /-- (l) forming part of, supporting or benefiting from Russia's military-industrial
      complex. -/
  | militaryIndustrial
  /-- (m) enabling transfers of the business interests of listed leading businesspersons. -/
  | transferEnablers
  /-- (n) deportation, forced transfer, forced assimilation or militarised education of
      Ukrainian minors (added by Regulation 2025/2037). -/
  | minors
  deriving DecidableEq, Repr

/-- Art. 3(1): the kinds of person each criterion can apply to. Points (a) (natural persons)
    and (b), (c), (i) (legal persons, entities or bodies) are limited; the others name both.
    The closing words ("and ... persons ... associated with them") extend every criterion to
    associated persons of either kind (`associated`). -/
def Criterion.appliesTo : Criterion → PersonKind → Bool
  | .responsible, p => p == .natural
  | .legalSupport, p | .crimeaTransfer, p | .itSector, p => p == .legal
  | _, _ => true

/-- Art. 3(1): the person may be listed on `c`, directly or as an associated person. -/
def eligible (c : Criterion) (k : PersonKind) (meets associated : Bool) : Bool :=
  meets && (c.appliesTo k || associated)

/-- Art. 3(1b): a leading businessperson listed under point (g) who claims to have transferred
    the business after 24 February 2022 stays listed unless sufficient, recent and reliable
    information shows that the criterion is no longer met. -/
def staysListedAfterTransferClaim (sufficientRecentReliable : Bool) : Bool :=
  !sufficientRecentReliable

/-- Art. 3(1b): a claimed transfer alone never removes a leading businessperson. -/
theorem transfer_claim_alone_insufficient : staysListedAfterTransferClaim false = true := rfl

/-! ## Duration and review -/

/-- Decision 2014/145/CFSP Art. 6, second paragraph, as replaced by Decision (CFSP) 2026/2161:
    "This Decision shall apply until 22 September 2029". -/
def applicationEnd : Date := ⟨2029, 9, 22⟩

/-- The previous end date, under Decision (CFSP) 2026/696 (six-month renewal). -/
def previousApplicationEnd : Date := ⟨2026, 9, 15⟩

/-- Art. 14(4): review at least every 12 months. -/
def reviewMonths : Nat := 12

/-- Art. 14(4): the latest date for the next review after a review on `last`. -/
def nextReviewDue (last : Date) : Date := last.addMonths reviewMonths

/-- An entry in Annex I. -/
structure Listing where
  listedOn : Date
  /-- Date from which the entry is deleted (delisting, Art. 14(3) review, annulment). -/
  delistedOn : Option Date := none

/-- The person is listed on `d`, if the CFSP Decision applies until `endDate` (inclusive). -/
def Listing.activeOn (l : Listing) (d : Date) (endDate : Date := applicationEnd) : Bool :=
  decide (l.listedOn ≤ d) && (match l.delistedOn with | none => true | some x => decide (d < x))
    && decide (d ≤ endDate)

/-- Without a renewal, no one is listed after the end date. -/
theorem not_active_after_end (l : Listing) {d e : Date} (h : e < d) :
    l.activeOn d e = false := by
  have : ¬ d ≤ e := by
    show ¬ d.toDays ≤ e.toDays
    have : e.toDays < d.toDays := h; omega
  simp [Listing.activeOn, this]

/-- A renewal (a later end date) never removes a listing. -/
theorem active_mono_end (l : Listing) {d e e' : Date} (h : e ≤ e')
    (ha : l.activeOn d e = true) : l.activeOn d e' = true := by
  simp only [Listing.activeOn, Bool.and_eq_true, decide_eq_true_eq] at ha ⊢
  refine ⟨ha.1, ?_⟩
  have h1 : d.toDays ≤ e.toDays := ha.2
  have h2 : e.toDays ≤ e'.toDays := h
  show d.toDays ≤ e'.toDays
  omega

/-! ## Derogations and exemptions -/

/-- The kind of decision in Art. 5 and Art. 5c. -/
inductive DecisionKind where
  | arbitral
  /-- A judicial decision rendered in the Union. -/
  | judicialUnion
  /-- An administrative decision rendered in the Union. -/
  | administrativeUnion
  /-- A judicial decision rendered outside the Union, enforceable in the Member State. -/
  | judicialEnforceable
  deriving DecidableEq, Repr

/-- A decision on which a release is sought. -/
structure Decision where
  kind : DecisionKind
  renderedOn : Date

/-- Grounds for releasing frozen funds or making funds available. -/
inductive Ground where
  /-- Art. 2a(1): pillar-assessed humanitarian partners (exemption from Art. 2(2)). -/
  | humanitarianPartner
  /-- Art. 2a(2): exclusively humanitarian purposes in Ukraine (authorisation). -/
  | humanitarian
  /-- Art. 4(1)(a): basic needs. -/
  | basicNeeds
  /-- Art. 4(1)(b): reasonable legal fees and expenses. -/
  | legalFees
  /-- Art. 4(1)(c): routine holding or maintenance fees. -/
  | holdingFees
  /-- Art. 4(1)(d): extraordinary expenses, notified two weeks in advance. -/
  | extraordinaryExpenses
  /-- Art. 4(1)(e): diplomatic missions, consular posts, international organisations. -/
  | diplomatic
  /-- Art. 4(1)(f): state-funded cultural organisations of Member States in Russia. -/
  | culturalPolicy
  /-- Art. 4(1)(g): historical responsibility programmes, ethnic minorities in Russia. -/
  | historicalResponsibility
  /-- Art. 5: judicial, administrative or arbitral decision. -/
  | priorDecision
  /-- Art. 5a: deprivation in the public interest, compensation frozen. -/
  | deprivation
  /-- Art. 5b: compulsory transfers in Russia (criterion (j)). -/
  | compulsoryTransfer
  /-- Art. 5c: arbitration costs. -/
  | arbitrationCosts
  /-- Art. 6: payments due under prior contracts or obligations. -/
  | priorContract
  /-- Art. 6c: electronic communication services (exemption). -/
  | telecom
  /-- Art. 6f: pilot services for maritime safety (exemption). -/
  | pilotServices
  /-- Art. 7: crediting of frozen accounts (exemption from Art. 2(2)). -/
  | crediting
  deriving DecidableEq, Repr

/-- Exemptions apply by law; every other ground is a derogation that needs an authorisation of
    the competent authority. -/
def Ground.isExemption : Ground → Bool
  | .humanitarianPartner | .telecom | .pilotServices | .crediting => true
  | _ => false

/-- A request to release frozen funds, or to make funds available, to or for a listed
    person. -/
structure Request where
  ground : Ground
  /-- Date of listing of the person concerned. -/
  listedOn : Date
  /-- The competent authority has authorised (including a deemed grant, Art. 2a(3)). -/
  authorised : Bool := false
  authorisedOn : Option Date := none
  /-- Art. 4(1)(d): date of notification to the other Member States and the Commission. -/
  notifiedOn : Option Date := none
  /-- Art. 5, 5c: the decision relied on. -/
  decision : Option Decision := none
  /-- Art. 5(1)(c), 5c(1), 6(1)(b): the payment or decision benefits a listed (or owned or
      controlled) person. -/
  benefitsListed : Bool := false
  /-- Art. 5(1)(d): recognition is not contrary to public policy. -/
  publicPolicyOk : Bool := true
  /-- Art. 5(1)(b), 5c(2): used only for the claims secured (Art. 5) or costs (Art. 5c). -/
  limitedToClaims : Bool := true
  /-- Art. 6: date of the contract, or when the obligation arose. -/
  contractOn : Option Date := none
  /-- Art. 5c(1): the arbitration was initiated by the listed person. -/
  initiatedByListed : Bool := false
  /-- Art. 5c(1): the costs are awarded to a Russian national or a person established in
      Russia (or subject to Regulation 833/2014). -/
  awardeeRussian : Bool := false
  /-- Art. 5a: the compensation paid for the deprivation is frozen; Art. 7: additions are
      frozen. -/
  proceedsFrozen : Bool := true
  /-- The purpose required by the ground, as determined by the competent authority or the
      operator (Arts. 2a, 4, 5b, 6c, 6f). -/
  purposeShown : Bool := true

/-- Art. 4(1)(d): notification at least two weeks before the authorisation. -/
def notifiedInTime (r : Request) : Bool :=
  match r.notifiedOn, r.authorisedOn with
  | some n, some a => decide (n.toDays + 14 ≤ a.toDays)
  | _, _ => false

/-- Art. 5(1)(a): an arbitral decision counts only if rendered before the listing; a Union
    judicial or administrative decision, or an enforceable judicial decision, at any time. -/
def decisionQualifies (listedOn : Date) : Option Decision → Bool
  | some ⟨.arbitral, d⟩ => decide (d < listedOn)
  | some ⟨_, _⟩ => true
  | none => false

/-- Art. 5c(1): an arbitral decision rendered after the listing. -/
def arbitralAfterListing (listedOn : Date) : Option Decision → Bool
  | some ⟨.arbitral, d⟩ => decide (listedOn < d)
  | _ => false

/-- The substantive conditions of the ground, other than the authorisation. -/
def conditions (r : Request) : Bool :=
  match r.ground with
  | .extraordinaryExpenses => r.purposeShown && notifiedInTime r
  | .priorDecision =>
      decisionQualifies r.listedOn r.decision && r.limitedToClaims && !r.benefitsListed
        && r.publicPolicyOk
  | .deprivation => r.purposeShown && r.proceedsFrozen
  | .arbitrationCosts =>
      arbitralAfterListing r.listedOn r.decision && r.initiatedByListed && r.limitedToClaims
        && !r.benefitsListed && !r.awardeeRussian
  | .priorContract =>
      (match r.contractOn with | some c => decide (c < r.listedOn) | none => false)
        && !r.benefitsListed
  | .crediting => r.proceedsFrozen
  | _ => r.purposeShown

/-- The release or making available is lawful: an exemption whose conditions are met, or a
    derogation whose conditions are met and which the competent authority has authorised. -/
def permitted (r : Request) : Bool :=
  conditions r && (r.ground.isExemption || r.authorised)

/-- Derogations require authorisation (Arts. 2a(2), 4, 5, 5a, 5b, 5c, 6): the conditions
    alone never suffice. -/
theorem derogation_requires_authorisation (r : Request) (hg : r.ground.isExemption = false)
    (h : permitted r = true) : r.authorised = true := by
  simp [permitted, hg] at h; exact h.2

/-- Exemptions (Arts. 2a(1), 6c, 6f, 7) apply without any authorisation. -/
theorem exemption_without_authorisation (r : Request) (hg : r.ground.isExemption = true)
    (hc : conditions r = true) : permitted r = true := by
  simp [permitted, hg, hc]

/-- An authorisation never makes lawful what the conditions exclude. -/
theorem permitted_conditions (r : Request) (h : permitted r = true) : conditions r = true := by
  simp only [permitted, Bool.and_eq_true] at h; exact h.1

/-- Art. 5(1)(a): an arbitral award rendered after the listing cannot be relied on under
    Art. 5, even with an authorisation. -/
theorem art5_late_award_excluded (r : Request) (hg : r.ground = .priorDecision) {d : Date}
    (hd : r.decision = some ⟨.arbitral, d⟩) (hlate : r.listedOn ≤ d) : permitted r = false := by
  have : ¬ d < r.listedOn := by
    show ¬ d.toDays < r.listedOn.toDays
    have : r.listedOn.toDays ≤ d.toDays := hlate; omega
  simp [permitted, conditions, hg, hd, decisionQualifies, this]

/-- Art. 5(1)(a): a judicial decision rendered in the Union after the listing may be relied
    on. -/
theorem art5_union_judgment_any_time (r : Request) (hg : r.ground = .priorDecision) {d : Date}
    (hd : r.decision = some ⟨.judicialUnion, d⟩) (ha : r.authorised = true)
    (hl : r.limitedToClaims = true) (hb : r.benefitsListed = false)
    (hp : r.publicPolicyOk = true) : permitted r = true := by
  simp [permitted, conditions, hg, hd, decisionQualifies, ha, hl, hb, hp]

/-- Art. 5(1)(c): never for the benefit of a listed person. -/
theorem art5_not_for_listed (r : Request) (hg : r.ground = .priorDecision)
    (hb : r.benefitsListed = true) : permitted r = false := by
  simp [permitted, conditions, hg, hb]

/-- Art. 6(1): a contract concluded on or after the listing date never qualifies. -/
theorem art6_later_contract_excluded (r : Request) (hg : r.ground = .priorContract) {c : Date}
    (hc : r.contractOn = some c) (hlate : r.listedOn ≤ c) : permitted r = false := by
  have : ¬ c < r.listedOn := by
    show ¬ c.toDays < r.listedOn.toDays
    have : r.listedOn.toDays ≤ c.toDays := hlate; omega
  simp [permitted, conditions, hg, hc, this]

/-- Art. 4(1)(d): an authorisation for extraordinary expenses less than two weeks after the
    notification is not lawful. -/
theorem extraordinary_two_weeks (r : Request) (hg : r.ground = .extraordinaryExpenses)
    {n a : Date} (hn : r.notifiedOn = some n) (ha : r.authorisedOn = some a)
    (h : a.toDays < n.toDays + 14) : permitted r = false := by
  have : ¬ n.toDays + 14 ≤ a.toDays := by omega
  simp [permitted, conditions, hg, notifiedInTime, hn, ha, this]

/-! ## Art. 2a(3): deemed authorisation -/

/-- Art. 2a(3): the day number of the last of the 5 working days following receipt. -/
def silenceEnd (hol : List Date) (receipt : Date) : Nat :=
  addWorkingDays hol receipt.toDays 5

/-- Art. 2a(3): the humanitarian authorisation is deemed granted, unless the authority reacts
    (negative decision, request for information, notice of additional time) by the end of the
    fifth working day after receipt. -/
def deemedGranted (hol : List Date) (receipt : Date) (reaction : Option Date) : Bool :=
  match reaction with
  | none => true
  | some r => decide (silenceEnd hol receipt < r.toDays)

/-- Art. 2a(3): a reaction within the 5 working days prevents the deemed grant. -/
theorem reaction_in_time_blocks (hol : List Date) (receipt r : Date)
    (h : r.toDays ≤ silenceEnd hol receipt) : deemedGranted hol receipt (some r) = false := by
  simp [deemedGranted]; omega

/-- The period is at least 5 calendar days. -/
theorem silenceEnd_ge (hol : List Date) (receipt : Date) :
    receipt.toDays + 5 ≤ silenceEnd hol receipt :=
  le_addWorkingDays hol _ 5

/-! ## Reporting (Arts. 8 and 9(2)) -/

/-- Art. 8(1)(a): operators report to the competent authority within two weeks of acquiring
    the information (day number of the last day). -/
def operatorReportDeadline (hol : List Date) (acquired : Date) : Nat :=
  periodEnd hol acquired (.weeks 2)

/-- Art. 9(2)(a): "before 1 September 2022": the last day is 31 August 2022. -/
def initialReportLastDay : Date := ⟨2022, 8, 31⟩

/-- Art. 9(2)(a): a listed person reports its assets before 1 September 2022 or within 6 weeks
    of listing, whichever is latest. -/
def listedReportDeadline (hol : List Date) (listedOn : Date) : Nat :=
  max initialReportLastDay.toDays (periodEnd hol listedOn (.weeks 6))

/-- Art. 9(2)(a): the deadline is never before 6 weeks after listing. -/
theorem listedReportDeadline_ge (hol : List Date) (listedOn : Date) :
    listedOn.toDays + 42 ≤ listedReportDeadline hol listedOn := by
  have := lastDay_le_periodEnd hol listedOn (.weeks 6)
  simp only [Period.lastDay] at this
  simp only [listedReportDeadline]; omega

/-! ## Circumvention (Art. 9) -/

/-- Participation in an activity, for Art. 9(1). -/
structure Participation where
  /-- The object or effect of the activity is to circumvent the prohibitions. -/
  objectOrEffect : Bool
  /-- Knowing and intentional participation. -/
  intentional : Bool := false
  /-- Aware that it may have that object or effect and accepting that possibility (dolus
      eventualis, C-72/11 Afrasiabi, para. 68). -/
  acceptsPossibility : Bool := false

/-- Art. 9(1). -/
def circumvents (p : Participation) : Bool :=
  p.objectOrEffect && (p.intentional || p.acceptsPossibility)

/-- Art. 9(3): a listed person that has not reported by the Art. 9(2)(a) deadline (day `today`
    after it, or a report after it) participates in circumvention. -/
def failureToReport (hol : List Date) (listedOn : Date) (reportedOn : Option Date)
    (today : Date) : Bool :=
  match reportedOn with
  | some r => decide (listedReportDeadline hol listedOn < r.toDays)
  | none => decide (listedReportDeadline hol listedOn < today.toDays)

/-- Art. 9(1): without an object or effect of circumvention, there is no circumvention,
    whatever the state of mind. -/
theorem no_circumvention_without_effect (p : Participation) (h : p.objectOrEffect = false) :
    circumvents p = false := by simp [circumvents, h]

/-- Art. 9(1): accepting the possibility suffices (no need for intent). -/
theorem dolus_eventualis_suffices (p : Participation) (h1 : p.objectOrEffect = true)
    (h2 : p.acceptsPossibility = true) : circumvents p = true := by
  simp [circumvents, h1, h2]

/-! ## Liability (Art. 10) -/

/-- Art. 10(1): whoever freezes, or refuses to make available, in good faith is liable only if
    negligence is proved. -/
def liableForFreezing (goodFaith negligenceProved : Bool) : Bool :=
  !goodFaith || negligenceProved

/-- Art. 10(2): an action infringing the Regulation gives rise to liability only if the person
    knew or had reasonable cause to suspect the infringement. -/
def liableForAction (knew reasonableCause : Bool) : Bool := knew || reasonableCause

theorem good_faith_freeze_not_liable : liableForFreezing true false = false := rfl

theorem unaware_not_liable : liableForAction false false = false := rfl

/-! ## Scope (Art. 17) -/

/-- Art. 17: connecting factors. -/
structure Connection where
  /-- (a) within the territory of the Union, including its airspace. -/
  inUnion : Bool := false
  /-- (b) on board an aircraft or vessel under the jurisdiction of a Member State. -/
  onMemberStateCraft : Bool := false
  /-- (c) a national of a Member State, inside or outside the Union. -/
  memberStateNational : Bool := false
  /-- (d) incorporated or constituted under the law of a Member State. -/
  memberStateIncorporated : Bool := false
  /-- (e) business done in whole or in part within the Union. -/
  businessInUnion : Bool := false

/-- Art. 17: the Regulation applies if any connecting factor is present. -/
def applies (c : Connection) : Bool :=
  c.inUnion || c.onMemberStateCraft || c.memberStateNational || c.memberStateIncorporated
    || c.businessInUnion

/-- Art. 17(d): the subsidiary of a Union company incorporated in a third country is not
    itself caught by incorporation alone (only Art. 15a best efforts of the parent apply). -/
theorem third_country_subsidiary_outside :
    applies { memberStateIncorporated := false } = false := rfl

end EuLaw.Sanctions.Reg269
