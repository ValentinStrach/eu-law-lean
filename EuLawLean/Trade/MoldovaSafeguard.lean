import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Safeguard clause and anti-circumvention mechanism of the EU-Moldova Association Agreement:
Regulation (EU) 2016/400

Source: Regulation (EU) 2016/400 of the European Parliament and of the Council of 9 March
2016 implementing the safeguard clause and the anti-circumvention mechanism provided for in
the Association Agreement between the European Union and the European Atomic Energy
Community and their Member States, of the one part, and the Republic of Moldova, of the
other part, OJ L 77, 23.3.2016, p. 53, ELI <http://data.europa.eu/eli/reg/2016/400/oj>,
original text (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Regulation applies to products originating in the Republic of Moldova.
* Art. 2: `product` means a good originating in the Union or in the Republic of Moldova.
* Art. 3(1): a safeguard measure may be imposed where, as a result of the reduction or
  elimination of the customs duties, a Moldova-origin product is imported in such
  increased quantities, in absolute terms or relative to Union production, as to cause or
  threaten to cause serious injury to the Union industry.
* Art. 3(2): two forms of measure: (a) suspension of a further reduction of the duty;
  (b) an increase of the duty not exceeding the lesser of the MFN applied rate at the time
  the measure is taken and the base rate of the Schedules of Annex XV.
* Art. 4: initiation on request of a Member State, on request of a person or association
  acting on behalf of the Union industry, or on the Commission's own initiative, on
  sufficient prima facie evidence; proceedings may also follow a surge concentrated in one
  or several Member States.
* Art. 5: the investigation; all data and statistics used are representative, available,
  comprehensible, transparent and verifiable.
* Art. 6(2): prior surveillance ceases at the end of the second 6-month period following
  the first 6 months after introduction, 18 months in total.
* Art. 7: provisional measures in critical circumstances; a Member State request is
  answered within five working days; provisional measures last at most 200 calendar days.
* Art. 8: termination without measures where the Art. 3(1) conditions are not met.
* Art. 9: definitive measures after consultations with Moldova where no satisfactory
  solution is reached within 30 days.
* Art. 10: a measure lasts at most 2 years, extendable by up to 2 more after review; the
  total duration, including the provisional period, never exceeds 4 years.
* Art. 11: confidentiality.
* Art. 12: the anti-circumvention mechanism for the products of Annex XV-C: when a
  category reaches the indicated volume in a year, without a sound justification from
  Moldova, the Commission may suspend the preferential duty for at most 6 months, with an
  early lift on evidence of a change in Moldova's production and export capacity.
* Art. 13: the Committee on Safeguards (Art. 3(1) of Regulation 2015/478) assists for
  Arts. 6 to 10, the CMO and processed-products committees for Art. 12; advisory,
  examination and urgency procedures.
* Art. 14: the annual report, the Parliament's one-month invitation and the three-month
  publication deadline.
* Art. 15: entry into force on the day following publication (OJ of 23 March 2016, so
  24 March 2016).

Assumptions: prior-surveillance validity of 18 months reads Art. 6(2) as 6 months plus the
6-month period following, in line with the parallel instruments; durations in months or
days as stated. Not modelled: the Annex XV-C volumes, the prima facie factors of
Art. 5(5) as enumerated items, and the content of Title V of the Agreement.
-/

namespace EuLaw.Trade.MoldovaSafeguard

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope, product and principles (Arts. 1 to 3) -/

/-- Art. 1(2): the Regulation applies to products originating in the Republic of
    Moldova. -/
inductive Scope where
  | moldova
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2): whether an origin is in scope. -/
def inScope (o : Scope) : Bool := o == .moldova

/-- Art. 1(2): Moldova is in scope. -/
theorem moldova_in_scope : inScope .moldova = true := rfl

/-- Art. 1(2): other origins are out of scope. -/
theorem other_out_of_scope : inScope .other = false := rfl

/-- Art. 2(1): a product is a good originating in the Union or in the Republic of
    Moldova; two origins. -/
