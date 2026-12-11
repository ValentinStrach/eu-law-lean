import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Fisheries.IUU

/-!
# Council Regulation (EC) No 601/2004: control measures in the CCAMLR Convention area

Council Regulation (EC) No 601/2004 of 22 March 2004 laying down certain control measures
applicable to fishing activities in the area covered by the Convention on the conservation of
Antarctic marine living resources and repealing Regulations (EEC) No 3943/90, (EC) No 66/98 and
(EC) No 1721/1999 (OJ L 97, 1.4.2004, p. 16), ELI <http://data.europa.eu/eli/reg/2004/601/oj>.

Source: consolidated version 02004R0601-20100101 (1 January 2010), retrieved from CELLAR on
11 December 2026. It includes both amending acts recorded by CELLAR: M1, Council Regulation (EC)
No 1099/2007 (OJ L 248, 22.9.2007, p. 11), which inserted Arts. 5a, 7a and 7b, replaced parts of
Arts. 3, 4, 6, 9, 13, 14 and 16 to 19 (as shown by the markers of the consolidated text) and
deleted Art. 9(5); and M2, Council Regulation (EC) No 1005/2008 (IUU Regulation, OJ L 286,
29.10.2008, p. 1). The consolidated text shows M2 deletions at three places: after Art. 26(6),
in Section 1 of Chapter V and at the start of Section 2 of Chapter V; the numbering gap is
Arts. 28 to 31. The amending article of Regulation 1005/2008 was not read. Both amending acts
predate the consolidated version used; CELLAR records no later amending act.
Pending proposals were not checked against their text; none is modelled. No judgment of the
Court of Justice is relied on (C-626/15, linked by CELLAR, only quotes Art. 1(1) and recital 6
as background to an annulment action about a Coreper decision).

Units: weights in kilograms; distances in tenths of a nautical mile; speeds in tenths of a
knot; positions in minutes of arc; photograph sizes in millimetres; time limits in days counted
with Regulation 1182/71 (`Reg1182_71.periodEnd`) and months with `Date.addMonths`.

The text differs from a common summary of the act: there is no "seven days before entering the
Convention area" notification (Art. 3(2) gives three days from the issue of the permit, Art. 4(2)
an entry and exit notification without a time limit, Art. 4(3) two days for VMS data); the
catch documentation scheme for Dissostichus is not in this Regulation (Art. 27(1)(a) refers to
Regulation 1035/2001, not modelled here); there is no observer scheme.

## Checked figures and rules

* Art. 1: control measures for vessels of Contracting Parties operating in the Convention area
  beyond national jurisdiction, and a compliance system for non-Contracting Party vessels.
* Art. 2(b): the Antarctic convergence joins 50 S 0, 50 S 30 E, 45 S 30 E, 45 S 80 E, 55 S 80 E,
  55 S 150 E, 60 S 150 E, 60 S 50 W, 50 S 50 W, 50 S 0. Art. 2(e): a new fishery is one for
  which (i) survey information, (ii) catch and effort data or (iii) catch and effort data of the
  two most recent seasons fished were never submitted. Art. 2(f): an exploratory fishery is a
  former new fishery until information suffices for (i) a yield estimate, (ii) a review of
  impacts on dependent and related species and (iii) Scientific Committee advice. Art. 2(i),
  (l): a non-Contracting Party vessel is one sighted fishing; a sighting is by a Contracting
  Party vessel operating in the area, a Contracting Party aircraft overflying it, or a CCAMLR
  inspector.
* Art. 3(1): only vessels with a special fishing permit may fish, retain, tranship and land.
  Art. 3(2): the flag Member State transmits points (a) to (n) within three days from the issue
  of the permit; three colour photographs (starboard, port, stern) not smaller than 12 x 7 cm.
  Art. 3(5): no permit for longliners not complying with Art. 8(3) of Regulation 600/2004.
* Art. 4(1): the permit is carried on board. Art. 4(2): notification of entry to and exit from
  ports and the Convention area and of movements between FAO subareas and divisions. Art. 4(3):
  VMS data to the CCAMLR Secretariat within two days from receipt. Art. 4(4): breakdown notice.
* Art. 5: crab in FAO subarea 48.3: notification four months before the start of the fishery;
  permit on the findings of the Commission or within 10 working days from their notification;
  the Commission notifies CCAMLR at the latest three months before the start.
* Art. 5a: krill: notification not less than four months before the regular annual meeting.
* Art. 6: new fisheries prohibited unless authorised; vessels equipped and configured and not
  on the IUU vessel list; notification not later than four months before the annual meeting;
  no start pending the CCAMLR process; authorisation by the Commission where CCAMLR adopted no
  conservation measure, otherwise by the Council by qualified majority.
* Art. 7: exploratory fisheries: same eligibility; research and fishery operations plan;
  Art. 7(4): no continued fishing while the data of the most recent season are missing;
  Art. 7(5): joining a fishery in progress: notice not less than three months before the
  annual meeting, no authorisation until its conclusion; Art. 7(6): vessel details at least
  three months before each voyage.
* Art. 7a: discharge prohibitions (food waste through a 25 mm screen, sewage within 12 nautical
  miles of land or ice shelves or below four knots); no live birds into subareas 88.1 and 88.2;
  no Dissostichus fishing within 10 nautical miles of the Balleny Islands.
* Art. 7b: tagging may stop after 500 fish; tags from the Secretariat from 1 September 2007;
  recaptures not re-released; tag data within three months of leaving; tagged and released
  toothfish not counted against catch limits.
* Art. 8: research below 50 t of finfish (at most 10 t Dissostichus) and below 0.1 % of a catch
  limit for krill, squid and crab: notification; above 50 t total, 10 t Dissostichus or 0.1 %:
  research programme at least six months in advance; summary within 180 days and full report
  within 12 months of completion.
* Art. 9: contents (a) to (f); master within one day, Member State within three days from the
  end of the reporting period; research catches above five tonnes in a period.
* Art. 10: monthly reporting period (calendar month) for Electrona carlsbergi in 48.3 and krill
  in area 48 and divisions 58.4.1 and 58.4.2.
* Art. 11: 10-day periods A (days 1-10), B (11-20), C (21 to month end) for Champsocephalus
  gunnari, Dissostichus eleginoides and other deep-water species in 58.5.2, the exploratory
  squid fishery in 48.3 and crab in 48.3 other than the first phase.
* Art. 12: five-day periods A to F for C. gunnari in 48.3, D. eleginoides in 48.3 and 48.4 and
  exploratory D. eleginoides fisheries in the whole Convention area; Art. 12(3): after a closure
  for failure to report, fishing resumes only once the report or an explanation is sent.
* Art. 13: fine-scale data by the 15th of the following month, points (a) to (f), per laying of
  pots for points (b) and (f), per haul otherwise; Member States transmit monthly.
* Art. 14: length rounded down to the centimetre; samples of at least 500 fish for Electrona
  carlsbergi (Art. 13(1)(d)).
* Art. 15: vessels cease fishing immediately when CCAMLR closes a fishery for failure to report
  under Arts. 13 and 14.
* Art. 16: total catches of the preceding year notified to CCAMLR by 31 July.
* Art. 17: krill fine-scale data by 1 January (vessels) and 1 March (Member States, aggregated by
  10 x 10 nautical miles and 10-day periods A to C).
* Art. 18: crab data by 25 September for catches before 31 August, otherwise within two months
  of the closure of the fishery.
