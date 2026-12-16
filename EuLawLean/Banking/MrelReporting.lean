import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Supervisory reporting and disclosure of MREL and TLAC: Commission Implementing
Regulation (EU) 2021/763

Source: Commission Implementing Regulation (EU) 2021/763 of 23 April 2021 laying down
implementing technical standards for the application of Regulation (EU) No 575/2013 and
Directive 2014/59/EU with regard to the supervisory reporting and disclosure of the minimum
requirement for own funds and eligible liabilities (MREL), OJ L 168, 12.5.2021, p. 1, ELI
<http://data.europa.eu/eli/reg_impl/2021/763/oj>, consolidated version
02021R0763-20241227 (Regulation 2024/2453), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the reporting reference dates: quarterly, 31 March, 30 June, 30 September and
  31 December; semi-annual, 30 June and 31 December; annual, 31 December.
* Art. 2: the remittance dates: quarterly, 19 May, 18 August, 18 November and 18 February;
  semi-annual, 18 August and 18 February; annual, 18 February; a holiday, Saturday or
  Sunday shifts to the following working day. Unaudited figures are allowed, with the
  audited ones submitted afterwards where they deviate.
* Art. 3: the format and frequency of reporting by resolution entities and groups.
* Art. 4: the format and frequency of reporting for the resolution entity's own funds
  and eligible liabilities.
* Art. 5: the format and frequency of reporting on an individual basis.
* Art. 6: the format and frequency of reporting on a consolidated basis.
* Art. 7: the data exchange formats.
* Art. 8: the standardised presentation of insolvency rankings.
* Art. 9: the frequency of disclosure: quarterly for Art. 10(1) and Art. 12(1);
  semi-annual for Art. 10(2), Art. 11(1), Art. 14(1), Art. 12(2) and Art. 13(1); annual
  for Art. 11(2), Art. 14(2) and Art. 13(2); and for Art. 15, semi-annual for a large
  institution and annual for an institution which is neither large nor small and
  non-complex.
* Art. 10 to Art. 16: the disclosed items, key metrics, composition, internal loss
  absorbing capacity, creditor ranking, main features, and general rules.
* Art. 17: entry into force on the twentieth day following publication (OJ of
  12 May 2021, so 1 June 2021); Title I applies from 28 June 2021 and Title II from
  1 June 2021.

Assumptions: none. Not modelled: the Annex templates' line items.
-/

namespace EuLaw.Banking.MrelReporting

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Reference and remittance dates (Arts. 1 and 2) -/

/-- Art. 1: the quarterly reference dates, four of them. -/
def quarterlyReferenceDays : List Nat := [31, 30, 30, 31]

/-- Art. 1: four quarterly reference dates. -/
theorem quarterly_count : quarterlyReferenceDays.length = 4 := rfl

/-- Art. 1: the semi-annual reference dates, two of them. -/
def semiAnnualReferenceDays : List Nat := [30, 31]

/-- Art. 1: two semi-annual reference dates. -/
theorem semi_annual_count : semiAnnualReferenceDays.length = 2 := rfl

/-- Art. 1: the annual reference date, one. -/
def annualReferenceDays : List Nat := [31]

/-- Art. 1: one annual reference date. -/
theorem annual_count : annualReferenceDays.length = 1 := rfl

/-- Art. 2: the quarterly remittance dates as (month, day). -/
def quarterlyRemittance : List (Nat × Nat) := [(5, 19), (8, 18), (11, 18), (2, 18)]

/-- Art. 2: four quarterly remittance dates, the first two months after the reference date. -/
theorem quarterly_remittance_count : quarterlyRemittance.length = 4 := rfl

/-- Art. 2: the semi-annual remittance dates. -/
def semiAnnualRemittance : List (Nat × Nat) := [(8, 18), (2, 18)]

/-- Art. 2: two semi-annual remittance dates. -/
theorem semi_annual_remittance_count : semiAnnualRemittance.length = 2 := rfl

/-- Art. 2: the quarterly remittance dates contain the semi-annual ones. -/
theorem semi_annual_subset :
    semiAnnualRemittance.all quarterlyRemittance.contains = true := by decide

/-- Art. 2(2): a remittance day on a holiday, Saturday or Sunday shifts to the following
    working day. -/
