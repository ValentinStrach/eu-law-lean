import EuLawLean.Digital.DSA
import EuLawLean.Digital.SingleDigitalGateway
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2024/1028 on short-term accommodation rental data

ELI <https://eur-lex.europa.eu/eli/reg/2024/1028/oj>, CELEX 32024R1028.
Text checked on 12 December 2026 against the English consolidation
<https://eur-lex.europa.eu/eli/reg/2024/1028/2024-04-29/eng> (02024R1028-20240429).
This version includes C1, OJ L 2026/90796, 22 September 2026
<https://eur-lex.europa.eu/eli/reg/2024/1028/corrigendum/2026-09-22/oj>.
It corrects Art. 10(1) to refer to Art. 4(2). No further amending act was found in
CELLAR. The short-term rental initiative announced in COM(2025) 1025 is outside this model.

Art. 1. The unit of analysis is a proposed or published offer through one platform.
Registration, checks before and after listing, the duty to report, performance of that duty
and subsequent access are separate questions. Evaluate the individual compliance tests at
their stated procedural stage, for actors within scope once the Regulation applies.

Readings and inputs:
* Arts. 2 and 3. Treat national classification of a short stay and economic compensation
  as facts. No uniform day limit, tourist purpose or professional status is required.
  Use the DSA module's platform flag and enterprise class under Recommendation 2003/361/EC.
  Group accounts, headcount and changes of class are upstream of this model.
* Art. 9(1). Keep the express list trigger visible. For a particular stay, read it with
  recitals 17 and 20. Attribute the transaction only to the platform on which the contract
  was concluded, with registration and a national entry point established. A failure to
  set up the infrastructure can itself breach Arts. 4 and 10. No rule on nil returns
  or retransmission after technical failure is inferred.
* Art. 9(2). Use the three complete calendar months of the preceding calendar quarter.
  Counts are Union-wide for this platform (recital 19), including listings outside the
  reporting area. The way a monthly count is observed and missing history are not specified.
  Supply three known counts, including genuine zeros. No rolling average or rounding.
* Dates are valid civil dates. Period ends are nominal calendar dates. No extra grace
  period is inferred for retention caps or the end of a reporting quarter.
* National market access law, tax, criminal and statistical regimes preserved by Art. 2(2)
  and (3), the full administrative procedure, API specifications, coordination, national
  penalties and the Commission's evaluation are outside the model.
-/

namespace EuLaw.Digital.ShortTermRentals

open EuLaw.Time EuLaw.Institutions

/-! ## Dates, scope and the single digital gateway -/

/-- Art. 19, first paragraph. Publication in the Official Journal on 29 April 2024. -/
def inForce : Date := OfficialJournal.entryIntoForce ⟨2024, 4, 29⟩ (some .twentiethDay)

/-- Art. 19, second paragraph. First day of application. -/
def application : Date := ⟨2026, 5, 20⟩

/-- Art. 19. The twentieth day falls on a Sunday, before substantive application. -/
theorem dates : inForce = ⟨2024, 5, 19⟩ ∧ inForce.weekday = .sunday ∧ inForce < application := by
  decide

/-- Art. 17(1) and (2), Art. 19. The new services information point and the hosts'
declaration procedure take effect together in the existing model of Regulation 2018/1724. -/
theorem gateway_changes :
    SingleDigitalGateway.Amendment.shortTermRentals.fromDate = application ∧
    SingleDigitalGateway.Area.points ⟨2026, 5, 19⟩ .services = 3 ∧
    SingleDigitalGateway.Area.points application .services = 4 ∧
    SingleDigitalGateway.Procedure.shortTermRentalRegistration.insertedBy = .shortTermRentals ∧
    SingleDigitalGateway.Procedure.shortTermRentalRegistration.output =
      "Issuance of a registration number" := by
  decide

/-- Art. 3(1)(a) and (b). Hotels include apartment hotels and motels (55.1).
Hostels alone are singled out here from 55.2. Parks include RV and trailer parks (55.3). -/
inductive Accommodation where
  | furnished | unfurnished | hotelOrSimilar | hostel | campsiteOrPark
  deriving DecidableEq, Repr

