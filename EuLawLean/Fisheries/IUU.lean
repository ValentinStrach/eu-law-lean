import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Fisheries.Control

/-!
# Council Regulation (EC) No 1005/2008: the IUU Regulation

Council Regulation (EC) No 1005/2008 of 29 September 2008 establishing a Union system to prevent,
deter and eliminate illegal, unreported and unregulated fishing (OJ L 286, 29.10.2008, p. 1),
ELI <http://data.europa.eu/eli/reg/2008/1005/oj>.

Source: consolidated version 02008R1005-20260110, retrieved from CELLAR on 11 December 2026. It
includes Commission Regulations 1010/2009, 86/2010, 202/2011, Implementing Regulation 2022/1479
(Annex I) and Regulation (EU) 2023/2842 (Art. 4 of that Regulation amends Regulation 1005/2008).
The text of Regulation 2023/2842 was also read (Arts. 4, 7 and 8, and Art. 91a of Regulation
1224/2009 as inserted by its Art. 1), and the original 2008 text was read for the deleted
Art. 44. No later amending act is recorded by CELLAR.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(8) and Annex I: fishery products are products of CN Chapter 03 and headings 1604 and
  1605, except the products listed in Annex I (for example aquaculture products obtained from
  fry or larvae, ornamental fish, live freshwater fish).
* Art. 3 (as replaced by Reg 2023/2842): a vessel is presumed engaged in IUU fishing if,
  contrary to the conservation and management measures applicable in the fishing area, it
  carried out an activity listed in Art. 90(2), points (a) to (m), of Reg 1224/2009, or a
  serious infringement under Art. 90(3), points (a) to (f), (h), (i), (j), (l) and (n).
* Art. 4(2): third-country fishing vessels may not access ports, port services, land or
  tranship unless they meet the requirements of the Regulation, except force majeure or
  distress (Art. 18 Unclos) for services strictly necessary to remedy it. Art. 4(3):
  transhipments involving third-country vessels are prohibited in Union waters and take place
  only in port. Art. 4(4): Member State vessels may not tranship at sea, outside Union waters,
  catches from third-country vessels unless registered as carrier vessels under an RFMO.
* Art. 5: designated ports only; list sent by 15 January of each year; changes notified at
  least 15 days before they take effect.
* Art. 6(1): prior notice at least three working days before the estimated time of arrival;
  Art. 6(2): accompanied by a validated catch certificate if fishery products are on board;
  Art. 6(3): the Commission may set another notification period.
* Art. 7(1): port access only if the Art. 6(1) information is complete and, with fish on board,
  the catch certificate accompanies it. Art. 7(3): derogation with storage; if the check is not
  completed within 14 days of the landing, the products may be confiscated.
* Art. 8(2), Art. 22(4) and (5): declarations and catch certificates kept for three years or
  longer.
* Art. 9(1): inspections of at least 5 % of landing and transhipment operations by
  third-country vessels each year, without prejudice to higher RFMO thresholds. Art. 9(2):
  vessels sighted (Art. 48), reported under the alert system, presumed IUU (Art. 25) or on an
  RFMO IUU list (Art. 30) are inspected in all cases.
* Art. 11(2): evidence of IUU fishing at inspection: no landing, transhipment or port services.
* Art. 12(1) to (3): importation of IUU products is prohibited; imports need a catch certificate
  validated by the flag State.
* Art. 12a and 12b (inserted by Reg 2023/2842): CATCH, integrated in TRACES; Art. 12b(1)(b):
  quantity management, the raw-material weight imported under one certificate may not exceed
  the validated weight; Art. 12b(1)(c): EU Single Window interface by 10 January 2028.
* Art. 14(1): indirect imports in the same form: originals of the certificates (and of the
  processing statement, if any) if the whole consignment is exported, copies otherwise; plus a
  single transport document (whole consignment) or a document validated by the transit country
  (split consignment). Art. 14(2): processed products: a statement of the processing plant
  endorsed by its authorities (Annex IV), with the original certificates if all the catches were
  used and copies if only part was.
* Art. 16(1) (as replaced): the importer submits the catch certificate and accompanying
  documents electronically via CATCH at least three working days before the estimated time of
  arrival at the place of entry; the deadline may be adapted. Art. 16(2) and (3): approved
  economic operators advise within the same deadline and keep the documents.
* Art. 17(4): verifications are mandatory in five cases; Art. 17(6)(b): reply to a request for
  assistance within 15 days, extendable by at most 15 further days.
* Art. 18(1): seven grounds for refusal without further evidence; Art. 18(2): four grounds after
  a request for assistance, including no reply within the deadline.
* Arts. 31 to 34: identification of non-cooperating third countries by the Commission (Art. 31),
  prior notification of the possibility of identification with time to answer and remedy
  (Art. 32), listing by the Council by qualified majority (Art. 33), removal when the situation is
  rectified (Art. 34).
* Art. 36: emergency measures of at most six months, extendable by at most six months.
* Art. 37: measures against vessels on the Union IUU vessel list (point 5: third-country IUU
  vessels may not enter port except force majeure or distress, or on condition that the catches
  on board are confiscated).
* Art. 38: eleven measures against listed non-cooperating countries; point 1: the import ban may
  be limited to a stock or species; point 10: Union owners must request deregistration within two
  months of publication of the list; point 11: no port access, landing or transhipment.
