import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Digital.DSA
import EuLawLean.Digital.DMA

/-!
# Regulation (EU) 2019/1150 on promoting fairness and transparency for business users of online
# intermediation services (P2B Regulation)

Source: OJ L 186, 11.7.2019, p. 57, ELI <http://data.europa.eu/eli/reg/2019/1150/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32019R1150>, text retrieved from
CELLAR on 11 December 2026.

## Legal status at 11 December 2026

* In force, never amended: CELLAR records no amending act and no corrigendum, so the version used
  is the original text `32019R1150`. Arts. 1 to 19 are all in force.
* Art. 19: entry into force on the twentieth day following publication (11 July 2019), i.e.
  31 July 2019; application from 12 July 2020.
* Art. 18(1): evaluation by 13 January 2022 and every three years after that.
* Pending proposals were not checked against their text; none is modelled.

## Relation to the DSA and the DMA

* The DMA lists online intermediation services and online search engines among the core platform
  services (Art. 2(2)(a) and (b) of Regulation (EU) 2022/1925, `DMA.CPSCategory`);
  `ServiceKind.dmaCategory` maps the two kinds of service of this Regulation to them. Being a
  gatekeeper does not lift any obligation of this Regulation: nothing below depends on it.
* The small enterprise exemptions of Arts. 11(5) and 12(7) use the size classes of Recommendation
  2003/361/EC, as `DSA.Size` does; `Figures.sizeClass` computes that class from the figures.
* A DSA "online platform" is not the same notion as an online intermediation service (Art. 2(2)
  here requires a contractual relationship with business users and direct transactions with
  consumers); no equivalence is asserted.

## Checked figures and rules

* Art. 1(2): applies to online intermediation services and online search engines provided, or
  offered, to business users and corporate website users established or resident in the Union
  who, through them, offer goods or services to consumers located in the Union, irrespective of
  the place of establishment of the provider and of the law otherwise applicable. The brief's
  summary is confirmed; the Regulation also covers search engines and corporate website users.
* Art. 1(3): online payment services, and online advertising tools and online advertising
  exchanges not aimed at facilitating direct transactions and not involving a contract with
  consumers, are excluded.
* Art. 2(2): online intermediation services meet (a) information society service, (b) facilitating
  direct transactions between business users and consumers, (c) contractual relationship with
  business users, all cumulatively.
* Art. 3(1): terms and conditions (a) plain and intelligible, (b) easily available, (c) grounds for
  suspension, termination or restriction, (d) additional distribution channels, (e) effects on
  intellectual property rights.
* Art. 3(2): changes notified on a durable medium; notice "at least 15 days" from the
  notification, longer when needed for technical or commercial adaptations (confirmed). The
  business user may terminate, with effect within 15 days of receipt of the notice unless a
  shorter contractual period applies; it may waive the notice by written statement or clear
  affirmative action; submitting new goods or services is a waiver, except where the notice is
  longer than 15 days because the change requires significant technical adjustments.
* Art. 3(3): terms not compliant with Art. 3(1), and changes implemented contrary to Art. 3(2),
  are null and void. The nullity does not extend to breaches of Arts. 5 to 10 (the brief's
  "terms not compliant are null and void" is narrower in the text).
* Art. 3(4): the notice period does not apply (a) for a legal or regulatory obligation, (b) for an
  unforeseen and imminent danger of fraud, malware, spam, data breaches or other cybersecurity
  risks. The notification itself remains due.
* Art. 4(1): restriction or suspension: statement of reasons on a durable medium prior to or at
  the time it takes effect (confirmed).
* Art. 4(2): termination of the whole service: statement of reasons at least 30 days before it
  takes effect (confirmed). Art. 4(4): the notice period does not apply (a) for a legal or
  regulatory obligation, (b) for a right of termination under an imperative reason of national
  law compatible with Union law, (c) where the provider can demonstrate repeated infringements of
  the terms; the statement is then due without undue delay.
* Art. 4(5): the statement refers to the specific facts and to the ground of Art. 3(1)(c); it is
  not required under a legal obligation not to disclose them, or for termination after repeated
  infringements.
* Arts. 5 to 10: ranking parameters, ancillary goods and services, differentiated treatment,
  specific contractual terms (no retroactive changes save legal obligation or benefit), data
  access, restrictions on offering different conditions elsewhere: content of the terms and
  conditions. Art. 7(1) (intermediation services) requires the main economic, commercial or legal
  considerations; Art. 7(2) (search engines) does not.
* Art. 11: internal complaint-handling system; Art. 11(4) public information verified at least
  annually (total number, main types, average processing time, aggregated outcome);
  Art. 11(5): the whole of Art. 11 does not apply to small enterprises (Annex to Recommendation
  2003/361/EC: fewer than 50 persons and turnover or balance sheet total not above EUR 10
  million).
* Art. 12(1): two or more mediators identified in the terms; Art. 12(2) requirements (a) to (f);
  mediators outside the Union only if business users keep their legal safeguards; Art. 12(7)
  exempts small enterprises from Art. 12(1) only, not from the rest of Art. 12.
* Art. 14(3): standing of organisations (established under national law, collective interest,
  non-profit, independent financing, with public disclosure); Art. 14(6): the Commission's list is
  updated at least every six months.
* Art. 15, as interpreted by the Court in C-663/22 (30 May 2024, operative part read): the
  Regulation does not justify a national duty, on pain of penalties, to send periodically a
  document on the provider's economic situation with a large amount of information on revenues.
  C-662/22 and C-664/22 (registration in a national register, detailed information on the
  organisation, financial contribution) and C-665/22 (periodic economic report), same date,
  operative parts read: Art. 3 of Directive 2000/31/EC precludes such measures for providers
  established in another Member State.

## Assumptions

* Art. 1(3): the qualifier "which are not provided with the aim of facilitating ... direct
  transactions and which do not involve a contractual relationship with consumers" is read as
  applying to advertising tools and exchanges only; online payment services are excluded as
  such, as recital 11 says they "do not themselves meet the applicable requirements".
* Facts that depend on a qualitative assessment (plain language, adequacy of a statement,
  "without undue delay", control under Art. 2(9), impartiality of mediators) are Boolean inputs.
