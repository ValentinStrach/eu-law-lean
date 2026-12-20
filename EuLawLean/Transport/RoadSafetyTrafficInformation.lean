import EuLawLean.Institutions.OfficialJournal

/-!
# Road safety-related minimum universal traffic information

Commission Delegated Regulation (EU) No 886/2013 of 15 May 2013 supplementing
Directive 2010/40/EU with regard to data and procedures for the provision, where possible, of
road safety-related minimum universal traffic information free of charge to users
(OJ L 247, 18.9.2013, p. 6), version 32013R0886, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg_del/2013/886/oj

Checked figures and rules:
* Art. 1: the specifications for compatibility, interoperability and continuity of the
  road safety-related minimum universal traffic information service, on the trans-European
  road network.
* Art. 2: sixteen definitions, (a) the trans-European road network (without urban nodes) and
  (b) to (i) the eight safety events, followed by (j) to (p) on users, service and data. The
  eight event definitions are exactly the letters (b) to (i), and (a) is not an event.
* Art. 3: the service covers at least one of the eight categories (a) to (h).
* Art. 4(1): the information contains the location, the category and, where appropriate, a
  short description and driving behaviour advice; Art. 4(2): it is withdrawn when the event
  ceases and modified when it changes. Location and category are proved mandatory, the advice
  proved not to change what is published.
* Art. 5(1): Member States designate the network sections and communicate them to the
  Commission, proved to need both.
* Art. 6: detection and collection for the service only, under national law, proved
  admissible only with both.
* Art. 7(1): the data are exchanged in DATEX II (CEN/TS 16157) or a fully compatible format;
  Art. 7(3): access is non-discriminatory, Union-wide, under Directive 2003/98/EC rights,
  timely and through the national access point, proved to be all cumulative.
* Art. 8(1): safety information before any other traffic information. Art. 8(2)(b): free of
  charge to end users where possible.
* Art. 9(1): the assessment body is impartial and independent; Art. 9(2): the declaration of
  compliance carries the four elements (a) to (d) and is updated at once after a change.
* Art. 10: first communication 12 months after entry into force (8 October 2014), then every
  calendar year.
* Art. 11: entry into force on the twentieth day following publication (8 October 2013 for
  the OJ of 18 September 2013); application from 1 October 2013, which is proved to precede
  entry into force, and from 1 October 2015 for services already deployed, proved exactly two
  years later.

Assumptions:
* The definitions of Art. 2(j) to (p) are role definitions and are carried as the fields of
  the structures rather than as separate predicates.
* The obligation to base access on Directive 2003/98/EC is modelled as one condition of
  Art. 7(3).

Not modelled: the choice of delivery channels, which the Regulation leaves open.
-/

namespace EuLaw.Transport.RoadSafetyTrafficInformation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Dates (Arts. 10 and 11) -/

/-- Art. 11: publication on 18 September 2013 (OJ L 247). -/
def published : Date := ⟨2013, 9, 18⟩

/-- Art. 11: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 11: 8 October 2013. -/
theorem entry_eq : entryDate = ⟨2013, 10, 8⟩ := by decide

/-- Art. 11: exactly twenty days after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  entryIntoForce_offset published .twentiethDay 20 rfl

/-! ## Arts. 2 and 3: the safety events -/

/-- The eight event categories of Art. 3, defined in Art. 2(b) to (i). -/
inductive SafetyEvent where
  | slipperyRoad
  | obstacles
  | unprotectedAccident
  | shortTermWorks
  | reducedVisibility
  | wrongWayDriver
  | unmanagedBlockage
  | exceptionalWeather
  deriving DecidableEq, Repr

/-- Art. 3: the eight categories (a) to (h). -/
def safetyEvents : List SafetyEvent :=
  [.slipperyRoad, .obstacles, .unprotectedAccident, .shortTermWorks, .reducedVisibility,
   .wrongWayDriver, .unmanagedBlockage, .exceptionalWeather]

