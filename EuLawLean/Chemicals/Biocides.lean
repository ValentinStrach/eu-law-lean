import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) No 528/2012 on biocidal products (BPR)

Source: consolidated version 02012R0528-20261123 (23 November 2026, the latest on CELLAR on
11 December 2026), ELI <http://data.europa.eu/eli/reg/2012/528/oj>, retrieved from
<http://publications.europa.eu/resource/celex/02012R0528-20261123>. Last amendments: M17,
Regulation (EU) 2026/1165 (Art. 60(1) second subparagraph, Art. 95(5) second and third
subparagraphs), M18, Delegated Regulation (EU) 2026/447 (Annex I), and M19, Regulation (EU)
2026/2382 (Art. 2(8), defence exemptions). A CELLAR query of the acts amending 32012R0528 on
11 December 2026 returns no act later than 2026/2382, so all amendments are consolidated.

## Provisions modelled

* Art. 2(1) and Annex V: the 22 product-types in four main groups (disinfectants 1 to 5,
  preservatives 6 to 13, pest control 14 to 20, other 21 and 22). Art. 2(2): products within
  the scope of the listed instruments are excluded unless used for purposes those instruments
  do not address; Art. 2(5) (food or feed repellents, processing aids); Art. 2(8) (defence).
* Art. 3(1)(d) and (e): existing and new active substances (on the market on 14 May 2000).
* Arts. 4, 5, 9 and 10: approval of an active substance. Art. 4(1): at least one product
  expected to meet Art. 19(1)(b); initial approval not exceeding 10 years, five years for a
  substance falling under Art. 5. Art. 5(1): exclusion criteria (carcinogen, mutagen, toxic for
  reproduction 1A or 1B, endocrine disruptor, PBT or vPvB); Art. 5(2): derogation (negligible
  risk, essential, disproportionate negative impact). Art. 9(1)(b): no approval without the
  Art. 4(1) or 5(2) conditions or when data were not submitted in time. Art. 10(1): candidates
  for substitution; Art. 10(4): initial approval and each renewal not exceeding seven years.
* Arts. 7, 8, 13 and 14: time limits (fees 30 days, validation 30 days, additional
  information normally 90 days, evaluation 365 days with suspension up to 180 days, comments
  30 days, Agency opinion 270 days; renewal application 550 days before expiry, decision on
  full evaluation 90 days, recommendation 180 days, opinion 270 or 90 days). Art. 12(3):
  renewal for 15 years unless shorter.
* Arts. 17, 19(4), 19(5) and 23: authorisation of products. Art. 17(1): no making available
  or use without authorisation; Art. 17(4): 10 years at most; Art. 17(6): family members
  notified 30 days before placing on the market. Art. 19(4): products barred from the general
  public, Art. 19(5) derogation for PBT or vPvB. Art. 23: comparative assessment for products
  with a candidate for substitution (prohibition when both criteria of Art. 23(3) are met;
  four years without comparative assessment, Art. 23(4); authorisation and renewal five years at
  most, Art. 23(6); effect four years after the decision or at the earlier expiry of the
  approval, Art. 23(7)).
* Arts. 25 to 27: simplified authorisation (eligibility; 90 days; Union-wide making available
  with notification 30 days before placing on the market).
* Arts. 29 to 31: national authorisation (validation 30 days; evaluation 365 days; renewal
  application 550 days before expiry, 90 and 180 days).
* Arts. 33 to 38: mutual recognition in sequence (validation 30 days, agreement 90 days,
  authorisation 30 days) and in parallel (365 days for the reference Member State, then 90
  and 30 days); coordination group 60 days (Art. 35(3)); 30 days after a Commission decision
  (Art. 36(4)); derogations (Art. 37(1) grounds, 60, 30 and 90 days; Art. 37(4) refusal for
  product-types 15, 17 and 20 on grounds of animal welfare); Agency opinion 120 days (Art. 38).
* Arts. 41 to 46: Union authorisation. Art. 42(1) eligibility (similar conditions of use, no
  Art. 5 substance, not product-types 14, 15, 17, 20 and 21, phased from 1 September 2013,
  1 January 2017 and 1 January 2020); Arts. 43 and 44 time limits (30, 365, 180 and 30
  days); Arts. 45 and 46 renewal (550, 30, 180 and 180 days).
* Art. 53: parallel trade (identity conditions of Art. 53(3); permit within 60 days of the
  fees; 30 days for the Member State of origin; validity tied to the reference product).
* Art. 58: treated articles (only with active substances on the Union list for the relevant
  product-type or in Annex I; the fumigation exception of Art. 58(1); labelling of
  Art. 58(3); consumer information within 45 days free of charge, Art. 58(5)).
* Arts. 59 to 64: data protection (10 years for existing and 15 years for new active
  substances, five years for renewal or review data; products 10 or 15 years and five years
  for renewal or amendment data, each from the first day of the month following the decision;
  protection periods that have expired do not start again, Art. 60(1)); letter of access
  (Art. 61(1)); data sharing (Art. 62(2): mandatory request for vertebrate data; Art. 63(3):
  inform the Agency at the earliest one month after receiving the names, Agency permission
  within 60 days).
* Art. 95(5) as amended by Regulation (EU) 2026/1165: data protection for review-programme
  combinations ends on 31 December 2025, or on 31 December 2030 where no decision was adopted
  by 7 June 2018; compensation for 1 January to 15 June 2026.
* Art. 97: entry into force on 17 July 2012 and application from 1 September 2013.

Day periods use Regulation (EEC, Euratom) No 1182/71 (`EuLaw.Time.Reg1182_71.periodEnd`).

## Assumptions

* Art. 4(1) second sentence and Art. 10(4): both are ceilings, so a substance meeting an
  exclusion criterion approved under Art. 5(2) (which is also a candidate for substitution
  under Art. 10(1)(a)) is approved for five years at most, the stricter ceiling.
* Art. 10(1)(c) and (e) and the Art. 5(2) conditions are qualitative assessments taken as
  Boolean inputs. The interim endocrine-disruptor criteria of Art. 5(3) second and third
  subparagraphs no longer apply since Delegated Regulation (EU) 2017/2100; endocrine
  disruption is an input.
* Art. 8(2), 30(2) and 44(2): a suspension adds its length in days to the 365-day period.
* Arts. 13(1), 31(1) and 45(1): "at least 550 days before the expiry" is counted backwards in
  calendar days, without Reg. 1182/71 extensions.
* Art. 17(4): the 10-year maximum also applies to a renewal of an authorisation (Art. 31 fixes
  no period of its own).
* Art. 19(4)(a) refers to Directive 1999/45/EC, repealed by Regulation (EC) No 1272/2008 from
  1 June 2015; only the CLP criteria of Art. 19(4)(b) are modelled.
* Art. 60: a protection period "ends ... years from the first day of the month following" the
  decision; it is computed under Reg. 1182/71 Art. 3(2)(c) and 3(4), so the data may be used
  from the day after `protectionEnd`.
* Art. 95(5) second subparagraph: any decision under Art. 89(1) third subparagraph (approval
  or non-approval) counts, and a decision adopted on 7 June 2018 is adopted "by" that date.

* Art. 17(1) is modelled without the transitional derogation of Art. 89(2) (national systems
  for up to three years after the approval of the last active substance), and Art. 58(2)
  without the transitional derogation of Art. 94(1) for treated articles with active
  substances still in the review programme on 1 September 2016 (Art. 94(2) is spent since
  1 March 2017). The "conditions or restrictions" attached to an approval (Art. 58(2)) are
  not modelled.