/-- Art. 2(1), Art. 3(1) to (5). A natural or legal person provides or intends to
provide the letting through this service. A missing State denotes a place outside the EU.
The guest may contract with a non-trader, so DSA marketplace status is not required. -/
structure Offer where
  service : DSA.Service
  establishment : Option MemberState
  location : Option MemberState
  accommodation : Accommodation
  remunerated : Bool
  shortTermUnderNationalLaw : Bool
  guestHostDistanceContracts : Bool

/-- Art. 2(1), Art. 3(1), (2), (4) and (5), recitals 6 to 8. A mere directory fails
the contracting test even if it is an online platform. -/
def Offer.inScope (o : Offer) : Bool :=
  o.location.isSome && decide (o.accommodation = .furnished) && o.remunerated &&
  o.shortTermUnderNationalLaw && o.service.onlinePlatform && o.guestHostDistanceContracts

/-- Art. 2(1). Moving the provider's establishment across the EU border changes no result. -/
theorem establishment_irrelevant (o : Offer) (s : Option MemberState) :
    ({ o with establishment := s } : Offer).inScope = o.inScope := rfl

/-- Art. 3(1). A unit outside the Union cannot qualify even on a Union platform. -/
theorem no_external_unit (o : Offer) (h : o.location = none) : o.inScope = false := by
  simp [Offer.inScope, h]

/-! ## Registration, data requests and the two public lists -/

/-- Art. 4(2), (3)(d), Art. 13(1)(a) and (b). Facts for one unit's area, including
the number of procedures covering that unit. Keep actual obligations, authority requests
and published list entries distinct so omissions in the lists can be detected. -/
structure Area where
  transmissionImposed : Bool
  procedures : Nat
  dataRequested : Bool
  onRegistrationList : Bool
  onRequestList : Bool

/-- Art. 4(2) and (3)(d). A transmission requirement forces registration.
Even overlapping national and local schemes may subject a unit to at most one procedure. -/
def Area.registrationCompliant (a : Area) : Bool :=
  (!a.transmissionImposed || decide (0 < a.procedures)) && decide (a.procedures ≤ 1)

/-- Art. 4(2) and (3)(d). Exactly one procedure is necessary and sufficient in this case
for the two numerical constraints. -/
theorem required_unique (a : Area) (h : a.transmissionImposed = true) :
    a.registrationCompliant = true ↔ a.procedures = 1 := by
  simp [Area.registrationCompliant, h]
  omega

/-- Art. 10(1), corrected by C1. Any procedure established or maintained for an
Art. 4(2) mandate anywhere in the State triggers the single point and operator designation.
Assume the list represents all relevant areas of that Member State. -/
def entryPointRequired (areas : List Area) : Bool :=
  areas.any fun a => a.transmissionImposed && decide (0 < a.procedures)

/-- Art. 4(2), Art. 10(1). Compliance in any mandated area suffices to trigger
the national infrastructure duty. -/
theorem mandated_area_triggers (areas : List Area) (a : Area) (ha : a ∈ areas)
    (hi : a.transmissionImposed = true) (hc : a.registrationCompliant = true) :
    entryPointRequired areas = true := by
  apply List.any_eq_true.mpr
  exact ⟨a, ha, by simp [hi, (required_unique a hi).mp hc]⟩

/-- Art. 13(1)(a) and (b). Check membership against the facts for this area.
The registration list feeds Arts. 7 and 8. The request list feeds Art. 9. -/
def Area.listsAccurate (a : Area) : Bool :=
  (a.onRegistrationList == decide (0 < a.procedures)) && (a.onRequestList == a.dataRequested)

/-- Art. 13(1) and (3). Both lists must be kept current, available through the point
and accessible to the public free of charge. -/
def listsCompliant (areas : List Area) (bothUpdated bothAtPoint bothPublicFree : Bool) : Bool :=
  areas.all Area.listsAccurate && bothUpdated && bothAtPoint && bothPublicFree

/-- Art. 5(1)(b) and (c). Completeness of the host-specific identity block.
The address and contact fields are tested separately below. -/
inductive HostIdentity where
  | natural (name personalIdentifier : Bool)
  | legal (name businessNumber representative : Bool)
  deriving DecidableEq, Repr

