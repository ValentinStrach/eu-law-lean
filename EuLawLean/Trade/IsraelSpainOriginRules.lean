import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Application of the EEC-Israel Decision No 2/91 on the origin protocol after the
Spain and Portugal accession: Council Regulation (EEC) No 2230/91

Source: Council Regulation (EEC) No 2230/91 on the application of Decision No 2/91 of the
EEC-Israel Cooperation Council amending, on account of the accession of Spain and Portugal,
the Protocol concerning the definition of the concept of `originating products` and
methods of administrative cooperation, OJ L 211, 31.7.1991, p. 3, ELI
<http://data.europa.eu/eli/reg/1991/2230/oj>, original text (never consolidated),
retrieved from CELLAR. Sibling of Regulation 2229/91 (Decision No 1/91).

Checked figures and rules:
* Art. 1: Decision No 2/91 applies in the Community, its text attached.
* Art. 2: entry into force on the day of publication; application from 1 January 1992.
* Decision, Art. 1(1) and (2): the EUR.1 retroactive endorsement phrases, nine languages,
  and the eight duplicate-certificate words, whose duplicate takes effect on the date
  of the original.
* Decision, new Art. 31: goods complying with Title I and, on the entry date of the
  Protocol, in transit, in the Community, in the Canary Islands, Ceuta and Melilla or in
  Israel in temporary storage, bonded warehouses or free zones, are admitted on a
  retrospective EUR.1 certificate submitted within SIX MONTHS of that date, with proof
  of direct transport.
* Decision, new Art. 33: the term `Community` does not cover the Canary Islands, Ceuta
  and Melilla.
* Decision, new Art. 34: the origin rules for those three territories and Israel, the
  three treated as a single territory, with the exception for products originating in
  the Community or Israel undergoing processing beyond the insufficient operations.
* Decision, new Art. 35: the Spanish customs authorities are responsible for the
  application in the Canary Islands, Ceuta and Melilla.
* Decision, Art. 2: the Decision enters into force on 1 January 1992.

Assumptions: none. Note that the phrase spellings here differ slightly from those of the
Cyprus Decision: the same lists are reproduced with different typos in the two texts, each
modelled from its own text. Not modelled: the Annexes.
-/

namespace EuLaw.Trade.IsraelSpainOriginRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The language lists (Decision, Art. 1) -/

/-- The nine retroactive endorsement phrases, as reproduced in this Decision. -/
def retroactivePhrases : List String :=
  ["expedido a posteriori", "udstedt efterfoelgende", "nachtraeglich ausgestellt",
   "ekdothef ek ton ysteron", "issued retrospectively", "delivré a posteriori",
   "rilasciato a posteriori", "afgegeven a posteriori", "emitido a posterior"]

/-- Nine phrases. -/
theorem phrase_count : retroactivePhrases.length = 9 := rfl

/-- The phrases are distinct. -/
theorem phrases_distinct : retroactivePhrases.eraseDups.length = 9 := by decide

/-- The eight duplicate words. -/
def duplicateWords : List String :=
  ["duplicado", "duplikat", "antigrafo", "duplicate", "duplicata", "duplicato",
   "duplicaat", "segunda via"]

/-- Eight words. -/
theorem duplicate_count : duplicateWords.length = 8 := rfl

/-- The English phrase, present. -/
theorem english_phrase : retroactivePhrases.contains "issued retrospectively" = true := by
  decide

/-! ## The transitional six months (Decision, new Art. 31) -/

/-- The entry date of the Protocol after the accession. -/
def protocolEntry : Date := ⟨1992, 1, 1⟩

/-- The six-month deadline for the retrospective EUR.1. -/
def transitionalDeadline : Date := protocolEntry.addMonths 6

/-- The deadline is 1 July 1992. -/
theorem deadline_eq : transitionalDeadline = ⟨1992, 7, 1⟩ := by decide

/-- Whether a certificate was submitted in time. -/
def submittedInTime (d : Date) : Bool := decide (d.toDays ≤ transitionalDeadline.toDays)

/-- Just in time on the deadline. -/
theorem in_time : submittedInTime ⟨1992, 7, 1⟩ = true := by decide

/-- One day late. -/
theorem late : submittedInTime ⟨1992, 7, 2⟩ = false := by decide

/-! ## The Canary Islands, Ceuta and Melilla (Decision, Arts. 33 to 35) -/

/-- The three territories, treated as one. -/
def territories : List String := ["Canary Islands", "Ceuta", "Melilla"]

/-- Three territories. -/
theorem territory_count : territories.length = 3 := rfl

/-- Treated as a single territory for the origin rules. -/
def territoryUnits : Nat := 1

/-- Three places, one unit. -/
theorem one_unit : territoryUnits = 1 := rfl

/-- Art. 33: the term `Community` does not cover them. -/
def communityCovers (isOverseasTerritory : Bool) : Bool := !isOverseasTerritory

/-- Art. 33: not covered. -/
theorem overseas_not_covered : communityCovers true = false := rfl

/-- Art. 33: the mainland is covered. -/
theorem mainland_covered : communityCovers false = true := rfl

/-- Art. 34(2)(a)(ii): a product is originating if sufficiently worked, or if it originates in the partner and undergoes more than the insufficient operations. -/
def canaryOriginating (sufficient partnerOrigin exceedsInsufficient : Bool) : Bool :=
  sufficient || (partnerOrigin && exceedsInsufficient)

/-- The sufficient working alone gives origin. -/
theorem sufficient_origin : canaryOriginating true false false = true := rfl

/-- A partner product with more than insufficient operations also does. -/
theorem partner_origin : canaryOriginating false true true = true := rfl

/-- A partner product with only insufficient operations does not. -/
theorem partner_insufficient : canaryOriginating false true false = false := rfl

/-- Art. 34(4): the boxes to fill for an Israeli origin, EUR.1 box 2 and EUR.2 box 1. -/
def israelBoxes : List String := ["EUR.1 box 2", "EUR.2 box 1"]

/-- Art. 34(4): for a Canary Islands origin, two more boxes. -/
def canaryBoxes : List String := ["EUR.1 box 4", "EUR.2 box 8"]

/-- Art. 34(4): four boxes in all for the Canary Islands origin. -/
theorem all_boxes : (israelBoxes ++ canaryBoxes).length = 4 := rfl

/-- Art. 35: the responsible authority. -/
def responsibleAuthority : String := "Spanish customs authorities"

/-! ## Dates (Regulation, Art. 2) -/

/-- Publication in the Official Journal on 31 July 1991. -/
def published : Date := ⟨1991, 7, 31⟩

/-- Entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce published (some .dayOfPublication)

/-- The entry date is the publication date. -/
theorem entry_eq : entryDate = ⟨1991, 7, 31⟩ := by decide

/-- Application from 1 January 1992, 154 days later. -/
def appliesFrom : Date := ⟨1992, 1, 1⟩

/-- The 154-day gap, computed. -/
theorem delayed : appliesFrom.toDays = entryDate.toDays + 154 := by decide

end EuLaw.Trade.IsraelSpainOriginRules
