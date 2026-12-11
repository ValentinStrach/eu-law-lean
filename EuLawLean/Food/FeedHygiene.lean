import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Food.FoodHygiene
import EuLawLean.Time.Calendar

/-!
# Feed hygiene, Regulation (EC) No 183/2005

Regulation (EC) No 183/2005 of the European Parliament and of the Council of 12 January 2005
laying down requirements for feed hygiene (OJ L 35, 8.2.2005, p. 1),
ELI <http://data.europa.eu/eli/reg/2005/183/oj>.

Version used: consolidated version 02005R0183-20220128 (28 January 2022), retrieved from CELLAR.
CELLAR records five amending acts, all included in that version: Regulation (EC) No 219/2009
(regulatory procedure with scrutiny), Commission Regulations (EU) No 225/2012 and 2015/1905
(Annex II), Regulation (EU) 2019/4 on medicated feed (Art. 5(1)(c) and (2): veterinary
medicinal products and intermediate products; the version date is its date of application) and
Regulation (EU) 2019/1243 (delegated acts: Arts. 5(3), 10(3), 27, 28 and 30a). CELLAR records no
later amending act. The consolidated text still refers to Art. 48 of Regulation (EC) No
882/2004 (Art. 23) and to Directive 82/471/EEC (Art. 10(1)(a), Annex IV); those references are
modelled as written. Pending proposals were not checked against their text; none is modelled.

Reuse: the feed business test reuses `GeneralFoodLaw.isFoodBusiness` (the definitions of
Regulation 178/2002 apply, Art. 3), the HACCP principles and procedure reuse
`FoodHygiene.Principle` and `FoodHygiene.HaccpProcedure` (Art. 6(2) of this Regulation has the
same seven principles as Art. 5(2) of Regulation 852/2004), and Art. 29 reuses
`GeneralFoodLaw.mustNotify` (Art. 50 of Regulation 178/2002).

Checked figures and rules:
* Art. 2(1): feed business activities from and including primary production up to placing on
  the market, feeding of food-producing animals, imports and exports. Art. 2(2): the five
  exclusions, (a)(i) and (ii) private domestic production of feed, (b) feeding of food-producing
  animals kept for private domestic consumption or for the activities of Art. 1(2)(c) of
  Regulation 852/2004, (c) feeding of animals not kept for food production, (d) direct supply of
  small quantities of primary production at local level by the producer to local farms, (e)
  retailing of pet food. Art. 2(3): national rules may govern the excluded activities.
* Art. 3(f): primary production of feed (only simple physical treatment after harvest).
* Art. 5(1): primary production and associated operations (transport, storage and handling at
  the place of production; transport to an establishment; mixing for the exclusive requirements
  of the own holding without veterinary medicinal products, intermediate products, additives or
  premixtures, silage additives excepted) follow Annex I; Art. 5(2): all other operations,
  including on-farm mixing with those inputs, follow Annex II. Art. 5(6): feed only from
  registered and/or approved establishments.
* Art. 6(1): HACCP for operations other than those of Art. 5(1); Art. 6(2): the seven
  principles (a) to (g); Art. 6(3): review on modification; Art. 6(4): guides may be used.
  Art. 7(1)(b): documents up to date.
* Art. 8(1): Commission report by 8 February 2006. Art. 8(2): operators within the meaning of
  Art. 5(2) prove financial guarantee cover required by Union measures.
* Art. 9(2): notification of every establishment active in production, processing, storage,
  transport or distribution, with a view to registration.
* Art. 10: approval where the establishment carries out an activity of point (1)(a) to (c)
  (Annex IV, Chapters 1 to 3), or where national law (point 2) or a delegated act (point 3)
  requires it. Art. 11: no operation without registration or, where required, approval.
* Art. 13(1): approval only after an on-site visit before start-up. Art. 13(2): conditional
  approval when infrastructure and equipment requirements are met; full approval only after a
  new visit within three months; prolongation on clear progress; at most six months in total.
* Art. 14: suspension until the conditions are met again; after one year, Art. 15 applies.
  Art. 15(a) to (c): revocation grounds. Art. 16: amendment on request.
* Art. 17: traders not holding products on their premises: no on-site visit, declaration.
* Art. 18(1), (2): notification or application by 1 January 2006; Art. 18(3): declaration by
  1 January 2008.
* Art. 19(6): Commission list first in November 2007, then by 30 November each year.
  Annex V, Chapter II: identifying number 'α', ISO code, national reference of at most eight
  alphanumerical characters.
* Arts. 20(3), 21(1), (2), 22(1) to (4), (6): guides, voluntary use, assessment criteria.
* Art. 23(1)(a) to (d): import conditions; Art. 24: interim regime of Art. 6 of Directive
  98/51/EC pending the lists.
* Art. 29: rapid alert system for feed presenting a serious risk to human or animal health or
  to the environment, including feed for animals not kept for food production.
* Art. 30: penalties notified by 8 February 2007.
* Art. 30a(2): delegation for five years from 26 July 2019, tacitly extended for identical
  periods; report nine months and opposition three months before the end of each period.
  Art. 30a(6): objection period two months, extendable by two months.
* Art. 33: Directives 95/69/EC and 98/51/EC repealed from 1 January 2006. Art. 34: entry into
  force on publication (8 February 2005), application from 1 January 2006.
* Annex I, Part A, II.2: the five record items (a) to (e) at primary production.
* Annex IV, Chapters 1 to 3: the additives and products listed.

Assumptions:
* Art. 11: read as requiring the status the Regulation demands, approval where Art. 10 applies
  and registration otherwise; an approved establishment is taken to meet the registration
  requirement (statuses are ordered unregistered < registered < approved).
* Art. 13(2): the initial conditional approval runs for the three months within which the new
  visit must take place; a prolongation extends it, capped at six months in total; a visit
  within a prolonged period may ground full approval. Without full approval or prolongation the
  conditional approval ends.
* Art. 17: for a trader without holding products, the declaration of Art. 17(2) takes the place
  of the on-site visit and grounds approval.
* Art. 14: "within one year" is measured with `Date.addMonths 12` from the day the conditions
  ceased to be met; revocation applies from that day.
* Art. 8(2): "operators within the meaning of Article 5(2)" are those carrying out operations
  other than those of Art. 5(1), the same set as for HACCP; whether Union guarantee measures
  have been adopted is an input.
* Art. 18(3): an establishment that has not declared compliance by 1 January 2008 may no longer
  rely on the transitional regime.
* Annex V, Chapter II: the ISO code is read as the two-letter upper-case ISO 3166 code, and the
  national reference as having at least one character.
* Art. 23 and 24: whether the lists of Art. 23(1)(a) and (b) have been drawn up is an input.

Case law: CELLAR links no judgment to this Regulation; none is cited.
-/

namespace EuLaw.Food.FeedHygiene

open EuLaw.Time

/-! ## Arts. 8(1), 18, 30, 33 and 34: key dates -/

/-- Art. 34: publication in the Official Journal (OJ L 35, 8.2.2005). -/
def published : Date := ⟨2005, 2, 8⟩

/-- Art. 34, first paragraph: entry into force on the date of publication. -/
def entryIntoForce : Date := published

