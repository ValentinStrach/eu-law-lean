import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Application of an EEC-Lebanon Cooperation Council Decision: Regulation (EEC) No 2742/80

Source: Council Regulation (EEC) No 2742/80 of 27 October 1980 on the application of EEC-Lebanon
Cooperation Council Decision No 3/80 amending the Protocol on the definition of the concept of
originating products and methods of administrative cooperation,
OJ L 286, 29.10.1980, p. 44, ELI <http://data.europa.eu/eli/reg/1980/2742/oj>, original text
31980R2742 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Decision No 3/80 of the EEC-Lebanon Cooperation Council applies in the Community, its
  text being annexed.
* Art. 2: entry into force on the third day following publication; application from 1 November
  1980.

Assumptions: the content of the origin rules is that of the annexed Decision, not repeated here.
-/

namespace EuLaw.Trade.LebanonOriginDecision

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Application of the Decision (Art. 1) -/

/-- Art. 1: the Decision is numbered 3/80. -/
def decisionNumber : String := "3/80"

/-- Art. 1: the Decision applies only with its annexed text. -/
def applies (annexed : Bool) : Bool := annexed

/-- Art. 1: with the text annexed, it applies. -/
theorem applies_with_text : applies true = true := rfl

/-- Art. 1: without it, it does not. -/
theorem not_applies_without_text : applies false = false := rfl

/-! ## Entry into force and application (Art. 2) -/

/-- Art. 2: entry into force on the third day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 3)

/-- Art. 2: entry into force is at least three days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 3 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 3

/-- Art. 2: the OJ publication of 29 October 1980. -/
def publication : Date := ⟨1980, 10, 29⟩

/-- Art. 2: application from 1 November 1980. -/
def applicationDate : Date := ⟨1980, 11, 1⟩

/-- Art. 2: the third day after publication is 1 November 1980, so entry into force and
    application coincide here. -/
theorem third_day_is_application : publication.toDays + 3 = applicationDate.toDays := by decide

/-- Art. 2: entry into force cannot precede the application date. -/
theorem entry_not_before_application (hol : List Date) :
    applicationDate.toDays ≤ entryDate hol publication := by
  have h := entryDate_ge hol publication
  have h3 : applicationDate.toDays = publication.toDays + 3 := third_day_is_application.symm
  omega

/-- Art. 2: a date before the application (31 October 1980) is not covered. -/
theorem not_covered_before : (⟨1980, 10, 31⟩ : Date).toDays < applicationDate.toDays := by
  decide

end EuLaw.Trade.LebanonOriginDecision
