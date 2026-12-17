import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 84/169/EEC: Community list of less-favoured farming areas (United Kingdom)

Source: Council Directive of 28 February 1984 concerning the Community list of
less-favoured farming areas within the meaning of Directive 75/268/EEC (United Kingdom)
(84/169/EEC), OJ L 82, 26.3.1984, p. 67, consolidated text 01984L0169-19910122 (amended
by Commission Decision of 18 December 1990) retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01984L0169-19910122>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (22 January 1991).

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1: the Annex areas included in the Community list within the meaning of Art. 3(4)
  and (5) of Directive 75/268/EEC, modelled as the two paragraphs cited, proved distinct.
  The Annex parish lists are not modelled.
* Art. 2: the repeal of Directive 75/276/EEC as data.
* Art. 3: the Directive is addressed to the United Kingdom alone, modelled as a
  single-addressee act, proved to be one Member State and not the whole Union.

## Assumptions and readings

* The Annex (county and parish lists for England and Wales, Scotland and Northern
  Ireland) is data-heavy flat text and is not modelled: the act is marked partial.
-/

namespace EuLaw.Agriculture.LessFavouredAreasUK1984

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the paragraphs cited -/

/-- Art. 1 cites paragraphs 4 and 5 of Art. 3 of Directive 75/268/EEC. -/
def citedParagraphs : List Nat := [4, 5]

theorem citedParagraphs_length : citedParagraphs.length = 2 := rfl
theorem paragraph4_cited : 4 ∈ citedParagraphs := by decide
theorem paragraph6_not_cited : 6 ∉ citedParagraphs := by decide

/-- The framework article is Art. 3 of Directive 75/268/EEC. -/
def frameworkArticle : Nat := 3

theorem framework_is_three : frameworkArticle = 3 := rfl

/-! ## Art. 2: repeal -/

/-- Art. 2: the repealed Directive. -/
def repealedDirective : String := "75/276/EEC"

theorem repealed_string : repealedDirective = "75/276/EEC" := rfl

/-! ## Art. 3: addressees -/

/-- Art. 3: the Directive is addressed to the United Kingdom only. -/
def addressees : List String := ["United Kingdom"]

theorem single_addressee : addressees.length = 1 := rfl
theorem uk_addressed : "United Kingdom" ∈ addressees := by decide
theorem france_not_addressed : "France" ∉ addressees := by decide

/-- A single-addressee directive binds one Member State, unlike the general directives
addressed to every Member State.
-/
def bindsAllMemberStates (addrs : List String) : Bool := addrs.length > 1

theorem this_one_does_not : bindsAllMemberStates addressees = false := by decide

end EuLaw.Agriculture.LessFavouredAreasUK1984