/-- Art. 34, second paragraph: application from 1 January 2006. -/
def application : Date := ⟨2006, 1, 1⟩

/-- Art. 33: Directives 95/69/EC and 98/51/EC are repealed with effect from 1 January 2006. -/
def repealDate : Date := ⟨2006, 1, 1⟩

/-- Art. 18(1), (2): the transitional notification or application for registration is due by
    1 January 2006. -/
def transitionalFilingDue : Date := ⟨2006, 1, 1⟩

/-- Art. 18(3): the declaration that the conditions of the Regulation are met is due by
    1 January 2008. -/
def transitionalDeclarationDue : Date := ⟨2008, 1, 1⟩

/-- Art. 8(1): the Commission report on financial guarantees is due by 8 February 2006. -/
def guaranteeReportDue : Date := ⟨2006, 2, 8⟩

/-- Art. 30: Member States notify their penalty rules by 8 February 2007. -/
def penaltiesNotificationDue : Date := ⟨2007, 2, 8⟩

/-- Art. 8(1): the report is due one year after publication. -/
theorem guaranteeReport_one_year : published.addMonths 12 = guaranteeReportDue := rfl

/-- Art. 30: the penalty rules are due two years after publication. -/
theorem penalties_two_years : published.addMonths 24 = penaltiesNotificationDue := rfl

/-- Arts. 33 and 34: the repeal of the old Directives coincides with the date of application. -/
theorem repeal_at_application : repealDate = application := rfl

/-- Arts. 8(1), 18 and 34: the dates are in order: entry into force, application (and the
    transitional filing date), the guarantee report, the transitional declaration. -/
theorem dates_in_order :
    entryIntoForce < application ∧ transitionalFilingDue = application ∧
      application < guaranteeReportDue ∧ guaranteeReportDue < transitionalDeclarationDue := by
  decide

/-! ## Art. 2: scope -/

/-- Art. 2(1): the three kinds of activity the Regulation applies to. -/
inductive ScopeActivity where
  /-- Art. 2(1)(a): activities of feed business operators at all stages, from primary
      production of feed up to placing on the market. -/
  | feedBusiness
  /-- Art. 2(1)(b): feeding of animals. -/
  | feeding
  /-- Art. 2(1)(c): imports and exports of feed from and to third countries. -/
  | thirdCountryTrade
  deriving DecidableEq, Repr

/-- Art. 2(2): the exclusions. -/
inductive Exclusion where
  /-- (a)(i): private domestic production of feed for food-producing animals kept for private
      domestic consumption. -/
  | privateProductionFoodAnimals
  /-- (a)(ii): private domestic production of feed for animals not kept for food production. -/
  | privateProductionNonFoodAnimals
  /-- (b): feeding of food-producing animals kept for private domestic consumption or for the
      activities of Art. 1(2)(c) of Regulation 852/2004. -/
  | privateDomesticFeeding
  /-- (c): feeding of animals not kept for food production. -/
  | feedingNonFoodAnimals
  /-- (d): direct supply of small quantities of primary production of feed at local level by
      the producer to local farms for use on those farms. -/
  | directSupplySmallLocal
  /-- (e): retailing of pet food. -/
  | petFoodRetail
  deriving DecidableEq, Repr

/-- Art. 2(1), (2): the facts that decide whether an activity is in scope. -/
structure ScopeFacts where
  /-- Art. 2(1): the kind of activity. -/
  activity : ScopeActivity
  /-- Art. 2(2)(a), (b), (c): the animals concerned are kept for food production. -/
  foodProducingAnimals : Bool := true
  /-- Art. 2(2)(a), (b): private domestic production, or animals kept for private domestic
      consumption. -/
  privateDomestic : Bool := false
  /-- Art. 2(2)(b): the animals are kept for the activities of Art. 1(2)(c) of Regulation
      852/2004 (direct supply of small quantities of primary products). -/
  directSupply852 : Bool := false
  /-- Art. 2(2)(d): direct supply of small quantities of primary production at local level by
      the producer to local farms for use on those farms. -/
  smallLocalSupply : Bool := false
  /-- Art. 2(2)(e): the activity is the retailing of pet food. -/
  petFoodRetail : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2): the exclusion that applies, if any. -/
def exclusion (f : ScopeFacts) : Option Exclusion :=
  match f.activity with
  | .feedBusiness =>
      if f.petFoodRetail then some .petFoodRetail
      else if f.smallLocalSupply then some .directSupplySmallLocal
      else if f.privateDomestic then
        (if f.foodProducingAnimals then some .privateProductionFoodAnimals
         else some .privateProductionNonFoodAnimals)
      else none
  | .feeding =>
      if !f.foodProducingAnimals then some .feedingNonFoodAnimals
      else if f.privateDomestic || f.directSupply852 then some .privateDomesticFeeding
      else none
  | .thirdCountryTrade => none

/-- Art. 2(1), (2): the Regulation applies unless an exclusion applies. -/
def inScope (f : ScopeFacts) : Bool := (exclusion f).isNone

/-- Art. 2(3): Member States may lay down rules and guidance for the excluded activities. -/
def nationalRulesAllowed (f : ScopeFacts) : Bool := !inScope f

/-- Art. 2(1)(c): imports and exports of feed are always within scope. -/
theorem thirdCountryTrade_in_scope (f : ScopeFacts) (h : f.activity = .thirdCountryTrade) :
    inScope f = true := by
  simp [inScope, exclusion, h]

/-- Art. 2(1)(a), (2)(e): commercial manufacture of pet food is within scope; only its retail
    (and private domestic production) is excluded. -/
theorem commercial_petFood_in_scope (f : ScopeFacts) (h : f.activity = .feedBusiness)
    (hr : f.petFoodRetail = false) (hs : f.smallLocalSupply = false)
    (hp : f.privateDomestic = false) : inScope f = true := by
  simp [inScope, exclusion, h, hr, hs, hp]

/-- Art. 2(2)(c): feeding animals not kept for food production is always excluded. -/
theorem feeding_nonFood_excluded (f : ScopeFacts) (h : f.activity = .feeding)
    (hn : f.foodProducingAnimals = false) : inScope f = false := by
  simp [inScope, exclusion, h, hn]

/-- Art. 2(3): national rules are allowed exactly for excluded activities. -/
theorem nationalRules_iff (f : ScopeFacts) :
    nationalRulesAllowed f = true ↔ (exclusion f).isSome := by
  unfold nationalRulesAllowed inScope
  cases exclusion f <;> simp

/-! ## Arts. 3(f), 5 and 6: operations, Annexes I and II, HACCP -/

/-- Art. 5(1)(c), (2): inputs that take on-farm mixing out of Annex I. -/
inductive MixingInput where
  /-- Silage additives (the exception in Art. 5(1)(c) and (2)). -/
  | silageAdditive
  /-- Other additives or premixtures of additives. -/
  | additiveOrPremixture
  /-- Veterinary medicinal products or intermediate products (Regulation 2019/4). -/
  | vmpOrIntermediate
  deriving DecidableEq, Repr