* Art. 42: a serious infringement is one listed in Art. 90(2) or considered serious under
  Art. 90(3) of Reg 1224/2009. Art. 43 (as replaced): measures and sanctions under Title VIII of
  Reg 1224/2009.
* Arts. 44 to 47 were deleted by Art. 4, point (18), of Reg 2023/2842. Former Art. 44(2): maximum
  sanction of at least five times the value of the fishery products obtained, at least eight
  times for a repeated serious infringement within a five-year period. Art. 91a of Reg
  1224/2009 (applicable through Art. 43): minimum at least the value and maximum at least five
  times the value; for a repeated serious infringement within a three-year period, minimum at
  least twice and maximum at least eight times the value.
* Art. 57: application from 1 January 2010.
* Reg 2023/2842, Art. 7(11): Art. 4 applies from 10 January 2026, except its points (13), (19)
  and (20) (Art. 38 points 10 and 11, Art. 54), which apply from 9 January 2024. Art. 8(5):
  until 10 January 2028 importers may submit via CATCH certificates validated before 10 January
  2026 under the former Annexes. Art. 8(6): for countries already listed on 9 January 2024, the
  deregistration request under Art. 38 point 10 is due by 10 March 2024.

## Difference with the figures given for this task

The repetition period for the "eight times" maximum is no longer five years: Art. 44 was deleted
from 10 January 2026 and Art. 91a(2) of Reg 1224/2009 uses a three-year period. Both are modelled,
with the regime chosen by the date the infringement was committed.

## Case law

C-77/20 (judgment of 11 February 2021), read in this run: Arts. 89 and 90 of Reg 1224/2009, read
in the light of the principle of proportionality (Art. 49(3) of the Charter), do not preclude a
national provision imposing, for a breach of a technical measure, both a fine and the mandatory
forfeiture of the catches and prohibited gear. This supports `accompanyingConfiscationAllowed`.

## Not modelled

Arts. 19 to 22 (transit, re-export, flag State notifications, records), Arts. 23 to 30 (alerts
and the Union IUU vessel list procedure), Arts. 39 to 41 (nationals), Arts. 48 to 56 (sightings,
mutual assistance, committee, reporting), Annexes II to IV, the full list of Annex I, the RFMO
catch documentation schemes of Art. 13 and the derogations of Art. 6(4) for fisheries agreements.

## Assumptions

* "At least n working days before" arrival: the days from the notice day up to the day before
  arrival contain at least n working days (Saturdays, Sundays and the given public holidays are
  not working days, as in `EuLaw.Time.Reg1182_71`).
* Art. 7(3): the products may be confiscated from the day after the 14th day following landing.
* Art. 17(6)(b): days are calendar days.
* Art. 4(4): "registered as carrier vessels" refers to the receiving Member State vessel.
* Art. 4(2): the force majeure or distress exception also covers vessels flagged to a listed
  non-cooperating country (Art. 38 point 11 is silent; Art. 18 Unclos applies).
* Art. 18(1)(g) refers to identification under Art. 31, which precedes listing under Art. 33.
  The procedure may end without identification or listing; the model allows a return to the
  initial stage before listing.
* The sanction regime is the one in force on the day the infringement was committed (former
  Art. 44 before 10 January 2026, Art. 91a of Reg 1224/2009 from that date). A repeated
  infringement is one committed no later than the same calendar date five (or three) years after
  the previous one.
* Reg 2023/2842, Art. 8(5): "until 10 January 2028" excludes that day, consistently with the
  10 January 2028 milestone of `EuLaw.Fisheries.Control`.
* Amounts are in cents; weights in kilograms; rates in basis points.
-/

namespace EuLaw.Fisheries.IUU

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (isWorkingDay)

/-! ## Dates -/

/-- Art. 57: the Regulation applies from 1 January 2010. -/
def applicationDate : Date := ⟨2010, 1, 1⟩

/-- Reg 2023/2842, Art. 7(1) and (11): 9 January 2024, from which Art. 38 points 10 and 11 apply
    (Art. 4, point (13), of Reg 2023/2842). Reuses `EuLaw.Fisheries.Control.Milestone`. -/
def earlyAmendments : Date := Control.Milestone.date .entryIntoForce

/-- Reg 2023/2842, Art. 7(11): 10 January 2026, from which CATCH (Arts. 12a to 12e, 16(1)) and the
    deletion of Arts. 44 to 47 apply. -/
def catchStart : Date := Control.Milestone.date .general

/-- Reg 2023/2842, Art. 8(5), and Art. 12b(1)(c): 10 January 2028. -/
def catchTransitionEnd : Date := Control.Milestone.date .lateProvisionsAndSmallVessels

/-- Art. 57 and Reg 2023/2842, Arts. 7 and 8: the dates are in chronological order. -/
theorem dates_ordered :
    applicationDate < earlyAmendments ∧ earlyAmendments < catchStart ∧
      catchStart < catchTransitionEnd := by decide

/-! ## Scope and definitions, Arts. 2, 3 and 42 -/

/-- Art. 2(8) and Annex I: origin of a product of CN Chapter 03 or headings 1604 and 1605. -/
inductive Origin where
  /-- Wild catch. -/
  | wildCatch
  /-- Aquaculture products obtained from fry or larvae (first entry of Annex I). -/
  | aquacultureFromFryOrLarvae
  deriving DecidableEq, Repr

