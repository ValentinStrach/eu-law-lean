import EuLawLean.Time.Calendar
import EuLawLean.Regional.CPR2014

/-!
# Support for rural development by the EAFRD, Regulation (EU) No 1305/2013

Regulation (EU) No 1305/2013 of the European Parliament and of the Council of 17 December 2013
on support for rural development by the European Agricultural Fund for Rural Development (EAFRD)
and repealing Council Regulation (EC) No 1698/2005 (OJ L 347, 20.12.2013, p. 487), ELI
<http://data.europa.eu/eli/reg/2013/1305/oj>, consolidated version 02013R1305-20220630,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02013R1305-20220630>, retrieved from
CELLAR in December 2026. Amendments checked: Regulation 1310/2013, Delegated Regulations 994/2014,
1378/2014, 2015/791, 2016/142, 2018/162, 2019/71, 2021/399 and 2021/1017 (Annex I), Regulation
2017/825, the Omnibus Regulation 2017/2393 (Arts. 2(1)(n) and (s), 17(5), 19(4a), 36 to 39a),
Regulation 2019/288, Regulation 2020/872 (Art. 39b), the transitional Regulation 2020/2220
(extension of the programmes to 2021 and 2022: Arts. 28(5), 29(3), 31(5), 33(2), 58(1) second
subparagraph, 58a, 59(4)(ea), 59(5), 59(6b) and the EURI increases of Annex II) and Regulation
2022/1033 (Art. 39c, Art. 59(6b)). All are included in the consolidated version; CELLAR records
no amending act after it. Regulation 2020/2220 itself was not read in this run: its effects are
modelled only as they appear in the consolidated text of Regulation 1305/2013.
Pending proposals were not checked against their text; none is modelled.

Amounts are in euro cents (EUR 1 = 100), rates and shares in basis points (1 % = 100). Regions
reuse the categories of the Common Provisions Regulation 1303/2013
(`EuLaw.Regional.CPR2014.Category`, Art. 2(1) of this Regulation referring to Art. 90(2) CPR) and
the start of the eligibility period (`CPR2014.generalStart`).

## Checked figures and rules
* Art. 2(1)(n): young farmer, no more than 40 years of age at the moment of submitting the
  application, adequate occupational skills, setting up for the first time as head of holding.
  Art. 2(1)(r): forest, more than 0.5 ha, trees higher than 5 m, canopy cover above 10 % (or
  able to reach these thresholds in situ), not predominantly agricultural or urban land; Art. 2(2):
  a national definition may be used instead.
* Art. 4: three objectives. Art. 5: six Union priorities with 18 focus areas (3, 2, 2, 3, 5, 3);
  at least four priorities per programme, fewer than six only if justified, and a national
  programme submitted with regional programmes may address fewer than four.
* Art. 7(3): plus 10 percentage points in thematic sub-programmes (small farms and short supply
  chains, climate, biodiversity), combined rate at most 90 %.
* Art. 15(8), Annex II: EUR 1 500 per advice, EUR 200 000 per three years for training advisors.
* Art. 16(3) and (4), Annex II: quality schemes, EUR 3 000 per holding per year, at most five
  years, reduced by the years since initial participation; information and promotion 70 %.
* Art. 17(3) and (4), Annex II: investment rates 50 % (less developed regions and regions whose
  2007-2013 GDP per head was below 75 % of the EU-25 but above 75 % of the EU-27), 75 % (outermost
  regions, smaller Aegean islands, Croatia for Directive 91/676/EEC), 40 % (other regions);
  plus at most 35 points for EURI-financed recovery operations (at most 75 %), plus 20 points for
  young farmers, collective investments and integrated projects, ANC areas, EIP operations and
  investments linked to Arts. 28 and 29 (processing and marketing: EIP and mergers of producer
  organisations only), combined at most 90 %; 100 % for non-productive investments and
  infrastructure. Art. 17(5): 24 months from setting up; Art. 17(6): 12 months from the date new
  Union requirements become mandatory.
* Art. 18(3) and (5), Annex II: restoration after recognition of a natural disaster destroying at
  least 30 % of the agricultural potential; 80 % individual prevention, 100 % collective
  prevention and restoration.
* Art. 19, Annex II: start-up aid EUR 70 000 per young farmer (plus at most EUR 30 000 from EURI
  resources), EUR 70 000 for non-agricultural activities, EUR 15 000 per small farm; application
  at the latest 24 months after setting up, business plan started within nine months of the grant
  decision, at most five years, active farmer within 18 months, at least two instalments
  (Art. 19(4) and (5)); Art. 19(7): small farmers transferring their holding, 120 % of the annual
  payment, eligible for at least one year (Art. 19(2)).
* Art. 23(3), Art. 26(4), Annex II: agroforestry 80 %; forestry technologies 65 % (less developed),
  75 % (outermost, smaller Aegean islands), 40 % (other regions).
* Art. 24(3): restoration of forest potential after a recognised disaster destroying at least
  20 % of the forest potential.
* Art. 27(3) and (4), Annex II: producer groups, 10 % of marketed production, at most five years
  after recognition, degressive, at most EUR 100 000 per year.
* Arts. 28, 29 and 33: commitments for five to seven years (animal welfare one to seven), one to
  three years for new commitments from 2021 (longer in 2021 and 2022 by derogation), annual
  extension from 2022 at most one year; transaction costs up to 20 % of the premium (30 % for
  groups); Annex II: EUR 600 per ha annual crops, 900 specialised perennial crops, 450 other land
  uses, 200 per LU for local breeds; animal welfare EUR 500 per LU. Art. 28(8): no
  agri-environment-climate support for commitments covered by organic farming.
* Art. 30, Annex II: Natura 2000 and WFD payments, EUR 500 per ha in the initial period of at most
  five years, EUR 200 per ha, at least EUR 50 per ha for WFD payments; Art. 30(6)(b): other
  protected areas at most 5 % of the designated Natura 2000 areas.
* Art. 31, Annex II: ANC payments between EUR 25 (average) and EUR 250 per ha (EUR 450 in mountain
  areas), increasable in substantiated cases; degressivity above a threshold unless only the
  minimum is paid (Art. 31(4)); phasing-out of Art. 31(5): at most four years, starting at the
  latest in 2019 at no more than 80 % of the 2007-2013 average and ending in 2020 at no more than
  20 % (EUR 25 floor), and in 2021 and 2022 for extended programmes at most EUR 25 per ha.
* Art. 32(3) and Annex III: at least 60 % of the agricultural area meets one biophysical
  criterion; Art. 32(4): specific constraints at most 10 % of the territory, or 60 % meeting two
  criteria within a 20 % margin.
* Art. 34(3), Annex II: EUR 200 per ha, transaction costs up to 20 %.
* Arts. 37 to 39a, Annex II: insurance for losses above 20 % of average annual production, mutual
  funds above 30 % (reducible to 20 %), income stabilisation above 30 % (reducible to 20 %),
  compensation below 70 % of the income lost; sector-specific tool, threshold at least 20 %;
  averages over the preceding three years or the five-year Olympic average; 70 % support rate.
* Art. 39b: COVID-19 lump sums, at most EUR 7 000 per farmer and EUR 50 000 per SME, approved by
  30 June 2021 and paid by 31 December 2021; Art. 59(6a): at most 2 % of the 2014-2020
  contribution. Art. 39c: lump sums for the impact of Russia's invasion of Ukraine, at most
  EUR 15 000 per farmer and EUR 100 000 per SME, approved by 31 March 2023 and paid by
  15 October 2023; Art. 59(6b): at most 5 % of the 2021-2022 contribution.
* Art. 58: EUR 84 936 million (2011 prices) for 2014-2020, at most EUR 26 896 831 880 (current
  prices) for 2021-2022, 0.25 % technical assistance, 2 % annual indexation. Art. 58a: EUR
  8 070 486 840 of EURI resources (2021: EUR 2 387 718 000; 2022: EUR 5 682 768 840), at least
  37 % for environment and climate and at least 55 % for Arts. 17, 19, 20 and 35, up to 4 % (5 %)
  for technical assistance; the Art. 59(5) and (6) thresholds do not apply to them.
* Art. 59(3): EAFRD contribution rates 85 % (less developed, outermost, smaller Aegean islands),
  75 % (former convergence regions), 63 % (other transition regions), 53 % (other regions),
  minimum 20 %. Art. 59(4): 80 % (90 % in less developed, outermost, Aegean and transition
  regions) for Arts. 14, 27, 35, LEADER and young farmer start-up aid; 75 % for environment and
  climate operations; 100 % for Union-level financial instruments, transferred funds and EURI
  resources; plus 10 points for financial instruments; plus 10 points up to 95 % for Member
  States under financial assistance. Art. 59(5): at least 5 % (Croatia 2.5 %) for LEADER;
  Art. 59(6): at least 30 % for environment and climate measures except in outermost regions and
  overseas territories; Art. 59(7): national programmes with regional programmes are exempt.
* Art. 60: expenditure on investment operations incurred after the application (except general
  costs), emergency expenditure after the event, programme changes eligible from the event.
* Art. 65(2) and (3): Managing Authority, accredited paying agency, certification body,
  separation of functions.
* Art. 90: in force on publication (20 December 2013), applies from 1 January 2014.

## Case law (operative parts read in this run)
* C-119/20 (6 October 2021): start-up aid for small farms may be cumulated with young farmer aid
  in so far as the maximum amount of Art. 19(6) is complied with; a Member State may exclude it.
* C-234/20 (27 January 2022): no Natura 2000 payment to an owner who knew of the restriction when
  acquiring the land.
* C-329/22 (7 December 2023): conversion support under Art. 29(3) may be shorter than five years.
* C-239/23 (17 October 2024): the ANC allowance may be limited to areas in the programme region
  but not made dependent on the farmer's place of business.

## Assumptions
* Annex II, Arts. 17(3) and 26(4): where several rows apply (an outermost region that is also less
  developed), the most favourable row applies.
* Annex II, Art. 17(3): the EURI increase (at most 35 points, at most 75 %) applies to every
  operation financed from Art. 58a(1) resources; the 20-point increase applies to the listed
  operations; Art. 7(3) adds 10 points; the combined rate is capped at 90 %.
