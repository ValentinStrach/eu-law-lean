import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Technical specifications of the company registers interconnection:
Commission Implementing Regulation (EU) 2021/1042

Source: Commission Implementing Regulation (EU) 2021/1042 of 18 June 2021 laying down
rules for the application of Directive (EU) 2017/1132 as regards the interoperability of
the registers, OJ L 225, 25.6.2021, p. 7, ELI <http://data.europa.eu/eli/reg_impl/2021/1042/oj>,
original text (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the technical specifications and procedures for the system of interconnection
  of registers, referred to in Art. 22(2) of Directive 2017/1132, are set out in the
  Annex: the Business Registers Interconnection System (BRIS).
* Art. 2: Implementing Regulation (EU) 2020/2244 is repealed, and the references to
  Implementing Regulations 2015/884 and 2020/2244 are construed as references to this
  Regulation.
* Art. 3: entry into force on the twentieth day following publication (OJ of
  25 June 2021, so 15 July 2021).
* Annex, Section 1: the communication methods (service-based electronic communication,
  one-to-one between the portal and the platform and between a register and the platform,
  one-to-one or one-to-many from the platform to the registers).
* Annex, Section 2: the communication protocols (secure internet protocols such as
  HTTPS, standard protocols such as SOAP for structured data).
* Annex, Section 3: the security standards, five measures: (a) confidentiality,
  (b) integrity, (c) non-repudiation of origin and receipt, (d) logging of security
  events, (e) authentication and authorisation of users and systems.
* Annex, Section 4: the exchange methods between the register of the company and the
  register of the branch, starting with the branch disclosure notification under
  Arts. 20 and 34 of Directive 2017/1132.

Assumptions: none. Not modelled: the rest of the Annex (message formats, data structures),
which is technical data.
-/

namespace EuLaw.Company.BrisSpecs

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Articles (Arts. 1 to 3) -/

/-- Art. 1: the legal basis article of Directive 2017/1132. -/
def legalBasisArticle : String := "22(2)"

/-- Art. 2: the two repealed Regulations whose references are redirected here. -/
def supersededRegulations : List String := ["2015/884", "2020/2244"]

/-- Art. 2: two Regulations. -/
theorem superseded_count : supersededRegulations.length = 2 := rfl

/-- Art. 2: the Regulation itself is not among the superseded ones. -/
theorem not_self : "2021/1042" ∉ supersededRegulations := by decide

/-- Art. 2: the repealed one, the later, replaces the earlier in the list. -/
theorem repealed_last : supersededRegulations[1]? = some "2020/2244" := rfl

/-! ## The Annex as data -/

/-- Annex: the name of the system. -/
def systemName : String := "Business Registers Interconnection System (BRIS)"

/-- Annex, Section 1: the communication directions. -/
inductive Direction where
  /-- One-to-one between the portal and the platform, and between a register and the
      platform. -/
  | oneToOne
  /-- One-to-many from the platform to the registers. -/
  | oneToMany
  deriving DecidableEq, Repr

/-- Annex, Section 1: the directions in use. -/
def directions : List Direction := [.oneToOne, .oneToMany]

/-- Annex, Section 1: two directions. -/
theorem direction_count : directions.length = 2 := rfl

/-- Annex, Section 3: the five security measures. -/
def securityMeasures : List String :=
  ["confidentiality", "integrity", "non-repudiation", "logging", "authentication"]

/-- Annex, Section 3: five measures. -/
theorem security_count : securityMeasures.length = 5 := rfl

/-- Annex, Section 3: all five are required, none optional. -/
def allMeasuresMet (met : List Bool) : Bool := met.length == securityMeasures.length && met.all id

/-- Annex, Section 3: all met. -/
theorem all_met : allMeasuresMet [true, true, true, true, true] = true := by decide

/-- Annex, Section 3: one missing and the standard is not met. -/
theorem one_missing : allMeasuresMet [true, true, false, true, true] = false := by decide

/-- Annex: the four modelled top-level sections in order. -/
def modelledSections : List String :=
  ["methods of communication", "communication protocols", "security standards",
   "exchange methods"]

/-- Annex: four sections modelled. -/
theorem section_count : modelledSections.length = 4 := rfl

/-! ## Entry into force (Art. 3) -/

/-- Art. 3: publication in the Official Journal on 25 June 2021. -/
def published : Date := ⟨2021, 6, 25⟩

/-- Art. 3: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 3: entry into force is twenty days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 3: the Regulation entered into force on 15 July 2021. -/
theorem entry_eq : entryDate = ⟨2021, 7, 15⟩ := by decide

end EuLaw.Company.BrisSpecs
