import EuLawLean.Health.Regime
import EuLawLean.Health.ClinicalTrials
import EuLawLean.Time.Reg1182_71

/-!
# Reinforced role of the European Medicines Agency: Regulation (EU) 2022/123

Regulation (EU) 2022/123 of the European Parliament and of the Council of 25 January 2022 on a
reinforced role for the European Medicines Agency in crisis preparedness and management for
medicinal products and medical devices (OJ L 20, 31.1.2022, p. 1),
ELI http://data.europa.eu/eli/reg/2022/123/oj.

Version used: consolidated text 02022R0123-20250101. It includes the corrigendum of
OJ L 71, 9.3.2023, p. 37 (wording of Art. 4(2) and Art. 8(2)) and Regulation (EU) 2024/568 on
fees and charges payable to the Agency (Art. 30, point (f): fees levied under Art. 106(14) of
Regulation 2017/745).

Later amendment checked on CELLAR: Regulation (EU) 2026/2648 of 25 November 2026 (OJ L,
2026/2648, 3.12.2026), Art. 184, read in this run:
* point (1): new Art. 18(7): where a request under Art. 18(3) has been made and there is an
  application for a temporary emergency marketing authorisation under Art. 31 of Regulation
  2026/2648, the procedure under that Regulation prevails (see also its Art. 39(2));
* point (2): Arts. 33 (protection against cyber attacks) and 34 (confidentiality) are deleted.
Art. 184 is not among the exceptions of Art. 187 of Regulation 2026/2648, so it applies from
24 December 2028 (`packageApplies` in `Health/Regime`). Art. 127(5) of Regulation 2026/2648
(applicable from 24 June 2027 under its Art. 187(c), `shortageRulesApply`) provides that where a
public health emergency or a major event is recognised, Regulation 2022/123 prevails over the
framework for critical shortages of Union concern. Pending proposals were not checked against
their text; none is modelled. No judgment of the Court of Justice is linked to the act by
CELLAR; none is cited.

## Checked figures and rules
* Art. 2(a), (b), (h): public health emergency (recognised by the Commission under Art. 12(1) of
  Decision 1082/2013); major event (serious risk to public health in relation to medicinal
  products in more than one Member State, a deadly or serious threat or a serious incident, urgent
  coordination at Union level); shortage (supply of an authorised and marketed medicinal product
  or a CE-marked device does not meet demand at national level, whatever the cause).
* Art. 3(1) to (3), (5): the MSSG: tasks of Art. 4(3), (4) and Arts. 5 to 8; meets also in
  preparation for or during a public health emergency, when an issue of concern is raised or when
  a major event is recognised; one representative of the Agency, one of the Commission and one per
  Member State; co-chaired by the Agency representative and an elected Member State
  representative; rules of procedure in force after favourable opinions of the Commission and of
  the Management Board.
* Art. 4(3): the Agency, the Commission or at least one Member State raises the issue; the
  Commission may recognise the major event only after a positive opinion of the MSSG. Art. 4(4):
  the Commission or the Executive Director confirms that it has been sufficiently addressed.
  Art. 4(5): Art. 5 applies where quality, safety or efficacy may be affected; Arts. 6 to 12 where
  shortages may occur in more than one Member State.
* Art. 6(1): list of main therapeutic groups by 2 August 2022, updated annually. Art. 6(2), (3):
  major event and public health emergency critical medicines lists. Art. 6(6): webpage on actual
  shortages, items (a) to (f) and references to national registries.
* Art. 9(2), (3): requests to marketing authorisation holders following recognition, only for
  products on the critical medicines lists and if the information is not in the ESMP; minimum
  content, points (a) to (k).
* Art. 10(1): single points of contact by 2 September 2022. Art. 10(2), (3): information by the
  deadline set by the Agency; any failure or delay to be justified.
* Art. 13(3), (4), (6)(h): ESMP reporting during crises and for preparedness; fully operational
  by 2 February 2025. Art. 4(2): national competent authorities report through the single
  points of contact or through the ESMP once it is fully functional.
* Art. 15(1), (2), (3): ETF convened in preparation for and during public health emergencies; its
  tasks in Art. 15(2) apply during them; chaired by the Agency representative, co-chaired by the
  chair or vice-chair of the CHMP. Art. 15(6): rules of procedure as for the MSSG.
* Art. 16(1), (2): advice on clinical trials during a public health emergency, free of charge, at
  the latest 20 days after a complete submission, endorsed by the CHMP.
* Art. 17(1)(b): summary of results within a timeline set by the Agency shorter than that of
  Art. 37 of Regulation 536/2014 (`ClinicalTrials.resultsDeadline`). Art. 17(2)(b), (c): EPAR
  where possible within seven days, clinical data where possible within two months.
* Art. 18(3): recommendations on request of one or more Member States or of the Commission;
  Art. 18(7) (from 24 December 2028): a temporary emergency marketing authorisation procedure
  prevails.
* Arts. 21 and 22(1): the MDSSG (same composition, meets in preparation for or during a public
  health emergency); the public health emergency critical devices list, only for public health
  emergencies.
* Art. 25(2), (3): requests on devices on the list; minimum content, points (a) to (m); notified
  bodies prioritise conformity assessments of listed devices.
* Art. 26(1), (2), (6): information by the deadline set by the Agency, failures and delays
  justified; for manufacturers established outside the Union, information from the authorised
  representative or, if appropriate, importers or distributors.
* Art. 31(3): joint MSSG and MDSSG meetings with the agreement of the respective chairs.
* Art. 32(3), (6): declarations of interest updated annually; a member with a conflict of interest
  decided by the Agency does not take part on the item.
