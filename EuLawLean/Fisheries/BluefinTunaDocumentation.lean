import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Bluefin tuna catch documentation: Regulation (EU) 2023/2833

Source: Regulation (EU) 2023/2833 of the European Parliament and of the Council on the bluefin
tuna catch documentation programme and the mandatory use of the electronic BCD (eBCD) system,
repealing Regulation (EU) No 640/2010, OJ L 2833, 20.12.2023, p. 1, CELEX 32023R2833, ELI
<https://eur-lex.europa.eu/eli/reg/2023/2833/oj>, consolidated version
02023R2833-20251213, retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: the Union bluefin tuna catch documentation programme implementing the ICCAT scheme
  and the mandatory eBCD system, excluding fish parts other than the meat (heads, eyes,
  roes, guts, tails).
* Art. 2: the definitions (BCD, bluefin tuna, Convention area, domestic trade, import,
  export, re-export, trap and farm Member States, CPCs).
* Art. 3: the eBCD system for any catch, landing, transfer (intra- and inter-farm),
  transhipment, caging, harvest, domestic trade, import, export or re-export, paper BCDs only
  in exceptional cases (Art. 11); the BCD in English, French or Spanish; each lot with a
  validated BCD and, where applicable, a transfer declaration or BFTRC, and a lot with the
  same presentation, area and vessel group or trap; no operation without the BCD; a unique
  document number per flag or trap Member State; grouped BCDs for multiple catches of one
  vessel or joint fishing operations, replacing the originals; by-catch by non-target
  vessels may be traded; fish dead during transfer, towing or caging may be traded; sport
  and recreational catches (sale prohibited) are not covered.
* Art. 4: the BCD completed and validated by the competent authority of the flag, trap, farm
  or seller Member State; validation only with accurate information, catch within the quotas
  and ICCAT compliance (3); no validation where all fish are tagged (4); a logbook or sales
  note as a temporary BCD for less than 1 tonne or fewer than three fish, with validation
  within seven days (5); the trade information validated before export; export only if the
  prior intra-Union trade is recorded (8).
* Art. 5: internal sales recorded (no validation), domestic trade between Member States
  validated for the GG, DR and RD forms with exceptions.
* Art. 6: tagging programmes, with the tags replacing the validation where applied.
* Art. 7 and Art. 8: a validated BFTRC accompanies each re-exported lot, validated by the
  Member State of re-export.
* Art. 9: verification of the lots by the competent authorities.
* Art. 10: registration of users in the eBCD system, notification and verification of
  information.
* Art. 11: paper BCDs or printed eBCDs only in the listed cases (e.g. landings of less than
  one tonne or fewer than three fish).
* Art. 12: communication and conservation of the validated paper documents.
* Art. 13: an annual report by 15 August covering the previous year.
* Art. 14: delegated acts to adapt the Regulation to binding ICCAT measures.
* Art. 15: exercise of the delegation.
* Art. 16: repeal of Regulation 640/2010.
* Art. 17: entry into force on the twentieth day following publication (OJ of 20 December
  2023, so 9 January 2024).

Assumptions:
* Quantities are in kilograms, the fish counts whole numbers.
* The validation conditions are Booleans.
* Dates are calendar days.

Not modelled: the Annexes I to III (BCD format, data, instructions) and the details of
Arts. 5 to 12 beyond what is stated above.
-/

namespace EuLaw.Fisheries.BluefinTunaDocumentation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: the documented operations -/

/-- Art. 3(1): the operations recorded in the eBCD system. -/
def documentedOperations : List String :=
  ["catch", "landing", "transfer", "transhipment", "caging", "harvest", "domestic trade",
    "import", "export", "re-export"]

/-- Art. 3(1): ten operations. -/
theorem operation_count : documentedOperations.length = 10 := rfl

/-- Art. 3(2): the official languages of ICCAT. -/
def iccatLanguages : List String := ["English", "French", "Spanish"]

/-- Art. 3(2): three languages. -/
theorem language_count : iccatLanguages.length = 3 := rfl

/-- Art. 3(3): the elements a lot must share. -/
def sameLot (presentation area vesselOrTrap : Bool) : Bool :=
  presentation && area && vesselOrTrap

/-- Art. 3(3): all three are needed. -/
theorem lot_needs_all : sameLot true true false = false := rfl

/-- Art. 3(4): an operation is allowed only with a BCD. -/
def operationAllowed (bcd : Bool) : Bool := bcd

/-- Art. 3(4): without the BCD, no operation. -/
theorem no_operation_without_bcd : operationAllowed false = false := rfl