/-- Art. 3(f) and Art. 5(1), (2): the operations of a feed business operator. -/
inductive Operation where
  /-- Art. 3(f): primary production of feed (growing, harvesting, rearing, fishing, with at
      most simple physical treatment). -/
  | primaryProduction
  /-- Art. 5(1)(a): transport, storage and handling of primary products at the place of
      production. -/
  | handlingAtPlaceOfProduction
  /-- Art. 5(1)(b): transport of primary products from the place of production to an
      establishment. -/
  | transportToEstablishment
  /-- Art. 5(1)(c), (2): mixing of feed; `ownHoldingOnly` if for the exclusive requirements of
      the own holding; `inputs` lists the additives and medicinal inputs used. -/
  | mixing (ownHoldingOnly : Bool) (inputs : List MixingInput)
  /-- Art. 5(2): any other operation (manufacture, processing, storage elsewhere, distribution,
      placing on the market). -/
  | otherOperation
  deriving DecidableEq, Repr

/-- Art. 5(1): the operation is primary production or an associated operation. -/
def Operation.annexI : Operation → Bool
  | .primaryProduction | .handlingAtPlaceOfProduction | .transportToEstablishment => true
  | .mixing own inputs => own && inputs.all (fun i => i == .silageAdditive)
  | .otherOperation => false

/-- Art. 5(1), (2): the hygiene annex that governs an operation. -/
inductive HygieneAnnex where
  /-- Annex I: primary production. -/
  | annexI
  /-- Annex II: requirements for feed businesses other than at primary production. -/
  | annexII
  deriving DecidableEq, Repr

/-- Art. 5(1), (2): Annex I for the operations of Art. 5(1), Annex II for all others. -/
def annexFor (o : Operation) : HygieneAnnex := if o.annexI then .annexI else .annexII

/-- Art. 6(1): HACCP is required for operations other than those of Art. 5(1). -/
def haccpRequired (o : Operation) : Bool := !o.annexI

/-- Art. 6(1): primary production of feed is exempt from HACCP. -/
theorem primary_production_no_haccp : haccpRequired .primaryProduction = false := rfl

/-- Art. 6(1): every operation of Art. 5(1) is exempt from HACCP. -/
theorem annexI_no_haccp (o : Operation) (h : o.annexI = true) : haccpRequired o = false := by
  simp [haccpRequired, h]

/-- Arts. 5(2) and 6(1): HACCP is required exactly for the operations governed by Annex II. -/
theorem haccp_iff_annexII (o : Operation) : haccpRequired o = true ↔ annexFor o = .annexII := by
  unfold haccpRequired annexFor
  cases o.annexI <;> simp

/-- Art. 5(1)(c), (2): a farmer mixing for the own holding with additives or premixtures (other
    than silage additives) leaves Annex I and needs HACCP. -/
theorem mixing_with_additives_haccp (own : Bool) (inputs : List MixingInput)
    (h : MixingInput.additiveOrPremixture ∈ inputs) :
    haccpRequired (.mixing own inputs) = true := by
  have hall : inputs.all (fun i => i == .silageAdditive) = false := by
    rw [List.all_eq_false]
    exact ⟨_, h, by decide⟩
  simp [haccpRequired, Operation.annexI, hall]

/-- Art. 5(1)(c): mixing for the own holding with silage additives only stays in Annex I. -/
theorem silage_mixing_no_haccp : haccpRequired (.mixing true [.silageAdditive]) = false := by
  decide

/-- Art. 5(2): mixing for third parties is never an Art. 5(1) operation, even without
    additives. -/
theorem mixing_for_market_haccp (inputs : List MixingInput) :
    haccpRequired (.mixing false inputs) = true := by
  simp [haccpRequired, Operation.annexI]

/-- Arts. 6(1) to (4) and 7(1)(b): the HACCP obligation is met if it does not apply or if the
    operator has a compliant procedure (`FoodHygiene.HaccpProcedure`: all seven principles,
    permanent, reviewed after any modification, documents up to date). -/
def haccpCompliant (o : Operation) (p : Option FoodHygiene.HaccpProcedure) : Bool :=
  !haccpRequired o || (p.map FoodHygiene.HaccpProcedure.compliant).getD false

/-- Art. 6(1): a primary producer complies without any HACCP procedure. -/
theorem primary_compliant_without_procedure :
    haccpCompliant .primaryProduction none = true := rfl

/-- Art. 6(1): where HACCP is required, having no procedure is a breach. -/
theorem required_no_procedure (o : Operation) (h : haccpRequired o = true) :
    haccpCompliant o none = false := by
  simp [haccpCompliant, h]

/-- Art. 6(2): where HACCP is required, a procedure missing any of the seven principles is a
    breach. -/
theorem missing_principle_breach (o : Operation) (h : haccpRequired o = true)
    (proc : FoodHygiene.HaccpProcedure) (p : FoodHygiene.Principle)
    (hp : p ∉ proc.implemented) : haccpCompliant o (some proc) = false := by
  simp [haccpCompliant, h, FoodHygiene.missing_principle_noncompliant proc p hp]

/-- Arts. 6(4) and 20(3): using a HACCP guide is voluntary; a procedure taken from a guide is
    judged on the same terms. -/
theorem guide_same_terms (o : Operation) (proc : FoodHygiene.HaccpProcedure) :
    haccpCompliant o (some { proc with source := .guide }) = haccpCompliant o (some proc) := rfl

/-- Art. 6(2): the seven principles of feed HACCP are those of Art. 5(2) of Regulation
    852/2004, all distinct. -/
theorem seven_principles : FoodHygiene.principles.length = 7 := rfl

/-! ## Art. 8: financial guarantees -/

/-- Art. 8(2): operators within the meaning of Art. 5(2) must prove financial guarantee cover,
    once Union measures referred to in Art. 8(1) require it. -/
def guaranteeProofRequired (o : Operation) (unionMeasureAdopted : Bool) : Bool :=
  unionMeasureAdopted && haccpRequired o

/-- Art. 8(2): without a Union measure, there is no proof to submit. -/
theorem no_measure_no_proof (o : Operation) : guaranteeProofRequired o false = false := rfl

/-- Art. 8(2): primary producers (Art. 5(1)) never have to prove cover under Art. 8(2). -/
theorem primary_no_guarantee (b : Bool) :
    guaranteeProofRequired .primaryProduction b = false := by
  cases b <;> rfl

/-! ## Annex IV: additives and products requiring approval -/

/-- Annex IV: the feed additives (Regulation 1831/2003, by category and functional group) and
    the Directive 82/471/EEC products that the Annex names. -/
