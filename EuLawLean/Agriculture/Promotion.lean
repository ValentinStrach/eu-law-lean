import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Agriculture.CMO.ExceptionalMeasures
import EuLawLean.Agriculture.POSEI

/-!
# Information provision and promotion measures for agricultural products, Regulation (EU) No 1144/2014

Regulation (EU) No 1144/2014 of the European Parliament and of the Council of 22 October 2014 on
information provision and promotion measures concerning agricultural products implemented in the
internal market and in third countries and repealing Council Regulation (EC) No 3/2008
(OJ L 317, 4.11.2014, p. 56), ELI <http://data.europa.eu/eli/reg/2014/1144/oj>, version used
32014R1144 (the text as adopted), retrieved from CELLAR in December 2026. CELLAR records no
amending act and no corrigendum. References in the text to Regulations 110/2008, 834/2007,
1305/2013, 1306/2013 and 966/2012 are kept as worded; whether those acts have been replaced, and
how the references are to be read, was not checked here.
Pending proposals were not checked against their text; none is modelled.
No judgment of the Court of Justice is linked to this Regulation by CELLAR; none is cited.

Rates are in basis points (70 % = 7 000), amounts in cents, durations of programmes in months.
Deadlines reuse `EuLaw.Time` (calendar and Regulation 1182/71) and the entry into force reuses
`EuLaw.Institutions.OfficialJournal.entryIntoForce`. Member States are
`EuLaw.Institutions.MemberState`. The crisis category of Art. 2(2)(e) is linked to the
exceptional measures of the CMO Regulation (`EuLaw.Agriculture.CMO.ExceptionalMeasures`) and the
outermost regions logo of Art. 5(4)(c) to `EuLaw.Agriculture.POSEI.LogoUse`.

## Checked figures and rules
* Art. 2(2)(a) to (e): the five specific objectives; (e) restores normal market conditions in the
  event of serious market disturbance, loss of consumer confidence or other specific problems.
* Art. 3: measures consist in particular of public relations work and information campaigns and
  may take the form of participation in events, fairs and exhibitions.
* Art. 4(1): not brand-oriented; brands visible only during demonstrations or tastings and on
  information and promotional material, non-discrimination, equal visibility, smaller format than
  the main Union message, several brands save duly justified circumstances. Art. 4(2): not
  origin-oriented; (a) origin secondary in the internal market, (b) on the same level in third
  countries, (c) no restriction for the origin registered in a denomination under Art. 5(4)(a).
* Art. 5(1): (a) Annex I TFEU products except tobacco, (b) Annex I to the Regulation (beer,
  chocolate, bakery wares, beverages from plant extracts, pasta, salt, natural gums and resins,
  mustard paste, sweetcorn, cotton), (c) spirit drinks with a protected geographical indication.
  Art. 5(3)(a): only wine with PDO or PGI or with a wine grape variety indication; a simple
  programme on wine must also cover other products of points (a) and (b). Art. 5(3)(b): in the
  internal market, measures on spirit drinks, wine and beer limited to informing on the schemes
  of para. 4 and on responsible consumption. Art. 5(3)(c): fishery and aquaculture products only
  together with other products of para. 1. Art. 5(4)(a) to (d): the eligible schemes.
* Art. 6(1): programmes and Commission measures; Art. 6(2): programmes of at least one and at most
  three years; Art. 6(3): simple programmes by organisations of Art. 7(1)(a), (c) or (d), all from
  the same Member State; Art. 6(4): multi programmes by at least two such organisations from at
  least two Member States, or by one or more Union organisations of Art. 7(1)(b).
* Art. 7(1)(a) to (d): proposing organisations; (d) bodies legally established at least two years
  before the date of the call for proposals.
* Art. 8(1): content of the annual work programme; Art. 8(2): implementation through calls for
  proposals for simple and multi programmes.
* Art. 9(1): Commission measures, including campaigns in the event of the situations of
  Art. 2(2)(e); Art. 9(2): technical support services.
* Art. 10: no other financing from the Union budget.
* Art. 13: implementing bodies chosen after a competitive procedure; derogation for parts
  implemented by the proposing organisation itself.
* Art. 14(1) and Art. 15(7): simple programmes are implemented and paid by the Member States
  (point (c) of Art. 4(1) of Regulation 1306/2013); Art. 16: grants for multi programmes,
  contracts for Commission measures, financed under point (a) of Art. 4(2) of Regulation
  1306/2013.
* Art. 15(1): simple programmes 70 % in the internal market, 80 % in third countries, the rest
  borne exclusively by the proposing organisations; Art. 15(2): 85 % in the situations of
  Art. 2(2)(e); Art. 15(3): 75 %, 85 % and 90 % for proposing organisations established in
  Member States receiving financial assistance under Arts. 136 and 143 TFEU on or after
  1 January 2014, only for programmes decided before the assistance ends. Art. 15(4): studies
  under similar conditions; Art. 15(5): expert fees financed in full (Art. 15(6) on guarantees
  and Art. 15(8) on delegated acts are not modelled).
* Art. 19(1): multi programmes 80 %; Art. 19(2): 85 %; Art. 19(3): 85 % and 90 % under financial
  assistance, with the same limit in time.