def productOrigins : List String := ["Union", "Republic of Moldova"]

/-- Art. 2(1): two origins. -/
theorem product_origins_count : productOrigins.length = 2 := rfl

/-- Art. 3(1): the injury side of the safeguard grounds: increased imports, in absolute
    terms or relative to Union production, causing or threatening serious injury. -/
structure Grounds where
  /-- Increased quantities in absolute terms. -/
  increasedAbsolute : Bool
  /-- Increased quantities relative to Union production. -/
  increasedRelative : Bool
  /-- Cause or threat of serious injury to Union industry. -/
  seriousInjuryOrThreat : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the grounds hold with either measure of increase, and need the injury. -/
def safeguardGrounds (g : Grounds) : Bool :=
  (g.increasedAbsolute || g.increasedRelative) && g.seriousInjuryOrThreat

/-- Art. 3(1): an absolute increase with injury gives grounds. -/
theorem grounds_absolute : safeguardGrounds ⟨true, false, true⟩ = true := rfl

/-- Art. 3(1): a relative increase with injury gives grounds. -/
theorem grounds_relative : safeguardGrounds ⟨false, true, true⟩ = true := rfl

/-- Art. 3(1): injury without increased quantities gives no grounds. -/
theorem no_grounds_flat (i : Bool) : safeguardGrounds ⟨false, false, i⟩ = false := by
  cases i <;> rfl

/-- Art. 3(1): increased quantities without injury give no grounds. -/
theorem no_grounds_healthy (a r : Bool) : safeguardGrounds ⟨a, r, false⟩ = false := by
  cases a <;> cases r <;> rfl

/-- Art. 3(2): the two forms a measure may take. -/
inductive MeasureForm where
  /-- Suspension of a further reduction of the duty. -/
  | suspendFurtherReduction
  /-- Increase of the duty, within the cap. -/
  | increaseDuty
  deriving DecidableEq, Repr

/-- Art. 3(2): two forms. -/
def measureForms : List MeasureForm := [.suspendFurtherReduction, .increaseDuty]

/-- Art. 3(2): two forms. -/
theorem measure_forms_count : measureForms.length = 2 := rfl

/-- Art. 3(2)(b): an increased duty may not exceed the lesser of the MFN applied rate and
    the base rate, in basis points. -/
def increaseOk (newRate mfnApplied baseRate : Nat) : Bool :=
  decide (newRate ≤ min mfnApplied baseRate)

/-- Art. 3(2)(b): a rate at the lower bound is allowed. -/
theorem increase_at_bound : increaseOk 60 60 70 = true := by decide

/-- Art. 3(2)(b): one point above the MFN rate is not. -/
theorem increase_above_mfn : increaseOk 61 60 70 = false := by decide

/-- Art. 3(2)(b): one point above the base rate is not allowed either. -/
theorem increase_above_base : increaseOk 71 80 70 = false := by decide

/-- Art. 3(2)(b): a rate bounded by both rates is bounded by each. -/
theorem increase_le_both (newRate mfnApplied baseRate : Nat)
    (h : increaseOk newRate mfnApplied baseRate = true) :
    newRate ≤ mfnApplied ∧ newRate ≤ baseRate := by
  unfold increaseOk at h
  simp only [decide_eq_true_eq] at h
  exact ⟨Nat.le_trans h (Nat.min_le_left _ _), Nat.le_trans h (Nat.min_le_right _ _)⟩

/-! ## Initiation and investigation (Arts. 4 and 5) -/

/-- Art. 4(1): the three ways proceedings are initiated. -/
inductive Initiation where
  /-- On request of a Member State. -/
  | memberStateRequest
  /-- On request of a person or association acting on behalf of Union industry. -/
  | industryRequest
  /-- On the Commission's own initiative. -/
  | ownInitiative
  deriving DecidableEq, Repr

/-- Art. 4(1): three routes. -/
def initiations : List Initiation := [.memberStateRequest, .industryRequest, .ownInitiative]

/-- Art. 4(1): three routes. -/
theorem initiation_count : initiations.length = 3 := rfl

