import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EEC) No 3508/80: extension of the Malta trade arrangements

Source: Council Regulation (EEC) No 3508/80 of 22 December 1980 extending the term of validity of
the arrangements applicable to trade with Malta beyond 31 December 1980, OJ L 367, 31.12.1980,
p. 86, <https://eur-lex.europa.eu/eli/reg/1980/3508/oj>, consolidated version
01980R3508-19860101 (as amended by Regulations 1853/81, 3670/81 and later ones), retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/01980R3508-19860101>) on 18 December 2026.

Checked figures and rules:
* Art. 1: the trade arrangements of the Association Agreement with Malta, including its
  Protocol and Additional Protocol, remain applicable until the entry into force of a trade
  arrangement in contractual form.
* Art. 2: entry into force on the day following publication, applying from 1 January 1981.

Assumptions and readings:
* The extension is open-ended: it stops exactly when a contractual arrangement enters into
  force.
* The three instruments extended are the Agreement, the Protocol and the Additional Protocol.
-/

namespace EuLaw.ExternalRelations.MaltaTradeArrangements1980

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the extension -/

/-- Art. 1: the three instruments whose arrangements are extended.
-/
inductive ExtendedInstrument where
  | associationAgreement
  | protocol
  | additionalProtocol
  deriving DecidableEq, Repr

/-- Art. 1: the three instruments.
-/
def extendedInstruments : List ExtendedInstrument :=
  [.associationAgreement, .protocol, .additionalProtocol]

theorem instruments_count : extendedInstruments.length = 3 := rfl

theorem instruments_distinct : extendedInstruments.eraseDups.length = 3 := by decide

/-- Art. 1: the arrangements continue while no contractual arrangement is in force.
-/
def arrangementsContinue (contractualArrangementInForce : Bool) : Bool :=
  !contractualArrangementInForce

theorem continue_without_arrangement : arrangementsContinue false = true := rfl

theorem stop_with_arrangement : arrangementsContinue true = false := rfl

/-- Art. 1: the arrangements continue exactly until the contractual arrangement enters into
force.
-/
theorem continue_iff (b : Bool) : arrangementsContinue b = true ↔ b = false := by
  cases b <;> simp [arrangementsContinue]

/-! ## Art. 2: entry into force and application -/

/-- The date on which the earlier arrangements would have expired, from the title
("beyond 31 December 1980").
-/
def expiryDate : Date := ⟨1980, 12, 31⟩

/-- Art. 2: application from 1 January 1981.
-/
def applicationDate : Date := ⟨1981, 1, 1⟩

/-- Art. 2: the application starts the day after the expiry, without a gap.
-/
theorem no_gap : expiryDate.toDays + 1 = applicationDate.toDays := by
  decide

/-- Publication date, from the OJ reference ("L 367, 31.12.1980").
-/
def publicationDate : Date := ⟨1980, 12, 31⟩

/-- Art. 2: entry into force on the day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Art. 2: entry into force coincides with the application date.
-/
theorem entry_is_application : entryDate.toDays = applicationDate.toDays := by
  decide

/-- Art. 2: application from 1 January 1981 is not before the expiry.
-/
theorem application_after_expiry : expiryDate.toDays < applicationDate.toDays := by
  decide

end EuLaw.ExternalRelations.MaltaTradeArrangements1980