* Art. 19: squid fine-scale data by 25 September, with seabird and marine mammal by-catch.
* Art. 20: Chapter IV applies to Community vessels and vessels of other Contracting Parties.
* Art. 21: inspectors are nationals of the designating Member State, certified, carry a CCAMLR
  identity document; names to the Secretariat within 14 days of designation.
* Art. 22: activities are presumed where one of four criteria is met and there is no
  information to the contrary.
* Art. 23: vessels carrying inspectors fly the CCAMLR flag or pennant.
* Art. 24: the signalled vessel stops, or as soon as practicable when actively harvesting.
* Art. 25: inspection report signed by the inspector; inspector to Member State within 15 days
  of return to port; Member State to CCAMLR within 15 days and to the Commission within seven
  days of receipt.
* Art. 26: proceedings notified within 14 days of charges; no fishing in the area until the
  penalties are complied with.
* Art. 27: port inspection of vessels carrying Dissostichus within 48 hours of entry; entry
  refused save emergencies without a declaration of no IUU fishing; no landing or transhipment
  on evidence of breach; refusals notified to CCAMLR and the Commission.
* Art. 32: non-Contracting Party vessels sighted, or denied under Art. 27, or transhipping with a
  sighted vessel are presumed to have undermined CCAMLR measures.
* Art. 33: such vessels are inspected in port and land only if they establish compliance.
* Art. 34: information to the vessel, the Commission and CCAMLR.
* Art. 35: applies "Article 30(1), (2) and (3)", deleted by M2; not modelled.
* Art. 36: list of articles implemented under Art. 37(2).
* Art. 37: management procedure, period of one month.
* Art. 38: repeal of Regulations 3943/90, 66/98 and 1721/1999; references read as references to
  this Regulation.
* Art. 39: entry into force on the seventh day following publication (8 April 2004).

## Assumptions

* Art. 2(a) refers to Art. 1 of the Convention, not read here: the Convention area is taken as
  the waters south of the Antarctic convergence of Art. 2(b). A point on the convergence line
  (including on its meridian segments) is inside.
* Day periods ("within three days from") follow Regulation 1182/71, with the event day excluded
  and the end moved to the next working day. "N months in advance" holds when the notice date
  plus N months (clamped to the end of the month) is not after the reference date.
* Art. 5(2): the permit may be issued from the receipt of the findings up to 10 working days
  after their notification.
* Arts. 6(2) and 7(2) refer to "the CCAMLR IUU vessel list referred to in Article 29", and
  Art. 35 to "Article 30(1), (2) and (3)", which M2 deleted. List membership is an input; the
  content of Art. 35 is not modelled.
* Art. 6: a late notification (para. 3) or an incomplete CCAMLR process prevents the start.
* Art. 7(5): the annual meeting concludes at the end of its last day.
* Art. 7a: "within N nautical miles" includes N; food waste passes the screen when its largest
  dimension is at most 25 mm.
* Art. 8: para. 1 uses "less than 50 tonnes of finfish" and para. 3 "more than 50 tonnes" of
  total catch, so exactly 50 t (or exactly 0.1 %) falls under neither; such a plan is
  classified `neither`. Where both apply, para. 3 prevails.
* Arts. 11 and 12 overlap for exploratory Dissostichus eleginoides fisheries in division 58.5.2;
  the five-day system (Art. 12(2)(c), specific to exploratory fisheries) is taken to apply.
* Art. 15: the resumption rule of Art. 12(3) is also applied to closures under Art. 15, which
  only requires vessels to cease fishing immediately (`mayFishAfterClosure`).
* Art. 4(1): carrying the permit on board is treated as a condition of the Art. 3(1)
  authorisation (`mayCarryOut`); the text only requires it to be available for inspection.
* Art. 27(2): a vessel admitted in an emergency without a declaration is then treated like any
  other vessel for landing (para. 2 only speaks to entry). The advance notice of entry is not
  modelled.
* Art. 7a: the functions do not check that the vessel takes part in an exploratory fishery; the
  caller does.
* Art. 27: a missing or inconsistent catch document is a ground for action under Regulation
  1035/2001, not modelled; landing is refused here only on evidence of a breach (para. 3).
-/

namespace EuLaw.Fisheries.CCAMLR

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Art. 39) -/

/-- Art. 39: the Regulation was published in OJ L 97 of 1 April 2004. -/
def published : Date := ⟨2004, 4, 1⟩

/-- Art. 39: entry into force on the seventh day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 7))

/-- Art. 39: the Regulation entered into force on 8 April 2004. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2004, 4, 8⟩ := by decide

/-- Art. 7b(1)(c) (inserted by M1): tags are sourced from the Secretariat from 1 September 2007. -/
def tagSourcingDate : Date := ⟨2007, 9, 1⟩

/-- Arts. 28 to 31 (deleted by M2): the deletions appear in the consolidated version of
    1 January 2010, the date of application of Regulation 1005/2008 (`IUU.applicationDate`). -/
def deletionsByM2 : Date := IUU.applicationDate

/-- Arts. 28 to 31 deleted by M2 from 1 January 2010. -/
theorem deletionsByM2_eq : deletionsByM2 = ⟨2010, 1, 1⟩ := rfl

/-- Arts. 28 to 31: those provisions applied only before their deletion by M2. -/
def chapterVSections1And2Apply (d : Date) : Bool := decide (d.toDays < deletionsByM2.toDays)

/-! ## Area and definitions (Arts. 1 and 2) -/

/-- Art. 2(b): a position, latitude south and longitude east in minutes of arc (west negative). -/
structure Position where
  /-- Latitude south, in minutes of arc. -/
  latS : Int
  /-- Longitude east, in minutes of arc, west negative. -/
  lonE : Int
  deriving DecidableEq, Repr

/-- Art. 2(b): latitude south, in degrees, of the Antarctic convergence at longitude `lonE`
    (minutes). On a meridian segment the northern end is used, so that the segment is inside. -/
def convergenceLatDeg (lonE : Int) : Int :=
  if -3000 ≤ lonE ∧ lonE < 1800 then 50
  else if 1800 ≤ lonE ∧ lonE ≤ 4800 then 45
  else if 4800 < lonE ∧ lonE ≤ 9000 then 55
  else 60

/-- Art. 2(a) and (b): the position lies in the Convention area (south of the convergence). -/
def inConventionArea (p : Position) : Bool := decide (convergenceLatDeg p.lonE * 60 ≤ p.latS)

/-- Art. 2(b): the convergence lies between 45 S and 60 S. -/
theorem convergence_bounds (l : Int) : 45 ≤ convergenceLatDeg l ∧ convergenceLatDeg l ≤ 60 := by
  unfold convergenceLatDeg
  repeat' split
  all_goals omega

/-- Art. 2(a) and (b): every position at or south of 60 S is in the Convention area. -/
theorem south_of_sixty (p : Position) (h : 3600 ≤ p.latS) : inConventionArea p = true := by
  have := convergence_bounds p.lonE
  simp only [inConventionArea, decide_eq_true_eq]
  omega

/-- Art. 2(a) and (b): no position north of 45 S is in the Convention area. -/
theorem north_of_45 (p : Position) (h : p.latS < 2700) : inConventionArea p = false := by
  have := convergence_bounds p.lonE
  simp only [inConventionArea, decide_eq_false_iff_not]
  omega

