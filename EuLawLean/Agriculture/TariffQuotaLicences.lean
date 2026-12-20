import EuLawLean.Time.Calendar

/-!
# Administration of import and export tariff quotas:
Commission Delegated Regulation (EU) 2020/760

Source: Commission Delegated Regulation (EU) 2020/760 of 17 December 2019 supplementing
Regulation (EU) No 1308/2013 as regards the rules for the administration of import and
export tariff quotas subject to licences and supplementing Regulation (EU) No 1306/2013 as
regards the lodging of securities in the administration of tariff quotas, OJ L 185,
12.6.2020, p. 1, ELI <http://data.europa.eu/eli/reg_del/2020/760/oj>, consolidated version
of 11 July 2025 (`02020R0760-20250711`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: scope, from eligibility to securities and to the specific quotas of Art. 185 of
  Regulation 1308/2013.
* Art. 3: operators established and VAT-registered in the Union, applying to the authority
  of their Member State, with proof of trade, reference quantity documents, prior
  registration where required, and the independence requirement with its declaration.
* Art. 4: import licences and the US cheese export licences need a security.
* Art. 5(2): where the time limit for the proof of release or export is exceeded, the
  security is forfeited by 3 % for each calendar day.
* Art. 6: publication of the operators holding licences for quotas with prior
  registration, removed 12 months after publication.
* Art. 7: import licences transferable except for beef and veal and pigmeat from Canada;
  export licences not transferable; the transferee established and VAT-registered.

Assumptions: percentages in basis points of the security, 3 % = 300. Not modelled: the
detailed allocation coefficients, the proof of trade thresholds and the remaining articles,
which keep the act partial.
-/

namespace EuLaw.Agriculture.TariffQuotaLicences

open EuLaw.Time

/-! ## Eligibility (Art. 3) -/

/-- An operator must be established and VAT-registered in the Union (Art. 3(1)). -/
def eligible (established vatRegistered : Bool) : Bool :=
  established && vatRegistered

/-- With both. -/
theorem eligible_all : eligible true true = true := rfl

/-- Without VAT registration, no. -/
theorem no_vat (e : Bool) : eligible e false = false := by
  cases e <;> rfl

/-- Without establishment, no. -/
theorem no_establishment (v : Bool) : eligible false v = false := rfl

/-- Proof of trade is required with the first application when the quota so provides
    (Art. 3(2)). -/
def proofNeeded (firstApplication quotaRequiresProof : Bool) : Bool :=
  firstApplication && quotaRequiresProof

/-- Needed at the first application. -/
theorem proof_first : proofNeeded true true = true := rfl

/-- Not at a later one. -/
theorem proof_later : proofNeeded false true = false := rfl

/-- Prior registration is needed before applying where the quota requires it (Art. 3(4)). -/
def mayApply (registered quotaRequiresRegistration : Bool) : Bool :=
  registered || !quotaRequiresRegistration

/-- A registered operator may apply. -/
theorem may_registered : mayApply true true = true := rfl

/-- An unregistered one may not. -/
theorem may_not_unregistered : mayApply false true = false := rfl

/-- Where no registration is required, anyone may. -/
theorem may_without : mayApply false false = true := by decide

/-! ## Forfeiture of the security (Art. 5) -/

/-- The forfeiture, in basis points of the security, 3 % per calendar day late. -/
def forfeitedBp (daysLate : Nat) : Nat :=
  300 * daysLate

/-- One day gives 3 %. -/
theorem one_day : forfeitedBp 1 = 300 := rfl

/-- Ten days give 30 %. -/
theorem ten_days : forfeitedBp 10 = 3000 := rfl

/-- It grows with the delay. -/
theorem forfeited_mono {a b : Nat} (h : a ≤ b) : forfeitedBp a ≤ forfeitedBp b := by
  unfold forfeitedBp
  exact Nat.mul_le_mul_left 300 h

/-- After 34 days the forfeiture exceeds the whole security of 100 %. -/
theorem over_whole : 10000 < forfeitedBp 34 := by decide

/-- At 33 days it is still below 100 %. -/
theorem below_whole : forfeitedBp 33 < 10000 := by decide

/-! ## Publication (Art. 6) -/

/-- The published data is removed 12 months after publication (Art. 6(2)). -/
def removalDate (publication : Date) : Date :=
  publication.addMonths 12

/-- The removal never precedes the publication. -/
theorem removal_after {d : Date} (hd : d.Valid) : d.toDays ≤ (removalDate d).toDays :=
  Date.toDays_le_addMonths hd 12

/-- For a publication on 1 January 2020, 1 January 2021. -/
theorem removal_example : removalDate ⟨2020, 1, 1⟩ = ⟨2021, 1, 1⟩ := by decide

/-! ## Transfer of licences (Art. 7) -/

/-- The two kinds of licence. -/
inductive Licence where
  | importLicence
  | exportLicence
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): import licences are transferable, export licences are not. -/
def transferable : Licence → Bool
  | .importLicence => true
  | .exportLicence => false

/-- An import licence is. -/
theorem import_transferable : transferable .importLicence = true := rfl

/-- An export licence is not. -/
theorem export_not_transferable : transferable .exportLicence = false := rfl

/-- Art. 7(1): except for beef and veal and pigmeat from Canada, where the import licence is not transferable either. -/
def importTransferable (canadianBeefOrPigmeat : Bool) : Bool :=
  !canadianBeefOrPigmeat

/-- The ordinary import licence is transferable. -/
theorem ordinary_transferable : importTransferable false = true := rfl

/-- The Canadian one is not. -/
theorem canadian_not : importTransferable true = false := rfl

/-- Art. 7(3): the transferee must be established and VAT-registered in the Union. -/
theorem transferee_established : eligible true true = true := rfl

end EuLaw.Agriculture.TariffQuotaLicences
