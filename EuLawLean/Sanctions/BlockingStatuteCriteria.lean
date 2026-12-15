import EuLawLean.Institutions.OfficialJournal

/-!
# Criteria for the authorisation under the blocking statute: Implementing Regulation (EU)
2018/1101

Source: Commission Implementing Regulation (EU) 2018/1101 of 3 August 2018 laying down the criteria
for the application of the second paragraph of Article 5 of Council Regulation (EC) No 2271/96
protecting against the effects of the extra-territorial application of legislation adopted by a
third country, OJ L 199, 7.8.2018, p. 7, ELI
<http://data.europa.eu/eli/reg_impl/2018/1101/oj>, original text 32018R1101 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the criteria for the second paragraph of Art. 5 of Regulation 2271/96, which allows a
  person to be authorised to comply, in whole or in part, with the listed extra-territorial
  legislation where non-compliance would cause serious damage.
* Art. 2: definitions of listed extra-territorial legislation, subsequent actions, protected
  interests, and applicant.
* Art. 3: the applications are in writing to the Commission (Service for Foreign Policy
  Instruments), give the applicant's contact details, indicate the precise provisions at stake
  and describe the situation.
* Art. 4: the non-cumulative criteria, among them whether the protected interest is specifically
  at risk, and the existence of an ongoing administrative or judicial investigation against the
  applicant.
* Art. 5: where sufficient evidence of serious damage is found, a draft decision with the
  appropriate measures is submitted to the Committee on Extra-territorial Legislation.
* Art. 6: the processing of personal data complies with Regulation 2016/679, the Service for
  Foreign Policy Instruments being the controller.
* Art. 7: entry into force on the day of publication.

Assumptions: the lists of legislation are data; the criteria are modelled by their
non-cumulative logic.
-/

namespace EuLaw.Sanctions.BlockingStatuteCriteria

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Definitions (Art. 2) -/

/-- Art. 2: the definitions of the Regulation. -/
def definitions : List String :=
  ["listed extra-territorial legislation", "subsequent actions", "protected interests",
   "applicant"]

/-- Art. 2: four definitions are given. -/
theorem definition_count : definitions.length = 4 := rfl

/-- Art. 2: a subsequent action is based on the listed legislation. -/
def subsequent (basedOnListed : Bool) : Bool := basedOnListed

/-- Art. 2: a subsequent action is based on the listed legislation. -/
theorem subsequent_is_based : subsequent true = true := rfl

/-! ## Applications (Art. 3) -/

/-- Art. 3: an application is valid only if it indicates the provisions at stake and describes
    the situation. -/
def validApplication (provisionsIndicated situationDescribed : Bool) : Bool :=
  provisionsIndicated && situationDescribed

/-- Art. 3: both are needed. -/
theorem application_needs_both (p : Bool) : validApplication p false = false := by
  cases p <;> rfl

/-- Art. 3: the application is submitted in writing. -/
def inWriting (written : Bool) : Bool := written

/-- Art. 3: the electronic address is accepted as a written form of submission. -/
def electronicSubmission : Bool := true

/-- Art. 3: the submission may be electronic. -/
theorem electronic : electronicSubmission = true := rfl

/-! ## Non-cumulative criteria (Art. 4) -/

/-- Art. 4: the criteria are non-cumulative: any of them may be relevant, none is required. -/
def anyMet (criteria : List Bool) : Bool :=
  criteria.any id

/-- Art. 4: with one criterion met, the assessment is positive. -/
theorem one_met : anyMet [false, true, false] = true := by
  decide

/-- Art. 4: with none met, it is not. -/
theorem none_met : anyMet [false, false, false] = false := by
  decide

/-- Art. 4: this is exactly the difference from a cumulative reading, which would fail on
    [false, true, false]. -/
def allMet (criteria : List Bool) : Bool :=
  criteria.all id

/-- The two readings differ on a partial list. -/
theorem cumulative_differs : allMet [false, true, false] ≠ anyMet [false, true, false] := by
  decide

/-- Art. 4: the protected interest at risk criterion. -/
def protectedInterestAtRisk (_context : String) : Bool := true

/-- Art. 4: the ongoing investigation criterion. -/
def investigationOngoing (investigation : Bool) : Bool := investigation

/-! ## Outcome (Art. 5) -/

/-- Art. 5: a draft decision is submitted only where sufficient evidence of serious damage is
    found. -/
def draftDecision (seriousDamage : Bool) : Bool :=
  seriousDamage

/-- Art. 5: with serious damage, the draft decision is submitted. -/
theorem submitted : draftDecision true = true := rfl

/-- Art. 5: without it, not. -/
theorem not_submitted : draftDecision false = false := rfl

/-- Art. 5: the measures are those appropriate to the damage, modelled by the number of measures
    matching the number of damages. -/
def measuresFor (damages : Nat) : Nat :=
  damages

/-- Art. 5: one damage needs one measure. -/
theorem one_measure : measuresFor 1 = 1 := rfl

/-- Art. 5: two damages need two measures. -/
theorem two_measures : measuresFor 2 = 2 := rfl

/-! ## Data protection (Art. 6) -/

/-- Art. 6: the processing complies with Regulation 2016/679. -/
def gdprCompliant (compliant : Bool) : Bool :=
  compliant

/-- Art. 6: the Service for Foreign Policy Instruments is the controller. -/
def controller : String := "Service for Foreign Policy Instruments"

/-- Art. 6: the controller is the FPI service. -/
theorem controller_fpi : controller = "Service for Foreign Policy Instruments" := rfl

/-! ## Entry into force (Art. 7) -/

/-- Art. 7: entry into force on the day of publication, under the Official Journal model. -/
def entryOn (d : Date) : Date :=
  entryIntoForce d (some .dayOfPublication)

/-- Art. 7: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 7: the OJ of 7 August 2018 is the entry day. -/
theorem entry_2018 : entryOn ⟨2018, 8, 7⟩ = ⟨2018, 8, 7⟩ := rfl

end EuLaw.Sanctions.BlockingStatuteCriteria
