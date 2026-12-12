import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.InternalMarket.Standardisation
import EuLawLean.Digital.DSA
import EuLawLean.Consumer.Dir2019_771

/-!
# Regulation (EU) 2023/988 on general product safety (GPSR)

ELI: <http://data.europa.eu/eli/reg/2023/988/oj> (OJ L 135, 23.5.2023, p. 1). Consolidated text
of 29 May 2026 (02023R0988-20260529), retrieved from CELLAR on 11 December 2026. CELLAR records
one amending act, Regulation (EU) 2024/2748 of 9 October 2024 (the omnibus accompanying the
Internal Market Emergency and Resilience Act, Regulation (EU) 2024/2747). It inserted Art. 3,
points (29) and (30), Chapter IIa (Arts. 8a to 8c) and "Chapter IIa" in Art. 2(1)(b); the
consolidated text already contains it. CELLAR links no judgment of the Court of Justice to the
Regulation; no case law is cited. Pending proposals were not checked against their text; none is
modelled.

The Regulation replaces the General Product Safety Directive 2001/95/EC and Council Directive
87/357/EEC (Art. 50). Several existing modules are reused: the date of application recorded in
`InternalMarket.Standardisation` (for Art. 10(7) of Regulation 1025/2012, inserted by Art. 48),
the twentieth-day rule of `Institutions.OfficialJournal`, the working-day counter of
`Institutions.AccessToDocuments`, the intermediary-service facts of `Digital.DSA` and the legal
guarantee of `Consumer.Dir2019_771`.

## Checked figures and rules

* Art. 2(1): the Regulation applies insofar as no specific Union provisions with the same
  objective regulate safety; for products under Union harmonisation legislation (Art. 3(27)),
  Chapter II does not apply to the risks covered by that legislation (Art. 2(1)(a)) and
  Chapters IIa, III Section 1, V, VII and IX to XI do not apply at all (Art. 2(1)(b), as amended
  by Regulation 2024/2748).
* Art. 2(2): nine excluded categories, points (a) to (i) (medicinal products, food, feed, living
  plants and animals and GMOs, animal by-products, plant protection products, transport
  equipment operated by a service provider, aircraft under Art. 2(3)(d) of Regulation 2018/1139,
  antiques). Art. 2(3): new, used, repaired or reconditioned products are covered; products to
  be repaired or reconditioned before use and clearly marked as such are not.
* Art. 3: definitions of product (1), safe and dangerous product (2), (3), serious risk (5),
  fulfilment service provider (12: at least two of warehousing, packaging, addressing and
  dispatching, without ownership, postal, parcel and freight services excluded) and provider of
  an online marketplace (14).
* Art. 4: a distance offer is made available on the market if targeted at consumers in the
  Union, that is, if the operator directs its activities to one or more Member States.
* Art. 5: economic operators place or make available only safe products.
* Art. 6(1): the aspects (a) to (h) for assessing safety, (g) and (h) when required by the nature
  of the product; Art. 6(2): the feasibility of higher safety or the availability of safer
  products is no ground for considering a product dangerous.
* Art. 7(1)(a): presumption of conformity with a relevant European standard whose reference is
  published under Art. 10(7) of Regulation 1025/2012; Art. 7(1)(b): in the absence of such a
  standard, conformity with national health and safety requirements compatible with Union law;
  Art. 7(3): the presumption does not prevent measures where there is evidence of danger.
* Art. 8(1): the ten elements (a) to (j) taken into account where the presumption does not apply.
* Art. 8a: Arts. 8b and 8c apply only cumulatively with an implementing act under Art. 28 of
  Regulation 2024/2747, a designation as crisis-relevant goods and an activated internal market
  emergency mode. Art. 8b(1) and (2): the additional emergency presumptions; Art. 8b(3): Art. 7(3)
  applies to them.
* Art. 9: manufacturer duties before placing (9(1), (2), (4) to (7), (11)), technical
  documentation kept for 10 years (9(3)), duties where the product is dangerous (9(8)), personal
  data in the complaints register kept at most five years (9(13)).
* Art. 10(2)(b): the authorised representative informs the manufacturer of a dangerous product.
* Art. 11: importer checks before placing (11(1), (2)), 10-year documentation (11(6)), duties
  where the product is dangerous (11(8)), five-year limit on complaint data (11(11)).
* Art. 12: distributor checks (12(1), (3)) and duties (12(4)), which do not include informing
  consumers directly.
* Art. 13: deemed manufacturer (own name or trademark, 13(1); substantial modification, 13(2));
  the cumulative criteria of a substantial modification (13(3)(a) to (c) plus an impact on
  safety).
* Art. 15(4), (5): information on risks kept 10 years, traceability information six years.
* Art. 16(1): no placing on the market without an economic operator established in the Union
  responsible for the tasks of Art. 4(3) of Regulation 2019/1020; Art. 16(3): its contact details.
* Art. 19: the four items of information in a distance offer, item (b) only for manufacturers
  not established in the Union (the same four items as Art. 22(9)).
* Art. 20(1), (2), (3), (4): accident notification through the Safety Business Gateway without
  undue delay (no figure), for death or serious adverse effects on health and safety; who
  notifies.
* Art. 22(4): orders to remove, disable access or display a warning, acted on without undue delay
  and in any event within two working days from receipt; Art. 22(5): identical-content orders;
  Art. 22(8): notices under Art. 16 of the DSA processed within three working days from receipt;
  Art. 22(11): suspension of frequent offenders after a prior warning; Art. 22(12)(e)(ii):
  accidents resulting in a serious risk or actual damage.
* Art. 26(1) to (3): mandatory notification of measures on serious risks, optional notification
  of envisaged measures (serious risk) and of less than serious risks; Art. 26(4): notification
  within four working days after the measure is taken; Art. 26(5): Commission check within four
  working days after receiving a complete notification; Art. 26(7): follow-up notifications within
  four working days.
* Art. 35(1), (4): direct notification of identifiable consumers; other channels where not all
  can be contacted.
* Art. 36(2): the prescribed headline in each of the 24 official language versions, clear
  description of the specific hazard, and other information for affected consumers, including
  encouragement to share the notice where appropriate. See the corrected Commission template:
  <https://eur-lex.europa.eu/eli/reg_impl/2024/1435/corrigendum/2024-07-24/oj>.
* Art. 37: an effective, cost-free and timely remedy, the choice between at least two of repair,
  replacement and refund (at least the price paid), one remedy only where the others are
  impossible or disproportionate, the refund always due when repair or replacement is not
  completed in time, consumer repair and disposal (37(3), (4)), no return costs and collection of
  non-portable products (37(5)); without prejudice to Directives 2019/770 and 2019/771.
* Art. 44(3): penalty rules notified by 13 December 2024.
* Art. 47: evaluation reports by 13 December 2029 (47(1), (2), (5)), the notification-system
  assessment by 13 December 2027 (47(3)) and the interconnection report by 13 December 2026
  (47(4)).
* Art. 50: Directives 87/357/EEC and 2001/95/EC repealed with effect from 13 December 2024.
* Art. 51: products conforming to Directive 2001/95/EC placed on the market before
  13 December 2024 may still be made available.
* Art. 52: entry into force on the twentieth day after publication (12 June 2023); application
  from 13 December 2024.

## Assumptions

* Art. 2(1): for products under Union harmonisation legislation the third subparagraph is read
  as the specific rule: the chapters it does not list (I, II for risks not covered, III
  Section 2, IV, VI and VIII) apply even to risks covered by that legislation. For products under
  other specific Union safety rules, the second subparagraph applies: the Regulation covers only
  the risks not covered by those rules. The consolidated text has no recitals to confirm this.
* Art. 2(1)(b) disapplies Chapter XI (Arts. 43 to 52) for harmonised products, penalties
  included; this is modelled as written.
* Safety assessments, conformity with standards, whether a modification has an impact on safety,
  reasonable time and inconvenience are Boolean inputs.
* Working-day periods (Arts. 22 and 26) are counted under Regulation 1182/71: the day of receipt
  or of the measure is not counted and only working days of the holiday list given count. For
  the chained Art. 26(4) and (5) periods one holiday list is used.