/-- Art. 2(e) and (f): what CCAMLR has received about a fishery (species, method, subarea). -/
structure FisheryRecord where
  /-- Art. 2(e)(i): survey or exploratory fishing information was submitted. -/
  surveyInfoSubmitted : Bool
  /-- Art. 2(e)(ii): catch and effort data were submitted. -/
  catchEffortSubmitted : Bool
  /-- Art. 2(e)(iii): catch and effort data of the two most recent seasons fished were submitted. -/
  recentSeasonsSubmitted : Bool
  /-- Art. 2(f): the fishery was previously classified as a new fishery. -/
  previouslyNew : Bool
  /-- Art. 2(f)(i): a potential yield can be estimated. -/
  yieldEstimable : Bool
  /-- Art. 2(f)(ii): impacts on dependent and related species can be reviewed. -/
  impactsReviewable : Bool
  /-- Art. 2(f)(iii): the Scientific Committee can advise on catch, effort and gear. -/
  adviceAvailable : Bool
  deriving DecidableEq, Repr

/-- Art. 2(e) and (f): classification of a fishery. -/
inductive FisheryKind where
  /-- Art. 2(e). -/
  | new
  /-- Art. 2(f). -/
  | exploratory
  /-- Neither: an assessed fishery. -/
  | assessed
  deriving DecidableEq, Repr

/-- Art. 2(e) and (f): classification of a fishery from its record. -/
def kind (r : FisheryRecord) : FisheryKind :=
  if !r.surveyInfoSubmitted || !r.catchEffortSubmitted || !r.recentSeasonsSubmitted then .new
  else if r.previouslyNew && !(r.yieldEstimable && r.impactsReviewable && r.adviceAvailable)
  then .exploratory
  else .assessed

/-- Art. 2(e)(ii): without any catch and effort data a fishery is new. -/
theorem no_data_new (r : FisheryRecord) (h : r.catchEffortSubmitted = false) : kind r = .new := by
  simp [kind, h]

/-- Art. 2(f): an exploratory fishery was previously a new fishery. -/
theorem exploratory_previously_new (r : FisheryRecord) (h : kind r = .exploratory) :
    r.previouslyNew = true := by
  unfold kind at h
  by_cases h1 : (!r.surveyInfoSubmitted || !r.catchEffortSubmitted || !r.recentSeasonsSubmitted)
    = true
  · simp [h1] at h
  · cases hp : r.previouslyNew
    · simp [h1, hp] at h
    · rfl

/-- Art. 2(l): who may make a sighting. -/
inductive Observer where
  /-- A vessel flying the flag of a Contracting Party. -/
  | contractingPartyVessel
  /-- An aircraft registered in a Contracting Party. -/
  | contractingPartyAircraft
  /-- A CCAMLR inspector. -/
  | inspector
  /-- Any other source. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(l): a sighting of a non-Contracting Party vessel; vessels must be operating in, and
    aircraft overflying, the Convention area. -/
def isSighting (o : Observer) (observerInArea : Bool) : Bool :=
  match o with
  | .contractingPartyVessel | .contractingPartyAircraft => observerInArea
  | .inspector => true
  | .other => false

/-- Art. 1(1) and Art. 20: flag status of a vessel. -/
inductive Flag where
  /-- A Community fishing vessel (Art. 2(c)). -/
  | community
  /-- A vessel of another Contracting Party (Art. 2(k)). -/
  | otherContractingParty
  /-- A non-Contracting Party vessel (Art. 2(i)). -/
  | nonContractingParty
  deriving DecidableEq, Repr

/-- Art. 20: Chapter IV applies to Community vessels and vessels of other Contracting Parties. -/
def chapterIVApplies : Flag → Bool
  | .nonContractingParty => false
  | _ => true

/-- Art. 21(2): CCAMLR inspectors check CCAMLR conservation measures and, on Community vessels,
    also Community conservation and control measures. -/
def checksCommunityMeasures : Flag → Bool
  | .community => true
  | _ => false

/-! ## Special fishing permit (Art. 3) -/

/-- Art. 3(2), first subparagraph: information transmitted for each vessel with a permit. -/
inductive VesselInfo where
  | name | vesselType | length | imoNumber | placeAndDateBuilt | previousFlag | callSign
  | owners | photographs | authorisedPeriod | fishingAreas | targetSpecies | gear
  | vmsTamperProofing
  deriving DecidableEq, Repr

/-- Art. 3(2), points (a) to (n); the IMO number only "if issued" and the previous flag only
    "if any". -/
def requiredInfo (hasImo hadPreviousFlag : Bool) : List VesselInfo :=
  [.name, .vesselType, .length] ++ (if hasImo then [.imoNumber] else []) ++
  [.placeAndDateBuilt] ++ (if hadPreviousFlag then [.previousFlag] else []) ++
  [.callSign, .owners, .photographs, .authorisedPeriod, .fishingAreas, .targetSpecies, .gear,
   .vmsTamperProofing]

/-- Art. 3(2): the transmission contains every required item. -/
def infoComplete (hasImo hadPreviousFlag : Bool) (sent : List VesselInfo) : Bool :=
  (requiredInfo hasImo hadPreviousFlag).all (sent.contains ·)

/-- Art. 3(2), points (a) to (n): at most 14 items. -/
theorem requiredInfo_length (a b : Bool) : (requiredInfo a b).length ≤ 14 := by
  cases a <;> cases b <;> decide

/-- Art. 3(2)(i): the three views to photograph. -/
inductive View where
  | starboard | port | stern
  deriving DecidableEq, Repr

/-- Art. 3(2)(i): a colour photograph, with its sides in millimetres. -/
structure Photo where
  /-- The view shown. -/
  view : View
  /-- Width in millimetres. -/
  widthMm : Nat
  /-- Height in millimetres. -/
  heightMm : Nat
  deriving DecidableEq, Repr

/-- Art. 3(2)(i): a photograph is "not smaller than 12 x 7 cm" in either orientation. -/
def Photo.largeEnough (p : Photo) : Bool :=
  (decide (120 ≤ p.widthMm) && decide (70 ≤ p.heightMm)) ||
  (decide (70 ≤ p.widthMm) && decide (120 ≤ p.heightMm))

/-- Art. 3(2)(i)(i) to (iii): one large enough photograph of each view. -/
def photosComplete (ps : List Photo) : Bool :=
  [View.starboard, View.port, View.stern].all fun v => ps.any fun p => p.view == v && p.largeEnough

/-- Art. 3(2): day number by which the flag Member State transmits the information to the
    Commission ("within three days from the date of issue of the permit"). -/
def permitInfoDeadline (hol : List Date) (issued : Date) : Nat := periodEnd hol issued (.days 3)

/-- Art. 3(5): no permit for longline vessels that do not comply with Art. 8(3), second
    subparagraph, of Regulation 600/2004. -/
def mayIssuePermit (longline compliesWith600 : Bool) : Bool := !longline || compliesWith600

/-- Art. 3(1): fishing activities in the Convention area. -/
inductive Activity where
  | fish | retain | tranship | land
  deriving DecidableEq, Repr

/-- Art. 3(1) and Art. 4(1): a Community vessel may carry out an activity only with a special
    fishing permit, within its conditions, carried on board. -/
def mayCarryOut (_a : Activity) (hasPermit withinConditions permitOnBoard : Bool) : Bool :=
  hasPermit && withinConditions && permitOnBoard

/-! ## Movements and VMS (Art. 4) -/

/-- Art. 4(2): events the vessel notifies to its flag Member State. -/
inductive Movement where
  | portEntry | portExit | areaEntry | areaExit | subareaChange
  deriving DecidableEq, Repr

