import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Emergency support for the COVID-19 pandemic: Regulation (EU) 2020/521

Source: Council Regulation (EU) 2020/521 of 14 April 2020 activating the emergency support
under Regulation (EU) 2016/369, and amending its provisions taking into account the COVID-19
outbreak, OJ L 117, 15.4.2020, p. 3, CELEX 32020R0521, ELI
<https://eur-lex.europa.eu/eli/reg/2020/521/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32020R0521).

Checked figures and rules:
* Art. 1: the emergency support of Regulation 2016/369 is activated for the period from
  1 February 2020 to 31 January 2022.
* Art. 2: global budgetary commitments covering the total costs of the legal commitments until
  the end of the activation period; eligibility from the activation date; grants for actions
  already completed before 15 April 2020 if they started after the activation date.
* Art. 3: amends Regulation 2016/369 (eligible actions, the humanitarian principles of
  humanity, neutrality, impartiality and independence, partner organisations).
* Art. 4: amends it further (the forms of financial intervention: joint procurement with
  Member States, procurement on their behalf, procurement as wholesaler; financing by the
  budget and assigned revenue; direct award without a call for proposals under Art. 195 of
  the Financial Regulation).
* Art. 5: entry into force on the day of publication (OJ of 15 April 2020), and application
  from 1 February 2020.

Assumptions:
- The conditions are Booleans, the principles and forms are lists.
- Dates are calendar days.

Not modelled: the detailed amendments of Regulation 2016/369 in the Annex.
-/

namespace EuLaw.Economy.EmergencySupportCovid

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the activation period -/

/-- Art. 1: the start of the activation. -/
def activationStart : Date := ⟨2020, 2, 1⟩

/-- Art. 1: the end of the activation. -/
def activationEnd : Date := ⟨2022, 1, 31⟩

/-- Art. 1: two years, ending the day before 1 February 2022. -/
theorem two_years :
    activationEnd.toDays + 1 = (⟨2022, 2, 1⟩ : Date).toDays ∧
      activationStart.toDays < activationEnd.toDays := by
  decide

/-! ## Art. 2: eligibility -/

/-- Art. 2: expenditure is eligible from the activation date. -/
def eligible (activation : Date) (expenditure : Date) : Bool :=
  decide (activation.toDays ≤ expenditure.toDays)

/-- Art. 2: eligible on the activation date. -/
theorem eligible_at_activation : eligible ⟨2020, 2, 1⟩ ⟨2020, 2, 1⟩ = true := rfl

/-- Art. 2: not before it. -/
theorem not_eligible_before : eligible ⟨2020, 2, 1⟩ ⟨2020, 1, 31⟩ = false := rfl

/-- Art. 2: a grant for an already completed action needs it to have started after the
    activation. -/
def mayAwardCompleted (startedAfterActivation : Bool) (_alreadyCompleted : Bool) : Bool :=
  startedAfterActivation

/-- Art. 2: an action started before the activation is not financed, even if completed. -/
theorem started_before_refused : mayAwardCompleted false true = false := rfl

/-! ## Art. 3: principles -/

/-- Art. 3: the four humanitarian principles. -/
def humanitarianPrinciples : List String :=
  ["humanity", "neutrality", "impartiality", "independence"]

/-- Four principles. -/
theorem principle_count : humanitarianPrinciples.length = 4 := rfl

/-- All principles are respected. -/
def allPrinciples (h n i ind : Bool) : Bool := h && n && i && ind

/-- Missing one, the requirement fails. -/
theorem missing_one : allPrinciples true true true false = false := rfl

/-- The Commission may select partner organisations of several kinds. -/
def partnerSelected (fromList : Bool) : Bool := fromList

/-! ## Art. 4: forms of support -/

/-- Art. 4(5): the three forms of emergency support. -/
def supportForms : List String :=
  ["joint procurement with Member States", "procurement on behalf of Member States",
    "procurement as wholesaler"]

/-- Three forms. -/
theorem form_count : supportForms.length = 3 := rfl

/-- Art. 4(3): direct award without a call for proposals is possible in direct management.
    -/
def directAward (directManagement : Bool) : Bool := directManagement

/-- Art. 4(2): the support is financed by the budget and by assigned revenue. -/
def financed (budget assignedRevenue : Bool) : Bool := budget || assignedRevenue

/-- The budget alone suffices. -/
theorem budget_suffices : financed true false = true := rfl

/-! ## Art. 5: entry into force and application -/

/-- Publication in the Official Journal (OJ L 117, 15.4.2020, p. 3). -/
def published : Date := ⟨2020, 4, 15⟩

/-- Art. 5: entry into force on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- Art. 5: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 5: application from 1 February 2020, before the publication. -/
theorem retroactive : activationStart.toDays < published.toDays := by decide

/-- The retroactivity exceeds two months. -/
theorem more_than_two_months : activationStart.toDays + 60 < published.toDays := by decide

end EuLaw.Economy.EmergencySupportCovid
