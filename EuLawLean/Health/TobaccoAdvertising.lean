import EuLawLean.Health.TobaccoProducts
import EuLawLean.InternalMarket.TechnicalRegulations
import EuLawLean.Institutions.OfficialJournal

/-!
# Tobacco Advertising Directive 2003/33/EC

Directive 2003/33/EC of the European Parliament and of the Council of 26 May 2003 on the
approximation of the laws, regulations and administrative provisions of the Member States
relating to the advertising and sponsorship of tobacco products (OJ L 152, 20.6.2003, p. 16),
ELI http://data.europa.eu/eli/dir/2003/33/oj.

Version used: consolidated text 02003L0033-20030620, the only consolidated version. CELLAR
records no amending act. The consolidated text records one corrigendum (OJ L 67, 5.3.2004,
p. 34); its content was not read separately, and the text used is the corrected consolidated
text. Pending proposals were not checked against their text; none is modelled.

Case law: C-380/03 Germany v Parliament and Council (12 December 2006), read on CELLAR in this
run. The operative part dismisses the action for annulment of Arts. 3 and 4, so the
Directive stands. Paragraph 84 holds that "printed publications" in Art. 3(1) covers only
publications such as newspapers, periodicals and magazines. Paragraph 73 holds that Art. 8
precludes Member States from impeding the movement of publications intended exclusively for
professionals in the tobacco trade. Paragraph 149 holds that an exemption for local or regional
publications could not have been adopted.

Reuse: product categories of the Tobacco Products Directive 2014/40/EU
(`EuLaw.Health.TobaccoProducts.Category`); the definition of an information society service,
which Art. 2(d) takes from Directive 98/34/EC, codified by Directive (EU) 2015/1535
(`EuLaw.InternalMarket.TechnicalRegulations.ServiceFeatures`); entry into force from
`EuLaw.Institutions.OfficialJournal.entryIntoForce`.

## Checked figures and rules
* Art. 1(1): the Directive covers advertising and promotion in the press and other printed
  publications, radio broadcasting, information society services, and tobacco related
  sponsorship including free distribution. Art. 1(2): free movement of the media concerned.
* Art. 2(a): tobacco products are products intended to be smoked, sniffed, sucked or chewed,
  made even partly of tobacco. Art. 2(b): advertising is any commercial communication with the
  aim or direct or indirect effect of promoting a tobacco product. Art. 2(c): sponsorship is any
  public or private contribution to an event, activity or individual with that aim or effect.
  Art. 2(d): information society services as in Directive 98/34/EC.
* Art. 3(1): press advertising limited to publications intended exclusively for professionals
  in the tobacco trade and to publications printed and published in third countries and not
  principally intended for the Community market; other press advertising prohibited.
  Art. 3(2): advertising not permitted in the press is not permitted in information society
  services.
* Art. 4(1): all forms of radio advertising prohibited. Art. 4(2): no sponsorship of radio
  programmes by undertakings whose principal activity is the manufacture or sale of tobacco
  products.
* Art. 5(1): sponsorship of events or activities involving or taking place in several Member
  States or otherwise having cross-border effects prohibited. Art. 5(2): free distribution of
  tobacco products in the context of the sponsorship of those events, with the purpose or the
  direct or indirect effect of promoting them, prohibited.
* Art. 6: Commission report no later than 20 June 2008, with any proposals for amendments.
* Art. 7: penalties effective, proportionate and dissuasive, notified by the Art. 10 date;
  legal action or complaint for persons with a legitimate interest.
* Art. 8: no prohibition or restriction of the free movement of products or services complying
  with the Directive.
* Art. 9: references to the annulled Directive 98/43/EC read as references to this Directive.
* Art. 10(1): transposition by 31 July 2005 at the latest, with a reference to the Directive.
* Art. 11: entry into force on the twentieth day following publication (20 June 2003), that is
  10 July 2003. Art. 12: addressed to the Member States.

## Assumptions
* Art. 2(b), (c): whether a communication or contribution has the aim or the direct or indirect
  effect of promoting a tobacco product is a factual input (`promotes`).
* Art. 2(a) and the 2014/40 categories: cigarettes, roll-your-own, pipe, waterpipe tobacco,
  cigars, cigarillos and heated or novel products for smoking are read as "smoked"; chewing
  tobacco as "chewed", nasal tobacco as "sniffed", tobacco for oral use as "sucked". The intended
  use of smokeless heated or novel products is not inferred from the category (`none`): give
  the product directly.
