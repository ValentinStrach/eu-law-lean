import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Imports of bran and sharps from Egypt:
Council Regulation (EEC) No 1251/77

Source: Council Regulation (EEC) No 1251/77 of 17 May 1977 concerning imports of bran,
sharps and other residues derived from the sifting, milling or other working of cereals
originating in the Arab Republic of Egypt, OJ L 141, 21.5.1977, p. 5, ELI
<http://data.europa.eu/eli/reg/1977/1251/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the variable component of the levy on the imports of subheading 23.02 A is the
  levy calculated under Art. 2 of Regulation 2744/75, less an amount equivalent to 60 % of
  the average of the variable components of the three preceding months.
* Art. 2: the reduction applies only where the importer proves that Egypt levied the
  special export charge (Art. 20 of the Cooperation Agreement, Art. 13 of the Interim
  Agreement).
* Art. 3: detailed rules, if necessary, under the Art. 26 procedure of Regulation
  2727/75.
* Art. 4: entry into force on the third day following publication, and application from
  the entry into force of the Interim Agreement.

Assumptions: amounts in cents. Not modelled: the levy calculation of Regulation 2744/75.
-/

namespace EuLaw.Customs.CerealResiduesEgypt

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The reduction (Art. 1) -/

/-- The reduction, 60 % of the three-month average. -/
def reductionPercent : Nat := 60

/-- It is less than the whole levy. -/
theorem below_whole : reductionPercent < 100 := by decide

/-- It is more than half. -/
theorem above_half : 50 < reductionPercent := by decide

/-- The reduction amount of an average, truncated. -/
def reductionAmount (average3 : Nat) : Nat :=
  average3 * reductionPercent / 100

/-- An average of 1000 gives 600. -/
theorem reduction_example : reductionAmount 1000 = 600 := rfl

/-- A zero average gives nothing. -/
theorem zero : reductionAmount 0 = 0 := rfl

/-- A larger average never gives less. -/
theorem mono {a b : Nat} (h : a ≤ b) : reductionAmount a ≤ reductionAmount b := by
  unfold reductionAmount
  exact Nat.div_le_div_right (Nat.mul_le_mul_right reductionPercent h)

/-! ## Proof of the Egyptian charge (Art. 2) -/

/-- The reduction needs the proof that the special charge was levied. -/
def mayApplyReduction (importerProves : Bool) : Bool :=
  importerProves

/-- With the proof, yes. -/
theorem proof_applies : mayApplyReduction true = true := rfl

/-- Without it, no. -/
theorem no_proof : mayApplyReduction false = false := rfl

/-! ## Entry into force and application (Art. 4) -/

/-- Published on 21 May 1977 (OJ L 141). -/
def publishedOn : Date := ⟨1977, 5, 21⟩

/-- Art. 4: entry on the third day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 3))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 24 May 1977. -/
theorem inForceOn_eq : inForceOn = ⟨1977, 5, 24⟩ := by decide

/-- Application starts with the Interim Agreement, not with the Regulation.
    -/
def appliesFrom (interimInForce : Date) : Date :=
  interimInForce

/-- For an Agreement in force on 1 July 1977, application then.
    -/
theorem applies_example : appliesFrom ⟨1977, 7, 1⟩ = ⟨1977, 7, 1⟩ := rfl

/-- The Regulation's own entry precedes that application when the Agreement is later.
    -/
theorem entry_before_application : inForceOn.toDays < (⟨1977, 7, 1⟩ : Date).toDays := by
  decide

end EuLaw.Customs.CerealResiduesEgypt
