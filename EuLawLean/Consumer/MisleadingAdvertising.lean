import EuLawLean.Consumer.UnfairCommercialPractices
import EuLawLean.IP.TradeMark

/-!
# Directive 2006/114/EC concerning misleading and comparative advertising (codified version)

ELI: <http://data.europa.eu/eli/dir/2006/114/oj>. Original text (32006L0114), OJ L 376,
27.12.2006, p. 21, retrieved from CELLAR on 11 December 2026. CELLAR records no amending act and
no corrigendum, and the act has never been consolidated: the original text is the text in force.
The Directive codifies Council Directive 84/450/EEC as amended by Directive 97/55/EC and by
Article 14 of Directive 2005/29/EC, which limited it to the protection of traders (Annex I,
Part A). No pending proposal to amend this Directive is recorded here; the Digital Fairness Act
proposal mentioned in `EuLaw.Consumer.UnfairTerms` concerns consumer law and is not modelled.

Since the Directive codifies Directive 84/450, the case-law on that Directive applies fully to
it (Carrefour, C-562/15, para. 19). The judgments on Directive 84/450 as amended by
Directive 97/55 cite the conditions of comparative advertising by the letters of its
Article 3a(1), which are ordered differently; `Condition.ofOld` maps them (the old lettering is
quoted in O2, C-533/06, para. 9).

## Checked figures and rules

* Art. 1: the dual objective, protection of traders against misleading advertising and the
  conditions under which comparative advertising is permitted.
* Art. 2(a): advertising is a representation in any form, in connection with a trade, business,
  craft or profession, to promote the supply of goods or services (including immovable property,
  rights and obligations). BEST (C-657/11, operative part): the use of a domain name and of
  metatags is advertising; the mere registration of a domain name is not.
* Art. 2(b): misleading advertising deceives or is likely to deceive the persons addressed or
  reached and, because of that, is likely to affect their economic behaviour or injures or is
  likely to injure a competitor.
* Art. 2(c): comparative advertising identifies, explicitly or by implication, a competitor or
  its goods or services. De Landtsheer (C-381/05, points 1 to 3): a reference to a type of
  product suffices if the competitor or its goods can be identified; the competitive relationship
  depends on the goods or services offered; advertising that identifies no competitor is outside
  Art. 4. Check24 (C-697/23, operative part): a comparison service that does not itself offer the
  goods or services compared is not a competitor, even when it acts as an intermediary.
* Art. 2(d) and (e): trader (including anyone acting in the name or on behalf of a trader) and
  code owner.