* Art. 3(1): following C-380/03, paragraph 84, a publication is within "the press and other
  printed publications" only if it is of the newspaper, periodical or magazine type
  (`pressType`); posters, leaflets and similar media are outside Art. 3. Following paragraph
  149 there is no exemption for local or regional publications.
* Art. 3(2): an advertisement in an information society service is tested against the Art. 3(1)
  exceptions applied to the service's audience: a service intended exclusively for tobacco
  trade professionals, or one originating in a third country and not principally intended for
  the Union market (`Audience`). Television broadcasting, cinema and outdoor media are outside
  the Directive (Art. 1(1)).
* Art. 4(2): "sponsored" is read with the definition of Art. 2(c), so the contribution must
  have the aim or effect of promoting a tobacco product; the identity of the sponsor
  (principal activity) is an input.
* Art. 5(1): "several Member States" is read as at least two; sponsorship of an individual is
  not within Art. 5, which names events and activities only.
* Art. 5(2): the event must be a cross-border event of Art. 5(1); the prohibition does not
  require a separate finding that the sponsorship itself is prohibited.
* Art. 7: the qualitative duties (effective, proportionate, dissuasive; access to an action or
  complaint) are Boolean inputs; the duty to notify later amendments "without delay" is not
  modelled.
* Art. 8: modelled for press publications only: a press publication whose advertising is
  permitted by Art. 3(1) is protected (C-380/03, paragraph 73).
-/

namespace EuLaw.Health.TobaccoAdvertising

open EuLaw.Time
open EuLaw.Health.TobaccoProducts (Category)
open EuLaw.InternalMarket.TechnicalRegulations (ServiceFeatures)

/-! ## Dates (Arts. 6, 10 and 11) -/

/-- Art. 11: date of publication in the Official Journal (OJ L 152, 20.6.2003). -/
def published : Date := ⟨2003, 6, 20⟩

/-- Art. 11: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 10(1): transposition deadline, 31 July 2005. Art. 7 uses the same date for the
    notification of the rules on penalties. -/
def transpositionDeadline : Date := ⟨2005, 7, 31⟩

/-- Art. 6: the Commission report is due no later than 20 June 2008. -/
def reportDeadline : Date := ⟨2008, 6, 20⟩

/-- Art. 11: the Directive entered into force on 10 July 2003. -/
theorem inForce_eq : inForce = ⟨2003, 7, 10⟩ := by decide

/-- Arts. 6, 10 and 11: publication, entry into force, transposition and report are in order. -/
theorem dates_ordered :
    published < inForce ∧ inForce < transpositionDeadline ∧
      transpositionDeadline < reportDeadline := by decide

/-! ## Scope (Art. 1) -/

/-- Art. 1(1): the media and means of promotion; the first four are covered by the Directive. -/
inductive Medium where
  /-- Art. 1(1)(a): the press and other printed publications. -/
  | press
  /-- Art. 1(1)(b): radio broadcasting. -/
  | radio
  /-- Art. 1(1)(c): information society services. -/
  | informationSociety
  /-- Art. 1(1)(d): tobacco related sponsorship, including free distribution. -/
  | sponsorship
  /-- Outside Art. 1(1): television broadcasting. -/
  | television
  /-- Outside Art. 1(1): cinema. -/
  | cinema
  /-- Outside Art. 1(1): posters, billboards and other outdoor media. -/
  | outdoor
  /-- Outside Art. 1(1): any other medium. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(1): whether the Directive covers a medium. -/
def Medium.inScope : Medium → Bool
  | .press | .radio | .informationSociety | .sponsorship => true
  | _ => false

/-! ## Definitions (Art. 2) -/

/-- Art. 2(a): the intended use of a product. -/
inductive Use where
  /-- Art. 2(a): smoked. -/
  | smoked
  /-- Art. 2(a): sniffed. -/
  | sniffed
  /-- Art. 2(a): sucked. -/
  | sucked
  /-- Art. 2(a): chewed. -/
  | chewed
  deriving DecidableEq, Repr

/-- Art. 2(a): a product described by its composition and intended use. -/
structure Product where
  /-- Art. 2(a): made, even partly, of tobacco. -/
  madeOfTobacco : Bool
  /-- Art. 2(a): intended use, if it is one of the four listed. -/
  intendedUse : Option Use
  deriving DecidableEq, Repr