* Notice periods in days are computed with Regulation 1182/71 (`Reg1182_71.periodEnd`): the day
  of notification does not count and a period ending on a weekend or holiday is extended. A
  change may be implemented on the day after the period ends. The notice is taken to be received
  on the day it is sent.
* The 30 days of Art. 4(2) are counted backwards from the day the termination takes effect, in
  calendar days (`informed.toDays + 30 ≤ effective.toDays`), without the weekend extension of
  Art. 3(4) of Regulation 1182/71, which is written for periods running forwards.
* Art. 4(5), second subparagraph (legal obligation not to give the facts or grounds) relieves the
  provider of the content of the statement, not of the advance notice of a termination: Art. 4(4)
  lists exhaustively the cases where "the notice period in paragraph 2 shall not apply". A
  literal reading would let a legal bar on reasons dispense with any notice; this is a doubt.
* For termination after repeated infringements, Art. 4(5) second subparagraph (no statement
  required) is read as prevailing over Art. 4(4) second subparagraph (statement without undue
  delay).
* Art. 4(1) covers restrictions and suspensions "in relation to individual goods or services".
  A suspension of the whole service is in neither Art. 4(1) nor Art. 4(2); it is modelled with the
  Art. 4(1) timing (`suspension_escapes_notice` shows the resulting gap).
* "Small enterprise" in Arts. 11(5) and 12(7) includes microenterprises, which are within the
  small ceilings; the figures are those of the enterprise with its partner and linked
  enterprises (Annex, Arts. 3 to 6), as recitals of the Regulation stress the consolidation
  rules; the "and/or" of Annex Art. 2 is read as "or". Status changes only after two consecutive
  accounting periods (Annex, Art. 4(2)), modelled by `smallStatus`.
* Average processing time (Art. 11(4)) is in days, over closed complaints, rounded down.
* Amounts are in cents.
-/

namespace EuLaw.Digital.PlatformToBusiness

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Timeline (Arts. 18 and 19) -/

/-- Art. 19(1): date of publication in the Official Journal (OJ L 186, 11.7.2019). -/
def published : Date := ⟨2019, 7, 11⟩

/-- Art. 19(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 19(2): the Regulation applies from 12 July 2020. -/
def appliesFrom : Date := ⟨2020, 7, 12⟩

/-- Art. 19(2): whether the Regulation applies on day `d`. -/
def applies (d : Date) : Bool := decide (appliesFrom.toDays ≤ d.toDays)

/-- Art. 18(1): deadline of the `k`-th evaluation (`k = 0` is the first): 13 January 2022, then
    every three years. -/
def evaluationDeadline (k : Nat) : Date := (⟨2022, 1, 13⟩ : Date).addMonths (36 * k)

/-- Art. 19: entry into force on 31 July 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 7, 31⟩ := by decide

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Arts. 1(2), 2(2) and 2(5): the two kinds of service governed by the Regulation. -/
inductive ServiceKind where
  /-- Art. 2(2): online intermediation services, used by business users (Art. 2(1)). -/
  | intermediation
  /-- Art. 2(5): online search engines, used by corporate website users (Art. 2(7)). -/
  | searchEngine
  deriving DecidableEq, Repr

/-- Art. 2(2), (5): the DMA core platform service category of each kind (Art. 2(2)(a) and (b)
    of Regulation (EU) 2022/1925). -/
def ServiceKind.dmaCategory : ServiceKind → DMA.CPSCategory
  | .intermediation => .onlineIntermediation
  | .searchEngine => .searchEngine

/-- Art. 2(2), (5) and Art. 1(3): the facts about a service. -/
structure Service where
  /-- Art. 2(2)(a): an information society service (Directive (EU) 2015/1535, Art. 1(1)(b)). -/
  infoSocietyService : Bool
  /-- Art. 2(2)(b): allows business users to offer goods or services to consumers, with a view
      to facilitating the initiating of direct transactions, wherever they are concluded. -/
  facilitatesDirectTransactions : Bool
  /-- Art. 2(2)(c): provided on the basis of contractual relationships with business users. -/
  contractWithBusinessUsers : Bool
  /-- Art. 2(5): allows queries to search, in principle, all websites (or all websites in a
      language) and returns results. -/
  searchesAllWebsites : Bool := false
  /-- Art. 1(3): an online payment service. -/
  onlinePayment : Bool := false
  /-- Art. 1(3): an online advertising tool or online advertising exchange. -/
  advertising : Bool := false
  /-- Art. 1(3): involves a contractual relationship with consumers. -/
  contractWithConsumers : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2): the three cumulative requirements of an online intermediation service. -/
def Service.isIntermediation (s : Service) : Bool :=
  s.infoSocietyService && s.facilitatesDirectTransactions && s.contractWithBusinessUsers

/-- Art. 2(5): an online search engine. -/
def Service.isSearchEngine (s : Service) : Bool := s.searchesAllWebsites

/-- Art. 1(3): the exclusion of online payment services, and of advertising tools and exchanges
    that neither aim at direct transactions nor involve a contract with consumers. -/
def Service.excluded (s : Service) : Bool :=
  s.onlinePayment || (s.advertising && !s.facilitatesDirectTransactions && !s.contractWithConsumers)

/-- Art. 1(3) and 2(2)(b): an online intermediation service other than an online payment service
    is never caught by the Art. 1(3) exclusion, since it facilitates direct transactions by
    definition. -/
theorem intermediation_not_excluded (s : Service) (h : s.isIntermediation = true)
    (hp : s.onlinePayment = false) : s.excluded = false := by
  cases s with
  | mk a b c d p e f =>
    simp only [Service.isIntermediation, Service.excluded] at h hp ⊢
    cases b <;> simp_all

/-- Art. 1(2): the facts of one relationship between a provider and a user. -/
structure Situation where
  /-- The service provided or offered. -/
  service : Service
  /-- The user has its place of establishment or residence in the Union. -/
  userInUnion : Bool
  /-- Through the service, the user offers goods or services to consumers located in the Union. -/
  offersToUnionConsumers : Bool
  /-- Art. 2(1), (7): the user acts for purposes of its trade, business, craft or profession. -/
  userActsProfessionally : Bool := true
  /-- The provider is established in the Union (irrelevant under Art. 1(2)). -/
  providerInUnion : Bool := true
  /-- The contract is governed by the law of a third country (irrelevant under Art. 1(2)). -/
  thirdCountryLaw : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 2(2) and 2(5): whether the service is of kind `k`. -/