* Art. 22(2): delegation for five years from 24 November 2014, report no later than nine months
  before the end of the five-year period, tacit extension unless opposed not later than three
  months before the end of each period. Art. 22(5): objection period of two months from
  notification, extendable by two months.
* Art. 26: interim report by 31 December 2018, report by 31 December 2020.
* Art. 27: Arts. 107 to 109 TFEU do not apply to payments by Member States under the Regulation
  and in compliance with it, nor to contributions from parafiscal charges, mandatory
  contributions or other financial instruments for selected programmes.
* Art. 28: Regulation 3/2008 repealed; Art. 29(1): it continues to apply to measures with funding
  decided before 1 December 2015. Art. 30: entry into force on the twentieth day following
  publication (4 November 2014, hence 24 November 2014, the date in Art. 22(2)); application from
  1 December 2015.

## Assumptions
* Wine and fishery and aquaculture products are Annex I TFEU products (chapters 3, 16 and 22.04),
  so they fall under Art. 5(1)(a) subject to Art. 5(3)(a) and (c). Spirit drinks are not in
  Annex I TFEU (ex 22.08 excludes spirituous beverages), so only those with a protected
  geographical indication are eligible, under Art. 5(1)(c).
* "Other products referred to in points (a) and (b)" in Art. 5(3)(a) is read as products of those
  points other than wine; "other products referred to in paragraph 1" in Art. 5(3)(c) as eligible
  products other than fishery and aquaculture products.
* A programme targets either the internal market or third countries; a programme covering both
  is modelled as two parts with their own rates.
* Art. 6(4) is read literally: a multi programme is proposed either only by national organisations
  (Art. 7(1)(a), (c), (d)) from at least two Member States, or only by Union organisations
  (Art. 7(1)(b)); a mixed consortium is not covered by the text and is not admitted here.
* "At least two years prior to the date of the call" (Art. 7(1)(d)) is the same calendar day two
  years earlier or before (`Date.addMonths 24`).
* "At least one but not more than three years" (Art. 6(2)) is 12 to 36 months.
* Whether the situation of Art. 2(2)(e) exists is an input. The three categories are read in the
  light of the exceptional measures of the CMO Regulation (Art. 219 market disturbance, Art. 220
  loss of consumer confidence, Art. 221 specific problems): `crisisOfCMO` is a sufficient
  condition derived from that reading, not a rule of this Regulation.
* Art. 9(1) is read, in the light of recital 16 (high-level missions to open new markets, own
  campaigns as a prompt response to market disturbance or loss of consumer confidence), as tying
  only the Commission's campaigns to a situation of Art. 2(2)(e); missions, trade fair stands,
  image operations and the technical support services of Art. 9(2) are not so conditional.
* In Art. 5(3)(a) and (c), wine and fishery products each count as the "other product" of the
  other: a simple programme on PDO wine and fish only is admitted on the literal reading, although
  recital 9 speaks of "another agricultural or food product".
* The k-th five-year delegation period ends on the k-th quinquennial anniversary of
  24 November 2014; the report of Art. 22(2) concerns the first period only.
* The objection period of Art. 22(5) is computed under Regulation 1182/71 (Art. 3), with the list
  of holidays as an input.
* Qualitative conditions (representativeness, recognition, public service mission, competitive
  procedure, compliance with Union law) are Boolean inputs.
-/

namespace EuLaw.Agriculture.Promotion

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions
open EuLaw.Agriculture.CMO.ExceptionalMeasures

/-! ## Objectives and the crisis situation (Arts. 2 and 3) -/

/-- Art. 2(2)(a) to (e): the specific objectives. -/
inductive Objective where
  /-- Art. 2(2)(a): awareness of the merits of Union products and production standards. -/
  | awarenessOfMerits
  /-- Art. 2(2)(b): competitiveness and consumption. -/
  | competitiveness
  /-- Art. 2(2)(c): awareness and recognition of Union quality schemes. -/
  | qualitySchemes
  /-- Art. 2(2)(d): market share, especially in high-growth third-country markets. -/
  | marketShare
  /-- Art. 2(2)(e): restoring normal market conditions. -/
  | restoreMarket
  deriving DecidableEq, Repr

/-- Art. 2(2)(e): the three situations triggering crisis arrangements. -/
inductive Crisis where
  | seriousMarketDisturbance
  | lossOfConsumerConfidence
  | otherSpecificProblem
  deriving DecidableEq, Repr

/-- Art. 2(2)(e), read with Arts. 219 to 221 of Regulation 1308/2013 (see Assumptions): a
    sufficient condition for a crisis situation, using the CMO module. -/
def crisisOfCMO (c : DisturbanceCase) (consumerConfidenceLost specificProblem art220Possible : Bool) :
    Option Crisis :=
  if art219Available c then some .seriousMarketDisturbance
  else if consumerConfidenceLost then some .lossOfConsumerConfidence
  else if art221Available specificProblem false art220Possible then some .otherSpecificProblem
  else none

/-- Art. 3, second paragraph: forms of the measures. -/
inductive MeasureForm where
  | publicRelations
  | informationCampaign
  /-- Participation in events, fairs and exhibitions of national, European or international
      importance. -/
  | eventsAndFairs
  deriving DecidableEq, Repr

