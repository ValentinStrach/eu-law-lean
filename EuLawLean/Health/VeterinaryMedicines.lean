import EuLawLean.Health.Protection
import EuLawLean.Health.Authorisation

/-!
# Veterinary Medicinal Products Regulation (EU) 2019/6

Regulation (EU) 2019/6 of the European Parliament and of the Council of 11 December 2018 on
veterinary medicinal products and repealing Directive 2001/82/EC (OJ L 4, 7.1.2019, p. 43),
ELI http://data.europa.eu/eli/reg/2019/6/oj.

Version used: consolidated text 02019R0006-20220128. CELLAR records two amending acts:
Commission Delegated Regulation (EU) 2021/805 (replacing Annex II, included in the consolidated
text) and Commission Delegated Regulation (EU) 2023/183 of 23 November 2022, read on CELLAR in
this run: it only amends Annex II (good laboratory practice for pre-clinical safety studies) and
changes none of the Articles modelled here. Pending proposals were not checked against their
text; none is modelled.

## Checked figures and rules
* Art. 2(1), (5), (7): scope: industrially prepared products intended to be placed on the
  market; Arts. 5 to 54 do not apply to homeopathic products registered under Art. 86;
  exclusions (non-industrial cell or tissue products, radio-active isotopes, feed additives,
  research and development, medicated feed and intermediate products).
* Art. 4(29)(b): a product for species other than cattle, sheep for meat production, pigs,
  chickens, dogs and cats is a limited-market product.
* Art. 5(1): placing on the market only with a marketing authorisation granted under
  Art. 44, 47, 49, 52, 53 or 54. Art. 5(2): valid for an unlimited period. Art. 5(4): applicant
  and holder established in the Union. Art. 5(5): for food-producing species, the
  pharmacologically active substance must be allowed under Regulation (EC) No 470/2009.
  Art. 5(6): exemptions for products for animals kept exclusively as pets (aquarium or pond
  animals, ornamental fish, cage birds, homing pigeons, terrarium animals, small rodents,
  ferrets and rabbits), if not subject to prescription and with measures against other use.
* Arts. 23 and 24: limited-market authorisation; Art. 24(1): valid for five years; Art. 24(3):
  re-examination application at least six months before expiry; Art. 24(4): valid until the
  decision; Art. 24(5): extension by additional periods of five years.
* Art. 38(1)(a): reference to protected documentation once the protection period has elapsed
  or is due to elapse in less than two years, or (b) with a letter of access.
* Art. 39(1): protection periods: (a) 10 years for cattle, sheep for meat production, pigs,
  chickens, dogs and cats; (b) 14 years for antimicrobial products for those species with an
  antimicrobial active substance not authorised in the Union at submission; (c) 18 years for
  bees; (d) 14 years for other species. Art. 39(2): from the grant of the authorisation.
* Art. 40(1): one more year per additional species of Art. 39(1)(a) or (b) (first authorisation
  or variation submitted at least three years before expiry of the protection period).
  Art. 40(2): four more years for more than one species of point (d), or a variation extending
  to a species not in point (a), same three-year condition. Art. 40(3): at most 18 years.
  Art. 40(4): five years for maximum residue limit data. Art. 40(5): four years for the data of
  a variation reducing resistance or improving the benefit-risk balance.
* Art. 42(2), (3), (4): mandatory centralised scope (biotechnology, performance enhancers, new
  active substance, engineered allogeneic tissues or cells, novel therapy; points (d) and (e)
  not for products consisting exclusively of blood components); optional centralised route if
  no other authorisation has been granted in the Union.
* Art. 44(2), (3), (8): Agency opinion within 210 days (extension of at most 90 days; 150 days
  if accelerated); Commission draft decision within 15 days of receipt of the opinion.
  Art. 45(1), (2): grounds for re-examination within 60 days; re-examination within 90 days.
* Art. 46(2): no national authorisation in the mandatory centralised scope, or where a national
  authorisation has been granted or an application is pending in another Member State.
  Art. 47(1): national procedure within 210 days.
* Art. 48(2): no decentralised authorisation where a national authorisation has been granted,
  an application is pending, or the product is in the Art. 42(2) scope. Art. 49(4), (5), (7):
  assessment report in 120 days, objections in 90 days, grant within 30 days.
* Art. 52(3): mutual recognition at least six months after the national authorisation;
  Art. 52(5), (6), (8): 90 days, 90 days, 30 days.
* Art. 53(1) to (3): subsequent recognition after a decentralised or mutual recognition
  procedure; 60 days and 60 days.
* Art. 54(2), (6), (7): review procedure: 90 days to seek agreement, report to the Commission at
  the latest 90 days after the objection, draft decision within 30 days.
* Art. 107(1) to (5), (7): antimicrobials not applied routinely or to compensate for poor
  hygiene, husbandry, care or management; not for growth promotion or yield; prophylaxis only in
  exceptional cases for an individual animal or a restricted number of animals, with a very high
  risk of infection and likely severe consequences, and antibiotics for prophylaxis for an
  individual animal only; metaphylaxis only with a high risk of spread and no appropriate
  alternative; designated antimicrobials (Art. 37(5)) never under Arts. 112 to 114; national
  restrictions.
* Arts. 112(1), (2), 113(1), (2), 114(1), (2), (4): the cascade, in order, for non-food-producing
  species, food-producing terrestrial species and food-producing aquatic species; third-country
  products last and never for immunological products.