Not modelled: the Art. 19(1) conditions as such (inputs), the summary of product
characteristics (Art. 22), Annex I amendments (Art. 28), unexpected effects, cancellation,
amendment and grace periods (Arts. 47 to 52), technical equivalence (Art. 54), derogations
from the requirements (Art. 55), research and development (Art. 56), exemption from REACH
registration (Art. 57), Art. 58(4) and (6) to (8), compliance, confidentiality, public
access, record-keeping, labelling, safety data sheets, the Register, advertising and poison
control (Arts. 65 to 73), the Agency, the Committee, appeals, fees and competent authorities
(Arts. 74 to 81), committee procedure, delegated acts and adaptation (Arts. 82 to 85),
Annex I to Directive 98/8/EC substances (Art. 86), penalties (Art. 87), the safeguard clause
(Art. 88), transitional measures (Arts. 89 to 94, Art. 95(1) to (4) and (6) to (7)), repeal
(Art. 96), and Annexes II to IV and VI.
-/

namespace EuLaw.Chemicals.Biocides

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Annex V: product-types -/

/-- Annex V: the four main groups of product-types. -/
inductive MainGroup where
  | disinfectants
  | preservatives
  | pestControl
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1) and Annex V: the 22 product-types. -/
inductive ProductType where
  | pt1 | pt2 | pt3 | pt4 | pt5 | pt6 | pt7 | pt8 | pt9 | pt10 | pt11
  | pt12 | pt13 | pt14 | pt15 | pt16 | pt17 | pt18 | pt19 | pt20 | pt21 | pt22
  deriving DecidableEq, Repr

/-- Annex V: the number of a product-type. -/
def ProductType.number : ProductType → Nat
  | .pt1 => 1 | .pt2 => 2 | .pt3 => 3 | .pt4 => 4 | .pt5 => 5 | .pt6 => 6
  | .pt7 => 7 | .pt8 => 8 | .pt9 => 9 | .pt10 => 10 | .pt11 => 11 | .pt12 => 12
  | .pt13 => 13 | .pt14 => 14 | .pt15 => 15 | .pt16 => 16 | .pt17 => 17 | .pt18 => 18
  | .pt19 => 19 | .pt20 => 20 | .pt21 => 21 | .pt22 => 22

/-- Annex V: the title of each product-type. -/
def ProductType.title : ProductType → String
  | .pt1 => "Human hygiene"
  | .pt2 => "Disinfectants and algaecides not intended for direct application to humans or animals"
  | .pt3 => "Veterinary hygiene"
  | .pt4 => "Food and feed area"
  | .pt5 => "Drinking water"
  | .pt6 => "Preservatives for products during storage"
  | .pt7 => "Film preservatives"
  | .pt8 => "Wood preservatives"
  | .pt9 => "Fibre, leather, rubber and polymerised materials preservatives"
  | .pt10 => "Construction material preservatives"
  | .pt11 => "Preservatives for liquid-cooling and processing systems"
  | .pt12 => "Slimicides"
  | .pt13 => "Working or cutting fluid preservatives"
  | .pt14 => "Rodenticides"
  | .pt15 => "Avicides"
  | .pt16 => "Molluscicides, vermicides and products to control other invertebrates"
  | .pt17 => "Piscicides"
  | .pt18 => "Insecticides, acaricides and products to control other arthropods"
  | .pt19 => "Repellents and attractants"
  | .pt20 => "Control of other vertebrates"
  | .pt21 => "Antifouling products"
  | .pt22 => "Embalming and taxidermist fluids"

/-- Annex V: all product-types in the order of the Annex. -/
def ProductType.all : List ProductType :=
  [.pt1, .pt2, .pt3, .pt4, .pt5, .pt6, .pt7, .pt8, .pt9, .pt10, .pt11,
   .pt12, .pt13, .pt14, .pt15, .pt16, .pt17, .pt18, .pt19, .pt20, .pt21, .pt22]

/-- Annex V: the product-type with a given number, if any. -/
def ProductType.ofNumber (n : Nat) : Option ProductType :=
  ProductType.all.find? (fun p => p.number == n)

/-- Annex V: main group 1 covers product-types 1 to 5, main group 2 product-types 6 to 13,
    main group 3 product-types 14 to 20 and main group 4 product-types 21 and 22. -/
def ProductType.mainGroup (p : ProductType) : MainGroup :=
  if p.number ≤ 5 then .disinfectants
  else if p.number ≤ 13 then .preservatives
  else if p.number ≤ 20 then .pestControl
  else .other

/-- Annex V: there are 22 product-types. -/
theorem ProductType.all_length : ProductType.all.length = 22 := rfl

/-- Annex V: every product-type is listed. -/
theorem ProductType.mem_all (p : ProductType) : p ∈ ProductType.all := by
  cases p <;> decide

/-- Annex V: product-types are numbered 1 to 22. -/
theorem ProductType.number_range (p : ProductType) : 1 ≤ p.number ∧ p.number ≤ 22 := by
  cases p <;> decide

/-- Annex V: the number identifies the product-type. -/
theorem ProductType.ofNumber_number (p : ProductType) : ProductType.ofNumber p.number = some p := by
  cases p <;> rfl

/-- Annex V: two product-types with the same number are the same. -/
theorem ProductType.number_injective {p q : ProductType} (h : p.number = q.number) : p = q := by
  have hp := ProductType.ofNumber_number p
  rw [h, ProductType.ofNumber_number q] at hp
  exact (Option.some.inj hp).symm

/-- Annex V: the four main groups have 5, 8, 7 and 2 product-types. -/
theorem ProductType.group_sizes :
    (ProductType.all.filter (fun p => p.mainGroup == .disinfectants)).length = 5 ∧
    (ProductType.all.filter (fun p => p.mainGroup == .preservatives)).length = 8 ∧
    (ProductType.all.filter (fun p => p.mainGroup == .pestControl)).length = 7 ∧
    (ProductType.all.filter (fun p => p.mainGroup == .other)).length = 2 := by
  decide

/-! ## Art. 2: scope -/

/-- Art. 2(2)(a) to (k): the instruments whose scope excludes this Regulation. -/
inductive OtherInstrument where
  /-- Art. 2(2)(a): medicated feedingstuffs, Directive 90/167/EEC. -/
  | medicatedFeed
  /-- Art. 2(2)(b): medical devices, Directives 90/385/EEC, 93/42/EEC and 98/79/EC. -/
  | medicalDevices
  /-- Art. 2(2)(c): medicinal products, Directives 2001/82/EC, 2001/83/EC, Reg. 726/2004. -/
  | medicinalProducts
  /-- Art. 2(2)(d): feed additives, Regulation (EC) No 1831/2003. -/
  | feedAdditives
  /-- Art. 2(2)(e): food hygiene, Regulations (EC) No 852/2004 and 853/2004. -/
  | foodHygiene
  /-- Art. 2(2)(f): food additives, Regulation (EC) No 1333/2008. -/
  | foodAdditives
  /-- Art. 2(2)(g): flavourings, Regulation (EC) No 1334/2008. -/
  | flavourings
  /-- Art. 2(2)(h): feed, Regulation (EC) No 767/2009. -/
  | feed
  /-- Art. 2(2)(i): plant protection products, Regulation (EC) No 1107/2009. -/
  | plantProtection
  /-- Art. 2(2)(j): cosmetics, Regulation (EC) No 1223/2009. -/
  | cosmetics
  /-- Art. 2(2)(k): toys, Directive 2009/48/EC. -/
  | toys
  deriving DecidableEq, Repr

/-- Art. 2: the facts deciding whether the Regulation applies to a product or treated
    article. -/
structure ScopeFacts where
  /-- Art. 2(1): a biocidal product or a treated article. -/
  biocidalOrTreated : Bool := true
  /-- Art. 2(2) first subparagraph: within the scope of another listed instrument. -/
  otherInstrument : Option OtherInstrument := none
  /-- Art. 2(2) second subparagraph: intended for purposes that instrument does not address. -/
  purposeNotAddressed : Bool := false
  /-- Art. 2(5)(a): food or feed used as repellents or attractants. -/
  foodOrFeedRepellent : Bool := false
  /-- Art. 2(5)(b): used as a processing aid (Regulations 1831/2003 and 1333/2008). -/
  processingAid : Bool := false
  /-- Art. 2(8): exempted by a Member State in the interests of defence. -/
  defenceExemption : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1), (2), (5) and (8): whether the Regulation applies. -/