* Art. 13(2): "for the part of the product affected ... or for the entire product if the
  substantial modification has an impact on its safety". Since Art. 13(3) defines a substantial
  modification as one with an impact on safety, the entire product is always concerned; the model
  keeps both branches and proves that only the second can occur.
* Chapter IIa has applied since 29 May 2026, the date of the consolidated version; the amending
  act's own application clause was not re-read, so Chapter IIa is not date-gated.
* Arts. 19 and 22(9) list the same four items; one structure is used for both.
* Art. 3(14) is read on the DSA facts of a marketplace plus a Boolean input for "the sale of
  products": a marketplace for services only is a DSA marketplace but not a GPSR one.
* Art. 36(2): the caller transcribes the headline's words in the orthography of the cited
  language version, independently of display typography. Market-language requirements,
  intelligibility and whether the notice downplays the risk are case-specific findings.
  For a multilingual recall, each required language needs its own available, compliant
  edition. The model does not evaluate the template layout.

Not modelled: Arts. 14, 17, 18, 21, 23 to 25, 27 to 34, 38 to 43, 45, 46, 48 and 49 (market
surveillance, Safety Gate Portal, Union action, Consumer Safety Network, international
cooperation, financing, delegation, committee procedure and amendments to other acts), Art. 8c,
Art. 10 except point (2)(b), and the qualitative content of the duties of Arts. 9 to 12, 15, 16
and 22.
-/

namespace EuLaw.Consumer.ProductSafety

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays addWorkingDays_add le_addWorkingDays
  addWorkingDays_mono addWorkingDays_mono_start addWorkingDays_isWorking)

/-! ## Dates (Arts. 44, 47, 50 to 52) -/

/-- Art. 52, first paragraph: publication in OJ L 135 of 23 May 2023. -/
def published : Date := ⟨2023, 5, 23⟩

/-- Art. 52, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 52, first paragraph: the Regulation entered into force on 12 June 2023. -/
theorem inForce_eq : inForce = ⟨2023, 6, 12⟩ := by decide

/-- Art. 52, second paragraph: application from 13 December 2024 (the date recorded in
    `InternalMarket.Standardisation` for the amendment of Regulation 1025/2012 by Art. 48). -/
def appliesFrom : Date := InternalMarket.Standardisation.gpsrAppliesFrom

/-- Art. 52: the date of application is 13 December 2024. -/
theorem appliesFrom_eq : appliesFrom = ⟨2024, 12, 13⟩ := rfl

/-- Art. 52, second paragraph: whether the Regulation applies on `d`. -/
def applies (d : Date) : Bool := decide (appliesFrom.toDays ≤ d.toDays)

/-- Art. 50(1): the Directives repealed by the Regulation. -/
inductive RepealedDirective where
  /-- Art. 50(1): Directive 2001/95/EC on general product safety. -/
  | gpsd2001_95
  /-- Art. 50(1): Council Directive 87/357/EEC. -/
  | dir87_357
  deriving DecidableEq, Repr

/-- Art. 50(1): the act governing general product safety on date `d`: the repealed Directive
    2001/95/EC before 13 December 2024, the Regulation from then on. -/
def governedByRegulation (d : Date) : Bool := applies d

/-- Art. 50(1): the repealed Directives cease to apply on the day the Regulation applies, so
    there is neither a gap nor an overlap. -/
def directiveInForce (_ : RepealedDirective) (d : Date) : Bool := !applies d

/-- Art. 50(1) and Art. 52: on any day exactly one regime applies. -/
theorem exactly_one_regime (r : RepealedDirective) (d : Date) :
    directiveInForce r d = !governedByRegulation d := rfl

/-- Art. 51: Member States may not impede the making available of a product covered by
    Directive 2001/95/EC that conforms to that Directive and was placed on the market before
    13 December 2024. -/
def transitionalProtection (placedOn : Date) (conformsToDirective : Bool) : Bool :=
  conformsToDirective && decide (placedOn.toDays < appliesFrom.toDays)

/-- Art. 51: a product placed on the market from 13 December 2024 has no transitional protection. -/
theorem no_transition_after (d : Date) (c : Bool) (h : appliesFrom ≤ d) :
    transitionalProtection d c = false := by
  have h' : appliesFrom.toDays ≤ d.toDays := h
  simp only [transitionalProtection]
  cases c <;> simp <;> omega

/-- Art. 44(3): Member States notify their penalty rules by 13 December 2024. -/
def penaltyNotificationBy : Date := ⟨2024, 12, 13⟩

/-- Art. 47: the reviews the Commission must carry out. -/
inductive Review where
  /-- Art. 47(1): evaluation of the Regulation (in particular Arts. 18, 22 and 25). -/
  | evaluation
  /-- Art. 47(2): report on the implementation of Art. 16. -/
  | responsiblePerson
  /-- Art. 47(3): assessment of a Union notification system for Art. 22(4) to (6). -/
  | notificationSystem
  /-- Art. 47(4): report on the interconnection with the system of Art. 34 of Regulation
      2019/1020. -/
  | interconnection
  /-- Art. 47(5): report on the implementation of Art. 44 (penalties). -/
  | penalties
  deriving DecidableEq, Repr

/-- Art. 47: the deadline of each review. -/
def Review.due : Review → Date
  | .evaluation | .responsiblePerson | .penalties => ⟨2029, 12, 13⟩
  | .notificationSystem => ⟨2027, 12, 13⟩
  | .interconnection => ⟨2026, 12, 13⟩

/-- Art. 47(1): the evaluation falls five years after the date of application. -/
theorem evaluation_five_years : Review.evaluation.due = appliesFrom.addMonths 60 := by decide

/-! ## Scope (Arts. 2 to 4) -/

/-- Art. 2(2): the categories excluded from the Regulation. -/
inductive Excluded where
  /-- Art. 2(2)(a): medicinal products for human or veterinary use. -/
  | medicinal
  /-- Art. 2(2)(b): food. -/
  | food
  /-- Art. 2(2)(c): feed. -/
  | feed
  /-- Art. 2(2)(d): living plants and animals, GMOs in contained use, reproductive products. -/
  | livingOrGMO
  /-- Art. 2(2)(e): animal by-products and derived products. -/
  | animalByProducts
  /-- Art. 2(2)(f): plant protection products. -/
  | plantProtection
  /-- Art. 2(2)(g): equipment on which consumers ride or travel, operated by a transport service
      provider and not by the consumers. -/
  | operatedTransportEquipment
  /-- Art. 2(2)(h): aircraft referred to in Art. 2(3)(d) of Regulation 2018/1139. -/
  | aircraft
  /-- Art. 2(2)(i) and Art. 3(28): antiques. -/
  | antiques
  deriving DecidableEq, Repr

/-- Art. 2(2): all excluded categories. -/
def Excluded.all : List Excluded :=
  [.medicinal, .food, .feed, .livingOrGMO, .animalByProducts, .plantProtection,
   .operatedTransportEquipment, .aircraft, .antiques]

/-- Art. 2(2): nine excluded categories, points (a) to (i). -/
theorem excluded_count : Excluded.all.length = 9 := rfl

/-- Art. 2(3): the state of a product. -/
inductive Condition where
  | new | used | repaired | reconditioned
  deriving DecidableEq, Repr

/-- Art. 2 and Art. 3(1): the facts about a product relevant to scope. -/
structure Product where
  /-- Art. 3(1): intended for consumers or likely, under reasonably foreseeable conditions, to be
      used by them. -/
  forConsumers : Bool := true
  /-- Art. 2(2): the excluded category, if any. -/
  excluded : Option Excluded := none
  /-- Art. 2(3), first sentence: the state of the product. -/
  condition : Condition := .new
  /-- Art. 2(3), second sentence: to be repaired or reconditioned before use and clearly marked
      as such. -/
  markedForRepair : Bool := false
  /-- Art. 2(1), third subparagraph: subject to specific requirements of Union harmonisation
      legislation (Art. 3(27)). -/
  harmonised : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 2(2), 2(3) and 3(1): the product is within the Regulation. -/
