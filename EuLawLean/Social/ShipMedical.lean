import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Medical treatment on board vessels: Council Directive 92/29/EEC

Source: Council Directive 92/29/EEC of 31 March 1992 on the minimum safety and health
requirements for improved medical treatment on board vessels, OJ L 113, 30.4.1992, p. 19,
ELI <http://data.europa.eu/eli/dir/1992/29/oj>, consolidated version
01992L0029-20191120 (Directive (EU) 2019/1243 on delegation and the 2019 corrigendum),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the definitions, including the vessel categories of Annex I: A, sea-going or
  sea-fishing vessels without limit on trip length; B, those making trips of less than
  150 nautical miles from the nearest port with adequate medical equipment; C, harbour
  vessels, boats and craft staying very close to shore or without cabin accommodation
  beyond a wheelhouse.
* Art. 2(1)(a): medical supplies at least of the quality of Annex II for the vessel's
  category; (b) quantities by the nature of the voyage, cargo and number of workers;
  (c) a checklist per Annex IV.
* Art. 2(2): life-rafts and life-boats carry a watertight medicine chest with at least
  the category C supplies.
* Art. 2(3): a sick-bay is required on vessels of more than 500 gross registered tonnes,
  with a crew of 15 or more workers and a voyage of more than three days.
* Art. 2(4): a doctor is required on vessels with a crew of 100 or more workers engaged
  on an international voyage of more than three days.
* Art. 3: antidotes for the dangerous substances of Annex III.
* Art. 4: the allocation of responsibilities between owners and masters.
* Art. 5: guides to the medical supplies and training.
* Art. 6: free radio medical consultations, from designated centres.
* Art. 7: an annual inspection of each vessel.
* Art. 8, 8a and 8b: amendment of the Annexes by delegated acts, five years from
  26 July 2019, report nine months before the end, tacit extension unless opposed within
  three months, revocation, objection within two months extended by two, urgency.
* Art. 8b: the urgency procedure for the delegated acts.
* Art. 9: transposition by 31 December 1994.
* Art. 9a: a report on practical implementation every five years.
* Art. 10: addressees.

Assumptions: none. Not modelled: the detailed medicine lists of Annex II.
-/

namespace EuLaw.Social.ShipMedical

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Vessel categories (Art. 1, Annex I) -/

/-- Annex I: the three vessel categories. -/
inductive VesselCategory where
  /-- Long trips, any length. -/
  | longTrips
  /-- Trips of less than 150 nautical miles. -/
  | shortTrips
  /-- Harbour or shore craft.
      The medicine chests of life-rafts follow this one. -/
  | harbour
  deriving DecidableEq, Repr

/-- Annex I: three categories. -/
def categories : List VesselCategory := [.longTrips, .shortTrips, .harbour]

/-- Annex I: three. -/
theorem category_count : categories.length = 3 := rfl

/-- Annex I: the 150-nautical-mile limit of category B, strict. -/
def withinShortTrips (nauticalMiles : Nat) : Bool := decide (nauticalMiles < 150)

/-- Annex I: a 149-mile trip is short. -/
theorem short_149 : withinShortTrips 149 = true := by decide

/-- Annex I: a 150-mile trip is not (`less than 150`). -/
theorem not_short_150 : withinShortTrips 150 = false := by decide

/-! ## Sick-bay and doctor (Art. 2) -/

/-- Art. 2(3): the sick-bay threshold, more than 500 gross registered tonnes, a crew of
    15 or more and a voyage of more than three days. -/
def sickBayRequired (tonnage crew tripDays : Nat) : Bool :=
  decide (500 < tonnage) && decide (15 ≤ crew) && decide (3 < tripDays)

/-- Art. 2(3): 501 tonnes, 15 workers, 4 days: required. -/
theorem sick_bay_required : sickBayRequired 501 15 4 = true := by decide

/-- Art. 2(3): exactly 500 tonnes is not more than 500. -/
theorem sick_bay_at_500 : sickBayRequired 500 15 4 = false := by decide

/-- Art. 2(3): 14 workers is below 15. -/
theorem sick_bay_crew_14 : sickBayRequired 501 14 4 = false := by decide

/-- Art. 2(3): a 3-day voyage is not more than three days. -/
theorem sick_bay_three_days : sickBayRequired 501 15 3 = false := by decide

/-- Art. 2(4): the doctor threshold, a crew of 100 or more on an international voyage of
    more than three days. -/
