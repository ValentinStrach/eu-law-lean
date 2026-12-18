import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 1255/97: control posts for animals in transit

Source: Council Regulation (EC) No 1255/97 of 25 June 1997 concerning Community criteria for
control posts and amending the route plan referred to in the Annex to Directive 91/628/EEC,
OJ L 174, 2.7.1997, p. 1, <https://eur-lex.europa.eu/eli/reg/1997/1255/oj>, consolidated version
01997R1255-20070105 (as amended by Regulations 1040/2003 and 1/2005), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01997R1255-20070105>) on 18 December 2026.

Checked figures and rules:
* Art. 1(1): control posts are places where animals rest for at least 12 hours under
  Regulation (EC) No 1/2005.
* Art. 2: the definitions of Directives 64/432/EEC, 90/425/EEC, 91/496/EEC and 91/628/EEC apply
  as necessary (recorded).
* Art. 3(1) to (2): approval by the competent authority with an approval number, possibly
  limited to species, categories or health status, and listing by the Commission.
* Art. 3(3): for approval the post must fulfil Annex I and be in an unrestricted area, under an
  official veterinarian, compliant with animal health, movement and slaughter protection rules,
  and inspected at least twice a year.
* Art. 3(4): suspension in serious cases, lifted only after notification to the Commission and
  the other Member States.
* Art. 3(5): the Commission may suspend or withdraw a post from the list after on-the-spot
  checks showing non-compliance.
* Art. 4(1): the post is used exclusively to receive, feed, water, rest, accommodate, care for
  and dispatch animals; Art. 4(2) allows assembly-centre premises to be approved as control
  posts; Art. 4(3): animals present at the same time only with the same certified health status
  and an approval covering their category; Art. 4(4): notification of the movement by the
  authority of the place of departure (recorded).
* Art. 5: duties of the operator, including notification to the competent authority within one
  working day after departure and keeping the record for at least three years.
* Art. 6(1): the official veterinarian confirms on the journey log, before departure, that the
  animals are fit to continue; Art. 6(2), Art. 6a and Art. 6b: comitology, Council amendment
  power and penalties (recorded, with the 1 May 2004 notification date).
* Art. 7: entry into force on the day of publication and application from 1 January 1999.
* Annex I, point A.5: the post is cleared of animals for at least 24 hours after at most six
  days of use; point A.6: cleansing within 24 hours after departure; point C.6: inspection of
  the animals at least every 12 hours.

Assumptions and readings:
* "At least 12 hours" and "at least twice a year" are read inclusively: exactly 12 hours and
  exactly two inspections satisfy them.
* The one working day of Art. 5(h) is a working-day count, modelled with `addWorkingDays`.
* Not modelled: the health, construction and handling criteria of Annex I beyond the temporal
  figures above, the certification details of Art. 4(3), the message-exchange rules and the
  procedure of Art. 31(2) of Regulation 1/2005.
-/

namespace EuLaw.Agriculture.ControlPosts1997

open EuLaw.Time EuLaw.Institutions.OfficialJournal EuLaw.Institutions.AccessToDocuments

/-! ## Art. 1 and Annex I: the rest period -/

/-- Art. 1(1): the minimum rest, in hours. -/
def minimumRestHours : Nat := 12

/-- Art. 1(1): a rest of at least 12 hours. -/
def sufficientRest (hours : Nat) : Bool :=
  decide (minimumRestHours ≤ hours)

/-- Art. 1(1): the rest is sufficient exactly from 12 hours. -/
theorem sufficient_iff (hours : Nat) : sufficientRest hours = true ↔ 12 ≤ hours := by
  unfold sufficientRest minimumRestHours
  exact decide_eq_true_iff

theorem eleven_hours_insufficient : sufficientRest 11 = false := by decide

theorem twelve_hours_sufficient : sufficientRest 12 = true := by decide

/-! ## Art. 3: approval and listing -/

/-- Art. 3(3): the conditions for approval of a control post. -/
structure ApprovalRequirements where
  /-- Art. 3(3): the area is not subject to prohibition or restrictions. -/
  areaNotRestricted : Bool
  /-- Art. 3(3)(b): under the control of an official veterinarian. -/
  officialVeterinarian : Bool
  /-- Art. 3(3)(c): compliant with animal health, movement and slaughter protection rules. -/
  compliesAnimalHealthRules : Bool
  /-- Art. 3(3)(d): inspected at least twice a year. -/
  inspectedTwiceAYear : Bool
  deriving DecidableEq, Repr

/-- Art. 3(3): all four conditions together. -/
def ApprovalRequirements.met (r : ApprovalRequirements) : Bool :=
  r.areaNotRestricted && r.officialVeterinarian && r.compliesAnimalHealthRules &&
    r.inspectedTwiceAYear

/-- Art. 3(3): the post meets the requirements exactly when all four hold. -/
theorem met_iff (r : ApprovalRequirements) :
    r.met = true ↔
      r.areaNotRestricted = true ∧ r.officialVeterinarian = true ∧
        r.compliesAnimalHealthRules = true ∧ r.inspectedTwiceAYear = true := by
  cases r with
  | mk a b c d => cases a <;> cases b <;> cases c <;> cases d <;>
    simp [ApprovalRequirements.met]

/-- Art. 3(3)(d): the minimum number of inspections per year. -/
def minimumInspectionsPerYear : Nat := 2