def Product.inScope (p : Product) : Bool :=
  p.forConsumers && p.excluded.isNone && !p.markedForRepair

/-- Art. 2(3), first sentence: the state of the product (new, used, repaired, reconditioned)
    does not matter. -/
theorem inScope_condition (p : Product) (c : Condition) :
    ({ p with condition := c } : Product).inScope = p.inScope := rfl

/-- Art. 2(2): an excluded product is outside the Regulation. -/
theorem excluded_out (p : Product) (e : Excluded) (h : p.excluded = some e) :
    p.inScope = false := by
  simp [Product.inScope, h]

/-- Art. 2(1): the chapters of the Regulation (III1 and III2 are the two sections of
    Chapter III). -/
inductive Chapter where
  | i | ii | iia | iii1 | iii2 | iv | v | vi | vii | viii | ix | x | xi
  deriving DecidableEq, Repr

/-- Art. 2(1)(b), as amended by Regulation 2024/2748: chapters that do not apply to products
    under Union harmonisation legislation. -/
def Chapter.disappliedForHarmonised : Chapter → Bool
  | .iia | .iii1 | .v | .vii | .ix | .x | .xi => true
  | _ => false

/-- Helper for Art. 2(1): the chapter of a numbered article (Arts. 8a to 8c form Chapter IIa).
    Chapter I: Arts. 1 to 4; II: 5 to 8; III Section 1: 9 to 18; Section 2: 19 to 21; IV: 22;
    V: 23 and 24; VI: 25 to 27; VII: 28 to 32; VIII: 33 to 39; IX: 40; X: 41 and 42; XI: 43 to
    52. -/
def chapterOf (n : Nat) : Chapter :=
  if n ≤ 4 then .i else if n ≤ 8 then .ii else if n ≤ 18 then .iii1
  else if n ≤ 21 then .iii2 else if n ≤ 22 then .iv else if n ≤ 24 then .v
  else if n ≤ 27 then .vi else if n ≤ 32 then .vii else if n ≤ 39 then .viii
  else if n ≤ 40 then .ix else if n ≤ 42 then .x else .xi

/-- Art. 2(1): a risk or category of risks of a product, as regards specific Union law. -/
structure Risk where
  /-- Art. 2(1), second subparagraph and point (a): covered by specific Union safety requirements
      with the same objective (for a harmonised product: by Union harmonisation legislation). -/
  covered : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1): whether chapter `c` applies to product `p` as regards risk `r`. -/
def chapterApplies (p : Product) (r : Risk) (c : Chapter) : Bool :=
  p.inScope &&
    if p.harmonised then !c.disappliedForHarmonised && !(c == .ii && r.covered)
    else !r.covered

/-- Art. 2(1)(b): Art. 16 (responsible person, Chapter III Section 1) never applies to a product
    under Union harmonisation legislation. -/
theorem art16_not_harmonised (p : Product) (r : Risk) (h : p.harmonised = true) :
    chapterApplies p r (chapterOf 16) = false := by
  simp [chapterApplies, chapterOf, h, Chapter.disappliedForHarmonised]

/-- Art. 2(1)(b): the online marketplace rules (Art. 22, Chapter IV) and the recall rules
    (Arts. 35 to 37, Chapter VIII) apply to an in-scope harmonised product, even for risks
    covered by the harmonisation legislation. -/
theorem marketplace_and_recall_harmonised (p : Product) (r : Risk) (h : p.harmonised = true)
    (hs : p.inScope = true) :
    chapterApplies p r (chapterOf 22) = true ∧ chapterApplies p r (chapterOf 37) = true := by
  simp [chapterApplies, chapterOf, h, hs, Chapter.disappliedForHarmonised]

/-- Art. 2(1)(a): the general safety requirement (Chapter II) does not apply to a risk covered
    by harmonisation legislation, but does apply to an uncovered risk. -/
theorem chapterII_harmonised (p : Product) (h : p.harmonised = true) (hs : p.inScope = true) :
    chapterApplies p ⟨true⟩ .ii = false ∧ chapterApplies p ⟨false⟩ .ii = true := by
  simp [chapterApplies, h, hs, Chapter.disappliedForHarmonised]

/-- Art. 2(1)(b) read literally: the penalties of Art. 44 (Chapter XI) are disapplied for
    products under harmonisation legislation. -/
theorem penalties_not_harmonised (p : Product) (r : Risk) (h : p.harmonised = true) :
    chapterApplies p r (chapterOf 44) = false := by
  simp [chapterApplies, chapterOf, h, Chapter.disappliedForHarmonised]

/-- Art. 2(1), first and second subparagraphs: for a product under other specific Union safety
    rules, no chapter applies to a risk covered by them. -/
theorem lex_specialis (p : Product) (c : Chapter) (h : p.harmonised = false) :
    chapterApplies p ⟨true⟩ c = false := by
  simp [chapterApplies, h]

/-- Art. 4: a distance offer is made available on the Union market if the operator directs its
    activities, by any means, to one or more Member States. -/
def distanceOfferMadeAvailable (memberStatesTargeted : Nat) : Bool := 1 ≤ memberStatesTargeted

/-! ## Safety (Arts. 3, 5 to 8, 8a, 8b) -/

/-- Art. 6(1): the aspects for assessing whether a product is safe. -/
inductive Aspect where
  /-- Art. 6(1)(a): characteristics, design, composition, packaging, instructions. -/
  | characteristics
  /-- Art. 6(1)(b): effect on other products, including interconnection. -/
  | effectOnOthers
  /-- Art. 6(1)(c): effect of other products, including non-embedded items. -/
  | effectOfOthers
  /-- Art. 6(1)(d): presentation, labelling, warnings, instructions. -/
  | presentation
  /-- Art. 6(1)(e): categories of consumers, in particular vulnerable consumers. -/
  | consumerCategories
  /-- Art. 6(1)(f)(i): resemblance to foodstuff. -/
  | foodImitation
  /-- Art. 6(1)(f)(ii): appeal to children. -/
  | childAppeal
  /-- Art. 6(1)(g): cybersecurity features, when required by the nature of the product. -/
  | cybersecurity
  /-- Art. 6(1)(h): evolving, learning and predictive functionalities, when required. -/
  | evolvingFunctions
  deriving DecidableEq, Repr

/-- Art. 6(1)(g), (h): aspects assessed only when required by the nature of the product. -/
def Aspect.whenRequired : Aspect → Bool
  | .cybersecurity | .evolvingFunctions => true
  | _ => false

/-- Art. 6(1): all aspects. -/
def Aspect.all : List Aspect :=
  [.characteristics, .effectOnOthers, .effectOfOthers, .presentation, .consumerCategories,
   .foodImitation, .childAppeal, .cybersecurity, .evolvingFunctions]

/-- Art. 6(1): the aspects to consider for a product, given whether its nature requires the
    digital aspects (g) and (h). -/
def aspectsToConsider (digitalNature : Bool) : List Aspect :=
  Aspect.all.filter (fun a => !a.whenRequired || digitalNature)

/-- A safety assessment (Arts. 3(2), 3(3) and 6). -/
structure Assessment where
  /-- Art. 3(2) and Art. 6(1): the aspects revealing a risk beyond the minimum risk compatible
      with the product's use and acceptable for a high level of protection. -/
  unacceptable : List Aspect := []
  /-- Art. 6(2): products presenting a lesser degree of risk are available. -/
  saferAlternativeAvailable : Bool := false
  /-- Art. 6(2): higher levels of safety could feasibly be obtained. -/
  higherSafetyFeasible : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(2): a safe product. -/
def Assessment.isSafe (a : Assessment) : Bool := a.unacceptable.isEmpty

/-- Art. 3(3): a dangerous product is any product which is not safe. -/
def Assessment.isDangerous (a : Assessment) : Bool := !a.isSafe

/-- Art. 6(2): neither the availability of safer products nor the feasibility of higher safety
    makes a product dangerous. -/
