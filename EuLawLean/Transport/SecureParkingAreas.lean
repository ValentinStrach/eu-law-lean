import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Safe and secure parking areas: Regulation (EU) 2022/1012

Source: Commission Delegated Regulation (EU) 2022/1012 of 7 April 2022 supplementing
Regulation (EC) No 561/2006 with regard to the establishment of standards detailing the level
of service and security of safe and secure parking areas and to the procedures for their
certification, OJ L 170, 28.6.2022, p. 27, CELEX 32022R1012, ELI
<https://eur-lex.europa.eu/eli/reg_del/2022/1012/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32022R1012).

Checked figures and rules:
* Art. 1: certification requires (a) all the standards of the minimum level of service of
  Annex I Section A and (b) all the standards of one of the security levels of Section B.
* Art. 2: certification follows the standards and procedures of Annex II.
* Art. 3: the Commission assesses by 7 April 2026 whether the Annexes need amending (four
  years after the adoption of the act on 7 April 2022).
* Art. 4: entry into force on the twentieth day following publication (OJ of 28 June 2022, so
  18 July 2022).
* Annex I Section A, Table 1: the minimum level of service in five groups (gender-friendly
  sanitary facilities, food and beverage, communication connections, power supply, emergency
  contact points), with electric power for refrigerated vehicles required by 31 December 2026.
* Annex I Section B: four security levels (Tables 2 to 5), one of which must be fully met.
* Annex II: certification procedures, including audits, re-audits and unannounced audits, and
  complaint mechanisms.

Assumptions:
- The standards are Booleans: all of Section A, one level of Section B.
- Security levels are natural numbers 1 to 4.
- Dates are calendar days.

Not modelled: the detailed content of the standards, Table 1 and Tables 2 to 5 beyond
their structure.
-/

namespace EuLaw.Transport.SecureParkingAreas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: service and security levels -/

/-- Art. 1: certification needs the whole of Section A and one complete security level.
    (The security level is passed as already complete.) -/
def certified (sectionAComplete oneSecurityLevelComplete : Bool) : Bool :=
  sectionAComplete && oneSecurityLevelComplete

/-- Art. 1(a): without Section A, no certification. -/
theorem no_certification_without_service : certified false true = false := rfl

/-- Art. 1(b): without a security level, no certification. -/
theorem no_certification_without_security : certified true false = false := rfl

/-- Art. 1: both together suffice. -/
theorem certified_both : certified true true = true := rfl

/-- Annex I Section B: the four security levels (Tables 2 to 5). -/
def securityLevels : List Nat := [1, 2, 3, 4]

/-- Four levels. -/
theorem level_count : securityLevels.length = 4 := rfl

/-- Annex I: a level between 1 and 4. -/
def validLevel (level : Nat) : Bool := decide (1 ≤ level) && decide (level ≤ 4)

/-- Level 1 is valid. -/
theorem level_1 : validLevel 1 = true := rfl

/-- Level 4 is valid. -/
theorem level_4 : validLevel 4 = true := rfl

/-- Level 0 is not. -/
theorem level_0 : validLevel 0 = false := rfl

/-- Level 5 is not. -/
theorem level_5 : validLevel 5 = false := rfl

/-- Annex I Section A: the five groups of Table 1. -/
def serviceGroups : List String :=
  ["sanitary facilities", "food and beverage", "communication", "power supply",
    "emergency contacts"]

/-- Five groups. -/
theorem service_group_count : serviceGroups.length = 5 := rfl

/-- Annex I: the winter-power deadline of 31 December 2026. -/
def refuellingPowerDeadline : Date := ⟨2026, 12, 31⟩

/-! ## Art. 2: certification procedures -/

/-- Annex II: the three kinds of audit. -/
def auditKinds : List String := ["audit", "re-audit", "unannounced audit"]

/-- Three kinds. -/
theorem audit_count : auditKinds.length = 3 := rfl

/-- Annex II: complaint mechanisms are available to users. -/
def complaintsAvailable (available : Bool) : Bool := available

/-- An operator without a complaint mechanism is non-compliant. -/
theorem complaints_required : complaintsAvailable false = false := rfl

/-- Annex II: a certificate is issued only for a compliant area. -/
def certificateIssued (compliant : Bool) : Bool := compliant

/-! ## Arts. 3 and 4: revision and entry into force -/

/-- Art. 3: the revision date, 7 April 2026. -/
def revisionDate : Date := ⟨2026, 4, 7⟩

/-- The adoption date of the act, 7 April 2022. -/
def adopted : Date := ⟨2022, 4, 7⟩

/-- Art. 3: four years later, 1 461 days (one of them a leap year). -/
theorem four_years : revisionDate.toDays = adopted.toDays + 1461 := by decide

/-- Publication in the Official Journal (OJ L 170, 28.6.2022, p. 27). -/
def published : Date := ⟨2022, 6, 28⟩

/-- Art. 4: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Twenty days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Entry into force on 18 July 2022. -/
theorem inForce_day : inForce.toDays = (⟨2022, 7, 18⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- The refrigerated-vehicle power deadline comes after entry into force. -/
theorem power_deadline_after_entry : inForce.toDays < refuellingPowerDeadline.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 3: the revision date precedes the power deadline. -/
theorem revision_before_power : revisionDate.toDays < refuellingPowerDeadline.toDays := by
  decide

end EuLaw.Transport.SecureParkingAreas