* Art. 36(1): Commission report by 31 December 2026 and every fourth year thereafter.
* Art. 38: entry into force on the day following publication (1 February 2022); application from
  1 March 2022; Chapter IV other than Art. 30 from 2 February 2023. Art. 30: expert panel support
  from 1 March 2022.

## Assumptions
* Art. 2(b): the clause "which may lead to shortages of medicinal products in more than one
  Member State" is read as qualifying the serious incident limb only; a deadly or serious threat
  qualifies without it. This keeps Art. 4(5)(b) meaningful (a major event that may not lead to
  shortages in more than one Member State triggers Art. 5 only).
* Art. 2(a): Decision 1082/2013 was repealed by Regulation 2022/2371; the recognition of a public
  health emergency is an input, whichever act it is based on.
* Art. 4(4) and Art. 6(3): a crisis is active from its recognition until the confirmation that
  the major event has been sufficiently addressed, or the termination of the recognition of the
  public health emergency, exclusive.
* Art. 6(1) and Art. 32(3): "updated annually" is read as no more than twelve calendar months
  (`Date.addMonths`) between two updates.
* Art. 10(2), (3) and Art. 26(1), (2): a justification does not make a late or missing submission
  timely; it only discharges the separate duty to justify. No time limit for the justification is
  set; it is an input.
* Art. 10(1): the date of 2 September 2022 is applied to the initial submission of holders whose
  products were authorised by then; later updates "when necessary" are not modelled.
* Art. 16(2) and Art. 17(2): the periods are counted under Regulation 1182/71 (`periodEnd`). The
  periods of Art. 17(2) are targets ("where possible"), not binding limits.
* Art. 17(1)(b): "a timeline shorter than" the Art. 37 timeline is read as a deadline strictly
  earlier than the Art. 37(4) deadline for the same trial.
* Art. 25(3), points (c), (k), (l), (m): required only where a notified body is involved; point
  (m) only where a conformity assessment is ongoing.
* Art. 25(3), second subparagraph: "prioritise" is read as a queue in which every listed device is
  assessed before any unlisted one.
* Art. 26(6): without an authorised representative, the importer provides the information
  (the text allows importers or distributors "if appropriate").
* Art. 38: Art. 38 sets the dates of all articles; articles outside 1 to 38 never apply.

Not modelled: the content of recommendations and their effect (Arts. 5, 8, 12, 24, 28), the
qualitative duties of Arts. 7, 11, 14, 19, 20, 23, 27 and 29, expert panel support tasks (Art. 30,
points (a) to (h)), cooperation duties (Art. 31(1), (2), (4)), Arts. 33 to 35 and 37.
-/

namespace EuLaw.Health.EMAMandate

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Health

/-! ## Dates (Arts. 6(1), 10(1), 13(6)(h), 30, 36, 38) -/

/-- Art. 38: publication in the Official Journal (OJ L 20, 31.1.2022). -/
def published : Date := ⟨2022, 1, 31⟩

/-- Art. 38, first paragraph: entry into force on the day following publication. -/
def inForce : Date := ⟨2022, 2, 1⟩

/-- Art. 38, first paragraph: the day following 31 January 2022 is 1 February 2022. -/
theorem inForce_eq : published.addDays 1 = inForce := by decide

/-- Art. 38, second paragraph: the Regulation applies from 1 March 2022. -/
def appliesFrom : Date := ⟨2022, 3, 1⟩

/-- Art. 38, third paragraph: Chapter IV, with the exception of Art. 30, applies from
    2 February 2023. -/
def chapterIVAppliesFrom : Date := ⟨2023, 2, 2⟩

/-- Art. 30, first paragraph: the Agency provides the secretariat of the expert panels from
    1 March 2022. -/
def expertPanelSupportFrom : Date := ⟨2022, 3, 1⟩

/-- Art. 6(1): the list of main therapeutic groups is established by 2 August 2022. -/
def therapeuticGroupsListDue : Date := ⟨2022, 8, 2⟩

/-- Art. 10(1): marketing authorisation holders provide their single point of contact by
    2 September 2022. -/
def spocDeadline : Date := ⟨2022, 9, 2⟩

/-- Art. 13(6)(h): the ESMP is fully operational by 2 February 2025. -/
def esmpDeadline : Date := ⟨2025, 2, 2⟩

/-- Art. 36(1): the `k`-th Commission report on the application of the Regulation is due by
    31 December 2026 plus `4 * k` years. -/
def reportDue (k : Nat) : Date := ⟨2026 + 4 * k, 12, 31⟩

/-- Art. 36(1): a report is due in year `y` (2026 and every fourth year thereafter). -/
def reportYear (y : Nat) : Bool := 2026 ≤ y && (y - 2026) % 4 == 0

/-- Art. 36(1): every due date of `reportDue` falls in a report year. -/
theorem reportDue_year (k : Nat) : reportYear (reportDue k).year = true := by
  have h1 : 2026 ≤ 2026 + 4 * k := by omega
  simp [reportYear, reportDue, h1]

/-- Art. 38 and Art. 184 of Regulation 2026/2648 (applicable from 24 December 2028 under its
    Art. 187): Article `a` of this Regulation applies on date `d`. Arts. 21 to 29 (Chapter IV
    other than Art. 30) apply from 2 February 2023; Arts. 33 and 34 are deleted from
    24 December 2028. -/
def articleApplies (a : Nat) (d : Date) : Bool :=
  if a = 0 ∨ 38 < a then false
  else if 21 ≤ a ∧ a ≤ 29 then decide (chapterIVAppliesFrom ≤ d)
  else if a = 33 ∨ a = 34 then decide (appliesFrom ≤ d) && decide (d < packageApplies)
  else decide (appliesFrom ≤ d)

