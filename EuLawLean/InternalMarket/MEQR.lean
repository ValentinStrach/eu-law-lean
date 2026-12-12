import EuLawLean.Time.Calendar

/-!
# Directive 70/50/EEC: measures having equivalent effect to quantitative restrictions on imports

Commission Directive 70/50/EEC of 22 December 1969 based on the provisions of Article 33 (7),
on the abolition of measures which have an effect equivalent to quantitative restrictions on
imports and are not covered by other provisions adopted in pursuance of the EEC Treaty,
OJ L 13, 19.1.1970, p. 29 (English special edition: Series I, Chapter 1970(I), p. 17),
ELI <http://data.europa.eu/eli/dir/1970/50/oj>, CELEX 31970L0050.

Version used: the original text 31970L0050, retrieved from CELLAR on 11 December 2026. CELLAR
records no amending act and no corrigendum, and no consolidated version exists. Pending
proposals were not checked against their text; none is modelled.

## Link with Arts. 34 to 36 TFEU

The Directive was adopted under Art. 33(7) of the EEC Treaty (repealed, no TFEU counterpart)
and gives content to the prohibition of measures having equivalent effect to quantitative
restrictions on imports of Art. 30 EEC, now Art. 34 TFEU. It covers imports only: measures on
exports fall under Art. 34 EEC, now Art. 35 TFEU, and are outside the Directive (title, Art. 2(1)).
Art. 5(2) leaves Art. 36 EEC, now Art. 36 TFEU (justifications), and Art. 223 EEC, now Art. 346
TFEU (essential interests of security), unaffected. The Court still reads Art. 2(3) and Art. 3
as statements of the scope of Art. 30 EEC (Art. 34 TFEU), for instance in Case 145/88 Torfaen
(operative part: Sunday trading rules are outside Art. 30 where their restrictive effects "do
not exceed the effects intrinsic to rules of that kind", the language of Art. 3) and Case 13/78
Eggers (operative part, relying on Art. 2(3)(s)).

## Modelled

* Art. 1: the purpose is limited to measures operative at the entry into force of the EEC
  Treaty (`operativeAtTreatyEntry`, `mustAbolish`).
* Art. 2: distinctly applicable measures; Art. 2(1) hindrance to imports; Art. 2(2) conditions
  for imported products only or different and more difficult to satisfy (other than a
  formality) and preferences for domestic products (other than an aid); Art. 2(3), points (a)
  to (s), each as a constructor of `Point` with its own condition where the text sets one
  ((e) level creating a hindrance, (q) time limits, (r) controls, (s) names not indicative of
  origin).
* Art. 3: equally applicable measures governing marketing whose restrictive effect exceeds the
  effects intrinsic to trade rules, with the two indented cases.
* Art. 4: the duty to abolish for products in free movement under Arts. 9 and 10 EEC (now
  Arts. 28 and 29 TFEU) and the duty to inform the Commission.
* Art. 5: exclusions (Art. 37(1) EEC, Art. 44 EEC, national market organisations not yet
  replaced by a common organisation) and the saving of Arts. 36 and 223 EEC.
* Art. 6: the addressees. Recitals 1 and 2: the notion of "measures". Recital 13: the end of
  the transitional period.
* The correspondence between the EEC Treaty articles named in the Directive and the TFEU.

Not modelled: the substance of Art. 36 TFEU justifications (an input), charges having equivalent
effect and internal taxation (Arts. 12 and 95 EEC, recital 16), which the Directive does not
cover.

## Checked figures and rules

* Art. 1: measures referred to in Arts. 2 and 3 "which were operative at the date of entry into
  force of the EEC Treaty".
* Art. 2(1): measures "other than those applicable equally to domestic or imported products"
  which hinder imports, including those making importation more difficult or costly than the
  disposal of domestic production.
* Art. 2(2): a condition "other than a formality" for imported products only, or different and
  more difficult to satisfy; a preference "other than an aid", with or without conditions.
* Art. 2(3): nineteen points, (a) to (s).
* Art. 3: shape, size, weight, composition, presentation, identification or putting up; effect
  exceeding the effects intrinsic to trade rules, in particular out of proportion to the purpose
  or attainable by other means less of a hindrance to trade.
* Art. 4(1): products in free movement under Arts. 9 and 10 EEC; Art. 4(2): inform the
  Commission.
* Art. 5(1)(a): Art. 37(1) EEC; Art. 5(1)(b): Art. 44 EEC or an integral part of a national
  organisation of an agricultural market not yet replaced by a common organisation; Art. 5(2):
  without prejudice to Arts. 36 and 223 EEC.
* Art. 6: addressed to the Member States. Adoption: 22 December 1969; publication: OJ L 13 of
  19 January 1970.

## Dates

The Directive sets no date of its own: no transposition or compliance deadline, no transitional
period and no date of application. Art. 1 refers to "the date of entry into force of the EEC
Treaty" and recital 13 to "the end of the transitional period" without stating either date. The
Directive was published after the end of the transitional period it recites
(`published_after_transitional_end`).

## Assumptions

* A1. The EEC Treaty entered into force on 1 January 1958; the date is not in the Directive and
  the Treaty text was not read in this run.
* A2. The transitional period of the EEC Treaty ended on 31 December 1969; the date is not in the
  Directive and Art. 8 EEC was not read in this run.
* A3. A measure is "operative" at that date (Art. 1) if it was introduced on or before it and had
  not been repealed by then.
* A4. Whether a measure is "applicable equally to domestic and imported products" is an input,
  assessed on the substance of the measure; Arts. 2 and 3 are then mutually exclusive.
* A5. Each point of Art. 2(3) whose condition is met is sufficient for Art. 2 ("must be taken to
  include"); the list is not exhaustive (Case 103/84, paragraph 20: the measures listed are
  "advanced by way of example"), so Art. 2(1) and (2) remain separate grounds.
* A6. Point (q): the "normal course" of the transaction is given as a window of days; a time
  limit is insufficient below it and excessive above it.
* A7. Point (r) is read as: controls, other than those inherent in the customs clearance
  procedure, to which domestic products are not subject or which are stricter for imported
  products, where this is not necessary to ensure equivalent protection.
* A8. Art. 3: the two indented cases are examples ("in particular"); any other excess over the
  effects intrinsic to trade rules is an input.
* A9. Art. 5(2): a measure justified under Art. 36 EEC (Art. 36 TFEU) or Art. 223 EEC
  (Art. 346 TFEU) need not be abolished; the justification itself is an input.
* A10. The TFEU numbers of the EEC Treaty articles come from the tables of equivalences of the
  Treaties of Amsterdam and Lisbon, which were not read in this run.
* A11. Recitals 1 and 2: private conduct that is not attributable to a public authority is not a
  "measure"; recommendations of public authorities are.
-/

namespace EuLaw.InternalMarket.MEQR

open EuLaw.Time

/-! ## Dates -/

/-- Art. 6, final formula: adoption of the Directive, "Done at Brussels, 22 December 1969". -/
def adopted : Date := ⟨1969, 12, 22⟩

/-- Art. 6: publication of the Directive addressed to the Member States, OJ L 13 of 19 January
1970, p. 29. -/
def published : Date := ⟨1970, 1, 19⟩

/-- Art. 1: "the date of entry into force of the EEC Treaty", 1 January 1958 (Assumption A1). -/
def eecTreatyInForce : Date := ⟨1958, 1, 1⟩

/-- Recital 13: "the end of the transitional period", 31 December 1969 (Assumption A2). -/
def transitionalPeriodEnd : Date := ⟨1969, 12, 31⟩

/-- Art. 1 and recital 13: the Treaty entered into force before the Directive was adopted, the
Directive was adopted before the end of the transitional period, and published after it. -/
theorem dates_in_order :
    eecTreatyInForce < adopted ∧ adopted < transitionalPeriodEnd ∧
      transitionalPeriodEnd < published := by
  refine ⟨?_, ?_, ?_⟩
  · show eecTreatyInForce.toDays < adopted.toDays
    decide
  · show adopted.toDays < transitionalPeriodEnd.toDays
    decide
  · show transitionalPeriodEnd.toDays < published.toDays
    decide

/-- Recital 13: the Directive appeared in the Official Journal after the end of the transitional
period by which the Member States had to abolish all measures having equivalent effect. -/
theorem published_after_transitional_end : transitionalPeriodEnd < published :=
  dates_in_order.2.2

/-! ## The EEC Treaty articles named in the Directive and the TFEU -/

/-- The EEC Treaty articles named in the Directive (title, recitals, Arts. 4 and 5). -/
inductive EECArticle where
  /-- Art. 9 EEC, free circulation (Art. 4(1)). -/
  | art9
  /-- Art. 10 EEC, products in free circulation (Art. 4(1)). -/
  | art10
  /-- Art. 12 EEC, customs duties and charges (recital 16). -/
  | art12
  /-- Art. 30 EEC, quantitative restrictions on imports and measures having equivalent effect
  (recital 1). -/
  | art30
  /-- Art. 33(7) EEC, the legal basis (title). -/
  | art33
  /-- Art. 36 EEC, justifications (Art. 5(2)). -/
  | art36
  /-- Art. 37(1) EEC, State monopolies of a commercial character (Art. 5(1)(a)). -/
  | art37
  /-- Art. 44 EEC, minimum prices for agricultural products (Art. 5(1)(b)). -/
  | art44
  /-- Art. 92 EEC, State aid (recital 16). -/
  | art92
  /-- Art. 95 EEC, internal taxation (recital 16). -/
  | art95
  /-- Art. 223 EEC, essential interests of security (Art. 5(2)). -/
  | art223
  deriving DecidableEq, Repr

/-- The TFEU article corresponding to an EEC Treaty article named in the Directive (Assumption
A10); `none` for Arts. 33 and 44 EEC, repealed without successor. Art. 30 EEC is now Art. 34 TFEU
and Art. 36 EEC is still Art. 36 TFEU. -/
def EECArticle.tfeu : EECArticle → Option Nat
  | .art9 => some 28
  | .art10 => some 29
  | .art12 => some 30
  | .art30 => some 34
  | .art33 => none
  | .art36 => some 36
  | .art37 => some 37
  | .art44 => none
  | .art92 => some 107
  | .art95 => some 110
  | .art223 => some 346

/-- Recital 1 and Art. 5(2): the prohibition the Directive implements is Art. 34 TFEU and the
justifications it saves are those of Art. 36 TFEU. -/
theorem tfeu_34_36 : EECArticle.art30.tfeu = some 34 ∧ EECArticle.art36.tfeu = some 36 :=
  ⟨rfl, rfl⟩

/-! ## Measures (recitals 1 and 2) -/

/-- Recitals 1 and 2: the instruments that are "measures" (laws, regulations, administrative
provisions, administrative practices, all instruments issuing from a public authority including
recommendations), and private conduct, which is not (Assumption A11). -/
inductive Source where
  /-- A law. -/
  | law
  /-- A regulation. -/
  | regulation
  /-- An administrative provision. -/
  | administrativeProvision
  /-- Recital 2: a standard and regularly followed procedure of a public authority. -/
  | administrativePractice
  /-- Recital 2: a non-binding instrument of a public authority that causes the addressees to
  pursue a certain conduct. -/
  | recommendation
  /-- Recital 1: any other instrument issuing from a public authority. -/
  | otherPublicInstrument
  /-- Conduct of private parties not attributable to a public authority. -/
  | privateConduct
  deriving DecidableEq, Repr

/-- Recital 1: whether the source is a "measure" for the purpose of Art. 30 et seq. EEC
(Art. 34 TFEU) and of the Directive. -/
def Source.isMeasure : Source → Bool
  | .privateConduct => false
  | _ => true

/-- Title and Art. 2(1): the Directive concerns restrictions on imports (Art. 34 TFEU); export
restrictions (Art. 35 TFEU) are outside it. -/
inductive Direction where
  /-- Imports into the Member State adopting the measure. -/
  | imports
  /-- Exports from that Member State. -/
  | exports
  deriving DecidableEq, Repr

/-! ## Art. 2(3): the examples (a) to (s) -/

/-- Art. 2(3): the measures that "must be taken to include" those listed in points (a) to (s).
Constructors carry the facts on which the point's own condition depends. -/
inductive Point where
  /-- (a) minimum or maximum prices for imported products only. -/
  | importPriceLimits
  /-- (b) less favourable prices for imported than for domestic products. -/
  | lessFavourablePrices
  /-- (c) profit margins or other price components fixed for imported products only, or to
  their detriment. -/
  | importPriceComponents
  /-- (d) preclusion of a price increase corresponding to the costs inherent in importation. -/
  | noPassOnOfImportCosts
  /-- (e) prices fixed solely on the cost price or quality of domestic products; the point
  applies only at "such a level as to create a hindrance to importation". -/
  | domesticBasedPricing (createsHindrance : Bool)
  /-- (f) lowering the value of an imported product or increasing its costs. -/
  | lowerValueOrRaiseCosts
  /-- (g) access to the market conditional on an agent or representative in the importing
  Member State. -/
  | localRepresentative
  /-- (h) conditions of payment for imported products only, or different and more difficult. -/
  | paymentConditions
  /-- (i) guarantees or payments on account for imports only. -/
  | guaranteesOrPaymentsOnAccount
  /-- (j) conditions on shape, size, weight, composition, presentation, identification or
  putting up for imported products only, or different and more difficult. -/
  | productConditions
  /-- (k) hindering the purchase of imported products by private individuals, or encouraging,
  requiring or preferring the purchase of domestic products only. -/
  | purchasePreference
  /-- (l) national facilities or equipment withheld from imported products or reserved to
  domestic ones. -/
  | facilitiesReserved
  /-- (m) publicity prohibited or limited for imported products only, or confined to domestic
  ones. -/
  | publicityRestricted
  /-- (n) stocking prohibited, limited or required for imported products only, or stocking
  facilities confined to domestic ones, or different and more difficult conditions. -/
  | stockingRestricted
  /-- (o) importation subject to reciprocity by one or more Member States. -/
  | reciprocity
  /-- (p) imported products required to conform to rules other than those of the importing
  country. -/
  | foreignRules
  /-- (q) time limits for imported products, with the normal course of the transaction given as
  a window of days (Assumption A6). -/
  | timeLimit (limitDays normalMinDays normalMaxDays : Nat)
  /-- (r) controls on imported products (Assumption A7). -/
  | controls (inherentInCustomsClearance necessaryForEquivalentProtection : Bool)
  /-- (s) names confined to domestic products; the point applies only to names "not indicative
  of origin or source". -/
  | namesReserved (indicativeOfOrigin : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(3): the letter of each point. -/
def Point.letter : Point → Char
  | .importPriceLimits => 'a'
  | .lessFavourablePrices => 'b'
  | .importPriceComponents => 'c'
  | .noPassOnOfImportCosts => 'd'
  | .domesticBasedPricing _ => 'e'
  | .lowerValueOrRaiseCosts => 'f'
  | .localRepresentative => 'g'
  | .paymentConditions => 'h'
  | .guaranteesOrPaymentsOnAccount => 'i'
  | .productConditions => 'j'
  | .purchasePreference => 'k'
  | .facilitiesReserved => 'l'
  | .publicityRestricted => 'm'
  | .stockingRestricted => 'n'
  | .reciprocity => 'o'
  | .foreignRules => 'p'
  | .timeLimit _ _ _ => 'q'
  | .controls _ _ => 'r'
  | .namesReserved _ => 's'

/-- Art. 2(3), point (q): a time limit is insufficient below the normal course of the
transaction or excessive above it (Assumption A6). -/
def timeLimitOutOfLine (limitDays normalMinDays normalMaxDays : Nat) : Bool :=
  limitDays < normalMinDays || normalMaxDays < limitDays

/-- Art. 2(3): whether the condition written into the point is met. Points without a condition
of their own always apply. -/
def Point.applies : Point → Bool
  | .domesticBasedPricing h => h
  | .timeLimit l lo hi => timeLimitOutOfLine l lo hi
  | .controls inherent necessary => !inherent && !necessary
  | .namesReserved origin => !origin
  | _ => true

/-- Art. 2(3): one representative of each point, in the order of the text. -/
def allPoints : List Point :=
  [.importPriceLimits, .lessFavourablePrices, .importPriceComponents, .noPassOnOfImportCosts,
   .domesticBasedPricing true, .lowerValueOrRaiseCosts, .localRepresentative,
   .paymentConditions, .guaranteesOrPaymentsOnAccount, .productConditions,
   .purchasePreference, .facilitiesReserved, .publicityRestricted, .stockingRestricted,
   .reciprocity, .foreignRules, .timeLimit 0 1 1, .controls false false, .namesReserved false]

/-- Art. 2(3): the list runs from (a) to (s), nineteen points, in alphabetical order. -/
theorem allPoints_letters :
    allPoints.map Point.letter =
      ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q',
       'r', 's'] ∧ allPoints.length = 19 := by
  decide

/-- Art. 2(3), point (q): a time limit within the normal course of the transaction is
neither insufficient nor excessive. -/
theorem timeLimit_within {l lo hi : Nat} (h1 : lo ≤ l) (h2 : l ≤ hi) :
    (Point.timeLimit l lo hi).applies = false := by
  simp only [Point.applies, timeLimitOutOfLine, Bool.or_eq_false_iff, decide_eq_false_iff_not]
  omega

/-- Art. 2(3), point (q): shortening an already insufficient time limit keeps it within the
point. -/
theorem timeLimit_shorter {a b lo hi : Nat} (hab : a ≤ b) (hb : b < lo) :
    (Point.timeLimit a lo hi).applies = true := by
  have : a < lo := Nat.lt_of_le_of_lt hab hb
  simp only [Point.applies, timeLimitOutOfLine, Bool.or_eq_true, decide_eq_true_eq]
  exact Or.inl this

/-- Art. 2(3), point (s): a name indicative of origin or source may be reserved to domestic
products under the Directive. -/
theorem names_of_origin_outside : (Point.namesReserved true).applies = false := rfl

/-- Art. 2(3), point (r): controls inherent in the customs clearance procedure are not within the
point. -/
theorem customs_clearance_outside (n : Bool) : (Point.controls true n).applies = false := rfl

/-! ## Exclusions (Art. 5(1)) -/

/-- Art. 5(1): measures to which the Directive does not apply. -/
inductive Exclusion where
  /-- Art. 5(1)(a): measures falling under Art. 37(1) EEC (State monopolies, now Art. 37 TFEU). -/
  | stateMonopoly
  /-- Art. 5(1)(b): measures referred to in Art. 44 EEC (minimum prices). -/
  | art44MinimumPrices
  /-- Art. 5(1)(b): an integral part of a national organisation of an agricultural market,
  excluded only if not yet replaced by a common organisation. -/
  | nationalMarketOrganisation (replacedByCommonOrganisation : Bool)
  deriving DecidableEq, Repr

/-- Art. 5(1): whether the exclusion applies. -/
def Exclusion.applies : Exclusion → Bool
  | .nationalMarketOrganisation replaced => !replaced
  | _ => true

/-! ## The measure -/

/-- A national measure as described by the facts relevant to Arts. 2, 3 and 5. -/
structure Measure where
  /-- Recitals 1 and 2: the kind of instrument. -/
  source : Source := .law
  /-- Title and Art. 2(1): imports or exports. -/
  direction : Direction := .imports
  /-- Arts. 2(1) and 3: applicable equally to domestic and imported products (Assumption A4). -/
  equallyApplicable : Bool := false
  /-- Art. 2(1): hinders imports which could otherwise take place, including by making
  importation more difficult or costly than the disposal of domestic production. -/
  hindersImports : Bool := false
  /-- Art. 2(2): a condition required in respect of imported products only. -/
  conditionImportedOnly : Bool := false
  /-- Art. 2(2): a condition differing from that for domestic products and more difficult to
  satisfy. -/
  conditionDifferentHarder : Bool := false
  /-- Art. 2(2) and recital 3: the condition is a formality. -/
  conditionIsFormality : Bool := false
  /-- Art. 2(2): the measure favours domestic products or grants them a preference. -/
  favoursDomestic : Bool := false
  /-- Art. 2(2): the preference is an aid (Art. 92 EEC, now Art. 107 TFEU). -/
  preferenceIsAid : Bool := false
  /-- Art. 2(3): the points of the list that describe the measure. -/
  points : List Point := []
  /-- Art. 3: the measure governs the marketing of products (shape, size, weight, composition,
  presentation, identification, putting up or otherwise). -/
  governsMarketing : Bool := false
  /-- Art. 3, first indent: the restrictive effects are out of proportion to the purpose. -/
  outOfProportion : Bool := false
  /-- Art. 3, second indent: the same objective can be attained by other means less of a
  hindrance to trade. -/
  lessRestrictiveMeans : Bool := false
  /-- Art. 3, first paragraph: any other excess of the restrictive effect over the effects
  intrinsic to trade rules (Assumption A8). -/
  otherExcess : Bool := false
  /-- Art. 5(1): an exclusion invoked for the measure. -/
  exclusion : Option Exclusion := none
  deriving Repr

/-- Art. 2(2): a condition other than a formality, or a preference other than an aid. -/
def art2_2 (m : Measure) : Bool :=
  ((m.conditionImportedOnly || m.conditionDifferentHarder) && !m.conditionIsFormality) ||
    (m.favoursDomestic && !m.preferenceIsAid)

/-- Art. 2(3): at least one listed point whose own condition is met (Assumption A5). -/
def art2_3 (m : Measure) : Bool := m.points.any Point.applies

/-- Art. 2: a measure other than one applicable equally to domestic and imported products that
falls under Art. 2(1), (2) or (3). -/
def art2Covers (m : Measure) : Bool :=
  !m.equallyApplicable && (m.hindersImports || art2_2 m || art2_3 m)

/-- Art. 3: the restrictive effect exceeds the effects intrinsic to trade rules, in particular in
the two indented cases. -/
def art3Exceeds (m : Measure) : Bool :=
  m.outOfProportion || m.lessRestrictiveMeans || m.otherExcess

/-- Art. 3: an equally applicable measure governing marketing whose restrictive effect exceeds
the effects intrinsic to trade rules. -/
def art3Covers (m : Measure) : Bool :=
  m.equallyApplicable && m.governsMarketing && art3Exceeds m

/-- Arts. 2, 3 and 5(1): the result of applying the Directive to a measure. -/
inductive Outcome where
  /-- Recitals 1 and 2: not a measure of a public authority. -/
  | notAMeasure
  /-- Title: a restriction on exports, outside the Directive (Art. 35 TFEU). -/
  | exportsOnly
  /-- Art. 5(1): an excluded measure. -/
  | excluded (e : Exclusion)
  /-- Art. 2: a distinctly applicable measure having equivalent effect. -/
  | art2
  /-- Art. 3: an equally applicable measure having equivalent effect. -/
  | art3
  /-- Neither Art. 2 nor Art. 3. -/
  | notCovered
  deriving DecidableEq, Repr

/-- Arts. 2 and 3: the substantive test, once the measure is within the Directive's field. -/
def classifyCore (m : Measure) : Outcome :=
  if art2Covers m then .art2 else if art3Covers m then .art3 else .notCovered

/-- Recitals 1 and 2, title and Art. 5(1): the preliminary checks, which depend only on the kind
of instrument, the direction of trade and the exclusions; `none` when the measure is within the
Directive's field and Arts. 2 and 3 decide. -/
def preCheck (m : Measure) : Option Outcome :=
  if m.source.isMeasure = false then some .notAMeasure
  else if m.direction = .exports then some .exportsOnly
  else match m.exclusion with
    | some e => if e.applies then some (.excluded e) else none
    | none => none

/-- Arts. 2, 3 and 5(1), with recitals 1 and 2 and the title: whether the Directive covers the
measure, and under which article. -/
def classify (m : Measure) : Outcome :=
  match preCheck m with
  | some o => o
  | none => classifyCore m

/-- Arts. 2 and 3: the outcomes under which the Directive covers the measure. -/
def Outcome.isCovered : Outcome → Bool
  | .art2 => true
  | .art3 => true
  | _ => false

/-- Arts. 2 and 3: the measure is covered by the Directive. -/
def covered (m : Measure) : Bool := (classify m).isCovered

/-! ## Properties of the classification -/

/-- Helper for Arts. 2, 3 and 5(1): the preliminary checks never yield a covered outcome. -/
theorem preCheck_not_covered {m : Measure} {o : Outcome} (h : preCheck m = some o) :
    o.isCovered = false := by
  unfold preCheck at h
  split at h
  · cases h; rfl
  · split at h
    · cases h; rfl
    · split at h
      · split at h
        · cases h; rfl
        · cases h
      · cases h

/-- Helper for Arts. 2 and 3: a covered measure passed the preliminary checks and is covered by
the substantive test. -/
theorem covered_core {m : Measure} (h : covered m = true) :
    preCheck m = none ∧ (classifyCore m).isCovered = true := by
  unfold covered classify at h
  cases hp : preCheck m with
  | none => simp only [hp] at h; exact ⟨rfl, h⟩
  | some o => simp only [hp] at h; rw [preCheck_not_covered hp] at h; cases h

/-- Helper for Arts. 2 and 3: the substantive test covers the measure under Art. 2 or Art. 3. -/
theorem core_isCovered (m : Measure) :
    (classifyCore m).isCovered = (art2Covers m || art3Covers m) := by
  unfold classifyCore
  cases art2Covers m <;> cases art3Covers m <;> rfl

/-- Helper for Arts. 2 and 3: a covered outcome comes from the substantive test. -/
theorem classify_core {m : Measure} {o : Outcome} (h : classify m = o)
    (ho : o.isCovered = true) : classifyCore m = o := by
  unfold classify at h
  cases hp : preCheck m with
  | none => simp only [hp] at h; exact h
  | some o' =>
    simp only [hp] at h
    subst h
    rw [preCheck_not_covered hp] at ho
    cases ho

/-- Art. 2(1): only measures other than those applicable equally to domestic and imported
products fall under Art. 2. -/
theorem art2_distinct {m : Measure} (h : classify m = .art2) : m.equallyApplicable = false := by
  have hc := classify_core h rfl
  unfold classifyCore at hc
  cases he : m.equallyApplicable with
  | false => rfl
  | true =>
    have h2 : art2Covers m = false := by simp [art2Covers, he]
    simp only [h2] at hc
    cases h3 : art3Covers m <;> simp [h3] at hc

/-- Art. 3: only equally applicable measures fall under Art. 3. -/
theorem art3_equal {m : Measure} (h : classify m = .art3) : m.equallyApplicable = true := by
  have hc := classify_core h rfl
  unfold classifyCore at hc
  cases h2 : art2Covers m with
  | true => simp [h2] at hc
  | false =>
    cases h3 : art3Covers m with
    | true =>
      simp only [art3Covers, Bool.and_eq_true] at h3
      exact h3.1.1
    | false => simp [h2, h3] at hc

/-- Art. 3: an equally applicable measure is covered only if its restrictive effect exceeds the
effects intrinsic to trade rules (Case 145/88 Torfaen, operative part). -/
theorem art3_requires_excess {m : Measure} (he : m.equallyApplicable = true)
    (hx : art3Exceeds m = false) : covered m = false := by
  have h2 : art2Covers m = false := by simp [art2Covers, he]
  have h3 : art3Covers m = false := by simp [art3Covers, hx]
  cases hc : covered m with
  | false => rfl
  | true =>
    have := (covered_core hc).2
    rw [core_isCovered, h2, h3] at this
    cases this

/-- Art. 2(3): a listed point whose condition is met is enough for Art. 2, for a distinctly
applicable measure on imports that is not excluded (Assumption A5). -/
theorem point_sufficient {m : Measure} {p : Point} (hs : m.source.isMeasure = true)
    (hd : m.direction = .imports) (hx : m.exclusion = none) (he : m.equallyApplicable = false)
    (hp : p ∈ m.points) (ha : p.applies = true) : classify m = .art2 := by
  have h3 : art2_3 m = true := List.any_eq_true.mpr ⟨p, hp, ha⟩
  have h2 : art2Covers m = true := by simp [art2Covers, he, h3]
  have hpre : preCheck m = none := by simp [preCheck, hs, hd, hx]
  simp [classify, hpre, classifyCore, h2]

/-- Art. 5(1): an applicable exclusion takes the measure outside the Directive, whatever its
effects. -/
theorem excluded_not_covered {m : Measure} {e : Exclusion} (hx : m.exclusion = some e)
    (ha : e.applies = true) : covered m = false := by
  cases hc : covered m with
  | false => rfl
  | true =>
    have hp := (covered_core hc).1
    unfold preCheck at hp
    split at hp
    · cases hp
    · split at hp
      · cases hp
      · simp only [hx, ha, ↓reduceIte] at hp
        cases hp

/-- Title and Art. 2(1): a restriction on exports (Art. 35 TFEU) is not covered. -/
theorem exports_not_covered {m : Measure} (hd : m.direction = .exports) : covered m = false := by
  cases hc : covered m with
  | false => rfl
  | true =>
    have hp := (covered_core hc).1
    unfold preCheck at hp
    split at hp
    · cases hp
    · simp at hp

/-- Recitals 1 and 2: private conduct is not covered. -/
theorem private_not_covered {m : Measure} (hs : m.source = .privateConduct) :
    covered m = false := by
  simp [covered, classify, preCheck, hs, Source.isMeasure, Outcome.isCovered]

/-- Art. 3: a disproportionate effect is enough; adding it never takes a measure out of the
Directive (monotonicity). -/
theorem covered_mono_outOfProportion {m : Measure} (h : covered m = true) :
    covered { m with outOfProportion := true } = true := by
  obtain ⟨hp, hc⟩ := covered_core h
  have hp' : preCheck { m with outOfProportion := true } = none := hp
  have hc' : (classifyCore { m with outOfProportion := true }).isCovered = true := by
    rw [core_isCovered] at hc ⊢
    have e2 : art2Covers { m with outOfProportion := true } = art2Covers m := rfl
    rw [e2]
    cases h2 : art2Covers m with
    | true => rfl
    | false =>
      rw [h2] at hc
      simp only [art3Covers, art3Exceeds, Bool.false_or, Bool.and_eq_true] at hc ⊢
      exact ⟨hc.1, by simp⟩
  unfold covered classify
  simp only [hp']
  exact hc'


/-! ## Art. 2(2): formalities and aids -/

/-- Art. 2(2) and recital 3: a measure whose only feature is a formality required for imported
products only is not covered. -/
def formalityOnly : Measure :=
  { conditionImportedOnly := true, conditionIsFormality := true }

/-- Art. 2(2) and recital 3: a formality alone is outside the Directive. -/
theorem formality_not_covered : covered formalityOnly = false := by decide

/-- Art. 2(2) and recital 16: a preference for domestic products that is an aid (Art. 107 TFEU)
is outside the Directive. -/
theorem aid_not_covered :
    covered { favoursDomestic := true, preferenceIsAid := true } = false := by decide

/-- Art. 3: counterexample to "every equally applicable marketing rule that restricts trade is
covered": a proportionate rule with no less restrictive alternative is not. -/
theorem proportionate_rule_not_covered :
    covered { equallyApplicable := true, governsMarketing := true, hindersImports := true } =
      false := by decide

/-- Non-vacuity of Art. 2: a requirement of a local representative (point (g)) is covered. -/
theorem art2_witness : classify { points := [.localRepresentative] } = .art2 := by decide

/-- Non-vacuity of Art. 3: a disproportionate packaging rule applicable to all products is
covered. -/
theorem art3_witness :
    classify { equallyApplicable := true, governsMarketing := true, outOfProportion := true } =
      .art3 := by decide

/-! ## Arts. 1, 4 and 5(2): the duty to abolish -/

/-- Arts. 1, 4(1) and 5(2): the facts on the measure's history, the products concerned and any
justification. -/
structure Context where
  /-- Art. 1: date on which the measure was introduced. -/
  introducedOn : Date
  /-- Art. 1: the measure had been repealed by the entry into force of the Treaty. -/
  repealedBeforeTreaty : Bool := false
  /-- Art. 4(1): the products must be allowed to enjoy free movement under Arts. 9 and 10 EEC
  (Arts. 28 and 29 TFEU): originating in a Member State or in free circulation there. -/
  freeMovementProducts : Bool := true
  /-- Art. 5(2): justified under Art. 36 EEC (Art. 36 TFEU), assessed outside this module. -/
  justifiedArt36 : Bool := false
  /-- Art. 5(2): justified under Art. 223 EEC (Art. 346 TFEU). -/
  justifiedArt223 : Bool := false
  deriving Repr

/-- Art. 1: the measure was operative at the date of entry into force of the EEC Treaty
(Assumptions A1 and A3). -/
def operativeAtTreatyEntry (c : Context) : Bool :=
  decide (c.introducedOn ≤ eecTreatyInForce) && !c.repealedBeforeTreaty

/-- Arts. 1, 4(1) and 5(2): the Member State must abolish the measure under the Directive
(Assumption A9). -/
def mustAbolish (m : Measure) (c : Context) : Bool :=
  covered m && operativeAtTreatyEntry c && c.freeMovementProducts && !c.justifiedArt36 &&
    !c.justifiedArt223

/-- Art. 1: a measure introduced after the entry into force of the EEC Treaty is outside the
Directive's duty to abolish (it remains subject to Art. 34 TFEU itself). -/
theorem later_measure_outside (m : Measure) (c : Context) (h : eecTreatyInForce < c.introducedOn) :
    mustAbolish m c = false := by
  have h1 : ¬ (c.introducedOn ≤ eecTreatyInForce) := by
    intro h2
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h2)
  simp [mustAbolish, operativeAtTreatyEntry, h1]

/-- Art. 5(2): a measure justified under Art. 36 TFEU need not be abolished. -/
theorem justified_not_abolished (m : Measure) (c : Context) (h : c.justifiedArt36 = true) :
    mustAbolish m c = false := by
  simp [mustAbolish, h]

/-- Arts. 1 and 4(1): the duty to abolish implies that the Directive covers the measure. -/
theorem mustAbolish_covered {m : Measure} {c : Context} (h : mustAbolish m c = true) :
    covered m = true := by
  simp only [mustAbolish, Bool.and_eq_true] at h
  exact h.1.1.1.1

/-- Non-vacuity of Art. 4(1): a 1955 rule reserving a public facility to domestic products must
be abolished. -/
theorem mustAbolish_witness :
    mustAbolish { points := [.facilitiesReserved] } { introducedOn := ⟨1955, 6, 1⟩ } := by
  decide

/-- Art. 4(2): the Member State informed the Commission of the measures it took. -/
structure Report where
  /-- Art. 4(2): measures taken pursuant to the Directive. -/
  measuresTaken : Nat
  /-- Art. 4(2): the Commission was informed of them. -/
  commissionInformed : Bool
  deriving Repr

/-- Art. 4(2): the duty to inform arises only if measures were taken. -/
def Report.compliant (r : Report) : Bool :=
  r.measuresTaken == 0 || r.commissionInformed

/-- Art. 6: the addressees of the Directive. -/
inductive Addressee where
  /-- Art. 6: the Member States. -/
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 6: "This Directive is addressed to the Member States." -/
def addressees : List Addressee := [.memberStates]

end EuLaw.InternalMarket.MEQR
