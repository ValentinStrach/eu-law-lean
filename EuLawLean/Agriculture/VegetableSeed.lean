import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Agriculture.VarietiesCatalogue

/-!
# Marketing of vegetable seed, Directive 2002/55/EC

Council Directive 2002/55/EC of 13 June 2002 on the marketing of vegetable seed (OJ L 193,
20.7.2002, p. 33), ELI <http://data.europa.eu/eli/dir/2002/55/oj>, consolidated version
02002L0055-20241224,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0055-20241224>, retrieved from
CELLAR in December 2026. Amendments checked: M1 Directive 2003/61/EC, M2 Regulation (EC)
No 1829/2003 (Arts. 4(3) and 7(5)), M3 Directive 2004/117/EC (examination under official
supervision, Arts. 2(4) and 25(1a)), M4 Directive 2006/124/EC (Annex II and III rows for Allium
fistulosum, Allium sativum, Allium schoenoprasum, Rheum rhabarbarum, Zea mays), M5 Directive
2009/74/EC (Annex II(c) super-sweet maize, Annex III lot weights), M6 Implementing Directive
2013/45/EU (Solanum lycopersicum), M7 Implementing Directive (EU) 2016/317 (serial number on
labels), M8 Implementing Directive (EU) 2019/990 (groups in Annexes II and III), M9 Implementing
Directive (EU) 2020/177 (pests, Annex I(5), Annex II(2) and (3)(b)), M10 Implementing Directive
(EU) 2020/432 (definition of vegetables, Art. 2(1)(b)), M11 Implementing Directive (EU) 2021/971
(Annex I(3a)), M12 Implementing Directive (EU) 2024/3010 (ToBRFV row of Annex II(3)(b)), and the
2003 Act of Accession. CELLAR records no amending act after the consolidated version.
Pending proposals were not checked against their text; none is modelled.

Durations of acceptance, renewal, sell-off periods, distinctness against varieties known in the
Community, revocation and the Art. 18 time limit are worded as in Directive 2002/53/EC, so this
module reuses `EuLaw.Agriculture.VarietiesCatalogue` for them. Percentages are in basis points
(97 % = 9 700), weights in grams or kilograms, distances in metres.

## Checked figures and rules
* Art. 1: production with a view to marketing and marketing of vegetable seed; not seed shown to
  be intended for export to third countries.
* Art. 2(1)(a): marketing is any disposal aimed at commercial exploitation of seed to third
  parties; supply to official testing bodies, to processors or packers who do not acquire title,
  and to providers producing industrial raw materials without title to seed or harvest, is not.
* Art. 2(1)(b): the list of species and groups (as replaced by 2020/432).
* Art. 2(1)(c): basic seed: breeder maintenance, intended for certified seed, Annexes I and II
  (subject to Art. 22), official examination (Annex II also under official supervision).
  Art. 2(1)(d): certified seed: directly from basic seed (or an earlier generation at the
  breeder's request), mainly for vegetable production, Annexes I and II (subject to Art. 22(b)),
  examination, official post-control. Art. 2(1)(e): standard seed: sufficient varietal identity
  and purity, mainly for vegetable production, Annex II, official post-control. Art. 2 defines no
  "pre-basic seed"; that description is the one of Art. 35 for bred seed of generations prior to
  basic seed (Art. 21).
* Art. 2(1)(g): EC small packages up to 5 kg (legumes), 500 g (the species listed in (ii)),
  100 g (other species).
* Art. 2(4)(A)(c), (B)(e) and Art. 25(1a)(e): at least 5 % official check inspection, check
  testing and check sampling.
* Art. 3(1): no certification, verification or marketing unless the variety is officially
  accepted in one or more Member States. Art. 3(2)(b): varieties whose seed may be verified only
  as standard seed. Art. 3(4): acceptance elsewhere may count as national acceptance.
* Art. 4(1): distinct, stable, sufficiently uniform; industrial chicory also of satisfactory
  value for cultivation and use. Art. 4(2) and 7(4): GM measures and environmental risk
  assessment, and until the Council Regulation referred to in Art. 7(4)(b) a marketing consent
  under Directive 90/220/EEC. Art. 4(3): approval under Regulation 1829/2003 for GM food or feed
  use. Art. 7(5): authorisation for food or feed use. Art. 4(4) and Art. 44: conservation
  derogation from the first subparagraph of Art. 4(1); Art. 44(3)(a): exemption from official
  examination where unofficial results suffice.
* Art. 5: distinctness, stability, uniformity (same wording as Art. 5 of Directive 2002/53/EC,
  with the two common catalogues as varieties known in the Community).
* Art. 12(1): acceptance valid until the end of the tenth calendar year following acceptance;
  Art. 12(2): renewal, application not later than two years before expiry except for plant
  genetic resources (Art. 44); Art. 12(3): provisional extension. (The duration is in Art. 12,
  not in Art. 15.)
* Art. 14: mandatory and optional revocation. Art. 15(1): deletion; Art. 15(2): national period
  up to 30 June of the third year after expiry, and for common-catalogue varieties the period
  expiring last applies everywhere unless the seed was subject to a varietal marketing
  restriction.
* Art. 16(1): no varietal marketing restrictions from the Art. 17 publication; Art. 16(2):
  authorisation on (a) plant health, (b) risk for human health or the environment, procedure of
  Art. 46(2) or, for GM varieties, Art. 46(3). Art. 17: publication in the C series of the list
  of varieties free of varietal restrictions; GM varieties indicated. Art. 18: prohibition for a
  common-catalogue variety, interim prohibition on imminent danger, decision within three
  months.
* Art. 20(1): industrial chicory only as officially certified basic or certified seed;
  Art. 20(2): other species also as standard seed; Art. 20(3) and Art. 34(2): measures requiring
  certification for certain species. Art. 21: bred seed of generations prior to basic seed, and
  seed as grown marketed for processing with identity ensured.
* Art. 22(a): basic seed not meeting the Annex II germination, with a supplier's guarantee;
  Art. 22(b): basic or certified seed certified before the germination examination is concluded,
  marketed as far as the first buyer; not for seed imported from third countries.
* Art. 23(1)(a): small quantities for scientific or selection purposes; Art. 23(1)(b): varieties
  for which an application for inclusion in a national catalogue was submitted.
* Art. 25(2) and Annex III: maximum lot weights 30 t (Phaseolus coccineus, Phaseolus vulgaris,
  Pisum sativum, Vicia faba), 20 t (seeds not smaller than a grain of wheat), 10 t (smaller),
  exceedable by at most 5 %; minimum sample weights per species; for F1 hybrids down to a quarter,
  but at least 5 g and 400 seeds.
* Arts. 26 and 27: homogeneous lots in sealed packages; official sealing for basic and certified
  seed other than small packages; sealing by the person responsible for the labels for standard
  seed and small packages of certified seed, with a lead or equivalent device except for small
  packages.
* Art. 28(1): official label, white for basic seed and blue for certified seed (except small
  packages of certified seed); official document of the same colour. Art. 28(3): supplier's label
  blue for small packages of certified seed and dark yellow for standard seed. Art. 35(c):
  pre-basic seed, white label with a diagonal violet line. Art. 38(2): brown for varieties not in
  the catalogues. Annex V(B): grey for seed not finally certified.
* Annex IV(A): items 1 to 12 of the official label (2a serial number inserted by 2016/317), at
  least 110 x 67 mm. Annex IV(B): items 1 to 10 of the supplier's label; small packages may mark
  certified seed "C" or "Z" and standard seed "ST"; declared weight not required for small
  packages up to 500 g; 110 x 67 mm except small packages.
* Arts. 31 and 32: GM indication and chemical treatment on the labels.
* Art. 33: experiments of at most seven years. Art. 39(2): particulars for imports exceeding two
  kilograms. Art. 41(1): records kept for at least three years, samples for at least two years.
* Annex I(2): basic seed at least one official field inspection; certified seed at least one
  field inspection, officially controlled by check inspection of at least 20 % of the crop.
  Annex I(4): isolation distances (Beta vulgaris 1 000, 1 000/600, 600/300 m; Brassica
  1 000/600, 500/300 m; industrial chicory 1 000, 600/300 m; other species 500/300, 300/100 m).
* Annex II(3)(a): one table of minimum analytical purity, maximum content of seeds of other plant
  species and minimum germination per species, transcribed in full; it does not distinguish
  between basic, certified and standard seed. Annex II(3)(b): RNQP thresholds, all 0 %.
  Annex II(3)(c): super-sweet sweet corn 80 % germination.
* Art. 52: entry into force on the twentieth day following publication (9 August 2002).

## Assumptions
* Art. 3(1) applies to every route of Arts. 20 to 23(1)(a); only Art. 23(1)(b) (varieties under
  application) and an Art. 38 decision (varieties not in the catalogues) dispense with
  acceptance.
* Seed of a variety under Art. 3(2)(b) cannot be certified as basic or certified seed nor be
  marketed as pre-basic seed.
* Pre-basic seed (Art. 35(a)) is taken to meet Annex I as for basic seed and Annex II, on
  official examination.
* Annex I(2): an official field inspection of the crop also counts as the official control of a
  field inspection for certified seed.
* Annex II(1) "sufficient varietal identity and varietal purity" is the same input as
  Art. 2(1)(e)(i).
* Art. 2(1)(g): "onions" is Allium cepa (both groups); "turnips" is the Vegetable Turnip Group of
  Brassica rapa; "legumes" are the Phaseolus, Pisum and Vicia species of Art. 2(1)(b).
* Annex IV(B)(9): small packages "up to 500 grams" means a net content of at most 500 g.
* The Art. 22 conditions (guarantee, provisional report, first consignee) are folded into the
  choice of derogation.
* Art. 27(1): the exception for small packages concerns certified seed only (Art. 27(4) gives a
  separate, optional national exception for small packages of basic seed), so basic seed in
  small packages is sealed officially.
* In the decision procedure an Art. 38 decision and an Art. 23(1)(b) authorisation are checked
  first and prevail over the other routes, since both cover seed of varieties not (yet)
  accepted.
* Annex IV(A)(II) has no small-package exemption: the 110 x 67 mm minimum is waived only for
  supplier's labels on small packages (Annex IV(B)(II)).

Not modelled: field inspection and seed-testing licensing details (Art. 2(4) beyond the 5 %
shares), equal treatment of varieties (Art. 6), names and files (Arts. 8 to 11, 13), more
stringent national requirements (Art. 24), homogeneity of lots and small-quantity derogations
(Art. 26), identity of small packages (Art. 29), supplier's labels by implementing act
(Art. 30), third-country equivalence and certification of seed harvested elsewhere (Arts. 36,
37), post-control sanctions (Art. 42), comparative trials (Art. 43), the Art. 44 and 48 specific
conditions beyond the acceptance derogation, the committee procedure beyond the choice between
Art. 46(2) and (3), final provisions (Arts. 45, 47 to 51, 53), Annex VI and VII. The Annex II
germination for Beta vulgaris is in clusters; the module does not distinguish clusters from pure
seed. Pending proposals were not checked against their text; none is modelled.

CJEU: C-59/11 Association Kokopelli (12 July 2012), read on CELLAR: consideration of the question
disclosed no factor affecting the validity of Directive 2002/55/EC (and of Directive 2009/145/EC);
the requirement of acceptance in the catalogues (Art. 3(1)) is therefore modelled as valid.
-/

namespace EuLaw.Agriculture.VegetableSeed

open EuLaw.Time

/-! ## Scope and marketing (Arts. 1 and 2(1)(a)) -/

/-- Art. 2(1)(a): a supply of seed to a third party. -/
structure Supply where
  /-- Art. 2(1)(a), first subparagraph: sale, holding with a view to sale, offer for sale or any
      disposal, supply or transfer aimed at commercial exploitation of seed to third parties. -/
  commercialExploitation : Bool
  /-- Art. 2(1)(a), second subparagraph, first indent: supply to official testing and inspection
      bodies. -/
  toOfficialTesting : Bool
  /-- Art. 2(1)(a), second subparagraph, second indent: supply to a provider of processing or
      packaging services who does not acquire title. -/
  toProcessorWithoutTitle : Bool
  /-- Art. 2(1)(a), third subparagraph: supply to a provider of services for the production of
      agricultural raw materials for industrial purposes, without title to the seed or the
      harvest. -/
  industrialContractWithoutTitle : Bool
  /-- Art. 1, second paragraph: seed shown to be intended for export to third countries. -/
  exportToThirdCountry : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): the supply is marketing. -/
