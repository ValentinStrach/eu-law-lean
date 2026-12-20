import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Register of European political parties and foundations:
Commission Delegated Regulation (EU, Euratom) 2015/2401

Source: Commission Delegated Regulation (EU, Euratom) 2015/2401 of 2 October 2015 on the
content and functioning of the Register of European political parties and foundations,
OJ L 333, 9.12.2015, p. 50, ELI <http://data.europa.eu/eli/reg_del/2015/2401/oj>, original
text (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the five document categories common to parties and foundations.
* Art. 1(2): the five additional documents of a party, among them the signed statement of
  at least seven persons from different Member States holding elected mandates, for a
  party formed by natural persons.
* Art. 1(3): the three additional documents of a foundation.
* Art. 1(4): the thirteen items of information kept up to date.
* Art. 1(5): the documents are stored without time limit.
* Art. 2: the applicants provide the documents, and the Authority may require the
  rectification of incomplete or outdated ones.
* Art. 3(1): the standard extract is provided to any person within 10 working days of the
  request; the certification of Art. 3(2) states whether the Authority has competence under
  Regulation 1141/2014.
* Art. 4: entry into force on the twentieth day following publication: published on
  9 December 2015, in force on 29 December 2015.

Assumptions: none. Not modelled: the registration number system of the implementing
Regulation and the detailed procedure for extracts and certification (Art. 3(4)).
-/

namespace EuLaw.Institutions.PoliticalPartiesRegister

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Content of the Register (Art. 1) -/

/-- Art. 1(1): the documents common to parties and foundations. -/
def commonDocuments : List String :=
  ["statutes", "standard declaration", "financial and governance description",
   "Member State statement", "Member State correspondence"]

/-- Five common categories. -/
theorem common_count : commonDocuments.length = 5 := rfl

/-- Art. 1(2): the additional party documents. -/
def partyDocuments : List String :=
  ["application letter", "election results", "seven-person statement",
   "intention to participate", "member parties list"]

/-- Five additional party documents. -/
theorem party_count : partyDocuments.length = 5 := rfl

/-- Art. 1(3): the additional foundation documents. -/
def foundationDocuments : List String :=
  ["application letter", "governing body members", "member organisations"]

/-- Three additional foundation documents. -/
theorem foundation_count : foundationDocuments.length = 3 := rfl

/-- Art. 1(4): the information kept up to date. -/
def registerInformation : List String :=
  ["type of entity", "registration number", "name, acronym and logo",
   "Member State of seat", "parallel registration authority", "address and website",
   "registration and de-registration dates", "converted entity", "statutes dates",
   "MEP members", "affiliated foundation", "affiliated party", "representatives identity"]

/-- Thirteen information items. -/
theorem information_count : registerInformation.length = 13 := rfl

/-- Art. 1(2)(c): a party formed by natural persons needs at least seven mandated persons
    from different Member States. -/
def sevenPersons (persons : Nat) : Bool :=
  persons ≥ 7

/-- Six are not enough. -/
theorem six_not_enough : sevenPersons 6 = false := by decide

/-- Seven are. -/
theorem seven_enough : sevenPersons 7 = true := by decide

/-- Art. 1(5): the documents are stored without time limit. -/
def storageLimited : Bool := false

/-- No time limit. -/
theorem no_time_limit : storageLimited = false := rfl

/-! ## Rectification (Art. 2) -/

/-- Art. 2: the Authority may require rectification of incomplete or outdated documents. -/
def mayRequireRectification (incomplete outdated : Bool) : Bool :=
  incomplete || outdated

/-- An incomplete document is rectified. -/
theorem incomplete_rectified : mayRequireRectification true false = true := rfl

/-- An outdated one too. -/
theorem outdated_rectified : mayRequireRectification false true = true := rfl

/-- A complete and current one is not. -/
theorem complete_not_rectified : mayRequireRectification false false = false := rfl

/-! ## Extracts and certification (Art. 3) -/

/-- Art. 3(1): the standard extract is provided within 10 working days. -/
def extractDeadline (hol : List Date) (start : Nat) : Nat :=
  addWorkingDays hol start 10

/-- Ten working days are at least ten calendar days. -/
theorem extract_at_least_ten (hol : List Date) (start : Nat) :
    start + 10 ≤ extractDeadline hol start :=
  le_addWorkingDays hol start 10

/-- Art. 3(2): the certification states whether the Authority has competence under
    Regulation 1141/2014. -/
def certification (hasCompetence : Bool) : Bool :=
  hasCompetence

/-- A certification with competence. -/
theorem certification_true : certification true = true := rfl

/-- One without. -/
theorem certification_false : certification false = false := rfl

/-! ## Entry into force (Art. 4) -/

/-- Published on 9 December 2015 (OJ L 333). -/
def publishedOn : Date := ⟨2015, 12, 9⟩

/-- Art. 4: the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d none

/-- Twenty days after the publication day. -/
theorem entry_offset (d : Date) : (entryOn d).toDays = d.toDays + 20 := twentieth_toDays d

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 29 December 2015. -/
theorem inForceOn_eq : inForceOn = ⟨2015, 12, 29⟩ := by decide

/-- After publication. -/
theorem published_before : publishedOn.toDays < inForceOn.toDays := by decide

end EuLaw.Institutions.PoliticalPartiesRegister
