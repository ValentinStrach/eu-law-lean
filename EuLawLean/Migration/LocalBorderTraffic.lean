import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 1931/2006: local border traffic at the external land borders

Regulation (EC) No 1931/2006 of the European Parliament and of the Council of 20 December 2006
laying down rules on local border traffic at the external land borders of the Member States and
amending the provisions of the Schengen Convention, OJ L 405, 30.12.2006, p. 1, corrected by
OJ L 29, 3.2.2007, p. 3, ELI <http://data.europa.eu/eli/reg/2006/1931/oj>, CELEX 32006R1931.

## Version used

The consolidated text of 19 January 2012 (02006R1931-20120119), which includes Regulation (EU)
No 1342/2011 (the Annex on the Kaliningrad oblast and the Polish districts). No pending proposal
is modelled.

## Checked figures and rules

* Art. 3(2): the border area extends no more than 30 km from the border; a district partly
  between 30 and 50 km still counts; the areas listed in the Annex count.
* Art. 3(6): border residents have lawfully resided in the border area for the period set in the
  bilateral Agreement, at least one year, shorter only in exceptional cases the Agreement
  specifies.
* Art. 4: the four entry conditions; Art. 6(2): no entry or exit stamps on the permit.
* Art. 5: each uninterrupted stay at most three months, as set by the Agreement.
* Art. 7(2): the permit is valid only in the border area of the issuing Member State.
* Art. 9: the issuing conditions; Art. 10: validity of one to five years; Art. 11: fees no higher
  than those for short-term multiple-entry visas, or none.
* Art. 13(3): a readmission clause where no general readmission Agreement exists; Art. 14:
  comparable treatment by the third country.
* Art. 15(1), (2): eased border crossing for border residents extends to persons enjoying the
  right of free movement residing in the border area.
* Art. 17(2), (3): penalties include cancelling and revoking permits; abuse records forwarded
  every six months.
* Arts. 18 and 21: Commission report by 19 January 2009; entry into force on the 20th day
  following publication (19 January 2007).

## Assumptions

* Distances are whole kilometres measured from the border line; a district counts under
  Art. 3(2) when its nearest point lies within 30 km and its farthest point within 50 km.
* Residence periods, stays and validity are computed in whole months with `addMonths`.
* Qualitative conditions (alerts, threats, legitimate reasons, exceptional cases) are Boolean
  inputs.

Not modelled: subject matter and scope (Arts. 1, 2), the remaining definitions (Art. 3(1), (3)
to (5), (7), (8)), entry and exit checks (Art. 6(1), (3)), the content and security features of
the permit (Arts. 7(1), (3), 8), issuing authorities and the register (Art. 12), the
consultation of the Commission (Art. 13(1), (2)), checks at eased crossings (Art. 15(3), (4)),
Ceuta and Melilla (Art. 16), effectiveness of penalties (Art. 17(1)), notification of Agreements
(Art. 19) and the amendment of the Schengen Convention (Art. 20).
-/

namespace EuLaw.Migration.LocalBorderTraffic

open EuLaw.Time

/-! ## Dates (Arts. 17, 18 and 21) -/

/-- Publication in OJ L 405 of 30 December 2006. -/
def published : Date := ⟨2006, 12, 30⟩

/-- Art. 21: entry into force on the 20th day following publication (19 January 2007). -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 18: the Commission report on the regime, by 19 January 2009. -/
def reportDue : Date := ⟨2009, 1, 19⟩

/-- Art. 17(3): abuse records forwarded on `last` are next due six months later. -/
def nextAbuseReport (last : Date) : Date := last.addMonths 6

/-! ## Border area (Art. 3(2) and the Annex) -/

/-- Art. 3(2): a local administrative district proposed as part of the border area. -/
structure District where
  /-- Distance in km from the border line to the nearest point of the district. -/
  nearestKm : Nat
  /-- Distance in km from the border line to the farthest point of the district. -/
  farthestKm : Nat
  /-- Art. 3(2), last sentence, and the Annex: the district is listed in the Annex. -/
  listedInAnnex : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(2): the district may be part of the border area. -/
def District.eligible (d : District) : Bool :=
  d.listedInAnnex || (decide (d.nearestKm ≤ 30) && decide (d.farthestKm ≤ 50))

/-- Art. 3(2): a district reaching beyond 50 km and not listed in the Annex is excluded. -/
theorem beyond_fifty_excluded (d : District) (h : 50 < d.farthestKm)
    (ha : d.listedInAnnex = false) : d.eligible = false := by
  have : decide (d.farthestKm ≤ 50) = false := by simp only [decide_eq_false_iff_not]; omega
  simp [District.eligible, ha, this]

/-- The Annex, as inserted by Regulation (EU) No 1342/2011: the Kaliningrad oblast and the Polish
    districts (powiaty) that count as border area. -/
def annex : List String :=
  ["Kaliningrad oblast",
   -- województwo pomorskie
   "pucki", "m. Gdynia", "m. Sopot", "m. Gdańsk", "gdański", "nowodworski", "malborski",
   -- województwo warmińsko-mazurskie
   "m. Elbląg", "elbląski", "braniewski", "lidzbarski", "bartoszycki", "m. Olsztyn",
   "olsztyński", "kętrzyński", "mrągowski", "węgorzewski", "giżycki", "gołdapski", "olecki"]

/-! ## Bilateral Agreements (Arts. 3(6), 5, 13, 14 and 15) -/