* Art. 3: the factors of the assessment (characteristics, price and conditions of supply,
  nature, attributes and rights of the advertiser); the list is not exhaustive ("all its
  features").
* Art. 4(a) to (h): the eight conditions, cumulative (recital 11; L'Oréal, C-487/07, para. 67).
  Point (a) refers to Arts. 2(b), 3 and 8(1) of this Directive and to Arts. 6 and 7 of Directive
  2005/29/EC, reused from `EuLaw.Consumer.UnfairCommercialPractices` (Carrefour, C-562/15,
  operative part, read with Art. 7(1) to (3) of Directive 2005/29). Lidl (C-159/09, operative
  part): products meet the same needs if they are sufficiently interchangeable; verifiability
  requires that the goods compared can be identified from the advertisement. Toshiba
  (C-112/99, operative part): OEM numbers may be a comparison of material, relevant, verifiable
  and representative features, and take unfair advantage of the reputation of distinguishing
  marks only if they create an association in the minds of the persons addressed. Pippig
  (C-44/01, operative part, points 2 to 5): omission of a better-known brand may be misleading;
  different distribution channels and a test purchase before the advertiser's offer starts are
  not obstacles; a price comparison does not discredit because of the size of the price
  difference or the number of comparisons; the competitor's logo and shop front may be shown.
  De Landtsheer (point 4): for products without designation of origin, a comparison with
  products with designation of origin is not impermissible. L'Oréal (point 3): presenting a
  product as an imitation of a product bearing a well-known trade mark breaches point (g), and
  the advantage so gained is an unfair advantage under point (f).
* Art. 4 and trade marks: O2 (C-533/06, operative part, point 1): the proprietor cannot prevent
  the use of its sign in comparative advertising that meets all the conditions; where the
  conditions of likelihood of confusion are met, the advertisement cannot meet the
  no-confusion condition (now point (h)). L'Oréal (point 2): the proprietor of a mark used in
  double identity can prevent its use in comparative advertising that does not meet all the
  conditions. Infringement is reused from `EuLaw.IP.TradeMark`.
* Art. 5(1) and (2): adequate and effective means; legal action or an administrative
  complaint, at the choice of the Member State; optional joint actions and actions against a
  code owner whose code promotes non-compliance; optional prior recourse to other means.
* Art. 5(3): cessation or, where publication is imminent, prohibition, without proof of loss,
  intention or negligence, under an accelerated procedure. Posteshop (C-52/13, operative part):
  misleading advertising and unlawful comparative advertising are two independent
  infringements.
* Art. 5(4): optional publication of the final cessation decision and of a corrective
  statement. Art. 5(5) and (6): requirements on administrative authorities.
* Art. 6: self-regulatory control only in addition to court or administrative proceedings.
* Art. 7: the advertiser may be required to furnish evidence of the accuracy of factual claims
  (in a short period for comparative advertising); claims are then treated as inaccurate if the
  evidence is not furnished or is insufficient.
* Art. 8(1): minimum harmonisation for misleading advertising (more extensive national
  protection allowed), but not for comparative advertising as far as the comparison is
  concerned: exhaustive harmonisation (Pippig, point 1; Carrefour, para. 20). Art. 8(2) to (4):
  Union rules on specific products or media, national advertising bans on certain goods or
  services (limited to the media covered) and bans or limits on comparisons for professional
  services.
* Art. 10 and Annex I, Part B: repeal of Directive 84/450 and the transposition time limits of
  the repealed Directives (1 October 1986, 23 April 2000, 12 June 2007, application of
  Directive 2005/29 from 12 December 2007).
* Art. 11: entry into force on 12 December 2007, the date of application of Directive 2005/29.

Not modelled: Art. 9 (communication of national provisions to the Commission) and Art. 12
(addressees).

## Assumptions

* Evaluative findings (deception, effect on economic behaviour, injury to a competitor,
  substitutability, objectivity, discrediting, unfair advantage, confusion, appropriateness of an
  evidence request) are Boolean inputs for the national court.
* Art. 4(c): every feature compared must be material, relevant, verifiable and representative,
  and at least one feature must be compared.
* Art. 4(e): the condition is anchored on the advertised product; following De Landtsheer,
  point 4, an advertised product without designation of origin may be compared with products
  with one. A product with designation of origin must be compared only with products with the
  same designation.
* Art. 4(a): the Directive 2005/29 test applies where the advertising reaches consumers; the
  version of that Directive is an input.
* Art. 8(2): where a Union rule on specific products or a media restriction applies, the
  national measure is treated as compatible with this Directive (its compatibility is a matter
  for that other rule).
* Art. 8(3) and (4): where a permitted ban applies, the Member State may prohibit more
  comparative advertising than Art. 4, but not less.
-/

namespace EuLaw.Consumer.MisleadingAdvertising

open EuLaw.Time

/-! ## Dates: Arts. 10 and 11, Annex I -/

/-- Art. 12, closing words: adopted at Strasbourg on 12 December 2006. -/
def adoption : Date := ⟨2006, 12, 12⟩

/-- Art. 11: publication in OJ L 376 of 27 December 2006, p. 21, before entry into force. -/
def published : Date := ⟨2006, 12, 27⟩

/-- Art. 11: the Directive enters into force on 12 December 2007. -/
def entryIntoForce : Date := ⟨2007, 12, 12⟩

/-- Art. 11: entry into force coincides with the date of application of Directive 2005/29
    (Annex I, Part B), which restricted Directive 84/450 to the protection of traders. -/
theorem entryIntoForce_eq_ucpd_application :
    entryIntoForce = UnfairCommercialPractices.applicationDate := rfl

/-- Art. 11: entry into force comes after publication. -/
theorem published_before_entryIntoForce : published < entryIntoForce := by decide

/-- Art. 10 and Annex I, Part A: the repealed Directive and its amending acts. -/
inductive RepealedAct where
  /-- Council Directive 84/450/EEC. -/
  | dir84_450
  /-- Directive 97/55/EC, which added comparative advertising. -/
  | dir97_55
  /-- Directive 2005/29/EC, Article 14 only. -/
  | dir2005_29
  deriving DecidableEq, Repr

/-- Art. 10 and Annex I, Part B: time limit for transposition of each repealed act. -/
def RepealedAct.transpositionDeadline : RepealedAct → Date
  | .dir84_450 => ⟨1986, 10, 1⟩
  | .dir97_55 => ⟨2000, 4, 23⟩
  | .dir2005_29 => ⟨2007, 6, 12⟩

/-- Art. 10 and Annex I, Part B: date of application, given only for Directive 2005/29. -/
def RepealedAct.applicationDate : RepealedAct → Option Date
  | .dir2005_29 => some ⟨2007, 12, 12⟩
  | _ => none

/-- Art. 10: the repeal is without prejudice to the transposition time limits of Annex I,
    Part B, which all precede the entry into force of this Directive. -/
theorem deadlines_before_entryIntoForce (r : RepealedAct) :
    r.transpositionDeadline < entryIntoForce := by
  cases r <;> decide

/-! ## Purpose: Art. 1 -/

/-- Art. 1: the two objectives of the Directive (Posteshop, C-52/13, para. 22). -/
inductive Objective where
  /-- Protection of traders against misleading advertising and its unfair consequences. -/
  | protectTradersAgainstMisleading
  /-- The conditions under which comparative advertising is permitted. -/
  | conditionsForComparison
  deriving DecidableEq, Repr

/-! ## Definitions: Art. 2 -/

/-- Art. 2(a): the form of a representation. The form is free ("in any form"); BEST
    (C-657/11) is the authority for the three online forms. -/
inductive Form where
  | print
  | broadcast
  | website
  /-- Use of a domain name (advertising, BEST, operative part). -/
  | domainNameUse
  /-- Use of metatags in a website's metadata (advertising, BEST, operative part). -/
  | metatags
  /-- Mere registration of a domain name: a purely formal act, not a representation (BEST,
      paras. 42 and 43 and operative part). -/
  | domainNameRegistration
  | other
  deriving DecidableEq, Repr

/-- Art. 2(a), as read in BEST (C-657/11): whether the form is a representation at all. -/
def Form.isRepresentation : Form → Bool
  | .domainNameRegistration => false
  | _ => true

/-- Art. 2(a): the facts of a possible advertisement. -/
structure Representation where
  form : Form := .print
  /-- Made in connection with a trade, business, craft or profession. -/
  tradeConnection : Bool := true
  /-- Made in order to promote the supply of goods or services, including immovable property,
      rights and obligations. -/
  promotesSupply : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(a): advertising. -/
def Representation.isAdvertising (r : Representation) : Bool :=
  r.form.isRepresentation && r.tradeConnection && r.promotesSupply

/-- Art. 2(d): a person acting for purposes relating to a trade, craft, business or profession,
    or anyone acting in the name of or on behalf of a trader. -/
structure Person where
  actsForTrade : Bool
  actsOnBehalfOfTrader : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(d): trader. -/
def Person.isTrader (p : Person) : Bool := p.actsForTrade || p.actsOnBehalfOfTrader

/-- Art. 2(e): an entity (including a trader or group of traders) responsible for formulating and
    revising a code of conduct or for monitoring compliance with it. -/
def isCodeOwner (formulatesOrRevises monitorsCompliance : Bool) : Bool :=
  formulatesOrRevises || monitorsCompliance

/-- Art. 3(a): characteristics of goods or services. -/
inductive Characteristic where
  | availability
  | nature
  | execution
  | composition
  | methodOfManufacture
  | dateOfManufacture
  | fitnessForPurpose
  | uses
  | quantity
  | specification
  | geographicalOrigin
  | commercialOrigin
  | expectedResults
  | testResults
  deriving DecidableEq, Repr

/-- Art. 3(a) to (c): the information on which the assessment focuses. -/
inductive Factor where
  /-- Art. 3(a). -/
  | characteristic (c : Characteristic)
  /-- Art. 3(b): the price or the manner in which it is calculated. -/
  | price
  /-- Art. 3(b): the conditions on which goods are supplied or services provided. -/
  | supplyConditions
  /-- Art. 3(c): identity and assets of the advertiser. -/
  | advertiserIdentityOrAssets
  /-- Art. 3(c): qualifications of the advertiser. -/
  | qualifications
  /-- Art. 3(c): ownership of industrial, commercial or intellectual property rights. -/
  | propertyRights
  /-- Art. 3(c): awards and distinctions. -/
  | awards
  deriving DecidableEq, Repr

/-- Arts. 2(b) and 3: the findings of the assessment of whether advertising is misleading. -/
structure Assessment where
  /-- Art. 3: listed information found to deceive or be likely to deceive. -/
  deceptiveOn : List Factor := []
  /-- Arts. 2(b) and 3: another feature, including the presentation, deceives ("all its
      features"). -/
  otherFeatureDeceives : Bool := false
  /-- Art. 2(b): by reason of its deceptive nature, likely to affect the economic behaviour of
      the persons addressed or reached. -/
  affectsBehaviour : Bool := false
  /-- Art. 2(b): for those reasons, injures or is likely to injure a competitor. -/
  injuresCompetitor : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 2(b) and 3: the advertising deceives or is likely to deceive. -/
def Assessment.deceives (a : Assessment) : Bool :=
  !a.deceptiveOn.isEmpty || a.otherFeatureDeceives

/-- Art. 2(b): misleading advertising. -/
def Assessment.misleading (a : Assessment) : Bool :=
  a.deceives && (a.affectsBehaviour || a.injuresCompetitor)

/-- Art. 2(b): deception alone is not enough; an effect on behaviour or a competitor is needed. -/
theorem deception_alone_not_misleading :
    ({ otherFeatureDeceives := true } : Assessment).misleading = false := rfl

/-- Art. 2(b): no misleading advertising without deception. -/
theorem misleading_requires_deception (a : Assessment) (h : a.misleading = true) :
    a.deceives = true := by
  simp only [Assessment.misleading, Bool.and_eq_true] at h
  exact h.1

/-- Art. 2(b): injury to a competitor suffices, even without an effect on the addressees. -/
theorem competitor_injury_suffices (a : Assessment) (hd : a.deceives = true)
    (hi : a.injuresCompetitor = true) : a.misleading = true := by
  simp [Assessment.misleading, hd, hi]

/-- Art. 3: a further deceptive factor never makes misleading advertising lawful. -/
theorem misleading_mono_factor (a : Assessment) (f : Factor) (h : a.misleading = true) :
    ({ a with deceptiveOn := f :: a.deceptiveOn } : Assessment).misleading = true := by
  simp only [Assessment.misleading, Assessment.deceives, Bool.and_eq_true] at h ⊢
  exact ⟨by simp, h.2⟩

/-- Art. 3 ("all its features"): the listed factors are not exhaustive. -/
theorem factors_not_exhaustive :
    ({ otherFeatureDeceives := true, affectsBehaviour := true } : Assessment).misleading = true ∧
    ({ otherFeatureDeceives := true, affectsBehaviour := true } : Assessment).deceptiveOn = [] :=
  ⟨rfl, rfl⟩

/-- Art. 2(c): the facts on the identification of a competitor. -/
structure Identification where
  /-- The advertisement identifies, explicitly or by implication, an undertaking or its goods or
      services; a reference to a type of product suffices if they can be identified (De
      Landtsheer, C-381/05, point 1). -/
  identifiesUndertakingOrGoods : Bool := true
  /-- The identified undertaking is a competitor: the goods or services offered by the
      advertiser and by it are to some extent substitutable (De Landtsheer, point 2; Check24,
      C-697/23, paras. 30 to 33). A comparison service that does not itself offer the goods or
      services compared is not a competitor (Check24, operative part). -/
  competitor : Bool := true
  /-- Whether the identification is explicit; irrelevant under Art. 2(c). -/
  explicit : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(c): comparative advertising. -/
def Identification.isComparative (i : Identification) : Bool :=
  i.identifiesUndertakingOrGoods && i.competitor

/-- Art. 2(c): explicit and implicit identification are treated alike. -/
theorem implicit_identification_suffices (i : Identification) :
    ({ i with explicit := false } : Identification).isComparative = i.isComparative := rfl

/-! ## Comparative advertising: Art. 4 -/

/-- Art. 4(a): the facts needed for the test of Arts. 6 and 7 of Directive 2005/29/EC where the
    advertising reaches consumers. -/
structure UcpdFacts where
  version : UnfairCommercialPractices.Version
  action : UnfairCommercialPractices.Action := {}
  communication : UnfairCommercialPractices.Communication := {}
  omission : UnfairCommercialPractices.Omission := {}
  effect : UnfairCommercialPractices.Effect := {}
  deriving Repr

/-- Art. 4(a): misleading action (Art. 6) or misleading omission (Art. 7) of Directive
    2005/29/EC (Carrefour, C-562/15, operative part). -/
def UcpdFacts.misleading (f : UcpdFacts) : Bool :=
  UnfairCommercialPractices.misleadingAction f.version f.action f.effect
    || UnfairCommercialPractices.misleadingOmission f.version f.communication f.omission f.effect

/-- Art. 4(c): a feature of the goods or services compared, which may be the price. -/
structure Feature where
  material : Bool := true
  relevant : Bool := true
  /-- Verifiable; for a price comparison of selections of goods, the goods must be
      identifiable from the advertisement (Lidl, C-159/09, operative part). -/
  verifiable : Bool := true
  representative : Bool := true
  isPrice : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(c): a material, relevant, verifiable and representative feature. -/
def Feature.qualifies (f : Feature) : Bool :=
  f.material && f.relevant && f.verifiable && f.representative

/-- Art. 4: the facts of a comparison. The default values describe a lawful comparison. -/
structure Comparison where
  /-- Art. 4(a), with Arts. 2(b), 3 and 8(1): the test of this Directive. -/
  misleadingTest : Assessment := {}
  /-- Art. 4(a): the test of Arts. 6 and 7 of Directive 2005/29/EC, where it applies. -/
  ucpd : Option UcpdFacts := none
  /-- Art. 4(b): the goods or services meet the same needs or are intended for the same purpose
      (sufficient interchangeability, Lidl, C-159/09). -/
  sameNeeds : Bool := true
  /-- Art. 4(c): the comparison is objective. -/
  objective : Bool := true
  /-- Art. 4(c): the features compared. -/
  features : List Feature := [{ isPrice := true }]
  /-- Art. 4(d): the advertisement discredits or denigrates the trade marks, trade names, other
      distinguishing marks, goods, services, activities or circumstances of a competitor. -/
  discredits : Bool := false
  /-- Art. 4(e): designation of origin of the advertised product, if any. -/
  advertisedDesignation : Option String := none
  /-- Art. 4(e): designations of origin of the products compared with it. -/
  comparedDesignations : List (Option String) := []
  /-- Art. 4(f): finding that the advertisement takes unfair advantage of the reputation of a
      competitor's trade mark, trade name or other distinguishing mark, or of the designation of
      origin of competing products (for OEM numbers, only where an association is created,
      Toshiba, C-112/99, point 2). -/
  unfairAdvantage : Bool := false
  /-- Art. 4(g): goods or services presented, explicitly or implicitly, as imitations or
      replicas of goods or services bearing a protected trade mark or trade name (L'Oréal,
      C-487/07, point 3). -/
  presentsAsImitation : Bool := false
  /-- Art. 4(h): finding of confusion among traders between the advertiser and a competitor or
      between their marks, names, goods or services. -/
  confusion : Bool := false
  /-- Art. 4(h) as read in O2 (C-533/06, point 1): the use of a sign compared with the
      competitor's mark. -/
  markConflict : Option IP.TradeMark.Conflict := none
  /-- Not a condition: the products compared may come from different distribution channels
      (Pippig, C-44/01, point 3). -/
  sameDistributionChannel : Bool := true
  /-- Not a condition: a test purchase before the advertiser's own offer starts (Pippig,
      point 4). -/
  testPurchaseBeforeOffer : Bool := false
  /-- Not discrediting in itself: the competitor's logo and shop front are reproduced (Pippig,
      point 5). -/
  showsLogoOrShopFront : Bool := false
  deriving Repr

/-- Art. 4(a) to (h): the eight conditions. -/
inductive Condition where
  /-- Art. 4(a). -/
  | notMisleading
  /-- Art. 4(b). -/
  | sameNeeds
  /-- Art. 4(c). -/
  | objectiveComparison
  /-- Art. 4(d). -/
  | noDiscredit
  /-- Art. 4(e). -/
  | sameDesignation
  /-- Art. 4(f). -/
  | noUnfairAdvantage
  /-- Art. 4(g). -/
  | noImitation
  /-- Art. 4(h). -/
  | noConfusionAmongTraders
  deriving DecidableEq, Repr

/-- Art. 4: the letter of each condition. -/
def Condition.letter : Condition → Char
  | .notMisleading => 'a'
  | .sameNeeds => 'b'
  | .objectiveComparison => 'c'
  | .noDiscredit => 'd'
  | .sameDesignation => 'e'
  | .noUnfairAdvantage => 'f'
  | .noImitation => 'g'
  | .noConfusionAmongTraders => 'h'

/-- Art. 10 and Annex II: the condition of Art. 4 corresponding to a letter of Art. 3a(1) of
    Directive 84/450 as amended by Directive 97/55, used in the case-law before 2008 (quoted in
    O2, C-533/06, para. 9: (d) confusion, (e) discredit, (g) unfair advantage, (h) imitation;
    (b), (c) and (f) as applied in Lidl, C-159/09, and De Landtsheer, C-381/05). -/
def Condition.ofOld : Char → Option Condition
  | 'a' => some .notMisleading
  | 'b' => some .sameNeeds
  | 'c' => some .objectiveComparison
  | 'd' => some .noConfusionAmongTraders
  | 'e' => some .noDiscredit
  | 'f' => some .sameDesignation
  | 'g' => some .noUnfairAdvantage
  | 'h' => some .noImitation
  | _ => none

/-- Art. 4: the conditions in the order of the text. -/
def allConditions : List Condition :=
  [.notMisleading, .sameNeeds, .objectiveComparison, .noDiscredit, .sameDesignation,
    .noUnfairAdvantage, .noImitation, .noConfusionAmongTraders]

/-- Helper for Art. 4: every condition is listed. -/
theorem mem_allConditions (c : Condition) : c ∈ allConditions := by
  cases c <;> simp [allConditions]

/-- Art. 4(e): the designation of origin condition. -/
def designationOk (x : Comparison) : Bool :=
  match x.advertisedDesignation with
  | none => true
  | some d => x.comparedDesignations.all (· == some d)

/-- Art. 4(a) to (h): whether a comparison meets a condition. -/
def Condition.holds : Condition → Comparison → Bool
  | .notMisleading, x => !x.misleadingTest.misleading && !(x.ucpd.any UcpdFacts.misleading)
  | .sameNeeds, x => x.sameNeeds
  | .objectiveComparison, x =>
      x.objective && !x.features.isEmpty && x.features.all Feature.qualifies
  | .noDiscredit, x => !x.discredits
  | .sameDesignation, x => designationOk x
  | .noUnfairAdvantage, x => !x.unfairAdvantage && !x.presentsAsImitation
  | .noImitation, x => !x.presentsAsImitation
  | .noConfusionAmongTraders, x =>
      !x.confusion && !(x.markConflict.any IP.TradeMark.Conflict.confusion)

/-- Art. 4: the conditions a comparison fails. -/
def failures (x : Comparison) : List Condition :=
  allConditions.filter (fun c => !c.holds x)

/-- Art. 4: comparative advertising is permitted, as far as the comparison is concerned, when all
    the conditions are met (cumulative conditions, recital 11). -/
def permitted (x : Comparison) : Bool := allConditions.all (fun c => c.holds x)

/-- Art. 4: permitted if and only if every condition holds. -/
theorem permitted_iff (x : Comparison) :
    permitted x = true ↔ ∀ c : Condition, c.holds x = true := by
  unfold permitted
  rw [List.all_eq_true]
  exact ⟨fun h c => h c (mem_allConditions c), fun h c _ => h c⟩

/-- Art. 4: failing any single condition makes the comparison not permitted. -/
theorem not_permitted_of_fails (x : Comparison) (c : Condition) (h : c.holds x = false) :
    permitted x = false := by
  cases hp : permitted x
  · rfl
  · rw [(permitted_iff x).1 hp c] at h
    exact absurd h (by decide)

/-- Art. 4: permitted if and only if no condition fails. -/
theorem permitted_iff_no_failures (x : Comparison) : permitted x = true ↔ failures x = [] := by
  unfold permitted failures
  rw [List.all_eq_true, List.filter_eq_nil_iff]
  constructor
  · intro h c hc
    simp [h c hc]
  · intro h c hc
    have := h c hc
    simpa using this

/-- Art. 4: the default comparison (one material, relevant, verifiable and representative price
    feature, no finding against it) is permitted: the conditions are not vacuous. -/
theorem default_permitted : permitted ({} : Comparison) = true := by decide

/-- Art. 4(e): an advertised product without designation of origin may be compared with products
    with designation of origin (De Landtsheer, C-381/05, point 4). -/
theorem no_designation_any_comparison (l : List (Option String)) :
    designationOk { advertisedDesignation := none, comparedDesignations := l } = true := rfl

/-- Art. 4(f) and (g), as read in L'Oréal (C-487/07, point 3): presenting a product as an
    imitation also takes unfair advantage of the reputation of the mark. -/
theorem imitation_fails_f_and_g (x : Comparison) (h : x.presentsAsImitation = true) :
    Condition.noImitation.holds x = false ∧ Condition.noUnfairAdvantage.holds x = false := by
  simp [Condition.holds, h]

/-- Art. 4(h), as read in O2 (C-533/06, point 1, second paragraph): where the use of the sign
    meets the conditions of likelihood of confusion, the comparison is not permitted. -/
theorem markConfusion_not_permitted (x : Comparison) (c : IP.TradeMark.Conflict)
    (hx : x.markConflict = some c) (hc : c.confusion = true) : permitted x = false := by
  apply not_permitted_of_fails x .noConfusionAmongTraders
  simp [Condition.holds, hx, hc]

/-- Art. 4 as read in Pippig (C-44/01, points 3 to 5): different distribution channels, a test
    purchase before the offer starts and the reproduction of the competitor's logo and shop front
    are not conditions. -/
theorem pippig_not_conditions (x : Comparison) (a b c : Bool) :
    permitted
      { x with
        sameDistributionChannel := a
        testPurchaseBeforeOffer := b
        showsLogoOrShopFront := c } = permitted x := rfl

/-- Helper for Art. 4: a comparison failing only the given condition (for point (g), also point
    (f), by `imitation_fails_f_and_g`). -/
def failOnly : Condition → Comparison
  | .notMisleading => { misleadingTest := { deceptiveOn := [.price], affectsBehaviour := true } }
  | .sameNeeds => { sameNeeds := false }
  | .objectiveComparison => { features := [{ verifiable := false }] }
  | .noDiscredit => { discredits := true }
  | .sameDesignation =>
      { advertisedDesignation := some "Champagne", comparedDesignations := [some "Cava"] }
  | .noUnfairAdvantage => { unfairAdvantage := true }
  | .noImitation => { presentsAsImitation := true }
  | .noConfusionAmongTraders => { confusion := true }

/-- Art. 4: each condition except point (g) can fail on its own, so none of them is redundant;
    a comparison failing point (g) also fails point (f) (L'Oréal, C-487/07, point 3). -/
theorem conditions_independent (c : Condition) :
    failures (failOnly c) =
      if c = .noImitation then [.noUnfairAdvantage, .noImitation] else [c] := by
  cases c <;> decide

/-- Art. 4: failing any one condition makes the comparison unlawful, for each of the eight
    conditions (non-vacuity of `not_permitted_of_fails`). -/
theorem each_failure_unlawful (c : Condition) : permitted (failOnly c) = false :=
  not_permitted_of_fails _ c (by cases c <;> decide)

/-! ## Advertisements and infringements: Arts. 2, 4 and 5 -/

/-- Arts. 2 and 4: an advertisement and the findings on it. -/
structure Advert where
  representation : Representation := {}
  identification : Identification := {}
  comparison : Comparison := {}
  deriving Repr

/-- Art. 2(c): the advertisement is comparative advertising. -/
def Advert.isComparative (a : Advert) : Bool :=
  a.representation.isAdvertising && a.identification.isComparative

/-- Art. 2(b): the advertisement is misleading advertising. -/
def Advert.misleading (a : Advert) : Bool :=
  a.representation.isAdvertising && a.comparison.misleadingTest.misleading

/-- Art. 4: unlawful comparative advertising. Advertising that identifies no competitor is not
    assessed under Art. 4 (De Landtsheer, C-381/05, point 3; Check24, C-697/23). -/
def Advert.unlawfulComparative (a : Advert) : Bool :=
  a.isComparative && !permitted a.comparison

/-- Art. 5(3)(a): an infringement under the Directive, misleading advertising or unlawful
    comparative advertising, two independent infringements (Posteshop, C-52/13). -/
def Advert.infringes (a : Advert) : Bool := a.misleading || a.unlawfulComparative

/-- Art. 4: a comparative advertisement failing any condition is unlawful. -/
theorem fails_any_unlawful (a : Advert) (hc : a.isComparative = true) (c : Condition)
    (h : c.holds a.comparison = false) : a.unlawfulComparative = true := by
  simp [Advert.unlawfulComparative, hc, not_permitted_of_fails _ c h]

/-- Posteshop (C-52/13): misleading advertising is an infringement even if it is not comparative
    advertising. -/
theorem misleading_infringes_without_comparison (a : Advert) (h : a.misleading = true) :
    a.infringes = true := by
  simp [Advert.infringes, h]

/-- Check24 (C-697/23): a comparison by an undertaking that is not a competitor is not
    comparative advertising and cannot be unlawful under Art. 4. -/
theorem noncompetitor_not_comparative (a : Advert) (h : a.identification.competitor = false) :
    a.unlawfulComparative = false := by
  simp [Advert.unlawfulComparative, Advert.isComparative, Identification.isComparative, h]

/-- BEST (C-657/11): the mere registration of a domain name is not advertising, so it is neither
    misleading nor comparative advertising. -/
theorem registration_no_infringement (a : Advert)
    (h : a.representation.form = .domainNameRegistration) : a.infringes = false := by
  simp [Advert.infringes, Advert.misleading, Advert.unlawfulComparative, Advert.isComparative,
    Representation.isAdvertising, Form.isRepresentation, h]

/-! ## Trade marks: Art. 4 and recitals 13 to 15 -/

/-- Art. 4 with recitals 13 to 15, as read in O2 (C-533/06, point 1) and L'Oréal (C-487/07,
    point 2): the proprietor of a mark can prevent its use in an advertisement only if the use
    infringes and the advertisement is not comparative advertising permitted under Art. 4. -/
def proprietorCanPrevent (a : Advert) (f : IP.TradeMark.Infringement) : Bool :=
  f.infringes && !(a.isComparative && permitted a.comparison)

/-- O2 (C-533/06, point 1, first paragraph): a comparative advertisement meeting all the
    conditions cannot be prevented by the proprietor. -/
theorem permitted_comparison_shields (a : Advert) (f : IP.TradeMark.Infringement)
    (hc : a.isComparative = true) (hp : permitted a.comparison = true) :
    proprietorCanPrevent a f = false := by
  simp [proprietorCanPrevent, hc, hp]

/-- L'Oréal (C-487/07, point 2): double identity use in comparative advertising failing a
    condition can be prevented. -/
theorem doubleIdentity_unlawful_comparison (a : Advert) (f : IP.TradeMark.Infringement)
    (hf : f.infringes = true) (hp : permitted a.comparison = false) :
    proprietorCanPrevent a f = true := by
  simp [proprietorCanPrevent, hf, hp]

/-! ## Enforcement: Arts. 5 and 6 -/

/-- Art. 5(3): the order available against an infringement, reusing the orders of Art. 11(2) of
    Directive 2005/29: cessation of published advertising, prohibition of imminent publication,
    even without proof of actual loss or damage or of intention or negligence. -/
def orderAvailable (a : Advert) (published imminent lossProved faultProved : Bool) :
    Option UnfairCommercialPractices.Order :=
  UnfairCommercialPractices.orderAvailable a.infringes published imminent lossProved faultProved

/-- Art. 5(3), second subparagraph: proof of loss, intention or negligence is irrelevant. -/
theorem order_without_proof (a : Advert) (p i l f l' f' : Bool) :
    orderAvailable a p i l f = orderAvailable a p i l' f' := rfl

/-- Art. 5(3)(a): published misleading advertising can be stopped by a cessation order. -/
theorem cessation_of_misleading (a : Advert) (h : a.misleading = true) :
    orderAvailable a true false false false = some .cessation := by
  simp [orderAvailable, UnfairCommercialPractices.orderAvailable, Advert.infringes, h]

/-- Art. 5(3)(b): unlawful comparative advertising not yet published but imminent can be
    prohibited. -/
theorem prohibition_of_imminent (a : Advert) (h : a.unlawfulComparative = true) :
    orderAvailable a false true false false = some .prohibition := by
  simp [orderAvailable, UnfairCommercialPractices.orderAvailable, Advert.infringes, h]

/-- Art. 5(3): lawful advertising cannot be stopped. -/
theorem no_order_without_infringement (a : Advert) (h : a.infringes = false) (p i l f : Bool) :
    orderAvailable a p i l f = none := by
  simp [orderAvailable, UnfairCommercialPractices.orderAvailable, h]

/-- Art. 5(1), (3), (5) and (6): the enforcement system of a Member State. -/
structure Enforcement where
  /-- Art. 5(1)(a): legal action. -/
  courtAction : Bool
  /-- Art. 5(1)(b): complaint to an administrative authority. -/
  adminComplaint : Bool
  /-- Art. 5(1): standing of persons or organisations with a legitimate interest under national
      law, including competitors. -/
  standingForLegitimateInterest : Bool := true
  /-- Art. 5(3)(a) and (b): cessation and prohibition orders. -/
  cessationAndProhibition : Bool := true
  /-- Art. 5(3), second subparagraph: proof of loss, intention or negligence is demanded. -/
  requiresProofOfLossOrFault : Bool := false
  /-- Art. 5(3), third subparagraph: accelerated procedure, interim or definitive. -/
  acceleratedProcedure : Bool := true
  /-- Art. 5(5)(a) to (c): impartial composition, powers to enforce decisions on complaints,
      reasons normally given. -/
  adminImpartial : Bool := true
  adminEnforcementPowers : Bool := true
  adminNormallyReasons : Bool := true
  /-- Art. 5(6): the powers of Art. 5(3) and (4) are exercised exclusively by an administrative
      authority. -/
  adminExclusive : Bool := false
  /-- Art. 5(6): reasons always given, and judicial review of improper exercise or failure to
      exercise the powers. -/
  adminAlwaysReasons : Bool := false
  judicialReview : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(1), (3), (5) and (6): the system complies with the Directive. The choice between court
    and administrative routes is the Member State's (Art. 5(2), first subparagraph). -/
def Enforcement.compliant (e : Enforcement) : Bool :=
  (e.courtAction || e.adminComplaint) && e.standingForLegitimateInterest
    && e.cessationAndProhibition && !e.requiresProofOfLossOrFault && e.acceleratedProcedure
    && (!e.adminComplaint || (e.adminImpartial && e.adminEnforcementPowers && e.adminNormallyReasons))
    && (!e.adminExclusive || (e.adminAlwaysReasons && e.judicialReview))

/-- Art. 5(1) and (2): either route alone is enough. -/
theorem either_route_suffices :
    ({ courtAction := true, adminComplaint := false } : Enforcement).compliant = true ∧
    ({ courtAction := false, adminComplaint := true } : Enforcement).compliant = true :=
  ⟨rfl, rfl⟩

/-- Art. 5(6): an exclusive administrative system without judicial review does not comply. -/
theorem exclusive_admin_needs_review (e : Enforcement) (hx : e.adminExclusive = true)
    (hr : e.judicialReview = false) : e.compliant = false := by
  simp [Enforcement.compliant, hx, hr]

/-- Art. 5(2), second subparagraph: the options of the Member State. -/
structure NationalOptions where
  /-- Art. 5(2), first subparagraph: prior recourse to other established means. -/
  priorRecourseRequired : Bool := false
  /-- Art. 5(2)(a): actions jointly against several traders of the same economic sector. -/
  jointActions : Bool := false
  /-- Art. 5(2)(b): actions against a code owner. -/
  actionsAgainstCodeOwner : Bool := false
  /-- Art. 5(4): publication of the decision and of a corrective statement. -/
  correctiveMeasures : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2)(b): an action against a code owner only if the Member State allows it and the code
    promotes non-compliance with legal requirements. -/