def isMarketing (s : Supply) : Bool :=
  s.commercialExploitation && !s.toOfficialTesting && !s.toProcessorWithoutTitle &&
    !s.industrialContractWithoutTitle

/-- Art. 1: the Directive applies to the supply (marketing, not for export). -/
def marketingInScope (s : Supply) : Bool := !s.exportToThirdCountry && isMarketing s

/-- Art. 1, second paragraph: seed shown to be for export to third countries is outside the
    Directive. -/
theorem export_outOfScope (s : Supply) (h : s.exportToThirdCountry = true) :
    marketingInScope s = false := by
  simp [marketingInScope, h]

/-- Art. 2(1)(a), second subparagraph: supply to official testing bodies is not marketing. -/
theorem testing_not_marketing (s : Supply) (h : s.toOfficialTesting = true) :
    isMarketing s = false := by
  simp [isMarketing, h]

/-! ## Species (Art. 2(1)(b)) -/

/-- Art. 2(1)(b), as replaced by Implementing Directive 2020/432: the vegetable species, split
    into the groups that Annexes II and III treat separately. -/
inductive Species where
  /-- Allium cepa L. (Cepa Group, Aggregatum Group). -/
  | alliumCepa
  /-- Allium fistulosum L. -/
  | alliumFistulosum
  /-- Allium porrum L. -/
  | alliumPorrum
  /-- Allium sativum L. -/
  | alliumSativum
  /-- Allium schoenoprasum L. -/
  | alliumSchoenoprasum
  /-- Anthriscus cerefolium (L.) Hoffm. -/
  | anthriscusCerefolium
  /-- Apium graveolens L. -/
  | apiumGraveolens
  /-- Asparagus officinalis L. -/
  | asparagusOfficinalis
  /-- Beta vulgaris L., Garden Beet Group. -/
  | betaGardenBeet
  /-- Beta vulgaris L., Leaf Beet Group. -/
  | betaLeafBeet
  /-- Brassica oleracea L., Cauliflower Group. -/
  | brassicaOleraceaCauliflower
  /-- Brassica oleracea L., other groups. -/
  | brassicaOleraceaOther
  /-- Brassica rapa L., Chinese Cabbage Group. -/
  | brassicaRapaChineseCabbage
  /-- Brassica rapa L., Vegetable Turnip Group. -/
  | brassicaRapaTurnip
  /-- Capsicum annuum L. -/
  | capsicumAnnuum
  /-- Cichorium intybus L., Witloof Chicory Group and Leaf Chicory Group. -/
  | cichoriumIntybusLeaf
  /-- Cichorium intybus L., Industrial (Root) Chicory Group. -/
  | cichoriumIntybusIndustrial
  /-- Cichorium endivia L. -/
  | cichoriumEndivia
  /-- Citrullus lanatus (Thunb.) Matsum. et Nakai. -/
  | citrullusLanatus
  /-- Cucumis melo L. -/
  | cucumisMelo
  /-- Cucumis sativus L. -/
  | cucumisSativus
  /-- Cucurbita maxima Duchesne. -/
  | cucurbitaMaxima
  /-- Cucurbita pepo L. -/
  | cucurbitaPepo
  /-- Cynara cardunculus L. -/
  | cynaraCardunculus
  /-- Daucus carota L. -/
  | daucusCarota
  /-- Foeniculum vulgare Mill. -/
  | foeniculumVulgare
  /-- Lactuca sativa L. -/
  | lactucaSativa
  /-- Solanum lycopersicum L. -/
  | solanumLycopersicum
  /-- Petroselinum crispum (Mill.) Nyman ex A. W. Hill. -/
  | petroselinumCrispum
  /-- Phaseolus coccineus L. -/
  | phaseolusCoccineus
  /-- Phaseolus vulgaris L. -/
  | phaseolusVulgaris
  /-- Pisum sativum L. -/
  | pisumSativum
  /-- Raphanus sativus L. -/
  | raphanusSativus
  /-- Rheum rhabarbarum L. -/
  | rheumRhabarbarum
  /-- Scorzonera hispanica L. -/
  | scorzoneraHispanica
  /-- Solanum melongena L. -/
  | solanumMelongena
  /-- Spinacia oleracea L. -/
  | spinaciaOleracea
  /-- Valerianella locusta (L.) Laterr. -/
  | valerianellaLocusta
  /-- Vicia faba L. -/
  | viciaFaba
  /-- Zea mays L. (Sweet Corn Group, Popcorn Group). -/
  | zeaMays
  deriving DecidableEq, Repr

/-- Art. 2(1)(g)(i) and Annex III(1)(a): the legume species. -/
def isLegume : Species → Bool
  | .phaseolusCoccineus | .phaseolusVulgaris | .pisumSativum | .viciaFaba => true
  | _ => false

/-! ## Seed categories (Art. 2(1)(c) to (e), Arts. 21 and 35) -/

/-- Art. 2(1)(c) to (e) and Arts. 21 and 35: categories of seed. -/
inductive Category where
  /-- Arts. 21 and 35: bred seed of generations prior to basic seed ("pre-basic seed"). -/
  | preBasic
  /-- Art. 2(1)(c): basic seed. -/
  | basic
  /-- Art. 2(1)(d): certified seed. -/
  | certified
  /-- Art. 2(1)(e): standard seed. -/
  | standard
  deriving DecidableEq, Repr

/-! ## Annex II: conditions to be satisfied by the seed -/

/-- Annex II(3)(a): a row of the table, in basis points. -/
structure Standard where
  /-- Minimum analytical purity (% by weight). -/
  minPurity : Nat
  /-- Maximum content of seeds of other plant species (% by weight). -/
  maxOtherSpecies : Nat
  /-- Minimum germination (% of clusters or pure seed). -/
  minGermination : Nat
  deriving DecidableEq, Repr

/-- Annex II(3)(a): the table, transcribed in full. It applies alike to basic, certified and
    standard seed. -/
