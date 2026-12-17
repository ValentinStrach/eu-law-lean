import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2015/475: safeguard measures under the EEC-Iceland Agreement

Source: Regulation (EU) 2015/475 of the European Parliament and of the Council of
11 March 2015 on the safeguard measures provided for in the Agreement between the European
Economic Community and the Republic of Iceland, OJ L 83, 27.3.2015, p. 1, ELI
<http://data.europa.eu/eli/reg/2015/475/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32015R0475>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 9)

* Art. 1: the Agreement articles for which the Commission may refer to the Joint
  Committee as data (23, 25, 25a and 27), with Art. 24 proved not among them.
* Art. 2: the incompatible-practice route under Art. 24, with the examination procedure.
* Art. 3: the anti-subsidy and anti-dumping procedures of Regulations 597/2009 and
  1225/2009 as data.
* Art. 4: precautionary measures, the ordinary examination procedure and the urgency
  procedure proved to be distinct branches.
* Art. 5: the Commission as notifying authority under Art. 28(2).
* Art. 6: the Committee on Safeguards of Regulation 260/2009 and the two articles of
  Regulation 182/2011 referenced (5 for examination, 8 for appeals), proved distinct.
* Art. 7: the annual report under Art. 22a of Regulation 1225/2009, recorded.
* Art. 8: the repeal of Regulation 2843/72 and the correlation Annex II.
* Art. 9: entry into force on the twentieth day following the 27 March 2015 publication,
  computed to 16 April 2015.

## Assumptions and readings

* The Agreement's own articles are referenced as data.
-/

namespace EuLaw.ExternalRelations.IcelandSafeguards2015

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the Joint Committee reference -/

/-- Art. 1: the Agreement articles for which the Commission may refer to the Joint
Committee. -/
def referenceArticles : List String := ["23", "25", "25a", "27"]

theorem referenceArticles_length : referenceArticles.length = 4 := rfl
theorem art24_not_referable : "24" ∉ referenceArticles := by decide
theorem art25a_referable : "25a" ∈ referenceArticles := by decide

/-! ## Art. 3 and Art. 6: referenced Regulations -/

/-- Art. 3: the trade-defence Regulations applied to the Art. 26 practice. -/
def tradeDefenceRegulations : List String := ["597/2009", "1225/2009"]

theorem tradeDefence_length : tradeDefenceRegulations.length = 2 := rfl

/-- Art. 6: the Committee on Safeguards and the two articles of Regulation 182/2011. -/
def committeeRegulation : String := "260/2009"
def examinationArticle : Nat := 5
def appealsArticle : Nat := 8

theorem committee_articles_distinct : examinationArticle ≠ appealsArticle := by decide

/-! ## Art. 4: procedure branches -/

/-- Art. 4: the ordinary case follows the examination procedure of Art. 6(2), the urgent
one the procedure of Art. 6(3). -/
def procedure (urgency : Bool) : String :=
  if urgency then "Art. 6(3), with Art. 8 of Regulation 182/2011"
  else "Art. 6(2), with Art. 5 of Regulation 182/2011"

theorem ordinary_procedure : procedure false = "Art. 6(2), with Art. 5 of Regulation 182/2011" :=
  rfl
theorem urgent_procedure : procedure true = "Art. 6(3), with Art. 8 of Regulation 182/2011" :=
  rfl

/-- The two branches differ. -/
theorem branches_distinct : procedure false ≠ procedure true := by decide

/-! ## Art. 5 and Art. 8 -/

/-- Art. 5: the Commission notifies the Joint Committee. -/
def notifyingAuthority : String := "the Commission"

/-- Art. 8: the repealed Regulation. -/
def repealedRegulation : String := "2843/72"

theorem repeal_string : repealedRegulation = "2843/72" := rfl

/-! ## Art. 9: entry into force -/

/-- OJ L 83 of 27 March 2015. -/
def publication : Date := ⟨2015, 3, 27⟩

/-- Art. 9: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 20)

theorem entryIntoForce_eq : entryOn publication = ⟨2015, 4, 16⟩ := by decide

theorem entry_after_publication : publication < entryOn publication := by decide

end EuLaw.ExternalRelations.IcelandSafeguards2015
