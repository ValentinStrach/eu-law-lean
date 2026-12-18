import EuLawLean.Time.Calendar

/-!
# Imports of bran and sharps from Tunisia: Council Regulation (EEC) No 1513/76

Source: Council Regulation (EEC) No 1513/76 of 24 June 1976 concerning imports of bran,
sharps and other residues derived from the sifting, milling or other working of certain
cereals originating in Tunisia, OJ L 169, 28.6.1976, p. 22, ELI
<http://data.europa.eu/eli/reg/1976/1513/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the variable component of the levy is the one computed under Art. 2 of
  Regulation 2744/75, less an amount equivalent to 60 % of the average of the variable
  components of the three preceding months, for residues of cereals other than maize or
  rice of subheading 23.02 A II.
* Art. 2: the reduction applies only where the importer proves that Tunisia collected the
  special export charge under Art. 22 of the Cooperation Agreement or Art. 15 of the
  Interim Agreement.
* Art. 3: the detailed rules, in particular for fixing the reduction, follow the procedure
  of Art. 26 of Regulation No 359/67/EEC.
* Art. 4: the fixed component of the levy is not imposed on the same imports.
* Art. 5: entry into force on the day the exchange of letters on this import enters into
  force, binding and directly applicable.

Assumptions: amounts in cents, the 60 % in basis points (6000). The reduction is
truncated by integer division, as the levy amounts are whole units. Not modelled: the
levy calculation of Regulation 2744/75 itself and the procedure of Regulation 359/67.
-/

namespace EuLaw.Agriculture.CerealResiduesTunisia

open EuLaw.Time

/-! ## The reduced variable component (Art. 1) -/

/-- Art. 1: the reduction is 60 % of the three-month average. -/
def reductionBp : Nat := 6000

/-- 60 % of a three-month average amount, truncated to the unit. -/
def reductionAmount (average3 : Nat) : Nat :=
  average3 * 60 / 100

/-- An average of 1000 gives 600. -/
theorem reduction_example : reductionAmount 1000 = 600 := rfl

/-- A zero average gives no reduction. -/
theorem reduction_zero : reductionAmount 0 = 0 := rfl

/-- A larger average never gives a smaller reduction. -/
theorem reduction_mono {a b : Nat} (h : a ≤ b) : reductionAmount a ≤ reductionAmount b := by
  unfold reductionAmount
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 60 h)

/-- The three-month average of the variable components. -/
def average3 (m1 m2 m3 : Nat) : Nat :=
  (m1 + m2 + m3) / 3

/-- Three equal months give that value exactly. -/
theorem average3_equal (x : Nat) : average3 x x x = x := by
  unfold average3
  have h : x + x + x = 3 * x := by omega
  rw [h]
  exact Nat.mul_div_right x (show 0 < 3 by decide)

/-- The variable component of the levy after the reduction. -/
def reducedLevy (variableComponent reduction : Nat) : Nat :=
  variableComponent - reduction

/-- Without a reduction the levy is unchanged. -/
theorem reducedLevy_full (v : Nat) : reducedLevy v 0 = v := rfl

/-- The reduction never increases the levy. -/
theorem reducedLevy_le (v r : Nat) : reducedLevy v r ≤ v :=
  Nat.sub_le v r

/-! ## Proof of the Tunisian charge (Art. 2) -/

/-- Art. 2: the reduction applies only with proof that Tunisia collected the special charge. -/
def mayApplyReduction (importerProves : Bool) : Bool :=
  importerProves

/-- Without proof, no reduction. -/
theorem no_proof_no_reduction : mayApplyReduction false = false := rfl

/-- With proof, the reduction applies. -/
theorem proof_applies : mayApplyReduction true = true := rfl

/-! ## Implementing rules (Art. 3) -/

/-- Art. 3: the detailed rules follow the procedure of Art. 26 of Regulation 359/67/EEC. -/
def procedureArticle : String := "Article 26 of Regulation No 359/67/EEC"

/-- The stated procedure. -/
theorem procedure_eq : procedureArticle = "Article 26 of Regulation No 359/67/EEC" := rfl

/-! ## Fixed component (Art. 4) -/

/-- Art. 4: the fixed component is not imposed on these imports. -/
def fixedComponentDue : Nat := 0

/-- None. -/
theorem fixed_component_none : fixedComponentDue = 0 := rfl

/-! ## Entry into force (Art. 5) -/

/-- Art. 5: the Regulation is in force only once the exchange of letters is. -/
def inForce (lettersInForce : Bool) : Bool :=
  lettersInForce

/-- Without the letters, not in force. -/
theorem no_letters_not_in_force : inForce false = false := rfl

/-- With them, in force. -/
theorem letters_in_force : inForce true = true := rfl

/-- The OJ publication date, 28 June 1976. -/
def publishedOn : Date := ⟨1976, 6, 28⟩

/-- The adoption date, 24 June 1976. -/
def adoptedOn : Date := ⟨1976, 6, 24⟩

/-- The Regulation was adopted before publication. -/
theorem adopted_before_publication : adoptedOn.toDays < publishedOn.toDays := by decide

/-- It is directly applicable, so no transposition is needed. -/
def needsTransposition (_memberState : String) : Bool := false

/-- None. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

end EuLaw.Agriculture.CerealResiduesTunisia
