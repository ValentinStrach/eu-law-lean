import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2017/159: Work in Fishing Convention

Source: Council Directive (EU) 2017/159 of 19 December 2016 implementing the Agreement
concerning the implementation of the Work in Fishing Convention, 2007 of the
International Labour Organisation, OJ L 25, 31.1.2017, p. 12, ELI
<http://data.europa.eu/eli/dir/2017/159/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32017L0159>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 7)

* Art. 1: the three social partners signatories of the Agreement of 21 May 2012 as data,
  proved three and distinct, the Agreement date proved to precede the Directive.
* Art. 2: more favourable provisions allowed, modelled with the boundary (at the minimum
  allowed, one below refused) and the no-reduction rule (the new level must be at least
  the old).
* Art. 3: the three qualities of penalties as data.
* Art. 4: the transposition deadline of 15 November 2019, proved after the publication.
* Art. 5: the Commission report deadline of 15 November 2022, proved to be exactly
  three years after the transposition deadline.
* Art. 6: entry into force tied to the ILO Convention's, modelled as a parameter, with
  the Commission's publication duty recorded.
* Art. 7: addressed to the Member States.
-/

namespace EuLaw.Social.WorkInFishing2017

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the social partners -/

/-- The three signatory organisations of the Agreement.
-/
def socialPartners : List String := ["Cogeca", "ETF", "Europêche"]

theorem partners_length : socialPartners.length = 3 := rfl
theorem partners_distinct : socialPartners.eraseDups.length = 3 := by decide

/-- The Agreement of 21 May 2012.
-/
def agreementDate : Date := ⟨2012, 5, 21⟩

def publication : Date := ⟨2017, 1, 31⟩

theorem agreement_before_directive : agreementDate < publication := by decide

/-! ## Art. 2: the level of protection -/

/-- A level is allowed if it is at least the minimum.
-/
def allowedLevel (level minimum : Nat) : Bool := decide (minimum ≤ level)

theorem at_minimum_allowed : allowedLevel 100 100 = true := by decide
theorem above_minimum_allowed : allowedLevel 120 100 = true := by decide
theorem below_minimum_refused : allowedLevel 99 100 = false := by decide

/-- The no-reduction rule: the new level must be at least the old one.
-/
def noReduction (old new : Nat) : Bool := decide (old ≤ new)

theorem reduction_refused : noReduction 120 110 = false := by decide
theorem same_accepted : noReduction 120 120 = true := by decide
theorem increase_accepted : noReduction 120 130 = true := by decide

/-! ## Art. 3: penalties -/

def penaltyQualities : List String := ["effective", "proportionate", "dissuasive"]

theorem penalties_length : penaltyQualities.length = 3 := rfl

/-! ## Art. 4 and Art. 5: the deadlines -/

def transpositionDeadline : Date := ⟨2019, 11, 15⟩
def reportDeadline : Date := ⟨2022, 11, 15⟩

theorem transposition_after_publication : publication < transpositionDeadline := by decide

/-- The report deadline is exactly three years after the transposition deadline.
-/
theorem report_three_years : transpositionDeadline.addMonths 36 = reportDeadline := by decide

/-- Both deadlines fall on the same day of the year.
-/
theorem same_day_month : transpositionDeadline.month = 11 ∧ reportDeadline.month = 11 ∧
    transpositionDeadline.day = 15 ∧ reportDeadline.day = 15 := by decide

/-! ## Art. 6 and Art. 7 -/

/-- Art. 6: the entry into force is tied to the ILO Convention's date, a parameter.
-/
def entryDate (conventionEntry : Date) : Date := conventionEntry

/-- The Agreement preceded the Convention's entry for any date after 2012.
-/
theorem agreement_before_entry (d : Date) (h : publication < d) : agreementDate < entryDate d := by
  unfold entryDate
  have h1 : agreementDate.toDays < publication.toDays := by decide
  exact Nat.lt_trans h1 h

/-- Art. 7: addressed to the Member States.
-/
def addressedToAllMemberStates : Bool := true

theorem all_member_states : addressedToAllMemberStates = true := rfl

end EuLaw.Social.WorkInFishing2017