* Art. 115(1), (2): withdrawal periods under Arts. 113 and 114 when the SPC sets none for the
  species: meat and offal at least 1.5 times the longest SPC period for meat, 28 days if not
  authorised for food-producing animals, one day for a zero period used in a different
  taxonomic family; milk at least 1.5 times, seven days, one day for a zero period; eggs at least
  1.5 times, 10 days; aquatic species at least 1.5 times the longest aquatic period in
  degree-days, 50 times the longest food-producing period in days capped at 500 degree-days,
  500 degree-days if not authorised for food-producing species, 25 degree-days if the highest
  period is zero; fractions of days rounded up. Art. 115(4): bees case by case. Art. 115(5):
  six months for listed substances for equine species.
* Art. 160: entry into force on the twentieth day after publication (OJ L 4, 7.1.2019), so
  27 January 2019; applies from 28 January 2022.

## Assumptions
* Art. 39(1): for a first authorisation covering species of different points, the longest
  period of any target species applies (e.g. cattle and goats: 14 years). Dairy sheep are
  "other species" (only sheep for meat production are in point (a)).
* Art. 40(1), (2): the three-year condition is checked against the expiry of the Art. 39 period
  (as the text says, "the protection period laid down in point (a) or (b)" or "(d)"), not the
  prolonged one; a species already covered gives no prolongation; the four years of Art. 40(2)
  are added per qualifying event, the 18-year cap of Art. 40(3) then applies.
* Art. 38(1)(a): "due to elapse in less than two years" is read as: protection ends strictly
  before the application date plus 24 months.
* Art. 44(2): the 90-day extension is applied only to the standard 210-day limit.
* Art. 46(2): "a national marketing authorisation has been granted" is an input covering any
  Member State; the pending national application is an input for another Member State.
* Art. 107(3): "a restricted number of animals" is an input (Boolean), not a figure.
* Art. 115(1): only the case where the SPC sets no withdrawal period for the species treated
  is modelled. SPC periods for meat, milk and eggs are given in hours (milk periods are often
  set in hours); 1.5 times the period is converted to days and rounded up (Art. 115(2)). When
  several points apply, the withdrawal period is at least the largest of their figures, since
  each point is a floor ("shall not be less than").
* Art. 115(1)(d): the longest aquatic SPC period is in degree-days; the longest food-producing
  period for point (ii) is in whole days; 1.5 times degree-days is rounded up.
* Arts. 112 to 114: availability of each cascade step is an input; for aquatic species points
  (b) and (c) cover the Art. 114(3) list or, until it is established, Art. 114(2).
-/

namespace EuLaw.Health.VeterinaryMedicines

open EuLaw.Time EuLaw.Health

/-- Art. 160, second paragraph: the Regulation applies from 28 January 2022. -/
def appliesFrom : Date := ⟨2022, 1, 28⟩

/-- Art. 160, first paragraph: publication in OJ L 4 of 7 January 2019. -/
def published : Date := ⟨2019, 1, 7⟩

/-- Art. 160, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2019, 1, 27⟩

/-- Art. 160: the twentieth day after publication, and application three years later. -/
theorem inForce_eq : published.addDays 20 = inForce ∧ inForce < appliesFrom := by decide

/-! ## Scope (Art. 2) -/

/-- Art. 2(7): products to which the Regulation does not apply. -/
inductive Exclusion where
  /-- Art. 2(7)(a): autologous or allogeneic cells or tissues not industrially processed. -/
  | nonIndustrialCells
  /-- Art. 2(7)(b): products based on radio-active isotopes. -/
  | radioactiveIsotopes
  /-- Art. 2(7)(c): feed additives under Regulation (EC) No 1831/2003. -/
  | feedAdditive
  /-- Art. 2(7)(d): products intended for research and development. -/
  | researchAndDevelopment
  /-- Art. 2(7)(e): medicated feed and intermediate products under Regulation (EU) 2019/4. -/
  | medicatedFeed
  deriving DecidableEq, Repr

/-- Art. 2(1), (7): facts deciding whether a product is within the Regulation. -/
structure ScopeFacts where
  /-- Art. 2(1): prepared industrially or by a method involving an industrial process. -/
  industrial : Bool
  /-- Art. 2(1): intended to be placed on the market. -/
  forMarket : Bool
  /-- Art. 2(7): an exclusion that applies, if any. -/
  excluded : Option Exclusion := none
  deriving Repr

/-- Art. 2(1), (7): the product is within the scope of the Regulation. -/
def inScope (s : ScopeFacts) : Bool := s.industrial && s.forMarket && s.excluded.isNone

/-! ## Species and limited markets -/

/-- Target species, as grouped by Art. 39(1) and Art. 4(29)(b). -/
inductive Species where
  /-- Art. 39(1)(a): cattle. -/
  | cattle
  /-- Art. 39(1)(a): sheep for meat production. -/
  | sheepForMeat
  /-- Art. 39(1)(a): pigs. -/
  | pig
  /-- Art. 39(1)(a): chickens. -/
  | chicken
  /-- Art. 39(1)(a): dogs. -/
  | dog
  /-- Art. 39(1)(a): cats. -/
  | cat
  /-- Art. 39(1)(c): bees. -/
  | bee
  /-- Art. 39(1)(d): any other species (dairy sheep, goats, horses, fish, ...), by an id. -/
  | other (id : Nat)
  deriving DecidableEq, Repr

/-- Art. 39(1)(a) and Art. 4(29)(b): the six major species. -/
def Species.isMajor : Species → Bool
  | .cattle | .sheepForMeat | .pig | .chicken | .dog | .cat => true
  | _ => false

/-- Art. 4(29)(b): a product for a species other than the major ones is for a limited market
    (point (a), rare diseases or limited areas, is an input). -/
def limitedMarket (species : List Species) (rareOrLocalDisease : Bool) : Bool :=
  rareOrLocalDisease || species.any (fun s => !s.isMajor)

/-! ## Marketing authorisation (Art. 5) -/

