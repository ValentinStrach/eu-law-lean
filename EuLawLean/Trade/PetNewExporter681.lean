import EuLawLean.Institutions.OfficialJournal

/-!
# Termination of the PET new exporter review

Council Regulation (EC) No 681/2009 of 27 July 2009 terminating the "new exporter" review of
Regulation (EC) No 192/2007 imposing a definitive anti-dumping duty on imports of certain
polyethylene terephthalate originating, inter alia, in Malaysia, re-imposing the duty with
regard to imports from one exporter in this country and terminating the registration of these
imports (OJ L 197, 29.7.2009, p. 18), version 32009R0681, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/2009/681/oj

Checked figures and rules:
* Art. 1(1): the new exporter review initiated by Regulation (EC) No 1082/2008 is terminated
  and the "all other companies" duty of Regulation (EC) No 192/2007 for Malaysia is re-imposed
  on the imports identified by Regulation (EC) No 1082/2008.
* Art. 1(2): that duty is levied with effect from 6 November 2008 on the registered imports.
* Art. 1(3): the customs authorities cease the registration carried out under Art. 3 of
  Regulation (EC) No 1082/2008. Art. 1(4): the customs provisions in force apply unless
  otherwise specified.
* Art. 2: entry into force on the day following publication, 30 July 2009 for the OJ of
  29 July 2009.

Assumptions:
* The date of 6 November 2008 in Art. 1(2) is the start of the registration.

Not modelled: the duty rate itself, which is fixed by Regulation (EC) No 192/2007, and the
customs tariff identifiers.
-/

namespace EuLaw.Trade.PetNewExporter681

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: duty, registration and their complementarity -/

/-- The status of the identified imports: registered while the review ran, then the duty is
    re-imposed and the registration ends (Art. 1). -/
inductive ImportStatus where
  | registeredUnderReview
  | dutyReimposed
  deriving DecidableEq, Repr

/-- The duty applies to the imports. -/
def dutyApplies : ImportStatus → Bool
  | .registeredUnderReview => false
  | .dutyReimposed => true

/-- The imports are registered under Art. 3 of Regulation (EC) No 1082/2008. -/
def registered : ImportStatus → Bool
  | .registeredUnderReview => true
  | .dutyReimposed => false

/-- Art. 1(1) and (3): exactly one of the duty and the registration is on. -/
theorem duty_xor_registration (s : ImportStatus) : (dutyApplies s) ≠ registered s := by
  cases s <;> decide

/-- Art. 1(2): the duty is levied from 6 November 2008. -/
def dutyAppliesFrom : Date := ⟨2008, 11, 6⟩

/-- Art. 2: publication on 29 July 2009 (OJ L 197). -/
def published : Date := ⟨2009, 7, 29⟩

/-- Art. 1(2): the levy is retroactive, over eight months before publication. -/
theorem retroactive : dutyAppliesFrom.toDays < published.toDays := by decide

/-- Art. 1(2): the retroactive period in days. -/
theorem retroactive_days : published.toDays - dutyAppliesFrom.toDays = 265 := by decide

/-- Art. 1(1): the review is open until terminated. -/
def reviewOpen (terminated : Bool) : Bool :=
  !terminated

/-- Art. 1(1): the review is terminated. -/
theorem review_terminated : reviewOpen true = false := rfl

/-! ## Art. 2: entry into force -/

/-- Art. 2: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: 30 July 2009. -/
theorem entry_eq : entryDate = ⟨2009, 7, 30⟩ := by decide

/-- Art. 2: exactly one day after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  entryIntoForce_offset published .dayFollowing 1 rfl

end EuLaw.Trade.PetNewExporter681
