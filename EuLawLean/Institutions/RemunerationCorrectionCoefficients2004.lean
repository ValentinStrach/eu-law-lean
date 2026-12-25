import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.StaffRegulations
import EuLawLean.Institutions.AccessionRecruitment2004

/-!
# Correction coefficients in the new Member States from 1 May 2004:
Council Regulation (EC, Euratom) No 857/2004

Source: Council Regulation (EC, Euratom) No 857/2004 of 29 April 2004 fixing from 1 May 2004
the correction coefficients applying to the remuneration of officials and other servants of the
European Communities in the new Member States, OJ L 161, 30.4.2004, p. 11, corrected by the
corrigendum in OJ L 206, 9.6.2004, p. 5, ELI <http://data.europa.eu/eli/reg/2004/857/oj>,
CELEX 32004R0857 (corrigendum 32004R0857R(01)).

## Version used

The original text 32004R0857 (no consolidated version, never amended), read on EUR-Lex on
24 December 2026 in the English wording of the corrigendum 32004R0857R(01), which republishes
the whole Regulation ("should read as follows"); the French original was read as well and has
the same ten figures. EUR-Lex marks the act "In force" with no end of validity. Legal bases
cited: Arts. 63, 64, 65, 65a and 82 of, and Annex XI to, the Staff Regulations, and the first
paragraph of Art. 20 and Art. 64 of the Conditions of Employment of Other Servants.

## The act is spent

The Regulation sets no end date, but its figures were replaced two months later: Art. 3, first
paragraph, of Council Regulation (EC, Euratom) No 31/2005 (OJ L 8, 12.1.2005, p. 1, CELEX
32005R0031, read on EUR-Lex on the same day) fixes, with effect from 1 July 2004, the weightings
applicable under Art. 64 of the Staff Regulations, with a new figure for each of the ten States.
So Art. 1 governed only from 1 May 2004 to 30 June 2004. The module models Art. 1 as written
(`appliesAsWritten`, no end) and, separately, the period it actually governed
(`governingCoefficient`), with the ten successor figures of Regulation 31/2005 as data.

## Checked figures and rules

* Art. 1: with effect from 1 May 2004, the correction coefficients for officials and other
  servants serving in the listed States: Cyprus 88,0; Czech Republic 88,8; Estonia 77,5;
  Hungary 81,9; Latvia 76,1; Lithuania 77,6; Malta 88,0; Poland 72,4; Slovenia 84,9;
  Slovakia 83,8 (each checked against the English corrigendum and the French original). The
  ten places are exactly the ten acceding States of Regulation 401/2004
  (`AccessionRecruitment2004.accedingStates`), and 1 May 2004 is the accession date.
* Art. 1 read with Art. 64 of the Staff Regulations: the remuneration is weighted at the
  coefficient; every coefficient is below 100 %, so it always reduces the amount paid.
* Art. 2: entry into force on the day following publication, 1 May 2004, the same day as the
  effect date (so Art. 1 has no retroactive effect).
* Regulation 31/2005 Art. 3, first paragraph, column 2 (outside this act): Czech Republic
  87,1; Estonia 79,5; Cyprus 90,4; Latvia 77,9; Lithuania 78,6; Hungary 88,3; Malta 89,9;
  Poland 72,0; Slovenia 84,4; Slovakia 90,9, with effect from 1 July 2004.

## Assumptions

* Coefficients are kept in tenths of a percentage point as printed (88,0 % is 880) and in basis
  points for computation (8800).
* The act sets no rounding rule: the corrected amount is `amount * bp / 10000`, rounded down to
  the cent.
* "Officials and other servants" covers officials, temporary staff (CEOS Art. 20, first
  paragraph) and contract staff (CEOS Art. 64), as the citations show; the module does not
  distinguish them because the coefficient is the same.
* `correctedBasicSalary` applies the coefficients to the basic salary table of
  `StaffRegulations` (Art. 66, table of 1 July 2025). That table is not the one of May 2004:
  the function shows the mechanism, not the amounts paid in 2004.
* `governingCoefficient` stops at the first successor (1 July 2004); later annual adjustments
  under Art. 65 and Annex XI of the Staff Regulations are not modelled.

