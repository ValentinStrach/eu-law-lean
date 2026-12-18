import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Abolition of the tariff quota for soluble coffee:
Council Regulation (EC) No 1555/2005

Source: Council Regulation (EC) No 1555/2005 of 20 September 2005 abolishing tariff quota
for imports of soluble coffee covered by CN code 2101 11 11, OJ L 249, 24.9.2005, p. 1,
ELI <http://data.europa.eu/eli/reg/2005/1555/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the zero-duty tariff quota established by Regulation 2165/2001 is closed from
  1 January 2006, and from that date soluble coffee of CN code 2101 11 11 from any country
  is no longer eligible for a zero-duty quota.
* Art. 2: Regulation 2165/2001 is repealed with effect from 1 January 2006.
* Art. 3: entry into force on the third day following publication: published on
  24 September 2005, in force on 27 September 2005.

Assumptions: none. Not modelled: the market reasons of the recitals and the details of the
old Regulation 2165/2001.
-/

namespace EuLaw.Customs.SolubleCoffeeQuota

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The closure date (Arts. 1 and 2) -/

/-- The date from which the quota is closed, 1 January 2006. -/
def closureDate : Date := ⟨2006, 1, 1⟩

/-- Whether the zero-duty quota still applies on a date.
    -/
def quotaApplies (d : Date) : Bool :=
  decide (d.toDays < closureDate.toDays)

/-- On 31 December 2005 it still applies. -/
theorem end_2005 : quotaApplies ⟨2005, 12, 31⟩ = true := by decide

/-- From 1 January 2006 it does not. -/
theorem from_2006 : quotaApplies ⟨2006, 1, 1⟩ = false := by decide

/-- Nor later. -/
theorem later : quotaApplies ⟨2020, 1, 1⟩ = false := by decide

/-- The repeal of Regulation 2165/2001 takes effect on the same date, so the old Regulation
    is in force exactly while the quota applies (Arts. 1 and 2). -/
def oldRegulationInForce (d : Date) : Bool :=
  quotaApplies d

/-- In force on 31 December 2005. -/
theorem old_in_force : oldRegulationInForce ⟨2005, 12, 31⟩ = true := by decide

/-- Repealed from 1 January 2006. -/
theorem old_repealed : oldRegulationInForce ⟨2006, 1, 1⟩ = false := by decide

/-! ## Origin neutrality (Art. 1) -/

/-- Eligibility for the zero-duty quota from a date, whatever the origin.
    -/
def eligibleFor (origin : String) (d : Date) : Bool :=
  let _ := origin
  quotaApplies d

/-- No origin differs: from the same date, two origins are treated alike.
    -/
theorem origin_neutral (o1 o2 : String) (d : Date) : eligibleFor o1 d = eligibleFor o2 d :=
  rfl

/-- In 2005 both are eligible. -/
theorem both_eligible_2005 :
    eligibleFor "Canada" ⟨2005, 12, 31⟩ = eligibleFor "Brazil" ⟨2005, 12, 31⟩ := rfl

/-- In 2006 neither is. -/
theorem neither_2006 : eligibleFor "Canada" ⟨2006, 1, 1⟩ = false := by decide

/-! ## Entry into force (Art. 3) -/

/-- Published on 24 September 2005 (OJ L 249). -/
def publishedOn : Date := ⟨2005, 9, 24⟩

/-- Art. 3: entry on the third day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 3))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 27 September 2005. -/
theorem inForceOn_eq : inForceOn = ⟨2005, 9, 27⟩ := by decide

/-- The entry precedes the closure. -/
theorem entry_before_closure : inForceOn.toDays < closureDate.toDays := by decide

end EuLaw.Customs.SolubleCoffeeQuota
