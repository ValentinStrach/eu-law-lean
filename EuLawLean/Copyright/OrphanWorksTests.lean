import EuLawLean.Copyright.OrphanWorks

/-!
# Orphan Works Directive 2012/28/EU: tests

Realistic scenarios (a national library digitising a 1950s book, a film heritage institution, a
public-service broadcaster's archive, partially orphan works, a rightholder who reappears) run
through `EuLaw.Copyright.OrphanWorks`. National parameters (extra sources, the Art. 1(3) option,
a compensation tariff of EUR 50 per use) are assumptions of the tests, not real national law.
-/

namespace EuLaw.Copyright.OrphanWorksTests

open EuLaw.Time EuLaw.Copyright.OrphanWorks

/-! ## Organisations -/

def bnf : Organisation := { kind := .library, establishedIn := "FR" }
def dnb : Organisation := { kind := .library, establishedIn := "DE" }
def privateLibrary : Organisation :=
  { kind := .library, publiclyAccessible := false,
    establishedIn := "FR" }
def filmArchive : Organisation := { kind := .heritageInstitution, establishedIn := "DE" }
def broadcaster : Organisation := { kind := .publicServiceBroadcaster, establishedIn := "IT" }
def swissLibrary : Organisation := { kind := .library, establishedIn := "CH" }

#guard isBeneficiary bnf
#guard !isBeneficiary privateLibrary
#guard !isBeneficiary swissLibrary
#guard memberStates.length = 27

/-! ## A 1950s French book with an unknown author -/

def law : NationalLaw := {}

def book1952 : Work := { category := .book, firstPublishedIn := some "FR" }

def frSearch : DiligentSearch :=
  { state := "FR", date := ⟨2016, 3, 1⟩, goodFaith := true, consulted := bookSources,
    recorded := true }

def unknownAuthor : Rightholder := { identified := false, located := false }

def digitise : Use := { act := .reproduction .digitisation, date := ⟨2016, 5, 2⟩ }
def putOnline : Use :=
  { act := .makingAvailable, date := ⟨2016, 6, 1⟩, revenue := 800,
    digitisationCosts := 1200 }

#guard inScope law bnf book1952
#guard searchState book1952 = some "FR"
#guard searchValid law book1952 frSearch
#guard status true [unknownAuthor] ⟨2016, 5, 2⟩ = .orphan
#guard lawfulUse law bnf book1952 frSearch [unknownAuthor] digitise
#guard lawfulUse law bnf book1952 frSearch [unknownAuthor] putOnline

/- Art. 4: the German national library may rely on the French search and use the book in
    Germany; the use is lawful in every Member State. -/
#guard lawfulUse law dnb book1952 frSearch [unknownAuthor] putOnline
#guard lawfulUseIn law bnf book1952 frSearch [unknownAuthor] putOnline "DE"
#guard !lawfulUseIn law bnf book1952 frSearch [unknownAuthor] putOnline "CH"

/- Art. 3(3): a search carried out in Belgium for a book first published in France is not valid. -/
#guard !searchValid law book1952 { frSearch with state := "BE" }

/- Art. 3(2) and Annex point 1: skipping the ISBN and WATCH databases invalidates the search. -/
#guard !searchValid law book1952
  { frSearch with consulted := bookSources.filter (· != .watchIsbnBooksInPrint) }

/- Art. 3(2): a national source added by France must also be consulted. -/
def frLaw : NationalLaw := { sources := fun c _ => if c = "FR" then [.national 1] else [] }
#guard !searchValid frLaw book1952 frSearch
#guard searchValid frLaw book1952 { frSearch with consulted := bookSources ++ [.national 1] }

/- Art. 3(4): evidence that the author lived in Belgium requires Belgian sources too. -/
#guard !searchValid law book1952 { frSearch with evidenceAbroad := ["BE"] }
#guard searchValid law book1952
  { frSearch with evidenceAbroad := ["BE"], consulted := bookSources ++ [.foreign "BE"] }

/- Art. 3(1): the search must precede the use; Art. 8: no use before 29 October 2014. -/
#guard !lawfulUse law bnf book1952 frSearch [unknownAuthor] { digitise with date := ⟨2016, 2, 1⟩ }
#guard !lawfulUse law bnf book1952 { frSearch with date := ⟨2014, 1, 6⟩ } [unknownAuthor]
  { digitise with date := ⟨2014, 6, 1⟩ }
#guard lawfulUse law bnf book1952 { frSearch with date := ⟨2014, 1, 6⟩ } [unknownAuthor]
  { digitise with date := ⟨2014, 10, 29⟩ }

/- Art. 6(1) and (2): distribution of printed copies, reproduction for a commercial purpose, and
    revenues above the costs are outside the exception; so is a use without public-interest aim. -/
#guard !lawfulUse law bnf book1952 frSearch [unknownAuthor] { digitise with act := .distribution }
#guard !lawfulUse law bnf book1952 frSearch [unknownAuthor]
  { digitise with act := .reproduction .other }
#guard !lawfulUse law bnf book1952 frSearch [unknownAuthor] { putOnline with revenue := 1500 }
#guard !lawfulUse law bnf book1952 frSearch [unknownAuthor]
  { putOnline with publicInterestAim := false }

/- Art. 1(2): a book first published in the United States is out of scope; a work never
    published nor broadcast and not made accessible with consent too. -/
#guard !inScope law bnf { book1952 with firstPublishedIn := some "US" }
#guard !inScope law bnf { category := .book }

/-! ## Partially orphan works (Art. 2(2)) -/

/-- The publisher is identified and located; the illustrator is not. -/
def publisher : Rightholder := { identified := true, located := true }
def illustrator : Rightholder := { identified := true, located := false }

#guard status true [publisher, illustrator] ⟨2017, 1, 1⟩ = .partiallyOrphan
#guard !lawfulUse law bnf book1952 frSearch [publisher, illustrator] digitise
#guard lawfulUse law bnf book1952 frSearch [{ publisher with authorised := true }, illustrator]
  digitise
/- Art. 6(3): an identified author (the illustrator) must be named. -/
#guard !lawfulUse law bnf book1952 frSearch [{ publisher with authorised := true }, illustrator]
  { digitise with attribution := false }
/- A work whose only rightholder is identified and located is not orphan. -/
#guard status true [publisher] ⟨2017, 1, 1⟩ = .notOrphan
#guard !usableAt [{ publisher with authorised := true }] ⟨2017, 1, 1⟩
#guard status false [unknownAuthor] ⟨2017, 1, 1⟩ = .notEstablished

/-! ## End of orphan status and fair compensation (Arts. 5 and 6(5)) -/

/-- The author's heir comes forward on 1 June 2020. -/
def heir : Rightholder := { identified := false, located := false, endedOn := some ⟨2020, 6, 1⟩ }

#guard usableAt [heir] ⟨2020, 5, 31⟩
#guard !usableAt [heir] ⟨2020, 6, 1⟩
#guard status true [heir] ⟨2020, 6, 1⟩ = .notOrphan
/- After the end, the library needs the heir's authorisation. -/
#guard usableAt [{ heir with authorised := true }, unknownAuthor] ⟨2021, 1, 1⟩

/-- Assumed tariff: EUR 50 per use in France, EUR 30 in Germany. -/
def tariffLaw : NationalLaw :=
  { tariff := fun c n => if c = "FR" then 50 * n else if c = "DE" then 30 * n else 0 }

def useDates : List Date := [⟨2016, 5, 2⟩, ⟨2017, 1, 10⟩, ⟨2019, 11, 3⟩, ⟨2020, 6, 1⟩]

#guard compensableUses heir useDates = 3
#guard compensation tariffLaw bnf heir useDates = 150
/- The level is set by the law of the using organisation's Member State. -/
#guard compensation tariffLaw dnb heir useDates = 90
#guard compensation tariffLaw bnf unknownAuthor useDates = 0

/-! ## Audiovisual works -/

/-- A 1960s film co-produced by a German producer, first released in France. -/
def film : Work :=
  { category := .cinematographic, firstPublishedIn := some "FR",
    producerSeat := some "DE" }

#guard searchState film = some "DE"
#guard inScope law filmArchive film
#guard searchValid law film
  { state := "DE", date := ⟨2018, 1, 1⟩, goodFaith := true, consulted := audiovisualSources,
    recorded := true }
/- A phonogram has no producer rule: first publication decides. -/
#guard searchState { film with category := .phonogram } = some "FR"
/- A producer established in a third country does not displace the publication rule. -/
#guard searchState { film with producerSeat := some "US" } = some "FR"

/-! ## Public-service broadcasters (Art. 1(2)(c)) -/

def raiDocumentary : Work :=
  { category := .cinematographic, firstBroadcastIn := some "IT",
    broadcasterProduction := some ⟨1998, 4, 20⟩ }

#guard inScope law broadcaster raiDocumentary
#guard inScope law broadcaster { raiDocumentary with broadcasterProduction := some ⟨2002, 12, 31⟩ }
#guard !inScope law broadcaster { raiDocumentary with broadcasterProduction := some ⟨2003, 1, 1⟩ }
#guard !inScope law broadcaster { raiDocumentary with broadcasterProduction := none }
/- Broadcasters cannot use orphan books. -/
#guard !inScope law broadcaster book1952

/-! ## Images (Art. 1(4)) -/

def photo : Work := { category := .visual, firstPublishedIn := some "NL" }

#guard !inScope law bnf photo
#guard inScope law bnf { photo with embedded := true }
#guard annexSources { photo with embedded := true, pictureAgenciesApplicable := true } =
  visualSources true
#guard (visualSources true).contains .pictureAgencies
#guard !(visualSources false).contains .pictureAgencies

/-! ## Unpublished works made accessible with consent (Art. 1(3)) -/

/-- Private letters deposited with an Austrian archive on 1 February 2016. -/
def lettersConsent : ConsentAccess :=
  { organisationState := "AT", depositedOn := ⟨2016, 2, 1⟩, noOppositionReasonable := true }

def letters : Work := { category := .otherWriting, consentAccess := some lettersConsent }

def atLimits : NationalLaw := { limitsUnpublishedToEarlierDeposits := fun c => c = "AT" }

#guard searchState letters = some "AT"
#guard inScope law bnf letters
#guard !inScope atLimits bnf letters
#guard inScope atLimits bnf
  { letters with consentAccess := some { lettersConsent with depositedOn := ⟨2010, 2, 1⟩ } }

/-! ## Dates -/

#guard reviewReportDue 0 = ⟨2015, 10, 29⟩
#guard reviewReportDue 7 = ⟨2022, 10, 29⟩
/-- The Commission's application report came 2598 days after the first report deadline. -/
example : applicationReportDate.toDays - (reviewReportDue 0).toDays = 2598 := by decide
#guard earliestOutOfCommerceUse ⟨2026, 1, 15⟩ = ⟨2026, 7, 15⟩
#guard earliestOutOfCommerceUse ⟨2026, 8, 31⟩ = ⟨2027, 2, 28⟩

end EuLaw.Copyright.OrphanWorksTests