theorem art6_2 (a : Assessment) (b c : Bool) :
    ({ a with saferAlternativeAvailable := b, higherSafetyFeasible := c } : Assessment).isDangerous
      = a.isDangerous := rfl

/-- Art. 5: economic operators may place or make available only safe products. -/
def mayPlace (a : Assessment) : Bool := a.isSafe

/-- Art. 5 with Art. 6(1): a product with an unacceptable risk on any aspect may not be placed. -/
theorem dangerous_not_placed (a : Assessment) (x : Aspect) (h : x ∈ a.unacceptable) :
    mayPlace a = false := by
  simp only [mayPlace, Assessment.isSafe]
  cases hu : a.unacceptable with
  | nil => rw [hu] at h; cases h
  | cons _ _ => rfl

/-- Art. 7(1) and Art. 8b: the facts on standards and national requirements for one risk. -/
structure ConformityFacts where
  /-- Art. 7(1)(a): a relevant European standard covering the risk has its reference published
      in the OJ under Art. 10(7) of Regulation 1025/2012
      (`InternalMarket.Standardisation.PublicationBasis.gpsr`). -/
  citedStandardExists : Bool := false
  /-- Art. 7(1)(a): the product conforms to that standard. -/
  conformsCitedStandard : Bool := false
  /-- Art. 7(1)(b), Art. 8b(1): the product conforms to national health and safety
      requirements of the Member State where it is made available. -/
  conformsNational : Bool := false
  /-- Art. 7(1)(b), Art. 8b(1): that national law complies with Union law. -/
  nationalLawCompatible : Bool := true
  /-- Art. 8b(1): severe disruptions significantly restrict the use of the cited standards. -/
  severeDisruption : Bool := false
  /-- Art. 8b(2): the product complies with a relevant uncited European, international or
      national standard. -/
  conformsOtherStandard : Bool := false
  /-- Art. 8b(2): that standard is adequate in view of Arts. 6 and 8. -/
  otherStandardAdequate : Bool := true
  deriving DecidableEq, Repr

/-- Art. 7(1): the ordinary presumption of conformity with the general safety requirement. -/
def presumedOrdinary (f : ConformityFacts) : Bool :=
  (f.citedStandardExists && f.conformsCitedStandard) ||
    (!f.citedStandardExists && f.conformsNational && f.nationalLawCompatible)

/-- Art. 7(1)(b): national requirements found a presumption only in the absence of a relevant
    cited European standard. -/
theorem national_only_without_standard (f : ConformityFacts) (h : f.citedStandardExists = true)
    (hc : f.conformsCitedStandard = false) : presumedOrdinary f = false := by
  simp [presumedOrdinary, h, hc]

/-- Art. 8a(1) to (3): the three cumulative conditions for applying Arts. 8b and 8c. -/
structure Emergency where
  /-- Art. 8a(1): an implementing act under Art. 28 of Regulation 2024/2747 covers the products. -/
  implementingAct : Bool := false
  /-- Art. 8a(2): the products are designated as crisis-relevant goods (Art. 18(4) of
      Regulation 2024/2747). -/
  crisisRelevant : Bool := false
  /-- Art. 8a(3): the internal market emergency mode is activated. -/
  emergencyMode : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8a: Arts. 8b and 8c apply. -/
def Emergency.applies (e : Emergency) : Bool := e.implementingAct && e.crisisRelevant && e.emergencyMode

/-- Arts. 7(1) and 8b(1), (2): the presumption of conformity, with the additional emergency
    presumptions where Art. 8a is met. -/
def presumed (e : Emergency) (f : ConformityFacts) : Bool :=
  presumedOrdinary f ||
    (e.applies &&
      ((f.severeDisruption && f.conformsNational && f.nationalLawCompatible) ||
        (f.conformsOtherStandard && f.otherStandardAdequate)))

/-- Art. 8b(1), "in addition to": the emergency presumptions only add to Art. 7. -/
theorem presumed_ge_ordinary (e : Emergency) (f : ConformityFacts) (h : presumedOrdinary f = true) :
    presumed e f = true := by
  simp [presumed, h]

/-- Art. 8a: outside an emergency the presumption is that of Art. 7 alone. -/
theorem presumed_no_emergency (e : Emergency) (f : ConformityFacts) (h : e.applies = false) :
    presumed e f = presumedOrdinary f := by
  simp [presumed, h]

/-- Art. 7(3) and Art. 8b(3): the presumption does not prevent market surveillance authorities
    from acting where there is evidence that the product is dangerous. -/
def authorityMayAct (_presumed evidenceOfDanger : Bool) : Bool := evidenceOfDanger

/-- Art. 7(3): the presumption is rebuttable. -/
theorem presumption_rebuttable : authorityMayAct true true = true := rfl

/-- Art. 8(1): the additional elements for assessing safety. -/
inductive Element where
  /-- Art. 8(1)(a): European standards whose references are not published under Art. 10(7). -/
  | uncitedEuropeanStandards
  /-- Art. 8(1)(b): international standards. -/
  | internationalStandards
  /-- Art. 8(1)(c): international agreements. -/
  | internationalAgreements
  /-- Art. 8(1)(d): voluntary certification schemes and similar frameworks. -/
  | certificationSchemes
  /-- Art. 8(1)(e): Commission recommendations or guidelines. -/
  | commissionGuidance
  /-- Art. 8(1)(f): national standards of the Member State where the product is made available. -/
  | nationalStandards
  /-- Art. 8(1)(g): the state of the art and technology. -/
  | stateOfTheArt
  /-- Art. 8(1)(h): product safety codes of good practice. -/
  | codesOfPractice
  /-- Art. 8(1)(i): reasonable consumer expectations. -/
  | consumerExpectations
  /-- Art. 8(1)(j): safety requirements adopted under Art. 7(2). -/
  | art7_2Requirements
  deriving DecidableEq, Repr

/-- Art. 8(1): the elements are taken into account where the Art. 7 presumption does not apply. -/
def elementsConsidered (presumption : Bool) : List Element :=
  if presumption then []
  else [.uncitedEuropeanStandards, .internationalStandards, .internationalAgreements,
        .certificationSchemes, .commissionGuidance, .nationalStandards, .stateOfTheArt,
        .codesOfPractice, .consumerExpectations, .art7_2Requirements]

/-- Art. 8(1): ten elements, points (a) to (j). -/
theorem elements_count : (elementsConsidered false).length = 10 := rfl

/-! ## Economic operators (Arts. 3, 9 to 13, 15, 16) -/

/-- Art. 3(12): the logistics activity of a person. -/
structure Logistics where
  warehousing : Bool := false
  packaging : Bool := false
  addressing : Bool := false
  dispatching : Bool := false
  /-- Art. 3(12): ownership of the products involved. -/
  ownsProducts : Bool := false
  /-- Art. 3(12): postal, parcel delivery or freight transport services (excluded). -/
  postalOrFreight : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(12): the number of the four services offered. -/
def Logistics.services (l : Logistics) : Nat :=
  ([l.warehousing, l.packaging, l.addressing, l.dispatching].filter id).length

/-- Art. 3(12): a fulfilment service provider offers at least two of the four services without
    owning the products, postal, parcel and freight services excluded. -/
def Logistics.isFulfilmentProvider (l : Logistics) : Bool :=
  decide (2 ≤ l.services) && !l.ownsProducts && !l.postalOrFreight

/-- Art. 3(13): the economic operators. -/
inductive Role where
  | manufacturer | authorisedRepresentative | importer | distributor | fulfilmentServiceProvider
  deriving DecidableEq, Repr

/-- Arts. 9(8), 10(2)(b), 11(8) and 12(4): the actions owed where an operator considers or has
    reason to believe that a product it made available is dangerous. -/
inductive Action where
  /-- Inform the manufacturer (and, for a distributor, the importer). -/
  | informManufacturer
  /-- Take, or ensure that there are taken, the corrective measures (withdrawal, recall). -/
  | correctiveMeasures
  /-- Inform consumers in accordance with Arts. 35 and 36. -/
  | informConsumers
  /-- Inform the market surveillance authorities through the Safety Business Gateway. -/
  | informAuthorities
  deriving DecidableEq, Repr