* Art. 59(4): a derogation never lowers the regional rate of Art. 59(3); the maximum is the higher
  of the two.
* Art. 2(1)(n): "no more than 40 years of age" means at most 40 completed years.
* Art. 60(2): expenditure incurred on the day the application is submitted counts as incurred
  after it (dates have no hours).
* C-119/20: cumulation is lawful when each aid stays within its own Annex II ceiling.
* Art. 31(5): the EUR 25 floor allows a final payment of the larger of 20 % of the average and
  EUR 25 per ha.
* Annex II, Art. 30(7): the EUR 500 and EUR 200 ceilings apply to Natura 2000 and WFD payments.
* Annex II, Art. 17(3): the Croatian four-year window is an input; Annex III: drainage and texture
  are inputs, the 20 % margin of Art. 32(4) is applied to the numerical thresholds.
-/

namespace EuLaw.Agriculture.RuralDevelopment

open EuLaw.Time
open EuLaw.Regional

/-- Helper for Annex II: EUR `n` in cents. -/
def eur (n : Nat) : Nat := n * 100

/-- Helper for Art. 59 and Annex II: `p` percent in basis points. -/
def pct (p : Nat) : Nat := p * 100

/-! ## Art. 2: definitions -/

/-- Art. 2(1)(n): what matters for the definition of a young farmer. -/
structure Applicant where
  /-- Age in completed years at the moment of submitting the application. -/
  ageAtApplication : Nat
  /-- Adequate occupational skills and competence. -/
  adequateSkills : Bool
  /-- Setting up for the first time in an agricultural holding. -/
  firstSettingUp : Bool
  /-- As head of that holding (solely or jointly). -/
  headOfHolding : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(n): young farmer, no more than 40 years of age at application. -/
def isYoungFarmer (a : Applicant) : Bool :=
  decide (a.ageAtApplication ≤ 40) && a.adequateSkills && a.firstSettingUp && a.headOfHolding

/-- Art. 2(1)(n): a 41-year-old is never a young farmer. -/
theorem not_young_over_40 (a : Applicant) (h : 40 < a.ageAtApplication) :
    isYoungFarmer a = false := by
  unfold isYoungFarmer
  have : decide (a.ageAtApplication ≤ 40) = false := by simp; omega
  simp [this]

/-- Art. 2(1)(r): a piece of land for the forest definition. -/
structure Land where
  /-- Area in square metres. -/
  areaM2 : Nat
  /-- Tree height in decimetres. -/
  treeHeightDm : Nat
  /-- Canopy cover in basis points. -/
  canopyBps : Nat
  /-- Trees able to reach the thresholds in situ. -/
  ableToReach : Bool
  /-- Land predominantly under agricultural or urban use. -/
  agriculturalOrUrban : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(r): more than 0.5 ha, trees higher than 5 m and canopy above 10 %, or trees able to
reach those thresholds in situ; not predominantly agricultural or urban land. -/
def isForest (l : Land) : Bool :=
  !l.agriculturalOrUrban && decide (5000 < l.areaM2) &&
    ((decide (50 < l.treeHeightDm) && decide (1000 < l.canopyBps)) || l.ableToReach)

/-- Art. 2(2): a Member State or region may apply its own forest definition. -/
def forestUnder (national : Option (Land → Bool)) (l : Land) : Bool :=
  match national with
  | some f => f l
  | none => isForest l

/-! ## Arts. 4 and 5: objectives and Union priorities -/

/-- Art. 4: the three objectives of rural development support. -/
inductive Objective where
  /-- Art. 4(a): competitiveness of agriculture. -/
  | competitiveness
  /-- Art. 4(b): sustainable management of natural resources and climate action. -/
  | naturalResourcesClimate
  /-- Art. 4(c): balanced territorial development. -/
  | territorialDevelopment
  deriving DecidableEq, Repr

/-- Art. 5: the six Union priorities for rural development. -/
inductive Priority where
  /-- Art. 5(1): knowledge transfer and innovation. -/
  | knowledge
  /-- Art. 5(2): farm viability and competitiveness. -/
  | viability
  /-- Art. 5(3): food chain organisation, animal welfare, risk management. -/
  | foodChain
  /-- Art. 5(4): ecosystems. -/
  | ecosystems
  /-- Art. 5(5): resource efficiency and low carbon economy. -/
  | resourceEfficiency
  /-- Art. 5(6): social inclusion and local development. -/
  | socialInclusion
  deriving DecidableEq, Repr

/-- Art. 5: all six priorities. -/
def allPriorities : List Priority :=
  [.knowledge, .viability, .foodChain, .ecosystems, .resourceEfficiency, .socialInclusion]

/-- Art. 5: the focus areas, named after their point (1)(a) to (6)(c). -/
inductive FocusArea where
  | fa1a | fa1b | fa1c
  | fa2a | fa2b
  | fa3a | fa3b
  | fa4a | fa4b | fa4c
  | fa5a | fa5b | fa5c | fa5d | fa5e
  | fa6a | fa6b | fa6c
  deriving DecidableEq, Repr

/-- Art. 5: the priority to which each focus area belongs. -/
def FocusArea.priority : FocusArea → Priority
  | .fa1a | .fa1b | .fa1c => .knowledge
  | .fa2a | .fa2b => .viability
  | .fa3a | .fa3b => .foodChain
  | .fa4a | .fa4b | .fa4c => .ecosystems
  | .fa5a | .fa5b | .fa5c | .fa5d | .fa5e => .resourceEfficiency
  | .fa6a | .fa6b | .fa6c => .socialInclusion

/-- Art. 5: all focus areas in text order. -/
def allFocusAreas : List FocusArea :=
  [.fa1a, .fa1b, .fa1c, .fa2a, .fa2b, .fa3a, .fa3b, .fa4a, .fa4b, .fa4c,
   .fa5a, .fa5b, .fa5c, .fa5d, .fa5e, .fa6a, .fa6b, .fa6c]

/-- Art. 5: eighteen focus areas, five of them under priority 5. -/
theorem focusAreas_count : allFocusAreas.length = 18 ∧
    (allFocusAreas.filter (fun f => f.priority == .resourceEfficiency)).length = 5 := by decide

/-- Art. 6(2): how a Member State programmes. -/
inductive ProgrammeKind where
  /-- A single programme for the whole territory. -/
  | single
  /-- One of a set of regional programmes. -/
  | regional
  /-- The national programme submitted together with regional programmes. -/
  | nationalWithRegional
  deriving DecidableEq, Repr

/-- Art. 5: number of distinct priorities addressed. -/
def addressedCount (ps : List Priority) : Nat :=
  (allPriorities.filter (fun p => ps.contains p)).length

/-- Art. 5, third subparagraph: fewer than six priorities only if justified by the SWOT and the
ex ante evaluation; at least four, except for a national programme submitted with regional
programmes. -/
def prioritiesLawful (k : ProgrammeKind) (ps : List Priority) (swotJustified : Bool) : Bool :=
  let n := addressedCount ps
  (decide (n = 6) || swotJustified) && (k == .nationalWithRegional || decide (4 ≤ n))

/-- Art. 5: a single programme with three priorities is unlawful even if justified, while the
national programme of a regionalised Member State may address three. -/
theorem three_priorities :
    prioritiesLawful .single [.knowledge, .viability, .ecosystems] true = false ∧
    prioritiesLawful .nationalWithRegional [.knowledge, .viability, .ecosystems] true = true := by
  decide

/-! ## Measures (Title III) -/

/-- Arts. 14 to 44 (Title III): the measures, with their article. -/
inductive Measure where
  /-- Art. 14. -/ | knowledgeTransfer
  /-- Art. 15. -/ | advisory
  /-- Art. 16. -/ | qualitySchemes
  /-- Art. 17. -/ | physicalInvestments
  /-- Art. 18. -/ | restoringPotential
  /-- Art. 19. -/ | farmBusiness
  /-- Art. 20. -/ | basicServices
  /-- Art. 22 (Art. 21(1)(a)). -/ | afforestation
  /-- Art. 23 (Art. 21(1)(b)). -/ | agroforestry
  /-- Art. 24 (Art. 21(1)(c)). -/ | forestDamage
  /-- Art. 25 (Art. 21(1)(d)). -/ | forestResilience
  /-- Art. 26 (Art. 21(1)(e)). -/ | forestryTechnologies
  /-- Art. 27. -/ | producerGroups
  /-- Art. 28. -/ | agriEnvClimate
  /-- Art. 29. -/ | organicFarming
  /-- Art. 30. -/ | natura2000WFD
  /-- Art. 31. -/ | naturalConstraints
  /-- Art. 33. -/ | animalWelfare
  /-- Art. 34. -/ | forestEnvironment
  /-- Art. 35. -/ | cooperation
  /-- Arts. 36 to 39a. -/ | riskManagement
  /-- Art. 39b. -/ | covidSupport
  /-- Art. 39c. -/ | ukraineSupport
  /-- Arts. 42 to 44 (LEADER, Art. 32 CPR). -/ | leader
  deriving DecidableEq, Repr

/-! ## Annex II: amounts and support rates, cell by cell -/

/-- Annex II: the value column, an amount in cents or a rate in basis points. -/
inductive Limit where
  | amount (cents : Nat)
  | rate (bps : Nat)
  deriving DecidableEq, Repr

/-- Annex II footnotes: (*1) may be increased, (*2) may be decreased, in duly substantiated
cases justified in the programme. -/
inductive Footnote where
  | none
  | mayIncrease
  | mayDecrease
  deriving DecidableEq, Repr

/-- Annex II: one row (article, subject, maximum or minimum, basis, footnote). -/
structure AnnexIIRow where
  article : String
  subject : String
  limit : Limit
  /-- The row states a minimum rather than a maximum. -/
  isMinimum : Bool
  basis : String
  footnote : Footnote
  deriving Repr

/-- Annex II: the number in the value column. -/
def AnnexIIRow.value (r : AnnexIIRow) : Nat :=
  match r.limit with
  | .amount c => c
  | .rate b => b

