import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology
import EuLawLean.Transport.PortServices

/-!
# Regulation (EU) 2019/1239: European Maritime Single Window environment

Source: Regulation (EU) 2019/1239 of the European Parliament and of the Council of 20 June 2019
establishing a European Maritime Single Window environment and repealing Directive 2010/65/EU,
OJ L 198, 25.7.2019, p. 64, ELI <http://data.europa.eu/eli/reg/2019/1239/oj>, CELEX 32019R1239.

Version used: the consolidated text 02019R1239-20250815, retrieved from CELLAR, which includes
Commission Delegated Regulation (EU) 2023/205 of 7 November 2022 (OJ L 33, 3.2.2023, p. 24),
which replaced the Annex. CELLAR records no other amending act and no corrigendum. The Appendix
to the Annex (the ship pre-arrival security form of point A5) is not reproduced in the
consolidated text served and is not modelled. Pending proposals were not checked against their
text; none is modelled.

Case law (operative part read on CELLAR): CELLAR links one judgment to this Regulation,
C-817/19 Ligue des droits humains (21 June 2022). Paragraph 9 recalls that Art. 25 repeals
Directive 2010/65 from 15 August 2025. Point 1 of the operative part holds that the GDPR applies
to the processing of personal data envisaged by national legislation transposing, among others,
Directive 2010/65, the predecessor of this Regulation; Art. 10(1) of this Regulation now says so
expressly. The judgment does not interpret this Regulation and nothing here depends on it.

Reuse: the twentieth-day rule of `Institutions.OfficialJournal.entryIntoForce`, the advisory
procedure of `Institutions.Comitology` (Art. 24(2)) and the port service categories of
`Transport.PortServices` (Art. 2(15)).

## Checked figures and rules

* Art. 1: EMSWe for reporting obligations of ships arriving at, staying in and departing from a
  Union port. Art. 2(2): a ship is a seagoing vessel or craft subject to a reporting obligation
  listed in the Annex; Art. 2(5): reporting obligations are those of the Union and international
  acts listed in the Annex and of the national legislation referred to in it; Art. 2(6): port
  call in a maritime port in a Member State; Art. 2(15): provider of port services, by reference
  to the categories of Art. 1(2) of Regulation 2017/352.
* Art. 3(2): Member States notify national reporting obligations by 15 February 2020.
  Art. 3(3): first delegated act by 15 August 2021; Commission decision on a Member State request
  within three months, justified; a refusal is substantiated.
* Art. 4(2): no new national reporting obligation unless approved, incorporated in the data set
  and applied in the harmonised reporting interfaces. Art. 4(3): amendments to the data set only
  once a year, except in duly justified cases. Art. 4(4): in exceptional circumstances
  additional data elements for less than three months, plus up to two further periods of three
  months; request to include them no later than one month before the end of the last period;
  continuation until the Commission decides and, if positive, until implementation.
* Art. 5(1): one maritime National Single Window per Member State, information provided once;
  joint windows allowed. Art. 5(2): exemption for Member States without maritime ports.
  Art. 5(3): HRIM compatibility, GUI common functionalities, timely integration, connection with
  the authorities, helpdesk during the first 12 months from 15 August 2025, support website,
  staff training. Art. 5(5): subset of data elements made available, separately, by declarants to
  providers of port services. Art. 5(6): acceptance of submissions limited to the required
  elements and of submissions with additional EMSWe elements. Art. 5(7): storage only as long as
  necessary, then immediate deletion. Art. 5(8): publication of estimated and actual times except
  for sensitive cargo posing a threat to security. Art. 5(9): uniform internet address.
* Art. 6(1), (4): first implementing acts by 15 August 2021. Art. 6(2): HRIM developed by
  15 August 2022.
* Art. 7(1): data service providers complying with the HRIM must be allowed; Art. 7(2): other
  voluntary channels may be allowed; Art. 7(3): alternative means on temporary failure.
* Art. 8(1): information requested only once per port call, without prejudice to Art. 11(1) and
  unless Union law requires otherwise. Art. 8(2), Art. 14: ship identification, particulars and
  exemptions recorded in the EMSWe ship database for subsequent port calls. Art. 8(3): departure
  data reused at arrival at the next Union port if no call outside the Union, except customs
  information unless Regulation 952/2013 allows it. Art. 8(4): via SafeSeaNet.
* Art. 11(2): the Entry Summary Declaration information made available to the window, effective
  under Art. 26(3).
* Art. 12(3): registration in the EMSWe user registry counts as registration in all Member
  States, within the access rights each grants.
* Art. 13(1): common addressing service only once the HRIM is fully implemented; Art. 13(2):
  first implementing act by 15 August 2024.
* Art. 15: common location database (location codes and port facility codes as in GISIS).
  Art. 16: common hazmat database used as reference and verification tool. Art. 17(1): ship
  sanitation database, no personal data on ill persons stored.
* Art. 19: Multi-annual Implementation Plan revised yearly, covering the following 18 months;
  plan for the common addressing service by 15 August 2024.
* Art. 22: annual Member State report with three indicators; Commission review by
  15 August 2027.
* Art. 23(2): delegation for four years from 14 August 2019, tacitly extended for periods of the
  same length; report nine months and opposition three months before the end of each period.
  Art. 23(6): objection period of two months, extendable by two.
* Art. 24(2): every implementing act of this Regulation follows the advisory procedure (Art. 4 of
  Regulation 182/2011).
* Art. 25: Directive 2010/65/EU repealed from 15 August 2025. Art. 26(1): published 25 July 2019,
  in force 14 August 2019; Art. 26(2): applies from 15 August 2025; Art. 26(3): customs (Annex,
  point A7) and Art. 11(2) functionalities effective when the UCC electronic systems are
  operational.
* Annex, as replaced by Delegated Regulation 2023/205: Part A, nineteen Union reporting
  obligations (A1 to A10, with A4.1, A4.2, A6.1, A6.2 and A7.1 to A7.8); Part B, FAL 1 to FAL 7
  and the Maritime Declaration of Health; Part C, national obligations (no entry in the text).

## Assumptions

1. Art. 4(4): the initial period of "less than three months" is taken at its maximum, so the
   periods end (exclusive) three, six and nine months after the start; the further periods are
   counted from that end, not from an earlier actual end.
