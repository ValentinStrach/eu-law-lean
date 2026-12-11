import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Finance.MiFID

/-!
# Prospectus Regulation (EU) 2017/1129 (partial)

Regulation (EU) 2017/1129 of the European Parliament and of the Council of 14 June 2017 on the
prospectus to be published when securities are offered to the public or admitted to trading on a
regulated market, and repealing Directive 2003/71/EC, OJ L 168, 30.6.2017, p. 12,
ELI http://data.europa.eu/eli/reg/2017/1129/oj.

## Version used

Consolidated version 02017R1129-20260605 (CELLAR), which incorporates M1 Regulation (EU)
2019/2115 (SME growth markets), M2 Regulation (EU) 2020/1503 (crowdfunding, Art. 1(4)(k)),
M3 Regulation (EU) 2021/337, M4 Regulation (EU) 2023/2869
(ESAP) and M5 Regulation (EU) 2024/2809 (the Listing Act, OJ L of 14.11.2024). CELLAR also
records Directive (EU) 2025/1 (recovery and resolution of insurance undertakings) as amending
the Regulation; it is not listed among the amending acts of this consolidated version, its
amendment was not read in this run and it is not modelled.

The Listing Act changes apply in stages. The consolidated text does not state the application
dates of Regulation (EU) 2024/2809, and that Regulation was not read in this run. The only dates
readable in the text are those of the transitional rule of Art. 48a: prospectuses approved until
4 June 2026 stay governed by the version in force on the day of their approval, and
prospectuses approved under the former Arts. 14 and 15 until 4 March 2026 stay governed by those
Articles. The model therefore switches on the approval date (`governingRegime`) and models only
the text applicable from 5 June 2026; the earlier versions are not modelled.

## Checked figures and rules

* Art. 1(2): six types of securities outside the Regulation.
* Art. 1(4): no prospectus for an offer to the public (a) solely to qualified investors;
  (b) to fewer than 150 natural or legal persons per Member State other than qualified investors;
  (c) denomination per unit of at least EUR 100 000; (d) total consideration of at least
  EUR 100 000 per investor for each separate offer; (da) securities fungible with securities
  already admitted to the same regulated market or SME growth market, less than 30 % over
  12 months, no restructuring or insolvency proceedings, Annex IX document filed and published;
  (db) securities fungible with securities admitted continuously for at least 18 months, not in
  a takeover by exchange offer, merger or division, no restructuring or insolvency, Annex IX
  document; (e) to (i) substitution shares, takeovers, mergers and divisions, scrip dividends,
  employee offers; (j) non-equity securities of a credit institution, less than EUR 150 000 000
  over 12 months; (k) crowdfunding offers. Second subparagraph: the Annex IX document has at most
  11 sides of A4. Third subparagraph: aggregation for point (j).
* Art. 1(5): no prospectus for admission to a regulated market of (a) fungible securities below
  30 % over 12 months; (b) conversion shares below 30 %, with the four waivers of the second
  subparagraph (prospectus for the convertible, issued before 20 July 2017, CET1 from an AT1
  trigger, Solvency II own funds); (ba) securities fungible with securities admitted for
  18 months; (c) resolution conversions; (d) to (h) as in paragraph 4; (i) credit institutions,
  EUR 150 000 000.
* Art. 1(6): exemptions may be combined, but points (a) and (b) of paragraph 5 not where the
  combination could lead to more than 30 % over 12 months. Arts. 1(6a) and 1(6b): the takeover
  and merger exemptions apply only to equity securities and in the cases listed.
* Art. 2(e): qualified investors by reference to Annex II and Art. 30 of Directive 2014/65/EU
  (reusing `EuLaw.Finance.MiFID`); Art. 2(f): SMEs, two of three criteria (fewer than 250
  employees, balance sheet not exceeding EUR 43 000 000, net turnover not exceeding
  EUR 50 000 000).
* Art. 3(1) and (3): a prospectus is required before an offer to the public and before admission
  to a regulated market; Art. 3(2): exemption of offers not notified under Art. 25 with a total
  consideration in the Union of less than EUR 12 000 000 over 12 months; Art. 3(2a): Member
  State option of EUR 5 000 000 instead; Art. 3(2c): aggregation of ongoing offers and offers of
  the preceding 12 months, except offers with a prospectus or exempt under Art. 1(4).
* Art. 4: a voluntary prospectus may be drawn up where an exemption applies.
* Art. 7(1): no summary for admission of non-equity securities to a qualified-investor segment
  or with a denomination of at least EUR 100 000; Art. 7(3): at most seven sides of A4;
  Art. 7(7): plus three sides for the key information document substitution, plus two sides for
  a single summary of several securities (three per additional security with a key information
  document), plus one side per guarantor; Art. 7(10): at most 15 risk factors; Art. 7(12a): the
  summary of an EU Follow-on or EU Growth issuance prospectus, seven sides plus one per
  guarantor.
* Art. 12: a prospectus, a registration document and a universal registration document are
  valid for 12 months after approval (for a prospectus in separate documents, after approval of
  the securities note).
* Art. 14a: EU Follow-on prospectus, eligible persons (18 months of continuous admission), at
  most 50 sides for shares. Art. 15a: EU Growth issuance prospectus (the text says "prospectus",
  not "document"), eligible persons including issuers below EUR 50 000 000 over 12 months with no
  securities on an MTF and up to 499 employees, at most 75 sides for shares.
* Art. 20(2): approval decision within 10 working days of submission; notification to ESMA by
  the end of the first working day after approval; Art. 20(3): 20 working days for the initial
  submission of a first-time issuer; Art. 20(6): five working days for a frequent issuer's
  prospectus in separate documents, prior notice five working days before; Art. 20(6a): seven
  working days for an EU Follow-on prospectus within the Art. 14a(5) length, not for
  Art. 14a(1)(c) issuers; Art. 20(8): notification of a transfer within three working days.
* Art. 21(1): in an initial public offer of shares admitted for the first time, the prospectus
  is available at least three working days before the end of the offer; Art. 21(7): available
  for at least 10 years.
* Art. 23(1): supplement for a new factor between approval and the later of the closing of the
  offer and the start of trading, approved in at most five working days; Art. 23(2): right of
  withdrawal within three working days after publication of the supplement, extendable;
  Art. 23(3): financial intermediaries contact investors by the end of the first working day
  following publication.
* Art. 48a: transitional regime by approval date (4 June 2026; 4 March 2026 for Arts. 14
  and 15).
* Art. 49(2): application from 21 July 2019; Art. 1(3) and Art. 3(2) from 21 July 2018; Art. 1(5)
  first subparagraph points (a) to (c) and second subparagraph from 20 July 2017.

Working days are counted with `EuLaw.Institutions.AccessToDocuments.addWorkingDays` (the day of
the event is not counted; weekends and the listed holidays are skipped).

## Assumptions

* Art. 3(2a) derogates only from Art. 3(2)(b): the condition of Art. 3(2)(a) (no notification
  under Art. 25) is read as applying also to the EUR 5 000 000 threshold.
* Art. 1(4)(b): the count is per Member State of the persons addressed who are not qualified
  investors; the input gives these counts.
* Art. 1(4)(d): "at least EUR 100 000 per investor" is checked for every investor of the offer.
* Arts. 1(4)(da), 1(5)(a) and (b): "less than 30 %" is computed exactly as
  `new * 100 < 30 * alreadyAdmitted`; Art. 1(6) forbids the combination of 1(5)(a) and (b) only
  where it leads to "more than 30 %", so exactly 30 % is allowed for the combination.
* Art. 1(5), last subparagraph: the aggregation for point (i) excludes offers with a prospectus
  or exempt under Art. 1(4); the reference to "the first subparagraph" is read that way.
* Art. 7(7): with a key information document substitution and a single summary of several
  securities, the three sides for the substitution and three sides per additional security are
  cumulated.
