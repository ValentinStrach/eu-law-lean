import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Programme contributions, publicity and data system: Implementing Regulation (EU) No 821/2014

Source: Commission Implementing Regulation (EU) No 821/2014 of 28 July 2014 laying down rules for
the application of Regulation (EU) No 1303/2013 as regards the transfer and management of
programme contributions, the reporting on financial instruments and the technical
characteristics of information and communication measures for operations, OJ L 223, 29.7.2014,
p. 1, ELI <http://data.europa.eu/eli/reg_impl/2014/821/oj>, original text 32014R0821 (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: where several programmes contribute to one financial instrument, a separate account
  or accounting code is kept for each contribution.
* Art. 2: the model for reporting on financial instruments is Annex I.
* Art. 3: instructions for the Union emblem and the standard colours (Annex II).
* Art. 4: the emblem is displayed in colour on websites, monochrome only in justified cases.
* Art. 5: the elements of a billboard take up at least 25 % of it.
* Art. 6: the system to record and store data complies with Arts. 7 to 11.
* Art. 7: predefined access rights, suppressed when not needed, logs of recording, modification
  and deletion, and no modification of documents bearing an electronic signature.
* Art. 8: interoperability with the systems for electronic data exchange with beneficiaries
  and with other systems.
* Art. 9: search tools, a reporting function and the possibility of saving, exporting or
  printing reports.
* Art. 10: functional and technical documentation accessible to the managing authority, the
  Commission and the Court of Auditors.
* Art. 11: security measures on document classification, information systems and personal data.
* Art. 12: entry into force on the twentieth day following publication.

Assumptions: the data stored is described, not enumerated; the annexes are data.
-/

namespace EuLaw.Regional.ProgrammeDataSystem

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Contributions (Art. 1) -/

/-- Art. 1: a contribution of a programme to a financial instrument. -/
structure Contribution where
  /-- The programme. -/
  programme : String
  /-- The amount, as data. -/
  amount : Nat
  deriving DecidableEq, Repr

/-- Art. 1: contributions are accounted separately when their programmes are distinct. -/
def separately (programmes : List String) : Bool :=
  programmes.Nodup

/-- Art. 1: two contributions from the same programme in the same account are not separate. -/
theorem same_programme_not_separate : separately ["P1", "P1"] = false := by decide

/-- Art. 1: two contributions from different programmes are. -/
theorem different_programmes_separate : separately ["P1", "P2"] = true := by decide

/-! ## Publicity (Arts. 3 to 5) -/

/-- Art. 4: the emblem is in colour on websites. -/
def monochromeAllowed (medium : String) : Bool := medium != "website"

/-- Art. 4: monochrome is not allowed on a website. -/
theorem no_monochrome_website : monochromeAllowed "website" = false := rfl

/-- Art. 4: it may be used on another medium in justified cases. -/
theorem monochrome_other : monochromeAllowed "print" = true := rfl

/-- Art. 5: the billboard elements take at least 25 % of it, in basis points. -/
def adequateSurface (shareBp : Nat) : Bool := decide (2500 ≤ shareBp)

/-- Art. 5: 25 % is enough. -/
theorem surface_25 : adequateSurface 2500 = true := by decide

/-- Art. 5: 24.99 % is not. -/
theorem surface_2499 : adequateSurface 2499 = false := by decide

/-! ## The data system (Arts. 6 to 11) -/

/-- Art. 7: access rights are suppressed when no longer needed. -/
def accessAllowed (needed : Bool) : Bool := needed

/-- Art. 7: without need no access. -/
theorem no_access_without_need : accessAllowed false = false := rfl

/-- Art. 7: the logged operations. -/
def loggedOperations : List String := ["recording", "modification", "deletion"]

/-- Art. 7: three operations are logged. -/
theorem logged_count : loggedOperations.length = 3 := rfl

/-- Art. 7: a document bearing an electronic signature cannot be modified. -/
def mayModify (signed : Bool) : Bool := !signed

/-- Art. 7: a signed document is not modifiable. -/
theorem signed_not_modifiable : mayModify true = false := rfl

/-- Art. 7: an unsigned one is. -/
theorem unsigned_modifiable : mayModify false = true := rfl

/-- Art. 8: interoperability holds with the beneficiary exchange systems. -/
def interoperable (_system : String) : Bool := true

/-- Art. 9: the functions of the system. -/
def systemFunctions : List String := ["search", "reporting", "export"]

/-- Art. 9: three functions are provided. -/
theorem function_count : systemFunctions.length = 3 := rfl

/-- Art. 10: the entities to which the documentation is accessible. -/
def documentationEntities : List String :=
  ["managing authority", "Commission", "Court of Auditors"]

/-- Art. 10: three entities are listed. -/
theorem documentation_count : documentationEntities.length = 3 := rfl

/-- Art. 11: the security measures concern document classification, information systems and
    personal data. -/
def securityAspects : List String := ["classification", "information systems", "personal data"]

/-- Art. 11: three aspects are protected. -/
theorem security_count : securityAspects.length = 3 := rfl

/-- Art. 11: security is required on all three aspects. -/
def secured (classification systems data : Bool) : Bool :=
  classification && systems && data

/-- Art. 11: a missing protection breaks the security. -/
theorem unsecured (a b : Bool) : secured a b false = false := by
  cases a <;> cases b <;> rfl

/-! ## Entry into force (Art. 12) -/

/-- Art. 12: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 12: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Regional.ProgrammeDataSystem