def annexIIStandard : Species → Standard
  | .alliumCepa => ⟨9700, 50, 7000⟩
  | .alliumFistulosum => ⟨9700, 50, 6500⟩
  | .alliumPorrum => ⟨9700, 50, 6500⟩
  | .alliumSativum => ⟨9700, 50, 6500⟩
  | .alliumSchoenoprasum => ⟨9700, 50, 6500⟩
  | .anthriscusCerefolium => ⟨9600, 100, 7000⟩
  | .apiumGraveolens => ⟨9700, 100, 7000⟩
  | .asparagusOfficinalis => ⟨9600, 50, 7000⟩
  | .betaGardenBeet => ⟨9700, 50, 5000⟩
  | .betaLeafBeet => ⟨9700, 50, 7000⟩
  | .brassicaOleraceaCauliflower => ⟨9700, 100, 7000⟩
  | .brassicaOleraceaOther => ⟨9700, 100, 7500⟩
  | .brassicaRapaChineseCabbage => ⟨9700, 100, 7500⟩
  | .brassicaRapaTurnip => ⟨9700, 100, 8000⟩
  | .capsicumAnnuum => ⟨9700, 50, 6500⟩
  | .cichoriumIntybusLeaf => ⟨9500, 150, 6500⟩
  | .cichoriumIntybusIndustrial => ⟨9700, 100, 8000⟩
  | .cichoriumEndivia => ⟨9500, 100, 6500⟩
  | .citrullusLanatus => ⟨9800, 10, 7500⟩
  | .cucumisMelo => ⟨9800, 10, 7500⟩
  | .cucumisSativus => ⟨9800, 10, 8000⟩
  | .cucurbitaMaxima => ⟨9800, 10, 8000⟩
  | .cucurbitaPepo => ⟨9800, 10, 7500⟩
  | .cynaraCardunculus => ⟨9600, 50, 6500⟩
  | .daucusCarota => ⟨9500, 100, 6500⟩
  | .foeniculumVulgare => ⟨9600, 100, 7000⟩
  | .lactucaSativa => ⟨9500, 50, 7500⟩
  | .solanumLycopersicum => ⟨9700, 50, 7500⟩
  | .petroselinumCrispum => ⟨9700, 100, 6500⟩
  | .phaseolusCoccineus => ⟨9800, 10, 8000⟩
  | .phaseolusVulgaris => ⟨9800, 10, 7500⟩
  | .pisumSativum => ⟨9800, 10, 8000⟩
  | .raphanusSativus => ⟨9700, 100, 7000⟩
  | .rheumRhabarbarum => ⟨9700, 50, 7000⟩
  | .scorzoneraHispanica => ⟨9500, 100, 7000⟩
  | .solanumMelongena => ⟨9600, 50, 6500⟩
  | .spinaciaOleracea => ⟨9700, 100, 7500⟩
  | .valerianellaLocusta => ⟨9500, 100, 6500⟩
  | .viciaFaba => ⟨9800, 10, 8000⟩
  | .zeaMays => ⟨9800, 10, 8500⟩

/-- Annex II(3)(a) and (c): minimum germination; for super-sweet sweet corn 80 %. -/
def minGermination (s : Species) (superSweet : Bool) : Nat :=
  if s == .zeaMays && superSweet then 8000 else (annexIIStandard s).minGermination

/-- Annex II(3)(b): regulated non-quarantine pests (RNQPs) with a threshold on vegetable seed. -/
inductive Pest where
  /-- Clavibacter michiganensis ssp. michiganensis [CORBMI]. -/
  | clavibacterMichiganensis
  /-- Xanthomonas axonopodis pv. phaseoli [XANTPH]. -/
  | xanthomonasPhaseoli
  /-- Xanthomonas euvesicatoria [XANTEU]. -/
  | xanthomonasEuvesicatoria
  /-- Xanthomonas fuscans subsp. fuscans [XANTFF]. -/
  | xanthomonasFuscans
  /-- Xanthomonas gardneri [XANTGA]. -/
  | xanthomonasGardneri
  /-- Xanthomonas perforans [XANTPF]. -/
  | xanthomonasPerforans
  /-- Xanthomonas vesicatoria [XANTVE]. -/
  | xanthomonasVesicatoria
  /-- Acanthoscelides obtectus [ACANOB]. -/
  | acanthoscelidesObtectus
  /-- Bruchus pisorum [BRCHPI]. -/
  | bruchusPisorum
  /-- Bruchus rufimanus [BRCHRU]. -/
  | bruchusRufimanus
  /-- Ditylenchus dipsaci [DITYDI]. -/
  | ditylenchusDipsaci
  /-- Pepino mosaic virus [PEPMV0]. -/
  | pepinoMosaicVirus
  /-- Potato spindle tuber viroid [PSTVD0]. -/
  | potatoSpindleTuberViroid
  /-- Tomato brown rugose fruit virus [ToBRFV] (row inserted by Implementing Directive
      2024/3010). -/
  | tomatoBrownRugose
  deriving DecidableEq, Repr

/-- Annex II(3)(b): the pest has a 0 % threshold on seed of the species (for Capsicum annuum
    and ToBRFV, not on seed of a variety known to be resistant). -/
def regulatedOn (p : Pest) (s : Species) (tobrfvResistant : Bool) : Bool :=
  match p with
  | .clavibacterMichiganensis | .pepinoMosaicVirus => s == .solanumLycopersicum
  | .xanthomonasPhaseoli | .xanthomonasFuscans => s == .phaseolusVulgaris
  | .xanthomonasEuvesicatoria | .xanthomonasGardneri | .xanthomonasPerforans
  | .xanthomonasVesicatoria | .potatoSpindleTuberViroid =>
    s == .capsicumAnnuum || s == .solanumLycopersicum
  | .acanthoscelidesObtectus => s == .phaseolusCoccineus || s == .phaseolusVulgaris
  | .bruchusPisorum => s == .pisumSativum
  | .bruchusRufimanus => s == .viciaFaba
  | .ditylenchusDipsaci => s == .alliumCepa || s == .alliumPorrum
  | .tomatoBrownRugose =>
    s == .solanumLycopersicum || (s == .capsicumAnnuum && !tobrfvResistant)

/-- Annex II: the analysed facts of a seed lot. -/
structure Lot where
  /-- Art. 2(1)(b): species or group. -/
  species : Species
  /-- Annex II(3)(c): variety of super-sweet sweet corn. -/
  superSweet : Bool
  /-- Annex II(1) and Art. 2(1)(e)(i): sufficient varietal identity and varietal purity. -/
  varietalIdentity : Bool
  /-- Annex II(2): practically free from pests reducing usefulness and quality, and compliant
      with the Union quarantine pest and protected zone requirements. -/
  practicallyPestFree : Bool
  /-- Annex II(3)(b): RNQPs (or their symptoms) found on visual inspection. -/
  rnqpsFound : List Pest
  /-- Annex II(3)(b): Capsicum annuum variety known to be resistant to ToBRFV. -/
  tobrfvResistant : Bool
  /-- Annex II(3)(a): analytical purity, basis points by weight. -/
  purity : Nat
  /-- Annex II(3)(a): seeds of other plant species, basis points by weight. -/
  otherSpecies : Nat
  /-- Annex II(3)(a): germination, basis points of clusters or pure seed. -/
  germination : Nat
  deriving DecidableEq, Repr

/-- Annex II(3)(b): no RNQP found above its 0 % threshold. -/
def rnqpOk (l : Lot) : Bool :=
  l.rnqpsFound.all (fun p => !regulatedOn p l.species l.tobrfvResistant)

/-- Annex II(3)(a): analytical purity and content of other species. -/
def analyticalOk (l : Lot) : Bool :=
  decide ((annexIIStandard l.species).minPurity ≤ l.purity) &&
    decide (l.otherSpecies ≤ (annexIIStandard l.species).maxOtherSpecies)

/-- Annex II(3)(a) and (c): germination. -/
def germinationOk (l : Lot) : Bool := decide (minGermination l.species l.superSweet ≤ l.germination)

/-- Annex II, all conditions except germination (from which Art. 22 may derogate). -/
def annexIIBase (l : Lot) : Bool :=
  l.varietalIdentity && l.practicallyPestFree && rnqpOk l && analyticalOk l

/-- Annex II: all conditions. -/
def annexII (l : Lot) : Bool := annexIIBase l && germinationOk l

/-- Annex II(3)(c): the super-sweet reduction lowers the germination minimum for maize. -/
theorem superSweet_le (s : Species) (b : Bool) :
    minGermination s true ≤ minGermination s b := by
  cases s <;> cases b <;> decide

