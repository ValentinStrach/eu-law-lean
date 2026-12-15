import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Application of Article 40(4) TFEU to the French overseas departments: Regulation (EEC) No
1795/76

Source: Council Regulation (EEC) No 1795/76 of 20 July 1976 concerning the application of
Article 40 (4) of the Treaty to the French overseas departments, OJ L 201, 27.7.1976, p. 5, ELI
<http://data.europa.eu/eli/reg/1976/1795/oj>, original text 31976R1795 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Article 40(4) of the Treaty applies to the French overseas departments as regards the
  Guidance Section of the European Agricultural Guidance and Guarantee Fund.
* Art. 2: entry into force on the third day following publication.

Assumptions: the content of Article 40(4) TFEU (the common agricultural policy, with the
conditions of adjustment in the structural or natural fields) is not restated; only the
application to the departments and to the Guidance Section is modelled.
-/

namespace EuLaw.Agriculture.CommonMarketOrganisationDOM

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## The EAGGF sections (Art. 1) -/

/-- The two Sections of the European Agricultural Guidance and Guarantee Fund. -/
inductive Section where
  /-- The Guidance Section, structural measures. -/
  | guidance
  /-- The Guarantee Section, market measures. -/
  | guarantee
  deriving DecidableEq, Repr

/-- Art. 1: the Section to which Article 40(4) applies in the departments. -/
def covered (s : Section) : Bool :=
  s == .guidance

/-- Art. 1: the Guidance Section is covered. -/
theorem guidance_covered : covered .guidance = true := by decide

/-- Art. 1: the Guarantee Section is not. -/
theorem guarantee_not_covered : covered .guarantee = false := by decide

/-- Art. 1: the application concerns the French overseas departments. -/
def appliesTo (_territory : String) : Bool :=
  _territory == "French overseas departments"

/-- Art. 1: the departments are concerned. -/
theorem dom_concerned : appliesTo "French overseas departments" = true := rfl

/-- Art. 1: another territory is not. -/
theorem other_not_concerned : appliesTo "another territory" = false := rfl

/-- Art. 1: Article 40(4) is the provision applied. -/
def appliedArticle : Nat := 40

/-- Art. 1: paragraph 4 of Article 40 is the relevant one. -/
def appliedParagraph : Nat := 4

/-- Art. 1: the article and paragraph are 40 and 4. -/
theorem article_identified : appliedArticle = 40 ∧ appliedParagraph = 4 := ⟨rfl, rfl⟩

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on the third day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 3)

/-- Art. 2: entry into force is at least three days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 3 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 3

/-- Art. 2: for the OJ of 27 July 1976, entry into force no earlier than 30 July 1976. -/
theorem entry_example : (⟨1976, 7, 27⟩ : Date).toDays + 3 ≤ entryDate [] ⟨1976, 7, 27⟩ :=
  entryDate_ge [] ⟨1976, 7, 27⟩

end EuLaw.Agriculture.CommonMarketOrganisationDOM