def Situation.qualifies (s : Situation) : ServiceKind → Bool
  | .intermediation => s.service.isIntermediation
  | .searchEngine => s.service.isSearchEngine

/-- Art. 1(2), (3): the Regulation applies to the relationship, for services of kind `k`. -/
def Situation.inScope (s : Situation) (k : ServiceKind) : Bool :=
  s.qualifies k && !s.service.excluded && s.userInUnion && s.offersToUnionConsumers &&
    s.userActsProfessionally

/-- Art. 1(2): scope does not depend on where the provider is established nor on the law
    otherwise applicable. -/
theorem inScope_provider_irrelevant (s : Situation) (k : ServiceKind) (p l : Bool) :
    ({ s with providerInUnion := p, thirdCountryLaw := l } : Situation).inScope k = s.inScope k :=
  rfl

/-- Art. 1(2): a user outside the Union is outside the scope. -/
theorem user_outside_union (s : Situation) (k : ServiceKind) (h : s.userInUnion = false) :
    s.inScope k = false := by
  simp [Situation.inScope, h]

/-- Art. 1(2): no protection where the user offers only to consumers outside the Union. -/
theorem consumers_outside_union (s : Situation) (k : ServiceKind)
    (h : s.offersToUnionConsumers = false) : s.inScope k = false := by
  simp [Situation.inScope, h]

/-! ## Small enterprises (Arts. 11(5), 12(7); Annex to Recommendation 2003/361/EC) -/

/-- Helper for Arts. 11(5) and 12(7): euros to cents. -/
def eur (n : Nat) : Nat := n * 100

/-- Arts. 11(5), 12(7): headcount (annual work units) and annual turnover and balance sheet total
    in cents, including partner and linked enterprises (Annex, Arts. 3 to 6). -/
structure Figures where
  /-- Headcount in annual work units. -/
  staff : Nat
  /-- Annual turnover, in cents. -/
  turnover : Nat
  /-- Annual balance sheet total, in cents. -/
  balanceSheet : Nat
  deriving DecidableEq, Repr

/-- Arts. 11(5), 12(7), with Annex Art. 2(3): within the microenterprise ceilings (fewer than 10
    persons, turnover or balance sheet not above EUR 2 million). -/
def Figures.microCeilings (f : Figures) : Bool :=
  f.staff < 10 && (f.turnover ≤ eur 2000000 || f.balanceSheet ≤ eur 2000000)

/-- Arts. 11(5), 12(7), with Annex Art. 2(2): within the small enterprise ceilings (fewer than 50
    persons, turnover or balance sheet not above EUR 10 million). -/
def Figures.smallCeilings (f : Figures) : Bool :=
  f.staff < 50 && (f.turnover ≤ eur 10000000 || f.balanceSheet ≤ eur 10000000)

/-- Arts. 11(5), 12(7), with Annex Art. 2(1): within the medium-sized ceilings (fewer than 250
    persons, turnover not above EUR 50 million or balance sheet not above EUR 43 million). -/
def Figures.mediumCeilings (f : Figures) : Bool :=
  f.staff < 250 && (f.turnover ≤ eur 50000000 || f.balanceSheet ≤ eur 43000000)

/-- Arts. 11(5), 12(7): size class under the Annex to Recommendation 2003/361/EC, as the
    `DSA.Size` classes. -/
def Figures.sizeClass (f : Figures) : DSA.Size :=
  if f.microCeilings then .micro
  else if f.smallCeilings then .small
  else if f.mediumCeilings then .medium
  else .large

/-- Helper for Arts. 11(5), 12(7): a microenterprise is within the small ceilings. -/
theorem micro_within_small (f : Figures) (h : f.microCeilings = true) :
    f.smallCeilings = true := by
  unfold Figures.microCeilings Figures.smallCeilings eur at *
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at *
  omega

/-- Arts. 11(5), 12(7): the exemption covers exactly the enterprises within the small ceilings
    (micro included). -/
theorem small_iff (f : Figures) : f.sizeClass.microOrSmall = f.smallCeilings := by
  unfold Figures.sizeClass
  by_cases h1 : f.microCeilings = true
  · simp [h1, micro_within_small f h1, DSA.Size.microOrSmall, DSA.Size.rank]
  · by_cases h2 : f.smallCeilings = true
    · simp [h1, h2, DSA.Size.microOrSmall, DSA.Size.rank]
    · by_cases h3 : f.mediumCeilings = true <;>
        simp [h1, h2, h3, DSA.Size.microOrSmall, DSA.Size.rank]

/-- Arts. 11(5), 12(7): an enterprise with smaller figures than a small enterprise is small. -/
theorem small_mono {f g : Figures} (hs : g.staff ≤ f.staff) (ht : g.turnover ≤ f.turnover)
    (hb : g.balanceSheet ≤ f.balanceSheet) (h : f.smallCeilings = true) :
    g.smallCeilings = true := by
  unfold Figures.smallCeilings eur at *
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at *
  omega

/-- Arts. 11(5), 12(7), with Annex Art. 4(2): the status held before (`prior`) changes only if
    the enterprise is on the other side of the ceilings in the last two accounting periods
    (`previous`, `last`: within the small ceilings in each). -/
def smallStatus (prior previous last : Bool) : Bool := if previous == last then last else prior

/-- Arts. 11(5), 12(7), with Annex Art. 4(2): crossing the ceilings for one year only does not
    change the status. -/
theorem smallStatus_one_year (prior : Bool) : smallStatus prior prior (!prior) = prior := by
  cases prior <;> rfl

/-! ## Terms and conditions (Art. 3) -/

