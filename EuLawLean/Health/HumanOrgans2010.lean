import EuLawLean.Time.Calendar

/-!
# Directive 2010/53/EU: quality and safety of human organs

Source: Directive 2010/53/EU of the European Parliament and of the Council of 7 July 2010 on
standards of quality and safety of human organs intended for transplantation, consolidated
version of 6 August 2010 (`02010L0053-20100806`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02010L0053-20100806>) on 17 December 2026, 33
articles.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here).

## Provisions modelled (a verified subset)

* Art. 10(1): traceability from donor to recipient AND back, modelled as a conjunction, each
  direction proved necessary.
* Art. 10(3)(b): traceability data kept for at least thirty years after donation, modelled as
  360 months, with a concrete date computed.
* Art. 25(1): the delegation of powers for five years following 27 August 2010, proved to end
  on 27 August 2015, and the report due at least six months before the end, proved to fall six
  months before that date (27 February 2015).
* Art. 25(2): the two-month objection period, extendable by two months, proved to reach at most
  four months.

## Assumptions and readings

* Years are months of thirty days on average: the retention is modelled with `addMonths 360`.
* Not modelled: the donation, procurement, transport, consent, living-donation and
  authorisation provisions (Arts. 1 to 9, 11 to 24) and the remaining final provisions.
-/

namespace EuLaw.Health.HumanOrgans2010

open EuLaw.Time

/-! ## Art. 10: traceability -/

/-- Art. 10(1): the organ can be traced from donor to recipient and from recipient to donor. -/
def traced (donorToRecipient recipientToDonor : Bool) : Bool :=
  donorToRecipient && recipientToDonor

/-- Both directions: traced. -/
theorem both_directions : traced true true = true := rfl

/-- Without the donor-to-recipient direction it is not. -/
theorem needs_forward : traced false true = false := rfl

/-- Without the recipient-to-donor direction it is not either. -/
theorem needs_backward : traced true false = false := rfl

/-- The retention of traceability data, in years. -/
def retentionYears : Nat := 30

/-- Thirty years are 360 months. -/
theorem retention_months : retentionYears * 12 = 360 := by decide

/-- Data of a donation on 1 January 2026 are kept until 1 January 2056. -/
theorem retention_example : (⟨2026, 1, 1⟩ : Date).addMonths 360 = ⟨2056, 1, 1⟩ := by decide

/-- The retention end comes after the donation. -/
theorem retention_after : (⟨2026, 1, 1⟩ : Date) < (⟨2026, 1, 1⟩ : Date).addMonths 360 := by decide

/-! ## Art. 25: delegation of powers -/

/-- The delegation starts on 27 August 2010. -/
def delegationStart : Date := ⟨2010, 8, 27⟩

/-- It lasts five years. -/
def delegationYears : Nat := 5

/-- So it ends on 27 August 2015. -/
theorem delegation_end : delegationStart.addMonths 60 = ⟨2015, 8, 27⟩ := by decide

/-- The report on the delegated powers is due at least six months before the end. -/
def reportLeadMonths : Nat := 6

/-- Six months before 27 August 2015 is 27 February 2015. -/
theorem report_deadline : (⟨2015, 2, 27⟩ : Date).addMonths reportLeadMonths = ⟨2015, 8, 27⟩ := by
  decide

/-- The objection period is two months. -/
def objectionMonths : Nat := 2

/-- It may be extended by two months. -/
def objectionExtensionMonths : Nat := 2

/-- So it lasts at most four months. -/
theorem objection_max : objectionMonths + objectionExtensionMonths = 4 := by decide

/-- The maximum objection period is shorter than the five-year delegation by far: only two
    months of objection fit in the five years six times over. -/
theorem objection_short : 6 * (objectionMonths + objectionExtensionMonths) < delegationYears * 12 := by
  decide

end EuLaw.Health.HumanOrgans2010
