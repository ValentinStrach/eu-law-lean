import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 764/2000: intensifying the EC-Turkey customs union

Source: Council Regulation (EC) No 764/2000 of 10 April 2000 regarding the implementation
of measures to intensify the EC-Turkey customs union, OJ L 94, 14.4.2000, p. 1, ELI
<http://data.europa.eu/eli/reg/2000/764/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32000R0764>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  financing period ended in 2002, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 12, partly)

* Art. 1: the objective, assisting Turkey in preparing for accession, recorded.
* Art. 2: the EUR 15 million reference amount for 2000 to 2002, in cents, proved to be a
  three-year amount of 5 million a year.
* Art. 3: the beneficiaries as data, the Turkish State and regions plus seven other kinds
  of body, nine in all.
* Art. 4: the ten cooperation areas (a) to (j), an illustrative list.
* Art. 5: the form of support (grants) recorded.
* Art. 6: the Commission administering the operations under the Financial Regulation.
* Art. 7: the MED Committee of Regulation 1488/96, with the two articles of Decision
  1999/468/EC referenced as data.
* Art. 8: the yearly exchange of views and the information of the European Parliament,
  recorded.
* Art. 9: the annual report during the first quarter, the deadline of 31 March of the
  following year modelled, with the last day proved in time and the next day late.
* Art. 10: the evaluation duty, recorded.
* Art. 11: the overall assessment due by 30 June 2002, proved to come before the end of
  the 2002 financing year.
* Art. 12: entry into force on the twentieth day following the 14 April 2000 publication,
  computed to 4 May 2000.

## Assumptions and readings

* Amounts are in cents.
-/

namespace EuLaw.ExternalRelations.TurkeyCustomsUnion2000

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 2: the financial amount -/

def amountCents : Nat := 1500000000

/-- Fifteen million euro, over the three years 2000 to 2002. -/
theorem three_year_split : amountCents = 3 * 500000000 := by decide

/-- The period covered is three years. -/
def financingYears : List Nat := [2000, 2001, 2002]

theorem financingYears_length : financingYears.length = 3 := rfl

/-- The last financing year ends on 31 December 2002. -/
def financingEnd : Date := ⟨2002, 12, 31⟩

/-! ## Art. 3 and Art. 7 -/

/-- Art. 3: the beneficiaries, the Turkish State and regions and seven other kinds of
body. -/
def beneficiaries : List String :=
  ["Turkish State", "regions", "local authorities", "regional organisations",
   "public agencies", "local or traditional communities", "business support organisations",
   "cooperatives", "civil society"]

theorem beneficiaries_length : beneficiaries.length = 9 := rfl
theorem civil_society_included : "civil society" ∈ beneficiaries := by decide

/-- Art. 7: the MED Committee of Regulation 1488/96 and the articles of Decision
1999/468/EC referenced. -/
def committeeRegulation : String := "1488/96"
def decisionArticles : List Nat := [4, 7]

theorem decisionArticles_length : decisionArticles.length = 2 := rfl
theorem art4_included : 4 ∈ decisionArticles := by decide

/-! ## Art. 9 and Art. 11: the report deadlines -/

/-- Art. 9: the annual report on the operations of a year is due during the first quarter
of the following year, by 31 March.
-/
def quarterlyDeadline (year : Nat) : Date := ⟨year + 1, 3, 31⟩

def inTime (deadline d : Date) : Bool := decide (d.toDays ≤ deadline.toDays)

theorem report_last_day : inTime (quarterlyDeadline 2000) ⟨2001, 3, 31⟩ = true := by decide
theorem report_next_day_late : inTime (quarterlyDeadline 2000) ⟨2001, 4, 1⟩ = false := by decide

/-- Art. 11: the overall assessment is due by 30 June 2002. -/
def assessmentDeadline : Date := ⟨2002, 6, 30⟩

/-- It comes before the end of the 2002 financing year: the assessment covers a period
still running.
-/
theorem assessment_before_financing_end : assessmentDeadline < financingEnd := by decide

/-! ## Art. 12: entry into force -/

/-- OJ L 94 of 14 April 2000. -/
def publication : Date := ⟨2000, 4, 14⟩

/-- Art. 12: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 20)

theorem entryIntoForce_eq : entryOn publication = ⟨2000, 5, 4⟩ := by decide

theorem entry_after_publication : publication < entryOn publication := by decide

/-- Entry precedes the assessment deadline by two years. -/
theorem entry_before_assessment : entryOn publication < assessmentDeadline := by decide

/-! ## Completion: Art. 4 (cooperation areas) -/

/-- Art. 4: the areas (a) to (j) in which projects and operations may in particular be
financed. -/
inductive CooperationArea where
  | legislativeAlignment
  | singleMarketAccess
  | capitalMovements
  | customsUnion
  | agriculturalPolicy
  | veterinaryPlantHealth
  | communityProgrammes
  | competitionConsumerInfoSociety
  | justiceHomeAffairs
  | democracyRuleOfLaw
  deriving DecidableEq, Repr

def cooperationAreas : List CooperationArea :=
  [.legislativeAlignment, .singleMarketAccess, .capitalMovements, .customsUnion,
   .agriculturalPolicy, .veterinaryPlantHealth, .communityProgrammes,
   .competitionConsumerInfoSociety, .justiceHomeAffairs, .democracyRuleOfLaw]

theorem cooperationAreas_length : cooperationAreas.length = 10 := rfl

/-- Art. 4: the list is illustrative ("in particular"): a project outside it may still be
financed if it serves the Regulation's objectives (input). -/
def financeable (area : Option CooperationArea) (servesObjectives : Bool) : Bool :=
  area.isSome || servesObjectives

end EuLaw.ExternalRelations.TurkeyCustomsUnion2000
