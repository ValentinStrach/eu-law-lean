import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 2825/98: duty exemption for sardines from Morocco

Source: Council Regulation (EC) No 2825/98 of 22 December 1998 exempting from common customs
tariff duties imports into the Community of prepared and preserved sardines originating in
Morocco, OJ L 351, 29.12.1998, p. 15,
<https://eur-lex.europa.eu/eli/reg/1998/2825/oj>, text of CELEX 31998R2825 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31998R2825>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: prepared and preserved sardines of CN codes 1604 13 11, 1604 13 19 and ex 1604 20 50
  originating in Morocco are exempt from customs duties.
* Art. 2: entry into force on the day of publication, application from 1 January 1999 until the
  entry into force of the Euro-Mediterranean Agreement with Morocco.

Assumptions and readings:
* The three CN codes are modelled as a list.
* The exemption is autonomous, pending the Agreement, so it stops with the Agreement.
-/

namespace EuLaw.ExternalRelations.MoroccoSardines1998

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the products and the origin -/

/-- Art. 1: the three CN codes covered.
-/
def coveredCnCodes : List String := ["1604 13 11", "1604 13 19", "ex 1604 20 50"]

theorem coveredCnCodes_count : coveredCnCodes.length = 3 := rfl

theorem coveredCnCodes_distinct : coveredCnCodes.eraseDups.length = 3 := by decide

/-- Art. 1: the exemption applies to goods originating in Morocco.
-/
def exempt (originMorocco : Bool) : Bool :=
  originMorocco

theorem moroccan_goods_exempt : exempt true = true := rfl

theorem other_goods_not_exempt : exempt false = false := rfl

/-! ## Art. 2: entry into force and application -/

/-- Publication date, from the OJ header ("29.12.1998").
-/
def publicationDate : Date := ⟨1998, 12, 29⟩

/-- Art. 2: entry into force on the day of publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .dayOfPublication)

theorem entry_is_publication : entryDate = publicationDate := rfl

/-- Art. 2: application from 1 January 1999.
-/
def applicationDate : Date := ⟨1999, 1, 1⟩

/-- Art. 2: entry into force precedes the application date.
-/
theorem entry_before_application : entryDate.toDays < applicationDate.toDays := by
  decide

/-- Art. 2: the exemption applies until the Euro-Mediterranean Agreement enters into force.
-/
def appliesUntil (agreementInForce : Bool) : Bool :=
  !agreementInForce

/-- Art. 2: it applies exactly while the Agreement is not in force.
-/
theorem applies_iff (b : Bool) : appliesUntil b = true ↔ b = false := by
  cases b <;> simp [appliesUntil]

end EuLaw.ExternalRelations.MoroccoSardines1998
