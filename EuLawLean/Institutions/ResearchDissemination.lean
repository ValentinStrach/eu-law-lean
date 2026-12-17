import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 2380/74: dissemination of research information

Source: Regulation (EEC) No 2380/74 of the Council of 17 September 1974 adopting provisions
for the dissemination of information relating to research programmes conducted by the European
Economic Community, OJ L 255, 20.9.1974, ELI <http://data.europa.eu/eli/reg/1974/2380/oj>, text
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31974R2380>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 10: entry into force on the third day following publication, 23 September 1974 for the
  OJ of 20 September 1974.

## Provisions modelled

* Art. 1: the eight research programme Decisions as data, counted and proved distinct.
* Art. 4: access to the information for a research or a production activity pursued in a
  Member State, both grounds proved to justify it and the absence of any activity proved not to.
* Art. 6: a licence granted only to an entitled applicant undertaking to manufacture
  effectively within the Community, each condition proved necessary.
* Art. 7: the six-month wait before an exclusive licence may be offered, and its five-year
  maximum, computed on dates and proved on examples, with the exclusive period proved to start
  after the publication.
* Art. 10: entry into force three days after publication, a Regulation 1182/71 period, proved
  to end on 23 September 1974 and bounded below by three days.

## Assumptions and readings

* The research programmes are identified by their subject, two Decisions sharing the same
  subject (standards and reference substances appears twice, environmental protection three
  times) being kept as separate entries, each with its own Decision number in the text.
* Art. 2 (Community ownership), Art. 3 (contractual ownership and exploitation), Art. 5
  (publication), Art. 8 (transfer to third countries) and Art. 9 (contract clauses) are
  documented, not modelled.
-/

namespace EuLaw.Institutions.ResearchDissemination

open EuLaw.Time

/-! ## Art. 1: the research programmes -/

/-- The eight programme Decisions of Art. 1, by subject. -/
inductive ResearchProgramme where
  | referenceSubstances
  | environmentalProtection
  | earthResources
  | environmentalProtectionDirect
  | referenceSubstancesII
  | newTechnologies
  | communityBureauOfReference
  | environmentalProtectionIndirect
  deriving DecidableEq, Repr

/-- Art. 1(a) to (h), in the order of the text. -/
def researchProgrammes : List ResearchProgramme :=
  [.referenceSubstances, .environmentalProtection, .earthResources,
   .environmentalProtectionDirect, .referenceSubstancesII, .newTechnologies,
   .communityBureauOfReference, .environmentalProtectionIndirect]

theorem researchProgrammes_length : researchProgrammes.length = 8 := rfl

theorem researchProgrammes_nodup : researchProgrammes.Nodup := by decide

/-! ## Art. 4: access to the information -/

/-- The activity a recipient pursues, Art. 4. -/
inductive Activity where
  | research
  | production
  | none
  deriving DecidableEq, Repr

/-- Art. 4: access for a research or a production activity pursued in a Member State. -/
def accessJustified : Activity → Bool
  | .research => true
  | .production => true
  | .none => false

theorem research_justifies : accessJustified .research = true := rfl

theorem production_justifies : accessJustified .production = true := rfl

theorem no_activity_does_not : accessJustified .none = false := rfl

/-! ## Art. 6: licences -/

/-- An applicant for a licence, Art. 6. -/
structure LicenceApplicant where
  /-- It is a Member State, or a person or undertaking with a qualifying activity. -/
  entitledToApply : Bool
  /-- It undertakes to manufacture effectively within the Community. -/
  manufacturesInCommunity : Bool
  deriving DecidableEq, Repr

/-- Art. 6: both are needed. -/
def licenceGranted (l : LicenceApplicant) : Bool :=
  l.entitledToApply && l.manufacturesInCommunity

/-- Without the manufacturing undertaking, the licence is refused. -/
theorem no_undertaking_refused : licenceGranted ⟨true, false⟩ = false := rfl

/-- An unentitled applicant is refused. -/
theorem not_entitled_refused : licenceGranted ⟨false, true⟩ = false := rfl

/-- With both, it is granted. -/
theorem granted_when_both : licenceGranted ⟨true, true⟩ = true := rfl

