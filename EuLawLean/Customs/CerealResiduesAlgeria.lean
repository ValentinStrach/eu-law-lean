import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Imports of bran and sharps from Algeria:
Council Regulation (EEC) No 1519/76

Source: Council Regulation (EEC) No 1519/76 of 24 June 1976 concerning imports of bran,
sharps and other residues derived from the sifting, milling or other working of certain
cereals originating in Algeria, OJ L 169, 28.6.1976, p. 40, ELI
<http://data.europa.eu/eli/reg/1976/1519/oj>, consolidated version of 1 July 1976
(`01976R1519-19760701`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the variable component of the levy on the subheading 23.02 A II residues is the
  levy calculated under Art. 2 of Regulation 2744/75, less 60 % of the average of the
  three preceding months.
* Art. 2: the reduction applies only on proof that Algeria collected the special export
  charge (Art. 21 of the Cooperation Agreement, Art. 14 of the Interim Agreement).
* Art. 3: detailed rules under the Art. 26 procedure of Regulation 2727/75.
* Art. 4: the fixed component of the levy is not imposed.
* Art. 5: entry into force on the day of entry into force of the exchange of letters on
  these imports.

Assumptions: amounts in cents. Not modelled: the levy calculation of Regulation 2744/75.

The same 60 % reduction appears in the parallel Regulations for Tunisia (1513/76) and
Egypt (1251/77), each modelled in its own module.
-/

namespace EuLaw.Customs.CerealResiduesAlgeria

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The reduction (Art. 1) -/

/-- The reduction, 60 % of the three-month average. -/
def reductionPercent : Nat := 60

/-- Sixty per cent is three fifths. -/
theorem three_fifths : reductionPercent * 5 = 3 * 100 := by decide

/-- What remains of the average is two fifths. -/
theorem remaining_two_fifths : 5 * (100 - reductionPercent) = 2 * 100 := by decide

/-- The average is over three months. -/
def averageMonths : Nat := 3

/-- Three months. -/
theorem three_months : averageMonths = 3 := rfl

/-- The reduction amount of an average, truncated. -/
def reductionAmount (average3 : Nat) : Nat :=
  average3 * reductionPercent / 100

/-- An average of 1 000 gives 600. -/
theorem reduction_example : reductionAmount 1000 = 600 := rfl

/-- A larger average never gives less. -/
theorem mono {a b : Nat} (h : a ≤ b) : reductionAmount a ≤ reductionAmount b := by
  unfold reductionAmount
  exact Nat.div_le_div_right (Nat.mul_le_mul_right reductionPercent h)

/-! ## Proof of the Algerian charge (Art. 2) -/

/-- The reduction needs the proof that the special charge was collected. -/
def mayApplyReduction (importerProves : Bool) : Bool :=
  importerProves

/-- With the proof. -/
theorem proof_applies : mayApplyReduction true = true := rfl

/-- Without it. -/
theorem no_proof : mayApplyReduction false = false := rfl

/-! ## The fixed component (Art. 4) -/

/-- The fixed component is not imposed: zero. -/
def fixedComponent : Nat := 0

/-- None. -/
theorem fixed_none : fixedComponent = 0 := rfl

/-! ## Entry into force (Art. 5) -/

/-- The Regulation applies from the entry into force of the exchange of letters.
    -/
def appliesFrom (lettersInForce : Date) : Date :=
  lettersInForce

/-- The application date is that of the letters. -/
theorem appliesFrom_eq (d : Date) : appliesFrom d = d := rfl

/-- For an exchange of letters in force on 1 July 1976, application then.
    -/
theorem applies_example : appliesFrom ⟨1976, 7, 1⟩ = ⟨1976, 7, 1⟩ := rfl

/-- The Regulation was adopted on 24 June 1976, before that example date.
    -/
theorem adopted_before : (⟨1976, 6, 24⟩ : Date).toDays < (⟨1976, 7, 1⟩ : Date).toDays := by
  decide

end EuLaw.Customs.CerealResiduesAlgeria
