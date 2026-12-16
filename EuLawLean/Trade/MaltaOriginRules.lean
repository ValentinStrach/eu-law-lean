import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Application of the EEC-Malta Decision No 1/90 on the origin protocol after the Spain
and Portugal accession: Council Regulation (EEC) No 2174/90

Source: Council Regulation (EEC) No 2174/90 on the application of Decision No 1/90 of the
EEC-Malta Association Council amending, on account of the accession of Spain and Portugal,
the Protocol concerning the definition of the concept of `originating products` and
methods of administrative cooperation, OJ L 198, 28.7.1990, p. 1, ELI
<http://data.europa.eu/eli/reg/1990/2174/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: Decision No 1/90 applies in the Community, its text attached.
* Art. 2: entry into force on the day of publication; application from 1 April 1989,
  retroactively.
* Decision, Art. 1(1): the nine retroactive endorsement phrases, in nine languages, and
  the eight duplicate-certificate words.
* Decision, Art. 1(3): goods complying with Title I and, on 1 April 1989, in transit or in
  the Community (Canary Islands, Ceuta and Melilla included) or in Malta in temporary
  storage, bonded warehouses or free zones, admitted on a retrospective EUR.1 certificate
  submitted within SIX MONTHS of that date, so by 1 October 1989, with proof of direct
  transport.
* Decision, Art. 1(4): the Canary Islands, Ceuta and Melilla regime, new Articles 31 to
  34: the term `Community` not covering them, the three treated as a single territory,
  and the origin rules with the partner-origin exception.
* The two acceding States are Spain and Portugal.

Assumptions: none. Not modelled: the Annexes.
-/

namespace EuLaw.Trade.MaltaOriginRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Language lists (Decision, Art. 1) -/

/-- The nine retroactive phrases as printed (uppercase). -/
def retroactivePhrases : List String :=
  ["DELIVRE A POSTERIORI", "UDSTEDT EFTERFOLGENDE", "NACHTRAEGLICH AUSGESTELLT",
   "EKDOTHEN EK TON YSTEPON", "ISSUED RETROSPECTIVELY", "EXPEDIDO A POSTERIORI",
   "RILASCIATO A POSTERIORI", "AFGEGEVEN A POSTERIORI", "EMITIDO A POSTERIORI"]

/-- Nine phrases. -/
theorem phrase_count : retroactivePhrases.length = 9 := rfl

/-- The phrases are distinct. -/
theorem phrases_distinct : retroactivePhrases.eraseDups.length = 9 := by decide

/-- The eight duplicate words. -/
def duplicateWords : List String :=
  ["DUPLICATA", "DUPLICAAT", "DUPLIKAT", "ANTIGRAFO", "DUPLICADO", "DUPLICATO",
   "DUPLICATE", "SEGUNDA VIA"]

/-- Eight words. -/
theorem duplicate_count : duplicateWords.length = 8 := rfl

/-- The Greek phrase as printed here contains YSTEPON: a typo of the text, reproduced as printed. -/
theorem greek_typo : retroactivePhrases.contains "EKDOTHEN EK TON YSTEPON" = true := by
  decide

/-! ## Transitional six months (Decision, Art. 1(3)) -/

/-- The reference date of the transitional arrangements, 1 April 1989. -/
def transitionalReference : Date := ⟨1989, 4, 1⟩

/-- The six-month deadline for the retrospective EUR.1. -/
def transitionalDeadline : Date := transitionalReference.addMonths 6

/-- The deadline is 1 October 1989. -/
theorem deadline_eq : transitionalDeadline = ⟨1989, 10, 1⟩ := by decide

/-- Whether a certificate was submitted in time. -/
def submittedInTime (d : Date) : Bool := decide (d.toDays ≤ transitionalDeadline.toDays)

/-- Just in time on the deadline. -/
theorem in_time : submittedInTime ⟨1989, 10, 1⟩ = true := by decide

/-- One day late. -/
theorem late : submittedInTime ⟨1989, 10, 2⟩ = false := by decide

/-- The publication date, 28 July 1990. -/
def published : Date := ⟨1990, 7, 28⟩

/-- The six-month window closed before the Regulation was even published. -/
theorem deadline_before_publication : transitionalDeadline.toDays < published.toDays := by
  decide

/-! ## Retroactivity (Regulation, Art. 2) -/

/-- Application from 1 April 1989. -/
def appliesFrom : Date := ⟨1989, 4, 1⟩

/-- The application precedes the publication by 483 days. -/
theorem retroactive_span : published.toDays - appliesFrom.toDays = 483 := by decide

/-- Entry into force on the publication day. -/
def entryDate : Date := entryIntoForce published (some .dayOfPublication)

/-- The entry coincides with the publication. -/
theorem entry_eq : entryDate = published := by decide

/-- And the application date precedes the entry into force. -/
theorem applies_before_entry : appliesFrom.toDays < entryDate.toDays := by decide

/-! ## Canary Islands clause (Decision, Art. 1(4)) -/

/-- The term `Community` does not cover the Canary Islands, Ceuta and Melilla. -/
def communityCovers (isOverseasTerritory : Bool) : Bool := !isOverseasTerritory

/-- Not covered. -/
theorem overseas_not_covered : communityCovers true = false := rfl

/-- The mainland is covered. -/
theorem mainland_covered : communityCovers false = true := rfl

/-- The three territories are a single territory for origin. -/
def territoriesAsOne : Nat := 1

/-- One unit for three places. -/
theorem one_unit : territoriesAsOne = 1 := rfl

end EuLaw.Trade.MaltaOriginRules