/-- Annex II, Art. 15(8): per advice. -/
def rowAdvice : AnnexIIRow := ⟨"15(8)", "Advisory services, farm management and farm relief services",
  .amount (eur 1500), false, "Per advice", .none⟩
/-- Annex II, Art. 15(8): training of advisors. -/
def rowAdvisorTraining : AnnexIIRow := ⟨"15(8)", "Advisory services, farm management and farm relief services",
  .amount (eur 200000), false, "Per three years for the training of advisors", .none⟩
/-- Annex II, Art. 16(2): information and promotion. -/
def rowPromotion : AnnexIIRow := ⟨"16(2)", "Information and promotion activities",
  .rate (pct 70), false, "Of the eligible costs of the action", .none⟩
/-- Annex II, Art. 16(4): quality schemes. -/
def rowQuality : AnnexIIRow := ⟨"16(4)", "Quality schemes or agricultural products and foodstuffs",
  .amount (eur 3000), false, "Per holding per year", .none⟩
/-- Annex II, Art. 17(3), agricultural sector, less developed and former convergence regions. -/
def rowAgriLDR : AnnexIIRow := ⟨"17(3)", "Investment in physical assets, agricultural sector",
  .rate (pct 50), false, "Less developed regions and regions below 75 % of EU-25 GDP 2007-2013 but above 75 % of EU-27", .none⟩
/-- Annex II, Art. 17(3), agricultural sector, outermost regions. -/
def rowAgriOutermost : AnnexIIRow := ⟨"17(3)", "Investment in physical assets, agricultural sector",
  .rate (pct 75), false, "Outermost regions", .none⟩
/-- Annex II, Art. 17(3), agricultural sector, Croatia, Directive 91/676/EEC. -/
def rowAgriCroatia : AnnexIIRow := ⟨"17(3)", "Investment in physical assets, agricultural sector",
  .rate (pct 75), false, "Croatia, Directive 91/676/EEC, four years from accession", .none⟩
/-- Annex II, Art. 17(3), agricultural sector, smaller Aegean islands. -/
def rowAgriAegean : AnnexIIRow := ⟨"17(3)", "Investment in physical assets, agricultural sector",
  .rate (pct 75), false, "Smaller Aegean islands", .none⟩
/-- Annex II, Art. 17(3), agricultural sector, other regions. -/
def rowAgriOther : AnnexIIRow := ⟨"17(3)", "Investment in physical assets, agricultural sector",
  .rate (pct 40), false, "Other regions", .none⟩
/-- Annex II, Art. 17(3), processing and marketing, less developed and former convergence regions. -/
def rowProcLDR : AnnexIIRow := ⟨"17(3)", "Processing and marketing of products listed in Annex I to the TFEU",
  .rate (pct 50), false, "Less developed regions and regions below 75 % of EU-25 GDP 2007-2013 but above 75 % of EU-27", .none⟩
/-- Annex II, Art. 17(3), processing and marketing, outermost regions. -/
def rowProcOutermost : AnnexIIRow := ⟨"17(3)", "Processing and marketing of products listed in Annex I to the TFEU",
  .rate (pct 75), false, "Outermost regions", .none⟩
/-- Annex II, Art. 17(3), processing and marketing, smaller Aegean islands. -/
def rowProcAegean : AnnexIIRow := ⟨"17(3)", "Processing and marketing of products listed in Annex I to the TFEU",
  .rate (pct 75), false, "Smaller Aegean islands", .none⟩
/-- Annex II, Art. 17(3), processing and marketing, other regions. -/
def rowProcOther : AnnexIIRow := ⟨"17(3)", "Processing and marketing of products listed in Annex I to the TFEU",
  .rate (pct 40), false, "Other regions", .none⟩
/-- Annex II, Art. 17(4): non-productive investments and infrastructure. -/
def rowInfrastructure : AnnexIIRow := ⟨"17(4)", "Investment in physical assets",
  .rate (pct 100), false, "Non-productive investments and agricultural and forestry infrastructure", .none⟩
/-- Annex II, Art. 18(5): individual prevention. -/
def rowPreventionIndividual : AnnexIIRow := ⟨"18(5)", "Restoring agricultural production potential",
  .rate (pct 80), false, "Prevention operations carried out by individual farmers", .none⟩
/-- Annex II, Art. 18(5): collective prevention. -/
def rowPreventionCollective : AnnexIIRow := ⟨"18(5)", "Restoring agricultural production potential",
  .rate (pct 100), false, "Prevention operations carried out collectively by more than one beneficiary", .none⟩
/-- Annex II, Art. 18(5): restoration. -/
def rowRestoration : AnnexIIRow := ⟨"18(5)", "Restoring agricultural production potential",
  .rate (pct 100), false, "Restoring agricultural land and production potential", .none⟩
/-- Annex II, Art. 19(6): young farmer start-up aid. -/
def rowYoungFarmer : AnnexIIRow := ⟨"19(6)", "Farm and business development",
  .amount (eur 70000), false, "Per young farmer under Article 19(1)(a)(i)", .none⟩
/-- Annex II, Art. 19(6): non-agricultural activities. -/
def rowNonAgricultural : AnnexIIRow := ⟨"19(6)", "Farm and business development",
  .amount (eur 70000), false, "Per beneficiary under Article 19(1)(a)(ii)", .none⟩
/-- Annex II, Art. 19(6): small farms. -/
def rowSmallFarm : AnnexIIRow := ⟨"19(6)", "Farm and business development",
  .amount (eur 15000), false, "Per small farm under Article 19(1)(a)(iii)", .none⟩
/-- Annex II, Art. 23(3): agroforestry. -/
def rowAgroforestry : AnnexIIRow := ⟨"23(3)", "Establishment of agroforestry systems",
  .rate (pct 80), false, "Of the eligible investment for the establishment of agroforestry systems", .none⟩
/-- Annex II, Art. 26(4): forestry, less developed regions. -/
def rowForestLDR : AnnexIIRow := ⟨"26(4)", "Investments in forestry technologies and forest products",
  .rate (pct 65), false, "Less developed regions", .none⟩
/-- Annex II, Art. 26(4): forestry, outermost regions. -/
def rowForestOutermost : AnnexIIRow := ⟨"26(4)", "Investments in forestry technologies and forest products",
  .rate (pct 75), false, "Outermost regions", .none⟩
/-- Annex II, Art. 26(4): forestry, smaller Aegean islands. -/
def rowForestAegean : AnnexIIRow := ⟨"26(4)", "Investments in forestry technologies and forest products",
  .rate (pct 75), false, "Smaller Aegean islands", .none⟩
/-- Annex II, Art. 26(4): forestry, other regions. -/
def rowForestOther : AnnexIIRow := ⟨"26(4)", "Investments in forestry technologies and forest products",
  .rate (pct 40), false, "Other regions", .none⟩
/-- Annex II, Art. 27(4): producer groups, share of marketed production. -/
def rowProducerShare : AnnexIIRow := ⟨"27(4)", "Setting up of producer groups and organisations",
  .rate (pct 10), false, "Of marketed production during the first five years following recognition, degressive", .none⟩
/-- Annex II, Art. 27(4): producer groups, yearly ceiling. -/
def rowProducerCap : AnnexIIRow := ⟨"27(4)", "Setting up of producer groups and organisations",
  .amount (eur 100000), false, "Maximum amount per year in all cases", .none⟩
/-- Annex II, Art. 28(8): annual crops. -/
def rowAecAnnual : AnnexIIRow := ⟨"28(8)", "Agri-environment-climate",
  .amount (eur 600), false, "Per ha per year for annual crops", .mayIncrease⟩
/-- Annex II, Art. 28(8): specialised perennial crops. -/
def rowAecPerennial : AnnexIIRow := ⟨"28(8)", "Agri-environment-climate",
  .amount (eur 900), false, "Per ha per year for specialised perennial crops", .mayIncrease⟩
/-- Annex II, Art. 28(8): other land uses. -/
def rowAecOther : AnnexIIRow := ⟨"28(8)", "Agri-environment-climate",
  .amount (eur 450), false, "Per ha per year for other land uses", .mayIncrease⟩
/-- Annex II, Art. 28(8): local breeds. -/
def rowAecBreeds : AnnexIIRow := ⟨"28(8)", "Agri-environment-climate",
  .amount (eur 200), false, "Per livestock unit per year for local breeds in danger of being lost to farming", .mayIncrease⟩
/-- Annex II, Art. 29(5): annual crops. -/
def rowOrgAnnual : AnnexIIRow := ⟨"29(5)", "Organic farming",
  .amount (eur 600), false, "Per ha per year for annual crops", .mayIncrease⟩
/-- Annex II, Art. 29(5): specialised perennial crops. -/
def rowOrgPerennial : AnnexIIRow := ⟨"29(5)", "Organic farming",
  .amount (eur 900), false, "Per ha per year for specialised perennial crops", .mayIncrease⟩
/-- Annex II, Art. 29(5): other land uses. -/
def rowOrgOther : AnnexIIRow := ⟨"29(5)", "Organic farming",
  .amount (eur 450), false, "Per ha per year for other land uses", .mayIncrease⟩
/-- Annex II, Art. 30(7): initial period. -/
def rowNaturaInitial : AnnexIIRow := ⟨"30(7)", "Natura 2000 and Water Framework Directive payments",
  .amount (eur 500), false, "Per ha per year maximum in the initial period not exceeding five years", .mayIncrease⟩
/-- Annex II, Art. 30(7): ordinary maximum. -/
def rowNatura : AnnexIIRow := ⟨"30(7)", "Natura 2000 and Water Framework Directive payments",
  .amount (eur 200), false, "Per ha per year maximum", .mayIncrease⟩
/-- Annex II, Art. 30(7): WFD minimum. -/
def rowWfdMinimum : AnnexIIRow := ⟨"30(7)", "Natura 2000 and Water Framework Directive payments",
  .amount (eur 50), true, "Per ha per year minimum for Water Framework Directive payments", .mayDecrease⟩
/-- Annex II, Art. 31(3): ANC minimum. -/
def rowAncMinimum : AnnexIIRow := ⟨"31(3)", "Payments to areas facing natural or other specific constraints",
  .amount (eur 25), true, "Minimum per ha per year on average of the area of the beneficiary receiving support", .none⟩