def actionAgainstCodeOwner (o : NationalOptions) (codePromotesNonCompliance : Bool) : Bool :=
  o.actionsAgainstCodeOwner && codePromotesNonCompliance

/-- Art. 5(4)(a) and (b): measures to eliminate continuing effects. -/
inductive Corrective where
  /-- Art. 5(4)(a): publication of the decision in full or in part. -/
  | publishDecision
  /-- Art. 5(4)(b): publication of a corrective statement in addition. -/
  | correctiveStatement
  deriving DecidableEq, Repr

/-- Art. 5(4): corrective measures, only where the Member State provides for them and cessation
    was ordered by a final decision. -/
def correctiveMeasures (o : NationalOptions) (finalCessationDecision : Bool) : List Corrective :=
  if o.correctiveMeasures && finalCessationDecision then [.publishDecision, .correctiveStatement]
  else []

/-- Art. 5(4): no corrective statement without a final cessation decision. -/
theorem corrective_needs_final_decision (o : NationalOptions) :
    correctiveMeasures o false = [] := by
  simp [correctiveMeasures]

/-- Arts. 5(2) and 6: court or administrative proceedings stay open; prior recourse to a
    self-regulatory body may be required (reusing Art. 10 of Directive 2005/29). -/
def judicialRecourseOpen (o : NationalOptions) (usedSelfRegulatoryBody : Bool) : Bool :=
  UnfairCommercialPractices.judicialRecourseOpen o.priorRecourseRequired usedSelfRegulatoryBody

