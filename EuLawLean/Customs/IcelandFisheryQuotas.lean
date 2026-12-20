import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Union tariff quotas for fish and fishery products from Iceland:
Council Regulation (EC) No 499/96

Source: Council Regulation (EC) No 499/96 of 19 March 1996 opening and providing for the
administration of Community tariff quotas for certain fishery products, OJ L 75,
23.3.1996, p. 8, ELI <http://data.europa.eu/eli/reg/1996/499/oj>, consolidated version of
1 January 2025 (`01996R0499-20250101`), as amended (title of 2011: tariff quotas of the
Union for certain fish and fishery products originating in Iceland), retrieved from
CELLAR.

Checked figures and rules:
* Art. 1: products originating in Iceland listed in the Annex are exempted from customs
  duties within the tariff quotas and their periods; the origin protocol applies
  (Art. 1(3)); the benefit of quotas 09.0792 and 09.0812 is not granted for goods declared
  from 15 February to 15 June (Art. 1(4)); quotas 09.0834 to 09.0841 run from 1 May 2021 to
  30 April 2028, with leftover volumes usable for up to two years but not beyond the
  provisional application of a subsequent protocol (Art. 1(5)).
* Art. 2: the quotas are managed under Arts. 49 to 54 of Implementing Regulation
  2015/2447.
* Art. 4: equal and continuous access for importers while the balance allows.
* Art. 5: implementing provisions by the Art. 6(2) procedure, with five forbidden
  measures (carry-over, timetable change, transfer, new quotas, import-certificate
  quota legislation).
* Art. 6: the Customs Code Committee; three months of deferral when the measures are not
  in accordance with its opinion.
* Art. 7: close cooperation of the Member States and the Commission.
* Art. 8: entry into force on the day following publication, 24 March 1996, and
  application from 1 January 1995, so retroactively.

Assumptions: none. Not modelled: the Annex quota table (order numbers, CN codes, volumes),
which keeps the act partial.
-/

namespace EuLaw.Customs.IcelandFisheryQuotas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The quota period (Art. 1) -/

/-- The period of the quotas 09.0834 to 09.0841, from 1 May 2021. -/
def quotaPeriodStart : Date := ⟨2021, 5, 1⟩

/-- To 30 April 2028. -/
def quotaPeriodEnd : Date := ⟨2028, 4, 30⟩

/-- The period is ordered. -/
theorem quota_period_ordered : quotaPeriodStart.toDays < quotaPeriodEnd.toDays := by decide

/-- It lasts more than six years. -/
theorem quota_period_over_six_years :
    (⟨2027, 5, 1⟩ : Date).toDays < quotaPeriodEnd.toDays := by decide

/-- The leftover volumes may be used for up to two years after the end. -/
def leftoverEnd : Date := ⟨2030, 4, 30⟩

/-- Two years after the quota end. -/
theorem leftover_two_years : quotaPeriodEnd.addMonths 24 = leftoverEnd := by decide

/-- The leftover period comes after the quota period. -/
theorem leftover_after : quotaPeriodEnd.toDays < leftoverEnd.toDays := by decide

/-! ## The exclusion window (Art. 1(4)) -/

/-- The benefit of quotas 09.0792 and 09.0812 is excluded from 15 February to 15 June. -/
def excludedWindowStart (year : Nat) : Date := ⟨year, 2, 15⟩

/-- Its end, 15 June. -/
def excludedWindowEnd (year : Nat) : Date := ⟨year, 6, 15⟩

/-- In 2026, whether a declaration date falls in the window (inclusive). -/
def excluded2026 (d : Date) : Bool :=
  decide ((⟨2026, 2, 15⟩ : Date).toDays ≤ d.toDays ∧
    d.toDays ≤ (⟨2026, 6, 15⟩ : Date).toDays)

/-- On the first day, excluded. -/
theorem excluded_first : excluded2026 ⟨2026, 2, 15⟩ = true := by decide

/-- On the last day, excluded. -/
theorem excluded_last : excluded2026 ⟨2026, 6, 15⟩ = true := by decide

/-- The day before, not. -/
theorem excluded_before : excluded2026 ⟨2026, 2, 14⟩ = false := by decide

/-- The day after, not. -/
theorem excluded_after : excluded2026 ⟨2026, 6, 16⟩ = false := by decide

/-- The window lasts 121 days in 2026.
    -/
theorem window_days :
    (excludedWindowEnd 2026).toDays - (excludedWindowStart 2026).toDays + 1 = 121 := by decide

/-! ## Access and management (Arts. 2 and 4) -/

/-- Art. 4: equal and continuous access lasts while the balance allows. -/
def access (balance : Nat) : Bool :=
  balance > 0

/-- With a balance, access. -/
theorem access_with_balance : access 1 = true := by decide

/-- None without balance. -/
theorem no_access_without_balance : access 0 = false := by decide

/-- Art. 2: the management articles of Regulation 2015/2447, 49 to 54. -/
theorem management_articles : 54 - 49 + 1 = 6 := by decide

/-! ## Limits of the implementing powers (Art. 5) -/

/-- The forbidden measures of Art. 5(2). -/
def forbiddenMeasures : List String :=
  ["carry-over", "timetable change", "transfer", "new quotas", "import-certificate quotas"]

/-- Five of them. -/
theorem forbidden_count : forbiddenMeasures.length = 5 := rfl

/-- They are distinct. -/
theorem forbidden_distinct : forbiddenMeasures.eraseDups.length = 5 := by decide

/-- A measure is admissible unless it is forbidden. -/
def mayAdopt (m : String) : Bool :=
  !(decide (m ∈ forbiddenMeasures))

/-- No carry-over. -/
theorem carryOver_forbidden : mayAdopt "carry-over" = false := by decide

/-- No transfer. -/
theorem transfer_forbidden : mayAdopt "transfer" = false := by decide

/-- A technical adaptation is allowed. -/
theorem adaptation_allowed : mayAdopt "technical adaptation" = true := by decide

/-! ## Committee and cooperation (Arts. 6 and 7) -/

/-- Art. 6(2): three months of deferral when the opinion disagrees. -/
def deferMonths (inAccordanceWithOpinion : Bool) : Nat :=
  if inAccordanceWithOpinion then 0 else 3

/-- Three months. -/
theorem defer_three : deferMonths false = 3 := rfl

/-- None when it agrees. -/
theorem no_defer : deferMonths true = 0 := rfl

/-- Art. 7: the actors cooperating closely. -/
def cooperating : List String := ["Member States", "Commission"]

/-- Two actors. -/
theorem cooperating_count : cooperating.length = 2 := rfl

/-! ## Entry into force (Art. 8) -/

/-- Published on 23 March 1996 (OJ L 75). -/
def publishedOn : Date := ⟨1996, 3, 23⟩

/-- Art. 8: entry on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 24 March 1996. -/
theorem inForceOn_eq : inForceOn = ⟨1996, 3, 24⟩ := by decide

/-- Art. 8: application from 1 January 1995. -/
def appliesFrom : Date := ⟨1995, 1, 1⟩

/-- The application precedes publication: the Regulation applies retroactively. -/
theorem retroactive : appliesFrom.toDays < publishedOn.toDays := by decide

/-- By more than a year. -/
theorem retroactive_over_a_year : 365 < publishedOn.toDays - appliesFrom.toDays := by decide

end EuLaw.Customs.IcelandFisheryQuotas