/-- Art. 4(2): every movement of the list is notifiable; no time limit is stated. -/
def notifiable : List Movement := [.portEntry, .portExit, .areaEntry, .areaExit, .subareaChange]

/-- Art. 4(3): day by which VMS data are sent to the CCAMLR Secretariat ("within two days from
    the date of its receipt"). -/
def vmsDeadline (hol : List Date) (received : Date) : Nat := periodEnd hol received (.days 2)

/-- Art. 4(4): content of the notice of a VMS breakdown. -/
structure BreakdownNotice where
  /-- Name of the vessel. -/
  vessel : String
  /-- Date the VMS ceased to function. -/
  date : Date
  /-- Time (minutes after midnight). -/
  minute : Nat
  /-- Position of the vessel. -/
  position : Position
  /-- A copy is sent to the Commission. -/
  copyToCommission : Bool
  deriving Repr

/-! ## Time limits: shared helpers (Regulation 1182/71) -/

/-- Helper for Arts. 5 to 8: `notice` is at least `n` months before `event`. -/
def monthsInAdvance (notice event : Date) (n : Nat) : Bool :=
  decide ((notice.addMonths n).toDays ≤ event.toDays)

/-- Helper for Arts. 5 to 8: an earlier notice is also in time. -/
theorem monthsInAdvance_earlier {a b e : Date} (ha : a.Valid) (hb : b.Valid) (hab : a ≤ b)
    (n : Nat) (h : monthsInAdvance b e n = true) : monthsInAdvance a e n = true := by
  have h1 : (a.addMonths n).toDays ≤ (b.addMonths n).toDays := Date.addMonths_mono ha hb hab n
  simp only [monthsInAdvance, decide_eq_true_eq] at h ⊢
  omega

/-- Helper for Arts. 3, 9, 21 and 25: a day period of `m` days ends no later than one of `n`
    days from the same event when `m ≤ n`. -/
theorem periodEnd_days_le (hol : List Date) (e : Date) {m n : Nat} (h : m ≤ n) :
    periodEnd hol e (.days m) ≤ periodEnd hol e (.days n) := by
  have hm := nextWorkingDay_mono hol (show e.toDays + m ≤ e.toDays + n by omega)
  unfold periodEnd
  simp only [Period.lastDay, Period.twoDaysOrMore]
  by_cases hm2 : m ≥ 2 <;> by_cases hn2 : n ≥ 2 <;>
    simp only [hm2, hn2, decide_true, decide_false, Bool.false_eq_true, ↓reduceIte] <;>
    (try simp only [Nat.max_def]) <;> (repeat' split) <;> omega

/-! ## Crab and krill (Arts. 5 and 5a) -/

/-- Art. 5(1): the flag Member State notifies the Commission four months before the start of the
    crab fishery in FAO subarea 48.3. -/
def crabNoticeTimely (notice start : Date) : Bool := monthsInAdvance notice start 4

/-- Art. 5(2): the Commission notifies CCAMLR at the latest three months before the start. -/
def commissionCrabNoticeTimely (notice start : Date) : Bool := monthsInAdvance notice start 3

/-- Art. 5(2): last day (day number) for issuing the crab permit: 10 working days from the
    notification of the Commission's findings. -/
def crabPermitLatest (hol : List Date) (findings : Date) : Nat :=
  Institutions.AccessToDocuments.addWorkingDays hol findings.toDays 10

/-- Art. 5(2): the permit is issued on or after the findings and within 10 working days. -/
def crabPermitTimely (hol : List Date) (findings issued : Date) : Bool :=
  decide (findings.toDays ≤ issued.toDays) && decide (issued.toDays ≤ crabPermitLatest hol findings)

/-- Art. 5a: krill notification "not less than four months in advance" of the annual meeting. -/
def krillNoticeTimely (notice meeting : Date) : Bool := monthsInAdvance notice meeting 4

/-! ## New and exploratory fisheries (Arts. 6, 7, 7a and 7b) -/

/-- Arts. 6(2) and 7(2): a vessel is eligible if equipped and configured to comply with the
    conservation measures and not on the CCAMLR IUU vessel list. -/
def eligible (equipped onIUUList : Bool) : Bool := equipped && !onIUUList

/-- Art. 6(5): who authorises a new fishery approved by CCAMLR. -/
inductive Authority where
  /-- Art. 6(5)(a): no CCAMLR conservation measure for the fishery. -/
  | commission
  /-- Art. 6(5)(b): the Council, by qualified majority on a Commission proposal. -/
  | councilQMV
  deriving DecidableEq, Repr

/-- Art. 6: a proposed new fishery. -/
structure NewFishery where
  /-- Art. 6(2): equipped and configured. -/
  equipped : Bool
  /-- Art. 6(2): on the CCAMLR IUU vessel list. -/
  onIUUList : Bool
  /-- Art. 6(3): date of the notification to the Commission. -/
  notice : Date
  /-- Art. 6(3): date of the CCAMLR annual meeting. -/
  annualMeeting : Date
  /-- Art. 6(3): the CCAMLR examination process is completed. -/
  processCompleted : Bool
  /-- Art. 6(5): CCAMLR approved the fishery. -/
  approved : Bool
  /-- Art. 6(5): CCAMLR adopted a conservation measure for it. -/
  conservationMeasure : Bool
  deriving Repr

/-- Art. 6(5): the authorising institution, if CCAMLR approved the fishery. -/
def newFisheryAuthority (f : NewFishery) : Option Authority :=
  if f.approved then some (if f.conservationMeasure then .councilQMV else .commission) else none

/-- Art. 6(1) to (5): fishing in the new fishery may be authorised. -/
def newFisheryMayStart (f : NewFishery) : Bool :=
  eligible f.equipped f.onIUUList && monthsInAdvance f.notice f.annualMeeting 4 &&
  f.processCompleted && f.approved

/-- Art. 6(2): a listed IUU vessel never takes part in a new fishery. -/
theorem iuu_vessel_excluded (f : NewFishery) (h : f.onIUUList = true) :
    newFisheryMayStart f = false := by
  simp [newFisheryMayStart, eligible, h]

/-- Art. 6(5): a fishery that may start has an authorising institution. -/
theorem start_has_authority (f : NewFishery) (h : newFisheryMayStart f = true) :
    (newFisheryAuthority f).isSome = true := by
  simp only [newFisheryMayStart, Bool.and_eq_true] at h
  simp [newFisheryAuthority, h.2]

/-- Art. 7(4): continued exploratory fishing is barred while the data of the most recent season
    are missing, until submitted and the Scientific Committee could review them. -/
def dataBar (dataMissing submittedAndReviewable : Bool) : Bool :=
  dataMissing && !submittedAndReviewable

/-- Art. 7(5): notice to join an exploratory fishery in progress, not less than three months
    before the annual meeting. -/
def joinNoticeTimely (notice meeting : Date) : Bool := monthsInAdvance notice meeting 3

/-- Art. 7(5): authorisation to join comes after the conclusion of the meeting (its last day). -/
def joinAuthorisationTimely (meetingEnd authorisation : Date) : Bool :=
  decide (meetingEnd.toDays < authorisation.toDays)

/-- Art. 7(6): vessel details at least three months before the beginning of each voyage. -/
def vesselNoticeTimely (notice voyage : Date) : Bool := monthsInAdvance notice voyage 3

/-- Art. 7: a vessel's participation in an exploratory fishery. -/
structure ExploratoryCase where
  /-- Art. 7(2). -/
  equipped : Bool
  /-- Art. 7(2). -/
  onIUUList : Bool
  /-- Art. 7(3): plan transmitted before the CCAMLR date. -/
  planSent : Bool
  /-- Art. 7(4): data of the most recent season missing. -/
  dataMissing : Bool
  /-- Art. 7(4): data since submitted and open to review. -/
  dataCured : Bool
  /-- Art. 7(5): the fishery is already in progress. -/
  joining : Bool
  /-- Art. 7(5): notice of joining. -/
  joinNotice : Date
  /-- Art. 7(5): first day of the annual meeting. -/
  meetingStart : Date
  /-- Art. 7(5): last day of the annual meeting. -/
  meetingEnd : Date
  /-- Art. 7(5): date of the authorisation. -/
  authorisation : Date
  /-- Art. 7(6): vessel notice. -/
  vesselNotice : Date
  /-- Art. 7(6): start of the voyage. -/
  voyage : Date
  deriving Repr

/-- Art. 7(1) to (6): the vessel may take part in the exploratory fishery. -/
def exploratoryAllowed (c : ExploratoryCase) : Bool :=
  eligible c.equipped c.onIUUList && c.planSent && !dataBar c.dataMissing c.dataCured &&
  (!c.joining || (joinNoticeTimely c.joinNotice c.meetingStart &&
    joinAuthorisationTimely c.meetingEnd c.authorisation)) &&
  vesselNoticeTimely c.vesselNotice c.voyage

/-- Art. 7(4): missing data bar participation until cured. -/
theorem missing_data_bars (c : ExploratoryCase) (h1 : c.dataMissing = true)
    (h2 : c.dataCured = false) : exploratoryAllowed c = false := by
  simp [exploratoryAllowed, dataBar, h1, h2]

/-- Art. 7a(a): discharges by vessels in exploratory fisheries. -/
inductive Discharge where
  /-- Point (i): oil or fuel products; `marpolPermitted` if allowed by Annex I to MARPOL 73/78. -/
  | oil (marpolPermitted : Bool)
  /-- Point (ii). -/
  | garbage
  /-- Point (iii): food waste with largest dimension in millimetres. -/
  | foodWaste (sizeMm : Nat)
  /-- Point (iv). -/
  | poultry
  /-- Point (v): sewage, distance from land or ice shelves and speed, in tenths. -/
  | sewage (distanceTenthsNm speedTenthsKn : Nat)
  /-- Point (vi). -/
  | incinerationAsh
  deriving DecidableEq, Repr

/-- Art. 7a(a): the discharge is prohibited. -/
def dischargeProhibited : Discharge → Bool
  | .oil p => !p
  | .garbage => true
  | .foodWaste s => decide (25 < s)
  | .poultry => true
  | .sewage d v => decide (d ≤ 120) || decide (v < 40)
  | .incinerationAsh => true

/-- Art. 7a(a)(v): sewage beyond 12 nautical miles at four knots or more is not prohibited. -/
theorem sewage_allowed (d v : Nat) (hd : 120 < d) (hv : 40 ≤ v) :
    dischargeProhibited (.sewage d v) = false := by
  simp only [dischargeProhibited, Bool.or_eq_false_iff, decide_eq_false_iff_not]
  omega

/-- Art. 7a: FAO statistical areas used in the Regulation. -/
inductive Area where
  | s48_3 | s48_4 | s48_other | d58_4_1 | d58_4_2 | d58_5_2 | s88_1 | s88_2 | other
  deriving DecidableEq, Repr

/-- Art. 7a(b) and (c): subareas 88.1 and 88.2. -/
def isRoss : Area → Bool
  | .s88_1 | .s88_2 => true
  | _ => false

/-- Art. 7a(b): bringing live poultry or other living birds into the area is prohibited. -/
def liveBirdsProhibited (a : Area) : Bool := isRoss a

/-- Art. 7a(c): Dissostichus fishing within 10 nautical miles of the Balleny Islands. -/
def ballenyProhibited (a : Area) (distanceTenthsNm : Nat) : Bool :=
  isRoss a && decide (distanceTenthsNm ≤ 100)

/-- Art. 7b(1)(a): tagging may stop after 500 fish, or on leaving at the specified rate. -/
def mayStopTagging (tagged : Nat) (leavingAtRate : Bool) : Bool :=
  decide (500 ≤ tagged) || leavingAtRate

/-- Art. 7b(1)(b) and (d): a fish may be tagged and released only if in good condition and not a
    recapture. -/
def mayRelease (recaptured goodCondition : Bool) : Bool := !recaptured && goodCondition

/-- Art. 7b(1)(c): tags must come from the Secretariat from 1 September 2007. -/
def tagSourceOk (fromSecretariat : Bool) (d : Date) : Bool :=
  fromSecretariat || decide (d.toDays < tagSourcingDate.toDays)

/-- Art. 7b(1)(f): tag data within three months of the vessel departing the fisheries. -/
def tagReportDeadline (hol : List Date) (departure : Date) : Nat :=
  periodEnd hol departure (.months 3)

/-- Art. 7b(2): a toothfish catch record: weight and whether tagged and released. -/
structure ToothfishCatch where
  /-- Weight in kilograms. -/
  kg : Nat
  /-- Tagged and released alive. -/
  taggedReleased : Bool
  deriving DecidableEq, Repr

/-- Art. 7b(2): catch counted against the catch limit (tagged and released fish excluded). -/
def countedAgainstLimit : List ToothfishCatch → Nat
  | [] => 0
  | c :: cs => (if c.taggedReleased then 0 else c.kg) + countedAgainstLimit cs

/-- Art. 7b(2): releasing a tagged fish does not use up the catch limit. -/
theorem release_not_counted (c : ToothfishCatch) (cs : List ToothfishCatch)
    (h : c.taggedReleased = true) : countedAgainstLimit (c :: cs) = countedAgainstLimit cs := by
  simp [countedAgainstLimit, h]

/-! ## Scientific research (Art. 8) -/

/-- Art. 8: estimated catch of a research plan. -/
structure ResearchCatch where
  /-- Art. 8(1): finfish, in kilograms. -/
  finfishKg : Nat
  /-- Art. 8(3): total catch, in kilograms. -/
  totalKg : Nat
  /-- Art. 8(1) and (3): Dissostichus spp., in kilograms. -/
  toothfishKg : Nat
  /-- Art. 8(1) and (3): for krill, squid and crab stocks with a catch limit: (estimated catch,
      catch limit), in kilograms. -/
  limited : List (Nat × Nat)
  deriving DecidableEq, Repr

/-- Art. 8(1): the small research case (notification of points (a) to (f)). -/
def smallResearch (c : ResearchCatch) : Bool :=
  decide (c.finfishKg < 50000) && decide (c.toothfishKg ≤ 10000) &&
  c.limited.all fun x => decide (x.1 * 1000 < x.2)

/-- Art. 8(3): the large research case (research programme for CCAMLR review). -/
def largeResearch (c : ResearchCatch) : Bool :=
  decide (50000 < c.totalKg) || decide (10000 < c.toothfishKg) ||
  c.limited.any fun x => decide (x.2 < x.1 * 1000)

/-- Art. 8: the procedure applicable to a research plan. -/
inductive ResearchRegime where
  /-- Art. 8(1) and (2). -/
  | notification
  /-- Art. 8(3). -/
  | programme
  /-- Neither paragraph applies (the 50 t and 0.1 % boundaries). -/
  | neither
  deriving DecidableEq, Repr

/-- Art. 8(1) and (3): classification; para. 3 prevails where both apply. -/
def researchRegime (c : ResearchCatch) : ResearchRegime :=
  if largeResearch c then .programme else if smallResearch c then .notification else .neither

/-- Art. 8(1) and (3): exactly 50 t of finfish and in total falls under neither paragraph. -/
theorem fifty_tonnes_gap : researchRegime ⟨50000, 50000, 0, []⟩ = .neither := by decide

/-- Art. 8(1) and (3): exactly 0.1 % of a catch limit falls under neither paragraph. -/
theorem tenth_percent_gap : researchRegime ⟨1000, 2000, 0, [(1000, 1000000)]⟩ = .neither := by
  decide

/-- Art. 8(1) and (3): more than 10 t of Dissostichus always needs a research programme. -/
theorem toothfish_programme (c : ResearchCatch) (h : 10000 < c.toothfishKg) :
    researchRegime c = .programme := by
  have : largeResearch c = true := by simp [largeResearch, h]
  simp [researchRegime, this]

/-- Art. 8(3): the research programme is submitted at least six months before the start. -/
def programmeTimely (submitted start : Date) : Bool := monthsInAdvance submitted start 6

/-- Art. 8(4): summary of results within 180 days of completion. -/
def summaryDeadline (hol : List Date) (completed : Date) : Nat := periodEnd hol completed (.days 180)

/-- Art. 8(4): full report within 12 months of completion. -/
def fullReportDeadline (hol : List Date) (completed : Date) : Nat :=
  periodEnd hol completed (.months 12)

/-- Art. 8(2): conservation measures from which small research vessels are exempt. -/
inductive ExemptMeasure where
  | meshSize | gearProhibition | closedArea | season | sizeLimit | reportingOtherThanArts9_6And16
  deriving DecidableEq, Repr

/-- Art. 8(2): the exemption applies only to the notification regime. -/
def exempt (c : ResearchCatch) (_m : ExemptMeasure) : Bool := researchRegime c == .notification

/-! ## Catch and effort reporting (Arts. 9 to 15) -/

/-- Arts. 9 to 12: the three catch and effort reporting systems. -/
inductive System where
  /-- Art. 10: calendar month. -/
  | monthly
  /-- Art. 11: periods A to C. -/
  | tenDay
  /-- Art. 12: periods A to F. -/
  | fiveDay
  deriving DecidableEq, Repr

/-- Art. 11(1) and Art. 17(3): 10-day period (0 = A, 1 = B, 2 = C) of a day of the month. -/
def tenDayPeriod (day : Nat) : Nat := if day ≤ 10 then 0 else if day ≤ 20 then 1 else 2

/-- Art. 12(1): five-day period (0 = A to 5 = F) of a day of the month. -/
def fiveDayPeriod (day : Nat) : Nat :=
  if day ≤ 5 then 0 else if day ≤ 10 then 1 else if day ≤ 15 then 2
  else if day ≤ 20 then 3 else if day ≤ 25 then 4 else 5

/-- Art. 11(1): there are three 10-day periods. -/
theorem tenDayPeriod_lt (d : Nat) : tenDayPeriod d < 3 := by
  unfold tenDayPeriod
  repeat' split
  all_goals omega

/-- Art. 12(1): there are six five-day periods. -/
theorem fiveDayPeriod_lt (d : Nat) : fiveDayPeriod d < 6 := by
  unfold fiveDayPeriod
  repeat' split
  all_goals omega

/-- Arts. 11(1) and 12(1): each 10-day period is the union of two five-day periods. -/
theorem fiveDay_refines_tenDay (d : Nat) : fiveDayPeriod d / 2 = tenDayPeriod d := by
  unfold fiveDayPeriod tenDayPeriod
  repeat' split
  all_goals omega

/-- Arts. 11(1) and 12(1): the letter of a period index. -/
def periodLetter (i : Nat) : Char := ['A', 'B', 'C', 'D', 'E', 'F'].getD i '?'

/-- Arts. 10(1), 11(1) and 12(1): last day of the reporting period containing `d`. -/
def periodLastDay (s : System) (d : Date) : Date :=
  let last := daysInMonth d.year d.month
  match s with
  | .monthly => ⟨d.year, d.month, last⟩
  | .tenDay => if d.day ≤ 20 then ⟨d.year, d.month, 10 * (tenDayPeriod d.day + 1)⟩
               else ⟨d.year, d.month, last⟩
  | .fiveDay => if d.day ≤ 25 then ⟨d.year, d.month, 5 * (fiveDayPeriod d.day + 1)⟩
                else ⟨d.year, d.month, last⟩

/-- Arts. 10 to 12: a valid day lies on or before the last day of its period. -/
theorem day_le_periodLastDay (s : System) (d : Date) (hd : d.Valid) :
    d.day ≤ (periodLastDay s d).day := by
  obtain ⟨_, _, _, _, h5⟩ := hd
  cases s with
  | monthly => exact h5
  | tenDay =>
    dsimp only [periodLastDay]
    split
    · show d.day ≤ 10 * (tenDayPeriod d.day + 1)
      unfold tenDayPeriod
      repeat' split
      all_goals omega
    · exact h5
  | fiveDay =>
    dsimp only [periodLastDay]
    split
    · show d.day ≤ 5 * (fiveDayPeriod d.day + 1)
      unfold fiveDayPeriod
      repeat' split
      all_goals omega
    · exact h5

/-- Arts. 10 to 13 and 7a: species named in the reporting rules. -/
inductive Species where
  | electronaCarlsbergi | krill | champsocephalusGunnari | dissostichusEleginoides
  | otherDeepWater | squidMartialia | crabParalomis | other
  deriving DecidableEq, Repr

/-- Arts. 10 to 13: a fishery: species, area and kind. -/
structure Fishery where
  /-- Target species. -/
  species : Species
  /-- FAO statistical subarea or division. -/
  area : Area
  /-- An exploratory fishery (Art. 2(f)). -/
  exploratory : Bool
  /-- Arts. 11(2)(c) and 13(1)(f): crab fished in the first phase of the CCAMLR exploratory
      fishery scheme. -/
  crabFirstPhase : Bool
  deriving DecidableEq, Repr

/-- Art. 10(2)(b): FAO statistical area 48 (any of its subareas). -/
def inArea48 : Area → Bool
  | .s48_3 | .s48_4 | .s48_other => true
  | _ => false

/-- Art. 10(2): the monthly system applies. -/
def monthlyApplies (f : Fishery) : Bool :=
  (f.species == .electronaCarlsbergi && f.area == .s48_3) ||
  (f.species == .krill && (inArea48 f.area || f.area == .d58_4_2 || f.area == .d58_4_1))

/-- Art. 11(2): the 10-day system applies. -/
def tenDayApplies (f : Fishery) : Bool :=
  ((f.species == .champsocephalusGunnari || f.species == .dissostichusEleginoides ||
    f.species == .otherDeepWater) && f.area == .d58_5_2) ||
  (f.species == .squidMartialia && f.area == .s48_3 && f.exploratory) ||
  (f.species == .crabParalomis && f.area == .s48_3 && !f.crabFirstPhase)

/-- Art. 12(2): the five-day system applies. -/
def fiveDayApplies (f : Fishery) : Bool :=
  (f.species == .champsocephalusGunnari && f.area == .s48_3) ||
  (f.species == .dissostichusEleginoides && (f.area == .s48_3 || f.area == .s48_4)) ||
  (f.species == .dissostichusEleginoides && f.exploratory)

/-- Arts. 10 to 12: the reporting system, the most frequent where several apply. -/
def reportingSystem (f : Fishery) : Option System :=
  if fiveDayApplies f then some .fiveDay
  else if tenDayApplies f then some .tenDay
  else if monthlyApplies f then some .monthly
  else none

/-- Arts. 11(2)(a) and 12(2)(c): the exploratory toothfish fishery in 58.5.2 meets both. -/
theorem overlap_58_5_2 :
    tenDayApplies ⟨.dissostichusEleginoides, .d58_5_2, true, false⟩ = true ∧
    fiveDayApplies ⟨.dissostichusEleginoides, .d58_5_2, true, false⟩ = true := by decide

/-- Art. 9(3): day by which the master reports (one day from the end of the period). -/
def masterDeadline (hol : List Date) (periodEndDay : Date) : Nat :=
  periodEnd hol periodEndDay (.days 1)

/-- Art. 9(4): day by which the Member State notifies CCAMLR (three days). -/
def stateDeadline (hol : List Date) (periodEndDay : Date) : Nat :=
  periodEnd hol periodEndDay (.days 3)

/-- Art. 9(3) and (4): the master's deadline is never after the Member State's. -/
theorem master_before_state (hol : List Date) (e : Date) :
    masterDeadline hol e ≤ stateDeadline hol e := periodEnd_days_le hol e (by omega)

/-- Art. 9(2): items of the catch and effort report; (f) hooks only for longline fisheries. -/
inductive ReportItem where
  | name | externalMark | totalCatch | daysAndHours | allSpeciesKept | hooks
  deriving DecidableEq, Repr

/-- Art. 9(2)(a) to (f). -/
def reportItems (longline : Bool) : List ReportItem :=
  [.name, .externalMark, .totalCatch, .daysAndHours, .allSpeciesKept] ++
  (if longline then [.hooks] else [])

/-- Art. 9(6): research catches are reported when the catch in a period exceeds five tonnes. -/
def researchReportable (catchKg : Nat) : Bool := decide (5000 < catchKg)

/-- Art. 12(3) and Art. 15: after a closure for failure to report, fishing resumes only once the
    report or an explanation of technical difficulties is sent to CCAMLR. -/
def mayFishAfterClosure (closed reportOrExplanationSent : Bool) : Bool :=
  !closed || reportOrExplanationSent

/-- Art. 13(1): the fine-scale data fisheries, points (a) to (f). -/
def fineScaleApplies (f : Fishery) : Bool :=
  (f.species == .champsocephalusGunnari && (f.area == .d58_5_2 || f.area == .s48_3)) ||
  (f.species == .dissostichusEleginoides &&
    (f.area == .s48_3 || f.area == .s48_4 || f.area == .d58_5_2)) ||
  (f.species == .electronaCarlsbergi && f.area == .s48_3) ||
  (f.species == .squidMartialia && f.area == .s48_3) ||
  (f.species == .crabParalomis && f.area == .s48_3 && !f.crabFirstPhase)

/-- Art. 13(2): unit of fine-scale reporting. -/
inductive FineScaleUnit where
  | haul | potLaying
  deriving DecidableEq, Repr

/-- Art. 13(2): per laying of pots for points (b) and (f), per haul otherwise. -/
def fineScaleUnit (f : Fishery) : FineScaleUnit :=
  if (f.species == .dissostichusEleginoides && (f.area == .s48_3 || f.area == .s48_4)) ||
     f.species == .crabParalomis then .potLaying else .haul

/-- Art. 13(1): fine-scale data due by the 15th day of the month following the fishing month. -/
def fineScaleDue (year month : Nat) : Date :=
  if month = 12 then ⟨year + 1, 1, 15⟩ else ⟨year, month + 1, 15⟩

/-- Art. 14(2): total length rounded down to the nearest centimetre (input in millimetres). -/
def lengthCm (mm : Nat) : Nat := mm / 10

/-- Art. 14(3): a sample for Electrona carlsbergi (Art. 13(1)(d)) has at least 500 fish. -/
def sampleSizeOk (f : Fishery) (fish : Nat) : Bool :=
  !(f.species == .electronaCarlsbergi && f.area == .s48_3) || decide (500 ≤ fish)

/-! ## Annual reporting (Arts. 16 to 19) -/

/-- Art. 16(1): total catches of year `y` notified to CCAMLR by 31 July of the following year. -/
def totalCatchDue (y : Nat) : Date := ⟨y + 1, 7, 31⟩

/-- Art. 17(1): krill vessels transmit the previous season's data by 1 January of year `y`. -/
def krillVesselDue (y : Nat) : Date := ⟨y, 1, 1⟩

/-- Art. 17(2): Member States transmit aggregated krill data by 1 March of year `y`. -/
def krillStateDue (y : Nat) : Date := ⟨y, 3, 1⟩

/-- Art. 17(1) and (2): the vessel deadline precedes the Member State deadline. -/
theorem krill_deadlines_ordered (y : Nat) : (krillVesselDue y).toDays < (krillStateDue y).toDays := by
  have h1 := daysInMonth_pos y 1 (by decide) (by decide)
  have e1 : daysBeforeMonth y 1 = daysInMonth y 0 := by rfl
  have e3 : daysBeforeMonth y 3 = daysInMonth y 0 + daysInMonth y 1 + daysInMonth y 2 := by rfl
  simp only [krillVesselDue, krillStateDue, Date.toDays, e1, e3]
  omega

/-- Art. 17(2) and (3): krill data are aggregated by 10 x 10 nautical mile rectangle and by the
    10-day periods of Art. 11(1). -/
def krillAggregationPeriod (day : Nat) : Nat := tenDayPeriod day

/-- Art. 18(1) and (2): crab data due date for a catch on `catchDate` in a season closed on
    `closure`: 25 September for catches before 31 August, otherwise two months from closure. -/
def crabDataDue (hol : List Date) (catchDate closure : Date) : Date :=
  if catchDate.toDays < (⟨catchDate.year, 8, 31⟩ : Date).toDays then ⟨catchDate.year, 9, 25⟩
  else periodEndDate hol closure (.months 2)

/-- Art. 19(1): squid fine-scale data due by 25 September of year `y`. -/
def squidDue (y : Nat) : Date := ⟨y, 9, 25⟩

/-! ## Inspection at sea (Arts. 20 to 26) -/

/-- Art. 21(3) to (5): a designated CCAMLR inspector. -/
structure Inspector where
  /-- Art. 21(4): national of the designating Member State. -/
  national : Bool
  /-- Art. 21(3): qualifications certified. -/
  certified : Bool
  /-- Art. 21(5): CCAMLR identity document. -/
  identityDocument : Bool
  deriving DecidableEq, Repr

/-- Art. 21(3) to (5): the inspector meets the conditions. -/
def Inspector.valid (i : Inspector) : Bool := i.national && i.certified && i.identityDocument

/-- Art. 21(6): names of inspectors sent to the CCAMLR Secretariat within 14 days. -/
def inspectorNamesDeadline (hol : List Date) (designated : Date) : Nat :=
  periodEnd hol designated (.days 14)

/-- Art. 22: indicators found by an inspector. -/
structure Indicators where
  /-- Point (a): gear in use, recently used or ready. -/
  gearInUse : Bool
  /-- Point (b): Convention-area fish being or recently processed. -/
  processing : Bool
  /-- Point (c): gear from the vessel in the water. -/
  gearInWater : Bool
  /-- Point (d): Convention-area fish stowed on board. -/
  fishStowed : Bool
  /-- Information to the contrary. -/
  contrary : Bool
  deriving DecidableEq, Repr

/-- Art. 22: harvesting or research activities are presumed if one of the four criteria is met
    and there is no information to the contrary. -/
def activityPresumed (i : Indicators) : Bool :=
  (i.gearInUse || i.processing || i.gearInWater || i.fishStowed) && !i.contrary

/-- Art. 22: information to the contrary defeats the presumption. -/
theorem contrary_defeats (i : Indicators) (h : i.contrary = true) : activityPresumed i = false := by
  simp [activityPresumed, h]

/-- Art. 24(1): response to the signal of an inspection vessel. -/
inductive Response where
  /-- Stop or take action at once. -/
  | immediately
  /-- When actively harvesting: as soon as practicable. -/
  | asSoonAsPracticable
  deriving DecidableEq, Repr

/-- Art. 24(1): the response required from a Community vessel given the signal. -/
def requiredResponse (activelyHarvesting : Bool) : Response :=
  if activelyHarvesting then .asSoonAsPracticable else .immediately

/-- Art. 23(1) and Art. 24(1): a signal is valid only from a vessel flying the CCAMLR flag or
    pennant. -/
def mustRespond (signalled flagFlown : Bool) : Bool := signalled && flagFlown

/-- Art. 25(2): the inspector sends the report within 15 days of returning to port. -/
def inspectorReportDeadline (hol : List Date) (returnToPort : Date) : Nat :=
  periodEnd hol returnToPort (.days 15)

/-- Art. 25(3), first subparagraph: the Member State sends the form to CCAMLR within 15 days. -/
def ccamlrReportDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 15)

/-- Art. 25(3), second subparagraph: copy to the Commission within seven days of receipt. -/
def commissionReportDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 7)

