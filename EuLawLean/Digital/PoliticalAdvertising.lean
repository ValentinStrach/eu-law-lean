import EuLawLean.Time.Reg1182_71
import EuLawLean.GDPR.Breach
import EuLawLean.GDPR.Fines
import EuLawLean.Institutions.AccessToDocuments

/-!
# Regulation (EU) 2024/900 on the transparency and targeting of political advertising (TTPA)

Source: OJ L, 2024/900, 20.3.2024, ELI <http://data.europa.eu/eli/reg/2024/900/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32024R0900>, text retrieved from
CELLAR on 10 December 2026.

## Legal status at 10 December 2026

* In force (CELLAR `resource_legal_in-force` true), never amended: the only consolidated version
  known to CELLAR is 02024R0900-20240320 (the original text). No amending proposal is pending;
  the Digital Omnibus COM(2025) 837 does not touch it.
* Art. 30: entry into force on the twentieth day following publication (20 March 2024), i.e.
  9 April 2024 (the date also named in Art. 28(2)); application from 10 October 2025, except
  Art. 3 (definitions) and Art. 5(1) (non-discrimination), which apply from entry into force.
* Implementing acts: Commission Implementing Regulation (EU) 2025/1410 of 9 July 2025 (format,
  template and technical specifications of labels and transparency notices, Arts. 11(4) and
  12(7), deadline 10 July 2025, met); Commission Implementing Regulation (EU) 2026/818 of
  9 April 2026 (common data structure, metadata, authentication and API of the European
  repository, Art. 13(6), deadline 10 April 2026, met). Commission guidelines C/2025/5514 of
  10 October 2025 on Arts. 3, 8, 11 and 12. On 12 October 2026 the Commission launched a pilot
  version of the European repository for voluntary use and announced that the repository
  obligations apply only from its official deployment (Commission news item of 12 October
  2026); this is modelled by the input `repositoryOperational`.
* No delegated act under Art. 12(6) or 19(5) has been adopted.

## Platforms' withdrawal from political advertising

Google (announcement of 14 November 2024) and Meta (announcement of 25 July 2025, effective
6 October 2025) stopped accepting political, electoral and social issue advertising in the
Union because of the Regulation. This does not change the law: the Regulation imposes no duty
to sell political advertising; Art. 5(1) only prohibits restrictions based solely on the
sponsor's place of residence or establishment, so a blanket refusal does not infringe it; the
definition of Art. 3(2) does not depend on any platform's policy; and the Art. 7(1) duty to ask
for a declaration rests on every "provider of advertising services", including one that refuses
political advertising (it needs the declaration to enforce its own refusal). If a political
advertisement is nevertheless published, the publisher's duties (Arts. 11 to 15) apply. See
`blanketRefusal_not_art5_1` and `declaration_required_despite_refusal`.

## Corrections to the brief

* Art. 5(2) is not formulated as a ban on third-country sponsors: in the last three months
  before an election or referendum, services pertaining to it may only be provided to sponsors
  that declare themselves Union citizens, third-country nationals permanently residing in the
  Union with a right to vote in that election, or Union legal persons not ultimately owned or
  controlled by other third-country nationals or third-country legal persons.
* Art. 25(2): the 6 % cap applies to sponsors as well as providers of political advertising
  services, on either the annual income or budget (whichever is highest) or the annual worldwide
  turnover of the preceding financial year. Penalties are laid down by Member States; for
  Arts. 18 and 19 the GDPR supervisory authorities fine under Art. 83 GDPR up to the Art. 83(5)
  amount (Art. 25(6)).
* Art. 18(1) has three cumulative conditions: data collected from the data subject, explicit
  consent given separately for political advertising, and no profiling with special categories
  of data; Art. 18(2) adds the ban on persons known to be at least one year under the voting age.

## Arithmetic and rounding

Euros are natural numbers, `p` % of `x` is `x * p / 100` rounded down. Ages are in months.
Periods in hours use `GDPR.Breach.hourPeriodEnd` (Reg 1182/71 Art. 3(1): the hour of the event
does not count); periods in days, months or years use `Reg1182_71.periodEnd`; working days use
`AccessToDocuments.addWorkingDays`.

## Assumptions

