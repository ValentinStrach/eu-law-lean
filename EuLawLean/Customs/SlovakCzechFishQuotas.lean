import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Autonomous tariff quotas for live fish from the Czech Republic and Slovakia:
Council Regulation (EC) No 965/97

Source: Council Regulation (EC) No 965/97 of 26 May 1997 opening and providing for the
management of autonomous Community tariff quotas for certain live fish originating in the
Slovak Republic and the Czech Republic, OJ L 141, 31.5.1997, p. 1, ELI
<http://data.europa.eu/eli/reg/1997/965/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the import duties on the Annex products originating in the Czech Republic and
  Slovakia are suspended at the levels and within the limits of the annual quotas.
* Art. 2: the Commission manages the quotas.
* Art. 3: a drawing follows the acceptance of a free-circulation declaration, in
  chronological order of the acceptance dates, to the extent of the balance; unused
  drawings are returned and a request above the balance is allocated pro rata.
* Art. 4: equal and continuous access for importers while the balance permits.
* Art. 5: close cooperation of the Member States and the Commission.
* Art. 6: entry into force on the seventh day following publication (31 May 1997, so
  7 June 1997) and application from 1 January 1997, so retroactively.

Assumptions: none. Not modelled: the Annex product table (a CELLAR table placeholder),
which keeps the act partial, and the pro-rata formula, which the Regulation does not
state.
-/

namespace EuLaw.Customs.SlovakCzechFishQuotas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Origin and quotas (Art. 1) -/

/-- The two beneficiary countries (Art. 1). -/
inductive Country where
  | czechRepublic
  | slovakia
  deriving DecidableEq, Repr

/-- Two countries. -/
theorem countries_count : [Country.czechRepublic, Country.slovakia].length = 2 := rfl

/-- They are distinct. -/
theorem countries_distinct : Country.czechRepublic ≠ Country.slovakia := by decide

/-- A product benefits when it originates in one of the two. -/
def originating (c : Country) : Bool :=
  c = .czechRepublic || c = .slovakia

/-- The Czech Republic is covered. -/
theorem czech_covered : originating .czechRepublic = true := by decide

/-- Slovakia is covered. -/
theorem slovakia_covered : originating .slovakia = true := by decide

/-! ## Drawings (Art. 3) -/

/-- A drawing is granted up to the available balance. -/
def draw (balance requested : Nat) : Nat :=
  min requested balance

/-- Never above the balance. -/
theorem draw_le_balance (b r : Nat) : draw b r ≤ b := Nat.min_le_right r b

/-- Never above the request. -/
theorem draw_le_requested (b r : Nat) : draw b r ≤ r := Nat.min_le_left r b

/-- Within the balance, the request in full. -/
theorem draw_full {b r : Nat} (h : r ≤ b) : draw b r = r := by
  unfold draw; exact Nat.min_eq_left h

/-- Above it, the balance. -/
theorem draw_balance {b r : Nat} (h : b ≤ r) : draw b r = b := by
  unfold draw; exact Nat.min_eq_right h

/-- Drawings follow the chronological order of the acceptance dates. -/
def earlier (d1 d2 : Date) : Bool :=
  decide (d1.toDays ≤ d2.toDays)

/-- An earlier date precedes a later one. -/
theorem ordered : earlier ⟨1997, 2, 1⟩ ⟨1997, 3, 1⟩ = true := by decide

/-- A later date does not precede an earlier one. -/
theorem not_ordered : earlier ⟨1997, 3, 1⟩ ⟨1997, 2, 1⟩ = false := by decide

/-- The same date is both ways (a tie). -/
theorem same_day : earlier ⟨1997, 2, 1⟩ ⟨1997, 2, 1⟩ = true := by decide

/-! ## Access and cooperation (Arts. 4 and 5) -/

/-- Art. 4: access while the balance permits. -/
def access (balance : Nat) : Bool :=
  balance > 0

/-- With a balance, access. -/
theorem access_with_balance : access 1 = true := by decide

/-- None at zero. -/
theorem no_access : access 0 = false := by decide

/-- Art. 5: the two cooperating actors. -/
def cooperating : List String := ["Member States", "Commission"]

/-- Two actors. -/
theorem cooperating_count : cooperating.length = 2 := rfl

/-! ## Entry into force (Art. 6) -/

/-- Published on 31 May 1997 (OJ L 141). -/
def publishedOn : Date := ⟨1997, 5, 31⟩

/-- Art. 6: entry on the seventh day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 7))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 7 June 1997. -/
theorem inForceOn_eq : inForceOn = ⟨1997, 6, 7⟩ := by decide

/-- Art. 6: application from 1 January 1997. -/
def appliesFrom : Date := ⟨1997, 1, 1⟩

/-- The application precedes publication: the Regulation applies retroactively. -/
theorem retroactive : appliesFrom.toDays < publishedOn.toDays := by decide

/-- By more than 100 days. -/
theorem retroactive_span : 100 < publishedOn.toDays - appliesFrom.toDays := by decide

end EuLaw.Customs.SlovakCzechFishQuotas
