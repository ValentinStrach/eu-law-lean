import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 1277/95: procedures under the Lithuania Agreement

Source: Council Regulation (EC) No 1277/95 of 29 May 1995 on certain procedures for applying
the Agreement on free trade and trade related matters between the European Community, the
European Atomic Energy Community and the European Coal and Steel Community, of the one part,
and the Republic of Lithuania, of the other part, OJ L 124, 7.6.1995, p. 3,
<https://eur-lex.europa.eu/eli/reg/1995/1277/oj>, text of CELEX 31995R1277 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31995R1277>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: the provisions applying Art. 14(2) and (3) of the Agreement to agricultural products
  falling within Annex II of the Treaty and subject, under a common market organisation, to
  levies or import duties are adopted by the Commission under the procedure of Art. 30 of
  Regulation 804/68, applying the market organisation provisions concerned; where close
  cooperation with Lithuania is needed, the Commission may take any necessary measure.
* Art. 2: entry into force on the day following publication (OJ of 7 June 1995, so 8 June
  1995), and application from 1 January 1995, earlier than both publication and entry into
  force.

Assumptions and readings:
* The two product conditions of Art. 1 (Annex II, and levies or import duties in the market
  organisation) are modelled jointly.
* The management-committee procedure (Art. 30 of Regulation 804/68) is recorded, not modelled.
-/

namespace EuLaw.Agriculture.LithuaniaAgreementProcedures1995

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: products covered and cooperation -/

/-- Art. 1: the procedure covers Annex II products subject to levies or import duties. -/
def coveredByProcedure (annexII subjectToLeviesOrDuties : Bool) : Bool :=
  annexII && subjectToLeviesOrDuties

theorem not_covered_outside_annexII : coveredByProcedure false true = false := rfl

theorem not_covered_without_levies_or_duties : coveredByProcedure true false = false := rfl

theorem covered_when_both : coveredByProcedure true true = true := rfl

/-- Art. 1: cooperation measures only where close cooperation with Lithuania is called for.
-/
def mayTakeCooperationMeasure (cooperationNeeded : Bool) : Bool := cooperationNeeded

theorem no_measure_without_need : mayTakeCooperationMeasure false = false := rfl

theorem measure_when_needed : mayTakeCooperationMeasure true = true := rfl

/-! ## Art. 2: publication, entry into force and application -/

/-- Publication date, from the OJ header ("L 124, 07/06/1995"). -/
def publicationDate : Date := ⟨1995, 6, 7⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

/-- Art. 2: application from 1 January 1995. -/
def applicationDate : Date := ⟨1995, 1, 1⟩

/-- Adoption date, from the title of the text ("29 May 1995"). -/
def adoptionDate : Date := ⟨1995, 5, 29⟩

/-- Art. 2: entry into force is exactly one day after publication. -/
theorem entry_one_day_after_publication :
    entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Art. 2: the application date is retroactive, earlier than publication. -/
theorem application_before_publication :
    applicationDate.toDays < publicationDate.toDays := by
  decide

/-- Art. 2: the application date is earlier than entry into force. -/
theorem application_before_entry :
    applicationDate.toDays < entryDate.toDays := by
  decide

/-- Entry into force comes after adoption. -/
theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by
  decide

end EuLaw.Agriculture.LithuaniaAgreementProcedures1995