/-- Art. 6: voluntary control by self-regulatory bodies is allowed only in addition to court or
    administrative proceedings. -/
def selfRegulationCompatible (additionalToProceedings : Bool) : Bool := additionalToProceedings

/-! ## Burden of proof: Art. 7 -/

/-- Art. 7: a request for evidence of the accuracy of factual claims. -/
structure EvidenceRequest where
  /-- Art. 7(a): appropriate in the circumstances, taking into account the legitimate interest of
      the advertiser and of any other party. -/
  appropriate : Bool
  /-- Art. 7(a): the advertising is comparative advertising. -/
  comparative : Bool := false
  /-- Art. 7(a): the period allowed is short. -/
  shortPeriod : Bool := false
  /-- Art. 7(b): the evidence is furnished. -/
  furnished : Bool := false
  /-- Art. 7(b): the authority deems it sufficient. -/
  sufficient : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(a): the evidence may be demanded only where appropriate; for comparative advertising
    the period must be short. -/
def EvidenceRequest.valid (r : EvidenceRequest) : Bool :=
  r.appropriate && (!r.comparative || r.shortPeriod)

/-- Art. 7(b): the factual claims are treated as inaccurate (reusing Art. 12(b) of Directive
    2005/29). -/
def EvidenceRequest.treatedInaccurate (r : EvidenceRequest) : Bool :=
  UnfairCommercialPractices.claimTreatedInaccurate r.valid r.furnished r.sufficient