/-- Art. 2(a): a tobacco product is intended to be smoked, sniffed, sucked or chewed and made
    even partly of tobacco. -/
def Product.isTobaccoProduct (p : Product) : Bool :=
  p.madeOfTobacco && p.intendedUse.isSome

/-- Art. 2(a): intended use read from a Directive 2014/40/EU category (see Assumptions). -/
def useOf : Category → Option Use
  | .cigarette | .rollYourOwn | .pipe | .waterpipe | .cigar | .cigarillo => some .smoked
  | .chewing => some .chewed
  | .nasal => some .sniffed
  | .oral => some .sucked
  | .heated s => if s then some .smoked else none
  | .novel s => if s then some .smoked else none

/-- Art. 2(a): the product of a Directive 2014/40/EU category, which contains tobacco. -/
def fromCategory (c : Category) : Product := ⟨true, useOf c⟩

/-- Art. 2(a): every tobacco product for smoking under Directive 2014/40/EU is a tobacco
    product under this Directive. -/
theorem fromCategory_smoking (c : Category) (h : c.forSmoking = true) :
    (fromCategory c).isTobaccoProduct = true := by
  cases c <;> simp_all [Category.forSmoking, fromCategory, useOf, Product.isTobaccoProduct]

/-- Art. 2(a): chewing, nasal and oral tobacco are tobacco products under this Directive. -/
theorem fromCategory_smokeless :
    ∀ c ∈ [Category.chewing, .nasal, .oral], (fromCategory c).isTobaccoProduct = true := by
  decide

/-- Art. 2(a): a product without tobacco (for example a nicotine-only liquid) is not a tobacco
    product, whatever its use. -/
theorem no_tobacco_not_product (u : Option Use) :
    (Product.mk false u).isTobaccoProduct = false := rfl

/-- Art. 2(b): a communication about a product. -/
structure Communication where
  /-- Art. 2(b): a commercial communication. -/
  commercial : Bool
  /-- Art. 2(b): the product concerned. -/
  product : Product
  /-- Art. 2(b): aim or direct or indirect effect of promoting the product. -/
  promotes : Bool
  deriving DecidableEq, Repr

/-- Art. 2(b): advertising is a commercial communication with the aim or direct or indirect
    effect of promoting a tobacco product. -/
def Communication.isAdvertising (c : Communication) : Bool :=
  c.commercial && c.product.isTobaccoProduct && c.promotes

/-- Art. 2(c): what a contribution goes to. -/
inductive Beneficiary where
  /-- Art. 2(c): an event. -/
  | event
  /-- Art. 2(c): an activity. -/
  | activity
  /-- Art. 2(c): an individual. -/
  | individual
  deriving DecidableEq, Repr

/-- Art. 2(c): a public or private contribution. -/
structure Contribution where
  /-- Art. 2(c): event, activity or individual. -/
  beneficiary : Beneficiary
  /-- Art. 2(c): the product concerned. -/
  product : Product
  /-- Art. 2(c): aim or direct or indirect effect of promoting the product. -/
  promotes : Bool
  deriving DecidableEq, Repr

/-- Art. 2(c): sponsorship is any contribution with the aim or direct or indirect effect of
    promoting a tobacco product. -/
def Contribution.isSponsorship (c : Contribution) : Bool :=
  c.product.isTobaccoProduct && c.promotes

/-- Art. 2(d): an information society service, as defined in Directive 98/34/EC, now
    Art. 1(1)(b) of Directive (EU) 2015/1535. -/
def isInformationSocietyService (s : ServiceFeatures) : Bool :=
  s.isInformationSocietyService

/-! ## Press and information society services (Art. 3) -/

/-- Art. 3(1): the readership and origin that the exceptions look at. -/
structure Audience where
  /-- Art. 3(1): intended exclusively for professionals in the tobacco trade. -/
  exclusivelyForTobaccoTrade : Bool
  /-- Art. 3(1): from a third country (for print: printed and published there). -/
  thirdCountryOrigin : Bool
  /-- Art. 3(1): principally intended for the Community (Union) market. -/
  principallyForUnionMarket : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the two exceptions: trade publications, and third-country publications not
    principally intended for the Union market. -/
def Audience.exempt (a : Audience) : Bool :=
  a.exclusivelyForTobaccoTrade || (a.thirdCountryOrigin && !a.principallyForUnionMarket)

