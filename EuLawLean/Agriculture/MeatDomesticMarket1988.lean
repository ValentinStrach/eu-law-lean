import EuLawLean.Time.Calendar

/-!
# Council Directive 88/409/EEC: meat for the domestic market and inspection fees

Source: Council Directive 88/409/EEC of 15 June 1988 laying down the health rules applying to
meat intended for the domestic market and the levels of the fees to be charged, pursuant to
Directive 85/73/EEC, in respect of the inspection of such meat, OJ L 194, 22.7.1988, p. 28,
<https://eur-lex.europa.eu/eli/dir/1988/409/oj>, consolidated version 01988L0409-19920701
(Art. 2 replaced by Directive 91/498/EEC), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01988L0409-19920701>) on 18 December 2026.

Checked figures and rules:
* Art. 1: the Directive sets the health inspection rules and fee levels for meat intended for
  the domestic market; the definitions of Directive 64/433/EEC apply; national rules on the
  slaughter of an animal for the farmer's personal needs are unaffected, provided that they
  prescribe guarantees for checking that the meat is not sold for public consumption.
* Art. 2 (as replaced by Directive 91/498/EEC): from 1 January 1996 all fresh meat produced in a
  Member State for marketing there comes from an approved establishment in accordance with
  Directive 64/433/EEC.
* Art. 3: a new Art. 2a in Directive 85/73/EEC charges the expenses of the controls referred to
  in Arts. 6, 8 and 9 of Directive 86/469/EEC against the fees of Art. 1.
* Art. 4: the fee level of Art. 2 of Decision 88/408/EEC applies to fresh meat produced and
  inspected in accordance with Art. 2 and to meat referred to in Art. 16a of Directive
  71/118/EEC.
* Art. 5: before 1 October 1989 the Council decides on the extension of the other requirements
  of Directive 64/433/EEC, on the review of the approval criteria, on minimum hygiene and
  inspection rules for slaughterhouses restricted to the local market, on new ante and post
  mortem rules for poultrymeat and on the qualifications and tasks of assistant inspectors.
* Art. 6: transposition no later than 1 January 1991, with two additional years for Greece.
* Art. 7: addressed to the Member States (recorded).

Assumptions and readings:
* The personal-needs exemption is read as available only when the national rules actually
  provide the guarantees against sale for public consumption ("provided that").
* The fee level itself comes from Decision 88/408/EEC, which is not modelled: only the two
  categories of meat it applies to are.
* The Greek additional period of two years is read as 24 months, giving 1 January 1993.
-/

namespace EuLaw.Agriculture.MeatDomesticMarket1988

open EuLaw.Time

/-! ## Art. 1: scope and the personal-needs slaughter -/

/-- Art. 1: a slaughter for the farmer's personal needs and the guarantees of the national
rules. -/
structure PersonalSlaughter where
  /-- Art. 1: slaughter of an animal for the farmer's personal needs. -/
  forFarmerPersonalNeeds : Bool
  /-- Art. 1: the national rules prescribe guarantees that the meat is not sold for public
  consumption. -/
  guaranteesNoPublicSale : Bool
  deriving DecidableEq, Repr

/-- Art. 1: the Directive does not affect the national rules only when they provide the
guarantees. -/
def PersonalSlaughter.exempt (s : PersonalSlaughter) : Bool :=
  s.forFarmerPersonalNeeds && s.guaranteesNoPublicSale

/-- Art. 1: the exemption needs both the personal-needs purpose and the guarantees. -/
theorem exempt_iff (s : PersonalSlaughter) :
    s.exempt = true ↔
      s.forFarmerPersonalNeeds = true ∧ s.guaranteesNoPublicSale = true := by
  cases s with
  | mk p g => cases p <;> cases g <;> simp [PersonalSlaughter.exempt]

/-- Art. 1: without the guarantees, the national rules are not left unaffected. -/
theorem no_exemption_without_guarantees :
    PersonalSlaughter.exempt ⟨true, false⟩ = false := rfl

/-! ## Art. 2: approved establishments -/

/-- Art. 2 (as replaced by Directive 91/498/EEC): the date from which fresh meat for the
domestic market comes from an approved establishment. -/
def approvedEstablishmentDate : Date := ⟨1996, 1, 1⟩

/-- Adoption date, from the title of the text ("15 June 1988"). -/
def adoptionDate : Date := ⟨1988, 6, 15⟩

/-- Art. 6: transposition date. -/
def transpositionDeadline : Date := ⟨1991, 1, 1⟩

/-- The Art. 2 date comes after the transposition deadline. -/
theorem approved_date_after_transposition :
    transpositionDeadline.toDays < approvedEstablishmentDate.toDays := by
  decide

/-- The transposition deadline comes after the adoption of the Directive. -/
theorem transposition_after_adoption :
    adoptionDate.toDays < transpositionDeadline.toDays := by
  decide

/-! ## Art. 3: the controls charged against the fees -/

/-- Art. 3: the articles of Directive 86/469/EEC whose control expenses are charged against the
fees (Arts. 6, 8 and 9). -/
def chargedControls : List Nat := [6, 8, 9]

theorem chargedControls_count : chargedControls.length = 3 := rfl

theorem chargedControls_distinct : chargedControls.eraseDups.length = 3 := by decide

/-- Art. 3: a control not named is not charged against the fees. -/
theorem control7_not_charged : 7 ∉ chargedControls := by decide

/-- Art. 3: each named control is charged. -/
theorem control6_charged : 6 ∈ chargedControls := by decide

/-! ## Art. 4: the categories of meat for the fee level -/

/-- Art. 4: the two categories to which the Decision 88/408/EEC fee level applies. -/
inductive FeeScope where
  /-- Art. 4: fresh meat produced and inspected in accordance with Art. 2. -/
  | domesticApproved
  /-- Art. 4: meat referred to in Art. 16a of Directive 71/118/EEC. -/
  | poultry16a
  deriving DecidableEq, Repr

/-- Art. 4: both categories are covered. -/
def feeScopes : List FeeScope := [.domesticApproved, .poultry16a]

theorem feeScopes_count : feeScopes.length = 2 := rfl

theorem feeScopes_distinct : feeScopes.eraseDups.length = 2 := by decide

/-- Art. 4: membership in the covered categories. -/
theorem poultry16a_covered : FeeScope.poultry16a ∈ feeScopes := by decide

/-! ## Art. 5: the Council's deadline -/

/-- Art. 5: the date before which the Council is to decide. -/
def councilDecisionDeadline : Date := ⟨1989, 10, 1⟩

/-- Art. 5: the deadline comes after the adoption of the Directive. -/
theorem council_deadline_after_adoption :
    adoptionDate.toDays < councilDecisionDeadline.toDays := by
  decide

/-- Art. 5: the Council deadline falls before the transposition deadline. -/
theorem council_deadline_before_transposition :
    councilDecisionDeadline.toDays < transpositionDeadline.toDays := by
  decide

/-! ## Art. 6: transposition and the Greek extension -/

/-- Art. 6: the additional period of two years for the Hellenic Republic. -/
def greeceTranspositionDeadline : Date := ⟨1993, 1, 1⟩

/-- Art. 6: Greece's deadline is exactly two years (24 months) after the general one. -/
theorem greece_two_years_later :
    greeceTranspositionDeadline = transpositionDeadline.addMonths 24 := by
  decide

/-- Art. 6: Greece's deadline is 731 days after the general one (1992 being a leap year).
-/
theorem greece_days_later :
    greeceTranspositionDeadline.toDays - transpositionDeadline.toDays = 731 := by
  decide

end EuLaw.Agriculture.MeatDomesticMarket1988
