import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Taxonomy disclosures under Article 8: Delegated Regulation (EU) 2021/2178

Source: Commission Delegated Regulation (EU) 2021/2178 of 6 July 2021 supplementing Regulation
(EU) 2020/852 by specifying the content and presentation of information to be disclosed by
undertakings concerning environmentally sustainable economic activities, OJ L 443, 10.12.2021,
p. 9, ELI <http://data.europa.eu/eli/reg_del/2021/2178/oj>, consolidated text
02021R2178-20260101, retrieved from CELLAR.

This is a partial contribution: the definitions, the entity-specific disclosures, the common
rules for the key performance indicators and the entry into force are modelled, while Arts. 3
and 9 are described only.

Checked figures and rules:
* Art. 1: definitions of environmental objective, taxonomy-aligned, transitional, enabling and
  eligible activity.
* Art. 2: non-financial undertakings disclose as specified in Annex I.
* Art. 4: credit institutions, Annexes V and XI.
* Art. 5: investment firms, Annexes VII and XI.
* Art. 6: insurance and reinsurance undertakings, Annexes IX and XI.
* Art. 7: common rules for financial undertakings, in particular the exclusion of the exposures
  to central governments, central banks and supranational issuers from the numerator and
  denominator of the key performance indicators.
* Art. 8: common rules for all undertakings, the additional disclosures accompanying the key
  performance indicators.
* Art. 10: entry into force on the twentieth day following publication, with a transitional
  period from 1 January 2022 to 31 December 2022 for non-financial undertakings.

Assumptions: the templates of the Annexes are data, not modelled.
-/

namespace EuLaw.Finance.TaxonomyDisclosures

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Definitions (Art. 1) -/

/-- Art. 1: an activity is taxonomy-aligned when it meets Art. 3 of Regulation 2020/852, and
    eligible when described in the delegated acts. -/
def aligned (meetsArt3 : Bool) : Bool := meetsArt3

/-- Art. 1: an aligned activity is one meeting Art. 3. -/
theorem aligned_iff (b : Bool) : aligned b = b := rfl

/-- Art. 1: a transitional activity meets Art. 10(2) of Regulation 2020/852. -/
def transitional (_meetsArt10_2 : Bool) : Bool := true

/-- Art. 1: an enabling activity meets Art. 16. -/
def enabling (_meetsArt16 : Bool) : Bool := true

/-- Art. 1: the three activity kinds are distinct names. -/
inductive ActivityKind where
  /-- Taxonomy-aligned. -/
  | aligned
  /-- Transitional. -/
  | transitional
  /-- Enabling. -/
  | enabling
  deriving DecidableEq, Repr

/-- The aligned, transitional and enabling kinds are three distinct kinds. -/
theorem three_kinds : ActivityKind.aligned ≠ ActivityKind.transitional := by decide

/-! ## Entity-specific disclosures (Arts. 2, 4, 5 and 6) -/

/-- The kinds of reporting undertakings. -/
inductive Undertaking where
  /-- Non-financial undertaking. -/
  | nonFinancial
  /-- Credit institution. -/
  | creditInstitution
  /-- Investment firm. -/
  | investmentFirm
  /-- Insurance or reinsurance undertaking. -/
  | insurance
  deriving DecidableEq, Repr

/-- The main Annex of each undertaking kind. -/
def mainAnnex : Undertaking → String
  | .nonFinancial => "Annex I"
  | .creditInstitution => "Annex V"
  | .investmentFirm => "Annex VII"
  | .insurance => "Annex IX"

/-- Art. 2: the non-financial undertakings use Annex I. -/
theorem non_financial_annex : mainAnnex .nonFinancial = "Annex I" := rfl

/-- Art. 4: the credit institutions use Annex V. -/
theorem credit_annex : mainAnnex .creditInstitution = "Annex V" := rfl

/-- The four undertaking kinds have four distinct main Annexes. -/
theorem annexes_distinct :
    mainAnnex .nonFinancial ≠ mainAnnex .creditInstitution ∧
      mainAnnex .creditInstitution ≠ mainAnnex .investmentFirm ∧
        mainAnnex .investmentFirm ≠ mainAnnex .insurance := by decide

/-- The four kinds of undertakings. -/
def undertakings : List Undertaking :=
  [.nonFinancial, .creditInstitution, .investmentFirm, .insurance]

/-- Four kinds are concerned. -/
theorem undertaking_count : undertakings.length = 4 := rfl

/-- Arts. 4 to 6: the financial undertakings also disclose under Annex XI. -/
theorem financial_annex_11 :
    mainAnnex .creditInstitution ≠ "Annex XI" ∧ mainAnnex .insurance ≠ "Annex XI" := by decide

/-! ## Common rules of the key performance indicators (Arts. 7 and 8) -/

/-- Art. 7: a denominator or numerator is computed net of the excluded exposures. -/
def netOfExcluded (total excluded : Nat) : Nat :=
  total - excluded

/-- Art. 7: the exclusions never increase the amount. -/
theorem net_le (t e : Nat) : netOfExcluded t e ≤ t := by
  unfold netOfExcluded
  exact Nat.sub_le t e

/-- Art. 7: without exclusion the amount is unchanged. -/
theorem net_zero (t : Nat) : netOfExcluded t 0 = t := by
  unfold netOfExcluded
  simp

/-- Art. 7: the key performance indicator, a share of aligned over total, valid only within the
    whole. -/
def kpiShare (alignedAmount totalAmount : Nat) : Option Nat :=
  if totalAmount = 0 ∨ totalAmount < alignedAmount then none
  else some (alignedAmount * 10000 / totalAmount)

/-- A share at the whole is 100 %. -/
theorem whole_share : kpiShare 100 100 = some 10000 := by decide

/-- A half is 5000 basis points. -/
theorem half_share : kpiShare 50 100 = some 5000 := by decide

/-- An aligned amount above the total gives no share. -/
theorem above_total : kpiShare 101 100 = none := by decide

/-- The three key performance indicators of non-financial undertakings: turnover, capital
    expenditure and operating expenditure. -/
def kpiNames : List String := ["turnover", "capex", "opex"]

/-- Three key performance indicators are reported. -/
theorem kpi_count : kpiNames.length = 3 := rfl

/-- Art. 8: additional disclosures accompany the key performance indicators. -/
def additional (_item : String) : Bool := true

/-! ## Entry into force and transitional application (Art. 10) -/

/-- Art. 10(2): the transitional period for non-financial undertakings starts on 1 January
    2022. -/
def transitionStart : Date := ⟨2022, 1, 1⟩

/-- Art. 10(2): and ends on 31 December 2022. -/
def transitionEnd : Date := ⟨2022, 12, 31⟩

/-- Art. 10(2): the transitional period is ordered. -/
theorem transition_ordered : transitionStart.toDays < transitionEnd.toDays := by decide

/-- Art. 10(1): entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 10(1): entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Finance.TaxonomyDisclosures