* Art. 12: a prospectus approved on day D is valid up to and including the same date twelve
  months later (Reg 1182/71, Art. 3(2)(c)); the end is not moved to a working day, since
  validity is a status, not a time limit for an act.
* Art. 15a(1): "they have no securities admitted to trading on a regulated market" is read as
  referring to the issuer, including in the case of an offeror under point (d).
* Art. 20: where several time limits could apply, the reductions of paras. 6 and 6a (which
  derogate from paras. 2 and 4) prevail over the extension of para. 3.
* Art. 48a: the former Arts. 14 and 15 (not in the consolidated text, whose numbering jumps
  from Art. 13 to Arts. 14a and 15a) are taken as no longer available for approvals after
  4 March 2026; an approval under them after that date is
  mapped to the general rule of Art. 48a(1).
* Qualitative conditions (documents made available, content of the Annex IX document, takeover
  authority approval, reverse acquisitions under IFRS 3) are Boolean inputs.

Not modelled: notifications by Member States of their threshold choice (Art. 3(2b)), the
national information document for small offers (Art. 3(2d)), content of the prospectus (Arts. 6, 13 and Annexes), base prospectus and final
terms (Art. 8), universal registration document (Art. 9) beyond frequent issuer status,
incorporation by reference (Art. 19), advertisements (Art. 22), passporting and languages
(Arts. 24 to 27), third-country issuers (Arts. 28 to 30), supervision and sanctions (Arts. 31
to 43), and the former Arts. 14 and 15 and every version before 5 June 2026.

The two CJEU judgments linked to the act by CELLAR (C-410/20 and C-775/22) concern Directive
2014/59/EU and are not cited. Pending proposals were not checked against their text; none is
modelled.
-/

namespace EuLaw.Finance.Prospectus

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays addWorkingDays_mono le_addWorkingDays)

/-- Helper for Arts. 1, 3 and 15a: an amount in euro, expressed in cents. -/
def eur (n : Nat) : Nat := n * 100

/-! ## Application and transitional regime (Arts. 48a and 49) -/

/-- Art. 49(2): the Regulation applies from 21 July 2019. -/
def applicationDate : Date := ⟨2019, 7, 21⟩

/-- Art. 49(2): Art. 1(3) and Art. 3(2) apply from 21 July 2018. -/
def earlyApplicationDate : Date := ⟨2018, 7, 21⟩

/-- Art. 49(2): Art. 1(5), first subparagraph, points (a) to (c), and second subparagraph apply
    from 20 July 2017. -/
def art1_5ApplicationDate : Date := ⟨2017, 7, 20⟩

/-- Art. 48a(1): last approval date for which the former version keeps governing a prospectus. -/
def transitionCutoff : Date := ⟨2026, 6, 4⟩

/-- Art. 48a(2) and (3): last approval date under the former Arts. 14 and 15. -/
def formerArticlesCutoff : Date := ⟨2026, 3, 4⟩

/-- Arts. 6, 14a, 15a and 48a: the kind of prospectus approved. -/
inductive ProspectusKind where
  /-- Art. 6: a prospectus of general content. -/
  | standard
  /-- Former Art. 14 (no longer in the consolidated text). -/
  | formerArt14
  /-- Former Art. 15 (no longer in the consolidated text). -/
  | formerArt15
  /-- Art. 14a: EU Follow-on prospectus. -/
  | followOn
  /-- Art. 15a: EU Growth issuance prospectus. -/
  | growthIssuance
  deriving DecidableEq, Repr

/-- Art. 48a: the rules governing an approved prospectus until the end of its validity. -/
inductive Regime where
  /-- Art. 48a(1): the version in force on the day of approval (not modelled here). -/
  | versionInForceOn (approval : Date)
  /-- Art. 48a(2): the former Art. 14. -/
  | formerArt14
  /-- Art. 48a(3): the former Art. 15. -/
  | formerArt15
  /-- The version applicable from 5 June 2026, modelled in this file. -/
  | current
  deriving DecidableEq, Repr

/-- Art. 48a: the regime governing a prospectus of the given kind approved on the given date. -/
def governingRegime (k : ProspectusKind) (approval : Date) : Regime :=
  if k == .formerArt14 && decide (approval ≤ formerArticlesCutoff) then .formerArt14
  else if k == .formerArt15 && decide (approval ≤ formerArticlesCutoff) then .formerArt15
  else if approval ≤ transitionCutoff then .versionInForceOn approval
  else .current

/-- Art. 48a(1): a prospectus approved after 4 June 2026 is governed by the current version. -/
theorem governingRegime_after_cutoff (k : ProspectusKind) (approval : Date)
    (h : transitionCutoff < approval) : governingRegime k approval = .current := by
  have hc : formerArticlesCutoff.toDays ≤ transitionCutoff.toDays := by decide
  have h' : transitionCutoff.toDays < approval.toDays := h
  have h1 : ¬ approval ≤ formerArticlesCutoff := fun h3 => by
    have : approval.toDays ≤ formerArticlesCutoff.toDays := h3
    omega
  have h2 : ¬ approval ≤ transitionCutoff := fun h3 => by
    have : approval.toDays ≤ transitionCutoff.toDays := h3
    omega
  simp [governingRegime, h1, h2]

/-! ## Scope (Art. 1(2)) and qualified investors (Art. 2(e)) -/

/-- Art. 1(2): securities to which the Regulation does not apply. -/
inductive ExcludedSecurity where
  /-- Art. 1(2)(a): units of open-ended collective investment undertakings. -/
  | openEndedFundUnits
  /-- Art. 1(2)(b): non-equity securities of a Member State, its regional or local authorities,
      public international bodies, the ECB or national central banks. -/
  | publicNonEquity
  /-- Art. 1(2)(c): shares in the capital of national central banks. -/
  | centralBankShares
  /-- Art. 1(2)(d): securities unconditionally and irrevocably guaranteed by a Member State or
      its regional or local authorities. -/
  | stateGuaranteed
  /-- Art. 1(2)(e): securities of recognised non-profit bodies. -/
  | nonProfit
  /-- Art. 1(2)(f): non-fungible housing shares. -/
  | housingShares
  deriving DecidableEq, Repr

/-- Art. 2(e): a person addressed by an offer, described by its client categorisation under
    Directive 2014/65/EU. -/
structure Addressee where
  /-- Annex II to Directive 2014/65/EU: professional client facts. -/
  client : MiFID.ClientFacts
  /-- Art. 30 of Directive 2014/65/EU: eligible counterparty facts. -/
  ecp : MiFID.EcpFacts
  deriving DecidableEq, Repr

/-- Art. 2(e): a qualified investor is a professional client (per se, unless opted down, or on
    request) or an eligible counterparty that has not asked to be treated as a client. -/
def Addressee.qualified (a : Addressee) : Bool := a.client.professional || a.ecp.eligible

/-- Art. 1(4)(b): the number of persons addressed in one Member State who are not qualified
    investors. -/
def nonQualifiedCount (l : List Addressee) : Nat := (l.filter (fun a => !a.qualified)).length

/-- Art. 2(f)(i): figures of a company according to its last annual or consolidated accounts. -/
structure CompanyFigures where
  /-- Average number of employees during the financial year. -/
  employees : Nat
  /-- Total balance sheet (cents). -/
  balanceSheet : Nat
  /-- Annual net turnover (cents). -/
  turnover : Nat
  deriving DecidableEq, Repr

/-- Art. 2(f)(i): number of SME criteria met. -/
def CompanyFigures.smeCriteria (c : CompanyFigures) : Nat :=
  (if c.employees < 250 then 1 else 0) + (if c.balanceSheet ≤ eur 43000000 then 1 else 0) +
    (if c.turnover ≤ eur 50000000 then 1 else 0)