/-- Art. 7 and recital 19: without a valid request the burden of proof stays with national law;
    no claim is treated as inaccurate. -/
theorem no_inference_without_request (r : EvidenceRequest) (h : r.valid = false) :
    r.treatedInaccurate = false := by
  simp [EvidenceRequest.treatedInaccurate, UnfairCommercialPractices.claimTreatedInaccurate, h]

/-- Art. 7(b): sufficient evidence furnished defeats the inference. -/
theorem sufficient_evidence_defeats (r : EvidenceRequest) (hf : r.furnished = true)
    (hs : r.sufficient = true) : r.treatedInaccurate = false := by
  simp [EvidenceRequest.treatedInaccurate, UnfairCommercialPractices.claimTreatedInaccurate, hf,
    hs]

/-- Art. 7(a): for comparative advertising a request with a period that is not short is not
    valid. -/
theorem comparative_needs_short_period (r : EvidenceRequest) (hc : r.comparative = true)
    (hs : r.shortPeriod = false) : r.valid = false := by
  simp [EvidenceRequest.valid, hc, hs]

/-! ## Level of harmonisation: Art. 8 -/

/-- Art. 8(1): the two matters regulated. -/
inductive Matter where
  /-- Misleading advertising. -/
  | misleading
  /-- Comparative advertising as far as the comparison is concerned. -/
  | comparison
  deriving DecidableEq, Repr