/-- Annex II, Art. 31(3): ANC maximum. -/
def rowAncMaximum : AnnexIIRow := ⟨"31(3)", "Payments to areas facing natural or other specific constraints",
  .amount (eur 250), false, "Maximum per ha per year", .mayIncrease⟩
/-- Annex II, Art. 31(3): mountain maximum. -/
def rowAncMountain : AnnexIIRow := ⟨"31(3)", "Payments to areas facing natural or other specific constraints",
  .amount (eur 450), false, "Maximum per ha per year in mountain areas as defined in Article 32(2)", .mayIncrease⟩
/-- Annex II, Art. 33(3): animal welfare. -/
def rowAnimalWelfare : AnnexIIRow := ⟨"33(3)", "Animal welfare",
  .amount (eur 500), false, "Per LU", .none⟩
/-- Annex II, Art. 34(3): forest-environment. -/
def rowForestEnvironment : AnnexIIRow := ⟨"34(3)", "Forest-environmental and climate services and forest conservation",
  .amount (eur 200), false, "Per ha per year", .mayIncrease⟩
/-- Annex II, Art. 37(5): insurance. -/
def rowInsurance : AnnexIIRow := ⟨"37(5)", "Crop, animal and plant insurance",
  .rate (pct 70), false, "Of the insurance premium due", .none⟩
/-- Annex II, Art. 38(5): mutual funds. -/
def rowMutualFund : AnnexIIRow := ⟨"38(5)", "Mutual funds for adverse climatic events, diseases, pests and environmental incidents",
  .rate (pct 70), false, "Of the eligible costs", .none⟩
/-- Annex II, Art. 39(5): income stabilisation tool. -/
def rowIST : AnnexIIRow := ⟨"39(5)", "Income stabilisation tool",
  .rate (pct 70), false, "Of the eligible costs", .none⟩

/-- Annex II: the whole table, in text order. -/
def annexII : List AnnexIIRow :=
  [rowAdvice, rowAdvisorTraining, rowPromotion, rowQuality,
   rowAgriLDR, rowAgriOutermost, rowAgriCroatia, rowAgriAegean, rowAgriOther,
   rowProcLDR, rowProcOutermost, rowProcAegean, rowProcOther, rowInfrastructure,
   rowPreventionIndividual, rowPreventionCollective, rowRestoration,
   rowYoungFarmer, rowNonAgricultural, rowSmallFarm, rowAgroforestry,
   rowForestLDR, rowForestOutermost, rowForestAegean, rowForestOther,
   rowProducerShare, rowProducerCap,
   rowAecAnnual, rowAecPerennial, rowAecOther, rowAecBreeds,
   rowOrgAnnual, rowOrgPerennial, rowOrgOther,
   rowNaturaInitial, rowNatura, rowWfdMinimum,
   rowAncMinimum, rowAncMaximum, rowAncMountain,
   rowAnimalWelfare, rowForestEnvironment, rowInsurance, rowMutualFund, rowIST]

/-- Annex II: 45 value cells; two of them are minima. -/
theorem annexII_shape : annexII.length = 45 ∧
    (annexII.filter (fun r => r.isMinimum)).length = 2 := by decide

/-- Annex II: every rate in the table is at most 100 %. -/
theorem annexII_rates_le_100 :
    annexII.all (fun r => match r.limit with | .rate b => decide (b ≤ 10000) | .amount _ => true) = true := by
  decide

/-- Annex II, footnote (*1): an area or livestock payment within its ceiling, or above it in a
duly substantiated case where the row allows an increase. -/
def withinCeiling (r : AnnexIIRow) (payment : Nat) (substantiated : Bool) : Bool :=
  decide (payment ≤ r.value) || (substantiated && r.footnote == .mayIncrease)

/-- Annex II: the animal welfare ceiling has no footnote and cannot be exceeded. -/
theorem animalWelfare_hard_cap (p : Nat) (h : rowAnimalWelfare.value < p) (s : Bool) :
    withinCeiling rowAnimalWelfare p s = false := by
  have h2 : eur 500 < p := h
  have : decide (p ≤ rowAnimalWelfare.value) = false :=
    decide_eq_false (by show ¬ (p ≤ eur 500); unfold eur at *; omega)
  unfold withinCeiling
  rw [this]
  cases s <;> rfl

/-! ## Regions -/

/-- Art. 59(3) and Annex II: the region in which the operation takes place. -/
structure Region where
  /-- Category under Art. 90(2) CPR (Art. 2(1)). -/
  category : CPR2014.Category
  /-- GDP per head 2007-2013 below 75 % of the EU-25 average but above 75 % of the EU-27. -/
  formerConvergence : Bool := false
  outermost : Bool := false
  /-- Smaller Aegean islands within the meaning of Regulation (EU) No 229/2013. -/
  smallerAegean : Bool := false
  /-- Overseas territory of a Member State (Art. 59(6)). -/
  overseas : Bool := false
  deriving DecidableEq, Repr

/-- Helper for Art. 59(3): less developed region. -/
def Region.lessDeveloped (r : Region) : Bool :=
  match r.category with
  | .lessDeveloped => true
  | _ => false

/-- Helper for Art. 59(3)(c): transition region. -/
def Region.transition (r : Region) : Bool :=
  match r.category with
  | .transition => true
  | _ => false

/-! ## Art. 17 and Annex II: investment support rates -/

/-- Art. 17(1)(a) and (b): agricultural holdings or processing and marketing. -/
inductive Sector where
  | agricultural
  | processing
  deriving DecidableEq, Repr

/-- Art. 17(3) and Annex II: an investment operation. -/
structure Investment where
  sector : Sector
  region : Region
  /-- Croatia, investment to implement Directive 91/676/EEC within four years of accession. -/
  croatiaNitrates : Bool := false
  /-- Financed from Art. 58a(1) resources contributing to the recovery. -/
  euri : Bool := false
  youngFarmer : Bool := false
  collectiveOrIntegrated : Bool := false
  mergerOfPOs : Bool := false
  /-- In an area facing natural or other specific constraints (Art. 32). -/
  anc : Bool := false
  eip : Bool := false
  /-- Linked to operations under Arts. 28 and 29. -/
  linkedToAgriEnvOrOrganic : Bool := false
  /-- Art. 7(3): thematic sub-programme on small farms, short supply chains, climate or
  biodiversity. -/
  thematic : Bool := false
  deriving DecidableEq, Repr

/-- Helper for Annex II, Arts. 17(3) and 26(4): 75 % row, middle row, or 40 %. -/
def tierRate (high mid : Bool) (midRate : Nat) : Nat :=
  if high then pct 75 else if mid then midRate else pct 40

/-- Helper for Annex II: a tier rate never exceeds 75 % when the middle rate does not. -/
theorem tierRate_le (h m : Bool) (r : Nat) (hr : r ≤ 7500) : tierRate h m r ≤ 7500 := by
  unfold tierRate pct; cases h <;> cases m <;> simp [hr]

/-- Annex II, Art. 17(3): the base rate of the investment row. -/
def investmentBase (i : Investment) : Nat :=
  match i.sector with
  | .agricultural =>
    tierRate (i.region.outermost || i.region.smallerAegean || i.croatiaNitrates)
      (i.region.lessDeveloped || i.region.formerConvergence) (pct 50)
  | .processing =>
    tierRate (i.region.outermost || i.region.smallerAegean)
      (i.region.lessDeveloped || i.region.formerConvergence) (pct 50)

/-- Helper for Annex II: base rates are at most 75 %. -/
theorem investmentBase_le (i : Investment) : investmentBase i ≤ 7500 := by
  unfold investmentBase; split <;> exact tierRate_le _ _ _ (by decide)

/-- Annex II, Art. 17(3): plus at most 35 points for EURI-financed operations, at most 75 %. -/
def euriRate (base : Nat) (euri : Bool) : Nat :=
  if euri then min (base + pct 35) (pct 75) else base

/-- Helper for Annex II: the EURI increase never lowers a rate of at most 75 %. -/
theorem le_euriRate (b : Nat) (hb : b ≤ 7500) (e : Bool) : b ≤ euriRate b e := by
  unfold euriRate pct; split <;> omega

/-- Helper for Annex II: the EURI rate stays at most 75 %. -/
theorem euriRate_le (b : Nat) (hb : b ≤ 7500) (e : Bool) : euriRate b e ≤ 7500 := by
  unfold euriRate pct; split <;> omega

/-- Annex II, Art. 17(3): operations eligible for the 20-point increase (agricultural sector:
young farmers, collective investments and integrated projects including mergers of producer
organisations, ANC areas, EIP, investments linked to Arts. 28 and 29; processing: EIP and mergers
of producer organisations). -/
def priorityIncrease (i : Investment) : Bool :=
  match i.sector with
  | .agricultural => i.youngFarmer || i.collectiveOrIntegrated || i.mergerOfPOs || i.anc || i.eip ||
      i.linkedToAgriEnvOrOrganic
  | .processing => i.eip || i.mergerOfPOs

/-- Annex II and Art. 7(3): the increases, 20 points and 10 points. -/
def increase (prio thematic : Bool) : Nat :=
  (if prio then pct 20 else 0) + (if thematic then pct 10 else 0)

/-- Art. 17(3), Art. 7(3) and Annex II: maximum support rate of an investment, combined at most
90 %. -/
def investmentRate (i : Investment) : Nat :=
  min (euriRate (investmentBase i) i.euri + increase (priorityIncrease i) i.thematic) (pct 90)

/-- Art. 17(3): the maximum combined support rate may not exceed 90 %. -/
theorem investmentRate_le_90 (i : Investment) : investmentRate i ≤ 9000 := by
  unfold investmentRate pct; exact Nat.min_le_right _ _

/-- Art. 17(3): increases never lower the Annex II base rate. -/
theorem base_le_investmentRate (i : Investment) : investmentBase i ≤ investmentRate i := by
  have h1 := investmentBase_le i
  have h2 := le_euriRate (investmentBase i) h1 i.euri
  have h3 := euriRate_le (investmentBase i) h1 i.euri
  unfold investmentRate pct
  omega

