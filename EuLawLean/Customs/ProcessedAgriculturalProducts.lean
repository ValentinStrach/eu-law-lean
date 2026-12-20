/-!
# Trade arrangements for processed agricultural products:
Council Regulation (EU) No 510/2014

Source: Regulation (EU) No 510/2014 of the European Parliament and of the Council of
16 April 2014 laying down the trade arrangements applicable to certain goods resulting from
the processing of agricultural products and repealing Council Regulations (EC) No 1216/2009
and (EC) No 614/2009, OJ L 150, 20.5.2014, p. 1, ELI
<http://data.europa.eu/eli/reg/2014/510/oj>, version `32014R0510` as listed by CELLAR,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the trade arrangements for imports of processed agricultural products and exports
  of non-Annex I goods.
* Art. 2: twelve definitions, (a) to (l), among them the agricultural and non-agricultural
  components and the product groups with their fat contents (1,5 % for Group 2, 26 % for
  Group 3, 82 % for Group 6).
* Art. 3: for Table 1 products the duty consists of an agricultural component (not ad
  valorem) and a non-agricultural ad valorem component; for Table 2 products of an ad
  valorem duty and an agricultural component which is part of it.
* Art. 4: the maximum rate is fixed in the Common Customs Tariff.
* Art. 5: additional import duties only on the trigger price or volume, and not where the
  imports are unlikely to disturb the market or the duty would be disproportionate; the
  trigger volume is based on three years of consumption.

Assumptions: rates in basis points. Not modelled: the Annexes I to V and the remaining
articles (preferential arrangements, exports, committee, final provisions), which keep the
act partial.
-/

namespace EuLaw.Customs.ProcessedAgriculturalProducts

/-! ## Definitions (Art. 2) -/

/-- The twelve defined terms. -/
def definedTerms : List String :=
  ["agricultural products", "processed agricultural products", "non-Annex I goods",
   "basic products", "agricultural component", "non-agricultural component",
   "additional duties on sugar and flour", "ad valorem duty", "Product Group 1",
   "Product Group 2", "Product Group 3", "Product Group 6"]

/-- Twelve definitions. -/
theorem definedTerms_count : definedTerms.length = 12 := rfl

/-- They are distinct. -/
theorem definedTerms_distinct : definedTerms.eraseDups.length = 12 := by decide

/-- The fat content limits of the product groups, in basis points of weight: Group 2 at
    most 1,5 %, Group 3 at 26 %, Group 6 at 82 %. -/
def group2MaxFatBp : Nat := 150
def group3FatBp : Nat := 2600
def group6FatBp : Nat := 8200

/-- The groups are ordered by fat content. -/
theorem groups_ordered :
    group2MaxFatBp < group3FatBp ∧ group3FatBp < group6FatBp := by decide

/-! ## Components of the import duty (Art. 3) -/

/-- The components a duty may consist of. -/
inductive Component where
  | agricultural
  | nonAgricultural
  | adValorem
  | specific
  deriving DecidableEq, Repr

/-- The two Annex I tables. -/
inductive AnnexTable where
  | table1
  | table2

/-- Art. 3: the components of each table. -/
def components : AnnexTable → List Component
  | .table1 => [.agricultural, .nonAgricultural]
  | .table2 => [.adValorem, .agricultural]

/-- Table 1 has two components. -/
theorem table1_count : (components .table1).length = 2 := rfl

/-- Table 2 has two components. -/
theorem table2_count : (components .table2).length = 2 := rfl

/-- The agricultural component is in both. -/
theorem agricultural_in_both :
    Component.agricultural ∈ components .table1 ∧
    Component.agricultural ∈ components .table2 := by decide

/-- The ad valorem component is only in Table 2. -/
theorem ad_valorem_only_table2 : Component.adValorem ∉ components .table1 := by decide

/-- The non-agricultural component is only in Table 1. -/
theorem non_agricultural_only_table1 : Component.nonAgricultural ∉ components .table2 := by
  decide

/-- Art. 3(2): where Table 2 has no ad valorem duty, the agricultural component is deemed part
    of the specific duty. -/
def agriculturalPart : AnnexTable → Bool → Component
  | .table2, adValoremExists => if adValoremExists then .adValorem else .specific
  | .table1, _ => .agricultural

/-- With an ad valorem duty, the agricultural component belongs to it. -/
theorem part_of_ad_valorem : agriculturalPart .table2 true = .adValorem := rfl

/-- Without one, it is part of the specific duty. -/
theorem part_of_specific : agriculturalPart .table2 false = .specific := rfl

/-! ## Additional import duties (Art. 5) -/

/-- A trigger is exceeded by a price below the trigger price or a volume above the trigger
    volume. -/
def triggerExceeded (belowTriggerPrice aboveTriggerVolume : Bool) : Bool :=
  belowTriggerPrice || aboveTriggerVolume

/-- Price trigger alone suffices. -/
theorem price_trigger : triggerExceeded true false = true := rfl

/-- Volume trigger alone suffices. -/
theorem volume_trigger : triggerExceeded false true = true := rfl

/-- Neither, no trigger. -/
theorem no_trigger : triggerExceeded false false = false := rfl

/-- Art. 5(1) and (2): an additional duty applies on a trigger only when the imports are
    likely to disturb the market and the duty is not disproportionate. -/
def additionalDuty (trigger unlikelyToDisturb disproportionate : Bool) : Bool :=
  trigger && !unlikelyToDisturb && !disproportionate

/-- With a trigger and no exception, the duty applies. -/
theorem duty_applies : additionalDuty true false false = true := rfl

/-- No duty when the market is unlikely to be disturbed. -/
theorem no_duty_undisturbed (a b : Bool) : additionalDuty a true b = false := by
  cases a <;> cases b <;> rfl

/-- Nor when it would be disproportionate. -/
theorem no_duty_disproportionate (a b : Bool) : additionalDuty a b true = false := by
  cases a <;> cases b <;> rfl

/-- Art. 5(4): the trigger volume rests on the three years preceding. -/
def consumptionYears : Nat := 3

/-- Three years. -/
theorem three_years : consumptionYears = 3 := rfl

end EuLaw.Customs.ProcessedAgriculturalProducts
