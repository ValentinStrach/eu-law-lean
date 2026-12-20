import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Registration of geographical indications and designations of origin:
Commission Regulation (EC) No 1107/96

Source: Commission Regulation (EC) No 1107/96 of 12 June 1996 on the registration of
geographical indications and designations of origin under the procedure laid down in
Article 17 of Council Regulation (EEC) No 2081/92, OJ L 148, 21.6.1996, p. 1, ELI
<http://data.europa.eu/eli/reg/1996/1107/oj>, consolidated version of 20 November 2008
(`01996R1107-20081120`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the names of the Annex are registered as protected geographical indications
  (PGI) or protected designations of origin (PDO) under Art. 17 of Regulation 2081/92;
  names forwarded but not in the Annex remain protected at national level until a
  decision.
* Art. 1 (2003 accession act): three Czech beer names registered as PGI, without
  prejudice to existing beer trademarks or other rights.
* Art. 2: entry into force on the day of publication, 21 June 1996.

Assumptions: none. Not modelled: the Annex list of names, which keeps the act partial.
-/

namespace EuLaw.Agriculture.GeographicalIndications1996

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-!
## The two regimes
-/

/-- The two protected regimes.
    -/
inductive Regime where
  | pdo
  | pgi
  deriving DecidableEq, Repr

/-- Two regimes. -/
theorem regimes_count : [Regime.pdo, Regime.pgi].length = 2 := rfl

/-- They are distinct.
    -/
theorem regimes_distinct : Regime.pdo ≠ Regime.pgi := by decide

/-!
## Registration status (Art. 1)
-/

/-- The status of a forwarded name. -/
inductive Status where
  | registered
  | pending
  | notForwarded
  deriving DecidableEq, Repr

/-- A name in the Annex is registered; a forwarded one outside stays pending; otherwise it
    was not forwarded. -/
def statusOf (inAnnex forwarded : Bool) : Status :=
  if inAnnex then .registered else if forwarded then .pending else .notForwarded

/-- The registered case. -/
theorem registered_case : statusOf true false = .registered := rfl

/-- A forwarded, unlisted name is pending. -/
theorem pending_case : statusOf false true = .pending := rfl

/-- A name never forwarded has no protection under the Regulation. -/
theorem none_case : statusOf false false = .notForwarded := rfl

/-- Union-wide protection follows the registration only. -/
def unionProtected (s : Status) : Bool :=
  s = .registered

/-- National protection lasts while registered or pending. -/
def nationallyProtected (s : Status) : Bool :=
  s = .registered || s = .pending

/-- The registered name is protected at both levels. -/
theorem registered_both : unionProtected .registered = true ∧
    nationallyProtected .registered = true := by decide

/-- The pending name is protected nationally only.
    -/
theorem pending_national_only : unionProtected .pending = false ∧
    nationallyProtected .pending = true := by decide

/-- The never-forwarded name at neither level.
    -/
theorem none_nowhere : unionProtected .notForwarded = false ∧
    nationallyProtected .notForwarded = false := by decide

/-!
## Existing trademarks (Art. 1)
-/

/-- The registration does not affect existing beer trademarks.
    -/
def registrationAffectsMarks : Bool :=
  false

/-- It does not.
    -/
theorem marks_unaffected : registrationAffectsMarks = false := rfl

/-- A prior mark remains valid after the registration.
    -/
def markValid (priorMark : Bool) : Bool :=
  priorMark

/-- With a prior mark, still valid.
    -/
theorem mark_still_valid : markValid true = true := rfl

/-- Without one, nothing to preserve.
    -/
theorem no_mark : markValid false = false := rfl

/-!
## Entry into force (Art. 2)
-/

/-- Published on 21 June 1996 (OJ L 148).
    -/
def publishedOn : Date := ⟨1996, 6, 21⟩

/-- Art. 2: entry on the day of publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The entry date is the publication date.
    -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- For this Regulation, 21 June 1996.
    -/
theorem inForceOn_eq : entryOn publishedOn = ⟨1996, 6, 21⟩ := rfl

end EuLaw.Agriculture.GeographicalIndications1996