inductive Substance where
  /-- Nutritional additives, Annex I(3)(a) of Regulation 1831/2003: vitamins A and D. -/
  | vitaminAorD
  /-- Nutritional additives, Annex I(3)(a): other vitamins and provitamins. -/
  | vitaminOther
  /-- Nutritional additives, Annex I(3)(b): compounds of the trace elements Cu or Se. -/
  | traceCuSe
  /-- Nutritional additives, Annex I(3)(b): compounds of other trace elements. -/
  | traceOther
  /-- Nutritional additives of the other functional groups. -/
  | nutritionalOther
  /-- Zootechnical additives, Annex I(4)(d) ('other zootechnical additives'). -/
  | zootechnicalOther
  /-- Zootechnical additives of the other functional groups. -/
  | zootechnicalRest
  /-- Technological additives, Annex I(1)(b) antioxidants, with or without a fixed maximum
      content. -/
  | antioxidant (fixedMaximum : Bool)
  /-- Silage additives (technological). -/
  | silageAdditive
  /-- Other technological additives. -/
  | technologicalOther
  /-- Sensory additives, Annex I(2)(a) colorants: carotenoids and xanthophylls. -/
  | carotenoid
  /-- Other sensory additives. -/
  | sensoryOther
  /-- Coccidiostats and histomonostats. -/
  | coccidiostat
  /-- Antibiotics. -/
  | antibiotic
  /-- Growth promoters. -/
  | growthPromoter
  /-- Directive 82/471/EEC: proteins from bacteria, yeasts, algae or lower fungi;
      `subgroup121` marks subgroup 1.2.1. -/
  | microbialProtein (subgroup121 : Bool)
  /-- Directive 82/471/EEC: co-products of the manufacture of amino acids by fermentation. -/
  | aminoAcidCoProduct
  /-- Any other feed material or product. -/
  | other
  deriving DecidableEq, Repr

/-- Annex IV, Chapter 1: all nutritional and zootechnical additives, antioxidants with a fixed
    maximum content, carotenoids and xanthophylls, microbial proteins (except subgroup 1.2.1)
    and amino acid fermentation co-products. -/
def annexIV1 : Substance → Bool
  | .vitaminAorD | .vitaminOther | .traceCuSe | .traceOther | .nutritionalOther => true
  | .zootechnicalOther | .zootechnicalRest => true
  | .antioxidant fixedMax => fixedMax
  | .carotenoid => true
  | .microbialProtein sub => !sub
  | .aminoAcidCoProduct => true
  | _ => false

/-- Annex IV, Chapter 2: other zootechnical additives (4(d)), antibiotics, coccidiostats and
    histomonostats, growth promoters, vitamins A and D, compounds of Cu and Se. -/
def annexIV2 : Substance → Bool
  | .zootechnicalOther | .antibiotic | .coccidiostat | .growthPromoter => true
  | .vitaminAorD | .traceCuSe => true
  | _ => false

/-- Annex IV, Chapter 3: other zootechnical additives (4(d)), antibiotics, coccidiostats and
    histomonostats, growth promoters. -/
def annexIV3 : Substance → Bool
  | .zootechnicalOther | .antibiotic | .coccidiostat | .growthPromoter => true
  | _ => false

/-- Annex IV: Chapter 3 is contained in Chapter 2. -/
theorem annexIV3_sub_annexIV2 (s : Substance) (h : annexIV3 s = true) : annexIV2 s = true := by
  cases s <;> simp_all [annexIV3, annexIV2]

/-- Annex IV, Chapters 2 and 3: a copper compound makes a premixture subject to approval but not
    a compound feed (counterexample to Chapter 2 = Chapter 3). -/
theorem copper_premixture_not_compound :
    annexIV2 .traceCuSe = true ∧ annexIV3 .traceCuSe = false := ⟨rfl, rfl⟩

/-- Annex IV, Chapter 1: manufacturing coccidiostats is not itself listed in Chapter 1. -/
theorem coccidiostat_not_chapter1 : annexIV1 .coccidiostat = false := rfl

/-- Annex IV, Chapter 1: antioxidants need approval only with a fixed maximum content. -/
theorem antioxidant_fixedMax (b : Bool) : annexIV1 (.antioxidant b) = b := rfl

/-! ## Arts. 9 to 11 and 5(6): registration and approval -/

/-- Art. 10(1): the activities of an establishment relevant to approval. -/
inductive Activity where
  /-- Art. 10(1)(a): manufacturing and/or placing on the market of an additive or product. -/
  | additive (s : Substance)
  /-- Art. 10(1)(b): manufacturing and/or placing on the market of premixtures prepared with
      the listed substances. -/
  | premixture (contents : List Substance)
  /-- Art. 10(1)(c): manufacturing compound feed for the market (`forMarket`) or producing it
      for the exclusive requirements of the own holding, with the listed additives. -/
  | compoundFeed (forMarket : Bool) (contents : List Substance)
  /-- Any other activity. -/
  | otherActivity
  deriving DecidableEq, Repr

/-- Art. 10(1) and Annex IV: the activity needs approval under Union law. -/
def Activity.unionApproval : Activity → Bool
  | .additive s => annexIV1 s
  | .premixture cs => cs.any annexIV2
  | .compoundFeed _ cs => cs.any annexIV3
  | .otherActivity => false

/-- Art. 10(1)(c): compound feed for the own holding needs approval on the same terms as
    compound feed for the market. -/
theorem compound_own_holding_same (cs : List Substance) :
    (Activity.compoundFeed false cs).unionApproval =
      (Activity.compoundFeed true cs).unionApproval := rfl

/-- Art. 10(1)(b), (c): compound feed that needs approval would need it as a premixture with
    the same additives. -/
theorem compound_imp_premixture (own : Bool) (cs : List Substance)
    (h : (Activity.compoundFeed own cs).unionApproval = true) :
    (Activity.premixture cs).unionApproval = true := by
  simp only [Activity.unionApproval, List.any_eq_true] at *
  obtain ⟨x, hx, h3⟩ := h
  exact ⟨x, hx, annexIV3_sub_annexIV2 x h3⟩

/-- Art. 10(1)(b): adding a substance to a premixture never removes the need for approval. -/
theorem premixture_mono (c : Substance) (cs : List Substance)
    (h : (Activity.premixture cs).unionApproval = true) :
    (Activity.premixture (c :: cs)).unionApproval = true := by
  simp only [Activity.unionApproval, List.any_cons, Bool.or_eq_true] at *
  exact Or.inr h

/-- Art. 11: the registration status of an establishment. -/
inductive Status where
  /-- Neither registered nor approved. -/
  | unregistered
  /-- Registered under Art. 9. -/
  | registered
  /-- Approved under Arts. 10 and 13. -/
  | approved
  deriving DecidableEq, Repr

/-- Helper for Art. 11: the order unregistered < registered < approved. -/
def Status.rank : Status → Nat
  | .unregistered => 0
  | .registered => 1
  | .approved => 2

/-- Arts. 9 and 10: an establishment of a feed business. -/
structure Establishment where
  /-- Art. 9(2)(a): the stages at which it is active (stages of Art. 3(16) of Regulation
      178/2002). -/
  stages : List GeneralFoodLaw.Stage
  /-- Art. 10(1): its activities. -/
  activities : List Activity := []
  /-- Art. 10(2): approval is required by the national law of its Member State. -/
  nationalApproval : Bool := false
  /-- Art. 10(3): approval is required by a delegated regulation. -/
  delegatedApproval : Bool := false
  /-- Art. 11: its current status. -/
  status : Status := .unregistered
  deriving DecidableEq, Repr

/-- Art. 10(1) to (3): approval is required. -/
def approvalRequired (e : Establishment) : Bool :=
  e.activities.any Activity.unionApproval || e.nationalApproval || e.delegatedApproval

/-- Art. 9(2)(a) and Art. 3 (Art. 3(5) of Regulation 178/2002, built like the food business of
    Art. 3(2), `GeneralFoodLaw.isFoodBusiness`): every establishment active at some stage of
    the feed chain must be notified with a view to registration. -/
