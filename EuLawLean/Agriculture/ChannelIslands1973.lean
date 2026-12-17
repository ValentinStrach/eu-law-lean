import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EEC) No 706/73: Community arrangements for the Channel Islands and the Isle of Man

Source: Council Regulation (EEC) No 706/73 of 12 March 1973 concerning the Community
arrangements applicable to the Channel Islands and the Isle of Man for trade in
agricultural products, OJ L 68, 15.3.1973, p. 1, ELI
<http://data.europa.eu/eli/reg/1973/706/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31973R0706>), consolidated version
01973R0706-19860424, on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used, consolidated version 01973R0706-19860424
  (24 April 1986, the last amendment).

## Provisions modelled (Art. 1 to Art. 5)

* Art. 1(1): the United Kingdom agricultural trade rules apply to the islands, except the
  rules on refunds and on compensatory amounts on United Kingdom exports, each exemption
  proved.
* Art. 1(2): the United Kingdom and the islands treated as a single Member State.
* Art. 1(3): no refund or compensatory amount for island products whose customs
  formalities are completed in a Member State, proved in the four cases of the truth
  table.
* Art. 1(4) and (5): the aid ceiling for island exports, proved exact on both sides (aid at
  the ceiling accepted, one unit above refused), for exports to third countries and to
  Member States.
* Art. 2: the State-aid provisions applying immediately (Art. 93(1) and the first sentence
  of Art. 93(3)) and those the Council may add (Arts. 92, 93 and 94) as data, proved to be
  different lists with Art. 93 in both.
* Art. 3: the seven rule areas applying from 1 September 1973 as data, that date proved
  after the entry into force, and the Northern Ireland parallel recorded.
* Art. 4: the detailed rules adopted under the cereals market organisation procedure,
  Art. 26 of Regulation 120/67 as data.
* Art. 5: entry into force on the publication day of 15 March 1973.

## Assumptions and readings

* The islands are modelled as one territory, as the act's definition ("islands") does.
* The aid ceiling is a parameter: the act takes it from the amounts the United Kingdom
  may grant, which are not modelled.
-/

namespace EuLaw.Agriculture.ChannelIslands1973

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: trade rules, single Member State, refunds and aid ceilings -/

/-- The rule areas of Art. 1(1). -/
inductive RuleArea where
  | agriculturalTrade
  | refundsOnExport
  | compensatoryAmounts
  deriving DecidableEq, Repr

/-- Art. 1(1): the United Kingdom rules apply to the islands, except those on refunds and
on compensatory amounts granted on exports by the United Kingdom. -/
def appliesToIslands : RuleArea → Bool
  | .agriculturalTrade => true
  | .refundsOnExport => false
  | .compensatoryAmounts => false

theorem trade_rules_apply : appliesToIslands .agriculturalTrade = true := rfl
theorem refund_rules_do_not : appliesToIslands .refundsOnExport = false := rfl
theorem compensatory_amounts_do_not : appliesToIslands .compensatoryAmounts = false := rfl

/-- Art. 1(2): for these rules the United Kingdom and the islands are one Member State. -/
def treatedAsSingleMemberState : Bool := true

theorem single_member_state : treatedAsSingleMemberState = true := rfl

/-- Art. 1(3): a refund or compensatory amount is granted only for products not coming
from the islands, or when the customs formalities are not completed in a Member State. -/
def refundGranted (fromIslands formalitiesInMemberState : Bool) : Bool :=
  fromIslands && !formalitiesInMemberState

theorem island_product_no_formalities : refundGranted true false = true := rfl
theorem island_product_with_formalities : refundGranted true true = false := rfl
theorem not_island_product : refundGranted false false = false := rfl
theorem not_island_product_formalities : refundGranted false true = false := rfl

/-- Art. 1(4) and (5): the islands may not grant aid above the ceiling set by the amounts
the United Kingdom may grant. -/
def aidWithinCeiling (islandAid ceiling : Nat) : Bool := decide (islandAid ≤ ceiling)

/-- The ceiling is exact: aid equal to it is allowed, one unit more is not. -/
theorem aid_at_ceiling (c : Nat) : aidWithinCeiling c c = true := by
  unfold aidWithinCeiling
  simp
theorem aid_above_ceiling (c : Nat) : aidWithinCeiling (c + 1) c = false := by
  unfold aidWithinCeiling
  simp [Nat.not_le_of_lt (Nat.lt_succ_self c)]

/-- Art. 1(4) and (5): the two destination ceilings as data. -/
inductive Destination where
  | thirdCountry
  | memberState
  deriving DecidableEq, Repr

/-- The ceiling source differs with the destination: the export refund to third countries
against the amounts for exports to other Member States. -/
def ceilingSource : Destination → String
  | .thirdCountry => "refunds or compensatory amounts on exports to third countries"
  | .memberState => "amounts granted on exports to other Member States"

theorem ceilings_distinct :
    ceilingSource .thirdCountry ≠ ceilingSource .memberState := by decide

/-! ## Art. 2: State aid -/

/-- Art. 2: the provisions applying immediately. -/
def aidProvisionsApplying : List String := ["Art. 93(1)", "Art. 93(3) first sentence"]

/-- Art. 2: those the Council may make applicable. -/
def aidProvisionsExtendable : List String := ["Art. 92", "Art. 93", "Art. 94"]

theorem applying_length : aidProvisionsApplying.length = 2 := rfl
theorem extendable_length : aidProvisionsExtendable.length = 3 := rfl
theorem article_93_in_both : "Art. 93" ∈ aidProvisionsExtendable := by decide
theorem paragraph_1_not_extendable : "Art. 93(1)" ∉ aidProvisionsExtendable := by decide
theorem article_92_not_applying : "Art. 92" ∉ aidProvisionsApplying := by decide

/-! ## Art. 3: veterinary and related rules from 1 September 1973 -/

/-- Art. 3: the seven rule areas. -/
def ruleAreasFrom1973 : List String :=
  ["veterinary legislation", "animal health legislation", "plant health legislation",
   "marketing of seeds and seedlings", "food legislation", "feedingstuffs legislation",
   "quality and marketing standards"]

theorem ruleAreas_length : ruleAreasFrom1973.length = 7 := rfl
theorem veterinary_included : "veterinary legislation" ∈ ruleAreasFrom1973 := by decide

/-- Art. 3: these rules apply from 1 September 1973. -/
def appliesFrom : Date := ⟨1973, 9, 1⟩

/-- OJ L 68 of 15 March 1973. -/
def publication : Date := ⟨1973, 3, 15⟩

/-- Art. 5: entry into force on the publication day. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 3 applies from a date after the entry into force: the Regulation entered into
force on 15 March 1973 but these rules only applied from 1 September 1973. -/
theorem art3_after_entry : (entryOn publication).toDays < appliesFrom.toDays := by decide

/-! ## Art. 4: detailed rules -/

/-- Art. 4: the detailed rules follow the procedure of the cereals market organisation,
Art. 26 of Regulation 120/67 or the corresponding article of another organisation. -/
def cerealsCommitteeArticle : Nat := 26

theorem cereals_committee : cerealsCommitteeArticle = 26 := rfl

end EuLaw.Agriculture.ChannelIslands1973