/-- Art. 2(f): an SME meets two of the three criteria of point (i), or is an SME under point
    (13) of Art. 4(1) of Directive 2014/65/EU (point (ii), a Boolean input). -/
def isSME (c : CompanyFigures) (mifidSME : Bool) : Bool := decide (2 ≤ c.smeCriteria) || mifidSME

/-! ## Aggregation of offers over 12 months (Arts. 1(4), 3(2c) and 15a(1)) -/

/-- Arts. 1(4), 3(2c) and 15a(1): an earlier or ongoing offer of the same issuer or offeror. -/
structure PriorOffer where
  /-- Total consideration (cents). -/
  consideration : Nat
  /-- Ongoing, or made within the 12 months preceding the start of the new offer. -/
  ongoingOrWithin12Months : Bool
  /-- A prospectus was published for it. -/
  prospectusPublished : Bool
  /-- It was exempt under Art. 1(4), first subparagraph. -/
  art1_4Exempt : Bool
  /-- It was exempt under Art. 3(2) or (2a). -/
  art3_2Exempt : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2c): offers counted towards the Art. 3(2) and (2a) thresholds. -/
def countedArt3 (p : PriorOffer) : Bool :=
  p.ongoingOrWithin12Months && !p.prospectusPublished && !p.art1_4Exempt

/-- Art. 1(4), third subparagraph, and Art. 15a(1), second subparagraph: offers counted for the
    EUR 150 000 000 and EUR 50 000 000 thresholds (Art. 3(2) and (2a) offers are also left out). -/
def countedNarrow (p : PriorOffer) : Bool := countedArt3 p && !p.art3_2Exempt

/-- Helper for Arts. 1(4), 3(2c) and 15a(1): sum of the considerations of the counted offers. -/
def sumIf (pred : PriorOffer → Bool) : List PriorOffer → Nat
  | [] => 0
  | p :: ps => cond (pred p) p.consideration 0 + sumIf pred ps

/-- Art. 3(2c): total aggregated consideration of a new offer for Art. 3(2) and (2a). -/
def art3Aggregate (newOffer : Nat) (priors : List PriorOffer) : Nat :=
  newOffer + sumIf countedArt3 priors

/-- Art. 1(4), third subparagraph, and Art. 15a(1): total aggregated consideration. -/
def narrowAggregate (newOffer : Nat) (priors : List PriorOffer) : Nat :=
  newOffer + sumIf countedNarrow priors

/-- Helper for Art. 3(2c): counting under a weaker filter never gives a larger sum. -/
theorem sumIf_mono {q r : PriorOffer → Bool} (h : ∀ p, q p = true → r p = true)
    (l : List PriorOffer) : sumIf q l ≤ sumIf r l := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons p ps ih =>
    simp only [sumIf]
    cases hq : q p
    · cases r p <;> simp only [Bool.cond_false, Bool.cond_true] <;> omega
    · rw [h p hq]; simp only [Bool.cond_true]; omega

/-- Arts. 1(4) and 3(2c): the aggregate for credit institutions and EU Growth issuance is never
    larger than the aggregate for the Art. 3(2) threshold. -/
theorem narrowAggregate_le (n : Nat) (l : List PriorOffer) :
    narrowAggregate n l ≤ art3Aggregate n l := by
  unfold narrowAggregate art3Aggregate
  have := sumIf_mono (q := countedNarrow) (r := countedArt3)
    (fun p hp => by simp [countedNarrow] at hp; simp [hp.1]) l
  omega

/-- Art. 3(2c): offers with a published prospectus are never counted. -/
theorem prospectus_offer_not_counted (p : PriorOffer) (h : p.prospectusPublished = true) :
    countedArt3 p = false := by
  simp [countedArt3, h]

/-! ## Exemptions for offers to the public (Art. 1(4)) -/

/-- Arts. 1(4)(da) and 1(5): the trading venue of the securities already admitted. -/
inductive Market where
  /-- A regulated market. -/
  | regulated
  /-- An SME growth market. -/
  | smeGrowth
  /-- Another multilateral trading facility. -/
  | otherMTF
  deriving DecidableEq, Repr

/-- Art. 1(4)(da) and (db), Art. 1(5)(ba): the document containing the Annex IX information. -/
structure AnnexIXDocument where
  /-- Filed electronically with the competent authority of the home Member State. -/
  filed : Bool
  /-- Made available to the public under Art. 21(2) at the time of filing. -/
  publishedAtFiling : Bool
  /-- Number of sides of A4-sized paper when printed. -/
  sides : Nat
  deriving DecidableEq, Repr

/-- Art. 1(4), second subparagraph, and Art. 1(5), third subparagraph: filed, published and at
    most 11 sides of A4. -/
def AnnexIXDocument.ok (d : AnnexIXDocument) : Bool :=
  d.filed && d.publishedAtFiling && decide (d.sides ≤ 11)

/-- Arts. 1(4)(da) and 1(5)(a) and (b): the new securities represent, over 12 months, less than
    30 % of those already admitted. -/
def below30 (newOver12Months alreadyAdmitted : Nat) : Bool :=
  decide (newOver12Months * 100 < 30 * alreadyAdmitted)

/-- Art. 1(4)(da): facts of an offer of fungible securities to be admitted to the same market. -/
structure FungibleOffer where
  /-- Market of admission. -/
  market : Market
  /-- Fungible with securities already admitted to that market. -/
  fungible : Bool
  /-- Number of new securities over 12 months. -/
  newOver12Months : Nat
  /-- Number of securities already admitted. -/
  alreadyAdmitted : Nat
  /-- The issuer is subject to restructuring or insolvency proceedings (Art. 2(da), (db)). -/
  restructuringOrInsolvency : Bool
  /-- The Annex IX document. -/
  document : AnnexIXDocument
  deriving DecidableEq, Repr

/-- Art. 1(4)(da): conditions of the 30 % fungible securities exemption. -/
def FungibleOffer.ok (f : FungibleOffer) : Bool :=
  (f.market == .regulated || f.market == .smeGrowth) && f.fungible &&
    below30 f.newOver12Months f.alreadyAdmitted && !f.restructuringOrInsolvency && f.document.ok

/-- Art. 1(4)(db) and Art. 1(5)(ba): facts of an issue fungible with seasoned securities. -/
structure SeasonedIssue where
  /-- Market where the existing securities are admitted. -/
  market : Market
  /-- Fungible with those securities. -/
  fungible : Bool
  /-- Months of continuous admission immediately preceding the offer or admission. -/
  monthsContinuouslyAdmitted : Nat
  /-- Issued in connection with a takeover by exchange offer, a merger or a division. -/
  takeoverMergerDivision : Bool
  /-- The issuer is subject to restructuring or insolvency proceedings. -/
  restructuringOrInsolvency : Bool
  /-- The Annex IX document. -/
  document : AnnexIXDocument
  deriving DecidableEq, Repr

/-- Art. 1(4)(db) (offers) and, with `admissionOnly`, Art. 1(5)(ba) (regulated market only). -/
def SeasonedIssue.ok (s : SeasonedIssue) (admissionOnly : Bool) : Bool :=
  (s.market == .regulated || (!admissionOnly && s.market == .smeGrowth)) && s.fungible &&
    decide (18 ≤ s.monthsContinuouslyAdmitted) && !s.takeoverMergerDivision &&
    !s.restructuringOrInsolvency && s.document.ok

/-- Art. 1(4)(f), Art. 1(5)(e) and Art. 1(6a): facts of a takeover by exchange offer. -/
structure TakeoverFacts where
  /-- Document describing the transaction made available under Art. 21(2). -/
  documentPublished : Bool
  /-- The securities offered are equity securities. -/
  equity : Bool
  /-- Fungible with securities admitted to a regulated market before the takeover. -/
  fungibleWithAdmitted : Bool
  /-- Reverse acquisition under paragraph B19 of IFRS 3. -/
  reverseAcquisition : Bool
  /-- Prior approval of the document by the takeover supervisory authority. -/
  takeoverAuthorityApproval : Bool
  deriving DecidableEq, Repr