/-- Art. 25(3): the Commission receives its copy no later than CCAMLR's deadline. -/
theorem commission_before_ccamlr (hol : List Date) (r : Date) :
    commissionReportDeadline hol r ≤ ccamlrReportDeadline hol r := periodEnd_days_le hol r (by omega)

/-- Art. 25(1)(b): a report is complete when signed by the inspector (the master is invited to
    sign; his refusal does not invalidate it). -/
def reportComplete (inspectorSigned _masterSigned : Bool) : Bool := inspectorSigned

/-- Art. 26(2): proceedings notified within 14 days of charges or initiation. -/
def proceedingsNoticeDeadline (hol : List Date) (charged : Date) : Nat :=
  periodEnd hol charged (.days 14)

/-- Art. 26(5): a vessel found in breach does not fish in the area until the penalties are
    complied with. -/
def mayFishAfterBreach (foundInBreach penaltiesComplied : Bool) : Bool :=
  !foundInBreach || penaltiesComplied

/-! ## Port inspection and non-Contracting Party vessels (Arts. 27 and 32 to 34) -/

/-- Art. 32: facts on a non-Contracting Party vessel. -/
structure NCPVessel where
  /-- Art. 32(1): sighted fishing in the Convention area. -/
  sighted : Bool
  /-- Art. 32(1): denied port access, landing or transhipment under Art. 27. -/
  deniedUnder27 : Bool
  /-- Art. 32(2): transhipped (inside or outside the area) with a sighted vessel. -/
  transhippedWithSighted : Bool
  deriving DecidableEq, Repr