def applies (s : ScopeFacts) : Bool :=
  s.biocidalOrTreated && !s.foodOrFeedRepellent && !s.processingAid && !s.defenceExemption &&
    (match s.otherInstrument with
     | none => true
     | some _ => s.purposeNotAddressed)

/-- Art. 2(2): a product within another listed instrument and used only for purposes that
    instrument addresses is outside the scope. -/
theorem applies_other_instrument (s : ScopeFacts) (i : OtherInstrument)
    (h1 : s.otherInstrument = some i) (h2 : s.purposeNotAddressed = false) :
    applies s = false := by
  simp [applies, h1, h2]

/-- Art. 2(8): a defence exemption takes the product outside the Regulation. -/
theorem applies_defence (s : ScopeFacts) (h : s.defenceExemption = true) :
    applies s = false := by
  simp [applies, h]

/-! ## Art. 3: existing and new active substances, and Art. 97 -/

/-- Art. 3(1)(d) and (e): the reference date for existing active substances. -/
def existingSubstanceDate : Date := ⟨2000, 5, 14⟩

/-- Art. 3(1)(d) and (e): a substance is existing if it was on the market on 14 May 2000 as an
    active substance of a biocidal product (other than for research and development), and new
    otherwise. -/
def isExisting (onMarketOn14May2000 : Bool) : Bool := onMarketOn14May2000

/-- Art. 97 first paragraph: entry into force on the twentieth day following publication in
    OJ L 167 of 27 June 2012, that is on 17 July 2012. -/
def entryIntoForce : Date := ⟨2012, 7, 17⟩

/-- Art. 97 second paragraph: application from 1 September 2013. -/
def applicationDate : Date := ⟨2013, 9, 1⟩

/-! ## Arts. 4, 5, 9 and 10: approval of active substances -/

/-- Art. 5(1) and Art. 10(1)(b) to (f): hazard properties of an active substance. -/
structure Hazards where
  /-- Art. 5(1)(a): carcinogen category 1A or 1B under Regulation (EC) No 1272/2008. -/
  carcinogen1AB : Bool := false
  /-- Art. 5(1)(b): mutagen category 1A or 1B. -/
  mutagen1AB : Bool := false
  /-- Art. 5(1)(c): toxic for reproduction category 1A or 1B. -/
  reprotoxic1AB : Bool := false
  /-- Art. 5(1)(d): endocrine-disrupting properties that may cause adverse effects in humans. -/
  endocrineDisruptor : Bool := false
  /-- Art. 5(1)(e): PBT or vPvB under Annex XIII to Regulation (EC) No 1907/2006. -/
  pbtOrVpvb : Bool := false
  /-- Art. 10(1)(b): respiratory sensitiser. -/
  respiratorySensitiser : Bool := false
  /-- Art. 10(1)(c): ADI, ARfD or AOEL significantly lower than most approved substances. -/
  lowReferenceValues : Bool := false
  /-- Art. 10(1)(d): meets two of the three PBT criteria. -/
  twoPbtCriteria : Bool := false
  /-- Art. 10(1)(e): concern from critical effects and use patterns. -/
  criticalEffectsConcern : Bool := false
  /-- Art. 10(1)(f): significant proportion of non-active isomers or impurities. -/
  isomersOrImpurities : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(1): the substance meets at least one exclusion criterion. -/
def Hazards.meetsExclusion (h : Hazards) : Bool :=
  h.carcinogen1AB || h.mutagen1AB || h.reprotoxic1AB || h.endocrineDisruptor || h.pbtOrVpvb

/-- Art. 5(2) first subparagraph: the conditions for approving a substance despite an exclusion
    criterion. -/
structure Derogation where
  /-- Art. 5(2)(a): negligible risk under realistic worst case conditions. -/
  negligibleRisk : Bool := false
  /-- Art. 5(2)(b): essential to prevent or control a serious danger. -/
  essential : Bool := false
  /-- Art. 5(2)(c): non-approval would have a disproportionate negative impact on society. -/
  disproportionateImpact : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2): at least one of the conditions is met. -/
def Derogation.met (d : Derogation) : Bool :=
  d.negligibleRisk || d.essential || d.disproportionateImpact

/-- Arts. 4, 5 and 9: an active substance proposed for approval. -/
structure Substance where
  name : String
  /-- Art. 3(1)(d) and (e): `true` for a new active substance. -/
  isNew : Bool := false
  hazards : Hazards := {}
  derogation : Derogation := {}
  /-- Art. 4(1): at least one product with it may be expected to meet Art. 19(1)(b). -/
  productMeetsArt19 : Bool := true
  /-- Art. 9(1)(b): the requisite information was submitted within the prescribed period. -/
  dataInTime : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 4(1), 5 and 9(1): the substance may be approved. -/
def approvable (s : Substance) : Bool :=
  s.productMeetsArt19 && s.dataInTime && (!s.hazards.meetsExclusion || s.derogation.met)

/-- Art. 10(1): the substance is a candidate for substitution. Point (a): it meets an exclusion
    criterion but may be approved under Art. 5(2). -/
def candidateForSubstitution (s : Substance) : Bool :=
  (s.hazards.meetsExclusion && s.derogation.met) || s.hazards.respiratorySensitiser ||
    s.hazards.lowReferenceValues || s.hazards.twoPbtCriteria ||
    s.hazards.criticalEffectsConcern || s.hazards.isomersOrImpurities

/-- Art. 4(1) and Art. 10(4): maximum initial approval period in years: 10, five for a
    substance falling under Art. 5, seven for a candidate for substitution. -/
def maxInitialYears (s : Substance) : Nat :=
  if s.hazards.meetsExclusion then 5
  else if candidateForSubstitution s then 7
  else 10

/-- Art. 12(3) and Art. 10(4): maximum renewal period in years: 15, seven for a candidate for
    substitution. -/
def maxRenewalYears (s : Substance) : Nat :=
  if candidateForSubstitution s then 7 else 15

/-- Art. 4(1), 9(1)(a) and 10(4): an approval for `years` years is lawful. -/
def approvalLawful (s : Substance) (years : Nat) : Bool :=
  approvable s && 0 < years && years ≤ maxInitialYears s

/-- Art. 12(1), 12(3) and 10(4): a renewal for `years` years is lawful. -/
def renewalLawful (s : Substance) (years : Nat) : Bool :=
  approvable s && 0 < years && years ≤ maxRenewalYears s

/-- Art. 9(1)(a) and Art. 4(3)(h): the expiry date of an approval of `years` years. -/
def approvalExpiry (approval : Date) (years : Nat) : Date :=
  approval.addMonths (12 * years)

/-- Art. 4(1): the initial approval never exceeds 10 years. -/
theorem maxInitialYears_le_ten (s : Substance) : maxInitialYears s ≤ 10 := by
  unfold maxInitialYears
  split
  · omega
  · split <;> omega

/-- Art. 4(1) second sentence: a substance meeting an exclusion criterion is approved for five
    years at most. -/
theorem maxInitialYears_exclusion (s : Substance) (h : s.hazards.meetsExclusion = true) :
    maxInitialYears s = 5 := by
  simp [maxInitialYears, h]

/-- Art. 10(4): a candidate for substitution is approved for seven years at most. -/
theorem maxInitialYears_candidate (s : Substance) (h : candidateForSubstitution s = true) :
    maxInitialYears s ≤ 7 := by
  unfold maxInitialYears
  simp only [h, ↓reduceIte]
  split <;> omega

