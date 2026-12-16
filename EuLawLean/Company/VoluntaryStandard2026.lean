import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Voluntary sustainability reporting standard and value chain cap:
Commission Delegated Regulation (EU) 2026/1560

Source: Commission Delegated Regulation (EU) 2026/1560 supplementing Directive 2013/34/EU
of the European Parliament and of the Council by establishing a sustainability reporting
standard for voluntary use and the value chain cap, OJ L 2026/1560, 21.9.2026, ELI
<http://data.europa.eu/eli/reg_del/2026/1560/oj>, original text, retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): `value chain cap` means the upper limit of sustainability information which
  undertakings subject to Arts. 19a and 29a of Directive 2013/34/EU may require from
  value-chain undertakings not exceeding an average of 1 000 employees during the
  preceding financial year on their balance sheet date.
* Art. 2(1): undertakings not subject to the mandatory reporting may disclose
  sustainability information under the voluntary standard of Annex I.
* Art. 2(2): they may also use the practical guidance provided by EFRAG.
* Art. 3(1): the voluntary standard establishes the value chain cap for the undertakings
  subject to mandatory reporting.
* Art. 3(2): the cap comprises only the datapoints of Annex II.
* Art. 4: entry into force on the third day following publication (OJ of
  21 September 2026, so 24 September 2026); Art. 3 applies from financial years beginning
  on or after 1 January 2027.

Assumptions: none. Not modelled: the content of the Annexes (the standard's datapoints,
the cap's datapoints).
-/

namespace EuLaw.Company.VoluntaryStandard2026

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Value chain cap (Arts. 1 and 3) -/

/-- Art. 1(1): the employee threshold of the cap, 1 000. -/
def capEmployeeThreshold : Nat := 1000

/-- Art. 1(1): whether the cap covers a value-chain undertaking by its average number of employees. -/
def capCovers (employees : Nat) : Bool := decide (employees ≤ capEmployeeThreshold)

/-- Art. 1(1): 1 000 employees are covered. -/
theorem cap_at_threshold : capCovers 1000 = true := by decide

/-- Art. 1(1): 1 001 are not. -/
theorem cap_above : capCovers 1001 = false := by decide

/-- Art. 1(1) and 3(1): the cap, as an upper limit, never exceeds the datapoints of Annex II: a requested
    datapoint is covered only if it is listed there. -/
def mayRequire (annexII : List String) (datapoint : String) : Bool := annexII.contains datapoint

/-- Art. 3(2): a listed datapoint may be required. -/
theorem listed_required : mayRequire ["revenue", "employees"] "revenue" = true := rfl

/-- Art. 3(2): an unlisted one may not. -/
theorem unlisted_refused : mayRequire ["revenue", "employees"] "scope3" = false := rfl

/-- Art. 3(2): the cap is exactly the Annex II list: two examples give two allowed datapoints. -/
theorem cap_is_annexII :
    (["revenue", "employees"].filter (mayRequire ["revenue", "employees"])).length = 2 := by
  decide

/-! ## Voluntary reporting (Art. 2) -/

/-- Art. 2(1): the voluntary standard is open to undertakings outside the mandatory scope. -/
def voluntaryAllowed (inMandatoryScope : Bool) : Bool := !inMandatoryScope

/-- Art. 2(1): an out-of-scope undertaking may report voluntarily. -/
theorem voluntary_out : voluntaryAllowed false = true := rfl

/-- Art. 2(1): an in-scope one is under the mandatory regime instead. -/
theorem mandatory_instead : voluntaryAllowed true = false := rfl

/-- Art. 2: the two annexes: the voluntary standard (I) and the cap datapoints (II). -/
def annexes : List String := ["I: voluntary standard", "II: value chain cap datapoints"]

/-- Art. 2 and Art. 3: two annexes. -/
theorem annex_count : annexes.length = 2 := rfl

/-! ## Entry into force and application (Art. 4) -/

/-- Art. 4: publication in the Official Journal on 21 September 2026. -/
def published : Date := ⟨2026, 9, 21⟩

/-- Art. 4: entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 4: the Regulation entered into force on 24 September 2026. -/
theorem entry_eq : entryDate = ⟨2026, 9, 24⟩ := by decide

/-- Art. 4: the cap applies from financial years beginning on 1 January 2027. -/
def capAppliesFrom : Date := ⟨2027, 1, 1⟩

/-- Art. 4: whether a financial year beginning on a date is covered by the cap. -/
def capYearCovered (start : Date) : Bool := decide (capAppliesFrom.toDays ≤ start.toDays)

/-- Art. 4: the year beginning on 1 January 2027 is covered. -/
theorem covered_2027 : capYearCovered ⟨2027, 1, 1⟩ = true := by decide

/-- Art. 4: the year beginning on 31 December 2026 is not. -/
theorem not_covered_2026 : capYearCovered ⟨2026, 12, 31⟩ = false := by decide

/-- Art. 4: the cap's application follows entry into force. -/
theorem cap_after_entry : entryDate.toDays < capAppliesFrom.toDays := by decide

end EuLaw.Company.VoluntaryStandard2026