Not modelled: the pension correction coefficients for the new Member States (Regulation
856/2004, a separate act), the salary table of May 2004, transfers under Annex VII Art. 17,
and every annual adjustment after Regulation 31/2005.
-/

namespace EuLaw.Institutions.RemunerationCorrectionCoefficients2004

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the ten places of employment -/

/-- Art. 1: the States listed, in the order of the Article. -/
inductive Place where
  /-- Art. 1: Cyprus. -/
  | cyprus
  /-- Art. 1: the Czech Republic. -/
  | czechRepublic
  /-- Art. 1: Estonia. -/
  | estonia
  /-- Art. 1: Hungary. -/
  | hungary
  /-- Art. 1: Latvia. -/
  | latvia
  /-- Art. 1: Lithuania. -/
  | lithuania
  /-- Art. 1: Malta. -/
  | malta
  /-- Art. 1: Poland. -/
  | poland
  /-- Art. 1: Slovenia. -/
  | slovenia
  /-- Art. 1: Slovakia. -/
  | slovakia
  deriving DecidableEq, Repr

/-- Art. 1: the ten places, in the order of the Article. -/
def Place.all : List Place :=
  [.cyprus, .czechRepublic, .estonia, .hungary, .latvia, .lithuania, .malta, .poland,
   .slovenia, .slovakia]

/-- Art. 1: the list names every place, once. -/
theorem all_complete (p : Place) : p ∈ Place.all := by
  cases p <;> decide

/-- Art. 1: ten places, none repeated. -/
theorem all_length : Place.all.length = 10 ∧ Place.all.Nodup := by decide

/-- The name of each place, spelt as in `AccessionRecruitment2004.accedingStates`. -/
def Place.name : Place → String
  | .cyprus => "Cyprus"
  | .czechRepublic => "the Czech Republic"
  | .estonia => "Estonia"
  | .hungary => "Hungary"
  | .latvia => "Latvia"
  | .lithuania => "Lithuania"
  | .malta => "Malta"
  | .poland => "Poland"
  | .slovenia => "Slovenia"
  | .slovakia => "Slovakia"

/-- Art. 1 ("the new Member States" of the title): every place is an acceding State of 2004,
    and every acceding State is a place, so the act leaves none out. -/
theorem places_eq_acceding :
    (∀ p : Place, p.name ∈ AccessionRecruitment2004.accedingStates) ∧
    AccessionRecruitment2004.accedingStates.all (fun s => (Place.all.map Place.name).contains s)
      = true := by
  refine ⟨fun p => ?_, by decide⟩
  cases p <;> decide

/-! ## Art. 1: the coefficients -/

/-- Art. 1: the correction coefficient of each place, in tenths of a percentage point as
    printed (88,0 is 880). -/
def coefficientTenths : Place → Nat
  | .cyprus => 880
  | .czechRepublic => 888
  | .estonia => 775
  | .hungary => 819
  | .latvia => 761
  | .lithuania => 776
  | .malta => 880
  | .poland => 724
  | .slovenia => 849
  | .slovakia => 838

/-- Art. 1: the coefficient in basis points of the remuneration (88,0 % is 8800). -/
def coefficientBp (p : Place) : Nat := coefficientTenths p * 10

/-- Art. 1: Poland, 72,4 %, is 7240 basis points. -/
theorem poland_bp : coefficientBp .poland = 7240 := rfl

/-- Art. 1: every coefficient is below 100 %: in every new Member State the remuneration paid
    is lower than at the Brussels and Luxembourg reference. -/
theorem all_below_par (p : Place) : coefficientTenths p < 1000 := by
  cases p <;> decide

/-- Art. 1: every coefficient lies between 72,4 % (Poland) and 88,8 % (Czech Republic). -/
theorem bounds (p : Place) :
    coefficientTenths .poland ≤ coefficientTenths p ∧
    coefficientTenths p ≤ coefficientTenths .czechRepublic := by
  cases p <;> decide

/-- Art. 1: Poland has the lowest coefficient and no other place shares it. -/
theorem poland_strictly_lowest (p : Place) (h : p ≠ .poland) :
    coefficientTenths .poland < coefficientTenths p := by
  cases p <;> simp_all [coefficientTenths]

