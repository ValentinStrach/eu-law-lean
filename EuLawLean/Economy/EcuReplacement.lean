import EuLawLean.Time.Calendar

/-!
# Replacement of the European unit of account by the ECU:
Council Regulation (EEC, Euratom) No 3308/80

Source: Council Regulation (EEC, Euratom) No 3308/80 of 16 December 1980 on the replacement
of the European unit of account by the ECU in Community legal instruments, OJ L 345,
20.12.1980, p. 1, ELI <http://data.europa.eu/eli/reg/1980/3308/oj>, original text (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: in all Community legal instruments applying at the time of entry into force,
  "European unit of account" is replaced by "ECU".
* Art. 2: the definition of the European unit of account in force before entry continues
  to apply to rights and obligations arising before entry which were determined in
  European units of account.
* Art. 3: entry into force on 1 January 1981, binding and directly applicable.

Assumptions: none. Not modelled: the amounts of the instruments concerned and the
definition of the ECU in Regulation 3180/78.

The two articles are complementary: the renaming covers instruments still applying at
entry, while the old definition survives for pre-entry rights and obligations, which the
module proves as an exception that wins over the renaming.
-/

namespace EuLaw.Economy.EcuReplacement

open EuLaw.Time

/-- The two unit names concerned (Art. 1). -/
inductive UnitName where
  | europeanUnitOfAccount
  | ecu
  deriving DecidableEq, Repr

/-- Art. 1: an instrument still applying at entry into force is renamed to the ECU. -/
def renamed (applyingAtEntry : Bool) : Bool :=
  applyingAtEntry

/-- An applying instrument is renamed. -/
theorem renamed_yes : renamed true = true := rfl

/-- One no longer applying is not. -/
theorem renamed_no : renamed false = false := rfl

/-- The unit name in an instrument under Art. 1. -/
def nameIn (applyingAtEntry : Bool) : UnitName :=
  if renamed applyingAtEntry then .ecu else .europeanUnitOfAccount

/-- An applying instrument uses the ECU. -/
theorem name_ecu : nameIn true = .ecu := rfl

/-- One no longer applying keeps the old name. -/
theorem name_old : nameIn false = .europeanUnitOfAccount := rfl

/-- Art. 2: the old definition is kept for rights and obligations arising before entry and
    determined in European units of account. -/
def keepsOldDefinition (aroseBefore determinedInEUA : Bool) : Bool :=
  aroseBefore && determinedInEUA

/-- Both conditions keep it. -/
theorem keeps_both : keepsOldDefinition true true = true := rfl

/-- A later right does not. -/
theorem later_right_not_kept : keepsOldDefinition false true = false := rfl

/-- Nor does an amount in another unit. -/
theorem other_unit_not_kept : keepsOldDefinition true false = false := rfl

/-- The effective name: the Art. 2 exception first, then the Art. 1 renaming. -/
def effectiveName (applyingAtEntry aroseBefore determinedInEUA : Bool) : UnitName :=
  if keepsOldDefinition aroseBefore determinedInEUA then .europeanUnitOfAccount
  else nameIn applyingAtEntry

/-- The exception wins: a pre-entry amount stays in European units of account even in an
    instrument still applying. -/
theorem exception_wins : effectiveName true true true = .europeanUnitOfAccount := rfl

/-- Without the exception, the instrument is renamed. -/
theorem rename_without_exception : effectiveName true false true = .ecu := rfl

/-- Outside an applying instrument, the old name remains. -/
theorem no_rename_outside : effectiveName false false false = .europeanUnitOfAccount := rfl

/-- Adoption in Brussels, 16 December 1980. -/
def adoptedOn : Date := ⟨1980, 12, 16⟩

/-- Publication in the Official Journal, 20 December 1980. -/
def publishedOn : Date := ⟨1980, 12, 20⟩

/-- Art. 3: entry into force on 1 January 1981. -/
def inForceOn : Date := ⟨1981, 1, 1⟩

/-- The Regulation was published after its adoption. -/
theorem publication_after_adoption : adoptedOn.toDays < publishedOn.toDays := by decide

/-- It entered into force after publication. -/
theorem entry_after_publication : publishedOn.toDays < inForceOn.toDays := by decide

/-- And after adoption. -/
theorem entry_after_adoption : adoptedOn.toDays < inForceOn.toDays := by decide

/-- It entered into force in the year following its adoption. -/
theorem entry_year : inForceOn.year = adoptedOn.year + 1 := by decide

/-- Art. 3: directly applicable, so no transposition is needed. -/
def needsTransposition (_memberState : String) : Bool := false

/-- None. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

end EuLaw.Economy.EcuReplacement
