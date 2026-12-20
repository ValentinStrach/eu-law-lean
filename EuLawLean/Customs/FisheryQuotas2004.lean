import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Autonomous tariff quotas for fishery products, 2004 to 2006:
Council Regulation (EC) No 379/2004

Source: Council Regulation (EC) No 379/2004 of 24 February 2004 opening and providing for
the management of autonomous Community tariff quotas for certain fishery products for the
period 2004 to 2006, OJ L 64, 2.3.2004, p. 7, ELI
<http://data.europa.eu/eli/reg/2004/379/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1(1): the import duties on the Annex products are suspended within the quotas at
  the rates, for the periods and up to the amounts indicated.
* Art. 1(2): an import is covered only where the declared customs value is at least equal
  to the reference price fixed under Art. 29 of Regulation 104/2000.
* Art. 2: the quotas are managed under Arts. 308a to 308c of Regulation 2454/93.
* Art. 3: close cooperation of the Member States and the Commission.
* Art. 4: entry into force on the seventh day following publication (2 March 2004, so
  9 March 2004), application from 1 January 2004, so retroactively.

Assumptions: values in cents. Not modelled: the Annex table (rates, periods, amounts), a
CELLAR placeholder, which keeps the act partial.
-/

namespace EuLaw.Customs.FisheryQuotas2004

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Price condition and suspension (Art. 1) -/

/-- The quota covers an import only if the declared customs value is at least the
    reference price (Art. 1(2)). -/
def coveredByQuota (declaredValue referencePrice : Nat) : Bool :=
  decide (referencePrice ≤ declaredValue)

/-- At exactly the reference price, covered. -/
theorem at_reference : coveredByQuota 1000 1000 = true := by decide

/-- One unit below, not. -/
theorem below_reference : coveredByQuota 999 1000 = false := by decide

/-- Above, covered. -/
theorem above_reference : coveredByQuota 1001 1000 = true := by decide

/-- The duty applicable: suspended, nothing is due. -/
def applicableDuty (suspended : Bool) (rate : Nat) : Nat :=
  if suspended then 0 else rate

/-- Suspended, nothing. -/
theorem suspended_zero (r : Nat) : applicableDuty true r = 0 := rfl

/-- Otherwise the rate. -/
theorem rate_applies : applicableDuty false 12 = 12 := rfl

/-! ## Management and cooperation (Arts. 2 and 3) -/

/-- The management articles 308a to 308c of Regulation 2454/93. -/
theorem management_articles : 308 + 3 - 308 - 1 + 1 = 3 := by decide

/-- Equal access while the balance permits. -/
def access (balance : Nat) : Bool :=
  balance > 0

/-- With a balance. -/
theorem access_positive : access 1 = true := by decide

/-- None at zero. -/
theorem access_zero : access 0 = false := by decide

/-- The two cooperating actors (Art. 3). -/
def cooperating : List String := ["Member States", "Commission"]

/-- Two actors. -/
theorem cooperating_count : cooperating.length = 2 := rfl

/-! ## The three quota years (title) -/

/-- The quota period 2004 to 2006 covers three years. -/
def periodYears : List Nat := [2004, 2005, 2006]

/-- Three years. -/
theorem period_count : periodYears.length = 3 := rfl

/-- The first precedes the last. -/
theorem period_ordered : (2004 : Nat) < 2006 := by decide

/-! ## Entry into force (Art. 4) -/

/-- Published on 2 March 2004 (OJ L 64). -/
def publishedOn : Date := ⟨2004, 3, 2⟩

/-- Art. 4: entry on the seventh day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 7))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 9 March 2004. -/
theorem inForceOn_eq : inForceOn = ⟨2004, 3, 9⟩ := by decide

/-- Art. 4: application from 1 January 2004. -/
def appliesFrom : Date := ⟨2004, 1, 1⟩

/-- The application precedes publication: retroactive effect. -/
theorem retroactive : appliesFrom.toDays < publishedOn.toDays := by decide

/-- By 61 days, the leap year included. -/
theorem retroactive_span : publishedOn.toDays - appliesFrom.toDays = 61 := by decide

end EuLaw.Customs.FisheryQuotas2004
