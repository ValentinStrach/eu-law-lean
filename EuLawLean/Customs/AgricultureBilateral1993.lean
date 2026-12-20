import EuLawLean.Time.Calendar

/-!
# Application of the agriculture bilateral agreements:
Council Regulation (EEC) No 1108/93

Source: Council Regulation (EEC) No 1108/93 of 4 May 1993 laying down certain provisions for
the application of the Bilateral Agreements on agriculture between the Community, of the one
part, and Austria, Finland, Iceland, Norway and Sweden, of the other part, OJ L 113,
7.5.1993, p. 1, ELI <http://data.europa.eu/eli/reg/1993/1108/oj>, original text (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the implementing provisions for the Agreements signed on 2 May 1992 in Oporto are
  adopted under Art. 30 of Regulation 804/68 or the corresponding articles of the other
  market organisations; the Commission may take measures for close cooperation with the
  signatory States.
* Art. 2: entry into force on the day following publication (7 May 1993, so 8 May 1993),
  applicability from 15 April 1993, so retroactively.
* The recital records the signature with six States (Austria, Finland, Iceland, Norway,
  Sweden and Switzerland), while Art. 1 names five (without Switzerland). Both lists are
  recorded as printed.

Assumptions: none. Not modelled: the Agreements themselves.
-/

namespace EuLaw.Customs.AgricultureBilateral1993

open EuLaw.Time

/-!
## The signatory States (recital and Art. 1)
-/

/-- The States of the recital, six. -/
def recitalStates : List String :=
  ["Austria", "Finland", "Iceland", "Norway", "Sweden", "Switzerland"]

/-- The States named in Art. 1, five. -/
def articleStates : List String :=
  ["Austria", "Finland", "Iceland", "Norway", "Sweden"]

/-- Six in the recital. -/
theorem recital_count : recitalStates.length = 6 := rfl

/-- Five in the article. -/
theorem article_count : articleStates.length = 5 := rfl

/-- Switzerland appears only in the recital.
    -/
theorem switzerland_only_recital :
    "Switzerland" ∈ recitalStates ∧ "Switzerland" ∉ articleStates := by decide

/-- The article's list is a subset of the recital's.
    -/
theorem article_subset : articleStates.all (fun s => s ∈ recitalStates) := by decide

/-!
## The procedure (Art. 1)
-/

/-- The committee article for milk, Art. 30 of Regulation 804/68, or the corresponding
    articles of the other market organisations.
    -/
def procedureArticle (milk : Bool) : String :=
  if milk then "Article 30 of Regulation 804/68"
  else "the corresponding article of the market organisation"

/-- For milk, the stated article.
    -/
theorem milk_article : procedureArticle true = "Article 30 of Regulation 804/68" := rfl

/-- Otherwise, the corresponding article.
    -/
theorem other_article :
    procedureArticle false = "the corresponding article of the market organisation" := rfl

/-- The Commission may take measures for close cooperation with the signatory States.
    -/
def mayTakeMeasures (closeCooperation : Bool) : Bool :=
  closeCooperation

/-- Where cooperation is required. -/
theorem measures_yes : mayTakeMeasures true = true := rfl

/-- Otherwise no such measures are needed.
    -/
theorem measures_no : mayTakeMeasures false = false := rfl

/-!
## Dates (Art. 2)
-/

/-- The signature in Oporto, 2 May 1992. -/
def signedOn : Date := ⟨1992, 5, 2⟩

/-- Adopted on 4 May 1993.
    -/
def adoptedOn : Date := ⟨1993, 5, 4⟩

/-- Published on 7 May 1993 (OJ L 113).
    -/
def publishedOn : Date := ⟨1993, 5, 7⟩

/-- Entry on the day following publication.
    -/
def inForceOn : Date := ⟨1993, 5, 8⟩

/-- The applicability date, 15 April 1993.
    -/
def appliesFrom : Date := ⟨1993, 4, 15⟩

/-- Entry follows publication.
    -/
theorem entry_after_publication : publishedOn.toDays < inForceOn.toDays := by decide

/-- Publication follows the signature by almost a year.
    -/
theorem signed_before : signedOn.toDays < publishedOn.toDays := by decide

/-- The Regulation applies before its entry into force: retroactive effect.
    -/
theorem retroactive : appliesFrom.toDays < inForceOn.toDays := by decide

/-- By three weeks.
    -/
theorem three_weeks : 21 ≤ inForceOn.toDays - appliesFrom.toDays := by decide

end EuLaw.Customs.AgricultureBilateral1993