/-- Annex II(3)(a): a lot meeting Annex II remains compliant with a higher germination. -/
theorem annexII_germination_mono (l : Lot) (g : Nat) (hg : l.germination ≤ g)
    (h : annexII l = true) : annexII { l with germination := g } = true := by
  simp only [annexII, germinationOk, annexIIBase, rnqpOk, analyticalOk, Bool.and_eq_true,
    decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_trans h.2 hg⟩

/-- Annex II(3)(b): a ToBRFV finding does not bar seed of a resistant Capsicum variety, but
    always bars tomato seed. -/
theorem tobrfv_resistant_capsicum :
    regulatedOn .tomatoBrownRugose .capsicumAnnuum true = false ∧
      regulatedOn .tomatoBrownRugose .solanumLycopersicum true = true := by
  decide

/-! ## Annex I: conditions for crop certification -/

/-- Annex I(4): the kind of neighbouring pollen source. -/
inductive PollenRisk where
  /-- A(1): Beta vulgaris, any pollen source of the genus Beta not included below. -/
  | betaOtherSource
  /-- A(2): Beta vulgaris, same subspecies, different group of varieties. -/
  | betaOtherGroup
  /-- A(3): Beta vulgaris, same subspecies, same group of varieties. -/
  | betaSameGroup
  /-- B(1): Brassica, foreign pollen liable to cause serious deterioration. -/
  | brassicaSerious
  /-- B(2): Brassica, other foreign pollen liable to cross. -/
  | brassicaOther
  /-- C(1): industrial chicory, other species of the same genera or subspecies. -/
  | chicoryOtherSpecies
  /-- C(2): industrial chicory, another variety of industrial chicory. -/
  | chicoryOtherVariety
  /-- D(1): other species, foreign pollen liable to cause serious deterioration. -/
  | otherSerious
  /-- D(2): other species, other foreign pollen liable to cross. -/
  | otherCrossing
  deriving DecidableEq, Repr

/-- Annex I(4): minimum distance in metres, for basic seed (`basicSeed = true`) or certified
    seed. -/
def isolationDistance (r : PollenRisk) (basicSeed : Bool) : Nat :=
  match r with
  | .betaOtherSource => 1000
  | .betaOtherGroup => if basicSeed then 1000 else 600
  | .betaSameGroup => if basicSeed then 600 else 300
  | .brassicaSerious => if basicSeed then 1000 else 600
  | .brassicaOther => if basicSeed then 500 else 300
  | .chicoryOtherSpecies => 1000
  | .chicoryOtherVariety => if basicSeed then 600 else 300
  | .otherSerious => if basicSeed then 500 else 300
  | .otherCrossing => if basicSeed then 300 else 100

/-- Annex I(4): the heading (A to D) of the table that governs a species. -/
def PollenRisk.appliesTo (r : PollenRisk) (s : Species) : Bool :=
  let beta := s == .betaGardenBeet || s == .betaLeafBeet
  let brassica := s == .brassicaOleraceaCauliflower || s == .brassicaOleraceaOther ||
    s == .brassicaRapaChineseCabbage || s == .brassicaRapaTurnip
  let chicory := s == .cichoriumIntybusIndustrial
  match r with
  | .betaOtherSource | .betaOtherGroup | .betaSameGroup => beta
  | .brassicaSerious | .brassicaOther => brassica
  | .chicoryOtherSpecies | .chicoryOtherVariety => chicory
  | .otherSerious | .otherCrossing => !beta && !brassica && !chicory

/-- Annex I(4): isolation distances for certified seed never exceed those for basic seed. -/
theorem isolation_certified_le (r : PollenRisk) :
    isolationDistance r false ≤ isolationDistance r true := by
  cases r <;> decide

/-- Annex I(4), last sentence: distances respected towards every relevant neighbour, or
    sufficient protection from foreign pollination. -/
def isolationOk (s : Species) (basicSeed protectedCrop : Bool)
    (ns : List (PollenRisk × Nat)) : Bool :=
  protectedCrop || ns.all (fun n => !n.1.appliesTo s || decide (isolationDistance n.1 basicSeed ≤ n.2))

/-- Annex I: facts on the seed crop. -/
structure Crop where
  /-- Annex I(1): sufficient varietal identity and varietal purity. -/
  varietalIdentity : Bool
  /-- Annex I(2): number of official field inspections. -/
  officialInspections : Nat
  /-- Annex I(2): number of field inspections under official supervision. -/
  supervisedInspections : Nat
  /-- Annex I(2): share of the crop of the species officially check-inspected, basis points. -/
  checkInspectedShare : Nat
  /-- Annex I(3): cultural condition and stage of development allow adequate checks. -/
  checkable : Bool
  /-- Annex I(4): neighbouring pollen sources with their distance in metres. -/
  neighbours : List (PollenRisk × Nat)
  /-- Annex I(4), last sentence: sufficient protection from undesirable foreign pollination. -/
  protectedCrop : Bool
  /-- Annex I(5): practically free from pests, compliant with Regulation 2016/2031 measures. -/
  practicallyPestFree : Bool
  deriving DecidableEq, Repr

/-- Annex I(2): inspections; basic seed at least one official field inspection; certified seed
    at least one field inspection, officially controlled by check inspection of at least 20 % of
    the crop (an official inspection counts as officially controlled). -/
def inspectionsOk (basicSeed : Bool) (c : Crop) : Bool :=
  if basicSeed then decide (1 ≤ c.officialInspections)
  else decide (1 ≤ c.officialInspections) ||
    (decide (1 ≤ c.supervisedInspections) && decide (2000 ≤ c.checkInspectedShare))

/-- Annex I: all crop conditions for basic seed (`basicSeed = true`) or certified seed. -/
def annexI (s : Species) (basicSeed : Bool) (c : Crop) : Bool :=
  c.varietalIdentity && inspectionsOk basicSeed c && c.checkable &&
    isolationOk s basicSeed c.protectedCrop c.neighbours && c.practicallyPestFree

/-- Helper for Annex I(4): isolation for basic seed implies isolation for certified seed. -/
theorem isolationOk_mono (s : Species) (p : Bool) (ns : List (PollenRisk × Nat))
    (h : isolationOk s true p ns = true) : isolationOk s false p ns = true := by
  simp only [isolationOk, Bool.or_eq_true, List.all_eq_true] at h ⊢
  rcases h with h | h
  · exact Or.inl h
  · refine Or.inr (fun n hn => ?_)
    have h1 := h n hn
    have hle := isolation_certified_le n.1
    simp only [decide_eq_true_eq] at h1 ⊢
    rcases h1 with h1 | h1
    · exact Or.inl h1
    · exact Or.inr (Nat.le_trans hle h1)

/-- Annex I: a crop that qualifies for basic seed qualifies for certified seed. -/
theorem annexI_basic_imp_certified (s : Species) (c : Crop) (h : annexI s true c = true) :
    annexI s false c = true := by
  simp only [annexI, Bool.and_eq_true] at h ⊢
  refine ⟨⟨⟨⟨h.1.1.1.1, ?_⟩, h.1.1.2⟩, isolationOk_mono s _ _ h.1.2⟩, h.2⟩
  have h2 := h.1.1.1.2
  simp only [inspectionsOk, ite_true] at h2
  simp [inspectionsOk, h2]

/-! ## Category requirements (Art. 2(1)(c) to (e), Arts. 22 and 35) -/

/-- Art. 22: germination derogations. -/
inductive Derogation where
  /-- No derogation. -/
  | none
  /-- Art. 22(a): basic seed not meeting the Annex II germination, with a supplier's guarantee
      stated on a particular label. -/
  | art22a
  /-- Art. 22(b): basic or certified seed certified before the official germination
      examination is concluded, on a provisional analytical report, as far as the first
      buyer. -/
  | art22b
  deriving DecidableEq, Repr

/-- Art. 22: the derogation waives the Annex II germination for the category. -/
def germinationWaived : Derogation → Category → Bool
  | .art22a, .basic => true
  | .art22b, .basic => true
  | .art22b, .certified => true
  | _, _ => false

/-- Art. 22, second subparagraph: the derogations do not apply to seed imported from third
    countries (save Art. 36). -/
def derogationAvailable (d : Derogation) (importedFromThirdCountry : Bool) : Bool :=
  d == .none || !importedFromThirdCountry

/-- Art. 2(1)(c) to (e): facts on a seed lot presented in a category. -/
structure SeedFacts where
  /-- Annex II: the lot. -/
  lot : Lot
  /-- Annex I: the crop it was harvested from. -/
  crop : Crop
  /-- Art. 2(1)(c)(i): produced under the breeder's responsibility according to accepted
      maintenance practices. -/
  breederMaintenance : Bool
  /-- Art. 2(1)(c)(ii): intended for the production of certified seed. -/
  forCertifiedProduction : Bool
  /-- Art. 2(1)(d)(i): produced directly from basic seed, or at the breeder's request from an
      earlier generation officially found to meet the basic seed conditions. -/
  fromBasicOrEarlier : Bool
  /-- Art. 2(1)(d)(ii) and (e)(ii): intended mainly for the production of vegetables. -/
  mainlyForVegetables : Bool
  /-- Art. 2(1)(c)(iv) and (d)(iv): found by official examination (or, where allowed, by
      examination under official supervision) to satisfy the conditions. -/
  examined : Bool
  /-- Art. 2(1)(d)(v), (e)(iv) and Art. 40: subject to official post-control. -/
  postControl : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(c): basic seed. -/
def basicOk (d : Derogation) (f : SeedFacts) : Bool :=
  f.breederMaintenance && f.forCertifiedProduction && annexI f.lot.species true f.crop &&
    annexIIBase f.lot && (germinationOk f.lot || germinationWaived d .basic) && f.examined

/-- Art. 2(1)(d): certified seed. -/
def certifiedOk (d : Derogation) (f : SeedFacts) : Bool :=
  f.fromBasicOrEarlier && annexI f.lot.species false f.crop && f.examined &&
    f.mainlyForVegetables && annexIIBase f.lot && (germinationOk f.lot || germinationWaived d .certified) &&
    f.postControl

/-- Art. 2(1)(e): standard seed. -/
def standardOk (f : SeedFacts) : Bool :=
  f.lot.varietalIdentity && f.mainlyForVegetables && annexII f.lot && f.postControl

/-- Art. 35(a): pre-basic seed, officially inspected under the provisions for basic seed. -/
def preBasicOk (f : SeedFacts) : Bool :=
  f.breederMaintenance && annexI f.lot.species true f.crop && annexII f.lot && f.examined

/-- Art. 2(1)(c) to (e) and Art. 35: the requirements of a category. -/
def meetsCategory (d : Derogation) : Category → SeedFacts → Bool
  | .preBasic => preBasicOk
  | .basic => basicOk d
  | .certified => certifiedOk d
  | .standard => standardOk

/-- Art. 2(1)(d) and (e), Annex II: without an Art. 22 derogation, a lot meeting the
    requirements of certified seed meets those of standard seed (Annex II is one table for all
    categories). -/
theorem certified_imp_standard (f : SeedFacts) (h : certifiedOk .none f = true) :
    standardOk f = true := by
  simp only [certifiedOk, standardOk, annexII, annexIIBase, germinationWaived, Bool.or_false,
    Bool.and_eq_true] at h ⊢
  simp_all

/-- Art. 2(1)(c) to (e) and Annex II: without a derogation, every category requires the same
    Annex II table. -/
theorem annexII_of_category (c : Category) (f : SeedFacts) (h : meetsCategory .none c f = true) :
    annexII f.lot = true := by
  cases c <;> simp only [meetsCategory, preBasicOk, basicOk, certifiedOk, standardOk, annexII,
    germinationWaived, Bool.or_false, Bool.and_eq_true] at h ⊢ <;> simp_all

/-- Art. 22(b), counterexample to `certified_imp_standard` under the derogation: certified seed
    sold before its germination test is concluded need not meet the standard seed minimum. -/
def provisionalLot : SeedFacts :=
  ⟨⟨.lactucaSativa, false, true, true, [], false, 9700, 20, 6000⟩,
    ⟨true, 0, 1, 2500, true, [], true, true⟩, true, false, true, true, true, true⟩

/-- Art. 22(b): `provisionalLot` is certified seed under the derogation but not standard seed. -/
theorem art22b_breaks_implication :
    certifiedOk .art22b provisionalLot = true ∧ standardOk provisionalLot = false := by
  decide

/-- Art. 2(1)(d) and (e): standard seed is not necessarily certified seed (no field
    inspection). -/
theorem standard_not_certified :
    standardOk { provisionalLot with lot := { provisionalLot.lot with germination := 8000 } } = true ∧
      certifiedOk .none { provisionalLot with
        lot := { provisionalLot.lot with germination := 8000 },
        crop := { provisionalLot.crop with supervisedInspections := 0 } } = false := by
  decide

/-! ## Marketing permission (Arts. 3, 20 to 23, 34 and 38) -/

/-- Arts. 20 and 21: the form in which seed is offered. -/
inductive Status where
  /-- Art. 20: officially certified as basic seed. -/
  | certifiedBasic
  /-- Art. 20: officially certified as certified seed. -/
  | certifiedCertified
  /-- Art. 20(2): standard seed. -/
  | verifiedStandard
  /-- Art. 21, first indent, and Art. 35: bred seed of generations prior to basic seed. -/
  | preBasic
  /-- Art. 21, second indent: seed as grown, marketed for processing. -/
  | asGrownForProcessing
  /-- None of the above. -/
  | uncertified
  deriving DecidableEq, Repr

/-- Arts. 20 and 21: the category of a status, if any. -/
def Status.category : Status → Option Category
  | .certifiedBasic => some .basic
  | .certifiedCertified => some .certified
  | .verifiedStandard => some .standard
  | .preBasic => some .preBasic
  | _ => none

/-- Art. 20 to 23 and 38: a proposed marketing of seed. -/
structure MarketingCase where
  /-- Arts. 1 and 2(1)(a): the supply. -/
  supply : Supply
  /-- Art. 2(1)(b): the species. -/
  species : Species
  /-- Arts. 20 and 21: the form in which the seed is offered. -/
  status : Status
  /-- Art. 3(1): the variety is officially accepted in one or more Member States (including the
      Art. 15(2) sell-off period after expiry). -/
  varietyAccepted : Bool
  /-- Art. 3(2)(b): a variety whose seed may not be verified except as standard seed. -/
  standardOnlyVariety : Bool
  /-- Art. 20(3) and Art. 34(2): a measure requires certification for this species. -/
  certificationRequiredMeasure : Bool
  /-- Art. 21, second indent: identity of the seed as grown is ensured. -/
  identityEnsured : Bool
  /-- Art. 23(1)(a): authorisation for small quantities for scientific or selection purposes. -/
  art23aAuthorised : Bool
  /-- Art. 23(1)(b): authorisation for a variety under application in a Member State. -/
  art23bAuthorised : Bool
  /-- Art. 38(1): temporary supply-difficulty decision covering this seed. -/
  art38Authorised : Bool
  deriving DecidableEq, Repr

/-- Art. 20 to 23 and 38: the legal basis for a permitted marketing. -/
inductive Ground where
  /-- Art. 20(1) and (2): officially certified basic or certified seed. -/
  | art20Certified
  /-- Art. 20(2): standard seed. -/
  | art20Standard
  /-- Art. 21, first indent: pre-basic seed. -/
  | art21PreBasic
  /-- Art. 21, second indent: seed as grown for processing. -/
  | art21Processing
  /-- Art. 23(1)(a): small quantities for scientific or selection purposes. -/
  | art23aScientific
  /-- Art. 23(1)(b): variety under application. -/
  | art23bPendingVariety
  /-- Art. 38: temporary supply difficulties. -/
  | art38SupplyDifficulties
  deriving DecidableEq, Repr

/-- Arts. 3 and 20: reason for a prohibition. -/
inductive Refusal where
  /-- Art. 3(1): variety not officially accepted. -/
  | varietyNotAccepted
  /-- Art. 20(1), (3) and Art. 34(2): standard seed of a species that must be certified. -/
  | certificationRequired
  /-- Art. 3(2)(b): certification for a variety verifiable only as standard seed. -/
  | standardOnlyVariety
  /-- Art. 21: seed as grown without ensured identity. -/
  | identityNotEnsured
  /-- Art. 20: no category and no derogation. -/
  | noCategory
  deriving DecidableEq, Repr

/-- Arts. 1, 3 and 20 to 38: result of the decision procedure. -/
inductive Verdict where
  /-- Arts. 1 and 2(1)(a): not marketing within the Directive. -/
  | outOfScope
  /-- Marketing permitted on the ground given. -/
  | permitted (g : Ground)
  /-- Marketing prohibited for the reason given. -/
  | prohibited (r : Refusal)
  deriving DecidableEq, Repr

/-- Art. 20(1), (3) and Art. 34(2): seed of the species may be marketed only if certified. -/
def certificationOnly (s : Species) (measure : Bool) : Bool :=
  s == .cichoriumIntybusIndustrial || measure

/-- Arts. 1, 2(1)(a), 3(1), 3(2)(b), 20, 21, 23 and 38: may the seed be placed on the market? -/
def verdict (c : MarketingCase) : Verdict :=
  if !marketingInScope c.supply then .outOfScope
  else if c.art38Authorised then .permitted .art38SupplyDifficulties
  else if c.art23bAuthorised then .permitted .art23bPendingVariety
  else if !c.varietyAccepted then .prohibited .varietyNotAccepted
  else
    match c.status with
    | .certifiedBasic | .certifiedCertified | .preBasic =>
      if c.standardOnlyVariety then .prohibited .standardOnlyVariety
      else if c.status == .preBasic then .permitted .art21PreBasic
      else .permitted .art20Certified
    | .verifiedStandard =>
      if certificationOnly c.species c.certificationRequiredMeasure then
        .prohibited .certificationRequired
      else .permitted .art20Standard
    | .asGrownForProcessing =>
      if c.identityEnsured then .permitted .art21Processing else .prohibited .identityNotEnsured
    | .uncertified =>
      if c.art23aAuthorised then .permitted .art23aScientific else .prohibited .noCategory

/-- Arts. 3(2) and 20: the categories in which seed of a species and variety may be marketed. -/
def marketableCategories (s : Species) (standardOnly measure : Bool) : List Category :=
  if standardOnly then (if certificationOnly s measure then [] else [.standard])
  else if certificationOnly s measure then [.preBasic, .basic, .certified]
  else [.preBasic, .basic, .certified, .standard]

/-- Art. 20(1): industrial chicory is never marketable as standard seed. -/
theorem industrialChicory_not_standard (so m : Bool) :
    Category.standard ∉ marketableCategories .cichoriumIntybusIndustrial so m := by
  cases so <;> simp [marketableCategories, certificationOnly]

/-- Art. 1: seed for export to third countries is outside the procedure. -/
theorem verdict_export (c : MarketingCase) (h : c.supply.exportToThirdCountry = true) :
    verdict c = .outOfScope := by
  simp [verdict, export_outOfScope _ h]

/-- Art. 3(1): apart from Art. 23(1)(b) and Art. 38, a permitted marketing requires an accepted
    variety. -/
theorem permitted_accepted (c : MarketingCase) (g : Ground) (h : verdict c = .permitted g)
    (h38 : g ≠ .art38SupplyDifficulties) (h23 : g ≠ .art23bPendingVariety) :
    c.varietyAccepted = true := by
  unfold verdict at h
  by_cases h1 : marketingInScope c.supply <;> by_cases h2 : c.art38Authorised <;>
    by_cases h3 : c.art23bAuthorised <;> by_cases h4 : c.varietyAccepted <;> simp_all

/-- Arts. 3(2) and 20: for an accepted variety without derogation, the procedure permits a
    category exactly when the category is marketable. -/
theorem verdict_matches_categories (c : MarketingCase) (cat : Category)
    (hs : marketingInScope c.supply = true) (h38 : c.art38Authorised = false)
    (h23 : c.art23bAuthorised = false) (ha : c.varietyAccepted = true)
    (hc : c.status.category = some cat) :
    (∃ g, verdict c = .permitted g) ↔
      cat ∈ marketableCategories c.species c.standardOnlyVariety c.certificationRequiredMeasure := by
  cases hst : c.status <;> rw [hst] at hc <;> simp only [Status.category, Option.some.injEq,
    reduceCtorEq] at hc <;> subst hc <;>
    cases h1 : c.standardOnlyVariety <;>
    cases h2 : certificationOnly c.species c.certificationRequiredMeasure <;>
    simp [verdict, marketableCategories, hs, h38, h23, ha, hst, h1, h2]

/-- Art. 20(1): standard seed of industrial chicory is refused when no derogation applies. -/
theorem industrialChicory_standard_refused (c : MarketingCase)
    (hs : marketingInScope c.supply = true) (h38 : c.art38Authorised = false)
    (h23 : c.art23bAuthorised = false) (ha : c.varietyAccepted = true)
    (hsp : c.species = .cichoriumIntybusIndustrial) (hst : c.status = .verifiedStandard) :
    verdict c = .prohibited .certificationRequired := by
  simp [verdict, hs, h38, h23, ha, hst, hsp, certificationOnly]

/-! ## Variety acceptance (Arts. 3(4), 4, 5 and 7) -/

/-- Arts. 4, 5 and 7: an application for acceptance of a variety. -/
structure VarietyApplication where
  /-- Art. 5(1), second subparagraph: characteristics capable of precise recognition and
      definition. -/
  precise : Bool
  /-- Art. 5(1): the varieties against which distinctness is assessed. -/
  comparisons : List VarietiesCatalogue.Comparison
  /-- Art. 5(2): stable. -/
  stable : Bool
  /-- Art. 5(3): sufficiently uniform. -/
  sufficientlyUniform : Bool
  /-- Art. 4(1), second subparagraph: industrial chicory. -/
  industrialChicory : Bool
  /-- Art. 4(1), second subparagraph: satisfactory value for cultivation and use. -/
  vcuSatisfactory : Bool
  /-- Art. 4(2): a genetically modified variety. -/
  gm : Bool
  /-- Art. 4(2): all appropriate measures taken to avoid adverse effects. -/
  gmMeasures : Bool
  /-- Art. 7(4)(a): environmental risk assessment carried out. -/
  envRiskAssessment : Bool
  /-- Art. 7(4)(b): accepted for marketing under Directive 90/220/EEC. -/
  marketingConsent : Bool
  /-- Art. 4(3): material intended for GM food or feed within Regulation 1829/2003. -/
  gmFoodFeedUse : Bool
  /-- Art. 4(3): approved under Regulation 1829/2003. -/
  approved1829 : Bool
  /-- Art. 7(5): intended for use in food or feed under Regulation 178/2002. -/
  foodFeedUse : Bool
  /-- Art. 7(5): authorised under the relevant legislation. -/
  foodFeedAuthorised : Bool
  /-- Art. 4(4) and Art. 44(2), (3): the specific conservation conditions are met. -/
  conservation : Bool
  /-- Art. 7(1): official examinations, particularly growing trials. -/
  officiallyExamined : Bool
  /-- Art. 44(3)(a): unofficial results and practical knowledge are sufficient. -/
  unofficialSufficient : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): distinct against the varieties known in the Community (reusing Directive
    2002/53/EC, whose Art. 5(1) is worded identically). -/
