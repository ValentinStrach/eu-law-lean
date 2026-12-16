import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Technical specifications of the beneficial ownership registers interconnection:
Commission Implementing Regulation (EU) 2021/369

Source: Commission Implementing Regulation (EU) 2021/369 of 1 March 2021 establishing
the technical specifications and procedures required for the system of interconnection of
central registers referred to in Directive (EU) 2015/849 (beneficial ownership),
OJ L 71, 2.3.2021, p. 11, ELI <http://data.europa.eu/eli/reg_impl/2021/369/oj>, original
text (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the technical specifications and procedures for the interconnection of
  registers referred to in Arts. 30 and 31 of Directive 2015/849 are set out in the
  Annex: the Beneficial Ownership Registers Interconnection System (BORIS), a
  decentralised system through the European Central Platform and the e-Justice Portal.
* Art. 2: entry into force on the twentieth day following publication (OJ of
  2 March 2021, so 22 March 2021).
* Annex: fourteen top-level sections: (1) subject matter, (2) definitions, (3) the
  relationship of the national registration number with the EUID and the company
  registration number, (4) methods of communication, (5) communication protocols,
  (6) security standards, (7) data exchanged, (8) structure of the standard message
  format, (9) data for the platform, (10) methods of operation and IT services,
  (11) search criteria, (12) payment modalities and online registration,
  (13) availability of services, (14) transcription and transliteration rules.
* Annex, Section 2: five defined terms: register, qualified user, minimum mandatory
  information, additional information, national registration number.
* Annex, Section 2(c) and (d): the minimum mandatory information is shared by all
  registers, the additional information only as the Member State decides.

Assumptions: none. Not modelled: the detailed message formats and data elements of the
Annex.
-/

namespace EuLaw.Tax.BorisSystem

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Legal basis (Art. 1) -/

/-- Art. 1: the two articles of Directive 2015/849 on the central registers. -/
def legalBasisArticles : List String := ["30", "31"]

/-- Art. 1: two articles. -/
theorem basis_count : legalBasisArticles.length = 2 := rfl

/-! ## The Annex sections as data -/

/-- Annex: the fourteen top-level sections, in order. -/
def annexSections : List String :=
  ["subject matter", "definitions",
   "relationship of national registration number with EUID and company registration number",
   "methods of communication", "communication protocols", "security standards",
   "data exchanged", "structure of the standard message format", "data for the platform",
   "methods of operation and IT services", "search criteria",
   "payment modalities and online registration", "availability of services",
   "transcription and transliteration rules"]

/-- Annex: fourteen sections. -/
theorem section_count : annexSections.length = 14 := rfl

/-- Annex, Section 1: the system's name. -/
def systemName : String := "Beneficial Ownership Registers Interconnection System (BORIS)"

/-- Annex: the system's sections start with the subject matter and end with transcription rules. -/
theorem sections_bounds :
    annexSections.head? = some "subject matter" ∧
    annexSections.getLast? = some "transcription and transliteration rules" := by
  decide

/-- Annex, Section 2: the five defined terms. -/
def definedTerms : List String :=
  ["register", "qualified user", "minimum mandatory information", "additional information",
   "national registration number"]

/-- Annex, Section 2: five terms. -/
theorem term_count : definedTerms.length = 5 := rfl

/-! ## Information shared (Annex Sections 2 and 7) -/

/-- Annex, Section 2(c) and (d): the information kinds shared through BORIS: always the
    minimum mandatory information, the additional one only when the Member State decides
    to share it. -/
def sharedKinds (additionalChosen : Bool) : List String :=
  ["minimum mandatory"] ++ (if additionalChosen then ["additional"] else [])

/-- Annex: with the additional information chosen, two kinds are shared. -/
theorem shares_additional : (sharedKinds true).length = 2 := by decide

/-- Annex: without it, only the minimum mandatory one. -/
theorem shares_minimum_only : sharedKinds false = ["minimum mandatory"] := by decide

/-- Annex, Section 2(b): the qualified users of Art. 30(5)(a) and (b) and Art. 31(4)(a)
    and (b) of the Directive may use the system. -/
def maySearch (qualifiedUser : Bool) : Bool := qualifiedUser

/-- Annex: the qualified users may search. -/
theorem qualified_searches : maySearch true = true := rfl

/-- Annex: the others may not. -/
theorem others_not_searching : maySearch false = false := rfl

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: publication in the Official Journal on 2 March 2021. -/
def published : Date := ⟨2021, 3, 2⟩

/-- Art. 2: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 2: entry into force is twenty days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 2: the Regulation entered into force on 22 March 2021. -/
theorem entry_eq : entryDate = ⟨2021, 3, 22⟩ := by decide

end EuLaw.Tax.BorisSystem