/-- Art. 8(1): the level of harmonisation. -/
inductive Level where
  /-- More extensive national protection is allowed. -/
  | minimum
  /-- Exhaustive: lawfulness is assessed solely under the Union criteria. -/
  | full
  deriving DecidableEq, Repr

/-- Art. 8(1): minimum harmonisation for misleading advertising (first subparagraph), full
    harmonisation for comparison (second subparagraph; Pippig, C-44/01, point 1; Carrefour,
    C-562/15, para. 20). -/
def level : Matter → Level
  | .misleading => .minimum
  | .comparison => .full

/-- Art. 8(1): the level of harmonisation differs between the two matters. -/
theorem harmonisation_differs : level .misleading ≠ level .comparison := by decide

/-- Art. 8(2) to (4): the national context of a measure. -/
structure NationalContext where
  /-- Art. 8(2): a Union rule on advertising for specific products or services, or a restriction
      or prohibition of advertising in particular media, governs the matter. -/
  otherUnionRuleOrMediaRestriction : Bool := false
  /-- Art. 8(3): a ban, compatible with the Treaty, on advertising of the goods or services. -/
  productAdvertisingBan : Bool := false
  /-- Art. 8(3), second sentence: the ban is limited to particular media. -/
  banLimitedToMedia : Bool := false
  /-- Art. 8(3), second sentence: the medium used is covered by the ban. -/
  mediumCovered : Bool := false
  /-- Art. 8(4): the advertising concerns professional services, for which comparisons may be
      banned or limited. -/
  professionalServices : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(3) and (4): a national ban lets the Member State prohibit comparative advertising
    that Art. 4 would permit. -/