/-- Art. 3(1)(a) to (e): the requirements on the terms and conditions. -/
structure Terms where
  /-- Art. 3(1)(a): drafted in plain and intelligible language. -/
  plainLanguage : Bool
  /-- Art. 3(1)(b): easily available at all stages, including pre-contractual. -/
  easilyAvailable : Bool
  /-- Art. 3(1)(c): set out the grounds for suspension, termination or other restriction. -/
  restrictionGrounds : Bool
  /-- Art. 3(1)(d): information on additional distribution channels and affiliate programmes. -/
  distributionChannels : Bool
  /-- Art. 3(1)(e): general information on the effects on intellectual property rights. -/
  ipEffects : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the terms and conditions meet points (a) to (e). -/
def Terms.compliant (t : Terms) : Bool :=
  t.plainLanguage && t.easilyAvailable && t.restrictionGrounds && t.distributionChannels &&
    t.ipEffects

/-- Art. 3(3): terms (or provisions) not complying with Art. 3(1) are null and void. -/
def Terms.void (t : Terms) : Bool := !t.compliant

/-- Art. 3(4): the two cases where the notice period does not apply. -/
inductive ChangeException where
  /-- Art. 3(4)(a): a legal or regulatory obligation not allowing the notice to be respected. -/
  | legalObligation
  /-- Art. 3(4)(b): unforeseen and imminent danger of fraud, malware, spam, data breaches or
      other cybersecurity risks. -/
  | securityDanger
  deriving DecidableEq, Repr

/-- Art. 3(2): a proposed change of the terms and conditions. -/
structure Change where
  /-- Art. 3(2) first subparagraph: day of notification to the business user. -/
  notified : Date
  /-- Art. 3(2) first subparagraph: the notification is on a durable medium (Art. 2(13)). -/
  durableMedium : Bool := true
  /-- Art. 3(2) second subparagraph: the reasonable and proportionate period for this change, in
      days, including any longer period needed for technical or commercial adaptations. -/
  neededDays : Nat := 0
  /-- Art. 3(2) fifth subparagraph: the change requires significant technical adjustments. -/
  significantTechnicalAdjustments : Bool := false
  /-- Art. 3(4): an exception to the notice period. -/
  exception : Option ChangeException := none
  /-- Art. 3(2) fourth subparagraph: day of a waiver by written statement or clear affirmative
      action. -/
  explicitWaiver : Option Date := none
  /-- Art. 3(2) fifth subparagraph: day on which the business user submitted new goods or
      services. -/
  newGoodsSubmitted : Option Date := none
  /-- Day on which the change is implemented. -/
  implemented : Date
  deriving DecidableEq, Repr

/-- Art. 3(2) second subparagraph: notice period in days, at least 15. -/
def Change.noticeDays (c : Change) : Nat := max 15 c.neededDays

/-- Art. 3(2) second subparagraph: day number of the last day of the notice period
    (Reg 1182/71). -/
def Change.noticeEnd (hol : List Date) (c : Change) : Nat :=
  periodEnd hol c.notified (.days c.noticeDays)

/-- Art. 3(2) fifth subparagraph: submitting new goods or services counts as a waiver, unless the
    notice exceeds 15 days because significant technical adjustments are needed. -/
def Change.submissionWaives (c : Change) : Bool :=
  !(decide (c.noticeDays > 15) && c.significantTechnicalAdjustments)

/-- Helper for Art. 3(2): a waiver given on `w` counts on day `d` if given from receipt of the
    notice and no later than `d`. -/
def waiverIn (notified d : Date) : Option Date → Bool
  | some w => decide (notified.toDays ≤ w.toDays) && decide (w.toDays ≤ d.toDays)
  | none => false

/-- Art. 3(2) fourth and fifth subparagraphs: the notice period has been waived by day `d`. -/
def Change.waivedBy (c : Change) (d : Date) : Bool :=
  waiverIn c.notified d c.explicitWaiver ||
    (c.submissionWaives && waiverIn c.notified d c.newGoodsSubmitted)

/-- Art. 3(2), (4): the change is implemented lawfully: notified on a durable medium, and
    implemented after the notice period, unless waived or excepted. -/
def Change.lawful (hol : List Date) (c : Change) : Bool :=
  c.durableMedium &&
    (c.exception.isSome || c.waivedBy c.implemented ||
      decide (c.noticeEnd hol < c.implemented.toDays))

/-- Art. 3(3): a change implemented contrary to Art. 3(2) is null and void. -/
def Change.void (hol : List Date) (c : Change) : Bool := !c.lawful hol

/-- Art. 3(2) third subparagraph: last day on which the business user's termination takes
    effect, 15 days from receipt of the notice or the shorter contractual period. -/
def Change.userTerminationLatest (hol : List Date) (c : Change) (contractDays : Nat) : Nat :=
  periodEnd hol c.notified (.days (min 15 contractDays))

/-- Helper for Art. 3(2): a longer period in days never ends earlier (Reg 1182/71). -/
theorem periodEnd_days_le (hol : List Date) (e : Date) {a b : Nat} (h : a ≤ b) :
    periodEnd hol e (.days a) ≤ periodEnd hol e (.days b) := by
  have hm := nextWorkingDay_mono hol (show e.toDays + a ≤ e.toDays + b by omega)
  unfold periodEnd
  simp only [Period.lastDay, Period.twoDaysOrMore]
  by_cases ha : 2 ≤ a
  · have hb : 2 ≤ b := by omega
    simp only [ha, hb, decide_true, ite_true]
    exact Nat.max_le.mpr ⟨Nat.le_trans hm (Nat.le_max_left _ _), Nat.le_max_right _ _⟩
  · by_cases hb : 2 ≤ b
    · simp only [ha, hb, decide_true, decide_false, ite_true]
      exact Nat.le_trans hm (Nat.le_max_left _ _)
    · simp only [ha, hb, decide_false]
      exact hm

/-- Art. 3(2) second subparagraph: without exception or waiver, a lawful change is implemented
    more than 15 days after notification. -/
theorem change_after_15_days (hol : List Date) (c : Change) (hl : c.lawful hol = true)
    (he : c.exception = none) (hw : c.waivedBy c.implemented = false) :
    c.notified.toDays + 15 < c.implemented.toDays := by
  have h1 := days_le_periodEnd hol c.notified c.noticeDays
  have h2 : 15 ≤ c.noticeDays := Nat.le_max_left _ _
  unfold Change.lawful at hl
  rw [he, hw] at hl
  have h3 : c.noticeEnd hol < c.implemented.toDays := by
    cases hd : c.durableMedium <;> simp_all
  unfold Change.noticeEnd at h3
  omega