/-- Art. 1(4)(f), Art. 1(5)(e) and Art. 1(6a)(a) and (b). -/
def TakeoverFacts.ok (t : TakeoverFacts) : Bool :=
  t.documentPublished && t.equity &&
    ((t.fungibleWithAdmitted && !t.reverseAcquisition) || t.takeoverAuthorityApproval)

/-- Art. 1(4)(g), Art. 1(5)(f) and Art. 1(6b): facts of a merger or division. -/
structure MergerFacts where
  /-- Document describing the transaction made available under Art. 21(2). -/
  documentPublished : Bool
  /-- The securities are equity securities. -/
  equity : Bool
  /-- Reverse acquisition under paragraph B19 of IFRS 3. -/
  reverseAcquisition : Bool
  /-- Art. 1(6b)(a): equity of the acquiring entity already admitted to a regulated market. -/
  acquirerAdmitted : Bool
  /-- Art. 1(6b)(b): equity of the entities subject to the division already admitted. -/
  dividedEntitiesAdmitted : Bool
  deriving DecidableEq, Repr

/-- Art. 1(4)(g), Art. 1(5)(f) and Art. 1(6b). -/
def MergerFacts.ok (m : MergerFacts) : Bool :=
  m.documentPublished && m.equity && !m.reverseAcquisition &&
    (m.acquirerAdmitted || m.dividedEntitiesAdmitted)

/-- Art. 1(4)(j) and Art. 1(5)(i): non-equity securities of a credit institution. -/
structure CreditInstitutionIssue where
  /-- Non-equity securities issued in a continuous or repeated manner. -/
  continuousNonEquity : Bool
  /-- Aggregate consideration in the Union over 12 months (cents): `narrowAggregate` for
      Art. 1(4)(j); for Art. 1(5)(i), see the Assumptions. -/
  aggregate12Months : Nat
  /-- Point (i): subordinated, convertible or exchangeable. -/
  subordinatedConvertibleExchangeable : Bool
  /-- Point (ii): right to subscribe or acquire other securities, or linked to a derivative. -/
  subscriptionRightOrDerivative : Bool
  deriving DecidableEq, Repr

/-- Art. 1(4)(j) and Art. 1(5)(i): less than EUR 150 000 000 per credit institution over
    12 months, plain non-equity securities. -/
def CreditInstitutionIssue.ok (c : CreditInstitutionIssue) : Bool :=
  c.continuousNonEquity && decide (c.aggregate12Months < eur 150000000) &&
    !c.subordinatedConvertibleExchangeable && !c.subscriptionRightOrDerivative

/-- Art. 1(4), first subparagraph: the grounds of exemption for an offer to the public. -/
inductive OfferExemption where
  /-- Point (a): addressed solely to qualified investors. -/
  | qualifiedOnly (addressees : List Addressee)
  /-- Point (b): fewer than 150 non-qualified persons in each Member State (counts per
      Member State). -/
  | fewerThan150 (nonQualifiedPerMemberState : List Nat)
  /-- Point (c): denomination per unit (cents). -/
  | denomination (perUnit : Nat)
  /-- Point (d): total consideration paid by each investor for this offer (cents). -/
  | consideration (perInvestor : List Nat)
  /-- Point (da): fungible securities, less than 30 %. -/
  | fungible (f : FungibleOffer)
  /-- Point (db): securities fungible with securities admitted for 18 months. -/
  | seasoned (s : SeasonedIssue)
  /-- Point (e): substitution shares; the flag says there is no increase in capital. -/
  | substitution (noCapitalIncrease : Bool)
  /-- Point (f): takeover by exchange offer. -/
  | takeover (t : TakeoverFacts)
  /-- Point (g): merger or division. -/
  | merger (m : MergerFacts)
  /-- Point (h): scrip dividends of the same class, with the information document. -/
  | scripDividend (sameClass documentAvailable : Bool)
  /-- Point (i): directors and employees, with the information document. -/
  | employees (documentAvailable : Bool)
  /-- Point (j): credit institutions. -/
  | creditInstitution (c : CreditInstitutionIssue)
  /-- Point (k): authorised crowdfunding service provider, within the threshold of
      Art. 1(2)(c) of Regulation (EU) 2020/1503. -/
  | crowdfunding (authorisedProvider withinThreshold : Bool)
  deriving DecidableEq, Repr

/-- Art. 1(4), first subparagraph, with Arts. 1(6a) and 1(6b): the ground is met. -/
def OfferExemption.applies : OfferExemption → Bool
  | .qualifiedOnly l => l.all Addressee.qualified
  | .fewerThan150 counts => counts.all (fun n => decide (n < 150))
  | .denomination d => decide (eur 100000 ≤ d)
  | .consideration l => l.all (fun c => decide (eur 100000 ≤ c))
  | .fungible f => f.ok
  | .seasoned s => s.ok false
  | .substitution b => b
  | .takeover t => t.ok
  | .merger m => m.ok
  | .scripDividend s d => s && d
  | .employees d => d
  | .creditInstitution c => c.ok
  | .crowdfunding a w => a && w

/-! ## The national threshold option (Art. 3(2) and (2a)) -/

/-- Art. 3(2), (2a) and (2b): the threshold adopted by the Member State. -/
inductive SmallOfferThreshold where
  /-- Art. 3(2)(b): EUR 12 000 000. -/
  | union12m
  /-- Art. 3(2a): EUR 5 000 000, notified under Art. 3(2b). -/
  | national5m
  deriving DecidableEq, Repr

/-- Art. 3(2)(b) and (2a): the threshold amount (cents). -/
def SmallOfferThreshold.amount : SmallOfferThreshold → Nat
  | .union12m => eur 12000000
  | .national5m => eur 5000000

/-- Art. 3(2) and (2a): an offer not notified under Art. 25 whose aggregate consideration
    (Art. 3(2c)) is below the threshold is exempt. -/
def smallOfferExempt (t : SmallOfferThreshold) (notifiedArt25 : Bool) (aggregate : Nat) : Bool :=
  !notifiedArt25 && decide (aggregate < t.amount)

/-- Art. 3(2a): every offer exempt under the EUR 5 000 000 option is exempt under Art. 3(2). -/
theorem national_exempt_union_exempt (n : Bool) (a : Nat)
    (h : smallOfferExempt .national5m n a = true) : smallOfferExempt .union12m n a = true := by
  cases n
  · simp only [smallOfferExempt, SmallOfferThreshold.amount, Bool.not_false,
      Bool.true_and] at h ⊢
    have := of_decide_eq_true h
    exact decide_eq_true (by unfold eur at *; omega)
  · simp [smallOfferExempt] at h

/-- Art. 3(2a): the national option is strictly narrower (EUR 8 000 000 is exempt only under
    the Union threshold). -/
theorem national_option_stricter :
    smallOfferExempt .union12m false (eur 8000000) = true ∧
    smallOfferExempt .national5m false (eur 8000000) = false := by decide

/-- Art. 3(2)(a): an offer notified under Art. 25 (passported) never benefits from Art. 3(2). -/
theorem notified_not_small (t : SmallOfferThreshold) (a : Nat) :
    smallOfferExempt t true a = false := by
  simp [smallOfferExempt]

/-! ## The obligation for offers to the public (Art. 3(1)) -/

/-- Art. 3(1): an offer of securities to the public. -/
structure Offer where
  /-- Art. 1(2): type of securities outside the Regulation, if any. -/
  excluded : Option ExcludedSecurity := none
  /-- Art. 1(4): exemptions invoked (Art. 1(6): they may be combined). -/
  claims : List OfferExemption := []
  /-- Art. 3(2)(a): the offer is notified to host Member States under Art. 25. -/
  notifiedArt25 : Bool := false
  /-- Art. 3(2c): total aggregated consideration over 12 months (cents), see `art3Aggregate`. -/
  aggregate : Nat
  deriving DecidableEq, Repr

