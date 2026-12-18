import EuLawLean.Time.Reg1182_71

/-!
# Directive 97/70/EC: harmonised safety regime for fishing vessels

Source: Council Directive 97/70/EC of 11 December 1997 setting up a harmonised safety regime for
fishing vessels of 24 metres in length and over, OJ L 34, 9.2.1998, p. 1,
<https://eur-lex.europa.eu/eli/dir/1997/70/oj>, consolidated version 01997L0070-20090420,
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/01997L0070-20090420>) on
18 December 2026.

Checked figures and rules:
* Art. 1: scope, seagoing fishing vessels of 24 metres in length and over; recreational craft
  engaged in non-commercial fishing are excluded.
* Art. 2: definitions, including a new vessel (contract placed, keel laid or assembly on or after
  1 January 1999) and the assembly threshold of 50 tonnes or 1 % of the estimated mass,
  whichever is less; length is 96 % of the total length on a waterline at 85 % of the least
  moulded depth.
* Art. 3(1): the Protocol's Annex applies, existing vessels complying not later than 1 July 1999;
  Art. 3(2): the Chapters IV, V, VII and IX requirements for vessels of 45 metres also apply to
  new vessels of 24 metres and over.
* Art. 4: specific measures, exemptions and equivalents, with a six-month notification period.
* Art. 5: standards for design, construction and maintenance.
* Art. 6: surveys and certificates, issued after an initial survey, with the validity periods of the Protocol.
* Art. 7: control of vessels, without discrimination as to flag or nationality.
* Art. 8: adaptations by the regulatory procedure with scrutiny.
* Art. 9(2): the committee opinion period set at two months.
* Art. 10: notification to the IMO.
* Art. 11: the penalties, effective, proportionate and dissuasive.
* Art. 12: implementation before 1 January 1999.
* Art. 13: entry into force on the 20th day following publication.
* Art. 14: addressed to the Member States (recorded).

Assumptions and readings:
* Lengths are in metres as natural numbers; percentages in hundredths where useful.
* The entry into force is a Regulation (EEC, Euratom) No 1182/71 period: the OJ of
  9 February 1998 being a Monday, the twentieth day falls on Sunday 1 March 1998 and the period
  ends on Monday 2 March 1998.
* Not modelled: the Annexes and the detailed survey procedures.
-/

namespace EuLaw.Transport.FishingVessels1997

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1 and Art. 3: the length thresholds -/

/-- Art. 1: the scope threshold of 24 metres, included.
-/
def appliesFromMetres : Nat := 24

/-- Art. 1: a vessel of `l` metres is in scope from 24 metres.
-/
def inScope (l : Nat) : Bool :=
  decide (appliesFromMetres ≤ l)

theorem twenty_four_in_scope : inScope 24 = true := by decide

theorem twenty_three_out : inScope 23 = false := by decide

/-- Art. 3(2): the Protocol length for the Chapters IV, V, VII and IX requirements.
-/
def protocolMetres : Nat := 45

/-- A vessel of 45 metres is in scope.
-/
theorem forty_five_in_scope : inScope 45 = true := by decide

/-- Art. 1 and Art. 3(2): the Protocol threshold is above the scope threshold.
-/
theorem protocol_above_scope : appliesFromMetres < protocolMetres := by decide

/-- Art. 1: recreational craft engaged in non-commercial fishing are excluded.
-/
def excluded (recreationalNonCommercial : Bool) : Bool :=
  recreationalNonCommercial

theorem recreational_excluded : excluded true = true := rfl

/-! ## Art. 2: new vessels and the assembly threshold -/

/-- Art. 2(2): the cutoff date.
-/
def newVesselCutoff : Date := ⟨1999, 1, 1⟩

/-- Art. 2(2): a contract placed on or after the cutoff makes a new vessel.
-/
def newByContract (placed : Date) : Bool :=
  decide (newVesselCutoff.toDays ≤ placed.toDays)