def registrationRequired (e : Establishment) : Bool :=
  GeneralFoodLaw.isFoodBusiness { stages := e.stages }

/-- Art. 11: the status the Regulation requires. -/
def requiredStatus (e : Establishment) : Status :=
  if approvalRequired e then .approved
  else if registrationRequired e then .registered
  else .unregistered

/-- Art. 11: the operator may operate the establishment. -/
def mayOperate (e : Establishment) : Bool := decide ((requiredStatus e).rank ≤ e.status.rank)

/-- Art. 5(6): feed may be sourced only from establishments registered and/or approved as
    required. -/
def maySourceFrom (supplier : Establishment) : Bool := mayOperate supplier

/-- Helper for Art. 11: the required status does not depend on the current status. -/
theorem requiredStatus_status (e : Establishment) (s : Status) :
    requiredStatus { e with status := s } = requiredStatus e := rfl

/-- Art. 11: an approved establishment may always operate. -/
theorem approved_may_operate (e : Establishment) (h : e.status = .approved) :
    mayOperate e = true := by
  unfold mayOperate
  rw [h]
  cases requiredStatus e <;> decide

/-- Art. 11(b): registration alone is not enough where Art. 10 requires approval. -/
theorem registered_insufficient (e : Establishment) (ha : approvalRequired e = true)
    (h : e.status = .registered) : mayOperate e = false := by
  simp [mayOperate, requiredStatus, ha, h, Status.rank]

/-- Art. 11(a): an establishment that must be registered may not operate unregistered. -/
theorem unregistered_cannot_operate (e : Establishment) (hr : registrationRequired e = true)
    (h : e.status = .unregistered) : mayOperate e = false := by
  unfold mayOperate requiredStatus
  rw [h]
  cases ha : approvalRequired e <;> simp [hr, Status.rank]

/-- Art. 11: a higher status never takes away the right to operate. -/
theorem mayOperate_mono (e : Establishment) (s : Status) (hs : e.status.rank ≤ s.rank)
    (h : mayOperate e = true) : mayOperate { e with status := s } = true := by
  simp only [mayOperate, requiredStatus_status, decide_eq_true_eq] at *
  exact decide_eq_true (Nat.le_trans h hs)

/-- Art. 9(2)(a): a primary producer of feed must be registered. -/
theorem primary_producer_registers (e : Establishment)
    (h : GeneralFoodLaw.Stage.primaryProduction ∈ e.stages) : registrationRequired e = true := by
  unfold registrationRequired GeneralFoodLaw.isFoodBusiness
  cases hs : e.stages with
  | nil => rw [hs] at h; cases h
  | cons x xs => rfl

/-- Arts. 6(1) and 9(2): primary producers are exempt from HACCP but not from registration. -/
theorem primary_registers_without_haccp (e : Establishment)
    (h : GeneralFoodLaw.Stage.primaryProduction ∈ e.stages) :
    registrationRequired e = true ∧ haccpRequired .primaryProduction = false :=
  ⟨primary_producer_registers e h, rfl⟩

/-! ## Art. 13 and 17: approval procedure and conditional approval -/

/-- Art. 13(1), (2): the findings of an on-site visit. -/
structure VisitFindings where
  /-- Art. 13(2): all infrastructure and equipment requirements are met. -/
  infrastructureAndEquipment : Bool
  /-- Art. 13(1), (2): the other relevant requirements are met. -/
  otherRequirements : Bool
  deriving DecidableEq, Repr

/-- Art. 13: the decision on an application for approval. -/
inductive ApprovalDecision where
  /-- Art. 13(1): (full) approval. -/
  | full
  /-- Art. 13(2): conditional approval. -/
  | conditional
  /-- No approval. -/
  | refused
  deriving DecidableEq, Repr

/-- Arts. 13(1) and 17: an application for approval. -/
structure Application where
  /-- Art. 17(1): the business acts solely as a trader without holding the products on its
      premises. -/
  traderWithoutHolding : Bool := false
  /-- Art. 17(2): the trader has submitted the declaration of compliance. -/
  declaration : Bool := false
  /-- Art. 13(1): the findings of the on-site visit carried out before start-up, if any. -/
  visitBeforeStartUp : Option VisitFindings := none
  deriving DecidableEq, Repr

/-- Arts. 13(1), (2) and 17: the first decision on an application. -/
def firstDecision (a : Application) : ApprovalDecision :=
  match a.visitBeforeStartUp with
  | some v =>
      if v.infrastructureAndEquipment && v.otherRequirements then .full
      else if v.infrastructureAndEquipment then .conditional
      else .refused
  | none => if a.traderWithoutHolding && a.declaration then .full else .refused

/-- Art. 13(1): without an on-site visit before start-up (and outside Art. 17), there is no
    approval. -/
theorem no_visit_no_approval (a : Application) (ht : a.traderWithoutHolding = false)
    (hv : a.visitBeforeStartUp = none) : firstDecision a = .refused := by
  simp [firstDecision, hv, ht]

/-- Art. 13(1), (2) and 17: full approval needs a visit showing every requirement met, or a
    trader's declaration. -/
theorem full_requires (a : Application) (h : firstDecision a = .full) :
    (∃ v, a.visitBeforeStartUp = some v ∧ v.infrastructureAndEquipment = true ∧
        v.otherRequirements = true) ∨
      (a.visitBeforeStartUp = none ∧ a.traderWithoutHolding = true ∧ a.declaration = true) := by
  unfold firstDecision at h
  cases hv : a.visitBeforeStartUp with
  | none =>
    simp only [hv] at h
    right
    refine ⟨rfl, ?_⟩
    cases ht : a.traderWithoutHolding <;> cases hd : a.declaration <;> simp_all
  | some v =>
    simp only [hv] at h
    left
    refine ⟨v, rfl, ?_⟩
    cases hi : v.infrastructureAndEquipment <;> cases ho : v.otherRequirements <;> simp_all

/-- Art. 13(2): conditional approval only when infrastructure and equipment are in order but
    other requirements are not yet met. -/
theorem conditional_requires (a : Application) (h : firstDecision a = .conditional) :
    ∃ v, a.visitBeforeStartUp = some v ∧ v.infrastructureAndEquipment = true ∧
      v.otherRequirements = false := by
  unfold firstDecision at h
  cases hv : a.visitBeforeStartUp with
  | none =>
    simp only [hv] at h
    cases ht : a.traderWithoutHolding <;> cases hd : a.declaration <;> simp_all
  | some v =>
    simp only [hv] at h
    refine ⟨v, rfl, ?_⟩
    cases hi : v.infrastructureAndEquipment <;> cases ho : v.otherRequirements <;> simp_all

/-- Art. 13(2): a conditional approval, granted on `granted` and prolonged by `extraMonths`. -/
structure ConditionalApproval where
  /-- Art. 13(2): the date conditional approval was granted. -/
  granted : Date
  /-- Art. 13(2), third sentence: the months of prolongation granted. -/
  extraMonths : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 13(2): the length of the conditional approval in months, three plus prolongations,
    at most six in total. -/
def ConditionalApproval.totalMonths (c : ConditionalApproval) : Nat := min (3 + c.extraMonths) 6