/-- Annex II: the 20-point increase never lowers the rate. -/
theorem increase_mono (b : Nat) (t : Bool) :
    min (b + increase false t) 9000 ≤ min (b + increase true t) 9000 := by
  unfold increase pct; cases t <;> simp <;> omega

/-- Art. 17(4) and Annex II: non-productive investments and infrastructure, 100 %. -/
def infrastructureRate : Nat := rowInfrastructure.value

/-! ## Arts. 15, 16, 18, 19, 23, 24, 26, 27: other Annex II limits -/

/-- Art. 15(8) and Annex II: advice within EUR 1 500 per advice. -/
def adviceLawful (amount : Nat) : Bool := decide (amount ≤ rowAdvice.value)

/-- Art. 15(8) and Annex II: training of advisors within EUR 200 000 per three years. -/
def advisorTrainingLawful (threeYearTotal : Nat) : Bool :=
  decide (threeYearTotal ≤ rowAdvisorTraining.value)

/-- Art. 16(3): maximum number of years of support, five minus the years elapsed since initial
participation before the application. -/
def qualitySchemeYears (yearsSinceInitialParticipation : Nat) : Nat :=
  5 - yearsSinceInitialParticipation

/-- Art. 16(3) and (4), Annex II: annual incentive within EUR 3 000 per holding, in a year within
the maximum duration. -/
def qualitySchemeLawful (yearsSinceInitial year amount : Nat) : Bool :=
  decide (1 ≤ year) && decide (year ≤ qualitySchemeYears yearsSinceInitial) &&
    decide (amount ≤ rowQuality.value)

/-- Art. 18(5): the three kinds of Art. 18 operation. -/
inductive Restoration where
  | preventionIndividual
  | preventionCollective
  | restoration
  deriving DecidableEq, Repr

/-- Art. 18(5) and Annex II: support rate. -/
def restorationRate : Restoration → Nat
  | .preventionIndividual => rowPreventionIndividual.value
  | .preventionCollective => rowPreventionCollective.value
  | .restoration => rowRestoration.value

/-- Art. 18(3): restoration support requires formal recognition of a natural disaster destroying
at least 30 % of the relevant agricultural potential. -/
def restorationEligible (recognised : Bool) (destroyedBps : Nat) : Bool :=
  recognised && decide (pct 30 ≤ destroyedBps)

/-- Art. 24(3): restoration of forest potential requires recognition and destruction of at least
20 % of the relevant forest potential. -/
def forestRestorationEligible (recognised : Bool) (destroyedBps : Nat) : Bool :=
  recognised && decide (pct 20 ≤ destroyedBps)

/-- Arts. 18(3) and 24(3): the forest threshold is lower than the agricultural one. -/
theorem forest_threshold_lower (r : Bool) (d : Nat) (h : restorationEligible r d = true) :
    forestRestorationEligible r d = true := by
  unfold restorationEligible forestRestorationEligible pct at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨h.1, by omega⟩

/-- Art. 19(1)(a): kinds of business start-up aid. -/
inductive StartUp where
  /-- Art. 19(1)(a)(i). -/
  | youngFarmer
  /-- Art. 19(1)(a)(ii). -/
  | nonAgricultural
  /-- Art. 19(1)(a)(iii). -/
  | smallFarm
  deriving DecidableEq, Repr

/-- Art. 19(6) and Annex II: maximum start-up aid; young farmers plus at most EUR 30 000 from
Art. 58a(1) resources. -/
def startUpMax (k : StartUp) (euri : Bool) : Nat :=
  match k with
  | .youngFarmer => rowYoungFarmer.value + (if euri then eur 30000 else 0)
  | .nonAgricultural => rowNonAgricultural.value
  | .smallFarm => rowSmallFarm.value

/-- Art. 19(6): EUR 100 000 at most for a young farmer financed from EURI resources. -/
theorem youngFarmer_euri_max : startUpMax .youngFarmer true = eur 100000 := by decide

/-- Art. 19(4): the start-up application deadline, 24 months after setting up. -/
def startUpApplicationDeadline (setUp : Date) : Date := setUp.addMonths 24

/-- Art. 19(4): the business plan starts at the latest nine months after the grant decision. -/
def businessPlanStartDeadline (grant : Date) : Date := grant.addMonths 9

/-- Art. 19(4): the young farmer complies with Art. 9 of Regulation 1307/2013 (active farmer)
within 18 months from the grant decision. -/
def activeFarmerDeadline (grant : Date) : Date := grant.addMonths 18

/-- Art. 19(4): the application deadline is not before the date of setting up. -/
theorem setUp_le_deadline {d : Date} (hd : d.Valid) : d ≤ startUpApplicationDeadline d :=
  Date.toDays_le_addMonths hd 24

/-- Art. 19(4): the plan start deadline is not before the grant decision. -/
theorem grant_le_planStart {g : Date} (hg : g.Valid) : g ≤ businessPlanStartDeadline g :=
  Date.toDays_le_addMonths hg 9

/-- Art. 19: a young farmer start-up aid file. -/
structure StartUpFile where
  setUp : Date
  applied : Date
  granted : Date
  planStarted : Date
  /-- Duration of the business plan in years. -/
  planYears : Nat
  instalments : Nat
  amount : Nat
  euri : Bool := false
  deriving DecidableEq, Repr

/-- Art. 19(4) to (6): application in time, plan started in time, at most five years, at least
two instalments, within the Annex II ceiling. -/
def youngFarmerAidLawful (f : StartUpFile) : Bool :=
  decide (f.applied ≤ startUpApplicationDeadline f.setUp) &&
    decide (f.planStarted ≤ businessPlanStartDeadline f.granted) &&
    decide (f.planYears ≤ 5) && decide (2 ≤ f.instalments) &&
    decide (f.amount ≤ startUpMax .youngFarmer f.euri)

/-- Art. 19(1)(a)(i) and (iii), C-119/20: cumulation of small farm aid and young farmer aid is
lawful when each stays within its own ceiling, unless the Member State excludes cumulation. -/
def cumulationLawful (smallFarmAid youngFarmerAid : Nat) (euri msExcludes : Bool) : Bool :=
  !msExcludes && decide (smallFarmAid ≤ startUpMax .smallFarm euri) &&
    decide (youngFarmerAid ≤ startUpMax .youngFarmer euri)

/-- Art. 19(2) and (7): small farmers scheme transfer, eligible for at least one year; 120 % of
the annual payment. -/
def smallFarmerTransferPayment (yearsEligible annualPayment : Nat) : Nat :=
  if 1 ≤ yearsEligible then annualPayment * 120 / 100 else 0

/-- Art. 17(5): investments to comply with Union standards, at most 24 months from setting up. -/
def youngFarmerStandardsEnd (setUp : Date) : Date := setUp.addMonths 24

/-- Art. 17(6): investments to comply with new Union requirements, at most 12 months from the date
they become mandatory for the holding. -/
def newRequirementsEnd (mandatory : Date) : Date := mandatory.addMonths 12

/-- Art. 23(3) and Annex II: agroforestry, 80 %. -/
def agroforestryRate : Nat := rowAgroforestry.value

/-- Art. 26(4) and Annex II: forestry technologies; the middle row is for less developed regions
only. -/
def forestryRate (r : Region) : Nat :=
  tierRate (r.outermost || r.smallerAegean) r.lessDeveloped (pct 65)

/-- Arts. 17(3) and 26(4): counterexample, a former convergence region gets 50 % for farm
investments but only 40 % for forestry investments. -/
theorem forestry_not_like_farms :
    let r : Region := { category := .moreDeveloped, formerConvergence := true }
    investmentBase { sector := .agricultural, region := r } = 5000 ∧ forestryRate r = 4000 := by
  decide

/-- Art. 27(3) and (4), Annex II: ceiling for a year after recognition, 10 % of marketed
production and EUR 100 000, only in the first five years. -/
def producerGroupCap (marketed yearAfterRecognition : Nat) : Nat :=
  if 1 ≤ yearAfterRecognition ∧ yearAfterRecognition ≤ 5 then
    min (marketed * rowProducerShare.value / 10000) rowProducerCap.value
  else 0

/-- Art. 27(4): never more than EUR 100 000 a year. -/
theorem producerGroupCap_le (m y : Nat) : producerGroupCap m y ≤ eur 100000 := by
  unfold producerGroupCap
  split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- Art. 27(3): support is degressive, each annual amount at most the previous one. -/
def degressive : List Nat → Bool
  | a :: b :: t => decide (b ≤ a) && degressive (b :: t)
  | _ => true

/-! ## Arts. 28 to 34: area and animal payments -/

/-- Annex II, Arts. 28(8) and 29(5): land use classes. -/
inductive LandUse where
  | annualCrops
  | perennialCrops
  | otherLandUses
  deriving DecidableEq, Repr

/-- Art. 28(8) and Annex II: agri-environment-climate row for a land use. -/
def aecRow : LandUse → AnnexIIRow
  | .annualCrops => rowAecAnnual
  | .perennialCrops => rowAecPerennial
  | .otherLandUses => rowAecOther

/-- Art. 29(5) and Annex II: organic farming row for a land use. -/
def organicRow : LandUse → AnnexIIRow
  | .annualCrops => rowOrgAnnual
  | .perennialCrops => rowOrgPerennial
  | .otherLandUses => rowOrgOther

/-- Annex II: organic farming ceilings equal the agri-environment-climate ceilings. -/
theorem organic_eq_aec (u : LandUse) : (organicRow u).value = (aecRow u).value := by
  cases u <;> rfl

/-- Annex II: perennial crops have the highest per hectare ceiling. -/
theorem perennial_highest (u : LandUse) : (aecRow u).value ≤ (aecRow .perennialCrops).value := by
  cases u <;> decide

/-- Arts. 28(6), 29(4), 33(3), 34(3): maximum transaction costs, 20 % of the premium, 30 % for
commitments by groups (not for Arts. 33 and 34). -/
def transactionCostCap (premium : Nat) (group : Bool) : Nat :=
  premium * (if group then 30 else 20) / 100

/-- Art. 28(8), second subparagraph: no agri-environment-climate support for commitments covered
by organic farming. -/
def aecAllowed (coveredByOrganic : Bool) : Bool := !coveredByOrganic

