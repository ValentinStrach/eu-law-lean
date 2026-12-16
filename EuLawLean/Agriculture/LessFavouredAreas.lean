import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Community list of less-favoured farming areas (Italy): Council Directive 75/273/EEC

Source: Council Directive 75/273/EEC of 28 April 1975 concerning the Community list of
less-favoured farming areas within the meaning of Directive No 75/268/EEC (Italy),
OJ L 128, 19.5.1975, p. 72, ELI <http://data.europa.eu/eli/dir/1975/273/oj>, consolidated
version 01975L0273-19921120, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the areas of the Italian Republic in the Annex form part of the Community list
  of less-favoured farming areas within the meaning of Art. 3(3), (4) and (5) of
  Directive 75/268/EEC: three categories (hill areas, other less-favoured areas, areas
  affected by specific handicaps).
* Art. 2: the Member State concerned forwards to the Commission, by the end of 1975 at
  the latest, a detailed communication on the date from which the measures for the
  substantial improvement of the amenities will be effective.
* Art. 3: addressed to the Italian Republic, one Member State.

Assumptions: none. Not modelled: the immense Annex listing the Italian areas (over
300 000 characters of communes by province).
-/

namespace EuLaw.Agriculture.LessFavouredAreas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The three categories (Art. 1) -/

/-- The three categories of Directive 75/268 referred to: Art. 3(3), (4) and (5). -/
def categories : List String := ["Art. 3(3)", "Art. 3(4)", "Art. 3(5)"]

/-- Three categories. -/
theorem category_count : categories.length = 3 := rfl

/-- An area is less-favoured when it appears in the Annex. -/
def lessFavoured (inAnnex : Bool) : Bool := inAnnex

/-- A listed area is less-favoured. -/
theorem listed_less_favoured : lessFavoured true = true := rfl

/-- An unlisted one is not. -/
theorem unlisted_not : lessFavoured false = false := rfl

/-- Art. 1: each area falls under exactly one of the three categories, as a choice. -/
inductive AreaKind where
  /-- Hill areas, Art. 3(3). -/
  | hill
  /-- Other less-favoured areas, Art. 3(4). -/
  | other
  /-- Areas with specific handicaps, Art. 3(5). -/
  | specificHandicap
  deriving DecidableEq, Repr

/-- The category reference of each kind. -/
def categoryOf : AreaKind → String
  | .hill => "Art. 3(3)"
  | .other => "Art. 3(4)"
  | .specificHandicap => "Art. 3(5)"

/-- Every kind maps into the three categories. -/
theorem kinds_in_categories :
    [AreaKind.hill, .other, .specificHandicap].all (fun k => categories.contains (categoryOf k)) =
      true := by
  decide

/-! ## The communication (Art. 2) -/

/-- Art. 2: the communication deadline, the end of 1975. -/
def communicationDeadline : Date := ⟨1975, 12, 31⟩

/-- Whether a communication date is in time. -/
def communicatedBy (d : Date) : Bool := decide (d.toDays ≤ communicationDeadline.toDays)

/-- On the last day of 1975, in time. -/
theorem in_time : communicatedBy ⟨1975, 12, 31⟩ = true := by decide

/-- On 1 January 1976, late. -/
theorem late : communicatedBy ⟨1976, 1, 1⟩ = false := by decide

/-- The Directive was adopted on 28 April 1975, so the communication had eight months. -/
def adopted : Date := ⟨1975, 4, 28⟩

/-- The time between the adoption and the deadline is over 240 days. -/
theorem months_available : 240 < communicationDeadline.toDays - adopted.toDays := by decide

/-! ## The addressee (Art. 3) -/

/-- Art. 3: one Member State only. -/
def addressees : List String := ["Italian Republic"]

/-- One addressee, against the 27 Member States of today. -/
theorem single_addressee : addressees.length = 1 ∧ (1 : Nat) < 27 := by decide

end EuLaw.Agriculture.LessFavouredAreas