theorem last_day_1998_not_new : newByContract ⟨1998, 12, 31⟩ = false := by decide

theorem first_day_1999_new : newByContract ⟨1999, 1, 1⟩ = true := by decide

/-- Art. 2(2)(c): the assembly threshold, the lesser of 50 tonnes and 1 % of the estimated mass.
-/
def assemblyThreshold (estimatedMassTonnes : Nat) : Nat :=
  min 50 (estimatedMassTonnes / 100)

/-- The threshold is never above 50 tonnes.
-/
theorem threshold_at_most_fifty (mass : Nat) : assemblyThreshold mass ≤ 50 :=
  Nat.min_le_left 50 (mass / 100)

/-- The threshold is never above 1 % of the mass.
-/
theorem threshold_at_most_one_percent (mass : Nat) : assemblyThreshold mass ≤ mass / 100 :=
  Nat.min_le_right 50 (mass / 100)

theorem small_mass_uses_one_percent : assemblyThreshold 4000 = 40 := by decide

theorem large_mass_uses_fifty : assemblyThreshold 100000 = 50 := by decide

/-! ## Art. 3 and Art. 12: the 1999 dates -/

/-- Art. 3(1): existing vessels comply not later than this date.
-/
def existingComplianceDate : Date := ⟨1999, 7, 1⟩

/-- Art. 3(1) and Art. 2(2): the compliance date comes after the new-vessel cutoff.
-/
theorem compliance_after_cutoff :
    newVesselCutoff.toDays < existingComplianceDate.toDays := by
  decide

/-- Art. 12(1): implementation deadline.
-/
def implementationDeadline : Date := ⟨1999, 1, 1⟩

/-- Art. 2 and Art. 12: the implementation deadline is the new-vessel cutoff.
-/
theorem implementation_is_cutoff : implementationDeadline = newVesselCutoff := rfl

/-! ## Art. 4 and Art. 9: the periods
-/

/-- Art. 4(4)(b): the six-month period after notification, as a Reg 1182/71 period.
-/
def exemptionReviewEnd (notified : Date) : Nat :=
  periodEnd [] notified (.months 6)

/-- Art. 4: the period never ends before six months.
-/
theorem exemption_not_before_six_months (d : Date) :
    (d.addMonths 6).toDays ≤ exemptionReviewEnd d := by
  have h := lastDay_le_periodEnd [] d (.months 6)
  simpa [Period.lastDay, exemptionReviewEnd] using h

/-- Art. 9(2): the committee opinion period is two months.
-/
def committeeOpinionMonths : Nat := 2

/-- Art. 9(2): the two-month period as a Reg 1182/71 period.
-/
def committeeOpinionEnd (consulted : Date) : Nat :=
  periodEnd [] consulted (.months committeeOpinionMonths)

/-- Art. 9(2): the period never ends before two months.
-/
theorem committee_not_before_two_months (d : Date) :
    (d.addMonths 2).toDays ≤ committeeOpinionEnd d := by
  have h := lastDay_le_periodEnd [] d (.months 2)
  simpa [Period.lastDay, committeeOpinionMonths, committeeOpinionEnd] using h

/-! ## Art. 13: entry into force -/

/-- Publication date, from the OJ reference ("9.2.1998").
-/
def publicationDate : Date := ⟨1998, 2, 9⟩

/-- Art. 13: the twentieth-day period.
-/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 20)

/-- Art. 13: the period never ends before the twentieth day.
-/
theorem entry_not_before_twentieth_day : publicationDate.toDays + 20 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 20

/-- Art. 13: the period ends on Monday 2 March 1998 (the twentieth day being a Sunday).
-/
theorem entry_is_march : entryDay = (⟨1998, 3, 2⟩ : Date).toDays := by
  decide

/-- Adoption date, from the title ("11 December 1997").
-/
def adoptionDate : Date := ⟨1997, 12, 11⟩

theorem entry_after_adoption : adoptionDate.toDays < entryDay := by
  decide

end EuLaw.Transport.FishingVessels1997