/-- Art. 3(6): the two cases of a grouped BCD. -/
inductive GroupedCase where
  | multipleCatchesSameVessel
  | jointFishingOperations
  deriving DecidableEq, Repr

/-- Art. 3(6): two cases. -/
def groupedCases : List GroupedCase := [.multipleCatchesSameVessel, .jointFishingOperations]

/-- Art. 3(6): two cases. -/
theorem grouped_case_count : groupedCases.length = 2 := rfl

/-- Art. 3(10): sport and recreational fisheries, whose sale is prohibited, are excluded. -/
def inScope (recreational : Bool) : Bool := !recreational

/-- Art. 3(10): recreational fisheries are out of scope. -/
theorem recreational_excluded : inScope true = false := rfl

/-! ## Art. 4: validation -/

/-- Art. 4(3): the three conditions of validation. -/
def mayValidate (accurate withinQuota iccatCompliant : Bool) : Bool :=
  accurate && withinQuota && iccatCompliant

/-- Art. 4(3): without accurate information, no validation. -/
theorem needs_accuracy : mayValidate false true true = false := rfl

/-- Art. 4(3): without the quota available, no validation. -/
theorem needs_quota : mayValidate true false true = false := rfl

/-- Art. 4(3): with all three, validation. -/
theorem validates : mayValidate true true true = true := rfl

/-- Art. 4(4): no validation where all fish are tagged. -/
def validationRequired (tagged : Bool) : Bool := !tagged

/-- Art. 4(4): not required for tagged fish. -/
theorem tagged_no_validation : validationRequired true = false := rfl

/-- Art. 4(5): the small-quantity threshold, less than 1 tonne or fewer than 3 fish. -/
def smallQuantity (kilograms fish : Nat) : Bool :=
  decide (kilograms < 1000) || decide (fish < 3)

/-- Art. 4(5): 999 kg is small. -/
theorem small_999 : smallQuantity 999 10 = true := rfl

/-- Art. 4(5): 2 fish is small. -/
theorem small_two_fish : smallQuantity 5000 2 = true := rfl

/-- Art. 4(5): 1 tonne and 3 fish is not. -/
theorem not_small : smallQuantity 1000 3 = false := rfl

/-- Art. 4(5): the validation within seven days. -/
def sevenDaysOk (days : Nat) : Bool := decide (days ≤ 7)

/-- Art. 4(5): on the seventh day, in time. -/
theorem seven_days : sevenDaysOk 7 = true := rfl

/-- Art. 4(5): on the eighth, late. -/
theorem eight_days : sevenDaysOk 8 = false := rfl

/-- Art. 4(8): export only if the prior intra-Union trade is recorded. -/
def exportAllowed (priorRecorded : Bool) : Bool := priorRecorded

/-- Art. 4(8): without the prior record, no export. -/
theorem no_export_without_record : exportAllowed false = false := rfl

/-! ## Arts. 5, 7 and 8: domestic trade and re-export -/

/-- Art. 5(1): internal sales are recorded but not validated. -/
def internalSaleValidated (internalSale : Bool) : Bool := !internalSale

/-- Art. 5(1): an internal sale needs no validation. -/
theorem internal_not_validated : internalSaleValidated true = false := rfl

/-- Art. 7(1): a re-export needs a validated BFTRC. -/
def reExportAllowed (bftrc : Bool) : Bool := bftrc

/-- Art. 7(1): without it, no re-export. -/
theorem no_re_export_without_bftrc : reExportAllowed false = false := rfl

/-! ## Arts. 13 to 17: report, delegation, repeal, entry into force -/

/-- Art. 13(1): the annual report is due by 15 August. -/
def annualReportMonth : Nat := 8

/-- Art. 13(1): on the 15th. -/
def annualReportDay : Nat := 15

/-- Art. 15: the objection period of the delegation. -/
def objectionMonths : Nat := 2

/-- Art. 15: extended by two months. -/
def extendedObjectionMonths : Nat := 4

/-- Art. 15: the extended period is twice the ordinary one. -/
theorem extended_twice : extendedObjectionMonths = 2 * objectionMonths := rfl

/-- Art. 16: Regulation 640/2010 is repealed. -/
def inForceAfterRepeal (oldAct : Bool) : Bool := !oldAct

/-- Art. 16: the old Regulation is no longer in force. -/
theorem repealed : inForceAfterRepeal true = false := rfl

/-- Publication in the Official Journal (OJ L 2833, 20.12.2023, p. 1). -/
def published : Date := ⟨2023, 12, 20⟩

/-- Art. 17: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 17: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 17: entry into force on 9 January 2024. -/
theorem inForce_day : inForce.toDays = (⟨2024, 1, 9⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Fisheries.BluefinTunaDocumentation
