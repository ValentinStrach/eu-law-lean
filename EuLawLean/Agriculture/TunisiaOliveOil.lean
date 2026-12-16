import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Emergency autonomous trade measures for Tunisia: Regulation (EU) 2016/580

Source: Regulation (EU) 2016/580 of the European Parliament and of the Council of
13 April 2016 on the introduction of emergency autonomous trade measures for the Republic
of Tunisia, ELI <http://data.europa.eu/eli/reg/2016/580/oj>, original text, retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: an annual duty free import tariff quota of 35 000 tons for untreated olive oil
  originating in Tunisia (CN 1509 10 10 and 1509 10 90) for the calendar years 2016 and
  2017.
* Art. 2: the entitlement is subject to the origin rules of Protocol No 4 to the
  Association Agreement.
* Art. 3: the emergency quota is made available only after the exhaustion of the
  Agreement's own annual duty free quota (Protocol No 1, Art. 3(1)).
* Art. 4: the Commission administers the quota under Art. 184 of Regulation
  1308/2013.
* Art. 5: temporary suspension by implementing act on sufficient evidence of
  non-compliance.
* Art. 6: the mid-term review and the corrective measures.
* Art. 7: the committee of Art. 229 of Regulation 1308/2013, with the examination
  procedure of Art. 5 of Regulation 182/2011.
* Art. 8: entry into force on the day following publication (no publication date stated
  in the CELEX text, so only the rule is proved); application until 31 December 2017.

Assumptions: the quota in tonnes. Not modelled: the quota order numbers and the
administrative allocation, which the Commission's implementing acts set.
-/

namespace EuLaw.Agriculture.TunisiaOliveOil

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The quota (Art. 1) -/

/-- Art. 1: the annual quota, 35 000 tons. -/
def annualQuotaTons : Nat := 35000

/-- Art. 1: the two calendar years of the measure. -/
def quotaYears : List Nat := [2016, 2017]

/-- Art. 1: two years. -/
theorem year_count : quotaYears.length = 2 := rfl

/-- Art. 1: the total over the two years, 70 000 tons. -/
theorem total_over_years : quotaYears.length * annualQuotaTons = 70000 := by decide

/-- Art. 1: whether a quantity fits within the annual quota. -/
def withinQuota (tons : Nat) : Bool := decide (tons ≤ annualQuotaTons)

/-- Art. 1: at the quota, it fits. -/
theorem at_quota : withinQuota 35000 = true := by decide

/-- Art. 1: one ton above, it does not. -/
theorem above_quota : withinQuota 35001 = false := by decide

/-- Art. 1: the two CN codes of untreated olive oil. -/
def cnCodes : List String := ["1509 10 10", "1509 10 90"]

/-- Art. 1: two codes. -/
theorem code_count : cnCodes.length = 2 := rfl

/-! ## Conditions (Arts. 1 and 2) -/

/-- Art. 1 and Art. 2: the quota requires the olive oil wholly obtained in Tunisia,
    transported directly, and complying with the origin rules. -/
def admissible (whollyObtained directTransport originRules : Bool) : Bool :=
  whollyObtained && directTransport && originRules

/-- The three conditions together admit. -/
theorem admissible_all : admissible true true true = true := rfl

/-- Any one missing refuses. -/
theorem each_needed (b c : Bool) : admissible false b c = false := by
  cases b <;> cases c <;> rfl

/-- Art. 3: the emergency quota opens only after the Agreement's quota is exhausted. -/
def emergencyQuotaAvailable (agreementQuotaExhausted : Bool) : Bool := agreementQuotaExhausted

/-- Art. 3: exhausted, the emergency quota is available. -/
theorem after_exhaustion : emergencyQuotaAvailable true = true := rfl

/-- Art. 3: not exhausted, it is not. -/
theorem before_exhaustion : emergencyQuotaAvailable false = false := rfl

/-! ## Administration and safeguards (Arts. 4 to 7) -/

/-- Art. 4: the Commission administers the quota. -/
def quotaAdministrator : String := "Commission"

/-- Art. 5: a suspension requires sufficient evidence of non-compliance. -/
def maySuspend (sufficientEvidence : Bool) : Bool := sufficientEvidence

/-- Art. 5: with evidence, suspension possible. -/
theorem suspension_possible : maySuspend true = true := rfl

/-- Art. 5: without, not. -/
theorem no_suspension : maySuspend false = false := rfl

/-- Art. 6: on a market impact, corrective measures are possible. -/
def corrective (marketAffected : Bool) : Bool := marketAffected

/-- Art. 7: the committee of the agricultural markets. -/
def committee : String := "Committee for the Common Organisation of the Agricultural Markets"

/-- Art. 7: the examination procedure of Regulation 182/2011 applies. -/
def procedure : String := "examination procedure (Art. 5 of Regulation 182/2011)"

/-! ## Dates (Art. 8) -/

/-- Art. 8: entry into force on the day following publication, for any publication
    date. -/
def entryRule (publication : Date) : Date := entryIntoForce publication (some .dayFollowing)

/-- Art. 8: the rule is one day after the publication. -/
theorem entry_offset (d : Date) : (entryRule d).toDays = d.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 8: the end of application, 31 December 2017. -/
def endDate : Date := ⟨2017, 12, 31⟩

/-- Art. 8: the end date is the last day of the second quota year. -/
theorem end_is_second_year_end : endDate = ⟨2017, 12, 31⟩ := rfl

/-- Art. 8: whether a date is covered by the measure. -/
def coveredUntil (d : Date) : Bool := decide (d.toDays ≤ endDate.toDays)

/-- Art. 8: on 31 December 2017, covered. -/
theorem covered_last : coveredUntil ⟨2017, 12, 31⟩ = true := by decide

/-- Art. 8: on 1 January 2018, not. -/
theorem not_covered_2018 : coveredUntil ⟨2018, 1, 1⟩ = false := by decide

end EuLaw.Agriculture.TunisiaOliveOil