/-- Art. 5(1)(b)(i)-(ii) and (c)(i)-(iii). Other identifying information may
stand in for a national identification number for a natural person. -/
def HostIdentity.complete : HostIdentity → Bool
  | .natural name identifier => name && identifier
  | .legal name business representative => name && business && representative

/-- Art. 5(1) to (3). Presence of the required particulars for one unit. The contact
fields use the registered address and a representative's phone for a legal person.
The authorisation answer, when required, covers applicability and the result if applicable.
Evidence includes a copy or clear reference where lawfully requested under Art. 5(2). -/
structure Filing where
  host : HostIdentity
  address : Bool
  phone : Bool
  electronicContact : Bool
  preciseUnitAddress : Bool
  unitType : Bool
  extentAndUse : Bool
  maxBeds : Bool
  maxGuests : Bool
  authorisationAnswerRequired : Bool
  authorisationAnswered : Bool
  evidenceRequired : Bool
  evidenceSupplied : Bool
  furtherNationalMaterial : Bool

/-- Art. 4(3)(a) and (b), Art. 5(1) to (3). Automatic immediate issue of the
unit identifier, free of personal data. This tests the filing, not market access. -/
def Filing.issueDue (f : Filing) : Bool :=
  f.host.complete && f.address && f.phone && f.electronicContact &&
  f.preciseUnitAddress && f.unitType && f.extentAndUse && f.maxBeds && f.maxGuests &&
  (!f.authorisationAnswerRequired || f.authorisationAnswered) &&
  (!f.evidenceRequired || f.evidenceSupplied)

/-- Art. 5(3). Further national material cannot delay immediate issue. -/
theorem further_material_irrelevant (f : Filing) :
    ({ f with furtherNationalMaterial := false } : Filing).issueDue =
    ({ f with furtherNationalMaterial := true } : Filing).issueDue := rfl

/-- Art. 5(2), Art. 4(3)(b). Missing required supporting evidence has the opposite effect. -/
theorem missing_evidence (f : Filing) (hr : f.evidenceRequired = true)
    (hm : f.evidenceSupplied = false) : f.issueDue = false := by
  simp [Filing.issueDue, hr, hm]

/-- Art. 6(1) to (5). Grounds to exercise the power to suspend after issue and
verification. Failure means non-rectification after a request and the reasonable period.
The serious doubt ground concerns authenticity and validity. This is not automatic action. -/
def suspensionGround (issuedAndVerified failedRectification manifestSeriousDoubts : Bool) : Bool :=
  issuedAndVerified && (failedRectification || manifestSeriousDoubts)

/-- Art. 6(8). Reinstatement after receipt through the update facility and positive
verification of accuracy, completeness and correctness. -/
def reinstateDue (suspended updateReceived verifiedCorrect : Bool) : Bool :=
  suspended && updateReceived && verifiedCorrect

/-! ## Duties before and after publication -/

/-- Art. 4(3)(h), Art. 7(1)(a) and (b), Art. 8. A missing declaration differs from a
negative one. Number provision here means provision before the offer is enabled. -/
structure Declaration where
  answer : Option Bool
  numberProvided : Bool
  identifiableByNumber : Bool
  displayedClearly : Bool

/-- Art. 4(3)(h), Art. 5(6). Host accuracy concerns the actual procedure. -/
def Declaration.hostCompliant (d : Declaration) (a : Area) : Bool :=
  d.answer == some (decide (0 < a.procedures)) &&
  (a.procedures == 0 || d.numberProvided)

/-- Art. 7(1)(a) and (b). The platform must require a declaration. An affirmative
answer requires a number before offering, identification and clear display. -/
def Declaration.designSatisfied (d : Declaration) : Bool :=
  match d.answer with
  | none => false
  | some false => true
  | some true => d.numberProvided && d.identifiableByNumber && d.displayedClearly

/-- Art. 8. On receipt, make best efforts before access to check completeness against
the Art. 13(1)(a) list if proportionate automation is possible. No general monitoring
or guarantee of the accuracy of the host's answer follows. -/
def Declaration.assessmentDue (d : Declaration) (proportionateAutomation : Bool) : Bool :=
  d.answer.isSome && proportionateAutomation