/-! ## Brands and origin (Art. 4) -/

/-- Art. 4(1): visibility of commercial brands in a measure. -/
structure BrandDisplay where
  /-- Art. 4(1), first sentence: the measure as a whole is not brand-oriented. -/
  overallNonBrandOriented : Bool
  /-- Number of commercial brands visible. -/
  brands : Nat
  /-- Brands are visible only during demonstrations or tastings and on information and
      promotional material. -/
  onlyDemoOrMaterial : Bool
  /-- Equal treatment and access for all brands of the proposing organisations and equal
      treatment of Member States. -/
  nonDiscriminatory : Bool
  /-- Each brand is equally visible. -/
  equallyVisible : Bool
  /-- The graphic presentation of brands is smaller than the main Union message. -/
  smallerThanUnionMessage : Bool
  /-- Duly justified circumstances of the Member States concerned for a single brand. -/
  singleBrandJustified : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1): lawful visibility of brands. -/
def BrandDisplay.lawful (b : BrandDisplay) : Bool :=
  b.overallNonBrandOriented &&
    (b.brands == 0 ||
      (b.onlyDemoOrMaterial && b.nonDiscriminatory && b.equallyVisible &&
        b.smallerThanUnionMessage && (decide (2 ≤ b.brands) || b.singleBrandJustified)))

/-- Art. 4(2) and Art. 15: the target market of a measure or programme. -/
inductive Market where
  | internal
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 4(2): prominence of the mention of origin relative to the main Union message. -/
inductive OriginLevel where
  | absent
  | secondary
  | sameLevel
  | dominant
  deriving DecidableEq, Repr

/-- Art. 4(2): lawful mention of origin. `soleGround`: the measure encourages consumption on the
    sole ground of origin; `registeredName`: the origin registered in a denomination under a
    scheme of Art. 5(4)(a) (point (c)). -/
def originLawful (m : Market) (soleGround registeredName : Bool) (l : OriginLevel) : Bool :=
  !soleGround &&
    (registeredName ||
      match m, l with
      | _, .absent => true
      | _, .secondary => true
      | .thirdCountry, .sameLevel => true
      | _, _ => false)

/-- Art. 4(2)(a) and (b): what is lawful in the internal market is lawful in third countries. -/
theorem originLawful_internal_third (s r : Bool) (l : OriginLevel)
    (h : originLawful .internal s r l = true) : originLawful .thirdCountry s r l = true := by
  cases s <;> cases r <;> cases l <;> simp_all [originLawful]

/-- Art. 4(2)(a): the origin on the same level as the Union message is unlawful in the internal
    market (counterexample to symmetry with point (b)). -/
theorem originSameLevel_internal :
    originLawful .internal false false .sameLevel = false ∧
      originLawful .thirdCountry false false .sameLevel = true := by decide

/-! ## Eligible products and schemes (Art. 5) -/

/-- Annex I: products referred to in Art. 5(1)(b). -/
inductive AnnexIProduct where
  | beer
  | chocolate
  /-- Bread, pastry, cakes, confectionery, biscuits and other baker's wares. -/
  | bakersWares
  | plantExtractBeverages
  | pasta
  | salt
  | naturalGumsResins
  | mustardPaste
  | sweetcorn
  | cotton
  deriving DecidableEq, Repr

/-- Annex I: the full list. -/
def annexIList : List AnnexIProduct :=
  [.beer, .chocolate, .bakersWares, .plantExtractBeverages, .pasta, .salt, .naturalGumsResins,
    .mustardPaste, .sweetcorn, .cotton]

/-- Annex I has ten entries, points (a) to (j). -/
theorem annexIList_length : annexIList.length = 10 := rfl

/-- Art. 5(3)(a): kinds of wine. -/
inductive WineKind where
  /-- Wine with designation of origin or protected geographical indication status. -/
  | pdoPgi
  /-- Wine carrying an indication of the wine grape variety. -/
  | varietyIndication
  | other
  deriving DecidableEq, Repr

/-- Art. 5(1) and (3): product categories. -/
inductive Product where
  /-- Art. 5(1)(a): another product listed in Annex I TFEU. -/
  | annexITFEU
  /-- Art. 5(1)(a): tobacco, excluded. -/
  | tobacco
  /-- Wine (Annex I TFEU, Art. 5(3)(a)). -/
  | wine (k : WineKind)
  /-- Art. 5(3)(c): fishery and aquaculture products of Annex I to Regulation 1379/2013. -/
  | fishery
  /-- Art. 5(1)(b): products of Annex I to this Regulation. -/
  | annexI (p : AnnexIProduct)
  /-- Art. 5(1)(c): spirit drinks, with or without a protected geographical indication. -/
  | spiritDrink (pgi : Bool)
  /-- A food product outside Annex I TFEU and Annex I to this Regulation. -/
  | otherFood
  deriving DecidableEq, Repr

/-- Art. 5(1): the product is listed in point (a), (b) or (c). -/
def Product.listed : Product → Bool
  | .annexITFEU => true
  | .tobacco => false
  | .wine _ => true
  | .fishery => true
  | .annexI _ => true
  | .spiritDrink pgi => pgi
  | .otherFood => false

