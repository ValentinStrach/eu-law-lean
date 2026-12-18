import EuLawLean.Time.Reg1182_71

/-!
# Council Regulation (EEC) No 1471/70: autonomous increase of restrained imports

Source: Council Regulation (EEC) No 1471/70 of 20 July 1970 establishing a common procedure for
the autonomous increase of imports into the Community of products subject to measures of
voluntary restraint by exporting countries, OJ L 164, 27.7.1970, p. 41,
<https://eur-lex.europa.eu/eli/reg/1970/1471/oj>, text of CELEX 31970R1471 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31970R1471>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1(1): where a voluntary restraint agreement applies and the Community proposes or
  accepts an increase of the third country's exports, the decision follows the procedure of
  Art. 11 of Regulation (EEC) No 1023/70, having regard to three considerations: economic and
  commercial policy requirements, the Community market situation, and not jeopardising the aim
  of the agreement with the third country.
* Art. 1(2): the Commission notifies the third country.
* Art. 1(3): Arts. 2(2) and Art. 6 of Regulation 1023/70 apply correspondingly.
* Art. 2: entry into force on the third day following publication.

Assumptions and readings:
* The procedure and the correspondingly applicable articles are modelled as data of Regulation
  1023/70.
* The third-day period is a Regulation (EEC, Euratom) No 1182/71 period.
-/

namespace EuLaw.Trade.VoluntaryRestraintIncrease1970

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the decision and its considerations -/

/-- Art. 1(1): the procedure article of Regulation 1023/70.
-/
def procedureArticle : Nat := 11

/-- Art. 1(3): the articles of Regulation 1023/70 applying correspondingly.
-/
def correspondingArticles : List Nat := [2, 6]

/-- Art. 1: the procedure article is not among the corresponding ones.
-/
theorem procedure_not_corresponding : procedureArticle ∉ correspondingArticles := by decide

theorem corresponding_count : correspondingArticles.length = 2 := rfl

/-- Art. 1(1): the three considerations. -/
inductive Consideration where
  | economicAndCommercialPolicy
  | marketSituation
  | agreementAim
  deriving DecidableEq, Repr

/-- Art. 1(1)(a) to (c): the three considerations.
-/
def considerations : List Consideration :=
  [.economicAndCommercialPolicy, .marketSituation, .agreementAim]

theorem considerations_count : considerations.length = 3 := rfl

theorem considerations_distinct : considerations.eraseDups.length = 3 := by decide

/-- Art. 1(2): the Commission notifies the third country.
-/
def notifiesThirdCountry (commission : Bool) : Bool :=
  commission

theorem commission_notifies : notifiesThirdCountry true = true := rfl

/-! ## Art. 2: entry into force -/

/-- Publication date, from the OJ header ("27.7.1970"). -/
def publicationDate : Date := ⟨1970, 7, 27⟩

/-- Art. 2: the third-day period.
-/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 3)

/-- Art. 2: the period never ends before the third day.
-/
theorem entry_not_before_third_day : publicationDate.toDays + 3 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 3

/-- Adoption date, from the title ("20 July 1970"). -/
def adoptionDate : Date := ⟨1970, 7, 20⟩

/-- Art. 2: entry into force comes after adoption.
-/
theorem entry_after_adoption : adoptionDate.toDays < entryDay := by
  decide

end EuLaw.Trade.VoluntaryRestraintIncrease1970
