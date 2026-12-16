import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Suspension of import rules for Ukrainian products: Regulation (EU) 2025/1153

Source: Regulation (EU) 2025/1153 of the European Parliament and of the Council of 5 June 2025
suspending certain provisions of Regulation (EU) 2015/478 as regards imports of Ukrainian
products into the Union, OJ L, 2025/1153, 5.6.2025, CELEX 32025R1153, ELI
<https://eur-lex.europa.eu/eli/reg/2025/1153/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32025R1153).

Checked figures and rules:
* Art. 1: the application of Art. 2, Arts. 4 to 7, Arts. 9 to 17 and Arts. 19, 20 and 21 of
  Regulation 2015/478 is suspended for imports of products originating in Ukraine.
* Art. 2: the Commission may suspend this Regulation for a specific Ukrainian product for
  at most 12 months if imports increase to a level contributing significantly to serious
  injury or its threat to Union producers, by the examination procedure.
* Art. 3: the Safeguards Committee of Regulation 2015/478 assists the Commission, with
  Art. 5 of Regulation 182/2011.
* Art. 4: entry into force on 6 June 2025, application from 6 June 2025 until 5 June 2028.

Assumptions:
* The suspended articles are a list of article numbers.
* The injury conditions are Booleans.
* Dates are calendar days.

Not modelled: the content of the suspended articles of Regulation 2015/478.
-/

namespace EuLaw.Trade.UkrainianImports

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the suspended articles -/

/-- Art. 1: the suspended articles of Regulation 2015/478. -/
def suspendedArticles : List Nat :=
  [2, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 20, 21]

/-- Art. 1: seventeen articles. -/
theorem suspended_count : suspendedArticles.length = 17 := rfl

/-- A provision is suspended. -/
def suspended (article : Nat) : Bool := suspendedArticles.contains article

/-- Art. 1: Art. 2 is suspended. -/
theorem article_2_suspended : suspended 2 = true := by decide

/-- Art. 1: Art. 3 (the safeguards) is not. -/
theorem article_3_not_suspended : suspended 3 = false := by decide

/-- Art. 1: Art. 18 is not. -/
theorem article_18_not_suspended : suspended 18 = false := by decide

/-- Art. 1: the suspension concerns products originating in Ukraine. -/
def appliesTo (ukrainianOrigin : Bool) : Bool := ukrainianOrigin

/-- Art. 1: a non-Ukrainian product is outside the suspension. -/
theorem only_ukrainian : appliesTo false = false := rfl

/-! ## Art. 2: temporary suspension of the suspension -/

/-- Art. 2: the maximum suspension, in months. -/
def maxSuspensionMonths : Nat := 12

/-- Art. 2: a suspension period within the maximum. -/
def periodOk (months : Nat) : Bool := decide (months ≤ maxSuspensionMonths)

/-- Art. 2: twelve months is allowed. -/
theorem at_12 : periodOk 12 = true := rfl

/-- Art. 2: thirteen is not. -/
theorem at_13 : periodOk 13 = false := rfl

/-- Art. 2: both a significant import increase and injury (or its threat) are needed. -/
def maySuspend (significantIncrease injuryOrThreat : Bool) : Bool :=
  significantIncrease && injuryOrThreat

/-- Art. 2: without a significant increase, no suspension. -/
theorem needs_increase : maySuspend false true = false := rfl

/-- Art. 2: without injury, no suspension. -/
theorem needs_injury : maySuspend true false = false := rfl

/-- Art. 2: with both, suspension is possible. -/
theorem may_suspend : maySuspend true true = true := rfl

/-! ## Art. 3: the committee -/

/-- Art. 3(2): the examination procedure. -/
def examination (examinationProcedure : Bool) : Bool := examinationProcedure

/-- Art. 3(2): it applies. -/
theorem examination_applies : examination true = true := rfl

/-! ## Art. 4: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2025/1153, 5.6.2025). -/
def published : Date := ⟨2025, 6, 5⟩

/-- Art. 4: entry into force on 6 June 2025. -/
def inForce : Date := ⟨2025, 6, 6⟩

/-- Art. 4: entry into force is the day after publication. -/
theorem day_after_publication : inForce.toDays = published.toDays + 1 := by decide

/-- Art. 4: the first day of application. -/
def appliesFrom : Date := ⟨2025, 6, 6⟩

/-- Art. 4: the last day of application. -/
def appliesUntil : Date := ⟨2028, 6, 5⟩

/-- Art. 4: application starts with entry into force. -/
theorem entry_is_application : inForce.toDays = appliesFrom.toDays := rfl

/-- Art. 4: the end comes after the start. -/
theorem period_ordered : appliesFrom.toDays < appliesUntil.toDays := by decide

/-- Art. 4: the period ends the day before its third anniversary of application. -/
theorem three_years : appliesUntil.toDays + 1 = (⟨2028, 6, 6⟩ : Date).toDays := by decide

end EuLaw.Trade.UkrainianImports