/-- Art. 3(2) second subparagraph: a longer needed period never shortens the notice. -/
theorem noticeEnd_mono (hol : List Date) (c : Change) (n : Nat) (h : c.neededDays ≤ n) :
    c.noticeEnd hol ≤ ({ c with neededDays := n } : Change).noticeEnd hol := by
  unfold Change.noticeEnd Change.noticeDays
  exact periodEnd_days_le hol c.notified (Nat.max_le.mpr ⟨Nat.le_max_left _ _, Nat.le_trans h (Nat.le_max_right _ _)⟩)

/-- Art. 3(2) third subparagraph: the business user's termination takes effect no later than the
    end of the notice period, so it can leave before the change applies. -/
theorem userTermination_before_change (hol : List Date) (c : Change) (k : Nat) :
    c.userTerminationLatest hol k ≤ c.noticeEnd hol := by
  unfold Change.userTerminationLatest Change.noticeEnd Change.noticeDays
  exact periodEnd_days_le hol c.notified (Nat.le_trans (Nat.min_le_left _ _) (Nat.le_max_left _ _))

/-- Art. 3(2) fifth subparagraph: where significant technical adjustments justify more than 15
    days, submitting new goods is not a waiver. -/
theorem submission_not_waiver (c : Change) (h1 : 15 < c.neededDays)
    (h2 : c.significantTechnicalAdjustments = true) : c.submissionWaives = false := by
  have : c.noticeDays > 15 := Nat.lt_of_lt_of_le h1 (Nat.le_max_right _ _)
  simp [Change.submissionWaives, this, h2]

/-- Art. 3(2) first subparagraph and 3(4): an exception lifts the notice period, not the
    notification on a durable medium. -/
theorem exception_needs_durable_medium (hol : List Date) (c : Change)
    (h : c.durableMedium = false) : c.lawful hol = false := by
  simp [Change.lawful, h]

/-! ## Restriction, suspension and termination (Art. 4) -/

/-- Art. 4(1), (2): the measures. -/
inductive Measure where
  /-- Art. 4(1): restriction, e.g. demotion or delisting of individual goods or services. -/
  | restriction
  /-- Art. 4(1): suspension. -/
  | suspension
  /-- Art. 4(2): termination of the whole of the online intermediation services. -/
  | termination
  deriving DecidableEq, Repr

/-- Art. 4(4)(a) to (c): the exceptions to the 30-day notice period. -/
inductive TerminationException where
  /-- Art. 4(4)(a): a legal or regulatory obligation requiring termination without notice. -/
  | legalObligation
  /-- Art. 4(4)(b): a right of termination under an imperative reason of national law in
      compliance with Union law. -/
  | imperativeReason
  /-- Art. 4(4)(c): demonstrable repeated infringement of the terms and conditions. -/
  | repeatedInfringement
  deriving DecidableEq, Repr

/-- Art. 4: a decision of the provider about a given business user. -/
structure Decision where
  /-- The measure taken. -/
  measure : Measure
  /-- Day on which the measure takes effect. -/
  effective : Date
  /-- Day on which the business user is informed on a durable medium (statement of reasons). -/
  informed : Option Date
  /-- Art. 4(5) first subparagraph: the statement refers to the specific facts and to the
      applicable ground of Art. 3(1)(c). -/
  statementAdequate : Bool := true
  /-- Art. 4(5) second subparagraph: a legal or regulatory obligation not to give the facts or
      grounds. -/
  legalBar : Bool := false
  /-- Art. 4(4): the exception relied on, if any. -/
  exception : Option TerminationException := none
  /-- Art. 4(4) second subparagraph: the statement was given without undue delay. -/
  withoutUndueDelay : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(5): the content of the statement is adequate, or excused by a legal bar. -/
def Decision.contentOk (d : Decision) : Bool := d.statementAdequate || d.legalBar

/-- Art. 4(1): restriction or suspension: statement prior to or at the time it takes effect. -/
def Decision.restrictionLawful (d : Decision) : Bool :=
  match d.informed with
  | some r => d.contentOk && decide (r.toDays ≤ d.effective.toDays)
  | none => false

/-- Art. 4(2), (4), (5): termination: statement at least 30 days before; under Art. 4(4)(a) or
    (b), statement without undue delay; under Art. 4(4)(c), no statement (Art. 4(5)). -/
def Decision.terminationLawful (d : Decision) : Bool :=
  match d.exception with
  | none =>
    match d.informed with
    | some r => d.contentOk && decide (r.toDays + 30 ≤ d.effective.toDays)
    | none => false
  | some .repeatedInfringement => true
  | some _ => d.informed.isSome && d.contentOk && d.withoutUndueDelay

/-- Art. 4(1), (2), (4), (5): the decision complies with Art. 4. -/
def Decision.lawful (d : Decision) : Bool :=
  match d.measure with
  | .termination => d.terminationLawful
  | _ => d.restrictionLawful

/-- Art. 4(2), (4): a termination with less than 30 days' notice (or none) is lawful only under
    one of the exceptions of Art. 4(4)(a) to (c). -/
theorem short_termination_requires_exception (d : Decision) (hm : d.measure = .termination)
    (hl : d.lawful = true)
    (hs : ∀ r, d.informed = some r → d.effective.toDays < r.toDays + 30) :
    d.exception = some .legalObligation ∨ d.exception = some .imperativeReason ∨
      d.exception = some .repeatedInfringement := by
  simp only [Decision.lawful, hm] at hl
  unfold Decision.terminationLawful at hl
  cases he : d.exception with
  | none =>
    rw [he] at hl
    cases hi : d.informed with
    | none => rw [hi] at hl; simp at hl
    | some r =>
      rw [hi] at hl
      have := hs r hi
      simp at hl
      omega
  | some e => cases e <;> simp

/-- Art. 4(4): each exception allows a termination with immediate effect (non-vacuity of the
    previous theorem). -/