/-- Art. 1: the Czech Republic has the highest coefficient and no other place shares it. -/
theorem czech_strictly_highest (p : Place) (h : p ≠ .czechRepublic) :
    coefficientTenths p < coefficientTenths .czechRepublic := by
  cases p <;> simp_all [coefficientTenths]

/-- Art. 1: Cyprus and Malta share 88,0 %, the only tie in the table. -/
theorem cyprus_malta_only_tie (p q : Place) (hpq : p ≠ q)
    (h : coefficientTenths p = coefficientTenths q) :
    (p = .cyprus ∧ q = .malta) ∨ (p = .malta ∧ q = .cyprus) := by
  cases p <;> cases q <;> simp_all [coefficientTenths]

/-- Art. 1: the spread between the highest and the lowest coefficient is 16,4 points. -/
theorem spread : coefficientTenths .czechRepublic - coefficientTenths .poland = 164 := rfl

/-- Art. 1: the three Baltic States are the next lowest after Poland, Latvia below Estonia
    below Lithuania, and all below 78 %. -/
theorem baltic_order :
    coefficientTenths .latvia < coefficientTenths .estonia ∧
    coefficientTenths .estonia < coefficientTenths .lithuania ∧
    coefficientTenths .lithuania < 780 := by decide

/-! ## Art. 1 with Art. 64 of the Staff Regulations: the corrected remuneration -/

/-- Art. 1 with Staff Regulations Art. 64: a remuneration in euro cents weighted at the
    coefficient of the place of employment, rounded down to the cent (assumption). -/
def corrected (amountCents : Nat) (p : Place) : Nat :=
  amountCents * coefficientBp p / 10000

/-- Art. 1: since every coefficient is below 100 %, the corrected amount never exceeds the
    uncorrected one. -/
theorem corrected_le (a : Nat) (p : Place) : corrected a p ≤ a := by
  have h : coefficientBp p ≤ 10000 := by
    have := all_below_par p
    unfold coefficientBp
    omega
  unfold corrected
  exact Nat.div_le_of_le_mul (by
    calc a * coefficientBp p ≤ a * 10000 := Nat.mul_le_mul_left _ h
      _ = 10000 * a := Nat.mul_comm _ _)

/-- Art. 1: a higher remuneration stays at least as high after correction. -/
theorem corrected_mono (p : Place) {a b : Nat} (h : a ≤ b) : corrected a p ≤ corrected b p :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 1: for the same remuneration, a post in Poland pays the least. -/
theorem poland_pays_least (a : Nat) (p : Place) : corrected a .poland ≤ corrected a p := by
  have h : coefficientBp .poland ≤ coefficientBp p := by
    have := (bounds p).1
    unfold coefficientBp
    omega
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Art. 1 applied to the basic salary of Staff Regulations Art. 66 for a grade and step.
    The table reused is the one of `StaffRegulations` (1 July 2025), not that of May 2004:
    this shows the mechanism only (assumption in the module docstring). -/
def correctedBasicSalary (g : StaffRegulations.Grade) (step : Nat) (p : Place) : Option Nat :=
  (StaffRegulations.basicSalary g step).map (corrected · p)

/-- Art. 1: the corrected basic salary never exceeds the basic salary itself. -/
theorem correctedBasicSalary_le (g : StaffRegulations.Grade) (step : Nat) (p : Place)
    (s c : Nat) (hs : StaffRegulations.basicSalary g step = some s)
    (hc : correctedBasicSalary g step p = some c) : c ≤ s := by
  simp [correctedBasicSalary, hs] at hc
  rw [← hc]
  exact corrected_le s p

/-! ## Art. 2: dates -/

/-- Date of adoption, 29 April 2004. -/
def adoption : Date := ⟨2004, 4, 29⟩

/-- Publication in OJ L 161 of 30 April 2004. -/
def publication : Date := ⟨2004, 4, 30⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryIntoForceDate : Date := entryIntoForce publication (some .dayFollowing)

/-- Art. 1: the coefficients apply with effect from 1 May 2004. -/
def effectDate : Date := ⟨2004, 5, 1⟩

/-- Art. 2: the act enters into force on 1 May 2004. -/
theorem entryIntoForce_may_first : entryIntoForceDate = ⟨2004, 5, 1⟩ := by decide

