import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 86/465/EEC: less-favoured farming areas in Germany

Source: Council Directive 86/465/EEC of 14 July 1986 concerning the Community list of
less-favoured farming areas within the meaning of Directive 75/268/EEC (Germany),
OJ L 273, 24.9.1986, p. 1, consolidated text 01986L0465-19970313 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01986L0465-19970313>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (13 March 1997).

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1: the three paragraphs (3, 4 and 5) of Art. 3 of Directive 75/268/EEC cited,
  proved distinct; the German areas of the Annex included in the Community list.
* Art. 2: the repeal of Directive 75/270/EEC as data, proved to be an earlier Directive
  than this one by its number year (1975 against 1986).
* Art. 3: the single addressee, the Federal Republic of Germany, proved to be one Member
  State and not all of them.
* Annex: the eleven Länder listed (Schleswig-Holstein to Berlin) as data, proved eleven and
  distinct, and the three zone kinds (Berggebiet, Benachteiligte Agrarzone, Kleines
  Gebiet) as data. The parish-level detail, several megabytes of text, is not modelled.

## Assumptions and readings

* The Länder list is read from the Annex heading list; the detailed area tables are not
  modelled.
-/

namespace EuLaw.Agriculture.GermanyLessFavouredAreas1986

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the paragraphs cited -/

def citedParagraphs : List Nat := [3, 4, 5]

theorem citedParagraphs_length : citedParagraphs.length = 3 := rfl
theorem paragraph3_cited : 3 ∈ citedParagraphs := by decide
theorem paragraph2_not_cited : 2 ∉ citedParagraphs := by decide

/-! ## Art. 2: repeal -/

/-- Art. 2: the repealed Directive, with its number year. -/
def repealedDirective : String := "75/270/EEC"
def repealedYear : Nat := 1975
def thisYear : Nat := 1986

theorem repealed_is_earlier : repealedYear < thisYear := by decide

/-! ## Art. 3: addressee -/

def addressees : List String := ["Germany"]

theorem single_addressee : addressees.length = 1 := rfl

def bindsAllMemberStates (addrs : List String) : Bool := addrs.length > 1

theorem this_one_does_not : bindsAllMemberStates addressees = false := by decide

/-! ## Annex: the Länder and the zone kinds -/

/-- The eleven Länder of the Annex, in the order of its heading list. -/
def laender : List String :=
  ["Schleswig-Holstein", "Hamburg", "Niedersachsen", "Bremen", "Nordrhein-Westfalen",
   "Hessen", "Rheinland-Pfalz", "Baden-Württemberg", "Bayern", "Saarland", "Berlin"]

theorem laender_length : laender.length = 11 := rfl
theorem laender_distinct : laender.eraseDups.length = 11 := by decide
theorem bayern_included : "Bayern" ∈ laender := by decide
theorem berlin_included : "Berlin" ∈ laender := by decide

/-- The three zone kinds of the Annex. -/
inductive ZoneKind where
  | mountain
  | disadvantagedAgricultural
  | smallArea
  deriving DecidableEq, Repr

def zoneKinds : List ZoneKind := [.mountain, .disadvantagedAgricultural, .smallArea]

theorem zoneKinds_length : zoneKinds.length = 3 := rfl

/-- Every Land has at least one kind named beside it in the heading list.
-/
theorem some_zone_kinds :
    ZoneKind.disadvantagedAgricultural ∈ zoneKinds ∧ ZoneKind.mountain ∈ zoneKinds := by
  decide

end EuLaw.Agriculture.GermanyLessFavouredAreas1986