theorem exception_allows_immediate (e : TerminationException) (eff : Date) :
    ({ measure := .termination, effective := eff, informed := some eff, exception := some e } :
      Decision).lawful = true := by
  cases e <;> rfl

/-- Art. 4(2): a statement 30 days or more ahead makes a termination lawful without exception. -/
theorem thirty_days_suffice (r eff : Date) (h : r.toDays + 30 ≤ eff.toDays) :
    ({ measure := .termination, effective := eff, informed := some r } : Decision).lawful =
      true := by
  simpa [Decision.lawful, Decision.terminationLawful, Decision.contentOk] using h

/-- Art. 4(2): 29 days' notice is not enough without an exception. -/
theorem twenty_nine_days_unlawful (r eff : Date) (h : eff.toDays = r.toDays + 29) :
    ({ measure := .termination, effective := eff, informed := some r } : Decision).lawful =
      false := by
  simp [Decision.lawful, Decision.terminationLawful, Decision.contentOk]
  omega

/-- Art. 4(5) second subparagraph read with Art. 4(4) (Assumption): a legal bar on reasons does
    not dispense with the 30-day notice of a termination. -/
theorem legalBar_keeps_notice (r eff : Date) (h : eff.toDays < r.toDays + 30) :
    ({ measure := .termination, effective := eff, informed := some r, legalBar := true } :
      Decision).lawful = false := by
  simp [Decision.lawful, Decision.terminationLawful, Decision.contentOk]
  omega

/-- Art. 4(1), (2) (counterexample): a suspension may take effect the day it is notified, so a
    suspension of the whole service escapes the 30-day notice of Art. 4(2). -/
theorem suspension_escapes_notice (eff : Date) :
    ({ measure := .suspension, effective := eff, informed := some eff } : Decision).lawful =
      true := by
  simp [Decision.lawful, Decision.restrictionLawful, Decision.contentOk]

/-- Art. 4(1): a restriction notified after it takes effect is unlawful. -/
theorem late_restriction_unlawful (r eff : Date) (h : eff.toDays < r.toDays) :
    ({ measure := .restriction, effective := eff, informed := some r } : Decision).lawful =
      false := by
  simp [Decision.lawful, Decision.restrictionLawful, Decision.contentOk]
  omega

/-! ## Ranking and differentiated treatment (Arts. 5 and 7) -/

/-- Art. 5: the ranking description given by the provider. -/
structure Ranking where
  /-- Art. 5(1), (2): the main parameters determining ranking are set out. -/
  mainParameters : Bool
  /-- Art. 5(1): reasons for, or Art. 5(2): the relative importance of, the main parameters. -/
  relativeImportance : Bool
  /-- Art. 5(3): ranking can be influenced against remuneration. -/
  paidInfluence : Bool := false
  /-- Art. 5(3): those possibilities and their effects are described. -/
  paidInfluenceDescribed : Bool := false
  /-- Art. 5(2): the description is easily and publicly available on the search engine, in
      plain language, and kept up to date. -/
  publicDescription : Bool := false
  /-- Art. 5(4): a website was delisted or the order altered after a third-party notification. -/
  delistedOnNotification : Bool := false
  /-- Art. 5(4): the corporate website user can inspect that notification. -/
  notificationInspectable : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(1) to (4): the ranking duties for a service of kind `k`. Art. 5(6): no disclosure of
    algorithms is required, so none is an input. -/
def Ranking.compliant (r : Ranking) : ServiceKind → Bool
  | .intermediation =>
    r.mainParameters && r.relativeImportance && (!r.paidInfluence || r.paidInfluenceDescribed)
  | .searchEngine =>
    r.mainParameters && r.relativeImportance && r.publicDescription &&
      (!r.paidInfluence || r.paidInfluenceDescribed) &&
      (!r.delistedOnNotification || r.notificationInspectable)

/-- Art. 5(3): paid ranking without a description is never compliant. -/
theorem paid_ranking_must_be_described (r : Ranking) (k : ServiceKind)
    (h1 : r.paidInfluence = true) (h2 : r.paidInfluenceDescribed = false) :
    r.compliant k = false := by
  cases k <;> simp [Ranking.compliant, h1, h2]

/-- Art. 7: the description of differentiated treatment. -/
structure Differentiation where
  /-- Art. 7(1), (2): the provider gives or might give differentiated treatment to itself or to
      users it controls (Art. 2(9)) compared with other users. -/
  gives : Bool
  /-- Art. 7(1), (2): the treatment is described. -/
  described : Bool := false
  /-- Art. 7(1): the main economic, commercial or legal considerations are given. -/
  considerations : Bool := false
  /-- Art. 7(3)(a) to (d): the description covers data access, ranking, remuneration and access
      to connected services, where applicable. -/
  coversArt7_3 : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1) to (3): compliance for a service of kind `k`. -/
def Differentiation.compliant (t : Differentiation) : ServiceKind → Bool
  | .intermediation => !t.gives || (t.described && t.considerations && t.coversArt7_3)
  | .searchEngine => !t.gives || (t.described && t.coversArt7_3)

/-- Art. 7(1), (2) (counterexample): a search engine need not give the considerations for its
    differentiated treatment; an intermediation service must. -/
theorem considerations_only_for_intermediation :
    ({ gives := true, described := true, coversArt7_3 := true } : Differentiation).compliant
        .searchEngine = true ∧
    ({ gives := true, described := true, coversArt7_3 := true } : Differentiation).compliant
        .intermediation = false := by
  decide

/-! ## Content of the terms and conditions (Arts. 3(1), 5(1), 6 to 12) -/

/-- Arts. 3(1)(c) to (e), 5(1), 6, 7(1), 8(b), (c), 9(1), 10(1), 11(3) and 12(1): items that the
    terms and conditions of an online intermediation service must contain. -/
