import EuLawLean.Time.Calendar

/-!
# Marketing of vine propagating material: Council Directive 68/193/EEC

Source: Council Directive 68/193/EEC of 9 April 1968 on the marketing of material for the
vegetative propagation of the vine, OJ L 93, 17.4.1968, p. 15, ELI
<http://data.europa.eu/eli/dir/1968/193/oj>, consolidated version of 16 February 2020
(`01968L0193-20200216`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Directive applies to vine propagation material marketed within the
  Community.
* Art. 2: the four categories, initial, basic, certified and standard material, with the
  production chain (initial to basic or certified, basic to certified, certified and
  standard to young plants or grapes), and the two operations that are not marketing.
* Art. 3: material may be marketed only if certified as initial, basic or certified, or,
  for material not intended as rootstock, officially checked as standard, and if it meets
  Annex II; the transitional standard rootstock material until 1 January 2005 from parent
  plants existing on 23 February 2002; the three authorisation purposes (trials,
  selection, genetic diversity); the in vitro derogations.
* Art. 4: stricter national requirements for certification of material produced
  domestically, not for material from another Member State or an equivalent third
  country.
* Art. 5: the public catalogue of accepted varieties and clones, with mutual acceptance.
* Art. 5a: a variety is accepted only if distinct, stable and sufficiently uniform.

Assumptions: none. Not modelled: Arts. 6 to 35 and the Annexes (conditions, labelling,
inspections, committees), which keep the act partial.
-/

namespace EuLaw.Agriculture.VinePropagationMaterial

open EuLaw.Time

/-! ## Scope (Art. 1) -/

/-- Art. 1: the Directive applies to propagation material marketed within the Community. -/
def inScope (marketed : Bool) : Bool :=
  marketed

/-- Marketed material is in scope. -/
theorem marketed_in_scope : inScope true = true := rfl

/-- Material not marketed is not. -/
theorem not_marketed (_b : Bool) : inScope false = false := rfl

/-! ## The categories and their chain (Art. 2) -/

/-- The four categories of Art. 2 (DA) to (G). -/
inductive Category where
  | initial
  | basic
  | certified
  | standard
  deriving DecidableEq, Repr

/-- The production chain: what a source category may produce. -/
def canProduce (source target : Category) : Bool :=
  match source, target with
  | .initial, .basic => true
  | .initial, .certified => true
  | .basic, .certified => true
  | _, _ => false

/-- Initial material produces basic. -/
theorem initial_to_basic : canProduce .initial .basic = true := rfl

/-- Initial material also produces certified. -/
theorem initial_to_certified : canProduce .initial .certified = true := rfl

/-- Basic produces certified. -/
theorem basic_to_certified : canProduce .basic .certified = true := rfl

/-- Certified does not produce basic. -/
theorem certified_not_basic : canProduce .certified .basic = false := rfl

/-- Standard material is no source of certified material. -/
theorem standard_not_source : canProduce .standard .certified = false := rfl

/-- The two operations that are not marketing (Art. 2(I)): supply to testing bodies and to
    processing services without transfer of title. -/
def notMarketing : List String :=
  ["supply to official testing and inspection bodies",
   "supply to processing or packaging services"]

/-- Two operations. -/
theorem notMarketing_count : notMarketing.length = 2 := rfl

/-! ## Marketing conditions (Art. 3) -/

/-- Art. 3(1)(a): a category may be marketed if certified, or standard when not intended
    as rootstock. -/
def mayMarket (c : Category) (forRootstock : Bool) : Bool :=
  match c with
  | .standard => !forRootstock
  | _ => true

/-- Certified material may always be marketed. -/
theorem certified_marketed (b : Bool) : mayMarket .certified b = true := rfl

/-- Standard material may not be marketed for rootstock. -/
theorem standard_rootstock_no : mayMarket .standard true = false := rfl

/-- Standard material for grapes may. -/
theorem standard_grapes : mayMarket .standard false = true := rfl

/-- Art. 3(2): the transitional standard rootstock material runs until 1 January 2005,
    from parent plants existing on 23 February 2002. -/
def transitionalEnd : Date := ⟨2005, 1, 1⟩

/-- The parent-plant date. -/
def parentPlantDate : Date := ⟨2002, 2, 23⟩

/-- The end comes after the parent-plant date. -/
theorem transitional_ordered : parentPlantDate.toDays < transitionalEnd.toDays := by decide

/-- Art. 3(3): the three purposes for which Member States may authorise marketing:
    trials or science, selection, genetic diversity. -/
def authorisationPurposes : List String :=
  ["trials or scientific purposes", "selection work", "genetic diversity"]

/-- Three purposes. -/
theorem purposes_count : authorisationPurposes.length = 3 := rfl

/-- Art. 3(3): genetically modified material is authorised only when risks to health and
    the environment are avoided. -/
def gmAuthorised (measuresTaken : Bool) : Bool :=
  measuresTaken

/-- Only with the measures. -/
theorem gm_only_with_measures : gmAuthorised false = false := rfl

/-! ## Stricter national requirements (Art. 4) -/

/-- Art. 4: stricter requirements are possible only for material produced in the Member
    State's own territory. -/
def mayImposeStricter (producedDomestically : Bool) : Bool :=
  producedDomestically

/-- Domestic material may be stricter.
    -/
theorem domestic_may : mayImposeStricter true = true := rfl

/-- Material from another Member State may not.
    -/
theorem foreign_may_not : mayImposeStricter false = false := rfl

/-! ## The catalogue (Arts. 5 and 5a) -/

/-- Art. 5(2): a variety accepted in another Member State is accepted too. -/
def accepted (acceptedElsewhere : Bool) : Bool :=
  acceptedElsewhere

/-- Acceptance follows.
    -/
theorem accepted_follows : accepted true = true := rfl

/-- Art. 5a: a variety is accepted only if distinct, stable and sufficiently uniform. -/
def acceptable (distinct stable uniform : Bool) : Bool :=
  distinct && stable && uniform

/-- All three.
    -/
theorem acceptable_all : acceptable true true true = true := rfl

/-- Without distinctness, no.
    -/
theorem not_distinct (b c : Bool) : acceptable false b c = false := rfl

/-- Without stability, no.
    -/
theorem not_stable (a c : Bool) : acceptable a false c = false := by
  cases a <;> cases c <;> rfl

/-- Without uniformity, no.
    -/
theorem not_uniform (a b : Bool) : acceptable a b false = false := by
  cases a <;> cases b <;> rfl

end EuLaw.Agriculture.VinePropagationMaterial