def doctorRequired (t : Nat × Nat × Bool) : Bool :=
  decide (100 ≤ t.1) && decide (3 < t.2.1) && t.2.2

/-- Art. 2(4): 100 workers on a 4-day international voyage: required. -/
theorem doctor_required : doctorRequired (100, 4, true) = true := by decide

/-- Art. 2(4): 99 workers is below 100. -/
theorem doctor_crew_99 : doctorRequired (99, 4, true) = false := by decide

/-- Art. 2(4): a domestic voyage needs no doctor under this article. -/
theorem doctor_domestic : doctorRequired (100, 4, false) = false := by decide

/-- Art. 2(2): the minimum category of the life-raft medicine chests. -/
def lifeRaftChestCategory : VesselCategory := .harbour

/-- Art. 2(2): the chests follow category C. -/
theorem chest_category : lifeRaftChestCategory = .harbour := rfl

/-! ## Antidotes, consultation and inspection (Arts. 3, 6 and 7) -/

/-- Art. 3: a vessel carrying substances of Annex III carries the corresponding
    antidotes. -/
def antidotesRequired (carriesListedSubstance : Bool) : Bool := carriesListedSubstance

/-- Art. 3: with such a substance, the antidotes are required. -/
theorem antidotes_with_substance : antidotesRequired true = true := rfl

/-- Art. 3: without, not. -/
theorem no_antidotes_plain : antidotesRequired false = false := rfl

/-- Art. 6: the radio medical consultations are free of charge for the workers. -/
def consultationCharged (_worker : String) : Nat := 0

/-- Art. 6: a worker pays nothing. -/
theorem consultation_free : consultationCharged "worker" = 0 := rfl

/-- Art. 7: the inspection is annual, so within twelve months of the last one. -/
def inspectionDue (last : Date) : Date := last.addMonths 12

/-- Art. 7: an inspection is in time up to the annual due date. -/
def inspectionInTime (last done : Date) : Bool :=
  decide (done.toDays ≤ (inspectionDue last).toDays)

/-- Art. 7: 12 months later is in time. -/
theorem inspection_at_year :
    inspectionInTime ⟨2025, 3, 15⟩ ⟨2026, 3, 15⟩ = true := by decide

/-- Art. 7: the day after is late. -/
theorem inspection_late : inspectionInTime ⟨2025, 3, 15⟩ ⟨2026, 3, 16⟩ = false := by
  decide

/-! ## Delegation and transposition (Arts. 8a and 9) -/

/-- Art. 8a(2): five years of delegation from 26 July 2019. -/
def delegationFrom : Date := ⟨2019, 7, 26⟩

/-- Art. 8a(2): the end of the period, 26 July 2024. -/
def delegationEnd : Date := delegationFrom.addMonths 60

/-- Art. 8a(2): the report by 26 October 2023. -/
def reportDeadline : Date := delegationFrom.addMonths 51

/-- Art. 8a(2): the opposition by 26 April 2024. -/
def oppositionDeadline : Date := delegationFrom.addMonths 57

/-- Art. 8a(2): the three dates. -/
theorem delegation_dates :
    delegationEnd = ⟨2024, 7, 26⟩ ∧ reportDeadline = ⟨2023, 10, 26⟩ ∧
    oppositionDeadline = ⟨2024, 4, 26⟩ := by decide

/-- Art. 8b: under urgency, the act applies unless objected, and is repealed on objection. -/
def urgencyOutcome (objected : Bool) : String :=
  if objected then "repealed" else "applies"

/-- Art. 8b(1): no objection, it applies. -/
theorem urgency_applies : urgencyOutcome false = "applies" := rfl

/-- Art. 8b(2): an objection repeals it. -/
theorem urgency_repealed : urgencyOutcome true = "repealed" := rfl

/-- Art. 9(1): transposition by 31 December 1994. -/
def transpositionDeadline : Date := ⟨1994, 12, 31⟩

/-- Art. 9(1): whether a transposition date is in time. -/
def transposedBy (d : Date) : Bool := decide (d.toDays ≤ transpositionDeadline.toDays)

/-- Art. 9(1): on the deadline, in time. -/
theorem transposed_at_deadline : transposedBy ⟨1994, 12, 31⟩ = true := by decide

/-- Art. 9(1): one day later, late. -/
theorem transposed_late : transposedBy ⟨1995, 1, 1⟩ = false := by decide

/-- Art. 9a: the implementation report every five years. -/
def reportCycleYears : Nat := 5

end EuLaw.Social.ShipMedical