/-- Art. 32(1) and (2): presumption of IUU activities undermining CCAMLR measures. -/
def ncpPresumedIUU (v : NCPVessel) : Bool :=
  v.sighted || v.deniedUnder27 || v.transhippedWithSighted

/-- Art. 27: a vessel calling at a Member State port. -/
structure PortCall where
  /-- Art. 27(1): carries Dissostichus spp. -/
  carriesToothfish : Bool
  /-- Art. 33(1): a non-Contracting Party vessel presumed under Art. 32. -/
  ncpPresumed : Bool
  /-- Art. 27(2): written declaration of no IUU fishing in the Convention area. -/
  declaredNoIUU : Bool
  /-- Art. 27(2): emergency. -/
  emergency : Bool
  /-- Art. 27(3): evidence of fishing in breach of CCAMLR conservation measures. -/
  evidenceOfBreach : Bool
  /-- Art. 33(2): the vessel established that its fish were caught in compliance. -/
  establishedCompliance : Bool
  deriving DecidableEq, Repr

/-- Art. 27 and Art. 33: outcome of the port call. -/
inductive PortOutcome where
  /-- Art. 27 does not apply. -/
  | outOfScope
  /-- Art. 27(2): entry refused. -/
  | entryRefused
  /-- Art. 27(3) or Art. 33(2): landing and transhipment not authorised. -/
  | landingRefused
  /-- Landing or transhipment may proceed. -/
  | landingAllowed
  deriving DecidableEq, Repr