def VarietyApplication.distinct (a : VarietyApplication) : Bool :=
  VarietiesCatalogue.distinctFrom a.precise a.comparisons

/-- Art. 4(1), first subparagraph: distinct, stable, sufficiently uniform. -/
def dus (a : VarietyApplication) : Bool := a.distinct && a.stable && a.sufficientlyUniform

/-- Arts. 7(1) and 44(3)(a): examination basis. -/
def examinationOk (a : VarietyApplication) : Bool :=
  a.officiallyExamined || (a.conservation && a.unofficialSufficient)

/-- Arts. 4 and 7: the variety may be accepted. -/
def acceptable (a : VarietyApplication) : Bool :=
  (dus a || a.conservation) && (!a.industrialChicory || a.vcuSatisfactory) &&
    (!a.gm || (a.gmMeasures && a.envRiskAssessment && a.marketingConsent)) &&
    (!a.gmFoodFeedUse || a.approved1829) && (!a.foodFeedUse || a.foodFeedAuthorised) &&
    examinationOk a

/-- Art. 4(1) and (4): an accepted variety is DUS or meets the conservation conditions. -/
theorem acceptable_dus (a : VarietyApplication) (h : acceptable a = true) :
    dus a = true ∨ a.conservation = true := by
  simp only [acceptable, Bool.and_eq_true, Bool.or_eq_true] at h
  exact h.1.1.1.1.1