/-- Arts. 9(8), 10(2)(b), 11(8) and 12(4): the danger duties of each operator (fulfilment
    service providers have none in Arts. 9 to 12). -/
def dangerDuties : Role → List Action
  | .manufacturer => [.correctiveMeasures, .informConsumers, .informAuthorities]
  | .authorisedRepresentative => [.informManufacturer]
  | .importer => [.informManufacturer, .correctiveMeasures, .informConsumers, .informAuthorities]
  | .distributor => [.informManufacturer, .correctiveMeasures, .informAuthorities]
  | .fulfilmentServiceProvider => []

/-- Art. 12(4): a distributor is not required by Art. 12 to inform consumers itself. -/
theorem distributor_no_consumer_duty : Action.informConsumers ∉ dangerDuties .distributor := by
  decide

/-- Arts. 9(8)(c), 11(8)(d), 12(4)(c): manufacturers, importers and distributors all alert the
    authorities. -/
theorem authorities_alerted (r : Role) (h : r = .manufacturer ∨ r = .importer ∨ r = .distributor) :
    Action.informAuthorities ∈ dangerDuties r := by
  rcases h with rfl | rfl | rfl <;> decide

/-- Art. 9: the manufacturer's file before placing a product on the market. -/
structure ManufacturerFile where
  /-- Art. 9(1): designed and manufactured in accordance with Art. 5. -/
  designedSafe : Bool
  /-- Art. 9(2): internal risk analysis and technical documentation. -/
  technicalDocumentation : Bool
  /-- Art. 9(4): procedures for series production. -/
  seriesProcedures : Bool := true
  /-- Art. 9(5): type, batch or serial number. -/
  identification : Bool
  /-- Art. 9(6): name and postal and electronic address. -/
  contactDetails : Bool
  /-- Art. 9(7): clear instructions and safety information in an understandable language. -/
  instructions : Bool
  /-- Art. 9(7), second sentence: the product can be used safely without instructions. -/
  safeWithoutInstructions : Bool := false
  /-- Art. 9(11): public communication channels for complaints and accidents. -/
  complaintChannels : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1) to (7) and (11): the manufacturer has done what is required before placing. -/
def ManufacturerFile.ready (f : ManufacturerFile) : Bool :=
  f.designedSafe && f.technicalDocumentation && f.seriesProcedures && f.identification &&
    f.contactDetails && (f.instructions || f.safeWithoutInstructions) && f.complaintChannels

/-- Arts. 9(3), 9(13), 11(6), 11(11), 15(4) and 15(5): retention periods. -/
inductive Retention where
  /-- Arts. 9(3), 11(6): technical documentation, 10 years after placing on the market. -/
  | technicalDocumentation
  /-- Art. 15(4): information on risks and corrective measures, 10 years. -/
  | riskInformation
  /-- Art. 15(5): traceability information, six years. -/
  | traceability
  /-- Arts. 9(13), 11(11): personal data in the complaints register, at most five years. -/
  | complaintData
  deriving DecidableEq, Repr

/-- Arts. 9(3), 9(13), 11(6), 11(11), 15(4), 15(5): the period in months. -/
def Retention.months : Retention → Nat
  | .technicalDocumentation => 120
  | .riskInformation => 120
  | .traceability => 72
  | .complaintData => 60

/-- Arts. 9(3), 15(4), 15(5): the end of a retention period starting on `start`. For complaint
    data (Arts. 9(13), 11(11)) this is the latest deletion date. -/
def Retention.until (r : Retention) (start : Date) : Date := start.addMonths r.months

/-- Arts. 9(13), 15(5), 15(4): complaint data are deleted first, traceability information is
    kept longer, documentation longest. -/
theorem retention_order :
    Retention.complaintData.months < Retention.traceability.months ∧
      Retention.traceability.months < Retention.technicalDocumentation.months := by decide

/-- Art. 11(1), (2): an importer may place a product only if it complies with Art. 5 and the
    manufacturer has complied with Art. 9(2), (5) and (6). -/
def importerMayPlace (safe techDoc identification contactDetails : Bool) : Bool :=
  safe && techDoc && identification && contactDetails

/-- Art. 12(1): the labelling items a distributor verifies. -/
structure LabelCheck where
  /-- Art. 9(5): identification element. -/
  identification : Bool
  /-- Art. 9(6): manufacturer's contact details. -/
  manufacturerContact : Bool
  /-- Art. 9(7): instructions and safety information. -/
  instructions : Bool
  /-- Art. 12(1), "as applicable": the product was imported. -/
  imported : Bool := false
  /-- Art. 11(3): importer's contact details. -/
  importerContact : Bool := false
  /-- Art. 11(4): instructions ensured by the importer. -/
  importerInstructions : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(1): the verification succeeds. -/
def LabelCheck.ok (c : LabelCheck) : Bool :=
  c.identification && c.manufacturerContact && c.instructions &&
    (!c.imported || (c.importerContact && c.importerInstructions))

/-- Art. 12(1), (3): a distributor may make the product available only after a successful
    verification and if it has no reason to believe the product is not in conformity. -/
def distributorMayMakeAvailable (c : LabelCheck) (reasonToBelieveNonConforming : Bool) : Bool :=
  c.ok && !reasonToBelieveNonConforming

/-- Art. 13(3): a modification of a product, by physical or digital means. -/
structure Modification where
  /-- Art. 13(3): the modification has an impact on the safety of the product. -/
  impactOnSafety : Bool
  /-- Art. 13(3)(a): foreseen in the initial risk assessment. -/
  foreseen : Bool
  /-- Art. 13(3)(b): the hazard changed, a new hazard was created or the risk increased. -/
  hazardChanged : Bool
  /-- Art. 13(3)(c): made by the consumer or on the consumer's behalf for own use. -/
  byConsumerForOwnUse : Bool := false
  deriving DecidableEq, Repr

/-- Art. 13(3): a substantial modification (cumulative criteria). -/
def Modification.substantial (m : Modification) : Bool :=
  m.impactOnSafety && !m.foreseen && m.hazardChanged && !m.byConsumerForOwnUse

/-- Art. 13: the extent of the manufacturer's obligations of a person deemed manufacturer. -/
inductive Extent where
  | notDeemed | affectedPart | entireProduct
  deriving DecidableEq, Repr

/-- Art. 13(1), (2): a person placing a product under its own name or trademark is a
    manufacturer for the entire product; a person substantially modifying it is one for the
    affected part, or for the entire product if the modification has an impact on safety. -/
def deemedManufacturer (ownName : Bool) (m : Modification) : Extent :=
  if ownName then .entireProduct
  else if m.substantial then (if m.impactOnSafety then .entireProduct else .affectedPart)
  else .notDeemed

/-- Art. 13(2) and (3): since a substantial modification always has an impact on safety, the
    "affected part" branch of Art. 13(2) cannot occur. -/
theorem substantial_entire (m : Modification) (h : m.substantial = true) (o : Bool) :
    deemedManufacturer o m = .entireProduct := by
  have hi : m.impactOnSafety = true := by
    simp only [Modification.substantial, Bool.and_eq_true] at h; exact h.1.1.1
  cases o <;> simp [deemedManufacturer, h, hi]

/-- Art. 13(3)(c): a modification made by the consumer for own use is never substantial. -/
theorem consumer_modification (m : Modification) (h : m.byConsumerForOwnUse = true) :
    m.substantial = false := by
  simp [Modification.substantial, h]

/-- Art. 16(1), (3): the economic operator responsible in the Union. -/
structure ResponsiblePerson where
  /-- Art. 16(1): established in the Union. -/
  establishedInUnion : Bool
  /-- Art. 16(1): responsible for the tasks of Art. 4(3) of Regulation 2019/1020. -/
  tasksAssumed : Bool
  /-- Art. 16(3): name and contact details on the product, packaging, parcel or accompanying
      document. -/
  contactIndicated : Bool
  deriving DecidableEq, Repr