/-- Art. 3(1): a printed publication. -/
structure Publication where
  /-- Art. 3(1), C-380/03 paragraph 84: a newspaper, periodical or magazine type
      publication. -/
  pressType : Bool
  /-- Art. 3(1): printed in a third country. -/
  printedInThirdCountry : Bool
  /-- Art. 3(1): published in a third country. -/
  publishedInThirdCountry : Bool
  /-- Art. 3(1): intended exclusively for professionals in the tobacco trade. -/
  exclusivelyForTobaccoTrade : Bool
  /-- Art. 3(1): principally intended for the Community (Union) market. -/
  principallyForUnionMarket : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the audience of a publication; a third-country origin needs both printing and
    publication in third countries. -/
def Publication.audience (p : Publication) : Audience :=
  ⟨p.exclusivelyForTobaccoTrade, p.printedInThirdCountry && p.publishedInThirdCountry,
    p.principallyForUnionMarket⟩

/-- Art. 3(1), second subparagraph: advertising in the press outside the two exceptions is
    prohibited. -/
def printAdProhibited (c : Communication) (p : Publication) : Bool :=
  c.isAdvertising && p.pressType && !p.audience.exempt

/-- Art. 3(2): an online service carrying advertising. -/
structure OnlineService where
  /-- Art. 2(d): the features of the service. -/
  features : ServiceFeatures
  /-- Art. 3(2): its audience, tested as for the press. -/
  audience : Audience
  deriving DecidableEq, Repr

/-- Art. 3(2): advertising not permitted in the press is not permitted in information society
    services. -/
def issAdProhibited (c : Communication) (s : OnlineService) : Bool :=
  isInformationSocietyService s.features && c.isAdvertising && !s.audience.exempt

/-- Art. 3(1): a trade publication may carry tobacco advertising. -/
theorem trade_publication_permitted (c : Communication) (p : Publication)
    (h : p.exclusivelyForTobaccoTrade = true) : printAdProhibited c p = false := by
  simp [printAdProhibited, Publication.audience, Audience.exempt, h]

/-- Art. 3(1): a publication printed and published in a third country and not principally
    intended for the Union market may carry tobacco advertising. -/
theorem third_country_permitted (c : Communication) (p : Publication)
    (h1 : p.printedInThirdCountry = true) (h2 : p.publishedInThirdCountry = true)
    (h3 : p.principallyForUnionMarket = false) : printAdProhibited c p = false := by
  simp [printAdProhibited, Publication.audience, Audience.exempt, h1, h2, h3]

/-- Art. 3(1): counterexample: a third-country publication principally intended for the Union
    market is not exempt. -/
theorem third_country_union_market_prohibited (c : Communication) (p : Publication)
    (ha : c.isAdvertising = true) (hp : p.pressType = true)
    (ht : p.exclusivelyForTobaccoTrade = false) (hu : p.principallyForUnionMarket = true) :
    printAdProhibited c p = true := by
  simp [printAdProhibited, Publication.audience, Audience.exempt, ha, hp, ht, hu]

/-- Art. 3(1): counterexample: printing in a third country is not enough if the publication is
    published in a Member State. -/
theorem printed_abroad_published_here (c : Communication) (p : Publication)
    (ha : c.isAdvertising = true) (hp : p.pressType = true)
    (ht : p.exclusivelyForTobaccoTrade = false) (hpub : p.publishedInThirdCountry = false) :
    printAdProhibited c p = true := by
  simp [printAdProhibited, Publication.audience, Audience.exempt, ha, hp, ht, hpub]

/-- Art. 3(2): for an information society service, the prohibition is the one that would apply
    to a press publication with the same audience. -/
theorem iss_mirrors_press (c : Communication) (s : OnlineService) (p : Publication)
    (hs : isInformationSocietyService s.features = true) (hp : p.pressType = true)
    (ha : p.audience = s.audience) : issAdProhibited c s = printAdProhibited c p := by
  simp [issAdProhibited, printAdProhibited, hs, hp, ha]

/-- Art. 3(2): a service that is not an information society service (for example a broadcast,
    not provided on individual request) is not caught by Art. 3(2). -/
theorem non_iss_not_caught (c : Communication) (s : OnlineService)
    (h : s.features.individualRequest = false) : issAdProhibited c s = false := by
  simp [issAdProhibited, isInformationSocietyService, ServiceFeatures.isInformationSocietyService,
    h]