/-- Art. 38, third paragraph: an article of Chapter IV other than Art. 30 never applies before
    2 February 2023. -/
theorem chapterIV_not_before (a : Nat) (d : Date) (h1 : 21 ≤ a) (h2 : a ≤ 29)
    (h : articleApplies a d = true) : chapterIVAppliesFrom ≤ d := by
  unfold articleApplies at h
  split at h
  · exact absurd h (by decide)
  · split at h
    · exact of_decide_eq_true h
    · rename_i hc
      exact absurd ⟨h1, h2⟩ hc

/-- Art. 38: no article applies before 1 March 2022. -/
theorem nothing_before_application (a : Nat) (d : Date) (hd : d < appliesFrom) :
    articleApplies a d = false := by
  have h1 : d.toDays < appliesFrom.toDays := hd
  have h2 : appliesFrom.toDays < chapterIVAppliesFrom.toDays := by decide
  have n1 : ¬ appliesFrom ≤ d := fun h => by
    have : appliesFrom.toDays ≤ d.toDays := h
    omega
  have n2 : ¬ chapterIVAppliesFrom ≤ d := fun h => by
    have : chapterIVAppliesFrom.toDays ≤ d.toDays := h
    omega
  unfold articleApplies
  split
  · rfl
  · split
    · simp [n2]
    · split <;> simp [n1]

/-- Art. 18(7), inserted by Art. 184(1) of Regulation 2026/2648, applies from
    24 December 2028. -/
def art18_7Applies (d : Date) : Bool := decide (packageApplies ≤ d)

/-! ## Crises (Arts. 2(a), (b), 4) -/

/-- Art. 2(a), (b) and Art. 4(3): the two crisis situations of the Regulation. -/
inductive Crisis where
  /-- Art. 2(a): a public health emergency recognised by the Commission. -/
  | publicHealthEmergency
  /-- Art. 2(b) and Art. 4(3): a major event recognised by the Commission. -/
  | majorEvent
  deriving DecidableEq, Repr

/-- Art. 2(b): the facts of an event relevant to the definition of a major event. -/
structure EventFacts where
  /-- Likely to pose a serious risk to public health in relation to medicinal products. -/
  seriousRisk : Bool
  /-- Number of Member States in which that risk arises. -/
  memberStatesAtRisk : Nat
  /-- A deadly or otherwise serious threat to health of biological, chemical, environmental or
      other origin. -/
  seriousThreat : Bool
  /-- A serious incident that can affect the supply of or demand for medicinal products, or
      their quality, safety or efficacy. -/
  seriousIncident : Bool
  /-- Number of Member States in which the incident may lead to shortages. -/
  memberStatesShortage : Nat
  /-- Urgent coordination at Union level is necessary to ensure a high level of human health
      protection. -/
  urgentCoordination : Bool
  deriving DecidableEq, Repr

/-- Art. 2(b): the event is a major event (see Assumptions on the shortage clause). -/
def isMajorEvent (e : EventFacts) : Bool :=
  e.seriousRisk && decide (1 < e.memberStatesAtRisk) &&
    (e.seriousThreat || (e.seriousIncident && decide (1 < e.memberStatesShortage))) &&
    e.urgentCoordination

/-- Art. 2(b): an event confined to one Member State is never a major event. -/
theorem single_state_not_major (e : EventFacts) (h : e.memberStatesAtRisk ≤ 1) :
    isMajorEvent e = false := by
  have : ¬ 1 < e.memberStatesAtRisk := by omega
  simp [isMajorEvent, this]

/-- Art. 4(3): who raises an actual or imminent major event with the MSSG. -/
inductive Raiser where
  /-- Art. 4(3), first subparagraph: the Agency. -/
  | agency
  /-- Art. 4(3), third subparagraph: the Commission. -/
  | commission
  /-- Art. 4(3), third subparagraph: at least one Member State. -/
  | memberState
  deriving DecidableEq, Repr

/-- Art. 4(3): the procedure for recognising a major event. -/
structure Recognition where
  /-- Who raised the issue of concern with the MSSG. -/
  raisedBy : Raiser
  /-- Art. 4(3), second subparagraph: positive opinion of the MSSG. -/
  mssgPositiveOpinion : Bool
  /-- Art. 4(3), second subparagraph: decision of the Commission to recognise. -/
  commissionDecision : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3), second subparagraph: the major event is recognised by the Commission following a
    positive opinion of the MSSG. -/
def majorEventRecognised (r : Recognition) : Bool :=
  r.mssgPositiveOpinion && r.commissionDecision

/-- Art. 4(3): no recognition without a positive opinion of the MSSG. -/
theorem recognition_requires_opinion (r : Recognition) (h : majorEventRecognised r = true) :
    r.mssgPositiveOpinion = true := by
  simp only [majorEventRecognised, Bool.and_eq_true] at h
  exact h.1

/-- Art. 4(3): the person raising the issue does not affect the recognition. -/
theorem raiser_irrelevant (r : Recognition) (x : Raiser) :
    majorEventRecognised { r with raisedBy := x } = majorEventRecognised r := rfl

/-- Art. 4(4), Art. 6(2), (3) and Art. 8(1): a recognised crisis and the dates delimiting it. -/
structure CrisisPeriod where
  /-- The kind of crisis. -/
  kind : Crisis
  /-- The date of recognition by the Commission. -/
  recognised : Date
  /-- Art. 4(4), second subparagraph (major event) or Art. 6(3) (termination of the recognition
      of the public health emergency): the end, if any. -/
  ended : Option Date
  deriving DecidableEq, Repr

