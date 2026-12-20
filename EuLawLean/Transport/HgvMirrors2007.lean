import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2007/38/EC: retrofitting mirrors to heavy goods vehicles

Source: Directive 2007/38/EC of the European Parliament and of the Council of 11 July 2007 on the
retrofitting of mirrors to heavy goods vehicles registered in the Community, OJ L 184, 14.7.2007,
p. 25, <https://eur-lex.europa.eu/eli/dir/2007/38/oj>, text of CELEX 32007L0038 retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/32007L0038>) on 18 December 2026. The act
was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: fitting with indirect vision systems for vehicles of categories N2 and N3 registered
  in the Community (recorded; the categories are of Directive 70/156/EEC).
* Art. 2(1): applies to N2 and N3 vehicles not type-approved or approved as a single vehicle
  under Directive 2003/97/EC.
* Art. 2(2)(a): does not apply to vehicles registered before 1 January 2000.
* Art. 2(2)(b): does not apply to N2 vehicles with a maximum total permissible mass not
  exceeding 7.5 tonnes where a class V mirror cannot be mounted with no part less than 2 m from
  the ground (tolerance of + 10 cm) and fully visible from the driving position.
* Art. 2(2)(c): does not apply where national measures in force before the 2003/97/EC
  transposition dates require other means of indirect vision covering at least 95 % of the
  class IV and class V fields of vision.
* Art. 3(1): from 6 August 2007, and not later than 31 March 2009, Member States require
  wide-angle and close-proximity mirrors meeting class IV and class V of Directive 2003/97/EC.
* Art. 3(2): compliance is deemed achieved with at least 95 % of the class IV field and 85 % of
  the class V field.
* Art. 3(3): where no economically viable solution exists, supplementary devices covering at
  least 95 % of class IV and 85 % of class V.
* Art. 3(4): Member States communicate the technical solutions to the Commission, which
  publishes them (recorded).
* Art. 4(1): compliance established through the proof under Art. 3 of Directive 96/96/EC;
  Art. 4(2): the Commission's measures not later than 6 August 2008.
* Art. 5: the Commission reports by 6 August 2011, with a study on blind spot accidents.
* Art. 6: transposition by 6 August 2008.
* Art. 7: entry into force on the 20th day following publication.
* Art. 8: addressed to the Member States (recorded).

Assumptions and readings:
* Art. 2(2)(b): the tolerance of + 10 cm is read as permitting a mirror up to 10 cm below 2 m;
  the strict reading is proved to imply the tolerant one, so the choice cannot hide a gap.
* Masses are in kilograms (7.5 tonnes is 7 500 kg), percentages in basis points.
-/

namespace EuLaw.Transport.HgvMirrors2007

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: scope and exclusions -/

/-- Art. 2(1): the Directive applies to N2 and N3 vehicles not already approved under
Directive 2003/97/EC. -/
def inScope (alreadyApprovedUnder2003_97 : Bool) : Bool :=
  !alreadyApprovedUnder2003_97

theorem approved_vehicles_excluded : inScope true = false := rfl

theorem other_vehicles_in_scope : inScope false = true := rfl

/-- Art. 2(2)(a): the registration date threshold, 1 January 2000. -/
def registrationThreshold : Date := ⟨2000, 1, 1⟩

/-- Art. 2(2)(a): a vehicle registered before the threshold is excluded. -/
def registeredInScope (registered : Date) : Bool :=
  decide (registrationThreshold.toDays ≤ registered.toDays)

theorem last_day_1999_excluded : registeredInScope ⟨1999, 12, 31⟩ = false := by decide

theorem first_day_2000_included : registeredInScope ⟨2000, 1, 1⟩ = true := by decide

/-- Art. 2(2)(b): the N2 mass threshold, 7.5 tonnes in kilograms. -/
def n2MassThresholdKg : Nat := 7500

/-- Art. 2(2)(b): the N2 exclusion applies up to the threshold, included. -/
def massAllowsExclusion (kg : Nat) : Bool :=
  decide (kg ≤ n2MassThresholdKg)

theorem exactly_seven_and_half_tonnes_allowed : massAllowsExclusion 7500 = true := by decide

theorem one_kilogram_above_refused : massAllowsExclusion 7501 = false := by decide

/-- Art. 2(2)(b): the minimum mirror height above the ground, in centimetres. -/
def minimumMirrorHeightCm : Nat := 200

/-- Art. 2(2)(b): the tolerance, in centimetres. -/
def mirrorHeightToleranceCm : Nat := 10

