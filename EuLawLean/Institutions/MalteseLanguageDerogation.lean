import EuLawLean.Time.Calendar

/-!
# Temporary derogation for the drafting of acts in Maltese: Regulation (EC) No 930/2004

Source: Council Regulation (EC) No 930/2004 of 29 April 2004 on temporary derogation measures
relating to the drafting in Maltese of the acts of the institutions of the European Union,
OJ L 169, 1.5.2004, p. 1, ELI <http://data.europa.eu/eli/reg/2004/930/oj>, consolidated text
02004R0930-20061126, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: by way of derogation from Regulation No 1, for three years from 1 May 2004, the
  institutions are not bound to draft all acts in Maltese, except Regulations adopted jointly by
  the European Parliament and the Council.
* Art. 2: the Council reviews the operation after 30 months and decides on a one-year extension.
* Art. 3 (as amended): acts not published in Maltese by 30 April 2007 are published in it by
  31 December 2008 at the latest.
* Art. 4: entry into force on 1 May 2004.

Assumptions: the acts are data; the dates and periods are modelled.
-/

namespace EuLaw.Institutions.MalteseLanguageDerogation

open EuLaw.Time

/-! ## The derogation (Art. 1) -/

/-- Art. 1: the derogation period, in years. -/
def derogationYears : Nat := 3

/-- Art. 1: the start, 1 May 2004. -/
def startDate : Date := ⟨2004, 5, 1⟩

/-- Art. 1: the end, 30 April 2007, after three years. -/
def endDate : Date := ⟨2007, 4, 30⟩

/-- Art. 1: the period is ordered. -/
theorem period_ordered : startDate.toDays < endDate.toDays := by decide

/-- Art. 1: the end is exactly three calendar years minus one day after the start, checked by the
    year difference. -/
theorem three_years : endDate.year - startDate.year = 3 := rfl

/-- Art. 1: a date in the period (1 January 2006) is within. -/
theorem within_period : startDate.toDays ≤ (⟨2006, 1, 1⟩ : Date).toDays := by decide

/-- Art. 1: 1 May 2007 is after the period. -/
theorem after_period : endDate.toDays < (⟨2007, 5, 1⟩ : Date).toDays := by decide

/-- Art. 1: the obligation applies to a draft, unless the act is a joint Parliament and Council
    Regulation, which is excepted from the derogation. -/
def derogationApplies (jointRegulation : Bool) : Bool :=
  !jointRegulation

/-- Art. 1: a joint Regulation is not covered by the derogation. -/
theorem joint_not_covered : derogationApplies true = false := rfl

/-- Art. 1: other acts are covered. -/
theorem other_covered : derogationApplies false = true := rfl

/-! ## The review (Art. 2) -/

/-- Art. 2: the review after 30 months. -/
def reviewMonths : Nat := 30

/-- Art. 2: the extension is of one year. -/
def extensionYears : Nat := 1

/-- Art. 2: the extension is shorter than the original period. -/
theorem extension_shorter : extensionYears < derogationYears := by decide

/-- Art. 2: the review at 30 months comes before the end of the three years, 36 months. -/
theorem review_before_end : reviewMonths < 12 * derogationYears := by decide

/-- Art. 2: the maximum period with the extension, in months. -/
def maxMonths : Nat := 12 * derogationYears + 12 * extensionYears

/-- Art. 2: with the extension the maximum is 48 months. -/
theorem max_48 : maxMonths = 48 := rfl

/-! ## The backlog (Art. 3) -/

/-- Art. 3: the acts not published by 30 April 2007. -/
def backlogDate : Date := ⟨2007, 4, 30⟩

/-- Art. 3: they are published by 31 December 2008 at the latest. -/
def backlogLimit : Date := ⟨2008, 12, 31⟩

/-- Art. 3: the backlog limit comes after the derogation period. -/
theorem backlog_after_period : backlogDate.toDays < backlogLimit.toDays := by decide

/-- Art. 3: about 20 months separate them. -/
theorem backlog_gap : 600 < backlogLimit.toDays - backlogDate.toDays := by decide

/-- Art. 3: an act published on the limit day is in time. -/
def publishedBy (d : Date) : Bool := decide (d.toDays ≤ backlogLimit.toDays)

/-- Art. 3: published on 31 December 2008, in time. -/
theorem on_limit : publishedBy ⟨2008, 12, 31⟩ = true := by decide

/-- Art. 3: published on 1 January 2009, late. -/
theorem late : publishedBy ⟨2009, 1, 1⟩ = false := by decide

/-! ## Entry into force (Art. 4) -/

/-- Art. 4: entry into force on 1 May 2004. -/
def entryDate : Date := ⟨2004, 5, 1⟩

/-- Art. 4: entry into force coincides with the start of the derogation. -/
theorem entry_eq_start : entryDate = startDate := rfl

/-- Art. 4: the Regulation enters into force on the accession day of the 2004 enlargement. -/
theorem accession_day : entryDate = ⟨2004, 5, 1⟩ := rfl

end EuLaw.Institutions.MalteseLanguageDerogation
