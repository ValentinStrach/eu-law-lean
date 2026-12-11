import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Company.Accounting
import EuLawLean.GDPR.Breach

/-!
# Regulation (EU) 2023/1115 on deforestation-free products (EUDR)

Regulation (EU) 2023/1115 of the European Parliament and of the Council of 31 May 2023 on the
making available on the Union market and the export from the Union of certain commodities and
products associated with deforestation and forest degradation and repealing Regulation (EU)
No 995/2010 (OJ L 150, 9.6.2023, p. 206), ELI <http://data.europa.eu/eli/reg/2023/1115/oj>.

Source: consolidated version 02023R1115-20260918 (CELLAR,
<http://publications.europa.eu/resource/celex/02023R1115-20260918>). It includes the three
amending acts recorded by CELLAR:
* M1, Regulation (EU) 2024/3234 of 19 December 2024 (OJ L, 2024/3234, 23.12.2024); in the
  consolidated text its marker remains only on Art. 29(2) (country list by 30 June 2025);
* M2, Regulation (EU) 2025/2650 of 19 December 2025 (OJ L, 2025/2650, 23.12.2025); its markers
  cover, among others, Art. 2(15) to (19) (including the new points (15a) "micro or small primary
  operator" and (15b) "downstream operator"), Art. 3(c), Arts. 4, 4a and 5, Art. 34 (including the
  simplification review of 34(1a)), Arts. 37 and 38 (application from 30 December 2026 and
  30 June 2027), the deletion of point 4 of Annex II, Annex III and one Annex I row removed (an
  empty marker);
* M3, Commission Delegated Regulation (EU) 2026/2102 of 13 July 2026 (OJ L, 2026/2102,
  17.9.2026), whose markers cover most rows of Annex I (several of them applying only from
  30 December 2027), with rows removed (empty markers), and its footnotes (1) to (5).
No amending act after the consolidation date is recorded by CELLAR. No judgment of the Court of
Justice is linked to the act by CELLAR; none is cited. Pending proposals were not checked against
their text; none is modelled.

## Checked figures and rules
* Art. 1(1) and Art. 2(1): seven relevant commodities: cattle, cocoa, coffee, oil palm, rubber,
  soya and wood. Art. 1(2): products produced before the date of Art. 38(1) (29 June 2023) are
  outside the Regulation, save Art. 37(3).
* Annex I: the 93 rows of the consolidated table are transcribed (`annexI`), with the "ex" flag,
  the rows that apply only from 30 December 2027 and the per-row exclusions (used and second-hand
  products, waste, single-use and reusable packing, medicinal use, recovered paper and pulp,
  accompanying correspondence). The general exclusion of goods made entirely from end-of-life
  material, the species restrictions of footnotes (1) to (4) (Bos cattle, Elaeis oil palm, Hevea
  rubber, no bamboo or rattan) and footnote (5) (samples and test products) are flags of the
  product.
* Art. 2(3) to (12): deforestation is the conversion of forest to agricultural use; forest is land
  of more than 0,5 ha with trees higher than 5 m and canopy cover of more than 10 %, or trees able
  to reach those thresholds in situ, excluding land predominantly under agricultural or urban use;
  other wooded land: more than 0,5 ha, trees higher than 5 m with canopy cover of 5 to 10 %, or
  combined cover of shrubs, bushes and trees above 10 %; forest degradation is the conversion of
  primary or naturally regenerating forest into plantation forest or other wooded land, or of
  primary forest into planted forest.
* Art. 2(13): cut-off date 31 December 2020; "after" that date is strict; the degradation limb
  applies only to products containing or made using wood.
* Art. 2(15), (15a), (15b), (17) and Art. 7: operator, micro or small primary operator (natural
  person or micro or small undertaking under Art. 3(1) and 3(2) first subparagraph of Directive
  2013/34/EU, or within those limits for the commodity-related part of its figures, established in
  a low-risk country and placing its own production), downstream operator (all inputs covered by a
  due diligence statement or simplified declaration), trader; the first person established in the
  Union is deemed operator where a third-country person places products on the market.
* Art. 2(28): geolocation with at least six decimal digits; polygons for plots of more than four
  hectares, except for cattle. Art. 2(30): SMEs under Art. 3(1), (2) first subparagraph and (3) of
  Directive 2013/34/EU.
* Art. 3: the three cumulative conditions (deforestation-free, legally produced, covered by a due
  diligence statement or simplified declaration).
* Art. 4(1) to (4): due diligence before placing; due diligence statement before placing;
  five-year record of statements; the three cases in which placing is barred. Art. 4a: micro or
  small primary operators are relieved of Art. 4(2), 4(3) second sentence and 4(4)(c); one-time
  simplified declaration and declaration identifier (4a(2)); no declaration where a national or
  Union database holds Annex III information (4a(4)); postal address instead of geolocation
  (4a(5)).
* Art. 5(2) and (6): registration and verification duties of non-SME downstream operators and
  traders; Art. 5(3)(a): due diligence references only where the supplier is an operator; Art. 5(4)
  five years.
* Art. 6(3): a natural person or microenterprise may mandate the next downstream operator or
  trader that is not one.
* Art. 8 and 9: information (points (a) to (h)), with the geolocation of every plot, risk
  assessment and mitigation; Art. 9(1)(d): deforestation or degradation on any plot disqualifies
  the product.
* Art. 10(1), (3) and (4): placing only with no or negligible risk; the 14 criteria of 10(2); a
  FLEGT licence deems compliance with Art. 3(b) only; annual review. Art. 11(1) and (2): mitigation
  until the risk is negligible; compliance officer and independent audit for non-SME operators.
  Art. 12(3): public reporting by operators that are neither SMEs nor natural persons.
* Art. 13: simplified due diligence (no Arts. 10 and 11, Art. 9 still applies) where all
  commodities come from low-risk countries or parts and the risk of circumvention and mixing is
  negligible; lost when information points to a risk (13(2)) and under the penalty of
  Art. 25(2)(f).
* Art. 16(8) to (11): annual checks on at least 1 % (low risk), 3 % (standard risk) and 9 % (high
  risk) of operators, non-SME downstream operators and non-SME traders, and for high risk also 9 %
  of the quantity of each relevant product; per commodity, by reference to the previous year.
  Art. 16(14): records kept for at least 10 years. Arts. 18(1) and 19(1): when an operator or a
  downstream operator or trader counts as checked (Art. 16(11)).
* Art. 17(3): suspension of at most three working days, or 72 hours for perishable products,
  extendable by further periods of three working days.
* Art. 22: Member State reports by 30 April, Union overview by 30 October.
* Art. 25(2): for legal persons, the maximum fine is at least 4 % of the total annual Union-wide
  turnover of the preceding financial year and exceeds the potential economic benefit where
  necessary; exclusion from procurement and funding for at most 12 months; temporary market ban
  and loss of simplified due diligence only for serious or repeated infringements. Art. 25(3):
  final judgments notified within 30 days.
* Art. 26(4), (5), (8) and (9): reference number to customs (not for exports by downstream
  operators); paragraphs 6 to 9 only once the electronic interface of Art. 28(1) is in place (due
  by 1 December 2029); release and refusal of release.
* Art. 29: three tiers; all countries standard risk on 29 June 2023; list by implementing act no
  later than 30 June 2025 (input of the model).
* Art. 31(3): follow-up within 30 days of a substantiated concern.
* Art. 37: Regulation 995/2010 repealed from 30 December 2026; it continues to apply until
  31 December 2029 to timber produced before 29 June 2023 and placed on the market from
  30 December 2026; such timber placed from 31 December 2029 must comply with Art. 3.
* Art. 38: entry into force on 29 June 2023 (twentieth day after publication on 9 June 2023);
  Arts. 3 to 13, 16 to 24, 26, 31 and 32 apply from 30 December 2026, and from 30 June 2027 for
  natural persons and micro or small undertakings established as such by 31 December 2024, except
  for products in the Annex to Regulation 995/2010.
* Other dates: competent authorities notified by 30 December 2023 (Art. 14(2)); information system
  by 30 December 2024 (Art. 33(1)); simplification review by 30 April 2026 (Art. 34(1a)); general
  review by 30 June 2030 (Art. 34(2)); delegation for five years from 29 June 2023 with a two-month
  objection period extendable by two months (Art. 35(2) and (6)).

Differences from the figures given with the task: Art. 25(2)(a) does not require a fine of at
least 4 % of turnover; it requires the maximum fine that national law provides for legal persons
to be at least 4 % of their Union-wide turnover. Art. 16(9) also requires 9 % of the quantity
of each relevant product for high risk. The consolidated Art. 4 has seven paragraphs and no SME
derogation: the relief now runs through the "micro or small primary operator" (Art. 2(15a),
Art. 4a) and the non-SME limits of Arts. 5, 11(2), 12(3) and 16. Several Annex I rows apply only
from 30 December 2027.

## Assumptions
1. "Articles 3 to 13" in Art. 38(2) include Art. 4a, inserted between them.
2. Where Art. 38(3), Annex I rows applying from 30 December 2027 and Art. 1(2) or Art. 37(3) all
   bear on a product, the prohibition applies only once all of them are met (the latest date).
3. The size tests of Directive 2013/34/EU use the thresholds now in its Art. 3 (Delegated
   Directive 2023/2775, `Regime.delegated2023`), in euros, irrespective of legal form, including
   for natural persons (Art. 2(30) "irrespective of their legal form").
4. For a micro or small primary operator, Art. 4(4) bars placing where the product is
   non-compliant or a non-negligible risk was found, and Art. 4a(4) requires a declaration
   identifier; the due diligence duty of Art. 4(1) remains but is not a separate bar.
5. "Trees able to reach those thresholds in situ" (Art. 2(4) and (12)) is a Boolean input.
6. Art. 17(3): working days counted under Regulation 1182/71 from the day of identification, which
   does not count; the 72 hours under its Art. 3(1) (the hour of identification does not count).
7. Before the electronic interface of Art. 28(1), customs release is modelled as depending only on
   the other customs formalities (Art. 26(5)(a)).
8. Country classifications (Art. 29) and CN codes of products are inputs; CN codes are eight-digit
   natural numbers and an Annex I row matches by prefix.
-/

namespace EuLaw.Environment.Deforestation

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Company.Accounting (Figures withinLimits Regime microLimits smallBase mediumLimits
  Limits within_mono)

/-! ## Art. 38 and other dates -/

/-- Art. 38(1): publication in the Official Journal (OJ L 150, 9.6.2023). -/
def published : Date := ⟨2023, 6, 9⟩

/-- Art. 38(1): entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 38(1): the Regulation entered into force on 29 June 2023. -/
theorem inForce_eq : inForce = ⟨2023, 6, 29⟩ := by decide

/-- Art. 2(13): the cut-off date, 31 December 2020. -/
def cutOff : Date := ⟨2020, 12, 31⟩

/-- Art. 38(2): general date of application of Arts. 3 to 13, 16 to 24, 26, 31 and 32. -/
def generalApplication : Date := ⟨2026, 12, 30⟩

/-- Art. 38(3): date of application for natural persons and micro or small undertakings. -/
def smallApplication : Date := ⟨2027, 6, 30⟩

/-- Art. 38(3): such operators must have been established as such by 31 December 2024. -/
def smallEstablishedBy : Date := ⟨2024, 12, 31⟩

/-- Annex I: date from which the rows so marked by Delegated Regulation 2026/2102 apply. -/
def annexDeferred : Date := ⟨2027, 12, 30⟩

/-- Art. 37(1): repeal of Regulation 995/2010 (EUTR) with effect from 30 December 2026. -/
def eutrRepeal : Date := ⟨2026, 12, 30⟩

/-- Art. 37(2) and (3): end of the EUTR transition for old timber, 31 December 2029. -/
def eutrTransitionEnd : Date := ⟨2029, 12, 31⟩

/-- Art. 14(2): Member States notify their competent authorities by 30 December 2023. -/
def authoritiesNotifiedBy : Date := ⟨2023, 12, 30⟩

/-- Art. 33(1): information system established by 30 December 2024. -/
def informationSystemBy : Date := ⟨2024, 12, 30⟩

/-- Art. 29(2): list of low- and high-risk countries adopted no later than 30 June 2025. -/
def countryListBy : Date := ⟨2025, 6, 30⟩

/-- Art. 34(1a): simplification review by 30 April 2026. -/
def simplificationReviewBy : Date := ⟨2026, 4, 30⟩

/-- Art. 28(1): electronic customs interface in place by 1 December 2029. -/
def interfaceBy : Date := ⟨2029, 12, 1⟩

/-- Art. 34(2): first general review by 30 June 2030. -/
def generalReviewBy : Date := ⟨2030, 6, 30⟩

/-- Art. 35(2): the delegation runs for five years from 29 June 2023. -/
def delegationEnd : Date := inForce.addMonths 60

/-- Art. 35(6): objection period for a delegated act, two months, extended by two months on the
initiative of the Parliament or the Council. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 38(2): the articles whose application is deferred (Assumption 1 for Art. 4a). -/
def deferredArticles : List String :=
  ["3", "4", "4a", "5", "6", "7", "8", "9", "10", "11", "12", "13", "16", "17", "18", "19",
   "20", "21", "22", "23", "24", "26", "31", "32"]

/-- Art. 38(3): natural persons or micro or small undertakings (Art. 3(1) and 3(2) first
subparagraph of Directive 2013/34/EU) established as such by 31 December 2024. -/
def smallAt38 (naturalPerson : Bool) (f : Figures) (established : Date) : Bool :=
  (naturalPerson || withinLimits (smallBase .delegated2023) f) &&
    decide (established.toDays ≤ smallEstablishedBy.toDays)

/-- Art. 38(1) to (3): date from which an article applies to an operator; `eutrProduct` marks
products covered by the Annex to Regulation 995/2010, which never benefit from Art. 38(3). -/
def appliesFrom (art : String) (small eutrProduct : Bool) : Date :=
  if art ∈ deferredArticles then
    (if small && !eutrProduct then smallApplication else generalApplication)
  else inForce

/-- Art. 38(3): the small-operator date is never earlier than the general one. -/
theorem appliesFrom_small_later (art : String) (e : Bool) :
    (appliesFrom art false e).toDays ≤ (appliesFrom art true e).toDays := by
  unfold appliesFrom
  split
  · cases e <;> decide
  · exact Nat.le_refl _

/-- Art. 38(3): timber in the Annex to Regulation 995/2010 gets no extra time. -/
theorem appliesFrom_eutr (art : String) (s : Bool) :
    appliesFrom art s true = appliesFrom art false true := by
  unfold appliesFrom; cases s <;> rfl

/-! ## Art. 1, Art. 2(1) and Annex I: scope -/

/-- Art. 1(1) and Art. 2(1): the seven relevant commodities. -/
inductive Commodity where
  | cattle
  | cocoa
  | coffee
  | oilPalm
  | rubber
  | soya
  | wood
  deriving DecidableEq, Repr

/-- Annex I: the exclusions attached to individual rows. -/
inductive Exclusion where
  /-- "not including used products and second-hand products". -/
  | usedOrSecondHand
  /-- "not including waste as defined in Article 3, point (1), of Directive 2008/98/EC". -/
  | waste
  /-- single-use packing material presented with another product. -/
  | singleUsePacking
  /-- reusable packing material used to support another product. -/
  | reusablePacking
  /-- products used in the manufacture of medicinal products (Dir. 2001/83, Regs 726/2004 and
  2019/6). -/
  | medicinal
  /-- recovered (waste and scrap) products and products derived from them (pulp and paper). -/
  | recovered
  /-- correspondence and marketing material accompanying another product (paper). -/
  | accompanyingPrint
  deriving DecidableEq, Repr

/-- Annex I: a row of the table: commodity, CN code with its number of digits, "ex" flag,
deferral to 30 December 2027 and exclusions. -/
structure Entry where
  commodity : Commodity
  code : Nat
  digits : Nat
  ex : Bool
  late : Bool
  excl : List Exclusion
  deriving Repr

open Commodity Exclusion in
/-- Annex I as consolidated on 18 September 2026 (Delegated Regulation 2026/2102). -/
def annexI : List Entry := [
  -- Cattle (footnote (1): genus Bos only)
  ⟨cattle, 102, 4, true, false, []⟩, ⟨cattle, 201, 4, true, false, []⟩,
  ⟨cattle, 202, 4, true, false, []⟩, ⟨cattle, 20610, 6, true, false, []⟩,
  ⟨cattle, 2062100, 8, true, true, []⟩, ⟨cattle, 20622, 6, true, false, []⟩,
  ⟨cattle, 20629, 6, true, false, []⟩, ⟨cattle, 160250, 6, true, false, []⟩,
  -- Cocoa
  ⟨cocoa, 1801, 4, false, false, []⟩, ⟨cocoa, 1802, 4, false, false, [waste]⟩,
  ⟨cocoa, 1803, 4, false, false, []⟩, ⟨cocoa, 1804, 4, false, false, []⟩,
  ⟨cocoa, 1805, 4, false, false, []⟩, ⟨cocoa, 1806, 4, false, false, []⟩,
  -- Coffee
  ⟨coffee, 901, 4, false, false, []⟩, ⟨coffee, 21011100, 8, false, true, []⟩,
  -- Oil palm (footnote (2): Elaeis only)
  ⟨oilPalm, 12071000, 8, true, false, []⟩, ⟨oilPalm, 1511, 4, true, false, [waste]⟩,
  ⟨oilPalm, 151321, 6, true, false, [waste]⟩, ⟨oilPalm, 151329, 6, true, false, [waste]⟩,
  ⟨oilPalm, 151620, 6, true, true, [medicinal]⟩, ⟨oilPalm, 151800, 6, true, true, [waste]⟩,
  ⟨oilPalm, 152000, 6, true, true, []⟩, ⟨oilPalm, 23066000, 8, true, false, []⟩,
  ⟨oilPalm, 290516, 6, true, true, []⟩, ⟨oilPalm, 29051700, 8, true, true, [medicinal]⟩,
  ⟨oilPalm, 29051900, 8, true, true, []⟩, ⟨oilPalm, 290545, 6, true, false, [medicinal]⟩,
  ⟨oilPalm, 291539, 6, true, true, []⟩, ⟨oilPalm, 291570, 6, true, false, [medicinal]⟩,
  ⟨oilPalm, 291590, 6, true, false, [medicinal]⟩, ⟨oilPalm, 291615, 6, true, true, []⟩,
  ⟨oilPalm, 29161910, 8, true, true, []⟩, ⟨oilPalm, 292119, 6, true, true, [medicinal]⟩,
  ⟨oilPalm, 29239000, 8, true, true, [medicinal]⟩,
  ⟨oilPalm, 29241900, 8, true, true, [medicinal]⟩,
  ⟨oilPalm, 34011100, 8, true, true, [medicinal]⟩, ⟨oilPalm, 340120, 6, true, true, []⟩,
  ⟨oilPalm, 38231100, 8, true, false, [medicinal]⟩,
  ⟨oilPalm, 38231200, 8, true, false, [medicinal]⟩,
  ⟨oilPalm, 382319, 6, true, false, [waste]⟩, ⟨oilPalm, 38237000, 8, true, false, []⟩,
  ⟨oilPalm, 382499, 6, true, true, [medicinal]⟩, ⟨oilPalm, 390729, 6, true, true, [medicinal]⟩,
  -- Rubber (footnote (3): Hevea brasiliensis only)
  ⟨rubber, 4001, 4, true, false, []⟩, ⟨rubber, 4005, 4, true, false, []⟩,
  ⟨rubber, 4006, 4, true, false, []⟩, ⟨rubber, 4007, 4, true, false, []⟩,
  ⟨rubber, 4008, 4, true, false, [usedOrSecondHand]⟩, ⟨rubber, 4011, 4, true, false, []⟩,
  ⟨rubber, 40129030, 8, true, false, []⟩, ⟨rubber, 4013, 4, true, false, []⟩,
  ⟨rubber, 4015, 4, true, false, [usedOrSecondHand]⟩,
  ⟨rubber, 4017, 4, true, false, [waste, usedOrSecondHand]⟩,
  -- Soya
  ⟨soya, 12019000, 8, false, false, []⟩, ⟨soya, 120810, 6, false, false, []⟩,
  ⟨soya, 1507, 4, false, false, []⟩, ⟨soya, 2304, 4, false, false, []⟩,
  -- Wood (footnote (4): not bamboo, rattan or other woody materials)
  ⟨wood, 4401, 4, true, false, [waste, singleUsePacking]⟩, ⟨wood, 4402, 4, true, false, []⟩,
  ⟨wood, 4403, 4, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 4404, 4, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 4405, 4, true, false, [singleUsePacking]⟩,
  ⟨wood, 4406, 4, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 4407, 4, true, false, [usedOrSecondHand]⟩, ⟨wood, 4408, 4, true, false, []⟩,
  ⟨wood, 4409, 4, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 4410, 4, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 4411, 4, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 4412, 4, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 4413, 4, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 4414, 4, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 4415, 4, true, false, [usedOrSecondHand, singleUsePacking, reusablePacking]⟩,
  ⟨wood, 4416, 4, true, false, [usedOrSecondHand, singleUsePacking, reusablePacking]⟩,
  ⟨wood, 4417, 4, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 4418, 4, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 4419, 4, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 4420, 4, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 4421, 4, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 47, 2, true, false, [usedOrSecondHand, recovered]⟩,
  ⟨wood, 48, 2, true, false,
    [waste, usedOrSecondHand, recovered, singleUsePacking, reusablePacking, accompanyingPrint]⟩,
  ⟨wood, 94013100, 8, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 94014100, 8, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 94016100, 8, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 94016900, 8, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 94018000, 8, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 94019190, 8, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 940330, 6, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 940340, 6, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 940350, 6, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 940360, 6, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 940391, 6, true, false, [usedOrSecondHand]⟩,
  ⟨wood, 94061000, 8, true, false, [usedOrSecondHand]⟩]

/-- Annex I: the consolidated table has 93 rows. -/
theorem annexI_length : annexI.length = 93 := by decide

/-- Annex I: every row has 2, 4, 6 or 8 digits and a code that fits them. -/
theorem annexI_wellFormed :
    annexI.all (fun e => (e.digits == 2 || e.digits == 4 || e.digits == 6 || e.digits == 8) &&
      decide (e.code < 10 ^ e.digits)) = true := by decide

/-- Annex I and its footnotes: a product as presented. -/
structure Product where
  /-- Eight-digit CN code (Assumption 8). -/
  cn : Nat
  /-- Relevant commodities it contains, was fed with or was made using. -/
  commodities : List Commodity
  /-- Row exclusions that describe the product (used, waste, packing, ...). -/
  traits : List Exclusion
  /-- Annex I, second paragraph: produced entirely from end-of-life material that would
  otherwise be waste (by-products of non-waste processes excepted). -/
  endOfLife : Bool
  /-- Annex I, footnote (5): commercial samples or products for testing. -/
  sampleOrTest : Bool
  /-- Annex I, footnotes (1) to (4): buffalo, bison, babassu, other palms, other natural gums,
  synthetic rubber, bamboo, rattan. -/
  otherSpecies : Bool
  deriving Repr

/-- Annex I: the CN code of the product falls under the row (prefix match). -/
def Entry.matches (e : Entry) (p : Product) : Bool :=
  p.cn / 10 ^ (8 - e.digits) == e.code && (!e.ex || p.commodities.contains e.commodity)

/-- Annex I: the row applies on date `d` (rows marked by Delegated Regulation 2026/2102 apply
from 30 December 2027). -/
def Entry.inForceOn (e : Entry) (d : Date) : Bool :=
  !e.late || decide (annexDeferred.toDays ≤ d.toDays)

/-- Annex I: none of the row's exclusions describes the product. -/
def Entry.notExcluded (e : Entry) (p : Product) : Bool :=
  e.excl.all (fun x => !p.traits.contains x)

/-- Annex I: the row covers the product on date `d`. -/
def entryApplies (d : Date) (p : Product) (e : Entry) : Bool :=
  e.matches p && e.inForceOn d && e.notExcluded p

/-- Art. 2(2) and Annex I: the product is a relevant product on date `d`. -/
def relevantProduct (d : Date) (p : Product) : Bool :=
  if p.endOfLife || p.sampleOrTest || p.otherSpecies then false
  else annexI.any (entryApplies d p)

/-- Helper for Annex I: a row in force stays in force. -/
theorem inForceOn_mono {d d' : Date} (h : d.toDays ≤ d'.toDays) (e : Entry)
    (he : e.inForceOn d = true) : e.inForceOn d' = true := by
  cases e with
  | mk c code dg ex late excl =>
    cases late
    · rfl
    · simp only [Entry.inForceOn, Bool.not_true, Bool.false_or, decide_eq_true_eq] at *
      omega

/-- Annex I: the scope only grows over time (the 2027 rows are added, none removed). -/
theorem relevantProduct_mono {d d' : Date} (h : d.toDays ≤ d'.toDays) (p : Product)
    (hp : relevantProduct d p = true) : relevantProduct d' p = true := by
  unfold relevantProduct at *
  split
  · simp_all
  · rename_i hc
    simp only [hc, Bool.false_eq_true, ↓reduceIte] at hp
    rw [List.any_eq_true] at *
    obtain ⟨e, he, ha⟩ := hp
    refine ⟨e, he, ?_⟩
    unfold entryApplies at *
    simp only [Bool.and_eq_true] at *
    exact ⟨⟨ha.1.1, inForceOn_mono h e ha.1.2⟩, ha.2⟩

/-- Art. 1(2) and Art. 37(3): products produced before 29 June 2023 are outside the Regulation,
except timber of the EUTR placed on the market from 31 December 2029. -/
def producedInScope (eutrTimber : Bool) (produced placed : Date) : Bool :=
  decide (inForce.toDays ≤ produced.toDays) ||
    (eutrTimber && decide (eutrTransitionEnd.toDays ≤ placed.toDays))

/-- Art. 37(2): Regulation 995/2010 applies to EUTR timber: before its repeal, and until
31 December 2029 for timber produced before 29 June 2023. -/
def eutrApplies (produced placed : Date) : Bool :=
  decide (placed.toDays < eutrRepeal.toDays) ||
    (decide (produced.toDays < inForce.toDays) &&
      decide (placed.toDays ≤ eutrTransitionEnd.toDays))

/-- Arts. 1(2), 37 and 38: no gap for EUTR timber placed from 30 December 2026: either the EUTR
or this Regulation covers it. -/
theorem eutr_no_gap (produced placed : Date) :
    eutrApplies produced placed = true ∨ producedInScope true produced placed = true := by
  unfold eutrApplies producedInScope
  by_cases h1 : inForce.toDays ≤ produced.toDays
  · right; simp [h1]
  · by_cases h2 : placed.toDays ≤ eutrTransitionEnd.toDays
    · left
      have : produced.toDays < inForce.toDays := by omega
      simp [this, h2]
    · right
      have : eutrTransitionEnd.toDays ≤ placed.toDays := by omega
      simp [this]

/-! ## Art. 2(3) to (13): forests, deforestation, degradation -/

/-- Art. 2(4) and (12): a piece of land as surveyed. -/
structure Land where
  /-- Area in square metres. -/
  areaM2 : Nat
  /-- Tree height in centimetres. -/
  treeHeightCm : Nat
  /-- Tree canopy cover in basis points. -/
  canopyBp : Nat
  /-- Combined cover of shrubs, bushes and trees in basis points. -/
  combinedBp : Nat
  /-- Trees able to reach the forest thresholds in situ (Assumption 5). -/
  reachForest : Bool
  /-- Trees able to reach the other-wooded-land thresholds in situ (Assumption 5). -/
  reachWooded : Bool
  /-- Land predominantly under agricultural (incl. agricultural plantations, Art. 2(6)) or
  urban use. -/
  agriculturalOrUrban : Bool
  deriving Repr

/-- Art. 2(4): forest: more than 0,5 ha, trees higher than 5 m and canopy cover above 10 %, or
trees able to reach those thresholds in situ, not predominantly agricultural or urban. -/
def Land.isForest (l : Land) : Bool :=
  !l.agriculturalOrUrban && decide (5000 < l.areaM2) &&
    (l.reachForest || (decide (500 < l.treeHeightCm) && decide (1000 < l.canopyBp)))

/-- Art. 2(12): other wooded land: not forest, more than 0,5 ha, trees higher than 5 m with
canopy cover of 5 to 10 % or able to reach those thresholds, or combined cover above 10 %. -/
def Land.isOtherWooded (l : Land) : Bool :=
  !l.isForest && !l.agriculturalOrUrban && decide (5000 < l.areaM2) &&
    ((decide (500 < l.treeHeightCm) && decide (500 ≤ l.canopyBp) && decide (l.canopyBp ≤ 1000))
      || l.reachWooded || decide (1000 < l.combinedBp))

/-- Art. 2(4) and (12): forest and other wooded land are exclusive. -/
theorem forest_not_otherWooded (l : Land) (h : l.isForest = true) :
    l.isOtherWooded = false := by
  simp [Land.isOtherWooded, h]

/-- Art. 2(4) and (6): land predominantly under agricultural use, plantations included, is
never forest. -/
theorem agricultural_not_forest (l : Land) (h : l.agriculturalOrUrban = true) :
    l.isForest = false := by
  simp [Land.isForest, h]

/-- Art. 2(5) to (12): the land cover relevant to the definitions. -/
inductive Cover where
  /-- Art. 2(8). -/
  | primary
  /-- Art. 2(9). -/
  | naturallyRegenerating
  /-- Art. 2(10), other than plantation forest. -/
  | planted
  /-- Art. 2(11). -/
  | plantation
  /-- Art. 2(12). -/
  | otherWooded
  /-- Art. 2(5) and (6). -/
  | agricultural
  /-- Urban or other land. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(4), (8) to (11): forest covers. -/
def Cover.isForest : Cover → Bool
  | .primary | .naturallyRegenerating | .planted | .plantation => true
  | _ => false

/-- Art. 2(3): deforestation is the conversion of forest to agricultural use. -/
def isDeforestation (before after : Cover) : Bool := before.isForest && after == .agricultural

/-- Art. 2(7): forest degradation: (a) primary or naturally regenerating forest into plantation
forest or other wooded land; (b) primary forest into planted forest. -/
def isDegradation (before after : Cover) : Bool :=
  ((before == .primary || before == .naturallyRegenerating) &&
      (after == .plantation || after == .otherWooded)) ||
    (before == .primary && (after == .planted || after == .plantation))

/-- Art. 2(7): converting a planted forest into a plantation forest is not degradation. -/
theorem planted_to_plantation_not_degradation : isDegradation .planted .plantation = false := by
  decide

/-- Art. 2(7)(b): a naturally regenerating forest replanted as a planted (non-plantation)
forest is not degraded, while a primary forest would be. -/
theorem replanting_counterexample :
    isDegradation .naturallyRegenerating .planted = false ∧
      isDegradation .primary .planted = true := by decide

/-- Art. 2(28): form of the geolocation of a plot. -/
inductive Location where
  | point
  | polygon
  /-- Art. 4a(5): postal address, only for micro or small primary operators. -/
  | postal
  deriving DecidableEq, Repr

/-- Art. 9(1)(d): a land-use change on a plot, with its date. -/
structure Change where
  date : Date
  before : Cover
  after : Cover
  deriving Repr

/-- Art. 2(27) and (28), Art. 9(1)(d): a plot of land (or, for cattle, an establishment). -/
structure Plot where
  areaM2 : Nat
  location : Location
  decimals : Nat
  changes : List Change
  deriving Repr

/-- Art. 2(13): a change disqualifies the plot if it happened after the cut-off date and is
deforestation, or degradation for products containing or made using wood. -/
def changeDisqualifies (wood : Bool) (c : Change) : Bool :=
  decide (cutOff.toDays < c.date.toDays) &&
    (isDeforestation c.before c.after || (wood && isDegradation c.before c.after))

/-- Art. 2(13) and Art. 9(1)(d): deforestation-free: no disqualifying change on any plot. -/
def deforestationFree (wood : Bool) (plots : List Plot) : Bool :=
  plots.all (fun pl => pl.changes.all (fun c => !changeDisqualifies wood c))

/-- Helper for Art. 2(13): what disqualifies a non-wood product disqualifies a wood one. -/
theorem changeDisqualifies_mono (c : Change) :
    changeDisqualifies false c = true → changeDisqualifies true c = true := by
  unfold changeDisqualifies
  generalize decide (cutOff.toDays < c.date.toDays) = a
  generalize isDeforestation c.before c.after = b
  generalize isDegradation c.before c.after = g
  cases a <;> cases b <;> cases g <;> decide

/-- Art. 2(13)(b): the wood test is stricter. -/
theorem wood_stricter (ps : List Plot) (h : deforestationFree true ps = true) :
    deforestationFree false ps = true := by
  unfold deforestationFree at *
  simp only [List.all_eq_true] at *
  intro pl hpl c hc
  have h1 := h pl hpl c hc
  cases hf : changeDisqualifies false c
  · rfl
  · rw [changeDisqualifies_mono c hf] at h1
    exact absurd h1 (by decide)

/-- Art. 9(1)(d): adding plots can only disqualify ("any deforestation ... on the given plots of
land shall automatically disqualify"). -/
theorem deforestationFree_append (w : Bool) (ps qs : List Plot)
    (h : deforestationFree w (ps ++ qs) = true) : deforestationFree w ps = true := by
  unfold deforestationFree at *
  rw [List.all_append, Bool.and_eq_true] at h
  exact h.1

/-- Art. 2(13): a conversion on the cut-off date itself does not disqualify. -/
theorem cutOff_day_allowed (w : Bool) :
    changeDisqualifies w ⟨cutOff, .primary, .agricultural⟩ = false := by
  cases w <;> decide

/-- Art. 2(28): polygons are needed for plots of more than four hectares, except for cattle. -/
def polygonRequired (c : Commodity) (areaM2 : Nat) : Bool := c != .cattle && decide (40000 < areaM2)

/-- Art. 2(28) and Art. 4a(5): the geolocation of a plot has the required form. -/
def locationOK (microSmallPrimary : Bool) (c : Commodity) (pl : Plot) : Bool :=
  match pl.location with
  | .postal => microSmallPrimary
  | .polygon => decide (6 ≤ pl.decimals)
  | .point => decide (6 ≤ pl.decimals) && !polygonRequired c pl.areaM2

/-! ## Art. 2(15) to (17), (30), Art. 7: actors -/

/-- Art. 29(1): risk categories of countries or parts thereof. -/
inductive RiskLevel where
  | low
  | standard
  | high
  deriving DecidableEq, Repr

/-- Art. 2(30): SME under Art. 3(1), (2) first subparagraph and (3) of Directive 2013/34/EU, i.e.
within the medium limits (Assumption 3). -/
def isSME (f : Figures) : Bool := withinLimits (mediumLimits .delegated2023) f

/-- Art. 2(15a): micro or small undertaking under Art. 3(1) or 3(2) first subparagraph of
Directive 2013/34/EU. -/
def microOrSmall (f : Figures) : Bool := withinLimits (smallBase .delegated2023) f

/-- Art. 2(15a): every micro-undertaking is a micro or small undertaking. -/
theorem micro_microOrSmall (f : Figures) (h : withinLimits (microLimits .delegated2023) f = true) :
    microOrSmall f = true :=
  within_mono (by unfold Limits.le microLimits smallBase; exact ⟨by decide, by decide, by decide⟩)
    f h

/-- Art. 2(15a): a person placing relevant products, for the micro or small primary test. -/
structure Producer where
  naturalPerson : Bool
  /-- Whole-undertaking figures, in euros. -/
  figures : Figures
  /-- The part of those figures related to relevant commodities and products. -/
  commodityFigures : Figures
  /-- Classification (Art. 29) of its country of establishment. -/
  establishedIn : RiskLevel
  /-- It places its own production, grown or raised in that country. -/
  ownProduction : Bool
  deriving Repr

/-- Art. 2(15a): micro or small primary operator. -/
def Producer.microSmallPrimary (p : Producer) : Bool :=
  (p.naturalPerson || microOrSmall p.figures || microOrSmall p.commodityFigures) &&
    p.establishedIn == .low && p.ownProduction

/-- Art. 2(15a): only producers established in low-risk countries qualify. -/
theorem microSmallPrimary_low (p : Producer) (h : p.microSmallPrimary = true) :
    p.establishedIn = .low := by
  simp only [Producer.microSmallPrimary, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.2

/-- Art. 2(15), (15b), (17) and Art. 7: roles in the supply chain. -/
inductive Role where
  | operator
  | downstreamOperator
  | trader
  | outside
  deriving DecidableEq, Repr

/-- Art. 2(15), (15b), (17), (19) and Art. 7: facts determining a person's role. -/
structure Activity where
  /-- In the course of a commercial activity (Art. 2(19)). -/
  commercial : Bool
  /-- Places on the market (first making available, Art. 2(16)) or exports. -/
  placesOrExports : Bool
  /-- The products are made using relevant products. -/
  madeFromRelevant : Bool
  /-- All of those inputs are covered by a due diligence statement or simplified declaration. -/
  inputsCovered : Bool
  /-- First person established in the Union making available products placed on the market by a
  person established outside the Union (Art. 7). -/
  firstAfterNonEU : Bool
  /-- Makes products available on the market. -/
  makesAvailable : Bool
  deriving Repr

/-- Art. 2(15), (15b), (17) and Art. 7: the role. -/
def Activity.role (a : Activity) : Role :=
  if !a.commercial then .outside
  else if a.placesOrExports then
    (if a.madeFromRelevant && a.inputsCovered then .downstreamOperator else .operator)
  else if a.firstAfterNonEU then .operator
  else if a.makesAvailable then .trader
  else .outside

/-- Art. 2(15b): a downstream operator only if every input is already covered. -/
theorem downstream_needs_cover (a : Activity) (h : a.role = .downstreamOperator) :
    a.inputsCovered = true := by
  unfold Activity.role at h
  split at h
  · cases h
  · split at h
    · split at h
      · rename_i hc; simp only [Bool.and_eq_true] at hc; exact hc.2
      · cases h
    · split at h
      · cases h
      · split at h <;> cases h

/-! ## Art. 3, 4, 4a, 5, 6: prohibition and obligations -/

/-- Art. 3: the three cumulative conditions for placing, making available or export. -/
def mayCirculate (deforestationFree legal covered : Bool) : Bool :=
  deforestationFree && legal && covered

/-- Art. 3: each condition is necessary and together they are sufficient. -/
theorem mayCirculate_iff (f l c : Bool) :
    mayCirculate f l c = true ↔ f = true ∧ l = true ∧ c = true := by
  cases f <;> cases l <;> cases c <;> decide

/-- Art. 4(1) to (4) and Art. 4a: the state of an operator's file before placing. -/
structure OperatorFile where
  /-- Art. 4(4)(a): the products are non-compliant. -/
  nonCompliant : Bool
  /-- Art. 4(4)(b): due diligence revealed a non-negligible risk. -/
  nonNegligibleRisk : Bool
  /-- Art. 4(1): due diligence exercised. -/
  dueDiligenceDone : Bool
  /-- Art. 4(2): due diligence statement made available. -/
  statementSubmitted : Bool
  /-- Art. 4a(2) and (4): declaration identifier assigned. -/
  declarationIdentifier : Bool
  deriving Repr

/-- Art. 4(2) and Art. 4a(1): a due diligence statement is required unless the operator is a
micro or small primary operator. -/
def statementRequired (msp : Bool) : Bool := !msp

/-- Art. 4a(2) and (4): a one-time simplified declaration is required of micro or small primary
operators, unless the Annex III information is held in an existing database. -/
def simplifiedDeclarationRequired (msp inDatabase : Bool) : Bool := msp && !inDatabase

/-- Art. 4(4) and Art. 4a(1), (4): the operator may place or export (Assumption 4). -/
def OperatorFile.mayPlace (msp : Bool) (o : OperatorFile) : Bool :=
  !o.nonCompliant && !o.nonNegligibleRisk &&
    (if msp then o.declarationIdentifier else o.dueDiligenceDone && o.statementSubmitted)

/-- Art. 4(2): no statement, no placing (for operators other than micro or small primary ones). -/
theorem no_statement_no_placing (o : OperatorFile) (h : o.statementSubmitted = false) :
    o.mayPlace false = false := by
  simp [OperatorFile.mayPlace, h]

/-- Art. 4a(4): a micro or small primary operator needs a declaration identifier. -/
theorem msp_needs_identifier (o : OperatorFile) (h : o.declarationIdentifier = false) :
    o.mayPlace true = false := by
  simp [OperatorFile.mayPlace, h]

/-- Art. 4(4)(a) and (b): the simplified regime never lifts the bar on non-compliant products or
non-negligible risk. -/
theorem risk_bars_everyone (msp : Bool) (o : OperatorFile) (h : o.nonNegligibleRisk = true) :
    o.mayPlace msp = false := by
  simp [OperatorFile.mayPlace, h]

/-- Art. 4(3), 9(1), 12(2) and (5), Art. 5(4): records are kept for five years. -/
def retentionEnd (d : Date) : Date := d.addMonths 60

/-- Art. 5(2): non-SME downstream operators and traders register in the information system. -/
def mustRegister (sme : Bool) : Bool := !sme

/-- Art. 5(6): on substantiated concerns, non-SME downstream operators and traders verify that
due diligence was exercised before placing or making available. -/
def mustVerifyOnConcern (sme concern : Bool) : Bool := !sme && concern

/-- Art. 5(3)(a): the reference numbers of statements or declaration identifiers are collected
only where the supplier is an operator. -/
def referencesCollected (supplierRole : Role) : Bool := supplierRole == .operator

/-- Art. 6(3): a natural person or microenterprise may mandate the next downstream operator or
trader, provided that one is neither a natural person nor a microenterprise. -/
def mayMandateNext (operatorNaturalOrMicro nextNaturalOrMicro : Bool) : Bool :=
  operatorNaturalOrMicro && !nextNaturalOrMicro

/-! ## Arts. 8 to 13: due diligence -/

/-- Art. 9(1): the information collected for a product, points (a) to (h). -/
structure Information where
  description : Bool
  quantity : Bool
  countryOfProduction : Bool
  plots : List Plot
  productionDate : Bool
  suppliers : Bool
  customers : Bool
  deforestationFreeEvidence : Bool
  legalityEvidence : Bool
  deriving Repr

/-- Art. 9(1) with Art. 2(28) and Art. 4a(5): the information is complete. -/
def Information.complete (msp : Bool) (c : Commodity) (i : Information) : Bool :=
  i.description && i.quantity && i.countryOfProduction && !i.plots.isEmpty &&
    i.plots.all (locationOK msp c) && i.productionDate && i.suppliers && i.customers &&
    i.deforestationFreeEvidence && i.legalityEvidence

/-- Art. 10(2): the risk assessment criteria, points (a) to (n). -/
inductive Criterion where
  | countryRisk | forests | indigenousPresence | indigenousConsultation | indigenousClaims
  | deforestationPrevalence | informationReliability | countryConcerns | supplyChainComplexity
  | circumventionOrMixing | expertGroupConclusions | substantiatedConcerns | otherRiskInformation
  | certificationInformation
  deriving DecidableEq, Repr

/-- Art. 10(2): the list of criteria. -/
def criteria : List Criterion :=
  [.countryRisk, .forests, .indigenousPresence, .indigenousConsultation, .indigenousClaims,
   .deforestationPrevalence, .informationReliability, .countryConcerns, .supplyChainComplexity,
   .circumventionOrMixing, .expertGroupConclusions, .substantiatedConcerns,
   .otherRiskInformation, .certificationInformation]

/-- Art. 10(2): fourteen criteria, (a) to (n). -/
theorem criteria_length : criteria.length = 14 := rfl

/-- Arts. 10 and 11: outcome of a risk assessment. -/
inductive Risk where
  | negligible
  | nonNegligible
  deriving DecidableEq, Repr

/-- Art. 10(3): a valid FLEGT licence deems compliance with Art. 3(b) (legality) only. -/
def legalityDeemed (flegtLicence legalEvidence : Bool) : Bool := flegtLicence || legalEvidence

/-- Art. 8, 9, 10, 11 and 13: the inputs to a due diligence exercise. -/
structure DDCase where
  /-- Art. 29 classification of each country or part of production. -/
  origins : List RiskLevel
  /-- Art. 13(1): the risk of circumvention and mixing is negligible after assessment. -/
  circumventionNegligible : Bool
  /-- Art. 13(2): information (including substantiated concerns) points to a risk. -/
  riskInformation : Bool
  /-- Art. 25(2)(f): the operator is barred from simplified due diligence. -/
  simplifiedBanned : Bool
  /-- Art. 9: information complete. -/
  infoComplete : Bool
  /-- Art. 10: result of the risk assessment. -/
  assessed : Risk
  /-- Art. 11: residual risk after mitigation. -/
  mitigated : Risk
  deriving Repr

/-- Art. 13(1) and (2), Art. 25(2)(f): simplified due diligence is available. -/
def DDCase.simplified (c : DDCase) : Bool :=
  !c.origins.isEmpty && c.origins.all (· == .low) && c.circumventionNegligible &&
    !c.riskInformation && !c.simplifiedBanned

/-- Art. 11(1): mitigation achieves no or negligible risk. -/
def residualNegligible (assessed mitigated : Risk) : Bool :=
  assessed == .negligible || mitigated == .negligible

/-- Art. 8: due diligence concludes that the products may be placed: Art. 9 always, Arts. 10 and
11 unless Art. 13 applies. -/
def DDCase.concludes (c : DDCase) : Bool :=
  c.infoComplete && (c.simplified || residualNegligible c.assessed c.mitigated)

/-- Art. 13(1): simplified due diligence requires every origin to be low risk. -/
theorem simplified_all_low (c : DDCase) (h : c.simplified = true) (r : RiskLevel)
    (hr : r ∈ c.origins) : r = .low := by
  simp only [DDCase.simplified, Bool.and_eq_true, List.all_eq_true] at h
  have := h.1.1.1.2 r hr
  simpa using this

/-- Art. 13(2): information pointing to a risk brings back Arts. 10 and 11. -/
theorem riskInformation_no_simplified (c : DDCase) (h : c.riskInformation = true) :
    c.simplified = false := by
  simp [DDCase.simplified, h]

/-- Art. 13(1): simplified due diligence never dispenses with Art. 9. -/
theorem concludes_needs_info (c : DDCase) (h : c.infoComplete = false) :
    c.concludes = false := by
  simp [DDCase.concludes, h]

/-- Art. 11(2): compliance officer at management level and independent audit function for
non-SME operators. -/
def complianceOfficerAndAudit (sme : Bool) : Bool := !sme

/-- Art. 12(3): annual public reporting by operators that are neither SMEs nor natural persons. -/
def publicReporting (sme naturalPerson : Bool) : Bool := !sme && !naturalPerson

/-- Art. 10(4), 11(3) and 12(2): review at least annually. -/
def nextReviewDue (last : Date) : Date := last.addMonths 12

/-! ## Arts. 16 to 19: checks -/

/-- Art. 16(8) to (10): minimum share of operators, non-SME downstream operators and non-SME
traders checked each year, in basis points. -/
def checkRateBp : RiskLevel → Nat
  | .low => 100
  | .standard => 300
  | .high => 900

/-- Art. 16(9): for high risk, also 9 % of the quantity of each relevant product. -/
def quantityRateBp : RiskLevel → Option Nat
  | .high => some 900
  | _ => none

/-- Art. 16(8) to (10): the 1 %, 3 % and 9 % are ordered. -/
theorem checkRate_ordered :
    checkRateBp .low < checkRateBp .standard ∧ checkRateBp .standard < checkRateBp .high := by
  decide

/-- Art. 16(11): the population of the previous year, per commodity. -/
structure Population where
  operators : Nat
  nonSmeDownstream : Nat
  nonSmeTraders : Nat
  deriving Repr

/-- Art. 16(8) to (11): SME downstream operators and traders are not counted. -/
def Population.total (p : Population) : Nat := p.operators + p.nonSmeDownstream + p.nonSmeTraders

/-- Art. 16(8) to (10): "at least" a percentage of a number of persons: rounded up. -/
def minChecks (bp n : Nat) : Nat := (n * bp + 9999) / 10000

/-- Art. 16(8) to (10): the minimum reaches the required share. -/
theorem minChecks_spec (r : RiskLevel) (n : Nat) :
    n * checkRateBp r ≤ minChecks (checkRateBp r) n * 10000 := by
  cases r <;> simp only [checkRateBp, minChecks] <;> omega

/-- Art. 16(8) to (10): and is the least such number. -/
theorem minChecks_least (r : RiskLevel) (n k : Nat) (h : n * checkRateBp r ≤ k * 10000) :
    minChecks (checkRateBp r) n ≤ k := by
  cases r <;> simp only [checkRateBp, minChecks] at * <;> omega

/-- Art. 16(8) to (11): the annual objective for one commodity and risk level is met. -/
def checksMet (r : RiskLevel) (pop : Population) (checked qty qtyChecked : Nat) : Bool :=
  decide (minChecks (checkRateBp r) pop.total ≤ checked) &&
    (r != .high || decide (qty * 900 ≤ qtyChecked * 10000))

/-- Art. 16(8) to (10): meeting the high-risk objective meets the standard one, which meets the
low one. -/
theorem checksMet_chain (pop : Population) (c q qc : Nat) :
    (checksMet .high pop c q qc = true → checksMet .standard pop c q qc = true) ∧
      (checksMet .standard pop c q qc = true → checksMet .low pop c q qc = true) := by
  have h1 : minChecks 300 pop.total ≤ minChecks 900 pop.total := by unfold minChecks; omega
  have h2 : minChecks 100 pop.total ≤ minChecks 300 pop.total := by unfold minChecks; omega
  constructor
  · intro h
    have h' : minChecks 900 pop.total ≤ c := by
      simp only [checksMet, checkRateBp, Bool.and_eq_true] at h
      exact of_decide_eq_true h.1
    have : minChecks 300 pop.total ≤ c := Nat.le_trans h1 h'
    simp [checksMet, checkRateBp, this]
  · intro h
    have h' : minChecks 300 pop.total ≤ c := by
      simp only [checksMet, checkRateBp, Bool.and_eq_true] at h
      exact of_decide_eq_true h.1
    have : minChecks 100 pop.total ≤ c := Nat.le_trans h2 h'
    simp [checksMet, checkRateBp, this]

/-- Art. 16(11), 18(1) and 19(1): when a person counts as checked. -/
def countsAsChecked (role : Role) (dueDiligenceSystem specificProduct art5Records : Bool) : Bool :=
  match role with
  | .operator => dueDiligenceSystem && specificProduct
  | .downstreamOperator | .trader => art5Records
  | .outside => false

/-- Art. 16(14): records of checks kept for at least 10 years. -/
def checkRecordsEnd (d : Date) : Date := d.addMonths 120

/-- Art. 17(3): last day (day number) of a suspension of three working days, with `k` extensions
of three working days (Assumption 6). -/
def suspensionEnd (hol : List Date) (identified : Date) (k : Nat) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol identified.toDays (3 * (k + 1))

/-- Art. 17(3): a suspension lasts at least three calendar days per period. -/
theorem suspensionEnd_ge (hol : List Date) (d : Date) (k : Nat) :
    d.toDays + 3 * (k + 1) ≤ suspensionEnd hol d k :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol d.toDays _

/-- Art. 17(3): end (first minute after) of the 72-hour suspension for perishable products,
from the minute `t` of identification. -/
def perishableSuspensionEnd (t : Nat) : Nat := EuLaw.GDPR.Breach.hourPeriodEnd 72 t

/-- Art. 17(3): the 72 hours run at least 72 hours. -/
theorem perishable_ge (t : Nat) : t + 72 * 60 ≤ perishableSuspensionEnd t := by
  unfold perishableSuspensionEnd EuLaw.GDPR.Breach.hourPeriodEnd
  omega

/-! ## Arts. 22, 25, 26, 29, 31: reporting, penalties, customs, benchmarking, concerns -/

/-- Art. 22(1): Member States report on year `y - 1` by 30 April of year `y`. -/
def memberStateReportBy (y : Nat) : Date := ⟨y, 4, 30⟩

/-- Art. 22(2): Union-wide overview by 30 October of year `y`. -/
def unionOverviewBy (y : Nat) : Date := ⟨y, 10, 30⟩

/-- Art. 25(2): the penalties that national law must provide. -/
inductive Penalty where
  | fine
  | confiscateProducts
  | confiscateRevenues
  /-- Art. 25(2)(d): exclusion from procurement and public funding, in months. -/
  | exclusion (months : Nat)
  | marketBan
  | simplifiedBan
  deriving DecidableEq, Repr

/-- Art. 25(2)(d) to (f): whether a penalty may be imposed. -/
def Penalty.allowed (seriousOrRepeated : Bool) : Penalty → Bool
  | .exclusion m => decide (m ≤ 12)
  | .marketBan | .simplifiedBan => seriousOrRepeated
  | _ => true

/-- Art. 25(2)(a): for a legal person, the national maximum fine (cents) is at least 4 % of the
total annual Union-wide turnover (cents) of the preceding financial year, and exceeds the
potential economic benefit where necessary. -/
def maxFineCompliant (nationalMax turnover benefit : Nat) : Bool :=
  decide (4 * turnover ≤ 100 * nationalMax) && decide (benefit < nationalMax)

/-- Art. 25(2)(a): a maximum that suffices for a larger turnover suffices for a smaller one. -/
theorem maxFine_anti {m t t' b : Nat} (h : t ≤ t') (hc : maxFineCompliant m t' b = true) :
    maxFineCompliant m t b = true := by
  simp only [maxFineCompliant, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Art. 25(2)(a): a maximum of 3 % of turnover is too low (counterexample). -/
theorem three_percent_too_low : maxFineCompliant 3000000 100000000 0 = false := by decide

/-- Art. 25(3): last day for notifying a final judgment against a legal person (30 days). -/
def judgmentNoticeBy (hol : List Date) (final : Date) : Nat := periodEnd hol final (.days 30)

/-- Art. 26(4): the reference number or declaration identifier is given to customs, except for
exports by downstream operators. -/
def referenceToCustoms (role : Role) (exporting : Bool) : Bool :=
  !(exporting && role == .downstreamOperator)

/-- Art. 26(5) to (9): customs release of a product entering or leaving the market
(Assumption 7). -/
def customsRelease (interfaceInPlace otherFormalities flagged maintained lifted nonCompliant :
    Bool) : Bool :=
  otherFormalities &&
    (if interfaceInPlace then !nonCompliant && (!flagged || !maintained || lifted) else true)

/-- Art. 26(9): a product found non-compliant is never released once the interface works. -/
theorem nonCompliant_not_released (o f m l : Bool) :
    customsRelease true o f m l true = false := by
  cases o <;> rfl

/-- Art. 29(2): classification on a list; countries not listed are standard risk. -/
def classify (list : List (String × RiskLevel)) (country : String) : RiskLevel :=
  ((list.find? (fun p => p.1 == country)).map (·.2)).getD .standard

/-- Art. 29(2): before any list, every country is standard risk. -/
theorem classify_default (c : String) : classify [] c = .standard := rfl

/-- Art. 31(3): last day for informing the submitter of a substantiated concern (30 days). -/
def concernReplyBy (hol : List Date) (received : Date) : Nat := periodEnd hol received (.days 30)

/-- Art. 31(3): the reply period is at least 30 days. -/
theorem concernReplyBy_ge (hol : List Date) (d : Date) :
    d.toDays + 30 ≤ concernReplyBy hol d :=
  days_le_periodEnd hol d 30

/-! ## Combined: does the prohibition of Art. 3 bite? -/

/-- Arts. 1(2), 3, 37(3), 38 and Annex I: on date `d`, the prohibition applies to the product
(Assumption 2). -/
def prohibitionApplies (d produced : Date) (p : Product) (small eutrTimber : Bool) : Bool :=
  decide ((appliesFrom "3" small eutrTimber).toDays ≤ d.toDays) && relevantProduct d p &&
    producedInScope eutrTimber produced d

/-- Art. 38(2): nothing is prohibited before 30 December 2026. -/
theorem nothing_before_application (d produced : Date) (p : Product) (s e : Bool)
    (h : d.toDays < generalApplication.toDays) :
    prohibitionApplies d produced p s e = false := by
  have h1 : generalApplication.toDays ≤ (appliesFrom "3" s e).toDays := by
    have hm : "3" ∈ deferredArticles := by decide
    unfold appliesFrom
    simp only [hm, ↓reduceIte]
    cases s <;> cases e <;> decide
  unfold prohibitionApplies
  have : ¬ (appliesFrom "3" s e).toDays ≤ d.toDays := by omega
  simp [this]

/-- Art. 2(13), 37 and 38 and Annex I: the key dates are in order. -/
theorem dates_ordered :
    cutOff.toDays < inForce.toDays ∧ inForce.toDays < generalApplication.toDays ∧
      generalApplication.toDays < smallApplication.toDays ∧
      smallApplication.toDays < annexDeferred.toDays ∧
      annexDeferred.toDays < eutrTransitionEnd.toDays := by decide

/-- Art. 37(1): the EUTR is repealed on the day the prohibition starts to apply. -/
theorem eutrRepeal_eq_application : eutrRepeal = generalApplication := rfl

/-- Arts. 3 and 38 and Annex I (non-vacuity): the prohibition bites on cocoa beans grown in
2025 and placed on the market on 30 December 2026. -/
theorem prohibition_nonvacuous :
    ∃ d produced p, prohibitionApplies d produced p false false = true :=
  ⟨⟨2026, 12, 30⟩, ⟨2025, 1, 1⟩, ⟨18010000, [.cocoa], [], false, false, false⟩, by decide⟩

/-- Art. 37(2) and (3) (counterexample to exclusivity): on 31 December 2029 old EUTR timber is
under both Regulation 995/2010 ("until") and this Regulation ("from"). -/
theorem eutr_overlap_day :
    eutrApplies ⟨2022, 5, 1⟩ eutrTransitionEnd = true ∧
      producedInScope true ⟨2022, 5, 1⟩ eutrTransitionEnd = true := by decide

end EuLaw.Environment.Deforestation