inductive Item where
  /-- Art. 3(1)(c). -/
  | restrictionGrounds
  /-- Art. 3(1)(d). -/
  | distributionChannels
  /-- Art. 3(1)(e). -/
  | ipEffects
  /-- Art. 5(1). -/
  | rankingParameters
  /-- Art. 6. -/
  | ancillaryGoods
  /-- Art. 7(1). -/
  | differentiatedTreatment
  /-- Art. 8(b). -/
  | terminationConditions
  /-- Art. 8(c). -/
  | postContractAccess
  /-- Art. 9(1). -/
  | dataAccess
  /-- Art. 10(1). -/
  | otherChannelRestrictions
  /-- Art. 11(3). -/
  | complaintSystem
  /-- Art. 12(1). -/
  | mediators
  deriving DecidableEq, Repr

/-- Arts. 6, 7(1), 10(1), 11(5), 12(7): the facts deciding which items are required. -/
structure Profile where
  /-- Arts. 11(5), 12(7): the provider is a small enterprise. -/
  small : Bool
  /-- Art. 6: ancillary goods or services are offered to consumers through the service. -/
  ancillaryOffered : Bool := false
  /-- Art. 7(1): the provider gives or might give differentiated treatment. -/
  differentiates : Bool := false
  /-- Art. 10(1): the provider restricts offering different conditions through other means. -/
  restrictsOtherChannels : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 3(1), 5(1), 6 to 12: the items required in the terms and conditions. -/
def requiredItems (p : Profile) : List Item :=
  [.restrictionGrounds, .distributionChannels, .ipEffects, .rankingParameters,
    .terminationConditions, .postContractAccess, .dataAccess] ++
  (if p.ancillaryOffered then [.ancillaryGoods] else []) ++
  (if p.differentiates then [.differentiatedTreatment] else []) ++
  (if p.restrictsOtherChannels then [.otherChannelRestrictions] else []) ++
  (if p.small then [] else [.complaintSystem, .mediators])

/-- Arts. 3(1), 5(1), 6 to 12: the required items missing from terms containing `present`. -/
def missingItems (p : Profile) (present : List Item) : List Item :=
  (requiredItems p).filter (fun i => !present.contains i)

/-- Arts. 11(3), 11(5): the complaint system must be described exactly when the provider is not a
    small enterprise. -/
theorem complaint_item_iff (p : Profile) :
    Item.complaintSystem ∈ requiredItems p ↔ p.small = false := by
  cases p with
  | mk s a d r => cases s <;> cases a <;> cases d <;> cases r <;> decide

/-- Arts. 11(5), 12(7): being small never adds a required item. -/
theorem small_fewer_items (p : Profile) (i : Item) (h : i ∈ requiredItems { p with small := true }) :
    i ∈ requiredItems p := by
  cases p with
  | mk s a d r =>
    cases s <;> cases a <;> cases d <;> cases r <;> cases i <;> simp_all [requiredItems]

/-- Art. 8(a): a retroactive change of the terms is allowed only to respect a legal or regulatory
    obligation or when it is beneficial for the business users. -/
def retroactiveChangeAllowed (legalObligation beneficial : Bool) : Bool :=
  legalObligation || beneficial

/-- Art. 3(3) (counterexample): terms that meet Art. 3(1) are not void under Art. 3(3), even if
    they omit the Art. 5(1) ranking parameters, which the nullity does not cover. -/
theorem nullity_limited_to_art3 :
    ({ plainLanguage := true, easilyAvailable := true, restrictionGrounds := true,
        distributionChannels := true, ipEffects := true } : Terms).void = false ∧
    Item.rankingParameters ∈ missingItems { small := false }
      [.restrictionGrounds, .distributionChannels, .ipEffects] := by
  decide

/-! ## Internal complaint handling (Art. 11) -/

/-- Art. 11(1)(a) to (c): what a complaint may concern. -/
inductive ComplaintMatter where
  /-- Art. 11(1)(a): non-compliance with the Regulation affecting the complainant. -/
  | nonCompliance
  /-- Art. 11(1)(b): technological issues relating directly to the service. -/
  | technological
  /-- Art. 11(1)(c): measures or behaviour of the provider relating directly to the service. -/
  | measures
  deriving DecidableEq, Repr

/-- Art. 11(1), (2): the qualities of the complaint-handling system. -/
structure ComplaintSystem where
  /-- Art. 11(1): easily accessible. -/
  accessible : Bool
  /-- Art. 11(1): free of charge. -/
  freeOfCharge : Bool
  /-- Art. 11(1), 11(2)(b): handling within a reasonable time frame, swiftly and effectively. -/
  timely : Bool
  /-- Art. 11(1): transparency, equal treatment, proportionality. -/
  transparentAndEqual : Bool
  /-- Art. 11(2)(a): complaints duly considered. -/
  dulyConsidered : Bool
  /-- Art. 11(2)(c): individualised outcome in plain language. -/
  individualisedOutcome : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1), (2), (5): the system complies, or the provider is a small enterprise. -/
def ComplaintSystem.compliant (small : Bool) (s : ComplaintSystem) : Bool :=
  small || (s.accessible && s.freeOfCharge && s.timely && s.transparentAndEqual &&
    s.dulyConsidered && s.individualisedOutcome)

/-- Art. 11(5): a small enterprise owes no complaint system at all. -/
theorem small_no_complaint_duty (s : ComplaintSystem) : s.compliant true = true := rfl

/-- Art. 11(4): one complaint lodged with the provider. -/
structure Complaint where
  /-- Art. 11(1): the matter of the complaint. -/
  matter : ComplaintMatter
  /-- Day lodged. -/
  lodged : Date
  /-- Day the outcome was communicated (Art. 11(2)(c)), if any. -/
  closed : Option Date := none
  /-- Whether the complaint was upheld. -/
  upheld : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(4): processing time of a closed complaint, in days. -/
def Complaint.duration (c : Complaint) : Option Nat :=
  c.closed.map (fun d => d.toDays - c.lodged.toDays)

/-- Art. 11(4): number of complaints about matter `m`. -/
def countMatter (m : ComplaintMatter) (cs : List Complaint) : Nat :=
  (cs.filter (fun c => decide (c.matter = m))).length

/-- Art. 11(4): average processing time in days over the closed complaints, rounded down. -/
def averageDays (cs : List Complaint) : Nat :=
  let ds := cs.filterMap Complaint.duration
  if ds.length = 0 then 0 else ds.foldr (· + ·) 0 / ds.length

