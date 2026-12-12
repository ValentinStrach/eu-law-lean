import EuLawLean.Time.Calendar

/-!
# Directive 2012/28/EU on certain permitted uses of orphan works

Directive 2012/28/EU of the European Parliament and of the Council of 25 October 2012
(OJ L 299, 27.10.2012, p. 5), text retrieved from CELLAR on 10 December 2026
(<http://publications.europa.eu/resource/celex/32012L0028>). Status checked on CELLAR the same
day: in force (`resource_legal_in-force` 1, end of validity 9999-12-31, repertoire REP), never
amended; the only consolidated version is 02012L0028-20121028, the original text. The Directive
is EEA-relevant (also applied in Iceland, Liechtenstein and Norway); the model uses the 27 EU
Member States.

Review: the reports due under Art. 10 by 29 October 2015 (and annually) were not delivered on
time; the Commission's report on the application of the Directive was published on
9 December 2022 (based on a 2021 external study) and concluded that no revision was needed at
that stage. No amending act or proposal exists as of 10 December 2026.

Context, not modelled as an act: Directive (EU) 2019/790 (DSM Directive), Arts. 8 to 11, created
a second route for cultural heritage institutions, the use of out-of-commerce works (extended
collective licence, or an exception where no representative collective management organisation
exists), transposition deadline 7 June 2021. That route needs no diligent search but requires
information on the EUIPO portal at least six months before the use (Art. 10(1) of 2019/790);
`earliestOutOfCommerceUse` records that timing for comparison only. On French out-of-print books
see Soulier and Doke (C-301/15).

There is no CJEU judgment interpreting Directive 2012/28/EU.

## Modelled

* Art. 1(1): beneficiaries (publicly accessible libraries, educational establishments, museums;
  archives; film or audio heritage institutions; public-service broadcasters), established in a
  Member State.
* Art. 1(2): the works covered: (a) printed works and (b) cinematographic or audiovisual works
  and phonograms in the collections of the first five kinds of organisation, (c) audiovisual
  works and phonograms produced by public-service broadcasters up to and including
  31 December 2002 and held in their archives; protected by copyright or related rights; first
  published in a Member State or, absent publication, first broadcast in a Member State.
* Art. 1(3): never published nor broadcast works made publicly accessible with consent, where it
  is reasonable to assume no opposition; Member State option to limit this to works deposited
  before 29 October 2014.
* Art. 1(4): embedded works (in particular stand-alone photographs and images are covered only
  when embedded in a covered work; Art. 10 and recital 11).
* Art. 2: orphan work (no rightholder identified and located after a diligent search carried
  out and recorded) and partially orphan works (Art. 2(2): usable if every identified and
  located rightholder has authorised reproduction and making available).
* Art. 3: diligent search in good faith before use, consulting the Annex sources and those set by
  the Member State, in the Member State fixed by Art. 3(3), plus foreign sources where there is
  evidence (Art. 3(4)), and recorded (Art. 3(5)); the Annex lists, per category.
* Art. 4: mutual recognition: lawfulness does not depend on the Member State of use.
* Art. 5: a rightholder may end the orphan status at any time, for his rights.
* Art. 6(1): permitted acts (making available; reproduction for digitisation, making available,
  indexing, cataloguing, preservation or restoration); Art. 6(2): public-interest aim and
  revenues capped at the costs of digitisation and making available; Art. 6(3): attribution of
  identified authors and rightholders; Art. 6(5): fair compensation for past uses to a
  rightholder who ends the status, at the level set by the law of the Member State where the
  using organisation is established.
* Art. 8: application to works protected on or after 29 October 2014, without prejudice to acts
  concluded and rights acquired before that date; Art. 9 transposition date; Art. 10 review
  dates.

## Assumptions

* Evaluative findings (good faith, public-interest aim, reasonableness of assuming no
  opposition, protection by copyright) are Boolean inputs.
* Member States are ISO 3166-1 alpha-2 codes (Greece as `GR`).
* The Member State sources of Art. 3(2), the Art. 1(3) option and the compensation tariff of
  Art. 6(5) are national parameters (`NationalLaw`). The tariff maps the number of uses made
  before the end of orphan status to an amount in whole euros; the Directive sets no amount
  (recital 18 lists factors only).
* Art. 3(3): the second subparagraph (works under Art. 1(3)) takes precedence; then the
  producer rule for cinematographic or audiovisual works (not phonograms) whose producer is
  established in a Member State; then the Member State of first publication, else of first
  broadcast.
* A use made on the day the rightholder ends the status is no longer under the Directive; the
  compensable uses are those made strictly before that day.
* "Other writings" have no Annex minimum list; only the national sources apply to them.
* A search may be relied on by any beneficiary (Art. 4 and the single EUIPO database of
  Art. 3(6), recital 15: the search is carried out once, in the Member State of Art. 3(3)).
-/

namespace EuLaw.Copyright.OrphanWorks

open EuLaw.Time

/-! ## Member States and key dates -/

/-- A country, as an ISO 3166-1 alpha-2 code. -/
abbrev Country := String

/-- The 27 Member States. -/
def memberStates : List Country :=
  ["AT", "BE", "BG", "HR", "CY", "CZ", "DK", "EE", "FI", "FR", "DE", "GR", "HU", "IE", "IT",
   "LV", "LT", "LU", "MT", "NL", "PL", "PT", "RO", "SK", "SI", "ES", "SE"]

/-- Membership of the Union. -/
def isMemberState (c : Country) : Bool := memberStates.contains c

/-- Art. 8(1) and 9(1): date of application and transposition deadline, 29 October 2014. -/
def applicationDate : Date := ⟨2014, 10, 29⟩

/-- Art. 1(2)(c): last production day for public-service broadcaster works, 31 December 2002. -/
def broadcasterCutoff : Date := ⟨2002, 12, 31⟩

/-- Art. 1(3): the optional deposit cut-off, deposits before 29 October 2014. -/
def depositCutoff : Date := ⟨2014, 10, 29⟩

/-- Art. 10: the first review report was due on 29 October 2015 and annually after that; the
    `n`-th annual report (n = 0 for the first) is due on 29 October of year 2015 + n. -/
def reviewReportDue (n : Nat) : Date := ⟨2015 + n, 10, 29⟩

/-- The Commission report on the application of the Directive, 9 December 2022. -/
def applicationReportDate : Date := ⟨2022, 12, 9⟩

/-! ## Beneficiaries (Art. 1(1)) -/

/-- The kinds of organisation of Art. 1(1). -/
inductive OrgKind where
  | library
  | educational
  | museum
  | archive
  | heritageInstitution
  | publicServiceBroadcaster
  deriving DecidableEq, Repr

/-- An organisation that wants to use a work. -/
structure Organisation where
  kind : OrgKind
  /-- Required for libraries, educational establishments and museums. -/
  publiclyAccessible : Bool := true
  establishedIn : Country
  deriving DecidableEq, Repr

/-- Art. 1(1): a beneficiary organisation. Libraries, educational establishments and museums
    must be publicly accessible; all must be established in a Member State. -/
def isBeneficiary (o : Organisation) : Bool :=
  isMemberState o.establishedIn &&
    match o.kind with
    | .library | .educational | .museum => o.publiclyAccessible
    | _ => true

/-! ## Works (Art. 1(2) to (4)) -/

/-- Categories of works and phonograms. -/
inductive Category where
  /-- Books (Art. 1(2)(a); Annex point 1). -/
  | book
  /-- Newspapers, magazines, journals and periodicals (Annex point 2). -/
  | periodical
  /-- Other writings (Art. 1(2)(a)). -/
  | otherWriting
  /-- Cinematographic or audiovisual works (Art. 1(2)(b), (c)). -/
  | cinematographic
  /-- Phonograms (Art. 1(2)(b), (c)). -/
  | phonogram
  /-- Photographs and other images (visual works, Annex point 3): covered only when embedded. -/
  | visual
  deriving DecidableEq, Repr

/-- Audiovisual works and phonograms. -/
def Category.isAudiovisual : Category → Bool
  | .cinematographic | .phonogram => true
  | _ => false

/-- Art. 1(3): a work never published nor broadcast, made publicly accessible with consent. -/
structure ConsentAccess where
  /-- Member State where the organisation that made it accessible is established. -/
  organisationState : Country
  /-- Date of deposit with that organisation. -/
  depositedOn : Date
  /-- It is reasonable to assume that the rightholders would not oppose the uses of Art. 6. -/
  noOppositionReasonable : Bool
  deriving DecidableEq, Repr

/-- A work or phonogram, as relevant to the Directive. -/
structure Work where
  category : Category
  /-- Embedded or incorporated in, or an integral part of, a covered work (Art. 1(4)). -/
  embedded : Bool := false
  /-- Protected by copyright or related rights (on or after 29 October 2014, Art. 8(1)). -/
  isProtected : Bool := true
  firstPublishedIn : Option Country := none
  firstBroadcastIn : Option Country := none
  /-- Headquarters or habitual residence of the producer (cinematographic works). -/
  producerSeat : Option Country := none
  /-- Date of production, for works produced by the public-service broadcaster holding them. -/
  broadcasterProduction : Option Date := none
  consentAccess : Option ConsentAccess := none
  /-- Picture agencies are applicable sources (Annex point 3(c), "where applicable"). -/
  pictureAgenciesApplicable : Bool := false
  deriving DecidableEq, Repr

/-! ## Sources for the diligent search (Art. 3(2), Annex) -/

/-- Sources of information on rightholders. -/
inductive Source where
  | legalDeposit
  | libraryCataloguesAuthorityFiles
  | publishersAuthorsAssociations
  /-- WATCH, ISBN and books in print. -/
  | watchIsbnBooksInPrint
  /-- Collecting societies, including reproduction rights organisations. -/
  | collectingSocieties
  /-- VIAF and ARROW. -/
  | viafArrow
  | issn
  | libraryIndexesCatalogues
  | publishersAuthorsJournalistsAssociations
  | visualArtsCollectingSocieties
  | pictureAgencies
  | producersAssociations
  | heritageAndNationalLibraryDatabases
  /-- ISAN, ISWC, ISRC. -/
  | identifierDatabases
  /-- Collecting societies of authors, performers, phonogram and audiovisual producers. -/
  | avCollectingSocieties
  | packagingCredits
  | otherRightholderAssociations
  /-- A source added by a Member State (Art. 3(2)). -/
  | national (id : Nat)
  /-- Sources available in another country (Art. 3(4)). -/
  | foreign (c : Country)
  deriving DecidableEq, Repr

/-- Annex point 1: published books. -/
def bookSources : List Source :=
  [.legalDeposit, .libraryCataloguesAuthorityFiles, .publishersAuthorsAssociations,
   .watchIsbnBooksInPrint, .collectingSocieties, .viafArrow]

/-- Annex point 2: newspapers, magazines, journals and periodicals. -/
def periodicalSources : List Source :=
  [.issn, .libraryIndexesCatalogues, .legalDeposit, .publishersAuthorsJournalistsAssociations,
   .collectingSocieties]

/-- Annex point 3: visual works contained in other works: the sources of points 1 and 2, visual
    arts collecting societies, and picture agencies where applicable. -/
def visualSources (pictureAgencies : Bool) : List Source :=
  bookSources ++ periodicalSources ++ [.visualArtsCollectingSocieties] ++
    (if pictureAgencies then [.pictureAgencies] else [])

/-- Annex point 4: audiovisual works and phonograms. -/
def audiovisualSources : List Source :=
  [.legalDeposit, .producersAssociations, .heritageAndNationalLibraryDatabases,
   .identifierDatabases, .avCollectingSocieties, .packagingCredits, .otherRightholderAssociations]

/-- The Annex minimum for a work. -/
def annexSources (w : Work) : List Source :=
  match w.category with
  | .book => bookSources
  | .periodical => periodicalSources
  | .otherWriting => []
  | .visual => visualSources w.pictureAgenciesApplicable
  | .cinematographic | .phonogram => audiovisualSources

/-! ## National choices -/

/-- What the Directive leaves to the Member States. -/
structure NationalLaw where
  /-- Art. 3(2): additional sources set by each Member State, per category. -/
  sources : Country → Category → List Source := fun _ _ => []
  /-- Art. 1(3), second sentence: limitation to works deposited before 29 October 2014. -/
  limitsUnpublishedToEarlierDeposits : Country → Bool := fun _ => false
  /-- Art. 6(5): compensation (euros) for a number of uses, by the Member State of the user. -/
  tariff : Country → Nat → Nat := fun _ _ => 0

/-! ## Scope (Art. 1) -/

/-- Art. 1(2) last subparagraph and Art. 1(3): first published in a Member State, or absent
    publication first broadcast in a Member State, or (never published nor broadcast) made
    publicly accessible with consent where no opposition is to be expected, within the optional
    deposit cut-off of the Member State of the organisation that made it accessible. -/
def originCovered (law : NationalLaw) (w : Work) : Bool :=
  match w.firstPublishedIn with
  | some c => isMemberState c
  | none =>
    match w.firstBroadcastIn with
    | some c => isMemberState c
    | none =>
      match w.consentAccess with
      | none => false
      | some ca =>
        isMemberState ca.organisationState && ca.noOppositionReasonable &&
          (!law.limitsUnpublishedToEarlierDeposits ca.organisationState ||
            decide (ca.depositedOn < depositCutoff))

/-- Art. 1(2) and (4): the holding organisation and the category match. Public-service
    broadcasters may use only audiovisual works and phonograms they produced up to and including
    31 December 2002 (and works embedded in them); the other beneficiaries may use works of every
    category in their collections, images only when embedded. -/
def collectionCovered (o : Organisation) (w : Work) : Bool :=
  match o.kind with
  | .publicServiceBroadcaster =>
    (w.category.isAudiovisual || w.embedded) &&
      match w.broadcasterProduction with
      | some d => decide (d ≤ broadcasterCutoff)
      | none => false
  | _ =>
    match w.category with
    | .visual => w.embedded
    | _ => true

/-- Art. 1: the work, held by the organisation, is within the scope of the Directive. -/
def inScope (law : NationalLaw) (o : Organisation) (w : Work) : Bool :=
  isBeneficiary o && w.isProtected && collectionCovered o w && originCovered law w

/-! ## Diligent search (Art. 3) -/

/-- Art. 3(3): the Member State where the diligent search must be carried out. -/
def searchState (w : Work) : Option Country :=
  match w.firstPublishedIn, w.firstBroadcastIn, w.consentAccess with
  | none, none, some ca => some ca.organisationState
  | pub, brd, _ =>
    match w.category, w.producerSeat with
    | .cinematographic, some p =>
      if isMemberState p then some p else (match pub with | some c => some c | none => brd)
    | _, _ => match pub with | some c => some c | none => brd

/-- A diligent search as carried out and recorded. -/
structure DiligentSearch where
  /-- Member State where it was carried out. -/
  state : Country
  date : Date
  goodFaith : Bool
  consulted : List Source
  /-- Recorded (Art. 2(1), 3(5)). -/
  recorded : Bool
  /-- Countries where there is evidence that relevant information is to be found (Art. 3(4)). -/
  evidenceAbroad : List Country := []
  deriving DecidableEq, Repr

/-- Art. 3(1), (2) and (4): the sources that must be consulted. -/
def requiredSources (law : NationalLaw) (w : Work) (s : DiligentSearch) : List Source :=
  annexSources w ++ law.sources s.state w.category ++ s.evidenceAbroad.map .foreign

/-- Art. 3: the search is in good faith, recorded, carried out in the right Member State and
    consulted every required source. -/
def searchValid (law : NationalLaw) (w : Work) (s : DiligentSearch) : Bool :=
  s.goodFaith && s.recorded && searchState w == some s.state &&
    (requiredSources law w s).all s.consulted.contains

/-! ## Rightholders and orphan status (Arts. 2 and 5) -/

/-- A rightholder in the work, after the diligent search. -/
structure Rightholder where
  identified : Bool
  located : Bool
  /-- Has authorised the reproduction and making available (Art. 2(2)). -/
  authorised : Bool := false
  /-- Date on which he put an end to the orphan status (Art. 5). -/
  endedOn : Option Date := none
  deriving DecidableEq, Repr

/-- The rightholder ended the orphan status on or before `t`. -/
def Rightholder.ended (r : Rightholder) (t : Date) : Bool :=
  match r.endedOn with
  | some d => decide (d ≤ t)
  | none => false

/-- At `t`, the rightholder is not identified and located and has not come forward. -/
def Rightholder.missing (r : Rightholder) (t : Date) : Bool :=
  !((r.identified && r.located) || r.ended t)

/-- The orphan status of a work at a date. -/
inductive Status where
  /-- No valid diligent search: the status is not established. -/
  | notEstablished
  /-- Art. 2(1): no rightholder identified and located. -/
  | orphan
  /-- Art. 2(2): some rightholders identified and located, others not. -/
  | partiallyOrphan
  /-- Every rightholder identified and located (or the status ended, Art. 5). -/
  | notOrphan
  deriving DecidableEq, Repr

/-- Orphan status of a work at `t`, given whether the diligent search is valid. -/
def status (searchOk : Bool) (rs : List Rightholder) (t : Date) : Status :=
  if !searchOk then .notEstablished
  else if rs.all (·.missing t) then .orphan
  else if rs.any (·.missing t) then .partiallyOrphan
  else .notOrphan

/-- Arts. 2 and 5: at `t` the work may be used under the Directive: at least one rightholder is
    missing, and every other rightholder (identified and located, or who has come forward) has
    authorised the use. -/
def usableAt (rs : List Rightholder) (t : Date) : Bool :=
  rs.any (·.missing t) && rs.all (fun r => r.missing t || r.authorised)

/-! ## Permitted uses (Art. 6) -/

/-- Purposes of reproduction. -/
inductive Purpose where
  | digitisation
  | makingAvailable
  | indexing
  | cataloguing
  | preservation
  | restoration
  | other
  deriving DecidableEq, Repr

/-- Acts of use. -/
inductive Act where
  /-- Making available to the public (Art. 3 of Directive 2001/29/EC). -/
  | makingAvailable
  /-- Reproduction (Art. 2 of Directive 2001/29/EC) for a purpose. -/
  | reproduction (p : Purpose)
  /-- Distribution of copies (Art. 4 of Directive 2001/29/EC). -/
  | distribution
  /-- Other communication to the public, such as broadcasting. -/
  | otherCommunication
  /-- Adaptation or translation. -/
  | adaptation
  deriving DecidableEq, Repr

/-- Art. 6(1): the acts covered by the exception. -/
def permittedAct : Act → Bool
  | .makingAvailable => true
  | .reproduction p => p != .other
  | _ => false

/-- A use of the work by an organisation. -/
structure Use where
  act : Act
  date : Date
  /-- Art. 6(2): to achieve aims related to its public-interest missions. -/
  publicInterestAim : Bool := true
  /-- Revenues generated in the course of such uses (euros). -/
  revenue : Nat := 0
  /-- Costs of digitising orphan works and making them available (euros). -/
  digitisationCosts : Nat := 0
  /-- Art. 6(3): the names of identified authors and rightholders are indicated. -/
  attribution : Bool := true
  /-- The work is contained in the organisation's collection (Art. 6(1)). -/
  inCollection : Bool := true
  deriving DecidableEq, Repr

/-- Art. 6(2) and (3): conditions on the manner of use. -/
def useConditionsMet (rs : List Rightholder) (u : Use) : Bool :=
  permittedAct u.act && u.publicInterestAim && u.inCollection &&
    decide (u.revenue ≤ u.digitisationCosts) &&
    (!rs.any (·.identified) || u.attribution)

/-- The use is lawful under the Directive: scope, a valid diligent search before the use, on or
    after the date of application (Art. 8), orphan or partially orphan status at the time of use
    with the required authorisations, and the conditions of Art. 6. -/
def lawfulUse (law : NationalLaw) (o : Organisation) (w : Work) (s : DiligentSearch)
    (rs : List Rightholder) (u : Use) : Bool :=
  inScope law o w && searchValid law w s && decide (s.date ≤ u.date) &&
    decide (applicationDate ≤ u.date) && usableAt rs u.date && useConditionsMet rs u

/-- Art. 4: lawfulness in a given Member State of use. -/
def lawfulUseIn (law : NationalLaw) (o : Organisation) (w : Work) (s : DiligentSearch)
    (rs : List Rightholder) (u : Use) (c : Country) : Bool :=
  isMemberState c && lawfulUse law o w s rs u

/-! ## Fair compensation (Art. 6(5)) -/

/-- Uses made before the rightholder ended the orphan status (dates of lawful uses). -/
def compensableUses (r : Rightholder) (useDates : List Date) : Nat :=
  match r.endedOn with
  | none => 0
  | some d => (useDates.filter (fun t => decide (t < d))).length

/-- Art. 6(5): fair compensation due to a rightholder who ended the status, at the level set by
    the law of the Member State where the using organisation is established. -/
def compensation (law : NationalLaw) (o : Organisation) (r : Rightholder)
    (useDates : List Date) : Nat :=
  if compensableUses r useDates = 0 then 0
  else law.tariff o.establishedIn (compensableUses r useDates)

/-! ## Context: out-of-commerce works (Directive (EU) 2019/790, Art. 10(1)) -/

/-- Earliest use under the out-of-commerce route: six months after the information is published
    on the EUIPO portal. Context only. -/
def earliestOutOfCommerceUse (portalNotice : Date) : Date := portalNotice.addMonths 6

/-! ## Theorems -/

/-- Art. 1(1): an organisation established outside the Union is never a beneficiary. -/
theorem not_beneficiary_outside_union (o : Organisation)
    (h : isMemberState o.establishedIn = false) : isBeneficiary o = false := by
  simp [isBeneficiary, h]

/-- Art. 1(2): a work first published in a third country is out of scope, whatever its later
    history and whoever holds it. -/
theorem third_country_publication_out_of_scope (law : NationalLaw) (o : Organisation) (w : Work)
    (c : Country) (hp : w.firstPublishedIn = some c) (hc : isMemberState c = false) :
    inScope law o w = false := by
  simp [inScope, originCovered, hp, hc]

/-- Art. 1(2)(c): a public-service broadcaster cannot use under the Directive a production made
    after 31 December 2002. -/
theorem broadcaster_late_production_out_of_scope (law : NationalLaw) (o : Organisation)
    (w : Work) (d : Date) (hk : o.kind = .publicServiceBroadcaster)
    (hd : w.broadcasterProduction = some d) (hlate : broadcasterCutoff < d) :
    inScope law o w = false := by
  have : ¬ d ≤ broadcasterCutoff := by
    show ¬ d.toDays ≤ broadcasterCutoff.toDays
    exact Nat.not_le.mpr hlate
  simp [inScope, collectionCovered, hk, hd, this]

/-- Art. 1(2)(c): a public-service broadcaster may not use works it did not produce (for example
    a film bought in), even if held in its archives. -/
theorem broadcaster_needs_own_production (law : NationalLaw) (o : Organisation) (w : Work)
    (hk : o.kind = .publicServiceBroadcaster) (hn : w.broadcasterProduction = none) :
    inScope law o w = false := by
  simp [inScope, collectionCovered, hk, hn]

/-- Art. 1(4) and Art. 10: a stand-alone photograph or image is outside the Directive. -/
theorem standalone_image_out_of_scope (law : NationalLaw) (o : Organisation) (w : Work)
    (hc : w.category = .visual) (he : w.embedded = false) : inScope law o w = false := by
  cases hk : o.kind <;>
    simp [inScope, collectionCovered, hk, hc, he, Category.isAudiovisual]

/-- Art. 3(3): for a cinematographic work whose producer is established in a Member State, the
    search is carried out there, not in the Member State of first publication. -/
theorem search_state_producer (w : Work) (p c : Country) (hc : w.category = .cinematographic)
    (hp : w.producerSeat = some p) (hm : isMemberState p = true)
    (hpub : w.firstPublishedIn = some c) : searchState w = some p := by
  simp [searchState, hc, hp, hm, hpub]

/-- Art. 3(3): for a published book, the search is carried out in the Member State of first
    publication. -/
theorem search_state_book (w : Work) (c : Country) (hc : w.category = .book)
    (hpub : w.firstPublishedIn = some c) : searchState w = some c := by
  simp [searchState, hc, hpub]

/-- Art. 3(3): a search carried out in another Member State than the one fixed by Art. 3(3) is
    not a valid diligent search. -/
theorem search_wrong_state_invalid (law : NationalLaw) (w : Work) (s : DiligentSearch)
    (h : searchState w ≠ some s.state) : searchValid law w s = false := by
  have : (searchState w == some s.state) = false := by simpa using h
  simp [searchValid, this]

/-- Art. 3(2): the Annex is a minimum: a search that skipped an Annex source for the category is
    not valid, whatever the national list. -/
theorem missing_annex_source_invalid (law : NationalLaw) (w : Work) (s : DiligentSearch)
    (src : Source) (hin : src ∈ annexSources w) (hno : s.consulted.contains src = false) :
    searchValid law w s = false := by
  have : (requiredSources law w s).all s.consulted.contains = false := by
    rw [List.all_eq_false]
    exact ⟨src, by simp [requiredSources, hin], by simpa using hno⟩
  simp [searchValid, this]

/-- Art. 3(4): where there is evidence that information is to be found in another country, a
    search that did not consult the sources there is not valid. -/
theorem missing_foreign_source_invalid (law : NationalLaw) (w : Work) (s : DiligentSearch)
    (c : Country) (hin : c ∈ s.evidenceAbroad)
    (hno : s.consulted.contains (.foreign c) = false) : searchValid law w s = false := by
  have : (requiredSources law w s).all s.consulted.contains = false := by
    rw [List.all_eq_false]
    exact ⟨.foreign c, by simp [requiredSources]; exact Or.inr (Or.inr hin), by simpa using hno⟩
  simp [searchValid, this]

/-- Consulting more sources never invalidates a diligent search. -/
theorem searchValid_mono (law : NationalLaw) (w : Work) (s : DiligentSearch) (more : List Source)
    (h : searchValid law w s = true) :
    searchValid law w { s with consulted := s.consulted ++ more } = true := by
  simp only [searchValid, requiredSources, Bool.and_eq_true, List.all_eq_true,
    List.contains_iff_mem, List.mem_append] at h ⊢
  exact ⟨h.1, fun x hx => Or.inl (h.2 x hx)⟩

/-- Ending the status is monotone in time: once ended, it stays ended. -/
theorem ended_mono (r : Rightholder) {t₁ t₂ : Date} (h : t₁ ≤ t₂) (h₁ : r.ended t₁ = true) :
    r.ended t₂ = true := by
  unfold Rightholder.ended at *
  cases he : r.endedOn with
  | none => simp [he] at h₁
  | some d =>
    simp [he] at h₁ ⊢
    exact Nat.le_trans h₁ h

/-- A rightholder missing at a later date was missing earlier. -/
theorem missing_antitone (r : Rightholder) {t₁ t₂ : Date} (h : t₁ ≤ t₂)
    (h₂ : r.missing t₂ = true) : r.missing t₁ = true := by
  unfold Rightholder.missing at *
  cases he : r.ended t₁
  · simp_all
  · have := ended_mono r h he
    simp_all

/-- Art. 5: orphan status can only recede. If a work may be used under the Directive at some
    date, it could be used at every earlier date (with the same authorisations). -/
theorem usableAt_antitone (rs : List Rightholder) {t₁ t₂ : Date} (h : t₁ ≤ t₂)
    (hu : usableAt rs t₂ = true) : usableAt rs t₁ = true := by
  simp only [usableAt, Bool.and_eq_true, List.any_eq_true, List.all_eq_true,
    Bool.or_eq_true] at hu ⊢
  obtain ⟨⟨r, hr, hm⟩, hall⟩ := hu
  refine ⟨⟨r, hr, missing_antitone r h hm⟩, fun x hx => ?_⟩
  cases hx₁ : x.missing t₁
  · rcases hall x hx with hm₂ | ha
    · rw [missing_antitone x h hm₂] at hx₁; cases hx₁
    · exact Or.inr ha
  · exact Or.inl rfl

/-- Art. 2(1): a work none of whose rightholders is identified and located (and none came
    forward) may be used: no authorisation is needed. -/
theorem orphan_usable (rs : List Rightholder) (t : Date) (hne : rs ≠ [])
    (hall : ∀ r ∈ rs, r.missing t = true) : usableAt rs t = true := by
  obtain ⟨r, rest, rfl⟩ : ∃ r rest, rs = r :: rest := by
    cases rs with
    | nil => exact absurd rfl hne
    | cons r rest => exact ⟨r, rest, rfl⟩
  simp only [usableAt, Bool.and_eq_true, List.any_eq_true, List.all_eq_true, Bool.or_eq_true]
  exact ⟨⟨r, List.mem_cons_self .., hall r (List.mem_cons_self ..)⟩,
    fun x hx => Or.inl (hall x hx)⟩

/-- Art. 2(2): an identified and located rightholder who has not authorised blocks the use of a
    partially orphan work. -/
theorem unauthorised_known_rightholder_blocks (rs : List Rightholder) (t : Date) (r : Rightholder)
    (hr : r ∈ rs) (hid : r.identified = true) (hloc : r.located = true)
    (ha : r.authorised = false) : usableAt rs t = false := by
  have : rs.all (fun r => r.missing t || r.authorised) = false := by
    rw [List.all_eq_false]
    exact ⟨r, hr, by simp [Rightholder.missing, hid, hloc, ha]⟩
  simp [usableAt, this]

/-- Art. 5: when every rightholder has ended the orphan status, the Directive no longer allows
    the use; the organisation needs a licence. -/
theorem all_ended_not_usable (rs : List Rightholder) (t : Date)
    (h : ∀ r ∈ rs, r.ended t = true) : usableAt rs t = false := by
  have : rs.any (·.missing t) = false := by
    rw [List.any_eq_false]
    intro r hr
    simp [Rightholder.missing, h r hr]
  simp [usableAt, this]

/-- Art. 5: the orphan status can be ended at any time; the status is then never `orphan`. -/
theorem ended_not_orphan (ok : Bool) (rs : List Rightholder) (t : Date) (r : Rightholder)
    (hr : r ∈ rs) (he : r.ended t = true) : status ok rs t ≠ .orphan := by
  have : rs.all (·.missing t) = false := by
    rw [List.all_eq_false]
    exact ⟨r, hr, by simp [Rightholder.missing, he]⟩
  unfold status
  cases ok <;> simp [this] <;> split <;> simp

/-- Art. 6(1): distribution of copies is never permitted under the exception. -/
theorem distribution_not_permitted : permittedAct .distribution = false := rfl

/-- Art. 6(1)(b): reproduction is permitted exactly for the six listed purposes. -/
theorem reproduction_permitted_iff (p : Purpose) :
    permittedAct (.reproduction p) = true ↔ p ≠ .other := by
  cases p <;> simp [permittedAct]

/-- Art. 6(2): a lawful use never generates revenues above the costs of digitisation and making
    available; in particular no profit can be made. -/
theorem lawful_revenue_le_costs (law : NationalLaw) (o : Organisation) (w : Work)
    (s : DiligentSearch) (rs : List Rightholder) (u : Use)
    (h : lawfulUse law o w s rs u = true) : u.revenue ≤ u.digitisationCosts := by
  simp only [lawfulUse, useConditionsMet, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2.1.2

/-- Art. 3(1): the diligent search must precede the use. -/
theorem lawful_search_before_use (law : NationalLaw) (o : Organisation) (w : Work)
    (s : DiligentSearch) (rs : List Rightholder) (u : Use)
    (h : lawfulUse law o w s rs u = true) : s.date ≤ u.date := by
  simp only [lawfulUse, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1.2

/-- Art. 8: no use before 29 October 2014 is lawful under the Directive. -/
theorem lawful_after_application (law : NationalLaw) (o : Organisation) (w : Work)
    (s : DiligentSearch) (rs : List Rightholder) (u : Use)
    (h : lawfulUse law o w s rs u = true) : applicationDate ≤ u.date := by
  simp only [lawfulUse, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.2

/-- Art. 4 (mutual recognition): a use lawful in one Member State is lawful in every Member
    State; the status established in the Member State of the search holds everywhere. -/
theorem mutual_recognition (law : NationalLaw) (o : Organisation) (w : Work) (s : DiligentSearch)
    (rs : List Rightholder) (u : Use) (c₁ c₂ : Country) (h₂ : isMemberState c₂ = true)
    (h : lawfulUseIn law o w s rs u c₁ = true) : lawfulUseIn law o w s rs u c₂ = true := by
  simp only [lawfulUseIn, Bool.and_eq_true] at h ⊢
  exact ⟨h₂, h.2⟩

/-- Art. 6(5): no compensation is due to a rightholder who has not ended the orphan status. -/
theorem no_compensation_without_end (law : NationalLaw) (o : Organisation) (r : Rightholder)
    (ds : List Date) (h : r.endedOn = none) : compensation law o r ds = 0 := by
  simp [compensation, compensableUses, h]

/-- Art. 6(5): the level of compensation is governed by the law of the Member State where the
    using organisation is established, whatever its kind or the place of the search or use. -/
theorem compensation_law_of_establishment (law : NationalLaw) (o₁ o₂ : Organisation)
    (r : Rightholder) (ds : List Date) (h : o₁.establishedIn = o₂.establishedIn) :
    compensation law o₁ r ds = compensation law o₂ r ds := by
  simp [compensation, h]

/-- Only past uses are compensated: their number never exceeds the number of uses. -/
theorem compensableUses_le (r : Rightholder) (ds : List Date) :
    compensableUses r ds ≤ ds.length := by
  unfold compensableUses
  cases r.endedOn with
  | none => exact Nat.zero_le _
  | some d => exact List.length_filter_le _ _

/-- The later the rightholder comes forward, the more uses are compensable. -/
theorem compensableUses_mono (r : Rightholder) (ds : List Date) (d₁ d₂ : Date)
    (h : d₁ ≤ d₂) (h₁ : r.endedOn = some d₁) :
    compensableUses r ds ≤ compensableUses { r with endedOn := some d₂ } ds := by
  simp only [compensableUses, h₁]
  induction ds with
  | nil => exact Nat.le_refl _
  | cons t ts ih =>
    by_cases ht : t < d₁
    · have ht₂ : t < d₂ := Nat.lt_of_lt_of_le ht h
      simp [ht, ht₂]
      exact ih
    · by_cases ht₂ : t < d₂
      · simp [ht, ht₂]
        exact Nat.le_succ_of_le ih
      · simp [ht, ht₂]
        exact ih

/-! ## Arts. 7, 11 and 12 -/

/-- Art. 7: the provisions to which the Directive is without prejudice. -/
inductive Art7Unaffected where
  | patentRights | tradeMarks | designRights | utilityModels | semiconductorTopographies
  | typeFaces | conditionalAccess | cableAccessOfBroadcasting | nationalTreasures
  | legalDeposit | restrictivePracticesAndUnfairCompetition | tradeSecrets | security
  | confidentiality | dataProtectionAndPrivacy | accessToPublicDocuments | lawOfContract
  | pressFreedomAndFreedomOfExpression
  deriving DecidableEq, Repr

/-- Art. 7: the eighteen fields listed ("in particular"; the list is not exhaustive). -/
def art7Listed : List Art7Unaffected :=
  [.patentRights, .tradeMarks, .designRights, .utilityModels, .semiconductorTopographies,
   .typeFaces, .conditionalAccess, .cableAccessOfBroadcasting, .nationalTreasures,
   .legalDeposit, .restrictivePracticesAndUnfairCompetition, .tradeSecrets, .security,
   .confidentiality, .dataProtectionAndPrivacy, .accessToPublicDocuments, .lawOfContract,
   .pressFreedomAndFreedomOfExpression]

/-- Art. 7: eighteen fields. -/
theorem art7_count : art7Listed.length = 18 := rfl

/-- Art. 11: entry into force on the day following publication in the Official Journal. -/
def art11EntryIntoForce (published : Date) : Date := published.addDays 1

/-- Art. 12: the Directive is addressed to the Member States; persons are bound only through the
    national measures. -/
def art12Addressees : List String := ["Member States"]

end EuLaw.Copyright.OrphanWorks