2. Art. 4(4): "until a decision by the Commission has been taken" and "until the amended EMSWe
   data set has been implemented" are read as exclusive of the decision and implementation days.
3. Art. 4(3): "only once a year" is read as at least twelve months between two amendments, not
   once per calendar year.
4. Art. 5(3)(d): "the first 12 months from 15 August 2025" end on 14 August 2026.
5. Art. 5(6): the window must accept a submission that contains every element the Member State
   requires and only elements of the EMSWe data set; the text does not oblige it to accept
   elements outside the data set (Art. 4(2) bars new national requirements outside it).
6. Art. 23(2): each four-year period ends on the same calendar day four years later
   (14 August 2023 for the first); a delegated act may enter into force on the day after the
   objection period ends.
7. Art. 26(3): customs functionalities whose UCC systems were operational before 15 August 2025
   become effective on 15 August 2025, not earlier.
8. Art. 23(2): the report nine months before the end is read as due for every period of tacit
   extension, not only the first four-year period.
9. Art. 4(4): "the last three-month period" is read as the last period actually allowed, so
   with no further period the inclusion request is due one month before the end of the initial
   period.
10. Qualitative duties (helpdesk, training, connections, confidentiality, responsibility of the
   declarant) are Boolean inputs.
-/

namespace EuLaw.Transport.MaritimeSingleWindow

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)
open EuLaw.Transport.PortServices (ServiceCategory)

/-! ## Dates (Arts. 3, 5, 6, 13, 19, 22, 23, 25, 26) -/

/-- Art. 26(1): publication in OJ L 198 of 25 July 2019. -/
def published : Date := ⟨2019, 7, 25⟩

/-- Art. 26(1): entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date := entryIntoForce published none

/-- Art. 26(1): the Regulation entered into force on 14 August 2019. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2019, 8, 14⟩ := by decide

/-- Art. 26(2): the Regulation applies from 15 August 2025. -/
def applicationDate : Date := ⟨2025, 8, 15⟩

/-- Art. 3(2): Member States notify national reporting obligations by 15 February 2020. -/
def nationalNotificationDeadline : Date := ⟨2020, 2, 15⟩

/-- Arts. 3(3), 5(10), 6(1), 6(4), 11(3), 12(4), 14(4), 15(4) and 16(6): the first delegated
    and implementing acts are adopted by 15 August 2021. -/
def firstActsDeadline : Date := ⟨2021, 8, 15⟩

/-- Art. 6(2): the Commission develops the harmonised reporting interface module by
    15 August 2022. -/
def hrimDevelopmentDeadline : Date := ⟨2022, 8, 15⟩

/-- Art. 13(2) and Art. 19(b): the common addressing service implementing act and plan by
    15 August 2024. -/
def addressingDeadline : Date := ⟨2024, 8, 15⟩

/-- Art. 22, third subparagraph: Commission review and assessment report by 15 August 2027. -/
def reviewDeadline : Date := ⟨2027, 8, 15⟩

/-- Art. 3(2) to Art. 22: the statutory dates are in chronological order. -/
theorem dates_ordered :
    entryIntoForceDate < nationalNotificationDeadline ∧
    nationalNotificationDeadline < firstActsDeadline ∧
    firstActsDeadline < hrimDevelopmentDeadline ∧
    hrimDevelopmentDeadline < addressingDeadline ∧
    addressingDeadline < applicationDate ∧
    applicationDate < reviewDeadline := by decide

/-- Art. 25: Directive 2010/65/EU still applies on day `d` only before 15 August 2025. -/
def dir2010_65Applies (d : Date) : Bool := decide (d < applicationDate)

/-- Art. 26(2): this Regulation applies on day `d`. -/
def regulationApplies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Arts. 25 and 26(2): on every day exactly one of Directive 2010/65 and this Regulation
    applies; there is neither gap nor overlap. -/
