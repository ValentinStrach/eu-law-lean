import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EEC) No 1059/88: arrangements for Greece's trade with Turkey

Source: Council Regulation (EEC) No 1059/88 of 28 March 1988 laying down the arrangements
applicable to Greece's trade with Turkey, OJ L 104, 23.4.1988, p. 4,
<https://eur-lex.europa.eu/eli/reg/1988/1059/oj>, text of CELEX 31988R1059 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31988R1059>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: pending the entry into force of the Protocol to the EEC-Turkey Agreement (designed to
  take account of Greece's accession, signed on 20 April 1988), Greece applies to trade with
  Turkey all the provisions resulting from the Agreement.
* Art. 2: Regulation (EEC) No 3555/80, which laid down the import arrangements from 1 January
  1981, is repealed.
* Art. 3: entry into force on 1 January 1989, and expiry on the date of entry into force of the
  Protocol.

Assumptions and readings:
* The two parties are modelled as a list.
* The expiry is open-ended, tied to the Protocol.
-/

namespace EuLaw.ExternalRelations.GreeceTurkeyTrade1988

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the parties -/

/-- Art. 1: the two countries concerned.
-/
def parties : List String := ["Greece", "Turkey"]

theorem parties_count : parties.length = 2 := rfl

theorem parties_distinct : parties.eraseDups.length = 2 := by decide

/-! ## Art. 2: the repeal -/

/-- Art. 2: the repealed Regulation.
-/
def repealedRegulation : String := "3555/80"

/-! ## Art. 3: entry into force and expiry -/

/-- The signing date of the Protocol, from the recital ("20 April 1988").
-/
def protocolSigned : Date := ⟨1988, 4, 20⟩

/-- Publication date, from the OJ header ("23.4.1988").
-/
def publicationDate : Date := ⟨1988, 4, 23⟩

/-- Art. 3: entry into force, 1 January 1989.
-/
def entryDate : Date := ⟨1989, 1, 1⟩

/-- The start of the earlier import arrangements repealed by Art. 2.
-/
def earlierArrangementStart : Date := ⟨1981, 1, 1⟩

/-- The Protocol was signed before its publication.
-/
theorem signed_before_publication : protocolSigned.toDays < publicationDate.toDays := by
  decide

/-- Art. 3: publication precedes entry into force by more than a year end.
-/
theorem publication_before_entry : publicationDate.toDays < entryDate.toDays := by
  decide

/-- Art. 2 and Art. 3: the repealed arrangements started before the new entry into force.
-/
theorem earlier_regime_older : earlierArrangementStart.toDays < entryDate.toDays := by
  decide

/-- Art. 3: the Regulation expires with the Protocol's entry into force.
-/
def expiresWithProtocol (protocolInForce : Bool) : Bool :=
  protocolInForce

theorem still_in_force_without_protocol : expiresWithProtocol false = false := rfl

theorem expires_with_protocol : expiresWithProtocol true = true := rfl

end EuLaw.ExternalRelations.GreeceTurkeyTrade1988