/-- Art. 16(1): a product may be placed on the market only if there is a responsible person;
    under Art. 2(1)(b) the condition does not apply to harmonised products. -/
def art16Satisfied (p : Product) (rp : Option ResponsiblePerson) : Bool :=
  p.harmonised ||
    match rp with
    | some r => r.establishedInUnion && r.tasksAssumed
    | none => false

/-- Art. 16(1): no responsible person, no placing on the market (for a non-harmonised product). -/
theorem no_responsible_person (p : Product) (h : p.harmonised = false) :
    art16Satisfied p none = false := by
  simp [art16Satisfied, h]

/-- Art. 16(3): the contact details of the responsible person are indicated. -/
def art16_3Satisfied (r : ResponsiblePerson) : Bool := r.contactIndicated

/-! ## Distance sales and accidents (Arts. 19, 20) -/

/-- Arts. 19 and 22(9): the information in a distance offer or a product listing. -/
structure OfferInfo where
  /-- Arts. 19(a), 22(9)(a): manufacturer's name and postal and electronic address. -/
  manufacturerContact : Bool
  /-- Arts. 19(b), 22(9)(b): the manufacturer is established in the Union. -/
  manufacturerInUnion : Bool
  /-- Arts. 19(b), 22(9)(b): name and addresses of the responsible person. -/
  responsiblePersonContact : Bool := false
  /-- Arts. 19(c), 22(9)(c): identification, including a picture and the type. -/
  identification : Bool
  /-- Arts. 19(d), 22(9)(d): warnings and safety information in an understandable language. -/
  warnings : Bool
  deriving DecidableEq, Repr

/-- Arts. 19 and 22(9): the offer shows the required information. -/
def OfferInfo.compliant (o : OfferInfo) : Bool :=
  o.manufacturerContact && (o.manufacturerInUnion || o.responsiblePersonContact) &&
    o.identification && o.warnings

/-- Art. 19(b): the responsible person is shown only where the manufacturer is outside the
    Union. -/
theorem responsible_person_needed (o : OfferInfo) (h : o.manufacturerInUnion = false)
    (hr : o.responsiblePersonContact = false) : o.compliant = false := by
  simp [OfferInfo.compliant, h, hr]

/-- Art. 20(2): the consequences of an accident. -/
inductive Harm where
  | death
  /-- Art. 20(2): serious adverse effects on health and safety, permanent or temporary
      (injuries, other damage to the body, illnesses, chronic health effects). -/
  | seriousAdverseEffects
  | minor
  deriving DecidableEq, Repr

/-- Art. 20(1), (2): the accident must be notified through the Safety Business Gateway. -/
def Harm.notifiable : Harm → Bool
  | .death | .seriousAdverseEffects => true
  | .minor => false

/-- Art. 20(1), (3), (4): who makes or ensures the notification. -/
inductive Notifier where
  | manufacturer
  /-- Art. 20(3): the importer or a distributor instructed by the manufacturer. -/
  | instructedOperator
  /-- Art. 20(4): the responsible person (manufacturer outside the Union). -/
  | responsiblePerson
  deriving DecidableEq, Repr

/-- Art. 20(1), (3), (4): the person ensuring the notification of an accident. -/
def accidentNotifier (manufacturerInUnion instructsOther : Bool) : Notifier :=
  if !manufacturerInUnion then .responsiblePerson
  else if instructsOther then .instructedOperator else .manufacturer

/-! ## Online marketplaces (Arts. 3(14), 22) -/

/-- Art. 3(14): a provider of an online marketplace, read on the facts of an intermediary
    service under the DSA (`Digital.DSA.Service.marketplace`: consumers conclude distance
    contracts with traders) where those contracts are for the sale of products
    (`salesOfProducts`). -/
def isMarketplaceProvider (s : Digital.DSA.Service) (salesOfProducts : Bool := true) : Bool :=
  s.marketplace && salesOfProducts

/-- Art. 22: unlike Art. 29 of the DSA, Art. 22 has no exclusion for micro and small
    enterprises: a micro marketplace outside DSA Section 4 is still bound by Art. 22. -/
theorem art22_no_size_exclusion :
    ∃ s : Digital.DSA.Service, isMarketplaceProvider s = true ∧
      Digital.DSA.applies s .section4 = false :=
  ⟨{ hosting := true, onlinePlatform := true, marketplace := true, searchEngine := false,
     designated := false, size := .micro }, rfl, by decide⟩

/-- Art. 22(4): the measures an order may require. -/
inductive OrderMeasure where
  | removeContent | disableAccess | displayWarning
  deriving DecidableEq, Repr

/-- Art. 22(4), second subparagraph: the order must be acted on within two working days from
    receipt (day number of the last day; holidays `hol`). -/
def orderDeadline (hol : List Date) (received : Date) : Nat := addWorkingDays hol received.toDays 2

/-- Art. 22(8): a notice under Art. 16 of the DSA on product safety must be processed within
    three working days from receipt. -/
def noticeDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 3

/-- Art. 22(4): the order was acted on in time. -/
def orderActedInTime (hol : List Date) (received acted : Date) : Bool :=
  decide (acted.toDays ≤ orderDeadline hol received)

/-- Art. 22(8): the notice was processed in time. -/
def noticeProcessedInTime (hol : List Date) (received processed : Date) : Bool :=
  decide (processed.toDays ≤ noticeDeadline hol received)

/-- Art. 22(4), (8): for the same day of receipt, the order deadline never ends after the notice
    deadline. -/
theorem order_before_notice (hol : List Date) (r : Date) :
    orderDeadline hol r ≤ noticeDeadline hol r :=
  addWorkingDays_mono hol _ (by decide)

/-- Art. 22(4): the order deadline falls on a working day. -/
theorem orderDeadline_working (hol : List Date) (r : Date) :
    isWorkingDay hol (orderDeadline hol r) = true :=
  addWorkingDays_isWorking hol _ 1

/-- Art. 22(8): the notice deadline falls on a working day. -/
theorem noticeDeadline_working (hol : List Date) (r : Date) :
    isWorkingDay hol (noticeDeadline hol r) = true :=
  addWorkingDays_isWorking hol _ 2

/-- Art. 22(4): two working days last at least two calendar days. -/
theorem orderDeadline_ge (hol : List Date) (r : Date) : r.toDays + 2 ≤ orderDeadline hol r :=
  le_addWorkingDays hol _ 2

/-- Art. 22(4): a later receipt never gives an earlier deadline. -/
theorem orderDeadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    orderDeadline hol a ≤ orderDeadline hol b :=
  addWorkingDays_mono_start hol h 2

/-- Art. 22(5): an order to act on all identical content. -/
structure IdenticalContentOrder where
  /-- The search is limited to the information identified in the order. -/
  limitedToOrderInfo : Bool
  /-- No independent assessment of the content is required. -/
  noIndependentAssessment : Bool
  /-- Search and removal can be carried out proportionately by reliable automated tools. -/
  automatedProportionate : Bool
  deriving DecidableEq, Repr

/-- Art. 22(5): the conditions under which an order may extend to identical content. -/
def IdenticalContentOrder.lawful (o : IdenticalContentOrder) : Bool :=
  o.limitedToOrderInfo && o.noIndependentAssessment && o.automatedProportionate

/-- Art. 22(11): suspension of a trader that frequently offers non-compliant products, for a
    reasonable period, only after a prior warning. -/
def maySuspend (frequentNonCompliance priorWarning : Bool) : Bool :=
  frequentNonCompliance && priorWarning

/-- Art. 22(12)(e)(ii): the marketplace notifies through the Safety Business Gateway an accident
    resulting in a serious risk or actual damage to a consumer's health or safety. -/
def marketplaceNotifiesAccident (seriousRisk actualDamage : Bool) : Bool :=
  seriousRisk || actualDamage

/-! ## Safety Gate (Art. 26) -/

/-- Arts. 3(5) and 26: the level of risk. -/
inductive RiskLevel where
  | serious | lessThanSerious
  deriving DecidableEq, Repr

/-- Art. 26(1) to (3): whether the measure is taken or envisaged. -/
inductive MeasureStatus where
  | taken | envisaged
  deriving DecidableEq, Repr

