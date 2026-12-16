import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Regional differentiation of the agricultural measures: Council Directive
73/440/EEC

Source: Council Directive 73/440/EEC of 19 November 1973 on the general provisions
for the regional differentiation of certain measures provided for in the agricultural
structural Directives, OJ L 347, 17.12.1973, p. 61, ELI
<http://data.europa.eu/eli/dir/1973/440/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): where Member States apply Art. 1(2) second indent of Directives 72/159/EEC
  and 72/160/EEC, at least 75 % of the utilized agricultural area of the region, for
  those for whom farming is the main occupation, must already be in farms meeting the
  income conditions of Art. 4(1) of Directive 72/159/EEC.
* Art. 1(2): the second indent of 72/160 may also apply where, over a reference period of
  at least one year, 70 % or more of the released land has not been used.
* Art. 1(3): the rule also applies where the region is officially no longer intended for
  agricultural purposes.
* Art. 1(4): the socio-economic guidance measures apply only where neither 72/159 nor
  72/160 applies.
* Art. 2 and Art. 3: the differentiation criteria, low agricultural income or a
  significant disparity with comparable income.
* Art. 3(2): the differentiated amounts apply to farmers over 65, between 55 and 65,
  under 55, for all three groups or two of them.
* Art. 4: the emphasis on guidance and skills for the regions with low income or a
  significant disparity.
* Art. 5: each Member State defines the regions.
* Art. 6: addressed to the Member States, all of them.

Assumptions: shares in basis points, 7500 = 75 %. Not modelled: the content of the
three 1972 structural Directives.
-/

namespace EuLaw.Agriculture.RegionalDifferentiation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The area threshold (Art. 1(1)) -/

/-- Art. 1(1): at least 75 % of the utilized agricultural area, in basis points. -/
def mainOccupationThresholdBp : Nat := 7500

/-- Art. 1(1): whether a region's share qualifies. -/
def areaQualifies (shareBp : Nat) : Bool := decide (mainOccupationThresholdBp ≤ shareBp)

/-- Art. 1(1): at exactly 75 %, qualified. -/
theorem at_75 : areaQualifies 7500 = true := by decide

/-- Art. 1(1): at 74,99 %, not. -/
theorem at_7499 : areaQualifies 7499 = false := by decide

/-- Art. 1(1): a fully qualifying region. -/
theorem at_100 : areaQualifies 10000 = true := by decide

/-! ## The released-land threshold (Art. 1(2)(b)) -/

/-- Art. 1(2)(b): 70 % or more of the released land unused, in basis points. -/
def unusedThresholdBp : Nat := 7000

/-- Art. 1(2)(b): whether the released land share qualifies. -/
def releasedQualifies (shareBp : Nat) : Bool := decide (unusedThresholdBp ≤ shareBp)

/-- The 70 % boundary, accepted. -/
theorem released_at_70 : releasedQualifies 7000 = true := by decide

/-- Just below, refused. -/
theorem released_at_6999 : releasedQualifies 6999 = false := by decide

/-- The two thresholds: the main-occupation one is the higher. -/
theorem thresholds_ordered : unusedThresholdBp < mainOccupationThresholdBp := by decide

/-- A share between the two qualifies for the released-land rule but not for the
    main-occupation one. -/
theorem between :
    releasedQualifies 7200 = true ∧ areaQualifies 7200 = false := by decide

/-- Art. 1(2)(b): the reference period is at least one year. -/
def referencePeriodOk (months : Nat) : Bool := decide (12 ≤ months)

/-- Twelve months suffice. -/
theorem twelve_ok : referencePeriodOk 12 = true := by decide

/-- Eleven do not. -/
theorem eleven_not : referencePeriodOk 11 = false := by decide

/-! ## The age groups (Art. 3(2)) -/

/-- The three age groups of farmers. -/
def ageGroups : List String := ["over 65", "55 to 65", "under 55"]

/-- Three groups. -/
theorem age_count : ageGroups.length = 3 := rfl

/-- The groups are distinct. -/
theorem age_distinct : ageGroups.eraseDups.length = 3 := by decide

/-- The amounts may be differentiated for all three groups or two of them. -/
def combinationAllowed (groupsChosen : Nat) : Bool := decide (2 ≤ groupsChosen ∧ groupsChosen ≤ 3)

/-- Two groups are allowed. -/
theorem two_allowed : combinationAllowed 2 = true := by decide

/-- Three are. -/
theorem three_allowed : combinationAllowed 3 = true := by decide

/-- One is not. -/
theorem one_not : combinationAllowed 1 = false := by decide

/-- Four cannot be chosen, there being only three groups. -/
theorem four_not : combinationAllowed 4 = false := by decide

/-! ## Mutual exclusion (Art. 1(4)) -/

/-- Art. 1(4): the guidance measures apply where neither of the other two Directives
    applies. -/
def guidanceApplies (d159 d160 : Bool) : Bool := !d159 && !d160

/-- With neither, it applies. -/
theorem neither : guidanceApplies false false = true := by decide

/-- With one of them, it does not. -/
theorem not_with_159 : guidanceApplies true false = false := by decide

/-! ## Regions and addressees (Arts. 5 and 6) -/

/-- Art. 5: the regions are defined by each Member State, not by the Commission. -/
def regionDefiner : String := "Member State"

/-- Art. 5: a definer other than the Commission. -/
theorem not_commission : regionDefiner ≠ "Commission" := by decide

/-- Art. 6: the addressees are the Member States, all of them, unlike the per-country
    lists of less-favoured areas. -/
def addressees : List String := ["Member States"]

/-- One class, plural, covering all of them. -/
theorem all_addressed : addressees = ["Member States"] := rfl

end EuLaw.Agriculture.RegionalDifferentiation
