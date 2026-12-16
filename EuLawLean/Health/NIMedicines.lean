import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Medicinal products in Northern Ireland: Regulation (EU) 2023/1182

Source: Regulation (EU) 2023/1182 of the European Parliament and of the Council of 14 June 2023
on specific rules relating to medicinal products for human use intended to be placed on the
market in Northern Ireland and amending Directive 2001/83/EC, OJ L 157, 20.6.2023, p. 1,
CELEX 32023R1182, ELI <https://eur-lex.europa.eu/eli/reg/2023/1182/oj>, retrieved from CELLAR
on 16 December 2026 (never consolidated; the CELEX text carries version 32023R1182).

Checked figures and rules:
* Art. 1: the specific rules for medicinal products placed on the market in Northern Ireland
  under Art. 6 of Directive 2001/83/EC, and the rules on their suspension; the Union law
  listed in Annex 2 to the Protocol applies unless the Regulation provides otherwise.
* Art. 3: import from other parts of the United Kingdom by wholesale distributors without a
  manufacturing authorisation, if the conditions of Art. 40(1a)(a) to (d) of Directive
  2001/83/EC are met; the safety features of Art. 54(o) not to appear, and to be removed or
  covered where they do; the qualified person to ensure they are not affixed; no
  verification or records by wholesalers; no batch document for supplies.
* Art. 4: a centrally authorised product may be placed on the market in Northern Ireland only
  if authorised by the United Kingdom, labelled under Art. 5, and covered by the written
  guarantees of Art. 8.
* Art. 5: an individual label stating "UK only".
* Art. 6: continuous monitoring by the United Kingdom competent authority.
* Art. 7: no movement to or placing on the market in a Member State, with effective,
  proportionate and dissuasive penalties.
* Art. 8: written guarantees by the United Kingdom, including on labelling compliance (a)
  and on monitoring, enforcement and controls (b).
* Art. 9: monitoring, written notification, three months of consultations (extendable by
  three), then a delegated act suspending the rules; their effect from the first day of the
  month following its entry into force; and the reverse act.
* Art. 10 and Art. 11: the delegation (five years, report nine months before, two months of
  objection) and the committee.
* Art. 12: the transitional rule for products placed on the market before the application
  date and not repackaged or relabelled.
* Art. 13: Art. 5a of Directive 2001/83/EC is deleted from the application date.
* Art. 14: entry into force on the day following publication (OJ of 20 June 2023, so
  21 June 2023); application from 1 January 2025 provided the United Kingdom has given the
  written guarantees and the Commission published the notice; if given earlier or later,
  application from the first day of the month following the month of provision.

Assumptions:
- The conditions are Booleans, the dates calendar dates.
- The application date is a date, its movement a month shift.

Not modelled: the details of the Annex and of Regulation (EU) 2016/161 on safety features.
-/

namespace EuLaw.Health.NIMedicines

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: definitions -/

/-- Art. 2: the definitions of Regulation 726/2004 and Directive 2001/83/EC apply. -/
def usesDefinitions (definitionsAvailable : Bool) : Bool := definitionsAvailable

/-- Art. 2: without the definitions, the rules cannot be applied. -/
theorem definitions_required : usesDefinitions false = false := rfl

/-! ## Art. 3: imports by wholesale distributors -/

/-- Art. 3(1): import from other parts of the United Kingdom by a wholesale distributor meeting the conditions. -/
def importAllowed (wholesaleDistributor conditionsMet : Bool) : Bool :=
  wholesaleDistributor && conditionsMet

/-- Art. 3(1): both are needed. -/
theorem import_needs_both : importAllowed true false = false := rfl

/-- Art. 3(2): no safety features on the packaging. -/
def safetyFeaturesAbsent (featuresPresent : Bool) : Bool := !featuresPresent

/-- Art. 3(2): a present feature violates the rule. -/
theorem features_present_refused : safetyFeaturesAbsent true = false := rfl

/-- Art. 3(3): features present must be fully removed or covered. -/
def removalRequired (featuresPresent : Bool) : Bool := featuresPresent

/-- Art. 3(2) and (3): the two rules are complementary. -/
theorem absent_or_removed (present : Bool) :
    safetyFeaturesAbsent present = true ∨ removalRequired present = true := by
  cases present
  · exact Or.inl rfl
  · exact Or.inr rfl

/-! ## Arts. 4, 5 and 8: placing on the market, labelling, guarantees -/

/-- Art. 4(2): the three conditions for placing a centrally authorised product on the market. -/
def mayPlace (ukAuthorised labelled guaranteed : Bool) : Bool :=
  ukAuthorised && labelled && guaranteed