/-- Art. 7(1)(a) and (b), Art. 8. Combined interface and pre-access test.
The last input records best efforts to use the registration list before allowing use. -/
def Declaration.preAccess (d : Declaration) (proportionateAutomation bestEfforts : Bool) : Bool :=
  d.designSatisfied && (!d.assessmentDue proportionateAutomation || bestEfforts)

/-- Art. 7(1)(a) and Art. 8. Even when automated assessment would be disproportionate,
access without a declaration fails the interface test. -/
theorem declaration_indispensable (d : Declaration) (automation efforts : Bool)
    (h : d.answer = none) : d.preAccess automation efforts = false := by
  simp [Declaration.preAccess, Declaration.designSatisfied, h]

/-- Art. 7(1)(c), (2) and (3). Findings after publication. Efforts refer to regular
random checks against the registration list, using the point for number checks.
Information to hosts takes account of Art. 13 and the gateway. -/
structure Checks where
  declarationEfforts : Bool
  numberEfforts : Bool
  incorrectDeclaration : Bool
  misuse : Bool
  invalidNumber : Bool
  authoritiesInformedPromptly : Bool
  hostInformedPromptly : Bool
  hostsInformedOfRules : Bool

/-- Art. 7(2). Any one adverse finding triggers notice to both recipients. -/
def Checks.noticeDue (c : Checks) : Bool :=
  c.incorrectDeclaration || c.misuse || c.invalidNumber

/-- Art. 7(1)(c) to (3). Number checks are conditional on a procedure existing.
Promptly means without undue delay, an input with no invented numerical deadline. -/
def Checks.compliant (c : Checks) (a : Area) : Bool :=
  c.declarationEfforts && (a.procedures == 0 || c.numberEfforts) &&
  (!c.noticeDue || (c.authoritiesInformedPromptly && c.hostInformedPromptly)) &&
  c.hostsInformedOfRules

/-- Art. 7(2). Informing only the host or only the authority is insufficient. -/
theorem both_notices (c : Checks) (a : Area) (h : c.compliant a = true)
    (hn : c.noticeDue = true) :
    c.authoritiesInformedPromptly = true ∧ c.hostInformedPromptly = true := by
  simp [Checks.compliant, hn] at h
  exact h.1.2

/-! ## Reporting frequency, exact threshold and reference period -/

/-- Art. 9(2), recital 19. Union listing counts in three separate months.
The same listing present in several months contributes to each such month's count. -/
structure Quarter where
  first : Nat
  second : Nat
  third : Nat
  deriving DecidableEq, Repr

/-- Art. 9(2). Numerator of the monthly average, whose denominator is three. -/
def Quarter.total (q : Quarter) : Nat := q.first + q.second + q.third

/-- Art. 9(2). Month number on a continuous calendar, January of year y at 12*y.
The start of a quarter depends on the month, not the day of a booking. -/
def quarterStart (d : Date) : Nat := 12 * d.year + 3 * ((d.month - 1) / 3)

/-- Art. 9(2). Read the three months immediately before the current calendar quarter.
Dates during application always have a preceding quarter. -/
def previousQuarter (d : Date) (counts : Nat → Nat) : Quarter :=
  let start := quarterStart d
  ⟨counts (start - 3), counts (start - 2), counts (start - 1)⟩

/-- Art. 9(2). Two dates in the same quarter have identical reference periods. -/
theorem same_reference (d e : Date) (counts : Nat → Nat) (h : quarterStart d = quarterStart e) :
    previousQuarter d counts = previousQuarter e counts := by
  simp [previousQuarter, h]

/-- Art. 9(2). Changing counts from the beginning of the current quarter onwards cannot
affect the assessment, including for a first-quarter report across a year boundary. -/
theorem current_counts_irrelevant (d : Date) (f g : Nat → Nat)
    (hy : 0 < d.year) (h : ∀ i, i < quarterStart d → f i = g i) :
    previousQuarter d f = previousQuarter d g := by
  have hs : 3 ≤ quarterStart d := by unfold quarterStart; omega
  unfold previousQuarter
  simp only [h _ (show quarterStart d - 3 < quarterStart d by omega),
    h _ (show quarterStart d - 2 < quarterStart d by omega),
    h _ (show quarterStart d - 1 < quarterStart d by omega)]