/-- Art. 4(1), second subparagraph: value for cultivation and use matters only for industrial
    chicory. -/
theorem vcu_only_chicory (a : VarietyApplication) (h : a.industrialChicory = false) (b : Bool) :
    acceptable { a with vcuSatisfactory := b } = acceptable a := by
  simp [acceptable, dus, VarietyApplication.distinct, examinationOk, h]

/-- Art. 7(4)(b): a GM variety without a marketing consent is not accepted. -/
theorem gm_needs_consent (a : VarietyApplication) (hg : a.gm = true)
    (h : a.marketingConsent = false) : acceptable a = false := by
  simp [acceptable, hg, h]

/-- Arts. 4 and 7: non-vacuity witness, a conventional tomato variety distinct from a listed
    one. -/
def witnessApplication : VarietyApplication :=
  ⟨true, [⟨false, true, false, false, false, true⟩], true, true, false, false, false, false,
    false, false, false, false, true, true, false, true, false⟩

/-- Arts. 4 and 7: some application is acceptable. -/
theorem exists_acceptable : ∃ a, acceptable a = true := ⟨witnessApplication, by decide⟩

/-- Art. 3(4): a Member State treating acceptance elsewhere as its own is released from
    Art. 7, Art. 9(4) and Art. 10(2) to (5). -/
def releasedUnderArt3_4 : List String := ["Art. 7", "Art. 9(4)", "Art. 10(2) to (5)"]

/-! ## Duration, renewal, revocation and deletion (Arts. 12, 14, 15 and 19) -/

/-- Art. 12(1): end of the period of validity: end of the tenth calendar year following
    acceptance. -/
def acceptanceExpiry (accepted : Date) : Date := VarietiesCatalogue.expiry accepted

/-- Art. 12(1): acceptance comes strictly before expiry. -/
theorem accepted_lt_acceptanceExpiry {acc : Date} (h : acc.Valid) : acc < acceptanceExpiry acc :=
  VarietiesCatalogue.accepted_lt_expiry h

/-- Art. 12(1): validity lasts at least ten years. -/
theorem tenYears_le_acceptanceExpiry {acc : Date} (h : acc.Valid) :
    acc.addMonths 120 ≤ acceptanceExpiry acc :=
  VarietiesCatalogue.tenYears_le_expiry h

/-- Art. 12(2): last day for a renewal application, two years before expiry (except for plant
    genetic resources under Art. 44). -/
def renewalDeadline (accepted : Date) : Date :=
  VarietiesCatalogue.renewalDeadline (acceptanceExpiry accepted)

/-- Art. 12(2): the renewal deadline precedes expiry. -/
theorem renewalDeadline_lt_expiry (acc : Date) : renewalDeadline acc < acceptanceExpiry acc :=
  VarietiesCatalogue.renewalDeadline_lt_expiry acc

/-- Art. 12(1) to (3): state of an acceptance on day `d`, with an optional renewal application,
    the Art. 44 plant genetic resources flag and the renewal decision. -/
def acceptanceState (accepted : Date) (application : Option Date) (geneticResource : Bool)
    (decision : Option VarietiesCatalogue.Decision) (d : Date) : VarietiesCatalogue.Validity :=
  VarietiesCatalogue.validity accepted (acceptanceExpiry accepted) application geneticResource
    decision d

/-- Art. 12(2): renewal conditions: still cultivated on a sufficient scale or to be retained for
    plant genetic resources, and DUS or the Art. 44(2), (3) criteria still met. -/
def renewable (cultivatedOnScale geneticResource dusStill art44Criteria : Bool) : Bool :=
  VarietiesCatalogue.renewable cultivatedOnScale geneticResource dusStill art44Criteria