/-- Art. 3(1): a prospectus must be published before the offer unless the securities are
    excluded (Art. 1(2)), an Art. 1(4) ground applies, or the offer is small (Art. 3(2), (2a)). -/
def offerProspectusRequired (t : SmallOfferThreshold) (o : Offer) : Bool :=
  o.excluded.isNone && !(o.claims.any OfferExemption.applies) &&
    !(smallOfferExempt t o.notifiedArt25 o.aggregate)

/-- Art. 1(4): any ground that applies leaves the offer outside the obligation of Art. 3(1). -/
theorem exempt_of_claim {t : SmallOfferThreshold} {o : Offer} {g : OfferExemption}
    (hg : g ∈ o.claims) (ha : g.applies = true) : offerProspectusRequired t o = false := by
  have : o.claims.any OfferExemption.applies = true := List.any_eq_true.mpr ⟨g, hg, ha⟩
  simp [offerProspectusRequired, this]

/-- Art. 1(4)(a): an offer solely to qualified investors needs no prospectus. -/
theorem qualifiedOnly_exempt (t : SmallOfferThreshold) (o : Offer) (l : List Addressee)
    (hm : .qualifiedOnly l ∈ o.claims) (h : l.all Addressee.qualified = true) :
    offerProspectusRequired t o = false := exempt_of_claim hm h

/-- Art. 1(4)(b): fewer than 150 non-qualified persons per Member State, no prospectus. -/
theorem fewerThan150_exempt (t : SmallOfferThreshold) (o : Offer) (l : List Nat)
    (hm : .fewerThan150 l ∈ o.claims) (h : ∀ n ∈ l, n < 150) :
    offerProspectusRequired t o = false :=
  exempt_of_claim hm (List.all_eq_true.mpr (fun n hn => decide_eq_true (h n hn)))

/-- Art. 1(4)(c): a denomination of at least EUR 100 000, no prospectus. -/
theorem denomination_exempt (t : SmallOfferThreshold) (o : Offer) (d : Nat)
    (hm : .denomination d ∈ o.claims) (h : eur 100000 ≤ d) :
    offerProspectusRequired t o = false := exempt_of_claim hm (decide_eq_true h)

/-- Art. 1(4)(d): at least EUR 100 000 per investor, no prospectus. -/
theorem consideration_exempt (t : SmallOfferThreshold) (o : Offer) (l : List Nat)
    (hm : .consideration l ∈ o.claims) (h : ∀ c ∈ l, eur 100000 ≤ c) :
    offerProspectusRequired t o = false :=
  exempt_of_claim hm (List.all_eq_true.mpr (fun c hc => decide_eq_true (h c hc)))

/-- Art. 1(4)(da): fungible securities below 30 %, no prospectus. -/
theorem fungible_exempt (t : SmallOfferThreshold) (o : Offer) (f : FungibleOffer)
    (hm : .fungible f ∈ o.claims) (h : f.ok = true) : offerProspectusRequired t o = false :=
  exempt_of_claim hm h

/-- Art. 1(4)(db): securities fungible with seasoned securities, no prospectus. -/
theorem seasoned_exempt (t : SmallOfferThreshold) (o : Offer) (s : SeasonedIssue)
    (hm : .seasoned s ∈ o.claims) (h : s.ok false = true) : offerProspectusRequired t o = false :=
  exempt_of_claim hm h

/-- Art. 1(4)(e): substitution shares without capital increase, no prospectus. -/
theorem substitution_exempt (t : SmallOfferThreshold) (o : Offer)
    (hm : .substitution true ∈ o.claims) : offerProspectusRequired t o = false :=
  exempt_of_claim hm rfl

/-- Art. 1(4)(f) and (6a): takeover by exchange offer, no prospectus. -/
theorem takeover_exempt (t : SmallOfferThreshold) (o : Offer) (x : TakeoverFacts)
    (hm : .takeover x ∈ o.claims) (h : x.ok = true) : offerProspectusRequired t o = false :=
  exempt_of_claim hm h

/-- Art. 1(4)(g) and (6b): merger or division, no prospectus. -/
theorem merger_exempt (t : SmallOfferThreshold) (o : Offer) (x : MergerFacts)
    (hm : .merger x ∈ o.claims) (h : x.ok = true) : offerProspectusRequired t o = false :=
  exempt_of_claim hm h

/-- Art. 1(4)(h): scrip dividends with the information document, no prospectus. -/
theorem scripDividend_exempt (t : SmallOfferThreshold) (o : Offer)
    (hm : .scripDividend true true ∈ o.claims) : offerProspectusRequired t o = false :=
  exempt_of_claim hm rfl

/-- Art. 1(4)(i): employee offers with the information document, no prospectus. -/
theorem employees_exempt (t : SmallOfferThreshold) (o : Offer)
    (hm : .employees true ∈ o.claims) : offerProspectusRequired t o = false :=
  exempt_of_claim hm rfl

/-- Art. 1(4)(j): credit institutions below EUR 150 000 000, no prospectus. -/
theorem creditInstitution_exempt (t : SmallOfferThreshold) (o : Offer) (c : CreditInstitutionIssue)
    (hm : .creditInstitution c ∈ o.claims) (h : c.ok = true) :
    offerProspectusRequired t o = false := exempt_of_claim hm h

/-- Art. 1(4)(k): crowdfunding offers within the Regulation 2020/1503 threshold, no prospectus. -/
theorem crowdfunding_exempt (t : SmallOfferThreshold) (o : Offer)
    (hm : .crowdfunding true true ∈ o.claims) : offerProspectusRequired t o = false :=
  exempt_of_claim hm rfl

/-- Art. 3(2) and (2a): a small offer not notified under Art. 25 needs no prospectus. -/
theorem small_offer_exempt (t : SmallOfferThreshold) (o : Offer)
    (hn : o.notifiedArt25 = false) (ha : o.aggregate < t.amount) :
    offerProspectusRequired t o = false := by
  simp [offerProspectusRequired, smallOfferExempt, hn, ha]

/-- Art. 1(2): excluded securities are outside the Regulation altogether. -/
theorem excluded_no_prospectus (t : SmallOfferThreshold) (o : Offer) (x : ExcludedSecurity)
    (h : o.excluded = some x) : offerProspectusRequired t o = false := by
  simp [offerProspectusRequired, h]

/-- Art. 3(1): non-vacuity, an offer of EUR 20 000 000 to the retail public with no exemption
    needs a prospectus. -/
theorem retail_offer_requires_prospectus :
    offerProspectusRequired .union12m { aggregate := eur 20000000 } = true := by decide

/-- Art. 1(4)(b): exactly 150 non-qualified persons in one Member State is not exempt. -/
theorem exactly150_not_exempt : (OfferExemption.fewerThan150 [149, 150]).applies = false := by
  decide

/-- Art. 3(2)(b): exactly EUR 12 000 000 is not below the threshold. -/
theorem exactly12m_not_small : smallOfferExempt .union12m false (eur 12000000) = false := by
  decide

/-- Art. 1(4)(da): exactly 30 % is not "less than 30 %". -/
theorem exactly30_not_below : below30 30 100 = false := by decide

/-- Art. 4: a voluntary prospectus may be drawn up exactly where no prospectus is required for
    an offer within the scope of the Regulation. -/
def voluntaryProspectusPossible (t : SmallOfferThreshold) (o : Offer) : Bool :=
  o.excluded.isNone && !offerProspectusRequired t o

/-! ## Exemptions for admission to a regulated market (Arts. 1(5), 1(6) and 3(3)) -/