/-- Art. 5(1), (4), (5): facts on a product and its applicant or holder. -/
structure MAFacts where
  /-- Art. 5(1): a marketing authorisation under Art. 44, 47, 49, 52, 53 or 54. -/
  authorised : Bool
  /-- Art. 5(4): applicant or holder established in the Union. -/
  establishedInUnion : Bool
  /-- Art. 5(5): intended for one or more food-producing species. -/
  foodProducing : Bool
  /-- Art. 5(5): the pharmacologically active substance is allowed under Reg 470/2009. -/
  substanceAllowed : Bool
  /-- Art. 2(5): a homeopathic product registered under Art. 86 (Arts. 5 to 54 do not apply). -/
  registeredHomeopathic : Bool := false
  deriving Repr

/-- Art. 5(4), (5): an authorisation may be granted. -/
def grantable (f : MAFacts) : Bool :=
  f.establishedInUnion && (!f.foodProducing || f.substanceAllowed)

/-- Art. 5(1), (4) and Art. 2(5): the product may be placed on the market. -/
def mayPlaceOnMarket (f : MAFacts) : Bool :=
  f.registeredHomeopathic || (f.authorised && f.establishedInUnion)

/-- Art. 5(6): pet species for which Member States may allow exemptions from Art. 5. -/
inductive PetSpecies where
  | aquariumOrPond | ornamentalFish | cageBird | homingPigeon | terrarium | smallRodent
  | ferret | rabbit
  deriving DecidableEq, Repr

/-- Art. 5(6): a Member State may exempt a product for exclusively-pet animals of the listed
    kinds, if it is not subject to veterinary prescription and measures against other use are in
    place. -/
def petExemptionPossible (exclusivelyPets prescription measuresInPlace : Bool) : Bool :=
  exclusivelyPets && !prescription && measuresInPlace

/-! ## Validity (Arts. 5(2), 24) -/

/-- Art. 5(2) and Art. 24(1): kinds of marketing authorisation for validity purposes. -/
inductive Validity where
  /-- Art. 5(2): valid for an unlimited period. -/
  | unlimited
  /-- Arts. 23, 24(1): limited-market authorisation, valid for five years at a time. -/
  | limitedMarket
  deriving DecidableEq, Repr

/-- Art. 5(2), Art. 24(1), (5): expiry after `extensions` five-year extensions (`none`:
    unlimited). -/
def expiry (granted : Date) (extensions : Nat) : Validity → Option Date
  | .unlimited => none
  | .limitedMarket => some (granted.addMonths (60 * (extensions + 1)))

/-- Art. 24(3): the re-examination application is made at least six months before expiry. -/
def reexaminationInTime (submitted expiryDate : Date) : Bool :=
  decide (submitted.addMonths 6 ≤ expiryDate)

/-- Art. 24(1), (4): a limited-market authorisation is valid on `d` before its expiry, or later
    while an application for re-examination submitted before expiry awaits a decision. -/
def limitedValidOn (granted : Date) (extensions : Nat) (pendingApplication : Option Date)
    (d : Date) : Bool :=
  let e := granted.addMonths (60 * (extensions + 1))
  decide (d < e) || (match pendingApplication with
    | some s => decide (s < e)
    | none => false)

/-- Art. 5(2): an ordinary veterinary authorisation never expires, whereas under the human code
    (Dir 2001/83 Art. 24(1), modelled in `Authorisation`) an authorisation not renewed expires
    after five years. -/
theorem vet_unlimited_vs_human (g : Date) :
    expiry g 0 .unlimited = none ∧
    (Authorisation.MA.expiry { granted := g, regime := .old }).1 = some (g.addMonths 60) :=
  ⟨rfl, rfl⟩

/-- Art. 24(5): each extension pushes expiry back by five years. -/
theorem limited_extension (g : Date) (n : Nat) :
    expiry g n .limitedMarket = some (g.addMonths (60 * n + 60)) := by
  simp [expiry, Nat.mul_add]

/-! ## Protection of technical documentation (Arts. 38 to 40) -/

/-- Art. 39(1): protection years for a product with a given target species; `newAntimicrobial`
    marks an antimicrobial active substance not authorised in the Union at submission (point
    (b)). -/
def speciesYears (newAntimicrobial : Bool) : Species → Nat
  | .bee => 18
  | s => if s.isMajor then (if newAntimicrobial then 14 else 10) else 14

/-- Art. 39(1): the Art. 39 period of a first authorisation, the longest of its target species
    (see Assumptions). -/
def baseYears (newAntimicrobial : Bool) : List Species → Nat
  | [] => 0
  | s :: t => max (speciesYears newAntimicrobial s) (baseYears newAntimicrobial t)

/-- Facts of a reference product deciding the protection of its technical documentation
    (Arts. 39 and 40). -/
structure Dossier where
  /-- Art. 39(2): date the marketing authorisation was granted. -/
  granted : Date
  /-- Art. 40(1), (2): target species of the first authorisation. -/
  species : List Species
  /-- Art. 39(1)(b): antimicrobial with an active substance new to the Union. -/
  newAntimicrobial : Bool := false
  /-- Art. 40(1), (2): approved Art. 67 variations adding a species, with the date the
      variation application was submitted. -/
  variations : List (Species × Date) := []
  deriving Repr

/-- Art. 39(1): the Art. 39 period of the dossier. -/
def Dossier.base (d : Dossier) : Nat := baseYears d.newAntimicrobial d.species

/-- Art. 40(1), (2): expiry of the Art. 39 period, against which the three-year condition is
    checked. -/
def Dossier.baseEnd (d : Dossier) : Date := d.granted.addMonths (12 * d.base)

/-- Art. 40(1), (2): prolongation from the first authorisation: one year per additional major
    species, four years if more than one point (d) species. -/
