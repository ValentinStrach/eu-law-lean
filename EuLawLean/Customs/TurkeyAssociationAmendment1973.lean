import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Amendment of the EEC-Turkey administrative cooperation rules:
Regulation (EEC) No 3573/73

Source: Regulation (EEC) No 3573/73 of the Council of 17 December 1973 on the application
of Decision No 2/73 of the EEC/Turkey Association Council amending Decision No 5/72 of
29 December 1972 on methods of administrative cooperation for implementation of Articles
2 and 3 of the Additional Protocol to the Ankara Agreement, OJ L 359, 28.12.1973, p. 1,
ELI <http://data.europa.eu/eli/reg/1973/3573/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Decision No 2/73 of the Association Council (annexed) applies from 1 January
  1974.
* Art. 2: the second subparagraph of Art. 1 of Regulation 428/73 is deleted, which removes
  the limitation of the origin and cooperation rules to the Community as originally
  constituted.
* Art. 3: entry into force on the third day following publication: published on
  28 December 1973, in force on 31 December 1973.

Assumptions: none. Not modelled: the annexed Decision 2/73 itself.
-/

namespace EuLaw.Customs.TurkeyAssociationAmendment1973

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The amended provision (Art. 2) -/

/-- Whether the second subparagraph of Art. 1 of Regulation 428/73 is in force. -/
def secondSubparagraphInForce (deleted : Bool) : Bool :=
  !deleted

/-- After this Regulation, it is deleted. -/
theorem deleted : secondSubparagraphInForce true = false := rfl

/-- Before, it was in force. -/
theorem before : secondSubparagraphInForce false = true := rfl

/-- The territorial limitation is thus removed: application no longer depends on a State
    being an original member. -/
def appliesTo (_accessionState : Bool) : Bool :=
  true

/-- An acceding State is covered after the deletion. -/
theorem accession_covered : appliesTo true = true := rfl

/-! ## Application from 1974 (Art. 1) -/

/-- Art. 1: Decision 2/73 applies from 1 January 1974. -/
def appliesFrom : Date := ⟨1974, 1, 1⟩

/-- Adopted on 17 December 1973. -/
def adoptedOn : Date := ⟨1973, 12, 17⟩

/-- Published on 28 December 1973 (OJ L 359). -/
def publishedOn : Date := ⟨1973, 12, 28⟩

/-- Entry on the third day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 3))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 31 December 1973. -/
theorem inForceOn_eq : inForceOn = ⟨1973, 12, 31⟩ := by decide

/-- The application starts after the entry into force, by one day. -/
theorem application_after_entry : inForceOn.toDays < appliesFrom.toDays := by decide

/-- Exactly one day. -/
theorem one_day : appliesFrom.toDays - inForceOn.toDays = 1 := by decide

/-- The publication follows the adoption. -/
theorem published_after_adoption : adoptedOn.toDays < publishedOn.toDays := by decide

/-- This Regulation is later than the 1973 Regulation 428/73 it amends. -/
theorem later_than_428 : (⟨1973, 2, 5⟩ : Date).toDays < adoptedOn.toDays := by decide

/-! ## The Decision amended -/

/-- Decision 5/72 was amended by Decision 2/73: the two Decision numbers. -/
def decisions : List String := ["5/72", "2/73"]

/-- They are distinct. -/
theorem decisions_distinct : decisions.eraseDups.length = 2 := by decide

end EuLaw.Customs.TurkeyAssociationAmendment1973
