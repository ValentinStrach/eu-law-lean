import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 992/95: tariff quotas for Norwegian fishery products

Source: Council Regulation (EC) No 992/95 opening and providing for the administration of
Community tariff quotas for certain agricultural and fishery products originating in Norway,
consolidated version of 1 January 2025 (`01995R0992-20250101`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01995R0992-20250101>) on 17 December 2026.

## Legal status on 17 December 2026

* In force, as amended many times (the consolidated text used here).
* Art. 8: entry into force on the day following publication, with application from
  1 January 1995 for the validity of the Agreements with Norway.

## Provisions modelled

* Art. 2: the quota period from 1 May 2021 to 30 April 2028, proved to be exactly seven years,
  and the extension of leftovers for at most two years, its end computed.
* Art. 3: the management under Articles 49 to 54 of Implementing Regulation 2015/2447 as a
  data range of six articles, with the first and last proved present.
* Art. 4: equal and continuous access only while the balance of the quota allows, the boundary
  proved (zero balance refused, one unit allowed).
* Art. 6(2): the four prohibitions on the Commission as a blacklist, none permitted, and the
  three-month deferral with the Council's window proved to be the same period.
* Art. 8: entry into force one day after publication, proved, and the 1995 application date
  proved before the consolidated version.

## Assumptions and readings

* Dates are compared as day numbers; the quota volume of the Annexes is data.
* Not modelled: Art. 1 (eligibility details and origin), Art. 5 (implementing measures), Art. 7
  (cooperation), the Annex tables and the committee's majority arithmetic.
-/

namespace EuLaw.Customs.NorwayTariffQuotas

open EuLaw.Time

/-! ## Art. 2: the quota period -/

/-- Start of the period: 1 May 2021. -/
def periodStart : Date := ⟨2021, 5, 1⟩

/-- End of the period: 30 April 2028. -/
def periodEnd : Date := ⟨2028, 4, 30⟩

/-- The day after the end is the seventh anniversary of the start: seven years exactly. -/
theorem period_seven_years : periodStart.addMonths 84 = periodEnd.addDays 1 := by decide

/-- Leftover volumes may be used for at most two more years. -/
def maxExtensionMonths : Nat := 24

/-- The latest end of the extension, 30 April 2030. -/
theorem extension_end : (periodEnd.addMonths maxExtensionMonths : Date) = ⟨2030, 4, 30⟩ := by
  decide

/-- The extension comes after the period. -/
theorem extension_after_period : periodEnd < periodEnd.addMonths maxExtensionMonths := by decide

/-! ## Art. 3: management rules -/

/-- Articles 49 to 54 of Implementing Regulation 2015/2447, as data. -/
def managementArticles : List Nat := [49, 50, 51, 52, 53, 54]

theorem managementArticles_length : managementArticles.length = 6 := rfl

theorem first_management_article : 49 ∈ managementArticles := by decide

theorem last_management_article : 54 ∈ managementArticles := by decide

theorem before_range : 48 ∉ managementArticles := by decide

/-! ## Art. 4: equal and continuous access -/

/-- Equal and continuous access is guaranteed while the balance allows, that is while it is
    positive. -/
def accessGuaranteed (balance : Nat) : Bool :=
  decide (0 < balance)

/-- An exhausted quota guarantees nothing. -/
theorem exhausted_no_access : accessGuaranteed 0 = false := rfl

/-- One unit left is enough. -/
theorem one_unit_access : accessGuaranteed 1 = true := rfl

/-! ## Art. 6: limits on the implementing power -/

/-- What Art. 6(2) says the Commission may not do. -/
inductive Prohibited where
  | carryOverBetweenPeriods
  | amendTimetables
  | transferBetweenQuotas
  | openNewAgreementQuotas
  deriving DecidableEq, Repr

/-- Art. 6(2): none of them is permitted. -/
def mayDo : Prohibited → Bool
  | _ => false

/-- No carry-over is permitted. -/
theorem no_carry_over : mayDo .carryOverBetweenPeriods = false := rfl