/-- Art. 4(2): without the guarantees, no placing. -/
theorem no_placing_without_guarantees : mayPlace true true false = false := rfl

/-- Art. 4(2): with all three, placing is allowed. -/
theorem may_place : mayPlace true true true = true := rfl

/-- Art. 5(a): the label is visible, legible and indelible. -/
def labelOk (ukOnly : Bool) : Bool := ukOnly

/-- Art. 5(b): the label must state "UK only". -/
theorem uk_only_required : labelOk false = false := rfl

/-- Art. 8: the written guarantees, (a) on labelling and (b) on monitoring and controls. -/
def guaranteesValid (labellingCompliance effectiveMonitoring : Bool) : Bool :=
  labellingCompliance && effectiveMonitoring

/-- Art. 8: both are needed. -/
theorem guarantees_need_both : guaranteesValid true false = false := rfl

/-! ## Arts. 6, 7 and 9: monitoring, movement, suspension -/

/-- Art. 6: the authority monitors continuously. -/
def monitoring (continuous : Bool) : Bool := continuous

/-- Art. 7(1): movement from Northern Ireland to a Member State is prohibited. -/
def movementAllowed (toMemberState : Bool) : Bool := !toMemberState

/-- Art. 7(1): no movement to a Member State. -/
theorem no_movement_to_member_state : movementAllowed true = false := rfl

/-- Art. 7(2): the three penalty principles. -/
def penaltyPrinciples (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-- Art. 7(2): all three are necessary. -/
theorem penalties_all_necessary (e p d : Bool) (h : penaltyPrinciples e p d = true) :
    e = true ∧ p = true ∧ d = true := by
  have h' := h
  simp only [penaltyPrinciples, Bool.and_eq_true] at h'
  exact ⟨h'.1.1, h'.1.2, h'.2⟩

/-- Art. 9(2) to (4): the consultation lasts three months, extendable by three. -/
def consultationMonths (extended : Bool) : Nat :=
  if extended then 6 else 3

/-- Art. 9(4): an extended consultation is twice the ordinary one. -/
theorem extended_twice : consultationMonths true = 2 * consultationMonths false := rfl

/-! ## Arts. 12, 13 and 14: transition, deletion, application -/

/-- Art. 12: the transitional rule for products placed before the application date and not repackaged or relabelled. -/
def transitionApplies (placedBefore notRepackaged : Bool) : Bool :=
  placedBefore && notRepackaged

/-- Art. 12: both are needed. -/
theorem transition_needs_both : transitionApplies true false = false := rfl

/-- Art. 13: the deletion of Art. 5a of Directive 2001/83/EC takes effect on the application date. -/
def deletionDate (applicationDate : Date) : Date := applicationDate

/-- Art. 13: the deletion coincides with the application. -/
theorem deletion_coincides (d : Date) : deletionDate d = d := rfl

/-- Art. 14: the default application date. -/
def defaultApplicationDate : Date := ⟨2025, 1, 1⟩

/-- Art. 14: entry into force on the day following publication (OJ of 20 June 2023). -/
def published : Date := ⟨2023, 6, 20⟩

/-- Art. 14: the day after publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 14: one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 14: entry into force on 21 June 2023. -/
theorem inForce_day : inForce.toDays = (⟨2023, 6, 21⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 14: the first day of the month following the month of the guarantees. -/
def firstOfNextMonth (d : Date) : Date :=
  if d.month = 12 then ⟨d.year + 1, 1, 1⟩ else ⟨d.year, d.month + 1, 1⟩

/-- Art. 14: guarantees given in January 2025 mean application on 1 February 2025. -/
theorem next_month_january : firstOfNextMonth ⟨2025, 1, 15⟩ = ⟨2025, 2, 1⟩ := by decide

/-- Art. 14: guarantees given in December wrap to the next year. -/
theorem next_month_december : firstOfNextMonth ⟨2024, 12, 15⟩ = ⟨2025, 1, 1⟩ := by decide

/-- Art. 14: guarantees given before the default date bring application forward. -/
theorem early_guarantees_earlier :
    (firstOfNextMonth ⟨2024, 6, 10⟩).toDays < defaultApplicationDate.toDays := by decide

/-- Art. 14: guarantees given after it postpone application. -/
theorem late_guarantees_later :
    defaultApplicationDate.toDays < (firstOfNextMonth ⟨2025, 3, 10⟩).toDays := by decide

end EuLaw.Health.NIMedicines