/-! ## Radio (Art. 4) -/

/-- Art. 4(1): all forms of radio advertising for tobacco products are prohibited. -/
def radioAdProhibited (c : Communication) : Bool := c.isAdvertising

/-- Art. 4(2): a contribution to a radio programme. -/
structure RadioSponsorship where
  /-- Art. 2(c): the contribution. -/
  contribution : Contribution
  /-- Art. 4(2): the sponsor's principal activity is the manufacture or sale of tobacco
      products. -/
  sponsorPrincipallyTobacco : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): radio programmes shall not be sponsored by undertakings whose principal activity
    is the manufacture or sale of tobacco products. -/
def radioSponsorshipProhibited (s : RadioSponsorship) : Bool :=
  s.contribution.isSponsorship && s.sponsorPrincipallyTobacco

/-- Art. 4(2): counterexample: sponsorship by an undertaking whose principal activity is not
    tobacco is outside Art. 4(2). -/
theorem radio_sponsor_other_activity (s : RadioSponsorship)
    (h : s.sponsorPrincipallyTobacco = false) : radioSponsorshipProhibited s = false := by
  simp [radioSponsorshipProhibited, h]

/-! ## Sponsorship of events (Art. 5) -/

/-- Art. 5(1): an event or activity. -/
structure Event where
  /-- Art. 5(1): number of Member States it involves or takes place in. -/
  memberStatesInvolved : Nat
  /-- Art. 5(1): otherwise having cross-border effects. -/
  otherCrossBorderEffects : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): involving or taking place in several Member States, or otherwise having
    cross-border effects. -/
def Event.crossBorder (e : Event) : Bool :=
  decide (2 ≤ e.memberStatesInvolved) || e.otherCrossBorderEffects

/-- Art. 5(1): sponsorship of cross-border events or activities is prohibited. -/
def eventSponsorshipProhibited (c : Contribution) (e : Event) : Bool :=
  c.beneficiary != .individual && c.isSponsorship && e.crossBorder

/-- Art. 5(2): a free distribution of products. -/
structure FreeDistribution where
  /-- Art. 5(2): the product distributed. -/
  product : Product
  /-- Art. 5(2): in the context of the sponsorship of the event. -/
  inSponsorshipContext : Bool
  /-- Art. 5(2): purpose or direct or indirect effect of promoting the products. -/
  promotes : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): free distribution of tobacco products in the context of the sponsorship of a
    cross-border event, with a promotional purpose or effect, is prohibited. -/
def freeDistributionProhibited (f : FreeDistribution) (e : Event) : Bool :=
  f.product.isTobaccoProduct && f.inSponsorshipContext && f.promotes && e.crossBorder

/-- Art. 5(1): an event in more Member States, or with more cross-border effects, stays
    cross-border. -/