/-- Art. 26(1) to (3): the Member State's position as regards Safety Gate. -/
inductive GateDuty where
  /-- Art. 26(1)(a): must notify. -/
  | mandatory
  /-- Art. 26(2), (3): may notify. -/
  | optional
  /-- No notification is provided for. -/
  | notProvided
  deriving DecidableEq, Repr

/-- Art. 26(1) to (3): Safety Gate notification of corrective measures under the Regulation.
    For less than serious risks the Commission must still be informed (Art. 26(3), first
    sentence). -/
def gateDuty : RiskLevel → MeasureStatus → GateDuty
  | .serious, .taken => .mandatory
  | .serious, .envisaged => .optional
  | .lessThanSerious, .taken => .optional
  | .lessThanSerious, .envisaged => .notProvided

/-- Art. 26(4): notification within four working days after the measure is taken. -/
def nationalDeadline (hol : List Date) (measureTaken : Date) : Nat :=
  addWorkingDays hol measureTaken.toDays 4

/-- Art. 26(5): the Commission checks a complete notification within four working days. -/
def commissionDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 4

/-- Art. 26(7): other Member States notify their follow-up measures within four working days. -/
def followUpDeadline (hol : List Date) (measureTaken : Date) : Nat :=
  addWorkingDays hol measureTaken.toDays 4

/-- Art. 26(4), (5): where the notification reaches the Commission by the Art. 26(4) deadline,
    the Commission check ends within eight working days of the measure. -/
theorem gate_chain (hol : List Date) (taken received : Date)
    (h : received.toDays ≤ nationalDeadline hol taken) :
    commissionDeadline hol received ≤ addWorkingDays hol taken.toDays 8 := by
  have h1 := addWorkingDays_mono_start hol h 4
  have h2 : addWorkingDays hol taken.toDays (4 + 4) =
      addWorkingDays hol (addWorkingDays hol taken.toDays 4) 4 :=
    addWorkingDays_add hol _ 4 4
  simp only [commissionDeadline, nationalDeadline] at h1 ⊢
  rw [show (8 : Nat) = 4 + 4 from rfl, h2]
  exact h1

/-- Art. 22(4) and Art. 26(4): the marketplace's two working days end no later than the four
    working days of the Safety Gate notification counted from the same day. -/
theorem order_before_gate (hol : List Date) (d : Date) :
    orderDeadline hol d ≤ nationalDeadline hol d :=
  addWorkingDays_mono hol _ (by decide)

/-! ## Recalls (Arts. 35 to 37) -/

/-- Art. 35(1), (4): the channels for a recall or safety warning. -/
inductive Channel where
  /-- Art. 35(1): direct notification of all identifiable affected consumers. -/
  | direct
  /-- Art. 35(4): recall notice through other channels (website, social media, newsletters,
      retail outlets, mass media). -/
  | wider
  deriving DecidableEq, Repr

/-- Art. 35(1), (4): direct notification always; wider dissemination where not all affected
    consumers can be contacted. -/
def requiredChannels (allContactable : Bool) : List Channel :=
  if allContactable then [.direct] else [.direct, .wider]

/-- Art. 36(2)(a), in the 24 official versions of 02023R0988-20260529:
    <https://eur-lex.europa.eu/eli/reg/2023/988/2026-05-29>. -/
def recallHeadlineIn : Institutions.OfficialJournal.Language → String
  | .bg => "Изземване във връзка с безопасността на продукт"
  | .cs => "Stažení výrobku z oběhu z důvodu bezpečnosti"
  | .da => "Sikkerhedsbegrundet tilbagekaldelse af produkter"
  | .de => "Produktsicherheitsrückruf"
  | .el => "Ανάκληση για λόγους ασφάλειας του προϊόντος"
  | .en => "Product safety recall"
  | .es => "Recuperación de productos por motivos de seguridad"
  | .et => "Toote tagasinõudmine ohutuse kaalutlustel"
  | .fi => "Tuoteturvallisuuteen liittyvä palautusmenettely/ takaisinveto"
  | .fr => "Rappel de produit pour des raisons de sécurité"
  | .ga => "Aisghairm táirge ar mhaithe le sábháilteacht"
  | .hr => "Opoziv proizvoda zbog sigurnosti"
  | .hu => "Termékvisszahívás biztonsági okokból"
  | .it => "Richiamo per la sicurezza del prodotto"
  | .lt => "Gaminio atšaukimas dėl saugos"
  | .lv => "Ražojuma atsaukšana drošuma dēļ"
  | .mt => "Sejħa lura tal-prodott għal raġunijiet ta’ sikurezza"
  | .nl => "Terugroeping in verband met de productveiligheid"
  | .pl => "Odzyskanie produktu ze względów bezpieczeństwa"
  | .pt => "Recolha de produto por razões de segurança"
  | .ro => "Rechemare din motive de siguranță a unui produs"
  | .sk => "Spätné prevzatie výrobku z dôvodu bezpečnosti"
  | .sl => "Odpoklic proizvoda iz varnostnih razlogov"
  | .sv => "Produktsäkerhetsåterkallelse"

/-- Art. 36(2)(a): the English headline. -/
def recallHeadline : String := recallHeadlineIn .en

/-- Art. 36(2), opening words: the language of this copy. For a language other than the
    24 Union languages, establish that it is accepted for the market concerned and supply
    an independently verified translation of the prescribed heading. When checking several
    editions, identify any such language with its own stable, nonempty language code. -/
inductive NoticeLanguage where
  | official (language : Institutions.OfficialJournal.Language)
  | additional (acceptedForMarket : Bool) (verifiedHeading : String) (code : String := "")
  deriving DecidableEq, Repr

/-- Art. 36(2)(a): compare transcribed headings. The Finnish text and corrected template
    place spaces differently around their slash. This typesetting does not change the words. -/
def NoticeLanguage.headingMatches (language : NoticeLanguage) (heading : String) : Bool :=
  let words := fun (s : String) => (s.replace " /" "/").replace "/ " "/"
  match language with
  | .official lang => words heading == words (recallHeadlineIn lang)
  | .additional accepted verified _ =>
    accepted && !verified.trimAscii.isEmpty && heading == verified

/-- Art. 36(2)(c): illustrative expressions in the English version, transcribed as in the
    statute. The contextual finding below also covers other wording and other languages. -/
def forbiddenTerms : List String :=
  ["voluntary", "precautionary", "discretionary", "in rare situations", "in specific situations"]

/-- Art. 36(2): a written recall notice. -/
structure RecallNotice where
  /-- Art. 36(2)(a): transcribed headline of this language version. -/
  headline : String
  /-- Art. 36(2)(b): clear identification including picture, name, brand and identifiers,
      the graphical indication if applicable, and sale details if available. -/
  productDescribed : Bool
  /-- Art. 36(2)(c): the qualifying terms used in the description of the hazard. -/
  hazardTerms : List String := []
  /-- Art. 36(2)(c): the notice indicates that there have been no reported accidents. -/
  noAccidentsClaim : Bool := false
  /-- Art. 36(2)(d): clear action instructions including an immediate stop to use. -/
  stopUsing : Bool
  /-- Art. 36(2)(e): description of the remedies under Art. 37. -/
  remedies : Bool
  /-- Art. 36(2)(f): free phone number or interactive online service able to provide more
      information in the relevant official Union language(s). -/
  freeContact : Bool
  /-- Art. 36(2): this edition is available in its stated language to consumers in the
      markets for which the caller relies on it. -/
  languages : Bool
  /-- Art. 36(2)(a): language of the notice under examination. -/
  language : NoticeLanguage := .official .en
  /-- Art. 36(2)(c): the actual description of the danger associated with this product. -/
  hazardDescription : String := ""
  /-- Art. 36(2): the notice is easily understood and its description of that hazard is clear
      to the consumers who should read it. This finding requires assessment of the content. -/
  hazardAndNoticeClear : Bool := false
  /-- Art. 36(2)(c): some element downplays the risk in context, in any language. -/
  riskDownplayed : Bool := false
  /-- Art. 36(2)(g): encouraging consumers to share this notice with others is appropriate. -/
  sharingAppropriate : Bool := false
  /-- Art. 36(2)(g): the notice includes that encouragement. -/
  encouragesSharing : Bool := false
  deriving DecidableEq, Repr

