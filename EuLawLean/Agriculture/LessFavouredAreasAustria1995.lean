import EuLawLean.Time.Calendar

/-!
# Community list of less-favoured farming areas (Austria):
Council Directive 95/212/EC

Source: Council Directive 95/212/EC of 29 May 1995 concerning the Community list of
less-favoured farming areas within the meaning of Directive 75/268/EEC (Austria),
OJ L 137, 21.6.1995, p. 1, ELI <http://data.europa.eu/eli/dir/1995/212/oj>, consolidated
version of 5 December 1997 (`01995L0212-19971205`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the areas of Austria appearing in Annexes I, II and III form part of the
  Community list within the meaning of Art. 3(3), (4) and (5) of Directive 75/268/EEC.
  The Official Journal text prints "Directive 72/268/EEC", an evident typographical
  error for 75/268 (recorded, not silently corrected).
* Art. 2: addressed to the Republic of Austria.
* Annexes: three separate Annexes, one per category, unlike the Spanish, Portuguese and
  French Directives, which have a single Annex.

Assumptions: none. Not modelled: the Annexes' lists, which keep the act partial.
-/

namespace EuLaw.Agriculture.LessFavouredAreasAustria1995

/-- The three categories of Directive 75/268 referred to. -/
def categories : List String := ["Art. 3(3)", "Art. 3(4)", "Art. 3(5)"]

/-- Three categories. -/
theorem category_count : categories.length = 3 := rfl

/-- The three Annexes. -/
def annexes : List String := ["I", "II", "III"]

/-- Three Annexes. -/
theorem annexes_count : annexes.length = 3 := rfl

/-- A kind of area. -/
inductive AreaKind where
  | hill
  | other
  | specificHandicap
  deriving DecidableEq, Repr

/-- The Annex of each kind: one Annex per category. -/
def annexFor : AreaKind → String
  | .hill => "I"
  | .other => "II"
  | .specificHandicap => "III"

/-- The hill areas are in Annex I. -/
theorem hill_annex : annexFor .hill = "I" := rfl

/-- The others in Annex II. -/
theorem other_annex : annexFor .other = "II" := rfl

/-- The specific-handicap areas in Annex III. -/
theorem handicap_annex : annexFor .specificHandicap = "III" := rfl

/-- No two kinds share an Annex. -/
theorem annex_injective : annexFor .hill ≠ annexFor .other ∧
    annexFor .other ≠ annexFor .specificHandicap ∧
    annexFor .hill ≠ annexFor .specificHandicap := by decide

/-- An area is less-favoured when it appears in one of the three Annexes. -/
def lessFavoured (inAnnex : Bool) : Bool :=
  inAnnex

/-- A listed area is less-favoured. -/
theorem listed : lessFavoured true = true := rfl

/-- An unlisted one is not. -/
theorem unlisted : lessFavoured false = false := rfl

/-- Art. 2: the Republic of Austria. -/
def addressee : String := "Republic of Austria"

/-- One Member State. -/
theorem one_addressee : [addressee].length = 1 := rfl

end EuLaw.Agriculture.LessFavouredAreasAustria1995