/-- Art. 1(5), second subparagraph: cases where the 30 % cap of point (b) does not apply. -/
inductive ConversionWaiver where
  /-- Point (a): a prospectus was drawn up for the securities giving access to the shares. -/
  | prospectusForConvertible
  /-- Point (b): the securities giving access were issued on the given date. -/
  | issuedOn (d : Date)
  /-- Point (c): CET1 shares from the conversion of AT1 instruments on a trigger event. -/
  | cet1FromAT1Trigger
  /-- Point (d): Solvency II own funds from a conversion to meet capital requirements. -/
  | solvencyIIOwnFunds
  deriving DecidableEq, Repr

/-- Art. 1(5), second subparagraph, point (b): securities issued before 20 July 2017. -/
def ConversionWaiver.applies : ConversionWaiver → Bool
  | .issuedOn d => decide (d < (⟨2017, 7, 20⟩ : Date))
  | _ => true

/-- Art. 1(5), first subparagraph: grounds of exemption for admission to a regulated market. -/
inductive AdmissionExemption where
  /-- Point (a): fungible securities, new and already admitted numbers. -/
  | fungibleBelow30 (newOver12Months alreadyAdmitted : Nat)
  /-- Point (b): conversion shares of the same class, numbers and optional waiver. -/
  | conversionShares (newOver12Months alreadyAdmitted : Nat) (waiver : Option ConversionWaiver)
  /-- Point (ba): fungible with securities admitted on a regulated market for 18 months. -/
  | seasoned (s : SeasonedIssue)
  /-- Point (c): conversion by a resolution authority under Directive 2014/59/EU. -/
  | resolutionConversion
  /-- Point (d): substitution shares without increase in capital. -/
  | substitution (noCapitalIncrease : Bool)
  /-- Point (e): takeover by exchange offer. -/
  | takeover (t : TakeoverFacts)
  /-- Point (f): merger or division. -/
  | merger (m : MergerFacts)
  /-- Point (g): free shares and scrip dividends of an admitted class, with the document. -/
  | freeShares (sameClassAdmitted documentAvailable : Bool)
  /-- Point (h): directors and employees, admitted class, with the document. -/
  | employees (sameClassAdmitted documentAvailable : Bool)
  /-- Point (i): credit institutions. -/
  | creditInstitution (c : CreditInstitutionIssue)
  deriving DecidableEq, Repr

/-- Art. 1(5), first subparagraph, with Arts. 1(6a) and 1(6b): the ground is met. -/
def AdmissionExemption.applies : AdmissionExemption → Bool
  | .fungibleBelow30 n a => below30 n a
  | .conversionShares n a w => below30 n a || (w.map ConversionWaiver.applies).getD false
  | .seasoned s => s.ok true
  | .resolutionConversion => true
  | .substitution b => b
  | .takeover t => t.ok
  | .merger m => m.ok
  | .freeShares s d => s && d
  | .employees s d => s && d
  | .creditInstitution c => c.ok

/-- Art. 1(6), second sentence: the ground is point (a) or point (b) of Art. 1(5). -/
def AdmissionExemption.isAOrB : AdmissionExemption → Bool
  | .fungibleBelow30 .. => true
  | .conversionShares .. => true
  | _ => false

/-- Art. 3(3): an admission of securities to trading on a regulated market. -/
structure Admission where
  /-- Art. 1(2): type of securities outside the Regulation, if any. -/
  excluded : Option ExcludedSecurity := none
  /-- Art. 1(5): exemptions invoked. -/
  claims : List AdmissionExemption := []
  /-- Art. 1(6): shares admitted over 12 months under points (a) and (b) together. -/
  combinedOver12Months : Nat
  /-- Art. 1(6): shares of the same class already admitted. -/
  sameClassAdmitted : Nat
  deriving DecidableEq, Repr

/-- Art. 1(6), second sentence: points (a) and (b) are not combined beyond 30 %. -/
def Admission.combinationOk (a : Admission) : Bool :=
  let hasA := a.claims.any (fun c => match c with | .fungibleBelow30 .. => true | _ => false)
  let hasB := a.claims.any (fun c => match c with | .conversionShares .. => true | _ => false)
  !(hasA && hasB) || decide (a.combinedOver12Months * 100 ≤ 30 * a.sameClassAdmitted)

/-- Arts. 1(5) and 1(6): the admission is exempt. -/
def Admission.exempt (a : Admission) : Bool :=
  a.claims.any (fun c => !c.isAOrB && c.applies) ||
    (a.claims.any (fun c => c.isAOrB && c.applies) && a.combinationOk)

/-- Art. 3(3): a prospectus is required before admission to a regulated market unless the
    securities are excluded or Art. 1(5) applies. -/
def admissionProspectusRequired (a : Admission) : Bool :=
  a.excluded.isNone && !a.exempt

/-- Art. 1(5): any ground other than points (a) and (b) that applies leaves the admission
    outside the obligation of Art. 3(3). -/
theorem admission_exempt_of_claim {a : Admission} {g : AdmissionExemption} (hg : g ∈ a.claims)
    (hn : g.isAOrB = false) (ha : g.applies = true) : admissionProspectusRequired a = false := by
  have : a.claims.any (fun c => !c.isAOrB && c.applies) = true :=
    List.any_eq_true.mpr ⟨g, hg, by simp [hn, ha]⟩
  simp [admissionProspectusRequired, Admission.exempt, this]

/-- Art. 1(5)(a) and (b) with Art. 1(6): a ground under point (a) or (b) that applies, within
    the combination limit, leaves the admission outside the obligation of Art. 3(3). -/
theorem admission_exempt_of_ab {a : Admission} {g : AdmissionExemption} (hg : g ∈ a.claims)
    (hn : g.isAOrB = true) (ha : g.applies = true) (hc : a.combinationOk = true) :
    admissionProspectusRequired a = false := by
  have : a.claims.any (fun c => c.isAOrB && c.applies) = true :=
    List.any_eq_true.mpr ⟨g, hg, by simp [hn, ha]⟩
  simp [admissionProspectusRequired, Admission.exempt, this, hc]

/-- Art. 1(5)(a): fungible securities below 30 % over 12 months need no prospectus for
    admission, within the Art. 1(6) combination limit. -/
theorem admission_fungible_exempt (a : Admission) (n m : Nat)
    (hm : .fungibleBelow30 n m ∈ a.claims) (h : n * 100 < 30 * m) (hc : a.combinationOk = true) :
    admissionProspectusRequired a = false :=
  admission_exempt_of_ab hm rfl (decide_eq_true h) hc

/-- Art. 1(5)(a): a single claim under point (a) is never limited by Art. 1(6). -/
theorem single_a_combinationOk (n m c t : Nat) :
    ({ claims := [.fungibleBelow30 n m], combinedOver12Months := c, sameClassAdmitted := t } :
      Admission).combinationOk = true := by
  simp [Admission.combinationOk]

/-- Art. 1(5)(ba): securities fungible with securities admitted for 18 months need no
    prospectus for admission. -/
theorem admission_seasoned_exempt (a : Admission) (s : SeasonedIssue)
    (hm : .seasoned s ∈ a.claims) (h : s.ok true = true) : admissionProspectusRequired a = false :=
  admission_exempt_of_claim hm rfl h

/-- Arts. 3(1) and 3(3): the Art. 1(4) exemptions lift only the offer obligation; an offer
    solely to qualified investors whose securities are then admitted to a regulated market
    without an Art. 1(5) ground still needs a prospectus for the admission. -/
theorem qualified_offer_admission_needs_prospectus :
    offerProspectusRequired .union12m
        { claims := [.qualifiedOnly [⟨⟨true, false, false⟩, ⟨true, false, false, false⟩⟩]],
          aggregate := eur 50000000 } = false ∧
    admissionProspectusRequired ⟨none, [], 0, 1000⟩ = true := by decide

