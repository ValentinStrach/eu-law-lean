import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Application of the EEC-EFTA common transit Decision:
Council Regulation (EEC) No 1811/88

Source: Council Regulation (EEC) No 1811/88 of 23 June 1988 concerning the application of
Decision 1/88 of the EEC-EFTA Joint Committee "Common transit" amending Appendices I, II
and III to the Convention of 20 May 1987 on a common transit procedure, OJ L 162,
29.6.1988, p. 4, ELI <http://data.europa.eu/eli/reg/1988/1811/oj>, original text (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Decision 1/88 of the EEC-EFTA Joint Committee amending Appendices I, II and III to
  the Convention on a common transit procedure applies in the Community, with the text
  attached.
* Art. 2: entry into force on the day of publication, 29 June 1988.
* The Convention of 20 May 1987 was concluded between the European Community and six
  States (Austria, Finland, Iceland, Norway, Sweden and Switzerland).

Assumptions: none. Not modelled: the attached Decision and the content of the Appendices.
-/

namespace EuLaw.Customs.CommonTransit1988

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The Convention parties (recital) -/

/-- The parties named in the recital: the Community and six States. -/
def conventionParties : List String :=
  ["European Community", "Austria", "Finland", "Iceland", "Norway", "Sweden",
   "Switzerland"]

/-- Seven parties. -/
theorem parties_count : conventionParties.length = 7 := rfl

/-- They are distinct. -/
theorem parties_distinct : conventionParties.eraseDups.length = 7 := by decide

/-- The date of the Convention, 20 May 1987. -/
def conventionDate : Date := ⟨1987, 5, 20⟩

/-- The Regulation was adopted on 23 June 1988. -/
def adoptedOn : Date := ⟨1988, 6, 23⟩

/-- The Regulation comes after the Convention. -/
theorem adopted_after_convention : conventionDate.toDays < adoptedOn.toDays := by decide

/-! ## The appended Decision (Art. 1) -/

/-- The three Appendices amended. -/
def amendedAppendices : List String := ["I", "II", "III"]

/-- Three of them. -/
theorem appendices_count : amendedAppendices.length = 3 := rfl

/-- They are distinct. -/
theorem appendices_distinct : amendedAppendices.eraseDups.length = 3 := by decide

/-- The Decision applies in the Community when it has been decided by the Joint Committee. -/
def appliesInCommunity (jointCommitteeDecided : Bool) : Bool :=
  jointCommitteeDecided

/-- It applies once decided. -/
theorem applies_decided : appliesInCommunity true = true := rfl

/-- And not otherwise. -/
theorem not_applies_undecided : appliesInCommunity false = false := rfl

/-! ## Entry into force (Art. 2) -/

/-- Published on 29 June 1988 (OJ L 162). -/
def publishedOn : Date := ⟨1988, 6, 29⟩

/-- Art. 2: entry on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The entry is the publication day. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- Which is 29 June 1988. -/
theorem inForceOn_eq : inForceOn = ⟨1988, 6, 29⟩ := rfl

end EuLaw.Customs.CommonTransit1988
