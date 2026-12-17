import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 847/2004: air service agreements with third countries

Source: Regulation (EC) No 847/2004 of the European Parliament and of the Council of 29 April 2004
on the negotiation and implementation of air service agreements between Member States and third
countries, OJ L 157, 30.4.2004, p. 7, ELI <http://data.europa.eu/eli/reg/2004/847/oj>, text
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/32004R0847>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 10: entry into force on the thirtieth day following publication, 30 May 2004 for the OJ
  of 30 April 2004.

## Provisions modelled

* Art. 1(2): notification at least one calendar month before the negotiations, the earliest
  negotiation date computed and the boundary proved both ways.
* Art. 1(4): the Commission's 15 working days to object, reusing `addWorkingDays`, proved to be
  at least fifteen calendar days.
* Art. 2: equal treatment of Community air carriers, the carrier status and the establishment
  both proved necessary.
* Art. 3: no new arrangement reducing the number of designable carriers, the boundary proved
  (the same number allowed, one fewer refused).
* Art. 4(2), (3): without the standard clauses the agreement needs the committee procedure,
  with them it is authorised directly.
* Art. 5: distribution of traffic rights, non-discriminatory AND transparent, each proved
  necessary.
* Art. 6: eight weeks for publication, and new procedures communicated at least eight weeks
  (56 days) before entry into force, both boundaries proved.
* Art. 8: confidential information is shared only if the Member State allows it.
* Art. 9: ß application to Gibraltar airport while the 1987 arrangements are not in operation.
* Art. 10: entry into force thirty days after publication, on 30 May 2004.

## Assumptions and readings