def Dossier.firstExtra (d : Dossier) : Nat :=
  let sp := d.species.eraseDups
  let major := (sp.filter Species.isMajor).length
  let other := (sp.filter (fun s => !s.isMajor && s != .bee)).length
  (major - 1) + (if 2 ≤ other then 4 else 0)

/-- Art. 40(1), (2): prolongation from variations adding a species not yet covered, submitted at
    least three years before the end of the Art. 39 period: one year for a major species, four
    years for another species. -/
def variationExtra (baseEnd : Date) : List Species → List (Species × Date) → Nat
  | _, [] => 0
  | seen, (s, sub) :: rest =>
    if s ∈ seen then variationExtra baseEnd seen rest
    else
      (if decide (sub.addMonths 36 ≤ baseEnd) then (if s.isMajor then 1 else 4) else 0) +
        variationExtra baseEnd (s :: seen) rest

/-- Art. 40(3): total protection in years, capped at 18. -/
def Dossier.totalYears (d : Dossier) : Nat :=
  min 18 (d.base + d.firstExtra + variationExtra d.baseEnd d.species d.variations)

/-- Art. 39(2), Art. 40: end of the protection of technical documentation. -/
def Dossier.protectionEnd (d : Dossier) : Date := d.granted.addMonths (12 * d.totalYears)

/-- Art. 38(1): another applicant may refer to the documentation on `application` if protection
    has elapsed or is due to elapse in less than two years, or with a letter of access. -/
def mayRefer (d : Dossier) (application : Date) (letterOfAccess : Bool) : Bool :=
  letterOfAccess || decide (d.protectionEnd < application.addMonths 24)

/-- Art. 40(4): end of the five-year protection of maximum residue limit data. -/
def mrlDataEnd (granted : Date) : Date := granted.addMonths 60

/-- Art. 40(5): end of the four-year protection of data of a variation reducing resistance or
    improving the benefit-risk balance. -/
def variationDataEnd (approved : Date) : Date := approved.addMonths 48

/-- Art. 39(1): the ordering of the periods: (a) 10 < (b) 14 = (d) 14 < (c) 18. -/
theorem protection_ordering (n : Nat) :
    speciesYears false .cattle = 10 ∧ speciesYears true .cattle = 14 ∧
    speciesYears false (.other n) = 14 ∧ speciesYears true (.other n) = 14 ∧
    speciesYears false .bee = 18 ∧
    speciesYears false .cattle < speciesYears true .cattle ∧
    speciesYears true .cattle < speciesYears false .bee := by
  simp [speciesYears, Species.isMajor]

/-- Art. 39(1): every period is between 10 and 18 years. -/
theorem speciesYears_bounds (b : Bool) (s : Species) :
    10 ≤ speciesYears b s ∧ speciesYears b s ≤ 18 := by
  cases s <;> cases b <;> simp [speciesYears, Species.isMajor]

/-- Art. 39(1)(b): a new antimicrobial never shortens protection. -/
theorem antimicrobial_mono (s : Species) : speciesYears false s ≤ speciesYears true s := by
  cases s <;> simp [speciesYears, Species.isMajor]

/-- Helper for Art. 40(3): the Art. 39 period is at most 18 years. -/
theorem baseYears_le (b : Bool) (l : List Species) : baseYears b l ≤ 18 := by
  induction l with
  | nil => simp [baseYears]
  | cons s t ih => exact Nat.max_le.mpr ⟨(speciesYears_bounds b s).2, ih⟩

/-- Art. 40(3): protection never exceeds 18 years. -/
theorem totalYears_le (d : Dossier) : d.totalYears ≤ 18 := Nat.min_le_left _ _

/-- Arts. 39 and 40(3): prolongations never shorten the Art. 39 period. -/
theorem base_le_totalYears (d : Dossier) : d.base ≤ d.totalYears := by
  have h := baseYears_le d.newAntimicrobial d.species
  unfold Dossier.totalYears Dossier.base at *
  exact Nat.le_min.mpr ⟨h, by omega⟩

/-- Art. 39(1)(c), Art. 40(3): a product for bees cannot be prolonged beyond its 18 years. -/
theorem bees_eighteen (g : Date) (v : List (Species × Date)) :
    ({ granted := g, species := [.bee], variations := v } : Dossier).totalYears = 18 := by
  have h : ({ granted := g, species := [.bee], variations := v } : Dossier).base = 18 := rfl
  unfold Dossier.totalYears
  rw [h]
  omega

/-- Art. 39(1)(a): a single major species without prolongation gives exactly 10 years. -/
theorem cattle_ten (g : Date) :
    ({ granted := g, species := [.cattle] } : Dossier).totalYears = 10 := rfl

/-- Art. 38(1)(b): a letter of access allows reference at any time. -/
theorem letter_of_access (d : Dossier) (a : Date) : mayRefer d a true = true := rfl

/-- Art. 38(1)(a): once reference is allowed without a letter of access, it stays allowed for
    later application dates. -/
