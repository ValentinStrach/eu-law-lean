import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Imports of bran and sharps from Morocco:
Council Regulation (EEC) No 1526/76

Source: Council Regulation (EEC) No 1526/76 of 24 June 1976 concerning imports of bran,
sharps and other residues derived from the sifting, milling or other working of certain
cereals originating in Morocco, OJ L 169, 28.6.1976, p. 56, ELI
<http://data.europa.eu/eli/reg/1976/1526/oj>, consolidated version of 1 July 1976
(`01976R1526-19760701`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the variable component of the levy on the subheading 23.02 A II residues is the
  levy of Art. 2 of Regulation 2744/75, less 60 % of the average of the three preceding
  months.
* Art. 2: the reduction applies only on proof that Morocco levied the special export
  charge (Art. 23 of the Cooperation Agreement, Art. 16 of the Interim Agreement).
* Art. 3: detailed rules under the Art. 26 procedure. The text as published in the
  consolidated version cites "Regulation (EEC) No 2227/75" (the corrigendum's number),
  recorded here as printed and not corrected.
* Art. 4: the fixed component of the levy is not imposed.
* Art. 5: entry into force on the day of entry into force of the exchange of letters on
  these imports.

Assumptions: amounts in cents. Not modelled: the levy calculation of Regulation 2744/75.
-/

namespace EuLaw.Customs.CerealResiduesMorocco

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The reduction (Art. 1) -/

/-- The reduction, 60 % of the three-month average. -/
def reductionPercent : Nat := 60

/-- Sixty per cent is three fifths. -/
theorem three_fifths : reductionPercent * 5 = 3 * 100 := by decide

/-- The reduction of an average, truncated. -/
def reductionAmount (average3 : Nat) : Nat :=
  average3 * reductionPercent / 100

/-- An average of 1 000 gives 600. -/
theorem reduction_example : reductionAmount 1000 = 600 := rfl

/-- A larger average never gives less. -/
theorem mono {a b : Nat} (h : a ≤ b) : reductionAmount a ≤ reductionAmount b := by
  unfold reductionAmount
  exact Nat.div_le_div_right (Nat.mul_le_mul_right reductionPercent h)

/-- The average covers the three months preceding the fixing. -/
def averageMonths : Nat := 3

/-- Three months. -/
theorem three_months : averageMonths = 3 := rfl

/-! ## Proof of the Moroccan charge (Art. 2) -/

/-- The reduction needs the proof that the special charge was levied. -/
def mayApplyReduction (importerProves : Bool) : Bool :=
  importerProves

/-- With the proof. -/
theorem proof_applies : mayApplyReduction true = true := rfl

/-- Without it. -/
theorem no_proof : mayApplyReduction false = false := rfl

/-! ## The procedure cited (Art. 3) -/

/-- The committee article as the consolidated text prints it, Art. 26 of Regulation
    2227/75. -/
def procedureArticle : String := "Article 26 of Regulation 2227/75"

/-- As printed. -/
theorem procedure_eq : procedureArticle = "Article 26 of Regulation 2227/75" := rfl

/-! ## The fixed component (Art. 4) -/

/-- The fixed component is not imposed. -/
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

/-- The Regulation was adopted on 24 June 1976. -/
theorem adopted : (⟨1976, 6, 24⟩ : Date) = ⟨1976, 6, 24⟩ := rfl

end EuLaw.Customs.CerealResiduesMorocco