/-- Art. 1(6): points (a) and (b) together, each below 30 %, but combined above 30 %: the
    combination does not exempt the admission. -/
theorem ab_combination_capped :
    admissionProspectusRequired
      { claims := [.fungibleBelow30 20 100, .conversionShares 20 100 none],
        combinedOver12Months := 40, sameClassAdmitted := 100 } = true := by decide

/-- Art. 1(5), second subparagraph, point (b): conversion shares from securities issued before
    20 July 2017 are exempt whatever their proportion. -/
theorem old_convertible_uncapped :
    (AdmissionExemption.conversionShares 90 100 (some (.issuedOn ⟨2016, 1, 15⟩))).applies =
      true := by decide

/-! ## Summary (Art. 7) -/

/-- Art. 7: facts determining the maximum length of the summary. -/
structure SummaryFacts where
  /-- Art. 7(12a): summary of an EU Follow-on or EU Growth issuance prospectus. -/
  followOnOrGrowth : Bool
  /-- Art. 7(7), second and third subparagraphs: substitution of key information document
      content. -/
  kidSubstitution : Bool
  /-- Art. 7(7), fourth subparagraph: securities beyond the first covered by a single summary. -/
  additionalSecurities : Nat
  /-- Art. 7(7), last subparagraph, and Art. 7(12a): number of guarantors described. -/
  guarantors : Nat
  deriving DecidableEq, Repr

/-- Art. 7(3), (7) and (12a): maximum number of sides of A4 of the summary. -/
def summaryMaxSides (s : SummaryFacts) : Nat :=
  if s.followOnOrGrowth then 7 + s.guarantors
  else
    7 + (if s.kidSubstitution then 3 else 0) +
      (if s.additionalSecurities = 0 then 0
       else if s.kidSubstitution then 3 * s.additionalSecurities else 2) + s.guarantors

/-- Art. 7(3) and (12a): the summary may always use at least seven sides. -/
theorem seven_le_summaryMaxSides (s : SummaryFacts) : 7 ≤ summaryMaxSides s := by
  unfold summaryMaxSides
  split <;> omega

/-- Art. 7(12a): the summary of an EU Follow-on or EU Growth issuance prospectus is never
    longer than the summary of a standard prospectus with the same facts. -/
theorem followOn_summary_le (a g : Nat) (b : Bool) :
    summaryMaxSides ⟨true, b, a, g⟩ ≤ summaryMaxSides ⟨false, b, a, g⟩ := by
  simp only [summaryMaxSides]
  simp
  omega

/-- Art. 7(10): at most 15 risk factors in the summary. -/
def maxSummaryRiskFactors : Nat := 15

/-- Art. 7(1), second subparagraph: a summary is required, except for admission to a regulated
    market of non-equity securities traded only on a qualified-investor segment or with a
    denomination of at least EUR 100 000. -/
def summaryRequired (admissionOnlyNonEquity qualifiedSegmentOnly : Bool) (denomination : Nat) :
    Bool :=
  !(admissionOnlyNonEquity && (qualifiedSegmentOnly || decide (eur 100000 ≤ denomination)))

/-! ## EU Follow-on and EU Growth issuance prospectuses (Arts. 14a and 15a) -/

/-- Arts. 14a(1) and 15a(1): who draws up the prospectus. -/
inductive Role where
  /-- The issuer. -/
  | issuer
  /-- An offeror. -/
  | offeror
  deriving DecidableEq, Repr

/-- Art. 14a(1): the transaction concerned. -/
inductive Transaction where
  /-- An offer of securities to the public. -/
  | offer
  /-- An admission to trading on a regulated market. -/
  | rmAdmission
  deriving DecidableEq, Repr

/-- Art. 14a(1): facts for the EU Follow-on prospectus. -/
structure FollowOnFacts where
  /-- Issuer or offeror. -/
  role : Role
  /-- Offer or admission. -/
  transaction : Transaction
  /-- Months of continuous admission on a regulated market before the transaction. -/
  rmMonths : Nat
  /-- Months of continuous admission on an SME growth market before the transaction. -/
  smeGmMonths : Nat
  /-- Point (c): the securities to be admitted are fungible with the SME growth market ones. -/
  fungibleWithSmeGm : Bool
  /-- Second subparagraph: only non-equity securities are admitted. -/
  onlyNonEquityAdmitted : Bool
  /-- Second subparagraph: the transaction is the admission of equity securities to a regulated
      market. -/
  equityAdmission : Bool
  deriving DecidableEq, Repr

/-- Art. 14a(1): the point under which the EU Follow-on prospectus is available. -/
inductive FollowOnBasis where
  /-- Point (a). -/
  | a
  /-- Point (b). -/
  | b
  /-- Point (c). -/
  | c
  /-- Point (d). -/
  | d
  deriving DecidableEq, Repr

/-- Art. 14a(1), first and second subparagraphs: the first point under which the person may
    draw up an EU Follow-on prospectus, if any. -/
def followOnBasis (f : FollowOnFacts) : Option FollowOnBasis :=
  if f.onlyNonEquityAdmitted && f.equityAdmission && f.transaction == .rmAdmission then none
  else if f.role == .issuer && decide (18 ≤ f.rmMonths) then some .a
  else if f.role == .issuer && f.transaction == .offer && decide (18 ≤ f.smeGmMonths) then some .b
  else if f.role == .issuer && f.transaction == .rmAdmission && f.fungibleWithSmeGm &&
      decide (18 ≤ f.smeGmMonths) then some .c
  else if f.role == .offeror && f.transaction == .offer &&
      (decide (18 ≤ f.rmMonths) || decide (18 ≤ f.smeGmMonths)) then some .d
  else none

/-- Art. 14a(5): an EU Follow-on prospectus relating to shares has at most 50 sides of A4
    (summary and incorporated information excluded, Art. 14a(6)). -/
def followOnMaxSides : Nat := 50

/-- Art. 15a(5): an EU Growth issuance prospectus relating to shares has at most 75 sides of A4
    (summary and incorporated information excluded, Art. 15a(6)). -/
def growthMaxSides : Nat := 75

/-- Art. 15a(1): facts for the EU Growth issuance prospectus. -/
structure GrowthFacts where
  /-- Issuer or offeror. -/
  role : Role
  /-- The issuer has securities admitted to trading on a regulated market. -/
  rmSecurities : Bool
  /-- Point (a): the issuer is an SME (see `isSME`). -/
  sme : Bool
  /-- Point (b): the issuer's securities are, or are to be, admitted to an SME growth market. -/
  smeGrowthMarket : Bool
  /-- Point (c): aggregate consideration over 12 months (cents), see `narrowAggregate`. -/
  aggregate12Months : Nat
  /-- Point (c): the issuer has securities traded on an MTF. -/
  mtfTraded : Bool
  /-- Point (c): average number of employees during the previous financial year. -/
  employees : Nat
  deriving DecidableEq, Repr

/-- Art. 15a(1): the person may draw up an EU Growth issuance prospectus for an offer. -/
def growthEligible (g : GrowthFacts) : Bool :=
  !g.rmSecurities &&
    (match g.role with
     | .issuer => g.sme || g.smeGrowthMarket ||
         (decide (g.aggregate12Months < eur 50000000) && !g.mtfTraded && decide (g.employees ≤ 499))
     | .offeror => g.sme || g.smeGrowthMarket)

/-- Art. 15a(1): an issuer with securities on a regulated market can never use the EU Growth
    issuance prospectus. -/
theorem growth_excludes_rm (g : GrowthFacts) (h : g.rmSecurities = true) :
    growthEligible g = false := by
  simp [growthEligible, h]

/-! ## Approval time limits (Art. 20) and supplements (Art. 23) -/