/-- Art. 12(3): a renewal never exceeds 15 years. -/
theorem maxRenewalYears_le (s : Substance) : maxRenewalYears s ≤ 15 := by
  unfold maxRenewalYears
  split <;> omega

/-- Art. 10(4): each renewal of a candidate for substitution is for seven years at most. -/
theorem maxRenewalYears_candidate (s : Substance) (h : candidateForSubstitution s = true) :
    maxRenewalYears s = 7 := by
  simp [maxRenewalYears, h]

/-- Arts. 4(1), 10(4) and 12(3): the initial ceiling never exceeds the renewal ceiling. -/
theorem maxInitial_le_maxRenewal (s : Substance) : maxInitialYears s ≤ maxRenewalYears s := by
  unfold maxInitialYears maxRenewalYears
  by_cases he : s.hazards.meetsExclusion = true
  · simp only [he, ite_true]
    split <;> omega
  · simp only [he]
    by_cases hc : candidateForSubstitution s = true
    · simp [hc]
    · simp [hc]

/-- Art. 5(1) and 9(1)(b): a substance meeting an exclusion criterion is not approved absent a
    derogation under Art. 5(2). -/
theorem not_approvable_of_exclusion (s : Substance) (he : s.hazards.meetsExclusion = true)
    (hd : s.derogation.met = false) : approvable s = false := by
  simp [approvable, he, hd]

/-- Art. 10(1)(a): an approved substance meeting an exclusion criterion is a candidate for
    substitution. -/
theorem candidate_of_exclusion (s : Substance) (ha : approvable s = true)
    (he : s.hazards.meetsExclusion = true) : candidateForSubstitution s = true := by
  have hd : s.derogation.met = true := by
    simp only [approvable, he, Bool.not_true, Bool.false_or, Bool.and_eq_true] at ha
    exact ha.2
  simp [candidateForSubstitution, he, hd]

