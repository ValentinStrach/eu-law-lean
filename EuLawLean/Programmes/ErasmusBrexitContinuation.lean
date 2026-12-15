import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Continuation of Erasmus+ mobility activities involving the United Kingdom: Regulation (EU)
2019/499

Source: Regulation (EU) 2019/499 of the European Parliament and of the Council of 25 March 2019
laying down provisions for the continuation of ongoing learning mobility activities under the
Erasmus+ programme established by Regulation (EU) No 1288/2013, in the context of the withdrawal
of the United Kingdom from the Union, OJ L 85, 27.3.2019, p. 32, ELI
<http://data.europa.eu/eli/reg/2019/499/oj>, original text 32019R0499 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: continuation of the learning mobility activities of Arts. 7 and 13 of Regulation
  1288/2013 taking place in the United Kingdom or involving United Kingdom entities or
  participants, and started at the latest on the date on which the Treaties cease to apply there.
* Art. 2: the activities remain eligible for financing; the United Kingdom is treated as a Member
  State for the necessary provisions, but its representatives do not participate in the committee
  of Art. 36 of Regulation 1288/2013.
* Art. 3: controls and audits agreed between the Commission and the United Kingdom authorities,
  covering the whole period and follow-up; failure to execute them is a serious deficiency.
* Art. 4: entry into force on the day following publication; application from the day following
  the date on which the Treaties cease to apply; the Regulation does not apply if a withdrawal
  agreement has entered into force by that date.

Assumptions: the dates, in particular the cessation date, are parameters, the text referring to
Art. 50(3) TEU.
-/

namespace EuLaw.Programmes.ErasmusBrexitContinuation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope (Art. 1) -/

/-- Art. 1: an activity is covered when it started at the latest on the cessation date. -/
def startedInTime (start cessation : Date) : Bool :=
  decide (start.toDays ≤ cessation.toDays)

/-- Art. 1: an activity started before the cessation date is covered. -/
theorem started_before : startedInTime ⟨2020, 1, 1⟩ ⟨2020, 1, 31⟩ = true := by decide

/-- Art. 1: one started on the cessation date is covered. -/
theorem started_on_date : startedInTime ⟨2020, 1, 31⟩ ⟨2020, 1, 31⟩ = true := by decide

/-- Art. 1: one started after it is not. -/
theorem started_after : startedInTime ⟨2020, 2, 1⟩ ⟨2020, 1, 31⟩ = false := by decide

/-- Art. 1: the activities are the learning mobility ones of Arts. 7 and 13 of Regulation
    1288/2013. -/
def activityArticles : List Nat := [7, 13]

/-- Art. 1: two articles of Regulation 1288/2013 define the activities. -/
theorem activity_count : activityArticles.length = 2 := rfl

/-- Art. 1: the activity is linked to the United Kingdom, by place or by entities or
    participants. -/
inductive UkLink where
  /-- Taking place in the United Kingdom. -/
  | inUk
  /-- Involving United Kingdom entities. -/
  | entities
  /-- Involving United Kingdom participants. -/
  | participants
  deriving DecidableEq, Repr

/-- Art. 1: the three links. -/
def ukLinks : List UkLink := [.inUk, .entities, .participants]

/-- Art. 1: three links are listed. -/
theorem link_count : ukLinks.length = 3 := rfl

/-! ## Eligibility and treatment (Art. 2) -/

/-- Art. 2(1): a covered activity remains eligible for financing. -/
def remainsEligible (covered : Bool) : Bool := covered

/-- Art. 2(1): a covered activity is eligible. -/
theorem eligible_when_covered : remainsEligible true = true := rfl

/-- Art. 2(2): the United Kingdom is treated as a Member State for the necessary provisions. -/
def treatedAsMemberState (forNecessaryProvisions : Bool) : Bool := forNecessaryProvisions

/-- Art. 2(2): the United Kingdom is treated as a Member State for those provisions. -/
theorem treated : treatedAsMemberState true = true := rfl

/-- Art. 2(2): United Kingdom representatives do not participate in the committee of Art. 36. -/
def committeeMember : Bool := false

/-- Art. 2(2): it is not a committee member. -/
theorem not_committee_member : committeeMember = false := rfl

/-- Art. 2(2): the two treatments coexist: a Member State for financing, not for the committee. -/
theorem treated_not_represented :
    treatedAsMemberState true = true ∧ committeeMember = false := ⟨rfl, rfl⟩

/-! ## Controls and audits (Art. 3) -/

/-- Art. 3: the controls are agreed between the Commission and the United Kingdom. -/
def agreed (commissionAgrees ukAgrees : Bool) : Bool :=
  commissionAgrees && ukAgrees

/-- Art. 3: both agreements are needed. -/
theorem agreed_needs_both (u : Bool) : agreed false u = false := by
  cases u <;> rfl

/-- Art. 3: if the controls cannot be executed, this is a serious deficiency. -/
def seriousDeficiency (executable : Bool) : Bool :=
  !executable

/-- Art. 3: an executable control is no deficiency. -/
theorem no_deficiency : seriousDeficiency true = false := rfl

/-- Art. 3: a non-executable control is one. -/
theorem deficiency : seriousDeficiency false = true := rfl

/-- Art. 3: the controls cover the whole period of the activities and their follow-up. -/
def coversWholePeriod (_followUp : Bool) : Bool := true

/-! ## Entry into force and application (Art. 4) -/

/-- Art. 4: entry into force on the day following publication. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .dayFollowing)

/-- Art. 4: entry into force is exactly one day after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 4: application from the day following the cessation date. -/
def applicationDate (cessation : Date) : Date :=
  entryIntoForce cessation (some .dayFollowing)

/-- Art. 4: the application is one day after the cessation. -/
theorem application_offset (c : Date) : (applicationDate c).toDays = c.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset c .dayFollowing 1 rfl

/-- Art. 4: the Regulation does not apply if a withdrawal agreement has entered into force by the
    application date. -/
def applies (withdrawalAgreementInForce : Bool) : Bool :=
  !withdrawalAgreementInForce

/-- Art. 4: with a withdrawal agreement in force, it does not apply. -/
theorem not_applies_with_agreement : applies true = false := rfl

/-- Art. 4: without one, it applies. -/
theorem applies_without_agreement : applies false = true := rfl

end EuLaw.Programmes.ErasmusBrexitContinuation