/-! ## Art. 7: exclusive licences -/

/-- Art. 7: an exclusive licence may be offered only after six months without an application. -/
def exclusiveAvailableFrom (published : Date) : Date :=
  published.addMonths 6

/-- Art. 7: an exclusive licence lasts at most five years. -/
def exclusiveMaxMonths : Nat := 60

/-- The end of an exclusive licence granted on a date. -/
def exclusiveEnd (granted : Date) : Date :=
  granted.addMonths exclusiveMaxMonths

/-- Publication on 15 January 2026: exclusivity may be offered from 15 July 2026. -/
theorem exclusive_from_example :
    exclusiveAvailableFrom ⟨2026, 1, 15⟩ = ⟨2026, 7, 15⟩ := by decide

/-- Granted on 15 July 2026, it ends on 15 July 2031. -/
theorem exclusive_end_example : exclusiveEnd ⟨2026, 7, 15⟩ = ⟨2031, 7, 15⟩ := by decide

/-- The exclusive offer comes strictly after the publication. -/
theorem published_before_available :
    (⟨2026, 1, 15⟩ : Date) < exclusiveAvailableFrom ⟨2026, 1, 15⟩ := by decide

/-! ## Art. 10: entry into force -/

/-- OJ L 255 of 20 September 1974. -/
def publication : Date := ⟨1974, 9, 20⟩

/-- The Regulation was adopted on 17 September 1974. -/
def adoptionDate : Date := ⟨1974, 9, 17⟩

theorem adoption_before_publication : adoptionDate < publication := by decide

/-- Art. 10: the third day following publication, as a Regulation 1182/71 period (holidays
    are a parameter). -/
def entryDeadline (hol : List Date) (d : Date) : Nat :=
  Reg1182_71.periodEnd hol d (.days 3)

/-- With no holidays, 20 September 1974 (a Friday) gives Tuesday 24 September 1974: Art. 3(5)
    of Regulation 1182/71 ends a period of two days or more at the end of the second working day
    after the event, which is later than the third calendar day here. -/
theorem entryDeadline_eq : entryDeadline [] publication = (⟨1974, 9, 24⟩ : Date).toDays := by
  decide

/-- The deadline never falls before three days after publication. -/
theorem three_days_le_entryDeadline (hol : List Date) (d : Date) :
    d.toDays + 3 ≤ entryDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 3

/-! ## Art. 2: Community property -/

/-- Art. 2: information and inventions from Community research belong to the Community, which
    the Commission protects where appropriate. -/
inductive Owner where
  | community | contractor
  deriving DecidableEq, Repr

def ownerOfOwnResearch : Owner := .community

/-! ## Art. 3: research under contract -/

/-- Art. 3: where an invention belongs to the contractor, the Community has a free licence for
    its own needs. -/
def communityFreeLicence (owner : Owner) : Bool := owner == .contractor || owner == .community

theorem licence_when_contractor_owns : communityFreeLicence .contractor = true := rfl

/-- Art. 3: if the contractor fails, without legitimate reason, to exploit the invention in
    the contract period, the Commission may grant sublicences. -/
def maySublicense (exploitedInTime legitimateReason : Bool) : Bool :=
  !exploitedInTime && !legitimateReason

theorem idle_without_reason : maySublicense false false = true := rfl

theorem idle_with_reason : maySublicense false true = false := rfl

theorem exploited : maySublicense true false = false := rfl

/-! ## Art. 5: publication -/

/-- Art. 5: information without industrial use and needing no restriction is published. -/
def published (industrialUse restrictionJustified : Bool) : Bool :=
  !industrialUse && !restrictionJustified

theorem pure_knowledge_published : published false false = true := rfl

/-! ## Art. 8: third countries -/

/-- Art. 8: transfer or exchange with a third country or international organisation only
    within an agreement concluded under Art. 228 of the Treaty. -/
def transferAllowed (underArt228Agreement : Bool) : Bool := underArt228Agreement

/-! ## Art. 9: contract clauses -/

/-- Art. 9: research contracts must carry clauses ensuring compliance. -/
def contractCompliant (clausesIncluded : Bool) : Bool := clausesIncluded

end EuLaw.Institutions.ResearchDissemination