/-- Art. 2(8): a fishery product is a product of Chapter 03 or headings 1604 and 1605 not listed
    in Annex I; `otherAnnexIEntry` stands for the other entries of Annex I. -/
def isFisheryProduct (cnCovered : Bool) (o : Origin) (otherAnnexIEntry : Bool) : Bool :=
  cnCovered && o == .wildCatch && !otherAnnexIEntry

/-- Art. 3(b): the points of Art. 90(3) of Reg 1224/2009 that found the presumption. -/
def art3Points : List Char := ['a', 'b', 'c', 'd', 'e', 'f', 'h', 'i', 'j', 'l', 'n']

/-- Art. 3: presumption of IUU fishing. `art90_2` is an activity of Art. 90(2), points (a) to
    (m), of Reg 1224/2009; `art90_3` the point of Art. 90(3) under which the activity is a serious
    infringement, if any. -/
def presumedIUU (contraryToMeasures art90_2 : Bool) (art90_3 : Option Char) : Bool :=
  contraryToMeasures &&
    (art90_2 || match art90_3 with
      | some p => art3Points.contains p
      | none => false)

/-- Art. 42: a serious infringement is listed in Art. 90(2) or considered serious under
    Art. 90(3) of Reg 1224/2009. -/
def seriousInfringement (art90_2 : Bool) (art90_3 : Option Char) : Bool :=
  art90_2 || art90_3.isSome

/-- Arts. 3 and 42: the activities founding the presumption of IUU fishing are serious
    infringements. -/
theorem presumed_serious (c a : Bool) (p : Option Char) (h : presumedIUU c a p = true) :
    seriousInfringement a p = true := by
  cases a <;> cases p <;> simp_all [presumedIUU, seriousInfringement]

/-- Art. 3(b): points (g), (k) and (m) of Art. 90(3) do not found the presumption by
    themselves (counterexample to "every serious infringement is presumed IUU fishing"). -/
theorem point_g_not_presumed :
    presumedIUU true false (some 'g') = false ∧ seriousInfringement false (some 'g') = true := by
  decide

/-! ## Working-day notice periods, Arts. 6(1) and 16(1) -/

/-- Helper for Arts. 6(1) and 16(1): number of working days among the `k` days immediately
    before day number `b` (the days `b - 1`, ..., `b - k`). -/