theorem mayRefer_mono (d : Dossier) {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (hr : mayRefer d a false = true) : mayRefer d b false = true := by
  simp only [mayRefer, Bool.false_or, decide_eq_true_eq] at *
  have := Date.addMonths_mono ha hb h 24
  exact Nat.lt_of_lt_of_le hr this

/-- Comparison with `Protection` (human medicines): data protection under Dir 2001/83 and the
    2026 package lasts at most nine years (eight plus a voucher year), always shorter than the
    shortest veterinary period of Art. 39(1)(a), 10 years. -/
theorem human_data_shorter (r : Protection.Reference) (b : Bool) (s : Species) :
    Protection.dataMonths r < 12 * speciesYears b s := by
  have h1 := (speciesYears_bounds b s).1
  have h2 : Protection.dataMonths r ≤ 108 := by
    unfold Protection.dataMonths
    split
    · omega
    · split <;> omega
  omega

/-! ## Authorisation routes (Arts. 42 to 54) -/

/-- Facts deciding which authorisation routes are open (Arts. 42, 46, 48, 52, 53). -/
structure Product where
  /-- Art. 42(2)(a): developed by recombinant DNA, controlled gene expression or hybridoma and
      monoclonal antibody methods. -/
  biotech : Bool := false
  /-- Art. 42(2)(b): intended primarily as a performance enhancer. -/
  performanceEnhancer : Bool := false
  /-- Art. 42(2)(c): active substance not authorised as a veterinary product in the Union at
      submission. -/
  newActiveSubstance : Bool := false
  /-- Art. 42(2)(d): biological product of engineered allogeneic tissues or cells. -/
  engineeredAllogeneic : Bool := false
  /-- Art. 42(2)(e): novel therapy product. -/
  novelTherapy : Bool := false
  /-- Art. 42(3): consists exclusively of blood components. -/
  onlyBloodComponents : Bool := false
  /-- Art. 42(4): some marketing authorisation has already been granted in the Union. -/
  authorisedInUnion : Bool := false
  /-- Arts. 46(2), 48(2), 52(3): date of a national authorisation granted under Art. 47. -/
  nationalMA : Option Date := none
  /-- Art. 46(2): a national application is pending in another Member State. -/
  nationalPendingElsewhere : Bool := false
  /-- Art. 48(2): an application for a marketing authorisation is pending. -/
  applicationPending : Bool := false
  /-- Art. 53(1): a decentralised or mutual recognition procedure has granted an authorisation. -/
  dcpOrMrpCompleted : Bool := false
  deriving Repr

/-- Art. 5(1): the authorisation routes. -/
inductive Route where
  /-- Arts. 42 to 45: centralised authorisation, granted by the Commission. -/
  | centralised
  /-- Arts. 46, 47: national authorisation. -/
  | national
  /-- Arts. 48 to 50: decentralised authorisation. -/
  | decentralised
  /-- Arts. 51, 52: mutual recognition of a national authorisation. -/
  | mutualRecognition
  /-- Art. 53: subsequent recognition by additional Member States. -/
  | subsequentRecognition
  deriving DecidableEq, Repr

/-- Art. 42(2), (3): the product falls within the mandatory centralised scope. -/
def mandatoryCentralised (p : Product) : Bool :=
  p.biotech || p.performanceEnhancer || p.newActiveSubstance ||
    ((p.engineeredAllogeneic || p.novelTherapy) && !p.onlyBloodComponents)

/-- Arts. 42(4), 46(2), 48(2), 52(3), 53(1): the route is open for an application made on
    `application`. -/
def routeOpen (p : Product) (application : Date) : Route → Bool
  | .centralised => mandatoryCentralised p || !p.authorisedInUnion
  | .national => !mandatoryCentralised p && p.nationalMA.isNone && !p.nationalPendingElsewhere
  | .decentralised => !mandatoryCentralised p && p.nationalMA.isNone && !p.applicationPending
  | .mutualRecognition =>
    match p.nationalMA with
    | some g => decide (g.addMonths 6 ≤ application)
    | none => false
  | .subsequentRecognition => p.dcpOrMrpCompleted

/-- Art. 42(2), 46(2), 48(2): in the mandatory scope, the centralised route is open and the
    national and decentralised routes are closed. -/
theorem mandatory_only_centralised (p : Product) (a : Date) (h : mandatoryCentralised p = true) :
    routeOpen p a .centralised = true ∧ routeOpen p a .national = false ∧
    routeOpen p a .decentralised = false := by
  simp [routeOpen, h]

/-- Art. 42(3): engineered allogeneic products consisting only of blood components are not in
    the mandatory scope (absent other grounds). -/
theorem blood_components_not_mandatory :
    mandatoryCentralised { engineeredAllogeneic := true, onlyBloodComponents := true } = false :=
  rfl

/-- Arts. 46(2), 48(2): once a national authorisation exists, national and decentralised
    routes are closed; mutual recognition is the way to other Member States. -/
theorem national_exists_closes (p : Product) (a g : Date) (h : p.nationalMA = some g) :
    routeOpen p a .national = false ∧ routeOpen p a .decentralised = false := by
  simp [routeOpen, h]

/-- Art. 52(3): no mutual recognition within six months of the national authorisation. -/
theorem mrp_six_months (p : Product) (g a : Date) (h : p.nationalMA = some g)
    (ha : a < g.addMonths 6) : routeOpen p a .mutualRecognition = false := by
  simp only [routeOpen, h, decide_eq_false_iff_not]
  intro hle
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le ha hle)

/-! ## Procedure time limits (Arts. 44 to 54) -/

/-- Art. 44(2), (3): days for the Agency opinion: 210 (plus an extension of at most 90 days),
    150 if accelerated. -/
def agencyOpinionDays (accelerated : Bool) (extension : Nat) : Nat :=
  if accelerated then 150 else 210 + min extension 90

/-- Art. 44(2), (3): last day for the Agency opinion. -/
def agencyOpinionDeadline (validApplication : Date) (accelerated : Bool) (extension : Nat) :
    Date :=
  validApplication.addDays (agencyOpinionDays accelerated extension)

/-- Art. 44(8): last day for the Commission draft decision. -/
def commissionDraftDeadline (opinionReceived : Date) : Date := opinionReceived.addDays 15

/-- Art. 45(1), (2): grounds within 60 days of the opinion, re-examination within 90 days of the
    grounds. -/