/-- Arts. 27(1) to (3) and 33: outcome of a port call. -/
def portOutcome (c : PortCall) : PortOutcome :=
  if !(c.carriesToothfish || c.ncpPresumed) then .outOfScope
  else if !c.declaredNoIUU && !c.emergency then .entryRefused
  else if c.evidenceOfBreach || (c.ncpPresumed && !c.establishedCompliance) then .landingRefused
  else .landingAllowed

/-- Art. 27(2): an emergency always permits entry. -/
theorem emergency_entry (c : PortCall) (h : c.emergency = true) :
    portOutcome c ≠ .entryRefused := by
  cases c with
  | mk a b d e f g =>
    simp only at h
    subst h
    cases a <;> cases b <;> cases d <;> cases f <;> cases g <;> decide

/-- Art. 33(2): a presumed non-Contracting Party vessel lands only if it establishes compliance. -/
theorem ncp_burden (c : PortCall) (h1 : c.ncpPresumed = true) (h2 : c.establishedCompliance = false) :
    portOutcome c ≠ .landingAllowed := by
  cases c with
  | mk a b d e f g =>
    simp only at h1 h2
    subst h1 h2
    cases a <;> cases d <;> cases e <;> cases f <;> decide

/-- Art. 27(2): the inspection takes place within 48 hours following entry into port. -/
def inspectionTimely (hoursAfterEntry : Nat) : Bool := decide (hoursAfterEntry ≤ 48)

/-- Art. 27(4) and Art. 34(2): refusals are notified to CCAMLR and the Commission. -/
def mustNotifyRefusal : PortOutcome → Bool
  | .entryRefused | .landingRefused => true
  | _ => false

/-- Art. 34(1): the persons the vessel is informed will receive the information. -/
inductive Recipient where
  | contractingParties | ccamlr | flagState
  deriving DecidableEq, Repr

/-- Art. 34(1). -/
def informedRecipients : List Recipient := [.contractingParties, .ccamlr, .flagState]

/-! ## Final provisions (Arts. 36 to 38) -/

/-- Art. 36: articles whose implementing measures follow Art. 37(2). -/
def implementedArticles : List Nat :=
  [3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 21, 23, 24, 25, 26, 27]

/-- Art. 37(2): management procedure (Arts. 4 and 7 of Decision 1999/468), period of one month. -/
def committeePeriodMonths : Nat := 1

/-- Art. 38(1): repealed Regulations. -/
def repealed : List String := ["3943/90", "66/98", "1721/1999"]

/-- Art. 38(2): references to a repealed Regulation are read as references to this one. -/
def readReference (act : String) : String := if repealed.contains act then "601/2004" else act

end EuLaw.Fisheries.CCAMLR