/-- Art. 36(2)(a) to (g): content and language of a written recall notice. -/
def RecallNotice.valid (n : RecallNotice) : Bool :=
  n.language.headingMatches n.headline && n.productDescribed &&
    !n.hazardDescription.trimAscii.isEmpty && n.hazardAndNoticeClear && !n.riskDownplayed &&
    n.hazardTerms.all (fun t => !forbiddenTerms.contains t) && !n.noAccidentsClaim &&
    n.stopUsing && n.remedies && n.freeContact && n.languages &&
    (!n.sharingAppropriate || n.encouragesSharing)

/-- Art. 36(2)(c): a correct heading and a completed list of remedies cannot compensate
    for an absent hazard description, in any language. -/
theorem missing_hazard_invalid (n : RecallNotice) (missing : n.hazardDescription.trimAscii.isEmpty) :
    n.valid = false := by simp [RecallNotice.valid, missing]

/-- Art. 36(2): languages required for the markets in which this product was made available,
    as established on the facts of the case. An additional language has a distinct code,
    independent of the wording of its translated headline. -/
inductive MarketLanguage where
  | official (language : Institutions.OfficialJournal.Language)
  | additional (code : String)
  deriving DecidableEq, Repr

/-- Art. 36(2): an unlabelled additional language cannot establish availability in a
    particular language. A translation can have the same headline as another translation. -/
def MarketLanguage.matchesEdition : MarketLanguage → NoticeLanguage → Bool
  | .official required, .official actual => required == actual
  | .additional required, .additional _ _ actual => !required.trimAscii.isEmpty && required == actual
  | _, _ => false

/-- Art. 36(2): every language required across the markets concerned has an available
    edition meeting the content requirements. Unknown or empty requirements do not
    establish compliance. The caller supplies editions of the same recall. -/
def editionsCoverLanguages (required : Option (List MarketLanguage)) (editions : List RecallNotice) : Bool :=
  required.any fun languages =>
    !languages.isEmpty && languages.all fun lang =>
      editions.any fun n => lang.matchesEdition n.language && n.valid

/-- Art. 36(2): a passing multilingual recall has a valid witness for each required language. -/
theorem valid_edition_for_each_language {required : List MarketLanguage} {editions : List RecallNotice}
    (covered : editionsCoverLanguages (some required) editions = true)
    {lang : MarketLanguage} (needed : lang ∈ required) :
    ∃ n ∈ editions, lang.matchesEdition n.language = true ∧ n.valid = true := by
  simp only [editionsCoverLanguages, Option.any_some, Bool.and_eq_true, List.all_eq_true,
    List.any_eq_true] at covered
  exact covered.2 lang needed

/-- Art. 37(2): the remedies. -/
inductive Remedy where
  | repair | replacement | refund
  deriving DecidableEq, Repr

/-- Art. 37: the remedy offered by the economic operator responsible for the recall. Amounts in
    cents. -/
structure RemedyOffer where
  /-- Art. 37(2): the remedies offered for the consumer's choice. -/
  remedies : List Remedy
  /-- Art. 37(2), second subparagraph: the other remedies would be impossible or
      disproportionately costly. -/
  onlyOneJustified : Bool := false
  /-- Art. 37(2)(c): the refund offered. -/
  refundCents : Nat := 0
  /-- Art. 37(2)(c): the price paid by the consumer. -/
  pricePaidCents : Nat
  /-- Art. 37(2)(b): replacement by a safe product of the same type and at least the same value
      and quality. -/
  replacementEquivalent : Bool := true
  /-- Art. 37(1): effective, cost-free and timely. -/
  effectiveCostFreeTimely : Bool := true
  /-- Art. 37(5): the consumer bears shipping or return costs. -/
  consumerPaysReturn : Bool := false
  deriving DecidableEq, Repr

/-- Art. 37(2): the number of different remedies offered. -/
def RemedyOffer.distinct (o : RemedyOffer) : Nat :=
  ([Remedy.repair, .replacement, .refund].filter (fun r => o.remedies.contains r)).length

/-- Art. 37(1), (2), (5): the offer complies. -/
def RemedyOffer.valid (o : RemedyOffer) : Bool :=
  (decide (2 ≤ o.distinct) || (o.onlyOneJustified && decide (1 ≤ o.distinct))) &&
    (!o.remedies.contains .refund || decide (o.pricePaidCents ≤ o.refundCents)) &&
    (!o.remedies.contains .replacement || o.replacementEquivalent) &&
    o.effectiveCostFreeTimely && !o.consumerPaysReturn

/-- Art. 37(2)(c): a valid offer of a refund pays at least the price paid. -/
theorem refund_ge_price (o : RemedyOffer) (hv : o.valid = true)
    (hr : o.remedies.contains .refund = true) : o.pricePaidCents ≤ o.refundCents := by
  simp only [RemedyOffer.valid, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq,
    Bool.not_eq_true'] at hv
  rcases hv.1.1.1.2 with h | h
  · rw [hr] at h; cases h
  · exact h

/-- Art. 37(2), first subparagraph: without justification a valid offer gives a choice between
    at least two remedies. -/
theorem two_remedies (o : RemedyOffer) (hv : o.valid = true) (hj : o.onlyOneJustified = false) :
    2 ≤ o.distinct := by
  simp only [RemedyOffer.valid, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, hj,
    Bool.false_and] at hv
  rcases hv.1.1.1.1 with h | h
  · exact h
  · cases h

/-- Art. 37(2), third subparagraph: the consumer is always entitled to a refund where repair or
    replacement was not completed within a reasonable time and without significant
    inconvenience. -/
def refundDue (completedInReasonableTime withoutSignificantInconvenience : Bool) : Bool :=
  !(completedInReasonableTime && withoutSignificantInconvenience)

/-- Art. 37(3): repair by the consumer is an effective remedy only where easy, safe and envisaged
    in the recall notice. -/
def consumerRepairEffective (easy safe envisagedInNotice : Bool) : Bool :=
  easy && safe && envisagedInNotice

/-- Art. 37(4): disposal by the consumer may be among the required actions only where it can be
    carried out easily and safely; it does not affect the right to a refund or replacement. -/
def disposalMayBeRequired (easyAndSafe : Bool) : Bool := easyAndSafe

/-- Art. 37(5): for products that are not portable, the operator arranges collection. -/
def operatorCollects (portable : Bool) : Bool := !portable

/-- Art. 37(1): the consumer's position after a recall: the recall remedy and, without
    prejudice to it, the seller's liability under Directive 2019/771
    (`Dir2019_771.sellerLiable`). -/
structure ConsumerPosition where
  /-- Art. 37(1): the remedy offered is lawful. -/
  recallOfferValid : Bool
  /-- Art. 37(1): liability under Directive 2019/771. -/
  legalGuarantee : Bool
  deriving DecidableEq, Repr

/-- Art. 37(1): the consumer's position. -/
def consumerPosition (o : RemedyOffer) (r : Dir2019_771.NationalRules) (c : Dir2019_771.Contract)
    (apparentOn : Date) (defect : Dir2019_771.DefectFacts := {}) : ConsumerPosition :=
  ⟨o.valid, Dir2019_771.sellerLiable r c apparentOn defect⟩

/-- Art. 37(1) and (3): the recall remedy is without prejudice to Directive 2019/771: whatever is
    offered, the legal guarantee is unchanged. -/
theorem guarantee_unaffected (o o' : RemedyOffer) (r : Dir2019_771.NationalRules)
    (c : Dir2019_771.Contract) (d : Date) (defect : Dir2019_771.DefectFacts := {}) :
    (consumerPosition o r c d defect).legalGuarantee =
      (consumerPosition o' r c d defect).legalGuarantee := rfl

end EuLaw.Consumer.ProductSafety
