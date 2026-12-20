import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 1739/2006: termination of the silicon interim review

Source: Council Regulation (EC) No 1739/2006 of 23 November 2006 terminating the partial interim
review of anti-dumping measures applicable to imports of silicon originating in the Russian
Federation, OJ L 329, 25.11.2006, p. 3,
<https://eur-lex.europa.eu/eli/reg/2006/1739/oj>, text of CELEX 32006R1739 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32006R1739>) on 18 December 2026. The act was never
consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1(1): the partial interim review under Art. 11(3) of Regulation 384/96 on silicon from
  Russia is terminated.
* Art. 1(2): the anti-dumping measures in force with regard to the two applicant companies are
  maintained, without affecting their duration.
* Recitals: the definitive duty for the applicant is 22,7 %, an undertaking having been accepted;
  the request of 6 February 2006 was withdrawn on 29 May 2006; the investigation period was
  1 April 2005 to 31 March 2006.
* Art. 2: entry into force on the day following publication.

Assumptions and readings:
- The duty is kept in tenths of a percent (22,7 % is 227).
- The withdrawal argument of one interested party is rejected because the measure already in
  force is not removed by the termination.
-/

namespace EuLaw.Trade.SiliconAD2006

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The duty -/

/-- The definitive duty for the applicant, in tenths of a percent.
-/
def dutyTenthsPercent : Nat := 227

/-- The same duty in basis points.
-/
def dutyBasisPoints : Nat := 2270

theorem duty_conversion : dutyBasisPoints = 10 * dutyTenthsPercent := rfl

/-- The duty is below 100 %.
-/
theorem duty_below_total : dutyTenthsPercent < 1000 := by decide

/-! ## The investigation period -/

/-- The start of the investigation period, 1 April 2005.
-/
def ipStart : Date := ⟨2005, 4, 1⟩

/-- The end of the investigation period, 31 March 2006.
-/
def ipEnd : Date := ⟨2006, 3, 31⟩

/-- The period is exactly the twelve months ending the day before 1 April 2006.
-/
theorem ip_exactly_one_year :
    ipStart.addMonths 12 = (⟨2006, 4, 1⟩ : Date) ∧ ipEnd.toDays + 1 = (⟨2006, 4, 1⟩ : Date).toDays := by
  constructor
  · decide
  · decide

/-- The period is not empty.
-/
theorem ip_nonempty : ipStart.toDays < ipEnd.toDays := by
  decide

/-! ## The request and its withdrawal -/

/-- The request date, from recital 2 ("6 February 2006").
-/
def requestDate : Date := ⟨2006, 2, 6⟩

/-- The withdrawal date, from recital 8 ("29 May 2006").
-/
def withdrawalDate : Date := ⟨2006, 5, 29⟩

theorem withdrawal_after_request : requestDate.toDays < withdrawalDate.toDays := by
  decide

/-- The request came within the investigation period.
-/
theorem request_within_ip :
    ipStart.toDays ≤ requestDate.toDays ∧ requestDate.toDays ≤ ipEnd.toDays := by
  decide

/-- The withdrawal came after the investigation period ended.
-/
theorem withdrawal_after_ip : ipEnd.toDays < withdrawalDate.toDays := by
  decide

/-! ## Art. 1: the measure is kept -/

/-- The termination of the review leaves the measure in force.
-/
def measureMaintained (reviewTerminated : Bool) : Bool :=
  reviewTerminated

theorem termination_keeps_measure : measureMaintained true = true := rfl

/-- The duration is computed from the original measure and does not depend on the review.
-/
def expiry (original : Date) : Date :=
  original.addMonths 60

/-- A review, whatever its outcome, does not change the expiry.
-/
theorem review_does_not_change_expiry (original : Date) (reviewOngoing : Bool) :
    (if reviewOngoing then expiry original else expiry original) = expiry original := by
  cases reviewOngoing <;> rfl

/-! ## Art. 2: entry into force -/

/-- Publication date, from the OJ header ("25.11.2006").
-/
def publicationDate : Date := ⟨2006, 11, 25⟩

/-- Art. 2: entry into force on the day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Adoption date, from the title ("23 November 2006").
-/
def adoptionDate : Date := ⟨2006, 11, 23⟩

theorem adoption_before_publication : adoptionDate.toDays < publicationDate.toDays := by
  decide

end EuLaw.Trade.SiliconAD2006