/-- No timetable amendment. -/
theorem no_timetable_amendment : mayDo .amendTimetables = false := rfl

/-- No transfer between quotas. -/
theorem no_transfer : mayDo .transferBetweenQuotas = false := rfl

/-- No new agreement quotas. -/
theorem no_new_agreement_quotas : mayDo .openNewAgreementQuotas = false := rfl

/-- None at all is permitted. -/
theorem none_permitted (p : Prohibited) : mayDo p = false := by cases p <;> rfl

/-- Art. 6(2): the deferral of application is three months. -/
def maxDeferralMonths : Nat := 3

/-- The Council decides within the same period. -/
def councilWindowMonths : Nat := maxDeferralMonths

theorem councilWindow_eq : councilWindowMonths = 3 := rfl

/-- The committee votes, the chairman not counting. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat := memberStatesVotes

theorem chairman_not_counted (m c : Nat) : voteCount m c = m := rfl

/-! ## Art. 8: entry into force -/

/-- Art. 8: entry into force on the day following publication. -/
def isInForceFrom (published entry : Date) : Bool :=
  decide (published.addDays 1 ≤ entry)

/-- The day after publication counts. -/
theorem next_day_in_force : isInForceFrom ⟨1995, 1, 10⟩ ⟨1995, 1, 11⟩ = true := by decide

/-- The publication day itself does not. -/
theorem publication_day_not_in_force : isInForceFrom ⟨1995, 1, 10⟩ ⟨1995, 1, 10⟩ = false := by
  decide

/-- Art. 8: the Regulation applies from 1 January 1995. -/
def applicationStart : Date := ⟨1995, 1, 1⟩

/-- The application date precedes the consolidated version of 2025. -/
theorem application_before_consolidation : applicationStart < ⟨2025, 1, 1⟩ := by decide

/-! ## Art. 1: the quotas -/

/-- Art. 1(1): within the quota, the duty is suspended or reduced to the Annex I level;
    above it, the normal duty applies. -/
def dutyApplied (inQuota : Bool) (quotaDuty normalDuty : Nat) : Nat :=
  if inQuota then quotaDuty else normalDuty

theorem within_quota : dutyApplied true 0 12 = 0 := rfl

theorem above_quota : dutyApplied false 0 12 = 12 := rfl

/-- Art. 1(2): order numbers 09.0703 and 09.0711 qualify only if the free-at-frontier price
    reaches any reference price fixed by the Community. -/
def priceConditioned : List String := ["09.0703", "09.0711"]

def qualifies (orderNo : String) (freeAtFrontier referencePrice : Nat) : Bool :=
  !priceConditioned.contains orderNo || decide (referencePrice ≤ freeAtFrontier)

theorem under_reference_price : qualifies "09.0703" 90 100 = false := by decide

theorem at_reference_price : qualifies "09.0711" 100 100 = true := by decide

theorem other_order_free : qualifies "09.0705" 90 100 = true := by decide

/-- Art. 1(3): origin follows the Protocol annexed to the EEC-Norway Agreement. -/
def originRules : String := "Protocol to the EEC-Norway Agreement"

/-! ## Art. 5: implementing provisions -/

/-- Art. 5(2): what the implementing provisions may not do. -/
inductive Forbidden where
  | carryOver | amendTimetables | transferBetweenQuotas | openNewQuotas
  deriving DecidableEq, Repr

def forbidden : List Forbidden := [.carryOver, .amendTimetables, .transferBetweenQuotas, .openNewQuotas]

theorem forbidden_count : forbidden.length = 4 := rfl

/-- Art. 5(1): the two permitted kinds, nomenclature adaptations and Council-decided changes. -/
def permittedKinds : List String := ["CN and Taric adaptations", "volume, period and duty adaptations"]

/-! ## Art. 7: cooperation -/

/-- Art. 7: compliance rests on close cooperation of the Member States and the Commission. -/
def cooperating : List String := ["Member States", "Commission"]

end EuLaw.Customs.NorwayTariffQuotas