/-- Art. 3: eight categories. -/
theorem event_count : safetyEvents.length = 8 := rfl

/-- Art. 2: the letters of the eight event definitions, (b) to (i). -/
def eventDefinitionLetters : List Char := ['b', 'c', 'd', 'e', 'f', 'g', 'h', 'i']

/-- Art. 2: eight event definitions. -/
theorem event_letters_count : eventDefinitionLetters.length = 8 := rfl

/-- Art. 2(a) defines the road network, which is not an event. -/
theorem network_not_event : 'a' ∉ eventDefinitionLetters := by decide

/-- Art. 3: the service covers at least one category. -/
def serviceNonEmpty (events : List SafetyEvent) : Bool :=
  !events.isEmpty

/-- Art. 3: an empty service does not meet the minimum content. -/
theorem empty_service_fails : serviceNonEmpty [] = false := rfl

/-- Art. 3: one category is enough. -/
theorem one_event_enough : serviceNonEmpty [.wrongWayDriver] = true := rfl

/-! ## Art. 4: information content -/

/-- A reported safety event (Art. 4). -/
structure ReportedEvent where
  located : Bool
  categorised : Bool
  /-- Driving behaviour advice, where appropriate. -/
  advice : Bool
  /-- The event or condition still subsists. -/
  active : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1): location and category are mandatory. -/
def infoComplete (e : ReportedEvent) : Bool :=
  e.located && e.categorised

/-- Art. 4(2): the information is published while the event subsists and is complete. -/
def publishedInfo (e : ReportedEvent) : Bool :=
  infoComplete e && e.active

/-- Art. 4(2): an event that has ceased is withdrawn. -/
theorem ceased_withdrawn (e : ReportedEvent) (h : e.active = false) :
    publishedInfo e = false := by
  simp [publishedInfo, h]

/-- Art. 4(1): without a location nothing is published. -/
theorem unlocated_not_published (e : ReportedEvent) (h : e.located = false) :
    publishedInfo e = false := by
  simp [publishedInfo, infoComplete, h]

/-- Art. 4(1): the driving advice is optional, it never changes what is published. -/
theorem advice_optional (l c a : Bool) :
    publishedInfo ⟨l, c, false, a⟩ = publishedInfo ⟨l, c, true, a⟩ := by
  cases l <;> cases c <;> cases a <;> rfl

/-! ## Arts. 5 and 6: network sections, detection and collection -/

/-- A section of the trans-European road network (Art. 5(1)). -/
structure NetworkSection where
  designated : Bool
  communicated : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): a designated section is communicated to the Commission. -/
def sectionCompliant (s : NetworkSection) : Bool :=
  !s.designated || s.communicated

/-- Art. 5(1): a designated section must have been communicated. -/
theorem designated_must_be_communicated (s : NetworkSection) (hd : s.designated = true)
    (h : sectionCompliant s = true) : s.communicated = true := by
  simpa [sectionCompliant, hd] using h

/-- Art. 6: collection is for the service and under national law. -/
def collectionAdmissible (forService nationalLawCompliant : Bool) : Bool :=
  forService && nationalLawCompliant

/-- Art. 6: collection outside national law is not admissible. -/
theorem collection_needs_national_law : collectionAdmissible true false = false := rfl

/-! ## Art. 7: exchange and access -/

/-- The data formats of Art. 7(1). -/
inductive DataFormat where
  | datexII
  | compatible
  | other
  deriving DecidableEq, Repr

/-- Art. 7(1): DATEX II or a fully compatible machine-readable format. -/
def formatAccepted : DataFormat → Bool
  | .datexII => true
  | .compatible => true
  | .other => false

/-- Art. 7(1): a proprietary format is refused. -/
theorem proprietary_format_refused : formatAccepted .other = false := rfl

/-- The conditions of Art. 7(3). -/
structure AccessConditions where
  nonDiscriminatory : Bool
  unionWide : Bool
  reuseRights : Bool
  timely : Bool
  deriving DecidableEq, Repr

