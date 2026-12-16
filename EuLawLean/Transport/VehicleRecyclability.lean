import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Vehicle type-approval on reusability, recyclability and recoverability: Directive 2005/64/EC

Source: Directive 2005/64/EC of the European Parliament and of the Council of 26 October 2005
on the type-approval of motor vehicles with regard to their reusability, recyclability and
recoverability and amending Council Directive 70/156/EEC, OJ L 310, 25.11.2005, p. 10, CELEX
32005L0064, ELI <https://eur-lex.europa.eu/eli/dir/2005/64/oj>, consolidated version
02005L0064-20090203 (amended by Commission Directive 2009/1/EC), retrieved from CELLAR on
16 December 2026.

Checked figures and rules:
* Art. 1: the type-approval provisions for vehicles whose component parts and materials
  reach the minimum percentages of Annex I, with no safety or environmental hazard from reuse.
* Art. 2: vehicles of categories M1 and N1 of Directive 70/156/EEC and new or reused
  component parts.
* Art. 3: exemptions for special purpose vehicles, multi-stage-built N1 vehicles whose base
  complies, and small-series vehicles.
* Art. 4: twenty definitions, including the reference vehicle (the most problematic version),
  the recyclability rate (R cyc) and the recoverability rate (R cov).
* Art. 5: type-approval only for complying vehicle types, with the manufacturer's technical
  information, the Annex II information document and the Annex III certificate model.
* Art. 6: a preliminary assessment of the manufacturer's arrangements, a certificate of
  compliance, the verification of Art. 4(2)(a) of Directive 2000/53/EC, the strategy and its
  model, and the certificate valid for no less than two years with extension of two years or
  a new certificate after significant changes.
* Art. 7: the component parts of Annex V are deemed non-reusable for the rates and may not
  be reused.
* Art. 8: amendments to Directive 70/156/EEC (Annex VI).
* Art. 9: amendments adapted to technical progress by the committee procedure.
* Art. 10: from 15 December 2006, no refusal of type-approval and no prohibition of
  registration, sale or entry into service for a complying type; from 15 December 2008,
  refusal of EC and national type-approval for a non-complying type; from 15 July 2010,
  invalid certificates of conformity and refusal of registration, sale or entry into service;
  Art. 7 applies from 15 December 2006.
* Art. 11: transposition by 15 December 2006 and application from that date.
* Art. 12: entry into force on the twentieth day following publication (OJ of 25 November
  2005, so 15 December 2005).
* Art. 13: addressed to the Member States.
* Annex I: M1 and N1 vehicles reusable and/or recyclable to at least 85 % by mass and
  reusable and/or recoverable to at least 95 % by mass; the ISO 22628:2002 data presentation
  form and calculation method; reference vehicles selected on bodywork, trim levels and
  optional equipment; tyres considered recyclable; masses in kg with one decimal and rates
  in percent with one decimal, rounded down if the following figure is 0 to 4 and up if 5 to
  9; checks of coherence with the strategy of the certificate of compliance.

Assumptions:
* The rates are in tenths of a percent (85 % is 850), and the rounding rule is modelled on
  hundredths of a percent to tenths.
* The categories, the exemptions and the selection criteria are closed lists.
* Dates are calendar days.

Not modelled: Annexes II to VI (information document, certificate models, assessment details
and the amendments to Directive 70/156/EEC).
-/

namespace EuLaw.Transport.VehicleRecyclability

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: scope -/

/-- The vehicle categories of Directive 70/156/EEC, a sample. -/
inductive VehicleCategory where
  | m1
  | m2
  | m3
  | n1
  | n2
  | n3
  deriving DecidableEq, Repr

/-- Art. 2: only M1 and N1 vehicles are covered. -/
def inScope : VehicleCategory → Bool
  | .m1 => true
  | .n1 => true
  | _ => false

/-- Art. 2: M1 is in scope. -/
theorem m1_in_scope : inScope .m1 = true := rfl

/-- Art. 2: N1 is in scope. -/
theorem n1_in_scope : inScope .n1 = true := rfl

/-- Art. 2: M2 is not. -/
theorem m2_out_scope : inScope .m2 = false := rfl

/-! ## Arts. 3 and 4: exemptions and definitions -/

/-- Art. 3: the exemptions, (a) to (c). -/
def exemptions : List String :=
  ["special purpose vehicles", "multi-stage N1 with a complying base vehicle",
    "small-series vehicles"]

/-- Art. 3: three exemptions. -/
theorem exemption_count : exemptions.length = 3 := rfl

/-- Art. 4: twenty definitions. -/
def definitionCount : Nat := 20

/-- Art. 4: the count is 20. -/
theorem twenty_definitions : definitionCount = 20 := rfl

/-! ## Annex I: minimum rates -/

/-- Annex I point 1: the minimum recyclability, in tenths of a percent. -/
def recyclabilityMin : Nat := 850