/-- Art. 15(1): the forms of eased border crossing. -/
inductive Easing where
  /-- Point (a): crossing points open only to border residents. -/
  | dedicatedCrossingPoints
  /-- Point (b): lanes reserved to border residents. -/
  | reservedLanes
  /-- Point (c): crossing at other places and times, exceptionally. -/
  | otherPlacesAndTimes
  deriving DecidableEq, Repr

/-- The content of a bilateral Agreement with a neighbouring third country. -/
structure Agreement where
  /-- Art. 3(6): the minimum period of lawful residence in the border area, in months. -/
  residenceMonths : Nat
  /-- Art. 3(6): the Agreement specifies exceptional cases with a shorter residence. -/
  exceptionalCases : Bool := false
  /-- Art. 5: the maximum uninterrupted stay, in months. -/
  maxStayMonths : Nat
  /-- Art. 4(a): a valid travel document is also required at the border. -/
  travelDocRequired : Bool := false
  /-- Art. 13(3): a general readmission Agreement exists with the third country. -/
  generalReadmission : Bool := true
  /-- Art. 13(3): the Agreement facilitates readmission of persons abusing the regime. -/
  readmissionClause : Bool := false
  /-- Art. 14: the third country grants comparable treatment. -/
  comparableTreatment : Bool := true
  /-- Art. 15(1): the forms of eased crossing for border residents. -/
  easing : List Easing := []
  /-- Art. 15(2): the eased crossing extends to persons enjoying the right of free movement
      residing in the border area. -/
  easesFreeMovers : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 3(6), 5, 13(3), 14 and 15(2): the Agreement complies with the Regulation. -/
def Agreement.compliant (a : Agreement) : Bool :=
  decide (12 ≤ a.residenceMonths) && decide (a.maxStayMonths ≤ 3) &&
  (a.generalReadmission || a.readmissionClause) && a.comparableTreatment &&
  (a.easing.isEmpty || a.easesFreeMovers)

/-- Art. 5: in a compliant Agreement no uninterrupted stay exceeds three months. -/
theorem stay_at_most_three (a : Agreement) (h : a.compliant = true) : a.maxStayMonths ≤ 3 := by
  simp only [Agreement.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1.2

/-- Art. 3(6): the person is a border resident after `months` months of lawful residence in the
    border area. -/
def borderResident (a : Agreement) (months : Nat) (exceptional : Bool) : Bool :=
  decide (a.residenceMonths ≤ months) || (a.exceptionalCases && exceptional)

/-! ## Entry, stay and the permit (Arts. 4 to 11) -/

/-- The checks on the person at issue and at entry. -/
structure Person where
  /-- Arts. 4(a) and 9(a): a valid travel document. -/
  validTravelDoc : Bool
  /-- Arts. 4(b) and 9(c): an SIS alert for refusing entry. -/
  sisAlert : Bool := false
  /-- Arts. 4(c) and 9(d): a threat to public policy, internal security, public health or
      international relations. -/
  threat : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9: the permit may be issued. -/
def mayIssue (a : Agreement) (p : Person) (residentMonths : Nat) (exceptional
    legitimateReasons : Bool) : Bool :=
  p.validTravelDoc && borderResident a residentMonths exceptional && legitimateReasons &&
  !p.sisAlert && !p.threat

/-- Art. 4: the border resident may cross the border under the regime. -/
def mayEnter (a : Agreement) (p : Person) (holdsPermit : Bool) : Bool :=
  holdsPermit && (!a.travelDocRequired || p.validTravelDoc) && !p.sisAlert && !p.threat

/-- Art. 6(2): no entry or exit stamp is affixed to the permit. -/
def stampsOnPermit : Bool := false

/-- Art. 5: an uninterrupted stay from `entry` to `exit` respects the Agreement. -/
def stayAllowed (a : Agreement) (entry exit : Date) : Bool :=
  decide (entry ≤ exit) && decide (exit ≤ entry.addMonths a.maxStayMonths)

/-- Art. 7(2): the holder may move only within the border area of the issuing Member State. -/
def movementAllowed (inIssuingBorderArea : Bool) : Bool := inIssuingBorderArea

/-- Art. 10: a permit issued on `issued` and expiring on `expiry` has a lawful validity. -/
def validityOk (issued expiry : Date) : Bool :=
  decide (issued.addMonths 12 ≤ expiry) && decide (expiry ≤ issued.addMonths 60)

/-- Art. 11: the fee does not exceed the fee for a short-term multiple-entry visa; it may be
    zero. -/
def feeOk (fee multipleEntryVisaFee : Nat) : Bool := decide (fee ≤ multipleEntryVisaFee)

/-- Art. 11: issuing free of charge is always allowed. -/
theorem free_permit_ok (v : Nat) : feeOk 0 v = true := by simp [feeOk]

/-! ## Penalties (Art. 17) -/

/-- Art. 17(2): the penalties for abuse. -/
inductive Penalty where
  /-- A penalty under national law, such as a fine. -/
  | national
  /-- Cancelling the permit. -/
  | cancellation
  /-- Revoking the permit. -/
  | revocation
  deriving DecidableEq, Repr

/-- Art. 17(2): the penalties national law must make possible include cancelling and revoking
    the permit. -/
def penaltiesComplete (available : List Penalty) : Bool :=
  available.contains .cancellation && available.contains .revocation

end EuLaw.Migration.LocalBorderTraffic