/-- Art. 5(1) and 5(3)(a): the product may be covered by a measure. -/
def Product.coverable : Product → Bool
  | .wine k => k != .other
  | p => p.listed

/-- Art. 5(3)(a): wine. -/
def Product.isWine : Product → Bool
  | .wine _ => true
  | _ => false

/-- Art. 5(3)(c): fishery and aquaculture products. -/
def Product.isFishery : Product → Bool
  | .fishery => true
  | _ => false

/-- Art. 5(1)(a) and (b): the product falls under point (a) or (b) (not (c)). -/
def Product.inPointsAB : Product → Bool
  | .annexITFEU | .wine _ | .fishery | .annexI _ => true
  | _ => false

/-- Art. 5(3)(b): spirit drinks, wine and beer. -/
def Product.isAlcoholic : Product → Bool
  | .wine _ | .spiritDrink _ | .annexI .beer => true
  | _ => false

/-- Art. 6: kinds of programme. -/
inductive Kind where
  /-- Art. 6(3) and Section 2 of Chapter II. -/
  | simple
  /-- Art. 6(4) and Section 3 of Chapter II. -/
  | multi
  deriving DecidableEq, Repr

/-- Art. 5(1) and (3)(a) and (c): the products covered by a programme are eligible. -/
def productsOk (k : Kind) (ps : List Product) : Bool :=
  !ps.isEmpty && ps.all Product.coverable &&
    (k != .simple || !ps.any Product.isWine ||
      ps.any (fun p => p.inPointsAB && !p.isWine)) &&
    (!ps.any Product.isFishery || ps.any (fun p => p.coverable && !p.isFishery))

/-- Art. 5(3)(b): content of a measure on spirit drinks, wine or beer. -/
inductive Content where
  /-- Information on the schemes of Art. 5(4). -/
  | schemeInformation
  /-- Information on the responsible consumption of those beverages. -/
  | responsibleConsumption
  /-- Any other promotion. -/
  | general
  deriving DecidableEq, Repr

/-- Art. 5(3)(b): lawful content of a measure on a product in a market. -/
def contentLawful (m : Market) (p : Product) (c : Content) : Bool :=
  match m with
  | .thirdCountry => true
  | .internal => !p.isAlcoholic || c != .general

/-- Art. 5(3)(b): the restriction concerns only the internal market. -/
theorem contentLawful_third (p : Product) (c : Content) : contentLawful .thirdCountry p c = true :=
  rfl

/-- Art. 5(3)(b): products other than spirit drinks, wine and beer are not restricted. -/
theorem contentLawful_nonAlcoholic (m : Market) (p : Product) (c : Content)
    (h : p.isAlcoholic = false) : contentLawful m p c = true := by
  cases m <;> simp [contentLawful, h]

/-- Art. 5(4)(a) to (d): schemes. -/
inductive Scheme where
  /-- Art. 5(4)(a): quality schemes of Regulation 1151/2012. -/
  | reg1151
  /-- Art. 5(4)(a): geographical indications of spirit drinks, Regulation 110/2008. -/
  | spiritGI
  /-- Art. 5(4)(a): wine designations under Art. 93 of Regulation 1308/2013. -/
  | wineArt93
  /-- Art. 5(4)(b): organic production. -/
  | organic
  /-- Art. 5(4)(c): logo of the outermost regions, Art. 21 of Regulation 228/2013. -/
  | outermostLogo
  /-- Art. 5(4)(d): quality schemes of Art. 16(1)(b) and (c) of Regulation 1305/2013. -/
  | ruralDevelopmentQuality
  /-- Any other scheme (for example a private label). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(4): the scheme may be covered. -/
def Scheme.eligible : Scheme → Bool
  | .other => false
  | _ => true

/-- Art. 5(4)(a) and Art. 4(2)(c): schemes whose registered origin may be mentioned without
    restriction. -/
def Scheme.registersOrigin : Scheme → Bool
  | .reg1151 | .spiritGI | .wineArt93 => true
  | _ => false

/-- Art. 5(4)(c), with Art. 21 of Regulation 228/2013 (`POSEI.LogoUse`): material showing the
    outermost regions logo promotes the scheme only where the logo is lawfully used. -/
def logoSchemePromotable (u : POSEI.LogoUse) : Bool := u.lawful

/-! ## Proposing organisations (Art. 7) and who may submit (Art. 6(3) and (4)) -/

/-- Art. 7(1)(a) to (d): types of proposing organisation. -/
inductive ProposerType where
  /-- Art. 7(1)(a): trade or inter-trade organisation established in a Member State (including
      interbranch organisations of Art. 157 CMO and groups under Regulation 1151/2012). -/
  | nationalTradeOrg
  /-- Art. 7(1)(b): trade or inter-trade organisation of the Union. -/
  | unionTradeOrg
  /-- Art. 7(1)(c): producer organisation or association, Arts. 152 and 156 CMO. -/
  | producerOrg
  /-- Art. 7(1)(d): agri-food sector body with a public service mission. -/
  | agriFoodBody
  deriving DecidableEq, Repr

/-- Art. 6(3) and (4)(a): the organisations of Art. 7(1)(a), (c) and (d). -/
def ProposerType.isNational : ProposerType → Bool
  | .unionTradeOrg => false
  | _ => true

