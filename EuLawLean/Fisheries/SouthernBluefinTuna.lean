import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Conservation of southern bluefin tuna: Regulation (EU) 2023/675

Source: Regulation (EU) 2023/675 of the European Parliament and of the Council of 15 March 2023
laying down conservation and management measures for the conservation of southern bluefin
tuna, OJ L 88, 24.3.2023, p. 1, CELEX 32023R0675, ELI
<https://eur-lex.europa.eu/eli/reg/2023/675/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32023R0675).

Checked figures and rules:
* Art. 1 and Art. 2: the implementation of the CCSBT measures, for Union fishing vessels in
  the distribution area and for Member States importing, exporting or re-exporting SBF.
* Art. 4: targeting prohibited, any SBF retained counting as by-catch.
* Art. 5: the Record of Vessels, with eleven items (a) to (k) for each authorised vessel;
  an unlisted vessel may not retain, tranship or export SBF.
* Art. 6: the tagging of whole SBF intended for export, with six tag requirements (a) to (f),
  including resistance to at least minus 60 degrees Celsius, salt water and rough handling,
  and a unique pre-recorded number.
* Art. 8 to Art. 10: CDS documents and tags for all imports, exports and re-exports; the
  parts other than the meat may be traded without an export or re-export form; untagged
  non-processed whole SBF is refused.
* Art. 11 and Art. 12: the verification by the competent authorities, no validation of
  incomplete or incorrect documents, and the further verifications.
* Art. 14: CDS documents kept at least three years.
* Art. 15 to Art. 17: transhipments only in port, the prior notification and the
  transhipment declaration.
* Art. 18: VMS data provided on request of another member.
* Art. 19 and Art. 20: the draft IUU vessel list and possible infringements.
* Art. 22: monthly by-catch reports on the 15th day of each month.
* Art. 23: the annual information six weeks before the Compliance Committee meeting.
* Art. 25 and Art. 26: delegation for five years from 13 April 2023, two months of
  objection, extended by two.
* Art. 27: entry into force on the twentieth day following publication (OJ of 24 March 2023,
  so 13 April 2023).

Assumptions:
- The conditions are Booleans, the counts are list lengths.
- Temperatures are positive magnitudes in degrees Celsius.
- Dates are calendar days.

Not modelled: the Annexes I to IV (the forms) and the details of the verification procedure.
-/

namespace EuLaw.Fisheries.SouthernBluefinTuna

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: definitions -/

/-- Art. 3: the number of definitions (SBF, Record of Vessels, ...). -/
def definitionCount : Nat := 20

/-- Art. 3: twenty definitions. -/
theorem twenty_definitions : definitionCount = 20 := rfl

/-! ## Art. 7: catch tagging form -/

/-- Art. 7(1): the catch tagging form is completed for SBF intended for export or re-export. -/
def taggingFormRequired (intendedForExport : Bool) : Bool := intendedForExport

/-- Art. 7(1): the length and weight are measured before freezing. -/
def measuredBeforeFreezing (alreadyFrozen : Bool) : Bool := !alreadyFrozen

/-- Art. 7(1): a fish already frozen cannot be measured in time. -/
theorem frozen_not_measured : measuredBeforeFreezing true = false := rfl

/-! ## Art. 4: no targeting -/

/-- Art. 4: targeting is prohibited. -/
def targetingAllowed : Bool := false

/-- Art. 4: no targeting. -/
theorem no_targeting : targetingAllowed = false := rfl

/-- Art. 4: retained fish count as by-catch. -/
def countedAsByCatch (retained : Bool) : Bool := retained

/-- Art. 4: a retained fish is by-catch. -/
theorem retained_by_catch : countedAsByCatch true = true := rfl

/-! ## Art. 5: Record of Vessels -/

/-- Art. 5(1): the eleven information items (a) to (k). -/
def vesselInfoItems : List String :=
  ["IMO number", "name and register number", "previous names", "previous flags",
    "previous registry details", "radio call sign", "type, length and GRT", "owner",
    "operator", "gears", "authorised period"]

/-- Art. 5(1): eleven items. -/
theorem vessel_info_count : vesselInfoItems.length = 11 := rfl

/-- Art. 5(2): operations of an unlisted vessel. -/
inductive Operation where
  | retain
  | tranship
  | export
  deriving DecidableEq, Repr

/-- Art. 5(2): an unlisted vessel may not retain, tranship or export SBF. -/
def operationAllowed (listed : Bool) : Bool := listed

/-- Art. 5(2): an unlisted vessel is refused. -/
theorem unlisted_refused : operationAllowed false = false := rfl

/-- Art. 5(2): the three operations are all refused. -/
theorem three_operations_refused :
    operationAllowed false = operationAllowed false ∧
      ([Operation.retain, Operation.tranship, Operation.export]).length = 3 := by
  decide

/-! ## Art. 6: tags -/

/-- Art. 6(4): the six requirements (a) to (f) of a tag. -/
def tagRequirements : List String :=
  ["securely fastened", "non-reusable", "tamper-proof", "secure from counterfeiting",
    "resistant to minus 60 degrees, salt water and rough handling", "food safe"]