/-- Art. 9(1) and (2). The derogation changes the mandatory cadence. -/
inductive Cadence where
  | monthly | quarterEnd
  deriving DecidableEq, Repr

/-- Art. 3(6), Art. 9(2). Test actual enterprise class, without importing the DSA
grace period after loss of small status. Compare the rational average by multiplication. -/
def cadence (size : DSA.Size) (previous : Quarter) : Cadence :=
  if size.microOrSmall && decide (previous.total < 3 * 4250) then .quarterEnd else .monthly

/-- Art. 9(2). Complete characterization, including the last qualifying numerator. -/
theorem quarterly_iff (s : DSA.Size) (q : Quarter) :
    cadence s q = .quarterEnd ↔ (s = .micro ∨ s = .small) ∧ q.total ≤ 12749 := by
  cases s <;> simp [cadence, DSA.Size.microOrSmall, DSA.Size.rank] <;> omega

/-- Art. 9(1) and (2). Equality is monthly for every size, as is any larger total. -/
theorem threshold_monthly (s : DSA.Size) (q : Quarter) (h : 12750 ≤ q.total) :
    cadence s q = .monthly := by
  have hn : ¬ q.total < 3 * 4250 := by omega
  simp [cadence, hn]

/-- Art. 9(1) and (2). Reducing any of the three counts preserves quarterly status
when the enterprise class stays fixed. -/
theorem quarterly_downward (s : DSA.Size) (p q : Quarter)
    (h₁ : p.first ≤ q.first) (h₂ : p.second ≤ q.second) (h₃ : p.third ≤ q.third)
    (hq : cadence s q = .quarterEnd) : cadence s p = .quarterEnd := by
  obtain ⟨hs, ht⟩ := (quarterly_iff s q).mp hq
  apply (quarterly_iff s p).mpr
  refine ⟨hs, ?_⟩
  unfold Quarter.total at *
  omega

/-- Art. 9(2). Nominal quarter close, determined from a date within that quarter. -/
def quarterClose (d : Date) : Date :=
  let m := 3 * ((d.month - 1) / 3 + 1)
  ⟨d.year, m, daysInMonth d.year m⟩

/-- Art. 3(10), Art. 9(1), recitals 17 and 20. A listing and a transaction in
the reference period. A contract concluded elsewhere can concern the very same unit. -/
structure Listing where
  offer : Offer
  area : Area
  published : Bool
  contractedHere : Bool
  nationalPointEstablished : Bool

/-- Art. 9(1), Art. 13(1)(b), Art. 19. Express trigger for a listing on a platform
in scope, before attributing individual transactions under recitals 17 and 20. -/
def Listing.listTrigger (l : Listing) (d : Date) : Bool :=
  decide (application ≤ d) && l.offer.inScope && l.published && l.area.onRequestList

/-- Art. 9(1), recitals 17 and 20. The contextual reading for reporting this stay.
A missing or invalid number is a compliance problem, never an exemption. -/
def Listing.reportable (l : Listing) (d : Date) : Bool :=
  l.listTrigger d && l.contractedHere && decide (0 < l.area.procedures) &&
  l.nationalPointEstablished

/-- Art. 9(1) and (2). The contextual reading implies the express list condition. -/
theorem requires_request_list (l : Listing) (d : Date) (h : l.reportable d = true) :
    l.area.onRequestList = true := by
  simp [Listing.reportable, Listing.listTrigger] at h
  exact h.1.1.1.2

/-- Art. 9(1) and (2). Collection and transmission for this stay.
The derogation inherits the territorial trigger, destination and fields. -/
def Listing.duty (l : Listing) (d : Date) (counts : Nat → Nat) : Option Cadence :=
  if l.reportable d then some (cadence l.offer.service.size (previousQuarter d counts))
  else none

/-- Art. 9(1) and (2). Size and volume can change timing, never eliminate a duty. -/
theorem duty_iff (l : Listing) (d : Date) (counts : Nat → Nat) :
    (l.duty d counts).isSome = true ↔ l.reportable d = true := by
  unfold Listing.duty
  cases l.reportable d <;> simp

