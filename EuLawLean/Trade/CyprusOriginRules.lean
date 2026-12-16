import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Application of the EEC-Cyprus origin rules decision: Council Regulation (EEC)
No 3202/90

Source: Council Regulation (EEC) No 3202/90 on the application of Decision No 3/90 of the
EEC-Cyprus Association Council amending, on account of the accession of the Kingdom of
Spain and the Portuguese Republic, the Protocol concerning the definition of the concept
of `originating products` and methods of administrative cooperation, OJ L 307, 7.11.1990,
p. 1, ELI <http://data.europa.eu/eli/reg/1990/3202/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Decision No 3/90 applies in the Community, its text attached.
* Art. 2: entry into force on the day of publication; application from 1 January 1988,
  so retroactively.
* Decision No 3/90, Art. 1(1): the EUR.1 certificates issued retrospectively bear one of
  nine endorsement phrases, in nine languages.
* Decision, Art. 1(2): the duplicate certificates bear one of eight words.
* Decision, Art. 1(3): the transitional rule for goods complying with Title I and, on
  1 January 1988, in transit or in the Community (Canary Islands, Ceuta and Melilla
  included).
* Decision, Art. 2: the Decision enters into force on 1 January 1988, though made on
  22 October 1990.
* The two acceding States are Spain and Portugal.

Assumptions: the language of each phrase is identified from the phrase itself. Not
modelled: the remaining technical amendments of the Decision.
-/

namespace EuLaw.Trade.CyprusOriginRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Endorsement phrases (Decision, Art. 1) -/

/-- The nine retroactive endorsement phrases with their languages. -/
def retroactivePhrases : List (String × String) :=
  [("FR", "DÉLIVRÉ A POSTERIORI"), ("DA", "UDSTEDT EFTERFOELGENDE"),
   ("DE", "NACHTRAEGLICH AUSGESTELLT"), ("EL", "EKDOTHEN EK TON YSTERON"),
   ("EN", "ISSUED RETROSPECTIVELY"), ("ES", "EXPEDIDO A POSTERIORI"),
   ("IT", "RILASCIATO A POSTERIORI"), ("NL", "AFGEGEVEN A POSTERIORI"),
   ("PT", "EMITIDO A POSTERIORI")]

/-- Nine languages. -/
theorem retroactive_count : retroactivePhrases.length = 9 := rfl

/-- The languages are distinct. -/
theorem languages_distinct : (retroactivePhrases.map (·.1)).eraseDups.length = 9 := by decide

/-- The phrases are distinct too. -/
theorem phrases_distinct : (retroactivePhrases.map (·.2)).eraseDups.length = 9 := by decide

/-- The English phrase, one of the nine. -/
theorem english_phrase :
    (retroactivePhrases.map (·.2)).contains "ISSUED RETROSPECTIVELY" = true := by decide

/-- The eight duplicate-certificate words. -/
def duplicateWords : List String :=
  ["DUPLICATA", "DUPLICAAT", "DUPLIKAT", "ANTIGRAFO", "DUPLICADO", "DUPLICATO",
   "DUPLICATE", "SEGUNDA VIA"]

/-- Eight words. -/
theorem duplicate_count : duplicateWords.length = 8 := rfl

/-- The retroactive phrases are more numerous than the duplicate words: nine against
    eight. -/
theorem more_phrases : duplicateWords.length < retroactivePhrases.length := by decide

/-! ## The acceding States -/

/-- The two States whose accession motivated the Decision. -/
def accedingStates : List String := ["Spain", "Portugal"]

/-- Two States. -/
theorem acceding_count : accedingStates.length = 2 := rfl

/-! ## Retroactivity (Regulation, Art. 2; Decision, Art. 2) -/

/-- The Decision's nominal effect date, 1 January 1988. -/
def effectDate : Date := ⟨1988, 1, 1⟩

/-- The Decision's adoption, 22 October 1990. -/
def decidedOn : Date := ⟨1990, 10, 22⟩

/-- The Regulation's publication, 7 November 1990. -/
def published : Date := ⟨1990, 11, 7⟩

/-- The Decision took effect before it was even adopted. -/
theorem effect_before_decision : effectDate.toDays < decidedOn.toDays := by decide

/-- The Regulation applies before its publication. -/
theorem effect_before_publication : effectDate.toDays < published.toDays := by decide

/-- The gap in days between the effect date and the publication, 1 041 days. -/
theorem retrospective_span : published.toDays - effectDate.toDays = 1041 := by decide

/-- Regulation, Art. 2: entry into force on the publication day, 7 November 1990. -/
def entryDate : Date := entryIntoForce published (some .dayOfPublication)

/-- The entry date is the publication date. -/
theorem entry_eq : entryDate = ⟨1990, 11, 7⟩ := by decide

/-- Regulation, Art. 2: application from 1 January 1988 is retroactive, the application
    date preceding the entry date. -/
theorem retroactive : effectDate.toDays < entryDate.toDays := by decide

/-! ## Transitional rule (Decision, Art. 1(3)) -/

/-- The two situations of the goods on 1 January 1988: in transit, or in the Community
    (with the Canary Islands, Ceuta and Melilla). -/
def transitionalSituations : List String := ["in transit", "in the Community"]

/-- Two situations. -/
theorem transitional_count : transitionalSituations.length = 2 := rfl

/-- The transitional rule requires goods complying with Title I as well. -/
def transitionalApplies (titleIOk inOneSituation : Bool) : Bool := titleIOk && inOneSituation

/-- Compliance alone suffices with one situation. -/
theorem transitional_yes : transitionalApplies true true = true := rfl

/-- Without Title I compliance, it does not apply. -/
theorem transitional_no : transitionalApplies false true = false := by
  cases true <;> rfl

end EuLaw.Trade.CyprusOriginRules