/-- Arts. 4(1) and 10(4): a lawful approval never exceeds 10 years. -/
theorem approvalLawful_le_ten (s : Substance) (y : Nat) (h : approvalLawful s y = true) :
    y ≤ 10 := by
  simp only [approvalLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact Nat.le_trans h.2 (maxInitialYears_le_ten s)

/-- Art. 4(1) second sentence: a lawful approval of a substance meeting an exclusion criterion
    never exceeds five years. -/
theorem approvalLawful_exclusion (s : Substance) (y : Nat) (h : approvalLawful s y = true)
    (he : s.hazards.meetsExclusion = true) : y ≤ 5 := by
  simp only [approvalLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  have := maxInitialYears_exclusion s he
  omega

/-- Arts. 5(1) and 9(1)(b): no approval of any length is lawful for an excluded substance
    without a derogation. -/
theorem approvalLawful_exclusion_no_derogation (s : Substance) (y : Nat)
    (he : s.hazards.meetsExclusion = true) (hd : s.derogation.met = false) :
    approvalLawful s y = false := by
  simp [approvalLawful, not_approvable_of_exclusion s he hd]

/-! ## Time limits (days) -/

/-- Arts. 7(2), 13(3), 26(2), 29(1), 31(4), 43(2), 45(3): fees are paid within 30 days. -/
def feeDays : Nat := 30

/-- Arts. 7(3), 29(2), 33(2) and 43(3): validation within 30 days of acceptance (also within
    30 days of receiving additional information, Arts. 7(4), 29(3), 43(4)). -/
def validationDays : Nat := 30

/-- Arts. 7(4), 26(4), 29(3) and 43(4): the time limit for additional information "shall not
    normally exceed 90 days". -/
def additionalInfoDays : Nat := 90

/-- Art. 8(1): the evaluating competent authority evaluates within 365 days of validation;
    also Arts. 30(1), 34(4) and 44(1). -/
def evaluationDays : Nat := 365

/-- Arts. 8(2), 30(2) and 44(2): the suspension for additional information does not exceed
    180 days in total, unless justified. -/
def maxSuspensionDays : Nat := 180

/-- Arts. 8(1), 30(3)(b) and 44(1): the applicant comments within 30 days. -/
def commentDays : Nat := 30

/-- Art. 8(4): the Agency opinion within 270 days of the conclusions. -/
def agencyOpinionDays : Nat := 270

/-- Art. 10(3): public information on potential candidates for substitution for no more than
    60 days. -/
def candidateConsultationDays : Nat := 60

/-- Arts. 13(1), 31(1) and 45(1): renewal applications at least 550 days before expiry. -/
def renewalLeadDays : Nat := 550

/-- Art. 14(1): decision on whether a full evaluation is needed within 90 days (Art. 31(5)
    for national authorisations). -/
def fullEvaluationDecisionDays : Nat := 90

/-- Art. 14(2) second subparagraph: recommendation within 180 days when no full evaluation
    is needed (Arts. 31(6) and 46(2) likewise). -/
def renewalRecommendationDays : Nat := 180

/-- Art. 14(3): the Agency opinion on renewal within 270 days after a full evaluation, 90 days
    otherwise. -/
def renewalOpinionDays (fullEvaluation : Bool) : Nat :=
  if fullEvaluation then 270 else 90

/-- Art. 26(3): simplified authorisation within 90 days of acceptance. -/
def simplifiedDays : Nat := 90

/-- Arts. 17(6) and 27(1): notification at least 30 days before placing on the market. -/
def notificationLeadDays : Nat := 30

/-- Arts. 33(2) and 34(5): the Member States concerned agree within 90 days. -/
def mrAgreementDays : Nat := 90

/-- Arts. 33(3) and 34(6): authorisation within 30 days of the agreement. -/
def mrAuthorisationDays : Nat := 30

/-- Art. 35(3): the coordination group seeks agreement within 60 days of the referral. -/
def coordinationGroupDays : Nat := 60

/-- Arts. 36(4) and 37(2): compliance with a Commission decision within 30 days. -/
def complianceDays : Nat := 30

/-- Art. 37(2): no agreement or no reply within 60 days of the communication. -/
def derogationAgreementDays : Nat := 60

/-- Art. 37(3): absent a Commission decision within 90 days, the Member State may apply its
    derogation. -/
def derogationCommissionDays : Nat := 90

/-- Art. 38(1): the Agency opinion within 120 days of the referral. -/
def referralOpinionDays : Nat := 120

/-- Art. 44(3): the Agency opinion on a Union authorisation within 180 days. -/
def unionOpinionDays : Nat := 180

/-- Art. 46(1): decision on a full evaluation for the renewal of a Union authorisation within
    30 days. -/
def unionRenewalDecisionDays : Nat := 30

/-- Art. 53(2): parallel trade permit within 60 days of the fees. -/
def parallelTradeDays : Nat := 60

/-- Art. 53(2): the Member State of origin answers within 30 days. -/
def originInfoDays : Nat := 30

/-- Art. 58(5): consumer information within 45 days. -/
def consumerInfoDays : Nat := 45

/-- Art. 63(3): the Agency permission within 60 days of being informed. -/
def dataSharingPermissionDays : Nat := 60

/-- Reg. 1182/71 Art. 3, applied to the day periods of Arts. 7 to 63: the day number at whose
    end a period of `days` days from `event` expires. -/
def deadline (hol : List Date) (event : Date) (days : Nat) : Nat :=
  periodEnd hol event (.days days)

/-- The same as a date (helper for Arts. 7 to 63). -/
def deadlineDate (hol : List Date) (event : Date) (days : Nat) : Date :=
  Date.ofDays (deadline hol event days)

/-- Art. 8(2): a suspension within the 180-day cap, or justified by the nature of the data or
    exceptional circumstances. -/
def suspensionAllowed (days : Nat) (justified : Bool) : Bool :=
  justified || days ≤ maxSuspensionDays

/-- Art. 8(1) and (2): the evaluation deadline, the 365 days extended by the suspension. -/
def evaluationDeadline (hol : List Date) (validation : Date) (suspension : Nat) : Nat :=
  deadline hol validation (evaluationDays + suspension)

/-- Art. 8(4): the Agency opinion deadline. -/
def agencyOpinionDeadline (hol : List Date) (conclusions : Date) : Nat :=
  deadline hol conclusions agencyOpinionDays

/-- Arts. 13(1), 31(1) and 45(1): the latest day for a renewal application, 550 days before
    the earliest expiry date. -/
def renewalApplicationLatest (expiries : List Date) : Option Date :=
  match expiries with
  | [] => none
  | e :: es =>
    let m := es.foldl (fun acc d => min acc d.toDays) e.toDays
    some (Date.ofDays (m - renewalLeadDays))

/-- Arts. 7(3), 8(1) and 8(4): nominal days from acceptance to the Agency opinion on approval,
    without suspension or additional information. -/
def approvalNominalDays : Nat := validationDays + evaluationDays + agencyOpinionDays

/-- Art. 14(2) and (3): nominal days from acceptance to the Agency opinion on a renewal
    without full evaluation. -/
def renewalNominalDays : Nat := renewalRecommendationDays + renewalOpinionDays false

/-- Helper for Arts. 8, 30 and 44 (Reg. 1182/71 Arts. 3(4) and 3(5) included): a longer
    period in days never ends earlier. -/
theorem deadline_mono (hol : List Date) (e : Date) {a b : Nat} (h : a ≤ b) :
    deadline hol e a ≤ deadline hol e b := by
  have h1 := nextWorkingDay_mono hol (show e.toDays + a ≤ e.toDays + b by omega)
  unfold deadline periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay]
  by_cases ha : 2 ≤ a
  · have hb : 2 ≤ b := by omega
    simp only [ha, hb, decide_true, ite_true]
    omega
  · by_cases hb : 2 ≤ b
    · simp only [hb, decide_true, ite_true, show decide (a ≥ 2) = false by simp; omega]
      simp only [Bool.false_eq_true, ite_false]
      omega
    · simp only [show decide (a ≥ 2) = false by simp; omega,
        show decide (b ≥ 2) = false by simp; omega, Bool.false_eq_true, ite_false]
      exact h1

/-- Art. 8(2): a suspension never shortens the evaluation period. -/
theorem evaluationDeadline_mono (hol : List Date) (v : Date) {s t : Nat} (h : s ≤ t) :
    evaluationDeadline hol v s ≤ evaluationDeadline hol v t :=
  deadline_mono hol v (by unfold evaluationDays; omega)

/-- Art. 8(1): the evaluation deadline is at least 365 days after validation and is a working
    day (Reg. 1182/71 Art. 3(4)). -/
theorem evaluationDeadline_spec (hol : List Date) (v : Date) (s : Nat) :
    v.toDays + 365 ≤ evaluationDeadline hol v s ∧
      isWorkingDay hol (evaluationDeadline hol v s) = true := by
  refine ⟨?_, periodEnd_isWorking hol v _⟩
  have := days_le_periodEnd hol v (evaluationDays + s)
  unfold evaluationDeadline deadline evaluationDays at *
  omega

/-- Arts. 7(3), 8(1) and 8(4): 665 nominal days from acceptance to the Agency opinion. -/
theorem approvalNominalDays_eq : approvalNominalDays = 665 := rfl

/-- Art. 14(3): the Agency has less time on a renewal without full evaluation. -/
theorem renewalOpinion_shorter : renewalOpinionDays false < renewalOpinionDays true := by decide

/-! ## Arts. 17, 19 and 23: authorisation of biocidal products -/

/-- Art. 17(1): a biocidal product is made available on the market or used only if
    authorised (or, Art. 53, under a parallel trade permit). The transitional derogation of
    Art. 89(2) is not modelled. -/
def mayMakeAvailable (authorised parallelTradePermit : Bool) : Bool :=
  authorised || parallelTradePermit

/-- Art. 17(4) and Art. 23(6): the maximum authorisation period in years: 10, five for a
    product containing a candidate for substitution. -/
def maxAuthorisationYears (containsCandidate : Bool) : Nat :=
  if containsCandidate then 5 else 10

/-- Art. 23(4): a product with a candidate for substitution may be authorised without
    comparative assessment for up to four years in exceptional cases. -/
def noComparisonMaxYears : Nat := 4

/-- Art. 19(4)(b) to (e): classification facts on a biocidal product. -/
structure ProductHazards where
  /-- Art. 19(4)(b): acute toxicity category 1, 2 or 3 (oral, dermal, inhalation of gases or
      dust and mist), or category 1 or 2 (inhalation of vapours). -/
  acuteToxic : Bool := false
  /-- Art. 19(4)(b): specific target organ toxicity category 1. -/
  stot1 : Bool := false
  /-- Art. 19(4)(b): carcinogen, mutagen or toxic for reproduction category 1A or 1B. -/
  cmr1AB : Bool := false
  /-- Art. 19(4)(c): consists of, contains or generates a PBT or vPvB substance. -/
  pbtOrVpvb : Bool := false
  /-- Art. 19(4)(d): endocrine-disrupting properties. -/
  endocrineDisrupting : Bool := false
  /-- Art. 19(4)(e): developmental neurotoxic or immunotoxic effects. -/
  neuroOrImmunotoxic : Bool := false
  deriving DecidableEq, Repr

/-- Art. 19(4) and (5): the product may be authorised for the general public. Only the
    ground of Art. 19(4)(c) can be overcome under Art. 19(5), where non-authorisation would
    have disproportionate negative impacts for society. -/
def generalPublicAllowed (h : ProductHazards) (disproportionate : Bool) : Bool :=
  !(h.acuteToxic || h.stot1 || h.cmr1AB || h.endocrineDisrupting || h.neuroOrImmunotoxic) &&
    (!h.pbtOrVpvb || disproportionate)

/-- Art. 23(3): the facts of a comparative assessment. -/
structure Comparison where
  /-- Art. 23(3)(a): a significantly safer, sufficiently effective alternative exists without
      significant economic or practical disadvantages. -/
  saferAlternative : Bool
  /-- Art. 23(3)(b): chemical diversity is adequate to minimise resistance. -/
  diversityAdequate : Bool
  deriving DecidableEq, Repr

/-- Art. 23(3): the product is prohibited or restricted when both criteria are met. -/
def mustProhibitOrRestrict (c : Comparison) : Bool :=
  c.saferAlternative && c.diversityAdequate

/-- Art. 23(7): a prohibition or restriction takes effect four years after the decision, or
    on the earlier expiry of the approval of the candidate for substitution. -/
def substitutionEffect (decision approvalExpiry : Date) : Date :=
  let d := decision.addMonths 48
  if approvalExpiry.toDays < d.toDays then approvalExpiry else d

/-- Arts. 17(4) and 23(6): an authorisation never exceeds 10 years. -/
theorem maxAuthorisationYears_le (c : Bool) : maxAuthorisationYears c ≤ 10 := by
  cases c <;> decide

/-- Art. 23(6): a product with a candidate for substitution is authorised for five years at
    most, half the general maximum. -/
theorem maxAuthorisationYears_candidate :
    maxAuthorisationYears true = 5 ∧ 2 * maxAuthorisationYears true = maxAuthorisationYears false :=
  by decide

/-- Art. 19(4)(b): a product classified as CMR 1A or 1B never goes to the general public. -/
theorem generalPublic_cmr (h : ProductHazards) (d : Bool) (hc : h.cmr1AB = true) :
    generalPublicAllowed h d = false := by
  simp [generalPublicAllowed, hc]

/-- Art. 19(5): the derogation lifts the PBT or vPvB bar when no other ground applies. -/
theorem generalPublic_pbt_derogation :
    generalPublicAllowed { pbtOrVpvb := true } true = true ∧
      generalPublicAllowed { pbtOrVpvb := true } false = false := by decide

/-- Art. 23(3): either criterion alone is not enough. -/
theorem mustProhibit_needs_both :
    mustProhibitOrRestrict ⟨true, false⟩ = false ∧ mustProhibitOrRestrict ⟨false, true⟩ = false ∧
      mustProhibitOrRestrict ⟨true, true⟩ = true := by decide

/-- Art. 23(7): the effect is never later than the expiry of the approval. -/
theorem substitutionEffect_le_expiry (d e : Date) :
    (substitutionEffect d e).toDays ≤ e.toDays := by
  unfold substitutionEffect
  simp only
  split <;> omega

/-! ## Arts. 25 to 27: simplified authorisation -/

/-- Art. 25: the facts deciding eligibility for the simplified procedure. -/
structure SimplifiedFacts where
  /-- Art. 25(a): all active substances in Annex I, respecting its restrictions. -/
  allActivesInAnnexI : Bool
  /-- Art. 25(b): contains a substance of concern (Art. 3(1)(f)). -/
  substanceOfConcern : Bool := false
  /-- Art. 25(c): contains nanomaterials. -/
  nanomaterial : Bool := false
  /-- Art. 25(d): sufficiently effective. -/
  sufficientlyEffective : Bool := true
  /-- Art. 25(e): handling and intended use require personal protective equipment. -/
  needsPPE : Bool := false
  deriving DecidableEq, Repr

/-- Art. 25: eligibility for the simplified authorisation procedure. -/
def simplifiedEligible (f : SimplifiedFacts) : Bool :=
  f.allActivesInAnnexI && !f.substanceOfConcern && !f.nanomaterial &&
    f.sufficientlyEffective && !f.needsPPE

/-- Art. 26(3): the deadline for a simplified authorisation. -/
def simplifiedDeadline (hol : List Date) (acceptance : Date) : Nat :=
  deadline hol acceptance simplifiedDays

/-- Arts. 17(6) and 27(1): the latest notification day before placing on the market. -/
def latestNotification (placing : Date) : Date :=
  Date.ofDays (placing.toDays - notificationLeadDays)

/-- Art. 25(c): a product with nanomaterials is never eligible. -/
theorem simplified_nano (f : SimplifiedFacts) (h : f.nanomaterial = true) :
    simplifiedEligible f = false := by
  simp [simplifiedEligible, h]

/-! ## Arts. 29 to 46: authorisation routes -/

/-- Arts. 26, 29 to 31, 33, 34 and 41 to 44: the routes to an authorisation. -/
inductive Route where
  /-- Arts. 25 to 27. -/
  | simplified
  /-- Arts. 29 and 30. -/
  | national
  /-- Art. 33. -/
  | mutualSequence
  /-- Art. 34. -/
  | mutualParallel
  /-- Arts. 43 and 44 (the Commission then adopts its act under Art. 44(5)). -/
  | union
  deriving DecidableEq, Repr

/-- Arts. 26(3), 29(2), 30(1), 33(2) and (3), 34(4) to (6), 43(3) and 44: nominal days from
    acceptance of the application to the authorisation (to the Agency opinion for the Union
    route), without suspensions or additional information. -/
def Route.nominalDays : Route → Nat
  | .simplified => simplifiedDays
  | .national => validationDays + evaluationDays
  | .mutualSequence => validationDays + mrAgreementDays + mrAuthorisationDays
  | .mutualParallel => validationDays + evaluationDays + mrAgreementDays + mrAuthorisationDays
  | .union => validationDays + evaluationDays + unionOpinionDays

/-- Arts. 26(3), 30(1), 33, 34 and 44: nominal lengths 90, 395, 150, 515 and 575 days. -/
theorem Route.nominalDays_values :
    Route.simplified.nominalDays = 90 ∧ Route.national.nominalDays = 395 ∧
    Route.mutualSequence.nominalDays = 150 ∧ Route.mutualParallel.nominalDays = 515 ∧
    Route.union.nominalDays = 575 := by decide

/-- Art. 26(3): the simplified procedure is the shortest route. -/
theorem Route.simplified_fastest (r : Route) :
    Route.simplified.nominalDays ≤ r.nominalDays := by
  cases r <;> decide

/-- Art. 33(2) and (3): the latest day of a mutual recognition in sequence: validation within
    30 days of acceptance, agreement within 90 days of validation, authorisation within 30
    days of agreement. -/
def mrSequenceLatest (hol : List Date) (acceptance : Date) : Nat :=
  let v := deadlineDate hol acceptance validationDays
  let a := deadlineDate hol v mrAgreementDays
  deadline hol a mrAuthorisationDays

/-- Art. 37(1): grounds on which a Member State concerned may propose to refuse or adjust a
    mutual recognition. -/
inductive DerogationGround where
  /-- Art. 37(1)(a). -/
  | environment
  /-- Art. 37(1)(b). -/
  | publicPolicy
  /-- Art. 37(1)(c). -/
  | healthAndLife
  /-- Art. 37(1)(d). -/
  | nationalTreasures
  /-- Art. 37(1)(e). -/
  | targetNotHarmful
  deriving DecidableEq, Repr

/-- Art. 37(4): refusal on grounds of animal welfare is possible for product-types 15, 17
    and 20. -/
def animalWelfareRefusal (p : ProductType) : Bool :=
  p == .pt15 || p == .pt17 || p == .pt20

/-- Art. 37(4): the animal welfare refusal concerns only pest control product-types. -/
theorem animalWelfare_pestControl (p : ProductType) (h : animalWelfareRefusal p = true) :
    p.mainGroup = .pestControl := by
  cases p <;> simp_all [animalWelfareRefusal] <;> decide

/-- Art. 42(1): product-types excluded from Union authorisation (14, 15, 17, 20 and 21). -/
def unionExcludedType (p : ProductType) : Bool :=
  p == .pt14 || p == .pt15 || p == .pt17 || p == .pt20 || p == .pt21

/-- Art. 42(1): the facts deciding eligibility for Union authorisation. -/
structure UnionFacts where
  productType : ProductType
  /-- Art. 42(1) first subparagraph: similar conditions of use across the Union. -/
  similarConditions : Bool := true
  /-- Art. 42(1): contains an active substance falling under Art. 5. -/
  containsArt5Substance : Bool := false
  /-- Art. 42(1)(a): contains one or more new active substances. -/
  containsNewActive : Bool := false
  deriving DecidableEq, Repr

/-- Art. 42(1)(a) to (c): the date from which Union authorisation may be granted. -/
def unionFrom (f : UnionFacts) : Date :=
  let n := f.productType.number
  if f.containsNewActive || n == 1 || n == 3 || n == 4 || n == 5 || n == 18 || n == 19 then
    ⟨2013, 9, 1⟩
  else if n == 2 || n == 6 || n == 13 then ⟨2017, 1, 1⟩
  else ⟨2020, 1, 1⟩

/-- Art. 42(1): the product may obtain a Union authorisation on date `d`. -/
def unionEligible (f : UnionFacts) (d : Date) : Bool :=
  f.similarConditions && !f.containsArt5Substance && !unionExcludedType f.productType &&
    decide (unionFrom f ≤ d)

/-- Art. 42(1): products of product-types 14, 15, 17, 20 and 21 never obtain Union
    authorisation. -/
theorem unionEligible_excluded (f : UnionFacts) (d : Date)
    (h : unionExcludedType f.productType = true) : unionEligible f d = false := by
  simp [unionEligible, h]

/-- Art. 42(1): products with an Art. 5 substance never obtain Union authorisation. -/
theorem unionEligible_art5 (f : UnionFacts) (d : Date) (h : f.containsArt5Substance = true) :
    unionEligible f d = false := by
  simp [unionEligible, h]

/-- Art. 42(1): from 1 January 2020 eligibility no longer depends on the phasing date. -/
theorem unionFrom_le_2020 (f : UnionFacts) : (unionFrom f).toDays ≤ (⟨2020, 1, 1⟩ : Date).toDays := by
  unfold unionFrom
  simp only
  split
  · decide
  · split <;> decide

/-- Art. 42(1): the excluded product-types are four of the seven pest control types and the
    antifouling type 21. -/
theorem unionExcluded_groups :
    (ProductType.all.filter unionExcludedType).map ProductType.number = [14, 15, 17, 20, 21] := by
  decide

/-! ## Art. 53: parallel trade -/

/-- Art. 53(3): the facts deciding whether a product is identical to the reference product. -/
structure IdentityFacts where
  /-- Art. 53(3)(a): same company, associated undertaking or licence, same process. -/
  sameManufacture : Bool
  /-- Art. 53(3)(b): identical active substances and type of formulation. -/
  sameActives : Bool
  /-- Art. 53(3)(c): same non-active substances. -/
  sameNonActives : Bool
  /-- Art. 53(3)(d): same or equivalent packaging. -/
  equivalentPackaging : Bool
  deriving DecidableEq, Repr

/-- Art. 53(3): identity requires all four conditions. -/
def identical (f : IdentityFacts) : Bool :=
  f.sameManufacture && f.sameActives && f.sameNonActives && f.equivalentPackaging

/-- Art. 53(2): the deadline for granting a parallel trade permit. -/
def parallelTradeDeadline (hol : List Date) (feesReceived : Date) : Nat :=
  deadline hol feesReceived parallelTradeDays

/-- Art. 53(6): the permit is valid while the reference product's authorisation in the
    Member State of introduction is. -/
def permitValid (referenceExpiry d : Date) : Bool :=
  decide (d ≤ referenceExpiry)

/-- Art. 53(1) and (3): a product differing in its non-active substances gets no permit. -/
theorem not_identical_nonActives (f : IdentityFacts) (h : f.sameNonActives = false) :
    identical f = false := by
  simp [identical, h]

/-! ## Art. 58: treated articles -/

/-- Art. 9(2): an entry of the Union list of approved active substances. -/
structure ListEntry where
  substance : String
  productType : ProductType
  deriving DecidableEq, Repr

/-- Art. 58(1) to (3): a treated article that is not a biocidal product. -/
structure TreatedArticle where
  /-- Art. 58(2): the active substances in the biocidal products it was treated with or
      incorporates, with the product-type of each use. -/
  actives : List (String × ProductType)
  /-- Art. 58(1) second sentence: the sole treatment was fumigation or disinfection of
      premises or containers, with no residues expected. -/
  onlyPremisesTreatment : Bool := false
  /-- Art. 58(3) first indent: a claim on biocidal properties is made. -/
  biocidalClaim : Bool := false
  /-- Art. 58(3) second indent: the conditions of approval require labelling. -/
  conditionsRequireLabel : Bool := false
  /-- Art. 58(3) third subparagraph: equivalent sector-specific labelling exists. -/
  sectorLabelling : Bool := false
  /-- Art. 58(3)(d): contains nanomaterials. -/
  containsNano : Bool := false
  deriving DecidableEq, Repr

/-- Art. 58(2): the substance is on the Union list for the product-type, or in Annex I. -/
def approvedFor (unionList : List ListEntry) (annexI : List String) (s : String)
    (p : ProductType) : Bool :=
  unionList.any (fun e => e.substance == s && e.productType == p) || annexI.contains s

/-- Art. 58(1) and (2): the treated article may be placed on the market. The transitional
    derogation of Art. 94(1) for substances still in the review programme is not modelled. -/
def treatedArticleAllowed (unionList : List ListEntry) (annexI : List String)
    (a : TreatedArticle) : Bool :=
  a.onlyPremisesTreatment || a.actives.all (fun x => approvedFor unionList annexI x.1 x.2)

/-- Art. 58(3) second subparagraph: the items of the label. -/
inductive LabelItem where
  /-- Art. 58(3)(a). -/
  | incorporatesBiocides
  /-- Art. 58(3)(b). -/
  | biocidalProperty
  /-- Art. 58(3)(c). -/
  | activeSubstanceNames
  /-- Art. 58(3)(d). -/
  | nanomaterialNames
  /-- Art. 58(3)(e). -/
  | instructionsForUse
  deriving DecidableEq, Repr

/-- Art. 58(3) first and third subparagraphs: the label is required. -/
def labelRequired (a : TreatedArticle) : Bool :=
  !a.onlyPremisesTreatment && (a.biocidalClaim || a.conditionsRequireLabel) && !a.sectorLabelling

/-- Art. 58(3) second subparagraph: the label items; (b) only where a property is
    substantiated, (d) only where there are nanomaterials. -/
def labelItems (a : TreatedArticle) (substantiated : Bool) : List LabelItem :=
  if labelRequired a then
    [.incorporatesBiocides] ++ (if substantiated then [.biocidalProperty] else []) ++
      [.activeSubstanceNames] ++ (if a.containsNano then [.nanomaterialNames] else []) ++
      [.instructionsForUse]
  else []

/-- Art. 58(5): the deadline for answering a consumer's request, free of charge. -/
def consumerInfoDeadline (hol : List Date) (request : Date) : Nat :=
  deadline hol request consumerInfoDays

/-- Art. 58(2): a treated article placed on the market contains only approved active
    substances. -/
theorem treatedArticle_only_approved (l : List ListEntry) (ax : List String)
    (a : TreatedArticle) (h : treatedArticleAllowed l ax a = true)
    (hp : a.onlyPremisesTreatment = false) (s : String) (p : ProductType)
    (hm : (s, p) ∈ a.actives) : approvedFor l ax s p = true := by
  simp only [treatedArticleAllowed, hp, Bool.false_or, List.all_eq_true] at h
  exact h (s, p) hm

/-- Art. 58(2): a single unapproved active substance bars the treated article. -/
theorem treatedArticle_unapproved (l : List ListEntry) (ax : List String)
    (a : TreatedArticle) (hp : a.onlyPremisesTreatment = false) (s : String) (p : ProductType)
    (hm : (s, p) ∈ a.actives) (hn : approvedFor l ax s p = false) :
    treatedArticleAllowed l ax a = false := by
  cases h : treatedArticleAllowed l ax a
  · rfl
  · have := treatedArticle_only_approved l ax a h hp s p hm
    rw [hn] at this
    exact absurd this (by decide)

/-- Art. 58(3)(a), (c) and (e): a required label always has at least three items. -/
theorem labelItems_length (a : TreatedArticle) (b : Bool) (h : labelRequired a = true) :
    3 ≤ (labelItems a b).length := by
  unfold labelItems
  simp only [h, ↓reduceIte]
  cases b <;> cases a.containsNano <;> simp

/-! ## Arts. 59 to 64: data protection and data sharing -/

/-- Art. 60(2) and (3): the kinds of data and their protection periods. -/
inductive DataKind where
  /-- Art. 60(2) first subparagraph. -/
  | existingSubstance
  /-- Art. 60(2) second subparagraph. -/
  | newSubstance
  /-- Art. 60(2) third subparagraph. -/
  | substanceRenewalOrReview
  /-- Art. 60(3) first subparagraph. -/
  | productExistingOnly
  /-- Art. 60(3) second subparagraph. -/
  | productNewSubstance
  /-- Art. 60(3) third subparagraph. -/
  | productRenewalOrAmendment
  deriving DecidableEq, Repr

/-- Art. 60(2) and (3): protection periods in years. -/
def protectionYears : DataKind → Nat
  | .existingSubstance => 10
  | .newSubstance => 15
  | .substanceRenewalOrReview => 5
  | .productExistingOnly => 10
  | .productNewSubstance => 15
  | .productRenewalOrAmendment => 5

/-- Art. 60(2) and (3): the first day of the month following the decision. -/
def firstOfNextMonth (d : Date) : Date :=
  if d.month = 12 then ⟨d.year + 1, 1, 1⟩ else ⟨d.year, d.month + 1, 1⟩

/-- Art. 60(2) and (3), with Reg. 1182/71 Art. 3(2)(c) and 3(4): the day number at whose
    end data protection expires. -/
def protectionEnd (hol : List Date) (k : DataKind) (decision : Date) : Nat :=
  periodEnd hol (firstOfNextMonth decision) (.years (protectionYears k))

/-- Art. 59(1): data may be used for a subsequent applicant with a letter of access or once
    the protection period has expired (on `today`). -/
def mayUseData (letterOfAccess : Bool) (protectionEndDay : Nat) (today : Date) : Bool :=
  letterOfAccess || decide (protectionEndDay < today.toDays)

/-- Art. 60(1): data are protected on `today` while their protection period, ending at the end
    of day `endDay`, runs. -/
def protectedOn (endDay : Nat) (today : Date) : Bool :=
  decide (today.toDays ≤ endDay)

/-- Art. 60(1) second subparagraph: a protection period that has expired does not start to
    run again (without prejudice to Art. 95(5) second subparagraph). -/
theorem protection_no_restart (endDay : Nat) {a b : Date} (hab : a ≤ b)
    (h : protectedOn endDay a = false) : protectedOn endDay b = false := by
  have hab' : a.toDays ≤ b.toDays := hab
  simp only [protectedOn, decide_eq_false_iff_not, Nat.not_le] at *
  omega

/-- Art. 59(1) and 60(1): without a letter of access, data are usable exactly when no longer
    protected. -/
theorem mayUseData_iff_unprotected (e : Nat) (t : Date) :
    mayUseData false e t = !protectedOn e t := by
  simp only [mayUseData, protectedOn, Bool.false_or]
  by_cases h : t.toDays ≤ e
  · simp [h]
  · simp [h]; omega

/-- Art. 61(1): the minimum content of a letter of access. -/
structure LetterOfAccess where
  /-- Art. 61(1)(a). -/
  owner : String
  /-- Art. 61(1)(a). -/
  beneficiary : String
  /-- Art. 61(1)(b). -/
  subject : String
  /-- Art. 61(1)(c). -/
  effective : Date
  /-- Art. 61(1)(d). -/
  data : List String
  deriving DecidableEq, Repr

/-- Art. 61(1): a letter of access is complete when it names the parties, the subject and at
    least one item of data. -/
def LetterOfAccess.complete (l : LetterOfAccess) : Bool :=
  l.owner != "" && l.beneficiary != "" && l.subject != "" && !l.data.isEmpty

/-- Art. 62(2): a prospective applicant must ask the Agency before testing on vertebrates;
    for other data it may. -/
def requestMandatory (vertebrate : Bool) : Bool := vertebrate

/-- Art. 63(3) first subparagraph: the earliest day to inform the Agency of a failed
    negotiation, one month after receiving the names. -/
def earliestAgencyReferral (namesReceived : Date) : Date :=
  namesReceived.addMonths 1

/-- Art. 63(3) second subparagraph: the Agency gives permission to refer to vertebrate studies
    when every effort was made and a share of the costs was paid. -/
def agencyPermission (vertebrate everyEffort paidShare : Bool) : Bool :=
  vertebrate && everyEffort && paidShare

/-- Art. 63(3): the Agency's deadline. -/
def agencyPermissionDeadline (hol : List Date) (informed : Date) : Nat :=
  deadline hol informed dataSharingPermissionDays

/-- Art. 60(2) and (3): new active substance data are protected longest, renewal data
    shortest. -/
theorem protectionYears_ordered :
    protectionYears .substanceRenewalOrReview < protectionYears .existingSubstance ∧
    protectionYears .existingSubstance < protectionYears .newSubstance ∧
    protectionYears .productRenewalOrAmendment < protectionYears .productExistingOnly ∧
    protectionYears .productExistingOnly < protectionYears .productNewSubstance := by decide

/-- Art. 60: no protection period exceeds 15 years or falls below five. -/
theorem protectionYears_range (k : DataKind) : 5 ≤ protectionYears k ∧ protectionYears k ≤ 15 := by
  cases k <;> decide

/-- Art. 60(2) and (3): product data follow the substance data periods. -/
theorem protectionYears_products_mirror :
    protectionYears .productExistingOnly = protectionYears .existingSubstance ∧
    protectionYears .productNewSubstance = protectionYears .newSubstance ∧
    protectionYears .productRenewalOrAmendment = protectionYears .substanceRenewalOrReview := by
  decide

/-- Art. 60(2) and (3): the protection period starts after the decision month. -/
theorem firstOfNextMonth_key (d : Date) (hd : d.day ≤ 31) :
    d.key < (firstOfNextMonth d).key := by
  unfold firstOfNextMonth Date.key
  split <;> simp <;> omega

/-- Art. 59(1): a letter of access always allows use. -/
theorem mayUseData_letter (e : Nat) (t : Date) : mayUseData true e t = true := rfl

/-- Art. 63(3): no permission without a payment. -/
theorem agencyPermission_needs_payment (v e : Bool) : agencyPermission v e false = false := by
  cases v <;> cases e <;> rfl

/-! ## Art. 95(5): review-programme data protection -/

/-- Art. 95(5) first subparagraph: the default end of data protection for review-programme
    combinations not decided before 1 September 2013. -/
def reviewProgrammeEnd : Date := ⟨2025, 12, 31⟩

/-- Art. 95(5) second subparagraph (Regulation (EU) 2026/1165): the end where no decision was
    adopted by 7 June 2018. -/
def reviewProgrammeLateEnd : Date := ⟨2030, 12, 31⟩

/-- Art. 95(5): the end of data protection for an active substance/product-type combination
    of Annex II to Regulation (EC) No 1451/2007, given the date of the decision under
    Art. 89(1) third subparagraph (`none` if no decision); `none` when the derogation does not
    apply (a decision before 1 September 2013). -/
def reviewProtectionEnd (decision : Option Date) : Option Date :=
  match decision with
  | none => some reviewProgrammeLateEnd
  | some d =>
    if d.toDays < (⟨2013, 9, 1⟩ : Date).toDays then none
    else if d.toDays ≤ (⟨2018, 6, 7⟩ : Date).toDays then some reviewProgrammeEnd
    else some reviewProgrammeLateEnd

/-- Art. 95(5) third subparagraph: the period for which data owners may claim compensation,
    1 January to 15 June 2026. -/
def compensationPeriod (d : Date) : Bool :=
  decide ((⟨2026, 1, 1⟩ : Date) ≤ d) && decide (d ≤ (⟨2026, 6, 15⟩ : Date))

/-- Art. 95(5): a combination still undecided is protected until 31 December 2030. -/
theorem reviewProtectionEnd_none : reviewProtectionEnd none = some ⟨2030, 12, 31⟩ := rfl

/-- Art. 95(5): the end is always 31 December 2025 or 31 December 2030. -/
theorem reviewProtectionEnd_cases (o : Option Date) (e : Date) (h : reviewProtectionEnd o = some e) :
    e = reviewProgrammeEnd ∨ e = reviewProgrammeLateEnd := by
  unfold reviewProtectionEnd at h
  split at h
  · exact Or.inr (Option.some.inj h).symm
  · split at h
    · exact absurd h (by simp)
    · split at h
      · exact Or.inl (Option.some.inj h).symm
      · exact Or.inr (Option.some.inj h).symm

end EuLaw.Chemicals.Biocides
