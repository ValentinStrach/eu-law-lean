import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Catch documentation scheme for Dissostichus spp: Council Regulation (EC)
No 1035/2001

Source: Council Regulation (EC) No 1035/2001 of 22 May 2001 establishing a catch
documentation scheme for Dissostichus spp, OJ L 145, 31.5.2001, p. 1, ELI
<http://data.europa.eu/eli/reg/2001/1035/oj>, consolidated version
02001R1035-20061006 (Regulations 669/2003 and 1368/2006), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the scheme follows the CCAMLR catch documentation scheme for Dissostichus.
* Art. 2(1): it applies to five TARIC codes: 0302698800, 0303798810, 0303798890,
  0304208810 and 0304208800.
* Art. 2: the definitions of landing, transhipment, export, import and Port State.
* Art. 10: the catch document is validated by the Flag Member State.
* Art. 11: the validation checks against the vessel's VMS data: where the catch data
  are inconsistent with the VMS data, the catch document is void ab initio and the
  importation and exportation are prohibited.
* Art. 17: importation and exportation are prohibited if the batch is not accompanied
  by a catch document.
* Annex I: the Dissostichus catch document and the Dissostichus re-export document.
* Art. 26: entry into force on the twentieth day following publication (OJ of
  31 May 2001, so 20 June 2001).

Partly covered, described from the text but not formalised: Art. 3 the definitions,
Art. 5 the transhipment checks, Art. 6 the catch document forms of the flag vessels,
Art. 7 the issued forms, Art. 14 the landing checks, Art. 16 the shipment checks,
Art. 21 the notification through the Commission to the CCAMLR Secretariat, Art. 22 the
reports due on 15 March, 15 June, 15 September and 15 December, Art. 22a the seized or
confiscated products, Art. 23 the amendment of Annexes I, II and III.

Assumptions: none. Not modelled: the field-by-field content of the catch document of
Annex I, and the other 11 articles.
-/

namespace EuLaw.Fisheries.ToothfishCds

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope (Art. 2) -/

/-- Art. 2(1): the five TARIC codes covered. -/
def taricCodes : List String :=
  ["0302698800", "0303798810", "0303798890", "0304208810", "0304208800"]

/-- Art. 2(1): five codes. -/
theorem code_count : taricCodes.length = 5 := rfl

/-- Art. 2(1): the codes are distinct. -/
theorem codes_distinct : taricCodes.eraseDups.length = 5 := by decide

/-- Art. 2(1): whether a code is covered. -/
def covered (code : String) : Bool := taricCodes.contains code

/-- Art. 2(1): a fresh fillet code is covered. -/
theorem covered_fresh : covered "0304208810" = true := by decide

/-- Art. 2(1): an unrelated code is not. -/
theorem not_covered : covered "0301110000" = false := by decide

/-! ## Documents and prohibitions (Arts. 10, 11 and 17) -/

/-- Annex I: the two documents of the scheme. -/
def documentTypes : List String := ["catch document", "re-export document"]

/-- Annex I: two documents. -/
theorem document_type_count : documentTypes.length = 2 := rfl

/-- Art. 17: importation or exportation requires the catch document. -/
def movementAllowed (catchDocument : Bool) : Bool := catchDocument

/-- Art. 17: without the document, prohibited. -/
theorem prohibited_without_document : movementAllowed false = false := rfl

/-- Art. 17: with the document, permitted. -/
theorem allowed_with_document : movementAllowed true = true := rfl

/-- Art. 10: the catch document is validated by the Flag Member State. -/
def validated (validatedByFlagState : Bool) : Bool := validatedByFlagState

/-- Art. 10: a document not validated by the flag State is not valid. -/
theorem invalid_unvalidated : validated false = false := rfl

/-- Art. 11: a document inconsistent with the VMS data is void ab initio, so the
    movement is prohibited even if the document is physically present. -/
def movementAllowedChecked (catchDocument vmsConsistent : Bool) : Bool :=
  catchDocument && vmsConsistent

/-- Art. 11: inconsistent with the VMS data, prohibited. -/
theorem prohibited_inconsistent : movementAllowedChecked true false = false := rfl

/-- Arts. 11 and 17: present and consistent, permitted. -/
theorem allowed_consistent : movementAllowedChecked true true = true := rfl

/-- Art. 11: the inconsistency is notified to the Commission and the Member States. -/
def notifiedOnInconsistency : List String := ["Commission", "other Member States"]

/-- Art. 11: two addressees. -/
theorem notification_count : notifiedOnInconsistency.length = 2 := rfl

/-! ## Entry into force (Art. 26) -/

/-- Art. 26: publication in the Official Journal on 31 May 2001. -/
def published : Date := ⟨2001, 5, 31⟩

/-- Art. 26: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 26: the Regulation entered into force on 20 June 2001. -/
theorem entry_eq : entryDate = ⟨2001, 6, 20⟩ := by decide

end EuLaw.Fisheries.ToothfishCds
