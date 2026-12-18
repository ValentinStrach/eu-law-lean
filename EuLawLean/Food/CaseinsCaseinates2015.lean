import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2015/2203: caseins and caseinates for human consumption

Source: Directive (EU) 2015/2203 of the European Parliament and of the Council of 25 November
2015 on the approximation of the laws of the Member States relating to caseins and caseinates
intended for human consumption and repealing Council Directive 83/417/EEC, OJ L 314, 1.12.2015,
p. 1, <https://eur-lex.europa.eu/eli/dir/2015/2203/oj>, text of CELEX 32015L2203 retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/32015L2203>) on 18 December 2026. The act
was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: scope, caseins and caseinates intended for human consumption and their mixtures.
* Art. 2: the three defined products, edible acid casein, edible rennet casein and edible
  caseinate.
* Art. 3: marketing under the defined names only if compliant with the Directive and the
  Annexes I and II standards, and non-compliant products not used for food.
* Art. 4(1): the six labelling particulars (name with cation, mixture details, net quantity,
  operator, third-country origin, lot or production date), four of which may be in an
  accompanying document; Art. 4(2): marketing prohibited without a language easily understood,
  unless the operator provides the information otherwise; Art. 4(3): the protein content may be
  marked where the minimum is exceeded.
* Art. 5 and Art. 6: delegated acts for the Annex standards, for five years from 21 December
  2015, a report nine months before the end, opposition three months before the end, a
  two-month objection period for each delegated act, extendable by two months, and the
  revocation not affecting acts already in force.
* Art. 7: transposition by 22 December 2016; Art. 8: Directive 83/417/EEC repealed with effect
  from 22 December 2016; Art. 9: entry into force on the twentieth day following publication.
* Art. 10: addressed to the Member States (recorded).
* Annexes: edible acid casein, edible rennet casein and edible caseinate standards, notably a
  maximum moisture of 12, 12 and 8 % by weight, a minimum milk protein content of 90, 84 and
  88 % by weight of the dried extract, a maximum milk fat of 2 %, a maximum anhydrous lactose of
  1 %, a maximum lead content of 0,75 mg/kg, and a pH of caseinates between 6,0 and 8,0.

Assumptions and readings:
* Percentages are kept in basis points of a percent (12 % is 1200), lead in thousandths of a
  milligram per kilogram (0,75 mg is 750), pH in tenths.
* Only the composition and contaminant parameters checked above are modelled: acidity, ash,
  sediment, organoleptic characteristics, processing aids and the additive lists of the Annexes
  are not.
-/

namespace EuLaw.Food.CaseinsCaseinates2015

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: the three products -/

/-- Art. 2: the defined milk products. -/
inductive MilkProduct where
  | acidCasein
  | rennetCasein
  | caseinate
  deriving DecidableEq, Repr

/-- Art. 2: the three definitions (a), (b) and (c). -/
def definedProducts : List MilkProduct := [.acidCasein, .rennetCasein, .caseinate]

theorem definedProducts_count : definedProducts.length = 3 := rfl

theorem definedProducts_distinct : definedProducts.eraseDups.length = 3 := by decide

/-! ## Art. 3: marketing and use -/

/-- Art. 3(a): the defined products are marketed under their names only if compliant. -/
def mayMarket (compliant : Bool) : Bool := compliant

/-- Art. 3(b): non-compliant caseins and caseinates are not used for food. -/
def mayUseForFood (compliant : Bool) : Bool := compliant

theorem non_compliant_not_marketed : mayMarket false = false := rfl

theorem non_compliant_not_food : mayUseForFood false = false := rfl

/-! ## Art. 4: labelling -/

/-- Art. 4(1): the six particulars. -/
inductive LabelParticular where
  | productName
  | mixtureDetails
  | netQuantity
  | operator
  | origin
  | lotOrProductionDate
  deriving DecidableEq, Repr

/-- Art. 4(1), points (a) to (f): the six particulars. -/
def labelParticulars : List LabelParticular :=
  [.productName, .mixtureDetails, .netQuantity, .operator, .origin, .lotOrProductionDate]

theorem labelParticulars_count : labelParticulars.length = 6 := rfl

theorem labelParticulars_distinct : labelParticulars.eraseDups.length = 6 := by decide

/-- Art. 4(1), second subparagraph: the particulars that may be in an accompanying document
(the protein content of mixtures is part of the mixture details). -/
def canBeInAccompanyingDocument : List LabelParticular :=
  [.mixtureDetails, .netQuantity, .operator, .origin]

theorem accompanying_count : canBeInAccompanyingDocument.length = 4 := rfl

/-- Every particular allowed in the document is a required particular. -/
theorem accompanying_subset :
    ∀ d, d ∈ canBeInAccompanyingDocument → d ∈ labelParticulars := by
  intro d hd
  simp [canBeInAccompanyingDocument] at hd
  simp [labelParticulars]
  rcases hd with rfl | rfl | rfl | rfl <;> simp

/-- The product name is never allowed in the accompanying document alone, since it is not in
the list.
-/
theorem productName_not_in_document :
    LabelParticular.productName ∉ canBeInAccompanyingDocument := by decide

/-- Art. 4(2): marketing is allowed with a language easily understood or if the operator
provides the information by other means. -/
def mayMarketLabelled (understoodLanguage otherMeans : Bool) : Bool :=
  understoodLanguage || otherMeans

theorem no_market_without_language_or_other_means :
    mayMarketLabelled false false = false := rfl

theorem market_with_understood_language : mayMarketLabelled true false = true := rfl

theorem market_with_other_means : mayMarketLabelled false true = true := rfl