/-- Art. 14: revocation outcome (worded as Art. 14 of Directive 2002/53/EC). -/
def revocation (f : VarietiesCatalogue.RevocationFacts) : VarietiesCatalogue.Revocation :=
  VarietiesCatalogue.revocation f

/-- Art. 15(2): national period for certification, verification and marketing after expiry,
    capped at 30 June of the third year. -/
def sellOffEnd (exp granted : Date) : Date := VarietiesCatalogue.graceEnd exp granted

/-- Art. 15(2): the national period never exceeds 30 June of the third year after expiry. -/
theorem sellOffEnd_le_cap (exp granted : Date) :
    (sellOffEnd exp granted).toDays ≤ (VarietiesCatalogue.graceCap exp).toDays :=
  VarietiesCatalogue.graceEnd_le_cap exp granted

/-- Art. 15(2), second subparagraph: common period for varieties in the common catalogue. -/
def commonSellOffEnd (national : List (Date × Date)) (restricted : Bool) : Option Date :=
  VarietiesCatalogue.commonGraceEnd national restricted

/-- Art. 19: another Member State may continue to accept a variety that ceased to be accepted in
    the Member State of initial acceptance, if the requirements are met there and maintenance,
    where required, remains assured. -/
def continuedAcceptance (requirementsMet maintenanceAssured : Bool) : Bool :=
  VarietiesCatalogue.continuedAcceptance requirementsMet maintenanceAssured

/-- Art. 3(1) with Art. 15(2): the variety counts as accepted for marketing on day `d`. -/
def acceptedForMarketing (exp : Date) (revoked : Bool) (granted : Option Date) (d : Date) : Bool :=
  VarietiesCatalogue.marketingAllowed exp revoked granted d

/-! ## Common catalogue and restrictions (Arts. 16 to 18) -/

/-- Art. 46(2) and (3): committee procedure. -/
inductive Procedure where
  /-- Art. 46(2): Arts. 4 and 7 of Decision 1999/468/EC, one month. -/
  | art46_2
  /-- Art. 46(3): Arts. 5 and 7 of Decision 1999/468/EC, three months. -/
  | art46_3
  deriving DecidableEq, Repr

/-- Arts. 16(2) and 18: the Art. 46(3) procedure for GM varieties, Art. 46(2) otherwise. -/
def restrictionProcedure (gm : Bool) : Procedure := if gm then .art46_3 else .art46_2

/-- Art. 16(2): grounds for an authorisation to prohibit or condition the use of a variety. -/
inductive RestrictionGround where
  /-- Art. 16(2)(a): harmful from the point of view of plant health. -/
  | plantHealth
  /-- Art. 16(2)(b): valid reasons for a risk for human health or the environment. -/
  | healthOrEnvironment
  deriving DecidableEq, Repr

/-- Art. 16(1) and Art. 17: free of varietal marketing restrictions from the publication in the
    common catalogue. -/
def freeFromVarietalRestrictions (published : Option Date) (d : Date) : Bool :=
  match published with
  | some p => decide (p.toDays ≤ d.toDays)
  | none => false

/-- Art. 16(1): a national varietal restriction is lawful only if the variety is not listed or
    under an Art. 16(2) or 18 authorisation. -/
def nationalRestrictionLawful (listed authorised : Bool) : Bool :=
  VarietiesCatalogue.nationalRestrictionLawful ⟨listed, authorised⟩

/-- Art. 18: last day for the decision, three months after the application, under
    Regulation 1182/71. -/
def art18DecisionDeadline (hol : List Date) (lodged : Date) : Date :=
  VarietiesCatalogue.art18DecisionDeadline hol lodged

/-- Art. 18: the decision deadline is not before the application. -/
theorem lodged_le_art18Deadline (hol : List Date) {lodged : Date} (h : lodged.Valid) :
    lodged.toDays ≤ (art18DecisionDeadline hol lodged).toDays :=
  VarietiesCatalogue.lodged_le_art18Deadline hol h

/-! ## Lots, samples, packaging and sealing (Arts. 2(1)(g), 25 to 27, Annex III) -/

/-- Art. 2(1)(g): maximum net weight of an EC small package, in grams. -/
def ecSmallPackageMax : Species → Nat
  | .phaseolusCoccineus | .phaseolusVulgaris | .pisumSativum | .viciaFaba => 5000
  | .alliumCepa | .anthriscusCerefolium | .asparagusOfficinalis | .betaLeafBeet
  | .betaGardenBeet | .brassicaRapaTurnip | .citrullusLanatus | .cucurbitaMaxima
  | .cucurbitaPepo | .daucusCarota | .raphanusSativus | .scorzoneraHispanica
  | .spinaciaOleracea | .valerianellaLocusta => 500
  | _ => 100

/-- Art. 2(1)(g): the package is an EC small package. -/
def isEcSmallPackage (s : Species) (netGrams : Nat) : Bool := decide (netGrams ≤ ecSmallPackageMax s)

/-- Art. 2(1)(g): the ceiling is at least 100 g for every species. -/
theorem ecSmallPackage_ge (s : Species) : 100 ≤ ecSmallPackageMax s := by
  cases s <;> decide

/-- Annex III(1): maximum weight of a seed lot in kilograms; `atLeastWheatGrain` for seeds not
    smaller than a grain of wheat. -/
def maxLotKg (s : Species) (atLeastWheatGrain : Bool) : Nat :=
  if isLegume s then 30000 else if atLeastWheatGrain then 20000 else 10000

/-- Annex III(1), last sentence: the maximum may be exceeded by at most 5 %. -/
def lotWeightOk (s : Species) (atLeastWheatGrain : Bool) (kg : Nat) : Bool :=
  decide (kg * 100 ≤ maxLotKg s atLeastWheatGrain * 105)

/-- Annex III(2): minimum weight of a sample in grams. -/
def minSampleGrams : Species → Nat
  | .alliumCepa => 25
  | .alliumFistulosum => 15
  | .alliumPorrum => 20
  | .alliumSativum => 20
  | .alliumSchoenoprasum => 15
  | .anthriscusCerefolium => 20
  | .apiumGraveolens => 5
  | .asparagusOfficinalis => 100
  | .betaGardenBeet | .betaLeafBeet => 100
  | .brassicaOleraceaCauliflower | .brassicaOleraceaOther => 25
  | .brassicaRapaChineseCabbage | .brassicaRapaTurnip => 20
  | .capsicumAnnuum => 40
  | .cichoriumIntybusLeaf => 15
  | .cichoriumIntybusIndustrial => 50
  | .cichoriumEndivia => 15
  | .citrullusLanatus => 250
  | .cucumisMelo => 100
  | .cucumisSativus => 25
  | .cucurbitaMaxima => 250
  | .cucurbitaPepo => 150
  | .cynaraCardunculus => 50
  | .daucusCarota => 10
  | .foeniculumVulgare => 25
  | .lactucaSativa => 10
  | .solanumLycopersicum => 20
  | .petroselinumCrispum => 10
  | .phaseolusCoccineus => 1000
  | .phaseolusVulgaris => 700
  | .pisumSativum => 500
  | .raphanusSativus => 50
  | .rheumRhabarbarum => 135
  | .scorzoneraHispanica => 30
  | .solanumMelongena => 20
  | .spinaciaOleracea => 75
  | .valerianellaLocusta => 20
  | .viciaFaba => 1000
  | .zeaMays => 1000

/-- Annex III(2): the sample is heavy enough; for F1 hybrids it may be a quarter of the weight,
    but at least 5 g and 400 seeds. -/
def sampleOk (s : Species) (f1Hybrid : Bool) (grams seeds : Nat) : Bool :=
  decide (minSampleGrams s ≤ grams) ||
    (f1Hybrid && decide (minSampleGrams s ≤ 4 * grams) && decide (5 ≤ grams) &&
      decide (400 ≤ seeds))

/-- Annex III(2): a sample that suffices for an ordinary variety suffices for an F1 hybrid. -/
theorem sampleOk_hybrid (s : Species) (g n : Nat) (h : sampleOk s false g n = true) :
    sampleOk s true g n = true := by
  simp only [sampleOk, Bool.false_and, Bool.or_false] at h
  simp [sampleOk, h]

/-- Arts. 2(4)(A)(c), 2(4)(B)(e) and 25(1a)(e): the official check share (inspection, testing,
    sampling) is at least 5 %. -/
def officialCheckShareOk (shareBp : Nat) : Bool := decide (500 ≤ shareBp)

/-- Art. 27: how packages are sealed. -/
inductive Sealing where
  /-- Art. 27(1): officially or under official supervision. -/
  | official
  /-- Art. 27(3): by the person responsible for the labels, with a lead or equivalent device. -/
  | supplierWithLead
  /-- Art. 27(3): small packages, sealed so that they cannot be opened without evidence. -/
  | supplierSmallPackage
  deriving DecidableEq, Repr

/-- Art. 27(1) and (3): sealing required for a category; pre-basic seed is sealed as basic
    seed (Art. 35(b)). -/
def sealingFor (c : Category) (smallPackage : Bool) : Sealing :=
  match c, smallPackage with
  | .certified, true => .supplierSmallPackage
  | .standard, true => .supplierSmallPackage
  | .standard, false => .supplierWithLead
  | _, _ => .official