/-- Arts. 28(5), 29(3) and 33(2): the area or animal measure of a commitment. -/
inductive CommitmentMeasure where
  | agriEnvClimate
  | organicConversion
  | organicMaintenance
  | animalWelfare
  deriving DecidableEq, Repr

/-- Arts. 28(5), 29(3), 33(2): a commitment. -/
structure Commitment where
  measure : CommitmentMeasure
  startYear : Nat
  years : Nat
  /-- The programme sets a longer period for this type of commitment. -/
  longerInProgramme : Bool := false
  /-- New commitment directly following the initial period, with a shorter programme period. -/
  followsInitial : Bool := false
  /-- The programme uses the derogation for new commitments in 2021 and 2022. -/
  derogation2122 : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 28(5), 29(3), 33(2): lawful duration. Before 2021, five to seven years (animal welfare
one to seven), longer if the programme so provides, shorter after the initial period, and for
organic conversion a shorter initial period (C-329/22); from 2021, one to three years, longer in
2021 and 2022 under the derogation. -/
def commitmentLawful (c : Commitment) : Bool :=
  if 2021 ≤ c.startYear then
    (decide (1 ≤ c.years) && decide (c.years ≤ 3)) ||
      (c.derogation2122 && decide (c.startYear ≤ 2022) && decide (3 < c.years))
  else
    match c.measure with
    | .animalWelfare => decide (1 ≤ c.years) && decide (c.years ≤ 7)
    | .organicConversion => decide (1 ≤ c.years) && (decide (c.years ≤ 7) || c.longerInProgramme)
    | _ => decide (1 ≤ c.years) &&
        ((decide (5 ≤ c.years) && (decide (c.years ≤ 7) || c.longerInProgramme)) || c.followsInitial)

/-- Arts. 28(5), 29(3), 33(2): a five-year commitment started in 2023 is unlawful, even under the
2021-2022 derogation. -/
theorem fiveYears_2023_unlawful (m : CommitmentMeasure) (l f : Bool) :
    commitmentLawful ⟨m, 2023, 5, l, f, true⟩ = false := by
  cases m <;> rfl

/-- Arts. 28(5), 29(3), 33(2): from 2022 an annual extension may not go beyond one year. -/
def extensionLawful (year extensionYears : Nat) : Bool :=
  decide (year < 2022) || decide (extensionYears ≤ 1)

/-- Art. 30(7) and Annex II: Natura 2000 and WFD ceiling, EUR 500 in an initial period of at
most five years, then EUR 200. -/
def naturaCeiling (yearOfCommitment : Nat) (initialPeriodYears : Nat) : Nat :=
  if yearOfCommitment ≤ min initialPeriodYears 5 then rowNaturaInitial.value else rowNatura.value

/-- Art. 30(6)(b): other protected areas count only up to 5 % of the designated Natura 2000 areas
covered by the programme. -/
def otherProtectedAreasLawful (otherHa naturaHa : Nat) : Bool :=
  decide (100 * otherHa ≤ 5 * naturaHa)

/-- Art. 30(1) and (3), C-234/20: no Natura 2000 payment for a restriction known to the owner when
acquiring the land. -/
def naturaPaymentAvailable (requirementBeyondGAEC ownerKnewAtAcquisition : Bool) : Bool :=
  requirementBeyondGAEC && !ownerKnewAtAcquisition

/-- Art. 30(7), Annex II footnote (*2): WFD payments at least EUR 50 per ha unless decreased in a
substantiated case. -/
def wfdMinimumMet (payment : Nat) (substantiated : Bool) : Bool :=
  decide (rowWfdMinimum.value ≤ payment) || substantiated

/-! ## Arts. 31 and 32: areas facing natural or other specific constraints -/

/-- Art. 31(3) and Annex II: lawful average payment per hectare: at least EUR 25, at most EUR 250
(EUR 450 in mountain areas), or more in a substantiated case. -/
def ancPaymentLawful (averagePerHa : Nat) (mountain substantiated : Bool) : Bool :=
  decide (rowAncMinimum.value ≤ averagePerHa) &&
    (decide (averagePerHa ≤ (if mountain then rowAncMountain else rowAncMaximum).value) ||
      substantiated)

/-- Art. 31(3): the minimum is binding even in a substantiated case. -/
theorem anc_below_minimum (p : Nat) (h : p < eur 25) (m s : Bool) :
    ancPaymentLawful p m s = false := by
  have : decide (rowAncMinimum.value ≤ p) = false :=
    decide_eq_false (by show ¬ (eur 25 ≤ p); unfold eur at *; omega)
  unfold ancPaymentLawful
  rw [this]
  rfl

/-- Art. 31(4): degressivity above a threshold is required unless only the minimum is paid. -/
def degressivityRequired (paysOnlyMinimum : Bool) : Bool := !paysOnlyMinimum

/-- Art. 31(2), C-239/23: entitlement under a programme that provides for ANC payments: active
farmer, area designated under Art. 32 and situated in the programme region; the farmer's place of
business is irrelevant. -/
def ancEligible (activeFarmer designated areaInRegion _placeOfBusinessInRegion : Bool) : Bool :=
  activeFarmer && designated && areaInRegion

/-- C-239/23: the place of business cannot change eligibility. -/
theorem anc_placeOfBusiness_irrelevant (a d r : Bool) : ancEligible a d r true = ancEligible a d r false :=
  rfl

/-- Art. 31(5): phasing-out payments for areas no longer eligible, per hectare in cents, one per
year from `startYear`. -/
structure PhaseOut where
  startYear : Nat
  /-- Average 2007-2013 payment per hectare under Art. 36(a)(ii) of Regulation 1698/2005. -/
  average0713 : Nat
  payments : List Nat
  deriving DecidableEq, Repr

/-- Helper for Art. 31(5): each payment from 2021 is lawful only in an extended programme, in 2021
or 2022, at most EUR 25 per hectare. -/
def yearsLawful (extended : Bool) : Nat → List Nat → Bool
  | _, [] => true
  | y, p :: t =>
    (decide (y ≤ 2020) || (extended && decide (y ≤ 2022) && decide (p ≤ eur 25))) &&
      yearsLawful extended (y + 1) t

/-- Helper for Art. 31(5): the last element of a list. -/
def lastOf : List Nat → Option Nat
  | [] => none
  | [a] => some a
  | _ :: t => lastOf t

/-- Art. 31(5): start at the latest in 2019, at most four years, degressive, first payment at
most 80 % of the 2007-2013 average, years after 2020 only for extended programmes at EUR 25; a
schedule ending in 2020 or earlier ends at no more than 20 % of the average or EUR 25. -/
def PhaseOut.lawful (p : PhaseOut) (extended : Bool) : Bool :=
  decide (p.startYear ≤ 2019) && decide (p.payments.length ≤ 4) && degressive p.payments &&
    (match p.payments.head? with
     | some f => decide (100 * f ≤ 80 * p.average0713)
     | none => true) &&
    yearsLawful extended p.startYear p.payments &&
    (if p.startYear + p.payments.length ≤ 2021 then
      match lastOf p.payments with
      | some l => decide (100 * l ≤ 20 * p.average0713) || decide (l ≤ eur 25)
      | none => true
    else true)

/-- Art. 31(5): a four-year schedule 2017-2020 from an average of EUR 150: 120, 90, 60, 30. -/
theorem phaseOut_witness :
    PhaseOut.lawful ⟨2017, eur 150, [eur 120, eur 90, eur 60, eur 30]⟩ false = true := by decide

/-- Art. 31(5): a payment in 2021 needs an extended programme and at most EUR 25. -/
theorem phaseOut_2021 :
    PhaseOut.lawful ⟨2019, eur 100, [eur 80, eur 40, eur 25]⟩ false = false ∧
    PhaseOut.lawful ⟨2019, eur 100, [eur 80, eur 40, eur 25]⟩ true = true ∧
    PhaseOut.lawful ⟨2019, eur 100, [eur 80, eur 40, eur 30]⟩ true = false := by decide

/-- Annex III: biophysical measurements of an area. -/
structure Biophysical where
  /-- Length of growing period, days above 5 °C. -/
  growingDays : Nat
  /-- Thermal-time sum, degree-days. -/
  thermalSum : Nat
  /-- Ratio of annual precipitation to potential evapotranspiration, per mille. -/
  pPetPermille : Nat
  /-- Days at or above field capacity. -/
  excessMoistureDays : Nat
  limitedDrainage : Bool
  unfavourableTexture : Bool
  /-- Depth to hard rock or hard pan, cm. -/
  rootingDepthCm : Nat
  /-- Salinity, tenths of dS/m in the topsoil. -/
  salinityTenths : Nat
  /-- Exchangeable sodium percentage, tenths. -/
  sodicityTenths : Nat
  /-- Topsoil pH in water, tenths. -/
  phTenths : Nat
  /-- Slope, percent. -/
  slopePct : Nat
  deriving DecidableEq, Repr

/-- Annex III: the numbered criteria met at the threshold value (low temperature, dryness, excess
soil moisture, drainage, texture, rooting depth, chemical properties, slope). -/
def Biophysical.criteriaMet (b : Biophysical) : List Bool :=
  [decide (b.growingDays ≤ 180) || decide (b.thermalSum ≤ 1500),
   decide (b.pPetPermille ≤ 500),
   decide (230 ≤ b.excessMoistureDays),
   b.limitedDrainage,
   b.unfavourableTexture,
   decide (b.rootingDepthCm ≤ 30),
   decide (40 ≤ b.salinityTenths) || decide (60 ≤ b.sodicityTenths) || decide (b.phTenths ≤ 50),
   decide (15 ≤ b.slopePct)]

/-- Art. 32(4), Annex III: the criteria met within a margin of 20 % of the threshold value. -/
def Biophysical.criteriaNearlyMet (b : Biophysical) : List Bool :=
  [decide (b.growingDays ≤ 216) || decide (b.thermalSum ≤ 1800),
   decide (b.pPetPermille ≤ 600),
   decide (184 ≤ b.excessMoistureDays),
   b.limitedDrainage,
   b.unfavourableTexture,
   decide (b.rootingDepthCm ≤ 36),
   decide (32 ≤ b.salinityTenths) || decide (48 ≤ b.sodicityTenths) || decide (b.phTenths ≤ 60),
   decide (12 ≤ b.slopePct)]