/-- Art. 7(1): a proposing organisation. -/
structure Proposer where
  type : ProposerType
  /-- Member State of establishment (`none` for a Union organisation). -/
  memberState : Option MemberState
  /-- Art. 7(1)(a) and (b): representative of the sector in the Member State or at Union level;
      for a group under Regulation 1151/2012, representative for the protected name covered. -/
  representative : Bool
  /-- Art. 7(1)(c): recognised by a Member State. -/
  recognised : Bool
  /-- Art. 7(1)(d): objective and activity of information and promotion, entrusted by the
      Member State with a clearly defined public service mission. -/
  publicServiceMission : Bool
  /-- Art. 7(1)(d): date of legal establishment in the Member State. -/
  establishedOn : Date
  deriving DecidableEq, Repr

/-- Art. 7(1)(d): legally established at least two years prior to the date of the call. -/
def establishedTwoYears (established call : Date) : Bool :=
  decide ((established.addMonths 24).toDays ≤ call.toDays)

/-- Art. 7(1): the organisation may propose a programme in response to a call of `call`. -/
def Proposer.eligible (p : Proposer) (call : Date) : Bool :=
  match p.type with
  | .nationalTradeOrg => p.memberState.isSome && p.representative
  | .unionTradeOrg => p.memberState.isNone && p.representative
  | .producerOrg => p.memberState.isSome && p.recognised
  | .agriFoodBody =>
      p.memberState.isSome && p.publicServiceMission && establishedTwoYears p.establishedOn call

/-- Art. 7(1)(d): a later call never disqualifies a body that was old enough for an earlier
    one. -/
theorem establishedTwoYears_mono {e c₁ c₂ : Date} (h : c₁.toDays ≤ c₂.toDays)
    (h1 : establishedTwoYears e c₁ = true) : establishedTwoYears e c₂ = true := by
  simp only [establishedTwoYears, decide_eq_true_eq] at *
  omega

/-- Art. 6(3): proposers of a simple programme (one or more organisations of Art. 7(1)(a), (c)
    or (d), all from the same Member State). -/
def simpleProposersOk : List Proposer → Bool
  | [] => false
  | p :: ps =>
      p.memberState.isSome &&
        (p :: ps).all (fun q => q.type.isNational && q.memberState == p.memberState)

/-- Art. 6(4)(a): the proposers come from at least two Member States. -/
def spansTwoStates (ps : List Proposer) : Bool :=
  ps.any (fun p => ps.any (fun q => p.memberState != q.memberState))

/-- Art. 6(4): proposers of a multi programme, (a) national organisations from at least two
    Member States, or (b) one or more Union organisations. -/
def multiProposersOk (ps : List Proposer) : Bool :=
  (ps.all (fun q => q.type.isNational && q.memberState.isSome) && spansTwoStates ps) ||
    (!ps.isEmpty && ps.all (fun q => q.type == .unionTradeOrg))

/-- Art. 6(3) and (4): a group that may submit a simple programme may not submit a multi
    programme. -/
theorem simple_not_multi (ps : List Proposer) (h : simpleProposersOk ps = true) :
    multiProposersOk ps = false := by
  cases ps with
  | nil => simp [simpleProposersOk] at h
  | cons p rest =>
    simp only [simpleProposersOk, Bool.and_eq_true, List.all_eq_true] at h
    obtain ⟨_, hall⟩ := h
    have hsame : ∀ x ∈ p :: rest, x.memberState = p.memberState := by
      intro x hx
      have := (hall x hx).2
      simpa using this
    have hspan : spansTwoStates (p :: rest) = false := by
      unfold spansTwoStates
      rw [List.any_eq_false]
      intro x hx
      rw [Bool.not_eq_true, List.any_eq_false]
      intro y hy
      simp [hsame x hx, hsame y hy]
    have hp : p.type.isNational = true := (hall p (List.mem_cons_self ..)).1
    have hunion : (p.type == ProposerType.unionTradeOrg) = false := by
      cases ht : p.type <;> simp_all [ProposerType.isNational]
    unfold multiProposersOk
    rw [hspan]
    simp [hunion]

/-- Art. 6(3) and (4): the kind of programme a group of proposers may submit. -/
def admissibleKind (k : Kind) (ps : List Proposer) (call : Date) : Bool :=
  ps.all (·.eligible call) &&
    match k with
    | .simple => simpleProposersOk ps
    | .multi => multiProposersOk ps

/-! ## Programmes (Arts. 6, 8 and 10) -/

/-- Art. 6(2): duration of at least one and at most three years, in months. -/
def durationLawful (months : Nat) : Bool := decide (12 ≤ months) && decide (months ≤ 36)

/-- Arts. 5 to 7 and 10: a programme proposal. -/
structure Programme where
  kind : Kind
  market : Market
  proposers : List Proposer
  products : List Product
  schemes : List Scheme
  durationMonths : Nat
  /-- Art. 10: the measures receive other financing from the Union budget. -/
  otherUnionFunding : Bool
  deriving Repr