/-- Arts. 1 and 2: the effect date is the day of entry into force, so Art. 1 is not
    retroactive. -/
theorem effect_eq_entryIntoForce : effectDate = entryIntoForceDate := by decide

/-- Art. 1: the effect date is the date of accession of the ten new Member States. -/
theorem effect_eq_accession : effectDate = AccessionRecruitment2004.accessionDate := rfl

/-- Art. 1 as written: the coefficients apply on every day from 1 May 2004, with no end date
    in the act. -/
def appliesAsWritten (d : Date) : Bool := decide (effectDate ≤ d)

/-! ## Replacement by Regulation 31/2005 (outside this act) -/

/-- Regulation 31/2005 Art. 3, first paragraph: the new weightings apply from 1 July 2004. -/
def successorEffect : Date := ⟨2004, 7, 1⟩

/-- Regulation 31/2005 Art. 3, first paragraph, column 2: the figure that replaced each
    Art. 1 coefficient from 1 July 2004, in tenths of a percentage point. -/
def successorTenths : Place → Nat
  | .cyprus => 904
  | .czechRepublic => 871
  | .estonia => 795
  | .hungary => 883
  | .latvia => 779
  | .lithuania => 786
  | .malta => 899
  | .poland => 720
  | .slovenia => 844
  | .slovakia => 909

/-- The coefficient that governed a post in place `p` on day `d`: none before 1 May 2004, the
    Art. 1 figure from 1 May to 30 June 2004, the Regulation 31/2005 figure from 1 July 2004
    (later adjustments not modelled). -/
def governingCoefficient (p : Place) (d : Date) : Option Nat :=
  if d < effectDate then none
  else if d < successorEffect then some (coefficientTenths p)
  else some (successorTenths p)

/-- The Art. 1 figures governed for 61 days, May and June 2004: the act is spent. -/
theorem governed_61_days : successorEffect.toDays - effectDate.toDays = 61 := by decide

/-- The last day governed by Art. 1 is 30 June 2004 and the first day of the successor is the
    next day. -/
theorem last_day (p : Place) :
    governingCoefficient p ⟨2004, 6, 30⟩ = some (coefficientTenths p) ∧
    governingCoefficient p ⟨2004, 7, 1⟩ = some (successorTenths p) := by
  cases p <;> decide

/-- Inside its period the governing figure is the Art. 1 figure, and Art. 1 as written also
    applies there. -/
theorem governing_in_window (p : Place) (d : Date) (h1 : effectDate ≤ d)
    (h2 : d < successorEffect) :
    governingCoefficient p d = some (coefficientTenths p) ∧ appliesAsWritten d = true := by
  have n1 : ¬ d < effectDate := fun h => absurd (Nat.lt_of_lt_of_le h h1) (Nat.lt_irrefl _)
  simp [governingCoefficient, appliesAsWritten, n1, h2, h1]

/-- Art. 1 as written still "applies" after 1 July 2004, while another figure governs: the
    gap between the text and the law in force that the module records. -/
theorem written_vs_governing :
    appliesAsWritten ⟨2004, 7, 1⟩ = true ∧
    governingCoefficient .slovakia ⟨2004, 7, 1⟩ ≠ some (coefficientTenths .slovakia) := by
  decide

/-- Regulation 31/2005 moved the figures both ways: three went down (Czech Republic, Poland,
    Slovenia) and the seven others went up; Slovakia rose by 7,1 points. -/
theorem successor_changes :
    successorTenths .czechRepublic < coefficientTenths .czechRepublic ∧
    successorTenths .poland < coefficientTenths .poland ∧
    successorTenths .slovenia < coefficientTenths .slovenia ∧
    successorTenths .slovakia - coefficientTenths .slovakia = 71 := by decide

/-- Exactly three places went down on 1 July 2004. -/
theorem three_went_down :
    (Place.all.filter (fun p => successorTenths p < coefficientTenths p)) =
      [.czechRepublic, .poland, .slovenia] := by decide

/-- Every successor figure is still below 100 % and Poland stays the lowest. -/
theorem successor_below_par_poland_lowest (p : Place) :
    successorTenths p < 1000 ∧ successorTenths .poland ≤ successorTenths p := by
  cases p <;> decide

end EuLaw.Institutions.RemunerationCorrectionCoefficients2004
