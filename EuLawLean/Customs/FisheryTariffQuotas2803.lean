import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Autonomous tariff quotas for fishery products:
Council Regulation (EC) No 2803/2000

Source: Council Regulation (EC) No 2803/2000 of 14 December 2000 opening and providing for
the administration of autonomous Community tariff quotas for certain fishery products,
OJ L 331, 27.12.2000, p. 61, ELI <http://data.europa.eu/eli/reg/2000/2803/oj>,
consolidated version of 13 October 2003 (`02000R2803-20031013`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the import duties on the Annex products are suspended at the indicated rates
  for the periods and up to the amounts indicated.
* Art. 1(2): the quota covers the imports only where the declared customs value is at
  least equal to the reference prices fixed under Art. 29 of Regulation 104/2000.
* Art. 2: the quotas are administered under Arts. 308a to 308c of Regulation 2454/93.
* Art. 3: close cooperation of the Member States and the Commission.
* Art. 4: entry into force on the day following publication (27 December 2000, so
  28 December 2000), application from 1 January 2001: the entry precedes the application,
  so no retroactive effect (unlike Regulation 2448/2000, applied before its publication).

Assumptions: values in cents. Not modelled: the Annex quota table in full (orders,
CN codes, tonnages, duty rates and periods), only its period structure being modelled.
-/

namespace EuLaw.Customs.FisheryTariffQuotas2803

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The price condition (Art. 1) -/

/-- The quota covers an import only where the declared customs value is at least the
    reference price (Art. 1(2)). -/
def coveredByQuota (declaredValue referencePrice : Nat) : Bool :=
  decide (referencePrice ≤ declaredValue)

/-- At exactly the reference price, covered. -/
theorem at_reference : coveredByQuota 1000 1000 = true := by decide

/-- One unit below, not. -/
theorem below_reference : coveredByQuota 999 1000 = false := by decide

/-- Above, covered. -/
theorem above_reference : coveredByQuota 1001 1000 = true := by decide

/-- Below the reference price the import is never covered. -/
theorem not_covered_of_below {p r : Nat} (h : p < r) : coveredByQuota p r = false := by
  unfold coveredByQuota
  exact decide_eq_false (Nat.not_le_of_lt h)

/-! ## The suspension (Art. 1) -/

/-- The applicable duty: suspended, nothing is due. -/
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

/-! ## Entry into force and application (Art. 4) -/

/-- Published on 27 December 2000 (OJ L 331). -/
def publishedOn : Date := ⟨2000, 12, 27⟩

/-- Art. 4: entry on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 28 December 2000. -/
theorem inForceOn_eq : inForceOn = ⟨2000, 12, 28⟩ := by decide

/-- Art. 4: application from 1 January 2001. -/
def appliesFrom : Date := ⟨2001, 1, 1⟩

/-- The entry precedes the application: no retroactive effect, contrary to Regulation
    2448/2000. -/
theorem entry_before_application : inForceOn.toDays < appliesFrom.toDays := by decide

/-- By four days. -/
theorem gap_days : appliesFrom.toDays - inForceOn.toDays = 4 := by decide

/-! ## Quota periods -/

/-- The three-year period 1 January 2001 to 31 December 2003. -/
def period2001 : Date := ⟨2001, 1, 1⟩
def period2003End : Date := ⟨2003, 12, 31⟩

/-- It is ordered. -/
theorem period_ordered : period2001.toDays < period2003End.toDays := by decide

/-- It is three years less a day: 36 months after the start is 1 January 2004. -/
theorem period_thirty_six_months : period2001.addMonths 36 = ⟨2004, 1, 1⟩ := by decide

/-- And the last day is the day before. -/
theorem last_day_before : period2003End.addDays 1 = ⟨2004, 1, 1⟩ := by decide

end EuLaw.Customs.FisheryTariffQuotas2803