/-- Art. 5(7): the five qualities of the data and statistics used in the
    investigation. -/
def dataQualities : List String :=
  ["representative", "available", "comprehensible", "transparent", "verifiable"]

/-- Art. 5(7): five qualities. -/
theorem data_qualities_count : dataQualities.length = 5 := rfl

/-! ## Surveillance, provisional measures and duration (Arts. 6 to 10) -/

/-- Art. 6(2): prior surveillance is valid at most 18 months: the end of the second
    6-month period following the first 6 months after introduction. -/
def surveillanceMaxMonths : Nat := 18

/-- Art. 6(2): whether a surveillance validity is lawful. -/
def surveillanceOk (months : Nat) : Bool := decide (months ≤ surveillanceMaxMonths)

/-- Art. 6(2): 18 months is within the limit. -/
theorem eighteen_months_ok : surveillanceOk 18 = true := by decide

/-- Art. 6(2): 19 months is beyond the limit. -/
theorem nineteen_months_not_ok : surveillanceOk 19 = false := by decide

/-- Art. 7(3): a Member State's request for immediate intervention is answered within
    five working days. -/
def memberStateResponseWorkingDays : Nat := 5

/-- Art. 7(3): the response time is positive. -/
theorem response_positive : 0 < memberStateResponseWorkingDays := by decide

/-- Art. 7(4): provisional safeguard measures last at most 200 calendar days. -/
def provisionalMaxDays : Nat := 200

/-- Art. 7(4): whether a provisional duration is lawful. -/
def provisionalOk (days : Nat) : Bool := decide (days ≤ provisionalMaxDays)

/-- Art. 7(4): 200 days is within the limit. -/
theorem two_hundred_days_ok : provisionalOk 200 = true := by decide

/-- Art. 7(4): 201 days is beyond the limit. -/
theorem two_hundred_one_not_ok : provisionalOk 201 = false := by decide

/-- Art. 9(1): definitive measures follow consultations where no satisfactory solution is
    reached within 30 days. -/
def seriousConsultationDays : Nat := 30

/-- Art. 9(1): the definitive route requires the consultations to have failed. -/
def definitiveAllowed (noSatisfactorySolution : Bool) : Bool := noSatisfactorySolution

/-- Art. 9(1): without a solution in 30 days, definitive measures may be adopted. -/
theorem definitive_after_failure : definitiveAllowed true = true := rfl

/-- Art. 9(1): a satisfactory solution closes the route. -/
theorem no_definitive_after_solution : definitiveAllowed false = false := rfl

/-- Art. 10(1) and (3): the initial duration is at most 2 years and the extension at most
    2 more, each as a separate limb. -/
def durationOk (initialYears extensionYears : Nat) : Bool :=
  decide (initialYears ≤ 2) && decide (extensionYears ≤ 2)

/-- Art. 10(1) and (3): two years plus two years is lawful. -/
theorem four_year_example_ok : durationOk 2 2 = true := by decide

/-- Art. 10(1): three initial years are too many. -/
theorem three_initial_not_ok (ext : Nat) : durationOk 3 ext = false := by
  unfold durationOk
  simp

/-- Art. 10(6): the total duration, including the provisional period, never exceeds
    4 years. -/
def totalMaxYears : Nat := 4

/-- Art. 10(1), (3) and (6): the two limbs together respect the total. -/
theorem total_le (i e : Nat) (h : durationOk i e = true) : i + e ≤ totalMaxYears := by
  unfold durationOk totalMaxYears at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-! ## Confidentiality (Art. 11) -/

/-- Art. 11: information is treated as confidential only where good cause is shown;
    otherwise it may be made available. -/
def treatedConfidential (goodCause : Bool) : Bool := goodCause

/-- Art. 11: confidentiality needs cause. -/
theorem no_confidentiality_without_cause : treatedConfidential false = false := rfl

/-! ## Anti-circumvention (Art. 12) -/