def NationalContext.comparisonBanApplies (c : NationalContext) : Bool :=
  (c.productAdvertisingBan && (!c.banLimitedToMedia || c.mediumCovered)) || c.professionalServices

/-- Art. 8: whether a national rule that prohibits (or not) an advertisement is compatible with
    the Directive, given whether the Directive prohibits it. Minimum harmonisation: the national
    rule must prohibit at least what the Directive prohibits. Full harmonisation: it must
    prohibit exactly that. -/
def nationalRuleCompatible (m : Matter) (c : NationalContext)
    (directiveProhibits nationalProhibits : Bool) : Bool :=
  if c.otherUnionRuleOrMediaRestriction then true
  else match level m with
    | .minimum => !directiveProhibits || nationalProhibits
    | .full =>
        if c.comparisonBanApplies then !directiveProhibits || nationalProhibits
        else nationalProhibits == directiveProhibits

/-- Art. 8(1), first subparagraph: a stricter national rule on misleading advertising is
    allowed. -/
theorem stricter_misleading_allowed :
    nationalRuleCompatible .misleading {} false true = true := rfl

/-- Art. 8(1), second subparagraph (Pippig, C-44/01, point 1): a stricter national rule on the
    comparison is precluded. -/
theorem stricter_comparison_precluded :
    nationalRuleCompatible .comparison {} false true = false := rfl

