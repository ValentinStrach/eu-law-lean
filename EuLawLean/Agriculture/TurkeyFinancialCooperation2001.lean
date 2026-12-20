import EuLawLean.Time.Reg1182_71

/-!
# Council Regulation (EC) No 257/2001: financial cooperation with Turkey

Source: Council Regulation (EC) No 257/2001 of 22 January 2001 regarding the implementation of
measures to promote economic and social development in Turkey, OJ L 39, 9.2.2001, p. 1,
<https://eur-lex.europa.eu/eli/reg/2001/257/oj>, consolidated version 02001R0257-20051228,
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/02001R0257-20051228>) on
18 December 2026.

Checked figures and rules:
* Art. 1: the Community assists Turkey's economic and social development.
* Art. 2: the financial framework for 2000 to 2002 is EUR 135 million.
* Art. 3: the beneficiaries (State, regions, local authorities, public bodies including the
  customs administration, communities, business support organisations, cooperatives, civil
  society including NGOs), and the suspension where an essential element is lacking (Council
  decision by qualified majority).
* Art. 4(1): thirteen indicative areas (a) to (m).
* Art. 5(3): financing may cover investment except the purchase of buildings, and recurring
  costs; Art. 5(4): a partner contribution is sought, in kind for NGOs or community-based
  organisations.
* Art. 6(3): grants above EUR 2 million go to the MED Committee, the others only being
  informed one week before; Art. 6(4): an overrun of at most 20 % of the initial commitment
  needs no committee opinion, with the EUR 4 million figure for information or opinion.
* Art. 7(2): the committee opinion period is three months.
* Art. 8 and Art. 9: an annual exchange of views, and an annual report during the first quarter.
* Art. 10 and Art. 11: evaluation, and the overall assessment six months before the end of the
  three-year framework.
* Art. 12: entry into force on the third day following publication.

Assumptions and readings:
* Amounts are kept in cents (EUR 135 million is 13 500 000 000).
* The 20 % overrun rule is modelled by cross-multiplication, `100 * overrun ≤ 20 * initial`.
* The third-day period is a Regulation (EEC, Euratom) No 1182/71 period.
-/

namespace EuLaw.Agriculture.TurkeyFinancialCooperation2001

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 2: the financial framework -/

/-- Art. 2: the financial framework, in cents.
-/
def budgetCents : Nat := 13500000000

/-- Art. 2: a third of the budget, the average per year of the three-year framework.
-/
theorem annual_average : budgetCents / 3 = 4500000000 := by decide

/-- Art. 2: the framework's first day.
-/
def frameworkStart : Date := ⟨2000, 1, 1⟩

/-- Art. 2: the framework's last day.
-/
def frameworkEnd : Date := ⟨2002, 12, 31⟩

theorem framework_nonempty : frameworkStart.toDays < frameworkEnd.toDays := by decide

/-! ## Art. 3: the beneficiaries -/

/-- A sample of the beneficiaries named in Art. 3(1), including the customs administration.
-/
def beneficiarySample : List String :=
  ["Turkish State", "local authorities", "customs administration",
   "non-governmental organisations"]

theorem beneficiaries_distinct : beneficiarySample.eraseDups.length = 4 := by decide

theorem customs_administration_included : "customs administration" ∈ beneficiarySample := by
  decide

/-! ## Art. 4: the thirteen areas -/

/-- Art. 4(1): the thirteen indicative areas, by letter.
-/
def indicativeAreas : List String :=
  ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m"]

theorem indicativeAreas_count : indicativeAreas.length = 13 := rfl

theorem indicativeAreas_distinct : indicativeAreas.eraseDups.length = 13 := by decide

/-! ## Art. 5: financing -/

/-- Art. 5(3): investment may be financed except the purchase of buildings.
-/
def mayFinanceInvestment (purchaseOfBuildings : Bool) : Bool :=
  !purchaseOfBuildings

