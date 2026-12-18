import EuLawLean.Time.Calendar

/-!
# Procedures for applying the free trade Agreement with Estonia:
Council Regulation (EC) No 1275/95

Source: Council Regulation (EC) No 1275/95 of 29 May 1995 on certain procedures for
applying the Agreement on free trade and trade related matters between the European
Community, the European Atomic Energy Community and the European Coal and Steel Community,
of the one part, and the Republic of Estonia, of the other part, OJ L 124, 7.6.1995, p. 1,
ELI <http://data.europa.eu/eli/reg/1995/1275/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the provisions applying Art. 13(2) and (3) of the Agreement to agricultural
  products of Annex II subject to a system of levies or import duties are adopted under
  Art. 30 of Regulation 804/68; the Commission may take measures for close cooperation with
  Estonia.
* Art. 2: entry into force on the day following publication (7 June 1995, so 8 June 1995),
  applicability from 1 January 1995, so retroactively.

Assumptions: none. Not modelled: the Agreement itself.
-/

namespace EuLaw.Customs.EstoniaFreeTrade1995

open EuLaw.Time

/-!
## The parties (title)
-/

/-- The three Communities on one side.
    -/
def communities : List String :=
  ["European Community", "Euratom", "European Coal and Steel Community"]

/-- Three of them. -/
theorem communities_count : communities.length = 3 := rfl

/-- They are distinct. -/
theorem communities_distinct : communities.eraseDups.length = 3 := by decide

/-- The partner of the Agreement.
    -/
def partner : String := "Republic of Estonia"

/-- As stated. -/
theorem partner_eq : partner = "Republic of Estonia" := rfl

/-!
## The provisions applied (Art. 1)
-/

/-- Art. 13(2) and (3) of the Agreement: two paragraphs.
    -/
def paragraphs : List Nat := [2, 3]

/-- Two of them. -/
theorem paragraphs_count : paragraphs.length = 2 := rfl

/-- The agricultural products concerned are subject to levies or to import duties.
    -/
def subjectToCharges (levies importDuties : Bool) : Bool :=
  levies || importDuties

/-- Levies alone suffice. -/
theorem levies_yes : subjectToCharges true false = true := rfl

/-- Import duties alone suffice. -/
theorem duties_yes : subjectToCharges false true = true := rfl

/-- Neither, no charge.
    -/
theorem neither_no : subjectToCharges false false = false := rfl

/-- The procedure is Art. 30 of Regulation 804/68.
    -/
def procedureArticle : String := "Article 30 of Regulation 804/68"

/-- As stated. -/
theorem procedure_eq : procedureArticle = "Article 30 of Regulation 804/68" := rfl

/-- The Commission may take measures for close cooperation with Estonia.
    -/
def mayTakeMeasures (closeCooperation : Bool) : Bool :=
  closeCooperation

/-- Where required. -/
theorem measures_yes : mayTakeMeasures true = true := rfl

/-- Otherwise no such measures are needed.
    -/
theorem measures_no : mayTakeMeasures false = false := rfl

/-!
## Dates (Art. 2)
-/

/-- Published on 7 June 1995 (OJ L 124).
    -/
def publishedOn : Date := ⟨1995, 6, 7⟩

/-- Entry on the day following publication.
    -/
def inForceOn : Date := ⟨1995, 6, 8⟩

/-- The applicability date, 1 January 1995.
    -/
def appliesFrom : Date := ⟨1995, 1, 1⟩

/-- Entry follows publication.
    -/
theorem entry_after_publication : publishedOn.toDays < inForceOn.toDays := by decide

/-- The Regulation applies before its entry into force: retroactive effect.
    -/
theorem retroactive : appliesFrom.toDays < inForceOn.toDays := by decide

/-- By more than 150 days.
    -/
theorem retroactive_span : 150 < inForceOn.toDays - appliesFrom.toDays := by decide

end EuLaw.Customs.EstoniaFreeTrade1995
