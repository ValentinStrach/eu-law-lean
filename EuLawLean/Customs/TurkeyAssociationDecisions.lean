import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Application of the EEC-Turkey Association Council Decisions:
Regulation (EEC) No 428/73

Source: Regulation (EEC) No 428/73 of the Council of 5 February 1973 on the application of
Decisions Nos 5/72 and 4/72 of the Association Council provided for by the Agreement
establishing the Association between the European Economic Community and Turkey,
OJ L 59, 5.3.1973, p. 73, ELI <http://data.europa.eu/eli/reg/1973/428/oj>, original text
(never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Decisions 5/72 and 4/72 of the Association Council of 29 December 1972 (annexed
  to the Regulation) apply from the entry into force of the Additional Protocol, for the
  administrative cooperation of Arts. 2 and 3 of that Protocol and for the definition of
  originating products of Chapter I of Annex No 6.
* Art. 1: the application is within the Community as originally constituted.
* Art. 2: entry into force on the third day following publication: published on
  5 March 1973, in force on 8 March 1973.

Assumptions: none. Not modelled: the annexed Decisions themselves.
-/

namespace EuLaw.Customs.TurkeyAssociationDecisions

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The two Decisions (Art. 1) -/

/-- The two Association Council Decisions applied. -/
def decisions : List String := ["5/72", "4/72"]

/-- Two Decisions. -/
theorem decisions_count : decisions.length = 2 := rfl

/-- They are distinct. -/
theorem decisions_distinct : decisions.eraseDups.length = 2 := by decide

/-- The date of the Decisions, 29 December 1972. -/
def decidedOn : Date := ⟨1972, 12, 29⟩

/-- The Regulation was published on 5 March 1973. -/
def publishedOn : Date := ⟨1973, 3, 5⟩

/-- The Decisions precede the Regulation that applies them. -/
theorem decided_before_publication : decidedOn.toDays < publishedOn.toDays := by decide

/-! ## Application from the Additional Protocol -/

/-- The Decisions apply from the entry into force of the Additional Protocol (Art. 1). -/
def appliesFrom (protocolInForce : Date) : Date :=
  protocolInForce

/-- The application date is the Protocol's entry into force. -/
theorem appliesFrom_eq (d : Date) : appliesFrom d = d := rfl

/-- The administrative cooperation concerns Arts. 2 and 3 of the Additional Protocol. -/
def protocolArticles : List Nat := [2, 3]

/-- Two articles. -/
theorem protocolArticles_count : protocolArticles.length = 2 := rfl

/-- The origin rules are those of Chapter I of Annex No 6. -/
def originChapter : String := "Chapter I of Annex No 6"

/-- As stated. -/
theorem origin_eq : originChapter = "Chapter I of Annex No 6" := rfl

/-! ## Territorial scope (Art. 1) -/

/-- The Regulation applies within the Community as originally constituted, so not to a
    newly acceded State. -/
def appliesTerritorially (accessionState : Bool) : Bool :=
  !accessionState

/-- It applies in an original Member State. -/
theorem original_applies : appliesTerritorially false = true := rfl

/-- Not in an acceding one. -/
theorem accession_not : appliesTerritorially true = false := rfl

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry on the third day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 3))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 8 March 1973. -/
theorem inForceOn_eq : inForceOn = ⟨1973, 3, 8⟩ := by decide

/-- After publication. -/
theorem entry_after_publication : publishedOn.toDays < inForceOn.toDays := by decide

end EuLaw.Customs.TurkeyAssociationDecisions