/-- Arts. 5, 6, 7 and 10: the programme is admissible in response to a call of `call`. -/
def Programme.admissible (p : Programme) (call : Date) : Bool :=
  admissibleKind p.kind p.proposers call && productsOk p.kind p.products &&
    p.schemes.all Scheme.eligible && durationLawful p.durationMonths && !p.otherUnionFunding

/-- Art. 10: double funding excludes admissibility. -/
theorem admissible_no_double_funding (p : Programme) (call : Date)
    (h : p.admissible call = true) : p.otherUnionFunding = false := by
  simp only [Programme.admissible, Bool.and_eq_true, Bool.not_eq_true'] at h
  exact h.2

/-- Arts. 5 to 7 and 10: non-vacuity witness, a simple programme of an Italian trade
    organisation for PDO cheese in third countries over 36 months. -/
theorem admissible_witness : ∃ p : Programme, ∃ call : Date, p.admissible call = true :=
  ⟨⟨.simple, .thirdCountry, [⟨.nationalTradeOrg, some .italy, true, false, false, ⟨1990, 1, 1⟩⟩],
    [.annexITFEU], [.reg1151], 36, false⟩, ⟨2026, 1, 15⟩, by decide⟩

/-- Art. 6(2): admissible programmes last 12 to 36 months. -/
theorem admissible_duration (p : Programme) (call : Date) (h : p.admissible call = true) :
    12 ≤ p.durationMonths ∧ p.durationMonths ≤ 36 := by
  simp only [Programme.admissible, durationLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 8(1): content of the annual work programme. -/
structure WorkProgramme where
  operationalObjectives : Bool
  operationalPriorities : Bool
  expectedResults : Bool
  methodOfImplementation : Bool
  totalFinancingPlan : Bool
  /-- Specific temporary arrangements for the situations of Art. 2(2)(e). -/
  crisisArrangements : Bool
  evaluationCriteria : Bool
  measuresDescription : Bool
  amountsPerTypeOfMeasure : Bool
  indicativeTimetable : Bool
  /-- In the case of grants, the maximum rate of the Union contribution. -/
  maxGrantRateStated : Bool
  /-- The priorities comply with the objectives of Art. 2. -/
  compliesWithArt2 : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1): the annual work programme has the required content. -/
def WorkProgramme.complete (w : WorkProgramme) : Bool :=
  w.operationalObjectives && w.operationalPriorities && w.expectedResults &&
    w.methodOfImplementation && w.totalFinancingPlan && w.crisisArrangements &&
    w.evaluationCriteria && w.measuresDescription && w.amountsPerTypeOfMeasure &&
    w.indicativeTimetable && w.maxGrantRateStated && w.compliesWithArt2

/-! ## Commission measures (Art. 9) -/

/-- Art. 9: measures on the initiative of the Commission. -/
inductive CommissionMeasure where
  /-- Art. 9(1): campaigns. -/
  | campaign
  /-- Art. 9(1): high-level missions. -/
  | highLevelMission
  /-- Art. 9(1): stands at trade fairs and exhibitions of international importance. -/
  | tradeFairStand
  /-- Art. 9(1): operations enhancing the image of Union products. -/
  | imageOperation
  /-- Art. 9(2): technical support services. -/
  | technicalSupport
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2) with recital 16: the Commission may carry out the measure (see
    Assumptions). -/
def commissionMayCarryOut (m : CommissionMeasure) (crisis : Option Crisis) : Bool :=
  match m with
  | .campaign => crisis.isSome
  | _ => true

/-! ## Implementation (Arts. 13, 14 and 16) -/

/-- Art. 13: choice of implementing bodies for a simple programme. -/
structure Implementation where
  /-- Art. 13(1): competitive procedure duly carried out. -/
  competitiveProcedure : Bool
  /-- Art. 13(2): the proposing organisation implements certain parts itself. -/
  selfImplementsParts : Bool
  /-- Art. 13(2): experience, cost at normal market rates and share of total cost satisfied. -/
  selfConditionsMet : Bool
  deriving DecidableEq, Repr

/-- Art. 13: lawful choice of implementing bodies. -/
def Implementation.lawful (i : Implementation) : Bool :=
  i.competitiveProcedure && (!i.selfImplementsParts || i.selfConditionsMet)

/-- Arts. 6(1), 14 and 16: types of action. -/
inductive Action where
  | programme (k : Kind)
  | commissionInitiative
  deriving DecidableEq, Repr

/-- Arts. 14(1), 15(7) and 16(2): management of the funds. -/
inductive Management where
  /-- Point (c) of Art. 4(1) of Regulation 1306/2013; the Member States implement and pay. -/
  | shared
  /-- Point (a) of Art. 4(2) of Regulation 1306/2013. -/
  | direct
  deriving DecidableEq, Repr

/-- Arts. 14(1), 15(7) and 16(2): management mode of each action. -/
def Action.management : Action → Management
  | .programme .simple => .shared
  | _ => .direct

/-- Art. 16(1): form of Union financing (simple programmes: payments by the Member States,
    Art. 14(1)). -/
inductive FinancingForm where
  | memberStatePayment
  | grant
  | contract
  deriving DecidableEq, Repr

/-- Arts. 14(1) and 16(1)(a) and (b). -/
def Action.financingForm : Action → FinancingForm
  | .programme .simple => .memberStatePayment
  | .programme .multi => .grant
  | .commissionInitiative => .contract

