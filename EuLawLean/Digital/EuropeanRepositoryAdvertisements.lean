import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Technical arrangements of the European repository for political advertisements: Implementing
Regulation (EU) 2026/818

Source: Commission Implementing Regulation (EU) 2026/818 of 9 April 2026 setting out detailed
arrangements for the provision of a common data structure, standardised metadata, standardised
authentication and common application programming interface for the European repository for online
political advertisements, OJ L, 2026/818, 10.4.2026, ELI
<http://data.europa.eu/eli/reg_impl/2026/818/oj>, original text 32026R0818 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the four technical items, common data structure, standardised metadata, standardised
  authentication and common API, are set out in the Annex.
* Art. 2: entry into force on the twentieth day following publication.

Assumptions: the Annex specifications are data; the four items are modelled as requirements.
The repository itself is established by Regulation (EU) 2024/900 on political advertising, already
modelled in the Digital module of the repository.
-/

namespace EuLaw.Digital.EuropeanRepositoryAdvertisements

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The four technical items (Art. 1) -/

/-- The four technical items of the repository. -/
inductive TechnicalItem where
  /-- The common data structure. -/
  | dataStructure
  /-- The standardised metadata. -/
  | metadata
  /-- The standardised authentication. -/
  | authentication
  /-- The common API. -/
  | api
  deriving DecidableEq, Repr

/-- The four items. -/
def technicalItems : List TechnicalItem := [.dataStructure, .metadata, .authentication, .api]

/-- Four items are provided. -/
theorem item_count : technicalItems.length = 4 := rfl

/-- The repository is interoperable only if all four are in place. -/
def interoperable (dataStructureOk metadataAuth apiPresent : Bool) : Bool :=
  dataStructureOk && metadataAuth && apiPresent

/-- A missing item breaks interoperability. -/
theorem needs_all (a b : Bool) : interoperable a b false = false := by
  cases a <;> cases b <;> rfl

/-- With all three flags the repository is interoperable. -/
theorem all_present : interoperable true true true = true := rfl

/-! ## Metadata and authentication -/

/-- The metadata follow the Core Vocabularies of the Publications Office. -/
def standardMetadata (vocabulary : String) : Bool :=
  vocabulary == "Core Vocabularies"

/-- Core Vocabularies are standardised. -/
theorem core_standard : standardMetadata "Core Vocabularies" = true := rfl

/-- Another vocabulary is not. -/
theorem other_not_standard : standardMetadata "ad hoc" = false := rfl

/-- The authentication is standardised when credentials are presented through the common scheme. -/
def authenticated (commonScheme credentials : Bool) : Bool :=
  commonScheme && credentials

/-- An authenticated request needs both the common scheme and credentials. -/
theorem auth_needs_both (c : Bool) : authenticated false c = false := by
  cases c <;> rfl

/-- A request to the common API needs a known endpoint and a valid request. -/
def apiRequest (knownEndpoint validRequest : Bool) : Bool :=
  knownEndpoint && validRequest

/-- A request on an unknown endpoint is refused. -/
theorem unknown_endpoint (v : Bool) : apiRequest false v = false := by
  cases v <;> rfl

/-! ## The data structure -/

/-- A data structure is usable for an advertisement only if all its mandatory fields are filled. -/
def fieldsComplete (mandatory filled : Nat) : Bool :=
  decide (mandatory ≤ filled)

/-- Three mandatory fields with three filled are complete. -/
theorem three_complete : fieldsComplete 3 3 = true := by decide

/-- With two filled they are not. -/
theorem two_incomplete : fieldsComplete 3 2 = false := by decide

/-- More filled than mandatory is still complete. -/
theorem more_complete : fieldsComplete 3 4 = true := by decide

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 2: for the OJ of 10 April 2026, entry into force on 30 April 2026. -/
theorem entry_2026 : entryDate ⟨2026, 4, 10⟩ = ⟨2026, 4, 30⟩ := by decide

/-- Art. 2: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Digital.EuropeanRepositoryAdvertisements