/-- Helper for Annex III: number of `true` entries. -/
def countTrue (l : List Bool) : Nat := (l.filter id).length

/-- Art. 32(3): an area facing significant natural constraints, at least 60 % of the agricultural
area meeting at least one criterion (share in basis points of the land meeting it). -/
def significantConstraint (shareMeetingOneBps : Nat) : Bool := decide (pct 60 ≤ shareMeetingOneBps)

/-- Art. 32(4): areas affected by specific constraints, at most 10 % of the Member State's area
unless its whole territory was a handicapped area under the earlier Regulations. -/
def specificConstraintsLawful (areaHa msAreaHa : Nat) (wholeTerritoryBefore : Bool) : Bool :=
  wholeTerritoryBefore || decide (10 * areaHa ≤ msAreaHa)

/-! ## Arts. 36 to 39a: risk management -/

/-- Arts. 37 to 39a: production or income in the five preceding years, oldest first. -/
structure History where
  y1 : Nat
  y2 : Nat
  y3 : Nat
  y4 : Nat
  y5 : Nat
  deriving DecidableEq, Repr

/-- Arts. 37(1), 38(3), 39(1): average of the preceding three years. -/
def History.threeYear (h : History) : Nat := (h.y3 + h.y4 + h.y5) / 3

/-- Arts. 37(1), 38(3), 39(1): three-year average of the preceding five years excluding the
highest and lowest entry. -/
def History.olympic (h : History) : Nat :=
  let hi := max h.y1 (max h.y2 (max h.y3 (max h.y4 h.y5)))
  let lo := min h.y1 (min h.y2 (min h.y3 (min h.y4 h.y5)))
  (h.y1 + h.y2 + h.y3 + h.y4 + h.y5 - hi - lo) / 3

/-- Arts. 37 to 39a: loss or drop strictly above `thresholdPct` percent of the reference. -/
def exceedsShare (loss reference thresholdPct : Nat) : Bool :=
  decide (thresholdPct * reference < 100 * loss)

/-- Arts. 38(3) and 39(1): a lower threshold never excludes a loss that a higher one admits. -/
theorem exceedsShare_mono {l r t1 t2 : Nat} (h : t1 ≤ t2) (hx : exceedsShare l r t2 = true) :
    exceedsShare l r t1 = true := by
  unfold exceedsShare at *
  simp only [decide_eq_true_eq] at *
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right r h) hx

/-- Art. 37(1): insurance covers losses destroying more than 20 % of average annual production. -/
def insuranceEligible (loss reference : Nat) : Bool := exceedsShare loss reference 20

/-- Arts. 38(3) and 39(1): the Member State may reduce the 30 % threshold to not less than 20 %. -/
def thresholdLawful (t : Nat) : Bool := decide (20 ≤ t) && decide (t ≤ 30)

/-- Art. 38(3): mutual fund compensation for losses above the chosen threshold. -/
def mutualFundEligible (loss reference threshold : Nat) : Bool :=
  thresholdLawful threshold && exceedsShare loss reference threshold

/-- Art. 39(1): income stabilisation tool, drop above the threshold and compensation below 70 %
of the income lost. -/
def istLawful (drop reference threshold compensation : Nat) : Bool :=
  thresholdLawful threshold && exceedsShare drop reference threshold &&
    decide (10 * compensation < 7 * drop)

/-- Art. 39a(1): sector-specific tool, threshold of at least 20 %. -/
def sectorIstEligible (drop reference threshold : Nat) : Bool :=
  decide (20 ≤ threshold) && exceedsShare drop reference threshold

/-- Arts. 37(5), 38(5), 39(5) and Annex II: 70 % of the premium or eligible costs. -/
def riskSupportMax (base : Nat) : Nat := base * rowInsurance.value / 10000

/-! ## Arts. 39b and 39c: exceptional temporary support -/

/-- Arts. 39b and 39c: the crisis. -/
inductive Crisis where
  | covid
  | ukraine
  deriving DecidableEq, Repr

/-- Arts. 39b(2) and 39c(2): farmer or SME. -/
inductive Beneficiary where
  | farmer
  | sme
  deriving DecidableEq, Repr

/-- Arts. 39b(5) and 39c(5): maximum lump sum. -/
def lumpSumMax : Crisis → Beneficiary → Nat
  | .covid, .farmer => eur 7000
  | .covid, .sme => eur 50000
  | .ukraine, .farmer => eur 15000
  | .ukraine, .sme => eur 100000

/-- Arts. 39b(4) and 39c(4): approval deadline. -/
def approvalDeadline : Crisis → Date
  | .covid => ⟨2021, 6, 30⟩
  | .ukraine => ⟨2023, 3, 31⟩

/-- Arts. 39b(4) and 39c(4): payment deadline. -/
def paymentDeadline : Crisis → Date
  | .covid => ⟨2021, 12, 31⟩
  | .ukraine => ⟨2023, 10, 15⟩

/-- Arts. 39b(4) and 39c(4): approval precedes payment. -/
theorem approval_before_payment (c : Crisis) : approvalDeadline c < paymentDeadline c := by
  cases c <;> decide

/-- Arts. 39b and 39c: lump sum within the maximum, approved and paid in time. -/
def lumpSumLawful (c : Crisis) (b : Beneficiary) (amount : Nat) (approved paid : Date) : Bool :=
  decide (amount ≤ lumpSumMax c b) && decide (approved ≤ approvalDeadline c) &&
    decide (paid ≤ paymentDeadline c)

/-! ## Arts. 58 and 58a: resources -/

/-- Art. 58(1): Union support 2014-2020, EUR 84 936 million in 2011 prices. -/
def total2014_2020 : Nat := eur 84936000000

/-- Art. 58(1), second subparagraph: maximum for 2021-2022, current prices. -/
def total2021_2022 : Nat := eur 26896831880

/-- Art. 58(2): Commission technical assistance, 0.25 % of the resources. -/
def commissionTA (resources : Nat) : Nat := resources * 25 / 10000

/-- Art. 58(3): indexation at 2 % per year. -/
def indexed (amount years : Nat) : Nat :=
  match years with
  | 0 => amount
  | n + 1 => indexed amount n * 102 / 100

/-- Art. 58a(1): EURI resources for 2021 and 2022. -/
def euri2021 : Nat := eur 2387718000

/-- Art. 58a(1): EURI resources for 2022. -/
def euri2022 : Nat := eur 5682768840

/-- Art. 58a(1): the two tranches add up to EUR 8 070 486 840. -/
theorem euri_total : euri2021 + euri2022 = eur 8070486840 := by decide

/-- Art. 58a(4) to (6): allocation of the EURI resources of a programme. -/
structure EuriAllocation where
  total : Nat
  /-- Measures of Art. 33 and Art. 59(5) and (6). -/
  environment : Nat
  /-- Measures of Arts. 17, 19, 20 and 35. -/
  economic : Nat
  technicalAssistance : Nat
  /-- Derogation from the 55 % threshold to respect non-regression (Art. 58a(5)). -/
  nonRegressionDerogation : Bool := false
  /-- The fourth subparagraph of Art. 51(2) applies (5 % instead of 4 %). -/
  smallAllocation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 58a(4) to (6): at least 37 % environment, at least 55 % economic (unless derogated),
technical assistance up to 4 % (5 %). -/
def EuriAllocation.lawful (a : EuriAllocation) : Bool :=
  decide (37 * a.total ≤ 100 * a.environment) &&
    (a.nonRegressionDerogation || decide (55 * a.total ≤ 100 * a.economic)) &&
    decide (100 * a.technicalAssistance ≤ (if a.smallAllocation then 5 else 4) * a.total)

/-! ## Art. 59: fund contribution -/

/-- Art. 59(3): maximum EAFRD contribution rate by region. -/
def baseContributionRate (r : Region) : Nat :=
  if r.outermost || r.smallerAegean || r.lessDeveloped then pct 85
  else if r.formerConvergence then pct 75
  else if r.transition then pct 63
  else pct 53

/-- Art. 59(3): the minimum EAFRD contribution rate, 20 %. -/
def minimumContributionRate : Nat := pct 20

/-- Art. 59(3): rates between 53 % and 85 %. -/
theorem baseContributionRate_bounds (r : Region) :
    5300 ≤ baseContributionRate r ∧ baseContributionRate r ≤ 8500 := by
  unfold baseContributionRate pct
  split
  · omega
  · split
    · omega
    · split <;> omega

/-- Art. 59(4): classes of operation with a derogating rate. -/
inductive OpClass where
  | standard
  /-- Art. 59(4)(a): Arts. 14, 27, 35, LEADER and Art. 19(1)(a)(i). -/
  | knowledgeCooperationLeader
  /-- Art. 59(4)(b): environment and climate operations under Arts. 17, 21(1)(a) and (b), 28,
  29, 30, 31 and 34. -/
  | environmentClimate
  /-- Art. 59(4)(c): Union-level financial instruments. -/
  | unionLevelFI
  /-- Art. 59(4)(e): funds transferred from direct payments. -/
  | transferredFunds
  /-- Art. 59(4)(ea): additional resources of Art. 58a(1). -/
  | recoveryResources
  deriving DecidableEq, Repr

/-- Art. 59(4): the derogating maximum (0 if none). Point (a) rises to 90 % in less developed,
outermost, Aegean and transition regions (points (b) and (c) of Art. 59(3)). -/
def derogationRate (r : Region) : OpClass → Nat
  | .standard => 0
  | .knowledgeCooperationLeader =>
    if r.outermost || r.smallerAegean || r.lessDeveloped || r.formerConvergence || r.transition
    then pct 90 else pct 80
  | .environmentClimate => pct 75
  | .unionLevelFI => pct 100
  | .transferredFunds => pct 100
  | .recoveryResources => pct 100

/-- Helper for Art. 59(4): derogating rates are at most 100 %. -/
theorem derogationRate_le (r : Region) (op : OpClass) : derogationRate r op ≤ 10000 := by
  cases op <;> simp only [derogationRate, pct] <;> (try split) <;> omega