/-- Art. 8(1): the same stricter national rule is treated differently in the two matters. -/
theorem stricter_rule_differs (c : NationalContext) (h : c.otherUnionRuleOrMediaRestriction = false)
    (hb : c.comparisonBanApplies = false) :
    nationalRuleCompatible .misleading c false true ≠
      nationalRuleCompatible .comparison c false true := by
  simp [nationalRuleCompatible, h, hb, level]

/-- Arts. 4 and 5: outside Art. 8(2), no Member State may tolerate what the Directive prohibits,
    in either matter. -/
theorem laxer_never_allowed (m : Matter) (c : NationalContext)
    (h : c.otherUnionRuleOrMediaRestriction = false) :
    nationalRuleCompatible m c true false = false := by
  cases m <;> by_cases hb : c.comparisonBanApplies <;> simp [nationalRuleCompatible, h, hb, level]

/-- Art. 8(3), second sentence: a ban limited to particular media leaves the full harmonisation
    of comparisons in the other media. -/
theorem media_ban_other_media :
    nationalRuleCompatible .comparison
      { productAdvertisingBan := true, banLimitedToMedia := true, mediumCovered := false }
      false true = false := rfl

/-- Art. 8(4): comparisons in the advertising of professional services may be banned. -/
theorem professional_services_ban :
    nationalRuleCompatible .comparison { professionalServices := true } false true = true := rfl

/-! ## Arts. 9 and 12: communication and addressees -/

/-- Art. 9: a Member State communicated to the Commission the text of the main provisions of
    national law it adopted in the field covered by the Directive. -/
structure Art9Communication where
  provisionsAdopted : Bool
  textCommunicated : Bool
  deriving Repr

/-- Art. 9: the duty to communicate arises for every provision adopted in the field. -/
def Art9Communication.compliant (c : Art9Communication) : Bool :=
  !c.provisionsAdopted || c.textCommunicated

/-- Art. 12: the Directive is addressed to the Member States; persons are bound only through the
    national measures. -/
def art12Addressees : List String := ["Member States"]

end EuLaw.Consumer.MisleadingAdvertising