/-- Art. 13(2): the date the conditional approval ends. -/
def ConditionalApproval.expiry (c : ConditionalApproval) : Date :=
  c.granted.addMonths c.totalMonths

/-- Art. 13(2), second sentence: the new on-site visit must take place within three months of
    the grant of conditional approval. -/
def ConditionalApproval.revisitDeadline (c : ConditionalApproval) : Date :=
  c.granted.addMonths 3

/-- Art. 13(2), last sentence: conditional approval never exceeds six months in total. -/
theorem totalMonths_le_six (c : ConditionalApproval) : c.totalMonths ≤ 6 :=
  Nat.min_le_right _ _

/-- Art. 13(2): conditional approval lasts at least the three months of the new visit. -/
theorem three_le_totalMonths (c : ConditionalApproval) : 3 ≤ c.totalMonths :=
  Nat.le_min.mpr ⟨by omega, by omega⟩

/-- Art. 13(2): without prolongation, the conditional approval ends at the revisit deadline. -/
theorem expiry_unprolonged (c : ConditionalApproval) (h : c.extraMonths = 0) :
    c.expiry = c.revisitDeadline := by
  simp [ConditionalApproval.expiry, ConditionalApproval.revisitDeadline,
    ConditionalApproval.totalMonths, h]

/-- Art. 13(2): however long the prolongations, the expiry is six months after the grant. -/
theorem expiry_capped (c : ConditionalApproval) (h : 3 ≤ c.extraMonths) :
    c.expiry = c.granted.addMonths 6 := by
  unfold ConditionalApproval.expiry ConditionalApproval.totalMonths
  rw [Nat.min_eq_right (by omega)]

/-- Art. 13(2): the conditional approval does not end before it was granted. -/
theorem granted_le_expiry (c : ConditionalApproval) (hv : c.granted.Valid) :
    c.granted ≤ c.expiry := by
  show c.granted.toDays ≤ (c.granted.addMonths c.totalMonths).toDays
  exact Date.toDays_le_addMonths hv _

/-- Art. 13(2): a new on-site visit during conditional approval. -/
structure FollowUpVisit where
  /-- The date of the visit. -/
  date : Date
  /-- Its findings. -/
  findings : VisitFindings
  /-- Art. 13(2), third sentence: clear progress has been made. -/
  clearProgress : Bool
  deriving DecidableEq, Repr

/-- Art. 13(2): the outcome of a new visit. -/
inductive FollowUpOutcome where
  /-- Full approval. -/
  | full
  /-- The conditional approval is prolonged (new state). -/
  | prolonged (c : ConditionalApproval)
  /-- The conditional approval ends without full approval. -/
  | ended
  deriving DecidableEq, Repr

/-- Art. 13(2): decision after a new visit, with a requested prolongation of `k` months. -/
def followUp (c : ConditionalApproval) (v : FollowUpVisit) (k : Nat) : FollowUpOutcome :=
  if v.date ≤ c.expiry then
    if v.findings.infrastructureAndEquipment && v.findings.otherRequirements then .full
    else if v.clearProgress && decide (c.totalMonths < 6) && decide (0 < k) then
      .prolonged { c with extraMonths := c.extraMonths + k }
    else .ended
  else .ended

/-- Art. 13(2): full approval only if the new visit shows every requirement met. -/
theorem followUp_full (c : ConditionalApproval) (v : FollowUpVisit) (k : Nat)
    (h : followUp c v k = .full) :
    v.findings.infrastructureAndEquipment = true ∧ v.findings.otherRequirements = true := by
  unfold followUp at h
  split at h
  next =>
    split at h
    next hf => simpa using hf
    next =>
      split at h
      next => cases h
      next => cases h
  next => cases h

/-- Art. 13(2): prolongation needs clear progress and room under the six months; the
    prolonged approval stays within six months. -/