/-- Art. 59(3) and (4): the maximum rate for a class of operation, the higher of the regional
rate and the derogating rate. -/
def measureRate (r : Region) (op : OpClass) : Nat := max (baseContributionRate r) (derogationRate r op)

/-- Art. 59(4)(d): plus 10 points for financial instruments under Art. 38(1)(b) CPR. -/
def fiTopUp (m : Nat) (fi : Bool) : Nat := if fi then min (m + pct 10) (pct 100) else m

/-- Art. 59(4)(g): plus 10 points, up to 95 %, for Member States under financial assistance, in
the first two years. -/
def assistanceTopUp (m : Nat) (a : Bool) : Nat := if a then max m (min (m + pct 10) (pct 95)) else m

/-- Art. 59(3) and (4): maximum contribution rate. -/
def maxContributionRate (r : Region) (op : OpClass) (fiPointB assistance : Bool) : Nat :=
  assistanceTopUp (fiTopUp (measureRate r op) fiPointB) assistance

/-- Art. 59(3) and (4): the maximum lies between the regional rate and 100 %. -/
theorem maxContributionRate_bounds (r : Region) (op : OpClass) (f a : Bool) :
    baseContributionRate r ≤ maxContributionRate r op f a ∧
      maxContributionRate r op f a ≤ 10000 := by
  have hb := baseContributionRate_bounds r
  have hd := derogationRate_le r op
  have h1 : baseContributionRate r ≤ measureRate r op ∧ measureRate r op ≤ 10000 := by
    unfold measureRate; omega
  have h2 : measureRate r op ≤ fiTopUp (measureRate r op) f ∧ fiTopUp (measureRate r op) f ≤ 10000 := by
    unfold fiTopUp pct; split <;> omega
  unfold maxContributionRate assistanceTopUp pct
  split <;> omega

/-- Art. 59(4)(b): environment operations reach 75 % in a 53 % region. -/
theorem environment_in_other_region :
    maxContributionRate { category := .moreDeveloped } .environmentClimate false false = 7500 := by
  decide

/-- Art. 59(3): a contribution rate set in a programme is lawful. -/
def contributionRateLawful (r : Region) (op : OpClass) (fiPointB assistance : Bool) (rate : Nat) :
    Bool :=
  decide (minimumContributionRate ≤ rate) && decide (rate ≤ maxContributionRate r op fiPointB assistance)

/-- Art. 59(2): EAFRD contribution on eligible public expenditure. -/
def contribution (eligiblePublic rate : Nat) : Nat := eligiblePublic * rate / 10000

/-- Art. 59(1): the contribution paid to a programme never exceeds the maximum in the approval
decision. -/
def contributionPaid (claimed maximum : Nat) : Nat := min claimed maximum

/-- Art. 59(6): a spending line of a programme. -/
structure SpendingLine where
  measure : Measure
  amount : Nat
  /-- Art. 17 investment for environment and climate. -/
  envClimateInvestment : Bool := false
  /-- Art. 30 payment related to the Water Framework Directive. -/
  wfd : Bool := false
  deriving DecidableEq, Repr

/-- Art. 59(6): lines counted towards the 30 %: Art. 17 environment and climate investments,
Arts. 21 (22 to 26), 28, 29 and 30 except WFD payments, Arts. 31, 32 and 34. -/
def SpendingLine.countsForEnvironment (l : SpendingLine) : Bool :=
  match l.measure with
  | .physicalInvestments => l.envClimateInvestment
  | .afforestation | .agroforestry | .forestDamage | .forestResilience | .forestryTechnologies => true
  | .agriEnvClimate | .organicFarming | .naturalConstraints | .forestEnvironment => true
  | .natura2000WFD => !l.wfd
  | _ => false

/-- Art. 59(6): amount counted towards the environment share. -/
def environmentSpending (ls : List SpendingLine) : Nat :=
  ls.foldl (fun acc l => if l.countsForEnvironment then acc + l.amount else acc) 0

/-- Art. 59(5) to (7): what is checked for a programme. -/
structure Programme where
  kind : ProgrammeKind
  /-- Total EAFRD contribution, without Art. 58a resources and without the additional support
  of Art. 14(1) of Regulation 1307/2013. -/
  total : Nat
  leader : Nat
  lines : List SpendingLine
  croatia : Bool := false
  /-- Outermost region or overseas territory (Art. 59(6), second subparagraph). -/
  outermostOrOverseas : Bool := false
  /-- Art. 39b support and the 2014-2020 contribution (Part One of Annex I). -/
  covid : Nat := 0
  total2014_2020 : Nat := 0
  /-- Art. 39c support and the 2021-2022 contribution (Part Two of Annex I). -/
  ukraine : Nat := 0
  total2021_2022 : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 59(5) and (7): at least 5 % (Croatia 2.5 %) for LEADER. -/
def Programme.leaderOk (p : Programme) : Bool :=
  p.kind == .nationalWithRegional ||
    decide ((if p.croatia then 250 else 500) * p.total ≤ 10000 * p.leader)

/-- Art. 59(6) and (7): at least 30 % for environment and climate measures. -/
def Programme.environmentOk (p : Programme) : Bool :=
  p.kind == .nationalWithRegional || p.outermostOrOverseas ||
    decide (30 * p.total ≤ 100 * environmentSpending p.lines)

/-- Art. 59(6a) and (6b): Art. 39b support at most 2 % and Art. 39c support at most 5 %. -/
def Programme.crisisCapsOk (p : Programme) : Bool :=
  decide (100 * p.covid ≤ 2 * p.total2014_2020) && decide (100 * p.ukraine ≤ 5 * p.total2021_2022)

/-- Art. 59(5) to (7): the ring-fencing rules of a programme. -/
def Programme.lawful (p : Programme) : Bool := p.leaderOk && p.environmentOk && p.crisisCapsOk

/-- Art. 59(5): what satisfies the general 5 % also satisfies the Croatian 2.5 %. -/
theorem leader_croatia_weaker (p : Programme) (h : p.leaderOk = true) :
    ({ p with croatia := true } : Programme).leaderOk = true := by
  unfold Programme.leaderOk at *
  simp only [Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq] at *
  rcases h with h | h
  · exact Or.inl h
  · right; cases hc : p.croatia <;> simp [hc] at h ⊢ <;> omega

/-! ## Art. 60: eligibility of expenditure -/

/-- Art. 60(2): an item of expenditure. -/
structure Expenditure where
  incurred : Date
  applicationSubmitted : Date
  approved : Option Date := none
  /-- Investment operation under a measure within the scope of Art. 42 TFEU. -/
  investmentArt42 : Bool := true
  /-- General costs of Art. 45(2)(c). -/
  generalCost : Bool := false
  /-- The programme provides for the emergency rule; date of the event. -/
  emergencyEvent : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 60(2): eligible as to timing; `afterApprovalOnly` if the programme requires expenditure
after approval (third subparagraph). -/
def timingEligible (afterApprovalOnly : Bool) (e : Expenditure) : Bool :=
  let afterApplication :=
    !e.investmentArt42 || e.generalCost || decide (e.applicationSubmitted ≤ e.incurred) ||
      (match e.emergencyEvent with
       | some ev => decide (ev ≤ e.incurred)
       | none => false)
  let afterApproval :=
    !afterApprovalOnly ||
      (match e.approved with
       | some a => decide (a ≤ e.incurred)
       | none => false)
  afterApplication && afterApproval

/-- Art. 60(1): expenditure linked to programme changes for emergency measures is eligible from the
event, instead of the request date of Art. 65(9) CPR. -/
def programmeChangeEligibleFrom (requested : Date) (emergencyEvent : Option Date) : Date :=
  match emergencyEvent with
  | some ev => CPR2014.earlier ev requested
  | none => requested

/-- Art. 60(1): the emergency rule never makes eligibility start later. -/
theorem emergency_not_later (req : Date) (e : Option Date) :
    (programmeChangeEligibleFrom req e).key ≤ req.key := by
  unfold programmeChangeEligibleFrom
  cases e with
  | none => exact Nat.le_refl _
  | some ev =>
    by_cases hk : ev.key ≤ req.key
    · simp [CPR2014.earlier, hk]
    · simp [CPR2014.earlier, hk]

/-- Art. 60(4): payments by beneficiaries supported by invoices and proof of payment, or documents
of equivalent probative value, except for simplified cost options. -/
def paymentSupported (invoices equivalent simplifiedCosts : Bool) : Bool :=
  invoices || equivalent || simplifiedCosts

/-! ## Art. 65: Member States' responsibilities -/

/-- Art. 65(2) and (3): authorities designated for a programme. -/
structure Authorities where
  managingAuthority : Bool
  accreditedPayingAgency : Bool
  certificationBody : Bool
  separationOfFunctions : Bool
  deriving DecidableEq, Repr

/-- Art. 65(2) and (3): all three authorities designated with separation of functions. -/
def Authorities.complete (a : Authorities) : Bool :=
  a.managingAuthority && a.accreditedPayingAgency && a.certificationBody && a.separationOfFunctions

/-! ## Art. 90: entry into force and application -/

/-- Art. 90: publication in OJ L 347 of 20 December 2013, entry into force the same day. -/
def entryIntoForce : Date := ⟨2013, 12, 20⟩

/-- Art. 90: application from 1 January 2014, the start of the CPR eligibility period. -/
def applicationDate : Date := ⟨2014, 1, 1⟩

/-- Art. 90: the application date is the CPR period start (Art. 65(2) CPR). -/
theorem applicationDate_eq_cpr : applicationDate = CPR2014.periodStart := rfl

/-- Art. 90: entry into force precedes application. -/
theorem inForce_before_application : entryIntoForce < applicationDate := by decide

/-- Art. 58(1) and the 2020/2220 extension: the programming years, 2014 to 2022. -/
def programmeYears : List Nat := (List.range 9).map (· + 2014)

/-- Art. 58(1): nine programme years, the last being 2022. -/
theorem programmeYears_shape : programmeYears.length = 9 ∧ programmeYears.getLast? = some 2022 := by
  decide

end EuLaw.Agriculture.RuralDevelopment