/-- Art. 2(2)(b), strict reading: no part of the mirror below 2 m. -/
def heightStrict (h : Nat) : Bool :=
  decide (minimumMirrorHeightCm ≤ h)

/-- Art. 2(2)(b), reading with the tolerance: at least 1.90 m.
-/
def heightWithTolerance (h : Nat) : Bool :=
  decide (minimumMirrorHeightCm - mirrorHeightToleranceCm ≤ h)

/-- The strict reading implies the tolerant one, so modelling the tolerance never widens
the exemption beyond the text's minimum. -/
theorem strict_implies_tolerant (h : Nat) (hh : heightStrict h = true) :
    heightWithTolerance h = true := by
  unfold heightStrict at hh
  unfold heightWithTolerance
  exact decide_eq_true (by
    have := of_decide_eq_true hh
    omega)

theorem strict_boundary : heightStrict 199 = false ∧ heightStrict 200 = true := by decide

theorem tolerant_boundary :
    heightWithTolerance 189 = false ∧ heightWithTolerance 190 = true := by decide

/-! ## Art. 3: the mirror requirements and the percentages -/

/-- Art. 3: the percentages in basis points, class IV at least 95 % in the derogations.
-/
def coversClassIV (bp : Nat) : Bool :=
  decide (9500 ≤ bp)

/-- Art. 3: class V at least 85 % in the derogations. -/
def coversClassV (bp : Nat) : Bool :=
  decide (8500 ≤ bp)

theorem classIV_boundary : coversClassIV 9499 = false ∧ coversClassIV 9500 = true := by
  decide

theorem classV_boundary : coversClassV 8499 = false ∧ coversClassV 8500 = true := by decide

/-- Art. 3(2) and 3(3): both derogations require the same two field-of-vision percentages.
-/
theorem derogation_needs_both (iv v : Nat) :
    (coversClassIV iv && coversClassV v) = true ↔ 9500 ≤ iv ∧ 8500 ≤ v := by
  unfold coversClassIV coversClassV
  constructor
  · intro h
    rw [Bool.and_eq_true] at h
    exact ⟨of_decide_eq_true h.1, of_decide_eq_true h.2⟩
  · intro ⟨h1, h2⟩
    rw [decide_eq_true h1, decide_eq_true h2]
    rfl

/-- Art. 3(1): the start of the retrofit obligation. -/
def retrofitStart : Date := ⟨2007, 8, 6⟩

/-- Art. 3(1): the last date by which the retrofit must be required. -/
def retrofitLastRequirement : Date := ⟨2009, 3, 31⟩

/-- Art. 3(1): the window is not empty. -/
theorem retrofit_window : retrofitStart.toDays < retrofitLastRequirement.toDays := by decide

/-- Art. 6: the transposition deadline. -/
def transpositionDeadline : Date := ⟨2008, 8, 6⟩

/-- Art. 4(2): the Commission's measures deadline, the same date as the transposition. -/
def commissionMeasuresDeadline : Date := ⟨2008, 8, 6⟩

theorem measures_same_date_as_transposition :
    commissionMeasuresDeadline = transpositionDeadline := rfl

/-- Art. 3(1) and Art. 6: the retrofit obligation starts before the transposition deadline and
runs past it. -/
theorem retrofit_spans_transposition :
    retrofitStart.toDays < transpositionDeadline.toDays ∧
    transpositionDeadline.toDays < retrofitLastRequirement.toDays := by
  decide

/-! ## Art. 5: the report -/

/-- Art. 5: the report deadline. -/
def reportDeadline : Date := ⟨2011, 8, 6⟩

/-- Art. 5 and Art. 6: the report comes after transposition. -/
theorem report_after_transposition :
    transpositionDeadline.toDays < reportDeadline.toDays := by
  decide

/-! ## Art. 7: entry into force -/

/-- Publication date, from the OJ header ("14.7.2007"). -/
def publicationDate : Date := ⟨2007, 7, 14⟩

/-- Art. 7: entry into force on the 20th day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .twentiethDay)

/-- Art. 7: entry into force is 20 days after publication, on 3 August 2007. -/
theorem entry_twentieth_day : entryDate.toDays = publicationDate.toDays + 20 :=
  entryIntoForce_offset publicationDate .twentiethDay 20 rfl

/-- Art. 3 and Art. 7: entry into force precedes the 6 August 2007 start of the retrofit
obligation. -/
theorem entry_before_retrofit : entryDate.toDays < retrofitStart.toDays := by decide

end EuLaw.Transport.HgvMirrors2007