theorem crossBorder_mono {e e' : Event}
    (hm : e.memberStatesInvolved ≤ e'.memberStatesInvolved)
    (ho : e.otherCrossBorderEffects = true → e'.otherCrossBorderEffects = true)
    (h : e.crossBorder = true) : e'.crossBorder = true := by
  simp only [Event.crossBorder, Bool.or_eq_true, decide_eq_true_eq] at *
  rcases h with h | h
  · left; omega
  · right; exact ho h

/-- Art. 5(1): counterexample: a purely national event without cross-border effects is outside
    Art. 5. -/
theorem national_event_outside (c : Contribution) (e : Event)
    (hm : e.memberStatesInvolved ≤ 1) (ho : e.otherCrossBorderEffects = false) :
    eventSponsorshipProhibited c e = false := by
  have : e.crossBorder = false := by
    simp only [Event.crossBorder, ho, Bool.or_false, decide_eq_false_iff_not]; omega
  simp [eventSponsorshipProhibited, this]

/-- Art. 5(1): sponsorship of an individual is not within Art. 5. -/
theorem individual_outside_art5 (c : Contribution) (e : Event)
    (h : c.beneficiary = .individual) : eventSponsorshipProhibited c e = false := by
  simp [eventSponsorshipProhibited, h]

/-- Art. 5(2): free distribution at a purely national event is outside Art. 5(2). -/
theorem free_distribution_needs_cross_border (f : FreeDistribution) (e : Event)
    (h : e.crossBorder = false) : freeDistributionProhibited f e = false := by
  simp [freeDistributionProhibited, h]

/-! ## All practices (Arts. 1, 3, 4 and 5) -/

/-- Arts. 1, 3, 4 and 5: a promotional practice in a given medium. -/
inductive Practice where
  /-- Art. 3(1): advertising in a printed publication. -/
  | printAd (c : Communication) (p : Publication)
  /-- Art. 3(2): advertising in an online service. -/
  | onlineAd (c : Communication) (s : OnlineService)
  /-- Art. 4(1): radio advertising. -/
  | radioAd (c : Communication)
  /-- Art. 4(2): sponsorship of a radio programme. -/
  | radioSponsorship (s : RadioSponsorship)
  /-- Art. 5(1): sponsorship of an event, activity or individual. -/
  | eventSponsorship (c : Contribution) (e : Event)
  /-- Art. 5(2): free distribution at a sponsored event. -/
  | freeDistribution (f : FreeDistribution) (e : Event)
  /-- Art. 1(1): advertising in a medium outside the Directive. -/
  | otherMedium (m : Medium) (c : Communication)
  deriving Repr

/-- Arts. 3 to 5: whether the Directive prohibits a practice. -/
def prohibited : Practice → Bool
  | .printAd c p => printAdProhibited c p
  | .onlineAd c s => issAdProhibited c s
  | .radioAd c => radioAdProhibited c
  | .radioSponsorship s => radioSponsorshipProhibited s
  | .eventSponsorship c e => eventSponsorshipProhibited c e
  | .freeDistribution f e => freeDistributionProhibited f e
  | .otherMedium _ _ => false

/-- Art. 1(1): media outside the Directive (television, cinema, outdoor) are not regulated
    by it. -/
theorem other_medium_not_prohibited (m : Medium) (c : Communication) :
    prohibited (.otherMedium m c) = false := rfl

/-- Art. 2(b): a communication that is not advertising (for example for a product without
    tobacco) is prohibited by none of Arts. 3 and 4(1). -/
theorem not_advertising_not_prohibited (c : Communication) (h : c.isAdvertising = false)
    (p : Publication) (s : OnlineService) :
    prohibited (.printAd c p) = false ∧ prohibited (.onlineAd c s) = false ∧
      prohibited (.radioAd c) = false := by
  simp [prohibited, printAdProhibited, issAdProhibited, radioAdProhibited, h]

/-- Art. 4(1): every tobacco advertisement on the radio is prohibited, whatever its audience
    (no trade or third-country exception as in Art. 3(1)). -/
theorem radio_no_exception (c : Communication) (h : c.isAdvertising = true) :
    prohibited (.radioAd c) = true := by
  simp [prohibited, radioAdProhibited, h]

/-- Arts. 3(1) and 4(1): counterexample: a trade publication may carry an advertisement that
    is prohibited on the radio. -/
theorem trade_press_vs_radio (c : Communication) (p : Publication)
    (h : c.isAdvertising = true) (ht : p.exclusivelyForTobaccoTrade = true) :
    prohibited (.printAd c p) = false ∧ prohibited (.radioAd c) = true :=
  ⟨trade_publication_permitted c p ht, radio_no_exception c h⟩

/-- Art. 2(a), (b): a cigarette sold commercially with promotional effect is advertising. -/
def cigaretteAd : Communication := ⟨true, fromCategory .cigarette, true⟩

/-- Art. 3(1): a general-interest Union newspaper. -/
def unionNewspaper : Publication := ⟨true, false, false, false, true⟩

/-- Arts. 3 and 4: non-vacuity: the prohibitions bite on real cases. -/
theorem nonvacuous :
    prohibited (.printAd cigaretteAd unionNewspaper) = true ∧
      prohibited (.radioAd cigaretteAd) = true ∧
      prohibited (.eventSponsorship ⟨.event, fromCategory .cigarette, true⟩ ⟨3, false⟩) = true :=
  by decide

/-! ## Penalties, free movement and final provisions (Arts. 6 to 12) -/

/-- Art. 6: the Commission report on the implementation of the Directive. -/
structure Report where
  /-- Art. 6: date submitted. -/
  submitted : Date
  deriving DecidableEq, Repr

/-- Art. 6: the report is due no later than 20 June 2008. -/
def reportInTime (r : Report) : Bool := decide (r.submitted ≤ reportDeadline)

/-- Art. 7: a Member State's rules on penalties. -/
structure Penalties where
  /-- Art. 7, first paragraph: effective. -/
  effective : Bool
  /-- Art. 7, first paragraph: proportionate. -/
  proportionate : Bool
  /-- Art. 7, first paragraph: dissuasive. -/
  dissuasive : Bool
  /-- Art. 7, first paragraph: date of notification to the Commission, if any. -/
  notifiedOn : Option Date
  /-- Art. 7, second paragraph: action or complaint open to persons with a legitimate
      interest. -/
  legitimateInterestAction : Bool
  deriving DecidableEq, Repr

/-- Art. 7: rules on penalties comply if effective, proportionate and dissuasive, notified by
    the Art. 10 date, and open to persons with a legitimate interest. -/
def penaltiesCompliant (r : Penalties) : Bool :=
  r.effective && r.proportionate && r.dissuasive && r.legitimateInterestAction &&
    match r.notifiedOn with
    | some d => decide (d ≤ transpositionDeadline)
    | none => false

/-- Art. 7: rules never notified do not comply. -/
theorem penalties_need_notification (r : Penalties) (h : r.notifiedOn = none) :
    penaltiesCompliant r = false := by
  simp [penaltiesCompliant, h]

/-- Art. 8: a press publication whose advertising complies with Art. 3(1) is protected; a
    Member State shall not prohibit or restrict its free movement (C-380/03, paragraph 73). -/
def art8Protected (c : Communication) (p : Publication) : Bool :=
  p.pressType && !printAdProhibited c p

/-- Art. 8: a national measure restricting the free movement of a protected publication
    breaches the Directive. -/
def restrictionBreachesArt8 (restricts : Bool) (c : Communication) (p : Publication) : Bool :=
  restricts && art8Protected c p

/-- Art. 8 with Art. 3(1): a Member State may not restrict a trade publication carrying tobacco
    advertising (C-380/03, paragraph 73). -/
theorem trade_publication_protected (c : Communication) (p : Publication)
    (hp : p.pressType = true) (ht : p.exclusivelyForTobaccoTrade = true) :
    restrictionBreachesArt8 true c p = true := by
  simp [restrictionBreachesArt8, art8Protected, hp, trade_publication_permitted c p ht]

/-- Art. 9: references to directives. -/
inductive DirectiveRef where
  /-- Art. 9: the annulled Directive 98/43/EC. -/
  | dir98_43
  /-- Art. 9: this Directive. -/
  | dir2003_33
  /-- Any other directive. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 9: references to Directive 98/43/EC are construed as references to this Directive. -/
def construe : DirectiveRef → DirectiveRef
  | .dir98_43 => .dir2003_33
  | r => r

/-- Art. 9: construing a reference twice changes nothing more. -/
theorem construe_idem (r : DirectiveRef) : construe (construe r) = construe r := by
  cases r <;> rfl

/-- Art. 10(1): a national transposing measure. -/
structure Transposition where
  /-- Art. 10(1): date in force. -/
  inForceOn : Date
  /-- Art. 10(1), second subparagraph: contains or is accompanied by a reference to the
      Directive. -/
  referencesDirective : Bool
  /-- Art. 10(1): Commission informed. -/
  commissionInformed : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1): transposition complies if in force by 31 July 2005, with a reference to the
    Directive and the Commission informed. -/
def transpositionCompliant (t : Transposition) : Bool :=
  decide (t.inForceOn ≤ transpositionDeadline) && t.referencesDirective && t.commissionInformed

/-- Art. 10(1): an earlier transposition also meets the deadline. -/
theorem transposition_earlier {t t' : Transposition} (hd : t.inForceOn ≤ t'.inForceOn)
    (hr : t.referencesDirective = t'.referencesDirective)
    (hc : t.commissionInformed = t'.commissionInformed)
    (h : transpositionCompliant t' = true) : transpositionCompliant t = true := by
  simp only [transpositionCompliant, Bool.and_eq_true, decide_eq_true_eq] at *
  refine ⟨⟨Nat.le_trans hd h.1.1, ?_⟩, ?_⟩
  · rw [hr]; exact h.1.2
  · rw [hc]; exact h.2

/-- Art. 12: the addressees of the Directive. -/
inductive Addressee where
  /-- Art. 12: the Member States. -/
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 12: the Directive is addressed to the Member States only. -/
def addressees : List Addressee := [.memberStates]

end EuLaw.Health.TobaccoAdvertising