/-! ## Labelling (Arts. 28, 31, 32, 35, 38, Annexes IV and V) -/

/-- Arts. 28, 35, 38 and Annex V: label colours. -/
inductive Colour where
  /-- Art. 28(1)(a): basic seed. -/
  | white
  /-- Art. 28(1)(a) and (3): certified seed. -/
  | blue
  /-- Art. 28(3): standard seed. -/
  | darkYellow
  /-- Art. 35(c): pre-basic seed, white with a diagonal violet line. -/
  | whiteVioletDiagonal
  /-- Art. 38(2): varieties not in the catalogues. -/
  | brown
  /-- Annex V(B): seed not finally certified. -/
  | grey
  deriving DecidableEq, Repr

/-- Arts. 28 and 35: who issues the label. -/
inductive LabelKind where
  /-- Art. 28(1) and Art. 35(c): official label. -/
  | official
  /-- Art. 28(3): supplier's label or printed or stamped notice. -/
  | supplier
  deriving DecidableEq, Repr

/-- Arts. 28(1), 28(3) and 35(c): label kind and colour by category and small package. -/
def labelFor : Category → Bool → LabelKind × Colour
  | .preBasic, _ => (.official, .whiteVioletDiagonal)
  | .basic, _ => (.official, .white)
  | .certified, false => (.official, .blue)
  | .certified, true => (.supplier, .blue)
  | .standard, _ => (.supplier, .darkYellow)

/-- Art. 28(1)(b): the official document has the colour of the official label. -/
def officialDocumentColour (c : Category) (smallPackage : Bool) : Option Colour :=
  match labelFor c smallPackage with
  | (.official, col) => if c == .preBasic then none else some col
  | (.supplier, _) => none

/-- Art. 38(2): label colour under a temporary supply-difficulty decision: the category's colour,
    brown for varieties not in the catalogues. -/
def art38Colour (c : Category) (smallPackage notInCatalogue : Bool) : Colour :=
  if notInCatalogue then .brown else (labelFor c smallPackage).2

/-- Annex V(B): label of seed not finally certified, harvested in another Member State. -/
def notFinallyCertifiedColour : Colour := .grey

/-- Art. 28(1) and (3): certified seed is blue whether or not in small packages. -/
theorem certified_blue (b : Bool) : (labelFor .certified b).2 = .blue := by
  cases b <;> rfl

/-- Arts. 28 and 35: the colour identifies the category. -/
theorem colour_identifies_category (c₁ c₂ : Category) (b₁ b₂ : Bool)
    (h : (labelFor c₁ b₁).2 = (labelFor c₂ b₂).2) : c₁ = c₂ := by
  cases c₁ <;> cases c₂ <;> cases b₁ <;> cases b₂ <;> simp_all [labelFor]

/-- Art. 28(3): standard seed never carries an official label. -/
theorem standard_supplier (b : Bool) : (labelFor .standard b).1 = .supplier := by
  cases b <;> rfl

/-- Annex IV(A)(I): items of the official label. -/
inductive OfficialItem where
  /-- Item 1: "EC rules and standards". -/
  | ecRules
  /-- Item 2: certification authority and Member State. -/
  | authority
  /-- Item 2a: officially assigned serial number. -/
  | serialNumber
  /-- Item 3: month and year of sealing or of the last official sampling. -/
  | sealedOrSampled
  /-- Item 4: reference number of the lot. -/
  | lotReference
  /-- Item 5: species. -/
  | species
  /-- Item 6: variety. -/
  | variety
  /-- Item 7: category. -/
  | category
  /-- Item 8: country of production. -/
  | countryOfProduction
  /-- Item 9: declared net or gross weight or number of seeds. -/
  | declaredQuantity
  /-- Item 10: additive and approximate ratio, where weight is indicated and additives used. -/
  | additiveRatio
  /-- Item 11: component or hybrid indication. -/
  | componentOrHybrid
  /-- Item 12: "retested" (optional). -/
  | retested
  deriving DecidableEq, Repr

/-- Annex IV(A)(I): items required on the official label. -/
def requiredOfficialItems (weightWithAdditives hybridOrInbred : Bool) : List OfficialItem :=
  [.ecRules, .authority, .serialNumber, .sealedOrSampled, .lotReference, .species, .variety,
    .category, .countryOfProduction, .declaredQuantity] ++
    (if weightWithAdditives then [.additiveRatio] else []) ++
    (if hybridOrInbred then [.componentOrHybrid] else [])

/-- Annex IV(B)(I): items of the supplier's label. -/
inductive SupplierItem where
  /-- Item 1: "EC rules and standards". -/
  | ecRules
  /-- Item 2: person responsible for affixing the labels or identification mark. -/
  | responsiblePerson
  /-- Item 3: marketing year of sealing or of the last germination examination. -/
  | marketingYear
  /-- Item 4: species. -/
  | species
  /-- Item 5: variety. -/
  | variety
  /-- Item 6: category. -/
  | category
  /-- Item 7: reference number given by the person responsible (standard seed). -/
  | standardReference
  /-- Item 8: reference number of the certified lot (certified seed). -/
  | certifiedLotReference
  /-- Item 9: declared weight or number of seeds (not for small packages up to 500 g). -/
  | declaredQuantity
  /-- Item 10: additive and approximate ratio. -/
  | additiveRatio
  deriving DecidableEq, Repr

/-- Annex IV(B)(I): items required on the supplier's label. -/
def requiredSupplierItems (c : Category) (smallPackage : Bool) (netGrams : Nat)
    (weightWithAdditives : Bool) : List SupplierItem :=
  [.ecRules, .responsiblePerson, .marketingYear, .species, .variety, .category] ++
    (if c == .standard then [.standardReference] else []) ++
    (if c == .certified then [.certifiedLotReference] else []) ++
    (if smallPackage && decide (netGrams ≤ 500) then [] else [.declaredQuantity]) ++
    (if weightWithAdditives then [.additiveRatio] else [])

/-- Annex IV: a label is complete when it shows every required item. -/
def labelComplete {α : Type} [DecidableEq α] (required present : List α) : Bool :=
  required.all (fun i => decide (i ∈ present))

/-- Annex IV(A)(II) and (B)(II): minimum dimensions 110 x 67 mm; only supplier's labels on small
    packages are exempt (Annex IV(B)(II)). -/
def dimensionsOk (kind : LabelKind) (smallPackage : Bool) (widthMm heightMm : Nat) : Bool :=
  (kind == .supplier && smallPackage) || (decide (110 ≤ widthMm) && decide (67 ≤ heightMm))

/-- Annex IV(B)(I)(6): abbreviated category marks allowed on small packages. -/
def smallPackageMarks : Category → List String
  | .certified => ["C", "Z"]
  | .standard => ["ST"]
  | _ => []

/-- Arts. 22(a), 31, 32 and 38(2): additional statements on labels. -/
inductive Statement where
  /-- Art. 31: the variety has been genetically modified. -/
  | geneticallyModified
  /-- Art. 32: chemical treatment. -/
  | chemicalTreatment
  /-- Art. 28(1)(a) with Art. 22: basic seed not meeting the Annex II germination. -/
  | germinationNotMet
  /-- Art. 38(2): category satisfying less stringent requirements. -/
  | lessStringent
  /-- Annex II(3)(c): "Minimum germination capacity 80 %". -/
  | superSweetGermination
  deriving DecidableEq, Repr

/-- Arts. 22, 28(1)(a), 31, 32, 38(2) and Annex II(3)(c): statements required on the label. -/
def requiredStatements (gm treated germinationNotMet art38 superSweet : Bool) : List Statement :=
  (if gm then [.geneticallyModified] else []) ++ (if treated then [.chemicalTreatment] else []) ++
    (if germinationNotMet then [.germinationNotMet] else []) ++
    (if art38 then [.lessStringent] else []) ++ (if superSweet then [.superSweetGermination] else [])

/-- Annex IV(B)(I)(9): a small package of 500 g needs no declared weight, one of 501 g does. -/
theorem declaredQuantity_threshold :
    SupplierItem.declaredQuantity ∉ requiredSupplierItems .standard true 500 false ∧
      SupplierItem.declaredQuantity ∈ requiredSupplierItems .standard true 501 false := by
  decide

/-! ## Other figures (Arts. 33, 39, 41 and 52) -/

/-- Art. 33: maximum duration of a temporary experiment, in years. -/
def maxExperimentYears : Nat := 7

/-- Art. 39(2): particulars are required for imports of more than two kilograms. -/
def importParticularsRequired (grams : Nat) : Bool := decide (2000 < grams)

/-- Art. 41(1)(b): records of lots of standard seed are kept for at least three years. -/
def recordYears : Nat := 3

/-- Art. 41(1)(c) and (d): control samples are kept for at least two years. -/
def sampleYears : Nat := 2

/-- Art. 52: publication in OJ L 193 of 20 July 2002. -/
def published : Date := ⟨2002, 7, 20⟩

/-- Art. 52: entry into force on the twentieth day following publication: 9 August 2002. -/
theorem entryIntoForce_2002 :
    Institutions.OfficialJournal.entryIntoForce published none = ⟨2002, 8, 9⟩ := by
  decide

end EuLaw.Agriculture.VegetableSeed