/-- Annex I point 1: the minimum recoverability, in tenths of a percent. -/
def recoverabilityMin : Nat := 950

/-- Annex I point 1: both minima are met. -/
def meetsRates (recyclable recoverable : Nat) : Bool :=
  decide (recyclabilityMin ≤ recyclable) && decide (recoverabilityMin ≤ recoverable)

/-- Annex I: 84,9 % is below the recycling minimum. -/
theorem below_recycling : meetsRates 849 950 = false := rfl

/-- Annex I: exactly 85 % is enough. -/
theorem at_recycling : meetsRates 850 950 = true := rfl

/-- Annex I: 94,9 % is below the recovery minimum. -/
theorem below_recovery : meetsRates 850 949 = false := rfl

/-- Annex I: the recoverability rate of a vehicle meeting 85 % recycling must also reach
    95 %. -/
theorem recovery_higher : recyclabilityMin < recoverabilityMin := by decide

/-- Art. 7 and Annex I: a non-reusable part contributes nothing to the rates. -/
def contribution (nonReusable : Bool) (mass : Nat) : Nat :=
  if nonReusable then 0 else mass

/-- Art. 7: a non-reusable part counts as zero. -/
theorem non_reusable_contributes_nothing (m : Nat) : contribution true m = 0 := rfl

/-- Art. 7: a reusable part counts with its mass. -/
theorem reusable_contributes (m : Nat) : contribution false m = m := rfl

/-- Annex I point 7: rounding of a rate in hundredths of a percent to tenths, down below 5
    and up from 5. -/
def roundTenth (hundredths : Nat) : Nat :=
  if hundredths % 10 < 5 then hundredths / 10 else hundredths / 10 + 1

/-- Annex I point 7: 85,4 % rounds down to 85,4 (in tenths, 854 to 85). -/
theorem round_down : roundTenth 854 = 85 := rfl

/-- Annex I point 7: 85,5 % rounds up to 86. -/
theorem round_up : roundTenth 855 = 86 := rfl

/-- Annex I point 7: an exact tenth is unchanged. -/
theorem round_exact : roundTenth 850 = 85 := rfl

/-- Annex I point 6: tyres are considered recyclable. -/
def tyresRecyclable : Bool := true

/-- Annex I point 6: tyres count as recyclable. -/
theorem tyres_count : tyresRecyclable = true := rfl

/-- Annex I point 4: the criteria for selecting reference vehicles. -/
def selectionCriteria : List String :=
  ["type of bodywork", "trim levels", "optional equipment"]

/-- Annex I point 4: three criteria. -/
theorem criterion_count : selectionCriteria.length = 3 := rfl

/-- Annex I point 2: the calculation follows ISO 22628:2002. -/
def standardUsed (iso22628 : Bool) : Bool := iso22628

/-! ## Art. 6: certificate of compliance -/

/-- Art. 6(6): the certificate is valid at least two years. -/
def certificateYears : Nat := 2

/-- Art. 6(6): validity of at least the two years. -/
def certificateValid (years : Nat) : Bool := decide (certificateYears ≤ years)

/-- Art. 6(6): at two years, valid. -/
theorem cert_at_2 : certificateValid 2 = true := rfl

/-- Art. 6(6): at one year, not. -/
theorem cert_at_1 : certificateValid 1 = false := rfl

/-- Art. 6(8): the extension is two more years. -/
def extensionYears : Nat := 2

/-- Art. 6(6): a certificate with an extension lasts four years. -/
theorem extended_total : certificateYears + extensionYears = 4 := rfl

/-! ## Arts. 10 to 12: dates -/

/-- Art. 10(1): 15 December 2006, no refusal for a complying type. -/
def firstDate : Date := ⟨2006, 12, 15⟩

/-- Art. 10(2): 15 December 2008, refusal for a non-complying type. -/
def secondDate : Date := ⟨2008, 12, 15⟩

/-- Art. 10(3): 15 July 2010, registration refused. -/
def thirdDate : Date := ⟨2010, 7, 15⟩

/-- Art. 10: the three dates are strictly increasing. -/
theorem dates_increasing :
    firstDate.toDays < secondDate.toDays ∧ secondDate.toDays < thirdDate.toDays := by
  decide

/-- Art. 11(1): the transposition deadline. -/
def transposition : Date := ⟨2006, 12, 15⟩

/-- Art. 11(1): it is the first type-approval date. -/
theorem transposition_is_first : transposition = firstDate := rfl

/-- Publication in the Official Journal (OJ L 310, 25.11.2005, p. 10). -/
def published : Date := ⟨2005, 11, 25⟩

/-- Art. 12: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 12: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 12: entry into force on 15 December 2005. -/
theorem inForce_day : inForce.toDays = (⟨2005, 12, 15⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 12: entry into force precedes the first type-approval date. -/
theorem entry_before_dates : inForce.toDays < firstDate.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Transport.VehicleRecyclability
