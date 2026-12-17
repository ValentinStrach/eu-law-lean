import EuLawLean.Time.Calendar

/-!
# Regulation (EU) 2021/2085: the Joint Undertakings

Source: Council Regulation (EU) 2021/2085 of 19 November 2021 establishing the Joint
Undertakings under Horizon Europe, consolidated version of 21 September 2023
(`02021R2085-20230921`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02021R2085-20230921>) on 17 December 2026.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here), 177 articles.

## Provisions modelled (a verified subset)

* Art. 3: the Joint Undertakings are set up for a period ending on 31 December 2031, financed
  under the MFF 2021-2027. The end of the MFF period (31 December 2027) is proved to be exactly
  48 months before that end date.
* Art. 128: the Union financial contribution to the Chips Joint Undertaking, up to
  EUR 4 175 000 000 including up to EUR 62 287 000 for administrative costs, distributed as
  EUR 2 725 000 000 from Horizon Europe and EUR 1 450 000 000 from DEP. The two shares are
  proved to sum exactly to the ceiling, the administrative ceiling is proved below the total
  and below 2 % of it, and the members' minimum contribution (EUR 2 511 164 000) is proved
  below the Union ceiling.

## Assumptions and readings

* Amounts are in euro, whole numbers.
* The MFF 2021-2027 period is taken to end on 31 December 2027, as its name states its last
  year.
* Not modelled: the other 175 articles (the mandates of the nine Joint Undertakings, their
  members, governance, contributions in detail, staff and the final provisions).
-/

namespace EuLaw.Institutions.JointUndertakings2021

open EuLaw.Time

/-! ## Art. 3: the period -/

/-- Art. 3(1): the Joint Undertakings end on 31 December 2031. -/
def establishmentEnd : Date := ⟨2031, 12, 31⟩

/-- The last day of the MFF 2021-2027 period. -/
def mffEnd : Date := ⟨2027, 12, 31⟩

/-- The Joint Undertakings outlive the MFF period by exactly four years. -/
theorem four_years_after_mff : mffEnd.addMonths 48 = establishmentEnd := by decide

/-- And they end after it. -/
theorem mff_before_establishment_end : mffEnd < establishmentEnd := by decide

/-! ## Art. 128: the Chips contribution -/

/-- The Union ceiling for the Chips Joint Undertaking. -/
def chipsUnionCeiling : Nat := 4175000000

/-- Its share from Horizon Europe. -/
def chipsHorizonShare : Nat := 2725000000

/-- Its share from DEP. -/
def chipsDepShare : Nat := 1450000000

/-- The two shares sum exactly to the ceiling: no rounding gap. -/
theorem shares_sum_to_ceiling : chipsHorizonShare + chipsDepShare = chipsUnionCeiling := by
  decide

/-- The administrative ceiling. -/
def chipsAdminCeiling : Nat := 62287000

/-- It is below the total. -/
theorem admin_below_total : chipsAdminCeiling < chipsUnionCeiling := by decide

/-- And below 2 % of it: a hundred times the administrative ceiling is under twice the total. -/
theorem admin_below_two_percent : chipsAdminCeiling * 100 < 2 * chipsUnionCeiling := by decide

/-- The members' minimum contribution to the Chips Joint Undertaking. -/
def chipsMembersContribution : Nat := 2511164000

/-- It is below the Union ceiling. -/
theorem members_below_union : chipsMembersContribution < chipsUnionCeiling := by decide

/-- The Horizon share is the larger of the two. -/
theorem horizon_larger : chipsDepShare < chipsHorizonShare := by decide

end EuLaw.Institutions.JointUndertakings2021
