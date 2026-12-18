import EuLawLean.Time.Calendar

/-!
# Date of application of the tariff reductions under the EEC-Israel Agreement:
Council Regulation (EEC) No 2109/75

Source: Regulation (EEC) No 2109/75 of the Council of 11 August 1975 fixing the date of
application of the tariff reductions provided for in Articles 8 and 9 of Protocol 1 to the
Agreement between the European Economic Community and the State of Israel for certain
agricultural products, OJ L 215, 13.8.1975, p. 3, ELI
<http://data.europa.eu/eli/reg/1975/2109/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the tariff reductions of Arts. 8 and 9 of Protocol 1 apply from 1 September 1975,
  subject to the provisions of Art. 9, for the listed products of CCT headings 20.02, 20.06
  and 20.07 (tomato concentrates, citrus purée and pulp, concentrated citrus juices, orange
  juice, tomato juice, peeled tomatoes).
* Art. 2: entry into force on the third day following publication: published on
  13 August 1975, in force on 16 August 1975.

Assumptions: duty rates in basis points. Not modelled: the tariff schedule of Protocol 1.
-/

namespace EuLaw.Customs.IsraelAgricultural1975

open EuLaw.Time

/-! ## The reductions (Art. 1) -/

/-- The two Protocol articles whose reductions apply, 8 and 9. -/
def protocolArticles : List Nat := [8, 9]

/-- Two of them. -/
theorem articles_count : protocolArticles.length = 2 := rfl

/-- The three CCT headings of the products listed. -/
def cctHeadings : List String := ["20.02", "20.06", "20.07"]

/-- Three headings. -/
theorem headings_count : cctHeadings.length = 3 := rfl

/-- They are distinct. -/
theorem headings_distinct : cctHeadings.eraseDups.length = 3 := by decide

/-- The reduction of a duty, in basis points, truncated at zero. -/
def reducedDuty (rate reductionBp : Nat) : Nat :=
  rate - reductionBp

/-- A full reduction brings the duty to zero. -/
theorem full_reduction : reducedDuty 1200 1200 = 0 := rfl

/-- A reduction larger than the duty also gives zero (saturating subtraction). -/
theorem over_reduction : reducedDuty 1200 1500 = 0 := rfl

/-- A partial one leaves the difference. -/
theorem partial_reduction : reducedDuty 1200 500 = 700 := rfl

/-- The reduction applies only where the condition of Art. 9 of Protocol 1 is met (Art. 1). -/
def reductionApplies (art9ConditionMet : Bool) : Bool :=
  art9ConditionMet

/-- With the condition. -/
theorem applies_yes : reductionApplies true = true := rfl

/-- Without it. -/
theorem applies_no : reductionApplies false = false := rfl

/-! ## Dates (Arts. 1 and 2) -/

/-- The application date, 1 September 1975. -/
def appliesFrom : Date := ⟨1975, 9, 1⟩

/-- The publication, 13 August 1975 (OJ L 215). -/
def publishedOn : Date := ⟨1975, 8, 13⟩

/-- The entry into force, the third day following publication. -/
def inForceOn : Date := ⟨1975, 8, 16⟩

/-- Published after the 11 August adoption. -/
theorem adopted_before : (⟨1975, 8, 11⟩ : Date).toDays < publishedOn.toDays := by decide

/-- Entry after publication. -/
theorem entry_after : publishedOn.toDays < inForceOn.toDays := by decide

/-- The reductions apply later than the entry into force, so no retroactive effect. -/
theorem application_after_entry : inForceOn.toDays < appliesFrom.toDays := by decide

end EuLaw.Customs.IsraelAgricultural1975