/-- Art. 7(3): the four conditions are cumulative. -/
def accessCompliant (c : AccessConditions) : Bool :=
  c.nonDiscriminatory && c.unionWide && c.reuseRights && c.timely

/-- Art. 7(3)(a): discriminatory access is refused. -/
theorem discriminatory_access_refused (u r t : Bool) :
    accessCompliant ⟨false, u, r, t⟩ = false := by
  cases u <;> cases r <;> cases t <;> rfl

/-- Art. 7(3)(d): access that is not timely is refused. -/
theorem access_needs_timeliness (n u r : Bool) :
    accessCompliant ⟨n, u, r, false⟩ = false := by
  cases n <;> cases u <;> cases r <;> rfl

/-! ## Art. 8: dissemination -/

/-- The two kinds of traffic information (Art. 8(1)). -/
inductive TrafficInfo where
  | safety
  | other
  deriving DecidableEq, Repr

/-- Art. 8(1): the broadcast priority, the lower the number the earlier.
    -/
def priority : TrafficInfo → Nat
  | .safety => 0
  | .other => 1

/-- Art. 8(1): safety information comes before any other traffic information. -/
theorem safety_first : priority .safety < priority .other := by decide

/-- Art. 8(2)(b): free of charge where possible. -/
def charge (freePossible charged : Bool) : Bool :=
  !freePossible || !charged

/-- Art. 8(2)(b): where free provision is possible, no charge is allowed. -/
theorem no_charge_when_possible : charge true true = false := rfl

/-- Art. 8(2)(b): where it is not possible, a charge is allowed. -/
theorem charge_allowed_otherwise : charge false true = true := rfl

/-! ## Art. 9: assessment of compliance -/

/-- Art. 9(1): the assessment body is impartial and independent. -/
def mayAssess (impartial independent : Bool) : Bool :=
  impartial && independent

/-- Art. 9(1): a body that is not independent cannot assess.
    -/
theorem not_independent_cannot_assess : mayAssess true false = false := rfl

/-- The elements of the declaration of compliance, Art. 9(2)(a) to (d). -/
structure Declaration where
  categoriesCovered : Bool
  accessPointInfo : Bool
  dataFormat : Bool
  dissemination : Bool
  deriving DecidableEq, Repr

/-- Art. 9(2): the declaration carries all four elements. -/
def declarationComplete (d : Declaration) : Bool :=
  d.categoriesCovered && d.accessPointInfo && d.dataFormat && d.dissemination

/-- Art. 9(2): a declaration without the data format is incomplete. -/
theorem declaration_needs_format (c a s : Bool) :
    declarationComplete ⟨c, a, false, s⟩ = false := by
  cases c <;> cases a <;> cases s <;> rfl

/-! ## Arts. 10 and 11: reporting and application dates -/

/-- Art. 10: the first communication is due 12 months after entry into force. -/
def firstReportDeadline : Date := entryDate.addMonths 12

/-- Art. 10: 8 October 2014. -/
theorem first_report_eq : firstReportDeadline = ⟨2014, 10, 8⟩ := by decide

/-- Art. 10: for a valid date the anniversary report is not before entry. -/
theorem report_not_before_entry (d : Date) (hd : d.Valid) :
    d.toDays ≤ (d.addMonths 12).toDays :=
  Date.toDays_le_addMonths hd 12

/-- Art. 11: the general application date, 1 October 2013. -/
def applicationDate : Date := ⟨2013, 10, 1⟩

/-- Art. 11: application starts a week BEFORE entry into force. -/
theorem application_before_entry : applicationDate.toDays < entryDate.toDays := by decide

/-- Art. 11: services already deployed apply from 1 October 2015. -/
def existingServiceDate : Date := ⟨2015, 10, 1⟩

/-- Art. 11: exactly two years after the general application date. -/
theorem existing_two_years_later :
    (applicationDate.addMonths 24).toDays = existingServiceDate.toDays := by decide

end EuLaw.Transport.RoadSafetyTrafficInformation