/-- Art. 11(4) second subparagraph: the public information on the system. -/
structure PublicInfo where
  /-- Total number of complaints lodged. -/
  total : Nat
  /-- Main types: complaints under Art. 11(1)(a). -/
  nonCompliance : Nat
  /-- Main types: complaints under Art. 11(1)(b). -/
  technological : Nat
  /-- Main types: complaints under Art. 11(1)(c). -/
  measures : Nat
  /-- Average time needed to process complaints, in days. -/
  averageDays : Nat
  /-- Aggregated outcome: complaints upheld. -/
  upheld : Nat
  deriving DecidableEq, Repr

/-- Art. 11(4) second subparagraph: the public information computed from the complaints. -/
def publicInfo (cs : List Complaint) : PublicInfo where
  total := cs.length
  nonCompliance := countMatter .nonCompliance cs
  technological := countMatter .technological cs
  measures := countMatter .measures cs
  averageDays := averageDays cs
  upheld := (cs.filter (·.upheld)).length

/-- Art. 11(4): the three types of Art. 11(1) add up to the total number of complaints. -/
theorem types_add_up (cs : List Complaint) :
    countMatter .nonCompliance cs + countMatter .technological cs + countMatter .measures cs =
      cs.length := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [countMatter, List.filter_cons, List.length_cons] at *
    cases h : c.matter <;> simp <;> omega

/-- Art. 11(4) first subparagraph: the information is verified at least annually. -/
def nextVerification (last : Date) : Date := last.addMonths 12

/-! ## Mediation (Art. 12) -/

/-- Art. 12(1), (2): a mediator identified in the terms and conditions. -/
structure Mediator where
  /-- Art. 12(2)(a). -/
  impartialIndependent : Bool
  /-- Art. 12(2)(b). -/
  affordable : Bool
  /-- Art. 12(2)(c): in the language of the terms and conditions. -/
  languageOfTerms : Bool
  /-- Art. 12(2)(d): easily accessible physically or remotely. -/
  accessible : Bool
  /-- Art. 12(2)(e): without undue delay. -/
  withoutUndueDelay : Bool
  /-- Art. 12(2)(f): understanding of business-to-business relations. -/
  b2bUnderstanding : Bool
  /-- Art. 12(1) second subparagraph: provides mediation from outside the Union. -/
  outsideUnion : Bool := false
  /-- Art. 12(1) second subparagraph: business users keep their legal safeguards. -/
  safeguardsKept : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(1), (2): the mediator may be identified. -/
def Mediator.qualifies (m : Mediator) : Bool :=
  m.impartialIndependent && m.affordable && m.languageOfTerms && m.accessible &&
    m.withoutUndueDelay && m.b2bUnderstanding && (!m.outsideUnion || m.safeguardsKept)

/-- Art. 12(1), (7): two or more qualifying mediators, unless the provider is small. -/
def mediationCompliant (small : Bool) (ms : List Mediator) : Bool :=
  small || decide (2 ≤ (ms.filter Mediator.qualifies).length)

/-- Art. 12(1): a single mediator is never enough for a provider that is not small. -/
theorem one_mediator_insufficient (m : Mediator) : mediationCompliant false [m] = false := by
  unfold mediationCompliant
  rw [List.filter_cons]
  split <;> simp

/-- Art. 12(1): identifying an additional mediator never breaks compliance. -/
theorem mediation_mono (small : Bool) (m : Mediator) (ms : List Mediator)
    (h : mediationCompliant small ms = true) : mediationCompliant small (m :: ms) = true := by
  have hle : (ms.filter Mediator.qualifies).length ≤
      ((m :: ms).filter Mediator.qualifies).length := by
    rw [List.filter_cons]
    split
    · simp
    · exact Nat.le_refl _
  unfold mediationCompliant at *
  simp only [Bool.or_eq_true, decide_eq_true_eq] at *
  rcases h with h | h
  · exact Or.inl h
  · exact Or.inr (Nat.le_trans h hle)

/-! ## Representative actions and enforcement (Arts. 14 and 15) -/

/-- Art. 14(3): an organisation or association representing business users. -/
structure Association where
  /-- Art. 14(3)(a). -/
  properlyEstablished : Bool
  /-- Art. 14(3)(b). -/
  collectiveInterest : Bool
  /-- Art. 14(3)(c). -/
  nonProfit : Bool
  /-- Art. 14(3)(d). -/
  independentFinancing : Bool
  /-- Art. 14(3) second subparagraph: membership and financing publicly disclosed. -/
  disclosure : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1), (3): standing to bring an action to stop non-compliance. -/
def Association.hasStanding (a : Association) : Bool :=
  a.properlyEstablished && a.collectiveInterest && a.nonProfit && a.independentFinancing &&
    a.disclosure

/-- Art. 14(6): the updated list of designated entities is due six months after the last one. -/
def nextListUpdate (last : Date) : Date := last.addMonths 6

/-- Art. 15: national measures adopted with the stated aim of enforcing the Regulation, as
    examined by the Court on 30 May 2024. -/
inductive NationalMeasure where
  /-- C-663/22, C-665/22: periodic report on the economic situation, including revenues. -/
  | periodicEconomicReport
  /-- C-662/22, C-664/22: entry in a national register. -/
  | registration
  /-- C-662/22, C-664/22: detailed information on the provider's organisation. -/
  | organisationInformation
  /-- C-662/22, C-664/22: financial contribution to the national authority. -/
  | financialContribution
  deriving DecidableEq, Repr

/-- Art. 15(1) as interpreted in C-663/22: whether the Regulation justifies the measure; `none`
    where the judgments read do not decide it. -/
def justifiedByRegulation : NationalMeasure → Option Bool
  | .periodicEconomicReport => some false
  | _ => none

/-- Art. 15 read with Art. 3 of Directive 2000/31/EC (C-662/22, C-664/22, C-665/22): the measure
    is precluded for a provider established in another Member State; `none` for a domestic
    provider, which those judgments do not decide. -/
def precludedByECommerce : NationalMeasure → Bool → Option Bool
  | _, true => some true
  | _, false => none

end EuLaw.Digital.PlatformToBusiness
