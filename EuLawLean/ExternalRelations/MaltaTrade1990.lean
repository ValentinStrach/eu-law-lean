import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EEC) No 3704/90: extension of the Malta trade arrangements

Source: Council Regulation (EEC) No 3704/90 of 18 December 1990 extending the arrangements
applicable to trade with Malta beyond the expiry date of the first stage of the Association
Agreement, OJ L 358, 21.12.1990, p. 3,
<https://eur-lex.europa.eu/eli/reg/1990/3704/oj>, text of CELEX 31990R3704 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31990R3704>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: the trade arrangements of the Association Agreement with Malta, including the
  Additional Protocol and the Supplementary Protocol, continue to apply beyond 31 December
  1990.
* Art. 2: entry into force on the day following publication, application from 1 January 1991,
  and application until the entry into force of the Protocol extending the first stage.

Assumptions and readings:
* The four instruments whose arrangements are extended are the Agreement, the Protocol, the
  Additional Protocol and the Supplementary Protocol.
* The application is open-ended: it stops when the new Protocol enters into force.
-/

namespace EuLaw.ExternalRelations.MaltaTrade1990

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the extension -/

/-- Art. 1: the instruments whose arrangements are extended.
-/
inductive ExtendedInstrument where
  | associationAgreement
  | protocol
  | additionalProtocol
  | supplementaryProtocol
  deriving DecidableEq, Repr

/-- Art. 1: the four instruments named in the recitals and the Article.
-/
def extendedInstruments : List ExtendedInstrument :=
  [.associationAgreement, .protocol, .additionalProtocol, .supplementaryProtocol]

theorem instruments_count : extendedInstruments.length = 4 := rfl

theorem instruments_distinct : extendedInstruments.eraseDups.length = 4 := by decide

/-- Art. 1 and Art. 2: the arrangements continue while the new Protocol is not in force.
-/
def arrangementsContinue (newProtocolInForce : Bool) : Bool :=
  !newProtocolInForce

theorem continue_without_protocol : arrangementsContinue false = true := rfl

theorem stop_with_protocol : arrangementsContinue true = false := rfl

theorem continue_iff (b : Bool) : arrangementsContinue b = true ↔ b = false := by
  cases b <;> simp [arrangementsContinue]

/-! ## Art. 2: entry into force and application -/

/-- The expiry date of the first stage, from the title and recitals.
-/
def expiryDate : Date := ⟨1990, 12, 31⟩

/-- Art. 2: application from 1 January 1991.
-/
def applicationDate : Date := ⟨1991, 1, 1⟩

/-- Art. 2: application starts the day after the expiry, without a gap.
-/
theorem no_gap : expiryDate.toDays + 1 = applicationDate.toDays := by
  decide

/-- Publication date, from the OJ reference ("L 358, 21/12/1990").
-/
def publicationDate : Date := ⟨1990, 12, 21⟩

/-- Art. 2: entry into force on the day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Art. 2: entry into force precedes the application date.
-/
theorem entry_before_application : entryDate.toDays < applicationDate.toDays := by
  decide

end EuLaw.ExternalRelations.MaltaTrade1990