/-- Art. 8(1): the crisis is active on `d` (from recognition until the end, exclusive). -/
def CrisisPeriod.active (c : CrisisPeriod) (d : Date) : Bool :=
  decide (c.recognised ≤ d) &&
    (match c.ended with
     | none => true
     | some e => decide (d < e))

/-- Art. 8(1): no crisis is active before its recognition. -/
theorem active_not_before (c : CrisisPeriod) (d : Date) (h : d < c.recognised) :
    c.active d = false := by
  have h1 : d.toDays < c.recognised.toDays := h
  have n : ¬ c.recognised ≤ d := fun h2 => by
    have : c.recognised.toDays ≤ d.toDays := h2
    omega
  simp [CrisisPeriod.active, n]

/-- Art. 4(4): once ended, a crisis is no longer active. -/
theorem active_not_after (c : CrisisPeriod) (e d : Date) (he : c.ended = some e) (h : e ≤ d) :
    c.active d = false := by
  have h1 : e.toDays ≤ d.toDays := h
  have n : ¬ d < e := fun h2 => by
    have : d.toDays < e.toDays := h2
    omega
  simp [CrisisPeriod.active, he, n]

/-- Art. 4(5): the expected impact of a recognised crisis. -/
structure Impact where
  /-- Art. 4(5)(a): it may affect the quality, safety or efficacy of medicinal products. -/
  qualitySafetyEfficacy : Bool
  /-- Art. 4(5)(b): the number of Member States in which it may lead to shortages. -/
  shortageMemberStates : Nat
  deriving DecidableEq, Repr

/-- Art. 4(5): the articles of Chapter II applying following recognition. -/
def applicableArticles (i : Impact) : List Nat :=
  (if i.qualitySafetyEfficacy then [5] else []) ++
    (if 1 < i.shortageMemberStates then [6, 7, 8, 9, 10, 11, 12] else [])

/-- Art. 4(5)(b): shortages confined to one Member State do not trigger Arts. 6 to 12. -/
theorem no_lists_single_state (i : Impact) (h : i.shortageMemberStates ≤ 1) :
    (applicableArticles i).contains 6 = false := by
  have : ¬ 1 < i.shortageMemberStates := by omega
  cases hq : i.qualitySafetyEfficacy <;> simp [applicableArticles, hq, this]

/-! ## Steering groups and the ETF (Arts. 3, 15, 21, 31) -/

/-- Arts. 3(1), 15(1) and 21(1): the bodies established within the Agency. -/
inductive Body where
  /-- Art. 3(1): Executive Steering Group on Shortages and Safety of Medicinal Products. -/
  | mssg
  /-- Art. 21(1): Executive Steering Group on Shortages of Medical Devices. -/
  | mdssg
  /-- Art. 15(1): Emergency Task Force. -/
  | etf
  deriving DecidableEq, Repr

/-- Arts. 3(3), 15(3) and 21(3): who holds a chair. -/
inductive Seat where
  /-- The representative of the Agency. -/
  | agency
  /-- A Member State representative elected by and from among the Member State
      representatives. -/
  | electedMemberState
  /-- The chair or vice-chair of the CHMP. -/
  | chmpChairOrVice
  deriving DecidableEq, Repr

/-- Art. 3(3), first subparagraph, Art. 15(3), last subparagraph, and Art. 21(3), first
    subparagraph: the chair and co-chair of each body. -/
def chairs : Body → List Seat
  | .mssg => [.agency, .electedMemberState]
  | .mdssg => [.agency, .electedMemberState]
  | .etf => [.agency, .chmpChairOrVice]

/-- Arts. 3(3), 15(3) and 21(3): the Agency representative chairs or co-chairs every body. -/
theorem agency_always_chairs (b : Body) : (chairs b).contains .agency = true := by
  cases b <;> decide

/-- Art. 3(2) and Art. 21(2), first subparagraph: the number of members of the MSSG or the
    MDSSG with `n` Member States (one each for the Agency and the Commission, one per Member
    State). -/
def steeringGroupMembers (n : Nat) : Nat := n + 2

/-- Art. 3(2) and Art. 21(2): with 27 Member States, 29 members. -/
theorem steeringGroupMembers_27 : steeringGroupMembers 27 = 29 := rfl

/-- Arts. 3(1), 21(1) and 15(2): the tasks (by article) of each body. -/
def tasks : Body → List Nat
  | .mssg => [4, 5, 6, 7, 8]
  | .mdssg => [22, 23, 24]
  | .etf => [15, 16, 18]

/-- Art. 3(1), third subparagraph, and Art. 21(1), third subparagraph: besides its regular
    meetings, the body must meet in the situations listed (preparation for or during a public
    health emergency; for the MSSG also an issue of concern raised or a major event recognised).
    The ETF is convened in preparation for and during public health emergencies
    (Art. 15(1)). -/
def meetingTrigger (b : Body) (pheContext issueRaised majorEvent : Bool) : Bool :=
  match b with
  | .mssg => pheContext || issueRaised || majorEvent
  | .mdssg => pheContext
  | .etf => pheContext

/-- Art. 21(1): a major event alone does not convene the MDSSG. -/
theorem mdssg_not_major_event : meetingTrigger .mdssg false false true = false := rfl

/-- Arts. 3(5), 15(6) and 21(4): rules of procedure enter into force once the body has received
    favourable opinions from the Commission and the Management Board of the Agency. -/
def rulesInForce (commissionFavourable managementBoardFavourable : Bool) : Bool :=
  commissionFavourable && managementBoardFavourable

/-- Art. 31(3): joint MSSG and MDSSG meetings with the agreement of the respective chairs or
    co-chairs. -/
def jointMeetingAllowed (mssgChairsAgree mdssgChairsAgree : Bool) : Bool :=
  mssgChairsAgree && mdssgChairsAgree