def reexaminationDeadline (groundsReceived : Date) : Date := groundsReceived.addDays 90

/-- Art. 47(1): last day of the national procedure. -/
def nationalDeadline (validApplication : Date) : Date := validApplication.addDays 210

/-- Art. 49(4), (5): days for the assessment report and the objections, decentralised. -/
def dcpDays : Nat := 120 + 90

/-- Art. 52(5), (6): days for the updated assessment report and the objections, mutual
    recognition. -/
def mrpDays : Nat := 90 + 90

/-- Art. 53(2), (3): days for the forwarding and the grant, subsequent recognition. -/
def subsequentDays : Nat := 60 + 60

/-- Arts. 49(7), 52(8): Member States concerned grant within 30 days of the agreement and the
    translations. -/
def grantDeadline (agreementInfo translations : Date) : Date :=
  (if agreementInfo ≤ translations then translations else agreementInfo).addDays 30

/-- Art. 54(6): the coordination group reports to the Commission at the latest 90 days after the
    objection. -/
def reviewReportDeadline (objection : Date) : Date := objection.addDays 90

/-- Art. 54(7): Commission draft decision within 30 days of the report. -/
def reviewDraftDeadline (report : Date) : Date := report.addDays 30

/-- Art. 44(2), (3): the accelerated assessment is never longer. -/
theorem accelerated_shorter (e : Nat) : agencyOpinionDays true e ≤ agencyOpinionDays false e := by
  simp [agencyOpinionDays]; omega

/-- Art. 44(2): at most 300 days for the opinion. -/
theorem opinion_le_300 (b : Bool) (e : Nat) : agencyOpinionDays b e ≤ 300 := by
  cases b <;> simp [agencyOpinionDays] <;> omega

/-- Arts. 47(1), 49(4), (5), 52(5), (6), 53(2), (3): subsequent recognition is quicker than
    mutual recognition, which is quicker than the decentralised and national procedures. -/
theorem procedure_ordering : subsequentDays < mrpDays ∧ mrpDays < dcpDays ∧ dcpDays = 210 := by
  decide

/-- Arts. 49(7), 52(8): the grant deadline is never before 30 days after the agreement. -/
theorem grant_after_agreement (a t : Date) : a.addDays 30 ≤ grantDeadline a t := by
  unfold grantDeadline
  split
  · exact Date.addDays_mono_left (by assumption) 30
  · exact Date.addDays_mono_left (Nat.le_refl _) 30

/-! ## Antimicrobials (Art. 107) -/

/-- Art. 107(1) to (4) and Art. 4(15), (16): purposes of antimicrobial use. -/
inductive Purpose where
  /-- Treatment of clinically sick animals. -/
  | treatment
  /-- Art. 4(15), Art. 107(4): metaphylaxis. -/
  | metaphylaxis
  /-- Art. 4(16), Art. 107(3): prophylaxis. -/
  | prophylaxis
  /-- Art. 107(1): routine application. -/
  | routine
  /-- Art. 107(1): compensating for poor hygiene, husbandry, care or farm management. -/
  | compensation
  /-- Art. 107(2): promoting growth or increasing yield. -/
  | growthPromotion
  deriving DecidableEq, Repr

/-- Art. 107: facts of a use of an antimicrobial medicinal product. -/
structure AMUse where
  /-- Art. 107(1) to (4): the purpose. -/
  purpose : Purpose
  /-- Art. 4(14), Art. 107(3) second subparagraph: the product is an antibiotic. -/
  antibiotic : Bool := true
  /-- Art. 107(3): number of animals treated. -/
  animals : Nat := 1
  /-- Art. 107(3): the animals are a restricted number. -/
  restrictedNumber : Bool := false
  /-- Art. 107(3): the risk of an infection or infectious disease is very high. -/
  riskVeryHigh : Bool := false
  /-- Art. 107(3): the consequences are likely to be severe. -/
  consequencesSevere : Bool := false
  /-- Art. 107(4): the risk of spread in the group is high. -/
  spreadRiskHigh : Bool := false
  /-- Art. 107(4): no other appropriate alternative is available. -/
  noAlternative : Bool := false
  /-- Art. 107(5): the product contains a designated antimicrobial under Art. 37(5). -/
  designated : Bool := false
  /-- Art. 107(5): the use is under the cascade (Arts. 112 to 114). -/
  cascade : Bool := false
  /-- Art. 107(7): a national measure restricts or prohibits this use. -/
  nationalBan : Bool := false
  deriving Repr

/-- Art. 107(3): prophylaxis is allowed. -/
def prophylaxisAllowed (u : AMUse) : Bool :=
  u.riskVeryHigh && u.consequencesSevere &&
    (if u.antibiotic then u.animals == 1 else (u.animals == 1 || u.restrictedNumber))

/-- Art. 107(1) to (5), (7): the use is allowed. -/
def amUseAllowed (u : AMUse) : Bool :=
  !(u.designated && u.cascade) && !u.nationalBan &&
    match u.purpose with
    | .treatment => true
    | .routine | .compensation | .growthPromotion => false
    | .prophylaxis => prophylaxisAllowed u
    | .metaphylaxis => u.spreadRiskHigh && u.noAlternative

/-- Art. 107(1), (2): routine use, compensation and growth promotion are never allowed. -/
theorem banned_purposes (u : AMUse)
    (h : u.purpose = .routine ∨ u.purpose = .compensation ∨ u.purpose = .growthPromotion) :
    amUseAllowed u = false := by
  rcases h with h | h | h <;> simp [amUseAllowed, h]

/-- Art. 107(3) second subparagraph: antibiotic prophylaxis of more than one animal is never
    allowed. -/