/-- Art. 9(1) and (2), recital 17. An alternative listing cannot duplicate a transaction
concluded on the first platform. -/
theorem no_duplicate (l : Listing) (d : Date) (counts : Nat → Nat)
    (h : l.contractedHere = false) : l.duty d counts = none := by
  simp [Listing.duty, Listing.reportable, h]

/-- Art. 9(1) and (2). Full test for a quarterly obligation for this particular stay,
including the current enterprise class and the three previous Union counts. -/
theorem quarter_duty_iff (l : Listing) (d : Date) (counts : Nat → Nat) :
    l.duty d counts = some .quarterEnd ↔
      l.reportable d = true ∧
      (l.offer.service.size = .micro ∨ l.offer.service.size = .small) ∧
      (previousQuarter d counts).total ≤ 12749 := by
  unfold Listing.duty
  cases l.reportable d <;> simp [quarterly_iff]

/-- Art. 9(1) and (2). Available communication means. -/
inductive Channel where
  | machine | manual
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2). A national manual route can be used only for quarterly reports. -/
def channelAllowed (frequency : Cadence) (channel : Channel) (manualUnderNationalLaw : Bool) :
    Bool :=
  match channel with
  | .machine => true
  | .manual => decide (frequency = .quarterEnd) && manualUnderNationalLaw

/-- Art. 9(2). National permission cannot relax either EU threshold. -/
theorem manual_iff (s : DSA.Size) (q : Quarter) (law : Bool) :
    channelAllowed (cadence s q) .manual law = true ↔
      (s = .micro ∨ s = .small) ∧ q.total ≤ 12749 ∧ law = true := by
  simp [channelAllowed, quarterly_iff, and_assoc]

/-! ## Per-unit datasets and their delivery -/

/-- Art. 3(7), (10) and (12), Art. 9(1) to (3). One unit and listing, using opaque
codes for the registration number, specific address and URL. Each rented night has
one residence-country code per guest, including repeats. Use actual stays after changes
to bookings (recital 17), in chronological order and canonical order within each night. -/
structure Source where
  hostNumber : Option Nat
  address : Nat
  url : Nat
  nights : List (List Nat)

/-- Art. 3(12), Art. 9(1) to (3). A proposed record includes explicit counts so that
an inconsistent count or a missing country can be detected. -/
structure Record where
  number : Nat
  address : Nat
  url : Nat
  nightCount : Nat
  guestsPerNight : List Nat
  countries : List (List Nat)
  deriving DecidableEq, Repr

/-- Art. 9(1) to (3). The required dataset is the same at either cadence.
Use the host's number, without independently certifying its validity. -/
def Source.expected (s : Source) : Option Record :=
  s.hostNumber.map fun n =>
    ⟨n, s.address, s.url, s.nights.length, s.nights.map List.length, s.nights⟩

/-- Art. 9(1) and (2). A monthly batch identifies a year and month. A quarterly
submission must be made at quarter end, so in that case record the exact sending date. -/
inductive Batch where
  | month (year month : Nat)
  | atQuarterEnd (sent : Date)
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2). The reporting cadence that a batch purports to satisfy. -/
def Batch.frequency : Batch → Cadence
  | .month .. => .monthly
  | .atQuarterEnd _ => .quarterEnd

/-- Art. 9(1) and (2). Match a batch to a date in the reference period.
No specific day of monthly transmission is prescribed. -/
def Batch.covers (b : Batch) (reference : Date) : Bool :=
  match b with
  | .month y m => y == reference.year && m == reference.month
  | .atQuarterEnd sent => decide (sent = quarterClose reference)

/-- Art. 9(1) to (3). A transmission to a Member State's single digital entry point. -/
structure Transmission where
  destination : MemberState
  batch : Batch
  channel : Channel
  data : Record

/-- Art. 9(1) to (3). Has this transmission discharged an existing duty for this
unit and reference period? A false result can also mean no such duty exists. -/
def Transmission.discharges (t : Transmission) (l : Listing) (reference : Date)
    (counts : Nat → Nat) (manualUnderNationalLaw : Bool) (s : Source) : Bool :=
  decide (l.duty reference counts = some t.batch.frequency) &&
  decide (l.offer.location = some t.destination) && t.batch.covers reference &&
  channelAllowed t.batch.frequency t.channel manualUnderNationalLaw &&
  decide (s.expected = some t.data)