* Art. 1(2) "one calendar month" is a calendar month (`Date.addMonths`), and the negotiation is in
  time when it starts on or after the notification plus one month. The exceptional-circumstances
  route (less than a month's notice, information as soon as possible) is noted, not computed.
* Art. 1(4)'s fifteen working days use `addWorkingDays` of `Institutions/AccessToDocuments`,
  weekends and holidays being a parameter.
* Art. 6's eight weeks are 56 days.
* Art. 3 compares the number of Community air carriers designable under the existing and the new
  arrangement, for the whole market or a city pair, as the text says.
* Art. 4(3)'s provisional application pending the committee outcome is noted, not modelled.
* Not modelled, and named in the articles JSON: Art. 7 (committee procedure).
-/

namespace EuLaw.Aviation.AirServiceAgreements

open EuLaw.Time EuLaw.Institutions EuLaw.Institutions.OfficialJournal

/-! ## Art. 1(2): notification one month ahead -/

/-- Art. 1(2): the earliest date on which negotiations may start after a notification. -/
def earliestNegotiation (notified : Date) : Date :=
  notified.addMonths 1

/-- Art. 1(2): negotiations scheduled at least one calendar month after the notification. -/
def negotiationInTime (notified scheduled : Date) : Bool :=
  decide (earliestNegotiation notified ≤ scheduled)

/-- A notification on 1 March 2026 opens negotiations from 1 April 2026. -/
theorem earliestNegotiation_example :
    earliestNegotiation ⟨2026, 3, 1⟩ = ⟨2026, 4, 1⟩ := by decide

/-- A negotiation scheduled for 31 March 2026 after a 1 March notification is too early. -/
theorem too_early : negotiationInTime ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = false := by decide

/-- Exactly one month later is in time. -/
theorem exactly_one_month : negotiationInTime ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = true := by decide

/-- Later is in time too. -/
theorem later_in_time : negotiationInTime ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ = true := by decide

/-! ## Art. 1(4): the Commission's fifteen working days -/

/-- Art. 1(4): the day on which the Commission's objection period ends. -/
def objectionDeadline (hol : List Date) (notified : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol notified.toDays 15

/-- Fifteen working days are at least fifteen calendar days. -/
theorem fifteen_days_le_objectionDeadline (hol : List Date) (d : Date) :
    d.toDays + 15 ≤ objectionDeadline hol d :=
  AccessToDocuments.le_addWorkingDays hol d.toDays 15

/-- A later notification never shortens the period. -/
theorem objectionDeadline_mono (hol : List Date) {a b : Date} (h : a.toDays ≤ b.toDays) :
    objectionDeadline hol a ≤ objectionDeadline hol b :=
  AccessToDocuments.addWorkingDays_mono_start hol h 15

/-! ## Art. 2: equal treatment -/

/-- Art. 2: a carrier is treated as a Community air carrier with an establishment when it is
    one and has such an establishment. -/
def equalTreatmentApplies (communityCarrier establishment : Bool) : Bool :=
  communityCarrier && establishment

theorem neither : equalTreatmentApplies false false = false := rfl

/-- A third-country carrier is not covered. -/
theorem third_country_carrier_excluded (e : Bool) : equalTreatmentApplies false e = false := rfl

/-- A Community carrier without establishment is not covered. -/
theorem no_establishment_excluded : equalTreatmentApplies true false = false := rfl

/-- With both, it is covered. -/
theorem both_covered : equalTreatmentApplies true true = true := rfl

/-! ## Art. 3: no more restrictive arrangement -/

/-- Art. 3: a new arrangement reduces the designable carriers when fewer may be designated
    after it than before, in the whole market or for a city pair. -/
def reducesDesignation (before after : Nat) : Bool :=
  decide (after < before)

/-- The same number is allowed. -/
theorem same_number_allowed : reducesDesignation 3 3 = false := by decide

/-- One fewer is refused. -/
theorem one_fewer_refused : reducesDesignation 3 2 = true := by decide

/-- More is allowed. -/
theorem more_allowed : reducesDesignation 3 4 = false := by decide

/-! ## Art. 4: conclusion -/

/-- Art. 4(2), (3): the committee procedure is needed exactly when the standard clauses are not
    incorporated. -/
def needsCommittee (standardClausesIncorporated : Bool) : Bool :=
  !standardClausesIncorporated

theorem direct_authorisation_with_clauses :
    needsCommittee true = false := rfl

theorem committee_without_clauses : needsCommittee false = true := rfl

/-! ## Art. 5: distribution of traffic rights -/

/-- Art. 5: the distribution procedure must be non-discriminatory AND transparent. -/
def distributionLawful (nonDiscriminatory transparent : Bool) : Bool :=
  nonDiscriminatory && transparent

theorem discriminatory_refused : distributionLawful false true = false := rfl

theorem opaque_refused : distributionLawful true false = false := rfl

theorem lawful_when_both : distributionLawful true true = true := rfl

/-! ## Art. 6: eight weeks -/

/-- Art. 6: eight weeks, in days. -/
def eightWeeksDays : Nat := 56

/-- Art. 6: new procedures must reach the Commission at least eight weeks before they enter
    into force. -/
def communicatedInTime (communicated entryIntoForce : Date) : Bool :=
  decide (communicated.addDays eightWeeksDays ≤ entryIntoForce)

/-- Exactly eight weeks before is in time. -/
theorem eight_weeks_before : communicatedInTime ⟨2026, 1, 1⟩ ⟨2026, 2, 26⟩ = true := by decide

/-- One day less is late. -/
theorem one_day_late : communicatedInTime ⟨2026, 1, 2⟩ ⟨2026, 2, 26⟩ = false := by decide

/-! ## Art. 8: confidentiality -/

/-- Art. 8: information marked confidential is shared with other Member States only if the
    Member State cleared it. -/
def mayShare (confidential cleared : Bool) : Bool :=
  !confidential || cleared

/-- Confidential without clearance: not shared. -/
theorem confidential_not_shared : mayShare true false = false := rfl

/-- Confidential with clearance: shared. -/
theorem confidential_cleared : mayShare true true = true := rfl

/-- Non-confidential: always shared. -/
theorem non_confidential_shared (c : Bool) : mayShare false c = true := by cases c <;> rfl

/-! ## Art. 9: Gibraltar -/

/-- Art. 9: the Regulation applies to Gibraltar airport only once the 1987 arrangements are in
    operation. -/
def appliesToGibraltar (isGibraltar arrangementsInOperation : Bool) : Bool :=
  !isGibraltar || arrangementsInOperation

theorem gibraltar_suspended : appliesToGibraltar true false = false := rfl

theorem gibraltar_when_arrangements : appliesToGibraltar true true = true := rfl

/-- Elsewhere the Regulation applies without any condition. -/
theorem elsewhere_applies (a : Bool) : appliesToGibraltar false a = true := by
  cases a <;> rfl

/-! ## Art. 10: entry into force -/

/-- OJ L 157 of 30 April 2004. -/
def publication : Date := ⟨2004, 4, 30⟩

/-- Art. 10: entry into force on the thirtieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 30))

/-- Art. 10 is a thirty-day offset from publication. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 30 :=
  entryIntoForce_offset d (.nthDayFollowing 30) 30 rfl

/-- The Regulation entered into force on 30 May 2004. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2004, 5, 30⟩ := by decide

/-! ## Art. 7: committee procedure -/

/-- Art. 7(1): the committee of Art. 11 of Regulation 2408/92 assists the Commission. -/
def committee : String := "Article 11 committee of Regulation (EEC) No 2408/92"

/-- Art. 7(2): Arts. 3 and 7 of Decision 1999/468, the advisory procedure. -/
def comitologyArticles : List Nat := [3, 7]

theorem advisory_procedure : comitologyArticles = [3, 7] := rfl

/-- Art. 7(2): the advisory procedure leaves the final decision to the Commission, whatever
    the committee opinion. -/
def commissionMayAdopt (_opinionFavourable : Bool) : Bool := true

theorem adopts_despite_opinion : commissionMayAdopt false = true := rfl

/-- Art. 7(3): the committee adopts its own rules of procedure. -/
def ownRules : Bool := true

end EuLaw.Aviation.AirServiceAgreements
