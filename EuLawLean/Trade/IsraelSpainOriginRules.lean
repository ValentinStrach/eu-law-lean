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
modelled from its own text. The last part of the module
states the origin rules in full (new Arts. 32 to 35 of the Protocol, with its Art. 3(1) and (3)).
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

/-! ## Origin rules in full (Protocol, new Arts. 32 to 35) -/

/-- Art. 32: the Protocol applies mutatis mutandis to products of the Canary Islands, Ceuta and
    Melilla, subject to the particular conditions of Arts. 34, 35 and 36. -/
def specialConditionArticles : List Nat := [34, 35, 36]

/-- Art. 34(2): where a product is obtained. -/
inductive Territory where
  | canaryCeutaMelilla
  | israel
  | community
  deriving DecidableEq, Repr

/-- Art. 34(2): how a product was made. -/
structure Making where
  whollyObtained : Bool := false
  /-- Sufficient working or processing, Art. 3(1) of the Protocol. -/
  sufficientWorking : Bool := false
  /-- The other products used originate in one of the other territories. -/
  inputsOriginateElsewhere : Option Territory := none
  /-- The working exceeds the insufficient operations of Art. 3(3). -/
  exceedsInsufficient : Bool := false
  /-- Transported in conformity with Art. 5 of the Protocol. -/
  transportOk : Bool := true
  deriving DecidableEq, Repr

/-- Art. 34(2)(a) and (b): the product originates in the Canary Islands group or in Israel. The
    condition of Art. 3(1) of the Protocol is waived for products originating in another of the
    three territories, provided the working exceeds that of Art. 3(3). -/
def originatesIn (place : Territory) (m : Making) : Bool :=
  place != .community && m.transportOk &&
    (m.whollyObtained || m.sufficientWorking ||
      (match m.inputsOriginateElsewhere with
        | some t => t != place && m.exceedsInsufficient
        | none => false))

/-- Art. 34(2): the transport condition comes before every route to origin. -/
theorem transport_needed (p : Territory) (m : Making) (h : m.transportOk = false) :
    originatesIn p m = false := by
  simp [originatesIn, h]

/-- Art. 34(2)(b)(ii): Community products worked in Israel beyond the insufficient operations
    become Israeli without the sufficient working of Art. 3(1). -/
theorem community_inputs_in_israel :
    originatesIn .israel
        { inputsOriginateElsewhere := some .community, exceedsInsufficient := true } = true ∧
      originatesIn .israel { inputsOriginateElsewhere := some .community } = false := by decide

/-- The earlier Boolean rule is the general rule for transported products of the Canary Islands
    group made from Israeli products (Art. 34(2)(a)(ii)). -/
theorem agrees_with_canaryOriginating (s e : Bool) :
    originatesIn .canaryCeutaMelilla
        { sufficientWorking := s, inputsOriginateElsewhere := some .israel,
          exceedsInsufficient := e } = canaryOriginating s true e := by
  cases s <;> cases e <;> rfl

/-- Art. 34(5): the products of List C are temporarily outside the Protocol, except for
    administrative cooperation. -/
def protocolApplies (listC cooperationProvision : Bool) : Bool := !listC || cooperationProvision

/-- Art. 34(5): origin rules do not reach List C products, cooperation does. -/
theorem listC_products :
    protocolApplies true false = false ∧ protocolApplies true true = true := by decide

end EuLaw.Trade.IsraelSpainOriginRules