/-- Art. 9(1) to (3). The same host-provided number and the same number of guests on
each rented night are indispensable even if national law permits manual transmission. -/
theorem faithful_record (t : Transmission) (l : Listing) (d : Date) (counts : Nat → Nat)
    (law : Bool) (s : Source) (h : t.discharges l d counts law s = true) :
    s.hostNumber = some t.data.number ∧ t.data.guestsPerNight = s.nights.map List.length ∧
    t.data.countries = s.nights := by
  simp only [Transmission.discharges, Bool.and_eq_true, decide_eq_true_eq] at h
  have he := h.2
  cases hn : s.hostNumber with
  | none => simp [Source.expected, hn] at he
  | some n =>
    simp [Source.expected, hn] at he
    rw [← he]
    exact ⟨rfl, rfl, rfl⟩

/-- Art. 9(1) and (2). The place of the unit uniquely determines the destination. -/
theorem unique_destination (t u : Transmission) (l : Listing) (d : Date) (counts : Nat → Nat)
    (law : Bool) (s : Source) (ht : t.discharges l d counts law s = true)
    (hu : u.discharges l d counts law s = true) : t.destination = u.destination := by
  simp only [Transmission.discharges, Bool.and_eq_true, decide_eq_true_eq] at ht hu
  exact Option.some.inj (ht.1.1.1.2.symm.trans hu.1.1.1.2)

/-! ## Authority access, purpose limitation and retention -/

/-- Art. 12(2)(a) and (b). A request under this instrument, without prejudice to
independent powers under other law preserved by Art. 2(2). -/
inductive Purpose where
  | registrationCompliance | rentalRules | other
  deriving DecidableEq, Repr

/-- Art. 10(2)(c), Art. 12(1) and (2). The listed authority must be competent for the
unit's territory. Implementation and enforcement of rental rules must comply with EU law. -/
def accessAllowed (listed inTerritory unionLawCompliantRules : Bool) (purpose : Purpose) : Bool :=
  listed && inTerritory && match purpose with
    | .registrationCompliance => true
    | .rentalRules => unionLawCompliantRules
    | .other => false

/-- Art. 12(2). A separate purpose cannot justify access through this route. -/
theorem other_purpose_barred (listed localUnit compliant : Bool) :
    accessAllowed listed localUnit compliant .other = false := by
  simp [accessAllowed]

/-- Art. 5(5) and Art. 12(3). Inclusive outer cap measured in calendar months,
clamped in a shorter final month under Regulation 1182/71, Art. 3(2)(c). This is
a maximum, so the model does not roll it forward to a working day. -/
def withinCap (start today : Date) : Bool :=
  decide (start ≤ today) &&
  decide (today.toDays ≤ Reg1182_71.Period.lastDay start (.months 18))

/-- Art. 5(5). Registration information must be secure and necessary for identification.
The cap starts at the host's indication to remove the unit, even if removal comes later.
An optional event, if present, has already happened. -/
def keepRegistration (removalRequest : Option Date) (today : Date)
    (secure necessaryForIdentification : Bool) : Bool :=
  secure && necessaryForIdentification && match removalRequest with
    | none => true
    | some request => withinCap request today

/-- Art. 12(3). The separate clock on activity data starts upon receipt by the listed
authority. Necessity is assessed for an authorised Art. 12(2) purpose. -/
def keepActivity (received today : Date) (secure stillNecessary : Bool) : Bool :=
  secure && stillNecessary && withinCap received today

/-- Art. 12(3). Even a continuing need cannot extend retention beyond the cap. -/
theorem no_extension (received today : Date) (secure needed : Bool)
    (h : received.addMonths 18 < today) : keepActivity received today secure needed = false := by
  have hn : ¬ today.toDays ≤ (received.addMonths 18).toDays := Nat.not_le.mpr h
  simp [keepActivity, withinCap, Reg1182_71.Period.lastDay, hn]