theorem followUp_prolonged (c c' : ConditionalApproval) (v : FollowUpVisit) (k : Nat)
    (h : followUp c v k = .prolonged c') :
    v.clearProgress = true ∧ c.totalMonths < 6 ∧ c'.totalMonths ≤ 6 := by
  unfold followUp at h
  split at h
  next =>
    split at h
    next => cases h
    next =>
      split at h
      next hp =>
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hp
        exact ⟨hp.1.1, hp.1.2, totalMonths_le_six c'⟩
      next => cases h
  next => cases h

/-- Art. 13(2), last sentence: once six months are used, no further prolongation. -/
theorem no_prolongation_at_six (c c' : ConditionalApproval) (v : FollowUpVisit) (k : Nat)
    (hc : c.totalMonths = 6) : followUp c v k ≠ .prolonged c' := by
  intro h
  have := (followUp_prolonged c c' v k h).2.1
  omega

/-- Art. 13(2): a visit after the conditional approval has ended cannot ground approval. -/
theorem late_visit_ends (c : ConditionalApproval) (v : FollowUpVisit) (k : Nat)
    (h : c.expiry < v.date) : followUp c v k = .ended := by
  have hn : ¬ (v.date ≤ c.expiry) := Nat.not_le.mpr h
  simp [followUp, hn]

/-! ## Arts. 14 to 16: suspension, revocation, amendment -/

/-- Arts. 14 and 15: the facts known to the competent authority. -/
structure ControlFacts where
  /-- Art. 15(a): the establishment has ceased the activity. -/
  ceased : Bool := false
  /-- Art. 14: the day since which the conditions are no longer fulfilled, if any. -/
  failingSince : Option Date := none
  /-- Art. 15(c): serious deficiencies, or production stopped repeatedly. -/
  seriousOrRepeated : Bool := false
  /-- Art. 15(c): the operator provides adequate guarantees for future production. -/
  adequateGuarantees : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 14 and 15: the measure the competent authority must take. -/
inductive Measure where
  /-- No measure. -/
  | noMeasure
  /-- Art. 14: temporary suspension. -/
  | suspend
  /-- Art. 15: revocation. -/
  | revoke
  deriving DecidableEq, Repr

/-- Art. 15(a), (c): grounds for revocation that do not depend on time. -/
def immediateRevocation (f : ControlFacts) : Bool :=
  f.ceased || (f.seriousOrRepeated && !f.adequateGuarantees)

/-- Arts. 14 and 15(b): suspension while the conditions are not met, revocation once they have
    not been met for one year. -/
def measure (f : ControlFacts) (asOf : Date) : Measure :=
  if immediateRevocation f then .revoke
  else
    match f.failingSince with
    | some s => if s.addMonths 12 ≤ asOf then .revoke else .suspend
    | none => .noMeasure

/-- Art. 15(a): ceasing the activity always leads to revocation. -/
theorem ceased_revoke (f : ControlFacts) (asOf : Date) (h : f.ceased = true) :
    measure f asOf = .revoke := by
  simp [measure, immediateRevocation, h]

/-- Art. 14, second paragraph: within the year, the measure is suspension, not revocation. -/
theorem suspend_within_year (f : ControlFacts) (s asOf : Date)
    (hi : immediateRevocation f = false) (hs : f.failingSince = some s)
    (h : asOf < s.addMonths 12) : measure f asOf = .suspend := by
  have hn : ¬ (s.addMonths 12 ≤ asOf) := Nat.not_le.mpr h
  simp [measure, hi, hs, hn]

/-- Arts. 14 and 15(b): once revocation is due, it stays due. -/
theorem revoke_persists (f : ControlFacts) {a b : Date} (hab : a ≤ b)
    (h : measure f a = .revoke) : measure f b = .revoke := by
  unfold measure at h ⊢
  cases hi : immediateRevocation f
  · simp only [hi, Bool.false_eq_true, ↓reduceIte] at h ⊢
    cases hs : f.failingSince with
    | none => simp [hs] at h
    | some s =>
      simp only [hs] at h ⊢
      by_cases h1 : s.addMonths 12 ≤ a
      · have h2 : s.addMonths 12 ≤ b := Nat.le_trans h1 hab
        simp [h2]
      · simp [h1] at h
  · simp

/-- Art. 14: once the conditions are met again (and no Art. 15 ground applies), the suspension
    ends. -/
theorem conditions_met_no_measure (f : ControlFacts) (asOf : Date)
    (hi : immediateRevocation f = false) (hs : f.failingSince = none) :
    measure f asOf = .noMeasure := by
  simp [measure, hi, hs]

/-- Art. 16: on request, the registration or approval is amended to add activities or replace
    them, where the establishment has shown the capacity. -/
def amendActivities (current added : List Activity) (capacityShown replace : Bool) :
    List Activity :=
  if capacityShown then (if replace then added else current ++ added) else current

/-- Art. 16: without demonstrated capacity, nothing changes. -/
theorem amend_needs_capacity (current added : List Activity) (r : Bool) :
    amendActivities current added false r = current := rfl

/-! ## Art. 18: transitional measures -/

/-- Art. 18(1), (2): the position under Directive 95/69/EC. -/
inductive PriorStatus where
  /-- Art. 18(1): approved and/or registered under Directive 95/69/EC. -/
  | under9569
  /-- Art. 18(2): neither, but registration required under this Regulation. -/
  | newlyCovered
  deriving DecidableEq, Repr

/-- Art. 18(1), (2): the document to submit: a notification or an application. -/
def transitionalDocument : PriorStatus → String
  | .under9569 => "notification"
  | .newlyCovered => "application for registration"

/-- Art. 18: a transitional case. -/
structure TransitionalCase where
  /-- Art. 18(1), (2): the position under Directive 95/69/EC. -/
  prior : PriorStatus
  /-- Art. 18(1), (2): the date of the notification or application, if any. -/
  filedOn : Option Date := none
  /-- Art. 18(3): the date of the declaration of compliance, if any. -/
  declaredOn : Option Date := none
  deriving DecidableEq, Repr

/-- Helper for Art. 18: a document filed on or before the deadline. -/
def filedBy (d : Option Date) (due : Date) : Bool :=
  match d with
  | some x => decide (x ≤ due)
  | none => false

/-- Art. 18(1) to (3): the establishment may continue its activities on `asOf`. -/
def mayContinue (c : TransitionalCase) (asOf : Date) : Bool :=
  filedBy c.filedOn transitionalFilingDue &&
    (decide (asOf ≤ transitionalDeclarationDue) || filedBy c.declaredOn transitionalDeclarationDue)

/-- Art. 18(1), (2): the filing deadline is the same for both groups. -/
theorem mayContinue_prior_irrelevant (c : TransitionalCase) (p : PriorStatus) (d : Date) :
    mayContinue { c with prior := p } d = mayContinue c d := rfl

/-- Art. 18(1), (2): without a notification or application, no continuation. -/
theorem no_filing_no_continuation (c : TransitionalCase) (d : Date) (h : c.filedOn = none) :
    mayContinue c d = false := by
  simp [mayContinue, filedBy, h]

/-! ## Art. 19 and Annex V: lists and identifying numbers -/

/-- Annex V, Chapter II: the identifying number of an approved feed business. -/
structure IdentifyingNumber where
  /-- Point 1: the character 'α' (the business is approved). -/
  alpha : Bool
  /-- Point 2: the ISO code of the Member State or third country. -/
  isoCode : String
  /-- Point 3: the national reference number. -/
  nationalRef : String
  deriving DecidableEq, Repr

/-- Annex V, Chapter II: the number is well formed: 'α', a two-letter upper-case ISO code and a
    national reference of one to eight alphanumerical characters. -/
def IdentifyingNumber.wellFormed (n : IdentifyingNumber) : Bool :=
  n.alpha && n.isoCode.length == 2 && n.isoCode.all Char.isUpper &&
    decide (0 < n.nationalRef.length) && decide (n.nationalRef.length ≤ 8) &&
    n.nationalRef.all Char.isAlphanum

/-- Annex V, Chapter II: the number as printed. -/
def IdentifyingNumber.render (n : IdentifyingNumber) : String :=
  (if n.alpha then "α" else "") ++ n.isoCode ++ n.nationalRef

/-- Art. 19(6): the date by which the Commission makes the compiled list public in year `y`
    (first in November 2007). -/
def compiledListDue (y : Nat) : Option Date := if y < 2007 then none else some ⟨y, 11, 30⟩

/-! ## Arts. 20 to 22: guides to good practice -/

/-- Art. 21(1), (2): a national guide. -/
structure NationalGuide where
  /-- Art. 21(1)(a): developed in consultation with interested parties. -/
  consulted : Bool
  /-- Art. 21(1)(b): regard to the Codex Alimentarius codes of practice. -/
  codex : Bool
  /-- Art. 21(1)(c): the guide concerns primary production of feed. -/
  concernsPrimary : Bool
  /-- Art. 21(1)(c): regard to Annex I. -/
  annexI : Bool
  /-- Art. 21(2)(b): practicable for the sectors concerned. -/
  practicable : Bool
  /-- Art. 21(2)(c): suitable for compliance with Arts. 4, 5 and 6. -/
  suitable : Bool
  deriving DecidableEq, Repr

/-- Art. 21(2): the Member State's assessment of a national guide. -/
def NationalGuide.passes (g : NationalGuide) : Bool :=
  g.consulted && g.codex && (!g.concernsPrimary || g.annexI) && g.practicable && g.suitable

/-- Art. 21(1)(c): a guide on primary production that ignores Annex I fails. -/
theorem primary_guide_needs_annexI (g : NationalGuide) (hp : g.concernsPrimary = true)
    (ha : g.annexI = false) : g.passes = false := by
  simp [NationalGuide.passes, hp, ha]

/-- Art. 22(1) to (4): a Community guide. -/
structure CommunityGuide where
  /-- Art. 22(1): the Committee was consulted before development. -/
  committeeConsulted : Bool
  /-- Art. 22(2)(a): developed by or with European feed business sectors and other parties. -/
  sectorsInvolved : Bool
  /-- Art. 22(2)(b): in collaboration with affected parties, including competent authorities. -/
  authoritiesInvolved : Bool
  /-- Art. 22(3)(a): regard to the Codex Alimentarius. -/
  codex : Bool
  /-- Art. 22(3)(b): the guide concerns primary production of feed. -/
  concernsPrimary : Bool
  /-- Art. 22(3)(b): regard to Annex I. -/
  annexI : Bool
  /-- Art. 22(4)(b): practicable throughout the Community. -/
  practicable : Bool
  /-- Art. 22(4)(c): suitable for compliance with Arts. 4, 5 and 6. -/
  suitable : Bool
  deriving DecidableEq, Repr

/-- Art. 22(4): the Committee's assessment; Art. 22(6): a guide passing it is published in the
    C series. -/
def CommunityGuide.passes (g : CommunityGuide) : Bool :=
  g.committeeConsulted && g.sectorsInvolved && g.authoritiesInvolved && g.codex &&
    (!g.concernsPrimary || g.annexI) && g.practicable && g.suitable

/-! ## Arts. 23 and 24: imports -/

/-- Art. 23(1)(c): who produced the feed. -/
inductive Producer where
  /-- The listed establishment of dispatch. -/
  | dispatchEstablishment
  /-- Another establishment on the list of Art. 23(1)(b). -/
  | otherListed
  /-- An establishment in the Union. -/
  | union
  /-- An unlisted third-country establishment. -/
  | unlisted
  deriving DecidableEq, Repr

/-- Art. 23(1)(d): the standard the feed satisfies. -/
inductive Standard where
  /-- (i) this Regulation and other Union feed law. -/
  | unionRequirements
  /-- (ii) conditions recognised as at least equivalent. -/
  | recognisedEquivalent
  /-- (iii) the requirements of a specific agreement with the exporting country. -/
  | specificAgreement
  /-- None of them. -/
  | noStandard
  deriving DecidableEq, Repr

/-- Art. 23(1): an import of feed. -/
structure ImportFacts where
  /-- (a) the third country of dispatch is listed. -/
  countryListed : Bool
  /-- (b) the establishment of dispatch is listed. -/
  establishmentListed : Bool
  /-- (c) the producer. -/
  producer : Producer
  /-- (d) the standard met. -/
  standard : Standard
  /-- (d)(iii): a specific agreement with the exporting country exists. -/
  agreementExists : Bool := false
  deriving DecidableEq, Repr

/-- Art. 23(1)(c): the producer condition. -/
def Producer.ok : Producer → Bool
  | .unlisted => false
  | _ => true

/-- Art. 23(1)(d): the standard condition; (iii) only where an agreement exists. -/
def Standard.ok (agreement : Bool) : Standard → Bool
  | .unionRequirements | .recognisedEquivalent => true
  | .specificAgreement => agreement
  | .noStandard => false

/-- Art. 23(1): all four conditions are met. -/
def art23Met (i : ImportFacts) : Bool :=
  i.countryListed && i.establishmentListed && i.producer.ok && i.standard.ok i.agreementExists

/-- Arts. 23(1) and 24: once the lists exist, Art. 23 governs; until then, the conditions of
    Art. 6 of Directive 98/51/EC. -/
def importAllowed (listsDrawnUp interimConditions : Bool) (i : ImportFacts) : Bool :=
  if listsDrawnUp then art23Met i else interimConditions

/-- Art. 23(1)(a): once the lists exist, feed from an unlisted country cannot be imported. -/
theorem unlisted_country_barred (b : Bool) (i : ImportFacts) (h : i.countryListed = false) :
    importAllowed true b i = false := by
  simp [importAllowed, art23Met, h]

/-- Art. 23(1)(d)(iii): a specific agreement counts only where one exists. -/
theorem agreement_needs_agreement : Standard.ok false .specificAgreement = false := rfl

/-- Art. 24: pending the lists, only the interim conditions matter. -/
theorem interim_ignores_lists (b : Bool) (i : ImportFacts) : importAllowed false b i = b := rfl

/-! ## Art. 29: rapid alert system -/

/-- Art. 29: the risk presented by a specific feed. -/
structure FeedRisk where
  /-- The risk is serious. -/
  serious : Bool
  /-- To human health. -/
  human : Bool
  /-- To animal health. -/
  animal : Bool
  /-- To the environment. -/
  environment : Bool
  /-- The feed is for animals not kept for food production (irrelevant under Art. 29). -/
  petFood : Bool := false
  deriving DecidableEq, Repr

/-- Art. 29: Art. 50 of Regulation 178/2002 applies. -/
def rasffApplies (r : FeedRisk) : Bool := r.serious && (r.human || r.animal || r.environment)

/-- Art. 29 with Art. 50(3) of Regulation 178/2002: a Member State measure must be notified. -/
def memberStateMustNotify (r : FeedRisk) (a : GeneralFoodLaw.MSAction) : Bool :=
  rasffApplies r && GeneralFoodLaw.mustNotify a

/-- Art. 29: feed for animals not kept for food production is covered on the same terms. -/
theorem petFood_rasff (r : FeedRisk) (b : Bool) :
    rasffApplies { r with petFood := b } = rasffApplies r := rfl

/-- Art. 29: a serious risk to animal health alone triggers the system. -/
theorem animal_health_suffices (r : FeedRisk) (hs : r.serious = true) (ha : r.animal = true) :
    rasffApplies r = true := by
  simp [rasffApplies, hs, ha]

/-! ## Art. 30a: delegated acts -/

/-- Art. 30a(2): the delegation starts on 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 30a(2): the end of the `k`-th five-year period (k = 0 for the first). -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 30a(2): the Commission report is due nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 30a(2): Parliament or Council oppose the extension at the latest three months before
    the end of the period. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 30a(6): the objection period, two months from notification, extended by two months at
    the initiative of Parliament or Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 30a(2): first period ends 26 July 2024; report by 26 October 2023; opposition by
    26 April 2024. -/
theorem first_period :
    delegationPeriodEnd 0 = ⟨2024, 7, 26⟩ ∧ delegationReportDue 0 = ⟨2023, 10, 26⟩ ∧
      oppositionDeadline 0 = ⟨2024, 4, 26⟩ := ⟨rfl, rfl, rfl⟩

/-- Art. 30a(2): in the first two periods, report before opposition deadline before end. -/
theorem delegation_order :
    delegationReportDue 0 < oppositionDeadline 0 ∧ oppositionDeadline 0 < delegationPeriodEnd 0 ∧
      delegationReportDue 1 < oppositionDeadline 1 ∧
      oppositionDeadline 1 < delegationPeriodEnd 1 := by
  decide

/-! ## Annex I, Part A, II: records at primary production -/

/-- Annex I, Part A, II.2: the records a primary producer keeps in particular. -/
inductive PrimaryRecord where
  /-- (a) use of plant protection products and biocides. -/
  | plantProtection
  /-- (b) use of genetically modified seeds. -/
  | gmSeeds
  /-- (c) occurrence of pests or diseases affecting safety. -/
  | pestsOrDiseases
  /-- (d) results of analyses relevant to feed safety. -/
  | analyses
  /-- (e) source and quantity of each input and destination and quantity of each output. -/
  | inputsOutputs
  deriving DecidableEq, Repr

/-- Annex I, Part A, II.2: the five record items. -/
def primaryRecords : List PrimaryRecord :=
  [.plantProtection, .gmSeeds, .pestsOrDiseases, .analyses, .inputsOutputs]

/-- Annex I, Part A, II.2: the records kept are complete. -/
def recordsComplete (kept : List PrimaryRecord) : Bool := primaryRecords.all (· ∈ kept)

/-- Annex I, Part A, II.2: there are five record items. -/
theorem five_records : primaryRecords.length = 5 := rfl

end EuLaw.Food.FeedHygiene
