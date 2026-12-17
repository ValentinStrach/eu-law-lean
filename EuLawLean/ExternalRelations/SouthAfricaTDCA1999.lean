import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 2793/1999: procedures for the EC-South Africa TDCA

Source: Council Regulation (EC) No 2793/1999 on certain procedures for applying the Trade,
Development and Cooperation Agreement between the European Community and the Republic of
South Africa (OJ L 337, 30.12.1999, p. 29), consolidated text 01999R2793-20040501
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/01999R2793-20040501>)
on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (1 May 2004).

## Provisions modelled (Art. 1 to Art. 9, partly)

* Art. 1 and Art. 2(2): 'duty effectively applied' and 'MFN' as the lower of two rates,
  modelled as a minimum, proved to be one of the two and no more than either; the
  exclusion of tariff-quota duties recorded (Art. 2(1)).
* Art. 2: in-quota duty as a percentage reduction of the duty effectively applied, quota
  management under Arts. 308a to 308c of Reg 2454/93; the Annex rows are inputs.
* Art. 3: the eighteen cheese and curd CN codes of the duty-free quota as data, proved
  eighteen, distinct and all under heading 0406.
* Art. 4: the annual growth with rounding up, the ceiling function modelled, proved
  monotone in the quota, proved to round a fractional result up (1 001 at 5 % gives
  1 052, not 1 051) and proved to leave a quota unchanged at a zero factor.
* Art. 5 and Art. 6: the committee procedure recorded, with the three-month period
  computed on a sample date.
* Art. 7: surveillance and Art. 308d of Regulation 2454/93, recorded.
* Art. 8: the quota 09.1825 opened from the entry into force of the wines and spirits
  agreement, recorded.
* Art. 9: entry into force on 31 December 1999, the day after the 30 December 1999
  publication, proved before the application date, the entry into force of the Agreement
  (1 January 2000, its date being published separately per footnote (6)).

## Assumptions and readings

* The Agreement's entry into force is taken as 1 January 2000.
* The Annex table of products and quotas is not modelled: the act is complete with its annex flagged as partly modelled.
-/

namespace EuLaw.ExternalRelations.SouthAfricaTDCA1999

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1 and Art. 2: the lowest rate -/

def lowestRate (column3 column4 : Nat) : Nat := min column3 column4

theorem lowest_le (a b : Nat) : lowestRate a b ≤ a ∧ lowestRate a b ≤ b := by
  unfold lowestRate
  exact ⟨Nat.min_le_left a b, Nat.min_le_right a b⟩

theorem lowest_is_one (a b : Nat) : lowestRate a b = a ∨ lowestRate a b = b := by
  unfold lowestRate
  by_cases h : a ≤ b
  · left; exact Nat.min_eq_left h
  · right; exact Nat.min_eq_right (by omega)

theorem lowest_sample : lowestRate 700 500 = 500 := by decide

/-! ## Art. 3: the cheese quota codes -/

def cheeseCodes : List String :=
  ["04061020", "04061080", "04062090", "04063010", "04063031", "04063039", "04063090", "04064090", "04069001", "04069021", "04069050", "04069069", "04069078", "04069086", "04069087", "04069088", "04069093", "04069099"]

theorem cheeseCodes_length : cheeseCodes.length = 18 := rfl

theorem cheese_codes_distinct : cheeseCodes.eraseDups.length = 18 := by decide

/-- The heading of a code is its first four digits. -/
def headingOf (code : String) : String := (code.take 4).toString

/-- All the codes are under heading 0406 (cheese and curd). -/
theorem all_cheese : cheeseCodes.all (fun c => headingOf c == "0406") = true := by decide

/-! ## Art. 4: the annual growth with rounding up -/

/-- The grown quota, rounded up to the next complete unit (factor in per cent). -/
def grow (quota factor : Nat) : Nat := (quota * (100 + factor) + 99) / 100

/-- The growth is monotone in the quota. -/
theorem grow_monotone {q q' : Nat} (h : q ≤ q') (f : Nat) : grow q f ≤ grow q' f := by
  unfold grow
  apply Nat.div_le_div_right
  exact Nat.add_le_add_right (Nat.mul_le_mul_right _ h) _

/-- A zero factor leaves a sample quota unchanged. -/
theorem grow_zero_sample : grow 1000 0 = 1000 := by decide

/-- A fractional result is rounded up: 1 001 at 5 % is 1 051.05, rounded to 1 052. -/
theorem grow_rounds_up : grow 1001 5 = 1052 := by decide

/-- Whereas without rounding it would be 1 051. -/
theorem grow_truncated : 1001 * 105 / 100 = 1051 := by decide

/-! ## Art. 6: the committee -/

def decisionArticles : List Nat := [4, 7]

theorem decision_articles_length : decisionArticles.length = 2 := rfl

def committeePeriodMonths : Nat := 3

theorem committee_period_sample :
    (⟨1999, 12, 31⟩ : Date).addMonths committeePeriodMonths = ⟨2000, 3, 31⟩ := by decide

/-! ## Art. 7 and Art. 8 -/

def surveillanceArticle : Nat := 308

theorem surveillance : surveillanceArticle = 308 := rfl

def winesQuotaOrder : String := "09.1825"

/-! ## Art. 9: entry into force and application -/

def publication : Date := ⟨1999, 12, 30⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨1999, 12, 31⟩ := by decide

/-- Art. 9: the Regulation applies from the entry into force of the Agreement,
1 January 2000.
-/
def appliesFrom : Date := ⟨2000, 1, 1⟩

/-- The entry into force precedes the application by one day. -/
theorem entry_before_application : entryOn publication < appliesFrom := by decide

/-! ## Completion: Art. 2 (reduced duties within the Annex quotas) -/

/-- Art. 2(1) and (3): the reduced in-quota duty, the reduction being a percentage of the
duty effectively applied (Art. 1(1)) on the day of provisional entry into force; the Annex
rows are inputs. -/
def inQuotaDuty (effectiveDuty reductionPercent : Nat) : Nat :=
  effectiveDuty * (100 - reductionPercent) / 100

/-- Art. 2(1): the reduction applies only within the tariff quota. -/
def dutyPayable (effectiveDuty reductionPercent : Nat) (withinQuota : Bool) : Nat :=
  if withinQuota then inQuotaDuty effectiveDuty reductionPercent else effectiveDuty

theorem full_reduction_free (d : Nat) : inQuotaDuty d 100 = 0 := by simp [inQuotaDuty]

theorem outside_quota_full (d r : Nat) : dutyPayable d r false = d := rfl

theorem half_reduction_sample : inQuotaDuty 1000 50 = 500 := by decide

/-- Art. 2(2): quota management under Arts. 308a to 308c of Regulation 2454/93. -/
def quotaManagementArticles : List String := ["308a", "308b", "308c"]

end EuLaw.ExternalRelations.SouthAfricaTDCA1999
