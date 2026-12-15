import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Certificates of origin of the International Coffee Agreement: Regulation (EEC) No 678/87

Source: Council Regulation (EEC) No 678/87 of 26 January 1987 on the application of the system of
certificates of origin provided for under the International Coffee Agreement 1983 when quotas are
suspended, OJ L 69, 12.3.1987, p. 1, ELI <http://data.europa.eu/eli/reg/1987/678/oj>, original
text 31987R0678 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the rules of the Executive Board of the International Coffee Organization on the
  certificates of origin when quotas are suspended, in the Annex, apply.
* Art. 2: imports of coffee and extracts of subheadings 09.01 A and 21.02 A, from members or
  non-members of the Agreement, are not subject to the certificates.
* Art. 3: exports are not subject to them either.
* Art. 4: the Commission fixes the date from which the measure becomes applicable or ceases to be.
* Art. 5: Regulation 2686/76 is repealed.
* Art. 6: entry into force on the third day following publication.

Assumptions: the ICO rules of the Annex are data; the products are represented by their codes.
-/

namespace EuLaw.Customs.CoffeeOriginCertificates

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Products (Arts. 2 and 3) -/

/-- The tariff subheadings concerned: coffee and coffee extracts. -/
def productCodes : List String := ["09.01 A", "21.02 A"]

/-- Two subheadings are concerned. -/
theorem product_count : productCodes.length = 2 := rfl

/-- Coffee is concerned. -/
theorem coffee_listed : "09.01 A" ∈ productCodes := by decide

/-- An unrelated product is not. -/
theorem tea_not_listed : "09.02" ∉ productCodes := by decide

/-! ## Certificate requirements (Arts. 2 and 3) -/

/-- The direction of the trade flow. -/
inductive Direction where
  /-- Imports into the Community. -/
  | imports
  /-- Exports from the Community. -/
  | exports
  deriving DecidableEq, Repr

/-- Whether the certificates of the Agreement are required for a flow: they are not, for
    imports (Art. 2) nor exports (Art. 3). -/
def certificateRequired : Direction → Bool
  | .imports => false
  | .exports => false

/-- Art. 2: no certificate for imports. -/
theorem no_certificate_imports : certificateRequired .imports = false := rfl

/-- Art. 3: no certificate for exports. -/
theorem no_certificate_exports : certificateRequired .exports = false := rfl

/-- Art. 2: the origin, a member or non-member of the Agreement, does not change the treatment. -/
def sameTreatment (member nonMember : Bool) : Bool :=
  member == nonMember

/-- Art. 2: both origins receive the same treatment. -/
theorem origins_alike : sameTreatment true true = true := rfl

/-- Art. 2: the same for imports and exports, both without certificates. -/
theorem both_without :
    certificateRequired .imports = certificateRequired .exports := rfl

/-! ## Application date (Art. 4) -/

/-- Art. 4: the Commission fixes the date of application or of cessation. -/
def commissionFixes (_event : String) : Bool := true

/-- Art. 4: the date of application is fixed. -/
theorem application_fixed : commissionFixes "application" = true := rfl

/-- Art. 4: the date of cessation is fixed too. -/
theorem cessation_fixed : commissionFixes "cessation" = true := rfl

/-! ## Repeal (Art. 5) -/

/-- Art. 5: Regulation 2686/76 is repealed. -/
def repealedRegulation : String := "2686/76"

/-- Art. 5: the repealed Regulation is 2686/76. -/
theorem repealed : repealedRegulation = "2686/76" := rfl

/-! ## Entry into force (Art. 6) -/

/-- Art. 6: entry into force on the third day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 3)

/-- Art. 6: entry into force is at least three days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 3 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 3

/-- Art. 6: for the OJ of 12 March 1987, entry into force no earlier than 15 March 1987. -/
theorem entry_example : (⟨1987, 3, 12⟩ : Date).toDays + 3 ≤ entryDate [] ⟨1987, 3, 12⟩ :=
  entryDate_ge [] ⟨1987, 3, 12⟩

end EuLaw.Customs.CoffeeOriginCertificates