/-- Art. 12(3), second and third subparagraphs. Two expressly named onward uses.
The examples are non-exhaustive. The exception for unit particulars is narrow. -/
inductive Recipient where
  | ruleMaker | researchAnalysisOrBusiness
  deriving DecidableEq, Repr

/-- Art. 12(3)(a) and (b). National law governs sharing. The general bar on identifiers
includes registration numbers and listing URLs. Only Art. 5(1)(a)(i) to (iv) particulars
are separated out for the special rule for rule makers, subject to appropriate safeguards. -/
def onwardAllowed (recipient : Recipient) (nationalLaw otherIdentifiers unitParticulars
    safeguards necessaryForActivity : Bool) : Bool :=
  nationalLaw && !otherIdentifiers && match recipient with
    | .ruleMaker => !unitParticulars || safeguards
    | .researchAnalysisOrBusiness => !unitParticulars && necessaryForActivity

/-- Art. 12(3)(b). Safeguards alone cannot extend the rule-maker exception to research. -/
theorem no_research_exception (law identifiers safeguards necessary : Bool) :
    onwardAllowed .researchAnalysisOrBusiness law identifiers true safeguards necessary = false := by
  simp [onwardAllowed]

/-- Art. 12(4). The designated national entity's separate statistical flow per unit.
The activity encoding retains nights and guest countries with both counts derivable.
The municipality is a local administrative unit, and capacity is measured in bed places. -/
structure StatisticalReturn where
  batch : Batch
  nights : List (List Nat)
  number : Nat
  municipality : Nat
  maxBeds : Nat
  toNationalOffice : Bool
  toRegionalOffice : Bool
  availableToEurostat : Bool
  officeSafeguards : Bool

/-- Art. 12(4). Monthly transmission and safeguarded access for statistical compilation.
The municipality and bed capacity are authoritative inputs, separate from the Art. 9
record. A regional office is a required destination where relevant. -/
def StatisticalReturn.compliant (r : StatisticalReturn) (d : Date) (s : Source)
    (municipality maxBeds : Nat) (regionalRelevant : Bool) : Bool :=
  decide (r.batch = .month d.year d.month) && (decide (r.nights = s.nights) &&
  decide (s.hostNumber = some r.number) && r.municipality == municipality &&
  r.maxBeds == maxBeds && r.toNationalOffice && (!regionalRelevant || r.toRegionalOffice) &&
  r.availableToEurostat && r.officeSafeguards)

/-- Art. 12(4). The Art. 9(2) derogation does not give the national entity a
quarterly reporting option, even for a quarter-end month. -/
theorem statistics_monthly (r : StatisticalReturn) (d : Date) (s : Source)
    (municipality maxBeds : Nat) (regional : Bool)
    (h : r.compliant d s municipality maxBeds regional = true) :
    r.batch.frequency = .monthly := by
  simp only [StatisticalReturn.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  rw [h.1]
  rfl

/-! ## Enforcement -/

/-- Art. 15(1) to (3). Provisions assigned to one of the two enforcement routes. -/
inductive Provision where
  | art6 | art7_1 | art7_2 | art7_3 | art8 | art9
  deriving DecidableEq, Repr

/-- Art. 15(1). Chapter IV of the DSA, including the Commission's corresponding powers. -/
def dsaEnforcement : Provision → Bool
  | .art7_1 | .art8 => true
  | _ => false

/-- Art. 15(2) and (3). Designated authorities of the State of the relevant entry point.
The same provisions attract national rules on effective, proportionate and dissuasive
penalties for platforms and, where appropriate, hosts. -/
def nationalEnforcement : Provision → Bool
  | .art6 | .art7_2 | .art7_3 | .art9 => true
  | _ => false

/-- Art. 15(1) and (2). Exactly one enforcement route for each listed provision. -/
theorem enforcement_partition (p : Provision) : nationalEnforcement p = !dsaEnforcement p := by
  cases p <;> decide

/-- Art. 15(4), Art. 19. Adoption and publication of national penalty rules by
20 May 2026, with notification to the Commission without delay. -/
def penaltyRulesTimely (adopted published : Date) (promptNotification : Bool) : Bool :=
  decide (adopted ≤ application) && decide (published ≤ application) && promptNotification

end EuLaw.Digital.ShortTermRentals