theorem antibiotic_prophylaxis_individual (u : AMUse) (hp : u.purpose = .prophylaxis)
    (ha : u.antibiotic = true) (hn : u.animals ≠ 1) : amUseAllowed u = false := by
  simp [amUseAllowed, hp, prophylaxisAllowed, ha, hn]

/-- Art. 107(3): allowed prophylaxis requires a very high risk. -/
theorem prophylaxis_needs_risk (u : AMUse) (hp : u.purpose = .prophylaxis)
    (h : amUseAllowed u = true) : u.riskVeryHigh = true := by
  simp only [amUseAllowed, hp, prophylaxisAllowed, Bool.and_eq_true] at h
  exact h.2.1.1

/-- Art. 107(5): designated antimicrobials are never used under the cascade. -/
theorem designated_not_cascade (u : AMUse) (hd : u.designated = true) (hc : u.cascade = true) :
    amUseAllowed u = false := by
  simp [amUseAllowed, hd, hc]

/-- Art. 107(3): non-vacuity: antibiotic prophylaxis of a single animal at very high risk with
    severe consequences is allowed. -/
theorem individual_prophylaxis_allowed :
    amUseAllowed { purpose := .prophylaxis, riskVeryHigh := true, consequencesSevere := true }
      = true := rfl

/-! ## Cascade (Arts. 112 to 114) -/

/-- Arts. 112 to 114: the animal group treated outside the terms of the authorisation. -/
inductive AnimalGroup where
  /-- Art. 112: non-food-producing species (and equines declared not for slaughter, 112(4)). -/
  | nonFood
  /-- Art. 113: food-producing terrestrial species. -/
  | terrestrial
  /-- Art. 114: food-producing aquatic species. -/
  | aquatic
  deriving DecidableEq, Repr

/-- Arts. 112 to 114: the steps of the cascade. -/
inductive Step where
  /-- Arts. 112(1)(a), 113(1)(a), 114(1)(a): a veterinary product authorised for the same or
      another species of the group, in the Member State or another one. -/
  | vetSameGroup
  /-- Art. 113(1)(b): a veterinary product authorised in the Member State for a
      non-food-producing species, same indication. -/
  | vetNonFood
  /-- Art. 114(1)(b), (2)(a): a veterinary product authorised for a food-producing terrestrial
      species. -/
  | vetTerrestrial
  /-- Arts. 112(1)(b), 113(1)(c), 114(1)(c), (2)(b): a medicinal product for human use. -/
  | human
  /-- Arts. 112(1)(c), 113(1)(d), 114(1)(d): an extemporaneous preparation. -/
  | extemporaneous
  /-- Arts. 112(2), 113(2), 114(4): a product authorised in a third country, same species and
      indication, not for immunological products. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Arts. 112(1), (2), 113(1), (2), 114(1), (2), (4): the cascade, in order. -/
def cascade : AnimalGroup → List Step
  | .nonFood => [.vetSameGroup, .human, .extemporaneous, .thirdCountry]
  | .terrestrial => [.vetSameGroup, .vetNonFood, .human, .extemporaneous, .thirdCountry]
  | .aquatic => [.vetSameGroup, .vetTerrestrial, .human, .extemporaneous, .thirdCountry]

/-- Arts. 112 to 114: the step the veterinarian may use, the first available one; the
    third-country step is excluded for immunological products. -/
def cascadeChoice (g : AnimalGroup) (immunological : Bool) (available : Step → Bool) :
    Option Step :=
  (cascade g).find? (fun s => available s && !(immunological && s == .thirdCountry))

/-- Arts. 112(2), 113(2), 114(4): the third-country step is always the last resort. -/
theorem thirdCountry_last (g : AnimalGroup) : (cascade g).getLast? = some .thirdCountry := by
  cases g <;> rfl

/-- Arts. 112(2), 113(2), 114(4): an immunological product from a third country is never
    chosen. -/
theorem immunological_no_thirdCountry (g : AnimalGroup) (av : Step → Bool) :
    cascadeChoice g true av ≠ some .thirdCountry := by
  intro h
  have := List.find?_some h
  simp at this

/-- Arts. 112(1)(a), 113(1)(a), 114(1)(a): if a product of the same group is available, it is
    chosen. -/
theorem sameGroup_first (g : AnimalGroup) (imm : Bool) (av : Step → Bool)
    (h : av .vetSameGroup = true) : cascadeChoice g imm av = some .vetSameGroup := by
  cases g <;> simp [cascadeChoice, cascade, h]

/-! ## Withdrawal periods under the cascade (Art. 115) -/

/-- Art. 115(1): whether the product used is authorised for the relevant food, and the longest
    SPC withdrawal period for that food (hours for meat, milk and eggs). -/
inductive FoodAuth where
  /-- Art. 115(1)(a)(ii), (b)(ii), (c)(ii): not authorised for the relevant food-producing
      animals. -/
  | notAuthorised
  /-- Art. 115(1)(a)(i), (b)(i), (c)(i): authorised, with this longest SPC period in hours. -/
  | authorised (longestHours : Nat)
  deriving DecidableEq, Repr

/-- Art. 115(1)(a)(i), (b)(i), (c)(i), (2): 1.5 times a period in hours, in days rounded up. -/
def oneAndHalfDays (hours : Nat) : Nat := (3 * hours + 47) / 48

/-- Art. 115(1)(a): minimum withdrawal period for meat and offal, in days. -/
def meatDays (a : FoodAuth) (differentFamily : Bool) : Nat :=
  match a with
  | .notAuthorised => 28
  | .authorised h => max (oneAndHalfDays h) (if h == 0 && differentFamily then 1 else 0)

/-- Art. 115(1)(b): minimum withdrawal period for milk, in days. -/
def milkDays : FoodAuth → Nat
  | .notAuthorised => 7
  | .authorised h => max (oneAndHalfDays h) (if h == 0 then 1 else 0)