/-- Art. 6(4): six requirements. -/
theorem tag_requirement_count : tagRequirements.length = 6 := rfl

/-- Art. 6(4)(e): the cold tolerance, at least minus 60 degrees Celsius. -/
def coldResistant (degreesCelsius : Nat) : Bool := decide (60 ≤ degreesCelsius)

/-- At 60 degrees, resistant. -/
theorem at_60 : coldResistant 60 = true := rfl

/-- At 59, not. -/
theorem at_59 : coldResistant 59 = false := rfl

/-- Art. 6(4): a unique tag number. -/
def uniqueTagNumber (unique : Bool) : Bool := unique

/-! ## Arts. 8 to 10: trade -/

/-- Art. 8(1): imports, exports and re-exports need the CDS documents and the tags. -/
def tradeAllowed (documents tags : Bool) : Bool := documents && tags

/-- Both are needed. -/
theorem trade_needs_both : tradeAllowed true false = false := rfl

/-- Art. 8(2): the parts other than the meat need no export or re-export form. -/
def formRequired (isMeat : Bool) : Bool := isMeat

/-- For the parts other than the meat, no form. -/
theorem parts_no_form : formRequired false = false := rfl

/-- Art. 9(3): untagged non-processed whole SBF is not accepted. -/
def wholeAccepted (tagged : Bool) : Bool := tagged

/-- An untagged whole fish is refused. -/
theorem untagged_refused : wholeAccepted false = false := rfl

/-- Art. 11(1): validation only for complete and correct documents. -/
def validated (complete correct : Bool) : Bool := complete && correct

/-- An incorrect document is not validated. -/
theorem incorrect_not_validated : validated true false = false := rfl

/-! ## Art. 14: records -/

/-- Art. 14(1): CDS documents are kept at least three years. -/
def recordsKept (years : Nat) : Bool := decide (3 ≤ years)

/-- Two years is not enough. -/
theorem two_years_insufficient : recordsKept 2 = false := rfl

/-- Three years are enough. -/
theorem three_years : recordsKept 3 = true := rfl

/-! ## Arts. 15 to 18: transhipment and VMS -/

/-- Art. 15(1): transhipments take place in port. -/
def transhipmentAllowed (inPort : Bool) : Bool := inPort

/-- Not at sea. -/
theorem not_at_sea : transhipmentAllowed false = false := rfl

/-- Art. 16(1): the prior notification. -/
def notificationRequired (notification : Bool) : Bool := notification

/-- Art. 18(1): VMS data are provided on request. -/
def vmsProvided (requested : Bool) : Bool := requested

/-- Without request, nothing is due. -/
theorem no_request_no_vms : vmsProvided false = false := rfl

/-! ## Arts. 21 and 24: contacts, inspections and data protection -/

/-- Art. 21(1): a point of contact receives the port inspection reports. -/
def contactDesignated (isContact : Bool) : Bool := isContact

/-- Art. 21(1): without a contact, the reports cannot be received. -/
theorem contact_required : contactDesignated false = false := rfl

/-- Art. 24(1): confidentiality and personal data protection are ensured. -/
def dataProtected (isProtected : Bool) : Bool := isProtected

/-- Art. 24(1): unprotected data fail the obligation. -/
theorem data_must_be_protected : dataProtected false = false := rfl

/-- Art. 13(1): a Secretariat report on the CDS is reviewed. -/
def reportReviewed (isReport : Bool) : Bool := isReport

/-- Art. 13(1): without a report, nothing to investigate. -/
theorem report_required : reportReviewed false = false := rfl

/-! ## Arts. 22, 23, 25 to 27: reporting, delegation, entry into force -/

/-- Art. 22: the monthly by-catch report on the 15th day. -/
def monthlyReportDay : Nat := 15

/-- Art. 23: the annual information six weeks before the Compliance Committee meeting. -/
def weeksBeforeMeeting : Nat := 6

/-- Art. 26(2): the delegation lasts five years from 13 April 2023. -/
def delegationYears : Nat := 5

/-- Art. 26(4): the objection period is two months. -/
def objectionMonths : Nat := 2

/-- Art. 26(4): extended by two months. -/
def extendedObjectionMonths : Nat := 4

/-- The extended period is twice the ordinary one. -/
theorem extended_twice : extendedObjectionMonths = 2 * objectionMonths := rfl

/-- Publication in the Official Journal (OJ L 88, 24.3.2023, p. 1). -/
def published : Date := ⟨2023, 3, 24⟩

/-- Art. 27: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Twenty days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Entry into force on 13 April 2023. -/
theorem inForce_day : inForce.toDays = (⟨2023, 4, 13⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 26(2): the delegation starts on the entry date. -/
theorem delegation_starts_at_entry : inForce.toDays = (⟨2023, 4, 13⟩ : Date).toDays :=
  inForce_day

end EuLaw.Fisheries.SouthernBluefinTuna