/-- Art. 32(6): a member or observer whose declared interest the Agency has decided to be a
    conflict of interest takes no part in the item concerned. -/
def mayTakePart (conflictDecided : Bool) : Bool := !conflictDecided

/-- Art. 32(3): a declaration of interests made on `last` is still current on `d` (annual
    update, see Assumptions). -/
def declarationCurrent (last d : Date) : Bool := decide (d ≤ last.addMonths 12)

/-! ## Critical lists (Arts. 6, 22) -/

/-- Arts. 6 and 22: the lists adopted by the steering groups. -/
inductive CriticalList where
  /-- Art. 6(1): main therapeutic groups for emergency care, surgery and intensive care. -/
  | therapeuticGroups
  /-- Art. 6(2): major event critical medicines list. -/
  | majorEventMedicines
  /-- Art. 6(3): public health emergency critical medicines list. -/
  | pheMedicines
  /-- Art. 22(1): public health emergency critical devices list. -/
  | pheDevices
  deriving DecidableEq, Repr

/-- Arts. 6(2), (3) and 22(1): the body adopting each list. -/
def adoptedBy : CriticalList → Body
  | .pheDevices => .mdssg
  | _ => .mssg

/-- Arts. 6(2), (3) and 22(1), with Art. 38: the lists adopted immediately following the
    recognition of a crisis on `d`. The devices list exists only for public health emergencies,
    and only once Chapter IV applies. -/
def listsAdopted (c : Crisis) (d : Date) : List CriticalList :=
  match c with
  | .majorEvent => [.majorEventMedicines]
  | .publicHealthEmergency =>
      if articleApplies 22 d then [.pheMedicines, .pheDevices] else [.pheMedicines]

/-- Art. 22(1): a major event never leads to a critical devices list. -/
theorem devices_list_only_phe (c : Crisis) (d : Date)
    (h : (listsAdopted c d).contains .pheDevices = true) : c = .publicHealthEmergency := by
  cases c with
  | publicHealthEmergency => rfl
  | majorEvent =>
    have e : listsAdopted .majorEvent d = [.majorEventMedicines] := rfl
    rw [e] at h
    exact absurd h (by decide)

/-- Art. 6(1): the list of main therapeutic groups, last updated on `last`, is overdue on `d`
    (no update within twelve months, see Assumptions). -/
def therapeuticGroupsOverdue (last d : Date) : Bool := decide (last.addMonths 12 < d)

/-- Art. 6(6): the items of the public webpage on actual shortages. -/
inductive PageItem where
  /-- Point (a): name and common name. -/
  | name
  /-- Point (b): therapeutic indications. -/
  | indications
  /-- Point (c): reason for the shortage. -/
  | reason
  /-- Point (d): start and end dates. -/
  | dates
  /-- Point (e): Member States affected. -/
  | memberStates
  /-- Point (f): other relevant information, including alternatives. -/
  | otherInformation
  /-- Second subparagraph: references to national registries. -/
  | nationalRegistries
  deriving DecidableEq, Repr

/-- Art. 6(6): every item the webpage must provide. -/
def requiredPageItems : List PageItem :=
  [.name, .indications, .reason, .dates, .memberStates, .otherInformation, .nationalRegistries]

/-- Art. 6(6), first subparagraph: the webpage covers a shortage of a listed product which the
    Agency has assessed and on which it has given recommendations. -/
def pageRequired (onList assessed recommended : Bool) : Bool := onList && assessed && recommended

/-- Art. 6(6): the webpage provides all the required items. -/
def pageCompliant (items : List PageItem) : Bool := requiredPageItems.all (items.contains ·)

/-! ## Shortages (Art. 2(h)) -/

/-- Art. 2(f) to (h): supply and demand of a product in a Member State. -/
structure Market where
  /-- Art. 2(h): the medicinal product is authorised and placed on the market in the Member
      State, or the device is CE-marked. -/
  authorisedOrCEMarked : Bool
  /-- Art. 2(f): supply, in units. -/
  supply : Nat
  /-- Art. 2(g): demand, in units. -/
  demand : Nat
  deriving DecidableEq, Repr

/-- Art. 2(h): a shortage is a situation in which supply does not meet demand at national level,
    whatever the cause. -/
def isShortage (m : Market) : Bool := m.authorisedOrCEMarked && decide (m.supply < m.demand)