/-! ## Union co-financing (Arts. 15 and 19) -/

/-- Art. 15(3) and Art. 19(3): financial assistance under Arts. 136 and 143 TFEU. -/
structure Assistance where
  /-- The Member State of establishment received such assistance on or after 1 January 2014. -/
  receivedOnOrAfter2014 : Bool
  /-- Date from which it no longer receives the assistance (`none`: still receiving). -/
  endsOn : Option Date
  deriving DecidableEq, Repr

/-- Art. 15(3) and Art. 19(3), second subparagraphs: the higher rates apply to programmes decided
    upon by the Commission before the date from which the assistance ends. -/
def Assistance.applies (a : Assistance) (decision : Date) : Bool :=
  a.receivedOnOrAfter2014 &&
    match a.endsOn with
    | none => true
    | some e => decide (decision.toDays < e.toDays)

/-- Art. 15(1) to (3): Union contribution to simple programmes, in basis points. -/
def simpleRate (m : Market) (crisis assisted : Bool) : Nat :=
  match assisted, crisis, m with
  | false, false, .internal => 7000
  | false, false, .thirdCountry => 8000
  | false, true, _ => 8500
  | true, false, .internal => 7500
  | true, false, .thirdCountry => 8500
  | true, true, _ => 9000

/-- Art. 19(1) to (3): Union contribution to multi programmes, in basis points. -/
def multiRate (crisis assisted : Bool) : Nat :=
  match assisted, crisis with
  | false, false => 8000
  | false, true => 8500
  | true, false => 8500
  | true, true => 9000

/-- Arts. 15 and 19: Union contribution rate. -/
def rate (k : Kind) (m : Market) (crisis assisted : Bool) : Nat :=
  match k with
  | .simple => simpleRate m crisis assisted
  | .multi => multiRate crisis assisted

/-- Arts. 15(3) and 19(3): financial assistance adds exactly 5 percentage points in every case. -/
theorem rate_assisted (k : Kind) (m : Market) (c : Bool) :
    rate k m c true = rate k m c false + 500 := by
  cases k <;> cases m <;> cases c <;> rfl

/-- Arts. 15 and 19: the rate is between 70 % and 90 %. -/
theorem rate_bounds (k : Kind) (m : Market) (c a : Bool) :
    7000 ≤ rate k m c a ∧ rate k m c a ≤ 9000 := by
  cases k <;> cases m <;> cases c <;> cases a <;> decide

/-- Arts. 15(2) and 19(2): the crisis rate is 85 % (90 % under assistance) for every kind and
    market. -/
theorem rate_crisis (k : Kind) (m : Market) (a : Bool) :
    rate k m true a = if a then 9000 else 8500 := by
  cases k <;> cases m <;> cases a <;> rfl

/-- Arts. 15(2) and 19(2): the crisis rate is never lower. -/
theorem rate_crisis_mono (k : Kind) (m : Market) (a : Bool) : rate k m false a ≤ rate k m true a := by
  cases k <;> cases m <;> cases a <;> decide

/-- Arts. 15(1) and 19(1): multi programmes get at least the simple programme rate. -/
theorem rate_multi_ge_simple (m : Market) (c a : Bool) : rate .simple m c a ≤ rate .multi m c a := by
  cases m <;> cases c <;> cases a <;> decide

/-- Art. 15(1): third countries get at least the internal market rate. -/
theorem rate_third_ge_internal (k : Kind) (c a : Bool) :
    rate k .internal c a ≤ rate k .thirdCountry c a := by
  cases k <;> cases c <;> cases a <;> decide

/-- Art. 15(1) and 19(1): the internal market rate is the only one that depends on the kind
    (outside a crisis, simple internal 70 % against multi 80 %). -/
theorem rate_internal_gap : rate .simple .internal false false + 1000 = rate .multi .internal false false :=
  rfl

/-- Arts. 15 and 19: rate for a programme decided on `decision` by proposers of a Member State
    in the assistance situation `a`. -/
def programmeRate (k : Kind) (m : Market) (crisis : Option Crisis) (a : Assistance)
    (decision : Date) : Nat :=
  rate k m crisis.isSome (a.applies decision)

/-- Arts. 15(1) and 19(1): Union contribution to eligible expenditure (cents). -/
def unionContribution (eligible r : Nat) : Nat := eligible * r / 10000

/-- Arts. 15(1) and 19(1): the remainder borne exclusively by the proposing organisations. -/
def proposerShare (eligible r : Nat) : Nat := eligible - unionContribution eligible r

/-- Helper for Arts. 15 and 19: the contribution never exceeds the eligible expenditure. -/
theorem unionContribution_le (eligible r : Nat) (h : r ≤ 10000) :
    unionContribution eligible r ≤ eligible := by
  unfold unionContribution
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm 10000]
  exact Nat.mul_le_mul_left _ h

/-- Arts. 15(1) and 19(1): contribution and own share add up to the eligible expenditure. -/
theorem contribution_add_share (eligible r : Nat) (h : r ≤ 10000) :
    unionContribution eligible r + proposerShare eligible r = eligible := by
  have := unionContribution_le eligible r h
  unfold proposerShare
  omega