/-- Art. 4(3): the minimum protein content is exceeded. -/
def exceedsMinimum (minBp valueBp : Nat) : Bool :=
  decide (minBp < valueBp)

theorem at_minimum_not_exceeded : exceedsMinimum 9000 9000 = false := by decide

theorem above_minimum_exceeded : exceedsMinimum 9000 9001 = true := by decide

/-! ## Annexes: the standards -/

/-- One product's standard, the modelled parameters. -/
structure Standard where
  /-- Maximum moisture, basis points of a percent. -/
  moistureMaxBp : Nat
  /-- Minimum milk protein content on the dried extract, basis points. -/
  proteinMinBp : Nat
  /-- Maximum milk fat, basis points. -/
  fatMaxBp : Nat
  /-- Maximum anhydrous lactose, basis points. -/
  lactoseMaxBp : Nat
  /-- Maximum lead, thousandths of a milligram per kilogram. -/
  leadMaxThousandthsMg : Nat
  deriving DecidableEq, Repr

/-- Annex I, Section I: edible acid caseins. -/
def acidCaseinStandard : Standard :=
  ⟨1200, 9000, 200, 100, 750⟩

/-- Annex I, Section II: edible rennet caseins. -/
def rennetCaseinStandard : Standard :=
  ⟨1200, 8400, 200, 100, 750⟩

/-- Annex II: edible caseinates. -/
def caseinateStandard : Standard :=
  ⟨800, 8800, 200, 100, 750⟩

/-- Caseinates tolerate less moisture than either casein. -/
theorem caseinate_moisture_lowest :
    caseinateStandard.moistureMaxBp < acidCaseinStandard.moistureMaxBp ∧
    caseinateStandard.moistureMaxBp < rennetCaseinStandard.moistureMaxBp := by
  decide

/-- Rennet casein has the lowest minimum protein content. -/
theorem rennet_protein_lowest :
    rennetCaseinStandard.proteinMinBp < acidCaseinStandard.proteinMinBp ∧
    rennetCaseinStandard.proteinMinBp < caseinateStandard.proteinMinBp := by
  decide

/-- The three products share the same maximum fat content. -/
theorem fat_same :
    acidCaseinStandard.fatMaxBp = rennetCaseinStandard.fatMaxBp ∧
    rennetCaseinStandard.fatMaxBp = caseinateStandard.fatMaxBp := by
  decide

/-- The three products share the same maximum lead content. -/
theorem lead_same :
    acidCaseinStandard.leadMaxThousandthsMg = rennetCaseinStandard.leadMaxThousandthsMg ∧
    rennetCaseinStandard.leadMaxThousandthsMg = caseinateStandard.leadMaxThousandthsMg := by
  decide

/-- Annex II: the pH range of caseinates, in tenths. -/
def caseinatePhMin : Nat := 60

/-- Annex II: the upper pH bound. -/
def caseinatePhMax : Nat := 80

theorem ph_range_nonempty : caseinatePhMin < caseinatePhMax := by decide

/-! ## Art. 5 and Art. 6: the delegation -/

/-- Art. 6(2): the length of the delegation, in years. -/
def delegationYears : Nat := 5

/-- Art. 6(2): the delegation starts on 21 December 2015. -/
def delegationStart : Date := ⟨2015, 12, 21⟩

/-- Art. 6(2): the end of the first five-year period. -/
def delegationEnd : Date := delegationStart.addMonths (12 * delegationYears)

/-- Art. 6(2): the report comes nine months before the end. -/
theorem report_nine_months_before_end :
    (⟨2020, 3, 21⟩ : Date).addMonths 9 = delegationEnd := by
  decide

/-- Art. 6(2): the opposition deadline is three months before the end. -/
theorem opposition_three_months_before_end :
    (⟨2020, 9, 21⟩ : Date).addMonths 3 = delegationEnd := by
  decide

/-- Art. 6(5): the objection period of two months for a delegated act, as a Reg 1182/71
period. -/
def objectionDeadline (notified : Date) : Nat :=
  periodEnd [] notified (.months 2)

/-- Art. 6(5): the objection period never ends before two months after notification. -/
theorem objection_not_before_two_months (notified : Date) :
    (notified.addMonths 2).toDays ≤ objectionDeadline notified := by
  have h := lastDay_le_periodEnd [] notified (.months 2)
  simpa [Period.lastDay, objectionDeadline] using h

/-! ## Art. 7 to Art. 9: transposition, repeal and entry into force -/

/-- Publication date, from the OJ header ("1.12.2015"). -/
def publicationDate : Date := ⟨2015, 12, 1⟩

/-- Art. 9: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .twentiethDay)

/-- Art. 9: entry into force is 20 days after publication. -/
theorem entry_twentieth_day : entryDate.toDays = publicationDate.toDays + 20 :=
  entryIntoForce_offset publicationDate .twentiethDay 20 rfl

/-- Art. 6(2): the delegation starts on the day of entry into force. -/
theorem delegation_starts_at_entry :
    entryDate.toDays = delegationStart.toDays := by
  rw [entry_twentieth_day]
  decide

/-- Art. 7: the transposition deadline. -/
def transpositionDeadline : Date := ⟨2016, 12, 22⟩

/-- Art. 8: the repeal of Directive 83/417/EEC takes effect on the same date. -/
def repealEffective : Date := ⟨2016, 12, 22⟩

theorem repeal_same_day_as_transposition : repealEffective = transpositionDeadline := rfl

/-- Art. 9 and Art. 7: entry into force precedes the transposition deadline. -/
theorem entry_before_transposition :
    entryDate.toDays < transpositionDeadline.toDays := by
  decide

end EuLaw.Food.CaseinsCaseinates2015