theorem buildings_not_financed : mayFinanceInvestment true = false := rfl

theorem other_investment_financed : mayFinanceInvestment false = true := rfl

/-- Art. 5(4): a contribution in kind may be made where the partner is an NGO or a
community-based organisation.
-/
def inKindAllowed (ngoOrCommunityBased : Bool) : Bool :=
  ngoOrCommunityBased

theorem in_kind_for_ngo : inKindAllowed true = true := rfl

theorem cash_from_others : inKindAllowed false = false := rfl

/-! ## Art. 6: the committee thresholds -/

/-- Art. 6(3): the grant threshold, in cents (EUR 2 million).
-/
def grantThresholdCents : Nat := 200000000

/-- Art. 6(3): a grant needs the committee when it is strictly above EUR 2 million.
-/
def needsCommittee (grantCents : Nat) : Bool :=
  decide (grantThresholdCents < grantCents)

theorem at_threshold_informed_only : needsCommittee 200000000 = false := by decide

theorem above_threshold_committee : needsCommittee 200000001 = true := by decide

/-- Art. 6(4): the additional commitment threshold, in cents (EUR 4 million).
-/
def additionalThresholdCents : Nat := 400000000

/-- Art. 6(3) and (4): the grant threshold is lower than the additional commitment one.
-/
theorem grant_threshold_lower : grantThresholdCents < additionalThresholdCents := by decide

/-- Art. 6(4): an overrun within 20 % of the initial commitment.
-/
def withinTwentyPercent (overrun initial : Nat) : Bool :=
  decide (100 * overrun ≤ 20 * initial)

theorem exactly_twenty_percent : withinTwentyPercent 200 1000 = true := by decide

theorem above_twenty_percent : withinTwentyPercent 201 1000 = false := by decide

/-! ## Art. 7: the committee -/

/-- Art. 7(2): the opinion period, three months, as a Reg 1182/71 period.
-/
def committeeOpinionDeadline (consulted : Date) : Nat :=
  periodEnd [] consulted (.months 3)

/-- Art. 7(2): the period never ends before three months.
-/
theorem committee_not_before_three_months (d : Date) :
    (d.addMonths 3).toDays ≤ committeeOpinionDeadline d := by
  have h := lastDay_le_periodEnd [] d (.months 3)
  simpa [Period.lastDay, committeeOpinionDeadline] using h

/-! ## Art. 9 and Art. 11: the first quarter and the six months before the end -/

/-- Art. 9: the report comes during the first quarter.
-/
def firstQuarterMonths : List Nat := [1, 2, 3]

theorem firstQuarter_count : firstQuarterMonths.length = 3 := rfl

/-- Art. 11: the assessment date, six months before the end of the framework.
-/
def assessmentDate : Date := ⟨2002, 7, 1⟩

/-- Art. 11: six months after the assessment date is the start of 2003.
-/
theorem six_months_before_end : assessmentDate.addMonths 6 = ⟨2003, 1, 1⟩ := by
  decide

/-- Art. 11: the assessment comes before the end of the framework.
-/
theorem assessment_before_end : assessmentDate.toDays < frameworkEnd.toDays := by
  decide

/-! ## Art. 12: entry into force -/

/-- Publication date, from the OJ reference ("L 039, 09/02/2001").
-/
def publicationDate : Date := ⟨2001, 2, 9⟩

/-- Art. 12: the third-day period.
-/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 3)

/-- Art. 12: the period never ends before the third day.
-/
theorem entry_not_before_third_day : publicationDate.toDays + 3 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 3

/-- Adoption date, from the title ("22 January 2001").
-/
def adoptionDate : Date := ⟨2001, 1, 22⟩

/-- Art. 12: entry into force comes after adoption.
-/
theorem entry_after_adoption : adoptionDate.toDays < entryDay := by
  decide

end EuLaw.Agriculture.TurkeyFinancialCooperation2001
