import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Messages of the excise movement system: Implementing Regulation (EU) 2022/1637

Source: Commission Implementing Regulation (EU) 2022/1637 of 5 July 2022 laying down the rules
for the application of Council Directive (EU) 2020/262 as regards the exemption certificate and
the electronic messages exchanged for the movement of excise goods, OJ L 247, 23.9.2022, p. 57,
ELI <http://data.europa.eu/eli/reg_impl/2022/1637/oj>, consolidated text 02022R1637-20240213,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the form of the exemption certificate of Art. 12(1) of Directive 2020/262 is the Annex, and
  Member States using it under Art. 12(2) inform the Commission.
* Art. 2: the draft electronic administrative document (EAD) is submitted to the Member State of
  dispatch no earlier than seven days before the indicated dispatch date.
* Art. 3: cancellation with an electronic verification of the draft cancellation message.
* Art. 4: change of destination or consignee, with verification, date and sequence number,
  update of the EAD, and forwarding to the destination authority where neither the Member State
  nor the consignee changes.
* Art. 4a: the export verification result is notified to the dispatch authority.
* Art. 5: splitting of energy products, one draft splitting message per destination.
* Art. 6: draft electronic simplified administrative document, no earlier than seven days before
  dispatch.
* Art. 7: change of destination after release for consumption.
* Art. 7a: fallback documents where the system is unavailable.
* Art. 8: repeal of Regulation 31/96.
* Art. 9: entry into force on the twentieth day following publication, application from
  13 February 2023.

Assumptions: the data fields of the messages are the Annex data of Delegated Regulation
2022/1636, not repeated here.
-/

namespace EuLaw.Tax.ExciseDocumentMessages

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The seven-day rule (Arts. 2 and 6) -/

/-- Arts. 2(2) and 6(2): the draft document may be submitted no earlier than seven days before
    dispatch. -/
def sevenDays : Nat := 7

/-- Whether a submission on a date is in time for a dispatch on another, in days: the submission
    must not be more than seven days before the dispatch. -/
def submittedInTime (dispatch submission : Date) : Bool :=
  decide (dispatch.toDays - sevenDays ≤ submission.toDays)

/-- Exactly seven days before is in time. -/
theorem seven_days_before : submittedInTime ⟨2026, 1, 15⟩ ⟨2026, 1, 8⟩ = true := by decide

/-- Eight days before is not. -/
theorem eight_days_before : submittedInTime ⟨2026, 1, 15⟩ ⟨2026, 1, 7⟩ = false := by decide

/-- Submitting on a later day is still no earlier than seven days before. -/
theorem after_dispatch : submittedInTime ⟨2026, 1, 15⟩ ⟨2026, 1, 16⟩ = true := by decide

/-- The dispatch day itself is in time. -/
theorem same_day : submittedInTime ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ = true := by decide

/-! ## Verification before validation (Arts. 3, 4 and 5) -/

/-- A message is acted upon only if the electronic verification found the data valid, and each
    validation adds a date, a time and a sequence number. -/
def validatedAfterVerification (verified valid : Bool) : Bool :=
  verified && valid

/-- Without verification no validation. -/
theorem no_validation_without_verification (v : Bool) :
    validatedAfterVerification false v = false := by
  cases v <;> rfl

/-- Art. 4: the EAD is updated after a change of destination. -/
def eadUpdated (changeValid : Bool) : Bool := changeValid

/-- Art. 4: a valid change updates the EAD. -/
theorem updated : eadUpdated true = true := rfl

/-- Art. 5: one splitting message per destination. -/
def splittingMessages (destinations : List String) : Nat :=
  destinations.length

/-- Art. 5: three destinations need three messages. -/
theorem three_messages : splittingMessages ["A", "B", "C"] = 3 := rfl

/-- Art. 5: no destination needs no message. -/
theorem no_destination : splittingMessages [] = 0 := rfl

/-- Art. 4a: the export verification result is notified to the dispatch authority. -/
def notifiedToDispatch (notified : Bool) : Bool := notified

/-! ## Fallback and repeal (Arts. 7a and 8) -/

/-- Art. 7a: fallback documents are used where the system is unavailable. -/
def fallbackUsed (systemUnavailable : Bool) : Bool := systemUnavailable

/-- Art. 7a: with the system available, no fallback. -/
theorem no_fallback_when_available : fallbackUsed false = false := rfl

/-- Art. 8: Regulation 31/96 is repealed. -/
def repealedRegulation : String := "31/96"

/-- Art. 8: the repealed Regulation is 31/96. -/
theorem repealed : repealedRegulation = "31/96" := rfl

/-! ## Entry into force and application (Art. 9) -/

/-- Art. 9: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 9: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 9: application from 13 February 2023, the date also fixed by Delegated Regulation
    2022/1636. -/
def applicationDate : Date := ⟨2023, 2, 13⟩

end EuLaw.Tax.ExciseDocumentMessages