* The facts behind each legal qualification (remuneration, whether a message is "liable and
  designed to influence", editorial responsibility, the Art. 8 factors) are inputs; Art. 8
  lists the factors but gives no weighting.
* "In the last three months preceding" an election (Art. 5(2)) and "the last month preceding"
  (Arts. 15(7), 16(4), 24, 25(5)) are read as the days from the same calendar date three months
  (one month) before polling day, inclusive, to the day before polling day, inclusive. For a
  multi-day vote, polling day is its first day.
* Art. 5(2) relies on the sponsor's declaration; truthfulness is the sponsor's responsibility
  (Art. 7(1)); the model takes the declared status.
* Undertaking size under Directive 2013/34/EU Art. 3, as amended by Delegated Directive (EU)
  2023/2775, is computed from one year's figures; the two-consecutive-years rule of Art. 3(10)
  is not modelled.
* Art. 25(2): which measure of economic capacity applies (income or budget, or turnover) is an
  input, as the text offers both.

Not modelled: Art. 4 (internal market clause), Art. 6(2) contractual arrangements, Art. 10
transmission chains, Art. 22 designation of authorities and powers, Art. 26 portal, the content
of labels under Implementing Regulation 2025/1410.
-/

namespace EuLaw.Digital.PoliticalAdvertising

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Timeline (Arts. 11(4), 12(7), 13(6), 25(3), 28, 30) -/

/-- Publication in the Official Journal: OJ L, 2024/900, 20 March 2024. -/
def publication : Date := ⟨2024, 3, 20⟩

/-- Art. 30(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 30(2): date of application. -/
def applicationDate : Date := ⟨2025, 10, 10⟩

/-- Art. 30(2): the date from which Article `art`, paragraph `para` applies (`para = 0`: the
    whole article). Art. 3 and Art. 5(1) apply from entry into force, the rest from
    10 October 2025. -/
def appliesFrom (art para : Nat) : Date :=
  if art = 3 ∨ (art = 5 ∧ para = 1) then entryIntoForce else applicationDate

/-- Whether Article `art`, paragraph `para` applies on day `d`. -/
def applies (art para : Nat) (d : Date) : Bool := decide (appliesFrom art para ≤ d)

/-- Arts. 11(4) and 12(7): deadline for the implementing acts on labels and transparency
    notices. -/
def labelsActDeadline : Date := ⟨2025, 7, 10⟩

/-- Implementing Regulation (EU) 2025/1410: adopted on 9 July 2025. -/
def labelsActAdopted : Date := ⟨2025, 7, 9⟩

/-- Art. 13(6): deadline for the implementing acts on the European repository. -/
def repositoryActDeadline : Date := ⟨2026, 4, 10⟩

/-- Implementing Regulation (EU) 2026/818: adopted on 9 April 2026. -/
def repositoryActAdopted : Date := ⟨2026, 4, 9⟩

/-- Art. 25(3): Member States notify their rules on sanctions by 10 January 2026. -/
def sanctionsNotificationDeadline : Date := ⟨2026, 1, 10⟩

/-- Art. 28(2): end of the first four-year period of the delegation of power, which runs from
    9 April 2024. -/
def delegationEnd : Date := (⟨2024, 4, 9⟩ : Date).addMonths 48

/-- Art. 28(2): the Commission's report on the delegation, nine months before the end of the
    period. -/
def delegationReportDeadline : Date := (⟨2024, 4, 9⟩ : Date).addMonths (48 - 9)

/-- Art. 28(2): latest date for the Parliament or the Council to oppose tacit extension, three
    months before the end of the period. -/
def delegationOppositionDeadline : Date := (⟨2024, 4, 9⟩ : Date).addMonths (48 - 3)

/-- Art. 28(6): a delegated act enters into force if no objection is expressed within two
    months of notification, extended by two months at the initiative of the Parliament or
    the Council. Returns the end of the scrutiny period (day number). -/
def scrutinyEnd (hol : List Date) (notification : Date) (extended : Bool) : Nat :=
  periodEnd hol notification (.months (if extended then 4 else 2))

/-- Art. 27: the evaluation report is due within two years after each election to the European
    Parliament (given its polling date). -/
def reviewDeadline (hol : List Date) (epElection : Date) : Nat :=
  periodEnd hol epElection (.years 2)

/-! ## Election windows -/

/-- The same calendar date `n` months earlier (clamped to the end of a shorter month). -/
def monthsBefore (d : Date) (n : Nat) : Date :=
  let idx := d.year * 12 + (d.month - 1) - n
  let y := idx / 12
  let m := idx % 12 + 1
  ⟨y, m, min d.day (daysInMonth y m)⟩

/-- Day `d` falls within the last `n` months preceding polling day `election` (from the same
    calendar date `n` months earlier, inclusive, to the day before polling day). -/
def inLastMonths (n : Nat) (election d : Date) : Bool :=
  decide (monthsBefore election n ≤ d) && decide (d < election)

/-- Art. 5(2): the last three months preceding the election or referendum. -/
def inLastThreeMonths (election d : Date) : Bool := inLastMonths 3 election d

/-- Arts. 15(7), 16(4), 24, 25(5): the last month preceding the election or referendum. -/
def inLastMonth (election d : Date) : Bool := inLastMonths 1 election d

/-- Polling day itself is outside the window ("preceding"). -/
theorem not_inLastMonths_election (n : Nat) (e : Date) : inLastMonths n e e = false := by
  have : ¬ (e < e) := Nat.lt_irrefl _
  simp [inLastMonths, this]

/-- After the vote, no window applies. -/
theorem not_inLastMonths_after (n : Nat) (e d : Date) (h : e ≤ d) :
    inLastMonths n e d = false := by
  have : ¬ (d < e) := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h' h)
  simp [inLastMonths, this]

/-! ## Political actors (Art. 3(4)) -/

/-- Union institutions (Art. 13 TEU) for Art. 3(4)(e). -/
inductive UnionInstitution where
  | parliament | europeanCouncil | council | commission | courtOfJustice | ecb | courtOfAuditors
  deriving DecidableEq, Repr

/-- Persons and organisations, for the definition of a political actor. -/
inductive Actor where
  /-- (a) a political party (Reg 1141/2014 Art. 2(1)) -/
  | politicalParty
  /-- (a) an entity directly or indirectly related to the sphere of activity of a party -/
  | partyRelatedEntity
  /-- (b) a political alliance -/
  | politicalAlliance
  /-- (c) a European political party -/
  | europeanPoliticalParty
  /-- (d) a candidate for or holder of an elected office at any level -/
  | candidateOrOfficeHolder
  /-- (d) a leadership position within a political party -/
  | partyLeader
  /-- (e) a member of a Union institution -/
  | institutionMember (i : UnionInstitution)
  /-- (e) a member of a government of a Member State at national, regional or local level -/
  | governmentMember
  /-- (f) a campaign organisation; the flag says whether it is established solely to influence
      the outcome of an election or referendum -/
  | campaignOrganisation (solelyForElection : Bool)
  /-- (g) a person representing or acting on behalf of an actor and promoting its political
      objectives (the flag) -/
  | representative (principal : Actor) (promotesObjectives : Bool)
  /-- anyone else (a company, an NGO, a private individual) -/
  | other
  deriving Repr

/-- Art. 3(4): political actor. Members of the Court of Justice, the ECB and the Court of
    Auditors are excluded from point (e). -/
def Actor.isPoliticalActor : Actor → Bool
  | .politicalParty | .partyRelatedEntity | .politicalAlliance | .europeanPoliticalParty
  | .candidateOrOfficeHolder | .partyLeader | .governmentMember => true
  | .institutionMember i => !(i == .courtOfJustice || i == .ecb || i == .courtOfAuditors)
  | .campaignOrganisation s => s
  | .representative p promotes => promotes && p.isPoliticalActor
  | .other => false

/-- Art. 3(4)(e): a member of the ECB is not a political actor as such. -/
theorem ecb_member_not_actor : (Actor.institutionMember .ecb).isPoliticalActor = false := rfl

/-- Art. 3(4)(g): a representative of a non-political person is never a political actor,
    however many layers of representation. -/
theorem representative_of_other (promotes : Bool) :
    (Actor.representative .other promotes).isPoliticalActor = false := by
  simp [Actor.isPoliticalActor]

/-! ## Political advertising (Arts. 1(2), 1(3), 3(2)) -/

/-- The facts about a message relevant to Art. 3(2) and Art. 1(2), (3). -/
structure Message where
  /-- normally provided for remuneration -/
  remunerated : Bool
  /-- provided through in-house activities -/
  inHouse : Bool
  /-- part of a political advertising campaign (Art. 3(7)) -/
  partOfCampaign : Bool
  /-- (a) by, for or on behalf of a political actor -/
  byPoliticalActor : Bool
  /-- (a) of a purely private or a purely commercial nature -/
  purelyPrivateOrCommercial : Bool
  /-- (b) liable and designed to influence the outcome of an election or referendum, voting
      behaviour or a legislative or regulatory process (assessed under Art. 8) -/
  liableAndDesigned : Bool
  /-- exclusion (i): official information strictly limited to the organisation of, and
      participation in, elections or referendums -/
  officialElectoralInformation : Bool
  /-- exclusion (ii): public communication giving official information by a public authority
      or a member of government -/
  publicAuthorityCommunication : Bool
  /-- exclusion (iii): presentation of candidates provided for by law, free of charge, with
      equal treatment -/
  statutoryFreeCandidatePresentation : Bool
  /-- Art. 1(2): editorial content under editorial responsibility -/
  editorial : Bool
  /-- Art. 1(2): specific payment or remuneration by third parties for that content -/
  specificThirdPartyPayment : Bool
  /-- Art. 1(3): a political opinion expressed in a personal capacity -/
  personalCapacity : Bool
  deriving Repr

/-- Art. 3(2), first part: the message falls under point (a) or (b). -/
def Message.politicalLimb (m : Message) : Bool :=
  (m.byPoliticalActor && !m.purelyPrivateOrCommercial) || m.liableAndDesigned

/-- Art. 3(2), exclusions (i) to (iii). Exclusion (ii) is lost when the communication is
    liable and designed to influence. -/
def Message.excluded (m : Message) : Bool :=
  m.officialElectoralInformation
  || (m.publicAuthorityCommunication && !m.liableAndDesigned)
  || m.statutoryFreeCandidatePresentation

/-- Arts. 1(2), 1(3), 3(2): the message is political advertising. -/
def Message.isPoliticalAdvertising (m : Message) : Bool :=
  (m.remunerated || m.inHouse || m.partOfCampaign)
  && m.politicalLimb
  && !m.excluded
  && !(m.editorial && !m.specificThirdPartyPayment)
  && !m.personalCapacity

/-- Art. 1(3): opinions in a personal capacity are never political advertising. -/
theorem personalCapacity_not_advertising (m : Message) (h : m.personalCapacity = true) :
    m.isPoliticalAdvertising = false := by
  simp [Message.isPoliticalAdvertising, h]

/-- Art. 1(2): editorial content without specific third-party payment is never political
    advertising. -/
theorem editorial_unpaid_not_advertising (m : Message) (h1 : m.editorial = true)
    (h2 : m.specificThirdPartyPayment = false) : m.isPoliticalAdvertising = false := by
  simp [Message.isPoliticalAdvertising, h1, h2]

/-- Art. 3(2)(ii): a government campaign that is liable and designed to influence a vote is
    political advertising despite being public communication (when paid or in-house and not
    otherwise excluded). -/
theorem government_campaign_covered (m : Message) (hp : m.remunerated = true)
    (hl : m.liableAndDesigned = true) (hi : m.officialElectoralInformation = false)
    (hs : m.statutoryFreeCandidatePresentation = false) (he : m.editorial = false)
    (hc : m.personalCapacity = false) : m.isPoliticalAdvertising = true := by
  simp [Message.isPoliticalAdvertising, Message.politicalLimb, Message.excluded, hp, hl, hi, hs,
    he, hc]

/-- Art. 3(2): a message that is neither remunerated, nor in-house, nor part of a campaign
    (organic content) is not political advertising, even from a political actor. -/
theorem organic_not_advertising (m : Message) (h1 : m.remunerated = false)
    (h2 : m.inHouse = false) (h3 : m.partOfCampaign = false) :
    m.isPoliticalAdvertising = false := by
  simp [Message.isPoliticalAdvertising, h1, h2, h3]

/-- Art. 3(2)(a): a purely commercial message of a political actor that is not designed to
    influence a vote is not political advertising. -/
theorem actor_commercial_not_advertising (m : Message)
    (h1 : m.purelyPrivateOrCommercial = true) (h2 : m.liableAndDesigned = false) :
    m.isPoliticalAdvertising = false := by
  simp [Message.isPoliticalAdvertising, Message.politicalLimb, h1, h2]

/-- Art. 3(2)(b): limb (b) needs no political actor: an issue ad paid by a company or an NGO
    and designed to influence a legislative process is covered. -/
theorem issue_ad_covered (m : Message) (hp : m.remunerated = true)
    (hl : m.liableAndDesigned = true) (ha : m.byPoliticalActor = false)
    (hi : m.officialElectoralInformation = false)
    (hs : m.statutoryFreeCandidatePresentation = false) (he : m.editorial = false)
    (hc : m.personalCapacity = false) : m.isPoliticalAdvertising = true := by
  simp [Message.isPoliticalAdvertising, Message.politicalLimb, Message.excluded, hp, hl, ha, hi,
    hs, he, hc]

/-- Art. 8(1): the features taken into account to identify a message under Art. 3(2)(b). -/
inductive IdentificationFactor where
  | content | sponsor | language | context | means | targetAudience | objective
  deriving DecidableEq, Repr

/-- Art. 8(1): all seven factors. -/
def identificationFactors : List IdentificationFactor :=
  [.content, .sponsor, .language, .context, .means, .targetAudience, .objective]

/-! ## Art. 5: provision of services in the Union -/

/-- Art. 5(1): a restriction imposed by a provider of political advertising services. -/
inductive Restriction where
  /-- a restriction based solely on the sponsor's place of residence or establishment -/
  | solelyResidenceOrEstablishment
  /-- refusing a European political party or a political group of the European Parliament on
      the basis of its place of establishment -/
  | europeanPartyEstablishment
  /-- refusing all political advertising whoever the sponsor (e.g. Google and Meta since
      October 2025) -/
  | blanketRefusal
  /-- a restriction on other non-discriminatory grounds (content policy, price) -/
  | otherGround
  deriving DecidableEq, Repr

/-- Art. 5(1): the restriction infringes the non-discrimination rule. -/
def Restriction.infringesArt5_1 : Restriction → Bool
  | .solelyResidenceOrEstablishment | .europeanPartyEstablishment => true
  | .blanketRefusal | .otherGround => false

/-- Art. 5(1) does not oblige anyone to sell political advertising: a platform's blanket
    refusal of political ads is lawful under the Regulation. -/
theorem blanketRefusal_not_art5_1 : Restriction.blanketRefusal.infringesArt5_1 = false := rfl

/-- Art. 7(1): the duty to ask sponsors for a declaration rests on every provider of
    advertising services; whether it accepts political advertising is irrelevant. -/
def declarationRequired (providesAdvertisingServices _acceptsPoliticalAds : Bool) : Bool :=
  providesAdvertisingServices

/-- A platform that has withdrawn from political advertising still has to ask for the Art. 7(1)
    declaration. -/
theorem declaration_required_despite_refusal :
    declarationRequired true false = true := rfl

/-- Ultimate ownership or control of a Union legal person (Art. 5(2)(c)). -/
inductive Control where
  /-- owned and controlled by Union citizens or Union legal persons -/
  | union
  /-- by a third-country national permanently residing in the Union with a right to vote in
      the election (the exception in point (c)) -/
  | residentVoter
  /-- by another third-country national -/
  | thirdCountryNational
  /-- by a legal person established in a third country -/
  | thirdCountryLegalPerson
  deriving DecidableEq, Repr

/-- A sponsor, by its declared status (Art. 7(1)). -/
inductive Sponsor where
  /-- (a) a Union citizen -/
  | unionCitizen
  /-- (b) a third-country national; flags: permanently residing in the Union, and having a
      right to vote in that election or referendum under national law -/
  | thirdCountryNational (permanentResident votes : Bool)
  /-- (c) a legal person established in the Union, with its ultimate control -/
  | unionLegalPerson (control : Control)
  /-- a legal person established in a third country -/
  | thirdCountryLegalPerson
  deriving DecidableEq, Repr

/-- Art. 5(2)(a) to (c): eligible sponsor in the last three months before the vote. -/
def Sponsor.eligible : Sponsor → Bool
  | .unionCitizen => true
  | .thirdCountryNational r v => r && v
  | .unionLegalPerson c => c == .union || c == .residentVoter
  | .thirdCountryLegalPerson => false

/-- Art. 5(2): whether political advertising services pertaining to an election held on
    `election` may be provided on day `d` to `s`. `pertains`: the service pertains to that
    election; `stricterNationalBan`: stricter national rules (left untouched, "without
    prejudice") forbid it. -/
def mayProvide (election d : Date) (pertains : Bool) (s : Sponsor)
    (stricterNationalBan : Bool) : Bool :=
  !stricterNationalBan && (!(pertains && inLastThreeMonths election d) || s.eligible)

/-- Art. 5(2): a third-country legal person can never be served in the window. -/
theorem thirdCountry_blocked (e d : Date) (h : inLastThreeMonths e d = true) (b : Bool) :
    mayProvide e d true .thirdCountryLegalPerson b = false := by
  simp [mayProvide, h, Sponsor.eligible]

/-- Art. 5(2): a Union citizen may always be served, absent stricter national rules. -/
theorem unionCitizen_served (e d : Date) (p : Bool) :
    mayProvide e d p .unionCitizen false = true := by
  simp [mayProvide, Sponsor.eligible]

/-- Art. 5(2): outside the window, the Regulation imposes no restriction based on the sponsor. -/
theorem outside_window_any (e d : Date) (h : inLastThreeMonths e d = false) (p : Bool)
    (s : Sponsor) : mayProvide e d p s false = true := by
  simp [mayProvide, h]

/-- Art. 5(2): services that do not pertain to the election are unaffected by its window. -/
theorem not_pertaining_any (e d : Date) (s : Sponsor) :
    mayProvide e d false s false = true := by
  simp [mayProvide]

/-- Art. 5(2)(b): permanent residence alone is not enough, the right to vote in that election
    is needed too. -/
theorem resident_without_vote_blocked (e d : Date) (h : inLastThreeMonths e d = true) :
    mayProvide e d true (.thirdCountryNational true false) false = false := by
  simp [mayProvide, h, Sponsor.eligible]

/-- Art. 5(2)(c): a Union company controlled from a third country is blocked in the window. -/
theorem foreign_controlled_blocked (e d : Date) (h : inLastThreeMonths e d = true) :
    mayProvide e d true (.unionLegalPerson .thirdCountryLegalPerson) false = false := by
  simp [mayProvide, h, Sponsor.eligible]

/-- "Without prejudice to stricter national rules": a national ban always prevails. -/
theorem national_ban_prevails (e d : Date) (p : Bool) (s : Sponsor) :
    mayProvide e d p s true = false := by
  simp [mayProvide]

/-! ## Undertaking size (Directive 2013/34/EU Art. 3, as amended by 2023/2775) -/

/-- Size categories referred to in Arts. 9(4), 12(5), 14(2), 15(6), 15(7), 16(3) to (5). -/
inductive Size where
  | micro | small | medium | large
  deriving DecidableEq, Repr

/-- Balance sheet total, net turnover (euros) and average number of employees. -/
structure Figures where
  balanceSheet : Nat
  turnover : Nat
  employees : Nat
  deriving Repr

/-- At most `n` of the three limits are exceeded, i.e. the limits of at least two criteria are
    not exceeded. -/
def withinTwoOfThree (f : Figures) (bs to emp : Nat) : Bool :=
  ((if f.balanceSheet ≤ bs then 1 else 0) + (if f.turnover ≤ to then 1 else 0)
    + (if f.employees ≤ emp then 1 else 0) : Nat) ≥ 2

/-- Directive 2013/34/EU Art. 3(1) to (3) (Delegated Directive 2023/2775 figures): micro
    450 000 / 900 000 / 10; small 7.5 m / 15 m / 50; medium 25 m / 50 m / 250. -/
def Figures.size (f : Figures) : Size :=
  if withinTwoOfThree f 450000 900000 10 then .micro
  else if withinTwoOfThree f 7500000 15000000 50 then .small
  else if withinTwoOfThree f 25000000 50000000 250 then .medium
  else .large

/-- Micro, small or medium (SME). -/
def Size.isSME (s : Size) : Bool := s != .large

/-- Micro or small. -/
def Size.isMicroOrSmall (s : Size) : Bool := s == .micro || s == .small

/-! ## Record keeping and retention (Arts. 9, 12(4), 13, 19(1)(a)) -/

/-- Seven years (Arts. 9(3), 12(4), 13(1)(b), 13(2), 19(1)(a)). -/
def retentionYears : Nat := 7

/-- The last day of the seven-year retention period running from `last` (the date of the last
    publication, dissemination or use), under Reg 1182/71 Art. 3 (day number). -/
def retentionEnd (hol : List Date) (last : Date) : Nat :=
  periodEnd hol last (.years retentionYears)

/-- Arts. 9(4) and 12(5): the record-keeping and notice-retention duties do not apply to a
    micro-undertaking whose advertising services are purely marginal and ancillary. -/
def retentionDuty (s : Size) (marginalAndAncillary : Bool) : Bool :=
  !(s == .micro && marginalAndAncillary)

/-- The exemption is reserved to micro-undertakings: a small undertaking must keep records even
    if advertising is marginal for it. -/
theorem small_must_retain (m : Bool) : retentionDuty .small m = true := by
  simp [retentionDuty]

/-- Art. 9(1): the items of information to be retained. -/
inductive RecordItem where
  | advertisementOrCampaign | services | amountsAndBenefits | originOfAmounts
  | sponsorIdentity | linkedElectionOrProcess
  deriving DecidableEq, Repr

/-- Art. 9(1)(a) to (f): the items required for a given advertisement; point (f) only "where
    applicable" (the ad is linked to an election, referendum or process). -/
def requiredRecords (linked : Bool) : List RecordItem :=
  [.advertisementOrCampaign, .services, .amountsAndBenefits, .originOfAmounts, .sponsorIdentity]
  ++ (if linked then [.linkedElectionOrProcess] else [])

/-! ## Labels and transparency notices (Arts. 11, 12) -/

/-- What a publisher knows about an advertisement. -/
structure AdFacts where
  /-- linked to an election, referendum, legislative or regulatory process -/
  linkedProcess : Bool
  /-- linked to a specific election or referendum (Art. 12(1)(h)) -/
  linkedElection : Bool
  /-- subject to targeting or ad-delivery techniques -/
  targeted : Bool
  /-- the person paying differs from the sponsor and its controlling entity (Art. 12(1)(b)) -/
  payerDiffers : Bool
  /-- published online (European repository, Art. 12(1)(i)) -/
  online : Bool
  /-- a previous publication was suspended or discontinued for infringement (Art. 12(1)(k)) -/
  previouslySuspended : Bool
  /-- reach can technically be measured (Art. 12(1)(m)) -/
  reachMeasurable : Bool
  deriving Repr

/-- Art. 11(1)(a) to (e): label items. -/
inductive LabelItem where
  | politicalStatement | sponsorIdentity | linkedProcess | targetingStatement | noticeOrLink
  deriving DecidableEq, Repr

/-- Art. 11(1): label items required for an advertisement. -/
def requiredLabel (a : AdFacts) : List LabelItem :=
  [.politicalStatement, .sponsorIdentity]
  ++ (if a.linkedProcess then [.linkedProcess] else [])
  ++ (if a.targeted then [.targetingStatement] else [])
  ++ [.noticeOrLink]

/-- Art. 12(1)(a) to (m): transparency notice items. -/
inductive NoticeItem where
  | a | b | c | d | e | f | g | h | i | j | k | l | m
  deriving DecidableEq, Repr

/-- Art. 12(1): the notice items required for an advertisement. Points (a), (c), (d), (e), (f)
    and (j) always; the others when applicable. -/
def requiredNotice (x : AdFacts) : List NoticeItem :=
  [.a] ++ (if x.payerDiffers then [.b] else []) ++ [.c, .d, .e, .f]
  ++ (if x.linkedProcess then [.g] else [])
  ++ (if x.linkedElection then [.h] else [])
  ++ (if x.online then [.i] else [])
  ++ [.j]
  ++ (if x.previouslySuspended then [.k] else [])
  ++ (if x.targeted then [.l] else [])
  ++ (if x.reachMeasurable then [.m] else [])

/-- Complete: every required item is provided. -/
def complete {α : Type} [DecidableEq α] (required provided : List α) : Bool :=
  required.all (fun x => provided.contains x)

/-- Art. 12(2), fifth subparagraph: a publisher may make the ad available only when the label
    and the notice are complete (after best efforts to complete or correct them). -/
def mayMakeAvailable (x : AdFacts) (label : List LabelItem) (notice : List NoticeItem) : Bool :=
  complete (requiredLabel x) label && complete (requiredNotice x) notice

/-- Six notice items are always required, whatever the advertisement. -/
theorem core_notice_items (x : AdFacts) :
    ∀ n ∈ [NoticeItem.a, .c, .d, .e, .f, .j], n ∈ requiredNotice x := by
  intro n hn
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl <;> simp [requiredNotice]

/-- Arts. 11(1)(d) and 12(1)(l): a targeted ad cannot be published without the targeting
    statement in its notice. -/
theorem targeted_needs_l (x : AdFacts) (h : x.targeted = true) (label : List LabelItem)
    (notice : List NoticeItem) (hn : NoticeItem.l ∉ notice) :
    mayMakeAvailable x label notice = false := by
  have hl : NoticeItem.l ∈ requiredNotice x := by simp [requiredNotice, h]
  have : complete (requiredNotice x) notice = false := by
    simp only [complete, List.all_eq_false]
    exact ⟨_, hl, by simpa using hn⟩
  simp [mayMakeAvailable, this]

/-! ## European repository (Art. 13) -/

/-- Kind of political advertising publisher. -/
inductive Publisher where
  /-- designated VLOP or VLOSE under DSA Art. 33(4) (Art. 3(8), (9)) -/
  | vlopOrVlose
  /-- another publisher publishing through an online service -/
  | otherOnline
  /-- offline only (print, broadcast, billboards) -/
  | offline
  deriving DecidableEq, Repr

/-- Art. 13(2), (4): hours after first publication by which the ad must be in the European
    repository (0: from the moment of publication); `none` for offline publishers. -/
def repositoryHours : Publisher → Option Nat
  | .vlopOrVlose => some 0
  | .otherOnline => some 72
  | .offline => none

/-- First minute after the repository deadline, for an ad first published at minute `t`; `none`
    if there is no duty (offline, or repository not yet operational). -/
def repositoryDeadline (p : Publisher) (repositoryOperational : Bool) (t : Nat) : Option Nat :=
  if repositoryOperational then
    (repositoryHours p).map (fun h => if h = 0 then t else EuLaw.GDPR.Breach.hourPeriodEnd h t)
  else none

/-- VLOPs and VLOSEs have no grace period: the ad must be accessible from publication. -/
theorem vlop_immediate (t : Nat) : repositoryDeadline .vlopOrVlose true t = some t := rfl

/-- Other online publishers always have more time than VLOPs. -/
theorem other_later (t : Nat) :
    ∃ d, repositoryDeadline .otherOnline true t = some d ∧ t + 72 * 60 < d := by
  refine ⟨_, rfl, ?_⟩
  simp [EuLaw.GDPR.Breach.hourPeriodEnd]
  omega

/-! ## Periodic reporting and notifications (Arts. 14, 15) -/

/-- Art. 14(2): the annual report on amounts applies only to large undertakings. -/
def annualReportDuty (s : Size) : Bool := s == .large

/-- The handling standard for a notification under Art. 15. -/
inductive Handling where
  /-- process within 48 hours (Art. 15(7)) -/
  | within48Hours
  /-- examine and address without undue delay (Art. 15(5), VLOPs and VLOSEs) -/
  | withoutUndueDelay
  /-- best efforts without undue delay (Art. 15(6), 15(7) second sentence) -/
  | bestEfforts
  deriving DecidableEq, Repr

/-- Art. 15(5) to (7): how a publisher must handle a notification about an ad. `lastMonth`: the
    ad is linked to an election held within a month; `processable`: it can be processed on the
    basis of the notification alone. -/
def handling (p : Publisher) (s : Size) (lastMonth processable : Bool) : Handling :=
  if lastMonth && processable then (if s.isSME then .bestEfforts else .within48Hours)
  else if p == .vlopOrVlose then .withoutUndueDelay else .bestEfforts

/-! ## Requests by competent authorities (Art. 16) -/

/-- The time limit for answering a competent authority's request. -/
inductive Answer where
  /-- within `n` working days (Art. 16(3)) -/
  | workingDays (n : Nat)
  /-- reasonable efforts within `n` working days, then without undue delay (SMEs) -/
  | reasonableEffortsWorkingDays (n : Nat)
  /-- without undue delay and at the latest within 48 hours (Art. 16(4)) -/
  | hours48
  /-- without undue delay and, where possible, before the vote (micro and small, Art. 16(4)) -/
  | beforeVoteIfPossible
  deriving DecidableEq, Repr

/-- Art. 16(3), (4). In the last month, the derogation for micro and small undertakings does not
    extend to medium-sized ones. -/
def answerLimit (s : Size) (lastMonth : Bool) : Answer :=
  if lastMonth then (if s.isMicroOrSmall then .beforeVoteIfPossible else .hours48)
  else if s.isSME then .reasonableEffortsWorkingDays 12 else .workingDays 8

/-- Art. 16(3): acknowledgement of receipt within two working days (day number). -/
def acknowledgementDue (hol : List Date) (received : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol received.toDays 2

/-- Art. 16(3): last day for the answer of a large provider outside the election month. -/
def answerDue (hol : List Date) (received : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol received.toDays 8

/-- A medium-sized provider gets no derogation in the last month before the vote. -/
theorem medium_lastMonth : answerLimit .medium true = .hours48 := rfl

/-- The acknowledgement is never due after the answer. -/
theorem ack_le_answer (hol : List Date) (r : Date) :
    acknowledgementDue hol r ≤ answerDue hol r :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono hol _ (by decide)

/-! ## Interested entities (Art. 17) -/

/-- Art. 17(2): categories of interested entities. -/
inductive Requester where
  | vettedResearcher | civilSociety | politicalActor | electoralObserver | journalist | other
  deriving DecidableEq, Repr

/-- Art. 17(2): an interested entity, independent from commercial interests. -/
def entitled (r : Requester) (independent : Bool) : Bool := independent && r != .other

/-- Art. 17(3): latest answer, one month after the request (day number). -/
def interestedEntityDue (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 1)

/-- Art. 17(6): any fee may not exceed the administrative costs of providing the information,
    and is only allowed where processing entails significant costs. -/
def feeLawful (fee adminCost : Nat) (significantCosts : Bool) : Bool :=
  fee == 0 || (significantCosts && fee ≤ adminCost)

/-! ## Targeting and ad delivery (Art. 18) -/

/-- The facts about a targeting or ad-delivery technique. -/
structure Targeting where
  /-- online political advertising (Art. 18(1)) -/
  online : Bool
  /-- the technique involves processing personal data -/
  personalData : Bool
  /-- (a) the controller collected the data from the data subject -/
  collectedFromSubject : Bool
  /-- (b) explicit consent given separately for political advertising -/
  explicitSeparateConsent : Bool
  /-- (c) profiling using special categories of data (GDPR Art. 9(1)) -/
  specialCategoryProfiling : Bool
  /-- Art. 18(2): the age in months known with reasonable certainty, if any -/
  knownAgeMonths : Option Nat
  /-- Art. 18(2): the national voting age, in years -/
  votingAge : Nat
  /-- Art. 18(3): communications of a party or non-profit body to members, former members or
      subscribers, based solely on subscription data, without further selection -/
  membersException : Bool
  deriving Repr

/-- Art. 18(2): the data subject is known to be at least one year under the voting age. -/
def Targeting.knownMinor (t : Targeting) : Bool :=
  match t.knownAgeMonths with
  | some a => a + 12 ≤ t.votingAge * 12
  | none => false

/-- Art. 18(1)(a) to (c): the three cumulative conditions. -/
def Targeting.conditions (t : Targeting) : Bool :=
  t.collectedFromSubject && t.explicitSeparateConsent && !t.specialCategoryProfiling

/-- Art. 18: the technique is permitted. -/
def Targeting.permitted (t : Targeting) : Bool :=
  !t.personalData || t.membersException
  || ((!t.online || t.conditions) && !t.knownMinor)

/-- Art. 18(1)(b): explicit, separate consent is necessary for online targeting with personal
    data (outside the members exception). -/
theorem consent_necessary (t : Targeting) (h1 : t.online = true) (h2 : t.personalData = true)
    (h3 : t.membersException = false) (hp : t.permitted = true) :
    t.explicitSeparateConsent = true := by
  revert hp
  simp [Targeting.permitted, Targeting.conditions, h1, h2, h3]
  intros; assumption

/-- Art. 18(1)(c): profiling with special categories is prohibited, even with consent. -/
theorem special_categories_prohibited (t : Targeting) (h1 : t.online = true)
    (h2 : t.personalData = true) (h3 : t.membersException = false)
    (h4 : t.specialCategoryProfiling = true) : t.permitted = false := by
  simp [Targeting.permitted, Targeting.conditions, h1, h2, h3, h4]

/-- Art. 18(2): targeting a person known to be at least one year under the voting age is
    prohibited, whatever the consent. -/
theorem known_minor_prohibited (t : Targeting) (h2 : t.personalData = true)
    (h3 : t.membersException = false) (h : t.knownMinor = true) : t.permitted = false := by
  simp [Targeting.permitted, h2, h3, h]

/-- Art. 18(2), second sentence: no duty to find out the age; if it is not known, the ban does
    not bite. -/
theorem unknown_age_not_minor (t : Targeting) (h : t.knownAgeMonths = none) :
    t.knownMinor = false := by
  simp [Targeting.knownMinor, h]

/-- Art. 18(2) counterexample: someone six months under the voting age is not "at least one year
    under" it. -/
theorem six_months_under_not_minor (t : Targeting) (v : Nat) (hv : 1 ≤ v)
    (ha : t.knownAgeMonths = some (v * 12 - 6)) (hvt : t.votingAge = v) :
    t.knownMinor = false := by
  simp [Targeting.knownMinor, ha, hvt]
  omega

/-- Art. 18(4)(a): consent may not be requested again after a refusal expressed by automated
    means, unless circumstances have substantially changed. -/
def mayRequestConsent (refusedAutomatically substantialChange : Bool) : Bool :=
  !refusedAutomatically || substantialChange

/-! ## Legal representative (Art. 21) -/

/-- Art. 21(1): a provider without establishment in the Union offering services in the Union
    designates a legal representative. -/
def needsRepresentative (servesUnion establishedInUnion : Bool) : Bool :=
  servesUnion && !establishedInUnion

/-! ## Cross-border cooperation (Art. 23) -/

/-- Art. 23(3): assistance within one month of a justified request (day number). -/
def assistanceDue (hol : List Date) (request : Date) : Nat := periodEnd hol request (.months 1)

/-- Art. 23(3): information within 14 days of a reasoned request, or one month where additional
    investigation or several authorities are needed. -/
def informationDue (hol : List Date) (request : Date) (extended : Bool) : Nat :=
  periodEnd hol request (if extended then .months 1 else .days 14)

/-- Art. 23(6), (7): the authority of main establishment communicates its assessment within one
    month of the notification, or of the additional information it requested (the period is
    suspended until then). -/
def assessmentDue (hol : List Date) (notification : Date) (additional : Option Date) : Nat :=
  periodEnd hol (additional.getD notification) (.months 1)

/-! ## Sanctions (Art. 25) -/

/-- Art. 25(1), (6), (7): which regime sanctions an infringement of a given article. -/
inductive Regime where
  /-- national sanctions under Art. 25(1) to (5) -/
  | national
  /-- data protection authorities, GDPR Art. 83 up to Art. 83(5) (Art. 25(6)) -/
  | dataProtection
  deriving DecidableEq, Repr

/-- Art. 25(1): Arts. 5 to 17, 20 and 21; Art. 25(6): Arts. 18 and 19. -/
def regime (art : Nat) : Option Regime :=
  if (5 ≤ art ∧ art ≤ 17) ∨ art = 20 ∨ art = 21 then some .national
  else if art = 18 ∨ art = 19 then some .dataProtection
  else none

/-- Art. 25(2): the measure of economic capacity. -/
inductive Capacity where
  /-- (a) annual income or budget, whichever is highest -/
  | incomeOrBudget (income budget : Nat)
  /-- (b) annual worldwide turnover in the preceding financial year -/
  | turnover (t : Nat)
  deriving DecidableEq, Repr

/-- The base amount of a capacity. -/
def Capacity.base : Capacity → Nat
  | .incomeOrBudget i b => max i b
  | .turnover t => t

/-- Art. 25(2): maximum national financial penalty, 6 % of the base, rounded down. -/
def nationalMax (c : Capacity) : Nat := c.base * 6 / 100

/-- Art. 25(6): maximum fine for Arts. 18 and 19, the GDPR Art. 83(5) amount. -/
def dataProtectionMax (o : EuLaw.GDPR.Fines.Offender) : Nat :=
  EuLaw.GDPR.Fines.cap .upper o

/-- The national cap never exceeds 6 % of the base. -/
theorem nationalMax_le (c : Capacity) : nationalMax c * 100 ≤ c.base * 6 := by
  unfold nationalMax; exact Nat.div_mul_le_self _ _

/-- The national cap grows with the base. -/
theorem nationalMax_mono {a b : Capacity} (h : a.base ≤ b.base) : nationalMax a ≤ nationalMax b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right 6 h)

/-- Art. 25(2)(a): "whichever is the highest": the larger of income and budget counts. -/
theorem income_or_budget_highest (i b : Nat) :
    nationalMax (.incomeOrBudget i b) = max i b * 6 / 100 := rfl

/-- Counterexample: the Arts. 18-19 regime (GDPR Art. 83(5)) is not bounded by 6 %: a company
    with EUR 1 million turnover faces up to EUR 20 million for unlawful targeting but at most
    EUR 60 000 for, say, a missing label. -/
theorem targeting_cap_exceeds_national :
    dataProtectionMax (.undertaking 1000000) = 20000000 ∧
    nationalMax (.turnover 1000000) = 60000 := by decide

/-- Art. 25(5): infringements of Arts. 5, 7, 11, 12, 13, 15, 16 and 18 are particularly serious
    when they concern ads published in the last month before the vote and directed to citizens
    of the Member State holding it. -/
def particularlySerious (art : Nat) (election published : Date) (directedToVoters : Bool) :
    Bool :=
  [5, 7, 11, 12, 13, 15, 16, 18].contains art && inLastMonth election published
  && directedToVoters

/-- Art. 19 infringements are never "particularly serious" under Art. 25(5). -/
theorem art19_not_particularly_serious (e d : Date) (b : Bool) :
    particularlySerious 19 e d b = false := by
  simp [particularlySerious]

/-- Every article in the Art. 25(5) list is sanctioned under some regime. -/
theorem serious_has_regime (art : Nat) (e d : Date) (b : Bool)
    (h : particularlySerious art e d b = true) : (regime art).isSome = true := by
  simp only [particularlySerious, Bool.and_eq_true] at h
  have h1 : art ∈ [5, 7, 11, 12, 13, 15, 16, 18] := by simpa using h.1.1
  simp only [List.mem_cons, List.not_mem_nil, or_false] at h1
  rcases h1 with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

end EuLaw.Digital.PoliticalAdvertising