/-- Art. 12(1): the trigger of the mechanism. -/
structure CircumventionTrigger where
  /-- The imports of a category reach the Annex XV-C volume in the year. -/
  volumeReached : Bool
  /-- Moldova has given a sound justification. -/
  soundJustification : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1): the urgency act is required when the volume is reached and no sound
    justification has been received. -/
def urgencyActRequired (t : CircumventionTrigger) : Bool :=
  t.volumeReached && !t.soundJustification

/-- Art. 12(1): a reached volume without justification triggers the mechanism. -/
theorem trigger_urgency : urgencyActRequired ⟨true, false⟩ = true := rfl

/-- Art. 12(1): a sound justification stops the mechanism. -/
theorem justification_stops : urgencyActRequired ⟨true, true⟩ = false := rfl

/-- Art. 12(2): the suspension of the preferential duty lasts at most 6 months from the
    publication of the decision. -/
def suspensionDeadline (publication : Date) : Date := publication.addMonths 6

/-- Art. 12(2): a decision published on 15 January 2020 suspends until 15 July 2020. -/
theorem deadline_example : suspensionDeadline ⟨2020, 1, 15⟩ = ⟨2020, 7, 15⟩ := by decide

/-- Art. 12(2): the suspension may be lifted before expiry on evidence of a change in
    Moldova's production and export capacity. -/
def liftAllowed (capacityChange : Bool) : Bool := capacityChange

/-- Art. 12(2): with the capacity change shown, lifting is allowed. -/
theorem lift_on_capacity_change : liftAllowed true = true := rfl

/-! ## Committees and procedures (Art. 13) -/

/-- Art. 13: the procedures referenced for the implementing acts of the Regulation. -/
inductive Procedure where
  /-- Advisory, Art. 13(3), for Arts. 6 and 7(1). -/
  | advisory
  /-- Examination, Art. 13(4), for Arts. 8 to 10. -/
  | examination
  /-- Urgency, Art. 13(5) with Art. 8 in conjunction with Art. 4 of Regulation 182/2011,
      for Arts. 7(2) and 12. -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 13(2): for the anti-circumvention mechanism, the assisting committees are the
    CMO committee and the processed-products committee, two of them. -/
def circumventionCommittees : List String := ["CMO", "processed products"]

/-- Art. 13(2): two committees for the anti-circumvention mechanism. -/
theorem circumvention_committees_count : circumventionCommittees.length = 2 := rfl

/-! ## Report (Art. 14) -/

/-- Art. 14(4): the European Parliament may invite the Commission within one month of
    submission. -/
def epInviteInTime (submission invite : Date) : Bool :=
  decide (invite.toDays ≤ (submission.addMonths 1).toDays)

/-- Art. 14(4): one month after submission is in time. -/
theorem invite_at_month : epInviteInTime ⟨2020, 3, 10⟩ ⟨2020, 4, 10⟩ = true := by decide

/-- Art. 14(4): the day after that month is late. -/
theorem invite_late : epInviteInTime ⟨2020, 3, 10⟩ ⟨2020, 4, 11⟩ = false := by decide

/-- Art. 14(5): the report is public no later than three months after submission. -/
def publicInTime (submission publication : Date) : Bool :=
  decide (publication.toDays ≤ (submission.addMonths 3).toDays)

/-- Art. 14(5): three months after submission is in time. -/
theorem public_at_three_months :
    publicInTime ⟨2020, 3, 10⟩ ⟨2020, 6, 10⟩ = true := by decide

/-- Art. 14(5): later than three months is late. -/
theorem public_late : publicInTime ⟨2020, 3, 10⟩ ⟨2020, 6, 11⟩ = false := by decide

/-! ## Entry into force (Art. 15) -/

/-- Art. 15: publication in the Official Journal on 23 March 2016. -/
def published : Date := ⟨2016, 3, 23⟩

/-- Art. 15: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 15: entry into force is one day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 15: the Regulation entered into force on 24 March 2016. -/
theorem entry_eq : entryDate = ⟨2016, 3, 24⟩ := by decide

end EuLaw.Trade.MoldovaSafeguard