/-- Art. 2(h): a fall in supply never ends a shortage. -/
theorem shortage_supply_antitone (m : Market) (s : Nat) (hs : s ≤ m.supply)
    (h : isShortage m = true) : isShortage { m with supply := s } = true := by
  simp only [isShortage, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-! ## Information from marketing authorisation holders (Arts. 9, 10, 13) -/

/-- Art. 9(3): minimum content of the information from marketing authorisation holders. -/
inductive MedInfo where
  /-- Point (a): name of the holder. -/
  | holderName
  /-- Point (b): name of the product. -/
  | productName
  /-- Point (c): active manufacturing sites for finished products and active substances. -/
  | manufacturingSites
  /-- Point (d): Member States of validity and marketing status. -/
  | marketingStatus
  /-- Point (e): details of the shortage (dates, cause). -/
  | shortageDetails
  /-- Point (f): sales and market share data. -/
  | salesAndShare
  /-- Point (g): available stocks. -/
  | stocks
  /-- Point (h): forecast of supply. -/
  | supplyForecast
  /-- Point (i): demand forecasts. -/
  | demandForecast
  /-- Point (j): available alternatives. -/
  | alternatives
  /-- Point (k): shortage prevention and mitigation plans. -/
  | preventionPlan
  deriving DecidableEq, Repr

/-- Art. 9(3): the minimum items, points (a) to (k). -/
def medInfoMinimum : List MedInfo :=
  [.holderName, .productName, .manufacturingSites, .marketingStatus, .shortageDetails,
   .salesAndShare, .stocks, .supplyForecast, .demandForecast, .alternatives, .preventionPlan]

/-- Art. 9(3): eleven items. -/
theorem medInfoMinimum_length : medInfoMinimum.length = 11 := rfl

/-- Art. 9(3): a submission contains at least the minimum items. -/
def medInfoComplete (s : List MedInfo) : Bool := medInfoMinimum.all (s.contains ·)

/-- Art. 9(2)(c) and Art. 10(2): the Agency may request information from a marketing
    authorisation holder during a recognised crisis, for a product on the critical medicines
    lists, where the information is not available in the ESMP. -/
def mahRequestAllowed (crisisActive onCriticalList inESMP : Bool) : Bool :=
  crisisActive && onCriticalList && !inESMP

/-- Art. 10(2): no request outside a recognised crisis. -/
theorem no_request_outside_crisis (l e : Bool) : mahRequestAllowed false l e = false := rfl

/-- Arts. 9(2)(c), 10(2), 25(2)(c) and 26(1): a request with a deadline set by the Agency. -/
structure InfoRequest where
  /-- Date of the request. -/
  sent : Date
  /-- Deadline set by the Agency. -/
  deadline : Date
  deriving DecidableEq, Repr

/-- Arts. 10(2), (3) and 26(1), (2): the answer of the holder or of the device operator. -/
structure InfoResponse where
  /-- Date of submission, if any. -/
  submitted : Option Date
  /-- Whether the failure or delay has been justified. -/
  justified : Bool
  deriving DecidableEq, Repr

/-- Arts. 10(2) and 26(1): the information was submitted by the deadline set by the Agency. -/
def metDeadline (r : InfoRequest) (s : InfoResponse) : Bool :=
  match s.submitted with
  | some x => decide (x ≤ r.deadline)
  | none => false

/-- Arts. 10(2), (3) and 26(1), (2): the status of a response. -/
inductive ResponseStatus where
  /-- Submitted by the deadline. -/
  | onTime
  /-- Late or missing, with the justification required by Art. 10(3) or 26(2). -/
  | lateJustified
  /-- Late or missing without justification. -/
  | breach
  deriving DecidableEq, Repr

/-- Arts. 10(2), (3) and 26(1), (2): the status of a response to a request. -/
def responseStatus (r : InfoRequest) (s : InfoResponse) : ResponseStatus :=
  if metDeadline r s then .onTime else if s.justified then .lateJustified else .breach

/-- Art. 10(3): a justification does not make a late or missing submission timely. -/
theorem justification_does_not_cure (r : InfoRequest) (s : InfoResponse)
    (h : metDeadline r s = false) : responseStatus r s ≠ .onTime := by
  unfold responseStatus
  rw [h]
  cases s.justified <;> decide

/-- Arts. 10(2) and 26(1): a later deadline never turns a timely submission into a late one. -/
theorem metDeadline_mono (r r' : InfoRequest) (s : InfoResponse)
    (hd : r.deadline ≤ r'.deadline) (h : metDeadline r s = true) : metDeadline r' s = true := by
  unfold metDeadline at *
  cases hs : s.submitted with
  | none => simp [hs] at h
  | some x =>
    simp only [hs, decide_eq_true_eq] at h ⊢
    have h1 : x.toDays ≤ r.deadline.toDays := h
    have h2 : r.deadline.toDays ≤ r'.deadline.toDays := hd
    show x.toDays ≤ r'.deadline.toDays
    omega

/-- Art. 10(1): the single point of contact was provided by 2 September 2022. -/
def spocTimely (submitted : Date) : Bool := decide (submitted ≤ spocDeadline)

/-- Art. 4(2), first subparagraph: the channels through which national competent authorities
    report to the Agency. -/
inductive Channel where
  /-- The single points of contact of the working party of Art. 3(6). -/
  | singlePointOfContact
  /-- The ESMP of Art. 13, once fully functional. -/
  | esmp
  deriving DecidableEq, Repr

/-- Art. 4(2), first subparagraph: the available channels. -/
def ncaChannels (esmpFullyFunctional : Bool) : List Channel :=
  if esmpFullyFunctional then [.singlePointOfContact, .esmp] else [.singlePointOfContact]

/-- Art. 13(6)(h): the ESMP was due to be fully operational on `d`. -/
def esmpDue (d : Date) : Bool := decide (esmpDeadline ≤ d)

/-- Art. 13(3)(a) and (4)(a)(i): a marketing authorisation holder must report through the ESMP:
    during a crisis for products on the critical medicines lists, and for preparedness the
    information of Art. 13(4) of Regulation 726/2004 for centrally authorised products. -/
def mahUsesESMP (crisisActive onCriticalList centrallyAuthorised : Bool) : Bool :=
  (crisisActive && onCriticalList) || centrallyAuthorised

/-- Art. 127(5) of Regulation 2026/2648: the framework governing a shortage. -/
inductive Framework where
  /-- Regulation 2022/123 (recognised public health emergency or major event). -/
  | reg2022_123
  /-- Arts. 120 to 132 of Regulation 2026/2648 (critical shortage of Union concern). -/
  | unionConcernShortage
  /-- Neither: national monitoring only. -/
  | nationalOnly
  deriving DecidableEq, Repr

/-- Art. 127(5) of Regulation 2026/2648 (from 24 June 2027, its Art. 187(c)): where a public
    health emergency or a major event is recognised, Regulation 2022/123 prevails. -/
def governingFramework (d : Date) (crisisActive unionConcern : Bool) : Framework :=
  if crisisActive then .reg2022_123
  else if unionConcern && decide (shortageRulesApply ≤ d) then .unionConcernShortage
  else .nationalOnly

/-- Art. 127(5) of Regulation 2026/2648: during a recognised crisis this Regulation governs. -/
theorem crisis_prevails (d : Date) (u : Bool) : governingFramework d true u = .reg2022_123 := rfl

/-- Art. 187(c) of Regulation 2026/2648: no critical shortage of Union concern before
    24 June 2027. -/
theorem no_union_concern_before (d : Date) (c u : Bool) (h : d < shortageRulesApply) :
    governingFramework d c u ≠ .unionConcernShortage := by
  have h1 : d.toDays < shortageRulesApply.toDays := h
  have n : ¬ shortageRulesApply ≤ d := fun h2 => by
    have : shortageRulesApply.toDays ≤ d.toDays := h2
    omega
  unfold governingFramework
  cases c <;> cases u <;> simp [n]

/-! ## The ETF (Arts. 15 to 18) -/

/-- Art. 16(2): the advice is given within 20 days. -/
def adviceDays : Nat := 20

/-- Art. 16(2): the advice is free of charge (fee in cents). -/
def adviceFee : Nat := 0

/-- Art. 16(1), (2): the day number of the last day for the ETF advice, counted from the
    submission of a complete set of information under Regulation 1182/71. -/
def adviceDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.days adviceDays)

/-- Art. 16(2): the advice is never due earlier than 20 days after the complete submission. -/
theorem advice_after_twenty (hol : List Date) (complete : Date) :
    complete.toDays + 20 ≤ adviceDeadline hol complete :=
  days_le_periodEnd hol complete adviceDays

/-- Art. 16(2): a later complete submission never gives an earlier deadline. -/
theorem adviceDeadline_mono {a b : Date} (h : a ≤ b) (hol : List Date) :
    adviceDeadline hol a ≤ adviceDeadline hol b :=
  periodEnd_days_mono h hol adviceDays

/-- Art. 16(1): the accelerated scientific advice of the ETF is available during a public health
    emergency only. -/
def acceleratedAdviceAvailable (c : Crisis) (active : Bool) : Bool :=
  active && c == .publicHealthEmergency

/-- Art. 17(1)(b): the timeline set by the Agency for the summary of results (a day number) is
    shorter than that of Art. 37(4) of Regulation 536/2014 for the same trial. -/
def summaryTimelineValid (hol : List Date) (endAll : Date) (paediatric : Bool)
    (agencyDeadline : Nat) : Bool :=
  decide (agencyDeadline < ClinicalTrials.resultsDeadline hol endAll paediatric)

/-- Art. 17(2)(b): target for publishing the European Public Assessment Report, where possible
    within seven days of the marketing authorisation. -/
def eparTarget (hol : List Date) (ma : Date) : Nat := periodEnd hol ma (.days 7)

/-- Art. 17(2)(c): target for publishing the clinical data, where possible within two months of
    the marketing authorisation. -/
def clinicalDataTarget (hol : List Date) (ma : Date) : Nat := periodEnd hol ma (.months 2)

/-- Art. 18(3): who may ask the ETF for recommendations. -/
inductive Requester where
  /-- One or more Member States. -/
  | memberStates (n : Nat)
  /-- The Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 18(3): a valid request comes from at least one Member State or from the Commission. -/
def validRequest : Requester → Bool
  | .memberStates n => decide (1 ≤ n)
  | .commission => true

/-- Art. 18(3) and (7): the procedure followed for a product. -/
inductive Art18Procedure where
  /-- Art. 18(3), (4): ETF recommendation and CHMP opinion on compassionate use or on the use of
      an unauthorised product. -/
  | recommendation
  /-- Art. 18(7) and Art. 39(2) of Regulation 2026/2648: temporary emergency marketing
      authorisation. -/
  | temporaryEmergencyMA
  deriving DecidableEq, Repr

/-- Art. 18(7) (from 24 December 2028): where an application for a temporary emergency
    marketing authorisation exists, that procedure prevails. -/
def art18Procedure (d : Date) (temaApplication : Bool) : Art18Procedure :=
  if temaApplication && art18_7Applies d then .temporaryEmergencyMA else .recommendation

/-! ## Medical devices (Arts. 25, 26) -/

/-- Art. 25(3): minimum content of the information on medical devices. -/
inductive DevInfo where
  /-- Point (a): manufacturer and, if applicable, authorised representative. -/
  | manufacturerName
  /-- Point (b): identification, intended purpose and characteristics. -/
  | identification
  /-- Point (c): notified body and certificates, if applicable. -/
  | notifiedBodyCertificate
  /-- Point (d): details of the shortage. -/
  | shortageDetails
  /-- Point (e): sales and market share data. -/
  | salesAndShare
  /-- Point (f): available stocks. -/
  | stocks
  /-- Point (g): forecast of supply. -/
  | supplyForecast
  /-- Point (h): quantities delivered and projected deliveries. -/
  | deliveries
  /-- Point (i): demand forecasts. -/
  | demandForecast
  /-- Point (j): shortage prevention and mitigation plans. -/
  | mitigationPlan
  /-- Point (k): notified body capacity. -/
  | notifiedBodyCapacity
  /-- Point (l): number of applications received by notified bodies. -/
  | notifiedBodyApplications
  /-- Point (m): status of ongoing conformity assessments. -/
  | assessmentStatus
  deriving DecidableEq, Repr

/-- Art. 25(3): the facts determining the conditional items. -/
structure DeviceFacts where
  /-- A notified body is involved in the conformity assessment (points (c), (k), (l)). -/
  notifiedBody : Bool
  /-- A conformity assessment is ongoing (point (m)). -/
  assessmentOngoing : Bool
  deriving DecidableEq, Repr

/-- Art. 25(3): the items required for a device (see Assumptions). -/
def devInfoRequired (f : DeviceFacts) : List DevInfo :=
  [.manufacturerName, .identification, .shortageDetails, .salesAndShare, .stocks,
   .supplyForecast, .deliveries, .demandForecast, .mitigationPlan] ++
  (if f.notifiedBody then [.notifiedBodyCertificate, .notifiedBodyCapacity,
    .notifiedBodyApplications] else []) ++
  (if f.notifiedBody && f.assessmentOngoing then [.assessmentStatus] else [])

/-- Art. 25(3): between nine and thirteen items are required. -/
theorem devInfoRequired_length (f : DeviceFacts) :
    9 ≤ (devInfoRequired f).length ∧ (devInfoRequired f).length ≤ 13 := by
  cases f with
  | mk n a => cases n <;> cases a <;> decide

/-- Art. 25(3): a submission contains at least the required items. -/
def devInfoComplete (f : DeviceFacts) (s : List DevInfo) : Bool :=
  (devInfoRequired f).all (s.contains ·)

/-- Art. 25(2)(c), Art. 26(1) and Art. 38: the Agency may request information on a device during
    a public health emergency, for a device on the critical devices list, once Chapter IV
    applies. -/
def deviceRequestAllowed (c : Crisis) (active onList : Bool) (d : Date) : Bool :=
  active && c == .publicHealthEmergency && onList && articleApplies 26 d

/-- Art. 26(1): no request on devices during a major event. -/
theorem no_device_request_major_event (a l : Bool) (d : Date) :
    deviceRequestAllowed .majorEvent a l d = false := by
  cases a <;> rfl

/-- Arts. 26(1) and (6): the operator providing the information. -/
inductive DeviceActor where
  /-- The manufacturer. -/
  | manufacturer
  /-- The authorised representative. -/
  | authorisedRepresentative
  /-- The importer, if appropriate. -/
  | importer
  deriving DecidableEq, Repr

/-- Art. 26(6): for a manufacturer established outside the Union, the authorised
    representative, or otherwise the importer (see Assumptions), provides the information. -/
def deviceInfoProvider (manufacturerInUnion hasAuthorisedRep : Bool) : DeviceActor :=
  if manufacturerInUnion then .manufacturer
  else if hasAuthorisedRep then .authorisedRepresentative
  else .importer

/-- Art. 26(6): a manufacturer outside the Union never provides the information itself. -/
theorem non_union_manufacturer_never_provides (r : Bool) :
    deviceInfoProvider false r ≠ .manufacturer := by
  cases r <;> decide

/-- Art. 25(3), second subparagraph: a conformity assessment in a notified body's queue. -/
structure Assessment where
  /-- Identifier of the device. -/
  id : Nat
  /-- The device is on the public health emergency critical devices list. -/
  critical : Bool
  deriving DecidableEq, Repr

/-- Art. 25(3), second subparagraph: the queue is prioritised when no listed device comes after
    an unlisted one. -/
def prioritised (q : List Assessment) : Bool :=
  (q.dropWhile (·.critical)).all (fun a => !a.critical)

/-- Art. 25(3), second subparagraph: the queue reordered with listed devices first. -/
def prioritise (q : List Assessment) : List Assessment :=
  q.filter (·.critical) ++ q.filter (fun a => !a.critical)

/-- Helper for Art. 25(3): dropping the listed prefix removes the listed devices placed first. -/
theorem dropWhile_filter_append (l m : List Assessment) :
    (l.filter (·.critical) ++ m).dropWhile (·.critical) = m.dropWhile (·.critical) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    cases h : a.critical
    · simp [h, ih]
    · simp [h, ih]

/-- Helper for Art. 25(3): the unlisted part contains no listed device. -/
theorem all_filter_not (l : List Assessment) :
    (l.filter (fun a => !a.critical)).all (fun a => !a.critical) = true := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    cases h : a.critical <;> simp [h] at ih ⊢ <;> simpa using ih

/-- Helper for Art. 25(3): a list without listed devices is left unchanged by `dropWhile`. -/
theorem dropWhile_of_all_not (m : List Assessment)
    (h : m.all (fun a => !a.critical) = true) : m.dropWhile (·.critical) = m := by
  cases m with
  | nil => rfl
  | cons a m =>
    have ha : a.critical = false := by
      simp only [List.all_cons, Bool.and_eq_true, Bool.not_eq_true'] at h
      exact h.1
    simp [ha]

/-- Art. 25(3), second subparagraph: the reordered queue is prioritised. -/
theorem prioritise_prioritised (q : List Assessment) : prioritised (prioritise q) = true := by
  unfold prioritised prioritise
  rw [dropWhile_filter_append, dropWhile_of_all_not _ (all_filter_not q)]
  exact all_filter_not q

/-! ## Non-vacuity -/

/-- Non-vacuity of Arts. 4(3), 6(2), 9(2)(c) and 10(2): a major event recognised by the
    Commission on a positive MSSG opinion, its critical medicines list, and a request on a listed
    product answered by the holder on time. -/
theorem witness :
    majorEventRecognised ⟨.memberState, true, true⟩ = true ∧
    mahRequestAllowed true true false = true ∧
    responseStatus ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩⟩ ⟨some ⟨2026, 3, 9⟩, false⟩ = .onTime ∧
    listsAdopted .majorEvent ⟨2026, 3, 1⟩ = [.majorEventMedicines] := by
  decide

end EuLaw.Health.EMAMandate