/-- Art. 20: facts determining the approval time limit. -/
structure Submission where
  /-- Art. 20(3): offer by an issuer with no securities admitted to a regulated market and no
      previous offer to the public. -/
  firstTimeIssuer : Bool
  /-- Art. 20(3), second subparagraph: initial submission of the draft prospectus. -/
  initial : Bool
  /-- Art. 20(6): prospectus in separate documents of a frequent issuer (Art. 9(11)). -/
  frequentIssuer : Bool
  /-- Art. 20(6a): EU Follow-on prospectus within the length of Art. 14a(5) and (6), not drawn
      up under Art. 14a(1)(c). -/
  shortFollowOn : Bool
  deriving DecidableEq, Repr

/-- Art. 20(2), (3), (6) and (6a): approval time limit in working days. -/
def approvalWorkingDays (s : Submission) : Nat :=
  if s.frequentIssuer then 5
  else if s.shortFollowOn then 7
  else if s.firstTimeIssuer && s.initial then 20
  else 10

/-- Art. 23(1), second subparagraph: a supplement is approved in at most five working days. -/
def supplementWorkingDays : Nat := 5

/-- Art. 20(6a): an EU Follow-on prospectus has the short time limit, unless drawn up under
    Art. 14a(1)(c) or longer than the Art. 14a(5) maximum. -/
def shortFollowOnOf (basis : Option FollowOnBasis) (withinMaxLength : Bool) : Bool :=
  match basis with
  | some .c => false
  | some _ => withinMaxLength
  | none => false

/-- Art. 20(2): the approval deadline (day number) for a draft submitted on the given date. -/
def approvalDeadline (hol : List Date) (submitted : Date) (s : Submission) : Nat :=
  addWorkingDays hol submitted.toDays (approvalWorkingDays s)

/-- Art. 23(1): the deadline (day number) for approval of a supplement submitted on the date. -/
def supplementDeadline (hol : List Date) (submitted : Date) : Nat :=
  addWorkingDays hol submitted.toDays supplementWorkingDays

/-- Arts. 20 and 23(1): the supplement time limit is never longer than any approval time limit
    (in working days). -/
theorem supplement_le_approval (s : Submission) :
    supplementWorkingDays ≤ approvalWorkingDays s := by
  unfold approvalWorkingDays supplementWorkingDays
  split <;> (try split) <;> (try split) <;> omega

/-- Arts. 20 and 23(1): for the same submission date, the supplement deadline never falls after
    the approval deadline. -/
theorem supplementDeadline_le (hol : List Date) (d : Date) (s : Submission) :
    supplementDeadline hol d ≤ approvalDeadline hol d s :=
  addWorkingDays_mono hol _ (supplement_le_approval s)

/-- Art. 20(6): the bound is tight, a frequent issuer's prospectus has the same five working
    days as a supplement, so "strictly shorter" fails. -/
theorem supplement_not_strictly_shorter :
    approvalWorkingDays ⟨false, false, true, false⟩ = supplementWorkingDays := rfl

/-- Art. 20(2) and (3): the first-time issuer limit is never shorter than the standard one. -/
theorem firstTime_ge_standard (i : Bool) :
    approvalWorkingDays ⟨false, i, false, false⟩ ≤ approvalWorkingDays ⟨true, i, false, false⟩ := by
  cases i <;> decide

/-- Art. 20(3), second subparagraph: resubmissions fall back to 10 working days. -/
theorem resubmission_ten (f : Bool) :
    approvalWorkingDays ⟨f, false, false, false⟩ = 10 := by
  cases f <;> rfl

/-- Art. 20(2), last subparagraph: ESMA is notified of an approval by the end of the first
    working day after the approval is notified to the applicant. -/
def esmaNotificationDeadline (hol : List Date) (notified : Date) : Nat :=
  addWorkingDays hol notified.toDays 1

/-- Art. 20(6) and (6a): the issuer informs the authority at least five working days before
    the envisaged submission. -/
def priorNoticeTimely (hol : List Date) (notice submission : Date) : Bool :=
  decide (addWorkingDays hol notice.toDays 5 ≤ submission.toDays)

/-- Art. 20(8): a transfer of approval is notified within three working days of the decision. -/
def transferNotificationDeadline (hol : List Date) (decision : Date) : Nat :=
  addWorkingDays hol decision.toDays 3

/-- Art. 23(1): a supplement is needed for a new factor arising or noted between approval and
    the later of the closing of the offer and the start of trading. -/
def supplementRequired (approval closing tradingStart factor : Date) : Bool :=
  decide (approval ≤ factor) && (decide (factor ≤ closing) || decide (factor ≤ tradingStart))

/-- Art. 23(2): investors who agreed before publication may withdraw if the factor arose
    before the closing of the offer or the delivery, whichever is first. -/
def withdrawalRight (agreedBeforePublication : Bool) (factor closing delivery : Date) : Bool :=
  agreedBeforePublication && decide (factor < closing) && decide (factor < delivery)

/-- Art. 23(2): last day (day number) to withdraw, three working days after publication of the
    supplement, extended by the issuer or offeror by `extension` working days. -/
def withdrawalDeadline (hol : List Date) (published : Date) (extension : Nat) : Nat :=
  addWorkingDays hol published.toDays (3 + extension)

/-- Art. 23(2): an extension never shortens the withdrawal period. -/
theorem withdrawal_extension_mono (hol : List Date) (p : Date) (e : Nat) :
    withdrawalDeadline hol p 0 ≤ withdrawalDeadline hol p e :=
  addWorkingDays_mono hol _ (by omega)

/-- Art. 23(3), second subparagraph: the intermediary contacts investors by the end of the first
    working day following publication of the supplement. -/
def intermediaryContactDeadline (hol : List Date) (published : Date) : Nat :=
  addWorkingDays hol published.toDays 1

/-- Art. 23(3): the intermediary's contact deadline is never after the withdrawal deadline. -/
theorem contact_before_withdrawal_end (hol : List Date) (p : Date) (e : Nat) :
    intermediaryContactDeadline hol p ≤ withdrawalDeadline hol p e :=
  addWorkingDays_mono hol _ (by omega)

/-! ## Publication (Art. 21) and validity (Art. 12) -/

/-- Art. 21(1), second subparagraph: in an initial public offer of shares admitted for the
    first time, the prospectus is available at least three working days before the end of the
    offer. -/
def ipoAvailabilityTimely (hol : List Date) (available offerEnd : Date) : Bool :=
  decide (addWorkingDays hol available.toDays 3 ≤ offerEnd.toDays)

/-- Art. 21(7): approved prospectuses remain available for at least 10 years after
    publication. -/
def availableUntil (published : Date) : Date := published.addMonths 120

/-- Art. 12(1) to (3): last day of validity of a prospectus (from approval of the securities
    note where in separate documents), registration document or universal registration document
    approved (or filed) on the given date: 12 months. -/
def validityEnd (approval : Date) : Date := approval.addMonths 12

/-- Art. 12(1): the prospectus may be used for offers or admissions on the given day, provided
    it is completed by every supplement required under Art. 23. -/
def prospectusValidOn (approval day : Date) (supplementsComplete : Bool) : Bool :=
  decide (approval ≤ day) && decide (day ≤ validityEnd approval) && supplementsComplete

/-- Art. 12(1): a prospectus is valid on its approval day (when no supplement is missing). -/
theorem valid_on_approval {d : Date} (hd : d.Valid) : prospectusValidOn d d true = true := by
  have h := Date.toDays_le_addMonths hd 12
  simp only [prospectusValidOn, validityEnd, Bool.and_true, Bool.and_eq_true]
  exact ⟨decide_eq_true (Nat.le_refl _), decide_eq_true h⟩

/-- Art. 12(1): a missing supplement makes the prospectus unusable. -/
theorem missing_supplement_invalid (a d : Date) : prospectusValidOn a d false = false := by
  simp [prospectusValidOn]

end EuLaw.Finance.Prospectus