def workingDaysBefore (hol : List Date) (b : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => workingDaysBefore hol b k + (if isWorkingDay hol (b - (k + 1)) then 1 else 0)

/-- Helper for Art. 6(1): the count grows with the window. -/
theorem workingDaysBefore_mono (hol : List Date) (b : Nat) {k k' : Nat} (h : k ≤ k') :
    workingDaysBefore hol b k ≤ workingDaysBefore hol b k' := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih =>
    refine Nat.le_trans ih ?_
    simp only [workingDaysBefore]
    exact Nat.le_add_right _ _

/-- Helper for Art. 6(1): a window of `k` days holds at most `k` working days. -/
theorem workingDaysBefore_le (hol : List Date) (b : Nat) : ∀ k, workingDaysBefore hol b k ≤ k
  | 0 => Nat.le_refl 0
  | k + 1 => by
    have ih := workingDaysBefore_le hol b k
    simp only [workingDaysBefore]
    split <;> omega

/-- Arts. 6(1) and 16(1): a notice or submission on `notice` is at least `n` working days before
    the estimated arrival on `eta`. -/
def noticeTimely (hol : List Date) (n : Nat) (notice eta : Date) : Bool :=
  decide (notice.toDays ≤ eta.toDays) &&
    decide (n ≤ workingDaysBefore hol eta.toDays (eta.toDays - notice.toDays))

/-- Art. 6(1): an earlier notice is also timely. -/
theorem noticeTimely_earlier (hol : List Date) (n : Nat) {a b eta : Date} (hab : a ≤ b)
    (h : noticeTimely hol n b eta = true) : noticeTimely hol n a eta = true := by
  have hab' : a.toDays ≤ b.toDays := hab
  simp only [noticeTimely, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨h1, h2⟩ := h
  exact ⟨by omega, Nat.le_trans h2 (workingDaysBefore_mono hol _ (by omega))⟩

/-- Art. 6(1): `n` working days of notice are at least `n` calendar days. -/
theorem noticeTimely_calendar (hol : List Date) (n : Nat) {notice eta : Date}
    (h : noticeTimely hol n notice eta = true) : notice.toDays + n ≤ eta.toDays := by
  simp only [noticeTimely, Bool.and_eq_true, decide_eq_true_eq] at h
  have := workingDaysBefore_le hol eta.toDays (eta.toDays - notice.toDays)
  omega

/-- Art. 6(1): the standard notice period is three working days (Art. 6(3) allows another). -/
def priorNoticeDays : Nat := 3

/-- Art. 16(1): the catch certificate is submitted at least three working days before arrival at
    the place of entry (the deadline may be adapted). -/
def certificateSubmissionDays : Nat := 3

/-! ## Port access and landing, Arts. 4 to 7, 11, 37 and 38 -/

/-- Arts. 4 and 7: outcome of a request by a third-country fishing vessel to use a port. -/
inductive PortOutcome where
  /-- Access refused. -/
  | refused
  /-- Art. 4(2): only services strictly necessary to remedy force majeure or distress. -/
  | distressServicesOnly
  /-- Art. 37 point 5: entry on condition that the catches on board are confiscated. -/
  | entryWithConfiscation
  /-- Art. 7(1): access authorised. -/
  | authorised
  deriving DecidableEq, Repr

/-- Arts. 4 to 7: a port call by a third-country fishing vessel. -/
structure PortCall where
  /-- Art. 6(1)(e): estimated date of arrival. -/
  eta : Date
  /-- Art. 6(1): date of the prior notice, if any. -/
  noticeDate : Option Date
  /-- Art. 5(2): the port is designated. -/
  designatedPort : Bool
  /-- Art. 4(2): force majeure or distress. -/
  forceMajeure : Bool
  /-- Art. 7(1): the Art. 6(1) information is complete. -/
  infoComplete : Bool
  /-- Art. 6(2): fishery products on board. -/
  carriesFish : Bool
  /-- Art. 6(2): a validated catch certificate accompanies the notice. -/
  catchCertificate : Bool
  /-- Art. 37: the vessel is on the Union IUU vessel list. -/
  onUnionIUUList : Bool
  /-- Art. 37 point 5: the port Member State accepts entry with confiscation of the catches. -/
  confiscationEntry : Bool
  /-- Art. 38 point 11: the flag State is a listed non-cooperating country. -/
  flagNonCooperating : Bool

/-- Arts. 4(2), 5(2), 6, 7(1), 37 point 5 and 38 point 11: decision on port access, with a notice
    period of `noticeDays` working days (three under Art. 6(1)). -/
def portAccess (hol : List Date) (noticeDays : Nat) (c : PortCall) : PortOutcome :=
  if c.forceMajeure then
    (if c.onUnionIUUList then .entryWithConfiscation else .distressServicesOnly)
  else if c.onUnionIUUList then
    (if c.confiscationEntry then .entryWithConfiscation else .refused)
  else if c.flagNonCooperating && decide (earlyAmendments.toDays ≤ c.eta.toDays) then .refused
  else if !c.designatedPort then .refused
  else match c.noticeDate with
    | none => .refused
    | some d =>
      if noticeTimely hol noticeDays d c.eta && c.infoComplete &&
          (!c.carriesFish || c.catchCertificate) then .authorised
      else .refused

/-- Arts. 5(2), 6(1) and 7(1): authorised access requires a designated port and a timely notice,
    and excludes force majeure handling and listed vessels. -/
theorem portAccess_authorised {hol : List Date} {n : Nat} {c : PortCall}
    (h : portAccess hol n c = .authorised) :
    c.forceMajeure = false ∧ c.onUnionIUUList = false ∧ c.designatedPort = true ∧
      ∃ d, c.noticeDate = some d ∧ noticeTimely hol n d c.eta = true := by
  unfold portAccess at h
  repeat' split at h
  all_goals simp_all

/-- Art. 4(2): force majeure or distress never leads to a plain refusal. -/
theorem forceMajeure_not_refused (hol : List Date) (n : Nat) (c : PortCall)
    (h : c.forceMajeure = true) : portAccess hol n c ≠ .refused := by
  unfold portAccess
  simp only [h, ↓reduceIte]
  split <;> simp

/-- Art. 38 point 11 (applicable from 9 January 2024): vessels of listed countries are refused,
    outside force majeure. -/
theorem nonCooperating_refused (hol : List Date) (n : Nat) (c : PortCall)
    (h1 : c.forceMajeure = false) (h2 : c.onUnionIUUList = false)
    (h3 : c.flagNonCooperating = true) (h4 : earlyAmendments.toDays ≤ c.eta.toDays) :
    portAccess hol n c = .refused := by
  unfold portAccess
  simp [h1, h2, h3, h4]

/-- Arts. 7(2) and 11(2): landing or transhipment is authorised only after authorised access and
    if the inspection gave no evidence of IUU fishing. -/
def landingAuthorised (access : PortOutcome) (iuuEvidence : Bool) : Bool :=
  access == .authorised && !iuuEvidence

/-- Art. 11(2): evidence of IUU fishing excludes landing. -/
theorem iuuEvidence_no_landing (a : PortOutcome) : landingAuthorised a true = false := by
  simp [landingAuthorised]

/-- Art. 7(3): products landed under the derogation and still unchecked may be confiscated once
    14 days after the landing have passed. -/
def mayConfiscateStored (landing today : Date) (checkCompleted : Bool) : Bool :=
  !checkCompleted && decide ((landing.addDays 14).toDays < today.toDays)

/-- Art. 5(3): the list of designated ports is due by 15 January of each year. -/
def designatedPortsListDue (year : Nat) : Date := ⟨year, 1, 15⟩

/-- Art. 5(3): a change to the list is notified at least 15 days before it takes effect. -/
def portChangeTimely (notified effective : Date) : Bool :=
  decide (notified.toDays + 15 ≤ effective.toDays)

/-- Art. 4(3) and (4): where a transhipment takes place. -/
inductive Place where
  /-- In a Union port. -/
  | unionPort
  /-- At sea in Union waters. -/
  | unionWatersAtSea
  /-- At sea outside Union waters. -/
  | outsideAtSea
  deriving DecidableEq, Repr

/-- Art. 4(3) and (4): a transhipment is allowed by this Regulation. `thirdCountry` means a
    third-country fishing vessel is involved; `unionReceives` that a Member State vessel receives
    catches from a third-country vessel; `carrierRFMO` that it is registered as a carrier vessel
    under an RFMO. -/
def transhipmentAllowed (p : Place) (thirdCountry unionReceives carrierRFMO : Bool) : Bool :=
  match p with
  | .unionPort => true
  | .unionWatersAtSea => !thirdCountry
  | .outsideAtSea => !(thirdCountry && unionReceives) || carrierRFMO

/-! ## Port inspections, Art. 9 -/

/-- Art. 9(1): minimum number of inspections of `total` landing and transhipment operations,
    at 5 % (500 basis points) or a higher RFMO threshold `rfmoBp`, rounded up. -/
def minInspections (total rfmoBp : Nat) : Nat :=
  (total * max 500 rfmoBp + 9999) / 10000

/-- Art. 9(1): a higher RFMO threshold never lowers the number of inspections. -/
theorem minInspections_mono_rfmo (total : Nat) {a b : Nat} (h : a ≤ b) :
    minInspections total a ≤ minInspections total b := by
  unfold minInspections
  apply Nat.div_le_div_right
  have : max 500 a ≤ max 500 b := by omega
  have := Nat.mul_le_mul_left total this
  omega

/-- Art. 9(1): the 5 % benchmark is met when `inspected` is at least the minimum. -/
def inspectionBenchmarkMet (inspected total rfmoBp : Nat) : Bool :=
  decide (minInspections total rfmoBp ≤ inspected)

/-- Art. 9(1): the 5 % floor: every 20 operations call for at least one inspection. -/
theorem minInspections_twenty (k : Nat) : k ≤ minInspections (20 * k) 0 := by
  unfold minInspections
  have : max 500 0 = 500 := rfl
  rw [this]
  omega

/-- Art. 9(2): the cases in which a vessel is inspected in all cases. -/
structure InspectionFlags where
  /-- Art. 9(2)(a): sighted under Art. 48. -/
  sighted : Bool
  /-- Art. 9(2)(b): reported under the Union alert system. -/
  alert : Bool
  /-- Art. 9(2)(c): identified as presumed IUU under Art. 25. -/
  presumedIUU : Bool
  /-- Art. 9(2)(d): on an RFMO IUU vessel list notified under Art. 30. -/
  rfmoListed : Bool

/-- Art. 9(2): inspection is mandatory. -/
def mustInspect (f : InspectionFlags) : Bool :=
  f.sighted || f.alert || f.presumedIUU || f.rfmoListed

/-! ## Catch certification, Arts. 12 to 18 -/

/-- Art. 14: the route of an imported consignment. -/
inductive Route where
  /-- Art. 12(2): direct import from the flag State. -/
  | direct
  /-- Art. 14(1): in the same form through another third country; `whole` if the whole
      consignment is exported, `afterProcessing` if it left a processing State with a
      statement. -/
  | transit (whole afterProcessing : Bool)
  /-- Art. 14(2): processed in a third country; `allCatches` if all the catches were used. -/
  | processed (allCatches : Bool)
  deriving DecidableEq, Repr

/-- Arts. 12 and 14: documents to be submitted. -/
inductive Doc where
  /-- Original catch certificates. -/
  | catchCertificates
  /-- Copies of the original catch certificates. -/
  | catchCertificateCopies
  /-- Art. 14(2): original processing statement (Annex IV). -/
  | processingStatement
  /-- Art. 14(1)(a)(ii): copy of the processing statement. -/
  | processingStatementCopy
  /-- Art. 14(1)(b)(i): single transport document. -/
  | singleTransportDocument
  /-- Art. 14(1)(b)(ii): document validated by the transit country. -/
  | transitCountryDocument
  deriving DecidableEq, Repr

/-- Arts. 12(2) and 14(1) and (2): documents required for each route. -/
def requiredDocs : Route → List Doc
  | .direct => [.catchCertificates]
  | .transit whole afterProcessing =>
    [if whole then .catchCertificates else .catchCertificateCopies] ++
      (if afterProcessing then
        [if whole then .processingStatement else .processingStatementCopy] else []) ++
      [if whole then .singleTransportDocument else .transitCountryDocument]
  | .processed allCatches =>
    [.processingStatement, if allCatches then .catchCertificates else .catchCertificateCopies]

/-- Art. 12(2): every route requires the catch certificates, as originals or copies. -/
theorem certificate_always_required (r : Route) :
    Doc.catchCertificates ∈ requiredDocs r ∨ Doc.catchCertificateCopies ∈ requiredDocs r := by
  cases r with
  | direct => simp [requiredDocs]
  | transit w p => cases w <;> cases p <;> simp [requiredDocs]
  | processed a => cases a <;> simp [requiredDocs]

/-- Art. 14(2): a processed import always requires the processing statement. -/
theorem processed_needs_statement (a : Bool) :
    Doc.processingStatement ∈ requiredDocs (.processed a) := by
  simp [requiredDocs]

/-- Arts. 12(4) and 16(1): the channel for submitting catch certificates. -/
inductive Channel where
  /-- Before 10 January 2026: paper, or electronic means agreed with the flag State. -/
  | anyAgreedMeans
  /-- From 10 January 2026: electronically via CATCH (Art. 16(1) as replaced). -/
  | catchSystem
  deriving DecidableEq, Repr

/-- Art. 16(1) and Reg 2023/2842, Art. 7(11): the channel on a submission date. -/
def channel (submission : Date) : Channel :=
  if catchStart.toDays ≤ submission.toDays then .catchSystem else .anyAgreedMeans

/-- Reg 2023/2842, Art. 8(5): a certificate validated before 10 January 2026 under the former
    Annexes may still be submitted via CATCH until 10 January 2028. -/
def formerFormatUsable (validated submission : Date) : Bool :=
  decide (validated.toDays < catchStart.toDays) &&
    decide (submission.toDays < catchTransitionEnd.toDays)

/-- Reg 2023/2842, Art. 8(5): the transitional use ends on 10 January 2028. -/
theorem formerFormat_ends (v s : Date) (h : catchTransitionEnd.toDays ≤ s.toDays) :
    formerFormatUsable v s = false := by
  simp [formerFormatUsable]
  omega

/-- Art. 16(1): the catch certificate and its documents are submitted in time. -/
def certificateTimely (hol : List Date) (submitted eta : Date) : Bool :=
  noticeTimely hol certificateSubmissionDays submitted eta

/-- Art. 12b(1)(b): the raw-material weight (kg) of the importations under one certificate does
    not exceed the validated weight. -/
def quantityOk (validatedKg : Nat) (imports : List Nat) : Bool :=
  decide (imports.sum ≤ validatedKg)

/-- Art. 12b(1)(b): if a further importation is accepted, the earlier ones were too. -/
theorem quantityOk_prefix (v x : Nat) (l : List Nat) (h : quantityOk v (l ++ [x]) = true) :
    quantityOk v l = true := by
  simp only [quantityOk, decide_eq_true_eq, List.sum_append, List.sum_cons, List.sum_nil] at *
  omega

/-- Art. 17(4): the cases in which verification is mandatory. -/
structure VerificationFlags where
  /-- (a) doubts on the authenticity of the certificate, seal or signature. -/
  authenticityDoubt : Bool
  /-- (b) information questioning compliance by the vessel. -/
  complianceDoubt : Bool
  /-- (c) vessels or operators reported for presumed IUU fishing. -/
  operatorReported : Bool
  /-- (d) flag or re-exporting States reported to an RFMO for trade measures. -/
  stateReported : Bool
  /-- (e) an alert notice under Art. 23(1). -/
  alertNotice : Bool

/-- Art. 17(4): verification must be carried out. -/
def mustVerify (f : VerificationFlags) : Bool :=
  f.authenticityDoubt || f.complianceDoubt || f.operatorReported || f.stateReported ||
    f.alertNotice

/-- Art. 17(6)(b): the deadline for the flag State's reply: 15 days from the request, plus an
    extension of at most 15 days. -/
def replyDeadline (request : Date) (extensionDays : Nat) : Date :=
  request.addDays (15 + min extensionDays 15)

/-- Art. 17(6)(b): the reply is due within 30 days of the request at the latest. -/
theorem replyDeadline_le (request : Date) (e : Nat) :
    replyDeadline request e ≤ request.addDays 30 :=
  Date.addDays_mono request (by omega)

/-- Art. 17(6)(b): and never before 15 days. -/
theorem replyDeadline_ge (request : Date) (e : Nat) :
    request.addDays 15 ≤ replyDeadline request e :=
  Date.addDays_mono request (by omega)

/-- Art. 18(1): grounds for refusal without further evidence. -/
structure RefusalFacts where
  /-- (a) no catch certificate, or Art. 16(1) or (2) not fulfilled. -/
  noCertificate : Bool
  /-- (b) the products differ from those in the certificate. -/
  productsDiffer : Bool
  /-- (c) not validated by the public authority of the flag State. -/
  notValidated : Bool
  /-- (d) required information missing. -/
  incomplete : Bool
  /-- (e) Art. 14(1) or (2) conditions not proven. -/
  art14Unproven : Bool
  /-- (f) a vessel of origin is on the Union IUU list or an RFMO list (Art. 30). -/
  vesselListed : Bool
  /-- (g) validated by a flag State identified under Art. 31. -/
  flagIdentified : Bool

/-- Art. 18(1): there is a ground for refusal. -/
def refusalGround (f : RefusalFacts) : Bool :=
  f.noCertificate || f.productsDiffer || f.notValidated || f.incomplete || f.art14Unproven ||
    f.vesselListed || f.flagIdentified

/-- Art. 18(2): the reply to a request for assistance under Art. 17(6). -/
inductive Reply where
  /-- (a) the exporter was not entitled to request validation. -/
  | notEntitled
  /-- (b) the products do not comply, or other conditions are not met. -/
  | nonCompliant
  /-- (d) a reply without pertinent answers. -/
  | notPertinent
  /-- A satisfactory reply. -/
  | satisfactory
  deriving DecidableEq, Repr

/-- Art. 18(2): ground for refusal after a request for assistance made on `request`; `reply` is
    the reply and its date, if any; (c) covers no reply within the deadline. -/
def refusalAfterAssistance (request : Date) (extensionDays : Nat) (reply : Option (Date × Reply))
    (today : Date) : Bool :=
  match reply with
  | none => decide ((replyDeadline request extensionDays).toDays < today.toDays)
  | some (d, r) =>
    decide ((replyDeadline request extensionDays).toDays < d.toDays) || r != .satisfactory

/-- C-77/20 (on Arts. 89 and 90 of Reg 1224/2009): a fine may be accompanied by the mandatory
    forfeiture of catches and prohibited gear, subject to proportionality (here an input). -/
def accompanyingConfiscationAllowed (proportionate : Bool) : Bool := proportionate

/-! ## Non-cooperating third countries, Arts. 31 to 36 and 38 -/

/-- Arts. 31 to 34: stage of a third country in the procedure. -/
inductive NCStage where
  /-- No procedure. -/
  | none
  /-- Art. 32(1): notified of the possibility of being identified. -/
  | notified
  /-- Art. 31(1): identified by the Commission. -/
  | identified
  /-- Art. 33(1): on the Council list. -/
  | listed
  deriving DecidableEq, Repr

/-- Arts. 31 to 34: permitted transitions. `rectified` is the Art. 34(1) condition (situation
    rectified, with concrete measures capable of lasting improvement). -/
def NCStage.canMoveTo (rectified : Bool) : NCStage → NCStage → Bool
  | .none, .notified => true
  | .notified, .identified => true
  | .notified, .none => true
  | .identified, .listed => true
  | .identified, .none => true
  | .listed, .none => rectified
  | _, _ => false

/-- Arts. 31(1) and 33(1): only an identified country can be listed. -/
theorem listed_after_identified (r : Bool) (s : NCStage) (h : s.canMoveTo r .listed = true) :
    s = .identified := by
  cases s <;> simp [NCStage.canMoveTo] at h ⊢

/-- Art. 32(1): identification requires the prior notification. -/
theorem identified_after_notified (r : Bool) (s : NCStage) (h : s.canMoveTo r .identified = true) :
    s = .notified := by
  cases s <;> simp [NCStage.canMoveTo] at h ⊢

/-- Art. 34(1): removal from the list requires the situation to be rectified. -/
theorem removal_needs_rectification : NCStage.canMoveTo false .listed .none = false := rfl

/-- Art. 18(1)(g): certificates validated by an identified flag State may be refused; a listed
    country has been identified. -/
def identifiedForArt18 : NCStage → Bool
  | .identified | .listed => true
  | _ => false

/-- Art. 38: the measures applicable on a date, by point number. Points 10 and 11 were added by
    Reg 2023/2842 and apply from 9 January 2024. -/
def art38Points (d : Date) : List Nat :=
  if earlyAmendments.toDays ≤ d.toDays then [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
  else [1, 2, 3, 4, 5, 6, 7, 8, 9]

/-- Art. 38: a listing decision. -/
structure Listing where
  /-- The country listed. -/
  country : String
  /-- Art. 33 and 35: date of publication of the list. -/
  published : Date
  /-- Art. 38 point 1: stocks or species to which the import ban is limited, if any. -/
  species : Option (List String)

/-- Art. 38 point 1: importation of products caught by vessels flagged to the listed country is
    prohibited, possibly only for the stock or species concerned. -/
def importBanned (l : Listing) (flag species : String) : Bool :=
  flag == l.country &&
    match l.species with
    | none => true
    | some sp => sp.contains species

/-- Art. 38 point 1: a limited ban is never wider than the full ban. -/
theorem limited_ban_narrower (l : Listing) (sp : List String) (f s : String)
    (h : importBanned { l with species := some sp } f s = true) :
    importBanned { l with species := none } f s = true := by
  simp only [importBanned, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, trivial⟩

/-- Art. 38 point 10 and Reg 2023/2842, Art. 8(6): deadline for Union owners to request removal of
    their vessels from the register of a listed country: two months after publication, or
    10 March 2024 for countries already listed on 9 January 2024. -/
def deregistrationDeadline (l : Listing) : Date :=
  if l.published.toDays ≤ earlyAmendments.toDays then ⟨2024, 3, 10⟩
  else l.published.addMonths 2

/-- Art. 36(1): last day of emergency measures adopted on `start`: six months, twelve with one
    extension of at most six months. -/
def emergencyEnd (start : Date) (extended : Bool) : Date :=
  start.addMonths (if extended then 12 else 6)

/-! ## Sanctions: former Art. 44 and Art. 43 with Art. 91a of Reg 1224/2009 -/

/-- Arts. 43 and 44: the sanction regime. -/
inductive SanctionRegime where
  /-- Former Art. 44(2) (deleted from 10 January 2026). -/
  | art44
  /-- Art. 43 as replaced, referring to Art. 91a of Reg 1224/2009. -/
  | controlArt91a
  deriving DecidableEq, Repr

/-- Arts. 43 and 44 with Reg 2023/2842, Art. 7(11): regime by the date the infringement was
    committed. -/
def sanctionRegime (committed : Date) : SanctionRegime :=
  if committed.toDays < catchStart.toDays then .art44 else .controlArt91a

/-- Former Art. 44(2) (five years) and Art. 91a(2) of Reg 1224/2009 (three years): period for a
    repeated serious infringement. -/
def repetitionYears : SanctionRegime → Nat
  | .art44 => 5
  | .controlArt91a => 3

/-- Former Art. 44(2) and Art. 91a(2): the infringement of `current` repeats that of
    `previous`. -/
def isRepeated (r : SanctionRegime) (previous current : Date) : Bool :=
  decide (previous.toDays ≤ current.toDays) &&
    decide (current.toDays ≤
      (⟨previous.year + repetitionYears r, previous.month, previous.day⟩ : Date).toDays)

/-- Former Art. 44(2) and Art. 91a(1) to (3): the maximum is at least five times the value of the
    fishery products obtained, eight times if repeated. -/
def maxMultiplier : SanctionRegime → Bool → Nat
  | _, false => 5
  | _, true => 8

/-- Art. 91a(1) and (2): the minimum is at least the value, twice if repeated; the former
    Art. 44 set no minimum. -/
def minMultiplier : SanctionRegime → Bool → Nat
  | .art44, _ => 0
  | .controlArt91a, false => 1
  | .controlArt91a, true => 2

/-- Former Art. 44(2) and Art. 91a: floor of the national maximum, in cents. -/
def maxFloor (r : SanctionRegime) (repeated : Bool) (valueCents : Nat) : Nat :=
  maxMultiplier r repeated * valueCents

/-- Art. 91a(1) and (2): floor of the national minimum, in cents. -/
def minFloor (r : SanctionRegime) (repeated : Bool) (valueCents : Nat) : Nat :=
  minMultiplier r repeated * valueCents

/-- Former Art. 44(2) and Art. 91a(2): eight times exceeds five times in both regimes. -/
theorem maxMultiplier_ordering (r : SanctionRegime) :
    maxMultiplier r false < maxMultiplier r true := by
  cases r <;> decide

/-- Former Art. 44(2) and Art. 91a(2): repetition strictly raises the floor of the maximum for any
    positive value. -/
theorem maxFloor_repeated_gt (r : SanctionRegime) {v : Nat} (hv : 0 < v) :
    maxFloor r false v < maxFloor r true v := by
  cases r <;> simp [maxFloor, maxMultiplier] <;> omega

/-- Art. 91a(1) and (2): value ≤ twice the value ≤ five times ≤ eight times. -/
theorem art91a_chain (v : Nat) :
    minFloor .controlArt91a false v ≤ minFloor .controlArt91a true v ∧
      minFloor .controlArt91a true v ≤ maxFloor .controlArt91a false v ∧
      maxFloor .controlArt91a false v ≤ maxFloor .controlArt91a true v := by
  simp only [minFloor, maxFloor, minMultiplier, maxMultiplier]
  omega

/-- Former Art. 44(2) and Art. 91a: the minimum floor never exceeds the maximum floor. -/
theorem minFloor_le_maxFloor (r : SanctionRegime) (rep : Bool) (v : Nat) :
    minFloor r rep v ≤ maxFloor r rep v := by
  cases r <;> cases rep <;> simp only [minFloor, maxFloor, minMultiplier, maxMultiplier] <;> omega

/-- Former Art. 44(2) and Art. 91a: the floors grow with the value of the products. -/
theorem maxFloor_mono (r : SanctionRegime) (rep : Bool) {v w : Nat} (h : v ≤ w) :
    maxFloor r rep v ≤ maxFloor r rep w :=
  Nat.mul_le_mul_left _ h

/-- Former Art. 44(2) and Art. 91a: national minimum and maximum penalties satisfy the floors. -/
def nationalLawCompliant (r : SanctionRegime) (rep : Bool) (valueCents natMin natMax : Nat) :
    Bool :=
  decide (minFloor r rep valueCents ≤ natMin) && decide (maxFloor r rep valueCents ≤ natMax) &&
    decide (natMin ≤ natMax)

/-- Art. 91a: penalties meeting the repeated-infringement floors also meet the first-infringement
    floors. -/
theorem compliant_repeated_first (r : SanctionRegime) (v a b : Nat)
    (h : nationalLawCompliant r true v a b = true) : nationalLawCompliant r false v a b = true := by
  simp only [nationalLawCompliant, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  refine ⟨⟨?_, ?_⟩, h3⟩
  · cases r <;> simp only [minFloor, minMultiplier] at h1 ⊢ <;> omega
  · cases r <;> simp only [maxFloor, maxMultiplier] at h2 ⊢ <;> omega

/-- Counterexample: a scheme compliant with the former Art. 44 (no minimum) may fail Art. 91a. -/
theorem art44_not_enough :
    nationalLawCompliant .art44 false 10000 0 50000 = true ∧
      nationalLawCompliant .controlArt91a false 10000 0 50000 = false := by decide

/-- Arts. 43 and 44: the regime switches on 10 January 2026. -/
theorem regime_switch :
    sanctionRegime ⟨2026, 1, 9⟩ = .art44 ∧ sanctionRegime ⟨2026, 1, 10⟩ = .controlArt91a := by
  decide

/-- Counterexample: an infringement four years after the previous one is repeated under the
    former five-year period but not under the three-year period of Art. 91a(2). -/
theorem repetition_window_shortened :
    isRepeated .art44 ⟨2026, 2, 1⟩ ⟨2030, 2, 1⟩ = true ∧
      isRepeated .controlArt91a ⟨2026, 2, 1⟩ ⟨2030, 2, 1⟩ = false := by decide

end EuLaw.Fisheries.IUU