/-- Arts. 15 and 19: the contribution is monotone in the rate. -/
theorem unionContribution_mono (eligible : Nat) {r₁ r₂ : Nat} (h : r₁ ≤ r₂) :
    unionContribution eligible r₁ ≤ unionContribution eligible r₂ :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Art. 15(5): expert fees linked to the selection of programmes are financed in full. -/
def expertFeeRate : Nat := 10000

/-- Art. 15(4): evaluation studies are financed under conditions similar to the simple programme
    concerned (read as the same rate). -/
def studyRate (m : Market) (crisis assisted : Bool) : Nat := simpleRate m crisis assisted

/-! ## Delegation (Art. 22) -/

/-- Art. 22(2): start of the delegation of power. -/
def delegationStart : Date := ⟨2014, 11, 24⟩

/-- Art. 22(2): end of the `k`-th five-year period (k ≥ 1). -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * k)

/-- Art. 22(2): the report is due no later than nine months before the end of the first
    five-year period. -/
def delegationReportDeadline : Date := delegationStart.addMonths 51

/-- Art. 22(2): latest date for opposing the extension at the end of the `k`-th period. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * k - 3)

/-- Art. 22(2): the first period ends on 24 November 2019, the report is due by 24 February 2019
    and an opposition by 24 August 2019. -/
theorem delegation_dates :
    delegationPeriodEnd 1 = ⟨2019, 11, 24⟩ ∧ delegationReportDeadline = ⟨2019, 2, 24⟩ ∧
      oppositionDeadline 1 = ⟨2019, 8, 24⟩ ∧ delegationPeriodEnd 3 = ⟨2029, 11, 24⟩ := by
  decide

/-- Art. 22(5): end of the objection period, two months from notification, four if extended,
    computed under Regulation 1182/71. -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Date :=
  periodEndDate hol notified (.months (if extended then 4 else 2))

/-- Art. 22(5) and Art. 3(4) of Regulation 1182/71: the objection period never ends on a
    weekend or holiday. -/
theorem objectionPeriodEnd_working (hol : List Date) (n : Date) (e : Bool) :
    isWorkingDay hol (periodEnd hol n (.months (if e then 4 else 2))) = true :=
  periodEnd_isWorking hol n _

/-! ## Reports, State aid, repeal and dates (Arts. 26 to 30) -/

/-- Art. 26(1): interim report deadline. -/
def interimReportDeadline : Date := ⟨2018, 12, 31⟩

/-- Art. 26(2): report deadline. -/
def reportDeadline : Date := ⟨2020, 12, 31⟩

/-- Art. 27: national financing related to programmes. -/
inductive NationalFunding where
  /-- Payment by a Member State pursuant to this Regulation; `compliant`: in compliance with it. -/
  | payment (compliant : Bool)
  /-- Contribution from parafiscal charges, mandatory contributions or other financial
      instruments; `selected`: for a programme eligible for Union support selected by the
      Commission. -/
  | parafiscal (selected : Bool)
  /-- Any other national support. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 27: Arts. 107 to 109 TFEU apply to the funding. -/
def stateAidRulesApply : NationalFunding → Bool
  | .payment c => !c
  | .parafiscal s => !s
  | .other => true

/-- Art. 30: publication in the Official Journal (OJ L 317, 4.11.2014). -/
def published : Date := ⟨2014, 11, 4⟩

/-- Art. 30, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 30 and Art. 22(2): entry into force on 24 November 2014, the start of the delegation. -/
theorem entryIntoForce_eq : entryIntoForce = delegationStart := by decide

/-- Art. 30, second paragraph: date of application. -/
def applicationDate : Date := ⟨2015, 12, 1⟩

/-- Arts. 28 and 29(1): the applicable regime. -/
inductive Regime where
  /-- Regulation (EC) No 3/2008. -/
  | reg3_2008
  /-- This Regulation. -/
  | reg1144_2014
  deriving DecidableEq, Repr

/-- Art. 29(1): Regulation 3/2008 continues to apply to measures with funding decided before
    1 December 2015. -/
def regimeFor (fundingDecision : Date) : Regime :=
  if fundingDecision.toDays < applicationDate.toDays then .reg3_2008 else .reg1144_2014

/-- Arts. 29(1) and 30: once this Regulation applies to a decision, it applies to every later
    one. -/
theorem regimeFor_mono {a b : Date} (h : a.toDays ≤ b.toDays) (ha : regimeFor a = .reg1144_2014) :
    regimeFor b = .reg1144_2014 := by
  unfold regimeFor at *
  by_cases hb : b.toDays < applicationDate.toDays
  · have : a.toDays < applicationDate.toDays := by omega
    simp [this] at ha
  · simp [hb]

/-- Arts. 22(2), 26 and 30: dates in order (entry into force, application, interim report,
    first delegation period end, report). -/
theorem dates_in_order :
    entryIntoForce.toDays < applicationDate.toDays ∧
      applicationDate.toDays < interimReportDeadline.toDays ∧
      interimReportDeadline.toDays < (delegationPeriodEnd 1).toDays ∧
      (delegationPeriodEnd 1).toDays < reportDeadline.toDays := by
  decide

end EuLaw.Agriculture.Promotion