theorem one_inspection_insufficient :
    decide (minimumInspectionsPerYear ≤ 1) = false := by decide

theorem two_inspections_sufficient :
    decide (minimumInspectionsPerYear ≤ 2) = true := by decide

/-- Art. 3(4): a suspension may be lifted only after notification of the reasons. -/
def mayLiftSuspension (notified : Bool) : Bool := notified

theorem no_lift_without_notification : mayLiftSuspension false = false := rfl

/-- Art. 3(5): the Commission acts only on a finding of non-compliance. -/
def commissionMaySuspend (nonComplianceFound : Bool) : Bool := nonComplianceFound

theorem no_commission_action_without_non_compliance : commissionMaySuspend false = false := rfl

/-! ## Art. 4: use of the control post -/

/-- Art. 4(1): the functions a control post may serve. -/
inductive ControlPostFunction where
  | receive
  | feed
  | water
  | rest
  | accommodate
  | care
  | dispatchAction
  deriving DecidableEq, Repr

/-- Art. 4(1): the seven named functions. -/
def exclusiveFunctions : List ControlPostFunction :=
  [.receive, .feed, .water, .rest, .accommodate, .care, .dispatchAction]

theorem exclusiveFunctions_count : exclusiveFunctions.length = 7 := rfl

theorem exclusiveFunctions_distinct : exclusiveFunctions.eraseDups.length = 7 := by decide

/-- Art. 4(3): the conditions for animals to be present at the same time. -/
structure CoexistenceConditions where
  /-- Art. 4(3)(a): the same certified health status. -/
  sameHealthStatus : Bool
  /-- Art. 4(3)(b): the health status is certified. -/
  healthStatusCertified : Bool
  /-- Art. 4(3)(c): the category is covered by the approval. -/
  categoryApproved : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3): all three conditions together. -/
def CoexistenceConditions.allowed (c : CoexistenceConditions) : Bool :=
  c.sameHealthStatus && c.healthStatusCertified && c.categoryApproved

/-- Art. 4(3): presence is allowed exactly when all three conditions hold. -/
theorem allowed_iff (c : CoexistenceConditions) :
    c.allowed = true ↔
      c.sameHealthStatus = true ∧ c.healthStatusCertified = true ∧ c.categoryApproved = true := by
  cases c with
  | mk s h a => cases s <;> cases h <;> cases a <;> simp [CoexistenceConditions.allowed]

/-! ## Art. 5: operator duties -/

/-- Art. 5(h): the record is kept for at least three years. -/
def recordRetentionYears : Nat := 3

/-- Art. 5(h): the notification deadline after departure, one working day. -/
def notificationDeadline (departure : Date) : Nat :=
  addWorkingDays [] departure.toDays 1

/-- Art. 5(h): the deadline is never before the next day. -/
theorem notification_not_before_next_day (departure : Date) :
    departure.toDays + 1 ≤ notificationDeadline departure :=
  le_addWorkingDays [] departure.toDays 1

/-! ## Art. 6: fitness to continue -/

/-- Art. 6(1): the animals may leave only when the veterinarian has confirmed them fit. -/
def mayContinueJourney (fitConfirmed : Bool) : Bool := fitConfirmed

theorem no_departure_without_confirmation : mayContinueJourney false = false := rfl

/-! ## Art. 6b: penalties -/

/-- Art. 6b: the date by which the penalty provisions are notified. -/
def penaltyNotificationDate : Date := ⟨2004, 5, 1⟩

/-- Adoption date, from the title of the text ("25 June 1997"). -/
def adoptionDate : Date := ⟨1997, 6, 25⟩

/-- Art. 6b: the notification date comes after the adoption. -/
theorem penalty_date_after_adoption :
    adoptionDate.toDays < penaltyNotificationDate.toDays := by
  decide

/-! ## Art. 7: entry into force and application -/

/-- Publication date, from the OJ header ("L 174, 2.7.1997"). -/
def publicationDate : Date := ⟨1997, 7, 2⟩

/-- Art. 7: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayOfPublication)

/-- Art. 7: application from 1 January 1999. -/
def applicationDate : Date := ⟨1999, 1, 1⟩

theorem entry_is_publication : entryDate = publicationDate := rfl

/-- Art. 7: entry into force precedes the date of application. -/
theorem entry_before_application : entryDate.toDays < applicationDate.toDays := by
  decide

/-! ## Annex I: temporal figures -/

/-- Annex I, point A.5: the maximum period of use between two clearings, in days. -/
def maxUseDays : Nat := 6

/-- Annex I, point A.5: the period without animals after use, in hours. -/
def clearPeriodHours : Nat := 24

/-- Annex I, point C.6: the inspection interval, in hours. -/
def inspectionIntervalHours : Nat := 12

/-- Annex I, point A.5: the clearing period is longer than the minimum rest. -/
theorem clear_period_exceeds_rest : minimumRestHours < clearPeriodHours := by decide

/-- Annex I, point C.6: the inspection interval is the 12-hour rest figure. -/
theorem inspection_every_twelve_hours : inspectionIntervalHours = minimumRestHours := rfl

/-- Annex I, point A.5: the clearing period is one full day. -/
theorem clear_period_one_day : clearPeriodHours / 24 = 1 := by decide

end EuLaw.Agriculture.ControlPosts1997