/-- Art. 115(1)(c): minimum withdrawal period for eggs, in days. -/
def eggDays : FoodAuth → Nat
  | .notAuthorised => 10
  | .authorised h => oneAndHalfDays h

/-- Art. 115(1)(d): SPC facts for aquatic species. -/
structure AquaticFacts where
  /-- Art. 115(1)(d)(i): longest SPC period for any aquatic species, in degree-days. -/
  aquaticDD : Option Nat := none
  /-- Art. 115(1)(d)(ii): if authorised for food-producing terrestrial species, the longest SPC
      period for any food-producing species, in days. -/
  terrestrialDays : Option Nat := none
  deriving Repr

/-- Art. 115(1)(d), (2): minimum withdrawal period for aquatic species, in degree-days. -/
def aquaticDD (f : AquaticFacts) : Nat :=
  match f.aquaticDD, f.terrestrialDays with
  | none, none => 500
  | a, t =>
    let i := match a with
      | some x => (3 * x + 1) / 2
      | none => 0
    let ii := match t with
      | some y => min (50 * y) 500
      | none => 0
    let zeroFloor := if a.getD 0 == 0 && t.getD 0 == 0 then 25 else 0
    max (max i ii) zeroFloor

/-- Art. 115(1): the date from which foodstuffs may be produced, `days` after the last
    administration. -/
def withdrawalEnd (lastAdministration : Date) (days : Nat) : Date :=
  lastAdministration.addDays days

/-- Art. 115(5): six months for listed substances essential for equine species. -/
def equineEnd (lastAdministration : Date) : Date := lastAdministration.addMonths 6

/-- Art. 115(1): ordering of the default periods for products not authorised for the food:
    milk 7 < eggs 10 < meat 28 days. -/
theorem default_ordering (f : Bool) :
    milkDays .notAuthorised = 7 ∧ eggDays .notAuthorised = 10 ∧
    meatDays .notAuthorised f = 28 ∧
    milkDays .notAuthorised < eggDays .notAuthorised ∧
    eggDays .notAuthorised < meatDays .notAuthorised f := by
  simp [milkDays, eggDays, meatDays]

/-- Art. 115(1)(d)(iii): 500 degree-days for products not authorised for food-producing
    species. -/
theorem aquatic_default : aquaticDD {} = 500 := rfl

/-- Art. 115(2): `oneAndHalfDays` of a whole number of days is 1.5 times it, rounded up. -/
theorem oneAndHalfDays_ceil (d : Nat) :
    3 * d ≤ 2 * oneAndHalfDays (24 * d) ∧ 2 * oneAndHalfDays (24 * d) ≤ 3 * d + 1 := by
  unfold oneAndHalfDays
  omega

/-- Art. 115(1)(a)(i), (2): the result is never below 1.5 times the SPC period in hours. -/
theorem oneAndHalfDays_ge (h : Nat) : 3 * h ≤ 48 * oneAndHalfDays h := by
  unfold oneAndHalfDays
  omega

/-- Art. 115(1)(a)(i): monotone in the SPC period. -/
theorem oneAndHalfDays_mono {a b : Nat} (h : a ≤ b) : oneAndHalfDays a ≤ oneAndHalfDays b := by
  unfold oneAndHalfDays
  exact Nat.div_le_div_right (by omega)

/-- Art. 115(1)(a)(i): the meat period is at least 1.5 times the SPC period. -/
theorem meat_ge (h : Nat) (f : Bool) : oneAndHalfDays h ≤ meatDays (.authorised h) f :=
  Nat.le_max_left _ _

/-- Art. 115(1)(a): counterexample to "28 days is a ceiling": an authorised product with a
    20-day SPC period needs 30 days. -/
theorem authorised_exceeds_default : meatDays (.authorised (24 * 20)) false = 30 := by decide

/-- Art. 115(1)(a)(iii): counterexample to "at least one day": a zero-period product used in the
    same taxonomic family may give zero days; in a different family, one day. -/
theorem zero_period_family :
    meatDays (.authorised 0) false = 0 ∧ meatDays (.authorised 0) true = 1 := by decide

/-- Art. 115(1)(b)(iii): a zero milk period gives at least one day. -/
theorem milk_zero : milkDays (.authorised 0) = 1 := by decide

/-- Art. 115(1)(d)(ii): a product authorised only for terrestrial species never needs more than
    the 500 degree-days of a product not authorised for food-producing species. -/
theorem terrestrial_le_default (y : Nat) :
    aquaticDD { terrestrialDays := some y } ≤ aquaticDD {} := by
  simp only [aquaticDD]
  by_cases hy : y = 0
  · subst hy; decide
  · have : (y == 0) = false := by simp [hy]
    simp [this]
    omega

/-- Art. 115(1)(d)(ii): counterexample to monotonicity beyond 10 days: the cap flattens the
    period (10 and 30 days both give 500 degree-days). -/
theorem terrestrial_cap :
    aquaticDD { terrestrialDays := some 10 } = 500 ∧
      aquaticDD { terrestrialDays := some 30 } = 500 := by decide

/-- Art. 115(1)(d)(iv): a zero period for every species gives 25 degree-days. -/
theorem aquatic_zero : aquaticDD { aquaticDD := some 0, terrestrialDays := some 0 } = 25 := by
  decide

/-- Art. 115(1): withdrawal ends no earlier than the last administration, and a longer period
    ends no earlier. -/
theorem withdrawalEnd_mono (d : Date) {a b : Nat} (h : a ≤ b) :
    withdrawalEnd d a ≤ withdrawalEnd d b := Date.addDays_mono d h

end EuLaw.Health.VeterinaryMedicines