theorem repeal_seamless (d : Date) : dir2010_65Applies d = !regulationApplies d := by
  unfold dir2010_65Applies regulationApplies
  by_cases h : d < applicationDate
  · have h' : ¬ applicationDate ≤ d := by
      show ¬ applicationDate.toDays ≤ d.toDays
      have : d.toDays < applicationDate.toDays := h
      omega
    simp [h, h']
  · have h' : applicationDate ≤ d := by
      show applicationDate.toDays ≤ d.toDays
      have : ¬ d.toDays < applicationDate.toDays := h
      omega
    simp [h, h']

/-- Art. 25, second paragraph: a reference to Directive 2010/65/EU is construed as a reference to
    this Regulation. -/
def construeReference (celex : String) : String :=
  if celex == "32010L0065" then "32019R1239" else celex

/-! ## Annex: reporting obligations -/

/-- Annex: the three parts of the list of reporting obligations. -/
inductive Part where
  /-- Annex, Part A: legal acts of the Union. -/
  | unionActs
  /-- Annex, Part B: FAL documents and international legal instruments. -/
  | international
  /-- Annex, Part C: national legislation and requirements. -/
  | national
  deriving DecidableEq, Repr

/-- Annex, as replaced by Delegated Regulation 2023/205: the reporting obligations. -/
inductive Obligation where
  /-- Annex, A1: notification for ships arriving and departing, Art. 4(1) Directive 2002/59. -/
  | portNotification
  /-- Annex, A2: border checks on persons, Art. 19 Regulation 2016/399. -/
  | borderChecks
  /-- Annex, A3: dangerous or polluting goods, Art. 13 Directive 2002/59. -/
  | dangerousGoods
  /-- Annex, A4.1: advance waste notification, Art. 6(1) Directive 2019/883. -/
  | wasteNotification
  /-- Annex, A4.2: waste delivery receipt, Art. 7(3) Directive 2019/883. -/
  | wasteReceipt
  /-- Annex, A5: ship pre-arrival security information, Art. 6 Regulation 725/2004. -/
  | securityInformation
  /-- Annex, A6.1: number of persons on board passenger ships, Art. 4(2) Directive 98/41. -/
  | personsCount
  /-- Annex, A6.2: information on persons on board passenger ships, Art. 5(2) Directive 98/41. -/
  | personsInformation
  /-- Annex, A7.1: customs notification of arrival, Art. 133 UCC. -/
  | customsArrival
  /-- Annex, A7.2: presentation of goods to customs, Art. 139 UCC. -/
  | customsPresentation
  /-- Annex, A7.3: temporary storage declaration, Art. 145 UCC. -/
  | temporaryStorage
  /-- Annex, A7.4: customs status of goods, Arts. 153 to 155 UCC. -/
  | customsStatus
  /-- Annex, A7.5: electronic transport documents used for transit, Art. 233(4)(e) UCC. -/
  | transitDocuments
  /-- Annex, A7.6: exit notification, Art. 267 UCC. -/
  | exitNotification
  /-- Annex, A7.7: exit summary declaration, Arts. 271 and 272 UCC. -/
  | exitSummary
  /-- Annex, A7.8: re-export notification, Arts. 274 and 275 UCC. -/
  | reExport
  /-- Annex, A8: safe loading and unloading of bulk carriers, Art. 7(1)(b) Directive 2001/96. -/
  | bulkLoading
  /-- Annex, A9: arrival of ships eligible for expanded inspection, Art. 9(1) Directive 2009/16. -/
  | expandedInspection
  /-- Annex, A10: maritime transport statistics, Art. 3 Directive 2009/42. -/
  | statistics
  /-- Annex, B1: FAL 1, General Declaration. -/
  | fal1GeneralDeclaration
  /-- Annex, B2: FAL 2, Cargo Declaration. -/
  | fal2Cargo
  /-- Annex, B3: FAL 3, Ship's Stores Declaration. -/
  | fal3ShipsStores
  /-- Annex, B4: FAL 4, Crew's Effects Declaration. -/
  | fal4CrewEffects
  /-- Annex, B5: FAL 5, Crew List. -/
  | fal5CrewList
  /-- Annex, B6: FAL 6, Passenger List. -/
  | fal6PassengerList
  /-- Annex, B7: FAL 7, Dangerous Goods. -/
  | fal7DangerousGoods
  /-- Annex, B8: Maritime Declaration of Health. -/
  | healthDeclaration
  /-- Annex, Part C: a national reporting obligation, identified by a reference number
      (Art. 3(2), Art. 3(3)). -/
  | national (ref : Nat)
  deriving DecidableEq, Repr

namespace Obligation

/-- Annex: the part to which an obligation belongs. -/
def part : Obligation → Part
  | .fal1GeneralDeclaration | .fal2Cargo | .fal3ShipsStores | .fal4CrewEffects | .fal5CrewList
  | .fal6PassengerList | .fal7DangerousGoods | .healthDeclaration => .international
  | .national _ => .national
  | _ => .unionActs

/-- Annex: the point number of the obligation in the Annex. -/
def code : Obligation → String
  | .portNotification => "A1" | .borderChecks => "A2" | .dangerousGoods => "A3"
  | .wasteNotification => "A4.1" | .wasteReceipt => "A4.2" | .securityInformation => "A5"
  | .personsCount => "A6.1" | .personsInformation => "A6.2"
  | .customsArrival => "A7.1" | .customsPresentation => "A7.2" | .temporaryStorage => "A7.3"
  | .customsStatus => "A7.4" | .transitDocuments => "A7.5" | .exitNotification => "A7.6"
  | .exitSummary => "A7.7" | .reExport => "A7.8"
  | .bulkLoading => "A8" | .expandedInspection => "A9" | .statistics => "A10"
  | .fal1GeneralDeclaration => "B1" | .fal2Cargo => "B2" | .fal3ShipsStores => "B3"
  | .fal4CrewEffects => "B4" | .fal5CrewList => "B5" | .fal6PassengerList => "B6"
  | .fal7DangerousGoods => "B7" | .healthDeclaration => "B8"
  | .national _ => "C"

/-- Annex, Part A: the Union act from which the obligation stems (none for Parts B and C). -/
def unionSource : Obligation → Option String
  | .portNotification => some "Directive 2002/59/EC, Art. 4(1)"
  | .borderChecks => some "Regulation (EU) 2016/399, Art. 19"
  | .dangerousGoods => some "Directive 2002/59/EC, Art. 13"
  | .wasteNotification => some "Directive (EU) 2019/883, Art. 6(1)"
  | .wasteReceipt => some "Directive (EU) 2019/883, Art. 7(3)"
  | .securityInformation => some "Regulation (EC) No 725/2004, Art. 6"
  | .personsCount => some "Directive 98/41/EC, Art. 4(2)"
  | .personsInformation => some "Directive 98/41/EC, Art. 5(2)"
  | .customsArrival => some "Regulation (EU) No 952/2013, Art. 133"
  | .customsPresentation => some "Regulation (EU) No 952/2013, Art. 139"
  | .temporaryStorage => some "Regulation (EU) No 952/2013, Art. 145"
  | .customsStatus => some "Regulation (EU) No 952/2013, Arts. 153 to 155"
  | .transitDocuments => some "Regulation (EU) No 952/2013, Art. 233(4)(e)"
  | .exitNotification => some "Regulation (EU) No 952/2013, Art. 267"
  | .exitSummary => some "Regulation (EU) No 952/2013, Arts. 271 and 272"
  | .reExport => some "Regulation (EU) No 952/2013, Arts. 274 and 275"
  | .bulkLoading => some "Directive 2001/96/EC, Art. 7(1)(b)"
  | .expandedInspection => some "Directive 2009/16/EC, Art. 9(1)"
  | .statistics => some "Directive 2009/42/EC, Art. 3"
  | _ => none

/-- Annex, point A7, and Art. 26(3): the customs formalities. -/
def isCustoms : Obligation → Bool
  | .customsArrival | .customsPresentation | .temporaryStorage | .customsStatus
  | .transitDocuments | .exitNotification | .exitSummary | .reExport => true
  | _ => false

end Obligation

/-- Annex, Part A: the nineteen Union reporting obligations, in the order of the Annex. -/
def partA : List Obligation :=
  [.portNotification, .borderChecks, .dangerousGoods, .wasteNotification, .wasteReceipt,
   .securityInformation, .personsCount, .personsInformation, .customsArrival,
   .customsPresentation, .temporaryStorage, .customsStatus, .transitDocuments,
   .exitNotification, .exitSummary, .reExport, .bulkLoading, .expandedInspection, .statistics]

/-- Annex, Part B: FAL 1 to FAL 7 and the Maritime Declaration of Health. -/
def partB : List Obligation :=
  [.fal1GeneralDeclaration, .fal2Cargo, .fal3ShipsStores, .fal4CrewEffects, .fal5CrewList,
   .fal6PassengerList, .fal7DangerousGoods, .healthDeclaration]

/-- Annex: nineteen entries in Part A, eight in Part B, eight customs formalities (A7). -/
theorem annex_counts :
    partA.length = 19 ∧ partB.length = 8 ∧ (partA.filter Obligation.isCustoms).length = 8 := by
  decide

/-- Annex: no entry is listed twice. -/
theorem annex_nodup : (partA ++ partB).Nodup := by decide

/-- Annex: Part A lists exactly the obligations of Part A, Part B those of Part B. -/
theorem annex_parts :
    partA.all (fun o => o.part == .unionActs) ∧ partB.all (fun o => o.part == .international) := by
  decide

/-- Annex: every obligation outside Part C is listed in Part A or Part B. -/
theorem annex_complete (o : Obligation) (h : o.part ≠ .national) : o ∈ partA ++ partB := by
  cases o <;> first | decide | exact absurd rfl h

/-- Annex: every Part A obligation names its Union source; Part B and C ones do not. -/
theorem unionSource_iff (o : Obligation) : o.unionSource.isSome = (o.part == .unionActs) := by
  cases o <;> rfl

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 2(2): a ship for the purposes of the Regulation. -/
structure Ship where
  /-- Art. 2(2): a seagoing vessel or craft operating in the marine environment. -/
  seagoing : Bool
  /-- Art. 2(2): the reporting obligations of the Annex to which it is subject. -/
  obligations : List Obligation
  deriving DecidableEq, Repr

/-- Art. 2(2): the vessel is a "ship" only if seagoing and subject to at least one reporting
    obligation listed in the Annex. -/
def Ship.isShip (s : Ship) : Bool := s.seagoing && !s.obligations.isEmpty

/-- Art. 2(6): a port call is the arrival at, stay in or departure from a maritime port in a
    Member State. -/
structure PortCall where
  /-- Art. 2(6): the port is a maritime port. -/
  maritimePort : Bool
  /-- Art. 2(6): the port is in a Member State. -/
  inMemberState : Bool
  deriving DecidableEq, Repr

/-- Art. 2(6): the event is a port call. -/
def PortCall.isPortCall (p : PortCall) : Bool := p.maritimePort && p.inMemberState

/-- Arts. 1, 2(2), 2(6) and 26(2): the EMSWe reporting framework covers the ship's call on day
    `d`. -/
def covered (s : Ship) (p : PortCall) (d : Date) : Bool :=
  s.isShip && p.isPortCall && regulationApplies d

/-- Art. 2(2): an inland vessel is never a ship within the meaning of the Regulation. -/
theorem not_seagoing_not_covered (s : Ship) (p : PortCall) (d : Date) (h : s.seagoing = false) :
    covered s p d = false := by
  simp [covered, Ship.isShip, h]

/-- Art. 26(2): nothing is covered before 15 August 2025. -/
theorem not_covered_before (s : Ship) (p : PortCall) (d : Date) (h : d < applicationDate) :
    covered s p d = false := by
  have : ¬ applicationDate ≤ d := by
    show ¬ applicationDate.toDays ≤ d.toDays
    have : d.toDays < applicationDate.toDays := h
    omega
  simp [covered, regulationApplies, this]

/-- Art. 2(15): a provider of port services provides at least one category of Art. 1(2) of
    Regulation 2017/352. -/
def isPortServiceProvider (categories : List ServiceCategory) : Bool := !categories.isEmpty

/-! ## Art. 26(3): customs functionalities -/

/-- Art. 26(3): the date from which an obligation can be fulfilled through the window, given the
    date (published in the C series) on which the UCC electronic systems are operational
    (Assumption 7). `none`: not yet effective. -/
def effectiveFrom (o : Obligation) (customsOperational : Option Date) : Option Date :=
  if o.isCustoms then
    customsOperational.map (fun c => if c ≤ applicationDate then applicationDate else c)
  else some applicationDate

/-- Art. 26(3): the obligation can be reported through the window on day `d`. -/
def reportableOn (o : Obligation) (customsOperational : Option Date) (d : Date) : Bool :=
  match effectiveFrom o customsOperational with
  | some e => decide (e ≤ d)
  | none => false

/-- Art. 26(2): non-customs obligations are effective from 15 August 2025. -/
theorem effectiveFrom_nonCustoms (o : Obligation) (h : o.isCustoms = false) (c : Option Date) :
    effectiveFrom o c = some applicationDate := by
  simp [effectiveFrom, h]

/-- Art. 26(3): customs obligations are not effective until the UCC systems are operational. -/
theorem customs_waits (o : Obligation) (h : o.isCustoms = true) (d : Date) :
    reportableOn o none d = false := by
  simp [reportableOn, effectiveFrom, h]

/-- Art. 26(2) and (3): no obligation is effective before 15 August 2025. -/
theorem effective_not_before (o : Obligation) (c : Option Date) (e : Date)
    (h : effectiveFrom o c = some e) : applicationDate ≤ e := by
  unfold effectiveFrom at h
  split at h
  · cases c with
    | none => simp at h
    | some c =>
      simp only [Option.map_some, Option.some.injEq] at h
      subst h
      by_cases hc : c ≤ applicationDate
      · simp only [hc, ite_true]
        show applicationDate.toDays ≤ applicationDate.toDays
        omega
      · simp only [hc, ite_false]
        show applicationDate.toDays ≤ c.toDays
        have : ¬ c.toDays ≤ applicationDate.toDays := hc
        omega
  · simp only [Option.some.injEq] at h
    subst h
    show applicationDate.toDays ≤ applicationDate.toDays
    omega

/-! ## EMSWe data set (Arts. 3 and 4) -/

/-- Art. 3(3), fourth subparagraph: the Commission decides on a Member State request within
    three months. -/
def requestDecisionDeadline (request : Date) : Date := request.addMonths 3

/-- Art. 4(2): a Member State may introduce a new reporting obligation only once it is approved
    under Art. 3, incorporated in the data set and applied in the harmonised interfaces. -/
def newNationalObligationLawful (approved incorporated appliedInInterfaces : Bool) : Bool :=
  approved && incorporated && appliedInInterfaces

/-- Art. 4(3): an amendment of the data set on `next` respects the once-a-year rule
    (Assumption 3), unless duly justified. -/
def amendmentFrequencyOk (previous : Option Date) (next : Date) (dulyJustified : Bool) : Bool :=
  dulyJustified ||
    match previous with
    | none => true
    | some p => decide (p.addMonths 12 ≤ next)

/-- Art. 4(4): end (exclusive) of the exceptional period after `extensions` further three-month
    periods granted by the Commission (Assumption 1). -/
def exceptionalPeriodEnd (start : Date) (extensions : Nat) : Date :=
  start.addMonths (3 * (extensions + 1))

/-- Art. 4(4), first subparagraph: an exceptional request for additional data elements. -/
structure ExceptionalRequest where
  /-- Art. 4(4): first day on which declarants are asked for the additional elements. -/
  start : Date
  /-- Art. 4(4): further three-month periods allowed by the Commission (at most two). -/
  extensions : Nat := 0
  /-- Art. 4(4), second subparagraph: date of the request to include the elements in the data
      set. -/
  inclusionRequest : Option Date := none
  /-- Art. 4(4), second subparagraph: date of the Commission decision. -/
  decision : Option Date := none
  /-- Art. 4(4), second subparagraph: the decision is positive. -/
  positive : Bool := false
  /-- Art. 4(4), second subparagraph: date on which the amended data set is implemented. -/
  implemented : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 4(4), second subparagraph: the inclusion request is made no later than one month before
    the end of the last three-month period (Assumption 9). -/
def ExceptionalRequest.requestInTime (r : ExceptionalRequest) : Bool :=
  match r.inclusionRequest with
  | some q => decide (q.addMonths 1 ≤ exceptionalPeriodEnd r.start r.extensions)
  | none => false

/-- Art. 4(4), second subparagraph: after a timely inclusion request, the Member State may
    continue until the decision and, if positive, until implementation (Assumption 2). -/
def ExceptionalRequest.continuation (r : ExceptionalRequest) (d : Date) : Bool :=
  r.requestInTime &&
    match r.decision with
    | none => true
    | some dec =>
      decide (d < dec) ||
        (r.positive && match r.implemented with
          | none => true
          | some i => decide (d < i))

/-- Art. 4(4): the Member State may ask declarants for the additional elements on day `d`. -/
def ExceptionalRequest.mayAsk (r : ExceptionalRequest) (d : Date) : Bool :=
  decide (r.extensions ≤ 2) && decide (r.start ≤ d) &&
    (decide (d < exceptionalPeriodEnd r.start r.extensions) || r.continuation d)

/-- Art. 4(4): more than two further periods are never allowed. -/
theorem mayAsk_extensions (r : ExceptionalRequest) (d : Date) (h : r.mayAsk d = true) :
    r.extensions ≤ 2 := by
  simp only [ExceptionalRequest.mayAsk, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1

/-- Art. 4(4): without an inclusion request, asking ends with the last three-month period. -/
theorem mayAsk_without_request (r : ExceptionalRequest) (d : Date)
    (hq : r.inclusionRequest = none) (h : r.mayAsk d = true) :
    d < exceptionalPeriodEnd r.start r.extensions := by
  simp only [ExceptionalRequest.mayAsk, ExceptionalRequest.continuation,
    ExceptionalRequest.requestInTime, hq, Bool.false_and, Bool.or_false, Bool.and_eq_true,
    decide_eq_true_eq] at h
  exact h.2

/-! ## Maritime National Single Window (Art. 5) -/

/-- Art. 5(1) and (2): only Member States with maritime ports must establish a window. -/
def mustEstablishWindow (hasMaritimePorts : Bool) : Bool := hasMaritimePorts

/-- Art. 5(3)(d): the helpdesk is required during the first 12 months from 15 August 2025
    (Assumption 4). -/
def helpdeskRequired (d : Date) : Bool :=
  decide (applicationDate ≤ d) && decide (d < applicationDate.addMonths 12)

/-- Art. 5(3)(d): the helpdesk period ends on 15 August 2026 (exclusive). -/
theorem helpdesk_end : applicationDate.addMonths 12 = ⟨2026, 8, 15⟩ := by decide

/-- Art. 5(1), (3), (5), (8) and (9): what a maritime National Single Window offers. -/
structure Window where
  /-- Art. 5(3)(a): compatible with the harmonised reporting interface module. -/
  hrimCompatible : Bool
  /-- Art. 5(3)(a): the GUI adheres to the common functionalities of Art. 6(4). -/
  guiCommonFunctionalities : Bool
  /-- Art. 5(3)(b): timely integration of the harmonised reporting interfaces. -/
  timelyIntegration : Bool
  /-- Art. 5(3)(c): connection with the systems of the competent authorities. -/
  connectedToAuthorities : Bool
  /-- Art. 5(3)(d): helpdesk. -/
  helpdesk : Bool
  /-- Art. 5(3)(d): online support website. -/
  supportWebsite : Bool
  /-- Art. 5(3)(e): training of staff. -/
  staffTrained : Bool
  /-- Art. 5(5): technical possibility to share a subset with providers of port services. -/
  portServiceSharing : Bool
  /-- Art. 5(9): uniform internet address. -/
  uniformAddress : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3), (5) and (9): the window meets the structural requirements on day `d`. -/
def Window.compliant (w : Window) (d : Date) : Bool :=
  w.hrimCompatible && w.guiCommonFunctionalities && w.timelyIntegration &&
    w.connectedToAuthorities && w.supportWebsite && w.staffTrained && w.portServiceSharing &&
    w.uniformAddress && (!helpdeskRequired d || w.helpdesk)

/-- Art. 5(3)(d): from 15 August 2026 the helpdesk is no longer required. -/
theorem helpdesk_not_needed_after (d : Date) (hd : ⟨2026, 8, 15⟩ ≤ d) :
    helpdeskRequired d = false := by
  have : ¬ d < applicationDate.addMonths 12 := by
    rw [helpdesk_end]
    show ¬ d.toDays < (⟨2026, 8, 15⟩ : Date).toDays
    have : (⟨2026, 8, 15⟩ : Date).toDays ≤ d.toDays := hd
    omega
  simp [helpdeskRequired, this]

/-- Elementwise inclusion of lists of data elements, used by Arts. 5(5), 5(6) and 8. -/
def subset (xs ys : List Nat) : Bool := xs.all (fun x => ys.contains x)

/-- Art. 5(6): the window must accept a submission containing every element the Member State
    requires and only elements of the EMSWe data set (Assumption 5). -/
def mustAccept (dataSet required submitted : List Nat) : Bool :=
  subset required submitted && subset submitted dataSet

/-- Art. 5(6): the elements the window needs to process and store: the required ones only. -/
def toProcess (required submitted : List Nat) : List Nat :=
  submitted.filter (fun e => required.contains e)

/-- Art. 5(6), first sentence: a submission limited to the required elements is accepted. -/
theorem minimal_accepted (dataSet required : List Nat) (h : subset required dataSet = true) :
    mustAccept dataSet required required = true := by
  simp only [mustAccept, h, Bool.and_true]
  simp [subset]

/-- Art. 5(6), second sentence: adding further EMSWe elements never makes a submission
    unacceptable. -/
theorem extra_elements_accepted (dataSet required submitted extra : List Nat)
    (h : mustAccept dataSet required submitted = true) (he : subset extra dataSet = true) :
    mustAccept dataSet required (submitted ++ extra) = true := by
  simp only [mustAccept, subset, Bool.and_eq_true, List.all_eq_true, List.contains_iff_mem,
    List.mem_append] at *
  refine ⟨fun x hx => Or.inl (h.1 x hx), fun x hx => ?_⟩
  rcases hx with hx | hx
  · exact h.2 x hx
  · exact he x hx

/-- Art. 5(6), second sentence: the additional elements need not be processed or stored. -/
theorem toProcess_required (required submitted : List Nat) (e : Nat)
    (h : e ∈ toProcess required submitted) : e ∈ required := by
  simp only [toProcess, List.mem_filter, List.contains_iff_mem] at h
  exact h.2

/-- Art. 5(5): the elements a declarant makes available, separately, to providers of port
    services: the nationally pre-defined subset of what it submitted, and only if it so
    chooses. -/
def sharedWithPortServices (nationalSubset submitted : List Nat) (declarantChooses : Bool) :
    List Nat :=
  if declarantChooses then submitted.filter (fun e => nationalSubset.contains e) else []

/-- Art. 5(5): nothing outside the nationally pre-defined subset is shared. -/
theorem shared_within_subset (s sub : List Nat) (c : Bool) (e : Nat)
    (h : e ∈ sharedWithPortServices s sub c) : e ∈ s := by
  unfold sharedWithPortServices at h
  cases c with
  | false => simp at h
  | true =>
    simp only [ite_true, List.mem_filter, List.contains_iff_mem] at h
    exact h.2

/-- Art. 5(5): without the declarant's choice nothing is shared. -/
theorem shared_needs_declarant (s sub : List Nat) : sharedWithPortServices s sub false = [] := rfl

/-- Art. 5(7): information may be stored on day `d` only while necessary; it is deleted
    immediately thereafter. -/
def mayStore (necessaryUntil d : Date) : Bool := decide (d ≤ necessaryUntil)

/-- Art. 5(8): estimated and actual times of arrival and departure are published, except for
    ships carrying sensitive cargo whose publication could pose a threat to security. -/
def mustPublishTimes (sensitiveCargoThreat : Bool) : Bool := !sensitiveCargoThreat

/-! ## Other means of reporting (Art. 7) -/

/-- Arts. 5(1) and 7: the channels for providing information to the window. -/
inductive Channel where
  /-- Art. 5(1), Art. 6: the harmonised reporting interface module. -/
  | hrim
  /-- Art. 5(1), Art. 2(9): the graphical user interface. -/
  | gui
  /-- Art. 7(1): a data service provider, compliant or not with the HRIM requirements. -/
  | dataServiceProvider (hrimCompliant : Bool)
  /-- Art. 7(2): another reporting channel. -/
  | other
  /-- Art. 7(3): alternative means during a temporary failure. -/
  | alternative
  deriving DecidableEq, Repr

/-- Art. 7: the Member State's choices and circumstances. -/
structure ChannelPolicy where
  /-- Art. 7(2): the Member State allows other channels. -/
  allowsOther : Bool := false
  /-- Art. 7(3): one of the systems of Arts. 5, 6 or 12 to 17 has temporarily failed. -/
  systemFailure : Bool := false
  /-- Art. 7(3): the Member State uses alternative means during the failure. -/
  usesAlternative : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 5(1) and 7: a declarant may provide information through the channel. -/
def mayUse (p : ChannelPolicy) : Channel → Bool
  | .hrim | .gui => true
  | .dataServiceProvider c => c
  | .other => p.allowsOther
  | .alternative => p.systemFailure && p.usesAlternative

/-- Art. 7(1) and (2): channels that may only be voluntary for the declarant. -/
def Channel.voluntary : Channel → Bool
  | .dataServiceProvider _ | .other => true
  | _ => false

/-- Art. 7(1): a Member State cannot refuse a data service provider that complies with the
    HRIM requirements, whatever its policy. -/
theorem compliant_provider_allowed (p : ChannelPolicy) :
    mayUse p (.dataServiceProvider true) = true := rfl

/-- Art. 7(3): alternative means only during a temporary failure. -/
theorem alternative_needs_failure (p : ChannelPolicy) (h : p.systemFailure = false) :
    mayUse p .alternative = false := by
  simp [mayUse, h]

/-! ## Once-only principle (Art. 8) -/

/-- Art. 8(1): within one port call, no non-exempt data element is requested more than once.
    `exempt` marks elements for which Art. 11(1) or other Union law requires repetition. -/
def onceOnlyRespected (exempt : Nat → Bool) (requested : List Nat) : Bool :=
  requested.all (fun e => exempt e || decide (requested.count e ≤ 1))

/-- Art. 8(1): asking twice for a non-exempt element breaches the once-only principle. -/
theorem duplicate_breaches (exempt : Nat → Bool) (requested : List Nat) (e : Nat)
    (hx : exempt e = false) (hc : 2 ≤ requested.count e) :
    onceOnlyRespected exempt requested = false := by
  cases hr : onceOnlyRespected exempt requested with
  | false => rfl
  | true =>
    simp only [onceOnlyRespected, List.all_eq_true] at hr
    have hm : e ∈ requested := List.count_pos_iff.mp (by omega)
    have := hr e hm
    simp only [hx, Bool.false_or, decide_eq_true_eq] at this
    omega

/-- Art. 8(3) and (4): the data elements of the previous departure made available at arrival at
    the next Union port. Nothing if the ship called outside the Union; customs information only
    if Regulation 952/2013 allows it. -/
def availableAtArrival (relevant prevDeparture customsInfo : List Nat)
    (calledOutsideUnion uccAllowsReuse : Bool) : List Nat :=
  if calledOutsideUnion then []
  else prevDeparture.filter (fun e => relevant.contains e && (uccAllowsReuse || !customsInfo.contains e))

/-- Art. 8(1) and (3): the elements still to be provided at arrival. -/
def stillToProvide (required available : List Nat) : List Nat :=
  required.filter (fun e => !available.contains e)

/-- Art. 8(3): a call outside the Union breaks the reuse. -/
theorem outside_union_no_reuse (r p c : List Nat) (u : Bool) :
    availableAtArrival r p c true u = [] := rfl

/-- Art. 8(3): customs information is not reused unless the UCC allows it. -/
theorem customs_not_reused (r p c : List Nat) (o : Bool) (e : Nat) (hc : e ∈ c) :
    e ∉ availableAtArrival r p c o false := by
  unfold availableAtArrival
  cases o with
  | true => simp
  | false =>
    simp only [Bool.false_eq_true, ite_false, List.mem_filter, Bool.false_or, Bool.and_eq_true,
      Bool.not_eq_true', not_and]
    intro _ _
    simp [hc]

/-- Art. 8(1): more reusable data never increases what the declarant must provide. -/
theorem stillToProvide_antitone (req av₁ av₂ : List Nat) (h : ∀ e ∈ av₁, e ∈ av₂) (e : Nat)
    (he : e ∈ stillToProvide req av₂) : e ∈ stillToProvide req av₁ := by
  simp only [stillToProvide, List.mem_filter, Bool.not_eq_true'] at *
  refine ⟨he.1, ?_⟩
  cases hc : av₁.contains e with
  | false => rfl
  | true =>
    have h2 : av₂.contains e = true := List.contains_iff_mem.mpr (h e (List.contains_iff_mem.mp hc))
    rw [h2] at he
    exact absurd he.2 (by decide)

/-! ## EMSWe ship database (Arts. 8(2) and 14) -/

/-- Art. 14(1): a record of ship identification information, particulars and reporting
    exemptions. -/
structure ShipRecord where
  /-- Art. 14(1): ship identification (IMO number). -/
  imo : Nat
  /-- Art. 14(1): particulars (the name, as an example). -/
  name : String
  /-- Art. 14(1): reporting exemptions. -/
  exemptions : List Obligation
  deriving DecidableEq, Repr

/-- Art. 14(2): recording data submitted through a window, replacing an earlier record of the
    same ship. -/
def recordShip (db : List ShipRecord) (r : ShipRecord) : List ShipRecord :=
  r :: db.filter (fun x => x.imo != r.imo)

/-- Arts. 8(2) and 14(3): the record available to a window at a later port call. -/
def lookupShip (db : List ShipRecord) (imo : Nat) : Option ShipRecord :=
  db.find? (fun x => x.imo == imo)

/-- Art. 8(2): once recorded, the ship's data are available for any subsequent port call. -/
theorem lookup_recorded (db : List ShipRecord) (r : ShipRecord) :
    lookupShip (recordShip db r) r.imo = some r := by
  simp [lookupShip, recordShip]

/-- Art. 8(2): a reporting exemption recorded in the ship database. -/
def exemptionRecorded (db : List ShipRecord) (imo : Nat) (o : Obligation) : Bool :=
  match lookupShip db imo with
  | some r => r.exemptions.contains o
  | none => false

/-! ## Common services (Arts. 12, 13, 15, 16 and 17) -/

/-- Art. 12(3): a registered declarant or data service provider may access a Member State's
    window within the access rights that Member State grants. -/
def mayAccess {α : Type} (registered : Bool) (accessRights : α → Bool) (ms : α) : Bool :=
  registered && accessRights ms

/-- Art. 12(3): registration is single; access still depends on national rights. -/
theorem access_needs_rights {α : Type} (rights : α → Bool) (ms : α) (h : rights ms = false) :
    mayAccess true rights ms = false := by
  simp [mayAccess, h]

/-- Art. 13(1): the common addressing service may be developed only once the HRIM is fully
    implemented. -/
def addressingServiceMayBeDeveloped (hrimFullyImplemented : Bool) : Bool := hrimFullyImplemented

/-- Arts. 15 and 16(4): declared codes (location codes, port facility codes, hazmat entries) not
    found in the common reference database. -/
def notInReference {α : Type} [DecidableEq α] (reference declared : List α) : List α :=
  declared.filter (fun x => !decide (x ∈ reference))

/-- Art. 16(4): a declaration passes verification exactly when every entry is in the database. -/
theorem verified_iff {α : Type} [DecidableEq α] (reference declared : List α) :
    notInReference reference declared = [] ↔ ∀ x ∈ declared, x ∈ reference := by
  simp [notInReference, List.filter_eq_nil_iff]

/-- Art. 17(1): a Maritime Declaration of Health under Art. 37 IHR. -/
structure HealthDeclaration where
  /-- The ship (IMO number). -/
  imo : Nat
  /-- Number of ill persons reported. -/
  illPersons : Nat
  /-- Personal data relating to ill persons on board. -/
  illPersonsData : List String
  deriving DecidableEq, Repr

/-- Art. 17(1): what the ship sanitation database stores: no personal data of ill persons. -/
def HealthDeclaration.stored (h : HealthDeclaration) : HealthDeclaration :=
  { h with illPersonsData := [] }

/-- Art. 17(1): the stored record never holds personal data of ill persons. -/
theorem stored_no_personal_data (h : HealthDeclaration) : h.stored.illPersonsData = [] := rfl

/-- Art. 17(1): the rest of the declaration is kept. -/
theorem stored_keeps_counts (h : HealthDeclaration) :
    h.stored.imo = h.imo ∧ h.stored.illPersons = h.illPersons := ⟨rfl, rfl⟩

/-! ## Implementing and delegated acts (Arts. 3, 19, 23 and 24) -/

/-- Arts. 5(10), 6, 8(5), 11(3) and 12 to 17: the empowerments to adopt implementing acts. -/
inductive ImplementingAct where
  /-- Art. 5(10): support website, arrival and departure times, internet addresses. -/
  | art5_10
  /-- Art. 6(1): specifications of the harmonised reporting interface module. -/
  | art6_1
  /-- Art. 6(4): GUI common functionalities and spreadsheet templates. -/
  | art6_4
  /-- Art. 6(5): amendments for future technologies. -/
  | art6_5
  /-- Art. 8(5): list of reusable data elements. -/
  | art8_5
  /-- Art. 11(3): list of Entry Summary Declaration information. -/
  | art11_3
  /-- Art. 12(4): user registry and access management. -/
  | art12_4
  /-- Art. 13(2): common addressing service. -/
  | art13_2
  /-- Art. 14(4): ship database. -/
  | art14_4
  /-- Art. 15(4): location database. -/
  | art15_4
  /-- Art. 16(6): hazmat database. -/
  | art16_6
  /-- Art. 17(3): ship sanitation database. -/
  | art17_3
  deriving DecidableEq, Repr

/-- Arts. 5(10) to 17(3): the deadline for the first implementing act, where one is set. -/
def ImplementingAct.firstDeadline : ImplementingAct → Option Date
  | .art6_5 | .art8_5 | .art17_3 => none
  | .art13_2 => some addressingDeadline
  | _ => some firstActsDeadline

/-- Art. 24(2): every implementing act refers to the advisory procedure; under Art. 4 of
    Regulation 182/2011 the Commission may adopt the draft whatever the committee's opinion. -/
theorem implementing_acts_advisory :
    ∀ b, EuLaw.Institutions.Comitology.advisoryOutcome b =
      EuLaw.Institutions.Comitology.Outcome.mayAdopt := fun _ => rfl

/-- Art. 23(2): start of the delegation, the date of entry into force. -/
def delegationStart : Date := ⟨2019, 8, 14⟩

/-- Art. 23(2): the delegation starts on the day of entry into force. -/
theorem delegationStart_eq : delegationStart = entryIntoForceDate := by decide

/-- Art. 23(2): end of the `k`-th four-year period (k = 0 for the first; Assumption 6). -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (48 * (k + 1))

/-- Art. 23(2): Commission report, nine months before the end of the `k`-th period
    (Assumption 8). -/
def delegationReportDeadline (k : Nat) : Date := delegationStart.addMonths (48 * k + 39)

/-- Art. 23(2): opposition to tacit extension, three months before the end of the `k`-th
    period. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (48 * k + 45)

/-- Art. 23(2): the first period ends on 14 August 2023; report by 14 November 2022;
    opposition by 14 May 2023; the second period ends on 14 August 2027. -/
theorem delegation_first_periods :
    delegationPeriodEnd 0 = ⟨2023, 8, 14⟩ ∧ delegationReportDeadline 0 = ⟨2022, 11, 14⟩ ∧
    oppositionDeadline 0 = ⟨2023, 5, 14⟩ ∧ delegationPeriodEnd 1 = ⟨2027, 8, 14⟩ := by decide

/-- Art. 23(2): report, opposition and end of period are in order for the first three periods. -/
theorem delegation_ordered :
    ∀ k ∈ [0, 1, 2], delegationReportDeadline k < oppositionDeadline k ∧
      oppositionDeadline k < delegationPeriodEnd k := by decide

/-- Art. 23(6): end of the objection period, two months from notification, extended by two
    months at the initiative of the Parliament or the Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 23(6): a delegated act may enter into force on day `d` if no objection was expressed and
    either the period has expired or both institutions said they would not object. -/
def delegatedActMayEnterIntoForce (notified : Date) (extended objection bothNoObjection : Bool)
    (d : Date) : Bool :=
  !objection && (bothNoObjection || decide (objectionPeriodEnd notified extended < d))

/-- Art. 23(6): an objection prevents entry into force. -/
theorem objection_blocks (n d : Date) (e b : Bool) :
    delegatedActMayEnterIntoForce n e true b d = false := rfl

/-- Art. 19(a): the Multi-annual Implementation Plan covers the following 18 months. -/
def mipHorizonEnd (adopted : Date) : Date := adopted.addMonths 18

/-- Art. 19, first sentence: the plan is revised on a yearly basis. -/
def mipRevisionDue (lastRevision : Date) : Date := lastRevision.addMonths 12

/-- Art. 22, first subparagraph: the indicators of the annual Member State report. -/
inductive Indicator where
  /-- Art. 22(a): use of the harmonised reporting interface module. -/
  | hrimUse
  /-- Art. 22(b): use of the graphical user interface. -/
  | guiUse
  /-- Art. 22(c): use of other means of reporting under Art. 7. -/
  | otherMeansUse
  deriving DecidableEq, Repr

/-- Art. 22: an annual report is complete when it covers the three indicators. -/
def reportComplete (indicators : List Indicator) : Bool :=
  [Indicator.hrimUse, .guiUse, .otherMeansUse].all (fun i => indicators.contains i)

/-- Arts. 1, 2(2), 2(6) and 26(2), non-vacuity: a ship and port call covered on the day of
    application. -/
theorem covered_witness :
    covered ⟨true, [.portNotification, .fal1GeneralDeclaration]⟩ ⟨true, true⟩ applicationDate =
      true := by decide

end EuLaw.Transport.MaritimeSingleWindow