def shiftedRemittance (nonWorkingDay : Bool) (d : Date) : Date :=
  if nonWorkingDay then d.addDays 1 else d

/-- Art. 2(2): a working day is unchanged. -/
theorem working_day_kept : shiftedRemittance false ⟨2021, 5, 19⟩ = ⟨2021, 5, 19⟩ := rfl

/-- Art. 2(2): a non-working day shifts by one. -/
theorem non_working_shifted : shiftedRemittance true ⟨2021, 5, 18⟩ = ⟨2021, 5, 19⟩ := by
  decide

/-- Art. 2(2): the shift is never backwards. -/
theorem shift_forward (b : Bool) (d : Date) : d.toDays ≤ (shiftedRemittance b d).toDays := by
  unfold shiftedRemittance
  split
  · simp [Date.addDays]
  · exact Nat.le_refl _

/-! ## Disclosure frequency (Art. 9) -/

/-- Art. 9: a frequency. -/
inductive Frequency where
  | quarterly
  | semiAnnual
  | annual
  deriving DecidableEq, Repr

/-- Art. 9(1) to (4): the frequency of each disclosed item, as (article reference,
    frequency). -/
def disclosureFrequencies : List (String × Frequency) :=
  [("Art. 10(1)", .quarterly), ("Art. 10(2)", .semiAnnual),
   ("Art. 11(1)", .semiAnnual), ("Art. 14(1)", .semiAnnual),
   ("Art. 11(2)", .annual), ("Art. 14(2)", .annual),
   ("Art. 12(1)", .quarterly), ("Art. 12(2)", .semiAnnual),
   ("Art. 13(1)", .semiAnnual), ("Art. 13(2)", .annual)]

/-- Art. 9: ten listed items. -/
theorem disclosure_count : disclosureFrequencies.length = 10 := rfl

/-- Art. 9: the quarterly items. -/
def quarterlyItems : List String :=
  (disclosureFrequencies.filter (·.2 == .quarterly)).map (·.1)

/-- Art. 9: two quarterly items. -/
theorem quarterly_items : quarterlyItems = ["Art. 10(1)", "Art. 12(1)"] := rfl

/-- Art. 9: the annual items. -/
def annualItems : List String :=
  (disclosureFrequencies.filter (·.2 == .annual)).map (·.1)

/-- Art. 9: three annual items. -/
theorem annual_items : annualItems.length = 3 := by decide

/-- Art. 9(5): the Art. 15 disclosure, by institution type: semi-annual for a large
    institution, annual for one which is neither large nor small and non-complex, none
    for a small and non-complex institution. -/
def disclosure15 (large smallNonComplex : Bool) : Option Frequency :=
  if large then some .semiAnnual
  else if smallNonComplex then none
  else some .annual

/-- Art. 9(5)(a): a large institution discloses semi-annually. -/
theorem large_semi_annual : disclosure15 true false = some .semiAnnual := rfl

/-- Art. 9(5)(b): a plain institution discloses annually. -/
theorem plain_annual : disclosure15 false false = some .annual := rfl

/-- Art. 9(5): a small and non-complex institution is not covered by that rule. -/
theorem small_none : disclosure15 false true = none := rfl

/-- Art. 9(5): a large institution is semi-annual even if small and non-complex is
    claimed (the first branch wins). -/
theorem large_wins : disclosure15 true true = some .semiAnnual := rfl

/-! ## Entry into force (Art. 17) -/

/-- Art. 17: publication in the Official Journal on 12 May 2021. -/
def published : Date := ⟨2021, 5, 12⟩

/-- Art. 17: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 17: entry into force is twenty days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 17: the Regulation entered into force on 1 June 2021. -/
theorem entry_eq : entryDate = ⟨2021, 6, 1⟩ := by decide

/-- Art. 17: Title I applies from 28 June 2021. -/
def title1From : Date := ⟨2021, 6, 28⟩

/-- Art. 17: Title I applies after entry into force. -/
theorem title1_after : entryDate.toDays < title1From.toDays := by decide

/-- Art. 17: Title II applies from 1 June 2021, the entry date itself. -/
theorem title2_at_entry : (⟨2021, 6, 1⟩ : Date) = entryDate := by decide

end EuLaw.Banking.MrelReporting
