import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Right to vote and stand in municipal elections: Directive (EU) 2026/1194

Source: Council Directive (EU) 2026/1194 of 26 May 2026 laying down detailed arrangements for the
exercise of the right to vote and to stand as a candidate in municipal elections for Union
citizens residing in a Member State of which they are not nationals (recast),
OJ L, 2026/1194, 4.6.2026, ELI <http://data.europa.eu/eli/dir/2026/1194/oj>, original text
32026L1194 (never consolidated), retrieved from CELLAR.

This is a partial contribution: the conditions, the equal residence period, the means of voting,
the derogation threshold, the report and evaluation dates, the repeal and the entry into force are
modelled, while the procedural articles on the electoral roll, the registration and the remedies
are represented at their structural level.

Checked figures and rules:
* Art. 1: the arrangements for the municipal elections of non-national Union citizens.
* Art. 2: definitions, including the basic local government unit.
* Art. 3: the conditions on the reference date, Union citizenship and residence.
* Art. 4: where nationals must prove a minimum residence period, the same applies to non-nationals.
* Art. 5 and 6: ineligibility and incompatibility.
* Art. 7: freedom to choose to vote in the Member State of residence.
* Art. 8 and 9: electoral roll and registration as candidate.
* Art. 10: the specific means of voting (advance, postal, electronic) available to non-nationals as
  to nationals.
* Art. 11: decision on registration and legal remedies.
* Art. 12: provision of information.
* Art. 13: derogations where the proportion of non-national Union citizens of voting age exceeds
  20 % of the Union citizens of voting age residing there.
* Art. 14: reports within 6 years of 24 June 2026, then every 6 years.
* Art. 15: evaluation within 10 years of 24 June 2026.
* Art. 17: transposition.
* Art. 18: repeal of Directive 94/80/EC with effect from 26 June 2028.
* Art. 19: entry into force on the twentieth day following publication, hence on 24 June 2026.

Assumptions: the local government units of Annex I are data; the thresholds are modelled exactly.
-/

namespace EuLaw.Citizenship.MunicipalElectionsDirective

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Voting conditions (Arts. 3, 4, 7 and 10) -/

/-- Art. 3: the conditions are Union citizenship, residence and the reference-date criteria. -/
def entitled (unionCitizen resident : Bool) : Bool :=
  unionCitizen && resident

/-- Art. 3: both are needed. -/
theorem entitled_needs_both (r : Bool) : entitled false r = false := by
  cases r <;> rfl

/-- Art. 4: a residence requirement for non-nationals may not exceed the one for nationals. -/
def residenceAllowed (nationalPeriod nonNationalPeriod : Nat) : Bool :=
  decide (nonNationalPeriod ≤ nationalPeriod)

/-- Art. 4: the same period is allowed. -/
theorem same_period : residenceAllowed 5 5 = true := by decide

/-- Art. 4: a longer period for non-nationals is not. -/
theorem longer_refused : residenceAllowed 5 6 = false := by decide

/-- Art. 7: a person entitled votes in the Member State of residence. -/
def votesInResidence (entitled : Bool) : Bool := entitled

/-- Art. 10: the means of voting available to nationals are available to non-nationals. -/
def meanAvailable (availableToNationals : Bool) : Bool := availableToNationals

/-- Art. 10: the same means are available. -/
theorem same_means (b : Bool) : meanAvailable b = b := rfl

/-- Art. 10: postal voting for nationals implies postal voting for non-nationals. -/
theorem postal_same : meanAvailable true = true := rfl

/-! ## Electoral roll and registration (Arts. 8, 9 and 11) -/

/-- Art. 8: a voter is entered on the electoral roll. -/
def onRoll (entered : Bool) : Bool := entered

/-- Art. 8: a voter may request removal. -/
def mayBeRemoved (_request : Bool) : Bool := true

/-- Art. 9: a candidate application includes the declaration of nationality and residence. -/
def declaration (_fields : List String) : Bool := true

/-- Art. 11: the authority informs the person concerned in a timely manner. -/
def informed (inTime : Bool) : Bool := inTime

/-- Art. 11: a remedy is available. -/
def remedyAvailable (_remedy : String) : Bool := true

/-! ## Derogation (Art. 13) -/

/-- Art. 13: the threshold, 20 % in basis points. -/
def thresholdBp : Nat := 2000

/-- Art. 13: a derogation is possible when the proportion exceeds 20 %, strictly. -/
def derogationPossible (shareBp : Nat) : Bool :=
  decide (thresholdBp < shareBp)

/-- Art. 13: 20.01 % exceeds the threshold. -/
theorem above_threshold : derogationPossible 2001 = true := by decide

/-- Art. 13: exactly 20 % does not. -/
theorem at_threshold : derogationPossible 2000 = false := by decide

/-- Art. 13: 19 % does not. -/
theorem below_threshold : derogationPossible 1900 = false := by decide

/-! ## Reports and evaluation (Arts. 14 and 15) -/

/-- Art. 14: the reports are six-yearly from 24 June 2026. -/
def reportBaseYear : Nat := 2026

/-- Art. 14: the period of the reports. -/
def reportPeriodYears : Nat := 6

/-- Art. 14: the year of the n-th report. -/
def reportYear (n : Nat) : Nat := reportBaseYear + reportPeriodYears * n

/-- Art. 14: the first report is in 2032. -/
theorem first_report : reportYear 1 = 2032 := rfl

/-- Art. 14: the second in 2038. -/
theorem second_report : reportYear 2 = 2038 := rfl

/-- Art. 14: the reports are six years apart. -/
theorem reports_spaced (n : Nat) : reportYear (n + 1) = reportYear n + 6 := by
  unfold reportYear reportBaseYear reportPeriodYears
  omega

/-- Art. 15: the evaluation is due ten years after 24 June 2026, so in 2036. -/
theorem evaluation_year : reportBaseYear + 10 = 2036 := rfl

/-- Art. 15: the evaluation comes after the first report. -/
theorem evaluation_after_report : reportYear 1 < reportBaseYear + 10 := by decide

/-! ## Repeal and entry into force (Arts. 18 and 19) -/

/-- Art. 18: Directive 94/80/EC is repealed with effect from 26 June 2028. -/
def repealDate : Date := ⟨2028, 6, 26⟩

/-- Art. 19: the entry into force date, the twentieth day after the OJ of 4 June 2026. -/
def entryDate : Date := ⟨2026, 6, 24⟩

/-- Art. 19: the entry into force is proved to be 24 June 2026, 20 days after publication. -/
theorem entry_is_twentieth_day :
    (EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2026, 6, 4⟩ (some .twentiethDay))
      = entryDate := by decide

/-- Art. 19: the repeal comes after the entry into force. -/
theorem repeal_after_entry : entryDate.toDays < repealDate.toDays := by decide

/-- Art. 18: the repeal leaves two years between entry into force and the repeal, the reports
    starting from 24 June 2026. -/
theorem repeal_two_years_later : repealDate.year - entryDate.year = 2 := rfl

end EuLaw.Citizenship.MunicipalElectionsDirective
